/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.Crossing.Coordinates

/-!
# Connected second-countable subspaces from compact lifts

Above a locally connected continuum in a metric quotient, suppose that countably many
compact second-countable sets together meet each nontrivial fibre. We construct a
connected second-countable subspace through prescribed points whenever pairs in a
single fibre can be joined by such subspaces. The joining subspaces may range
throughout the prescribed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Crossing

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The part of the projected image lying in the chosen continuum. -/
private def over (p : X → Y) (L : Set Y) (S : Set X) : Set L :=
  Subtype.val ⁻¹' (p '' S)

private theorem over_closed {p : X → Y} (hp : IsClosedMap p) {K : Set X}
    (hK : IsClosed K) (L : Set Y) : IsClosed (over p L K) :=
  (hp K hK).preimage continuous_subtypeVal

private theorem closure_over {p : X → Y} (hp : IsClosedMap p) (L : Set Y) (S : Set X) :
    closure (over p L S) ⊆ over p L (closure S) :=
  closure_minimal (preimage_mono (image_mono subset_closure)) (over_closed hp isClosed_closure L)

/-- An open component of the complement touches the removed set inside the
chosen basic neighbourhood. -/
private theorem contact [LocallyConnectedSpace Y] {U A : Set Y} (hu : IsOpen U)
    (hp : IsPreconnected U) (ha : IsClosed A) (hne : (U ∩ A).Nonempty)
    {t : Y} (ht : t ∈ U \ A) :
    (closure (connectedComponentIn (U \ A) t) ∩ (U ∩ A)).Nonempty := by
  let C := connectedComponentIn (U \ A) t
  have hc : IsOpen C := (hu.sdiff ha).connectedComponentIn
  have htc : t ∈ C := mem_connectedComponentIn ht
  by_contra h
  have hs : closure C ∩ U ⊆ C := by
    intro z hz
    have hza : z ∉ A := fun hza ↦ h ⟨z, hz.1, hz.2, hza⟩
    have hpc : IsPreconnected (insert z C) :=
      isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
        (insert_subset hz.1 subset_closure)
    exact hpc.subset_connectedComponentIn (F := U \ A) (x := t) (mem_insert_of_mem _ htc)
      (insert_subset ⟨hz.2, hza⟩ (connectedComponentIn_subset _ _)) (mem_insert _ _)
  obtain ⟨a, hau, haa⟩ := hne
  have hac : a ∈ C := hp.subset_of_closure_inter_subset hc ⟨t, ht.1, htc⟩ hs hau
  exact (connectedComponentIn_subset _ _ hac).2 haa

/-- Lift a contact using closedness, choosing only one point in the closure of a
set of representatives above the component. -/
private theorem lift_contact {p : X → Y} (hp : IsClosedMap p) {L : Set Y}
    {S : Set X} (hs : L ⊆ p '' S) {U A C : Set L}
    (hc : (closure C ∩ (U ∩ A)).Nonempty) :
    ∃ x ∈ closure (S ∩ p ⁻¹' (Subtype.val '' C)), ∃ y ∈ U ∩ A, p x = (y : Y) := by
  obtain ⟨y, hy, hya⟩ := hc
  have hsub : C ⊆ over p L (S ∩ p ⁻¹' (Subtype.val '' C)) := by
    intro z hz
    obtain ⟨w, hw, hwz⟩ := hs z.property
    exact ⟨w, ⟨hw, z, hz, hwz.symm⟩, hwz⟩
  obtain ⟨x, hx, hxy⟩ := closure_over hp L _ (closure_mono hsub hy)
  exact ⟨x, hx, y, hya, hxy⟩

/-- Record a contact for every complementary component at every relevant basic set. -/
private def Contacts (p : X → Y) (L : Set Y) (𝒦 : Set (Set X)) (𝓑 : Set (Set L))
    (S : Set X) : Prop :=
  ∀ K ∈ 𝒦, ∀ U ∈ 𝓑, (U ∩ over p L K).Nonempty →
    ∀ t ∈ U \ over p L K,
      ∃ x ∈ S, x ∈ closure (S ∩ p ⁻¹' (Subtype.val '' connectedComponentIn (U \ over p L K) t)) ∧
        ∃ y ∈ U ∩ over p L K, p x = (y : Y)

private theorem add_contacts {p : X → Y} (hp : IsClosedMap p) {L : Set Y}
    [LocallyConnectedSpace L] [SeparableSpace L]
    {S : Set X} (hs : L ⊆ p '' S) {𝒦 : Set (Set X)} (hc : 𝒦.Countable)
    (hk : ∀ K ∈ 𝒦, IsClosed K) {𝓑 : Set (Set L)} (hb : 𝓑.Countable)
    (hu : ∀ U ∈ 𝓑, IsOpen U ∧ IsPreconnected U) :
    ∃ M : Set X, M.Countable ∧ M ⊆ p ⁻¹' L ∧ Contacts p L 𝒦 𝓑 (S ∪ M) := by
  obtain ⟨R, hr, hden⟩ := exists_countable_dense L
  let I := {i ∈ 𝒦 ×ˢ (𝓑 ×ˢ R) | (i.2.1 ∩ over p L i.1).Nonempty ∧
    i.2.2 ∈ i.2.1 \ over p L i.1}
  have : Countable I := ((hc.prod (hb.prod hr)).mono (sep_subset _ _)).to_subtype
  have pick (i : I) :
      ∃ x ∈ closure (S ∩ p ⁻¹' (Subtype.val ''
        connectedComponentIn (i.val.2.1 \ over p L i.val.1) i.val.2.2)),
      ∃ y ∈ i.val.2.1 ∩ over p L i.val.1, p x = (y : Y) := by
    obtain ⟨ho, hcon⟩ := hu _ i.property.1.2.1
    exact lift_contact hp hs (contact ho hcon (over_closed hp (hk _ i.property.1.1) L)
      i.property.2.1 i.property.2.2)
  choose x hx hy using pick
  refine ⟨range x, countable_range _, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨y, -, he⟩ := hy i
    exact show p (x i) ∈ L from he.symm ▸ y.property
  · intro K hK U hU hne t ht
    have ho : IsOpen (U \ over p L K) := (hu U hU).1.sdiff (over_closed hp (hk K hK) L)
    obtain ⟨z, hz, hzt⟩ := hden.exists_mem_open ho.connectedComponentIn
      ⟨t, mem_connectedComponentIn ht⟩
    let i : I := ⟨(K, U, z), ⟨hK, hU, hz⟩, hne, connectedComponentIn_subset _ _ hzt⟩
    refine ⟨x i, Or.inr (mem_range_self _), ?_, hy i⟩
    rw [connectedComponentIn_eq hzt]
    exact closure_mono (inter_subset_inter (subset_union_left) (Subset.rfl)) (hx i)

/-- A closed countable cover of a compact boundary contains a relative neighbourhood. -/
private theorem find_piece {Z ι : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    [Countable ι] {D : Set Z} (hd : IsClosed D) (hne : D.Nonempty)
    (A : ι → Set Z) (ha : ∀ i, IsClosed (A i)) (hsub : D ⊆ ⋃ i, A i) :
    ∃ i, ∃ z ∈ D, ∃ V : Set Z, IsOpen V ∧ z ∈ V ∧ V ∩ D ⊆ A i := by
  have : CompactSpace D := isCompact_iff_compactSpace.mp hd.isCompact
  have : Nonempty D := hne.to_subtype
  have hcov : ⋃ i, ((↑) : D → Z) ⁻¹' A i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hsub x.property)
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨i, z, hz⟩ := nonempty_interior_of_iUnion_of_closed
    (fun i ↦ (ha i).preimage continuous_subtypeVal) hcov
  obtain ⟨V, hv, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp
    (isOpen_interior (s := ((↑) : D → Z) ⁻¹' A i))
  refine ⟨i, z, z.property, V, hv, show z ∈ Subtype.val ⁻¹' V from he.symm ▸ hz, ?_⟩
  intro y hy
  have h : (⟨y, hy.2⟩ : D) ∈ Subtype.val ⁻¹' V := hy.1
  rw [he] at h
  exact show (⟨y, hy.2⟩ : D) ∈ Subtype.val ⁻¹' A i from interior_subset h

/-- A component off the common boundary which meets one colour belongs to it. -/
private theorem one_colour {Z : Type} [TopologicalSpace Z] {R B C : Set Z}
    (hcov : ∀ y, y ∈ R ∨ y ∈ B) (hc : IsPreconnected C)
    (hmiss : ∀ y ∈ C, y ∉ closure R ∩ closure B) {t : Z} (ht : t ∈ C) (hr : t ∈ R) :
    C ⊆ R := by
  intro y hy
  rcases hcov y with h | h
  · exact h
  obtain ⟨z, hz, hp⟩ := isPreconnected_closed_iff.mp hc (closure R) (closure B)
    isClosed_closure isClosed_closure (fun x _ ↦
      (hcov x).imp (fun h ↦ subset_closure h) (fun h ↦ subset_closure h))
    ⟨t, ht, subset_closure hr⟩ ⟨y, hy, subset_closure h⟩
  exact (hmiss z hz hp).elim

/-- In a basic set seeing the boundary in a single patch, any colour meeting the
basic set must meet the part of the patch in that basic set. -/
private theorem colour_hits_patch {p : X → Y} {L : Set Y} {S A B K : Set X}
    {𝒦 : Set (Set X)} {𝓑 : Set (Set L)}
    (hcon : Contacts p L 𝒦 𝓑 S) (hk : K ∈ 𝒦) (ha : IsClosed A)
    (hcov : ∀ y, y ∈ over p L (S ∩ A) ∨ y ∈ over p L (S ∩ B))
    (hsep : Disjoint (over p L (S ∩ A)) (over p L (S ∩ B)))
    (hs : S ⊆ A ∪ B) (hks : K ∩ p ⁻¹' L ⊆ S)
    {U : Set L} (hu : U ∈ 𝓑) (hne : (U ∩ over p L K).Nonempty)
    (hb : U ∩ (closure (over p L (S ∩ A)) ∩ closure (over p L (S ∩ B))) ⊆ over p L K)
    (hmeet : (U ∩ over p L (S ∩ A)).Nonempty) :
    (U ∩ over p L (K ∩ A)).Nonempty := by
  have from_patch (z : L) (hz : z ∈ U ∩ over p L K) (hza : z ∈ over p L (S ∩ A)) :
      (U ∩ over p L (K ∩ A)).Nonempty := by
    obtain ⟨k, hkk, hkz⟩ := hz.2
    have hkl : p k ∈ L := hkz.symm ▸ z.property
    have hsk := hks ⟨hkk, hkl⟩
    have hka : k ∈ A := (hs hsk).resolve_right fun hkb ↦
      disjoint_left.mp hsep hza ⟨k, ⟨hsk, hkb⟩, hkz⟩
    exact ⟨z, hz.1, k, ⟨hkk, hka⟩, hkz⟩
  obtain ⟨t, ht, hta⟩ := hmeet
  by_cases htk : t ∈ over p L K
  · exact from_patch t ⟨ht, htk⟩ hta
  have ht' : t ∈ U \ over p L K := ⟨ht, htk⟩
  let C := connectedComponentIn (U \ over p L K) t
  have hmono : C ⊆ over p L (S ∩ A) := by
    refine one_colour hcov isPreconnected_connectedComponentIn ?_
      (mem_connectedComponentIn ht') hta
    intro y hy h
    have hyu := connectedComponentIn_subset _ _ hy
    exact hyu.2 (hb ⟨hyu.1, h⟩)
  have hsub : S ∩ p ⁻¹' (Subtype.val '' C) ⊆ A := by
    rintro x ⟨hx, y, hy, hyx⟩
    exact (hs hx).resolve_right fun hxb ↦ disjoint_left.mp hsep (hmono hy)
      ⟨x, ⟨hx, hxb⟩, hyx.symm⟩
  obtain ⟨x, hxs, hx, z, hz, hxz⟩ := hcon K hk U hu hne t ht'
  exact from_patch z hz ⟨x, ⟨hxs, closure_minimal hsub ha hx⟩, hxz⟩

private theorem boundary_absurd {p : X → Y} (hp : IsClosedMap p) {L : Set Y}
    {S A B K : Set X} {𝒦 : Set (Set X)} {𝓑 : Set (Set L)}
    (hcon : Contacts p L 𝒦 𝓑 S) (hb : IsTopologicalBasis 𝓑)
    (hk : K ∈ 𝒦) (hkc : IsClosed K) (ha : IsClosed A)
    (hcov : ∀ y, y ∈ over p L (S ∩ A) ∨ y ∈ over p L (S ∩ B))
    (hsep : Disjoint (over p L (S ∩ A)) (over p L (S ∩ B)))
    (hs : S ⊆ A ∪ B) (hks : K ∩ p ⁻¹' L ⊆ S)
    {V : Set L} (hv : IsOpen V)
    (hbd : V ∩ (closure (over p L (S ∩ A)) ∩ closure (over p L (S ∩ B))) ⊆ over p L K)
    {z : L} (hz : z ∈ V) (hza : z ∈ closure (over p L (S ∩ A)))
    (hzb : z ∈ closure (over p L (S ∩ B))) (hzna : z ∉ over p L (S ∩ A)) : False := by
  have hz' : z ∈ V \ over p L (K ∩ A) := by
    refine ⟨hz, ?_⟩
    rintro ⟨x, ⟨hxk, hxa⟩, hxz⟩
    exact hzna ⟨x, ⟨hks ⟨hxk, show p x ∈ L from hxz.symm ▸ z.property⟩, hxa⟩, hxz⟩
  obtain ⟨U, hu, hzu, huv⟩ := hb.exists_subset_of_mem_open hz'
    (hv.sdiff (over_closed hp (hkc.inter ha) L))
  have hmeet := mem_closure_iff.mp hza U (hb.isOpen hu) hzu
  obtain ⟨y, hyu, hya⟩ := colour_hits_patch hcon hk ha hcov hsep hs hks hu
    ⟨z, hzu, hbd ⟨hz, hza, hzb⟩⟩ (fun _ h ↦ hbd ⟨(huv h.1).1, h.2⟩) hmeet
  exact (huv hyu).2 hya

/-- A separation assigning equal colours over each fibre descends to the continuum.
The common boundary lies in the countable closed cover of exceptional points.
Baire and the chosen contacts exclude it. -/
private theorem no_separation [T2Space Y] {p : X → Y} (hp : IsClosedMap p) {L : Set Y}
    (hl : IsCompact L) (hlc : IsConnected L) {S A B : Set X}
    {𝒦 : Set (Set X)} {𝓑 : Set (Set L)}
    (hcon : Contacts p L 𝒦 𝓑 S) (hb : IsTopologicalBasis 𝓑)
    (hc : 𝒦.Countable) (hk : ∀ K ∈ 𝒦, IsClosed K)
    (hh : ∀ y ∈ L, (p ⁻¹' {y}).Nontrivial → ∃ K ∈ 𝒦, (K ∩ p ⁻¹' {y}).Nonempty)
    (hks : ∀ K ∈ 𝒦, K ∩ p ⁻¹' L ⊆ S)
    (hs : S ⊆ p ⁻¹' L) (hsu : L ⊆ p '' S)
    (ha : IsClosed A) (hb' : IsClosed B) (hcov : S ⊆ A ∪ B)
    (hsep : Disjoint (over p L (S ∩ A)) (over p L (S ∩ B)))
    (hna : (S ∩ A).Nonempty) (hnb : (S ∩ B).Nonempty) : False := by
  have : Countable 𝒦 := hc.to_subtype
  have : CompactSpace L := isCompact_iff_compactSpace.mp hl
  have : PreconnectedSpace L := isPreconnected_iff_preconnectedSpace.mp hlc.isPreconnected
  let R := over p L (S ∩ A)
  let Q := over p L (S ∩ B)
  let D := closure R ∩ closure Q
  have hR : ∀ y : L, y ∈ R ∨ y ∈ Q := by
    intro y
    obtain ⟨x, hx, he⟩ := hsu y.property
    exact (hcov hx).imp (fun h ↦ ⟨x, ⟨hx, h⟩, he⟩) (fun h ↦ ⟨x, ⟨hx, h⟩, he⟩)
  obtain ⟨a, hsa, hAa⟩ := hna
  obtain ⟨b, hsb, hBb⟩ := hnb
  have hD : D.Nonempty := by
    obtain ⟨z, -, hz⟩ := isPreconnected_closed_iff.mp isPreconnected_univ (closure R) (closure Q)
      isClosed_closure isClosed_closure
      (fun y _ ↦ (hR y).imp (fun h ↦ subset_closure h) (fun h ↦ subset_closure h))
      ⟨⟨p a, hs hsa⟩, trivial, subset_closure ⟨a, ⟨hsa, hAa⟩, rfl⟩⟩
      ⟨⟨p b, hs hsb⟩, trivial, subset_closure ⟨b, ⟨hsb, hBb⟩, rfl⟩⟩
    exact ⟨z, hz⟩
  have hsub : D ⊆ ⋃ K : 𝒦, over p L K.val := by
    intro z hz
    obtain ⟨x, hx, hxz⟩ := closure_over hp L _ hz.1
    obtain ⟨y, hy, hyz⟩ := closure_over hp L _ hz.2
    obtain ⟨w, hw, hwz⟩ := hsu z.property
    have hne : (p ⁻¹' {(z : Y)}).Nontrivial := by
      by_cases h : x = w
      · subst x
        by_cases h' : y = w
        · subst y
          have hxa : w ∈ A := closure_minimal inter_subset_right ha hx
          have hxb : w ∈ B := closure_minimal inter_subset_right hb' hy
          exact (disjoint_left.mp hsep (show z ∈ R from ⟨w, ⟨hw, hxa⟩, hwz⟩)
            ⟨w, ⟨hw, hxb⟩, hwz⟩).elim
        exact ⟨y, hyz, w, hwz, h'⟩
      exact ⟨x, hxz, w, hwz, h⟩
    obtain ⟨K, hK, w, hw, hwz⟩ := hh z z.property hne
    exact mem_iUnion.mpr ⟨⟨K, hK⟩, w, hw, hwz⟩
  obtain ⟨K, z, hz, V, hv, hzv, hbd⟩ := find_piece (isClosed_closure.inter isClosed_closure)
    hD (fun K : 𝒦 ↦ over p L K.val) (fun K ↦ over_closed hp (hk _ K.property) L) hsub
  by_cases hza : z ∈ R
  · exact boundary_absurd hp hcon hb K.property (hk _ K.property) hb'
      (fun y ↦ (hR y).symm) hsep.symm (hcov.trans (union_comm _ _).subset) (hks _ K.property)
      hv (by rw [inter_comm (closure (over p L (S ∩ B)))]; exact hbd) hzv hz.2 hz.1
      (disjoint_left.mp hsep hza)
  · exact boundary_absurd hp hcon hb K.property (hk _ K.property) ha hR hsep hcov
      (hks _ K.property) hv hbd hzv hz.1 hz.2 hza

/-- Every connected part of a set with a relative closed separation has one colour. -/
private theorem monochrome {A B T V : Set X}
    (ha : IsClosed A) (hb : IsClosed B) (hcov : T ⊆ A ∪ B)
    (hdis : ¬(T ∩ (A ∩ B)).Nonempty) (hsub : V ⊆ T) (hv : IsPreconnected V) :
    V ⊆ A ∨ V ⊆ B := by
  by_contra h
  push Not at h
  obtain ⟨x, hx, hxa⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hyb⟩ := not_subset.mp h.2
  obtain ⟨z, hz, hza, hzb⟩ := isPreconnected_closed_iff.mp hv _ _ ha hb (hsub.trans hcov)
    ⟨y, hy, (hcov (hsub hy)).resolve_right hyb⟩ ⟨x, hx, (hcov (hsub hx)).resolve_left hxa⟩
  exact hdis ⟨z, hsub hz, hza, hzb⟩

/-- Each colour present after joining the marked pairs was already present before. -/
private theorem colour_hit {ι : Type} {A B S T : Set X} {V : ι → Set X}
    (ht : T = ⋃₀ insert S (range V)) (ha : IsClosed A) (hb : IsClosed B)
    (hcov : T ⊆ A ∪ B) (hdis : ¬(T ∩ (A ∩ B)).Nonempty)
    (hv : ∀ i, IsConnected (V i)) (hvS : ∀ i, (V i ∩ S).Nonempty)
    (hne : (T ∩ A).Nonempty) : (S ∩ A).Nonempty := by
  obtain ⟨x, hxt, hxa⟩ := hne
  obtain ⟨K, hk, hxk⟩ := mem_sUnion.mp (ht ▸ hxt)
  rcases mem_insert_iff.mp hk with rfl | ⟨i, rfl⟩
  · exact ⟨x, hxk, hxa⟩
  have hs : V i ⊆ T := ht.symm ▸
    fun _ hx ↦ mem_sUnion_of_mem hx (mem_insert_of_mem _ (mem_range_self i))
  rcases monochrome ha hb hcov hdis hs (hv i).isPreconnected with h | h
  · obtain ⟨y, hyv, hys⟩ := hvS i
    exact ⟨y, hys, h hyv⟩
  exact (hdis ⟨x, hxt, hxa, h hxk⟩).elim

section

variable [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]

/-- Connect countably many pairs within fibres. The selected pairs are dense in the
relation on the representatives, so every relative closed separation descends. -/
private theorem connect_pairs [T2Space Y] {p : X → Y} (hp : IsClosedMap p)
    {L : Set Y} (hl : IsCompact L) (hlc : IsConnected L)
    {S W : Set X} (hW : p ⁻¹' L ⊆ W)
    (hjoin : ∀ y ∈ L, ∀ x ∈ p ⁻¹' {y}, ∀ z ∈ p ⁻¹' {y},
      ∃ T : Set X, T ⊆ W ∧ x ∈ T ∧ z ∈ T ∧ IsConnected T ∧ SecondCountableTopology T)
    {𝒦 : Set (Set X)} {𝓑 : Set (Set L)}
    (hcon : Contacts p L 𝒦 𝓑 S) (hb : IsTopologicalBasis 𝓑)
    (hc : 𝒦.Countable) (hk : ∀ K ∈ 𝒦, IsClosed K)
    (hh : ∀ y ∈ L, (p ⁻¹' {y}).Nontrivial → ∃ K ∈ 𝒦, (K ∩ p ⁻¹' {y}).Nonempty)
    (hks : ∀ K ∈ 𝒦, K ∩ p ⁻¹' L ⊆ S) (hs : S ⊆ p ⁻¹' L) (hsu : L ⊆ p '' S)
    [SecondCountableTopology S] :
    ∃ T : Set X, T ⊆ W ∧ S ⊆ T ∧ IsConnected T ∧ SecondCountableTopology T := by
  let H := {q : S × S | p q.1 = p q.2}
  obtain ⟨E, hce, he, hde⟩ := exists_countable_dense_subset H
  have : Countable E := hce.to_subtype
  choose V hvw h1 h2 hvc hvs using fun i : E ↦
    hjoin (p i.val.2) (hs i.val.2.property) i.val.1 (he i.property) i.val.2 rfl
  let T := ⋃₀ insert S (range V)
  have hst : S ⊆ T := fun _ hx ↦ mem_sUnion_of_mem hx (mem_insert _ _)
  have hvt (i : E) : V i ⊆ T :=
    fun _ hx ↦ mem_sUnion_of_mem hx (mem_insert_of_mem _ (mem_range_self i))
  have hvs' (i : E) : (V i ∩ S).Nonempty := ⟨i.val.1, h1 i, i.val.1.property⟩
  refine ⟨T, ?_, hst, ⟨?_, ?_⟩, ?_⟩
  · refine sUnion_subset fun Z hZ ↦ ?_
    rcases mem_insert_iff.mp hZ with rfl | ⟨i, rfl⟩
    · exact hs.trans hW
    exact hvw i
  · obtain ⟨y, hy⟩ := hlc.nonempty
    obtain ⟨x, hx, -⟩ := hsu hy
    exact ⟨x, hst hx⟩
  · refine isPreconnected_closed_iff.mpr fun A B ha hb' hcov hta htb ↦ ?_
    by_contra hdis
    have hsa := colour_hit (V := V) (S := S) rfl ha hb' hcov hdis hvc hvs' hta
    have hsb := colour_hit (V := V) (S := S) rfl hb' ha (hcov.trans (union_comm _ _).subset)
      (by rw [inter_comm B A]; exact hdis) hvc hvs' htb
    apply no_separation hp hl hlc hcon hb hc hk hh hks hs hsu ha hb' (hst.trans hcov) _ hsa hsb
    let R := ((↑) : S → X) ⁻¹' A
    let Q := ((↑) : S → X) ⁻¹' B
    have hr : IsClosed R := ha.preimage continuous_subtypeVal
    have hq : IsClosed Q := hb'.preimage continuous_subtypeVal
    have hsub : E ⊆ R ×ˢ R ∪ Q ×ˢ Q := by
      intro q hq'
      let i : E := ⟨q, hq'⟩
      rcases monochrome ha hb' hcov hdis (hvt i) (hvc i).isPreconnected with h | h
      · exact Or.inl ⟨h (h1 i), h (h2 i)⟩
      exact Or.inr ⟨h (h1 i), h (h2 i)⟩
    have hrel := hde.trans (closure_minimal hsub ((hr.prod hr).union (hq.prod hq)))
    refine disjoint_left.mpr ?_
    rintro z ⟨x, ⟨hx, hxa⟩, hxz⟩ ⟨y, ⟨hy, hyb⟩, hyz⟩
    have heq : ((⟨x, hx⟩, ⟨y, hy⟩) : S × S) ∈ H := hxz.trans hyz.symm
    rcases hrel heq with h | h
    · exact hdis ⟨y, hst hy, h.2, hyb⟩
    exact hdis ⟨x, hst hx, hxa, h.1⟩
  · refine secondCountable_sUnion ((countable_range V).insert S) fun Z hZ ↦ ?_
    rcases mem_insert_iff.mp hZ with rfl | ⟨i, rfl⟩
    · infer_instance
    exact hvs i

/-- Adjoin a countable list of points by treating them as singleton subspaces. -/
private theorem secondCountable_insert_points {S D : Set X}
    [SecondCountableTopology S] (hd : D.Countable) :
    SecondCountableTopology (S ∪ D : Set X) := by
  let 𝒟 := (fun x ↦ ({x} : Set X)) '' D
  have he : S ∪ D = ⋃₀ insert S 𝒟 := by
    rw [sUnion_insert, sUnion_image]
    simp
  rw [he]
  refine secondCountable_sUnion ((hd.image _).insert S) fun K hk ↦ ?_
  rcases mem_insert_iff.mp hk with rfl | ⟨x, -, rfl⟩
  · infer_instance
  infer_instance

/-- Compact lift lemma. Above a compact connected locally connected set, suppose that
countably many compact second-countable sets together meet every nontrivial fibre, and
that pairs in individual fibres can be joined by connected second-countable subspaces
inside a prescribed region. Any countable set of points above the given set can then
be included in one connected second-countable subspace of the same region. -/
theorem compact_lift {Y : Type} [MetricSpace Y] [CompactSpace Y]
    {p : X → Y} (hp : Continuous p) (hs : Function.Surjective p)
    {L : Set Y} (hL : IsCompact L) (hconn : IsConnected L) [LocallyConnectedSpace L]
    {W : Set X} (hW : p ⁻¹' L ⊆ W)
    (hjoin : ∀ y ∈ L, ∀ x ∈ p ⁻¹' {y}, ∀ z ∈ p ⁻¹' {y},
      ∃ T : Set X, T ⊆ W ∧ x ∈ T ∧ z ∈ T ∧ IsConnected T ∧ SecondCountableTopology T)
    {𝒦 : Set (Set X)} (hc : 𝒦.Countable)
    (hk : ∀ K ∈ 𝒦, IsCompact K ∧ SecondCountableTopology K)
    (hh : ∀ y ∈ L, (p ⁻¹' {y}).Nontrivial → ∃ K ∈ 𝒦, (K ∩ p ⁻¹' {y}).Nonempty)
    {D : Set X} (hd : D.Countable) (hsd : D ⊆ p ⁻¹' L) :
    ∃ T : Set X, T ⊆ W ∧ D ⊆ T ∧ IsConnected T ∧ SecondCountableTopology T := by
  let Z := {x | (p ⁻¹' {p x}).Subsingleton}
  have hz : SecondCountableTopology Z :=
    (inducing_singletons hp hp.isClosedMap
      (S := Z) fun x hx z he ↦ hx (show z ∈ p ⁻¹' {p x} from he) rfl).secondCountableTopology
  let R := ⋃₀ insert Z 𝒦
  have : SecondCountableTopology R := by
    refine secondCountable_sUnion (hc.insert Z) fun K hK ↦ ?_
    rcases mem_insert_iff.mp hK with rfl | h
    · exact hz
    exact (hk K h).2
  let S := (R ∩ p ⁻¹' L) ∪ D
  have : SecondCountableTopology (R ∩ p ⁻¹' L : Set X) :=
    (IsEmbedding.inclusion inter_subset_left).secondCountableTopology
  have : SecondCountableTopology S := secondCountable_insert_points hd
  have hks : ∀ K ∈ 𝒦, K ∩ p ⁻¹' L ⊆ S :=
    fun _ hK _ hx ↦ Or.inl ⟨mem_sUnion_of_mem hx.1 (mem_insert_of_mem _ hK), hx.2⟩
  have hsu : L ⊆ p '' S := by
    intro y hy
    by_cases h : (p ⁻¹' {y}).Nontrivial
    · obtain ⟨K, hK, w, hw, hw'⟩ := hh y hy h
      have he : p w = y := hw'
      exact ⟨w, hks K hK ⟨hw, show p w ∈ L from he.symm ▸ hy⟩, he⟩
    obtain ⟨x, rfl⟩ := hs y
    have hx : x ∈ Z := not_nontrivial_iff.mp h
    exact ⟨x, Or.inl ⟨mem_sUnion_of_mem hx (mem_insert _ _), hy⟩, rfl⟩
  obtain ⟨𝓑, hbo, hbc, hb⟩ := (IsTopologicalBasis.isOpen_isPreconnected
    (α := L)).exists_countable
  have hkc : ∀ K ∈ 𝒦, IsClosed K := fun K hK ↦ (hk K hK).1.isClosed
  obtain ⟨M, hm, hms, hcon⟩ :=
    add_contacts hp.isClosedMap hsu hc hkc hbc (fun _ h ↦ hbo h)
  have : SecondCountableTopology (S ∪ M : Set X) := secondCountable_insert_points hm
  have hsub : S ∪ M ⊆ p ⁻¹' L := union_subset (union_subset inter_subset_right hsd) hms
  obtain ⟨T, hw, hst, ht, hsc⟩ :=
    connect_pairs hp.isClosedMap hL hconn hW hjoin hcon hb hc hkc hh
      (fun K hK ↦ (hks K hK).trans subset_union_left) hsub
      (hsu.trans (image_mono subset_union_left))
  exact ⟨T, hw, fun _ hx ↦ hst (Or.inl (Or.inr hx)), ht, hsc⟩

end

end TopologyByExample.Crossing
