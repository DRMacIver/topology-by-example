/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DispersionCycleConnected
public import TopologyByExample.Operators.DispersionCycleDimension
public import TopologyByExample.Operators.DispersionCycleMetric
public import TopologyByExample.Operators.DispersionTriple
import Mathlib.Topology.Separation.Connected

/-!
# A marked cycle of three copies of a space with a dispersion point

Choose two sites on different sides of an open separation of the puncture.
Identify them in reverse order in a pair of copies. Attach the third copy
at the first junction, using a fresh label away from the apex if the model
is rigid and the apex itself otherwise. This preserves rigidity in both
directions while the cycle remains a retract without the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

universe u

namespace TopologyByExample

namespace DispersionCycle

/-- Choices for the three copies and their junctions. -/
structure Model (X : Type u) [TopologicalSpace X] where
  /-- Dispersion point. -/
  p : X
  /-- First site. -/
  a : X
  /-- Second site. -/
  b : X
  /-- Site on the third copy. -/
  c : X
  /-- Open part containing the first site. -/
  U : Set X
  /-- Open part containing the second site. -/
  V : Set X
  puncture : IsTotallyDisconnected ({p}ᶜ : Set X)
  openU : IsOpen U
  openV : IsOpen V
  disjoint : Disjoint U V
  union : U ∪ V = {p}ᶜ
  memU : a ∈ U
  memV : b ∈ V
  fresh : c ≠ a ∧ c ≠ b
  choice : c ≠ p ↔ RigidSpace X
  /-- The two-copy cycle. -/
  Y : Type u
  /-- Its topology. -/
  [topology : TopologicalSpace Y]
  /-- The cycle is completely metrizable. -/
  [complete : IsCompletelyMetrizableSpace Y]
  /-- First embedding. -/
  f : X → Y
  /-- Second embedding. -/
  g : X → Y
  pair : Pair a b f g

attribute [instance] Model.topology Model.complete

variable {X : Type u} [TopologicalSpace X]

namespace Model

variable (s : Model X)

/-- The complete construction with the third copy attached. -/
abbrev Space := WedgeAt s.Y X (s.f s.a) s.c

/-- The first site differs from the apex. -/
theorem neA : s.a ≠ s.p := s.union.subset (Or.inl s.memU)
/-- The second site differs from the apex. -/
theorem neB : s.b ≠ s.p := s.union.subset (Or.inr s.memV)
/-- The separated sites differ. -/
theorem ne : s.a ≠ s.b := fun h ↦ disjoint_left.mp s.disjoint (h ▸ s.memU) s.memV

open WedgeAt

/-- The wedge realises the prescribed intersection pattern. -/
theorem triple [T1Space X] :
    Triple s.a s.b s.c ((inl : s.Y → s.Space) ∘ s.f) (inl ∘ s.g) inr := by
  have hl : IsClosedEmbedding (inl : s.Y → s.Space) := isClosedEmbedding_inl isClosed_singleton
  have hj : s.f s.a = s.g s.b := (s.pair.cross _ _).mpr (Or.inl ⟨rfl, rfl⟩)
  refine ⟨hl.comp s.pair.left, hl.comp s.pair.right,
    isClosedEmbedding_inr isClosed_singleton, ?_, ?_, ?_, ?_⟩
  · rw [← union_assoc, range_comp, range_comp, ← image_union, s.pair.cover, image_univ,
      WedgeAt.range_inl_union_range_inr]
  · intro x y
    rw [Function.comp_apply, Function.comp_apply, inl_injective.eq_iff, s.pair.cross]
  · intro x y
    rw [Function.comp_apply, inl_eq_inr_iff, s.pair.left.injective.eq_iff]
  · intro x y
    rw [Function.comp_apply, inl_eq_inr_iff, hj, s.pair.right.injective.eq_iff]

/-- The choice of the third site preserves and reflects rigidity. -/
theorem rigid_iff [IsCompletelyMetrizableSpace X] [PreconnectedSpace X] [Nontrivial X] :
    RigidSpace s.Space ↔ RigidSpace X := by
  have : IsCompletelyMetrizableSpace s.Space :=
    (isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  constructor
  · intro hr
    by_contra hn
    have he : s.c = s.p := of_not_not fun h ↦ hn (s.choice.mp h)
    unfold Space at hr
    rw [he] at hr
    exact s.pair.wedge_not_rigid s.puncture hn hr
  · intro hr
    exact s.triple.rigid s.puncture s.openU s.openV s.disjoint s.union s.memU s.memV
      (s.choice.mpr hr) s.fresh.1 s.fresh.2

/-- A two-site gluing in a complete metric gives the required model. -/
theorem exists_model [IsCompletelyMetrizableSpace X] [HasDispersionPoint X] [Nontrivial X] :
    Nonempty (Model X) := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  obtain ⟨a, b, U, V, ha, hb, hab, hu, hv, hd, he, hau, hbv⟩ := exists_open_sides hp
  obtain ⟨Y, ty, f, g, hY, hf, hg, hcov, hcross⟩ := exists_cycle hab
  have hc : ∃ c : X, (c ≠ a ∧ c ≠ b) ∧ (c ≠ p ↔ RigidSpace X) := by
    by_cases hr : RigidSpace X
    · have : Infinite X := PreconnectedSpace.infinite
      obtain ⟨c, h⟩ := (((finite_singleton p).insert b).insert a).exists_notMem
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at h
      exact ⟨c, ⟨h.1, h.2.1⟩, iff_of_true h.2.2 hr⟩
    exact ⟨p, ⟨ha.symm, hb.symm⟩, iff_of_false (not_not.mpr rfl) hr⟩
  obtain ⟨c, hfresh, hchoice⟩ := hc
  exact ⟨⟨p, a, b, c, U, V, hp, hu, hv, hd, he, hau, hbv, hfresh, hchoice,
    Y, f, g, ⟨hf, hg, hcov, hcross⟩⟩⟩

end Model

open Classical in
/-- Use the original space when the hypotheses for the construction fail. -/
def bundle (X : Type u) [TopologicalSpace X] : Σ Y : Type u, TopologicalSpace Y :=
  if h : IsCompletelyMetrizableSpace X ∧ HasDispersionPoint X ∧ Nontrivial X then
    let := h.1
    let := h.2.1
    let := h.2.2
    let s := Classical.choice (Model.exists_model (X := X))
    ⟨s.Space, inferInstance⟩
  else ⟨X, inferInstance⟩

end DispersionCycle

/-- Two copies with opposite identifications and a third attached at one junction. -/
def DispersionCycle (X : Type u) [TopologicalSpace X] : Type u :=
  (DispersionCycle.bundle X).1

namespace DispersionCycle

instance (X : Type u) [TopologicalSpace X] : TopologicalSpace (DispersionCycle X) :=
  (bundle X).2

variable {X : Type u} [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [HasDispersionPoint X]

/-- Reduce a property of the cycle to arbitrary choices of the construction data. -/
theorem transfer (P : ∀ Y : Type u, [TopologicalSpace Y] → Prop) (hn : ¬Subsingleton X)
    (h : ∀ s : Model X, P s.Space) : P (DispersionCycle X) := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  change @P (bundle X).1 (bundle X).2
  rw [bundle, dite_eq_left (show
    IsCompletelyMetrizableSpace X ∧ HasDispersionPoint X ∧ Nontrivial X from
      ⟨inferInstance, inferInstance, inferInstance⟩)]
  exact h _

end DispersionCycle

end TopologyByExample
