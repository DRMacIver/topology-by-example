/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchSquareTest

/-!
# Countable extent of the square

The one-sided test deals with the diagonal and the vertical and
horizontal slices. In the remaining case both code projections
have countable fibres after fixing the labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set Filter Topology TopologicalSpace Function

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  {M : System Y}
variable [Countable Y]

theorem Rich.curve (h : M.Rich) {H : Set (M.Space × M.Space)}
    (hn : ¬∃ z, AccPt z (𝓟 H)) {f : M.Space → M.Space × M.Space}
    (hf : Continuous f) (hi : Injective f) : (f ⁻¹' H).Countable := by
  by_contra hh
  obtain ⟨x, u, hu, he, ht⟩ := h.sequence hh
  exact hn ⟨f x, accumulation (u := f ∘ u) hu (fun n ↦ hi.ne (he n))
    (hf.continuousAt.tendsto.comp ht)⟩

theorem Rich.light (h : M.Rich) {H : Set (M.Space × M.Space)}
    (hn : ¬∃ z, AccPt z (𝓟 H)) {y : Bool → Y} {S : Set Pair}
    (hh : S ⊆ M.liftPair y ⁻¹' H) : Light S := by
  intro b c
  let p := M.point (c, y b)
  apply countable_of_injective_of_countable_image (M.lift_inj y).injOn
  cases b
  · let f := fun x : M.Space ↦ (p, x)
    have hc := h.curve hn (f := f) (continuous_const.prodMk continuous_id)
      (fun _ _ he ↦ congrArg Prod.snd he)
    refine (hc.image f).mono ?_
    rintro _ ⟨a, ⟨ha, he⟩, rfl⟩
    subst c
    exact ⟨(M.liftPair y a).2, hh ha, rfl⟩
  let f := fun x : M.Space ↦ (x, p)
  have hc := h.curve hn (f := f) (continuous_id.prodMk continuous_const)
    (fun _ _ he ↦ congrArg Prod.fst he)
  refine (hc.image f).mono ?_
  rintro _ ⟨a, ⟨ha, he⟩, rfl⟩
  subst c
  exact ⟨(M.liftPair y a).1, hh ha, rfl⟩

/-- The square of a rich system has countable extent. -/
theorem Rich.square (h : M.Rich) (H : Set (M.Space × M.Space)) (hu : ¬H.Countable) :
    ∃ z, AccPt z (𝓟 H) := by
  by_contra hn
  let f := fun x : M.Space ↦ (x, x)
  have hc := h.curve hn (f := f) (continuous_id.prodMk continuous_id)
    (fun _ _ he ↦ congrArg Prod.fst he)
  have hh : ¬(H \ diagonal M.Space).Countable := by
    intro he
    apply hu
    refine (he.union (hc.image f)).mono ?_
    rintro ⟨x, y⟩ hxy
    by_cases e : x = y
    · subst y
      exact Or.inr ⟨x, hxy, rfl⟩
    exact Or.inl ⟨hxy, e⟩
  obtain ⟨y, S, hs, hp, hd⟩ := distinct_labels hh
  exact hn (h.paired hs (h.light hn hp) hp hd)

end TopologyByExample.FibrePatches.System
