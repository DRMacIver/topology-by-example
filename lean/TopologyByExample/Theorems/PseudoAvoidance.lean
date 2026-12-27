/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenRightIdeals
public import Mathlib.Topology.ContinuousMap.Compact
import TopologyByExample.Theorems.TinyBundle047

/-!
# Pseudo-unstable points and connected families of small perturbations

Replace the time interval of a deformation by a compact connected
metric space with a distinguished initial parameter. On a compact
metric space it suffices to find arbitrarily small such families with
one map missing a given closed set. One may then arrange that every
map except the initial one misses it, and that the remaining family
is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample.UnstablePoint

universe u

/-- The identity belongs to a nondegenerate metric continuum of
parameters, all other parameters giving maps missing `S`. For a
singleton this is pseudo-instability. -/
def PseudoAvoids {X : Type u} [TopologicalSpace X] (S : Set X) : Prop :=
  ∃ (T : Type u) (_ : MetricSpace T) (a : T) (H : X × T → X),
    CompactSpace T ∧ ConnectedSpace T ∧ Nontrivial T ∧ Continuous H ∧
      (∀ x, H (x, a) = x) ∧ ∀ t, t ≠ a → ∀ x, H (x, t) ∉ S

variable {X : Type u} [MetricSpace X] [CompactSpace X] {S : Set X}

/-- In arbitrarily small compact connected families of maps through the
identity one can find a map avoiding `S`. -/
def SmallPseudoAvoidance (S : Set X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : Set C(X, X), K ⊆ ball (ContinuousMap.id X) ε ∧
    IsCompact K ∧ IsConnected K ∧ ContinuousMap.id X ∈ K ∧
    ∃ f ∈ K, range f ⊆ Sᶜ

/-- Restricting to small subcontinua of the parameter space gives
arbitrarily small connected perturbations. -/
theorem PseudoAvoids.small (h : PseudoAvoids S) : SmallPseudoAvoidance S := by
  obtain ⟨T, _, a, H, _, _, _, hh, ha, hm⟩ := h
  let F (t : T) : C(X, X) := ⟨fun x ↦ H (x, t), hh.comp (continuous_id.prodMk continuous_const)⟩
  have hf : Continuous F := ContinuousMap.continuous_of_continuous_uncurry _ (hh.comp
    continuous_swap)
  have hfa : F a = ContinuousMap.id X := ContinuousMap.ext ha
  intro ε hε
  have hu : F ⁻¹' ball (ContinuousMap.id X) ε ∈ 𝓝 a :=
    (isOpen_ball.preimage hf).mem_nhds (by rw [mem_preimage, hfa]; exact mem_ball_self hε)
  obtain ⟨D, had, hsub, hk, hc, hn⟩ :=
    MillerTheory.exists_local_subcontinuum isClosed_univ isPreconnected_univ
      (fun h ↦ not_subsingleton T (Set.subsingleton_of_univ_subsingleton h)) (mem_univ a) hu
  obtain ⟨b, hb, hba⟩ : ∃ b ∈ D, b ≠ a := by
    by_contra! he
    exact hn fun x hx y hy ↦ (he x hx).trans (he y hy).symm
  refine ⟨F '' D, image_subset_iff.mpr (hsub.trans inter_subset_right), hk.image hf,
    (show IsConnected D from ⟨⟨a, had⟩, hc⟩).image _ hf.continuousOn,
    ⟨a, had, hfa⟩, F b, mem_image_of_mem _ hb, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact hm b hba x

/-- From small perturbations avoiding a closed set one obtains a
connected family of maps all avoiding the set. Adjoining the identity
to this family makes it compact. -/
theorem SmallPseudoAvoidance.connected_family (h : SmallPseudoAvoidance S)
    (hs : IsClosed S) : ∃ P : Set C(X, X), (∀ f ∈ P, range f ⊆ Sᶜ) ∧ IsConnected P ∧
      ContinuousMap.id X ∈ closure P ∧ IsCompact (insert (ContinuousMap.id X) P) := by
  let A := {f : C(X, X) | range f ⊆ Sᶜ}
  have ho : IsOpen A := ContinuousMap.isOpen_setOfPred_range_subset hs.isOpen_compl
  let μ (p : C(X, X) × C(X, X)) := p.1.comp p.2
  have hm : Continuous μ := ContinuousMap.continuous_comp'.comp continuous_swap
  have hi (f : C(X, X)) (hf : f ∈ A) (g : C(X, X)) : μ (f, g) ∈ A := by
    rintro _ ⟨x, rfl⟩
    exact hf ⟨g x, rfl⟩
  obtain ⟨P, hp, hP⟩ := connected_right_ideal μ (ContinuousMap.id X) hm
    (fun _ ↦ rfl) (fun _ ↦ rfl) ho hi (by
      intro V hv
      obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hv
      obtain ⟨K, hk, hkc, hc, he, f, hf, hm⟩ := h ε hε
      exact ⟨K, hk.trans hsub, hkc, hc, he, f, hf, hm⟩)
  exact ⟨P, fun _ hf ↦ hp hf, hP⟩

/-- The connected family of maps avoiding a nonempty set gives the
parameter space on adjoining the identity. -/
theorem PseudoAvoids.of_connected_family (hn : S.Nonempty) {P : Set C(X, X)}
    (hp : ∀ f ∈ P, range f ⊆ Sᶜ) (hc : IsConnected P)
    (he : ContinuousMap.id X ∈ closure P) (hk : IsCompact (insert (ContinuousMap.id X) P)) :
    PseudoAvoids S := by
  let e := ContinuousMap.id X
  let T := insert e P
  have hT : IsConnected T := hc.subset_closure (subset_insert _ _) (insert_subset he subset_closure)
  have hnT : T.Nontrivial := by
    obtain ⟨x, hx⟩ := hn
    obtain ⟨f, hf⟩ := hc.nonempty
    refine ⟨f, mem_insert_of_mem _ hf, e, mem_insert _ _, ?_⟩
    rintro rfl
    exact hp _ hf (mem_range_self x) hx
  refine ⟨T, inferInstance, ⟨e, mem_insert _ _⟩, fun p ↦ p.2.val p.1,
    isCompact_iff_compactSpace.mp hk, isConnected_iff_connectedSpace.mp hT, hnT.coe_sort,
    (continuous_subtypeVal.comp continuous_snd).eval continuous_fst, fun _ ↦ rfl, ?_⟩
  intro t ht x
  have htp : t.val ∈ P := t.property.resolve_left fun he ↦ ht (Subtype.ext he)
  exact hp _ htp (mem_range_self x)

/-- Small connected perturbations suffice to avoid a nonempty closed
set at every parameter except the initial one. -/
theorem SmallPseudoAvoidance.pseudoAvoids (h : SmallPseudoAvoidance S)
    (hs : IsClosed S) (hn : S.Nonempty) : PseudoAvoids S := by
  obtain ⟨P, hp, hc, he, hk⟩ := h.connected_family hs
  exact PseudoAvoids.of_connected_family hn hp hc he hk

/-- A compact metric space admits a pseudo-deformation off a given
nonempty closed set precisely when it admits arbitrarily small connected
perturbations of the identity off that set. -/
theorem pseudoAvoids_iff_small (hs : IsClosed S) (hn : S.Nonempty) :
    PseudoAvoids S ↔ SmallPseudoAvoidance S :=
  ⟨PseudoAvoids.small, fun h ↦ h.pseudoAvoids hs hn⟩

end TopologyByExample.UnstablePoint
