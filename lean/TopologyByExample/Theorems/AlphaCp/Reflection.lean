/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProfile
public import TopologyByExample.Theorems.CpSeparable

/-!
# Reflection in one continuous image of the domain

Take a countable family of functions reflecting all the tests and
evaluate them simultaneously. Pullback from the resulting image
embeds its pointwise function space in the original one and contains
the chosen family. This retains the entire global profile, as well as
the local answers at any prescribed countable list of functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.PointwiseFunctionSpace

open Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A continuous surjection on domains preserves each α-property of
the corresponding function spaces in the same direction. -/
theorem alpha_image {k : Kind} {f : X → Z} (hf : Continuous f) (hs : Surjective f)
    [Space k (PointwiseFunctionSpace X Y)] : Space k (PointwiseFunctionSpace Z Y) :=
  of_embedding (isEmbedding_precomp ⟨f, hf⟩ hs)

/-- The pointwise space on one continuous image of X in the countable
power of Y realizes the full α-profile. We can ask to retain particular
points and their local profiles at the same time. -/
theorem alpha_reflection [Nonempty Y] {S : Set (PointwiseFunctionSpace X Y)} (hc : S.Countable) :
    ∃ (T : Set (ℕ → Y)) (q : C(X, T)), Surjective q ∧
      S ⊆ range (precomp (Y := Y) q) ∧
      (∀ k, Space k (PointwiseFunctionSpace T Y) ↔ Space k (PointwiseFunctionSpace X Y)) ∧
      ∀ f : PointwiseFunctionSpace T Y, precomp q f ∈ S →
        ∀ k, Selects k f ↔ Selects k (precomp q f) := by
  let c : PointwiseFunctionSpace X Y := ⟨ContinuousMap.const X (Classical.arbitrary Y)⟩
  have : Nonempty (PointwiseFunctionSpace X Y) := ⟨c⟩
  obtain ⟨D, hd, hs, he⟩ := countable_reflection_global (hc.insert c)
  obtain ⟨d, rfl⟩ := hd.exists_eq_range ⟨c, hs (mem_insert _ _)⟩
  let p (x : X) (i : ℕ) := (d i).toFun x
  have hp : Continuous p := continuous_pi fun i ↦ (d i).toContinuousMap.continuous
  let T := range p
  let q : C(X, T) := ⟨rangeFactorization p, hp.rangeFactorization⟩
  have hq : Surjective q := rangeFactorization_surjective
  let e := precomp (Y := Y) q
  have hi : IsEmbedding e := isEmbedding_precomp q hq
  have hr : range d ⊆ range e := by
    rintro _ ⟨i, rfl⟩
    refine ⟨⟨⟨fun t ↦ t.val i, (continuous_apply i).comp continuous_subtypeVal⟩⟩, ?_⟩
    exact isEmbedding_toFun.injective rfl
  have hsd := (subset_insert c S).trans hs
  obtain ⟨hg, hl⟩ := he _ hr
  refine ⟨T, q, hq, hsd.trans hr, fun k ↦ (space_iff hi.toHomeomorph).trans (hg k),
    fun f hf k ↦ ⟨fun ha ↦ ?_, fun ha ↦ ha.of_embedding hi rfl⟩⟩
  apply (hl (hi.toHomeomorph f) (hsd hf) k).mp
  exact ha.of_embedding hi.toHomeomorph.symm.isEmbedding (hi.toHomeomorph.symm_apply_apply _)

/-- A test with all images is exact, including for nonseparable X. -/
theorem alpha_iff_images [Nonempty Y] (k : Kind) :
    Space k (PointwiseFunctionSpace X Y) ↔
      ∀ f : X → ℕ → Y, Continuous f → Space k (PointwiseFunctionSpace (range f) Y) := by
  refine ⟨fun _ _ hf ↦ alpha_image hf.rangeFactorization rangeFactorization_surjective, ?_⟩
  intro h
  obtain ⟨T, q, hq, -, he, -⟩ := alpha_reflection (X := X) (Y := Y) countable_empty
  let p (x : X) := (q x).val
  have hp : Continuous p := continuous_subtypeVal.comp q.continuous
  have hr : range p = T := by
    rw [show p = Subtype.val ∘ q from rfl, range_comp, hq.range_eq, image_univ, Subtype.range_val]
  exact (he k).mp (hr ▸ h p hp)

end TopologyByExample.PointwiseFunctionSpace
