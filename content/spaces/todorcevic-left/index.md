---
name: Left factor of Todorčević’s pair
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TodorcevicPairs.Side false
  module: TopologyByExample.Spaces.TodorcevicPairs.Values
forms:
  subject: the left factor of Todorčević’s pair
references:
  - source: todorcevic-1989-partition
    locator: "Theorem 3.1, p. 27"
    note: "The existence theorem for the pair. The presentation here uses coherent functions and a common injection into Cantor space."
---
## Definition

The **left factor of Todorčević’s pair** has underlying set $X=\omega_1$, the set of [countable ordinals](../../glossary/ordinal-and-cofinality.md). Fix an injection $c:\omega_1\to\{0,1\}^{\mathbb N}$, possible since $2^{\aleph_0}\ge\aleph_1$. We use the same injection and the same ordinal enumerations for the [right factor](../todorcevic-right/index.md).

For each $0<\alpha<\omega_1$ enumerate the ordinals below $\alpha$ as $b^\alpha_0,b^\alpha_1,\ldots$, allowing repetitions. By recursion define $e_\alpha(\xi)=0$ for $\xi\ge\alpha$. For $\xi<\alpha$, let $j$ be the least index with $\xi\le b^\alpha_j$ and set
$$
 e_\alpha(\xi)=\max\{j,e_{b^\alpha_j}(\xi)\}.
$$
These are the [coherent finite-to-one functions](../omega-one/results/coherent-sequence.md) on their respective domains $[0,\alpha)$.

Write $\beta\prec\alpha$ if $e_\beta$ and $e_\alpha$ differ somewhere below $\min\{\beta,\alpha\}$ and $e_\beta$ is smaller at the first such coordinate. If the two functions agree throughout the common domain there is no strict comparison. Put
$$
 I_L(\alpha)=\{\alpha\}\cup\{\beta:\beta\prec\alpha\}.
$$
For $\alpha<\omega_1$ and $m\in\mathbb N$ put
$$
 B_L(\alpha,m)=\{\beta\in I_L(\alpha):
             c(\beta)(j)=c(\alpha)(j)\text{ for every }j<m\}.
$$
Give $X$ the topology with these sets as basic neighbourhoods at $\alpha$. They decrease as $m$ increases and contain $\alpha$. If $\beta\in B_L(\alpha,m)$, then $I_L(\beta)\subseteq I_L(\alpha)$ by [transitivity](../../theorems/todorcevic-pair-order.md) and the codes agree through the first $m$ bits. Thus $B_L(\beta,m)\subseteq B_L(\alpha,m)$, as required for a base.

## Description

The space is [first countable](first-countable.md), [Hausdorff](t2.md) and [submetrizable](submetrizable.md), with [cardinality $\aleph_1$](../../theorems/todorcevic-pair-cardinality.md). It has [no countable network](countable-network.md), although all its finite powers are [hereditarily separable](../../theorems/todorcevic-pair-hereditarily-separable.md) and [hereditarily Lindelöf](../../theorems/todorcevic-pair-hereditarily-lindelof.md). In its product with the [right factor](../todorcevic-right/index.md), the [diagonal is closed, discrete and uncountable](../../theorems/todorcevic-pair-diagonal.md). The product is [not Lindelöf](../../theorems/todorcevic-pair-product-lindelof.md).
