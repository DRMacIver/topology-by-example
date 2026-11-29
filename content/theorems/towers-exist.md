---
name: Towers exist
kind: general
status: lean
lean: TopologyByExample.exists_isTower_toType
---
## Statement

Some ordinal indexes a [tower](../axioms/tower-number-aleph-one.md): there are an
ordinal $\tau$ and infinite sets $T_\alpha \subseteq \mathbb{N}$, $\alpha < \tau$,
such that for $\alpha < \beta < \tau$ the set $T_\beta \setminus T_\alpha$ is
finite and $T_\alpha \setminus T_\beta$ is infinite, and no infinite
$S \subseteq \mathbb{N}$ has $S \setminus T_\alpha$ finite for every $\alpha < \tau$.

## Proof

Write $A \subseteq^* B$ when $A \setminus B$ is finite. For every family
$\mathcal{F}$ of subsets of $\mathbb{N}$ that has an infinite pseudo-intersection
(an infinite set almost contained in every member), choose one such set
$S_\mathcal{F}$, and choose a partition of $S_\mathcal{F}$ into two infinite sets;
let $s(\mathcal{F})$ be the first of them. Then $s(\mathcal{F})$ is infinite,
$s(\mathcal{F}) \subseteq^* F$ for every $F \in \mathcal{F}$, and
$F \setminus s(\mathcal{F})$ is infinite for every $F \in \mathcal{F}$: it contains
$S_\mathcal{F} \setminus s(\mathcal{F})$ except for the finitely many points of
$S_\mathcal{F} \setminus F$.

Define $T_\alpha$ for ordinals $\alpha$ by transfinite recursion: as long as the
family $\{T_\beta : \beta < \alpha\}$ has an infinite pseudo-intersection, let
$T_\alpha = s(\{T_\beta : \beta < \alpha\})$. The empty family has the infinite
pseudo-intersection $\mathbb{N}$, so $T_0$ is defined.

*The recursion stops.* While it runs, the sets $T_\alpha$ are distinct, since
$T_\beta \setminus T_\alpha$ is infinite for $\beta < \alpha$. There are only set
many subsets of $\mathbb{N}$, so it cannot run through all ordinals, and there is
a least ordinal $\tau$ at which $\{T_\beta : \beta < \tau\}$ has no infinite
pseudo-intersection.

*The family $(T_\alpha)_{\alpha < \tau}$ is a tower.* Each $T_\alpha$ is infinite.
For $\alpha < \beta < \tau$, $T_\beta$ was chosen with
$T_\beta \subseteq^* T_\alpha$ and $T_\alpha \setminus T_\beta$ infinite. By the
choice of $\tau$, the family has no infinite pseudo-intersection. $\blacksquare$
