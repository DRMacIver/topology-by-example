/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Finite graphs with abelian fundamental group

We transport a group multiplication along a homotopy equivalence. A homotopy extension
retraction at a vertex makes the unit laws pointed even if the equivalence is unpointed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u

variable {X : Type u} [TopologicalSpace X] [hX : CWComplexSpace X] [CompactSpace X]

/-- A compact CW-complex of the homotopy type of a topological group is an H-space. -/
theorem cw_compact_hSpace_of_group_homotopyEquiv {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] (f : ContinuousMap.HomotopyEquiv X G) : AdmitsHSpaceStructure X := by
  classical
  have : Nonempty X := ⟨f.invFun 1⟩
  have : T2Space X := hX.t2
  obtain ⟨e, R, himg, hzero, he⟩ := cw_compact_zeroCell_hepRetraction (X := X)
  obtain ⟨H⟩ := f.left_inv
  have h0 (x : X) : H (0, x) = f.invFun (f x) := H.map_zero_left x
  have h1 (x : X) : H (1, x) = x := H.map_one_left x
  let p : C(X, X) := ⟨fun x ↦ (R (x, 1)).1, by fun_prop⟩
  let s : C(X, I) := ⟨fun x ↦ (R (x, 1)).2, by fun_prop⟩
  have hp : p e = e := by simp [p, he]
  have hs : s e = 1 := by simp [s, he]
  have hps (x : X) : s x = 0 ∨ p x = e := himg (x, 1)
  let a : X × X → I := fun z ↦ min (s z.1) (s z.2)
  let b : X × X → X := fun z ↦ f.invFun (f (p z.1) * (f e)⁻¹ * f (p z.2))
  let μ : X × X → X := fun z ↦ if a z = 0 then b z else H (a z, e)
  have ha : Continuous a := by unfold a; fun_prop
  have hμ : Continuous μ := by
    let A := {z | a z = 0}
    let B := {z : X × X | p z.1 = e ∧ p z.2 = e}
    have hcover : A ∪ B = univ := by
      refine eq_univ_of_forall fun z ↦ ?_
      rcases hps z.1 with h | h
      · exact Or.inl (by simp [A, a, h])
      rcases hps z.2 with k | k
      · exact Or.inl (by simp [A, a, k])
      exact Or.inr ⟨h, k⟩
    rw [← continuousOn_univ, ← hcover]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (isClosed_eq ha continuous_const)
      ((isClosed_eq (p.continuous.comp continuous_fst) continuous_const).inter
        (isClosed_eq (p.continuous.comp continuous_snd) continuous_const))
    · have hb : Continuous b := by unfold b; fun_prop
      exact hb.continuousOn.congr fun z hz ↦ ite_eq_left hz
    · refine (H.continuous.comp (ha.prodMk (continuous_const (y := e)))).continuousOn.congr ?_
      rintro z ⟨hx, hy⟩
      change μ z = H (a z, e)
      unfold μ
      split_ifs with h
      · rw [h, h0]
        simp [b, hx, hy]
      · rfl
  let q : C(X, X) := ⟨fun x ↦ H (s x, p x), by fun_prop⟩
  have hleft (x : X) : μ (e, x) = q x := by
    have h : a (e, x) = s x := by simp [a, hs, min_eq_right unitInterval.le_one']
    unfold μ
    rw [h]
    change _ = H (s x, p x)
    split_ifs with k
    · rw [k, h0]
      simp [b, hp]
    · rw [(hps x).resolve_left k]
  have hright (x : X) : μ (x, e) = q x := by
    have h : a (x, e) = s x := by simp [a, hs, min_eq_left unitInterval.le_one']
    unfold μ
    rw [h]
    change _ = H (s x, p x)
    split_ifs with k
    · rw [k, h0]
      simp [b, hp, mul_assoc]
    · rw [(hps x).resolve_left k]
  let K : q.HomotopyRel p {e} :=
    { toFun := fun z ↦ H (max z.1 (s z.2), p z.2)
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by rw [max_eq_right unitInterval.nonneg']; rfl
      map_one_left := fun x ↦ by rw [max_eq_left unitInterval.le_one', h1]
      prop' := by
        intro t x hx
        have hx' : x = e := hx
        subst x
        change H (max t (s e), p e) = H (s e, p e)
        rw [hs, max_eq_right unitInterval.le_one'] }
  let L : (ContinuousMap.id X).HomotopyRel p {e} :=
    { toFun := fun z ↦ (R (z.2, z.1)).1
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by simp [hzero]
      map_one_left := fun _ ↦ rfl
      prop' := by
        intro t x hx
        have hx' : x = e := hx
        subst x
        simp [he] }
  exact ⟨⟨{
    hmul := ⟨μ, hμ⟩
    e := e
    hmul_e_e := by
      change μ (e, e) = e
      rw [hleft]
      change H (s e, p e) = e
      rw [hs, hp, h1]
    eHmul := (K.trans L.symm).cast (ContinuousMap.ext fun x ↦ (hleft x).symm) rfl
    hmulE := (K.trans L.symm).cast (ContinuousMap.ext fun x ↦ (hright x).symm) rfl }⟩⟩

variable [PreconnectedSpace X] [DimAtMostOneSpace X] [AbelianFundamentalGroupSpace X]

/-- A noncontractible connected finite graph with abelian fundamental group has rank one. -/
theorem cw_compact_connected_dimAtMostOne_abelian_circle [Nonempty X]
    (hn : ¬ContractibleSpace X) : Nonempty (ContinuousMap.HomotopyEquiv X Circle) := by
  obtain ⟨r, ⟨f⟩⟩ := cw_compact_connected_dimAtMostOne_homotopyEquiv_bouquet (X := X)
  match r with
  | 0 =>
    have := bouquet_fin_zero_contractible
    exact (hn (contractibleSpace_of_homotopyEquiv f)).elim
  | 1 => exact ⟨f.trans bouquetFinOneHomeomorphCircle.toHomotopyEquiv⟩
  | r + 2 =>
    exact (Bouquet.not_abelianFundamentalGroupSpace
      ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv f).mp inferInstance)).elim

/-- The empty graph and all rank-one graphs have Euler characteristic zero. -/
theorem cw_compact_connected_dimAtMostOne_abelian_eulerZero
    (hn : ¬ContractibleSpace X) : EulerCharacteristicZeroSpace X := by
  by_cases hx : Nonempty X
  · obtain ⟨f⟩ := cw_compact_connected_dimAtMostOne_abelian_circle hn
    let e : ULift.{u} Circle ≃ₜ Circle := Homeomorph.ulift
    exact (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
      (f.trans e.symm.toHomotopyEquiv)).mpr
      ((Homeomorph.eulerCharacteristicZeroSpace_iff e).mpr
        CWManifolds.circle_eulerCharacteristicZero)
  · have := not_nonempty_iff.mp hx
    exact subsingleton_not_contractible_eulerCharacteristicZero hn

/-- A nondegenerate connected finite graph with abelian fundamental group is an H-space. -/
theorem cw_compact_connected_dimAtMostOne_abelian_hSpace
    (h : ¬Subsingleton X) : AdmitsHSpaceStructure X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp h
  by_cases hc : ContractibleSpace X
  · exact cw_compact_contractible_admitsHSpaceStructure
  obtain ⟨f⟩ := cw_compact_connected_dimAtMostOne_abelian_circle hc
  exact cw_compact_hSpace_of_group_homotopyEquiv f

end TopologyByExample.CWComplexes
