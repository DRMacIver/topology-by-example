/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Singletons
public import TopologyByExample.Theorems.FirstCountableScottWindows

/-!
# Singleton pieces and dense open sets

In a maximal family of simultaneously avoidable sets, consider the
points whose upper cone cannot be added to the family. A viable
singleton gives such a point. If they are dense then one can make
increasing choices directly. In an irreducible space they are directed.

The maximal-family argument is the version with a specified initial
member of TopologyByExample.Theorems.CoherentLocalScottFamilies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ScottGame

open CoherentScott FirstCountableScott

variable {X : Type*} [TopologicalSpace X] {I : Set (Set X)}

/-- The points whose upper cones cover a nonempty open set after
deleting a member of the avoidable family. -/
@[expose] def essential (I : Set (Set X)) : Set X :=
  {x | ∃ B ∈ I, ∃ U, IsOpen U ∧ U.Nonempty ∧ ∀ y ∈ U, y ∉ B → SpecLE x y}

theorem essential_avoids (hi : Avoidable univ I) {x : X} (hx : x ∈ essential I)
    {B : Set X} (hb : B ∈ I) : x ∉ B := by
  obtain ⟨C, hc, U, ho, hn, hu⟩ := hx
  intro h
  apply hi.avoid (hi.union_mem hc hb) U ho (by simpa using hn)
  rintro y ⟨_, hy⟩
  exact or_iff_not_imp_left.mpr fun he ↦
    isSaturated_iff_forall_specLE.mp (hi.saturated hb) x h y (hu y hy he)

/-- All of the compatible set used at the current bound lies above
the unique point in a singleton carrier. -/
theorem essential_of_singleton (hi : Maximal (Avoidable univ) I)
    {W : Window X} {p : Piece W} (hp : p.Viable I) {x : X} (hx : p.carrier = {x}) :
    x ∈ essential I := by
  obtain ⟨B, hb, U, hu, hn, he⟩ := cover_of_notMem hi (isSaturated_saturation _)
    (hp p.bound p.mem (specLE_refl _))
  refine ⟨B, hb, U, hu, hn.right, ?_⟩
  intro y hy ha
  obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp ((he ⟨trivial, hy⟩).resolve_left ha)
  obtain ⟨a, hm, hle⟩ := p.covers z hz.1 hz.2
  obtain rfl := mem_singleton_iff.mp (hx ▸ hm : a ∈ ({x} : Set X))
  exact hle.trans hzy

theorem chain_of_dense (hi : Avoidable univ I) (he : Dense (essential I))
    (G : ℕ → Set X) (ho : ∀ n, IsOpen (G n)) (hd : ∀ n, Dense (G n))
    {O : Set X} (hO : IsOpen O) (hn : O.Nonempty) :
    ∃ x : ℕ → X, x 0 ∈ O ∧ (∀ n, x n ∈ G n ∩ essential I) ∧
      ∀ n, SpecLE (x n) (x (n + 1)) := by
  obtain ⟨a, ⟨ha, ha'⟩, hae⟩ := dense_iff_inter_open.mp he _ (hO.inter (ho 0))
    (dense_iff_inter_open.mp (hd 0) _ hO hn)
  let P n := G n ∩ essential I
  have step (n) (x : P n) : ∃ y : P (n + 1), SpecLE x.val y.val := by
    obtain ⟨B, hb, U, hu, hne, h⟩ := x.property.2
    obtain ⟨y, ⟨hy, hy'⟩, he'⟩ := dense_iff_inter_open.mp he _ (hu.inter (ho (n + 1)))
      (dense_iff_inter_open.mp (hd _) _ hu hne)
    exact ⟨⟨y, hy', he'⟩, h y hy (essential_avoids hi he' hb)⟩
  choose f hf using step
  let z : ∀ i, P i := Nat.rec (motive := fun i ↦ P i) ⟨a, ha', hae⟩ f
  exact ⟨fun n ↦ (z n).val, ha, fun n ↦ (z n).property, fun n ↦ hf n (z n)⟩

/-- In an irreducible space with a dense set of such points they
even have common successors in that set. -/
theorem directed_of_dense [IrreducibleSpace X] (hi : Avoidable univ I)
    (he : Dense (essential I)) : DirectedOn SpecLE (essential I) := by
  rintro x ⟨B, hb, U, hu, hn, hx⟩ y ⟨C, hc, V, hv, hm, hy⟩
  obtain ⟨z, ⟨hz, hz'⟩, h⟩ := dense_iff_inter_open.mp he _ (hu.inter hv)
    (dense_iff_inter_open.mp (hv.dense hm) _ hu hn)
  exact ⟨z, h, hx z hz (essential_avoids hi h hb), hy z hz' (essential_avoids hi h hc)⟩

theorem greatest_of_dense [DSpace X] [IrreducibleSpace X] (hi : Avoidable univ I)
    (he : Dense (essential I)) : ∃ z : X, ∀ y, SpecLE y z := by
  obtain ⟨z, hz, _⟩ := DSpace.exists_lub_and_mem_closure _ he.nonempty (directed_of_dense hi he)
  exact ⟨z, fun y ↦ closure_minimal (s := essential I) (t := closure {z})
    (fun x hx ↦ hz.1 x hx) isClosed_closure (he y)⟩

/-- A saturated set with dense complement can be included from the start. -/
theorem maximal_with {B : Set X} (hs : IsSaturated B) (hd : Dense Bᶜ) :
    ∃ I, Maximal (Avoidable univ) I ∧ B ∈ I := by
  let P := {F : Set (Set X) | Avoidable univ F}
  have chain (c : Set (Set (Set X))) (hc : c ⊆ P) (ht : IsChain (· ⊆ ·) c)
      (hn : c.Nonempty) : ∃ J ∈ P, ∀ F ∈ c, F ⊆ J := by
    obtain ⟨F, hf⟩ := hn
    refine ⟨⋃₀ c, ⟨mem_sUnion.mpr ⟨F, hf, (hc hf).empty_mem⟩, ?_, ?_, ?_⟩,
      fun _ ↦ subset_sUnion_of_mem⟩
    · rintro D E ⟨J, hj, hD⟩ ⟨K, hk, hE⟩
      rcases ht.total hj hk with h | h
      · exact mem_sUnion.mpr ⟨K, hk, (hc hk).union_mem (h hD) hE⟩
      exact mem_sUnion.mpr ⟨J, hj, (hc hj).union_mem hD (h hE)⟩
    · rintro D ⟨J, hj, hD⟩
      exact (hc hj).saturated hD
    · rintro D ⟨J, hj, hD⟩
      exact (hc hj).avoid hD
  have init : ({∅, B} : Set (Set X)) ∈ P := by
    refine ⟨by simp, ?_, ?_, ?_⟩
    · simp only [mem_insert_iff, mem_singleton_iff]
      rintro D E (rfl | rfl) (rfl | rfl) <;> simp
    · simp only [mem_insert_iff, mem_singleton_iff]
      rintro D (rfl | rfl)
      · exact isSaturated_iff_forall_specLE.mpr (by simp)
      exact hs
    · intro D hD U hu hn h
      obtain ⟨x, hx, he⟩ := dense_iff_inter_open.mp hd U hu hn.right
      have hm := h ⟨trivial, hx⟩
      simp only [mem_insert_iff, mem_singleton_iff] at hD
      rcases hD with rfl | rfl
      · exact hm
      exact he hm
  obtain ⟨I, his, hi⟩ := zorn_subset_nonempty P chain _ init
  exact ⟨I, hi, his (by simp)⟩

end TopologyByExample.ScottGame
