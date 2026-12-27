---
name: 'A metric from local countability'
order: 18
status: lean
lean: TopologyByExample.MooreGraphs.Data.metrizable_of_locallyCountable
---
## Statement

If $X(A)$ is locally countable, it is metrizable.

## Proof

Choose a countable star $U_x$ at each vertex. Join two labels
when their chosen stars intersect. Each point of $U_x$ belongs
to at most two chosen stars, so each label has at most countably
many neighbours. Each component is countable by iterating the
operation of taking neighbours and then taking the union over
finitely many steps of arbitrary length.

Number the labels injectively by natural numbers within each
component. Shrink $U_x$ to a star missing $U_y$ for every
earlier neighbour $y$. Only finitely many neighbours precede
$x$, and for each only finitely many edges are shared. The
resulting stars are pairwise disjoint. Their thresholds pass the
[metrizability test](metrizability.md). $\blacksquare$
