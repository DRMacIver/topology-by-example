# Referee report: C-dieudonne-realcompact.md

Checked against the repository definitions in `content/properties/` and the recorded theorems and space values cited
below. Indices refer to positions (0-based) in the original summary JSON.

## General remarks

- Theorems A, B and Lemma D are labelled "(new)". They are classical: paracompact Hausdorff ⇒ Dieudonné complete
  (Dieudonné; Engelking 8.5.13), semimetrizable ⇒ semi-stratifiable ⇒ σ-discrete closed refinements (Creede),
  collectionwise normal semi-stratifiable ⇒ paracompact. Under the project rules these must not be presented as new;
  they should be written up plainly as folklore/classical, cited only where a reference is actually checked.
- Lemma C (countably compact DC ⇒ compact) is correct as proved; the repository already records the special case
  `countably-compact-fully-t4-implies-compact`.

## Theorem A (index 0): confirmed

Checked every step against the definitions of `fully-t4` (open point-star refinement) and `dieudonne-complete` (some
compatible complete uniformity, not necessarily separated).

- The sets $D_{\mathcal V}$ form a uniformity base: diagonal, symmetry, intersection via $\mathcal V\wedge\mathcal V'$,
  and $D_{\mathcal W}\circ D_{\mathcal W}\subseteq D_{\mathcal V}$ for a point-star refinement $\mathcal W$ (both
  $x,z\in\operatorname{St}(y,\mathcal W)\subseteq V$). Correct.
- Compatibility: $D_{\mathcal V}[x]=\operatorname{St}(x,\mathcal V)$ is open; conversely $\{U,X\setminus\{x\}\}$
  (or $\{U,X\setminus\overline{\{x\}}\}$, a cover because R₀ gives $\overline{\{x\}}\subseteq U$) has a point-star
  refinement whose star at $x$ lies in the member containing $x$, namely $U$. Correct.
- Completeness: a Cauchy filter converges to any cluster point (correct, uses only that $E[p]$ is a neighbourhood);
  absence of a cluster point is refuted by a point-star refinement of $\{U_x\}$. Correct; completeness needs no
  separation axiom.
- Sierpiński space: fully T₄ (every open cover contains $X$) and not regular, so not uniformizable. Correct.
- Small/non-Hausdorff tests: indiscrete spaces are R₀, fully T₄ and DC (indiscrete uniformity is complete); consistent.

ZFC.

## Corollary A′ (index 1): confirmed

Recorded chain: `paracompact-t2-implies-normal`, `normal-paracompact-implies-fully-t4`, T₂ ⇒ T₁, Theorem A. The
consequences in §1 and §6(a),(b) use recorded `metrizable-implies-paracompact`, `metrizable-implies-t2`,
`strongly-paracompact-implies-paracompact`, `regular-sigma-locally-finite-base-implies-paracompact`; all say what is
claimed. ZFC.

## Theorem B(i) (index 2): confirmed

Checked against `semimetrizable` (symmetric distance; balls are neighbourhoods, not necessarily open) and
`subparacompact` (sequence of open covers $\mathcal V_n$, each point in exactly one member of some $\mathcal V_n$).

- $G_n(U)\subseteq U$: the argument only uses that $B(z,1/n)$ is a neighbourhood of $z$ and symmetry. Correct.
- $\bigcup_n G_n(U)=U$, monotonicity: correct.
- $F_{n,\alpha}$ closed, inside $U_\alpha$, cover $X$: correct.
- Discreteness: the neighbourhood $U_{\alpha(x)}\setminus G_n(W)$ is open, contains $x$ (as $G_n(W)\subseteq W$),
  misses $F_{n,\gamma}$ for $\gamma\ne\alpha(x)$. Correct.
- Conversion to the repository's form: discrete closed families are pairwise disjoint and have closed unions (also
  of subfamilies), so the sets $U(F)\setminus(H_n\setminus F)$ and $U\setminus H_n$ are open, form a cover refining
  $\mathcal U$, and a point of $F\in\mathcal F_n$ lies in exactly one of them. Correct.

The same steps show every open set is $F_\sigma$ (used in the "perfect" remark of §6(d)). ZFC.

## Theorem B(ii) (index 3): confirmed with repair

Steps 1–4 are correct: semimetrizable ⇒ T₁ (recorded `semimetrizable-implies-symmetrizable`,
`symmetrizable-implies-t1`), `collectionwise-normal-implies-normal`, so the space is regular T₂; the expansion
$\{O_F\cap W\}$ is discrete (points outside $\overline W$ use $X\setminus\overline W$, points of
$\overline W\subseteq\bigcup O_F$ use their $O_F$); the sets $O_F\cap W\cap U(F)$ form a σ-discrete open
refinement covering $X$.

Step 5 cites Michael's theorem; it is not recorded in `content/theorems/`. **Repair** (proof of the needed case:
a regular space in which every open cover has a σ-locally finite open refinement is paracompact):

1. *Locally finite refinement by arbitrary sets.* Given $\mathcal V=\bigcup_k\mathcal V_k$ σ-locally finite open
   refining $\mathcal U$, put $O_k=\bigcup\mathcal V_k$ and replace each $V\in\mathcal V_k$ by
   $V\setminus\bigcup_{j<k}O_j$. These cover $X$; at a point $x$ with least $k$ such that $x\in O_k$, the open set
   $O_k$ misses all pieces of level $>k$, and finitely many levels $\le k$ are each locally finite.
2. *Locally finite closed refinement.* By regularity take an open cover whose closures refine $\mathcal U$, apply 1,
   and take closures (closures of a locally finite family are locally finite).
3. *Locally finite open refinement.* Let $\mathcal A$ be a locally finite closed refinement of $\mathcal U$; cover
   $X$ by open sets each meeting finitely many members of $\mathcal A$ and take a locally finite closed refinement
   $\mathcal B$ of that cover. For $A\in\mathcal A$ put $A^*=X\setminus\bigcup\{B\in\mathcal B:B\cap A=\varnothing\}$,
   open since locally finite unions of closed sets are closed, and $A^*\supseteq A$. Then
   $\{A^*\cap U(A)\}$ is an open cover refining $\mathcal U$; a point has a neighbourhood meeting finitely many
   $B$'s, hence contained in their union, and each $B$ meets $A^*$ only if it meets $A$, i.e. for finitely many
   $A$. So it is locally finite.

With this, the space is paracompact and T₂, hence DC by Corollary A′. ZFC.

## ω₁ (index 4): confirmed with a minor repair

- *Monotonically normal* (definition: T₁ plus the operator condition; no requirement $\mu(x,U)\subseteq U$). The
  operator is well defined and open (successors are isolated, $(f,x]=(f,x+1)$). If
  $z\in\mu(x,U)\cap\mu(y,V)$ with $x<y$ then $z\le x<y$, so $\mu(y,V)=(f',y]$ with $f'<z\le x$, giving $x\in V$.
  Correct.
- *Locally metrizable.* "Countable compact T₂ hence metrizable" is true but the justification is missing.
  **Repair:** $[0,\alpha]$ is an open initial segment whose subspace topology is its order topology; it has the
  countable base of intervals with endpoints in $[0,\alpha+1]$, and is regular (recorded: linearly orderable ⇒
  completely normal), so Urysohn's metrization theorem applies (the repository's
  `regular-t0-sigma-locally-finite-base-implies-metrizable` with a countable base suffices).
- *CWN, HCWN*: recorded `monotonically-normal-implies-hereditarily-collectionwise-normal` and
  `hereditarily-collectionwise-normal-implies-collectionwise-normal`.
- *Shrinking* (definition: open $W_U$ covering, $\overline{W_U}\subseteq U$). Checked: Fodor on the regressive $g$;
  $[0,c]$ compact Hausdorff, clopen, so a finite subcover shrinks inside it with closures in $X$ equal to closures
  in $[0,c]$; if some $S_U$ is unbounded then $(c,\alpha]\subseteq U$ for cofinally many $\alpha$, so the clopen
  $(c,\omega_1)\subseteq U$; otherwise the recursively chosen $\alpha_\xi$ are increasing of length $\omega_1$,
  hence cofinal, the $U_{\alpha_\xi}$ are pairwise distinct, and each $U$ receives at most one clopen interval
  $(c,\alpha_\xi]\subseteq U$. Each $W_U$ is a union of at most two sets with closures in $U$. Correct.
- *Countably compact, not compact*: recorded (`omega-one/compact.md`, ω-bounded).
- *Not paracompact*: recorded `paracompact-countably-compact-implies-compact`.
- *Not DC*: Lemma C, whose proof I checked (cluster point of the separated sequence contradicts $E\circ E\subseteq D$;
  complete + totally bounded ⇒ every ultrafilter Cauchy and convergent ⇒ compact, no separation needed).

ZFC (Fodor's lemma is a ZFC theorem).

## Metrizable / completely metrizable non-realcompact ⇔ measurable (indices 5, 6): confirmed with repair; not ZFC

Precise statement checked: ZFC proves "there is a (completely) metrizable non-realcompact space iff some set carries
a countably complete nonprincipal ultrafilter (iff a measurable cardinal exists)". So the witness needs a measurable
cardinal; the combination is consistent relative to ZFC + a measurable cardinal, its negation holds in $L$; neither is
provable in ZFC (assuming Con(ZFC + measurable)). The verdict "independent" is right in that sense; `zfc: false`.

- (⇐) is proved correctly in the file: $r_f$ exists and is unique by countable completeness (bounded preimage in
  $p$, then bisection), $\varphi\in\overline{e(D)}\setminus e(D)$ (via $\chi_{\{d\}}$), so $e$ is not a closed
  embedding and by the recorded `realcompact-evaluation-criterion` $D$ is not realcompact. Discrete spaces are
  completely metrizable.
- (⇒) The z-ultrafilter argument (Stone's σ-discrete refinement, the induced countably complete ultrafilter on
  $\mathcal V_{n,k}$, sets of diameter $\le 2/n$) is internally correct, but it rests on Hewitt's characterisation
  of realcompactness by real z-ultrafilters (cited, Gillman–Jerison), which is not recorded. **Repair:** use the
  recorded `real-ultrafilter-criterion` instead. Let $\mathcal F$ be an ultrafilter on metric $X$ along which every
  real function converges. Fix $n$ and Stone's refinement $\bigcup_k\mathcal V_{n,k}$ of the $1/n$-balls,
  $O_k=\bigcup\mathcal V_{n,k}$. The function $\sum_k2^{-k}\min(1,d(\cdot,X\setminus O_k))$ is positive and
  continuous, so its reciprocal converges and some $h_k=\min(1,d(\cdot,X\setminus O_k))$ has a limit $c>0$; then
  $W=\{h_k>c/2\}\in\mathcal F$. For $\varphi:\mathcal V_{n,k}\to\mathbb R$ the function equal to
  $\varphi(V)\min(1,2h_k/c)$ on $V\in\mathcal V_{n,k}$ and $0$ off $O_k$ is continuous (discreteness) and equals
  $\varphi\circ\iota$ on $W$, so the push-forward of $\mathcal F$ to the discrete set $\mathcal V_{n,k}$ is
  real-convergent, hence countably complete (if decreasing $A_m$ in it had empty intersection, "least $m$ with
  $i\notin A_m$" would diverge), hence principal, at some $V$ of diameter $\le 2/n$. So $\mathcal F$ is Cauchy and
  converges to some $p$ in the completion; $p\in X$, else $1/d(\cdot,p)$ is unbounded along $\mathcal F$. So
  $\mathcal F$ converges and $X$ is realcompact. (This is step 2 of the recorded
  `submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact` with the cardinal bound replaced.)
- The repository already has Lean proofs of exactly these statements, though not as content records:
  `exists_metrizableSpace_not_realcompactSpace_iff` and
  `exists_isCompletelyMetrizableSpace_not_realcompactSpace_iff` in
  `lean/TopologyByExample/Theorems/NonRealcompactMeasurable.lean` (stated with the property `below-measurable`), and
  `realcompactSpace_of_metrizable_of_belowMeasurable`. A content theorem should point at these.
- Data note: measurable cardinals are strongly inaccessible, so $>2^{\mathfrak c}$; correct, and consistent with the
  recorded `cardinality-at-most-2-to-c-implies-below-measurable`.

## Hereditarily realcompact ⇒ strongly KC (index 7): confirmed

Countably compact subspace ⇒ pseudocompact (recorded) and realcompact ⇒ compact (recorded
`realcompact-pseudocompact-implies-compact`, packaged as `hereditarily-realcompact-countably-compact-subspaces`);
$X$ is T₂ (`hereditarily-realcompact-implies-realcompact`, `realcompact-implies-hausdorff`); compact subsets of T₂
spaces are closed. Matches `strongly-kc` ("every countably compact subspace is closed"). ZFC.

## Niemytzki plane (index 8): confirmed

- Hereditarily realcompact: the topology is finer than the Euclidean one (recorded result), so every subspace is
  submetrizable; complete regularity (recorded) is hereditary; $|S|\le\mathfrak c$; the recorded
  submetrizable/$2^{\mathfrak c}$ theorem applies. Realcompact follows.
- Not meta-Lindelöf: checked the cover, the distinctness of the $V_p$ (only $D'_p$ contains $(p,0)$), the
  monotonicity of tangent discs (stated on the space page), the condensation-point computation
  $(x-p)^2<y/n<2y/n-y^2$ for $0<y<1/n$. Correct. Not para-Lindelöf since locally countable ⇒ point-countable.
- Semimetrizable: recorded `developable` and T₂, `developable-t1-implies-semimetrizable`. Subparacompact by
  Theorem B(i); submetacompact by recorded `subparacompact-implies-submetacompact`. Moore: recorded completely
  regular ⇒ regular, T₂, developable, `regular-hausdorff-developable-implies-moore-space`.

ZFC.

## Bing's Example G shrinking (index 9): confirmed

Lemma D checked: subsets of the closed discrete set $N$ are closed; $V_U$ from normality; $R$ closed, consists of
isolated points, every subset of $R$ closed (limit points would lie in the open $\bigcup V_U$ disjoint from $R$);
$W_U$ open, covering, $\overline{W_U}\subseteq U$. Bing's G: points outside $M$ isolated (definition), $M$ closed
discrete (recorded `closed-discrete-continuum`, and the cylinder $C(x_r,\{\{r\}\})$ argument is right), normal
(recorded completely normal), not CWN (recorded not collectionwise Hausdorff plus
`collectionwise-normal-implies-collectionwise-hausdorff`). ZFC. The extra remark on `michael-bing-subspace` is also
right (non-isolated points form a subset of a closed discrete set; recorded perfectly normal and not collectionwise
Hausdorff). `bing-example-h` was not checked by the author and I did not check it.

## Open items (indices 10–13): partial results checked

- Index 10/11: the partial claims hold. An example must be subparacompact (B(i)) and not CWN (B(ii) with
  Corollary A′); in the normal case perfectly normal (open sets are $F_\sigma$ by B(i) steps 2–3). The reductions
  are right: shrinking, completely normal ⇒ normal; WID ⇒ normal (a single partition already gives disjoint open
  sets, so the "constant sequence" remark is fine); normal ⇒ pseudonormal (T₁ not needed). The Mrówka Ψ
  non-pseudonormality argument is correct when spelled out (points $x_n\in a_n'\cap U$ give an infinite set almost
  disjoint from every member). The "Tietze ⇒ countably complete ultrafilter" partial step is too vaguely stated to
  check ("$\mathcal F$ meets every member of a layer $H_n$": $H_n$ is a set) and should not be relied on. The Q-set
  Moore remark rests on literature.
- Index 12: the partial theorem (impossible below every measurable cardinal) is correct with the same repair as
  indices 5/6: normal submetrizable ⇒ T₁ normal ⇒ Tychonoff; step 3 of the recorded submetrizable theorem goes
  through with "metric spaces below every measurable cardinal are realcompact"
  (`realcompactSpace_of_metrizable_of_belowMeasurable`); realcompact ⇒ DC is recorded. ZFC.
- Index 13: nothing claimed in the JSON. The prose remark "a pseudocompact example is impossible (Chaber)" rests on
  a citation only (normal T₁ pseudocompact ⇒ countably compact is elementary; countably compact with
  $G_\delta$-diagonal ⇒ metrizable is Chaber's theorem, not proved here).

## Q × indiscrete pair (index 14): confirmed

Pseudometric $|q-q'|$ gives exactly the product topology (base $U\times\{0,1\}$). Proximal by recorded
`pseudometrizable-implies-proximal`. Not T₀ ⇒ not T₂ ⇒ not realcompact. Components are $\{q\}\times2$ (projection of
a connected set to $\mathbb Q$ is a point), not open, so not locally connected; locally path connected ⇒ locally
connected (open path-connected neighbourhoods are connected), so not locally path connected. Each $\{q\}\times2$
is closed with empty interior, so the space is meagre: not second category, and (nonempty) not Baire. ZFC.

## MAD Ψ ⊕ plane (index 15): confirmed

Development of Ψ checked: the star of $k\in\mathbb N$ in $\mathcal G_n$ may contain many $p_A$ (a natural number can
lie in many members of $\mathcal A$; in the repository's family the code of the empty string lies in all), but for
$n>k$ it is $\{k\}$, so stars still form neighbourhood bases. Ψ is T₂ and zero-dimensional (recorded), hence
regular Hausdorff, so Moore; sums of Moore spaces are Moore. Ψ is not realcompact: recorded pseudocompact and not
countably compact (so not compact), with `realcompact-pseudocompact-implies-compact`; it is closed in the sum, so by
`realcompact-closed-subspaces` the sum is not realcompact, hence not hereditarily realcompact. Not locally orderable:
a closed disc in a putative orderable neighbourhood is connected, hence convex, hence carries its order topology,
and is a compact connected LOTS in which a non-end point disconnects; no point disconnects a disc. Correct. ZFC
(MAD family by Zorn).

## Basically disconnected (indices 16–18): confirmed

$g=1-f$ with $g(x)=1$, $g=0$ off $U$; $C=\{g>1/2\}$ is a cozero set; $\overline C$ is open by definition, closed,
and $x\in\overline C\subseteq\{g\ge1/2\}\subseteq U$. So zero-dimensional in the repository's sense (no separation
needed). With T₀: recorded `zero-dimensional-t0-implies-totally-separated`,
`totally-separated-implies-totally-disconnected`, `totally-disconnected-implies-punctiform`. ZFC.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "Theorem A correct as proved; R0 variant also correct. Classical (not new).", "zfc": true},
 {"index": 1, "verdict": "confirmed", "note": "Recorded chain paracompact+T2 => normal => fully T4, then Theorem A.", "zfc": true},
 {"index": 2, "verdict": "confirmed", "note": "Theorem B(i) correct, including the conversion to the repository's subparacompact form. Classical (Creede).", "zfc": true},
 {"index": 3, "verdict": "repaired", "note": "Steps 1-4 correct; Michael's theorem was only cited; repaired with a direct proof (sigma-locally finite open refinement + regular => paracompact).", "zfc": true},
 {"index": 4, "verdict": "repaired", "note": "All values check (monotone normality operator, Fodor shrinking, Lemma C). Local metrizability needed a justification: countable base of intervals plus Urysohn.", "zfc": true},
 {"index": 5, "verdict": "repaired", "note": "(<=) proved in file. (=>) rested on Hewitt's z-ultrafilter criterion; repaired via the recorded real-ultrafilter criterion. Already in Lean: exists_metrizableSpace_not_realcompactSpace_iff. Witness needs a measurable cardinal.", "zfc": false},
 {"index": 6, "verdict": "repaired", "note": "Same as index 5; Lean: exists_isCompletelyMetrizableSpace_not_realcompactSpace_iff. Witness needs a measurable cardinal.", "zfc": false},
 {"index": 7, "verdict": "confirmed", "note": "Recorded theorems give it directly.", "zfc": true},
 {"index": 8, "verdict": "confirmed", "note": "All asserted values verified; subparacompactness via Theorem B(i).", "zfc": true},
 {"index": 9, "verdict": "confirmed", "note": "Lemma D correct; Bing G hypotheses recorded (normal, not CWN via not collectionwise Hausdorff, M closed discrete).", "zfc": true},
 {"index": 10, "verdict": "confirmed", "note": "Open; partial claims (must be subparacompact, non-CWN, perfectly normal if normal) verified. The Tietze/ultrafilter partial step is too vague to rely on.", "zfc": true},
 {"index": 11, "verdict": "confirmed", "note": "Open; same partial results as index 10.", "zfc": true},
 {"index": 12, "verdict": "repaired", "note": "Open; partial theorem (impossible below every measurable cardinal) correct after replacing the z-ultrafilter citation by the recorded real-ultrafilter argument.", "zfc": true},
 {"index": 13, "verdict": "confirmed", "note": "Open; no partial claim in JSON. The prose 'pseudocompact impossible (Chaber)' rests on citation only.", "zfc": true},
 {"index": 14, "verdict": "confirmed", "note": "All values verified.", "zfc": true},
 {"index": 15, "verdict": "confirmed", "note": "All values verified; development of Psi correct (stars at k are {k} for n>k).", "zfc": true},
 {"index": 16, "verdict": "confirmed", "note": "Direct proof correct.", "zfc": true},
 {"index": 17, "verdict": "confirmed", "note": "Via recorded zero-dim T0 => totally separated => totally disconnected.", "zfc": true},
 {"index": 18, "verdict": "confirmed", "note": "Plus recorded totally disconnected => punctiform.", "zfc": true}
]
```

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
