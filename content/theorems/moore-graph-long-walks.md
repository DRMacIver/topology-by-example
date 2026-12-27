---
name: 'Long walks between countable sets'
kind: general
status: lean
lean: TopologyByExample.SquareSequence.unbounded_family
---
## Statement

Use the [walks](moore-graph-walk-coherence.md) of a square
sequence on $\omega_2$. Suppose $H$ is unbounded in $\omega_2$
and $a_\eta\subseteq[\eta,\omega_2)$ is countable for each
$\eta\in H$. For every $n\in\mathbb N$ there is an unbounded
$H'\subseteq H$ such that whenever $\eta<\eta'$ in $H'$,
every member of $a_\eta$ is below $\eta'$ and
$$
\rho(x,y)>n\qquad (x\in a_\eta,\ y\in a_{\eta'}).
$$

## Proof

Induct on $n$. For $n=0$, recursively take $\omega_2$ indices
from $H$, each above the previous indices and all members of
their sets. This is possible by regularity of $\omega_2$.
The resulting walks have distinct endpoints.

For the induction step first find $\gamma<\omega_2$ such
that for every $\eta<\omega_2$ some $\zeta(\eta)\in H$ above
$\eta$ satisfies
$$
C_y\cap[\gamma,\eta)=\varnothing\qquad(y\in a_{\zeta(\eta)}).
$$
Otherwise for each $\gamma$ there is a counterexample
$\eta>\gamma$. Choose $\omega_1$ disjoint such intervals by
recursion and a common upper bound $\delta<\omega_2$ for
their endpoints. For $\zeta\in H$ above $\delta$, the set
$\bigcup_{y\in a_\zeta}(C_y\cap\delta)$ meets every interval.
But it is countable since each $C_y\cap\delta$ is contained
in a countable proper initial segment, a contradiction.

For $\eta>\gamma$ apply the assertion at $n$ to the countable
sets
$$
b_\eta=\{\zeta(\eta)\}\cup a_{\zeta(\eta)}
\cup\{\min(C_y\setminus\eta):y\in a_{\zeta(\eta)}\}.
$$
They lie in $[\eta,\omega_2)$. For retained indices
$\eta<\eta'$, we have $\zeta(\eta)<\eta'<\zeta(\eta')$.
If $x\in a_{\zeta(\eta)}$ and $y\in a_{\zeta(\eta')}$,
then $\gamma<x<\eta'$. By the gap in $C_y$, the walk to
$x$ first lands at $\min(C_y\setminus\eta')\in b_{\eta'}$.
The remaining length exceeds $n$ by induction.
Thus the image of the retained indices under $\zeta$
is the required unbounded subset for $n+1$. $\blacksquare$
