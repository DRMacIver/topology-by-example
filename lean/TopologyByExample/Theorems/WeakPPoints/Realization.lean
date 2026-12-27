/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Allowed
public import Mathlib.Data.Finset.Preimage

/-!
# Realization of hereditary patterns with small exceptions

The forbidden-pattern bound is uniform across all fibers, even though
there may be κ of them. This is the bound needed to pass from individual
step families to a matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

variable {κ : Cardinal.{0}} {S L : Type}

theorem Patterns.few (Q : Patterns κ S) (T : Tower κ) (hκ : ℵ₀ ≤ κ)
    {A : Label κ → Set (Ground κ S)} (h : ∀ b, Q.Step T A b (A b)) (p : Finset (Label κ)) :
    Below κ {x : Ground κ S | (∀ a ∈ p, x ∈ A a) ∧ ¬Q.ok x.1 p} := by
  induction p using Finset.induction_on_max with
  | empty =>
    exact (below_empty hκ).mono fun _ hx ↦ (hx.2 (Q.empty _)).elim
  | insert b p hb _ =>
    have hv : p.toList ∈ Past b := fun a ha ↦ hb a (Finset.mem_toList.mp ha)
    apply ((h b).exclude _ hv).mono
    rintro x ⟨hx, hn⟩
    refine ⟨hx _ (Finset.mem_insert_self _ _), fun a ha ↦ hx _
      (Finset.mem_insert_of_mem (Finset.mem_toList.mp ha)), ?_⟩
    rwa [Finset.toList_toFinset]

/-- The sets realize each allowed pattern in the corresponding fiber. An
intersection has few points whose tag does not allow its pattern. -/
structure Realizes (κ : Cardinal.{0}) (Q : S → Finset L → Prop)
    (A : L → Set (Ground κ S)) : Prop where
  /-- A full set of witnesses in each required fiber. -/
  many : ∀ s p, Q s p → κ ≤ #{x : Ground κ S | x.1 = s ∧ ∀ b ∈ p, x ∈ A b}
  /-- A small set of exceptions in the entire ground. -/
  few : ∀ p, Below κ {x : Ground κ S | (∀ a ∈ p, x ∈ A a) ∧ ¬Q x.1 p}

/-- Realize any κ hereditary families on at most κ⁺ labels, assuming κ regular. -/
theorem realize (hr : κ.IsRegular) (hs : #S ≤ κ) (hl : #L ≤ succ κ)
    (Q : S → Finset L → Prop) (he : ∀ s, Q s ∅)
    (hm : ∀ s p q, p ⊆ q → Q s q → Q s p) :
    ∃ A, Realizes κ Q A := by
  obtain ⟨e⟩ := index_embedding hl
  let pre (p : Finset (Label κ)) := p.preimage e e.injective.injOn
  have hp (p : Finset L) : pre (p.map e) = p := Finset.preimage_map _ _
  let P : Patterns κ S := ⟨fun s p ↦ Q s (pre p), by
    intro s
    simpa only [pre, Finset.preimage_empty] using he s,
    fun s _ _ h ↦ hm s _ _ (Finset.monotone_preimage e.injective h)⟩
  obtain ⟨T⟩ := exists_tower hr
  obtain ⟨A, ha⟩ := P.exists_steps T hr hs
  refine ⟨A ∘ e, ⟨fun s p h ↦ ?_, fun p ↦ ?_⟩⟩
  · have hv : P.ok s (p.map e) := by
      change Q s (pre (p.map e))
      rwa [hp]
    apply (P.many T hr ha _ hv).trans
    exact mk_le_mk_of_subset fun _ hx ↦
      ⟨hx.1, fun a ha ↦ hx.2 _ (Finset.mem_map.mpr ⟨a, ha, rfl⟩)⟩
  · apply (P.few T hr.aleph0_le ha (p.map e)).mono
    rintro x ⟨hx, hn⟩
    refine ⟨?_, ?_⟩
    · intro b hb
      obtain ⟨a, ha, rfl⟩ := Finset.mem_map.mp hb
      exact hx _ ha
    · change ¬Q x.1 (pre (p.map e))
      rwa [hp]

end TopologyByExample.WeakPPoints
