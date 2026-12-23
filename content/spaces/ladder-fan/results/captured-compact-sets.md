---
name: Capturing the compact sets
order: 2
status: lean
lean: TopologyByExample.LadderFan.capturing
---
## Statement

The compact sets of the [fan](../index.md) are [captured](../../../theorems/captured-compact-sets-sum-k-menger.md).

## Proof

We use the notation of the [definition](../index.md). Let open sets $\Phi_n(K)\supseteq K$ be given for $n\in\mathbb N$
and compact $K$.

For finite $F\subseteq\omega_1$ the set $K_F=\{p\}\cup\bigcup_{\alpha\in F}(R_\alpha\cup\{\alpha\})$ is compact, since a
neighbourhood of $p$ contains all but finitely many of its points. An open set containing $p$ omits only countably many
points, because an uncountable set of ordinals meets some $R_\alpha$ in an infinite set. For $\beta<\omega_1$ let
$f(\beta)<\omega_1$ be greater than every ordinal omitted by some $\Phi_n(K_F)$ with $F\subseteq[0,\beta]$. There are only
countably many such pairs $(n,F)$. Take a nonzero limit ordinal $\delta<\omega_1$ with $R_\delta=\varnothing$ and
$f[\delta]\subseteq\delta$.

Let $F_0\subseteq F_1\subseteq\cdots$ be nonempty finite sets with union $\delta$, let $C_l=K_{F_l}$ and
$V_l=\bigcap_n\Phi_n(C_l)$. Every ordinal omitted by $V_l$ is less than $f(\max F_l)<\delta$. We claim that for every
$\alpha<\omega_1$ all but finitely many $V_l$ contain $R_\alpha\cup\{\alpha\}$.

* If $\alpha<\delta$, then $\alpha\in F_l$ for all large $l$.
* If $\alpha=\delta$, then $R_\alpha=\varnothing$, and no $V_l$ omits $\delta$.
* If $\alpha>\delta$, then $R_\alpha\cap\delta$ is finite. By the first case all but finitely many $V_l$ contain this set,
  and no $V_l$ omits a point of $(R_\alpha\cup\{\alpha\})\setminus\delta$.

Suppose that some compact set $K$ lies in no $V_l$. As $p\in V_l$, there are ordinals $x_l\in K\setminus V_l$. By the claim
each $R_\alpha$ contains $x_l$ for only finitely many $l$. So the set $D=\{x_l:l\in\mathbb N\}$ meets each $R_\alpha$ in a
finite set, and it is closed and discrete. As a subset of $K$ it is finite. By the claim some $V_l$ contains $D$, which
contradicts $x_l\notin V_l$. $\blacksquare$
