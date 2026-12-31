/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Ultra

/-!
# Countable and well-founded ultrafilter supports

Closing a point under countable supports produces a countable
open neighbourhood. Well-founded descent on supports instead
gives scatteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

namespace Ultra

variable {X : Type} {u : X → Ultrafilter X}

/-- A countable member in each ultrafilter makes the space locally countable. -/
theorem locallyCountable (h : ∀ x, ∃ S : Set X, S.Countable ∧ S ∈ u x) :
    LocallyCountableSpace (Ultra u) := by
  choose S hc hm using h
  constructor
  intro z
  obtain ⟨x,rfl⟩ := (of u).surjective z
  let C : ℕ → Set X := Nat.rec {x} fun _ D ↦ ⋃ y ∈ D, S y
  have hC (n : ℕ) : (C n).Countable := by
    induction n with
    | zero => exact countable_singleton x
    | succ n ih => exact ih.biUnion fun y _ ↦ hc y
  let V := ⋃ n, C n
  have hv : IsOpen (of u '' V) := by
    intro y hy
    have hy' : y ∈ V := by
      obtain ⟨a,ha,he⟩ := hy
      exact (of u).injective he ▸ ha
    obtain ⟨n,hn⟩ := mem_iUnion.mp hy'
    refine mem_of_superset (hm y) fun w hw ↦ mem_image_of_mem _ ?_
    exact mem_iUnion.mpr ⟨n+1,mem_iUnion₂.mpr ⟨y,hn,hw⟩⟩
  exact ⟨_,hv.mem_nhds (mem_image_of_mem _ (mem_iUnion.mpr ⟨0,mem_singleton x⟩)),
    (countable_iUnion hC).image _⟩

/-- If every ultrafilter concentrates on its point and lower ranks,
a point of minimum rank is isolated in each nonempty subspace. -/
theorem scattered {R : Type} [Preorder R] [WellFoundedLT R] (r : X → R)
    (h : ∀ x, {y | y = x ∨ r y < r x} ∈ u x) : ScatteredSpace (Ultra u) := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  obtain ⟨z,hz,hm⟩ := (InvImage.wf (r ∘ (of u).symm) wellFounded_lt).has_min S hs
  obtain ⟨x,rfl⟩ := (of u).surjective z
  let V := {z : Ultra u | z = of u x ∨ r ((of u).symm z) < r x}
  have hv : IsOpen V := by
    intro y hy
    refine mem_of_superset (h y) fun w hw ↦ ?_
    rcases hw with rfl | hl
    · exact hy
    rcases hy with e | e
    · exact Or.inr ((of u).injective e ▸ hl)
    exact Or.inr (hl.trans e)
  exact ⟨_,hz,V,hv.mem_nhds (Or.inl rfl),fun z h ↦ h.1.resolve_right (hm z h.2)⟩

end Ultra

end TopologyByExample.SpreadClosure
