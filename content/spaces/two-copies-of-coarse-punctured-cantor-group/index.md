---
name: 'Two copies of the coarse topology on the punctured Cantor group'
aliases: []
construction:
  operator: product
  args: [finite-discrete, coarse-punctured-cantor-group]
forms:
  subject: 'two copies of the coarse topology on the punctured Cantor group'
---
## Definition

Let $W$ be [the punctured Cantor group with its coarse topology](../coarse-punctured-cantor-group/index.md) and give $D=\{0,1\}$ the
[discrete topology](../finite-discrete/index.md). Take the [product](../../operators/product.md) $D\times W$. A set $U$ is
open precisely when $\{x\in W:(d,x)\in U\}$ is open in $W$ for both $d\in D$.

## Description

The sets $\{d\}\times W$ are open and closed, and each of them is a copy of the
[hyperconnected](../coarse-punctured-cantor-group/hyperconnected.md) space $W$. As $W$ has a
[torsion homeomorphism group](../coarse-punctured-cantor-group/torsion-homeomorphism-group.md), so does $D\times W$, by the theorem on
[finitely many copies of a connected space](../../theorems/product-discrete-torsion-homeomorphism-group.md).
The space is [not strongly 2-homogeneous](../../theorems/product-discrete-not-strongly-2-homogeneous.md), although
$W$ [is](../coarse-punctured-cantor-group/strongly-2-homogeneous.md).
