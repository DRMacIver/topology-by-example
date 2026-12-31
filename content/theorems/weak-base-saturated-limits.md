---
name: 'Saturating a weak base to obtain $\alpha_1$'
kind: general
concerns:
  properties: [weakly-first-countable, alpha-1]
status: lean
lean: TopologyByExample.WeakLimits.IsolatesLimits.alpha
---
## Statement

Write $\uparrow A$ for the saturation of $A$, the intersection of all
open sets containing $A$. Say $S\to x$ if every neighbourhood of $x$
contains all but finitely many points of $S$.

Suppose that whenever $S\to x$ with $S$ infinite and
$S\cap{\uparrow\{x\}}=\varnothing$, there are an infinite $T\subseteq S$
and an open neighbourhood $U$ of $x$ such that the only point in $U$
to which any infinite subset of $T$ converges is $x$.

Then [weak first countability](../properties/weakly-first-countable.md)
implies [$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $B_n(x)$ be a decreasing weak base and put $C_n(x)={\uparrow B_n(x)}$.
Every open neighbourhood of $x$ contains some $C_n(x)$. We show
that $S\to x$ implies $S\setminus C_k(x)$ is finite for every $k$.

Otherwise apply the hypothesis to $S\setminus C_k(x)$, obtaining $T,U$.
Let $D=\bigcup_{t\in T}\overline{\{t\}}$. We have $x\notin D$ since
$x\in\overline{\{t\}}$ would give $t\in{\uparrow\{x\}}$. As $T\to x$,
the set $U\setminus D$ cannot be open. Hence for some $y\in U\setminus D$
no $B_n(y)$ is contained in $U\setminus D$. All sufficiently small
weak base sets lie in $U$, so every $B_n(y)$ meets $D$.

Thus we can choose $t_n\in T\cap C_n(y)$ for each $n$. These points
converge to $y$ and their range is infinite, since otherwise the
finite union of their singleton closures would contain $y$.
The defining property of $T,U$ now gives $y=x$, contrary to
$t_k\notin C_k(x)$.

Given countably infinite $S_n\to x$, take
$A=\bigcup_n(S_n\cap C_n(x))$. This contains almost all of each $S_n$.
Any open neighbourhood of $x$ contains $C_k(x)$ for some $k$, so it
misses only finitely many points of the first $k$ rows and none of
the remaining terms of $A$. Thus $A\to x$. $\blacksquare$
