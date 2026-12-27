/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Tracks
public import TopologyByExample.Theorems.TreeDeformation.Minimal

/-!
# The incoming continuum and the open cut

A short step first reaches the chosen patch from a complementary component.
Joining the entering segment to this component gives a continuum which meets
the new track only at its starting point. The two sides away from the patch
can therefore be separated by an open cut whose boundary lies inside the patch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

open scoped unitInterval

namespace Motion

variable {X : Type*} [MetricSpace X] [CompactSpace X] {M : Motion X} {S O : Set X}

/-- A continuum joining an outside point to a patch, avoiding the departing
track except at the new starting point. -/
lemma incoming (h : Split X) (hs : Minimal M.Stable S) (ho : IsOpen O)
    (hne : (S ∩ O).Nonempty) {y : X} (hy : y ∈ S) (hyo : y ∉ O) :
    ∃ z ∈ S ∩ O, ∃ Y : Set X, IsClosed Y ∧ IsPreconnected Y ∧
      y ∈ Y ∧ z ∈ Y ∧ Y ∩ M.arc z ⊆ {z} := by
  obtain ⟨C, x, t, hc, hp, hyc, hxc, hsub, ht, hto⟩ := enter hs ho hne hy hyo
  let z := M.γ x t
  let Y := C ∪ M.before x t
  have hz : z ∈ S :=
    hs.prop.2.2 x (hsub hxc).1 t ht (M.mem_before _ _)
  have hzy : z ∈ Y := Or.inr (M.mem_before _ _)
  have hyc' : IsClosed Y := hc.union (M.before_compact x t).isClosed
  have hyp : IsPreconnected Y :=
    IsPreconnected.union _ hxc (M.start_before _ _) hp (M.before_preconnected _ _)
  refine ⟨z, ⟨hz, hto⟩, Y, hyc', hyp, Or.inl hyc, hzy, ?_⟩
  have hi := h.inter hyc' (M.arc_closed z) hyp (M.arc_preconnected z)
  have hi' : Y ∩ M.arc z ⊆ C ∪ {z} := by
    rintro p ⟨hp | hp, ha⟩
    · exact Or.inl hp
    exact Or.inr (ht.directed h ⟨hp, ha⟩)
  intro p hp'
  rcases hi' hp' with hpc | hps
  · obtain ⟨w, -, hwc, hwz⟩ := isPreconnected_closed_iff.mp hi _ _ hc isClosed_singleton hi'
      ⟨p, hp', hpc⟩ ⟨z, ⟨hzy, M.start_mem _⟩, rfl⟩
    exact ((hsub hwc).2 ((show w = z from hwz).symm ▸ hto)).elim
  exact hps

/-- The incoming continuum and the far end of the track are separated outside O. -/
lemma cut_of_incoming (h : Split X) (ho : IsOpen O)
    {z : X} (hz : z ∈ O) (hf : M.f z ∉ O)
    {Y : Set X} (hc : IsClosed Y) (hp : IsPreconnected Y) (hzy : z ∈ Y)
    (hi : Y ∩ M.arc z ⊆ {z}) :
    ∃ U : Set X, IsOpen U ∧ M.f z ∈ U ∧ Disjoint (closure U) Y ∧ Uᶜ ∩ closure U ⊆ O := by
  have ha := M.arc_closed z
  have hc' := hc.union ha
  have hp' := IsPreconnected.union z hzy (M.start_mem z) hp (M.arc_preconnected z)
  have hno (A : Set X) (hA : IsClosed A) (hA' : IsPreconnected A)
      (hfa : M.f z ∈ A) (hsub : A ⊆ Oᶜ) : Disjoint A Y := by
    rw [Set.disjoint_left]
    intro x hx hy
    have hI := h.inter hA hc' hA' hp'
    obtain ⟨w, ⟨hw, -⟩, hw'⟩ := isPreconnected_closed_iff.mp hI _ _ hc ha
      inter_subset_right ⟨x, ⟨hx, Or.inl hy⟩, hy⟩
      ⟨M.f z, ⟨hfa, Or.inr (M.end_mem z)⟩, M.end_mem z⟩
    exact hsub hw ((show w = z from hi hw').symm ▸ hz)
  simpa only [compl_compl] using open_cut ho.isClosed_compl hc hf hno

end Motion

end TopologyByExample.TreeDeformation
