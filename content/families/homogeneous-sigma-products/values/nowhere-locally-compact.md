---
property: nowhere-locally-compact
value: true
when: [hausdorff]
status: lean
lean: TopologyByExample.HomogeneousSigma.nowhereLocallyCompact
---
Suppose a compact set $K$ contains a neighbourhood of $x$. Choose
a finite $F\subseteq A$ such that every tuple agreeing with $x$ on
$F$ belongs to $K$. In the Hausdorff power $X^A$ the set $K$ is closed.
Choose $y\in X^A$ agreeing with $x$ on $F$ and differing from $b$
everywhere else. Keep the entries of $y$ on finite supersets of $F$
and use the base elsewhere. The resulting tuples belong to $K$ and
converge to $y$ as the finite sets increase. This is impossible,
since $y$ has uncountable support. $\blacksquare$
