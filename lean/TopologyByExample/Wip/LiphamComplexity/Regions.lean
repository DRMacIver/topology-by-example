/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Quasi
public import TopologyByExample.Wip.LiphamComplexity.Codes

/-!
# Cuts with a varying sequence of omitted points

The eligible points of a region can be uncountable. We require only finitely many of these
points per quasicomponent of the remaining space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

variable {X : Type*} [TopologicalSpace X]

/-- A pair of anchors with a set of possible locations for the omissions. -/
structure Region (X : Type*) [TopologicalSpace X] where
  /-- The fixed part of the first side. -/
  left : Set X
  /-- The fixed part of the other side. -/
  right : Set X
  /-- Possible sites of an omission. -/
  sites : Set X
  /-- The first anchor is open. -/
  left_open : IsOpen left
  /-- The second anchor is open. -/
  right_open : IsOpen right
  /-- The first anchor is nonempty. -/
  left_ne : left.Nonempty
  /-- The second anchor is nonempty. -/
  right_ne : right.Nonempty
  /-- All the sites are outside both anchors. -/
  remaining : sites ⊆ (left ∪ right)ᶜ
  /-- Each quasicomponent of the remaining space contains finitely many sites. -/
  separate : Variable.FiniteClasses (Set.inclusion remaining)

namespace Region

/-- Two anchored open sides must cover the complement of the indicated set. -/
def Allows (r : Region X) (S U V : Set X) : Prop :=
  r.left ⊆ U ∧ r.right ⊆ V ∧ Disjoint U V ∧ (U ∪ V)ᶜ ⊆ S

/-- All colourings with a monochromatic countable cut using this region. -/
def colours (r : Region X) (b : Bool) : Set (X → Bool) :=
  {c | ∃ S U V : Set X, S.Countable ∧ S ⊆ r.sites ∧ (∀ x ∈ S, c x = b) ∧
    IsOpen U ∧ IsOpen V ∧ r.Allows S U V}

/-- The diagonal cut contradicts connectedness after finite deletions. -/
theorem masks_meagre (r : Region X) (b : Bool)
    (hx : ∀ F : Set X, F.Finite → F ⊆ r.sites → IsPreconnected Fᶜ)
    {d : ℕ → (ℕ → ℕ) → r.sites} (hd : ∀ n, Continuous (d n))
    {U V : Set ((ℕ → ℕ) × X)} (hu : IsOpen U) (hv : IsOpen V)
    (ha : ∀ z, r.Allows (range fun n ↦ (d n z).val)
      {x | (z, x) ∈ U} {x | (z, x) ∈ V}) :
    IsMeagre (Variable.masks d b univ) := by
  by_contra hn
  obtain ⟨f, hf, B, hb, hh⟩ := Variable.continuous_choice_finite r.separate
    (fun n ↦ (continuous_inclusion r.remaining).comp (hd n)) hn
  let W := (r.left ∪ r.right)ᶜ
  let L := r.left ∪ {x | ∃ h : x ∈ W, (f ⟨x, h⟩, x) ∈ U}
  let R := r.right ∪ {x | ∃ h : x ∈ W, (f ⟨x, h⟩, x) ∈ V}
  have hl : IsOpen L := Anchors.paste_open r.left_open hu
    (fun z _ h h' ↦ disjoint_left.mp (ha z).2.2.1 h' ((ha z).2.1 h)) f hf
  have hr : IsOpen R := by
    have h := Anchors.paste_open (A := r.right) (B := r.left) r.right_open hv
      (fun z _ h h' ↦ disjoint_left.mp (ha z).2.2.1 ((ha z).1 h) h')
    rw [union_comm r.right r.left] at h
    exact h f hf
  let F := Subtype.val '' B
  have hs : F ⊆ r.sites := by rintro _ ⟨i, -, rfl⟩; exact i.property
  have hc : Fᶜ ⊆ L ∪ R := by
    intro x h
    by_cases he : x ∈ r.left ∪ r.right
    · exact he.imp (fun h ↦ Or.inl h) (fun h ↦ Or.inl h)
    let y : W := ⟨x, he⟩
    by_contra h'
    have hm : x ∉ {x | (f y, x) ∈ U} ∪ {x | (f y, x) ∈ V} := fun h'' ↦
      h' (h''.imp (fun u ↦ Or.inr ⟨he, u⟩) (fun v ↦ Or.inr ⟨he, v⟩))
    obtain ⟨n, hn⟩ := (ha (f y)).2.2.2 hm
    let i := d n (f y)
    have hi : Set.inclusion r.remaining i = y := Subtype.ext hn
    exact h ⟨i, hh i n (by rw [hi]), hn⟩
  obtain ⟨l, hll⟩ := r.left_ne
  obtain ⟨s, hss⟩ := r.right_ne
  obtain ⟨x, -, hL, hR⟩ := hx F (hb.image _) hs L R hl hr hc
    ⟨l, fun e ↦ r.remaining (hs e) (Or.inl hll), Or.inl hll⟩
    ⟨s, fun e ↦ r.remaining (hs e) (Or.inr hss), Or.inl hss⟩
  rcases hL with h | ⟨h, h'⟩ <;> rcases hR with k | ⟨k, k'⟩
  · have H := ha (fun _ ↦ 0)
    exact disjoint_left.mp H.2.2.1 (H.1 h) (H.2.1 k)
  · exact k (Or.inl h)
  · exact h (Or.inr k)
  · exact disjoint_left.mp (ha (f ⟨x, h⟩)).2.2.1 h' k'

variable {Z : Type*} [TopologicalSpace Z]

/-- A single analytic piece of codes only accounts for meagrely many colourings. -/
theorem analytic_masks_meagre (r : Region X) (b : Bool)
    (hx : ∀ F : Set X, F.Finite → F ⊆ r.sites → IsPreconnected Fᶜ)
    {d : ℕ → Z → r.sites} (hd : ∀ n, Continuous (d n))
    {U V : Set (Z × X)} (hu : IsOpen U) (hv : IsOpen V)
    {P : Set Z} (hp : AnalyticSet P)
    (ha : ∀ z ∈ P, r.Allows (range fun n ↦ (d n z).val)
      {x | (z, x) ∈ U} {x | (z, x) ∈ V}) :
    IsMeagre {c : X → Bool | ∃ z ∈ P, ∀ n, c (d n z).val = b} := by
  rcases P.eq_empty_or_nonempty with h | h
  · simp [h, IsMeagre.empty]
  obtain ⟨g, hg, rfl⟩ := parametrise hp h
  have hc : Continuous (fun y : (ℕ → ℕ) × X ↦ (g y.1, y.2)) :=
    (hg.comp continuous_fst).prodMk continuous_snd
  have hm := r.masks_meagre b hx (fun n ↦ (hd n).comp hg) (hu.preimage hc) (hv.preimage hc)
    (fun z ↦ ha (g z) (mem_range_self z))
  refine (hm.preimage_of_isOpenMap (continuous_pi fun i ↦ continuous_apply i.val)
    (Variable.restriction_open r.sites)).mono ?_
  rintro c ⟨_, ⟨z, rfl⟩, hz⟩
  exact ⟨z, mem_univ _, hz⟩

end Region
end TopologyByExample.LiphamComplexity
