/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactness.Compact
import Mathlib.Tactic

/-!
# Independent columns with large supports

Use κ rows to prescribe values simultaneously on any μ members of a
family of 2^κ columns, where μ is infinite and κ = 2^μ. A sample of μ
positions separates μ different subsets of κ. A lookup table for the
resulting patterns records the desired values. Each table can be
repeated on κ rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.RemoteGood

open Cardinal hiding univ

variable {A B H J : Type} [Infinite A] [Nonempty B]

/-- A sample and a table of values at the sampled patterns. -/
abbrev Table (A J B : Type) := (A → J) × (A → Set A) × (A → B)

/-- Evaluate a column using the row's sample and lookup table. -/
def evaluate (e : H → Set J) (r : Table A J B) (h : H) : B :=
  Function.extend r.2.1 r.2.2 (fun _ ↦ Classical.arbitrary B) (r.1 ⁻¹' e h)

theorem find_table [Nonempty J] (e : H ↪ Set J) (s : Set H) (hs : #s ≤ #A) (f : H → B) :
    ∃ r : Table A J B, ∀ h ∈ s, evaluate e r h = f h := by
  classical
  have hi : #(s × s) ≤ #A := by
    rw [mk_prod, lift_id]
    exact (mul_le_mul' hs hs).trans_eq (mul_eq_self (aleph0_le_mk A))
  obtain ⟨i⟩ := (le_def _ _).mp hi
  have hp (z : s × s) : ∃ j : J, (j ∈ e z.1.val ↔ j ∈ e z.2.val) → z.1 = z.2 := by
    by_contra! h
    have he : e z.1.val = e z.2.val := Set.ext fun j ↦ (h j).1
    exact (h (Classical.arbitrary J)).2 (Subtype.ext (e.injective he))
  choose p hp using hp
  let q := Function.extend i p (fun _ ↦ Classical.arbitrary J)
  let t (z : s) := q ⁻¹' e z.val
  have ht : Function.Injective t := by
    intro z w he
    apply hp (z, w)
    have h := Set.ext_iff.mp he (i (z, w))
    simpa only [t, mem_preimage, q, i.injective.extend_apply] using h
  obtain ⟨k⟩ := (le_def _ _).mp hs
  let a := Function.extend k t (fun _ ↦ ∅)
  let g := Function.extend t (fun z ↦ f z.val) (fun _ ↦ Classical.arbitrary B)
  refine ⟨(q, a, g ∘ a), fun h hh ↦ ?_⟩
  let z : s := ⟨h, hh⟩
  have hga : (g ∘ a).FactorsThrough a := fun _ _ he ↦ congrArg g he
  change Function.extend a (g ∘ a) _ (t z) = f z.val
  have ha : a (k z) = t z := k.injective.extend_apply _ _ _
  rw [← ha, hga.extend_apply, Function.comp_apply, ha]
  exact ht.extend_apply _ _ _

omit [Nonempty B] in
theorem table_size (hb : #B ≤ #A) : #(Table A (Set A) B × Set A) ≤ #(Set A) := by
  have h₁ := aleph0_le_mk A
  have h₂ := cantor #A
  have h₃ := h₁.trans h₂.le
  have h₄ : ((2 : Cardinal) ^ #A) ^ #A = (2 : Cardinal) ^ #A := by rw [← power_mul, mul_eq_self h₁]
  simp only [Table, mk_prod, lift_id, mk_arrow, mk_set]
  have h₅ := power_le_power_right (c := #A) (hb.trans h₂.le)
  grw [h₅]
  simp only [h₄, mul_eq_self h₃, le_refl]

/-- Realize every small prescription off any small exceptional set. -/
theorem columns (hb : #B ≤ #A) (hh : #H ≤ #(Set (Set A))) :
    ∃ v : Set A → H → B, ∀ s : Set H, #s ≤ #A → ∀ f : H → B, ∀ E : Set (Set A),
      #E ≤ #A → ∃ j ∉ E, ∀ h ∈ s, v j h = f h := by
  classical
  obtain ⟨e⟩ := (le_def _ _).mp hh
  obtain ⟨i⟩ := (le_def _ _).mp (table_size hb)
  let g (r : Table A (Set A) B × Set A) := evaluate e r.1
  refine ⟨Function.extend i g (fun _ _ ↦ Classical.arbitrary B), ?_⟩
  intro s hs f E he
  obtain ⟨r, hr⟩ := find_table e s hs f
  obtain ⟨x, hx⟩ : ∃ x : Set A, i (r, x) ∉ E := by
    by_contra! h
    have hin : Function.Injective (fun x ↦ (⟨i (r, x), h x⟩ : E)) := by
      intro x y he'
      exact (Prod.mk.inj (i.injective (congrArg Subtype.val he'))).2
    have hle := (mk_le_of_injective hin).trans he
    rw [mk_set] at hle
    exact (cantor #A).not_ge hle
  refine ⟨_, hx, ?_⟩
  rw [i.injective.extend_apply]
  exact hr

end TopologyByExample.OpenProblems.Resolved.RemoteGood
