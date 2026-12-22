/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Theorems.CutPoints

/-!
# Two finite graphs without cut points

The theta graph and a triangle with two of its sides doubled stay connected after
removal of any point. In the latter graph the vertices are recognisable by the
branching of their neighbourhoods, and one vertex belongs to more edges than
either of the others. Every homeomorphism fixes that vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function
open scoped unitInterval

namespace TopologyByExample

open CWComplexes FinGraph

namespace FiniteGraphProfile

variable {G : FinGraph}

private abbrev Links (e : G.E) (u v : G.V) : Prop :=
  (G.src e = u ∧ G.tgt e = v) ∨ (G.src e = v ∧ G.tgt e = u)

private abbrev Avoid (e : G.E) (u v : G.V) : Prop :=
  u = v ∨ ∃ d : G.E, d ≠ e ∧ Links (G := G) d u v

private theorem edge_inj (e : G.E) (h : G.src e ≠ G.tgt e) : Injective (G.edge e) := by
  intro s t he
  rcases unitInterval_cases s with rfl | rfl | ⟨hs, hs'⟩ <;>
    rcases unitInterval_cases t with rfl | rfl | ⟨ht, ht'⟩
  · rfl
  · exact (h (Space.vtx.inj (by simpa only [edge_zero, edge_one] using he))).elim
  · rw [edge_zero, edge_of_mem_Ioo e ht ht'] at he
    cases he
  · exact (h (Space.vtx.inj (by simpa only [edge_zero, edge_one] using he.symm))).elim
  · rfl
  · rw [edge_one, edge_of_mem_Ioo e ht ht'] at he
    cases he
  · rw [edge_of_mem_Ioo e hs hs', edge_zero] at he
    cases he
  · rw [edge_of_mem_Ioo e hs hs', edge_one] at he
    cases he
  · rw [edge_of_mem_Ioo e hs hs', edge_of_mem_Ioo e ht ht'] at he
    exact Subtype.ext (congrArg (fun x : Ioo (0 : ℝ) 1 ↦ x.val) (Space.edgePt.inj he).2)

private theorem along_edge {S : Set G.Space} {u v : G.V} {e : G.E}
    (h : Links (G := G) e u v) (hs : range (G.edge e) ⊆ S) :
    connectedComponentIn S (.vtx u) = connectedComponentIn S (.vtx v) := by
  have hp := isPreconnected_range (continuous_edge e)
  have he := connectedComponentIn_eq (hp.subset_connectedComponentIn
    ⟨0, edge_zero e⟩ hs ⟨1, edge_one e⟩)
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact he
  · exact he.symm

/-- Each surviving point can be joined to at least one surviving endpoint. -/
private theorem reaches_vertex (h : ∀ e, G.src e ≠ G.tgt e)
    {S : Set G.Space} (hs : Sᶜ.Subsingleton) (x : G.Space) (hx : x ∈ S) :
    ∃ v, Space.vtx v ∈ S ∧ connectedComponentIn S x = connectedComponentIn S (.vtx v) := by
  cases x with
  | vtx v => exact ⟨v, hx, rfl⟩
  | edgePt e r =>
    let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
    have ht : G.edge e t = Space.edgePt e r := edge_of_mem_Ioo e r.property.1 r.property.2
    by_cases hl : MapsTo (G.edge e) (Icc 0 t) S
    · have h0 : Space.vtx (G.src e) ∈ G.edge e '' Icc 0 t :=
        ⟨0, ⟨le_rfl, bot_le⟩, edge_zero e⟩
      have hp : IsPreconnected (G.edge e '' Icc 0 t) :=
        isPreconnected_Icc.image _ (continuous_edge e).continuousOn
      exact ⟨G.src e, hl.image_subset h0, connectedComponentIn_eq
        (hp.subset_connectedComponentIn ⟨t, ⟨bot_le, le_rfl⟩, ht⟩ hl.image_subset h0)⟩
    · have hr : MapsTo (G.edge e) (Icc t 1) S := by
        intro b hb
        by_contra hnb
        apply hl
        intro a ha
        by_contra hna
        have hab : a = b := edge_inj e (h e) (hs hna hnb)
        have hat : a = t := le_antisymm ha.2 (hab.symm ▸ hb.1)
        exact hna (by rwa [hat, ht])
      have h1 : Space.vtx (G.tgt e) ∈ G.edge e '' Icc t 1 :=
        ⟨1, ⟨le_top, le_rfl⟩, edge_one e⟩
      have hp : IsPreconnected (G.edge e '' Icc t 1) :=
        isPreconnected_Icc.image _ (continuous_edge e).continuousOn
      exact ⟨G.tgt e, hr.image_subset h1, connectedComponentIn_eq
        (hp.subset_connectedComponentIn ⟨t, ⟨le_rfl, le_top⟩, ht⟩ hr.image_subset h1)⟩

private theorem connected_of_vertices (h : ∀ e, G.src e ≠ G.tgt e)
    {S : Set G.Space} (hs : Sᶜ.Subsingleton)
    (hv : ∀ u v : G.V, Space.vtx u ∈ S → Space.vtx v ∈ S →
      connectedComponentIn S (.vtx u) = connectedComponentIn S (.vtx v)) :
    IsPreconnected S := by
  refine isPreconnected_of_forall_pair fun x hx y hy ↦ ?_
  obtain ⟨u, hu, he⟩ := reaches_vertex h hs x hx
  obtain ⟨v, hv', he'⟩ := reaches_vertex h hs y hy
  refine ⟨_, connectedComponentIn_subset S x, mem_connectedComponentIn hx, ?_,
    isPreconnected_connectedComponentIn⟩
  rw [he, hv u v hu hv', ← he']
  exact mem_connectedComponentIn hy

private theorem connected (h : ∀ e, G.src e ≠ G.tgt e)
    (ha : ∀ u v : G.V, u = v ∨ ∃ e, Links (G := G) e u v) :
    PreconnectedSpace G.Space := by
  constructor
  refine connected_of_vertices h (by simp) fun u v _ _ ↦ ?_
  rcases ha u v with rfl | ⟨e, he⟩
  · rfl
  · exact along_edge he (subset_univ _)

private theorem no_cut (h : ∀ e, G.src e ≠ G.tgt e)
    (ha : ∀ u v : G.V, u = v ∨ ∃ e, Links (G := G) e u v)
    (hb : ∀ (e : G.E) (u v : G.V), ∃ w,
      Avoid (G := G) e u w ∧ Avoid (G := G) e w v) : ¬HasCutPoint G.Space := by
  intro hc
  obtain ⟨x, hx⟩ := hc.exists_point
  apply hx
  refine connected_of_vertices h (by simp) fun u v hu hv ↦ ?_
  cases x with
  | vtx a =>
    rcases ha u v with rfl | ⟨e, he⟩
    · rfl
    apply along_edge he
    rintro _ ⟨t, rfl⟩
    rcases unitInterval_cases t with rfl | rfl | ⟨ht, ht'⟩
    · rw [edge_zero]
      rcases he with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> assumption
    · rw [edge_one]
      rcases he with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> assumption
    · rw [edge_of_mem_Ioo e ht ht']
      simp
  | edgePt e r =>
    let S := ({Space.edgePt e r}ᶜ : Set G.Space)
    have step (a b : G.V) (h : Avoid (G := G) e a b) :
        connectedComponentIn S (.vtx a) = connectedComponentIn S (.vtx b) := by
      rcases h with rfl | ⟨d, hd, h⟩
      · rfl
      apply along_edge h
      rintro _ ⟨t, rfl⟩
      rcases unitInterval_cases t with rfl | rfl | ⟨ht, ht'⟩
      · simp [S]
      · simp [S]
      · rw [edge_of_mem_Ioo d ht ht']
        exact fun he ↦ hd (Space.edgePt.inj he).1
    obtain ⟨w, hw, hw'⟩ := hb e u v
    exact (step u w hw).trans (step w v hw')

end FiniteGraphProfile

open FiniteGraphProfile

/-- Deleting a point of the theta graph leaves all surviving vertices joined. -/
theorem ThetaGraph.not_hasCutPoint : ¬HasCutPoint ThetaGraph :=
  no_cut (G := theta) (by decide) (by decide) (by decide)

/-- The triangle with two edges from A to B, two from A to C and one from B to C. -/
abbrev doubledTriangle : FinGraph where
  V := Fin 3
  E := Fin 5
  src := ![0, 0, 0, 0, 1]
  tgt := ![1, 1, 2, 2, 2]

/-- The realisation of the doubled triangle. -/
abbrev DoubledTriangle := doubledTriangle.Space

namespace DoubledTriangle

instance : Nonempty DoubledTriangle := ⟨.vtx 0⟩

/-- The graph is a finite CW complex. -/
theorem cwComplexSpace : CWComplexSpace DoubledTriangle := doubledTriangle.cwComplexSpace

/-- A finite graph is compact. -/
theorem compactSpace : CompactSpace DoubledTriangle := inferInstance

/-- The doubled triangle has covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace DoubledTriangle := doubledTriangle.dimAtMostOneSpace

/-- There is an edge between each pair of distinct vertices. -/
theorem preconnectedSpace : PreconnectedSpace DoubledTriangle :=
  connected (G := doubledTriangle) (by decide) (by decide)

/-- Removing any one vertex or breaking any one edge keeps the graph connected. -/
theorem not_hasCutPoint : ¬HasCutPoint DoubledTriangle :=
  no_cut (G := doubledTriangle) (by decide) (by decide) (by decide)

/-- The fundamental group is free on three generators and in particular nonabelian. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace DoubledTriangle := by
  have : PreconnectedSpace doubledTriangle.Space := preconnectedSpace
  have : Nonempty doubledTriangle.V := ⟨0⟩
  obtain ⟨_, ⟨h⟩⟩ := FinGraph.homotopyEquiv_bouquet_card _ doubledTriangle rfl
  have hr : Fintype.card doubledTriangle.E + 1 - Fintype.card doubledTriangle.V = 3 := by decide
  rw [hr] at h
  exact fun ha ↦ Bouquet.not_abelianFundamentalGroupSpace
    ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv h).mp ha)

private theorem vertex (h : DoubledTriangle ≃ₜ DoubledTriangle) (u : doubledTriangle.V) :
    ∃ v, h (.vtx u) = .vtx v := by
  have hd : ∀ v, 3 ≤ doubledTriangle.deg v := by decide
  have hb := (hasThreeWaySplit_vtx_of_three_le_deg (hd u)).of_homeomorph h
  cases he : h (.vtx u) with
  | vtx v => exact ⟨v, rfl⟩
  | edgePt e r =>
    rw [he] at hb
    exact (not_hasThreeWaySplit_edgePt e r hb).elim

private theorem on_edge (h : DoubledTriangle ≃ₜ DoubledTriangle) (e : doubledTriangle.E) :
    ∃ d, MapsTo h (doubledTriangle.openEdge e) (doubledTriangle.openEdge d) := by
  have hi : IsConnected (doubledTriangle.openEdge e) := by
    convert isConnected_openEdgeInterval e le_rfl zero_lt_one le_rfl using 1
    ext x
    exact ⟨fun ⟨r, hr⟩ ↦ ⟨r, r.property.1, r.property.2, hr⟩,
      fun ⟨r, _, _, hr⟩ ↦ ⟨r, hr⟩⟩
  let S := h '' doubledTriangle.openEdge e
  have hs : IsConnected S := hi.image _ h.continuous.continuousOn
  have hv (v : doubledTriangle.V) : Space.vtx v ∉ S := by
    rintro ⟨x, ⟨r, rfl⟩, hx⟩
    obtain ⟨w, hw⟩ := vertex h.symm v
    rw [← hx, h.symm_apply_apply] at hw
    cases hw
  obtain ⟨x, hx⟩ := hs.nonempty
  cases x with
  | vtx v => exact (hv v hx).elim
  | edgePt d r =>
    refine ⟨d, mapsTo_iff_image_subset.mpr ?_⟩
    have hc := (isCompact_range (continuous_edge d)).isClosed
    refine hs.isPreconnected.subset_left_of_subset_union (isOpen_openEdge d)
      hc.isOpen_compl ?_ ?_ ⟨_, hx, r, rfl⟩
    · apply disjoint_left.mpr
      rintro _ ⟨s, rfl⟩ hn
      exact hn ⟨⟨s.val, s.property.1.le, s.property.2.le⟩,
        edge_of_mem_Ioo d s.property.1 s.property.2⟩
    · intro y hy
      by_cases hr : y ∈ range (doubledTriangle.edge d)
      · obtain ⟨t, rfl⟩ := hr
        rcases unitInterval_cases t with rfl | rfl | ⟨ht, ht'⟩
        · rw [edge_zero] at hy
          exact (hv _ hy).elim
        · rw [edge_one] at hy
          exact (hv _ hy).elim
        · exact Or.inl ⟨_, edge_of_mem_Ioo d ht ht'⟩
      · exact Or.inr hr

private theorem edge_injection (h : DoubledTriangle ≃ₜ DoubledTriangle) :
    ∃ f : doubledTriangle.E → doubledTriangle.E, Injective f ∧
      ∀ e, MapsTo h (doubledTriangle.openEdge e) (doubledTriangle.openEdge (f e)) := by
  choose f hf using on_edge h
  choose g hg using on_edge h.symm
  have hl : LeftInverse g f := by
    intro e
    let r : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    have hx := hg (f e) (hf e (show Space.edgePt e r ∈ doubledTriangle.openEdge e from ⟨r, rfl⟩))
    rw [h.symm_apply_apply] at hx
    obtain ⟨s, he⟩ := hx
    exact (Space.edgePt.inj he).1.symm
  exact ⟨f, hl.injective, hf⟩

private abbrev incident (v : doubledTriangle.V) :=
  {e : doubledTriangle.E // doubledTriangle.src e = v ∨ doubledTriangle.tgt e = v}

/-- Every homeomorphism fixes the common endpoint of the doubled sides. -/
theorem fixed_vertex (h : DoubledTriangle ≃ₜ DoubledTriangle) :
    h (.vtx 0) = .vtx 0 := by
  obtain ⟨v, hv⟩ := vertex h 0
  obtain ⟨f, hi, hf⟩ := edge_injection h
  have hm (e : doubledTriangle.E) (he : doubledTriangle.src e = 0) :
      doubledTriangle.src (f e) = v ∨ doubledTriangle.tgt (f e) = v := by
    have ht : MapsTo (h ∘ doubledTriangle.edge e) (Ioo (0 : I) 1)
        (range (doubledTriangle.edge (f e))) := by
      intro t hmem
      obtain ⟨s, hs⟩ := hf e (show doubledTriangle.edge e t ∈ doubledTriangle.openEdge e from
        ⟨_, edge_of_mem_Ioo e hmem.1 hmem.2⟩)
      exact ⟨⟨s.val, s.property.1.le, s.property.2.le⟩,
        (edge_of_mem_Ioo _ s.property.1 s.property.2).trans hs.symm⟩
    have ht0 : (0 : I) ∈ closure (Ioo (0 : I) 1) := by
      rw [closure_Ioo zero_ne_one]
      exact ⟨le_rfl, zero_le_one⟩
    have hr := ht.closure_left (h.continuous.comp (continuous_edge e))
      (isCompact_range (continuous_edge (f e))).isClosed ht0
    rw [comp_apply, edge_zero, he, hv] at hr
    obtain ⟨t, ht⟩ := hr
    rcases unitInterval_cases t with rfl | rfl | ⟨ht₀, ht₁⟩
    · exact Or.inl (Space.vtx.inj ((edge_zero _).symm.trans ht))
    · exact Or.inr (Space.vtx.inj ((edge_one _).symm.trans ht))
    · rw [edge_of_mem_Ioo _ ht₀ ht₁] at ht
      cases ht
  have he : ∀ i : Fin 4, doubledTriangle.src i.castSucc = 0 := by decide
  let g : Fin 4 → incident v := fun i ↦ ⟨f i.castSucc, hm _ (he i)⟩
  have hg : Injective g := fun i j hij ↦
    Fin.castSucc_injective _ (hi (congrArg Subtype.val hij))
  have h4 : 4 ≤ Fintype.card (incident v) := by
    simpa using Fintype.card_le_of_injective g hg
  have h0 : ∀ v, 4 ≤ Fintype.card (incident v) → v = 0 := by decide
  rw [hv, h0 v h4]

/-- The common endpoint is a fixed point for every self-homeomorphism. -/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty DoubledTriangle :=
  ⟨fun h ↦ ⟨_, fixed_vertex h⟩⟩

end DoubledTriangle

end TopologyByExample
