/* CFG_INST.CMD
 * Enable the EAWPATS files in TIMIDITY.CFG.
 */
SIGNAL ON NOVALUE

PARSE ARG tm_cfg

IF STRIP( tm_cfg ) == '' THEN DO
    CALL LINEOUT 'STDERR:', 'No configuration file was specified.'
    RETURN 0
END
IF STREAM( tm_cfg, 'C', 'QUERY EXISTS') == '' THEN DO
    CALL LINEOUT 'STDERR:', 'Configuration file' tm_cfg 'not found.'
    RETURN 1
END


/* Read in the configuration file.
 */
CALL LINEIN tm_cfg, 1, 0
have_gravis   = 0
have_gsdrums  = 0
have_gssfx    = 0
have_xgmap2   = 0
chave_gravis  = 0
chave_gsdrums = 0
chave_gssfx   = 0
chave_xgmap2  = 0
_lineno = 0
DO WHILE LINES( tm_cfg )
    _line = LINEIN( tm_cfg )
    _lineno = _lineno + 1
    IF TRANSLATE( WORD( STRIP( _line ), 1 )) == 'SOURCE' THEN DO
        _cfile = TRANSLATE( STRIP( SUBWORD( _line, 2 )))
        SELECT
            WHEN _cfile == 'GRAVIS.CFG'  THEN have_gravis  = _lineno
            WHEN _cfile == 'GSDRUMS.CFG' THEN have_gsdrums = _lineno
            WHEN _cfile == 'GSSFX.CFG'   THEN have_gssfx   = _lineno
            WHEN _cfile == 'XGMAP2.CFG'  THEN have_xgmap2  = _lineno
            OTHERWISE NOP
        END
    END
    ELSE IF TRANSLATE( WORD( STRIP( _line ), 1 )) == '#SOURCE' THEN DO
        _cfile = TRANSLATE( STRIP( SUBWORD( _line, 2 )))
        SELECT
            WHEN _cfile == 'GRAVIS.CFG'  THEN chave_gravis  = _lineno
            WHEN _cfile == 'GSDRUMS.CFG' THEN chave_gsdrums = _lineno
            WHEN _cfile == 'GSSFX.CFG'   THEN chave_gssfx   = _lineno
            WHEN _cfile == 'XGMAP2.CFG'  THEN chave_xgmap2  = _lineno
            OTHERWISE NOP
        END
    END
    ELSE IF ( WORD( STRIP( _line ), 1 ) == '#') & ( TRANSLATE( WORD( STRIP( _line ), 2 )) == 'SOURCE') THEN DO
        _cfile = TRANSLATE( STRIP( SUBWORD( _line, 3 )))
        SELECT
            WHEN _cfile == 'GRAVIS.CFG'  THEN chave_gravis  = _lineno
            WHEN _cfile == 'GSDRUMS.CFG' THEN chave_gsdrums = _lineno
            WHEN _cfile == 'GSSFX.CFG'   THEN chave_gssfx   = _lineno
            WHEN _cfile == 'XGMAP2.CFG'  THEN chave_xgmap2  = _lineno
            OTHERWISE NOP
        END
    END
    contents._lineno = _line
END
CALL STREAM tm_cfg, 'C', 'CLOSE'
contents.0 = _lineno

SAY 'Configuration file' tm_cfg':' contents.0 'lines read.'
SAY 'Enabling EAWPATS ... '
SAY

CALL SysFileDelete tm_cfg
CALL LINEIN tm_cfg, 1, 0
DO i = 1 TO contents.0
    SELECT
        WHEN ( i == chave_gravis ) & ( have_gravis == 0 )   THEN contents.i = 'source gravis.cfg'
        WHEN ( i == chave_gsdrums ) & ( have_gsdrums == 0 ) THEN contents.i = 'source gsdrums.cfg'
        WHEN ( i == chave_gssfx ) & ( have_gssfx == 0 )     THEN contents.i = 'source gssfx.cfg'
        WHEN ( i == chave_xgmap2 ) & ( have_xgmap2 == 0 )   THEN contents.i = 'source xgmap2.cfg'
        OTHERWISE NOP
    END
    CALL LINEOUT tm_cfg, contents.i
END
IF ( chave_gravis  == 0 ) & ( have_gravis  == 0 ) THEN CALL LINEOUT tm_cfg, 'source gravis.cfg'
IF ( chave_gsdrums == 0 ) & ( have_gsdrums == 0 ) THEN CALL LINEOUT tm_cfg, 'source gsdrums.cfg'
IF ( chave_gssfx   == 0 ) & ( have_gssfx   == 0 ) THEN CALL LINEOUT tm_cfg, 'source gssfx.cfg'
IF ( chave_xgmap2  == 0 ) & ( have_xgmap2  == 0 ) THEN CALL LINEOUT tm_cfg, 'source xgmap2.cfg'

CALL STREAM tm_cfg, 'C', 'CLOSE'
SAY 'Configuration updated.'

RETURN 0


/* -------------------------------------------------------------------------- *
 * CONDITION HANDLERS                                                         *
 * -------------------------------------------------------------------------- */
NOVALUE:
    SAY
    CALL LINEOUT 'STDERR:', RIGHT( sigl, 6 ) '+++' STRIP( SOURCELINE( sigl ))
    CALL LINEOUT 'STDERR:', 'Reference to non-initialized variable.'
    SAY
EXIT sigl

