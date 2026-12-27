---
name: Right factor of Todorčević’s pair
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TodorcevicPairs.Side true
  module: TopologyByExample.Spaces.TodorcevicPairs.Values
forms:
  subject: the right factor of Todorčević’s pair
references:
  - source: todorcevic-1989-partition
    locator: "Theorem 3.1, p. 27"
    note: "The existence theorem for the pair. The presentation here uses coherent functions and a common injection into Cantor space."
---
## Definition

The **right factor of Todorčević’s pair** has underlying set $Y=\omega_1$, the set of [countable ordinals](../../glossary/ordinal-and-cofinality.md). Since $\aleph_1\le 2^{\aleph_0}$, fix an injection $c:\omega_1\to\{0,1\}^{\mathbb N}$. For each $0<\alpha<\omega_1$ choose an enumeration $(b^\alpha_j)_{j\in\mathbb N}$ of the ordinals below $\alpha$, allowing repetitions. Use these same choices on the [left](../todorcevic-left/index.md).

Define $e_\alpha$ recursively by $e_\alpha(\xi)=0$ for $\xi\ge\alpha$ and
$$
 e_\alpha(\xi)=\max\{j,e_{b^\alpha_j}(\xi)\},\qquad
 j=\min\{k:\xi\le b^\alpha_k\}\qquad(\xi<\alpha).
$$
Restricted to their domains $[0,\alpha)$, these form a [coherent sequence of finite-to-one functions](../omega-one/results/coherent-sequence.md).

Write $\alpha\prec\beta$ if the functions differ at some coordinate below $\min\{\alpha,\beta\}$ and $e_\alpha$ takes the smaller value at their first difference. Agreement on the common domain gives no strict comparison. The right factor uses the sets
$$
 I_R(\alpha)=\{\alpha\}\cup\{\beta:\alpha\prec\beta\}.
$$
A basic neighbourhood of $\alpha$ consists of those points of $I_R(\alpha)$ whose codes agree with $c(\alpha)$ for an initial string of bits. More precisely, for $m\in\mathbb N$ put
$$
 B_R(\alpha,m)=\{\beta\in I_R(\alpha):
                c(\beta)(j)=c(\alpha)(j)\text{ for every }j<m\}.
$$
These sets contain $\alpha$ and decrease with $m$. For $\beta\in B_R(\alpha,m)$, [transitivity](../../theorems/todorcevic-pair-order.md) gives $I_R(\beta)\subseteq I_R(\alpha)$. Agreement of the first $m$ bits then gives $B_R(\beta,m)\subseteq B_R(\alpha,m)$, verifying the base condition.

## Description

This is a [first countable](first-countable.md) [Hausdorff](t2.md) [submetrizable](submetrizable.md) space of [cardinality $\aleph_1$](../../theorems/todorcevic-pair-cardinality.md) with [no countable network](countable-network.md). Its finite powers are all [hereditarily separable](../../theorems/todorcevic-pair-hereditarily-separable.md) and [hereditarily Lindelöf](../../theorems/todorcevic-pair-hereditarily-lindelof.md). The product of the [left factor](../todorcevic-left/index.md) with this one [has uncountable spread](../../theorems/todorcevic-pair-product-spread.md) and is [not Lindelöf](../../theorems/todorcevic-pair-product-lindelof.md).
