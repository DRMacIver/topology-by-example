/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.NormingRestriction
import TopologyByExample.Theorems.Banach.Sequence.CoordinateAxes
import TopologyByExample.Theorems.BanachCK.TensorElementary

/-!
# Countable norming families and injective operators on c₀

Uncountably many coordinates prevent an injection into any space
with a countable norming family, even when the coefficient space
has arbitrarily large density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Function Set
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

open BanachCK.C0

variable {I E F : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- An injective linear operator into a space with a countable norming
family requires countably many indices. -/
theorem HasCountableNormingFamily.countable_of_c0_injection
    (h : HasCountableNormingFamily F) {T : C₀(I, E) →L[ℝ] F} (ht : Injective T) :
    Countable I := by
  obtain ⟨A, ha, hp⟩ := h
  have : Countable A := ha.to_subtype
  obtain ⟨D, hd, he⟩ := exists_countable_restriction_of_separating _ hp.separates T
  obtain ⟨x, hx⟩ := exists_ne (0 : E)
  refine countable_univ_iff.mp (hd.mono fun i _ ↦ ?_)
  by_contra hi
  have hv := congrArg (fun f : C₀(I, E) ↦ f i) (ht (he (elementary (c0Unit i) x)))
  simp [insertCoordinates_eq_zero D _ hi, hx.symm] at hv

/-- In particular the existence of a countable norming family on c₀
forces the set of indices to be countable. -/
theorem HasCountableNormingFamily.countable_of_c0 (h : HasCountableNormingFamily C₀(I, E)) :
    Countable I :=
  h.countable_of_c0_injection (T := ContinuousLinearMap.id ℝ _) injective_id

/-- Countability of indices is sufficient as well if the space of coefficients
already admits a countable norming family. -/
theorem hasCountableNormingFamily_c0_iff (h : HasCountableNormingFamily E) :
    HasCountableNormingFamily C₀(I, E) ↔ Countable I :=
  ⟨HasCountableNormingFamily.countable_of_c0, fun _ ↦ h.zeroAtInfty I⟩

/-- Separability of vector-valued c₀ with nonzero separable coefficients. -/
theorem separableSpace_c0_iff_countable [SeparableSpace E] :
    SeparableSpace C₀(I, E) ↔ Countable I :=
  ⟨fun _ ↦ (hasCountableNormingFamily_of_separable C₀(I, E)).countable_of_c0,
    fun _ ↦ separableSpace_vector_of_countable⟩

end TopologyByExample.Banach
