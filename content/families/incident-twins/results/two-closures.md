---
name: 'Two sequential closures give ordinary closure'
order: 18
status: lean
lean: TopologyByExample.IncidentTwins.Graph.second_closure
---
## Statement

For $S\subseteq X$ let $s(S)$ be the set of limits of sequences
of points of $S$. Then $s(s(S))=\overline S$.

## Proof

The inclusion $s(s(S))\subseteq\overline S$ follows because a
closed set contains all limits of its sequences.

*Capturing anchor limits.* Every anchor in $\overline S$ is in
$s(S)$, by choosing a point of $S$ in each of the
[decreasing tails](tails.md) there. Put
$F=\overline{s(S)\cap K}^{\,K}$. Then $S\cup F$ is closed in $X$.
Its old trace is $F$, and every anchor outside it lies outside
$\overline S$, so has a tail avoiding $S$. This tail also avoids
$F$ since its only old point is the anchor itself.

*Capturing all remaining limits.* The old subspace
[is first countable](../../isolated-twin-deletions/values/first-countable.md),
so each point of $F$ is a limit of a sequence in $s(S)\cap K$.
Consequently $S\cup F\subseteq s(s(S))$, proving the reverse inclusion. $\blacksquare$
