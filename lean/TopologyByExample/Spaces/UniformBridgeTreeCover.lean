/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformBridgeTreeSeparation
public import TopologyByExample.Theorems.BiconnectedBridgeParacompact
public import TopologyByExample.Theorems.DiscreteOpenRefinements
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Networks
public import Mathlib.Topology.Separation.GDelta

/-!
# A σ-discrete closed network for the uniform bridge tree

A fixed closed subset of the punctured fan missing the marked point gives
a discrete family of closed sets, one in each row with a fixed natural
coordinate. These families and the singletons of the apexes give a network.
This yields perfect normality and, by expanding subordinate network members
one discrete family at a time, paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.BiconnectedBridge TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.UniformBridgeTree

/-- A discrete family of closed subsets. -/
private def Layer (L : Set (Set UniformBridgeTree)) : Prop :=
  (∀ s ∈ L, IsClosed s) ∧ IsDiscreteFamily (fun s : L ↦ s.val)

private theorem layer_range {α : Type} {G : α → Set UniformBridgeTree}
    (hd : Pairwise (fun i j ↦ Disjoint (G i) (G j)))
    (hc : ∀ J : Set α, IsClosed (⋃ i ∈ J, G i)) : Layer (range G) := by
  refine ⟨?_, (isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion hd hc).on_range⟩
  rintro s ⟨i, rfl⟩
  simpa using hc {i}

private theorem layer_apex : Layer (range fun i ↦ {apex i}) := by
  apply layer_range
  · intro i j h
    exact disjoint_singleton.mpr fun e ↦ h (apex_injective e)
  intro J
  apply closed_subset_apex
  intro x hx
  obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hx
  exact ⟨i, hi.symm⟩

private theorem row_match {v w : UniformBridgeTree} {j i : I} {y z : Z}
    (hy : y ≠ q) (he : row v j y = row w i z) : v = w ∧ j = i ∧ y = z := by
  rw [row_ne _ _ hy] at he
  by_cases hz : z = q
  · rw [hz, row_q] at he
    cases he
  rw [row_ne _ _ hz] at he
  obtain ⟨hv, hj, h⟩ := child.inj he
  exact ⟨hv, hj, congrArg Subtype.val h⟩

/-- The rows on a single natural coordinate. -/
private def pieces (n : ℕ) (K : Set Z) (a : UniformBridgeTree × I) :
    Set UniformBridgeTree := {x | a.2.2 = n ∧ x ∈ row a.1 a.2 '' K}

private theorem layer_rows (n : ℕ) {K : Set Z} (hc : IsClosed K) (hq : q ∉ K) :
    Layer (range (pieces n K)) := by
  apply layer_range
  · rintro ⟨v, j⟩ ⟨w, i⟩ h
    apply disjoint_left.mpr
    rintro _ ⟨-, y, hy, rfl⟩ ⟨-, z, hz, he⟩
    obtain ⟨hw, hi, -⟩ := row_match (fun e ↦ hq (e ▸ hz)) he
    exact h (Prod.ext hw.symm hi.symm)
  intro J
  let H := ⋃ a ∈ J, pieces n K a
  have mem (w : UniformBridgeTree) (i : I) (z : Z) :
      row w i z ∈ H ↔ (w, i) ∈ J ∧ i.2 = n ∧ z ∈ K := by
    constructor
    · intro h
      obtain ⟨⟨v, j⟩, ha, hn, y, hy, he⟩ := mem_iUnion₂.mp h
      obtain ⟨rfl, rfl, rfl⟩ := row_match (fun e ↦ hq (e ▸ hy)) he
      exact ⟨ha, hn, hy⟩
    · rintro ⟨hj, hi, hz⟩
      exact mem_iUnion₂.mpr ⟨(w, i), hj, hi, z, hz, rfl⟩
  change IsClosed H
  apply isClosed_iff.mpr
  constructor
  · intro w i
    by_cases h : (w, i) ∈ J ∧ i.2 = n
    · have he : row w i ⁻¹' H = K := by ext z; simp [mem, h.1, h.2]
      rwa [he]
    have he : row w i ⁻¹' H = ∅ := by ext z; simp [mem, ← and_assoc, h]
    rw [he]
    exact isClosed_empty
  · intro w _
    exact mem_of_superset (tail_mem_ultra (n + 1)) fun i hi h ↦
      (Nat.ne_of_gt hi) ((mem w i p).mp h).2.1

/-- The apex singletons and countably many kinds of closed row pieces form a network. -/
private theorem network :
    ∃ L : ℕ → Set (Set UniformBridgeTree), (∀ n, Layer (L n)) ∧
      ∀ U, IsOpen U → ∀ x ∈ U, ∃ n, ∃ s ∈ L n, x ∈ s ∧ s ⊆ U := by
  obtain ⟨b, hb⟩ := exists_seq_basis Z
  let A : Set (Set UniformBridgeTree) := range fun i ↦ {apex i}
  let P (a : ℕ × {m : ℕ // q ∉ closure (b m)}) :=
    range (pieces a.1 (closure (b a.2.val)))
  obtain ⟨L, he⟩ := ((Set.countable_range P).insert A).exists_eq_range
    (Set.insert_nonempty _ _)
  refine ⟨L, fun n ↦ ?_, fun U ho x hx ↦ ?_⟩
  · have h : L n ∈ insert A (range P) := he.symm ▸ mem_range_self n
    rcases h with h | ⟨a, h⟩
    · rw [h]; exact layer_apex
    rw [← h]
    exact layer_rows a.1 isClosed_closure a.2.property
  · cases x with
    | apex i =>
      obtain ⟨n, hn⟩ := show A ∈ range L by rw [← he]; exact mem_insert _ _
      exact ⟨n, {apex i}, hn.symm ▸ mem_range_self i, rfl, singleton_subset_iff.mpr hx⟩
    | child w i z =>
      have ho' := ((isOpen_iff.mp ho).1 w i).sdiff (isClosed_singleton (x := q))
      have hz : z.val ∈ row w i ⁻¹' U := by rw [mem_preimage, row_ne _ _ z.property]; exact hx
      obtain ⟨_, ⟨m, rfl⟩, hm, hsub⟩ := hb.exists_closure_subset
        (ho'.mem_nhds ⟨hz, z.property⟩)
      have hq : q ∉ closure (b m) := fun h ↦ (hsub h).2 rfl
      let a : ℕ × {m : ℕ // q ∉ closure (b m)} := (i.2, ⟨m, hq⟩)
      obtain ⟨n, hn⟩ := show P a ∈ range L by
        rw [← he]
        exact mem_insert_of_mem _ (mem_range_self _)
      refine ⟨n, pieces i.2 (closure (b m)) (w, i), hn.symm ▸ mem_range_self _,
        ⟨rfl, z.val, subset_closure hm, row_ne _ _ z.property⟩, ?_⟩
      rintro _ ⟨-, y, hy, rfl⟩
      exact (hsub hy).1

instance : SigmaLocallyFiniteNetwork UniformBridgeTree where
  out := by
    obtain ⟨L, hd, hn⟩ := network
    refine ⟨L, fun x U ho hx ↦ ?_, fun n ↦ (hd n).2.locallyFinite⟩
    obtain ⟨n, s, hs, hxs, hsub⟩ := hn U ho x hx
    exact ⟨s, mem_iUnion.mpr ⟨n, hs⟩, hxs, hsub⟩

instance : PerfectlyNormalSpace UniformBridgeTree where
  closed_gdelta F hc := by
    obtain ⟨L, hd, hn⟩ := network
    let J (n : ℕ) := {s : L n | s.val ⊆ Fᶜ}
    let K (n : ℕ) := ⋃ s ∈ J n, s.val
    have hK (n) : IsClosed (K n) :=
      (hd n).2.isClosed_biUnion (fun s ↦ (hd n).1 s s.property) (J n)
    refine isGδ_iff_eq_iInter_nat.mpr
      ⟨fun n ↦ (K n)ᶜ, fun n ↦ (hK n).isOpen_compl, ?_⟩
    ext x
    rw [mem_iInter]
    constructor
    · intro hx n h
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp h
      exact hs hxs hx
    · intro h
      by_contra hx
      obtain ⟨n, s, hs, hxs, hsub⟩ := hn Fᶜ hc.isOpen_compl x hx
      exact h n (mem_iUnion₂.mpr ⟨⟨s, hs⟩, hsub, hxs⟩)

/-- Expand the subordinate part of a layer to a locally finite open refinement. -/
private theorem refine_layer {L U : Set (Set UniformBridgeTree)}
    (hd : Layer L) (ho : ∀ u ∈ U, IsOpen u) :
    ∃ R : Set (Set UniformBridgeTree), (∀ r ∈ R, IsOpen r) ∧
      LocallyFinite (fun r : R ↦ r.val) ∧ (∀ r ∈ R, ∃ u ∈ U, r ⊆ u) ∧
      ∀ s ∈ L, (∃ u ∈ U, s ⊆ u) → s ⊆ ⋃₀ R := by
  let D := {s : L | ∃ u ∈ U, s.val ⊆ u}
  let F (s : D) := s.val.val
  have hc (s : D) : IsClosed (F s) := hd.1 _ s.val.property
  have hdisc : IsDiscreteFamily F :=
    hd.2.comp_injective (g := fun s : D ↦ s.val) Subtype.val_injective
  choose u hu hsub using show ∀ s : D, ∃ u ∈ U, F s ⊆ u from fun s ↦ s.property
  obtain ⟨R, hRo, hFR, hRu, hR⟩ := CollectionwiseNormalSpace.discrete_open_expansion
    F u hc hdisc (fun s ↦ ho _ (hu s)) hsub
  refine ⟨range R, ?_, hR.locallyFinite.on_range, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact hRo s
  · rintro _ ⟨s, rfl⟩
    exact ⟨u s, hu s, hRu s⟩
  · intro s hs h x hx
    let t : D := ⟨⟨s, hs⟩, h⟩
    exact mem_sUnion.mpr ⟨R t, mem_range_self _, hFR t hx⟩

instance : ParacompactSpace UniformBridgeTree := by
  obtain ⟨L, hd, hn⟩ := network
  apply paracompactSpace_of_sigma_locallyFinite
  intro U ho hU
  choose R hRo hlf hsub hcov using fun n ↦ refine_layer (hd n) ho
  refine ⟨R, hRo, ?_, hlf, hsub⟩
  apply eq_univ_of_forall
  intro x
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ x)
  obtain ⟨n, s, hs, hxs, hsu⟩ := hn u (ho u hu) x hxu
  exact mem_iUnion.mpr ⟨n, hcov n s hs ⟨u, hu, hsu⟩ hxs⟩

/-- The feet attached at a vertex cluster there, but countably many never suffice. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace UniformBridgeTree := by
  intro h
  obtain ⟨j, -⟩ := ultra.nonempty_of_mem univ_mem
  let f (w : UniformBridgeTree) (i : I) := row w i p
  let A := range (f (apex j))
  have hx : apex j ∈ closure A := by
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨i, hi⟩ := ultra.nonempty_of_mem ((isOpen_iff.mp ho).2 _ hu)
    exact ⟨f (apex j) i, hi, mem_range_self i⟩
  obtain ⟨C, hs, hc, hxc⟩ := h.out _ _ hx
  have hc' : IsClosed C := by
    apply isClosed_iff.mpr
    constructor
    · intro w i
      apply Set.Finite.isClosed
      refine (Set.finite_singleton p).subset ?_
      intro z hz
      obtain ⟨k, he⟩ := hs hz
      exact (row_match p_ne_q he).2.2.symm
    · intro w _
      have hi : Function.Injective (f w) := fun _ _ he ↦ (row_match p_ne_q he).2.1
      exact mem_ultra_of_countable_compl (by
        change ((f w ⁻¹' C)ᶜᶜ).Countable
        rw [compl_compl]
        exact hc.preimage hi)
  rw [hc'.closure_eq] at hxc
  obtain ⟨i, hi⟩ := hs hxc
  change row (apex j) i p = apex j at hi
  rw [row_ne _ _ p_ne_q] at hi
  cases hi

end TopologyByExample.UniformBridgeTree
