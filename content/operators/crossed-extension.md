---
name: Crossed extension
arity: 1
lean: "TopologyByExample.CrossedExtension {arg1}"
notation: '\mathcal C({arg1})'
phrase: "the crossed extension of {arg1}"
---
## Definition

Given a space $X$, form the [crossed columns](../spaces/crossed-columns/index.md)
with a set of roots consisting of $o$ and a separate root $r_x$ for
each $x\in X$. Put $c(r)=0$ for every root $r$. Use the same branching and
crossing operations, allowing crossings between descendants of any
two roots. Write $Z$ for the resulting Scott space and $m_x$ for the
top of column $r_x$.

The **crossed extension** $\mathcal C(X)$ has underlying set $X\sqcup Z$.
A set $U$ is open if its traces on $X$ and $Z$ are open and
$$
x\in U\cap X\quad\Longrightarrow\quad m_x\in U.
$$
These conditions hold for the empty and full sets and are preserved
under arbitrary unions and finite intersections.

## Notes

For a label $p$ let $D(p)$ be the union of its column and all descendant
columns. It is upper and, whenever it contains a column top, contains
the entire column. Thus it is [Scott-open](../spaces/crossed-columns/scott.md).
Every open $V$ in $X$ extends to the open set
$$
E(V)=V\cup\bigcup_{x\in V} D(r_x)
$$
and $m_x\in E(V)$ exactly when $x\in V$. Every open subset of $Z$ is
open in the extension. In particular $X$ embeds as a closed subspace
and $Z$ as an open subspace. Every nonempty open set meets $Z$.

The extension is [hyperconnected](../theorems/crossed-extension-hyperconnected.md)
and [fails to be Baire](../theorems/crossed-extension-baire.md).
It preserves [metacompactness](../theorems/crossed-extension-metacompact.md)
and [well-filteredness](../theorems/crossed-extension-well-filtered.md).
