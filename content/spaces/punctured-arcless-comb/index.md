---
name: Punctured arcless comb
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ArclessComb.Punctured
  module: TopologyByExample.Spaces.ArclessComb
forms:
  subject: the punctured arcless comb
---
## Definition

Let $K$ be the [iterated radial sine continuum](../arcless-hereditarily-decomposable-continuum/index.md)
and choose a [countable dispersion set](../arcless-hereditarily-decomposable-continuum/has-countable-dispersion-set.md)
$C$ in $K$. Fix $p\in K\setminus C$ and a sequence $(u_n)_{n\geq 0}$ in
$K\setminus(C\cup\{p\})$ converging to $p$. These choices are possible because
$K$ is a nondegenerate [connected](../arcless-hereditarily-decomposable-continuum/connected.md)
[compact](../arcless-hereditarily-decomposable-continuum/compact.md)
[metric space](../arcless-hereditarily-decomposable-continuum/metrizable.md).
It has [no isolated points](../../theorems/connected-t1-has-isolated-point-implies-subsingleton.md).
The complement of each singleton is therefore dense and open. Since $K$ is
[a Baire space](../../theorems/regular-weakly-locally-compact-implies-baire.md),
the complement of any countable subset is dense.

Set $A=\{u_n:n\geq 0\}$ and $D=A\cup\{p\}$. In $K^2$ consider the comb
$$
H=(K\times\{p\})\cup(D\times K).
$$
Its spine is $K\times\{p\}$, and the teeth $\{u_n\}\times K$ approach
the limit tooth $\{p\}\times K$.

The **punctured arcless comb** is the subspace
$$
Y=H\setminus\{(p,u_0)\}
$$
of $K^2$. The missing point lies on the limit tooth, off the spine.

## Description

The comb $Y$ is [locally compact](locally-compact.md) and [metrizable](metrizable.md),
but [not compact](compact.md). It remains [connected](connected.md) after
the puncture. It has a [countable dispersion set](has-countable-dispersion-set.md),
and every [path is constant](totally-path-disconnected.md).
Deleting the rest of the limit tooth except for its foot gives the
[arcless comb with the limit tooth deleted](../deleted-arcless-comb/index.md).
