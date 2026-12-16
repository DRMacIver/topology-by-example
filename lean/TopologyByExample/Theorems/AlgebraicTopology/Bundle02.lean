/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.RingTheory.Finiteness.Prod
public import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Operators.ConsolidatedPart04
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.General.Bundle28
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.DomainTheory.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWComplexes.Bundle01
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle08
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle07
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle04
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle12
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# `TopologyByExample.Theorems.AlgebraicTopology.Bundle02`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BinaryHomology
section _Consolidated_001

/-!
# Singular homology of sums and retracts

Mayer–Vietoris for disjoint open sets computes the singular homology of a sum.
The homology of a retract is a direct summand in every degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology CategoryTheory Function

universe u

namespace TopologyByExample.CWComplexes

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Singular homology splits over a disjoint sum. -/
noncomputable def sumHomologyEquiv (R : Type) [CommRing R]
    (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ) :
    (SingularHomology R X n × SingularHomology R Y n) ≃ₗ[R]
      SingularHomology R (X ⊕ Y) n := by
  let U := range (Sum.inl : X → X ⊕ Y)
  let V := range (Sum.inr : Y → X ⊕ Y)
  have hU : IsOpen U := isClopen_range_inl.2
  have hV : IsOpen V := isClopen_range_inr.2
  have hUV : U ∪ V = univ := eq_univ_of_forall (Sum.rec
    (fun x ↦ Or.inl ⟨x,rfl⟩) (fun y ↦ Or.inr ⟨y,rfl⟩))
  have : IsEmpty (U ∩ V : Set (X ⊕ Y)) := by
    constructor
    rintro ⟨_,⟨x,rfl⟩,⟨y,he⟩⟩
    cases he
  have hbij : Bijective (mayerVietorisOut R U V n) := by
    constructor
    · intro p q hpq
      have h0 : mayerVietorisOut R U V n (p - q) = 0 := by rw [map_sub,hpq,sub_self]
      obtain ⟨c,hc⟩ := (mayerVietoris_exact_mid R hU hV hUV n _).mp h0
      have : Subsingleton (SingularHomology R (U ∩ V : Set (X ⊕ Y)) n) :=
        isEmpty_singularHomology_subsingleton R n
      rw [Subsingleton.elim c 0, map_zero] at hc
      exact sub_eq_zero.mp hc.symm
    · cases n with
      | zero => exact mayerVietoris_surjective_zero R hU hV hUV
      | succ n =>
        intro z
        have : Subsingleton (SingularHomology R (U ∩ V : Set (X ⊕ Y)) n) :=
          isEmpty_singularHomology_subsingleton R n
        exact (mayerVietoris_exact_right R hU hV hUV n z).mp (Subsingleton.elim _ _)
  let e : X ≃ₜ U := IsClosedEmbedding.inl.isEmbedding.toHomeomorph
  let f : Y ≃ₜ V := IsClosedEmbedding.inr.isEmbedding.toHomeomorph
  exact ((Homeomorph.singularHomologyEquiv R e n).prodCongr
    (Homeomorph.singularHomologyEquiv R f n)).trans (LinearEquiv.ofBijective _ hbij)

private theorem sub_prod_iff {A B : Type*} [Zero A] [Zero B] :
    Subsingleton (A × B) ↔ Subsingleton A ∧ Subsingleton B := by
  constructor
  · intro h
    exact ⟨⟨fun a b ↦ congrArg Prod.fst (h.elim (a,(0 : B)) (b,0))⟩,
      ⟨fun a b ↦ congrArg Prod.snd (h.elim ((0 : A),a) (0,b))⟩⟩
  · rintro ⟨ha,hb⟩
    infer_instance

private theorem sub_sum_iff (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R (X ⊕ Y) n) ↔
      Subsingleton (SingularHomology R X n) ∧ Subsingleton (SingularHomology R Y n) :=
  (sumHomologyEquiv R X Y n).toEquiv.symm.subsingleton_congr.trans sub_prod_iff

private theorem fg_sum_iff (R : Type) [CommRing R] (n : ℕ) :
    Module.Finite R (SingularHomology R (X ⊕ Y) n) ↔
      Module.Finite R (SingularHomology R X n) ∧ Module.Finite R (SingularHomology R Y n) := by
  let e := sumHomologyEquiv R X Y n
  constructor
  · intro h
    have := Module.Finite.equiv e.symm
    exact ⟨Module.Finite.of_surjective
        (LinearMap.fst R (SingularHomology R X n) (SingularHomology R Y n))
        (fun x ↦ ⟨(x,0),rfl⟩),
      Module.Finite.of_surjective
        (LinearMap.snd R (SingularHomology R X n) (SingularHomology R Y n))
        (fun y ↦ ⟨(0,y),rfl⟩)⟩
  · rintro ⟨ha,hb⟩
    exact Module.Finite.equiv e

/-- Triviality of first homology is preserved and reflected by disjoint sums. -/
theorem sum_trivialFirstHomology_iff :
    TrivialFirstHomologySpace (X ⊕ Y) ↔
      TrivialFirstHomologySpace X ∧ TrivialFirstHomologySpace Y :=
  ⟨fun h ↦ ⟨⟨((sub_sum_iff ℤ 1).mp h.out).1⟩,⟨((sub_sum_iff ℤ 1).mp h.out).2⟩⟩,
    fun h ↦ ⟨(sub_sum_iff ℤ 1).mpr ⟨h.1.out,h.2.out⟩⟩⟩

/-- Torsion-free homology is preserved and reflected by disjoint sums. -/
theorem sum_torsionFreeHomology_iff :
    TorsionFreeHomologySpace (X ⊕ Y) ↔
      TorsionFreeHomologySpace X ∧ TorsionFreeHomologySpace Y := by
  constructor
  · intro h
    have ht (n) (x : SingularHomology ℤ X n × SingularHomology ℤ Y n)
        (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 := by
      let e := sumHomologyEquiv ℤ X Y n
      apply e.injective
      rw [map_zero]
      exact h.out n _ k hk (by rw [← map_nsmul,hx,map_zero])
    exact ⟨⟨fun n x k hk hx ↦ congrArg Prod.fst (ht n (x,0) k hk (by simp [hx]))⟩,
      ⟨fun n y k hk hy ↦ congrArg Prod.snd (ht n (0,y) k hk (by simp [hy]))⟩⟩
  · rintro ⟨hX,hY⟩
    refine ⟨fun n x k hk hx ↦ ?_⟩
    let e := (sumHomologyEquiv ℤ X Y n).symm
    have he : k • e x = 0 := by rw [← map_nsmul,hx,map_zero]
    apply e.injective
    rw [map_zero]
    exact Prod.ext (hX.out n _ k hk (congrArg Prod.fst he))
      (hY.out n _ k hk (congrArg Prod.snd he))

/-- Finite generation of total homology is preserved and reflected by disjoint sums. -/
theorem sum_finitelyGeneratedHomology_iff :
    FinitelyGeneratedHomologySpace (X ⊕ Y) ↔
      FinitelyGeneratedHomologySpace X ∧ FinitelyGeneratedHomologySpace Y := by
  constructor
  · intro h
    obtain ⟨N,hN⟩ := h.bounded
    exact ⟨⟨⟨N,fun n hn ↦ ((sub_sum_iff ℤ n).mp (hN n hn)).1⟩,
      fun n ↦ ((fg_sum_iff ℤ n).mp (h.fg n)).1⟩,
      ⟨⟨N,fun n hn ↦ ((sub_sum_iff ℤ n).mp (hN n hn)).2⟩,
      fun n ↦ ((fg_sum_iff ℤ n).mp (h.fg n)).2⟩⟩
  · rintro ⟨hX,hY⟩
    obtain ⟨N,hN⟩ := hX.bounded
    obtain ⟨M,hM⟩ := hY.bounded
    exact ⟨⟨max N M, fun n hn ↦ (sub_sum_iff ℤ n).mpr
      ⟨hN _ (le_trans (le_max_left ..) hn),hM _ (le_trans (le_max_right ..) hn)⟩⟩,
      fun n ↦ (fg_sum_iff ℤ n).mpr ⟨hX.fg n,hY.fg n⟩⟩


private noncomputable def chi (X : Type u) [TopologicalSpace X] (N : ℕ) :=
  ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ)

private theorem chi_sum (N : ℕ) (hx : ∀ n, Module.Finite ℚ (SingularHomology ℚ X n))
    (hy : ∀ n, Module.Finite ℚ (SingularHomology ℚ Y n)) :
    chi (X ⊕ Y) N = chi X N + chi Y N := by
  unfold chi
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun n _ ↦ ?_
  have := hx n
  have := hy n
  rw [← (sumHomologyEquiv ℚ X Y n).finrank_eq, Module.finrank_prod, Nat.cast_add, mul_add]

private theorem chi_eventually (h : EulerCharacteristicZeroSpace X) :
    ∀ᶠ N in Filter.atTop, (∀ n, N ≤ n → Subsingleton (SingularHomology ℚ X n)) ∧
      (∀ n, Module.Finite ℚ (SingularHomology ℚ X n)) ∧ chi X N = 0 := by
  obtain ⟨M,hM,hf,he⟩ := h.out
  filter_upwards [Filter.eventually_ge_atTop M] with N hN
  refine ⟨fun n hn ↦ hM n (hN.trans hn),hf,?_⟩
  unfold chi
  rw [← Finset.sum_subset (Finset.range_mono hN) ?_]
  · exact he
  · intro i _ hi
    have := hM i (le_of_not_gt (mt Finset.mem_range.mpr hi))
    simp [Module.finrank_zero_of_subsingleton]

/-- Vanishing Euler characteristic passes to the sum of two spaces. -/
theorem sum_eulerZero (hX : EulerCharacteristicZeroSpace X) (hY : EulerCharacteristicZeroSpace Y) :
    EulerCharacteristicZeroSpace (X ⊕ Y) := by
  obtain ⟨N,⟨hx,hfx,ex⟩,hy,hfy,ey⟩ := ((chi_eventually hX).and (chi_eventually hY)).exists
  refine ⟨N,fun n hn ↦ (sub_sum_iff ℚ n).mpr ⟨hx n hn,hy n hn⟩,
    fun n ↦ (fg_sum_iff ℚ n).mpr ⟨hfx n,hfy n⟩,?_⟩
  change chi (X ⊕ Y) N = 0
  rw [chi_sum N hfx hfy, ex, ey, add_zero]

/-- A summand of vanishing Euler characteristic can be removed without changing vanishing. -/
theorem sum_eulerZero_left (h : EulerCharacteristicZeroSpace (X ⊕ Y))
    (hY : EulerCharacteristicZeroSpace Y) : EulerCharacteristicZeroSpace X := by
  obtain ⟨N,⟨hs,hfs,es⟩,_,hfy,ey⟩ := ((chi_eventually h).and (chi_eventually hY)).exists
  have hfx (n) := ((fg_sum_iff ℚ n).mp (hfs n)).1
  rw [chi_sum N hfx hfy, ey, add_zero] at es
  exact ⟨N,fun n hn ↦ ((sub_sum_iff ℚ n).mp (hs n hn)).1,hfx,es⟩

/-- The same cancellation with the left summand removed. -/
theorem sum_eulerZero_right (h : EulerCharacteristicZeroSpace (X ⊕ Y))
    (hX : EulerCharacteristicZeroSpace X) : EulerCharacteristicZeroSpace Y := by
  obtain ⟨N,⟨hs,hfs,es⟩,_,hfx,ex⟩ := ((chi_eventually h).and (chi_eventually hX)).exists
  have hfy (n) := ((fg_sum_iff ℚ n).mp (hfs n)).2
  rw [chi_sum N hfx hfy, ex, zero_add] at es
  exact ⟨N,fun n hn ↦ ((sub_sum_iff ℚ n).mp (hs n hn)).2,hfy,es⟩


private theorem split_linear (R : Type) [CommRing R] (i : C(X, Y)) (r : C(Y, X))
    (h : LeftInverse r i) (n : ℕ) :
    LeftInverse (singularHomologyMap R r n).hom (singularHomologyMap R i n).hom := by
  intro x
  have he : r.comp i = ContinuousMap.id X := ContinuousMap.ext h
  have hf := singularHomologyMap_comp R r i n
  rw [he, singularHomologyMap_id] at hf
  change (singularHomologyMap R i n ≫ singularHomologyMap R r n) x = x
  rw [← hf]
  rfl

private theorem sub_of_retract (R : Type) [CommRing R] (i : C(X, Y)) (r : C(Y, X))
    (h : LeftInverse r i) (n : ℕ) (hs : Subsingleton (SingularHomology R Y n)) :
    Subsingleton (SingularHomology R X n) :=
  (split_linear R i r h n).injective.subsingleton

private theorem retract_fg (i : C(X, Y)) (r : C(Y, X)) (h : LeftInverse r i)
    (hf : FinitelyGeneratedHomologySpace Y) : FinitelyGeneratedHomologySpace X := by
  obtain ⟨N,hN⟩ := hf.bounded
  refine ⟨⟨N,fun n hn ↦ sub_of_retract ℤ i r h n (hN n hn)⟩, fun n ↦ ?_⟩
  have := hf.fg n
  exact Module.Finite.of_surjective _ (split_linear ℤ i r h n).surjective

private theorem retract_tf (i : C(X, Y)) (r : C(Y, X)) (h : LeftInverse r i)
    (ht : TorsionFreeHomologySpace Y) : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  apply (split_linear ℤ i r h n).injective
  rw [map_zero]
  exact ht.out n _ k hk (by rw [← map_nsmul,hx,map_zero])

private theorem retract_trivial (i : C(X, Y)) (r : C(Y, X)) (h : LeftInverse r i)
    (ht : TrivialFirstHomologySpace Y) : TrivialFirstHomologySpace X :=
  ⟨sub_of_retract ℤ i r h 1 ht.out⟩

private theorem retract_acyclic (i : C(X, Y)) (r : C(Y, X)) (h : LeftInverse r i)
    (ht : AcyclicSpace Y) : AcyclicSpace X := by
  have := ht.pathConnected
  exact ⟨h.surjective.pathConnectedSpace r.continuous,
    fun n hn ↦ sub_of_retract ℤ i r h n (ht.vanish n hn)⟩

private theorem retract_rat (i : C(X, Y)) (r : C(Y, X)) (h : LeftInverse r i)
    (ht : RationallyAcyclicSpace Y) : RationallyAcyclicSpace X := by
  have := ht.pathConnected
  exact ⟨h.surjective.pathConnectedSpace r.continuous,
    fun n hn ↦ sub_of_retract ℚ i r h n (ht.vanish n hn)⟩

private theorem product_reflect {P : (X : Type u) → [TopologicalSpace X] → Prop}
    [Nonempty X] [Nonempty Y]
    (h : ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
      (i : C(A, B)) (r : C(B, A)), LeftInverse r i → P B → P A) :
    (P (X × Y) → P X) ∧ (P (X × Y) → P Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨h ⟨fun a ↦ (a,y),continuous_id.prodMk continuous_const⟩
      ContinuousMap.fst (fun _ ↦ rfl),
    h ⟨fun b ↦ (x,b),continuous_const.prodMk continuous_id⟩
      ContinuousMap.snd (fun _ ↦ rfl)⟩


/-- Nonempty products reflect finite generation of total homology. -/
theorem prod_finitelyGeneratedHomology_reflect [Nonempty X] [Nonempty Y] :
    (FinitelyGeneratedHomologySpace (X × Y) → FinitelyGeneratedHomologySpace X) ∧
    (FinitelyGeneratedHomologySpace (X × Y) → FinitelyGeneratedHomologySpace Y) :=
  product_reflect (P := FinitelyGeneratedHomologySpace) retract_fg

/-- Countable powers reflect finite generation of total homology. -/
theorem piNat_finitelyGeneratedHomology_reflect :
    FinitelyGeneratedHomologySpace (ℕ → X) → FinitelyGeneratedHomologySpace X :=
  retract_fg ⟨fun a _ ↦ a, continuous_pi fun _ ↦ continuous_id⟩
    ⟨fun z ↦ z 0, continuous_apply 0⟩ (fun _ ↦ rfl)

/-- Nonempty products reflect torsion-free homology. -/
theorem prod_torsionFreeHomology_reflect [Nonempty X] [Nonempty Y] :
    (TorsionFreeHomologySpace (X × Y) → TorsionFreeHomologySpace X) ∧
    (TorsionFreeHomologySpace (X × Y) → TorsionFreeHomologySpace Y) :=
  product_reflect (P := TorsionFreeHomologySpace) retract_tf

/-- Countable powers reflect torsion-free homology. -/
theorem piNat_torsionFreeHomology_reflect :
    TorsionFreeHomologySpace (ℕ → X) → TorsionFreeHomologySpace X :=
  retract_tf ⟨fun a _ ↦ a, continuous_pi fun _ ↦ continuous_id⟩
    ⟨fun z ↦ z 0, continuous_apply 0⟩ (fun _ ↦ rfl)

/-- Nonempty products reflect vanishing of first homology. -/
theorem prod_trivialFirstHomology_reflect [Nonempty X] [Nonempty Y] :
    (TrivialFirstHomologySpace (X × Y) → TrivialFirstHomologySpace X) ∧
    (TrivialFirstHomologySpace (X × Y) → TrivialFirstHomologySpace Y) :=
  product_reflect (P := TrivialFirstHomologySpace) retract_trivial

/-- Countable powers reflect vanishing of first homology. -/
theorem piNat_trivialFirstHomology_reflect :
    TrivialFirstHomologySpace (ℕ → X) → TrivialFirstHomologySpace X :=
  retract_trivial ⟨fun a _ ↦ a, continuous_pi fun _ ↦ continuous_id⟩
    ⟨fun z ↦ z 0, continuous_apply 0⟩ (fun _ ↦ rfl)

/-- Nonempty products reflect acyclicity. -/
theorem prod_acyclic_reflect [Nonempty X] [Nonempty Y] :
    (AcyclicSpace (X × Y) → AcyclicSpace X) ∧
    (AcyclicSpace (X × Y) → AcyclicSpace Y) :=
  product_reflect (P := AcyclicSpace) retract_acyclic

/-- Countable powers reflect acyclicity. -/
theorem piNat_acyclic_reflect :
    AcyclicSpace (ℕ → X) → AcyclicSpace X :=
  retract_acyclic ⟨fun a _ ↦ a, continuous_pi fun _ ↦ continuous_id⟩
    ⟨fun z ↦ z 0, continuous_apply 0⟩ (fun _ ↦ rfl)

/-- Nonempty products reflect rational acyclicity. -/
theorem prod_rationallyAcyclic_reflect [Nonempty X] [Nonempty Y] :
    (RationallyAcyclicSpace (X × Y) → RationallyAcyclicSpace X) ∧
    (RationallyAcyclicSpace (X × Y) → RationallyAcyclicSpace Y) :=
  product_reflect (P := RationallyAcyclicSpace) retract_rat

/-- Countable powers reflect rational acyclicity. -/
theorem piNat_rationallyAcyclic_reflect :
    RationallyAcyclicSpace (ℕ → X) → RationallyAcyclicSpace X :=
  retract_rat ⟨fun a _ ↦ a, continuous_pi fun _ ↦ continuous_id⟩
    ⟨fun z ↦ z 0, continuous_apply 0⟩ (fun _ ↦ rfl)


private theorem piNat_path_of_zero (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R (ℕ → X) 0)) : PathPreconnectedSpace X := by
  classical
  have : Finite (ZerothHomotopy (ℕ → X)) :=
    (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp R (ℕ → X)))).resolve_left
        (not_subsingleton R)
  refine ⟨fun a b ↦ ?_⟩
  let f (n : ℕ) (i : ℕ) := if i = n then a else b
  obtain ⟨n,m,hne,he⟩ := Finite.exists_ne_map_eq_of_infinite
    (fun n ↦ ZerothHomotopy.mk (f n))
  have hnm : Joined (f n) (f m) := Quotient.exact he
  simpa [f,hne] using hnm.map (continuous_apply n)

/-- Finite generation of homology in a countable power forces all points
of the factor to be joined by paths. -/
theorem piNat_fgHomology_path (h : FinitelyGeneratedHomologySpace (ℕ → X)) :
    PathPreconnectedSpace X :=
  piNat_path_of_zero ℤ (h.fg 0)

/-- Vanishing Euler characteristic in a countable power forces all points
of the factor to be joined by paths. -/
theorem piNat_euler_path (h : EulerCharacteristicZeroSpace (ℕ → X)) :
    PathPreconnectedSpace X := by
  obtain ⟨_,_,hf,_⟩ := h.out
  exact piNat_path_of_zero ℚ (hf 0)

end TopologyByExample.CWComplexes

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClosedSineCurveHomology
section _Consolidated_002

/-!
# Homology and local path-connectedness of the closed topologist's sine curve

This file proves four properties of the closed topologist's sine curve
`TopologyByExample.ClosedTopologistsSineCurve`:

* it does not have open path components (`closedSineCurve_not_openPathComponents`);
* it has finitely generated total homology (`closedSineCurve_finitelyGeneratedHomologySpace`);
* it has torsion-free homology (`closedSineCurve_torsionFreeHomologySpace`);
* it has trivial first homology (`closedSineCurve_trivialFirstHomologySpace`).

The homology results follow from a general lemma: a continuous map `f : C(X, Y)` that induces a
bijection on singular `n`-simplices for every `n` induces a linear equivalence on singular homology
in every degree (`singularHomologyEquivOfBijectiveComp`). Applying this to the natural bijection
from `(0, 1] ⊕ [-1, 1]` onto `ClosedTopologistsSineCurve` (whose path components are the graph and
the limit segment, both contractible) transfers the homology properties from the disjoint sum of
two contractible spaces.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory
open Convexity

namespace TopologyByExample.SatW1SineCurve

universe u

/-! ### Open path components -/

/-- The closed topologist's sine curve does not have open path components: every neighbourhood of
the origin meets the graph, which lies in a different path component. -/
theorem closedSineCurve_not_openPathComponents :
    ¬LocalHomotopy.OpenPathComponents ClosedTopologistsSineCurve := by
  intro h
  have hopen : IsOpen (pathComponent ClosedTopologistsSineCurve.origin) :=
    (LocalHomotopy.paths_iff.1 h) ClosedTopologistsSineCurve.origin
  have hs : pathComponent ClosedTopologistsSineCurve.origin ∈
      𝓝 ClosedTopologistsSineCurve.origin :=
    hopen.mem_nhds (mem_pathComponent_self _)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hs
  obtain ⟨x₀, hx₀, hsin₀⟩ :=
    SineCurves.exists_mem_Ioc_sin_inv_eq (y := 0) (by norm_num) (lt_min (half_pos hε) one_pos)
  have hx₀1 : x₀ ≤ 1 := hx₀.2.trans (min_le_right _ _)
  let q : ClosedTopologistsSineCurve :=
    ⟨(x₀, Real.sin x₀⁻¹), Or.inl (SineCurves.mk_mem_graph ⟨hx₀.1, hx₀1⟩)⟩
  have hq : q ∈ pathComponent ClosedTopologistsSineCurve.origin := by
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq]
    change max (dist x₀ 0) (dist (Real.sin x₀⁻¹) 0) < ε
    rw [hsin₀, dist_self, Real.dist_eq, sub_zero, abs_of_pos hx₀.1, max_eq_left hx₀.1.le]
    exact hx₀.2.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε))
  have hjoined : Joined ClosedTopologistsSineCurve.origin q := hq
  have hiff := (ClosedTopologistsSineCurve.joined_iff ClosedTopologistsSineCurve.origin q).1 hjoined
  have hq0 : (q : ℝ × ℝ).1 = 0 := hiff.1 rfl
  exact hx₀.1.ne' hq0

/-! ### Maps bijective on singular simplices -/

/-- A continuous map `f : C(X, Y)` such that postcomposition `σ ↦ f.comp σ` is bijective on
singular `n`-simplices for every `n` induces a linear equivalence on singular homology in every
degree. -/
def singularHomologyEquivOfBijectiveComp (R : Type) [CommRing R]
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y))
    (hbij : ∀ n : ℕ, Bijective (fun s : C(StdSimplex ℝ (Fin (n + 1)), X) ↦ f.comp s))
    (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R Y n := by
  have hchainBij : ∀ k : ℕ, Bijective (concreteMapChain R f k) := fun k ↦
    ⟨Finsupp.mapDomain_injective (hbij k).1, Finsupp.mapDomain_surjective (hbij k).2⟩
  let isoChain : concreteSingularChainComplex R X ≅ concreteSingularChainComplex R Y :=
    HomologicalComplex.Hom.isoOfComponents
      (fun k ↦ (LinearEquiv.ofBijective (concreteMapChain R f k) (hchainBij k)).toModuleIso)
      (fun i j hij ↦ by
        change j + 1 = i at hij
        subst hij
        rw [concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ]
        apply ModuleCat.hom_ext
        exact concreteBoundary_comp_mapChain R f j)
  let isoH : SingularHomology R X n ≅ SingularHomology R Y n :=
    (singularHomologyIsoConcrete R X n) ≪≫
      HomologicalComplex.homologyMapIso isoChain n ≪≫
      (singularHomologyIsoConcrete R Y n).symm
  exact isoH.toLinearEquiv

/-! ### Homology of contractible spaces and of the closed sine curve -/

private theorem contractible_finitelyGeneratedHomologySpace
    {X : Type u} [TopologicalSpace X] [ContractibleSpace X] :
    FinitelyGeneratedHomologySpace X := by
  refine ⟨⟨1, fun n hn ↦ contractible_singularHomology_subsingleton ℤ hn⟩, fun n ↦ ?_⟩
  cases n with
  | zero => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ).symm
  | succ m =>
    have : Subsingleton (SingularHomology ℤ X (m + 1)) :=
      contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
    exact Module.Finite.of_finite

private theorem contractible_torsionFreeHomologySpace
    {X : Type u} [TopologicalSpace X] [ContractibleSpace X] :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := pathConnectedSingularHomologyZeroEquiv ℤ (X := X)
    apply e.injective
    rw [map_zero]
    have hke : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [nsmul_eq_mul] at hke
    exact (mul_eq_zero.1 hke).resolve_left (Nat.cast_ne_zero.2 hk)
  | succ m =>
    have : Subsingleton (SingularHomology ℤ X (m + 1)) :=
      contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
    exact Subsingleton.elim x 0

private theorem contractible_trivialFirstHomologySpace
    {X : Type u} [TopologicalSpace X] [ContractibleSpace X] :
    TrivialFirstHomologySpace X :=
  ⟨contractible_singularHomology_subsingleton ℤ le_rfl⟩

/-- The continuous bijection from `(0, 1] ⊕ [-1, 1]` onto the closed topologist's sine curve,
sending the first summand to the graph and the second to the limit segment. -/
private def sumToClosedSineCurve :
    C(Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1, ClosedTopologistsSineCurve) where
  toFun := Sum.elim
    (fun x ↦ ⟨(x.val, Real.sin x.val⁻¹), Or.inl (SineCurves.mk_mem_graph x.property)⟩)
    (fun y ↦ ⟨(0, y.val), Or.inr ⟨rfl, y.property⟩⟩)
  continuous_toFun := by
    refine continuous_sum_dom.2 ⟨?_, ?_⟩
    · refine Continuous.subtype_mk ?_ _
      exact (SineCurves.continuousOn_graphMap.mono Ioc_subset_Ioi_self).comp_continuous
        continuous_subtypeVal fun x ↦ x.property
    · exact (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

private theorem sumToClosedSineCurve_injective : Function.Injective sumToClosedSineCurve := by
  rintro (⟨x₁, hx₁⟩ | ⟨y₁, hy₁⟩) (⟨x₂, hx₂⟩ | ⟨y₂, hy₂⟩) h
  · have hx : x₁ = x₂ := congrArg (fun p : ClosedTopologistsSineCurve ↦ (p : ℝ × ℝ).1) h
    exact congrArg Sum.inl (Subtype.ext hx)
  · have hx : x₁ = 0 := congrArg (fun p : ClosedTopologistsSineCurve ↦ (p : ℝ × ℝ).1) h
    exact absurd hx hx₁.1.ne'
  · have hx : (0 : ℝ) = x₂ := congrArg (fun p : ClosedTopologistsSineCurve ↦ (p : ℝ × ℝ).1) h
    exact absurd hx.symm hx₂.1.ne'
  · have hy : y₁ = y₂ := congrArg (fun p : ClosedTopologistsSineCurve ↦ (p : ℝ × ℝ).2) h
    exact congrArg Sum.inr (Subtype.ext hy)

private theorem sumToClosedSineCurve_bijective_comp (n : ℕ) :
    Bijective (fun s : C(StdSimplex ℝ (Fin (n + 1)), Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1) ↦
      sumToClosedSineCurve.comp s) := by
  refine ⟨fun s₁ s₂ h ↦ ContinuousMap.ext fun t ↦
      sumToClosedSineCurve_injective (ContinuousMap.congr_fun h t), fun σ ↦ ?_⟩
  let v₀ : StdSimplex ℝ (Fin (n + 1)) := StdSimplex.single 0
  have hjoined : ∀ t : StdSimplex ℝ (Fin (n + 1)), Joined (σ v₀) (σ t) := fun t ↦
    (PathConnectedSpace.joined v₀ t).map σ.continuous
  have hiff : ∀ t, (σ t : ℝ × ℝ).1 = 0 ↔ (σ v₀ : ℝ × ℝ).1 = 0 := fun t ↦
    ((ClosedTopologistsSineCurve.joined_iff (σ v₀) (σ t)).1 (hjoined t)).symm
  by_cases h0 : (σ v₀ : ℝ × ℝ).1 = 0
  · have hmem : ∀ t, (σ t : ℝ × ℝ).2 ∈ Icc (-1 : ℝ) 1 := fun t ↦ by
      have ht0 : (σ t : ℝ × ℝ).1 = 0 := (hiff t).2 h0
      rcases (σ t).property with hgr | ⟨-, hy⟩
      · exact absurd ht0 (SineCurves.of_mem_graph hgr).1.1.ne'
      · exact hy
    refine ⟨⟨fun t ↦ Sum.inr ⟨(σ t : ℝ × ℝ).2, hmem t⟩,
      continuous_inr.comp
        ((continuous_snd.comp (continuous_subtypeVal.comp σ.continuous)).subtype_mk hmem)⟩, ?_⟩
    ext t
    · exact ((hiff t).2 h0).symm
    · rfl
  · have hgr : ∀ t, (σ t : ℝ × ℝ) ∈ SineCurves.graph := fun t ↦ by
      have htne : (σ t : ℝ × ℝ).1 ≠ 0 := fun ht0 ↦ h0 ((hiff t).1 ht0)
      have htpos : 0 < (σ t : ℝ × ℝ).1 :=
        (ClosedTopologistsSineCurve.fst_nonneg (σ t).property).lt_of_ne' htne
      exact ClosedTopologistsSineCurve.mem_graph_of_pos (σ t).property htpos
    have hmem : ∀ t, (σ t : ℝ × ℝ).1 ∈ Ioc (0 : ℝ) 1 := fun t ↦
      (SineCurves.of_mem_graph (hgr t)).1
    refine ⟨⟨fun t ↦ Sum.inl ⟨(σ t : ℝ × ℝ).1, hmem t⟩,
      continuous_inl.comp
        ((continuous_fst.comp (continuous_subtypeVal.comp σ.continuous)).subtype_mk hmem)⟩, ?_⟩
    ext t
    · rfl
    · exact (SineCurves.of_mem_graph (hgr t)).2.symm

/-- Linear equivalence between the singular homology of `(0, 1] ⊕ [-1, 1]` and that of the closed
topologist's sine curve in every degree. -/
private def closedSineCurveHomologyEquiv (n : ℕ) :
    SingularHomology ℤ (Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1) n ≃ₗ[ℤ]
      SingularHomology ℤ ClosedTopologistsSineCurve n :=
  singularHomologyEquivOfBijectiveComp ℤ sumToClosedSineCurve
    sumToClosedSineCurve_bijective_comp n

private theorem instContractible_Ioc : ContractibleSpace (Ioc (0 : ℝ) 1) :=
  (convex_Ioc (0 : ℝ) 1).contractibleSpace ⟨1, by norm_num⟩

private theorem instContractible_Icc : ContractibleSpace (Icc (-1 : ℝ) 1) :=
  (convex_Icc (-1 : ℝ) 1).contractibleSpace ⟨0, by norm_num⟩

/-- The closed topologist's sine curve has finitely generated total homology. -/
theorem closedSineCurve_finitelyGeneratedHomologySpace :
    FinitelyGeneratedHomologySpace ClosedTopologistsSineCurve := by
  have : ContractibleSpace (Ioc (0 : ℝ) 1) := instContractible_Ioc
  have : ContractibleSpace (Icc (-1 : ℝ) 1) := instContractible_Icc
  have hsum : FinitelyGeneratedHomologySpace (Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1) :=
    CWComplexes.sum_finitelyGeneratedHomology_iff.2
      ⟨contractible_finitelyGeneratedHomologySpace, contractible_finitelyGeneratedHomologySpace⟩
  obtain ⟨N, hN⟩ := hsum.bounded
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (closedSineCurveHomologyEquiv n).toEquiv.symm.subsingleton
  · have := hsum.fg n
    exact Module.Finite.equiv (closedSineCurveHomologyEquiv n)

/-- The closed topologist's sine curve has torsion-free homology. -/
theorem closedSineCurve_torsionFreeHomologySpace :
    TorsionFreeHomologySpace ClosedTopologistsSineCurve := by
  have : ContractibleSpace (Ioc (0 : ℝ) 1) := instContractible_Ioc
  have : ContractibleSpace (Icc (-1 : ℝ) 1) := instContractible_Icc
  have hsum : TorsionFreeHomologySpace (Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1) :=
    CWComplexes.sum_torsionFreeHomology_iff.2
      ⟨contractible_torsionFreeHomologySpace, contractible_torsionFreeHomologySpace⟩
  refine ⟨fun n x k hk hx ↦ ?_⟩
  let e := (closedSineCurveHomologyEquiv n).symm
  apply e.injective
  rw [map_zero]
  exact hsum.out n (e x) k hk (by rw [← map_nsmul, hx, map_zero])

/-- The closed topologist's sine curve has trivial first homology. -/
theorem closedSineCurve_trivialFirstHomologySpace :
    TrivialFirstHomologySpace ClosedTopologistsSineCurve := by
  have : ContractibleSpace (Ioc (0 : ℝ) 1) := instContractible_Ioc
  have : ContractibleSpace (Icc (-1 : ℝ) 1) := instContractible_Icc
  have hsum : TrivialFirstHomologySpace (Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1) :=
    CWComplexes.sum_trivialFirstHomology_iff.2
      ⟨contractible_trivialFirstHomologySpace, contractible_trivialFirstHomologySpace⟩
  have := hsum.out
  exact ⟨(closedSineCurveHomologyEquiv 1).toEquiv.symm.subsingleton⟩

end TopologyByExample.SatW1SineCurve

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.ConnectedClosedWedges
section _Consolidated_003

/-!
# Hereditary unicoherence of closed one-point unions

A closed two-piece cover with at most one common point cuts every connected
set into connected pieces. If both pieces are hereditarily unicoherent, so is
their union. These results apply to actual arc attachments, including the
degenerate starting dendrite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- Connected sets have connected traces on a closed cover meeting in at most one point. -/
theorem isPreconnected_inter_closed_piece {A B S : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hcover : A ∪ B = univ)
    (hAB : (A ∩ B).Subsingleton) (hS : IsPreconnected S) : IsPreconnected (S ∩ A) := by
  let : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  have hpre : IsPreconnected ((Subtype.val : S → X) ⁻¹' A) := by
    apply isPreconnected_left_of_closed_cover (hA.preimage continuous_subtypeVal)
      (hB.preimage continuous_subtypeVal)
    · rw [← preimage_union, hcover, preimage_univ]
    · apply Set.Subsingleton.isPreconnected
      intro x hx y hy
      exact Subtype.ext (hAB hx hy)
  have him := hpre.image Subtype.val continuous_subtypeVal.continuousOn
  simpa only [image_preimage_eq_inter_range, Subtype.range_val, inter_comm] using him

/-- A connected set meeting both pieces of a closed cover meets their intersection. -/
theorem nonempty_inter_closed_pieces {A B S : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hcover : A ∪ B = univ)
    (hS : IsPreconnected S) (hSA : (S ∩ A).Nonempty) (hSB : (S ∩ B).Nonempty) :
    (S ∩ (A ∩ B)).Nonempty :=
  isPreconnected_closed_iff.mp hS A B hA hB (by rw [hcover]; exact subset_univ S) hSA hSB

/-- Hereditary unicoherence can be used on subsets of the range of a closed embedding. -/
theorem isPreconnected_inter_in_closedEmbedding {Y : Type*} [TopologicalSpace Y]
    {f : Y → X} (hf : IsClosedEmbedding f) (hY : HereditarilyUnicoherentSpace Y)
    {S T : Set X} (hS : IsCompact S) (hSc : IsPreconnected S)
    (hT : IsCompact T) (hTc : IsPreconnected T)
    (hSf : S ⊆ range f) (hTf : T ⊆ range f) : IsPreconnected (S ∩ T) := by
  have hSpre : IsPreconnected (f ⁻¹' S) := hf.isInducing.isPreconnected_image.mp (by
    rwa [image_preimage_eq_of_subset hSf])
  have hTpre : IsPreconnected (f ⁻¹' T) := hf.isInducing.isPreconnected_image.mp (by
    rwa [image_preimage_eq_of_subset hTf])
  have hi := hY _ _ (hf.isCompact_preimage hS) hSpre (hf.isCompact_preimage hT) hTpre
  have him := hi.image f hf.continuous.continuousOn
  rw [← preimage_inter, image_preimage_eq_of_subset (inter_subset_left.trans hSf)] at him
  exact him

/-- Two closed hereditarily unicoherent pieces meeting in at most one point have HUC union. -/
theorem hereditarilyUnicoherentSpace_closed_cover {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hcover : A ∪ B = univ)
    (hAB : (A ∩ B).Subsingleton)
    (hAH : ∀ S T : Set X, IsCompact S → IsPreconnected S → IsCompact T →
      IsPreconnected T → S ⊆ A → T ⊆ A → IsPreconnected (S ∩ T))
    (hBH : ∀ S T : Set X, IsCompact S → IsPreconnected S → IsCompact T →
      IsPreconnected T → S ⊆ B → T ⊆ B → IsPreconnected (S ∩ T)) :
    HereditarilyUnicoherentSpace X := by
  intro S T hS hSc hT hTc
  have hSA := isPreconnected_inter_closed_piece hA hB hcover hAB hSc
  have hTA := isPreconnected_inter_closed_piece hA hB hcover hAB hTc
  have hcover' : B ∪ A = univ := by rwa [union_comm]
  have hBA : (B ∩ A).Subsingleton := by rwa [inter_comm]
  have hSB := isPreconnected_inter_closed_piece hB hA hcover' hBA hSc
  have hTB := isPreconnected_inter_closed_piece hB hA hcover' hBA hTc
  have hleft : IsPreconnected ((S ∩ T) ∩ A) := by
    have h := hAH _ _ (hS.inter_right hA) hSA (hT.inter_right hA) hTA
      inter_subset_right inter_subset_right
    convert h using 1
    ext x
    simp only [mem_inter_iff]
    tauto
  have hright : IsPreconnected ((S ∩ T) ∩ B) := by
    have h := hBH _ _ (hS.inter_right hB) hSB (hT.inter_right hB) hTB
      inter_subset_right inter_subset_right
    convert h using 1
    ext x
    simp only [mem_inter_iff]
    tauto
  have hunion : (S ∩ T) ∩ A ∪ (S ∩ T) ∩ B = S ∩ T := by
    rw [← inter_union_distrib_left, hcover, inter_univ]
  by_cases hleftne : ((S ∩ T) ∩ A).Nonempty
  · by_cases hrightne : ((S ∩ T) ∩ B).Nonempty
    · obtain ⟨u, hu, huA⟩ := hleftne
      obtain ⟨v, hv, hvB⟩ := hrightne
      obtain ⟨p, hpS, hpAB⟩ := nonempty_inter_closed_pieces hA hB hcover hSc
        ⟨u, hu.1, huA⟩ ⟨v, hv.1, hvB⟩
      obtain ⟨q, hqT, hqAB⟩ := nonempty_inter_closed_pieces hA hB hcover hTc
        ⟨u, hu.2, huA⟩ ⟨v, hv.2, hvB⟩
      have hpT : p ∈ T := hAB hpAB hqAB ▸ hqT
      rw [← hunion]
      exact hleft.union p ⟨⟨hpS, hpT⟩, hpAB.1⟩ ⟨⟨hpS, hpT⟩, hpAB.2⟩ hright
    · rw [not_nonempty_iff_eq_empty.mp hrightne, union_empty] at hunion
      exact hunion ▸ hleft
  · rw [not_nonempty_iff_eq_empty.mp hleftne, empty_union] at hunion
    exact hunion ▸ hright

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CozeroWedge
section _Consolidated_004

/-!
# Obstructions to cozero complements

A nontrivial hyperconnected summand can leave a nonempty open set invisible to
all potential cozero complements. On a cone a cozero set can be extended up each
spine and a complement projected back to the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

open WedgeAt in
private theorem wedge_failure [PerfectlyNormalSpace X] [PreirreducibleSpace Y] [Nontrivial Y]
    (x : X) (y : Y) (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set Y))
    (hi : ¬ HasIsolatedPoint X) (h : CozeroComplementedSpace (WedgeAt X Y x y)) : False := by
  have hu : IsCozero ({x}ᶜ : Set X) := by
    unfold IsCozero
    rw [compl_compl]
    exact isZeroSet_of_closed_perfectlyNormal hx
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_retractLeft)
  have hn : glue ∉ V := by
    intro hg
    apply hi
    refine ⟨x, ?_⟩
    have he : ({x} : Set X) = inl ⁻¹' V := by
      ext a
      constructor
      · rintro rfl
        simpa using hg
      · intro ha
        by_contra hax
        exact disjoint_left.mp hd (by simpa using hax) ha
    rw [he]
    exact hv.isOpen.preimage WedgeAt.continuous_inl
  obtain ⟨z, hz⟩ := exists_ne y
  have hop := isOpen_image_inr_of_notMem (x₀ := x) hy.isOpen_compl (by simp : y ∉ ({y}ᶜ : Set Y))
  obtain ⟨_, ⟨b, _, rfl⟩, hb⟩ := hc.inter_open_nonempty _ hop ⟨_, z, hz, rfl⟩
  have hb' : inr b ∈ V := hb.resolve_left (by simp)
  obtain ⟨f, hf, he⟩ := hv
  apply (Set.ext_iff.mp he _).mp _ hb'
  have hh := (PreirreducibleSpace.isPreirreducible_univ (X := Y)).image
    (f ∘ inr) (hf.comp WedgeAt.continuous_inr).continuousOn
  have eq := hh.subsingleton (mem_image_of_mem _ (mem_univ b)) (mem_image_of_mem _ (mem_univ y))
  simpa using eq.trans (by simpa using (Set.ext_iff.mp he _).mpr hn)

/-- An open punctured summand invisible to continuous real-valued functions obstructs
cozero complementation when the opposite basepoint is a non-isolated zero set. -/
theorem ClosedPointWedge.isolated_of_cozero [hx : HasClosedPoint X] [hy : HasClosedPoint Y]
    [PerfectlyNormalSpace X] [PreirreducibleSpace Y] [Nontrivial Y]
    (h : CozeroComplementedSpace (ClosedPointWedge X Y)) : HasIsolatedPoint X := by
  by_contra hi
  exact wedge_failure _ _ (isClosed_canonicalBasepoint hx) (isClosed_canonicalBasepoint hy) hi
    ((Homeomorph.cozeroComplementedSpace_iff equivWedgeAt).mp h)

namespace UniformCone

/-- A cozero complement on a cone projects to one on its base. -/
theorem cozero_base (h : CozeroComplementedSpace (UniformCone X)) :
    CozeroComplementedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := hu
  let g : UniformCone X → ℝ
    | none => 0
    | some p => min |f p.1| p.2.val
  have cg : Continuous g := by
    rw [continuous_def]
    intro S hs
    apply (isOpen_iff _).mpr
    refine ⟨hs.preimage (((hf.comp continuous_fst).abs).min
      (continuous_subtypeVal.comp continuous_snd)), ?_⟩
    intro hzero
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hs 0 hzero
    refine ⟨ε, hε, fun p hp ↦ hball ?_⟩
    change dist (min |f p.1| p.2.val) 0 < ε
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (le_min (abs_nonneg _) p.2.property.1.le)]
    exact (min_le_right _ _).trans_lt hp
  let W := {z | g z ≠ 0}
  have hw : IsCozero W := ⟨g, cg, by ext; simp [W]⟩
  have hi (p : X × ConeHeight) : of p ∈ W ↔ p.1 ∈ U := by
    have h0 : f p.1 = 0 ↔ p.1 ∉ U := Set.ext_iff.mp he p.1
    change min |f p.1| p.2.val ≠ 0 ↔ _
    constructor
    · intro hn
      by_contra hc
      apply hn
      rw [h0.mpr hc, abs_zero, min_eq_left p.2.property.1.le]
    · intro hp
      exact (lt_min (abs_pos.mpr (mt h0.mp (not_not.mpr hp))) p.2.property.1).ne'
  obtain ⟨V, hv, hd, hc⟩ := h.out _ hw
  have : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  refine ⟨_, CozeroComplementedSpace.projection (hv.preimage continuous_of), ?_,
    dense_iff_inter_open.mpr ?_⟩
  · apply disjoint_left.mpr
    rintro _ hx ⟨p, hp, rfl⟩
    exact disjoint_left.mp hd ((hi p).mpr hx) hp
  · rintro A ha ⟨x, hx⟩
    obtain ⟨_, ⟨p, hp, rfl⟩, he'⟩ := hc.inter_open_nonempty _
      (isOpen_image_of (ha.preimage (continuous_fst (Y := ConeHeight))))
      ⟨_, (x, ⟨1, zero_lt_one, le_rfl⟩), hx, rfl⟩
    exact ⟨p.1, hp, he'.imp (hi p).mp fun hp ↦ ⟨p, hp, rfl⟩⟩

end UniformCone

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.KannanFan
section _Consolidated_005

/-!
# An extra limit at the positive end of the Kannan–Rajagopalan–Hart space

Partition the nonnegative roots into sequences converging to an extra point.
The projection identifying the two limits gives a way to count all continuous
self-maps even though the new point fails the fourth α-property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.KannanFan

open Kannan.Space

/-- Add a second limit for each sequence of roots. -/
inductive Space
  | old (x : Kannan.Space)
  | tip

open Space

instance : Countable Space := by
  let f : Space → Option Kannan.Space
    | old x => some x
    | tip => none
  exact Function.Injective.countable (f := f) (by
    intro a b h
    cases a <;> cases b <;> simp_all [f])

instance : Nontrivial Space := ⟨old top, tip, by simp⟩

/-- The nth sequence of roots. -/
def ray (n k : ℕ) : Space := old (pt (Nat.pair n k) [])

private theorem ray_inj (n m i j : ℕ) (h : ray n i = ray m j) : n = m ∧ i = j := by
  simpa [ray, Nat.pair_eq_pair] using h

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (tip ∈ U → ∀ n, ∀ᶠ k in atTop, ray n k ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv :=
    ⟨hu.1.inter hv.1, fun h n ↦ (hu.2 h.1 n).and (hv.2 h.2 n)⟩
  isOpen_sUnion U hu := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).1
    intro h n
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    exact ((hu V hv).2 ht n).mono fun _ hm ↦ mem_sUnion.mpr ⟨_, hv, hm⟩

/-- The topology prescribes one tail on each ray at the new point. -/
theorem open_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (old ⁻¹' U) ∧ (tip ∈ U → ∀ n, ∀ᶠ k in atTop, ray n k ∈ U) := Iff.rfl

private theorem continuous_old : Continuous old :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

private theorem ray_tip (n : ℕ) : Tendsto (ray n) atTop (𝓝 tip) :=
  tendsto_nhds.mpr fun _ ho ht ↦ (open_iff.mp ho).2 ht n

private theorem ray_top (n : ℕ) : Tendsto (ray n) atTop (𝓝 (old top)) := by
  apply tendsto_nhds.mpr
  intro U hu ht
  have h : Tendsto (fun k ↦ (Nat.pair n k : ℤ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp (tendsto_atTop_mono (Nat.right_le_pair n) tendsto_id)
  exact (h.eventually ((Kannan.open_iff.mp (open_iff.mp hu).1).upper ht)).mono fun _ hk ↦ hk []

instance : T1Space Space := by
  constructor
  intro p
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  cases p with
  | tip => exact ⟨by rw [show old ⁻¹' {tip}ᶜ = univ by ext x; simp]; exact isOpen_univ, by simp⟩
  | old x =>
    constructor
    · rw [show old ⁻¹' {old x}ᶜ = {x}ᶜ by ext z; simp]
      exact isOpen_compl_singleton
    intro _ n
    have hf : ((ray n) ⁻¹' {old x}).Finite :=
      (finite_singleton _).preimage (fun _ _ _ _ e ↦ (ray_inj _ _ _ _ e).2)
    have h := hf.compl_mem_cofinite
    rw [Nat.cofinite_eq_atTop] at h
    exact h

/-- Collapse the additional limit onto the old positive end. -/
def project : Space → Kannan.Space
  | old x => x
  | tip => top

private theorem continuous_project : Continuous project := by
  apply continuous_def.mpr
  intro U hu
  refine open_iff.mpr ⟨hu, fun ht n ↦ ?_⟩
  have ho : IsOpen (old '' U) := by
    refine open_iff.mpr ⟨?_, by simp⟩
    rw [preimage_image_eq _ (show Function.Injective old from fun _ _ h ↦ old.inj h)]
    exact hu
  filter_upwards [(ray_top n) (ho.mem_nhds (mem_image_of_mem old
    (show top ∈ U from ht)))] with k hk
  obtain ⟨y, hy, e⟩ := hk
  change pt (Nat.pair n k) [] ∈ U
  exact (show y = pt (Nat.pair n k) [] from old.inj e) ▸ hy

private theorem constant_lift {f : Kannan.Space → Space} (hf : Continuous f)
    {t : Kannan.Space} (ht : ∀ z, project (f z) = t) (x : Kannan.Space) : f x = f top := by
  let S := f ⁻¹' {tip}
  have hS : IsClopen S := by
    have he : S = f ⁻¹' {old t}ᶜ := by
      ext y
      have h := ht y
      cases e : f y <;> simp_all [S, project]
    exact ⟨isClosed_singleton.preimage hf, he.symm ▸ (isOpen_compl_singleton.preimage hf)⟩
  have h : f x = tip ↔ f top = tip := by
    change x ∈ S ↔ top ∈ S
    rcases preconnectedSpace_iff_clopen.mp Kannan.connected S hS with h | h <;> simp [h]
  have hx := ht x
  have hy := ht top
  cases ex : f x <;> cases ey : f top <;> simp_all [project]

/-- The projection of a self-map on the old subspace and its values at the two
limits determine it everywhere. -/
theorem countableMaps : CountableEndomorphisms Space := by
  have : Countable C(Kannan.Space, Kannan.Space) := CountableEndomorphisms.out
  let restrict : C(Space, Space) → C(Kannan.Space, Kannan.Space) := fun f ↦
    ⟨project ∘ f ∘ old, continuous_project.comp (f.continuous.comp continuous_old)⟩
  refine ⟨Function.Injective.countable (f := fun f ↦ (restrict f, f (old top), f tip)) ?_⟩
  intro f g he
  obtain ⟨he, ht, hp⟩ := Prod.mk.inj he |>.imp_right Prod.mk.inj
  ext x
  cases x with
  | tip => exact hp
  | old x =>
    rcases Kannan.rigid (restrict f) (restrict f).continuous with h | ⟨t, h⟩
    · by_cases hx : x = top
      · exact hx.symm ▸ ht
      have hf : project (f (old x)) = x := congrFun h x
      have hg : project (g (old x)) = x := DFunLike.congr_fun he.symm x |>.trans hf
      cases ef : f (old x) <;> cases eg : g (old x) <;> simp_all [project]
    · exact (constant_lift (f.continuous.comp continuous_old) h x).trans (ht.trans
        (constant_lift (g.continuous.comp continuous_old)
          (fun y ↦ (DFunLike.congr_fun he.symm y).trans (h y)) x).symm)

/-- A diagonal choosing one root per ray can be excluded at the extra point. -/
theorem not_alphaFour : ¬ Alpha.Space .four Space := by
  apply Alpha.not_four_of_fan tip ray ray_inj ray_tip
  intro d
  let U := (insert (old top) (range (fun n ↦ ray n (d n))))ᶜ
  have hu : IsOpen U := by
    apply open_iff.mpr
    constructor
    · apply Kannan.open_iff.mpr
      constructor
      · intro i x _
        exact Eventually.of_forall fun a ↦ by simp [U, ray]
      · intro i _ x _ _ s
        apply Eventually.of_forall
        intro b y hy
        have h : y ≠ [] := fun e ↦ by simpa [e] using hy.length_le
        simp [U, ray, Ne.symm h]
      · intro _
        filter_upwards [eventually_lt_atBot (0 : ℤ)] with i hi x
        simp [U, ray]
        grind
      · simp [U]
    intro _ n
    filter_upwards [eventually_gt_atTop (d n)] with k hk
    rintro (he | ⟨m, he⟩)
    · cases he
    obtain ⟨rfl, rfl⟩ := ray_inj _ _ _ _ he
    exact hk.false
  exact ⟨U, hu.mem_nhds (by simp [U, ray]), fun n h ↦ h (.inr ⟨n, rfl⟩)⟩

/-- Intersecting a ray compactified by its two limits separately leaves a
noncompact set. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  have hsat (A : Set Space) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hc := h.isCompact_inter _ _ (ray_tip 0).isCompact_insert_range (hsat _)
    (ray_top 0).isCompact_insert_range (hsat _)
  have he : insert tip (range (ray 0)) ∩ insert (old top) (range (ray 0)) = range (ray 0) := by
    ext x
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  rw [he] at hc
  have hm : project (old top) ∈ project '' range (ray 0) :=
    (hc.image continuous_project).isClosed.mem_of_tendsto
      ((continuous_project.tendsto _).comp (ray_top 0))
      (Eventually.of_forall fun n ↦ mem_image_of_mem _ (mem_range_self n))
  obtain ⟨_, ⟨k, rfl⟩, he'⟩ := hm
  cases he'

/-- Every ray converges to two different points. -/
theorem not_t2 : ¬ T2Space Space := by
  intro h
  exact absurd (tendsto_nhds_unique (ray_tip 0) (ray_top 0)) (by simp)

end TopologyByExample.KannanFan

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.KannanLimits
section _Consolidated_006

/-!
# A space with few self-maps and infinitely many limits of a sequence

Every point of a second copy of the Kannan–Rajagopalan–Hart space is made
a limit of the nonnegative roots of the first. Projection onto the first
copy constrains all continuous self-maps. The common sequence excludes
every finite bound on covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- In a T₁ space with covering dimension at most n, a sequence has at most
n + 1 different limits. -/
theorem limits_of_dimension {X : Type*} [TopologicalSpace X] [T1Space X] {n : ℕ}
    (h : CoveringDimLe X n) (v : ℕ → X) (p : Fin (n + 2) → X)
    (ht : ∀ i, Tendsto v atTop (𝓝 (p i))) : ¬ Function.Injective p := by
  intro hi
  let U : Fin (n + 2) → Set X := fun i ↦ (p '' {i}ᶜ)ᶜ
  have ho (i) : IsOpen (U i) := ((toFinite _).image p).isClosed.isOpen_compl
  have hu (i j) : p i ∈ U j ↔ i = j := by simp [U, hi.mem_set_image]
  have hc : ⋃ i, U i = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases he : x ∈ range p
    · obtain ⟨i, rfl⟩ := he
      exact mem_iUnion.mpr ⟨i, (hu _ _).mpr rfl⟩
    exact mem_iUnion.mpr ⟨0, fun hm ↦ he (image_subset_range _ _ hm)⟩
  obtain ⟨V, hv, hs, he, hord⟩ := h _ U ho hc
  have hp (i) : p i ∈ V i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (he.symm ▸ mem_univ (p i))
    exact (hu i j).mp (hs j hj) |>.symm ▸ hj
  have hall : ∀ᶠ k in atTop, ∀ i, v k ∈ V i :=
    eventually_all.mpr fun i ↦ (ht i) ((hv i).mem_nhds (hp i))
  obtain ⟨k, hk⟩ := hall.exists
  have hu' : {i | v k ∈ V i} = univ := eq_univ_of_forall hk
  simpa [hu'] using hord (v k)

namespace KannanLimits

open Kannan.Space

/-- Two copies of the Kannan–Rajagopalan–Hart space. -/
inductive Space
  | old (x : Kannan.Space)
  | extra (x : Kannan.Space)

open Space

instance : Countable Space := by
  let f : Space → Bool × Kannan.Space
    | old x => (false, x)
    | extra x => (true, x)
  exact Function.Injective.countable (f := f) (by
    intro a b h
    cases a <;> cases b <;> simp_all [f])

instance : Nontrivial Space := ⟨old top, extra top, by simp⟩

/-- The nonnegative roots in the first copy. -/
def roots (n : ℕ) : Space := old (pt n [])

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ IsOpen (extra ⁻¹' U) ∧
    ∀ x, extra x ∈ U → ∀ᶠ n in atTop, roots n ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv := ⟨hu.1.inter hv.1, hu.2.1.inter hv.2.1,
    fun x h ↦ (hu.2.2 x h.1).and (hv.2.2 x h.2)⟩
  isOpen_sUnion U hu := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).2.1
    intro x h
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    exact ((hu V hv).2.2 x ht).mono fun _ hm ↦ mem_sUnion.mpr ⟨_, hv, hm⟩

/-- Open sets meeting the second copy contain the tail of the roots. -/
theorem open_iff {U : Set Space} : IsOpen U ↔ IsOpen (old ⁻¹' U) ∧ IsOpen (extra ⁻¹' U) ∧
    ∀ x, extra x ∈ U → ∀ᶠ n in atTop, roots n ∈ U := Iff.rfl

private theorem continuous_old : Continuous old :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

private theorem continuous_extra : Continuous extra :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).2.1

instance : T1Space Space := by
  constructor
  intro p
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  refine ⟨?_, ?_, ?_⟩
  · cases p with
    | old x =>
      rw [show old ⁻¹' {old x}ᶜ = {x}ᶜ by ext z; simp]
      exact isOpen_compl_singleton
    | extra x =>
      rw [show old ⁻¹' {extra x}ᶜ = univ by ext z; simp]
      exact isOpen_univ
  · cases p with
    | extra x =>
      rw [show extra ⁻¹' {extra x}ᶜ = {x}ᶜ by ext z; simp]
      exact isOpen_compl_singleton
    | old x =>
      rw [show extra ⁻¹' {old x}ᶜ = univ by ext z; simp]
      exact isOpen_univ
  intro _ _
  have hi : Function.Injective roots := fun i j e ↦ by simpa [roots] using e
  have hf := ((finite_singleton p).preimage hi.injOn).compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at hf
  exact hf

/-- Infinitely many different limits force unbounded covering dimension. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace Space := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  apply limits_of_dimension hn roots (fun i ↦ extra (pt (i.val : ℤ) []))
  · intro i
    exact tendsto_nhds.mpr fun _ ho hx ↦ (open_iff.mp ho).2.2 _ hx
  intro i j he
  exact Fin.ext (by exact_mod_cast (pt.inj (extra.inj he)).1)

/-- Collapse the second copy to the positive end of the first. -/
def project : Space → Kannan.Space
  | old x => x
  | extra _ => top

private theorem continuous_project : Continuous project := by
  apply continuous_def.mpr
  intro U hu
  refine open_iff.mpr ⟨hu, (show IsOpen ((fun _ : Kannan.Space ↦ top) ⁻¹' U) from
    hu.preimage continuous_const), ?_⟩
  intro x hx
  exact (tendsto_natCast_atTop_atTop.eventually ((Kannan.open_iff.mp hu).upper hx)).mono
    fun _ h ↦ h []

private theorem old_open : IsOpen (range old) := by
  apply open_iff.mpr
  simp [show extra ⁻¹' range old = ∅ by ext x; simp]

private theorem extra_trace {U : Set Kannan.Space} (hu : IsOpen U) :
    IsOpen (range old ∪ extra '' U) := by
  refine open_iff.mpr ⟨?_, ?_, fun _ _ ↦ Eventually.of_forall fun n ↦
    .inl (mem_range_self _)⟩
  · rw [show old ⁻¹' (range old ∪ extra '' U) = univ by ext; simp]
    exact isOpen_univ
  rw [show extra ⁻¹' (range old ∪ extra '' U) = U by ext; simp]
  exact hu

private theorem classify {f : Kannan.Space → Space} (hf : Continuous f)
    {t : Kannan.Space} (he : ∀ x, project (f x) = t) :
    f = extra ∨ ∀ x, f x = f top := by
  have hc : IsClopen (f ⁻¹' range old) := by
    have he' : f ⁻¹' range old = f ⁻¹' {old t} := by
      ext x
      have h := he x
      cases h' : f x <;> simp_all [project]
    exact ⟨he'.symm ▸ (isClosed_singleton.preimage hf), old_open.preimage hf⟩
  rcases preconnectedSpace_iff_clopen.mp Kannan.connected _ hc with hem | hall
  · have hx (x) : ∃ y, f x = extra y := by
      cases h : f x with
      | extra y => exact ⟨y, rfl⟩
      | old y =>
        have : x ∈ f ⁻¹' range old := ⟨y, h.symm⟩
        simp [hem] at this
    choose g hg using hx
    have hg' : Continuous g := by
      apply continuous_def.mpr
      intro U hu
      rw [show g ⁻¹' U = f ⁻¹' (range old ∪ extra '' U) by ext z; simp [hg z]]
      exact (extra_trace hu).preimage hf
    rcases Kannan.rigid g hg' with h | ⟨y, hy⟩
    · exact .inl (funext fun x ↦ (hg x).trans (congrArg extra (congrFun h x)))
    exact .inr (fun x ↦ by rw [hg x, hg top, hy x, hy top])
  have hx (x) : f x = old t := by
    obtain ⟨y, hy⟩ := (show x ∈ f ⁻¹' range old from hall.symm ▸ mem_univ x)
    rw [← hy]
    have h := he x
    rw [← hy] at h
    exact congrArg old h
  exact .inr (fun x ↦ (hx x).trans (hx top).symm)

private theorem countable_from : Countable C(Kannan.Space, Space) := by
  have : Countable C(Kannan.Space, Kannan.Space) := CountableEndomorphisms.out
  let r : C(Kannan.Space, Space) → C(Kannan.Space, Kannan.Space) := fun f ↦
    ⟨project ∘ f, continuous_project.comp f.continuous⟩
  refine Function.Injective.countable (f := fun f ↦ (r f, f top, f bot)) ?_
  intro f g he
  obtain ⟨he, ht, hb⟩ := Prod.mk.inj he |>.imp_right Prod.mk.inj
  ext x
  rcases Kannan.rigid (r f) (r f).continuous with hi | ⟨t, hc⟩
  · by_cases hx : x = top
    · exact hx.symm ▸ ht
    have hf : project (f x) = x := congrFun hi x
    have hg : project (g x) = x := (DFunLike.congr_fun he.symm x).trans hf
    cases ef : f x <;> cases eg : g x <;> simp_all [project]
  have hg : ∀ y, project (g y) = t := fun y ↦ (DFunLike.congr_fun he.symm y).trans (hc y)
  rcases classify f.continuous hc with hf | hf <;>
    rcases classify g.continuous hg with hg | hg
  · simp [hf, hg]
  · have h := (hb.trans (hg bot)).trans ht.symm
    simp [hf] at h
  · have h := (hb.symm.trans (hf bot)).trans ht
    simp [hg] at h
  exact (hf x).trans (ht.trans (hg x).symm)

/-- A map on the union is determined by its restrictions to the two copies. -/
theorem countableMaps : CountableEndomorphisms Space := by
  have := countable_from
  let r : C(Space, Space) → C(Kannan.Space, Space) × C(Kannan.Space, Space) := fun f ↦
    (⟨f ∘ old, f.continuous.comp continuous_old⟩,
     ⟨f ∘ extra, f.continuous.comp continuous_extra⟩)
  refine ⟨Function.Injective.countable (f := r) ?_⟩
  intro f g he
  ext x
  cases x with
  | old y => exact DFunLike.congr_fun (congrArg Prod.fst he) y
  | extra y => exact DFunLike.congr_fun (congrArg Prod.snd he) y

end KannanLimits

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.MengerNotHurewicz
section _Consolidated_007

/-!
# A ZFC Menger but non-Hurewicz real set of exact size d

The two proved cardinal cases give an actual Cantor subspace with single
gamma-to-open selection and an obstruction to Hurewicz selection. The
canonical real Cantor embedding transfers both conclusions and preserves
the exact cardinality d. No equality between cardinal characteristics is
assumed in the final real-space theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- ZFC supplies a Cantor subset of size d with S1(Gamma,O) but without Hurewicz selection. -/
theorem exists_cantor_menger_not_hurewicz_cardinal_d :
    ∃ A : Set (ℕ → Bool), #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧ ¬Hurewicz A := by
  rcases boundingNumber_le_dominatingNumber.eq_or_lt with hbd | hbd
  · exact exists_cantor_menger_not_hurewicz_of_bounding_eq_dominating hbd
  · exact exists_cantor_menger_not_hurewicz_of_bounding_lt_dominating hbd

/-- An actual real subset of size d is Menger, even S1(Gamma,O), but not Hurewicz. -/
theorem exists_real_menger_not_hurewicz_cardinal_d :
    ∃ A : Set ℝ, #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧
        ¬Hurewicz A ∧ ¬SigmaCompactSpace A := by
  obtain ⟨A, hAc, hS, _, hH⟩ := exists_cantor_menger_not_hurewicz_cardinal_d
  let E := isEmbedding_cantorReal.homeomorphImage A
  let : ZeroDimensionalSpace A :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  have hR := sOne_gamma_open_of_continuous_surjective E E.continuous E.surjective hS
  have hn : ¬Hurewicz (cantorReal '' A) := by
    intro h
    exact hH (hurewicz_of_continuous_surjective E.symm E.symm.continuous E.symm.surjective h)
  refine ⟨cantorReal '' A, (mk_image_eq isEmbedding_cantorReal.injective).trans hAc,
    hR, menger_of_sOne_gamma_open hR, hn, ?_⟩
  intro h
  exact hn hurewicz_of_sigmaCompact

end TopologyByExample.ScaleSets

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.StronglyConnectedHomology
section _Consolidated_008

/-!
# Homology and connectedness; real functions on connected spaces

* A rationally acyclic space is path connected (path connectedness is part of the definition).
* If `H₀(X; ℤ)` is finitely generated then `X` has finitely many path components, hence finitely
  many components, which are therefore clopen: `X` has open components.
* A connected basically disconnected space is strongly connected.
* A path connected `F`-space is strongly connected: along a path every real function is constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology
open scoped Real

namespace TopologyByExample.SatH

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A rationally acyclic space is path connected. -/
theorem pathPreconnected_of_rationallyAcyclic [h : RationallyAcyclicSpace X] :
    PathPreconnectedSpace X := by
  have := h.pathConnected
  infer_instance

/-- A space whose degree-zero integral homology is finitely generated has finitely many path
components. -/
theorem finite_zerothHomotopy_of_finitelyGeneratedHomology [h : FinitelyGeneratedHomologySpace X] :
    Finite (ZerothHomotopy X) := by
  have := h.fg 0
  have hfg : Module.Finite ℤ (ZerothHomotopy X →₀ ℤ) :=
    Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ X)
  exact (Module.finite_finsupp_self_iff.mp hfg).resolve_left (not_subsingleton ℤ)

/-- A space with finitely many components has clopen components. -/
theorem isClopen_connectedComponent_of_finite [Finite (ConnectedComponents X)] (x : X) :
    IsClopen (connectedComponent x) := by
  refine ⟨isClosed_connectedComponent, ?_⟩
  have hc : (connectedComponent x)ᶜ =
      ⋃ c : {c : ConnectedComponents X // c ≠ ConnectedComponents.mk x},
        ConnectedComponents.mk ⁻¹' {c.val} := by
    ext z
    simp only [mem_compl_iff, mem_iUnion, mem_preimage, mem_singleton_iff, Subtype.exists,
      exists_prop, exists_eq_right']
    rw [← ConnectedComponents.coe_eq_coe']
  rw [← isClosed_compl_iff, hc]
  refine isClosed_iUnion_of_finite fun c ↦ ?_
  obtain ⟨y, hy⟩ := ConnectedComponents.surjective_coe c.val
  have : ConnectedComponents.mk ⁻¹' {c.val} = connectedComponent y := by
    ext z
    simp [← hy, connectedComponent_eq_iff_mem]
  rw [this]
  exact isClosed_connectedComponent

/-- A space whose degree-zero integral homology is finitely generated has open components. -/
theorem openComponents_of_finitelyGeneratedHomology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.OpenComponents X := by
  have : Finite (ConnectedComponents X) :=
    haveI := finite_zerothHomotopy_of_finitelyGeneratedHomology (X := X)
    Finite.of_surjective _ ZerothHomotopy.toConnectedComponents_surjective
  refine fun x ↦ ?_
  exact ⟨connectedComponent x, (isClopen_connectedComponent_of_finite x).isOpen.mem_nhds
    mem_connectedComponent, isConnected_connectedComponent⟩

/-- The set where a real function exceeds a level is a cozero set. -/
theorem isCozero_lt (f : C(X, ℝ)) (a : ℝ) : IsCozero {z | a < f z} := by
  refine ⟨fun z ↦ max (f z - a) 0, by fun_prop, ?_⟩
  ext z
  simp

/-- A connected basically disconnected space is strongly connected. -/
theorem stronglyConnected_of_basicallyDisconnected [BasicallyDisconnectedSpace X]
    [PreconnectedSpace X] : StronglyConnectedSpace X := by
  have key : ∀ (f : C(X, ℝ)) (x y : X), f x < f y → False := by
    intro f x y hxy
    set a := (f x + f y) / 2 with ha
    have hU := (isCozero_lt f a).isClopen_closure
    have hyU : y ∈ closure {z | a < f z} :=
      subset_closure (by simp only [mem_ofPred_eq]; linarith)
    have huniv := hU.eq_univ ⟨y, hyU⟩
    have hx : x ∈ closure {z | a < f z} := by rw [huniv]; trivial
    have hcl : closure {z | a < f z} ⊆ {z | a ≤ f z} :=
      closure_minimal (fun z (hz : a < f z) ↦ (hz.le : a ≤ f z))
        (isClosed_le continuous_const f.continuous)
    have := hcl hx
    simp only [mem_ofPred_eq] at this
    linarith
  refine ⟨fun f x y ↦ ?_⟩
  rcases lt_trichotomy (f x) (f y) with h | h | h
  · exact (key f x y h).elim
  · exact h
  · exact (key f y x h).elim

/-- A continuous function which vanishes on `(-∞, a]` and changes sign infinitely often as `y`
decreases to `a`. -/
noncomputable def wiggle (a y : ℝ) : ℝ := max (y - a) 0 * Real.sin (max (y - a) 0)⁻¹

theorem continuous_wiggle (a : ℝ) : Continuous (wiggle a) := by
  rw [continuous_iff_continuousAt]
  intro y
  rcases lt_trichotomy y a with h | h | h
  · have : wiggle a =ᶠ[𝓝 y] fun _ ↦ 0 := by
      filter_upwards [Iio_mem_nhds h] with z hz
      simp [wiggle, max_eq_right (sub_nonpos.2 (le_of_lt (mem_Iio.1 hz)))]
    exact continuousAt_const.congr this.symm
  · subst h
    have h0 : wiggle y y = 0 := by simp [wiggle]
    unfold ContinuousAt
    rw [h0]
    have hm : Tendsto (fun z : ℝ ↦ max (z - y) 0) (𝓝 y) (𝓝 0) := by
      have := (show Continuous fun z : ℝ ↦ max (z - y) 0 by fun_prop).tendsto y
      simpa using this
    refine squeeze_zero_norm (fun z ↦ ?_) hm
    rw [wiggle, norm_mul, Real.norm_of_nonneg (le_max_right (z - y) 0)]
    have h1 : ‖Real.sin (max (z - y) 0)⁻¹‖ ≤ 1 := by simpa using Real.abs_sin_le_one _
    have h2 : (0 : ℝ) ≤ max (z - y) 0 := le_max_right (z - y) 0
    nlinarith
  · have hpos : max (y - a) 0 = y - a := max_eq_left (le_of_lt (sub_pos.2 h))
    have hne : (y - a) ≠ 0 := (sub_pos.2 h).ne'
    have : wiggle a =ᶠ[𝓝 y] fun z ↦ (z - a) * Real.sin (z - a)⁻¹ := by
      filter_upwards [Ioi_mem_nhds h] with z hz
      simp [wiggle, max_eq_left (sub_nonneg.2 (le_of_lt (mem_Ioi.1 hz)))]
    refine ContinuousAt.congr ?_ this.symm
    refine ContinuousAt.mul (by fun_prop) ?_
    exact Real.continuous_sin.continuousAt.comp (ContinuousAt.inv₀ (by fun_prop) hne)

theorem wiggle_inv_add (a r : ℝ) (hr : 0 < r) : wiggle a (a + r⁻¹) = r⁻¹ * Real.sin r := by
  simp [wiggle, hr.le]

/-- Values of `wiggle a` arbitrarily close to `a` from above that are positive. -/
theorem exists_wiggle_pos (a δ : ℝ) (hδ : 0 < δ) :
    ∃ y, 0 < wiggle a y ∧ a < y ∧ y < a + δ := by
  obtain ⟨n, hn⟩ := exists_nat_gt δ⁻¹
  set r : ℝ := π / 2 + n * (2 * π) with hr
  have hπ := Real.pi_gt_three
  have hr1 : δ⁻¹ < r := by
    have : (n : ℝ) ≤ n * (2 * π) := by nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
    linarith
  have hr0 : 0 < r := lt_trans (inv_pos.2 hδ) hr1
  have hsin : Real.sin r = 1 := by
    rw [hr, Real.sin_add_nat_mul_two_pi]; simp
  refine ⟨a + r⁻¹, ?_, by simpa using hr0, ?_⟩
  · rw [wiggle_inv_add a r hr0, hsin]; simpa using hr0
  · have : r⁻¹ < δ := by
      rw [inv_lt_comm₀ hr0 hδ]; exact hr1
    linarith

/-- Values of `wiggle a` arbitrarily close to `a` from above that are negative. -/
theorem exists_wiggle_neg (a δ : ℝ) (hδ : 0 < δ) :
    ∃ y, wiggle a y < 0 ∧ a < y ∧ y < a + δ := by
  obtain ⟨n, hn⟩ := exists_nat_gt δ⁻¹
  set r : ℝ := -(π / 2) + (n + 1 : ℕ) * (2 * π) with hr
  have hπ := Real.pi_gt_three
  have hr1 : δ⁻¹ < r := by
    have h1 : ((n + 1 : ℕ) : ℝ) ≤ (n + 1 : ℕ) * (2 * π) := by
      nlinarith [(Nat.cast_nonneg (n + 1) : (0 : ℝ) ≤ ((n + 1 : ℕ) : ℝ))]
    have h2 : (n : ℝ) + 1 = ((n + 1 : ℕ) : ℝ) := by push_cast; ring
    nlinarith
  have hr0 : 0 < r := lt_trans (inv_pos.2 hδ) hr1
  have hsin : Real.sin r = -1 := by
    rw [hr, Real.sin_add_nat_mul_two_pi]; simp
  refine ⟨a + r⁻¹, ?_, by simpa using hr0, ?_⟩
  · rw [wiggle_inv_add a r hr0, hsin]; simpa using hr0
  · have : r⁻¹ < δ := by
      rw [inv_lt_comm₀ hr0 hδ]; exact hr1
    linarith

/-- If a continuous map `ψ : ℝ → X` has `f (ψ t₀) ≤ a` and `f ∘ ψ > a` on `(t₀, t₁]`, then `ψ t₀`
lies in the closure of every preimage under `f` of a set which meets every interval
`(a, a + δ)`. -/
theorem mem_closure_of_right_limit {ψ : ℝ → X} (hψ : Continuous ψ) (f : C(X, ℝ)) {a t₀ t₁ : ℝ}
    (hs₀ : f (ψ t₀) ≤ a) (ht : t₀ < t₁) (hpos : ∀ t ∈ Ioc t₀ t₁, a < f (ψ t)) (B : Set ℝ)
    (hB : ∀ δ > 0, ∃ y ∈ B, a < y ∧ y < a + δ) : ψ t₀ ∈ closure (f ⁻¹' B) := by
  rw [mem_closure_iff_nhds]
  intro N hN
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (hψ.continuousAt.preimage_mem_nhds hN)
  set t₂ := min t₁ (t₀ + ε / 2) with ht₂
  have h20 : t₀ < t₂ := lt_min ht (by linarith)
  have h21 : t₂ ≤ t₁ := min_le_left _ _
  have hlt : a < f (ψ t₂) := hpos t₂ ⟨h20, h21⟩
  obtain ⟨y, hyB, hay, hyδ⟩ := hB (f (ψ t₂) - a) (by linarith)
  have hcont : ContinuousOn (fun t ↦ f (ψ t)) (Icc t₀ t₂) := (f.continuous.comp hψ).continuousOn
  obtain ⟨t, ht', hty⟩ := intermediate_value_Icc h20.le hcont
    (show y ∈ Icc (f (ψ t₀)) (f (ψ t₂)) from ⟨by linarith, by linarith⟩)
  refine ⟨ψ t, hball ?_, ?_⟩
  · rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have : t ≤ t₀ + ε / 2 := ht'.2.trans (min_le_right _ _)
    constructor <;> linarith [ht'.1]
  · simpa only [mem_preimage, hty] using hyB

/-- In an `F`-space a continuous real function cannot be strictly larger at the end of a path than
at its start. -/
theorem false_of_joined_lt [FSpace X] (f : C(X, ℝ)) {x y : X} (hxy : f x < f y)
    (hj : Joined x y) : False := by
  obtain ⟨γ⟩ := hj
  set ψ : ℝ → X := ⇑γ.extend with hψdef
  have hψ : Continuous ψ := γ.extend.continuous
  have hψ0 : ψ 0 = x := γ.extend_zero
  have hψ1 : ψ 1 = y := γ.extend_one
  set a : ℝ := (f x + f y) / 2 with ha
  set S : Set ℝ := Icc 0 1 ∩ {t | f (ψ t) ≤ a} with hS
  have hSc : IsCompact S :=
    isCompact_Icc.inter_right (isClosed_le (f.continuous.comp hψ) continuous_const)
  have hS0 : (0 : ℝ) ∈ S := ⟨⟨le_rfl, zero_le_one⟩, by simp only [mem_ofPred_eq, hψ0]; linarith⟩
  set t₀ := sSup S with ht₀
  have ht₀S : t₀ ∈ S := hSc.sSup_mem ⟨0, hS0⟩
  have hle : ∀ t ∈ S, t ≤ t₀ := fun t ht ↦ le_csSup hSc.bddAbove ht
  have hs₀ : f (ψ t₀) ≤ a := ht₀S.2
  have ht1 : t₀ < 1 := by
    refine lt_of_le_of_ne ht₀S.1.2 fun h ↦ ?_
    have : f (ψ t₀) ≤ a := hs₀
    rw [h, hψ1] at this
    linarith
  have hpos : ∀ t ∈ Ioc t₀ 1, a < f (ψ t) := by
    intro t ht
    by_contra hcon
    exact not_lt.2 (hle t ⟨⟨(ht₀S.1.1).trans ht.1.le, ht.2⟩, not_lt.1 hcon⟩) ht.1
  have h1 := mem_closure_of_right_limit hψ f hs₀ ht1 hpos {w | 0 < wiggle a w}
    (fun δ hδ ↦ by
      obtain ⟨y, h1, h2, h3⟩ := exists_wiggle_pos a δ hδ
      exact ⟨y, h1, h2, h3⟩)
  have h2 := mem_closure_of_right_limit hψ f hs₀ ht1 hpos {w | wiggle a w < 0}
    (fun δ hδ ↦ by
      obtain ⟨y, h1, h2, h3⟩ := exists_wiggle_neg a δ hδ
      exact ⟨y, h1, h2, h3⟩)
  let g₁ : C(X, ℝ) := ⟨fun z ↦ max (wiggle a (f z)) 0,
    by have := continuous_wiggle a; fun_prop⟩
  let g₂ : C(X, ℝ) := ⟨fun z ↦ max (-wiggle a (f z)) 0,
    by have := continuous_wiggle a; fun_prop⟩
  have hd : Disjoint {z | g₁ z ≠ 0} {z | g₂ z ≠ 0} := by
    rw [Set.disjoint_left]
    intro z hz1 hz2
    simp only [mem_ofPred_eq, g₁, g₂, ContinuousMap.coe_mk] at hz1 hz2
    have h1' : 0 < wiggle a (f z) := by
      by_contra h
      exact hz1 (max_eq_right (not_lt.1 h))
    have h2' : wiggle a (f z) < 0 := by
      by_contra h
      exact hz2 (max_eq_right (neg_nonpos.2 (not_lt.1 h)))
    linarith
  have hdisj := FSpace.out g₁ g₂ hd
  refine Set.disjoint_left.1 hdisj (closure_mono ?_ h1) (closure_mono ?_ h2)
  · intro z hz
    simp only [mem_preimage, mem_ofPred_eq] at hz
    simp only [mem_ofPred_eq, g₁, ContinuousMap.coe_mk]
    rw [max_eq_left hz.le]
    exact hz.ne'
  · intro z hz
    simp only [mem_preimage, mem_ofPred_eq] at hz
    simp only [mem_ofPred_eq, g₂, ContinuousMap.coe_mk]
    rw [max_eq_left (neg_nonneg.2 hz.le)]
    simpa using hz.ne

/-- A path connected `F`-space is strongly connected. -/
theorem stronglyConnected_of_fSpace [FSpace X] [PathPreconnectedSpace X] :
    StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  rcases lt_trichotomy (f x) (f y) with h | h | h
  · exact (false_of_joined_lt f h (PathPreconnectedSpace.joined x y)).elim
  · exact h
  · exact (false_of_joined_lt f h (PathPreconnectedSpace.joined y x)).elim

end TopologyByExample.SatH

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.TotallyDisconnectedConeFixedPoint
section _Consolidated_009

/-!
# A perfectly normal space with the fixed-point property that is not fully normal

The witness is the uniform-height cone over Bing's Example H, which is perfectly normal and not
metacompact. A fully normal space is paracompact, hence metacompact, so the cone is not fully
normal.

The cone over any totally disconnected space has the fixed-point property. Let `f` move the apex
to a point of positive height on the spine over `b`, and run up that spine from the apex. The
height of the image minus the height of the point is positive at the apex and nonpositive at the
top, so it first vanishes at some positive height `t₀`. Up to `t₀` the image avoids the apex, so
its projection to the base is a connected set, hence a single point, namely `b`; so the point at
height `t₀` on the spine over `b` is fixed.

The declarations are in the namespace `TopologyByExample.TotallyDisconnectedConeFixedPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.TotallyDisconnectedConeFixedPoint

variable {B : Type*} [TopologicalSpace B]

/-- The uniform-height cone over a totally disconnected space has the fixed-point property. -/
theorem fixedPointProperty_uniformCone [TotallyDisconnectedSpace B] :
    FixedPointProperty (UniformCone B) := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases hfa : f UniformCone.apex with _ | ⟨b, s⟩
  · exact ⟨UniformCone.apex, hfa⟩
  let γ : unitInterval → UniformCone B := UniformCone.radial b
  have hγ : Continuous γ := UniformCone.continuous_radial b
  let φ : unitInterval → ℝ := fun t ↦ UniformCone.height (f (γ t)) - t.val
  have hφ : Continuous φ :=
    (UniformCone.continuous_height.comp (hf.comp hγ)).sub continuous_subtypeVal
  have hφ0 : 0 < φ 0 := by
    simp only [φ, γ, UniformCone.radial_zero, Set.Icc.coe_zero, sub_zero]
    rw [hfa]
    exact s.property.1
  have hheight_le : ∀ z : UniformCone B, UniformCone.height z ≤ 1 := by
    rintro (_ | ⟨y, r⟩)
    · exact zero_le_one
    · exact r.property.2
  let Z : Set unitInterval := {t | φ t ≤ 0}
  have hZc : IsClosed Z := isClosed_le hφ continuous_const
  have hZ1 : (1 : unitInterval) ∈ Z := by
    simp only [Z, Set.mem_ofPred_eq, φ, Set.Icc.coe_one]
    linarith [hheight_le (f (γ 1))]
  let t₀ : unitInterval := sInf Z
  have ht₀Z : t₀ ∈ Z := hZc.csInf_mem ⟨1, hZ1⟩ (OrderBot.bddBelow Z)
  have ht₀pos : 0 < t₀ := by
    refine lt_of_le_of_ne bot_le fun h ↦ ?_
    have : (0 : unitInterval) ∈ Z := h ▸ ht₀Z
    exact absurd (this : φ 0 ≤ 0) (not_le.2 hφ0)
  have hlt : ∀ u < t₀, 0 < φ u := fun u hu ↦ not_le.1 fun h ↦ (not_le.2 hu) (csInf_le
    (OrderBot.bddBelow Z) h)
  have hge : ∀ u ≤ t₀, 0 ≤ φ u := by
    have hcl : IsClosed {u : unitInterval | 0 ≤ φ u} := isClosed_le continuous_const hφ
    have hsub : Iio t₀ ⊆ {u : unitInterval | 0 ≤ φ u} := fun u hu ↦ (hlt u hu).le
    intro u hu
    have := closure_minimal hsub hcl
    rw [closure_Iio' (a := t₀) ⟨0, ht₀pos⟩] at this
    exact this hu
  have hφt₀ : φ t₀ = 0 := le_antisymm ht₀Z (hge t₀ le_rfl)
  -- Up to `t₀` the image avoids the apex.
  have hpos : ∀ u ∈ Iic t₀, 0 < UniformCone.height (f (γ u)) := by
    intro u hu
    have h1 := hge u hu
    simp only [φ] at h1
    rcases eq_or_lt_of_le (unitInterval.nonneg u) with h | h
    · have hu0 : u = 0 := Subtype.ext h.symm
      have := hφ0
      simp only [φ, hu0] at this ⊢
      linarith [unitInterval.nonneg (0 : unitInterval)]
    · linarith
  have hrange : (fun u ↦ f (γ u)) '' Iic t₀ ⊆
      range (UniformCone.of : B × ConeHeight → UniformCone B) := by
    rintro _ ⟨u, hu, rfl⟩
    have := hpos u hu
    obtain ⟨p, hp⟩ : ∃ p, f (γ u) = UniformCone.of p := by
      cases h : f (γ u) with
      | none =>
        rw [h] at this
        exact absurd this (lt_irrefl 0)
      | some p => exact ⟨p, rfl⟩
    exact ⟨p, hp.symm⟩
  have hconn : IsPreconnected ((fun u ↦ f (γ u)) '' Iic t₀) :=
    isPreconnected_Iic.image _ (hf.comp hγ).continuousOn
  have hemb := UniformCone.isOpenEmbedding_of (X := B)
  set S := (fun u ↦ f (γ u)) '' Iic t₀ with hSdef
  have hS : IsPreconnected (UniformCone.of ⁻¹' S) := by
    rw [← hemb.isInducing.isPreconnected_image, image_preimage_eq_of_subset hrange]
    exact hconn
  have hsub := (hS.image Prod.fst continuous_fst.continuousOn).subsingleton
  -- The image of the apex lies over `b`.
  have hb : b ∈ Prod.fst '' (UniformCone.of ⁻¹' S) := by
    refine ⟨(b, s), ?_, rfl⟩
    refine ⟨0, ht₀pos.le, ?_⟩
    simp only [γ, UniformCone.radial_zero]
    exact hfa
  obtain ⟨⟨y, r⟩, hyr⟩ := hrange ⟨t₀, le_rfl, rfl⟩
  have hyr' : f (γ t₀) = UniformCone.of (y, r) := hyr.symm
  have hy : y = b := hsub ⟨(y, r), ⟨t₀, le_rfl, hyr'⟩, rfl⟩ hb
  have hr : r.val = t₀.val := by
    have h1 : UniformCone.height (f (γ t₀)) = r.val := by
      rw [hyr']
      rfl
    have := hφt₀
    simp only [φ, h1] at this
    linarith
  refine ⟨γ t₀, ?_⟩
  have hγt₀ : γ t₀ = UniformCone.of (b, ⟨t₀.val, ht₀pos, t₀.property.2⟩) := by
    simp only [γ, UniformCone.radial, show (0 : ℝ) < t₀.val from ht₀pos, ↓reduceDIte]
  rw [hyr', hγt₀, hy]
  congr
  exact Subtype.ext hr

end TopologyByExample.TotallyDisconnectedConeFixedPoint

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.TripleSpheres
section _Consolidated_010

/-!
# Maps of spheres into simply connected aspherical spaces

Apply the nullhomotopy theorem for CW sources to each sphere, including
the discrete zero-sphere. The target need not be a CW complex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.ForbiddenTriples

/-- Simple connectedness and asphericity suffice to contract every sphere map. -/
theorem weakContractible_of_simplyConnected_aspherical {X : Type*} [TopologicalSpace X]
    [SimplyConnectedSpace X] [AsphericalSpace X] : LocalHomotopy.WeakContractible X := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  refine ⟨⟨x⟩, fun n f ↦ ?_⟩
  have : CWComplexSpace (EuclSphere n) := by
    cases n with
    | zero =>
      have := euclSphereZeroHomeomorphBool.symm.discreteTopology
      exact CWComplexes.discrete_cwComplexSpace
    | succ m => exact CWManifolds.euclSphere_cwComplexSpace (m + 1) (Nat.succ_pos _)
  exact ⟨x, CWComplexes.cw_nullhomotopic_of_simplyConnected_aspherical f x⟩

end TopologyByExample.ForbiddenTriples

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.UniformConeFixedPoint
section _Consolidated_011

/-!
# The fixed-point property of uniform cones over path-free spaces

The main result is `TopologyByExample.UniformCone.fixedPointProperty`.

Let `B` be a space in which points joined by a path are equal, and let `C` be the uniform-height
cone over `B` (the apex at height `0`, the base at height `1`). Then `C` has the fixed-point
property. Let `f : C → C` be continuous with `f apex ≠ apex`, say `f apex` lies over `b₀`, and
follow the spine `γ` over `b₀`, parametrized by height. The function `D t = height (f (γ t)) - t`
is positive at `0` and nonpositive at `1`; let `t` be the least zero of `D`, so `t > 0`. On `[0, t]`
the path `f ∘ γ` avoids the apex, so its projection to `B` is a path, hence constant, equal to
`b₀`. Thus `f (γ t)` lies over `b₀` at height `t`, that is, `f (γ t) = γ t`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- The base coordinate of a cone point, with an arbitrary value `b` at the apex. -/
def baseProj (b : X) : UniformCone X → X
  | none => b
  | some p => p.1

/-- The base coordinate is continuous away from the apex. -/
theorem continuousAt_baseProj (b : X) (p : X × ConeHeight) : ContinuousAt (baseProj b) (of p) :=
  isOpenEmbedding_of.continuousAt_iff.1 continuous_fst.continuousAt

omit [TopologicalSpace X] in
/-- Heights are at most one. -/
theorem height_le_one (z : UniformCone X) : height z ≤ 1 := by
  cases z with
  | none => exact zero_le_one
  | some p => exact p.2.property.2

/-- A uniform-height cone over a space without nonconstant paths has the fixed-point
property. -/
theorem fixedPointProperty [TotallyPathDisconnectedSpace X] :
    FixedPointProperty (UniformCone X) := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases ha : f apex = apex
  · exact ⟨apex, ha⟩
  obtain ⟨⟨b₀, h₀⟩, hfa⟩ : ∃ p, f apex = of p := by
    cases h : f apex with
    | none => exact (ha h).elim
    | some p => exact ⟨p, rfl⟩
  let γ : ℝ → UniformCone X := fun s ↦ radial b₀ (projIcc 0 1 zero_le_one s)
  have hγ : Continuous γ := (continuous_radial b₀).comp continuous_projIcc
  let φ : ℝ → UniformCone X := fun s ↦ f (γ s)
  have hφ : Continuous φ := hf.comp hγ
  let D : ℝ → ℝ := fun s ↦ height (φ s) - s
  have hD : Continuous D := (continuous_height.comp hφ).sub continuous_id
  have hγ0 : γ 0 = apex := by simp [γ, radial, projIcc]
  have hφ0 : φ 0 = of (b₀, h₀) := by simp only [φ, hγ0, hfa]
  have hD0 : 0 < D 0 := by
    change 0 < height (φ 0) - 0
    rw [hφ0, height_of, sub_zero]
    exact h₀.property.1
  have hD1 : D 1 ≤ 0 := sub_nonpos.2 (height_le_one _)
  let S := {s : ℝ | 0 ≤ s ∧ D s ≤ 0}
  have hS : IsClosed S := (isClosed_le continuous_const continuous_id).inter
    (isClosed_le hD continuous_const)
  have h1S : (1 : ℝ) ∈ S := ⟨zero_le_one, hD1⟩
  have hbdd : BddBelow S := ⟨0, fun s hs ↦ hs.1⟩
  set t := sInf S with ht
  have htS : t ∈ S := hS.csInf_mem ⟨1, h1S⟩ hbdd
  have hDt : D t = 0 := by
    obtain ⟨c, hc, hDc⟩ := intermediate_value_Icc' htS.1 hD.continuousOn ⟨htS.2, hD0.le⟩
    have hcS : c ∈ S := ⟨hc.1, hDc.le⟩
    have : t ≤ c := csInf_le hbdd hcS
    rw [le_antisymm hc.2 this] at hDc
    exact hDc
  have ht0 : 0 < t := by
    rcases htS.1.lt_or_eq with h | h
    · exact h
    · rw [← h] at hDt
      exact absurd hDt hD0.ne'
  have ht1 : t ≤ 1 := csInf_le hbdd h1S
  have hpos : ∀ s ∈ Icc 0 t, 0 < height (φ s) := by
    intro s hs
    rcases hs.2.lt_or_eq with h | h
    · have hsS : s ∉ S := notMem_of_lt_csInf h hbdd
      have : 0 < D s := by
        by_contra h'
        exact hsS ⟨hs.1, not_lt.1 h'⟩
      simp only [D] at this
      linarith [hs.1]
    · rw [h]
      have : height (φ t) = t := by
        simp only [D] at hDt
        linarith
      rw [this]
      exact ht0
  have hne : ∀ s ∈ Icc 0 t, ∃ p, φ s = of p := by
    intro s hs
    have := hpos s hs
    cases h : φ s with
    | none =>
      rw [h] at this
      exact absurd this (lt_irrefl _)
    | some p => exact ⟨p, rfl⟩
  have hcont : ContinuousOn (fun s ↦ baseProj b₀ (φ s)) (Icc 0 t) := by
    intro s hs
    obtain ⟨p, hp⟩ := hne s hs
    refine ContinuousAt.continuousWithinAt ?_
    exact ContinuousAt.comp (f := φ) (hp ▸ continuousAt_baseProj b₀ p) hφ.continuousAt
  have hconst : baseProj b₀ (φ t) = baseProj b₀ (φ 0) := by
    let c : unitInterval → X := fun u ↦ baseProj b₀ (φ (t * u))
    have hc : Continuous c := hcont.comp_continuous (continuous_const.mul continuous_subtypeVal)
      fun u ↦ ⟨mul_nonneg ht0.le u.property.1, mul_le_of_le_one_right ht0.le u.property.2⟩
    have hj : Joined (baseProj b₀ (φ 0)) (baseProj b₀ (φ t)) :=
      ⟨⟨⟨c, hc⟩, by simp [c], by simp [c]⟩⟩
    exact (TotallyPathDisconnectedSpace.eq_of_joined _ _ hj).symm
  obtain ⟨⟨b, h⟩, hp⟩ := hne t ⟨ht0.le, le_rfl⟩
  have hb : b = b₀ := by
    have := hconst
    rw [hp, hφ0] at this
    exact this
  have hh : h.val = t := by
    have : height (φ t) = t := by
      simp only [D] at hDt
      linarith
    rw [hp] at this
    exact this
  refine ⟨γ t, ?_⟩
  have hγt : γ t = of (b₀, h) := by
    have : h = ⟨t, ht0, ht1⟩ := Subtype.ext hh
    rw [this]
    simp only [γ, radial, projIcc_of_mem zero_le_one ⟨ht0.le, ht1⟩]
    exact dite_eq_left ht0
  change φ t = γ t
  rw [hp, hγt, hb]

end TopologyByExample.UniformCone

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.WedgeAndTailProperties
section _Consolidated_012

/-!
# Shared wedge, blow-up, sum, tail, and zero-dimensionality helpers for Sweep30 E2

This module collects small transfer lemmas and convenience tactics used across the Sweep30 E2 open
row frontier solutions:

* Compactness transfers for `WedgeAt`, `ClosedPointWedge`, and `PointBlowUp`.
* Separability, first countability, weak local compactness, sequential compactness, and failure of
  σ-compactness for `RightOrderOmegaOneTail`.
* Disproof lemmas showing that a locally connected, zero-dimensional space that is either separable
  or Lindelöf must be second countable (every connected component is open and indiscrete, forming a
  basis of pairwise disjoint nonempty open sets).
* `sweep30SumTac` and `sweep30WedgeTac` for closing finite sum, wedge, and point-blow-up witness
  goals. (`sweep30SumTac` duplicates the tactic `sumWitnessTac` from pull request #358 by the same
  contributor.)

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

open TopologyByExample

/-! ### Compactness transfers for `WedgeAt`, `ClosedPointWedge`, and `PointBlowUp` -/

/-- `WedgeAt X Y x₀ y₀` is compact if and only if both `X` and `Y` are compact. -/
theorem wedgeAt_compactSpace_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {x₀ : X} {y₀ : Y} :
    CompactSpace (WedgeAt X Y x₀ y₀) ↔ CompactSpace X ∧ CompactSpace Y := by
  constructor
  · intro _
    have hX : CompactSpace X := by
      rw [← isCompact_univ_iff]
      have hsub : range (WedgeAt.retractLeft (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) = univ :=
        eq_univ_of_forall fun x ↦ ⟨WedgeAt.inl x, WedgeAt.retractLeft_inl x⟩
      rw [← hsub, ← image_univ]
      exact isCompact_univ.image WedgeAt.continuous_retractLeft
    have hY : CompactSpace Y := by
      rw [← isCompact_univ_iff]
      have hsub : range (WedgeAt.retractRight (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) = univ :=
        eq_univ_of_forall fun y ↦ ⟨WedgeAt.inr y, WedgeAt.retractRight_inr y⟩
      rw [← hsub, ← image_univ]
      exact isCompact_univ.image WedgeAt.continuous_retractRight
    exact ⟨hX, hY⟩
  · rintro ⟨_, _⟩
    rw [← isCompact_univ_iff, ← WedgeAt.range_inl_union_range_inr (X := X) (Y := Y) (x₀ := x₀)
      (y₀ := y₀)]
    exact (isCompact_range WedgeAt.continuous_inl).union (isCompact_range WedgeAt.continuous_inr)

/-- `ClosedPointWedge X Y` is compact if and only if both `X` and `Y` are compact. -/
theorem closedPointWedge_compactSpace_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [HasClosedPoint X] [HasClosedPoint Y] :
    CompactSpace (ClosedPointWedge X Y) ↔ CompactSpace X ∧ CompactSpace Y :=
  (Homeomorph.compactSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).trans
    wedgeAt_compactSpace_iff

/-- `PointBlowUp X p` is compact if and only if `X` is compact. -/
theorem pointBlowUp_compactSpace_iff {X : Type*} [TopologicalSpace X] {p : X} :
    CompactSpace (PointBlowUp X p) ↔ CompactSpace X := by
  constructor
  · intro _
    rw [← isCompact_univ_iff,
      ← (PointBlowUp.retract_surjective (X := X) (p := p)).range_eq, ← image_univ]
    exact isCompact_univ.image (PointBlowUp.continuous_retract (X := X) (p := p))
  · intro _
    rw [← isCompact_univ_iff, (PointBlowUp.isInducing_retract (X := X) (p := p)).isCompact_iff,
      image_univ_of_surjective (PointBlowUp.retract_surjective (X := X) (p := p))]
    exact isCompact_univ

/-- Every `ClosedPointWedge` has a closed point. -/
instance closedPointWedge_hasClosedPoint {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] :
    HasClosedPoint (ClosedPointWedge X Y) :=
  ClosedPointWedge.hasClosedPoint

/-- The Sierpiński space `Prop` has a closed point (`False`). -/
instance sierpinski_hasClosedPoint : HasClosedPoint Prop :=
  hasClosedPoint_of_compactSpace_t0Space

/-- `OpenExtension X` always has a closed point. -/
instance openExtension_hasClosedPoint {X : Type*} [TopologicalSpace X] :
    HasClosedPoint (OpenExtension X) :=
  hasClosedPoint_openExtension

/-! ### Additional properties of `RightOrderOmegaOneTail` -/

/-- For nonempty `X`, `RightOrderOmegaOneTail X` is separable iff `X` is separable. -/
theorem rot_separableSpace_iff {X : Type*} [TopologicalSpace X] [Nonempty X] :
    SeparableSpace (RightOrderOmegaOneTail X) ↔ SeparableSpace X := by
  constructor
  · intro h
    obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
    refine ⟨⟨RightOrderOmegaOneTail.inl ⁻¹' D, hDc.preimage RightOrderOmegaOneTail.inl_injective,
      ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨z, hzU, hzD⟩ := hDd.inter_open_nonempty (RightOrderOmegaOneTail.inl '' U)
      (RightOrderOmegaOneTail.isOpenEmbedding_inl.isOpenMap U hUo) (hUne.image _)
    obtain ⟨x, hxU, rfl⟩ := hzU
    exact ⟨x, hxU, hzD⟩
  · intro h
    obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
    refine ⟨⟨RightOrderOmegaOneTail.inl '' D, hDc.image _, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hUo ⟨z, hzU⟩
    rcases z with x | α
    · obtain ⟨d, hdU, hdD⟩ := hDd.inter_open_nonempty (RightOrderOmegaOneTail.inl ⁻¹' U) hUo.1
        ⟨x, hzU⟩
      exact ⟨RightOrderOmegaOneTail.inl d, hdU, mem_image_of_mem _ hdD⟩
    · obtain ⟨x⟩ := ‹Nonempty X›
      obtain ⟨d, -, hdD⟩ := hDd.inter_open_nonempty univ isOpen_univ ⟨x, trivial⟩
      exact ⟨RightOrderOmegaOneTail.inl d, hUo.2.2 ⟨α, hzU⟩ d, mem_image_of_mem _ hdD⟩

/-- `RightOrderOmegaOneTail X` is first countable iff `X` is first countable. -/
theorem rot_firstCountableTopology_iff {X : Type*} [TopologicalSpace X] :
    FirstCountableTopology (RightOrderOmegaOneTail X) ↔ FirstCountableTopology X := by
  constructor
  · intro _
    exact RightOrderOmegaOneTail.isOpenEmbedding_inl.isInducing.firstCountableTopology
  · intro _
    refine ⟨fun z ↦ ?_⟩
    rcases z with x | α
    · change (𝓝 (RightOrderOmegaOneTail.inl x)).IsCountablyGenerated
      rw [← RightOrderOmegaOneTail.isOpenEmbedding_inl.map_nhds_eq x]
      exact inferInstance
    · have hnhds : 𝓝 (RightOrderOmegaOneTail.inr α : RightOrderOmegaOneTail X) =
          𝓟 (RightOrderOmegaOneTail.upTo α) := by
        refine le_antisymm ?_ ?_
        · exact le_principal_iff.2 ((RightOrderOmegaOneTail.isOpen_upTo α).mem_nhds
            (le_rfl : α ≤ α))
        · intro S hS
          obtain ⟨U, hUS, hUo, hαU⟩ := mem_nhds_iff.1 hS
          refine mem_principal.2 (Subset.trans ?_ hUS)
          intro w hw
          rcases w with x | β
          · exact hUo.2.2 ⟨α, hαU⟩ x
          · exact hUo.2.1 α β hw hαU
      change (𝓝 (RightOrderOmegaOneTail.inr α : RightOrderOmegaOneTail X)).IsCountablyGenerated
      rw [hnhds]
      exact Filter.isCountablyGenerated_principal _

/-- Every basic open set `RightOrderOmegaOneTail.upTo α` is compact. -/
theorem rot_isCompact_upTo {X : Type*} [TopologicalSpace X] (α : OmegaOne) :
    IsCompact (RightOrderOmegaOneTail.upTo (X := X) α) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  have hαmem : RightOrderOmegaOneTail.inr α ∈ RightOrderOmegaOneTail.upTo (X := X) α :=
    (le_rfl : α ≤ α)
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov hαmem)
  refine ⟨{i}, fun z hz ↦ mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  rcases z with x | β
  · exact (hUo i).2.2 ⟨α, hi⟩ x
  · exact (hUo i).2.1 α β hz hi

/-- `RightOrderOmegaOneTail X` is always weakly locally compact. -/
theorem rot_weaklyLocallyCompactSpace {X : Type*} [TopologicalSpace X] :
    WeaklyLocallyCompactSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with x | α
  · exact ⟨RightOrderOmegaOneTail.upTo ⊥, rot_isCompact_upTo ⊥,
      (RightOrderOmegaOneTail.isOpen_upTo ⊥).mem_nhds trivial⟩
  · exact ⟨RightOrderOmegaOneTail.upTo α, rot_isCompact_upTo α,
      (RightOrderOmegaOneTail.isOpen_upTo α).mem_nhds (le_rfl : α ≤ α)⟩

/-- `RightOrderOmegaOneTail X` is always sequentially compact (every sequence converges to some
tail point `inr β`). -/
theorem rot_seqCompactSpace {X : Type*} [TopologicalSpace X] :
    SeqCompactSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun f _ ↦ ?_⟩
  let S : Set OmegaOne := { α | ∃ n : ℕ, f n = RightOrderOmegaOneTail.inr α }
  have hSc : S.Countable := by
    have hsub : S ⊆ range (fun n : ℕ ↦ match f n with
        | Sum.inl _ => (⊥ : OmegaOne)
        | Sum.inr α => α) := by
      rintro α ⟨n, hn⟩
      exact ⟨n, by simp [hn, RightOrderOmegaOneTail.inr]⟩
    exact (countable_range _).mono hsub
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hSc
  refine ⟨RightOrderOmegaOneTail.inr β, trivial, id, strictMono_id, ?_⟩
  rw [tendsto_nhds]
  intro U hUo hβU
  refine Filter.Eventually.of_forall fun n ↦ ?_
  change f n ∈ U
  rcases hf : f n with x | α
  · exact hUo.2.2 ⟨β, hβU⟩ x
  · exact hUo.2.1 β α (hβ ⟨n, hf⟩) hβU

/-- `RightOrderOmegaOneTail X` is never σ-compact. -/
theorem rot_not_sigmaCompactSpace {X : Type*} [TopologicalSpace X] :
    ¬SigmaCompactSpace (RightOrderOmegaOneTail X) := fun _ ↦
  RightOrderOmegaOneTail.not_lindelofSpace (X := X) inferInstance

/-! ### Locally connected zero-dimensional spaces -/

/-- In a zero-dimensional space, every connected component of a point in an open set is contained in
that open set (since clopen sets form a basis). -/
theorem connectedComponent_subset_of_isOpen {X : Type*} [TopologicalSpace X]
    [ZeroDimensionalSpace X] {U : Set X} (hU : IsOpen U) {x : X}
    (hx : x ∈ U) : connectedComponent x ⊆ U := by
  obtain ⟨V, hVcl, hxV, hVU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hU
  exact Subset.trans (hVcl.connectedComponent_subset hxV) hVU

/-- A locally connected, zero-dimensional space with a countable family of connected components is
second countable. -/
private theorem secondCountableTopology_of_countable_components {X : Type*} [TopologicalSpace X]
    [LocallyConnectedSpace X] [ZeroDimensionalSpace X] {B : Set (Set X)} (hBc : B.Countable)
    (hBsub : ∀ s ∈ B, ∃ x : X, s = connectedComponent x)
    (hBcov : ∀ x : X, connectedComponent x ∈ B) : SecondCountableTopology X := by
  have hB : TopologicalSpace.IsTopologicalBasis B :=
    TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
      (fun s hs ↦ by
        obtain ⟨y, rfl⟩ := hBsub s hs
        exact isOpen_connectedComponent)
      (fun x U hxU hUo ↦ ⟨connectedComponent x, hBcov x, mem_connectedComponent,
        connectedComponent_subset_of_isOpen hUo hxU⟩)
  exact ⟨⟨B, hBc, hB.eq_generateFrom⟩⟩

/-- Every locally connected, zero-dimensional, separable space is second countable. -/
theorem secondCountableTopology_of_locallyConnected_zeroDimensional_separable {X : Type*}
    [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [SeparableSpace X] :
    SecondCountableTopology X := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  let B : Set (Set X) := connectedComponent '' D
  refine secondCountableTopology_of_countable_components (hDc.image _)
    (by rintro s ⟨d, -, rfl⟩; exact ⟨d, rfl⟩) (fun x ↦ ?_)
  obtain ⟨d, hdC, hdD⟩ := hDd.inter_open_nonempty (connectedComponent x) isOpen_connectedComponent
    ⟨x, mem_connectedComponent⟩
  exact ⟨d, hdD, (connectedComponent_eq hdC).symm⟩

/-- Every locally connected, zero-dimensional, Lindelöf space is second countable. -/
theorem secondCountableTopology_of_locallyConnected_zeroDimensional_lindelof {X : Type*}
    [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    SecondCountableTopology X := by
  obtain ⟨s, hsc, hscov⟩ := isLindelof_univ_iff.2 ‹LindelofSpace X› |>.elim_countable_subcover
    (fun x : X ↦ connectedComponent x) (fun _ ↦ isOpen_connectedComponent)
    (fun x _ ↦ mem_iUnion.2 ⟨x, mem_connectedComponent⟩)
  refine secondCountableTopology_of_countable_components (hsc.image _)
    (by rintro t ⟨y, -, rfl⟩; exact ⟨y, rfl⟩) (fun x ↦ ?_)
  obtain ⟨y, hys, hxy⟩ := mem_iUnion₂.1 (hscov (mem_univ x))
  exact ⟨y, hys, connectedComponent_eq hxy⟩

/-! ### Automation tactics -/

/-- Closes goals for rows realised by a finite sum. Duplicates the tactic `sumWitnessTac` pending
in pull request #358 (same contributor). -/
syntax "sweep30SumTac" : tactic

macro_rules
  | `(tactic| sweep30SumTac) => `(tactic| (
      repeat' apply And.intro
      all_goals first
        | exact not_preconnectedSpace_sum
        | exact not_pathPreconnectedSpace_sum
        | (simp only [t0Space_sum_iff, t1Space_sum_iff, t2Space_sum_iff, t25Space_sum_iff,
            regularSpace_sum_iff, completelyRegularSpace_sum_iff, normalSpace_sum_iff,
            completelyNormalSpace_sum_iff, perfectlyNormalSpace_sum_iff,
            locallyConnectedSpace_sum_iff, locallyPathConnectedSpace_sum_iff,
            totallyDisconnectedSpace_sum_iff, totallySeparatedSpace_sum_iff,
            zeroDimensionalSpace_sum_iff, firstCountableTopology_sum_iff,
            secondCountableTopology_sum_iff, TopologicalSpace.separableSpace_sum_iff,
            lindelofSpace_sum_iff, metrizableSpace_sum_iff, compactSpace_sum_iff,
            sigmaCompactSpace_sum_iff, countablyCompactSpace_sum_iff, seqCompactSpace_sum_iff,
            weaklyLocallyCompactSpace_sum_iff]
           repeat' apply And.intro
           all_goals first | infer_instance | tauto)))

/-- Closes goals for rows realised by iterated `ClosedPointWedge`, `PointBlowUp`, and
`OpenExtension`. -/
syntax "sweep30WedgeTac" : tactic

macro_rules
  | `(tactic| sweep30WedgeTac) => `(tactic| (
      repeat' apply And.intro
      all_goals (
        simp only [
          ClosedPointWedge.t0Space_iff, ClosedPointWedge.t1Space_iff,
          ClosedPointWedge.t2Space_iff, ClosedPointWedge.t25Space_iff,
          ClosedPointWedge.regularSpace_iff, ClosedPointWedge.completelyRegularSpace_iff,
          ClosedPointWedge.normalSpace_iff, ClosedPointWedge.completelyNormalSpace_iff,
          ClosedPointWedge.perfectlyNormalSpace_iff, ClosedPointWedge.preconnectedSpace_iff,
          ClosedPointWedge.pathPreconnectedSpace_iff, ClosedPointWedge.locallyConnectedSpace_iff,
          ClosedPointWedge.locallyPathConnectedSpace_iff,
          ClosedPointWedge.totallyDisconnectedSpace_iff,
          ClosedPointWedge.totallySeparatedSpace_iff, ClosedPointWedge.zeroDimensionalSpace_iff,
          ClosedPointWedge.firstCountableTopology_iff,
          ClosedPointWedge.secondCountableTopology_iff,
          ClosedPointWedge.separableSpace_iff, ClosedPointWedge.lindelofSpace_iff,
          ClosedPointWedge.metrizableSpace_iff, closedPointWedge_compactSpace_iff,
          ClosedPointWedge.sigmaCompactSpace_iff, ClosedPointWedge.countablyCompactSpace_iff,
          ClosedPointWedge.seqCompactSpace_iff, ClosedPointWedge.weaklyLocallyCompactSpace_iff,
          PointBlowUp.regularSpace_iff, PointBlowUp.completelyRegularSpace_iff,
          PointBlowUp.normalSpace_iff, PointBlowUp.completelyNormalSpace_iff,
          PointBlowUp.perfectlyNormalSpace_iff, PointBlowUp.preconnectedSpace_iff,
          PointBlowUp.pathPreconnectedSpace_iff, PointBlowUp.locallyConnectedSpace_iff,
          PointBlowUp.locallyPathConnectedSpace_iff, PointBlowUp.firstCountableTopology_iff,
          PointBlowUp.secondCountableTopology_iff, PointBlowUp.separableSpace_iff,
          PointBlowUp.lindelofSpace_iff, pointBlowUp_compactSpace_iff,
          PointBlowUp.sigmaCompactSpace_iff, PointBlowUp.countablyCompactSpace_iff,
          PointBlowUp.seqCompactSpace_iff, PointBlowUp.weaklyLocallyCompactSpace_iff,
          OpenExtension.t0Space_iff, OpenExtension.completelyNormalSpace_iff,
          OpenExtension.firstCountableTopology_iff, OpenExtension.secondCountableTopology_iff,
          OpenExtension.separableSpace_iff, OpenExtension.locallyConnectedSpace_iff,
          OpenExtension.locallyPathConnectedSpace_iff]
        repeat' apply And.intro
        all_goals first
          | infer_instance
          | exact PointBlowUp.not_t0Space
          | exact PointBlowUp.not_t1Space
          | exact PointBlowUp.not_t2Space
          | exact PointBlowUp.not_t25Space
          | exact PointBlowUp.not_metrizableSpace
          | exact OpenExtension.not_t1Space
          | exact OpenExtension.not_t2Space
          | exact OpenExtension.not_t25Space
          | exact OpenExtension.not_regularSpace
          | exact OpenExtension.not_completelyRegularSpace
          | exact OpenExtension.not_perfectlyNormalSpace
          | exact OpenExtension.not_metrizableSpace
          | tauto)))

end TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

end

end _Consolidated_012
