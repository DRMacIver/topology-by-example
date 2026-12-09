/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.SetTheory.Ordinal.Family
public import Mathlib.Topology.DiscreteSubset

/-!
# Cantor–Bendixson levels of compact scattered sets

For a set `S` of a topological space we define the ordinal-indexed Cantor–Bendixson levels
`cbLevel S α`: the level `α` consists of the points of `S` that are accumulation points of every
earlier level. The *top level* `cbTop S` is the last nonempty level. For a nonempty compact
scattered set in a Hausdorff space the top level is a nonempty finite subset of `S`; moreover the
height and the top level are monotone in `S` in the sense needed by Avilés and Krupski's
Lemma 2.4 (the set `Z(F)` of their paper).

## References

* A. Avilés and M. Krupski, *Every Lindelöf scattered subspace of a Σ-product of real lines is
  σ-compact*, Topology Appl. 363 (2025) 109234 (arXiv:2411.10035), Section 2.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0635

universe u

variable {K : Type u} [TopologicalSpace K]

/-- A set is *scattered* if each of its nonempty subsets has a point isolated in it. -/
def IsScatteredSet (X : Set K) : Prop :=
  ∀ s ⊆ X, s.Nonempty → ∃ x ∈ s, ∃ O : Set K, IsOpen O ∧ O ∩ s = {x}

/-- Subsets of scattered sets are scattered. -/
theorem IsScatteredSet.mono {X Y : Set K} (hX : IsScatteredSet X) (hYX : Y ⊆ X) :
    IsScatteredSet Y :=
  fun s hs hne ↦ hX s (hs.trans hYX) hne

/-- The Cantor–Bendixson levels of a set `S`: `cbLevel S α` is the set of points of `S` which
are accumulation points of `cbLevel S β` for every `β < α`. -/
def cbLevel (S : Set K) (α : Ordinal.{u}) : Set K :=
  S ∩ ⋂ β : Iio α, derivedSet (cbLevel S β)
termination_by α
decreasing_by exact β.property

/-- The defining equation of `cbLevel`. -/
theorem cbLevel_eq (S : Set K) (α : Ordinal.{u}) :
    cbLevel S α = S ∩ ⋂ β : Iio α, derivedSet (cbLevel S β) := by
  rw [cbLevel]

/-- The Cantor–Bendixson height of `S`: the least `α` with `cbLevel S (α + 1)` empty. -/
def cbHeight (S : Set K) : Ordinal.{u} :=
  sInf {α | cbLevel S (Order.succ α) = ∅}

/-- The top Cantor–Bendixson level of `S` (the set `Z(S)` of Avilés and Krupski). -/
def cbTop (S : Set K) : Set K :=
  cbLevel S (cbHeight S)

/-- Every Cantor–Bendixson level of `S` is contained in `S`. -/
theorem cbLevel_subset (S : Set K) (α : Ordinal.{u}) : cbLevel S α ⊆ S := by
  rw [cbLevel_eq]
  exact inter_subset_left

/-- The Cantor–Bendixson levels decrease. -/
theorem cbLevel_antitone (S : Set K) {α β : Ordinal.{u}} (hβα : β ≤ α) :
    cbLevel S α ⊆ cbLevel S β := by
  intro x hx
  rw [cbLevel_eq] at hx ⊢
  refine ⟨hx.1, mem_iInter.2 fun γ ↦ ?_⟩
  exact mem_iInter.1 hx.2 ⟨γ.val, lt_of_lt_of_le γ.property hβα⟩

/-- The successor level consists of accumulation points of the previous level. -/
theorem cbLevel_succ_subset_derivedSet (S : Set K) (α : Ordinal.{u}) :
    cbLevel S (Order.succ α) ⊆ derivedSet (cbLevel S α) := by
  intro x hx
  rw [cbLevel_eq] at hx
  exact mem_iInter.1 hx.2 ⟨α, Order.lt_succ α⟩

/-- A point of a level which accumulates at that level lies in the next level. -/
theorem mem_cbLevel_succ {S : Set K} {α : Ordinal.{u}} {x : K} (hx : x ∈ cbLevel S α)
    (hd : x ∈ derivedSet (cbLevel S α)) : x ∈ cbLevel S (Order.succ α) := by
  rw [cbLevel_eq]
  refine ⟨cbLevel_subset S α hx, mem_iInter.2 fun γ ↦ ?_⟩
  have hγ : γ.val ≤ α := Order.lt_succ_iff.1 γ.property
  exact derivedSet_mono _ _ (cbLevel_antitone S hγ) hd

/-- The Cantor–Bendixson levels are monotone in the set. -/
theorem cbLevel_mono {S T : Set K} (hST : S ⊆ T) (α : Ordinal.{u}) :
    cbLevel S α ⊆ cbLevel T α := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro x hx
    rw [cbLevel_eq] at hx ⊢
    refine ⟨hST hx.1, mem_iInter.2 fun β ↦ ?_⟩
    exact derivedSet_mono _ _ (ih β.val β.property) (mem_iInter.1 hx.2 β)

/-- In a `T1` space the levels of a closed set are closed. -/
theorem isClosed_cbLevel [T1Space K] {S : Set K} (hS : IsClosed S) (α : Ordinal.{u}) :
    IsClosed (cbLevel S α) := by
  rw [cbLevel_eq]
  exact hS.inter (isClosed_iInter fun _ ↦ isClosed_derivedSet _)

/-- In a Hausdorff space the levels of a compact set are compact. -/
theorem isCompact_cbLevel [T2Space K] {S : Set K} (hS : IsCompact S) (α : Ordinal.{u}) :
    IsCompact (cbLevel S α) :=
  hS.of_isClosed_subset (isClosed_cbLevel hS.isClosed α) (cbLevel_subset S α)

/-- The levels of a scattered set eventually become empty. -/
theorem exists_cbLevel_succ_eq_empty {S : Set K} (hsc : IsScatteredSet S) :
    ∃ α : Ordinal.{u}, cbLevel S (Order.succ α) = ∅ := by
  have hni := not_injective_of_ordinal (cbLevel S)
  have key : ∀ a b : Ordinal.{u}, a < b → cbLevel S a = cbLevel S b →
      cbLevel S (Order.succ a) = ∅ := by
    intro a b hab heq
    have hsucc : cbLevel S (Order.succ a) = cbLevel S a := by
      refine (cbLevel_antitone S (Order.le_succ a)).antisymm ?_
      rw [heq]
      exact cbLevel_antitone S (Order.succ_le_of_lt hab)
    rw [hsucc]
    by_contra hne
    obtain ⟨x, hx, O, hO, hOx⟩ :=
      hsc _ (cbLevel_subset S a) (ne_empty_iff_nonempty.1 hne)
    have hacc := cbLevel_succ_subset_derivedSet S a (hsucc ▸ hx)
    obtain ⟨y, hy, hyx⟩ := accPt_iff_nhds.1 hacc O (hO.mem_nhds (hOx.ge rfl).1)
    exact hyx (hOx.le hy)
  by_contra h
  apply hni
  intro a b hab
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact h ⟨a, key a b hlt hab⟩
  · exact h ⟨b, key b a hlt hab.symm⟩

/-- For a scattered set, the level after the height is empty. -/
theorem cbLevel_succ_cbHeight {S : Set K} (hsc : IsScatteredSet S) :
    cbLevel S (Order.succ (cbHeight S)) = ∅ :=
  csInf_mem (s := {α | cbLevel S (Order.succ α) = ∅}) (exists_cbLevel_succ_eq_empty hsc)

/-- The top level lies in the set. -/
theorem cbTop_subset (S : Set K) : cbTop S ⊆ S := by
  exact cbLevel_subset S _

/-- The top level of a compact scattered set is finite. -/
theorem cbTop_finite [T2Space K] {S : Set K} (hS : IsCompact S) (hsc : IsScatteredSet S) :
    (cbTop S).Finite := by
  have hZ : IsCompact (cbTop S) := isCompact_cbLevel hS _
  refine hZ.finite ⟨discreteTopology_of_noAccPts fun x hx hacc ↦ ?_⟩
  have := mem_cbLevel_succ hx hacc
  rw [cbLevel_succ_cbHeight hsc] at this
  exact this

/-- The top level of a nonempty compact set is nonempty. -/
theorem cbTop_nonempty [T2Space K] {S : Set K} (hS : IsCompact S) (hne : S.Nonempty) :
    (cbTop S).Nonempty := by
  by_contra hZ
  rw [not_nonempty_iff_eq_empty] at hZ
  have hsucc : ∀ β : Iio (cbHeight S), (cbLevel S (Order.succ β.val)).Nonempty := by
    intro β
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact (csInf_le' h).not_gt (mem_Iio.1 β.property)
  let t : Option (Iio (cbHeight S)) → Set K := fun i ↦
    i.elim S fun β ↦ cbLevel S (Order.succ β.val)
  have htd : Directed (· ⊇ ·) t := by
    intro i j
    rcases i with _ | β <;> rcases j with _ | γ
    · exact ⟨none, le_rfl, le_rfl⟩
    · exact ⟨some γ, cbLevel_subset S _, le_rfl⟩
    · exact ⟨some β, le_rfl, cbLevel_subset S _⟩
    · rcases le_total β γ with h | h
      · exact ⟨some γ, cbLevel_antitone S (Order.succ_le_succ (Subtype.mono_coe _ h)), le_rfl⟩
      · exact ⟨some β, le_rfl, cbLevel_antitone S (Order.succ_le_succ (Subtype.mono_coe _ h))⟩
  have htn : ∀ i, (t i).Nonempty := by
    rintro (_ | β)
    · exact hne
    · exact hsucc β
  have htc : ∀ i, IsCompact (t i) := by
    rintro (_ | β)
    · exact hS
    · exact isCompact_cbLevel hS _
  have htcl : ∀ i, IsClosed (t i) := fun i ↦ (htc i).isClosed
  obtain ⟨x, hx⟩ :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t htd htn htc htcl
  rw [mem_iInter] at hx
  have hmem : x ∈ cbTop S := by
    rw [cbTop, cbLevel_eq]
    exact ⟨hx none, mem_iInter.2 fun β ↦ cbLevel_succ_subset_derivedSet S β.val (hx (some β))⟩
  rw [hZ] at hmem
  exact hmem

/-- The height is monotone (the larger set scattered). -/
theorem cbHeight_mono {S T : Set K} (hST : S ⊆ T) (hTsc : IsScatteredSet T) :
    cbHeight S ≤ cbHeight T := by
  apply csInf_le'
  change cbLevel S (Order.succ (cbHeight T)) = ∅
  exact eq_empty_of_subset (cbLevel_mono hST _) (cbLevel_succ_cbHeight hTsc)

/-- For sets of equal height the top level is monotone. -/
theorem cbTop_mono {S T : Set K} (hST : S ⊆ T) (h : cbHeight S = cbHeight T) :
    cbTop S ⊆ cbTop T := by
  unfold cbTop
  rw [h]
  exact cbLevel_mono hST _

end TopologyByExample.OpenProblems.Solutions.TbeOp0635
