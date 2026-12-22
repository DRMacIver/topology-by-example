/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinProductPengWu
public import TopologyByExample.Theorems.BridgeTreeLiphamProfiles

/-!
# Non-homogeneity and category failures for thin bridge trees and rim products

* `thinBridgeTree_not_homogeneousSpace`: `ThinBridgeTree.Thin` is not homogeneous because its
  initial point `base ()` is not the limit of any sequence avoiding `base ()`, whereas the space
  is not sequentially discrete.
* `thinRim_not_baireSpace` and `thinRim_not_homogeneousSpace`: in `ThinRim.Thin`, the complement
  of the closed base copy `range base` is a nonempty open meagre subset (every finite-depth layer
  is closed and nowhere dense there), while the whole space is Lindelöf and of second category.
* `thinProductPengWu_baire_not_baireSpace` and `thinProductPengWu_baire_not_homogeneousSpace`:
  pulling the nonempty open meagre subset of `ThinRim.Thin` back along the open continuous
  projection `PortProduct.proj` gives a nonempty open meagre subset of `ThinProductPengWu.Baire`,
  which is Lindelöf and of second category.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.BiconnectedBridge TopologyByExample.UltrafilterCorkscrew
open TopologyByExample.BiconnectedBridgeTree

namespace TopologyByExample.ThinProductHomogeneity

/-! ### Non-homogeneity of Lindelöf second-category spaces with a nonempty open meagre set -/

/-- A Lindelöf space of second category that contains a nonempty open meagre subset is not
homogeneous. -/
theorem not_homogeneousSpace_of_open_meagre {X : Type*} [TopologicalSpace X]
    [LindelofSpace X] (hsec : ¬ IsMeagre (univ : Set X))
    {V : Set X} (hVo : IsOpen V) (hVne : V.Nonempty) (hVm : IsMeagre V) :
    ¬ HomogeneousSpace X := by
  intro hHom
  obtain ⟨v₀, hv₀⟩ := hVne
  choose f hf using fun x : X ↦ hHom.out v₀ x
  have hcov : (univ : Set X) ⊆ ⋃ x : X, f x '' V := fun x _ ↦
    mem_iUnion.mpr ⟨x, v₀, hv₀, hf x⟩
  obtain ⟨I, hIc, hIcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun x : X ↦ f x '' V) (fun x ↦ (f x).isOpenMap _ hVo) hcov
  have hmeagre_img (x : X) : IsMeagre (f x '' V) := by
    have hpre : f x '' V = (f x).symm ⁻¹' V := (f x).image_eq_preimage_symm V
    rw [hpre]
    exact hVm.preimage_of_isOpenMap (f x).symm.continuous (f x).symm.isOpenMap
  exact hsec ((isMeagre_biUnion hIc fun x _ ↦ hmeagre_img x).mono hIcov)

/-! ### Non-homogeneity of `ThinBridgeTree.Thin` via isolated-base open tubes -/

private def openTube {B : Type} (b : B) (D : Set ℕ) : BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base b' => b' = b
  | .child w p =>
      (w = base b ∧ p.val ∈ BiconnectedBridge.lower D) ∨ (w ≠ base b ∧ openTube b D w)

private theorem isOpen_openTube {B : Type} [TopologicalSpace B] {b : B}
    (hb : IsOpen ({b} : Set B)) {D : Set ℕ} (hD : D ∈ freeU) :
    IsOpen {x : BiconnectedBridgeTree B | openTube b D x} := by
  rw [BiconnectedBridgeTree.isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} = {b} := by
      ext b'; simp only [preimage_ofPred_eq, openTube, ofPred_eq_eq_singleton, mem_singleton_iff]
    rw [this]
    exact hb
  · by_cases hwb : w = base b
    · subst hwb
      have heq : copy (base b) ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} =
          BiconnectedBridge.lower D := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, openTube, neg_mem_lower]
        · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, openTube, topPt_notMem_lower]
        · simp only [preimage_ofPred_eq, ne_eq, mem_ofPred_eq, copy_ord, openTube, true_and,
            not_true_eq_false, and_true, or_false]
      rw [heq]
      exact isOpen_lower hD
    · by_cases hw : openTube b D w
      · have heq : copy w ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} =
            (Set.range topPt)ᶜ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, hw, mem_compl_iff, mem_range,
              topPt_ne_neg, exists_const, not_false_eq_true]
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, openTube, mem_compl_iff,
              mem_range, exists_apply_eq_apply, not_true_eq_false]
          · simp only [mem_preimage, mem_ofPred_eq, copy_ord, openTube, hwb, false_and, false_or,
              hw, mem_compl_iff, mem_range]
            exact iff_of_true ⟨hwb, trivial⟩ fun ⟨n, hn⟩ ↦ p.property.2 n hn.symm
        rw [heq]
        have hcl : IsClosed (Set.range topPt) := by
          simpa only [Set.image_univ] using isClosed_topPts Set.univ
        exact hcl.isOpen_compl
      · have heq : copy w ⁻¹' {x : BiconnectedBridgeTree B | openTube b D x} = ∅ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_neg, hw, mem_empty_iff_false]
          · simp only [preimage_ofPred_eq, mem_ofPred_eq, copy_topPt, openTube, mem_empty_iff_false]
          · simp only [preimage_ofPred_eq, ne_eq, mem_ofPred_eq, copy_ord, openTube, hwb,
              false_and, not_false_eq_true, hw, and_false, or_self, mem_empty_iff_false]
        rw [heq]
        exact isOpen_empty

open Classical in
private def tubeRow {B : Type} (b : B) : BiconnectedBridgeTree B → Option ℕ
  | .apex _ => none
  | .base _ => none
  | .child w p =>
      if w = base b then
        match p.val.val.2 with
        | .infty => none
        | .ofNat n => some n
      else tubeRow b w

private theorem mem_openTube_iff_tubeRow {B : Type} {b : B} {D : Set ℕ}
    {x : BiconnectedBridgeTree B} (hx : x ≠ base b) :
    openTube b D x ↔ ∃ n ∈ D, tubeRow b x = some n := by
  induction x with
  | apex _ => simp only [openTube, tubeRow, reduceCtorEq, and_false, exists_const]
  | base b' =>
    have hne : b' ≠ b := fun h ↦ hx (congrArg base h)
    simp only [openTube, hne, tubeRow, reduceCtorEq, and_false, exists_const]
  | child w p ih =>
    by_cases hwb : w = base b
    · subst hwb
      simp only [openTube, ne_eq, not_true_eq_false, false_and, or_false, true_and, tubeRow,
        ↓reduceIte]
      rcases eq_neg_or_slice p.val with hneg | ⟨n, z, hslice⟩
      · exact (p.property.1 hneg).elim
      · have h2 : p.val.val.2 = UltrafilterNat.ofNat n := by rw [hslice]; rfl
        rw [h2]
        constructor
        · intro hlow
          have hkeep := hlow.1
          rw [hslice] at hkeep
          exact ⟨n, hkeep, rfl⟩
        · rintro ⟨m, hmD, hmn⟩
          cases hmn
          refine ⟨?_, fun ⟨i, _, hi⟩ ↦ p.property.2 i hi.symm⟩
          rw [hslice]
          exact hmD
    · simp only [openTube, hwb, ne_eq, false_and, false_or, not_false_eq_true, true_and, tubeRow,
        ↓reduceIte]
      exact ih hwb

private theorem not_tendsto_base_of_isolated {B : Type} [TopologicalSpace B] {b : B}
    (hb : IsOpen ({b} : Set B))
    (seq : ℕ → BiconnectedBridgeTree B) (hne : ∀ k, seq k ≠ base b) :
    ¬ Tendsto seq atTop (𝓝 (base b)) := by
  intro htend
  have hU_all : IsOpen {x : BiconnectedBridgeTree B | openTube b Set.univ x} :=
    isOpen_openTube hb Filter.univ_mem
  have hev_all : ∀ᶠ k in atTop, openTube b Set.univ (seq k) :=
    htend (hU_all.mem_nhds rfl)
  obtain ⟨N₀, hN₀⟩ := Filter.eventually_atTop.mp hev_all
  have hrow : ∀ k ≥ N₀, ∃ n : ℕ, tubeRow b (seq k) = some n := fun k hk ↦ by
    obtain ⟨n, _, hn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₀ k hk)
    exact ⟨n, hn⟩
  let r (k : ℕ) : ℕ := if hk : k ≥ N₀ then (hrow k hk).choose else 0
  have hr_eq : ∀ k ≥ N₀, tubeRow b (seq k) = some (r k) := fun k hk ↦ by
    simp only [r, dite_eq_left hk]
    exact (hrow k hk).choose_spec
  by_cases hfin : (r '' Set.Ici N₀).Finite
  · let D : Set ℕ := (r '' Set.Ici N₀)ᶜ
    have hD : D ∈ freeU := mem_freeU_of_cofinite (by simpa [D] using hfin)
    obtain ⟨N₁, hN₁⟩ := Filter.eventually_atTop.mp (htend ((isOpen_openTube hb hD).mem_nhds rfl))
    let k := max N₀ N₁
    obtain ⟨n, hnD, htn⟩ :=
      (mem_openTube_iff_tubeRow (hne k)).mp (hN₁ k (le_max_right _ _))
    rw [hr_eq k (le_max_left _ _)] at htn
    cases htn
    exact hnD ⟨k, le_max_left N₀ N₁, rfl⟩
  · have hinf : ∀ M : ℕ, ∃ k ≥ N₀, M < r k := by
      intro M
      by_contra! hle
      exact hfin ((Set.finite_Iic M).subset (by rintro _ ⟨k, hk, rfl⟩; exact hle k hk))
    let idx : ℕ → ℕ := Nat.rec (hinf 0).choose fun _ prev ↦ (hinf (r prev)).choose
    have hidx_ge : ∀ j, idx j ≥ N₀ := fun j ↦ by
      cases j with
      | zero => exact (hinf 0).choose_spec.1
      | succ j => exact (hinf (r (idx j))).choose_spec.1
    have hidx_strict : ∀ j, r (idx j) < r (idx (j + 1)) := fun j ↦
      (hinf (r (idx j))).choose_spec.2
    have hr_inj : Function.Injective (fun j ↦ r (idx j)) :=
      (strictMono_nat_of_lt_succ hidx_strict).injective
    have hidx_inj : Function.Injective idx := fun a b hab ↦ hr_inj (congrArg r hab)
    let evens : Set ℕ := {m | ∃ j, r (idx (2 * j)) = m}
    let odds : Set ℕ := {m | ∃ j, r (idx (2 * j + 1)) = m}
    have hdisj : Disjoint evens odds := by
      rw [Set.disjoint_left]
      rintro m ⟨j₁, rfl⟩ ⟨j₂, h2⟩
      have := hr_inj (a₁ := 2 * j₂ + 1) (a₂ := 2 * j₁) h2
      omega
    have hpick : ∃ A : Set ℕ, A ∉ freeU ∧ (∀ N, ∃ k ≥ N, k ≥ N₀ ∧ r k ∈ A) := by
      by_cases hev : evens ∈ freeU
      · refine ⟨odds, fun hodd ↦ ?_, fun N ↦ ?_⟩
        · obtain ⟨m, hm1, hm2⟩ := freeU.nonempty_of_mem (freeU.inter_mem hev hodd)
          exact Set.disjoint_left.mp hdisj hm1 hm2
        · have hinf_odd : (Set.range (fun j ↦ idx (2 * j + 1))).Infinite :=
            Set.infinite_range_of_injective (fun a b hab ↦ by
              have h := hidx_inj (a₁ := 2 * a + 1) (a₂ := 2 * b + 1) hab; omega)
          obtain ⟨k, ⟨j, rfl⟩, hkN⟩ := (hinf_odd.sdiff (Set.finite_Iio N)).nonempty
          exact ⟨idx (2 * j + 1), Nat.le_of_not_lt hkN, hidx_ge (2 * j + 1), ⟨j, rfl⟩⟩
      · refine ⟨evens, hev, fun N ↦ ?_⟩
        have hinf_ev : (Set.range (fun j ↦ idx (2 * j))).Infinite :=
          Set.infinite_range_of_injective (fun a b hab ↦ by
            have h := hidx_inj (a₁ := 2 * a) (a₂ := 2 * b) hab; omega)
        obtain ⟨k, ⟨j, rfl⟩, hkN⟩ := (hinf_ev.sdiff (Set.finite_Iio N)).nonempty
        exact ⟨idx (2 * j), Nat.le_of_not_lt hkN, hidx_ge (2 * j), ⟨j, rfl⟩⟩
    obtain ⟨A, hA_not, hA_freq⟩ := hpick
    have hAc : Aᶜ ∈ freeU := freeU.compl_mem_iff_notMem.mpr hA_not
    obtain ⟨N₁, hN₁⟩ := Filter.eventually_atTop.mp (htend ((isOpen_openTube hb hAc).mem_nhds rfl))
    obtain ⟨k, hkN₁, hkN₀, hrkA⟩ := hA_freq N₁
    obtain ⟨n, hnAc, htn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₁ k hkN₁)
    rw [hr_eq k hkN₀] at htn
    cases htn
    exact hnAc hrkA

/-- `ThinBridgeTree.Thin` is not homogeneous: `base ()` is not the limit of any sequence
avoiding `base ()`, whereas the space is not sequentially discrete. -/
theorem thinBridgeTree_not_homogeneousSpace : ¬ HomogeneousSpace ThinBridgeTree.Thin := by
  intro hHom
  have hnsd : ¬ ∀ (u : ℕ → ThinBridgeTree.Thin) (x : ThinBridgeTree.Thin),
      Tendsto u atTop (𝓝 x) → ∀ᶠ k in atTop, u k = x := fun h ↦
    ThinBridgeTree.notSD ⟨h⟩
  push Not at hnsd
  obtain ⟨u, x, htend, hnot_ev⟩ := hnsd
  let b₀ : ThinBridgeTree.Thin :=
    ⟨base (), mem_iUnion₂.mpr ⟨base (), ⟨(Sum.inl (), []), rfl⟩, ⟨neg, copy_neg _⟩⟩⟩
  obtain ⟨h, hxb⟩ := hHom.out x b₀
  -- Extract a subsequence avoiding `x`.
  have hinf : ∀ N, ∃ k ≥ N, u k ≠ x := by
    intro N
    by_contra! hall
    exact hnot_ev (Filter.eventually_atTop.mpr ⟨N, fun k hk hne ↦ hne (hall k hk)⟩)
  let sub : ℕ → ℕ := Nat.rec (hinf 0).choose fun _ prev ↦ (hinf (prev + 1)).choose
  have hsub_mono : StrictMono sub := strictMono_nat_of_lt_succ fun n ↦
    Nat.lt_of_succ_le (hinf (sub n + 1)).choose_spec.1
  have hsub_ne : ∀ n, u (sub n) ≠ x := fun n ↦ by
    cases n with
    | zero => exact (hinf 0).choose_spec.2
    | succ n => exact (hinf (sub n + 1)).choose_spec.2
  have hseq_tend : Tendsto (fun n ↦ (h (u (sub n))).val) atTop (𝓝 (base ())) := by
    have ht1 : Tendsto (fun n ↦ u (sub n)) atTop (𝓝 x) :=
      htend.comp hsub_mono.tendsto_atTop
    have ht2 : Tendsto (fun n ↦ h (u (sub n))) atTop (𝓝 b₀) :=
      hxb ▸ (h.continuous.continuousAt.tendsto.comp ht1)
    exact continuous_subtypeVal.continuousAt.tendsto.comp ht2
  have hseq_ne : ∀ n, (h (u (sub n))).val ≠ base () := fun n heq ↦
    hsub_ne n (h.injective ((Subtype.ext heq).trans hxb.symm))
  exact not_tendsto_base_of_isolated (isOpen_discrete _) _ hseq_ne hseq_tend

/-! ### Non-Baire and non-homogeneity of `ThinRim.Thin` and `ThinProductPengWu.Baire` -/

private theorem closedDepth_rim (n : ℕ) : IsClosed {x : ThinRim.T | x.depth ≤ n} := by
  rw [BiconnectedBridgeTree.isClosed_iff]
  refine ⟨by simp [preimage, depth], fun w ↦ ?_⟩
  by_cases h : w.depth + 1 ≤ n
  · have he : copy w ⁻¹' {x : ThinRim.T | x.depth ≤ n} = Set.univ := by
      apply eq_univ_of_forall
      intro x
      rcases bridge_cases x with rfl | ⟨i, rfl⟩ | ⟨u, rfl⟩
      · rw [mem_preimage, copy_neg]; exact (Nat.le_succ _).trans h
      · rw [mem_preimage, copy_topPt]; exact Nat.zero_le _
      · rw [mem_preimage, copy_ord]; exact h
    rw [he]
    exact isClosed_univ
  · apply isClosed_of_subset_ports
    intro x hx
    rcases bridge_cases x with rfl | ⟨i, rfl⟩ | ⟨u, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (mem_range_self _)
    · rw [mem_preimage, copy_ord] at hx
      exact (h hx).elim

private theorem approx_rim : ThinRim.forest ⊆ closure ThinRim.parents := by
  intro x hx
  obtain ⟨w, hw, z, rfl⟩ := mem_iUnion₂.mp hx
  refine closure_mono ?_ (image_closure_subset_closure_image (continuous_copy w)
    (mem_image_of_mem _ (denseRange_denseSeq _ z)))
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  obtain ⟨⟨a, l⟩, rfl⟩ := hw
  exact ⟨(a, l ++ [n]), by simp [List.foldl_append, ThinRim.step]⟩

private theorem high_rim (U : Set ThinRim.T) (ho : IsOpen U) (x : ThinRim.T)
    (hx : x ∈ ThinRim.forest) (hu : x ∈ U) (n : ℕ) :
    ∃ y ∈ U, y ∈ ThinRim.forest ∧ n ≤ y.depth := by
  induction n with
  | zero => exact ⟨x, hu, hx, Nat.zero_le _⟩
  | succ n ih =>
    obtain ⟨y, hy, hc, hn⟩ := ih
    have hl : IsOpen {w : ThinRim.T | n ≤ depth w} := by
      cases n with
      | zero => simp
      | succ m =>
        convert (closedDepth_rim m).isOpen_compl using 1
        ext; simp
    obtain ⟨z, ⟨hz, hm⟩, hp⟩ := mem_closure_iff.mp (approx_rim hc) _ (ho.inter hl) ⟨hy, hn⟩
    obtain ⟨r, hr, _⟩ := exists_child_in_open_sdiff ho hz isClosed_empty (notMem_empty neg)
    exact ⟨child z r, hr,
      copy_ord z r ▸ mem_iUnion₂.mpr ⟨z, hp, mem_range_self r.val⟩,
      Nat.succ_le_succ hm⟩

/-- The open complement of `range base` inside `ThinRim.Thin`. -/
private def rimForestOpen : Set ThinRim.Thin :=
  Subtype.val ⁻¹' (range (base (B := Z)))ᶜ

private theorem isOpen_rimForestOpen : IsOpen rimForestOpen :=
  isClosedEmbedding_base.isClosed_range.isOpen_compl.preimage continuous_subtypeVal

private theorem nonempty_rimForestOpen : rimForestOpen.Nonempty :=
  ⟨⟨apex 0, Or.inl (mem_iUnion₂.mpr ⟨apex 0, ⟨(Sum.inr 0, []), rfl⟩, ⟨neg, copy_neg _⟩⟩)⟩,
    fun ⟨_, hb⟩ ↦ by cases hb⟩

private theorem isMeagre_rimForestOpen : IsMeagre rimForestOpen := by
  let A (n : ℕ) : Set ThinRim.Thin := {x : ThinRim.Thin | x.val.depth ≤ n} ∩ rimForestOpen
  have hnd (n : ℕ) : IsNowhereDense (A n) := by
    have hcl_sub : closure (A n) ⊆ {x : ThinRim.Thin | x.val.depth ≤ n} :=
      closure_minimal inter_subset_left ((closedDepth_rim n).preimage continuous_subtypeVal)
    rw [IsNowhereDense]
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    -- `x ∈ interior (closure (A n))` and `A n ⊆ rimForestOpen`, so `x ∈ closure rimForestOpen`?
    -- Better: `interior (closure (A n)) ∩ rimForestOpen` is open and nonempty!
    have hx_cl : x ∈ closure (A n) := interior_subset hx
    obtain ⟨y, hyint, hyA⟩ := mem_closure_iff.mp hx_cl _ isOpen_interior hx
    -- Now `y ∈ rimForestOpen` and `y ∈ interior (closure (A n))`!
    let W : Set ThinRim.Thin := interior (closure (A n)) ∩ rimForestOpen
    have hWo : IsOpen W := isOpen_interior.inter isOpen_rimForestOpen
    obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hWo
    have hyU : y.val ∈ U := by
      have hyW : y ∈ Subtype.val ⁻¹' U := he ▸ ⟨hyint, hyA.2⟩
      exact hyW
    have hyF : y.val ∈ ThinRim.forest := y.property.resolve_right hyA.2
    obtain ⟨w, hwU, hwF, hwdepth⟩ := high_rim U hu y.val hyF hyU (n + 1)
    have hwW : (⟨w, Or.inl hwF⟩ : ThinRim.Thin) ∈ W := by rw [← he]; exact hwU
    exact Nat.not_succ_le_self n (hwdepth.trans (hcl_sub (interior_subset hwW.1)))
  exact (isMeagre_iUnion fun n ↦ (hnd n).isMeagre).mono fun x hx ↦
    mem_iUnion.mpr ⟨x.val.depth, show x ∈ A x.val.depth from ⟨Nat.le_refl _, hx⟩⟩

/-- `ThinRim.Thin` is not a Baire space: the complement of `range base` is a nonempty open
meagre subset. -/
theorem thinRim_not_baireSpace : ¬ BaireSpace ThinRim.Thin := fun _ ↦
  not_isMeagre_of_isOpen isOpen_rimForestOpen nonempty_rimForestOpen isMeagre_rimForestOpen

/-- `ThinRim.Thin` is not homogeneous: it is Lindelöf and of second category, yet contains a
nonempty open meagre subset. -/
theorem thinRim_not_homogeneousSpace : ¬ HomogeneousSpace ThinRim.Thin :=
  not_homogeneousSpace_of_open_meagre ThinRim.second
    isOpen_rimForestOpen nonempty_rimForestOpen isMeagre_rimForestOpen

/-- `ThinProductPengWu.Baire` is not a Baire space: pulling back `rimForestOpen` along the open
continuous projection `PortProduct.proj` yields a nonempty open meagre subset. -/
theorem thinProductPengWu_baire_not_baireSpace : ¬ BaireSpace ThinProductPengWu.Baire := by
  intro _
  let proj := PortProduct.proj (ThinProduct.ports ThinRim.carrier) ThinProductPengWu.PengWuPlus
  let V : Set ThinProductPengWu.Baire := proj ⁻¹' rimForestOpen
  have hVo : IsOpen V := isOpen_rimForestOpen.preimage (PortProduct.cont_proj _ _)
  have hVne : V.Nonempty := by
    obtain ⟨y, hy⟩ := nonempty_rimForestOpen
    refine ⟨PortProduct.copy _ _ (Sum.inr ()) y, ?_⟩
    dsimp only [V, proj]
    rw [mem_preimage, PortProduct.proj_copy]
    exact hy
  have hVm : IsMeagre V :=
    isMeagre_rimForestOpen.preimage_of_isOpenMap
      (PortProduct.cont_proj _ _) (PortProduct.open_proj _ _)
  exact not_isMeagre_of_isOpen hVo hVne hVm

/-- `ThinProductPengWu.Baire` is not homogeneous: it is Lindelöf and of second category, yet
contains a nonempty open meagre subset. -/
theorem thinProductPengWu_baire_not_homogeneousSpace :
    ¬ HomogeneousSpace ThinProductPengWu.Baire := by
  have : LindelofSpace ThinProductPengWu.Baire :=
    have := ThinProductPengWu.baire_hereditarilyLindelof; inferInstance
  let proj := PortProduct.proj (ThinProduct.ports ThinRim.carrier) ThinProductPengWu.PengWuPlus
  let V : Set ThinProductPengWu.Baire := proj ⁻¹' rimForestOpen
  have hVo : IsOpen V := isOpen_rimForestOpen.preimage (PortProduct.cont_proj _ _)
  have hVne : V.Nonempty := by
    obtain ⟨y, hy⟩ := nonempty_rimForestOpen
    refine ⟨PortProduct.copy _ _ (Sum.inr ()) y, ?_⟩
    dsimp only [V, proj]
    rw [mem_preimage, PortProduct.proj_copy]
    exact hy
  have hVm : IsMeagre V :=
    isMeagre_rimForestOpen.preimage_of_isOpenMap
      (PortProduct.cont_proj _ _) (PortProduct.open_proj _ _)
  exact not_homogeneousSpace_of_open_meagre ThinProductPengWu.baire_not_meagre hVo hVne hVm

end TopologyByExample.ThinProductHomogeneity
