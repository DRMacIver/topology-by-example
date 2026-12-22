---
name: 'Finite observations suffice for stationary escape'
kind: general
status: lean
lean: TopologyByExample.Forcing.CohenEscape.stationaryEscape
---
## Statement

The [escape condition for finite observations](cohen-finite-tests.md)
implies [stationary escape](stationary-escape-bounding.md).

## Proof

Fix a stationary $S\subseteq\omega_1$ and a family of bounds $T_\alpha$
as in stationary escape. A query $q=(s,n)$ has $s\in[\omega_1]^{<\omega}$
and $n\in\mathbb N$. Its answer is a countable ordinal and two natural
numbers. Choose an injection $e$ of all pairs of queries and answers
into $\omega_1$. Code each table $t$ by
$$
X_t=\{e(q,t(q)):q\text{ is a query}\}.
$$

For $\alpha\in S$ include a record $(\alpha,m,k,u)$ in the rule
whenever $u$ codes the graph of a finite partial table and every
table $v$ extending that partial table has $T_\alpha(v)(m)=k$.
If the rule offers $k$ on $X_t$, injectivity of $e$ gives
$T_\alpha(t)(m)=k$. Apply the escape condition to this one rule to
obtain the functions $g_\alpha$.

Fix $t$. The ordinals $\alpha$ such that
$$
s\subseteq\alpha\quad\Longrightarrow\quad e((s,n),t(s,n))<\alpha
\qquad(s\text{ finite},\ n\in\mathbb N)
$$
contain a closed unbounded set. Indeed, for each $\beta<\omega_1$
strictly bound the countably many codes for $s\subseteq\beta+1$ by
a countable ordinal $c(\beta)$. Take nonzero ordinals closed under $c$.
For a finite nonempty $s$ use $\beta=\max s$, and for the empty set
use $\beta=0$.

Intersect this set of closure points with the closure points of the
function $b$ supplied for $X_t$. The intersection is closed and unbounded.
For unboundedness, start above any prescribed ordinal and repeatedly
take a larger countable ordinal strictly bounding the values of both maps
on all predecessors. The supremum after countably many steps is closed
under both maps. Closure follows by taking suprema.

At each $\alpha$ in this intersection belonging to $S$, every
$T_\alpha(t)(m)$ has a finite determining set of queries below $\alpha$.
Their graph codes lie in $X_t\cap\alpha$, so there is an offer at every
input. Thus $g_\alpha(m)>T_\alpha(t)(m)$ for arbitrarily large $m$.
Intersecting a stationary set with a closed unbounded set leaves it
stationary, as required. $\blacksquare$
