/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Tactic.Choose

/-!
# Escaping open sets from a large locally countable family

This is the recursive part of the Burke–Davis argument on pseudocompact
σ-para-Lindelöf spaces as given by R. L. Blair, *Chain conditions in
para-Lindelöf and related spaces*, Topology Proceedings 11 (1986),
Theorem 5.5 and the observation immediately after it.

Refine the cover by neighbourhoods meeting countably many members of V.
Inside a fresh nonempty member of V take a small open set Gₙ meeting
only countably many refinement sets in each of the first n + 1 layers.
Forbid future use of any member of V meeting one of these refinement
sets. Only countably many indices have been forbidden at any finite
stage. Each refinement set meets at most one Gₙ after its layer appears.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GroupRemainders

open QagtPartQ2

variable {Y I : Type} [TopologicalSpace Y]

private theorem avoid {V : I → Set Y} (ho : ∀ i, IsOpen (V i))
    (hb : ¬ {i | (V i).Nonempty}.Countable)
    {J : ℕ → Type} (W : ∀ k, J k → Set Y)
    (hw : ∀ k, IsLocallyCountable (W k))
    (hv : ∀ k j, {i | (W k j ∩ V i).Nonempty}.Countable)
    (n : ℕ) (A : {s : Set I // s.Countable}) :
    ∃ G : Set Y, ∃ D : {s : Set I // s.Countable},
      IsOpen G ∧ G.Nonempty ∧ A.val ⊆ D.val ∧
      (∃ i ∉ A.val, G ⊆ V i) ∧
      ∀ k ≤ n, ∀ j, (W k j ∩ G).Nonempty → ∀ i, (W k j ∩ V i).Nonempty → i ∈ D.val := by
  classical
  obtain ⟨i, ⟨x, hx⟩, hi⟩ := not_subset.mp
    (show ¬ {i | (V i).Nonempty} ⊆ A.val from fun h ↦ hb (A.property.mono h))
  choose H hH hxH hc using fun k ↦ hw k x
  let G := V i ∩ ⋂ k ∈ Finset.range (n+1), H k
  let D := ⋃ k ∈ Finset.range (n+1), ⋃ j ∈ {j | (H k ∩ W k j).Nonempty},
    {i | (W k j ∩ V i).Nonempty}
  have hd : D.Countable := (Finset.countable_toSet _).biUnion fun k _ ↦
    (hc k).biUnion fun j _ ↦ hv k j
  refine ⟨G, ⟨_, A.property.union hd⟩, (ho i).inter (isOpen_biInter_finset fun k _ ↦ hH k),
    ⟨x, hx, mem_iInter₂.mpr fun k _ ↦ hxH k⟩, subset_union_left,
    ⟨i, hi, inter_subset_left⟩, ?_⟩
  rintro k hk j ⟨y, hy, _, hyH⟩ i' hv'
  have hk' : k ∈ Finset.range (n+1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hk)
  exact Or.inr (mem_iUnion₂.mpr ⟨k, hk', mem_iUnion₂.mpr ⟨j,
    ⟨y, mem_iInter₂.mp hyH k hk', hy⟩, hv'⟩⟩)

/-- The sequence has no cluster at any point of Y. -/
theorem open_escape (h : IsSigmaParaLindelof Y) {V : I → Set Y}
    (ho : ∀ i, IsOpen (V i)) (hl : IsLocallyCountable V)
    (hb : ¬ {i | (V i).Nonempty}.Countable) :
    ∃ G : ℕ → Set Y, (∀ n, IsOpen (G n) ∧ (G n).Nonempty) ∧
      ∀ y, ∃ U, IsOpen U ∧ y ∈ U ∧ ∀ᶠ n in atTop, Disjoint U (G n) := by
  classical
  let S := {s : Set Y | IsOpen s ∧ {i | (s ∩ V i).Nonempty}.Countable}
  have hs : ⋃₀ S = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨s, he, hy, hc⟩ := hl y
    exact mem_sUnion.mpr ⟨s, ⟨he, hc⟩, hy⟩
  obtain ⟨J, W, hw, hc⟩ := h S (fun _ hy ↦ hy.1) hs
  have hv (k : ℕ) (j : J k) : {i | (W k j ∩ V i).Nonempty}.Countable := by
    obtain ⟨_, s, hs', hh⟩ := (hw k).2 j
    exact hs'.2.mono fun _ hi ↦ Set.Nonempty.mono (inter_subset_inter hh Subset.rfl) hi
  choose g d hg using avoid ho hb W (fun k ↦ (hw k).1) hv
  let A : ℕ → {s : Set I // s.Countable} :=
    Nat.rec ⟨∅, countable_empty⟩ fun n a ↦ d n a
  have ha : Monotone (fun n ↦ (A n).val) := monotone_nat_of_le_succ fun n ↦
    (hg n (A n)).2.2.1
  let G n := g n (A n)
  refine ⟨G, fun n ↦ ⟨(hg n (A n)).1, (hg n (A n)).2.1⟩, fun y ↦ ?_⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hc.ge (mem_univ y))
  obtain ⟨j, hj⟩ := mem_iUnion.mp hk
  refine ⟨W k j, ((hw k).2 j).1, hj, ?_⟩
  by_cases he : ∃ n ≥ k, (W k j ∩ G n).Nonempty
  · obtain ⟨n, hn, hh⟩ := he
    filter_upwards [eventually_ge_atTop (n+1)] with m hm
    obtain ⟨i, hi, hgi⟩ := (hg m (A m)).2.2.2.1
    apply disjoint_left.mpr
    intro x hx hy
    have hmem : i ∈ (A (n+1)).val := (hg n (A n)).2.2.2.2 k hn j hh i ⟨x, hx, hgi hy⟩
    exact hi (ha hm hmem)
  filter_upwards [eventually_ge_atTop k] with m hm
  exact disjoint_left.mpr fun x hx hy ↦ he ⟨m, hm, x, hx, hy⟩

end TopologyByExample.OpenProblems.Resolved.GroupRemainders
