/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FortissimoFence.Basic

/-!
# Truncation of the arms and neighbourhoods stable under all late cuts

Adapted from the supplied Lean argument for O007 by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FortissimoFence

noncomputable section

variable {A : Type*}

local notation "I" => Fortissimo A
local notation "X" => Space A
local notation "pivot" => (Fortissimo.point : I)

/-- Take the minimum of the left ends and the minimum of the right ends. -/
def meet (a b : D) : D := ⟨(min (L a) (L b), min (R a) (R b)),
  min_le_min a.property.1 b.property.1,
  by
    change min (R a) (R b) ≤ min (L a) (L b) + 1
    have ha : R a ≤ L a + 1 := a.property.2
    have hb : R b ≤ L b + 1 := b.property.2
    omega⟩

theorem mz (a : D) : meet a z = z := Subtype.ext (Prod.ext (Nat.min_zero _) (Nat.min_zero _))

theorem mono {a b c d : D} (h : sub a b) (k : sub c d) : sub (meet a c) (meet b d) :=
  ⟨min_le_min h.1 k.1, min_le_min h.2 k.2⟩

/-- Cut a level off at `a`, sending the endpoint to `a`. -/
def truncate (a : D) (t : T) := t.elim a (meet a)

/-- Cut every arm off at the level `a`. -/
def cut (a : D) (x : X) : X := (x.1, some (truncate a x.2))

theorem ccut (a : D) : Continuous (cut (A := A) a) := by
  refine continuous_def.mpr fun U h ↦ op.mpr ?_
  have hu := op.mp h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro i j hx
    change (i, some (meet a z)) ∈ U at hx
    change (j, some (meet a z)) ∈ U
    rw [mz] at hx ⊢
    exact hu.1 i j hx
  · intro i d e hx k
    exact hu.2.1 i (meet a d) (meet a e) hx (mono ⟨le_rfl, le_rfl⟩ k)
  · intro d hx
    exact hu.2.2.1 (meet a d) hx
  · intro i hx
    refine ⟨R a + 1, fun d hd ↦ ?_⟩
    have h₁ : R d ≤ L d + 1 := d.property.2
    have h₂ : L a ≤ R a := a.property.1
    have eq : meet a d = a :=
      Subtype.ext (Prod.ext (min_eq_left (show L a ≤ L d by omega))
        (min_eq_left (show R a ≤ R d by omega)))
    change (i, some (meet a d)) ∈ U
    rw [eq]
    exact hx
  · intro hx
    exact mem_cocountable.mpr (eventually_cofinite.mp (hu.2.2.1 a hx)).countable

theorem stable {U : Set X} (ho : IsOpen U) (N : ℕ) :
    IsOpen {x | x ∈ U ∧ ∀ a : D, N ≤ R a → cut a x ∈ U} := by
  have hu := op.mp ho
  have hc (a : D) := op.mp (ho.preimage (ccut a))
  refine op.mpr ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro i j hx
    exact ⟨hu.1 i j hx.1, fun a h ↦ (hc a).1 i j (hx.2 a h)⟩
  · intro i d e hx k
    exact ⟨hu.2.1 i d e hx.1 k, fun a h ↦ (hc a).2.1 i d e (hx.2 a h) k⟩
  · intro d hx
    let E := {e : D | R e ≤ R d ∧ (pivot, some e) ∈ U}
    have fe : E.Finite := (low (R d)).subset fun e h ↦ h.1
    have hall : ∀ᶠ i in cofinite, ∀ e ∈ E, (i, some e) ∈ U :=
      (eventually_all_finite fe).mpr fun e he ↦ hu.2.2.1 e he.2
    filter_upwards [hall] with i hi
    exact ⟨hi d ⟨le_rfl, hx.1⟩, fun a h ↦ hi (meet a d) ⟨min_le_right _ _, hx.2 a h⟩⟩
  · intro i hx
    exact ⟨N, fun d hd ↦ ⟨hx.2 d hd, fun a h ↦ hx.2 (meet a d) (le_min h hd)⟩⟩
  · intro hx
    have hall : ∀ᶠ i in cocountable, ∀ a : D, N ≤ R a → cut a (i, none) ∈ U := by
      have hb (a : D) : {i : I | ¬(N ≤ R a → cut a (i, none) ∈ U)}.Countable := by
        by_cases h : N ≤ R a
        · have hco : {i : I | cut a (i, none) ∉ U}.Countable :=
            (eventually_cofinite.mp (hu.2.2.1 a (hx.2 a h))).countable
          exact hco.mono fun _ hi ↦ fun h₁ ↦ hi (fun _ ↦ h₁)
        · exact (countable_empty (α := I)).mono fun i hi ↦ (hi fun e ↦ (h e).elim).elim
      refine mem_cocountable.mpr ((countable_iUnion hb).mono ?_)
      intro i hi
      obtain ⟨a, ha⟩ := not_forall.mp hi
      exact mem_iUnion.mpr ⟨a, ha⟩
    exact (hu.2.2.2.2 hx.1).and hall

theorem fixed {U : Set X} {x} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ N, ∀ a : D, N ≤ R a → cut a x ∈ U := by
  rcases x with ⟨i, _|d⟩
  · exact (op.mp ho).2.2.2.1 _ hx
  · refine ⟨R d + 1, fun a h ↦ ?_⟩
    have h₁ : R a ≤ L a + 1 := a.property.2
    have h₂ : L d ≤ R d := d.property.1
    have eq : meet a d = d :=
      Subtype.ext (Prod.ext (min_eq_right (show L d ≤ L a by omega))
        (min_eq_right (show R d ≤ R a by omega)))
    change (i, some (meet a d)) ∈ U
    rw [eq]
    exact hx

end

end TopologyByExample.FortissimoFence
