/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseGraphLaws
public import TopologyByExample.Theorems.DenseGraphPaths
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint

/-!
# Graphs with selected edges

Let `X` be a space and let `K` be a connected metric space with two different points `p` and `q`.
Join some pairs of different points of `X` by copies of `K`, so that `p` is the first end and `q`
the second end. A neighbourhood of a vertex contains the vertices in an open set `U`, every edge
with both ends in `U`, and the points at distance less than some `ε` from an end in `U`.

When all pairs are joined, this is a graph in the sense of `TopologyByExample.EdgeGraph`. The graph
with the selected edges is a closed subspace of it.

## Main definitions

* `TopologyByExample.MetricGraph.Full`: the graph with all edges.
* `TopologyByExample.MetricGraph`: the graph with the edges in a set `R`.
* `TopologyByExample.MetricGraph.branch`: an edge with its ends.

## Main statements

* Separation and covering: `t2Space`, `functionallyHausdorffSpace`, `semiregularSpace`,
  `countablyParacompactSpace`.
* `TopologyByExample.MetricGraph.exists_tendsto`: sequences with one point from each of countably
  many sets.
* `TopologyByExample.MetricGraph.meagre`, `TopologyByExample.MetricGraph.not_pseudocompactSpace`,
  `TopologyByExample.MetricGraph.hasCountableDispersionSet`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

universe u w

variable {X : Type u} {K : Type w} [MetricSpace K] {p q : K}

namespace MetricGraph

/-- The interior of an edge. -/
abbrev Inner (p q : K) := {z : K // z ≠ p ∧ z ≠ q}

/-- The height of a point on an edge. -/
def height (p q : K) (z : Inner p q) : ℝ := (dist z.val q)⁻¹ - (dist z.val p)⁻¹

private theorem pos_p (z : Inner p q) : 0 < dist z.val p := dist_pos.mpr z.property.1

private theorem pos_q (z : Inner p q) : 0 < dist z.val q := dist_pos.mpr z.property.2

theorem continuous_height : Continuous (height p q) := by
  refine Continuous.sub (Continuous.inv₀ ?_ fun z ↦ (pos_q z).ne')
    (Continuous.inv₀ ?_ fun z ↦ (pos_p z).ne')
  · exact continuous_subtypeVal.dist continuous_const
  · exact continuous_subtypeVal.dist continuous_const

private theorem height_sub (z : Inner p q) (c : ℝ) :
    (height p q z - c) * (dist z.val p * dist z.val q) =
      dist z.val p - dist z.val q - c * (dist z.val p * dist z.val q) := by
  have h1 := (pos_p z).ne'
  have h2 := (pos_q z).ne'
  unfold height
  field_simp

private theorem lt_height {z : Inner p q} {c : ℝ} : c < height p q z ↔
    0 < dist z.val p - dist z.val q - c * (dist z.val p * dist z.val q) := by
  rw [← height_sub, mul_pos_iff_of_pos_right (mul_pos (pos_p z) (pos_q z)), sub_pos]

private theorem height_lt {z : Inner p q} {c : ℝ} : height p q z < c ↔
    dist z.val p - dist z.val q - c * (dist z.val p * dist z.val q) < 0 := by
  rw [← height_sub, ← sub_neg, mul_neg_iff]
  have := mul_pos (pos_p z) (pos_q z)
  exact ⟨fun h ↦ Or.inr ⟨h, this⟩, fun h ↦ h.elim (fun h ↦ (h.2.not_gt this).elim) And.left⟩

theorem height_surjective [PreconnectedSpace K] (hpq : p ≠ q) :
    Function.Surjective (height p q) := by
  intro c
  let g : K → ℝ := fun z ↦ dist z p - dist z q - c * (dist z p * dist z q)
  have hg : Continuous g := by fun_prop
  have hd : 0 < dist p q := dist_pos.mpr hpq
  have h1 : g p < 0 := by simp [g, hd]
  have h2 : 0 < g q := by simp [g, dist_comm q p, hd]
  obtain ⟨z, hz⟩ := mem_range_of_exists_le_of_exists_ge hg ⟨p, h1.le⟩ ⟨q, h2.le⟩
  let t : Inner p q := ⟨z, fun h ↦ h1.ne (h ▸ hz), fun h ↦ h2.ne' (h ▸ hz)⟩
  refine ⟨t, le_antisymm (not_lt.mp fun h ↦ ?_) (not_lt.mp fun h ↦ ?_)⟩
  · exact (lt_height.mp h).ne' hz
  · exact (height_lt.mp h).ne hz

/-- An edge between two different points. -/
abbrev Edge (X : Type u) := DenseGraphEdge (univ : Set X)

/-- The edge with given ends. -/
def Edge.mk' {a b : X} (h : a ≠ b) : Edge X :=
  ⟨⟨a, trivial⟩, ⟨b, trivial⟩, fun e ↦ h (congrArg Subtype.val e), 0⟩

/-- The graph with all edges, each of them a copy of `K` from `p` to `q`. -/
inductive Full (X : Type u) (p q : K)
  /-- A vertex. -/
  | v (x : X)
  /-- An inner point of an edge. -/
  | edge (i : Edge X) (t : Inner p q)

namespace Full

/-- A tube over a set of vertices. -/
def tube (p q : K) (U : Set X) (ε : ℝ) : Set (Full X p q) := Set.ofPred fun
  | v x => x ∈ U
  | edge i t => (i.a.val ∈ U ∧ i.b.val ∈ U) ∨
    (i.a.val ∈ U ∧ dist t.val p < ε) ∨ (i.b.val ∈ U ∧ dist t.val q < ε)

theorem tube_mono {U V : Set X} {ε δ : ℝ} (h : U ⊆ V) (k : ε ≤ δ) :
    tube p q U ε ⊆ tube p q V δ := by
  rintro (x | ⟨i, t⟩)
  · exact fun hx ↦ h hx
  rintro (⟨ha, hb⟩ | ⟨ha, ht⟩ | ⟨hb, ht⟩)
  · exact Or.inl ⟨h ha, h hb⟩
  · exact Or.inr (Or.inl ⟨h ha, ht.trans_le k⟩)
  · exact Or.inr (Or.inr ⟨h hb, ht.trans_le k⟩)

variable [TopologicalSpace X]

instance : TopologicalSpace (Full X p q) where
  IsOpen W := (∀ i, IsOpen (edge i ⁻¹' W)) ∧ ∀ x, v x ∈ W →
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ ε : ℝ, 0 < ε ∧ tube p q U ε ⊆ W
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦
    ⟨univ, isOpen_univ, trivial, 1, one_pos, subset_univ _⟩⟩
  isOpen_inter W Z hW hZ := by
    refine ⟨fun i ↦ (hW.1 i).inter (hZ.1 i), fun x hx ↦ ?_⟩
    obtain ⟨U, hU, hxU, r, hr, h⟩ := hW.2 x hx.1
    obtain ⟨V, hV, hxV, s, hs, k⟩ := hZ.2 x hx.2
    exact ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, min r s, lt_min hr hs,
      subset_inter ((tube_mono inter_subset_left (min_le_left _ _)).trans h)
        ((tube_mono inter_subset_right (min_le_right _ _)).trans k)⟩
  isOpen_sUnion C h := by
    refine ⟨fun i ↦ ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (h W hW).1 i
    · obtain ⟨W, hW, hxW⟩ := hx
      obtain ⟨U, hU, hxU, r, hr, k⟩ := (h W hW).2 x hxW
      exact ⟨U, hU, hxU, r, hr, k.trans (subset_sUnion_of_mem hW)⟩

theorem isOpen_tube {U : Set X} (h : IsOpen U) {ε : ℝ} (hε : 0 < ε) :
    IsOpen (tube p q U ε) := by
  refine ⟨fun i ↦ ?_, fun _ hx ↦ ⟨U, h, hx, ε, hε, Subset.rfl⟩⟩
  change IsOpen ({_t : Inner p q | i.a.val ∈ U ∧ i.b.val ∈ U} ∪
    ({_t : Inner p q | i.a.val ∈ U} ∩ {t | dist t.val p < ε} ∪
      {_t : Inner p q | i.b.val ∈ U} ∩ {t | dist t.val q < ε}))
  exact isOpen_const.union
    ((isOpen_const.inter (isOpen_lt (by fun_prop) continuous_const)).union
      (isOpen_const.inter (isOpen_lt (by fun_prop) continuous_const)))

theorem exists_tube {x : X} {W : Set (Full X p q)} (h : W ∈ 𝓝 (v x)) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ ε : ℝ, 0 < ε ∧ tube p q U ε ⊆ W := by
  obtain ⟨V, hV, hVo, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨U, hU, hxU, r, hr, k⟩ := hVo.2 x hx
  exact ⟨U, hU, hxU, r, hr, k.trans hV⟩

theorem continuous_edge (i : Edge X) : Continuous (edge (p := p) (q := q) i) :=
  continuous_def.mpr fun _ h ↦ h.1 i

theorem isOpenMap_edge (i : Edge X) : IsOpenMap (edge (p := p) (q := q) i) := by
  intro U hU
  refine ⟨fun j ↦ ?_, fun x hx ↦ by simp at hx⟩
  by_cases h : i = j
  · subst j
    rwa [preimage_image_eq _ (show Function.Injective (edge i) from
      fun _ _ h ↦ (edge.inj h).2)]
  · have : edge j ⁻¹' (edge i '' U) = ∅ := by
      ext t
      simp [h]
    rw [this]
    exact isOpen_empty

theorem continuous_v : Continuous (v (p := p) (q := q) (X := X)) := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hU, hxU, r, -, k⟩ := hW.2 x hx
  exact ⟨U, fun _ hy ↦ k (show v _ ∈ tube p q U r from hy), hU, hxU⟩

theorem isClosedEmbedding_v : IsClosedEmbedding (v (p := p) (q := q) (X := X)) := by
  have hi : IsEmbedding (v (p := p) (q := q) (X := X)) := by
    refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
      ((continuous_v.tendsto x).le_comap) fun W hW ↦ ?_, fun x y h ↦ v.inj h⟩
    obtain ⟨U, hU, hUo, hx⟩ := mem_nhds_iff.mp hW
    exact mem_comap.mpr ⟨tube p q U 1, (isOpen_tube hUo one_pos).mem_nhds hx, hU⟩
  refine ⟨hi, isOpen_compl_iff.mp ⟨fun i ↦ ?_, fun x hx ↦ (hx (mem_range_self x)).elim⟩⟩
  have : edge i ⁻¹' (range (v (p := p) (q := q)))ᶜ = univ := by ext; simp
  rw [this]
  exact isOpen_univ

/-- The map to the graph with real edges. -/
def project : Full X p q → DenseGraph (univ : Set X)
  | v x => .v x
  | edge i t => .edge i (height p q t)

theorem continuous_project (hpq : p ≠ q) : Continuous (project (X := X) (p := p) (q := q)) := by
  refine continuous_def.mpr fun W hW ↦ ⟨fun i ↦ ?_, fun x hx ↦ ?_⟩
  · exact (hW.preimage (DenseGraph.continuous_edge i)).preimage continuous_height
  obtain ⟨U, hU, hxU, r, hr, h⟩ := DenseGraph.tube_basis (hW.mem_nhds hx)
  have hd : 0 < dist p q := dist_pos.mpr hpq
  obtain ⟨ε, hε, hP⟩ := Metric.mem_nhds_iff.mp
    ((isOpen_lt (f := fun z : K ↦ dist z p - dist z q - (-r) * (dist z p * dist z q)) (by fun_prop)
      continuous_const).mem_nhds (show p ∈ {z : K | _ < (0 : ℝ)} by simp [hd]))
  obtain ⟨δ, hδ, hQ⟩ := Metric.mem_nhds_iff.mp
    ((isOpen_lt (g := fun z : K ↦ dist z p - dist z q - r * (dist z p * dist z q)) continuous_const
      (by fun_prop)).mem_nhds (show q ∈ {z : K | (0 : ℝ) < _} by simp [dist_comm q p, hd]))
  refine ⟨U, hU, hxU, min ε δ, lt_min hε hδ, ?_⟩
  rintro (y | ⟨i, t⟩) hy
  · exact h hy
  · exact h (hy.imp_right (Or.imp
      (And.imp_right fun k ↦ height_lt.mpr (hP (k.trans_le (min_le_left _ _))))
      (And.imp_right fun k ↦ lt_height.mpr (hQ (k.trans_le (min_le_right _ _))))))

theorem nhds_v {x : X} {W : Set (Full X p q)} (hW : W ∈ 𝓝 (v x)) :
    ∃ U ∈ 𝓝 (DenseGraph.v (S := (univ : Set X)) x), project ⁻¹' U ⊆ W := by
  obtain ⟨U, hU, hx, ε, hε, h⟩ := exists_tube hW
  have hε' := inv_pos.mpr hε
  refine ⟨_, (DenseGraph.isOpen_tube hU hε').mem_nhds hx, Subset.trans ?_ h⟩
  rintro (y | ⟨i, t⟩) hy
  · exact hy
  · have h1 := inv_pos.mpr (pos_p t)
    have h2 := inv_pos.mpr (pos_q t)
    rcases hy with k | ⟨k, l⟩ | ⟨k, l⟩
    · exact Or.inl k
    · exact Or.inr (Or.inl ⟨k, (inv_lt_inv₀ hε (pos_p t)).mp (by unfold height at l; linarith)⟩)
    · exact Or.inr (Or.inr ⟨k, (inv_lt_inv₀ hε (pos_q t)).mp (by unfold height at l; linarith)⟩)

/-- The graph with all edges, as a graph mapped to the one with real edges. -/
def edgeGraph [PreconnectedSpace K] (hpq : p ≠ q) :
    EdgeGraph (univ : Set X) (Inner p q) (Full X p q) where
  v := .v
  e := .edge
  h := height p q
  π := project
  continuous_h := continuous_height
  surjective_h := height_surjective hpq
  continuous_π := continuous_project hpq
  π_v _ := rfl
  π_e _ _ := rfl
  cover z := by
    cases z with
    | v x => exact Or.inl ⟨x, rfl⟩
    | edge i t => exact Or.inr ⟨i, t, rfl⟩
  isClosedEmbedding_v := isClosedEmbedding_v
  isOpenEmbedding_e i := .of_continuous_injective_isOpenMap (continuous_edge i)
    (fun _ _ h ↦ (edge.inj h).2) (isOpenMap_edge i)
  nhds_v _ _ hW := nhds_v hW

instance [T1Space X] : T1Space (Full X p q) := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | v x => simpa using isClosedEmbedding_v.isClosedMap {x} isClosed_singleton
  | edge i t =>
    refine isOpen_compl_iff.mp ⟨fun j ↦ ?_, fun x _ ↦ ?_⟩
    · by_cases h : j = i
      · subst j
        have : edge i ⁻¹' {edge i t}ᶜ = {t}ᶜ := by ext; simp
        rw [this]
        exact isOpen_compl_singleton
      · have : edge j ⁻¹' {edge i t}ᶜ = univ := by ext; simp [h]
        rw [this]
        exact isOpen_univ
    · obtain ⟨U, hU, hx, hne⟩ : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
          ¬(i.a.val ∈ U ∧ i.b.val ∈ U) := by
        by_cases hxa : x = i.a.val
        · exact ⟨{i.b.val}ᶜ, isOpen_compl_singleton, hxa ▸
            (show i.a.val ≠ i.b.val from fun e ↦ i.ne (Subtype.ext e)), fun h ↦ h.2 rfl⟩
        · exact ⟨{i.a.val}ᶜ, isOpen_compl_singleton, hxa, fun h ↦ h.1 rfl⟩
      refine ⟨U, hU, hx, min (dist t.val p) (dist t.val q), lt_min (pos_p t) (pos_q t), ?_⟩
      rintro z hz rfl
      rcases hz with h | ⟨-, h⟩ | ⟨-, h⟩
      · exact hne h
      · exact h.not_ge (min_le_left _ _)
      · exact h.not_ge (min_le_right _ _)

end Full

end MetricGraph

open MetricGraph

/-- The graph over `X` with the edges in `R`, each of them a copy of `K` from `p` to `q`. -/
def MetricGraph (R : Set (Edge X)) (p q : K) : Type (max u w) :=
  {z : Full X p q // match z with
    | .v _ => True
    | .edge i _ => i ∈ R}

namespace MetricGraph

variable {R : Set (Edge X)}

/-- A vertex. -/
def v (x : X) : MetricGraph R p q := ⟨.v x, trivial⟩

/-- An inner point of an edge. -/
def edge (i : R) (t : Inner p q) : MetricGraph R p q := ⟨.edge i t, i.property⟩

omit [MetricSpace K] in
@[elab_as_elim, cases_eliminator]
theorem cases {motive : MetricGraph R p q → Prop} (v : ∀ x, motive (v x))
    (edge : ∀ i t, motive (edge i t)) (z : MetricGraph R p q) : motive z := by
  obtain ⟨x | ⟨i, t⟩, h⟩ := z
  · exact v x
  · exact edge ⟨i, h⟩ t

/-- A tube over a set of vertices. -/
def tube (U : Set X) (ε : ℝ) : Set (MetricGraph R p q) := Subtype.val ⁻¹' Full.tube p q U ε

@[simp] theorem v_mem_tube {x : X} {U : Set X} {ε : ℝ} :
    (v x : MetricGraph R p q) ∈ tube U ε ↔ x ∈ U := Iff.rfl

theorem edge_mem_tube {i : R} {t : Inner p q} {U : Set X} {ε : ℝ} :
    edge i t ∈ tube U ε ↔ (i.val.a.val ∈ U ∧ i.val.b.val ∈ U) ∨
      (i.val.a.val ∈ U ∧ dist t.val p < ε) ∨ (i.val.b.val ∈ U ∧ dist t.val q < ε) := Iff.rfl

theorem tube_mono {U V : Set X} {ε δ : ℝ} (h : U ⊆ V) (k : ε ≤ δ) :
    (tube U ε : Set (MetricGraph R p q)) ⊆ tube V δ := preimage_mono (Full.tube_mono h k)

omit [MetricSpace K] in
theorem v_injective : Function.Injective (v : X → MetricGraph R p q) := fun _ _ h ↦
  Full.v.inj (congrArg Subtype.val h)

omit [MetricSpace K] in
instance [Nonempty X] : Nonempty (MetricGraph R p q) := .map v inferInstance

omit [MetricSpace K] in
instance [Nontrivial X] : Nontrivial (MetricGraph R p q) := v_injective.nontrivial

omit [MetricSpace K] in
theorem edge_injective (i : R) : Function.Injective (edge i : Inner p q → MetricGraph R p q) :=
  fun _ _ h ↦ (Full.edge.inj (congrArg Subtype.val h)).2

omit [MetricSpace K] in
theorem edge_index {i j : R} {s t : Inner p q}
    (h : (edge i s : MetricGraph R p q) = edge j t) : i = j :=
  Subtype.ext (Full.edge.inj (congrArg Subtype.val h)).1

omit [MetricSpace K] in
theorem edge_ne_v {i : R} {t : Inner p q} {x : X} : (edge i t : MetricGraph R p q) ≠ v x :=
  fun h ↦ by cases congrArg Subtype.val h

omit [MetricSpace K] in
theorem edge_mem_image {i j : R} {A : Set (Inner p q)} {t : Inner p q} :
    (edge j t : MetricGraph R p q) ∈ edge i '' A ↔ i = j ∧ t ∈ A := by
  constructor
  · rintro ⟨s, hs, h⟩
    obtain rfl := edge_index h
    exact ⟨rfl, edge_injective i h ▸ hs⟩
  · rintro ⟨rfl, h⟩
    exact mem_image_of_mem _ h

variable [TopologicalSpace X]

instance : TopologicalSpace (MetricGraph R p q) := instTopologicalSpaceSubtype

theorem isOpen_tube {U : Set X} (h : IsOpen U) {ε : ℝ} (hε : 0 < ε) :
    IsOpen (tube U ε : Set (MetricGraph R p q)) :=
  (Full.isOpen_tube h hε).preimage continuous_subtypeVal

theorem exists_tube {x : X} {W : Set (MetricGraph R p q)} (h : W ∈ 𝓝 (v x)) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ ε : ℝ, 0 < ε ∧ tube U ε ⊆ W := by
  have hi : IsInducing (Subtype.val : MetricGraph R p q → Full X p q) := ⟨rfl⟩
  have h' : W ∈ comap Subtype.val (𝓝 (Full.v x)) := (hi.nhds_eq_comap (v x)).ge h
  obtain ⟨V, hV, hVW⟩ := mem_comap.mp h'
  obtain ⟨U, hU, hx, ε, hε, k⟩ := Full.exists_tube hV
  exact ⟨U, hU, hx, ε, hε, (preimage_mono k).trans hVW⟩

/-- The graph is a closed subspace of the graph with all edges. -/
theorem isClosedEmbedding_val :
    IsClosedEmbedding (Subtype.val : MetricGraph R p q → Full X p q) := by
  refine ⟨.subtypeVal, isOpen_compl_iff.mp ⟨fun i ↦ ?_, fun x hx ↦ ?_⟩⟩
  · by_cases h : i ∈ R
    · convert isOpen_empty
      exact eq_empty_of_forall_notMem fun t ht ↦ ht ⟨⟨.edge i t, h⟩, rfl⟩
    · convert isOpen_univ
      refine eq_univ_of_forall fun t ⟨z, hz⟩ ↦ h ?_
      have := z.property
      rwa [hz] at this
  · exact (hx ⟨v x, rfl⟩).elim

theorem isClosedEmbedding_v : IsClosedEmbedding (v : X → MetricGraph R p q) :=
  (IsClosedEmbedding.of_comp_iff isClosedEmbedding_val).mp Full.isClosedEmbedding_v

theorem continuous_v : Continuous (v : X → MetricGraph R p q) := isClosedEmbedding_v.continuous

omit [MetricSpace K] [TopologicalSpace X] in
private theorem image_edge (i : R) (U : Set (Inner p q)) :
    (edge i '' U : Set (MetricGraph R p q)) = Subtype.val ⁻¹' (Full.edge i.val '' U) := by
  refine Set.ext fun z ↦ ⟨?_, ?_⟩
  · rintro ⟨t, ht, rfl⟩
    exact ⟨t, ht, rfl⟩
  · rintro ⟨t, ht, h⟩
    exact ⟨t, ht, Subtype.ext h⟩

theorem isOpenEmbedding_edge (i : R) :
    IsOpenEmbedding (edge i : Inner p q → MetricGraph R p q) := by
  refine .of_continuous_injective_isOpenMap ((Full.continuous_edge _).subtype_mk _)
    (edge_injective i) fun U hU ↦ ?_
  rw [image_edge]
  exact (Full.isOpenMap_edge i.val U hU).preimage continuous_subtypeVal

theorem continuous_edge (i : R) : Continuous (edge i : Inner p q → MetricGraph R p q) :=
  (isOpenEmbedding_edge i).continuous

/-! ### Edges with their ends -/

open Classical in
/-- An edge with its ends. -/
def branch (_ : p ≠ q) (i : R) (z : K) : MetricGraph R p q :=
  if h : z = p then v i.val.a.val else if k : z = q then v i.val.b.val else edge i ⟨z, h, k⟩

variable (hpq : p ≠ q)

omit [MetricSpace K] [TopologicalSpace X] in
@[simp] theorem branch_p (i : R) : branch hpq i p = v i.val.a.val := by simp [branch]

omit [MetricSpace K] [TopologicalSpace X] in
@[simp] theorem branch_q (i : R) : branch hpq i q = v i.val.b.val := by simp [branch, hpq.symm]

omit [MetricSpace K] [TopologicalSpace X] in
@[simp] theorem branch_edge (i : R) (z : Inner p q) : branch hpq i z.val = edge i z := by
  simp [branch, z.property.1, z.property.2]

omit [TopologicalSpace X] in
/-- Points of an edge near its first end lie in the tube over a set containing this end. -/
theorem branch_mem_left (i : R) {U : Set X} (ha : i.val.a.val ∈ U) {ε : ℝ} {z : K}
    (hz : dist z p < ε) (hq : z ≠ q) : branch hpq i z ∈ tube U ε := by
  by_cases h : z = p
  · rw [h, branch_p]
    exact ha
  · exact branch_edge hpq i ⟨z, h, hq⟩ ▸ edge_mem_tube.mpr (Or.inr (Or.inl ⟨ha, hz⟩))

omit [TopologicalSpace X] in
/-- Points of an edge near its second end lie in the tube over a set containing this end. -/
theorem branch_mem_right (i : R) {U : Set X} (hb : i.val.b.val ∈ U) {ε : ℝ} {z : K}
    (hz : dist z q < ε) (hp : z ≠ p) : branch hpq i z ∈ tube U ε := by
  by_cases h : z = q
  · rw [h, branch_q]
    exact hb
  · exact branch_edge hpq i ⟨z, hp, h⟩ ▸ edge_mem_tube.mpr (Or.inr (Or.inr ⟨hb, hz⟩))

omit [TopologicalSpace X] in
/-- An edge lies in every tube over a set containing both ends. -/
theorem branch_mem (i : R) {U : Set X} (ha : i.val.a.val ∈ U) (hb : i.val.b.val ∈ U) (ε : ℝ)
    (z : K) : branch hpq i z ∈ tube U ε := by
  by_cases h : z = p
  · rw [h, branch_p]
    exact ha
  by_cases k : z = q
  · rw [k, branch_q]
    exact hb
  · exact branch_edge hpq i ⟨z, h, k⟩ ▸ edge_mem_tube.mpr (Or.inl ⟨ha, hb⟩)

theorem continuous_branch (i : R) : Continuous (branch hpq i) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  by_cases h : z = p
  · subst z
    intro W hW
    rw [branch_p] at hW
    obtain ⟨U, -, hx, ε, hε, k⟩ := exists_tube hW
    change ∀ᶠ y in 𝓝 p, branch hpq i y ∈ W
    filter_upwards [Metric.ball_mem_nhds p hε, isOpen_ne.mem_nhds hpq] with y hy hq
    exact k (branch_mem_left hpq i hx hy hq)
  by_cases k : z = q
  · subst z
    intro W hW
    rw [branch_q] at hW
    obtain ⟨U, -, hx, ε, hε, k⟩ := exists_tube hW
    change ∀ᶠ y in 𝓝 q, branch hpq i y ∈ W
    filter_upwards [Metric.ball_mem_nhds q hε, isOpen_ne.mem_nhds hpq.symm] with y hy hp
    exact k (branch_mem_right hpq i hx hy hp)
  · have ho : IsOpen {z : K | z ≠ p ∧ z ≠ q} := isOpen_ne.inter isOpen_ne
    refine (ho.isOpenEmbedding_subtypeVal.continuousAt_iff (x := ⟨z, h, k⟩)).mp ?_
    exact (continuous_edge i).continuousAt.congr (.of_forall fun t ↦ (branch_edge hpq i t).symm)

/-! ### Separation and covering properties -/

section Connected

variable [PreconnectedSpace K]
include hpq

theorem t2Space [T2Space X] : T2Space (MetricGraph R p q) :=
  have := (Full.edgeGraph (X := X) hpq).t2Space
  isClosedEmbedding_val.isEmbedding.t2Space

theorem functionallyHausdorffSpace [T1Space X] [FunctionallyHausdorffSpace X] :
    FunctionallyHausdorffSpace (MetricGraph R p q) :=
  have := (Full.edgeGraph (X := X) hpq).functionallyHausdorffSpace
  .of_injective_continuous Subtype.val_injective continuous_subtypeVal

theorem countablyParacompactSpace [CountablyParacompactSpace X] :
    CountablyParacompactSpace (MetricGraph R p q) :=
  have := (Full.edgeGraph (X := X) hpq).countablyParacompactSpace
  isClosedEmbedding_val.countablyParacompactSpace

/-- A regular open set gives a tube whose closure has small interior. -/
theorem semiregularSpace [T1Space X] [SemiregularSpace X] :
    SemiregularSpace (MetricGraph R p q) := by
  have hd : 0 < dist p q := dist_pos.mpr hpq
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun U (hU : interior (closure U) = U) ↦
    hU ▸ isOpen_interior) fun z W hz hW ↦ ?_⟩
  suffices h : ∃ T : Set (MetricGraph R p q), IsOpen T ∧ z ∈ T ∧ interior (closure T) ⊆ W by
    obtain ⟨T, hT, hzT, h⟩ := h
    exact ⟨_, interior_closure_idem, hT.subset_interior_closure hzT, h⟩
  cases z with
  | v x =>
    obtain ⟨U, hU, hx, ε, hε, h⟩ := exists_tube (hW.mem_nhds hz)
    obtain ⟨V, hV, hxV, hVU⟩ :=
      (SemiregularSpace.isTopologicalBasis (X := X)).exists_subset_of_mem_open hx hU
    have hV' : interior (closure V) = V := hV
    have hVo : IsOpen V := hV' ▸ isOpen_interior
    let δ := min (ε / 2) (dist p q / 2)
    have hδ : 0 < δ := lt_min (by linarith) (by linarith)
    have hδε : δ < ε := (min_le_left _ _).trans_lt (by linarith)
    refine ⟨tube V δ, isOpen_tube hVo hδ, hxV, Subset.trans (fun w hw ↦ ?_) h⟩
    cases w with
    | v y =>
      refine hVU (hV'.subset (mem_interior.mpr ⟨_, fun a ha ↦ ?_,
        isOpen_interior.preimage continuous_v, hw⟩))
      by_contra hac
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp (interior_subset ha) _
        (isOpen_tube (isClosed_closure (s := V)).isOpen_compl (half_pos hd)) (v_mem_tube.mpr hac)
      have hn {b : X} (hb : b ∈ (closure V)ᶜ) (hb' : b ∈ V) : False := hb (subset_closure hb')
      cases w with
      | v b => exact hn hw1 hw2
      | edge i t =>
        have ht : dist p q ≤ dist t.val p + dist t.val q := by
          simpa [dist_comm p] using dist_triangle p t.val q
        have hδ' : δ ≤ dist p q / 2 := min_le_right _ _
        rcases edge_mem_tube.mp hw1 with k | k | k <;> rcases edge_mem_tube.mp hw2 with l | l | l
        · exact hn k.1 l.1
        · exact hn k.1 l.1
        · exact hn k.2 l.1
        · exact hn k.1 l.1
        · exact hn k.1 l.1
        · linarith [k.2, l.2]
        · exact hn k.1 l.2
        · linarith [k.2, l.2]
        · exact hn k.1 l.1
    | edge i t =>
      have ht : t ∈ closure (edge i ⁻¹' tube V δ) := by
        rw [← (isOpenEmbedding_edge i).isOpenMap.preimage_closure_eq_closure_preimage
          (continuous_edge i)]
        exact (interior_subset hw : edge i t ∈ closure _)
      let C : Set (Inner p q) := {_s | i.val.a.val ∈ V ∧ i.val.b.val ∈ V} ∪
        ({_s | i.val.a.val ∈ V} ∩ {s | dist s.val p ≤ δ} ∪
          {_s | i.val.b.val ∈ V} ∩ {s | dist s.val q ≤ δ})
      have hc : IsClosed C := isClosed_const.union
        ((isClosed_const.inter (isClosed_le (by fun_prop) continuous_const)).union
          (isClosed_const.inter (isClosed_le (by fun_prop) continuous_const)))
      have hs : edge i ⁻¹' tube V δ ⊆ C := fun s hs ↦
        (edge_mem_tube.mp hs).imp_right (Or.imp (And.imp_right le_of_lt) (And.imp_right le_of_lt))
      refine edge_mem_tube.mpr ?_
      rcases closure_minimal hs hc ht with k | k | k
      · exact Or.inl ⟨hVU k.1, hVU k.2⟩
      · exact Or.inr (Or.inl ⟨hVU k.1, k.2.trans_lt hδε⟩)
      · exact Or.inr (Or.inr ⟨hVU k.1, k.2.trans_lt hδε⟩)
  | edge i t =>
    have hh := continuous_height (p := p) (q := q)
    obtain ⟨C, hC, hCc, hCW⟩ := exists_mem_nhds_isClosed_subset (inter_mem
      ((hW.preimage (continuous_edge i)).mem_nhds hz)
      ((isOpen_Ioo.preimage hh).mem_nhds
        (show height p q t ∈ Ioo (height p q t - 1) (height p q t + 1) by simp)))
    have hc : IsClosed (edge i '' C : Set (MetricGraph R p q)) := by
      rw [image_edge]
      exact ((Full.edgeGraph (X := X) hpq).isClosed_image i.val hCc
        fun s hs ↦ Ioo_subset_Icc_self (hCW hs).2).preimage continuous_subtypeVal
    exact ⟨_, (isOpenEmbedding_edge i).isOpenMap _ isOpen_interior,
      mem_image_of_mem _ (mem_interior_iff_mem_nhds.mpr hC), interior_subset.trans
        ((closure_minimal (image_mono interior_subset) hc).trans
          (image_subset_iff.mpr fun s hs ↦ (hCW hs).1))⟩

/-- Separation properties and countable paracompactness pass from `X` to the graph. -/
theorem transfer : (T2Space X → T2Space (MetricGraph R p q)) ∧
    (T1Space X → FunctionallyHausdorffSpace X →
      FunctionallyHausdorffSpace (MetricGraph R p q)) ∧
    (T1Space X → SemiregularSpace X → SemiregularSpace (MetricGraph R p q)) ∧
    (CountablyParacompactSpace X → CountablyParacompactSpace (MetricGraph R p q)) :=
  ⟨fun _ ↦ t2Space hpq, fun _ _ ↦ functionallyHausdorffSpace hpq,
    fun _ _ ↦ semiregularSpace hpq, fun _ ↦ countablyParacompactSpace hpq⟩

end Connected

/-! ### Convergence -/

private theorem exists_tendsto_of_countable {Y : Type*} [TopologicalSpace Y] {y : Y}
    [(𝓝 y).IsCountablyGenerated] {S : ℕ → Set Y} (hS : ∀ n, y ∈ closure (S n)) :
    ∃ u : ℕ → Y, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 y) := by
  obtain ⟨V, hV⟩ := (𝓝 y).exists_antitone_basis
  choose u huV huS using fun i ↦ mem_closure_iff_nhds.1 (hS i) _ (hV.mem i)
  exact ⟨u, huS, hV.tendsto huV⟩

private theorem nhds_v_countable {x : X} [(𝓝 x).IsCountablyGenerated] :
    (𝓝 (v x : MetricGraph R p q)).IsCountablyGenerated := by
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  have hb : (𝓝 (v x : MetricGraph R p q)).HasBasis (fun _ : ℕ ↦ True)
      fun n ↦ tube (interior (V n)) (1 / (n + 1)) := by
    refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨n, _, h⟩ ↦ mem_of_superset
      ((isOpen_tube isOpen_interior Nat.one_div_pos_of_nat).mem_nhds
        (v_mem_tube.mpr (mem_interior_iff_mem_nhds.mpr (hV.mem n)))) h⟩⟩
    obtain ⟨U, hU, hx, ε, hε, h⟩ := exists_tube hW
    obtain ⟨m, -, hm⟩ := hV.toHasBasis.mem_iff.mp (hU.mem_nhds hx)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨max m k, trivial, (tube_mono (interior_subset.trans
      ((hV.antitone (le_max_left m k)).trans hm)) ?_).trans h⟩
    exact (Nat.one_div_le_one_div (le_max_right m k)).trans hk.le
  exact hb.isCountablyGenerated

/-- Suppose that at each point of `X` one can choose a convergent sequence with one term from each
of countably many sets accumulating there. The graph has the same property if every point of `X`
has a countable neighbourhood base or a neighbourhood such that each edge joining two of its points
ends at the given point. -/
theorem exists_tendsto
    (hX : ∀ (x : X) (S : ℕ → Set X), (∀ n, x ∈ closure (S n)) →
      ∃ u : ℕ → X, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 x))
    (hR : ∀ x : X, (𝓝 x).IsCountablyGenerated ∨ ∃ U ∈ 𝓝 x, ∀ i ∈ R, i.a.val ∈ U →
      i.b.val ∈ U → i.a.val = x ∨ i.b.val = x)
    {y : MetricGraph R p q} {S : ℕ → Set (MetricGraph R p q)} (hS : ∀ n, y ∈ closure (S n)) :
    ∃ u : ℕ → MetricGraph R p q, (∀ n, u n ∈ S n) ∧ Tendsto u atTop (𝓝 y) := by
  cases y with
  | edge i t =>
    have : (𝓝 (edge i t : MetricGraph R p q)).IsCountablyGenerated := by
      rw [← (isOpenEmbedding_edge i).map_nhds_eq]
      infer_instance
    exact exists_tendsto_of_countable hS
  | v x =>
    rcases hR x with h | ⟨U₀, hU₀, hR⟩
    · have := nhds_v_countable (R := R) (p := p) (q := q) (x := x)
      exact exists_tendsto_of_countable hS
    let P (n : ℕ) (c : X) (z : MetricGraph R p q) : Prop :=
      ∀ (U : Set X) (ε : ℝ), 1 / ((n : ℝ) + 1) < ε → x ∈ U → c ∈ U → z ∈ tube U ε
    have hcl (n : ℕ) : x ∈ closure {c | ∃ z ∈ S n, P n c z} := by
      refine mem_closure_iff.mpr fun U hU hx ↦ ?_
      obtain ⟨z, hz, hzS⟩ := mem_closure_iff.mp (hS n) _
        (isOpen_tube (hU.inter isOpen_interior) (Nat.one_div_pos_of_nat (n := n)))
        (v_mem_tube.mpr ⟨hx, mem_interior_iff_mem_nhds.mpr hU₀⟩)
      cases z with
      | v c => exact ⟨c, hz.1, _, hzS, fun V ε _ _ hc ↦ hc⟩
      | edge i t =>
        rcases edge_mem_tube.mp hz with ⟨ha, hb⟩ | ⟨ha, ht⟩ | ⟨hb, ht⟩
        · rcases hR i i.property (interior_subset ha.2) (interior_subset hb.2) with h | h
          · exact ⟨_, hb.1, _, hzS, fun V ε _ hx hc ↦ Or.inl ⟨h ▸ hx, hc⟩⟩
          · exact ⟨_, ha.1, _, hzS, fun V ε _ hx hc ↦ Or.inl ⟨hc, h ▸ hx⟩⟩
        · exact ⟨_, ha.1, _, hzS, fun V ε hε _ hc ↦ Or.inr (Or.inl ⟨hc, ht.trans hε⟩)⟩
        · exact ⟨_, hb.1, _, hzS, fun V ε hε _ hc ↦ Or.inr (Or.inr ⟨hc, ht.trans hε⟩)⟩
    obtain ⟨c, hc, hlim⟩ := hX x _ hcl
    choose z hzS hz using hc
    refine ⟨z, hzS, fun W hW ↦ ?_⟩
    obtain ⟨U, hU, hx, ε, hε, h⟩ := exists_tube hW
    change ∀ᶠ n in atTop, z n ∈ W
    filter_upwards [hlim.eventually (hU.mem_nhds hx),
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds hε)] with n h1 h2
    exact h (hz n U ε h2 hx h1)

/-! ### Real functions -/

/-- The graph is not pseudocompact if there are infinitely many edges such that every point of `X`
has a neighbourhood containing both ends of none of them. -/
theorem not_pseudocompactSpace [Nonempty (Inner p q)] {i : ℕ → R} (hi : Function.Injective i)
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, ∀ n, ¬((i n).val.a.val ∈ U ∧ (i n).val.b.val ∈ U)) :
    ¬PseudocompactSpace (MetricGraph R p q) := by
  intro hP
  obtain ⟨t₀⟩ := ‹Nonempty (Inner p q)›
  let r : ℝ := min (dist t₀.val p) (dist t₀.val q) / 2
  have hr : 0 < r := half_pos (lt_min (pos_p t₀) (pos_q t₀))
  let ψ : Inner p q → ℝ := fun t ↦ max 0 (min (dist t.val p) (dist t.val q) - r)
  have hψ : Continuous ψ := by unfold ψ; fun_prop
  have hψ₀ : ψ t₀ = r := by
    have : min (dist t₀.val p) (dist t₀.val q) - r = r := by unfold r; ring
    simp only [ψ, this, max_eq_right hr.le]
  let c : Edge X → ℝ := Function.extend (fun n ↦ (i n).val) (fun n ↦ (n : ℝ)) 0
  have hinj : Function.Injective fun n ↦ (i n).val := Subtype.val_injective.comp hi
  let F : Full X p q → ℝ
    | .v _ => 0
    | .edge j t => c j * ψ t
  have hF : Continuous fun z : MetricGraph R p q ↦ F z.val := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    cases z with
    | edge j t =>
      refine (isOpenEmbedding_edge j).continuousAt_iff.mp ?_
      exact (show Continuous fun t ↦ c j * ψ t by fun_prop).continuousAt
    | v x =>
      obtain ⟨U, hU, hn⟩ := h x
      refine (continuousAt_const (y := (0 : ℝ))).congr (EventuallyEq.symm ?_)
      have ho := isOpen_tube (R := R) (p := p) (q := q) (isOpen_interior (s := U)) hr
      filter_upwards [ho.mem_nhds (v_mem_tube.mpr (mem_interior_iff_mem_nhds.mpr hU))] with w hw
      cases w with
      | v y => rfl
      | edge j t =>
        change c j * ψ t = 0
        rcases edge_mem_tube.mp hw with ⟨ha, hb⟩ | ⟨-, ht⟩ | ⟨-, ht⟩
        · have : c j = 0 := by
            refine Function.extend_apply' _ _ _ ?_
            rintro ⟨n, hj⟩
            exact hn n ⟨interior_subset (hj ▸ ha), interior_subset (hj ▸ hb)⟩
          rw [this, zero_mul]
        · have := min_le_left (dist t.val p) (dist t.val q)
          rw [show ψ t = 0 from max_eq_left (by linarith), mul_zero]
        · have := min_le_right (dist t.val p) (dist t.val q)
          rw [show ψ t = 0 from max_eq_left (by linarith), mul_zero]
  obtain ⟨M, hM⟩ := (hP.bddAbove_and_bddBelow_range ⟨_, hF⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt (M / r)
  have h1 : c (i n).val * ψ t₀ ≤ M := hM ⟨edge (i n) t₀, rfl⟩
  rw [hψ₀, show c (i n).val = n from hinj.extend_apply _ _ n] at h1
  exact ((div_lt_iff₀ hr).mp hn).not_ge h1

/-! ### Category and separability -/

omit [MetricSpace K] [TopologicalSpace X] in
theorem univ_eq : (univ : Set (MetricGraph R p q)) = range v ∪ ⋃ i, range (edge i) := by
  refine (eq_univ_of_forall fun z ↦ ?_).symm
  cases z with
  | v x => exact Or.inl ⟨x, rfl⟩
  | edge i t => exact Or.inr (mem_iUnion.mpr ⟨i, t, rfl⟩)

omit [TopologicalSpace X] in
/-- Every end of an edge is a limit of inner points. -/
private theorem exists_edge_mem [PreconnectedSpace K] (hpq : p ≠ q) {i : R} {x : X}
    (hx : i.val.a.val = x ∨ i.val.b.val = x) {U : Set X} (hU : x ∈ U) {ε : ℝ} (hε : 0 < ε) :
    ∃ t, (edge i t : MetricGraph R p q) ∈ tube U ε := by
  have key (a b : K) (hab : a ≠ b) : ∃ z, z ≠ a ∧ z ≠ b ∧ dist z a < ε := by
    by_contra! h
    have hd := dist_pos.mpr hab
    let δ := min ε (dist a b)
    have hδ : 0 < δ := lt_min hε hd
    have hc : IsClopen {a} := by
      refine ⟨isClosed_singleton, Metric.isOpen_singleton_iff.mpr ⟨δ, hδ, fun z hz ↦ ?_⟩⟩
      by_contra hza
      by_cases hzb : z = b
      · subst z
        exact (hz.trans_le (min_le_right _ _)).ne (dist_comm b a)
      · exact (h z hza hzb).not_gt (hz.trans_le (min_le_left _ _))
    exact hab (hc.eq_univ (singleton_nonempty a) ▸ mem_univ b : b ∈ ({a} : Set K)).symm
  rcases hx with rfl | rfl
  · obtain ⟨z, h1, h2, h3⟩ := key p q hpq
    exact ⟨⟨z, h1, h2⟩, Or.inr (Or.inl ⟨hU, h3⟩)⟩
  · obtain ⟨z, h1, h2, h3⟩ := key q p hpq.symm
    exact ⟨⟨z, h2, h1⟩, Or.inr (Or.inr ⟨hU, h3⟩)⟩

/-- The graph is meagre if `K` is meagre, there are only countably many edges, and their ends are
dense in `X`. -/
theorem meagre [PreconnectedSpace K] (hpq : p ≠ q) (hK : IsMeagre (univ : Set K))
    (hc : R.Countable) (hd : Dense {x : X | ∃ i ∈ R, i.a.val = x ∨ i.b.val = x}) :
    IsMeagre (univ : Set (MetricGraph R p q)) := by
  have := hc.to_subtype
  rw [univ_eq]
  refine IsMeagre.union ?_ (isMeagre_iUnion fun i ↦ ?_)
  · apply IsNowhereDense.isMeagre
    rw [isClosedEmbedding_v.isClosed_range.isNowhereDense_iff]
    refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
    obtain ⟨x, rfl⟩ := interior_subset hz
    obtain ⟨U, hU, hx, ε, hε, k⟩ := exists_tube (mem_interior_iff_mem_nhds.mp hz)
    obtain ⟨a, ha, i, hi, hia⟩ := hd.inter_open_nonempty U hU ⟨x, hx⟩
    obtain ⟨t, ht⟩ := exists_edge_mem hpq (i := ⟨i, hi⟩) hia ha hε
    obtain ⟨y, hy⟩ := k ht
    exact edge_ne_v hy.symm
  · have ho : IsOpen {z : K | z ≠ p ∧ z ≠ q} := isOpen_ne.inter isOpen_ne
    have h : IsMeagre (univ : Set (Inner p q)) :=
      hK.preimage_of_isOpenMap continuous_subtypeVal ho.isOpenMap_subtypeVal
    simpa only [image_univ] using (isOpenEmbedding_edge i).isInducing.isMeagre_image h

theorem separableSpace [SeparableSpace X] [SeparableSpace K] (hc : R.Countable) :
    SeparableSpace (MetricGraph R p q) := by
  have := hc.to_subtype
  have ho : IsOpen {z : K | z ≠ p ∧ z ≠ q} := isOpen_ne.inter isOpen_ne
  have : SeparableSpace (Inner p q) := ho.isOpenEmbedding_subtypeVal.separableSpace
  rw [← isSeparable_univ_iff, univ_eq]
  exact (isSeparable_range continuous_v).union
    (IsSeparable.iUnion fun i ↦ isSeparable_range (continuous_edge i))

/-! ### Dispersion -/

/-- An edge with its ends is closed. -/
theorem isClosed_edge [T1Space X] (i : R) :
    IsClosed (range (edge i) ∪ v '' {i.val.a.val, i.val.b.val} : Set (MetricGraph R p q)) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_)
  cases z with
  | edge j t =>
    have hij : i ≠ j := by
      rintro rfl
      exact hz (Or.inl ⟨t, rfl⟩)
    refine mem_of_superset ((isOpenEmbedding_edge j).isOpen_range.mem_nhds ⟨t, rfl⟩) ?_
    rintro _ ⟨s, rfl⟩ (⟨t, h⟩ | ⟨x, -, h⟩)
    · exact hij (edge_index h)
    · exact edge_ne_v h.symm
  | v x =>
    have hx : x ∈ ({i.val.a.val, i.val.b.val} : Set X)ᶜ := fun h ↦ hz (Or.inr ⟨x, h, rfl⟩)
    refine mem_of_superset ((isOpen_tube ((Set.finite_singleton _).insert
      _).isClosed.isOpen_compl one_pos).mem_nhds (v_mem_tube.mpr hx)) ?_
    rintro w hw (⟨t, rfl⟩ | ⟨y, hy, rfl⟩)
    · rcases edge_mem_tube.mp hw with ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩ <;> simp at h
    · exact hw hy

private theorem subsingleton_of_edge {i : R} {T : Set (MetricGraph R p q)}
    (hT : IsPreconnected T) (hs : T ⊆ range (edge i)) {F : Set K} (hF : IsTotallyDisconnected Fᶜ)
    (h : ∀ t : Inner p q, t.val ∈ F → edge i t ∉ T) : T.Subsingleton := by
  have h1 : IsPreconnected (edge i ⁻¹' T) :=
    hT.preimage_of_isOpenMap (edge_injective i) (isOpenEmbedding_edge i).isOpenMap hs
  have h2 := hF (Subtype.val '' (edge i ⁻¹' T))
    (by rintro _ ⟨t, ht, rfl⟩ hF; exact h t hF ht) (h1.image _ continuous_subtypeVal.continuousOn)
  intro a ha b hb
  obtain ⟨s, rfl⟩ := hs ha
  obtain ⟨t, rfl⟩ := hs hb
  exact congrArg _ (Subtype.ext (h2 ⟨s, ha, rfl⟩ ⟨t, hb, rfl⟩))

private theorem subsingleton_of_vertices [TotallyDisconnectedSpace X] {T : Set (MetricGraph R p q)}
    (hT : IsPreconnected T) (hv : T ⊆ range v) : T.Subsingleton := by
  have h : IsPreconnected (v ⁻¹' T) := isClosedEmbedding_v.isInducing.isPreconnected_image.mp
    ((image_preimage_eq_of_subset hv).symm ▸ hT)
  intro a ha b hb
  obtain ⟨x, rfl⟩ := hv ha
  obtain ⟨y, rfl⟩ := hv hb
  exact congrArg _ (h.subsingleton ha hb)

/-- The ends of countably many edges and countable dispersion sets of the edges disperse the graph
over a totally disconnected space. -/
theorem hasCountableDispersionSet [T1Space X] [TotallyDisconnectedSpace X]
    [HasCountableDispersionSet K] (hc : R.Countable) :
    HasCountableDispersionSet (MetricGraph R p q) := by
  have := hc.to_subtype
  obtain ⟨F, hF, hT⟩ := HasCountableDispersionSet.exists_set (X := K)
  let D : Set (MetricGraph R p q) := (⋃ i : R, v '' {i.val.a.val, i.val.b.val}) ∪
    ⋃ i : R, edge i '' (Subtype.val ⁻¹' F)
  refine ⟨D, (countable_iUnion fun i ↦ (((Set.finite_singleton _).insert _).image
    _).countable).union (countable_iUnion fun i ↦
      (hF.preimage Subtype.val_injective).image _), fun T hTD hTc ↦ ?_⟩
  by_cases h : ∃ i : R, (T ∩ range (edge i)).Nonempty
  · obtain ⟨i, z, hz, hzi⟩ := h
    refine subsingleton_of_edge hTc (hTc.subset_right_of_subset_union
      ((isClosed_edge i).isOpen_compl) (isOpenEmbedding_edge i).isOpen_range
      (disjoint_left.mpr fun w hw hw' ↦ hw (Or.inl hw')) (fun w hw ↦ ?_) ⟨z, hz, hzi⟩) hT
      fun t ht hm ↦ hTD hm (Or.inr (mem_iUnion.mpr ⟨i, t, ht, rfl⟩))
    by_cases hw' : w ∈ range (edge i)
    · exact Or.inr hw'
    · exact Or.inl fun k ↦ hTD hw (Or.inl (mem_iUnion.mpr ⟨i, k.resolve_left hw'⟩))
  · have hv : T ⊆ range v := fun w hw ↦ by
      cases w with
      | v x => exact ⟨x, rfl⟩
      | edge i t => exact (h ⟨i, _, hw, t, rfl⟩).elim
    exact subsingleton_of_vertices hTc hv

/-- If all edges end at a point `y`, begin at different isolated points, and are dispersed by
their second end, then `y` disperses the graph. -/
theorem isTotallyDisconnected_compl [T1Space X] [TotallyDisconnectedSpace X] (hpq : p ≠ q)
    {y : X} (hq : IsTotallyDisconnected ({q}ᶜ : Set K)) (hy : ∀ i ∈ R, i.b.val = y)
    (ho : ∀ i ∈ R, IsOpen {i.a.val}) (hi : ∀ i ∈ R, ∀ j ∈ R, i.a.val = j.a.val → i = j) :
    IsTotallyDisconnected ({v y}ᶜ : Set (MetricGraph R p q)) := by
  intro T hTy hTc
  have hne (i : R) : i.val.a.val ≠ y := fun h ↦
    i.val.ne (Subtype.ext (h.trans (hy i i.property).symm))
  by_cases h : ∃ i : R, (T ∩ (range (edge i) ∪ {v i.val.a.val})).Nonempty
  · obtain ⟨i, hi'⟩ := h
    let Z : Set (MetricGraph R p q) := range (edge i) ∪ {v i.val.a.val}
    have hZ : IsOpen Z := by
      have : Z = range (edge i) ∪ tube {i.val.a.val} 1 := by
        refine subset_antisymm (union_subset_union_right _ (singleton_subset_iff.mpr rfl))
          (union_subset subset_union_left fun w hw ↦ ?_)
        cases w with
        | v x => exact Or.inr (congrArg v hw)
        | edge j t =>
          have hj : j.val.a.val = i.val.a.val := by
            rcases edge_mem_tube.mp hw with h | h | h
            · exact h.1
            · exact h.1
            · exact (hne i ((mem_singleton_iff.mp h.1).symm.trans (hy j j.property))).elim
          obtain rfl : j = i := Subtype.ext (hi _ j.property _ i.property hj)
          exact Or.inl ⟨t, rfl⟩
      rw [this]
      exact (isOpenEmbedding_edge i).isOpen_range.union (isOpen_tube (ho i i.property) one_pos)
    have hTZ : T ⊆ Z := by
      refine hTc.subset_right_of_subset_union (isClosed_edge i).isOpen_compl hZ
        (disjoint_left.mpr fun w hw hw' ↦ hw (hw'.imp_right fun h ↦ ?_)) (fun w hw ↦ ?_) hi'
      · exact ⟨_, Or.inl rfl, h.symm⟩
      · by_cases hw' : w ∈ Z
        · exact Or.inr hw'
        · refine Or.inl ?_
          rintro (k | ⟨x, rfl | hx, rfl⟩)
          · exact hw' (Or.inl k)
          · exact hw' (Or.inr rfl)
          · exact hTy hw (congrArg v (hx.trans (hy i i.property)))
    -- The coordinate on the edge is continuous and injective on the edge with its first end.
    let F : Full X p q → K
      | .v _ => p
      | .edge _ t => t.val
    have hF : ContinuousOn (fun w : MetricGraph R p q ↦ F w.val) Z := by
      rintro w (⟨t, rfl⟩ | rfl)
      · refine ContinuousAt.continuousWithinAt ((isOpenEmbedding_edge i).continuousAt_iff.mp ?_)
        exact (continuous_subtypeVal : Continuous (Subtype.val : Inner p q → K)).continuousAt
      · refine ContinuousAt.continuousWithinAt (Metric.tendsto_nhds.mpr fun ε hε ↦ ?_)
        filter_upwards [(isOpen_tube (ho i i.property) hε).mem_nhds
          (v_mem_tube.mpr rfl)] with w hw
        cases w with
        | v x => exact (dist_self p).trans_lt hε
        | edge j t =>
          rcases edge_mem_tube.mp hw with h | h | h
          · exact (hne i ((mem_singleton_iff.mp h.2).symm.trans (hy j j.property))).elim
          · exact h.2
          · exact (hne i ((mem_singleton_iff.mp h.1).symm.trans (hy j j.property))).elim
    have hs := hq _ (by
      rintro _ ⟨w, hw, rfl⟩
      rcases hTZ hw with ⟨t, rfl⟩ | rfl
      · exact t.property.2
      · exact hpq) (hTc.image _ (hF.mono hTZ))
    intro a ha b hb
    have hab : F a.val = F b.val := hs ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
    rcases hTZ ha with ⟨s, rfl⟩ | rfl <;> rcases hTZ hb with ⟨t, rfl⟩ | rfl
    · exact congrArg _ (Subtype.ext hab)
    · exact (s.property.1 hab).elim
    · exact (t.property.1 hab.symm).elim
    · rfl
  · refine subsingleton_of_vertices hTc fun w hw ↦ ?_
    cases w with
    | v x => exact ⟨x, rfl⟩
    | edge i t => exact (h ⟨i, _, hw, Or.inl ⟨t, rfl⟩⟩).elim

/-! ### Connectedness -/

/-- The graph is connected if `X` has no proper closed subset that contains a given point and with
each point the other ends of its edges. -/
theorem preconnectedSpace [PreconnectedSpace K] (hpq : p ≠ q) {x : X}
    (h : ∀ C : Set X, IsClosed C → x ∈ C → (∀ i ∈ R, i.a.val ∈ C ↔ i.b.val ∈ C) → C = univ) :
    PreconnectedSpace (MetricGraph R p q) := by
  let Z := connectedComponent (v x : MetricGraph R p q)
  have hb (i : R) : IsPreconnected (range (branch hpq i)) :=
    isPreconnected_range (continuous_branch hpq i)
  have ha (i : R) : v i.val.a.val ∈ range (branch hpq i) := ⟨p, branch_p hpq i⟩
  have hb' (i : R) : v i.val.b.val ∈ range (branch hpq i) := ⟨q, branch_q hpq i⟩
  have hsub (i : R) {w} (hw : w ∈ range (branch hpq i)) (hwZ : w ∈ Z) : range (branch hpq i) ⊆ Z :=
    ((hb i).subset_connectedComponent hw).trans (connectedComponent_eq hwZ).symm.subset
  have hC := h (v ⁻¹' Z) (isClosed_connectedComponent.preimage continuous_v) mem_connectedComponent
    fun i hi ↦ ⟨fun h ↦ hsub ⟨i, hi⟩ (ha _) h (hb' _), fun h ↦ hsub ⟨i, hi⟩ (hb' _) h (ha _)⟩
  have hv (y : X) : v y ∈ Z := (hC ▸ mem_univ y : y ∈ v ⁻¹' Z)
  have hu : Z = univ := eq_univ_of_forall fun w ↦ by
    cases w with
    | v y => exact hv y
    | edge i t => exact hsub i (ha i) (hv _) ⟨t.val, branch_edge hpq i t⟩
  exact ⟨hu ▸ isPreconnected_connectedComponent⟩

/-- Two points of `X` joined by an edge, in one of the two orders. -/
def Adj (R : Set (Edge X)) (a b : X) : Prop :=
  ∃ i ∈ R, (i.a.val = a ∧ i.b.val = b) ∨ (i.a.val = b ∧ i.b.val = a)

/-- Every point of `V` is reached from `x` by moving along edges and along convergent sequences of
consecutive edges inside `V`. -/
def Linked (R : Set (Edge X)) (V : Set X) (x : X) : Prop :=
  ∀ C : Set X, x ∈ C → (∀ a ∈ V, ∀ b ∈ V, Adj R a b → (a ∈ C ↔ b ∈ C)) →
    (∀ (u : ℕ → X) (c : X), c ∈ V → (∀ n, u n ∈ V) → (∀ n, Adj R (u n) (u (n + 1))) →
      Tendsto u atTop (𝓝 c) → (u 0 ∈ C ↔ c ∈ C)) → V ⊆ C

private theorem exists_seq {u : ℕ → X} {c : X}
    (ht : Tendsto u atTop (𝓝 c)) {W : Set (MetricGraph R p q)} (hW : W ∈ 𝓝 (v c)) :
    ∃ U : Set X, ∃ ε : ℝ, tube U ε ⊆ W ∧ ∀ᶠ n in atTop, u n ∈ U ∧ u (n + 1) ∈ U := by
  obtain ⟨U, hU, hx, ε, -, h⟩ := exists_tube hW
  have h1 := ht.eventually (hU.mem_nhds hx)
  exact ⟨U, ε, h, h1.and ((tendsto_add_atTop_nat 1).eventually h1)⟩

/-- A tube over a linked set contains a smaller tube whose points are joined in the larger one. -/
private theorem pathComponentIn_mem [PathConnectedSpace K] [LocallyPathConnectedSpace K]
    (hpq : p ≠ q) {V : Set X} {x : X} (hx : x ∈ V) (hL : Linked R V x) {ε : ℝ}
    (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧
      (tube V δ : Set (MetricGraph R p q)) ⊆ pathComponentIn (tube V ε) (v x) := by
  have hadj {a b : X} (h : Adj R a b) : ∃ γ : Path (v a : MetricGraph R p q) (v b),
      ∀ (U : Set X) (η : ℝ), a ∈ U → b ∈ U → ∀ t, γ t ∈ tube U η := by
    obtain ⟨i, hi, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := h
    · let γ := ((PathConnectedSpace.somePath p q).map (continuous_branch hpq ⟨i, hi⟩)).cast
        (branch_p hpq _).symm (branch_q hpq _).symm
      exact ⟨γ, fun U η ha hb t ↦ branch_mem hpq ⟨i, hi⟩ ha hb η _⟩
    · let γ := ((PathConnectedSpace.somePath q p).map (continuous_branch hpq ⟨i, hi⟩)).cast
        (branch_q hpq _).symm (branch_p hpq _).symm
      exact ⟨γ, fun U η ha hb t ↦ branch_mem hpq ⟨i, hi⟩ hb ha η _⟩
  have hv : V ⊆ {c | JoinedIn (tube V ε : Set (MetricGraph R p q)) (v x) (v c)} := by
    refine hL _ (JoinedIn.refl hx) (fun a ha b hb h ↦ ?_) fun u c hc hu hR ht ↦ ?_
    · obtain ⟨γ, hγ⟩ := hadj h
      have : JoinedIn (tube V ε : Set (MetricGraph R p q)) (v a) (v b) := ⟨γ, hγ V ε ha hb⟩
      exact ⟨fun h ↦ h.trans this, fun h ↦ h.trans this.symm⟩
    · choose γ hγ using fun n ↦ hadj (hR n)
      have : JoinedIn (tube V ε : Set (MetricGraph R p q)) (v c) (v (u 0)) := by
        refine DenseGraph.joinedIn_of_chain (fun n ↦ v (u n)) γ
          (fun n ↦ hγ n V ε (hu n) (hu _)) hc fun W hW ↦ ?_
        obtain ⟨U, η, hUW, h⟩ := exists_seq ht hW
        filter_upwards [h] with n hn t
        exact hUW (hγ n U η hn.1 hn.2 t)
      exact ⟨fun h ↦ h.trans this.symm, fun h ↦ h.trans this⟩
  have key (a b : K) (hab : a ≠ b) : ∃ δ : ℝ, 0 < δ ∧ ∀ z, dist z a < δ →
      JoinedIn (Metric.ball a ε ∩ {b}ᶜ) a z := by
    have hU : Metric.ball a ε ∩ {b}ᶜ ∈ 𝓝 a :=
      inter_mem (Metric.ball_mem_nhds a hε) (isOpen_ne.mem_nhds hab)
    exact Metric.mem_nhds_iff.mp (pathComponentIn_mem_nhds hU)
  obtain ⟨δ₁, hδ₁, h₁⟩ := key p q hpq
  obtain ⟨δ₂, hδ₂, h₂⟩ := key q p hpq.symm
  refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun w hw ↦ ?_⟩
  cases w with
  | v y => exact hv hw
  | edge i t =>
    rw [← branch_edge hpq]
    rcases edge_mem_tube.mp hw with ⟨ha, hb⟩ | ⟨ha, ht⟩ | ⟨hb, ht⟩
    · refine (hv ha).trans (branch_p hpq i ▸ ⟨(PathConnectedSpace.somePath p t.val).map
        (continuous_branch hpq i), fun s ↦ branch_mem hpq i ha hb ε _⟩)
    · refine (hv ha).trans (branch_p hpq i ▸
        ((h₁ _ (ht.trans_le (min_le_left _ _))).map
          (continuous_branch hpq i).continuousOn).mono ?_)
      rintro _ ⟨z, hz, rfl⟩
      exact branch_mem_left hpq i ha hz.1 hz.2
    · refine (hv hb).trans (branch_q hpq i ▸
        ((h₂ _ (ht.trans_le (min_le_right _ _))).map
          (continuous_branch hpq i).continuousOn).mono ?_)
      rintro _ ⟨z, hz, rfl⟩
      exact branch_mem_right hpq i hb hz.1 hz.2

/-- A tube over a linked set contains a smaller tube in one component of the larger one. -/
private theorem connectedComponentIn_mem [PreconnectedSpace K] [LocallyConnectedSpace K]
    (hpq : p ≠ q) {V : Set X} {x : X} (hx : x ∈ V) (hL : Linked R V x) {ε : ℝ}
    (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧
      (tube V δ : Set (MetricGraph R p q)) ⊆ connectedComponentIn (tube V ε) (v x) := by
  let Z := connectedComponentIn (tube V ε : Set (MetricGraph R p q)) (v x)
  have hZ {T : Set (MetricGraph R p q)} (hT : IsPreconnected T) (hTV : T ⊆ tube V ε) {w}
      (hw : w ∈ T) (hwZ : w ∈ Z) : T ⊆ Z :=
    (hT.subset_connectedComponentIn hw hTV).trans (connectedComponentIn_eq hwZ).symm.subset
  have hb (i : R) : IsPreconnected (range (branch hpq i)) :=
    isPreconnected_range (continuous_branch hpq i)
  have hadj {a b : X} (h : Adj R a b) : ∃ T : Set (MetricGraph R p q), IsPreconnected T ∧
      v a ∈ T ∧ v b ∈ T ∧ ∀ (U : Set X) (η : ℝ), a ∈ U → b ∈ U → T ⊆ tube U η := by
    obtain ⟨i, hi, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := h
    · exact ⟨_, hb ⟨i, hi⟩, ⟨p, branch_p hpq _⟩, ⟨q, branch_q hpq _⟩, fun U η ha hb ↦
        range_subset_iff.mpr fun z ↦ branch_mem hpq ⟨i, hi⟩ ha hb η z⟩
    · exact ⟨_, hb ⟨i, hi⟩, ⟨q, branch_q hpq _⟩, ⟨p, branch_p hpq _⟩, fun U η ha hb ↦
        range_subset_iff.mpr fun z ↦ branch_mem hpq ⟨i, hi⟩ hb ha η z⟩
  have hv : V ⊆ {c | v c ∈ Z} := by
    refine hL _ (mem_connectedComponentIn hx) (fun a ha b hb h ↦ ?_) fun u c hc hu hR ht ↦ ?_
    · obtain ⟨T, hT, h1, h2, h⟩ := hadj h
      exact ⟨fun k ↦ hZ hT (h V ε ha hb) h1 k h2, fun k ↦ hZ hT (h V ε ha hb) h2 k h1⟩
    · choose T hT h1 h2 h using fun n ↦ hadj (hR n)
      have hU : IsPreconnected (⋃ n, T n) := IsPreconnected.iUnion_of_chain hT
        fun n ↦ ⟨_, h2 n, h1 (n + 1)⟩
      have hcl : v c ∈ closure (⋃ n, T n) :=
        mem_closure_of_tendsto (continuous_v.tendsto c |>.comp ht)
          (.of_forall fun n ↦ mem_iUnion.mpr ⟨n, h1 n⟩)
      have hI : IsPreconnected (insert (v c) (⋃ n, T n)) := hU.subset_closure (subset_insert _ _)
        (insert_subset hcl subset_closure)
      have hs : insert (v c) (⋃ n, T n) ⊆ tube V ε :=
        insert_subset hc (iUnion_subset fun n ↦ h n V ε (hu n) (hu _))
      have h0 : v (u 0) ∈ insert (v c) (⋃ n, T n) := Or.inr (mem_iUnion.mpr ⟨0, h1 0⟩)
      exact ⟨fun k ↦ hZ hI hs h0 k (Or.inl rfl), fun k ↦ hZ hI hs (Or.inl rfl) k h0⟩
  have key (a b : K) (hab : a ≠ b) : ∃ δ : ℝ, 0 < δ ∧ Metric.ball a δ ⊆
      connectedComponentIn (Metric.ball a ε ∩ {b}ᶜ) a := by
    have hU : Metric.ball a ε ∩ {b}ᶜ ∈ 𝓝 a :=
      inter_mem (Metric.ball_mem_nhds a hε) (isOpen_ne.mem_nhds hab)
    exact Metric.mem_nhds_iff.mp (connectedComponentIn_mem_nhds hU)
  have hself {a b : K} (hab : a ≠ b) : a ∈ Metric.ball a ε ∩ {b}ᶜ := ⟨Metric.mem_ball_self hε, hab⟩
  obtain ⟨δ₁, hδ₁, h₁⟩ := key p q hpq
  obtain ⟨δ₂, hδ₂, h₂⟩ := key q p hpq.symm
  refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun w hw ↦ ?_⟩
  cases w with
  | v y => exact hv hw
  | edge i t =>
    rw [← branch_edge hpq]
    rcases edge_mem_tube.mp hw with ⟨ha, hb'⟩ | ⟨ha, ht⟩ | ⟨hb', ht⟩
    · exact hZ (hb i) (range_subset_iff.mpr (branch_mem hpq i ha hb' ε)) ⟨p, branch_p hpq i⟩
        (hv ha) ⟨_, rfl⟩
    · refine hZ (isPreconnected_connectedComponentIn.image _ (continuous_branch hpq i).continuousOn)
        ?_ ⟨p, mem_connectedComponentIn (hself hpq), branch_p hpq i⟩ (hv ha)
        ⟨_, h₁ (ht.trans_le (min_le_left _ _)), rfl⟩
      rintro _ ⟨z, hz, rfl⟩
      have := connectedComponentIn_subset _ _ hz
      exact branch_mem_left hpq i ha this.1 this.2
    · refine hZ (isPreconnected_connectedComponentIn.image _ (continuous_branch hpq i).continuousOn)
        ?_ ⟨q, mem_connectedComponentIn (hself hpq.symm), branch_q hpq i⟩ (hv hb')
        ⟨_, h₂ (ht.trans_le (min_le_right _ _)), rfl⟩
      rintro _ ⟨z, hz, rfl⟩
      have := connectedComponentIn_subset _ _ hz
      exact branch_mem_right hpq i hb' this.1 this.2

/-- The graph is path connected if `K` is path connected and locally path connected and `X` is
linked. -/
theorem pathPreconnectedSpace [PathConnectedSpace K] [LocallyPathConnectedSpace K] (hpq : p ≠ q)
    {x : X} (hL : Linked R univ x) : PathPreconnectedSpace (MetricGraph R p q) := by
  obtain ⟨δ, -, h⟩ := pathComponentIn_mem (p := p) (q := q) hpq (mem_univ x) hL one_pos
  have hw (w : MetricGraph R p q) : Joined (v x) w := by
    refine JoinedIn.joined (h ?_ : JoinedIn _ (v x) w)
    cases w with
    | v y => exact mem_univ y
    | edge i t => exact Or.inl ⟨mem_univ _, mem_univ _⟩
  exact ⟨fun a b ↦ (hw a).symm.trans (hw b)⟩

/-- The graph is locally path connected if `K` is path connected and locally path connected and `X`
has small linked neighbourhoods. -/
theorem locallyPathConnectedSpace [PathConnectedSpace K] [LocallyPathConnectedSpace K]
    (hpq : p ≠ q)
    (hL : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Linked R V x) :
    LocallyPathConnectedSpace (MetricGraph R p q) := by
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro z W hW hz
  cases z with
  | v x =>
    obtain ⟨U, hU, hx, ε, hε, h⟩ := exists_tube (hW.mem_nhds hz)
    obtain ⟨V, hVU, hV, hxV, hL⟩ := hL x U hU hx
    obtain ⟨δ, hδ, k⟩ := pathComponentIn_mem hpq hxV hL hε
    exact mem_of_superset ((isOpen_tube hV hδ).mem_nhds hxV)
      (k.trans (pathComponentIn_mono ((tube_mono hVU le_rfl).trans h)))
  | edge i t =>
    have ho : IsOpen {z : K | z ≠ p ∧ z ≠ q} := isOpen_ne.inter isOpen_ne
    have : LocallyPathConnectedSpace (Inner p q) := ho.locallyPathConnectedSpace
    have h := pathComponentIn_mem_nhds ((hW.preimage (continuous_edge i)).mem_nhds hz)
    refine mem_of_superset ((isOpenEmbedding_edge i).isOpenMap.image_mem_nhds h) ?_
    rintro _ ⟨s, hs, rfl⟩
    exact (JoinedIn.map hs (continuous_edge i).continuousOn).mono
      (image_preimage_subset _ _)

/-- The graph over a linked space with small linked neighbourhoods is path connected and locally
path connected if `K` is. -/
theorem paths [PathConnectedSpace K] [LocallyPathConnectedSpace K] (hpq : p ≠ q) {x₀ : X}
    (hX : Linked R univ x₀)
    (hL : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Linked R V x) :
    PathPreconnectedSpace (MetricGraph R p q) ∧ LocallyPathConnectedSpace (MetricGraph R p q) :=
  ⟨pathPreconnectedSpace hpq hX, locallyPathConnectedSpace hpq hL⟩

/-- The graph is locally connected if `K` is connected and locally connected and `X` has small
linked neighbourhoods. -/
theorem locallyConnectedSpace [PreconnectedSpace K] [LocallyConnectedSpace K] (hpq : p ≠ q)
    (hL : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Linked R V x) :
    LocallyConnectedSpace (MetricGraph R p q) := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro z W hW
  cases z with
  | v x =>
    obtain ⟨U, hU, hx, ε, hε, h⟩ := exists_tube hW
    obtain ⟨V, hVU, hV, hxV, hL⟩ := hL x U hU hx
    obtain ⟨δ, hδ, k⟩ := connectedComponentIn_mem hpq hxV hL hε
    exact ⟨_, mem_of_superset ((isOpen_tube hV hδ).mem_nhds hxV) k,
      isPreconnected_connectedComponentIn,
      (connectedComponentIn_subset _ _).trans ((tube_mono hVU le_rfl).trans h)⟩
  | edge i t =>
    have ho : IsOpen {z : K | z ≠ p ∧ z ≠ q} := isOpen_ne.inter isOpen_ne
    have : LocallyConnectedSpace (Inner p q) := ho.locallyConnectedSpace
    obtain ⟨V, hV, hVc, hVW⟩ := locallyConnectedSpace_iff_connected_subsets.mp this t _
      ((continuous_edge i).continuousAt.preimage_mem_nhds hW)
    exact ⟨_, (isOpenEmbedding_edge i).isOpenMap.image_mem_nhds hV,
      hVc.image _ (continuous_edge i).continuousOn, image_subset_iff.mpr hVW⟩

/-! ### Absence of paths -/

private theorem path_edge [T2Space (MetricGraph R p q)] [TotallyPathDisconnectedSpace K]
    {γ : unitInterval → MetricGraph R p q} (hc : Continuous γ) {i : R} {s : unitInterval}
    (hs : γ s ∈ range (edge i)) : γ 0 = γ 1 := by
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : TotallyPathDisconnectedSpace (Inner p q) :=
    TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal
  let e := (isOpenEmbedding_edge (p := p) (q := q) i).isEmbedding.toHomeomorph
  have hv := (isOpenEmbedding_edge (p := p) (q := q) i).isOpen_range
  -- The set where the path has the value `γ s` is open and closed.
  have hopen : IsOpen (γ ⁻¹' {γ s}) := by
    refine isOpen_iff_mem_nhds.mpr fun t (ht : γ t = γ s) ↦ ?_
    have htV : t ∈ γ ⁻¹' range (edge i) := show γ t ∈ _ from ht.symm ▸ hs
    refine mem_of_superset (pathComponentIn_mem_nhds ((hv.preimage hc).mem_nhds htV)) fun u hu ↦ ?_
    have hf : Continuous fun w : γ ⁻¹' range (edge i) ↦ e.symm ⟨γ w.val, w.property⟩ :=
      e.symm.continuous.comp ((hc.comp continuous_subtypeVal).subtype_mk _)
    have he := TotallyPathDisconnectedSpace.eq_of_joined _ _
      ((show JoinedIn (γ ⁻¹' range (edge i)) t u from hu).joined_subtype.map hf)
    exact (congrArg Subtype.val (e.symm.injective he)).symm.trans ht
  have hall := IsClopen.eq_univ ⟨isClosed_singleton.preimage hc, hopen⟩ ⟨s, rfl⟩
  have h0 : γ 0 = γ s := (hall ▸ mem_univ (0 : unitInterval) : (0 : unitInterval) ∈ γ ⁻¹' {γ s})
  have h1 : γ 1 = γ s := (hall ▸ mem_univ (1 : unitInterval) : (1 : unitInterval) ∈ γ ⁻¹' {γ s})
  exact h0.trans h1.symm

theorem totallyPathDisconnectedSpace [T2Space (MetricGraph R p q)] [TotallyDisconnectedSpace X]
    [TotallyPathDisconnectedSpace K] : TotallyPathDisconnectedSpace (MetricGraph R p q) := by
  constructor
  rintro a b ⟨γ⟩
  by_cases h : ∃ i s, γ s ∈ range (edge i)
  · obtain ⟨i, s, hs⟩ := h
    simpa only [Path.source, Path.target] using path_edge γ.continuous hs
  have hv : range γ ⊆ range v := by
    rintro _ ⟨s, rfl⟩
    rcases (univ_eq ▸ mem_univ (γ s) : γ s ∈ range v ∪ ⋃ i, range (edge i)) with h' | h'
    · exact h'
    · exact (h ⟨_, s, (mem_iUnion.mp h').choose_spec⟩).elim
  exact subsingleton_of_vertices (isPreconnected_range γ.continuous) hv
    ⟨0, γ.source⟩ ⟨1, γ.target⟩

end MetricGraph

end TopologyByExample
