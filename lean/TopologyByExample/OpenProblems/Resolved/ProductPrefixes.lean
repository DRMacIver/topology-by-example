/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import all TopologyByExample.OpenProblems.Resolved.ProductExtension
import Mathlib.Tactic

/-!
# Extending from finite subproducts

A continuous majorant on the product tells how many initial coordinates
suffice for an approximation at any given point of the subproduct. Continuous
cutoffs restrict attention to a locally finite family of suitable lengths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology Cardinal
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.ProductExtension

open Opit2Ch01To17

variable {X : ℕ → Type} [∀ i, TopologicalSpace (X i)] {A : ∀ i, Set (X i)}

private abbrev Head (A : ∀ i, Set (X i)) (n : ℕ) := Set.pi univ (fun i : Fin (n + 1) ↦ A i.val)

private def take (X : ℕ → Type) [∀ i, TopologicalSpace (X i)] (n : ℕ) :
    C((∀ i, X i), ∀ i : Fin (n + 1), X i.val) :=
  ⟨fun x i ↦ x i.val, continuous_pi fun _ ↦ continuous_apply _⟩

private def part (x : Box A) (n : ℕ) : Head A n :=
  ⟨take X n x, fun _ _ ↦ x.property _ trivial⟩

namespace Marks

variable (d : Marks A)

private def attach (n : ℕ) : C(Head A n, Box A) where
  toFun y := ⟨fun i ↦ if h : i < n + 1 then y.val ⟨i, h⟩ else d.z false i, fun i _ ↦ by
    dsimp only
    split
    · rename_i hi; exact y.property ⟨i, hi⟩ trivial
    · exact d.mem _ _⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases h : i < n + 1
    · simp only [dite_eq_left h]
      exact (continuous_apply (⟨i, h⟩ : Fin (n + 1))).comp continuous_subtypeVal
    simp only [dite_eq_right h]
    exact continuous_const

private theorem attach_part (x : Box A) (n : ℕ) :
    d.attach n (part x n) = d.stop x (n + 1 : ℕ) false := by
  refine Subtype.ext (funext fun i ↦ ?_)
  rw [d.stop_at]
  change (if i < n + 1 then x.val i else d.z false i) = _
  simp

private theorem threshold (h : IsUOmegaEmbedded (Set.pi univ A))
    (E : C(Box A × Box A, ℝ)) (hd : ∀ x, E (x, x) = 0) {ε : ℝ} (hε : 0 < ε) :
    ∃ B : C((∀ i, X i), ℝ), (∀ y, 0 ≤ B y) ∧
      ∀ (x : Box A) (n : ℕ), B x.val < n → E (x, d.attach n (part x n)) < ε := by
  let F : C(Box A × OnePoint ℕ, ℝ) :=
    ⟨fun z ↦ E (z.1, d.stop z.1 z.2 false),
      E.continuous.comp (continuous_fst.prodMk (d.stop_cont false))⟩
  let u (n : ℕ) : C(Box A, ℝ) :=
    ⟨fun y ↦ ((2 * F (y, (n + 1 : ℕ)) / ε) - 1) * n, by fun_prop (disch := positivity)⟩
  obtain ⟨G, hg⟩ := envelope u fun x ↦ by
    obtain ⟨N, hn⟩ := near_infty F x (half_pos hε)
    refine ⟨N, ?_⟩
    filter_upwards [hn] with y hy
    intro n hN
    have hv := (abs_lt.mp (hy (n + 1) (by omega))).2
    rw [show F (x, ∞) = 0 from hd x] at hv
    exact mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr ((div_le_one hε).mpr (by linarith)))
      (Nat.cast_nonneg n)
  obtain ⟨B, hb⟩ := h G
  refine ⟨⟨fun y ↦ |B y|, B.continuous.abs⟩, fun _ ↦ abs_nonneg _, fun x n hn ↦ ?_⟩
  rw [d.attach_part]
  change F (x, (n + 1 : ℕ)) < ε
  by_contra! hF
  apply hn.not_ge
  apply le_trans _ (((hg x).2.1 n).trans ((hb x).trans (le_abs_self _)))
  exact le_mul_of_one_le_left (Nat.cast_nonneg n) (show 1 ≤ 2 * F (x, (n + 1 : ℕ)) / ε - 1 by
    have : (2 : ℝ) ≤ 2 * F (x, (n + 1 : ℕ)) / ε := (le_div_iff₀ hε).mpr (by linarith)
    linarith)

end Marks

section Cutoffs

variable {Y : Type} [TopologicalSpace Y] (B : C(Y, ℝ))

private def weight (n : ℕ) : C(Y, ℝ) :=
  ⟨fun y ↦ max 0 (min 1 (min (n - B y) (B y + 3 - n))), by fun_prop⟩

private theorem weight_bound (n) (y) : weight B n y ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private theorem weight_lt (n) (y) (h : weight B n y ≠ 0) : B y < n := by
  by_contra! hn
  exact h (max_eq_left ((min_le_right _ _).trans ((min_le_left _ _).trans (sub_nonpos.mpr hn))))

private theorem weight_one (y) (h : 0 ≤ B y) : ∃ n, weight B n y = 1 := by
  let n := ⌊B y⌋₊ + 2
  refine ⟨n, ?_⟩
  have ht : (n : ℝ) = ⌊B y⌋₊ + (2 : ℝ) := by simp [n]
  have hh : 1 ≤ min (n - B y) (B y + 3 - n) :=
    le_min (by linarith [Nat.lt_floor_add_one (B y)]) (by linarith [Nat.floor_le h])
  simp [weight, min_eq_left hh]

private theorem weight_loc (x : Y) :
    ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, weight B n y = 0 := by
  obtain ⟨N, hn⟩ := exists_nat_gt (B x + 3)
  refine ⟨N, ?_⟩
  filter_upwards [B.continuous.continuousAt (gt_mem_nhds (show B x < N - 3 by linarith))]
    with y hy
  intro n h
  change B y < N - 3 at hy
  exact max_eq_left ((min_le_right _ _).trans ((min_le_right _ _).trans
    (show B y + 3 - n ≤ 0 by linarith [(Nat.cast_le (α := ℝ)).mpr h])))

end Cutoffs

section Functions

private theorem exact_of_approx {Y : Type} [TopologicalSpace Y] {S : Set Y}
    (f : C(S, ℝ)) (ha : ∀ ε : ℝ, 0 < ε → ∃ g : C(Y, ℝ), ∀ x : S, |g x - f x| ≤ ε) :
    ∃ g : C(Y, ℝ), ∀ x : S, g x = f x := by
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  choose g hg using fun n ↦ ha (r n) (by unfold r; positivity)
  let u (n : ℕ) (y : Y) := max (-(2 * r n)) (min (2 * r n) (g (n + 1) y - g n y))
  have hb (n) (y) : ‖u n y‖ ≤ 2 * r n := by
    rw [Real.norm_eq_abs, abs_le]
    have hr : 0 ≤ r n := by unfold r; positivity
    exact ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩
  have he (n) (x : S) : u n x = g (n + 1) x - g n x := by
    have hr : r (n + 1) ≤ r n := by
      unfold r
      rw [pow_succ]
      linarith [show (0 : ℝ) ≤ (1 / 2) ^ n by positivity]
    have h₀ := abs_le.mp (hg n x)
    have h₁ := abs_le.mp (hg (n + 1) x)
    exact (congrArg (max (-(2 * r n))) (min_eq_right (show
      g (n + 1) x - g n x ≤ 2 * r n by linarith))).trans (max_eq_right (by linarith))
  have hs : Summable fun n ↦ 2 * r n := summable_geometric_two.mul_left _
  have hc : Continuous fun y ↦ ∑' n, u n y :=
    continuous_tsum (fun n ↦ by unfold u; fun_prop) hs hb
  refine ⟨⟨fun y ↦ (∑' n, u n y) + g 0 y, hc.add (g 0).continuous⟩, fun x ↦ ?_⟩
  have ht := ((hs.of_norm_bounded fun n ↦ hb n x).hasSum.tendsto_sum_nat).add_const (g 0 x)
  have ht' : Tendsto (fun n ↦ g n x) atTop (𝓝 (f x)) := by
    rw [tendsto_iff_dist_tendsto_zero]
    exact squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ by rw [Real.dist_eq]; exact hg n x)
      summable_geometric_two.tendsto_atTop_zero
  refine tendsto_nhds_unique (ht.congr fun n ↦ ?_) ht'
  simp only [he, Finset.sum_range_sub (fun j ↦ g j x), sub_add_cancel]

private theorem nonnegative (d : Marks A) (h : IsUOmegaEmbedded (Set.pi univ A))
    (hh : ∀ n, IsCEmbedded (Head A n)) (f : C(Box A, ℝ)) (hf : ∀ x, 0 ≤ f x) :
    ∃ g : C((∀ i, X i), ℝ), ∀ x : Box A, g x.val = f x := by
  apply exact_of_approx f
  intro ε hε
  let E : C(Box A × Box A, ℝ) := ⟨fun z ↦ |f z.2 - f z.1|, by fun_prop⟩
  obtain ⟨B, hB, hb⟩ := d.threshold h E (fun x ↦ by simp [E]) hε
  choose g hg using fun n ↦ hh n (f.comp (d.attach n))
  let u (n : ℕ) : C((∀ i, X i), ℝ) := ⟨fun y ↦ weight B n y * g n (take X n y), by fun_prop⟩
  obtain ⟨v, hv⟩ := envelope u fun x ↦ by
    obtain ⟨N, hN⟩ := weight_loc B x
    refine ⟨N, ?_⟩
    filter_upwards [hN] with y hy
    intro n hn
    simp [u, hy n hn]
  refine ⟨v, fun x ↦ ?_⟩
  have estimate (n : ℕ) (hn : weight B n x.val ≠ 0) :
      |g n (take X n x) - f x| ≤ ε := by
    change |g n (part x n).val - f x| ≤ ε
    rw [hg]
    exact (hb x n (weight_lt B _ _ hn)).le
  rw [abs_le]
  constructor
  · obtain ⟨n, hn⟩ := weight_one B x.val (hB _)
    have hvn := (hv x.val).2.1 n
    simp only [u, ContinuousMap.coe_mk, hn, one_mul] at hvn
    linarith [(abs_le.mp (estimate n (by simp [hn]))).1]
  apply sub_le_iff_le_add'.mpr
  have hpos : 0 ≤ f x + ε := add_nonneg (hf _) hε.le
  apply (hv x.val).2.2 _ hpos
  intro n
  simp only [u, ContinuousMap.coe_mk]
  by_cases hn : weight B n x.val = 0
  · rwa [hn, zero_mul]
  have hgn : g n (take X n x) ≤ f x + ε := by linarith [(abs_le.mp (estimate n hn)).2]
  exact (mul_le_mul_of_nonneg_left hgn (weight_bound B n _).1).trans
    (mul_le_of_le_one_left hpos (weight_bound B n _).2)

/-- A continuous majorant for every real function on the subproduct and
extensions on each finite prefix suffice to give extensions on the product. -/
public theorem op3069 : OhtaYamazakiCountableProductUOmegaAndFiniteCEmbedded := by
  intro X t A h he hh f
  obtain ⟨d⟩ := choose_marks (A := A) fun i ↦ ⟨(h i).1, (h i).2.2⟩
  obtain ⟨p, hp⟩ := nonnegative d he hh (f ⊔ 0) (fun _ ↦ le_max_right _ _)
  obtain ⟨q, hq⟩ := nonnegative d he hh ((-f) ⊔ 0) (fun _ ↦ le_max_right _ _)
  refine ⟨p - q, fun x ↦ ?_⟩
  change p x.val - q x.val = f x
  rw [hp, hq]
  change max (f x) 0 - max (-(f x)) 0 = f x
  grind

end Functions

section Covers

variable {Y : Type} [TopologicalSpace Y] {ι : Type}

private theorem maximum [Nonempty ι] (u : ι → C(Y, ℝ))
    (h : LocallyFinite fun i ↦ {y | u i y ≠ 0}) (hu : ∀ i y, 0 ≤ u i y) :
    ∃ M : C(Y, ℝ), ∀ y, (∃ i, M y = u i y) ∧ ∀ i, u i y ≤ M y := by
  classical
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  have pt (y : Y) : ∃ i, ∀ j, u j y ≤ u i y := by
    let s := insert i₀ (h.point_finite y).toFinset
    obtain ⟨i, -, hi⟩ := s.exists_max_image (fun j ↦ u j y)
      ⟨i₀, Finset.mem_insert_self _ _⟩
    refine ⟨i, fun j ↦ ?_⟩
    by_cases hj : u j y = 0
    · exact hj.trans_le (hu i y)
    exact hi j (Finset.mem_insert_of_mem ((h.point_finite y).mem_toFinset.mpr hj))
  choose i hi using pt
  let M := fun y ↦ u (i y) y
  refine ⟨⟨M, continuous_iff_continuousAt.mpr ?_⟩, fun y ↦ ⟨⟨i y, rfl⟩, hi y⟩⟩
  intro x
  obtain ⟨U, hx, hf⟩ := h x
  let s := insert i₀ hf.toFinset
  have hs : s.Nonempty := ⟨i₀, Finset.mem_insert_self _ _⟩
  have hc := ContinuousAt.finset_sup'_apply (f := fun j y ↦ u j y) hs
    (x := x) (fun _ _ ↦ ContinuousMap.continuous _ |>.continuousAt)
  apply hc.congr
  filter_upwards [hx] with y hy
  apply le_antisymm (Finset.sup'_le hs _ (fun j _ ↦ hi y j))
  by_cases hn : u (i y) y = 0
  · exact hn.trans_le ((hu i₀ y).trans
      (Finset.le_sup' (fun j ↦ u j y) (Finset.mem_insert_self _ _)))
  exact Finset.le_sup' (fun j ↦ u j y)
    (Finset.mem_insert_of_mem (hf.mem_toFinset.mpr ⟨y, hn, hy⟩))

private theorem cushions [Nonempty Y] {𝒰 : Set (Set Y)} (h : IsNormalOpenCover 𝒰) :
    ∃ (E : C(Y × Y, ℝ)) (V : 𝒰 → Set Y), (∀ x, E (x, x) = 0) ∧
      IsNormalOpenCover (range V) ∧ ∀ i, ∀ x y, y ∈ V i → E (x, y) < 1 / 2 → x ∈ i.val := by
  obtain ⟨ι, U, hu, hv, hc⟩ := h.2.2
  have cover (y : Y) : ∃ i, y ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ y)
  have : Nonempty ι := ⟨(cover (Classical.arbitrary Y)).choose⟩
  choose p hp using fun i ↦ (hv i).1
  choose a ha hs using fun i ↦ (hv i).2
  let label (i) : 𝒰 := ⟨a i, ha i⟩
  let u (i) : C(Y, ℝ) := ⟨fun y ↦ |p i y|, (p i).continuous.abs⟩
  have ulf : LocallyFinite fun i ↦ {y | u i y ≠ 0} := by
    simpa only [u, ContinuousMap.coe_mk, abs_ne_zero, ← hp] using hu
  obtain ⟨M, hm⟩ := maximum u ulf (fun _ _ ↦ abs_nonneg _)
  have pos (y) : 0 < M y := by
    obtain ⟨i, hi⟩ := cover y
    rw [hp] at hi
    exact (abs_pos.mpr hi).trans_le ((hm y).2 i)
  let v (i) : C(Y, ℝ) :=
    ⟨fun y ↦ u i y / M y, (u i).continuous.div M.continuous (fun _ ↦ (pos _).ne')⟩
  have vp (i y) : 0 ≤ v i y := div_nonneg (abs_nonneg _) (pos _).le
  have vm (i y) (h : 0 < v i y) : y ∈ U i := by
    rw [hp]
    intro hn
    exact h.ne (by simp [v, u, show p i y = 0 from hn])
  let w (i) : C(Y × Y, ℝ) := ⟨fun z ↦ max 0 (v i z.2 - v i z.1), by fun_prop⟩
  have wlf : LocallyFinite fun i ↦ {z | w i z ≠ 0} := by
    refine (hu.preimage_continuous continuous_snd).subset fun i z hz ↦ ?_
    apply vm
    by_contra! hn
    exact hz (max_eq_left (sub_nonpos.mpr (hn.trans (vp _ _))))
  obtain ⟨E, he⟩ := maximum w wlf (fun _ _ ↦ le_max_left _ _)
  let W (i) := {y | 1 / 2 < v i y}
  let V (j : 𝒰) := {y | ∃ i, label i = j ∧ y ∈ W i}
  have hw (i) : W i ⊆ V (label i) := fun _ hy ↦ ⟨i, rfl, hy⟩
  have hwc : ⋃ i, W i = Set.univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨i, hi⟩ := (hm y).1
    exact mem_iUnion.mpr ⟨i, by simp [W, v, ← hi, div_self (pos y).ne']; norm_num⟩
  refine ⟨E, V, fun x ↦ ?_, ⟨?_, ?_, ι, W, ?_, ?_, hwc⟩, ?_⟩
  · obtain ⟨i, hi⟩ := (he (x, x)).1
    rw [hi]
    simp [w]
  · rintro _ ⟨j, rfl⟩
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro y ⟨i, hi, hy⟩
    exact mem_of_superset ((isOpen_lt continuous_const (v i).continuous).mem_nhds hy)
      (fun _ h ↦ ⟨i, hi, h⟩)
  · apply eq_univ_of_forall
    intro y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, W i from hwc.symm ▸ mem_univ _)
    exact mem_sUnion.mpr ⟨_, mem_range_self (label i), hw i hi⟩
  · exact hu.subset fun i y hy ↦ vm i y ((by norm_num : (0 : ℝ) < 1 / 2).trans hy)
  · intro i
    refine ⟨⟨⟨fun y ↦ max 0 (v i y - 1 / 2), by fun_prop⟩, ?_⟩,
      _, mem_range_self (label i), hw i⟩
    ext y
    change (1 / 2 : ℝ) < v i y ↔ max 0 (v i y - 1 / 2) ≠ 0
    grind
  · rintro _ x y ⟨i, rfl, hy⟩ hxy
    change (1 / 2 : ℝ) < v i y at hy
    have hle : v i y - v i x ≤ E (x, y) := (le_max_right 0 _).trans ((he (x, y)).2 i)
    exact hs i (vm i x (by linarith))

private theorem pull {Z : Type} [TopologicalSpace Z] (p : C(Z, Y))
    {V : ι → Set Y} (hv : IsNormalOpenCover (range V)) :
    IsNormalOpenCover (range (fun i ↦ p ⁻¹' V i)) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (hv.1 _ (mem_range_self _)).preimage p.continuous
  · apply eq_univ_of_forall
    intro z
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_sUnion.mp (show p z ∈ ⋃₀ range V by rw [hv.2.1]; trivial)
    exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩
  obtain ⟨κ, W, hw, hb, hc⟩ := hv.2.2
  refine ⟨κ, fun i ↦ p ⁻¹' W i, hw.preimage_continuous p.continuous, fun i ↦ ?_, ?_⟩
  · obtain ⟨⟨f, hf⟩, _, ⟨j, rfl⟩, hs⟩ := hb i
    exact ⟨⟨f.comp p, by dsimp only; rw [hf]; rfl⟩, _, mem_range_self j, preimage_mono hs⟩
  rw [← preimage_iUnion, hc, preimage_univ]

private theorem combine (B : C(Y, ℝ)) (hB : ∀ y, 0 ≤ B y) {κ : ℕ → Type}
    (W : ∀ n, κ n → Set Y) (hl : ∀ n, LocallyFinite (W n))
    (hc : ∀ n i, IsCozeroSet (W n i)) (hw : ∀ n, ⋃ i, W n i = Set.univ) :
    IsNormalOpenCover (range fun j : Σ n, κ n ↦ W j.1 j.2 ∩ {y | weight B j.1 y ≠ 0}) := by
  let V (j : Σ n, κ n) := W j.1 j.2 ∩ {y | weight B j.1 y ≠ 0}
  have hz (j) : IsCozeroSet (V j) := by
    obtain ⟨f, hf⟩ := hc j.1 j.2
    refine ⟨⟨fun y ↦ f y * weight B j.1 y, by fun_prop⟩, ?_⟩
    ext y
    simp [V, hf]
  have hcov : ⋃ j, V j = Set.univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨n, hn⟩ := weight_one B y (hB _)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, W n i by rw [hw]; trivial)
    exact mem_iUnion.mpr ⟨⟨n, i⟩, hi, hn.trans_ne one_ne_zero⟩
  change IsNormalOpenCover (range V)
  refine ⟨?_, by rw [sUnion_range, hcov], _, V, ?_,
    fun j ↦ ⟨hz j, _, mem_range_self _, Subset.rfl⟩, hcov⟩
  · rintro _ ⟨j, rfl⟩
    obtain ⟨f, hf⟩ := hz j
    rw [hf]
    exact isOpen_ne_fun f.continuous continuous_const
  intro x
  choose U hu hf using fun n ↦ hl n x
  obtain ⟨N, hn⟩ := weight_loc B x
  let S := {y | ∀ n ≥ N, weight B n y = 0}
  refine ⟨S ∩ ⋂ n ∈ Iio N, U n, inter_mem hn
    ((biInter_mem (finite_Iio N)).mpr (fun n _ ↦ hu n)), ?_⟩
  refine ((finite_Iio N).biUnion (fun n _ ↦ (hf n).image (Sigma.mk n))).subset ?_
  rintro ⟨n, i⟩ ⟨y, ⟨hi, hne⟩, hy, hy'⟩
  have hn' : n < N := lt_of_not_ge fun h ↦ hne (hy n h)
  exact mem_iUnion₂.mpr ⟨n, hn', i, ⟨y, hi, mem_iInter₂.mp hy' n hn'⟩, rfl⟩

end Covers

/-- Normal covers of bounded cardinality extend if they extend on each
finite prefix and real-valued continuous functions admit continuous majorants. -/
private theorem lift_cover (d : Marks A) (γ : Cardinal.{0})
    (h : IsUOmegaEmbedded (Set.pi univ A)) (hh : ∀ n, IsPGammaEmbedded (Head A n) γ) :
    IsPGammaEmbedded (Set.pi univ A) γ := by
  intro 𝒰 hu hγ
  have : Nonempty (Box A) := ⟨⟨d.z false, fun i _ ↦ d.mem _ i⟩⟩
  obtain ⟨E, V, hd, hv, he⟩ := cushions hu
  obtain ⟨B, hb, ht⟩ := d.threshold h E hd (by norm_num : (0 : ℝ) < 1 / 2)
  have aux (n : ℕ) : ∃ (κ : Type) (W : κ → Set (∀ i, X i)), LocallyFinite W ∧
      (⋃ i, W i = Set.univ) ∧ ∀ i, IsCozeroSet (W i) ∧
        ∃ U ∈ 𝒰, ∀ x : Box A, x.val ∈ W i → B x.val < n → x ∈ U := by
    obtain ⟨𝒲, hw, hs⟩ := hh n _ (pull (d.attach n) hv) (mk_range_le.trans hγ)
    obtain ⟨κ, W, hl, hc, hcov⟩ := hw.2.2
    refine ⟨κ, fun i ↦ take X n ⁻¹' W i, hl.preimage_continuous (take X n).continuous, ?_,
      fun i ↦ ?_⟩
    · rw [← preimage_iUnion, hcov, preimage_univ]
    obtain ⟨⟨f, hf⟩, U, hU, hsub⟩ := hc i
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hs U hU
    refine ⟨⟨f.comp (take X n), by dsimp only; rw [hf]; rfl⟩, j.val, j.property, fun x hx hk ↦ ?_⟩
    exact he j _ _ (hj (show part x n ∈ Subtype.val ⁻¹' U from hsub hx)) (ht x n hk)
  choose κ W hl hc hs using aux
  refine ⟨_, combine B hb W hl (fun n i ↦ (hs n i).1) hc, ?_⟩
  rintro _ ⟨⟨n, i⟩, rfl⟩
  obtain ⟨U, hU, h⟩ := (hs n i).2
  exact ⟨U, hU, fun x hx ↦ h x hx.1 (weight_lt B _ _ hx.2)⟩

/-- Ohta and Yamazaki's Question 10, using property p(ω) to get continuous
majorants from bounded extensions. -/
public theorem op3068 : OhtaYamazakiCountableProductCStarAndFinitePGammaEmbedded := by
  intro γ _ X t A h he hh
  obtain ⟨d⟩ := choose_marks (A := A) fun i ↦ ⟨(h i).1, (h i).2.2⟩
  refine lift_cover d γ ?_ hh
  intro f
  obtain ⟨g, hg⟩ := op1040 X t A h he f
  exact ⟨g, fun x ↦ (hg x).ge⟩

end TopologyByExample.OpenProblems.Resolved.ProductExtension
