/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Lifting ω-cover games through closed maps with finite fibres

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

open CoverGames

/-- Membership requires an entire fibre to lie in the set. -/
def full {X Y : Type*} (f : X → Y) (U : Set X) : Set Y :=
  {y | ∀ x, f x = y → x ∈ U}

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

theorem closed_iff : IsClosedMap f ↔ ∀ U : Set X, IsOpen U → IsOpen (full f U) := by
  have eq (U : Set X) : full f Uᶜ = (f '' U)ᶜ := by
    ext y
    exact ⟨fun h ⟨x, hx, he⟩ ↦ h x he hx, fun h x he hx ↦ h ⟨x, hx, he⟩⟩
  constructor
  · intro h U hu
    simpa only [← eq, compl_compl] using (h _ hu.isClosed_compl).isOpen_compl
  intro h U hu
  exact isOpen_compl_iff.mp ((eq U) ▸ h _ hu.isOpen_compl)

theorem legal (hf : IsClosedMap f) (hfin : ∀ y, (f ⁻¹' {y}).Finite)
    {C : Set (Set X)} (hc : Legal .omega C) : Legal .omega (full f '' C) := by
  refine ⟨hc.1.image _, ?_, ?_, ?_⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact closed_iff.mp hf U (hc.2.1 U hu)
  · rintro h ⟨U, hu, he⟩
    have h' : U = univ := eq_univ_of_forall fun x ↦
      (show f x ∈ full f U from he.symm ▸ mem_univ _) x rfl
    exact hc.2.2.1 h (h' ▸ hu)
  intro E he
  have h : (f ⁻¹' E).Finite :=
    ((show E.Finite from he).biUnion fun y _ ↦ hfin y).subset fun x hx ↦
      mem_iUnion₂.mpr ⟨f x, hx, rfl⟩
  obtain ⟨U, hu, hs⟩ := hc.2.2.2 _ h
  exact ⟨_, mem_image_of_mem _ hu, fun y hy x hx ↦ hs (show f x ∈ E from hx.symm ▸ hy)⟩

open Classical in
private def original (f : X → Y) (C : Set (Set X)) (V : Set Y) : Set X :=
  if h : ∃ U ∈ C, full f U = V then h.choose else ∅

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem original_spec {C : Set (Set X)} {V : Set Y} (h : V ∈ full f '' C) :
    original f C V ∈ C ∧ full f (original f C V) = V := by
  have h' : ∃ U ∈ C, full f U = V := h
  rw [original, dite_eq_left h']
  exact h'.choose_spec

/-- Finite-to-one closed maps pull back ω-cover selection and winning
strategies for either response size, preserving all memory bounds. -/
theorem transfer {r : Size} {m : Memory} (hf : IsClosedMap f)
    (hfin : ∀ y, (f ⁻¹' {y}).Finite) (h : Wins .omega r m Y) : Wins .omega r m X := by
  obtain ⟨F, hm, hw⟩ := h.out
  let V (C : ℕ → Set (Set X)) (n : ℕ) := full f '' C n
  refine ⟨fun C n ↦ original f (C n) '' F (V C) n, fun C D n he ↦ ?_, fun C hc ↦ ?_⟩
  · have hn := he n (by cases m <;> simp [Memory.sees])
    have hF := hm (V C) (V D) n (fun i hi ↦ congrArg (image (full f)) (he i hi))
    simp only [hn, hF]
  dsimp only
  obtain ⟨hs, hc'⟩ := hw (V C) fun i ↦ legal hf hfin (hc i)
  constructor
  · intro n
    refine ⟨image_subset_iff.mpr fun _ h ↦ (original_spec ((hs n).1 h)).1, ?_⟩
    have hr := (hs n).2
    cases r with
    | one =>
      obtain ⟨U, hu⟩ := hr
      exact ⟨_, by rw [hu, image_singleton]⟩
    | fin => exact (show (F (V C) n).Finite from hr).image _
  intro E he
  obtain ⟨W, hw, hs'⟩ := hc' (f '' E) ((show E.Finite from he).image f)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  refine ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, fun x hx ↦ ?_⟩
  have hh : f x ∈ full f (original f (C n) W) := by
    rw [(original_spec ((hs n).1 hn)).2]
    exact hs' (mem_image_of_mem _ hx)
  exact hh x rfl

end TopologyByExample.SplitLuzin
