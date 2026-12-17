/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedBranches

/-!
# Connected neighbourhoods in arrays with marked branches

Two points in a coordinate box can be linked by three rectangles. First retain only
the common marks, then change the array, then set the remaining marks. In each
rectangle the coordinates agreed on by the endpoints are frozen. This bounds the
width and keeps the branches of all potentially active marks fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.StoneCechNaturals

namespace TopologyByExample.MarkedBranches

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {p q : X} {b : Bool}

private def Good (b : Bool) (s : Set X) : Prop :=
  match b with
  | false => IsConnected s
  | true => IsPathConnected s

private theorem Good.prod {s : Set X} {t : Set Y} (hs : Good b s) (ht : Good b t) :
    Good b (s ×ˢ t) := by
  cases b
  · exact IsConnected.prod hs ht
  · exact IsPathConnected.prod hs ht

private def Bridge (b : Bool) (s : Set X) (x y : X) :=
  ∃ t, t ⊆ s ∧ x ∈ t ∧ y ∈ t ∧ Good b t

private theorem Bridge.trans {s : Set X} {x y z : X}
    (h : Bridge b s x y) (k : Bridge b s y z) : Bridge b s x z := by
  obtain ⟨t, hts, hx, hy, ht⟩ := h
  obtain ⟨u, hus, hy', hz, hu⟩ := k
  refine ⟨t ∪ u, union_subset hts hus, Or.inl hx, Or.inr hz, ?_⟩
  cases b
  · exact IsConnected.union ⟨y, hy, hy'⟩ ht hu
  · exact IsPathConnected.union ht hu ⟨y, hy, hy'⟩

private theorem good_of_bridge {s : Set X} (hne : s.Nonempty)
    (h : ∀ x ∈ s, ∀ y ∈ s, Bridge b s x y) : Good b s := by
  cases b
  · refine ⟨hne, isPreconnected_of_forall_pair fun x hx y hy ↦ ?_⟩
    obtain ⟨t, ht, hxt, hyt, hc⟩ := h x hx y hy
    exact ⟨t, ht, hxt, hyt, (show IsConnected t from hc).isPreconnected⟩
  · refine isPathConnected_iff.mpr ⟨hne, fun x hx y hy ↦ ?_⟩
    obtain ⟨t, ht, hxt, hyt, hc⟩ := h x hx y hy
    exact (IsPathConnected.joinedIn hc x hxt y hyt).mono ht

private theorem sweep {ι : Type} {P : ι → Set X} (hp : ∀ i, Good b (P i))
    {x y : ι → X} (hx : x ∈ univ.pi P) (hy : y ∈ univ.pi P) :
    ∃ T : Set (ι → X), T ⊆ univ.pi P ∧ x ∈ T ∧ y ∈ T ∧ Good b T ∧
      ∀ z ∈ T, ∀ i, x i = y i → z i = x i := by
  classical
  let R (i : ι) := if x i = y i then {x i} else P i
  refine ⟨univ.pi R, ?_, ?_, ?_, ?_, ?_⟩
  · intro z hz i hi
    have h := hz i hi
    by_cases e : x i = y i
    · simp only [R, ite_eq_left e, mem_singleton_iff] at h
      exact h.symm ▸ hx i hi
    · simpa only [R, ite_eq_right e] using h
  · intro i hi
    by_cases e : x i = y i <;> simp [R, e, hx i hi]
  · intro i hi
    by_cases e : x i = y i <;> simp [R, e, hy i hi]
  · have hr : ∀ i, Good b (R i) := by
      intro i
      dsimp [R]
      split
      · cases b
        · exact isConnected_singleton
        · exact isPathConnected_singleton _
      · exact hp i
    cases b
    · exact isConnected_univ_pi.mpr hr
    · exact IsPathConnected.pi hr
  · intro z hz i e
    simpa only [R, ite_eq_left e, mem_singleton_iff] using hz i trivial

private def carrier (p q : X) : Set (Ambient X) :=
  {x | (∃ N, Width p N x.1) ∧ Valid p q x}

private def box (P : ℕ × ℕ → Set X) (Q : C → Set X) : Set (Ambient X) :=
  univ.pi P ×ˢ univ.pi Q

variable {P : ℕ × ℕ → Set X} {Q : C → Set X}

private theorem step (hp : ∀ i, Good b (P i)) (hq : ∀ i, Good b (Q i))
    {x y : Ambient X} (hx : x ∈ carrier p q ∩ box P Q) (hy : y ∈ carrier p q ∩ box P Q)
    (safe : ∀ f, x.2 f ≠ p ∨ y.2 f ≠ p → ∀ n,
      x.1 (n, branchCode f n) = q ∧ y.1 (n, branchCode f n) = q) :
    Bridge b (carrier p q ∩ box P Q) x y := by
  obtain ⟨U, hU, hxU, hyU, hUc, hu⟩ := sweep hp hx.2.1 hy.2.1
  obtain ⟨V, hV, hxV, hyV, hVc, hv⟩ := sweep hq hx.2.2 hy.2.2
  refine ⟨U ×ˢ V, ?_, ⟨hxU, hxV⟩, ⟨hyU, hyV⟩, hUc.prod hVc⟩
  rintro ⟨u, v⟩ ⟨hum, hvm⟩
  refine ⟨⟨?_, ?_⟩, hU hum, hV hvm⟩
  · obtain ⟨m, hm⟩ := hx.1.1
    obtain ⟨l, hl⟩ := hy.1.1
    refine ⟨m + l, fun n ↦ ?_⟩
    obtain ⟨S, hs, hS⟩ := hm n
    obtain ⟨T, ht, hT⟩ := hl n
    refine ⟨S ∪ T, (Finset.card_union_le S T).trans (Nat.add_le_add hs ht), fun k hn ↦ ?_⟩
    by_contra hn'
    rw [Finset.mem_union, not_or] at hn'
    have ex := not_not.mp (mt (hS k) hn'.1)
    have ey := not_not.mp (mt (hT k) hn'.2)
    exact hn ((hu u hum _ (ex.trans ey.symm)).trans ex)
  · intro f hn n
    have h : x.2 f ≠ p ∨ y.2 f ≠ p := by
      by_contra! h
      exact hn ((hv v hvm f (h.1.trans h.2.symm)).trans h.1)
    obtain ⟨ha, hb⟩ := safe f h n
    exact (hu u hum _ (ha.trans hb.symm)).trans ha

private theorem fixed_array (hp : ∀ i, Good b (P i)) (hq : ∀ i, Good b (Q i))
    {x y : Ambient X} (hx : x ∈ carrier p q ∩ box P Q) (hy : y ∈ carrier p q ∩ box P Q)
    (he : x.1 = y.1) : Bridge b (carrier p q ∩ box P Q) x y := by
  apply step hp hq hx hy
  rintro f (hf | hf) n
  · rw [← he]
    exact ⟨hx.1.2 f hf n, hx.1.2 f hf n⟩
  · rw [he]
    exact ⟨hy.1.2 f hf n, hy.1.2 f hf n⟩

private theorem good_box (hp : ∀ i, Good b (P i)) (hq : ∀ i, Good b (Q i))
    (hne : (Subtype.val ⁻¹' box P Q : Set (Space p q)).Nonempty) :
    Good b (Subtype.val ⁻¹' box P Q : Set (Space p q)) := by
  classical
  have hc : Good b (carrier p q ∩ box P Q) := by
    obtain ⟨z, hz⟩ := hne
    refine good_of_bridge ⟨z.val, z.property, hz⟩ ?_
    intro x hx y hy
    let w (f : C) := if x.2 f = p then p else y.2 f
    have hw (f : C) (hf : w f ≠ p) : x.2 f ≠ p ∧ y.2 f ≠ p := by
      unfold w at hf
      split at hf
      · exact (hf rfl).elim
      · exact ⟨by assumption, hf⟩
    have hwQ : w ∈ univ.pi Q := by
      intro f hf
      unfold w
      split
      next he => exact he ▸ hx.2.2 f hf
      next => exact hy.2.2 f hf
    have hxw : (x.1, w) ∈ carrier p q ∩ box P Q :=
      ⟨⟨hx.1.1, fun f hf ↦ hx.1.2 f (hw f hf).1⟩, hx.2.1, hwQ⟩
    have hyw : (y.1, w) ∈ carrier p q ∩ box P Q :=
      ⟨⟨hy.1.1, fun f hf ↦ hy.1.2 f (hw f hf).2⟩, hy.2.1, hwQ⟩
    refine (fixed_array hp hq hx hxw rfl).trans
      ((step hp hq hxw hyw ?_).trans (fixed_array hp hq hyw hy rfl))
    intro f hf n
    have h := hw f (or_self_iff.mp hf)
    exact ⟨hx.1.2 f h.1 n, hy.1.2 f h.2 n⟩
  have he : (Subtype.val : Space p q → Ambient X) '' (Subtype.val ⁻¹' box P Q) =
      carrier p q ∩ box P Q := by
    ext z
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.property, hx⟩
    · exact fun h ↦ ⟨⟨z, h.1⟩, h.2, rfl⟩
  rw [← he] at hc
  have hi : IsInducing (Subtype.val : Space p q → Ambient X) := ⟨rfl⟩
  cases b
  · exact ⟨hne, hi.isPreconnected_image.mp
      (show IsConnected _ from hc).isPreconnected⟩
  · exact hi.isPathConnected_iff.mpr hc

private theorem good_univ (p q : X) (h : Good b (univ : Set X)) :
    Good b (univ : Set (Space p q)) := by
  have he : (Subtype.val ⁻¹' box (fun _ ↦ univ) (fun _ ↦ univ) : Set (Space p q)) =
      univ := by ext; simp [box]
  rw [← he]
  apply good_box (fun _ ↦ h) (fun _ ↦ h)
  rw [he]
  exact ⟨⟨(fun _ ↦ p, fun _ ↦ p), ⟨0, fun _ ↦ ⟨∅, by simp, fun _ hn ↦ (hn rfl).elim⟩⟩,
    fun _ hn ↦ (hn rfl).elim⟩, trivial⟩

instance (p q : X) [ConnectedSpace X] : ConnectedSpace (Space p q) :=
  connectedSpace_iff_univ.mpr (good_univ (b := false) p q isConnected_univ)

instance (p q : X) [PathConnectedSpace X] : PathConnectedSpace (Space p q) :=
  pathConnectedSpace_iff_univ.mpr (good_univ (b := true) p q isPathConnected_univ)

private def LocalGood (b : Bool) (X : Type) [TopologicalSpace X] :=
  ∀ x : X, ∀ s ∈ 𝓝 x, ∃ t ∈ 𝓝 x, Good b t ∧ t ⊆ s

private theorem pi_nhds {ι : Type} (hu : Good b (univ : Set X)) (hl : LocalGood b X)
    {x : ι → X} {s : Set (ι → X)} (hs : s ∈ 𝓝 x) :
    ∃ P : ι → Set X, univ.pi P ∈ 𝓝 x ∧ (∀ i, Good b (P i)) ∧ univ.pi P ⊆ s := by
  classical
  rw [nhds_pi, Filter.mem_pi] at hs
  obtain ⟨J, hJ, t, ht, hts⟩ := hs
  choose V hv hc hs using fun i ↦ hl (x i) (t i) (ht i)
  let P (i : ι) := if i ∈ J then V i else univ
  refine ⟨P, ?_, ?_, ?_⟩
  · apply mem_of_superset (set_pi_mem_nhds (s := V) hJ fun i _ ↦ hv i)
    intro y hy i _
    by_cases e : i ∈ J
    · simpa [P, e] using hy i e
    · simp [P, e]
  · intro i
    dsimp [P]
    split
    · exact hc i
    · exact hu
  · apply Subset.trans _ hts
    intro y hy i hi
    apply hs i
    simpa [P, hi] using hy i trivial

private theorem localGood_space (p q : X) (hu : Good b (univ : Set X)) (hl : LocalGood b X) :
    LocalGood b (Space p q) := by
  intro x U hU
  obtain ⟨W, hw, hs⟩ := (mem_nhds_subtype (carrier p q) x U).mp hU
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hw
  obtain ⟨A, ha, B, hb, hsub⟩ := hw
  obtain ⟨P, hp, hpc, hps⟩ := pi_nhds hu hl ha
  obtain ⟨Q, hq, hqc, hqs⟩ := pi_nhds hu hl hb
  have hbox : (Subtype.val ⁻¹' box P Q : Set (Space p q)) ∈ 𝓝 x :=
    continuous_subtypeVal.continuousAt.preimage_mem_nhds (prod_mem_nhds hp hq)
  exact ⟨_, hbox, good_box hpc hqc ⟨x, mem_of_mem_nhds hbox⟩,
    fun _ hy ↦ hs (hsub ⟨hps hy.1, hqs hy.2⟩)⟩

instance (p q : X) [ConnectedSpace X] [LocallyConnectedSpace X] :
    LocallyConnectedSpace (Space p q) := by
  have hl : LocalGood false X := by
    intro x s hs
    obtain ⟨t, ht, hc, hts⟩ := locallyConnectedSpace_iff_connected_subsets.mp
      inferInstance x s hs
    exact ⟨t, ht, ⟨⟨x, mem_of_mem_nhds ht⟩, hc⟩, hts⟩
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hU
  obtain ⟨t, ht, hc, hts⟩ := localGood_space (b := false) p q isConnected_univ hl x U hU
  exact ⟨t, ht, (show IsConnected t from hc).isPreconnected, hts⟩

instance (p q : X) [PathConnectedSpace X] [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (Space p q) where
  path_connected_basis x := by
    have hl : LocalGood true X := fun y ↦ hasBasis_self.mp (path_connected_basis y)
    exact hasBasis_self.mpr (localGood_space (b := true) p q isPathConnected_univ hl x)

end TopologyByExample.MarkedBranches
