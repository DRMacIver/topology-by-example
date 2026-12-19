/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDecisions
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import TopologyByExample.Theorems.TinyBundle004

/-!
# A hereditarily Lindelöf subspace of a large Cantor cube

Use the continuum hypothesis to construct a matrix of bits with the decision
property. A Δ-system argument and reflection exclude uncountable right-separated
sequences in the space of rows. Every base must use all the columns.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.WideLindelof

/-- The subspace of rows. -/
abbrev Matrix.space (m : Matrix) := ↥(range m.row)

private theorem cylinder {m : Matrix} {U : Set m.space} (hu : IsOpen U)
    {y : m.space} (hy : y ∈ U) :
    ∃ F : Finset Column, ∀ z : m.space, (∀ x ∈ F, z.val x = y.val x) → z ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, u, ha, hb⟩ := isOpen_pi_iff.mp hv y.val hy
  refine ⟨F, fun z hz ↦ hb (show z.val ∈ (F : Set Column).pi u from ?_)⟩
  intro x hx
  rw [hz x hx]
  exact (ha x hx).2

open OpenProblems.Solutions.MooreLSpace in
/-- A right-separated sequence would violate agreement on an earlier finite pattern. -/
theorem Matrix.hereditary (m : Matrix) : HereditarilyLindelofSpace m.space := by
  classical
  by_contra h
  obtain ⟨x, U, ho, hm, hsep⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  have he : Nonempty (I ≃o OmegaOne) := by
    unfold I OrdinalCombinatorics.OmegaOne RudinDowker.Index OmegaOne
    rw [Nat.cast_zero, zero_add]
    exact ⟨OrderIso.refl _⟩
  obtain ⟨e⟩ := he
  let Y : I → Row := fun i ↦ (x (e i)).val
  have hinj : Function.Injective Y :=
    (Subtype.val_injective.comp (injective_of_rightSeparated hm hsep)).comp e.injective
  choose F hF using fun i : I ↦ cylinder (ho (e i)) (hm (e i))
  obtain ⟨T, _, hT, R, _, hR⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one (S := Set.univ) (by rw [mk_univ, mk_index]) F
  let φ : I → (↥R → Bool) := fun i r ↦ Y i r
  obtain ⟨c, hc⟩ := Morita.exists_fiber_card_le isRegular_aleph_one hT φ
    ((lt_aleph0_of_finite _).trans aleph0_lt_aleph_one)
  let S := T ∩ φ ⁻¹' {c}
  have hu : ¬ S.Countable := fun hh ↦
    aleph0_lt_aleph_one.not_ge (hc.trans (le_aleph0_iff_set_countable.mpr hh))
  obtain ⟨i, hi, j, hj, hij, he⟩ := earlier_pattern (E := fun i ↦ F i \ R) m
    (fun i ↦ (x (e i)).property) hinj hu (fun _ hi _ hj ↦ hR hi.1 hj.1)
  refine hsep _ _ (e.strictMono hij) (hF i (x (e j)) ?_)
  intro z hz
  by_cases h : z ∈ R
  · exact congrFun (show φ j = φ i from Eq.trans hj.2 (Eq.symm hi.2)) ⟨z, h⟩
  exact he z (Finset.mem_sdiff.mpr ⟨hz, h⟩)

private theorem column_occurs (m : Matrix) {B : Set (Set m.space)}
    (hb : IsTopologicalBasis B) (F : B → Finset Column)
    (hf : ∀ b : B, b.val.Nonempty → ∃ y : m.space,
      ∀ z : m.space, (∀ x ∈ F b, z.val x = y.val x) → z ∈ b.val)
    (x : Column) : ∃ b, x ∈ F b := by
  classical
  obtain ⟨i, hi⟩ := m.realize {x} (fun _ ↦ true)
  let u : m.space := ⟨m.row i, mem_range_self i⟩
  let V := {v : m.space | v.val x = true}
  have hv : IsOpen V := (isOpen_discrete ({true} : Set Bool)).preimage
    (show Continuous (fun u : m.space ↦ u.val x) from
      (continuous_apply (A := fun _ : Column ↦ Bool) x).comp continuous_subtypeVal)
  obtain ⟨b, hB, hu, hs⟩ := hb.exists_subset_of_mem_open (show u ∈ V from hi x (by simp)) hv
  let t : B := ⟨b, hB⟩
  refine ⟨t, ?_⟩
  by_contra hn
  obtain ⟨y, hy⟩ := hf t ⟨u, hu⟩
  obtain ⟨j, hj⟩ := m.realize (insert x (F t)) (Function.update y.val x false)
  let z : m.space := ⟨m.row j, mem_range_self j⟩
  have he : m.row j x = true := by
    refine hs (hy z fun w hw ↦ ?_)
    have hwx : w ≠ x := fun h ↦ hn (h ▸ hw)
    exact (hj w (Finset.mem_insert_of_mem hw)).trans (Function.update_of_ne hwx _ _)
  simpa [he] using hj x (Finset.mem_insert_self _ _)

/-- No base has size at most the continuum under CH. -/
theorem Matrix.weight (m : Matrix) (ch : continuum.{0} = ℵ₁) :
    ¬WeightAtMostContinuum m.space := by
  classical
  intro h
  obtain ⟨B, hb, hc⟩ := h.out
  have he (b : B) : ∃ F : Finset Column, b.val.Nonempty → ∃ y : m.space,
      ∀ z : m.space, (∀ x ∈ F, z.val x = y.val x) → z ∈ b.val := by
    by_cases hn : b.val.Nonempty
    · obtain ⟨y, hy⟩ := hn
      obtain ⟨F, hF⟩ := cylinder (hb.isOpen b.property) hy
      exact ⟨F, fun _ ↦ ⟨y, hF⟩⟩
    exact ⟨∅, fun h ↦ (hn h).elim⟩
  choose F hF using he
  have hu : (⋃ b : B, (F b : Set Column)) = Set.univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr (column_occurs m hb F hF x)
  have hs : #(⋃ b : B, (F b : Set Column)) ≤ 𝔠 := by
    refine (mk_iUnion_le _).trans ((mul_le_mul' hc ?_).trans_eq continuum_mul_self)
    exact ciSup_le' (fun i ↦ (mk_le_aleph0 (α := ↥(F i))).trans aleph0_le_continuum)
  rw [hu, mk_univ, Column, mk_set, mk_index, ch] at hs
  exact (cantor ℵ₁).not_ge hs

instance (m : Matrix) : Nontrivial m.space := by
  obtain ⟨i, hi⟩ := m.realize {∅} (fun _ ↦ true)
  obtain ⟨j, hj⟩ := m.realize {∅} (fun _ ↦ false)
  refine ⟨⟨⟨m.row i, mem_range_self i⟩, ⟨m.row j, mem_range_self j⟩, fun h ↦ ?_⟩⟩
  have he : m.row i ∅ = m.row j ∅ := congrArg (fun p : m.space ↦ p.val ∅) h
  rw [hi ∅ (by simp), hj ∅ (by simp)] at he
  contradiction

/-- The subspace of rows of a matrix obtained using CH. -/
abbrev Space (ch : continuum.{0} = ℵ₁) := (Classical.choice (exists_matrix ch)).space

instance (ch : continuum.{0} = ℵ₁) : HereditarilyLindelofSpace (Space ch) :=
  Matrix.hereditary _

/-- This space has weight greater than the continuum. -/
theorem large (ch : continuum.{0} = ℵ₁) : ¬WeightAtMostContinuum (Space ch) :=
  Matrix.weight _ ch

end TopologyByExample.WideLindelof
