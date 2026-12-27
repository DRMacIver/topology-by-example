/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Blocks
public import TopologyByExample.Theorems.WeakPPoints.Separation

/-!
# Separating allowed and forbidden patterns

The recursion combines the two separation steps in Lemmas 4.8 and 4.9
of Baker and Kunen. In addition to avoiding earlier tails, we avoid any
extension of an earlier intersection by a forbidden label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

/-- Hereditary collections of finite subsets of the labels, one at each tag. -/
structure Patterns (κ : Cardinal.{0}) (S : Type) where
  /-- Patterns allowed at the tag. -/
  ok : S → Finset (Label κ) → Prop
  /-- Every tag allows the empty pattern. -/
  empty : ∀ s, ok s ∅
  /-- A subpattern of an allowed pattern remains allowed. -/
  mono : ∀ s p q, p ⊆ q → ok s q → ok s p

namespace Patterns

variable {κ : Cardinal.{0}} {S : Type}
  (Q : Patterns κ S) (T : Tower κ) {b : Label κ}
  {A : Label κ → Set (Ground κ S)}

/-- Those points that would witness a forbidden pattern if included at label `b`. -/
def forbidden (A : Label κ → Set (Ground κ S)) (b : Label κ) (v : List (Label κ)) :=
  {x : Ground κ S | (∀ a ∈ v, x ∈ A a) ∧ ¬Q.ok x.1 (insert b v.toFinset)}

/-- The three conditions on the next set of the recursion. -/
structure Step (A : Label κ → Set (Ground κ S)) (b : Label κ) (U : Set (Ground κ S)) : Prop where
  /-- Retain the blocks that witness the allowed patterns. -/
  include_block : ∀ s u, u ∈ Past b → Q.ok s (insert b u.toFinset) →
    Below κ (T.block s (u ++ [b]) \ U)
  /-- Remove the forbidden tails. -/
  avoid : T.Avoids b U
  /-- Exclude all but a small number of witnesses to each forbidden pattern. -/
  exclude : ∀ v ∈ Past b, Below κ (U ∩ Q.forbidden A b v)

theorem block_forbidden (hκ : ℵ₀ ≤ κ) (h : ∀ a < b, T.Avoids a (A a))
    (s : S) (u v : List (Label κ)) (hv : v ∈ Past b)
    (hu : Q.ok s (insert b u.toFinset)) :
    Below κ (T.block s (u ++ [b]) ∩ Q.forbidden A b v) := by
  by_cases hs : ∀ a ∈ v, a ∈ u
  · apply (below_empty hκ).mono
    rintro _ ⟨⟨x, _, rfl⟩, _, hn⟩
    apply False.elim (hn (Q.mono s _ _ ?_ hu))
    apply Finset.insert_subset_insert
    exact fun a ha ↦ List.mem_toFinset.mpr (hs a (List.mem_toFinset.mp ha))
  · push Not at hs
    obtain ⟨a, ha, he⟩ := hs
    apply (T.block_earlier hκ s (hv a ha) he (h a (hv a ha))).mono
    exact fun _ hx ↦ ⟨hx.1, hx.2.1 a ha⟩

theorem exists_step (hr : κ.IsRegular) (hs : #S ≤ κ) (h : ∀ a < b, T.Avoids a (A a)) :
    ∃ U, Q.Step T A b U := by
  classical
  let M (i : S × Past b) := if Q.ok i.1 (insert b i.2.val.toFinset)
    then T.block i.1 (i.2.val ++ [b]) else ∅
  let N : Past b ⊕ Past b → Set (Ground κ S) :=
    Sum.elim (fun v ↦ Prod.snd ⁻¹' T.after v.val b) (fun v ↦ Q.forbidden A b v.val)
  have hc (i) (j) : Below κ (M i ∩ N j) := by
    unfold M
    split
    next hu =>
      cases j with
      | inl v => exact T.block_tail hr.aleph0_le i.1 i.2.property v.property
      | inr v => exact Q.block_forbidden T hr.aleph0_le h _ _ _ v.property hu
    next => exact (below_empty hr.aleph0_le).mono inter_subset_left
  have hp := mk_past hr.aleph0_le b
  have hn : #(Past b ⊕ Past b) ≤ κ := by
    rw [mk_sum, lift_id]
    exact add_le_of_le hr.aleph0_le hp hp
  obtain ⟨U, hu, he⟩ := separate hr (mk_pairs_le hr.aleph0_le hs hp) hn M N hc
  refine ⟨U, ⟨?_, fun v hv ↦ he (.inl ⟨v, hv⟩), fun v hv ↦ he (.inr ⟨v, hv⟩)⟩⟩
  intro s u hv ht
  simpa only [M, ite_eq_left ht] using hu (s, ⟨u, hv⟩)

end Patterns

end TopologyByExample.WeakPPoints
