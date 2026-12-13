/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues

/-!
# Local separation near exceptional points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter OnePoint

namespace TopologyByExample.LocallyHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

/-- Deleting one of the two exceptional points gives a Hausdorff neighbourhood. -/
theorem two [T1Space X] (p q : X) (h : ∀ x : X, x ≠ p → x ≠ q → IsOpen ({x} : Set X)) :
    LocallyHausdorffSpace X := by
  have aux (U : Set X) (a : X) (ha : a ∈ U)
      (hu : ∀ x ∈ U, x ≠ a → IsOpen ({x} : Set X)) : T2Space U := by
    have : CompletelyNormalSpace U := by
      apply completelyNormalSpace_of_forall_ne_isOpen_singleton ⟨a, ha⟩
      intro x hx
      have ho := (hu x x.property (fun e ↦ hx (Subtype.ext e))).preimage
        (continuous_subtypeVal (p := (· ∈ U)))
      rwa [show (Subtype.val ⁻¹' {x.val} : Set U) = {x} from
        Set.ext fun _ ↦ Subtype.val_injective.eq_iff] at ho
    infer_instance
  by_cases he : p = q
  · subst q
    have : CompletelyNormalSpace X :=
      completelyNormalSpace_of_forall_ne_isOpen_singleton p fun x hx ↦ h x hx hx
    exact of_t2
  constructor
  intro x
  by_cases hx : x = q
  · subst x
    exact ⟨{p}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm he),
      aux _ q (Ne.symm he) fun y hy hn ↦ h y hy hn⟩
  exact ⟨{q}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds hx,
    aux _ p he fun y hy hn ↦ h y hn hy⟩

/-- Only the original exceptional point and infinity can fail to be isolated. -/
theorem opc (_ : T1Space X) (_ : AlmostDiscreteSpace X) : LocallyHausdorffSpace (OnePoint X) := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  apply two (p : OnePoint X) ∞
  intro x hx hi
  induction x using OnePoint.rec with
  | infty => exact (hi rfl).elim
  | coe x =>
    simpa using isOpen_image_coe.mpr (hp x (fun he ↦ hx (by rw [he])))

omit [TopologicalSpace X] in
/-- The exceptional pair consists of the two points at infinity. -/
theorem modified : LocallyHausdorffSpace (ModifiedFort X) := by
  apply two (ModifiedFort.infty false) (ModifiedFort.infty true)
  intro x hx hy
  cases x with
  | coe y => exact ModifiedFort.isOpen_singleton_some y
  | infty b => cases b <;> contradiction

private theorem open_chart [h : LocallyHausdorffSpace X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ T2Space U := by
  obtain ⟨s, hs, ht⟩ := h.out x
  exact ⟨interior s, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs,
    (IsEmbedding.inclusion interior_subset).t2Space⟩

private theorem separate {U : Set X} (ho : IsOpen U) [T2Space U] {x y : X}
    (hx : x ∈ U) (hy : y ∈ U) (hn : x ≠ y) : Disjoint (𝓝 x) (𝓝 y) := by
  have h := disjoint_nhds_nhds.mpr (show (⟨x, hx⟩ : U) ≠ ⟨y, hy⟩ from
    fun he ↦ hn (congrArg Subtype.val he))
  rw [← ho.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨x, hx⟩,
    ← ho.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨y, hy⟩]
  exact (disjoint_map Subtype.val_injective).mpr h

/-- A point with only dense neighbourhoods prevents local Hausdorffness. -/
theorem dense [Nontrivial X] {x : X} (hd : ∀ U ∈ 𝓝 x, Dense U) :
    ¬LocallyHausdorffSpace X := by
  intro h
  have := t1 (X := X)
  obtain ⟨U, ho, hx, ht⟩ := open_chart x
  obtain ⟨y, hy, hn⟩ := (hd U (ho.mem_nhds hx)).inter_open_nonempty _
    (isClosed_singleton (x := x)).isOpen_compl (nonempty_compl.mpr (singleton_ne_univ x))
  obtain ⟨V, hv, W, hw, hdis⟩ := Filter.disjoint_iff.mp (separate ho hx hn (Ne.symm hy))
  obtain ⟨z, hz, hz'⟩ := (hd V hv).inter_open_nonempty _ isOpen_interior
    ⟨y, mem_interior_iff_mem_nhds.mpr hw⟩
  exact disjoint_left.mp hdis hz' (interior_subset hz)

/-- All neighbourhoods at infinity are dense. -/
theorem rationals : ¬LocallyHausdorffSpace (OnePoint ℚ) :=
  dense fun _ ↦ OpcRationals.dense_of_mem_nhds_infty

/-- Removing a countable set leaves a dense set of reals. -/
theorem reals : ¬LocallyHausdorffSpace RealsCocountablePoint := by
  have : Nontrivial RealsCocountablePoint := ⟨⟨_, _, RealsCocountablePoint.ofReal_ne_infty 0⟩⟩
  exact dense fun _ ↦ RealsCocountablePoint.dense_of_mem_nhds_infty

open ConvergingSequenceNonHausdorff in
/-- Every neighbourhood of the last point contains a whole non-Hausdorff copy. -/
theorem sequence : ¬LocallyHausdorffSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  intro h
  obtain ⟨U, hU, hT⟩ := h.out ∞
  obtain ⟨n, _, hn⟩ := ConvergingSequenceNonHausdorff.hasBasis_nhds_infty.mem_iff.mp hU
  let f : OnePoint SequentialFan → U := fun x ↦ ⟨incl n x, hn (coe_mem_tail.mpr le_rfl)⟩
  have hc : Continuous f := (continuous_incl n).subtype_mk _
  have hi : Function.Injective f := fun _ _ e ↦ incl_injective n (congrArg Subtype.val e)
  have : T2Space (OnePoint SequentialFan) := T2Space.of_injective_continuous hi hc
  exact DomainTheorySeedValues.opcSequentialFan_not_locallyCompactSpace inferInstance

open CofiniteLeftRayOmegaOne in
/-- A countable increasing sequence of infinite ordinals has an upper bound. -/
theorem left : ¬LocallyHausdorffSpace CofiniteLeftRayOmegaOne := by
  intro h
  obtain ⟨a, ha⟩ := exists_forall_nat_lt
  let f (n : ℕ) := Order.succ^[n] a
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ by
    simp only [f, Function.iterate_succ_apply']
    exact Order.lt_succ _
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨U, ho, hu, ht⟩ := open_chart (show CofiniteLeftRayOmegaOne from b)
  obtain ⟨F, hF, _, hFU⟩ := CofiniteLeftRayOmegaOne.mem_nhds_iff.mp (ho.mem_nhds hu)
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := ((infinite_range_of_injective hf.injective).sdiff hF).nonempty
  have hl : f n < b := (hf n.lt_succ_self).trans_le (hb (mem_range_self _))
  have hn' (m : ℕ) : nat m < f n := (ha m).trans_le (hf.monotone n.zero_le)
  exact not_disjoint_nhds hn' (fun m ↦ (hn' m).trans hl)
    (separate ho (hFU ⟨hl.le, hn⟩) hu hl.ne)

end TopologyByExample.LocallyHausdorffSpace
