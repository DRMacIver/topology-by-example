# Referee report: R2-K-locally-metrizable.md

Definitions checked against `content/properties/` (locally-metrizable, locally-pseudometrizable, metrizable,
semimetrizable, symmetrizable, developable, baire, second-category, weakly-locally-compact, locally-compact,
locally-relatively-compact, sigma-locally-compact, hemicompact, k-omega-1-space, countably-metacompact,
collectionwise-hausdorff, collectionwise-normal, weakly-infinite-dimensional, gdelta-space, regular,
locally-connected, locally-one-euclidean, locally-countable, scattered, finitely-many-orbits,
sigma-locally-finite-base, sigma-locally-finite-k-network, countable-k-network, countable-spread).
Recorded results used and confirmed to exist: `semimetrizable-implies-symmetrizable`,
`developable-t1-implies-semimetrizable`, `symmetrizable-implies-t1`, `countably-metacompact-decreasing-closed-sets`
(no separation axiom; $G_n$ need not be decreasing), `countably-paracompact-implies-countably-metacompact`,
`weakly-infinite-dimensional-implies-normal`, `sigma-compact-implies-sigma-relatively-compact`,
`sigma-relatively-compact-implies-markov-menger`, Niemytzki `developable` true and
`sigma-locally-finite-k-network` false, everywhere-doubled-line definition. F4 is ROUND1.md line 92
("Hausdorff symmetrizable Fréchet–Urysohn spaces are semimetrizable"), used as established.

## Preliminaries

- **(L0)** Correct. For $x\ne y$ with $x\in U\subseteq N$, $U$ open and $N$ metrizable, an $N$-open $O=O'\cap N$
  containing $x$ and not $y$ gives the $X$-open set $O'\cap U$. First countability likewise.
- **(L1)** Correct (recorded theorems).
- **(L2)** Correct, with no separation used: $x\in\bigcap_m G_m$ gives $y_m\in F$ with $d(y_m,x)<1/m$, and by
  symmetry $y_m\in B(x,1/m)$, so $y_m\to x$ and $x\in F$. The countable-metacompactness consequence is
  also correct, but it is not needed (recorded: `gdelta-space-implies-countably-metacompact`).

## Index 0: $X_{\mathbb Q}$ — confirmed

*Well defined.* The sets $\{q'\}\cup(I\setminus\{q\})$ satisfy the neighbourhood-base axioms: each point of
$I\setminus\{q\}$ has an interval inside it, and two basic sets at $q'$ contain a third. It is indeed the
subspace $A\cup(\mathbb Q\times\{1\})$ of the everywhere doubled line, because the basic neighbourhoods
there of points of this subspace already lie in it.

- $N_q$ is open, and $q'\mapsto q$ is a homeomorphism $N_q\to\mathbb R$: the basic sets at $q'$ go to the
  intervals $I$. This gives locally 1-Euclidean, locally metrizable and locally compact (compact neighbourhoods
  inside the open set $N_q$ are compact neighbourhoods in $X$), hence weakly locally compact and T1. Not T2 is
  clear.
- $\mathbb Q'$ is closed (its complement is $\mathbb R$) and discrete. Second countable: the stated countable
  family is a base. This gives hereditarily Lindelöf, hereditarily separable, Lindelöf, countable network,
  countable $k$-network (open base members cover a compact $K\subseteq U$, take a finite subcover) and countable
  spread.
- Hemicompact: correct. $K\cap\mathbb Q'$ is a closed discrete subset of the compact set $K$, so it is finite,
  and $p(K)$ is bounded because $p$ is continuous. σ-compact and σ-locally compact follow, and so do Menger and
  Markov Menger (via the recorded chain).
- $k_{\omega,1}$: correct. The terms of a sequence in $A$ converging to $x\notin A$ differ from $x$, so for
  $x=q'$ they lie eventually in $I\setminus\{q\}$, and the rest of the argument holds.
- Baire: $\mathbb R$ is a dense open Baire subspace. Correct.
- Not countably metacompact: correct. $U_n=G_n\cap\mathbb R$ contains punctured intervals about the dense set
  $\{q_k:k\ge n\}$, so it is dense open in $\mathbb R$. The consequences (not countably paracompact, not
  metacompact, not paracompact) follow from recorded implications.
- **Not symmetrizable: checked carefully, correct.** $\mathbb P=\bigcup_k A_k$ because the open set
  $\mathbb R$ must contain a ball about each of its points. Baire in $\mathbb P$ makes some $\overline{A_k}$
  contain $J\cap\mathbb P$, so $A_k$ is dense in $J$. In the ball test for
  $U=X\setminus(F\cup\{q\})$:
  - at $q'$, take radius $\min(1/k,d(q,q'))$, and symmetry gives $d(q',a_j)\ge1/k$;
  - at a real $z$, and at $r'$ with $r\ne q$, the stated open sets miss the Euclidean-closed set $F\cup\{q\}$
    and contain no other primed point.

  So $U$ is open, which contradicts $a_j\to q$ inside every neighbourhood of $q'$.
- Not developable and not semimetrizable follow by (L1). Not WID: WID implies normal, and normal T1 implies T2.
  Not CWH: $\{q,q'\}$. Not locally relatively compact: the closure of any interval about $0$ contains an
  infinite closed discrete set of primed points, and it would be a closed subset of a compact closure. All
  correct.

ZFC.

## Index 1: $\mathbb R_{\mathbb Q}$ — confirmed

*Well defined.* We have $\bigcup(U_i\setminus A_i)=(\bigcup U_i)\setminus B$ with
$B\subseteq\bigcup A_i\subseteq\mathbb Q$, and $(U\setminus A)\cap(V\setminus B)=(U\cap V)\setminus(A\cup B)$.

- The stated sets form a countable base. At an irrational point use $I\setminus\mathbb Q$; at $q\notin A$ use
  $(I\setminus\mathbb Q)\cup\{q\}=I\setminus(\mathbb Q\setminus\{q\})$. T2, hereditarily Lindelöf, hereditarily
  separable, countable network, countable $k$-network and countable spread all follow.
- Locally metrizable: the trace topology on the open set $\mathbb P\cup\{q\}$ is the Euclidean one, as claimed,
  because $U\cap\mathbb P=(U\setminus\{q\})\cap(\mathbb P\cup\{q\})$.
- Not a $G_\delta$ space: an open $G=U\setminus A\supseteq\mathbb Q$ forces $A=\varnothing$. A dense $G_\delta$
  subset of $\mathbb R$ meets $\mathbb P$. So it is not semimetrizable (L2), not symmetrizable (F4: T2 and second
  countable, hence Fréchet–Urysohn), and not developable.
- Not countably metacompact: correct. An irrational in $\bigcap U_n$ avoids every $A_n\subseteq\mathbb Q$.
- Not locally connected: correct. The identity map to $\mathbb R$ is continuous, so connected sets are intervals,
  and inside $(I\setminus\mathbb Q)\cup\{q\}$ the only interval containing $q$ is $\{q\}$. Not locally
  1-Euclidean follows, since an open neighbourhood homeomorphic to an open subset of $\mathbb R$ would give
  connected open neighbourhoods of $q$.
- Baire: $\mathbb P$ is dense, since every nonempty $U\setminus A$ contains irrationals, and it is open and
  completely metrizable. Correct.
- Not regular: any open $V\supseteq\mathbb Q\setminus\{q\}$ contains $U\cap\mathbb P$ with $U$ Euclidean open and
  dense near $q$, so it meets $(I\setminus\mathbb Q)\cup\{q\}$. So it is not WID (WID implies normal, and normal
  T1 implies regular).
- Not CWH: if pairwise disjoint basic sets existed, the intervals $I_q$ would be pairwise disjoint (two
  overlapping open intervals share irrationals), but $I_{q_1}$ contains other rationals. Correct.
- Not weakly locally compact: correct. A compact $K$ is Euclidean compact, hence Euclidean closed, and $K\cap\mathbb Q$
  is closed discrete in $K$, so finite. A compact neighbourhood would contain the Euclidean closure of
  $I\setminus\mathbb Q$.
- Not σ-compact, so not hemicompact: correct. Each $K_n$ is Euclidean closed and contains finitely many rationals,
  so it is nowhere dense, and $\mathbb R=\bigcup K_n\cup\mathbb Q$ would be meagre. The file's phrasing via
  "$\mathbb P$ σ-compact" reaches the same conclusion.

ZFC.

## Index 2: ω₁ — confirmed with repair

**Not symmetrizable: checked carefully, correct.**

- $[0,\alpha]$ is open, so $g$ is defined. Some value $n$ is taken on an uncountable, hence unbounded, set.
- $A\cup\{\alpha^*\}$ is closed for any infinite set $A$ of the $\alpha_k$, since $\alpha^*$ is their only
  accumulation point.
- In the ball test for $\omega_1\setminus A$, the points $z\notin A\cup\{\alpha^*\}$ have balls inside the open
  set $\omega_1\setminus(A\cup\{\alpha^*\})$, and $\alpha^*$ has $B(\alpha^*,r)\cap A=\varnothing$ by symmetry.
  So $\omega_1\setminus A$ is open, which contradicts convergence.
- Step 3 then gives $\alpha^*\in B(\alpha_k,1/n)\subseteq[0,\alpha_k]$, which is absurd.

Not semimetrizable and not developable follow by (L1). Not locally 1-Euclidean: $0$ is isolated.

Locally metrizable is called "recorded", but `content/spaces/omega-one/` has no `locally-metrizable` value. It is
immediate anyway: $[0,\alpha]$ is an open, countable, compact Hausdorff space, hence second countable and regular,
hence metrizable.

**WID: the argument is wrong as written; it is repaired below.** The file claims that "$[0,\beta]$ minus the
other is clopen". This fails. With $B=\{\omega\}$ and $A=\{\omega+1\}$, the set $[0,\omega+1]\setminus\{\omega\}$
is not closed.

*Repair.* As in the file, two disjoint closed subsets of ω₁ cannot both be unbounded, since closed unbounded sets
meet. So one of them, $A$, lies in $[0,\beta]$.

- The space $[0,\beta]$ is compact Hausdorff with a base of clopen intervals $(\gamma,\delta]$.
- Every point of the compact set $A$ has a clopen neighbourhood missing the closed set $B$. Finitely many of them
  cover $A$, and their union $C$ is clopen in $[0,\beta]$.
- $[0,\beta]$ is clopen in ω₁, so $C$ is clopen in ω₁, with $A\subseteq C$ and $C\cap B=\varnothing$.

So $L_n=\varnothing$ is a partition for each pair, and ω₁ is WID.

ZFC.

## Index 3: Theorem B — confirmed

**Checked carefully, correct, with no T1 used.**

- In the step, $C\cap U_i\setminus F_n$ is a nonempty open set, because $F_n$ is closed with empty interior. The
  regularity of $U_i$ (closed neighbourhood bases) gives a nonempty open $V'$ with
  $\operatorname{cl}_{U_i}V'\subseteq C\cap U_i\setminus F_n$.
- If $C\cap U_i=\varnothing$, then $\overline C\cap U_i=\varnothing$, because $U_i$ is open.
- The dichotomy for $V^+$ holds because $\operatorname{cl}_X(S)\cap U=\operatorname{cl}_U(S)$ for $S\subseteq U$,
  and closures shrink as the set shrinks.
- Since the $U_i$ cover $K$, $\overline{V^+}\cap K\subseteq V\setminus F_n$.
- A sequence in the compact set $K$ has a cluster point $y$. We have $y\in\overline{\{w_j:j>n\}}\subseteq\overline{W_{n+1}}$,
  so $y\in W_n\setminus F_n$ for every $n$.

"In particular": an open subset of a pseudometrizable neighbourhood is pseudometrizable, and pseudometric spaces
are regular in this sense. A sanity check with the indiscrete space and with finite spaces gives Baire, as
expected.

ZFC.

## Index 4: hemicompact case — confirmed

A locally pseudometrizable space is first countable: take an open subset of the neighbourhood. The lemma is
correct with no separation used. Since $x_n\to x$, the set $\{x\}\cup\{x_n\}$ is compact, so it lies in some
$K_m$, which contradicts $x_m\notin K_m$. Theorem B then applies.

ZFC.

## Index 5: $k_{\omega,1}$ case — confirmed

The lemma (first countable T1 $k_{\omega,1}$ implies weakly locally compact) is correct. The set $A\cap K_m$
lies in $\{x_n:n<m\}$, and $x_n\ne x$ because $x\in K_N\subseteq K_n$.

The Kolmogorov-quotient transfer is correct, though the file's sentence about $k_{\omega,1}$ is garbled. Here is
the direct check. Put $L_n=q(K_n)$, and let $B\cap L_n=C_n\cap L_n$ with $C_n$ closed. Then
$q^{-1}(B)\cap K_n=q^{-1}(C_n)\cap K_n$, because $K_n\subseteq q^{-1}(L_n)$. So $q^{-1}(B)$ is closed and saturated,
and $B$ is closed. The following also transfer:

- compactness, in both directions, because open sets are saturated;
- Baire-ness, because a nonempty open $U$ meets $\bigcap q^{-1}G_n$ exactly when $q(U)$ meets $\bigcap G_n$;
- weak local compactness and first countability.

$X_0$ is locally metrizable, because the quotient of an open saturated pseudometrizable set is its own
metrizable Kolmogorov quotient. So $X_0$ is T1 by (L0).

ZFC.

## Index 6: $\mathbb Q\times\omega_1$ — confirmed

- Locally metrizable: $\mathbb Q\times[0,\alpha]$ is open and metrizable.
- Meagre in itself: the closed sets $\{q\}\times\omega_1$ have empty interior because $\mathbb Q$ has no isolated
  points. So it is not of second category and not Baire.
- It is Tychonoff, as a product of Tychonoff spaces.
- $\{0\}\times\omega_1$ is a closed copy of ω₁. Semimetrizability is hereditary, so it is not semimetrizable.
- Not symmetrizable by F4. Alternatively, and without F4: symmetrizability passes to closed subspaces. Points of
  the open complement have balls inside it, so a set $U\subseteq Y$ passing the ball test in $Y$ makes
  $U\cup(X\setminus Y)$ pass it in $X$.
- Not developable by (L1).

ZFC.

## Index 7: Ω (ω₁ with limits ω-fold doubled) — confirmed (minor fix)

*Well defined.* The neighbourhood-base axioms hold. Points of $(\alpha,\lambda)$ have order-open intervals inside
it, and two basic sets at $\lambda^{(k)}$ contain a third. Lim is taken to be the nonzero countable limit
ordinals.

- T1: correct.
- Locally countable and locally metrizable: $\{\lambda^{(k)}\}\cup(0,\lambda)$ is open and homeomorphic to
  $(0,\lambda]$ via $\lambda^{(k)}\mapsto\lambda$, a countable ordinal space. $[0,\beta]$ is open in the open set
  $\omega_1$.
- The doubled points form a closed discrete set: correct.
- **Pressing-down argument: checked carefully, correct up to a small fix.**
  - $f_n$ is regressive on Lim.
  - If $\{\lambda:f_n(\lambda)\le\gamma\}$ were bounded (by $h(\gamma)$) for every $\gamma$, iterate. The file's
    recursion $\gamma_{j+1}=h(\gamma_j)+1$ need not be increasing, so $\lambda^*$ might be a successor and fall
    outside Lim.
  - *Fix:* take $h(\gamma)\ge\gamma$ (enlarging a bound is harmless). Then $\gamma_j$ is strictly increasing,
    $\lambda^*\in\mathrm{Lim}$ is countable, $f_n(\lambda^*)\le\gamma_j$ for some $j$, and
    $\lambda^*\le h(\gamma_j)<\gamma_{j+1}\le\lambda^*$, which is absurd.
  - So $(\gamma_n,\lambda)\subseteq G_n$ for unboundedly many $\lambda$, hence $(\gamma_n,\omega_1)\subseteq G_n$
    and $\bigcap G_n\supseteq(\sup\gamma_n,\omega_1)\ne\varnothing$.
  - With the recorded criterion, Ω is not countably metacompact, hence not countably paracompact.

  This is Fodor's lemma in miniature, proved in the file and not cited.
- Not finitely many orbits: correct. $\omega_1$ is open in Ω, so the Cantor–Bendixson derived sets of Ω meet
  $\omega_1$ in those of ω₁, and $\omega^n$ has rank exactly $n$. Ranks are homeomorphism invariant.
  - The doubled points are not isolated, but this does not matter.
- Not T2, not CWH ($\{\lambda,\lambda^{(0)}\}$) and not WID: correct.
- Scattered: correct. If $A$ meets $\omega_1$, its least ordinal is isolated in $A$, since an interval
  $(\gamma,\beta]$ contains no doubled points. Otherwise $A$ lies in the discrete set of doubled points.

ZFC.

## Index 8: $X_{\mathbb Q}\times I_2$ — confirmed

- The open sets are exactly the sets $U\times I_2$.
- Locally pseudometrizable: pull the metric back from the first factor.
- Not locally metrizable: the space is not T0, so not T1, and (L0) applies.
- Not countably metacompact: the open-set lattice is isomorphic to that of $X_{\mathbb Q}$, and countable
  metacompactness is lattice-theoretic.
- Every nonempty closed set is saturated, so it contains two points that are topologically indistinguishable in
  the subspace, and it is not discrete. CWH holds vacuously, with $D=\varnothing$ trivial.

ZFC.

## Indices 9–13 (open) — partial statements checked

- **9.** "CWH + T1 ⇒ T2" is correct: $\{x,y\}$ is closed discrete. "Failure cannot sit inside one closed
  discrete set" is correct: with disjoint $U_d$, a point of $\bigcap G_n$ lies in $U_{d_n}$ with $d_n\in F_n$,
  all $d_n$ equal, and that point would lie in $\bigcap F_n$.
- **10, 11.** The reduction to a normal T1 space is correct. "For normal spaces countable metacompactness =
  countable paracompactness" is recorded (`normal-countably-metacompact-implies-countably-paracompact`).
- **12.** The lemma (first countable + symmetrizable + unique sequential limits ⇒ semimetrizable) is correct,
  with two small gaps that are easy to fill:
  - a repeated term $a$ of the bad subsequence would converge to $x$, forcing $a=x$ by T1, which contradicts
    $d(x,a)\ge r$;
  - an injective sequence in $A$ need not be a subsequence in order, but it still converges to $x$, since every
    neighbourhood of $x$ contains all but finitely many points of $A$.

  The reductions are correct: locally pseudometrizable + T1 ⇒ locally metrizable, and σ-locally finite base ⇒
  first countable (each point lies in finitely many members of each layer).
- **13.** "Hereditarily realcompact ⇒ Tychonoff" and the F4 equivalence are fine. The aside "must not be perfect,
  or must fail subparacompactness" is unproved (it is implicitly a literature fact about semi-stratifiable
  spaces). It does not affect the open verdict.

## Index 14 and 15: Theorem D — confirmed

**Checked line by line, correct, with no T1 used.**

- Step 3: each $G\in\mathcal G_n$ meets at most one $H_{n,\alpha}$.
- Steps 4–6: discreteness, $\overline{H_{n,\alpha}}\subseteq U_\alpha$, and covering.
- CWN implies normal: two disjoint closed sets form a discrete family.
- Step 7: $F$ is closed, as the union of a locally finite family of closed sets, and the shrinking $W$ exists.
- Step 8: the family $E_\alpha\cap W$ is discrete, and it covers $X$ because $H_{n,\alpha}\subseteq E_\alpha\cap W$.
- Step 10: the base argument holds.

A discrete family is locally finite, and a base is a $k$-network. So both impossibilities hold. A sanity check
with an indiscrete space passes.

ZFC.

## Index 16: Niemytzki ⊕ $D(2^{\mathfrak c})$ — confirmed

- Developable: take the levelwise union of a development of the Niemytzki plane with the singletons of $D$
  (recorded `developable` for Niemytzki).
- Cardinality $2^{\mathfrak c}\ne\mathfrak c$, by Cantor.
- No σ-locally finite $k$-network: the traces of such a network on the clopen Niemytzki summand would form one
  there (open sets of the summand are open in $X$), and the recorded Niemytzki value is false.

ZFC.

## Indices 17–19 (open)

No partial theorems appear in the JSON statements. The §10 remarks about ω₁ and its relatives failing
para- and meta-Lindelöf are sketches only, and they do not affect the verdicts.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "All values checked; non-symmetrizability Baire argument on P correct.", "zfc": true},
 {"index": 1, "verdict": "confirmed", "note": "Topology well defined; Q closed not G_delta; not symmetrizable via F4 (ROUND1); all other values checked.", "zfc": true},
 {"index": 2, "verdict": "repaired", "note": "Non-symmetrizability correct. WID proof wrong ([0,beta] minus B need not be closed); repaired by a finite clopen cover of A inside the compact zero-dimensional [0,beta]. 'Locally metrizable (recorded)' is not recorded, but immediate.", "zfc": true},
 {"index": 3, "verdict": "confirmed", "note": "Theorem B proof checked step by step; no T1 used.", "zfc": true},
 {"index": 4, "verdict": "confirmed", "note": "First countable hemicompact => weakly locally compact; correct.", "zfc": true},
 {"index": 5, "verdict": "confirmed", "note": "Lemma correct; the k_omega1 transfer to the Kolmogorov quotient is garbled in the file but true (direct check in report).", "zfc": true},
 {"index": 6, "verdict": "confirmed", "note": "Meagre in itself; closed copy of omega_1; F4 or closed-hereditary symmetrizability.", "zfc": true},
 {"index": 7, "verdict": "confirmed", "note": "Well defined; pressing-down argument correct after taking h(gamma)>=gamma so the sup is a limit ordinal; CB-rank orbit argument correct.", "zfc": true},
 {"index": 8, "verdict": "confirmed", "note": "Open-lattice isomorphism with X_Q; no nonempty closed discrete sets.", "zfc": true},
 {"index": 9, "verdict": "confirmed", "note": "Open; partial claims (CWH+T1 => T2; failure not on one closed discrete set) correct.", "zfc": true},
 {"index": 10, "verdict": "confirmed", "note": "Open; reduction to normal Dowker-type space correct (recorded normal+countably metacompact => countably paracompact).", "zfc": true},
 {"index": 11, "verdict": "confirmed", "note": "Open; nothing to check.", "zfc": true},
 {"index": 12, "verdict": "confirmed", "note": "Open; lemma (first countable symmetrizable with unique sequential limits => semimetrizable) correct after two small gaps filled.", "zfc": true},
 {"index": 13, "verdict": "confirmed", "note": "Open; reductions fine; the 'not perfect or not subparacompact' aside is an unproved literature remark.", "zfc": true},
 {"index": 14, "verdict": "confirmed", "note": "Theorem D (Bing) checked line by line; no T1 needed.", "zfc": true},
 {"index": 15, "verdict": "confirmed", "note": "Base is a sigma-discrete k-network by Theorem D.", "zfc": true},
 {"index": 16, "verdict": "confirmed", "note": "Recorded Niemytzki values; clopen summand restriction.", "zfc": true},
 {"index": 17, "verdict": "confirmed", "note": "Open; nothing to check.", "zfc": true},
 {"index": 18, "verdict": "confirmed", "note": "Open; nothing to check.", "zfc": true},
 {"index": 19, "verdict": "confirmed", "note": "Open; nothing to check.", "zfc": true}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
