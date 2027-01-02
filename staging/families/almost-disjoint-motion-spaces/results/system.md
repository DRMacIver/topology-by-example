---
name: The system and the reserved set
order: 5
status: lean
lean: TopologyByExample.AlmostDisjointMotion.system_properties
---
## Statement

Let $G$ be as in the [definition](../index.md), and consider one of two cases: with or without infinite products. Without infinite products let $G=\Gamma$, and with infinite products let $X_0=\{0,1\}$. There are a set $\mathcal D$ of subsets of $X$ and a set $E\subseteq X$ with the following properties. Here a set is *small* if it is the union of a finite set and finitely many
members of $\mathcal D$.

1. If $D\in\mathcal D$ and $g\in G$, then $gD\in\mathcal D$. The members of $\mathcal D$ are infinite, and any two different members have a finite intersection.
2. The set $E$ is infinite, $gE\subseteq E$ for $g\in G_0$, and $D\cap E$ is finite for every $D\in\mathcal D$. For every $g\in G$ we have $gx=\rho_0(g)x$ for all but finitely many $x\in E$.
3. Let $C$ be small and $a,b\in X\setminus C$. There is $g\in G$ with $ga=b$ that fixes all points of $C$ and all points of $E\setminus\{a,b\}$. For every $n$ there is $g\in G$ with $ga=b$ and $\rho_n(g)=1$ that fixes all points of $C$.
4. If $C$ is small, then $X\setminus C$ has at least two points, and $X\ne C\cup E$.
5. Every permutation $k$ of $X$ with $k(D)\in\mathcal D$ for all $D\in\mathcal D$ has finite order. If $\rho_0$ is trivial on $G$, then it has a fixed point. Without infinite products it is given by an element of $G$.

## Proof

Fix [stages](stages.md) $a_n,b_n,\chi_r,\Lambda_n,\pi_n,Y_n,t_n,s_n$. Without infinite products we take $s_n=1$ for all $n$. With infinite products we take $s_n\ne1$ for all $n$. For $B\subseteq\mathbb N$ let $Y_B=\bigcup_{n\in B}Y_n$.

*Almost disjoint sets of stages.* There are infinite sets $B_r\subseteq\mathbb N$, for $r\subseteq\mathbb N$, such that $B_r\cap B_{r'}$ is finite for $r\ne r'$. Take an injective function $e$ from the countable set of pairs of a number and a finite set of numbers to $\mathbb N$, and let $B_r$ consist
of all $e(n,\{j\in r:j<n\})$ with $n\in\mathbb N$.

*Claim 1. If $B\cap B'$ is finite and $g\in G$, then $gY_B\cap Y_{B'}$ is finite.* Let $g\in\Lambda_N$. Let $y\in Y_m$ and $gy\in Y_n$ with $m\in B$ and $n\in B'$. If $m,n\ge N$, then $m=n$ by property 3 of the stages, applied to $g$ if $m<n$ and to $g^{-1}$ if $n<m$. So $m<N$, or $n<N$, or $m=n\in B\cap B'$. This leaves finitely many points $gy$.

*The choice of $\mathcal D$.* By assertion 3 about [limited permutations](limited-permutations.md) there is a permutation of $X$ that is not limited. Since $X$ is countable, there are at most $\mathfrak c$ of them. Let $(h_\alpha)_{\alpha<\mathfrak c}$ be a list of them, possibly with repetitions. For $\alpha<\mathfrak c$ and
$r\subseteq\mathbb N$ let $D_{\alpha,r}$ be a set as constructed for [a permutation that is not limited](finite-approximations.md), for $h=h_\alpha$, $r$ and $B=B_r$. By Claim 1 and property 1 of these sets, $gD_{\alpha,r}\cap kD_{\beta,r'}$ is finite for $r\ne r'$ and $g,k\in G$. In particular
$D_{\alpha,r}\ne D_{\alpha,r'}$.

By recursion on $\alpha$ choose nonempty sets $r_\alpha\subseteq\mathbb N$ such that the following holds for all $\beta<\alpha$ and $g\in G$, where $D_\alpha=D_{\alpha,r_\alpha}$:
$$
r_\alpha\ne r_\beta,\qquad h_\alpha(D_\alpha)\ne gD_\beta,\qquad h_\beta(D_\beta)\ne gD_\alpha.
$$
For fixed $\beta$ and $g$ each of the inequalities excludes at most one set $r_\alpha$. As $G$ is countable, fewer than $\mathfrak c$ sets are excluded, so the choice is possible. Together with property 4 of the sets $D_{\alpha,r}$ we obtain $h_\alpha(D_\alpha)\ne gD_\beta$ for all $\alpha,\beta<\mathfrak c$ and $g\in G$. Let
$\mathcal D=\{gD_\alpha:\alpha<\mathfrak c,\ g\in G\}$.

*The choice of $E$.* By property 2 of the stages there are $y_n\in Y_n$ with $\{g\in\Lambda_n:gy_n=y_n\}=\Lambda_n\cap\ker\rho_0$. Let $E$ be the set of all $ky_n$ with $k\in G_0$ and $n\in B_\varnothing$. If $g\in\Lambda_n$ and $k\in G_0$, then $(\rho_0(g)k)^{-1}gk$ belongs to $\Lambda_n\cap\ker\rho_0$ and fixes $y_n$. So
$$
gky_n=\rho_0(g)ky_n\qquad(g\in\Lambda_n,\ k\in G_0).\tag{$*$}
$$

*Property 1.* The invariance is clear, and the $D_\alpha$ are infinite. Two different sets $gD_\alpha$ and $kD_\beta$ have a finite intersection. For $\alpha=\beta$ this is property 2 of the sets $D_{\alpha,r}$, and for $\alpha\ne\beta$ it was noted above.

*Property 2.* The points $y_n$ are distinct, since the sets $Y_n$ are pairwise disjoint. So $E$ is infinite. It is invariant under $G_0$. Since $r_\alpha\ne\varnothing$, each $gD_\alpha\cap kY_{B_\varnothing}$ is finite, and as $G_0$ is finite, $gD_\alpha\cap E$ is finite. If
$g\in\Lambda_N$, then by $(*)$ $gx=\rho_0(g)x$ for all $x=ky_n\in E$ with $n\ge N$.

*Property 3.* Let $C$ be the union of the finite set $F$ and of $g_1D_{\alpha_1},\dots,g_lD_{\alpha_l}$. For each $\alpha_j$ let $i_j\in\{0,1\}$ be the number in property 3 of the set $D_{\alpha_j}$. Different $\alpha$ have different $r_\alpha$. So by property 1 of the stages there are infinitely many $n$ with $(a_n,b_n)=(a,b)$ and
$\chi_{r_{\alpha_j}}(n)=i_j$ for $j=1,\dots,l$. If such an $n$ is sufficiently large, then $t_n$ fixes the points of the sets $g_jD_{\alpha_j}$, and also those of $F$ by property 4 of the stages. We have $t_na=b$, and $\rho_m(t_n)=\rho_m(\pi_n(t_n))=1$ for $m\le L_n$. So $g=t_n$ has the properties in the last sentence, for every given $m$ in place
of $n$, if $n$ is large.

It remains to show that $t_n$ fixes $x=ky_m\in E\setminus\{a,b\}$, where $k\in G_0$. For $m\le n$ this is property 4 of the stages. For $m>n$ we have $t_n\in\Lambda_m$, and $t_nx=\rho_0(t_n)x=x$ by $(*)$.

*Property 4.* By property 2 of the stages there are $z_n\in Y_n$ that are fixed by no element of $\Lambda_n$ except $1$. We show that $z_n\notin E$ for all large $n$. Suppose $z_n=ky_m$ with $k\in G_0$. By property 3 of the stages, applied to $k$ or $k^{-1}$, $m=n$. So $z_n$ is fixed by all elements of $k(\Lambda_n\cap\ker\rho_0)k^{-1}$. This group is not trivial for large $n$, since $\ker\rho_0$ contains elements other than $1$ by assertion 2
about [the motions](motions.md).

By property 1 of the sets $D_{\alpha,r}$ and Claim 1 the set $C\cap Y_{B_\varnothing}$ is finite. Therefore $z_n\notin C\cup E$ for all large $n\in B_\varnothing$. These are infinitely many points.

*Property 5.* Suppose that $k(D)\in\mathcal D$ for all $D\in\mathcal D$. If $k$ were not limited, then $k=h_\alpha$ for some $\alpha$, and $h_\alpha(D_\alpha)=gD_\beta$ for some $\beta$ and $g$, contrary to the choice of $\mathcal D$. So $k$ is [limited](limited-permutations.md). It has finite order, and a fixed point if $\rho_0$ is trivial on $G$.

If $s_n=1$ for all $n$, then an element $g\in G$ that is limited from $N$ on satisfies $\pi_n(g)=\pi_N(g)$ for all $n\ge N$, and hence $g=\pi_N(g)\in\Lambda_N$. Let $N$ and $(p_m)$ be as in the definition of a limited permutation, for $k$. All $p_m$ with large $m$ belong to the finite group $\Lambda_N$, so some $g\in\Lambda_N$ is equal to $p_m$ for infinitely many $m$. For every
$x$ we get $k(x)=gx$. $\blacksquare$

With infinite products the system and the reserved set are always the ones constructed in this proof, from involutions $s_n\ne1$. They have a further property: *every $s_n$ fixes all points of $E$, and for every small set $C$ all but finitely many $s_n$ fix all points of $C$.* Let $x=ky_m\in E$ with $k\in G_0$. If $m\le n$, then $s_nx=x$ by property 5 of the stages. If $m>n$, then
$s_n\in\Lambda_m$ and $s_nx=\rho_0(s_n)x=x$ by $(*)$. Each point is fixed by all but finitely many $s_n$. Finally consider a member $gD_\alpha$ of $\mathcal D$. All but finitely many $s_n$ fix all points of $D_\alpha$ and commute with $g$, and then they fix the points of $gD_\alpha$.
