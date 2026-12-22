---
name: 'Analytic compact traces and countable generation'
kind: general
concerns:
  properties: [k1-space, k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.compactTraces.analytic_iff_countablyGenerated
references:
  - source: mira-tall-analytic-ideals
    locator: 'Theorem on tall analytic Ramsey ideals'
---
## Statement

Let $f\colon\mathbb N\to X$ be a sequence in a
[compactly coherent](../properties/k1-space.md)
[$k$-Menger](../properties/k-menger.md) space. Its *compact traces* form
the ideal
$$
J=\{s\subseteq\mathbb N : f[s]\subseteq K
     \text{ for some compact }K\subseteq X\}.
$$
Identify sets with their characteristic functions in $2^{\mathbb N}$.
Then $J$ is analytic if and only if it is countably generated.

Here *analytic* means a continuous image of $\mathbb N^{\mathbb N}$
with the product of the discrete topologies, and *countably generated*
means that some sequence in $J$ is cofinal under inclusion.

## Proof

*Countable generation implies analyticity.* If $(A_n)$ is cofinal,
$J$ is the union of the closed sets $\{s:s\subseteq A_n\}$, hence
analytic.

*Analyticity implies countable generation.* Call sets outside $J$
positive. First we show that each positive $S$ contains an infinite
set meeting every member of $J$ finitely. The ideal
$I=\{t:t\cap S\in J\}$ is proper and analytic, since intersecting
with $S$ is continuous. Each $I$-positive set has a $J$-positive
intersection with $S$. By the [homogeneous set theorem](compact-traces-ramsey.md)
every two-colouring of its pairs therefore admits an $I$-positive
homogeneous set. The theorem that no tall analytic ideal has this
Ramsey property gives an infinite set with no infinite subset in $I$.
Its intersection with $S$ is infinite and has the required property.

Choose a continuous surjection $F\colon\mathbb N^{\mathbb N}\to J$.
Call a set of parameters $E$ *bounded* if some sequence in $J$ bounds
all its outputs by inclusion, each output lying in at least one term.
A countable union of bounded sets is bounded.

Suppose $J$ has no countable cofinal family. Starting with the whole
parameter space at the root, assign an unbounded set $E_s$ to each
finite string $s$ of natural numbers. At a node $s$ let
$$
R=\{i:\{z\in E_s:i\in F(z)\}\text{ is unbounded}\}.
$$
Then $R$ is positive. Otherwise the outputs contained in $R$ are
bounded by $R$ itself, and the remaining parameters lie in the
countably many bounded families indexed by $i\notin R$.

Choose distinct $i_{s,j}\in R$ forming an infinite set meeting every
member of $J$ finitely. Label the edge to the $j$th child by
$f(i_{s,j})$. For that child restrict $E_s$ to parameters whose
outputs contain $i_{s,j}$, then fix coordinate $|s|$ of the parameter
so that the remaining family is still unbounded. This is possible by
closure of bounded families under countable unions.

Every branch has all its labels in a compact set. Indeed, choose a
parameter at each node along the branch. These parameters converge
coordinatewise, since one more coordinate is fixed at each step.
By continuity the output at their limit contains every index chosen
along the branch.

*Escaping the bounds.* At any node, only finitely many outgoing labels,
counted with multiplicity, lie in any given compact set. Each compact
$K$ even has an open neighbourhood containing only finitely many of
these labels. Its saturation, the intersection of its open supersets,
is compact since a finite union of open sets covering $K$ covers its
saturation too. Discard the finitely many labels in the saturation and
take the complement of the union of the closures of the remaining
singletons. This contains $K$. Each compact $L$ meets only finitely
many of those closures, since their labels belong to the saturation
of $L$. Compact coherence makes the complement open.

For each $n$ take the open sets $V$ for which the $n$th digit is
bounded among branches with all labels in $V$. These form a $k$-cover.
Indeed, for compact $K$ take the neighbourhood above at the root,
then intersect with such neighbourhoods at the finitely many possible
children. Continuing through level $n$ bounds the $n$th digit. The
whole space gives no such bound.

Make finite selections from these covers with union a $k$-cover.
At each $n$ choose a digit exceeding all bounds selected there.
The resulting branch has all its labels in a compact set, yet no
selected open set contains them all. This contradiction proves
countable generation. $\blacksquare$
