---
name: Local shape of a Knaster–Kuratowski bouquet
kind: transfer
operator: knaster-bouquet
conditions: [arg1.nonempty]
clauses:
  - [result.baire]
  - [result.has-nontrivial-convergent-sequence]
  - [~result.locally-connected]
  - [~result.strongly-connected]
  - [~result.pseudocompact]
  - [~result.weakly-locally-compact]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.baire
lean_proof: "⟨TopologyByExample.KnasterDowkerBouquet.baire, TopologyByExample.KnasterDowkerBouquet.sequence, TopologyByExample.KnasterDowkerBouquet.not_locallyConnectedSpace, TopologyByExample.KnasterDowkerBouquet.not_stronglyConnectedSpace, TopologyByExample.DispersionFedorchukMainClosures.bouquet_not_pseudocompactSpace, TopologyByExample.DispersionFedorchukMainClosures.bouquet_not_weaklyLocallyCompactSpace⟩"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) $B_K(X)$ over a nonempty space $X$
is a [Baire space](../properties/baire.md) and [has a nontrivial convergent
sequence](../properties/has-nontrivial-convergent-sequence.md). It is not [locally
connected](../properties/locally-connected.md), [strongly
connected](../properties/strongly-connected.md), [pseudocompact](../properties/pseudocompact.md) or
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Let $K$ be the [Knaster–Kuratowski fan](../spaces/knaster-kuratowski-fan/index.md) with apex $p$ and
chosen foot $b$, write $P=K\setminus\{p,b\}$, and let $a$ be the apex of the bouquet. The map
$\kappa\colon B_K(X)\to K$ that sends $a$ to $p$, every point of $X$ to $b$ and $(x,z)$ to $z$ is
continuous, by the description of the neighbourhoods, and it is surjective as $X\ne\varnothing$.

*Baire.* The fan is a [Baire space](../spaces/knaster-kuratowski-fan/baire.md), so its open subspace
$P$ is one too. The petals $\{x\}\times P$ are disjoint and open, so their union is an open Baire
subspace. It is dense, since $p$ and $b$ are limits of points of $P$ on the leg over $b$. A space
with a dense open Baire subspace is a Baire space.

*A convergent sequence.* Fix $x\in X$. The leg over the foot $b$ contains points $z_n\in P$ at
distinct rational heights increasing to $1/2$. The points $(x,z_n)$ are distinct and converge to
$a$.

*Local connectedness.* The set $\{x\}\times P$ is open, and it is totally disconnected because
[removing the apex from the fan](../spaces/knaster-kuratowski-fan/results/dispersion-point.md)
leaves a totally disconnected space. If the bouquet were locally connected, this open subspace would
be discrete, but the points of $P$ on the leg over $b$ accumulate at one another.

*Continuous functions.* The function $w\mapsto d(\kappa(w),p)$ is continuous and not constant, so
the bouquet is not strongly connected. Let $q$ be a point at an irrational height strictly between
$0$ and $1/2$ on the segment joining $b$ to $p$. It is not in $K$, but it is a limit of points of
$K$ on that segment. Hence $w\mapsto 1/|\kappa(w)-q|$ is continuous and unbounded, and the bouquet
is not pseudocompact.

*Compact neighbourhoods.* Suppose that $N$ is a compact neighbourhood of $a$. It contains all
$(x,z)$ with $d(z,p)<r$, for some $r>0$. Then $\kappa(N)$ is a compact subset of the plane
containing every point of $K$ at distance less than $r$ from $p$. On the leg over $b$ these include
points converging to a point of the segment at an irrational height, which lies outside $K$. This
contradicts the compactness of $\kappa(N)\subseteq K$. $\blacksquare$
