/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NarrowRefinement.Records

/-!
# A small family controlling a real function on an ω-narrow group

Use one family of boxes for each member of a countable basis of the real line.
Intersecting the wrong inverse image would mean intersecting one such box, and
the closure property of the chosen neighborhood family prevents this.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NarrowRefinement

open TopologicalSpace

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Local control of a function by translates from A. -/
def Controls (A : Set (N G)) (f : G → ℝ) : Prop :=
  ∀ x W, IsOpen W → f x ∈ W → ∃ V ∈ A, ∀ u ∈ V.val, f (x * u) ∈ W

theorem control (h : IsOmegaNarrowGroup G) {f : G → ℝ} (hf : Continuous f) :
    ∃ A : Set (N G), #A ≤ 𝔠 ∧ Prepared h A ∧ Controls A f := by
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis ℝ
  choose S hs hs' using fun U : B ↦ seed h (f ⁻¹' U.val)
  have hS : #(⋃ i, S i) ≤ 𝔠 :=
    (mk_iUnion_le _).trans ((mul_le_mul' ((le_aleph0_iff_set_countable.mpr hb).trans
      aleph0_le_continuum) (ciSup_le' hs)).trans (mul_eq_self aleph0_le_continuum).le)
  obtain ⟨A, ha, hcard, hp⟩ := prepared h hS
  refine ⟨A, hcard, hp, fun x W hW hx ↦ ?_⟩
  obtain ⟨K, hk, hc, hkw⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hx)
  let U : N G := ⟨(fun g ↦ f (x * g)) ⁻¹' interior K,
    isOpen_interior.preimage (by fun_prop), by simpa using mem_interior_iff_mem_nhds.mpr hk⟩
  obtain ⟨V, hv, hv'⟩ := hp.dense U
  refine ⟨V, hv, fun y hy ↦ hkw ?_⟩
  by_contra hbad
  obtain ⟨O, ho, hyo, hok⟩ := hB.mem_nhds_iff.mp (hc.isOpen_compl.mem_nhds hbad)
  let T := (fun g ↦ x * g) '' V.val ∩ f ⁻¹' O
  have ht : IsOpen T :=
    (isOpenMap_mul_left x _ V.property.1).inter ((hB.isOpen ho).preimage hf)
  obtain ⟨z, ⟨⟨v, hvm, rfl⟩, _⟩, P, hP, hm⟩ := hs' ⟨O, ho⟩ T ht inter_subset_right
    ⟨x * y, ⟨y, hy, rfl⟩, hyo⟩
  obtain ⟨p, hpm, hpu⟩ := hv' v hvm P (ha (mem_iUnion.mpr ⟨_, hP⟩))
  have hpk : f (x * v * p) ∈ K := by
    rw [mul_assoc]
    exact interior_subset (show f (x * (v * p)) ∈ interior K from hpu)
  exact hok (hm p hpm) hpk

variable {h : IsOmegaNarrowGroup G} {A : Set (N G)}

/-- The chosen neighborhoods form a basis at the identity for a group topology. -/
@[instance_reducible] def Prepared.basis (ha : Prepared h A) : GroupFilterBasis G where
  sets := Subtype.val '' A
  nonempty := ⟨_, mem_image_of_mem _ ha.full⟩
  inter_sets := by
    rintro _ _ ⟨U, hu, rfl⟩ ⟨V, hv, rfl⟩
    exact ⟨_, mem_image_of_mem _ (ha.inter hu hv), Subset.rfl⟩
  one' := by
    rintro _ ⟨U, _, rfl⟩
    exact U.property.2
  mul' := by
    rintro _ ⟨U, hu, rfl⟩
    refine ⟨_, mem_image_of_mem _ (ha.shrink hu), ?_⟩
    rintro _ ⟨_, hx, _, hy, rfl⟩
    exact mul_small hx hy
  inv' := by
    rintro _ ⟨U, hu, rfl⟩
    exact ⟨_, mem_image_of_mem _ (ha.shrink hu), fun _ hx ↦ small_subset _ (inv_small hx)⟩
  conj' := by
    rintro g _ ⟨U, hu, rfl⟩
    obtain ⟨n, hn⟩ := conjugate h U g
    exact ⟨_, mem_image_of_mem _ (ha.conj hu n), fun _ hx ↦ hn _ hx⟩

theorem Prepared.coarser (ha : Prepared h A) :
    ‹TopologicalSpace G› ≤ ha.basis.topology := by
  refine le_of_nhds_le_nhds fun x ↦ (ha.basis.nhds_hasBasis x).ge_iff.mpr ?_
  rintro _ ⟨U, _, rfl⟩
  exact (isOpenMap_mul_left x _ U.property.1).mem_nhds
    ⟨1, U.property.2, mul_one x⟩

theorem Prepared.retain (ha : Prepared h A) {f : G → ℝ} (hc : Controls A f) :
    Continuous[ha.basis.topology, _] f := by
  refine @continuous_iff_continuousAt G ℝ ha.basis.topology _ f |>.mpr ?_
  intro x
  refine tendsto_nhds.mpr fun U ho hx ↦ ?_
  obtain ⟨V, hv, hV⟩ := hc x U ho hx
  refine (ha.basis.nhds_hasBasis x).mem_iff.mpr ⟨_, mem_image_of_mem _ hv, ?_⟩
  rintro _ ⟨v, hvm, rfl⟩
  exact hV _ hvm

end TopologyByExample.OpenProblems.Resolved.NarrowRefinement
