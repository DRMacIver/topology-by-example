# Redesigning the forcing stack around `Forcing/Boolean/`

25 December 2026

After accumulating **266,634 lines** across `CaptureWideModels/` (197,675),
`CaptureTheta/` (56,875), `CaptureBorelStep/` (8,106), and
`CaptureSmallTransfer/` (3,978) without finishing `2 Q S` or `6 Q S`, we
are deleting that stack and rebuilding the forcing foundation natively on
`Forcing/Boolean/` (17,939 lines total for all 11 promoted Boolean
subpackages plus root modules).

## Why the deleted stack failed

No error was found in the informal proofs of `extensions.md` or
`transfer.md`. Five structural failures in the Lean formalization caused a
roughly 20× blowup and hid five ZFC-false or mismatched interfaces:

1. **Duplicate forcing world.** Instead of building on `Forcing/Boolean/`
   (`P.completion`, `P.Values`, `CompleteEmbedding.internalHom`,
   `internalRetract` with its Galois adjunction, `quotientHom_universal`,
   `quotientStage`, `TwoStep.split`, `OrderNames.stage`,
   `ForcingPoset.exists_readRelation`, and `StageCapture.capture`), the
   deleted stack and `Forcing/Tools/RoNorm*` built a parallel world of
   `normPoset`, `roPoset`, `roProjGraph`, `unroName`, `normConjEmbed`,
   `ReadTableTower`, `TowerRO`, `PairIter`, and `RemapStageData`, burning
   tens of thousands of lines translating between them.
2. **Missing elementary-submodel layer in `Forcing/Boolean/`.** With no
   first-class `ElemModel` / `Pane` / `IsElemGeneric` / `K[G]` layer over
   `Forcing/Boolean/`, every construction (`CaptureHull`/`CaptureFinal` at
   17,502 lines and `CaptureWideModels` at 197,675 lines) hand-rolled its own
   `H(θ)` reflection and manual De Bruijn `D0F` / `ZFFormula` encodings.
3. **Mixing forcing semantics with raw `PairIter` book syntax.** Core
   forcing arguments threaded raw `books`, `kinds`, `TagPartition`, and
   `remapCondAt` representations everywhere, turning short Boolean-algebra
   steps into 2,500–4,000 line files (even the no-op filler step took 2,495
   lines).
4. **No single Borel-reading layer.** Reading ccc names for reals, Borel
   codes, and countable subsets of old sets with a countable rank bound was
   re-proved repeatedly across `CaptureTheta/` and `CaptureWideModels/`
   instead of once on top of `ForcingPoset.exists_readRelation`.
5. **Backwards internal-recursion design (`WideRecursion`).** Requiring an
   internal recursion to pick an arbitrary `y` matching a loose `Definable3`
   predicate `R_*` and then reverse-engineering external forcing data in
   `realize_*` caused workers to punt 60–90 line hypothesis bundles
   (`hreal_param`, `hassemble`) upward while keeping `--wfail` green.

## Five concrete bugs caught before deletion

1. **`IndExtState.step_tree` had two ZFC contradictions.** `horder_eq` forced
   `W₁` ultrafilters into `W₀`, and `hval` forced `W₁`-marked regions into
   `W₀`, contradicting `extraZeroLift s c 1` adding a new real. Cause:
   `RemapEmbed.remapEntryAt` left `.tree` unsliced (`id`) instead of
   `P.remapEntry n`.
2. **`CaptureSmallTransfer/Splitting.lean` was unsatisfiable.**
   `SplitsInfinite` and `SignBalanced` quantified over all metatheoretic
   sequences rather than sequences inside a good cut model, so
   `∀ Z, ¬ SignBalanced Z`.
3. **`IndExtState.limit_cf_omega_done` assumed a false `FixedCounts`
   premise** (`FixedCounts s.middle.carrier W₀`), contradicting adding reals.
4. **`ModelParams` typed `S.kinds`, `S.books`, and `params` in `gm.M₀`**
   (ground model) instead of `gm.middleSubmodel`, false for `δ > 0`.
5. **`IndExtState.localizes` was only stored at arity `n = 0`**, whereas
   Case 2 Borel-cone `hloc_cone` needs `∀ n`.

Additionally, 11,779 lines of `IndExtBorel*` (`IndExtBorelBad`,
`IndExtBorelBad2`, `IndExtBorelCompat`, and `IndExtBorelConeCode*`) were
bypassed once `IndExtBorelStep.elemExtAt_of_towerRO_hasPosExt` proved
`ElemExtAt` directly from `TowerRO + HasPosExt`.

## Mathematical ideas to rewrite cleanly (not copy verbatim)

- **Direct `ElemExtAt` from `TowerRO + HasPosExt`**, without the bypassed
  `exists_single_cone_code_in_N0` / `bad_nonpos_of_compat_borel'` detour.
- **Unified `TagPartition` slicing** across all coordinate kinds (`.fan`,
  `.tree`, `.borel`), paired with the **ultrafilter-limit coherent guide
  extension** (`D_n(α) ⊆ D_{n+1}(α)` using `E_γ ⊇ D_n(γ)` and a cofinal
  ultrafilter `𝒲` on `Ω`, with `Measurable ∅ {∅}` vacuous) so `U_{n+1}`
  supplies `Panel` over `π = apply U_n Ω` without freezing `U`.
- **Relative `SignBalancedFor` / `OrdSignBalancedChainData`**, restricting
  the sign inequality to sequences inside the cut model.
- **`localizesIn_of_base_localizes`**, pulling localization in `W₀[K]` back
  from `LocalizesIn` in `M[G_l]` via finite-section injections in `W₀`.
- **Deterministic Borel code algebra** (`codeLabel`, `codeBase`,
  `IsDetCode`, `HasEval`, `evalCodeOn`, Boolean ops, substitution, upward
  absoluteness), avoiding the `shiftCode` codomain and `emptyCode` bugs.
- **Canonical functional recursion** (picking the unique least valid
  `OrderNames` stage under a ground well-ordering of `H(θ)`), avoiding
  loose `R_*` + `realize_*` splits.

## New 4-layer architecture (on `Forcing/Boolean/`)

1. **`Forcing/Boolean/Elementary/`** + `FormulaMeta` automation:
   general `HThetaSize`/`HThetaSpace`, `ElemModel` (countable) and `Pane`
   (`ℵ₁`-sized), `ElemBridge`, `IsElemGeneric`, `K[G] ≺ H(θ)^{V[G]}`,
   `TwoStep.split` / `quotientStage` coupling, `completion` / `internalHom`
   / `internalRetract` absoluteness, and Skolem closure.
2. **`Forcing/Boolean/Reading/`**:
   unified deterministic Borel codes, general ccc name reading via
   `ForcingPoset.exists_readRelation`, slim `DirectSystem` endpoints on
   `CompleteEmbedding`, and wide catalog/calendar bookkeeping.
3. **`Forcing/Boolean/GuidedIter/`**:
   coherent-guide iterations expressed natively over `BooleanStage` /
   `OrderNames` and `CompleteEmbedding` towers, keeping forcing semantics
   separate from concrete step encodings.
4. **Top-down `2 Q S` and `6 Q S` models**:
   start from a compiling `Model.lean` skeleton whose only `sorry`s are the
   exact mathematical steps of `extensions.md` (then `transfer.md`).

## Hard guardrails

- **No wrapper-punting:** every commit must strictly reduce open `sorry`s
  or replace old code with strictly smaller code; no forwarding unproved
  hypothesis bundles upward.
- **Module size circuit breaker:** target ≤ 300 lines/file (hard review at
  350–400 lines). If proofs bloat, stop and fix the missing library lemma
  or `FormulaMeta` tactic first.
- **Mandatory rewrite benchmark:** Stage 2 must replace `Forcing/Tools/`
  (10,933 lines) and aggressively rewrite `CaptureHull/` + `CaptureFinal/`
  (17,502 lines) onto `Forcing/Boolean/Elementary/` + `Reading/` with a
  large LOC reduction (≥ 2×–3× smaller) before starting Stage 3.
- **Audit signatures directly:** never accept a worker deliverable based
  only on `--wfail`, line count, or `#print axioms`.

## Stage 3B addendum (25 December 2026)

Audit of `CaptureProjection/Transport.lean` caught two genuine ZFC
mathematical obstructions in the Stage 3A shortcut (`CaptureBranch` +
`CaptureProjection` without $\Theta_{i,n}$ / $C_k$):

1. **Tree-step `TraceCCC` obstruction:** `CaptureBranch.Tall.fixed` gives
   `FixedCounts V V[G_S]`, so `TraceCCC V[G_S] X` requires `order L × Q_m`
   to be ccc (where $Q_m = \mathrm{Borel}_V(X^m)/\mathrm{Small}_V(X^m)$).
   `CaptureBranch.Tall` only checks `HasCCC V (order L)`. In ZFC an
   arbitrary Souslin tree need not stay Souslin after forcing with $Q_m$.
2. **Limit `cf(δ) = ω₁` `TraceCCC` obstruction:** When `wide = true`,
   $T_0$ is not ccc, so `CaptureWide.coverage` cannot simultaneously bound
   thinness witnesses $D_\alpha$ for all $\alpha \ge \beta$ and close the
   countable cut family $X \subseteq \delta$.

The `extensions.md` design ($\Theta_{i,n}$ extra-vertex tower + Quotient
Lemma + $C_k$ choice rule) resolves both obstructions without assuming
$Q_m$ preserves arbitrary Souslin trees. We formalize it directly on
`Forcing/Boolean/GuidedIter/` and `Forcing/Boolean/Theta/` in 6 small
milestones (reusing `Elementary/`, `Reading/`, `Quotient/`, `Retraction`,
`CaptureVertices/`, `CapturePatterns/`, `CaptureWide/`, `CaptureBranch/`,
and `CaptureSmall/`):

- **3.1:** `StageZero.lean` (vertex-tuple generics, projection embeddings,
  extension property, slalom bridge) and `GoodModels.lean` (good countable
  models with generic `T₀` trace via `distinguished hD`).
- **3.2:** `Theta` poset family $\Theta_{i,n}$ and complete embeddings
  (forgetting/permuting extra vertices).
- **3.3:** Quotient Lemma ($C_k \simeq \Theta_{i,k}/P_i$, Borel fiber
  positivity, $C_n * C_k^{\mathrm{new}} \simeq C_{n+k}$).
- **3.4:** Successor steps (`L`, `S`, `C_k` choice rule, discrete).
- **3.5:** Limit steps (`cf = ω`, `cf ≥ ω₁`, induced genericity, extension
  property, sections, localization) and `2 Q S` (100/101).
- **3.6:** Sign-polynomial transfer (`transfer.md` reusing `CaptureSmall/`)
  and `6 Q S` (101/101).

The three uncommitted Stage 3A shortcut files
(`CaptureProjection/{FixedTail,SoundComplete,Limit}.lean`) have been
removed.

## Milestone 3.2 design notes (26 December 2026)

Status: 3.0, 3.1 and 3.2a are committed (`GuidedIter/{StageZeroEmbed,
StageZero,MasterMarked,ThreadGeneric,GoodModels,Order,Amalgamate,LimitCCC}`).
Milestone 3.2 was split into 3.2a (order, amalgamation, limit chain
condition) and 3.2b (pure decision, narrow lists, limit completeness).
Claims below are marked **(Lean)** when compiled and **(informal)** when
only checked on paper.

### Why the iteration is paired with a ground poset `P₀`

$\Theta_{i,n}$ starts from the nontrivial ccc poset $P_0 = J^n$
(`c.forest.power n`). It cannot be placed at coordinate `0` of
`CaptureIteration.Plan.Iter`: `Law.meet` needs uniform meets at equal
guides, and incompatible trees of $J^n$ have none. So conditions of
`Iter₀ P₀ C f i` are pairs `(p₀, p) ∈ P₀.P × C.pool i`, with `p₀` also
serving as the prefix in every `Test`. Everything geometric in
`CaptureIteration` (`Valid`, `select`, `enlarge`, `splice`,
`guide_union_mem`, `agree_splice`) and in `CaptureWide` (`cut_family`,
`coherent_total`, `eventually_below`, `fixed_middle`, `down_ccc`)
is reused unchanged. **(Lean)**

### The local laws `Law₀`

`refl`, `trans`, `mono` and `meet` are as in `CaptureIteration.Law`. The
new axiom is `mix`: for a guide letter `n`, an internal antichain
`A ⊆ pool₀ P₀ C j` and an internal tag function `g : A → ω₁`, there is a
single tag `ζ` with `(n, ζ)` equivalent to `(n, g u)` under every `u ∈ A`.
It holds for all three iterands (the $L$ ultrafilter fan, the Souslin tree
$S$, and $C_k \restriction B$ with an ultrafilter guide) by mixing
$Q_j$-names over a countable antichain, defaulting to the weakest entry off
`A`. **(informal; to be checked for each iterand in 3.4)** It provides both
successor witness attachment and countable-cofinality `mix_tail` without
changing guides at earlier coordinates. A planned separate `weak` axiom
(`(n, ∅)` weakest at guide `n`) was not needed for 3.2a and was dropped;
revisit it only if 3.2b needs it.

Pitfall: define `Extends₀` with quantifiers bounded through the members
of the pair (`∃ s ∈ x, ∃ p₀ ∈ s, …`), not through `ZFSet.sUnion x`;
`zfdef` cannot produce `DefTerm` for `sUnion`. **(Lean)**

### Pure decision (3.2b), verified informally

1. **Pure truth map** $\rho^E_{i,j} : \mathrm{RO}(Q_j \times T_{E\setminus j}) \to \mathrm{RO}(Q_i \times T_E)$:
   the join of `principal (u, t)` over `(p, s) ∈ openCode b` with
   `Q_i.Le u (cut i p)`, `restrict (guide p) (j \ i) ⊆ t` and `s ⊆ t`.
   Finite meets follow from `meet_over`, hence
   $\rho(b) \sqcap \rho(b^c) = \bot$. `PureDecides` means
   $\rho(b) \sqcup \rho(b^c) = \top$ for all `b`, which makes $\rho$ a
   Boolean homomorphism.
2. **Trailing factor, from $E = j \setminus i$ to general $E$.** $T_{E \setminus j}$
   is **not** countably closed: countable unions can accumulate infinitely
   many clashes with an anchor, so do not take $\bigcup s_p$. Instead work
   in `W[H]` for `H` generic for $T_{E\setminus j}$. By `Safe₀.stays` and
   `Prepared₀.fixed`, $Q_j$ is ccc there and countable sets are old. So
   $b_H$ is coded by an old `b'`. Apply the narrow case to `b'`. The single
   statement `p ∈ b_H` is forced by one `s* ∈ H`, which gives
   `(p, s*) ∈ openCode b` by regular openness.
3. **Composition.** Direct witnesses always give
   $\rho_{i,j}(b) \le \rho_{i,k}(\rho_{k,j}(b))$, so `PureDecides(i, j)` yields
   $\rho_{i,j} = \rho_{i,k}\circ\rho_{k,j}$.
4. **Successor.** Do not strengthen $p_k$, which can change guides on
   $[i,k)$. Decide at coordinate `k` with guide `α = apply t k` to get
   $b_\alpha \in \mathrm{RO}(Q_k)$, apply `PureDecides(i, k)` to it, then
   use `Law₀.mix` at `k` to attach one entry `(α, ζ*)`.
5. **Countable cofinality.** Rank descent
   $R^{\gamma+1}_n = H_n \sqcup \rho_n(R^\gamma_{n+1})$ along a cofinal sequence
   $i_n$. At each `n` work in $W[H\restriction[i_n,\delta)]$, using
   `Safe₀.stays` only after the disjoint tail. Collect old countable
   antichains and segment witnesses, mix them with `mix_tail`, rule out
   failure by coherence of `guide` with the generic trace, and finish by
   well-foundedness of the ordinals.

### Approaches ruled out (do not retry)

- The non-$\Theta$ shortcut (`CaptureBranch` + `CaptureProjection`): two
  ZFC `TraceCCC` obstructions, recorded above.
- Getting `6 Q S` by adding one random real over `2 Q S`, or by post-forcing
  an $H_\kappa$ with no new reals over `2 Q T`.
- Treating $T_E$ as countably closed.
- Putting $J^n$ at coordinate `0` of `CaptureIteration.Plan.Iter`.

This note was written by Gemini (Google's AI model) working under the
direction of David R. MacIver.
