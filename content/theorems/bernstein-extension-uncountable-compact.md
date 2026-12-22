---
name: Uncountable compact subsets and k-covers of a Bernstein extension
kind: general
concerns:
  properties: [k-lindelof]
  operators: [bernstein-extension]
status: lean
lean: TopologyByExample.BernsteinExtension.not_kLindelof
---
## Statement

Let $X$ be a space with an uncountable compact subset, and let $N$ be a [$T_1$](../properties/t1.md) space that is not
[countably compact](../properties/countably-compact.md). Then the
[Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is not [$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

Some infinite subset of the $T_1$ space $N$ has no accumulation point. So there are distinct points $p_0,p_1,\dots$ of $N$ such
that $\{p_s:s\in A\}$ is closed in $N$ for every $A\subseteq\mathbb N$. Let $C\subseteq X$ be compact and uncountable, and choose
distinct points $x_\alpha\in C$ for $\alpha<\omega_1$. Let $M_\alpha$ be the private copy $N_{x_\alpha,0}$ of $N$, and write
$p_s^\alpha$ for the point $p_s$ in $M_\alpha$.

*The cover.* For $n\in\mathbb N$ and a set $S\subseteq\omega_1$ with $n+1$ elements let
$$
U_{S,n}=\mathcal B(X,N)\setminus\{p_s^\alpha:\alpha\in S,\ s\ge n\}.
$$
This is a proper open subset, since the copies are closed subspaces and $S$ is finite. We show that each compact set $K$ is contained in
one of these sets. For each $\alpha$ the set $K\cap M_\alpha$ is compact. The complements in $M_\alpha$ of the sets
$\{p_s^\alpha:s\ge n\}$ are open, increase with $n$ and cover $M_\alpha$. So there is $n(\alpha)$ such that $p_s^\alpha\in K$ implies
$s<n(\alpha)$. The function $\alpha\mapsto n(\alpha)$ takes some value $n$ infinitely often, as $\omega_1$ is uncountable. Let $S$
consist of $n+1$ ordinals with this value. Then $K\subseteq U_{S,n}$. So the sets $U_{S,n}$ form a $k$-cover.

*No countable subfamily is a $k$-cover.* Let a countable family of sets $U_{S,n}$ be given, and let $T\subseteq\omega_1$ be the
union of the corresponding sets $S$. As $T$ is countable, there is an injection $e\colon T\to\mathbb N$. Let
$$
K=C\cup\{p_{e(\alpha)}^\alpha:\alpha\in T\}.
$$
This set is compact. Indeed, let open sets cover $K$. Finitely many of them cover $C$, and their union $O$ is open. Each point of $C$
has a neighbourhood $W$ in $X$ such that $O$ misses only finitely many private copies of points of $W$. Finitely many of
these neighbourhoods cover $C$, so $O$ misses only finitely many of the copies $M_\alpha$. Thus $O$ contains all but finitely
many points of $K$.

Suppose that $K\subseteq U_{S,n}$ for a member of the family. Then $S\subseteq T$ and $e(\alpha)<n$ for all $\alpha\in S$. So $e$ maps
the set $S$ with $n+1$ elements injectively into a set with $n$ elements, which is impossible. $\blacksquare$
