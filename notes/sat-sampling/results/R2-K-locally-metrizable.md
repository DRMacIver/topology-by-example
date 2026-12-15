# Round 2, cluster K: locally metrizable spaces

Everything here is informal and in ZFC unless stated. "Nbhd" means neighbourhood.

## 0. Summary

Basic facts used throughout:

* **(L0)** A locally metrizable space is T1 and first countable. Every point has an *open* metrizable nbhd (the
  interior of a metrizable nbhd). Proof of T1: for $x \ne y$, let $U \ni x$ be open with a metrizable nbhd
  $N \supseteq U$. If $y \notin U$ we are done. Otherwise some open subset of $N$ contains $x$ and not $y$, and
  intersecting it with $U$ gives an open set of $X$ containing $x$ and not $y$.
* **(L1)** Semimetrizable implies symmetrizable (recorded), and developable T1 implies semimetrizable (recorded).
  So for T1 spaces, "not symmetrizable" implies "not semimetrizable", which implies "not developable".
* **(L2)** A semimetrizable space is perfect: every closed set is $G_\delta$. Given a semimetric $d$ and a closed $F$,
  put $G_m=\bigcup_{y\in F}\operatorname{int}B(y,1/m)$. This is open and contains $F$. If $x\in\bigcap_m G_m$, pick
  $y_m\in F$ with $d(x,y_m)<1/m$. Then $y_m\in B(x,1/m)$, and these balls form a nbhd base at $x$, so $y_m\to x$
  and $x\in F$. A perfect space is countably metacompact. Given decreasing closed $F_n$ with empty intersection,
  write $F_i=\bigcap_k O_{i,k}$ with the open $O_{i,k}$ decreasing in $k$, and put $G_n=\bigcap_{i\le n}O_{i,n}$.
  Then $G_n\supseteq F_n$, and $\bigcap_n G_n\subseteq\bigcap_i F_i=\varnothing$.
* **(F4, Round 1)** A Hausdorff, Fréchet–Urysohn, symmetrizable space is semimetrizable. (The proof works under
  T1 + unique sequential limits + first countable as well; see §6.)

The underlying facts and the spaces of this cluster:

1. **The line with doubled rationals** $X_{\mathbb Q}$ (a subspace of the recorded `everywhere-doubled-line`). It is
   second countable, σ-compact, hemicompact, a $k_{\omega,1}$-space and locally metrizable. It is not symmetrizable
   (by a Baire category argument) and not countably metacompact. It settles lines 1 (every third except
   not-locally-1-Euclidean) and 4.
2. **The rational K-topology** $\mathbb R_{\mathbb Q}$: the Euclidean opens minus arbitrary sets of rationals. It is a
   Hausdorff, second-countable, locally metrizable space, and it is not perfect, so not semimetrizable and not
   symmetrizable. It is also not countably metacompact and not locally connected, hence not locally 1-Euclidean.
   This is the Hausdorff witness for lines 1, 4 and 5.
3. **ω₁** (recorded) is not symmetrizable, by a short direct proof. It is WID and not locally 1-Euclidean. This
   settles the remaining thirds of lines 1 and 5.
4. **Theorem B.** Every weakly locally compact space in which every point has an open regular nbhd is Baire.
   With the facts "first countable + hemicompact ⇒ weakly locally compact" and "first countable T1
   $k_{\omega,1}$ ⇒ weakly locally compact", this kills line 2 except its not-semimetrizable item, which
   $\mathbb Q\times\omega_1$ witnesses. $\mathbb Q\times\omega_1$ also settles line 8.
5. **ω₁ with ω-fold doubled limits** (locally countable) and **$X_{\mathbb Q}\times I_2$** (collectionwise
   Hausdorff vacuously) settle line 3 except two items. Its WID item asks for a locally metrizable Dowker space
   (WID implies normal). The CWH item with "locally metrizable" forces Hausdorff. Both are open here.
6. **Theorem D.** A developable collectionwise normal space has a σ-discrete base (Bing's argument). This kills
   both items of line 10 that involve CWN. Niemytzki ⊕ $D(2^{\mathfrak c})$ witnesses the item about cardinality
   not $\mathfrak c$.
7. Open: line 6 (a symmetrizable, first-countable, non-semimetrizable space; it must fail unique sequential
   limits), the hereditarily realcompact items of lines 5 and 7, line 9, and line 11.

---

## 1. The line with doubled rationals $X_{\mathbb Q}$

**Definition.** $X_{\mathbb Q}=\mathbb R\cup\mathbb Q'$, where $\mathbb Q'=\{q':q\in\mathbb Q\}$ is a disjoint copy of
the rationals. $\mathbb R$ is an open subspace carrying its usual topology. A nbhd base at $q'$ is given by the sets
$\{q'\}\cup(I\setminus\{q\})$, with $I$ an open interval containing $q$. Equivalently, it is the subspace
$A\cup(\mathbb Q\times\{1\})$ of the recorded everywhere doubled line, because the basic nbhds of an upper point
there lie in this subspace.

**Basic properties.**

* Each set $N_q=\{q'\}\cup(\mathbb R\setminus\{q\})$ is open and homeomorphic to $\mathbb R$ (send $q'\mapsto q$).
  So $X_{\mathbb Q}$ is locally 1-Euclidean, hence locally metrizable, locally compact, weakly locally compact and
  T1 (L0). It is not T2: $q$ and $q'$ have no disjoint nbhds.
* $\mathbb Q'$ is closed and discrete. A point of $\mathbb R$ has the nbhd $\mathbb R$, which misses $\mathbb Q'$, and $N_q$
  meets $\mathbb Q'$ only in $q'$.
* **Second countable.** A base is given by the rational open intervals together with the sets
  $\{q'\}\cup(I\setminus\{q\})$ for rational intervals $I\ni q$. So $X_{\mathbb Q}$ is hereditarily Lindelöf,
  hereditarily separable, and has a countable network and a countable $k$-network (a base is a $k$-network:
  cover a compact $K\subseteq U$ by basic sets inside $U$ and take a finite subcover). It has countable spread
  and is Lindelöf.
* The projection $p:X_{\mathbb Q}\to\mathbb R$ ($q'\mapsto q$) is continuous: $p^{-1}(V)=V\cup\{q':q\in V\}$ is open.
* **Hemicompact, σ-compact, $k_{\omega,1}$.** Enumerate $\mathbb Q=\{q_0,q_1,\dots\}$ and put
  $K_n=[-n,n]\cup\{q_0',\dots,q_n'\}$. Each $K_n$ is compact, since $[-n,n]$ is compact in the open subspace
  $\mathbb R$. If $K$ is compact, then $K\cap\mathbb Q'$ is a closed discrete subset of a compact set, so it is finite,
  and $p(K)$ is bounded. Hence $K\subseteq K_m$ for some $m$, and the space is hemicompact.

  For $k_{\omega,1}$, let $A$ meet each $K_n$ in a relatively closed set and suppose $x\in\overline A\setminus A$.
  The space is first countable, so some sequence $a_j\in A$ converges to $x$. If $x\in\mathbb R$, the $a_j$ are
  eventually in $\mathbb R$ and bounded. If $x=q'$, the $a_j$ are eventually in $\mathbb R\setminus\{q\}$ and
  converge to $q$ there, so again they are bounded. In either case, for large $m$, all $a_j$ (eventually) and $x$
  lie in $K_m$, and $a_j\to x$ in $K_m$. So $x\in A\cap K_m$, which is a contradiction.

  σ-compactness gives σ-relative compactness, hence Menger and Markov Menger (recorded:
  `sigma-relatively-compact-implies-markov-menger`).
* **Baire.** $\mathbb R$ is a dense open Baire subspace.

**Not countably metacompact.** This is the recorded proof for the everywhere doubled line, which uses only the doubled
rationals. Put $F_n=\{q_k':k\ge n\}$. These sets are closed, decreasing and have empty intersection. If open
$G_n\supseteq F_n$ existed with $\bigcap G_n=\varnothing$, then each $U_n=G_n\cap\mathbb R$ would be open in
$\mathbb R$ and would contain a punctured interval about every $q_k$, $k\ge n$. So each $U_n$ is dense, and by
Baire some $x\in\bigcap U_n\subseteq\bigcap G_n$, a contradiction. (By the decreasing closed-set criterion,
recorded as `countably-metacompact-decreasing-closed-sets`.) Hence it is also not countably paracompact, not
metacompact and not paracompact.

**Not symmetrizable.** Suppose $d$ is a symmetric whose balls test openness. Write $\mathbb P=\mathbb R\setminus\mathbb Q$.

1. $\mathbb R$ is open, so every $y\in\mathbb R$ has $k$ with $B(y,1/k)\subseteq\mathbb R$, that is,
   $d(y,q')\ge1/k$ for all $q'$. Let $A_k$ be the set of $y\in\mathbb P$ for which this holds with $k$. Then
   $\mathbb P=\bigcup_k A_k$.
2. $\mathbb P$ is completely metrizable, so some $A_k$ is dense in $J\cap\mathbb P$ for an open interval $J$. Fix a
   rational $q\in J$ and irrationals $a_j\in A_k$ with $a_j\to q$ and $a_j\ne q$. Let
   $F=\{a_j:j\in\mathbb N\}$, so that $F\cup\{q\}$ is closed in $\mathbb R$.
3. Let $U=X_{\mathbb Q}\setminus(F\cup\{q\})$. Every point of $U$ has a $d$-ball inside $U$:
   * The point $q'$ has $B(q',1/k)\cap F=\varnothing$ by the choice of $A_k$ and symmetry. Shrinking the radius
     keeps $q$ out of the ball, since $d(q',q)>0$.
   * A point $z\in\mathbb R\setminus(F\cup\{q\})$ has an open interval around it missing $F\cup\{q\}$. That interval
     is open in $X_{\mathbb Q}$, so it contains a ball about $z$.
   * A point $r'$ with $r\ne q$ (and $r\notin F$, as $F\subseteq\mathbb P$) has the open nbhd
     $\{r'\}\cup(I\setminus\{r\})$ with $I\ni r$ an interval missing the closed set $F\cup\{q\}$. That nbhd
     contains a ball about $r'$.
4. So $U$ passes the ball test, and it must be open. But every nbhd of $q'\in U$ contains a punctured interval
   about $q$, hence some $a_j$. This is a contradiction.

So $X_{\mathbb Q}$ is not symmetrizable. By (L1) it is not semimetrizable and not developable. This is the recorded
argument for `everywhere-doubled-line`, made to work with countably many upper points by applying Baire to
$\mathbb P$.

**Other easy values.** $X_{\mathbb Q}$ is not WID: WID implies normal (recorded), and normal + T1 implies T2. It is
not collectionwise Hausdorff, since $\{q,q'\}$ is closed and discrete but cannot be separated. It is not locally
relatively compact: the closure of a nbhd of $0$ contains infinitely many points of $\mathbb Q'$.
**Settles.**

* Line 1, every third except not-locally-1-Euclidean: locally-metrizable + not-semimetrizable + lindelof /
  hereditarily-lindelof / hereditarily-separable / countable-network / countable-k-network / countable-spread /
  hemicompact / k-omega-1-space / menger / markov-menger.
* Line 4: not-developable + locally-metrizable + countable-network / countable-k-network / hereditarily-separable.

## 2. The rational K-topology $\mathbb R_{\mathbb Q}$ (Hausdorff witness)

**Definition.** $\mathbb R$ with open sets $U\setminus A$, where $U$ is Euclidean open and $A\subseteq\mathbb Q$. This is
the recorded `k-topology` with $K$ replaced by $\mathbb Q$, and the proof that these sets form a topology is
verbatim the same. Every subset of $\mathbb Q$ is closed.

**Properties.**

* **Hausdorff**, since the topology is finer than the Euclidean one.
* **Second countable.** A base is the sets $I\setminus\mathbb Q$ and $(I\setminus\mathbb Q)\cup\{q\}$, for rational
  intervals $I$ and $q\in I\cap\mathbb Q$. So it is hereditarily Lindelöf, hereditarily separable, with countable
  network, countable $k$-network and countable spread.
* **Locally metrizable.** $\mathbb P$ is open and carries the Euclidean subspace topology. For $q\in\mathbb Q$, the set
  $\mathbb P\cup\{q\}$ is open. Its trace topology consists of the sets $U\cap(\mathbb P\cup\{q\})$, possibly minus
  $q$. Since $\{q\}$ is Euclidean-closed there, this is the Euclidean subspace topology, which is metrizable.
* **Not perfect.** $\mathbb Q$ is closed. Any open $G\supseteq\mathbb Q$ is $U\setminus A$ with $U\supseteq\mathbb Q$ Euclidean
  open, so it is dense open. A countable intersection of such sets contains the dense $G_\delta$ set
  $\bigcap U_m\cap\mathbb P\neq\varnothing$. So $\mathbb Q$ is not $G_\delta$, and the space is not a $G_\delta$-space.
  By (L2) it is **not semimetrizable**. It is Hausdorff and first countable, so by F4 it is **not symmetrizable**,
  and by (L1) **not developable**.
* **Not countably metacompact.** Take $F_n=\{q_k:k\ge n\}$, which is closed. If $G_n=U_n\setminus A_n\supseteq F_n$,
  each $U_n$ is Euclidean dense open. Baire gives an irrational in $\bigcap U_n$, and it lies in $\bigcap G_n$.
* **Not locally connected, hence not locally 1-Euclidean.** A set connected in $\mathbb R_{\mathbb Q}$ is Euclidean
  connected, so it is an interval. A connected nbhd of $q$ inside $(I\setminus\mathbb Q)\cup\{q\}$ would be an
  interval containing $q$ and no other rational, that is $\{q\}$, which is not a nbhd. Open subsets of $\mathbb R$
  are locally connected, so no nbhd of $q$ is homeomorphic to one.
* **Baire**, since $\mathbb P$ is a dense open completely metrizable subspace.
* Not regular: $q$ and the closed set $\mathbb Q\setminus\{q\}$ cannot be separated, because both have nbhds
  containing Euclidean-dense open pieces near $q$. Hence it is not WID (WID implies normal) and not realcompact.
* Not collectionwise Hausdorff: $\mathbb Q$ is closed discrete, and pairwise disjoint basic nbhds would need disjoint
  intervals around all the rationals.
* Not weakly locally compact: compact sets are Euclidean compact and meet $\mathbb Q$ in a closed discrete, hence
  finite, set. A compact nbhd of an irrational would contain $I\setminus\mathbb Q$, hence its Euclidean closure $I$.
* Not hemicompact and not σ-compact. Otherwise $\mathbb P$ would be covered by countably many sets
  $K_n\setminus F_n$ with $K_n$ Euclidean compact and $F_n$ finite, so $\mathbb P$ would be Euclidean σ-compact,
  which contradicts Baire.

**Settles** (as a Hausdorff witness):

* Line 1: locally-metrizable + not-semimetrizable + lindelof, hereditarily-lindelof, hereditarily-separable,
  countable-network, countable-k-network, countable-spread, not-locally-one-euclidean.
* Line 4: all three items.
* Line 5: locally-metrizable + not-symmetrizable + not-locally-one-euclidean.

## 3. ω₁ is not symmetrizable

Suppose $d$ is a symmetric testing openness on $\omega_1$.

1. Each $[0,\alpha]$ is open, so there is $g(\alpha)\in\mathbb N$ with $B(\alpha,1/g(\alpha))\subseteq[0,\alpha]$. Some
   value $n$ is taken uncountably often, hence on an unbounded set. Choose $\alpha_0<\alpha_1<\cdots$ there and let
   $\alpha^*=\sup\alpha_k$.
2. Claim: $d(\alpha_k,\alpha^*)\to0$. If not, some subsequence has $d\ge r>0$. Let $A$ be its set of terms. Then
   $A\cup\{\alpha^*\}$ is closed in $\omega_1$. Points outside $A\cup\{\alpha^*\}$ have an open nbhd missing $A$,
   hence a ball missing $A$, and $B(\alpha^*,r)\cap A=\varnothing$. So $\omega_1\setminus A$ passes the ball test and
   is open, which contradicts $\alpha_k\to\alpha^*$.
3. So for large $k$, $d(\alpha_k,\alpha^*)<1/n$, that is $\alpha^*\in B(\alpha_k,1/n)\subseteq[0,\alpha_k]$. But
   $\alpha^*>\alpha_k$, a contradiction.

So ω₁ is not symmetrizable, and by (L1) not semimetrizable and not developable. The same argument works in any
space containing a closed copy of ω₁. It is locally metrizable (recorded), not locally 1-Euclidean ($0$ is
isolated, and no nonempty open subset of $\mathbb R$ has isolated points), and WID. Two disjoint closed subsets of
ω₁ cannot both be unbounded, so one of them is bounded, by $\beta$ say. Then $[0,\beta]$ minus the other is
clopen and separates them, so the partitions $L_n=\varnothing$ work.

**Settles.** Line 1 with not-locally-one-euclidean (also covered by $\mathbb R_{\mathbb Q}$), and line 5 with
weakly-infinite-dimensional and with not-locally-one-euclidean.

## 4. Line 2 and line 8: Baire category

**Theorem B.** Let $X$ be weakly locally compact, and suppose every point has an open nbhd that is a regular space
(every point of the subspace has a base of relatively closed nbhds; no T1 is assumed). Then $X$ is Baire. In
particular, every weakly locally compact locally pseudometrizable space is Baire.

*Proof.*

1. Let $W\neq\varnothing$ be open, and suppose $W\subseteq\bigcup_n F_n$ with each $F_n$ closed and nowhere dense.
   Take $x\in W$ with a compact nbhd $K$, and replace $W$ by $W\cap\operatorname{int}K$. Cover $K$ by finitely many
   open regular subspaces $U_1,\dots,U_m$.
2. **Step.** Given a nonempty open $V\subseteq\operatorname{int}K$ and $n$, process $i=1,\dots,m$ in turn.
   * If the current set meets $U_i$, replace it by a nonempty open $V'\subseteq U_i$ whose closure in $U_i$ lies in
     (current set)$\cap U_i\setminus F_n$. This exists because $U_i$ is regular and the open set
     (current)$\cap U_i\setminus F_n$ is nonempty, $F_n$ having empty interior.
   * Otherwise leave the set unchanged; its closure then misses the open set $U_i$.

   Call the result $V^+$. Closures only shrink under later replacements. So for every $i$, either
   $\overline{V^+}\cap U_i=\varnothing$, or $\overline{V^+}\cap U_i=\operatorname{cl}_{U_i}(V^+)\subseteq V\setminus F_n$.
   The latter uses $V^+\subseteq U_i$ and the fact that $U_i$ is open, so $\overline{V^+}\cap U_i=\operatorname{cl}_{U_i}V^+$.
   As the $U_i$ cover $K$, we get $\overline{V^+}\cap K\subseteq V\setminus F_n$.
3. Put $W_0=W$ and $W_{n+1}=W_n^+$ (taken with $n$), and pick $w_n\in W_n$. These lie in the compact set $K$, so the
   sequence has a cluster point $y\in K$. For each $n$, $y\in\overline{W_{n+1}}\cap K\subseteq W_n\setminus F_n$.
   Hence $y\in W\setminus\bigcup F_n$, a contradiction. $\blacksquare$

For the "in particular": pseudometric spaces are regular in this sense, and an open subspace of a
pseudometrizable nbhd is pseudometrizable.

**Corollary B′.** The following are impossible:

* not-baire + locally-pseudometrizable (a fortiori locally-metrizable) + weakly-locally-compact. Also with
  locally-relatively-compact or sigma-locally-compact as the third, since both imply weakly locally compact.
* not-baire + locally-pseudometrizable + hemicompact. **Lemma:** first countable + hemicompact implies weakly
  locally compact.
  1. Let $(K_n)$ witness hemicompactness, and let $B_n$ be a decreasing base at $x$.
  2. If $x$ has no compact nbhd, pick $x_n\in B_n\setminus K_n$. Then $\{x\}\cup\{x_n\}$ is compact, because
     $x_n\to x$, so it lies in some $K_m$. That contradicts $x_m\notin K_m$. (This is a special case of Round 1's
     "hemicompact W-space".)
* not-baire + locally-pseudometrizable + k-omega-1-space. **Lemma:** first countable T1 $k_{\omega,1}$ implies weakly
  locally compact.
  1. Suppose $x\in K_N$ has no compact nbhd. Pick $x_n\in B_n\setminus K_n$ for $n\ge N$, so that $x_n\ne x$.
  2. $A=\{x_n\}$ meets each $K_m$ in a finite set, which is closed by T1. So $A$ is closed, but $x_n\to x\notin A$.

  For the locally pseudometrizable case, pass to the Kolmogorov quotient $q:X\to X_0$. It induces an isomorphism of
  open-set lattices, and $q$ and $q^{-1}$ preserve compactness, because open sets are saturated. So Baire-ness,
  weak local compactness, hemicompactness and $k_{\omega,1}$ all transfer. For $k_{\omega,1}$: a set meeting each
  $q^{-1}(L_n)$ in a relatively closed set is a union of saturated sets, hence saturated. The quotient of a locally
  pseudometrizable space is locally metrizable, hence T1.

**Witness for the last item of line 2, and for line 8: $\mathbb Q\times\omega_1$.**

* It is locally metrizable: $\mathbb Q\times[0,\alpha]$ is an open metrizable nbhd.
* It is meagre in itself: it is $\bigcup_q\{q\}\times\omega_1$, each piece closed with empty interior. So it is not of
  second category and not Baire.
* It is Tychonoff.
* It contains the closed copy $\{0\}\times\omega_1$ of ω₁. Semimetrizability is hereditary (restrict the semimetric;
  traces of balls form nbhd bases), so by §3 it is **not semimetrizable**. Being Hausdorff and first countable,
  it is **not symmetrizable** by F4, and not developable.

This settles:

* Line 2: not-baire + locally-metrizable / locally-pseudometrizable + not-semimetrizable.
* Line 8: locally-pseudometrizable + not-second-category + not-semimetrizable.

## 5. Line 3: not countably metacompact

**(a) Locally countable: $\Omega$ = ω₁ with every limit ordinal ω-fold doubled.**

*Definition.* Let $\mathrm{Lim}$ be the countable limit ordinals. Put $\Omega=\omega_1\cup\{\lambda^{(k)}:\lambda\in\mathrm{Lim},k\in\omega\}$,
with $\omega_1$ an open subspace carrying the order topology. A nbhd base at $\lambda^{(k)}$ is given by the sets
$\{\lambda^{(k)}\}\cup(\alpha,\lambda)$, for $\alpha<\lambda$.

*Basic properties.*

* It is T1.
* It is locally countable and locally metrizable: $\{\lambda^{(k)}\}\cup(0,\lambda)$ is open and homeomorphic to the
  countable ordinal space $(0,\lambda]$, and $[0,\beta]$ is open in $\omega_1$.
* The doubled points form a closed discrete set.

*Not countably metacompact.*

1. Let $F_n=\{\lambda^{(k)}:\lambda\in\mathrm{Lim},k\ge n\}$. These are closed, decreasing, and have empty
   intersection. Suppose open $G_n\supseteq F_n$ were given.
2. For each $\lambda$ there is $f_n(\lambda)<\lambda$ with $(f_n(\lambda),\lambda)\subseteq G_n$, witnessed by $\lambda^{(n)}$.
3. Some $\gamma_n$ has $f_n(\lambda)\le\gamma_n$ for unboundedly many $\lambda$. Otherwise let $h(\gamma)$ bound
   $\{\lambda:f_n(\lambda)\le\gamma\}$, and iterate $\gamma_{j+1}=h(\gamma_j)+1$ to a limit $\lambda^*$. Then
   $f_n(\lambda^*)\le\gamma_j$ for some $j$, so $\lambda^*\le h(\gamma_j)<\lambda^*$, which is absurd.
4. Hence $G_n\supseteq(\gamma_n,\omega_1)$, and $\bigcap G_n\supseteq(\sup\gamma_n,\omega_1)\neq\varnothing$.

*Not finitely many orbits.* Cantor–Bendixson rank is a homeomorphism invariant, and the point $\omega^n$ has rank
$n$ for every $n$, so there are infinitely many orbits.

*Other values.* It is not T2, not CWH, not WID ($\lambda$ and $\lambda^{(0)}$ cannot be separated). It is first
countable and scattered.

**Settles.** not-countably-metacompact + locally-metrizable (and locally-pseudometrizable) + locally-countable, and
+ not-finitely-many-orbits.

**(b) Collectionwise Hausdorff with "locally pseudometrizable": $X_{\mathbb Q}\times I_2$.** Here $I_2$ is the
two-point indiscrete space; $\mathbb R_{\mathbb Q}\times I_2$ works equally.

* Its open sets are the sets $U\times I_2$, so it is locally pseudometrizable and, like $X_{\mathbb Q}$, not countably
  metacompact.
* Every closed set is saturated. A nonempty closed set therefore contains some pair $(x,0),(x,1)$, which are
  inseparable in the subspace, so it is not discrete. Hence there are no nonempty closed discrete sets, and the
  space is collectionwise Hausdorff vacuously.

**(c) Collectionwise Hausdorff with "locally metrizable": open.**

* A CWH T1 space is Hausdorff, because $\{x,y\}$ is closed and discrete. So a witness is a Hausdorff locally
  metrizable CWH space that is not countably metacompact.
* If the decreasing closed $F_n$ witnessing failure lay in one closed discrete set $D$, then disjoint separating
  nbhds $U_d$ would give $G_n=\bigcup_{d\in F_n}U_d$ with empty intersection. So a witness must fail countable
  metacompactness on non-discrete closed sets.
* $\mathbb R_{\mathbb Q}$, and Hausdorff variants I tried (lines attached to $\mathbb P\times\mathbb R$, tangent
  "disc" attachments), all fail CWH on a countable closed discrete set.

Not settled.

**(d) WID: open (and the same as line 9).**

* WID implies normal (recorded), so a witness is a normal T1 (by L0) locally metrizable space that is not countably
  metacompact. For normal spaces that is the same as not countably paracompact, so the witness is a locally
  metrizable Dowker space that is also WID. For example, a strongly zero-dimensional one is WID, with all
  $L_n=\varnothing$.
* Recorded candidates need extra axioms: Good's Dowker manifold (under $\clubsuit^*$, WID value unknown), and the
  CH-type first-countable locally compact Dowker spaces in the literature.
* I do not know a ZFC example or a ZFC proof of impossibility. I recall that the existence of a first-countable
  Dowker space in ZFC was posed as a question (Rudin's survey), but I have not checked its current status.

Not settled.

## 6. Line 6: symmetrizable, not semimetrizable — open, with a reduction

**Reductions.**

* A locally pseudometrizable T1 space is locally metrizable, and symmetrizable spaces are T1 (recorded).
* Second countable and σ-locally-finite-base spaces are first countable.
* So each item asks for a **first-countable** symmetrizable non-semimetrizable space.

**Lemma.** A first-countable symmetrizable space with unique sequential limits is semimetrizable.

1. Suppose $x_k\to x$ but $d(x,x_k)\ge r$ along a subsequence of distinct terms $\neq x$, and let $A$ be its set
   of terms. Then $A\cup\{x\}$ is closed.
   * A point $z\in\overline A\setminus(A\cup\{x\})$ is, by first countability, the limit of a sequence in $A$.
   * That sequence is either eventually constant, so $z\in\overline{\{a\}}=\{a\}$ by T1, or it is a subsequence of
     $(x_k)$, so $z=x$ by unique limits.
2. Then $X\setminus A$ passes the ball test, as in F4, and is open, which contradicts $x_k\to x$.
3. Hence $x_k\to x$ implies $d(x,x_k)\to0$, and first countability makes every ball a nbhd.

So a witness must have a sequence converging to two points, as $X_{\mathbb Q}$ does. But $X_{\mathbb Q}$, the
everywhere doubled line and $\mathbb R_{\mathbb Q}$ are all non-symmetrizable.

**Attempt.** I tried adding "ghost" limit points that catch the sequences used in §1. Doubling the rationals twice
does not help, because the Baire argument applies to both copies at once. I did not find a construction.

Open.

## 7. Lines 5 and 7 with hereditarily realcompact — open

* Hereditarily realcompact implies realcompact, which implies Tychonoff. So locally pseudometrizable gives locally
  metrizable here, and lines 5 and 7 ask for the same thing.
* By F4, not symmetrizable is then equivalent to not semimetrizable.
* So a witness is a Tychonoff, locally metrizable, hereditarily realcompact space that is not semi-stratifiable.
  For instance, it must not be perfect, or must fail subparacompactness.
* The standard locally metrizable non-semimetrizable spaces fail:
  * ω₁, the long line and $\mathbb Q\times\omega_1$ contain closed copies of ω₁, which is not realcompact.
  * $\mathbb R_{\mathbb Q}$ and $X_{\mathbb Q}$ are not regular.
* The standard realcompact locally metrizable spaces are semimetrizable:
  * Niemytzki, Ψ-spaces, and ladder-system spaces with a suitably chosen ladder system are Moore spaces.

Not settled.

## 8. Line 9 — open

* With locally-metrizable or locally-pseudometrizable as the third, this is §5(d): via the Kolmogorov quotient,
  which preserves WID, countable paracompactness and the open-set lattice, it is a locally metrizable WID Dowker
  space.
* With embeds-in-w-group as the third, the witness is a normal (WID) subspace of a W-group that is not countably
  paracompact. I have no idea for either direction.

Not settled.

## 9. Line 10: developable + collectionwise normal

**Theorem D.** Every developable collectionwise normal space has a σ-discrete base, hence a σ-locally finite base
and a σ-locally finite $k$-network. No separation axiom beyond CWN is assumed; CWN as defined implies normality,
since two disjoint closed sets form a discrete family.

*Proof.* Let $(\mathcal G_n)$ be a development.

1. **Claim:** every open cover $\mathcal U=\{U_\alpha:\alpha<\kappa\}$ (well-ordered) has a σ-discrete open refinement.
2. Put $H_{n,\alpha}=\{x:\operatorname{St}(x,\mathcal G_n)\subseteq U_\alpha\}\setminus\bigcup_{\beta<\alpha}U_\beta$.
3. Each $G\in\mathcal G_n$ meets at most one $H_{n,\alpha}$. If $x\in G\cap H_{n,\alpha}$ and $y\in G\cap H_{n,\gamma}$ with
   $\alpha<\gamma$, then $y\in G\subseteq\operatorname{St}(x,\mathcal G_n)\subseteq U_\alpha$, but $y\notin U_\alpha$.
4. Since $\mathcal G_n$ covers $X$, the family $\{\overline{H_{n,\alpha}}\}_\alpha$ is discrete.
5. $\overline{H_{n,\alpha}}\subseteq U_\alpha$: a point $z$ of the closure lies in some $G\in\mathcal G_n$, which meets
   $H_{n,\alpha}$ at some $x$, so $z\in G\subseteq\operatorname{St}(x,\mathcal G_n)\subseteq U_\alpha$.
6. The $H_{n,\alpha}$ cover $X$: take $\alpha$ least with $x\in U_\alpha$, and $n$ with $\operatorname{St}(x,\mathcal G_n)\subseteq U_\alpha$.
7. **Discrete expansion.** By CWN, choose pairwise disjoint open $E_\alpha\supseteq\overline{H_{n,\alpha}}$, and
   replace $E_\alpha$ by $E_\alpha\cap U_\alpha$. The set $F=\bigcup_\alpha\overline{H_{n,\alpha}}$ is closed, being
   the union of a discrete family of closed sets. By normality choose open $W\supseteq F$ with
   $\overline W\subseteq\bigcup E_\alpha$.
8. Then $D_{n,\alpha}=E_\alpha\cap W$ is a discrete family. Points outside $\overline W$ have the nbhd
   $X\setminus\overline W$, which meets none of them. Points of $\overline W$ lie in some $E_\beta$, which meets only
   $D_{n,\beta}$.
9. So $\{D_{n,\alpha}\}_{n,\alpha}$ is a σ-discrete open refinement of $\mathcal U$, which proves the claim.
10. **Base.** Apply the claim to each $\mathcal G_k$ to get $\mathcal R_k$, and let $\mathcal B=\bigcup_k\mathcal R_k$.
    Given $x\in O$ open, choose $k$ with $\operatorname{St}(x,\mathcal G_k)\subseteq O$ and $V\in\mathcal R_k$ with $x\in V$.
    Then $V\subseteq G$ for some $G\in\mathcal G_k$, and $G\ni x$, so $V\subseteq\operatorname{St}(x,\mathcal G_k)\subseteq O$.
11. A base is a $k$-network. $\blacksquare$

This is Bing's argument, stopped before metrizability.

**Kills.** developable + collectionwise-normal + not-sigma-locally-finite-k-network (so the
hereditarily-collectionwise-normal item), and developable + collectionwise-normal + not-sigma-locally-finite-base
(so its hereditary version).

**Witness for developable + not-sigma-locally-finite-k-network + not-cardinality-c:
$\text{Niemytzki}\oplus D(2^{\mathfrak c})$.**

* It is developable: take the union of the developments, with singletons on $D$.
* Its cardinality is $2^{\mathfrak c}\ne\mathfrak c$.
* A σ-locally-finite $k$-network restricts to the clopen copy of the Niemytzki plane, and the Niemytzki plane has
  none (recorded).

## 10. Line 11 — open

* Proximal implies completely regular and W-space (recorded).
* The recorded non-paracompact proximal spaces are ω₁, the long line and the long ray. They are neither
  para-Lindelöf nor meta-Lindelöf. This is pressing down on an open refinement of the cover by initial segments:
  some point lies in uncountably many members.
* Countably compact proximal candidates, such as Σ-products, contain closed copies of ω₁, so they are not
  meta-Lindelöf.
* A witness would need to be a para-Lindelöf (respectively meta-Lindelöf) proximal space that is not countably
  compact-like. I found neither a witness nor a theorem.
* The meta-Lindelöf + not-metacompact + embeds-in-w-group item is likewise not settled.

---

```json
[
 {"literals": {"locally-metrizable": true, "semimetrizable": false, "symmetrizable": false, "developable": false, "t1": true, "t2": false, "second-countable": true, "lindelof": true, "hereditarily-lindelof": true, "hereditarily-separable": true, "countable-network": true, "countable-k-network": true, "countable-spread": true, "hemicompact": true, "sigma-compact": true, "k-omega-1-space": true, "menger": true, "markov-menger": true, "locally-one-euclidean": true, "locally-compact": true, "weakly-locally-compact": true, "sigma-locally-compact": true, "locally-relatively-compact": false, "baire": true, "countably-metacompact": false, "countably-paracompact": false, "metacompact": false, "paracompact": false, "collectionwise-hausdorff": false, "weakly-infinite-dimensional": false}, "verdict": "space", "statement": "The line with doubled rationals X_Q = R + Q' (subspace of the everywhere doubled line): second countable, hemicompact, k_omega1, not symmetrizable (Baire argument), not countably metacompact.", "confidence": "high"},
 {"literals": {"locally-metrizable": true, "t2": true, "regular": false, "second-countable": true, "lindelof": true, "hereditarily-lindelof": true, "hereditarily-separable": true, "countable-network": true, "countable-k-network": true, "countable-spread": true, "gdelta-space": false, "semimetrizable": false, "symmetrizable": false, "developable": false, "countably-metacompact": false, "locally-connected": false, "locally-one-euclidean": false, "baire": true, "collectionwise-hausdorff": false, "weakly-infinite-dimensional": false, "weakly-locally-compact": false, "hemicompact": false, "sigma-compact": false}, "verdict": "space", "statement": "The rational K-topology R_Q (Euclidean opens minus sets of rationals): Hausdorff, second countable, locally metrizable, Q closed not G_delta.", "confidence": "high"},
 {"literals": {"locally-metrizable": true, "symmetrizable": false, "semimetrizable": false, "developable": false, "weakly-infinite-dimensional": true, "locally-one-euclidean": false}, "verdict": "space", "statement": "omega-one: not symmetrizable (pigeonhole on balls inside [0,alpha] plus convergence to the supremum), WID via clopen separation.", "confidence": "high"},
 {"literals": {"baire": false, "locally-pseudometrizable": true, "weakly-locally-compact": true}, "verdict": "impossible", "statement": "Every weakly locally compact space in which each point has an open regular neighbourhood (e.g. locally pseudometrizable) is Baire.", "confidence": "high"},
 {"literals": {"baire": false, "locally-pseudometrizable": true, "hemicompact": true}, "verdict": "impossible", "statement": "First countable hemicompact spaces are weakly locally compact, so Theorem B applies.", "confidence": "high"},
 {"literals": {"baire": false, "locally-pseudometrizable": true, "k-omega-1-space": true}, "verdict": "impossible", "statement": "First countable T1 k_omega1-spaces are weakly locally compact (pass to the Kolmogorov quotient for pseudometrizable), so Theorem B applies.", "confidence": "high"},
 {"literals": {"locally-metrizable": true, "locally-pseudometrizable": true, "t2": true, "completely-regular": true, "baire": false, "second-category": false, "semimetrizable": false, "symmetrizable": false, "developable": false}, "verdict": "space", "statement": "Q x omega-one: locally metrizable, meagre in itself, contains a closed copy of omega-one.", "confidence": "high"},
 {"literals": {"locally-metrizable": true, "locally-pseudometrizable": true, "locally-countable": true, "t1": true, "t2": false, "countably-metacompact": false, "countably-paracompact": false, "finitely-many-orbits": false, "collectionwise-hausdorff": false, "weakly-infinite-dimensional": false, "scattered": true}, "verdict": "space", "statement": "omega-one with every countable limit ordinal omega-fold doubled (doubled points have punctured interval neighbourhoods); not countably metacompact by a pressing-down argument.", "confidence": "high"},
 {"literals": {"locally-pseudometrizable": true, "locally-metrizable": false, "countably-metacompact": false, "collectionwise-hausdorff": true}, "verdict": "space", "statement": "X_Q x two-point indiscrete space: no nonempty closed discrete sets, so CWH vacuously.", "confidence": "high"},
 {"literals": {"locally-metrizable": true, "collectionwise-hausdorff": true, "countably-metacompact": false}, "verdict": "open", "statement": "CWH + T1 forces Hausdorff; no Hausdorff locally metrizable CWH non-countably-metacompact space found; failure cannot sit on a single closed discrete set.", "confidence": "low"},
 {"literals": {"locally-metrizable": true, "weakly-infinite-dimensional": true, "countably-paracompact": false}, "verdict": "open", "statement": "WID implies normal, so this asks for a WID locally metrizable Dowker space (equivalently with countably-metacompact, or locally-pseudometrizable via the Kolmogorov quotient); only consistent candidates known to me.", "confidence": "low"},
 {"literals": {"embeds-in-w-group": true, "weakly-infinite-dimensional": true, "countably-paracompact": false}, "verdict": "open", "statement": "A normal Dowker subspace of a W-group; not settled.", "confidence": "low"},
 {"literals": {"symmetrizable": true, "semimetrizable": false, "first-countable": true}, "verdict": "open", "statement": "First countable symmetrizable spaces with unique sequential limits are semimetrizable; a witness for line 6 must have a sequence with two limits; none found.", "confidence": "low"},
 {"literals": {"hereditarily-realcompact": true, "locally-metrizable": true, "symmetrizable": false}, "verdict": "open", "statement": "Asks for a Tychonoff locally metrizable hereditarily realcompact non-semimetrizable space (lines 5 and 7 coincide); not settled.", "confidence": "low"},
 {"literals": {"developable": true, "collectionwise-normal": true, "sigma-locally-finite-base": false}, "verdict": "impossible", "statement": "Every developable collectionwise normal space has a sigma-discrete base (Bing's argument, no T1 needed).", "confidence": "high"},
 {"literals": {"developable": true, "collectionwise-normal": true, "sigma-locally-finite-k-network": false}, "verdict": "impossible", "statement": "Every developable collectionwise normal space has a sigma-discrete base, which is a sigma-locally finite k-network.", "confidence": "high"},
 {"literals": {"developable": true, "sigma-locally-finite-k-network": false, "cardinality-c": false}, "verdict": "space", "statement": "Niemytzki plane + discrete space of size 2^c (disjoint sum).", "confidence": "high"},
 {"literals": {"para-lindelof": true, "proximal": true, "paracompact": false}, "verdict": "open", "statement": "No para-Lindelof non-paracompact proximal space found; recorded proximal non-paracompact spaces contain omega-one-like obstructions.", "confidence": "low"},
 {"literals": {"meta-lindelof": true, "metacompact": false, "proximal": true}, "verdict": "open", "statement": "Not settled.", "confidence": "low"},
 {"literals": {"meta-lindelof": true, "metacompact": false, "embeds-in-w-group": true}, "verdict": "open", "statement": "Not settled.", "confidence": "low"}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
