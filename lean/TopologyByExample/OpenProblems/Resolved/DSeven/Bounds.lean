/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DSeven.Pack

/-!
# Elementary comparisons of the six cardinal functions

We use the unfloored invariants in the question. The size of the closure
of a set below a strong limit is still below that limit in any Hausdorff
space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

open TopologicalSpace

variable {κ : Cardinal.{0}} {X : Type} [TopologicalSpace X]

theorem small_closure [T2Space X] (s : Scale κ) {D : Set X} (h : #D < κ) :
    #(closure D) < κ := by
  let f (x : closure D) : Set (Set D) :=
    {A | ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ Subtype.val ⁻¹' U = A}
  have hinj : Injective f := by
    intro x y he
    by_contra hn
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (mt Subtype.ext hn)
    have hm : (Subtype.val : D → X) ⁻¹' U ∈ f x := ⟨U, hu, hx, rfl⟩
    rw [he] at hm
    obtain ⟨W, hw, hyw, hew⟩ := hm
    obtain ⟨z, ⟨hzw, hzv⟩, hzd⟩ := mem_closure_iff.mp y.property (W ∩ V)
      (hw.inter hv) ⟨hyw, hy⟩
    have hz : (⟨z, hzd⟩ : D) ∈ Subtype.val ⁻¹' W := hzw
    rw [hew] at hz
    exact disjoint_left.mp hd hz hzv
  refine (mk_le_of_injective hinj).trans_lt ?_
  rw [mk_set, mk_set]
  exact s.small (s.small h)

theorem spread_le : topSpread X ≤ #X := by
  refine csSup_le ⟨_, ∅, by rw [isDiscrete_iff_discreteTopology]; infer_instance, rfl⟩ ?_
  rintro μ ⟨D, -, rfl⟩
  exact mk_set_le _

theorem le_spread : topCellularity X ≤ topSpread X := by
  refine csSup_le ⟨_, ∅, by simp, by simp, rfl⟩ ?_
  rintro μ ⟨U, hu, hd, rfl⟩
  choose x hx using fun a : U => (hu _ a.property).2
  have hdis : Pairwise (Disjoint on (Subtype.val : U → Set X)) := by
    intro a b hn
    exact hd a.property b.property (mt Subtype.ext hn)
  let p : Pack True X U := ⟨x, Subtype.val, fun a => (hu _ a.property).1, hx,
    fun _ _ hn => disjoint_left.mp (hdis hn) (hx _), fun _ => hdis⟩
  exact p.spread

theorem le_density : topCellularity X ≤ topDensity X := by
  refine le_csInf ⟨#X, univ, dense_univ, mk_univ⟩ ?_
  rintro μ ⟨D, hd, rfl⟩
  refine csSup_le ⟨_, ∅, by simp, by simp, rfl⟩ ?_
  rintro μ ⟨U, hu, hdis, rfl⟩
  choose x hx hD using fun a : U =>
    hd.inter_open_nonempty a.val (hu _ a.property).1 (hu _ a.property).2
  refine mk_le_of_injective (f := fun a => (⟨x a, hD a⟩ : D)) ?_
  intro a b he
  have heq : x a = x b := congrArg Subtype.val he
  by_contra hn
  exact disjoint_left.mp (hdis a.property b.property (mt Subtype.ext hn))
    (hx a) (heq.symm ▸ hx b)

theorem density_le : topDensity X ≤ topPiWeight X := by
  have hn : {μ : Cardinal.{0} | ∃ P : Set (Set X),
      (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
      (∀ V, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧ #P = μ}.Nonempty := by
    let P := {U : Set X | IsOpen U ∧ U.Nonempty}
    exact ⟨#P, P, fun _ h => h, fun V h1 h2 => ⟨V, ⟨h1, h2⟩, Subset.rfl⟩, rfl⟩
  refine le_csInf hn ?_
  rintro μ ⟨P, hp, hsub, rfl⟩
  choose x hx using fun a : P => (hp _ a.property).2
  have hd : Dense (range x) := by
    rw [dense_iff_inter_open]
    intro V hv hvn
    obtain ⟨U, hu, hU⟩ := hsub V hv hvn
    exact ⟨_, hU (hx ⟨U, hu⟩), mem_range_self _⟩
  refine (csInf_le (OrderBot.bddBelow _) ?_).trans (mk_range_le (f := x))
  exact ⟨range x, hd, rfl⟩

theorem pi_le : topPiWeight X ≤ topWeight X := by
  refine le_csInf ⟨_, _, isTopologicalBasis_opens, rfl⟩ ?_
  rintro μ ⟨B, hb, rfl⟩
  let P := {U ∈ B | U.Nonempty}
  refine (csInf_le (OrderBot.bddBelow _) ?_).trans (mk_le_mk_of_subset
    (show P ⊆ B from fun _ h => h.1))
  refine ⟨P, fun _ h => ⟨hb.isOpen h.1, h.2⟩, ?_, rfl⟩
  rintro V hv ⟨x, hx⟩
  obtain ⟨U, hu, hxu, huv⟩ := hb.exists_subset_of_mem_open hx hv
  exact ⟨U, ⟨hu, _, hxu⟩, huv⟩

theorem weight_le : topWeight X ≤ 2 ^ #X := by
  rw [← mk_set]
  refine (csInf_le (OrderBot.bddBelow _) ?_).trans (mk_set_le {U : Set X | IsOpen U})
  exact ⟨_, isTopologicalBasis_opens, rfl⟩

end TopologyByExample.OpenProblems.Resolved.DSeven
