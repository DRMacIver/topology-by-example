/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Interface
public import TopologyByExample.Spaces.MooreLSpace.Interface

/-!
# Stationary partition and closure points at the second uncountable ordinal

Use the Ulam matrix to give each countable ordinal a stationary fiber among the
points of cofinality ℵ₁. Closure under a function is a diagonal club condition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo MooreLSpace

/-- Intersecting with a club preserves stationarity on the second uncountable ordinal. -/
public theorem restrict_club {S C : Set Omega2} (hs : IsStationary S) (hc : IsClub C) :
    IsStationary (S ∩ C) := by
  intro U hu
  obtain ⟨x, hx, hxc, hxu⟩ := hs (IsClub.inter aleph0_lt_cof_omega2.ne' hc hu)
  exact ⟨x, ⟨hx, hxc⟩, hxu⟩

/-- The two presentations of the first uncountable ordinal have the same size. -/
public theorem mk_countable_ordinals : #Ω = ℵ₁ := by
  change Cardinal.mk (Ordinal.omega.{0} 1).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- Fewer than ℵ₂ stationary tests suffice for the Ulam matrix. -/
private theorem stationary_fiber {S : Set Omega2} (hs : IsStationary S) (f : Omega2 → Omega1) :
    ∃ i, IsStationary (S ∩ f ⁻¹' {i}) := by
  apply (isStationary_iUnion_iff aleph0_lt_cof_omega2.ne'
    (ι := Omega1) (by rw [lift_id, lift_id, mk_omega1, cof_omega2]; exact lt_succ _)).mp
  exact hs.mono fun x hx ↦ mem_iUnion.mpr ⟨f x, hx, rfl⟩

/-- Assign labels so that each countable ordinal occurs stationarily often on
the points of cofinality ℵ₁. -/
public theorem exists_stationary_labels :
    ∃ h : Omega2 → Ω, ∀ i, IsStationary (E ∩ h ⁻¹' {i}) := by
  classical
  let : Nonempty Omega1 := Cardinal.nonempty_ord_toType (aleph_pos 1).ne'
  let f (x y : Omega2) := if h : x < y then code y ⟨x, h⟩ else Classical.arbitrary Omega1
  choose g hg using fun x ↦ stationary_fiber (restrict_club isStationary_E (isClub_Ioi x)) (f x)
  obtain ⟨k, hk⟩ := stationary_fiber isStationary_E g
  have hle : #Ω ≤ #↥(E ∩ g ⁻¹' {k}) := by
    refine le_trans ?_ (cof_le hk.isCofinal)
    rw [mk_countable_ordinals, cof_omega2]
    exact (lt_succ _).le
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
  let b (i : Ω) : Omega2 := (e i).val
  let C (i) := (E ∩ Ioi (b i)) ∩ f (b i) ⁻¹' {k}
  have hu {y} {i j : Ω} (hi : y ∈ C i) (hj : y ∈ C j) : i = j := by
    have he : f (b i) y = f (b j) y :=
      (show f (b i) y = k from hi.2).trans (show f (b j) y = k from hj.2).symm
    have hi' : b i < y := hi.1.2
    have hj' : b j < y := hj.1.2
    simp only [f, dite_eq_left hi', dite_eq_left hj'] at he
    have hb := congrArg Subtype.val ((code y).injective he)
    exact e.injective (Subtype.ext hb)
  let label (y) := if h : ∃ i, y ∈ C i then h.choose else (⊥ : Ω)
  refine ⟨label, fun i ↦ ?_⟩
  have hi : IsStationary (C i) := by
    have hk' : g (b i) = k := (e i).property.2
    simpa only [hk', C] using hg (b i)
  apply hi.mono
  intro y hy
  have h : ∃ i, y ∈ C i := ⟨i, hy⟩
  refine ⟨hy.1.1, ?_⟩
  change label y = i
  rw [show label y = h.choose from dite_eq_left h]
  exact hu h.choose_spec hy

/-- The closure points of any ordinal function form a club. -/
public theorem isClub_closed_under (f : Omega2 → Omega2) :
    IsClub {δ | ∀ ξ < δ, f ξ < δ} :=
  IsClub.diag (f := fun ξ ↦ Ioi (f ξ)) aleph0_lt_cof_omega2.ne' (fun _ ↦ isClub_Ioi _)

/-- A family indexed by countable ordinals has a strict upper bound below ω₂. -/
public theorem exists_omega2_bound (f : Ω → Omega2) :
    ∃ b, ∀ i, f i < b := by
  by_contra! h
  have hc : IsCofinal (range f) := by
    intro x
    obtain ⟨i, hi⟩ := h x
    exact ⟨f i, mem_range_self _, hi⟩
  have hle := (cof_le hc).trans mk_range_le
  rw [cof_omega2, mk_countable_ordinals] at hle
  exact (lt_succ _).not_ge hle

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
