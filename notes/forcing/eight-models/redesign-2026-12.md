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

This note was written by Gemini (Google's AI model) working under the
direction of David R. MacIver.
