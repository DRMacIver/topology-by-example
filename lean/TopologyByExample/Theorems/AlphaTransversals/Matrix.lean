/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Stable
public import TopologyByExample.Theorems.AlphaTiming.Joint
import all TopologyByExample.Theorems.AlphaTiming.Joint
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# A prescribed least hit ideal

For every array fix a map g controlling all thinned transversals.
Use the first row to encode a set H of indices. Whenever g has small
image on H the task is to hit every row with index in H. This refers
only to the set H, with no list of the other timing ideals to be tested.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal TallIdeal

namespace TopologyByExample.Alpha.Timing

open TopologyByExample.Alpha.Matrix PowerMatrices CardinalCharacteristics Choice

/-- A disjoint array realizes I exactly, and every hit ideal lies above I. -/
structure LeastHit {X : Type*} [TopologicalSpace X] (x : X) (I : Set (Set ℕ)) : Prop where
  /-- One array has all three row ideals equal to I. -/
  joint : Joint x I
  /-- Repetitions of that array already test all timing rules. -/
  least : ∀ s, Rows x s → Below I (rowIdeal .hit x s)

variable {I : Set (Set ℕ)}

namespace Projection

/-- The first row specifies the set to be hit in the remaining rows. -/
private def aim (I : Set (Set ℕ)) (g : (ℕ → Set D) → ℕ → ℕ)
    (s : ℕ → Set D) (A : Set D) : Prop :=
  g (s ∘ Nat.succ) '' tag s ∈ I → ∀ n ∈ tag s, (s (n + 1) ∩ A).Nonempty

private theorem feasible_aim (hi : Law I) (ht : Tall I) (hs : StableSelectors I) :
    ∃ g, Feasible (plan hi (J := fun _ ↦ fin) (fun _ ↦ law_fin)
      (fun _ ↦ (tall_iff hi).mp ht)) (aim I g) := by
  choose! g t he hf hg using fun s hs' ↦ hs.labels hi (Prod.fst : D → ℕ) s hs'
  refine ⟨g, ?_⟩
  intro s h U _ hu
  let r := s ∘ Nat.succ
  have hm (n) : (r n).Infinite := h (n + 1)
  have hv (n) : (t r n ∩ U).Infinite := by
    refine ((hf r hm n).sdiff (hu (n + 1))).mono ?_
    exact fun z hz ↦ ⟨hz.1, by_contra fun hn ↦ hz.2 ⟨he _ hm n hz.1, hn⟩⟩
  obtain ⟨a, ha, hh⟩ := choose_distinct _ hv
  obtain ⟨E, hiE, hp⟩ := (not_below_iff hi law_fin).mp ((tall_iff hi).mp ht) (Prod.fst ∘ a)
  have hinf : E.Infinite := hiE
  have hall : ∃ H, E ⊆ H ∧ (Prod.fst ∘ a) '' H ∈ I ∧ (g r '' tag s ∈ I → tag s ⊆ H) := by
    by_cases hc : g r '' tag s ∈ I
    · refine ⟨E ∪ tag s, subset_union_left, ?_, fun _ ↦ subset_union_right⟩
      rw [image_union]
      exact hi.union hp (hg r hm a _ (fun n _ ↦ (hh n).1) hc)
    exact ⟨E, Subset.rfl, hp, fun h ↦ (hc h).elim⟩
  obtain ⟨H, hE, hsH, htH⟩ := hall
  have hit (i) (hi : i ∈ H) : (s (i + 1) ∩ (a '' H)).Nonempty :=
    ⟨a i, he r hm i (hh i).1, mem_image_of_mem a hi⟩
  refine ⟨a '' H, image_subset_iff.mpr fun n _ ↦ (hh n).2, (hinf.mono hE).image ha.injOn,
    ?_, ?_, fun hc i hi ↦ hit i (htH hc hi)⟩
  · change Prod.fst '' (a '' H) ∈ I
    rwa [image_image]
  apply (hinf.image Nat.succ_injective.injOn).mono
  rintro _ ⟨i, hi, rfl⟩
  exact hit i (hE hi)

end Projection

open Projection

/-- Under maximal pseudointersection number one space realizes all timing
requirements compatible with the prescribed tall ideal. -/
theorem leastHit (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) (ht : Tall I)
    (hs : StableSelectors I) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧ Space .four X ∧ LeastHit x I := by
  obtain ⟨g, he⟩ := feasible_aim hi ht hs
  obtain ⟨m, hp, hm, hr⟩ := realize h _ rfl _ he
  refine ⟨PowerMatrices.Point m, inferInstance, corner m, model m, positive_of_plan m hp,
    joint hi _ _ hp hm, fun s hrows ↦ ⟨g s, fun b hb ↦ ?_⟩⟩
  let H := g s ⁻¹' b
  obtain ⟨A, ha, hx⟩ := hr _ (tagged_rows H hrows)
  let r : ℕ → Set D := s
  change g r '' tag (tagged H r) ∈ I → ∀ n ∈ tag (tagged H r), (s n ∩ A).Nonempty at hx
  rw [tag_tagged] at hx
  exact ⟨A, ha, hx (hi.lower (image_preimage_subset _ _) hb)⟩

end TopologyByExample.Alpha.Timing
