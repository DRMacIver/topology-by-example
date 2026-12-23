/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeMain
import TopologyByExample.Forcing.CaptureHull.Formula
import TopologyByExample.Forcing.CaptureTargets.Targets
import TopologyByExample.Forcing.CaptureMarks.Destruction
import TopologyByExample.Forcing.CaptureTransition.Marking
import TopologyByExample.Forcing.CaptureTransition.Step
import TopologyByExample.Forcing.CaptureTransition.World
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Final Souslin-tree elimination assembly

Completes Track A's Souslin-tree elimination:
1. `exists_tree_name_below_cut`: bounds a putative final binary Souslin tree `T` below a
   proper cut `i_* < κ` with `τ_T ∈ W_{i_*}`, `r₀ ∈ (order_{i_*}).P`, and `p₀ ∈ (hor_{i_*}).P`.
2. `exists_ground_space_bound`: chooses a single regular cardinal `θ` above iterated
   power sets so `Size _ θ`, `Fits`, and `powersetIn _ (binPairs _) ∈ space _ θ` hold in
   every model appearing in the proof.
3. `case_marked_destroys`: Case 1 (`T ∈ CaptureMarks.targets`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Iterated `B ↦ powersetIn V (B × B)` inside a transitive model. -/
def iterPowProd (V : Set ZFSet.{u}) [TransitiveModel V] (B : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => B
  | n + 1 => powersetIn V (ZFSet.prod (iterPowProd V B n) (iterPowProd V B n))

/-- `iterPowProd` belongs to `V`. -/
theorem iterPowProd_mem {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}
    (hBV : B ∈ V) (n : ℕ) : iterPowProd V B n ∈ V := by
  induction n with
  | zero => exact hBV
  | succ _ ih => exact powersetIn_mem (prod_mem ih ih)

/-- Monotonicity embedding `B_n ↪ B_{n+1}` via `x ↦ {(x, x)}`. -/
theorem iterPowProd_step_inj {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}
    (hBV : B ∈ V) (n : ℕ) :
    HasInjectionIn V (iterPowProd V B n) (iterPowProd V B (n + 1)) := by
  let A := iterPowProd V B n
  have hAV : A ∈ V := iterPowProd_mem hBV n
  have hAA : ZFSet.prod A A ∈ V := prod_mem hAV hAV
  let g := ZFSet.pairSep (fun x S ↦ S = {ZFSet.pair x x}) A (powersetIn V (ZFSet.prod A A))
  have hgV : g ∈ V := by
    have hd : Definable2 V fun x S ↦
        (∃ z ∈ S, z = ZFSet.pair x x) ∧ ∀ z ∈ S, z = ZFSet.pair x x := by zfdef
    exact pairSep_mem (hd.of_iff fun ρ _ ↦ ⟨fun ⟨⟨z, hz, he⟩, hall⟩ ↦ ZFSet.ext fun w ↦ by
        rw [ZFSet.mem_singleton]
        exact ⟨fun hw ↦ hall w hw, fun hw ↦ hw ▸ he ▸ hz⟩,
      fun he ↦ by
        change ρ 1 = {ZFSet.pair (ρ 0) (ρ 0)} at he
        rw [he]; exact ⟨⟨_, ZFSet.mem_singleton.mpr rfl, rfl⟩,
          fun _ h ↦ ZFSet.mem_singleton.mp h⟩⟩) hAV (powersetIn_mem hAA)
  refine ⟨g, hgV, ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩,
    fun x₁ _ x₂ _ S _ h₁ h₂ ↦ ?_⟩
  · have hxV := memT' hAV hx
    have hsm : ({ZFSet.pair x x} : ZFSet.{u}) ∈ powersetIn V (ZFSet.prod A A) :=
      (mem_powersetIn hAA).mpr ⟨singleton_mem (pair_mem hxV hxV), fun z hz ↦ by
        rw [ZFSet.mem_singleton.mp hz]; exact ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩⟩
    exact ⟨{ZFSet.pair x x}, Filling.pair_mem_pairSep.mpr ⟨hx, hsm, rfl⟩,
      fun S' hS' ↦ (Filling.pair_mem_pairSep.mp hS').2.2⟩
  · have he := (Filling.pair_mem_pairSep.mp h₁).2.2.symm.trans (Filling.pair_mem_pairSep.mp h₂).2.2
    have hmem : ZFSet.pair x₁ x₁ ∈ ({ZFSet.pair x₂ x₂} : ZFSet.{u}) :=
      he ▸ ZFSet.mem_singleton.mpr rfl
    exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hmem)).1

/-- Transitive embedding `B_m ↪ B_n` for `m ≤ n`. -/
theorem iterPowProd_mono_inj {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}
    (hBV : B ∈ V) {m n : ℕ} (hmn : m ≤ n) :
    HasInjectionIn V (iterPowProd V B m) (iterPowProd V B n) := by
  induction hmn with
  | refl => exact hasInjectionIn_refl (iterPowProd_mem hBV m)
  | @step k _ ih =>
    exact hasInjectionIn_trans (iterPowProd_mem hBV m) (iterPowProd_mem hBV k)
      (iterPowProd_mem hBV (k + 1)) ih (iterPowProd_step_inj hBV k)

/-- Bound a subset `T` of a putative final binary Souslin tree below a proper cut `i_* < κ`
with `τ_T ∈ W_{i_*}`, `r₀_raw ∈ (order_{i_*}).P`, and `p₀_raw ∈ (hor_{i_*}).P`. -/
theorem exists_tree_name_below_cut {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}}
    (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {T r₀_raw p₀_raw : ZFSet.{u}}
    (hTU : T ∈ (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier)
    (hT : IsBinarySouslinTreeIn (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T)
    (hr₀_in : r₀_raw ∈ ((sd.toSource.layout hg).order hH_κ).P)
    (hp₀_in : p₀_raw ∈ ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P) :
    let L₁ := sd.toSource.layout hg
    let κ := aleph2In M.carrier
    let hκδ := sd.toSource.last hg
    ∃ i_star, ∃ hi_star : i_star ∈ κ, ∃ hi_star_δ : i_star ∈ L₁.δ,
      let hH_i := (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ
      ∃ τ_T ∈ (L₁.world hH_i).carrier,
        IsName (L₁.order hH_i).P τ_T ∧
        IsName (L₁.order hH_κ).P τ_T ∧
        val J_κ τ_T = T ∧
        r₀_raw ∈ (L₁.order hH_i).P ∧
        p₀_raw ∈ (L₁.hor hi_star_δ).P := by
  let L₁ := sd.toSource.layout hg
  let N₁ := M.extend _ hg
  let κ := aleph2In M.carrier
  let hκδ : κ ∈ L₁.δ := sd.toSource.last hg
  let W_κ := (L₁.world hH_κ).carrier
  let U := ((L₁.world hH_κ).extend _ hJ_κ).carrier
  let : TransitiveModel N₁.carrier := N₁.model
  let : TransitiveModel W_κ := (L₁.world hH_κ).model
  let : TransitiveModel U := ((L₁.world hH_κ).extend _ hJ_κ).model
  have h2_N : aleph2In N₁.carrier = κ := sd.toSource.second hg
  have hhor_ccc : HasCCC N₁.carrier (L₁.hor hκδ) := (sd.chainAt hg).hor_ccc hκδ
  have h1_W : aleph1In W_κ = aleph1In N₁.carrier := ccc_preserves_aleph1 _ hhor_ccc hH_κ
  have h2_W : aleph2In W_κ = aleph2In N₁.carrier :=
    aleph2In_eq_of_aleph2CC _ (fun A hA ha ↦
      hasInjectionIn_trans hA omega_mem aleph1In_mem (hhor_ccc A hA ha)
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hH_κ h1_W
  have hκ_N : aleph2In N₁.carrier ∈ L₁.δ := h2_N.symm ▸ hκδ
  have hord_cc : HasAleph2CC W_κ (L₁.order hH_κ) :=
    layout_order_aleph2CC sd hg hX₁ hκδ (h2_N ▸ subset_rfl) hH_κ
  have hord_noNew : NoNewReals.NoNew (L₁.order hH_κ) :=
    noNew_of_quiet ((hX₁.preserved hκδ).quiet hH_κ)
  have h1_U : aleph1In U = aleph1In W_κ :=
    (omegaCovers_of_noNew_aleph2CC _ _ hord_noNew hord_cc hJ_κ).aleph1
  have hT_sub_bp : T ⊆ binPairs W_κ :=
    souslin_subset_binPairs_ground hord_noNew hJ_κ h1_U hTU hT
  obtain ⟨S, hSW, hSbp, hSsz, τ_T, hτW, hτN, hτVal, hτPairs, hτsz⟩ :=
    exists_nice_name_of_small_subset (L₁.world hH_κ) (L₁.order hH_κ) hord_cc hJ_κ h1_U
      binPairs_mem hTU hT_sub_bp (souslin_tree_has_inj_aleph1 hT hTU)
  obtain ⟨hranW, hranSub, hranSz⟩ := ran_name_small hτW hτN hτsz
  have hU_ord_sz : HasInjectionIn W_κ (ran τ_T ∪ {r₀_raw}) (aleph1In W_κ) :=
    union_size_aleph1 hranW (singleton_mem (memT' (L₁.order hH_κ).P_mem hr₀_in)) hranSz
      (singleton_size_aleph1 (memT' (L₁.order hH_κ).P_mem hr₀_in))
  have hκ_lim : Limit (aleph2In N₁.carrier) :=
    h2_N.symm ▸ ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
        (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
      fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr
        ⟨_, isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
  have hH_κ_N : IsGeneric (L₁.hor hκ_N) H_κ := by
    have he : L₁.hor hκ_N = L₁.hor hκδ := by
      change (sd.chainAt hg).horPoset _ = (sd.chainAt hg).horPoset _; congr 1
    exact he.symm ▸ hH_κ
  have hord_eq_N : (L₁.order hH_κ_N).P = (L₁.order hH_κ).P := by
    have hh : ∀ {i₁ i₂ : ZFSet.{u}} (hi : i₁ = i₂) (h₁ : i₁ ∈ L₁.δ) (h₂ : i₂ ∈ L₁.δ)
        (g₁ : IsGeneric (L₁.hor h₁) H_κ) (g₂ : IsGeneric (L₁.hor h₂) H_κ),
        (L₁.order g₁).P = (L₁.order g₂).P := by
      intro i₁ i₂ hi h₁ h₂ g₁ g₂; subst hi; rfl
    exact hh h2_N hκ_N hκδ hH_κ_N hH_κ
  have hW_eq_N : (L₁.world hH_κ_N).carrier = W_κ := by
    have he : L₁.hor hκ_N = L₁.hor hκδ := by
      change (sd.chainAt hg).horPoset _ = (sd.chainAt hg).horPoset _; congr 1
    change genericExtension N₁.carrier (L₁.hor hκ_N).P H_κ =
      genericExtension N₁.carrier (L₁.hor hκδ).P H_κ
    rw [he]
  obtain ⟨i₁, hi₁_N, hU_ord_sub⟩ := exists_ord_cut_of_small_subset hκ_N hκ_lim
    hH_κ_N (by convert h1_W) (by convert h2_W)
    (hW_eq_N.symm ▸ union_mem hranW (singleton_mem (memT' (L₁.order hH_κ).P_mem hr₀_in)))
    (fun r hr ↦ hord_eq_N.symm ▸ (ZFSet.mem_union.mp hr).elim (fun h ↦ hranSub h)
      (fun h ↦ (ZFSet.mem_singleton.mp h) ▸ hr₀_in)) (by convert hU_ord_sz)
  have hi₁ : i₁ ∈ κ := h2_N ▸ hi₁_N
  have hS_ne : ∃ s, s ∈ S := by
    obtain ⟨t, ht⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left hT.2.1
    obtain ⟨c, r, hcr, _, _⟩ := mem_val.mp (hτVal.symm ▸ ht)
    obtain ⟨x, hxS, _, _, _⟩ := hτPairs _ hcr
    exact ⟨x, hxS⟩
  have hτ_ne : ∃ z, z ∈ τ_T := by
    obtain ⟨t, ht⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left hT.2.1
    obtain ⟨c, r, hcr, _, _⟩ := mem_val.mp (hτVal.symm ▸ ht)
    exact ⟨ZFSet.pair c r, hcr⟩
  have hτPairs₁ : ∀ z ∈ τ_T, ∃ x ∈ S,
      ∃ r ∈ (L₁.order ((L₁.cut (L₁.ord.mem_trans hi₁ hκδ) hκδ
        (isOrdinal_aleph2In.subset_of_mem hi₁)).generic hH_κ)).P,
      z = ZFSet.pair (check (L₁.order hH_κ).one x) r := fun z hz ↦ by
    obtain ⟨x, hxS, r, _, he⟩ := hτPairs z hz
    have hr_i₁ : r ∈ (L₁.order ((L₁.cut (L₁.ord.mem_trans hi₁ hκδ) hκδ
        (isOrdinal_aleph2In.subset_of_mem hi₁)).generic hH_κ)).P := by
      have h := hU_ord_sub (ZFSet.mem_union.mpr (.inl (mem_ran.mpr ⟨_, he ▸ hz⟩)))
      convert h
    exact ⟨x, hxS, r, hr_i₁, he⟩
  obtain ⟨i_star, hi_star, hi_star_δ, hi₁_le, hτ_star, hp₀_star⟩ :=
    descend_nice_tree_name sd hg hH_κ h1_W hi₁ hSW hSbp hSsz hS_ne hτW hτsz hτ_ne hτPairs₁ hp₀_in
  have hord_le : (L₁.order ((L₁.cut (L₁.ord.mem_trans hi₁ hκδ) hκδ
      (isOrdinal_aleph2In.subset_of_mem hi₁)).generic hH_κ)).P ⊆
      (L₁.order ((L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic
        hH_κ)).P := by
    let s := L₁.earlier hH_κ fun _ _ ↦ L₁.valid _
    have hκl : Limit κ := h2_N ▸ hκ_lim
    have h1s : s.order hi₁ = L₁.old hH_κ (L₁.ord.mem_trans hi₁ hκδ)
        (isOrdinal_aleph2In.subset_of_mem hi₁) :=
      record_inj (((s.code hi₁).symm.trans (L₁.previous_value (L₁.empty hH_κ) hi₁)).trans
        (L₁.old_live hH_κ _ _).code)
    have h2s : s.order hi_star = L₁.old hH_κ hi_star_δ (isOrdinal_aleph2In.subset_of_mem hi_star) :=
      record_inj (((s.code hi_star).symm.trans (L₁.previous_value (L₁.empty hH_κ) hi_star)).trans
        (L₁.old_live hH_κ _ _).code)
    intro r hr
    have hr1 : r ∈ (s.order hi₁).P := by
      rw [h1s, L₁.old_eq hH_κ (L₁.ord.mem_trans hi₁ hκδ) (isOrdinal_aleph2In.subset_of_mem hi₁)]
      exact hr
    have hr2 : r ∈ (s.order hi_star).P :=
      (s.chain hi₁ hi_star hi₁_le (s.order hi₁) (s.order hi_star)
        (s.code hi₁) (s.code hi_star)).sub hr1
    rw [h2s, L₁.old_eq hH_κ hi_star_δ (isOrdinal_aleph2In.subset_of_mem hi_star)] at hr2
    exact hr2
  have hτ_isN_star : IsName (L₁.order ((L₁.cut hi_star_δ hκδ
      (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ)).P τ_T :=
    isName_nice_of_subset (L₁.order _).one_mem_P fun z hz ↦ by
      obtain ⟨x, _, r, hr, he⟩ := hτPairs₁ z hz
      have hone_eq : (L₁.order hH_κ).one = (L₁.order ((L₁.cut hi_star_δ hκδ
          (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ)).one :=
        (L₁.live hH_κ).top.trans (L₁.live _).top.symm
      exact ⟨x, r, hord_le hr, hone_eq ▸ he⟩
  have hr₀_star : r₀_raw ∈ (L₁.order ((L₁.cut hi_star_δ hκδ
      (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ)).P :=
    hord_le (by
      have h := hU_ord_sub (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))
      convert h)
  exact ⟨i_star, hi_star, hi_star_δ, τ_T, hτ_star, hτ_isN_star, hτN, hτVal, hr₀_star, hp₀_star⟩

/-- Case 1 of final Souslin-tree elimination: if `T ∈ CaptureMarks.targets P_a`, then the
marking step at `insert a a` destroys `T`. -/
theorem case_marked_destroys {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}}
    (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {a : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier)
    {T : ZFSet.{u}}
    (hT_final : IsBinarySouslinTreeIn
      (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T)
    (hmark : ∀ (hJ_a : IsGeneric ((sd.toSource.layout hg).order
        (((sd.toSource.layout hg).cut ((sd.toSource.layout hg).ord.mem_trans ha
          (sd.toSource.last hg)) (sd.toSource.last hg)
          (isOrdinal_aleph2In.subset_of_mem ha)).generic hH_κ))
        (part ((sd.toSource.layout hg).old hH_κ ((sd.toSource.layout hg).ord.mem_trans ha
          (sd.toSource.last hg)) (isOrdinal_aleph2In.subset_of_mem ha)) J_κ)),
      let L₁ := sd.toSource.layout hg
      let hH_a := (L₁.cut (L₁.ord.mem_trans ha (sd.toSource.last hg)) (sd.toSource.last hg)
        (isOrdinal_aleph2In.subset_of_mem ha)).generic hH_κ
      let P_a := later (W := ((L₁.world hH_a).extend _ hJ_a).carrier) (L₁.patternsAt hH_a)
        (subset_genericExtension _ hJ_a.one_mem)
      T ∈ CaptureMarks.targets P_a) : False := by
  let L₁ := sd.toSource.layout hg
  let N₁ := M.extend _ hg
  let κ := aleph2In M.carrier
  let hκδ : κ ∈ L₁.δ := sd.toSource.last hg
  have haδ : a ∈ L₁.δ := L₁.ord.mem_trans ha hκδ
  have hsa : insert a a ∈ κ := isLimitOrdinal_aleph2In.2.2 a ha
  have hsaδ : insert a a ∈ L₁.δ := L₁.ord.mem_trans hsa hκδ
  have ha_sub : a ⊆ κ := isOrdinal_aleph2In.subset_of_mem ha
  have hsa_sub : insert a a ⊆ κ := isOrdinal_aleph2In.subset_of_mem hsa
  have h1_N : aleph1In N₁.carrier = aleph1In M.carrier := sd.toSource.first hg
  have h2_N : aleph2In N₁.carrier = κ := sd.toSource.second hg
  have hhor_ccc : HasCCC N₁.carrier (L₁.hor hκδ) := (sd.chainAt hg).hor_ccc hκδ
  have h1_W : aleph1In (L₁.world hH_κ).carrier = aleph1In N₁.carrier :=
    ccc_preserves_aleph1 _ hhor_ccc hH_κ
  have hord_cc : HasAleph2CC (L₁.world hH_κ).carrier (L₁.order hH_κ) :=
    layout_order_aleph2CC sd hg hX₁ hκδ (h2_N ▸ subset_rfl) hH_κ
  have hord_noNew : NoNewReals.NoNew (L₁.order hH_κ) :=
    noNew_of_quiet ((hX₁.preserved hκδ).quiet hH_κ)
  have h1_final : aleph1In (((L₁.world hH_κ).extend _ hJ_κ).carrier) =
      aleph1In (L₁.world hH_κ).carrier :=
    (omegaCovers_of_noNew_aleph2CC _ _ hord_noNew hord_cc hJ_κ).aleph1
  let hH_a := (L₁.cut haδ hκδ ha_sub).generic hH_κ
  let hH_sa := (L₁.cut hsaδ hκδ hsa_sub).generic hH_κ
  have h1_Wa : aleph1In (L₁.world hH_a).carrier = aleph1In N₁.carrier :=
    ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc haδ) hH_a
  have hκ_lim : Limit κ :=
    ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
        (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
     fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr
       ⟨_, isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
  let s := L₁.earlier hH_κ fun _ _ ↦ L₁.valid _
  have heκ : L₁.order hH_κ = s.result hκ_lim.1 (L₁.cut_mem hH_κ) :=
    record_inj ((L₁.live hH_κ).code.symm.trans
      (L₁.at_limit hH_κ hκ_lim fun _ _ ↦ L₁.valid _).code)
  have hs_old (j : ZFSet.{u}) (hj : j ∈ κ) :
      s.order hj = L₁.old hH_κ (L₁.ord.mem_trans hj hκδ) (isOrdinal_aleph2In.subset_of_mem hj) :=
    record_inj (((s.code hj).symm.trans (L₁.previous_value (L₁.empty hH_κ) hj)).trans
      (L₁.old_live hH_κ _ _).code)
  have hJ_sa_old : IsGeneric (L₁.old hH_κ hsaδ hsa_sub)
      (part (L₁.old hH_κ hsaδ hsa_sub) J_κ) := by
    have hc : Cut (L₁.old hH_κ hsaδ hsa_sub) (L₁.order hH_κ) := by
      rw [← hs_old (insert a a) hsa, heκ]; exact s.toResult hκ_lim.1 (L₁.cut_mem hH_κ) hsa
    exact hc.generic hJ_κ
  have hJ_sa : IsGeneric (L₁.order hH_sa) (part (L₁.old hH_κ hsaδ hsa_sub) J_κ) := by
    have hdown : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
        {hsub : W₁ ⊆ W₂} {P₁ : ForcingPoset W₁} {P₂ : ForcingPoset W₂} {J : Set ZFSet.{u}},
        P₂ = later P₁ hsub → IsGeneric P₂ (part P₂ J) → IsGeneric P₁ (part P₂ J) := by
      intro W₁ W₂ _ _ hs P₁ P₂ J heq hg; subst heq; exact CaptureMixed.generic_down hs hg
    exact hdown (L₁.old_eq hH_κ hsaδ hsa_sub) hJ_sa_old
  obtain ⟨R₁, hr₁⟩ :=
    L₁.total.uses (P := L₁.order hH_a) (L₁.live hH_a).top (L₁.patternsAt hH_a)
  have ha_le_sa : a ⊆ insert a a := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hpart_a : part (L₁.hor haδ) (part (L₁.hor hsaδ) H_κ) = part (L₁.hor haδ) H_κ := by
    ext p; simp only [mem_part]
    exact ⟨fun ⟨hp, hps⟩ ↦ ⟨hp, hps.2⟩,
      fun ⟨hp, hpH⟩ ↦ ⟨hp, (L₁.cut haδ hsaδ ha_le_sa).sub hp, hpH⟩⟩
  let hH_a' := (L₁.cut haδ hsaδ ha_le_sa).generic hH_sa
  have hR₁_eq : ∀ {S₁ S₂ : Set ZFSet.{u}} (hS : S₁ = S₂)
      (g₁ : IsGeneric (L₁.hor haδ) S₁) (g₂ : IsGeneric (L₁.hor haδ) S₂)
      (R : ForcedPosetData (L₁.world g₁) (L₁.order g₁)),
      Uses L₁.recipe (L₁.patternsAt g₁) R →
      ∃ R' : ForcedPosetData (L₁.world g₂) (L₁.order g₂),
        Uses L₁.recipe (L₁.patternsAt g₂) R' ∧
        record (L₁.presentAt (L₁.live g₁) R).poset =
          record (L₁.presentAt (L₁.live g₂) R').poset := by
    intro S₁ S₂ hS g₁ g₂ R hr; subst hS; exact ⟨R, hr, rfl⟩
  obtain ⟨R₁', hr₁', hpos_eq⟩ := hR₁_eq hpart_a.symm hH_a hH_a' R₁ hr₁
  have hsub_a_sa : (L₁.world hH_a).carrier ⊆ (L₁.world hH_sa).carrier := by
    have h := (L₁.cut haδ hsaδ ha_le_sa).extension (part (L₁.hor hsaδ) H_κ)
    rwa [hpart_a] at h
  have hnext : L₁.order hH_sa =
      later (W := (L₁.world hH_sa).carrier) (L₁.presentAt (L₁.live hH_a) R₁).poset hsub_a_sa := by
    have h1' := CaptureNoNew.next_eq hH_sa haδ ha_le_sa hH_a' hr₁'
    exact h1'.trans (record_inj (by dsimp only [later]; exact hpos_eq.symm))
  let t := L₁.presentAt (L₁.live hH_a) R₁
  let J_t := part (L₁.old hH_κ hsaδ hsa_sub) J_κ
  have hJ_t : IsGeneric t.poset J_t :=
    CaptureMixed.generic_down hsub_a_sa (by rwa [← hnext])
  let hJ_a := (CaptureLift.cut t (L₁.live hH_a).normal).generic hJ_t
  have hJ_a_eq : part (L₁.order hH_a) J_t = part (L₁.old hH_κ haδ ha_sub) J_κ := by
    ext p; simp only [mem_part]; constructor
    · rintro ⟨hp, hpJ⟩
      refine ⟨by rw [L₁.old_eq hH_κ haδ ha_sub]; exact hp, hpJ.2⟩
    · rintro ⟨hp, hpJ⟩
      have hp' : p ∈ (L₁.order hH_a).P := by
        rw [L₁.old_eq hH_κ haδ ha_sub] at hp; exact hp
      refine ⟨hp', ?_, hpJ⟩
      rw [L₁.old_eq hH_κ hsaδ hsa_sub, hnext]
      exact (CaptureLift.cut t (L₁.live hH_a).normal).sub hp'
  let K_m := secondFilter t J_t
  have hK_m : IsGeneric (R₁.eval hJ_a) K_m := CaptureMixed.second_generic t hJ_t hJ_a
  have hR_eval : R₁.eval hJ_a = CaptureMarks.marking
      (later (W := ((L₁.world hH_a).extend _ hJ_a).carrier) (L₁.patternsAt hH_a)
        (subset_genericExtension _ hJ_a.one_mem)) :=
    eval_marking (sd.recipe_eq hg ▸ hr₁) (L₁.live hH_a).top hJ_a
  have hK_m' : IsGeneric (CaptureMarks.marking
      (later (W := ((L₁.world hH_a).extend _ hJ_a).carrier) (L₁.patternsAt hH_a)
        (subset_genericExtension _ hJ_a.one_mem))) K_m := hR_eval ▸ hK_m
  let P_a := later (W := ((L₁.world hH_a).extend _ hJ_a).carrier) (L₁.patternsAt hH_a)
    (subset_genericExtension _ hJ_a.one_mem)
  have hPa_ccc : HasCCC ((L₁.world hH_a).extend _ hJ_a).carrier P_a :=
    (hX₁.preserved haδ).keeps hH_a _ hJ_a
  have hsound : CaptureMarks.Sound P_a (CaptureMarks.targets P_a) :=
    CaptureMarks.sound hPa_ccc
  have hext_sub : (((L₁.world hH_a).extend _ hJ_a).extend _ hK_m').carrier ⊆
      (((L₁.world hH_κ).extend _ hJ_κ).carrier) := by
    have h1 : (((L₁.world hH_a).extend _ hJ_a).extend _ hK_m').carrier =
        (((L₁.world hH_a).extend _ hJ_a).extend _ hK_m).carrier := by
      change genericExtension _ _ K_m = genericExtension _ _ K_m; rw [hR_eval]
    rw [h1]
    have h2 : (((L₁.world hH_a).extend _ hJ_a).extend _ hK_m).carrier =
        ((L₁.world hH_a).extend t.poset hJ_t).carrier :=
      (CaptureMixed.step_world t (L₁.live hH_a).normal hJ_t hJ_a).symm
    rw [h2]
    intro x hx
    have hsub_ext : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
        {hs : W₁ ⊆ W₂} {P₁ : ForcingPoset W₁} {P₂ : ForcingPoset W₂} {F : Set ZFSet.{u}},
        P₂ = later P₁ hs →
        genericExtension W₁ P₁.P F ⊆ genericExtension W₂ P₂.P F := by
      intro W₁ W₂ _ _ hs P₁ P₂ F heq; subst heq
      intro y ⟨τ, hτ, hy⟩; exact ⟨τ, hs hτ, hy⟩
    have hx' : x ∈ ((L₁.world hH_sa).extend (L₁.order hH_sa) hJ_sa).carrier :=
      hsub_ext hnext hx
    have hx'' : x ∈ ((L₁.world hH_κ).extend (L₁.old hH_κ hsaδ hsa_sub) hJ_sa_old).carrier :=
      hsub_ext (L₁.old_eq hH_κ hsaδ hsa_sub) hx'
    exact (by
      have hc : Cut (L₁.old hH_κ hsaδ hsa_sub) (L₁.order hH_κ) := by
        rw [← hs_old (insert a a) hsa, heκ]; exact s.toResult hκ_lim.1 (L₁.cut_mem hH_κ) hsa
      exact hc.extension J_κ hx'')
  have h1_eq : aleph1In (((L₁.world hH_κ).extend _ hJ_κ).carrier) =
      aleph1In ((L₁.world hH_a).extend _ hJ_a).carrier := by
    have h1a : aleph1In ((L₁.world hH_a).extend _ hJ_a).carrier =
        aleph1In (L₁.world hH_a).carrier :=
      ((hX₁.preserved haδ).quiet hH_a _ hJ_a).aleph1
    rw [h1_final, h1_W, h1a, h1_Wa]
  exact hsound.destroys hK_m' hext_sub h1_eq
    (by
      have hJ_a_eq' : part (L₁.order hH_a) J_t = part (L₁.old hH_κ haδ ha_sub) J_κ := hJ_a_eq
      have hcast : ∀ {G₁ G₂ : Set ZFSet.{u}} (he : G₁ = G₂)
          (g₁ : IsGeneric (L₁.order hH_a) G₁) (g₂ : IsGeneric (L₁.order hH_a) G₂),
          T ∈ CaptureMarks.targets
            (later (W := ((L₁.world hH_a).extend _ g₂).carrier) (L₁.patternsAt hH_a)
              (subset_genericExtension _ g₂.one_mem)) →
          T ∈ CaptureMarks.targets
            (later (W := ((L₁.world hH_a).extend _ g₁).carrier) (L₁.patternsAt hH_a)
              (subset_genericExtension _ g₁.one_mem)) := by
        intro G₁ G₂ he g₁ g₂ hm; subst he; exact hm
      exact hcast hJ_a_eq' hJ_a (hJ_a_eq' ▸ hJ_a) (hmark (hJ_a_eq' ▸ hJ_a))) hT_final

end TopologyByExample.Forcing.CaptureFinal
