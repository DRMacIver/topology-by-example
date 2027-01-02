/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Traces
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# A neighbourhood game at compact sets

Assume an open subbase such that every point misses at most countably
many members. A player choosing open neighbourhoods of a compact set
can force the replies eventually into every neighbourhood of that set.
Play finite unions of subbasic opens. After a reply outside such a union,
start listing it among the unions to require from then on.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ScottGame

variable {X Y ι : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The set version uses open moves. -/
def WinsAround (K : Set X) : Prop :=
  ∃ u : Moves X, (∀ n h, IsOpen (u n h) ∧ K ⊆ u n h) ∧
    ∀ z : ℕ → X, (∀ n, z n ∈ u n (fun i ↦ z i)) →
      ∀ V, IsOpen V → K ⊆ V → ∀ᶠ n in atTop, z n ∈ V

theorem wSpace_iff : WSpace X ↔ ∀ x : X, WinsAround {x} := by
  constructor
  · intro h x
    obtain ⟨u, hu, hw⟩ := WSpace.out x
    refine ⟨fun n a ↦ interior (u n a),
      fun n _ ↦ ⟨isOpen_interior, singleton_subset_iff.mpr
        (mem_interior_iff_mem_nhds.mpr (hu n _))⟩, fun z hz V ho hv ↦ ?_⟩
    exact (hw z fun n ↦ interior_subset (hz n)).eventually
      (ho.eventually_mem (singleton_subset_iff.mp hv))
  intro h
  constructor
  intro x
  obtain ⟨u, hu, hw⟩ := h x
  refine ⟨u, fun n a ↦ (hu n a).1.mem_nhds (singleton_subset_iff.mp (hu n a).2), ?_⟩
  intro z hz
  exact tendsto_nhds.mpr fun V ho hx ↦ hw z hz _ ho (singleton_subset_iff.mpr hx)

theorem WinsAround.of_open {K : Set X} (ho : IsOpen K) : WinsAround K :=
  ⟨fun _ _ ↦ K, fun _ _ ↦ ⟨ho, Subset.rfl⟩, fun _ h _ _ hv ↦
    Eventually.of_forall fun n ↦ hv (h n)⟩

private theorem wins_aux {K : Set X} (F : Set (Set X))
    (ho : ∀ U ∈ F, IsOpen U) (hc : ∀ y, {U ∈ F | y ∉ U}.Countable)
    (hb : ∀ V, IsOpen V → K ⊆ V → ∃ S : Set (Set X), S.Finite ∧
      (∀ U ∈ S, U ∈ F ∧ K ⊆ U) ∧ ⋂₀ S ⊆ V) : WinsAround K := by
  classical
  let C (y : X) := insert univ {U ∈ F | y ∉ U ∧ K ⊆ U}
  have hC (y) : (C y).Countable := by
    apply Set.Countable.insert
    apply Set.Countable.mono _ (hc y)
    intro U h
    exact ⟨h.1, h.2.1⟩
  choose e he using fun y ↦ (hC y).exists_eq_range (insert_nonempty _ _)
  have hem (y : X) (k : ℕ) : IsOpen (e y k) ∧ K ⊆ e y k := by
    have h : e y k ∈ C y := he y ▸ mem_range_self k
    exact h.elim (fun h' ↦ h'.symm ▸ ⟨isOpen_univ, subset_univ _⟩)
      (fun h' ↦ ⟨ho _ h'.1, h'.2.2⟩)
  let u : Moves X := fun n a ↦ ⋂ i, ⋂ k ∈ Finset.range n, e (a i) k
  refine ⟨u, fun n a ↦ ⟨isOpen_iInter_of_finite fun i ↦
    isOpen_biInter_finset fun k _ ↦ (hem (a i) k).1,
    fun y hy ↦ mem_iInter.mpr fun i ↦ mem_iInter₂.mpr fun k _ ↦ (hem (a i) k).2 hy⟩,
    fun z hz V hV hv ↦ ?_⟩
  obtain ⟨S, hs, hf, hi⟩ := hb V hV hv
  have h (U) (hu : U ∈ S) : ∀ᶠ n in atTop, z n ∈ U := by
    by_cases ha : ∀ m, z m ∈ U
    · exact Eventually.of_forall ha
    obtain ⟨m, hm⟩ := not_forall.mp ha
    have hu' : U ∈ C (z m) := Or.inr ⟨(hf U hu).1, hm, (hf U hu).2⟩
    obtain ⟨k, rfl⟩ := (he _ ▸ hu' : U ∈ range (e (z m)))
    filter_upwards [eventually_gt_atTop m, eventually_gt_atTop k] with n hn hn'
    exact mem_iInter₂.mp (mem_iInter.mp (hz n) ⟨m, hn⟩) k (Finset.mem_range.mpr hn')
  exact ((eventually_all_finite hs).mpr h).mono fun _ hn ↦ hi (mem_sInter.mpr hn)

/-- Each point lies in only countably many of the complementary closed sets. -/
structure CountableMisses (B : ι → Set X) : Prop where
  opens : ∀ i, IsOpen (B i)
  countable : ∀ x, {i | x ∉ B i}.Countable
  base : ∀ V, IsOpen V → ∀ x ∈ V, ∃ D : Set ι, D.Finite ∧ x ∈ ⋂ i ∈ D, B i ∧
    (⋂ i ∈ D, B i) ⊆ V

theorem CountableMisses.wins {B : ι → Set X} (h : CountableMisses B) {K : Set X}
    (hk : IsCompact K) : WinsAround K := by
  classical
  let U (D : Set ι) := ⋃ i ∈ D, B i
  let F := U '' {D | D.Finite}
  refine wins_aux F ?_ ?_ ?_
  · rintro _ ⟨D, _, rfl⟩
    exact isOpen_biUnion fun i _ ↦ h.opens i
  · intro y
    apply ((countable_ofPred_finite_subset (h.countable y)).image U).mono
    rintro _ ⟨⟨D, hd, rfl⟩, hy⟩
    exact ⟨D, ⟨hd, fun i hi h' ↦ hy (mem_iUnion₂.mpr ⟨i, hi, h'⟩)⟩, rfl⟩
  intro V ho hv
  choose D hd hx hs using fun x : K ↦ h.base V ho x.val (hv x.property)
  let W := fun x : K ↦ ⋂ i ∈ D x, B i
  obtain ⟨I, hi⟩ := hk.elim_finite_subcover W
    (fun x ↦ (hd x).isOpen_biInter fun i _ ↦ h.opens i)
    (fun x h' ↦ mem_iUnion.mpr ⟨⟨x, h'⟩, hx _⟩)
  let A := ⋃ x ∈ I, D x
  have ha : A.Finite := I.finite_toSet.biUnion fun x _ ↦ hd x
  let S := {E | E ⊆ A ∧ K ⊆ U E}
  have hS : S.Finite := ha.finite_subsets.subset (fun _ he ↦ he.1)
  refine ⟨U '' S, hS.image _, ?_, fun y hy ↦ ?_⟩
  · rintro _ ⟨E, hE, rfl⟩
    exact ⟨⟨E, ha.subset hE.1, rfl⟩, hE.2⟩
  by_contra hn
  let E := {i ∈ A | y ∉ B i}
  have hE : E ∈ S := by
    refine ⟨fun _ h' ↦ h'.1, fun x h' ↦ ?_⟩
    obtain ⟨z, hz, hz'⟩ := mem_iUnion₂.mp (hi h')
    have : ¬∀ i ∈ D z, y ∈ B i := fun h' ↦ hn (hs z (mem_iInter₂.mpr h'))
    push Not at this
    obtain ⟨i, hi, hi'⟩ := this
    exact mem_iUnion₂.mpr ⟨i, ⟨mem_iUnion₂.mpr ⟨z, hz, hi⟩, hi'⟩,
      mem_iInter₂.mp hz' i hi⟩
  obtain ⟨i, hi', hm⟩ := mem_iUnion₂.mp
    (show y ∈ U E from mem_sInter.mp hy _ (mem_image_of_mem _ hE))
  exact hi'.2 hm

theorem CountableMisses.wSpace {B : ι → Set X} (h : CountableMisses B) :
    WSpace X := wSpace_iff.mpr fun _ ↦ h.wins isCompact_singleton

end TopologyByExample.ScottGame
