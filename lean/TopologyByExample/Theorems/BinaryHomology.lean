/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.Connectedness
import Mathlib.RingTheory.Finiteness.Prod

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
