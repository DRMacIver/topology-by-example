# The short route with one countable-support iteration: it fails

Begun after 03:51 UTC, 23 December 2026; the library headers were looked at at 03:57 (both from `date`). Paper only, nothing compiled. Not yet read by anyone else.

## Answer

**The proposed iteration fails at the first limit of cofinality $\omega$, and in the end it makes $\operatorname{cov}(\mathcal M)=\aleph_2$.** So it gives none of
the eight rows, with or without `treePoset`. No preservation theorem can repair it. The coherent patterns of the long construction are what prevents this.

Setting. $V\models$ CH, $U=\{u_\nu:\nu<\omega_1\}\subseteq2^\omega$ is uncountable, $P$ is a countable-support iteration of length $\omega_2$ of proper orders which preserves $\omega_1$ and $\omega_2$,
with CH at stages below $\omega_2$. Cofinally many steps are orders $L_{\vec D}$ as in `eight-models/guides.md`: trees of letters $a=(n,A)$, where $A\subseteq2^{d(n)}$, $|A|\le n$, with a free ultrafilter at each node which contains, for each
$F\in U$, the set $R_F$ of letters *covering* $F$, that is, $F\restriction d(n)\in A$; also $n\to\infty$. Other steps, such as `treePoset`, are allowed in between.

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
So no $\aleph_1$ functions are such that every function is eventually different from one of them. By Bartoszyński's characterisation of $\operatorname{cov}(\mathcal M)$ [from memory] this says $\operatorname{cov}(\mathcal M)>\aleph_1$. $\square$

All eight rows need an uncountable strong measure zero set, $\mathfrak b=\aleph_2$ and $\operatorname{cov}(\mathcal M)=\aleph_1$. So the theorem excludes the method for all of them.

## The three questions

1. **What is needed, and is it preserved?** Choosing the ultrafilter by the core's lemma uses the section property and localization at that stage, and CH. For localization of the *generic* only localization of $U$ is needed. It is **not** preserved at limits of cofinality $\omega$ (Lemma 2). A one-step condition "the points of $U$ outside $N$ stay generic over $N[G]$" cannot help:
   the steps may all satisfy it, and Lemma 2 still applies at their limit. The limit theorems in `Forcing/PointKept` keep *one* point (or one family tested point by point) good [read: file headers only]. There the generic condition may depend on the point. Localization needs one list for all points of $U$, and Lemma 2 shows that the dependence on the point is essential.
2. **Do $L_{\vec D}$ and `treePoset` satisfy a one-step condition?** For $L_{\vec D}$ the core's successor step gives both properties, given its other inductive statements. `treePoset` adds no reals and no countable sets of old elements, so it keeps both properties at its own step. The failure has nothing to do with `treePoset`, and occurs for 2 power T too.
3. **Isomorphism condition and CH.** These are fine: CH at stages below $\omega_2$, the $\aleph_2$-chain condition, and $2^{\aleph_1}>\aleph_2$ from the ground model, as in `ProperIteration` [read: file headers]. They do not touch the obstruction.

**Why coherent patterns avoid this.** With guides the stems on a countable set of coordinates are fixed in $W$ up to finitely many changes. So the vector $(e_{k_n}(F))_n$ cannot be prescribed at infinitely many coordinates for one $F$. It is given, up to finitely many places, by the pattern and by pure answers, which are Borel in $F$. This is exactly the use of the finite disagreement in `supports.md` and in the limit part of `extensions.md`.

## What remains open, and is not a recommendation

The theorem needs cofinally many covering steps with fresh speeds. If they are not cofinal, all covering steps from some stage on use speeds at which an uncountable part of $U$ is already covered narrowly at infinitely many places. The authors' bookkeeping allows raising each speed, so it does not
have to be of this kind, and I see no proof along such lines. I have not excluded every other proper step which might cover $U$.

**Recommendation: go on with the long construction.** The library's countable-support iteration should not be tried for the core or for the T rows. The H part can still reuse `TreePoset` and `NoNewReals` as described in `eight-check-3.md`, section 8. Its section 3.3 is settled negatively by this note.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
