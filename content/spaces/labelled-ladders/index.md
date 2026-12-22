---
name: The labelled ladder space
construction: base
requires: [diamond]
lean:
  type: TopologyByExample.LabelledLadders.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactSelectionExample
forms:
  subject: the labelled ladder space
---
## Definition

Assume [diamond](../../axioms/diamond.md). The points are the countable
ordinals $x<\omega_1$. Give each $x$ a label $B_x\subseteq\mathbb N$.
For finite $t\subseteq\mathbb N$ write $[t]=\{x:t\subseteq B_x\}$.
The labels range over a proper filter $\mathcal F$ on $\mathbb N$
containing the cofinite sets, with every filter member occurring.
Require the following two properties.

* For each $f\colon\mathbb N\to\mathbb N$, some $A\in\mathcal F$
  misses $[n,f(n)]$ for arbitrarily large $n$.
* Suppose $P_n$ are families of finite subsets of $\mathbb N$ and
  each filter member contains a member of each $P_n$. There are
  $t_n\in P_n$ such that each filter member contains some $t_n$.

For each $\alpha<\omega_1$ take a set $L_\alpha\subseteq\alpha$
and an endpoint $p_\alpha<\omega_1$. Call $L_\alpha$ a *ladder*.
Require the following conditions.

* $L_\alpha\cap\beta$ is finite whenever $\beta<\alpha$.
  If $p_\alpha\in[t]$, then $L_\alpha\setminus[t]$ is finite.
  Some member of $\mathcal F$ is contained in every $B_y$ for $y\in L_\alpha$.
* If $S\cap[t]$ is uncountable for every $[t]$ containing $x$,
  some infinite $L_\alpha\subseteq S$ has endpoint $x$.
* For every $f\colon\omega_1\to\omega_1$ there is a nonzero limit
  ordinal $\delta<\omega_1$ with $f[\delta]\subseteq\delta$ and
  $L_\delta=\emptyset$.

[Such labels and ladders exist](results/system.md). Declare $U$ open if
$L_\alpha\setminus U$ is finite whenever $p_\alpha\in U$.
This condition passes to arbitrary unions and finite intersections.
In particular every $[t]$ is open.

## Description

The space is [compactly coherent](k1-space.md) and
[$k$-Rothberger](k-rothberger.md), hence
[$k$-Menger](../../theorems/k-rothberger-implies-k-menger.md).
The sets $[\{i\}]$ form an [$\omega$-cover with no groupable
subcover](omega-choose-groupable.md). Consequently the space is
[not strategically Menger](../../theorems/strategically-menger-implies-omega-choose-groupable.md).
