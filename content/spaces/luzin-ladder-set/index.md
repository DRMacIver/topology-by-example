---
name: Luzin set with ladders
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LuzinLadders.Space required_pos_diamond
  module: TopologyByExample.Spaces.LuzinLadderSpace
forms:
  subject: the Luzin set with ladders
---
## Definition

Assume [diamond](../../axioms/diamond.md). Let $I=\omega_1$ and enumerate the rationals without repetition as
$q_0,q_1,\dots$. For $n,k\in\mathbb N$ let $G(n,k)$ be the set of reals at distance less than $1/(k+1)$ from one of
$q_0,\dots,q_n$. Fix distinct irrational numbers $r_x$ for $x\in I$, together with sets $A_i\subseteq I$ and numbers
$c_i\in\mathbb N$ for $i\in I$, so that the following conditions hold.

1. Every element of $A_i$ is less than $i$, and $\{x\in A_i:x<j\}$ is finite whenever $j<i$.
2. For every $i$ and $\varepsilon>0$, only finitely many $x\in A_i$ satisfy $|r_x-q_{c_i}|\ge\varepsilon$.
3. For every meagre $M\subseteq\mathbb R$ the set $\{x\in I:r_x\in M\}$ is countable.
4. Let $B\subseteq I$ and $n\in\mathbb N$, and suppose that $\{x\in B:|r_x-q_n|<\varepsilon\}$ is uncountable for
   every $\varepsilon>0$. Then there is an $i$ with $c_i=n$ such that $A_i$ is infinite and $A_i\subseteq B$.
5. Let $P_i=\{i\}\cup A_i$ for all $i$, or let $P_i=\{i\}$ for all $i$. Suppose that numbers $k(n,F)\in\mathbb N$ and
   $b(n,F)\in I$ are given for all $n\in\mathbb N$ and all finite $F\subseteq I$. Then there are finite sets
   $F_n\subseteq I$ such that for every finite $E\subseteq I$ and every $N\in\mathbb N$ some $n\ge N$ satisfies
   $$
   \bigcup_{i\in E}P_i\subseteq\bigcup_{i\in F_n}P_i\cup
     \{x\in I:x\ge b(n,F_n),\ r_x\in G(n,k(n,F_n))\}.
   $$

[Such a choice exists](results/system.md). Let $X=\mathbb Q\cup I$, a disjoint union. A set $U\subseteq X$ is open if
and only if, for every $i\in I$ with $q_{c_i}\in U$, all but finitely many points of $A_i$ lie in $U$.

Let $\rho:X\to\mathbb R$ be the identity on $\mathbb Q$ and $\rho(x)=r_x$ on $I$. By condition 2 this injective map is
continuous.

## Description

Every point of $I$ is isolated and $\mathbb Q$ is a closed discrete subspace. The space is [Hausdorff](t2.md),
[Fréchet–Urysohn](frechet-urysohn.md) and [scattered](scattered.md). A [compact set](results/compact-sets.md) contains
only finitely many rationals, and finitely many of the sets $\{i\}\cup A_i$ cover its other points. It is both
[$k$-Rothberger](k-rothberger.md) and [$\omega$-Rothberger](omega-rothberger.md), but it [does not have groupable
$\omega$-subcovers](omega-choose-groupable.md).
