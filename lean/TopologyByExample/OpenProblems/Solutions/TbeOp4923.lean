/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# TBE-OP-4923: a countable dispersion set in an arcless continuum

We prove `disproved : ¬ ImplicationPolishTotallyPathDiscCountableDispersionPunctiform`, with the
library's arcless sine-insertion continuum as witness: it is a nondegenerate compact metrizable
connected space with no nonconstant paths, so it is not punctiform. It has a countable dispersion
set. At each stage of the inverse system a countable set of unselected points separates every
connected set, first in the interval by a countable dense set of values and then inside each
inserted interval by a countable dense set of heights; unselected points have unique threads in
the inverse limit, so the union of these sets pulls back to a countable dispersion set.

The dispersion-set argument for the library's continuum, and its Lean proof, were written by
OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4923

open SineInsertion SineInsertionConstruction

private theorem real_cuts {X : Type*} [TopologicalSpace X] (F : Set X) (f : C(X, ℝ))
    (hi : InjOn f F) {A : Set X} (hA : A.Countable) :
    ∃ B : Set X, B.Countable ∧ B ⊆ Aᶜ ∧ IsTotallyDisconnected (F \ B) := by
  obtain ⟨T, hT, hTc, hTd⟩ :=
    ((hA.image f).dense_compl ℝ).exists_countable_dense_subset
  refine ⟨F ∩ f ⁻¹' T, ?_, ?_, ?_⟩
  · exact (show MapsTo f (F ∩ f ⁻¹' T) T from fun _ h ↦ h.2).countable_of_injOn
      (hi.mono inter_subset_left) hTc
  · exact fun x hx ha ↦ hT hx.2 (mem_image_of_mem f ha)
  · intro S hS hc x hx y hy
    have hno {a b : X} (ha : a ∈ S) (hb : b ∈ S) (hlt : f a < f b) : False := by
      obtain ⟨r, hr, har, hrb⟩ := hTd.exists_between hlt
      obtain ⟨z, hz, rfl⟩ := (hc.image f f.continuous.continuousOn).Icc_subset
        (mem_image_of_mem f ha) (mem_image_of_mem f hb) ⟨har.le, hrb.le⟩
      exact (hS hz).2 ⟨(hS hz).1, hr⟩
    exact hi (hS hx).1 (hS hy).1 <| le_antisymm
      (le_of_not_gt (hno hy hx)) (le_of_not_gt (hno hx hy))

private theorem unique_off_selected {X : Type*} [MetricSpace X] {D : Set X}
    {x y : Simultaneous D} (hx : simultaneousProjection D x ∉ D)
    (he : simultaneousProjection D x = simultaneousProjection D y) : x = y := by
  have hsub : (simultaneousProjection D ⁻¹' {simultaneousProjection D x}).Subsingleton := by
    rw [simultaneousFiber_eq_singleton D hx]
    exact subsingleton_singleton
  exact hsub (show x ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D x} from rfl)
    (show y ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D x} from he.symm)

private theorem selected_projects (n : ℕ) {x : (stage (n + 1)).carrier}
    (hx : x ∈ (stage (n + 1)).selected) : bonding n x ∈ (stage n).selected := by
  obtain ⟨d, t, _, rfl⟩ := mem_iUnion.mp hx
  exact d.property

private abbrev coord (n : ℕ) : C(Space, (stage n).carrier) :=
  SequentialInverseLimit.projection (X := fun n ↦ (stage n).carrier) bonding n

private theorem unique_thread {x y : Space} {n : ℕ} (hx : x.val n ∉ (stage n).selected)
    (he : x.val n = y.val n) : x = y := by
  have hup (m : ℕ) (hm : n ≤ m) : x.val m ∉ (stage m).selected ∧ x.val m = y.val m := by
    induction m, hm using Nat.le_induction with
    | base => exact ⟨hx, he⟩
    | succ m _ ih =>
      refine ⟨fun h ↦ ih.1 (x.property m ▸ selected_projects m h), ?_⟩
      apply unique_off_selected (D := (stage m).selected)
      · exact fun h ↦ ih.1 (x.property m ▸ h)
      · exact (x.property m).trans (ih.2.trans (y.property m).symm)
  have hdown (i k : ℕ) (h : x.val (i + k) = y.val (i + k)) : x.val i = y.val i := by
    induction k with
    | zero => exact h
    | succ k ih =>
      exact ih <| (x.property (i + k)).symm.trans
        ((congrArg (bonding (i + k)) h).trans (y.property (i + k)))
  apply Subtype.ext
  funext i
  rcases le_total n i with hi | hi
  · exact (hup i hi).2
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
    exact hdown i k he

private theorem stage_cuts (n : ℕ) :
    ∃ B : Set (stage n).carrier, B.Countable ∧ B ⊆ (stage n).selectedᶜ ∧
      IsTotallyDisconnected Bᶜ := by
  induction n with
  | zero =>
    obtain ⟨B, hBc, hB, hTd⟩ := real_cuts (X := unitInterval) univ
      ⟨Subtype.val, continuous_subtypeVal⟩ Subtype.val_injective.injOn (stage 0).countable
    refine ⟨B, hBc, hB, ?_⟩
    change IsTotallyDisconnected ((B : Set unitInterval)ᶜ)
    rw [Set.compl_eq_univ_sdiff]
    exact hTd
  | succ n ih =>
    obtain ⟨B, hBc, hB, hTd⟩ := ih
    let D := (stage n).selected
    let : Countable D := (stage n).countable.to_subtype
    let F (d : D) : Set (stage (n + 1)).carrier := bonding n ⁻¹' {d.val}
    let H (d : D) : C((stage (n + 1)).carrier, ℝ) :=
      ⟨fun z ↦ (z.val.2 d).val, continuous_subtypeVal.comp ((continuous_apply d).comp
        (continuous_snd.comp continuous_subtypeVal))⟩
    have hinj (d : D) : InjOn (H d) (F d) :=
      fun _ ha _ hb ↦ eq_of_selected_projection D ha hb
    choose E hEc hE hEt using fun d ↦ real_cuts (F d) (H d) (hinj d) (stage (n + 1)).countable
    let T := bonding n ⁻¹' B ∪ ⋃ d, E d
    refine ⟨T, ?_, ?_, ?_⟩
    · exact (hBc.preimage_of_injOn fun _ ha _ _ he ↦ unique_off_selected (hB ha) he).union
        (countable_iUnion hEc)
    · rintro z (hz | hz) hs
      · exact hB hz (selected_projects n hs)
      · obtain ⟨d, hd⟩ := mem_iUnion.mp hz
        exact hE d hd hs
    · intro S hS hc x hx y hy
      have hsingle := hTd (bonding n '' S)
        (show bonding n '' S ⊆ Bᶜ by
          rintro _ ⟨z, hz, rfl⟩ h
          exact hS hz (Or.inl h))
        (hc.image _ (bonding n).continuous.continuousOn)
      have hsame {z} (hz : z ∈ S) : bonding n z = bonding n x :=
        hsingle (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
      by_cases hsel : bonding n x ∈ D
      · let d : D := ⟨_, hsel⟩
        exact hEt d S (fun z hz ↦ ⟨hsame hz, fun he ↦
          hS hz (Or.inr (mem_iUnion.mpr ⟨d, he⟩))⟩) hc hx hy
      · exact unique_off_selected hsel (hsame hy).symm

private theorem dispersion : HasCountableDispersionSet Space := by
  choose B hBc hB hTd using stage_cuts
  refine ⟨⋃ n, coord n ⁻¹' B n, countable_iUnion fun n ↦
    (hBc n).preimage_of_injOn (fun _ ha _ _ he ↦ unique_thread (hB n ha) he), ?_⟩
  intro S hS hc x hx y hy
  apply Subtype.ext
  funext n
  apply hTd n (coord n '' S) _ (hc.image _ (coord n).continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  rintro _ ⟨z, hz, rfl⟩ h
  exact hS hz (mem_iUnion.mpr ⟨n, h⟩)

/-- The arcless sine-insertion continuum disproves the punctiformity implication. -/
theorem disproved : ¬ FrontierMined.ImplicationPolishTotallyPathDiscCountableDispersionPunctiform :=
  fun h ↦ by
    let := metrizableSpaceMetric Space
    have hp := h Space inferInstance inferInstance inferInstance dispersion
    exact not_subsingleton Space ⟨fun a b ↦ hp.out univ isCompact_univ isPreconnected_univ
      (mem_univ a) (mem_univ b)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4923
