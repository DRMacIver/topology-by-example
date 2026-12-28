---
name: 'The clopen relation of distinct twins'
order: 2
status: lean
lean: TopologyByExample.IsolatedTwins.Data.clopen_of_subset_pairs
---
## Statement

Every subset of
$$
R=\{(x,y)\in K^2:p(x)=p(y),\ x\ne y\}
$$
is clopen in $K^2$.

## Proof

Both entries of a pair in $R$ have the same code in $A$, so
their singleton patches are open. Hence every such pair is
isolated in $K^2$. The complement of $R$ is open as well.
Different codes are separated by cylinders. At $(x,x)$ take
the square of a [cut](cuts.md) on which $p$ is injective.
This proves the assertion since the complement of any subset
of $R$ is the union of the complement of $R$ and a collection
of isolated points. $\blacksquare$
