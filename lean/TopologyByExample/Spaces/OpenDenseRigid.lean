/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SparseTwin050
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Rigidity and arcs in the topology of dense open sets

Let `A` be a metrizable Baire space without isolated points, and give its points the topology of
its dense open sets (`TopologyByExample.Spaces.OpenDense.X A`).

* Countable sets of `A` have dense complement (they are meagre), so a countable closed set of `A`
  is closed for the coarser topology; in particular points are closed, and the coarser topology is
  `T₁`.
* A homeomorphism `h` of the coarser topology is continuous for the topology of `A`: if `xₙ → p`
  but `h xₙ` stays at distance `≥ ε` from `h p` along a subsequence `uₖ`, then `{p} ∪ {uₖ}` is
  countable and closed, so is its image under `h`, and so is the part of that image at distance
  `≥ ε` from `h p`; its preimage under `h` is a closed set containing every `uₖ`, hence also
  their limit `p`, which is absurd. So rigidity passes from `A` to the coarser topology, and so
  does injective path connectedness, since paths stay continuous.
* If `A` is Hausdorff and no injective path of `A` has range with nonempty interior, an injective
  path of `A` is a closed map into the coarser topology (the image of a closed subset of `[0, 1]`
  is compact, hence closed, with empty interior), so it is an arc there, and arc connectedness
  passes to the coarser topology.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster. Arc embedding repair by Claude Opus 5.5 (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.Spaces.OpenDense

variable {A : Type} [TopologicalSpace A]

/-- The identity on the underlying points, from the coarser topology to the original one. -/
def toOrig : X A → A := fun x ↦ x

/-- Injective path connectedness passes to the coarser dense-open topology. -/
theorem injectivelyPathConnectedSpace
    [InjectivelyPathConnectedSpace A] : InjectivelyPathConnectedSpace (X A) := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path (toOrig x) (toOrig y) hxy
  exact ⟨p.map continuous_f, fun s t hst => hp hst⟩

/-- In a Hausdorff space `A` whose injective paths all have range with empty interior, an
injective path of `A` is an embedding into the dense-open topology: the image of a closed subset
of `[0, 1]` is compact, hence closed in `A`, and has empty interior, so it stays closed. -/
theorem isEmbedding_of_injective [T2Space A]
    (hA : ∀ γ : unitInterval → A, Continuous γ → Injective γ → interior (range γ) = ∅)
    {γ : unitInterval → A} (hγ : Continuous γ) (hinj : Injective γ) :
    IsEmbedding fun t ↦ f (γ t) := by
  refine (IsClosedEmbedding.of_continuous_injective_isClosedMap (continuous_f.comp hγ)
    (fun _ _ h ↦ hinj h) fun C hC ↦ ?_).isEmbedding
  have hcl := closed_image _ (hC.isCompact.image hγ).isClosed (eq_empty_of_subset_empty
    ((interior_mono (image_subset_range γ C)).trans (hA γ hγ hinj).subset))
  rwa [image_image] at hcl

/-- If a Hausdorff injectively path connected space `A` has no injective path whose range has
nonempty interior, then the dense-open topology is arc connected. -/
theorem arcConnectedSpace [T2Space A] [InjectivelyPathConnectedSpace A]
    (hA : ∀ γ : unitInterval → A, Continuous γ → Injective γ → interior (range γ) = ∅) :
    ArcConnectedSpace (X A) := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path (toOrig x) (toOrig y) hxy
  exact ⟨p.map continuous_f, isEmbedding_of_injective hA p.continuous hp⟩

variable [BaireSpace A] [T1Space A]

/-- In a Baire space without isolated points, countable sets have dense complement. -/
theorem dense_compl_of_countable (hY : ∀ x : A, ¬ IsOpen ({x} : Set A)) {s : Set A}
    (hs : s.Countable) : Dense sᶜ := by
  have hsing : ∀ x : A, IsMeagre ({x} : Set A) := fun x => by
    refine IsNowhereDense.isMeagre (isClosed_singleton.isNowhereDense_iff.2 ?_)
    rcases subset_singleton_iff_eq.1 (interior_subset (s := ({x} : Set A))) with h | h
    · exact h
    · exact absurd (h ▸ isOpen_interior) (hY x)
  have : IsMeagre s := by
    rw [← biUnion_of_singleton s]
    exact isMeagre_biUnion hs fun x _ => hsing x
  exact dense_of_mem_residual this

/-- A countable closed set of `A` is closed in the dense-open topology. -/
theorem isClosed_of_countable (hY : ∀ x : A, ¬ IsOpen ({x} : Set A)) {F : Set (X A)}
    (hF : IsClosed (f ⁻¹' F : Set A)) (hc : (f ⁻¹' F : Set A).Countable) : IsClosed F :=
  ⟨⟨hF.isOpen_compl, fun _ ↦ dense_compl_of_countable hY hc⟩⟩

variable [MetrizableSpace A]

/-- A homeomorphism of the dense-open topology is continuous for the topology of `A`. -/
theorem continuous_of_homeomorph (hY : ∀ x : A, ¬ IsOpen ({x} : Set A))
    (h : X A ≃ₜ X A) : Continuous fun y : A => toOrig (h (f y)) := by
  let _ := metrizableSpaceMetric A
  set g : A → A := fun y => toOrig (h (f y)) with hf
  refine continuous_iff_seqContinuous.2 fun {x p} hx => ?_
  by_contra hnot
  rw [Metric.tendsto_atTop] at hnot
  push Not at hnot
  obtain ⟨ε, hε, hfreq⟩ := hnot
  have hfr : ∃ᶠ n in atTop, ε ≤ dist (g (x n)) (g p) :=
    Filter.frequently_atTop.2 fun N => by
      obtain ⟨n, hn, h⟩ := hfreq N
      exact ⟨n, hn, h⟩
  obtain ⟨φ, hφ, hφε⟩ := extraction_of_frequently_atTop hfr
  have hu : Tendsto (x ∘ φ) atTop (𝓝 p) := hx.comp hφ.tendsto_atTop
  let T : Set (X A) := f '' insert p (range (x ∘ φ))
  have hTc : (f ⁻¹' T : Set A).Countable :=
    ((countable_range _).insert p).mono fun y hy => by
      obtain ⟨z, hz, hzy⟩ := hy
      exact (show z = y from hzy) ▸ hz
  have hT : IsClosed T :=
    isClosed_of_countable hY (by
      have : (f ⁻¹' T : Set A) = insert p (range (x ∘ φ)) := by
        ext y; exact ⟨fun ⟨z, hz, hzy⟩ => (show z = y from hzy) ▸ hz, fun hy => ⟨y, hy, rfl⟩⟩
      rw [this]
      exact hu.isCompact_insert_range.isClosed) hTc
  have hhT : IsClosed (h '' T) := h.isClosedMap _ hT
  have hhTc : (f ⁻¹' (h '' T) : Set A).Countable := (hTc.image h).mono fun y hy => hy
  have hhT' : IsClosed (f ⁻¹' (h '' T) : Set A) := hhT.preimage continuous_f
  let R : Set A := (f ⁻¹' (h '' T)) ∩ {z | ε ≤ dist z (g p)}
  have hR : IsClosed R :=
    hhT'.inter (isClosed_le continuous_const (continuous_id.dist continuous_const))
  have hRc : R.Countable := hhTc.mono inter_subset_left
  have hR' : IsClosed (f '' R : Set (X A)) := by
    refine isClosed_of_countable hY ?_ ?_
    · have : (f ⁻¹' (f '' R) : Set A) = R := preimage_image_eq _ fun _ _ h => h
      rw [this]; exact hR
    · exact (hRc.image f).mono fun y hy => hy
  have hS : IsClosed (h ⁻¹' (f '' R)) := hR'.preimage h.continuous
  have hS' : IsClosed (f ⁻¹' (h ⁻¹' (f '' R)) : Set A) := hS.preimage continuous_f
  have hmem : p ∈ (f ⁻¹' (h ⁻¹' (f '' R)) : Set A) :=
    hS'.mem_of_tendsto hu (Eventually.of_forall fun k =>
      ⟨g (x (φ k)), ⟨⟨f (x (φ k)), ⟨x (φ k), Or.inr ⟨k, rfl⟩, rfl⟩, rfl⟩, hφε k⟩, rfl⟩)
  obtain ⟨z, ⟨-, hz⟩, hzp⟩ := hmem
  have : z = g p := hzp
  rw [this] at hz
  have hz' : ε ≤ dist (g p) (g p) := hz
  rw [dist_self] at hz'
  exact absurd hz' (not_le.2 hε)

/-- Rigidity passes to the dense-open topology. -/
theorem rigidSpace (hY : ∀ x : A, ¬ IsOpen ({x} : Set A)) [RigidSpace A] :
    RigidSpace (X A) := by
  refine ⟨fun h => ?_⟩
  let g : A ≃ₜ A :=
    { toFun := fun y => toOrig (h (f y))
      invFun := fun y => toOrig (h.symm (f y))
      left_inv := fun y => h.symm_apply_apply (f y)
      right_inv := fun y => h.apply_symm_apply (f y)
      continuous_toFun := continuous_of_homeomorph hY h
      continuous_invFun := continuous_of_homeomorph hY h.symm }
  have hg : g = Homeomorph.refl A := RigidSpace.out g
  ext y
  exact congrArg (fun k : A ≃ₜ A => k (toOrig y)) hg

omit [MetrizableSpace A] in
/-- Points are closed in the dense-open topology. -/
theorem t1Space (hY : ∀ x : A, ¬ IsOpen ({x} : Set A)) : T1Space (X A) :=
  ⟨fun x ↦ isClosed_of_countable hY (isClosed_singleton (x := toOrig x))
    (countable_singleton (toOrig x))⟩

end TopologyByExample.Spaces.OpenDense
