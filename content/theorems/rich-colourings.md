---
name: 'Rich separating colourings of a countable action'
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.ContactRigid.rich_extra
---
## Statement

Let a group $G$ act on a set $X$. Consider colourings
$c:X\to\{0,1,2\}^2$.

* $c$ is *rich* on $D\subseteq X$ if for every finite $J\subseteq G$,
  every $f:J\to\{0,1,2\}^2$ and every finite $S\subseteq X$ there is
  $x\in D\setminus S$ with $c(gx)=f(g)$ for all $g\in J$.
* $c$ is *separating* if for all $x\ne y$ in $X$ there is $g\in G$ with
  $c(gx)=(0,0)$ and $c(gy)=(1,0)$.

A condition $P$ on colourings is a *local request* if for every finite
$d\subseteq X$ there are a finite $S\subseteq X\setminus d$ and a
colouring $w$ such that every colouring agreeing with $w$ on $S$
satisfies $P$.

Suppose that $G$ is countable, that $X$ is countably infinite, that the
action is transitive, and that $D\subseteq X$ is an infinite set in which
each $g\ne1$ has only finitely many fixed points. Let $z\in X$ and let
$(P_i)_{i\in I}$ be a countable family of local requests. Then some
colouring $c$ with $c(z)=(0,0)$ is rich on $D$, is separating and
satisfies every $P_i$.

## Proof

*Patterns are local requests.* Fix finite sets $J\subseteq G$,
$S\subseteq X$ and a map $f$ on $J$, and ask for $x\in D\setminus S$
with $c(gx)=f(g)$ for all $g\in J$. Let $d\subseteq X$ be finite.
Only finitely many $x\in D$ lie in $S$ or have $gx\in d$ for some
$g\in J$. Only finitely many have $gx=hx$ for distinct $g,h\in J$, since
such an $x$ is fixed by $h^{-1}g\ne1$. Any other $x\in D$ has
pairwise distinct translates $gx$, $g\in J$, all outside $d$. Prescribe
$f(g)$ at $gx$.

*Separating two points is a local request.* Let $x\ne y$ and let
$d\subseteq X$ be finite. We find $g$ with $gx,gy\notin d$ and prescribe
$(0,0)$ at $gx$ and $(1,0)$ at $gy$. Take $w\notin d$ and for each
$u\in X$ some $b_u\in G$ with $b_uu=w$. Take $v$ outside the finite set
$d\cup\bigcup_{u\in d}b_u^{-1}d$ and $g$ with $gy=v$. If $gx\notin d$
this $g$ will do. Otherwise put $u=gx$. Then $b_ugx=w\notin d$ and
$b_ugy=b_uv\notin d$, so $b_ug$ will do.

*Meeting all requests.* There are countably many patterns, pairs and
indices $i$. List all these requests as $Q_0,Q_1,\dots$ with repetitions
allowed. At stage $n$ meet $Q_n$ by a finite prescription outside the set
consisting of $z$ and all points coloured at earlier stages. Give colour
$(0,0)$ to all points never coloured, among them $z$. Every prescription
survives, so the colouring satisfies every request. $\blacksquare$
