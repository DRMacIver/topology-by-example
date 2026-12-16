/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.CWTorsion

/-!
# `TopologyByExample.Theorems.CWTorus`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWTorusEquiv
section _Consolidated_001

/-!
# Homotopy uniqueness for compact quotients of contractible covers

For a regular covering with contractible total space and compact Hausdorff base,
the deck group determines the homotopy type of the base. To build a map upstairs
we construct a family of contractions on the target, parametrised by the source
and equivariant under simultaneous translation. Each step contracts in the
coordinates of a single sheet, with a cutoff supported in a trivialising open set.
Compactness lets us compose finitely many steps so the final value is independent
of the starting point. This yields both existence and homotopy uniqueness of
equivariant maps, without choosing cell structures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Function
open scoped unitInterval

namespace TopologyByExample.CWComplexes

namespace CoverComparison

variable {X Y E F G H : Type*} [TopologicalSpace E] [TopologicalSpace F]
    [TopologicalSpace X] [TopologicalSpace Y] [Group G] [Group H]
    [MulAction G E] [MulAction H F] {p : E → X} {q : F → Y}

private lemma coords (hp : IsQuotientCoveringMap p G) (x : X) :
    ∃ (V : Set X) (c : E → G), IsOpen V ∧ x ∈ V ∧
      (∀ e, p e ∈ V → ∀ᶠ d in 𝓝 e, c d = c e) ∧
      ∀ e, p e ∈ V → ∀ g : G, c (g • e) = g * c e := by
  classical
  have := hp.toContinuousConstSMul
  obtain ⟨a, rfl⟩ := hp.surjective x
  obtain ⟨D, ha, hd⟩ := hp.disjoint a
  let U := interior D
  have ho : IsOpen U := isOpen_interior
  have hex (e : E) (h : p e ∈ p '' U) : ∃ g : G, g⁻¹ • e ∈ U := by
    obtain ⟨d, hd, he⟩ := h
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp he.symm
    change g • d = e at hg
    exact ⟨g, by rw [← hg, inv_smul_smul]; exact hd⟩
  let c : E → G := fun e ↦ if h : p e ∈ p '' U then (hex e h).choose else 1
  have hmem (e : E) (h : p e ∈ p '' U) : (c e)⁻¹ • e ∈ U := by
    unfold c
    rw [dite_eq_left h]
    exact (hex e h).choose_spec
  have huniq (d : E) (g : G) (hdg : g⁻¹ • d ∈ U) : c d = g := by
    have h := hmem d ⟨_, hdg, hp.map_smul _⟩
    have hh := hd ((c d)⁻¹ * g)
      ⟨_, ⟨_, interior_subset hdg, mul_smul _ _ _ |>.trans
        (congrArg ((c d)⁻¹ • ·) (smul_inv_smul g d))⟩, interior_subset h⟩
    exact inv_mul_eq_one.mp hh
  refine ⟨p '' U, c, hp.isCoveringMap.isOpenMap _ ho, ⟨a, mem_interior_iff_mem_nhds.mpr ha, rfl⟩,
    ?_, ?_⟩
  · intro e he
    filter_upwards [(ho.preimage (continuous_const_smul (c e)⁻¹)).mem_nhds (hmem e he)]
      with d hd'
    exact huniq d _ hd'
  · intro e he g
    apply huniq
    rw [mul_inv_rev, mul_smul, inv_smul_smul]
    exact hmem e he

private def Collapses (p : E → X) (φ : G →* H) (F : Type*) [TopologicalSpace F]
    [MulAction H F] (s : Set X) : Prop :=
  ∃ L : C(I × E × F, F), (∀ e z, L (0, e, z) = z) ∧
    (∀ t e z (g : G), L (t, g • e, φ g • z) = φ g • L (t, e, z)) ∧
    ∀ e, p e ∈ s → ∀ z w, L (1, e, z) = L (1, e, w)

omit [TopologicalSpace X] in
private lemma collapse_union {φ : G →* H} {s t : Set X} (hs : Collapses p φ F s)
    (ht : Collapses p φ F t) : Collapses p φ F (s ∪ t) := by
  obtain ⟨L, l₀, leq, l₁⟩ := hs
  obtain ⟨M, m₀, meq, m₁⟩ := ht
  refine ⟨⟨fun u ↦ M (u.1, u.2.1, L u),
    M.continuous.comp (continuous_fst.prodMk
      ((continuous_fst.comp continuous_snd).prodMk L.continuous))⟩, ?_, ?_, ?_⟩
  · intro e z
    exact (m₀ e _).trans (l₀ e z)
  · intro t e z g
    change M (t, g • e, L (t, g • e, φ g • z)) = φ g • M (t, e, L (t, e, z))
    rw [leq, meq]
  · intro e he z w
    change M (1, e, L (1, e, z)) = M (1, e, L (1, e, w))
    rcases he with he | he
    · rw [l₁ e he z w]
    · exact m₁ e he _ _

variable [CompactSpace X] [T2Space X] [ContractibleSpace F] [ContinuousConstSMul H F]

private lemma collapse_local (hp : IsQuotientCoveringMap p G) (φ : G →* H) (x : X) :
    ∃ K ∈ 𝓝 x, Collapses p φ F K := by
  obtain ⟨V, c, ho, hx, hc, heq⟩ := coords hp x
  obtain ⟨K, hk, hi, hsub⟩ := exists_compact_subset ho hx
  obtain ⟨ρ, hρ, _, hs, hb⟩ := exists_continuousMap_one_of_isCompact_subset_isOpen hk ho hsub
  let r : X → I := fun y ↦ ⟨ρ y, hb y⟩
  have hr : Continuous r := ρ.continuous.subtype_mk _
  obtain ⟨z₀, ⟨D⟩⟩ := id_nullhomotopic F
  let L : H → I × E × F → F := fun h u ↦ h • D (u.1 * r (p u.2.1), h⁻¹ • u.2.2)
  have hL (h : H) : Continuous (L h) :=
    (continuous_const_smul h).comp (D.continuous.comp
      ((continuous_fst.mul
        (hr.comp (hp.continuous.comp (continuous_fst.comp continuous_snd)))).prodMk
        ((continuous_const_smul h⁻¹).comp (continuous_snd.comp continuous_snd))))
  have hzero (h : H) (u : I × E × F) (hu : u.1 * r (p u.2.1) = 0) : L h u = u.2.2 := by
    dsimp [L]
    simp [hu]
  let M : I × E × F → F := fun u ↦ L (φ (c u.2.1)) u
  have hM : Continuous M := by
    rw [continuous_iff_continuousAt]
    intro u
    by_cases hu : p u.2.1 ∈ V
    · apply (hL (φ (c u.2.1))).continuousAt.congr_of_eventuallyEq
      filter_upwards [(continuous_fst.comp continuous_snd).continuousAt.eventually
        (hc _ hu)] with v hv
      exact congrArg (fun g ↦ L (φ g) v) hv
    · apply (continuous_snd.comp continuous_snd).continuousAt.congr_of_eventuallyEq
      have hz := notMem_tsupport_iff_eventuallyEq.mp (mt (@hs _) hu)
      filter_upwards [(hp.continuous.comp
        (continuous_fst.comp continuous_snd)).continuousAt.eventually hz] with v hv
      apply hzero
      have hv' : r (p v.2.1) = 0 := Subtype.ext hv
      rw [hv', mul_zero]
  refine ⟨K, mem_interior_iff_mem_nhds.mp hi, ⟨M, hM⟩, fun e z ↦ hzero _ _ (zero_mul _), ?_, ?_⟩
  · intro t e z g
    change M (t, g • e, φ g • z) = φ g • M (t, e, z)
    by_cases he : p e ∈ V
    · dsimp [M, L]
      rw [hp.map_smul, heq e he, map_mul, mul_inv_rev, mul_smul, mul_smul, inv_smul_smul]
    · have hz : r (p e) = 0 :=
        Subtype.ext ((notMem_tsupport_iff_eventuallyEq.mp (mt (@hs _) he)).eq_of_nhds)
      have hg : r (p (g • e)) = 0 := by rw [hp.map_smul, hz]
      exact (hzero _ (t, g • e, φ g • z) (by simp [hg])).trans
        (congrArg (φ g • ·) (hzero _ (t, e, z) (by simp [hz])).symm)
  · intro e he z w
    have h1 : r (p e) = 1 := Subtype.ext (hρ he)
    change M (1, e, z) = M (1, e, w)
    simp [M, L, h1]

private lemma collapse (hp : IsQuotientCoveringMap p G) (φ : G →* H) :
    Collapses p φ F univ := by
  classical
  choose K hk h using collapse_local (F := F) hp φ
  obtain ⟨S, hu, hs⟩ := isCompact_univ.elim_nhds_subcover K (fun x _ ↦ hk x)
  rw [← eq_univ_of_univ_subset hs]
  clear hs hu
  induction S using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
    exact ⟨⟨fun u ↦ u.2.2, continuous_snd.comp continuous_snd⟩, fun _ _ ↦ rfl,
      fun _ _ _ _ ↦ rfl, fun _ h ↦ h.elim⟩
  | insert x S _ ih =>
    rw [Finset.set_biUnion_insert]
    exact collapse_union (h x) ih

private lemma equivariant (hp : IsQuotientCoveringMap p G) (φ : G →* H) :
    ∃ f : C(E, F), ∀ (g : G) e, f (g • e) = φ g • f e := by
  obtain ⟨L, _, he, h1⟩ := collapse (F := F) hp φ
  obtain ⟨z⟩ := (inferInstance : Nonempty F)
  refine ⟨⟨fun e ↦ L (1, e, z), L.continuous.comp
    (continuous_const.prodMk (continuous_id.prodMk continuous_const))⟩, ?_⟩
  intro g e
  exact (h1 _ (mem_univ _) z _).trans (he 1 e z g)

private lemma descend (hp : IsQuotientCoveringMap p G) (hq : IsQuotientCoveringMap q H)
    (φ : G →* H) :
    ∃ (f : C(E, F)) (b : C(X, Y)), (∀ (g : G) e, f (g • e) = φ g • f e) ∧
      ∀ e, b (p e) = q (f e) := by
  obtain ⟨f, hf⟩ := equivariant (F := F) hp φ
  let P : C(E, X) := ⟨p, hp.continuous⟩
  let R : C(E, Y) := ⟨q ∘ f, hq.continuous.comp f.continuous⟩
  have h : FactorsThrough R P := by
    intro a b hab
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp hab
    change g • b = a at hg
    subst a
    change q (f (g • b)) = q (f b)
    rw [hf, hq.map_smul]
  have hP : IsQuotientMap P := hp.toIsQuotientMap
  exact ⟨f, hP.lift R h, hf, DFunLike.congr_fun (hP.lift_comp R h)⟩

private lemma homotopic (hp : IsQuotientCoveringMap p G) [ContractibleSpace E] (f : C(E, E))
    (b : C(X, X)) (hf : ∀ (g : G) e, f (g • e) = g • f e) (hb : ∀ e, b (p e) = p (f e)) :
    b.Homotopic (ContinuousMap.id X) := by
  have := hp.toContinuousConstSMul
  obtain ⟨L, h0, he, h1⟩ := collapse (F := E) hp (MonoidHom.id G)
  let P : C(I × E, I × X) :=
    ⟨Prod.map id p, continuous_id.prodMap hp.continuous⟩
  have hP : IsQuotientMap P :=
    (IsOpenQuotientMap.id.prodMap hp.isOpenQuotientMap).isQuotientMap
  have aux (f : C(E, E)) (b : C(X, X)) (hf : ∀ (g : G) e, f (g • e) = g • f e)
      (hb : ∀ e, b (p e) = p (f e)) :
      ∃ c : C(X, X), b.Homotopic c ∧ ∀ e, c (p e) = p (L (1, e, e)) := by
    let R : C(I × E, X) :=
      ⟨fun u ↦ p (L (u.1, u.2, f u.2)), hp.continuous.comp (L.continuous.comp
        (continuous_fst.prodMk (continuous_snd.prodMk (f.continuous.comp continuous_snd))))⟩
    have h : FactorsThrough R P := by
      rintro ⟨t, a⟩ ⟨s, d⟩ h
      change (t, p a) = (s, p d) at h
      obtain ⟨rfl, had⟩ := Prod.mk.inj h
      obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp had
      change g • d = a at hg
      subst a
      change p (L (t, g • d, f (g • d))) = p (L (t, d, f d))
      rw [hf]
      exact (congrArg p (he t d (f d) g)).trans (hp.map_smul _)
    let D := hP.lift R h
    have hd (t : I) (e : E) : D (t, p e) = p (L (t, e, f e)) :=
      DFunLike.congr_fun (hP.lift_comp R h) (t, e)
    refine ⟨⟨fun x ↦ D (1, x), D.continuous.comp (continuous_const.prodMk continuous_id)⟩,
      ⟨{ toContinuousMap := D, map_zero_left := ?_, map_one_left := fun _ ↦ rfl }⟩,
      fun e ↦ (hd 1 e).trans (congrArg p (h1 e (mem_univ _) _ _))⟩
    intro x
    obtain ⟨e, rfl⟩ := hp.surjective x
    exact (hd 0 e).trans ((congrArg p (h0 e (f e))).trans (hb e).symm)
  obtain ⟨c, hc, hc'⟩ := aux f b hf hb
  obtain ⟨d, hd, hd'⟩ :=
    aux (ContinuousMap.id E) (ContinuousMap.id X) (fun _ _ ↦ rfl) (fun _ ↦ rfl)
  have hcd : c = d := ContinuousMap.ext fun x ↦ by
    obtain ⟨e, rfl⟩ := hp.surjective x
    exact (hc' e).trans (hd' e).symm
  exact hc.trans (hcd.symm ▸ hd.symm)

end CoverComparison

open CoverComparison

/-- Compact Hausdorff quotients of contractible regular covers are homotopy equivalent
when the groups acting on the covers are isomorphic. -/
theorem homotopyEquiv_of_regularCovers {X Y E F G H : Type*} [TopologicalSpace E]
    [TopologicalSpace F] [TopologicalSpace X] [TopologicalSpace Y] [Group G] [Group H]
    [MulAction G E] [MulAction H F] [CompactSpace X] [T2Space X] [CompactSpace Y]
    [T2Space Y] [ContractibleSpace E] [ContractibleSpace F] {p : E → X} {q : F → Y}
    (hp : IsQuotientCoveringMap p G) (hq : IsQuotientCoveringMap q H) (φ : G ≃* H) :
    Nonempty (ContinuousMap.HomotopyEquiv X Y) := by
  have := hp.toContinuousConstSMul
  have := hq.toContinuousConstSMul
  obtain ⟨f, b, hf, hb⟩ := descend hp hq φ.toMonoidHom
  obtain ⟨g, c, hg, hc⟩ := descend hq hp φ.symm.toMonoidHom
  refine ⟨⟨b, c, homotopic hp (g.comp f) _ ?_ ?_, homotopic hq (f.comp g) _ ?_ ?_⟩⟩
  · intro a e
    simp [hf, hg]
  · intro e
    simp [hb, hc]
  · intro a z
    simp [hg, hf]
  · intro z
    simp [hc, hb]

end TopologyByExample.CWComplexes

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWGraphRank
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWTorus
section _Consolidated_003

/-!
# Abelian aspherical compact CW complexes

The fundamental group is free abelian of finite rank. Comparing the universal
cover with the coordinatewise exponential covering identifies the homotopy type
with that of a finite product of circles, including the point in rank zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Function TopologyByExample.CWManifolds

namespace TopologyByExample.CWComplexes

universe u

private lemma pi_cover {E X G : Type*} [TopologicalSpace E] [TopologicalSpace X]
    [Group G] [MulAction G E] {p : E → X} (hp : IsQuotientCoveringMap p G) (n : ℕ) :
    IsQuotientCoveringMap (fun y : Fin n → E ↦ p ∘ y) (Fin n → G) := by
  have := hp.toContinuousConstSMul
  have hc : Continuous (fun y : Fin n → E ↦ p ∘ y) :=
    continuous_pi fun i ↦ hp.continuous.comp (continuous_apply i)
  have ho : IsOpenMap (fun y : Fin n → E ↦ p ∘ y) :=
    IsOpenMap.piMap (f := fun _ : Fin n ↦ p)
      (fun _ ↦ hp.isCoveringMap.isOpenMap) (Eventually.of_forall fun _ ↦ hp.surjective)
  have hs : Surjective (fun y : Fin n → E ↦ p ∘ y) := by
    intro y
    choose z hz using fun i ↦ hp.surjective (y i)
    exact ⟨z, funext hz⟩
  refine { toIsQuotientMap := ho.isQuotientMap hc hs
           continuous_const_smul := ?_
           apply_eq_iff_mem_orbit := ?_
           disjoint := ?_ }
  · intro g
    exact continuous_pi fun i ↦ (continuous_const_smul (g i)).comp (continuous_apply i)
  · intro a b
    constructor
    · intro h
      choose g hg using fun i ↦ hp.apply_eq_iff_mem_orbit.mp (congrFun h i)
      exact ⟨g, funext hg⟩
    · rintro ⟨g, rfl⟩
      exact funext fun i ↦ hp.map_smul (g i)
  · intro e
    choose U hu hd using fun i ↦ hp.disjoint (e i)
    refine ⟨univ.pi U, ?_, ?_⟩
    · rw [nhds_pi]
      exact Filter.pi_mem_pi (finite_univ) fun i _ ↦ hu i
    · rintro g ⟨_, ⟨d, h, rfl⟩, h'⟩
      exact funext fun i ↦ hd i (g i) ⟨_, ⟨d i, h i (mem_univ _), rfl⟩, h' i (mem_univ _)⟩

private abbrev Period := Multiplicative (AddSubgroup.zmultiples (2 * Real.pi))

private def periodEquiv (n : ℕ) : Multiplicative (Fin n → ℤ) ≃* (Fin n → Period) := by
  let e : Multiplicative (Fin n → ℤ) ≃* (Fin n → Multiplicative ℤ) :=
    { toFun := fun a i ↦ Multiplicative.ofAdd (a.toAdd i)
      invFun := fun a ↦ Multiplicative.ofAdd fun i ↦ (a i).toAdd
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      map_mul' := fun _ _ ↦ rfl }
  exact e.trans (MulEquiv.piCongrRight fun _ ↦
    (AddSubgroup.zmultiplesEquivInt (show 2 * Real.pi ≠ 0 by positivity)).symm.toMultiplicative)

private lemma free_abelian {M : Type*} [AddCommGroup M] [m : Module ℤ M]
    [Module.Finite ℤ M] (h : ∀ a : M, ∀ n : ℕ, n ≠ 0 → n • a = 0 → a = 0) :
    ∃ n : ℕ, Nonempty (M ≃+ (Fin n → ℤ)) := by
  have : Module.IsTorsionFree ℤ M := by
    rw [Module.isTorsionFree_iff_smul_eq_zero]
    intro r a hra
    have hm : m = AddCommGroup.toIntModule M := Subsingleton.elim _ _
    subst m
    by_cases hr : r = 0
    · exact Or.inl hr
    right
    apply h a r.natAbs (by omega)
    rw [← natCast_zsmul, Int.natCast_natAbs]
    rcases le_total 0 r with hr | hr
    · rw [abs_of_nonneg hr, hra]
    · rw [abs_of_nonpos hr, neg_smul, hra, neg_zero]
  have : Module.Free ℤ M := Module.free_of_finite_type_torsion_free'
  exact ⟨_, ⟨(Module.finBasis ℤ M).equivFun.toAddEquiv⟩⟩

variable {X : Type u} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    [PreconnectedSpace X] [AsphericalSpace X] [AbelianFundamentalGroupSpace X]

private lemma deck_equiv (x : X) :
    ∃ n : ℕ, Nonempty ((FundamentalGroup X x)ᵐᵒᵖ ≃* (Fin n → Period)) := by
  have : Nonempty X := ⟨x⟩
  have := cw_connected_nonempty_pathConnected (X := X)
  have := (cw_compact_finitelyGeneratedHomology (X := X)).fg 1
  let e := abelianFundamentalGroupMulEquivH1 x
  have h (a : SingularHomology ℤ X 1) (n : ℕ) (hn : n ≠ 0) (ha : n • a = 0) : a = 0 := by
    have hh : (Multiplicative.ofAdd a) ^ n = 1 := ha
    have h1 := (cw_compact_connected_aspherical_torsionFree (X := X)).out x
      (e.symm (Multiplicative.ofAdd a)) n hn (by rw [← map_pow, hh, map_one])
    exact Multiplicative.ofAdd.injective (e.symm.injective (h1.trans (map_one e.symm).symm))
  obtain ⟨n, ⟨b⟩⟩ := free_abelian h
  let f := (MulEquiv.op e).trans MulOpposite.opMulEquiv.symm
  exact ⟨n, ⟨(f.trans b.toMultiplicative).trans (periodEquiv n)⟩⟩

/-- A nonempty compact connected aspherical CW complex with abelian fundamental
group has the homotopy type of a finite-dimensional torus. -/
theorem cw_abelian_aspherical_torus [Nonempty X] :
    ∃ n : ℕ, Nonempty (ContinuousMap.HomotopyEquiv X (Fin n → Circle)) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have := cw_t2 (X := X)
  have := cw_locallyPathConnected (X := X)
  have := cw_connected_nonempty_pathConnected (X := X)
  have := contractible_pathCover x
  have hp := PathCover.quotientCover (x := x) cw_compact_semilocallySimple
  obtain ⟨n, ⟨f⟩⟩ := deck_equiv x
  have hq := pi_cover Circle.isAddQuotientCoveringMap_exp.toMultiplicative n
  exact ⟨n, homotopyEquiv_of_regularCovers hp hq f⟩

private def torusSucc (n : ℕ) : (Fin (n + 1) → Circle) ≃ₜ Circle × (Fin n → Circle) where
  toEquiv := (Fin.consEquiv fun _ : Fin (n + 1) ↦ Circle).symm
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
  continuous_invFun := by
    apply continuous_pi
    intro i
    cases i using Fin.cases with
    | zero => exact continuous_fst
    | succ i => exact (continuous_apply i).comp continuous_snd

/-- The homology of a finite product of circles is torsion-free. -/
theorem torus_torsionFreeHomology (n : ℕ) : TorsionFreeHomologySpace (Fin n → Circle) := by
  induction n with
  | zero => exact subsingleton_torsionFreeHomology
  | succ n ih =>
    exact (Homeomorph.torsionFreeHomologySpace_iff (torusSucc n)).mpr
      (circleProd_torsionFreeHomology _)

/-- The Euler characteristic of a positive-dimensional torus is zero. -/
theorem torus_eulerZero (n : ℕ) : EulerCharacteristicZeroSpace (Fin (n + 1) → Circle) := by
  induction n with
  | zero =>
    exact (Homeomorph.eulerCharacteristicZeroSpace_iff
      (Homeomorph.piUnique (fun _ : Fin 1 ↦ Circle))).mpr circle_eulerCharacteristicZero
  | succ n ih =>
    exact (Homeomorph.eulerCharacteristicZeroSpace_iff (torusSucc (n + 1))).mpr
      (circleProd_eulerCharacteristicZero_of_eulerCharacteristicZero _)

/-- Every compact connected aspherical CW complex with abelian fundamental group
has torsion-free integral homology. -/
theorem cw_abelian_aspherical_torsionFreeHomology : TorsionFreeHomologySpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact subsingleton_torsionFreeHomology
  obtain ⟨n, ⟨f⟩⟩ := cw_abelian_aspherical_torus (X := X)
  let e : ULift.{u} (Fin n → Circle) ≃ₜ (Fin n → Circle) := Homeomorph.ulift
  exact (torsionFreeHomologySpace_iff_of_homotopyEquiv
    (f.trans e.symm.toHomotopyEquiv)).mpr
    ((Homeomorph.torsionFreeHomologySpace_iff e).mpr (torus_torsionFreeHomology n))

/-- If noncontractible, a compact connected aspherical CW complex with abelian
fundamental group has Euler characteristic zero. -/
theorem cw_abelian_aspherical_eulerZero (hn : ¬ContractibleSpace X) :
    EulerCharacteristicZeroSpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact subsingleton_not_contractible_eulerCharacteristicZero hn
  obtain ⟨n, ⟨f⟩⟩ := cw_abelian_aspherical_torus (X := X)
  match n with
  | 0 =>
    have : ContractibleSpace (Fin 0 → Circle) := nonempty_subsingleton_contractible
    exact (hn (contractibleSpace_of_homotopyEquiv f)).elim
  | n + 1 =>
    let e : ULift.{u} (Fin (n + 1) → Circle) ≃ₜ (Fin (n + 1) → Circle) := Homeomorph.ulift
    exact (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
      (f.trans e.symm.toHomotopyEquiv)).mpr
      ((Homeomorph.eulerCharacteristicZeroSpace_iff e).mpr (torus_eulerZero n))

/-- A compact connected aspherical CW complex with abelian fundamental group and
at least two points admits an H-space structure. -/
theorem cw_abelian_aspherical_hSpace (h : ¬Subsingleton X) : AdmitsHSpaceStructure X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp h
  obtain ⟨_, ⟨f⟩⟩ := cw_abelian_aspherical_torus (X := X)
  exact cw_compact_hSpace_of_group_homotopyEquiv f

end TopologyByExample.CWComplexes

end
end _Consolidated_003
