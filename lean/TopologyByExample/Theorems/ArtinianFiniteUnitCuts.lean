/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.FiniteT0
import TopologyByExample.Theorems.ConnectednessExtremes
import Mathlib.Tactic.TypeStar

/-!
# Cut points at the extremes of connectedness

Hyperconnectedness together with ultraconnectedness rules out a cut
point in any space. For finite connected completely normal orders a
regular-open basis instead forces a cut point as soon as the order
is nontrivial.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HasCutPoint

variable {X : Type*} [TopologicalSpace X]

/-- No puncture disconnects a hyperconnected ultraconnected space. -/
theorem impossible [PreirreducibleSpace X] [UltraconnectedSpace X] : ¬ HasCutPoint X := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  apply hp
  rintro U V hu hv hcov ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  obtain ⟨a, ha, hb⟩ := nonempty_preirreducible_inter hu hv ⟨x, hxu⟩ ⟨y, hyv⟩
  by_cases hap : a ∈ ({p} : Set X)ᶜ
  · exact ⟨a, hap, ha, hb⟩
  have hpa : a = p := not_not.mp hap
  obtain ⟨z, hzx, hzy⟩ := UltraconnectedSpace.exists_specializes x y
  have hz : z ∈ U ∪ V := by
    by_cases hzp : z = p
    · exact Or.inl ((hpa.trans hzp.symm) ▸ ha)
    exact hcov hzp
  exact hz.elim (fun h ↦ ⟨y, hy, hzy.mem_open hu h, hyv⟩)
    (fun h ↦ ⟨x, hx, hxu, hzx.mem_open hv h⟩)

/-- The least point of a nontrivial finite connected completely normal
semiregular order is a cut point. -/
theorem finite_tree [Finite X] [T0Space X] [PreconnectedSpace X] [CompletelyNormalSpace X]
    [SemiregularSpace X] (hne : ¬ Subsingleton X) : HasCutPoint X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hne
  have comp := FiniteT0.completelyNormalSpace_iff_comparable_below.mp
    (inferInstance : CompletelyNormalSpace X)
  obtain ⟨r, -, hr⟩ := Finite.exists_le_maximal (α := Xᵒᵈ) (p := fun _ ↦ True)
    (a := OrderDual.toDual (Classical.arbitrary X)) trivial
  let p := OrderDual.ofDual r
  have hp : IsMin p := fun _ h ↦ hr.2 trivial h
  have hclopen : IsClopen (Ici p) := by
    refine ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr ?_,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici p)⟩
    intro x y hxy hx
    exact (comp x p y hx hxy).elim id (fun h ↦ hp h)
  have hl : ∀ z, p ≤ z := by
    rcases preconnectedSpace_iff_clopen.mp (inferInstance : PreconnectedSpace X)
        _ hclopen with he | he
    · exact ((nonempty_Ici (a := p)).ne_empty he).elim
    exact fun z ↦ (show z ∈ Ici p by rw [he]; exact mem_univ _)
  obtain ⟨b, hbp⟩ := exists_ne p
  obtain ⟨q', -, hq⟩ := Finite.exists_le_maximal (α := Xᵒᵈ)
    (p := fun z ↦ OrderDual.ofDual z ≠ p) (a := OrderDual.toDual b) hbp
  let q := OrderDual.ofDual q'
  have hqp : q ≠ p := hq.1
  have hmin : ∀ z : X, z ≠ p → z ≤ q → q ≤ z := fun _ h hz ↦ hq.2 h hz
  let V : Set X := {z | z ≠ p ∧ ¬ q ≤ z}
  have hv : IsOpen V := by
    apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    intro x y hxy hx
    refine ⟨fun h ↦ hx.1 (le_antisymm (hxy.trans h.le) (hl x)), fun h ↦ hx.2 ?_⟩
    exact (comp y x q hxy h).elim (hmin _ hx.1) id
  have hex : V.Nonempty := by
    by_contra hn
    apply hqp
    refine le_antisymm (FiniteT0.semiregularSpace_iff_common_upper_bounds.mp
      (inferInstance : SemiregularSpace X) q p ?_) (hl q)
    intro z hz
    by_cases h : z = p
    · exact ⟨q, le_rfl, h.le.trans (hl q)⟩
    exact ⟨z, by_contra fun h' ↦ hn ⟨z, h, h'⟩, le_rfl⟩
  obtain ⟨z, hz⟩ := hex
  refine ⟨p, fun hc ↦ ?_⟩
  have hu := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici q)
  have hcov : ({p}ᶜ : Set X) ⊆ Ici q ∪ V := by
    intro w hw
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨hw, hn⟩
  obtain ⟨w, -, hw, hw'⟩ :=
    hc (Ici q) V hu hv hcov ⟨q, hqp, mem_Ici.mpr le_rfl⟩ ⟨z, hz.1, hz⟩
  exact hw'.2 hw

end TopologyByExample.HasCutPoint
