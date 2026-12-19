/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpReznichenko

/-!
# Groupable subcovers from the Reznichenko property

A fixed function per open set encodes the cover. Disjoint selections of functions
pull back to disjoint selections of open sets even if the encoding has repetitions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open SelectionPrinciples Function

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open ω-cover with one assigned function per member admits a groupable
ω-subcover if the functions take a common value off their members and hit a
different common value on arbitrary finite sets. -/
theorem groupable_of_reznichenko [T1Space Y] {a b : Y} (hab : a ≠ b)
    (h : ReznichenkoSpace (PointwiseFunctionSpace X Y)) {U : Set (Set X)}
    (hu : U ∈ omegaCovers X) (g : U → PointwiseFunctionSpace X Y)
    (hoff : ∀ u : U, ∀ x ∉ u.val, (g u).toFun x = b)
    (hon : ∀ s : Finset X, ∃ u : U, ∀ x ∈ s, (g u).toFun x = a) :
    ∃ V ⊆ U, OmegaGroupable V := by
  classical
  let f : PointwiseFunctionSpace X Y := ⟨ContinuousMap.const X a⟩
  have hc : f ∈ closure (range g) := by
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨s, V, hv, hs⟩ := exists_finset_nhds hw
    obtain ⟨u, he⟩ := hon s
    refine ⟨_, hs (g u) (fun x hx ↦ ?_), mem_range_self u⟩
    rw [he x hx]
    exact mem_of_mem_nhds (hv x)
  have hn : f ∉ range g := by
    rintro ⟨u, he⟩
    apply hu.1.not_univ
    have ht : u.val = univ := eq_univ_of_forall fun x ↦ by_contra fun hx ↦
      hab (show f.toFun x = b from he ▸ hoff u x hx)
    exact ht ▸ u.property
  obtain ⟨B, hb, hd, he⟩ := ReznichenkoSpace.iff_sets.mp h _ _ hc hn
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he univ isOpen_univ (mem_univ _))
  have : Nonempty U := hu.1.nonempty.to_subtype
  let t (p : PointwiseFunctionSpace X Y) := (invFun g p).val
  have hrep {n} {p} (hm : p ∈ B n) : g (invFun g p) = p := invFun_eq ((hb n).2 hm)
  refine omegaGroupable_of_blocks hu (fun n ↦ t '' B (N + n))
    (fun n ↦ ⟨(hb _).1.image _, ?_, image_subset_iff.mpr fun p _ ↦ (invFun g p).property⟩)
    ?_ fun s ↦ ?_
  · exact ((hN (N + n) (by omega)).mono inter_subset_left).image _
  · intro i j hij
    refine Set.disjoint_left.mpr ?_
    rintro _ ⟨p, hp, rfl⟩ ⟨q, hq, heq⟩
    have hqp : q = p := (hrep hq).symm.trans
      ((congrArg g (Subtype.ext heq)).trans (hrep hp))
    exact Set.disjoint_left.mp (hd (show N + i ≠ N + j by omega)) hp (hqp ▸ hq)
  let W := ⋂ x ∈ (s : Set X), {p : PointwiseFunctionSpace X Y | p.toFun x ≠ b}
  have ho : IsOpen W := s.finite_toSet.isOpen_biInter fun x _ ↦
    isClosed_singleton.isOpen_compl.preimage (continuous_eval x)
  obtain ⟨k, hk⟩ := eventually_atTop.mp (he W ho (mem_iInter₂.mpr fun _ _ ↦ hab))
  filter_upwards [eventually_ge_atTop k] with n hn
  obtain ⟨p, hp, hm⟩ := hk (N + n) (by omega)
  refine ⟨_, mem_image_of_mem t hp, fun x hx ↦ by_contra fun hxu ↦ ?_⟩
  exact mem_iInter₂.mp hm x hx (hrep hp ▸ hoff (invFun g p) x hxu)

/-- A functional shrinking by zero sets suffices for real-valued functions. -/
theorem groupable_of_functional_shrinking
    (h : ReznichenkoSpace (PointwiseFunctionSpace X ℝ)) {U : Set (Set X)}
    (hu : U ∈ omegaCovers X) (g : U → C(X, ℝ))
    (hoff : ∀ u : U, ∀ x ∉ u.val, g u x = 1)
    (hon : ∀ s : Finset X, ∃ u : U, ∀ x ∈ s, g u x = 0) :
    ∃ V ⊆ U, OmegaGroupable V :=
  groupable_of_reznichenko zero_ne_one h hu (fun u ↦ ⟨g u⟩) hoff hon

/-- Every clopen ω-cover admits a groupable ω-subcover if pointwise convergence
into a nontrivial T₁ space has the Reznichenko property. -/
theorem clopen_groupable_of_reznichenko [T1Space Y] [Nontrivial Y]
    (h : ReznichenkoSpace (PointwiseFunctionSpace X Y))
    (U : Set (Set X)) (hu : U ∈ omegaCovers X) (ho : ∀ u ∈ U, IsClopen u) :
    ∃ V ⊆ U, OmegaGroupable V := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let g (u : U) : PointwiseFunctionSpace X Y :=
    ⟨⟨fun x ↦ if x ∈ u.val then a else b, continuous_if
      (fun _ hx ↦ by simp [(ho _ u.property).frontier_eq] at hx)
      continuousOn_const continuousOn_const⟩⟩
  refine groupable_of_reznichenko hab h hu g (fun _ _ hx ↦ ite_eq_right hx) fun s ↦ ?_
  obtain ⟨u, hm, hs⟩ := hu.2.finite_subset s
  exact ⟨⟨u, hm⟩, fun _ hx ↦ ite_eq_left (hs hx)⟩

end TopologyByExample.PointwiseFunctionSpace
