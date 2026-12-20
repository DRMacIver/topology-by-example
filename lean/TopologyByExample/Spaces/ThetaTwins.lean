/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWProductAttachments
import all TopologyByExample.Theorems.SparseTwin031

/-!
# Oscillating cylinders at opposite vertices of a theta graph prism

The two vertices of the theta graph are exchanged by a fixed-point-free homeomorphism.
On a product with another CW-complex, keep that factor fixed and reflect the interval.
The resulting map exchanges two marked vertices, so it extends by interchanging the two
attached cylinders.

The product-cell argument adapts Gemini's proof (Google's AI model) in SparseTwin031.
The attachment arguments adapt the example PTheta in LeafBundle003.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function CategoryTheory ContinuousMap
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u v

/-! ### Vertices in a product cell structure -/

section CWProduct

/-- Whitehead's product structure includes every pair of vertices as a vertex. -/
theorem prod_cwComplex_marked {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [T2Space Y] [LocallyCompactSpace X]
    (cwX : Topology.CWComplex (Set.univ : Set X)) (cwY : Topology.CWComplex (Set.univ : Set Y)) :
    ∃ a : Topology.CWComplex (Set.univ : Set (X × Y)), ∀ i j, ∃ k,
      a.map 0 k 0 = (cwX.map 0 i 0, cwY.map 0 j 0) := by
  let : Topology.CWComplex (Set.univ : Set X) := cwX
  let : Topology.CWComplex (Set.univ : Set Y) := cwY
  classical
  let cellProd (k : ℕ) : Type (max u v) := Σ m : Fin (k + 1), cwX.cell m.val × cwY.cell (k - m.val)
  let mapProd (k : ℕ) (c : cellProd k) : PartialEquiv (Fin k → ℝ) (X × Y) :=
    (finSplitOfLe c.1).toEquiv.toPartialEquiv.trans
      ((cwX.map c.1.val c.2.1).prod (cwY.map (k - c.1.val) c.2.2))
  have hsrc : ∀ k (c : cellProd k), (mapProd k c).source = Metric.ball 0 1 := fun k c ↦ by
    ext v
    simp only [mapProd, PartialEquiv.trans_source, Equiv.toPartialEquiv_source,
      Equiv.toPartialEquiv_apply, Homeomorph.coe_toEquiv, PartialEquiv.prod_source, cwX.source_eq,
      cwY.source_eq, Set.mem_inter_iff, Set.mem_univ, true_and, Set.mem_preimage, Set.mem_prod]
    exact (finSplitOfLe_mem_ball_iff c.1 v).symm
  have htgt : ∀ k (c : cellProd k),
      (mapProd k c).target =
        (cwX.map c.1.val c.2.1).target ×ˢ (cwY.map (k - c.1.val) c.2.2).target := fun k c ↦ by
    ext p
    simp only [PartialEquiv.trans_target, PartialEquiv.prod_target, PartialEquiv.prod_symm,
        PartialEquiv.prod_coe, Equiv.toPartialEquiv_target, preimage_univ, subset_univ,
        inf_of_le_left, mem_prod, mapProd]
  have hopen_eq : ∀ k (c : cellProd k),
      mapProd k c '' Metric.ball 0 1 =
        cwOpenCell c.1.val c.2.1 ×ˢ cwOpenCell (k - c.1.val) c.2.2 := by
    intro k c
    ext ⟨x, y⟩
    simp only [mapProd, PartialEquiv.trans_apply, Equiv.toPartialEquiv_apply,
      Homeomorph.coe_toEquiv, PartialEquiv.prod_coe, Set.mem_image, Set.mem_prod, cwOpenCell,
      Topology.RelCWComplex.openCell]
    constructor
    · rintro ⟨v, hv, hEq⟩
      rcases (finSplitOfLe_mem_ball_iff c.1 v).mp hv with ⟨hv1, hv2⟩
      rcases Prod.mk.inj hEq with ⟨rfl, rfl⟩
      exact ⟨⟨_, hv1, rfl⟩, ⟨_, hv2, rfl⟩⟩
    · rintro ⟨⟨v₁, hv₁, rfl⟩, ⟨v₂, hv₂, rfl⟩⟩
      refine ⟨(finSplitOfLe c.1).symm (v₁, v₂), ?_, ?_⟩
      · rw [finSplitOfLe_mem_ball_iff, Homeomorph.apply_symm_apply]
        exact ⟨hv₁, hv₂⟩
      · rw [Homeomorph.apply_symm_apply]; rfl
  have hclosed_eq : ∀ k (c : cellProd k),
      mapProd k c '' Metric.closedBall 0 1 =
        cwClosedCell c.1.val c.2.1 ×ˢ cwClosedCell (k - c.1.val) c.2.2 := by
    intro k c
    ext ⟨x, y⟩
    simp only [mapProd, PartialEquiv.trans_apply, Equiv.toPartialEquiv_apply,
      Homeomorph.coe_toEquiv, PartialEquiv.prod_coe, Set.mem_image, Set.mem_prod, cwClosedCell,
      Topology.RelCWComplex.closedCell]
    constructor
    · rintro ⟨v, hv, hEq⟩
      rcases (finSplitOfLe_mem_closedBall_iff c.1 v).mp hv with ⟨hv1, hv2⟩
      rcases Prod.mk.inj hEq with ⟨rfl, rfl⟩
      exact ⟨⟨_, hv1, rfl⟩, ⟨_, hv2, rfl⟩⟩
    · rintro ⟨⟨v₁, hv₁, rfl⟩, ⟨v₂, hv₂, rfl⟩⟩
      refine ⟨(finSplitOfLe c.1).symm (v₁, v₂), ?_, ?_⟩
      · rw [finSplitOfLe_mem_closedBall_iff, Homeomorph.apply_symm_apply]
        exact ⟨hv₁, hv₂⟩
      · rw [Homeomorph.apply_symm_apply]; rfl
  let cw : Topology.CWComplex (Set.univ : Set (X × Y)) := Topology.CWComplex.mk
    (cell := cellProd)
    (map := mapProd)
    (source_eq := hsrc)
    (continuousOn := fun k c ↦ by
      have hcont : ContinuousOn (fun p : (Fin c.1.val → ℝ) × (Fin (k - c.1.val) → ℝ) ↦
          (cwX.map c.1.val c.2.1 p.1, cwY.map (k - c.1.val) c.2.2 p.2))
          (Metric.closedBall 0 1 ×ˢ Metric.closedBall 0 1) :=
        (cwX.continuousOn c.1.val c.2.1).prodMap (cwY.continuousOn (k - c.1.val) c.2.2)
      refine hcont.comp (finSplitOfLe c.1).continuous.continuousOn fun v hv ↦ ?_
      exact (finSplitOfLe_mem_closedBall_iff c.1 v).mp hv)
    (continuousOn_symm := fun k c ↦ by
      rw [htgt]
      have hcont : ContinuousOn (fun p : X × Y ↦
          ((cwX.map c.1.val c.2.1).symm p.1, (cwY.map (k - c.1.val) c.2.2).symm p.2))
          ((cwX.map c.1.val c.2.1).target ×ˢ (cwY.map (k - c.1.val) c.2.2).target) :=
        (cwX.continuousOn_symm c.1.val c.2.1).prodMap (cwY.continuousOn_symm (k - c.1.val) c.2.2)
      exact (finSplitOfLe c.1).symm.continuous.comp_continuousOn hcont)
    (pairwiseDisjoint' := by
      rintro ⟨k₁, m₁, i₁, j₁⟩ _ ⟨k₂, m₂, i₂, j₂⟩ _ hne
      dsimp only [Function.onFun]
      rw [hopen_eq, hopen_eq]
      by_cases hXeq : (⟨m₁.val, i₁⟩ : Σ r, cwX.cell r) = ⟨m₂.val, i₂⟩
      · have hYne : (⟨k₁ - m₁.val, j₁⟩ : Σ r, cwY.cell r) ≠ ⟨k₂ - m₂.val, j₂⟩ := by
          intro hYeq
          apply hne
          rcases Sigma.mk.inj_iff.mp hXeq with ⟨hm, hi⟩
          rcases Sigma.mk.inj_iff.mp hYeq with ⟨hn, hj⟩
          have hk : k₁ = k₂ := by omega
          subst hk
          have hmFin : m₁ = m₂ := Fin.ext hm
          subst hmFin
          have hi' : i₁ = i₂ := eq_of_heq hi
          have hj' : j₁ = j₂ := eq_of_heq hj
          subst hi'; subst hj'; rfl
        have hdisjY := cwY.pairwiseDisjoint' (Set.mem_univ ⟨k₁ - m₁.val, j₁⟩)
          (Set.mem_univ ⟨k₂ - m₂.val, j₂⟩) hYne
        exact Set.disjoint_left.mpr fun p hp1 hp2 ↦ Set.disjoint_left.mp hdisjY hp1.2 hp2.2
      · have hdisjX := cwX.pairwiseDisjoint' (Set.mem_univ ⟨m₁.val, i₁⟩)
          (Set.mem_univ ⟨m₂.val, i₂⟩) hXeq
        exact Set.disjoint_left.mpr fun p hp1 hp2 ↦ Set.disjoint_left.mp hdisjX hp1.1 hp2.1)
    (mapsTo' := fun k ⟨m, i, j⟩ ↦ by
      obtain ⟨IX, hIX⟩ := Topology.CWComplex.mapsTo (C := (Set.univ : Set X)) m.val i
      obtain ⟨IY, hIY⟩ := Topology.CWComplex.mapsTo (C := (Set.univ : Set Y)) (k - m.val) j
      let Iprod : Π r : ℕ, Finset (cellProd r) := fun r ↦
        Finset.univ.biUnion fun a : Fin (r + 1) ↦
          (if ha : a.val < m.val ∧ r - a.val = k - m.val then
            (IX a.val).image fun i' ↦ ⟨a, i', cast (by rw [ha.2]) j⟩
          else ∅) ∪
          (if hb : a.val = m.val ∧ r - a.val < k - m.val then
            (IY (r - a.val)).image fun j' ↦ ⟨a, cast (by rw [hb.1]) i, j'⟩
          else ∅)
      refine ⟨Iprod, fun v hv ↦ ?_⟩
      rcases (finSplitOfLe_mem_sphere_iff m v).mp hv with ⟨hv1, hv2⟩ | ⟨hv1, hv2⟩
      · have hm1 := hIX hv1
        simp only [Set.mem_iUnion, exists_prop] at hm1
        obtain ⟨m', hm'lt, i', hi'mem, hxmem⟩ := hm1
        let r : ℕ := m' + (k - m.val)
        have hrk : r < k := by omega
        let a : Fin (r + 1) := ⟨m', by omega⟩
        have ha : a.val < m.val ∧ r - a.val = k - m.val := ⟨hm'lt, by dsimp only [r, a]; omega⟩
        let c' : cellProd r := ⟨a, i', cast (by rw [ha.2]) j⟩
        have hc'mem : c' ∈ Iprod r := by
          refine Finset.mem_biUnion.mpr ⟨a, Finset.mem_univ a, Finset.mem_union_left _ ?_⟩
          rw [dite_eq_left ha]
          exact Finset.mem_image.mpr ⟨i', hi'mem, rfl⟩
        refine Set.mem_iUnion₂.mpr ⟨r, hrk, Set.mem_iUnion₂.mpr ⟨c', hc'mem, ?_⟩⟩
        rw [hclosed_eq]
        refine ⟨hxmem, ?_⟩
        rw [cwClosedCell_cast ha.2.symm j]
        exact ⟨_, hv2, rfl⟩
      · have hm2 := hIY hv2
        simp only [Set.mem_iUnion, exists_prop] at hm2
        obtain ⟨n', hn'lt, j', hj'mem, hymem⟩ := hm2
        let r : ℕ := m.val + n'
        have hrk : r < k := by omega
        let a : Fin (r + 1) := ⟨m.val, by omega⟩
        have hsub : n' = r - a.val := by dsimp only [r, a]; omega
        have hb : a.val = m.val ∧ r - a.val < k - m.val := ⟨rfl, by omega⟩
        let j'' : cwY.cell (r - a.val) := cast (congrArg cwY.cell hsub) j'
        let c' : cellProd r := ⟨a, cast (by rw [hb.1]) i, j''⟩
        have hc'mem : c' ∈ Iprod r := by
          refine Finset.mem_biUnion.mpr ⟨a, Finset.mem_univ a, Finset.mem_union_right _ ?_⟩
          rw [dite_eq_left hb]
          refine Finset.mem_image.mpr ⟨j'', ?_, rfl⟩
          have hmem_cast : ∀ (q : ℕ) (hq : n' = q), cast (congrArg cwY.cell hq) j' ∈ IY q := by
            rintro q rfl; exact hj'mem
          exact hmem_cast (r - a.val) hsub
        refine Set.mem_iUnion₂.mpr ⟨r, hrk, Set.mem_iUnion₂.mpr ⟨c', hc'mem, ?_⟩⟩
        rw [hclosed_eq]
        refine ⟨⟨_, hv1, rfl⟩, ?_⟩
        change (mapProd k ⟨m, i, j⟩ v).2 ∈ cwClosedCell (r - a.val) j''
        rw [cwClosedCell_cast hsub j']
        exact hymem)
    (closed' := fun A _ hA ↦ cw_prod_isClosed A fun m i n j ↦ by
      let k := m + n
      let a : Fin (k + 1) := ⟨m, by omega⟩
      have hsub : n = k - a.val := by dsimp only [k, a]; omega
      let c : cellProd k := ⟨a, i, cast (by rw [hsub]) j⟩
      have hc := hA k c
      rw [hclosed_eq] at hc
      change IsClosed (A ∩ cwClosedCell m i ×ˢ cwClosedCell (k - a.val) (cast (by rw [hsub]) j))
        at hc
      rwa [cwClosedCell_cast hsub j] at hc)
    (union' := by
      ext ⟨x, y⟩
      simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
      have hx : x ∈ ⋃ (m : ℕ) (i : cwX.cell m), cwX.map m i '' Metric.closedBall 0 1 := by
        rw [cwX.union']; exact Set.mem_univ x
      have hy : y ∈ ⋃ (n : ℕ) (j : cwY.cell n), cwY.map n j '' Metric.closedBall 0 1 := by
        rw [cwY.union']; exact Set.mem_univ y
      simp only [Set.mem_iUnion] at hx hy
      obtain ⟨m, i, hxi⟩ := hx
      obtain ⟨n, j, hyj⟩ := hy
      let k := m + n
      let a : Fin (k + 1) := ⟨m, by omega⟩
      have hsub : n = k - a.val := by dsimp only [k, a]; omega
      refine ⟨k, ⟨a, i, cast (by rw [hsub]) j⟩, ?_⟩
      rw [hclosed_eq]
      refine ⟨hxi, ?_⟩
      change y ∈ cwClosedCell (k - a.val) (cast (by rw [hsub]) j)
      rw [cwClosedCell_cast hsub j]
      exact hyj)
  refine ⟨cw, fun i j ↦ ?_⟩
  exact ⟨(⟨0, i, j⟩ : cellProd 0), rfl⟩

end CWProduct

end TopologyByExample.CWComplexes

end

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.ThetaTwins

open CWComplexes Wild GraphStick SphereGadgets

variable (X : Type) [TopologicalSpace X]

/-- The theta symmetry moves every point of a product. -/
theorem product_hfpp : ¬HomeomorphismFixedPointProperty (X × ThetaGraph) := by
  obtain ⟨e, -, -, hf⟩ := ThetaGraph.exists_swapping
  intro hp
  obtain ⟨z, hz⟩ := hp.out ((Homeomorph.refl X).prodCongr e)
  exact hf z.2 (congrArg Prod.snd hz)

/-- The same symmetry on the product extends to its prism. -/
theorem prism_hfpp : ¬HomeomorphismFixedPointProperty ((X × ThetaGraph) × I) := by
  obtain ⟨e, -, -, hf⟩ := ThetaGraph.exists_swapping
  exact cylinder_not_hfpp ((Homeomorph.refl X).prodCongr e)
    (fun z hz ↦ hf z.2 (congrArg Prod.snd hz))

variable [h : CWComplexSpace X] [Nonempty X]

/-- Two attachments at opposite vertices of the prism in the fibre of a marked vertex. -/
abbrev Space := Twins ((point X, (.vtx false : ThetaGraph)), (0 : I))
  ((point X, (.vtx true : ThetaGraph)), (1 : I))

/-- The product of the two CW structures includes both chosen vertices. -/
theorem cw [CompactSpace X] : CWComplexSpace (Space X) := by
  have := h.t2
  obtain ⟨a, ha⟩ := theta.markedVertices
  obtain ⟨u, hu⟩ := ha false
  obtain ⟨v, hv⟩ := ha true
  let b := Classical.choice h.cw
  let k := Classical.choice (cwComplex_exists_zeroCell b (Classical.arbitrary X))
  obtain ⟨c, hc⟩ := prod_cwComplex_marked b a
  obtain ⟨i, hi⟩ := hc k u
  obtain ⟨j, hj⟩ := hc k v
  obtain ⟨d, p, q, hp, hq⟩ := Prism.markedPair c i j
  have h' := twins_cw d p q
  rw [hp, hq, hi, hj, hu, hv] at h'
  exact h'

/-- The prism and both attached cylinders are compact. -/
theorem compact [CompactSpace X] : CompactSpace (Space X) := by
  have : CompactSpace (Attach ((point X, (.vtx false : ThetaGraph)), (0 : I))) :=
    attach_compact
  exact attach_compact

/-- Each cylinder meets the connected prism. -/
theorem connected [PreconnectedSpace X] : PreconnectedSpace (Space X) := by
  have := ThetaGraph.preconnectedSpace
  have : PreconnectedSpace (Attach ((point X, (.vtx false : ThetaGraph)), (0 : I))) :=
    attach_connected
  exact attach_connected

/-- The prism has no cut point, so the second cylinder forces infinitely many orbits. -/
theorem orbits [PathConnectedSpace X] : ¬FinitelyManyOrbitsSpace (Space X) := by
  have := h.t2
  have := ThetaGraph.preconnectedSpace
  have := ThetaGraph.cwComplexSpace
  have : PathConnectedSpace ThetaGraph := cw_connected_nonempty_pathConnected
  have : Nontrivial ThetaGraph := ⟨.vtx false, .vtx true, by simp⟩
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact twins_infinite (fun p ↦ prod_compl_singleton_isPreconnected p.1 p.2)

/-- Exchange the vertices and cycle the edges, then exchange the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty (Space X) := by
  obtain ⟨e, h₀, h₁, hf⟩ := ThetaGraph.exists_swapping
  refine twins_noHfpp (((Homeomorph.refl X).prodCongr e).prodCongr unitInterval.symmHomeomorph)
    (Prod.ext (Prod.ext rfl h₀) unitInterval.symm_zero)
    (Prod.ext (Prod.ext rfl h₁) unitInterval.symm_one) ?_
  exact fun z hz ↦ hf z.1.2 (congrArg (fun w ↦ w.1.2) hz)

/-- Collapse both cylinders and then the prism interval. -/
def equiv : ContinuousMap.HomotopyEquiv (Space X) (X × ThetaGraph) := by
  have := h.t2
  have : T2Space (Attach ((point X, (.vtx false : ThetaGraph)), (0 : I))) :=
    (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  have := PolishSpaces.unitInterval_contractible
  exact (attachEquiv _).trans ((attachEquiv _).trans prodHomotopyEquivOfContractibleRight)

end TopologyByExample.ThetaTwins
