/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Compact tests for countable dispersion in spaces with unique sequential limits

A continuous map from a first-countable compact Hausdorff space to a space
with unique sequential limits has closed coincidence relation. Its quotient
is therefore compact Hausdorff and injects continuously into the target.
A countable dispersion set pulls back under this injection, forcing the
quotient to have covering dimension at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace

namespace TopologyByExample.DispersionCompact

universe u v

variable {A : Type u} {X : Type v} [TopologicalSpace A] [TopologicalSpace X]
  [CompactSpace A] [T2Space A] [FirstCountableTopology A]
  [UniqueSequentialLimitsSpace X]

private theorem hausdorff (f : C(A, X)) : T2Space (Quotient (Setoid.ker f)) := by
  let K := Quotient (Setoid.ker f)
  let p : A → K := Quotient.mk (Setoid.ker f)
  have hp : IsQuotientMap p := isQuotientMap_quotient_mk'
  let S := {z : A × A | p z.1 = p z.2}
  have hs : IsClosed S := by
    apply IsSeqClosed.isClosed
    intro z y hz hy
    have hz' : ∀ n, f (z n).1 = f (z n).2 := fun n ↦ Quotient.exact (hz n)
    have h₁ := (f.continuous.comp continuous_fst).tendsto y |>.comp hy
    have h₂ := (f.continuous.comp continuous_snd).tendsto y |>.comp hy
    exact Quotient.sound (UniqueSequentialLimitsSpace.eq_of_tendsto h₁
      (h₂.congr fun n ↦ (hz' n).symm))
  have hc : IsClosedMap p := by
    intro C hC
    have he : p ⁻¹' (p '' C) = Prod.snd '' (S ∩ (C ×ˢ univ)) := by
      ext y
      constructor
      · rintro ⟨x, hx, he⟩
        exact ⟨(x, y), ⟨he, hx, trivial⟩, rfl⟩
      · rintro ⟨⟨x, y⟩, ⟨he, hx, -⟩, rfl⟩
        exact ⟨x, hx, he⟩
    rw [← hp.isClosed_preimage, he]
    exact ((hs.inter (hC.prod isClosed_univ)).isCompact.image continuous_snd).isClosed
  have ht : T1Space K := by
    refine ⟨fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hp.surjective y
    rw [← image_singleton]
    exact hc _ isClosed_singleton
  have hproper : IsProperMap p := isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨hp.continuous, hc, fun _ ↦ (isClosed_singleton.preimage hp.continuous).isCompact⟩
  have hprod := hproper.prodMap hproper
  have hq := hprod.isClosedMap.isQuotientMap hprod.continuous (hp.surjective.prodMap hp.surjective)
  exact t2_iff_isClosed_diagonal.mpr (hq.isClosed_preimage.mp hs)

/-- Compact first-countable Hausdorff tests factor through a compact Hausdorff space
of dimension at most one which injects continuously into the target. -/
theorem factor [HasCountableDispersionSet X] (f : C(A, X)) :
    ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K)
      (_ : DimAtMostOneSpace K) (g : C(A, K)) (i : C(K, X)), Injective i ∧ i.comp g = f := by
  let K := Quotient (Setoid.ker f)
  let g : C(A, K) := ⟨Quotient.mk (Setoid.ker f), continuous_quotient_mk'⟩
  let i : C(K, X) := ⟨Quotient.lift f fun _ _ h ↦ h, f.continuous.quotient_lift _⟩
  have hi : Injective i := by
    intro x y
    exact Quotient.inductionOn₂ x y fun _ _ he ↦ Quotient.sound he
  have : CompactSpace K := (show Surjective g from Quotient.mk_surjective).compactSpace g.continuous
  have : T2Space K := hausdorff f
  have : HasCountableDispersionSet K :=
    Theorems.DispersionSetOnlyMainClosures.hasCountableDispersionSet_of_continuous_injective
      i.continuous hi inferInstance
  exact ⟨K, inferInstance, inferInstance, inferInstance,
    PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne, g, i, hi, rfl⟩

end TopologyByExample.DispersionCompact
