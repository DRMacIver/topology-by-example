/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import all TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.HahnMazurkiewicz
import Mathlib.Tactic

/-!
# A planar continuum with dense periodic points for every homeomorphism

A rigid dendrite `D` is a closed subset of the Hilbert cube, with one coordinate for each edge. It
is mapped into the plane by `x ↦ ∑ e, x e • v e`. The vectors `v e` are chosen one after the
other: the next edge starts at a point of a finite union of segments, and it is enough to take
its direction different from the directions of these segments, and its length small. If the
lengths tend to zero fast enough, the limit map is an embedding. The only homeomorphism of `D` is
the identity, so all points are periodic for every homeomorphism. For `x, y : D` there is a
continuous surjection of `D` onto itself which maps `x` to `y`, by the Hahn-Mazurkiewicz theorem.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RigidDendritePlane

open RigidDendriteConstruction PearlTopologyProceedings1

local notation "E" => ℝ × ℝ

section Avoid

/-- A short vector whose segment from `b` avoids finitely many given segments. -/
private theorem exists_vector (S : Set (E × E)) (hS : S.Finite) (b : E) {ε : ℝ} (hε : 0 < ε) :
    ∃ v : E, ‖v‖ < ε ∧ ∀ s ∈ S, ∀ t : ℝ, 0 < t → t ≤ 1 → ∀ r ∈ Icc (0 : ℝ) 1,
      b + t • v ≠ s.1 + r • s.2 := by
  classical
  have key (s : E × E) : ∃ δ > 0, b ∉ (fun r : ℝ ↦ s.1 + r • s.2) '' Icc (0 : ℝ) 1 →
      ∀ r ∈ Icc (0 : ℝ) 1, δ ≤ dist b (s.1 + r • s.2) := by
    by_cases hb : b ∈ (fun r : ℝ ↦ s.1 + r • s.2) '' Icc (0 : ℝ) 1
    · exact ⟨1, one_pos, fun h ↦ (h hb).elim⟩
    · have hc : IsClosed ((fun r : ℝ ↦ s.1 + r • s.2) '' Icc (0 : ℝ) 1) :=
        (isCompact_Icc.image (by fun_prop)).isClosed
      obtain ⟨δ, hδ, h⟩ := Metric.isOpen_iff.1 hc.isOpen_compl b hb
      refine ⟨δ, hδ, fun _ r hr ↦ ?_⟩
      by_contra! hlt
      exact h (Metric.mem_ball'.2 hlt) ⟨r, hr, rfl⟩
  choose δ hδ hδb using key
  obtain ⟨η, hη, hηε, hηδ⟩ : ∃ η > 0, η ≤ ε ∧ ∀ s ∈ S, η ≤ δ s := by
    induction S, hS using Set.Finite.induction_on with
    | empty => exact ⟨ε, hε, le_rfl, by simp⟩
    | @insert a s _ _ ih =>
      obtain ⟨η, h1, h2, h3⟩ := ih
      refine ⟨min η (δ a), lt_min h1 (hδ a), (min_le_left _ _).trans h2, ?_⟩
      rintro c (rfl | hc)
      · exact min_le_right _ _
      · exact (min_le_left _ _).trans (h3 c hc)
  obtain ⟨m, hm⟩ : ∃ m : ℝ, m ∉ (fun s : E × E ↦ s.2.2 / s.2.1) '' S ∧ m ∈ Ioo (0 : ℝ) 1 := by
    have h := (Ioo_infinite (zero_lt_one' ℝ)).sdiff (hS.image fun s : E × E ↦ s.2.2 / s.2.1)
    obtain ⟨m, hm⟩ := h.nonempty
    exact ⟨m, hm.2, hm.1⟩
  refine ⟨(η / 2, η / 2 * m), ?_, fun s hs t ht0 ht1 r hr h ↦ ?_⟩
  · have h1 : ‖(η / 2 : ℝ)‖ < ε := by rw [Real.norm_of_nonneg (by positivity)]; linarith
    have h2 : ‖(η / 2 * m : ℝ)‖ < ε := by
      rw [Real.norm_of_nonneg (mul_nonneg (by positivity) hm.2.1.le)]
      nlinarith [hm.2.2, hm.2.1]
    exact max_lt h1 h2
  · have h1 : b.1 + t * (η / 2) = s.1.1 + r * s.2.1 := congrArg Prod.fst h
    have h2 : b.2 + t * (η / 2 * m) = s.1.2 + r * s.2.2 := congrArg Prod.snd h
    by_cases hb : b ∈ (fun r : ℝ ↦ s.1 + r • s.2) '' Icc (0 : ℝ) 1
    · obtain ⟨q, hq, hqb⟩ := hb
      have h3 : s.1.1 + q * s.2.1 = b.1 := congrArg Prod.fst hqb
      have h4 : s.1.2 + q * s.2.2 = b.2 := congrArg Prod.snd hqb
      have h5 : t * (η / 2) = (r - q) * s.2.1 := by linarith
      have h6 : t * (η / 2) * m = (r - q) * s.2.2 := by linarith
      have h7 : 0 < t * (η / 2) := by positivity
      have h8 : s.2.1 ≠ 0 := fun h0 ↦ by rw [h0, mul_zero] at h5; exact h7.ne' h5
      have h9 : r - q ≠ 0 := fun h0 ↦ by rw [h0, zero_mul] at h5; exact h7.ne' h5
      refine hm.1 ⟨s, hs, ?_⟩
      change s.2.2 / s.2.1 = m
      rw [div_eq_iff h8]
      refine mul_left_cancel₀ h9 ?_
      rw [← h6, h5]; ring
    · have h3 := hδb s hb r hr
      have h4 : dist b (s.1 + r • s.2) < η := by
        rw [← h, dist_eq_norm, sub_add_cancel_left, norm_neg]
        have e1 : ‖(t * (η / 2) : ℝ)‖ < η := by
          rw [Real.norm_of_nonneg (by positivity)]; nlinarith
        have e2 : ‖(t * (η / 2 * m) : ℝ)‖ < η := by
          have := hm.2.1
          rw [Real.norm_of_nonneg (by positivity)]
          have : η / 2 * m ≤ η / 2 := by nlinarith [hm.2.2]
          nlinarith [mul_pos (half_pos hη) hm.2.1]
        exact max_lt e1 e2
      linarith [hηδ s hs]

end Avoid

/-- The map given by the first `n` edges. -/
private noncomputable def part (v : ℕ → E) (n : ℕ) (x : RigidDendrite) : E :=
  ∑ e ∈ Finset.range n, coord x e • v e

private theorem part_congr {v w : ℕ → E} {n : ℕ} (h : ∀ m < n, v m = w m) :
    part v n = part w n :=
  funext fun x ↦ Finset.sum_congr rfl fun e he ↦ by rw [h e (Finset.mem_range.1 he)]

private theorem continuous_part (v : ℕ → E) (n : ℕ) : Continuous (part v n) :=
  continuous_finsetSum _ fun e _ ↦ (continuous_coord e).smul continuous_const

/-- The first `n` coordinates are determined by the partial map. -/
private def Good (v : ℕ → E) (n : ℕ) : Prop :=
  ∀ x y, part v n x = part v n y → ∀ e < n, coord x e = coord y e

private theorem coord_eq_of_lt {x y : RigidDendrite} {n e : ℕ} (he : e < n)
    (hx : 0 < coord x n) (hy : 0 < coord y n) : coord x e = coord y e := by
  by_cases h : e ∈ ancestors n
  · exact coord_eq_of_strictAncestor (Finset.mem_erase.2 ⟨he.ne, h⟩) hx hy
  · have key (z : RigidDendrite) (hz : 0 < coord z n) : coord z e = 0 := by
      by_contra h0
      rcases support_comparable z ((coord_nonneg z e).lt_of_ne' h0) hz with h1 | h1
      · exact h h1
      · exact absurd (le_of_mem_ancestors h1) (by omega)
    rw [key x hx, key y hy]

/-- The image of the partial map is covered by finitely many segments. -/
private theorem exists_segments (v : ℕ → E) (n : ℕ) : ∃ S : Set (E × E), S.Finite ∧
    ∀ x, ∃ s ∈ S, ∃ r ∈ Icc (0 : ℝ) 1, part v n x = s.1 + r • s.2 := by
  induction n with
  | zero =>
    exact ⟨{(0, 0)}, finite_singleton _, fun x ↦ ⟨_, rfl, 0, by simp, by simp [part]⟩⟩
  | succ n ih =>
    obtain ⟨S, hS, h⟩ := ih
    by_cases hy : ∃ y, 0 < coord y n
    · obtain ⟨y, hy⟩ := hy
      refine ⟨insert (part v n y, v n) S, hS.insert _, fun x ↦ ?_⟩
      rcases (coord_nonneg x n).eq_or_lt with h0 | h0
      · obtain ⟨s, hs, r, hr, e⟩ := h x
        refine ⟨s, mem_insert_of_mem _ hs, r, hr, ?_⟩
        rw [part, Finset.sum_range_succ, ← h0, zero_smul, add_zero]
        exact e
      · refine ⟨_, mem_insert _ _, coord x n,
          ⟨h0.le, (coord_le_len x n).trans (edgeLen_le_one n)⟩, ?_⟩
        rw [part, Finset.sum_range_succ]
        refine congrArg (· + _) (Finset.sum_congr rfl fun e he ↦ ?_)
        rw [coord_eq_of_lt (Finset.mem_range.1 he) h0 hy]
    · refine ⟨S, hS, fun x ↦ ?_⟩
      obtain ⟨s, hs, r, hr, e⟩ := h x
      refine ⟨s, hs, r, hr, ?_⟩
      have h0 : coord x n = 0 := by
        by_contra h0
        exact hy ⟨x, (coord_nonneg x n).lt_of_ne' h0⟩
      rw [part, Finset.sum_range_succ, h0, zero_smul, add_zero]
      exact e

private theorem exists_step (v : ℕ → E) (n : ℕ) {ε : ℝ} (hε : 0 < ε) : ∃ w : E, ‖w‖ < ε ∧
    ∀ x y, 0 < coord x n → part v n x + coord x n • w ≠ part v n y := by
  obtain ⟨S, hS, h⟩ := exists_segments v n
  by_cases hz : ∃ z, 0 < coord z n
  · obtain ⟨z, hz⟩ := hz
    obtain ⟨w, hw, hav⟩ := exists_vector S hS (part v n z) hε
    refine ⟨w, hw, fun x y hx hxy ↦ ?_⟩
    obtain ⟨s, hs, r, hr, e⟩ := h y
    refine hav s hs (coord x n) hx ((coord_le_len x n).trans (edgeLen_le_one n)) r hr ?_
    rw [← e, ← hxy]
    refine congrArg (· + _) (Finset.sum_congr rfl fun e he ↦ ?_)
    rw [coord_eq_of_lt (Finset.mem_range.1 he) hx hz]
  · exact ⟨0, by simpa using hε, fun x _ hx ↦ (hz ⟨x, hx⟩).elim⟩

private theorem good_succ {v : ℕ → E} {n : ℕ} (hv : Good v n)
    (h : ∀ x y, 0 < coord x n → part v n x + coord x n • v n ≠ part v n y) (h0 : v n ≠ 0) :
    Good v (n + 1) := by
  intro x y hxy
  have hs (z : RigidDendrite) : part v (n + 1) z = part v n z + coord z n • v n :=
    Finset.sum_range_succ _ _
  rw [hs, hs] at hxy
  rcases (coord_nonneg x n).eq_or_lt with hx | hx <;>
    rcases (coord_nonneg y n).eq_or_lt with hy | hy
  · rw [← hx, ← hy, zero_smul, add_zero, add_zero] at hxy
    intro e he
    rcases Nat.lt_succ_iff_lt_or_eq.1 he with he | rfl
    · exact hv x y hxy e he
    · rw [← hx, ← hy]
  · rw [← hx, zero_smul, add_zero] at hxy
    exact (h y x hy hxy.symm).elim
  · rw [← hy, zero_smul, add_zero] at hxy
    exact (h x y hx hxy).elim
  · have h1 : part v n x = part v n y :=
      Finset.sum_congr rfl fun e he ↦ by rw [coord_eq_of_lt (Finset.mem_range.1 he) hx hy]
    rw [h1] at hxy
    intro e he
    rcases Nat.lt_succ_iff_lt_or_eq.1 he with he | rfl
    · exact coord_eq_of_lt he hx hy
    · exact smul_left_injective ℝ h0 (add_left_cancel hxy)

/-- A lower bound for the distance of the images of points which differ in the first `n`
coordinates. -/
private theorem exists_sep (F : RigidDendrite → E) (n : ℕ) : ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧
    (Continuous F → (∀ x y, F x = F y → ∀ e < n, coord x e = coord y e) →
      ∀ x y, ∀ e < n, 1 / ((n : ℝ) + 1) ≤ |coord x e - coord y e| → δ ≤ dist (F x) (F y)) := by
  by_cases hF : Continuous F ∧ (∀ x y, F x = F y → ∀ e < n, coord x e = coord y e)
  swap
  · exact ⟨1, one_pos, le_rfl, fun h1 h2 ↦ (hF ⟨h1, h2⟩).elim⟩
  obtain ⟨h1, h2⟩ := hF
  have hcs : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  let K : Set (RigidDendrite × RigidDendrite) :=
    ⋃ e ∈ Finset.range n, {p | 1 / ((n : ℝ) + 1) ≤ |coord p.1 e - coord p.2 e|}
  have hK : IsCompact K := by
    refine (isClosed_biUnion_finset fun e _ ↦ ?_).isCompact
    exact isClosed_le continuous_const
      (((continuous_coord e).comp continuous_fst).sub
        ((continuous_coord e).comp continuous_snd)).abs
  have hmem {x y : RigidDendrite} {e : ℕ} (he : e < n)
      (h : 1 / ((n : ℝ) + 1) ≤ |coord x e - coord y e|) : (x, y) ∈ K :=
    mem_biUnion (Finset.mem_coe.2 (Finset.mem_range.2 he)) h
  rcases K.eq_empty_or_nonempty with h0 | h0
  · refine ⟨1, one_pos, le_rfl, fun _ _ x y e he h ↦ ?_⟩
    have := hmem he h
    rw [h0] at this
    exact this.elim
  · obtain ⟨p, hp, hmin⟩ := hK.exists_isMinOn h0
      (f := fun p ↦ dist (F p.1) (F p.2)) (by fun_prop)
    have hpos : 0 < dist (F p.1) (F p.2) := by
      refine dist_pos.2 fun h ↦ ?_
      obtain ⟨e, he, h3⟩ := mem_iUnion₂.1 hp
      have h3 : 1 / ((n : ℝ) + 1) ≤ |coord p.1 e - coord p.2 e| := h3
      rw [h2 _ _ h e (Finset.mem_range.1 he), sub_self, abs_zero] at h3
      have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith
    exact ⟨_, lt_min hpos one_pos, min_le_right _ _, fun _ _ x y e he h ↦
      (min_le_left _ _).trans (hmin (hmem he h))⟩

/-- The chosen separation constant. -/
private noncomputable def sep (F : RigidDendrite → E) (n : ℕ) : ℝ := (exists_sep F n).choose

/-- The least separation constant up to stage `n`. -/
private noncomputable def sepMin (v : ℕ → E) (n : ℕ) : ℝ :=
  (Finset.range (n + 1)).inf' ⟨0, by simp⟩ fun k ↦ sep (part v k) k

private theorem sepMin_pos (v : ℕ → E) (n : ℕ) : 0 < sepMin v n :=
  (Finset.lt_inf'_iff _).2 fun k _ ↦ (exists_sep (part v k) k).choose_spec.1

private theorem sepMin_le (v : ℕ → E) {n k : ℕ} (h : k ≤ n) : sepMin v n ≤ sep (part v k) k :=
  Finset.inf'_le _ (Finset.mem_range.2 (by omega))

private theorem sepMin_congr {v w : ℕ → E} {n : ℕ} (h : ∀ m < n, v m = w m) :
    sepMin v n = sepMin w n := by
  refine Finset.inf'_congr _ rfl fun k hk ↦ ?_
  rw [part_congr fun m hm ↦ h m (hm.trans_le (Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)))]

private theorem exists_next (v : ℕ → E) (n : ℕ) : ∃ w : E, w ≠ 0 ∧
    ‖w‖ ≤ (1 / 2) ^ (n + 3) * sepMin v n ∧
    ∀ x y, 0 < coord x n → part v n x + coord x n • w ≠ part v n y := by
  have hε : 0 < (1 / 2 : ℝ) ^ (n + 3) * sepMin v n := mul_pos (by positivity) (sepMin_pos v n)
  obtain ⟨w, hw, h⟩ := exists_step v n hε
  refine ⟨w, ?_, hw.le, h⟩
  rintro rfl
  let x := edgePoint n (edgeLen n) (edgeLen_pos n).le le_rfl
  have hx : coord x n = edgeLen n := coord_edgePoint_self _ _ _ _
  exact h x x (by rw [hx]; exact edgeLen_pos n) (by rw [smul_zero, add_zero])

/-- The directions of the edges in the plane. -/
private noncomputable def vec (n : ℕ) : E :=
  (exists_next (fun m ↦ if _ : m < n then vec m else 0) n).choose

private theorem vec_spec (n : ℕ) : vec n ≠ 0 ∧ ‖vec n‖ ≤ (1 / 2) ^ (n + 3) * sepMin vec n ∧
    ∀ x y, 0 < coord x n → part vec n x + coord x n • vec n ≠ part vec n y := by
  have h := (exists_next (fun m ↦ if _ : m < n then vec m else 0) n).choose_spec
  rw [← vec] at h
  have h1 : ∀ m < n, (fun m ↦ if _ : m < n then vec m else 0) m = vec m := fun m hm ↦ by
    simp only [hm, ↓reduceDIte]
  rwa [part_congr h1, sepMin_congr h1] at h

private theorem good_vec (n : ℕ) : Good vec n := by
  induction n with
  | zero => exact fun _ _ _ e he ↦ (Nat.not_lt_zero e he).elim
  | succ n ih => exact good_succ ih (vec_spec n).2.2 (vec_spec n).1

private theorem norm_term_le {k e : ℕ} (h : k ≤ e) (x : RigidDendrite) :
    ‖coord x e • vec e‖ ≤ (1 / 2) ^ e * (sep (part vec k) k / 8) := by
  rw [norm_smul, Real.norm_of_nonneg (coord_nonneg x e)]
  have h1 := (vec_spec e).2.1.trans
    (mul_le_mul_of_nonneg_left (sepMin_le vec h) (by positivity))
  have h2 : coord x e * ‖vec e‖ ≤ 1 * ‖vec e‖ :=
    mul_le_mul_of_nonneg_right ((coord_le_len x e).trans (edgeLen_le_one e)) (norm_nonneg _)
  rw [one_mul] at h2
  refine (h2.trans h1).trans_eq ?_
  rw [pow_add, show ((1 : ℝ) / 2) ^ 3 = 1 / 8 by norm_num]
  generalize ((1 : ℝ) / 2) ^ e = a
  ring

/-- The map of the rigid dendrite into the plane. -/
private noncomputable def toPlane (x : RigidDendrite) : E := ∑' e, coord x e • vec e

private theorem summable_bound (c : ℝ) : Summable fun e : ℕ ↦ (1 / 2 : ℝ) ^ e * c :=
  (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_right c

private theorem continuous_toPlane : Continuous toPlane :=
  continuous_tsum (fun e ↦ (continuous_coord e).smul continuous_const) (summable_bound _)
    fun e x ↦ norm_term_le (Nat.zero_le e) x

private theorem dist_part (n : ℕ) (x : RigidDendrite) :
    dist (toPlane x) (part vec n x) ≤ sep (part vec n) n / 4 := by
  have hs : Summable fun e ↦ coord x e • vec e :=
    Summable.of_norm_bounded (summable_bound _) fun e ↦ norm_term_le (Nat.zero_le e) x
  have hsep : 0 < sep (part vec n) n := (exists_sep (part vec n) n).choose_spec.1
  have hg : HasSum (fun e : ℕ ↦ (1 / 2 : ℝ) ^ e * (sep (part vec n) n / 8))
      (2 * (sep (part vec n) n / 8)) := by
    have := (hasSum_geometric_of_lt_one (r := 1 / 2) (by norm_num) (by norm_num)).mul_right
      (sep (part vec n) n / 8)
    norm_num at this ⊢
    exact this
  rw [dist_eq_norm, toPlane, ← hs.sum_add_tsum_nat_add n, part, add_sub_cancel_left]
  refine (tsum_of_norm_bounded hg fun e ↦ ?_).trans (by linarith)
  refine (norm_term_le (Nat.le_add_left n e) x).trans
    (mul_le_mul_of_nonneg_right ?_ (by positivity))
  exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_add_right e n)

private theorem injective_toPlane : Function.Injective toPlane := by
  intro x y hxy
  refine ext_coord fun e ↦ ?_
  by_contra hne
  have hpos : 0 < |coord x e - coord y e| := abs_pos.2 (sub_ne_zero.2 hne)
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hpos
  let n := max m (e + 1)
  have h1 : 1 / ((n : ℝ) + 1) ≤ |coord x e - coord y e| := by
    refine le_trans ?_ hm.le
    have : (m : ℝ) ≤ n := by exact_mod_cast le_max_left _ _
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  have h2 := (exists_sep (part vec n) n).choose_spec.2.2 (continuous_part _ _) (good_vec n) x y e
    (lt_of_lt_of_le (Nat.lt_succ_self e) (le_max_right _ _)) h1
  have hsep : 0 < sep (part vec n) n := (exists_sep (part vec n) n).choose_spec.1
  have h3 := dist_triangle4 (part vec n x) (toPlane x) (toPlane y) (part vec n y)
  rw [hxy, dist_self, dist_comm (part vec n x) (toPlane y)] at h3
  have h4 := dist_part n x
  have h5 := dist_part n y
  rw [hxy] at h4
  change sep (part vec n) n ≤ _ at h2
  linarith

private theorem isEmbedding_toPlane : IsEmbedding toPlane :=
  have : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  (continuous_toPlane.isClosedEmbedding injective_toPlane).isEmbedding

private theorem exists_surjection (x y : RigidDendrite) :
    ∃ f : RigidDendrite → RigidDendrite, Continuous f ∧ Function.Surjective f ∧ f x = y := by
  have h1 : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  have h2 : MetrizableSpace RigidDendrite := RigidDendrite.metrizableSpace
  have h3 : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have h4 : LocallyConnectedSpace RigidDendrite := RigidDendrite.locallyConnectedSpace
  have h5 : PathConnectedSpace RigidDendrite := RigidDendrite.pathConnectedSpace
  have h6 : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  let := metrizableSpaceMetric RigidDendrite
  obtain ⟨g, hg⟩ := Peano.exists_interval_surjection (X := RigidDendrite)
  obtain ⟨z, hz⟩ := exists_ne x
  let γ : Path y (g 0) := PathConnectedSpace.somePath y (g 0)
  let g' : Path (g 0) (g 1) := ⟨g, rfl, rfl⟩
  let θ := γ.trans g'
  have hθ : Function.Surjective θ := by
    intro p
    obtain ⟨t, ht⟩ := hg p
    have : p ∈ range θ := by
      rw [Path.trans_range]
      exact Or.inr ⟨t, ht⟩
    exact this
  have hd : 0 < dist x z := dist_pos.2 hz.symm
  let q : RigidDendrite → ℝ := fun w ↦ dist x w / dist x z
  have hq : Continuous q := by fun_prop
  refine ⟨fun w ↦ θ (projIcc 0 1 zero_le_one (q w)), ?_, fun p ↦ ?_, ?_⟩
  · exact θ.continuous.comp (continuous_projIcc.comp hq)
  · obtain ⟨t, rfl⟩ := hθ p
    have hI : Icc (q x) (q z) ⊆ q '' univ :=
      isPreconnected_univ.intermediate_value (mem_univ _) (mem_univ _) hq.continuousOn
    have h01 : (t : ℝ) ∈ Icc (q x) (q z) := by
      simpa only [q, dist_self, zero_div, div_self hd.ne'] using t.property
    obtain ⟨w, -, hw⟩ := hI h01
    refine ⟨w, ?_⟩
    change θ (projIcc 0 1 zero_le_one (q w)) = _
    rw [hw, projIcc_val]
  · change θ (projIcc 0 1 zero_le_one (dist x x / dist x z)) = y
    rw [dist_self, zero_div, projIcc_left]
    exact θ.source

/-- There is a planar continuum such that for any two points a continuous surjection onto itself
maps the first one to the second one, and such that every homeomorphism has a dense set of
periodic points. -/
public theorem op4685 : PearlG25WeaklyHomogPlanarDensePeriodicPoints := by
  let e : RigidDendrite ≃ₜ range toPlane := isEmbedding_toPlane.toHomeomorph
  have h1 : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  have h2 : MetrizableSpace RigidDendrite := RigidDendrite.metrizableSpace
  have h3 : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have h6 : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  refine ⟨range toPlane, ⟨⟨e.injective.nontrivial, e.compactSpace,
    e.surjective.connectedSpace e.continuous, inferInstance⟩, inferInstance⟩, fun x y ↦ ?_,
    fun h ↦ ?_⟩
  · obtain ⟨f, hf, hs, hxy⟩ := exists_surjection (e.symm x) (e.symm y)
    refine ⟨e ∘ f ∘ e.symm, by fun_prop, e.surjective.comp (hs.comp e.symm.surjective), ?_⟩
    change e (f (e.symm x)) = y
    rw [hxy, e.apply_symm_apply]
  · have hr := RigidDendrite.rigidSpace.out ((e.trans h).trans e.symm)
    have : {x : range toPlane | ∃ n : ℕ, 0 < n ∧ h^[n] x = x} = univ := by
      refine eq_univ_of_forall fun x ↦ ⟨1, one_pos, ?_⟩
      have h7 := congrArg (fun k : RigidDendrite ≃ₜ RigidDendrite ↦ e (k (e.symm x))) hr
      simpa using h7
    rw [this]
    exact dense_univ

end TopologyByExample.OpenProblems.Resolved.RigidDendritePlane
