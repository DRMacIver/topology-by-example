/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.LocallyConvex.BalancedCoreHull
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Order.ProjIcc
import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Theorems.CWComplexes.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.General.Bundle07
import all TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
import all TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle16
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.General.Bundle20
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.SetTheoretic.Bundle11
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.PiBase.Bundle02`

Consolidated from 30 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.PiFundamental
section _Consolidated_001

/-!
# Compact manifolds and the mod-two fundamental class

Assuming contractibility, we glue local classes on complements of compacta
by Mayer–Vietoris. Their global class would live on the empty complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalModels.Fundamental

noncomputable section

universe u

private abbrev F := ZMod 2

variable {X : Type u} [TopologicalSpace X] {A B C : Set X} {n : ℕ}

private abbrev H (A : Set X) (n : ℕ) := SingularHomology F A n

private def incl (h : A ⊆ B) : C(A, B) :=
  ⟨Set.inclusion h, continuous_inclusion h⟩

private def push (h : A ⊆ B) (n : ℕ) : H A n →ₗ[F] H B n :=
  (singularHomologyMap F (incl h) n).hom

private theorem push_push (h : A ⊆ B) (k : B ⊆ C) (z : H A n) :
    push k n (push h n z) = push (h.trans k) n z := by
  exact congrArg (fun f ↦ f.hom z) (singularHomologyMap_comp F (incl k) (incl h) n).symm

private abbrev pre (A B : Set X) : Set B := Subtype.val ⁻¹' A

private def homeo (h : A ⊆ B) : A ≃ₜ (pre A B) where
  toFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  invFun y := ⟨y.val.val, y.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_inclusion h).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _

private def lift (h : A ⊆ B) (n : ℕ) : H A n ≃ₗ[F] H (pre A B) n :=
  homotopyEquivSingularHomologyEquiv F (homeo h).toHomotopyEquiv n

private theorem lower (h : A ⊆ B) (z : H A n) :
    singularHomologyMap F (mvInclUToX (pre A B)) n (lift h n z) = push h n z := by
  exact congrArg (fun f ↦ f.hom z) (singularHomologyMap_comp F (mvInclUToX (pre A B))
    (homeo h).toContinuousMap n).symm

private def both (h : A ∩ B ⊆ C) : (A ∩ B : Set X) ≃ₜ (pre A C ∩ pre B C : Set C) :=
  homeo h

private theorem left (h : A ⊆ C) (B : Set X) (z : H (A ∩ B) n) :
    singularHomologyMap F (mvInclUVToU (pre A C) (pre B C)) n
      (lift (inter_subset_left.trans h : A ∩ B ⊆ C) n z) =
        lift h n (push inter_subset_left n z) := by
  have eq : (mvInclUVToU (pre A C) (pre B C)).comp
      (both (inter_subset_left.trans h)).toContinuousMap =
      (homeo h).toContinuousMap.comp (incl (inter_subset_left : A ∩ B ⊆ A)) := rfl
  have hh := congrArg (fun f ↦ singularHomologyMap F f n) eq
  rw [singularHomologyMap_comp, singularHomologyMap_comp] at hh
  exact congrArg (fun f ↦ f.hom z) hh

private theorem right (A : Set X) (h : B ⊆ C) (z : H (A ∩ B) n) :
    singularHomologyMap F (mvInclUVToV (pre A C) (pre B C)) n
      (lift (inter_subset_right.trans h : A ∩ B ⊆ C) n z) =
        lift h n (push inter_subset_right n z) := by
  have eq : (mvInclUVToV (pre A C) (pre B C)).comp
      (both (inter_subset_right.trans h)).toContinuousMap =
      (homeo h).toContinuousMap.comp (incl (inter_subset_right : A ∩ B ⊆ B)) := rfl
  have hh := congrArg (fun f ↦ singularHomologyMap F f n) eq
  rw [singularHomologyMap_comp, singularHomologyMap_comp] at hh
  exact congrArg (fun f ↦ f.hom z) hh

-- Express the two exactness statements for arbitrary open subsets of the ambient space.
private theorem detect (ha : IsOpen A) (hb : IsOpen B)
    (hs : Subsingleton (H (A ∪ B) (n + 1))) (z : H (A ∩ B) n)
    (h₁ : push inter_subset_left n z = 0) (h₂ : push inter_subset_right n z = 0) : z = 0 := by
  let U := pre A (A ∪ B)
  let V := pre B (A ∪ B)
  have hc : U ∪ V = univ := eq_univ_of_forall fun x ↦ x.property
  let l := lift (inter_subset_left.trans subset_union_left : A ∩ B ⊆ A ∪ B) n
  have hm : mayerVietorisIn F U V n (l z) = 0 := by
    exact Prod.ext ((left (subset_union_left : A ⊆ A ∪ B) B z).trans (by rw [h₁, map_zero]; rfl))
      (by simpa [h₂] using congrArg Neg.neg (right A (subset_union_right : B ⊆ A ∪ B) z))
  obtain ⟨w, hw⟩ := (mayerVietoris_exact_left F (ha.preimage continuous_subtypeVal)
    (hb.preimage continuous_subtypeVal) hc n _).mp hm
  rw [hs.elim w 0, map_zero] at hw
  exact l.injective (hw.symm.trans (map_zero l).symm)

private theorem glue (ha : IsOpen A) (hb : IsOpen B) (x : H A n) (y : H B n)
    (he : push subset_union_left n x = push subset_union_right n y) :
    ∃ z : H (A ∩ B) n, push inter_subset_left n z = x ∧ push inter_subset_right n z = y := by
  let U := pre A (A ∪ B)
  let V := pre B (A ∪ B)
  have hc : U ∪ V = univ := eq_univ_of_forall fun x ↦ x.property
  let l := lift (inter_subset_left.trans subset_union_left : A ∩ B ⊆ A ∪ B) n
  let a := lift (subset_union_left : A ⊆ A ∪ B) n
  let b := lift (subset_union_right : B ⊆ A ∪ B) n
  have hm : mayerVietorisOut F U V n (a x, -b y) = 0 := by
    rw [mayerVietorisOut_apply, map_neg, ← sub_eq_add_neg, sub_eq_zero]
    exact (lower subset_union_left x).trans (he.trans (lower subset_union_right y).symm)
  obtain ⟨w, hw⟩ := (mayerVietoris_exact_mid F (ha.preimage continuous_subtypeVal)
    (hb.preimage continuous_subtypeVal) hc n _).mp hm
  obtain ⟨z, rfl⟩ := l.surjective w
  exact ⟨z,
    a.injective ((left (subset_union_left : A ⊆ A ∪ B) B z).symm.trans (congrArg Prod.fst hw)),
    b.injective ((right A (subset_union_right : B ⊆ A ∪ B) z).symm.trans
      (neg_injective (congrArg Prod.snd hw)))⟩

private abbrev G (K : Set X) := H Kᶜ

private abbrev res (h : A ⊆ B) := push (compl_subset_compl.mpr h)

private theorem res_res (h : A ⊆ B) (k : B ⊆ C) (z : G C n) :
    res h n (res k n z) = res (h.trans k) n z := push_push _ _ _

private theorem separate [T2Space X] (ha : IsCompact A) (hb : IsCompact B)
    (hs : Subsingleton (G (A ∩ B) (n + 1))) (z : G (A ∪ B) n)
    (h₁ : res subset_union_left n z = 0) (h₂ : res subset_union_right n z = 0) : z = 0 := by
  have aux (U : Set X) (hU : U = Aᶜ ∩ Bᶜ) (a : U ⊆ Aᶜ) (b : U ⊆ Bᶜ)
      (w : H U n) (ha' : push a n w = 0) (hb' : push b n w = 0) : w = 0 := by
    subst U
    unfold G at hs
    rw [compl_inter] at hs
    exact detect ha.isClosed.isOpen_compl hb.isClosed.isOpen_compl hs w ha' hb'
  exact aux _ (compl_union A B) _ _ z h₁ h₂

private theorem join [T2Space X] (ha : IsCompact A) (hb : IsCompact B)
    (x : G A n) (y : G B n) (he : res inter_subset_left n x = res inter_subset_right n y) :
    ∃ z : G (A ∪ B) n, res subset_union_left n z = x ∧ res subset_union_right n z = y := by
  have aux (U V : Set X) (hU : U = Aᶜ ∩ Bᶜ) (hV : V = Aᶜ ∪ Bᶜ)
      (a : U ⊆ Aᶜ) (b : U ⊆ Bᶜ) (c : Aᶜ ⊆ V) (d : Bᶜ ⊆ V)
      (e : push c n x = push d n y) : ∃ z : H U n, push a n z = x ∧ push b n z = y := by
    subst U V
    exact glue ha.isClosed.isOpen_compl hb.isClosed.isOpen_compl x y e
  exact aux _ _ (compl_union A B) (compl_inter A B) _ _ _ _ he

private theorem chartIso [T2Space X] [ContractibleSpace X] (ha : IsCompact A)
    (hb : IsOpen B) [ContractibleSpace B] (h : A ⊆ B) (hn : 1 ≤ n) :
    Function.Bijective (push (inter_subset_right : B ∩ Aᶜ ⊆ Aᶜ) n) := by
  have hc : B ∪ Aᶜ = univ := by grind
  have hv : ∀ i, 1 ≤ i → Subsingleton (H (B ∪ Aᶜ) i) := by
    intro i hi
    rw [hc]
    have : ContractibleSpace (univ : Set X) :=
      (Homeomorph.Set.univ X).contractibleSpace
    exact contractible_singularHomology_subsingleton F hi
  have : Subsingleton (H B n) := contractible_singularHomology_subsingleton F hn
  constructor
  · intro x y he
    apply sub_eq_zero.mp
    exact detect hb ha.isClosed.isOpen_compl (hv _ (by omega)) _ (Subsingleton.elim _ _)
      (by rw [map_sub, he, sub_self])
  · intro y
    obtain ⟨x, -, hx⟩ := glue hb ha.isClosed.isOpen_compl 0 y ((hv n hn).elim _ _)
    exact ⟨x, hx⟩

-- Regard a homology class on the complement as restricting to smaller compacta.
private def Higher (A : Set X) (n : ℕ) := ∀ j, n < j → Subsingleton (G A j)

private def Detected (A : Set X) (n : ℕ) :=
  ∀ z : G A n, (∀ p ∈ A, ∀ h : {p} ⊆ A, res h n z = 0) → z = 0

private def Section (A : Set X) (n : ℕ) :=
  ∃ z : G A n, ∀ p ∈ A, ∀ h : {p} ⊆ A, res h n z ≠ 0

private def UniqueAt (X : Type u) [TopologicalSpace X] (n : ℕ) :=
  ∀ p : X, ∀ x y : G {p} n, x ≠ 0 → y ≠ 0 → x = y

private def Basic (A : Set X) (n : ℕ) :=
  Higher A n ∧ (A.Nonempty → Nontrivial (G A n) ∧
    Subsingleton {x : G A n // x ≠ 0} ∧
    ∀ p ∈ A, ∀ h : {p} ⊆ A, Function.Injective (res h n))

private theorem section_basic (h : Basic A n) : Section A n := by
  rcases A.eq_empty_or_nonempty with he | ha
  · subst A
    exact ⟨0, by simp⟩
  obtain ⟨ht, -, hi⟩ := h.2 ha
  obtain ⟨z, hz⟩ := exists_ne (0 : G A n)
  exact ⟨z, fun p hp h' he ↦ hz (hi p hp h' (he.trans (map_zero _).symm))⟩

private theorem section_union [T2Space X] (hu : UniqueAt X n) (ha : IsCompact A)
    (hb : IsCompact B) (h : Detected (A ∩ B) n) (sa : Section A n) (sb : Section B n) :
    Section (A ∪ B) n := by
  obtain ⟨x, hx⟩ := sa
  obtain ⟨y, hy⟩ := sb
  have he : res (inter_subset_left : A ∩ B ⊆ A) n x = res inter_subset_right n y := by
    apply sub_eq_zero.mp
    apply h
    intro p hp h'
    rw [map_sub, res_res, res_res]
    exact sub_eq_zero.mpr (hu p _ _ (hx p hp.1 _) (hy p hp.2 _))
  obtain ⟨z, hz, hz'⟩ := join ha hb x y he
  refine ⟨z, fun p hp h' ↦ ?_⟩
  rcases hp with hp | hp
  · subst x
    have := hx p hp (singleton_subset_iff.mpr hp)
    rwa [res_res] at this
  · subst y
    have := hy p hp (singleton_subset_iff.mpr hp)
    rwa [res_res] at this

private inductive Hull (P : Set X → Prop) : Set X → Prop
  | empty : Hull P ∅
  | union {A B : Set X} : Hull P A → P B → Hull P (A ∪ B)

variable {P : Set X → Prop}

private theorem Hull.compact (h : Hull P A) (hc : ∀ B, P B → IsCompact B) : IsCompact A := by
  induction h with
  | empty => exact isCompact_empty
  | union _ hb ih => exact ih.union (hc _ hb)

omit [TopologicalSpace X] in
private theorem Hull.inter (h : Hull P A) (hb : P B)
    (hi : ∀ U V, P U → P V → P (U ∩ V)) : Hull P (A ∩ B) := by
  induction h with
  | empty => rw [empty_inter]; exact .empty
  | union _ hd ih => rw [union_inter_distrib_right]; exact .union ih (hi _ _ hd hb)

private theorem higher_empty [ContractibleSpace X] : Higher (∅ : Set X) n := by
  intro j hj
  unfold G
  rw [compl_empty]
  have : ContractibleSpace (univ : Set X) := (Homeomorph.Set.univ X).contractibleSpace
  exact contractible_singularHomology_subsingleton F (by omega)

-- Keep an extra intersection in the induction hypothesis for the overlap term.
private theorem Hull.higher [T2Space X] [ContractibleSpace X] (h : Hull P A)
    (hc : ∀ B, P B → IsCompact B) (hi : ∀ U V, P U → P V → P (U ∩ V))
    (hh : ∀ B, P B → Higher B n) : Higher A n := by
  suffices ∀ B, (B = univ ∨ P B) → Higher (A ∩ B) n by
    simpa using this univ (.inl rfl)
  induction h with
  | empty => intro B _; rw [empty_inter]; exact higher_empty
  | @union A D h hd ih =>
    intro B hb
    have hdb : P (D ∩ B) := by
      rcases hb with rfl | hb
      · rwa [inter_univ]
      · exact hi D B hd hb
    have hab : Hull P (A ∩ B) := by
      rcases hb with rfl | hb
      · rwa [inter_univ]
      · exact h.inter hb hi
    rw [union_inter_distrib_right]
    intro j hj
    constructor
    intro x y
    have hs : Subsingleton (G ((A ∩ B) ∩ (D ∩ B)) (j+1)) := by
      rw [show A ∩ B ∩ (D ∩ B) = A ∩ (D ∩ B) by grind]
      exact ih _ (.inr hdb) _ (by omega)
    exact sub_eq_zero.mp (separate (hab.compact hc) (hc _ hdb) hs _
      ((ih _ hb j hj).elim _ _) ((hh _ hdb j hj).elim _ _))

-- Adapt the concrete-cycle presentation in CWHopfSplit to maps between spaces.
section Cycles
open CategoryTheory

variable (X : Type u) [TopologicalSpace X]

private abbrev K := concreteSingularChainComplex F X
private abbrev Z (n : ℕ) := LinearMap.ker ((K X).sc n).g.hom

private def iso (n : ℕ) :=
  singularHomologyIsoConcrete F X n ≪≫ ((K X).sc n).moduleCatHomologyIso

private def q (n : ℕ) : Z X n →ₗ[F] SingularHomology F X n :=
  (iso X n).inv.hom.comp ((K X).sc n).moduleCatLeftHomologyData.π.hom

private lemma onto (n : ℕ) : Function.Surjective (q X n) := by
  intro x
  obtain ⟨z, hz⟩ := Submodule.mkQ_surjective _ ((iso X n).hom x)
  refine ⟨z, ?_⟩
  change (iso X n).inv (Submodule.Quotient.mk z) = _
  rw [show Submodule.Quotient.mk z = (iso X n).hom x from hz]
  simp

private lemma cycle_zero (x : ConcreteChain F X 0) : x ∈ Z X 0 := by
  have he : ((K X).sc 0).g = 0 := (K X).shape _ _ (by simp)
  rw [LinearMap.mem_ker, he]
  rfl

private lemma cycle (n : ℕ) (x : ConcreteChain F X (n + 1)) :
    x ∈ Z X (n + 1) ↔ concreteBoundary F X n x = 0 := by
  rw [LinearMap.mem_ker]
  change (K X).d (n + 1) ((ComplexShape.down ℕ).next (n + 1)) x = 0 ↔ _
  rw [show (ComplexShape.down ℕ).next (n + 1) = n by simp, concreteSingularChainComplex_d_succ]
  rfl

private lemma map_cycle {Y : Type u} [TopologicalSpace Y] (f : C(X, Y)) (n : ℕ) (x : Z X n) :
    ∃ y : Z Y n, y.val = concreteMapChain F f n x.val ∧
      q Y n y = singularHomologyMap F f n (q X n x) := by
  let S := (K X).sc n
  let T := (K Y).sc n
  let a := concreteSingularChainMap F f
  let b : S ⟶ T := (HomologicalComplex.shortComplexFunctor _ _ n).map a
  let c := S.moduleCatCyclesIso.inv ≫ ShortComplex.cyclesMap b ≫ T.moduleCatCyclesIso.hom
  refine ⟨c x, ?_, ?_⟩
  · have he : c ≫ T.moduleCatLeftHomologyData.i = S.moduleCatLeftHomologyData.i ≫ b.τ₂ := by
      unfold c
      rw [Category.assoc, Category.assoc, ShortComplex.moduleCatCyclesIso_hom_i,
        ShortComplex.cyclesMap_i, ShortComplex.moduleCatCyclesIso_inv_iCycles_assoc]
    exact congrArg (fun m ↦ m x) he
  have hnat : singularHomologyMap F f n ≫ (singularHomologyIsoConcrete F Y n).hom =
      (singularHomologyIsoConcrete F X n).hom ≫ ShortComplex.homologyMap b :=
    singularHomologyIsoConcrete_naturality F f n
  have he : c ≫ T.moduleCatLeftHomologyData.π ≫ (iso Y n).inv =
      S.moduleCatLeftHomologyData.π ≫ (iso X n).inv ≫ singularHomologyMap F f n := by
    apply (cancel_mono (singularHomologyIsoConcrete F Y n).hom).mp
    simp only [iso, Iso.trans_inv, Category.assoc, Iso.inv_hom_id, Category.comp_id, hnat,
      Iso.inv_hom_id_assoc]
    unfold c
    rw [Category.assoc, Category.assoc, ← ShortComplex.moduleCatCyclesIso_inv_π,
      ← ShortComplex.moduleCatCyclesIso_inv_π_assoc, Iso.hom_inv_id_assoc,
      ShortComplex.homologyπ_naturality]
  exact congrArg (fun m ↦ m x) he

end Cycles

private theorem chain_lift (z : ConcreteChain F A n) :
    ∃ K : Set X, IsCompact K ∧ K ⊆ A ∧ ∀ B : Set X, ∀ h : B ⊆ A, K ⊆ B →
      ∃ w, concreteMapChain F (incl h) n w = z := by
  induction z using Finsupp.induction_linear with
  | zero => exact ⟨∅, isCompact_empty, empty_subset _, fun _ _ _ ↦ ⟨0, map_zero _⟩⟩
  | add a b ha hb =>
    obtain ⟨K, hK, hk, hf⟩ := ha
    obtain ⟨L, hL, hl, hg⟩ := hb
    refine ⟨K ∪ L, hK.union hL, union_subset hk hl, fun B h he ↦ ?_⟩
    obtain ⟨x, hx⟩ := hf B h (subset_union_left.trans he)
    obtain ⟨y, hy⟩ := hg B h (subset_union_right.trans he)
    exact ⟨x + y, by rw [map_add, hx, hy]⟩
  | single s r =>
    refine ⟨range (Subtype.val ∘ s), isCompact_range (continuous_subtypeVal.comp s.continuous),
      range_subset_iff.mpr fun x ↦ (s x).property, fun B h he ↦ ?_⟩
    let f : C(Convexity.StdSimplex ℝ (Fin (n + 1)), B) :=
      ⟨fun x ↦ ⟨(s x).val, he (mem_range_self x)⟩,
        (continuous_subtypeVal.comp s.continuous).subtype_mk _⟩
    exact ⟨Finsupp.single f r, by rw [concreteMapChain_single]; rfl⟩

private theorem supported (z : H A n) :
    ∃ K : Set X, IsCompact K ∧ K ⊆ A ∧ ∀ B : Set X, ∀ h : B ⊆ A, K ⊆ B →
      ∃ w, push h n w = z := by
  obtain ⟨a, rfl⟩ := onto A n z
  obtain ⟨K, hK, hk, ha⟩ := chain_lift a.val
  refine ⟨K, hK, hk, fun B h hb ↦ ?_⟩
  obtain ⟨c, hc⟩ := ha B h hb
  have hz : c ∈ Z B n := by
    cases n with
    | zero => exact cycle_zero _ _
    | succ m =>
      apply (cycle B m c).mpr
      have hc' := (cycle A m _).mp a.property
      rw [← hc] at hc'
      apply concreteMapChain_injective F (f := incl h) (Set.inclusion_injective h) m
      rw [map_zero, ← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain]
      exact hc'
  obtain ⟨y, hy, hy'⟩ := map_cycle B (incl h) n ⟨c, hz⟩
  have he : y = a := Subtype.ext (hy.trans hc)
  exact ⟨q B n ⟨c, hz⟩, hy'.symm.trans (congrArg (q A n) he)⟩

private theorem cover_hull (ha : IsCompact A) (hp : ∀ x ∈ A, ∃ B, P B ∧ x ∈ interior B) :
    ∃ L, Hull P L ∧ A ⊆ L := by
  classical
  choose B hb hx using fun x : A ↦ hp x x.property
  obtain ⟨t, ht⟩ := ha.elim_finite_subcover (fun x ↦ interior (B x)) (fun _ ↦ isOpen_interior)
    (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx ⟨x, h⟩⟩)
  refine ⟨⋃ x ∈ t, B x, ?_, ht.trans (iUnion₂_mono fun _ _ ↦ interior_subset)⟩
  clear ht
  induction t using Finset.induction_on with
  | empty => simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]; exact .empty
  | @insert a t _ ih => rw [Finset.set_biUnion_insert, union_comm]; exact .union ih (hb a)

private structure Basis (U : Set X) (P : Set X → Prop) (n : ℕ) : Prop where
  pos : 0 < n
  compact : ∀ B, P B → IsCompact B
  inter : ∀ B C, P B → P C → P (B ∩ C)
  basic : ∀ B, P B → Basic B n
  small : ∀ x ∈ U, ∀ V ∈ 𝓝 x, ∃ B, P B ∧ x ∈ interior B ∧ B ⊆ V

variable {U : Set X} [T2Space X] [ContractibleSpace X]

omit [ContractibleSpace X] in
private theorem Basis.approx {j : ℕ} (h : Basis U P n) (ha : IsCompact A) (hs : A ⊆ U)
    (z : G A j) : ∃ L, Hull (fun B ↦ P B ∧ (A ∩ B).Nonempty) L ∧ ∃ e : A ⊆ L,
      ∃ w, res e j w = z := by
  obtain ⟨K, hk, hka, hl⟩ := supported z
  obtain ⟨L, hL, he⟩ := cover_hull (P := fun B ↦ P B ∧ (A ∩ B).Nonempty ∧ B ⊆ Kᶜ) ha
    (fun x hx ↦ by
      have hx' : x ∈ Kᶜ := fun he ↦ hka he hx
      obtain ⟨B, hb, hv, he⟩ := h.small x (hs hx) Kᶜ (hk.isClosed.isOpen_compl.mem_nhds hx')
      exact ⟨B, ⟨hb, ⟨x, hx, interior_subset hv⟩, he⟩, hv⟩)
  have aux : Hull (fun B ↦ P B ∧ (A ∩ B).Nonempty) L ∧ L ⊆ Kᶜ := by
    clear he
    induction hL with
    | empty => exact ⟨.empty, empty_subset _⟩
    | union _ hb ih => exact ⟨.union ih.1 ⟨hb.1, hb.2.1⟩, union_subset ih.2 hb.2.2⟩
  exact ⟨L, aux.1, he, hl Lᶜ _ (fun _ hx hy ↦ aux.2 hy hx)⟩

omit [TopologicalSpace X] [T2Space X] [ContractibleSpace X] in
private theorem Hull.drop {Q : Set X → Prop} (h : Hull (fun B ↦ P B ∧ Q B) C) : Hull P C := by
  induction h with
  | empty => exact .empty
  | union _ hb ih => exact .union ih hb.1

private theorem Basis.kill (h : Basis U P n)
    (hL : Hull (fun B ↦ P B ∧ (A ∩ B).Nonempty) C) (w : G C n)
    (he : ∀ p ∈ A, ∀ k : {p} ⊆ C, res k n w = 0) : w = 0 := by
  induction hL with
  | empty =>
    exact (higher_empty (X := X) (n := 0) n h.pos).elim _ _
  | @union C D hc hd ih =>
    have hc' : Hull P C := Hull.drop hc
    have hi := (hc'.inter hd.1 h.inter).higher h.compact h.inter (fun B hb ↦ (h.basic B hb).1)
    apply separate (hc'.compact h.compact) (h.compact D hd.1) (hi _ (by omega))
    · apply ih
      intro p hp k
      rw [res_res]
      exact he p hp _
    · obtain ⟨p, hp, hp'⟩ := hd.2
      apply ((h.basic D hd.1).2 ⟨p, hp'⟩).2.2 p hp' (singleton_subset_iff.mpr hp')
      rw [map_zero, res_res]
      exact he p hp _

private theorem Basis.detect (h : Basis U P n) (ha : IsCompact A) (hs : A ⊆ U) :
    Detected A n := by
  intro z hz
  obtain ⟨L, hL, e, w, hw⟩ := h.approx (A := A) (j := n) ha hs z
  have he (p : X) (hp : p ∈ A) (k : {p} ⊆ L) : res k n w = 0 := by
    have e1 : {p} ⊆ A := singleton_subset_iff.mpr hp
    exact (res_res e1 e w).symm.trans ((congrArg (res e1 n) hw).trans (hz p hp e1))
  have hw0 := h.kill (A := A) (C := L) hL w he
  exact hw.symm.trans ((congrArg (res e n) hw0).trans (map_zero _))

private theorem impossible [CompactSpace X]
    (h : ∀ x : X, ∃ U P, x ∈ interior U ∧ Basis U P n ∧ P {x}) : False := by
  have hu : UniqueAt X n := by
    intro p x y hx hy
    obtain ⟨U, P, -, hb, hp⟩ := h p
    have hs := ((hb.basic {p} hp).2 (singleton_nonempty p)).2.1
    exact congrArg Subtype.val (hs.elim ⟨x, hx⟩ ⟨y, hy⟩)
  let Q (B : Set X) := IsCompact B ∧ Section B n ∧ ∀ C, IsCompact C → C ⊆ B → Detected C n
  obtain ⟨L, hL, he⟩ := cover_hull (P := Q) (isCompact_univ (X := X)) (fun x _ ↦ by
    obtain ⟨U, P, hx, hb, -⟩ := h x
    obtain ⟨B, hp, hi, hs⟩ := hb.small x (interior_subset hx) U (mem_interior_iff_mem_nhds.mp hx)
    exact ⟨B, ⟨hb.compact B hp, section_basic (hb.basic B hp),
      fun _ hc hs' ↦ hb.detect hc (hs'.trans hs)⟩, hi⟩)
  have hall (K : Set X) (hk : Hull Q K) : Section K n := by
    induction hk with
    | empty => exact ⟨0, by simp⟩
    | @union A B ha hb ih =>
      have hc := ha.compact (fun _ hh ↦ hh.1)
      exact section_union hu hc hb.1
        (hb.2.2 _ (hc.inter hb.1) inter_subset_right) ih hb.2.1
  obtain ⟨z, hz⟩ := hall L hL
  have : IsEmpty (Lᶜ : Set X) := ⟨fun y ↦ y.property (he (mem_univ _))⟩
  obtain ⟨p⟩ := (inferInstance : Nonempty X)
  have hp := he (mem_univ p)
  exact hz p hp (singleton_subset_iff.mpr hp) ((congrArg (res _ n)
    ((isEmpty_singularHomology_subsingleton F (X := (Lᶜ : Set X)) n).elim z 0)).trans (map_zero _))

open Metric

private abbrev E (n : ℕ) := ULift.{u} (Fin (n + 1) → ℝ)
private abbrev S (n : ℕ) := Metric.sphere (0 : E.{u} n) 1

private def sphereEq (n : ℕ) : S.{u} n ≃ₜ EuclSphere n :=
  (Homeomorph.ulift.subtype (p := fun x : E.{u} n ↦ x ∈ Metric.sphere 0 1)
    (q := fun y ↦ y ∈ Metric.sphere 0 1) (fun _ ↦ Iff.rfl)).trans
      (CWComplexes.piSphereHomeomorphEuclSphere n)

-- The radial homotopy about a point of a convex compactum misses the compactum.
private theorem radialAvoid {K : Set (E.{u} n)} {p x : E.{u} n} {r : ℝ} (hr : 0 < r)
    (hs : ∀ z ∈ K, ‖z - p‖ < r) (hk : Convex ℝ K) (hp : p ∈ K) (hx : x ∉ K)
    (t : unitInterval) :
    p + ((1 - t.val) * (r / ‖x - p‖) + t.val) • (x - p) ∉ K := by
  have hn : 0 < ‖x - p‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (ne_of_mem_of_not_mem hp hx).symm)
  let a := (1 - t.val) * (r / ‖x - p‖) + t.val
  have ha : 0 ≤ a := add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2)
    (div_nonneg hr.le hn.le)) t.property.1
  intro h
  change p + a • (x - p) ∈ K at h
  by_cases hb : ‖x - p‖ ≤ r
  · have ha' : 1 ≤ a := by
      have hm := mul_le_mul_of_nonneg_left ((one_le_div hn).mpr hb) (sub_nonneg.mpr t.property.2)
      unfold a
      linarith
    have he := (hk.starConvex hp).add_smul_mem h (inv_nonneg.mpr ha)
      (inv_le_one_of_one_le₀ ha')
    rw [inv_smul_smul₀ (zero_lt_one.trans_le ha').ne', add_sub_cancel] at he
    exact hx he
  · have he := hs _ h
    rw [add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_nonneg ha] at he
    unfold a at he
    rw [add_mul, mul_assoc, div_mul_cancel₀ _ hn.ne'] at he
    nlinarith [t.property.1]

private def radial {K : Set (E.{u} n)} {p : E.{u} n} (hp : p ∈ K) :
    C((Kᶜ : Set (E.{u} n)), S.{u} n) := by
  have hne (x : (Kᶜ : Set (E.{u} n))) : ‖x.val - p‖ ≠ 0 :=
    norm_ne_zero_iff.mpr (sub_ne_zero.mpr (ne_of_mem_of_not_mem hp x.property).symm)
  refine ⟨fun x ↦ ⟨‖x.val - p‖⁻¹ • (x.val - p), ?_⟩, ?_⟩
  · rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs, abs_inv,
      abs_of_nonneg (norm_nonneg _), inv_mul_cancel₀ (hne x)]
  · exact (((continuous_subtypeVal.sub continuous_const).norm.inv₀ hne).smul
      (continuous_subtypeVal.sub continuous_const)).subtype_mk _

private theorem radialBijective {K : Set (E.{u} n)} {p : E.{u} n} (hp : p ∈ K)
    (hk : IsCompact K) (hc : Convex ℝ K) (j : ℕ) :
    Function.Bijective (singularHomologyMap F (radial hp) j) := by
  obtain ⟨r, hr⟩ := hk.exists_bound_of_continuousOn
    (continuous_id.sub (continuous_const (y := p))).continuousOn
  let R := r + 1
  have hs (z) (hz : z ∈ K) : ‖z - p‖ < R := lt_add_of_le_of_pos (hr z hz) zero_lt_one
  have hR := lt_of_le_of_lt (norm_nonneg _) (hs p hp)
  let f : C(S.{u} n, (Kᶜ : Set (E.{u} n))) :=
    ⟨fun x ↦ ⟨p + R • x.val, by
      intro he
      have := hs _ he
      rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hR.le,
        mem_sphere_zero_iff_norm.mp x.property, mul_one] at this
      exact lt_irrefl R this⟩,
      by apply Continuous.subtype_mk; fun_prop⟩
  have h₂ : (radial hp).comp f = ContinuousMap.id _ := by
    apply ContinuousMap.ext; intro x; apply Subtype.ext
    change ‖p + R • x.val - p‖⁻¹ • (p + R • x.val - p) = x.val
    rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hR.le,
      mem_sphere_zero_iff_norm.mp x.property, mul_one, inv_smul_smul₀ hR.ne']
  have h₁ : ContinuousMap.Homotopic (f.comp (radial hp)) (ContinuousMap.id _) := by
    have hn (x : unitInterval × (Kᶜ : Set (E.{u} n))) : ‖x.2.val - p‖ ≠ 0 :=
      norm_ne_zero_iff.mpr (sub_ne_zero.mpr (ne_of_mem_of_not_mem hp x.2.property).symm)
    refine ⟨⟨⟨fun x ↦ ⟨_, radialAvoid hR hs hc hp x.2.property x.1⟩, ?_⟩, ?_, ?_⟩⟩
    · apply Continuous.subtype_mk
      have ht : Continuous (fun x : unitInterval × (Kᶜ : Set (E.{u} n)) ↦ x.1.val) :=
        continuous_subtypeVal.comp continuous_fst
      have hd : Continuous (fun x : unitInterval × (Kᶜ : Set (E.{u} n)) ↦ x.2.val - p) :=
        (continuous_subtypeVal.comp continuous_snd).sub continuous_const
      exact continuous_const.add ((((continuous_const.sub ht).mul
        (continuous_const.div hd.norm hn)).add ht).smul hd)
    · intro x
      apply Subtype.ext
      change p + ((1 - (0 : ℝ)) * (R / ‖x.val - p‖) + 0) • (x.val - p) =
        p + R • ‖x.val - p‖⁻¹ • (x.val - p)
      simp [div_eq_mul_inv, mul_smul]
    · intro x
      apply Subtype.ext
      change p + ((1 - (1 : ℝ)) * (R / ‖x.val - p‖) + 1) • (x.val - p) = x.val
      simp
  let e : ContinuousMap.HomotopyEquiv (Kᶜ : Set (E.{u} n)) (S.{u} n) :=
    ⟨radial hp, f, h₁, by rw [h₂]⟩
  exact (homotopyEquivSingularHomologyEquiv F e j).bijective

variable {f : E.{u} n → X} {K : Set (E.{u} n)}

private def inside (hf : IsOpenEmbedding f) (K : Set (E.{u} n)) :
    (Kᶜ : Set (E.{u} n)) ≃ₜ (range f ∩ (f '' K)ᶜ : Set X) := by
  have he : f '' Kᶜ = range f ∩ (f '' K)ᶜ := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨mem_range_self _, fun h ↦ hx ((hf.injective.mem_set_image).mp h)⟩
    · rintro ⟨⟨x, rfl⟩, hx⟩
      exact ⟨x, fun h ↦ hx (mem_image_of_mem _ h), rfl⟩
  exact (hf.isEmbedding.homeomorphImage Kᶜ).trans (Homeomorph.setCongr he)

private def localMap (hf : IsOpenEmbedding f) (K : Set (E.{u} n)) :
    C((Kᶜ : Set (E.{u} n)), ((f '' K)ᶜ : Set X)) :=
  (incl inter_subset_right).comp (inside hf K).toContinuousMap

private theorem localBijective (hf : IsOpenEmbedding f) (hk : IsCompact K) {j : ℕ}
    (hj : 1 ≤ j) : Function.Bijective (singularHomologyMap F (localMap hf K) j) := by
  have : ContractibleSpace (range f) := hf.isEmbedding.toHomeomorph.symm.contractibleSpace
  have he := chartIso (hk.image hf.continuous) hf.isOpen_range (image_subset_range f K) hj
  unfold localMap
  rw [singularHomologyMap_comp]
  exact he.comp (homotopyEquivSingularHomologyEquiv F
    (inside hf K).toHomotopyEquiv j).bijective

private def chartEquiv (hf : IsOpenEmbedding f) (hk : IsCompact K)
    (hc : Convex ℝ K) {p} (hp : p ∈ K) {j : ℕ} (hj : 1 ≤ j) :
    G (f '' K) j ≃ₗ[F] SingularHomology F (EuclSphere n) j :=
  ((LinearEquiv.ofBijective (singularHomologyMap F (localMap hf K) j).hom
    (localBijective hf hk hj)).symm.trans
      (LinearEquiv.ofBijective (singularHomologyMap F (radial hp) j).hom
        (radialBijective hp hk hc j))).trans
          (Homeomorph.singularHomologyEquiv F (sphereEq n) j)

private theorem restrict_point (hf : IsOpenEmbedding f) (hk : IsCompact K)
    (hc : Convex ℝ K) {p} (hp : p ∈ K) (hn : 1 ≤ n)
    (h : f '' {p} ⊆ f '' K) : Function.Injective (res h n) := by
  intro x y he
  obtain ⟨a, rfl⟩ := (localBijective hf hk hn).surjective x
  obtain ⟨b, rfl⟩ := (localBijective hf hk hn).surjective y
  let i := incl (compl_subset_compl.mpr (singleton_subset_iff.mpr hp))
  have comm : (incl (compl_subset_compl.mpr h)).comp (localMap hf K) =
      (localMap hf {p}).comp i := by
    apply ContinuousMap.ext
    intro z
    exact Subtype.ext rfl
  have heq := congrArg (fun g ↦ singularHomologyMap F g n) comm
  rw [singularHomologyMap_comp, singularHomologyMap_comp] at heq
  have eq (z : G K n) :
      res h n (singularHomologyMap F (localMap hf K) n z) =
      singularHomologyMap F (localMap hf {p}) n (singularHomologyMap F i n z) :=
    congrArg (fun g ↦ g.hom z) heq
  rw [eq, eq] at he
  have hi := (localBijective hf isCompact_singleton hn).injective he
  have hr : radial hp = (radial (mem_singleton p)).comp i := rfl
  apply congrArg
  apply (radialBijective hp hk hc n).injective
  rw [hr, singularHomologyMap_comp]
  exact congrArg (fun z ↦ singularHomologyMap F (radial (mem_singleton p)) n z) hi

private theorem basic (hf : IsOpenEmbedding f) (hk : IsCompact K)
    (hc : Convex ℝ K) (hn : 1 ≤ n) : Basic (f '' K) n := by
  rcases K.eq_empty_or_nonempty with he | ⟨p, hp⟩
  · subst K
    rw [image_empty]
    exact ⟨higher_empty, fun h ↦ (Set.not_nonempty_empty h).elim⟩
  refine ⟨fun j hj ↦ ?_, fun _ ↦ ?_⟩
  · have := singularHomology_euclSphere_subsingleton F n hn j (by omega) (by omega)
    exact (chartEquiv hf hk hc hp (j := j) (by omega)).toEquiv.subsingleton
  let e := (chartEquiv hf hk hc hp hn).trans (singularHomologyEuclSphereTopEquiv F n hn)
  refine ⟨e.toEquiv.nontrivial, ?_, ?_⟩
  · constructor
    intro x y
    apply Subtype.ext
    apply e.injective
    have one : ∀ a : ZMod 2, a ≠ 0 → a = 1 := by decide
    exact (one _ ((map_ne_zero_iff _ e.injective).mpr x.property)).trans
      (one _ ((map_ne_zero_iff _ e.injective).mpr y.property)).symm
  · rintro _ ⟨x, hx, rfl⟩ h
    have hi := restrict_point hf hk hc hx hn
    rw [image_singleton] at hi
    exact hi h

private def ConvexPiece (f : E.{u} n → X) (A : Set X) :=
  ∃ K, IsCompact K ∧ Convex ℝ K ∧ f '' K = A

private theorem basis (hf : IsOpenEmbedding f) (hn : 1 ≤ n) :
    Basis (range f) (ConvexPiece f) n := by
  refine ⟨hn, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨K, hk, -, rfl⟩
    exact hk.image hf.continuous
  · rintro _ _ ⟨K, hk, hc, rfl⟩ ⟨L, hl, hd, rfl⟩
    exact ⟨K ∩ L, hk.inter hl, hc.inter hd, image_inter hf.injective⟩
  · rintro _ ⟨K, hk, hc, rfl⟩
    exact basic hf hk hc hn
  · rintro _ ⟨p, rfl⟩ V hv
    obtain ⟨r, hr, hs⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
      (hf.continuous.continuousAt.preimage_mem_nhds hv)
    refine ⟨f '' closedBall p r,
      ⟨_, isCompact_closedBall _ _, convex_closedBall _ _, rfl⟩, ?_, image_subset_iff.mpr hs⟩
    exact interior_maximal (image_mono ball_subset_closedBall) (hf.isOpenMap _ isOpen_ball)
      (mem_image_of_mem f (mem_ball_self hr))

private theorem contradiction_dim [CompactSpace X] (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) : False := by
  refine impossible (X := X) (n := n) fun x ↦ ?_
  obtain ⟨e, he⟩ := (h x).change Homeomorph.ulift.{u, 0}.symm
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (e.open_target.mem_nhds (e.map_source he))
  let b := OpenPartialHomeomorph.univBall (e x) r
  let g := b.trans e.symm
  have hg : g.source = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    have hz : z ∈ b.source := by simp [b]
    refine ⟨hz, hs ?_⟩
    rw [← OpenPartialHomeomorph.univBall_target _ hr]
    exact b.map_source hz
  have hf := g.isOpenEmbedding hg
  have hx : g 0 = x := by
    change e.symm (b 0) = x
    rw [show b 0 = e x from OpenPartialHomeomorph.univBall_apply_zero _ _, e.left_inv he]
  exact ⟨range g, ConvexPiece g, mem_interior_iff_mem_nhds.mpr (hf.isOpen_range.mem_nhds ⟨0, hx⟩),
    basis hf hn,
    {0}, isCompact_singleton, convex_singleton _, by rw [image_singleton, hx]⟩

end
end TopologyByExample.LocalModels.Fundamental

namespace TopologyByExample.LocalModels

/-- A nontrivial compact manifold without boundary is not contractible. -/
public theorem Manifold.not_contractible {X : Type*} [TopologicalSpace X] (h : Manifold false X)
    [CompactSpace X] (hs : ¬Subsingleton X) : ¬ContractibleSpace X := by
  intro hc
  have : T2Space X := h.2.1
  obtain ⟨n, hn⟩ := h.1.out
  match n with
  | 0 =>
    have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
      obtain ⟨e, he⟩ := (show At x (Fin 0 → ℝ) from hn x)
      have heq : e.source = {x} :=
        Subset.antisymm (fun y hy ↦ e.injOn hy he (Subsingleton.elim _ _))
          (singleton_subset_iff.mpr he)
      exact heq ▸ e.open_source
    exact hs subsingleton_of_preconnected_totallyDisconnected
  | 1 =>
    have ha (x : X) : At x ℝ :=
      (show At x (Fin 1 → ℝ) from hn x).change (Homeomorph.funUnique (Fin 1) ℝ)
    exact Fundamental.contradiction_dim (X := X × X) (n := 1) le_rfl fun x ↦
      ((ha x.1).prod (ha x.2)).change Homeomorph.finTwoArrow.symm
  | k+2 => exact Fundamental.contradiction_dim (X := X) (n := k+1) (by omega) hn

end TopologyByExample.LocalModels

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PiGeneric
section _Consolidated_002

/-!
# Generic points under weak separation axioms

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The generic point itself is isolated by the Alexandrov property. -/
theorem HasGenericPoint.isolated_of_t0_alexandrov [h : HasGenericPoint X] [T0Space X]
    [AlexandrovDiscrete X] : HasIsolatedPoint X := by
  obtain ⟨p, hp⟩ := h.out
  refine ⟨p, isOpen_iff_forall_specializes.mpr ?_⟩
  rintro x y hxy (rfl : y = p)
  exact mem_singleton_iff.mpr (hxy.antisymm (hp x)).eq

/-- Quasi-sobriety supplies a generic point in the nonempty case. -/
theorem indiscrete_of_quasiSober_preirreducible_r0 [QuasiSober X] [PreirreducibleSpace X]
    [R0Space X] : IndiscreteTopology X := by
  cases isEmpty_or_nonempty X with
  | inl h => exact .of_forall_inseparable fun x ↦ isEmptyElim x
  | inr h =>
    have := HasGenericPoint.of_quasi_sober (X := X)
    exact HasGenericPoint.indiscrete

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PiHomotopy
section _Consolidated_003

/-!
# Contractions and based loops

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The smallest open neighbourhood contracts to its distinguished point. -/
theorem local_of_alexandrov [AlexandrovDiscrete X] : LocalContractible X := by
  intro x U hu
  have hx : x ∈ nhdsKer ({x} : Set X) := subset_nhdsKer rfl
  refine ⟨_, isOpen_nhdsKer.mem_nhds hx, isOpen_nhdsKer,
    nhdsKer_singleton_subset_iff_mem_nhds.mpr hu, ?_⟩
  exact SpecializationContractions.contractible_of_extremum ⟨x, hx⟩
    (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (mem_nhdsKer_singleton.mp y.property))

private theorem null_loop {f : C(X, Y)} (hf : f.Nullhomotopic) {x : X} (p : Path x x) :
    (p.map f.continuous).Homotopic (Path.refl (f x)) := by
  obtain ⟨y, ⟨F⟩⟩ := hf
  have h := Path.Homotopic.map_trans_evalAt F p
  have he : p.map (ContinuousMap.const X y).continuous = Path.refl y := Path.ext rfl
  rw [he] at h
  have ht := (h.trans (Path.Homotopic.trans_refl _)).hcomp
    (Path.Homotopic.refl (F.evalAt x).symm)
  exact (Path.Homotopic.trans_refl _).symm.trans
    (((Path.Homotopic.refl _).hcomp (Path.Homotopic.trans_symm _).symm).trans
      ((Path.Homotopic.trans_assoc _ _ _).symm.trans (ht.trans (Path.Homotopic.trans_symm _))))

/-- A nullhomotopic neighbourhood inclusion kills based loops. -/
theorem semi_simple (h : SemiContractible X) : SemiSimple X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h x
  refine ⟨s, hs, fun p hp ↦ ?_⟩
  let q := liftLoop p (mem_of_mem_nhds hs) hp
  have he : p = q.map continuous_subtypeVal := Path.ext rfl
  rw [he]
  exact null_loop hc q

private theorem joined_of_weak (h : WeakContractible X) (x y : X) : Joined x y := by
  let S := Metric.sphere (0 : EuclideanSpace ℝ (Fin 1)) 1
  let v : EuclideanSpace ℝ (Fin 1) := EuclideanSpace.single 0 1
  have hv : ‖v‖ = 1 := by simp [v, EuclideanSpace.single]
  let a : S := ⟨v, by simpa [S, Metric.mem_sphere] using hv⟩
  let b : S := ⟨-v, by simpa [S, Metric.mem_sphere] using hv⟩
  have hfin : S.Finite := by
    apply (Set.toFinite ({v, -v} : Set (EuclideanSpace ℝ (Fin 1)))).subset
    intro z hz
    have hn : z 0 = 1 ∨ z 0 = -1 := by
      simpa [S, Metric.mem_sphere, EuclideanSpace.norm_eq] using hz
    rcases hn with he | he
    · left
      exact PiLp.ext fun i ↦ by rw [Subsingleton.elim i 0]; simp [v, he]
    · right
      exact PiLp.ext fun i ↦ by rw [Subsingleton.elim i 0]; simp [v, he]
  have := hfin.to_subtype
  have hab : b ≠ a := by
    intro he
    have eq := congrArg (fun z : S ↦ z.val 0) he
    norm_num [a, b, v] at eq
  classical
  let f : C(S, X) := ⟨fun z ↦ if z = a then x else y, continuous_of_discreteTopology⟩
  obtain ⟨z, ⟨F⟩⟩ := h.2 0 f
  have hj : Joined (f a) (f b) := ⟨(F.evalAt a).trans (F.evalAt b).symm⟩
  simpa [f, hab] using hj

private theorem loop_of_weak (h : WeakContractible X) (x : X) (p : Path x x) :
    p.Homotopic (Path.refl x) := by
  let g := (p : unitInterval → X) ∘ Set.projIcc 0 1 zero_le_one
  have hg (t : unitInterval) : g t = p t := by
    simp only [g, Function.comp_apply, Set.projIcc_of_mem zero_le_one t.property]
  have he : g 0 = g 1 := (hg 0).trans (p.source.trans (p.target.symm.trans (hg 1).symm))
  let f : C(AddCircle (1 : ℝ), X) := ⟨AddCircle.liftIco 1 0 g,
    AddCircle.liftIco_zero_continuous he (p.continuous.comp continuous_projIcc).continuousOn⟩
  let e := Circle.sphereHomeomorph.trans (AddCircle.homeomorphCircle one_ne_zero).symm
  have hf : f.Nullhomotopic := by
    have hn := (h.2 1 (f.comp e.toContinuousMap)).comp_left e.symm.toContinuousMap
    convert! hn using 1
    ext u
    exact (congrArg f (e.apply_symm_apply u)).symm
  let q : Path (0 : AddCircle (1 : ℝ)) 0 :=
    { toFun := fun t ↦ (t.val : AddCircle (1 : ℝ))
      continuous_toFun := by fun_prop
      source' := by simp
      target' := by simp }
  have hq (t : unitInterval) : p t = f (q t) := by
    change p t = AddCircle.liftIco 1 0 g (t.val : AddCircle (1 : ℝ))
    rcases t.property.2.eq_or_lt with ht | ht
    · have et : t = 1 := Subtype.ext ht
      rw [et, p.target]
      change x = AddCircle.liftIco 1 0 g ((1 : ℝ) : AddCircle (1 : ℝ))
      rw [AddCircle.coe_period, ← AddCircle.coe_zero,
        AddCircle.liftIco_zero_coe_apply (left_mem_Ico.mpr zero_lt_one)]
      exact ((hg 0).trans p.source).symm
    · rw [AddCircle.liftIco_zero_coe_apply (show t.val ∈ Ico 0 1 from ⟨t.property.1, ht⟩)]
      exact (hg t).symm
  exact loop_map (q.map f.continuous) p (ContinuousMap.id _) (p.source.symm.trans
    ((hq 0).trans (congrArg f q.source))) (null_loop hf q) hq

/-- Only the zero- and one-dimensional spheres are needed for simple connectedness. -/
theorem unique_paths (h : WeakContractible X) : IsEmpty X ∨ SimplyConnectedSpace X := by
  have := h.1
  exact .inr (simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨h.1, joined_of_weak h⟩, loop_of_weak h⟩)

end TopologyByExample.LocalHomotopy

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PiLarge
section _Consolidated_004

/-!
# Discrete and indiscrete spaces of cardinality at least continuum

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Cardinal Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Take the other factor in the indiscrete product theorem to be a singleton. -/
theorem locallyArcConnectedSpace_of_large_indiscrete [IndiscreteTopology X] (h : ¬ #X < 𝔠) :
    LocallyInjectivelyPathConnectedSpace X :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (Homeomorph.prodUnique X Unit)).mp
    (locallyInjectivelyPathConnectedSpace_indiscrete_prod_of_not_small h)

/-- The whole space witnesses the required size. -/
theorem closedDiscreteContinuum_of_large_discrete [DiscreteTopology X] (h : ¬ #X < 𝔠) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨Set.univ, isClosed_univ, isDiscrete_univ_iff.mpr inferInstance, by
    rw [mk_univ]
    exact le_of_not_gt h⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.PiLocal
section _Consolidated_005

/-!
# Compact neighbourhoods, local separation and countable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Compact neighbourhoods and separation of distinguishable points give complete regularity. -/
theorem completelyRegular_of_weak_r1 [WeaklyLocallyCompactSpace X] [R1Space X] :
    CompletelyRegularSpace X :=
  completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- Countable intersections describing point closures suffice in the presence of compact
neighbourhoods. -/
theorem first_of_weak_r1_gdelta [WeaklyLocallyCompactSpace X] [R1Space X] [GDeltaSpace X] :
    FirstCountableTopology X :=
  firstCountableTopology_of_regularSpace_of_isGδ_closure
    (fun _ ↦ GDeltaSpace.out isClosed_closure) fun x ↦
      let ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
      ⟨K, hKx, hK.isCountablyCompact⟩

/-- Pseudometrizable open neighbourhoods form a quasi-sober cover. -/
theorem quasiSober_of_local_pseudo [h : LocallyPseudoMetrizableSpace X] : QuasiSober X := by
  let S := {U : Set X | IsOpen U ∧ PseudoMetrizableSpace U}
  have : ∀ U : S, QuasiSober U := by
    intro U
    have := U.property.2
    infer_instance
  refine quasiSober_of_open_cover S (fun U ↦ U.property.1) (eq_univ_of_forall fun x ↦ ?_)
  obtain ⟨s, hs, ht⟩ := h.out x
  obtain ⟨U, hUs, ho, hxu⟩ := mem_nhds_iff.mp hs
  exact mem_sUnion.mpr ⟨U, ⟨ho, (IsEmbedding.inclusion hUs).isInducing.pseudoMetrizableSpace⟩, hxu⟩

/-- The fibres of the Kolmogorov quotient give a countable closed partition. -/
theorem not_sigma_of_countable [Countable X] [R0Space X] (h : ¬ IndiscreteTopology X) :
    ¬ RadialMore.SigmaConnected X := by
  intro hs
  have : Countable (SeparationQuotient X) := surjective_mk.countable
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat (SeparationQuotient X)
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have hc (n : ℕ) : IsClosed {x : X | f (mk x) = n} :=
    ((finite_singleton n).preimage hf.injOn).isClosed.preimage continuous_mk
  apply h
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    mk_eq_mk.mp (hf (hs.out (f ∘ mk) hc x y))

/-- Enumerate pairs of points and basic neighbourhoods, excluding the point closure from
all other members at the corresponding level. -/
theorem developable_of_countable [SecondCountableTopology X] [Countable X] [R0Space X] :
    Develop.Developable X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨fun _ _ ↦ univ, fun _ x ↦ isEmptyElim x, fun x ↦ isEmptyElim x⟩
  | inr h =>
    obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
    have := hc.to_subtype
    let I := {p : X × B // p.1 ∈ p.2.val}
    have : Nonempty I := by
      obtain ⟨x⟩ := h
      obtain ⟨U, hu, hx, -⟩ := hb.mem_nhds_iff.mp (univ_mem (f := 𝓝 x))
      exact ⟨⟨(x, ⟨U, hu⟩), hx⟩⟩
    obtain ⟨e, he⟩ := exists_surjective_nat I
    let V (p : I) (y : X) := if y ∈ p.val.2.val then p.val.2.val else (closure {p.val.1})ᶜ
    refine ⟨fun n ↦ V (e n), fun n y ↦ ?_, fun x U hu ↦ ?_⟩
    · dsimp only [V]
      split
      · exact ⟨hb.isOpen (e n).val.2.property, by assumption⟩
      · rename_i hy
        refine ⟨isClosed_closure.isOpen_compl, fun hcl ↦ hy ?_⟩
        exact (specializes_iff_mem_closure.mpr hcl).symm.mem_open
          (hb.isOpen (e n).val.2.property) (e n).property
    · obtain ⟨W, hw, hx, hs⟩ := hb.mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := he ⟨(x, ⟨W, hw⟩), hx⟩
      refine ⟨n, fun y ↦ ?_⟩
      dsimp only
      rw [hn]
      simp only [V]
      split
      · exact fun _ ↦ hs
      · exact fun h ↦ (h (subset_closure rfl)).elim

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.PiMonotone
section _Consolidated_006

/-!
# Countable paracompactness from monotone normality

The argument uses the well-ordering idea in David Gao's answer to
https://math.stackexchange.com/questions/5012078. Here we index sequences by
lower bounds for the ranks, so that no subsequence extraction is necessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

variable {X : Type*} [TopologicalSpace X]

private theorem selector (r : X → ℕ) (V : X → ℕ → Set X)
    (hm : ∀ x, Antitone (V x))
    (hc : ∀ x y, y ∈ closure (V x 0) → r y ≤ r x) :
    ∃ W : X → Set X, (∀ y, IsOpen (W y) ∧ y ∈ W y) ∧
      ∀ (a : ℕ → X), (∀ n, n ≤ r (a n)) →
        (∀ i j, r (a i) < r (a j) → a i ∈ W (a j)) →
        (∀ i j, r (a i) < r (a j) → a i ∈ V (a j) (r (a j))) →
        (∀ x y z n, r x < r y → r y < n → n ≤ r z →
          x ∈ V y (r y) → x ∈ V z (n - r x) → y ∈ V z (n - r y)) → False := by
  classical
  let A := {a : ℕ → X // ∀ n, n ≤ r (a n)}
  let R (x : X) : Set A := {b | ∀ n, r x < n → x ∈ V (b.val n) (n - r x)}
  have wf : WellFounded (WellOrderingRel : A → A → Prop) := WellOrderingRel.isWellOrder.wf
  have pick (x : X) : ∃ W : Set X, (IsOpen W ∧ x ∈ W) ∧
      ∀ b ∈ R x, (∀ c ∈ R x, ¬WellOrderingRel c b) →
        ∀ m, m < r x → r (b.val m) < r x → Disjoint W (closure (V (b.val m) 0)) := by
    by_cases h : (R x).Nonempty
    · let b := wf.min (R x) h
      let I := {m | m < r x ∧ r (b.val m) < r x}
      have hi : I.Finite := (finite_Iio (r x)).subset fun _ hm ↦ hm.1
      refine ⟨⋂ m ∈ I, (closure (V (b.val m) 0))ᶜ,
        ⟨hi.isOpen_biInter fun _ _ ↦ isClosed_closure.isOpen_compl,
        mem_iInter₂.mpr fun m hm hx ↦ hm.2.not_ge (hc _ _ hx)⟩, ?_⟩
      intro c hcr hl m hm hr
      have he : c = b := Std.Trichotomous.trichotomous (r := WellOrderingRel) c b
        (wf.not_lt_min _ hcr) (hl b (wf.min_mem _ h))
      subst c
      exact disjoint_left.mpr fun y hy hz ↦ mem_iInter₂.mp hy m ⟨hm, hr⟩ hz
    exact ⟨univ, ⟨isOpen_univ, trivial⟩, fun b hb ↦ (h ⟨b, hb⟩).elim⟩
  choose W hw hex using pick
  refine ⟨W, hw, ?_⟩
  intro a ha hw' hv hs
  let T := ⋃ i, R (a i)
  have ht : T.Nonempty := ⟨⟨a, ha⟩, mem_iUnion.mpr ⟨0, fun n hn ↦
    hm (a n) ((Nat.sub_le _ _).trans (ha n)) (hv 0 n (hn.trans_le (ha n)))⟩⟩
  let b := wf.min T ht
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show b ∈ T from wf.min_mem T ht)
  let m := r (a i) + 1
  let j := r (b.val m) + 1
  have hmi : r (a i) < m := Nat.lt_succ_self _
  have hmj : r (b.val m) < r (a j) := (Nat.lt_succ_self _).trans_le (ha j)
  have hij := hmi.trans_le ((b.property m).trans hmj.le)
  have hj : b ∈ R (a j) := fun n hn ↦
    hs _ _ _ n hij hn (b.property n) (hv i j hij) (hi n (hij.trans hn))
  exact disjoint_left.mp (hex _ b hj (fun c h ↦ wf.not_lt_min T (mem_iUnion.mpr ⟨j, h⟩))
    m ((b.property m).trans_lt hmj) hmj) (hw' i j hij)
    (subset_closure (hm _ (Nat.zero_le _) (hi m hmi)))

/-- A monotonically normal space is countably paracompact. -/
theorem countablyParacompact [MonotonicallyNormalSpace X] : CountablyParacompactSpace X := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  refine countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty fun F hf hm he ↦ ?_
  have out (x : X) : ∃ n, x ∉ F n := by
    by_contra! h
    exact (show x ∉ ⋂ n, F n by rw [he]; simp) (mem_iInter.mpr h)
  let r (x : X) := Nat.find (out x)
  have init (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ closure U ⊆ (F (r x))ᶜ := by
    obtain ⟨U, hu, hx, h⟩ := normal_exists_closure_subset isClosed_singleton
      (hf (r x)).isOpen_compl (singleton_subset_iff.mpr (Nat.find_spec (out x)))
    exact ⟨U, hu, hx (mem_singleton _), h⟩
  choose U hu hxu hcu using init
  obtain ⟨m, ho, hcross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let V (x : X) : ℕ → Set X := Nat.rec (U x) fun _ s ↦ m x s ∩ s
  have hv (x : X) (n : ℕ) : IsOpen (V x n) ∧ x ∈ V x n := by
    induction n with
    | zero => exact ⟨hu x, hxu x⟩
    | succ n ih =>
      obtain ⟨ha, hb⟩ := ho x _ ih.1 ih.2
      exact ⟨ha.inter ih.1, hb, ih.2⟩
  have hd (x : X) : Antitone (V x) :=
    antitone_nat_of_succ_le fun n ↦ inter_subset_right
  have hr (x y : X) (h : y ∈ closure (V x 0)) : r y ≤ r x :=
    Nat.find_min' (out y) (hcu x h)
  have bound {x y : X} {n : ℕ} (h : y ∈ V x n) : r y ≤ r x :=
    hr x y (subset_closure (hd x (Nat.zero_le _) h))
  obtain ⟨W, hw, hbad⟩ := selector r V hd hr
  let P (x : X) := W x ∩ V x (r x)
  have hp (x : X) : IsOpen (P x) ∧ x ∈ P x :=
    ⟨(hw x).1.inter (hv x _).1, (hw x).2, (hv x _).2⟩
  let G (n : ℕ) := ⋃ x ∈ F n, m x (P x)
  have hg (n : ℕ) : IsOpen (G n) :=
    isOpen_biUnion fun x _ ↦ (ho x _ (hp x).1 (hp x).2).1
  have hfg (n : ℕ) : F n ⊆ G n := fun x hx ↦
    mem_iUnion₂.mpr ⟨x, hx, (ho x _ (hp x).1 (hp x).2).2⟩
  choose H hH hFH hHG using fun n ↦ normal_exists_closure_subset (hf n) (hg n) (hfg n)
  refine ⟨H, hH, hFH, eq_empty_of_forall_notMem fun p h ↦ ?_⟩
  choose a ha hap using fun n ↦ mem_iUnion₂.mp (hHG n (mem_iInter.mp h n))
  have hle (n : ℕ) : n ≤ r (a n) := le_of_not_gt fun hl ↦
    Nat.find_spec (out (a n)) (hm hl.le (ha n))
  have ha' (i j : ℕ) (hij : r (a i) < r (a j)) : a i ∈ P (a j) :=
    (hcross _ _ (hp _).1 (hp _).2 _ _ (hp _).1 (hp _).2
      ⟨p, hap i, hap j⟩).resolve_right fun h ↦ hij.not_ge (bound h.2)
  refine hbad a hle (fun i j h ↦ (ha' i j h).1) (fun i j h ↦ (ha' i j h).2) ?_
  intro x y z n hxy hyn hn hxy' hxz
  have h1 : x ∈ V y (0 + 1) := hd y (show 0 + 1 ≤ r y by omega) hxy'
  have h2 : x ∈ V z (n - r y + 1) := hd z (show n - r y + 1 ≤ n - r x by omega) hxz
  exact (hcross y _ (hv y 0).1 (hv y 0).2 z _ (hv z (n - r y)).1 (hv z _).2
    ⟨x, h1.1, h2.1⟩).resolve_right fun h ↦ (hyn.trans_le hn).not_ge (bound (n := 0) h)

end TopologyByExample.MonotoneCover

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.PiInterleaving
section _Consolidated_007

/-!
# Interleaving ranks of inverse stars

Repeated inverse stars assign increasing initial segments of a well-order to
each point. Under a crossing condition the unions agree at nearby points
when the first segment of inverse stars has no greatest member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [LinearOrder ι]

/-- Rank cuts obtained by iterating shrinking inverse stars. -/
def D (r : X → ι) (W : X → ℕ → Set X) : ℕ → X → Set ι
  | 0, x => Iic (r x)
  | j + 1, x => ⋂ n, ⋃ y, ⋃ (_ : x ∈ W y n), D r W j y

variable {r : X → ι} {W : X → ℕ → Set X} {x y : X} {i : ι} {j : ℕ}

/-- Membership in the next rank cut can be witnessed at each depth. -/
theorem D_succ_iff : i ∈ D r W (j + 1) x ↔ ∀ n, ∃ z, x ∈ W z n ∧ i ∈ D r W j z := by
  simp only [D, mem_iInter, mem_iUnion, exists_prop]

/-- The successive cuts increase if each neighbourhood contains its centre. -/
theorem D_mono (hc : ∀ x n, x ∈ W x n) (r : X → ι) (x : X) :
    Monotone (fun j ↦ D r W j x) :=
  monotone_nat_of_le_succ fun _ _ hi ↦ D_succ_iff.mpr fun n ↦ ⟨x, hc x n, hi⟩

/-- Each rank cut is downward closed. -/
theorem D_lower (r : X → ι) (W : X → ℕ → Set X) (j : ℕ) (x : X) :
    IsLowerSet (D r W j x) := by
  induction j generalizing x with
  | zero => exact IsLowerSet.Iic _
  | succ j ih =>
    intro a b hab ha
    refine D_succ_iff.mpr fun n ↦ ?_
    obtain ⟨z, hz, ha'⟩ := D_succ_iff.mp ha n
    exact ⟨z, hz, ih z hab ha'⟩

/-- A decreasing sequence of initial segments stabilizes. -/
theorem D_stable [WellFoundedLT ι] (ha : ∀ x, Antitone (W x)) (r : X → ι) (j : ℕ) (x : X) :
    ∃ n, ∀ m ≥ n, ∀ y, x ∈ W y m → D r W j y ⊆ D r W (j + 1) x := by
  classical
  rcases (D r W (j + 1) x)ᶜ.eq_empty_or_nonempty with he | hs
  · exact ⟨0, fun _ _ _ _ i _ ↦ by_contra fun h ↦
      (show i ∈ (∅ : Set ι) by exact he ▸ (show i ∈ (D r W (j + 1) x)ᶜ from h)).elim⟩
  have wf : WellFounded ((· < ·) : ι → ι → Prop) := (inferInstance : WellFoundedLT ι)
  let b := wf.min _ hs
  have hb : b ∉ D r W (j + 1) x := wf.min_mem _ hs
  rw [D_succ_iff] at hb
  push Not at hb
  obtain ⟨n, hn⟩ := hb
  exact ⟨n, fun _ hm y hy i hi ↦ by_contra fun h ↦ hn y (ha y hm hy)
    (D_lower r W j y (le_of_not_gt (wf.not_lt_min _ (show i ∈ (D r W (j + 1) x)ᶜ from h))) hi)⟩

variable (hc : ∀ x n, x ∈ W x n)
    (hr : ∀ x y, x ∈ W y 0 → r x ≤ r y)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)

include hc hr hcross in
/-- A neighbourhood of depth j suffices to bound the j-th cut of its points. -/
theorem D_subset (j : ℕ) {x y : X} (h : x ∈ W y j) : D r W j x ⊆ D r W j y := by
  induction j generalizing x y with
  | zero => exact Iic_subset_Iic.mpr (hr _ _ h)
  | succ j ih =>
    intro i hi
    refine D_succ_iff.mpr fun n ↦ ?_
    obtain ⟨z, hz, hi'⟩ := D_succ_iff.mp hi (n + 1)
    rcases hcross _ _ _ _ _ h hz with he | he
    · exact ⟨z, he, hi'⟩
    · exact ⟨y, hc _ _, ih he hi'⟩

/-- The initial cut consists of ranks at most the rank of the point. -/
theorem D_zero (r : X → ι) (W : X → ℕ → Set X) (x : X) : D r W 0 x = Iic (r x) :=
  by rw [D]

variable (ha : ∀ x, Antitone (W x))

include hr hcross in
private theorem advance (h : x ∈ W y 1) {z : X} (hz : x ∈ W z 1)
    (hy : r y ∈ D r W 1 x) (hz' : r z ∈ D r W 1 x)
    (hl : ∀ i ∈ D r W 1 x, ∃ k ∈ D r W 1 x, i < k) (n : ℕ) :
    ∃ w, x ∈ W w (n + 1) ∧ y ∈ W w n ∧ z ∈ W w n := by
  have hm : max (r y) (r z) ∈ D r W 1 x := by
    rcases le_total (r y) (r z) with e | e
    · rwa [max_eq_right e]
    · rwa [max_eq_left e]
  obtain ⟨i, hi, hlt⟩ := hl _ hm
  obtain ⟨w, hw, hiw⟩ := D_succ_iff.mp hi (n + 1)
  have hg : max (r y) (r z) < r w := hlt.trans_le (show i ≤ r w from hiw)
  exact ⟨w, hw, (hcross x y w 0 n h hw).resolve_right (fun e ↦
    (max_lt_iff.mp hg).1.not_ge (hr _ _ e)),
    (hcross x z w 0 n hz hw).resolve_right (fun e ↦
    (max_lt_iff.mp hg).2.not_ge (hr _ _ e))⟩

include hc hr hcross ha in
/-- An inverse-star cut with no last rank gives interleaving of all subsequent cuts. -/
theorem D_interleave [WellFoundedLT ι] (h : x ∈ W y 1) (hy : r y ∈ D r W 1 x)
    (hl : ∀ i ∈ D r W 1 x, ∃ k ∈ D r W 1 x, i < k) (j : ℕ) :
    D r W (j + 1) x ⊆ D r W (j + 1) y ∧ D r W j y ⊆ D r W (j + 1) x := by
  constructor
  · intro i hi
    apply D_succ_iff.mpr
    intro n
    obtain ⟨m, hm⟩ := D_stable ha r 0 x
    obtain ⟨z, hz, hiz⟩ := D_succ_iff.mp hi (m + 1)
    have hzr : r z ∈ D r W 1 x := hm (m + 1) (by omega) z hz (show r z ≤ r z from le_rfl)
    obtain ⟨w, -, hw, hw'⟩ := advance hr hcross h
      (ha z (by omega : 1 ≤ m + 1) hz) hy hzr hl (max n j)
    exact ⟨w, ha w (le_max_left _ _) hw,
      D_subset hc hr hcross j (ha w (le_max_right _ _) hw') hiz⟩
  · intro i hi
    apply D_succ_iff.mpr
    intro n
    obtain ⟨w, hw, hw', -⟩ := advance hr hcross h h hy hy hl (max n j)
    exact ⟨w, ha w (by omega : n ≤ max n j + 1) hw,
      D_subset hc hr hcross j (ha w (le_max_right _ _) hw') hi⟩

include hc hr hcross ha in
/-- The union of the iterated cuts is locally constant on each stabilized limit stratum. -/
theorem interleave [WellFoundedLT ι] (h : x ∈ W y 2) (hy : r y ∈ D r W 1 x)
    (hl : ∀ i ∈ D r W 1 x, ∃ k ∈ D r W 1 x, i < k) :
    (⋃ j, D r W j x) = ⋃ j, D r W j y := by
  have hi := D_interleave hc hr hcross ha (ha y (by decide : 1 ≤ 2) h) hy hl
  exact Subset.antisymm
    (iUnion_subset fun j ↦ ((D_mono hc r x (Nat.le_succ j)).trans (hi j).1).trans
      (subset_iUnion (fun n ↦ D r W n y) (j + 1)))
    (iUnion_subset fun j ↦ (hi j).2.trans (subset_iUnion (fun n ↦ D r W n x) (j + 1)))

end TopologyByExample.MonotoneCover

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.PiMonotoneReduction
section _Consolidated_008

/-!
# Reduction to increasing well-ordered open covers

The reduction uses the cardinal induction in John Mack, Directed covers and
paracompact spaces, Theorem 5, with the shrinking lemma in normal spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.MonotoneCover

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem combine {ι : Type*} {J : ι → Type*} {V : ι → Set X}
    (hv : LocallyFinite V) {U : ∀ i, J i → Set X} (hu : ∀ i, LocallyFinite (U i)) :
    LocallyFinite (fun p : Sigma J ↦ V p.1 ∩ U p.1 p.2) := by
  intro x
  obtain ⟨N, hn, hf⟩ := hv x
  let s := {i | (V i ∩ N).Nonempty}
  choose W hw hg using fun i ↦ hu i x
  refine ⟨N ∩ ⋂ i ∈ s, W i, inter_mem hn ((biInter_mem hf).mpr (fun i _ ↦ hw i)), ?_⟩
  refine (hf.biUnion fun i _ ↦ (hg i).image (Sigma.mk i)).subset ?_
  rintro ⟨i,j⟩ ⟨y, ⟨hy, hy'⟩, hN, hW⟩
  have hi : i ∈ s := ⟨y, hy, hN⟩
  exact mem_biUnion hi ⟨j, ⟨y, hy', mem_iInter₂.mp hW i hi⟩, rfl⟩

/-- In a normal space it suffices to refine increasing well-ordered open covers. -/
theorem paracompact_of_increasing [NormalSpace X]
    (h : ∀ (ι : Type u) [LinearOrder ι] [WellFoundedLT ι], ∀ U : ι → Set X,
      Monotone U → (∀ i, IsOpen (U i)) → (∀ x, ∃ i, x ∈ U i) →
      ∃ V : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ x, ∃ i, x ∈ V i) ∧
        LocallyFinite V ∧ ∀ i, V i ⊆ U i) : ParacompactSpace X := by
  classical
  suffices aux : ∀ κ : Cardinal.{u}, ∀ (ι : Type u), #ι = κ → ∀ U : ι → Set X,
      (∀ i, IsOpen (U i)) → ∀ F : Set X, IsClosed F → (∀ x ∈ F, ∃ i, x ∈ U i) →
      ∃ (J : Type u) (V : J → Set X), (∀ j, IsOpen (V j)) ∧ (∀ x ∈ F, ∃ j, x ∈ V j) ∧
        LocallyFinite V ∧ ∀ j, ∃ i, V j ⊆ U i by
    constructor
    intro ι U ho hc
    obtain ⟨J, V, hv, hv', hf, hr⟩ := aux _ ι rfl U ho univ isClosed_univ
      (fun x _ ↦ iUnion_eq_univ_iff.mp hc x)
    exact ⟨J, V, hv, iUnion_eq_univ_iff.mpr fun x ↦ hv' x trivial, hf, hr⟩
  intro κ
  induction κ using (wellFounded_lt (α := Cardinal.{u})).induction with
  | h κ ih =>
    intro ι he U ho F hF hc
    subst κ
    cases finite_or_infinite ι with
    | inl hfin => exact ⟨ι, U, ho, hc, locallyFinite_of_finite U, fun i ↦ ⟨i, Subset.rfl⟩⟩
    | inr hinf =>
    obtain ⟨ord, wf, he⟩ := exists_ord_eq_type_lt ι
    let A (i : ι) := Fᶜ ∪ ⋃ j ≤ i, U j
    have ha : Monotone A := fun _ _ hij ↦ union_subset_union_right _ <|
      iUnion₂_subset fun k hk ↦ subset_iUnion₂ (s := fun i (_ : i ≤ _) ↦ U i) k (hk.trans hij)
    have hao (i) : IsOpen (A i) :=
      hF.isOpen_compl.union (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j)
    have hac (x) : ∃ i, x ∈ A i := by
      by_cases hx : x ∈ F
      · obtain ⟨i, hi⟩ := hc x hx
        exact ⟨i, .inr (mem_iUnion₂.mpr ⟨i, le_rfl, hi⟩)⟩
      exact ⟨Classical.arbitrary ι, .inl hx⟩
    obtain ⟨V, hv, hvc, hvf, hva⟩ := h ι A ha hao hac
    obtain ⟨W, hwc, hw, hwv⟩ := exists_iUnion_eq_closure_subset hv hvf.point_finite
      (iUnion_eq_univ_iff.mpr hvc)
    let B (i : ι) := F ∩ closure (W i)
    have hb (i : ι) (x) (hx : x ∈ B i) : ∃ j : Iic i, x ∈ U j := by
      obtain ⟨j,hj,hx'⟩ := mem_iUnion₂.mp
        ((hva i (hwv i hx.2)).resolve_left fun h' ↦ h' hx.1)
      exact ⟨⟨j,hj⟩, hx'⟩
    choose J T ht htc htf htr using fun i ↦
      ih _ (mk_Iic_lt i he (aleph0_le_mk ι)) _ rfl (fun j : Iic i ↦ U j)
        (fun _ ↦ ho _) (B i) (hF.inter isClosed_closure) (hb i)
    refine ⟨Sigma J, fun p ↦ W p.1 ∩ T p.1 p.2,
      fun p ↦ (hw _).inter (ht _ _), ?_,
      combine (hvf.subset fun i ↦ subset_closure.trans (hwv i)) htf, ?_⟩
    · intro x hx
      obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hwc x
      obtain ⟨j, hj⟩ := htc i x ⟨hx, subset_closure hi⟩
      exact ⟨⟨i,j⟩, hi, hj⟩
    · rintro ⟨i,j⟩
      obtain ⟨k,hk⟩ := htr i j
      exact ⟨k, inter_subset_right.trans hk⟩

open scoped Function

/-- Countably many disjoint open layers suffice to obtain a precise locally
finite open refinement in a monotonically normal space. -/
theorem refine_disjoint [MonotonicallyNormalSpace X] {ι : Type*} {U : ι → Set X}
    (V : ℕ → ι → Set X) (ho : ∀ n i, IsOpen (V n i))
    (hc : ∀ x, ∃ n i, x ∈ V n i) (hd : ∀ n, Pairwise (Disjoint on V n))
    (hr : ∀ n i, V n i ⊆ U i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ x, ∃ i, x ∈ W i) ∧
      LocallyFinite W ∧ ∀ i, W i ⊆ U i := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  have : CountablyParacompactSpace X := countablyParacompact
  let L (n : ℕ) := ⋃ i, V n i
  have hl : ⋃ n, L n = Set.univ := by
    simpa only [L, iUnion_eq_univ_iff, mem_iUnion] using hc
  obtain ⟨T, hto, htc, htf, ht⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range L) (countable_range _) (forall_mem_range.mpr fun n ↦ isOpen_iUnion (ho n))
    (by rwa [sUnion_range])
  have sub (t : T) : ∃ n, t.val ⊆ L n := by
    obtain ⟨_, ⟨n,rfl⟩, hs⟩ := ht _ t.property
    exact ⟨n,hs⟩
  choose n hn using sub
  obtain ⟨B, hbc, hbo, hb⟩ := exists_iUnion_eq_closure_subset
    (fun t : T ↦ hto _ t.property) htf.point_finite
    (by rwa [iUnion_subtype, sUnion_eq_biUnion.symm])
  let A (t : T) (i : ι) := B t ∩ V (n t) i
  have ha (t : T) : LocallyFinite (A t) := by
    intro x
    by_cases h : x ∈ closure (B t)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hn t (hb t h))
      refine ⟨V (n t) i, (ho _ _).mem_nhds hi, (finite_singleton i).subset ?_⟩
      rintro j ⟨y, hy, hy'⟩
      exact show j = i from by_contra fun hji ↦
        disjoint_left.mp (hd _ hji) hy.2 hy'
    refine ⟨(closure (B t))ᶜ, isClosed_closure.isOpen_compl.mem_nhds h,
      (finite_empty (α := ι)).subset ?_⟩
    rintro j ⟨y, hy, hy'⟩
    exact (hy' (subset_closure hy.1)).elim
  refine ⟨fun i ↦ ⋃ t, A t i, fun i ↦ isOpen_iUnion fun t ↦ (hbo t).inter (ho _ _),
    ?_, ?_, fun i ↦ iUnion_subset fun t ↦ inter_subset_right.trans (hr _ i)⟩
  · intro x
    obtain ⟨t, hx⟩ := iUnion_eq_univ_iff.mp hbc x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hn t (hb t (subset_closure hx)))
    exact ⟨i, mem_iUnion.mpr ⟨t, hx, hi⟩⟩
  · have hf : LocallyFinite B := htf.subset fun t ↦ subset_closure.trans (hb t)
    intro x
    obtain ⟨N, hN, hfin⟩ := combine hf ha x
    refine ⟨N, hN, (hfin.image (fun p ↦ p.2)).subset ?_⟩
    rintro i ⟨y, hy, hy'⟩
    obtain ⟨t, ht'⟩ := mem_iUnion.mp hy
    exact ⟨⟨t,i⟩, ⟨y, ⟨ht'.1, ht'⟩, hy'⟩, rfl⟩

end TopologyByExample.MonotoneCover

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.PiMonotoneStars
section _Consolidated_009

/-!
# Inverse stars in complete monotonically normal spaces

The centers of the neighborhoods containing a given point can be covered by
finitely many members of a prescribed cover. We well-order the filters that
escape the cover and use their failure to be Cauchy to choose neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter Uniformity

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*}

private def Small (U : ι → Set X) (S : Set X) : Prop :=
  ∃ s : Set ι, s.Finite ∧ ∀ y ∈ S, ∃ i ∈ s, y ∈ U i

private def Escaping (U : ι → Set X) :=
  {p : Filter X // p.NeBot ∧ ∀ i, (U i)ᶜ ∈ p}

private theorem escape {U : ι → Set X} (S : ℕ → Set X) (hs : Antitone S)
    (hb : ∀ n, ¬Small U (S n)) : ∃ p : Escaping U, ∀ n, S n ∈ p.val := by
  let p : Filter X := {
    sets := {T | ∃ n, ∃ s : Set ι, s.Finite ∧ ∀ y ∈ S n, (∀ i ∈ s, y ∉ U i) → y ∈ T}
    univ_sets := ⟨0, ∅, finite_empty, fun _ _ _ ↦ trivial⟩
    sets_of_superset := by
      rintro a b ⟨n,s,hf,h⟩ hab
      exact ⟨n,s,hf, fun y hy ht ↦ hab (h y hy ht)⟩
    inter_sets := by
      rintro a b ⟨n,s,hf,h⟩ ⟨m,t,hg,g⟩
      exact ⟨max n m, s ∪ t, hf.union hg, fun y hy ht ↦
        ⟨h y (hs (le_max_left _ _) hy) (fun i hi ↦ ht i (.inl hi)),
          g y (hs (le_max_right _ _) hy) (fun i hi ↦ ht i (.inr hi))⟩⟩ }
  have hp : p.NeBot := by
    apply neBot_iff.mpr
    intro heq
    have : ∅ ∈ p := heq.symm ▸ (show (∅ : Set X) ∈ (⊥ : Filter X) from trivial)
    revert this
    rintro ⟨n,s,hf,h⟩
    refine hb n ⟨s,hf, fun y hy ↦ ?_⟩
    by_contra! he
    exact h y hy he
  exact ⟨⟨p, hp, fun i ↦ ⟨0,{i},finite_singleton _, fun _ _ h ↦ h i rfl⟩⟩,
    fun n ↦ ⟨n,∅,finite_empty, fun _ h _ ↦ h⟩⟩

private theorem separate [UniformSpace X] [CompleteSpace X]
    {U : ι → Set X} (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (p : Escaping U) : ∃ E : X → Set X, (∀ x, IsOpen (E x) ∧ x ∈ E x) ∧
      ∀ T ∈ p.val, ∃ a ∈ T, ∃ b ∈ T, ∀ z, a ∈ E z → b ∉ E z := by
  have hp := p.property.1
  have h : ¬Cauchy p.val := by
    intro h
    obtain ⟨x, hx⟩ := cauchy_iff_exists_le_nhds.mp h
    obtain ⟨i, hi⟩ := hc x
    obtain ⟨y, hy, hny⟩ := Filter.nonempty_of_mem (inter_mem (hx ((ho i).mem_nhds hi))
      (p.property.2 i))
    exact hny hy
  rw [cauchy_iff] at h
  obtain ⟨s, hs, ht⟩ := not_forall.mp (show ¬∀ s ∈ 𝓤 X, ∃ t ∈ p.val, t ×ˢ t ⊆ s from
    fun h' ↦ h ⟨hp, h'⟩) |>.imp fun _ h' ↦ not_imp.mp h'
  obtain ⟨w, hw, hsym, hsub⟩ := comp_symm_mem_uniformity_sets hs
  refine ⟨fun z ↦ interior (SetRel.ball w z), fun z ↦
    ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (SetRel.ball_mem_nhds z hw)⟩, ?_⟩
  intro T hT
  by_contra! h
  refine ht ⟨T, hT, ?_⟩
  rintro ⟨a,b⟩ ⟨ha,hb⟩
  obtain ⟨z, hz, hz'⟩ := h a ha b hb
  exact hsub (SetRel.prodMk_mem_comp (show a ∈ SetRel.ball w z from interior_subset hz)
    (SetRel.symm w (show b ∈ SetRel.ball w z from interior_subset hz')))

/-- Each point belongs to neighborhoods whose centers can all be covered by
finitely many members of the original open cover. -/
theorem finiteStars [t : TopologicalSpace X] [MonotonicallyNormalSpace X]
    [DieudonneCompleteSpace X] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ W : X → Set X, (∀ x, IsOpen (W x) ∧ x ∈ W x) ∧
      ∀ x, ∃ s : Set ι, s.Finite ∧ ∀ y, x ∈ W y → ∃ i ∈ s, y ∈ U i := by
  classical
  obtain ⟨u, he, hu⟩ := DieudonneCompleteSpace.out (X := X)
  subst t
  choose i hi using hc
  obtain ⟨m, hm, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let V (x : X) : ℕ → Set X := Nat.rec (U (i x)) fun _ s ↦ m x s ∩ s
  have hv (x : X) (n : ℕ) : IsOpen (V x n) ∧ x ∈ V x n := by
    induction n with
    | zero => exact ⟨ho _, hi x⟩
    | succ n ih =>
      obtain ⟨ha, hb⟩ := hm x _ ih.1 ih.2
      exact ⟨ha.inter ih.1, hb, ih.2⟩
  have hd (x : X) : Antitone (V x) :=
    antitone_nat_of_succ_le fun n ↦ inter_subset_right
  let S (x : X) (n : ℕ) := {y | x ∈ V y n}
  have hs (x : X) : Antitone (S x) := fun _ _ h y hy ↦ hd y h hy
  let R (x : X) : Set (Escaping U) := {p | ∀ n, S x n ∈ p.val}
  have propagate (x y : X) (h : x ∈ V y 1) (p : Escaping U) (hp : p ∈ R x) : p ∈ R y := by
    intro n
    refine mem_of_superset (inter_mem (hp (n+1)) (p.property.2 (i y))) ?_
    rintro z ⟨hz, hn⟩
    exact (cross y _ (ho _) (hi y) z _ (hv z n).1 (hv z n).2
      ⟨x, h.1, (show x ∈ V z (n+1) from hz).1⟩).resolve_right hn
  have small (y : X) (h : ¬(R y).Nonempty) : ∃ n, Small U (S y n) := by
    by_contra! hf
    exact h (escape _ (hs y) hf)
  let G (n : ℕ) := {x | Small U (S x n)}
  have good (y : X) (h : ¬(R y).Nonempty) : ∃ n, y ∈ interior (G n) := by
    obtain ⟨n, s, hf, hc'⟩ := small y h
    refine ⟨n+1, mem_interior.mpr ⟨V y 1, ?_, (hv y 1).1, (hv y 1).2⟩⟩
    intro x hx
    refine ⟨insert (i y) s, hf.insert _, ?_⟩
    intro z hz
    rcases cross y _ (ho _) (hi y) z _ (hv z n).1 (hv z n).2
      ⟨x, hx.1, (show x ∈ V z (n+1) from hz).1⟩ with h'|h'
    · obtain ⟨j, hj, hz'⟩ := hc' z h'
      exact ⟨j, .inr hj, hz'⟩
    exact ⟨i y, .inl rfl, h'⟩
  choose E hopen hsep using separate ho (fun x ↦ ⟨i x, hi x⟩)
  have wf : WellFounded (WellOrderingRel : Escaping U → Escaping U → Prop) :=
    WellOrderingRel.isWellOrder.wf
  let P (y : X) := if h : (R y).Nonempty then E (wf.min _ h) y ∩ V y 1
    else interior (G (good y h).choose) ∩ V y (good y h).choose
  have hp (y : X) : IsOpen (P y) ∧ y ∈ P y := by
    unfold P
    split
    · exact ⟨(hopen _ y).1.inter (hv y 1).1, (hopen _ y).2, (hv y 1).2⟩
    · rename_i h
      exact ⟨isOpen_interior.inter (hv y _).1, (good y h).choose_spec, (hv y _).2⟩
  have hsub (y : X) : P y ⊆ U (i y) := by
    unfold P
    split
    · exact fun _ h ↦ hd y (Nat.zero_le 1) h.2
    · rename_i h
      exact fun _ h' ↦ hd y (Nat.zero_le (good y h).choose) h'.2
  let Q (y : X) := m y (P y) ∩ P y
  have hq (y : X) : IsOpen (Q y) ∧ y ∈ Q y :=
    ⟨(hm y _ (hp y).1 (hp y).2).1.inter (hp y).1,
      (hm y _ (hp y).1 (hp y).2).2, (hp y).2⟩
  let W (y : X) := m y (Q y) ∩ Q y
  refine ⟨W, fun y ↦ ⟨(hm y _ (hq y).1 (hq y).2).1.inter (hq y).1,
    (hm y _ (hq y).1 (hq y).2).2, (hq y).2⟩, ?_⟩
  intro x
  have goodBound : Small U {y | x ∈ W y ∧ ¬(R y).Nonempty} := by
    by_cases h : ∃ n, x ∈ G n
    · obtain ⟨s, hf, hb⟩ := (show Small U (S x (Nat.find h)) from Nat.find_spec h)
      refine ⟨s, hf, ?_⟩
      rintro y ⟨hy, hn⟩
      have hy' := hy.2.2
      rw [show P y = _ from dite_eq_right hn] at hy'
      exact hb y (hd y (Nat.find_min' h (interior_subset hy'.1)) hy'.2)
    refine ⟨∅, finite_empty, ?_⟩
    rintro y ⟨hy, hn⟩
    have hy' := hy.2.2
    simp only [P, dite_eq_right hn] at hy'
    exact (h ⟨_, interior_subset hy'.1⟩).elim
  obtain ⟨s, hf, hb⟩ := goodBound
  let T := ⋃ y, ⋃ (_ : x ∈ W y), R y
  by_cases ht : T.Nonempty
  · let p := wf.min T ht
    obtain ⟨y, hy, hr⟩ := mem_iUnion₂.mp (show p ∈ T from wf.min_mem T ht)
    obtain ⟨a, ha, b, hb', hsep'⟩ := hsep p _ (hr 1)
    refine ⟨insert (i y) (insert (i a) (insert (i b) s)),
      ((hf.insert _).insert _).insert _, ?_⟩
    intro z hz
    by_cases hn : (R z).Nonempty
    case neg =>
      obtain ⟨j, hj, hz'⟩ := hb z ⟨hz, hn⟩
      exact ⟨j, .inr (.inr (.inr hj)), hz'⟩
    by_cases h : z ∈ U (i y)
    · exact ⟨i y, .inl rfl, h⟩
    have hyz : y ∈ Q z :=
      (cross y _ (hq y).1 (hq y).2 z _ (hq z).1 (hq z).2
        ⟨x, hy.1, hz.1⟩).resolve_right fun h' ↦ h (hsub y h'.2)
    have hyz' := hyz.2
    simp only [P, dite_eq_left hn] at hyz'
    have hpz := propagate y z hyz'.2 p hr
    have heq : wf.min (R z) hn = p :=
      Std.Trichotomous.trichotomous (r := WellOrderingRel) _ _
        (wf.not_lt_min T (mem_iUnion₂.mpr ⟨z, hz, wf.min_mem _ hn⟩))
        (wf.not_lt_min _ hpz)
    have aux (t : X) (ht' : t ∈ S y 1) : z ∈ U (i t) ∨ t ∈ E p z := by
      apply Or.imp_right _ (cross z _ (hp z).1 (hp z).2 t _ (ho _) (hi t)
        ⟨y, hyz.1, (show y ∈ V t 1 from ht').1⟩)
      simp only [P, dite_eq_left hn, heq]
      exact fun h' ↦ h'.1
    rcases aux a ha with h'|h'
    · exact ⟨i a, .inr (.inl rfl), h'⟩
    exact ⟨i b, .inr (.inr (.inl rfl)), (aux b hb').resolve_right (hsep' z h')⟩
  exact ⟨s, hf, fun y hy ↦ hb y ⟨hy, fun ⟨p, hp⟩ ↦ ht ⟨p, mem_iUnion₂.mpr ⟨y, hy, hp⟩⟩⟩⟩

end TopologyByExample.MonotoneCover

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PiMonotoneBounds
section _Consolidated_010

/-!
# Finite bounds on iterated inverse stars

At each depth choose neighborhoods with inverse stars covered by finitely
many neighborhoods at the previous depth. Crossing then gives bounds on
each rank cut locally, using two levels per iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [LinearOrder ι]

private theorem local_bound (r : X → ι) (W : X → ℕ → Set X)
    (hd : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (hf : ∀ n x, ∃ s : Set X, s.Finite ∧ ∀ y, x ∈ W y (n + 1) → ∃ z ∈ s, y ∈ W z n)
    (j : ℕ) (x : X) : ∃ i, ∀ y ∈ W x (2 * j), ∀ a ∈ D r W j y, a ≤ i := by
  induction j generalizing x with
  | zero =>
    refine ⟨r x, fun y hy a ha ↦ ?_⟩
    rw [D_zero, mem_Iic] at ha
    exact ha.trans (hr x y hy)
  | succ j ih =>
    choose b hb using ih
    obtain ⟨s, hs, hsub⟩ := hf (2 * j) x
    have : Nonempty ι := ⟨r x⟩
    obtain ⟨i, hi⟩ := ((hs.insert x).image b).bddAbove
    rw [Nat.mul_succ]
    refine ⟨i, fun y hy a ha ↦ ?_⟩
    obtain ⟨z, hz, ha'⟩ := D_succ_iff.mp ha (2 * j+2)
    rcases cross y x z (2 * j + 1) (2 * j + 1) hy hz with h|h
    · obtain ⟨t, ht, hzt⟩ := hsub z h
      exact (hb t z hzt a ha').trans (hi (mem_image_of_mem _ (.inr ht)))
    exact (hb x z (hd x (Nat.le_succ _) h) a ha').trans
      (hi (mem_image_of_mem _ (.inl rfl)))

variable [TopologicalSpace X] [MonotonicallyNormalSpace X] [DieudonneCompleteSpace X]

/-- A well-ordered open cover admits shrinking neighborhoods with bounded
iterated inverse star ranks. -/
theorem bounds [WellFoundedLT ι] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ (W : X → ℕ → Set X) (r : X → ι), (∀ x, Antitone (W x)) ∧
      (∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n) ∧
      (∀ x y, y ∈ W x 0 → r y ≤ r x) ∧
      (∀ x n, IsOpen (W x n) ∧ x ∈ W x n) ∧ (∀ x, x ∈ U (r x)) ∧
      ∀ j x, BddAbove (D r W j x) := by
  classical
  let A (x : X) := {i | x ∈ U i}
  let r (x : X) := wellFounded_lt.min (A x) (hc x)
  have hxr (x : X) : x ∈ U (r x) := wellFounded_lt.min_mem (A x) (hc x)
  obtain ⟨m, hm, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let N := {V : X → Set X // ∀ x, IsOpen (V x) ∧ x ∈ V x}
  have step (V : N) : ∃ B : N, (∀ y, B.val y ⊆ m y (V.val y) ∩ V.val y) ∧
      ∀ x, ∃ s : Set X, s.Finite ∧ ∀ y, x ∈ B.val y → ∃ z ∈ s, y ∈ V.val z := by
    obtain ⟨T, ht, hft⟩ := finiteStars V.val (fun y ↦ (V.property y).1)
      (fun y ↦ ⟨y, (V.property y).2⟩)
    have hm' (y) := hm y _ (V.property y).1 (V.property y).2
    refine ⟨⟨fun y ↦ (m y (V.val y) ∩ V.val y) ∩ T y,
      fun y ↦ ⟨((hm' y).1.inter (V.property y).1).inter (ht y).1,
        ⟨(hm' y).2, (V.property y).2⟩, (ht y).2⟩⟩, fun _ ↦ inter_subset_left, ?_⟩
    intro x
    obtain ⟨s, hs, h⟩ := hft x
    exact ⟨s, hs, fun y hy ↦ h y hy.2⟩
  choose next hn hf using step
  let V : ℕ → N := Nat.rec ⟨fun x ↦ U (r x), fun x ↦ ⟨ho _, hxr x⟩⟩ fun _ v ↦ next v
  let W (x : X) (n : ℕ) := (V n).val x
  have hw (x : X) (n : ℕ) : IsOpen (W x n) ∧ x ∈ W x n := (V n).property x
  have hd (x : X) : Antitone (W x) :=
    antitone_nat_of_succ_le fun n ↦ (hn (V n) x).trans inter_subset_right
  have hm' (x y z : X) (n k : ℕ) (hy : x ∈ W y (n + 1)) (hz : x ∈ W z (k+1)) :
      y ∈ W z k ∨ z ∈ W y n :=
    cross y _ (hw y n).1 (hw y n).2 z _ (hw z k).1 (hw z k).2
      ⟨x, (hn (V n) y hy).1, (hn (V k) z hz).1⟩
  have hr (x y : X) (h : y ∈ W x 0) : r y ≤ r x :=
    le_of_not_gt (wellFounded_lt.not_lt_min (A y) (show r x ∈ A y from h))
  refine ⟨W, r, hd, hm', hr, hw, hxr, fun j x ↦ ?_⟩
  obtain ⟨i, hi⟩ := local_bound r W hd hm' hr (fun n ↦ hf (V n)) j x
  exact ⟨i, fun _ ha ↦ hi x (hw x _).2 _ ha⟩

end TopologyByExample.MonotoneCover

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.PiMonotoneComplete
section _Consolidated_011

/-!
# Paracompactness of Dieudonné complete monotonically normal spaces

Group the points by the largest rank in their first inverse star cut, or
when that cut has no largest rank, by the union of all iterated cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [MonotonicallyNormalSpace X]

private theorem layers {K : Type} [Countable K] [Nonempty K]
    (U : ι → Set X) (P : K → ι → X → Prop) (hc : ∀ x, ∃ k i, P k i x)
    (hp : ∀ k i x, P k i x → ∃ O, IsOpen O ∧ x ∈ O ∧ O ⊆ U i ∧
      ∀ y ∈ O, ∀ j, P k j y → j = i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ x, ∃ i, x ∈ W i) ∧
      LocallyFinite W ∧ ∀ i, W i ⊆ U i := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat K
  obtain ⟨m, hm, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  choose O ho hx hs hj using hp
  let V (n : ℕ) (i : ι) := ⋃ (x : X) (h : P (e n) i x),
    m x (O (e n) i x h) ∩ O (e n) i x h
  refine refine_disjoint V (fun n i ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun h ↦
    (hm _ _ (ho _ _ _ h) (hx _ _ _ h)).1.inter (ho _ _ _ h)) ?_ ?_
    (fun n i ↦ iUnion_subset fun x ↦ iUnion_subset fun h ↦ inter_subset_right.trans (hs _ _ _ h))
  · intro x
    obtain ⟨k, i, hi⟩ := hc x
    obtain ⟨n, rfl⟩ := he k
    exact ⟨n, i, mem_iUnion₂.mpr ⟨x, hi, (hm _ _ (ho _ _ _ hi) (hx _ _ _ hi)).2, hx _ _ _ hi⟩⟩
  intro n i j hij
  apply disjoint_left.mpr
  intro z hi hj'
  obtain ⟨x, h, hzx, _⟩ := mem_iUnion₂.mp hi
  obtain ⟨y, g, hzy, _⟩ := mem_iUnion₂.mp hj'
  apply hij
  rcases cross _ _ (ho _ _ _ h) (hx _ _ _ h) _ _ (ho _ _ _ g) (hx _ _ _ g)
      ⟨z, hzx, hzy⟩ with hxy | hyx
  · exact hj _ _ _ g x hxy i h
  exact (hj _ _ _ h y hyx j g).symm

variable [LinearOrder ι]

private theorem assemble (U : ι → Set X) (hu : Monotone U) (ho : ∀ i, IsOpen (U i))
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (hw : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hr : ∀ x, x ∈ U (r x))
    (hb : ∀ j x, BddAbove (D r W j x))
    (stable : ∀ x, ∃ n : ℕ, ∀ y, x ∈ W y (n + 2) → r y ∈ D r W 1 x)
    (inc : ∀ x y, x ∈ W y 2 → D r W 1 x ⊆ D r W 1 y)
    (eq : ∀ x y, x ∈ W y 2 → r y ∈ D r W 1 x →
      (∀ i ∈ D r W 1 x, ∃ j ∈ D r W 1 x, i < j) →
      (⋃ j, D r W j x) = ⋃ j, D r W j y) :
    ∃ T : ι → Set X, (∀ i, IsOpen (T i)) ∧ (∀ x, ∃ i, x ∈ T i) ∧
      LocallyFinite T ∧ ∀ i, T i ⊆ U i := by
  classical
  let L (x : X) := ⋃ j, D r W j x
  let B (x : X) := D r W 1 x
  let A (x : X) (n : ℕ) := ∀ y, x ∈ W y (n + 2) → r y ∈ B x
  have pick (s : range L) : ∃ b : ℕ → ι, ∀ i ∈ s.val, ∃ j, i ≤ b j := by
    rcases s with ⟨_, x, rfl⟩
    choose b h using fun j ↦ hb j x
    exact ⟨b, fun i hi ↦ (mem_iUnion.mp hi).imp fun j hj ↦ h j hj⟩
  choose b h using pick
  let l (x : X) : range L := ⟨L x, mem_range_self x⟩
  let P : ℕ ⊕ (ℕ × ℕ) → ι → X → Prop
    | .inl n, i, x => A x n ∧ IsGreatest (B x) i
    | .inr (n, j), i, x => A x n ∧ (∀ a ∈ B x, ∃ c ∈ B x, a < c) ∧
      r x ≤ i ∧ i = b (l x) j
  apply layers U P
  · intro x
    obtain ⟨n, hn⟩ := stable x
    by_cases he : ∃ i, IsGreatest (B x) i
    · obtain ⟨i, hi⟩ := he
      exact ⟨.inl n, i, hn, hi⟩
    obtain ⟨j, hj⟩ := h (l x) (r x) (mem_iUnion.mpr ⟨0, by rw [D_zero]; exact le_rfl⟩)
    refine ⟨.inr (n, j), _, hn, fun a ha' ↦ ?_, hj, rfl⟩
    by_contra! hle
    exact he ⟨a, ha', fun _ hc ↦ hle _ hc⟩
  rintro (n | ⟨n, k⟩) i x hx
  · obtain ⟨hn, hi⟩ := (show A x n ∧ IsGreatest (B x) i from hx)
    obtain ⟨z, hz, hiz⟩ := D_succ_iff.mp hi.1 (n + 2)
    rw [D_zero, mem_Iic] at hiz
    have hxi := hu (hi.2 (hn x (hw x _).2)) (hr x)
    refine ⟨W x 2 ∩ W z (n + 2) ∩ U i, ((hw x _).1.inter (hw z _).1).inter (ho _),
      ⟨⟨(hw x _).2, hz⟩, hxi⟩, inter_subset_right, ?_⟩
    rintro y ⟨⟨hy, hyz⟩, _⟩ j hyj
    obtain ⟨hm, hj⟩ := (show A y n ∧ IsGreatest (B y) j from hyj)
    exact le_antisymm (hi.2 (inc y x hy hj.1)) (hiz.trans (hj.2 (hm z hyz)))
  obtain ⟨_, _, hri, hbi⟩ := (show A x n ∧ _ ∧ _ ∧ _ from hx)
  refine ⟨W x (n + 2) ∩ U i, (hw x _).1.inter (ho _), ⟨(hw x _).2, hu hri (hr x)⟩,
    inter_subset_right, ?_⟩
  rintro y ⟨hy, _⟩ j hyj
  obtain ⟨hn, hl, _, hbj⟩ := (show A y n ∧ _ ∧ _ ∧ _ from hyj)
  have he : l y = l x := Subtype.ext (eq y x (ha x (by omega : 2 ≤ n + 2) hy) (hn x hy) hl)
  exact hbj.trans ((congrArg (fun s ↦ b s k) he).trans hbi.symm)

/-- Bounded iterated cuts suffice to refine an increasing cover locally finitely. -/
theorem refine_cuts [WellFoundedLT ι] (U : ι → Set X) (hu : Monotone U) (ho : ∀ i, IsOpen (U i))
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (hw : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hm : ∀ x, x ∈ U (r x))
    (hb : ∀ j x, BddAbove (D r W j x)) :
    ∃ T : ι → Set X, (∀ i, IsOpen (T i)) ∧ (∀ x, ∃ i, x ∈ T i) ∧
      LocallyFinite T ∧ ∀ i, T i ⊆ U i := by
  have he (x : X) (n : ℕ) := (hw x n).2
  have hle (x y : X) := hr y x
  refine assemble U hu ho W r ha hw hm hb (fun x ↦ ?_) (fun x y h ↦
    D_subset he hle cross 1 (ha y (by decide : 1 ≤ 2) h))
    (fun _ _ h hy hl ↦ interleave he hle cross ha h hy hl)
  obtain ⟨n, hn⟩ := D_stable ha r 0 x
  exact ⟨n, fun y hy ↦ hn (n + 2) (by omega) y hy (by rw [D_zero]; exact le_rfl)⟩

/-- A Dieudonné complete monotonically normal space is paracompact. -/
theorem paracompact [DieudonneCompleteSpace X] : ParacompactSpace X := by
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  apply paracompact_of_increasing
  intro I _ _ U hu ho hc
  obtain ⟨W, r, ha, cross, hr, hw, hm, hb⟩ := bounds U ho hc
  exact refine_cuts U hu ho W r ha cross hr hw hm hb

end TopologyByExample.MonotoneCover

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PiNagami
section _Consolidated_012

/-!
# The Michael–Nagami theorem

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.Nagami

variable {X : Type*} [TopologicalSpace X]

private theorem partial_cover [CollectionwiseNormalSpace X] (V : Set (Set X))
    (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ)
    (hf : ∀ x, {v : V | x ∈ (v : Set X)}.Finite) (n : ℕ) :
    ∃ W : Set (Set X), (∀ w ∈ W, IsOpen w) ∧ LocallyFinite (fun w : W ↦ (w : Set X)) ∧
      (∀ w ∈ W, ∃ v ∈ V, w ⊆ v) ∧
      ∀ x, {v : V | x ∈ (v : Set X)}.ncard ≤ n → x ∈ ⋃₀ W := by
  classical
  let M (x : X) := {v : V | x ∈ (v : Set X)}
  have hm (x : X) : (M x).Nonempty := by
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x)
    exact ⟨⟨v, hv⟩, hx⟩
  induction n with
  | zero =>
    exact ⟨∅, by simp, locallyFinite_of_finite _, by simp,
      fun x h ↦ ((ncard_pos (hf x)).mpr (hm x) |>.not_ge h).elim⟩
  | succ n ih =>
    obtain ⟨W, hw, hl, hr, hwc⟩ := ih
    let I := {s : Set V // s.Finite ∧ s.ncard = n + 1}
    let F (s : I) := {x | x ∉ ⋃₀ W ∧ M x ⊆ s.val}
    have key (x : X) (hx : x ∉ ⋃₀ W) (s : I) (h : M x ⊆ s.val) : M x = s.val :=
      eq_of_subset_of_ncard_le h (s.property.2.le.trans
        (Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ hx (hwc x h)))) s.property.1
    have hclosed (s : I) : IsClosed (F s) := by
      have he : F s = (⋃₀ W)ᶜ ∩ ⋂ v ∈ s.valᶜ, (v : Set X)ᶜ := by
        ext x
        simp only [F, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_iInter]
        exact and_congr_right fun _ ↦ ⟨fun h v hv hvx ↦ hv (h hvx),
          fun h v hv ↦ of_not_not fun hn ↦ h v hn hv⟩
      rw [he]
      exact (isOpen_sUnion hw).isClosed_compl.inter
        (isClosed_biInter fun v _ ↦ (ho _ v.property).isClosed_compl)
    have hd : IsDiscreteFamily F := by
      intro x
      by_cases hx : x ∈ ⋃₀ W
      · exact ⟨_, isOpen_sUnion hw, hx, fun _ _ ⟨_, hy, hf'⟩ _ ↦ (hf'.1 hy).elim⟩
      refine ⟨⋂ v ∈ M x, (v : Set X), (hf x).isOpen_biInter (fun v _ ↦ ho _ v.property),
        mem_iInter₂.mpr fun _ h ↦ h, ?_⟩
      have aux (s : I) (h : ((⋂ v ∈ M x, (v : Set X)) ∩ F s).Nonempty) : M x = s.val := by
        obtain ⟨y, hy, hys⟩ := h
        exact key x hx s fun v hv ↦ hys.2 (mem_iInter₂.mp hy v hv)
      exact fun a b ha hb ↦ Subtype.ext ((aux a ha).symm.trans (aux b hb))
    have hn (s : I) : s.val.Nonempty :=
      (ncard_pos s.property.1).mp (s.property.2.symm ▸ Nat.succ_pos n)
    choose a ha using hn
    obtain ⟨G, hg, hgv, hfg, hlf⟩ := SatD.exists_locallyFinite_expansion
      (fun s ↦ (a s : Set X)) F (fun s ↦ ho _ (a s).property) hclosed
      (fun s x h ↦ show a s ∈ M x from (key x h.1 s h.2).symm ▸ ha s) hd
    let D := Sum.elim (fun w : W ↦ (w : Set X)) G
    refine ⟨range D, forall_mem_range.mpr (Sum.forall.mpr ⟨fun w ↦ hw _ w.property, hg⟩),
      (hl.sumElim hlf).on_range, forall_mem_range.mpr (Sum.forall.mpr
        ⟨fun w ↦ hr _ w.property, fun i ↦ ⟨_, (a i).property, hgv i⟩⟩), ?_⟩
    intro x h
    by_cases hx : x ∈ ⋃₀ W
    · obtain ⟨w, hw', hxw⟩ := mem_sUnion.mp hx
      exact mem_sUnion.mpr ⟨_, mem_range_self (Sum.inl (⟨w, hw'⟩ : W)), hxw⟩
    let s : I := ⟨M x, hf x, le_antisymm h (Nat.succ_le_of_lt
      (lt_of_not_ge fun h' ↦ hx (hwc x h')))⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self (Sum.inr s), hfg s ⟨hx, subset_rfl⟩⟩

/-- The Michael–Nagami paracompactness criterion. -/
theorem paracompact [MetacompactSpace X] [CollectionwiseNormalSpace X] [RegularSpace X] :
    ParacompactSpace X := by
  refine paracompactSpace_of_sigma_locallyFinite fun U ho hc ↦ ?_
  obtain ⟨V, hv, he, hf, hr⟩ := MetacompactSpace.pointFinite_refinement U ho hc
  choose W hw hl hwr hwc using partial_cover V hv he hf
  refine ⟨W, hw, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, hwc _ x le_rfl⟩, hl, ?_⟩
  intro n w h
  obtain ⟨v, hv', hwv⟩ := hwr n w h
  obtain ⟨u, hu, hvu⟩ := hr v hv'
  exact ⟨u, hu, hwv.trans hvu⟩

end TopologyByExample.Nagami

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PiNetworkMetric
section _Consolidated_013

/-!
# Pseudometrization by a σ-locally finite k-network

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.NetworkMetric

variable {X : Type*} [TopologicalSpace X]

private def hits (A : Set (Set X)) (S : Set X) := {a ∈ A | (a ∩ S).Nonempty}

private def levels (B : ℕ → Set (Set X)) (n : ℕ) :=
  ⋃ i ≤ n, closure '' B i

private theorem local_hits {B : ℕ → Set (Set X)}
    (hf : ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X))) (n : ℕ) (x : X) :
    ∃ S ∈ 𝓝 x, (hits (levels B n) S).Finite := by
  choose U hu hfu using fun i ↦ (hf i).closure x
  refine ⟨⋂ i ∈ Iic n, U i, (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hu i, ?_⟩
  refine ((finite_Iic n).biUnion fun i _ ↦
    (hfu i).image (fun b : B i ↦ closure (b : Set X))).subset ?_
  rintro a ⟨ha, y, hy, hys⟩
  obtain ⟨i, hi, b, hb, rfl⟩ := mem_iUnion₂.mp ha
  exact mem_iUnion₂.mpr ⟨i, hi, ⟨b, hb⟩, ⟨y, hy, mem_iInter₂.mp hys i hi⟩, rfl⟩

private theorem near [RegularSpace X] [FirstCountableTopology X]
    {B : ℕ → Set (Set X)} (h : IsKNetwork (⋃ n, B n)) (x : X) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ n, ⋃₀ {a ∈ levels B n | x ∈ a ∧ a ⊆ U} ∈ 𝓝 x := by
  obtain ⟨K, hk, hc, hku⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨V, hv⟩ := (𝓝 x).exists_antitone_basis
  by_contra! hn
  have pick (n : ℕ) : ∃ y ∈ V n ∩ interior K,
      y ∉ ⋃₀ {a ∈ levels B n | x ∈ a ∧ a ⊆ U} := by
    by_contra! he
    exact hn n (mem_of_superset (inter_mem (hv.mem n) (interior_mem_nhds.mpr hk))
      (fun y hy ↦ he y hy))
  choose y hy he using pick
  have ht := hv.tendsto (φ := y) fun n ↦ (hy n).1
  obtain ⟨F, hb, hf, hcov, hsub⟩ := h _ ht.isCompact_insert_range _ isOpen_interior
    (insert_subset (mem_interior_iff_mem_nhds.mpr hk) (range_subset_iff.mpr fun n ↦ (hy n).2))
  have avoid : ∀ᶠ n in atTop, ∀ a ∈ F, y n ∉ a := by
    refine (eventually_all_finite hf).mpr fun a ha ↦ ?_
    by_cases hx : x ∈ closure a
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hb ha)
      filter_upwards [eventually_ge_atTop i] with n hn' hyn
      exact he n (mem_sUnion.mpr ⟨closure a,
        ⟨mem_iUnion₂.mpr ⟨i, hn', a, hi, rfl⟩, hx,
          (closure_minimal ((subset_sUnion_of_mem ha).trans
            (hsub.trans interior_subset)) hc).trans hku⟩, subset_closure hyn⟩)
    · filter_upwards [ht.eventually (isClosed_closure.isOpen_compl.eventually_mem hx)]
        with n hn' hyn
      exact hn' (subset_closure hyn)
  obtain ⟨n, hn'⟩ := avoid.exists
  obtain ⟨a, ha, hya⟩ := mem_sUnion.mp (hcov (Or.inr (mem_range_self n)))
  exact hn' a ha hya

private def patch (A D F : Set (Set X)) :=
  interior (⋃₀ F) ∩ interior (⋃₀ {d ∈ D | (hits A d).Finite ∧ F ⊆ hits A d})

private theorem patches {A D : Set (Set X)} (hd : ∀ x : X, ∃ S ∈ 𝓝 x, (hits D S).Finite) :
    LocallyFinite (patch A D) := by
  intro x
  obtain ⟨S, hs, hf⟩ := hd x
  have hfin : {d ∈ hits D S | (hits A d).Finite}.Finite := hf.subset fun _ h ↦ h.1
  refine ⟨S, hs, (hfin.biUnion fun d h ↦ h.2.powerset).subset ?_⟩
  rintro F ⟨y, ⟨_, hy⟩, hys⟩
  obtain ⟨d, ⟨hD, hdf, hdF⟩, hyd⟩ := mem_sUnion.mp (interior_subset hy)
  exact mem_iUnion₂.mpr ⟨d, ⟨⟨hD, y, hyd, hys⟩, hdf⟩, hdF⟩

/-- First countability upgrades a σ-locally finite k-network in a regular space to a base. -/
theorem pseudo [RegularSpace X] [FirstCountableTopology X] [SigmaLocallyFiniteKNetwork X] :
    PseudoMetrizableSpace X := by
  obtain ⟨B, h, hf⟩ := SigmaLocallyFiniteKNetwork.out (X := X)
  let W (p : ℕ) := patch (levels B p.unpair.1) (levels B p.unpair.2)
  suffices SigmaLocallyFiniteBase X from pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
  refine ⟨⟨fun p ↦ range (W p), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    fun p ↦ (patches (A := levels B p.unpair.1) (local_hits hf p.unpair.2)).on_range⟩⟩
  · intro u hu
    obtain ⟨p, F, rfl⟩ := mem_iUnion.mp hu
    exact isOpen_interior.inter isOpen_interior
  · intro x U hx hu
    obtain ⟨n, hn⟩ := near h x (hu.mem_nhds hx)
    let F := {a ∈ levels B n | x ∈ a ∧ a ⊆ U}
    obtain ⟨S, hs, hsf⟩ := local_hits hf n x
    obtain ⟨m, hm⟩ := near h x hs
    refine ⟨patch (levels B n) (levels B m) F,
      mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩, ⟨mem_interior_iff_mem_nhds.mpr hn,
        mem_interior_iff_mem_nhds.mpr (mem_of_superset hm (sUnion_mono ?_))⟩,
      inter_subset_left.trans (interior_subset.trans (sUnion_subset fun a ha ↦ ha.2.2))⟩
    · simp only [W, Nat.unpair_pair]
      exact mem_range_self F
    · rintro d ⟨hd, hxd, hds⟩
      exact ⟨hd, hsf.subset (fun a ha ↦ ⟨ha.1, ha.2.mono (inter_subset_inter_right _ hds)⟩),
        fun a ha ↦ ⟨ha.1, x, ha.2.1, hxd⟩⟩

end TopologyByExample.NetworkMetric

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.PiOmega
section _Consolidated_014

/-!
# Strategies for finite targets from strategies for points

A state can request countably many continuations. A play explores them all by pairing
each turn with the index of a requested continuation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

noncomputable section

open Set

namespace TopologyByExample.CoverGames

universe u

variable {X : Type u} [TopologicalSpace X] {r : Size}

private abbrev Move (k : Kind) (X : Type u) [TopologicalSpace X] :=
  {U : Set (Set X) // Legal k U}

private structure Plan (k : Kind) (r : Size) (X : Type u) [TopologicalSpace X] where
  State : Type u
  start : State
  pick : State → Move k X → Set (Set X)
  next : State → Move k X → ℕ → State
  valid : ∀ s U, pick s U ⊆ U.val ∧ r.allows (pick s U)

private def Plan.ensures {k : Kind} (P : Plan k r X) (goal : Set (Set X) → Prop) :=
  ∀ (B : Set P.State) (A : Set (Set X)), P.start ∈ B →
    (∀ s ∈ B, ∃ U, P.pick s U ⊆ A ∧ ∀ i, P.next s U i ∈ B) → goal A

private theorem pointPlan (h : Wins .point r .history X) :
    ∃ P : Plan .point r X, P.ensures (Covers .point) := by
  classical
  obtain ⟨F, he, hw⟩ := h.out
  let D : Move .point X := ⟨{univ}, singleton_nonempty _, by simp, by simp,
    fun s _ ↦ ⟨univ, rfl, subset_univ s⟩⟩
  let S := ℕ × (ℕ → Move .point X)
  let step (s : S) (U : Move .point X) := Function.update s.2 s.1 U
  let P : Plan .point r X := {
    State := S
    start := (0, fun _ ↦ D)
    pick := fun s U ↦ F (fun i ↦ (step s U i).val) s.1
    next := fun s U _ ↦ (s.1 + 1, step s U)
    valid := by
      intro s U
      simpa only [step, Function.update_self] using
        (hw (fun i ↦ (step s U i).val) (fun i ↦ (step s U i).property)).1 s.1 }
  refine ⟨P, ?_⟩
  intro B A hb ht
  have : Nonempty (Move .point X) := ⟨D⟩
  choose! g hg hnext using ht
  let s : ℕ → S := Nat.rec P.start fun _ t ↦ P.next t (g t) 0
  have hs (n : ℕ) : (s n).1 = n ∧ s n ∈ B := by
    induction n with
    | zero => exact ⟨rfl, hb⟩
    | succ n ih => exact ⟨congrArg Nat.succ ih.1, hnext _ ih.2 0⟩
  have hprev (n i : ℕ) (hi : i ≤ n) : step (s n) (g (s n)) i = g (s i) := by
    induction n with
    | zero => simp [step, (hs 0).1, Nat.eq_zero_of_le_zero hi]
    | succ n ih =>
      by_cases e : i = n + 1
      · simp [step, (hs _).1, e]
      unfold step
      rw [(hs (n+1)).1, Function.update_of_ne e]
      exact ih (by omega)
  intro t ht'
  obtain ⟨u, hu, hu'⟩ := (hw (fun i ↦ (g (s i)).val) (fun i ↦ (g (s i)).property)).2 t ht'
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  refine ⟨u, hg _ (hs n).2 ?_, hu'⟩
  change u ∈ F (fun i ↦ (step (s n) (g (s n)) i).val) (s n).1
  rw [(hs n).1, he _ (fun i ↦ (g (s i)).val) _ (fun i hi ↦ congrArg Subtype.val (hprev n i hi))]
  exact hn

private def lists (n : ℕ) (A : Set (Set X)) :=
  ∀ l : List X, l.length = n → ∃ u ∈ A, ∀ x ∈ l, x ∈ u

private theorem allowed_finite {α : Type*} {s : Set α} (h : r.allows s) : s.Finite := by
  cases r with
  | one => obtain ⟨x, rfl⟩ := h; exact finite_singleton _
  | fin => exact h

private theorem allowed_union {α β : Type*} {s : Set α} {f : α → Set β} (h : r.allows s)
    (hf : ∀ i, r.allows (f i)) : r.allows (⋃ i ∈ s, f i) := by
  cases r with
  | one =>
    obtain ⟨x, rfl⟩ := h
    simpa only [biUnion_singleton] using hf x
  | fin => exact (allowed_finite h).biUnion fun i _ ↦ allowed_finite (hf i)

private def atPoint (U : Move .omega X) (x : X) : Move .omega X := by
  have hc : Covers .omega {u ∈ U.val | x ∈ u} := by
    intro t ht
    obtain ⟨u, hu, he⟩ := U.property.2.2.2 (insert x t) ((show t.Finite from ht).insert x)
    exact ⟨u, ⟨hu, he (mem_insert _ _)⟩, (subset_insert _ _).trans he⟩
  refine ⟨{u ∈ U.val | x ∈ u}, ?_, fun _ h ↦ U.property.2.1 _ h.1,
    fun h e ↦ U.property.2.2.1 h e.1, hc⟩
  obtain ⟨u, hu, -⟩ := hc ∅ finite_empty
  exact ⟨u, hu⟩

private theorem liftPlan [Nonempty X] (Q : Plan .point r X) (hq : Q.ensures (Covers .point))
    {n : ℕ} (P : Plan .omega r X) (hp : P.ensures (lists n)) :
    ∃ R : Plan .omega r X, R.ensures (lists (n+1)) := by
  classical
  let S := P.State × Q.State
  let A (s : S) (U : Move .omega X) (x : X) := P.pick s.1 (atPoint U x)
  let J (s : S) (U : Move .omega X) (x : X) := ⋂ u ∈ A s U x, u
  let M (s : S) (U : Move .omega X) : Move .point X := by
    refine ⟨range (J s U), range_nonempty _, ?_, by simp, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact (allowed_finite (P.valid s.1 (atPoint U x)).2).isOpen_biInter
        fun u hu ↦ U.property.2.1 _ ((P.valid _ (atPoint U x)).1 hu).1
    · rintro _ ⟨x, rfl⟩
      exact ⟨_, mem_range_self x, singleton_subset_iff.mpr
        (mem_iInter₂.mpr fun u hu ↦ ((P.valid _ (atPoint U x)).1 hu).2)⟩
  let D (s : S) U := Q.pick s.2 (M s U)
  choose! f hf using fun (s : S) U j (hj : j ∈ D s U) ↦
    show ∃ x, J s U x = j from (Q.valid _ (M s U)).1 hj
  choose e he using fun (s : S) U ↦ countable_iff_exists_subset_range.mp
    (show (D s U).Countable from (allowed_finite (Q.valid _ (M s U)).2).countable)
  let R : Plan .omega r X := {
    State := S
    start := (P.start, Q.start)
    pick := fun s U ↦ ⋃ j ∈ D s U, A s U (f s U j)
    next := fun s U i ↦ if i.unpair.1 = 0 then (s.1, Q.next s.2 (M s U) i.unpair.2)
      else (P.next s.1 (atPoint U (f s U (e s U (i.unpair.1 - 1)))) i.unpair.2, Q.start)
    valid := fun s U ↦ ⟨iUnion₂_subset fun j _ u hu ↦
      ((P.valid _ (atPoint U (f s U j))).1 hu).1,
      allowed_union (Q.valid _ (M s U)).2 fun j ↦ (P.valid _ (atPoint U (f s U j))).2⟩ }
  refine ⟨R, ?_⟩
  intro B V hb ht l hl
  cases l with
  | nil => simp at hl
  | cons x l =>
    let C := {p | (p, Q.start) ∈ B}
    let W := {u ∈ V | x ∈ u}
    have hstep (p : P.State) (h : p ∈ C) :
        ∃ U, P.pick p U ⊆ W ∧ ∀ i, P.next p U i ∈ C := by
      let E := {j : Set X | ∃ (q : Q.State) (U : Move .omega X), j ∈ D (p,q) U ∧
        R.pick (p,q) U ⊆ V ∧ ∀ i, R.next (p,q) U i ∈ B}
      have hE : Covers .point E := by
        refine hq {q | (p, q) ∈ B} E h ?_
        intro q hq'
        obtain ⟨U, hu, hn⟩ := ht (p,q) hq'
        refine ⟨M (p,q) U, fun j hj ↦ ⟨q, U, hj, hu, hn⟩, fun i ↦ ?_⟩
        simpa [R] using hn (Nat.pair 0 i)
      obtain ⟨j, ⟨q, U, hj, hu, hn⟩, hx⟩ := hE {x} ⟨x, rfl⟩
      refine ⟨atPoint U (f (p,q) U j), fun u hmem ↦
        ⟨hu (mem_iUnion₂.mpr ⟨j, hj, hmem⟩), ?_⟩, ?_⟩
      · have hm : x ∈ J (p,q) U (f (p,q) U j) := (hf _ _ _ hj).symm ▸ hx rfl
        exact mem_iInter₂.mp hm u hmem
      · obtain ⟨a, ha⟩ := he _ _ hj
        intro i
        simpa [C, R, ha] using hn (Nat.pair (a+1) i)
    obtain ⟨u, hu, hu'⟩ := hp C W hb hstep l (by simpa using hl)
    exact ⟨u, hu.1, by simpa [hu.2] using hu'⟩

private theorem allPlans [Nonempty X] (h : Wins .point r .history X) (n : ℕ) :
    ∃ P : Plan .omega r X, P.ensures (lists n) := by
  obtain ⟨Q, hq⟩ := pointPlan h
  induction n with
  | zero =>
    let a (U : Move .omega X) := U.property.1.choose
    let P : Plan .omega r X := {
      State := X
      start := Classical.arbitrary X
      pick := fun _ U ↦ {a U}
      next := fun x _ _ ↦ x
      valid := by
        intro _ U
        refine ⟨singleton_subset_iff.mpr U.property.1.choose_spec, ?_⟩
        cases r with
        | fin => exact finite_singleton _
        | one => exact ⟨_, rfl⟩ }
    refine ⟨P, ?_⟩
    intro B A hb ht l hl
    obtain ⟨U, hu, -⟩ := ht _ hb
    exact ⟨a U, hu rfl, by simp [List.length_eq_zero_iff.mp hl]⟩
  | succ n ih =>
    obtain ⟨P, hp⟩ := ih
    exact liftPlan Q hq P hp

private def visit (P : Plan .omega r X) (U : ℕ → Move .omega X) : ℕ → P.State
  | 0 => P.start
  | n + 1 => P.next (visit P U n.unpair.1) (U n.unpair.1) n.unpair.2
termination_by n => n
decreasing_by exact Nat.lt_succ_of_le (Nat.unpair_left_le _)

private theorem visit_eq (P : Plan .omega r X) (U V : ℕ → Move .omega X) (n : ℕ)
    (h : ∀ i, i < n → U i = V i) : visit P U n = visit P V n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero => simp [visit]
    | succ n =>
      have ht := Nat.lt_succ_of_le (Nat.unpair_left_le n)
      rw [visit, visit, ih _ ht (fun i hi ↦ h i (hi.trans ht)), h _ ht]

private theorem omega_strategy (h : Wins .point r .history X) :
    Wins .omega r .history X := by
  classical
  by_cases hd : Nonempty (Move .omega X)
  · obtain ⟨D⟩ := hd
    have : Nonempty X := by
      by_contra! he
      obtain ⟨u, hu⟩ := D.property.1
      exact D.property.2.2.1 (by simp) (Subsingleton.elim u univ ▸ hu)
    choose P hp using allPlans h
    let legal (U : Set (Set X)) : Move .omega X := if hu : Legal .omega U then ⟨U, hu⟩ else D
    let play (U : ℕ → Set (Set X)) (n i : ℕ) := legal (U (Nat.pair n i))
    let F (U : ℕ → Set (Set X)) (n i : ℕ) :=
      (P n).pick (visit (P n) (play U n) i) (play U n i)
    refine ⟨fun U t ↦ F U t.unpair.1 t.unpair.2, ?_, ?_⟩
    · intro U V t he
      have hplay (j : ℕ) (hj : j ≤ t.unpair.2) :
          play U t.unpair.1 j = play V t.unpair.1 j := by
        apply congrArg legal
        apply he
        change Nat.pair t.unpair.1 j ≤ t
        conv_rhs => rw [← Nat.pair_unpair t]
        exact (show StrictMono (Nat.pair t.unpair.1) from fun _ _ ↦
          Nat.pair_lt_pair_right _).monotone hj
      exact congrArg₂ (P t.unpair.1).pick (visit_eq _ _ _ _ fun j hj ↦ hplay j hj.le)
        (hplay _ le_rfl)
    · intro U hu
      refine ⟨?_, ?_⟩
      · intro t
        have hv := (P t.unpair.1).valid (visit (P t.unpair.1) (play U t.unpair.1) t.unpair.2)
          (play U t.unpair.1 t.unpair.2)
        refine ⟨hv.1.trans ?_, hv.2⟩
        simp [play, legal, hu t]
      · intro s hs
        let l := (show s.Finite from hs).toFinset.toList
        let n := l.length
        let B := range (visit (P n) (play U n))
        have hb : (P n).start ∈ B := ⟨0, by rw [visit]⟩
        have hstep : ∀ p ∈ B, ∃ W, (P n).pick p W ⊆ ⋃ i, F U n i ∧
            ∀ j, (P n).next p W j ∈ B := by
          rintro _ ⟨i, rfl⟩
          refine ⟨play U n i, subset_iUnion (F U n) i, fun j ↦ ⟨Nat.pair i j + 1, ?_⟩⟩
          rw [visit, Nat.unpair_pair]
        obtain ⟨u, hu', hsub⟩ := hp n B _ hb hstep l rfl
        obtain ⟨i, hi⟩ := mem_iUnion.mp hu'
        exact ⟨u, mem_iUnion.mpr ⟨Nat.pair n i, by simpa only [Nat.unpair_pair] using hi⟩,
          fun x hx ↦ hsub x (by simpa [l])⟩
  · exact ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦ (hd ⟨U 0, hu 0⟩).elim⟩

public section

/-- A strategic Menger space is ω-Menger. -/
theorem omegaMenger_of_strategic (h : Wins .point .fin .history X) :
    Wins .omega .fin .sequence X := (omega_strategy h).selection

/-- A strategic Rothberger space is ω-Rothberger. -/
theorem omegaRothberger_of_strategic (h : Wins .point .one .history X) :
    Wins .omega .one .sequence X := (omega_strategy h).selection

/-- When compact sets are finite, the finite-target strategy also handles compact targets. -/
theorem strategicK_of_anticompact [AnticompactSpace X] (h : Wins .point .one .history X) :
    Wins .compact .one .history X := by
  obtain ⟨F, he, hw⟩ := (omega_strategy h).out
  refine ⟨F, he, fun U hu ↦ ?_⟩
  have hl (n : ℕ) : Legal .omega (U n) :=
    ⟨(hu n).1, (hu n).2.1, fun _ ↦ (hu n).2.2.1 (by simp), fun s hs ↦
      (hu n).2.2.2 s (show s.Finite from hs).isCompact⟩
  exact ⟨(hw U hl).1, fun s hs ↦ (hw U hl).2 s (AnticompactSpace.finite_of_isCompact s hs)⟩

end

end TopologyByExample.CoverGames

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.PiOrdinalCozero
section _Consolidated_015

/-!
# Cozero complements on ordinal spaces

At a boundary point outside a cozero set the open sets defining the complementary
zero set supply a countable cofinal sequence below the point. This allows induction
on the initial segments to show that the exterior is cozero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.OrdinalTopologySpace

variable {X : Type*} [TopologicalSpace X]

private theorem countable_union {S : Set X} (hs : S.Countable) (f : X → Set X)
    (hf : ∀ x ∈ S, IsCozero (f x)) : IsCozero (⋃ x ∈ S, f x) := by
  rw [← sUnion_image]
  exact isCozero_sUnion (hs.image f) (forall_mem_image.mpr hf)

section
variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]

private theorem initial_clopen (x : X) : IsClopen (Iic x) :=
  ⟨isClosed_Iic, (show IsLowerSet (Iic x) from fun _ _ h h' ↦ h.trans h').isOpen⟩

private theorem exterior_initial {U : Set X} (hu : IsCozero U) (x : X) :
    IsCozero ((closure U)ᶜ ∩ Iic x) := by
  let V := (closure U)ᶜ
  have hv : IsOpen V := isClosed_closure.isOpen_compl
  apply wellFounded_lt.induction x
  intro a ih
  by_cases hl : ∃ y, y < a
  · have step (W : Set X) (ho : IsOpen W) (ha : a ∈ W) (hd : W ⊆ V ∨ Disjoint W V) :
        IsCozero (V ∩ Iic a) := by
      obtain ⟨b, hb, hs⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds ha) hl
      have hc : IsClopen (Ioc b a) := by
        rw [show Ioc b a = (Iic b)ᶜ ∩ Iic a by ext; simp]
        exact (initial_clopen b).compl.inter (initial_clopen a)
      rcases hd with h | h
      · have he : V ∩ Iic a = (V ∩ Iic b) ∪ Ioc b a := by
          have ht := hs.trans h
          ext y
          simp only [mem_inter_iff, mem_union, mem_Iic, mem_Ioc]
          grind
        rw [he]
        exact CozeroMore.union (ih b hb) (clopen_zero hc.compl)
      · have he : V ∩ Iic a = V ∩ Iic b := by
          have hd := disjoint_left.mp (h.mono_left hs)
          ext y
          simp only [mem_inter_iff, mem_Iic]
          grind
        exact he.symm ▸ ih b hb
    by_cases ha : a ∈ V
    · exact step V hv ha (.inl Subset.rfl)
    by_cases hU : a ∈ U
    · exact step U hu.isOpen hU (.inr (disjoint_left.mpr fun _ h hn ↦ hn (subset_closure h)))
    obtain ⟨W, ho, he⟩ := (CozeroMore.gdelta hu).eq_iInter_nat
    have ham : a ∈ ⋂ n, W n := he ▸ hU
    choose b hb hs using fun n ↦ exists_Ioc_subset_of_mem_nhds
      ((ho n).mem_nhds (mem_iInter.mp ham n)) hl
    have hcover : V ∩ Iic a = ⋃ y ∈ range b, V ∩ Iic y := by
      refine Subset.antisymm ?_ (iUnion₂_subset ?_)
      · rintro z ⟨hz, hza⟩
        have hzt : z < a := lt_of_le_of_ne hza fun h ↦ ha (h ▸ hz)
        have hao : IsOpen (Ioc z a) := isOpen_Ioi.inter (initial_clopen a).2
        obtain ⟨w, hw, hwu⟩ := mem_closure_iff.mp (not_not.mp ha) _ hao ⟨hzt, le_rfl⟩
        by_contra hn
        apply (show w ∈ Uᶜ from he.symm ▸ mem_iInter.mpr fun n ↦ hs n
          ⟨lt_trans (lt_of_not_ge fun h ↦ hn (mem_iUnion₂.mpr
            ⟨b n, mem_range_self n, hz, h⟩)) hw.1, hw.2⟩)
        exact hwu
      · rintro _ ⟨n, rfl⟩
        exact inter_subset_inter_right _ (Iic_subset_Iic.mpr (hb n).le)
    change IsCozero (V ∩ Iic a)
    rw [hcover]
    exact countable_union (countable_range b) _ (forall_mem_range.mpr fun n ↦ ih _ (hb n))
  · have hc : IsClopen (V ∩ Iic a) := by
      by_cases ha : a ∈ V
      · have hsub : Iic a ⊆ V := fun y hy ↦
          (le_antisymm hy (le_of_not_gt fun h ↦ hl ⟨y, h⟩)).symm ▸ ha
        rw [inter_eq_self_of_subset_right hsub]
        exact initial_clopen _
      · have he : V ∩ Iic a = ∅ := eq_empty_iff_forall_notMem.mpr fun y hy ↦
          ha ((le_antisymm hy.2 (le_of_not_gt fun h ↦ hl ⟨y, h⟩)) ▸ hy.1)
        rw [he]
        exact isClopen_empty
    exact clopen_zero hc.compl

private theorem exterior {U : Set X} (hu : IsCozero U) : IsCozero (closure U)ᶜ := by
  let V := (closure U)ᶜ
  by_cases hb : ∀ s : Set X, s.Countable → BddAbove s
  · obtain ⟨a, -⟩ := hb ∅ countable_empty
    have : Nonempty X := ⟨a⟩
    let := WellFoundedLT.toOrderBot X
    let := WellFoundedLT.conditionallyCompleteLinearOrderBot X
    by_cases h : BddAbove Uᶜ
    · obtain ⟨b, h⟩ := h
      have hs : V ⊆ Iic b := fun _ hy ↦ h (fun hz ↦ hy (subset_closure hz))
      change IsCozero V
      rw [← inter_eq_self_of_subset_left hs]
      exact exterior_initial hu b
    have hbound : BddAbove U := CozeroMore.bounded hb hu id fun K hk hs ↦
      CozeroMore.disjoint_bounded hb hk hu.isOpen.isClosed_compl
        (disjoint_left.mpr fun _ hx hy ↦ hy (hs hx)) h
    obtain ⟨b, h⟩ := hbound
    have hs : closure U ⊆ Iic b := closure_minimal h isClosed_Iic
    have he : V = (V ∩ Iic b) ∪ (Iic b)ᶜ := by unfold V; grind
    change IsCozero V
    rw [he]
    exact CozeroMore.union (exterior_initial hu b) (clopen_zero (initial_clopen b).compl.compl)
  push Not at hb
  obtain ⟨s, hs, h⟩ := hb
  have he : V = ⋃ y ∈ s, V ∩ Iic y := by
    refine Subset.antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun _ _ ↦ inter_subset_left)
    obtain ⟨y, hy, hxy⟩ := not_bddAbove_iff.mp h x
    exact mem_iUnion₂.mpr ⟨y, hy, hx, hxy.le⟩
  change IsCozero V
  rw [he]
  exact countable_union hs _ fun x _ ↦ exterior_initial hu x

end

/-- The exterior of any cozero set in a well order is a cozero complement. -/
theorem cozeroComplemented [h : OrdinalTopologySpace X] : CozeroComplementedSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  constructor
  intro U hu
  refine ⟨_, exterior hu, disjoint_left.mpr (fun _ h hn ↦ hn (subset_closure h)), fun x ↦ ?_⟩
  by_cases hx : x ∈ closure U
  · exact closure_mono subset_union_left hx
  exact subset_closure (.inr hx)

end TopologyByExample.OrdinalTopologySpace

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.PiOrdinals
section _Consolidated_016

/-!
# Well orders with the order topology

Initial segments with a last point are compact open sets. In particular a countable
set bounded above has compact closure, and there is a dichotomy between countable
compactness and a countable compact cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OrdinalTopologySpace

variable {X : Type*} [TopologicalSpace X]

section
variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]

private theorem open_initial (x : X) : IsOpen (Iic x) :=
  (show IsLowerSet (Iic x) from fun _ _ h h' ↦ h.trans h').isOpen

/-- For each open cover of a closed initial segment, one member covers a tail
and the remaining initial segment admits a finite subcover by induction. -/
theorem compact_initial (x : X) : IsCompact (Iic x) := by
  apply wellFounded_lt.induction x
  intro x ih
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_Iic.mpr le_rfl))
  by_cases he : ∃ y, y < x
  · obtain ⟨y, hy, ht⟩ := exists_Ioc_subset_of_mem_nhds ((ho i).mem_nhds hi) he
    obtain ⟨F, hf⟩ := (ih y hy).elim_finite_subcover U ho ((Iic_subset_Iic.mpr hy.le).trans hc)
    refine ⟨insert i F, fun z hz ↦ ?_⟩
    rcases le_or_gt z y with h | h
    · obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hf h)
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hzj⟩
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, ht ⟨h, hz⟩⟩
  · refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, by simp, ?_⟩⟩
    exact (le_antisymm hy (le_of_not_gt fun h ↦ he ⟨y, h⟩)).symm ▸ hi

private theorem based (x : X) : RadialMore.Based (𝓝 x) := by
  by_cases he : ∃ y, y < x
  · have : Nonempty (Iio x) := ⟨⟨he.choose, he.choose_spec⟩⟩
    apply RadialMore.based (B := fun y : Iio x ↦ Ioc y.val x)
    refine ⟨hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩,
      fun _ _ h _ hz ↦ ⟨lt_of_le_of_lt h hz.1, hz.2⟩⟩
    · obtain ⟨y, hy, hs⟩ := exists_Ioc_subset_of_mem_nhds hu he
      exact ⟨⟨y, hy⟩, trivial, hs⟩
    · rintro ⟨y, -, hy⟩
      exact mem_of_superset ((isOpen_Ioi.inter (open_initial x)).mem_nhds
        ⟨y.property, le_rfl⟩) hy
  · have hs : Iic x = {x} := by
      ext y
      exact ⟨fun hy ↦ le_antisymm hy (le_of_not_gt fun h ↦ he ⟨y, h⟩), fun h ↦ le_of_eq h⟩
    have ho := open_initial x
    rw [hs] at ho
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp ho]
    exact RadialMore.based_countable _

private theorem cc_of_bounded (hb : ∀ s : Set X, s.Countable → BddAbove s) :
    CountablyCompactSpace X := by
  apply isCountablyCompact_univ_iff.mp
  apply isCountablyCompact_iff_seq_clusterPt.mpr
  intro u _
  obtain ⟨x, hx⟩ := hb _ (countable_range u)
  obtain ⟨a, -, ha⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    (compact_initial x).isCountablyCompact u (.of_forall fun n ↦ hx (mem_range_self n))
  exact ⟨a, trivial, ha⟩

end

/-- Initial segments give compact neighbourhoods. -/
theorem weak [h : OrdinalTopologySpace X] : WeaklyLocallyCompactSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  exact ⟨fun x ↦ ⟨Iic x, compact_initial x, (open_initial x).mem_nhds le_rfl⟩⟩

/-- Left intervals give a well-ordered decreasing neighbourhood basis. -/
theorem wellBased [h : OrdinalTopologySpace X] : RadialMore.WellBased X := by
  obtain ⟨o, hw, ht⟩ := h.out
  exact ⟨based⟩

/-- Use a finite ordinal or the natural numbers. -/
theorem of_discrete [Countable X] [DiscreteTopology X] : OrdinalTopologySpace X := by
  cases finite_or_infinite X with
  | inl h =>
    let := Fintype.ofFinite X
    exact (Homeomorph.ordinalTopology_iff (Fintype.equivFin X).toHomeomorphOfDiscrete).mpr
      ⟨inferInstance, inferInstance, inferInstance⟩
  | inr h =>
    obtain ⟨e⟩ : Nonempty (X ≃ ℕ) := nonempty_equiv_of_countable
    exact (Homeomorph.ordinalTopology_iff e.toHomeomorphOfDiscrete).mpr
      ⟨inferInstance, inferInstance, inferInstance⟩

/-- The compact initial segments are sequentially compact, hence finite. -/
theorem discrete [h : OrdinalTopologySpace X] [SequentiallyDiscreteSpace X] :
    DiscreteTopology X := by
  obtain ⟨o, hw, ht⟩ := h.out
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  have : CompactSpace (Iic x) := isCompact_iff_compactSpace.mp (compact_initial x)
  have : SeqCompactSpace (Iic x) :=
    seqCompactSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩
  have : SequentiallyDiscreteSpace (Iic x) :=
    ⟨fun u y hu ↦ (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      (continuous_subtypeVal.continuousAt.tendsto.comp hu)).mono fun _ h ↦ Subtype.ext h⟩
  have : Finite (Iic x) := SequentiallyDiscreteSpace.finite
  exact isOpen_singleton_of_finite_mem_nhds x ((open_initial x).mem_nhds le_rfl) (toFinite _)

/-- A countable cofinal family yields a compact cover. Otherwise countable compactness
and full normality imply compactness. -/
theorem sigmaCompact [h : OrdinalTopologySpace X] [FullyT4Space X] : SigmaCompactSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  by_cases hb : ∀ s : Set X, s.Countable → BddAbove s
  · have := cc_of_bounded hb
    have := compactSpace_of_countablyCompactSpace_of_fullyT4Space (X := X)
    infer_instance
  push Not at hb
  obtain ⟨s, hs, hu⟩ := hb
  have he : ⋃ x ∈ s, Iic x = univ := eq_univ_of_forall fun y ↦ by
    obtain ⟨x, hx, hy⟩ := not_bddAbove_iff.mp hu y
    exact mem_iUnion₂.mpr ⟨x, hx, hy.le⟩
  exact ⟨he ▸ isSigmaCompact_biUnion hs (fun x _ ↦ (compact_initial x).isSigmaCompact)⟩


section
variable [LinearOrder X] [hw : WellFoundedLT X] [OrderTopology X]

private theorem uncountable_segment (hn : ¬ Countable X) :
    ∃ B : Set X, ¬B.Countable ∧ CountablyCompactSpace B ∧ ¬CompactSpace B ∧
      ∀ x ∈ B, (Iic x).Countable := by
  let B := {x : X | (Iic x).Countable}
  have hB : ¬B.Countable := by
    intro hb
    apply hn
    by_cases he : Bᶜ.Nonempty
    · let m := hw.min Bᶜ he
      have hm : m ∉ B := hw.min_mem Bᶜ he
      exact (hm ((hb.insert m).mono fun x hx ↦ (eq_or_ne x m).imp_right fun h ↦
        by_contra fun h' ↦ hw.not_lt_min Bᶜ h' (lt_of_le_of_ne hx h))).elim
    · exact countable_univ_iff.mp (hb.mono fun x _ ↦ by_contra fun h ↦ he ⟨x, h⟩)
  have hbound (S : Set X) (hs : S.Countable) (hsb : S ⊆ B) : ∃ y ∈ B, ∀ x ∈ S, x < y := by
    have hc := hs.biUnion (fun x hx ↦ (show (Iic x).Countable from hsb hx))
    obtain ⟨y, hy, hny⟩ := Set.not_subset.mp (show ¬B ⊆ ⋃ x ∈ S, Iic x from
      fun h ↦ hB (hc.mono h))
    exact ⟨y, hy, fun x hx ↦ lt_of_not_ge fun h ↦ hny (mem_iUnion₂.mpr ⟨x, hx, h⟩)⟩
  refine ⟨B, hB, ?_, ?_, fun _ hx ↦ hx⟩
  · apply isCountablyCompact_iff_countablyCompactSpace.mp
    apply isCountablyCompact_iff_seq_clusterPt.mpr
    intro u hu
    obtain ⟨y, hy, h⟩ := hbound (range u ∩ B) (countable_range u |>.mono inter_subset_left)
      inter_subset_right
    obtain ⟨a, ha, hac⟩ := isCountablyCompact_iff_seq_clusterPt.mp
      (compact_initial y).isCountablyCompact u (hu.mono fun n hn ↦
        (h _ ⟨mem_range_self n, hn⟩).le)
    exact ⟨a, (show (Iic y).Countable from hy).mono (Iic_subset_Iic.mpr ha), hac⟩
  · intro hc
    obtain ⟨x, hx, hmax⟩ := (isCompact_iff_compactSpace.mpr hc).exists_isGreatest
      (ne_empty_iff_nonempty.mp fun h ↦ hB (h ▸ countable_empty))
    exact hB ((show (Iic x).Countable from hx).mono hmax)

private theorem countable_of_gdelta [GDeltaSpace X] : Countable X := by
  by_contra hn
  obtain ⟨B, hb, hc, -, hi⟩ := uncountable_segment hn
  have : GDeltaSpace B := GDeltaSpace.of_isInducing IsInducing.subtypeVal
  have : CountableSpread B := GDeltaSpace.countableSpread fun s hs ↦ by
    obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_univ s) (fun hf ↦ hs hf.countable)
    exact ⟨x, hx⟩
  have hgt (x : B) : (Ioi x).Nonempty := by
    by_contra he
    exact hb ((hi x x.property).mono fun y hy ↦ le_of_not_gt fun h ↦ he ⟨⟨y, hy⟩, h⟩)
  let f (x : B) := wellFounded_lt.min (Ioi x) (hgt x)
  have hlt (x : B) : x < f x := wellFounded_lt.min_mem (Ioi x) (hgt x)
  have hle {x y : B} (h : x < y) : f x ≤ y :=
    le_of_not_gt fun hn ↦ wellFounded_lt.not_lt_min _ h hn
  have hdis : IsDiscrete (range f) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨x, rfl⟩
    let U := (Subtype.val : B → X) ⁻¹' Ioi x.val ∩ Subtype.val ⁻¹' Iic (f x).val
    refine ⟨U, (isOpen_Ioi.preimage continuous_subtypeVal).inter
      ((open_initial _).preimage continuous_subtypeVal), Set.Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨⟨hlt x, le_rfl⟩, mem_range_self x⟩)⟩
    exact fun y hy ↦ le_antisymm hy.1.2 (hle hy.1.1)
  have hm : StrictMono f := fun x y h ↦ (hle h).trans_lt (hlt y)
  have := (CountableSpread.out _ hdis).to_subtype
  exact hb (countable_coe_iff.mp (Equiv.ofInjective f hm.injective).injective.countable)

end

/-- A Gδ ordinal space cannot contain the uncountable initial segment of countable ordinals. -/
theorem countable_gdelta [h : OrdinalTopologySpace X] [GDeltaSpace X] : Countable X := by
  obtain ⟨o, hw, ht⟩ := h.out
  exact countable_of_gdelta

/-- Hereditary paracompactness rules out the noncompact countably compact initial segment. -/
theorem countable_paracompact [h : OrdinalTopologySpace X] [HereditarilyParacompactSpace X] :
    Countable X := by
  obtain ⟨o, hw, ht⟩ := h.out
  by_contra hn
  obtain ⟨B, -, hc, hnc, -⟩ := uncountable_segment hn
  have := HereditarilyParacompactSpace.out B
  exact hnc compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- Hereditary realcompactness rules out the noncompact countably compact initial segment. -/
theorem countable_realcompact [h : OrdinalTopologySpace X] [HereditarilyRealcompactSpace X] :
    Countable X := by
  obtain ⟨o, hw, ht⟩ := h.out
  by_contra hn
  obtain ⟨B, -, hc, hnc, -⟩ := uncountable_segment hn
  exact not_hereditaryRealcompact_of_embedding hnc IsEmbedding.subtypeVal ‹_›

end TopologyByExample.OrdinalTopologySpace

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.PiPartialShrink
section _Consolidated_017

/-!
# Combining partial closed shrinkings

Expand each closed piece within its cover member, and discard from every
later layer the open sets already used. Near each point only finitely many
layers can contribute to the closed shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [TopologicalSpace X]

/-- Countably many partial closed shrinkings covering a normal space
give one open shrinking of the original indexed cover. -/
theorem shrink_countable [NormalSpace X] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (F : ℕ → ι → Set X) (hf : ∀ n i, IsClosed (F n i)) (hs : ∀ n i, F n i ⊆ U i)
    (hc : ∀ x, ∃ n i, x ∈ F n i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i) ∧ closure (W i) ⊆ U i) ∧
      ∀ x, ∃ i, x ∈ W i := by
  classical
  choose V hv hvf hvu using fun n i ↦ normal_exists_closure_subset (hf n i) (ho i) (hs n i)
  let O (n : ℕ) := ⋃ i, V n i
  have ho' (n) : IsOpen (O n) := isOpen_iUnion (hv n)
  have hc' (x : X) : ∃ n, x ∈ O n := by
    obtain ⟨n, i, hx⟩ := hc x
    exact ⟨n, mem_iUnion.mpr ⟨i, hvf n i hx⟩⟩
  let G (i : ι) (n : ℕ) := closure (V n i) \ ⋃ k < n, O k
  have hg (i : ι) : IsClosed (⋃ n, G i n) := by
    have hlf : LocallyFinite (G i) := by
      intro x
      obtain ⟨n, hx⟩ := hc' x
      refine ⟨O n, (ho' n).mem_nhds hx, (finite_Iic n).subset ?_⟩
      rintro k ⟨y, hy, hy'⟩
      exact le_of_not_gt fun h ↦ hy.2 (mem_iUnion₂.mpr ⟨n, h, hy'⟩)
    exact hlf.isClosed_iUnion fun n ↦ isClosed_closure.sdiff
      (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ ho' k)
  choose W hw hgw hwu using fun i ↦ normal_exists_closure_subset (hg i) (ho i)
    (iUnion_subset fun n ↦ sdiff_subset.trans (hvu n i))
  refine ⟨W, fun i ↦ ⟨hw i, hwu i⟩, fun x ↦ ?_⟩
  let n := Nat.find (hc' x)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ O n from Nat.find_spec (hc' x))
  refine ⟨i, hgw i (mem_iUnion.mpr ⟨n, subset_closure hi, ?_⟩)⟩
  intro he
  obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp he
  exact Nat.find_min (hc' x) hk hx

end TopologyByExample.MonotoneCover

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.PiPartition
section _Consolidated_018

/-!
# Partition spaces and chain conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set SeparationQuotient

namespace TopologyByExample.PartitionTopologySpace

variable {X : Type*} [TopologicalSpace X]

/-- Compact opens have closed image in the Hausdorff separation quotient. -/
theorem of_noetherian_r1 [NoetherianSpace X] [R1Space X] : PartitionTopologySpace X := by
  constructor
  intro U hU
  have hc := ((NoetherianSpace.isCompact U).image continuous_mk).isClosed
  exact preimage_image_mk_open hU ▸ hc.preimage continuous_mk

/-- A compact partition space has a finite discrete Kolmogorov quotient. -/
theorem finite_opens [CompactSpace X] [PartitionTopologySpace X] : Finite (Opens X) := by
  have := regular (X := X)
  have := alexandrov (X := X)
  have : AlexandrovDiscrete (SeparationQuotient X) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid X)))
  have : DiscreteTopology (SeparationQuotient X) := inferInstance
  have : CompactSpace (SeparationQuotient X) :=
    Function.Surjective.compactSpace continuous_mk surjective_mk
  have : Finite (SeparationQuotient X) := finite_of_compact_of_discrete
  apply Finite.of_injective (fun U : Opens X ↦ SeparationQuotient.mk '' (U : Set X))
  intro U V he
  dsimp only at he
  apply SetLike.coe_injective
  rw [← preimage_image_mk_open U.isOpen, he, preimage_image_mk_open V.isOpen]

/-- Complementation interchanges the two chain conditions on a partition topology. -/
theorem compact_of_artinian [ArtinianSpace X] [PartitionTopologySpace X] : CompactSpace X := by
  let f (U : Opens X) : Opens X := ⟨(U : Set X)ᶜ, (closed _ U.isOpen).isOpen_compl⟩
  have hf : StrictAnti f := by
    intro U V h
    exact compl_lt_compl_iff_lt.mpr (show (U : Set X) < (V : Set X) from h)
  have : NoetherianSpace X := hf.wellFoundedGT
  infer_instance

end TopologyByExample.PartitionTopologySpace

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.PiGroups
section _Consolidated_019

/-!
# Group structures and local π-bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A homogeneous partition space is a product of a discrete and an indiscrete space. -/
theorem group_of_partition [PartitionTopologySpace X] [HomogeneousSpace X] (h : ¬ IsEmpty X) :
    AdmitsTopologicalGroupStructure X := by
  classical
  obtain ⟨x⟩ := not_isEmpty_iff.mp h
  let B (q : SeparationQuotient X) := {z : X // mk z = q}
  let F := WithTopology (B (mk x)) ⊤
  have : IndiscreteTopology F := by infer_instance
  have : Nonempty F := ⟨(WithTopology.equiv _ _).symm ⟨x, rfl⟩⟩
  have step (q : SeparationQuotient X) : Nonempty (B q ≃ F) := by
    obtain ⟨y, rfl⟩ := surjective_mk q
    obtain ⟨e, he⟩ := HomogeneousSpace.out y x
    refine ⟨Equiv.trans ?_ (WithTopology.equiv _ _).symm⟩
    refine e.toEquiv.subtypeEquiv fun z ↦ ?_
    rw [← he, mk_eq_mk, mk_eq_mk]
    exact ⟨fun hz ↦ hz.map e.continuous, fun hz ↦ by simpa using hz.map e.symm.continuous⟩
  let f := (Equiv.sigmaFiberEquiv (mk : X → SeparationQuotient X)).symm.trans
    (Equiv.sigmaEquivProdOfEquiv fun q ↦ Classical.choice (step q))
  have hf (z : X) : (f z).1 = mk z := rfl
  have hi : Continuous f.symm := by
    rw [isInducing_mk.continuous_iff]
    have he : mk ∘ f.symm = Prod.fst := by
      ext z
      rw [Function.comp_apply, ← hf, f.apply_symm_apply]
    rw [he]
    exact continuous_fst
  let e : X ≃ₜ SeparationQuotient X × F :=
    ⟨f, continuous_mk.prodMk continuous_of_indiscreteTopology, hi⟩
  have := PartitionTopologySpace.regular (X := X)
  have := PartitionTopologySpace.alexandrov (X := X)
  have : AlexandrovDiscrete (SeparationQuotient X) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid X)))
  have : DiscreteTopology (SeparationQuotient X) := inferInstance
  have : Nonempty (SeparationQuotient X) := ⟨mk x⟩
  have : AdmitsTopologicalGroupStructure (SeparationQuotient X) :=
    discrete_nonempty_admitsTopologicalGroupStructure
  have : AdmitsTopologicalGroupStructure F := indiscrete_nonempty_admitsTopologicalGroupStructure
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr
    PolishSpaces.prod_admitsTopologicalGroupStructure

/-- Translate a local π-base to a neighbourhood basis in a topological group. -/
theorem first_of_group_pi [h : AdmitsTopologicalGroupStructure X] [CountablePiCharacter X] :
    FirstCountableTopology X := by
  obtain ⟨g, hg⟩ := h.out
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out (1 : X)
  have := hc.to_subtype
  choose a ha using fun V : B ↦ (ho V V.property).2
  constructor
  intro x
  let W (V : B) := (fun y ↦ x * ((a V)⁻¹ * y)) '' V.val
  suffices hh : (𝓝 x).HasBasis (fun _ : B ↦ True) W from hh.isCountablyGenerated
  apply hasBasis_iff.mpr
  intro U
  constructor
  · intro hu
    have hf : Continuous (fun p : X × X ↦ x * (p.1⁻¹ * p.2)) :=
      continuous_const.mul (continuous_fst.inv.mul continuous_snd)
    have hm := hf.continuousAt (x := ((1 : X), 1)) |>.preimage_mem_nhds
      (t := U) (by simpa using hu)
    obtain ⟨P, hp, Q, hq, hpq⟩ := mem_nhds_prod_iff.mp hm
    obtain ⟨R, hr, hro, hr1⟩ := mem_nhds_iff.mp (inter_mem hp hq)
    obtain ⟨V, hv, hs⟩ := hb R hro hr1
    refine ⟨⟨V, hv⟩, trivial, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hpq (mk_mem_prod (hr (hs (ha ⟨V, hv⟩))).1 (hr (hs hy)).2)
  · rintro ⟨V, -, hs⟩
    have hop : IsOpen (W V) :=
      ((isOpenMap_mul_left x).comp (isOpenMap_mul_left (a V)⁻¹)) _ (ho _ V.property).1
    exact mem_of_superset (hop.mem_nhds ⟨a V, ha V, by simp⟩) hs

end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.PiGroupDiagonal
section _Consolidated_020

/-!
# Diagonals of hereditarily normal topological groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.GroupDiagonal

variable {X : Type*} [TopologicalSpace X]

private theorem singleton [Group X] [IsTopologicalGroup X] [CompletelyNormalSpace X]
    [T2Space X] {x : X} {u : ℕ → X} (hu : Tendsto u atTop (𝓝 x)) (hn : ∀ n, u n ≠ x) :
    IsGδ ({x} : Set X) := by
  choose A B ha hb hua hxb hd using fun n ↦ t2_separation (hn n)
  let C := (⋃ n, A n)ᶜ
  have h1 : Disjoint (closure (range u)) (C \ {x}) := by
    refine disjoint_left.mpr fun y hy h ↦ ?_
    rcases closure_minimal (subset_insert x (range u))
      hu.isCompact_insert_range.isClosed hy with he | ⟨n, rfl⟩
    · exact h.2 he
    exact h.1 (mem_iUnion.mpr ⟨n, hua n⟩)
  have h2 : Disjoint (range u) (closure (C \ {x})) := by
    apply disjoint_left.mpr
    rintro _ ⟨n, rfl⟩ h
    exact closure_minimal sdiff_subset (isOpen_iUnion ha).isClosed_compl h
      (mem_iUnion.mpr ⟨n, hua n⟩)
  obtain ⟨P, Q, hp, hq, hup, hcq, hpq⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal h1 h2)
  let f (n : ℕ) (y : X) := u n * x⁻¹ * y
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ B n ∩ f n ⁻¹' P,
    fun n ↦ (hb n).inter (hp.preimage (continuous_const.mul continuous_id)), ?_⟩
  ext y
  rw [mem_iInter]
  constructor
  · intro hy n
    have hxy : y = x := hy
    subst y
    exact ⟨hxb n, show f n x ∈ P by simpa [f] using hup (mem_range_self n)⟩
  intro h
  by_contra hy
  have hyc : y ∈ C := by
    intro he
    obtain ⟨n, he⟩ := mem_iUnion.mp he
    exact disjoint_left.mp (hd n) he (h n).1
  have ht : Tendsto (fun n ↦ f n y) atTop (𝓝 y) := by
    simpa [f] using (hu.mul_const x⁻¹).mul_const y
  obtain ⟨n, hnq⟩ := (ht.eventually (hq.eventually_mem (hcq ⟨hyc, hy⟩))).exists
  exact disjoint_left.mp hpq (h n).2 hnq

/-- A nontrivial convergent sequence gives a Gδ diagonal in a hereditarily normal group. -/
theorem diagonal [h : AdmitsTopologicalGroupStructure X]
    (ht : CompletelyNormalSpace X ∧ T2Space X) (hn : ¬ SequentiallyDiscreteSpace X) :
    IsGδ (Set.diagonal X) := by
  obtain ⟨g, hg⟩ := h.out
  have := ht.1
  have := ht.2
  by_contra bad
  apply hn
  refine ⟨fun u x hu ↦ ?_⟩
  by_contra he
  rw [not_eventually] at he
  obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop he
  have hx := singleton (hu.comp hφ.tendsto_atTop) hne
  have eq : Set.diagonal X = (fun p : X × X ↦ p.1⁻¹ * p.2 * x) ⁻¹' {x} := by
    ext ⟨a, b⟩
    simp [Set.diagonal, inv_mul_eq_one]
  rw [eq] at bad
  exact bad (hx.preimage ((continuous_fst.inv.mul continuous_snd).mul continuous_const))

end TopologyByExample.GroupDiagonal

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.PiSelection
section _Consolidated_021

/-!
# Moving between point, finite and compact targets in selection games

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {k : Kind} {m : Memory}

private theorem compact_iff_omega [AnticompactSpace X] (U : Set (Set X)) :
    Covers .compact U ↔ Covers .omega U :=
  ⟨fun h s hs ↦ h s (show s.Finite from hs).isCompact,
   fun h s hs ↦ h s (AnticompactSpace.finite_of_isCompact s hs)⟩

private theorem legal_iff_omega [AnticompactSpace X] (U : Set (Set X)) :
    Legal .compact U ↔ Legal .omega U := by
  simp [Legal, compact_iff_omega]

/-- In an anticompact space the two countable subcover problems coincide. -/
theorem kLindelof_of_anticompact [AnticompactSpace X] (h : CountableSubcover .omega X) :
    CountableSubcover .compact X where
  out U hU := by
    obtain ⟨V, hs, hc, hv⟩ := h.out U ((legal_iff_omega U).mp hU)
    exact ⟨V, hs, hc, (compact_iff_omega V).mpr hv⟩

/-- Enumerate the centres of a countable cover by least neighbourhoods. -/
theorem markov_of_alexandrov_lindelof [AlexandrovDiscrete X] [LindelofSpace X] :
    Wins .point .one .current X := by
  cases isEmpty_or_nonempty X with
  | inl h => exact markov_of_countable
  | inr h =>
    obtain ⟨s, hs, hc⟩ := isLindelof_univ.elim_countable_subcover
      (fun x : X ↦ nhdsKer {x}) (fun _ ↦ isOpen_nhdsKer)
      (fun x _ ↦ mem_iUnion.mpr ⟨x, subset_nhdsKer rfl⟩)
    obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hs
    apply markov_of_sequence f
    intro x
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    obtain ⟨n, rfl⟩ := hf hy
    exact ⟨n, fun _ ho hmem ↦ nhdsKer_singleton_subset_iff_mem_nhds.mpr
      (ho.mem_nhds hmem) hx⟩

private def unions (U : Set (Set X)) : Set (Set X) :=
  {u | ∃ V ⊆ U, V.Finite ∧ ⋃₀ V = u}

private theorem unions_legal (hk : ∀ s : Set X, k.target s → IsCompact s)
    {U : Set (Set X)} (h : Legal .point U) (hn : univ ∉ unions U) : Legal k (unions U) := by
  refine ⟨⟨_, ∅, empty_subset _, finite_empty, rfl⟩, ?_, fun _ ↦ hn, ?_⟩
  · rintro _ ⟨V, hv, -, rfl⟩
    exact isOpen_sUnion fun u hu ↦ h.2.1 u (hv hu)
  · intro s hs
    have hcov : s ⊆ ⋃ u ∈ U, u := by
      intro x _
      obtain ⟨u, hu, hx⟩ := h.2.2.2 {x} ⟨x, rfl⟩
      exact mem_iUnion₂.mpr ⟨u, hu, hx rfl⟩
    obtain ⟨V, hv, hf, hc⟩ := (hk s hs).elim_finite_subcover_image (c := id) h.2.1 hcov
    exact ⟨_, ⟨V, hv, hf, rfl⟩, by simpa only [id_eq, sUnion_eq_biUnion] using hc⟩

omit [TopologicalSpace X] in
private theorem flatten_finite {U W : Set (Set X)} (h : W ⊆ unions U) (hf : W.Finite) :
    ∃ V ⊆ U, V.Finite ∧ ⋃₀ W ⊆ ⋃₀ V := by
  choose A ha hb he using fun w : W ↦ show ∃ V ⊆ U, V.Finite ∧ ⋃₀ V = w.val from h w.property
  have := hf.to_subtype
  refine ⟨⋃ w, A w, iUnion_subset ha, finite_iUnion hb, ?_⟩
  rintro x ⟨w, hw, hx⟩
  exact sUnion_mono (subset_iUnion A ⟨w, hw⟩) ((he ⟨w, hw⟩).symm ▸ hx)

private theorem point_of_finite_choices (hk : ∀ s : Set X, k.target s → IsCompact s)
    (hs : ∀ x : X, k.target {x}) (hm : ∀ n, m.sees n n) (h : Wins k .fin m X) :
    Wins .point .fin m X := by
  classical
  obtain ⟨F, he, hw⟩ := h.out
  by_cases ht : ∀ U : Set (Set X), Legal .point U → univ ∈ unions U
  · choose! V hv hf hc using fun U hu ↦
      show ∃ V : Set (Set X), V ⊆ U ∧ V.Finite ∧ ⋃₀ V = univ from ht U hu
    refine ⟨fun U n ↦ V (U n), fun U W n e ↦ congrArg V (e n (hm n)), fun U hu ↦
      ⟨fun n ↦ ⟨hv _ (hu n), hf _ (hu n)⟩, ?_⟩⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu', hx⟩ := (show x ∈ ⋃₀ V (U 0) from (hc _ (hu 0)).symm ▸ mem_univ x)
    exact ⟨u, mem_iUnion.mpr ⟨0, hu'⟩, singleton_subset_iff.mpr hx⟩
  push Not at ht
  obtain ⟨D, hd, hn⟩ := ht
  let T (U : Set (Set X)) := if univ ∈ unions U then unions D else unions U
  have hl (U : Set (Set X)) (hu : Legal .point U) : Legal k (T U) := by
    unfold T
    split_ifs with e
    · exact unions_legal hk hd hn
    · exact unions_legal hk hu e
  have hp (U W : Set (Set X)) (hw : W ⊆ T U) (hf : W.Finite) :
      ∃ V ⊆ U, V.Finite ∧ ⋃₀ W ⊆ ⋃₀ V := by
    unfold T at hw
    split_ifs at hw with e
    · obtain ⟨V, hv, hfin, heq⟩ := e
      exact ⟨V, hv, hfin, heq.symm ▸ subset_univ _⟩
    · exact flatten_finite hw hf
  choose! V hv hf hc using hp
  refine ⟨fun U n ↦ V (U n) (F (T ∘ U) n), ?_, fun U hu ↦ ?_⟩
  · intro U W n e
    exact congrArg₂ V (e n (hm n)) (he _ _ _ fun i hi ↦ congrArg T (e i hi))
  obtain ⟨hr, hcov⟩ := hw (T ∘ U) (fun n ↦ hl _ (hu n))
  refine ⟨fun n ↦ ⟨hv _ _ (hr n).1 (hr n).2, hf _ _ (hr n).1 (hr n).2⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨u, hu', hx⟩ := hcov {x} (hs x)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu'
  obtain ⟨v, hv', hxv⟩ := hc _ _ (hr n).1 (hr n).2 (mem_sUnion.mpr ⟨u, hn, hx rfl⟩)
  exact ⟨v, mem_iUnion.mpr ⟨n, hv'⟩, singleton_subset_iff.mpr hxv⟩

/-- Finite unions turn a point cover without finite subcover into an ω-cover. -/
theorem menger_of_omega (h : Wins .omega .fin .sequence X) : Wins .point .fin .sequence X :=
  point_of_finite_choices (k := .omega) (fun s hs ↦ (show s.Finite from hs).isCompact)
    finite_singleton (fun _ ↦ trivial) h

/-- Finite unions turn a point cover without finite subcover into a k-cover. -/
theorem markovMenger_of_markovK (h : Wins .compact .fin .current X) :
    Wins .point .fin .current X :=
  point_of_finite_choices (k := .compact) (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton)
    (fun _ ↦ rfl) h

private def controls (V : Set (Set X)) (W : Set X) (n : ℕ) : Prop :=
  ∀ l : List X, l.length = n → (∀ x ∈ l, x ∈ W) → ∃ u ∈ V, ∀ x ∈ l, x ∈ u

private def relative (K : Set X) : Prop :=
  ∀ U : Set (Set X), Legal .point U → ∃ V ⊆ U, V.Finite ∧ K ⊆ ⋃₀ V

private theorem control (K : Set X) (hr : relative K) (n : ℕ) (U : Set (Set X))
    (ho : ∀ u ∈ U, IsOpen u) (hc : Covers .omega U) :
    ∃ V ⊆ U, V.Finite ∧ ∃ W, K ⊆ W ∧ (IsCompact K → IsOpen W) ∧ controls V W n := by
  induction n generalizing U with
  | zero =>
    obtain ⟨u, hu, -⟩ := hc ∅ finite_empty
    refine ⟨{u}, singleton_subset_iff.mpr hu, finite_singleton _, univ, subset_univ _,
      fun _ ↦ isOpen_univ, fun l hl _ ↦ ⟨u, rfl, ?_⟩⟩
    simp [List.length_eq_zero_iff.mp hl]
  | succ n ih =>
    have h (x : X) : Covers .omega {u ∈ U | x ∈ u} := by
      intro s hs
      obtain ⟨u, hu, he⟩ := hc (insert x s) ((show s.Finite from hs).insert x)
      exact ⟨u, ⟨hu, he (mem_insert _ _)⟩, (subset_insert _ _).trans he⟩
    choose V hv hf W hw hopen hctrl using fun x ↦
      ih {u ∈ U | x ∈ u} (fun u hu ↦ ho u hu.1) (h x)
    let J (x : X) := ⋂ u ∈ V x, u
    have hj (x : X) : IsOpen (J x) := (hf x).isOpen_biInter fun u hu ↦ ho u (hv x hu).1
    have hx (x : X) : x ∈ J x := mem_iInter₂.mpr fun _ hu ↦ (hv x hu).2
    obtain ⟨A, ha, hfa⟩ : ∃ A : Set X, A.Finite ∧ K ⊆ ⋃ x ∈ A, J x := by
      by_cases he : Nonempty X
      · obtain ⟨M, hm, hfm, hkm⟩ := hr (range J)
          ⟨range_nonempty _, forall_mem_range.mpr hj, by simp,
            by rintro _ ⟨x, rfl⟩; exact ⟨J x, mem_range_self _, singleton_subset_iff.mpr (hx x)⟩⟩
        choose a heq using fun u : M ↦ hm u.property
        have := hfm.to_subtype
        have hk : K ⊆ ⋃ x ∈ range a, J x := by
          intro x hK
          obtain ⟨u, hu, hxu⟩ := hkm hK
          exact mem_iUnion₂.mpr ⟨a ⟨u, hu⟩, mem_range_self _, (heq ⟨u, hu⟩).symm ▸ hxu⟩
        exact ⟨_, finite_range a, hk⟩
      · exact ⟨∅, finite_empty, fun x ↦ (he ⟨x⟩).elim⟩
    refine ⟨⋃ i ∈ A, V i, iUnion₂_subset fun i _ u hu ↦ (hv i hu).1,
      ha.biUnion (fun i _ ↦ hf i), (⋃ i ∈ A, J i) ∩ ⋂ i ∈ A, W i,
      subset_inter hfa (subset_iInter₂ fun i _ ↦ hw i), fun hk ↦
        (isOpen_biUnion fun i _ ↦ hj i).inter (ha.isOpen_biInter fun i _ ↦ hopen i hk), ?_⟩
    rintro (_ | ⟨x, l⟩) hl hs
    · simp at hl
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs x (by simp)).1
    obtain ⟨u, hu, hux⟩ := hctrl i l (by simpa using hl) fun y hy ↦
      mem_iInter₂.mp (hs y (by simp [hy])).2 i hi
    refine ⟨u, mem_iUnion₂.mpr ⟨i, hi, hu⟩, fun y hy ↦ ?_⟩
    rcases List.mem_cons.mp hy with rfl | hy
    · exact mem_iInter₂.mp hxi u hu
    · exact hux y hy

private theorem compact_relative {K : Set X} (h : IsCompact K) : relative K := by
  intro U hu
  have hcov : K ⊆ ⋃ u ∈ U, u := by
    intro x _
    obtain ⟨u, hm, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    exact mem_iUnion₂.mpr ⟨u, hm, hx rfl⟩
  obtain ⟨V, hv, hf, hc⟩ := h.elim_finite_subcover_image (c := id) hu.2.1 hcov
  exact ⟨V, hv, hf, by simpa only [id_eq, sUnion_eq_biUnion] using hc⟩

private theorem thin_lists (h : CountableSubcover .compact X) (n : ℕ)
    {U : Set (Set X)} (hu : Legal .omega U) :
    ∃ V ⊆ U, V.Countable ∧ controls V univ n := by
  let A := {W : Set X | IsOpen W ∧ ∃ V ⊆ U, V.Finite ∧ controls V W n}
  have ha : Covers .compact A := by
    intro K hk
    obtain ⟨V, hv, hf, W, hw, ho, hc⟩ := control K (compact_relative hk) n U hu.2.1 hu.2.2.2
    exact ⟨W, ⟨ho hk, V, hv, hf, hc⟩, hw⟩
  by_cases ht : univ ∈ A
  · obtain ⟨-, V, hv, hf, hc⟩ := ht
    exact ⟨V, hv, hf.countable, hc⟩
  obtain ⟨W, hw, -⟩ := ha ∅ isCompact_empty
  obtain ⟨B, hb, hbc, hcov⟩ := h.out A ⟨⟨W, hw⟩, fun _ hx ↦ hx.1, fun _ ↦ ht, ha⟩
  choose V hv hf hc using fun W : B ↦ (hb W.property).2
  have := hbc.to_subtype
  refine ⟨⋃ i, V i, iUnion_subset hv, countable_iUnion fun i ↦ (hf i).countable, ?_⟩
  intro l hl _
  obtain ⟨W, hW, hsub⟩ := hcov {x | x ∈ l} l.finite_toSet.isCompact
  obtain ⟨u, hu, hx⟩ := hc ⟨W, hW⟩ l hl (fun _ h ↦ hsub h)
  exact ⟨u, mem_iUnion.mpr ⟨_, hu⟩, hx⟩

/-- A k-Lindelöf space has countable ω-subcovers. -/
theorem omegaLindelof_of_k (h : CountableSubcover .compact X) :
    CountableSubcover .omega X where
  out U hu := by
    classical
    choose V hv hc he using fun n ↦ thin_lists h n hu
    refine ⟨⋃ n, V n, iUnion_subset hv, countable_iUnion hc, ?_⟩
    intro s hs
    let l := (show s.Finite from hs).toFinset.toList
    obtain ⟨u, hu', hsub⟩ := he l.length l rfl fun _ _ ↦ mem_univ _
    exact ⟨u, mem_iUnion.mpr ⟨_, hu'⟩, fun x hx ↦ hsub x (by simpa [l])⟩

/-- With finite compact sets, a Markov Menger strategy gives one for the k-game. -/
theorem markovK_of_anticompact [AnticompactSpace X] (h : Wins .point .fin .current X) :
    Wins .compact .fin .current X := by
  classical
  obtain ⟨s, hs, hr⟩ := (sigmaRelative_of_markov h).out
  let K (n : ℕ) := ⋃ i ∈ Iic n, s i
  have hk (n : ℕ) : relative (K n) := by
    intro U hu
    choose V hv hf hc using fun i ↦ hr i U hu
    exact ⟨⋃ i ∈ Iic n, V i, iUnion₂_subset fun i _ ↦ hv i,
      (finite_Iic n).biUnion (fun i _ ↦ hf i),
      iUnion₂_subset fun i hi ↦ (hc i).trans (sUnion_mono (fun _ h ↦ mem_iUnion₂.mpr ⟨i, hi, h⟩))⟩
  have hp (t : ℕ × ℕ) (U : Set (Set X)) (hu : Legal .compact U) :
      ∃ V ⊆ U, V.Finite ∧ controls V (K t.1) t.2 := by
    obtain ⟨V, hv, hf, W, hw, -, hc⟩ := control _ (hk t.1) t.2 U hu.2.1
      ((compact_iff_omega U).mp hu.2.2.2)
    exact ⟨V, hv, hf, fun l hl hh ↦ hc l hl fun x hx ↦ hw (hh x hx)⟩
  choose! V hv hf hc using hp
  refine ⟨fun U n ↦ V n.unpair (U n), fun _ _ n he ↦ congrArg _ (he n rfl),
    fun U hu ↦ ⟨fun n ↦ ⟨hv _ _ (hu n), hf _ _ (hu n)⟩, ?_⟩⟩
  intro A hA
  have ha := AnticompactSpace.finite_of_isCompact _ hA
  choose f hf' using fun x ↦ mem_iUnion.mp (hs.symm ▸ mem_univ x : x ∈ ⋃ i, s i)
  obtain ⟨n, hn⟩ := (ha.image f).bddAbove
  let l := ha.toFinset.toList
  have hl (x : X) : x ∈ l ↔ x ∈ A := by simp [l]
  obtain ⟨u, hu', hx⟩ := hc (n, l.length) _ (hu (Nat.pair n l.length)) l rfl fun x hxl ↦
    mem_iUnion₂.mpr ⟨f x, hn (mem_image_of_mem f ((hl x).mp hxl)), hf' x⟩
  exact ⟨u, mem_iUnion.mpr ⟨Nat.pair n l.length, by simpa using hu'⟩,
    fun x hxa ↦ hx x ((hl x).mpr hxa)⟩

end TopologyByExample.CoverGames

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.PiShrinkRanks
section _Consolidated_022

/-!
# Removing partial shrinkings to bound the iterated cuts

At each stage a closed partial shrinking bounds the ranks of centers left
in the inverse stars. Expanding these pieces leaves a closed subspace on
which all iterated cuts are bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [LinearOrder ι] [WellFoundedLT ι]

/-- Closed pieces of the indicated open cover, with no coverage requirement. -/
abbrev Pieces (U : ι → Set X) := {F : ι → Set X // ∀ i, IsClosed (F i) ∧ F i ⊆ U i}

/-- A rank which bounds nearby ranks at the specified depth. -/
abbrev RankAt (W : X → ℕ → Set X) (j : ℕ) :=
  {f : X → ι // ∀ x y, y ∈ W x j → f y ≤ f x}

private theorem step {U : ι → Set X} {W : X → ℕ → Set X}
    (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (j : ℕ) (f : RankAt (ι := ι) W j) (F : Pieces U)
    (hb : ∀ x, ∃ n i, ∀ y, (∀ k, y ∉ F.val k) → x ∈ W y n → f.val y ≤ i) :
    ∃ g : RankAt (ι := ι) W (j + 1), ∀ x, ∃ n, ∀ y, (∀ k, y ∉ F.val k) →
      x ∈ W y n → f.val y ≤ g.val x := by
  classical
  let S (x : X) := {i | f.val x ≤ i ∧ ∃ n, ∀ y, (∀ k, y ∉ F.val k) →
    x ∈ W y n → f.val y ≤ i}
  have hs (x : X) : (S x).Nonempty := by
    obtain ⟨n, i, hi⟩ := hb x
    exact ⟨max (f.val x) i, le_max_left _ _, n,
      fun y hy h ↦ (hi y hy h).trans (le_max_right _ _)⟩
  have wf : WellFounded ((· < ·) : ι → ι → Prop) := (inferInstance : WellFoundedLT ι)
  let g (x : X) := wf.min (S x) (hs x)
  have hg (x : X) : g x ∈ S x := wf.min_mem _ _
  refine ⟨⟨g, ?_⟩, fun x ↦ (hg x).2⟩
  intro x y hy
  have hy' := f.property x y (ha x (Nat.le_succ j) hy)
  obtain ⟨hx, n, hn⟩ := hg x
  apply le_of_not_gt
  apply wf.not_lt_min (S y)
  refine ⟨hy'.trans hx, n + 1, fun z hz hyz ↦ ?_⟩
  rcases cross y x z j n hy hyz with h | h
  · exact hn z hz h
  exact (f.property x z h).trans hx

/-- Iterating the rank step leaves a closed remainder with bounded cuts. -/
theorem residual [NormalSpace X] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (h : ∀ j (f : RankAt (ι := ι) W j), ∃ F : Pieces U, ∀ x, ∃ n i, ∀ y,
      (∀ k, y ∉ F.val k) → x ∈ W y n → f.val y ≤ i) :
    ∃ (F : ℕ → Pieces U) (R : Set X), IsClosed R ∧
      (∀ x, x ∉ R → ∃ n i, x ∈ (F n).val i) ∧
      ∀ j (x : R), BddAbove (D (fun y : R ↦ r y) (fun y n ↦ Subtype.val ⁻¹' W y.val n) j x) := by
  classical
  choose A hA using h
  choose advance hn using fun j f ↦ step ha cross j f (A j f) (hA j f)
  let b : ∀ j, RankAt (ι := ι) W j := Nat.rec ⟨r, hr⟩ advance
  let G (n : ℕ) := A n (b n)
  choose V hv hgv hvu using fun n i ↦ normal_exists_closure_subset
    ((G n).property i).1 (ho i) ((G n).property i).2
  let R := (⋃ n, ⋃ i, V n i)ᶜ
  refine ⟨fun n ↦ ⟨fun i ↦ closure (V n i), fun i ↦ ⟨isClosed_closure, hvu n i⟩⟩, R,
    (isOpen_iUnion fun n ↦ isOpen_iUnion (hv n)).isClosed_compl, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (not_not.mp hx)
    exact ⟨n, i, subset_closure hi⟩
  let Y (y : R) (n : ℕ) := (Subtype.val : R → X) ⁻¹' W y.val n
  suffices aux : ∀ j (x : R), D (fun y : R ↦ r y) Y j x ⊆ Iic ((b j).val x) from
    fun j x ↦ ⟨_, aux j x⟩
  intro j
  induction j with
  | zero => intro x; rw [D_zero]; exact subset_rfl
  | succ j ih =>
    intro x i hi
    obtain ⟨n, hbound⟩ := hn j (b j) x
    obtain ⟨y, hy, hiy⟩ := D_succ_iff.mp hi n
    exact (show i ≤ (b j).val y from ih y hiy).trans (hbound y
      (fun k hk ↦ y.property (mem_iUnion₂.mpr ⟨j, k, hgv j k hk⟩)) hy)

end TopologyByExample.MonotoneCover

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.PiShrinkRemainder
section _Consolidated_023

/-!
# Shrinking the closed remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.MonotoneCover

universe u

variable {X ι : Type u} [TopologicalSpace X] [MonotonicallyNormalSpace X]
  [LinearOrder ι] [WellFoundedLT ι] [Infinite ι]

/-- The closed part on which all rank cuts are bounded admits a shrinking
if the same holds for closed sets covered by fewer original members. -/
theorem shrink_remainder (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop))
    (ih : ∀ J : Set ι, #J < #ι → ∀ C : Set X, IsClosed C →
      (∀ x ∈ C, ∃ j ∈ J, x ∈ U j) → ∃ F : ι → Set X,
        (∀ k, IsClosed (F k) ∧ F k ⊆ U k) ∧ ∀ x ∈ C, ∃ k, x ∈ F k)
    (W : X → ℕ → Set X) (r : X → ι) (ha : ∀ x, Antitone (W x))
    (cross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hr : ∀ x y, y ∈ W x 0 → r y ≤ r x)
    (hw : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hm : ∀ x, x ∈ U (r x))
    (R : Set X) (hR : IsClosed R)
    (hb : ∀ j (x : R), BddAbove (D (fun y : R ↦ r y) (fun y n ↦ Subtype.val ⁻¹' W y.val n) j x)) :
    ∃ G : Pieces U, ∀ x ∈ R, ∃ i, x ∈ G.val i := by
  classical
  have : MonotonicallyNormalSpace R := monotoneNormal_of_embedding IsEmbedding.subtypeVal
  have : CollectionwiseNormalSpace R := collectionwise_of_monotoneNormal
  let A (i : ι) := ⋃ j ≤ i, (Subtype.val : R → X) ⁻¹' U j
  have hA : Monotone A := fun _ _ hij ↦ iUnion₂_subset fun j hj ↦
    subset_iUnion₂ (s := fun j (_ : j ≤ _) ↦ (Subtype.val : R → X) ⁻¹' U j) j (hj.trans hij)
  have hAo (i) : IsOpen (A i) := isOpen_iUnion fun j ↦
    isOpen_iUnion fun _ ↦ (ho j).preimage continuous_subtypeVal
  let Y (x : R) (n : ℕ) := (Subtype.val : R → X) ⁻¹' W x.val n
  obtain ⟨V, hv, hvc, hvf, hva⟩ := refine_cuts A hA hAo Y (fun y ↦ r y.val)
    (fun x _ _ h _ h' ↦ ha x h h') (fun _ _ _ _ _ h g ↦ cross _ _ _ _ _ h g)
    (fun x y h ↦ hr x y h) (fun x n ↦ ⟨(hw x n).1.preimage continuous_subtypeVal, (hw x n).2⟩)
    (fun x ↦ mem_iUnion₂.mpr ⟨r x, le_rfl, hm x⟩) hb
  obtain ⟨T, ht, _, htv⟩ := exists_iUnion_eq_closure_subset hv hvf.point_finite
    (iUnion_eq_univ_iff.mpr hvc)
  let C (i : ι) := (Subtype.val : R → X) '' closure (T i)
  have hc (i) : IsClosed (C i) := hR.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
  have hcU (i) (x) (hx : x ∈ C i) : ∃ j ∈ Iic i, x ∈ U j := by
    obtain ⟨y, hy, rfl⟩ := hx
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (hva i (htv i hy))
    exact ⟨j, hj, hx⟩
  choose F hf hcov using fun i ↦ ih (Iic i) (mk_Iic_lt i he (aleph0_le_mk ι)) (C i) (hc i) (hcU i)
  let G (k : ι) := ⋃ i, V i ∩ (Subtype.val : R → X) ⁻¹' (C i ∩ F i k)
  have hg (k : ι) : IsClosed (G k) := by
    have heq : G k = ⋃ i, (Subtype.val : R → X) ⁻¹' (C i ∩ F i k) := by
      apply iUnion_congr
      intro i
      apply inter_eq_self_of_subset_right
      rintro y ⟨⟨z, hz, heq⟩, _⟩
      exact (Subtype.ext heq : z = y) ▸ htv i hz
    rw [heq]
    refine (hvf.subset ?_).isClosed_iUnion (fun i ↦ ((hc i).inter (hf i k).1).preimage
      continuous_subtypeVal)
    rintro i y ⟨⟨z, hz, heq⟩, _⟩
    exact (Subtype.ext heq : z = y) ▸ htv i hz
  refine ⟨⟨fun k ↦ Subtype.val '' G k, fun k ↦
    ⟨hR.isClosedEmbedding_subtypeVal.isClosedMap _ (hg k), ?_⟩⟩, ?_⟩
  · rintro x ⟨y, hy, rfl⟩
    obtain ⟨i, _, _, h⟩ := mem_iUnion.mp hy
    exact (hf i k).2 h
  intro x hx
  let y : R := ⟨x, hx⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp ht y
  have hy : x ∈ C i := ⟨y, subset_closure hi, rfl⟩
  obtain ⟨k, hk⟩ := hcov i x hy
  exact ⟨k, y, mem_iUnion.mpr ⟨i, htv i (subset_closure hi), hy, hk⟩, rfl⟩

end TopologyByExample.MonotoneCover

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.PiSmallConnected
section _Consolidated_024

/-!
# Small cardinalities and biconnectedness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.SmallCardinalities

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem bound {n : ℕ} (h : ¬ (n : Cardinal) ≤ #X) : Finite X ∧ Nat.card X < n := by
  have hf : Finite X := mk_lt_aleph0_iff.mp ((lt_of_not_ge h).trans natCast_lt_aleph0)
  let := Fintype.ofFinite X
  exact ⟨hf, by simpa [Cardinal.mk_fintype, Nat.card_eq_fintype_card] using lt_of_not_ge h⟩

/-- A connected space with at most three points is biconnected. -/
theorem biconnected [PreconnectedSpace X] (h : ¬ 4 ≤ #X) : BiconnectedSpace X := by
  obtain ⟨hf, hc⟩ := bound (n := 4) (X := X) (by simpa using h)
  exact DispersionExamples.biconnected_of_card_le_three (by omega)

/-- Any point of a connected space with at most two points is a dispersion point. -/
theorem dispersion [PreconnectedSpace X] (h : ¬ 3 ≤ #X) (hne : ¬ IsEmpty X) :
    HasDispersionPoint X := by
  have := not_isEmpty_iff.mp hne
  obtain ⟨hf, hc⟩ := bound (n := 3) (X := X) (by simpa using h)
  exact DispersionExamples.dispersion_of_card_le_two (by omega)

/-- Biconnected spaces of cardinality at least four are Kolmogorov. -/
theorem kolmogorov [BiconnectedSpace X] (h : 4 ≤ #X) : T0Space X := by
  apply BiconnectedSpace.t0Space_of_four
  intro a b c
  by_contra! hn
  let f : Fin 3 → X := ![a,b,c]
  have hs : Function.Surjective f := by
    intro d
    by_cases ha : d = a
    · exact ⟨0, ha.symm⟩
    by_cases hb : d = b
    · exact ⟨1, hb.symm⟩
    exact ⟨2, (hn d ha hb).symm⟩
  have hl := lift_mk_le_lift_mk_of_surjective hs
  have he : #X ≤ 3 := by simpa using hl
  exact (by norm_num : ¬ (4 : Cardinal) ≤ 3) (h.trans he)

/-- A biconnected Alexandrov space with four or more points has a dispersion point. -/
theorem alexandrov_dispersion [BiconnectedSpace X] [AlexandrovDiscrete X] (h : 4 ≤ #X) :
    HasDispersionPoint X := by
  by_contra hn
  have ht : ¬ T1Space X := by
    intro ht
    have : DiscreteTopology X := by infer_instance
    exact not_subsingleton (three_of_four h) subsingleton_of_preconnected_totallyDisconnected
  have := finite_of_not_t1_biconnected_not_dispersion ht hn
  have hc := card_eq_three_of_not_t1_biconnected_not_dispersion ht hn
  let := Fintype.ofFinite X
  rw [Cardinal.mk_fintype, ← Nat.card_eq_fintype_card, hc] at h
  norm_num at h

private theorem closed_connected [UltraconnectedSpace X] {s : Set X} (hs : IsClosed s) :
    IsPreconnected s := by
  rintro U V hu hv hc ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y
  rcases hc (hxz.mem_closed hs hx) with h | h
  · exact ⟨y, hy, hyz.mem_open hu h, hyv⟩
  · exact ⟨x, hx, hxu, hxz.mem_open hv h⟩

/-- A biconnected space which is both hyperconnected and ultraconnected has at most three points. -/
theorem extremes [PreirreducibleSpace X] [UltraconnectedSpace X] (h : 4 ≤ #X) :
    ¬ BiconnectedSpace X := by
  intro hb
  have : T0Space X := kolmogorov h
  let A := {x : X | IsOpen ({x} : Set X)}
  let B := {x : X | IsClosed ({x} : Set X)}
  have ha : A.Subsingleton := by
    intro x hx y hy
    exact (specializes_of_preirreducibleSpace_of_isOpen_singleton hx y).mem_open hy rfl
  have hc : B.Subsingleton := by
    intro x hx y hy
    obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.exists_specializes x y
    exact (show z = x from hxz.mem_closed hx rfl).symm.trans (hyz.mem_closed hy rfl)
  have step {x y : X} (hx : x ∉ A ∪ B) (hy : y ∉ A ∪ B)
      {U : Set X} (ho : IsOpen U) (hu : x ∈ U) (hv : y ∉ U) : False := by
    have hp :=
      (PreirreducibleSpace.isPreirreducible_univ.open_subset ho (subset_univ _)).isPreconnected
    rcases hb.partition_subsingleton U Uᶜ hp (closed_connected ho.isClosed_compl)
        disjoint_compl_right (union_compl_self U) with hl | hr
    · exact hx (.inl (show IsOpen ({x} : Set X) from hl.eq_singleton_of_mem hu ▸ ho))
    · exact hy (.inr (show IsClosed ({y} : Set X) from
        hr.eq_singleton_of_mem hv ▸ ho.isClosed_compl))
  have hd : (A ∪ B)ᶜ.Subsingleton := by
    intro x hx y hy
    by_contra he
    obtain ⟨U, ho, hu⟩ := exists_isOpen_xor_mem he
    rcases hu with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · exact step hx hy ho h₁ h₂
    · exact step hy hx ho h₁ h₂
  have hl : #X ≤ 1 + 1 + 1 := by
    rw [← mk_univ, ← union_compl_self (A ∪ B)]
    exact (mk_union_le _ _).trans (add_le_add ((mk_union_le _ _).trans
      (add_le_add (mk_le_one_iff_set_subsingleton.mpr ha)
        (mk_le_one_iff_set_subsingleton.mpr hc))) (mk_le_one_iff_set_subsingleton.mpr hd))
  exact (by norm_num : ¬ (4 : Cardinal) ≤ 1 + 1 + 1) (h.trans hl)

end TopologyByExample.SmallCardinalities

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.PiSmallNetworks
section _Consolidated_025

/-!
# Countability and continuous functions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable family of clopen sets distinguishing a sequence gives an unbounded function. -/
theorem finite_of_pseudo_p [PSpace X] (h : RegularSpace X ∧ T2Space X)
    [PseudocompactSpace X] : Finite X := by
  classical
  obtain ⟨hr, ht⟩ := h
  by_contra hn
  have : Infinite X := not_finite_iff_infinite.mp hn
  let x := Infinite.natEmbedding X
  have step (n : ℕ) : ∃ V : Set X, IsClopen V ∧ x n ∈ V ∧ ∀ m, x m ∈ V → m = n := by
    have hc : IsClosed (range x \ {x n}) :=
      PSpace.isClosed_of_countable ((countable_range x).mono sdiff_subset)
    obtain ⟨V, hv, hx, hs⟩ := PSpace.exists_isClopen_subset
      (hc.isOpen_compl.mem_nhds (show x n ∉ range x \ {x n} by simp))
    exact ⟨V, hv, hx, fun m hm ↦ by_contra fun hne ↦
      hs hm ⟨mem_range_self _, fun he ↦ hne (x.injective he)⟩⟩
  choose V hv hx hs using step
  let A (z : X) : Set ℕ := {n | z ∈ V n}
  let label (s : Set ℕ) : ℝ := if h : s.Nonempty then h.choose else 0
  have hl : Continuous (label ∘ A) := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    let W (n : ℕ) := if z ∈ V n then V n else (V n)ᶜ
    have ho (n : ℕ) : IsOpen (W n) := by
      unfold W
      split
      · exact (hv n).2
      · exact (hv n).1.isOpen_compl
    have hz : z ∈ ⋂ n, W n := mem_iInter.mpr fun n ↦ by simp [W]; split <;> simp_all
    suffices he : (label ∘ A) =ᶠ[𝓝 z] fun _ ↦ label (A z) from
      tendsto_const_nhds.congr' he.symm
    filter_upwards [(PSpace.isOpen_iInter W ho).mem_nhds hz] with y hy
    apply congrArg label
    ext n
    have hw : y ∈ W n := mem_iInter.mp hy n
    change y ∈ V n ↔ z ∈ V n
    by_cases hn : z ∈ V n <;> simp_all [W]
  obtain ⟨b, hb⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range ⟨_, hl⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have ha : (A (x n)).Nonempty := ⟨n, hx n⟩
  have he : label (A (x n)) = n := by
    simp only [label, dite_eq_left ha]
    rw [show ha.choose = n from (hs _ _ ha.choose_spec).symm]
  exact hn.not_ge (he ▸ (show label (A (x n)) ≤ b from hb (mem_range_self (x n))))

/-- A scattered Lindelöf space with closed neighbourhood bases and Gδ points is countable. -/
theorem countable_of_scattered_gdelta [RegularSpace X] [LindelofSpace X] [ScatteredSpace X]
    (h : ∀ x : X, IsGδ ({x} : Set X)) : Countable X := by
  let S : Set X := {x | ¬ ∃ U ∈ 𝓝 x, U.Countable}
  suffices he : S = ∅ by
    have : LocallyCountableSpace X := ⟨fun x ↦ by_contra fun hn ↦
      (show x ∉ S from he ▸ notMem_empty x) hn⟩
    exact LocallyCountableSpace.countable
  by_contra hn
  obtain ⟨x, hx, U, hu, hs⟩ := ScatteredSpace.exists_isolated (ne_empty_iff_nonempty.mp hn)
  obtain ⟨K, hk, hc, hku⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨W, hw, he⟩ := isGδ_iff_eq_iInter_nat.mp (h x)
  have step (n : ℕ) : (K \ W n).Countable := by
    have hh (z : X) : ∃ V ∈ 𝓝 z, z ∈ K \ W n → V.Countable := by
      by_cases hz : z ∈ K \ W n
      · have hzs : z ∉ S := fun hm ↦ hz.2 (iInter_subset W n
          (he ▸ (show z ∈ ({x} : Set X) from hs ⟨hku hz.1, hm⟩)))
        obtain ⟨V, hv, hvc⟩ := not_not.mp hzs
        exact ⟨V, hv, fun _ ↦ hvc⟩
      · exact ⟨univ, univ_mem, fun hm ↦ (hz hm).elim⟩
    choose V hv hv' using hh
    obtain ⟨t, ht, ht', hcov⟩ := (hc.sdiff (hw n)).isLindelof.elim_nhds_subcover V
      fun z _ ↦ hv z
    exact (ht.biUnion fun z hz ↦ hv' z (ht' z hz)).mono hcov
  apply hx
  refine ⟨K, hk, ((countable_iUnion step).insert x).mono fun z hz ↦ ?_⟩
  by_cases hzx : z = x
  · exact Or.inl hzx
  have hzw : z ∉ ⋂ n, W n := by rwa [← he]
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hzw)
  exact Or.inr (mem_iUnion.mpr ⟨n, hz, hn⟩)

/-- Choose one separating function for each separable pair of network members. -/
theorem submetrizable_of_network [FunctionallyHausdorffSpace X] [CountableNetwork X] :
    SubmetrizableSpace X := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  have := hc.to_subtype
  let I := {p : N × N // ∃ f : C(X, ℝ), ∀ x ∈ p.1.val, ∀ y ∈ p.2.val, f x ≠ f y}
  choose F hF using fun i : I ↦ i.property
  let g (x : X) (i : I) := F i x
  have hg : Continuous g := continuous_pi fun i ↦ (F i).continuous
  have hi : Function.Injective g := by
    intro x y he
    by_contra hne
    obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp inferInstance x y hne
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hf
    obtain ⟨A, ha, hxa, hs⟩ := hn x _ (hu.preimage f.continuous) hx
    obtain ⟨B, hb, hyb, ht⟩ := hn y _ (hv.preimage f.continuous) hy
    let i : I := ⟨(⟨A, ha⟩, ⟨B, hb⟩), f, fun a h b k e ↦
      disjoint_left.mp hd (hs h) (e.symm ▸ (show f b ∈ V from ht k))⟩
    exact hF i x hxa y hyb (congrFun he i)
  refine ⟨⟨induced g inferInstance, hg.le_induced, ?_⟩⟩
  let _ : TopologicalSpace X := induced g inferInstance
  exact IsEmbedding.metrizableSpace (f := g) ⟨⟨rfl⟩, hi⟩

end TopologyByExample

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.PiSmirnov
section _Consolidated_026

/-!
# Pseudometrization from paracompactness and local pseudometrics

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Smirnov

variable {X : Type*} [TopologicalSpace X]

private theorem lift_layer {K V : Set X} (hk : IsClosed K)
    {B : Set (Set K)} (hb : LocallyFinite (fun b : B ↦ (b : Set K))) (x : X) :
    ∃ t ∈ 𝓝 x, {b : B | ((V ∩ (Subtype.val '' (b : Set K))) ∩ t).Nonempty}.Finite := by
  by_cases hx : x ∈ K
  · obtain ⟨t, ht, hf⟩ := hb ⟨x, hx⟩
    obtain ⟨s, hs, hst⟩ := (mem_nhds_subtype K ⟨x, hx⟩ t).mp ht
    refine ⟨s, hs, hf.subset ?_⟩
    rintro b ⟨_, ⟨_, y, hy, rfl⟩, hz⟩
    exact ⟨y, hy, hst hz⟩
  · refine ⟨Kᶜ, hk.isOpen_compl.mem_nhds hx, Set.finite_empty.subset ?_⟩
    rintro b ⟨_, ⟨_, y, _, rfl⟩, hz⟩
    exact (hz y.property).elim

/-- A locally finite refinement lets the bases of the closed charts be combined by level. -/
theorem pseudo [LocallyPseudoMetrizableSpace X] [R1Space X] [ParacompactSpace X] :
    PseudoMetrizableSpace X := by
  classical
  have charts (x : X) : ∃ K ∈ 𝓝 x, IsClosed K ∧ SigmaLocallyFiniteBase K := by
    obtain ⟨S, hs, hm⟩ := LocallyPseudoMetrizableSpace.out x
    obtain ⟨K, hk, hc, hks⟩ := exists_mem_nhds_isClosed_subset hs
    have : PseudoMetrizableSpace K := (IsEmbedding.inclusion hks).isInducing.pseudoMetrizableSpace
    let := pseudoMetrizableSpacePseudoMetric K
    exact ⟨K, hk, hc, sigmaLocallyFiniteBase_of_pseudoMetricSpace⟩
  choose K hm hc hb using charts
  obtain ⟨V, ho, hcov, hv, hsub⟩ := precise_refinement (fun x ↦ interior (K x))
    (fun _ ↦ isOpen_interior) (iUnion_eq_univ_iff.mpr fun x ↦
      ⟨x, mem_interior_iff_mem_nhds.mpr (hm x)⟩)
  choose B hB hf using fun i ↦ (hb i).exists_basis
  let W (n : ℕ) (i : X) (b : B i n) := V i ∩ (Subtype.val '' (b : Set (K i)))
  let D (n : ℕ) := ⋃ i, range (W n i)
  suffices SigmaLocallyFiniteBase X from pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
  refine ⟨⟨D, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩⟩
  · intro U hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    obtain ⟨i, b, rfl⟩ := mem_iUnion.mp hn
    obtain ⟨s, hs, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp
      ((hB i).isOpen (mem_iUnion.mpr ⟨n, b.property⟩))
    have eq : W n i b = V i ∩ s := by
      unfold W
      rw [← he, image_preimage_eq_inter_range, Subtype.range_val]
      exact Set.ext fun y ↦ ⟨fun h ↦ ⟨h.1, h.2.1⟩,
        fun h ↦ ⟨h.1, h.2, interior_subset (hsub i h.1)⟩⟩
    rw [eq]
    exact (ho i).inter hs
  · intro x U hx hu
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov x
    let z : K i := ⟨x, interior_subset (hsub i hi)⟩
    obtain ⟨b, hb', hz, hbu⟩ := (hB i).exists_subset_of_mem_open
      (show z ∈ Subtype.val ⁻¹' U from hx) (hu.preimage continuous_subtypeVal)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb'
    refine ⟨W n i ⟨b, hn⟩, mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨i, mem_range_self _⟩⟩,
      ⟨hi, z, hz, rfl⟩, ?_⟩
    rintro _ ⟨_, y, hy, rfl⟩
    exact hbu hy
  · intro n x
    obtain ⟨s, hs, hi⟩ := hv x
    choose t ht htf using fun i ↦ lift_layer (V := V i) (hc i) (hf i n) x
    refine ⟨s ∩ ⋂ i ∈ {i | (V i ∩ s).Nonempty}, t i,
      inter_mem hs ((biInter_mem hi).mpr fun i _ ↦ ht i), ?_⟩
    apply Set.Finite.of_finite_image (f := fun b : D n ↦ (b : Set X)) _
      Subtype.val_injective.injOn
    refine (hi.biUnion fun i _ ↦ (htf i).image (W n i)).subset ?_
    rintro _ ⟨b, ⟨y, hy, hys, hyt⟩, rfl⟩
    obtain ⟨i, a, ha⟩ := mem_iUnion.mp b.property
    change y ∈ (b : Set X) at hy
    change (b : Set X) ∈ _
    rw [← ha] at hy ⊢
    have his : (V i ∩ s).Nonempty := ⟨y, hy.1, hys⟩
    exact mem_iUnion₂.mpr ⟨i, his, a, ⟨y, hy, mem_iInter₂.mp hyt i his⟩, rfl⟩

end TopologyByExample.Smirnov

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.PiSupports
section _Consolidated_027

/-!
# Supports of unbounded inverse stars

A set of centers supports a point when neighborhoods reaching it have
arbitrarily large ranks at every depth. Selecting the first support
available at some nearby center splits the supported locus into
relatively clopen pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [TopologicalSpace X] [LinearOrder ι]

/-- Points reached at every depth by centers in the given set of arbitrarily high rank. -/
def Support (W : X → ℕ → Set X) (f : X → ι) (S : Set X) : Set X :=
  {x | ∀ n i, ∃ y ∈ S, i < f y ∧ x ∈ W y n}

variable (W : X → ℕ → Set X) (f : X → ι)
    (ho : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n)
    (ha : ∀ x, Antitone (W x))
    (hr : ∀ x y, y ∈ W x 0 → f y ≤ f x)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)

omit [TopologicalSpace X] in
include hr hcross in
private theorem support_up {S : Set X} {x y : X} (hx : x ∈ Support W f S)
    (hy : x ∈ W y 1) : y ∈ Support W f S := by
  intro n i
  obtain ⟨z, hz, he, hz'⟩ := hx (n + 1) (max i (f y))
  exact ⟨z, hz, (max_lt_iff.mp he).1,
    (hcross _ _ _ 0 n hy hz').resolve_right fun h ↦ (max_lt_iff.mp he).2.not_ge (hr _ _ h)⟩

include ho hr hcross in
/-- The support of any family of centers is closed. -/
theorem isClosed_support (S : Set X) : IsClosed (Support W f S) := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ (ho x 1).1 (ho x 1).2
  exact support_up W f hr hcross hy' hy

omit [TopologicalSpace X] in
include ha hr hcross in
private theorem move_witness {S : Set X} {x y z : X} (hx : x ∈ Support W f univ)
    (hy : x ∈ W y 1) (hz : y ∈ W z 1) (hs : z ∈ Support W f S) :
    ∃ t ∈ Support W f S, x ∈ W t 1 := by
  obtain ⟨t, -, he, ht⟩ := hx 3 (max (f y) (f z))
  have hyt := (hcross _ _ _ 0 2 hy ht).resolve_right fun h ↦
    (max_lt_iff.mp he).1.not_ge (hr _ _ h)
  have hzt := (hcross _ _ _ 0 1 hz hyt).resolve_right fun h ↦
    (max_lt_iff.mp he).2.not_ge (hr _ _ h)
  exact ⟨t, support_up W f hr hcross hs hzt, ha t (by decide : 1 ≤ 3) ht⟩

/-- Combine closed shrinkings of individual supports so that after their
removal the remaining centers have bounded rank at some depth at every point. -/
theorem close_supports (U : ι → Set X)
    (ho : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n)
    (ha : ∀ x, Antitone (W x))
    (hr : ∀ x y, y ∈ W x 0 → f y ≤ f x)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hs : ∀ x ∈ Support W f univ, ∃ S, x ∈ Support W f S ∧ ∃ F : ι → Set X,
      (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧ ∀ z ∈ Support W f S, ∃ i, z ∈ F i) :
    ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧
      ∀ x, ∃ n i, ∀ y, (∀ k, y ∉ F k) → x ∈ W y n → f y ≤ i := by
  classical
  let A := Support W f univ
  choose S hS F hF hcov using fun a : A ↦ hs a a.property
  let B (a : A) := Support W f (S a)
  let O (a : A) := ⋃ z ∈ B a, W z 1
  have hop (a : A) : IsOpen (O a) :=
    isOpen_iUnion fun z ↦ isOpen_iUnion fun _ ↦ (ho z 1).1
  have hbo (a : A) : B a ⊆ O a := fun z hz ↦ mem_iUnion₂.mpr ⟨z, hz, (ho z 1).2⟩
  have wf : WellFounded (WellOrderingRel : A → A → Prop) := WellOrderingRel.isWellOrder.wf
  let L (x : X) := {a : A | x ∈ O a}
  let G (i : ι) := {x | ∃ a : A, x ∈ B a ∧ x ∈ F a i ∧ ∀ b ∈ L x, ¬ WellOrderingRel b a}
  refine ⟨G, fun i ↦ ⟨?_, ?_⟩, ?_⟩
  · refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨y, hy, a, hya, -, -⟩ := mem_closure_iff.mp hx _ (ho x 1).1 (ho x 1).2
    have hl : (L x).Nonempty := ⟨a, hbo a (support_up W f hr hcross hya hy)⟩
    let b := wf.min _ hl
    have hb : x ∈ O b := wf.min_mem _ hl
    have hm : ∀ c ∈ L x, ¬ WellOrderingRel c b := fun c hc ↦ wf.not_lt_min _ hc
    have he : x ∈ B b ∩ F b i := by
      apply ((isClosed_support W f ho hr hcross (S b)).inter (hF b i).1).closure_subset
      refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
      obtain ⟨w, ⟨⟨hwv, hwo⟩, hww⟩, c, hwc, hwf, hmin⟩ := mem_closure_iff.mp hx _
        ((hv.inter (hop b)).inter (ho x 1).1) ⟨⟨hxv, hb⟩, (ho x 1).2⟩
      have hxc := hbo c (support_up W f hr hcross hwc hww)
      have eq : c = b := by
        rcases trichotomous_of WellOrderingRel c b with h|h|h
        · exact (hm c hxc h).elim
        · exact h
        · exact (hmin b hwo h).elim
      subst c
      exact ⟨w, hwv, hwc, hwf⟩
    exact ⟨b, he.1, he.2, hm⟩
  · rintro x ⟨a, -, hx, -⟩
    exact (hF a i).2 hx
  · intro x
    by_cases hx : x ∈ A
    · have hl : (L x).Nonempty := ⟨⟨x, hx⟩, hbo _ (hS ⟨x, hx⟩)⟩
      let a := wf.min _ hl
      obtain ⟨z, hz, hzx⟩ := mem_iUnion₂.mp (show x ∈ O a from wf.min_mem _ hl)
      refine ⟨2, f z, fun y hy hxy ↦ le_of_not_gt fun h ↦ ?_⟩
      have hzy := (hcross _ _ _ 0 1 hzx hxy).resolve_right fun he ↦ h.not_ge (hr _ _ he)
      have hya := support_up W f hr hcross hz hzy
      obtain ⟨i, hi⟩ := hcov a y hya
      refine hy i ⟨a, hya, hi, fun b hb ↦ wf.not_lt_min _ ?_⟩
      obtain ⟨t, ht, ht'⟩ := mem_iUnion₂.mp (show y ∈ O b from hb)
      obtain ⟨s, hsb, hsx⟩ := move_witness W f ha hr hcross hx (ha y (by decide : 1 ≤ 2) hxy)
        ht' ht
      exact mem_iUnion₂.mpr ⟨s, hsb, hsx⟩
    · unfold A Support at hx
      simp only [mem_ofPred_eq, mem_univ, true_and] at hx
      push Not at hx
      obtain ⟨n, i, hi⟩ := hx
      exact ⟨n, i, fun y _ hy ↦ le_of_not_gt fun h ↦ hi y h hy⟩

end TopologyByExample.MonotoneCover

end

end _Consolidated_027

-- Source: TopologyByExample.Theorems.PiSelectSupport
section _Consolidated_028

/-!
# Selecting supports with a closed shrinking

Smaller families of labels are handled by induction on cardinality.
Otherwise a recursion through all pairs of depth and rank bounds
finds a support using each label at most once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [LinearOrder ι] [WellFoundedLT ι] [Infinite ι]

private theorem distinct_support (W : X → ℕ → Set X) (f r : X → ι)
    (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop)) (hd : ∀ x, Antitone (W x))
    (x : X) (hx : x ∈ Support W f Set.univ)
    (h : ∀ J : Set ι, #J < #ι → x ∉ Support W f (r ⁻¹' J)) :
    ∃ S : Set X, x ∈ Support W f S ∧ InjOn r S := by
  classical
  obtain ⟨e⟩ : Nonempty (ι ≃ ι × ℕ) := Cardinal.eq.mp (by
    rw [mk_prod, lift_uzero, mk_nat, lift_aleph0, mk_mul_aleph0_eq])
  have step (a : ι) (old : ∀ b, b < a → X) :
      ∃ y, (e a).1 < f y ∧ x ∈ W y (e a).2 ∧ ∀ b (hb : b < a), r y ≠ r (old b hb) := by
    let J := range (fun b : Iio a ↦ r (old b.val b.property))
    have hj : #J < #ι := mk_range_le.trans_lt (mk_Iio_lt a he)
    have hn : ¬∀ n i, ∃ y ∈ r ⁻¹' J, i < f y ∧ x ∈ W y n := h J hj
    push Not at hn
    obtain ⟨n, i, hn⟩ := hn
    obtain ⟨y, _, hy, hw⟩ := hx (max n (e a).2) (max i (e a).1)
    refine ⟨y, (max_lt_iff.mp hy).2, hd y (le_max_right _ _) hw, fun b hb heq ↦ ?_⟩
    exact hn y ⟨⟨b,hb⟩, heq.symm⟩ (max_lt_iff.mp hy).1 (hd y (le_max_left _ _) hw)
  let q : ι → X := wellFounded_lt.fix fun a old ↦ (step a old).choose
  have hq (a : ι) : (e a).1 < f (q a) ∧ x ∈ W (q a) (e a).2 ∧ ∀ b < a, r (q a) ≠ r (q b) := by
    have hfix : q a = (step a (fun b _ ↦ q b)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [hfix]
    exact (step a (fun b _ ↦ q b)).choose_spec
  refine ⟨range q, ?_, ?_⟩
  · intro n i
    obtain ⟨a, ha⟩ := e.surjective (i,n)
    have hs := hq a
    rw [ha] at hs
    exact ⟨q a, mem_range_self _, hs.1, hs.2.1⟩
  · rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩ hab
    exact congrArg q (le_antisymm (le_of_not_gt fun h ↦ (hq a).2.2 b h hab)
      (le_of_not_gt fun h ↦ (hq b).2.2 a h hab.symm))

/-- Every supported point has a support admitting a closed shrinking,
provided covers with fewer labels shrink on closed subsets. -/
theorem select_support [TopologicalSpace X] (W : X → ℕ → Set X) (f r : X → ι)
    (U : ι → Set X) (he : Cardinal.ord #ι = Ordinal.type ((· < ·) : ι → ι → Prop))
    (ho : ∀ x n, IsOpen (W x n) ∧ x ∈ W x n) (hd : ∀ x, Antitone (W x))
    (hr : ∀ x y, y ∈ W x 0 → f y ≤ f x)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)
    (hsub : ∀ x, W x 0 ⊆ U (r x)) (hcl : ∀ x, closure (W x 1) ⊆ U (r x))
    (ih : ∀ J : Set ι, #J < #ι → ∀ C : Set X, IsClosed C → (∀ x ∈ C, ∃ i ∈ J, x ∈ U i) →
      ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧ ∀ x ∈ C, ∃ i, x ∈ F i) :
    ∀ x ∈ Support W f Set.univ, ∃ S, x ∈ Support W f S ∧
      ∃ F : ι → Set X, (∀ i, IsClosed (F i) ∧ F i ⊆ U i) ∧
        ∀ z ∈ Support W f S, ∃ i, z ∈ F i := by
  classical
  intro x hx
  by_cases h : ∃ J : Set ι, #J < #ι ∧ x ∈ Support W f (r ⁻¹' J)
  · obtain ⟨J, hj, hJ⟩ := h
    refine ⟨r ⁻¹' J, hJ, ih J hj _ (isClosed_support W f ho hr hcross _) ?_⟩
    intro z hz
    obtain ⟨y, hy, _, hyz⟩ := hz 0 (f x)
    exact ⟨r y, hy, hsub y hyz⟩
  push Not at h
  obtain ⟨S, hs, hinj⟩ := distinct_support W f r he hd x hx h
  let F (i : ι) := ⋃ y ∈ S, ⋃ (_ : r y = i), closure (W y 1)
  refine ⟨S, hs, F, ?_, ?_⟩
  · intro i
    by_cases hi : ∃ y ∈ S, r y = i
    · obtain ⟨y, hy, rfl⟩ := hi
      have heq : F (r y) = closure (W y 1) := by
        ext z
        constructor
        · intro hz
          obtain ⟨t, ht, hz'⟩ := mem_iUnion₂.mp hz
          obtain ⟨hty, hz''⟩ := mem_iUnion.mp hz'
          exact hinj ht hy hty ▸ hz''
        exact fun hz ↦ mem_iUnion₂.mpr ⟨y,hy,mem_iUnion.mpr ⟨rfl,hz⟩⟩
      rw [heq]
      exact ⟨isClosed_closure, hcl y⟩
    have heq : F i = ∅ := by
      refine eq_empty_of_forall_notMem fun z hz ↦ ?_
      obtain ⟨y, hy, hz'⟩ := mem_iUnion₂.mp hz
      obtain ⟨hyi, _⟩ := mem_iUnion.mp hz'
      exact hi ⟨y,hy,hyi⟩
    rw [heq]
    exact ⟨isClosed_empty, empty_subset _⟩
  · intro z hz
    obtain ⟨y, hy, _, hyz⟩ := hz 1 (f x)
    exact ⟨r y, mem_iUnion₂.mpr ⟨y,hy,mem_iUnion.mpr ⟨rfl,subset_closure hyz⟩⟩⟩

end TopologyByExample.MonotoneCover

end

end _Consolidated_028

-- Source: TopologyByExample.Theorems.PiToronto
section _Consolidated_029

/-!
# Subspaces of full cardinality in Toronto spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

private theorem full {s : Set X} (h : #X ≤ #s) : Nonempty (X ≃ₜ s) :=
  out s (Cardinal.eq.mp (le_antisymm h (mk_set_le _)))

private theorem discrete {s : Set X} (h : #X ≤ #s) (hd : IsDiscrete s) :
    DiscreteTopology X := by
  obtain ⟨e⟩ := full h
  exact e.discreteTopology_iff.mpr (isDiscrete_iff_discreteTopology.mp hd)

/-- Deleting a point preserves the homeomorphism type of an infinite Toronto space. -/
theorem no_cut_point (hn : ¬ Finite X) : ¬ HasCutPoint X := by
  have := not_finite_iff_infinite.mp hn
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  obtain ⟨e⟩ := full (mk_compl_of_infinite ({p} : Set X) (by
    rw [mk_singleton]
    exact one_lt_aleph0.trans_le (aleph0_le_mk X))).ge
  exact hp (isPreconnected_iff_preconnectedSpace.mpr
    ((Homeomorph.preconnectedSpace_iff e).mp inferInstance))

/-- A discrete subset of size continuum suffices when the ambient size is continuum. -/
theorem discrete_of_continuum (hd : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s)
    (hc : #X = 𝔠) : DiscreteTopology X := by
  obtain ⟨s, -, h, hs⟩ := hd
  exact discrete (hc.le.trans hs) h

/-- At size ℵ₁ any uncountable discrete subspace has full size. -/
theorem discrete_of_uncountable_spread (hn : ¬ CountableSpread X) (hc : #X = ℵ₁) :
    DiscreteTopology X := by
  have he : ∃ s : Set X, IsDiscrete s ∧ ¬ s.Countable := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨s, hd, hs⟩ := he
  exact discrete (hc.le.trans (aleph_one_le_iff.mpr
    (aleph0_lt_mk_iff.mpr (not_countable_iff.mp (mt countable_coe_iff.mp hs))))) hd

private theorem isolated {s : Set X} (h : #X ≤ #s) {U : Set X} (ho : IsOpen U)
    {x : X} (hx : x ∈ U) (hd : Disjoint s U) : HasIsolatedPoint X := by
  obtain ⟨e⟩ := full (h.trans (mk_le_mk_of_subset (subset_insert x s)))
  apply (Homeomorph.hasIsolatedPoint_iff e).mpr
  let p : ↥(insert x s) := ⟨x, mem_insert _ _⟩
  refine ⟨p, ?_⟩
  have he : ({p} : Set ↥(insert x s)) = Subtype.val ⁻¹' U := by
    ext y
    refine ⟨fun h ↦ (mem_singleton_iff.mp h).symm ▸ hx, fun hy ↦ ?_⟩
    exact Subtype.ext (y.property.resolve_right fun hs ↦ disjoint_left.mp hd hs hy)
  rw [he]
  exact ho.preimage continuous_subtypeVal

/-- Adjoin one isolated point to a large set missing an open set. -/
theorem isolated_of_not_hyperconnected (hh : ¬ PreirreducibleSpace X) (hn : ¬ Finite X) :
    HasIsolatedPoint X := by
  have := not_finite_iff_infinite.mp hn
  by_contra hi
  refine hh ⟨?_⟩
  rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
  rcases lt_or_ge (#U) (#X) with h | h
  · exact (hi (isolated (mk_compl_of_infinite U h).ge hu hx disjoint_compl_left)).elim
  by_contra hd
  exact hi (isolated h hv hy (disjoint_left.mpr fun z hz hz' ↦ hd ⟨z, mem_univ _, hz, hz'⟩))

/-- Immediate successors yield a discrete subset of full cardinality in an infinite well-order. -/
theorem discrete_of_ordinal [OrdinalTopologySpace X] : DiscreteTopology X := by
  obtain ⟨o, hw, ht⟩ := OrdinalTopologySpace.out (X := X)
  cases finite_or_infinite X with
  | inl hf => infer_instance
  | inr hi =>
    let := SuccOrder.ofLinearWellFoundedLT X
    let M : Set X := {x | IsMax x}
    have hm : M.Subsingleton := by
      intro x hx y hy
      exact (le_total x y).elim (fun h ↦ le_antisymm h (hx h)) fun h ↦ le_antisymm (hy h) h
    have he := mk_compl_of_infinite M ((mk_le_one_iff_set_subsingleton.mpr hm).trans_lt
      (one_lt_aleph0.trans_le (aleph0_le_mk X)))
    let f (x : ↥Mᶜ) := Order.succ x.val
    have hf : Function.Injective f := fun x y h ↦ Subtype.ext
      ((Order.succ_eq_succ_iff_of_not_isMax x.property y.property).mp h)
    refine discrete ((mk_range_eq f hf).trans he).ge ?_
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨x, rfl⟩
    have ho : IsOpen ({f x} : Set X) := SuccOrder.isOpen_singleton_of_not_isSuccLimit
      (Order.not_isSuccLimit_iff.mpr (Or.inr (Order.not_isSuccPrelimit_iff.mpr
        ⟨x.val, Order.covBy_succ_of_not_isMax x.property⟩)))
    exact ⟨_, ho, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self _))⟩

/-- A symmetric relation invariant under embeddings either has no edges or has no
isolated vertices in any subspace of full size. -/
private theorem neighbour [Infinite X] (R : X → X → Prop)
    (hs : ∀ x y, R x y → R y x)
    (he : ∀ f : X → X, IsEmbedding f → ∀ x y, R (f x) (f y) ↔ R x y)
    (hn : ∃ x y, R x y) {s : Set X} (h : #X ≤ #s) (x : X) (hx : x ∈ s) :
    ∃ y ∈ s, R x y := by
  have transfer {A : Set X} (e : X ≃ₜ A) (a b : X) :
      R (e a).val (e b).val ↔ R a b :=
    he (Subtype.val ∘ e) (IsEmbedding.subtypeVal.comp e.isEmbedding) a b
  let D := {x | ∃ y, R x y}
  have hall (a : X) : ∃ b, R a b := by
    rcases lt_or_ge (#D) (#X) with hd | hd
    · obtain ⟨e⟩ := full (mk_compl_of_infinite D hd).ge
      obtain ⟨u, v, huv⟩ := hn
      exact ((e u).property ⟨_, (transfer e u v).mpr huv⟩).elim
    obtain ⟨e⟩ := full hd
    obtain ⟨b, hb⟩ := (e a).property
    obtain ⟨c, hc⟩ := e.surjective ⟨b, _, hs _ _ hb⟩
    exact ⟨c, (transfer e a c).mp (by rw [hc]; exact hb)⟩
  obtain ⟨e⟩ := full h
  obtain ⟨a, ha⟩ := e.surjective ⟨x, hx⟩
  obtain ⟨b, hb⟩ := hall a
  refine ⟨_, (e b).property, ?_⟩
  have hr := (transfer e a b).mpr hb
  rw [ha] at hr
  exact hr

/-- In an infinite Toronto space the specialization preorder is either equality or total. -/
theorem hereditarilyConnected_of_not_t1 (ht : ¬ T1Space X) (hn : ¬ Finite X) :
    HereditarilyConnectedSpace X := by
  have := not_finite_iff_infinite.mp hn
  let R (x y : X) := x ≠ y ∧ (x ⤳ y ∨ y ⤳ x)
  have hR : ∃ x y, R x y := by
    by_contra! h
    refine ht (t1Space_iff_specializes_imp_eq.mpr fun x y hxy ↦ ?_)
    exact by_contra fun he ↦ h x y ⟨he, Or.inl hxy⟩
  have large (x : X) : #X ≤ #{y | x ⤳ y ∨ y ⤳ x} := by
    by_contra! hl
    have hm := (mk_compl_of_infinite _ hl).ge
    have hx : x ∈ {y | R x y}ᶜ := fun h ↦ h.1 rfl
    obtain ⟨y, hy, hxy⟩ := neighbour R (fun _ _ h ↦ ⟨h.1.symm, h.2.symm⟩)
      (fun f hf a b ↦ by simp only [R, hf.injective.ne_iff, hf.isInducing.specializes_iff])
      hR (s := {y | R x y}ᶜ)
        (hm.trans (mk_le_mk_of_subset (compl_subset_compl.mpr fun _ h ↦ h.2))) x hx
    exact hy hxy
  have total (x y : X) : x ⤳ y ∨ y ⤳ x := by
    by_contra h
    obtain ⟨z, hz, hxz⟩ := neighbour (fun a b ↦ ¬ (a ⤳ b ∨ b ⤳ a))
      (fun _ _ h h' ↦ h h'.symm) (fun f hf a b ↦ by simp only [hf.isInducing.specializes_iff])
      ⟨x, y, h⟩ (large x) x (Or.inl (specializes_refl _))
    exact hxz hz
  refine hereditarilyConnectedSpace_iff_isChain_isOpen.mpr ?_
  intro U hu V hv _
  by_cases h : U ⊆ V
  · exact Or.inl h
  obtain ⟨x, hx, hn⟩ := not_subset.mp h
  refine Or.inr fun y hy ↦ ?_
  exact ((total x y).resolve_left fun hxy ↦ hn (hxy.mem_open hv hy)).mem_open hu hx

end TopologyByExample.TorontoSpace

end

end _Consolidated_029

-- Source: TopologyByExample.Theorems.PiVectors
section _Consolidated_030

/-!
# Arcs and contractions in real topological vector spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.RealVectorTopologySpace

variable {X : Type*} [TopologicalSpace X]

section
variable [AddCommGroup X] [Module ℝ X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]

private theorem star_basis (x : X) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ StarConvex ℝ x V := by
  have h : (fun z ↦ x + z) ⁻¹' U ∈ 𝓝 (0 : X) :=
    (continuous_const.add continuous_id).continuousAt.preimage_mem_nhds (by simpa using hu)
  obtain ⟨B, ⟨hb, ho, hbal⟩, hs⟩ := (nhds_basis_open_balanced ℝ X).mem_iff.mp h
  exact ⟨_, isOpenMap_add_left x _ ho, ⟨0, mem_of_mem_nhds hb, add_zero x⟩,
    image_subset_iff.mpr hs, by simpa using hbal.starConvex.add_left x⟩

private theorem star_arc {s : Set X} {x : X} (hs : StarConvex ℝ x s) (hx : x ∈ s) :
    InjectivelyPathConnectedSpace s := by
  refine ⟨fun a b hab ↦ ?_⟩
  let S : Set X := {x, a.val, b.val}
  let E := Submodule.span ℝ S
  have : FiniteDimensional ℝ E := FiniteDimensional.span_of_finite ℝ
    (show S.Finite from by simp [S])
  let e := (Module.finBasis ℝ E).equivFun.symm
  let f := E.subtype.comp e.toLinearMap
  have hf : Continuous f := f.continuous_of_finiteDimensional
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  have lift (z : X) (hz : z ∈ S) : ∃ w, f w = z :=
    ⟨e.symm ⟨z, Submodule.subset_span hz⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩
  obtain ⟨u, hu⟩ := lift x (by simp [S])
  obtain ⟨v, hv⟩ := lift a (by simp [S])
  obtain ⟨w, hw⟩ := lift b (by simp [S])
  let T := f ⁻¹' s
  have ht : StarConvex ℝ u T := StarConvex.linear_preimage f (by rwa [hu])
  have : PathConnectedSpace T := isPathConnected_iff_pathConnectedSpace.mp
    (ht.isPathConnected (show f u ∈ s by rwa [hu]))
  have : InjectivelyPathConnectedSpace T := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  let g : T → s := fun z ↦ ⟨f z, z.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hj : Function.Injective g := fun p q h ↦
    Subtype.ext (hi (congrArg (fun z : s ↦ z.val) h))
  let v' : T := ⟨v, show f v ∈ s by rw [hv]; exact a.property⟩
  let w' : T := ⟨w, show f w ∈ s by rw [hw]; exact b.property⟩
  have ha : g v' = a := Subtype.ext hv
  have hb : g w' = b := Subtype.ext hw
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path v' w'
    (fun h ↦ hab (ha.symm.trans ((congrArg g h).trans hb)))
  exact ⟨(p.map hg).cast ha.symm hb.symm, hj.comp hp⟩

end

/-- Translates of open balanced neighbourhoods contract to their centres. -/
theorem local_contractible [h : RealVectorTopologySpace X] :
    LocalHomotopy.LocalContractible X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  intro x U hu
  obtain ⟨V, ho, hx, hV, hc⟩ := star_basis x hu
  exact ⟨V, ho.mem_nhds hx, ho, hV, hc.contractibleSpace ⟨x, hx⟩⟩

/-- The finite-dimensional span of two points and a centre suffices to find an arc. -/
theorem local_arc [h : RealVectorTopologySpace X] : LocallyInjectivelyPathConnectedSpace X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  refine ⟨fun x U ho hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hV, hc⟩ := star_basis x (ho.mem_nhds hx)
  exact ⟨V, hv, hxv, hV, star_arc hc hxv⟩

private theorem transport [IndiscreteTopology X] {E : Type*} [AddCommGroup E] [Module ℝ E]
    (e : X ≃ E) : RealVectorTopologySpace X := by
  let : AddCommGroup X := e.addCommGroup
  let : Module ℝ X := e.addEquiv.module ℝ
  have ht : IsTopologicalAddGroup X :=
    { continuous_add := continuous_of_indiscreteTopology
      continuous_neg := continuous_of_indiscreteTopology }
  exact ⟨‹AddCommGroup X›, ‹Module ℝ X›, ht, ⟨continuous_of_indiscreteTopology⟩⟩

/-- Large indiscrete spaces carry the algebra of a free real vector space. -/
theorem of_large (h : ¬ #X < 𝔠) [IndiscreteTopology X] : RealVectorTopologySpace X := by
  have hl := le_of_not_gt h
  have : Nonempty X := Cardinal.mk_ne_zero_iff.mp (ne_of_gt (continuum_pos.trans_le hl))
  have he : #X = #(X →₀ ℝ) := by
    rw [mk_finsupp_lift_of_infinite', mk_real, lift_continuum, lift_uzero, max_eq_left hl]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  exact transport e

/-- A one-point space is a zero-dimensional real vector space. -/
theorem of_singleton [Subsingleton X] (h : ¬ IsEmpty X) : RealVectorTopologySpace X := by
  have := not_isEmpty_iff.mp h
  let : Unique X := uniqueOfSubsingleton (Classical.arbitrary X)
  exact transport (Equiv.ofUnique X (Fin 0 → ℝ))

end TopologyByExample.RealVectorTopologySpace

end

end _Consolidated_030
