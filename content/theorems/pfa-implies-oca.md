---
name: The Proper Forcing Axiom implies the Open Coloring Axiom
kind: general
status: lean
lean: TopologyByExample.SetTheory.oca_of_pfa
axiom_implication:
  hypothesis: pfa
  conclusion: oca
---
## Statement

The [Proper Forcing Axiom](../axioms/pfa.md) implies the [Open Coloring Axiom](../axioms/oca.md).

## Proof

Let $X$ be a separable metric space and $K\subseteq X\times X$ symmetric and open. Call $S\subseteq X$ *free* if $(x,y)\notin K$ for all distinct $x,y\in S$, and *homogeneous* if $(x,y)\in K$ for all distinct $x,y\in S$. The closure of a free set is free, because $K$ is open. Assume that $X$ is not a countable union of free sets. We need an uncountable homogeneous set.

*A lemma under the continuum hypothesis.* Assume $\mathrm{CH}$. We show that there is an uncountable $Y\subseteq X$ such that every uncountable family of pairwise disjoint nonempty finite homogeneous subsets of $Y$ has two different members whose union is homogeneous.

The spaces $X^k$ with $k\ge1$ have at most $2^{\aleph_0}=\aleph_1$ closed subsets altogether. List them as $(C_\eta)_{\eta<\omega_1}$. Choose points $y_\xi\in X$ for $\xi<\omega_1$ recursively, so that $y_\xi\ne y_\zeta$ for $\zeta<\xi$, and so that $y_\xi$ lies in no free set of the form $\{t\in X:(a,t)\in C_\eta\}$, where $\eta<\xi$, $C_\eta\subseteq X^k$ and $a$ is a tuple of $k-1$ points $y_\zeta$ with $\zeta<\xi$. This excludes countably many free sets, including singletons, so a choice is possible. Let $Y=\{y_\xi:\xi<\omega_1\}$.

Given an uncountable family as above, we may assume that all members have $n$ elements. Write each as a tuple $(x_1,\dots,x_n)$ with indices increasing. The points $x_i$ of one member are distinct and $K$ is open, so there are basic open sets $W_i\ni x_i$ with $W_i\times W_j\subseteq K$ for $i\ne j$. There are countably many choices, so we may assume that the $W_i$ are the same for all members. Let $F\subseteq X^n$ be the uncountable set of tuples obtained. It is enough to find $z,z'\in F$ and disjoint open sets separating $z_n$ from $z'_n$ such that $(z_i,z'_i)\in K$ for every $i$. Then $z\ne z'$, and $(z_i,z'_j)\in K$ also for $i\ne j$, so the two members are different and their union is homogeneous.

Fix a countable base of $X$. For $k\le n$ and basic open sets $U_{k+1},V_{k+1},\dots,U_n,V_n$ let
$$F^U=\{z\in F:z_i\in U_i\text{ for }i>k\},\qquad F^V=\{z\in F:z_i\in V_i\text{ for }i>k\},$$
and for $k\ge1$ let $C\subseteq X^k$ be the intersection of the closures of the projections of $F^U$ and $F^V$ to the first $k$ coordinates. Only countably many sets $C$ arise. Since the members of the family are disjoint, there is $x\in F$ all of whose entries have an index larger than an index $\eta$ of each of these sets in the list. We choose $U_n,V_n,U_{n-1},V_{n-1},\dots,U_1,V_1$ in turn, with $U_i\cap V_i=\varnothing$ and $U_i\times V_i\subseteq K$, such that after the choice for all $i>k$ the point $(x_1,\dots,x_k)$ is in the closures of the projections of both $F^U$ and $F^V$. For $k=n$ this holds as $x\in F$. Suppose it holds for $k\ge1$. Then $x_k$ lies in the section $\{t:(x_1,\dots,x_{k-1},t)\in C\}$. By the choice of the points of $Y$ this section is not free, so it contains $u\ne v$ with $(u,v)\in K$. Choose disjoint basic neighbourhoods $U_k\ni u$ and $V_k\ni v$ with $U_k\times V_k\subseteq K$. As $(x_1,\dots,x_{k-1},u)$ and $(x_1,\dots,x_{k-1},v)$ are in $C$, the condition holds for $k-1$. After the last step $F^U$ and $F^V$ are nonempty, and any $z\in F^U$ and $z'\in F^V$ are as required.

*The partial order.* Let $P$ be the partial order of countable partial functions from $\omega_1$ to $\mathbb R$. It is countably closed, so it adds no new sequences of elements of the ground model indexed by $\mathbb{N}$, and it forces $\mathrm{CH}$. It also forces that $X$ is still not a countable union of free sets. Indeed, we could take the free sets to be closed in $X$, and a sequence of closed subsets of $X$ is determined by a sequence of sets of basic open sets, which belongs to the ground model. In the extension take $Y$ as in the lemma, and let $Q$ be the partial order of finite homogeneous subsets of $Y$, ordered by inclusion.

The partial order $Q$ satisfies the countable chain condition. Given uncountably many elements, we may assume by the [$\Delta$-system lemma](finite-delta-system.md) that they have the form $r\cup s_\xi$ with $s_\xi$ nonempty, pairwise disjoint and disjoint from $r$. By the lemma there are $\xi\ne\eta$ with $s_\xi\cup s_\eta$ homogeneous, and then $r\cup s_\xi\cup s_\eta$ is homogeneous.

It follows that some element $q$ of $Q$ forces the generic filter to contain $\{y_\xi\}$ for uncountably many $\xi$. Otherwise it is forced, by the countable chain condition, that all such $\xi$ are below a fixed countable ordinal $\beta$, and the condition $\{y_\beta\}$ contradicts this.

*Conclusion.* Both $P$ and $Q$ are proper, and a two-step iteration of proper partial orders is proper. So $P*Q$ is proper. Let $(p,q)$ be a condition such that $p$ forces the property of $q$ just stated. The conditions stronger than $(p,q)$ form a proper partial order. For $\alpha<\omega_1$ let $D_\alpha$ be the set of its members that, for some $\xi\ge\alpha$ and some $x\in X$, force $y_\xi=x$ and $\{y_\xi\}\in G_Q$, where $G_Q$ is the generic filter of $Q$. Each $D_\alpha$ is open dense. By the Proper Forcing Axiom there is a filter meeting every $D_\alpha$. For each $\alpha$ pick a member of the filter in $D_\alpha$, with $\xi_\alpha\geq\alpha$ and $x_\alpha\in X$ as in the definition, and let $H$ be the set of the points $x_\alpha$. Any two of the chosen conditions have a common strengthening. It forces $\{x_\alpha,x_\beta\}$ to be contained in an element of $Q$, so $x_\alpha=x_\beta$ or $(x_\alpha,x_\beta)\in K$. It also forces $x_\alpha\ne x_\beta$ if $\xi_\alpha\ne\xi_\beta$. As $\xi_\alpha\ge\alpha$, there are uncountably many different $\xi_\alpha$. So $H$ is an uncountable homogeneous set. $\blacksquare$
