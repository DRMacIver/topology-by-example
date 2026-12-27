---
property: k-lindelof
value: false
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_k_lindelof
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_k_lindelof I'
---
We construct compact sets $B_t$ indexed by $t\in J=[-1,1]$
such that every compact $K$ has an open neighbourhood containing
$B_t$ for only finitely many $t$.

*Approximants from the right.* Put $r_n=2^{-n}$. Choose a finite set
$D_n\subseteq\mathbb R$ such that each $t\in J$ has a point
$$
y_n(t)\in D_n\cap(t,t+r_{n+2}).
$$
Indeed the ordinary intervals $(d-r_{n+2},d)$, $d\in\mathbb R$,
cover the compact ordinary interval $J$. Choose one such approximant
for each $n,t$. By the [right-hand neighbourhood condition](../results/neighbourhoods.md)
the sequence converges to $t$ in $X_{\mathcal I}$. Thus the sets
$$
A_t=\{t\}\cup\{y_n(t):n\ge0\},\qquad B_t=A_t\cup A_{-t}
$$
are compact.

*Excluding nearby parameters from below.* Fix a compact $K$ and
$p\in J$. Choose $a<p$ with $K\cap(a,p)=\varnothing$.
If $p\in K$ use the [left gap](../results/compact.md).
Otherwise use ordinary closedness of $K$. Form the countable set
$$
F_p=\bigcup_n\bigl(D_n\cap(a,p)\cap[p-r_n,p)\bigr).
$$
Below every $b<p$ only finitely many indices contribute, so
$F_p\cup\{p\}$ is ordinarily closed. Thus $F_p$ is an allowed
deletion at $p$. Its complement is open and contains $K$.

For $t\in J$ with $\max\{a,p-1\}<t<p$ choose $n$ with
$p-r_n\le t\le p-r_{n+1}$. Then
$$
p-r_n\le t<y_n(t)<t+r_{n+2}<p,
$$
so $A_t$ meets $F_p$.

*Both sides.* Apply the same construction at $-p$. For $t>p$
sufficiently close to $p$, the set $A_{-t}$ meets $F_{-p}$.
Thus $U_p=X_{\mathcal I}\setminus(F_p\cup F_{-p})$ is an open
neighbourhood of $K$, and some ordinary neighbourhood $V_p$ of
$p$ satisfies
$$
t\in V_p\cap J,\quad B_t\subseteq U_p\quad\Longrightarrow\quad t=p .
$$
Finitely many of the $V_p$ cover $J$. Intersecting the corresponding
$U_p$ gives the desired neighbourhood of $K$.

*The cover.* Take all open sets containing $B_t$ for only finitely
many parameters. Each is proper, and the construction makes this a
$k$-cover. A countable subfamily accounts for at most countably many
parameters, so misses some compact $B_t$ in the sense that none of
its members contains $B_t$. $\blacksquare$
