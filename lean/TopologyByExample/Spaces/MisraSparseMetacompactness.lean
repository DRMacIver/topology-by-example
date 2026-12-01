/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MisraPointFinite
public import TopologyByExample.Spaces.MisraSparseTopology

/-!
# Metacompactness of the sparse limit

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology

namespace TopologyByExample.MisraSparse
open MisraAttachment

variable (e : OmegaOne → OmegaOne)

/-- Iterated tail extension preserves point finiteness. -/
theorem finite_forward_support {κ : Type*} {n m : ℕ} (h : n ≤ m)
    (U : κ → Set (Stage e n)) (hU : ∀ x, {i | x ∈ U i}.Finite) (x : Stage e m) :
    {i | x ∈ forward e h (U i)}.Finite := by
  induction m, h using Nat.le_induction with
  | base => simpa only [forward_self] using hU x
  | succ m h ih =>
    simp only [forward_succ e h]
    exact finite_tailPatch_support (attachment e (layer e m)) (fun i ↦ forward e h (U i)) ih ⊥ x

/-- Extending a point-finite family from a finite stage preserves point finiteness in the limit. -/
theorem finite_limitSet_support {κ : Type*} (n : ℕ) (U : κ → Set (Stage e n))
    (hU : ∀ x, {i | x ∈ U i}.Finite) (z : Limit e) : {i | z ∈ limitSet e n (U i)}.Finite := by
  induction z using Quot.inductionOn with
  | h p =>
    change {i | p.2 ∈ thread e n (U i) p.1}.Finite
    by_cases h : n ≤ p.1
    · simpa only [thread, dite_eq_left h] using finite_forward_support e h U hU p.2
    · simpa only [thread, dite_eq_right h, mem_preimage] using
        hU (advance e (Nat.le_of_lt (Nat.lt_of_not_ge h)) p.2)

/-- Indices for neighbourhood pieces born at a given stage. -/
def Birth (e : OmegaOne → OmegaOne) : ℕ → Type
  | 0 => MisraE0
  | n + 1 => (layer e (n + 1)).Copies × MisraE0

/-- The point associated with a birth index. -/
noncomputable def birthPoint : (n : ℕ) → Birth e n → Stage e n
  | 0 => id
  | n + 1 => fun p ↦ copy (attachment e (layer e n)) p.1 p.2

/-- Fixed neighbourhood pieces, omitting the apex pieces at positive birth stages. -/
noncomputable def birthPiece : (n : ℕ) → Birth e n → Set (Stage e n)
  | 0 => MisraE0.coverPart (fun _ ↦ univ)
  | n + 1 => fun p ↦ (freshPatch (attachment e (layer e n)) (fun _ _ ↦ univ) p.1 p.2).set

/-- Every birth piece is open in its stage. -/
theorem isOpen_birthPiece (n : ℕ) (i : Birth e n) : IsOpen (birthPiece e n i) := by
  cases n with
  | zero =>
    cases i with
    | apex s => exact isOpen_univ
    | row α => exact isOpen_univ.inter (MisraE0.isOpen_rowNhd α)
    | cell s α β => exact MisraE0.isOpen_singleton_cell s α β
  | succ n => exact isOpen_freshPatch (attachment e (layer e n)) _ (fun _ _ ↦ isOpen_univ) i.1 i.2

/-- Birth pieces form a point-finite indexed family at each stage. -/
theorem finite_birthPiece_support (n : ℕ) (x : Stage e n) :
    {i | x ∈ birthPiece e n i}.Finite := by
  cases n with
  | zero => exact MisraE0.finite_coverPart_support _ x
  | succ n => exact finite_freshPatch_support (attachment e (layer e n)) _ x

/-- Positive-stage birth pieces contain no point of the preceding stage. -/
theorem step_notMem_birthPiece (n : ℕ) (i : Birth e (n + 1)) (x : Stage e n) :
    step e n x ∉ birthPiece e (n + 1) i := notMem_empty x

/-- A subset avoiding the preceding stage has a limit extension avoiding all earlier stages. -/
theorem notMem_limitSet_of_old_trace_empty {n m : ℕ} (h : m ≤ n)
    {U : Set (Stage e (n + 1))} (hU : ∀ x, step e n x ∉ U) (x : Stage e m) :
    toLimit e m x ∉ limitSet e (n + 1) U := by
  intro hx
  have he : toLimit e (n + 1) (step e n (advance e h x)) = toLimit e m x :=
    (toLimit_step e n (advance e h x)).symm.trans (toLimit_advance e h x)
  have hm : step e n (advance e h x) ∈ toLimit e (n + 1) ⁻¹' limitSet e (n + 1) U := by
    change toLimit e (n + 1) (step e n (advance e h x)) ∈ limitSet e (n + 1) U
    rwa [he]
  rw [preimage_limitSet_self e] at hm
  exact hU _ hm

/-- A point represented at stage m belongs to no extension born after m. -/
theorem notMem_later_birthPiece {m n : ℕ} (h : m < n) (i : Birth e n) (x : Stage e m) :
    toLimit e m x ∉ limitSet e n (birthPiece e n i) := by
  cases n with
  | zero => omega
  | succ n =>
    exact notMem_limitSet_of_old_trace_empty e (n := n) (m := m) (by omega)
      (step_notMem_birthPiece e n i) x

/-- All extended birth families together are point finite in the limit. -/
theorem finite_all_birth_support (z : Limit e) :
    {p : Σ n, Birth e n | z ∈ limitSet e p.1 (birthPiece e p.1 p.2)}.Finite := by
  obtain ⟨⟨m, x⟩, hx⟩ := Quot.exists_rep z
  change toLimit e m x = z at hx
  have hf (n : ℕ) : {i | z ∈ limitSet e n (birthPiece e n i)}.Finite :=
    finite_limitSet_support e n (birthPiece e n) (finite_birthPiece_support e n) z
  apply ((finite_Iic m).biUnion (fun n _ ↦ (hf n).image (Sigma.mk n))).subset
  rintro ⟨n, i⟩ hi
  have hn : n ≤ m := by
    by_contra hn
    exact notMem_later_birthPiece e (Nat.lt_of_not_ge hn) i x (hx.symm ▸ hi)
  exact mem_iUnion₂.2 ⟨n, hn, ⟨i, hi, rfl⟩⟩

/-- Every limit point is the centre of a birth piece containing it. -/
theorem exists_birth_centre (z : Limit e) :
    ∃ n, ∃ i : Birth e n, toLimit e n (birthPoint e n i) = z ∧
      birthPoint e n i ∈ birthPiece e n i := by
  have hs (n : ℕ) (x : Stage e n) :
      ∃ k, ∃ i : Birth e k, toLimit e k (birthPoint e k i) = toLimit e n x ∧
        birthPoint e k i ∈ birthPiece e k i := by
    induction n with
    | zero =>
      refine ⟨0, x, rfl, ?_⟩
      cases x with
      | apex s => exact mem_univ _
      | row α =>
        refine ⟨mem_univ _, ?_⟩
        change MisraE0.row α ∈ MisraE0.rowNhd α
        simp [MisraE0.rowNhd]
      | cell s α β => exact mem_singleton _
    | succ n ih =>
      rcases base_or_new (attachment e (layer e n)) x with ⟨y, rfl⟩ | ⟨i, y, hy, rfl⟩
      · obtain ⟨k, i, hi, hmem⟩ := ih y
        exact ⟨k, i, hi.trans (toLimit_step e n y), hmem⟩
      · refine ⟨n + 1, (i, y), rfl, ?_⟩
        change copy (attachment e (layer e n)) i y ∈
          (freshPatch (attachment e (layer e n)) (fun _ _ ↦ univ) i y).set
        classical
        simpa [freshPatch, singlePatch] using mem_freshPart (fun _ ↦ univ) (fun _ ↦ mem_univ _) y hy
  induction z using Quot.inductionOn with
  | h p => exact hs p.1 p.2

/-- The fixed birth pieces yield point-finite refinements of arbitrary open covers. -/
instance : MetacompactSpace (Limit e) := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hcover (z : Limit e) : ∃ u ∈ U, z ∈ u := mem_sUnion.1 (hU ▸ mem_univ z)
  choose u hu hzu using hcover
  let F (p : Σ n, Birth e n) : Set (Limit e) :=
    limitSet e p.1 (birthPiece e p.1 p.2) ∩ u (toLimit e p.1 (birthPoint e p.1 p.2))
  refine ⟨range F, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (isOpen_limitSet e p.1 (isOpen_birthPiece e p.1 p.2)).inter (hUo _ (hu _))
  · apply eq_univ_of_forall
    intro z
    obtain ⟨n, i, hi, hmem⟩ := exists_birth_centre e z
    refine mem_sUnion.2 ⟨F ⟨n, i⟩, mem_range_self _, ?_⟩
    change z ∈ limitSet e n (birthPiece e n i) ∩ u (toLimit e n (birthPoint e n i))
    rw [← hi]
    refine ⟨?_, hzu _⟩
    change birthPoint e n i ∈ toLimit e n ⁻¹' limitSet e n (birthPiece e n i)
    exact (preimage_limitSet_self e n (birthPiece e n i)).symm ▸ hmem
  · intro z
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_all_birth_support e z).image F).subset
    rintro _ ⟨⟨V, ⟨p, rfl⟩⟩, hz, rfl⟩
    exact ⟨p, hz.1, rfl⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨u _, hu _, inter_subset_right⟩

end TopologyByExample.MisraSparse
