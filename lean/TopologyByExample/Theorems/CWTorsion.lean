/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin029
public import TopologyByExample.Theorems.SparseTwin032

/-!
# `TopologyByExample.Theorems.CWTorsion`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWTorsionLift
section _Consolidated_001

/-!
# Lifting a finite CW structure to a regular cover

Choose one lift of each characteristic disk and translate by the group of the
covering. Only finitely many translates of a compact set meet any given compact
set. This gives both closure finiteness and the weak topology on the total space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Metric Function

namespace TopologyByExample.CWComplexes

universe u

namespace LiftCells

variable {E X G : Type u} [TopologicalSpace E] [TopologicalSpace X] [Group G] [MulAction G E]
  {p : E → X}

private lemma cover_t2 [T2Space X] (hp : IsCoveringMap p) : T2Space E := by
  constructor
  intro a b h
  by_cases he : p a = p b
  · exact hp.isSeparatedMap a b he h
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation he
  exact ⟨_, _, hu.preimage hp.continuous, hv.preimage hp.continuous, ha, hb, hd.preimage p⟩

private lemma compact_nhds [LocallyCompactSpace X] (hp : IsCoveringMap p) (e : E) :
    ∃ K ∈ 𝓝 e, IsCompact K := by
  obtain ⟨φ, he, _⟩ := hp.isLocalHomeomorph e
  obtain ⟨K, hc, hi, hK⟩ := exists_compact_subset φ.open_target (φ.map_source he)
  refine ⟨φ.symm '' K, ?_, hc.image_of_continuousOn (φ.continuousOn_symm.mono hK)⟩
  filter_upwards [φ.open_source.mem_nhds he,
    (φ.continuousAt he).preimage_mem_nhds (mem_interior_iff_mem_nhds.mp hi)] with x hx hx'
  exact ⟨φ x, hx', φ.left_inv hx⟩

private lemma finite_translates [T2Space X] (hp : IsQuotientCoveringMap p G) {K L : Set E}
    (hK : IsCompact K) (hL : IsCompact L) :
    ∃ S : Finset G, ∀ g : G, ∀ e ∈ K, g • e ∈ L → g ∈ S := by
  have := hp.toContinuousConstSMul
  let U : G → Set (E × E) := fun g ↦ interior {z | ∀ h : G, h • z.1 = z.2 → h = g}
  have hcov : {z : E × E | p z.2 = p z.1} ⊆ ⋃ g, U g := by
    rintro ⟨a, b⟩ he
    change p b = p a at he
    obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp he
    obtain ⟨V, hv, hd⟩ := hp.disjoint a
    refine mem_iUnion.mpr ⟨g, mem_interior_iff_mem_nhds.mpr ?_⟩
    have hV : (fun b : E ↦ g⁻¹ • b) ⁻¹' V ∈ 𝓝 (g • a) :=
      (continuous_const_smul (g⁻¹)).continuousAt.preimage_mem_nhds (by simpa)
    filter_upwards [prod_mem_nhds hv hV] with z hz
    intro h hh
    have h1 := hd (g⁻¹ * h) ⟨g⁻¹ • z.2, ⟨z.1, hz.1, by simp only [mul_smul, hh]⟩, hz.2⟩
    exact (inv_mul_eq_one.mp h1).symm
  have hc := (hK.prod hL).inter_right
    (isClosed_eq (hp.continuous.comp continuous_snd) (hp.continuous.comp continuous_fst))
  obtain ⟨S, hS⟩ := hc.elim_finite_subcover U (fun _ ↦ isOpen_interior)
    (inter_subset_right.trans hcov)
  refine ⟨S, fun g e he hg ↦ ?_⟩
  obtain ⟨h, hh, hu⟩ := mem_iUnion₂.mp (hS (a := (e, g • e)) ⟨⟨he, hg⟩, hp.map_smul g⟩)
  exact (interior_subset hu g rfl).symm ▸ hh

variable [cw : CWComplex (univ : Set X)]

private abbrev Disk (n : ℕ) := ↥(closedBall (0 : Fin n → ℝ) 1)

private lemma lift_disk (hp : IsQuotientCoveringMap p G) (n : ℕ) (j : cw.cell n) :
    ∃ f : (Fin n → ℝ) → E, ContinuousOn f (closedBall 0 1) ∧
      ∀ v ∈ closedBall 0 1, p (f v) = cw.map n j v := by
  classical
  let a : Disk n := ⟨0, mem_closedBall_self zero_le_one⟩
  have hcv := convex_closedBall (0 : Fin n → ℝ) (1 : ℝ)
  have := hcv.contractibleSpace ⟨_, a.property⟩
  have := Convex.locallyPathConnectedSpace _ hcv
  let F : C(Disk n, X) := ⟨fun v ↦ cw.map n j v.val, (cw.continuousOn n j).domRestrict⟩
  obtain ⟨e, he⟩ := hp.surjective (F a)
  obtain ⟨L, ⟨_, hL⟩, _⟩ := hp.isCoveringMap.existsUnique_continuousMap_lifts F a e he
  let f : (Fin n → ℝ) → E := fun v ↦ if h : v ∈ closedBall 0 1 then L ⟨v, h⟩ else e
  have hf (v : Disk n) : f v.val = L v := dite_eq_left v.property
  refine ⟨f, continuousOn_iff_continuous_domRestrict.mpr ?_, ?_⟩
  · rw [show (closedBall 0 1).domRestrict f = L from funext hf]
    exact L.continuous
  · intro v hv
    exact (congrArg p (hf ⟨v, hv⟩)).trans (congrFun hL ⟨v, hv⟩)

variable (hp : IsQuotientCoveringMap p G)

private def liftMap (n : ℕ) (j : G × cw.cell n) : (Fin n → ℝ) → E :=
  fun v ↦ j.1 • (lift_disk hp n j.2).choose v

private lemma continuous_liftMap (n : ℕ) (j : G × cw.cell n) :
    ContinuousOn (liftMap hp n j) (closedBall 0 1) := by
  have := hp.toContinuousConstSMul
  exact (continuous_const_smul j.1).comp_continuousOn (lift_disk hp n j.2).choose_spec.1

private lemma proj_liftMap (n : ℕ) (j : G × cw.cell n) {v : Fin n → ℝ}
    (hv : v ∈ closedBall 0 1) : p (liftMap hp n j v) = cw.map n j.2 v :=
  (hp.map_smul j.1).trans ((lift_disk hp n j.2).choose_spec.2 _ hv)

private lemma left_inv (n : ℕ) (j : G × cw.cell n) {v : Fin n → ℝ} (hv : v ∈ ball 0 1) :
    (cw.map n j.2).symm (p (liftMap hp n j v)) = v := by
  rw [proj_liftMap hp n j (ball_subset_closedBall hv)]
  exact (cw.map n j.2).left_inv (by rw [cw.source_eq]; exact hv)

private def liftEquiv (n : ℕ) (j : G × cw.cell n) : PartialEquiv (Fin n → ℝ) E where
  toFun := liftMap hp n j
  invFun e := (cw.map n j.2).symm (p e)
  source := ball 0 1
  target := liftMap hp n j '' ball 0 1
  map_source' v hv := ⟨v, hv, rfl⟩
  map_target' := by
    rintro _ ⟨v, hv, rfl⟩
    rwa [left_inv hp n j hv]
  left_inv' _ hv := left_inv hp n j hv
  right_inv' := by
    rintro _ ⟨v, hv, rfl⟩
    rw [left_inv hp n j hv]

private lemma continuous_inv (n : ℕ) (j : G × cw.cell n) :
    ContinuousOn (liftEquiv hp n j).symm (liftEquiv hp n j).target := by
  refine (cw.continuousOn_symm n j.2).comp hp.continuous.continuousOn ?_
  rintro _ ⟨v, hv, rfl⟩
  rw [proj_liftMap hp n j (ball_subset_closedBall hv)]
  exact (cw.map n j.2).map_source (by rw [cw.source_eq]; exact hv)

private lemma disjoint_cells :
    (univ : Set (Σ n, G × cw.cell n)).PairwiseDisjoint
      (fun c ↦ liftMap hp c.1 c.2 '' ball 0 1) := by
  have := hp.isCancelSMul
  rintro ⟨n, g, i⟩ _ ⟨m, h, j⟩ _ hne
  apply disjoint_left.mpr
  rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
  change liftMap hp m (h, j) w = liftMap hp n (g, i) v at he
  have hproj := congrArg p he
  rw [proj_liftMap hp _ _ (ball_subset_closedBall hw),
    proj_liftMap hp _ _ (ball_subset_closedBall hv)] at hproj
  have hij := CWComplex.eq_of_not_disjoint_openCell (C := (univ : Set X)) (j := j) (i := i)
    (not_disjoint_iff.mpr ⟨cw.map n i v, ⟨w, hw, hproj⟩, ⟨v, hv, rfl⟩⟩)
  cases hij
  have hwv := (cw.map _ _).injOn (by rw [cw.source_eq]; exact hw)
    (by rw [cw.source_eq]; exact hv) hproj
  subst w
  have hhg : h = g := IsCancelSMul.right_cancel h g _ he
  subst h
  exact hne rfl

variable [T2Space X] [CompactSpace X]

private lemma finite_near {L : Set E} (hL : IsCompact L) :
    ∃ S : Finset G, ∀ e ∈ L, ∀ n (j : cw.cell n), p e ∈ cwClosedCell n j →
      ∃ g ∈ S, e ∈ liftMap hp n (g, j) '' closedBall 0 1 := by
  have : Finite (Σ n, cw.cell n) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let K := ⋃ i : Σ n, cw.cell n, (lift_disk hp i.1 i.2).choose '' closedBall 0 1
  have hK : IsCompact K := isCompact_iUnion fun i ↦
    (isCompact_closedBall _ _).image_of_continuousOn (lift_disk hp i.1 i.2).choose_spec.1
  obtain ⟨S, hS⟩ := finite_translates hp hK hL
  refine ⟨S, ?_⟩
  rintro e he n j ⟨v, hv, hev⟩
  have h := ((lift_disk hp n j).choose_spec.2 v hv).trans hev
  obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp h.symm
  have hk : (lift_disk hp n j).choose v ∈ K :=
    mem_iUnion.mpr ⟨⟨n, j⟩, v, hv, rfl⟩
  exact ⟨g, hS g _ hk (mem_of_eq_of_mem hg he), v, hv, hg⟩

private lemma finite_frontier (n : ℕ) (j : G × cw.cell n) :
    ∃ I : ∀ m, Finset (G × cw.cell m), MapsTo (liftMap hp n j) (sphere 0 1)
      (⋃ (m < n) (i ∈ I m), liftMap hp m i '' closedBall 0 1) := by
  classical
  have hc := (isCompact_sphere (0 : Fin n → ℝ) 1).image_of_continuousOn
    ((continuous_liftMap hp n j).mono sphere_subset_closedBall)
  obtain ⟨S, hS⟩ := finite_near hp hc
  obtain ⟨I, hI⟩ := cw.mapsTo' n j.2
  refine ⟨fun m ↦ S ×ˢ I m, ?_⟩
  intro v hv
  obtain ⟨m, hm, hw⟩ := mem_iUnion₂.mp (hI hv)
  obtain ⟨i, hi, hvi⟩ := mem_iUnion₂.mp hw
  obtain ⟨g, hg, hgi⟩ := hS _ ⟨v, hv, rfl⟩ m i (by
    rw [proj_liftMap hp _ _ (sphere_subset_closedBall hv)]
    exact hvi)
  exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion₂.mpr ⟨(g, i), Finset.mem_product.mpr ⟨hg, hi⟩, hgi⟩⟩

omit [TopologicalSpace E] [T2Space X] [CompactSpace X] in
private lemma mem_closed (e : E) : ∃ (n : ℕ) (j : cw.cell n), p e ∈ cwClosedCell n j := by
  have hu : (⋃ (n : ℕ) (i : cw.cell n), cwClosedCell n i) = univ := cw.union'
  exact mem_iUnion₂.mp (hu.symm ▸ mem_univ (p e))

private lemma cover_cells :
    (⋃ (n : ℕ) (j : G × cw.cell n), liftMap hp n j '' closedBall 0 1) = univ := by
  refine eq_univ_iff_forall.mpr fun e ↦ ?_
  obtain ⟨n, i, hi⟩ := mem_closed (p := p) e
  obtain ⟨_, h⟩ := finite_near hp (isCompact_singleton (x := e))
  obtain ⟨g, _, hg⟩ := h e rfl n i hi
  exact mem_iUnion₂.mpr ⟨n, (g, i), hg⟩

private lemma weak_topology (A : Set E)
    (h : ∀ n (j : G × cw.cell n), IsClosed (A ∩ liftMap hp n j '' closedBall 0 1)) :
    IsClosed A := by
  have : Finite (Σ n, cw.cell n) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro e he
  obtain ⟨K, hk, hc⟩ := compact_nhds hp.isCoveringMap e
  obtain ⟨S, hS⟩ := finite_near hp hc
  let V := ⋃ g : S, ⋃ i : Σ n, cw.cell n, A ∩ liftMap hp i.1 (g.val, i.2) '' closedBall 0 1
  have hV : IsClosed V := isClosed_iUnion_of_finite fun _ ↦
    isClosed_iUnion_of_finite fun _ ↦ h _ _
  have heV : e ∈ Vᶜ := by
    intro hv
    obtain ⟨_, _, heA, _⟩ := mem_iUnion₂.mp hv
    exact he heA
  filter_upwards [hk, hV.isOpen_compl.mem_nhds heV] with y hy hny
  intro hyA
  obtain ⟨n, i, hi⟩ := mem_closed (p := p) y
  obtain ⟨g, hg, hgi⟩ := hS y hy n i hi
  exact hny (mem_iUnion₂.mpr ⟨⟨g, hg⟩, ⟨n, i⟩, hyA, hgi⟩)

@[instance_reducible] private def liftedCW : CWComplex (univ : Set E) where
  cell n := G × cw.cell n
  map := liftEquiv hp
  source_eq _ _ := rfl
  continuousOn := continuous_liftMap hp
  continuousOn_symm := continuous_inv hp
  pairwiseDisjoint' := disjoint_cells hp
  mapsTo' := finite_frontier hp
  closed' A _ := weak_topology hp A
  union' := cover_cells hp

end LiftCells

/-- The total space of a regular covering of a compact CW complex is a CW complex. -/
theorem regularCover_cw {E X G : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [Group G] [MulAction G E] [h : CWComplexSpace X] [CompactSpace X]
    {p : E → X} (hp : IsQuotientCoveringMap p G) : CWComplexSpace E := by
  have := h.t2
  let := h.cw.some
  exact ⟨LiftCells.cover_t2 hp.isCoveringMap, ⟨LiftCells.liftedCW hp⟩⟩

/-- The universal cover of a connected compact aspherical CW complex is contractible. -/
theorem contractible_pathCover {X : Type u} [TopologicalSpace X] [CWComplexSpace X]
    [CompactSpace X] [PreconnectedSpace X] [AsphericalSpace X] (x : X) :
    ContractibleSpace (PathCover x) := by
  have : Nonempty X := ⟨x⟩
  have := cw_locallyPathConnected (X := X)
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  have hp := PathCover.quotientCover (x := x) cw_compact_semilocallySimple
  have := regularCover_cw hp
  have := PathCover.simplyConnected hp.isCoveringMap
  have : AsphericalSpace (PathCover x) :=
    ⟨fun e n hn ↦ by
      have := AsphericalSpace.out e.proj n hn
      exact (coveringHomotopyGroupEquiv hp.isCoveringMap e hn).subsingleton⟩
  exact cw_simplyConnected_aspherical_contractible

end TopologyByExample.CWComplexes

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWCoverVanishing
section _Consolidated_002

/-!
# Bounded homology of covering spaces of compact CW complexes

For a fixed covering map, consider domains over which all its pullbacks have bounded
homology. This property passes along homotopy equivalences by homotopy lifting, and
through binary open covers by Mayer–Vietoris. This permits cell induction without
imposing any bound on the number of sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes
namespace CoverVanishing

universe u v w

private def Bounded (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∃ N : ℕ, ∀ n > N, Subsingleton (SingularHomology ℤ Z n)

private theorem dominated {Z W : Type u} [TopologicalSpace Z] [TopologicalSpace W]
    (a : C(Z, W)) (b : C(W, Z)) (h : (ContinuousMap.id Z).Homotopic (b.comp a))
    (hw : Bounded W) : Bounded Z := by
  obtain ⟨N, hN⟩ := hw
  refine ⟨N, fun n hn ↦ ⟨fun x y ↦ ?_⟩⟩
  have := hN n hn
  have he := singularHomologyMap_congr_homotopic ℤ h n
  rw [singularHomologyMap_id, singularHomologyMap_comp] at he
  change (𝟙 (SingularHomology ℤ Z n)) x = (𝟙 (SingularHomology ℤ Z n)) y
  rw [he]
  exact congrArg (singularHomologyMap ℤ b n)
    (Subsingleton.elim (singularHomologyMap ℤ a n x) (singularHomologyMap ℤ a n y))

private abbrev Pull {E B X : Type*} [TopologicalSpace X] [TopologicalSpace B]
    (p : E → B) (f : C(X, B)) := {z : X × E // f z.1 = p z.2}

private def Good {E B : Type*} [TopologicalSpace B] [TopologicalSpace E]
    (p : E → B) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : C(X, B), Bounded (Pull p f)

variable {B : Type*} [TopologicalSpace B]

private theorem transfer {E : Type (max u v w)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (hy : Good p Y) : Good p X := by
  intro f
  obtain ⟨H⟩ := e.left_inv
  let F : C(I × Pull p f, B) := ⟨fun z ↦ f (H.symm (z.1, z.2.val.1)), by fun_prop⟩
  let g : C(Pull p f, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  have h0 (z : Pull p f) : F (0, z) = p (g z) :=
    (congrArg f (H.symm.map_zero_left z.val.1)).trans z.property
  let L := hp.liftHomotopy F g h0
  have hL (t : I) (z : Pull p f) : f (H.symm (t, z.val.1)) = p (L (t, z)) :=
    (congrFun (hp.liftHomotopy_lifts F g h0) (t, z)).symm
  let a : C(Pull p f, Pull p (f.comp e.invFun)) :=
    ⟨fun z ↦ ⟨(e z.val.1, L (1, z)), (congrArg f (H.symm.map_one_left z.val.1)).symm.trans
      (hL 1 z)⟩, by fun_prop⟩
  let b : C(Pull p (f.comp e.invFun), Pull p f) :=
    ⟨fun z ↦ ⟨(e.invFun z.val.1, z.val.2), z.property⟩, by fun_prop⟩
  refine dominated a b ⟨?_⟩ (hy _)
  exact {
    toFun := fun z ↦ ⟨(H.symm (z.1, z.2.val.1), L z), hL z.1 z.2⟩
    continuous_toFun := by fun_prop
    map_zero_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_zero_left z.val.1)
      (hp.liftHomotopy_zero F g h0 z))
    map_one_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_one_left z.val.1) rfl) }

variable {E : Type u} [TopologicalSpace E] {p : E → B}

private theorem discrete (hp : IsCoveringMap p) (X : Type v) [TopologicalSpace X]
    [DiscreteTopology X] : Good p X := by
  intro f
  have : DiscreteTopology (Pull p f) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun z ↦ ?_
    have := (hp (p z.val.2)).discreteTopology_fiber
    let y : ↥(p ⁻¹' {p z.val.2}) := ⟨z.val.2, rfl⟩
    obtain ⟨V, hV, hye⟩ := isOpen_induced_iff.mp (isOpen_discrete ({y} : Set (p ⁻¹' {p z.val.2})))
    have heq : ({z} : Set (Pull p f)) = Subtype.val ⁻¹' (({z.val.1} : Set X) ×ˢ V) := by
      ext w
      constructor
      · rintro (rfl : w = z)
        exact ⟨rfl, show y ∈ Subtype.val ⁻¹' V by rw [hye]; exact rfl⟩
      · rintro ⟨hx, hy⟩
        change w.val.1 = z.val.1 at hx
        have h : p w.val.2 = p z.val.2 := w.property.symm.trans ((congrArg f hx).trans z.property)
        have hy' : (⟨w.val.2, h⟩ : ↥(p ⁻¹' {p z.val.2})) ∈ Subtype.val ⁻¹' V := hy
        rw [hye] at hy'
        exact Subtype.ext (Prod.ext hx (congrArg Subtype.val (show _ = y from hy')))
    rw [heq]
    exact ((isOpen_discrete _).prod hV).preimage continuous_subtypeVal
  exact ⟨0, fun _ hn ↦ totallyDisconnected_singularHomology_subsingleton ℤ hn⟩

private theorem contractible {E : Type (max u v)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) (X : Type v) [TopologicalSpace X]
    [ContractibleSpace X] : Good p X := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X PUnit.{v+1}
  exact transfer.{u,v,v} hp e (discrete hp _)

private theorem restrict {X : Type v} [TopologicalSpace X] (f : C(X, B)) (U : Set X)
    (h : Good p U) :
    Bounded ((fun z : Pull p f ↦ z.val.1) ⁻¹' U : Set (Pull p f)) := by
  let g := f.comp (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X))
  let e : ↥((fun z : Pull p f ↦ z.val.1) ⁻¹' U) ≃ₜ Pull p g :=
    { toFun := fun z ↦ ⟨(⟨z.val.val.1, z.property⟩, z.val.val.2), z.val.property⟩
      invFun := fun z ↦ ⟨⟨(z.val.1.val, z.val.2), z.property⟩, z.val.1.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  obtain ⟨N, hN⟩ := h g
  refine ⟨N, fun n hn ↦ ?_⟩
  have := hN n hn
  exact (Homeomorph.singularHomologyEquiv ℤ e n).toEquiv.subsingleton

private theorem union {X : Type v} [TopologicalSpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hu' : Good p U) (hv' : Good p V) (hi : Good p (U ∩ V : Set X)) : Good p X := by
  intro f
  let π : Pull p f → X := fun z ↦ z.val.1
  have hπ : Continuous π := by unfold π; fun_prop
  have hcov : π ⁻¹' U ∪ π ⁻¹' V = univ := by rw [← preimage_union, hc, preimage_univ]
  obtain ⟨a, ha⟩ := restrict f U hu'
  obtain ⟨b, hb⟩ := restrict f V hv'
  obtain ⟨c, hd⟩ := restrict f (U ∩ V) hi
  refine ⟨a + b + c + 1, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have : Subsingleton (SingularHomology ℤ (π ⁻¹' U : Set (Pull p f)) (m+1)) := ha _ (by omega)
  have : Subsingleton (SingularHomology ℤ (π ⁻¹' V : Set (Pull p f)) (m+1)) := hb _ (by omega)
  have : Subsingleton (SingularHomology ℤ (π ⁻¹' U ∩ π ⁻¹' V : Set (Pull p f)) m) := hd m (by omega)
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨z, hz⟩ := (mayerVietoris_exact_right ℤ (hu.preimage hπ) (hv.preimage hπ)
    hcov m (x - y)).mp (Subsingleton.elim _ _)
  rw [Subsingleton.elim z 0, map_zero] at hz
  exact sub_eq_zero.mp hz.symm

private theorem sphere (hp : IsCoveringMap p) (k : ℕ) : Good p (EuclSphere k) := by
  induction k with
  | zero =>
    have := euclSphereZeroHomeomorphBool.symm.discreteTopology
    exact discrete hp _
  | succ k ih =>
    have := euclSphereLower_contractible k
    have := euclSphereUpper_contractible k
    exact union (isOpen_euclSphereLower k) (isOpen_euclSphereUpper k)
      (euclSphereLower_union_upper k) (contractible.{u,0} hp _) (contractible.{u,0} hp _)
      (transfer.{u,0,0} hp (euclSphereInterHomotopyEquiv k) ih)

private theorem attach (hp : IsCoveringMap p) {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d : ℕ} (ca : CellAttach Y A d) (hA : Good p A) : Good p Y := by
  have hv := ca.isClosed_A.isOpen_compl
  have := ca.openCell_contractible
  have hg := contractible.{u,u} hp (Aᶜ : Set Y)
  cases d with
  | zero =>
    have hu : IsOpen A := by
      have hc : IsClosed (Aᶜ : Set Y) := by
        rw [ca.compl_eq_singleton_zero]
        exact isClosed_singleton
      simpa using hc.isOpen_compl
    have : IsEmpty ↥(A ∩ Aᶜ : Set Y) := ⟨fun z ↦ z.property.2 z.property.1⟩
    exact union hu hv (union_compl_self A) hA hg (discrete hp _)
  | succ k =>
    have hc : {ca.center}ᶜ ∪ Aᶜ = (univ : Set Y) := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y = ca.center
      · subst y; exact Or.inr ca.center_mem_compl
      exact Or.inl hy
    refine union isClosed_singleton.isOpen_compl hv hc
      (transfer.{u,u,u} hp ca.puncturedHomotopyEquiv hA) hg ?_
    let e := ca.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere k).trans (piSphereHomeomorphEuclSphere k).toHomotopyEquiv)
    exact transfer.{u,u,0} hp e (sphere hp k)

private theorem compactCW (hp : IsCoveringMap p) (X : Type u) [TopologicalSpace X]
    [h : CWComplexSpace X] [CompactSpace X] : Good p X := by
  classical
  have := h.t2
  let hCW := h.cw.some
  let : Topology.CWComplex (univ : Set X) := hCW
  have : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  let cells (S : Finset (Σ n, hCW.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux : ∀ S, IsClosed (cells S) → Good p (cells S) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hc
      rcases S.eq_empty_or_nonempty with rfl | hs
      · have : IsEmpty ↥(cells ∅) := ⟨fun z ↦ by simpa [cells] using z.property⟩
        exact discrete hp _
      obtain ⟨c, hcs, _, hclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hs hc
      have hsub : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ ht _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase ht) hx
      apply attach hp ca
      exact transfer.{u,u,u} hp (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv
        (ih _ (Finset.erase_ssubset hcs) hclosed)
  have hall : cells Finset.univ = univ := by
    have he : (⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i := by rw [he]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact mem_biUnion (Finset.mem_univ (⟨n, i⟩ : Σ n, hCW.cell n)) hi
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact transfer.{u,u,u} hp e.symm.toHomotopyEquiv (aux _ (hall.symm ▸ isClosed_univ))

end CoverVanishing

open CoverVanishing
universe u

/-- The integral singular homology of any covering space of a compact CW complex
vanishes in sufficiently high degrees, with no finiteness assumption on the fibres. -/
theorem covering_compact_cw_vanishing {E X : Type u} [TopologicalSpace E] [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] {p : E → X} (hp : IsCoveringMap p) :
    ∃ N : ℕ, ∀ n > N, Subsingleton (SingularHomology ℤ E n) := by
  let e : E ≃ₜ Pull p (ContinuousMap.id X) :=
    { toFun := fun z ↦ ⟨(p z, z), rfl⟩
      invFun := fun z ↦ z.val.2
      left_inv := fun _ ↦ rfl
      right_inv := fun z ↦ Subtype.ext (Prod.ext z.property.symm rfl)
      continuous_toFun := (hp.continuous.prodMk continuous_id).subtype_mk _
      continuous_invFun := by fun_prop }
  obtain ⟨N, hN⟩ := compactCW hp X (ContinuousMap.id X)
  refine ⟨N, fun n hn ↦ ?_⟩
  have := hN n hn
  exact (Homeomorph.singularHomologyEquiv ℤ e n).toEquiv.subsingleton

end TopologyByExample.CWComplexes

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWTorsion
section _Consolidated_003

/-!
# Fundamental groups of compact connected aspherical CW complexes

A nontrivial torsion element would give an intermediate cover with nonzero
integral homology in arbitrarily high degrees. This contradicts the homology
bound for covers of compact CW complexes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes

universe u

/-- Every compact connected aspherical CW complex has torsion-free fundamental group. -/
theorem cw_compact_connected_aspherical_torsionFree {X : Type u} [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [AsphericalSpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  by_contra hne
  let a := MulOpposite.op g
  have ha : a ≠ 1 := fun he ↦ hne (congrArg MulOpposite.unop he)
  have hpow : a ^ n = 1 := by
    change MulOpposite.op g ^ n = 1
    rw [← MulOpposite.op_pow, hg, MulOpposite.op_one]
  have hf := isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, hpow⟩
  let H := Subgroup.zpowers a
  have : Finite H := hf.finite_zpowers
  have : Nontrivial H := H.nontrivial_iff_ne_bot.mpr (Subgroup.zpowers_ne_bot.mpr ha)
  have : Nonempty X := ⟨x⟩
  have := cw_locallyPathConnected (X := X)
  have := cw_connected_nonempty_pathConnected (X := X)
  have := contractible_pathCover x
  have hp := PathCover.quotientCover (x := x) cw_compact_semilocallySimple
  obtain ⟨B, t, q, r, hq, hr, _⟩ := intermediate_cover H hp
  obtain ⟨N, hN⟩ := covering_compact_cw_vanishing hr
  obtain ⟨m, hm, hnt⟩ := cyclic_quotient_unbounded hq N
  obtain ⟨a, b, hab⟩ := hnt.exists_pair_ne
  exact hab ((hN m hm).elim a b)

end TopologyByExample.CWComplexes

end
end _Consolidated_003
