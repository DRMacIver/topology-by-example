---
name: Stages
order: 2
status: lean
lean: TopologyByExample.AlmostDisjointMotion.Schedules.planWith
---
## Statement

Let $G$, $X$, $G_n$ and $\rho_n$ be as in the [definition](../index.md), in any of the three cases, and let $Q$ be a property of elements of $G$ such that, for all $n\in\mathbb N$ and all finite $S\subseteq X$, there is
$s\in G$ that has the property $Q$, satisfies $s^2=1$ and $\rho_n(s)=1$, commutes with all elements of $G_n$ and fixes all points of $S$. Then there are

* points $a_n,b_n\in X$ and numbers $\chi_r(n)\in\{0,1\}$ for $n\in\mathbb N$ and $r\subseteq\mathbb N$,
* numbers $L_0<L_1<\cdots$, for which we write $\Lambda_n=G_{L_n}$ and $\pi_n=\rho_{L_n}$,
* finite sets $Y_n\subseteq X$ and elements $t_n,s_n\in\Lambda_{n+1}$, where each $s_n$ has the property $Q$,

with the following properties.

1. Let $a,b\in X$, let $P$ be a finite set of subsets of $\mathbb N$ and $c:P\to\{0,1\}$. There are infinitely many $n$ with $(a_n,b_n)=(a,b)$ and $\chi_r(n)=c(r)$ for all $r\in P$.
2. For every subgroup $H$ of $\Lambda_n\cap\ker\rho_0$ there is $y\in Y_n$ with $H=\{g\in\Lambda_n:gy=y\}$.
3. If $m<n$, $g\in\Lambda_n$ and $y\in Y_m$, then $gy\notin Y_n$.
4. $\pi_n(t_n)=1$ and $t_na_n=b_n$. For every $x\in X$ we have $t_nx=x$ for all but finitely many of the $n$ with $x\notin\{a_n,b_n\}$. If $m\le n$, $g\in\Lambda_n$, $y\in Y_m$ and
   $gy\notin\{a_n,b_n\}$, then $t_ngy=gy$.
5. $\pi_n(s_n)=1$, $s_n^2=1$, and $s_n$ commutes with all elements of $\Lambda_n$. For every $x\in X$ we have $s_nx=x$ for all but finitely many $n$. If $m\le n$, $g\in\Lambda_n$ and $y\in Y_m$, then $s_ngy=gy$.

## Proof

*Property 1.* Let $\theta$ be a function on $\mathbb N$ that takes as values all quadruples $(a,b,m,\mathcal S)$, where $a,b\in X$, $m\in\mathbb N$ and $\mathcal S$ is a finite set of finite subsets of
$\mathbb N$, and each of them infinitely often. There is one, since there are countably many quadruples. If $\theta(n)=(a,b,m,\mathcal S)$, put $a_n=a$, $b_n=b$, and $\chi_r(n)=1$ if
$\{i\in r:i<m\}\in\mathcal S$, and $\chi_r(n)=0$ otherwise. Given $a,b,P$ and $c$, choose $m$ so large that the sets $\{i\in r:i<m\}$ for $r\in P$ are all different, and let $\mathcal S$ consist of those
with $c(r)=1$. Each of the infinitely many $n$ with $\theta(n)=(a,b,m,\mathcal S)$ is as required.

*The other properties.* Let $x_0,x_1,\dots$ be an enumeration of $X$, and $L_0=0$. Suppose that $L_n$ and the sets $Y_m$ for $m<n$ have been constructed. The group $\Lambda_n$ is finite and has finitely many
subgroups. By assertion 1 about [the motions](motions.md) we can choose for each subgroup $H$ of $\Lambda_n\cap\ker\rho_0$ a point with the property in 2, outside the finite set of all $gy$
with $g\in\Lambda_n$ and $y\in Y_m$, $m<n$. Let $Y_n$ be the set of these points. This gives 2 and 3.

Let $S_n$ be the finite set that consists of $x_0,\dots,x_n$ and of all $gy$ with $g\in\Lambda_n$ and $y\in Y_m$, $m\le n$. By assertion 2 about the motions there is $t_n$ with
$\pi_n(t_n)=1$ and $t_na_n=b_n$ that fixes all points of $S_n\setminus\{a_n,b_n\}$. By hypothesis there is $s_n$ with the property $Q$, with $s_n^2=1$ and $\pi_n(s_n)=1$, that commutes with the elements
of $\Lambda_n$ and fixes all points of $S_n$. Finally choose $L_{n+1}>L_n$ such that $t_n,s_n\in G_{L_{n+1}}$. Properties 4 and 5 hold, since every $x\in X$ belongs to $S_n$ for all large $n$. $\blacksquare$

The theorem will be applied to two properties. For the first $Q$ says that $s=1$, and the hypothesis is trivial. For the second $Q$ says that $s\ne1$, and the hypothesis
is assertion 3 about [the motions](motions.md), where $X_0=\{0,1\}$.
