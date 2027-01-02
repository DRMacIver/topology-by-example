/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.PartitionTips
public import TopologyByExample.Theorems.AlphaJoins.SwapBounds
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Adjoining an α₁ system of tests

Intersecting any convergence condition with one having the first
α-property preserves each of the five properties of the original
condition, including the fourth. In particular one may add fewer than
𝔟 arbitrary tests to an orthogonal family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

variable {k : Kind} {X : Type*} {x : X}

private theorem restore {s t : ℕ → Set X} {A : Set X}
    (hs : ∀ i, t i ⊆ s i) (hf : ∀ i, (s i \ t i).Finite)
    (h : Captures t A k) : Captures s A k := by
  have he (i) (hi : (t i \ A).Finite) : (s i \ A).Finite :=
    ((hf i).union hi).subset fun z hz ↦
      (em (z ∈ t i)).symm.imp (fun h' ↦ ⟨hz.1, h'⟩) (fun h' ↦ ⟨h', hz.2⟩)
  have ht (i) : t i ∩ A ⊆ s i ∩ A := inter_subset_inter (hs i) Subset.rfl
  cases k <;> simp only [Captures] at h ⊢
  · exact fun i ↦ he i (h i)
  · exact h.mono fun i hi ↦ he i hi
  · exact fun i ↦ (h i).mono (ht i)
  · exact h.mono fun i hi ↦ Set.Infinite.mono (ht i) hi
  exact h.mono fun i hi ↦ Set.Nonempty.mono (ht i) hi

/-- If convergence at a point is the conjunction of two given
convergence conditions and the second has α₁ there, then every
α-property of the first survives the conjunction. -/
theorem Selects.adjoin_one {t u v : TopologicalSpace X} (h : @Selects X t k x)
    (ho : @Selects X u .one x)
    (he : ∀ A, @Converges X v x A ↔ @Converges X t x A ∧ @Converges X u x A) :
    @Selects X v k x := by
  intro s hs hd
  obtain ⟨Z, -, -, -, hz, hh⟩ := ho s (fun i ↦
    ⟨(hs i).1, (hs i).2.1, ((he _).mp (hs i).2.2).2⟩) (by nofun)
  let r (i) := s i ∩ Z
  have hr (i) : r i ⊆ s i := inter_subset_left
  have hf (i) : (s i \ r i).Finite :=
    (hh i).subset fun _ h' ↦ ⟨h'.1, fun hz' ↦ h'.2 ⟨h'.1, hz'⟩⟩
  obtain ⟨A, ha, hc, hi, ht, hp⟩ := h r (fun i ↦
    ⟨(hs i).1.mono (hr i), fun h' ↦ (hs i).2.1 (.of_sdiff (hf i) h'),
      fun U hu ↦ (((he _).mp (hs i).2.2).1 U hu).subset
        (sdiff_subset_sdiff (hr i) Subset.rfl)⟩)
    (fun hk i j hij ↦ (hd hk hij).mono (hr i) (hr j))
  have hsub : A ⊆ Z := ha.trans (iUnion_subset fun _ ↦ inter_subset_right)
  exact ⟨A, ha.trans (iUnion_mono hr), hc, hi, (he _).mpr ⟨ht,
    fun U hu ↦ (hz _ hu).subset (sdiff_subset_sdiff hsub Subset.rfl)⟩, restore hr hf hp⟩

/-- Adding fewer than 𝔟 arbitrary tests to an orthogonal system
preserves any of its α-properties. -/
theorem Orthogonal.adjoin_small {A B : Set (Set ℕ)}
    (h : @Space k ℕ (Orthogonal.topology A)) (hb : #B < boundingNumber) :
    @Space k ℕ (Orthogonal.topology (A ∪ B)) := by
  apply Orthogonal.space_iff_zero.mpr
  apply Selects.adjoin_one (Orthogonal.space_iff_zero.mp h)
    (Orthogonal.space_iff_zero.mp (Orthogonal.one_of_small hb))
  intro S
  simp only [Orthogonal.converges_iff, Orthogonal.Avoids]
  refine ⟨fun h' ↦ ⟨fun a ha ↦ h' a (.inl ha), fun b hb' ↦ h' b (.inr hb')⟩, ?_⟩
  exact fun h' _ hc ↦ hc.elim (h'.1 _) (h'.2 _)

end TopologyByExample.Alpha
