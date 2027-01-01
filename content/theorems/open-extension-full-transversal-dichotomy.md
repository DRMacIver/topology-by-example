---
name: 'The full transversal dichotomy in an open extension'
kind: transfer
operator: open-extension
rule: iff-all
property: full-transversal-dichotomy
status: lean
lean: TopologyByExample.OpenExtension.fullTransversalDichotomy_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ satisfies
the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if $X$ does.

## Proof

*From $X$ to its extension.* At the added point $p$ the union of
any family of rows converges, since the only neighbourhood is the
whole space. At $x\in X$ use the
[theorem for two covering sets](transversal-full-covering-injections.md)
with the inclusions of $X$ and $\{p\}$. The
[original subspace](open-extension-open-subspace.md) has the same
test for convergence to $x$ on its subsets. Every subset of $\{p\}$
converges both to $p$ in the singleton and to $x$ in the extension,
since it is finite. The singleton has no infinite rows. Thus the
dichotomy at $x$ in $X$ suffices in the extension.

*From the extension to $X$.* The full dichotomy
[passes to subspaces](subspace-full-transversal.md). $\blacksquare$
