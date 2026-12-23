---
name: Separable corkscrew sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SeparableCorkscrewSequences.Example
  module: TopologyByExample.Spaces.SeparableCorkscrewSequences
forms:
  subject: the space of separable corkscrew sequences
---
## Definition

*An almost disjoint family.* Let $\Phi$ be the set of all functions $F:\mathbb N\to\mathbb R^{\mathbb Z}$. It has cardinality $\mathfrak c$, so there is an injective map $F\mapsto c_F$ from $\Phi$ to $\{0,1\}^{\mathbb N}$. Identify the countable set of finite sequences in $\{0,1\}$ with $\mathbb N$, and let $M_F\subseteq\mathbb N$ be the set of all finite initial segments of $c_F$. The sets $M_F$ are infinite, and any two different ones have a finite intersection. For each $F\in\Phi$ choose two disjoint infinite sets $A_F,B_F\subseteq M_F$ as follows. If there is an infinite subset of $M_F$ along which $F$ converges to a point of $\mathbb R^{\mathbb Z}$, choose $A_F$ and $B_F$ as subsets of such a set. Otherwise choose them arbitrarily. Any two different sets among the $A_F$ and $B_F$, $F\in\Phi$, have a finite intersection.

*The levels.* Let $Y$ consist of the natural numbers and of two further points $\alpha_F$ and $\beta_F$ for each $F\in\Phi$. A set is open if, for each $\alpha_F$ that it contains, it contains almost all elements of $A_F$, and for each $\beta_F$ that it contains, it contains almost all elements of $B_F$. In particular the natural numbers are isolated. The sets
$$
H=\{\alpha_F:F\in\Phi\},\qquad K=\{\beta_F:F\in\Phi\}
$$
are disjoint and closed.

*The corkscrew.* Let $Z=J(Y,H,K)$ be the [Jones chain](../../glossary/jones-chain.md) of copies $[n,Y]$ of $Y$, $n\in\mathbb Z$, with its ends $a=+\infty$ and $b=-\infty$.

*The sequences.* The points of the space $X$ are the sequences $x=(x_i)_{i\in\mathbb N}$ in $Z$ with $x_i=a$ for almost all $i$. The *start* $s(x)$ is the largest $i$ with $x_i=b$, or $0$ if there is none. Call a sequence of open sets $O_i\subseteq Z$ *uniform* if there is a set $U$ with $O_i=U$ for almost all $i$. A set $W\subseteq X$ is open if for each $x\in W$ there is a uniform sequence of open sets $O_i$ with $x_i\in O_i$ for all $i\ge s(x)$ such that $W$ contains all $y\in X$ with $y_i\in O_i$ for all $i\ge s(x)$. This is a topology, since the sets $O_i\cap O'_i$ form a uniform sequence if $(O_i)$ and $(O'_i)$ are uniform. Apart from the uniformity this is the topology of the [corkscrew sequences](../corkscrew-sequences/index.md).

## Description

[Every continuous real-valued function on the space is constant](strongly-connected.md). The space is [regular](regular.md), [first countable](first-countable.md) and [separable](separable.md), and it is [not a Baire space](baire.md). It is [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md). Since [completely regular pseudocompact spaces are Baire spaces](../../theorems/completely-regular-pseudocompact-implies-baire.md), it is not completely regular.
