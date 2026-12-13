LoadPackage( "TwistedConjugacy" );
TWC.ASSERT := true;
POLYCYCLIC_CHECK_CENT := true;
POLYCYCLIC_CHECK_IGS := true;
POLYCYCLIC_CHECK_INTSTAB := true;

TestDirectory(
    [
        DirectoriesPackageLibrary( "TwistedConjugacy", "tst/pcgroup" ),
        DirectoriesPackageLibrary( "TwistedConjugacy", "tst/permgroup" ),
        DirectoriesPackageLibrary( "TwistedConjugacy", "tst/pcpgroup" ),
    ],
    rec(
        exitGAP := true,
        showProgress := true,
        testOptions := rec( compareFunction := "uptowhitespace" )
    )
);
