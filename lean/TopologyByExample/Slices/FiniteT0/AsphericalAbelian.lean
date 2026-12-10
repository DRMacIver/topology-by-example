/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Choose.Sum
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Slices.FiniteT0.Components
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Euler characteristic of finite unions of tori

Mayer–Vietoris gives the rational Betti numbers of finite products of circles
and splits homology along a clopen partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open scoped BigOperators

universe u

namespace TopologyByExample.FiniteT0

/-- The product of the indicated number of circles, with the zero-fold product a point. -/
def ProductOfCircles : ℕ → Type
  | 0 => Unit
  | n + 1 => Circle × ProductOfCircles n

noncomputable instance productOfCirclesTopology : (n : ℕ) → TopologicalSpace (ProductOfCircles n)
  | 0 => inferInstanceAs (TopologicalSpace Unit)
  | n + 1 => @instTopologicalSpaceProd _ _ inferInstance (productOfCirclesTopology n)

/-- The product of circles is path connected. -/
theorem productOfCircles_pathConnected (n : ℕ) : PathConnectedSpace (ProductOfCircles n) := by
  induction n with
  | zero => exact inferInstanceAs (PathConnectedSpace Unit)
  | succ n ih =>
    let : PathConnectedSpace (ProductOfCircles n) := ih
    let : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0
    let : PathConnectedSpace Circle :=
      pathConnectedSpace_of_homotopyEquiv circleHomeomorphEuclSphereOne.toHomotopyEquiv
    exact inferInstanceAs (PathConnectedSpace (Circle × ProductOfCircles n))

/-- The singular Betti number in a fixed degree. -/
noncomputable def rationalBetti (X : Type*) [TopologicalSpace X] (n : ℕ) : ℕ :=
  Module.finrank ℚ (SingularHomology ℚ X n)

/-- The rational Euler sum truncated at the given bound. -/
noncomputable def rationalEulerSum (X : Type*) [TopologicalSpace X] (N : ℕ) : ℤ :=
  ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (rationalBetti X n : ℤ)

/-- Homology of a product of finitely many circles is finite-dimensional in each degree. -/
theorem productOfCircles_finiteHomology (r n : ℕ) :
    Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles r) n) := by
  induction r generalizing n with
  | zero =>
    cases n with
    | zero =>
      exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv (X := Unit) ℚ).symm
    | succ n =>
      let : Subsingleton (SingularHomology ℚ Unit (n + 1)) :=
        contractible_singularHomology_subsingleton ℚ (by omega)
      exact inferInstanceAs (Module.Finite ℚ (SingularHomology ℚ Unit (n + 1)))
  | succ r ih =>
    cases n with
    | zero =>
      let : PathConnectedSpace (ProductOfCircles (r + 1)) :=
        productOfCircles_pathConnected _
      exact Module.Finite.equiv
        (pathConnectedSingularHomologyZeroEquiv (X := ProductOfCircles (r + 1)) ℚ).symm
    | succ n =>
      let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles r) (n + 1)) := ih _
      let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles r) n) := ih _
      exact Module.Finite.equiv (singularHomologyCircleProdSuccEquiv ℚ
        (ProductOfCircles r) n).symm

/-- Rational Betti numbers of an iterated product of circles satisfy Pascal's formula. -/
theorem rationalBetti_productOfCircles (r n : ℕ) :
    rationalBetti (ProductOfCircles r) n = r.choose n := by
  induction r generalizing n with
  | zero =>
    cases n with
    | zero =>
      change Module.finrank ℚ (SingularHomology ℚ Unit 0) = 1
      simpa using (pathConnectedSingularHomologyZeroEquiv (X := Unit) ℚ).finrank_eq
    | succ n =>
      let : Subsingleton (SingularHomology ℚ Unit (n + 1)) :=
        contractible_singularHomology_subsingleton ℚ (by omega)
      change Module.finrank ℚ (SingularHomology ℚ Unit (n + 1)) = 0
      exact Module.finrank_eq_zero_of_subsingleton _ _
  | succ r ih =>
    cases n with
    | zero =>
      let : PathConnectedSpace (ProductOfCircles (r + 1)) := productOfCircles_pathConnected _
      simpa [rationalBetti] using
        (pathConnectedSingularHomologyZeroEquiv (X := ProductOfCircles (r + 1)) ℚ).finrank_eq
    | succ n =>
      let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles r) (n + 1)) :=
        productOfCircles_finiteHomology _ _
      let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles r) n) :=
        productOfCircles_finiteHomology _ _
      change rationalBetti (Circle × ProductOfCircles r) (n + 1) = _
      rw [rationalBetti, (singularHomologyCircleProdSuccEquiv ℚ (ProductOfCircles r) n).finrank_eq,
        Module.finrank_prod, ← rationalBetti, ← rationalBetti, ih, ih, Nat.choose_succ_succ]
      exact Nat.add_comm ..

/-- A torus has Euler characteristic zero in positive rank and one in rank zero. -/
theorem rationalEulerSum_productOfCircles (r N : ℕ) (h : r < N) :
    rationalEulerSum (ProductOfCircles r) N = if r = 0 then 1 else 0 := by
  have hle : r + 1 ≤ N := h
  simp only [rationalEulerSum, rationalBetti_productOfCircles]
  rw [← Finset.sum_range_add_sum_Ico
    (fun n ↦ (-1 : ℤ) ^ n * (r.choose n : ℤ)) hle]
  have hz : (∑ n ∈ Finset.Ico (r + 1) N, (-1 : ℤ) ^ n * (r.choose n : ℤ)) = 0 :=
    Finset.sum_eq_zero fun n hn ↦ by
      rw [Nat.choose_eq_zero_of_lt (by have := (Finset.mem_Ico.mp hn).1; omega)]
      simp
  rw [hz, add_zero]
  exact Int.alternating_sum_range_choose

/-- A disjoint open cover induces a product splitting in every singular homology degree. -/
noncomputable def singularHomologyOpenSplit (R : Type) [CommRing R]
    {X : Type*} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hcover : U ∪ V = univ) (hd : Disjoint U V) (n : ℕ) :
    (SingularHomology R U n × SingularHomology R V n) ≃ₗ[R] SingularHomology R X n := by
  let : IsEmpty (U ∩ V : Set X) :=
    ⟨fun ⟨x, hx⟩ ↦ Set.disjoint_left.mp hd hx.1 hx.2⟩
  refine LinearEquiv.ofBijective (mayerVietorisOut R U V n) ⟨?_, ?_⟩
  · intro p q hpq
    have h0 : mayerVietorisOut R U V n (p - q) = 0 := by rw [map_sub, hpq, sub_self]
    obtain ⟨c, hc⟩ := (mayerVietoris_exact_mid R hU hV hcover n (p - q)).mp h0
    have : Subsingleton (SingularHomology R (U ∩ V : Set X) n) :=
      isEmpty_singularHomology_subsingleton R n
    rw [Subsingleton.elim c 0, map_zero] at hc
    exact sub_eq_zero.mp hc.symm
  · cases n with
    | zero => exact mayerVietoris_surjective_zero R hU hV hcover
    | succ n =>
      intro z
      have : Subsingleton (SingularHomology R (U ∩ V : Set X) n) :=
        isEmpty_singularHomology_subsingleton R n
      exact (mayerVietoris_exact_right R hU hV hcover n z).mp (Subsingleton.elim _ _)

private def subtypePreimageHomeomorph {X : Type*} [TopologicalSpace X] {A W : Set X}
    (h : A ⊆ W) : ((↑) ⁻¹' A : Set W) ≃ₜ A where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- Betti numbers add over a finite disjoint family of open subspaces. -/
theorem rationalBetti_iUnion_finset {ι X : Type*} [TopologicalSpace X]
    (part : ι → Set X) (ho : ∀ i, IsOpen (part i))
    (hd : Pairwise (fun i j ↦ Disjoint (part i) (part j)))
    (t : Finset ι) (n : ℕ) (hf : ∀ i ∈ t, Module.Finite ℚ (SingularHomology ℚ (part i) n)) :
    Module.Finite ℚ (SingularHomology ℚ (⋃ i ∈ t, part i) n) ∧
      rationalBetti (⋃ i ∈ t, part i) n = ∑ i ∈ t, rationalBetti (part i) n := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    have hempty : (⋃ i ∈ (∅ : Finset ι), part i) = ∅ := by simp
    rw [hempty, Finset.sum_empty]
    let : Subsingleton (SingularHomology ℚ (∅ : Set X) n) :=
      isEmpty_singularHomology_subsingleton ℚ n
    exact ⟨inferInstance, Module.finrank_eq_zero_of_subsingleton _ _⟩
  | @insert i t hi ih =>
    let A : Set X := part i
    let B : Set X := ⋃ j ∈ t, part j
    let W : Set X := ⋃ j ∈ insert i t, part j
    have heq : W = A ∪ B := by simp [W, A, B, Finset.set_biUnion_insert]
    have ha : A ⊆ W := heq.symm ▸ subset_union_left
    have hb : B ⊆ W := heq.symm ▸ subset_union_right
    have hAB : Disjoint A B := Set.disjoint_left.mpr fun x hx hy ↦ by
      obtain ⟨j, hmem⟩ := mem_iUnion.mp hy
      obtain ⟨hj, hxj⟩ := mem_iUnion.mp hmem
      exact Set.disjoint_left.mp (hd (by rintro rfl; exact hi hj)) hx hxj
    let A' : Set W := (↑) ⁻¹' A
    let B' : Set W := (↑) ⁻¹' B
    have hA' : IsOpen A' := (ho i).preimage continuous_subtypeVal
    have hB' : IsOpen B' := (isOpen_biUnion fun j _ ↦ ho j).preimage continuous_subtypeVal
    have hW : A' ∪ B' = univ := eq_univ_of_forall fun x ↦ by
      change (x : X) ∈ A ∪ B
      rw [← heq]
      exact x.property
    have hd' : Disjoint A' B' := hAB.preimage _
    obtain ⟨hfinite, hsum⟩ := ih fun j hj ↦ hf j (Finset.mem_insert_of_mem hj)
    let : Module.Finite ℚ (SingularHomology ℚ A n) := hf i (Finset.mem_insert_self i t)
    let : Module.Finite ℚ (SingularHomology ℚ B n) := hfinite
    let eA := Homeomorph.singularHomologyEquiv ℚ (subtypePreimageHomeomorph ha) n
    let eB := Homeomorph.singularHomologyEquiv ℚ (subtypePreimageHomeomorph hb) n
    let e : (SingularHomology ℚ A n × SingularHomology ℚ B n) ≃ₗ[ℚ]
        SingularHomology ℚ W n :=
      (eA.symm.prodCongr eB.symm).trans (singularHomologyOpenSplit ℚ hA' hB' hW hd' n)
    constructor
    · exact Module.Finite.equiv e
    · change rationalBetti W n = _
      calc
        rationalBetti W n = rationalBetti A n + rationalBetti B n := by
          rw [rationalBetti, ← e.finrank_eq, Module.finrank_prod]
          rfl
        _ = ∑ j ∈ insert i t, rationalBetti (part j) n := by
          rw [Finset.sum_insert hi, ← hsum]

/-- The clopen fibre over an index of the path-component quotient. -/
def pathComponentFiber {X : Type*} [TopologicalSpace X] (c : ZerothHomotopy X) : Set X :=
  ZerothHomotopy.mk ⁻¹' {c}

/-- Over the component of a chosen point, the quotient fibre is its path component. -/
theorem pathComponentFiber_mk {X : Type*} [TopologicalSpace X] (x : X) :
    pathComponentFiber (ZerothHomotopy.mk x) = pathComponent x :=
  ZerothHomotopy.preimage_singleton_eq_pathComponent x

/-- The rational Betti number of an Alexandrov space with finitely many path components
is the sum of the Betti numbers of those components, when each is finite-dimensional. -/
theorem rationalBetti_eq_sum_pathComponentFiber {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] [Fintype (ZerothHomotopy X)] (n : ℕ)
    (hf : ∀ c : ZerothHomotopy X, Module.Finite ℚ (SingularHomology ℚ (pathComponentFiber c) n)) :
    rationalBetti X n = ∑ c : ZerothHomotopy X, rationalBetti (pathComponentFiber c) n := by
  have ho (c : ZerothHomotopy X) : IsOpen (pathComponentFiber c) := by
    obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
    rw [pathComponentFiber_mk]
    exact (isClopen_pathComponent x).isOpen
  have hd : Pairwise (fun c d : ZerothHomotopy X ↦
      Disjoint (pathComponentFiber c) (pathComponentFiber d)) := by
    intro c d h
    exact (disjoint_singleton.mpr h).preimage _
  have hcover : (⋃ c ∈ (Finset.univ : Finset (ZerothHomotopy X)), pathComponentFiber c) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨ZerothHomotopy.mk x, mem_iUnion.2
      ⟨Finset.mem_univ _, mem_singleton _⟩⟩
  let e := (Homeomorph.setCongr hcover).trans (Homeomorph.Set.univ X)
  calc
    rationalBetti X n = rationalBetti (⋃ c ∈ (Finset.univ : Finset (ZerothHomotopy X)),
        pathComponentFiber c) n := (Homeomorph.singularHomologyEquiv ℚ e n).finrank_eq.symm
    _ = _ := (rationalBetti_iUnion_finset pathComponentFiber ho hd Finset.univ n
      (fun c _ ↦ hf c)).2

/-- A sharp form of the remaining comparison needed for the Euler obstruction.
Each path component has the rational Betti numbers of a torus of some finite rank.
This contains no assertion about Euler characteristic or H-spaces. -/
def RationalTorusBettiProfiles (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ r : ZerothHomotopy X → ℕ,
    ∀ c : ZerothHomotopy X, ∀ n : ℕ,
      Module.Finite ℚ (SingularHomology ℚ (pathComponentFiber c) n) ∧
      rationalBetti (pathComponentFiber c) n = (r c).choose n

/-- A degree bound can be increased without changing the Euler sum if homology vanishes
above the original bound. -/
theorem rationalEulerSum_eq_of_vanish {X : Type*} [TopologicalSpace X] {N M : ℕ} (h : N ≤ M)
    (hv : ∀ n, N ≤ n → Subsingleton (SingularHomology ℚ X n)) :
    rationalEulerSum X M = rationalEulerSum X N := by
  unfold rationalEulerSum
  rw [← Finset.sum_range_add_sum_Ico _ h]
  have hz : (∑ n ∈ Finset.Ico N M, (-1 : ℤ) ^ n * (rationalBetti X n : ℤ)) = 0 := by
    apply Finset.sum_eq_zero
    intro n hn
    let : Subsingleton (SingularHomology ℚ X n) := hv n (Finset.mem_Ico.mp hn).1
    simp [rationalBetti, Module.finrank_eq_zero_of_subsingleton]
  rw [hz, add_zero]

/-- With the component Betti comparison, a finite T₀ H-space has nonzero Euler
characteristic. Stong's theorem supplies a contractible component. -/
theorem not_eulerCharacteristicZeroSpace_of_torusBettiProfiles {X : Type*}
    [TopologicalSpace X] [Finite X] [T0Space X]
    (hbetti : RationalTorusBettiProfiles X) (hh : AdmitsHSpaceStructure X) :
    ¬ EulerCharacteristicZeroSpace X := by
  classical
  let : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  obtain ⟨r, hr⟩ := hbetti
  obtain ⟨x, hx⟩ := exists_contractible_pathComponent hh
  let c := ZerothHomotopy.mk x
  have hz : r c = 0 := by
    have : ContractibleSpace (pathComponent x) := hx
    have hsub : Subsingleton (SingularHomology ℚ (pathComponentFiber c) 1) := by
      rw [show pathComponentFiber c = pathComponent x from pathComponentFiber_mk x]
      exact contractible_singularHomology_subsingleton ℚ (by decide)
    let : Subsingleton (SingularHomology ℚ (pathComponentFiber c) 1) := hsub
    have h := (hr c 1).2
    unfold rationalBetti at h
    rw [Module.finrank_eq_zero_of_subsingleton, Nat.choose_one_right] at h
    exact h.symm
  rintro ⟨N, hvanish, _, heuler⟩
  let M := N + (∑ i : ZerothHomotopy X, r i) + 1
  have hNM : N ≤ M := by dsimp [M]; omega
  have hrM (i : ZerothHomotopy X) : r i < M := by
    have hle : r i ≤ ∑ j : ZerothHomotopy X, r j :=
      Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _) (Finset.mem_univ i)
    dsimp [M]
    omega
  have hsum : rationalEulerSum X M = ∑ i : ZerothHomotopy X, if r i = 0 then 1 else 0 := by
    unfold rationalEulerSum
    simp_rw [rationalBetti_eq_sum_pathComponentFiber _ (fun i ↦ (hr i _).1), Nat.cast_sum,
      Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    simp_rw [(hr _ _).2]
    simpa only [rationalEulerSum, rationalBetti_productOfCircles] using
      rationalEulerSum_productOfCircles (r i) M (hrM i)
  have hEulerM : rationalEulerSum X M = 0 :=
    (rationalEulerSum_eq_of_vanish hNM hvanish).trans heuler
  have hle : (if r c = 0 then 1 else 0 : ℤ) ≤
      ∑ i : ZerothHomotopy X, if r i = 0 then 1 else 0 :=
    Finset.single_le_sum (f := fun i ↦ if r i = 0 then (1 : ℤ) else 0)
      (fun i _ ↦ by by_cases hi : r i = 0 <;> simp [hi]) (Finset.mem_univ c)
  rw [hz, ite_eq_left rfl, ← hsum, hEulerM] at hle
  omega

/-- Componentwise homology comparison followed by a torus homotopy model gives the
required Betti profiles. The comparison can come from the finite order complex. -/
theorem rationalTorusBettiProfiles_of_models {X : Type u} [TopologicalSpace X]
    {Y : ZerothHomotopy X → Type u} [∀ c, TopologicalSpace (Y c)]
    (comparison : ∀ c n, Nonempty (SingularHomology ℚ (pathComponentFiber c) n ≃ₗ[ℚ]
      SingularHomology ℚ (Y c) n))
    (torus : ∀ c, ∃ r,
      Nonempty (ContinuousMap.HomotopyEquiv (Y c) (ULift.{u} (ProductOfCircles r)))) :
    RationalTorusBettiProfiles X := by
  classical
  choose r hr using torus
  refine ⟨r, fun c n ↦ ?_⟩
  let e : SingularHomology ℚ (pathComponentFiber c) n ≃ₗ[ℚ]
      SingularHomology ℚ (ProductOfCircles (r c)) n :=
    (comparison c n).some.trans ((homotopyEquivSingularHomologyEquiv ℚ (hr c).some n).trans
      (singularHomologyULiftEquiv ℚ (ProductOfCircles (r c)) n).symm)
  let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles (r c)) n) :=
    productOfCircles_finiteHomology _ _
  exact ⟨Module.Finite.equiv e.symm, e.finrank_eq.trans (rationalBetti_productOfCircles _ _)⟩

/-- A finite product of circles is aspherical. -/
theorem productOfCircles_aspherical (r : ℕ) : AsphericalSpace (ProductOfCircles r) := by
  induction r with
  | zero => exact CWComplexes.contractible_aspherical (X := Unit)
  | succ r ih =>
    let : PathConnectedSpace (ProductOfCircles r) := productOfCircles_pathConnected r
    exact (CWComplexes.prod_aspherical_iff (X := Circle) (Y := ProductOfCircles r)).mpr
      ⟨CWManifolds.circle_aspherical, ih⟩

/-- The fundamental group of an r-fold product of circles is the integer lattice of rank r. -/
theorem productOfCircles_fundamentalGroup (r : ℕ) (x : ProductOfCircles r) :
    Nonempty (FundamentalGroup (ProductOfCircles r) x ≃* Multiplicative (Fin r → ℤ)) := by
  induction r with
  | zero =>
    change Unit at x
    let : SimplyConnectedSpace Unit := inferInstance
    have hs : Subsingleton (FundamentalGroup Unit x) := inferInstance
    change Nonempty (FundamentalGroup Unit x ≃* Multiplicative (Fin 0 → ℤ))
    exact ⟨{ toFun := fun _ ↦ 1
             invFun := fun _ ↦ 1
             left_inv := fun _ ↦ hs.elim _ _
             right_inv := fun _ ↦ Subsingleton.elim _ _
             map_mul' := fun _ _ ↦ Subsingleton.elim _ _ }⟩
  | succ r ih =>
    change Circle × ProductOfCircles r at x
    rcases x with ⟨x, y⟩
    obtain ⟨eX⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int x
    obtain ⟨eY⟩ := ih y
    let finish : Multiplicative ℤ × Multiplicative (Fin r → ℤ) ≃*
        Multiplicative (Fin (r + 1) → ℤ) :=
      { toEquiv := Fin.consEquiv (fun _ ↦ ℤ)
        map_mul' := fun a b ↦ by
          change Fin.cons (α := fun _ : Fin (r + 1) ↦ ℤ)
              (Multiplicative.toAdd (a * b).1) (Multiplicative.toAdd (a * b).2) =
            (fun i ↦ Fin.cons (α := fun _ : Fin (r + 1) ↦ ℤ)
              (Multiplicative.toAdd a.1) (Multiplicative.toAdd a.2) i +
              Fin.cons (α := fun _ : Fin (r + 1) ↦ ℤ)
                (Multiplicative.toAdd b.1) (Multiplicative.toAdd b.2) i)
          funext i
          refine Fin.cases ?_ (fun j ↦ ?_) i
          · simp
          · simp }
    exact ⟨(CWComplexes.prodFundamentalGroupMulEquiv x y).trans
      ((eX.prodCongr eY).trans finish)⟩

/-- An iterated product of circles is a CW complex. -/
theorem productOfCircles_cwComplex (r : ℕ) : CWComplexSpace (ProductOfCircles r) := by
  induction r with
  | zero =>
    change CWComplexSpace Unit
    exact ⟨inferInstance, ⟨inferInstance⟩⟩
  | succ r ih =>
    let : CWComplexSpace Circle := CWManifolds.circle_cwComplexSpace
    let : CWComplexSpace (ProductOfCircles r) := ih
    exact CWComplexes.prod_cwComplex_of_locallyCompact_left
      (X := Circle) (Y := ProductOfCircles r)

/-- Uniqueness of the connected aspherical CW homotopy type with prescribed fundamental group.
This is the classical CW theorem of uniqueness for K(G,1) spaces. -/
def ConnectedAsphericalCWUniqueness : Prop :=
  ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] [CWComplexSpace X] [CWComplexSpace Y]
    [AsphericalSpace X] [AsphericalSpace Y] (x : X) (y : Y),
    Nonempty (FundamentalGroup X x ≃* FundamentalGroup Y y) →
      Nonempty (ContinuousMap.HomotopyEquiv X Y)

/-- The CW uniqueness theorem identifies an aspherical CW complex with lattice fundamental
group with the corresponding product of circles. -/
theorem nonempty_homotopyEquiv_productOfCircles_of_lattice
    (huniq : ConnectedAsphericalCWUniqueness.{u})
    {X : Type u} [TopologicalSpace X] [PathConnectedSpace X] [CWComplexSpace X] [AsphericalSpace X]
    (r : ℕ) (x : X) (hlat : Nonempty (FundamentalGroup X x ≃* Multiplicative (Fin r → ℤ))) :
    Nonempty (ContinuousMap.HomotopyEquiv X (ULift.{u} (ProductOfCircles r))) := by
  let : PathConnectedSpace (ProductOfCircles r) := productOfCircles_pathConnected r
  let e : ULift.{u} (ProductOfCircles r) ≃ₜ ProductOfCircles r := Homeomorph.ulift
  let : PathConnectedSpace (ULift.{u} (ProductOfCircles r)) :=
    e.symm.surjective.pathConnectedSpace e.symm.continuous
  let : CWComplexSpace (ProductOfCircles r) := productOfCircles_cwComplex r
  let : CWComplexSpace (ULift.{u} (ProductOfCircles r)) := cwComplexSpace_of_homeomorph e.symm
  let : AsphericalSpace (ProductOfCircles r) := productOfCircles_aspherical r
  let : AsphericalSpace (ULift.{u} (ProductOfCircles r)) := asphericalSpace_of_homeomorph e.symm
  obtain ⟨elat⟩ := hlat
  obtain ⟨y⟩ := (inferInstance : Nonempty (ULift.{u} (ProductOfCircles r)))
  obtain ⟨etor⟩ := productOfCircles_fundamentalGroup r (e y)
  exact huniq X _ x y ⟨elat.trans (etor.symm.trans (Homeomorph.fundamentalGroupMulEquiv e y).symm)⟩

end TopologyByExample.FiniteT0
