/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Probability.ProductMeasure
public import TopologyByExample.Spaces.OmegaOne

/-!
# Sets which depend on few coordinates

We consider the product `Pt` of `ℵ₁` two-point spaces. An open set which depends only on a countable
set of coordinates is the union of an increasing sequence of clopen sets, each of which depends on
finitely many of these coordinates. The product `coins` of the uniform measures gives half of the
measure of a set which does not depend on the coordinate `a` to each of the two values at `a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology MeasureTheory Filter
open scoped ENNReal

namespace TopologyByExample.ConeSpaces

/-- The product of `ℵ₁` two-point spaces. -/
abbrev Pt : Type := OmegaOne → Bool

/-- The set `A` depends only on the coordinates in `s`. -/
def Det (s : Set OmegaOne) (A : Set Pt) : Prop :=
  ∀ ⦃x y : Pt⦄, (∀ i ∈ s, x i = y i) → x ∈ A → y ∈ A

variable {s t : Set OmegaOne} {A B : Set Pt}

namespace Det

theorem iff (h : Det s A) {x y : Pt} (hxy : ∀ i ∈ s, x i = y i) : x ∈ A ↔ y ∈ A :=
  ⟨h hxy, h fun i hi ↦ (hxy i hi).symm⟩

theorem mono (h : Det s A) (hst : s ⊆ t) : Det t A := fun _ _ hxy ↦ h fun i hi ↦ hxy i (hst hi)

theorem compl (h : Det s A) : Det s Aᶜ := fun _ _ hxy hx hy ↦ hx ((h.iff hxy).2 hy)

theorem inter (h : Det s A) (h' : Det s B) : Det s (A ∩ B) :=
  fun _ _ hxy hx ↦ ⟨h hxy hx.1, h' hxy hx.2⟩

theorem union (h : Det s A) (h' : Det s B) : Det s (A ∪ B) :=
  fun _ _ hxy hx ↦ hx.imp (h hxy) (h' hxy)

theorem diff (h : Det s A) (h' : Det s B) : Det s (A \ B) := h.inter h'.compl

theorem iUnion {ι : Sort*} {A : ι → Set Pt} (h : ∀ i, Det s (A i)) : Det s (⋃ i, A i) :=
  fun _ _ hxy hx ↦ let ⟨i, hi⟩ := mem_iUnion.1 hx; mem_iUnion.2 ⟨i, h i hxy hi⟩

theorem sUnion {S : Set (Set Pt)} (h : ∀ c ∈ S, Det s c) : Det s (⋃₀ S) :=
  fun _ _ hxy ⟨c, hc, hx⟩ ↦ ⟨c, hc, h c hc hxy hx⟩

theorem empty : Det s ∅ := fun _ _ _ hx ↦ hx

end Det

/-- The points which agree with `x` on `F`. -/
def cyl (F : Set OmegaOne) (x : Pt) : Set Pt := {y | ∀ i ∈ F, y i = x i}

theorem self_mem_cyl (F : Set OmegaOne) (x : Pt) : x ∈ cyl F x := fun _ _ ↦ rfl

theorem det_cyl (F : Set OmegaOne) (x : Pt) : Det F (cyl F x) :=
  fun _ _ hyz hy i hi ↦ (hyz i hi).symm.trans (hy i hi)

/-- The sets which depend only on finitely many coordinates in `s`. -/
def Clop (s : Set OmegaOne) : Set (Set Pt) := {c | ∃ F : Set OmegaOne, F.Finite ∧ F ⊆ s ∧ Det F c}

theorem Clop.det {c : Set Pt} (h : c ∈ Clop s) : Det s c :=
  let ⟨_, _, hF, h⟩ := h
  h.mono hF

theorem Clop.mono (hst : s ⊆ t) : Clop s ⊆ Clop t :=
  fun _ ⟨F, hF, hFs, h⟩ ↦ ⟨F, hF, hFs.trans hst, h⟩

theorem cyl_mem_clop {F : Set OmegaOne} (hF : F.Finite) (hFs : F ⊆ s) (x : Pt) :
    cyl F x ∈ Clop s := ⟨F, hF, hFs, det_cyl F x⟩

theorem empty_mem_clop : ∅ ∈ Clop s := ⟨∅, finite_empty, empty_subset _, .empty⟩

theorem Clop.union (hA : A ∈ Clop s) (hB : B ∈ Clop s) : A ∪ B ∈ Clop s :=
  let ⟨F, hF, hFs, h⟩ := hA
  let ⟨G, hG, hGs, h'⟩ := hB
  ⟨F ∪ G, hF.union hG, union_subset hFs hGs,
    (h.mono subset_union_left).union (h'.mono subset_union_right)⟩

theorem Clop.compl (hA : A ∈ Clop s) : Aᶜ ∈ Clop s :=
  let ⟨F, hF, hFs, h⟩ := hA
  ⟨F, hF, hFs, h.compl⟩

theorem Clop.diff (hA : A ∈ Clop s) (hB : B ∈ Clop s) : A \ B ∈ Clop s := by
  have h := Clop.compl (Clop.union (Clop.compl hA) hB)
  rwa [compl_union, compl_compl] at h

theorem Clop.inter (hA : A ∈ Clop s) (hB : B ∈ Clop s) : A ∩ B ∈ Clop s := by
  have h := Clop.compl (Clop.union (Clop.compl hA) (Clop.compl hB))
  rwa [compl_union, compl_compl, compl_compl] at h

/-- A set which depends on the coordinates in `F` is given by a set of functions on `F`. -/
theorem Det.exists_preimage {F : Set OmegaOne} (h : Det F A) :
    ∃ S : Set (F → Bool), A = (fun x (i : F) ↦ x i) ⁻¹' S := by
  refine ⟨(fun x (i : F) ↦ x i) '' A, (subset_preimage_image _ _).antisymm ?_⟩
  rintro x ⟨y, hy, he⟩
  exact h (fun i hi ↦ congrFun he ⟨i, hi⟩) hy

theorem isClopen_of_mem_clop {c : Set Pt} (h : c ∈ Clop s) : IsClopen c := by
  obtain ⟨F, hF, -, h⟩ := h
  obtain ⟨S, rfl⟩ := h.exists_preimage
  have := hF.to_subtype
  exact (isClopen_discrete S).preimage (continuous_pi fun i ↦ continuous_apply _)

theorem measurableSet_of_mem_clop {c : Set Pt} (h : c ∈ Clop s) : MeasurableSet c := by
  obtain ⟨F, hF, -, h⟩ := h
  obtain ⟨S, rfl⟩ := h.exists_preimage
  have := hF.to_subtype
  exact S.toFinite.measurableSet.preimage (Measurable.of_eval fun i ↦ measurable_pi_apply _)

theorem countable_clop (hs : s.Countable) : (Clop s).Countable := by
  refine ((countable_ofPred_finite_subset hs).biUnion (t := fun F _ ↦ {c | Det F c})
    fun F hF ↦ ?_).mono fun c ⟨F, hF, hFs, h⟩ ↦ mem_iUnion₂.2 ⟨F, ⟨hF, hFs⟩, h⟩
  have := hF.1.to_subtype
  refine (finite_range fun (S : Set (F → Bool)) ↦
    (fun (x : Pt) (i : F) ↦ x i) ⁻¹' S).countable.mono ?_
  intro c hc
  obtain ⟨S, rfl⟩ := Det.exists_preimage hc
  exact mem_range_self S

/-- Around each point of an open set which depends on the coordinates in `s` there is a finite
condition on these coordinates. -/
theorem exists_cyl_subset (hA : IsOpen A) (h : Det s A) {x : Pt} (hx : x ∈ A) :
    ∃ F : Set OmegaOne, F.Finite ∧ F ⊆ s ∧ cyl F x ⊆ A := by
  classical
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 hA x hx
  refine ⟨I ∩ s, I.finite_toSet.inter_of_left _, inter_subset_right, fun y hy ↦ ?_⟩
  refine h (x := fun i ↦ if i ∈ s then y i else x i) (fun i hi ↦ ite_eq_left hi) (hI fun i hi ↦ ?_)
  dsimp only
  split_ifs with his
  · exact hy i ⟨hi, his⟩ ▸ (hu i hi).2
  · exact (hu i hi).2

/-- An open set which depends on countably many coordinates is the union of an increasing sequence
of sets which depend on finitely many of them. -/
theorem exists_exhaustion (hs : s.Countable) (hA : IsOpen A) (h : Det s A) :
    ∃ L : ℕ → Set Pt, Monotone L ∧ (∀ n, L n ∈ Clop s) ∧ ⋃ n, L n = A := by
  obtain ⟨c, hc⟩ := ((countable_clop hs).mono (sep_subset _ fun c ↦ c ⊆ A)).exists_eq_range
    ⟨∅, empty_mem_clop, empty_subset _⟩
  have hc' (n : ℕ) : c n ∈ Clop s ∧ c n ⊆ A := hc.symm.subset (mem_range_self n)
  refine ⟨Set.accumulate c, monotone_accumulate, fun n ↦ ?_, ?_⟩
  · induction n with
    | zero => simpa only [accumulate_zero_nat] using (hc' 0).1
    | succ n ih =>
      rw [accumulate_succ]
      exact Clop.union ih (hc' _).1
  · rw [iUnion_accumulate]
    refine (iUnion_subset fun n ↦ (hc' n).2).antisymm fun x hx ↦ ?_
    obtain ⟨F, hF, hFs, hFA⟩ := exists_cyl_subset hA h hx
    obtain ⟨n, hn⟩ := hc.subset ⟨cyl_mem_clop hF hFs x, hFA⟩
    exact mem_iUnion.2 ⟨n, hn ▸ self_mem_cyl F x⟩

theorem measurableSet_of_isOpen (hs : s.Countable) (hA : IsOpen A) (h : Det s A) :
    MeasurableSet A := by
  obtain ⟨L, -, hL, rfl⟩ := exists_exhaustion hs hA h
  exact .iUnion fun n ↦ measurableSet_of_mem_clop (hL n)

theorem measurableSet_of_isClosed (hs : s.Countable) (hA : IsClosed A) (h : Det s A) :
    MeasurableSet A :=
  .of_compl (measurableSet_of_isOpen hs hA.isOpen_compl h.compl)

/-! ### The product measure -/

/-- The uniform probability measure on the two-point space. -/
noncomputable def coin : Measure Bool :=
  (2⁻¹ : ℝ≥0∞) • (Measure.dirac true + Measure.dirac false)

instance : IsProbabilityMeasure coin := by
  refine ⟨?_⟩
  simp only [coin, smul_apply, add_apply, measure_univ, smul_eq_mul]
  rw [one_add_one_eq_two, ENNReal.inv_mul_cancel two_ne_zero ENNReal.ofNat_ne_top]

theorem map_not_coin : coin.map not = coin := by
  have hm : Measurable not := measurable_from_top
  rw [coin, Measure.map_smul _ hm.aemeasurable, Measure.map_add _ _ hm, Measure.map_dirac,
    Measure.map_dirac, add_comm]
  rfl

/-- The product of the uniform measures. -/
noncomputable def coins : Measure Pt := Measure.infinitePi fun _ ↦ coin

instance : IsProbabilityMeasure coins := 
  inferInstanceAs (IsProbabilityMeasure (Measure.infinitePi _))

/-- Change the value at one coordinate. -/
noncomputable def flip (a : OmegaOne) (w : Pt) : Pt := fun b ↦ (if b = a then not else id) (w b)

theorem flip_self (a : OmegaOne) (w : Pt) : flip a w a = !w a := by simp [flip]

theorem flip_of_ne {a b : OmegaOne} (h : b ≠ a) (w : Pt) : flip a w b = w b := by simp [flip, h]

theorem measurePreserving_flip (a : OmegaOne) : MeasurePreserving (flip a) coins coins := by
  have hm : ∀ b, Measurable (if b = a then not else id : Bool → Bool) :=
    fun b ↦ measurable_from_top
  refine ⟨Measurable.of_eval fun b ↦ (hm b).comp (measurable_pi_apply b), ?_⟩
  refine (Measure.infinitePi_map_pi (μ := fun _ : OmegaOne ↦ coin) hm).trans ?_
  refine congrArg Measure.infinitePi (funext fun b ↦ ?_)
  split_ifs
  · exact map_not_coin
  · exact Measure.map_id

/-- Each value at a coordinate on which a set does not depend has half of the measure. -/
theorem two_mul_coins (hA : MeasurableSet A) (h : Det s A) {a : OmegaOne} (ha : a ∉ s) (v : Bool) :
    2 * coins (A ∩ {w | w a = v}) = coins A := by
  have hv (v : Bool) : MeasurableSet {w : Pt | w a = v} :=
    measurableSet_eq_fun (measurable_pi_apply a) measurable_const
  have hf : coins (A ∩ {w | w a = !v}) = coins (A ∩ {w | w a = v}) := by
    rw [← (measurePreserving_flip a).measure_preimage (hA.inter (hv v)).nullMeasurableSet]
    congr 1
    ext w
    refine and_congr (h.iff fun i hi ↦ (flip_of_ne (fun e : i = a ↦ ha (e ▸ hi)) w).symm) ?_
    change w a = !v ↔ flip a w a = v
    rw [flip_self]
    cases w a <;> cases v <;> decide
  have hc : A \ {w | w a = v} = A ∩ {w | w a = !v} := by
    ext w
    refine and_congr_right fun _ ↦ ?_
    change ¬ w a = v ↔ w a = !v
    cases w a <;> cases v <;> decide
  rw [two_mul]
  nth_rw 2 [← hf]
  rw [← hc]
  exact measure_inter_add_sdiff A (hv v)

end TopologyByExample.ConeSpaces
