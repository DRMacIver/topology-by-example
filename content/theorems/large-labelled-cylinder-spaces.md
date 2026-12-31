---
name: Large feebly compact spaces with a point-countable base
kind: general
concerns:
  properties: [feebly-compact, point-countable-base, t2, zero-dimensional,
    cech-complete, strongly-zero-dimensional, cozero-complemented,
    small-diagonal, gdelta-diagonal, corson-compact, para-lindelof,
    sigma-point-finite-base, countable-extent, countable-chain-condition, star-lindelof,
    countably-metacompact, finite-dimensional]
status: lean
lean: TopologyByExample.LabelledCylinders.exists_large
---
## Statement

For every infinite cardinal $\kappa$ there is a Hausdorff space $X$ of
cardinality $\lambda=\kappa^{\aleph_0}$ which is
[zero-dimensional](../properties/zero-dimensional.md),
[feebly compact](../properties/feebly-compact.md) and
[Čech complete](../properties/cech-complete.md), with a
[point-countable base](../properties/point-countable-base.md).
Its diagonal is [small](../properties/small-diagonal.md) but
[not a $G_\delta$](../properties/gdelta-diagonal.md).
It is neither [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
nor [cozero complemented](../properties/cozero-complemented.md).
It is [not para-Lindelöf](../properties/para-lindelof.md) and has
[no σ-point-finite base](../properties/sigma-point-finite-base.md).
It can be chosen with all of the following additional properties.

* It embeds as a dense subspace of a
  [Corson compact space](../properties/corson-compact.md).
* Every nonempty open set contains $\lambda$ pairwise disjoint nonempty
  clopen sets and a subset of size $\lambda$ closed and discrete in $X$.
* There is a clopen cover $(V_x)_{x\in X}$ with $x\in V_x$ for all $x$
  such that if the [star](../properties/star-lindelof.md) of
  $\bigcup_{x\in S}V_x$ in this cover is $X$, then $|S|=\lambda$.
* There are pairwise disjoint sets $P_n$ for $n\in\mathbb N$ with closed
  discrete union such that $\bigcap_n U_n\ne\emptyset$ whenever all the
  $U_n$ are open and $P_n\subseteq U_n$.

## Proof

Use the [labelled cylinder construction](../spaces/labelled-cylinders/index.md)
with the discrete alphabet $A=I^{\mathbb N}$, where $|I|=\kappa$.
The two cardinal facts needed are
$$
\lambda\ge 2^{\aleph_0},\qquad
\lambda^{\aleph_0}=\kappa^{|\mathbb N\times\mathbb N|}=\lambda.
$$
The first supplies the letters coding heights. The second gives
$\lambda$ words and at most $\lambda$ rows, so each row can have a
distinct label and the final space has size $\lambda$.

The [prescribed rows](../spaces/labelled-cylinders/results/prescribed.md)
and [maximality argument](../spaces/labelled-cylinders/results/tails.md)
use only distinct labels and compactness of the interval. Thus the same
proofs give [Hausdorff separation](../spaces/labelled-cylinders/t2.md),
[a clopen base](../spaces/labelled-cylinders/zero-dimensional.md),
[point-countability](../spaces/labelled-cylinders/point-countable-base.md),
[feeble compactness](../spaces/labelled-cylinders/feebly-compact.md) and
[Čech completeness](../spaces/labelled-cylinders/cech-complete.md).
The [obstruction to separating the height levels](../spaces/labelled-cylinders/strongly-zero-dimensional.md)
uses only the letters coding heights and the reserved suffix.

The [proof of smallness of the diagonal](../spaces/labelled-cylinders/small-diagonal.md)
uses only the finite splitting coordinates and point-countability.
The [Corson compactification](../spaces/labelled-cylinders/results/compactification.md)
uses these same clopen sets, since a nonconvergent ultrafilter still
contains only finitely many of them.

The remaining arguments use uncountability of $A$ to choose letters
outside countable sets. This gives
[sparse sequences](../spaces/labelled-cylinders/results/sparse-sequence.md)
and hence the same obstructions to
[cozero complementation](../spaces/labelled-cylinders/cozero-complemented.md)
and a [$G_\delta$ diagonal](../spaces/labelled-cylinders/gdelta-diagonal.md),
as well as the [colour classes](../spaces/labelled-cylinders/results/layers.md)
with [closed discrete union](../spaces/labelled-cylinders/results/closed-layers.md).

The [argument with open neighbourhoods of the points splitting at zero](../spaces/labelled-cylinders/results/expansion.md)
again excludes only countably many letters at a time. It rules out both
[para-Lindelöfness](../spaces/labelled-cylinders/para-lindelof.md)
and a [σ-point-finite base](../spaces/labelled-cylinders/sigma-point-finite-base.md)
because the word space with any discrete alphabet is completely metrizable.

Inside a cylinder, varying either the [next letter](../spaces/labelled-cylinders/results/branches.md)
or a [constant suffix](../spaces/labelled-cylinders/results/local-extent.md)
gives the two families of size $\lambda$. For the
[clopen cover](../spaces/labelled-cylinders/star-lindelof.md) use the
enlarged first-letter cylinder at each word and the indicated enlarged
tail at each added point. Each member uses only countably many first
letters. Fewer than $\lambda$ members still use fewer than $\lambda$
letters, since $\mu\cdot\aleph_0<\lambda$ for every $\mu<\lambda$.
The constant word on an unused letter lies outside the star. $\blacksquare$
