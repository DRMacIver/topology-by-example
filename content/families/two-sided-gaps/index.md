---
name: Two-sided gap spaces
aliases: [two ordinal sides over a Hausdorff gap]
parameters: 'two families of subsets of $\mathbb N$ forming a gap of length $\omega_1$'
conditions:
  - id: infinite-bottom
    statement: '$A_0$ is infinite'
    lean: '(G.layer false ⊥).Infinite'
  - id: partitions
    statement: 'the bottom layers are empty and the positive pairs partition the shifted tower complements'
    lean: '(G.Partitions)'
  - id: captures
    statement: 'the layers capture every infinite subset of $\mathbb N$'
    lean: '(G.Captures)'
lean:
  binders: '(G : TopologyByExample.TwoSidedGap.Data)'
  space: TopologyByExample.TwoSidedGap.Data.Space G
  module: TopologyByExample.Spaces.TwoSidedGapExamples
references:
  - source: bardyla-nyikos-zdomskyy-2025
    locator: 'Lemma 6.1, p. 15 of the preprint'
    note: 'the topology on two ordinal sides and one set of natural points, with the decreasing family written here by taking complements'
  - source: nyikos-vaughan-1983
    locator: 'whole paper'
    note: 'spaces built from gaps, and a separable, first countable, countably compact nonnormal example when $\mathfrak t=\aleph_1$'
forms:
  subject: a two-sided gap space
---
## Definition

Write $D\subseteq^* E$ if $D\setminus E$ is finite. For each
[countable ordinal](../../spaces/omega-one/index.md) $\alpha$ choose disjoint
sets $A_\alpha,B_\alpha\subseteq\mathbb N$. Require both families to be
strictly increasing modulo finite sets. Thus for $\beta<\alpha$ we have
$A_\beta\subseteq^* A_\alpha$ and $A_\alpha\setminus A_\beta$ is infinite,
and likewise for $B$. Require also that the two families form a **gap**.
This means there is no $L\subseteq\mathbb N$ such that
$A_\alpha\subseteq^* L$ and $L\cap B_\alpha$ is finite for every $\alpha$.

Write $C_0(\alpha)=A_\alpha$ and $C_1(\alpha)=B_\alpha$. The **two-sided gap
space** $X$ consists of the natural numbers and two disjoint copies of
$\omega_1$, with points $e_s(\alpha)$ on side $s\in\{0,1\}$. The natural
numbers and the two bottom points $e_s(0)$ are isolated. At $e_s(\alpha)$
for $\alpha>0$ use the neighbourhoods
$$
N_s(\beta,\alpha,F)=
\{e_s(\xi):\beta<\xi\leq\alpha\}
\cup \bigl(C_s(\alpha)\setminus(C_s(\beta)\cup F)\bigr),
$$
where $\beta<\alpha$ and $F\subseteq\mathbb N$ is finite. Call these sets
*blocks*. Write $K_s(\alpha)=N_s(0,\alpha,\varnothing)$ for $\alpha>0$
and $K_s(0)=\varnothing$.

Two blocks at the same point contain a third. Take the larger lower endpoint,
combine the two finite exceptions and discard the finitely many elements in
the earlier lower layer missing from the later one. Inside a block, a point
$e_s(\xi)$ has a smaller block with the same lower endpoint. It suffices to
add $C_s(\xi)\setminus C_s(\alpha)$ to the exceptions. These neighbourhoods
therefore form a base.

Say that the layers **capture** every infinite set if each infinite
$D\subseteq\mathbb N$ meets some $C_s(\alpha)\setminus C_s(0)$ in infinitely
many points. For the *shifted tower complements*, fix a
[tower](../../axioms/tower-number-aleph-one.md) $(T_\xi)_{\xi<\tau}$ of
least possible length and put $H_\alpha=\mathbb N\setminus T_{\alpha+1}$
for $\alpha<\omega_1$. These indices exist since the
[tower number is uncountable](../../theorems/tower-number-uncountable.md).

## Description

The two [closed copies of $\omega_1$](results/ordinal-sides.md) have no
disjoint open neighbourhoods, even after
[discarding bounded initial segments](results/tails.md). Thus $X$ is
[not normal](values/not-normal.md). It is
[$T_1$](values/t1.md) and [zero-dimensional](values/zero-dimensional.md),
hence [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md).
It is also [first countable](values/first-countable.md),
[separable](values/separable.md) and
[weakly locally compact](values/weakly-locally-compact.md).

Capture is equivalent both to [countable compactness](results/capture.md)
and to having [exactly one point in the Stone–Čech remainder](results/stone-cech.md).
[A capturing gap exists](results/existence.md) precisely when the
[tower number is $\aleph_1$](../../axioms/tower-number-aleph-one.md).
