/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Bases
public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.Sequences

/-!
# Countably compact subspaces of powers with a countable dense set

Let a countably compact space be embedded in a power of a metrizable space, in such a way that
some countable subset is dense in the power. Suppose that two disjoint closed sets split the part
over a closed box. Around each point of the countable set in one piece take a basic neighbourhood
missing the other piece. These depend on countably many coordinates altogether. In the
corresponding countable power the images of the two pieces are closed. If the box is connected, the
images meet, and two points with the same image lie in the closure of the same piece. So the
space is connected and locally connected if the metrizable space is.

The multiples of a point of a power of the circle are dense if its coordinates are linearly
independent over the integers, by Kronecker's theorem.

## Main results

* `TopologyByExample.PowerSubspace.isPreconnected_box`
* `TopologyByExample.PowerSubspace.preconnectedSpace`
* `TopologyByExample.PowerSubspace.locallyConnectedSpace`
* `TopologyByExample.PowerSubspace.separableSpace`
* `TopologyByExample.PowerSubspace.dense_nsmul`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PowerSubspace

variable {Y κ M : Type*} [TopologicalSpace Y] [TopologicalSpace M] {i : Y → κ → M} {D : Set Y}

/-- The part over a box is in the closure of the points of the dense set over the open box. -/
private theorem subset_closure (hi : IsInducing i) (hd : Dense (i '' D)) (F : Finset κ)
    {O : κ → Set M} (ho : ∀ k, IsOpen (O k)) :
    {y | ∀ k ∈ F, i y k ∈ closure (O k)} ⊆ closure (D ∩ {y | ∀ k ∈ F, i y k ∈ O k}) := by
  intro y hy
  refine mem_closure_iff.mpr fun N hN hyN ↦ ?_
  obtain ⟨V, hV, rfl⟩ := hi.isOpen_iff.mp hN
  have hc : i y ∈ closure ((F : Set κ).pi O) := by
    rw [closure_pi_set]
    exact hy
  have hopen : IsOpen (V ∩ (F : Set κ).pi O) :=
    hV.inter (isOpen_set_pi F.finite_toSet fun k _ ↦ ho k)
  obtain ⟨_, hp, d, hdD, rfl⟩ := hd.inter_open_nonempty _ hopen (mem_closure_iff.mp hc V hV hyN)
  exact ⟨d, hp.1, hdD, hp.2⟩

/-- The part of a countably compact space over a closed box with connected open sides is connected,
if the space is embedded in a power of a connected metrizable space and has a countable subset
dense in the power. -/
theorem isPreconnected_box [CountablyCompactSpace Y] [MetrizableSpace M] [PreconnectedSpace M]
    (hi : IsInducing i) (hD : D.Countable) (hd : Dense (i '' D)) (F : Finset κ) {O : κ → Set M}
    (ho : ∀ k, IsOpen (O k)) (hO : ∀ k ∈ F, IsPreconnected (O k)) :
    IsPreconnected {y | ∀ k ∈ F, i y k ∈ closure (O k)} := by
  classical
  let P := {y | ∀ k ∈ F, i y k ∈ closure (O k)}
  let W := {y | ∀ k ∈ F, i y k ∈ O k}
  have hik (k : κ) : Continuous fun y ↦ i y k := (continuous_apply k).comp hi.continuous
  have hP : IsClosed P := by
    simp only [P, ofPred_forall]
    exact isClosed_biInter fun k _ ↦ isClosed_closure.preimage (hik k)
  have hW : IsOpen W := by
    have : W = ⋂ k ∈ F, (fun y ↦ i y k) ⁻¹' O k := by ext; simp [W]
    exact this ▸ isOpen_biInter_finset fun k _ ↦ (ho k).preimage (hik k)
  have hWP : W ⊆ P := fun y hy k hk ↦ _root_.subset_closure (hy k hk)
  have hPD : P ⊆ closure (D ∩ W) := subset_closure hi hd F ho
  refine isPreconnected_closed_iff.mpr fun s t hs ht hst hsP htP ↦ ?_
  by_contra hne
  let A := P ∩ s
  let B := P ∩ t
  have hA : IsClosed A := hP.inter hs
  have hB : IsClosed B := hP.inter ht
  have hAB (y) (hyA : y ∈ A) (hyB : y ∈ B) : False := hne ⟨y, hyA.1, hyA.2, hyB.2⟩
  have hbox (d : ↥(D ∩ W ∩ B)) : ∃ (E : Finset κ) (R : κ → Set M),
      (∀ k ∈ E, IsOpen (R k) ∧ i d k ∈ R k) ∧ i ⁻¹' (E : Set κ).pi R ⊆ B := by
    obtain ⟨V, hV, he⟩ := hi.isOpen_iff.mp (hW.inter hA.isOpen_compl)
    have hdV : i d ∈ V := by
      change d.val ∈ i ⁻¹' V
      rw [he]
      exact ⟨d.property.1.2, fun h ↦ hAB _ h d.property.2⟩
    obtain ⟨E, R, hR, hs⟩ := isOpen_pi_iff.mp hV _ hdV
    refine ⟨E, R, hR, fun y hy ↦ ?_⟩
    have hy' : y ∈ W ∩ Aᶜ := he ▸ hs hy
    have hyP := hWP hy'.1
    exact ⟨hyP, (hst hyP).resolve_left fun h ↦ hy'.2 ⟨hyP, h⟩⟩
  choose E R hR hE using hbox
  have : Countable ↥(D ∩ W ∩ B) := ((hD.mono inter_subset_left).mono inter_subset_left).to_subtype
  let J : Set κ := F ∪ ⋃ d, (E d : Set κ)
  have hJ : J.Countable := F.countable_toSet.union (countable_iUnion fun d ↦ (E d).countable_toSet)
  have : Countable J := hJ.to_subtype
  let q : Y → J → M := fun y k ↦ i y k
  have hq : Continuous q := continuous_pi fun k ↦ hik k
  have himage {S : Set Y} (hS : IsClosed S) : IsClosed (q '' S) := by
    have hsc := ((CountablyCompactSpace.isCountablyCompact_univ.of_isClosed_subset hS
      (subset_univ S)).image hq).isSeqCompact
    refine IsSeqClosed.isClosed fun x p hx hp ↦ ?_
    obtain ⟨a, ha, φ, hφ, h⟩ := hsc hx
    exact tendsto_nhds_unique h (hp.comp hφ.tendsto_atTop) ▸ ha
  let C : Set (J → M) := univ.pi fun k ↦ if k.val ∈ F then closure (O k) else univ
  have hC : IsPreconnected C := by
    refine isPreconnected_univ_pi fun k ↦ ?_
    split_ifs with hk
    · exact (hO k hk).closure
    · exact isPreconnected_univ
  have hqC {y} (hy : y ∈ P) : q y ∈ C := by
    intro k _
    dsimp only
    split_ifs with hk
    · exact hy k hk
    · exact mem_univ _
  obtain ⟨a₀, ha₀⟩ := hsP
  obtain ⟨b₀, hb₀⟩ := htP
  have hcover : C ⊆ q '' A ∪ q '' B := by
    intro p hp
    refine closure_minimal (s := q '' (D ∩ W)) ?_ ((himage hA).union (himage hB))
      (mem_closure_iff.mpr ?_)
    · rintro _ ⟨d, hdW, rfl⟩
      have hdP := hWP hdW.2
      exact (hst hdP).imp (fun h ↦ ⟨d, ⟨hdP, h⟩, rfl⟩) fun h ↦ ⟨d, ⟨hdP, h⟩, rfl⟩
    · intro N hN hpN
      let p' : κ → M := fun k ↦ if hk : k ∈ J then p ⟨k, hk⟩ else i a₀ k
      have hres : (fun k : J ↦ p' k) = p := funext fun k ↦ dite_eq_left k.property
      have hc : p' ∈ closure ((F : Set κ).pi O) := by
        rw [closure_pi_set]
        intro k hk
        have hkJ : k ∈ J := .inl hk
        have h := hp ⟨k, hkJ⟩ (mem_univ _)
        dsimp only at h
        rw [ite_eq_left (Finset.mem_coe.mp hk)] at h
        rwa [show p' k = p ⟨k, hkJ⟩ from dite_eq_left hkJ]
      have hV : IsOpen ((fun (z : κ → M) (k : J) ↦ z k) ⁻¹' N) :=
        hN.preimage (continuous_pi fun k ↦ continuous_apply k.val)
      have hne' := mem_closure_iff.mp hc _ hV (show (fun k : J ↦ p' k) ∈ N from hres.symm ▸ hpN)
      obtain ⟨_, hz, d, hdD, rfl⟩ := hd.inter_open_nonempty _
        (hV.inter (isOpen_set_pi F.finite_toSet fun k _ ↦ ho k)) hne'
      exact ⟨q d, hz.1, d, ⟨hdD, hz.2⟩, rfl⟩
  obtain ⟨_, -, ⟨a, ha, rfl⟩, b, hb, hab⟩ := isPreconnected_closed_iff.mp hC _ _ (himage hA)
    (himage hB) hcover ⟨q a₀, hqC ha₀.1, a₀, ha₀, rfl⟩ ⟨q b₀, hqC hb₀.1, b₀, hb₀, rfl⟩
  refine hAB a ha (hB.closure_subset (mem_closure_iff.mpr fun N hN haN ↦ ?_))
  obtain ⟨V, hV, rfl⟩ := hi.isOpen_iff.mp hN
  obtain ⟨G, u, hu, hGV⟩ := isOpen_pi_iff.mp hV _ haN
  have hopen : IsOpen ((⋂ k ∈ G.filter (· ∈ J), (fun y ↦ i y k) ⁻¹' u k) ∩ Aᶜ) :=
    (isOpen_biInter_finset fun k hk ↦
      ((hu k (Finset.mem_filter.mp hk).1).1).preimage (hik k)).inter hA.isOpen_compl
  obtain ⟨d, ⟨hdu, hdA⟩, hdD, hdW⟩ := mem_closure_iff.mp (hPD hb.1) _ hopen ⟨mem_iInter₂.mpr
    fun k hk ↦ by
      obtain ⟨hkG, hkJ⟩ := Finset.mem_filter.mp hk
      have h : i b k = i a k := congrFun hab ⟨k, hkJ⟩
      rw [mem_preimage, h]
      exact (hu k hkG).2, fun h ↦ hAB b h hb⟩
  have hdB : d ∈ B := ⟨hWP hdW, (hst (hWP hdW)).resolve_left fun h ↦ hdA ⟨hWP hdW, h⟩⟩
  let d' : ↥(D ∩ W ∩ B) := ⟨d, ⟨hdD, hdW⟩, hdB⟩
  let p : κ → M := fun k ↦ if k ∈ J then i d k else i a k
  have hp : p ∈ (G : Set κ).pi u ∩ (E d' : Set κ).pi (R d') := by
    refine ⟨fun k hk ↦ ?_, fun k hk ↦ ?_⟩
    · by_cases hkJ : k ∈ J
      · rw [show p k = i d k from ite_eq_left hkJ]
        exact mem_iInter₂.mp hdu k (Finset.mem_filter.mpr ⟨hk, hkJ⟩)
      · rw [show p k = i a k from ite_eq_right hkJ]
        exact (hu k hk).2
    · rw [show p k = i d k from ite_eq_left (.inr (mem_iUnion.mpr ⟨d', hk⟩))]
      exact (hR d' k hk).2
  obtain ⟨_, ⟨hz, hz'⟩, c, -, rfl⟩ := hd.inter_open_nonempty _
    ((isOpen_set_pi G.finite_toSet fun k hk ↦ (hu k hk).1).inter
      (isOpen_set_pi (E d').finite_toSet fun k hk ↦ (hR d' k hk).1)) ⟨p, hp⟩
  exact ⟨c, hGV hz, hE d' hz'⟩

/-- A countably compact space embedded in a power of a connected metrizable space is connected if
some countable subset is dense in the power. -/
theorem preconnectedSpace [CountablyCompactSpace Y] [MetrizableSpace M] [PreconnectedSpace M]
    (hi : IsInducing i) (hD : D.Countable) (hd : Dense (i '' D)) : PreconnectedSpace Y := by
  refine ⟨?_⟩
  have h := isPreconnected_box hi hD hd ∅ (O := fun _ ↦ univ) (fun _ ↦ isOpen_univ) (by simp)
  simpa using h

/-- A countably compact space embedded in a power of a connected, locally connected metrizable
space is locally connected if some countable subset is dense in the power. -/
theorem locallyConnectedSpace [CountablyCompactSpace Y] [MetrizableSpace M] [PreconnectedSpace M]
    [LocallyConnectedSpace M] (hi : IsInducing i) (hD : D.Countable) (hd : Dense (i '' D)) :
    LocallyConnectedSpace Y := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun y N hN ↦ ?_
  rw [hi.nhds_eq_comap, mem_comap] at hN
  obtain ⟨V, hV, hVN⟩ := hN
  obtain ⟨V', hV', hVo, hyV⟩ := mem_nhds_iff.mp hV
  obtain ⟨F, u, hu, hs⟩ := isOpen_pi_iff.mp hVo _ hyV
  have hex (k : κ) : ∃ O : Set M, IsOpen O ∧ i y k ∈ O ∧ IsPreconnected O ∧
      (k ∈ F → closure O ⊆ u k) := by
    by_cases hk : k ∈ F
    · obtain ⟨K, hK, hKc, hKu⟩ := exists_mem_nhds_isClosed_subset ((hu k hk).1.mem_nhds (hu k hk).2)
      obtain ⟨O, hOK, hO, hyO, hOc⟩ :=
        locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹_› _ K hK
      exact ⟨O, hO, hyO, hOc.isPreconnected, fun _ ↦ (closure_minimal hOK hKc).trans hKu⟩
    · exact ⟨univ, isOpen_univ, mem_univ _, isPreconnected_univ, fun h ↦ (hk h).elim⟩
  choose O hO hyO hOc hOu using hex
  refine ⟨_, ?_, isPreconnected_box hi hD hd F hO fun k _ ↦ hOc k, fun z hz ↦
    hVN (hV' (hs fun k hk ↦ hOu k hk (hz k hk)))⟩
  have hn : ∀ᶠ z in 𝓝 y, ∀ k ∈ F, i z k ∈ O k := (eventually_all_finset F).mpr fun k _ ↦
    ((continuous_apply k).comp hi.continuous).continuousAt.eventually_mem ((hO k).mem_nhds (hyO k))
  exact hn.mono fun z hz k hk ↦ _root_.subset_closure (hz k hk)

/-- A space embedded in a power is separable if some countable subset is dense in the power. -/
theorem separableSpace (hi : IsInducing i) (hD : D.Countable) (hd : Dense (i '' D)) :
    SeparableSpace Y := by
  refine ⟨D, hD, fun y ↦ ?_⟩
  rw [hi.closure_eq_preimage_closure_image, hd.closure_eq]
  exact mem_univ _

/-- If the coordinates of a point of a power of the circle are linearly independent over the
integers, its natural multiples are dense. -/
theorem dense_nsmul {z : κ → UnitAddCircle} (hz : LinearIndependent ℤ z) :
    Dense (range fun n : ℕ ↦ n • z) := by
  classical
  refine dense_iff_inter_open.mpr fun U hU ⟨p, hp⟩ ↦ ?_
  obtain ⟨F, u, hu, hs⟩ := isOpen_pi_iff.mp hU p hp
  let e := F.equivFin.symm
  obtain ⟨N, hN⟩ := OpenProblems.Solutions.MooreLSpace.uniformKronecker F.card
    (fun j ↦ z (e j)) (hz.comp _ (Subtype.val_injective.comp e.injective))
    (univ.pi fun j ↦ u (e j)) (isOpen_set_pi finite_univ fun j _ ↦ (hu _ (e j).property).1)
    ⟨fun j ↦ p (e j), fun j _ ↦ (hu _ (e j).property).2⟩
  obtain ⟨m, -, hm⟩ := hN 0
  refine ⟨m • z, hs fun k hk ↦ ?_, m, rfl⟩
  have h := hm (e.symm ⟨k, hk⟩) (mem_univ _)
  simpa using h

end TopologyByExample.PowerSubspace
