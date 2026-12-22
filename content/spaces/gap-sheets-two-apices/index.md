---
name: Two sheets over a Hausdorff gap with two apices
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.GapSheets Set.univ"
  module: TopologyByExample.Spaces.GapSheets
forms:
  subject: the space of two sheets over a Hausdorff gap with two apices
---
## Definition

Fix a [Hausdorff gap](../../theorems/hausdorff-gap.md) $(A_\alpha,B_\alpha)_{\alpha<\omega_1}$. Here $A_\alpha$ and $B_\alpha$ are disjoint subsets of $\mathbb N$. For $\beta<\alpha$ the sets $A_\beta\setminus A_\alpha$ and $B_\beta\setminus B_\alpha$ are finite, and $A_\alpha\setminus A_\beta$ is infinite. No set $L\subseteq\mathbb N$ contains all but finitely many points of every $A_\alpha$ and meets every $B_\alpha$ in a finite set.

The points of the space $X$ are the pairs $(n,l)$ with $n\in\mathbb N$ and $l\in\{0,1\}$, a point $e_\alpha$ for every [countable ordinal](../omega-one/index.md) $\alpha$, and two *apices* $\infty_0$ and $\infty_1$. The *sheet* with label $l$ is the set
$$H_l=\{(n,l):n\in\mathbb N\}\cup\{\infty_l\}.$$

The points $(n,l)$ and the point $e_0$ are isolated. The basic neighbourhoods of $e_\alpha$, for $\alpha>0$, are the sets
$$N(\beta,\alpha,F)=\{e_\xi:\beta<\xi\le\alpha\}\cup\bigl(((A_\alpha\setminus A_\beta)\times\{0,1\})\setminus F\bigr)$$
with $\beta<\alpha$ and $F$ a finite set of isolated points. The basic neighbourhoods of $\infty_l$ are the sets
$$V_l(S)=\{\infty_l\}\cup\bigl((\mathbb N\setminus S)\times\{l\}\bigr),$$
where $S\subseteq\mathbb N$ is a set that meets every $B_\alpha$ in a finite set.

A set is open if it contains a basic neighbourhood of each of its points. The intersection of two open sets is open: $V_l(S)\cap V_l(S')=V_l(S\cup S')$, and for $\beta\le\gamma<\alpha$ the set $N(\beta,\alpha,F)\cap N(\gamma,\alpha,F')$ contains $N(\gamma,\alpha,F'')$, where $F''$ is the union of $F$, $F'$ and the finite set $(A_\beta\setminus A_\gamma)\times\{0,1\}$. The basic neighbourhoods are themselves open. For $V_l(S)$ this is immediate, and for $N(\beta,\alpha,F)$ it holds because $A_\xi\setminus A_\alpha$ is finite for $\xi\le\alpha$.

## Description

Every set $A_\alpha$ meets every $B_\beta$ in a finite set, but every set that contains all but finitely many points of every $A_\alpha$ has infinite intersection with some $B_\beta$. For this reason the points $e_\alpha$ can be separated from the apices one at a time, but not all together. The space is [Hausdorff](t2.md) and [semiregular](semiregular.md), but it is [not Urysohn](urysohn.md), as the two apices do not have disjoint closed neighbourhoods.

The space is [Fréchet–Urysohn](frechet-urysohn.md) and has [countable strong fan tightness](countable-strong-fan-tightness.md). It is [separable](separable.md), [scattered](scattered.md), [totally disconnected](totally-disconnected.md) and [countably paracompact](countably-paracompact.md). The space is not regular, since [regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md). A [first-countable Hausdorff space that is countably paracompact is regular](../../theorems/r1-first-countable-countably-paracompact-implies-regular.md), so the space is not first countable.
