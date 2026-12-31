---
name: 'Under $\mathsf{PFA}$ and $\mathfrak c=\aleph_2$, countably tight countable-dimensional $k_2$-spaces are pseudoradial'
kind: implication
hypotheses: [k2-space, countable-tightness, countable-dimensional]
conclusion: pseudoradial
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.PfaPseudoradial.pseudoradial
lean_proof: "TopologyByExample.PfaPseudoradial.pseudoradial (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md). Every
[$k_2$-space](../properties/k2-space.md) with
[countable tightness](../properties/countable-tightness.md) that is
[countable-dimensional](../properties/countable-dimensional.md) is
[pseudoradial](../properties/pseudoradial.md).

## Proof

Let $X$ be such a space and suppose that $B\subseteq X$ is radially closed but
not closed. As $X$ is a $k_2$-space, there are a compact Hausdorff space $K$ and
a continuous map $g:K\to X$ such that $H=g^{-1}(B)$ is not closed. We derive a
contradiction.

### Conditions

We shall find a nonempty preordered set $\mathcal P$, whose members we call
conditions, and nonempty closed sets $p^\circ\subseteq K$ for
$p\in\mathcal P$ such that $q\le p$ implies $q^\circ\subseteq p^\circ$ and

1. if $O\subseteq K$ is open and meets $p^\circ$, then $q^\circ\subseteq O$ for
   some $q\le p$;
2. if $x\in p^\circ$, there are an open set $U\ni g(x)$ and $q\le p$ with
   $g[q^\circ]\cap U=\varnothing$;
3. every nonempty family of at most $\aleph_1$ conditions in which any two
   members have a lower bound in the family has a lower bound in $\mathcal P$.

As $H$ is not compact, there is a family $\mathcal F$ of closed subsets of $K$
such that every finite subfamily has a common point in $H$ but
$H\cap\bigcap\mathcal F=\varnothing$. Take one of least cardinality $\kappa$.
Then $\kappa$ is infinite. By minimality,

(m) *if fewer than $\kappa$ closed sets are such that any finitely many of them
have a common point in $H$, then all of them have a common point in $H$.*

*The case $\kappa=\aleph_0$.* Let $\mathcal F=\{F_0,F_1,\dots\}$ and choose
$h_n\in H\cap F_0\cap\dots\cap F_n$. Conditions are the infinite subsets of
$\mathbb N$, for instance $\mathbb N$ itself, with $D\le C$ if $D\setminus C$ is finite. Let $C^\circ$ be the
set of $x\in K$ such that $\{n\in C:h_n\in V\}$ is infinite for every
neighbourhood $V$ of $x$. It is closed, and nonempty by compactness, and
$D\le C$ implies $D^\circ\subseteq C^\circ$. If $F$ is closed and
$h_n\in F$ for all but finitely many $n\in C$, then $C^\circ\subseteq F$. In
particular $C^\circ\subseteq\bigcap\mathcal F$, so $C^\circ\cap H=\varnothing$.

For (1) let $x\in O\cap C^\circ$, let $N\subseteq O$ be a closed neighbourhood
of $x$ and take $D=\{n\in C:h_n\in N\}$. For (2) let $x\in C^\circ$. If
$D=\{n\in C:g(h_n)\notin U\}$ is infinite for some open $U\ni g(x)$, then
$g[D^\circ]\cap U=\varnothing$. Otherwise the points $g(h_n)$, $n\in C$, form
a sequence in $B$ that converges to $g(x)$, so $g(x)\in B$ and
$x\in H\cap C^\circ$, a contradiction. For (3), a family as described has the
property that any finitely many members have infinite intersection. The
Proper Forcing Axiom [implies](pfa-implies-ma-aleph-one.md) Martin's axiom at
$\aleph_1$. We apply it to the pairs $(s,\mathcal E)$, where $s\subseteq\mathbb N$ is
finite and $\mathcal E$ is a finite subset of the family. Let $(s',\mathcal E')$ extend
$(s,\mathcal E)$ if $s\subseteq s'$, $\mathcal E\subseteq\mathcal E'$ and
$s'\setminus s\subseteq C$ for all $C\in\mathcal E$. Pairs with
the same first coordinate are compatible, so there is no uncountable antichain.
The pairs with $C\in\mathcal E$, for a given $C$ in the family, are dense, and so
are those with $|s|\ge n$, for a given $n$. Let $S$ be the union of the first
coordinates of a filter meeting these dense sets. Then $S$ is infinite and
$S\setminus C$ is finite for every $C$ in the family, so $S$ is a lower bound.

*The case $\kappa>\aleph_0$.* Conditions are the decreasing families
$\Theta=(\Theta_\xi)_{\xi<\kappa}$ of closed subsets of $K$ with
$H\cap\Theta_\xi\ne\varnothing$ for all $\xi$ and
$H\cap\bigcap_\xi\Theta_\xi=\varnothing$. Let $\Theta'\le\Theta$ if for every
$\xi$ there is $\eta$ with $H\cap\Theta'_\eta\subseteq\Theta_\xi$, and let
$\Theta^\circ=\bigcap_\xi\overline{H\cap\Theta_\xi}$. This set is nonempty by
compactness, and $\Theta'\le\Theta$ implies
$\Theta'^\circ\subseteq\Theta^\circ$. If $\mathcal F=\{F_\xi:\xi<\kappa\}$, the
sets $\Theta_\xi=\bigcap_{\zeta\le\xi}F_\zeta$ form a condition by (m).

For (1) let $x\in O\cap\Theta^\circ$ and let $N\subseteq O$ be a closed
neighbourhood of $x$. Then $(\Theta_\xi\cap N)_\xi$ is a condition below
$\Theta$, and its associated set is contained in $N$.

For (2) let $x\in\Theta^\circ$. Suppose first that for some open $U\ni g(x)$ no
set $H\cap\Theta_\xi$ is contained in $g^{-1}(U)$. Then
$(\Theta_\xi\setminus g^{-1}(U))_\xi$ is a condition below $\Theta$, and its
associated set misses $g^{-1}(U)$. Now suppose that there is no such $U$. Choose
$a_\xi\in H\cap\Theta_\xi$. The sequence $(g(a_\xi))_{\xi<\kappa}$ in $B$
converges to $g(x)$, so $x\in H$. But
$x\in\Theta^\circ\subseteq\bigcap_\xi\Theta_\xi$, a contradiction.

For (3) let $(\Theta^j)_{j\in J}$ be a family as described with
$|J|\le\aleph_1\le\kappa$, and let $e:J\to\kappa$ be injective. Let $\Theta_\xi$
be the intersection of the sets $\Theta^j_\xi$ with $e(j)\le\xi$. These are
fewer than $\kappa$ closed sets. Given finitely many of them, some
$\Theta^i$ in the family is below the corresponding $\Theta^j$. So for some
$\eta$ the nonempty set $H\cap\Theta^i_\eta$ is contained in all of them. By (m)
$H\cap\Theta_\xi\ne\varnothing$. The family $(\Theta_\xi)$ is decreasing. Since
$\Theta_\eta\subseteq\Theta^j_\xi$ for $\eta\ge\max(\xi,e(j))$, its
intersection misses $H$, and it is a lower bound of all $\Theta^j$.

### A zero-dimensional piece

Let $X=\bigcup_nA_n$ with every $A_n$
[zero-dimensional](../properties/zero-dimensional.md). Call two points of $X$
*distinguishable* if some open set contains exactly one of them. We claim that
there are $n$ and $p_0\in\mathcal P$ such that for every $p\le p_0$ the set
$A_n\cap g[p^\circ]$ contains two distinguishable points.

Otherwise, for every $n$ and $p$ there is $q\le p$ with
$A_n\cap g[q^\circ]=\varnothing$. Indeed, let $q'\le p$ be such that no two
points of $A_n\cap g[q'^\circ]$ are distinguishable. If this set is nonempty, take
$x\in q'^\circ$ with $g(x)\in A_n$, and $U\ni g(x)$ and $q\le q'$ as in (2).
Every open set containing $g(x)$ contains all of $A_n\cap g[q'^\circ]$, and
$g[q^\circ]\cap U=\varnothing$. So there is a decreasing sequence $(q_n)$ of
conditions with $A_n\cap g[q_n^\circ]=\varnothing$. By (3) it has a lower bound
$q$, and $g[q^\circ]$ misses all $A_n$. This is impossible as $q^\circ$ is
nonempty.

Fix such $n$ and $p_0$, and write $A=A_n$.

### A recursion of length $\omega_2$

There are $\aleph_2^{\aleph_0}=\mathfrak c^{\aleph_0}=\aleph_2$ countable
subsets of $\omega_2$. So there is a list $(b_\xi)_{\xi<\omega_2}$ of them in
which each occurs at cofinally many places. By recursion on $\xi<\omega_2$ we
choose conditions $q_\xi\le p_0$, points $w_\xi\in K$ and sets $W_\xi,V_\xi$
such that

- $q_\xi\le q_\eta$ and $w_\xi\in q_\eta^\circ$ for all $\eta<\xi$, and
  $g(w_\xi)\in A$;
- $W_\xi$ is a clopen subset of $A$ containing $g(w_\xi)$, and $V_\xi$ is an open
  subset of $X$ disjoint from $W_\xi$ with $g[q_\xi^\circ]\subseteq V_\xi$;
- if $Z_\xi=\{g(w_\eta):\eta\in b_\xi,\ \eta<\xi\}$, then either
  $A\cap g[q_\xi^\circ]\subseteq\overline{Z_\xi}$, or $g[q_\xi^\circ]$ is contained in
  an open set disjoint from $Z_\xi$.

At stage $\xi$, there are at most $\aleph_1$ earlier conditions, and they form a
decreasing sequence. By (3) there is a condition $p_1$ below all of them and
below $p_0$. If
$A\cap g[p_1^\circ]\subseteq\overline{Z_\xi}$, let $p_2=p_1$. Otherwise
$p_1^\circ$ meets the open set $g^{-1}(X\setminus\overline{Z_\xi})$, and (1) gives
$p_2\le p_1$ with $g[p_2^\circ]\subseteq X\setminus\overline{Z_\xi}$. By the choice of
$p_0$ there are $y,z\in p_2^\circ$ such that $g(y),g(z)$ are distinguishable
points of $A$. As $A$ is zero-dimensional, some clopen $W_\xi\subseteq A$
contains $g(y)$ and not $g(z)$. Let $V_\xi$ be an open subset of $X$ with
$V_\xi\cap A=A\setminus W_\xi$. By (1) there is $q_\xi\le p_2$ with
$g[q_\xi^\circ]\subseteq V_\xi$. Put $w_\xi=y$.

### Large sets

Let $R_\xi=\{\eta<\omega_2:w_\eta\in q_\xi^\circ\}$, which contains every
$\eta>\xi$. Call a countable set $S\subseteq\omega_2$ *good* if for some $\xi$
$$
A\cap g[q_\xi^\circ]\subseteq\overline{\{g(w_\eta):\eta\in S\}} .
$$

*Claim. If $T\subseteq\omega_2$ meets every $R_\xi$, then $T$ contains a good
set.* Suppose not. Let $S\subseteq T$ be countable. For some $\xi$ larger than
all elements of $S$ we have $b_\xi=S$. As $S$ is not good, the third item above
gives an open set $V(S)$ that contains $g[q_\xi^\circ]$ and no $g(w_\eta)$ with
$\eta\in S$. Fix such
$\xi$ and $V(S)$ for each countable $S\subseteq T$, and write $m(S)=\xi$. By recursion on $\alpha<\omega_1$ choose
$t_\alpha\in T$ such that $w_{t_\alpha}\in q_{m(S_\beta)}^\circ$ for all
$\beta\le\alpha$, where $S_\beta=\{t_\gamma:\gamma<\beta\}$. This is possible
since $T$ meets $R_\xi$ for some $\xi$ above the countably many ordinals
$m(S_\beta)$. By compactness there is $v\in K$ in the closure of
$\{w_{t_\alpha}:\alpha\ge\beta\}$ for every $\beta<\omega_1$. By continuity and
countable tightness $g(v)$ is in the closure of $\{g(w_\eta):\eta\in S_\beta\}$
for some $\beta<\omega_1$. But $v\in q_{m(S_\beta)}^\circ$, so $V(S_\beta)$ is a
neighbourhood of $g(v)$, and it contains no $g(w_\eta)$ with
$\eta\in S_\beta$. This is a contradiction.

We apply the theorem on [sequences from large sets](pfa-sequence-from-large-sets.md)
to the map $\iota:\omega_2\to A$, $\iota(\xi)=g(w_\xi)$. The large sets are the
good sets and the sets $R_\xi$. If a large set $S$ is one of the $R_\xi$, let
$S^*=S$, and otherwise let $S^*=\omega_2$. Every large set $S$ contains a
good set. This is clear if $S$ is good. Otherwise $S=R_\xi$ for some $\xi$, and
the claim applies, since $R_\xi$ and $R_\zeta$ both contain all
$\eta>\max(\xi,\zeta)$. Choose a good subset, $\sigma(S)$, and let $s(\mathcal C)$ be the union of
the $\sigma(S)$ for $S\in\mathcal C$. The neighbourhood assigned to $\xi$ is
$W_\xi$ and the large set assigned to $\xi$ is $R_\xi$. We check the two
assumptions of that theorem.

- Let $\mathcal B$ be a countable family of large sets. For each
  $S\in\mathcal B$ there is $\xi$ with
  $A\cap g[q_\xi^\circ]\subseteq\overline{\iota[\sigma(S)]}$. Let $\eta$ be above
  these countably many $\xi$, and above some $\zeta$ with $S=R_\zeta$ for every
  $S\in\mathcal B$ of this form. Then $\eta\in S^*$ and
  $\iota(\eta)\in\overline{\iota[\sigma(S)]}$ for all $S\in\mathcal B$, and
  $\sigma(S)\subseteq S\cap s(\{S\})$.
- If $T\subseteq\omega_2$ meets $\bigcap_{S\in\mathcal B}S^*$ for every countable
  family $\mathcal B$ of large sets, then it meets every $R_\xi$, and contains a
  good set by the claim.

So there is a sequence $(x_\alpha)_{\alpha<\omega_1}$ in $\omega_2$ such that for
every $\delta<\omega_1$ some $s<\omega_2$ has $g(w_{x_\eta})\in W_s$ for all
$\eta<\delta$ and $x_\zeta\in R_s$ for all $\zeta\ge\delta$.

By compactness there is $v\in K$ in the closure of $\{w_{x_\zeta}:\zeta\ge\delta\}$
for every $\delta<\omega_1$. By continuity and countable tightness $g(v)$ is in
the closure of $\{g(w_{x_\eta}):\eta<\delta\}$ for some $\delta$. Take $s$ for
this $\delta$. For $\zeta\ge\delta$ we have $w_{x_\zeta}\in q_s^\circ$, so
$v\in q_s^\circ$ and $g(v)\in V_s$. But $V_s$ is open and disjoint from $W_s$,
which contains $g(w_{x_\eta})$ for all $\eta<\delta$. This is a contradiction.
$\blacksquare$
