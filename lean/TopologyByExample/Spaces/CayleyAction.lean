/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyGraph
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# The full action on a Cayley graph

Group multiplication models the composition of the shifts. Evaluation
at the distinguished vertex gives discrete compact-open topology. The
action is free in the absence of extra vertices, and all extra vertices
are fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval
open scoped UniformConvergence

namespace TopologyByExample.Cayley

open PuncturedRigidSquareSum (puncture puncture_injective)


variable (G : Type) (n : ℕ) (J : Type) (weak : Bool) [Group G] [Fits G] [Fits J]
  [Nontrivial G] [Infinite J]

theorem shift_mul (a b : G) (z : Space G n J weak) :
    shift G n J weak (a * b) z = shift G n J weak a (shift G n J weak b z) := by
  obtain ⟨e, x, rfl⟩ := (graph G n J weak).edge_cases z
  rw [shift_put, shift_put, shift_put, mul_assoc]

theorem shift_one (z : Space G n J weak) : shift G n J weak 1 z = z := by
  obtain ⟨e, x, rfl⟩ := (graph G n J weak).edge_cases z
  rw [shift_put, one_mul]

theorem shift_pow (a : G) (k : ℕ) (z : Space G n J weak) :
    shift G n J weak (a ^ k) z =
      (shift G n J weak a : Space G n J weak → Space G n J weak)^[k] z := by
  induction k with
  | zero => rw [pow_zero, shift_one, iterate_zero_apply]
  | succ k ih => rw [pow_succ', shift_mul, ih, iterate_succ_apply']

/-- The number of homeomorphisms is finite when the group is finite. -/
theorem homeo_finite [Finite G] : FiniteHomeomorphismGroup (Space G n J weak) :=
  ⟨Finite.of_surjective _ (shift_bijective G n J weak).2⟩

/-- Even with an extra fixed vertex there are nonidentity translations. -/
theorem homeo_nontrivial : ¬RigidSpace (Space G n J weak) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne G
  exact hab ((shift_bijective G n J weak).1 ((h.out _).trans (h.out _).symm))

theorem homeo_infinite [Infinite G] : ¬FiniteHomeomorphismGroup (Space G n J weak) := by
  rintro ⟨h⟩
  exact infinite_range_of_injective (shift_bijective G n J weak).1 (Set.toFinite _)

theorem homeo_countable [Countable G] : CountableHomeomorphismGroup (Space G n J weak) :=
  ⟨(shift_bijective G n J weak).2.countable⟩

theorem homeo_uncountable [Uncountable G] : ¬CountableHomeomorphismGroup (Space G n J weak) := by
  rintro ⟨h⟩
  exact not_countable (shift_bijective G n J weak).1.countable

theorem homeo_abelian (hm : ∀ a b : G, a * b = b * a) :
    AbelianHomeomorphismGroup (Space G n J weak) := by
  constructor
  intro f g
  obtain ⟨a, rfl⟩ := (shift_bijective G n J weak).2 f
  obtain ⟨b, rfl⟩ := (shift_bijective G n J weak).2 g
  apply Homeomorph.ext
  intro x
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, ← shift_mul, hm, shift_mul]

theorem homeo_nonabelian (hm : ∃ a b : G, a * b ≠ b * a) :
    ¬AbelianHomeomorphismGroup (Space G n J weak) := by
  intro h
  obtain ⟨a, b, hn⟩ := hm
  apply hn
  apply (shift_bijective G n J weak).1
  apply Homeomorph.ext
  intro z
  rw [shift_mul, shift_mul]
  exact DFunLike.congr_fun (h.out (shift G n J weak b) (shift G n J weak a)) z

theorem homeo_torsion (ht : ∀ a : G, ∃ k : ℕ, 0 < k ∧ a ^ k = 1) :
    TorsionHomeomorphismGroup (Space G n J weak) := by
  constructor
  intro f
  obtain ⟨a, rfl⟩ := (shift_bijective G n J weak).2 f
  obtain ⟨k, hk, ha⟩ := ht a
  exact ⟨k, hk, funext fun z ↦ by rw [← shift_pow, ha, shift_one]; rfl⟩

theorem homeo_nontorsion (ht : ∃ a : G, ∀ k : ℕ, 0 < k → a ^ k ≠ 1) :
    ¬TorsionHomeomorphismGroup (Space G n J weak) := by
  intro h
  obtain ⟨a, ha⟩ := ht
  obtain ⟨k, hk, he⟩ := h.out (shift G n J weak a)
  apply ha k hk
  apply (shift_bijective G n J weak).1
  apply Homeomorph.ext
  intro z
  rw [shift_pow, he, shift_one]
  rfl

theorem compactOpen : CompactOpenHomeoGroup (Space G n J weak) := by
  let X := Space G n J weak
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hd : DiscreteTopology (X ≃ₜ X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro g
    obtain ⟨a, rfl⟩ := (shift_bijective G n J weak).2 g
    let U := (graph G n J weak).star (Sum.inl a)
    let p := origin G n J weak
    have he : {shift G n J weak a} = Homeomorph.toContinuousMap ⁻¹'
        {f : C(X, X) | MapsTo f {p} U} := by
      ext h
      obtain ⟨b, rfl⟩ := (shift_bijective G n J weak).2 h
      change shift G n J weak b = shift G n J weak a ↔
        MapsTo (shift G n J weak b) {origin G n J weak} U
      rw [(shift_bijective G n J weak).1.eq_iff, mapsTo_singleton, shift_origin]
      rw [show U = (graph G n J weak).star (Sum.inl a) from rfl, Plan.vertex_mem_star,
        Sum.inl.injEq]
    rw [he]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
      ((graph G n J weak).open_star _)).preimage continuous_induced_dom
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

theorem fixed : HomeomorphismFixedPointProperty (Space G 1 J weak) := by
  constructor
  intro h
  obtain ⟨a, rfl⟩ := (shift_bijective G 1 J weak).2 h
  exact ⟨(graph G 1 J weak).vertex (Sum.inr 0), shift_vertex G 1 J weak a _⟩

theorem free : ¬HomeomorphismFixedPointProperty (Space G 0 J weak) := by
  intro h
  let P := graph G 0 J weak
  obtain ⟨a, ha⟩ := exists_ne (1 : G)
  obtain ⟨z, hz⟩ := h.out (shift G 0 J weak a)
  by_cases hv : z ∈ range P.vertex
  · obtain ⟨b | b, rfl⟩ := hv
    · rw [shift_vertex] at hz
      have he : a * b = b := Sum.inl_injective (P.vertex_injective hz)
      exact ha (mul_right_cancel (he.trans (one_mul _).symm))
    exact Fin.elim0 b
  obtain ⟨e, he⟩ := P.cover hv
  rw [P.strip_eq] at he
  obtain ⟨x, hx, rfl⟩ := he
  have hs : shift G 0 J weak a (P.put e x) ∈ P.strip (a * e.1, e.2) := by
    rw [shift_put, P.strip_eq]
    exact mem_image_of_mem _ hx
  rw [hz] at hs
  have hr := P.strip_unique _ e hs (by rw [P.strip_eq]; exact mem_image_of_mem _ hx)
  have hm : a * e.1 = e.1 := congrArg Prod.fst hr
  exact ha (mul_right_cancel (hm.trans (one_mul _).symm))

end TopologyByExample.Cayley
