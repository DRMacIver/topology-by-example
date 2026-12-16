---
name: 'Second countable generalized ordered spaces embed in the real line'
kind: implication
hypotheses: [go-space, second-countable]
conclusion: embeddable-in-real-line
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.embedsReal
cross_ids:
  pi-base: [T000463]
---
## Statement

Every second countable generalized ordered space embeds in the real line.

## Proof

Fix a convex neighbourhood $V$ of $x$. Construct a continuous
nondecreasing map $g$ to $[0,1]$ equal to $1$ at $x$ and zero below
$V$. If $V$ contains some $a<x$, use a monotone Urysohn function for
$a,x$ in the order topology. This topology is coarser than the given
one. Otherwise $[x,\infty)$ is clopen, so use its indicator. Reversal
gives a nonincreasing map $h$ equal to $1$ at $x$ and zero above $V$.
Then $f=g-h$ is nondecreasing, vanishes at $x$, and takes values in
$[-1,1]$, with $|f|=1$ outside $V$.

Cover each member of a countable base by sets $f^{-1}((-1,1))$
obtained in this way using convex neighbourhoods inside the member.
Keep a countable subcover for each and list the resulting functions
as $f_n$, repeating if necessary. We may assume the space nonempty.

The series $F=\sum_n 2^{-n}f_n$ converges uniformly and is continuous.
Since all the functions are nondecreasing,
$$
2^{-n}|f_n(y)-f_n(x)|\le |F(y)-F(x)|.
$$
Thus the topology induced by $F$ makes every $f_n$ continuous and
therefore contains the original base. The topologies agree and, since
points are distinguishable, $F$ is injective.
$\blacksquare$
