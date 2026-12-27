---
name: 'The weight is $\mathfrak c$'
order: 10
status: lean
lean: TopologyByExample.LeftDeletion.Line.weight_eq
---
## Statement

The weight of $X_{\mathcal I}$ is the cardinality of the continuum.

## Proof

*Upper bound.* In a basic neighbourhood $U\setminus F$ of $x$,
the set $U\setminus(F\cup\{x\})$ is ordinarily open. There are at
most $\mathfrak c$ ordinary open sets since the ordinary line has
a countable base. Adjoining one point still gives at most
$\mathfrak c$ choices.

*Lower bound.* Given a base $\mathcal B$, at each $x$ choose
$B_x\in\mathcal B$ containing $x$ inside a
[neighbourhood with gaps below $x$](barriers.md).
Choose a rational $q_x>x$ with $[x,q_x)\subseteq B_x$ by the
[right-hand neighbourhood condition](neighbourhoods.md).
If $x<y$ had the same pair $(B_x,q_x)=(B_y,q_y)$, then
$(x,y)\subseteq B_y$, contradicting the gaps. Thus
$\mathfrak c\le|\mathcal B|\cdot\aleph_0$, which forces
$|\mathcal B|\ge\mathfrak c$. $\blacksquare$
