# Why one countable-support iteration does not suffice

The library realises most of the [table of universes](../universe-combinations.md) by a countable-support iteration of length $\omega_2$ over a model of CH.
For the [eight capture models](README.md) this method fails: an iteration of covering steps loses the localization of $U$ at the first limit of
cofinality $\omega$, and in the end it makes $\operatorname{cov}(\mathcal M)=\aleph_2$. No preservation theorem can repair this. The
coherent patterns of the long construction are what prevents it. The last section shows in the same way why the orders which destroy Souslin trees have to be
combined with the pattern order.

## Setting

$V\models$ CH, $U=\{u_\nu:\nu<\omega_1\}\subseteq2^\omega$ is uncountable, $P$ is a countable-support iteration of length $\omega_2$ of proper orders which preserves $\omega_1$ and $\omega_2$,
with CH at stages below $\omega_2$. Cofinally many steps are orders $L_{\vec D}$ as in [the note on guides](guides.md): trees of letters $a=(n,A)$, where $A\subseteq2^{d(n)}$, $|A|\le n$, with a free ultrafilter at each node which contains, for each
$F\in U$, the set $R_F$ of letters *covering* $F$, that is, $F\restriction d(n)\in A$; also $n\to\infty$. Other steps, such as the order `treePoset` of the library which adds antichains to all Souslin trees (`Forcing/TreePoset`), are allowed in between.

## Lemma 1. New speeds are really new

Say that the speed $d$ is **fresh** in a model if for every infinite $I\subseteq\omega$ and all $A_n\subseteq2^{d(n)}$ with $|A_n|\le n$ ($n\in I$) in the model, the set
$\{F\in U:\forall n\in I\ F\restriction d(n)\in A_n\}$ is countable.

**Lemma.** Let $\ell$ be generic for $L_{\vec D}$ over $V'$, letters numbered by $\omega$. If $d(n)\ge\#\ell(n)$ for all $n$, then $d$ is fresh in $V'[\ell]$. It stays fresh after a step adding no reals.

*Proof.* We may take $d(n)=\#\ell(n)$. Let $\dot A_n$ be names with $|\dot A_n|\le n$. At a node $s$ of length $n$ beyond the stem and a letter $a$, there are finitely many values for $\dot A_n\subseteq2^{\#a}$, so $s^\frown a$ has a pure answer $A_{s,a}$ with
$|A_{s,a}|\le n$. For each $k$ let $B^s_k\subseteq2^k$ be the $D_s$-limit of $A_{s,a}\restriction k$. It has at most $n$ elements, and the $B^s_k$ cohere, so they have at most $n$ branches. Let $Z$ be the countable set of these branches for all $s$.
If $F\notin Z$, then at each $s$ there is $k$ with $F\restriction k\notin B^s_k$, so $F\restriction\#a\notin A_{s,a}$ for $D_s$-almost all $a$. Pruning any condition in this way, it forces $F\restriction d(n)\notin\dot A_n$ for almost all $n$. So only members of $Z$ can be covered at
infinitely many $n$. An order adding no reals changes nothing. $\square$

So it is enough that each covering step uses a speed above the letters of the previous one. In an iteration $L,R,L,R,\dots$ with this rule every covering step from the second on has a fresh speed.

## Lemma 2. At a limit, $U$ is mapped onto all reals

For the $k$-th step, if it is a covering step with generic $\ell_k$, let $e_k(F)$ be the least $m$ such that $\ell_k(i)$ covers $F$ for all $i\ge m$. This is finite for $F\in U$.

**Lemma.** Let $k_0<k_1<\cdots$ be covering steps with fresh speeds and supremum $\delta$, and let $H\in\omega^\omega\cap V[G_{k_0}]$. Fix $\chi_n:\omega\to H(n)+1$ taking every value infinitely often. In $V[G_\delta]$ put
$$g(F)(n)=\chi_n(e_{k_n}(F)).$$
Then for **every** $x\in V[G_\delta]$ with $x\le H$ there is $F\in U$ with $g(F)=x$.

*Proof.* Let $p\Vdash\dot x\le H$. Take a countable elementary $N$ containing everything, and **any** $F\in U\setminus N$. We build $r\le p$ with $r\Vdash g(F)=\dot x$, by the usual fusion for properness. At $k_n$ we have an $(N,P_{k_n})$-generic condition $r\restriction k_n$ and a residual condition
$p_n\in N[G_{k_n}]$, a member of $P_\delta/G_{k_n}$. In $N[G_{k_n}]$ strengthen $p_n$ to $p'$ deciding $\dot x(n)=c$. Let $T=p'(k_n)$.

For a node $t$ of $T$ beyond the stem, $\{F'\in U:\operatorname{succ}_T(t)\subseteq R_{F'}\}$ is countable, because the speed is fresh: take one letter for each $n$ which occurs. This set is in $N[G_{k_n}]$, so it is contained in $N[G_{k_n}]\cap U=N\cap U$, and it does not contain $F$.
So every such $\operatorname{succ}_T(t)$ has a letter which does not cover $F$.

Choose $m$ with $\chi_n(m)=c$ and $m-1$ at least the length of the stem of $T$. Choose $t\in T$ of length $m-1$ and $a\in\operatorname{succ}_T(t)$ not covering $F$. Let $r(k_n)$ be $T$ restricted to the stem $t^\frown a$ and then pruned to letters in $R_F$ above it. It is a condition, and it is generic for
$N[G_{k_n}]$ because $L_{\vec D}$ is ccc. It forces $e_{k_n}(F)=m$, hence $g(F)(n)=c$. In $N[G_{k_n}]$ replace the coordinate $k_n$ of $p'$ by $T$ restricted to $t^\frown a$ and continue, passing to $k_{n+1}$ by the extension theorem for proper iterations. The limit $r$ is below $p$ and forces $g(F)=\dot x$. $\square$

Here a condition fixes, at **infinitely many coordinates at once**, letters chosen for one point $F$. Nothing in a countable-support iteration forbids it.

**Consequence.** Localization fails in $V[G_\delta]$ for this $g$, which is Borel on $U$: no sequence of proper subsets $L_n\subsetneq H(n)+1$ covers $g(F)$ eventually for all $F\in U$. Take $x$ avoiding all $L_n$.

## Theorem

**If in addition $\mathfrak b=\aleph_2$ and $U$ has strong measure zero in the last model, and the covering steps with fresh speeds are cofinal in $\omega_2$, then $\operatorname{cov}(\mathcal M)=\aleph_2$ there.**

*Proof.* A set of $\aleph_1$ functions of the last model is in some $V[G_i]$, $i<\omega_2$. By $\mathfrak b=\aleph_2$ and CH in $V[G_i]$ some $H$ dominates $\omega^\omega\cap V[G_i]$, and $H$ is in a later stage. Take $k_0<k_1<\cdots$ after that stage and $g$, $\delta$ as in Lemma 2.
After finitely many changes every function of $V[G_i]$ is below $H$, so it equals some $g(F)$ at almost all places.

In the last model take $H_1$ dominating the $\aleph_1$ functions $n\mapsto e_{k_n}(F)$, $F\in U$. Let $D(n)$ be at least all lengths $d(\cdot)$ of the first $H_1(n)$ letters of $\ell_{k_n}$. From $\sigma\in2^{D(n)}$ compute $\hat g_n(\sigma)=\chi_n(m)$, where $m$ is the least number such that all letters $\ell_{k_n}(i)$ with
$m\le i<H_1(n)$ cover $\sigma$. Then $\hat g_n(F\restriction D(n))=g(F)(n)$ for almost all $n$.

As $U$ has strong measure zero, there are $\sigma_n\in2^{D(n)}$ such that every $F\in U$ has $F\restriction D(n)=\sigma_n$ for infinitely many $n$. Put $y(n)=\hat g_n(\sigma_n)$. Then $y$ agrees infinitely often with each $g(F)$, hence with every function in $V[G_i]$.
So no $\aleph_1$ functions are such that every function is eventually different from one of them. By Bartoszyński's characterisation of $\operatorname{cov}(\mathcal M)$ this says $\operatorname{cov}(\mathcal M)>\aleph_1$. $\square$

All eight rows need an uncountable strong measure zero set, $\mathfrak b=\aleph_2$ and $\operatorname{cov}(\mathcal M)=\aleph_1$. So the theorem excludes the method for all of them.

## What is and is not kept

* *Localization of the generic at one step* needs only localization of $U$ there, and the ultrafilter can then be chosen as in the long construction. The
  orders $L_{\vec D}$ and `treePoset` both keep the section property and the localization of $U$ at their own step. The failure is at limits (Lemma 2), and it has nothing
  to do with `treePoset`: it occurs in the simplest case, 2 power T, as well.
* *A condition on single steps*, such as "the points of $U$ outside $N$ stay generic over $N[G]$", cannot help. The steps may all satisfy it, and Lemma 2 still applies at their
  limit. The limit theorems in `Forcing/PointKept` keep one point good, or one family tested point by point, and there the generic condition may depend on the point.
  Localization needs one list for all points of $U$.
* *CH at the stages, the $\aleph_2$-chain condition and $2^{\aleph_1}>\aleph_2$* are no obstacle.
* *Coherent patterns avoid the problem.* With guides the stems on a countable set of coordinates are fixed in $W$ up to finitely many changes. So the vector $(e_{k_n}(F))_n$ cannot be
  prescribed at infinitely many coordinates for one $F$. It is given, up to finitely many places, by the pattern and by pure answers, which are Borel in $F$. This is the use of the
  finite disagreement in [the note on supports](supports.md) and in the limit part of [the extension argument](extensions.md).

*What the theorem leaves open.* It needs cofinally many covering steps with fresh speeds. If they are not cofinal, all covering steps from some stage on use speeds at which an
uncountable part of $U$ is already covered narrowly at infinitely many places. The bookkeeping allows raising each speed, so it does not have to be of this kind, but I know no proof along such
lines. Other proper orders which cover $U$ are not excluded either.

## Destroying the trees outside the pattern order

Let $R$ be the order `treePoset`. It adds an uncountable antichain to every Souslin tree at once. The notation is that of [the two systems](towers.md): $W_\kappa$ is the
model after the iteration $P_\kappa$ for 2 power T with discrete coordinates, and $T_i$ is the order of patterns above $i$.

### After all the reals: $R$ collapses the continuum

**Claim.** If there is a Souslin tree, $R$ makes the old continuum an ordinal of size $\aleph_1$. So over $W_\kappa$ it collapses $\aleph_2$.

*Proof.* Fix a normal splitting Souslin tree $S$, and for each $\delta<\omega_1$ an enumeration of level $\delta$. Let $A$ be the generic antichain in $S$. For
each $\delta$ let $f_0,f_1,\dots$ list, in the order fixed, the nodes of level $\delta$ above no member of $A$ of height below $\delta$. Let
$n_0<n_1<\cdots$ be the indices with $f_n\in A$, and let $\delta$ code the real $k\mapsto n_k\bmod2$ when there are infinitely many.

Given a condition $p$ and an old real $z$, first put the whole-tree promise for $S$ into $p$. Take a countable elementary model containing $p$ and $S$, of
height $\delta$. The usual fusion gives $q\le p$ which decides $A$ below $\delta$, has all its marks below $\delta$, and has for each of its countably many promises
infinitely many disjoint tuples on level $\delta$ free of its marks. In particular the list $f_n$ is infinite and known.

Now deal with $f_0,f_1,\dots$ in order, and between these steps deal with the promises. At any time finitely many $f_n$ are done and finitely many nodes of level
$\delta+\omega$ are protected.

* For the next promise, choose a tuple on level $\delta$ which contains no $f_n$ already done. This excludes finitely many tuples of a disjoint family.
  Extend it to level $\delta+\omega$ in the promise and protect its nodes.
* To define $n_k$, take $n$ with $n\equiv z(k)$ modulo 2, larger than all indices done, with $f_n$ below no protected node, and mark $f_n$. For each
  index skipped, mark a proper extension of $f_m$ below level $\delta+\omega$ which is below no protected node. It exists, since the tree splits and
  finitely many nodes are protected.

The union is a condition, with room on level $\delta+\omega$. No later condition can mark a skipped $f_m$, because $f_m$ is comparable with a mark. So this condition
forces that $\delta$ codes $z$. Hence every old real is coded by some $\delta<\omega_1$. $\square$

So "first $P_\kappa$, then the library's iteration" destroys $\mathfrak c=\aleph_2$. The $\aleph_2$-chain condition theorem of the library assumes CH (`Forcing/ProperIteration`), in agreement with this.

### Between the reals, with the plain $R$

Let $D_0$ be a set of discrete coordinates above $i$ of order type $\omega_1$, and let $S$ be the tree of patterns on initial segments of $D_0$. Its levels are countable, incomparable nodes are
incompatible patterns, and $T_i$ is ccc. So $S$ is Souslin in $W_i$, and the plain $R$ of $W_i$ adds an uncountable antichain in $S$. Each pattern on discrete coordinates is a condition of
$P_{i\kappa}$, and incompatible patterns are incompatible conditions. So $P_{i\kappa}$ is no longer ccc, and the plain $R$ cannot be put between the steps of the fixed chain $P_i$. Some condition on the targets, such as "$S\times T_i$ is ccc", is needed.

### Two other combinations

* *Names in $W$ for the conditions of $R$ (a Mitchell-type product $P_\kappa\times H'$).* If a mark may depend on the generic of $P_\kappa$, conditions using
  different coordinates to choose between comparable nodes of one ground tree are incompatible, so there is an antichain of size $\aleph_2$. If the name uses
  only $P_i$, a lower bound must leave room for every $P_i$-generic trace on a model. There are uncountably many of these, and a fusion has countably many tasks.
  Patterns have only countably many traces. That is why conditional promises use $T_i$ and not $P_{i\kappa}$.
* *Targets $S$ for which $S\times P_{i\kappa}$ is ccc.* This would remove the permutations, but the same uncountable set of traces stops the fusion.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
