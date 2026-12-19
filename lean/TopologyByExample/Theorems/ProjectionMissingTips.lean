/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanGroupArms
public import TopologyByExample.Theorems.ProjectionFanSize
import Mathlib.Topology.Separation.Connected

/-!
# Stars with one missing tip per arm

A neighbourhood of the centre contains all but the tip on cofinitely
many arms. The tips form a closed discrete set. Every closed neighbourhood
of the centre contains cofinitely many tips, which precludes regularity
and compact neighbourhoods there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.IndependentProjection.Missing

open Fan Fan.Space

/-- The marked set on an arm omits only the specified endpoint. -/
abbrev Star (ι : Type) {X : Type} (o d : X) := Space (cofinite : Filter ι) {d}ᶜ o

/-- A two-sphere attached at the centre. -/
abbrev WithSphere (ι : Type) {X : Type} (o d : X) (s : Tag.S) :=
  Fan.Tagged (cofinite : Filter ι) {d}ᶜ o s

variable {ι X : Type} {o d : X}

/-- The point omitted on the given arm. -/
@[expose] def tip (o d : X) (i : ι) : Star ι o d := arm i d

theorem tip_inj (hd : d ≠ o) : Function.Injective (tip o d : ι → Star ι o d) :=
  fun _ _ h ↦ (arm_inj hd h).1

theorem hub_not_tip (hd : d ≠ o) : hub ∉ range (tip o d : ι → Star ι o d) := by
  rintro ⟨i, he⟩
  simp [tip, arm_ne _ hd] at he

variable [TopologicalSpace X] [T1Space X]

theorem tips_closed (hd : d ≠ o) : IsClosed (range (tip o d : ι → Star ι o d)) := by
  rw [← isOpen_compl_iff]
  have h (i : ι) : (arm i : X → Star ι o d) ⁻¹' (range (tip o d))ᶜ = {d}ᶜ := by
    ext x
    exact not_congr ⟨fun ⟨_, he⟩ ↦ (arm_inj hd he).2.symm,
      fun he ↦ ⟨i, congrArg (arm i) (show x = d from he).symm⟩⟩
  have sub (i : ι) : MapsTo (arm i) {d}ᶜ (range (tip o d))ᶜ := (h i).ge
  refine ⟨fun i ↦ by rw [h]; exact isOpen_compl_singleton, fun _ ↦ ?_⟩
  exact ⟨⟨_, isOpen_compl_singleton.mem_nhds hd.symm, sub⟩, Eventually.of_forall sub⟩

theorem tips_discrete (hd : d ≠ o) : IsDiscrete (range (tip o d : ι → Star ι o d)) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨i, rfl⟩
  refine ⟨_, open_punctured_arm i, ?_⟩
  ext z
  constructor
  · rintro ⟨⟨y, he⟩, j, rfl⟩
    rw [tip, arm_ne _ hd] at he
    exact congrArg (tip o d) (pt.inj he).1.symm
  rintro rfl
  exact ⟨⟨⟨d, hd⟩, (arm_ne _ hd).symm⟩, mem_range_self i⟩

theorem finite_tips (hd : d ≠ o) {K : Set (Star ι o d)} (hk : IsCompact K) :
    {i | tip o d i ∈ K}.Finite := by
  have h := finite_arms (hk.inter_right (tips_closed hd)) (fun hh ↦ hub_not_tip hd hh.2)
  refine h.subset fun i hi ↦ ⟨⟨d, hd⟩, ?_⟩
  rw [← arm_ne _ hd]
  exact ⟨hi, mem_range_self i⟩

variable [Nontrivial X] [ConnectedSpace X]

theorem closed_nhds {K : Set (Star ι o d)} (hk : IsClosed K) (hn : K ∈ 𝓝 hub) :
    ∀ᶠ i in cofinite, tip o d i ∈ K := by
  obtain ⟨U, hs, hu, hh⟩ := mem_nhds_iff.mp hn
  filter_upwards [(hu.2 hh).2] with i hi
  exact (dense_compl_singleton d).closure_eq.ge (mem_univ d) |>
    fun h ↦ (closure_minimal (show {d}ᶜ ⊆ (arm i ⁻¹' K) from fun _ hx ↦ hs (hi hx))
      (hk.preimage (continuous_arm i))) h

variable [Infinite ι]

theorem not_regular (hd : d ≠ o) : ¬ RegularSpace (Star ι o d) := by
  intro _
  obtain ⟨K, hn, hk, hs⟩ := exists_mem_nhds_isClosed_subset
    (X := Star ι o d) ((tips_closed hd).isOpen_compl.mem_nhds (hub_not_tip hd))
  obtain ⟨i, hi⟩ := (closed_nhds hk hn).exists
  exact hs hi (mem_range_self i)

variable [CompactSpace X] [T2Space X]

theorem fix_hub (hd : d ≠ o) (e : Star ι o d ≃ₜ Star ι o d) : e hub = hub := by
  have : T2Space (Star ι o d) := hausdorff le_rfl
  cases he : e hub with
  | hub => rfl
  | pt i y =>
    have hk := isCompact_range (e.symm.continuous.comp (continuous_arm i))
    have hn : range (e.symm ∘ arm i) ∈ 𝓝 hub := by
      refine mem_of_superset (e.continuous.continuousAt.preimage_mem_nhds
        ((open_punctured_arm i).mem_nhds ⟨y, he.symm⟩)) ?_
      rintro z ⟨t, ht⟩
      exact ⟨t.val, by simp [arm_ne i t.prop, ht]⟩
    obtain ⟨j, hj, hn⟩ := ((closed_nhds hk.isClosed hn).and
      (finite_tips hd hk).eventually_cofinite_notMem).exists
    exact (hn hj).elim

end TopologyByExample.IndependentProjection.Missing
