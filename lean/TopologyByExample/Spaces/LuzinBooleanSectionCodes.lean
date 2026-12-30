/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanCylinders

/-!
# Coding open relations on finite powers

Each instruction describes an open relation with a distinguished last coordinate.
Its sections are open sets given by codes, with supports in a common countable set.
Every dense open set contains a dense relation of this form.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open Cardinal

/-- A finite power of the ambient cube. -/
abbrev Power (n : ℕ) := Fin n → Cube

/-- Each entry describes a product of a basic box and one more cylinder. -/
abbrev Directive := ℕ → Code × Pattern

/-- A finite product uses only the first few patterns of a code. -/
def box (n : ℕ) (p : Code) : Set (Power n) :=
  {z | ∀ j : Fin n, z j ∈ cylinder (p j)}

/-- The open relation described by a directive. -/
def relation (d : Directive) (n : ℕ) : Set (Power n × Cube) :=
  ⋃ k, box n (d k).1 ×ˢ cylinder (d k).2

private theorem isOpen_box (n : ℕ) (p : Code) : IsOpen (box n p) := by
  have he : box n p = ⋂ j : Fin n, (fun z : Power n ↦ z j) ⁻¹' cylinder (p j) := by
    ext x
    simp only [box, mem_ofPred_eq, mem_iInter, mem_preimage]
  rw [he]
  exact isOpen_iInter_of_finite fun j ↦ (isOpen_cylinder _).preimage (continuous_apply j)

/-- All coded relations are open. -/
theorem isOpen_relation (d : Directive) (n : ℕ) : IsOpen (relation d n) :=
  isOpen_iUnion fun _ ↦ (isOpen_box _ _).prod (isOpen_cylinder _)

private theorem exists_box {n : ℕ} {U : Set (Power n)} (hu : IsOpen U)
    {z : Power n} (hz : z ∈ U) : ∃ p, z ∈ box n p ∧ box n p ⊆ U := by
  obtain ⟨I, u, ho, hs⟩ := isOpen_pi_iff.mp hu _ hz
  have aux (j : Fin n) : ∃ p, z j ∈ cylinder p ∧ (j ∈ I → cylinder p ⊆ u j) := by
    by_cases h : j ∈ I
    · obtain ⟨p, hp, hsub⟩ := exists_cylinder (ho j h).1 (ho j h).2
      exact ⟨p, hp, fun _ ↦ hsub⟩
    exact ⟨∅, fun _ ha ↦ (Finset.notMem_empty _ ha).elim, fun hj ↦ (h hj).elim⟩
  choose p hp hsub using aux
  let q : Code := fun m ↦ if h : m < n then p ⟨m, h⟩ else ∅
  have he (j : Fin n) : q j = p j := dite_eq_left j.isLt
  refine ⟨q, fun j ↦ ?_, fun y hy ↦ hs fun j hj ↦ ?_⟩
  · rw [he]
    exact hp j
  · apply hsub j hj
    rw [← he]
    exact hy j

/-- We need only countably many basic boxes to obtain a dense open subrelation. -/
theorem dense_relation {n : ℕ} {U : Set (Power n × Cube)} (hu : IsOpen U) (hd : Dense U) :
    ∃ d, Dense (relation d n) ∧ relation d n ⊆ U := by
  have := separable_cube
  refine dense_subunion hu hd
    (fun p : Code × Pattern ↦ box n p.1 ×ˢ cylinder p.2) ?_
  rintro ⟨y, z⟩ h
  obtain ⟨V, W, hv, hw, hy, hz, hs⟩ := isOpen_prod_iff.mp hu _ _ h
  obtain ⟨p, hp, hps⟩ := exists_box hv hy
  obtain ⟨q, hq, hqs⟩ := exists_cylinder hw hz
  exact ⟨(p, q), ⟨hp, hq⟩, fun _ h ↦ hs ⟨hps h.1, hqs h.2⟩⟩

/-- Conflicting bits give the empty cylinder. -/
noncomputable def blocked : Pattern := {(⊥, 0), (⊥, 1)}

private theorem not_mem_blocked (x : Cube) : x ∉ cylinder blocked := by
  intro h
  have h₀ : x ⊥ = 0 := h (⊥, 0) (by simp [blocked])
  have h₁ : x ⊥ = 1 := h (⊥, 1) (by simp [blocked])
  exact (by decide : (0 : ZMod 2) ≠ 1) (h₀.symm.trans h₁)

/-- Instructions whose boxes miss the tuple contribute the empty cylinder. -/
noncomputable def sectionCode {n : ℕ} (d : Directive) (z : Power n) : Code := by
  classical
  exact fun k ↦ if z ∈ box n (d k).1 then (d k).2 else blocked

/-- The code describes exactly the desired vertical section. -/
theorem mem_sectionCode_iff {n : ℕ} {d : Directive} {z : Power n} {x : Cube} :
    x ∈ cylinders (sectionCode d z) ↔ (z, x) ∈ relation d n := by
  classical
  constructor
  · intro h
    obtain ⟨k, hk⟩ := mem_iUnion.mp h
    by_cases hz : z ∈ box n (d k).1
    · rw [sectionCode, ite_eq_left hz] at hk
      exact mem_iUnion.mpr ⟨k, hz, hk⟩
    rw [sectionCode, ite_eq_right hz] at hk
    exact (not_mem_blocked x hk).elim
  intro h
  obtain ⟨k, hz, hx⟩ := mem_iUnion.mp h
  exact mem_iUnion.mpr ⟨k, by rw [sectionCode, ite_eq_left hz]; exact hx⟩

/-- Common support of all sections, irrespective of arity. -/
noncomputable def lastSupport (d : Directive) : Set OmegaOne :=
  insert ⊥ (support fun k ↦ (d k).2)

/-- The common support is countable. -/
theorem countable_lastSupport (d : Directive) : (lastSupport d).Countable :=
  (countable_support _).insert _

/-- Only the last patterns and the impossible pattern occur in section codes. -/
theorem support_sectionCode {n : ℕ} (d : Directive) (z : Power n) :
    support (sectionCode d z) ⊆ lastSupport d := by
  classical
  intro i hi
  obtain ⟨k, hk⟩ := mem_iUnion.mp hi
  obtain ⟨a, ha, rfl⟩ := hk
  change a ∈ sectionCode d z k at ha
  rw [sectionCode] at ha
  split at ha
  · exact Or.inr (mem_support (q := fun k ↦ (d k).2) (n := k) ha)
  simp only [blocked, Finset.mem_insert, Finset.mem_singleton] at ha
  rcases ha with rfl | rfl <;> exact Or.inl rfl

/-- Under CH a list indexed by countable ordinals suffices for all directives. -/
theorem exists_directives (h : continuum.{0} = ℵ₁) :
    ∃ p : OmegaOne → Directive, Function.Surjective p := by
  have he : #Directive = #OmegaOne := by
    rw [mk_arrow, lift_uzero, lift_uzero, mk_nat, mk_prod, lift_uzero, lift_uzero,
      mk_code h, mk_pattern, mul_eq_self (aleph0_le_mk _), mk_index, ← h,
      continuum_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  exact ⟨e.symm, e.symm.surjective⟩

end TopologyByExample.LuzinBoolean
