---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Kulesza.completelyMetrizable
---
Use the countably based uniformity giving
[metrizability](metrizable.md). For every countable limit ordinal
$\alpha$ fix a strictly increasing sequence $\ell_n(\alpha)$ cofinal
in $\alpha$. The basic neighbourhood $N_n(z)$ prescribes the first
$n$ coordinates of $z$ exactly, except that a limit value $\alpha$
allows the interval $(\ell_n(\alpha),\alpha]$. The entourage $V_n$
relates points belonging to a common $N_n(z)$.

Let $\mathcal F$ be Cauchy. For each $m$ take $A\in\mathcal F$ with
$A\times A\subseteq V_{m+1}$. We claim $A\subseteq N_m(z_m)$ for
some $z_m$. If every $N_{m+1}(z)$ meeting $A$ prescribes the first
$m$ coordinates exactly, all points of $A$ agree there, so choose
any of them as $z_m$.

Otherwise choose such a neighbourhood meeting $A$ at $x$, with a
limit coordinate $k<m$ in its centre $z_m$. For each $y\in A$ there
is a common $N_{m+1}(w)$ containing $x,y$. If $w$ has no limit
coordinate below $m$, then $y$ agrees with $x$ there. If it has one
at $j<m$, then $j=k$. Indeed, the coordinate after the larger of two
different indices would have to be both a limit plus $j$ and a limit
plus $k$, which is impossible. The common code at $k+1$ now forces
the same limit value in the two centres. All other coordinates below
$m$ agree with $x$. Either way $y\in N_m(z_m)$.

The chosen neighbourhoods belong to $\mathcal F$ and hence meet
pairwise. Fix $i$ and consider $z_m(i)$ for $m>i+1$. All nonlimit
values coincide, since each is prescribed exactly. All limit values
also coincide, by the code at $i+1$. If both occur, the nonlimit
value $\beta$ is below the limit value $\alpha$. Once
$\ell_m(\alpha)>\beta$, a centre with value $\alpha$ would yield
a neighbourhood disjoint from one prescribing $\beta$. Thus each
coordinate of the centres eventually stabilizes.

The stabilized values form a point $z$ of the space, since any failure
of the defining conditions would be witnessed on finitely many
coordinates. For every $m$, sufficiently late centres agree with $z$
on the first $m$ coordinates, so $N_m(z)$ contains a chosen
neighbourhood and belongs to $\mathcal F$. Thus $\mathcal F$ converges
to $z$. The uniformity is complete, and any metric inducing it is
complete. $\blacksquare$
