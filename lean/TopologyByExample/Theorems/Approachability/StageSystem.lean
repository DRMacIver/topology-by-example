/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.FirstStage

/-!
# The first missing relation gives a system for descent

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

namespace FirstStage

variable (h : FirstStage f m a g)

/-- A missing relation gives a missing trace on the base of the system. -/
theorem gap (hf : Complete f) (hc : ∀ k : Tag, (Iic k).Countable) :
    Gap h.root (prior f g) := by
  obtain ⟨n, q, p, hp, hn⟩ := h.missing
  refine ⟨q, fun ht ↦ hn ?_⟩
  let A := {v : List (Record L) // v.length = n ∧ Inside (Iic (mark m)) v}
  obtain ⟨w, _, he⟩ := coordinates (f := fun i : A ↦ i.val) (fun i ↦ i.property.1)
  have hw : Ranges (Iic (mark m)) w := fun i ↦ by rw [he]; exact i.property.2
  have ha := ht w _ p hw hp (List.Subset.refl _)
  obtain ⟨r, hr, hs⟩ := h.issued hf hc hw ha
  exact ⟨r, hr, fun v hv hi ↦ by
    simpa only [values_append, values_constants, he] using hs ⟨v, hv, hi⟩⟩

theorem system (hf : Complete f) (hc : ∀ k : Tag, (Iic k).Countable) :
    System h.root (prior f g) := by
  refine ⟨IsLowerSet.Iio _, Subset.rfl, h.root.mem, fun _ ↦ (base_lt_mark _ _).le,
    ?_, h.gap hf hc⟩
  intro j b _ A v _
  exact coded_rel (R := h.root) j (List.Subset.refl v)

/-- Bounded graph codes can be replaced by a single earlier answer,
uniformly on the keys and input tuples. -/
theorem graph (hf : Complete f) (hc : ∀ k : Tag, (Iic k).Countable)
    {n : ℕ} {P : Record L → List (Record L) → Prop}
    (hp : GraphCode h.root (keys m) n P) :
    ∃ t < mark a, ∀ x ∈ keys m, ∀ v : List (Record L), v.length = n →
      Inside (Iic (mark m)) v → ((f t).answer (x :: v) ↔ P x v) := by
  let A := ↥(keys m) × {v : List (Record L) // v.length = n ∧ Inside (Iic (mark m)) v}
  let x (i : A) := i.1.val
  obtain ⟨w, hw, he⟩ := coordinates (f := fun i : A ↦ i.2.val) (fun i ↦ i.2.property.1)
  have hi : Ranges (Iic (mark m)) w := fun i ↦ by rw [he]; exact i.2.property.2
  have hu : Ranges (Iic (mark m)) (x :: w) :=
    fun i ↦ inside_cons.mpr ⟨keys_below i.1.property, hi i⟩
  obtain ⟨t, ht, hh⟩ := h.issued hf hc hu (hp x w (fun _ ↦ Subtype.property _) hw hi)
  exact ⟨t, ht, fun y hy v hv hi ↦ by
    simpa only [values_cons, he, x] using hh ⟨⟨y, hy⟩, v, hv, hi⟩⟩

end FirstStage

end TopologyByExample.Approachability
