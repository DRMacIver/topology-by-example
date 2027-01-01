/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.IdealOrder

/-!
# Incompatible choices of minimal upper bounds

Two first-level stages have uncountably many minimal common upper bounds
at the second level. This exhibits failures of binary joins and coherence
in the directed complete model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*}

/-- In a C-space, a compact open set has only finitely many points
which are the unique members of the set below themselves. -/
theorem CSpace.finite_minimal [TopologicalSpace X] [CSpace X] {U : Set X}
    (ho : IsOpen U) (hc : IsCompact U) :
    {p ∈ U | ∀ q ∈ U, SpecLE q p → q = p}.Finite := by
  have hcov : U ⊆ ⋃ q ∈ U, interior (saturation ({q} : Set X)) := by
    intro p hp
    obtain ⟨q, hq, hqp⟩ := CSpace.exists_mem_interior_saturation U ho p hp
    exact mem_iUnion₂.mpr ⟨q, hq, hqp⟩
  obtain ⟨F, hf, hfin, hs⟩ := hc.elim_finite_subcover_image (fun _ _ ↦ isOpen_interior) hcov
  refine hfin.subset ?_
  rintro p ⟨hp, hm⟩
  obtain ⟨q, hq, hqp⟩ := mem_iUnion₂.mp (hs hp)
  have h : p ∈ saturation {q} := interior_subset hqp
  rw [saturation_singleton_eq] at h
  exact hm q (hf hq) h ▸ hq

namespace Alpha.ScottLadder

open Point

/-- The empty record at level one. -/
def left : Stage := Stage.atLevel ∅ finite_empty 0

/-- A record at level one requiring the first ordinal. -/
def right : Stage := Stage.single ⊥

/-- A record at level two with one further label. -/
def bound (i : OmegaOne) : Stage :=
  Stage.atLevel {i, ⊥} ((finite_singleton _).insert _) 1

/-- Distinct labels give different records. -/
theorem bound_injective : Function.Injective bound := by
  intro i j he
  have hl : ({i, ⊥} : Set OmegaOne) = {j, ⊥} := congrArg Stage.labels he
  have h₁ : i = j ∨ i = ⊥ := hl.le (mem_insert _ _)
  have h₂ : j = i ∨ j = ⊥ := hl.ge (mem_insert _ _)
  exact h₁.elim id (fun hi ↦ h₂.elim Eq.symm (fun hj ↦ hi.trans hj.symm))

/-- The two level-one records cannot be combined at level one. -/
theorem two_le {a : Stage} (h : left ≤ a) (h' : right ≤ a) : 2 ≤ a.level := by
  rcases (Stage.le_iff _ _).mp h with rfl | hs
  · exact (notMem_empty (⊥ : OmegaOne) (Stage.labels_mono h' rfl)).elim
  exact hs.1

/-- Each `bound i` is an upper bound of the two records. -/
theorem le_bound (i : OmegaOne) : left ≤ bound i ∧ right ≤ bound i := by
  refine ⟨Or.inr ⟨Nat.lt_succ_self 1, ?_⟩, Or.inr ⟨Nat.lt_succ_self 1, ?_⟩⟩
  · simp [Stage.expand, left, Stage.atLevel]
  simp [Stage.expand, right, bound, Stage.single, Stage.atLevel]

variable {V : OmegaOne → Set X}

/-- The embedding of records into the ideal model reflects the order. -/
theorem stage_le_stage {a b : Stage} :
    SpecLE (stage V a) (stage V b) ↔ a ≤ b :=
  stage_le

/-- The embedding of records into the ideal model is injective. -/
theorem stage_injective (V : OmegaOne → Set X) : Function.Injective (stage V) := by
  intro a b h
  apply le_antisymm
  · exact (stage_le_stage (V := V)).mp (h ▸ specLE_refl _)
  exact (stage_le_stage (V := V)).mp (h ▸ specLE_refl _)

/-- The upper bounds just constructed are minimal even among all points. -/
theorem minimal_bound (i : OmegaOne) (p : Point V)
    (hp : p ∈ cone V left ∩ cone V right) (h : SpecLE p (stage V (bound i))) :
    p = stage V (bound i) := by
  cases p with
  | leaf y => cases eq_of_leaf h
  | node I =>
    obtain ⟨a, ha, hl, hr⟩ := I.directed _ hp.1 _ hp.2
    have hab : a ≤ bound i := Order.Ideal.mem_principal.mp (node_le.mp h ha)
    have he : a = bound i := ((Stage.le_iff _ _).mp hab).resolve_right
      (fun ht ↦ ht.1.not_ge (two_le hl hr))
    exact SpecLE.antisymm h (stage_le.mpr (he ▸ ha))

/-- The intersection of two compact open cones has uncountably many minimal points. -/
theorem many_minimal (V : OmegaOne → Set X) :
    ¬{p ∈ cone V left ∩ cone V right |
      ∀ q ∈ cone V left ∩ cone V right, SpecLE q p → q = p}.Countable := by
  have hi := (stage_injective V).comp bound_injective
  intro hc
  apply not_countable_univ (α := OmegaOne)
  refine (hc.preimage hi).mono ?_
  intro i _
  exact ⟨⟨Order.Ideal.mem_principal.mpr (le_bound i).1,
    Order.Ideal.mem_principal.mpr (le_bound i).2⟩, minimal_bound i⟩

/-- The two level-one points have no least upper bound. -/
theorem no_join (V : OmegaOne → Set X) :
    ¬∃ p, IsSpecLUB {stage V left, stage V right} p := by
  rintro ⟨p, h⟩
  have hp : p ∈ cone V left ∩ cone V right :=
    ⟨stage_le.mp (h.1 _ (Or.inl rfl)), stage_le.mp (h.1 _ (Or.inr rfl))⟩
  apply many_minimal V
  refine (countable_singleton p).mono ?_
  rintro q ⟨hq, hm⟩
  refine (hm p hp (h.2 q ?_)).symm
  rintro _ (rfl | h')
  · exact stage_le.mpr hq.1
  exact (mem_singleton_iff.mp h').symm ▸ stage_le.mpr hq.2

/-- The ideal model is never coherent. -/
theorem not_coherent (V : OmegaOne → Set X) : ¬CoherentSpace (Point V) := by
  intro h
  have : CSpace (Point V) := cSpace_of_bSpace
  have hc (a : Stage) : IsCompact (cone V a) := by
    rw [← saturation_stage]
    exact isCompact_saturation_singleton _
  have k := h.isCompact_inter _ _ (hc left) (IsOpen.isSaturated (isOpen_cone V left))
    (hc right) (IsOpen.isSaturated (isOpen_cone V right))
  exact many_minimal V (CSpace.finite_minimal
    ((isOpen_cone V left).inter (isOpen_cone V right)) k).countable

end Alpha.ScottLadder

end TopologyByExample
