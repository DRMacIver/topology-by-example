/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import Mathlib.NumberTheory.Real.Irrational
public import TopologyByExample.Theorems.SparseTwin004

/-!
# Section 1b: Marked points `D`, admissible pairs of graphs, and Lemma 2

Formalises the second half of Section 1 of the construction of a Polish biconnected space without
a dispersion point under `V = L`:
* basic cylinders `cylinder w` in `Cantor` and dyadic rationals `Dyadic` in `(0, 1)`,
* the countable dense marked set `D = ⋃_{q ∈ 𝒟} D_q × {q}` with at most one point per leaf,
* admissible pairs of graphs `AdmissiblePair`, which meet every dense connected subset of `K`,
* Lemma 2 (`exists_mixing_point_avoiding`): for any countable family of admissible pairs of
  graphs, any finite `F ⊆ D`, and any nonconstant binary coloring of `D \ F`, the closures of the
  two color classes meet outside `F ∪ ⋃_i (J_i \ D)`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishBiconnectedVL

/-! ### Basic cylinders in `Cantor` -/

/-- The basic clopen cylinder in `Cantor` determined by a finite prefix `w : List Bool`. -/
def cylinder (w : List Bool) : Set Cantor :=
  {x | ∀ i : Fin w.length, x i.val = w[i]}

theorem isClopen_cylinder (w : List Bool) : IsClopen (cylinder w) := by
  have hEq : cylinder w = ⋂ i : Fin w.length, (fun x : Cantor ↦ x i.val) ⁻¹' {w[i]} := by
    ext x; simp [cylinder]
  rw [hEq]
  refine ⟨isClosed_iInter fun i ↦ isClosed_singleton.preimage (continuous_apply i.val),
    isOpen_iInter_of_finite fun i ↦ (isOpen_discrete {w[i]}).preimage (continuous_apply i.val)⟩

theorem isOpen_cylinder (w : List Bool) : IsOpen (cylinder w) := (isClopen_cylinder w).2

theorem isClosed_cylinder (w : List Bool) : IsClosed (cylinder w) := (isClopen_cylinder w).1

/-- Embedding `Cantor` into `cylinder w` by prepending `w`. -/
def prependWord (w : List Bool) (y : Cantor) : Cantor :=
  fun n ↦ if h : n < w.length then w[n] else y (n - w.length)

theorem prependWord_mem_cylinder (w : List Bool) (y : Cantor) :
    prependWord w y ∈ cylinder w := fun i ↦ by
  simp only [prependWord, i.isLt, ↓reduceDIte]
  rfl

theorem prependWord_injective (w : List Bool) : Function.Injective (prependWord w) := by
  intro y₁ y₂ h
  funext k
  have hk := congrFun h (w.length + k)
  have hnot : ¬(w.length + k < w.length) := by omega
  simp only [prependWord, hnot, ↓reduceDIte, Nat.add_sub_cancel_left] at hk
  exact hk

theorem nonempty_cylinder (w : List Bool) : (cylinder w).Nonempty :=
  ⟨prependWord w (fun _ ↦ false), prependWord_mem_cylinder w _⟩

theorem uncountable_cylinder (w : List Bool) : ¬(cylinder w).Countable := by
  intro hcnt
  have : Countable (cylinder w) := hcnt.to_subtype
  have hC : Countable Cantor :=
    Function.Injective.countable
      (f := fun y : Cantor ↦ (⟨prependWord w y, prependWord_mem_cylinder w y⟩ : cylinder w))
      (fun y₁ y₂ h ↦ prependWord_injective w (congrArg Subtype.val h))
  obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
  obtain ⟨n, hn⟩ := hf (fun k ↦ !f k k)
  have hnn := congrFun hn n
  cases h : f n n <;> simp [h] at hnn

/-- Every open neighbourhood of `x` in `Cantor` contains `cylinder w` for some finite prefix `w`. -/
theorem exists_cylinder_subset_of_isOpen {U : Set Cantor} (hUo : IsOpen U) {x : Cantor}
    (hxU : x ∈ U) : ∃ w : List Bool, x ∈ cylinder w ∧ cylinder w ⊆ U := by
  obtain ⟨s, hsfin, T, hT, hsub⟩ :=
    Filter.mem_pi.mp ((nhds_pi (a := x)).symm ▸ hUo.mem_nhds hxU)
  let N := hsfin.toFinset.sup id + 1
  let w : List Bool := List.ofFn fun i : Fin N ↦ x i.val
  have hwlen : w.length = N := List.length_ofFn
  refine ⟨w, ?_, ?_⟩
  · intro i
    have hi : i.val < (List.ofFn fun j : Fin N ↦ x j.val).length := i.isLt
    change x i.val = (List.ofFn fun j : Fin N ↦ x j.val)[i.val]'hi
    rw [List.getElem_ofFn]
  · intro y hy
    apply hsub
    intro i hi
    have hiN : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) (hsfin.mem_toFinset.mpr hi))
    have hiw : i < w.length := hwlen.symm ▸ hiN
    have hyi : y i = x i := by
      have h1 : y i = (List.ofFn fun j : Fin N ↦ x j.val)[i]'hiw := hy ⟨i, hiw⟩
      rwa [List.getElem_ofFn] at h1
    change y i ∈ T i
    rw [hyi]
    exact mem_of_mem_nhds (hT i)

theorem cylinder_infinite (w : List Bool) : (cylinder w).Infinite := by
  intro hfin
  exact uncountable_cylinder w hfin.countable

/-! ### Dyadic rationals in `(0, 1)` -/

/-- The set `𝒟` of dyadic rationals in `(0, 1)`. -/
def Dyadic : Set ℝ :=
  {q | 0 < q ∧ q < 1 ∧ ∃ k m : ℕ, q = (m : ℝ) / 2 ^ k}

/-- Subtype of dyadic rationals in `(0, 1)`. -/
abbrev DyadicPt := ↥Dyadic

theorem countable_dyadic : Dyadic.Countable := by
  refine (Set.countable_range (fun p : ℕ × ℕ ↦ (p.2 : ℝ) / 2 ^ p.1)).mono ?_
  rintro q ⟨_, _, k, m, rfl⟩
  exact ⟨(k, m), rfl⟩

instance : Countable DyadicPt := countable_dyadic.to_subtype

theorem half_mem_dyadic : (1 / 2 : ℝ) ∈ Dyadic :=
  ⟨by norm_num, by norm_num, 1, 1, by norm_num⟩

instance : Nonempty DyadicPt := ⟨⟨1 / 2, half_mem_dyadic⟩⟩

theorem exists_dyadic_between {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (hab : a < b) :
    ∃ q : DyadicPt, a < q.val ∧ q.val < b := by
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / (b - a))
  have h2k' : (k : ℝ) < (2 : ℝ) ^ k := by exact_mod_cast Nat.lt_two_pow_self (n := k)
  have h2k : (1 : ℝ) / (b - a) < (2 : ℝ) ^ k := hk.trans h2k'
  have hpos : (0 : ℝ) < 2 ^ k := by positivity
  have hba : 0 < b - a := sub_pos.mpr hab
  have hmul : 1 < (b - a) * 2 ^ k := by
    have := (mul_lt_mul_iff_of_pos_left hba).mpr h2k
    rwa [mul_div_cancel₀ _ hba.ne'] at this
  let m : ℕ := ⌊a * 2 ^ k⌋₊ + 1
  have hm_gt : a * 2 ^ k < m := by
    simpa only [m, Nat.cast_add, Nat.cast_one] using Nat.lt_floor_add_one (a * 2 ^ k)
  have hm_lt : (m : ℝ) < b * 2 ^ k := by
    have hfl : (⌊a * 2 ^ k⌋₊ : ℝ) ≤ a * 2 ^ k := Nat.floor_le (by positivity)
    simp only [m, Nat.cast_add, Nat.cast_one]
    linarith
  have hq_gt : a < (m : ℝ) / 2 ^ k := (lt_div_iff₀ hpos).mpr hm_gt
  have hq_lt : (m : ℝ) / 2 ^ k < b := (div_lt_iff₀ hpos).mpr hm_lt
  exact ⟨⟨(m : ℝ) / 2 ^ k, ⟨lt_of_le_of_lt ha hq_gt, lt_of_lt_of_le hq_lt hb, k, m, rfl⟩⟩,
    hq_gt, hq_lt⟩

/-! ### The marked set `D` with at most one point per leaf -/

/-- A fixed surjection `ℕ → DyadicPt × List Bool`. -/
def enumTask : ℕ → DyadicPt × List Bool :=
  (exists_surjective_nat (DyadicPt × List Bool)).choose

theorem enumTask_surjective : Function.Surjective enumTask :=
  (exists_surjective_nat (DyadicPt × List Bool)).choose_spec

/-- Helper: choose a point in `cylinder w` avoiding the `T`-orbits of a finite list `L`. -/
def chooseAvoiding (w : List Bool) (L : List Cantor) :
    {x : Cantor // x ∈ cylinder w ∧ ∀ y ∈ L, ∀ j : ℤ, odometerPow j y ≠ x} :=
  let forbidden : Set Cantor := ⋃ y ∈ L, ⋃ j : ℤ, {odometerPow j y}
  have hcnt : forbidden.Countable := by
    have hL : {y : Cantor | y ∈ L}.Countable := by
      induction L with
      | nil => simp
      | cons a t ih =>
        have : {y : Cantor | y ∈ a :: t} = insert a {y | y ∈ t} := by ext; simp
        rw [this]
        exact ih.insert a
    exact hL.biUnion fun _ _ ↦ Set.countable_iUnion fun _ ↦ Set.countable_singleton _
  have hne : (cylinder w \ forbidden).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    exact uncountable_cylinder w (hcnt.mono hemp)
  ⟨hne.choose, hne.choose_spec.1, fun y hy j hEq ↦ hne.choose_spec.2
    (Set.mem_iUnion₂.mpr ⟨y, hy, Set.mem_iUnion.mpr ⟨j, hEq.symm⟩⟩)⟩

/-- The list `[pickPt 0, ..., pickPt (n - 1)]` built by structural recursion. -/
def pickPtList : ℕ → List Cantor
  | 0 => []
  | n + 1 => pickPtList n ++ [(chooseAvoiding (enumTask n).2 (pickPtList n)).val]

private theorem length_pickPtList (n : ℕ) : (pickPtList n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pickPtList, ih]

/-- The `n`-th marked horizontal coordinate in `Cantor`. -/
def pickPt (n : ℕ) : Cantor :=
  (chooseAvoiding (enumTask n).2 (pickPtList n)).val

private theorem pickPt_mem_list {m n : ℕ} (h : m < n) : pickPt m ∈ pickPtList n := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [pickPtList, List.mem_append, List.mem_singleton]
    rcases Nat.lt_succ_iff_lt_or_eq.mp h with hlt | rfl
    · exact Or.inl (ih hlt)
    · exact Or.inr rfl

private theorem pickPt_spec (n : ℕ) :
    pickPt n ∈ cylinder (enumTask n).2 ∧
      ∀ m < n, ∀ j : ℤ, odometerPow j (pickPt m) ≠ pickPt n := by
  have h := (chooseAvoiding (enumTask n).2 (pickPtList n)).property
  exact ⟨h.1, fun m hm j ↦ h.2 (pickPt m) (pickPt_mem_list hm) j⟩

theorem pickPt_mem_cylinder (n : ℕ) : pickPt n ∈ cylinder (enumTask n).2 :=
  (pickPt_spec n).1

theorem distinct_orbits_pickPt {m n : ℕ} (hmn : m ≠ n) (j : ℤ) :
    odometerPow j (pickPt m) ≠ pickPt n := by
  rcases lt_or_gt_of_ne hmn with hlt | hgt
  · exact (pickPt_spec n).2 m hlt j
  · intro hEq
    have hinv : odometerPow (-j) (pickPt n) = pickPt m := by
      rw [← hEq, ← odometerPow_add, add_neg_cancel, odometerPow_zero]
    exact (pickPt_spec m).2 n hgt (-j) hinv

/-- The height of the `n`-th marked point in `(0, 1)`. -/
def markedHeight (n : ℕ) : Set.Ioo (0 : ℝ) 1 :=
  ⟨(enumTask n).1.val, (enumTask n).1.property.1, (enumTask n).1.property.2.1⟩

/-- The `n`-th marked point in `K`. -/
def markedPt (n : ℕ) : K :=
  openChart (pickPt n, markedHeight n)

theorem markedPt_injective : Function.Injective markedPt := by
  intro m n hEq
  by_contra hne
  have hp := openChart_injective hEq
  have hx : pickPt m = pickPt n := congrArg Prod.fst hp
  exact distinct_orbits_pickPt hne 0 (by simpa using hx)

/-- The set `D_q ⊂ Cantor` of horizontal coordinates of marked points at height `q`. -/
def Dq (q : DyadicPt) : Set Cantor :=
  {x | ∃ n, (enumTask n).1 = q ∧ pickPt n = x}

/-- The countable dense marked set `D = ⋃_{q ∈ 𝒟} D_q × {q} ⊂ K`. -/
def D : Set K := range markedPt

theorem countable_D : D.Countable := Set.countable_range markedPt

theorem dense_Dq (q : DyadicPt) : Dense (Dq q) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨w, -, hsub⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  obtain ⟨n, hn⟩ := enumTask_surjective (q, w)
  refine ⟨pickPt n, hsub ?_, ⟨n, congrArg Prod.fst hn, rfl⟩⟩
  have hw := pickPt_mem_cylinder n
  rw [hn] at hw
  exact hw

theorem dense_D : Dense D := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨u, huU⟩
  -- Since `range openChart` is dense in `K` (it is the complement of `projCircle 0 ⁻¹' {0}`),
  -- `U` meets `range openChart`.
  have hpre : IsOpen ((fun p : PreK ↦ mkK p.1 p.2) ⁻¹' U) := hUo.preimage continuous_mkK
  obtain ⟨x, ⟨t, ht0, ht1le⟩, ht1, rfl⟩ := exists_rep_Ico u
  obtain ⟨V, W, hVo, hWo, hxV, htW, hVW⟩ := isOpen_prod_iff.mp hpre x ⟨t, ht0, ht1le⟩ huU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo ⟨t, ht0, ht1le⟩ htW
  let a := max 0 (t - ε / 2)
  let b := min 1 (t + ε / 2)
  have ha0 : 0 ≤ a := le_max_left _ _
  have hb1 : b ≤ 1 := min_le_left _ _
  have hab : a < b := by
    simp only [a, b]
    have h1 : (0 : ℝ) < 1 := by norm_num
    have h2 : 0 < t + ε / 2 := by linarith
    have h3 : t - ε / 2 < 1 := by linarith
    have h4 : t - ε / 2 < t + ε / 2 := by linarith
    exact max_lt (lt_min h1 h2) (lt_min h3 h4)
  obtain ⟨q, hqa, hqb⟩ := exists_dyadic_between ha0 hb1 hab
  obtain ⟨y, hyV, ⟨n, hnq, rfl⟩⟩ := (dense_iff_inter_open.mp (dense_Dq q)) V hVo ⟨x, hxV⟩
  have hqW : (⟨q.val, q.property.1.le, q.property.2.1.le⟩ : Set.Icc (0 : ℝ) 1) ∈ W := by
    apply hball
    change |q.val - t| < ε
    rw [abs_lt]
    have ha_ge : t - ε / 2 ≤ a := le_max_right _ _
    have hb_le : b ≤ t + ε / 2 := min_le_right _ _
    constructor <;> linarith
  have hmemU : markedPt n ∈ U := by
    have hqeq : (markedHeight n).val = q.val := by simp [markedHeight, hnq]
    have heq : markedPt n = mkK (pickPt n) ⟨q.val, q.property.1.le, q.property.2.1.le⟩ := by
      simp only [markedPt, openChart]
      congr 1; exact Subtype.ext hqeq
    rw [heq]
    exact hVW (show (pickPt n, ⟨q.val, q.property.1.le, q.property.2.1.le⟩) ∈ V ×ˢ W from
      ⟨hyV, hqW⟩)
  exact ⟨markedPt n, hmemU, mem_range_self n⟩

/-- Each leaf of `K` contains at most one point of `D`. -/
theorem leaf_inter_D_subsingleton (x : Cantor) : (leaf x ∩ D).Subsingleton := by
  rintro _ ⟨hL1, ⟨m, rfl⟩⟩ _ ⟨hL2, ⟨n, rfl⟩⟩
  obtain ⟨j₁, hj₁⟩ := (mem_leaf_iff_orbit x (pickPt m) _).mp hL1
  obtain ⟨j₂, hj₂⟩ := (mem_leaf_iff_orbit x (pickPt n) _).mp hL2
  have hmn : m = n := by
    by_contra hne
    have horb : odometerPow (j₂ - j₁) (pickPt m) = pickPt n := by
      rw [← hj₁, ← odometerPow_add, show j₁ + (j₂ - j₁) = j₂ from by ring, hj₂]
    exact distinct_orbits_pickPt hne (j₂ - j₁) horb
  subst hmn; rfl

theorem dense_D_sdiff_finite {F : Set K} (hF : F.Finite) : Dense (D \ F) := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  by_contra hemp
  rw [not_nonempty_iff_eq_empty] at hemp
  have hsub : U ∩ D ⊆ F := fun u ⟨huU, huD⟩ ↦ by
    by_contra huF
    have : u ∈ U ∩ (D \ F) := ⟨huU, huD, huF⟩
    rw [hemp] at this
    exact this
  have hfin : (U ∩ D).Finite := hF.subset hsub
  -- Pick `u ∈ U ∩ D`; removing the finite set `U ∩ D` from `U` leaves a nonempty open set!
  have hUD_ne : (U ∩ D).Nonempty := (dense_iff_inter_open.mp dense_D) U hUo hUne
  have hU_inf : U.Infinite := by
    intro hUfin
    obtain ⟨u, huU⟩ := hUne
    have hclosed : IsClosed (U \ {u}) := (hUfin.subset sdiff_subset).isClosed
    have hopen_u : IsOpen ({u} : Set K) := by
      have : ({u} : Set K) = U \ (U \ {u}) := by
        ext v; simp only [mem_singleton_iff, Set.mem_sdiff]
        exact ⟨fun h ↦ ⟨h ▸ huU, fun h2 ↦ h2.2 h⟩, fun ⟨hvU, hvnot⟩ ↦ by
          by_contra hne; exact hvnot ⟨hvU, hne⟩⟩
      rw [this]; exact hUo.sdiff hclosed
    obtain ⟨x, ⟨t, ht0, ht1le⟩, ht1, rfl⟩ := exists_rep_Ico u
    have hpre : IsOpen ((fun p : PreK ↦ mkK p.1 p.2) ⁻¹' {mkK x ⟨t, ht0, ht1le⟩}) :=
      hopen_u.preimage continuous_mkK
    obtain ⟨V, W, hVo, _, hxV, htW, hVW⟩ :=
      isOpen_prod_iff.mp hpre x ⟨t, ht0, ht1le⟩ rfl
    obtain ⟨w, -, hwV⟩ := exists_cylinder_subset_of_isOpen hVo hxV
    obtain ⟨y, hyw, hyne⟩ := (cylinder_infinite w).nontrivial.exists_ne x
    have hyEq : mkK y ⟨t, ht0, ht1le⟩ = mkK x ⟨t, ht0, ht1le⟩ :=
      hVW (show (y, ⟨t, ht0, ht1le⟩) ∈ V ×ˢ W from ⟨hwV hyw, htW⟩)
    have hrel := Quotient.exact hyEq
    rcases hrel with h' | ⟨h1, -, -⟩ | ⟨-, h1, -⟩
    · exact hyne (congrArg Prod.fst h')
    · exact ht1.ne h1
    · exact ht1.ne h1
  have hdiff_ne : (U \ (U ∩ D)).Nonempty := (hU_inf.sdiff hfin).nonempty
  have hdiff_open : IsOpen (U \ (U ∩ D)) := hUo.sdiff hfin.isClosed
  obtain ⟨v, ⟨hvU, hvnot⟩, hvD⟩ := (dense_iff_inter_open.mp dense_D) _ hdiff_open hdiff_ne
  exact hvnot ⟨hvU, hvD⟩

/-! ### Admissible pairs of graphs -/

/-- An admissible pair of graphs over a basic cylinder `U = cylinder word` in `Cantor`:
two continuous functions `g₀ < g₁ : U → (0, 1)` such that marked points are dense in each graph
and every unmarked point of either graph has irrational height. -/
structure AdmissiblePair where
  /-- Prefix defining the nonempty clopen cylinder `U = cylinder word`. -/
  word : List Bool
  /-- Lower graph function `g₀ : cylinder word → (0, 1)`. -/
  g₀ : cylinder word → Set.Ioo (0 : ℝ) 1
  /-- Upper graph function `g₁ : cylinder word → (0, 1)`. -/
  g₁ : cylinder word → Set.Ioo (0 : ℝ) 1
  /-- Continuity of `g₀`. -/
  cont₀ : Continuous g₀
  /-- Continuity of `g₁`. -/
  cont₁ : Continuous g₁
  /-- Strict ordering `g₀(x) < g₁(x)` on `cylinder word`. -/
  lt : ∀ x, (g₀ x).val < (g₁ x).val
  /-- Marked points are dense in the lower graph. -/
  dense₀ : Dense {x : cylinder word | openChart (x.val, g₀ x) ∈ D}
  /-- Marked points are dense in the upper graph. -/
  dense₁ : Dense {x : cylinder word | openChart (x.val, g₁ x) ∈ D}
  /-- Every unmarked point on either graph has irrational height. -/
  irrational_unmarked : ∀ x,
    (openChart (x.val, g₀ x) ∉ D → Irrational (g₀ x).val) ∧
    (openChart (x.val, g₁ x) ∉ D → Irrational (g₁ x).val)

namespace AdmissiblePair

/-- The lower graph `{(x, g₀(x)) : x ∈ U}` embedded in `K`. -/
def graph₀ (J : AdmissiblePair) : Set K :=
  range fun x : cylinder J.word ↦ openChart (x.val, J.g₀ x)

/-- The upper graph `{(x, g₁(x)) : x ∈ U}` embedded in `K`. -/
def graph₁ (J : AdmissiblePair) : Set K :=
  range fun x : cylinder J.word ↦ openChart (x.val, J.g₁ x)

/-- The union `J = graph₀ ∪ graph₁` in `K`. -/
def carrier (J : AdmissiblePair) : Set K := J.graph₀ ∪ J.graph₁

theorem isCompact_graph₀ (J : AdmissiblePair) : IsCompact J.graph₀ := by
  have : CompactSpace (cylinder J.word) :=
    isCompact_iff_compactSpace.mp (isClosed_cylinder J.word).isCompact
  exact isCompact_range (continuous_openChart.comp (continuous_subtypeVal.prodMk J.cont₀))

theorem isCompact_graph₁ (J : AdmissiblePair) : IsCompact J.graph₁ := by
  have : CompactSpace (cylinder J.word) :=
    isCompact_iff_compactSpace.mp (isClosed_cylinder J.word).isCompact
  exact isCompact_range (continuous_openChart.comp (continuous_subtypeVal.prodMk J.cont₁))

/-- Every dense connected subset of `K` meets `J.carrier`. -/
theorem dense_connected_meets (J : AdmissiblePair) {S : Set K}
    (hS : IsPreconnected S) (hd : Dense S) : (S ∩ J.carrier).Nonempty := by
  let Wpre : Set (Cantor × Set.Ioo (0 : ℝ) 1) :=
    {p | ∃ hx : p.1 ∈ cylinder J.word, (J.g₀ ⟨p.1, hx⟩).val < p.2.val ∧
      p.2.val < (J.g₁ ⟨p.1, hx⟩).val}
  let W : Set K := openChart '' Wpre
  have hWpre_open : IsOpen Wpre := by
    rw [isOpen_iff_mem_nhds]
    rintro ⟨x, ⟨t, ht0, ht1⟩⟩ ⟨hx, hlt0, hlt1⟩
    have hcont0 : ContinuousAt (fun z : cylinder J.word ↦ (J.g₀ z).val) ⟨x, hx⟩ :=
      (continuous_subtypeVal.comp J.cont₀).continuousAt
    have hcont1 : ContinuousAt (fun z : cylinder J.word ↦ (J.g₁ z).val) ⟨x, hx⟩ :=
      (continuous_subtypeVal.comp J.cont₁).continuousAt
    let m₀ := ((J.g₀ ⟨x, hx⟩).val + t) / 2
    let m₁ := (t + (J.g₁ ⟨x, hx⟩).val) / 2
    have hm₀ : (J.g₀ ⟨x, hx⟩).val < m₀ ∧ m₀ < t := by
      simp only [m₀]; exact ⟨by linarith, by linarith⟩
    have hm₁ : t < m₁ ∧ m₁ < (J.g₁ ⟨x, hx⟩).val := by
      simp only [m₁]; exact ⟨by linarith, by linarith⟩
    have hV0 := hcont0.eventually (Iio_mem_nhds hm₀.1)
    have hV1 := hcont1.eventually (Ioi_mem_nhds hm₁.2)
    obtain ⟨U₀, hU₀sub, hU₀o, hxU₀⟩ := mem_nhds_iff.mp (hV0.and hV1)
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hU₀o
    let V' := V ∩ cylinder J.word
    have hV'o : IsOpen V' := hVo.inter (isOpen_cylinder J.word)
    have hxV' : x ∈ V' := ⟨by
      have : (⟨x, hx⟩ : cylinder J.word) ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hxU₀
      exact this, hx⟩
    have hnhd : V' ×ˢ (Subtype.val ⁻¹' Ioo m₀ m₁) ∈ 𝓝 (x, (⟨t, ht0, ht1⟩ : Set.Ioo (0 : ℝ) 1)) :=
      prod_mem_nhds (hV'o.mem_nhds hxV')
        ((isOpen_Ioo.preimage continuous_subtypeVal).mem_nhds ⟨hm₀.2, hm₁.1⟩)
    refine Filter.mem_of_superset hnhd ?_
    rintro ⟨y, ⟨s, hs0, hs1⟩⟩ ⟨⟨hyV, hycyl⟩, hsm₀, hsm₁⟩
    have hpair := hU₀sub (hVeq ▸ (show (⟨y, hycyl⟩ : cylinder J.word) ∈ Subtype.val ⁻¹' V from hyV))
    exact ⟨hycyl, hpair.1.trans hsm₀, hsm₁.trans hpair.2⟩
  have hWopen : IsOpen W := isOpenEmbedding_openChart.isOpenMap Wpre hWpre_open
  have hWne : W.Nonempty := by
    obtain ⟨x, hx⟩ := nonempty_cylinder J.word
    let t := ((J.g₀ ⟨x, hx⟩).val + (J.g₁ ⟨x, hx⟩).val) / 2
    have hlt := J.lt ⟨x, hx⟩
    have ht0 : 0 < t := by
      simp only [t]; linarith [(J.g₀ ⟨x, hx⟩).property.1, (J.g₁ ⟨x, hx⟩).property.1]
    have ht1 : t < 1 := by
      simp only [t]; linarith [(J.g₀ ⟨x, hx⟩).property.2, (J.g₁ ⟨x, hx⟩).property.2]
    exact ⟨openChart (x, ⟨t, ht0, ht1⟩), (x, ⟨t, ht0, ht1⟩),
      ⟨hx, by simp only [t]; linarith, by simp only [t]; linarith⟩, rfl⟩
  let Wbar : Set K := W ∪ J.carrier
  have hWbar_closed : IsClosed Wbar := by
    let f : cylinder J.word × Set.Icc (0 : ℝ) 1 → K := fun ⟨x, ⟨r, hr0, hr1⟩⟩ ↦
      let t := (1 - r) * (J.g₀ x).val + r * (J.g₁ x).val
      have ht0 : 0 < t := by
        have h0 := (J.g₀ x).property.1
        have h1 := (J.g₁ x).property.1
        simp only [t]
        rcases eq_or_lt_of_le hr0 with rfl | hr0'
        · linarith
        · nlinarith
      have ht1 : t < 1 := by
        have h0 := (J.g₀ x).property.2
        have h1 := (J.g₁ x).property.2
        simp only [t]
        rcases eq_or_lt_of_le hr0 with rfl | hr0'
        · linarith
        · nlinarith
      openChart (x.val, ⟨t, ht0, ht1⟩)
    have hf_cont : Continuous f := by
      have hlin : Continuous (fun p : cylinder J.word × Set.Icc (0 : ℝ) 1 ↦
          (1 - p.2.val) * (J.g₀ p.1).val + p.2.val * (J.g₁ p.1).val) :=
        ((continuous_const.sub (continuous_subtypeVal.comp continuous_snd)).mul
          ((continuous_subtypeVal.comp J.cont₀).comp continuous_fst)).add
          ((continuous_subtypeVal.comp continuous_snd).mul
            ((continuous_subtypeVal.comp J.cont₁).comp continuous_fst))
      exact continuous_openChart.comp
        ((continuous_subtypeVal.comp continuous_fst).prodMk (hlin.subtype_mk _))
    have : CompactSpace (cylinder J.word) :=
      isCompact_iff_compactSpace.mp (isClosed_cylinder J.word).isCompact
    have hrange : range f = Wbar := by
      ext u
      constructor
      · rintro ⟨⟨x, ⟨r, hr0, hr1⟩⟩, rfl⟩
        rcases eq_or_lt_of_le hr0 with rfl | hrpos
        · exact Or.inr (Or.inl ⟨x, by simp [f]⟩)
        · rcases eq_or_lt_of_le hr1 with rfl | hrlt
          · exact Or.inr (Or.inr ⟨x, by simp [f]⟩)
          · left
            refine ⟨(x.val, _), ⟨x.property, ?_, ?_⟩, rfl⟩
            · have := J.lt x; nlinarith
            · have := J.lt x; nlinarith
      · rintro (⟨⟨x, ⟨t, ht0, ht1⟩⟩, ⟨hx, hlt0, hlt1⟩, rfl⟩ | ⟨x, rfl⟩ | ⟨x, rfl⟩)
        · let r := (t - (J.g₀ ⟨x, hx⟩).val) / ((J.g₁ ⟨x, hx⟩).val - (J.g₀ ⟨x, hx⟩).val)
          have hden : 0 < (J.g₁ ⟨x, hx⟩).val - (J.g₀ ⟨x, hx⟩).val := sub_pos.mpr (J.lt ⟨x, hx⟩)
          have hr0 : 0 ≤ r := div_nonneg (by linarith) hden.le
          have hr1 : r ≤ 1 := (div_le_one hden).mpr (by linarith)
          refine ⟨(⟨x, hx⟩, ⟨r, hr0, hr1⟩), ?_⟩
          simp only [f, openChart]
          congr 2; simp only [r]; field_simp [hden.ne']; ring
        · exact ⟨(x, ⟨0, le_refl 0, by norm_num⟩), by simp [f]⟩
        · exact ⟨(x, ⟨1, by norm_num, le_refl 1⟩), by simp [f]⟩
    rw [← hrange]
    exact (isCompact_range hf_cont).isClosed
  have hExt_open : IsOpen Wbarᶜ := hWbar_closed.isOpen_compl
  have hExt_ne : Wbarᶜ.Nonempty := by
    refine ⟨mkK (fun _ ↦ false) ⟨0, by norm_num⟩, ?_⟩
    have hnotChart : mkK (fun _ ↦ false) ⟨0, by norm_num⟩ ∉ range openChart := by
      rw [range_openChart]
      intro hmem
      apply hmem
      change mkC 0 ((res 0 (fun _ ↦ false) : ℝ) + 0) = (0 : AddCircle (1 : ℝ))
      simp [res_zero]; rfl
    rintro (⟨p, -, hp⟩ | ⟨x, hx⟩ | ⟨x, hx⟩)
    · exact hnotChart ⟨p, hp⟩
    · exact hnotChart ⟨_, hx⟩
    · exact hnotChart ⟨_, hx⟩
  -- If `S ∩ J.carrier = ∅`, then `W` and `Wbarᶜ` separate `S`, contradicting `IsPreconnected S`.
  by_contra hemp
  rw [not_nonempty_iff_eq_empty] at hemp
  have hcov : S ⊆ W ∪ Wbarᶜ := fun u huS ↦ by
    by_cases huW : u ∈ W
    · exact Or.inl huW
    · right
      rintro (huW' | huJ)
      · exact huW huW'
      · have : u ∈ S ∩ J.carrier := ⟨huS, huJ⟩
        rw [hemp] at this; exact this
  have hSW : (S ∩ W).Nonempty := by
    obtain ⟨u, huW, huS⟩ := (dense_iff_inter_open.mp hd) W hWopen hWne
    exact ⟨u, huS, huW⟩
  have hSE : (S ∩ Wbarᶜ).Nonempty := by
    obtain ⟨u, huE, huS⟩ := (dense_iff_inter_open.mp hd) Wbarᶜ hExt_open hExt_ne
    exact ⟨u, huS, huE⟩
  obtain ⟨u, -, huW, huE⟩ := hS W Wbarᶜ hWopen hExt_open hcov hSW hSE
  exact huE (Or.inl huW)

end AdmissiblePair

/-! ### Lemma 2 (`mix`): Avoiding a countable family of admissible pairs of graphs -/

/-- **Lemma 2 (`mix`):** Given a countable family `(J_i)` of admissible pairs of graphs, a finite
set `F ⊆ D`, and a binary coloring `c : D → Bool` that is nonconstant on `D \ F`, there is a
point `k ∈ closure (D₀) ∩ closure (D₁)` outside `F ∪ ⋃_i (J_i \ D)`. -/
theorem exists_mixing_point_avoiding (J : ℕ → AdmissiblePair) {F : Set K} (hF : F.Finite)
    (c : D → Bool)
    (h0 : ∃ d : D, d.val ∉ F ∧ c d = false)
    (h1 : ∃ d : D, d.val ∉ F ∧ c d = true) :
    let C0 : Set K := {u | ∃ h : u ∈ D, u ∉ F ∧ c ⟨u, h⟩ = false}
    let C1 : Set K := {u | ∃ h : u ∈ D, u ∉ F ∧ c ⟨u, h⟩ = true}
    ∃ k ∈ closure C0 ∩ closure C1, k ∉ F ∧ ∀ i, k ∉ (J i).carrier \ D := by
  intro C0 C1
  let H : Set K := closure C0 ∩ closure C1
  by_cases hHD : (H ∩ (D \ F)).Nonempty
  · obtain ⟨k, hkH, hkD, hkF⟩ := hHD
    exact ⟨k, hkH, hkF, fun _ h ↦ h.2 hkD⟩
  · -- Then `H ∩ D ⊆ F`, and `K \ closure C1` and `K \ closure C0` are disjoint nonempty open sets
    -- whose union is `K \ H`.
    have hH_sub_F : H ∩ D ⊆ F := fun u ⟨huH, huD⟩ ↦ by
      by_contra huF
      exact hHD ⟨u, huH, huD, huF⟩
    have hcov : closure C0 ∪ closure C1 = univ := by
      have hDsub : D \ F ⊆ C0 ∪ C1 := fun u ⟨huD, huF⟩ ↦ by
        cases hc : c ⟨u, huD⟩
        · exact Or.inl ⟨huD, huF, hc⟩
        · exact Or.inr ⟨huD, huF, hc⟩
      rw [← closure_union]
      have hden := (dense_D_sdiff_finite hF).mono hDsub
      exact hden.closure_eq
    let U0 : Set K := (closure C1)ᶜ
    let U1 : Set K := (closure C0)ᶜ
    have hU0_open : IsOpen U0 := isClosed_closure.isOpen_compl
    have hU1_open : IsOpen U1 := isClosed_closure.isOpen_compl
    have hU0_ne : U0.Nonempty := by
      obtain ⟨⟨d, hdD⟩, hdF, hdc⟩ := h0
      refine ⟨d, fun hd1 ↦ ?_⟩
      have hd0 : d ∈ closure C0 := subset_closure ⟨hdD, hdF, hdc⟩
      exact hdF (hH_sub_F ⟨⟨hd0, hd1⟩, hdD⟩)
    have hU1_ne : U1.Nonempty := by
      obtain ⟨⟨d, hdD⟩, hdF, hdc⟩ := h1
      refine ⟨d, fun hd0 ↦ ?_⟩
      have hd1 : d ∈ closure C1 := subset_closure ⟨hdD, hdF, hdc⟩
      exact hdF (hH_sub_F ⟨⟨hd0, hd1⟩, hdD⟩)
    -- Every leaf meets `H`.
    have hleaf_meets_H : ∀ x : Cantor, (leaf x ∩ H).Nonempty := fun x ↦ by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have hLcov : leaf x ⊆ U0 ∪ U1 := fun u huL ↦ by
        by_contra hnot
        have hu0 : u ∈ closure C0 := by by_contra h; exact hnot (Or.inr h)
        have hu1 : u ∈ closure C1 := by by_contra h; exact hnot (Or.inl h)
        have : u ∈ leaf x ∩ H := ⟨huL, hu0, hu1⟩
        rw [hemp] at this; exact this
      have hLU0 : (leaf x ∩ U0).Nonempty := by
        obtain ⟨u, huU, huL⟩ := (dense_iff_inter_open.mp (dense_leaf x)) U0 hU0_open hU0_ne
        exact ⟨u, huL, huU⟩
      have hLU1 : (leaf x ∩ U1).Nonempty := by
        obtain ⟨u, huU, huL⟩ := (dense_iff_inter_open.mp (dense_leaf x)) U1 hU1_open hU1_ne
        exact ⟨u, huL, huU⟩
      obtain ⟨u, -, hu0, hu1⟩ := isPreconnected_leaf x U0 U1 hU0_open hU1_open hLcov hLU0 hLU1
      have : u ∈ closure C0 ∪ closure C1 := hcov ▸ mem_univ u
      rcases this with h | h
      · exact hu1 h
      · exact hu0 h
    -- For each graph `g` of `J i`, the horizontal projection of `graph ∩ H` is closed and nowhere
    -- dense in `Cantor`.
    have hclosed_nwd_graph : ∀ (w : List Bool) (g : cylinder w → Set.Ioo (0 : ℝ) 1),
        Continuous g → Dense {x : cylinder w | openChart (x.val, g x) ∈ D} →
        let P : Set Cantor := {x | ∃ hx : x ∈ cylinder w, openChart (x, g ⟨x, hx⟩) ∈ H}
        IsClosed P ∧ interior P = ∅ := by
      intro w g hg hden P
      have hH_closed : IsClosed H := isClosed_closure.inter isClosed_closure
      have hP_closed : IsClosed P := by
        let f : cylinder w → K := fun x ↦ openChart (x.val, g x)
        have hf : Continuous f := continuous_openChart.comp (continuous_subtypeVal.prodMk hg)
        have : CompactSpace (cylinder w) :=
          isCompact_iff_compactSpace.mp (isClosed_cylinder w).isCompact
        have hEq : P = Subtype.val '' (f ⁻¹' H) := by
          ext x
          simp only [P, mem_ofPred_eq, mem_image, mem_preimage, f, Subtype.exists]
          exact ⟨fun ⟨hx, hH⟩ ↦ ⟨x, hx, hH, rfl⟩, fun ⟨_, hx, hH, rfl⟩ ↦ ⟨hx, hH⟩⟩
        rw [hEq]
        exact ((hH_closed.preimage hf).isCompact.image continuous_subtypeVal).isClosed
      refine ⟨hP_closed, ?_⟩
      by_contra hne
      obtain ⟨x₀, hx₀⟩ := ne_empty_iff_nonempty.mp hne
      obtain ⟨v, -, hsub⟩ := exists_cylinder_subset_of_isOpen isOpen_interior hx₀
      have hv_sub_P : cylinder v ⊆ P := hsub.trans interior_subset
      -- Every `x ∈ cylinder v` lies in `cylinder w`, and
      -- `{x ∈ cylinder v | openChart (x, g x) ∈ D}` is infinite, contradicting `H ∩ D ⊆ F`.
      have hV_sub_W : cylinder v ⊆ cylinder w := fun x hx ↦ (hv_sub_P hx).1
      let Vsub : Set (cylinder w) := Subtype.val ⁻¹' cylinder v
      have hVsub_open : IsOpen Vsub := (isOpen_cylinder v).preimage continuous_subtypeVal
      have hVsub_inf : Vsub.Infinite := by
        intro hfin
        have hEq : cylinder v = Subtype.val '' Vsub := by
          ext x
          simp only [Vsub, mem_image, mem_preimage, Subtype.exists]
          exact ⟨fun hx ↦ ⟨x, hV_sub_W hx, hx, rfl⟩, fun ⟨_, _, hx, rfl⟩ ↦ hx⟩
        exact cylinder_infinite v (hEq ▸ hfin.image Subtype.val)
      have hVD_fin : (Vsub ∩ {x : cylinder w | openChart (x.val, g x) ∈ D}).Finite := by
        refine (hF.preimage (f := fun x : cylinder w ↦ openChart (x.val, g x)) ?_).subset ?_
        · intro a _ b _ hEq
          exact Subtype.ext (congrArg Prod.fst (openChart_injective hEq))
        · intro x ⟨hxV, hxD⟩
          exact hH_sub_F ⟨(hv_sub_P hxV).2, hxD⟩
      have hdiff_ne :
          (Vsub \ (Vsub ∩ {x : cylinder w | openChart (x.val, g x) ∈ D})).Nonempty :=
        (hVsub_inf.sdiff hVD_fin).nonempty
      have hdiff_open :
          IsOpen (Vsub \ (Vsub ∩ {x : cylinder w | openChart (x.val, g x) ∈ D})) :=
        hVsub_open.sdiff hVD_fin.isClosed
      obtain ⟨z, ⟨hzV, hznot⟩, hzD⟩ := (dense_iff_inter_open.mp hden) _ hdiff_open hdiff_ne
      exact hznot ⟨hzV, hzD⟩
    -- Collect all closed nowhere dense sets to avoid in `Cantor`:
    -- horizontal coordinates of `F`, and `T^j`-translates of graph projections `P₀ i, P₁ i`.
    let PF : Set Cantor := {x | ∃ t : Set.Icc (0 : ℝ) 1, mkK x t ∈ F}
    have hPF_fin : PF.Finite := by
      -- Each point `u ∈ F` has at most 2 preimage horizontal coordinates (`t = 0` or `t = 1`).
      have hsub : PF ⊆ ⋃ u ∈ F, {x | ∃ t : Set.Icc (0 : ℝ) 1, mkK x t = u} := by
        intro x ⟨t, ht⟩
        exact mem_biUnion ht ⟨t, rfl⟩
      refine (hF.biUnion fun u _ ↦ ?_).subset hsub
      obtain ⟨y, ⟨s, hs0, hs1le⟩, hs1, rfl⟩ := exists_rep_Ico u
      refine (Set.finite_singleton y |>.union (Set.finite_singleton (subOne y))).subset ?_
      rintro x ⟨t, ht⟩
      have hrel := Quotient.exact ht
      rcases hrel with h' | ⟨_, _, hy⟩ | ⟨_, hs1', _⟩
      · exact Or.inl (congrArg Prod.fst h')
      · change y = addOne x at hy
        exact Or.inr (by rw [hy, subOne_addOne]; rfl)
      · exact False.elim (hs1.ne hs1')
    let bad0 (i : ℕ) : Set Cantor :=
      {x | ∃ hx : x ∈ cylinder (J i).word, openChart (x, (J i).g₀ ⟨x, hx⟩) ∈ H}
    let bad1 (i : ℕ) : Set Cantor :=
      {x | ∃ hx : x ∈ cylinder (J i).word, openChart (x, (J i).g₁ ⟨x, hx⟩) ∈ H}
    have hdense_compl_trans : ∀ {P : Set Cantor}, IsClosed P → interior P = ∅ → ∀ j : ℤ,
        IsOpen (odometerPow j '' P)ᶜ ∧ Dense (odometerPow j '' P)ᶜ := by
      intro P hPc hPint j
      have hcl : IsClosed (odometerPow j '' P) :=
        (odometerPow j).isClosedMap P hPc
      refine ⟨hcl.isOpen_compl, ?_⟩
      rw [dense_iff_closure_eq, closure_compl]
      have hint : interior (odometerPow j '' P) = odometerPow j '' interior P :=
        ((odometerPow j).image_interior P).symm
      rw [hint, hPint, image_empty, compl_empty]
    have hPF_nwd : IsClosed PF ∧ interior PF = ∅ := by
      refine ⟨hPF_fin.isClosed, ?_⟩
      by_contra hne
      obtain ⟨x₀, hx₀⟩ := ne_empty_iff_nonempty.mp hne
      obtain ⟨v, -, hv⟩ := exists_cylinder_subset_of_isOpen isOpen_interior hx₀
      exact cylinder_infinite v (hPF_fin.subset (hv.trans interior_subset))
    -- Indexed countable family of open dense sets in `Cantor`.
    let ι := ℤ ⊕ (ℕ × ℤ) ⊕ (ℕ × ℤ)
    let U : ι → Set Cantor
      | Sum.inl j => (odometerPow j '' PF)ᶜ
      | Sum.inr (Sum.inl (i, j)) => (odometerPow j '' bad0 i)ᶜ
      | Sum.inr (Sum.inr (i, j)) => (odometerPow j '' bad1 i)ᶜ
    have hUo : ∀ a : ι, IsOpen (U a) := by
      rintro (j | ⟨i, j⟩ | ⟨i, j⟩)
      · exact (hdense_compl_trans hPF_nwd.1 hPF_nwd.2 j).1
      · have h := hclosed_nwd_graph (J i).word (J i).g₀ (J i).cont₀ (J i).dense₀
        exact (hdense_compl_trans h.1 h.2 j).1
      · have h := hclosed_nwd_graph (J i).word (J i).g₁ (J i).cont₁ (J i).dense₁
        exact (hdense_compl_trans h.1 h.2 j).1
    have hUd : ∀ a : ι, Dense (U a) := by
      rintro (j | ⟨i, j⟩ | ⟨i, j⟩)
      · exact (hdense_compl_trans hPF_nwd.1 hPF_nwd.2 j).2
      · have h := hclosed_nwd_graph (J i).word (J i).g₀ (J i).cont₀ (J i).dense₀
        exact (hdense_compl_trans h.1 h.2 j).2
      · have h := hclosed_nwd_graph (J i).word (J i).g₁ (J i).cont₁ (J i).dense₁
        exact (hdense_compl_trans h.1 h.2 j).2
    have hden_inter : Dense (⋂ a : ι, U a) := dense_iInter_of_isOpen hUo hUd
    obtain ⟨x, hx⟩ := hden_inter.nonempty
    simp only [mem_iInter] at hx
    obtain ⟨k, hkL, hkH⟩ := hleaf_meets_H x
    refine ⟨k, hkH, ?_, ?_⟩
    · intro hkF
      obtain ⟨y, t, _, rfl⟩ := exists_rep_Ico k
      obtain ⟨j, hj⟩ := (mem_leaf_iff_orbit x y t).mp hkL
      have hyPF : y ∈ PF := ⟨t, hkF⟩
      have hxbad : x ∈ odometerPow (-j) '' PF :=
        ⟨y, hyPF, by rw [← hj, ← odometerPow_add, add_neg_cancel, odometerPow_zero]⟩
      exact hx (Sum.inl (-j)) hxbad
    · intro i ⟨hkJ, _⟩
      rcases hkJ with ⟨⟨y, hyw⟩, rfl⟩ | ⟨⟨y, hyw⟩, rfl⟩
      · obtain ⟨j, hj⟩ := (mem_leaf_iff_orbit x y _).mp hkL
        have hybad : y ∈ bad0 i := ⟨hyw, hkH⟩
        have hxbad : x ∈ odometerPow (-j) '' bad0 i :=
          ⟨y, hybad, by rw [← hj, ← odometerPow_add, add_neg_cancel, odometerPow_zero]⟩
        exact hx (Sum.inr (Sum.inl (i, -j))) hxbad
      · obtain ⟨j, hj⟩ := (mem_leaf_iff_orbit x y _).mp hkL
        have hybad : y ∈ bad1 i := ⟨hyw, hkH⟩
        have hxbad : x ∈ odometerPow (-j) '' bad1 i :=
          ⟨y, hybad, by rw [← hj, ← odometerPow_add, add_neg_cancel, odometerPow_zero]⟩
        exact hx (Sum.inr (Sum.inr (i, -j))) hxbad

end TopologyByExample.PolishBiconnectedVL
