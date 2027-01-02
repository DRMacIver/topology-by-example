---
name: 'Upper bounds modulo finite sets in a groupwise dense ideal'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.Good.bounds
---
## Statement

An *ideal* on $\mathbb N$ contains the finite sets and is closed
under subsets and finite unions. The whole power set is allowed.
Write $E\subseteq^* L$ if $E\setminus L$ is finite. An ideal
$\mathcal J$ is *groupwise dense* if its infinite members form a
[groupwise dense family](transversal-groupwise-ideals.md).

Say that $\mathcal J$ is *directed modulo finite sets for families
of size below $\mathfrak b$* if for every $\mathcal E\subseteq\mathcal J$
of size below the [bounding number](bounding-dominating-splitting-numbers.md)
there is an $L\in\mathcal J$ with $E\subseteq^* L$ for all
$E\in\mathcal E$.

Suppose $\mathcal J$ is groupwise dense and has this directedness
property. If $\mathfrak b=\mathfrak c$, there is a sequence
$(L_\xi)_{\xi<\mathfrak b}$ in $\mathcal J$ such that
$$
 \forall E\in\mathcal J\quad
 \exists\eta<\mathfrak b\quad
 \forall \xi\in[\eta,\mathfrak b)\quad E\subseteq^* L_\xi .
$$

## Proof

Index the members of $\mathcal J$ by distinct ordinals below
$\mathfrak b$, using $|\mathcal J|\le 2^{\aleph_0}=\mathfrak b$.
At each $\xi<\mathfrak b$ the sets indexed at or before $\xi$
form a family of size less than $\mathfrak b$. Take $L_\xi$ to
be an upper bound for that family under $\subseteq^*$, supplied
by directedness. Each $E$ then has the required property from
its own index onwards. $\blacksquare$
