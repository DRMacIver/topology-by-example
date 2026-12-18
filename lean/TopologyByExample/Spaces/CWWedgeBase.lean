/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.Reduce
public import TopologyByExample.Spaces.BouquetCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# 1-dimensional CW-complex wedge landmarks: bouquets of circles and the tadpole

This file constructs four connected 1-dimensional non-simply-connected CW-complex landmarks and
establishes their complete profiles across the connected CW-complexes study:

1. **`FigureEight` (`Bouquet Bool`, $S^1 \vee S^1$)**: compact, separable, 1-dimensional,
   aspherical CW-complex with non-abelian finitely generated torsion-free fundamental group $F_2$,
   not an H-space, finitely generated torsion-free homology with $\chi = 1 - 2 = -1 \ne 0$, no
   fixed-point property, homeomorphism fixed-point property (every autohomeomorphism fixes the
   wedge point), finitely many orbits, not homogeneous, not rigid, compact-open homeomorphism
   group.
2. **`CountableBouquet` (`CountableBouquet ≃ₜ Bouquet ℤ`)**: separable, non-locally-compact,
   1-dimensional, aspherical CW-complex with infinitely generated non-abelian torsion-free
   fundamental group $F_{\mathbb{Z}}$, non-finitely-generated torsion-free homology, no fixed-point
   property, homeomorphism fixed-point property, finitely many orbits, compact-open homeomorphism
   group.
3. **`UncountableBouquet` (`Bouquet OmegaOne`)**: the non-separable counterpart of
   `CountableBouquet`.
4. **`Tadpole` ($S^1 \vee [0, 1]$)**: compact, separable, 1-dimensional, aspherical CW-complex
   homotopy equivalent to $S^1$ (hence admitting an H-space structure, abelian finitely generated
   torsion-free fundamental group $\mathbb{Z}$, and $\chi = 0$), yet not homogeneous, not admitting
   a topological group structure, having the homeomorphism fixed-point property (every
   autohomeomorphism fixes the branch point), finitely many orbits, and no fixed-point property.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric CategoryTheory
open scoped unitInterval

universe u

namespace TopologyByExample

namespace Bouquet

variable {ι : Type u}

/-- Helper for `coveringDimLe_one`: refine an open cover on a single petal away from `center`. -/
private lemma coveringDimLe_one_petal {m : ℕ} (U : Fin m → Set (Bouquet ι))
    (hUo : ∀ j, IsOpen (U j))
    (hcov : (⋃ j, U j) = Set.univ) (j₀ : Fin m) {δ : ι → ℝ} (hδpos : ∀ i, 0 < δ i)
    (hδsub : starNbhd δ ⊆ U j₀) (i : ι) :
    let δ' := min (δ i / 2) (1 / 4)
    ∃ V : Fin m → Set (Ioo (0 : ℝ) 1),
      (∀ j, IsOpen (V j)) ∧
      (∀ j, (fun r : Ioo (0 : ℝ) 1 ↦ pt i r) '' V j ⊆ U j) ∧
      (∀ r : Ioo (0 : ℝ) 1, (4 / 5 : ℝ) * δ' ≤ r.val → r.val ≤ 1 - (4 / 5 : ℝ) * δ' →
        ∃ j, r ∈ V j) ∧
      (∀ r : Ioo (0 : ℝ) 1, {j : Fin m | r ∈ V j}.ncard ≤ 2) ∧
      (∀ j (r : Ioo (0 : ℝ) 1), j ≠ j₀ → r ∈ V j →
        (4 / 5 : ℝ) * δ' < r.val ∧ r.val < 1 - (4 / 5 : ℝ) * δ') ∧
      (∀ j (r : Ioo (0 : ℝ) 1), r ∈ V j →
        (3 / 4 : ℝ) * δ' < r.val ∧ r.val < 1 - (3 / 4 : ℝ) * δ') := by
  classical
  dsimp only
  let δ' : ℝ := min (δ i / 2) (1 / 4)
  have hδ'pos : 0 < δ' := lt_min (half_pos (hδpos i)) (by norm_num)
  have hδ'lt : δ' < δ i := lt_of_le_of_lt (min_le_left _ _) (half_lt_self (hδpos i))
  have hδ'le : δ' ≤ 1 / 4 := min_le_right _ _
  let a : ℝ := (3 / 4 : ℝ) * δ'
  let b : ℝ := (4 / 5 : ℝ) * δ'
  have ha0 : 0 < a := by dsimp only [a]; linarith
  have hab : a < b := by dsimp only [a, b]; linarith
  have hb_lt : b < δ i := by dsimp only [b]; linarith
  have hba : b < 1 - b := by dsimp only [b]; linarith
  have h12a : 0 < 1 - 2 * a := by dsimp only [a]; linarith
  let emb : I → Ioo (0 : ℝ) 1 := fun t ↦
    ⟨a + (1 - 2 * a) * t.val, by nlinarith [t.property.1], by nlinarith [t.property.2]⟩
  have hemb : Continuous emb :=
    (continuous_const.add (continuous_const.mul continuous_subtypeVal)).subtype_mk _
  let f : I → Bouquet ι := fun t ↦ pt i (emb t)
  have hf : Continuous f := by
    have hfun : f = fun t ↦ petal i ⟨(emb t).val, (emb t).property.1.le, (emb t).property.2.le⟩ :=
      funext fun t ↦ (petal_of_mem_Ioo i (t := ⟨(emb t).val, (emb t).property.1.le,
        (emb t).property.2.le⟩) (emb t).property.1 (emb t).property.2).symm
    rw [hfun]
    exact (continuous_petal i).comp ((continuous_subtypeVal.comp hemb).subtype_mk _)
  let U' (j : Fin m) : Set I :=
    if j = j₀ then f ⁻¹' U j
    else (f ⁻¹' U j) ∩ {t : I | b < (emb t).val ∧ (emb t).val < 1 - b}
  have hU'o : ∀ j, IsOpen (U' j) := fun j ↦ by
    dsimp only [U']
    split_ifs
    · exact (hUo j).preimage hf
    · exact ((hUo j).preimage hf).inter
        ((isOpen_Ioi.preimage (continuous_subtypeVal.comp hemb)).inter
          (isOpen_Iio.preimage (continuous_subtypeVal.comp hemb)))
  have hU'cov : (⋃ j, U' j) = Set.univ := by
    ext t
    simp only [mem_univ, iff_true]
    by_cases htb : (emb t).val ≤ b ∨ 1 - b ≤ (emb t).val
    · refine mem_iUnion.mpr ⟨j₀, ?_⟩
      simp only [U', ↓reduceIte, mem_preimage]
      apply hδsub
      change (emb t).val < δ i ∨ 1 - δ i < (emb t).val
      rcases htb with h1 | h2
      · left; linarith
      · right; linarith
    · push Not at htb
      have hft : f t ∈ ⋃ j, U j := hcov ▸ mem_univ (f t)
      obtain ⟨j, hj⟩ := mem_iUnion.mp hft
      refine mem_iUnion.mpr ⟨j, ?_⟩
      dsimp only [U']
      split_ifs
      · exact hj
      · exact ⟨hj, htb⟩
  have hdimI : CoveringDimLe I 1 := PolishSpaces.unitInterval_dimAtMostOne.out
  obtain ⟨W, hWo, hWsub, hWcov, hWord⟩ := hdimI m U' hU'o hU'cov
  let invI : Ioo (0 : ℝ) 1 → I :=
    fun r ↦ Set.projIcc 0 1 zero_le_one ((r.val - a) / (1 - 2 * a))
  have hinvI : Continuous invI :=
    continuous_projIcc.comp ((continuous_subtypeVal.sub continuous_const).div_const _)
  have hemb_inv : ∀ r : Ioo (0 : ℝ) 1, a ≤ r.val → r.val ≤ 1 - a → emb (invI r) = r :=
    fun r hlo hhi ↦ by
      apply Subtype.ext
      have hmem : (r.val - a) / (1 - 2 * a) ∈ Icc (0 : ℝ) 1 :=
        ⟨div_nonneg (by linarith) h12a.le, (div_le_one h12a).mpr (by linarith)⟩
      change a + (1 - 2 * a) * (Set.projIcc 0 1 zero_le_one ((r.val - a) / (1 - 2 * a)) : ℝ) = r.val
      rw [Set.projIcc_of_mem zero_le_one hmem, mul_div_cancel₀ _ h12a.ne']
      ring
  let V (j : Fin m) : Set (Ioo (0 : ℝ) 1) :=
    {r | a < r.val ∧ r.val < 1 - a} ∩ (invI ⁻¹' W j)
  refine ⟨V, fun j ↦ ((isOpen_Ioi.preimage continuous_subtypeVal).inter
      (isOpen_Iio.preimage continuous_subtypeVal)).inter ((hWo j).preimage hinvI),
    ?_, ?_, ?_, ?_, fun _ _ hr ↦ hr.1⟩
  · rintro j _ ⟨r, ⟨⟨hlo, hhi⟩, hrW⟩, rfl⟩
    have hf_eq : f (invI r) = pt i r := by simp only [hemb_inv r hlo.le hhi.le, f]
    have hmem := hWsub j hrW
    dsimp only [U'] at hmem
    split_ifs at hmem
    · simpa only [mem_preimage, hf_eq] using hmem
    · simpa only [mem_preimage, hf_eq] using hmem.1
  · intro r hlo hhi
    have hmem : invI r ∈ ⋃ j, W j := hWcov ▸ mem_univ (invI r)
    obtain ⟨j, hj⟩ := mem_iUnion.mp hmem
    have hlo' : b ≤ r.val := hlo
    have hhi' : r.val ≤ 1 - b := hhi
    exact ⟨j, ⟨lt_of_lt_of_le hab hlo', lt_of_le_of_lt hhi' (by linarith)⟩, hj⟩
  · intro r
    refine le_trans (Set.ncard_le_ncard (fun j hj ↦ hj.2) (Set.toFinite _)) (hWord (invI r))
  · intro j r hne ⟨⟨hlo, hhi⟩, hrW⟩
    have hmem := hWsub j hrW
    simp only [U', hne, ↓reduceIte, mem_inter_iff, mem_ofPred_eq] at hmem
    rw [hemb_inv r hlo.le hhi.le] at hmem
    exact hmem.2

/-- `Bouquet ι` has covering dimension at most 1. -/
theorem coveringDimLe_one : CoveringDimLe (Bouquet ι) 1 := by
  classical
  intro m U hUo hcov
  have hc : (center : Bouquet ι) ∈ ⋃ j, U j := hcov ▸ mem_univ _
  obtain ⟨j₀, hj₀⟩ := mem_iUnion.mp hc
  obtain ⟨δ, hδpos, hδsub⟩ := exists_starNbhd_subset (hUo j₀) hj₀
  let δ' (i : ι) : ℝ := min (δ i / 2) (1 / 4)
  have hδ'pos : ∀ i, 0 < δ' i := fun i ↦ lt_min (half_pos (hδpos i)) (by norm_num)
  have hδ'lt : ∀ i, δ' i < δ i := fun i ↦ lt_of_le_of_lt (min_le_left _ _) (half_lt_self (hδpos i))
  have hδ'le : ∀ i, δ' i ≤ 1 / 4 := fun i ↦ min_le_right _ _
  choose Vf hVfo hVfsub hVfcov hVford hVfne hVfgt using
    fun i ↦ coveringDimLe_one_petal U hUo hcov j₀ hδpos hδsub i
  let W (j : Fin m) : Set (Bouquet ι) :=
    (if j = j₀ then starNbhd (fun i ↦ (4 / 5 : ℝ) * δ' i) else ∅) ∪
      ⋃ i : ι, (fun r : Ioo (0 : ℝ) 1 ↦ pt i r) '' Vf i j
  have hWo : ∀ j, IsOpen (W j) := fun j ↦ by
    refine IsOpen.union ?_ ?_
    · split_ifs
      · exact isOpen_starNbhd fun i ↦ by linarith [hδ'pos i]
      · exact isOpen_empty
    · rw [isOpen_iff]
      intro i
      let a : ℝ := (3 / 4 : ℝ) * δ' i
      have ha0 : 0 < a := by dsimp only [a]; linarith [hδ'pos i]
      have ha1 : a < 1 - a := by dsimp only [a]; linarith [hδ'le i]
      let g : I → Ioo (0 : ℝ) 1 := fun t ↦
        ⟨min (max t.val a) (1 - a),
          lt_min (lt_of_lt_of_le ha0 (le_max_right _ _)) (by dsimp only [a]; linarith [hδ'le i]),
          lt_of_le_of_lt (min_le_right _ _) (by linarith)⟩
      have hg : Continuous g :=
        ((continuous_subtypeVal.max continuous_const).min continuous_const).subtype_mk _
      have heq : petal i ⁻¹'
          (⋃ k : ι, (fun r : Ioo (0 : ℝ) 1 ↦ pt k r) '' Vf k j) =
          {t : I | a < t.val ∧ t.val < 1 - a} ∩ (g ⁻¹' Vf i j) := by
        ext t
        simp only [mem_preimage, mem_iUnion, mem_image, mem_inter_iff, mem_ofPred_eq]
        constructor
        · rintro ⟨k, r, hr, hsp⟩
          by_cases ht : 0 < t.val ∧ t.val < 1
          · rw [petal_of_mem_Ioo i ht.1 ht.2] at hsp
            simp only [pt.injEq] at hsp
            rcases hsp with ⟨rfl, hr_eq⟩
            have hgt := hVfgt k j r hr
            have hval : r.val = t.val := congrArg Subtype.val hr_eq
            refine ⟨⟨hval ▸ hgt.1, hval ▸ hgt.2⟩, ?_⟩
            have hg_eq : g t = r := Subtype.ext (by
              change min (max t.val a) (1 - a) = r.val
              rw [max_eq_left (hval ▸ hgt.1.le), min_eq_left (hval ▸ hgt.2.le), hval])
            rwa [hg_eq]
          · rw [petal_of_not_mem_Ioo i ht] at hsp
            exact nomatch hsp
        · rintro ⟨⟨hlo, hhi⟩, hmem⟩
          have h0 : 0 < t.val := lt_trans ha0 hlo
          have h1 : t.val < 1 := lt_trans hhi (by linarith)
          have hg_eq : g t = ⟨t.val, h0, h1⟩ := Subtype.ext (by
            change min (max t.val a) (1 - a) = t.val
            rw [max_eq_left hlo.le, min_eq_left hhi.le])
          rw [hg_eq] at hmem
          exact ⟨i, ⟨t.val, h0, h1⟩, hmem, (petal_of_mem_Ioo i h0 h1).symm⟩
      rw [heq]
      exact ((isOpen_Ioi.preimage continuous_subtypeVal).inter
        (isOpen_Iio.preimage continuous_subtypeVal)).inter ((hVfo i j).preimage hg)
  refine ⟨W, hWo, ?_, ?_, ?_⟩
  · intro j x hx
    rcases hx with hx1 | hx2
    · by_cases hj : j = j₀
      · subst hj
        simp only [↓reduceIte] at hx1
        apply hδsub
        cases x with
        | center => trivial
        | pt i r =>
          rcases hx1 with h1 | h2
          · left; linarith [hδ'lt i, hδ'pos i]
          · right; linarith [hδ'lt i, hδ'pos i]
      · simp only [hj, ↓reduceIte, mem_empty_iff_false] at hx1
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx2
      exact hVfsub i j hi
  · ext x
    simp only [mem_univ, iff_true]
    cases x with
    | center => exact mem_iUnion.mpr ⟨j₀, Or.inl (by simp [starNbhd])⟩
    | pt i r =>
      by_cases hstar : r.val < (4 / 5 : ℝ) * δ' i ∨ 1 - (4 / 5 : ℝ) * δ' i < r.val
      · exact mem_iUnion.mpr ⟨j₀, Or.inl (by simpa [starNbhd] using hstar)⟩
      · push Not at hstar
        obtain ⟨j, hj⟩ := hVfcov i r hstar.1 hstar.2
        exact mem_iUnion.mpr ⟨j, Or.inr (mem_iUnion.mpr ⟨i, r, hj, rfl⟩)⟩
  · intro x
    cases x with
    | center =>
      refine le_trans (Set.ncard_le_ncard (t := {j₀}) (fun j hj ↦ ?_) (Set.finite_singleton j₀)) ?_
      · rw [mem_singleton_iff]
        by_contra hne
        rcases hj with h1 | h2
        · simp only [hne, ↓reduceIte, mem_empty_iff_false] at h1
        · obtain ⟨i, hi⟩ := mem_iUnion.mp h2
          obtain ⟨r, _, hEq⟩ := hi
          exact nomatch hEq
      · simp only [ncard_singleton, Nat.reduceAdd, Nat.one_le_ofNat]
    | pt i r =>
      by_cases hstar : r.val ≤ (4 / 5 : ℝ) * δ' i ∨ 1 - (4 / 5 : ℝ) * δ' i ≤ r.val
      · refine le_trans
          (Set.ncard_le_ncard (t := {j₀}) (fun j hj ↦ ?_) (Set.finite_singleton j₀)) ?_
        · rw [mem_singleton_iff]
          by_contra hne
          rcases hj with h1 | h2
          · simp only [hne, ↓reduceIte, mem_empty_iff_false] at h1
          · obtain ⟨k, hk⟩ := mem_iUnion.mp h2
            obtain ⟨s, hs, hEq⟩ := hk
            simp only [pt.injEq] at hEq
            rcases hEq with ⟨rfl, rfl⟩
            have hne_bd := hVfne k j s hne hs
            rcases hstar with h1 | h2
            · linarith [hne_bd.1]
            · linarith [hne_bd.2]
        · simp only [ncard_singleton, Nat.reduceAdd, Nat.one_le_ofNat]
      · push Not at hstar
        refine le_trans (Set.ncard_le_ncard (t := {j | r ∈ Vf i j}) (fun j hj ↦ ?_)
            (Set.toFinite _)) (hVford i r)
        rcases hj with h1 | h2
        · exfalso
          split_ifs at h1
          · rcases h1 with hlt | hgt <;> linarith
          · exact h1
        · obtain ⟨k, hk⟩ := mem_iUnion.mp h2
          obtain ⟨s, hs, hEq⟩ := hk
          simp only [pt.injEq] at hEq
          rcases hEq with ⟨rfl, rfl⟩
          exact hs

/-- `Bouquet ι` has dimension at most one (`DimAtMostOneSpace`). -/
theorem dimAtMostOneSpace : DimAtMostOneSpace (Bouquet ι) := ⟨coveringDimLe_one⟩

/-- `Bouquet ι` is finite-dimensional. -/
theorem finiteDimensionalSpace : FiniteDimensionalSpace (Bouquet ι) := ⟨1, coveringDimLe_one⟩

end Bouquet

/-! ### Part 4: Singular homology and Euler characteristic of `Bouquet ι` -/

section BouquetHomology

/-- Any nonempty open real interval `Ioo a b` (`a < b`) is contractible (by linear contraction to
its midpoint). -/
theorem contractibleSpace_Ioo {a b : ℝ} (hab : a < b) :
    ContractibleSpace (Ioo a b) := by
  let mid : Ioo a b := ⟨(a + b) / 2, by linarith, by linarith⟩
  refine ⟨⟨{
    toFun := ContinuousMap.const _ ()
    invFun := ContinuousMap.const _ mid
    left_inv := ⟨{
      toContinuousMap := ⟨fun p : I × Ioo a b ↦
        ⟨(1 - p.1.val) * mid.val + p.1.val * p.2.val,
          by
            have hm : a < mid.val := mid.property.1
            have hx : a < p.2.val := p.2.property.1
            by_cases hs : p.1.val = 0
            · rw [hs]; linarith
            · have hspos : 0 < p.1.val := lt_of_le_of_ne p.1.property.1 (Ne.symm hs)
              nlinarith [p.1.property.2],
          by
            have hm : mid.val < b := mid.property.2
            have hx : p.2.val < b := p.2.property.2
            by_cases hs : p.1.val = 0
            · rw [hs]; linarith
            · have hspos : 0 < p.1.val := lt_of_le_of_ne p.1.property.1 (Ne.symm hs)
              nlinarith [p.1.property.2]⟩,
        by
          refine Continuous.subtype_mk ?_ _
          fun_prop⟩
      map_zero_left := fun x ↦ by ext; simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul,
          add_zero, ContinuousMap.comp_const, ContinuousMap.const_apply, mid]
      map_one_left := fun x ↦ by ext; simp only [Icc.coe_one, sub_self, zero_mul, one_mul,
          zero_add, ContinuousMap.id_apply]
    }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- A disjoint union `Σ _ : ι, Y` of copies of a contractible space `Y` has trivial singular
homology in every positive degree `k ≥ 1`. -/
theorem sigma_contractible_singularHomology_subsingleton (R : Type) [CommRing R]
    {ι : Type u} {Y : Type u} [TopologicalSpace Y] [ContractibleSpace Y]
    {k : ℕ} (hk : 1 ≤ k) :
    Subsingleton (SingularHomology R (Σ _ : ι, Y) k) := by
  obtain ⟨y₀, ⟨H⟩⟩ := id_nullhomotopic Y
  let e : ContinuousMap.HomotopyEquiv (Σ _ : ι, Y) (Σ _ : ι, PUnit.{u + 1}) :=
    { toFun := ⟨fun p ↦ ⟨p.1, PUnit.unit⟩,
        continuous_sigma fun i ↦ continuous_sigmaMk.comp continuous_const⟩
      invFun := ⟨fun p ↦ ⟨p.1, y₀⟩,
        continuous_sigma fun i ↦ continuous_sigmaMk.comp continuous_const⟩
      left_inv := ⟨{
        toContinuousMap := ⟨fun q ↦ ⟨q.2.1, H.symm (q.1, q.2.2)⟩,
          CayleyTree.continuous_prod_sigma fun i ↦
            continuous_sigmaMk.comp H.symm.continuous⟩
        map_zero_left := fun ⟨i, y⟩ ↦ by simp only [ContinuousMap.Homotopy.apply_zero,
            ContinuousMap.const_apply, ContinuousMap.comp_apply, ContinuousMap.coe_mk]
        map_one_left := fun ⟨i, y⟩ ↦ by simp only [ContinuousMap.Homotopy.apply_one,
            ContinuousMap.id_apply]
      }⟩
      right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }
  have hdisc : DiscreteTopology (Σ _ : ι, PUnit.{u + 1}) := by
    rw [discreteTopology_iff_forall_isOpen]
    intro s
    rw [isOpen_sigma_iff]
    intro i
    exact isOpen_discrete _
  have : TotallyDisconnectedSpace (Σ _ : ι, PUnit.{u + 1}) := inferInstance
  have : Subsingleton (SingularHomology R (Σ _ : ι, PUnit.{u + 1}) k) :=
    totallyDisconnected_singularHomology_subsingleton R hk
  exact (homotopyEquivSingularHomologyEquiv R e k).toEquiv.subsingleton

namespace Bouquet

variable {ι : Type u}

/-- The open subset of `Bouquet ι` obtained by deleting all petal midpoints. -/
private def openMinusMidpoints : Set (Bouquet ι) :=
  {x | ∀ i : ι, x ≠ midpoint i}

private lemma isOpen_openMinusMidpoints : IsOpen (openMinusMidpoints (ι := ι)) := by
  rw [isOpen_iff]
  intro i
  have heq : petal i ⁻¹' openMinusMidpoints = {t : I | t.val ≠ 1 / 2} := by
    ext t
    simp only [mem_preimage, openMinusMidpoints, mem_ofPred_eq]
    constructor
    · intro h ht
      apply h i
      have h0 : 0 < t.val := by linarith
      have h1 : t.val < 1 := by linarith
      rw [petal_of_mem_Ioo i h0 h1]
      exact congrArg (pt i) (Subtype.ext ht)
    · intro ht j heq'
      by_cases hI : 0 < t.val ∧ t.val < 1
      · rw [petal_of_mem_Ioo i hI.1 hI.2] at heq'
        simp only [midpoint, pt.injEq] at heq'
        exact ht (congrArg Subtype.val heq'.2)
      · rw [petal_of_not_mem_Ioo i hI] at heq'
        exact nomatch heq'
  rw [heq]
  exact isOpen_ne.preimage continuous_subtypeVal

/-- The open subset of `Bouquet ι` obtained by deleting `center`. -/
private def openMinusCenter : Set (Bouquet ι) := {x | x ≠ center}

private lemma isOpen_openMinusCenter : IsOpen (openMinusCenter (ι := ι)) :=
  isOpen_compl_singleton

private lemma openMinusMidpoints_union_openMinusCenter :
    (openMinusMidpoints (ι := ι)) ∪ openMinusCenter = Set.univ := by
  ext x
  simp only [mem_union, mem_univ, iff_true]
  cases x with
  | center => left; intro i h; exact nomatch h
  | pt i r => right; intro h; exact nomatch h

/-- Coordinate function on petal `i` of `Bouquet ι`, zero elsewhere. -/
private def bouquetCoord [DecidableEq ι] (i : ι) : Bouquet ι → ℝ
  | center => 0
  | pt j t => if j = i then t.val else 0

private lemma continuousOn_bouquetCoord [DecidableEq ι] (i : ι) :
    ContinuousOn (bouquetCoord i) (openPetal i) := by
  rw [continuousOn_open_iff (isOpen_openPetal i)]
  intro W hWo
  rw [isOpen_iff]
  intro j
  by_cases hj : j = i
  · subst hj
    have heq : petal j ⁻¹' (openPetal j ∩ bouquetCoord j ⁻¹' W) =
        {t : I | 0 < t.val ∧ t.val < 1} ∩ ((fun t : I ↦ t.val) ⁻¹' W) := by
      ext t
      simp only [mem_preimage, mem_inter_iff, openPetal, mem_ofPred_eq]
      constructor
      · rintro ⟨⟨s, hs⟩, hW⟩
        by_cases ht : 0 < t.val ∧ t.val < 1
        · rw [petal_of_mem_Ioo j ht.1 ht.2] at hW
          exact ⟨ht, by simpa only [bouquetCoord, ↓reduceIte] using hW⟩
        · rw [petal_of_not_mem_Ioo j ht] at hs; exact nomatch hs
      · rintro ⟨⟨h0, h1⟩, hW⟩
        rw [petal_of_mem_Ioo j h0 h1]
        exact ⟨⟨⟨t.val, h0, h1⟩, rfl⟩, by simpa only [bouquetCoord, ↓reduceIte] using hW⟩
    rw [heq]
    exact ((isOpen_Ioi.preimage continuous_subtypeVal).inter
      (isOpen_Iio.preimage continuous_subtypeVal)).inter
      (hWo.preimage continuous_subtypeVal)
  · have heq : petal j ⁻¹' (openPetal i ∩ bouquetCoord i ⁻¹' W) = ∅ := by
      ext t
      simp only [mem_preimage, mem_inter_iff, openPetal, mem_ofPred_eq,
        mem_empty_iff_false, iff_false]
      rintro ⟨⟨s, hs⟩, _⟩
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [petal_of_mem_Ioo j ht.1 ht.2] at hs
        exact hj (pt.injEq .. |>.mp hs).1
      · rw [petal_of_not_mem_Ioo j ht] at hs; exact nomatch hs
    rw [heq]
    exact isOpen_empty

/-- `openMinusMidpoints` is contractible (each half-petal contracts radially to `center`). -/
private theorem contractibleSpace_openMinusMidpoints :
    ContractibleSpace (openMinusMidpoints (ι := ι)) := by
  classical
  let scaleU (s : I) (x : Bouquet ι) : Bouquet ι :=
    match x with
    | center => center
    | pt i r =>
      if r.val < 1 / 2 then
        petal i ⟨s.val * r.val,
          mul_nonneg s.property.1 r.property.1.le,
          (mul_le_of_le_one_left r.property.1.le s.property.2).trans r.property.2.le⟩
      else
        petal i ⟨1 - s.val * (1 - r.val),
          by nlinarith [s.property.1, s.property.2, r.property.1, r.property.2],
          by nlinarith [s.property.1, r.property.2]⟩
  have hmemU : ∀ (s : I) (x : openMinusMidpoints (ι := ι)),
      scaleU s x.val ∈ openMinusMidpoints := by
    rintro s ⟨x, hx⟩ j
    cases x with
    | center => intro h; exact nomatch h
    | pt i r =>
      have hrne : r.val ≠ 1 / 2 := fun h ↦ hx i (congrArg (pt i) (Subtype.ext h))
      dsimp only [scaleU]
      split_ifs with hlt
      · intro heq
        by_cases hs : 0 < s.val * r.val ∧ s.val * r.val < 1
        · rw [petal_of_mem_Ioo i hs.1 hs.2] at heq
          simp only [midpoint, pt.injEq] at heq
          have hval : s.val * r.val = 1 / 2 := congrArg Subtype.val heq.2
          have hle : s.val * r.val ≤ r.val := mul_le_of_le_one_left r.property.1.le s.property.2
          linarith
        · rw [petal_of_not_mem_Ioo i hs] at heq
          exact nomatch heq
      · have hgt : 1 / 2 < r.val := lt_of_le_of_ne (not_lt.mp hlt) hrne.symm
        intro heq
        by_cases hs : 0 < 1 - s.val * (1 - r.val) ∧ 1 - s.val * (1 - r.val) < 1
        · rw [petal_of_mem_Ioo i hs.1 hs.2] at heq
          simp only [midpoint, pt.injEq] at heq
          have hval : 1 - s.val * (1 - r.val) = 1 / 2 := congrArg Subtype.val heq.2
          have hle : s.val * (1 - r.val) ≤ 1 - r.val :=
            mul_le_of_le_one_left (by linarith [r.property.2]) s.property.2
          linarith
        · rw [petal_of_not_mem_Ioo i hs] at heq
          exact nomatch heq
  have hcont : Continuous (fun p : I × openMinusMidpoints (ι := ι) ↦ scaleU p.1 p.2.val) := by
    rw [continuous_iff_continuousAt]
    rintro ⟨s₀, ⟨x₀, hx₀⟩⟩
    cases x₀ with
    | center =>
      rw [ContinuousAt, tendsto_def]
      intro W hW
      obtain ⟨O, hOW, hOo, hcO⟩ := _root_.mem_nhds_iff.mp hW
      obtain ⟨δ, hδpos, hδsub⟩ := exists_starNbhd_subset hOo hcO
      let δ' (i : ι) : ℝ := min (δ i) (1 / 2)
      have hδ'pos : ∀ i, 0 < δ' i := fun i ↦ lt_min (hδpos i) (by norm_num)
      let N : Set (openMinusMidpoints (ι := ι)) := Subtype.val ⁻¹' starNbhd δ'
      have hNo : IsOpen N := (isOpen_starNbhd hδ'pos).preimage continuous_subtypeVal
      refine Filter.mem_of_superset (prod_mem_nhds Filter.univ_mem (hNo.mem_nhds trivial)) ?_
      rintro ⟨s, ⟨x, _⟩⟩ ⟨_, hxN⟩
      apply hOW; apply hδsub
      cases x with
      | center => trivial
      | pt i r =>
        dsimp only [scaleU]
        split_ifs with hlt
        · by_cases hs : 0 < s.val * r.val ∧ s.val * r.val < 1
          · rw [petal_of_mem_Ioo i hs.1 hs.2]
            left
            have hle : s.val * r.val ≤ r.val :=
              mul_le_of_le_one_left r.property.1.le s.property.2
            rcases hxN with h1 | h2
            · exact lt_of_le_of_lt hle (lt_of_lt_of_le h1 (min_le_left _ _))
            · have : 1 - δ' i ≥ 1 / 2 := by linarith [min_le_right (δ i) (1 / 2)]
              linarith
          · rw [petal_of_not_mem_Ioo i hs]; trivial
        · by_cases hs : 0 < 1 - s.val * (1 - r.val) ∧ 1 - s.val * (1 - r.val) < 1
          · rw [petal_of_mem_Ioo i hs.1 hs.2]
            right
            have hge : r.val ≤ 1 - s.val * (1 - r.val) := by
              nlinarith [s.property.2, r.property.2]
            rcases hxN with h1 | h2
            · have : δ' i ≤ 1 / 2 := min_le_right _ _
              linarith
            · have hle : δ' i ≤ δ i := min_le_left _ _
              linarith
          · rw [petal_of_not_mem_Ioo i hs]; trivial
    | pt i r =>
      have hrne : r.val ≠ 1 / 2 := fun h ↦ hx₀ i (congrArg (pt i) (Subtype.ext h))
      let coord : Bouquet ι → ℝ := bouquetCoord i
      have hcoord_on : ContinuousOn coord (openPetal i) := continuousOn_bouquetCoord i
      rcases lt_or_gt_of_ne hrne with hlt | hgt
      · let O : Set (Bouquet ι) := openPetal i ∩ coord ⁻¹' Iio (1 / 2)
        have hOo : IsOpen O :=
          (continuousOn_open_iff (isOpen_openPetal i)).mp hcoord_on _ isOpen_Iio
        have hxO : pt i r ∈ O := ⟨⟨r, rfl⟩, by simpa [coord, bouquetCoord] using hlt⟩
        let N : Set (I × openMinusMidpoints (ι := ι)) :=
          Set.univ ×ˢ (Subtype.val ⁻¹' O)
        have hNo : IsOpen N := isOpen_univ.prod (hOo.preimage continuous_subtypeVal)
        have hf_on : ContinuousOn (fun p : I × openMinusMidpoints (ι := ι) ↦
            petal i (Set.projIcc 0 1 zero_le_one (p.1.val * coord p.2.val))) N := by
          refine (continuous_petal i).comp_continuousOn
            (continuous_projIcc.comp_continuousOn ?_)
          refine (continuous_subtypeVal.comp continuous_fst).continuousOn.mul ?_
          exact hcoord_on.comp (continuous_subtypeVal.comp continuous_snd).continuousOn
            fun p hp ↦ hp.2.1
        have hmemN : (s₀, (⟨pt i r, hx₀⟩ : openMinusMidpoints (ι := ι))) ∈ N := ⟨trivial, hxO⟩
        refine (hf_on.continuousAt (hNo.mem_nhds hmemN)).congr ?_
        filter_upwards [hNo.mem_nhds hmemN] with p hp
        rcases p with ⟨s, ⟨x, _⟩⟩
        obtain ⟨⟨t, rfl⟩, htlt⟩ := hp.2
        have htlt' : t.val < 1 / 2 := by simpa [coord, bouquetCoord] using htlt
        have hct : coord (pt i t) = t.val := by simp only [bouquetCoord, ↓reduceIte, coord]
        dsimp only [scaleU]
        rw [ite_eq_left htlt', hct]
        have hmem : s.val * t.val ∈ Icc (0 : ℝ) 1 :=
          ⟨mul_nonneg s.property.1 t.property.1.le,
            (mul_le_of_le_one_left t.property.1.le s.property.2).trans t.property.2.le⟩
        congr 1; exact Set.projIcc_of_mem zero_le_one hmem
      · let O : Set (Bouquet ι) := openPetal i ∩ coord ⁻¹' Ioi (1 / 2)
        have hOo : IsOpen O :=
          (continuousOn_open_iff (isOpen_openPetal i)).mp hcoord_on _ isOpen_Ioi
        have hxO : pt i r ∈ O := ⟨⟨r, rfl⟩, by simpa [coord, bouquetCoord] using hgt⟩
        let N : Set (I × openMinusMidpoints (ι := ι)) :=
          Set.univ ×ˢ (Subtype.val ⁻¹' O)
        have hNo : IsOpen N := isOpen_univ.prod (hOo.preimage continuous_subtypeVal)
        have hf_on : ContinuousOn (fun p : I × openMinusMidpoints (ι := ι) ↦
            petal i (Set.projIcc 0 1 zero_le_one (1 - p.1.val * (1 - coord p.2.val)))) N := by
          refine (continuous_petal i).comp_continuousOn
            (continuous_projIcc.comp_continuousOn ?_)
          refine continuousOn_const.sub
            ((continuous_subtypeVal.comp continuous_fst).continuousOn.mul
              (continuousOn_const.sub ?_))
          exact hcoord_on.comp (continuous_subtypeVal.comp continuous_snd).continuousOn
            fun p hp ↦ hp.2.1
        have hmemN : (s₀, (⟨pt i r, hx₀⟩ : openMinusMidpoints (ι := ι))) ∈ N := ⟨trivial, hxO⟩
        refine (hf_on.continuousAt (hNo.mem_nhds hmemN)).congr ?_
        filter_upwards [hNo.mem_nhds hmemN] with p hp
        rcases p with ⟨s, ⟨x, _⟩⟩
        obtain ⟨⟨t, rfl⟩, htgt⟩ := hp.2
        have htgt' : 1 / 2 < t.val := by simpa [coord, bouquetCoord] using htgt
        have hct : coord (pt i t) = t.val := by simp only [bouquetCoord, ↓reduceIte, coord]
        dsimp only [scaleU]
        rw [ite_eq_right (not_lt.mpr htgt'.le), hct]
        have hmem : 1 - s.val * (1 - t.val) ∈ Icc (0 : ℝ) 1 :=
          ⟨by nlinarith [s.property.1, s.property.2, t.property.1, t.property.2],
            by nlinarith [s.property.1, t.property.2]⟩
        congr 1; exact Set.projIcc_of_mem zero_le_one hmem
  let c₀ : openMinusMidpoints (ι := ι) := ⟨center, fun _ h ↦ nomatch h⟩
  refine ⟨⟨{
    toFun := ContinuousMap.const _ ()
    invFun := ContinuousMap.const _ c₀
    left_inv := ⟨{
      toContinuousMap := ⟨fun p ↦ ⟨scaleU p.1 p.2.val, hmemU p.1 p.2⟩, hcont.subtype_mk _⟩
      map_zero_left := fun ⟨x, hx⟩ ↦ by
        apply Subtype.ext
        cases x with
        | center => rfl
        | pt i r =>
          dsimp only [scaleU]
          split_ifs
          · have h0 : (⟨((0 : I) : ℝ) * r.val,
                mul_nonneg (0 : I).property.1 r.property.1.le,
                (mul_le_of_le_one_left r.property.1.le (0 : I).property.2).trans
                  r.property.2.le⟩ : I) = 0 := Subtype.ext (zero_mul _)
            rw [h0, petal_zero]; rfl
          · have h1 : (⟨1 - ((0 : I) : ℝ) * (1 - r.val),
                by nlinarith [(0 : I).property.1, (0 : I).property.2, r.property.1, r.property.2],
                by nlinarith [(0 : I).property.1, r.property.2]⟩ : I) = 1 :=
              Subtype.ext (by simp only [Icc.coe_zero, zero_mul, sub_zero, Icc.coe_one])
            rw [h1, petal_one]; rfl
      map_one_left := fun ⟨x, hx⟩ ↦ by
        apply Subtype.ext
        cases x with
        | center => rfl
        | pt i r =>
          dsimp only [scaleU]
          split_ifs
          · have h1 : (⟨((1 : I) : ℝ) * r.val,
                mul_nonneg (1 : I).property.1 r.property.1.le,
                (mul_le_of_le_one_left r.property.1.le (1 : I).property.2).trans
                  r.property.2.le⟩ : I) = ⟨r.val, r.property.1.le, r.property.2.le⟩ :=
              Subtype.ext (one_mul _)
            rw [h1, petal_of_mem_Ioo i r.property.1 r.property.2]; rfl
          · have h1 : (⟨1 - ((1 : I) : ℝ) * (1 - r.val),
                by nlinarith [(1 : I).property.1, (1 : I).property.2, r.property.1, r.property.2],
                by nlinarith [(1 : I).property.1, r.property.2]⟩ : I) =
                ⟨r.val, r.property.1.le, r.property.2.le⟩ :=
              Subtype.ext (by simp only [Icc.coe_one, one_mul, sub_sub_cancel])
            rw [h1, petal_of_mem_Ioo i r.property.1 r.property.2]; rfl
    }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- Homeomorphism between `openMinusCenter` and the disjoint union `Σ _ : ι, Ioo (0 : ℝ) 1`. -/
private def openMinusCenterHomeomorph :
    (openMinusCenter (ι := ι)) ≃ₜ (Σ _ : ι, Ioo (0 : ℝ) 1) where
  toFun x := match hx : x.val with
    | center => absurd hx x.property
    | pt i r => ⟨i, r⟩
  invFun p := ⟨pt p.1 p.2, fun h ↦ nomatch h⟩
  left_inv x := by
    rcases x with ⟨x, hx⟩
    cases x with
    | center => exact absurd rfl hx
    | pt i r => rfl
  right_inv := fun ⟨_, _⟩ ↦ rfl
  continuous_toFun := by
    rw [continuous_def]
    intro W hWo
    rw [isOpen_induced_iff]
    let O : Set (Bouquet ι) :=
      ⋃ i : ι, (fun r : Ioo (0 : ℝ) 1 ↦ pt i r) ''
        (Sigma.mk (β := fun _ : ι ↦ Ioo (0 : ℝ) 1) i ⁻¹' W)
    refine ⟨O, ?_, ?_⟩
    · rw [isOpen_iff]
      intro i
      have hWi : IsOpen (Sigma.mk i ⁻¹' W) := isOpen_sigma_iff.mp hWo i
      obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.mp hWi
      have heq : petal i ⁻¹' O =
          {t : I | 0 < t.val ∧ t.val < 1} ∩ ((fun t : I ↦ t.val) ⁻¹' U) := by
        ext t
        simp only [mem_preimage, O, mem_iUnion, mem_image, mem_inter_iff, mem_ofPred_eq]
        constructor
        · rintro ⟨j, r, hrW, hsp⟩
          by_cases ht : 0 < t.val ∧ t.val < 1
          · rw [petal_of_mem_Ioo i ht.1 ht.2] at hsp
            simp only [pt.injEq] at hsp
            rcases hsp with ⟨rfl, hr_eq⟩
            have hval : r.val = t.val := congrArg Subtype.val hr_eq
            have hrU : r.val ∈ U := by
              have : r ∈ Subtype.val ⁻¹' U := hUeq.symm ▸ hrW
              exact this
            exact ⟨ht, hval ▸ hrU⟩
          · rw [petal_of_not_mem_Ioo i ht] at hsp; exact nomatch hsp
        · rintro ⟨⟨h0, h1⟩, htU⟩
          refine ⟨i, ⟨t.val, h0, h1⟩, ?_, (petal_of_mem_Ioo i h0 h1).symm⟩
          exact (Set.ext_iff.mp hUeq ⟨t.val, h0, h1⟩).mp htU
      rw [heq]
      exact ((isOpen_Ioi.preimage continuous_subtypeVal).inter
        (isOpen_Iio.preimage continuous_subtypeVal)).inter
        (hUo.preimage continuous_subtypeVal)
    · ext ⟨x, hx⟩
      cases x with
      | center => exact absurd rfl hx
      | pt i r =>
        simp only [mem_preimage, O, mem_iUnion, mem_image]
        constructor
        · rintro ⟨j, s, hsW, hEq⟩
          simp only [pt.injEq] at hEq
          rcases hEq with ⟨rfl, rfl⟩
          exact hsW
        · intro hrW
          exact ⟨i, r, hrW, rfl⟩
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_sigma fun i ↦ ?_) _
    have hfun : (fun r : Ioo (0 : ℝ) 1 ↦ pt i r) =
        fun r ↦ petal i ⟨r.val, r.property.1.le, r.property.2.le⟩ :=
      funext fun r ↦ (petal_of_mem_Ioo i (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
        r.property.1 r.property.2).symm
    rw [hfun]
    exact (continuous_petal i).comp (continuous_subtypeVal.subtype_mk _)

/-- Homeomorphism between `openMinusMidpoints ∩ openMinusCenter` and the disjoint union
`Σ _ : ι × Bool, Ioo (0 : ℝ) (1 / 2)`. -/
private def openInterHomeomorph :
    (openMinusMidpoints (ι := ι) ∩ openMinusCenter : Set (Bouquet ι)) ≃ₜ
      (Σ _ : ι × Bool, Ioo (0 : ℝ) (1 / 2)) where
  toFun x := match hx : x.val with
    | center => absurd hx x.property.2
    | pt i r =>
      if hlt : r.val < 1 / 2 then ⟨(i, false), ⟨r.val, r.property.1, hlt⟩⟩
      else
        have hrne : r.val ≠ 1 / 2 := fun h ↦ x.property.1 i (hx ▸ congrArg (pt i) (Subtype.ext h))
        ⟨(i, true), ⟨r.val - 1 / 2, by linarith [lt_of_le_of_ne (not_lt.mp hlt) hrne.symm],
          by linarith [r.property.2]⟩⟩
  invFun p :=
    match p with
    | ⟨(i, false), r⟩ =>
      ⟨pt i ⟨r.val, r.property.1, by linarith [r.property.2]⟩,
        ⟨fun j heq ↦ by
          simp only [midpoint, pt.injEq] at heq
          linarith [r.property.2, congrArg Subtype.val heq.2],
         fun h ↦ nomatch h⟩⟩
    | ⟨(i, true), r⟩ =>
      ⟨pt i ⟨r.val + 1 / 2, by linarith [r.property.1], by linarith [r.property.2]⟩,
        ⟨fun j heq ↦ by
          simp only [midpoint, pt.injEq] at heq
          linarith [r.property.1, congrArg Subtype.val heq.2],
         fun h ↦ nomatch h⟩⟩
  left_inv x := by
    rcases x with ⟨x, hxU, hxV⟩
    cases x with
    | center => exact absurd rfl hxV
    | pt i r =>
      apply Subtype.ext
      dsimp only
      split_ifs with hlt
      · rfl
      · apply congrArg (pt i); apply Subtype.ext; dsimp only; ring
  right_inv p := by
    rcases p with ⟨⟨i, b⟩, r⟩
    cases b
    · dsimp only
      rw [dite_eq_left r.property.2]
    · dsimp only
      have hnot : ¬(r.val + 1 / 2 < 1 / 2) := by linarith [r.property.1]
      rw [dite_eq_right hnot]
      congr 1; apply Subtype.ext; dsimp only; ring
  continuous_toFun := by
    rw [continuous_def]
    intro W hWo
    rw [isOpen_induced_iff]
    let O : Set (Bouquet ι) :=
      (⋃ i : ι, (fun r : Ioo (0 : ℝ) (1 / 2) ↦
          pt i ⟨r.val, r.property.1, by linarith [r.property.2]⟩) ''
        (Sigma.mk (β := fun _ : ι × Bool ↦ Ioo (0 : ℝ) (1 / 2)) (i, false) ⁻¹' W)) ∪
      (⋃ i : ι, (fun r : Ioo (0 : ℝ) (1 / 2) ↦
          pt i ⟨r.val + 1 / 2, by linarith [r.property.1], by linarith [r.property.2]⟩) ''
        (Sigma.mk (β := fun _ : ι × Bool ↦ Ioo (0 : ℝ) (1 / 2)) (i, true) ⁻¹' W))
    refine ⟨O, ?_, ?_⟩
    · rw [isOpen_iff]
      intro i
      have hWf : IsOpen (Sigma.mk (i, false) ⁻¹' W) := isOpen_sigma_iff.mp hWo (i, false)
      have hWt : IsOpen (Sigma.mk (i, true) ⁻¹' W) := isOpen_sigma_iff.mp hWo (i, true)
      obtain ⟨Uf, hUfo, hUfeq⟩ := isOpen_induced_iff.mp hWf
      obtain ⟨Ut, hUto, hUteq⟩ := isOpen_induced_iff.mp hWt
      have heq : petal i ⁻¹' O =
          ({t : I | 0 < t.val ∧ t.val < 1 / 2} ∩ ((fun t : I ↦ t.val) ⁻¹' Uf)) ∪
          ({t : I | 1 / 2 < t.val ∧ t.val < 1} ∩ ((fun t : I ↦ t.val - 1 / 2) ⁻¹' Ut)) := by
        ext t
        simp only [mem_preimage, O, mem_union, mem_iUnion, mem_image, mem_inter_iff, mem_ofPred_eq]
        constructor
        · rintro (⟨j, r, hrW, hsp⟩ | ⟨j, r, hrW, hsp⟩)
          · by_cases ht : 0 < t.val ∧ t.val < 1
            · rw [petal_of_mem_Ioo i ht.1 ht.2] at hsp
              simp only [pt.injEq] at hsp
              rcases hsp with ⟨rfl, hr_eq⟩
              have hval : r.val = t.val := congrArg Subtype.val hr_eq
              have hrU : r.val ∈ Uf := (Set.ext_iff.mp hUfeq r).mpr hrW
              left; exact ⟨⟨ht.1, hval ▸ r.property.2⟩, hval ▸ hrU⟩
            · rw [petal_of_not_mem_Ioo i ht] at hsp; exact nomatch hsp
          · by_cases ht : 0 < t.val ∧ t.val < 1
            · rw [petal_of_mem_Ioo i ht.1 ht.2] at hsp
              simp only [pt.injEq] at hsp
              rcases hsp with ⟨rfl, hr_eq⟩
              have hval : r.val + 1 / 2 = t.val := congrArg Subtype.val hr_eq
              have hrU : r.val ∈ Ut := (Set.ext_iff.mp hUteq r).mpr hrW
              right
              refine ⟨⟨by linarith [r.property.1], ht.2⟩, ?_⟩
              have : t.val - 1 / 2 = r.val := by linarith
              rwa [this]
            · rw [petal_of_not_mem_Ioo i ht] at hsp; exact nomatch hsp
        · rintro (⟨⟨h0, hlt⟩, htU⟩ | ⟨⟨hgt, h1⟩, htU⟩)
          · left
            refine ⟨i, ⟨t.val, h0, hlt⟩, (Set.ext_iff.mp hUfeq ⟨t.val, h0, hlt⟩).mp htU, ?_⟩
            exact (petal_of_mem_Ioo i h0 (by linarith)).symm
          · right
            refine ⟨i, ⟨t.val - 1 / 2, by linarith, by linarith⟩,
              (Set.ext_iff.mp hUteq ⟨t.val - 1 / 2, by linarith, by linarith⟩).mp htU, ?_⟩
            have h0 : 0 < t.val := by linarith
            rw [petal_of_mem_Ioo i h0 h1]
            apply congrArg (pt i); apply Subtype.ext; dsimp only; ring
      rw [heq]
      exact (((isOpen_Ioi.preimage continuous_subtypeVal).inter
          (isOpen_Iio.preimage continuous_subtypeVal)).inter
          (hUfo.preimage continuous_subtypeVal)).union
        (((isOpen_Ioi.preimage continuous_subtypeVal).inter
          (isOpen_Iio.preimage continuous_subtypeVal)).inter
          (hUto.preimage (continuous_subtypeVal.sub continuous_const)))
    · ext p
      rcases p with ⟨x, hx⟩
      have hxU : x ∈ openMinusMidpoints := hx.1
      have hxV : x ∈ openMinusCenter := hx.2
      cases x with
      | center => exact absurd rfl hxV
      | pt i r =>
        simp only [mem_preimage, O, mem_union, mem_iUnion, mem_image]
        have hrne : r.val ≠ 1 / 2 := fun h ↦ hxU i (congrArg (pt i) (Subtype.ext h))
        constructor
        · rintro (⟨j, s, hsW, hEq⟩ | ⟨j, s, hsW, hEq⟩)
          · simp only [pt.injEq] at hEq
            rcases hEq with ⟨rfl, hr_eq⟩
            have hval : s.val = r.val := congrArg Subtype.val hr_eq
            have hlt : r.val < 1 / 2 := hval ▸ s.property.2
            change (if hlt' : r.val < 1 / 2 then _ else _) ∈ W
            rw [dite_eq_left hlt]
            have hseq : (⟨r.val, r.property.1, hlt⟩ : Ioo (0 : ℝ) (1 / 2)) = s :=
              Subtype.ext hval.symm
            rwa [hseq]
          · simp only [pt.injEq] at hEq
            rcases hEq with ⟨rfl, hr_eq⟩
            have hval : s.val + 1 / 2 = r.val := congrArg Subtype.val hr_eq
            have hnot : ¬(r.val < 1 / 2) := by linarith [s.property.1]
            change (if hlt' : r.val < 1 / 2 then _ else _) ∈ W
            rw [dite_eq_right hnot]
            have hseq : (⟨r.val - 1 / 2, by linarith [s.property.1],
                by linarith [r.property.2]⟩ : Ioo (0 : ℝ) (1 / 2)) = s :=
              Subtype.ext (by dsimp only; linarith)
            rwa [hseq]
        · intro hmem
          change (if hlt' : r.val < 1 / 2 then _ else _) ∈ W at hmem
          by_cases hlt : r.val < 1 / 2
          · rw [dite_eq_left hlt] at hmem
            left
            exact ⟨i, ⟨r.val, r.property.1, hlt⟩, hmem, rfl⟩
          · rw [dite_eq_right hlt] at hmem
            right
            refine ⟨i, ⟨r.val - 1 / 2, by linarith [lt_of_le_of_ne (not_lt.mp hlt) hrne.symm],
              by linarith [r.property.2]⟩, hmem, ?_⟩
            apply congrArg (pt i); apply Subtype.ext; dsimp only; ring
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_sigma fun ⟨i, b⟩ ↦ ?_) _
    cases b
    · have hfun : (fun r : Ioo (0 : ℝ) (1 / 2) ↦
          pt i ⟨r.val, r.property.1, by linarith [r.property.2]⟩) =
          fun r ↦ petal i ⟨r.val, r.property.1.le, by linarith [r.property.2]⟩ :=
        funext fun r ↦ (petal_of_mem_Ioo i
          (t := ⟨r.val, r.property.1.le, by linarith [r.property.2]⟩)
          r.property.1 (by linarith [r.property.2])).symm
      rw [hfun]
      exact (continuous_petal i).comp (continuous_subtypeVal.subtype_mk _)
    · have hfun : (fun r : Ioo (0 : ℝ) (1 / 2) ↦
          pt i ⟨r.val + 1 / 2, by linarith [r.property.1], by linarith [r.property.2]⟩) =
          fun r ↦ petal i ⟨r.val + 1 / 2, by linarith [r.property.1], by linarith [r.property.2]⟩ :=
        funext fun r ↦ (petal_of_mem_Ioo i
          (t := ⟨r.val + 1 / 2, by linarith [r.property.1], by linarith [r.property.2]⟩)
          (by linarith [r.property.1]) (by linarith [r.property.2])).symm
      rw [hfun]
      exact (continuous_petal i).comp
        ((continuous_subtypeVal.add continuous_const).subtype_mk _)

/-- For any commutative ring `R`, any index type `ι`, and every `n ≥ 2`, the `n`-th singular
homology of `Bouquet ι` vanishes. -/
theorem singularHomology_ge_two_subsingleton (R : Type) [CommRing R] {n : ℕ} (hn : 2 ≤ n) :
    Subsingleton (SingularHomology R (Bouquet ι) n) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hm : 1 ≤ m := by omega
  let U : Set (Bouquet ι) := openMinusMidpoints
  let V : Set (Bouquet ι) := openMinusCenter
  have hU : IsOpen U := isOpen_openMinusMidpoints
  have hV : IsOpen V := isOpen_openMinusCenter
  have hUV : U ∪ V = Set.univ := openMinusMidpoints_union_openMinusCenter
  have hU_sub : Subsingleton (SingularHomology R (U : Set (Bouquet ι)) (m + 1)) := by
    have : ContractibleSpace (U : Set (Bouquet ι)) := contractibleSpace_openMinusMidpoints
    exact contractible_singularHomology_subsingleton R (by omega)
  have hV_sub : Subsingleton (SingularHomology R (V : Set (Bouquet ι)) (m + 1)) := by
    have : ContractibleSpace (ULift.{u} (Ioo (0 : ℝ) 1)) :=
      (Homeomorph.contractibleSpace_iff Homeomorph.ulift).mpr (contractibleSpace_Ioo zero_lt_one)
    have hsig := sigma_contractible_singularHomology_subsingleton R (ι := ι)
      (Y := ULift.{u} (Ioo (0 : ℝ) 1)) (k := m + 1) (by omega)
    let eLift : (Σ _ : ι, Ioo (0 : ℝ) 1) ≃ₜ (Σ _ : ι, ULift.{u} (Ioo (0 : ℝ) 1)) :=
      { toFun := fun ⟨i, r⟩ ↦ ⟨i, ULift.up r⟩
        invFun := fun ⟨i, r⟩ ↦ ⟨i, r.down⟩
        left_inv := fun ⟨_, _⟩ ↦ rfl
        right_inv := fun ⟨_, _⟩ ↦ rfl
        continuous_toFun := continuous_sigma fun i ↦
          continuous_sigmaMk.comp Homeomorph.ulift.symm.continuous
        continuous_invFun := continuous_sigma fun i ↦
          continuous_sigmaMk.comp Homeomorph.ulift.continuous }
    exact (homotopyEquivSingularHomologyEquiv R
      (openMinusCenterHomeomorph.trans eLift).toHomotopyEquiv (m + 1)).toEquiv.subsingleton
  have hUV_sub : Subsingleton (SingularHomology R (U ∩ V : Set (Bouquet ι)) m) := by
    have : ContractibleSpace (ULift.{u} (Ioo (0 : ℝ) (1 / 2))) :=
      (Homeomorph.contractibleSpace_iff Homeomorph.ulift).mpr
        (contractibleSpace_Ioo (by norm_num))
    have hsig := sigma_contractible_singularHomology_subsingleton R (ι := ι × Bool)
      (Y := ULift.{u} (Ioo (0 : ℝ) (1 / 2))) (k := m) hm
    let eLift : (Σ _ : ι × Bool, Ioo (0 : ℝ) (1 / 2)) ≃ₜ
        (Σ _ : ι × Bool, ULift.{u} (Ioo (0 : ℝ) (1 / 2))) :=
      { toFun := fun ⟨p, r⟩ ↦ ⟨p, ULift.up r⟩
        invFun := fun ⟨p, r⟩ ↦ ⟨p, r.down⟩
        left_inv := fun ⟨_, _⟩ ↦ rfl
        right_inv := fun ⟨_, _⟩ ↦ rfl
        continuous_toFun := continuous_sigma fun p ↦
          continuous_sigmaMk.comp Homeomorph.ulift.symm.continuous
        continuous_invFun := continuous_sigma fun p ↦
          continuous_sigmaMk.comp Homeomorph.ulift.continuous }
    exact (homotopyEquivSingularHomologyEquiv R
      (openInterHomeomorph.trans eLift).toHomotopyEquiv m).toEquiv.subsingleton
  refine ⟨fun a b ↦ ?_⟩
  have hdiff : mayerVietorisBoundary R hU hV hUV m (a - b) = 0 := Subsingleton.elim _ _
  obtain ⟨p, hp⟩ := (mayerVietoris_exact_right R hU hV hUV m (a - b)).mp hdiff
  have hp0 : p = 0 := Subsingleton.elim p 0
  rw [hp0, map_zero] at hp
  exact sub_eq_zero.mp hp.symm

/-- First integral singular homology of `Bouquet ι` is linearly equivalent to `ι →₀ ℤ`
(via the Hurewicz isomorphism and `π₁(Bouquet ι) ≃* FreeGroup ι`). -/
def singularHomologyOneIntEquiv : SingularHomology ℤ (Bouquet ι) 1 ≃ₗ[ℤ] (ι →₀ ℤ) :=
  let eMul : Multiplicative (SingularHomology ℤ (Bouquet ι) 1) ≃* Multiplicative (ι →₀ ℤ) :=
    (hurewiczH1 (X := Bouquet ι) center).symm.trans <|
      (fundamentalGroupMulEquiv.abelianizationCongr).trans (freeGroupAbelianizationEquiv ι)
  (MulEquiv.toAdditive eMul).toIntLinearEquiv

/-- `Bouquet ι` has torsion-free integral homology in every degree. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace (Bouquet ι) := by
  refine ⟨fun n x k hk hkx ↦ ?_⟩
  match n with
  | 0 =>
    let φ := pathConnectedSingularHomologyZeroEquiv ℤ (X := Bouquet ι)
    apply φ.injective
    rw [map_zero]
    have h0 : k • φ x = 0 := by rw [← map_nsmul, hkx, map_zero]
    rw [nsmul_eq_mul] at h0
    exact (mul_eq_zero.mp h0).resolve_left (Nat.cast_ne_zero.mpr hk)
  | 1 =>
    let φ := singularHomologyOneIntEquiv (ι := ι)
    apply φ.injective
    rw [map_zero]
    have h0 : k • φ x = 0 := by rw [← map_nsmul, hkx, map_zero]
    ext i
    have hi := Finsupp.ext_iff.mp h0 i
    simp only [Finsupp.coe_smul, Pi.smul_apply, Finsupp.coe_zero, Pi.zero_apply, nsmul_eq_mul] at hi
    exact (mul_eq_zero.mp hi).resolve_left (Nat.cast_ne_zero.mpr hk)
  | m + 2 =>
    have := singularHomology_ge_two_subsingleton (ι := ι) ℤ (n := m + 2) (by omega)
    exact Subsingleton.elim x 0

/-- When `ι` is nonempty, `Bouquet ι` does not have trivial first integral homology. -/
theorem not_trivialFirstHomologySpace [Nonempty ι] :
    ¬TrivialFirstHomologySpace (Bouquet ι) := by
  intro htriv
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  have : Subsingleton (SingularHomology ℤ (Bouquet ι) 1) := htriv.out
  have : Subsingleton (ι →₀ ℤ) := singularHomologyOneIntEquiv.symm.toEquiv.subsingleton
  have h0 : (Finsupp.single i₀ (1 : ℤ)) = 0 := Subsingleton.elim _ _
  have h1 := Finsupp.ext_iff.mp h0 i₀
  simp only [Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply, one_ne_zero] at h1

/-- When `ι` is nonempty, `Bouquet ι` is not integrally acyclic. -/
theorem not_acyclicSpace [Nonempty ι] : ¬AcyclicSpace (Bouquet ι) := fun _ ↦
  not_trivialFirstHomologySpace (ι := ι) CWComplexes.acyclic_trivialFirstHomology

/-- When `ι` is nonempty (`ι : Type`), `Bouquet ι` is not rationally acyclic. -/
theorem not_rationallyAcyclicSpace {ι : Type} [Nonempty ι] :
    ¬RationallyAcyclicSpace (Bouquet ι) := by
  intro hrat
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  have hsub : Subsingleton (SingularHomology ℚ (Bouquet ι) 1) := hrat.vanish 1 le_rfl
  let incl : C(Circle, Bouquet ι) := ⟨petalCircle i₀, continuous_petalCircle i₀⟩
  let retr : C(Bouquet ι, Circle) := ⟨retractCircle i₀, continuous_retractCircle i₀⟩
  have hcomp : retr.comp incl = ContinuousMap.id Circle :=
    ContinuousMap.ext fun z ↦ retractCircle_petalCircle_self i₀ z
  have hmap : singularHomologyMap ℚ incl 1 ≫ singularHomologyMap ℚ retr 1 =
      𝟙 (SingularHomology ℚ Circle 1) := by
    rw [← singularHomologyMap_comp, hcomp, singularHomologyMap_id]
  let eC := (singularHomologyCircleEquiv ℚ).2.1
  let c : SingularHomology ℚ Circle 1 := eC.symm 1
  have hc0 : singularHomologyMap ℚ incl 1 c = 0 := Subsingleton.elim _ _
  have h1 : c = 0 := by
    have := congrArg (fun f : SingularHomology ℚ Circle 1 ⟶ _ ↦ f c) hmap
    simpa only [ModuleCat.hom_id, LinearMap.id_coe, id_eq, ModuleCat.hom_comp, LinearMap.coe_comp,
        Function.comp_apply, hc0, map_zero] using this.symm
  have hne : eC c = 1 := eC.apply_symm_apply 1
  rw [h1, map_zero] at hne
  exact zero_ne_one hne

/-- When `ι` is finite, `Bouquet ι` has finitely generated total integral homology. -/
theorem finitelyGeneratedHomologySpace [Finite ι] :
    FinitelyGeneratedHomologySpace (Bouquet ι) := by
  refine ⟨⟨2, fun n hn ↦ singularHomology_ge_two_subsingleton ℤ hn⟩, fun n ↦ ?_⟩
  match n with
  | 0 => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ (X := Bouquet ι)).symm
  | 1 =>
    have : Module.Finite ℤ (ι →₀ ℤ) :=
      Module.Finite.equiv (Finsupp.linearEquivFunOnFinite ℤ ℤ ι).symm
    exact Module.Finite.equiv (singularHomologyOneIntEquiv (ι := ι)).symm
  | m + 2 =>
    have := singularHomology_ge_two_subsingleton (ι := ι) ℤ (n := m + 2) (by omega)
    exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩

/-- When `ι` is infinite, `Bouquet ι` does not have finitely generated integral homology. -/
theorem not_finitelyGeneratedHomologySpace [Infinite ι] :
    ¬FinitelyGeneratedHomologySpace (Bouquet ι) := by
  classical
  intro hfg
  have : Module.Finite ℤ (SingularHomology ℤ (Bouquet ι) 1) := hfg.fg 1
  have hfin : Module.Finite ℤ (ι →₀ ℤ) := Module.Finite.equiv singularHomologyOneIntEquiv
  obtain ⟨S, hS⟩ := hfin.fg_top
  let used : Set ι := ⋃ f ∈ S, (f.support : Set ι)
  have hused_fin : used.Finite := S.finite_toSet.biUnion fun f _ ↦ f.support.finite_toSet
  obtain ⟨i₀, hi₀⟩ := hused_fin.exists_notMem
  have hmem : Finsupp.single i₀ (1 : ℤ) ∈ Submodule.span ℤ (S : Set (ι →₀ ℤ)) := by
    rw [hS]; trivial
  have hzero : ∀ g ∈ Submodule.span ℤ (S : Set (ι →₀ ℤ)), g i₀ = 0 := by
    intro g hg
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hg
    · intro f hf
      by_contra hne
      exact hi₀ (mem_biUnion hf (Finsupp.mem_support_iff.mpr hne))
    · simp only [Finsupp.coe_zero, Pi.zero_apply]
    · intro a b _ _ ha hb; simp only [Finsupp.coe_add, Pi.add_apply, ha, hb, add_zero]
    · intro c a _ ha; simp only [Finsupp.coe_smul, Pi.smul_apply, ha, Int.zsmul_eq_mul, mul_zero]
  have h1 := hzero _ hmem
  simp only [Finsupp.single_eq_same, one_ne_zero] at h1

/-- When `ι` is infinite (`ι : Type`), `Bouquet ι` has infinite-dimensional first rational homology
and hence does not have vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace_of_infinite {ι : Type} [Infinite ι] :
    ¬EulerCharacteristicZeroSpace (Bouquet ι) := by
  classical
  intro heul
  obtain ⟨_, _, hfin, _⟩ := heul.out
  have hfin1 : Module.Finite ℚ (SingularHomology ℚ (Bouquet ι) 1) := hfin 1
  let eC := (singularHomologyCircleEquiv ℚ).2.1
  let c : SingularHomology ℚ Circle 1 := eC.symm 1
  let incl (i : ι) : C(Circle, Bouquet ι) := ⟨petalCircle i, continuous_petalCircle i⟩
  let retr (i : ι) : C(Bouquet ι, Circle) := ⟨retractCircle i, continuous_retractCircle i⟩
  let v (i : ι) : SingularHomology ℚ (Bouquet ι) 1 := singularHomologyMap ℚ (incl i) 1 c
  let φ (i : ι) : SingularHomology ℚ (Bouquet ι) 1 →ₗ[ℚ] ℚ :=
    eC.toLinearMap.comp (singularHomologyMap ℚ (retr i) 1).hom
  have hφ_self : ∀ i : ι, φ i (v i) = 1 := fun i ↦ by
    have hcomp : (retr i).comp (incl i) = ContinuousMap.id Circle :=
      ContinuousMap.ext fun z ↦ retractCircle_petalCircle_self i z
    have hmap : singularHomologyMap ℚ (incl i) 1 ≫ singularHomologyMap ℚ (retr i) 1 =
        𝟙 (SingularHomology ℚ Circle 1) := by
      rw [← singularHomologyMap_comp, hcomp, singularHomologyMap_id]
    have h1 := congrArg (fun f : SingularHomology ℚ Circle 1 ⟶ _ ↦ f c) hmap
    change eC ((singularHomologyMap ℚ (incl i) 1 ≫ singularHomologyMap ℚ (retr i) 1) c) = 1
    rw [h1]
    exact eC.apply_symm_apply 1
  have hφ_ne : ∀ i j : ι, j ≠ i → φ i (v j) = 0 := fun i j hji ↦ by
    have hcomp : (retr i).comp (incl j) = ContinuousMap.const Circle (1 : Circle) :=
      ContinuousMap.ext fun z ↦ retractCircle_petalCircle_ne hji z
    let p : C(Circle, PUnit) := ContinuousMap.const Circle PUnit.unit
    let q : C(PUnit, Circle) := ContinuousMap.const PUnit (1 : Circle)
    have hfac : (retr i).comp (incl j) = q.comp p := hcomp
    have hmap : singularHomologyMap ℚ (incl j) 1 ≫ singularHomologyMap ℚ (retr i) 1 =
        singularHomologyMap ℚ p 1 ≫ singularHomologyMap ℚ q 1 := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hfac]
    have hsub : Subsingleton (SingularHomology ℚ PUnit 1) :=
      totallyDisconnected_singularHomology_subsingleton ℚ le_rfl
    have hp0 : singularHomologyMap ℚ p 1 c = 0 := Subsingleton.elim _ _
    change eC ((singularHomologyMap ℚ (incl j) 1 ≫ singularHomologyMap ℚ (retr i) 1) c) = 0
    rw [hmap]
    change eC (singularHomologyMap ℚ q 1 (singularHomologyMap ℚ p 1 c)) = 0
    rw [hp0, map_zero, map_zero]
  have hli : LinearIndependent ℚ v := by
    rw [linearIndependent_iff']
    intro s g hsum i hi
    have h0 := congrArg (φ i) hsum
    rw [map_sum, map_zero] at h0
    have hterm : ∑ j ∈ s, φ i (g j • v j) = g i := by
      rw [Finset.sum_eq_single i]
      · rw [map_smul, hφ_self, smul_eq_mul, mul_one]
      · intro j _ hji; rw [map_smul, hφ_ne i j hji, smul_zero]
      · intro hnot; exact (hnot hi).elim
    rw [hterm] at h0
    exact h0
  let f : (ι →₀ ℚ) →ₗ[ℚ] SingularHomology ℚ (Bouquet ι) 1 := Finsupp.linearCombination ℚ v
  have hfin_range : Module.Finite ℚ (LinearMap.range f) := inferInstance
  have hfin_fs : Module.Finite ℚ (ι →₀ ℚ) :=
    Module.Finite.equiv (LinearEquiv.ofInjective f hli).symm
  obtain ⟨S, hS⟩ := hfin_fs.fg_top
  let used : Set ι := ⋃ g ∈ S, (g.support : Set ι)
  have hused_fin : used.Finite := S.finite_toSet.biUnion fun g _ ↦ g.support.finite_toSet
  obtain ⟨i₀, hi₀⟩ := hused_fin.exists_notMem
  have hmem : Finsupp.single i₀ (1 : ℚ) ∈ Submodule.span ℚ (S : Set (ι →₀ ℚ)) := by
    rw [hS]; trivial
  have hzero : ∀ g ∈ Submodule.span ℚ (S : Set (ι →₀ ℚ)), g i₀ = 0 := by
    intro g hg
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hg
    · intro k hk
      by_contra hne
      exact hi₀ (mem_biUnion hk (Finsupp.mem_support_iff.mpr hne))
    · simp only [Finsupp.coe_zero, Pi.zero_apply]
    · intro a b _ _ ha hb; simp only [Finsupp.coe_add, Pi.add_apply, ha, hb, add_zero]
    · intro c a _ ha; simp only [Finsupp.coe_smul, Pi.smul_apply, ha, smul_eq_mul, mul_zero]
  have h1 := hzero _ hmem
  simp only [Finsupp.single_eq_same, one_ne_zero] at h1

/-- First rational Betti number of `FigureEight = Bouquet Bool` is `2`, computed via
Mayer–Vietoris rank-nullity. -/
theorem finrank_singularHomology_rat_one_figureEight :
    Module.finrank ℚ (SingularHomology ℚ FigureEight 1) = 2 := by
  let U : Set FigureEight := openMinusMidpoints
  let V : Set FigureEight := openMinusCenter
  have hU : IsOpen U := isOpen_openMinusMidpoints
  have hV : IsOpen V := isOpen_openMinusCenter
  have hUV : U ∪ V = Set.univ := openMinusMidpoints_union_openMinusCenter
  have hU_cnt : ContractibleSpace (U : Set FigureEight) := contractibleSpace_openMinusMidpoints
  have hU_pc : PathConnectedSpace (U : Set FigureEight) := inferInstance
  have hIoo1 : ContractibleSpace (Ioo (0 : ℝ) 1) := contractibleSpace_Ioo zero_lt_one
  have hIoo2 : ContractibleSpace (Ioo (0 : ℝ) (1 / 2)) := contractibleSpace_Ioo (by norm_num)
  -- `H_0(U; ℚ) ≃ ℚ` (dim 1), `H_0(V; ℚ) ≃ ℚ × ℚ` (dim 2), `H_0(U ∩ V; ℚ) ≃ ℚ⁴` (dim 4).
  let eU0 : SingularHomology ℚ (U : Set FigureEight) 0 ≃ₗ[ℚ] ℚ :=
    pathConnectedSingularHomologyZeroEquiv ℚ
  let eV_homeo : (V : Set FigureEight) ≃ₜ Bool × Ioo (0 : ℝ) 1 :=
    openMinusCenterHomeomorph.trans
      { toFun := fun ⟨b, r⟩ ↦ (b, r)
        invFun := fun ⟨b, r⟩ ↦ ⟨b, r⟩
        left_inv := fun ⟨_, _⟩ ↦ rfl
        right_inv := fun ⟨_, _⟩ ↦ rfl
        continuous_toFun := continuous_sigma fun _ ↦ continuous_const.prodMk continuous_id
        continuous_invFun := by
          rw [continuous_iff_continuousAt]
          rintro ⟨b₀, r₀⟩
          refine ContinuousAt.congr
            (f := fun p : Bool × Ioo (0 : ℝ) 1 ↦ (⟨b₀, p.2⟩ : Σ _ : Bool, _))
            (continuous_sigmaMk.comp continuous_snd).continuousAt ?_
          filter_upwards [(isOpen_discrete {b₀}).prod isOpen_univ |>.mem_nhds ⟨rfl, trivial⟩]
            with ⟨b, r⟩ ⟨hb, _⟩
          cases hb; rfl }
  let eV0 : SingularHomology ℚ (V : Set FigureEight) 0 ≃ₗ[ℚ] ℚ × ℚ :=
    (homotopyEquivSingularHomologyEquiv ℚ eV_homeo.toHomotopyEquiv 0).trans <|
      (boolProdSingularHomologyEquiv ℚ (Ioo (0 : ℝ) 1) 0).symm.trans <|
        (pathConnectedSingularHomologyZeroEquiv ℚ).prodCongr
          (pathConnectedSingularHomologyZeroEquiv ℚ)
  let eUV_homeo : (U ∩ V : Set FigureEight) ≃ₜ Bool × (Bool × Ioo (0 : ℝ) (1 / 2)) :=
    openInterHomeomorph.trans
      { toFun := fun ⟨⟨b₁, b₂⟩, r⟩ ↦ (b₁, (b₂, r))
        invFun := fun ⟨b₁, ⟨b₂, r⟩⟩ ↦ ⟨(b₁, b₂), r⟩
        left_inv := fun ⟨⟨_, _⟩, _⟩ ↦ rfl
        right_inv := fun ⟨_, ⟨_, _⟩⟩ ↦ rfl
        continuous_toFun := continuous_sigma fun _ ↦
          continuous_const.prodMk (continuous_const.prodMk continuous_id)
        continuous_invFun := by
          rw [continuous_iff_continuousAt]
          rintro ⟨b₁, ⟨b₂, r₀⟩⟩
          refine ContinuousAt.congr
            (f := fun p : Bool × (Bool × Ioo (0 : ℝ) (1 / 2)) ↦
              (⟨(b₁, b₂), p.2.2⟩ : Σ _ : Bool × Bool, _))
            (continuous_sigmaMk.comp (continuous_snd.comp continuous_snd)).continuousAt ?_
          have hopen : IsOpen (({b₁} : Set Bool) ×ˢ
              (({b₂} : Set Bool) ×ˢ (Set.univ : Set (Ioo (0 : ℝ) (1 / 2))))) :=
            (isOpen_discrete _).prod ((isOpen_discrete _).prod isOpen_univ)
          filter_upwards [hopen.mem_nhds ⟨rfl, rfl, trivial⟩] with ⟨a₁, ⟨a₂, r⟩⟩ ⟨h1, h2, _⟩
          cases h1; cases h2; rfl }
  let eUV0 : SingularHomology ℚ (U ∩ V : Set FigureEight) 0 ≃ₗ[ℚ] (ℚ × ℚ) × (ℚ × ℚ) :=
    (homotopyEquivSingularHomologyEquiv ℚ eUV_homeo.toHomotopyEquiv 0).trans <|
      (boolProdSingularHomologyEquiv ℚ (Bool × Ioo (0 : ℝ) (1 / 2)) 0).symm.trans <|
        ((boolProdSingularHomologyEquiv ℚ (Ioo (0 : ℝ) (1 / 2)) 0).symm.trans <|
          (pathConnectedSingularHomologyZeroEquiv ℚ).prodCongr
            (pathConnectedSingularHomologyZeroEquiv ℚ)).prodCongr
        ((boolProdSingularHomologyEquiv ℚ (Ioo (0 : ℝ) (1 / 2)) 0).symm.trans <|
          (pathConnectedSingularHomologyZeroEquiv ℚ).prodCongr
            (pathConnectedSingularHomologyZeroEquiv ℚ))
  let eX0 : SingularHomology ℚ FigureEight 0 ≃ₗ[ℚ] ℚ :=
    pathConnectedSingularHomologyZeroEquiv ℚ
  have hfinU0 : Module.Finite ℚ (SingularHomology ℚ (U : Set FigureEight) 0) :=
    Module.Finite.equiv eU0.symm
  have hfinV0 : Module.Finite ℚ (SingularHomology ℚ (V : Set FigureEight) 0) :=
    Module.Finite.equiv eV0.symm
  have hfinUV0 : Module.Finite ℚ (SingularHomology ℚ (U ∩ V : Set FigureEight) 0) :=
    Module.Finite.equiv eUV0.symm
  have hfinX0 : Module.Finite ℚ (SingularHomology ℚ FigureEight 0) :=
    Module.Finite.equiv eX0.symm
  have hdimU0 : Module.finrank ℚ (SingularHomology ℚ (U : Set FigureEight) 0) = 1 := by
    rw [eU0.finrank_eq]; exact Module.finrank_self ℚ
  have hdimV0 : Module.finrank ℚ (SingularHomology ℚ (V : Set FigureEight) 0) = 2 := by
    rw [eV0.finrank_eq, Module.finrank_prod, Module.finrank_self]
  have hdimUV0 : Module.finrank ℚ (SingularHomology ℚ (U ∩ V : Set FigureEight) 0) = 4 := by
    rw [eUV0.finrank_eq, Module.finrank_prod, Module.finrank_prod, Module.finrank_self]
  have hdimX0 : Module.finrank ℚ (SingularHomology ℚ FigureEight 0) = 1 := by
    rw [eX0.finrank_eq]; exact Module.finrank_self ℚ
  -- `H_1(U; ℚ) = 0` and `H_1(V; ℚ) = 0`, so `δ : H_1(X; ℚ) → H_0(U ∩ V; ℚ)` is injective.
  have hU1_sub : Subsingleton (SingularHomology ℚ (U : Set FigureEight) 1) :=
    contractible_singularHomology_subsingleton ℚ le_rfl
  have hV1_sub : Subsingleton (SingularHomology ℚ (V : Set FigureEight) 1) := by
    have hsig := sigma_contractible_singularHomology_subsingleton ℚ (ι := Bool)
      (Y := Ioo (0 : ℝ) 1) (k := 1) le_rfl
    exact (homotopyEquivSingularHomologyEquiv ℚ
      openMinusCenterHomeomorph.toHomotopyEquiv 1).toEquiv.subsingleton
  let fIn := mayerVietorisIn ℚ U V 0
  let fOut := mayerVietorisOut ℚ U V 0
  let fDel := mayerVietorisBoundary ℚ hU hV hUV 0
  have hdel_inj : Injective fDel := fun x y hxy ↦ by
    have h0 : fDel (x - y) = 0 := by rw [map_sub, hxy, sub_self]
    obtain ⟨p, hp⟩ := (mayerVietoris_exact_right ℚ hU hV hUV 0 (x - y)).mp h0
    have hp0 : p = 0 := Subsingleton.elim p 0
    rw [hp0, map_zero] at hp
    exact sub_eq_zero.mp hp.symm
  have hdel_range : LinearMap.range fDel = LinearMap.ker fIn := by
    ext y
    exact ⟨fun ⟨x, hx⟩ ↦ (mayerVietoris_exact_left ℚ hU hV hUV 0 y).mpr ⟨x, hx⟩,
      fun hy ↦ (mayerVietoris_exact_left ℚ hU hV hUV 0 y).mp hy⟩
  have hin_range : LinearMap.range fIn = LinearMap.ker fOut := by
    ext y
    exact ⟨fun ⟨x, hx⟩ ↦ (mayerVietoris_exact_mid ℚ hU hV hUV 0 y).mpr ⟨x, hx⟩,
      fun hy ↦ (mayerVietoris_exact_mid ℚ hU hV hUV 0 y).mp hy⟩
  have hout_range : LinearMap.range fOut = ⊤ :=
    LinearMap.range_eq_top.mpr (mayerVietoris_surjective_zero ℚ hU hV hUV)
  have hrn_out := LinearMap.finrank_range_add_finrank_ker fOut
  have hrn_in := LinearMap.finrank_range_add_finrank_ker fIn
  have hdim_rout : Module.finrank ℚ (LinearMap.range fOut) = 1 := by
    rw [hout_range, finrank_top, hdimX0]
  have hdim_kout : Module.finrank ℚ (LinearMap.ker fOut) = 2 := by
    rw [Module.finrank_prod, hdimU0, hdimV0, hdim_rout] at hrn_out
    omega
  have hdim_kin : Module.finrank ℚ (LinearMap.ker fIn) = 2 := by
    rw [hin_range, hdim_kout, hdimUV0] at hrn_in
    omega
  have hfdel : Module.finrank ℚ (SingularHomology ℚ FigureEight 1) =
      Module.finrank ℚ (LinearMap.range fDel) :=
    (LinearEquiv.ofInjective fDel hdel_inj).finrank_eq
  rw [hfdel, hdel_range, hdim_kin]

/-- `FigureEight` does not have vanishing Euler characteristic (`χ = 1 - 2 = -1 ≠ 0`). -/
theorem not_eulerCharacteristicZeroSpace_figureEight :
    ¬EulerCharacteristicZeroSpace FigureEight := by
  intro ⟨N, hvan, _, hsum⟩
  have hdim0 : Module.finrank ℚ (SingularHomology ℚ FigureEight 0) = 1 := by
    rw [(pathConnectedSingularHomologyZeroEquiv ℚ (X := FigureEight)).finrank_eq]
    exact Module.finrank_self ℚ
  have hdim1 : Module.finrank ℚ (SingularHomology ℚ FigureEight 1) = 2 :=
    finrank_singularHomology_rat_one_figureEight
  have hN2 : 2 ≤ N := by
    by_contra hlt
    have h1N : N ≤ 1 := by omega
    have hsub1 : Subsingleton (SingularHomology ℚ FigureEight 1) := hvan 1 h1N
    have h0 : Module.finrank ℚ (SingularHomology ℚ FigureEight 1) = 0 :=
      Module.finrank_zero_of_subsingleton
    omega
  have hsplit : ∑ n ∈ Finset.range N,
      (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ FigureEight n) : ℤ) =
      ∑ n ∈ Finset.range 2,
      (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ FigureEight n) : ℤ) := by
    symm
    refine Finset.sum_subset (Finset.range_mono hN2) fun n _ hn2 ↦ ?_
    have hge : 2 ≤ n := by
      simp only [Finset.mem_range, not_lt] at hn2; exact hn2
    have : Subsingleton (SingularHomology ℚ FigureEight n) :=
      singularHomology_ge_two_subsingleton ℚ hge
    simp only [Int.reduceNeg, Module.finrank_zero_of_subsingleton, CharP.cast_eq_zero, mul_zero]
  rw [hsplit, Finset.sum_range_succ, Finset.sum_range_one, hdim0, hdim1] at hsum
  norm_num at hsum

end Bouquet

end BouquetHomology

end TopologyByExample
