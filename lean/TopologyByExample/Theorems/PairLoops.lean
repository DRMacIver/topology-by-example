/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Topology.Homotopy.Product
import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.OrderExtra

/-!
# Small loops, powers and clopen bases

Study semilocal simple connectedness under retractions, sums and products.
A clopen basis forces all positive homotopy groups to vanish, even without
a separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem contract_image {x : X} {y : Y} (p : Path x x) (q : Path y y)
    (f : C(X, Y)) (hf : f x = y) (hp : p.Homotopic (Path.refl x))
    (he : ∀ t, f (p t) = q t) : q.Homotopic (Path.refl y) := by
  exact loop_map p q f hf.symm hp fun t ↦ (he t).symm

private theorem contract_section (i : C(X, Y)) (r : C(Y, X)) (hir : LeftInverse r i)
    (x : X) (s : Set Y)
    (hc : ∀ p : Path (i x) (i x), (∀ t, p t ∈ s) → p.Homotopic (Path.refl (i x)))
    (p : Path x x) (hp : ∀ t, i (p t) ∈ s) : p.Homotopic (Path.refl x) :=
  contract_image _ p r (hir x) (hc (p.map i.continuous) hp) (fun t ↦ hir (p t))

/-- A retract of a semilocally simply connected space is semilocally simply connected. -/
theorem SemiSimple.of_retract (h : SemiSimple Y) (i : C(X, Y)) (r : C(Y, X))
    (hir : LeftInverse r i) : SemiSimple X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h (i x)
  exact ⟨_, i.continuous.continuousAt.preimage_mem_nhds hs, contract_section i r hir x s hc⟩

private theorem semiSimple_open_retract (h : SemiSimple X) (i : C(X, Y)) (r : C(Y, X))
    (hir : LeftInverse r i) (hi : IsOpenMap i) (x : X) :
    ∃ s ∈ 𝓝 (i x), ∀ p : Path (i x) (i x),
      (∀ t, p t ∈ s) → p.Homotopic (Path.refl (i x)) := by
  obtain ⟨s, hs, hc⟩ := h (r (i x))
  refine ⟨i '' s, hi.image_mem_nhds (hir x ▸ hs), fun p hp ↦ ?_⟩
  refine contract_image (p.map r.continuous) p i (congrArg i (hir x)) (hc _ ?_) ?_
  · intro t
    change r (p t) ∈ s
    obtain ⟨z, hz, he⟩ := hp t
    rwa [← he, hir z]
  · intro t
    change i (r (p t)) = p t
    obtain ⟨z, _, he⟩ := hp t
    rw [← he, hir z]

/-- A sum is semilocally simply connected exactly when both summands are. -/
theorem sum_semiSimple_iff : SemiSimple (X ⊕ Y) ↔ SemiSimple X ∧ SemiSimple Y := by
  let l : C(X, X ⊕ Y) := ⟨Sum.inl, continuous_inl⟩
  let r : C(Y, X ⊕ Y) := ⟨Sum.inr, continuous_inr⟩
  let L (x : X) : C(X ⊕ Y, X) :=
    ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
  let R (y : Y) : C(X ⊕ Y, Y) :=
    ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
  constructor
  · exact fun h ↦ ⟨fun x ↦ h.of_retract l (L x) (fun _ ↦ rfl) x,
      fun y ↦ h.of_retract r (R y) (fun _ ↦ rfl) y⟩
  · rintro ⟨hx, hy⟩ (x | y)
    · exact semiSimple_open_retract hx l (L x) (fun _ ↦ rfl) isOpenMap_inl x
    · exact semiSimple_open_retract hy r (R y) (fun _ ↦ rfl) isOpenMap_inr y

/-- A product of two semilocally simply connected spaces is semilocally simply connected. -/
theorem SemiSimple.prod (hx : SemiSimple X) (hy : SemiSimple Y) : SemiSimple (X × Y) := by
  rintro ⟨x, y⟩
  obtain ⟨s, hs, hc⟩ := hx x
  obtain ⟨t, ht, hd⟩ := hy y
  refine ⟨s ×ˢ t, prod_mem_nhds hs ht, fun p hp ↦ ?_⟩
  obtain ⟨H⟩ := hc (p.map continuous_fst) fun u ↦ (hp u).1
  obtain ⟨K⟩ := hd (p.map continuous_snd) fun u ↦ (hp u).2
  exact ⟨Path.Homotopic.prodHomotopy H K⟩

/-- Semilocal simple connectedness of a product of nonempty spaces is factorwise. -/
theorem prod_semiSimple_iff [Nonempty X] [Nonempty Y] :
    SemiSimple (X × Y) ↔ SemiSimple X ∧ SemiSimple Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine ⟨fun h ↦ ⟨?_, ?_⟩, fun h ↦ h.1.prod h.2⟩
  · exact h.of_retract ⟨fun z ↦ (z, y), continuous_id.prodMk continuous_const⟩
      ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl)
  · exact h.of_retract ⟨fun z ↦ (x, z), continuous_const.prodMk continuous_id⟩
      ⟨Prod.snd, continuous_snd⟩ (fun _ ↦ rfl)

private theorem trivial_piOne [hfin : FiniteFundamentalGroupSpace X]
    [htf : TorsionFreeFundamentalGroupSpace X] (x : X) (g : FundamentalGroup X x) :
    g = 1 := by
  have := hfin.out x
  exact htf.out x g (orderOf g) (orderOf_pos g).ne' (pow_orderOf_eq_one g)

private theorem null_loop [FiniteFundamentalGroupSpace X] [TorsionFreeFundamentalGroupSpace X]
    (x : X) (p : Path x x) : p.Homotopic (Path.refl x) := by
  have he : (⟦p⟧ : Path.Homotopic.Quotient x x) = ⟦Path.refl x⟧ :=
    congrArg CategoryTheory.End.asHom (trivial_piOne x (.of ⟦p⟧))
  exact Quotient.exact he

/-- Finite torsion-free fundamental groups suffice for semilocal simple connectedness. -/
theorem semiSimple_of_finite_torsionFree [FiniteFundamentalGroupSpace X]
    [TorsionFreeFundamentalGroupSpace X] : SemiSimple X :=
  fun x ↦ ⟨univ, Filter.univ_mem, fun p _ ↦ null_loop x p⟩

/-- Finite torsion-free fundamental groups are abelian. -/
theorem abelian_of_finite_torsionFree [FiniteFundamentalGroupSpace X]
    [TorsionFreeFundamentalGroupSpace X] : AbelianFundamentalGroupSpace X :=
  ⟨fun x a b ↦ (trivial_piOne x (a * b)).trans (trivial_piOne x (b * a)).symm⟩

private theorem subsingleton_of_loops (x : X) (hp : ∀ p : Path x x, p.Homotopic (Path.refl x)) :
    Subsingleton (FundamentalGroup X x) := by
  have he : ∀ g : FundamentalGroup X x, g = 1 := by
    rintro ⟨p⟩
    change CategoryTheory.End.of p = CategoryTheory.End.of ⟦Path.refl x⟧
    congr 1
    exact Quotient.inductionOn p fun γ ↦ Quotient.sound (hp γ)
  exact ⟨fun a b ↦ (he a).trans (he b).symm⟩

private theorem trivial_of_power (h : SemiSimple (ℕ → X)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  obtain ⟨s, hs, hc⟩ := h fun _ ↦ x
  rw [nhds_pi, Filter.mem_pi] at hs
  obtain ⟨F, hF, U, hU, hsub⟩ := hs
  obtain ⟨n, hn⟩ := hF.exists_notMem
  let i : C(X, ℕ → X) := ⟨fun z m ↦ if m = n then z else x, continuous_pi fun m ↦ by
    by_cases hm : m = n
    · simp only [ite_eq_left hm]
      exact continuous_id
    · simp only [ite_eq_right hm]
      exact continuous_const⟩
  let r : C(ℕ → X, X) := ⟨fun u ↦ u n, continuous_apply n⟩
  have hir : LeftInverse r i := fun z ↦ ite_eq_left rfl
  have hix : i x = fun _ ↦ x := by ext; simp [i]
  rw [← hix] at hc
  have hp : ∀ p : Path x x, p.Homotopic (Path.refl x) := by
    intro p
    apply contract_section i r hir x s hc p
    intro t
    apply hsub
    intro m hm
    change (if m = n then p t else x) ∈ U m
    rw [ite_eq_right (show m ≠ n by exact fun he ↦ hn (he ▸ hm))]
    exact mem_of_mem_nhds (hU m)
  exact subsingleton_of_loops x hp

/-- A countable power is semilocally simply connected precisely when each fundamental group
of its factor is finite and torsion-free, equivalently trivial. -/
theorem semiSimple_piNat_iff :
    SemiSimple (ℕ → X) ↔ FiniteFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace X := by
  constructor
  · intro h
    have := trivial_of_power h
    exact ⟨⟨fun x ↦ inferInstance⟩, ⟨fun _ _ _ _ _ ↦ Subsingleton.elim _ _⟩⟩
  · rintro ⟨hfin, htf⟩ x
    refine ⟨univ, Filter.univ_mem, fun p _ ↦ ?_⟩
    exact ⟨Path.Homotopic.piHomotopy (fun n ↦ p.map (continuous_apply n))
      (fun n ↦ Path.refl (x n)) fun n ↦ (null_loop (x n) _).some⟩

section Clopen

variable [ZeroDimensionalSpace X]

private theorem indistinguishable [PreconnectedSpace Y] (f : C(Y, X)) (y z : Y) :
    Inseparable (f y) (f z) := by
  have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
    (inferInstance : ZeroDimensionalSpace X)
  apply hb.inseparable_iff.mpr
  intro s hs
  change IsClopen s at hs
  change y ∈ f ⁻¹' s ↔ z ∈ f ⁻¹' s
  rcases isClopen_iff.mp (hs.preimage f.continuous) with h | h <;> simp [h]

private theorem trivial_cube (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  have h (p : GenLoop (Fin n) X x) (z : Fin n → I) : Inseparable (p.val z) x := by
    have he := p.property (fun _ ↦ 0) ⟨⟨0, hn⟩, Or.inl rfl⟩
    simpa only [he] using indistinguishable p.val z (fun _ ↦ 0)
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  refine ⟨{
    toFun := fun u ↦ if u.1 = 0 then p.val u.2 else q.val u.2
    continuous_toFun := ?_
    map_zero_left := fun _ ↦ ite_eq_left rfl
    map_one_left := fun _ ↦ ite_eq_right one_ne_zero
    prop' := ?_
  }⟩
  · refine (continuous_congr_of_inseparable (g := fun _ ↦ x) ?_).mpr continuous_const
    intro u
    split
    · exact h p _
    · exact h q _
  · intro t z hz
    change (if t = 0 then p.val z else q.val z) = p.val z
    simp only [p.property z hz, q.property z hz, ite_self]

private theorem trivial_fundamental (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := trivial_cube x 1 Nat.one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton

/-- A clopen basis forces the fundamental group at every basepoint to be finite. -/
theorem finite_of_zeroDimensional : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_fundamental x; infer_instance⟩

/-- A clopen basis forces the fundamental group at every basepoint to be abelian. -/
theorem abelian_of_zeroDimensional : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (trivial_fundamental x).allEq _ _⟩

/-- A clopen basis forces the fundamental group at every basepoint to be torsion-free. -/
theorem torsionFree_of_zeroDimensional : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (trivial_fundamental x).allEq _ _⟩

/-- A space with a clopen basis is aspherical. -/
theorem aspherical_of_zeroDimensional : AsphericalSpace X :=
  ⟨fun x n hn ↦ trivial_cube x n (lt_of_lt_of_le (by decide : 0 < 2) hn)⟩

end Clopen

private theorem cancel_path {x y : X} (p : Path x x) (q : Path x y)
    (h : (p.trans q).Homotopic (q.trans (Path.refl y))) :
    p.Homotopic (Path.refl x) := by
  have h₁ := (Path.Homotopic.trans_refl p).symm
  have h₂ := (Path.Homotopic.refl p).hcomp (Path.Homotopic.trans_symm q).symm
  have h₃ := (Path.Homotopic.trans_assoc p q q.symm).symm
  have h₄ := (h.trans (Path.Homotopic.trans_refl q)).hcomp (Path.Homotopic.refl q.symm)
  exact (((h₁.trans h₂).trans h₃).trans h₄).trans (Path.Homotopic.trans_symm q)

/-- If neighbourhood inclusions are nullhomotopic, small loops contract fixing their endpoints. -/
theorem semiSimple_of_semiContractible (h : SemiContractible X) : SemiSimple X := by
  intro x
  obtain ⟨s, hs, y, ⟨H⟩⟩ := h x
  refine ⟨s, hs, fun p hp ↦ ?_⟩
  let hx := mem_of_mem_nhds hs
  exact cancel_path p (H.evalAt ⟨x, hx⟩)
    (Path.Homotopic.map_trans_evalAt H (liftLoop p hx hp))

private theorem orderable_loop {x : X}
    (ho : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (p : Path x x) :
    p.Homotopic (Path.refl x) := by
  have := linearlyOrderable_subsingleton_homotopyGroup ho x 1
  have : Subsingleton (FundamentalGroup X x) :=
    (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton
  have he : (⟦p⟧ : Path.Homotopic.Quotient x x) = ⟦Path.refl x⟧ :=
    congrArg CategoryTheory.End.asHom
      (Subsingleton.elim (CategoryTheory.End.of ⟦p⟧ : FundamentalGroup X x) 1)
  exact Quotient.exact he

/-- A linearly orderable neighbourhood contracts each of its loops. -/
theorem semiSimple_of_locallyOrderable [h : LocallyOrderableSpace X] : SemiSimple X := by
  intro x
  obtain ⟨s, hs, ho⟩ := h.out x
  refine ⟨s, hs, fun p hp ↦ ?_⟩
  exact contract_image (liftLoop p (mem_of_mem_nhds hs) hp) p
    ⟨Subtype.val, continuous_subtypeVal⟩ rfl (orderable_loop ho _) (fun _ ↦ rfl)

/-- The topology of a compact GO-space is the order topology. -/
theorem orderable_of_compact_go [CompactSpace X] [h : GeneralizedOrderedSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨o, ho⟩ := h.out
  refine ⟨o, ⟨?_⟩⟩
  have hc : Continuous[‹TopologicalSpace X›, Preorder.topology X] id := by
    apply continuous_id_of_le
    apply le_generateFrom
    rintro _ ⟨a, rfl | rfl⟩
    · exact SatV1.isOpen_Ioi_of_convex_nhds ho a
    · exact SatV1.isOpen_Iio_of_convex_nhds ho a
  have ht : @T2Space X (Preorder.topology X) := by
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    infer_instance
  have he := @Continuous.isClosedEmbedding X X _ (Preorder.topology X) _ ht id hc injective_id
  have hi := @IsClosedEmbedding.isInducing X X id _ (Preorder.topology X) he
  exact (@IsInducing.eq_induced X X _ (Preorder.topology X) id hi).trans
    (@induced_id X (Preorder.topology X))

private theorem trivial_go [GeneralizedOrderedSpace X] (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  have hloop (p : Path x x) : p.Homotopic (Path.refl x) := by
    have : CompactSpace (range p) := isCompact_iff_compactSpace.mp
      (isCompact_range p.continuous)
    have : GeneralizedOrderedSpace (range p) :=
      generalizedOrdered_of_embedding IsEmbedding.subtypeVal
    have hx : x ∈ range p := ⟨0, p.source⟩
    exact contract_image (liftLoop p hx (fun t ↦ mem_range_self t)) p
      ⟨Subtype.val, continuous_subtypeVal⟩ rfl
      (orderable_loop orderable_of_compact_go _) (fun _ ↦ rfl)
  exact subsingleton_of_loops x hloop

/-- The fundamental groups of a GO-space are finite. -/
theorem finite_of_go [GeneralizedOrderedSpace X] : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_go x; infer_instance⟩

/-- The fundamental groups of a GO-space are torsion-free. -/
theorem torsionFree_of_go [GeneralizedOrderedSpace X] : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (trivial_go x).allEq _ _⟩

private theorem principal_contractible (x : X) :
    ContractibleSpace (saturation ({x} : Set X)) := by
  have : HasFocalPoint (saturation ({x} : Set X)) := by
    refine ⟨⟨x, mem_saturation_singleton x⟩, fun y ↦ (subtype_specializes_iff _ _).mpr ?_⟩
    exact specLE_iff_specializes.mp (show SpecLE x y.val by
      simpa only [saturation_singleton_eq, mem_ofPred_eq] using y.property)
  exact HasFocalPoint.contractible

private theorem principal_subset {s : Set X} {x : X} (hs : IsOpen s) (hx : x ∈ s) :
    saturation ({x} : Set X) ⊆ s := by
  rw [saturation_singleton_eq]
  exact fun _ hy ↦ specLE_iff_forall_isOpen.mp hy _ hs hx

/-- Open principal upper sets give a basis of contractible neighbourhoods in a B-space. -/
theorem local_of_bSpace [h : BSpace X] : LocalContractible X := by
  intro x u hu
  obtain ⟨v, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨y, hy, ho, he⟩ := h.exists_open_saturation _ hv _ hx
  exact ⟨_, ho.mem_nhds he, ho, (principal_subset hv hy).trans hvu, principal_contractible y⟩

private theorem contractible_basis [h : CSpace X] (x : X) {u : Set X} (hu : u ∈ 𝓝 x) :
    ∃ v ∈ 𝓝 x, v ⊆ u ∧ ContractibleSpace v := by
  obtain ⟨v, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨y, hy, he⟩ := h.exists_mem_interior_saturation _ hv _ hx
  exact ⟨_, mem_interior_iff_mem_nhds.mp he, (principal_subset hv hy).trans hvu,
    principal_contractible y⟩

/-- In a C-space every point has a contractible neighbourhood. -/
theorem weak_of_cSpace [CSpace X] : WeakLocalContractible X := by
  intro x
  obtain ⟨v, hv, _, hc⟩ := contractible_basis x (u := univ) Filter.univ_mem
  exact ⟨v, hv, hc⟩

/-- In a C-space every neighbourhood contains a neighbourhood contracting inside it. -/
theorem lc_of_cSpace [CSpace X] : LocallyContractibleSpace X := by
  intro x u hu
  obtain ⟨v, hv, hsub, hc⟩ := contractible_basis x hu
  exact ⟨v, hsub, hv, (id_nullhomotopic v).comp_right (ContinuousMap.inclusion hsub)⟩

end TopologyByExample.LocalHomotopy
