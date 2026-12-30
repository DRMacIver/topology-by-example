---
name: Rigid bridged line
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LineBridges.Example.RigidLine
  module: TopologyByExample.Spaces.LineBridges.Examples
forms:
  subject: the rigid bridged line
---
## Definition

Take $S=\{m\sqrt2:m\in\mathbb N\}$, including $0$.
In each row $s\in S$ use the marks $p_{sn}=s+q_n$. Here
$(q_n)$ is the following enumeration of the rationals.
Choose an enumeration $(r_n)$ of the nonintegral rationals without
repetition and put
$$
q_{3n}=n,\qquad q_{3n+1}=-n-1,\qquad q_{3n+2}=r_n.
$$
Distinct elements of $S$ have irrational difference, so all marks are distinct.

Keep the ordinary real line open. Add one point $b_{sn}$ for each
row and each $n\in\mathbb N$. Its basic neighbourhoods are
$$
\{b_{sn}\}\cup(p_{sn}-\epsilon,p_{sn})
           \cup(p_{s,n+1},p_{s,n+1}+\epsilon)
\qquad(\epsilon>0).
$$

## Description

This is a [strongly connected](strongly-connected.md) space with
[real charts](locally-one-euclidean.md). Every homeomorphism is a
[translation by some $t$ with $t+S=S$](../../theorems/translated-line-bridge-periods.md).
Since $S$ has a
least element, the space is [rigid](rigid.md). Yet shifting every
row forward by one gives a
[continuous map without a fixed point](fixed-point-property.md).

Using [rational multiples of $\sqrt2$](../periodic-bridged-line/index.md)
instead gives a space with an infinite group of translations.
