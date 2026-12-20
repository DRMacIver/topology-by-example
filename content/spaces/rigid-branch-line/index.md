---
name: Rigid branching line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidBranchLine.Space
  module: TopologyByExample.Spaces.RigidBranchLine
forms:
  subject: the rigid branching line
---
## Definition

Let $H$ consist of all finitely supported maps $h\colon\mathbb Q\to\mathbb N$.
Fix an injection $c\colon\mathbb Q\times H\to\mathbb N$, possible since $H$
is countable. Write $h_{<q}$ for the map obtained by setting $h$ equal to
zero on $[q,\infty)$. Call $h$ a *history* if
$$
h(q)<2+c(q,h_{<q})\qquad(q\in\mathbb Q).
$$

A point is a pair $(t,h)$ with $t\in\mathbb R$ and $h$ a history vanishing
above $t$. Each history $b$ gives a path
$$
g_b(t)=(t,b_{\le t}),
$$
where $b_{\le t}$ agrees with $b$ up to and including $t$ and is zero
thereafter. This truncation still satisfies the bound, since the earlier
choices for each retained value are unchanged. Declare a set $U$ open
when $g_b^{-1}(U)$ is open in $\mathbb R$ for every history $b$.

## Description

Every path gives an [open copy of the line](locally-one-euclidean.md).
The number of choices at a rational coordinate records that coordinate
and the earlier choices. These numbers force every homeomorphism to
[fix every point](rigid.md).
