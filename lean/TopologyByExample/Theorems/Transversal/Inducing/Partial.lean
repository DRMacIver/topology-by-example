/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Inducing.Lift
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The partial transversal dichotomy ignores indistinguishable copies

On projecting a matrix one can first split the infinite images into disjoint
subrows. Partial hits survive the loss of finitely many indices. No hypothesis
on the size of a fibre is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {f : X → Y}

/-- The partial dichotomy pulls back through every inducing map. -/
theorem PartialAt.of_inducing (h : PartialAt (f x)) (hf : IsInducing f) : PartialAt x := by
  classical
  intro s hs _ ht
  let F := {i | (f '' s i).Finite}
  rcases F.finite_or_infinite with hF | hF
  case inr =>
    obtain ⟨A, ha, hm⟩ := hs.capture_of_finite_images hf hF
    exact ⟨A, ha, Set.Infinite.mono (fun i hi ↦ (hs i).2.1.inter_of_finite_sdiff hi) hm⟩
  obtain ⟨j, hj⟩ := hF.infinite_compl.nonempty
  let e (i) := if i ∈ F then j else i
  have he (i) (hi : i ∉ F) : e i = i := ite_eq_right hi
  have hr : Rows (f x) (fun i ↦ f '' s (e i)) := by
    intro i
    refine ⟨(hs _).1.image f, ?_, (hs _).2.2.map hf.continuous⟩
    change (f '' s (e i)).Infinite
    by_cases hi : i ∈ F
    · rw [show e i = j from ite_eq_left hi]
      exact hj
    rw [he i hi]
    exact hi
  obtain ⟨r, hr, hd, hsub⟩ := hr.split
  have hgood (i) (hi : i ∉ F) : r i ⊆ f '' s i := by
    have hi' := hsub i
    rwa [he i hi] at hi'
  suffices ∃ A, Converges (f x) A ∧ Captures r A .three by
    obtain ⟨A, ha, hm⟩ := this
    obtain ⟨B, hb, hl⟩ := hs.lift_inducing hf ha
    simp only [Captures] at hm
    refine ⟨B, hb, (hm.sdiff hF).mono ?_⟩
    rintro i ⟨hi, hif⟩
    exact (hl i).2 (Set.Infinite.mono (inter_subset_inter (hgood i hif) Subset.rfl) hi)
  apply h r hr hd
  intro t ht' hi
  let u i := if i ∈ F then s i else s i ∩ f ⁻¹' t i
  have hu (i) (hif : i ∉ F) : u i = s i ∩ f ⁻¹' t i := ite_eq_right hif
  have hu' (i) : u i ⊆ s i ∧ (u i).Infinite := by
    by_cases hif : i ∈ F
    · rw [show u i = s i from ite_eq_left hif]
      exact ⟨Subset.rfl, (hs i).2.1⟩
    rw [hu i hif]
    refine ⟨inter_subset_left, .of_image f ?_⟩
    rw [image_inter_preimage, inter_eq_right.mpr ((ht' i).trans (hgood i hif))]
    exact hi i
  obtain ⟨A, ha, hm⟩ := ht u (fun i ↦ (hu' i).1) fun i ↦ (hu' i).2
  simp only [Captures] at hm
  refine ⟨_, ha.map hf.continuous, (hm.sdiff hF).mono ?_⟩
  rintro i ⟨⟨z, hz, hza⟩, hif⟩
  rw [hu i hif] at hz
  exact ⟨f z, hz.2, mem_image_of_mem _ hza⟩

/-- At a point of a surjective inducing map, the local test is identical on both sides. -/
theorem partialAt_iff_of_surjective_inducing (hf : IsInducing f) (hs : Surjective f) :
    PartialAt x ↔ PartialAt (f x) := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.of_inducing hf⟩
  have hl : LeftInverse f (surjInv hs) := surjInv_eq hs
  apply h.restrict hl.injective
  intro S
  have he : f '' (surjInv hs '' S) = S := by rw [← image_comp, hl.comp_eq_id, image_id]
  have hi : InjOn f (surjInv hs '' S) := by
    rintro _ ⟨i, _, rfl⟩ _ ⟨j, _, rfl⟩ heq
    rw [hl, hl] at heq
    exact congrArg _ heq
  exact ⟨fun hc ↦ he ▸ hc.map hf.continuous,
    fun hc ↦ Converges.of_image_injOn (by rwa [he]) hf hi⟩

/-- Heredity of the partial dichotomy needs only an inducing map. -/
theorem PartialTransversalDichotomy.of_inducing (h : PartialTransversalDichotomy Y)
    (hf : IsInducing f) : PartialTransversalDichotomy X :=
  ⟨fun x ↦ (h.out (f x)).of_inducing hf⟩

/-- The partial dichotomy is invariant under passage to the Kolmogorov quotient. -/
theorem partial_quotient_iff :
    PartialTransversalDichotomy (SeparationQuotient X) ↔ PartialTransversalDichotomy X := by
  refine ⟨fun h ↦ h.of_inducing SeparationQuotient.isInducing_mk, fun h ↦ ⟨?_⟩⟩
  intro y
  obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk y
  exact (partialAt_iff_of_surjective_inducing SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).mp (h.out x)

end TopologyByExample.Alpha
