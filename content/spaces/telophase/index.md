---
name: Telophase space
aliases: [telophase topology, interval with two right endpoints]
cross_ids:
  steen-seebach: [73]
  pi-base: S000065
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Telophase"
  module: TopologyByExample.Spaces.Telophase
forms:
  subject: the telophase space
---
## Definition

Let $I = [0, 1]$ be the [unit interval](../unit-interval/index.md). Take two copies $I \times \{0\}$
and $I \times \{1\}$, give their union the topology of the disjoint sum, and identify $(t, 0)$ with
$(t, 1)$ whenever $t \ne 1$. The **telophase space** $X$ is the quotient space. Write $[t, k]$ for
the class of $(t, k)$. A point $t < 1$ gives a single point $t = [t, 0] = [t, 1]$ of $X$, and the
endpoint $1$ gives the two points $1 = [1, 0]$ and $1^* = [1, 1]$. So $X$ is $I$ with a second right
endpoint $1^*$.

For $k \in \{0, 1\}$ write $\varphi_k(t) = [t, k]$. A set $U \subseteq X$ is open exactly when
$\varphi_0^{-1}(U)$ and $\varphi_1^{-1}(U)$ are open in $I$. Equivalently, the points $t < 1$ have
their usual neighbourhoods in $I$, and the sets
$$\{1\} \cup (a, 1), \qquad \{1^*\} \cup (a, 1), \qquad 0 \le a < 1,$$
form neighbourhood bases at $1$ and at $1^*$: these are exactly the conditions for both preimages
to be open.

## Description

[Removing either endpoint leaves a copy of $I$](results/removing-an-endpoint.md). The space is
[T₁](t1.md), [compact](compact.md), [second countable](second-countable.md),
[path connected](path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md), but
[not injectively path connected](injectively-path-connected.md). Its
two endpoints have the same punctured neighbourhoods, so by the theorem on
[points with the same punctured neighbourhoods](../../theorems/twin-points.md) and
[its consequences](../../theorems/closure-neighbourhood-regular-open.md) every neighbourhood of $1$
meets every neighbourhood of $1^*$: the space is not Hausdorff, and it is
[not semiregular](semiregular.md). The two copies of $I$ are
[compact sets whose intersection is not compact](results/compact-sets-noncompact-intersection.md).
The map $[t, k] \mapsto t$ is a nonconstant continuous real function, so the space is
[not strongly connected](strongly-connected.md).
