/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Audit
public import TopologyByExample.Spaces.CWManifoldBase

/-!
# Easy exclusions for the homotopy coordinates of finite T₀ spaces

Exclusion rules over the 32 finite T₀ coordinates whose proofs are short:

* `contentRules`: implications between the homotopy and homology properties that hold for all
  topological spaces (simply connected spaces have trivial fundamental groups and first
  homology, acyclic spaces are rationally acyclic with torsion-free homology, and so on), read
  on finite T₀ spaces, where connected spaces are path-connected;
* `emptyRules`: the empty space is not simply connected, acyclic or rationally acyclic, and its
  homology vanishes;
* `groupRules`: a finite torsion-free group is trivial, so finite torsion-free fundamental groups
  are abelian, and by the degree-one Hurewicz theorem on each path component they give trivial
  first homology;
* `componentRules`: in a normal finite T₀ space every path component has a least point, and in
  an extremally disconnected one a greatest point, so every path component is contractible; the
  higher homotopy groups and the fundamental groups vanish and the integral homology is free;
* `torusRules`: a connected aspherical space with abelian infinite fundamental group has the
  rational homology of a torus of positive rank, hence Euler characteristic zero; a nonempty
  aspherical space with finite torsion-free fundamental groups has acyclic path components,
  hence nonzero Euler characteristic.

## Main results

* `contractibleSpace_pathComponent_of_normalSpace`,
  `contractibleSpace_pathComponent_of_extremallyDisconnected`
* `asphericalSpace_of_contractible_pathComponent`,
  `torsionFreeHomology_of_contractible_pathComponent`,
  `trivialFirstHomology_of_fundamentalGroup_subsingleton`
* `eulerCharacteristicZeroSpace_of_aspherical_abelian_infinite`,
  `not_eulerCharacteristicZeroSpace_of_aspherical_finite_torsionFree`
* `easyRules`: the rules above, as `ExclusionRule True`s.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.FinitePoset.FullUpperBoundEasy

variable {X : Type u} [TopologicalSpace X]

/-! ### Finite spaces -/

theorem locallyPathConnectedSpace [Finite X] [T0Space X] : LocallyPathConnectedSpace X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  infer_instance

theorem pathPreconnectedSpace [Finite X] [T0Space X] [PreconnectedSpace X] :
    PathPreconnectedSpace X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  exact FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance

/-! ### Contractible path components -/

/-- A space is contractible if some point specializes to every point (a point lying in every
nonempty open set). -/
theorem contractibleSpace_of_specializes_forall (a : X) (h : ∀ x, a ⤳ x) :
    ContractibleSpace X := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({0} : Set I)
  have hS : IsClosed S := isClosed_singleton.preimage continuous_fst
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨a, ⟨{
    toFun := S.piecewise Prod.snd (fun _ ↦ a)
    continuous_toFun := hS.continuous_piecewise_of_specializes continuous_snd
      continuous_const (fun x ↦ h x.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise] }⟩⟩

/-- In a normal finite T₀ space every path component has a least point, so it is
contractible. -/
theorem contractibleSpace_pathComponent_of_normalSpace [Finite X] [T0Space X] [NormalSpace X]
    (x : X) : ContractibleSpace (pathComponent x) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  have h := (FiniteT0.normalSpace_iff_unique_minimum_below (X := X)).mp ‹_›
  obtain ⟨m, hmx, hm⟩ := Finite.exists_le_minimal (p := fun _ : X ↦ True) trivial (a := x)
  have hm' : IsMin m := fun y hy ↦ hm.2 trivial hy
  have hlow : IsLowerSet (Ici m) := fun a b hba ha ↦ by
    obtain ⟨n, hnb, hn⟩ := Finite.exists_le_minimal (p := fun _ : X ↦ True) trivial (a := b)
    have hn' : IsMin n := fun y hy ↦ hn.2 trivial hy
    rw [mem_Ici, h a m n hm' hn' ha (hnb.trans hba)]
    exact hnb
  have hcl : IsClopen (Ici m) := ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr hlow,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici m)⟩
  have hsub : pathComponent x ⊆ Ici m := fun y hy ↦
    hcl.connectedComponent_subset hmx (pathComponent_subset_component x hy)
  have hmS : m ∈ pathComponent x :=
    ((Topology.IsUpperSet.specializes_iff_le.mpr hmx).joinedIn (F := univ) (mem_univ _)
      (mem_univ _)).joined
  exact FinitePoset.contractibleSpace_of_forall_specializes ⟨m, hmS⟩ fun y ↦
    (subtype_specializes_iff y ⟨m, hmS⟩).2
      (Topology.IsUpperSet.specializes_iff_le.mpr (hsub y.property))

/-- In an extremally disconnected finite T₀ space every path component has a greatest point,
so it is contractible. -/
theorem contractibleSpace_pathComponent_of_extremallyDisconnected [Finite X] [T0Space X]
    [ExtremallyDisconnected X] (x : X) : ContractibleSpace (pathComponent x) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  have h := (FiniteT0.extremallyDisconnected_iff_unique_maximum_above (X := X)).mp ‹_›
  obtain ⟨M, hxM, hM⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) trivial (a := x)
  have hM' : IsMax M := fun y hy ↦ hM.2 trivial hy
  have hup : IsUpperSet (Iic M) := fun a b hab ha ↦ by
    obtain ⟨M', hbM', hM''⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) trivial (a := b)
    have hm : IsMax M' := fun y hy ↦ hM''.2 trivial hy
    rw [mem_Iic, h a M M' hM' hm ha (hab.trans hbM')]
    exact hbM'
  have hcl : IsClopen (Iic M) := ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr
    (IsLowerSet.Iic M), Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hup⟩
  have hsub : pathComponent x ⊆ Iic M := fun y hy ↦
    hcl.connectedComponent_subset hxM (pathComponent_subset_component x hy)
  have hMS : M ∈ pathComponent x :=
    ((Topology.IsUpperSet.specializes_iff_le.mpr hxM).joinedIn (F := univ) (mem_univ _)
      (mem_univ _)).joined.symm
  exact contractibleSpace_of_specializes_forall ⟨M, hMS⟩ fun y ↦
    (subtype_specializes_iff ⟨M, hMS⟩ y).2
      (Topology.IsUpperSet.specializes_iff_le.mpr (hsub y.property))

/-- A locally path-connected space whose path components are contractible is aspherical: a
generalized loop stays in the path component of its basepoint, where it is null-homotopic. -/
theorem asphericalSpace_of_contractible_pathComponent [LocallyPathConnectedSpace X]
    (h : ∀ x : X, ContractibleSpace (pathComponent x)) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ ?_⟩⟩
  obtain ⟨p, rfl⟩ := Quotient.exists_rep a
  obtain ⟨q, rfl⟩ := Quotient.exists_rep b
  let S := pathComponent x
  have hS : IsClopen S := IsClopen.pathComponent x
  let e : S := ⟨x, mem_pathComponent_self x⟩
  let r := FiniteT0.clopenRetraction hS e
  let i : C(S, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have t0 : (fun _ ↦ 0 : Fin n → I) ∈ Cube.boundary (Fin n) := ⟨⟨0, by omega⟩, Or.inl rfl⟩
  have hmem (g : GenLoop (Fin n) X x) (t : Fin n → I) : g t ∈ S := by
    have hpre : IsClopen (g.val ⁻¹' S) := hS.preimage g.val.continuous
    have hu : g.val ⁻¹' S = univ := hpre.eq_univ ⟨_, show g.val _ ∈ S by
      rw [show g.val _ = x from g.property _ t0]; exact mem_pathComponent_self x⟩
    change t ∈ g.val ⁻¹' S
    rw [hu]
    exact mem_univ t
  let lift (g : GenLoop (Fin n) X x) : GenLoop (Fin n) S e :=
    ⟨r.comp g.val, fun t ht ↦ Subtype.ext (by
      change (r (g t)).val = x
      rw [show g t = (⟨g t, hmem g t⟩ : S).val from rfl,
        FiniteT0.clopenRetraction_apply_subtype]
      exact g.property t ht)⟩
  have hback (g : GenLoop (Fin n) X x) : i.comp (lift g).val = g.val := by
    apply ContinuousMap.ext
    intro t
    change (r (g t)).val = g t
    rw [show g t = (⟨g t, hmem g t⟩ : S).val from rfl,
      FiniteT0.clopenRetraction_apply_subtype]
  have := h x
  have hasph : AsphericalSpace S := CWComplexes.contractible_aspherical
  obtain ⟨H⟩ := Quotient.exact
    ((hasph.out e n hn).elim (Quotient.mk _ (lift p)) (Quotient.mk _ (lift q)))
  apply Quotient.sound
  exact ⟨(H.compContinuousMap i).cast (hback p) (hback q)⟩

/-- A locally path-connected space whose path components are contractible has trivial
fundamental groups. -/
theorem fundamentalGroup_subsingleton_of_contractible_pathComponent [LocallyPathConnectedSpace X]
    (h : ∀ x : X, ContractibleSpace (pathComponent x)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  have := h x
  have : SimplyConnectedSpace (pathComponent x) := inferInstance
  have hsub : Subsingleton
      (FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩) := by
    refine ⟨fun p q ↦ ?_⟩
    rcases p with ⟨p⟩; rcases q with ⟨q⟩
    congr 1
    exact Quotient.inductionOn₂ p q fun γ₁ γ₂ ↦ Quotient.sound
      (SimplyConnectedSpace.paths_homotopic γ₁ γ₂)
  exact (FiniteT0.pathComponentFundamentalGroupEquiv x).symm.injective.subsingleton

/-- In a finite space whose fundamental groups are trivial, the first homology vanishes: on each
path component it is the abelianized fundamental group. -/
theorem trivialFirstHomology_of_fundamentalGroup_subsingleton [Finite X]
    [LocallyPathConnectedSpace X] (h : ∀ x : X, Subsingleton (FundamentalGroup X x)) :
    TrivialFirstHomologySpace X :=
  ⟨FiniteT0.singularHomology_subsingleton_of_pathComponent ℤ 1 fun x ↦ by
    have := h x
    have : Subsingleton (Group.Abelianization (FundamentalGroup X x)) :=
      (Group.Abelianization.surjective_of _).subsingleton
    exact (FiniteT0.hurewiczH1PathComponent x).symm.injective.subsingleton⟩

/-- A finite space whose path components are contractible has free, hence torsion-free,
integral homology. -/
theorem torsionFreeHomology_of_contractible_pathComponent [Finite X]
    [LocallyPathConnectedSpace X] (h : ∀ x : X, ContractibleSpace (pathComponent x)) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n c k hk hc ↦ ?_⟩
  have : Module.Free ℤ (SingularHomology ℤ X n) :=
    FiniteT0.singularHomology_free_of_pathComponent ℤ n fun x ↦ by
      have := h x
      rcases n with _ | n
      · exact Module.Free.of_equiv (pathConnectedSingularHomologyZeroEquiv ℤ).symm
      · have := (CWComplexes.contractible_acyclic (X := pathComponent x)).vanish (n + 1)
          (by omega)
        exact Module.Free.of_subsingleton _ _
  have hz := (Nat.cast_smul_eq_nsmul ℤ k c).trans hc
  exact (smul_eq_zero.mp hz).resolve_left (Int.natCast_ne_zero.mpr hk)

/-- A finite space whose path components are contractible has all eight homotopy and homology
properties that hold for a point (except simple connectivity and the acyclicity properties,
which fail when it is disconnected or empty). -/
theorem homotopyProperties_of_contractible_pathComponent [Finite X] [T0Space X]
    (h : ∀ x : X, ContractibleSpace (pathComponent x)) :
    AsphericalSpace X ∧ AbelianFundamentalGroupSpace X ∧ FiniteFundamentalGroupSpace X ∧
      TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeHomologySpace X ∧
      TrivialFirstHomologySpace X := by
  let := locallyPathConnectedSpace (X := X)
  have hπ := fundamentalGroup_subsingleton_of_contractible_pathComponent h
  exact ⟨asphericalSpace_of_contractible_pathComponent h,
    ⟨fun x _ _ ↦ (hπ x).elim _ _⟩, ⟨fun x ↦ let := hπ x; Finite.of_subsingleton⟩,
    ⟨fun x _ _ _ _ ↦ (hπ x).elim _ _⟩, torsionFreeHomology_of_contractible_pathComponent h,
    trivialFirstHomology_of_fundamentalGroup_subsingleton hπ⟩

/-! ### Finite torsion-free groups -/

/-- Finite torsion-free fundamental groups are trivial. -/
theorem fundamentalGroup_subsingleton_of_finite_of_torsionFree
    [hf : FiniteFundamentalGroupSpace X] [ht : TorsionFreeFundamentalGroupSpace X] (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  have := hf.out x
  have h1 (g : FundamentalGroup X x) : g = 1 :=
    ht.out x g (orderOf g) (orderOf_pos g).ne' (pow_orderOf_eq_one g)
  exact ⟨fun a b ↦ (h1 a).trans (h1 b).symm⟩

/-! ### Tori -/

/-- A connected aspherical finite T₀ space with abelian, infinite fundamental group has Euler
characteristic zero: it has the rational homology of a torus of positive rank. -/
theorem eulerCharacteristicZeroSpace_of_aspherical_abelian_infinite [Finite X] [T0Space X]
    [PreconnectedSpace X] [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
    (hinf : ¬ FiniteFundamentalGroupSpace X) : EulerCharacteristicZeroSpace X := by
  classical
  have hne : Nonempty X := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact hinf ⟨fun x ↦ (h.false x).elim⟩
  let := pathPreconnectedSpace (X := X)
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  obtain ⟨x⟩ := hne
  obtain ⟨r, hr⟩ := FiniteT0.rationalTorusBettiProfiles_of_aspherical_abelian (X := X)
  let c := ZerothHomotopy.mk x
  have hc (d : ZerothHomotopy X) : d = c := by
    obtain ⟨y, rfl⟩ := ZerothHomotopy.mk_surjective d
    exact Quotient.sound (PathConnectedSpace.joined y x)
  have hfin := FiniteT0.moduleFinite_ratHomology (X := X)
  have hbetti (n : ℕ) : Module.finrank ℚ (SingularHomology ℚ X n) = (r c).choose n := by
    change FiniteT0.rationalBetti X n = _
    rw [FiniteT0.rationalBetti_eq_sum_pathComponentFiber n (fun d ↦ (hr d n).1),
      Fintype.sum_eq_single c (fun d hd ↦ absurd (hc d) hd), (hr c n).2]
  have hsub (n : ℕ) (hn : (r c).choose n = 0) : Subsingleton (SingularHomology ℚ X n) := by
    have := hfin n
    exact Module.finrank_zero_iff.mp ((hbetti n).trans hn)
  rcases Nat.eq_zero_or_pos (r c) with h0 | hpos
  · exfalso
    have : RationallyAcyclicSpace X := ⟨inferInstance, fun n hn ↦ hsub n (by
      rw [h0]; exact Nat.choose_eq_zero_of_lt hn)⟩
    exact hinf FiniteT0.finiteFundamentalGroup_of_rationallyAcyclic_of_abelian
  · refine ⟨r c + 1, fun n hn ↦ hsub n (Nat.choose_eq_zero_of_lt (by omega)), hfin, ?_⟩
    have h := FiniteT0.rationalEulerSum_productOfCircles (r c) (r c + 1) (Nat.lt_succ_self _)
    simp only [FiniteT0.rationalEulerSum, FiniteT0.rationalBetti_productOfCircles,
      hpos.ne', ↓reduceIte] at h
    simp only [hbetti]
    exact h

/-- A nonempty aspherical finite T₀ space with finite torsion-free fundamental groups has
nonzero Euler characteristic: each path component is simply connected and aspherical, hence
acyclic, so it is a rational torus of rank zero and contributes one to the Euler sum. -/
theorem not_eulerCharacteristicZeroSpace_of_aspherical_finite_torsionFree [Finite X] [T0Space X]
    [Nonempty X] [hA : AsphericalSpace X] [FiniteFundamentalGroupSpace X]
    [TorsionFreeFundamentalGroupSpace X] : ¬ EulerCharacteristicZeroSpace X := by
  classical
  let := locallyPathConnectedSpace (X := X)
  have hπ := fundamentalGroup_subsingleton_of_finite_of_torsionFree (X := X)
  have : AbelianFundamentalGroupSpace X := ⟨fun x _ _ ↦ (hπ x).elim _ _⟩
  obtain ⟨r, hr⟩ := FiniteT0.rationalTorusBettiProfiles_of_aspherical_abelian (X := X)
  let : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  obtain ⟨x⟩ := ‹Nonempty X›
  let c := ZerothHomotopy.mk x
  let S := pathComponent x
  let e : S := ⟨x, mem_pathComponent_self x⟩
  have : PathConnectedSpace S :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  have he : Subsingleton (FundamentalGroup S e) :=
    let := hπ x
    (FiniteT0.pathComponentFundamentalGroupEquiv x).injective.subsingleton
  have hS (s : S) : Subsingleton (FundamentalGroup S s) :=
    (FundamentalGroup.fundamentalGroupMulEquivOfPath
      (PathConnectedSpace.somePath s e)).injective.subsingleton
  have : FiniteFundamentalGroupSpace S := ⟨fun s ↦ let := hS s; Finite.of_subsingleton⟩
  have : TorsionFreeFundamentalGroupSpace S := ⟨fun s _ _ _ _ ↦ (hS s).elim _ _⟩
  have : SimplyConnectedSpace S := CWComplexes.pathConnected_finite_torsionFree_simplyConnected
  have : AcyclicSpace S := TopologyByExample.acyclic_of_simplyConnected_aspherical
    (asphericalSpace_of_isClopen (IsClopen.pathComponent x) hA)
  have hz : r c = 0 := by
    have hsub : Subsingleton (SingularHomology ℚ (FiniteT0.pathComponentFiber c) 1) := by
      rw [show FiniteT0.pathComponentFiber c = pathComponent x from
        FiniteT0.pathComponentFiber_mk x]
      exact (CWComplexes.acyclic_rationallyAcyclic (X := S)).vanish 1 le_rfl
    have h := (hr c 1).2
    unfold FiniteT0.rationalBetti at h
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
  have hsum : FiniteT0.rationalEulerSum X M =
      ∑ i : ZerothHomotopy X, if r i = 0 then 1 else 0 := by
    unfold FiniteT0.rationalEulerSum
    simp_rw [FiniteT0.rationalBetti_eq_sum_pathComponentFiber _ (fun i ↦ (hr i _).1),
      Nat.cast_sum, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    simp_rw [(hr _ _).2]
    simpa only [FiniteT0.rationalEulerSum, FiniteT0.rationalBetti_productOfCircles] using
      FiniteT0.rationalEulerSum_productOfCircles (r i) M (hrM i)
  have hEulerM : FiniteT0.rationalEulerSum X M = 0 :=
    (FiniteT0.rationalEulerSum_eq_of_vanish hNM hvanish).trans heuler
  have hle : (if r c = 0 then 1 else 0 : ℤ) ≤
      ∑ i : ZerothHomotopy X, if r i = 0 then 1 else 0 :=
    Finset.single_le_sum (f := fun i ↦ if r i = 0 then (1 : ℤ) else 0)
      (fun i _ ↦ by by_cases hi : r i = 0 <;> simp [hi]) (Finset.mem_univ c)
  rw [hz, ite_eq_left rfl, ← hsum, hEulerM] at hle
  omega

/-! ### The rules -/

/-- Implications holding for all topological spaces, read on finite T₀ spaces. -/
def contentRules : List (ExclusionRule.{u} True) :=
  [⟨"Simply connected spaces are connected",
      [(.simplyConnected, true)], (.connected, true), fun X _ _ _ _ h ↦ by
        let : SimplyConnectedSpace X := h (.simplyConnected, true) (by simp)
        exact CWComplexes.simplyConnected_connected⟩,
    ⟨"Simply connected spaces have abelian fundamental groups",
      [(.simplyConnected, true)], (.abelianFundamentalGroup, true), fun X _ _ _ _ h ↦ by
        let : SimplyConnectedSpace X := h (.simplyConnected, true) (by simp)
        exact CWComplexes.simplyConnected_abelianFundamentalGroup⟩,
    ⟨"Simply connected spaces have finite fundamental groups",
      [(.simplyConnected, true)], (.finiteFundamentalGroup, true), fun X _ _ _ _ h ↦ by
        let : SimplyConnectedSpace X := h (.simplyConnected, true) (by simp)
        exact CWComplexes.simplyConnected_finiteFundamentalGroup⟩,
    ⟨"Simply connected spaces have torsion-free fundamental groups",
      [(.simplyConnected, true)], (.torsionFreeFundamentalGroup, true), fun X _ _ _ _ h ↦ by
        let : SimplyConnectedSpace X := h (.simplyConnected, true) (by simp)
        exact CWComplexes.simplyConnected_torsionFreeFundamentalGroup⟩,
    ⟨"Simply connected spaces have trivial first homology",
      [(.simplyConnected, true)], (.trivialFirstHomology, true), fun X _ _ _ _ h ↦ by
        let : SimplyConnectedSpace X := h (.simplyConnected, true) (by simp)
        exact simplyConnected_trivialFirstHomology⟩,
    ⟨"Acyclic spaces are connected",
      [(.acyclic, true)], (.connected, true), fun X _ _ _ _ h ↦ by
        let : AcyclicSpace X := h (.acyclic, true) (by simp)
        exact CWComplexes.acyclic_connected⟩,
    ⟨"Acyclic spaces are rationally acyclic",
      [(.acyclic, true)], (.rationallyAcyclic, true), fun X _ _ _ _ h ↦ by
        let : AcyclicSpace X := h (.acyclic, true) (by simp)
        exact CWComplexes.acyclic_rationallyAcyclic⟩,
    ⟨"Acyclic spaces have torsion-free homology",
      [(.acyclic, true)], (.torsionFreeHomology, true), fun X _ _ _ _ h ↦ by
        let : AcyclicSpace X := h (.acyclic, true) (by simp)
        exact CWComplexes.acyclic_torsionFreeHomology⟩,
    ⟨"Acyclic spaces have trivial first homology",
      [(.acyclic, true)], (.trivialFirstHomology, true), fun X _ _ _ _ h ↦ by
        let : AcyclicSpace X := h (.acyclic, true) (by simp)
        exact CWComplexes.acyclic_trivialFirstHomology⟩,
    ⟨"Rationally acyclic spaces are connected",
      [(.rationallyAcyclic, true)], (.connected, true), fun X _ _ _ _ h ↦ by
        let : RationallyAcyclicSpace X := h (.rationallyAcyclic, true) (by simp)
        exact CWComplexes.rationallyAcyclic_connected⟩,
    ⟨"Rationally acyclic spaces have Euler characteristic one",
      [(.rationallyAcyclic, true)], (.eulerCharacteristicZero, false), fun X _ _ _ _ h ↦ by
        let : RationallyAcyclicSpace X := h (.rationallyAcyclic, true) (by simp)
        exact CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero⟩,
    ⟨"Rationally acyclic spaces with torsion-free homology are acyclic",
      [(.rationallyAcyclic, true), (.torsionFreeHomology, true)], (.acyclic, true),
      fun X _ _ _ _ h ↦ by
        let : RationallyAcyclicSpace X := h (.rationallyAcyclic, true) (by simp)
        let : TorsionFreeHomologySpace X := h (.torsionFreeHomology, true) (by simp)
        exact CWComplexes.rationallyAcyclic_torsionFreeHomology_acyclic⟩,
    ⟨"Connected H-spaces have abelian fundamental groups",
      [(.connected, true), (.hSpace, true)], (.abelianFundamentalGroup, true),
      fun X _ _ _ _ h ↦ by
        let : PreconnectedSpace X := h (.connected, true) (by simp)
        let := pathPreconnectedSpace (X := X)
        let : AdmitsHSpaceStructure X := h (.hSpace, true) (by simp)
        exact CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup⟩,
    ⟨"Nonempty connected spaces with finite torsion-free fundamental groups are simply connected",
      [(.connected, true), (.empty, false), (.finiteFundamentalGroup, true),
        (.torsionFreeFundamentalGroup, true)], (.simplyConnected, true),
      fun X _ _ _ _ h ↦ by
        let : PreconnectedSpace X := h (.connected, true) (by simp)
        let := pathPreconnectedSpace (X := X)
        have hne : ¬ IsEmpty X := h (.empty, false) (by simp)
        let : Nonempty X := not_isEmpty_iff.mp hne
        let : FiniteFundamentalGroupSpace X := h (.finiteFundamentalGroup, true) (by simp)
        let : TorsionFreeFundamentalGroupSpace X :=
          h (.torsionFreeFundamentalGroup, true) (by simp)
        exact CWComplexes.pathPreconnected_nonempty_finite_torsionFree_simplyConnected⟩]

/-- The empty space is not path-connected, and its homology vanishes. -/
def emptyRules : List (ExclusionRule.{u} True) :=
  [⟨"The empty space is not simply connected",
      [(.empty, true)], (.simplyConnected, false), fun X _ _ _ _ h ↦ by
        let : IsEmpty X := h (.empty, true) (by simp)
        change ¬ SimplyConnectedSpace X
        intro hs
        exact not_isEmpty_iff.mpr (inferInstance : PathConnectedSpace X).nonempty ‹_›⟩,
    ⟨"The empty space is not acyclic",
      [(.empty, true)], (.acyclic, false), fun X _ _ _ _ h ↦ by
        let : IsEmpty X := h (.empty, true) (by simp)
        change ¬ AcyclicSpace X
        intro hs
        exact not_isEmpty_iff.mpr hs.pathConnected.nonempty ‹_›⟩,
    ⟨"The empty space is not rationally acyclic",
      [(.empty, true)], (.rationallyAcyclic, false), fun X _ _ _ _ h ↦ by
        let : IsEmpty X := h (.empty, true) (by simp)
        change ¬ RationallyAcyclicSpace X
        intro hs
        exact not_isEmpty_iff.mpr hs.pathConnected.nonempty ‹_›⟩,
    ⟨"The empty space has torsion-free homology",
      [(.empty, true)], (.torsionFreeHomology, true), fun X _ _ _ _ h ↦ by
        let : IsEmpty X := h (.empty, true) (by simp)
        exact ⟨fun n _ _ _ _ ↦ (isEmpty_singularHomology_subsingleton ℤ n).elim _ _⟩⟩,
    ⟨"The empty space has trivial first homology",
      [(.empty, true)], (.trivialFirstHomology, true), fun X _ _ _ _ h ↦ by
        let : IsEmpty X := h (.empty, true) (by simp)
        exact ⟨isEmpty_singularHomology_subsingleton ℤ 1⟩⟩]

/-- Finite torsion-free fundamental groups are trivial. -/
def groupRules : List (ExclusionRule.{u} True) :=
  [⟨"Finite torsion-free fundamental groups are abelian",
      [(.finiteFundamentalGroup, true), (.torsionFreeFundamentalGroup, true)],
      (.abelianFundamentalGroup, true), fun X _ _ _ _ h ↦ by
        let : FiniteFundamentalGroupSpace X := h (.finiteFundamentalGroup, true) (by simp)
        let : TorsionFreeFundamentalGroupSpace X :=
          h (.torsionFreeFundamentalGroup, true) (by simp)
        exact ⟨fun x _ _ ↦
          (fundamentalGroup_subsingleton_of_finite_of_torsionFree x).elim _ _⟩⟩,
    ⟨"Finite torsion-free fundamental groups give trivial first homology",
      [(.finiteFundamentalGroup, true), (.torsionFreeFundamentalGroup, true)],
      (.trivialFirstHomology, true), fun X _ _ _ _ h ↦ by
        let : FiniteFundamentalGroupSpace X := h (.finiteFundamentalGroup, true) (by simp)
        let : TorsionFreeFundamentalGroupSpace X :=
          h (.torsionFreeFundamentalGroup, true) (by simp)
        let := locallyPathConnectedSpace (X := X)
        exact trivialFirstHomology_of_fundamentalGroup_subsingleton
          fundamentalGroup_subsingleton_of_finite_of_torsionFree⟩]

/-- The six homotopy properties of a space with contractible path components, as rules with
the premise `p`. -/
def componentRulesOf (p : Property) (name : String)
    (hp : ∀ (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X], p.holds X →
      ∀ x : X, ContractibleSpace (pathComponent x)) : List (ExclusionRule.{u} True) :=
  [⟨name ++ " spaces are aspherical", [(p, true)], (.aspherical, true),
      fun X _ _ _ _ h ↦ (homotopyProperties_of_contractible_pathComponent
        (hp X (h (p, true) (by simp)))).1⟩,
    ⟨name ++ " spaces have abelian fundamental groups", [(p, true)],
      (.abelianFundamentalGroup, true),
      fun X _ _ _ _ h ↦ (homotopyProperties_of_contractible_pathComponent
        (hp X (h (p, true) (by simp)))).2.1⟩,
    ⟨name ++ " spaces have finite fundamental groups", [(p, true)],
      (.finiteFundamentalGroup, true),
      fun X _ _ _ _ h ↦ (homotopyProperties_of_contractible_pathComponent
        (hp X (h (p, true) (by simp)))).2.2.1⟩,
    ⟨name ++ " spaces have torsion-free fundamental groups", [(p, true)],
      (.torsionFreeFundamentalGroup, true),
      fun X _ _ _ _ h ↦ (homotopyProperties_of_contractible_pathComponent
        (hp X (h (p, true) (by simp)))).2.2.2.1⟩,
    ⟨name ++ " spaces have torsion-free homology", [(p, true)], (.torsionFreeHomology, true),
      fun X _ _ _ _ h ↦ (homotopyProperties_of_contractible_pathComponent
        (hp X (h (p, true) (by simp)))).2.2.2.2.1⟩,
    ⟨name ++ " spaces have trivial first homology", [(p, true)], (.trivialFirstHomology, true),
      fun X _ _ _ _ h ↦ (homotopyProperties_of_contractible_pathComponent
        (hp X (h (p, true) (by simp)))).2.2.2.2.2⟩]

/-- Normal and extremally disconnected finite T₀ spaces have contractible path components. -/
def componentRules : List (ExclusionRule.{u} True) :=
  componentRulesOf .normal "Normal finite" (fun X _ _ _ h ↦
      let : NormalSpace X := h
      contractibleSpace_pathComponent_of_normalSpace) ++
    componentRulesOf .extremallyDisconnected "Extremally disconnected finite" (fun X _ _ _ h ↦
      let : ExtremallyDisconnected X := h
      contractibleSpace_pathComponent_of_extremallyDisconnected)

/-- Aspherical finite T₀ spaces with abelian fundamental groups are rational tori, componentwise:
of positive rank when the fundamental group is infinite, of rank zero when it is trivial. -/
def torusRules : List (ExclusionRule.{u} True) :=
  [⟨"Connected aspherical spaces with abelian infinite fundamental groups have Euler \
      characteristic zero",
      [(.connected, true), (.aspherical, true), (.abelianFundamentalGroup, true),
        (.finiteFundamentalGroup, false)], (.eulerCharacteristicZero, true),
      fun X _ _ _ _ h ↦ by
        let : PreconnectedSpace X := h (.connected, true) (by simp)
        let : AsphericalSpace X := h (.aspherical, true) (by simp)
        let : AbelianFundamentalGroupSpace X := h (.abelianFundamentalGroup, true) (by simp)
        exact eulerCharacteristicZeroSpace_of_aspherical_abelian_infinite
          (h (.finiteFundamentalGroup, false) (by simp))⟩,
    ⟨"Nonempty aspherical spaces with finite torsion-free fundamental groups have nonzero \
      Euler characteristic",
      [(.empty, false), (.aspherical, true), (.finiteFundamentalGroup, true),
        (.torsionFreeFundamentalGroup, true)], (.eulerCharacteristicZero, false),
      fun X _ _ _ _ h ↦ by
        have hne : ¬ IsEmpty X := h (.empty, false) (by simp)
        let : Nonempty X := not_isEmpty_iff.mp hne
        let : AsphericalSpace X := h (.aspherical, true) (by simp)
        let : FiniteFundamentalGroupSpace X := h (.finiteFundamentalGroup, true) (by simp)
        let : TorsionFreeFundamentalGroupSpace X :=
          h (.torsionFreeFundamentalGroup, true) (by simp)
        exact not_eulerCharacteristicZeroSpace_of_aspherical_finite_torsionFree⟩]

/-- All the rules of this file. -/
def easyRules : List (ExclusionRule.{u} True) :=
  contentRules ++ emptyRules ++ groupRules ++ componentRules ++ torusRules

assert_standard_axioms easyRules

/-- The rules of this file, serialized like `auditExport`. -/
def easyExport : Lean.Json :=
  Lean.Json.mkObj [("format", Lean.toJson ("finite-t0-lean-clauses-v1" : String)),
    ("groups", Lean.toJson [exportGroup [] easyRules.{0}])]

end TopologyByExample.FinitePoset.FullUpperBoundEasy
