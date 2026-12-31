/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopyOpen
import TopologyByExample.Theorems.FixedPointFaceChart
import TopologyByExample.Theorems.FixedPointChartGrid
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Separating coincidences in a finite chart cover

After clearing the boundaries of finitely many chart balls, assign each
coincidence to its first containing ball. The resulting compact pieces
lie in pairwise disjoint open regions. A fine grid in each region then
gives a second collection of faces that can be cleared.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} [NeZero m] {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => Fin m → ℝ

omit [CompactSpace X] in
private theorem assign_compact {n : ℕ} {U B : Fin n → Set X} (hu : ∀ i, IsOpen (U i))
    (hb : ∀ i, IsCompact (B i)) (hs : ∀ i, U i ⊆ B i) (hc : ∀ x, ∃ i, x ∈ U i)
    {K : Set X} (hk : IsCompact K) (ha : ∀ x ∈ K, ∀ i, x ∈ B i → x ∈ U i) :
    ∃ W : Fin n → Set X, (∀ i, IsOpen (W i) ∧ W i ⊆ U i) ∧
      (∀ i j, i ≠ j → Disjoint (W i) (W j)) ∧ (∀ x ∈ K, ∃ i, x ∈ W i) ∧
      ∀ i, IsCompact (K ∩ W i) := by
  let W (i) := U i \ ⋃ j ∈ Iio i, B j
  have hw (i) : IsOpen (W i) := (hu i).sdiff
    ((Set.toFinite (Iio i)).isClosed_biUnion fun j _ ↦ (hb j).isClosed)
  have hlt (i j) (hij : i < j) : Disjoint (W i) (W j) :=
    disjoint_left.mpr fun _ hi hj ↦ hj.2 (mem_iUnion₂.mpr ⟨i, hij, hs _ hi.1⟩)
  refine ⟨W, fun i ↦ ⟨hw i, sdiff_subset⟩,
    fun i j h ↦ (lt_or_gt_of_ne h).elim (hlt i j) (fun h ↦ (hlt j i h).symm),
    fun x hx ↦ ?_, fun i ↦ ?_⟩
  · let s := {j | x ∈ U j}
    obtain ⟨i, hi, hmi⟩ := Set.exists_min_image s id s.toFinite (hc x)
    refine ⟨i, hi, fun h ↦ ?_⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    exact (mem_Iio.mp hj).not_ge (hmi j (ha _ hx j hxj))
  · have he : K ∩ W i = K ∩ (B i \ ⋃ j ∈ Iio i, U j) := by
      ext x
      constructor
      · rintro ⟨hx, hi, hn⟩
        exact ⟨hx, hs i hi, fun h ↦ hn (iUnion₂_mono (fun j _ ↦ hs j) h)⟩
      · rintro ⟨hx, hi, hn⟩
        refine ⟨hx, ha _ hx _ hi, fun h ↦ ?_⟩
        obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
        exact hn (mem_iUnion₂.mpr ⟨j, hj, ha _ hx _ hxj⟩)
    rw [he]
    exact hk.inter_right ((hb i).isClosed.sdiff (isOpen_biUnion fun j _ ↦ hu j))

/-- In every nonempty open family of isotopies one can enclose all coincidences
with a continuous map in the interior of a finite union of tiny chart boxes.
Different boxes have disjoint interiors, though the boundaries can still meet. -/
theorem exists_coincidence_grid (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    {f : X → X} (hf : Continuous f) {A : Set (Isotopy X)} (hA : IsOpen A) (hn : A.Nonempty)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (F : Isotopy X) (_ : F ∈ A) (n : ℕ) (e : Fin n → (V) → X)
        (p : Fin n → (V)) (r : Fin n → ℝ),
      (∀ j, IsOpenEmbedding (e j) ∧ 0 < r j ∧ closedBall (p j) (r j) ⊆ ball 0 (1 / 2)) ∧
      (∀ j, ∀ x ∈ closedBall (p j) (r j), ∀ y ∈ closedBall (p j) (r j),
        dist (e j x) (e j y) < ε) ∧
      (∀ j k, j ≠ k → Disjoint (e j '' ball (p j) (r j)) (e k '' ball (p k) (r k))) ∧
      F.coincidences f ⊆ interior (⋃ j, e j '' closedBall (p j) (r j)) := by
  classical
  choose g hg h₀ using hc
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun x ↦ g x '' ball 0 (1 / 2)) (fun x ↦ (hg x).isOpenMap _ isOpen_ball)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, 0, mem_ball_self (half_pos one_pos), h₀ x⟩)
  let l := (Fintype.equivFin ↥s).symm
  let e (i) := g (l i)
  let U (i) := e i '' ball 0 (1 / 2)
  let B (i) := e i '' closedBall 0 (1 / 2)
  have he (i) : IsOpenEmbedding (e i) := hg _
  have hu (i) : IsOpen (U i) := (he i).isOpenMap _ isOpen_ball
  have hb (i) : IsCompact (B i) := (isCompact_closedBall _ _).image (he i).continuous
  have ha (i) : IsotopyAvoidable (B i \ U i) := by
    unfold B U
    rw [← image_sdiff (he i).injective, closedBall_sdiff_ball]
    exact avoid_onFaces_chart (he i) (isCompact_sphere _ _) (onFaces_sphere _ _)
      (sphere_subset_ball (half_lt_self one_pos))
  have hcov (x) : ∃ i, x ∈ U i := by
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    obtain ⟨i, hi⟩ := l.surjective ⟨y, hy⟩
    exact ⟨i, show x ∈ g (l i) '' ball 0 (1 / 2) by rw [hi]; exact hx⟩
  have h := IsotopyAvoidable.biUnion Finset.univ
    (fun i _ ↦ (hb i).inter_right (hu i).isClosed_compl) (fun i _ ↦ ha i)
  obtain ⟨F, hF, hm⟩ := (h.dense hf).inter_open_nonempty A hA hn
  obtain ⟨W, hw, hd, hcover, hk⟩ := assign_compact hu hb
    (fun _ ↦ image_mono ball_subset_closedBall) hcov (F.isCompact_coincidences hf)
    (fun x hx i hi ↦ by_contra fun ho ↦
      hm x (mem_iUnion₂.mpr ⟨i, Finset.mem_univ _, hi, ho⟩) hx)
  obtain ⟨n, u, p, r, hr, hdia, hdis, hsu⟩ := chart_grid e he hw hd hcover hk hε
  exact ⟨F, hF, n, fun j ↦ e (u j), p, r, fun j ↦ ⟨he _, hr j⟩, hdia, hdis, hsu⟩

end TopologyByExample.FixedPointIndex
