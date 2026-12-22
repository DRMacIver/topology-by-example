/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableExtension.Algebra
import all TopologyByExample.Spaces.SeparableExtension.Algebra

/-!
# Separation, simple connectivity and compact neighbourhoods in the extension

Loops in the strongly connected extension lift to the finer topology.
For compact neighbourhoods, the added points can all be covered by a
single open set containing the chosen point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SeparableExtension

open Point

variable {X : Type} [TopologicalSpace X] (o : X)

private def patch (fine : Bool) (U : Set X) : Set (Point o fine) :=
  {p | match p with
    | old a => a ∈ U
    | extra _ => True}

private theorem open_patch (fine : Bool) {U : Set X} (h : IsOpen U) :
    IsOpen (patch o fine U) := by
  refine ⟨h, fun _ _ ↦ trivial, fun _ _ _ ↦ ?_⟩
  exact countable_empty.mono fun _ h ↦ h trivial

/-- Adjoining all extra points extends each original open set. -/
theorem t0 [T0Space X] (fine : Bool) : T0Space (Point o fine) := by
  refine (t0Space_iff_inseparable _).mpr fun x y h ↦ ?_
  have eq (s : Set (Point o fine)) (ho : IsOpen s) :=
    inseparable_iff_forall_isOpen.mp h s ho
  cases x with
  | extra t => exact (show y = extra t from (eq _ (open_extra t)).mp rfl).symm
  | old x =>
    cases y with
    | extra t => exact (eq _ (open_extra t)).mpr rfl
    | old y =>
      apply congrArg old
      apply (t0Space_iff_inseparable X).mp inferInstance
      refine inseparable_iff_forall_isOpen.mpr fun U hu ↦ ?_
      exact eq _ (open_patch o fine hu)

/-- An irreducible closed set meeting the added points has an isolated generic
point. Otherwise irreducibility is tested in the Hausdorff subspace. -/
theorem quasiSober [T2Space X] (fine : Bool) : QuasiSober (Point o fine) := by
  constructor
  intro F hi hc
  by_cases h : ∃ r, extra r ∈ F
  · obtain ⟨r, hr⟩ := h
    refine ⟨extra r, (isGenericPoint_iff_forall_closed hc hr).mpr ?_⟩
    intro T ht he z hz
    by_contra hn
    obtain ⟨w, _, hw, hw'⟩ := hi.2 _ _ (open_extra r) ht.isOpen_compl
      ⟨_, hr, rfl⟩ ⟨_, hz, hn⟩
    exact hw' ((show w = extra r from hw).symm ▸ he)
  have sub (z : Point o fine) (hz : z ∈ F) : ∃ x, old x = z := by
    cases z with
    | old x => exact ⟨x, rfl⟩
    | extra r => exact (h ⟨r, hz⟩).elim
  obtain ⟨z, hz⟩ := hi.nonempty
  obtain ⟨x, rfl⟩ := sub z hz
  refine ⟨old x, (isGenericPoint_iff_forall_closed hc hz).mpr ?_⟩
  intro T _ hx y hy
  obtain ⟨b, rfl⟩ := sub y hy
  by_cases e : x = b
  · exact e ▸ hx
  obtain ⟨A, B, ha, hb, hxa, hbb, hd⟩ := t2_separation e
  obtain ⟨w, hw, wa, wb⟩ := hi.2 _ _ (open_patch o fine ha) (open_patch o fine hb)
    ⟨_, hz, hxa⟩ ⟨_, hy, hbb⟩
  obtain ⟨a, rfl⟩ := sub w hw
  exact (disjoint_left.mp hd (show a ∈ A from wa) wb).elim

/-- Simple connectivity passes to the strongly connected extension. -/
theorem simplyConnected (h : SimplyConnectedSpace X) : SimplyConnectedSpace (Point o false) := by
  have : SimplyConnectedSpace (Point o true) := (equiv o).simplyConnectedSpace_iff.mp h
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨(forget o).surjective.pathConnectedSpace (continuous_forget o), ?_⟩
  intro y
  obtain ⟨x, rfl⟩ := (forget o).surjective y
  have : Subsingleton (FundamentalGroup (Point o false) (forget o x)) :=
    (bijective o x).surjective.subsingleton
  intro p
  have hp : FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk p) = 1 :=
    Subsingleton.elim _ _
  exact Path.Homotopic.Quotient.eq.mp (congrArg CategoryTheory.End.asHom hp)

private theorem compact_extras :
    IsCompact (insert (old o) (range extra) : Set (Point o false)) := by
  refine isCompact_of_finite_subcover fun U hu hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  rcases hy with rfl | ⟨t, rfl⟩
  · exact hi
  · exact (show Good _ from hu i).2.1 hi t

/-- A single compact set supplements a countable compact cover of the old points. -/
theorem sigmaCompact [SigmaCompactSpace X] : SigmaCompactSpace (Point o false) := by
  have hc : Continuous (old : X → Point o false) :=
    continuous_def.mpr fun _ hu ↦ (show Good _ from hu).1
  have he : old '' (univ : Set X) ∪ (insert (old o) (range extra) : Set (Point o false)) =
      univ := by
    refine eq_univ_of_forall ?_
    rintro (x | t)
    · exact Or.inl (mem_image_of_mem _ trivial)
    · exact Or.inr (Or.inr (mem_range_self t))
  obtain ⟨s, hs, h⟩ := isSigmaCompact_univ.image hc
  refine ⟨fun n ↦ s n ∪ insert (old o) (range extra),
    fun n ↦ (hs n).union (compact_extras o), ?_⟩
  rw [← iUnion_union, h, he]

/-- A compact neighbourhood in the original space can be enlarged by the
chosen point and all added points. -/
theorem weaklyLocallyCompact (h : WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace (Point o false) := by
  constructor
  rintro (x | t)
  · obtain ⟨K, hk, hx⟩ := h.exists_compact_mem_nhds x
    have hc : Continuous (old : X → Point o false) :=
      continuous_def.mpr fun _ hu ↦ (show Good _ from hu).1
    refine ⟨_, (hk.image hc).union (compact_extras o), ?_⟩
    obtain ⟨U, hu, ho, hxu⟩ := mem_nhds_iff.mp hx
    let V : Set (Point o false) := old '' U ∪ range extra
    have hv : IsOpen V := by
      change Good V
      refine ⟨?_, fun _ t ↦ .inr (mem_range_self t), fun _ _ _ ↦ ?_⟩
      · rwa [show old ⁻¹' V = U by ext; simp [V]]
      · rw [show extra ⁻¹' Vᶜ = ∅ by ext; simp [V]]
        exact countable_empty
    exact Filter.mem_of_superset (hv.mem_nhds (.inl (mem_image_of_mem old hxu)))
      (union_subset_union (image_mono hu) (subset_insert _ _))
  · exact ⟨_, isCompact_singleton, (open_extra t).mem_nhds rfl⟩

end TopologyByExample.SeparableExtension
