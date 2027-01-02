---
name: The homeomorphisms are those of the group topology
order: 1
status: lean
lean: TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.homeomorphisms
---
## Statement

A bijection $Y\to Y$ is a homeomorphism of the space $Y$ if and only if it is a homeomorphism of $Y$ with the group topology.

## Proof

Homeomorphisms of the group topology preserve the dense open sets, so they are homeomorphisms of the space.

*Claim. Let $f:Y\to\{0,1\}$ be a function whose restriction to every closed set with empty interior is continuous, with respect to the group topology. Then $f$ is continuous in the group topology.* For $y,z\in Y$ and $U\subseteq J$ write $y\sim_Uz$ if $\phi(y)$ and $\phi(z)$ agree on $U$. First let $T\subseteq J$ be infinite and $y\in Y$. The set
$\{z\in Y:z\sim_Ty\}$ is closed. Its interior is empty: a neighbourhood of a point $z$ of the set contains all $w$ with $w\sim_Uz$ for a certain finite $U$, and by (E) in the [definition](../index.md) there is such a $w$ whose value at some element of $T\setminus U$ is different. Since $f$ is continuous on this set, we obtain

- ($*$) *for every infinite $T\subseteq J$ and $y\in Y$ there is a finite set $G\subseteq J$ such that $z\sim_{T\cup G}y$ implies $f(z)=f(y)$.*

Suppose that $f$ is not continuous at $y\in Y$. For every finite $U\subseteq J$ there is $z_U\in Y$ with $z_U\sim_Uy$ and $f(z_U)\ne f(y)$. Let $T_0\subseteq J$ be countably infinite, and let $G(U)$ be a finite set as in ($*$) for $T_0$ and $z_U$. There is a countable set $L\supseteq T_0$ such that $G(U)\subseteq L$ for every finite $U\subseteq L$. As $J$ is uncountable, there is
a countably infinite $T\subseteq J\setminus L$. Let $G$ be a finite set as in ($*$) for $T$ and $y$, and let $U=G\cap L$. By (E) there is $w\in Y$ with
$$
w\sim_Lz_U,\qquad w\sim_{(T\cup G)\setminus L}y.
$$
Since $T_0\cup G(U)\subseteq L$, we have $f(w)=f(z_U)$. On $G\cap L=U$ the values of $z_U$ and $y$ agree, so $w\sim_{T\cup G}y$ and $f(w)=f(y)$. This contradicts $f(z_U)\ne f(y)$.

*The homeomorphisms of the space.* Let $e$ be a homeomorphism of the space $Y$, and let $C\subseteq Y$ be clopen in the group topology. Let $f(y)=1$ if $e(y)\in C$, and $f(y)=0$ otherwise. We show that $f$ is continuous on every set $N$ that is closed and has empty interior in the group topology. Such a set is closed in the space and different from $Y$, and so is $e(N)$. Hence $e(N)$ is closed and has empty interior in
the group topology, and the same holds for $e(N)\cap C$ and $e(N)\setminus C$. So these two sets are closed in the space. Their preimages $N\cap e^{-1}(C)$ and $N\setminus e^{-1}(C)$ are closed in the space, and therefore in the group topology. This shows that $f$ is continuous on $N$.

By the claim $f$ is continuous, and $e^{-1}(C)$ is open in the group topology. The clopen sets form a base, so $e$ is continuous in the group topology. The same argument applies to $e^{-1}$. $\blacksquare$
