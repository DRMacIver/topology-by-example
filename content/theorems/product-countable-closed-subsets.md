---
name: Nonempty countable closed subsets of products
kind: general
concerns: {properties: [countable, pseudonormal]}
status: lean
lean: TopologyByExample.RigidChainProduct.countable_closed_iff
---
## Statement

The [product](../operators/product.md) $X\times Y$ contains a
nonempty countable closed set if and only if each factor does.

## Proof

Take $(x,y)$ in such a set $D\subseteq X\times Y$. Its sections
$\{u:(u,y)\in D\}$ and $\{v:(x,v)\in D\}$ are closed by continuity
of the two inclusions. Each contains the corresponding coordinate
of $(x,y)$ and injects into $D$. Conversely, the product of two
nonempty countable closed sets is nonempty, countable and closed.
$\blacksquare$
