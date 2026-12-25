/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideRecursionCalendar
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeStepDone
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanExt
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBase

/-!
# Abstract `ω₂`-length `IndExtState` recursion and `WideStepHooks`

Provides the complete abstract `ω₂` recursion engine for `2 Q S` parameterized
over a single clean hook structure `WideStepHooks`:

1. `ordinal_cof_dichotomy`: every nonzero limit ordinal `δ ∈ M` either admits
   a countable cofinal subset `Z ∈ M` (`cf(δ) = ω`) or strictly bounds every
   countable subset `Z ⊆ δ` in `M` (uncountable cofinality).
2. `TreeStepArgs` and `FanStepArgs`: exact argument bundles matching
   `IndExtState.step_tree` (`IndExtTreeStepDone.lean`) and
   `IndExtState.step_fan` (`IndExtFanExt.lean`), whose `.run` methods invoke
   those verified theorems directly (automatically supplying `T.pow_P0_H`).
3. `BorelStepResult` and `LimitStepResult`: clean output bundles for Case 2
   (`C_l ↾ B`) successor steps and `cf(δ) = ω` / uncountable-cofinality limits.
4. `WideStepHooks`: combines `step_fan`, `step_tree`, `step_borel`,
   `limit_cf_omega`, `limit_uncountable_cof`, and the `Definable3` step
   relation `stepRel` driving `exists_ord_seq_of_step`.
5. `WideStepHooks.build_omega2_state`: executes `wide_book_recursion`
   (`exists_ord_seq_of_step`) to produce the internal `ω₂`-length book record
   inside `s.middle.carrier`, and builds the full coherent chain of
   `IndExtState s c P_tag δ T.θ` up to and including `δ = s.base.κ = ω₂`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet CaptureBranch CaptureFan CaptureRank TagPartition

/-! ### 1. Ordinal trichotomy and cofinality dichotomy -/

/-- Every ordinal `δ ∈ M` is empty, a successor `insert α α`, or a nonzero limit ordinal. -/
theorem ordinal_zero_succ_limit {δ : ZFSet.{u}} (hord : δ.IsOrdinal) :
    δ = ∅ ∨ (∃ α ∈ δ, δ = insert α α) ∨
      ((∅ : ZFSet.{u}) ∈ δ ∧ ∀ j ∈ δ, insert j j ∈ δ) := by
  by_cases h0 : δ = ∅
  · exact .inl h0
  · have hne : (∅ : ZFSet.{u}) ∈ δ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hord with h | h | h
      · exact h
      · exact (h0 h.symm).elim
      · exact (ZFSet.notMem_empty _ h).elim
    by_cases hlim : ∀ j ∈ δ, insert j j ∈ δ
    · exact .inr (.inr ⟨hne, hlim⟩)
    · push Not at hlim
      obtain ⟨α, hα, hna⟩ := hlim
      refine .inr (.inl ⟨α, hα, ?_⟩)
      have hα_ord : α.IsOrdinal := hord.mem hα
      have hsub : insert α α ⊆ δ := fun x hx ↦
        (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hα)
          (fun h ↦ hord.isTransitive α hα h)
      have hsucc_ord : (insert α α).IsOrdinal := ZFSet.isOrdinal_succ hα_ord
      rcases ZFSet.IsOrdinal.mem_trichotomous hsucc_ord hord with hlt | heq | hgt
      · exact (hna hlt).elim
      · exact heq.symm
      · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim

/-- Every nonzero limit ordinal `δ ∈ M` either has a countable cofinal subset
`Z ∈ M` (`cf(δ) = ω`) or strictly bounds every countable `Z ⊆ δ` in `M`. -/
theorem ordinal_cof_dichotomy {M : Set ZFSet.{u}} [TransitiveModel M]
    {δ : ZFSet.{u}} (hord : δ.IsOrdinal)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ) :
    (∃ Z ∈ M, Z ⊆ δ ∧ IsCountableIn M Z ∧ ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z) ∨
      (∀ Z ∈ M, Z ⊆ δ → IsCountableIn M Z → ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j) := by
  by_cases h : ∃ Z ∈ M, Z ⊆ δ ∧ IsCountableIn M Z ∧ ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z
  · exact .inl h
  · right
    intro Z hZM hZsub hZcnt
    let α := ZFSet.sUnion Z
    have hαM : α ∈ M := TransitiveModel.sUnion_mem hZM
    have hα_ord : α.IsOrdinal := isOrdinal_sUnion fun z hz ↦ hord.mem (hZsub hz)
    have hα_sub : α ⊆ δ := fun x hx ↦ by
      obtain ⟨z, hzZ, hxz⟩ := ZFSet.mem_sUnion.mp hx
      exact hord.isTransitive z (hZsub hzZ) hxz
    have hα_ne : α ≠ δ := fun heq ↦ h ⟨Z, hZM, hZsub, hZcnt, fun l hl ↦ by
      rw [← heq] at hl
      exact ZFSet.mem_sUnion.mp hl⟩
    have hα_mem : α ∈ δ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hα_ord hord with hlt | heq | hgt
      · exact hlt
      · exact (hα_ne heq).elim
      · exact (ZFSet.mem_irrefl _ (hα_sub hgt)).elim
    refine ⟨insert α α, hlim α hα_mem, fun z hzZ ↦ ?_⟩
    have hz_sub : z ⊆ α := fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨z, hzZ, hx⟩
    have hz_ord : z.IsOrdinal := hord.mem (hZsub hzZ)
    rcases ZFSet.IsOrdinal.mem_trichotomous hz_ord hα_ord with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact heq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (hz_sub hgt)).elim

/-! ### 2. Exact argument bundles for `IndExtState.step_tree` and `IndExtState.step_fan` -/

/-- Exact argument bundle for `IndExtState.step_tree` (`IndExtTreeStepDone.lean`). -/
structure TreeStepArgs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (st : IndExtState s c P_tag δ θ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (params' : ZFSet.{u}) : Type (u + 1) where
  /-- Membership of the updated parameter map in `s.middle.carrier`. -/
  hparams' : params' ∈ s.middle.carrier
  /-- Stage index lies in `s.base.κ`. -/
  hδ : δ ∈ s.base.κ
  /-- `st.stage.kinds` is a function. -/
  hkind_fn : IsFunction st.stage.kinds
  /-- `δ ⊆ dom st.stage.kinds`. -/
  hkind_dom : δ ⊆ dom st.stage.kinds
  /-- `S'.kinds` extends `restrict st.stage.kinds δ` with `(δ, tree)`. -/
  hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict st.stage.kinds δ)
  /-- Prefix books agree below `δ`. -/
  hres : ∀ n, restrict (S'.books n) δ = restrict (st.stage.books n) δ
  /-- Projection-table names `U n` per arity `n`. -/
  U : ℕ → ZFSet.{u}
  /-- Tree-name tables `X n` per arity `n`. -/
  X : ℕ → ZFSet.{u}
  /-- `CaptureBranch.Table` witnesses over `normPoset (st.stage.iters n).poset`. -/
  H : ∀ n, CaptureBranch.Table (normPoset (st.stage.iters n).poset) (U n) (X n)
  /-- Coherent evaluation of `X` across `st.stage.emb`. -/
  hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (st.stage.iters (n + (k + 1))).poset G,
    ∀ e ∈ entries s.middle.carrier true,
      val (normFilter (st.stage.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
      val (normFilter (st.stage.iters n).poset ((st.stage.emb n (k + 1)).preimage G))
        (apply (X n) e)
  /-- Coherent evaluation of `U` across `st.stage.emb`. -/
  horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (st.stage.iters (n + (k + 1))).poset G,
    val (normFilter (st.stage.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
    val (normFilter (st.stage.iters n).poset ((st.stage.emb n (k + 1)).preimage G)) (U n)
  /-- New row at `δ` agrees with `row ... (X n) true`. -/
  htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
    ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
    PairTest (S'.books n) δ a u e e' ↔
      ZFSet.pair (normElem (st.stage.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (st.stage.iters n).poset).P
          (normPoset (st.stage.iters n).poset).le (X n) true
  /-- Uncountability of `c.X` in every stage-0 generic extension. -/
  hunc : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters 0).poset) G₀,
    ¬ IsCountableIn (s.middle.extend (roPoset (st.stage.iters 0).poset) hG₀).carrier c.X
  /-- Tallness of the tree table at arity `0`. -/
  htall₀ : ∀ G₀, ∀ hG₀ : IsGeneric (st.stage.iters 0).poset G₀,
    Tall (s.middle.extend (normPoset (st.stage.iters 0).poset) (normFilter_generic hG₀)).carrier
      (aleph1In s.middle.carrier)
      (apply (val (normFilter (st.stage.iters 0).poset G₀) (U 0)) (aleph1In s.middle.carrier))
  /-- Case 1 product-ccc hypothesis for every arity `k : ℕ`. -/
  hcase1 : ∀ G₀, ∀ hG₀ : IsGeneric (st.stage.iters 0).poset G₀,
    ∀ k : ℕ, (hk : Positive (s.middle.extend (normPoset (st.stage.iters 0).poset)
      (normFilter_generic hG₀)).carrier c.X (zfNat k)
      (tuples (s.middle.extend (normPoset (st.stage.iters 0).poset)
        (normFilter_generic hG₀)).carrier c.X (zfNat k))) →
    HasCCC (s.middle.extend (normPoset (st.stage.iters 0).poset) (normFilter_generic hG₀)).carrier
      (b3ProdPoset ((H 0).tree.system (normFilter_generic hG₀)).poset
        (positiveOrder (subset_genericExtension _ (normFilter_generic hG₀).one_mem
            (s.ground_sub c.mem_X))
          (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hk))
  /-- Parameter transfer from `ModelParams S' params' gm` to `st` and table names. -/
  hmp_prev : ∀ (gm : GoodCutModel s θ), ModelParams S' params' gm →
    ModelParams st.stage st.params gm ∧
    (∀ m, U m ∈ gm.middleSubmodel) ∧ (∀ m, X m ∈ gm.middleSubmodel) ∧
    (∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel) ∧
    (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb n k).fn p ∈ gm.middleSubmodel)

/-- Invoke `IndExtState.step_tree` directly from `TreeStepArgs`. -/
def TreeStepArgs.run {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    {st : IndExtState s c P_tag δ θ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {params' : ZFSet.{u}}
    (A : TreeStepArgs st S' params') : IndExtState s c P_tag (insert δ δ) θ :=
  st.step_tree S' params' A.hparams' A.hδ A.hkind_fn A.hkind_dom A.hkinds' A.hres
    A.U A.X A.H A.hval A.horder_eq A.htest_iff A.hunc A.htall₀ A.hcase1 A.hmp_prev

/-- Exact argument bundle for `IndExtState.step_fan` (`IndExtFanExt.lean`),
with `hpow_P0` discharged automatically by `WideThetaChoice.pow_P0_H`. -/
structure FanStepArgs {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (T : WideThetaChoice s c)
    (st : IndExtState s c P_tag δ T.θ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (params' : ZFSet.{u}) : Type (u + 1) where
  /-- Membership of the updated parameter map in `s.middle.carrier`. -/
  hparams' : params' ∈ s.middle.carrier
  /-- Stage index lies in `s.base.κ`. -/
  hδ : δ ∈ s.base.κ
  /-- `S'.kinds` extends `restrict st.stage.kinds δ` with `(δ, fan)`. -/
  hkinds' : S'.kinds = insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict st.stage.kinds δ)
  /-- Prefix books agree below `δ`. -/
  hres : ∀ j, restrict (S'.books j) δ = restrict (st.stage.books j) δ
  /-- Stem numbering parameter `m`. -/
  m : ZFSet.{u}
  /-- Ultrafilter-family names `U j` over `normPoset`. -/
  U : ℕ → ZFSet.{u}
  /-- Ultrafilter-family names `U_ro j` over `roPoset`. -/
  U_ro : ℕ → ZFSet.{u}
  /-- Fan-name tables `X j` over `normPoset`. -/
  X : ℕ → ZFSet.{u}
  /-- `CaptureIteration.Table` witnesses over `normPoset`. -/
  L : ∀ j, CaptureIteration.Table (normPoset (st.stage.iters j).poset) m (U j) (X j) true
  /-- `U_ro j` is a valid `roPoset`-name. -/
  hUn : ∀ j, Name (roPoset (st.stage.iters j).poset) (U_ro j)
  /-- `val G (U_ro j)` is a family of ultrafilters. -/
  hfam : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters j).poset) G,
    IsFamily (s.middle.extend (roPoset (st.stage.iters j).poset) hG).carrier (val G (U_ro j))
  /-- Agreement between `U j` and `U_ro j` evaluations. -/
  hU_eq : ∀ j, ∀ G, ∀ _hG : IsGeneric (st.stage.iters j).poset G,
    val (normFilter (st.stage.iters j).poset G) (U j) =
      val (roFilter (st.stage.iters j).poset G) (U_ro j)
  /-- `CaptureRank.Limits` for every arity `j, k : ℕ`. -/
  hLim : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters j).poset) G, ∀ k : ℕ,
    CaptureRank.Limits (familySystem ((hUn j).value hG) (hfam j G hG)) c.X (zfNat k)
  /-- Exact `familyLift` description of `U_ro j` for `j > 0`. -/
  hLift : ∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (st.stage.iters j).poset G₁,
    let G₀ := (st.stage.emb 0 j).preimage G₁
    let hG₀ : IsGeneric (st.stage.iters 0).poset G₀ := (st.stage.emb 0 j).preimage_isGeneric
      (by simpa [Nat.zero_add] using hG₁)
    val (roFilter (st.stage.iters j).poset G₁) (U_ro j) =
      familyLift (s.middle.extend (st.stage.iters j).poset hG₁).carrier
        (val (roFilter (st.stage.iters j).poset G₁) (iterZName st.stage j))
        (pairOfUltraFam (s.middle.extend (st.stage.iters 0).poset hG₀).carrier
          c.X (val (roFilter (st.stage.iters 0).poset G₀) (U_ro 0)) j) j
  /-- Non-positive Borel code failure on the fresh tail tuple. -/
  hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters n).poset) G₀,
    ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (st.stage.iters (n + k)).poset) G₁,
      projImage (roPoset (st.stage.iters n).poset) (roProjGraph (st.stage.emb n k)) G₁ = G₀ →
      let y := dropFirst n k (val G₁ (iterZName st.stage (n + k)))
      ∀ C' D', C' ∈ (s.middle.extend (roPoset (st.stage.iters n).poset) hG₀).carrier →
        HasEval (s.middle.extend (roPoset (st.stage.iters n).poset) hG₀).carrier c.X
          (zfNat k) C' D' →
        ¬ Positive (s.middle.extend (roPoset (st.stage.iters n).poset) hG₀).carrier c.X
          (zfNat k) D' →
        ¬ evalCodeOn
          (s.middle.extend (roPoset (st.stage.iters (n + k)).poset) hG₁).carrier k C' y
  /-- `LargeTransfer` for every `k > 0`. -/
  htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters n).poset) G₀,
    ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (st.stage.iters (n + k)).poset) G₁,
      projImage (roPoset (st.stage.iters n).poset) (roProjGraph (st.stage.emb n k)) G₁ = G₀ →
      let y := dropFirst n k (val G₁ (iterZName st.stage (n + k)))
      LargeTransfer (s.middle.extend (roPoset (st.stage.iters n).poset) hG₀).carrier
        (s.middle.extend (roPoset (st.stage.iters (n + k)).poset) hG₁).carrier
        (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
        (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
        c.X y k
  /-- Extension coherence of `fanAt` along `st.stage.emb`. -/
  hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters (n + k)).poset) G,
    ∀ t ∈ finSeqs ZFSet.omega.{u},
    ∀ A ∈ TransitiveModel.powersetIn
      (s.middle.extend (roPoset (st.stage.iters n).poset)
        ((roCompleteEmbed (st.stage.emb n k)).preimage_isGeneric hG)).carrier
      ZFSet.omega.{u},
      A ∈ fanAt (val ((roCompleteEmbed (st.stage.emb n k)).preimage G) (U_ro n)) t ↔
      A ∈ fanAt (val G (U_ro (n + k))) t
  /-- New row at `δ` agrees with `row ... (X j) true`. -/
  htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
    ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
    PairTest (S'.books j) δ a u e e' ↔
      ZFSet.pair (normElem (st.stage.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (st.stage.iters j).poset).P
          (normPoset (st.stage.iters j).poset).le (X j) true
  /-- First-coordinate and `δ`-domain compatibility of `S'.emb`. -/
  hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
    ZFSet.pair a u ∈ (S'.iters n).poset.P →
    ∃ a' u',
      apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
      ZFSet.pair a' (restrict u' δ) = apply (st.stage.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
      (δ ∈ dom u' ↔ δ ∈ dom u)
  /-- Value compatibility of `X` under `S'.emb`. -/
  hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
    ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
    ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
    ∀ G, ∀ _hG : IsGeneric (st.stage.iters (n + k)).poset G,
      val (normFilter (st.stage.iters (n + k)).poset G) (apply (X (n + k)) (apply u' δ)) =
      val (normFilter (st.stage.iters n).poset ((st.stage.emb n k).preimage G))
        (apply (X n) (apply u δ))
  /-- `TraceCCC` in every stage-0 generic extension. -/
  hTr₀ : ∀ G₀, ∀ hG₀ : IsGeneric (st.stage.iters 0).poset G₀,
    TraceCCC (s.middle.extend (st.stage.iters 0).poset hG₀).carrier c.X
  /-- `HasLists` for every fan node at arity `0`. -/
  hlists : ∀ G, ∀ hG : IsGeneric (st.stage.iters 0).poset G,
    ∀ t ∈ finSeqs ZFSet.omega.{u},
      HasLists (widths s.middle.carrier) (Bound s.middle.carrier)
        (s.middle.extend (normPoset (st.stage.iters 0).poset) (normFilter_generic hG)).carrier
        (((L 0).fan.system (normFilter_generic hG)).fan t)
  /-- Parameter transfer from `ModelParams S' params' gm` to `st` and fan names. -/
  hmp_prev : ∀ (gm : GoodCutModel s T.θ), ModelParams S' params' gm →
    ModelParams st.stage st.params gm ∧
    m ∈ gm.middleSubmodel ∧ U_ro 0 ∈ gm.middleSubmodel ∧ U 0 ∈ gm.middleSubmodel ∧
    (∀ j, X j ∈ gm.middleSubmodel) ∧
    (∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel) ∧
    (∀ j, ∀ p ∈ (st.stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (st.stage.emb 0 j).fn p ∈ gm.middleSubmodel) ∧
    (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb n k).fn p ∈ gm.middleSubmodel)

attribute [nolint defsWithUnderscore] FanStepArgs.U_ro

/-- Invoke `IndExtState.step_fan` directly from `FanStepArgs`, discharging
`hpow_P0` automatically via `T.pow_P0_H st.stage`. -/
def FanStepArgs.run {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    {T : WideThetaChoice s c} {st : IndExtState s c P_tag δ T.θ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {params' : ZFSet.{u}}
    (A : FanStepArgs T st S' params') : IndExtState s c P_tag (insert δ δ) T.θ :=
  st.step_fan S' params' A.hparams' (T.pow_P0_H st.stage) A.hδ A.hres
    A.L A.hUn A.hfam A.hU_eq A.hLim A.hLift A.hnonpos_g A.htr A.hext
    A.htest_iff A.hemb_fst A.hval_emb A.hTr₀ A.hlists A.hmp_prev

/-! ### 3. Case 2 (`C_l ↾ B`) and limit output bundles -/

/-- Output bundle for a Case 2 (`C_l ↾ B`) successor step `δ → insert δ δ`. -/
structure BorelStepResult {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (st : IndExtState s c P_tag δ θ) : Type (u + 1) where
  /-- Successor `IndExtState` at `insert δ δ`. -/
  next : IndExtState s c P_tag (insert δ δ) θ
  /-- `next.stage.kinds` extends `restrict st.stage.kinds δ` with `(δ, borel)`. -/
  hkinds : next.stage.kinds =
    insert (ZFSet.pair δ CoordKind.borel.toZF) (restrict st.stage.kinds δ)
  /-- Prefix books agree below `δ`. -/
  hres : ∀ n, restrict (next.stage.books n) δ = restrict (st.stage.books n) δ

/-- Coherence predicate stating that a family of prefix `IndExtState`s below `δ`
agrees on `restrict books j` and `restrict kinds j`. -/
def CoherentChain {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j θ) : Prop :=
  ∀ j₁ h₁ j₂ h₂, j₁ ⊆ j₂ →
    (∀ n, restrict ((prev j₂ h₂).stage.books n) j₁ =
      restrict ((prev j₁ h₁).stage.books n) j₁) ∧
    restrict (prev j₂ h₂).stage.kinds j₁ = restrict (prev j₁ h₁).stage.kinds j₁

/-- Output bundle for a limit step (`cf(δ) = ω` or uncountable cofinality). -/
structure LimitStepResult {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j θ) : Type (u + 1) where
  /-- Limit `IndExtState` at `δ`. -/
  state : IndExtState s c P_tag δ θ
  /-- Limit books agree with every proper prefix `prev j hj`. -/
  hres_books : ∀ j hj n,
    restrict (state.stage.books n) j = restrict ((prev j hj).stage.books n) j
  /-- Limit `kinds` agrees with every proper prefix `prev j hj`. -/
  hres_kinds : ∀ j hj,
    restrict state.stage.kinds j = restrict (prev j hj).stage.kinds j

/-! ### 4. `WideStepHooks` and the `ω₂`-length recursion -/

/-- Exact compatibility predicate stating that an `IndExtState` at cut `δ`
matches an internal packed record sequence `r : δ → wideRecSpace`. -/
structure MatchesRec {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (st : IndExtState s c P_tag δ θ) (r : ZFSet.{u}) : Prop where
  /-- `st.stage.kinds` agrees with `unpackKinds δ r`. -/
  kinds_eq : restrict st.stage.kinds δ = unpackKinds δ r
  /-- Every `st.stage.books n` agrees with `unpackBook s c δ r n`. -/
  books_eq : ∀ n, restrict (st.stage.books n) δ = unpackBook s c δ r n

/-- Complete hook interface driving the `ω₂`-length `IndExtState` recursion
for `2 Q S`:
- `step_fan` plugs into `IndExtState.step_fan` (via `FanStepArgs.run`)
- `step_tree` plugs into `IndExtState.step_tree` (via `TreeStepArgs.run`)
- `step_borel` plugs in the Case 2 `C_l ↾ B` successor step
- `limit_cf_omega` and `limit_uncountable_cof` plug in the two limit steps
- `stepRel` drives `exists_ord_seq_of_step` inside `s.middle.carrier`. -/
structure WideStepHooks (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}) :
    Type (u + 1) where
  /-- Internal parameter space for per-stage auxiliary records. -/
  paramSpace : ZFSet.{u}
  /-- `paramSpace ∈ s.middle.carrier`. -/
  paramSpace_mem : paramSpace ∈ s.middle.carrier
  /-- `∅ ∈ paramSpace`. -/
  empty_mem_paramSpace : (∅ : ZFSet.{u}) ∈ paramSpace
  /-- Classifies the calendar request `apply cal δ` at stage `δ` into
  `.fan` (`L` request), `.tree` (Case 1 `S` request), or `.borel` (Case 2 `C_l ↾ B`). -/
  classify : ∀ (δ : ZFSet.{u}) (_hδ : δ ∈ s.base.κ),
    IndExtState s c P_tag δ T.θ → CoordKind
  /-- `L` (ultrafilter Laver fan) successor step constructor, wired straight
  into `IndExtState.step_fan`. -/
  step_fan : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ),
    classify δ hδ st = .fan →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u}),
      FanStepArgs T st S' params'
  /-- Case 1 `S` (product-ccc Souslin tree) successor step constructor, wired
  straight into `IndExtState.step_tree`. -/
  step_tree : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ),
    classify δ hδ st = .tree →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u}),
      TreeStepArgs st S' params'
  /-- Case 2 `C_l ↾ B` (failing product-ccc) successor step constructor. -/
  step_borel : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ),
    classify δ hδ st = .borel →
    BorelStepResult st
  /-- `cf(δ) = ω` limit step constructor. -/
  limit_cf_omega : ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
    (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (_hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
      ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z)
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
    CoherentChain prev → LimitStepResult prev
  /-- Uncountable-cofinality limit step constructor (including `δ = s.base.κ = ω₂`). -/
  limit_uncountable_cof : ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
    (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (_hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
    CoherentChain prev → LimitStepResult prev
  /-- Internal `Definable3` step relation driving `exists_ord_seq_of_step`
  to construct the full `ω₂`-length `(kind, rows, param)` record inside `s.middle.carrier`. -/
  stepRel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- Definability of `stepRel` inside `s.middle.carrier`. -/
  stepRel_def : Definable3 s.middle.carrier stepRel
  /-- Totality of `stepRel` on valid partial sequences `r : δ → wideRecSpace`
  matching the constructed `IndExtState`. -/
  stepRel_total : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
    ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    (∀ β ∈ δ, stepRel β (restrict r β) (apply r β)) →
    ∃ y ∈ wideRecSpace s c paramSpace, stepRel δ r y
  /-- Realization of any valid prefix `r : δ → wideRecSpace` satisfying `stepRel`
  by an `IndExtState` whose books and kinds agree with `r` (when `δ = s.base.κ`
  or `δ ∈ s.base.κ`, this yields the exact internal `books` matching `rec`). -/
  stepRel_state : ∀ δ, δ ⊆ s.base.κ → δ.IsOrdinal →
    ∀ r ∈ s.middle.carrier, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    (∀ β ∈ δ, stepRel β (restrict r β) (apply r β)) →
    Σ' st : IndExtState s c P_tag δ T.θ, MatchesRec st r

attribute [nolint defsWithUnderscore]
  WideStepHooks.step_fan WideStepHooks.step_tree WideStepHooks.step_borel
  WideStepHooks.limit_cf_omega WideStepHooks.limit_uncountable_cof WideStepHooks.stepRel_state

namespace WideStepHooks

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {T : WideThetaChoice s c} {cal : ZFSet.{u}}

/-- Unified single-stage successor step dispatching to `IndExtState.step_fan`,
`IndExtState.step_tree`, or `step_borel` according to `H.classify`. -/
@[nolint defsWithUnderscore]
def step_succ (H : WideStepHooks s c P_tag T cal) {δ : ZFSet.{u}} (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ) :
    Σ' st' : IndExtState s c P_tag (insert δ δ) T.θ,
      (∀ n, restrict (st'.stage.books n) δ = restrict (st.stage.books n) δ) ∧
      st'.stage.kinds = insert (ZFSet.pair δ (H.classify δ hδ st).toZF)
        (restrict st.stage.kinds δ) := by
  cases h : H.classify δ hδ st with
  | fan =>
    let ⟨S', p', A⟩ := H.step_fan δ hδ st h
    exact ⟨A.run, A.hres, A.hkinds'⟩
  | tree =>
    let ⟨S', p', A⟩ := H.step_tree δ hδ st h
    exact ⟨A.run, A.hres, A.hkinds'⟩
  | borel =>
    let R := H.step_borel δ hδ st h
    exact ⟨R.next, R.hres, R.hkinds⟩

/-- Unified limit step dispatching to `H.limit_cf_omega` or
`H.limit_uncountable_cof` via `ordinal_cof_dichotomy`. -/
@[nolint defsWithUnderscore]
def step_limit (H : WideStepHooks s c P_tag T cal) {δ : ZFSet.{u}}
    (hδ_sub : δ ⊆ s.base.κ) (hδ_ord : δ.IsOrdinal)
    (hzero : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ)
    (hcoh : CoherentChain prev) :
    LimitStepResult prev :=
  open Classical in
  if hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
      ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z then
    H.limit_cf_omega δ hδ_sub hδ_ord hzero hlim hZ prev hcoh
  else
    H.limit_uncountable_cof δ hδ_sub hδ_ord hzero hlim
      ((ordinal_cof_dichotomy hδ_ord hlim).resolve_left hZ) prev hcoh

/-- Execute `exists_ord_seq_of_step` along `s.base.κ` to build the internal
`ω₂`-length record sequence and its completed `IndExtState` at `δ = s.base.κ`. -/
@[nolint defsWithUnderscore]
def build_omega2_state (H : WideStepHooks s c P_tag T cal) :
    Σ' (bookRec : ZFSet.{u}) (st : IndExtState s c P_tag s.base.κ T.θ),
      bookRec ∈ funsIn s.middle.carrier s.base.κ (wideRecSpace s c H.paramSpace) ∧
      (∀ α ∈ s.base.κ, H.stepRel α (restrict bookRec α) (apply bookRec α)) ∧
      MatchesRec st bookRec :=
  let hrec := wide_book_recursion s c H.paramSpace_mem H.empty_mem_paramSpace
    H.stepRel_def H.stepRel_total
  let bookRec := hrec.choose
  let hrec_mem := hrec.choose_spec.1
  let hrec_step := hrec.choose_spec.2
  let hrec_f := (mem_funsIn s.base.sys.coords (wideRecSpace_mem s c H.paramSpace_mem)).mp hrec_mem
  let stPair := H.stepRel_state s.base.κ (fun _ h ↦ h) s.base.ord bookRec
    hrec_f.1 hrec_f.2 hrec_step
  ⟨bookRec, stPair.1, hrec_mem, hrec_step, stPair.2⟩

/-- Pure transfinite recursion constructing an `IndExtState s c P_tag δ T.θ`
for every `δ ∈ s.middle.carrier` with `δ ⊆ s.base.κ` and `δ.IsOrdinal`
via `IndExtState.zero`, `H.step_succ`, and `H.stepRel_state` on `bookRec ↾ δ`. -/
theorem exists_chain_of_hooks (H : WideStepHooks s c P_tag T cal) :
    ∀ δ, δ ∈ s.middle.carrier → δ ⊆ s.base.κ → δ.IsOrdinal →
      Nonempty (IndExtState s c P_tag δ T.θ) := by
  intro δ hδ_m hδ_sub hδ_ord
  rcases ordinal_zero_succ_limit hδ_ord with rfl | ⟨α, hα, rfl⟩ | ⟨_, _⟩
  · exact ⟨IndExtState.zero s c P_tag T.θ⟩
  · have hrec := wide_book_recursion s c H.paramSpace_mem H.empty_mem_paramSpace
      H.stepRel_def H.stepRel_total
    let bookRec := hrec.choose
    have hrec_f := (mem_funsIn s.base.sys.coords
      (wideRecSpace_mem s c H.paramSpace_mem)).mp hrec.choose_spec.1
    have hrec_step := hrec.choose_spec.2
    have hα_sub : α ⊆ s.base.κ := fun x hx ↦ hδ_sub (ZFSet.mem_insert_of_mem _ hx)
    have hα_m : α ∈ s.middle.carrier := TransitiveModel.trans hδ_m hα
    have hα_res_f : ZFSet.IsFunc α (wideRecSpace s c H.paramSpace) (restrict bookRec α) :=
      ⟨fun z hz ↦ by
          obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hrec_f.2.1 hzm)).2⟩,
        fun l hl ↦ by
          obtain ⟨y, hy, hu⟩ := hrec_f.2.2 l (hα_sub hl)
          exact ⟨y, pair_mem_restrict.mpr ⟨hy, hl⟩,
            fun _ hy' ↦ hu _ (mem_restrict.mp hy').1⟩⟩
    have hα_res_step : ∀ β ∈ α, H.stepRel β (restrict (restrict bookRec α) β)
        (apply (restrict bookRec α) β) := fun β hβ ↦ by
      have h1 : restrict (restrict bookRec α) β = restrict bookRec β :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ by
            obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
            exact pair_mem_restrict.mpr ⟨(mem_restrict.mp hzm).1, hl⟩,
          fun hz ↦ by
            obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
            exact pair_mem_restrict.mpr
              ⟨pair_mem_restrict.mpr ⟨hzm, (hδ_ord.mem hα).isTransitive β hβ hl⟩, hl⟩⟩
      have h2 : apply (restrict bookRec α) β = apply bookRec β :=
        apply_restrict (isFunction_of_isFunc hrec_f.2)
          (by rw [dom_eq_of_isFunc hrec_f.2]; exact hα_sub hβ) hβ
      rw [h1, h2]; exact hrec_step β (hα_sub hβ)
    let stα := (H.stepRel_state α hα_sub (hδ_ord.mem hα) (restrict bookRec α)
      (restrict_mem hrec_f.1 hα_m) hα_res_f hα_res_step).1
    exact ⟨(H.step_succ (hδ_sub hα) stα).1⟩
  · have hrec := wide_book_recursion s c H.paramSpace_mem H.empty_mem_paramSpace
      H.stepRel_def H.stepRel_total
    let bookRec := hrec.choose
    have hrec_f := (mem_funsIn s.base.sys.coords
      (wideRecSpace_mem s c H.paramSpace_mem)).mp hrec.choose_spec.1
    have hrec_step := hrec.choose_spec.2
    have hδ_res_f : ZFSet.IsFunc δ (wideRecSpace s c H.paramSpace) (restrict bookRec δ) :=
      ⟨fun z hz ↦ by
          obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hrec_f.2.1 hzm)).2⟩,
        fun l hl ↦ by
          obtain ⟨y, hy, hu⟩ := hrec_f.2.2 l (hδ_sub hl)
          exact ⟨y, pair_mem_restrict.mpr ⟨hy, hl⟩,
            fun _ hy' ↦ hu _ (mem_restrict.mp hy').1⟩⟩
    have hδ_res_step : ∀ β ∈ δ, H.stepRel β (restrict (restrict bookRec δ) β)
        (apply (restrict bookRec δ) β) := fun β hβ ↦ by
      have h1 : restrict (restrict bookRec δ) β = restrict bookRec β :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ by
            obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
            exact pair_mem_restrict.mpr ⟨(mem_restrict.mp hzm).1, hl⟩,
          fun hz ↦ by
            obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
            exact pair_mem_restrict.mpr
              ⟨pair_mem_restrict.mpr ⟨hzm, hδ_ord.isTransitive β hβ hl⟩, hl⟩⟩
      have h2 : apply (restrict bookRec δ) β = apply bookRec β :=
        apply_restrict (isFunction_of_isFunc hrec_f.2)
          (by rw [dom_eq_of_isFunc hrec_f.2]; exact hδ_sub hβ) hβ
      rw [h1, h2]; exact hrec_step β (hδ_sub hβ)
    exact ⟨(H.stepRel_state δ hδ_sub hδ_ord (restrict bookRec δ)
      (restrict_mem hrec_f.1 hδ_m) hδ_res_f hδ_res_step).1⟩

end WideStepHooks

end TopologyByExample.Forcing.CaptureWideModels
