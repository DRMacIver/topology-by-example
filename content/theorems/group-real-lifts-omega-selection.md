---
name: Selecting from ω-covers using real homomorphisms
kind: general
concerns:
  properties: [completely-regular, menger, rothberger, omega-menger, omega-rothberger]
  operators: [free-topological-group, free-abelian-topological-group]
status: lean
lean: TopologyByExample.MarkovFree.omega_wins_of_wins
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md).
Suppose $G$ is a group with a topology, $\iota\colon X\to G$ has
algebraically generating image, and each continuous $f\colon X\to\mathbb R$
equals $h\circ\iota$ for some continuous homomorphism
$h\colon G\to(\mathbb R,+)$.

* If $G$ is [Menger](../properties/menger.md), then $X$ is
  [$\omega$-Menger](../properties/omega-menger.md).
* If $G$ is [Rothberger](../properties/rothberger.md), then $X$ is
  [$\omega$-Rothberger](../properties/omega-rothberger.md).

The implications also hold for winning strategies in the corresponding
cover games. Each turn the first player presents a cover and the
second selects finitely many members in the first case or one in the
second. On $G$ the covers played are nonempty open covers and the
second player wins if the selections cover $G$. On $X$ the covers
played and the required family of selections are $\omega$-covers.
If the second player on $G$ needs only the turn number
and the covers so far, the last two covers, or just the current cover,
the same information suffices on $X$.

## Proof

To each $\omega$-cover $\mathcal U$ of $X$ associate the
[open cover of $G$ by real homomorphisms](lindelof-group-real-lifts-omega-cover.md).
Its members are the sets $W=\{g:h(g)<1\}$ where $h$ is a continuous
homomorphism, $h\circ\iota$ is nonnegative, and $h\circ\iota$ equals
one off some $V\in\mathcal U$. For each $\mathcal U$ and $W$ fix
one such pair $(V,h)$.

Apply the selection rule on $G$ to these covers. Replace each selected
$W$ by its chosen $V$ from the corresponding $\mathcal U$. This
preserves the restriction to finite or single choices. Translating
a cover and translating the response both depend only on the current
cover and the response to it, so the strategy uses no extra history.

Given a finite $S\subseteq X$, multiply the $\iota(x)$ for $x\in S$
in any order, without inverses. Some selected $W$ contains the product,
so $\sum_{x\in S}h(\iota(x))<1$. All summands are nonnegative and any
$x$ outside the corresponding $V$ would contribute one. Thus $S\subseteq V$,
as required. $\blacksquare$
