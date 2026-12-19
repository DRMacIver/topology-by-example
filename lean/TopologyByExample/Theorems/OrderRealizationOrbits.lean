/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.OrderRealizationCW
public import TopologyByExample.Spaces.TinyBundle020

/-!
# Homeomorphisms of the realization of a finite order complex

For a cell (chain) `s` of the order complex of a finite partial order `α` and a self-map `τ` of
the closed corner simplex that fixes every point of its boundary, the *cone map* of `τ`
rescales the barycentric weights on `s` of a point `w` by `τ`, keeping their total mass and the
weights off `s`. When `τ` is a continuous bijection, the cone map is a homeomorphism of
`McCord.Realization α`; it fixes every point whose support does not contain `s`, in particular
every vertex.

The maps `τ` used are conjugates, by the homeomorphism `ballHomeo` of the corner simplex with
the unit ball, of the *push* `z ↦ z + (1 - ‖z‖) • u` of the closed unit ball, which fixes the unit
sphere and moves `0` to `u`. Pushing along the segment from `0` to `u` gives an isotopy from the
identity. Consequently:

* `exists_isotopy`: every point is the image of one of finitely many representatives under a
  homeomorphism that fixes every vertex and is isotopic to the identity through such
  homeomorphisms;
* `finitelyManyOrbitsSpace`: the realization has finitely many homeomorphism orbits;
* `finiteStabilizerOrbits_of_card_support`: the stabilizer of a vertex has finitely many orbits.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.McCord.Realization

universe u

/-! ### Pushing the closed unit ball -/

section Push

variable {n : ℕ}

/-- The push of the closed unit ball towards `u`: it fixes the unit sphere and sends `0` to
`u`. -/
def push (u z : Fin n → ℝ) : Fin n → ℝ := z + (1 - ‖z‖) • u

theorem continuous_push : Continuous fun p : (Fin n → ℝ) × (Fin n → ℝ) ↦ push p.1 p.2 := by
  unfold push
  fun_prop

theorem push_zero_left (z : Fin n → ℝ) : push 0 z = z := by simp [push]

theorem push_zero_right (u : Fin n → ℝ) : push u 0 = u := by simp [push]

theorem push_of_norm_eq_one (u : Fin n → ℝ) {z : Fin n → ℝ} (hz : ‖z‖ = 1) : push u z = z := by
  simp [push, hz]

theorem norm_push_le {u z : Fin n → ℝ} (hu : ‖u‖ ≤ 1) (hz : ‖z‖ ≤ 1) : ‖push u z‖ ≤ 1 := by
  have h₁ : 0 ≤ 1 - ‖z‖ := by linarith
  calc ‖z + (1 - ‖z‖) • u‖ ≤ ‖z‖ + ‖(1 - ‖z‖) • u‖ := norm_add_le _ _
    _ = ‖z‖ + (1 - ‖z‖) * ‖u‖ := by rw [norm_smul, Real.norm_of_nonneg h₁]
    _ ≤ ‖z‖ + (1 - ‖z‖) * 1 := by have := mul_le_mul_of_nonneg_left hu h₁; linarith
    _ = 1 := by ring

theorem push_injective {u : Fin n → ℝ} (hu : ‖u‖ < 1) : Function.Injective (push u) := by
  intro z z' h
  have h₁ : z - z' = (‖z‖ - ‖z'‖) • u := by
    simp only [push] at h
    linear_combination (norm := module) h
  have h₂ : ‖z - z'‖ ≤ ‖z - z'‖ * ‖u‖ := by
    calc ‖z - z'‖ = |‖z‖ - ‖z'‖| * ‖u‖ := by rw [h₁, norm_smul, Real.norm_eq_abs]
      _ ≤ ‖z - z'‖ * ‖u‖ :=
        mul_le_mul_of_nonneg_right (abs_norm_sub_norm_le z z') (norm_nonneg u)
  have h₃ : ‖z - z'‖ = 0 := by
    have := norm_nonneg (z - z')
    nlinarith [norm_nonneg u]
  exact sub_eq_zero.mp (norm_eq_zero.mp h₃)

theorem exists_push_eq (u : Fin n → ℝ) {v : Fin n → ℝ} (hv : ‖v‖ ≤ 1) :
    ∃ z, ‖z‖ ≤ 1 ∧ push u z = v := by
  let φ : ℝ → ℝ := fun r ↦ ‖v - (1 - r) • u‖ - r
  have hc : ContinuousOn φ (Icc 0 1) := by
    apply Continuous.continuousOn
    fun_prop
  have h₀ : 0 ≤ φ 0 := by
    simp only [φ, sub_zero, one_smul]
    exact norm_nonneg _
  have h₁ : φ 1 ≤ 0 := by
    simp only [φ, sub_self, zero_smul, sub_zero]
    linarith
  obtain ⟨r, hr, hφ⟩ := intermediate_value_Icc' zero_le_one hc ⟨h₁, h₀⟩
  have hn : ‖v - (1 - r) • u‖ = r := by
    simp only [φ] at hφ
    linarith
  refine ⟨v - (1 - r) • u, by rw [hn]; exact hr.2, ?_⟩
  simp only [push, hn]
  abel

end Push

/-! ### Sliding the corner simplex -/

section Slide

variable {n : ℕ}

theorem closedCorner_subset_closure (n : ℕ) : closedCorner n ⊆ closure (corner n) := by
  intro y hy
  obtain ⟨c, hc⟩ := corner_nonempty n
  have hmem : ∀ t : ℝ, 0 < t → t ≤ 1 → y + t • (c - y) ∈ corner n := by
    intro t ht ht1
    have hy' : y + t • (c - y) = (1 - t) • y + t • c := by module
    rw [hy']
    refine ⟨fun i ↦ ?_, ?_⟩
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      have := hy.1 i
      have := hc.1 i
      nlinarith
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
        ← Finset.mul_sum]
      have := hy.2
      have := hc.2
      nlinarith
  have hlim : Tendsto (fun t : ℝ ↦ y + t • (c - y)) (𝓝[>] 0) (𝓝 y) := by
    have : Tendsto (fun t : ℝ ↦ y + t • (c - y)) (𝓝 0) (𝓝 (y + (0 : ℝ) • (c - y))) :=
      (continuous_const.add (continuous_id.smul continuous_const)).tendsto 0
    rw [zero_smul, add_zero] at this
    exact this.mono_left nhdsWithin_le_nhds
  refine mem_closure_of_tendsto hlim ?_
  filter_upwards [Ioc_mem_nhdsGT (zero_lt_one' ℝ)] with t ht using hmem t ht.1 ht.2

theorem closure_corner_eq (n : ℕ) : closure (corner n) = closedCorner n :=
  (closure_corner_subset n).antisymm (closedCorner_subset_closure n)

theorem ballHomeo_mem_closedBall {y : Fin n → ℝ} (hy : y ∈ closedCorner n) :
    ballHomeo n y ∈ closedBall (0 : Fin n → ℝ) 1 := by
  rw [← ballHomeo_closure n]
  exact ⟨y, closedCorner_subset_closure n hy, rfl⟩

theorem ballHomeo_mem_sphere {y : Fin n → ℝ} (hy : y ∈ closedCorner n) (hy' : y ∉ corner n) :
    ballHomeo n y ∈ sphere (0 : Fin n → ℝ) 1 := by
  rw [← ballHomeo_frontier n]
  refine ⟨y, ?_, rfl⟩
  rw [frontier, (isOpen_corner n).interior_eq]
  exact ⟨closedCorner_subset_closure n hy, hy'⟩

theorem ballHomeo_symm_mem {z : Fin n → ℝ} (hz : ‖z‖ ≤ 1) :
    (ballHomeo n).symm z ∈ closedCorner n := by
  rw [← closure_corner_eq]
  exact (symm_mem_iff (ballHomeo_closure n)).2 (mem_closedBall_zero_iff.2 hz)

/-- The slide of the corner simplex: the push of the unit ball, conjugated by `ballHomeo`. -/
def slide (u y : Fin n → ℝ) : Fin n → ℝ := (ballHomeo n).symm (push u (ballHomeo n y))

theorem slide_zero (y : Fin n → ℝ) : slide 0 y = y := by
  simp [slide, push_zero_left]

theorem slide_center (u : Fin n → ℝ) : slide u ((ballHomeo n).symm 0) = (ballHomeo n).symm u := by
  simp [slide, push_zero_right]

theorem slide_mem {u y : Fin n → ℝ} (hu : ‖u‖ ≤ 1) (hy : y ∈ closedCorner n) :
    slide u y ∈ closedCorner n :=
  ballHomeo_symm_mem (norm_push_le hu (mem_closedBall_zero_iff.1 (ballHomeo_mem_closedBall hy)))

theorem slide_of_not_mem (u : Fin n → ℝ) {y : Fin n → ℝ} (hy : y ∈ closedCorner n)
    (hy' : y ∉ corner n) : slide u y = y := by
  simp [slide, push_of_norm_eq_one u (mem_sphere_zero_iff_norm.1 (ballHomeo_mem_sphere hy hy'))]

theorem slide_injective {u : Fin n → ℝ} (hu : ‖u‖ < 1) : Function.Injective (slide u) :=
  (ballHomeo n).symm.injective.comp ((push_injective hu).comp (ballHomeo n).injective)

theorem slide_surjOn (u : Fin n → ℝ) :
    SurjOn (slide u) (closedCorner n) (closedCorner n) := by
  intro y hy
  obtain ⟨z, hz, hpz⟩ := exists_push_eq u
    (mem_closedBall_zero_iff.1 (ballHomeo_mem_closedBall hy))
  refine ⟨(ballHomeo n).symm z, ballHomeo_symm_mem hz, ?_⟩
  simp [slide, hpz]

end Slide

/-! ### Cone maps -/

section Cone

variable {α : Type u} [PartialOrder α] [Fintype α] {n : ℕ} (s : Cell α n)

theorem sum_coeff (x : Fin n → ℝ) : ∑ j, coeff x j = 1 := by
  simp [coeff, Fin.sum_cons]

omit [Fintype α] in
theorem affine_le_one [Finite α] {x : Fin n → ℝ} (hx : x ∈ closedCorner n) (a : α) :
    affine s x a ≤ 1 := by
  have := Fintype.ofFinite α
  rw [← sum_affine s x]
  exact Finset.single_le_sum (fun b _ ↦ (affine_mem s hx).1 b) (Finset.mem_univ a)

/-- The total weight of a point on the vertices of a cell. -/
def cellMass (w : Realization α) : ℝ := ∑ j, w.val (enum s j)

/-- The normalized corner coordinates of a point relative to a cell. -/
def cellCoords (w : Realization α) : Fin n → ℝ := fun i ↦ w.val (enum s i.succ) / cellMass s w

open Classical in
/-- The weights of a point off a cell. -/
def offPart (w : Realization α) : α → ℝ := fun a ↦ if a ∈ s.val then 0 else w.val a

/-- A self-map of the closed corner simplex fixing its boundary. -/
def IsConeFun (τ : (Fin n → ℝ) → Fin n → ℝ) : Prop :=
  MapsTo τ (closedCorner n) (closedCorner n) ∧ ∀ y ∈ closedCorner n, y ∉ corner n → τ y = y

/-- The weights of the cone map of `τ`. -/
def coneVal (τ : (Fin n → ℝ) → Fin n → ℝ) (w : Realization α) : α → ℝ :=
  fun a ↦ cellMass s w * affine s (τ (cellCoords s w)) a + offPart s w a

theorem cellMass_nonneg (w : Realization α) : 0 ≤ cellMass s w :=
  Finset.sum_nonneg fun _ _ ↦ w.property.1 _

theorem continuous_cellMass : Continuous (cellMass s (α := α)) :=
  continuous_finsetSum _ fun j _ ↦ continuous_weight (α := α) (enum s j : α)

theorem continuous_offPart (a : α) : Continuous fun w : Realization α ↦ offPart s w a := by
  by_cases ha : a ∈ s.val
  · simp only [offPart, ha, ↓reduceIte]
    exact continuous_const
  · simp only [offPart, ha, ↓reduceIte]
    exact continuous_weight (α := α) a

theorem enum_eq_zero_of_cellMass {w : Realization α} (hm : cellMass s w = 0) (j : Fin (n + 1)) :
    w.val (enum s j) = 0 :=
  (Finset.sum_eq_zero_iff_of_nonneg fun _ _ ↦ w.property.1 _).1 hm j (Finset.mem_univ j)

theorem cellMass_mul_coeff (w : Realization α) (j : Fin (n + 1)) :
    cellMass s w * coeff (cellCoords s w) j = w.val (enum s j) := by
  by_cases hm : cellMass s w = 0
  · rw [hm, zero_mul, enum_eq_zero_of_cellMass s hm j]
  induction j using Fin.cases with
  | zero =>
    have h₁ : cellMass s w = w.val (enum s 0) + ∑ i : Fin n, w.val (enum s i.succ) :=
      Fin.sum_univ_succ _
    simp only [coeff, Fin.cons_zero, cellCoords, ← Finset.sum_div]
    field_simp
    linarith
  | succ i =>
    simp only [coeff, Fin.cons_succ, cellCoords]
    field_simp

theorem cellCoords_mem (w : Realization α) : cellCoords s w ∈ closedCorner n := by
  by_cases hm : cellMass s w = 0
  · have : cellCoords s w = 0 := by funext i; simp [cellCoords, hm]
    rw [this]
    exact zero_mem_closedCorner n
  have hpos : 0 < cellMass s w := lt_of_le_of_ne (cellMass_nonneg s w) (Ne.symm hm)
  refine ⟨fun i ↦ div_nonneg (w.property.1 _) hpos.le, ?_⟩
  have h₀ := cellMass_mul_coeff s w 0
  have h₁ : 0 ≤ coeff (cellCoords s w) 0 := by
    by_contra h
    have : cellMass s w * coeff (cellCoords s w) 0 < 0 := mul_neg_of_pos_of_neg hpos (by linarith)
    linarith [w.property.1 (enum s 0 : α)]
  simpa [coeff] using h₁

theorem offPart_nonneg (w : Realization α) (a : α) : 0 ≤ offPart s w a := by
  unfold offPart
  split_ifs
  · exact le_rfl
  · exact w.property.1 a

theorem cellMass_eq (w : Realization α) : cellMass s w = ∑ a ∈ s.val, w.val a := by
  classical
  have h₁ : ∑ j, w.val (enum s j) = ∑ a : s.val, w.val a :=
    (enum s).sum_comp (fun a : s.val ↦ w.val a)
  rw [cellMass, h₁, Finset.sum_coe_sort s.val (fun a ↦ w.val a)]

theorem sum_offPart (w : Realization α) : ∑ a, offPart s w a = 1 - cellMass s w := by
  classical
  have h₁ : ∀ a, w.val a = (if a ∈ s.val then w.val a else 0) + offPart s w a := by
    intro a
    by_cases ha : a ∈ s.val <;> simp [offPart, ha]
  have h₂ : ∑ a, w.val a = 1 := w.property.2.1
  rw [Finset.sum_congr rfl fun a _ ↦ h₁ a, Finset.sum_add_distrib, Finset.sum_ite_mem,
    Finset.univ_inter, ← cellMass_eq] at h₂
  linarith

theorem coneVal_eq_self {τ : (Fin n → ℝ) → Fin n → ℝ} {w : Realization α}
    (h : τ (cellCoords s w) = cellCoords s w) : coneVal s τ w = w.val := by
  funext a
  by_cases ha : a ∈ s.val
  · obtain ⟨j, hj⟩ := (enum s).surjective ⟨a, ha⟩
    have hoff : offPart s w a = 0 := by simp [offPart, ha]
    rw [coneVal, hoff, add_zero, h, show a = enum s j from congrArg Subtype.val hj.symm,
      affine_enum, cellMass_mul_coeff]
  · simp [coneVal, offPart, ha, affine_of_not_mem s _ ha]

theorem coneVal_of_cellMass_eq_zero (τ : (Fin n → ℝ) → Fin n → ℝ) {w : Realization α}
    (hm : cellMass s w = 0) : coneVal s τ w = w.val := by
  funext a
  by_cases ha : a ∈ s.val
  · obtain ⟨j, hj⟩ := (enum s).surjective ⟨a, ha⟩
    have hoff : offPart s w a = 0 := by simp [offPart, ha]
    rw [coneVal, hoff, hm, show a = enum s j from congrArg Subtype.val hj.symm,
      enum_eq_zero_of_cellMass s hm]
    ring
  · simp [coneVal, offPart, ha, affine_of_not_mem s _ ha]

/-- Either every vertex of the cell has positive weight, or the cone map fixes the point. -/
theorem coneVal_cases {τ : (Fin n → ℝ) → Fin n → ℝ} (hτ : IsConeFun τ) (w : Realization α) :
    (∀ c ∈ s.val, 0 < w.val c) ∨ coneVal s τ w = w.val := by
  by_cases hall : ∀ c ∈ s.val, 0 < w.val c
  · exact Or.inl hall
  right
  by_cases hm : cellMass s w = 0
  · exact coneVal_of_cellMass_eq_zero s τ hm
  push Not at hall
  obtain ⟨c, hc, hc0⟩ := hall
  have hc0' : w.val c = 0 := le_antisymm hc0 (w.property.1 c)
  obtain ⟨j, hj⟩ := (enum s).surjective ⟨c, hc⟩
  have hcj : w.val (enum s j) = 0 := by rw [hj]; exact hc0'
  have hnot : cellCoords s w ∉ corner n := by
    intro hcorner
    have h₁ := cellMass_mul_coeff s w j
    rw [hcj] at h₁
    rcases mul_eq_zero.1 h₁ with h | h
    · exact hm h
    · exact (coeff_pos hcorner j).ne' h
  exact coneVal_eq_self s (hτ.2 _ (cellCoords_mem s w) hnot)

theorem coneVal_mem {τ : (Fin n → ℝ) → Fin n → ℝ} (hτ : IsConeFun τ) (w : Realization α) :
    (∀ a, 0 ≤ coneVal s τ w a) ∧ (∑ a, coneVal s τ w a) = 1 ∧
      ∀ ⦃a b⦄, 0 < coneVal s τ w a → 0 < coneVal s τ w b → a ≤ b ∨ b ≤ a := by
  have hy := hτ.1 (cellCoords_mem s w)
  refine ⟨fun a ↦ add_nonneg (mul_nonneg (cellMass_nonneg s w) ((affine_mem s hy).1 a))
    (offPart_nonneg s w a), ?_, ?_⟩
  · simp only [coneVal, Finset.sum_add_distrib, ← Finset.mul_sum, sum_affine, sum_offPart]
    ring
  · rcases coneVal_cases s hτ w with hall | heq
    · have hpos : ∀ a, 0 < coneVal s τ w a → 0 < w.val a := by
        intro a ha
        by_cases has : a ∈ s.val
        · exact hall a has
        · simpa [coneVal, offPart, has, affine_of_not_mem s _ has] using ha
      exact fun a b ha hb ↦ w.property.2.2 (hpos a ha) (hpos b hb)
    · rw [heq]
      exact fun a b ha hb ↦ w.property.2.2 ha hb

/-- The cone map of `τ` on the cell `s`. -/
def cone {τ : (Fin n → ℝ) → Fin n → ℝ} (hτ : IsConeFun τ) (w : Realization α) : Realization α :=
  ⟨coneVal s τ w, coneVal_mem s hτ w⟩

theorem cone_val {τ : (Fin n → ℝ) → Fin n → ℝ} (hτ : IsConeFun τ) (w : Realization α) :
    (cone s hτ w).val = coneVal s τ w := rfl

theorem cellMass_cone {τ : (Fin n → ℝ) → Fin n → ℝ} (hτ : IsConeFun τ) (w : Realization α) :
    cellMass s (cone s hτ w) = cellMass s w := by
  simp only [cellMass, cone_val, coneVal, affine_enum, offPart, (enum s _).property, ↓reduceIte,
    add_zero, ← Finset.mul_sum, sum_coeff, mul_one]

theorem cellCoords_cone {τ : (Fin n → ℝ) → Fin n → ℝ} (hτ : IsConeFun τ) {w : Realization α}
    (hm : cellMass s w ≠ 0) : cellCoords s (cone s hτ w) = τ (cellCoords s w) := by
  funext i
  simp only [cellCoords, cellMass_cone, cone_val, coneVal, affine_enum, offPart,
    (enum s _).property, ↓reduceIte, add_zero, coeff, Fin.cons_succ]
  field_simp

theorem offPart_cone {τ : (Fin n → ℝ) → Fin n → ℝ} (hτ : IsConeFun τ) (w : Realization α) :
    offPart s (cone s hτ w) = offPart s w := by
  funext a
  by_cases ha : a ∈ s.val
  · simp [offPart, ha]
  · simp [offPart, ha, cone_val, coneVal, affine_of_not_mem s _ ha]

theorem cone_cone {τ τ' : (Fin n → ℝ) → Fin n → ℝ} (hτ : IsConeFun τ) (hτ' : IsConeFun τ')
    (h : ∀ y ∈ closedCorner n, τ' (τ y) = y) (w : Realization α) :
    cone s hτ' (cone s hτ w) = w := by
  apply Subtype.ext
  by_cases hm : cellMass s w = 0
  · have h₁ : cone s hτ w = w := Subtype.ext (coneVal_of_cellMass_eq_zero s τ hm)
    rw [h₁]
    exact coneVal_of_cellMass_eq_zero s τ' hm
  rw [cone_val]
  have h₂ : coneVal s τ' (cone s hτ w) = coneVal s id w := by
    funext a
    simp only [coneVal, cellMass_cone, cellCoords_cone s hτ hm, offPart_cone,
      h _ (cellCoords_mem s w), id]
  rw [h₂, coneVal_eq_self s rfl]

theorem cone_eq_self {τ : (Fin n → ℝ) → Fin n → ℝ} (hτ : IsConeFun τ) {w : Realization α}
    (hw : ¬∀ c ∈ s.val, 0 < w.val c) : cone s hτ w = w :=
  Subtype.ext ((coneVal_cases s hτ w).resolve_left hw)

theorem continuous_cone {P : Type*} [TopologicalSpace P] (τ : P → (Fin n → ℝ) → Fin n → ℝ)
    (hτ : ∀ p, IsConeFun (τ p)) (hc : Continuous fun q : P × (Fin n → ℝ) ↦ τ q.1 q.2) :
    Continuous fun q : P × Realization α ↦ cone s (hτ q.1) q.2 := by
  apply Continuous.subtype_mk
  refine continuous_pi fun a ↦ ?_
  refine Continuous.add ?_ ((continuous_offPart s a).comp continuous_snd)
  rw [continuous_iff_continuousAt]
  rintro ⟨p₀, w₀⟩
  by_cases hm : cellMass s w₀ = 0
  · have h₀ : Tendsto (fun q : P × Realization α ↦ cellMass s q.2) (𝓝 (p₀, w₀)) (𝓝 0) := by
      rw [← hm]
      exact ((continuous_cellMass s).comp continuous_snd).tendsto _
    have hb : IsBoundedUnder (· ≤ ·) (𝓝 (p₀, w₀))
        (norm ∘ fun q : P × Realization α ↦ affine s (τ q.1 (cellCoords s q.2)) a) := by
      refine isBoundedUnder_of ⟨1, fun q ↦ ?_⟩
      have hy := (hτ q.1).1 (cellCoords_mem s q.2)
      simp only [Function.comp_apply, Real.norm_eq_abs,
        abs_of_nonneg ((affine_mem s hy).1 a)]
      exact affine_le_one s hy a
    have := h₀.zero_mul_isBoundedUnder_le hb
    simp only [ContinuousAt, hm, zero_mul]
    exact this
  · have hcoords : ContinuousAt (fun w : Realization α ↦ cellCoords s w) w₀ := by
      refine continuousAt_pi.2 fun i ↦ ?_
      exact ((continuous_weight (α := α) (enum s i.succ : α)).continuousAt).div
        (continuous_cellMass s).continuousAt hm
    have h₁ : ContinuousAt (fun q : P × Realization α ↦ (q.1, cellCoords s q.2)) (p₀, w₀) :=
      continuousAt_fst.prodMk
        (ContinuousAt.comp (g := fun w ↦ cellCoords s w) (f := Prod.snd) hcoords continuousAt_snd)
    have h₂ : ContinuousAt (fun q : P × Realization α ↦ τ q.1 (cellCoords s q.2)) (p₀, w₀) :=
      hc.continuousAt.comp h₁
    exact ((continuous_cellMass s).continuousAt.comp continuousAt_snd).mul
      (((continuous_apply a).comp (continuous_affine s)).continuousAt.comp h₂)

end Cone

/-! ### Homeomorphisms, isotopies and orbits -/

section Isotopy

variable {α : Type u} [PartialOrder α] [Fintype α] {n : ℕ} (s : Cell α n)

theorem isConeFun_slide {u : Fin n → ℝ} (hu : ‖u‖ ≤ 1) : IsConeFun (slide u) :=
  ⟨fun _ hy ↦ slide_mem hu hy, fun _ hy hy' ↦ slide_of_not_mem u hy hy'⟩

open Classical in
/-- A set-theoretic inverse of the slide on the closed corner simplex. -/
def unslide (u y : Fin n → ℝ) : Fin n → ℝ :=
  if y ∈ closedCorner n then Function.invFunOn (slide u) (closedCorner n) y else y

theorem unslide_mem (u : Fin n → ℝ) {y : Fin n → ℝ} (hy : y ∈ closedCorner n) :
    unslide u y ∈ closedCorner n := by
  simp only [unslide, hy, ↓reduceIte]
  exact Function.invFunOn_mem (slide_surjOn u hy)

theorem slide_unslide (u : Fin n → ℝ) {y : Fin n → ℝ} (hy : y ∈ closedCorner n) :
    slide u (unslide u y) = y := by
  simp only [unslide, hy, ↓reduceIte]
  exact Function.invFunOn_eq (slide_surjOn u hy)

theorem unslide_slide {u : Fin n → ℝ} (hu : ‖u‖ < 1) {y : Fin n → ℝ}
    (hy : y ∈ closedCorner n) : unslide u (slide u y) = y :=
  slide_injective hu (slide_unslide u (slide_mem hu.le hy))

theorem isConeFun_unslide {u : Fin n → ℝ} (hu : ‖u‖ < 1) : IsConeFun (unslide u) := by
  refine ⟨fun _ hy ↦ unslide_mem u hy, fun y hy hy' ↦ ?_⟩
  conv_lhs => rw [← slide_of_not_mem u hy hy']
  exact unslide_slide hu hy

theorem continuous_slide (u : Fin n → ℝ) : Continuous (slide u) :=
  (ballHomeo n).symm.continuous.comp
    (continuous_push.comp (continuous_const.prodMk (ballHomeo n).continuous))

theorem continuous_slide_family (u : Fin n → ℝ) :
    Continuous fun q : I × (Fin n → ℝ) ↦ slide ((q.1 : ℝ) • u) q.2 :=
  (ballHomeo n).symm.continuous.comp (continuous_push.comp
    (((continuous_subtypeVal.comp continuous_fst).smul continuous_const).prodMk
      ((ballHomeo n).continuous.comp continuous_snd)))

theorem continuous_cone_slide (u : Fin n → ℝ) (hu : ‖u‖ ≤ 1) :
    Continuous (cone s (α := α) (isConeFun_slide hu)) :=
  (continuous_cone s (fun _ : Unit ↦ slide u) (fun _ ↦ isConeFun_slide hu)
    ((continuous_slide u).comp continuous_snd)).comp
    ((continuous_const (y := ())).prodMk continuous_id)

/-- The cone map of a slide, as a homeomorphism. -/
def coneHomeo {u : Fin n → ℝ} (hu : ‖u‖ < 1) : Realization α ≃ₜ Realization α :=
  haveI : CompactSpace (Realization α) := compactSpace_realization
  haveI : T2Space (Realization α) := t2Space
  Continuous.homeoOfEquivCompactToT2
    (f := ⟨cone s (isConeFun_slide hu.le), cone s (isConeFun_unslide hu),
      cone_cone s _ _ fun _ hy ↦ unslide_slide hu hy,
      cone_cone s _ _ fun _ hy ↦ slide_unslide u hy⟩)
    (continuous_cone_slide s u hu.le)

theorem coneHomeo_apply {u : Fin n → ℝ} (hu : ‖u‖ < 1) (w : Realization α) :
    coneHomeo s hu w = cone s (isConeFun_slide hu.le) w := rfl

theorem cellMass_point {y : Fin n → ℝ} (hy : y ∈ closedCorner n) :
    cellMass s (point s y) = 1 := by
  simp only [cellMass, point_val s hy, affine_enum, sum_coeff]

theorem cellCoords_point {y : Fin n → ℝ} (hy : y ∈ closedCorner n) :
    cellCoords s (point s y) = y := by
  funext i
  simp only [cellCoords, cellMass_point s hy, div_one, point_val s hy, affine_enum, coeff,
    Fin.cons_succ]

theorem offPart_point {y : Fin n → ℝ} (hy : y ∈ closedCorner n) (a : α) :
    offPart s (point s y) a = 0 := by
  by_cases ha : a ∈ s.val
  · simp [offPart, ha]
  · simp [offPart, ha, point_val s hy, affine_of_not_mem s _ ha]

/-- The representative of the open cell of a chain: its centre in corner coordinates. -/
def rep (p : Σ m : Fin (Fintype.card α), Cell α m) : Realization α :=
  point p.2 ((ballHomeo p.1).symm 0)

/-- The finite set of representatives. -/
def reps (α : Type u) [PartialOrder α] [Fintype α] : Set (Realization α) := range (rep (α := α))

theorem reps_finite : (reps α).Finite := finite_range _

theorem center_mem_corner (m : ℕ) : (ballHomeo m).symm 0 ∈ corner m :=
  (symm_mem_iff (ballHomeo_corner m)).2 (mem_ball_self one_pos)

/-- Every point is the image of one of finitely many representatives under a homeomorphism fixing
every vertex, isotopic to the identity through homeomorphisms fixing every vertex. -/
theorem exists_isotopy (w : Realization α) : ∃ r ∈ reps α, ∃ H : I → Realization α ≃ₜ Realization α,
    Continuous (fun q : I × Realization α ↦ H q.1 q.2) ∧ H 0 = Homeomorph.refl _ ∧ H 1 r = w ∧
      ∀ t v, (cwSupport v).card = 1 → H t v = v := by
  obtain ⟨m, hm_eq⟩ : ∃ m, m = (cwSupport w).card - 1 := ⟨_, rfl⟩
  have hpos := (cwSupport_nonempty w).card_pos
  let s : Cell α m := ⟨cwSupport w, cwSupport_isChain w, by omega⟩
  have hm : m < Fintype.card α := by
    have := Finset.card_le_univ (cwSupport w)
    omega
  have hw : ∀ a, 0 < w.val a ↔ a ∈ s.val := fun a ↦ mem_cwSupport.symm
  let u := ballHomeo m (coords s w)
  have hu : ‖u‖ < 1 := by
    have : u ∈ ball (0 : Fin m → ℝ) 1 := by
      rw [← ballHomeo_corner m]
      exact ⟨_, coords_mem_corner s hw, rfl⟩
    exact mem_ball_zero_iff.1 this
  have hut (t : I) : ‖(t : ℝ) • u‖ < 1 := by
    rw [norm_smul, Real.norm_of_nonneg t.property.1]
    calc (t : ℝ) * ‖u‖ ≤ 1 * ‖u‖ := mul_le_mul_of_nonneg_right t.property.2 (norm_nonneg u)
      _ < 1 := by rw [one_mul]; exact hu
  refine ⟨rep ⟨⟨m, hm⟩, s⟩, ⟨_, rfl⟩, fun t ↦ coneHomeo s (hut t), ?_, ?_, ?_, ?_⟩
  · exact continuous_cone s (fun t : I ↦ slide ((t : ℝ) • u)) (fun t ↦ isConeFun_slide (hut t).le)
      (continuous_slide_family u)
  · ext w' : 1
    have h₀ : ((0 : I) : ℝ) • u = 0 := by simp
    apply Subtype.ext
    change coneVal s (slide (((0 : I) : ℝ) • u)) w' = w'.val
    exact coneVal_eq_self s (by rw [h₀, slide_zero])
  · have hy0 := center_mem_corner m
    have hy0' : (ballHomeo m).symm 0 ∈ closedCorner m := corner_subset m hy0
    have h₁ : ((1 : I) : ℝ) • u = u := by simp
    apply Subtype.ext
    change coneVal s (slide (((1 : I) : ℝ) • u)) (point s ((ballHomeo m).symm 0)) = w.val
    funext a
    simp only [coneVal, cellMass_point s hy0', cellCoords_point s hy0', offPart_point s hy0',
      h₁, slide_center, one_mul, add_zero]
    have key : affine s (coords s w) = w.val := by
      rw [← point_val s (coords_mem_closedCorner s w (eq_zero_of_forall_pos_iff s hw)),
        point_coords s w (eq_zero_of_forall_pos_iff s hw)]
    change affine s ((ballHomeo m).symm (ballHomeo m (coords s w))) a = _
    rw [Homeomorph.symm_apply_apply]
    exact congrFun key a
  · intro t v hv
    change cone s (isConeFun_slide (hut t).le) v = v
    by_cases hall : ∀ c ∈ s.val, 0 < v.val c
    · have hsub : s.val ⊆ cwSupport v := fun c hc ↦ mem_cwSupport.2 (hall c hc)
      have h₁ := Finset.card_le_card hsub
      rw [s.property.2, hv] at h₁
      have hm0 : m = 0 := by omega
      subst hm0
      exact Subtype.ext (coneVal_eq_self s (Subsingleton.elim _ _))
    · exact cone_eq_self s _ hall

/-- The realization of a finite order complex has finitely many homeomorphism orbits. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace (Realization α) := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  refine ⟨reps α, reps_finite, fun w ↦ ?_⟩
  obtain ⟨r, hr, H, -, -, h₁, -⟩ := exists_isotopy w
  exact ⟨r, hr, H 1, h₁⟩

/-- The stabilizer of a vertex has finitely many orbits. -/
theorem finiteStabilizerOrbits_of_card_support {x₀ : Realization α}
    (h : (cwSupport x₀).card = 1) : CWComplexes.FiniteStabilizerOrbits x₀ := by
  refine ⟨reps α, reps_finite, fun w ↦ ?_⟩
  obtain ⟨r, hr, H, -, -, h₁, hv⟩ := exists_isotopy w
  exact ⟨r, hr, H 1, hv 1 x₀ h, h₁⟩

end Isotopy

end TopologyByExample.McCord.Realization
