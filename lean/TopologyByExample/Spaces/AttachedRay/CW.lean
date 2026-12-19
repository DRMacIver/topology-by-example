/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachedRay.Base
public import TopologyByExample.Spaces.CWThetaProductsStick
import TopologyByExample.Theorems.Consolidated.CWFirstHomology
import TopologyByExample.Theorems.SparseTwin031
import all TopologyByExample.Spaces.CWManifoldBase

/-!
# A CW structure on the ray of copies

Keep every cell of every copy and add one edge between each pair of successive
base vertices. The copies meet no open edge. The union of each copy and the
following closed edge has height in a unit interval. These pieces therefore form
a locally finite cover, so the weak topology follows from that of each copy and
the ordinary topology on the closed edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology Metric

namespace TopologyByExample.AttachedRay

open CWManifolds

variable {K : Type} (b : K)

private noncomputable def spine (s : Ici (0 : ℝ)) : Space b :=
  ⟨(s.val, b), s.property, Or.inl rfl⟩

private noncomputable def edge (n : ℕ) : PartialEquiv (Fin 1 → ℝ) (Space b) :=
  WedgeAt.liftCWMap (iciCell1Map n) (spine b)
    (fun p ↦ ⟨p.val.1, p.property.1⟩) (fun _ ↦ rfl)

private theorem edge_height (n : ℕ) {v : Fin 1 → ℝ} (hv : v ∈ ball 0 1) :
    (edge b n v).val.1 ∈ Ioo (n : ℝ) (n + 1) :=
  (iciCell1Map n).map_source hv

private theorem edge_ne (n m : ℕ) {v : Fin 1 → ℝ} (hv : v ∈ ball 0 1) :
    (edge b n v).val.1 ≠ m := by
  intro h
  have h' := edge_height b n hv
  rw [h, mem_Ioo] at h'
  norm_cast at h'
  omega

private theorem edge_closed (n : ℕ) :
    edge b n '' closedBall 0 1 =
      spine b '' {s : Ici (0 : ℝ) | s.val ∈ Icc (n : ℝ) (n + 1)} := by
  change (spine b ∘ iciCell1Map n) '' closedBall 0 1 = _
  rw [image_comp, iciCell1Map_image_closedBall]
  rfl

variable [TopologicalSpace K]

private theorem edge_endpoints (n : ℕ) (v : Fin 1 → ℝ) (hv : v ∈ sphere 0 1) :
    edge b n v = includeAt b n b ∨ edge b n v = includeAt b (n + 1) b := by
  have habs : |v 0| = 1 := by
    rw [← Real.norm_eq_abs, ← mem_sphere_zero_iff_norm.mp hv]
    refine (norm_le_pi_norm v 0).antisymm ?_
    exact (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
      fun i ↦ le_of_eq (congrArg (fun j ↦ ‖v j‖) (Subsingleton.elim i 0))
  rcases (abs_eq zero_le_one).mp habs with h | h
  · right
    refine Subtype.ext (Prod.ext ?_ rfl)
    change max 0 ((n : ℝ) + (v 0 + 1) / 2) = ((n + 1 : ℕ) : ℝ)
    rw [h, Nat.cast_add, Nat.cast_one, max_eq_right (by positivity)]
    ring
  · left
    refine Subtype.ext (Prod.ext ?_ rfl)
    change max 0 ((n : ℝ) + (v 0 + 1) / 2) = (n : ℝ)
    simp only [h, neg_add_cancel, zero_div, add_zero, max_eq_right (Nat.cast_nonneg n)]

private noncomputable def piece (n : ℕ) : Set (Space b) :=
  range (includeAt b n) ∪ edge b n '' closedBall 0 1

private theorem pieces_cover (p : Space b) : ∃ n, p ∈ piece b n := by
  obtain ⟨⟨t, x⟩, ht, hx⟩ := p
  change 0 ≤ t at ht
  change x = b ∨ ∃ n : ℕ, t = n at hx
  rcases hx with rfl | ⟨n, rfl⟩
  · refine ⟨⌊t⌋₊, Or.inr ?_⟩
    rw [edge_closed]
    exact ⟨⟨t, ht⟩, ⟨Nat.floor_le ht, (Nat.lt_floor_add_one t).le⟩, rfl⟩
  · exact ⟨n, Or.inl ⟨x, rfl⟩⟩

private theorem pieces_locallyFinite : LocallyFinite (piece b) := by
  intro p
  obtain ⟨N, hN⟩ := exists_nat_gt p.val.1
  refine ⟨{x | x.val.1 < N}, (isOpen_lt continuous_subtypeVal.fst continuous_const).mem_nhds hN,
    (finite_Iio N).subset ?_⟩
  rintro n ⟨x, hx, h⟩
  have hn : (n : ℝ) ≤ x.val.1 := by
    rcases hx with ⟨y, rfl⟩ | he
    · exact le_rfl
    rw [edge_closed] at he
    obtain ⟨s, hs, rfl⟩ := he
    exact hs.1
  exact_mod_cast hn.trans_lt (show x.val.1 < (N : ℝ) from h)

variable (c : CWComplex (univ : Set K))

private abbrev Cell (d : ℕ) := (ℕ × c.cell d) ⊕ (ℕ × PLift (d = 1))

private noncomputable def cellMap (d : ℕ) : Cell c d → PartialEquiv (Fin d → ℝ) (Space b)
  | .inl (n, i) => WedgeAt.liftCWMap (c.map d i) (includeAt b n) (fun p ↦ p.val.2)
      (fun _ ↦ rfl)
  | .inr (n, ⟨h⟩) => by subst d; exact edge b n

private theorem cells_disjoint :
    (univ : Set (Σ d, Cell c d)).PairwiseDisjoint
      (fun i ↦ cellMap b c i.1 i.2 '' ball 0 1) := by
  rintro ⟨d, ⟨n, i⟩ | ⟨n, ⟨rfl⟩⟩⟩ _ ⟨e, ⟨m, j⟩ | ⟨m, ⟨rfl⟩⟩⟩ _ hne <;>
    apply disjoint_left.mpr <;> rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, h⟩
  · have hnm : m = n := Nat.cast_injective (R := ℝ) (congrArg (fun p : Space b ↦ p.val.1) h)
    subst m
    have hd := c.pairwiseDisjoint' (mem_univ (⟨d, i⟩ : Σ l, c.cell l))
      (mem_univ (⟨e, j⟩ : Σ l, c.cell l)) (by
        intro he
        obtain ⟨rfl, hij⟩ := Sigma.mk.inj he
        obtain rfl : i = j := eq_of_heq hij
        exact hne rfl)
    exact disjoint_left.mp hd ⟨u, hu, rfl⟩ ⟨v, hv, congrArg (fun p : Space b ↦ p.val.2) h⟩
  · exact edge_ne b m n hv (congrArg (fun p : Space b ↦ p.val.1) h)
  · exact edge_ne b n m hu (congrArg (fun p : Space b ↦ p.val.1) h.symm)
  · change edge b m v = edge b n u at h
    have hn := edge_height b n hu
    have hm := edge_height b m hv
    rw [h] at hm
    have hnm : n < m + 1 := by exact_mod_cast hn.1.trans hm.2
    have hmn : m < n + 1 := by exact_mod_cast hm.1.trans hn.2
    obtain rfl : n = m := by omega
    exact hne rfl

private theorem cells_cover :
    ⋃ (d : ℕ) (i : Cell c d), cellMap b c d i '' closedBall 0 1 = univ := by
  apply eq_univ_of_forall
  intro p
  obtain ⟨n, hp⟩ := pieces_cover b p
  rcases hp with ⟨x, rfl⟩ | he
  · have hx : x ∈ ⋃ (d : ℕ) (i : c.cell d), c.map d i '' closedBall 0 1 := by rw [c.union']; trivial
    obtain ⟨d, i, v, hv, rfl⟩ := by simpa only [mem_iUnion, mem_image] using hx
    exact mem_iUnion₂.mpr ⟨d, .inl (n, i), v, hv, rfl⟩
  · exact mem_iUnion₂.mpr ⟨1, .inr (n, ⟨rfl⟩), he⟩

private theorem cells_closed (A : Set (Space b))
    (h : ∀ d i, IsClosed (A ∩ cellMap b c d i '' closedBall 0 1)) : IsClosed A := by
  have he : A = ⋃ n, A ∩ piece b n := by
    apply Subset.antisymm _ (iUnion_subset fun _ ↦ inter_subset_left)
    intro p hp
    obtain ⟨n, hn⟩ := pieces_cover b p
    exact mem_iUnion.mpr ⟨n, hp, hn⟩
  rw [he]
  apply ((pieces_locallyFinite b).subset fun _ ↦ inter_subset_right).isClosed_iUnion
  intro n
  rw [piece, inter_union_distrib_left]
  refine IsClosed.union ?_ (h 1 (.inr (n, ⟨rfl⟩)))
  rw [← image_preimage_eq_inter_range]
  have hc : IsClosedMap (includeAt b n) := (isClosedMap_prodMk_left (n : ℝ)).subtype_mk _
  refine hc _ (c.closed' _ (subset_univ _) fun d i ↦ ?_)
  apply WedgeAt.isClosed_inter_cell_of_isClosed_lift _ (includeAt b n).continuous
    (fun _ _ hh ↦ congrArg (fun p : Space b ↦ p.val.2) hh)
  rw [image_image]
  exact h d (.inl (n, i))

/-- If the gluing point is a zero-cell, the ray of copies is a CW complex. -/
theorem cw_of_zeroCell [T2Space K] (j : c.cell 0) : CWComplexSpace (Space (c.map 0 j 0)) := by
  classical
  let a := c.map 0 j 0
  refine ⟨inferInstance, ⟨{
    cell := Cell c
    map := cellMap a c
    source_eq := ?_
    continuousOn := ?_
    continuousOn_symm := ?_
    pairwiseDisjoint' := cells_disjoint a c
    mapsTo' := ?_
    closed' := fun A _ ↦ cells_closed a c A
    union' := cells_cover a c }⟩⟩
  · rintro d (⟨n, i⟩ | ⟨n, ⟨rfl⟩⟩)
    · exact c.source_eq d i
    · rfl
  · rintro d (⟨n, i⟩ | ⟨n, ⟨rfl⟩⟩)
    · exact (includeAt a n).continuous.comp_continuousOn (c.continuousOn d i)
    · change ContinuousOn (fun v : Fin 1 → ℝ ↦
        (⟨(max 0 ((n : ℝ) + (v 0 + 1) / 2), a), le_max_left _ _, Or.inl rfl⟩ : Space a)) _
      exact (by fun_prop : Continuous _).continuousOn
  · rintro d (⟨n, i⟩ | ⟨n, ⟨rfl⟩⟩)
    · exact (c.continuousOn_symm d i).comp continuous_subtypeVal.snd.continuousOn
        (fun _ ⟨x, hx, h⟩ ↦ h ▸ hx)
    · change ContinuousOn (fun p : Space a ↦ fun _ : Fin 1 ↦ 2 * (p.val.1 - (n : ℝ)) - 1) _
      exact (by fun_prop : Continuous _).continuousOn
  · rintro d (⟨n, i⟩ | ⟨n, ⟨rfl⟩⟩)
    · exact WedgeAt.liftCWMapsTo c (Cell c) (fun d i ↦ cellMap a c d i)
        (fun _ i ↦ .inl (n, i)) (includeAt a n) (fun _ _ _ ↦ rfl) d i
    · refine ⟨fun m ↦ match m with
        | 0 => {.inl (n, j), .inl (n + 1, j)}
        | _ + 1 => ∅, fun v hv ↦ ?_⟩
      refine mem_iUnion₂.mpr ⟨0, Nat.zero_lt_one, ?_⟩
      rcases edge_endpoints a n v hv with h | h
      · exact mem_iUnion₂.mpr ⟨.inl (n, j), Finset.mem_insert_self ..,
          0, mem_closedBall_self zero_le_one, h.symm⟩
      · exact mem_iUnion₂.mpr ⟨.inl (n + 1, j),
          Finset.mem_insert_of_mem (Finset.mem_singleton_self _),
          0, mem_closedBall_self zero_le_one, h.symm⟩

/-- The chosen base vertex of a nonempty CW complex gives a CW ray of copies. -/
theorem cw (X : Type) [TopologicalSpace X] [h : CWComplexSpace X] [Nonempty X] :
    CWComplexSpace (Space (GraphStick.point X)) := by
  have := h.t2
  exact cw_of_zeroCell (Classical.choice h.cw)
    (Classical.choice (cwComplex_exists_zeroCell _ (Classical.arbitrary X)))

/-- The product with a locally compact CW complex has a CW structure. -/
theorem prod_cw (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [CWComplexSpace X] [Nonempty X] [CWComplexSpace Y] [LocallyCompactSpace Y] :
    CWComplexSpace (Space (GraphStick.point X) × Y) := by
  have := cw X
  exact CWComplexes.prod_cwComplex_of_locallyCompact_right

end TopologyByExample.AttachedRay
