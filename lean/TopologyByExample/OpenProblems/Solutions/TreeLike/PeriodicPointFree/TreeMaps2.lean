/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.TreeMaps1
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Arcs
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Observables

/-!
# The level-`k` chains of stars

For each `k` we build the chain of stars `tmD k` approximating the construction at level `k`. Its
laps are the laps of the composite fold of degree `N L` at the level `L = tmL k = 3 (k + 1)`, its
cells are the level-`(k + 1)` cells of the itinerary space, the E-pair `t` is merged when
`N (k + 2)` divides `t`, and a non-merged E-pair glues the cell of the itinerary of any end point
lying over it (`tmGamma`, well defined by the determination of cells, `tmGamma_spec`).

We also record the arithmetic of ends: at level `i`, `N i` times the coordinate of the end
`eEnd a` is `2 ((m + 1) / 2)` and that of the end `dEnd a` is `2 (m / 2) + 1`, where `m` is the lap
of `a`; and a thread whose level-`L` coordinate is `2 u / N L` vanishes at level `j ≤ L` exactly
when `N j` divides `u`.

The tree maps follow P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §4, in a simplified form; the simplification is the
agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Fold arithmetic -/

/-- The fold is invariant under translation by even integers. -/
theorem tm_fold_add_two_mul_int (y : ℝ) (j : ℤ) : fold (y + 2 * j) = fold y := by
  apply fold_eq_of_cos_eq
  rw [show Real.pi * (y + 2 * j) = Real.pi * y + j * (2 * Real.pi) by ring,
    Real.cos_add_int_mul_two_pi]

/-- The total degrees divide each other. -/
theorem tm_N_dvd_N {i j : ℕ} (h : i ≤ j) : N i ∣ N j := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [N_add]
  exact dvd_mul_right _ _

/-- The total degrees above level `0` are at least `2`. -/
theorem tm_two_le_N_succ (i : ℕ) : 2 ≤ N (i + 1) := by
  have h1 := N_pos_arcs i
  have h2 : 2 ≤ deg i := Nat.le_of_dvd (deg_pos i) (two_dvd_deg i)
  change 2 ≤ N i * deg i
  nlinarith

/-- A thread whose level-`(j + d)` coordinate is `2 u / N (j + d)` vanishes at level `j` exactly
when `N j` divides `u`. -/
theorem tm_coord_eq_zero_iff {x : Base} {j d u : ℕ}
    (h : (N (j + d) : ℝ) * (x.val (j + d) : ℝ) = 2 * u) : (x.val j : ℝ) = 0 ↔ N j ∣ u := by
  have hx : (x.val j : ℝ) = fold (Nrel j d * (x.val (j + d) : ℝ)) :=
    congrArg Subtype.val (coord_eq_gfold_Nrel x j d)
  have hN : (N j : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs j).ne'
  have hR : (Nrel j d : ℝ) * (x.val (j + d) : ℝ) = 2 * u / N j := by
    rw [N_add, Nat.cast_mul] at h
    field_simp
    linarith
  rw [hx, hR, fold_eq_zero_iff]
  constructor
  · rintro ⟨i, hi⟩
    have hi' : (u : ℝ) = N j * i := by
      field_simp at hi
      linarith
    exact Int.natCast_dvd_natCast.mp ⟨i, by exact_mod_cast hi'⟩
  · rintro ⟨q, rfl⟩
    exact ⟨q, by push_cast; field_simp⟩

/-- Two threads whose level-`(j + d)` coordinates are symmetric about `2 u / N (j + d)`, where
`N j` divides `u`, agree at level `j`. -/
theorem tm_coord_eq_of_add {x x' : Base} {j d u : ℕ}
    (h : (N (j + d) : ℝ) * ((x.val (j + d) : ℝ) + (x'.val (j + d) : ℝ)) = 4 * u)
    (hu : N j ∣ u) : x.val j = x'.val j := by
  apply Subtype.ext
  have hx : (x.val j : ℝ) = fold (Nrel j d * (x.val (j + d) : ℝ)) :=
    congrArg Subtype.val (coord_eq_gfold_Nrel x j d)
  have hx' : (x'.val j : ℝ) = fold (Nrel j d * (x'.val (j + d) : ℝ)) :=
    congrArg Subtype.val (coord_eq_gfold_Nrel x' j d)
  obtain ⟨q, rfl⟩ := hu
  have hN : (N j : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs j).ne'
  have hR : (Nrel j d : ℝ) * (x'.val (j + d) : ℝ) =
      -(Nrel j d * (x.val (j + d) : ℝ)) + 2 * ((2 * q : ℕ) : ℤ) := by
    rw [N_add, Nat.cast_mul] at h
    push_cast at h ⊢
    have : (N j : ℝ) * (Nrel j d * (x.val (j + d) : ℝ) + Nrel j d * (x'.val (j + d) : ℝ)) =
        N j * (4 * q) := by linarith
    have := mul_left_cancel₀ hN this
    linarith
  rw [hx, hx', hR, tm_fold_add_two_mul_int, fold_neg]

/-! ### Ends of arcs at a level -/

/-- `N i` times the level-`i` coordinate of the end `eEnd a` is twice the E-pair index
`(m + 1) / 2` of the lap `m` of `a`. -/
theorem tm_mul_eEnd_coord (a : A) (i : ℕ) :
    (N i : ℝ) * ((eEnd a).val i : ℝ) = 2 * (((lapIdx a i + 1) / 2 : ℕ) : ℝ) := by
  rw [eEnd_coord, mul_lapPoint (N_pos_arcs i)]
  obtain ⟨q, hq | hq⟩ := Nat.even_or_odd' (lapIdx a i)
  · rw [hq, show (2 * q + 1) / 2 = q by omega, pow_mul]
    push_cast
    ring
  · rw [hq, show (2 * q + 1 + 1) / 2 = q + 1 by omega, pow_succ, pow_mul]
    push_cast
    ring

/-- `N i` times the level-`i` coordinate of the end `dEnd a` is `2 (m / 2) + 1`, where `m` is the
lap of `a`. -/
theorem tm_mul_dEnd_coord (a : A) (i : ℕ) :
    (N i : ℝ) * ((dEnd a).val i : ℝ) = 2 * ((lapIdx a i / 2 : ℕ) : ℝ) + 1 := by
  rw [dEnd, arc_coord, mul_lapPoint (N_pos_arcs i)]
  obtain ⟨q, hq | hq⟩ := Nat.even_or_odd' (lapIdx a i)
  · rw [hq, show 2 * q / 2 = q by omega, pow_mul]
    push_cast
    ring
  · rw [hq, show (2 * q + 1) / 2 = q by omega, pow_succ, pow_mul]
    push_cast
    ring

/-- Two ends `eEnd` agree at level `i` iff the laps at level `i` have the same E-pair index. -/
theorem tm_eEnd_coord_eq_iff {a a' : A} {i : ℕ} :
    (eEnd a).val i = (eEnd a').val i ↔ (lapIdx a i + 1) / 2 = (lapIdx a' i + 1) / 2 := by
  have hN : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
  have h := tm_mul_eEnd_coord a i
  have h' := tm_mul_eEnd_coord a' i
  constructor
  · intro he
    rw [he, h'] at h
    exact_mod_cast (mul_left_cancel₀ two_ne_zero h).symm
  · intro he
    apply Subtype.ext
    rw [he] at h
    exact mul_left_cancel₀ hN (h.trans h'.symm)

/-- Two ends `dEnd` agree at level `i` iff the laps at level `i` are in the same D-pair. -/
theorem tm_dEnd_coord_eq_iff {a a' : A} {i : ℕ} :
    (dEnd a).val i = (dEnd a').val i ↔ lapIdx a i / 2 = lapIdx a' i / 2 := by
  have hN : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
  have h := tm_mul_dEnd_coord a i
  have h' := tm_mul_dEnd_coord a' i
  constructor
  · intro he
    rw [he, h'] at h
    have : ((lapIdx a' i / 2 : ℕ) : ℝ) = (lapIdx a i / 2 : ℕ) := by linarith
    exact_mod_cast this.symm
  · intro he
    apply Subtype.ext
    rw [he] at h
    exact mul_left_cancel₀ hN (h.trans h'.symm)

/-- Equal coordinates give equal laps. -/
theorem tm_lapIdx_eq_of_coord_eq {a a' : A} {i : ℕ} (h : (a : Base).val i = (a' : Base).val i) :
    lapIdx a i = lapIdx a' i := by
  unfold lapIdx
  rw [h]

/-- Equal laps give equal coordinates. -/
theorem tm_coord_eq_of_lapIdx_eq {a a' : A} {i : ℕ} (h : lapIdx a i = lapIdx a' i) :
    (a : Base).val i = (a' : Base).val i :=
  Subtype.ext (by rw [coord_eq_lapPoint a.property, coord_eq_lapPoint a'.property, h])

/-! ### Threads with a prescribed lap -/

/-- Every lap at level `i` is the lap of a thread of `A`. -/
theorem tm_exists_lapIdx {i m : ℕ} (hm : m < N i) : ∃ a : A, lapIdx a i = m := by
  have hN := N_pos_arcs i
  let v : unitInterval :=
    ⟨lapPoint (N i) m (1 / 2), lapPoint_mem_unitInterval hN hm ⟨by norm_num, by norm_num⟩⟩
  obtain ⟨x, hx⟩ := surjective_projection (X := fun _ : ℕ ↦ unitInterval) (f := bond)
    (fun n ↦ (gfold_surjective (deg_pos n) : Function.Surjective (bond n))) i v
  have hxi : (x.val i : ℝ) = lapPoint (N i) m (1 / 2) := congrArg Subtype.val hx
  have hA : x ∈ A := by
    have h0 := congrArg Subtype.val (coord_zero_eq_gfold x i)
    rw [coe_gfold, hxi, fold_mul_lapPoint hN m ⟨by norm_num, by norm_num⟩] at h0
    exact h0
  refine ⟨⟨x, hA⟩, ?_⟩
  change ⌊(N i : ℝ) * (x.val i : ℝ)⌋₊ = m
  rw [hxi, mul_lapPoint hN, sub_self, mul_zero, add_zero, Nat.floor_eq_iff (by positivity)]
  constructor <;> linarith

open Classical in
/-- A thread of `A` with lap `m` at level `i` (when `m < N i`). -/
def tmALap (i m : ℕ) : A := if h : m < N i then Classical.choose (tm_exists_lapIdx h) else a0

/-- The lap of `tmALap i m` at level `i` is `m`. -/
theorem lapIdx_tmALap {i m : ℕ} (hm : m < N i) : lapIdx (tmALap i m) i = m := by
  simp only [tmALap, hm, ↓reduceDIte]
  exact Classical.choose_spec (tm_exists_lapIdx hm)

/-- A thread with a nonzero lap is not `a0`. -/
theorem tmALap_ne_a0 {i m : ℕ} (hm : m < N i) (h0 : m ≠ 0) : tmALap i m ≠ a0 := by
  intro h
  have := lapIdx_tmALap hm
  rw [h, lapIdx_a0] at this
  exact h0 this.symm

/-! ### Levels, cells and gluing cells -/

/-- The level of the laps of the `k`-th tree: `3 (k + 1)`. -/
def tmL (k : ℕ) : ℕ := 3 * (k + 1)

/-- The lap level splits as `(k + 2) + (2 k + 1)`. -/
theorem tmL_eq (k : ℕ) : tmL k = k + 2 + (2 * k + 1) := by unfold tmL; ring

/-- The number of D-pairs of the `k`-th tree. -/
def tmNh (k : ℕ) : ℕ := N (tmL k) / 2

/-- There are `N (tmL k)` laps. -/
theorem two_mul_tmNh (k : ℕ) : 2 * tmNh k = N (tmL k) := by
  unfold tmNh
  refine Nat.mul_div_cancel' ?_
  rw [show tmL k = 3 * k + 2 + 1 by unfold tmL; ring]
  exact dvd_mul_of_dvd_right (two_dvd_deg _) _

/-- There is at least one D-pair. -/
theorem one_le_tmNh (k : ℕ) : 1 ≤ tmNh k := by
  have h := two_mul_tmNh k
  have : 2 ≤ N (tmL k) := by
    rw [show tmL k = 3 * k + 2 + 1 by unfold tmL; ring]
    exact tm_two_le_N_succ _
  omega

/-- The itinerary map of the punctured fibre. -/
abbrev tmW : C(E', ItinSpace gE obs) := itinMap gE.continuous continuous_obs

/-- The cells of the `k`-th tree: the level-`(k + 1)` cells of the itinerary space. -/
abbrev tmC (k : ℕ) : Type := Set.range (cell (k + 1))

/-- There are finitely many cells. -/
instance (k : ℕ) : Fintype (tmC k) := Fintype.ofFinite _

/-- There is a cell. -/
instance (k : ℕ) : Nonempty (tmC k) := ⟨⟨_, Classical.arbitrary (ItinSpace gE obs), rfl⟩⟩

/-- The cell of a point of the itinerary space in the `k`-th tree. -/
def tmCellOf (k : ℕ) (z : ItinSpace gE obs) : tmC k := ⟨cell (k + 1) z, z, rfl⟩

/-- The cells are continuous. -/
theorem continuous_tmCellOf (k : ℕ) : Continuous (tmCellOf k) :=
  (continuous_cell (k + 1)).subtype_mk _

/-- The cells of the `(k + 1)`-th tree determine those of the `k`-th tree. -/
theorem tmCellOf_eq_of_succ {k : ℕ} {z z' : ItinSpace gE obs}
    (h : tmCellOf (k + 1) z = tmCellOf (k + 1) z') : tmCellOf k z = tmCellOf k z' :=
  Subtype.ext (cell_eq_of_cell_succ_eq (congrArg Subtype.val h))

/-- The gluing cell of the E-pair `u` of the `k`-th tree: the cell of the itinerary of the end of
the arc through a thread whose lap at level `tmL k` is `2 u`. -/
def tmGamma (k u : ℕ) : tmC k :=
  if h : 1 ≤ u ∧ 2 * u < N (tmL k) then
    tmCellOf k (tmW ⟨eEnd (tmALap (tmL k) (2 * u)), eEnd_mem_E _,
      eEnd_ne_e (tmALap_ne_a0 h.2 (by omega))⟩)
  else Classical.arbitrary _

/-- A thread with a nonzero coordinate above level `ℓ` has depth at most `ℓ`. -/
theorem tm_depth_le {x : Base} {ℓ : ℕ} (h : (x.val (ℓ + 1) : ℝ) ≠ 0) : depth x ≤ ℓ := by
  have hex : ∃ ℓ : ℕ, (x.val (ℓ + 1) : ℝ) ≠ 0 := ⟨ℓ, h⟩
  simp only [depth, hex, ↓reduceDIte]
  exact Nat.find_min' hex h

/-- **Gluing cells.** For a non-merged E-pair `u`, every point of the punctured fibre lying over
the E-point `2 u / N (tmL k)` has cell `tmGamma k u`. -/
theorem tmGamma_spec {k u : ℕ} (h1 : 1 ≤ u) (h2 : u < tmNh k) (hu : ¬ N (k + 2) ∣ u) (y : E')
    (hy : (N (tmL k) : ℝ) * (y.val.val (tmL k) : ℝ) = 2 * u) :
    tmGamma k u = tmCellOf k (tmW y) := by
  have h2' : 2 * u < N (tmL k) := by rw [← two_mul_tmNh]; omega
  have hc : 1 ≤ u ∧ 2 * u < N (tmL k) := ⟨h1, h2'⟩
  simp only [tmGamma, hc, and_self, ↓reduceDIte]
  apply Subtype.ext
  refine (cell_itinMap_eq ?_ ?_).symm
  · apply tm_depth_le
    intro h0
    rw [tmL_eq] at hy
    exact hu ((tm_coord_eq_zero_iff hy).mp h0)
  · intro i hi
    refine coord_eq_of_le ?_ (show i ≤ tmL k from hi)
    apply Subtype.ext
    have hN : (N (tmL k) : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs _).ne'
    refine mul_left_cancel₀ hN (hy.trans ?_)
    change 2 * (u : ℝ) = N (tmL k) * ((eEnd (tmALap (tmL k) (2 * u))).val (tmL k) : ℝ)
    rw [tm_mul_eEnd_coord, lapIdx_tmALap h2', show (2 * u + 1) / 2 = u by omega]

/-! ### The chains of stars -/

/-- The E-pair `t` of the `k`-th tree is merged when `N (k + 2)` divides it. -/
def tmMerged (k t : ℕ) : Prop := N (k + 2) ∣ t ∧ 1 ≤ t ∧ t < tmNh k

/-- The chain of stars of the `k`-th tree. -/
def tmD (k : ℕ) : StarChainData (tmC k) where
  Nh := tmNh k
  one_le_Nh := one_le_tmNh k
  merged := tmMerged k
  decMerged := fun _ ↦ inferInstanceAs (Decidable (_ ∧ _ ∧ _))
  merged_bounds := fun t ht ↦ by
    obtain ⟨hd, h1, h2⟩ := ht
    have := tm_two_le_N_succ (k + 1)
    exact ⟨(this.trans (Nat.le_of_dvd h1 hd)), h2⟩
  not_merged_succ := fun t ht ht' ↦ by
    have h := (Nat.dvd_add_right ht.1).mp ht'.1
    have : 2 ≤ N (k + 2) := tm_two_le_N_succ (k + 1)
    have := Nat.le_of_dvd one_pos h
    omega
  γ := tmGamma k

/-- The number of D-pairs of `tmD k`. -/
theorem tmD_Nh (k : ℕ) : (tmD k).Nh = tmNh k := rfl

/-- Mergedness in `tmD k`. -/
theorem tmD_merged (k t : ℕ) : (tmD k).merged t ↔ N (k + 2) ∣ t ∧ 1 ≤ t ∧ t < tmNh k := Iff.rfl

/-- The gluing cells of `tmD k`. -/
theorem tmD_γ (k t : ℕ) : (tmD k).γ t = tmGamma k t := rfl

/-- The lap of a thread of `A` in the `k`-th tree. -/
def tmLap (k : ℕ) (a : A) : Fin (2 * (tmD k).Nh) :=
  ⟨lapIdx a (tmL k), by rw [tmD_Nh, two_mul_tmNh]; exact lapIdx_lt a.property _⟩

/-- The value of `tmLap`. -/
@[simp] theorem tmLap_val (k : ℕ) (a : A) : (tmLap k a : ℕ) = lapIdx a (tmL k) := rfl

/-- Laps are continuous. -/
theorem continuous_tmLap (k : ℕ) : Continuous (tmLap k) :=
  continuous_of_eventually_eq fun a ↦ by
    filter_upwards [(isLocallyConstant_lapIdx (tmL k)).eventually_eq a] with b hb
    exact Fin.ext hb

/-! ### E-pairs at a level -/

/-- If two ends agree at level `tmL k`, the laps are equal or form an E-pair `u` of the `k`-th
tree, over the E-point `2 u / N (tmL k)`. -/
theorem tm_lap_cases_of_eEnd {k : ℕ} {a a' : A}
    (h : (eEnd a).val (tmL k) = (eEnd a').val (tmL k)) :
    tmLap k a = tmLap k a' ∨ ∃ u, 1 ≤ u ∧ u < tmNh k ∧
      (((tmLap k a : ℕ) = 2 * u - 1 ∧ (tmLap k a' : ℕ) = 2 * u) ∨
        ((tmLap k a : ℕ) = 2 * u ∧ (tmLap k a' : ℕ) = 2 * u - 1)) ∧
      (N (tmL k) : ℝ) * ((eEnd a).val (tmL k) : ℝ) = 2 * u := by
  have he := tm_eEnd_coord_eq_iff.mp h
  have hlt : lapIdx a (tmL k) < 2 * tmNh k := (tmLap k a).isLt
  have hlt' : lapIdx a' (tmL k) < 2 * tmNh k := (tmLap k a').isLt
  simp only [tmLap_val]
  by_cases heq : lapIdx a (tmL k) = lapIdx a' (tmL k)
  · exact Or.inl (Fin.ext heq)
  · refine Or.inr ⟨(lapIdx a (tmL k) + 1) / 2, by omega, by omega, by omega, ?_⟩
    rw [tm_mul_eEnd_coord]

/-- An E-pair of the `k`-th tree over an E-point at which the thread vanishes at level `k + 2` is
merged. -/
theorem tmMerged_of_coord {k u : ℕ} {x : Base} (h1 : 1 ≤ u) (h2 : u < tmNh k)
    (hx : (N (tmL k) : ℝ) * (x.val (tmL k) : ℝ) = 2 * u) (h0 : (x.val (k + 2) : ℝ) = 0) :
    (tmD k).merged u := by
  rw [tmL_eq] at hx
  exact ⟨(tm_coord_eq_zero_iff hx).mp h0, h1, h2⟩

/-- The laps of `a` and `a'` in the `k`-th tree are equal or form a merged E-pair. -/
def TmLapRel (k : ℕ) (a a' : A) : Prop :=
  tmLap k a = tmLap k a' ∨ ∃ t, (tmD k).merged t ∧
    (((tmLap k a : ℕ) = 2 * t - 1 ∧ (tmLap k a' : ℕ) = 2 * t) ∨
      ((tmLap k a : ℕ) = 2 * t ∧ (tmLap k a' : ℕ) = 2 * t - 1))

/-- If two ends agree at level `tmL k` and vanish at level `k + 2`, the laps are related. -/
theorem tmLapRel_of_eEnd {k : ℕ} {a a' : A} (h : (eEnd a).val (tmL k) = (eEnd a').val (tmL k))
    (h0 : ((eEnd a).val (k + 2) : ℝ) = 0) : TmLapRel k a a' := by
  rcases tm_lap_cases_of_eEnd h with h' | ⟨u, h1, h2, hm, hx⟩
  · exact Or.inl h'
  · exact Or.inr ⟨u, tmMerged_of_coord h1 h2 hx h0, hm⟩

/-- Related laps have the same middle vertices. -/
theorem TmLapRel.legMid_eq {k : ℕ} {a a' : A} (h : TmLapRel k a a') (c : tmC k) :
    (tmD k).legMid (tmLap k a) c = (tmD k).legMid (tmLap k a') c := by
  rcases h with h | ⟨t, ht, hm⟩
  · rw [h]
  · exact StarChainData.legMid_eq_legMid_iff.mpr ⟨rfl, Or.inr ⟨t, ht, hm⟩⟩

/-- Related laps have the same base vertices. -/
theorem TmLapRel.legBase_eq {k : ℕ} {a a' : A} (h : TmLapRel k a a') (c : tmC k) :
    (tmD k).legBase (tmLap k a) c = (tmD k).legBase (tmLap k a') c :=
  StarChainData.tm_legBase_eq_of_legMid_eq (h.legMid_eq c)

/-- Related laps have the same centres. -/
theorem TmLapRel.center_eq {k : ℕ} {a a' : A} (h : TmLapRel k a a') :
    (tmD k).center (tmLap k a) = (tmD k).center (tmLap k a') :=
  StarChainData.tm_center_eq_of_legMid_eq (h.legMid_eq (Classical.arbitrary _))

end TopologyByExample.TreeLike.PeriodicPointFree
