/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
import Mathlib.Order.Zorn
import TopologyByExample.Theorems.BiconnectedFiniteRemoval

/-!
# Irreducibility between two points

A nonempty chain of closed connected sets through two points of a compact Hausdorff
space has connected intersection. Indeed, disjoint closed pieces of a separation
would have disjoint open neighbourhoods. Compactness puts a whole member of the
chain in their union, contradicting its connectedness. Zorn's lemma now gives a
minimal continuum between the points.

In a connected T₁ space irreducible between two points, adjoining a deleted point
to a clopen part of its complement gives a closed preconnected set. If this set
contains both endpoints, it must fill the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- No proper closed preconnected subset contains both `p` and `q`. -/
@[expose] public def IrreducibleBetween (p q : X) : Prop :=
  ∀ s : Set X, IsClosed s → IsPreconnected s → p ∈ s → q ∈ s → s = univ

/-- Downward directed intersections of closed preconnected sets in a compact normal
space are preconnected when the indexing type is nonempty. -/
public theorem isPreconnected_iInter_of_directed [CompactSpace X] [NormalSpace X]
    {ι : Type*} [Nonempty ι] {s : ι → Set X} (hc : ∀ i, IsClosed (s i))
    (hp : ∀ i, IsPreconnected (s i)) (hd : Directed (· ⊇ ·) s) :
    IsPreconnected (⋂ i, s i) := by
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_iInter hc)]
  intro a b ha hb hab hdisj
  obtain ⟨u, v, hu, hv, hau, hbv, huv⟩ := normal_separation ha hb hdisj
  obtain ⟨i, hi⟩ := (hu.union hv).isClosed_compl.isCompact.elim_directed_family_closed s hc
    (disjoint_compl_left_iff_subset.mpr (hab.trans (union_subset_union hau hbv))) hd
  rcases (hp i).subset_or_subset hu hv huv (disjoint_compl_left_iff_subset.mp hi) with h | h
  · exact Or.inl fun _ hx ↦ (hab hx).resolve_right fun hxb ↦
      disjoint_left.mp huv (h (iInter_subset s i hx)) (hbv hxb)
  · exact Or.inr fun _ hx ↦ (hab hx).resolve_left fun hxa ↦
      disjoint_left.mp huv (hau hxa) (h (iInter_subset s i hx))

/-- Two points of a compact connected Hausdorff space lie in a subcontinuum
irreducible between them. -/
public theorem exists_irreducibleBetween [CompactSpace X] [T2Space X] [PreconnectedSpace X]
    (p q : X) : ∃ (s : Set X) (_ : IsClosed s) (_ : IsConnected s) (hp : p ∈ s) (hq : q ∈ s),
      IrreducibleBetween (⟨p, hp⟩ : s) ⟨q, hq⟩ := by
  let S : Set (Set X) := {s | IsClosed s ∧ IsPreconnected s ∧ p ∈ s ∧ q ∈ s}
  have hu : univ ∈ S := ⟨isClosed_univ, isPreconnected_univ, trivial, trivial⟩
  obtain ⟨s, -, ⟨hsc, hsp, hp, hq⟩, hmin⟩ := zorn_superset_nonempty S (fun c hc hd hn ↦ by
    have : Nonempty c := hn.to_subtype
    let t : c → Set X := Subtype.val
    have ht (i : c) : IsClosed (t i) := (hc i.property).1
    have hdir : Directed (· ⊇ ·) t := by
      intro i j
      rcases hd.total i.property j.property with h | h
      · exact ⟨i, Subset.rfl, h⟩
      · exact ⟨j, h, Subset.rfl⟩
    exact ⟨⋂ i, t i, ⟨isClosed_iInter ht, isPreconnected_iInter_of_directed ht
      (fun i ↦ (hc i.property).2.1) hdir, mem_iInter.mpr fun i ↦ (hc i.property).2.2.1,
      mem_iInter.mpr fun i ↦ (hc i.property).2.2.2⟩, fun u h ↦ iInter_subset t ⟨u, h⟩⟩) univ hu
  refine ⟨s, hsc, ⟨⟨p, hp⟩, hsp⟩, hp, hq, ?_⟩
  intro u huc hup hpu hqu
  have hi : Subtype.val '' u ∈ S :=
    ⟨hsc.isClosedMap_subtypeVal _ huc, hup.image _ continuous_subtypeVal.continuousOn,
      mem_image_of_mem _ hpu, mem_image_of_mem _ hqu⟩
  have hsub : s ⊆ Subtype.val '' u := hmin hi (Subtype.coe_image_subset _ _)
  apply eq_univ_of_forall
  intro z
  obtain ⟨y, hy, he⟩ := hsub z.property
  exact Subtype.ext he ▸ hy

/-- A Boolean function on a punctured irreducible space which is continuous and
true at each surviving endpoint is true everywhere. -/
public theorem IrreducibleBetween.eq_true_of_continuous [PreconnectedSpace X] [T1Space X]
    {p q : X} (h : IrreducibleBetween p q) (x : X) (f : ({x}ᶜ : Set X) → Bool)
    (hf : Continuous f) (hp : ∀ hx, f ⟨p, hx⟩ = true) (hq : ∀ hx, f ⟨q, hx⟩ = true) :
    ∀ z, f z = true := by
  let U (b : Bool) := Subtype.val '' (f ⁻¹' {b})
  have ho (b) : IsOpen (U b) :=
    isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal _ ((isOpen_discrete _).preimage hf)
  have hm (z : ({x}ᶜ : Set X)) (b : Bool) : z.val ∈ U b ↔ f z = b := by
    constructor
    · rintro ⟨w, hw, he⟩
      exact (Subtype.ext he : w = z) ▸ (show f w = b from hw)
    · exact fun hz ↦ ⟨z, hz, rfl⟩
  have hd : Disjoint (U false) (U true) := by
    apply disjoint_left.mpr
    rintro _ ⟨z, hz, rfl⟩ ht
    exact Bool.false_ne_true ((show f z = false from hz).symm.trans ((hm z true).mp ht))
  have hc : U false ∪ U true = {x}ᶜ := by
    apply Subset.antisymm
    · exact union_subset (Subtype.coe_image_subset _ _) (Subtype.coe_image_subset _ _)
    · intro y hy
      rw [mem_union, hm ⟨y, hy⟩ false, hm ⟨y, hy⟩ true]
      exact (Bool.eq_false_or_eq_true _).symm
  have hs : SeparatedNhds (U false) (U true) :=
    ⟨_, _, ho false, ho true, Subset.rfl, Subset.rfl, hd⟩
  have hpre := isPreconnected_insert_of_separatedPair hc
    ⟨hs.disjoint_closure_right, hs.symm.disjoint_closure_right⟩
  have he : insert x (U true) = (U false)ᶜ := by
    apply Subset.antisymm
    · exact insert_subset (fun hx ↦ (hc.subset (Or.inl hx)) rfl) hd.symm.subset_compl_right
    · intro y hy
      by_cases hyx : y = x
      · exact Or.inl hyx
      · exact Or.inr ((hc.symm.subset hyx).resolve_left hy)
  have hmem (y : X) (hy : ∀ h, f ⟨y, h⟩ = true) : y ∈ insert x (U true) := by
    by_cases hyx : y = x
    · exact Or.inl hyx
    · exact Or.inr ⟨⟨y, hyx⟩, hy hyx, rfl⟩
  have hall := h _ (he.symm ▸ (ho false).isClosed_compl) hpre (hmem p hp) (hmem q hq)
  intro z
  exact (hm z true).mp ((hall.symm.subset (mem_univ z.val)).resolve_left z.property)

end TopologyByExample
