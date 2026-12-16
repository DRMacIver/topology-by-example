/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris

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
