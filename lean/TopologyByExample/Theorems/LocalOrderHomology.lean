/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.Homotopy.Product
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Spaces.RealProjectivePlane
import all TopologyByExample.Spaces.UltraconnectedSupports
import all TopologyByExample.Theorems.ComponentHomology
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.HomotopyMoreLong
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.PairLoops
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.WeakSphere

/-!
# `TopologyByExample.Theorems.LocalOrderHomology`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.LongPowerHomotopy
section _Consolidated_001

/-!
# Countable powers and homotopy of ordered spaces

The countable power of the long ray is weakly contractible and has a basis of
simply connected open sets. Its neighbourhoods always have a free coordinate
on which any contraction would contract the long ray itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter ContinuousMap

namespace TopologyByExample.LocalHomotopy

variable {X : Type*} [TopologicalSpace X]

/-- Weak contractibility passes both ways between a space and its countable power. -/
theorem weakContractible_power : WeakContractible (ℕ → X) ↔ WeakContractible X := by
  let i : C(X, ℕ → X) := ⟨fun x _ ↦ x, continuous_pi fun _ ↦ continuous_id⟩
  let r (n : ℕ) : C(ℕ → X, X) := ⟨fun f ↦ f n, continuous_apply n⟩
  constructor
  · intro h
    exact ⟨h.1.map (r 0), fun n f ↦ (h.2 n (i.comp f)).comp_right (r 0)⟩
  intro h
  refine ⟨h.1.map i, fun n f ↦ ?_⟩
  choose p hp using fun k ↦ h.2 n ((r k).comp f)
  let H (k : ℕ) := (hp k).some
  exact ⟨p, ⟨{
    toFun := fun u k ↦ H k u
    continuous_toFun := continuous_pi fun k ↦ (H k).continuous
    map_zero_left := fun v ↦ funext fun k ↦ (H k).apply_zero v
    map_one_left := fun v ↦ funext fun k ↦ (H k).apply_one v
  }⟩⟩

/-- Every neighbourhood of a constant sequence contains a full copy of the factor
in an unrestricted coordinate. -/
theorem semiContractible_power [Nonempty X] :
    SemiContractible (ℕ → X) ↔ ContractibleSpace X := by
  constructor
  · intro h
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨V, hv, hc⟩ := h fun _ ↦ x
    rw [nhds_pi, Filter.mem_pi] at hv
    obtain ⟨F, hF, U, hU, hsub⟩ := hv
    obtain ⟨n, hn⟩ := hF.exists_notMem
    let i (z : X) (m : ℕ) := if m = n then z else x
    have hi : Continuous i := by
      apply continuous_pi
      intro m
      by_cases hm : m = n
      · simp only [i, ite_eq_left hm]
        exact continuous_id
      simpa [i, hm] using (continuous_const : Continuous (fun _ : X ↦ x))
    have him (z : X) : i z ∈ V := by
      apply hsub
      intro m hm
      have he : m ≠ n := by rintro rfl; exact hn hm
      simpa [i, he] using mem_of_mem_nhds (hU m)
    let j : C(X, V) := ⟨fun z ↦ ⟨i z, him z⟩, hi.subtype_mk _⟩
    let r : C(ℕ → X, X) := ⟨fun f ↦ f n, continuous_apply n⟩
    apply (contractible_iff_id_nullhomotopic X).mpr
    convert! (hc.comp_left j).comp_right r using 1
    ext z
    exact (ite_eq_left (rfl : n = n)).symm
  intro h
  have := GapTransfers.contractibleSpace_power_iff.mpr h
  exact semi_of_weak weak_of_contractible

/-- A product of simply connected spaces is simply connected. -/
theorem simplyConnected_pi {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    [∀ i, SimplyConnectedSpace (Y i)] : SimplyConnectedSpace (∀ i, Y i) := by
  apply simply_connected_iff_loops_nullhomotopic.mpr
  refine ⟨⟨inferInstance, fun x y ↦ Joined.pi fun i ↦ PathConnectedSpace.joined _ _⟩,
    fun x p ↦ ?_⟩
  exact ⟨Path.Homotopic.piHomotopy (fun i ↦ p.map (continuous_apply i))
    (fun i ↦ Path.refl (x i)) fun _ ↦ (SimplyConnectedSpace.paths_homotopic _ _).some⟩

private theorem simplyConnected_box (V : ℕ → Set X) (hv : ∀ n, SimplyConnectedSpace (V n)) :
    SimplyConnectedSpace {x : ℕ → X | ∀ n, x n ∈ V n} := by
  let e : {x : ℕ → X | ∀ n, x n ∈ V n} ≃ₜ (∀ i, V i) := {
    toFun := fun x i ↦ ⟨x.val i, x.property i⟩
    invFun := fun y ↦ ⟨fun i ↦ (y i).val, fun i ↦ (y i).property⟩
    left_inv := fun _ ↦ rfl
    right_inv := fun _ ↦ rfl
    continuous_toFun := continuous_pi fun i ↦
      ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
    continuous_invFun := (continuous_pi fun i ↦
      continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _
  }
  exact e.toHomotopyEquiv.simplyConnectedSpace_iff.mpr simplyConnected_pi

/-- Simply connected factors with a simply connected open basis have the same
kind of basis in their countable power. -/
theorem localSimple_power [SimplyConnectedSpace X] (h : LocalSimple X) : LocalSimple (ℕ → X) := by
  classical
  intro x U hu
  obtain ⟨W, hwu, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  have hV (n : ℕ) : ∃ S : Set X, x n ∈ S ∧ IsOpen S ∧ (n ∈ F → S ⊆ V n) ∧
      (n ∉ F → S = univ) ∧ SimplyConnectedSpace S := by
    by_cases hn : n ∈ F
    · obtain ⟨S, hm, ho, hs, hc⟩ := h _ _ ((hv n hn).1.mem_nhds (hv n hn).2)
      exact ⟨S, mem_of_mem_nhds hm, ho, fun _ ↦ hs, fun he ↦ (he hn).elim, hc⟩
    exact ⟨univ, trivial, isOpen_univ, fun he ↦ (hn he).elim, fun _ ↦ rfl,
      (Homeomorph.Set.univ X).toHomotopyEquiv.simplyConnectedSpace_iff.mpr inferInstance⟩
  choose S hm ho hsub he hc using hV
  have hop : IsOpen {x : ℕ → X | ∀ n, x n ∈ S n} := by
    have eq : {x : ℕ → X | ∀ n, x n ∈ S n} = (F : Set ℕ).pi S := by
      ext y
      refine ⟨fun h n _ ↦ h n, fun h n ↦ ?_⟩
      by_cases hn : n ∈ F
      · exact h n hn
      simp [he n hn]
    rw [eq]
    exact isOpen_set_pi F.finite_toSet fun n _ ↦ ho n
  exact ⟨_, hop.mem_nhds hm, hop, fun y hy ↦ hwu (hs fun n hn ↦ hsub n hn (hy n)),
    simplyConnected_box S hc⟩

/-- A locally path connected GO-space has a basis of simply connected open sets. -/
theorem localSimple_of_go [GeneralizedOrderedSpace X] [LocallyPathConnectedSpace X] :
    LocalSimple X := by
  intro x U hu
  obtain ⟨V, ⟨hv, hx, hc⟩, hs⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp hu
  have := isPathConnected_iff_pathConnectedSpace.mp hc
  have : GeneralizedOrderedSpace V := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  have := finite_of_go (X := V)
  have := torsionFree_of_go (X := V)
  exact ⟨V, hv.mem_nhds hx, hv, hs, CWComplexes.pathConnected_finite_torsionFree_simplyConnected⟩

/-- Compact cube ranges in a GO-space carry an order topology, so all its higher
homotopy groups vanish. -/
theorem aspherical_of_go [GeneralizedOrderedSpace X] : AsphericalSpace X := by
  constructor
  intro x n hn
  have : NeZero n := ⟨by omega⟩
  have hc (p : GenLoop (Fin n) X x) : GenLoop.Homotopic p GenLoop.const := by
    let S := range p.val
    have : CompactSpace S := isCompact_iff_compactSpace.mp (isCompact_range p.val.continuous)
    have : GeneralizedOrderedSpace S := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
    have hx : x ∈ S := ⟨0, p.property _ ⟨0, Or.inl rfl⟩⟩
    let y : S := ⟨x, hx⟩
    let q : GenLoop (Fin n) S y :=
      ⟨⟨fun t ↦ ⟨p t, mem_range_self t⟩, p.val.continuous.subtype_mk _⟩,
        fun t ht ↦ Subtype.ext (p.property _ ht)⟩
    have hs := linearlyOrderable_subsingleton_homotopyGroup orderable_of_compact_go y n
    have hh : GenLoop.Homotopic q GenLoop.const := Quotient.exact (hs.elim ⟦q⟧ ⟦GenLoop.const⟧)
    obtain ⟨H⟩ := hh
    exact ⟨H.compContinuousMap (⟨Subtype.val, continuous_subtypeVal⟩ : C(S, X))⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ ?_⟩
  exact (Quotient.sound (hc p)).trans (Quotient.sound (hc q)).symm

/-- The long ray has a basis of simply connected open sets. -/
theorem longRay_local : LocalSimple LongRay := by
  have := locallyPathConnectedSpace_of_exists_linearOrder (X := LongRay)
    ⟨inferInstance, inferInstance⟩
  have := generalizedOrdered_of_orderable (X := LongRay) ⟨inferInstance, inferInstance⟩
  exact localSimple_of_go

/-- Sphere maps into the countable power of the long ray contract coordinatewise. -/
theorem longRay_power_weak : WeakContractible (ℕ → LongRay) :=
  weakContractible_power.mpr longRay_weak

/-- Boxes on the long ray provide a simply connected basis in the power. -/
theorem longRay_power_local : LocalSimple (ℕ → LongRay) := by
  have := HomotopyMore.longRaySimple
  exact localSimple_power longRay_local

/-- No neighbourhood of a constant sequence contracts in the whole power. -/
theorem longRay_power_not_semi : ¬ SemiContractible (ℕ → LongRay) :=
  fun h ↦ HomotopyMore.longRay (semiContractible_power.mp h)

end TopologyByExample.LocalHomotopy

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.LocalOrderHomology
section _Consolidated_002

/-!
# Torsion in the homology of locally orderable and Euclidean embeddable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology CategoryTheory

namespace TopologyByExample

/-- Reading off the nine entries of the projection matrix embeds the real projective plane. -/
theorem RealProjectivePlane.euclideanEmbeddable : EuclideanEmbeddable RealProjectivePlane := by
  let e : (Fin 3 → Fin 3 → ℝ) ≃ₜ (Fin 3 × Fin 3 → ℝ) :=
    { toFun := fun x p ↦ x p.1 p.2
      invFun := fun x i j ↦ x (i, j)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  exact ⟨Fin 3 × Fin 3, inferInstance, _,
    e.isEmbedding.comp isClosedEmbedding_proj.isEmbedding⟩

namespace LocalOrderHomology

variable {X : Type*} [TopologicalSpace X]

private theorem zero_torsion (x : SingularHomology ℤ X 0) (k : ℕ) (hk : k ≠ 0)
    (hx : k • x = 0) : x = 0 := by
  let e := singularHomologyZeroEquivFinsupp ℤ X
  apply e.injective
  have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
  rw [map_zero]
  ext i
  simpa [hk] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) h

/-- Torsion-freeness passes to a union of two open sets when their intersection
has vanishing positive homology. -/
theorem union {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (huv : U ∪ V = univ)
    (hU : TorsionFreeHomologySpace U) (hV : TorsionFreeHomologySpace V)
    (hi : ∀ n : ℕ, Subsingleton (SingularHomology ℤ (U ∩ V : Set X) (n + 1))) :
    TorsionFreeHomologySpace X := by
  constructor
  rintro (_ | n)
  · exact zero_torsion
  intro x k hk hx
  have hd : mayerVietorisBoundary ℤ hu hv huv n x = 0 := by
    cases n with
    | zero => exact zero_torsion _ k hk (by rw [← map_nsmul, hx, map_zero])
    | succ m => exact (hi m).elim _ _
  obtain ⟨y, rfl⟩ := (mayerVietoris_exact_right ℤ hu hv huv n x).mp hd
  have hy : k • y = 0 := by
    obtain ⟨z, hz⟩ := (mayerVietoris_exact_mid ℤ hu hv huv (n + 1) (k • y)).mp
      (by rw [map_nsmul, hx])
    rw [← hz, (hi n).elim z 0, map_zero]
  have he : y = 0 := Prod.ext (hU.out _ y.1 k hk (congrArg Prod.fst hy))
    (hV.out _ y.2 k hk (congrArg Prod.snd hy))
  rw [he, map_zero]

private theorem saturated {n k : ℕ} (hk : k ≠ 0) (h : TorsionFreeHomologySpace X)
    (z : ConcreteChain ℤ X (n + 1)) (b : ConcreteChain ℤ X (n + 2))
    (hb : concreteBoundary ℤ X (n + 1) b = k • z) :
    ∃ c : ConcreteChain ℤ X (n + 2), concreteBoundary ℤ X (n + 1) c = z := by
  let K := concreteSingularChainComplex ℤ X
  let S := K.sc (n + 1)
  let e := singularHomologyIsoConcrete ℤ X (n + 1)
  have he (x : ConcreteChain ℤ X (n + 1)) : S.pOpcycles x = 0 ↔
      ∃ c : ConcreteChain ℤ X (n + 2), concreteBoundary ℤ X (n + 1) c = x := by
    rw [ShortComplex.moduleCat_pOpcycles_eq_zero_iff, chainComplex_sc_f_eq]
    let a := eqToHom (congrArg K.X (by simp : (ComplexShape.down ℕ).prev (n + 1) = n + 2))
    change (∃ w, (a ≫ K.d (n + 2) (n + 1)) w = x) ↔ _
    have hd : K.d (n + 2) (n + 1) = ModuleCat.ofHom (concreteBoundary ℤ X (n + 1)) :=
      concreteSingularChainComplex_d_succ _ _ _
    rw [hd]
    constructor
    · rintro ⟨w, hw⟩
      exact ⟨a w, hw⟩
    rintro ⟨w, hw⟩
    obtain ⟨t, ht⟩ := (ModuleCat.epi_iff_surjective a).mp inferInstance w
    exact ⟨t, by rw [ConcreteCategory.comp_apply, ht]; exact hw⟩
  have hz : S.g z = 0 := by
    have hd : concreteBoundary ℤ X n z = 0 := by
      have hg : k • concreteBoundary ℤ X n z = 0 := by
        rw [← map_nsmul, ← hb, ← LinearMap.comp_apply, concreteBoundary_comp_concreteBoundary]
        rfl
      ext i
      simpa [hk] using congrArg (fun v : ConcreteChain ℤ X n ↦ v i) hg
    rw [chainComplex_sc_g_eq, ConcreteCategory.comp_apply,
      concreteSingularChainComplex_d_succ, ModuleCat.ofHom_apply, hd, map_zero]
  let c := S.moduleCatCyclesIso.inv ⟨z, hz⟩
  have hc : S.iCycles c = z := by
    unfold c
    rw [← ConcreteCategory.comp_apply, ShortComplex.moduleCatCyclesIso_inv_iCycles]
    rfl
  have hh : S.homologyι (S.homologyπ c) = S.pOpcycles z := by
    rw [← ConcreteCategory.comp_apply, ShortComplex.homology_π_ι, ConcreteCategory.comp_apply, hc]
  have hm : k • S.homologyπ c = 0 := by
    apply (ModuleCat.mono_iff_injective S.homologyι).mp inferInstance
    rw [map_nsmul, hh, ← map_nsmul, map_zero]
    exact (he _).mpr ⟨b, hb⟩
  have hv : e.inv (S.homologyπ c) = 0 :=
    h.out _ _ k hk (by rw [← map_nsmul, hm, map_zero])
  have hw : S.homologyπ c = 0 :=
    (ModuleCat.mono_iff_injective e.inv).mp inferInstance (by rw [hv, map_zero])
  rw [← he, ← hh, hw, map_zero]

private theorem go_vanish [GeneralizedOrderedSpace X] (n : ℕ) :
    Subsingleton (SingularHomology ℤ X (n + 1)) := by
  have := LocalHomotopy.finite_of_go (X := X)
  have := LocalHomotopy.torsionFree_of_go (X := X)
  have := LocalHomotopy.aspherical_of_go (X := X)
  exact ComponentHomology.vanishing ComponentHomology.trivial ℤ n

private theorem go_add {U V : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hU : TorsionFreeHomologySpace U) [GeneralizedOrderedSpace V] :
    TorsionFreeHomologySpace (U ∪ V : Set X) := by
  let i : (U ∪ V : Set X) → X := Subtype.val
  have hi : IsEmbedding i := IsEmbedding.subtypeVal
  have eu := hi.homeomorphOfSubsetRange (s := U)
    (by rw [show range i = U ∪ V from Subtype.range_val]; exact subset_union_left)
  have ev := hi.homeomorphOfSubsetRange (s := V)
    (by rw [show range i = U ∪ V from Subtype.range_val]; exact subset_union_right)
  have := (Homeomorph.generalizedOrdered_iff ev).mpr inferInstance
  apply union (hu.preimage hi.continuous) (hv.preimage hi.continuous)
    (by rw [← preimage_union]; exact eq_univ_of_forall fun x ↦ x.property)
    ((Homeomorph.torsionFreeHomologySpace_iff eu).mpr hU)
  · have := LocalHomotopy.finite_of_go (X := ↥(i ⁻¹' V))
    have := LocalHomotopy.torsionFree_of_go (X := ↥(i ⁻¹' V))
    have := LocalHomotopy.aspherical_of_go (X := ↥(i ⁻¹' V))
    exact ComponentHomology.torsionFree
  have := generalizedOrdered_of_embedding (IsEmbedding.inclusion
    (inter_subset_right (s := i ⁻¹' U) (t := i ⁻¹' V)))
  exact go_vanish

private theorem finite_charts {ι : Type*} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hg : ∀ i, GeneralizedOrderedSpace (U i)) (s : Finset ι) :
    TorsionFreeHomologySpace (⋃ i ∈ s, U i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [show (⋃ i ∈ (∅ : Finset ι), U i) = ∅ from by ext x; simp]
    exact ⟨fun n _ _ _ _ ↦ (isEmpty_singularHomology_subsingleton ℤ n).elim _ _⟩
  | @insert i s _ ih =>
    rw [Finset.set_biUnion_insert, union_comm]
    have := hg i
    exact go_add (isOpen_biUnion fun j _ ↦ ho j) (ho i) ih

private theorem charts [h : LocallyOrderableSpace X] (K : Set X) (hK : IsCompact K) :
    ∃ U : Set X, K ⊆ U ∧ TorsionFreeHomologySpace U := by
  choose U hu ho using h.out
  have hg (x : X) : GeneralizedOrderedSpace (interior (U x)) := by
    have := generalizedOrdered_of_orderable (ho x)
    exact generalizedOrdered_of_embedding (IsEmbedding.inclusion interior_subset)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun x ↦ interior (U x)) (fun _ ↦ isOpen_interior)
    fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩
  exact ⟨_, hs, finite_charts _ (fun _ ↦ isOpen_interior) hg s⟩

open CompactReturns

private theorem compact_bounds (h : ∀ K : Set X, IsCompact K →
    ∃ U : Set X, K ⊆ U ∧ TorsionFreeHomologySpace U)
    {n k : ℕ} (hk : k ≠ 0) (z : ConcreteChain ℤ X (n + 1))
    (b : ConcreteChain ℤ X (n + 2)) (hb : concreteBoundary ℤ X (n + 1) b = k • z) :
    ∃ c : ConcreteChain ℤ X (n + 2), concreteBoundary ℤ X (n + 1) c = z := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact saturated hk ⟨fun m _ _ _ _ ↦
      (isEmpty_singularHomology_subsingleton ℤ m).elim _ _⟩ z b hb
  | inr hn =>
    let x := Classical.choice hn
    let M := ⋃ s ∈ z.support, range s
    let N := ⋃ s ∈ b.support, range s
    have hm : IsCompact M :=
      z.support.finite_toSet.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
    have hn : IsCompact N :=
      b.support.finite_toSet.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
    obtain ⟨U, hu, ht⟩ := h _ ((hm.union hn).insert x)
    have : Nonempty U := ⟨x, hu (mem_insert _ _)⟩
    let i : C(U, X) := ⟨Subtype.val, continuous_subtypeVal⟩
    let r := Function.invFun i
    have hir (y : X) (hy : y ∈ U) : i (r y) = y :=
      Function.invFun_eq ⟨⟨y, hy⟩, rfl⟩
    have hs {d : ℕ} {s : Simplex X d} (h : ∀ t, s t ∈ U) : Continuous (r ∘ s) := by
      apply continuous_induced_rng.mpr
      change Continuous (i ∘ r ∘ s)
      rw [show i ∘ r ∘ s = s from funext fun t ↦ hir _ (h t)]
      exact s.continuous
    have hb' : concreteBoundary ℤ U (n + 1) (push ℤ r _ b) = k • push ℤ r _ z := by
      rw [on_boundary, hb, map_nsmul]
      exact fun s h ↦ hs fun t ↦ hu (Or.inr (Or.inr
        (mem_iUnion₂.mpr ⟨s, h, mem_range_self t⟩)))
    obtain ⟨c, hc⟩ := saturated hk ht _ _ hb'
    refine ⟨concreteMapChain ℤ i _ c, ?_⟩
    rw [← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply, hc]
    rw [← z.sum_single]
    simp only [Finsupp.sum, map_sum]
    refine Finset.sum_congr rfl fun s h ↦ ?_
    have hm' : ∀ t, s t ∈ U := fun t ↦ hu (Or.inr (Or.inl
      (mem_iUnion₂.mpr ⟨s, h, mem_range_self t⟩)))
    have he : i.comp (send r s) = s := by
      apply DFunLike.coe_injective
      rw [ContinuousMap.coe_comp, send_apply (hs hm')]
      exact funext fun t ↦ hir _ (hm' t)
    simp only [push, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
      concreteMapChain_single, he]

/-- All homology groups are torsion-free if each compact set lies in a subspace
with torsion-free homology. -/
theorem compact_test (h : ∀ K : Set X, IsCompact K →
    ∃ U : Set X, K ⊆ U ∧ TorsionFreeHomologySpace U) : TorsionFreeHomologySpace X := by
  constructor
  rintro (_ | n)
  · exact zero_torsion
  intro x k hk hx
  let K := concreteSingularChainComplex ℤ X
  let e := singularHomologyIsoConcrete ℤ X (n + 1)
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective (K.homologyπ (n + 1))).mp inferInstance
    (e.hom x)
  have hb := (zero_iff ℤ (ContinuousMap.id X) (n + 1) (k • x) (k • z)
    (by rw [map_nsmul, hz, map_nsmul])).mp (by rw [hx, map_zero])
  have he := zero_iff ℤ (ContinuousMap.id X) (n + 1) x z hz
  rw [singularHomologyMap_id, ModuleCat.id_apply] at he
  apply he.mpr
  obtain ⟨b, hb⟩ := hb
  rw [map_nsmul, map_nsmul] at hb
  exact compact_bounds h hk _ _ hb

/-- Locally orderable spaces have torsion-free integral homology. -/
theorem torsionFree [LocallyOrderableSpace X] : TorsionFreeHomologySpace X :=
  compact_test charts

end LocalOrderHomology

end TopologyByExample

end
end _Consolidated_002
