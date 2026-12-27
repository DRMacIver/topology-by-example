/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ThinSupports
public import TopologyByExample.Theorems.ConnectedCuts.FiniteHindman

/-!
# Only finitely many restrictions to a fixed thin null limit

On the finitely many paths covering the fixed support, every other
generator is constant apart from finitely many positions. If two
generators share those constants, they differ at most finitely often
on the fixed support. Pattern repetition rules out even one discrepancy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {P H : Set Full} {A B C : Full}

theorem finite_discrepancy {D : Set Full} (hd : D.Finite)
    {E : Set V} (he : E.Finite)
    (hc : ∀ x ∈ support A, x ∉ E → ∃ u ∈ D, x ∈ support u)
    (hs : ∀ u ∈ D, ∃ c, ConstantAlong u B c ∧ ConstantAlong u C c) :
    {x ∈ support A | B x ≠ C x}.Finite := by
  have h (u : Full) (hu : u ∈ D) : {x ∈ support u | B x ≠ C x}.Finite := by
    obtain ⟨_, h₁, h₂⟩ := hs u hu
    refine (Set.Finite.union h₁ h₂).subset ?_
    rintro x ⟨hx, hn⟩
    exact or_iff_not_imp_left.mpr fun h ↦
      ⟨hx, fun he ↦ h ⟨hx, fun hb ↦ hn (hb.trans he.symm)⟩⟩
  apply (he.union (hd.biUnion h)).subset
  rintro x ⟨hx, hn⟩
  refine or_iff_not_imp_left.mpr fun hh ↦ ?_
  obtain ⟨u, hu, hm⟩ := hc x hx hh
  exact mem_iUnion₂.mpr ⟨u, hu, hm, hn⟩

theorem no_discrepancy (ha : NullLimit A) (hb : NullLimit B) (hc : NullLimit C)
    (hf : {x ∈ support A | B x ≠ C x}.Finite) : EqOn B C (support A) := by
  intro x hx
  by_contra hn
  let D : Set Full := {A, B, C}
  have hd : D.Finite := ((finite_singleton _).insert _).insert _
  have hs : ∀ u ∈ D, NullLimit u := by
    rintro _ (rfl | rfl | rfl)
    · exact ha
    · exact hb
    · exact hc
  refine infinite_pattern hd hs (P := {x ∈ support A | B x ≠ C x}) ⟨x, hx, hn⟩ ?_ hf
  rintro y ⟨hy, he⟩ z h
  have h₁ := h A (by simp [D])
  have h₂ := h B (by simp [D])
  have h₃ := h C (by simp [D])
  exact ⟨h₁.trans_ne hy, (h₂.trans_ne he).trans_eq h₃.symm⟩

/-- A finite list suffices to represent all the restrictions to one support. -/
theorem finite_restrictions (ha : Thin P A) (hn : NullLimit A)
    (ht : ∀ B ∈ H, Thin P B) (hh : ∀ B ∈ H, NullLimit B) :
    ∃ J : Set Full, J.Finite ∧ ∀ B ∈ H, ∃ C ∈ J, EqOn B C (support A) := by
  classical
  obtain ⟨D, hd, hf, E, he, hc⟩ := ha.cover
  have : Finite D := hf
  choose k hk using fun B : ↥H ↦ fun u : ↥D ↦
    (ht B B.property).along u (hd u.property)
  let s : ↥(range k) → ↥H := fun b ↦ b.property.choose
  have hs (b : ↥(range k)) : k (s b) = b.val := b.property.choose_spec
  refine ⟨range (fun b ↦ (s b).val), finite_range _, fun B hB ↦ ?_⟩
  let b : ↥(range k) := ⟨k ⟨B, hB⟩, mem_range_self _⟩
  refine ⟨(s b).val, mem_range_self b,
    no_discrepancy hn (hh _ hB) (hh _ (s b).property) (finite_discrepancy hf he hc ?_)⟩
  intro u hu
  have h := hk (s b) ⟨u, hu⟩
  rw [hs] at h
  exact ⟨_, hk ⟨B, hB⟩ ⟨u, hu⟩, h⟩

end TopologyByExample.ConnectedCuts.Boolean
