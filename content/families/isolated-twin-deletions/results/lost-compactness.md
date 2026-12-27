---
name: 'The local compactness obstruction'
order: 18
when: [boundary]
status: lean
lean: TopologyByExample.IsolatedTwins.Data.not_weakly_locally_compact
---
## Statement

If the ambient system admits lower selections and
$\overline K\setminus K$ is uncountable, then some point of
$K$ has no compact neighbourhood.

## Proof

Let $B=\overline K\setminus K$. Its projection is uncountable
since each code has at most two preimages. Apply lower selection
to the constant list $B$. The resulting sequence in $B$ converges
to a point $x$ of $K$.

If $L$ were a compact neighbourhood of $x$ in $K$, there would
be an ambient open $V\ni x$ with $V\cap K\subseteq L$. Choose a
term of the sequence in $V$. The set $L$ is closed in the
Hausdorff ambient space, so $V\setminus L$ is a neighbourhood
of that term disjoint from $K$, a contradiction. $\blacksquare$
