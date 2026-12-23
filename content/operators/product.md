---
name: Binary product
arity: 2
lean: "{arg1} × {arg2}"
exchange: "⟨Homeomorph.prodComm _ _⟩"
notation: '{arg1} \times {arg2}'
phrase: "the product of {arg1} and {arg2}"
---
## Definition

The **product** $X \times Y$ of spaces $X$ and $Y$ is the Cartesian product with
the product topology: the coarsest topology making both projections continuous.
Its base is the family of *open boxes* $U \times V$ with $U$ open in $X$ and
$V$ open in $Y$.

## Notes

The product of two spaces has each of the following properties if both factors
do: [first countable](../theorems/product-first-countable.md),
[second countable](../theorems/product-second-countable.md) and
[separable](../theorems/product-separable.md).
The converse fails when one factor is empty: then the product is empty, and the
empty space has all three properties whatever the other factor is.

A product of two nonempty spaces is
[compact](../theorems/product-compact.md),
[σ-compact](../theorems/product-sigma-compact.md) or
[weakly locally compact](../theorems/product-weakly-locally-compact.md)
exactly when both factors are.

The [Lindelöf](../properties/lindelof.md) property is not preserved: the
[Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) is the square of the
Lindelöf [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) and is not
Lindelöf.
The product of a Lindelöf space and a compact space is
[Lindelöf](../theorems/product-lindelof-compact-factor.md). If $X \times Y$ is Lindelöf or extremally disconnected and $Y$ is nonempty,
then $X$ has the same property ([Lindelöf](../theorems/product-lindelof-first-factor.md),
[extremally disconnected](../theorems/product-extremally-disconnected-first-factor.md)); likewise
$Y$ has it when $X$ is nonempty ([Lindelöf](../theorems/product-lindelof-second-factor.md),
[extremally disconnected](../theorems/product-extremally-disconnected-second-factor.md)).

A product of two nonempty spaces is [T₀](../theorems/product-t0.md),
[R₀](../theorems/product-r0.md), [T₁](../theorems/product-t1.md),
[Hausdorff](../theorems/product-t2.md), [Urysohn](../theorems/product-urysohn.md),
[regular](../theorems/product-regular.md),
[completely regular](../theorems/product-completely-regular.md) or
[metrizable](../theorems/product-metrizable.md) exactly when both factors are. If
$X \times Y$ is normal, completely normal or perfectly normal and $Y$ is nonempty, then $X$ has the same property
([normal](../theorems/product-normal-first-factor.md),
[completely normal](../theorems/product-completely-normal-first-factor.md),
[perfectly normal](../theorems/product-perfectly-normal-first-factor.md)); likewise
$Y$ has it when $X$ is nonempty
([normal](../theorems/product-normal-second-factor.md),
[completely normal](../theorems/product-completely-normal-second-factor.md),
[perfectly normal](../theorems/product-perfectly-normal-second-factor.md)).

If both factors are [sequentially compact](../theorems/product-sequentially-compact.md), so is the product.

A product of two nonempty spaces is
[connected](../theorems/product-connected.md),
[path connected](../theorems/product-path-connected.md),
[locally connected](../theorems/product-locally-connected.md),
[locally path connected](../theorems/product-locally-path-connected.md),
[totally disconnected](../theorems/product-totally-disconnected.md),
[totally separated](../theorems/product-totally-separated.md) or
[zero-dimensional](../theorems/product-zero-dimensional.md) exactly when both factors are.
