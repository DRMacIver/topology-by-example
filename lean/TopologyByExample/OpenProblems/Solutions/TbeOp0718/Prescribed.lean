/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058

/-!
# Covers of dendroids with prescribed points in the connected cores

This adapts the component graph argument of TBE-OP-0058, in particular its
OrderTwo and Components modules. We keep the path information in the
construction so that the finite graph retraction can fix every vertex on
the paths from the root to a prescribed finite collection of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X ι : Type} [MetricSpace X] {F : ι → Set X}

private theorem piece_order (h : OrderTwo F) (x : X) (v w u : Vertices F)
    (hv : x ∈ piece F v) (hw : x ∈ piece F w) (hu : x ∈ piece F u)
    (hn : v ≠ w) (hn' : v ≠ u) : w = u := by
  obtain ⟨⟨i, a, ha⟩, hv', ea⟩ := hv
  obtain ⟨⟨j, b, hb⟩, hw', eb⟩ := hw
  obtain ⟨⟨k, c, hc⟩, hu', ec⟩ := hu
  change a = x at ea
  change b = x at eb
  change c = x at ec
  subst a b c
  change ConnectedComponents.mk _ = v at hv'
  change ConnectedComponents.mk _ = w at hw'
  change ConnectedComponents.mk _ = u at hu'
  have hij : i ≠ j := by rintro rfl; exact hn (hv'.symm.trans hw')
  have hik : i ≠ k := by rintro rfl; exact hn' (hv'.symm.trans hu')
  obtain rfl := h x i j k ha hb hc hij hik
  exact hw'.symm.trans hu'

private theorem finite_path_cover (hcov : ∀ x, ∃ i, x ∈ interior (F i))
    (p : I → X) (hp : Continuous p) :
    ∃ A : Set (Vertices F), A.Finite ∧ range p ⊆ ⋃ v ∈ A, piece F v := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have h (t : I) : ∃ (U : Set I) (v : Vertices F),
      IsOpen U ∧ t ∈ U ∧ ∀ s ∈ U, p s ∈ piece F v := by
    obtain ⟨i, hi⟩ := hcov (p t)
    obtain ⟨U, ⟨hu, ht, hc⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis t).mem_iff.mp
      ((isOpen_interior.preimage hp).mem_nhds hi)
    let q : U → Pieces F := fun u ↦ ⟨i, p u, interior_subset (hs u.property)⟩
    have hq : Continuous q :=
      continuous_sigmaMk.comp ((hp.comp continuous_subtypeVal).subtype_mk _)
    let : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
    let a : U := ⟨t, ht⟩
    refine ⟨U, ConnectedComponents.mk (q a), hu, ht, ?_⟩
    intro s hsu
    let b : U := ⟨s, hsu⟩
    refine ⟨q b, ?_, rfl⟩
    apply ConnectedComponents.coe_eq_coe'.mpr
    exact (isConnected_range hq).subset_connectedComponent (mem_range_self a) (mem_range_self b)
  choose U v hu ht hs using h
  obtain ⟨s, hsub⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun t _ ↦ mem_iUnion.mpr ⟨t, ht t⟩)
  refine ⟨v '' s, s.finite_toSet.image _, ?_⟩
  rintro _ ⟨t, rfl⟩
  obtain ⟨u, hu', htu⟩ := mem_iUnion₂.mp (hsub (mem_univ t))
  exact mem_iUnion₂.mpr ⟨v u, ⟨u, hu', rfl⟩, hs u t htu⟩

variable [CompactSpace X] [Finite ι]

/-- The contact graph of the components of a closed cover with no triple
intersections, whose interiors cover the dendroid, has the required geometry. -/
private theorem graph_of_orderTwo (hX : IsDendroid X) (hF : ∀ i, IsClosed (F i))
    (hcov : ∀ x, ∃ i, x ∈ interior (F i)) (h : OrderTwo F) :
    ∃ G : RootedGraph (Vertices F), G.adj = touch F ∧ G.Paths ∧ Nonempty G.Geometry := by
  let : ∀ i, CompactSpace ↥(F i) := fun i ↦ isCompact_iff_compactSpace.mp (hF i).isCompact
  let : SecondCountableTopology (Vertices F) :=
    secondCountable_of_compact_surjection ConnectedComponents.continuous_coe
      ConnectedComponents.surjective_coe
  have hclosed : IsClosed {p : Vertices F × X | p.2 ∈ piece F p.1} := by
    let q : Pieces F → Vertices F × X := fun a ↦ (ConnectedComponents.mk a, point F a)
    have hq : Continuous q := ConnectedComponents.continuous_coe.prodMk (continuous_point F)
    have he : {p : Vertices F × X | p.2 ∈ piece F p.1} = range q := by
      ext ⟨v, x⟩
      constructor
      · rintro ⟨a, ha, hx⟩
        exact ⟨a, Prod.ext ha hx⟩
      · rintro ⟨a, e⟩
        exact ⟨a, congrArg Prod.fst e, congrArg Prod.snd e⟩
    rw [he]
    exact (isCompact_range hq).isClosed
  let d : Family X (Vertices F) :=
    ⟨piece F, hclosed, connected_piece F, piece_order h, finite_path_cover hcov⟩
  obtain ⟨x, _, _⟩ := hX.1.1.1.exists_pair_ne
  obtain ⟨i, hi⟩ := hcov x
  let o : Vertices F := ConnectedComponents.mk (α := Pieces F) ⟨i, x, interior_subset hi⟩
  exact ⟨d.graph o, rfl, d.paths hX o, ⟨(d.paths hX o).geometry (d.cuts hX o) (d.no_ray hX o)⟩⟩

omit [Finite ι] in
/-- Fixing all ancestors of finitely many chosen vertices preserves them in
the image of a color-preserving retraction. -/
private theorem selected_retraction {V : Type} [TopologicalSpace V] [CompactSpace V]
    [TotallySeparatedSpace V] [ZeroDimensionalSpace V] {G : RootedGraph V}
    (t : G.Paths) (g : G.Geometry) {c : V → ι} (hc : IsLocallyConstant c)
    {A : Set V} (ha : A.Finite) :
    ∃ f, G.Good c ({G.root} ∪ ⋃ v ∈ A, {w | G.ancestor w v}) univ f ∧
      (∀ x, f (f x) = f x) ∧ A ⊆ range f := by
  let S := {G.root} ∪ ⋃ v ∈ A, {w | G.ancestor w v}
  have hs : S.Finite := (finite_singleton _).union (ha.biUnion fun v _ ↦ t.finite v)
  have hd : G.Down S := by
    rintro x y (hx | hx) hy
    · have he : x = G.root := hx
      subst x
      exact .inl (G.minimal y hy)
    obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.mp hx
    exact .inr (mem_iUnion₂.mpr ⟨v, hv, t.trans y x v hy hxv⟩)
  obtain ⟨f, hf, he⟩ := RootedGraph.exists_retraction g hc hs hd (.inl rfl)
  exact ⟨f, hf, he, fun v hv ↦ ⟨v, hf.fixes (.inr (mem_iUnion₂.mpr ⟨v, hv, t.refl v⟩))⟩⟩

/-- The union of the cores of a fine finite closed cover can be required to
contain any given finite subset of the dendroid. -/
theorem prescribed_cores (hX : IsDendroid X) {A : Set X} (ha : A.Finite)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ (κ : Type) (_ : Finite κ) (P D : κ → Set X), CoreCover P D δ ∧ A ⊆ ⋃ i, D i := by
  obtain ⟨η, hη, E, hE, hi, hmesh, ho⟩ := fine_orderTwo hX hδ
  have hcov (x : X) : ∃ i, x ∈ E i := by
    obtain ⟨i, hi'⟩ := hi x
    exact ⟨i, interior_subset hi'⟩
  let : ∀ i, CompactSpace ↥(E i) := fun i ↦ isCompact_iff_compactSpace.mp (hE i).isCompact
  obtain ⟨c, hc, hcolor⟩ := exists_colors E
  obtain ⟨G, hg, t, ⟨g⟩⟩ := graph_of_orderTwo hX hE hi ho
  choose j hj using hcov
  let a (x : X) : Pieces E := ⟨j x, x, hj x⟩
  let q : Pieces E → Vertices E := ConnectedComponents.mk
  obtain ⟨f, hf, he, hfix⟩ := selected_retraction t g hc (ha.image (q ∘ a))
  let κ := range f
  let : Finite κ := hf.lc.range_finite
  let P (i : κ) := point E '' {a : Pieces E | f (q a) = i.val}
  let D (i : κ) := piece E i.val
  have hsub (i : κ) : P i ⊆ E (c i.val) := by
    rintro _ ⟨a, ha, rfl⟩
    rw [← show f (q a) = i.val from ha, hf.color _ (mem_univ _), hcolor a]
    exact a.2.property
  refine ⟨κ, inferInstance, P, D, ?_, ?_⟩
  swap
  · intro x hx
    exact mem_iUnion.mpr ⟨⟨q (a x), hfix (mem_image_of_mem _ hx)⟩, a x, rfl, rfl⟩
  refine ⟨?_, ?_, ?_, fun i ↦ compact_piece E hE i.val,
    fun i ↦ connected_piece E i.val, ?_, ?_⟩
  · intro i
    have hp : IsClosed {a : Pieces E | f (q a) = i.val} :=
      (hf.lc.comp_continuous ConnectedComponents.continuous_coe).isClosed_fiber _
    exact (hp.isCompact.image (continuous_point E)).isClosed
  · intro x
    let a : Pieces E := ⟨j x, x, hj x⟩
    exact ⟨⟨f (q a), mem_range_self _⟩, a, rfl, rfl⟩
  · exact fun i x hx y hy ↦ hmesh _ x (hsub i hx) y (hsub i hy)
  · rintro ⟨_, v, rfl⟩ _ ⟨a, ha, rfl⟩
    refine ⟨a, ?_, rfl⟩
    change f (q a) = f v
    rw [show q a = f v from ha, he]
  · rintro i j ⟨x, ⟨a, ha, ea⟩, b, hb, eb⟩
    have e : touch E (q a) (q b) := ⟨x, ⟨a, rfl, ea⟩, b, rfl, eb⟩
    have h := hf.edge (q a) (mem_univ _) (q b) (mem_univ _)
    rw [hg, show f (q a) = i.val from ha, show f (q b) = j.val from hb] at h
    exact h e

end TopologyByExample.OpenProblems.Solutions.TbeOp0718
