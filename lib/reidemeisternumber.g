###############################################################################
##
## ImgsMatrix( homs, ccG, repsH )
##
##  INPUT:
##      homs:       homomorphisms H -> G
##      ccG:        conjugacy classes of G
##      repsH:      representatives of the conjugacy classes of H
##
##  OUTPUT:
##      imgs:       matrix containing info on conjugacy class mapping
##
TWC.ImgsMatrix := function( homs, ccG, repsH )
    local nrHoms, kH, kG, imgs, ccls, i, hom, j, img, k;
    nrHoms := Length( homs );
    kH := Length( repsH );
    kG := Length( ccG );
    imgs := NullMat( nrHoms, kH );
    ccls := NewDictionary( Representative( ccG[ 1 ] ), true );
    ccG := List( ccG{ [ 1 .. kG - 1 ] }, function( c )
        if Size( c ) < 1000 * nrHoms * kH then
            return AsSSortedList( c );
        fi;
        return c;
    end );
    for i in [ 1 .. nrHoms ] do
        hom := homs[ i ];
        for j in [ 1 .. kH ] do
            img := ImagesRepresentative( hom, repsH[ j ] );
            k := LookupDictionary( ccls, img );
            if k = fail then
                k := PositionProperty( ccG, c -> img in c );
                if k = fail then k := kG; fi;
                AddDictionary( ccls, img, k );
            fi;
            imgs[ i ][ j ] := k;
        od;
    od;
    return imgs;
end;

###############################################################################
##
## CalcFromImgs( imgs1, imgs2, sizesG, sizesH )
##
##  INPUT:
##      imgs1:      list containing info on conjugacy class mapping of hom1
##      imgs2:      list containing info on conjugacy class mapping of hom2
##      sizesG:     sizes of the conjugacy classes of G
##      sizesH:     sizes of the conjugacy classes of H
##
##  OUTPUT:
##      R:          Reidemeister number of the pair ( hom1, hom2 ), multiplied
##                  by Size( H ) / Size( G )
##
TWC.CalcFromImgs := function( imgs1, imgs2, sizesG, sizesH )
    local kH, R, k;
    kH := Length( imgs1 );
    R := 0;
    for k in [ 1 .. kH ] do
        if imgs1[ k ] = imgs2[ k ] then
            R := R + sizesH[ k ] / sizesG[ imgs1[ k ] ];
        fi;
    od;
    return R;
end;
