---
name: 'Under $\mathsf{PFA}$, separated large sets give an $\omega_1$-sequence'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.DJData.exists_sequence_of_pfa
references:
- source: dow-juhasz-2023
  locator: Theorem 3.1
  note: the forcing notion and its properness, for families of countable sets with a common point in their closures
---
## Statement

Let $\iota:Y\to X$ be a map from a set to a topological space, and let
$\mathcal A$ be a family of subsets of $Y$, called *large*. Suppose we are
given

- for each large $A$ a set $A^*\subseteq Y$;
- for each finite $\mathcal C\subseteq\mathcal A$ a countable set
  $s(\mathcal C)\subseteq Y$;
- for each $y\in Y$ an open set $U_y\ni\iota(y)$ and a large set $A_y$.

For $\mathcal B\subseteq\mathcal A$ let $S(\mathcal B)$ be the union of the
sets $s(\mathcal C)$ over the finite $\mathcal C\subseteq\mathcal B$. Assume
that

1. for every countable $\mathcal B\subseteq\mathcal A$ some $y\in Y$ satisfies
   $y\in A^*$ and $\iota(y)\in\overline{\iota[A\cap S(\mathcal B)]}$ for all
   $A\in\mathcal B$;
2. if $H\subseteq Y$ meets $\bigcap_{A\in\mathcal B}A^*$ for every countable
   $\mathcal B\subseteq\mathcal A$, then $H$ contains a large set.

Under the [Proper Forcing Axiom](../axioms/pfa.md) there is a sequence
$(x_\alpha)_{\alpha<\omega_1}$ in $Y$ such that for every $\delta<\omega_1$
some $s\in Y$ has $\iota(x_\eta)\in U_s$ for all $\eta<\delta$, and
$x_\zeta\in A_s^*$ and $\iota(x_\zeta)\in\overline{\iota[A_s]}$ for all
$\zeta\ge\delta$.

## Proof

*Models.* Let $\theta$ be a large regular cardinal, and let $H(\theta)$ be the set
of all sets whose transitive closure has fewer than $\theta$ elements. In this proof a *model* is
a countable elementary submodel of $H(\theta)$ containing all the given
objects and a fixed function that chooses, for each countable
$\mathcal B\subseteq\mathcal A$, a point $y$ as in (1). Let $y_M$ be the point
chosen for $\mathcal A\cap M$. If $M\in N$ are models, then $M\subseteq N$ and
$y_M\in N$. We use two facts about a model $M$.

(a) If $A\in\mathcal A\cap M$, then $y_M\in A^*$ and
$\iota(y_M)\in\overline{\iota[A\cap M]}$. Indeed $s(\mathcal C)\subseteq M$ for
every finite $\mathcal C\subseteq\mathcal A\cap M$, since $s(\mathcal C)$ is a
countable element of $M$.

(b) If $T\in M$ is a subset of $Y$ with $y_M\in T$, then $T$ contains a large
set. Otherwise, by (2) and elementarity, some countable
$\mathcal B\in M$ with $\mathcal B\subseteq\mathcal A$ has
$T\cap\bigcap_{A\in\mathcal B}A^*=\varnothing$. But $\mathcal B\subseteq M$, so
$y_M$ lies in this intersection.

*The partial order.* Let $P$ be the set of finite sets $p$ of models that are
linearly ordered by $\in$. For $N\in p$ let $W(p,N)$ be the intersection of the
sets $U_{y_K}$ over the $K\in p$ with $\iota(y_N)\in U_{y_K}$. It is an open
neighbourhood of $\iota(y_N)$ contained in $U_{y_N}$. A condition $q$ is
stronger than $p$ if $p\subseteq q$ and, whenever $M\in q\setminus p$ belongs
to some member of $p$ and $N$ is the least such member, $\iota(y_M)\in W(p,N)$.

This relation is transitive. Let $r$ be stronger than $q$ and $q$ stronger than
$p$, and let $M\in r\setminus p$ with $N$ the least member of $p$ above $M$. We
may assume $M\notin q$. Let $K$ be the least member of $q$ above $M$. Then
$\iota(y_M)\in W(q,K)$. If $K=N$, we are done since $W(q,N)\subseteq W(p,N)$.
Otherwise $K\in N$ and $K\notin p$, so $\iota(y_K)\in W(p,N)$. Every set
$U_{y_L}$ with $L\in p$ that contains $\iota(y_N)$ therefore contains
$\iota(y_K)$, so $W(q,K)\subseteq W(p,N)$.

If $p\in M$ for a model $M$, then all members of $p$ belong to $M$, and
$p\cup\{M\}$ is a condition stronger than $p$.

*Properness.* Let $M^*$ be a countable elementary submodel of $H(\lambda)$,
where $\lambda$ is much larger than $\theta$, containing $P$, $\theta$, the
given objects and the fixed choice function, and let $p\in P\cap M^*$. Then $M=M^*\cap H(\theta)$ is a model, and
$q=p\cup\{M\}$ is stronger than $p$. Let $D\in M^*$ be a dense subset of $P$
and let $r$ be stronger than $q$. We find a member of $D\cap M^*$ compatible
with $r$. Strengthening $r$, we may assume $r\in D$.

Let $r_0=r\cap M$, and let $K_1\in\dots\in K_k$ be the other members of $r$, so
that $K_1=M$. Let $\Lambda\subseteq Y^k$ be the set of the tuples
$(y_{L_1},\dots,y_{L_k})$ over all models $L_1\in\dots\in L_k$ above all
members of $r_0$ with $r_0\cup\{L_1,\dots,L_k\}\in D$. It belongs to $M^*$ and to
$H(\theta)$, so it is in $M$. Write $\mathsf Q u\,\varphi(u)$ for "the set
$\{u\in Y:\varphi(u)\}$ contains a large set". Then
$$
\mathsf Q u_1\cdots\mathsf Q u_k\ (u_1,\dots,u_k)\in\Lambda .
$$
Indeed the set of $u$ with $(y_{K_1},\dots,y_{K_{k-1}},u)\in\Lambda$ is in
$K_k$ and contains $y_{K_k}$, so it contains a large set by (b). Then the set of
$u$ with $\mathsf Q u_k\,(y_{K_1},\dots,y_{K_{k-2}},u,u_k)\in\Lambda$ is in
$K_{k-1}$ and contains $y_{K_{k-1}}$. After $k$ steps we get the claim.

Now choose $u_1,\dots,u_k\in M$ in turn, keeping the remaining quantified
statement true, such that $\iota(u_i)\in W(r,M)$. This is possible: the set of
suitable $u_i$ is in $M$ and contains a large set $A$, which we may take in $M$.
By (a), $\iota(y_M)\in\overline{\iota[A\cap M]}$, so some $u_i\in A\cap M$ has
$\iota(u_i)$ in the neighbourhood $W(r,M)$ of $\iota(y_M)$. By elementarity
there are models $L_1\in\dots\in L_k$ in $M^*$, and hence in $M$, with
$y_{L_i}=u_i$, above all members of $r_0$, and with
$r'=r_0\cup\{L_1,\dots,L_k\}\in D$. The set $r\cup r'$ is linearly ordered by
$\in$, as each $L_i$ is in $M$. It is stronger than $r'$, since the new models
$K_j$ are above all members of $r'$. It is stronger than $r$, since $M$ is the
least member of $r$ above any $L_i$, and $\iota(y_{L_i})=\iota(u_i)\in W(r,M)$.

So for every dense $D\subseteq P$ in $M^*$ the set $D\cap M^*$ is predense above
$q$. This gives a winning strategy for Player II in the properness game from
$p$. In round $n$, when Player I plays $D_n$, choose a countable elementary
submodel $M_n^*$ of $H(\lambda)$ containing $P$, $\theta$, the given objects, the
choice function, $p$, $D_n$ and, if $n>0$, also $M_{n-1}^*$, and play
$P\cap M_n^*$. The union $M^*=\bigcup_nM_n^*$ is a countable elementary submodel
of $H(\lambda)$ that contains every $D_n$, and $P\cap M^*$ is the union of the
sets played by Player II. So $P$ is proper.

*The sequence.* For $\alpha<\omega_1$ the conditions with a member $M$ such that
$\alpha\in M$ are dense, since a model containing a given condition and $\alpha$
can be added on top. By $\mathsf{PFA}$ a filter $G\subseteq P$ meets all these
sets. The members of $\bigcup G$ are linearly ordered by $\in$. Each contains
only countably many others, and every $\alpha<\omega_1$ is in one of
them. So they form an increasing sequence $(M_\alpha)_{\alpha<\omega_1}$. Write
$y_\alpha=y_{M_\alpha}$, and choose $p_\alpha\in G$ with
$M_\alpha\in p_\alpha$.

For $\alpha>0$ choose $g(\alpha)<\alpha$ such that every member of $p_\alpha$ below
$M_\alpha$ is some $M_\beta$ with $\beta\le g(\alpha)$. By [Fodor's lemma](../glossary/club-and-stationary-sets.md) there
are $\gamma<\omega_1$ and an uncountable set $E$ of ordinals $\alpha>\gamma$
with $g(\alpha)=\gamma$. Let $\alpha<\beta$ be in $E$. Then
$M_\alpha\notin p_\beta$, and $M_\beta$ is the least member of $p_\beta$ above
$M_\alpha$. Some $r\in G$ is stronger than $p_\alpha$ and $p_\beta$, so
$\iota(y_\alpha)\in W(p_\beta,M_\beta)\subseteq U_{y_\beta}$. Moreover
$A_{y_\alpha}\in M_\beta$, so (a) gives $y_\beta\in A_{y_\alpha}^*$ and
$\iota(y_\beta)\in\overline{\iota[A_{y_\alpha}]}$.

Let $(e_\xi)_{\xi<\omega_1}$ enumerate $E$ increasingly. Put
$x_\delta=y_{e_{\omega\cdot\delta+1}}$, and for each $\delta$ take
$s=y_{e_{\omega\cdot\delta}}$. If $\eta<\delta\le\zeta$, then
$\omega\cdot\eta+1<\omega\cdot\delta<\omega\cdot\zeta+1$, so the last paragraph
gives the required properties. $\blacksquare$
