/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Sizes

/-!
# A descending tower of sets modulo small exceptions

A sequence of functions of length κ⁺, strictly increasing modulo small
sets, gives the almost disjoint sets and separating tails used at every node
of Baker and Kunen's tree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

/-- The initial ordinal of size κ⁺. -/
abbrev Label (κ : Cardinal.{0}) := Index (succ κ)

/-- The domain for the graphs of the tower functions. -/
abbrev Square (κ : Cardinal.{0}) := Index κ × Index κ

variable {κ : Cardinal.{0}} {I : Type}

theorem diagonal_bound (hr : κ.IsRegular) (hi : #I ≤ κ) (f : I → Index κ → Index κ) :
    ∃ g : Index κ → Index κ, ∀ i, Below κ {x | g x ≤ f i x} := by
  obtain ⟨e⟩ := index_embedding hi
  let L (x : Index κ) := e ⁻¹' Iic x
  have hl (x) : #(L x) < κ := Below.preimage (mk_closed_initial hr.aleph0_le x) e.injective
  choose g hg using fun x ↦ strict_bound hr (fun i : L x ↦ f i x) (hl x)
  refine ⟨g, fun i ↦ Below.mono (mk_initial (e i)) ?_⟩
  exact fun x hx ↦ show x < e i from not_le.mp fun he ↦ (hg x ⟨i, he⟩).not_ge hx

/-- An increasing sequence of length κ⁺ in κ^κ modulo the ideal of small sets. -/
theorem long_sequence (hr : κ.IsRegular) :
    ∃ f : Label κ → Index κ → Index κ,
      ∀ a b, a < b → Below κ {x | f b x ≤ f a x} := by
  let step (b : Label κ) (g : ∀ a, a < b → Index κ → Index κ) :=
    (diagonal_bound hr (mk_before b) fun a : Iio b ↦ g a.val a.property).choose
  let f : Label κ → Index κ → Index κ := wellFounded_lt.fix step
  have he (b : Label κ) : f b = step b (fun a _ ↦ f a) := WellFounded.fix_eq _ _ _
  refine ⟨f, fun a b h ↦ ?_⟩
  rw [he b]
  exact (diagonal_bound hr (mk_before b) fun i : Iio b ↦ f i).choose_spec ⟨a, h⟩

/-- Each label specifies an embedded copy of the square. At a cut `b`, all
copies with later labels lie almost entirely in the tail, the rest almost
entirely outside it. -/
structure Tower (κ : Cardinal.{0}) where
  /-- The maps onto the copies. -/
  node : Label κ → Square κ ↪ Square κ
  /-- The set after the given label. -/
  tail : Label κ → Set (Square κ)
  /-- Earlier copies miss this tail modulo small exceptions. -/
  earlier : ∀ a b, a ≤ b → Below κ (range (node a) ∩ tail b)
  /-- Later copies lie in it modulo small exceptions. -/
  later : ∀ a b, b < a → Below κ (range (node a) \ tail b)

theorem mk_square (hκ : ℵ₀ ≤ κ) : #(Square κ) = κ :=
  mk_pairs hκ (mk_index _) (mk_index _)

theorem exists_tower (hr : κ.IsRegular) : Nonempty (Tower κ) := by
  obtain ⟨f, hf⟩ := long_sequence hr
  obtain ⟨e⟩ := index_embedding (mk_square hr.aleph0_le).le
  let g (a : Label κ) (x : Index κ) : Square κ := (x, f a x)
  have hg (a) : Injective (g a) := fun _ _ h ↦ congrArg Prod.fst h
  let node (a : Label κ) : Square κ ↪ Square κ := e.trans ⟨g a, hg a⟩
  let tail (a : Label κ) := {p : Square κ | f a p.1 < p.2}
  refine ⟨node, tail, fun a b h ↦ ?_, fun a b h ↦ ?_⟩
  · rcases h.lt_or_eq with h | rfl
    · apply ((hf a b h).image (g a)).mono
      rintro _ ⟨⟨x, rfl⟩, hx⟩
      exact ⟨e x, (show f b (e x) < f a (e x) from hx).le, rfl⟩
    · apply (below_empty hr.aleph0_le).mono
      rintro _ ⟨⟨x, rfl⟩, hx⟩
      exact (lt_irrefl (f a (e x)) hx).elim
  · apply ((hf b a h).image (g a)).mono
    rintro _ ⟨⟨x, rfl⟩, hx⟩
    exact ⟨e x, show f a (e x) ≤ f b (e x) from not_lt.mp hx, rfl⟩

end TopologyByExample.WeakPPoints
