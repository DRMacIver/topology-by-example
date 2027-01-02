/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.LiftSequence

/-!
# Lifting strong and strict Fréchet selection

Thin the rows by a decreasing sequence of neighbourhoods that
controls convergence relative to one fibre. The projected problem
can then be solved in the image and its solution lifted termwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {y : Y}

variable [T2Space X]

private theorem controlled_rows (hp : IsProperMap f)
    (hb : ∀ z, FirstCountableTopology (f ⁻¹' {z}))
    {A : ℕ → Set X} {x : X} (hx : ∀ n, x ∈ closure (A n)) :
    ∃ B : ℕ → Set Y, (Antitone A → Antitone B) ∧ (∀ n, f x ∈ closure (B n)) ∧
      ∀ b : ℕ → Y, (∀ n, b n ∈ B n) → Tendsto b atTop (𝓝 (f x)) →
        ∃ a : ℕ → X, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 x) := by
  obtain ⟨V, hv, hm, hd, he⟩ := Alpha.Fibres.control hp.isClosedMap
    (hp.isCompact_preimage isCompact_singleton) (hb (f x)) rfl
  refine ⟨fun n ↦ f '' (A n ∩ V n),
    fun h _ _ hi ↦ image_mono (inter_subset_inter (h hi) (hd hi)), ?_, ?_⟩
  · intro n
    have h : x ∈ closure (A n ∩ V n) := by
      refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
      obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.mp (hx n) _
        (inter_mem hu ((hv n).mem_nhds (hm n)))
      exact ⟨z, hz.1, hz', hz.2⟩
    exact image_closure_subset_closure_image hp.continuous (mem_image_of_mem f h)
  intro b h ht
  choose a ha hf using h
  exact ⟨a, fun n ↦ (ha n).1, he a (by rwa [show f ∘ a = b from funext hf])
    (fun n ↦ (ha n).2)⟩

/-- Strong Fréchet selection lifts through a proper map with
first-countable fibres from a Hausdorff space. -/
theorem StronglyFrechetUrysohn.lift_proper (h : StronglyFrechetUrysohn Y) (hp : IsProperMap f)
    (hb : ∀ z, FirstCountableTopology (f ⁻¹' {z})) : StronglyFrechetUrysohn X := by
  intro A x hd hx
  obtain ⟨B, hd', hy, he⟩ := controlled_rows hp hb hx
  obtain ⟨b, hm, ht⟩ := h B (f x) (hd' hd) hy
  exact he b hm ht

/-- Strong Fréchet selection is invariant under proper surjections
with first-countable fibres from Hausdorff spaces. -/
theorem stronglyFrechetUrysohn_proper_iff (hp : IsProperMap f) (hs : Surjective f)
    (hb : ∀ z, FirstCountableTopology (f ⁻¹' {z})) :
    StronglyFrechetUrysohn X ↔ StronglyFrechetUrysohn Y :=
  ⟨fun h ↦ h.proper_image hp hs, fun h ↦ h.lift_proper hp hb⟩

/-- Strict Fréchet selection also lifts, even though it need not
descend through such maps. -/
theorem StrictlyFrechetUrysohn.lift_proper (h : StrictlyFrechetUrysohn Y) (hp : IsProperMap f)
    (hb : ∀ z, FirstCountableTopology (f ⁻¹' {z})) : StrictlyFrechetUrysohn X := by
  intro A x hx
  obtain ⟨B, -, hy, he⟩ := controlled_rows hp hb hx
  obtain ⟨b, hm, ht⟩ := h B (f x) hy
  exact he b hm ht

end TopologyByExample
