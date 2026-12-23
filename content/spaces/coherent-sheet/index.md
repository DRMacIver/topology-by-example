---
name: Coherent sheet
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CoherentSheet"
  module: TopologyByExample.Spaces.CoherentSheet
forms:
  subject: the coherent sheet
---
## Definition

For $\alpha<\omega_1$ let $h_\alpha\colon\alpha\to\mathbb N$ be the functions of the [coherent sequence of finite-to-one functions](../omega-one/results/coherent-sequence.md). So for every $n$ there are only finitely many $\xi<\alpha$ with $h_\alpha(\xi)\le n$, and for $\beta<\alpha$ there are only finitely many $\xi<\beta$ with $h_\alpha(\xi)\ne h_\beta(\xi)$. Let $P=\omega_1\times\mathbb N$. For $\alpha<\omega_1$ let
$$A_\alpha=\{(\xi,n)\in P:\xi<\alpha,\ n\ge h_\alpha(\xi)\},\qquad B_\alpha=\{(\xi,n)\in P:\xi<\alpha,\ n<h_\alpha(\xi)\}.$$

The points of the space $X$ are the elements of $P$, a point $e_\alpha$ for every countable ordinal $\alpha$, and one more point $\infty$, the *apex*. The points of $P$ and $e_0$ are isolated. A point $e_\alpha$ with $\alpha>0$ has the basic neighbourhoods
$$N(\beta,\alpha,F)=\{e_\xi:\beta<\xi\le\alpha\}\cup\bigl((A_\alpha\setminus A_\beta)\setminus F\bigr)$$
for $\beta<\alpha$ and finite $F\subseteq P$. The apex has the basic neighbourhoods
$$V(S)=\{\infty\}\cup(P\setminus S)$$
for the sets $S\subseteq P$ that meet every $B_\alpha$ in a finite set.

These sets form neighbourhood bases. For $\beta\le\gamma<\alpha$ the set $A_\beta\setminus A_\gamma$ is [finite](../coherent-sheet/results/sets-in-the-sheet.md), and $N(\gamma,\alpha,F\cup(A_\beta\setminus A_\gamma))\subseteq N(\beta,\alpha,F)$. So the intersection of two of the sets at $e_\alpha$ contains a third one. For the apex $V(S)\cap V(S')=V(S\cup S')$.

The basic neighbourhoods are open. For $V(S)$ this is clear. If $\beta<\xi\le\alpha$, then $A_\xi\setminus A_\alpha$ is [finite](../coherent-sheet/results/sets-in-the-sheet.md), and $N(\beta,\xi,F\cup(A_\xi\setminus A_\alpha))\subseteq N(\beta,\alpha,F)$.

## Description

The space is [totally separated](totally-separated.md), but it is [not semiregular](semiregular.md): the closure of every neighbourhood of the apex contains an open set that contains points $e_\alpha$. It is [countably compact](countably-compact.md) and [scattered](scattered.md).

The space is [Fréchet–Urysohn](frechet-urysohn.md) and has [countable strong fan tightness](countable-strong-fan-tightness.md), but it is [not first countable](first-countable.md). It does [not satisfy the countable chain condition](countable-chain-condition.md).
