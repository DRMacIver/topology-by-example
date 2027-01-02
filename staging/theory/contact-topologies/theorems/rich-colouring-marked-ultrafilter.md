---
name: 'A marked ultrafilter of a rich colouring'
kind: general
concerns:
  properties: []
status: lean
lean: TopologyByExample.ContactRigid.marker
---
## Statement

Let a group $G$ act on $X$, let $c=(t,m)$ be a colouring
[rich](rich-colourings.md) on some $D\subseteq X$, and let $x\in X$. There
is a free ultrafilter $p$ on $X$ with the following properties, in which
topological terms refer to the
[coarse topology](rich-colouring-closures.md) of $c$.

* $p$ converges to $x$.
* Every closed set belonging to $p$ has nonempty interior.
* $\{y:m(y)=1\}\in p$.
* $\{y:m(gy)=0\}\in p$ for every $g\ne1$ in $G$.

## Proof

Consider the open neighbourhoods of $x$, the dense open sets, the cofinite
sets, and the sets
$$
M_J=\{y:m(y)=1\text{ and }m(gy)=0\text{ for all }g\in J\setminus\{1\}\}
\qquad(J\subseteq G\text{ finite}).
$$
We show that these have the finite intersection property. Finite
intersections of sets of each of the four kinds are again of that kind, or
contain a set of that kind. So let $U$ be an open neighbourhood of $x$, let
$W$ be dense and open, let $S$ be finite and let $J\subseteq G$ be finite.
The open set $U\cap W$ is nonempty, so it contains some $B(u,J')$. Since $c$
is rich there is $y\notin S$ with

* $t(gy)=t(gu)$ for $g\in J'$,
* $m(y)=1$, and $m(gy)=0$ for $g\in(J\cup J')\setminus\{1\}$.

Then $y\in U\cap W\cap M_J$ and $y\notin S$.

Let $p$ be an ultrafilter containing all these sets. It is free since it
contains the cofinite sets. The first, third and fourth properties hold by
construction. A closed set with empty interior has dense open complement,
which belongs to $p$. $\blacksquare$
