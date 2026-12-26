---
name: Groupable ω-subcovers from Hurewicz finite powers
kind: implication
hypotheses: [omega-lindelof, omega-hurewicz]
conclusion: omega-choose-groupable
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_hurewicz_powers
---
## Statement

Let $X$ be an [ω-Lindelöf](../properties/omega-lindelof.md) space such that every finite power $X^k$ is
[Hurewicz](selection-principles.md). Then every open $\omega$-cover of $X$ has a
[groupable ω-subcover](../properties/omega-choose-groupable.md).

## Proof

*Bounds in Hurewicz spaces.* Let $Z$ be a Hurewicz space and for each $m\in\mathbb N$ let $(U_{m,i})_{i\in\mathbb N}$ be
an open cover of $Z$. We claim that there is $b\colon\mathbb N\to\mathbb N$ such that each $z\in Z$ satisfies, for all
sufficiently large $m$, $z\in U_{m,i}$ for some $i\le b(m)$.

Put $V_{m,i}=\bigcup_{j\le i}U_{m,j}$. If $V_{m,i}=Z$ for some $i$, let $b(m)$ be such an $i$. If only finitely many $m$
remain, define $b$ arbitrarily there. Otherwise list the remaining $m$ as $e_0<e_1<\cdots$ and put
$D_{j,i}=\bigcap_{l\le j}V_{e_l,i}$. For each $j$ the sets $D_{j,i}$ increase with $i$, are proper and cover $Z$. No
finite subfamily covers $Z$. The Hurewicz property gives finite families of them, the $j$th having union $R_j$, such that
$\{R_j:j\in\mathbb N\}$ is infinite and each point lies in all but finitely many of its members. Choose $c_j$ with
$R_j\subseteq D_{j,c_j}$. For each $l$ choose $j(l)\ge l$ such that $R_{j(l)}$ is none of $R_0,\dots,R_{l-1}$, and let
$b(e_l)=c_{j(l)}$. A given set $R$ equals $R_{j(l)}$ for only finitely many $l$. Hence each $z$ lies in $R_{j(l)}$ for all
sufficiently large $l$, and then
$$
z\in D_{j(l),c_{j(l)}}\subseteq V_{e_l,b(e_l)}.
$$

*The grouping.* Let $\mathcal U$ be an open $\omega$-cover of $X$ and take a countable $\omega$-subcover $\mathcal V$. An
$\omega$-cover remains one when finitely many members are removed, so $\mathcal V$ is infinite. List it without
repetition as $V_0,V_1,\dots$. For each $k$ and $m$ the sets $V_{m+i}^k$ for $i\in\mathbb N$ cover $X^k$. Let $b_k$ be a
bound as in the claim for these covers of $X^k$, and put
$$
g(m)=m+\max_{k\le m}b_k(m).
$$
Let $t_0=0$ and $t_{n+1}=g(t_n)+1$. The blocks
$$
\mathcal B_n=\{V_i:t_n\le i\le g(t_n)\}
$$
are finite, nonempty and pairwise disjoint. Let $F\subseteq X$ have $k$ points and list them as a point of $X^k$. For all
sufficiently large $n$ we have $t_n\ge k$ and some $i\le b_k(t_n)$ satisfies $F\subseteq V_{t_n+i}$. This set belongs to
$\mathcal B_n$. So the union of the blocks is a groupable $\omega$-subcover. $\blacksquare$
