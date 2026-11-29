---
name: Binary product
arity: 2
lean: "{arg1} × {arg2}"
---
## Definition

The **product** $X \times Y$ of spaces $X$ and $Y$ is the Cartesian product with
the product topology: the coarsest topology making both projections continuous,
whose base is the family of *open boxes* $U \times V$ with $U$ open in $X$ and
$V$ open in $Y$.

In Lean this is Mathlib's `X × Y` (`Prod X Y`) with `instTopologicalSpaceProd`.

## Notes

If one factor is empty, so is the product; so the transfer theorems for
products are stated in the direction "both factors have the property, hence
so does the product", which holds without any nonemptiness assumption.
The Lindelöf property is not preserved: the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md)
is the square of a Lindelöf space and is not Lindelöf.
