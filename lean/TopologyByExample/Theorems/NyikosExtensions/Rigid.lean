/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NyikosExtensions.Regular
public import TopologyByExample.Theorems.NyikosExtensions.Corkscrew
import Mathlib.Tactic.TFAE
import Mathlib.Topology.Metrizable.Urysohn
import TopologyByExample.Theorems.NyikosExtensions.Luzin
import TopologyByExample.Theorems.NyikosExtensions.Poles

/-!
# Real-rigid Nyikos spaces

A Nyikos space is regular, separable, first countable and countably compact.
A space is ℝ-rigid if all of its continuous real-valued functions are constant.
Under ℵ₁ < 𝔟 = 𝔰 = 𝔠 every small-weight regular separable first countable
space embeds into an ℝ-rigid Nyikos space. Nonnormality of the input ensures
the required strict inequality automatically when the input has small weight.

These are Theorems 3.5 and 3.6 of Bardyla, Nyikos and Zdomskyy, *Countably
compact extensions and cardinal characteristics of the continuum*.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open CardinalCharacteristics OpenProblems

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem small_sum (hx : topWeight X < 𝔠) (hy : topWeight Y < 𝔠) :
    topWeight (X ⊕ Y) < 𝔠 := by
  obtain ⟨B, hb, hc⟩ := exists_basis X
  obtain ⟨D, hd, hd'⟩ := exists_basis Y
  let κ := max ℵ₀ (max #B #D)
  have hκ : ℵ₀ ≤ κ := le_max_left _ _
  have hbκ : #B ≤ κ := (le_max_left _ _).trans (le_max_right _ _)
  have hdκ : #D ≤ κ := (le_max_right _ _).trans (le_max_right _ _)
  exact (topWeight_le (hb.sum hd)).trans_lt (((mk_union_le _ _).trans
    (add_le_of_le hκ (mk_image_le.trans hbκ) (mk_image_le.trans hdκ))).trans_lt
    (max_lt aleph0_lt_continuum (max_lt (hc.trans_lt hx) (hd'.trans_lt hy))))

private theorem firstCountable_sum [FirstCountableTopology X] [FirstCountableTopology Y] :
    FirstCountableTopology (X ⊕ Y) where
  nhds_generated_countable p := by
    cases p with
    | inl x =>
      rw [← IsOpenEmbedding.inl.map_nhds_eq]
      infer_instance
    | inr y =>
      rw [← IsOpenEmbedding.inr.map_nhds_eq]
      infer_instance

private theorem regular_sum [RegularSpace X] [RegularSpace Y] : RegularSpace (X ⊕ Y) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  rintro (x | y) U hu
  · obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset
      ((continuous_inl (Y := Y)).continuousAt.preimage_mem_nhds hu)
    exact ⟨_, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hv,
      IsClosedEmbedding.inl.isClosedMap V hc, image_subset_iff.mpr hs⟩
  obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    ((continuous_inr (X := X)).continuousAt.preimage_mem_nhds hu)
  exact ⟨_, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hv,
    IsClosedEmbedding.inr.isClosedMap V hc, image_subset_iff.mpr hs⟩

/-- ℝ-rigidity passes from a dense subspace to its ambient space. -/
public theorem rigid_of_denseRange [StronglyConnectedSpace X] {g : X → Y}
    (hg : Continuous g) (hd : DenseRange g) : StronglyConnectedSpace Y := by
  refine ⟨fun f x y ↦ ?_⟩
  let F : C(X, ℝ) := ⟨f ∘ g, f.continuous.comp hg⟩
  have h : (f : Y → ℝ) = fun _ ↦ F (hd.some x) :=
    hd.equalizer f.continuous continuous_const
      (funext fun z ↦ StronglyConnectedSpace.apply_eq_apply F z _)
  exact (congrFun h x).trans (congrFun h y).symm

/-- Embeddability into a regular, separable, first countable, countably
compact space on which all continuous real-valued functions are constant. -/
@[expose] public def HasRigidNyikosExtension (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), T3Space Y ∧ SeparableSpace Y ∧
    FirstCountableTopology Y ∧ CountablyCompactSpace Y ∧ StronglyConnectedSpace Y ∧
    ∃ e : X → Y, IsEmbedding e

/-- Under ℵ₁ < 𝔟 = 𝔰 = 𝔠 the ℝ-rigid embedding theorem holds without
any nonnormality hypothesis. -/
public theorem rigid_extension (hb : boundingNumber = 𝔠) (hs : splittingNumber = 𝔠)
    (hc : ℵ₁ < continuum.{0}) [T3Space X] [FirstCountableTopology X] [SeparableSpace X]
    (h : topWeight X < 𝔠) : HasRigidNyikosExtension X := by
  obtain ⟨J, _, _, _, _, hj, a, b, hab, hp⟩ := exists_small_pair
  have : FirstCountableTopology (X ⊕ J) := firstCountable_sum
  have : RegularSpace (X ⊕ J) := regular_sum
  have ha : (Sum.inr a : X ⊕ J) ≠ Sum.inr b := fun he ↦ hab (Sum.inr.inj he)
  have hw := small_sum h (topWeight_lt_of_mk_lt (hj.trans_lt hc))
  obtain ⟨R, _, _, _, _, _, hr, i, hi⟩ := rigid_from_pair ha hw
    (fun f hf ↦ hp (f ∘ Sum.inr) (hf.comp continuous_inr))
  obtain ⟨Z, t, hz, hf, hcc, -, g, hg, hd⟩ := exists_extension hb hs hr (z := False) False.elim
  exact ⟨Z, t, hz, hd.separableSpace hg.continuous, hf, hcc,
    rigid_of_denseRange hg.continuous hd, _, hg.comp (hi.comp IsEmbedding.inl)⟩

/-- The ℝ-rigid Nyikos extension equivalences for separable first countable
regular nonnormal spaces. -/
public theorem rigid_tfae :
    List.TFAE [boundingNumber = 𝔠 ∧ splittingNumber = 𝔠,
      ∀ (X : Type) [TopologicalSpace X] [T3Space X] [SeparableSpace X]
        [FirstCountableTopology X], ¬ NormalSpace X → topWeight X < 𝔠 →
        HasRigidNyikosExtension X,
      ∀ (X : Type) [TopologicalSpace X] [T3Space X] [SeparableSpace X]
        [FirstCountableTopology X], ¬ NormalSpace X → #X < 𝔠 → HasRigidNyikosExtension X] := by
  tfae_have 1 → 2 := by
    rintro ⟨hb, hs⟩ X _ _ _ _ hn hw
    refine rigid_extension hb hs (lt_of_le_of_ne aleph_one_le_continuum ?_) hw
    intro he
    have := secondCountableTopology (hw.trans_eq he.symm)
    exact hn inferInstance
  tfae_have 2 → 3 := fun H X _ _ _ _ hn h ↦ H X hn (topWeight_lt_of_mk_lt h)
  tfae_have 3 → 1 := by
    intro H
    rcases aleph_one_le_continuum.{0}.eq_or_lt with he | hlt
    · exact ⟨le_antisymm boundingNumber_le_continuum (he.ge.trans aleph_one_le_boundingNumber),
        le_antisymm splittingNumber_le_continuum (he.ge.trans aleph_one_le_splittingNumber)⟩
    obtain ⟨N, _, _, _, _, _, hn, hc⟩ := exists_small_nonnormal
    refine bounds_of_embeddings fun X _ _ _ _ _ h ↦ ?_
    have : FirstCountableTopology (X ⊕ N) := firstCountable_sum
    have : RegularSpace (X ⊕ N) := regular_sum
    have hnn : ¬ NormalSpace (X ⊕ N) := fun _ ↦
      hn (IsClosedEmbedding.inr (X := X)).normalSpace
    have hsize : #(X ⊕ N) < 𝔠 := by
      simp only [mk_sum, lift_id]
      exact (add_le_of_le (aleph0_lt_aleph_one.le.trans (le_max_right (#X) _))
        (le_max_left _ _) (hc.trans (le_max_right _ _))).trans_lt (max_lt h hlt)
    obtain ⟨Y, t, hy, -, hf, hcc, -, e, he⟩ := H (X ⊕ N) hnn hsize
    exact ⟨Y, t, hy, hf, hcc, _, he.comp IsEmbedding.inl⟩
  tfae_finish

/-- If ℵ₁ < 𝔟 = 𝔰 = 𝔠 there is a nontrivial ℝ-rigid Nyikos space. -/
public theorem exists_rigid_nyikos (hb : boundingNumber = 𝔠) (hs : splittingNumber = 𝔠)
    (hc : ℵ₁ < continuum.{0}) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Nontrivial Y ∧ T3Space Y ∧ SeparableSpace Y ∧
      FirstCountableTopology Y ∧ CountablyCompactSpace Y ∧ StronglyConnectedSpace Y := by
  obtain ⟨J, _, _, _, _, hj, a, b, hab, -⟩ := exists_small_pair
  obtain ⟨Y, t, hy, hsep, hf, hcc, hr, e, he⟩ := rigid_extension hb hs hc
    (topWeight_lt_of_mk_lt (hj.trans_lt hc))
  exact ⟨Y, t, ⟨e a, e b, he.injective.ne hab⟩, hy, hsep, hf, hcc, hr⟩

end TopologyByExample.Nyikos
