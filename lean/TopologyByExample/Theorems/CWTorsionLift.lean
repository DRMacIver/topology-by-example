/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWTorsionCover
public import TopologyByExample.Theorems.CWAspherical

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
