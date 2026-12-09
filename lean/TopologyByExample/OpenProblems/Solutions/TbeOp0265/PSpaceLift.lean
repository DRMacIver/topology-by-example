/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.OpenProblems.Solutions.TbeOp0265.CantorCube
public import TopologyByExample.OpenProblems.Solutions.TbeOp0265.RegularOpenStone

/-!
# Lifting a normal P-space into an extremally disconnected compactum

Let `R` be a normal Hausdorff P-space. Index a Cantor cube `Q` by the clopen subsets of `R` and
send a point `p` to its characteristic point `χ p ∈ Q`. Fix a point `f₀` of the Stone space of
the regular open algebra of `Q` lying over the zero point, and send `p` to the translate of `f₀`
by `χ p`: the regular open set `U` belongs to `lift p` iff `U` translated by `χ p` belongs to
`f₀`.

Since each regular open set of `Q` depends only on countably many coordinates and countable
intersections of clopen sets are open in a P-space, `lift` is continuous. For each clopen
`C ⊆ R`, `lift p` contains the cylinder of `C` iff `p ∈ C`, so the clopen sets of `R` are traces
of clopen sets of the Stone space. Normal P-spaces have enough clopen sets to separate disjoint
closed sets (`exists_isClopen_separating`). This is the embedding of Dow and van Mill.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

variable {R : Type*} [TopologicalSpace R]

/-- In a normal P-space, disjoint closed sets are separated by a clopen set. -/
theorem exists_isClopen_separating [NormalSpace R] [PSpace R] {A B : Set R} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) : ∃ C : Set R, IsClopen C ∧ A ⊆ C ∧ Disjoint C B := by
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  have hC : f ⁻¹' Iic (1 / 2) = ⋂ n : ℕ, f ⁻¹' Iio (1 / 2 + 1 / (n + 1)) := by
    ext x
    simp only [mem_preimage, mem_Iic, mem_iInter, mem_Iio]
    refine ⟨fun h n ↦ h.trans_lt (lt_add_of_pos_right _ Nat.one_div_pos_of_nat), fun h ↦ ?_⟩
    by_contra hx
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 (not_le.1 hx))
    linarith [h n]
  refine ⟨f ⁻¹' Iic (1 / 2), ⟨isClosed_Iic.preimage f.continuous, ?_⟩, fun x hx ↦ ?_, ?_⟩
  · rw [hC]
    exact isOpen_of_isGδ (IsGδ.iInter_of_isOpen fun n ↦ isOpen_Iio.preimage f.continuous)
  · simp [hf0 hx]
  · refine disjoint_left.2 fun x hx hxB ↦ ?_
    have : f x = 1 := hf1 hxB
    simp only [mem_preimage, mem_Iic, this] at hx
    norm_num at hx

variable (R) in
/-- The clopen subsets of `R`. -/
def Clop : Type _ := {C : Set R // IsClopen C}

/-- The characteristic point of `p` in the Cantor cube indexed by the clopen sets. -/
def chi (p : R) : Clop R → Bool := by
  classical exact fun C ↦ decide (p ∈ C.val)

@[simp] theorem chi_eq_true (p : R) (C : Clop R) : chi p C = true ↔ p ∈ C.val := by
  classical simp [chi]

@[simp] theorem chi_eq_false (p : R) (C : Clop R) : chi p C = false ↔ p ∉ C.val := by
  classical simp [chi]

theorem isOpen_setOf_chi_eq (C : Clop R) (b : Bool) : IsOpen {q : R | chi q C = b} := by
  cases b
  · simp only [chi_eq_false]; exact C.property.isClosed.isOpen_compl
  · simp only [chi_eq_true]; exact C.property.isOpen

/-- Translation of a regular open subset of a Cantor cube by `x ↦ x xor a`. -/
def transl {ι : Type*} (a : ι → Bool) (U : RegOpen (ι → Bool)) : RegOpen (ι → Bool) :=
  ⟨xorHomeo a ⁻¹' U.val, by
    rw [← Homeomorph.preimage_closure, ← Homeomorph.preimage_interior, U.property]⟩

section transl

variable {ι : Type*} (a : ι → Bool)

@[simp] theorem transl_val (U : RegOpen (ι → Bool)) : (transl a U).val = xorHomeo a ⁻¹' U.val :=
  rfl

theorem transl_top : transl a RegOpen.top = RegOpen.top := RegOpen.ext rfl

theorem transl_inf (U V : RegOpen (ι → Bool)) :
    transl a (U.inf V) = (transl a U).inf (transl a V) :=
  RegOpen.ext rfl

theorem transl_compl (U : RegOpen (ι → Bool)) : transl a U.compl = (transl a U).compl :=
  RegOpen.ext (by
    simp only [transl_val, RegOpen.compl_val, Homeomorph.preimage_interior, preimage_compl])

end transl

/-- The zero point of a Cantor cube. -/
def zeroPt (ι : Type*) : ι → Bool := fun _ ↦ false

/-- A point of the Stone space of the regular open algebra lying over the zero point. -/
theorem exists_over_zero (ι : Type*) : ∃ f : RegularOpenStone (ι → Bool),
    ∀ U : RegOpen (ι → Bool), zeroPt ι ∈ U.val → f.val U = true := by
  obtain ⟨f, hf⟩ := RegularOpenStone.exists_of_filter (𝓝 (zeroPt ι)) fun A hA D hD hD' ↦ by
    obtain ⟨O, hOA, hO, h0O⟩ := mem_nhds_iff.1 hA
    exact ((dense_iff_inter_open.1 hD') O hO ⟨_, h0O⟩).mono (inter_subset_inter_left _ hOA)
  exact ⟨f, fun U hU ↦ hf U (U.isOpen.mem_nhds hU)⟩

/-- The chosen point over zero. -/
def basePt (ι : Type*) : RegularOpenStone (ι → Bool) := (exists_over_zero ι).choose

theorem basePt_spec {ι : Type*} {U : RegOpen (ι → Bool)} (h : zeroPt ι ∈ U.val) :
    (basePt ι).val U = true :=
  (exists_over_zero ι).choose_spec U h

/-- The translate of the base point by `a`. -/
def translPt {ι : Type*} (a : ι → Bool) : RegularOpenStone (ι → Bool) :=
  ⟨fun U ↦ (basePt ι).val (transl a U), by
    refine ⟨?_, fun U V ↦ ?_, fun U ↦ ?_⟩
    · change (basePt ι).val (transl a RegOpen.top) = true
      rw [transl_top]; exact RegularOpenStone.map_top _
    · change (basePt ι).val (transl a (U.inf V)) =
        ((basePt ι).val (transl a U) && (basePt ι).val (transl a V))
      rw [transl_inf]; exact RegularOpenStone.map_inf _ _ _
    · change (basePt ι).val (transl a U.compl) = !(basePt ι).val (transl a U)
      rw [transl_compl]; exact RegularOpenStone.map_compl _ _⟩

/-- The lift of a point of `R` to the Stone space. -/
def lift (p : R) : RegularOpenStone (Clop R → Bool) := translPt (chi p)

theorem lift_val (p : R) (U : RegOpen (Clop R → Bool)) :
    (lift p).val U = (basePt (Clop R)).val (transl (chi p) U) := rfl

/-- The lift is continuous. -/
theorem continuous_lift [PSpace R] : Continuous (lift (R := R)) := by
  refine continuous_induced_rng.2 (continuous_pi fun U ↦ ?_)
  refine IsLocallyConstant.continuous (IsLocallyConstant.iff_exists_open _ |>.2 fun p ↦ ?_)
  obtain ⟨S, hS, hU⟩ := exists_countable_support U.property
  refine ⟨⋂ C ∈ S, {q : R | chi q C = chi p C}, ?_, mem_iInter₂.2 fun C _ ↦ rfl, fun q hq ↦ ?_⟩
  · exact isOpen_of_isGδ (IsGδ.biInter_of_isOpen hS fun C _ ↦ isOpen_setOf_chi_eq C _)
  · have hq' : ∀ C ∈ S, chi q C = chi p C := fun C hC ↦ mem_iInter₂.1 hq C hC
    change (basePt (Clop R)).val (transl (chi q) U) = (basePt (Clop R)).val (transl (chi p) U)
    exact RegularOpenStone.map_eq_of_val_eq _ (preimage_xorHomeo_eq hU hq')

/-- The set of points of a Cantor cube with a prescribed coordinate. -/
def coordSet {ι : Type*} (i : ι) (b : Bool) : Set (ι → Bool) := (fun x ↦ x i) ⁻¹' {b}

@[simp] theorem mem_coordSet {ι : Type*} {i : ι} {b : Bool} {x : ι → Bool} :
    x ∈ coordSet i b ↔ x i = b := Iff.rfl

theorem isClopen_coordSet {ι : Type*} (i : ι) (b : Bool) : IsClopen (coordSet i b) :=
  (isClopen_discrete {b}).preimage (continuous_apply i)

/-- The cylinder of points whose `C`-coordinate is `true`. -/
def cylOf (C : Clop R) : RegOpen (Clop R → Bool) :=
  ⟨coordSet C true, by
    rw [(isClopen_coordSet C true).isClosed.closure_eq,
      (isClopen_coordSet C true).isOpen.interior_eq]⟩

@[simp] theorem cylOf_val (C : Clop R) : (cylOf C).val = coordSet C true := rfl

/-- **Separation.** The lift of `p` contains the cylinder of a clopen set `C` iff `p ∈ C`. -/
theorem lift_cylOf (p : R) (C : Clop R) : (lift p).val (cylOf C) = true ↔ p ∈ C.val := by
  rw [lift_val]
  by_cases hp : p ∈ C.val
  · simp only [hp, iff_true]
    refine basePt_spec ?_
    simp [hp, zeroPt]
  · simp only [hp, iff_false, Bool.not_eq_true]
    have hc : (basePt (Clop R)).val (transl (chi p) (cylOf C)).compl = true := by
      refine basePt_spec ?_
      have hsub : coordSet C false ⊆ (transl (chi p) (cylOf C)).valᶜ := by
        intro x hx
        simp_all
      have h0 : zeroPt (Clop R) ∈ coordSet C false := rfl
      exact interior_mono hsub
        (mem_interior_iff_mem_nhds.2 ((isClopen_coordSet C false).isOpen.mem_nhds h0))
    simpa using hc

end TopologyByExample.OpenProblems.Solutions.TbeOp0265
