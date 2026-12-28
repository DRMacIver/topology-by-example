---
name: Omitting a label in a finite power
status: lean
lean: TopologyByExample.PowerThreshold.lindelof_pattern
order: 2
references:
  - {source: okunev-tamano-1996, locator: 'Theorem 1.12', note: 'Criterion for Lindelöf powers of a real line with extra isolated points. The theorem numbers have not been checked against the paper.'}
---
## Statement

Let $I$ be finite and $a:I\to J$ omit a label $j$. In $X_J^I$ the
subspace of tuples whose coordinate at $i$ belongs to summand $a(i)$
is [Lindelöf](../../../properties/lindelof.md).

## Proof

Let $L$ be the line with the usual neighbourhoods on $E_j$ and all
other points isolated. We prove by induction that $L^n$ is Lindelöf,
the case $n=0$ being immediate. For an open cover of $L^n$ let $W$
be the union of the Euclidean open sets covered by countably many
members of the cover. By second countability $W$ itself is so covered.
Every tuple in $E_j^n$ belongs to $W$ since there the two topologies
give the same neighbourhoods.

Suppose $F=\mathbb R^n\setminus W$ is nonempty. Every nonempty
relatively open piece of $F$ contains two points differing in every
coordinate. Indeed, fix a point in the piece. Each hyperplane obtained
by fixing one of its coordinates is covered by countably many members,
by induction. If these finitely many hyperplanes covered $V\cap F$
for a Euclidean open set $V$, adding the countable cover of $W$ would
give $V\subseteq W$.

Now build a binary tree of nonempty relatively open pieces of $F$.
At each step choose the two points just described and take small
relative balls about them. Choose their closures inside the parent
with disjoint projections in each coordinate, and make the diameters
at depth $m$ at most $2^{-m}$. Completeness gives a point on each
branch. Distinct branches differ in every coordinate, so a set of
fewer than $\mathfrak c$ reals can meet the coordinates of fewer than
$\mathfrak c$ branches. Hence $F$ is fat, contradicting
$F\cap E_j^n=\varnothing$.

Finally, $E_j$ consists of ordinary points in each of the summands
$a(i)$. Sending the $i$th copy of $L$ to that summand by the identity
on real coordinates gives a continuous surjection from $L^I$ onto
the required subspace. $\blacksquare$
