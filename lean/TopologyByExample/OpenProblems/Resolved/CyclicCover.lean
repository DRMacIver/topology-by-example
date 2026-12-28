/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EvenBundle
public import TopologyByExample.OpenProblems.Resolved.Tower
import TopologyByExample.OpenProblems.Resolved.Cross
import Mathlib.Tactic

/-!
# Loops in the infinite cyclic cover

Let `φ` and `a` be maps from `Y` to the circle with disjoint supports. For each `N` we define a map
from the tower of `φ` to the circle, which is equal to `a` on the sheets of level `N` over the zeros
of `φ` where the `N`-th coordinate is `1 / 2`, and is zero elsewhere. The infinite cyclic cover of
`φ` maps to the tower. In this cover we find loops such that the `j`-th loop has a turn for exactly
one of these maps. It follows that the bundle of halves over the tower, pulled back to the real
line, has a connected subset with two points in one fibre that differ on all these maps.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace unitInterval Filter

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

variable {Y : Type*} [TopologicalSpace Y] {φ a : C(Y, T)}

/-- The infinite cyclic cover of a map to the circle. -/
def Cyclic (φ : C(Y, T)) : Set (Y × ℝ) := {p | φ p.1 = (p.2 : T)}

/-- The map of the infinite cyclic cover to the tower. -/
def toTower (φ : C(Y, T)) : C(Cyclic φ, Tower φ) where
  toFun p := ⟨(p.val.1, fun n ↦ ((p.val.2 / 2 ^ n : ℝ) : T)), real_mem_tower p.property⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ((by fun_prop : Continuous fun p : Cyclic φ ↦ p.val.1).prodMk
      (continuous_pi fun n ↦ ?_)) _
    exact (AddCircle.continuous_mk' 1).comp (by fun_prop)

/-! ### The separating maps -/

/-- The map `a` on the sheets with coordinate `1 / 2`, and zero elsewhere. -/
def sep (h : ∀ y, φ y = 0 ∨ a y = 0) (N : ℕ) : C(Tower φ, T) where
  toFun p := open Classical in if p.val.2 N = ((1 / 2 : ℝ) : T) then a p.val.1 else 0
  continuous_toFun := by
    classical
    let F : Set T := {u | 2 ^ N • u = 0} \ {((1 / 2 : ℝ) : T)}
    have hF : IsClosed F := ((AddCircle.finite_torsion 1 (pow_pos two_pos N)).sdiff).isClosed
    let A : Set (Tower φ) := {p | p.val.2 N = ((1 / 2 : ℝ) : T)}
    let B : Set (Tower φ) := {p | p.val.2 N ∈ F} ∪ {p | a p.val.1 = 0}
    have hA : IsClosed A := isClosed_eq (by fun_prop) continuous_const
    have hN : Continuous fun p : Tower φ ↦ p.val.2 N := by fun_prop
    have hB : IsClosed B := (hF.preimage hN).union (isClosed_eq (by fun_prop) continuous_const)
    have hAB : A ∪ B = univ := by
      refine eq_univ_of_forall fun p ↦ ?_
      by_cases h1 : p ∈ A
      · exact Or.inl h1
      · refine Or.inr ((h p.val.1).imp (fun h2 ↦ ⟨?_, h1⟩) id)
        exact (Tower.two_pow p.property N).trans h2
    rw [← continuousOn_univ, ← hAB]
    refine ContinuousOn.union_of_isClosed ?_ ?_ hA hB
    · exact (by fun_prop : Continuous fun p : Tower φ ↦ a p.val.1).continuousOn.congr
        fun p hp ↦ ite_eq_left hp
    · refine (continuousOn_const (c := (0 : T))).congr fun p hp ↦ ?_
      rcases hp with hp | hp
      · exact ite_eq_right hp.2
      · by_cases h1 : p.val.2 N = ((1 / 2 : ℝ) : T)
        · exact (ite_eq_left h1).trans hp
        · exact ite_eq_right h1

theorem sep_of_eq (h : ∀ y, φ y = 0 ∨ a y = 0) {N : ℕ} {p : Tower φ}
    (hp : p.val.2 N = ((1 / 2 : ℝ) : T)) : sep h N p = a p.val.1 := by
  classical exact ite_eq_left hp

theorem sep_of_ne (h : ∀ y, φ y = 0 ∨ a y = 0) {N : ℕ} {p : Tower φ}
    (hp : p.val.2 N ≠ ((1 / 2 : ℝ) : T)) : sep h N p = 0 := by
  classical exact ite_eq_right hp

/-! ### Loops -/

theorem coe_int (k : ℤ) : ((k : ℝ) : T) = 0 :=
  (AddCircle.coe_eq_zero_iff 1).2 ⟨k, by simp⟩

/-- The points over a zero of the map. -/
def intPoint {o : Y} (ho : φ o = 0) (k : ℤ) : Cyclic φ := ⟨(o, k), ho.trans (coe_int k).symm⟩

theorem coe_eq_half {r : ℝ} : (r : T) = ((1 / 2 : ℝ) : T) ↔ ∃ z : ℤ, 2 * r = 2 * z + 1 := by
  rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
  refine exists_congr fun z ↦ ?_
  rw [zsmul_eq_mul]
  constructor <;> intro h <;> linarith

/-- An odd multiple of a power of two gives one half at exactly one level. -/
theorem coe_eq_half_iff {m : ℤ} (hm : Odd m) (j N : ℕ) :
    ((((m * 2 ^ j : ℤ) : ℝ) / 2 ^ N : ℝ) : T) = ((1 / 2 : ℝ) : T) ↔ N = j + 1 := by
  obtain ⟨c, rfl⟩ := hm
  rw [coe_eq_half]
  constructor
  · rintro ⟨z, hz⟩
    have h1 : (2 * c + 1) * 2 ^ (j + 1) = (2 * z + 1) * 2 ^ N := by
      have h2 : (2 : ℝ) ^ N ≠ 0 := by positivity
      field_simp at hz
      push_cast at hz
      have h3 : ((2 * c + 1) * 2 ^ (j + 1) : ℝ) = (2 * z + 1) * 2 ^ N := by
        rw [pow_succ]
        linarith
      exact_mod_cast h3
    rcases lt_trichotomy N (j + 1) with h | h | h
    · obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_lt h
      rw [hd, show N + d + 1 = (d + 1) + N by omega, pow_add _ (d + 1) N, ← mul_assoc] at h1
      have h2 := mul_right_cancel₀ (by positivity) h1
      rw [pow_succ] at h2
      have h3 : 2 * ((2 * c + 1) * 2 ^ d) = 2 * z + 1 := by linarith
      omega
    · exact h
    · obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_lt h
      rw [hd, show j + 1 + d + 1 = (d + 1) + (j + 1) by omega, pow_add _ (d + 1) (j + 1),
        ← mul_assoc] at h1
      have h2 := mul_right_cancel₀ (by positivity) h1
      rw [pow_succ] at h2
      have h3 : 2 * ((2 * z + 1) * 2 ^ d) = 2 * c + 1 := by linarith
      omega
  · rintro rfl
    refine ⟨c, ?_⟩
    push_cast
    rw [pow_succ]
    field_simp

/-- A loop with a turn shifts the points of a fibre by an odd number. -/
theorem exists_shift {o : Y} (ho : φ o = 0) (β : Path o o) (hβ : turn φ β ≠ 0) :
    ∃ m : ℤ, Odd m ∧ ∀ k : ℤ, Joined (intPoint ho k) (intPoint ho (k + m)) := by
  have h0 : φ.comp β.toContinuousMap 0 = ((0 : ℝ) : T) := by
    change φ (β 0) = _
    rw [β.source, ho, AddCircle.coe_zero]
  let θ : C(I, ℝ) := (AddCircle.isCoveringMap_coe (1 : ℝ)).liftPath (φ.comp β.toContinuousMap) 0 h0
  have hθ0 : θ 0 = 0 := (AddCircle.isCoveringMap_coe (1 : ℝ)).liftPath_zero _ _ h0
  have hθ (t : I) : ((θ t : ℝ) : T) = φ (β t) :=
    congrFun ((AddCircle.isCoveringMap_coe (1 : ℝ)).liftPath_lifts
      (φ.comp β.toContinuousMap) 0 h0) t
  obtain ⟨m, hm⟩ : ∃ m : ℤ, (m : ℝ) = θ 1 := by
    have h1 := hθ 1
    rw [β.target, ho, AddCircle.coe_eq_zero_iff] at h1
    obtain ⟨m, hm⟩ := h1
    exact ⟨m, by simpa using hm⟩
  have h2 : turn φ β = ((θ 1 / 2 : ℝ) : T) := by
    rw [turn_eq φ β (s := fun t ↦ ((θ t / 2 : ℝ) : T))
      ((AddCircle.continuous_mk' 1).comp (by fun_prop)) fun t ↦ ?_]
    · rw [hθ0, zero_div, AddCircle.coe_zero, sub_zero]
    · rw [← hθ, ← AddCircle.coe_nsmul]
      congr 1
      simp [mul_div_cancel₀]
  refine ⟨m, ?_, fun k ↦ ?_⟩
  · by_contra hodd
    obtain ⟨c, hc⟩ := Int.not_odd_iff_even.1 hodd
    refine hβ ?_
    rw [h2, ← hm, hc]
    convert coe_int c using 2
    push_cast
    ring
  · refine ⟨⟨⟨fun t ↦ ⟨(β t, k + θ t), ?_⟩, ?_⟩, ?_, ?_⟩⟩
    · change φ (β t) = ((k + θ t : ℝ) : T)
      rw [AddCircle.coe_add, coe_int, zero_add, hθ]
    · exact Continuous.subtype_mk (by fun_prop) _
    · refine Subtype.ext (Prod.ext β.source ?_)
      change (k : ℝ) + θ 0 = k
      rw [hθ0, add_zero]
    · refine Subtype.ext (Prod.ext β.target ?_)
      change (k : ℝ) + θ 1 = ((k + m : ℤ) : ℝ)
      rw [← hm]
      push_cast
      rfl

/-- There are loops in the infinite cyclic cover with a turn for exactly one separating map. -/
theorem exists_loop_cyclic (h : ∀ y, φ y = 0 ∨ a y = 0) {o : Y} (ho : φ o = 0) (α β : Path o o)
    (hα : ∀ t, φ (α t) = 0) (hβ : turn φ β ≠ 0) (j : ℕ) :
    ∃ γ : Path (intPoint ho 0) (intPoint ho 0),
      (turn ((sep h (j + 1)).comp (toTower φ)) γ = turn a α) ∧
      ∀ N, N ≠ j + 1 → turn ((sep h N).comp (toTower φ)) γ = 0 := by
  obtain ⟨m, hm, hshift⟩ := exists_shift ho β hβ
  have h1 (k : ℕ) : Joined (intPoint ho 0) (intPoint ho (m * k)) := by
    induction k with
    | zero => simpa using Joined.refl _
    | succ k ih =>
      have := ih.trans (hshift (m * k))
      rwa [show m * (k : ℤ) + m = m * ((k + 1 : ℕ) : ℤ) by push_cast; ring] at this
  have h2 := h1 (2 ^ j)
  rw [show m * ((2 ^ j : ℕ) : ℤ) = m * 2 ^ j by push_cast; rfl] at h2
  obtain ⟨δ⟩ := h2
  let A : Path (intPoint ho (m * 2 ^ j)) (intPoint ho (m * 2 ^ j)) :=
    { toFun := fun t ↦ ⟨(α t, (m * 2 ^ j : ℤ)), (hα t).trans (coe_int _).symm⟩
      continuous_toFun := Continuous.subtype_mk (by fun_prop) _
      source' := Subtype.ext (Prod.ext α.source rfl)
      target' := Subtype.ext (Prod.ext α.target rfl) }
  have hA (N : ℕ) : turn ((sep h N).comp (toTower φ)) ((δ.trans A).trans δ.symm) =
      turn ((sep h N).comp (toTower φ)) A := by
    rw [turn_trans, turn_trans, turn_symm]
    abel
  refine ⟨(δ.trans A).trans δ.symm, ?_, fun N hN ↦ ?_⟩
  · rw [hA]
    exact turn_congr _ _ _ _ fun t ↦ sep_of_eq h ((coe_eq_half_iff hm j (j + 1)).2 rfl)
  · rw [hA, ← turn_refl (0 : C(Y, T)) o]
    exact turn_congr _ _ _ _ fun t ↦ sep_of_ne h fun h3 ↦ hN ((coe_eq_half_iff hm j N).1 h3)

/-! ### The limit point -/

/-- The base point of the tower. -/
def towerPoint {o : Y} (ho : φ o = 0) : Tower φ := toTower φ (intPoint ho 0)

/-- A separating map vanishes at the base point. -/
theorem sep_towerPoint (h : ∀ y, φ y = 0 ∨ a y = 0) {o : Y} (ho : φ o = 0) (N : ℕ) :
    sep h N (towerPoint ho) = 0 := by
  refine sep_of_ne h fun h1 ↦ ?_
  obtain ⟨z, hz⟩ := coe_eq_half.1 h1
  have h2 : (0 : ℝ) = 2 * z + 1 := by simpa [intPoint] using hz
  have h3 : (0 : ℤ) = 2 * z + 1 := by exact_mod_cast h2
  omega

/-- A separating map as a based map. -/
def sepBased (h : ∀ y, φ y = 0 ∨ a y = 0) {o : Y} (ho : φ o = 0) (N : ℕ) :
    Based (towerPoint ho) := ⟨sep h N, sep_towerPoint h ho N⟩

/-- The bundle of halves over the tower, pulled back to the real line. -/
def LineCover {o : Y} (ho : φ o = 0) : Set (Total (towerPoint ho) × ℝ) :=
  {p | φ p.1.val.1.val.1 = (p.2 : T)}

theorem isClosed_cover {o : Y} (ho : φ o = 0) : IsClosed (LineCover ho) :=
  isClosed_eq (by fun_prop) ((AddCircle.continuous_mk' 1).comp continuous_snd)

/-- A connected set with two points in one fibre that differ on all separating maps. -/
theorem exists_isPreconnected [CompactSpace Y] (h : ∀ y, φ y = 0 ∨ a y = 0) {o : Y}
    (ho : φ o = 0) (α β : Path o o) (hα : ∀ t, φ (α t) = 0) (hβ : turn φ β ≠ 0) :
    ∃ (x x' : Total (towerPoint ho)) (Q : Set (Total (towerPoint ho) × ℝ)), IsPreconnected Q ∧
      Q ⊆ LineCover ho ∧ (x, 0) ∈ Q ∧ (x', 0) ∈ Q ∧ x.val.1 = towerPoint ho ∧
      (∀ N, x.val.2 (sepBased h ho N) = 0) ∧
      ∀ j, x'.val.2 (sepBased h ho (j + 1)) = turn a α := by
  have step (j : ℕ) (z : {z // (towerPoint ho, z) ∈ Total (towerPoint ho)}) :
      ∃ z' : {z // (towerPoint ho, z) ∈ Total (towerPoint ho)},
        JoinedIn (LineCover ho) (⟨_, z.property⟩, 0) (⟨_, z'.property⟩, 0) ∧
        z'.val (sepBased h ho (j + 1)) = z.val (sepBased h ho (j + 1)) + turn a α ∧
        ∀ N, N ≠ j + 1 → z'.val (sepBased h ho N) = z.val (sepBased h ho N) := by
    obtain ⟨γ, h1, h2⟩ := exists_loop_cyclic h ho α β hα hβ j
    obtain ⟨hz', q, hq⟩ := exists_lift (γ.map (toTower φ).continuous) z.property
    refine ⟨⟨_, hz'⟩, ⟨⟨⟨fun t ↦ (q t, (γ t).val.2), by fun_prop⟩, ?_, ?_⟩, fun t ↦ ?_⟩, ?_, ?_⟩
    · change (q 0, (γ 0).val.2) = _
      rw [q.source, γ.source]
      exact Prod.ext rfl (Int.cast_zero (R := ℝ))
    · change (q 1, (γ 1).val.2) = _
      rw [q.target, γ.target]
      exact Prod.ext rfl (Int.cast_zero (R := ℝ))
    · change φ (q t).val.1.val.1 = _
      rw [hq]
      exact (γ t).property
    · exact congrArg (z.val _ + ·) h1
    · exact fun N hN ↦ (congrArg (z.val _ + ·) (h2 N hN)).trans (add_zero _)
  choose f hf hf1 hf2 using step
  let S : ℕ → {z // (towerPoint ho, z) ∈ Total (towerPoint ho)} := Nat.rec ⟨0, base_mem⟩ f
  let s (j : ℕ) : Total (towerPoint ho) := ⟨_, (S j).property⟩
  have hS0 (j N : ℕ) (hN : j < N) : (S j).val (sepBased h ho N) = 0 := by
    induction j with
    | zero => rfl
    | succ j ih => exact (hf2 j (S j) N hN.ne').trans (ih (by omega))
  have hS1 (i j : ℕ) (hij : i < j) : (S j).val (sepBased h ho (i + 1)) = turn a α := by
    induction j with
    | zero => omega
    | succ j ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.1 hij with h1 | rfl
      · exact (hf2 j (S j) (i + 1) (by omega)).trans (ih h1)
      · exact (hf1 i (S i)).trans (by rw [hS0 i (i + 1) (Nat.lt_succ_self i), zero_add])
  have hj (j : ℕ) : JoinedIn (LineCover ho) (s 0, 0) (s j, 0) := by
    induction j with
    | zero =>
      exact JoinedIn.refl (show φ o = ((0 : ℝ) : T) by rw [ho, AddCircle.coe_zero])
    | succ j ih => exact ih.trans (hf j (S j))
  obtain ⟨x', hx'⟩ := exists_clusterPt_of_compactSpace (map s atTop)
  have hlim {F : Set (Total (towerPoint ho))} (hF : IsClosed F) (hs : ∀ᶠ j in atTop, s j ∈ F) :
      x' ∈ F := isClosed_iff_clusterPt.1 hF x' (hx'.mono (le_principal_iff.2 hs))
  let P : Set (Total (towerPoint ho) × ℝ) := pathComponentIn (LineCover ho) (s 0, 0)
  have hP : IsPathConnected P := isPathConnected_pathComponentIn (hj 0).source_mem
  refine ⟨s 0, x', closure P, hP.isConnected.isPreconnected.closure,
    closure_minimal pathComponentIn_subset (isClosed_cover ho), subset_closure (hj 0), ?_, rfl,
    fun N ↦ rfl, fun i ↦ ?_⟩
  · exact hlim (F := {x | (x, (0 : ℝ)) ∈ closure P}) (isClosed_closure.preimage (by fun_prop))
      (Eventually.of_forall fun j ↦ subset_closure (hj j))
  · refine hlim (F := {x | x.val.2 (sepBased h ho (i + 1)) = turn a α})
      (isClosed_eq (by fun_prop) continuous_const) ?_
    filter_upwards [eventually_gt_atTop i] with j hij using hS1 i j hij

/-- Two points with different values of all separating maps do not lie in a compact connected
subset of the cover. -/
theorem exists_eq_zero (h : ∀ y, φ y = 0 ∨ a y = 0) {o : Y} (ho : φ o = 0)
    {x x' : Total (towerPoint ho)} {K : Set (Total (towerPoint ho) × ℝ)} (hK : IsCompact K)
    (hKc : IsPreconnected K) (hKC : K ⊆ LineCover ho) (hx : (x, 0) ∈ K) (hx' : (x', 0) ∈ K)
    (h1 : x.val.1 = towerPoint ho) (h2 : ∀ N, x.val.2 (sepBased h ho N) = 0) :
    ∃ j, x'.val.2 (sepBased h ho (j + 1)) = 0 := by
  obtain ⟨r, hr⟩ := (hK.image continuous_snd).isBounded.exists_norm_le
  obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt r (one_lt_two (α := ℝ))
  have hb (p : Total (towerPoint ho) × ℝ) (hp : p ∈ K) : |p.2| < 2 ^ j :=
    (hr p.2 ⟨p, hp, rfl⟩).trans_lt hj
  -- on the set the coordinate of level `j + 1` is given by the real coordinate
  let g (p : Total (towerPoint ho) × ℝ) : T :=
    p.1.val.1.val.2 (j + 1) - ((p.2 / 2 ^ (j + 1) : ℝ) : T)
  have hg : Continuous g := by
    refine Continuous.sub (by fun_prop) ((AddCircle.continuous_mk' 1).comp (by fun_prop))
  let F : Set T := {u | 2 ^ (j + 1) • u = 0}
  have hF : F.Finite := AddCircle.finite_torsion 1 (pow_pos two_pos _)
  have hgF : MapsTo g K F := fun p hp ↦ by
    have h3 : φ p.1.val.1.val.1 = (p.2 : T) := hKC hp
    change 2 ^ (j + 1) • (p.1.val.1.val.2 (j + 1) - ((p.2 / 2 ^ (j + 1) : ℝ) : T)) = 0
    rw [smul_sub, Tower.two_pow p.1.val.1.property, h3, ← AddCircle.coe_nsmul, nsmul_eq_mul]
    push_cast
    rw [mul_div_cancel₀ _ (by positivity), sub_self]
  have hg0 (p : Total (towerPoint ho) × ℝ) (hp : p ∈ K) : g p = 0 := by
    rw [hKc.constant_of_mapsTo hF.isDiscrete hg.continuousOn hgF hp hx]
    change x.val.1.val.2 (j + 1) - ((0 / 2 ^ (j + 1) : ℝ) : T) = 0
    rw [h1]
    change (((0 : ℤ) / 2 ^ (j + 1) : ℝ) : T) - ((0 / 2 ^ (j + 1) : ℝ) : T) = 0
    rw [Int.cast_zero, sub_self]
  have hsep (p : Total (towerPoint ho) × ℝ) (hp : p ∈ K) : sep h (j + 1) p.1.val.1 = 0 := by
    refine sep_of_ne h fun h3 ↦ ?_
    have h4 : ((p.2 / 2 ^ (j + 1) : ℝ) : T) = ((1 / 2 : ℝ) : T) := by
      rw [← h3]
      exact (sub_eq_zero.1 (hg0 p hp)).symm
    obtain ⟨z, hz⟩ := coe_eq_half.1 h4
    have h5 : p.2 = 2 ^ j * (2 * z + 1) := by
      rw [← hz, pow_succ]
      field_simp
    have h6 := hb p hp
    rw [h5, abs_mul, abs_of_pos (by positivity)] at h6
    have h7 : |(2 * z + 1 : ℝ)| < 1 := by
      have h8 : (0 : ℝ) < 2 ^ j := by positivity
      nlinarith
    have h8 : |2 * z + 1| < 1 := by exact_mod_cast h7
    have h9 := Int.abs_lt_one_iff.1 h8
    omega
  refine ⟨j, ?_⟩
  rw [← h2 (j + 1)]
  refine eq_of_torsion_map hKc (f := fun p ↦ p.1.val.2 (sepBased h ho (j + 1)))
    (Continuous.continuousOn (by fun_prop)) (fun p hp ↦ ?_) hx' hx
  exact (p.1.property.2 _).trans (hsep p hp)

end TopologyByExample.OpenProblems.Resolved.EvenCovers
