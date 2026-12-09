/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCover
public import Mathlib.Analysis.Convex.StdSimplex
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Basic.Finite.Sum

/-!
# Geometric realizations of finite graphs

For a finite simple graph `G` on `V`, the geometric realization `realization G` is the subset of
`V → ℝ` (with the sup metric) consisting of the probability vectors supported on a vertex or on an
edge of `G`: the union of the vertex points `Pi.single v 1` and of the closed segments joining the
two vertex points of each edge. It is a compact metric space (`Realization G`), path connected
when `G` is connected, and nontrivial when `G` has an edge.

A map of vertices `φ : V → W` sending each edge of `G` to a vertex or an edge of `H` induces a
continuous map `simplicialMap φ hφ` between the realizations, by adding up coordinates along the
fibres of `φ`. It sends vertex points to vertex points, is functorial, and is surjective when `φ`
is surjective and every edge of `H` is the image of an edge of `G`.

The main result, `hasTreeCovers_realization`, says that the realization of a finite tree has tree
covers refining every finite open cover. By a Lebesgue number argument
(`hasTreeCovers_of_forall_ball`) it suffices to find tree covers by arbitrarily small sets. These
are the subdivision covers: each edge is cut into `K + 1` equal parts, each vertex gets the open
star of radius `1 / (K + 1)` around it, and each of the `K` interior subdivision points of an edge
gets the open interval of radius `1 / (K + 1)` around it on that edge. The nerve of this cover is
the tree obtained from `G` by subdividing each edge `K` times (`isTreeCover_cover`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Finset Function

namespace TopologyByExample.TreeLike

variable {V : Type*}

section Basic

variable [Fintype V]

/-- The geometric realization of a finite graph `G`: the points `x : V → ℝ` with nonnegative
coordinates summing to `1`, supported on a vertex or on an edge of `G`. -/
def realization (G : SimpleGraph V) : Set (V → ℝ) :=
  {x | (∀ v, 0 ≤ x v) ∧ ∑ v, x v = 1 ∧
    ∃ a b, (a = b ∨ G.Adj a b) ∧ ∀ u, u ≠ a → u ≠ b → x u = 0}

/-- The geometric realization of a finite graph, as a (compact) metric space. -/
abbrev Realization (G : SimpleGraph V) : Type _ := realization G

variable {G : SimpleGraph V}

/-- Membership in the realization, coordinatewise. -/
theorem mem_realization {x : V → ℝ} :
    x ∈ realization G ↔ (∀ v, 0 ≤ x v) ∧ ∑ v, x v = 1 ∧
      ∃ a b, (a = b ∨ G.Adj a b) ∧ ∀ u, u ≠ a → u ≠ b → x u = 0 :=
  Iff.rfl

/-- The coordinates of a point of the realization are nonnegative. -/
theorem nonneg_of_mem_realization {x : V → ℝ} (hx : x ∈ realization G) (v : V) : 0 ≤ x v :=
  hx.1 v

/-- The coordinates of a point of the realization sum to `1`. -/
theorem sum_eq_one_of_mem_realization {x : V → ℝ} (hx : x ∈ realization G) : ∑ v, x v = 1 :=
  hx.2.1

/-- A coordinate of a point of the realization is at most `1`. -/
theorem le_one_of_mem_realization {x : V → ℝ} (hx : x ∈ realization G) (v : V) : x v ≤ 1 := by
  rw [← sum_eq_one_of_mem_realization hx]
  exact Finset.single_le_sum (fun u _ ↦ hx.1 u) (Finset.mem_univ v)

/-- Two distinct coordinates of a point of the realization add up to at most `1`. -/
theorem add_le_one_of_mem_realization {x : V → ℝ} (hx : x ∈ realization G) {u v : V}
    (huv : u ≠ v) : x u + x v ≤ 1 := by
  classical
  rw [← sum_eq_one_of_mem_realization hx, ← Finset.sum_pair huv]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun w _ _ ↦ hx.1 w)

/-- The realization is a closed subset of `V → ℝ`. -/
theorem isClosed_realization : IsClosed (realization G) := by
  have h : realization G = {x : V → ℝ | ∀ v, 0 ≤ x v} ∩ {x | ∑ v, x v = 1} ∩
      ⋃ p : {p : V × V // p.1 = p.2 ∨ G.Adj p.1 p.2},
        {x : V → ℝ | ∀ u, u ≠ p.val.1 → u ≠ p.val.2 → x u = 0} := by
    ext x
    simp only [mem_realization, mem_inter_iff, mem_iUnion, mem_ofPred_eq, Subtype.exists,
      Prod.exists, exists_prop, and_assoc]
  rw [h]
  refine IsClosed.inter (IsClosed.inter ?_ ?_) (isClosed_iUnion_of_finite fun p ↦ ?_)
  · simp only [ofPred_forall]
    exact isClosed_iInter fun v ↦ isClosed_le continuous_const (continuous_apply v)
  · exact isClosed_eq (continuous_finsetSum _ fun v _ ↦ continuous_apply v) continuous_const
  · simp only [ofPred_forall]
    exact isClosed_iInter fun u ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply u) continuous_const

/-- The realization is a compact subset of `V → ℝ`. -/
theorem isCompact_realization : IsCompact (realization G) :=
  (isCompact_univ_pi fun _ ↦ isCompact_Icc).of_isClosed_subset isClosed_realization
    fun _ hx v _ ↦ ⟨hx.1 v, le_one_of_mem_realization hx v⟩

/-- The realization of a finite graph is compact. -/
instance : CompactSpace (Realization G) :=
  isCompact_iff_compactSpace.mp isCompact_realization

end Basic

section SegPoint

variable [DecidableEq V]

/-- The point at parameter `t` of the segment from the vertex point of `a` to that of `b`. -/
def segPoint (a b : V) (t : ℝ) : V → ℝ :=
  (1 - t) • Pi.single a 1 + t • Pi.single b 1

/-- The coordinates of `segPoint a b t`. -/
theorem segPoint_apply (a b : V) (t : ℝ) (u : V) :
    segPoint a b t u = (1 - t) * (Pi.single a 1 : V → ℝ) u + t * (Pi.single b 1 : V → ℝ) u := by
  simp [segPoint]

/-- The coordinate of `segPoint a b t` at `a` is `1 - t`. -/
theorem segPoint_apply_left {a b : V} (hab : a ≠ b) (t : ℝ) : segPoint a b t a = 1 - t := by
  simp [segPoint_apply, hab]

/-- The coordinate of `segPoint a b t` at `b` is `t`. -/
theorem segPoint_apply_right {a b : V} (hab : a ≠ b) (t : ℝ) : segPoint a b t b = t := by
  simp [segPoint_apply, hab.symm]

/-- The coordinates of `segPoint a b t` away from `a` and `b` vanish. -/
theorem segPoint_apply_of_ne {a b u : V} (hua : u ≠ a) (hub : u ≠ b) (t : ℝ) :
    segPoint a b t u = 0 := by
  simp [segPoint_apply, hua, hub]

/-- The segment point at parameter `0` is the vertex point of `a`. -/
theorem segPoint_zero (a b : V) : segPoint a b 0 = Pi.single a 1 := by
  simp [segPoint]

/-- The segment point at parameter `1` is the vertex point of `b`. -/
theorem segPoint_one (a b : V) : segPoint a b 1 = Pi.single b 1 := by
  simp [segPoint]

end SegPoint

section Points

variable [Fintype V] [DecidableEq V] {G : SimpleGraph V}

/-- The vertex point `Pi.single v 1` lies in the realization. -/
theorem single_mem_realization (v : V) : (Pi.single v 1 : V → ℝ) ∈ realization G := by
  refine ⟨fun u ↦ ?_, Fintype.sum_pi_single' v (1 : ℝ), v, v, Or.inl rfl, fun u hu _ ↦ ?_⟩
  · rw [Pi.single_apply]; split_ifs <;> norm_num
  · simp [hu]

/-- A point of a closed edge segment lies in the realization. -/
theorem segPoint_mem_realization {a b : V} (hab : G.Adj a b) {t : ℝ} (ht0 : 0 ≤ t)
    (ht1 : t ≤ 1) : segPoint a b t ∈ realization G := by
  refine ⟨fun u ↦ ?_, ?_, a, b, Or.inr hab, fun u hua hub ↦ segPoint_apply_of_ne hua hub t⟩
  · rw [segPoint_apply, Pi.single_apply, Pi.single_apply]
    split_ifs <;> nlinarith
  · simp only [segPoint, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
      ← Finset.mul_sum, Fintype.sum_pi_single']
    ring

/-- The closed segment joining the vertex points of an edge lies in the realization. -/
theorem segment_subset_realization {a b : V} (hab : G.Adj a b) :
    segment ℝ (Pi.single a 1 : V → ℝ) (Pi.single b 1) ⊆ realization G := by
  rintro z ⟨s, t, hs, ht, hst, rfl⟩
  obtain rfl : s = 1 - t := by linarith
  exact segPoint_mem_realization hab ht (by linarith)

/-- The vertex points of adjacent vertices are joined by a path in the realization. -/
theorem joinedIn_single_of_adj {a b : V} (hab : G.Adj a b) :
    JoinedIn (realization G) (Pi.single a 1 : V → ℝ) (Pi.single b 1) :=
  (((convex_segment _ _).isPathConnected ⟨_, left_mem_segment ℝ _ _⟩).joinedIn _
    (left_mem_segment ℝ _ _) _ (right_mem_segment ℝ _ _)).mono (segment_subset_realization hab)

/-- The vertex points of vertices joined by a walk are joined by a path in the realization. -/
theorem joinedIn_single_of_reachable {a b : V} (h : G.Reachable a b) :
    JoinedIn (realization G) (Pi.single a 1 : V → ℝ) (Pi.single b 1) := by
  obtain ⟨w⟩ := h
  induction w with
  | nil => exact JoinedIn.refl (single_mem_realization _)
  | cons hadj _ ih => exact (joinedIn_single_of_adj hadj).trans ih

/-- A point of the realization supported on two distinct vertices is a point of the segment. -/
theorem eq_segPoint_of_support {x : V → ℝ} (hx : x ∈ realization G) {a b : V} (hab : a ≠ b)
    (hsupp : ∀ u, u ≠ a → u ≠ b → x u = 0) : x = segPoint a b (x b) := by
  have hsum : x a + x b = 1 := by
    rw [← sum_eq_one_of_mem_realization hx, Fintype.sum_eq_add a b hab]
    exact fun u ⟨hua, hub⟩ ↦ hsupp u hua hub
  funext u
  by_cases hua : u = a
  · subst hua; rw [segPoint_apply_left hab]; linarith
  by_cases hub : u = b
  · subst hub; rw [segPoint_apply_right hab]
  · rw [segPoint_apply_of_ne hua hub, hsupp u hua hub]

/-- A point of the realization supported on one vertex is that vertex point. -/
theorem eq_single_of_support {x : V → ℝ} (hx : x ∈ realization G) {a : V}
    (hsupp : ∀ u, u ≠ a → x u = 0) : x = Pi.single a 1 := by
  have hxa : x a = 1 := by
    rw [← sum_eq_one_of_mem_realization hx, Fintype.sum_eq_single a hsupp]
  funext u
  by_cases hua : u = a
  · subst hua; simp [hxa]
  · simp [hua, hsupp u hua]

/-- Every point of the realization is a vertex point or lies on a closed edge segment. -/
theorem eq_single_or_segPoint {x : V → ℝ} (hx : x ∈ realization G) :
    (∃ v, x = Pi.single v 1) ∨
      ∃ a b, G.Adj a b ∧ 0 ≤ x b ∧ x b ≤ 1 ∧ x = segPoint a b (x b) := by
  obtain ⟨-, -, a, b, hab, hsupp⟩ := id hx
  rcases hab with rfl | hab
  · exact Or.inl ⟨a, eq_single_of_support hx fun u hu ↦ hsupp u hu hu⟩
  · exact Or.inr ⟨a, b, hab, hx.1 b, le_one_of_mem_realization hx b,
      eq_segPoint_of_support hx hab.ne hsupp⟩

/-- Every point of the realization is joined by a path to some vertex point. -/
theorem exists_joinedIn_single {x : V → ℝ} (hx : x ∈ realization G) :
    ∃ a, JoinedIn (realization G) (Pi.single a 1 : V → ℝ) x := by
  rcases eq_single_or_segPoint hx with ⟨v, rfl⟩ | ⟨a, b, hab, h0, h1, hxe⟩
  · exact ⟨v, JoinedIn.refl hx⟩
  · refine ⟨a, ?_⟩
    set t := x b
    clear_value t
    subst hxe
    have hmem : segPoint a b t ∈ segment ℝ (Pi.single a 1 : V → ℝ) (Pi.single b 1) :=
      ⟨1 - t, t, by linarith, h0, by ring, rfl⟩
    exact (((convex_segment _ _).isPathConnected ⟨_, left_mem_segment ℝ _ _⟩).joinedIn _
      (left_mem_segment ℝ _ _) _ hmem).mono (segment_subset_realization hab)

/-- The vertex point of `v` in the realization. -/
def vertex (G : SimpleGraph V) (v : V) : Realization G :=
  ⟨Pi.single v 1, single_mem_realization v⟩

/-- The underlying point of `vertex G v`. -/
@[simp]
theorem coe_vertex (v : V) : (vertex G v : V → ℝ) = Pi.single v 1 :=
  rfl

/-- Distinct vertices have distinct vertex points. -/
theorem vertex_injective : Injective (vertex G) := by
  intro a b h
  have h' := congrFun (congrArg Subtype.val h) a
  by_contra hab
  simp [vertex, Ne.symm hab] at h'

end Points

section Topology

variable [Fintype V] {G : SimpleGraph V}

/-- The realization of a connected graph is path connected. -/
theorem isPathConnected_realization (hG : G.Connected) : IsPathConnected (realization G) := by
  classical
  obtain ⟨v⟩ := hG.nonempty
  refine isPathConnected_iff.mpr ⟨⟨_, single_mem_realization v⟩, fun x hx y hy ↦ ?_⟩
  obtain ⟨a, ha⟩ := exists_joinedIn_single hx
  obtain ⟨b, hb⟩ := exists_joinedIn_single hy
  exact ha.symm.trans ((joinedIn_single_of_reachable (hG.preconnected a b)).trans hb)

/-- The realization of a graph on a nonempty vertex type is nonempty. -/
instance [Nonempty V] : Nonempty (Realization G) := by
  classical
  exact ⟨vertex G (Classical.arbitrary V)⟩

/-- The realization of a connected graph is a connected space. -/
theorem connectedSpace_realization (hG : G.Connected) : ConnectedSpace (Realization G) :=
  haveI := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_realization hG)
  inferInstance

/-- The realization of a graph with an edge has two distinct points. -/
theorem nontrivial_realization {a b : V} (hab : G.Adj a b) : Nontrivial (Realization G) := by
  classical
  exact ⟨⟨vertex G a, vertex G b, fun h ↦ hab.ne (vertex_injective h)⟩⟩

end Topology

section Simplicial

variable [Fintype V] {G : SimpleGraph V} {W : Type*} [DecidableEq W] {H : SimpleGraph W}

/-- The pushforward of coordinates along a map of vertices: the coordinate at `w` is the sum of
the coordinates over the fibre of `w`. -/
def pushforward (φ : V → W) (x : V → ℝ) : W → ℝ :=
  fun w ↦ ∑ v ∈ univ.filter (φ · = w), x v

/-- The coordinates of the pushforward. -/
theorem pushforward_apply (φ : V → W) (x : V → ℝ) (w : W) :
    pushforward φ x w = ∑ v ∈ univ.filter (φ · = w), x v :=
  rfl

/-- The pushforward is additive. -/
theorem pushforward_add (φ : V → W) (x y : V → ℝ) :
    pushforward φ (x + y) = pushforward φ x + pushforward φ y := by
  funext w
  simp [pushforward_apply, Finset.sum_add_distrib]

/-- The pushforward is homogeneous. -/
theorem pushforward_smul (φ : V → W) (c : ℝ) (x : V → ℝ) :
    pushforward φ (c • x) = c • pushforward φ x := by
  funext w
  simp [pushforward_apply, Finset.mul_sum]

/-- The pushforward of a vertex point is the vertex point of the image. -/
theorem pushforward_single [DecidableEq V] (φ : V → W) (v : V) :
    pushforward φ (Pi.single v 1) = Pi.single (φ v) 1 := by
  funext w
  rw [pushforward_apply, Finset.sum_pi_single', Pi.single_apply]
  simp [eq_comm]

/-- The pushforward of a segment point is the segment point of the images. -/
theorem pushforward_segPoint [DecidableEq V] (φ : V → W) (a b : V) (t : ℝ) :
    pushforward φ (segPoint a b t) = segPoint (φ a) (φ b) t := by
  simp only [segPoint, pushforward_add, pushforward_smul, pushforward_single]

/-- Pushforwards compose. -/
theorem pushforward_pushforward [Fintype W] {U : Type*} [DecidableEq U] (φ : V → W)
    (ψ : W → U) (x : V → ℝ) : pushforward ψ (pushforward φ x) = pushforward (ψ ∘ φ) x := by
  funext u
  simp only [pushforward_apply, comp_apply]
  rw [← Finset.sum_fiberwise_of_maps_to (s := univ.filter fun v ↦ ψ (φ v) = u)
    (t := univ.filter fun w ↦ ψ w = u) (g := φ) (fun v hv ↦ by simpa using hv)]
  refine Finset.sum_congr rfl fun w hw ↦ ?_
  rw [Finset.filter_filter]
  refine Finset.sum_congr (Finset.filter_congr fun v _ ↦ ?_) fun _ _ ↦ rfl
  have hw' : ψ w = u := (Finset.mem_filter.mp hw).2
  constructor
  · intro h; exact ⟨h ▸ hw', h⟩
  · intro h; exact h.2

/-- The pushforward is continuous. -/
theorem continuous_pushforward (φ : V → W) : Continuous (pushforward φ) :=
  continuous_pi fun _ ↦ continuous_finsetSum _ fun v _ ↦ continuous_apply v

/-- The pushforward along a map sending edges to vertices or edges preserves the realization. -/
theorem pushforward_mem_realization [Fintype W] {φ : V → W}
    (hφ : ∀ a b, G.Adj a b → φ a = φ b ∨ H.Adj (φ a) (φ b)) {x : V → ℝ}
    (hx : x ∈ realization G) : pushforward φ x ∈ realization H := by
  obtain ⟨hnn, hsum, a, b, hab, hsupp⟩ := hx
  refine ⟨fun w ↦ Finset.sum_nonneg fun v _ ↦ hnn v, ?_, φ a, φ b, ?_, fun w hwa hwb ↦ ?_⟩
  · rw [← hsum]
    exact Finset.sum_fiberwise _ φ x
  · rcases hab with rfl | hab
    · exact Or.inl rfl
    · exact hφ a b hab
  · refine Finset.sum_eq_zero fun v hv ↦ hsupp v ?_ ?_
    · rintro rfl; exact hwa (Finset.mem_filter.mp hv).2.symm
    · rintro rfl; exact hwb (Finset.mem_filter.mp hv).2.symm

/-- The composite of two maps sending edges to vertices or edges again does so. -/
theorem comp_adj {V W U : Type*} {G : SimpleGraph V} {H : SimpleGraph W} {K : SimpleGraph U}
    {φ : V → W} {ψ : W → U}
    (hψ : ∀ a b, H.Adj a b → ψ a = ψ b ∨ K.Adj (ψ a) (ψ b))
    (hφ : ∀ a b, G.Adj a b → φ a = φ b ∨ H.Adj (φ a) (φ b)) :
    ∀ a b, G.Adj a b → (ψ ∘ φ) a = (ψ ∘ φ) b ∨ K.Adj ((ψ ∘ φ) a) ((ψ ∘ φ) b) := by
  intro a b hab
  rcases hφ a b hab with h | h
  · exact Or.inl (by simp [h])
  · exact hψ _ _ h

variable [Fintype W]

/-- The continuous map of realizations induced by a map of vertices sending each edge to a vertex
or an edge. -/
def simplicialMap (φ : V → W) (hφ : ∀ a b, G.Adj a b → φ a = φ b ∨ H.Adj (φ a) (φ b)) :
    C(Realization G, Realization H) where
  toFun x := ⟨pushforward φ x, pushforward_mem_realization hφ x.property⟩
  continuous_toFun :=
    ((continuous_pushforward φ).comp continuous_subtypeVal).subtype_mk _

variable {φ : V → W} {hφ : ∀ a b, G.Adj a b → φ a = φ b ∨ H.Adj (φ a) (φ b)}

/-- The underlying point of the image under a simplicial map. -/
@[simp]
theorem coe_simplicialMap_apply (x : Realization G) :
    (simplicialMap φ hφ x : W → ℝ) = pushforward φ x :=
  rfl

/-- A simplicial map sends the vertex point of `v` to the vertex point of `φ v`. -/
@[simp]
theorem simplicialMap_vertex [DecidableEq V] (v : V) :
    simplicialMap φ hφ (vertex G v) = vertex H (φ v) :=
  Subtype.ext (pushforward_single φ v)

/-- Simplicial maps compose. -/
theorem simplicialMap_comp {U : Type*} [Fintype U] [DecidableEq U] {K : SimpleGraph U}
    {ψ : W → U} (hψ : ∀ a b, H.Adj a b → ψ a = ψ b ∨ K.Adj (ψ a) (ψ b)) :
    (simplicialMap ψ hψ).comp (simplicialMap φ hφ) = simplicialMap (ψ ∘ φ) (comp_adj hψ hφ) := by
  ext x : 1
  exact Subtype.ext (pushforward_pushforward φ ψ x)

/-- A simplicial map is surjective when the vertex map is surjective and every edge of the target
is the image of an edge of the source. -/
theorem simplicialMap_surjective (hs : Surjective φ)
    (he : ∀ c d, H.Adj c d → ∃ a b, G.Adj a b ∧ φ a = c ∧ φ b = d) :
    Surjective (simplicialMap φ hφ) := by
  classical
  rintro ⟨y, hy⟩
  rcases eq_single_or_segPoint hy with ⟨w, rfl⟩ | ⟨c, d, hcd, h0, h1, hye⟩
  · obtain ⟨v, rfl⟩ := hs w
    exact ⟨vertex G v, simplicialMap_vertex v⟩
  · obtain ⟨a, b, hab, rfl, rfl⟩ := he c d hcd
    refine ⟨⟨segPoint a b (y (φ b)), segPoint_mem_realization hab h0 h1⟩, Subtype.ext ?_⟩
    rw [coe_simplicialMap_apply, pushforward_segPoint, ← hye]

end Simplicial

/-- A compact metric space has tree covers refining its finite open covers as soon as it has tree
covers by sets of arbitrarily small size. -/
theorem hasTreeCovers_of_forall_ball {Y : Type*} [PseudoMetricSpace Y] [CompactSpace Y]
    (h : ∀ ε > 0, ∃ (n : ℕ) (S : SimpleGraph (Fin n)) (U : Fin n → Set Y),
      IsTreeCover S U ∧ ∀ j, ∃ y, U j ⊆ Metric.ball y ε) :
    HasTreeCovers Y := by
  intro k W hWo hWc
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hWo (by rw [hWc])
  obtain ⟨n, S, U, hT, hsmall⟩ := h δ hδ
  refine ⟨Fin n, inferInstance, S, U, hT, fun j ↦ ?_⟩
  obtain ⟨y, hy⟩ := hsmall j
  obtain ⟨i, hi⟩ := hball y (mem_univ y)
  exact ⟨i, hy.trans hi⟩

/-- Exchanging the endpoints of a segment reverses its parameter. -/
theorem segPoint_comm [DecidableEq V] (a b : V) (t : ℝ) :
    segPoint a b t = segPoint b a (1 - t) := by
  simp only [segPoint, sub_sub_cancel]
  exact add_comm _ _

/-- A positive coordinate of a vertex point is at that vertex. -/
theorem eq_of_single_pos [DecidableEq V] {v u : V}
    (h : 0 < (Pi.single v 1 : V → ℝ) u) : u = v := by
  by_contra huv
  rw [Pi.single_eq_of_ne huv] at h
  exact lt_irrefl _ h

/-- A positive coordinate of a segment point is at one of its endpoints. -/
theorem eq_or_eq_of_segPoint_pos [DecidableEq V] {a b u : V} {t : ℝ}
    (h : 0 < segPoint a b t u) : u = a ∨ u = b := by
  by_contra hu
  push Not at hu
  rw [segPoint_apply_of_ne hu.1 hu.2] at h
  exact lt_irrefl _ h

section TreeCovers

variable [LinearOrder V] (G : SimpleGraph V)

/-- An edge of `G`, with its endpoints listed in increasing order. -/
@[ext]
structure OEdge where
  /-- The smaller endpoint. -/
  src : V
  /-- The larger endpoint. -/
  tgt : V
  /-- The endpoints are adjacent. -/
  adj : G.Adj src tgt
  /-- The endpoints are listed in increasing order. -/
  lt : src < tgt

/-- A finite graph has finitely many ordered edges. -/
instance [Finite V] : Finite (OEdge G) :=
  Finite.of_injective (fun e : OEdge G ↦ (e.src, e.tgt)) fun e f h ↦ by
    simp only [Prod.mk.injEq] at h
    exact OEdge.ext h.1 h.2

/-- Ordered edges are equal when their endpoints are. -/
instance : DecidableEq (OEdge G) := fun e f ↦
  decidable_of_iff (e.src = f.src ∧ e.tgt = f.tgt)
    ⟨fun h ↦ OEdge.ext h.1 h.2, fun h ↦ h ▸ ⟨rfl, rfl⟩⟩

/-- The ordered edges are as many as the edges. -/
theorem card_oedge : Nat.card (OEdge G) = Nat.card G.edgeSet := by
  refine Nat.card_congr (Equiv.ofBijective (fun e ↦ ⟨s(e.src, e.tgt), e.adj⟩) ⟨?_, ?_⟩)
  · intro e f h
    rcases Sym2.eq_iff.mp (congrArg Subtype.val h) with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact OEdge.ext h1 h2
    · exact absurd (e.lt.trans (h2 ▸ h1 ▸ f.lt)) (lt_irrefl _)
  · rintro ⟨s, hs⟩
    induction s using Sym2.ind with
    | _ a b =>
      have hab : G.Adj a b := hs
      rcases lt_or_gt_of_ne hab.ne with h | h
      · exact ⟨⟨a, b, hab, h⟩, rfl⟩
      · exact ⟨⟨b, a, hab.symm, h⟩, Subtype.ext Sym2.eq_swap⟩

variable {G}

/-- Two edges are equal when both endpoints of the second are among those of the first. -/
theorem OEdge.eq_of_mem {e f : OEdge G} (h1 : f.src = e.src ∨ f.src = e.tgt)
    (h2 : f.tgt = e.src ∨ f.tgt = e.tgt) : f = e := by
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact absurd (h1.trans h2.symm) f.lt.ne
  · exact OEdge.ext h1 h2
  · exact absurd (h2 ▸ h1 ▸ f.lt) (not_lt.mpr e.lt.le)
  · exact absurd (h1.trans h2.symm) f.lt.ne

variable (G) (K : ℕ)

/-- The index set of the subdivision cover: the vertices of `G`, and `K` pieces on each edge. -/
abbrev CoverIndex : Type _ := V ⊕ (OEdge G × Fin K)

variable {G}

/-- The `m`-th node (`0 ≤ m ≤ K + 1`) of the subdivided edge `e`: its smaller endpoint, then the
`K` pieces of `e` in order, then its larger endpoint. -/
def node (e : OEdge G) (m : ℕ) : CoverIndex G K :=
  if h0 : m = 0 then .inl e.src else if h : m ≤ K then .inr (e, ⟨m - 1, by omega⟩) else .inl e.tgt

variable {K}

/-- The first node of a subdivided edge is its smaller endpoint. -/
theorem node_zero (e : OEdge G) : node K e 0 = .inl e.src := by
  simp [node]

/-- The interior nodes of a subdivided edge are its pieces. -/
theorem node_succ (e : OEdge G) (i : Fin K) : node K e (i + 1) = .inr (e, i) := by
  simp [node, Nat.succ_le_of_lt i.isLt]

/-- The interior nodes of a subdivided edge are its pieces (natural-number index). -/
theorem node_succ' (e : OEdge G) {i : ℕ} (hi : i < K) : node K e (i + 1) = .inr (e, ⟨i, hi⟩) :=
  node_succ e ⟨i, hi⟩

/-- The last node of a subdivided edge is its larger endpoint. -/
theorem node_last (e : OEdge G) : node K e (K + 1) = .inl e.tgt := by
  simp [node]

/-- A node index is the first, an interior, or the last index. -/
theorem node_index_cases {m : ℕ} (hm : m ≤ K + 1) :
    m = 0 ∨ (∃ i : Fin K, m = i + 1) ∨ m = K + 1 := by
  rcases Nat.eq_zero_or_pos m with h | h
  · exact Or.inl h
  · by_cases h' : m ≤ K
    · exact Or.inr (Or.inl ⟨⟨m - 1, by omega⟩, by simp only; omega⟩)
    · exact Or.inr (Or.inr (by omega))

variable (K)

/-- The nerve of the subdivision cover: consecutive nodes of each subdivided edge. -/
def nerve : SimpleGraph (CoverIndex G K) :=
  SimpleGraph.fromRel fun z w ↦ ∃ e m, m ≤ K ∧ z = node K e m ∧ w = node K e (m + 1)

variable {K}

/-- Adjacency in the nerve: distinct consecutive nodes of a subdivided edge. -/
theorem nerve_adj {z w : CoverIndex G K} : (nerve K).Adj z w ↔ z ≠ w ∧
    ((∃ e m, m ≤ K ∧ z = node K e m ∧ w = node K e (m + 1)) ∨
      ∃ e m, m ≤ K ∧ w = node K e m ∧ z = node K e (m + 1)) :=
  SimpleGraph.fromRel_adj _ _ _

/-- Consecutive nodes of a subdivided edge are distinct. -/
theorem node_ne_succ (hK : 1 ≤ K) (e : OEdge G) {m : ℕ} (hm : m ≤ K) :
    node K e m ≠ node K e (m + 1) := by
  rcases node_index_cases (by omega : m ≤ K + 1) with rfl | ⟨i, rfl⟩ | rfl
  · rw [node_zero, node_succ' e hK]; simp
  · rw [node_succ]
    by_cases hi : (i : ℕ) + 1 < K
    · rw [node_succ' e hi]; simp [Fin.ext_iff]
    · rw [show (i : ℕ) + 1 + 1 = K + 1 by omega, node_last]; simp
  · omega

/-- Consecutive nodes of a subdivided edge are adjacent in the nerve. -/
theorem nerve_adj_node (hK : 1 ≤ K) (e : OEdge G) {m : ℕ} (hm : m ≤ K) :
    (nerve K).Adj (node K e m) (node K e (m + 1)) :=
  nerve_adj.mpr ⟨node_ne_succ hK e hm, Or.inl ⟨e, m, hm, rfl, rfl⟩⟩

/-- Every node of a subdivided edge is reachable from its first node. -/
theorem nerve_reachable_node (hK : 1 ≤ K) (e : OEdge G) {m : ℕ} (hm : m ≤ K + 1) :
    (nerve K).Reachable (node K e 0) (node K e m) := by
  induction m with
  | zero => rfl
  | succ m ih => exact (ih (by omega)).trans (nerve_adj_node hK e (by omega)).reachable

/-- Adjacent vertices of `G` are joined in the nerve. -/
theorem nerve_reachable_of_adj (hK : 1 ≤ K) {a b : V} (hab : G.Adj a b) :
    (nerve K).Reachable (.inl a : CoverIndex G K) (.inl b) := by
  rcases lt_or_gt_of_ne hab.ne with h | h
  · have := nerve_reachable_node hK ⟨a, b, hab, h⟩ (le_refl (K + 1))
    rwa [node_zero, node_last] at this
  · have := nerve_reachable_node hK ⟨b, a, hab.symm, h⟩ (le_refl (K + 1))
    rw [node_zero, node_last] at this
    exact this.symm

/-- Vertices joined by a walk in `G` are joined in the nerve. -/
theorem nerve_reachable_of_reachable (hK : 1 ≤ K) {a b : V} (h : G.Reachable a b) :
    (nerve K).Reachable (.inl a : CoverIndex G K) (.inl b) := by
  obtain ⟨w⟩ := h
  induction w with
  | nil => rfl
  | cons hadj _ ih => exact (nerve_reachable_of_adj hK hadj).trans ih

/-- The nerve of the subdivision cover of a connected graph is connected. -/
theorem nerve_connected (hG : G.Connected) (hK : 1 ≤ K) :
    (nerve K : SimpleGraph (CoverIndex G K)).Connected := by
  obtain ⟨v⟩ := hG.nonempty
  refine (SimpleGraph.connected_iff_exists_forall_reachable _).mpr ⟨.inl v, fun z ↦ ?_⟩
  rcases z with w | ⟨e, i⟩
  · exact nerve_reachable_of_reachable hK (hG.preconnected v w)
  · have := nerve_reachable_node hK e (m := i + 1) (by omega)
    rw [node_zero, node_succ] at this
    exact (nerve_reachable_of_reachable hK (hG.preconnected v e.src)).trans this

variable (K)

/-- A code recovering, from the two ends of an edge of the nerve, the subdivided edge and the
position of the edge on it. -/
def edgeCode : CoverIndex G K → CoverIndex G K → Option (OEdge G × ℕ)
  | .inl _, .inl _ => none
  | .inl v, .inr (e, _) => some (e, if v = e.src then 0 else K)
  | .inr (e, _), .inl v => some (e, if v = e.src then 0 else K)
  | .inr (e, i), .inr (f, j) => if e = f then some (e, min (i : ℕ) j + 1) else none

variable {K}

/-- The edge code is symmetric. -/
theorem edgeCode_comm (z w : CoverIndex G K) : edgeCode K z w = edgeCode K w z := by
  rcases z with v | ⟨e, i⟩ <;> rcases w with u | ⟨f, j⟩
  · rfl
  · rfl
  · rfl
  · by_cases h : e = f
    · subst h; simp [edgeCode, min_comm]
    · simp [edgeCode, h, Ne.symm h]

/-- The edge code recovers a subdivided edge and a position on it. -/
theorem edgeCode_node (hK : 1 ≤ K) (e : OEdge G) {m : ℕ} (hm : m ≤ K) :
    edgeCode K (node K e m) (node K e (m + 1)) = some (e, m) := by
  rcases node_index_cases (by omega : m ≤ K + 1) with rfl | ⟨i, rfl⟩ | rfl
  · rw [node_zero, node_succ' e hK]; simp [edgeCode]
  · rw [node_succ]
    by_cases hi : (i : ℕ) + 1 < K
    · rw [node_succ' e hi]; simp [edgeCode]
    · rw [show (i : ℕ) + 1 + 1 = K + 1 by omega, node_last]
      simp [edgeCode, e.lt.ne', show (i : ℕ) + 1 = K by omega]
  · omega

/-- The edges of the nerve, indexed by a subdivided edge and a position on it. -/
def nerveEdge (hK : 1 ≤ K) (p : OEdge G × Fin (K + 1)) :
    (nerve K : SimpleGraph (CoverIndex G K)).edgeSet :=
  ⟨s(node K p.1 p.2, node K p.1 (p.2 + 1)), nerve_adj_node hK p.1 (Nat.lt_succ_iff.mp p.2.isLt)⟩

/-- The indexing of the edges of the nerve is a bijection. -/
theorem nerveEdge_bijective (hK : 1 ≤ K) : Bijective (nerveEdge (G := G) hK) := by
  constructor
  · rintro ⟨e, m⟩ ⟨f, n⟩ h
    have hc1 := edgeCode_node hK e (Nat.lt_succ_iff.mp m.isLt)
    have hc2 := edgeCode_node hK f (Nat.lt_succ_iff.mp n.isLt)
    rcases Sym2.eq_iff.mp (congrArg Subtype.val h) with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [h1, h2, hc2] at hc1
      simp only [Option.some.injEq, Prod.mk.injEq] at hc1
      exact Prod.ext hc1.1.symm (Fin.ext hc1.2.symm)
    · rw [h1, h2, edgeCode_comm, hc2] at hc1
      simp only [Option.some.injEq, Prod.mk.injEq] at hc1
      exact Prod.ext hc1.1.symm (Fin.ext hc1.2.symm)
  · rintro ⟨s, hs⟩
    induction s using Sym2.ind with
    | _ z w =>
      obtain ⟨-, ⟨e, m, hm, rfl, rfl⟩ | ⟨e, m, hm, rfl, rfl⟩⟩ := nerve_adj.mp hs
      · exact ⟨(e, ⟨m, by omega⟩), rfl⟩
      · exact ⟨(e, ⟨m, by omega⟩), Subtype.ext Sym2.eq_swap⟩

/-- The nerve of the subdivision cover of a tree is a tree. -/
theorem isTree_nerve [Finite V] (hG : G.IsTree) (hK : 1 ≤ K) :
    (nerve K : SimpleGraph (CoverIndex G K)).IsTree := by
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨nerve_connected hG.connected hK, ?_⟩
  have hE := hG.ncard_edgeSet_add_one
  rw [← Nat.card_coe_set_eq, ← card_oedge] at hE
  rw [← Nat.card_congr (Equiv.ofBijective _ (nerveEdge_bijective hK)), Nat.card_prod,
    Nat.card_sum, Nat.card_prod, Nat.card_fin, Nat.card_fin, ← hE]
  ring

variable (K)

/-- The members of the subdivision cover, as subsets of `V → ℝ`: for a vertex `v`, the points
whose `v`-coordinate exceeds `K / (K + 1)`; for the `i`-th piece of an edge `e`, the points
positive at both ends of `e` whose coordinate at the larger end is within `1 / (K + 1)` of
`(i + 1) / (K + 1)`. -/
def coverSet : CoverIndex G K → Set (V → ℝ)
  | .inl v => {x | (K : ℝ) < (K + 1) * x v}
  | .inr (e, i) => {x | 0 < x e.src ∧ 0 < x e.tgt ∧ |(K + 1 : ℝ) * x e.tgt - ((i : ℕ) + 1)| < 1}

variable {K}

/-- The members of the subdivision cover are open. -/
theorem isOpen_coverSet (z : CoverIndex G K) : IsOpen (coverSet K z) := by
  rcases z with v | ⟨e, i⟩
  · change IsOpen {x : V → ℝ | (K : ℝ) < (K + 1) * x v}
    exact isOpen_lt continuous_const (by fun_prop)
  · change IsOpen {x : V → ℝ | 0 < x e.src ∧ 0 < x e.tgt ∧
      |(K + 1 : ℝ) * x e.tgt - ((i : ℕ) + 1)| < 1}
    exact (isOpen_lt continuous_const (continuous_apply _)).inter
      ((isOpen_lt continuous_const (continuous_apply _)).inter
        (isOpen_lt (((continuous_const.mul (continuous_apply e.tgt)).sub
          continuous_const).abs) continuous_const))

/-- A vertex point lies only in the member of its vertex. -/
theorem single_mem_coverSet_iff (v : V) (z : CoverIndex G K) :
    (Pi.single v 1 : V → ℝ) ∈ coverSet K z ↔ z = .inl v := by
  rcases z with w | ⟨e, i⟩
  · change (K : ℝ) < (K + 1) * (Pi.single v 1 : V → ℝ) w ↔ _
    by_cases h : w = v
    · subst h; simp
    · rw [Pi.single_eq_of_ne h, mul_zero]
      simp only [Sum.inl.injEq, h, iff_false, not_lt]
      exact Nat.cast_nonneg K
  · simp only [reduceCtorEq, iff_false]
    rintro ⟨h1, h2, -⟩
    exact e.lt.ne ((eq_of_single_pos h1).trans (eq_of_single_pos h2).symm)

/-- The members containing an interior point of the segment of `e` at parameter `t` are the nodes
`m` of `e` with `(K + 1) t` within `1` of `m`. -/
theorem segPoint_mem_coverSet_iff (hK : 1 ≤ K) (e : OEdge G) {t : ℝ} (ht0 : 0 < t)
    (ht1 : t < 1) (z : CoverIndex G K) :
    segPoint e.src e.tgt t ∈ coverSet K z ↔
      ∃ m ≤ K + 1, z = node K e m ∧ |(K + 1 : ℝ) * t - m| < 1 := by
  have hne : e.src ≠ e.tgt := e.lt.ne
  have hK' : (1 : ℝ) ≤ K := by exact_mod_cast hK
  have hNt : 0 < (K + 1 : ℝ) * t := by positivity
  have hNt1 : (K + 1 : ℝ) * t < K + 1 := mul_lt_of_lt_one_right (by positivity) ht1
  have hring : (K + 1 : ℝ) * (1 - t) = (K + 1) - (K + 1) * t := by ring
  constructor
  · rcases z with w | ⟨f, i⟩
    · intro hw
      change (K : ℝ) < (K + 1) * segPoint e.src e.tgt t w at hw
      by_cases h1 : w = e.src
      · subst h1
        rw [segPoint_apply_left hne] at hw
        refine ⟨0, by omega, (node_zero e).symm, ?_⟩
        rw [abs_lt]; push_cast; constructor <;> linarith
      by_cases h2 : w = e.tgt
      · subst h2
        rw [segPoint_apply_right hne] at hw
        refine ⟨K + 1, le_refl _, (node_last e).symm, ?_⟩
        rw [abs_lt]; push_cast; constructor <;> linarith
      · rw [segPoint_apply_of_ne h1 h2, mul_zero] at hw
        exact absurd hw (not_lt.mpr (Nat.cast_nonneg K))
    · rintro ⟨h1, h2, h3⟩
      obtain rfl := OEdge.eq_of_mem (eq_or_eq_of_segPoint_pos h1) (eq_or_eq_of_segPoint_pos h2)
      refine ⟨i + 1, by omega, (node_succ f i).symm, ?_⟩
      rw [segPoint_apply_right hne] at h3
      push_cast
      exact h3
  · rintro ⟨m, hm, rfl, habs⟩
    rw [abs_lt] at habs
    rcases node_index_cases hm with rfl | ⟨i, rfl⟩ | rfl
    · rw [node_zero]
      change (K : ℝ) < (K + 1) * segPoint e.src e.tgt t e.src
      rw [segPoint_apply_left hne]
      push_cast at habs
      linarith
    · rw [node_succ]
      push_cast at habs
      refine ⟨?_, ?_, ?_⟩
      · rw [segPoint_apply_left hne]; linarith
      · rw [segPoint_apply_right hne]; linarith
      · rw [segPoint_apply_right hne, abs_lt]; exact habs
    · rw [node_last]
      change (K : ℝ) < (K + 1) * segPoint e.src e.tgt t e.tgt
      rw [segPoint_apply_right hne]
      push_cast at habs
      linarith

/-- `segPoint_mem_coverSet_iff` in terms of the rescaled parameter `s = (K + 1) t`. -/
theorem segPoint_div_mem_coverSet_iff (hK : 1 ≤ K) (e : OEdge G) {s : ℝ} (hs0 : 0 < s)
    (hs1 : s < K + 1) (z : CoverIndex G K) :
    segPoint e.src e.tgt (s / (K + 1)) ∈ coverSet K z ↔
      ∃ m ≤ K + 1, z = node K e m ∧ |s - m| < 1 := by
  have hN : (0 : ℝ) < K + 1 := by positivity
  rw [segPoint_mem_coverSet_iff hK e (div_pos hs0 hN) ((div_lt_one hN).mpr hs1),
    mul_div_cancel₀ s hN.ne']

/-- Two naturals within distance `1` of a common real number differ by less than `2`. -/
theorem lt_add_two_of_abs_sub_lt {s : ℝ} {m n : ℕ} (hm : |s - m| < 1) (hn : |s - n| < 1) :
    m < n + 2 := by
  rw [abs_lt] at hm hn
  have : (m : ℝ) < ((n + 2 : ℕ) : ℝ) := by push_cast; linarith
  exact_mod_cast this

variable [Fintype V]

/-- Every point of the realization is a vertex point or an interior point of the segment of an
ordered edge. -/
theorem eq_single_or_segPoint_oedge {x : V → ℝ} (hx : x ∈ realization G) :
    (∃ v, x = Pi.single v 1) ∨
      ∃ (e : OEdge G) (t : ℝ), 0 < t ∧ t < 1 ∧ x = segPoint e.src e.tgt t := by
  rcases eq_single_or_segPoint hx with h | ⟨a, b, hab, h0, h1, hxe⟩
  · exact Or.inl h
  set t := x b
  clear_value t
  subst hxe
  rcases eq_or_lt_of_le h0 with rfl | h0
  · exact Or.inl ⟨a, segPoint_zero a b⟩
  rcases eq_or_lt_of_le h1 with rfl | h1
  · exact Or.inl ⟨b, segPoint_one a b⟩
  rcases lt_or_gt_of_ne hab.ne with h | h
  · exact Or.inr ⟨⟨a, b, hab, h⟩, t, h0, h1, rfl⟩
  · exact Or.inr ⟨⟨b, a, hab.symm, h⟩, 1 - t, by linarith, by linarith, segPoint_comm a b t⟩

/-- A point of the realization positive at both ends of an ordered edge lies on its segment. -/
theorem eq_segPoint_of_pos {x : V → ℝ} (hx : x ∈ realization G) {e : OEdge G}
    (h1 : 0 < x e.src) (h2 : 0 < x e.tgt) : x = segPoint e.src e.tgt (x e.tgt) := by
  rcases eq_single_or_segPoint_oedge hx with ⟨v, rfl⟩ | ⟨f, t, -, -, rfl⟩
  · exact absurd ((eq_of_single_pos h1).trans (eq_of_single_pos h2).symm) e.lt.ne
  · obtain rfl := OEdge.eq_of_mem (eq_or_eq_of_segPoint_pos h1) (eq_or_eq_of_segPoint_pos h2)
    rw [segPoint_apply_right e.lt.ne]

variable (K)

/-- The subdivision cover of the realization. -/
def cover (z : CoverIndex G K) : Set (Realization G) :=
  Subtype.val ⁻¹' coverSet K z

variable {K}

/-- The members of the subdivision cover are nonempty. -/
theorem nonempty_cover (hK : 1 ≤ K) (z : CoverIndex G K) : (cover K z).Nonempty := by
  rcases z with v | ⟨e, i⟩
  · exact ⟨vertex G v, (single_mem_coverSet_iff (G := G) v _).mpr rfl⟩
  · have hN : (0 : ℝ) < K + 1 := by positivity
    have hi : ((i : ℕ) : ℝ) + 1 < K + 1 := by
      have := i.isLt
      have : ((i : ℕ) : ℝ) < K := by exact_mod_cast this
      linarith
    have hs0 : (0 : ℝ) < (i : ℕ) + 1 := by positivity
    refine ⟨⟨segPoint e.src e.tgt (((i : ℕ) + 1) / (K + 1)),
      segPoint_mem_realization e.adj (div_pos hs0 hN).le ((div_lt_one hN).mpr hi).le⟩, ?_⟩
    refine (segPoint_div_mem_coverSet_iff hK e hs0 hi _).mpr ⟨i + 1, by omega,
      (node_succ e i).symm, ?_⟩
    push_cast
    simp

/-- The subdivision cover covers the realization. -/
theorem iUnion_cover (hK : 1 ≤ K) : ⋃ z, cover (G := G) K z = univ := by
  refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
  rcases eq_single_or_segPoint_oedge x.property with ⟨v, hv⟩ | ⟨e, t, ht0, ht1, hxe⟩
  · refine ⟨.inl v, ?_⟩
    change x.val ∈ coverSet (G := G) K (.inl v)
    rw [hv]
    exact (single_mem_coverSet_iff v _).mpr rfl
  · have hN : 0 ≤ (K + 1 : ℝ) * t := by positivity
    have hlt : (K + 1 : ℝ) * t < K + 1 := mul_lt_of_lt_one_right (by positivity) ht1
    set m := ⌊(K + 1 : ℝ) * t⌋₊
    have hm1 : (m : ℝ) ≤ (K + 1) * t := Nat.floor_le hN
    have hm2 : (K + 1 : ℝ) * t < m + 1 := Nat.lt_floor_add_one _
    have hmK : m ≤ K + 1 := by
      have : (m : ℝ) < ((K + 1 : ℕ) : ℝ) := by push_cast; linarith
      exact_mod_cast this.le
    refine ⟨node K e m, ?_⟩
    change x.val ∈ coverSet (G := G) K (node K e m)
    rw [hxe]
    refine (segPoint_mem_coverSet_iff hK e ht0 ht1 _).mpr ⟨m, hmK, rfl, ?_⟩
    rw [abs_lt]
    constructor <;> linarith

/-- The members of consecutive nodes of a subdivided edge meet. -/
theorem cover_inter_node_nonempty (hK : 1 ≤ K) (e : OEdge G) {m : ℕ} (hm : m ≤ K) :
    (cover K (node K e m) ∩ cover K (node K e (m + 1))).Nonempty := by
  have hN : (0 : ℝ) < K + 1 := by positivity
  have hs0 : (0 : ℝ) < m + 1 / 2 := by positivity
  have hs1 : (m : ℝ) + 1 / 2 < K + 1 := by
    have : (m : ℝ) ≤ K := by exact_mod_cast hm
    linarith
  refine ⟨⟨segPoint e.src e.tgt ((m + 1 / 2) / (K + 1)),
    segPoint_mem_realization e.adj (div_pos hs0 hN).le ((div_lt_one hN).mpr hs1).le⟩, ?_, ?_⟩
  · refine (segPoint_div_mem_coverSet_iff hK e hs0 hs1 _).mpr ⟨m, by omega, rfl, ?_⟩
    rw [abs_lt]; constructor <;> linarith
  · refine (segPoint_div_mem_coverSet_iff hK e hs0 hs1 _).mpr ⟨m + 1, by omega, rfl, ?_⟩
    rw [abs_lt]; push_cast; constructor <;> linarith

/-- The subdivision cover of the realization of a tree is a tree cover with nerve `nerve K`. -/
theorem isTreeCover_cover (hG : G.IsTree) (hK : 1 ≤ K) :
    IsTreeCover (nerve K) (cover (G := G) K) where
  isTree := isTree_nerve hG hK
  isOpen z := continuous_subtypeVal.isOpen_preimage _ (isOpen_coverSet z)
  nonempty := nonempty_cover hK
  iUnion_eq := iUnion_cover hK
  adj_iff z w hzw := by
    constructor
    · intro h
      obtain ⟨-, ⟨e, m, hm, rfl, rfl⟩ | ⟨e, m, hm, rfl, rfl⟩⟩ := nerve_adj.mp h
      · exact cover_inter_node_nonempty hK e hm
      · rw [inter_comm]; exact cover_inter_node_nonempty hK e hm
    · rintro ⟨x, hxz, hxw⟩
      change x.val ∈ coverSet K z at hxz
      change x.val ∈ coverSet K w at hxw
      rcases eq_single_or_segPoint_oedge x.property with ⟨v, hv⟩ | ⟨e, t, ht0, ht1, hxe⟩
      · rw [hv, single_mem_coverSet_iff] at hxz hxw
        exact absurd (hxz.trans hxw.symm) hzw
      · rw [hxe, segPoint_mem_coverSet_iff hK e ht0 ht1] at hxz hxw
        obtain ⟨m, hm, rfl, h1⟩ := hxz
        obtain ⟨n, hn, rfl, h2⟩ := hxw
        have hmn : m ≠ n := by rintro rfl; exact hzw rfl
        have := lt_add_two_of_abs_sub_lt h1 h2
        have := lt_add_two_of_abs_sub_lt h2 h1
        refine nerve_adj.mpr ⟨hzw, ?_⟩
        rcases (by omega : n = m + 1 ∨ m = n + 1) with rfl | rfl
        · exact Or.inl ⟨e, m, by omega, rfl, rfl⟩
        · exact Or.inr ⟨e, n, by omega, rfl, rfl⟩
  inter_inter_eq_empty z₁ z₂ z₃ h12 h23 h13 := by
    refine eq_empty_of_forall_notMem fun x ⟨⟨hx1, hx2⟩, hx3⟩ ↦ ?_
    change x.val ∈ coverSet K _ at hx1 hx2 hx3
    rcases eq_single_or_segPoint_oedge x.property with ⟨v, hv⟩ | ⟨e, t, ht0, ht1, hxe⟩
    · rw [hv, single_mem_coverSet_iff] at hx1 hx2
      exact h12 (hx1.trans hx2.symm)
    · rw [hxe, segPoint_mem_coverSet_iff hK e ht0 ht1] at hx1 hx2 hx3
      obtain ⟨m₁, -, rfl, h1⟩ := hx1
      obtain ⟨m₂, -, rfl, h2⟩ := hx2
      obtain ⟨m₃, -, rfl, h3⟩ := hx3
      have := lt_add_two_of_abs_sub_lt h1 h2
      have := lt_add_two_of_abs_sub_lt h2 h1
      have := lt_add_two_of_abs_sub_lt h1 h3
      have := lt_add_two_of_abs_sub_lt h3 h1
      have := lt_add_two_of_abs_sub_lt h2 h3
      have := lt_add_two_of_abs_sub_lt h3 h2
      have h12' : m₁ ≠ m₂ := by rintro rfl; exact h12 rfl
      have h23' : m₂ ≠ m₃ := by rintro rfl; exact h23 rfl
      have h13' : m₁ ≠ m₃ := by rintro rfl; exact h13 rfl
      omega

/-- Every member of the subdivision cover lies in a ball of radius `1 / (K + 1)`. -/
theorem cover_subset_ball (z : CoverIndex G K) :
    ∃ y : Realization G, cover K z ⊆ Metric.ball y (1 / (K + 1)) := by
  have hN : (0 : ℝ) < K + 1 := by positivity
  rcases z with v | ⟨e, i⟩
  · refine ⟨vertex G v, fun x hx ↦ ?_⟩
    change (K : ℝ) < (K + 1) * x.val v at hx
    have h1 : 1 - x.val v < 1 / (K + 1) := by
      rw [lt_div_iff₀ hN]
      linarith
    rw [Metric.mem_ball, Subtype.dist_eq, dist_pi_lt_iff (by positivity)]
    intro u
    rw [Real.dist_eq, coe_vertex]
    by_cases hu : u = v
    · subst hu
      rw [Pi.single_eq_same, abs_of_nonpos (by linarith [le_one_of_mem_realization x.property u])]
      linarith
    · rw [Pi.single_eq_of_ne hu, sub_zero, abs_of_nonneg (x.property.1 u)]
      linarith [add_le_one_of_mem_realization x.property hu]
  · have hs0 : (0 : ℝ) < (i : ℕ) + 1 := by positivity
    have hi : ((i : ℕ) : ℝ) + 1 < K + 1 := by
      have := i.isLt
      have : ((i : ℕ) : ℝ) < K := by exact_mod_cast this
      linarith
    set t₀ : ℝ := ((i : ℕ) + 1) / (K + 1) with ht₀
    have hNt₀ : (K + 1 : ℝ) * t₀ = (i : ℕ) + 1 := mul_div_cancel₀ _ hN.ne'
    refine ⟨⟨segPoint e.src e.tgt t₀,
      segPoint_mem_realization e.adj (div_pos hs0 hN).le ((div_lt_one hN).mpr hi).le⟩,
      fun x hx ↦ ?_⟩
    obtain ⟨h1, h2, h3⟩ := hx
    have hxe := eq_segPoint_of_pos x.property h1 h2
    set t := x.val e.tgt
    have ht : |t - t₀| < 1 / (K + 1) := by
      rw [lt_div_iff₀ hN]
      have heq : (K + 1 : ℝ) * t - ((i : ℕ) + 1) = (t - t₀) * (K + 1) := by
        linear_combination hNt₀
      rwa [heq, abs_mul, abs_of_pos hN] at h3
    rw [Metric.mem_ball, Subtype.dist_eq, dist_pi_lt_iff (by positivity)]
    intro u
    rw [Real.dist_eq, hxe]
    have hne := e.lt.ne
    by_cases hu1 : u = e.src
    · subst hu1
      simp only [segPoint_apply_left hne]
      rw [show 1 - t - (1 - t₀) = -(t - t₀) by ring, abs_neg]
      exact ht
    by_cases hu2 : u = e.tgt
    · subst hu2
      simpa only [segPoint_apply_right hne] using ht
    · simp only [segPoint_apply_of_ne hu1 hu2, sub_zero, abs_zero]
      positivity

end TreeCovers

/-- The realization of a finite tree has tree covers refining all of its finite open covers. -/
theorem hasTreeCovers_realization [Fintype V]
    {G : SimpleGraph V} (hG : G.IsTree) : HasTreeCovers (Realization G) := by
  let _ : LinearOrder V := LinearOrder.lift' (Fintype.equivFin V) (Fintype.equivFin V).injective
  refine hasTreeCovers_of_forall_ball fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have hK : 1 ≤ n + 1 := by omega
  let e := (Finite.equivFin (CoverIndex G (n + 1))).symm
  refine ⟨_, (nerve (n + 1)).comap e, cover (n + 1) ∘ e,
    (isTreeCover_cover hG hK).comap_equiv e, fun j ↦ ?_⟩
  obtain ⟨y, hy⟩ := cover_subset_ball (e j)
  refine ⟨y, hy.trans (Metric.ball_subset_ball ?_)⟩
  have : 1 / (((n + 1 : ℕ) : ℝ) + 1) ≤ 1 / ((n : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by push_cast; linarith)
  linarith

end TopologyByExample.TreeLike
