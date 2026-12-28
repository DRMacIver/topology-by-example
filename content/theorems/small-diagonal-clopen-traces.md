---
name: Clopen traces and small diagonals
kind: general
concerns:
  properties: [small-diagonal, t1]
status: lean
lean: TopologyByExample.SmallDiagonal.of_clopen_traces
---
## Statement

Let $R$ be a closed discrete subset of a [$T_1$ space](../properties/t1.md)
$X$. Write $D=X\setminus R$. Suppose every subset of $D$ of cardinality
at most $\mathfrak c$ is the trace on $D$ of a clopen subset of $X$.
Then $X$ has a [small diagonal](../properties/small-diagonal.md).

## Proof

From an uncountable set of pairs off the diagonal take $\aleph_1$ pairs.
Give the points of $D$ occurring in these pairs distinct binary sequences
as labels. For each $n$ the points so labelled with $n$-th bit $1$ form
a set of size at most $\mathfrak c$. Extend it to a clopen set $U_n$
with that trace on $D$. Membership in the $U_n$ gives every point of
$X$ a label, extending those already assigned.

If some bit distinguishes the entries of uncountably many pairs, keep
those pairs. Their closure misses the diagonal since the two values of
that bit define disjoint clopen sets. Otherwise discard all pairs whose
labels differ. This discards only countably many pairs.

Every remaining pair has at least one entry in $R$, since the original
labels were distinct. At $x\in D$ the open set $D$ therefore contains
no such pair of entries. At $x\in R$ take an open neighbourhood meeting
$R$ only at $x$. Delete from it the unique originally labelled point
of $D$ with the label of $x$, if there is one. This still gives an open
neighbourhood, by $T_1$, and now it contains no two entries of a
remaining pair. Thus the closure misses the diagonal. $\blacksquare$
