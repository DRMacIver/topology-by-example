/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import Mathlib.Analysis.Convex.Segment
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Convex.Topology
import Mathlib.Tactic

/-!
# The surjective span can be less than half of the span

Lelek asked whether the span of a connected metric space is at most twice its surjective span, and
whether the same holds for the semispan. We give a compact example where both inequalities fail. The
space is a circle with an arc attached at one point.

The metric is given by finitely many integers. Take 32 vertices, 12 on the arc and 20 on the
circle. The distance between two vertices of the arc is 2, the distance between a vertex of the
arc and a vertex of the circle is 99 or 101, and the distance between two vertices of the circle is
198 or 200. The vertices are sent to their rows in the distance matrix, and the space is the union
of the segments between consecutive vertices in the resulting normed space.

The pairs at distance 99 form a folded closed curve in the product of the arc and the circle, which
separates the two ends of the arc. If all pairs in a connected set `W` have distance above 99 and
one projection of `W` contains the free end of the arc, then `W` cannot cross this curve, so the
projection does not contain all of the circle. On the other hand, two points can walk around the
circle, each covering all of it, while their distance is always at least 200.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.NooseSpan

/-! ### The finite data -/

/-- For each vertex of the circle, the binary code of the set of vertices of the arc at distance
99. -/
private def mask : List ℕ :=
  [82, 219, 137, 399, 256, 768, 512, 1536, 1024, 1472, 1344, 3424, 2336, 2848, 2608, 3608, 8, 12,
    4, 118]

/-- For each vertex of the circle, the binary code of the set of vertices of the arc which lie
beyond the separating curve. -/
private def beyond : List ℕ :=
  [3980, 3844, 3846, 3584, 3584, 3072, 3072, 2048, 2048, 2048, 2176, 128, 192, 192, 448, 480,
    4080, 4080, 4088, 3976]

/-- The distance of two vertices. The vertices `0, …, 11` are on the arc and `12, …, 31` are on the
circle. -/
private def D (u v : Fin 32) : ℕ :=
  if u = v then 0
  else if u.val < 12 then
    if v.val < 12 then 2
    else if (mask.getD (v.val - 12) 0).testBit (11 - u.val) then 99 else 101
  else if v.val < 12 then
    if (mask.getD (u.val - 12) 0).testBit (11 - v.val) then 99 else 101
  else if mask.getD (u.val - 12) 0 &&& mask.getD (v.val - 12) 0 = 0 then 200 else 198

/-- The pairs of vertices beyond the separating curve. -/
private def far (u v : Fin 32) : Bool :=
  u.val < 12 && 12 ≤ v.val && (beyond.getD (v.val - 12) 0).testBit (11 - u.val)

/-- The next vertex. The last vertex is followed by the first vertex of the circle. -/
private def nxt (u : Fin 32) : Fin 32 := if h : u.val < 31 then ⟨u.val + 1, by omega⟩ else 12

/-- The walk of the first point. -/
private def walkX : List (Fin 32) :=
  [14, 14, 14, 13, 12, 12, 12, 31, 30, 30, 30, 29, 29, 28, 28, 28, 28, 28, 28, 28, 28, 28, 28,
    27, 26, 26, 26, 25, 24, 24, 24, 24, 24, 23, 22, 23, 24, 25, 26, 26, 26, 27, 28, 29, 30, 31,
    31, 12, 13, 14, 14, 15, 16, 16, 16, 17, 18, 18, 18, 18, 18, 19, 20, 20, 20, 21, 22]

/-- The walk of the second point. -/
private def walkY : List (Fin 32) :=
  [12, 31, 30, 30, 30, 29, 28, 28, 28, 27, 26, 26, 25, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16,
    16, 16, 15, 14, 14, 14, 13, 12, 13, 14, 14, 14, 14, 14, 14, 14, 15, 16, 16, 16, 16, 16, 16,
    17, 17, 17, 17, 18, 18, 18, 19, 20, 20, 20, 21, 22, 23, 24, 24, 24, 25, 26, 26, 26]

/-- The position of the first point. -/
private def wx (t : ℕ) : Fin 32 := walkX.getD t 0

/-- The position of the second point. -/
private def wy (t : ℕ) : Fin 32 := walkY.getD t 0

private theorem D_near : ∀ u v : Fin 32, D u v < 100 → ∀ e, D u e ≤ D v e + 99 := by
  decide +kernel

private theorem D_symm : ∀ u v : Fin 32, D u v = D v u := by
  decide +kernel

private theorem far_cell : ∀ i j : Fin 32, ∀ u v u' v' : Fin 32, (u = i ∨ u = nxt i) →
    (v = j ∨ v = nxt j) → (u' = i ∨ u' = nxt i) → (v' = j ∨ v' = nxt j) → 100 ≤ D u v →
    100 ≤ D u' v' → far u v = far u' v' := by
  have h : ∀ i j : Fin 32, ∀ a b a' b' : Bool,
      100 ≤ D (cond a i (nxt i)) (cond b j (nxt j)) →
      100 ≤ D (cond a' i (nxt i)) (cond b' j (nxt j)) →
      far (cond a i (nxt i)) (cond b j (nxt j)) = far (cond a' i (nxt i)) (cond b' j (nxt j)) := by
    decide +kernel
  have hc (w i : Fin 32) (hw : w = i ∨ w = nxt i) : ∃ a : Bool, w = cond a i (nxt i) := by
    rcases hw with rfl | rfl
    · exact ⟨true, rfl⟩
    · exact ⟨false, rfl⟩
  intro i j u v u' v' h1 h2 h3 h4
  obtain ⟨a, rfl⟩ := hc _ _ h1
  obtain ⟨b, rfl⟩ := hc _ _ h2
  obtain ⟨a', rfl⟩ := hc _ _ h3
  obtain ⟨b', rfl⟩ := hc _ _ h4
  exact h i j a b a' b'

private theorem far_end : ∀ v : Fin 32, 100 ≤ D 0 v → far 0 v = true := by
  decide +kernel

private theorem far_circle : ∀ v : Fin 32, far 12 v = false := by
  decide +kernel

private theorem walk_far : ∀ t : Fin 66,
    (∃ e, D (wx t) e + 200 ≤ D (wy t) e ∧ D (wx (t + 1)) e + 200 ≤ D (wy (t + 1)) e) ∨
    ∃ e, D (wy t) e + 200 ≤ D (wx t) e ∧ D (wy (t + 1)) e + 200 ≤ D (wx (t + 1)) e := by
  decide +kernel

private theorem walk_edge : ∀ t : Fin 66, ∃ i, (wy t = i ∨ wy t = nxt i) ∧
    (wy (t + 1) = i ∨ wy (t + 1) = nxt i) := by
  decide +kernel

private theorem walk_xy : ∀ t : Fin 66, ∃ s : Fin 66, (wx t = wy s ∨ wx t = wy (s + 1)) ∧
    (wx (t + 1) = wy s ∨ wx (t + 1) = wy (s + 1)) := by
  decide +kernel

private theorem walk_yx : ∀ t : Fin 66, ∃ s : Fin 66, (wy t = wx s ∨ wy t = wx (s + 1)) ∧
    (wy (t + 1) = wx s ∨ wy (t + 1) = wx (s + 1)) := by
  decide +kernel

/-! ### The space -/

/-- The normed space containing the example. -/
private abbrev E : Type := (Fin 32 → ℝ) × (Fin 32 → ℝ)

/-- The position of a vertex. -/
private noncomputable def pt (u : Fin 32) : E := (Pi.single u 1, fun e ↦ (D u e : ℝ))

/-- The segment between two vertices. -/
private noncomputable def seg (u v : Fin 32) : Set E := segment ℝ (pt u) (pt v)

private theorem seg_subset {u v u' v' : Fin 32} (hu : u = u' ∨ u = v') (hv : v = u' ∨ v = v') :
    seg u v ⊆ seg u' v' := by
  refine (convex_segment _ _).segment_subset ?_ ?_
  · rcases hu with rfl | rfl
    exacts [left_mem_segment _ _ _, right_mem_segment _ _ _]
  · rcases hv with rfl | rfl
    exacts [left_mem_segment _ _ _, right_mem_segment _ _ _]

private theorem isClosed_seg (u v : Fin 32) : IsClosed (seg u v) := by
  rw [seg, segment_eq_image_lineMap]
  exact (isCompact_Icc.image (by fun_prop)).isClosed

/-- A point of a segment lies in a convex set if the vertices which it uses do. -/
private theorem mem_of_support {u v : Fin 32} {p : E} (hp : p ∈ seg u v) {C : Set E}
    (hC : Convex ℝ C) (h : ∀ w, p.1 w ≠ 0 → pt w ∈ C) : p ∈ C := by
  obtain ⟨a, b, ha, hb, hab, rfl⟩ := hp
  have h1 (w : Fin 32) : (a • pt u + b • pt v).1 w =
      a * (Pi.single u (1 : ℝ) : Fin 32 → ℝ) w + b * (Pi.single v (1 : ℝ) : Fin 32 → ℝ) w := by
    simp [pt]
  by_cases huv : u = v
  · subst huv
    rw [← add_smul, hab, one_smul]
    exact h u (by rw [h1]; simp [hab])
  by_cases ha0 : a = 0
  · subst ha0
    obtain rfl : b = 1 := by simpa using hab
    simpa using h v (by rw [h1]; simp)
  by_cases hb0 : b = 0
  · subst hb0
    obtain rfl : a = 1 := by simpa using hab
    simpa using h u (by rw [h1]; simp)
  exact hC (h u (by rw [h1]; simpa [huv] using ha0))
    (h v (by rw [h1]; simpa [Ne.symm huv] using hb0)) ha hb hab

private theorem support_subset {u v : Fin 32} {p : E} (hp : p ∈ seg u v) {w : Fin 32}
    (hw : p.1 w ≠ 0) : w = u ∨ w = v := by
  obtain ⟨a, b, -, -, -, rfl⟩ := hp
  by_contra h
  push Not at h
  exact hw (by simp [pt, h.1, h.2])

private theorem dist_pt {u v : Fin 32} (h : D u v < 100) : dist (pt u) (pt v) ≤ 99 := by
  refine max_le ?_ ?_
  · refine (dist_pi_le_iff (by norm_num)).2 fun e ↦ ?_
    have h1 (w : Fin 32) : (pt w).1 e ∈ Icc (0 : ℝ) 1 := by
      simp only [pt, Pi.single_apply]
      split <;> simp
    exact (Real.dist_le_of_mem_Icc_01 (h1 u) (h1 v)).trans (by norm_num)
  · refine (dist_pi_le_iff (by norm_num)).2 fun e ↦ ?_
    have h1 : (D u e : ℝ) ≤ D v e + 99 := mod_cast D_near u v h e
    have h2 : (D v e : ℝ) ≤ D u e + 99 := mod_cast D_near v u (D_symm u v ▸ h) e
    simp only [pt, Real.dist_eq, abs_le]
    constructor <;> linarith

/-- Two points at distance above 99 use vertices at distance above 99. -/
private theorem exists_high {u v u' v' : Fin 32} {p q : E} (hp : p ∈ seg u v) (hq : q ∈ seg u' v')
    (h : 99 < dist p q) : ∃ w w', p.1 w ≠ 0 ∧ q.1 w' ≠ 0 ∧ 100 ≤ D w w' := by
  by_contra h1
  push Not at h1
  refine h.not_ge ?_
  refine mem_of_support hp (convex_closedBall q 99) fun w hw ↦ ?_
  rw [Metric.mem_closedBall, dist_comm]
  exact mem_of_support hq (convex_closedBall (pt w) 99) fun w' hw' ↦ by
    rw [Metric.mem_closedBall, dist_comm]
    exact dist_pt (h1 w w' hw hw')

/-- The circle with the attached arc. -/
private noncomputable def noose : Set E := ⋃ i, seg i (nxt i)

private theorem pt_mem (u : Fin 32) : pt u ∈ noose := mem_iUnion.2 ⟨u, left_mem_segment _ _ _⟩

/-- A finite chain of preconnected sets has a preconnected union. -/
private theorem isPreconnected_chain {α : Type*} [TopologicalSpace α] {n : ℕ}
    {s : Fin (n + 1) → Set α} (h : ∀ i, IsPreconnected (s i))
    (h1 : ∀ i : Fin n, (s i.castSucc ∩ s i.succ).Nonempty) (h2 : (s (Fin.last n)).Nonempty) :
    IsPreconnected (⋃ i, s i) := by
  refine IsPreconnected.iUnion_of_chain h fun i ↦ ?_
  cases i using Fin.lastCases with
  | last => simpa using h2
  | cast i => simpa using h1 i

private theorem isPreconnected_noose : IsPreconnected noose := by
  refine isPreconnected_chain (fun i ↦ (convex_segment _ _).isPreconnected) (fun i ↦ ?_)
    ⟨_, left_mem_segment _ _ _⟩
  have h1 : nxt i.castSucc = i.succ := by
    rw [nxt, dite_eq_left (by simp)]
    rfl
  exact ⟨pt i.succ, h1 ▸ right_mem_segment _ _ _, left_mem_segment _ _ _⟩

private instance : ConnectedSpace noose :=
  isConnected_iff_connectedSpace.1 ⟨⟨pt 0, pt_mem 0⟩, isPreconnected_noose⟩

/-! ### There is no surjective witness -/

/-- The union of the cells of the square which lie on one side of the separating curve. -/
private noncomputable def side (c : Bool) : Set (noose × noose) :=
  ⋃ (i : Fin 32) (j : Fin 32) (_ : ∃ u v, (u = i ∨ u = nxt i) ∧ (v = j ∨ v = nxt j) ∧
    100 ≤ D u v ∧ far u v = c), {p | p.1.val ∈ seg i (nxt i) ∧ p.2.val ∈ seg j (nxt j)}

private theorem isClosed_side (c : Bool) : IsClosed (side c) :=
  isClosed_iUnion_of_finite fun i ↦ isClosed_iUnion_of_finite fun j ↦ isClosed_iUnion_of_finite
    fun _ ↦ ((isClosed_seg _ _).preimage (by fun_prop)).inter
      ((isClosed_seg _ _).preimage (by fun_prop))

/-- A pair of points at distance above 99 lies on the side of each pair of vertices which it
uses. -/
private theorem side_eq {c : Bool} {p : noose × noose} (hp : p ∈ side c) {w w' : Fin 32}
    (hw : p.1.val.1 w ≠ 0) (hw' : p.2.val.1 w' ≠ 0) (h : 100 ≤ D w w') : far w w' = c := by
  simp only [side, mem_iUnion] at hp
  obtain ⟨i, j, ⟨u, v, hu, hv, huv, rfl⟩, h1, h2⟩ := hp
  exact far_cell i j _ _ _ _ (support_subset h1 hw) (support_subset h2 hw') hu hv h huv

private theorem exists_side {p : noose × noose} (hp : 99 < dist p.1 p.2) :
    ∃ w w', p.1.val.1 w ≠ 0 ∧ p.2.val.1 w' ≠ 0 ∧ 100 ≤ D w w' ∧ p ∈ side (far w w') := by
  obtain ⟨i, hi⟩ := mem_iUnion.1 p.1.property
  obtain ⟨j, hj⟩ := mem_iUnion.1 p.2.property
  obtain ⟨w, w', hw, hw', h⟩ := exists_high hi hj hp
  refine ⟨w, w', hw, hw', h, ?_⟩
  simp only [side, mem_iUnion]
  exact ⟨i, j, ⟨w, w', support_subset hi hw, support_subset hj hw', h, rfl⟩, hi, hj⟩

private theorem pt_support {u w : Fin 32} (h : (pt u).1 w ≠ 0) : w = u := by
  by_contra h1
  exact h (by simp [pt, h1])

private theorem no_surjective {W : Set (noose × noose)} (hW : IsPreconnected W)
    (h1 : Prod.fst '' W = univ) (hd : ∀ p ∈ W, 99 < dist p.1 p.2) : False := by
  obtain ⟨p, hp, hp1⟩ := h1.symm.subset (mem_univ ⟨pt 0, pt_mem 0⟩)
  obtain ⟨q, hq, hq1⟩ := h1.symm.subset (mem_univ ⟨pt 12, pt_mem 12⟩)
  obtain ⟨w, w', hw, hw', h, hs⟩ := exists_side (hd p hp)
  obtain ⟨v, v', hv, hv', h', hs'⟩ := exists_side (hd q hq)
  rw [hp1] at hw
  rw [hq1] at hv
  obtain rfl := pt_support hw
  obtain rfl := pt_support hv
  rw [far_end w' h] at hs
  rw [far_circle] at hs'
  obtain ⟨r, hr, hr1, hr2⟩ := isPreconnected_closed_iff.1 hW _ _ (isClosed_side true)
    (isClosed_side false) (fun r hr ↦ by
      obtain ⟨w, w', -, -, -, h3⟩ := exists_side (hd r hr)
      cases h4 : far w w' <;> rw [h4] at h3
      exacts [Or.inr h3, Or.inl h3]) ⟨p, hp, hs⟩ ⟨q, hq, hs'⟩
  obtain ⟨w, w', h3, h4, h5, -⟩ := exists_side (hd r hr)
  exact Bool.false_ne_true ((side_eq hr2 h3 h4 h5).symm.trans (side_eq hr1 h3 h4 h5))

/-! ### The walk -/

/-- The set of the pairs of the walk. -/
private noncomputable def walk : Set (E × E) :=
  ⋃ t : Fin 66, segment ℝ (pt (wx t), pt (wy t)) (pt (wx (t + 1)), pt (wy (t + 1)))

private theorem isPreconnected_walk : IsPreconnected walk :=
  isPreconnected_chain (fun _ ↦ (convex_segment _ _).isPreconnected)
    (fun _ ↦ ⟨_, right_mem_segment _ _ _, left_mem_segment _ _ _⟩) ⟨_, left_mem_segment _ _ _⟩

private theorem fst_walk : Prod.fst '' walk = ⋃ t : Fin 66, seg (wx t) (wx (t + 1)) := by
  rw [walk, image_iUnion]
  exact iUnion_congr fun t ↦ image_segment ℝ (LinearMap.fst ℝ E E).toAffineMap _ _

private theorem snd_walk : Prod.snd '' walk = ⋃ t : Fin 66, seg (wy t) (wy (t + 1)) := by
  rw [walk, image_iUnion]
  exact iUnion_congr fun t ↦ image_segment ℝ (LinearMap.snd ℝ E E).toAffineMap _ _

private theorem fst_eq_snd : Prod.fst '' walk = Prod.snd '' walk := by
  rw [fst_walk, snd_walk]
  refine Subset.antisymm (iUnion_subset fun t ↦ ?_) (iUnion_subset fun t ↦ ?_)
  · obtain ⟨s, h1, h2⟩ := walk_xy t
    exact (seg_subset h1 h2).trans (subset_iUnion (fun t : Fin 66 ↦ seg (wy t) (wy (t + 1))) s)
  · obtain ⟨s, h1, h2⟩ := walk_yx t
    exact (seg_subset h1 h2).trans (subset_iUnion (fun t : Fin 66 ↦ seg (wx t) (wx (t + 1))) s)

private theorem snd_subset : Prod.snd '' walk ⊆ noose := by
  rw [snd_walk]
  refine iUnion_subset fun t ↦ ?_
  obtain ⟨i, h1, h2⟩ := walk_edge t
  exact (seg_subset h1 h2).trans (subset_iUnion (fun i ↦ seg i (nxt i)) i)

private theorem convex_gap (e : Fin 32) : Convex ℝ {p : E × E | p.1.2 e + 200 ≤ p.2.2 e} := by
  intro p hp q hq a b ha hb hab
  simp only [mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, Pi.add_apply,
    Pi.smul_apply, smul_eq_mul] at hp hq ⊢
  nlinarith

private theorem convex_gap' (e : Fin 32) : Convex ℝ {p : E × E | p.2.2 e + 200 ≤ p.1.2 e} := by
  intro p hp q hq a b ha hb hab
  simp only [mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, Pi.add_apply,
    Pi.smul_apply, smul_eq_mul] at hp hq ⊢
  nlinarith

private theorem le_dist {p : E × E} (hp : p ∈ walk) : 200 ≤ dist p.1 p.2 := by
  obtain ⟨t, ht⟩ := mem_iUnion.1 hp
  have h2 (e : Fin 32) : |p.1.2 e - p.2.2 e| ≤ dist p.1 p.2 :=
    (dist_le_pi_dist p.1.2 p.2.2 e).trans (le_max_right _ _)
  rcases walk_far t with ⟨e, h3, h4⟩ | ⟨e, h3, h4⟩
  · have h5 : p ∈ {p : E × E | p.1.2 e + 200 ≤ p.2.2 e} :=
      (convex_gap e).segment_subset (by simp only [mem_ofPred_eq, pt]; exact_mod_cast h3)
        (by simp only [mem_ofPred_eq, pt]; exact_mod_cast h4) ht
    have h6 := neg_abs_le (p.1.2 e - p.2.2 e)
    have h7 := h2 e
    simp only [mem_ofPred_eq] at h5
    linarith
  · have h5 : p ∈ {p : E × E | p.2.2 e + 200 ≤ p.1.2 e} :=
      (convex_gap' e).segment_subset (by simp only [mem_ofPred_eq, pt]; exact_mod_cast h3)
        (by simp only [mem_ofPred_eq, pt]; exact_mod_cast h4) ht
    have h6 := le_abs_self (p.1.2 e - p.2.2 e)
    have h7 := h2 e
    simp only [mem_ofPred_eq] at h5
    linarith

/-- The span of the example is at least 200. -/
private theorem exists_witness : ∃ Z : Set (noose × noose), IsConnected Z ∧ Z.Nonempty ∧
    Prod.fst '' Z = Prod.snd '' Z ∧ ∀ p ∈ Z, 200 ≤ dist p.1 p.2 := by
  let f : noose × noose → E × E := Prod.map Subtype.val Subtype.val
  have hf : IsInducing f := IsInducing.subtypeVal.prodMap IsInducing.subtypeVal
  have h1 : f '' (f ⁻¹' walk) = walk := by
    refine image_preimage_eq_of_subset fun p hp ↦ ?_
    exact ⟨(⟨p.1, snd_subset (fst_eq_snd.subset ⟨p, hp, rfl⟩)⟩,
      ⟨p.2, snd_subset ⟨p, hp, rfl⟩⟩), rfl⟩
  have h0 : walk.Nonempty := ⟨_, mem_iUnion.2 ⟨0, left_mem_segment _ _ _⟩⟩
  have h2 : (f ⁻¹' walk).Nonempty := by
    rw [← h1] at h0
    exact h0.of_image
  have h3 : Subtype.val '' (Prod.fst '' (f ⁻¹' walk)) = Prod.fst '' walk := by
    conv_rhs => rw [← h1]
    rw [image_image, image_image]
    rfl
  have h4 : Subtype.val '' (Prod.snd '' (f ⁻¹' walk)) = Prod.snd '' walk := by
    conv_rhs => rw [← h1]
    rw [image_image, image_image]
    rfl
  refine ⟨f ⁻¹' walk, ⟨h2, ?_⟩, h2, ?_, fun p hp ↦ le_dist hp⟩
  · rw [← hf.isPreconnected_image, h1]
    exact isPreconnected_walk
  · refine Subtype.val_injective.image_injective ?_
    rw [h3, h4, fst_eq_snd]

/-- There is a connected metric space whose span is more than twice its surjective span. -/
theorem op1606 : ¬ Opit1GeneralContinuaAlgCp.LelekSpanAtMostTwiceSurjectiveSpan := by
  intro h
  obtain ⟨W, hW, -, h1, -, hd⟩ := h noose inferInstance 200 (by norm_num) exists_witness (199 / 2)
    (by norm_num) (by norm_num)
  exact no_surjective hW.isPreconnected h1 fun p hp ↦ lt_of_lt_of_le (by norm_num) (hd p hp)

/-- There is a connected metric space whose semispan is more than twice its surjective
semispan. -/
theorem op2031 : ¬ HoustonAndNadlerContinua.LelekSemiSpanAtMostTwiceSurjectiveSemiSpan := by
  intro h
  obtain ⟨Z, hZ, hZ0, hZ1, hZ2⟩ := exists_witness
  obtain ⟨W, hW, -, h1, hd⟩ := h noose inferInstance 200 (by norm_num) ⟨Z, hZ, hZ0, hZ1.subset, hZ2⟩
    (199 / 2) (by norm_num) (by norm_num)
  refine no_surjective (W := Prod.swap '' W)
    (hW.isPreconnected.image _ continuous_swap.continuousOn) ?_ ?_
  · rw [image_image]
    exact h1
  · rintro _ ⟨p, hp, rfl⟩
    rw [dist_comm]
    exact lt_of_lt_of_le (by norm_num) (hd p hp)

end TopologyByExample.OpenProblems.Resolved.NooseSpan
