---
name: Strong fan tightness in pseudoradial spaces
kind: implication
hypotheses: [pseudoradial, countable-fan-tightness]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.FanTightness.strong_of_pseudoradial
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md) has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Suppose $x\in\overline{A_n}$ for all $n$. Choose finite sets $B_n\subseteq A_n$
so that $x\in\overline B$ for $B=\bigcup_n B_n$. If $x\in\overline{\{y\}}$
for some $y\in B_i$, choose $y$ from $A_i$ and choose arbitrarily from
the other sets.

Otherwise every neighbourhood of $x$ meets $B$ in infinitely many points.
Indeed, the closure of a finite subset of $B$ misses $x$, so we can
delete it from the neighbourhood and still meet $B$. Enumerate $B$
without repetitions as $(u_k)$. Give $u_k$ a label $r(k)$ with
$u_k\in B_{r(k)}$. Since each $B_n$ is finite, $r(k)$ tends to infinity.

The point $x$ is a cluster point of $(u_k)$. By pseudoradiality, each
open neighbourhood of $x$ contains
[a subsequential limit](pseudoradial-cluster-subsequence.md) of $(u_k)$.
By [countable tightness](countable-fan-tightness-implies-countable-tightness.md),
there is a countable set $C$ of these limits with $x\in\overline C$.

For each $y\in C$, fix a subsequence converging to $y$. List the points
of $C$ with each appearing infinitely often. At each visit to $y$, take
a term of its subsequence later than any previously used term and with
label larger than every previously used label. For each term $u_k$ taken,
choose it from $A_{r(k)}$, and fill the unused positions arbitrarily.
The chosen points contain a subsequence converging to each $y\in C$.
Their closure therefore contains $C$ and hence $x$. $\blacksquare$
