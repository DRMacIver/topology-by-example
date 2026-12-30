---
name: The graph of a dense interval colouring
aliases: [The dense colour graph]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ColourGraph.Space
  module: TopologyByExample.Spaces.ColourGraph.OrbitValues
forms:
  subject: the graph of a dense interval colouring
---
## Definition

The space is the graph $X=\{(d,f(d)):d\in D\}\subseteq D\times [0,1]$
with the subspace topology. We describe the construction of $D$ and its
colouring $f$ below. Every colour occurs in [every nonempty open set
of $D$](results/dense-colours.md).

Write $[S]^{\le\omega}$ for the countable subsets of $S$. Use
$$
B=[\mathbb R]^{\le\omega},\quad
M=\omega_1\times\bigl([0,1]\times B\times[B]^{\le\omega}\bigr),
\quad D=[M]^{\le\omega}.
$$
Call the elements of $M$ markers. The first coordinate of a marker is
its rank and the second is its code. A point $d\in D$ has code
$(t,T,\mathcal A)$ if some marker in $d$ carries this code and so does
every marker in $d$ of the same or higher rank. There is at most one
such code. If there is none, use $(0,\varnothing,\varnothing)$.
Put $f(d)=t$.

Write $\mathfrak c=|\mathbb R|$. Choose distinct sets $Q_j\subseteq\mathbb R$
for $j<2^{\mathfrak c}$ and schedule every pair of subsets of $D$
cofinally often along the same ordinal. This is possible since
$|D|=\mathfrak c$. At stage $j$ the unmodified test
$r_j(d)$ asks whether $T\cap Q_j\in\mathcal A$.

Start with the tests $m\in d$ for $m\in M$. At each stage, use as
basic open sets the solutions of countably many yes or no
requirements on the tests available so far. When the scheduled pair
$(E_j,U_j)$ consists of a nowhere dense set and an open set
containing it in this topology, add the test
$$
b_j(d) \iff d\in E_j\ \lor\ (d\in U_j\land r_j(d)).
$$
Otherwise add $b_j=r_j$. Use all the tests in the final topology of $D$.

## Description

The result is a [completely normal](completely-normal.md),
[totally separated](totally-separated.md) space
in which [every countable subset is closed](countable-sets-closed.md).
There is [no nonempty compact set of countable character](results/compact-character.md).
The fibres above 0 and 1 are [disjoint zero sets with no clopen
separator](results/endpoint-fibres.md).
Every homeomorphism of the graph [preserves the union of these two
fibres](../../theorems/dense-interval-graph-endpoints.md), and the graph
[does not have open orbits](open-orbits.md).

The graph is [hereditarily paracompact](hereditarily-paracompact.md) but
[not strongly paracompact](strongly-paracompact.md). Every subspace is a
[D-space in the sense of van Douwen](results/hereditarily-d-space.md).
It is [not monotonically normal](monotonically-normal.md). Its
[weight is $2^{\mathfrak c}$](results/maximal-bases.md) and its
[network weight is $\mathfrak c$](results/cardinal-invariants.md).

Its [covering dimension is one](results/covering-dimension.md). It is
[strongly Choquet](strongly-choquet.md) and
[completely Baire](completely-baire.md), and
[every open set has a dense cozero subset](results/dense-cozero.md).

The horizontal space $D$ is a [P-space](../../properties/p-space.md), since
its basic open sets allow countably many requirements. It is Baire because
[dense open requirements preserve every colour](../../theorems/dense-colours-under-countable-refinement.md).
Its original tests separate points. The modified tests put [clopen neighbourhoods around nowhere dense
sets](results/nowhere-dense-cuts.md). Keeping all colour classes dense
through this refinement is the key to the obstruction on the graph.
