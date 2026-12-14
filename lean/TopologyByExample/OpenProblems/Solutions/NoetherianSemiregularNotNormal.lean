/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06

/-!
# A Noetherian semiregular space that is not normal

Let `P` be the five-point poset with minimal elements `a`, `b` and maximal elements `c₁`, `c₂`,
`c₃`, ordered by `a < c₁`, `a < c₂`, `b < c₂` and `b < c₃`, with the topology whose open sets
are the upper sets. The space is finite, hence Noetherian. The smallest neighbourhood `Ici x` of
each point `x` is regular open, so the regular open sets form a base and the space is
semiregular. The points `a` and `b` are closed, but every open set containing `a` and every open
set containing `b` contain `c₂`, so the space is not normal, and in particular not completely
normal. This answers TBE-OP-9426 and TBE-OP-9885 positively.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NoetherianSemiregularNotNormal

open FrontierMined

/-- The five-point poset with `a < c₁`, `a < c₂`, `b < c₂` and `b < c₃`. -/
inductive FivePoint : Type
  /-- The minimal point below `c₁` and `c₂`. -/
  | a
  /-- The minimal point below `c₂` and `c₃`. -/
  | b
  /-- The maximal point above `a` only. -/
  | c₁
  /-- The maximal point above both `a` and `b`. -/
  | c₂
  /-- The maximal point above `b` only. -/
  | c₃
  deriving DecidableEq, Fintype

namespace FivePoint

/-- The order relation of `FivePoint`, as a Boolean function. -/
def leB : FivePoint → FivePoint → Bool
  | a, a | b, b | c₁, c₁ | c₂, c₂ | c₃, c₃ => true
  | a, c₁ | a, c₂ | b, c₂ | b, c₃ => true
  | _, _ => false

instance : PartialOrder FivePoint where
  le x y := leB x y = true
  le_refl x := by cases x <;> rfl
  le_trans x y z := by cases x <;> cases y <;> cases z <;> decide
  le_antisymm x y := by cases x <;> cases y <;> decide

instance : DecidableRel (α := FivePoint) (· ≤ ·) := fun x y ↦
  inferInstanceAs (Decidable (leB x y = true))

/-- `FivePoint` carries the upper set topology. -/
instance : TopologicalSpace FivePoint := Topology.upperSet FivePoint

instance : Topology.IsUpperSet FivePoint := ⟨rfl⟩

/-- In the upper set topology, a point lies in the interior of the closure of `s` if and only
if every point above it lies below some point of `s`. -/
theorem mem_interior_closure_iff {s : Set FivePoint} {x : FivePoint} :
    x ∈ interior (closure s) ↔ ∀ y, x ≤ y → ∃ z ∈ s, y ≤ z := by
  rw [← compl_compl (interior _), ← closure_compl, mem_compl_iff,
    Topology.IsUpperSet.closure_eq_lowerClosure, Topology.IsUpperSet.closure_eq_lowerClosure]
  simp only [SetLike.mem_coe, mem_lowerClosure, mem_compl_iff, not_exists, not_and]
  refine forall_congr' fun y ↦ ⟨fun h hxy ↦ ?_, fun h hs hxy ↦ ?_⟩
  · by_contra hne
    exact h (fun z hz hyz ↦ hne ⟨z, hz, hyz⟩) hxy
  · obtain ⟨z, hz, hyz⟩ := h hxy
    exact hs z hz hyz

/-- The smallest neighbourhood of each point is regular open. -/
theorem interior_closure_Ici (x : FivePoint) : interior (closure (Ici x)) = Ici x := by
  ext y
  rw [mem_interior_closure_iff, mem_Ici]
  simp only [mem_Ici]
  revert x y
  decide

instance : SemiregularSpace FivePoint := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun u hu ↦ ?_) fun x u hx hu ↦ ?_⟩
  · rw [← show interior (closure u) = u from hu]
    exact isOpen_interior
  · refine ⟨Ici x, interior_closure_Ici x, self_mem_Ici, fun y hy ↦ ?_⟩
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hu) hy hx

/-- `FivePoint` is not normal: the closed points `a` and `b` have no disjoint neighbourhoods. -/
theorem not_normalSpace : ¬NormalSpace FivePoint := by
  intro h
  have hclosed (x : FivePoint) (hx : ∀ y, y ≤ x → y = x) : IsClosed ({x} : Set FivePoint) :=
    Topology.IsUpperSet.isClosed_iff_isLower.2 fun y z hzy hy ↦ by
      rw [mem_singleton_iff] at hy ⊢
      subst hy
      exact hx z hzy
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
    normal_separation (hclosed a (by decide)) (hclosed b (by decide))
      (disjoint_singleton.2 (by decide))
  have hU' := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU
  have hV' := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV
  have h₁ : c₂ ∈ U := hU' (show a ≤ c₂ by decide) (haU rfl)
  have h₂ : c₂ ∈ V := hV' (show b ≤ c₂ by decide) (hbV rfl)
  exact hUV.notMem_of_mem_left h₁ h₂

end FivePoint

open FivePoint

/-- TBE-OP-9426. There is a Noetherian semiregular space that is not normal. -/
theorem op9426 : Curated100Frontier9426 :=
  ⟨FivePoint, inferInstance, inferInstance, inferInstance, not_normalSpace⟩

/-- TBE-OP-9885. There is a Noetherian semiregular space that is not completely normal. -/
theorem op9885 : Curated100Frontier9885 :=
  ⟨FivePoint, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_normalSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.NoetherianSemiregularNotNormal
