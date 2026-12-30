/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Faces

/-!
# Compressing the end face of a cylinder

A continuous injection of the Hilbert cube into itself can be carried out on
the bottom of a cylinder while fixing the opposite end.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open Unknot

private theorem end_z {K L : Type*} [TopologicalSpace K] [TopologicalSpace L]
    [CompactSpace K] [CompactSpace L] [T2Space L]
    {f : K → I × L} (hf : Continuous f) (he : ∀ x, (f x).1 = 0 ∨ (f x).1 = 1) :
    IsZSet (range f) := by
  refine z_ends (isCompact_range hf).isClosed continuous_fst
    (continuous_fst.prodMk continuous_snd.snd) (fun _ ↦ rfl) (fun _ _ ↦ rfl) ?_
  rintro _ ⟨x, rfl⟩
  exact he x

/-- Every self-embedding of a Hilbert cube can be implemented on the
bottom face of a cylinder by an ambient homeomorphism fixing the top. -/
theorem IsCube.compress {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (h : IsCube K) {g : K → K} (hg : Continuous g) (hi : Injective g) :
    ∃ e : I × K ≃ₜ I × K, (∀ u, e (0, u) = (0, g u)) ∧ ∀ u, e (1, u) = (1, u) := by
  let F := fun f : K → K ↦
    Sum.elim (fun z ↦ ((0 : I), f z)) (fun z : K ↦ ((1 : I), z))
  have hc {f : K → K} (h : Continuous f) : Continuous (F f) :=
    continuous_sum_dom.mpr ⟨continuous_const.prodMk h, continuous_const.prodMk continuous_id⟩
  have hj {f : K → K} (h : Injective f) : Injective (F f) := by
    rintro (x | x) (y | y) he
    · exact congrArg Sum.inl (h (congrArg Prod.snd he))
    · exact (zero_ne_one (α := I) (congrArg Prod.fst he)).elim
    · exact (zero_ne_one (α := I) (congrArg Prod.fst he.symm)).elim
    · exact congrArg Sum.inr (congrArg Prod.snd he)
  have hz (f : K → K) (x) : (F f x).1 = 0 ∨ (F f x).1 = 1 := by
    cases x
    · exact .inl rfl
    · exact .inr rfl
  obtain ⟨e, he⟩ := h.interval.extend h.interval (hc continuous_id) (hj injective_id)
    (end_z (hc continuous_id) (hz id)) (hc hg) (hj hi) (end_z (hc hg) (hz g))
  exact ⟨e, fun u ↦ he (.inl u), fun u ↦ he (.inr u)⟩

end TopologyByExample.ConeSquare
