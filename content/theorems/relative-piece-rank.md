---
name: Ordinal ranks from relatively open pieces
kind: general
concerns:
  properties: [scattered, strongly-choquet]
status: lean
lean: TopologyByExample.scatteredBy_iff_rank
---
## Statement

Let $\mathcal K$ be any family of subsets of a space $X$.
Each nonempty closed $A\subseteq X$ has a nonempty relatively open
part contained in some $K\in\mathcal K$ if and only if
there is an ordinal-valued function $r$ on $X$ such that each $x$
has a neighbourhood $W_x$ and a set $K_x\in\mathcal K$ satisfying
$$
y\in W_x,\quad r(y)\ge r(x)\quad\Longrightarrow\quad y\in K_x.
$$

## Proof

*From ranks to pieces.* Given $r$, take $x$ of minimum rank in $A$. Then $A$ meets the
interior of $W_x$ in a subset of $K_x$.

*From pieces to ranks.* Let $\Phi(D)$ be the union of all open $W$ contained in
$D\cup K$ for some $K\in\mathcal K$. Form the increasing open sets
$$
D_\alpha=\bigcup_{\beta<\alpha}\Phi(D_\beta).
$$
Monotonicity gives $D_{\alpha+1}=\Phi(D_\alpha)$. An increase at
every successor would give more distinct subsets of $X$ than exist,
so at some stage $D=\Phi(D)$. If $X\setminus D$
were nonempty, the hypothesis would give an open $W$ meeting this
complement with $W\setminus D$ contained in some $K\in\mathcal K$.
Then $W\subseteq\Phi(D)=D$, a contradiction.

Take $r(x)$ least with $x\in\Phi(D_{r(x)})$ and choose an open
witness $W_x$ containing $x$, with $W_x\subseteq D_{r(x)}\cup K_x$.
All points of $D_{r(x)}$ have smaller rank. $\blacksquare$
