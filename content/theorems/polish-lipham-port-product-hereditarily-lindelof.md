---
name: Products with hereditarily Lindelöf labels over the Polish biconnected space
kind: transfer
operator: polish-lipham-port-product
axioms: [vidnyanszky-coanalytic-induction]
conditions: [arg1.nonempty]
clauses:
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.nondegenerate]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.t1]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.biconnected]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.has-dispersion-point]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.has-countable-dispersion-set]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.lindelof]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.perfectly-normal]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.baire]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.sigma-compact]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.locally-connected]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.has-isolated-point, ~result.homogeneous, result.separable]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.separable, arg1.separable]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.first-countable, arg1.countably-compact]
status: lean
lean: TopologyByExample.LiphamPortProducts.lindelofProfile
lean_proof: >-
  let P := fun (_ : HereditarilyLindelofSpace X) (_ : RegularSpace X) (_ : T1Space X) (_ : TotallyDisconnectedSpace X)
    (_ : BaireSpace X) ↦ TopologyByExample.LiphamPortProducts.lindelofProfile X a1 true
  ⟨fun a b c d e ↦ (P a b c d e).nt, fun a b c d e ↦ (P a b c d e).t1,
  fun a b c d e ↦ (P a b c d e).bic, fun a b c d e ↦ (P a b c d e).free,
  fun a b c d e ↦ (P a b c d e).cds, fun a b c d e ↦ (P a b c d e).lind,
  fun a b c d e ↦ (P a b c d e).perfect, fun a b c d e ↦ (P a b c d e).cat.mpr rfl,
  fun a b c d e ↦ (P a b c d e).sigma, fun a b c d e ↦ (P a b c d e).localConn,
  fun a b c d e ↦ (P a b c d e).symm, fun a b c d e ↦ (P a b c d e).sep,
  fun a b c d e ↦ (P a b c d e).countablyCompact⟩
---
## Statement

Assume [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md).
Let $X$ be a nonempty [hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
regular, totally disconnected $T_1$ Baire space. The
[port product of the Polish biconnected space with $X$](../operators/polish-lipham-port-product.md)
is a nondegenerate, biconnected $T_1$ space with no dispersion point and
a countable dispersion set. It is perfectly normal, Lindelöf and Baire.
It is neither $\sigma$-compact nor locally connected.

Separability of the port product implies separability of $X$. If $X$ has an
isolated point and the port product is homogeneous, the port product is
separable. First countability of the port product implies
[countable compactness](../properties/countably-compact.md) of $X$.

## Proof

Write $q:M\times X\to Z$ for the quotient map. The
[argument for compact labels](polish-lipham-port-product-properties.md)
shows that $q$ is closed because every subset of the marks is closed in $M$.
The arguments there for connected sets, category and separability carry
over without compactness of $X$. The homogeneity argument also uses
Lindelöfness of $Z$, proved below. Projection also rules out
$\sigma$-compactness and local connectedness as before.

Indeed $M\times X$ is hereditarily Lindelöf by the countable base of $M$
and the rectangle argument in that proof. Thus $Z$ is hereditarily Lindelöf.
The product is regular and Lindelöf, hence normal. The closed quotient
map carries normality to $Z$, which is $T_1$ because the fibres are closed.
Thus $Z$ is regular and
[perfectly normal](regular-hereditarily-lindelof-implies-perfectly-normal.md).

Suppose $Z$ has a countable neighbourhood base $(U_n)$ at the point over
a mark $p$. If a sequence $(x_n)$ in $X$ had no cluster point, choose
$y_n\ne p$ in $M$ with $q(y_n,x_n)\in U_n$. This is possible since
$y\mapsto q(y,x_n)$ is continuous and $p$ is not isolated.
The singletons $\{(y_n,x_n)\}$ form a locally finite family, since each
point of $X$ has a neighbourhood visited only finitely often by $(x_n)$.
Their union is closed, hence so is its image under $q$. This image misses
the point over $p$ yet meets every $U_n$, a contradiction. Thus every
sequence has a cluster point. $\blacksquare$
