---
value: false
status: lean
lean: TopologyByExample.PairedMoore.not_baireSpace
---
Open subspaces of Baire spaces are Baire, so it is enough to show that the first copy of $\omega_1$ is not Baire. Write
$p_\beta$ for $p^0_\beta$, and suppose that this copy is Baire.

*Bounded counts.* Let $\delta<\omega_1$. By linear independence the multiples $mz_\delta$ with $m\ge1$ are distinct and
nonzero. So $\{\beta:\beta>\delta\}=\{\beta:p_\beta(\delta)\ne0\}$ is open, and it is not empty. For $n\in\mathbb N$ the
set of all $\beta$ with $p_\beta(\delta)\in\{0,z_\delta,2z_\delta,\dots,(n+1)z_\delta\}$ is closed. It consists of all
$\beta\le\delta$ and all $\beta>\delta$ with $c(\delta,\beta)\le n$. These countably many closed sets cover the space. So
there are $n_\delta\in\mathbb N$ and a nonempty open set $U_\delta$ such that $\beta>\delta$ and
$c(\delta,\beta)\le n_\delta$ for all $\beta\in U_\delta$.

*Uniformisation.* Choose $\beta_\delta\in U_\delta$. There are a finite set $F_\delta$ of coordinates and sets
$V_\delta(\alpha)$, $\alpha\in F_\delta$, from a countable base of the circle such that $p_{\beta_\delta}$ satisfies the
conditions $p_\beta(\alpha)\in V_\delta(\alpha)$, and every $\beta$ satisfying them belongs to $U_\delta$. Let
$G_\delta=F_\delta\cup\{\delta\}$. By the $\Delta$-system lemma there is an uncountable set $S$ of ordinals such that the
sets $G_\delta$ with $\delta\in S$ have pairwise intersection $R$. Passing to uncountable subsets, we may assume the
following for all $\delta\in S$. The ordinal $\delta$ is not in $R$, the sets $G_\delta\setminus R$ have a common size, the
numbers $n_\delta$ have a common value $M$, and the sets $V_\delta(\alpha)$ with $\alpha\in R$ do not depend on $\delta$.
By Kronecker's theorem, in its uniform version, there is for each $\delta$ a number $N$ with the following property. From
every starting point, at most $N$ simultaneous steps by the elements $z_\alpha$, $\alpha\in G_\delta\setminus R$, lead to a
point satisfying the conditions at the coordinates in $F_\delta\setminus R$. We may assume that $N$ is the same for all
$\delta\in S$.

*Oscillations.* The sets $G_\delta\setminus R$ are disjoint, so uncountably many of them lie above any given countable
ordinal. The ordinals $\beta_\delta>\delta$ are also unbounded. By Moore's oscillation theorem there are $\delta\in S$ and
ordinals $\gamma_0,\dots,\gamma_{N+M+1}$ of the form $\beta_\eta$ with $\eta\in S$, all above $G_\delta\setminus R$, such
that
$$
c(\alpha,\gamma_m)=c(\alpha,\gamma_0)+m
$$
for all $\alpha\in G_\delta\setminus R$ and $m\le N+M+1$. The tuples $(p_{\gamma_m}(\alpha))_\alpha$ with
$m=M+1,\dots,M+1+N$ arise from the first of them by simultaneous steps by the $z_\alpha$. So for one of these $m$ the point
$\gamma_m$ satisfies the conditions at all coordinates in $F_\delta\setminus R$. It also satisfies those at the coordinates
in $R$, because $\gamma_m=\beta_\eta$ and these conditions are the same for $\eta$ and $\delta$. Hence
$\gamma_m\in U_\delta$. But $\delta\in G_\delta\setminus R$, so $c(\delta,\gamma_m)\ge m>M=n_\delta$, a contradiction.
$\blacksquare$
