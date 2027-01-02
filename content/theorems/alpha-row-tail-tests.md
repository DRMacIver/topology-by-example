---
name: 'Uniform tests on tails of a chain of Fréchet ideals'
kind: general
status: lean
lean: TopologyByExample.Alpha.RowGraphs.tail_iff
---
## Statement

Let $B\subseteq\mathcal P(\mathbb N)$ and write $\mathfrak b$ for
the [bounding number](bounding-dominating-splitting-numbers.md).
The following are equivalent.

1. For each $\xi<\mathfrak b$ and $X\notin B$ one can choose
   an infinite $Z_{\xi,X}\subseteq X$ so that
   $$
    \forall E\in B\ \exists\eta<\mathfrak b\
    \forall\xi\ge\eta\ \forall X\notin B,\quad
    Z_{\xi,X}\cap E\text{ is finite}.
   $$
   The same $\eta$ must work for all $X\notin B$.
2. $B$ is an increasing union $\bigcup_{\xi<\mathfrak b} K_\xi$
   of [Fréchet ideals](transversal-single-ideal.md), allowing
   repetitions and the full ideal.

## Proof

*Tests give a chain.* Put
$$
 K_\eta=\{Z_{\xi,X}\mid \eta\le\xi<\mathfrak b,\ X\notin B\}^\perp.
$$
These [orthogonals are Fréchet ideals](alpha-row-chains.md)
and increase as the tails shrink. The uniform bound places each
$E\in B$ in some $K_\eta$. Each $X\notin B$ fails membership
in every $K_\eta$ because of the infinite subset $Z_{\eta,X}$.

*A chain gives tests.* For $X\notin B$ we have
$X\notin K_\xi=K_\xi^{\perp\perp}$ for every $\xi$. Hence we may
choose an infinite $Z_{\xi,X}\subseteq X$ in $K_\xi^\perp$.
If $E\in K_\eta$, then $E\in K_\xi$ for all $\xi\ge\eta$,
giving the required finite intersections. $\blacksquare$

Under $\mathfrak b=\mathfrak d$, the
[chain criterion](alpha-row-chains.md) and the
[restriction criterion](alpha-row-restrictions.md) therefore
identify condition 1 with occurrence as a cofinite row ideal.
For the dual of an ultrafilter [one sequence of tests suffices](alpha-row-ultrafilters.md).
