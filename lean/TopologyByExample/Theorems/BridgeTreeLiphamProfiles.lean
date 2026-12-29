/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles

/-!
# Lipham-space profile theorems for ultrafilter bridge trees

An isolated point of the seed obstructs homogeneity of the tree. The separability,
category and dispersion results follow from the general bridge-tree bounds.

The six ZFC examples are `Corkscrew` ($T_3$),
`DeletedPlank` ($T_{3\frac12}$), `OrdinalSeed` ($T_4 \land \neg\mathrm{Para}$),
`Plank` ($T_4 \land \mathrm{Para}$), `BingH` ($T_6 \land \neg\mathrm{Para}$), and
`Point` ($T_6 \land \mathrm{Para}$).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. The shared bounds were
factored out by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.BiconnectedBridge
open TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.BiconnectedBridgeTree

section Generic

variable {B : Type*} [TopologicalSpace B]

/-- Descendant tube below `base b` whose depth-1 step lies in `lower D`. -/
private def openTube (b : B) (D : Set ℕ) : BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base b' => b' = b
  | .child w p =>
      (w = base b ∧ p.val ∈ BiconnectedBridge.lower D) ∨ (w ≠ base b ∧ openTube b D w)

private theorem isOpen_openTube {b : B} (hb : IsOpen ({b} : Set B)) {D : Set ℕ} (hD : D ∈ freeU) :
    IsOpen {x : BiconnectedBridgeTree B | openTube b D x} := by
  rw [isOpen_iff]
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
/-- Depth-1 row index of a node in `openTube b univ \ {base b}`. -/
private def tubeRow (b : B) : BiconnectedBridgeTree B → Option ℕ
  | .apex _ => none
  | .base _ => none
  | .child w p =>
      if w = base b then
        match p.val.val.2 with
        | .infty => none
        | .ofNat n => some n
      else tubeRow b w

omit [TopologicalSpace B] in
private theorem mem_openTube_iff_tubeRow {b : B} {D : Set ℕ} {x : BiconnectedBridgeTree B}
    (hx : x ≠ base b) :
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

/-- If `b : B` is isolated, then `base b` is not the limit of any sequence avoiding `base b`. -/
private theorem not_tendsto_base_of_isolated {b : B} (hb : IsOpen ({b} : Set B))
    (seq : ℕ → BiconnectedBridgeTree B) (hne : ∀ k, seq k ≠ base b) :
    ¬ Tendsto seq atTop (𝓝 (base b)) := by
  intro htend
  have hU_all : IsOpen {x : BiconnectedBridgeTree B | openTube b Set.univ x} :=
    isOpen_openTube hb Filter.univ_mem
  have hbase_mem : base b ∈ {x : BiconnectedBridgeTree B | openTube b Set.univ x} := rfl
  have hev_all : ∀ᶠ k in atTop, openTube b Set.univ (seq k) :=
    htend (hU_all.mem_nhds hbase_mem)
  obtain ⟨N₀, hN₀⟩ := Filter.eventually_atTop.mp hev_all
  -- Define row indices `r k` for `k ≥ N₀`.
  have hrow : ∀ k ≥ N₀, ∃ n : ℕ, tubeRow b (seq k) = some n := fun k hk ↦ by
    obtain ⟨n, _, hn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₀ k hk)
    exact ⟨n, hn⟩
  let r (k : ℕ) : ℕ := if hk : k ≥ N₀ then (hrow k hk).choose else 0
  have hr_eq : ∀ k ≥ N₀, tubeRow b (seq k) = some (r k) := fun k hk ↦ by
    simp only [r, dite_eq_left hk]
    exact (hrow k hk).choose_spec
  by_cases hfin : (r '' Set.Ici N₀).Finite
  · -- Only finitely many rows occur; omit them all using a cofinite set in `freeU`.
    let D : Set ℕ := (r '' Set.Ici N₀)ᶜ
    have hD : D ∈ freeU := mem_freeU_of_cofinite (by simpa [D] using hfin)
    have hev_D := htend ((isOpen_openTube hb hD).mem_nhds rfl)
    obtain ⟨N₁, hN₁⟩ := Filter.eventually_atTop.mp hev_D
    let k := max N₀ N₁
    have hk0 : k ≥ N₀ := le_max_left _ _
    have hk1 : k ≥ N₁ := le_max_right _ _
    obtain ⟨n, hnD, htn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₁ k hk1)
    rw [hr_eq k hk0] at htn
    cases htn
    exact hnD ⟨k, hk0, rfl⟩
  · -- Infinitely many rows occur; pick a strictly increasing subsequence and split even/odd.
    have hinf : ∀ M : ℕ, ∃ k ≥ N₀, M < r k := by
      intro M
      by_contra! hle
      apply hfin
      exact (Set.finite_Iic M).subset (by rintro _ ⟨k, hk, rfl⟩; exact hle k hk)
    let idx : ℕ → ℕ := Nat.rec (hinf 0).choose fun _ prev ↦ (hinf (r prev)).choose
    have hidx_ge : ∀ j, idx j ≥ N₀ := by
      intro j; cases j with
      | zero => exact (hinf 0).choose_spec.1
      | succ j => exact (hinf (r (idx j))).choose_spec.1
    have hidx_strict : ∀ j, r (idx j) < r (idx (j + 1)) := fun j ↦
      (hinf (r (idx j))).choose_spec.2
    have hr_inj : Function.Injective (fun j ↦ r (idx j)) :=
      (strictMono_nat_of_lt_succ hidx_strict).injective
    let evens : Set ℕ := {m | ∃ j, r (idx (2 * j)) = m}
    let odds : Set ℕ := {m | ∃ j, r (idx (2 * j + 1)) = m}
    have hdisj : Disjoint evens odds := by
      rw [Set.disjoint_left]
      rintro m ⟨j₁, rfl⟩ ⟨j₂, h2⟩
      have := hr_inj (a₁ := 2 * j₂ + 1) (a₂ := 2 * j₁) h2
      omega
    have hpick : ∃ A : Set ℕ, A ∉ freeU ∧ (∀ N, ∃ k ≥ N, k ≥ N₀ ∧ r k ∈ A) := by
      -- At least one of `evens` or `odds` is not in `freeU` since they are disjoint.
      have hidx_inj : Function.Injective idx := fun a b hab ↦ hr_inj (congrArg r hab)
      by_cases hev : evens ∈ freeU
      · refine ⟨odds, fun hodd ↦ ?_, fun N ↦ ?_⟩
        · obtain ⟨m, hm1, hm2⟩ := freeU.nonempty_of_mem (freeU.inter_mem hev hodd)
          exact Set.disjoint_left.mp hdisj hm1 hm2
        · have hinf_odd : (Set.range (fun j ↦ idx (2 * j + 1))).Infinite :=
            Set.infinite_range_of_injective (fun a b hab ↦ by
              have h := hidx_inj (a₁ := 2 * a + 1) (a₂ := 2 * b + 1) hab; omega)
          obtain ⟨k, ⟨j, rfl⟩, hkN⟩ :=
            (hinf_odd.sdiff (Set.finite_Iio N)).nonempty
          exact ⟨idx (2 * j + 1), Nat.le_of_not_lt hkN, hidx_ge (2 * j + 1), ⟨j, rfl⟩⟩
      · refine ⟨evens, hev, fun N ↦ ?_⟩
        have hinf_ev : (Set.range (fun j ↦ idx (2 * j))).Infinite :=
          Set.infinite_range_of_injective (fun a b hab ↦ by
            have h := hidx_inj (a₁ := 2 * a) (a₂ := 2 * b) hab; omega)
        obtain ⟨k, ⟨j, rfl⟩, hkN⟩ :=
          (hinf_ev.sdiff (Set.finite_Iio N)).nonempty
        exact ⟨idx (2 * j), Nat.le_of_not_lt hkN, hidx_ge (2 * j), ⟨j, rfl⟩⟩
    obtain ⟨A, hA_not, hA_freq⟩ := hpick
    have hAc : Aᶜ ∈ freeU := freeU.compl_mem_iff_notMem.mpr hA_not
    have hev_Ac := htend ((isOpen_openTube hb hAc).mem_nhds rfl)
    obtain ⟨N₁, hN₁⟩ := Filter.eventually_atTop.mp hev_Ac
    obtain ⟨k, hkN₁, hkN₀, hrkA⟩ := hA_freq N₁
    obtain ⟨n, hnAc, htn⟩ := (mem_openTube_iff_tubeRow (hne k)).mp (hN₁ k hkN₁)
    rw [hr_eq k hkN₀] at htn
    cases htn
    exact hnAc hrkA

/-- Whenever `B` has an isolated point `b`, `BiconnectedBridgeTree B` is not homogeneous:
`base b` is not the limit of any sequence avoiding `base b`, whereas `child (apex 0) ordZero`
is the limit of an injective sequence inside row `0` of `copy (apex 0)`. -/
theorem not_homogeneousSpace_of_isolated (b : B) (hb : IsOpen ({b} : Set B)) :
    ¬ HomogeneousSpace (BiconnectedBridgeTree B) := by
  intro hhom
  obtain ⟨h, hmap⟩ := hhom.out (child (apex 0) ordZero) (base b)
  -- Build a sequence in `Z` converging to `p = (someEndpoint, 0)` with heights `1 / (k + 5)`.
  let zSeq (k : ℕ) : Z :=
    ⟨(KnasterKuratowski.someEndpoint, 1 / ((k : ℝ) + 5)),
      KnasterKuratowski.someEndpoint_mem.1,
      ⟨by positivity, by
        have hkpos : (0 : ℝ) < (k : ℝ) + 5 := by positivity
        rw [div_lt_div_iff₀ hkpos two_pos]
        linarith⟩,
      iff_of_true KnasterKuratowski.someEndpoint_mem
        ⟨1 / ((k : ℚ) + 5), by push_cast; rfl⟩⟩
  have hz_tend : Tendsto zSeq atTop (𝓝 p) := by
    rw [tendsto_subtype_rng]
    change Tendsto (fun k : ℕ ↦ (KnasterKuratowski.someEndpoint, 1 / ((k : ℝ) + 5)))
      atTop (𝓝 (KnasterKuratowski.someEndpoint, (0 : ℝ)))
    refine tendsto_const_nhds.prodMk_nhds ?_
    have h1 : Tendsto (fun k : ℕ ↦ (k : ℝ) + 5) atTop atTop :=
      tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
    exact tendsto_const_nhds.div_atTop h1
  let sSeq (k : ℕ) : BiconnectedBridge.Space := slice 0 (zSeq k)
  have hs_tend : Tendsto sSeq atTop (𝓝 ordZero.val) :=
    (continuous_slice 0).continuousAt.tendsto.comp hz_tend
  let xSeq (k : ℕ) : BiconnectedBridgeTree B := copy (apex 0) (sSeq k)
  have hx_tend : Tendsto xSeq atTop (𝓝 (child (apex 0) ordZero)) := by
    have := (continuous_copy (B := B) (apex 0)).continuousAt.tendsto.comp hs_tend
    simpa only [xSeq, Function.comp_def, copy_ord] using this
  have hx_ne : ∀ k, xSeq k ≠ child (apex 0) ordZero := by
    intro k heq
    have hz_ne_q : zSeq k ≠ q := by
      intro hzq
      have h2 := congrArg (fun z : Z ↦ z.val.2) hzq
      change (1 : ℝ) / ((k : ℝ) + 5) = 1 / 4 at h2
      have hkpos : (0 : ℝ) < (k : ℝ) + 5 := by positivity
      have : (4 : ℝ) = (k : ℝ) + 5 := by
        field_simp at h2
        linarith
      linarith
    let ordk : BiconnectedBridge.Ord :=
      ⟨sSeq k,
        fun h ↦ UltrafilterNat.ofNat_ne_infty 0
          (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.2) h),
        fun _ h ↦ hz_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩
    have hck : xSeq k = child (apex 0) ordk := copy_ord (apex 0) ordk
    rw [hck] at heq
    have hord : ordk = ordZero := (BiconnectedBridgeTree.child.inj heq).2
    have h2 := congrArg (fun r : BiconnectedBridge.Ord ↦ r.val.val.1.val.2) hord
    change (1 : ℝ) / ((k : ℝ) + 5) = 0 at h2
    have hpos : (0 : ℝ) < (1 : ℝ) / ((k : ℝ) + 5) := by positivity
    linarith
  have hfx_tend : Tendsto (fun k ↦ h (xSeq k)) atTop (𝓝 (base b)) := by
    rw [← hmap]
    exact h.continuous.continuousAt.tendsto.comp hx_tend
  have hfx_ne : ∀ k, h (xSeq k) ≠ base b := fun k heq ↦
    hx_ne k (h.injective (heq.trans hmap.symm))
  exact not_tendsto_base_of_isolated hb (fun k ↦ h (xSeq k)) hfx_ne hfx_tend

/-- Whenever `B` is nonempty and scattered, it has an isolated point, so `BiconnectedBridgeTree B`
is not homogeneous. -/
theorem not_homogeneousSpace_of_scattered [Nonempty B] [ScatteredSpace B] :
    ¬ HomogeneousSpace (BiconnectedBridgeTree B) := by
  obtain ⟨b, -, U, hU, hUsub⟩ :=
    scatteredSpace_iff_exists_isolated.mp (inferInstance : ScatteredSpace B)
      Set.univ Set.univ_nonempty
  have hb : IsOpen ({b} : Set B) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rw [mem_singleton_iff] at hx
    subst hx
    exact mem_of_superset hU (by simpa only [inter_univ] using hUsub)
  exact not_homogeneousSpace_of_isolated b hb

end Generic

end TopologyByExample.BiconnectedBridgeTree

namespace TopologyByExample.BridgeProfiles

open TopologyByExample.BiconnectedBridgeTree

/-! ### Instantiations for the six ZFC Lipham-space strata -/

private theorem isOpen_singleton_zero_omegaOne : IsOpen ({(⊥ : OmegaOne)} : Set OmegaOne) := by
  have heq : ({(⊥ : OmegaOne)} : Set OmegaOne) = Set.Iio (Order.succ (⊥ : OmegaOne)) := by
    ext x
    simp only [Set.mem_singleton_iff, Set.mem_Iio, Order.lt_succ_iff, le_bot_iff]
  rw [heq]
  exact isOpen_Iio

private theorem isOpen_singleton_plankZero :
    IsOpen ({(((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ))} :
      Set (OnePoint OmegaOne × OnePoint ℕ)) := by
  have h1 : IsOpen ({((⊥ : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) := by
    simpa only [Set.image_singleton] using
      (OnePoint.isOpenEmbedding_coe (X := OmegaOne)).isOpenMap
        ({(⊥ : OmegaOne)} : Set OmegaOne) isOpen_singleton_zero_omegaOne
  have h2 : IsOpen ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    simpa only [Set.image_singleton] using
      (OnePoint.isOpenEmbedding_coe (X := ℕ)).isOpenMap ({(0 : ℕ)} : Set ℕ) (isOpen_discrete _)
  rw [← Set.singleton_prod_singleton]
  exact h1.prod h2

namespace Corkscrew

/-- The bridge tree over the Tychonoff corkscrew is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Corkscrew :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over the Tychonoff corkscrew is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Corkscrew :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over the Tychonoff corkscrew is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Corkscrew :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over the Tychonoff corkscrew is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace Corkscrew := by
  let : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  exact BiconnectedBridgeTree.not_homogeneousSpace_of_scattered

end Corkscrew

namespace DeletedPlank

/-- The bridge tree over the deleted Tychonoff plank is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology DeletedPlank :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over the deleted Tychonoff plank is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace DeletedPlank :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over the deleted Tychonoff plank is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace DeletedPlank :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over the deleted Tychonoff plank is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace DeletedPlank := by
  let b : DeletedTychonoffPlank :=
    ⟨(((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)),
      fun h ↦ OnePoint.coe_ne_infty (⊥ : OmegaOne) (congrArg Prod.fst h)⟩
  have hb : IsOpen ({b} : Set DeletedTychonoffPlank) := by
    have heq : ({b} : Set DeletedTychonoffPlank) =
        Subtype.val ⁻¹' {(((⊥ : OmegaOne) : OnePoint OmegaOne),
          ((0 : ℕ) : OnePoint ℕ))} := by
      ext x
      simp only [mem_singleton_iff, Subtype.ext_iff, mem_preimage, b]
    rw [heq]
    exact isOpen_singleton_plankZero.preimage continuous_subtypeVal
  exact BiconnectedBridgeTree.not_homogeneousSpace_of_isolated b hb

end DeletedPlank

namespace OrdinalSeed

/-- The bridge tree over `ω₁` is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology OrdinalSeed :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over `ω₁` is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over `ω₁` is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over `ω₁` is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace OrdinalSeed :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated ⊥ isOpen_singleton_zero_omegaOne

end OrdinalSeed

namespace Plank

/-- The bridge tree over the compact Tychonoff plank is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Plank :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over the compact Tychonoff plank is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Plank :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over the compact Tychonoff plank is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Plank :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over the compact Tychonoff plank is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace Plank :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated
    (((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)) isOpen_singleton_plankZero

end Plank

namespace BingH

/-- The bridge tree over Bing's Example H is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology BingH :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over Bing's Example H is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace BingH :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over Bing's Example H is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace BingH :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over Bing's Example H is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace BingH :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated
    (BingExampleH.liftBinary ∅ 0)
    (BingExampleH.isOpen_singleton_of_not_principal (BingExampleH.liftBinary_not_principal ∅ 0))

end BingH

namespace Point

/-- The bridge tree over a point is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Point :=
  BiconnectedBridgeTree.not_firstCountableTopology

/-- The bridge tree over a point is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Point :=
  BiconnectedBridgeTree.not_separableSpace

/-- The bridge tree over a point is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Point :=
  BiconnectedBridgeTree.not_baireSpace

/-- The bridge tree over a point is not homogeneous. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace Point :=
  BiconnectedBridgeTree.not_homogeneousSpace_of_isolated () (isOpen_discrete _)

end Point

end TopologyByExample.BridgeProfiles
