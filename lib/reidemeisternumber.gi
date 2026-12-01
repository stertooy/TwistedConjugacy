###############################################################################
##
## ReidemeisterNumber( hom1, hom2 )
##
##  INPUT:
##      hom1:       group homomorphism H -> G
##      hom2:       group homomorphism H -> G (optional)
##
##  OUTPUT:
##      R:          Reidemeister number R(hom1,hom2)
##
InstallGlobalFunction(
    ReidemeisterNumber,
    function( arg... )
        return CallFuncList( ReidemeisterNumberOp, arg );
    end
);

###############################################################################
##
## ReidemeisterNumberOp( hom1, hom2 )
##
##  INPUT:
##      hom1:       group homomorphism H -> G
##      hom2:       group homomorphism H -> G (optional)
##
##  OUTPUT:
##      R:          Reidemeister number R(hom1,hom2)
##
InstallMethod(
    ReidemeisterNumberOp,
    "for finite source and infinite range",
    [ IsGroupHomomorphism, IsGroupHomomorphism ],
    4,
    function( hom1, _ )
        local G, H;
        H := Source( hom1 );
        G := Range( hom1 );
        if IsFinite( G ) or not IsFinite( H ) then TryNextMethod(); fi;
        return infinity;
    end
);

InstallMethod(
    ReidemeisterNumberOp,
    "for abelian range",
    [ IsGroupHomomorphism, IsGroupHomomorphism ],
    2,
    function( hom1, hom2 )
        local G, H, diff, N;
        H := Source( hom1 );
        G := Range( hom1 );
        if not IsAbelian( G ) then TryNextMethod(); fi;
        diff := TWC.DifferenceGroupHomomorphisms( hom1, hom2, H, G );
        N := Image( diff );
        return IndexNC( G, N );
    end
);

InstallMethod(
    ReidemeisterNumberOp,
    "for finite source and range",
    [ IsGroupHomomorphism, IsGroupHomomorphism ],
    1,
    function( hom1, hom2 )
        local H, G, R, C, h, x, y;
        H := Source( hom1 );
        G := Range( hom1 );
        if not ( IsFinite( G ) and IsFinite( H ) ) then TryNextMethod(); fi;
        # not efficient in this case
        if Size( H ) > Size( G ) then TryNextMethod(); fi;
        R := 0;
        for C in ConjugacyClasses( H ) do
            h := Representative( C );
            x := ImagesRepresentative( hom1, h );
            y := ImagesRepresentative( hom2, h );
            if IsConjugate( G, x, y ) then
                R := R + Size( C ) * Size( Centraliser( G, x ) );
            fi;
        od;
        return R / Size( H );
    end
);

InstallMethod(
    ReidemeisterNumberOp,
    "by counting Reidemeister classes",
    [ IsGroupHomomorphism, IsGroupHomomorphism ],
    0,
    function( hom1, hom2 )
        local G, Rcl;
        G := Range( hom1 );
        Rcl := RepresentativesTwistedConjugacyClassesOp(
            hom1, hom2, G, false
        );
        if Rcl <> fail then
            return Size( Rcl );
        fi;
        return infinity;
    end
);

InstallOtherMethod(
    ReidemeisterNumberOp,
    "for finite non-abelian groups",
    [ IsGroupHomomorphism ],
    1,
    function( endo )
        local G;
        G := Source( endo );
        if not (
            IsFinite( G ) and
            not IsAbelian( G )
        ) then TryNextMethod(); fi;
        return Number(
            ConjugacyClasses( G ),
            c -> ImagesRepresentative( endo, Representative( c ) ) in c
        );
    end
);

InstallOtherMethod(
    ReidemeisterNumberOp,
    "default to two-argument version",
    [ IsGroupHomomorphism ],
    0,
    function( endo )
        local G, id;
        G := Source( endo );
        id := IdentityMapping( G );
        return ReidemeisterNumberOp( endo, id );
    end
);
