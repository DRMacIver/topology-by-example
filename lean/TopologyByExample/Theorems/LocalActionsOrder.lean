/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.StrongLocalConnected
public import Mathlib.Topology.Order.Basic
import TopologyByExample.Theorems.StrongLocalRegularity
import all TopologyByExample.Theorems.HomogeneousCuts
import all TopologyByExample.Theorems.HomogeneousOrder
import Mathlib.Topology.Order.IntermediateValue

/-!
# An order on a strongly locally homogeneous cut-point space

A three-way cut is determined by any triple it separates, contradicting
local motions fixing that triple. With two sides, moving the cut towards
one of two points gives a separator for the pair. The resulting order
topology agrees with the given topology by strong local homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

open HomogeneousCuts HomogeneousOrder

variable {X : Type*} [TopologicalSpace X]

private theorem side_preimage {p : X} {U : Set X} (h : Side p U) (e : X ≃ₜ X) :
    Side (e.symm p) (e ⁻¹' U) := by
  refine ⟨h.1.preimage e.continuous, ?_, by simpa using h.2.2⟩
  have eq : insert (e.symm p) (e ⁻¹' U) = e ⁻¹' insert p U := by
    ext z
    exact or_congr e.toEquiv.eq_symm_apply Iff.rfl
  rw [eq]
  exact h.2.1.preimage e.continuous

variable [T1Space X] [StronglyLocallyHomogeneousSpace X] [CutPointSpace X]

private theorem no_triple (p : X) : ¬HasTripleCut p := by
  intro h
  obtain ⟨t, U, V, W, hu, hv, hw, huv, huw, hvw, ha, hb, hc⟩ :=
    HasTripleCut.witness dense_univ h
  let a := t.1.val
  let b := t.2.1.val
  let c := t.2.2.val
  have hp : p ∈ ({a}ᶜ ∩ {b}ᶜ ∩ {c}ᶜ : Set X) :=
    ⟨⟨fun e ↦ hu.2.2 (e.symm ▸ ha), fun e ↦ hv.2.2 (e.symm ▸ hb)⟩,
      fun e ↦ hw.2.2 (e.symm ▸ hc)⟩
  obtain ⟨N, hn, hpn, hs, move⟩ := StronglyLocallyHomogeneousSpace.out p _
    ((isOpen_compl_singleton.inter isOpen_compl_singleton).inter isOpen_compl_singleton) hp
  obtain ⟨q, hq, hne⟩ : ∃ q ∈ N, q ≠ p := by
    by_contra! he
    have hn' : N = {p} := Set.ext fun z ↦ ⟨he z, fun e ↦ (show z = p from e).symm ▸ hpn⟩
    have hc' : IsClopen N := ⟨hn'.symm ▸ isClosed_singleton, hn⟩
    exact (hs ((hc'.eq_univ ⟨p, hpn⟩).symm.subset (mem_univ a))).1.1 rfl
  obtain ⟨e, he, fix⟩ := move q hq p hpn
  have hx : p ≠ e.symm p := by rwa [← he, e.symm_apply_apply, he, ne_comm]
  have cross {A : Set X} (hA : Side p A) {x : X} (hxA : x ∈ A) (hex : e x = x) :
      e.symm p ∈ A ∨ e p ∈ A :=
    hA.cross (side_preimage hA e) hx ⟨x, hxA, show e x ∈ A by rwa [hex]⟩
  have u := cross hu ha (fix a fun h ↦ (hs h).1.1 rfl)
  have v := cross hv hb (fix b fun h ↦ (hs h).1.2 rfl)
  have w := cross hw hc (fix c fun h ↦ (hs h).2 rfl)
  rcases u with u | u
  · exact disjoint_left.mp hvw (v.resolve_left (disjoint_left.mp huv u))
      (w.resolve_left (disjoint_left.mp huw u))
  exact disjoint_left.mp hvw (v.resolve_right (disjoint_left.mp huv u))
    (w.resolve_right (disjoint_left.mp huw u))

private theorem ordered_cuts :
    ∃ _ : LinearOrder X, OrderClosedTopology X ∧
      ∀ x : X, IsConnected (Iio x) ∧ IsConnected (Ioi x) := by
  have ht : TwoSides X := by
    intro p
    obtain ⟨L, R, lo, ro, lc, rc, hd, he⟩ :=
      exists_two_of_not_hasTripleCut (CutPointSpace.cut p) (no_triple p)
    exact ⟨L, R, ⟨lo, ro, lc, rc, hd, he⟩⟩
  refine weak_order ht fun p q hpq ↦ ?_
  obtain ⟨L, R, s, hq⟩ := ht.orient hpq.symm
  obtain ⟨a, ha⟩ := s.rc.nonempty
  obtain ⟨N, hn, hpn, hs, move⟩ := StronglyLocallyHomogeneousSpace.out p
    ({q}ᶜ ∩ {a}ᶜ) (isOpen_compl_singleton.inter isOpen_compl_singleton)
    ⟨hpq, (s.swap.ne ha).symm⟩
  obtain ⟨y, hy, hyL⟩ := mem_closure_iff.mp s.mem_closure N hn hpn
  obtain ⟨e, he, fix⟩ := move y hy p hpn
  have hq' := fix q fun h ↦ (hs h).1 rfl
  have ha' := fix a fun h ↦ (hs h).2 rfl
  have hpf : p ∉ e '' insert p R := by
    rintro ⟨z, hz, hz'⟩
    have : z = y := e.injective (hz'.trans he.symm)
    subst z
    exact hz.elim (s.ne hyL) (s.excl hyL)
  have hm := s.swap.contains (s.swap.insert_preconnected.image e e.continuous.continuousOn)
    hpf (show a ∈ e '' insert p R from ⟨a, Or.inr ha, ha'⟩) ha
  exact Separated.pull e ⟨p, R, L, s.swap, hm (mem_image_of_mem _ (mem_insert _ _)),
    by rwa [hq']⟩

omit [T1Space X] [StronglyLocallyHomogeneousSpace X] [CutPointSpace X] in
private theorem order_of_connected_rays [PreconnectedSpace X] [LocallyConnectedSpace X]
    [LinearOrder X] [OrderClosedTopology X]
    (hs : ∀ x : X, IsConnected (Iio x) ∧ IsConnected (Ioi x)) : OrderTopology X := by
  refine ⟨le_antisymm (le_generateFrom fun U h ↦ ?_) ?_⟩
  · obtain ⟨x, rfl | rfl⟩ := h
    · exact isOpen_Ioi
    exact isOpen_Iio
  intro U hu
  refine @isOpen_iff_forall_mem_open X (Preorder.topology X) U |>.mpr fun x hx ↦ ?_
  obtain ⟨W, ⟨hw, hxw, hc⟩, hwu⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hu.mem_nhds hx)
  have s : Split x (Iio x) (Ioi x) :=
    ⟨isOpen_Iio, isOpen_Ioi, (hs x).1, (hs x).2, disjoint_left.mpr fun _ ↦ lt_asymm,
      by ext y; exact ne_iff_lt_or_gt.symm⟩
  obtain ⟨a, ha, hax⟩ := mem_closure_iff.mp s.mem_closure W hw hxw
  obtain ⟨b, hb, hxb⟩ := mem_closure_iff.mp s.swap.mem_closure W hw hxw
  refine ⟨Ioo a b, Ioo_subset_Icc_self.trans ((hc.isPreconnected.Icc_subset ha hb).trans hwu),
    ?_, ⟨hax, hxb⟩⟩
  rw [← Ioi_inter_Iio]
  exact @IsOpen.inter X (Preorder.topology X) _ _
    (isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩) (isOpen_generateFrom_of_mem ⟨b, Or.inr rfl⟩)

omit [T1Space X] [StronglyLocallyHomogeneousSpace X] [CutPointSpace X] in
private theorem urysohn_of_connected_rays [PreconnectedSpace X]
    [LinearOrder X] [OrderClosedTopology X]
    (hs : ∀ x : X, IsConnected (Iio x) ∧ IsConnected (Ioi x)) : T25Space X := by
  have : DenselyOrdered X := by
    refine ⟨fun x y h ↦ ?_⟩
    have s : Split y (Iio y) (Ioi y) :=
      ⟨isOpen_Iio, isOpen_Ioi, (hs y).1, (hs y).2, disjoint_left.mpr fun _ ↦ lt_asymm,
        by ext z; exact ne_iff_lt_or_gt.symm⟩
    exact mem_closure_iff.mp s.mem_closure (Ioi x) isOpen_Ioi h
  have disj {x y : X} (h : x < y) :
      Disjoint ((𝓝 x).lift' closure) ((𝓝 y).lift' closure) := by
    obtain ⟨u, hx, hu⟩ := exists_between h
    obtain ⟨v, huv, hy⟩ := exists_between hu
    apply ((𝓝 x).basis_sets.lift'_closure.disjoint_iff (𝓝 y).basis_sets.lift'_closure).mpr
    refine ⟨Iic u, Iic_mem_nhds hx, Ici v, Ici_mem_nhds hy, ?_⟩
    simp only [id_eq, isClosed_Iic.closure_eq, isClosed_Ici.closure_eq]
    exact disjoint_left.mpr fun _ h₁ h₂ ↦ huv.not_ge (le_trans h₂ h₁)
  exact ⟨fun _ _ h ↦ (lt_or_gt_of_ne h).elim disj fun hg ↦ (disj hg).symm⟩

/-- A T₁ strongly locally homogeneous cut-point space is linearly orderable. -/
public theorem linearlyOrderable_of_slh_cutPoint :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨o, ho, hs⟩ := ordered_cuts (X := X)
  have : T25Space X := urysohn_of_connected_rays hs
  have : RegularSpace X := StrongLocalRegularity.regular
  have : LocallyConnectedSpace X := StronglyLocallyHomogeneousSpace.locallyConnected
    (LocalHomotopy.components_iff.mpr fun x ↦ by
      rw [PreconnectedSpace.connectedComponent_eq_univ]; exact isOpen_univ)
  exact ⟨o, order_of_connected_rays hs⟩

end TopologyByExample.HomeoGroups
