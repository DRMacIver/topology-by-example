/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset

/-!
# Small supported homeomorphisms of the Hilbert cube

We show that the Hilbert cube `ℕ → unitInterval` is locally bumpable
(`Sweep29HTwoHomogeneous.LocalBump`): every point `x` and open `U ∋ x` admit an open `V`,
`x ∈ V ⊆ U`, such that `x` is carried to every point of `V` by a homeomorphism fixing every point
outside `U`. We also show that the complement of a point of the Hilbert cube is connected.

By homogeneity of the Hilbert cube (Keller's theorem, `PolishSpaces.hilbertCube_homogeneous`) it
suffices to work at the centre `(1/2, 1/2, ...)`. Inside a box `|z_j - 1/2| < ε`, `j < N`, the
coordinates from `N` on are moved first, by a homeomorphism `z ↦ (z_{<N}, Φ(μ(z_{<N}), z_{≥N}))`
where `Φ` is an isotopy of the Hilbert cube from the identity carrying the centre to the target
(built from the library's boundary-pushing isotopy `PolishSpaces.exists_isotopy_to_pseudoInterior`
followed by coordinatewise tent maps) and `μ` is a cut-off that is `1` on the smaller box and `0`
outside the larger one. The first `N` coordinates are then moved one at a time by shears
`z ↦ z[i ↦ τ_s(z_i)]`, where `τ_s(x) = x + s · max(0, 1 - |x - 1/2| / ε)` is an increasing tent
map and the parameter `s` is cut off by the other first `N` coordinates. Each of these maps is a
continuous bijection of the compact Hausdorff Hilbert cube, hence a homeomorphism, and each fixes
every point outside the box.

The complement of a point `p` is the union of the slices `{z | z_k = v}` with `v ≠ p_k`, which are
connected and are chained together by nonempty intersections.

Standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set unitInterval Topology

namespace TopologyByExample.OpenProblems.Solutions.Sweep29HHilbertCube

/-- The tent bump of half-width `ε` centred at `1/2`. -/
private noncomputable def bump (ε x : ℝ) : ℝ := max 0 (1 - |x - 1 / 2| / ε)

/-- tent -/
private noncomputable def tent (ε s x : ℝ) : ℝ := x + s * bump ε x

private theorem continuous_bump (ε : ℝ) : Continuous (bump ε) := by unfold bump; fun_prop

private theorem bump_lip {ε : ℝ} (hε : 0 < ε) (x y : ℝ) : |bump ε y - bump ε x| ≤ |y - x| / ε := by
  unfold bump
  rw [max_comm 0, max_comm 0]
  refine (abs_max_sub_max_le_abs _ _ (0 : ℝ)).trans ?_
  rw [show 1 - |y - 1 / 2| / ε - (1 - |x - 1 / 2| / ε) = (|x - 1 / 2| - |y - 1 / 2|) / ε by ring,
    abs_div, abs_of_pos hε]
  refine div_le_div_of_nonneg_right ?_ hε.le
  calc |(|x - 1 / 2| - |y - 1 / 2|)| ≤ |(x - 1 / 2) - (y - 1 / 2)| :=
        abs_abs_sub_abs_le_abs_sub _ _
    _ = |y - x| := by rw [abs_sub_comm]; ring_nf

private theorem strictMono_tent {ε s : ℝ} (hε : 0 < ε) (hs : |s| < ε) : StrictMono (tent ε s) := by
  intro x y hxy
  unfold tent
  have h1 : |s * (bump ε y - bump ε x)| ≤ |s| * ((y - x) / ε) := by
    rw [abs_mul]
    have := bump_lip hε x y
    rw [abs_of_pos (sub_pos.2 hxy)] at this
    exact mul_le_mul_of_nonneg_left this (abs_nonneg _)
  have h2 : |s| * ((y - x) / ε) < y - x := by
    rw [mul_div_assoc', div_lt_iff₀ hε]
    have : 0 < y - x := sub_pos.2 hxy
    nlinarith
  have h3 := neg_abs_le (s * (bump ε y - bump ε x))
  nlinarith

private theorem bump_eq_zero {ε x : ℝ} (hε : 0 < ε) (hx : ε ≤ |x - 1 / 2|) : bump ε x = 0 := by
  unfold bump
  apply max_eq_left
  rw [sub_nonpos, le_div_iff₀ hε]; linarith

private theorem tent_of_far {ε s x : ℝ} (hε : 0 < ε) (hx : ε ≤ |x - 1 / 2|) : tent ε s x = x := by
  simp [tent, bump_eq_zero hε hx]

private theorem tent_half (ε s : ℝ) : tent ε s (1 / 2) = 1 / 2 + s := by
  simp [tent, bump]

private theorem tent_zero_left (ε x : ℝ) : tent ε 0 x = x := by simp [tent]

private theorem tent_zero {ε s : ℝ} (hε : 0 < ε) (hε2 : ε ≤ 1 / 2) : tent ε s 0 = 0 :=
  tent_of_far hε (by rw [zero_sub, abs_neg, abs_of_pos (by norm_num : (0:ℝ) < 1 / 2)]; exact hε2)

private theorem tent_one {ε s : ℝ} (hε : 0 < ε) (hε2 : ε ≤ 1 / 2) : tent ε s 1 = 1 :=
  tent_of_far hε (by norm_num; exact hε2)

/-- The tent map on the unit interval (clamped). -/
private noncomputable def tentI (ε s : ℝ) (x : I) : I := projIcc 0 1 zero_le_one (tent ε s x)

private theorem continuous_tentI {X : Type*} [TopologicalSpace X] (ε : ℝ) {f : X → ℝ} {g : X → I}
    (hf : Continuous f) (hg : Continuous g) : Continuous fun x ↦ tentI ε (f x) (g x) := by
  unfold tentI tent
  have := continuous_bump ε
  exact continuous_projIcc.comp (by fun_prop)

private theorem tentI_val {ε s : ℝ} (hε : 0 < ε) (hε2 : ε ≤ 1 / 2) (hs : |s| < ε) (x : I) :
    (tentI ε s x : ℝ) = tent ε s x := by
  have hm := strictMono_tent hε hs
  have h0 : 0 ≤ tent ε s x := by
    rw [← tent_zero (s := s) hε hε2]; exact hm.monotone x.property.1
  have h1 : tent ε s x ≤ 1 := by
    rw [← tent_one (s := s) hε hε2]; exact hm.monotone x.property.2
  simp [tentI, projIcc, h0, h1]

private theorem bijective_tentI {ε s : ℝ} (hε : 0 < ε) (hε2 : ε ≤ 1 / 2) (hs : |s| < ε) :
    Function.Bijective (tentI ε s) := by
  refine ⟨fun x y hxy ↦ ?_, fun y ↦ ?_⟩
  · have := congrArg Subtype.val hxy
    rw [tentI_val hε hε2 hs, tentI_val hε hε2 hs] at this
    exact Subtype.ext ((strictMono_tent hε hs).injective this)
  · have hc : ContinuousOn (tent ε s) (Icc 0 1) := by
      unfold tent; exact (by have := continuous_bump ε; fun_prop : Continuous _).continuousOn
    obtain ⟨x, hx, hxy⟩ := intermediate_value_Icc zero_le_one hc
      (show (y : ℝ) ∈ Icc (tent ε s 0) (tent ε s 1) by
        rw [tent_zero hε hε2, tent_one hε hε2]; exact y.property)
    exact ⟨⟨x, hx⟩, Subtype.ext (by rw [tentI_val hε hε2 hs]; exact hxy)⟩


/-! ### Shears of the Hilbert cube -/


/-- A homeomorphism of the compact Hausdorff Hilbert cube from a continuous bijection. -/
private noncomputable def homeoOfBij (f : (ℕ → I) → (ℕ → I)) (hc : Continuous f)
    (hb : Function.Bijective f) :
    (ℕ → I) ≃ₜ (ℕ → I) :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hb) hc

private theorem homeoOfBij_apply (f : (ℕ → I) → (ℕ → I)) (hc : Continuous f)
    (hb : Function.Bijective f) (z : (ℕ → I)) :
    homeoOfBij f hc hb z = f z := rfl

/-- The shear changing coordinate `i` by a tent map whose parameter depends on the point. -/
private noncomputable def coordShear (ε : ℝ) (i : ℕ) (sg : (ℕ → I) → ℝ) (z : (ℕ → I)) : (ℕ → I) :=
  Function.update z i (tentI ε (sg z) (z i))

private theorem continuous_coordShear (ε : ℝ) (i : ℕ) {sg : (ℕ → I) → ℝ} (hsg : Continuous sg) :
    Continuous (coordShear ε i sg) := by
  have h : Continuous fun z : (ℕ → I) ↦ tentI ε (sg z) (z i) :=
    continuous_tentI ε hsg (continuous_apply i)
  exact continuous_id.update i h

private theorem bijective_coordShear {ε : ℝ} (hε : 0 < ε) (hε2 : ε ≤ 1 / 2) (i : ℕ)
    {sg : (ℕ → I) → ℝ}
    (hsg : ∀ z, |sg z| < ε) (hsgi : ∀ z (t : I), sg (Function.update z i t) = sg z) :
    Function.Bijective (coordShear ε i sg) := by
  refine ⟨fun z w hzw ↦ ?_, fun w ↦ ?_⟩
  · have hj : ∀ j, j ≠ i → z j = w j := fun j hj ↦ by
      simpa [coordShear, Function.update_of_ne hj] using congrFun hzw j
    have hzw' : Function.update z i (w i) = w := by
      ext1 j
      by_cases h : j = i
      · subst h; simp
      · simp [Function.update_of_ne h, hj j h]
    have hsgzw : sg z = sg w := by rw [← hsgi z (w i), hzw']
    have hi := congrFun hzw i
    simp only [coordShear, Function.update_self, hsgzw] at hi
    have := (bijective_tentI hε hε2 (hsg w)).1 hi
    ext1 j
    by_cases h : j = i
    · subst h; exact this
    · exact hj j h
  · obtain ⟨x, hx⟩ := (bijective_tentI hε hε2 (hsg w)).2 (w i)
    refine ⟨Function.update w i x, ?_⟩
    simp only [coordShear, hsgi, Function.update_self, hx, Function.update_idem,
      Function.update_eq_self]

/-- The shear moving the coordinates from `N` on by an isotopy whose time depends on the first
`N` coordinates. -/
private noncomputable def tailShear (N : ℕ) (μ : (ℕ → I) → I) (Φ : I × (ℕ → I) → (ℕ → I))
    (z : ℕ → I) : ℕ → I :=
  fun k ↦ if k < N then z k else Φ (μ z, fun j ↦ z (N + j)) (k - N)

private theorem continuous_tailShear (N : ℕ) {μ : (ℕ → I) → I} {Φ : I × (ℕ → I) → (ℕ → I)}
    (hμ : Continuous μ)
    (hΦ : Continuous Φ) : Continuous (tailShear N μ Φ) := by
  refine continuous_pi fun k ↦ ?_
  by_cases hk : k < N
  · simpa [tailShear, hk] using continuous_apply k
  · simp only [tailShear, hk, ite_false]
    exact (continuous_apply _).comp
      (hΦ.comp (hμ.prodMk (continuous_pi fun j ↦ continuous_apply (N + j))))

private theorem bijective_tailShear (N : ℕ) {μ : (ℕ → I) → I} {Φ : I × (ℕ → I) → (ℕ → I)}
    (hμ : ∀ z w : (ℕ → I), (∀ k < N, z k = w k) → μ z = μ w)
    (hΦ : ∀ t, Function.Bijective fun z ↦ Φ (t, z)) :
    Function.Bijective (tailShear N μ Φ) := by
  refine ⟨fun z w hzw ↦ ?_, fun w ↦ ?_⟩
  · have hlow : ∀ k < N, z k = w k := fun k hk ↦ by
      simpa [tailShear, hk] using congrFun hzw k
    have hμzw := hμ z w hlow
    have htail : (fun j ↦ z (N + j)) = fun j ↦ w (N + j) := by
      apply (hΦ (μ w)).1
      ext1 j
      have := congrFun hzw (N + j)
      simpa [tailShear, hμzw] using this
    ext1 k
    by_cases hk : k < N
    · exact hlow k hk
    · have := congrFun htail (k - N)
      rwa [Nat.add_sub_cancel' (not_lt.1 hk)] at this
  · obtain ⟨u, hu⟩ := (hΦ (μ w)).2 fun j ↦ w (N + j)
    let z : (ℕ → I) := fun k ↦ if k < N then w k else u (k - N)
    have hμz : μ z = μ w := hμ z w fun k hk ↦ by simp [z, hk]
    have hshift : (fun j ↦ z (N + j)) = u := by
      ext1 j; simp [z]
    refine ⟨z, ?_⟩
    ext1 k
    by_cases hk : k < N
    · simp [tailShear, hk, z]
    · simp only [tailShear, hk, ite_false, hμz, hshift, hu]
      rw [Nat.add_sub_cancel' (not_lt.1 hk)]

/-! ### An isotopy of the Hilbert cube from the identity moving the centre anywhere -/

/-- The centre of the Hilbert cube. -/
private noncomputable def half : I := ⟨1 / 2, by norm_num, by norm_num⟩

private theorem exists_isotopy (y : ℕ → I) : ∃ Φ : I × (ℕ → I) → (ℕ → I), Continuous Φ ∧
    (∀ t, Function.Bijective fun z ↦ Φ (t, z)) ∧ (∀ z, Φ (0, z) = z) ∧
    Φ (1, fun _ ↦ half) = y := by
  obtain ⟨F, G, -, hG, hGF, hFG, hF0, hy, -⟩ :=
    TopologyByExample.PolishSpaces.exists_isotopy_to_pseudoInterior y y
  set y' := F (1, y)
  have hs : ∀ (t : I) k, |(t : ℝ) * ((y' k : ℝ) - 1 / 2)| < 1 / 2 := fun t k ↦ by
    have h1 := hy k
    have ht := t.property
    rw [abs_mul, abs_of_nonneg ht.1]
    have : |(y' k : ℝ) - 1 / 2| < 1 / 2 := by rw [abs_lt]; constructor <;> linarith [h1.1, h1.2]
    calc (t : ℝ) * |(y' k : ℝ) - 1 / 2| ≤ 1 * |(y' k : ℝ) - 1 / 2| :=
          mul_le_mul_of_nonneg_right ht.2 (abs_nonneg _)
      _ < 1 / 2 := by rw [one_mul]; exact this
  let P : I × (ℕ → I) → (ℕ → I) := fun p k ↦
    tentI (1 / 2) ((p.1 : ℝ) * ((y' k : ℝ) - 1 / 2)) (p.2 k)
  have hPc : Continuous P := continuous_pi fun k ↦
    continuous_tentI _ ((continuous_subtypeVal.comp continuous_fst).mul continuous_const)
      ((continuous_apply k).comp continuous_snd)
  have hPb : ∀ t, Function.Bijective fun z ↦ P (t, z) := fun t ↦ by
    have hb : ∀ k, Function.Bijective (tentI (1 / 2) ((t : ℝ) * ((y' k : ℝ) - 1 / 2))) :=
      fun k ↦ bijective_tentI (by norm_num) le_rfl (hs t k)
    refine ⟨fun z w h ↦ funext fun k ↦ (hb k).1 (congrFun h k), fun w ↦ ?_⟩
    choose x hx using fun k ↦ (hb k).2 (w k)
    exact ⟨x, funext hx⟩
  refine ⟨fun p ↦ G (p.1, P p), hG.comp (continuous_fst.prodMk hPc), fun t ↦ ?_, fun z ↦ ?_, ?_⟩
  · refine ⟨fun z w h ↦ (hPb t).1 ?_, fun w ↦ ?_⟩
    · have := congrArg (fun v ↦ F (t, v)) h
      simpa only [hFG] using this
    · obtain ⟨z, hz⟩ := (hPb t).2 (F (t, w))
      exact ⟨z, by simp only [hz, hGF]⟩
  · have hP0 : P (0, z) = z := funext fun k ↦ Subtype.ext (by
      rw [tentI_val (by norm_num) le_rfl (by simp)]
      simp [tent])
    simp only [hP0]
    simpa [hF0] using hGF 0 z
  · have hP1 : P (1, fun _ ↦ half) = y' := funext fun k ↦ Subtype.ext (by
      rw [tentI_val (by norm_num) le_rfl (by simpa using hs 1 k)]
      change tent (1 / 2) (((1 : I) : ℝ) * ((y' k : ℝ) - 1 / 2)) (1 / 2) = y' k
      rw [tent_half]; simp)
    simp only [hP1, y', hGF]

/-! ### Small supported homeomorphisms at the centre -/

/-- A cut-off function: `1` within `ε / 2` of `1 / 2` and `0` from `ε` on. -/
private noncomputable def cut (ε x : ℝ) : ℝ := min 1 (max 0 (2 - 2 * |x - 1 / 2| / ε))

private theorem continuous_cut (ε : ℝ) : Continuous (cut ε) := by unfold cut; fun_prop

private theorem cut_nonneg (ε x : ℝ) : 0 ≤ cut ε x := le_min zero_le_one (le_max_left _ _)

private theorem cut_le_one (ε x : ℝ) : cut ε x ≤ 1 := min_le_left _ _

private theorem cut_eq_one {ε x : ℝ} (hε : 0 < ε) (hx : |x - 1 / 2| < ε / 2) : cut ε x = 1 := by
  unfold cut
  apply min_eq_left
  refine le_max_of_le_right ?_
  have : 2 * |x - 1 / 2| / ε < 1 := by rw [div_lt_one hε]; linarith
  linarith

private theorem cut_eq_zero {ε x : ℝ} (hε : 0 < ε) (hx : ε ≤ |x - 1 / 2|) : cut ε x = 0 := by
  unfold cut
  have : 2 ≤ 2 * |x - 1 / 2| / ε := by rw [le_div_iff₀ hε]; linarith
  rw [max_eq_left (by linarith)]
  exact min_eq_right zero_le_one

private theorem prod_cut_mem (ε : ℝ) (S : Finset ℕ) (z : ℕ → I) :
    0 ≤ ∏ j ∈ S, cut ε (z j) ∧ ∏ j ∈ S, cut ε (z j) ≤ 1 :=
  ⟨Finset.prod_nonneg fun _ _ ↦ cut_nonneg _ _,
    Finset.prod_le_one₀ (fun _ _ ↦ cut_nonneg _ _) fun _ _ ↦ cut_le_one _ _⟩

private theorem exists_box {U : Set (ℕ → I)} (hU : IsOpen U) (hc : (fun _ ↦ half) ∈ U) :
    ∃ N : ℕ, ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧
      ∀ z : ℕ → I, (∀ j < N, |(z j : ℝ) - 1 / 2| < ε) → z ∈ U := by
  have hmem : U ∈ 𝓝 (fun _ ↦ half) := hU.mem_nhds hc
  rw [nhds_pi, Filter.mem_pi'] at hmem
  obtain ⟨S, t, ht, hsub⟩ := hmem
  choose r hr hrt using fun i ↦ Metric.mem_nhds_iff.1 (ht i)
  let N : ℕ := S.sup id + 1
  have hNne : (Finset.range N).Nonempty := ⟨0, by simp [N]⟩
  let ε : ℝ := min (1 / 2) ((Finset.range N).inf' hNne r)
  have hεpos : 0 < ε := lt_min (by norm_num) ((Finset.lt_inf'_iff hNne).2 fun i _ ↦ hr i)
  refine ⟨N, ε, hεpos, min_le_left _ _, fun z hz ↦ hsub fun i hi ↦ hrt i ?_⟩
  have hiN : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  calc |(z i : ℝ) - (half : ℝ)| < ε := hz i hiN
    _ ≤ (Finset.range N).inf' hNne r := min_le_right _ _
    _ ≤ r i := Finset.inf'_le _ (Finset.mem_range.2 hiN)

private theorem localBump_center (U : Set (ℕ → I)) (hU : IsOpen U) (hc : (fun _ ↦ half) ∈ U) :
    ∃ V : Set (ℕ → I), IsOpen V ∧ (fun _ ↦ half) ∈ V ∧ V ⊆ U ∧
      ∀ y ∈ V, ∃ h : (ℕ → I) ≃ₜ (ℕ → I), h (fun _ ↦ half) = y ∧ ∀ z, z ∉ U → h z = z := by
  obtain ⟨N, ε, hε, hε2, hbox⟩ := exists_box hU hc
  let V : Set (ℕ → I) := {z | ∀ j < N, |(z j : ℝ) - 1 / 2| < ε / 2}
  have hVeq : V = ⋂ j ∈ Finset.range N, {z : ℕ → I | |(z j : ℝ) - 1 / 2| < ε / 2} := by
    ext z; simp [V]
  have hVo : IsOpen V := by
    rw [hVeq]
    exact isOpen_biInter_finset fun j _ ↦ isOpen_lt
      ((continuous_abs.comp ((continuous_subtypeVal.comp (continuous_apply j)).sub
        continuous_const))) continuous_const
  have hhalf : ((half : I) : ℝ) = 1 / 2 := rfl
  have hh0 : |((half : I) : ℝ) - 1 / 2| < ε / 2 := by
    rw [hhalf, sub_self, abs_zero]; positivity
  refine ⟨V, hVo, fun j _ ↦ hh0, fun z hz ↦ hbox z fun j hj ↦
    (hz j hj).trans (by linarith), fun y hy ↦ ?_⟩
  -- the tail shear
  obtain ⟨Φ, hΦc, hΦb, hΦ0, hΦ1⟩ := exists_isotopy fun j ↦ y (N + j)
  let μ : (ℕ → I) → I := fun z ↦ projIcc 0 1 zero_le_one (∏ j ∈ Finset.range N, cut ε (z j))
  have hμc : Continuous μ := continuous_projIcc.comp (continuous_finsetProd _ fun j _ ↦
    (continuous_cut ε).comp (continuous_subtypeVal.comp (continuous_apply j)))
  have hμN : ∀ z w : ℕ → I, (∀ k < N, z k = w k) → μ z = μ w := fun z w h ↦ by
    simp only [μ]
    congr 1
    exact Finset.prod_congr rfl fun j hj ↦ by rw [h j (Finset.mem_range.1 hj)]
  let T : (ℕ → I) ≃ₜ (ℕ → I) := homeoOfBij (tailShear N μ Φ)
    (continuous_tailShear N hμc hΦc) (bijective_tailShear N hμN hΦb)
  -- the coordinate shears
  let sg : ℕ → (ℕ → I) → ℝ := fun i z ↦
    ((y i : ℝ) - 1 / 2) * ∏ j ∈ (Finset.range N).erase i, cut ε (z j)
  have hsgc : ∀ i, Continuous (sg i) := fun i ↦ continuous_const.mul
    (continuous_finsetProd ((Finset.range N).erase i) fun j _ ↦
      (continuous_cut ε).comp (continuous_subtypeVal.comp (continuous_apply j)))
  have hsgb : ∀ i, i < N → ∀ z, |sg i z| < ε := fun i hi z ↦ by
    obtain ⟨h0, h1⟩ := prod_cut_mem ε ((Finset.range N).erase i) z
    simp only [sg, abs_mul, abs_of_nonneg h0]
    calc |(y i : ℝ) - 1 / 2| * _ ≤ |(y i : ℝ) - 1 / 2| * 1 :=
          mul_le_mul_of_nonneg_left h1 (abs_nonneg _)
      _ < ε := by rw [mul_one]; linarith [hy i hi]
  have hsgi : ∀ i z (t : I), sg i (Function.update z i t) = sg i z := fun i z t ↦ by
    simp only [sg]
    congr 1
    exact Finset.prod_congr rfl fun j hj ↦ by
      rw [Function.update_of_ne (Finset.ne_of_mem_erase hj)]
  let S : ℕ → (ℕ → I) ≃ₜ (ℕ → I) := fun i ↦
    if hi : i < N then homeoOfBij (coordShear ε i (sg i)) (continuous_coordShear ε i (hsgc i))
      (bijective_coordShear hε hε2 i (hsgb i hi) (hsgi i)) else Homeomorph.refl _
  let H : ℕ → (ℕ → I) ≃ₜ (ℕ → I) := fun n ↦ Nat.rec T (fun i h ↦ h.trans (S i)) n
  have hH0 : H 0 = T := rfl
  have hHs : ∀ n, H (n + 1) = (H n).trans (S n) := fun _ ↦ rfl
  refine ⟨H N, ?_, fun z hzU ↦ ?_⟩
  · -- the centre goes to `y`
    have key : ∀ n ≤ N, ∀ k, H n (fun _ ↦ half) k = if n ≤ k ∧ k < N then half else y k := by
      intro n
      induction n with
      | zero =>
        intro _ k
        rw [hH0]
        change tailShear N μ Φ _ k = _
        have hμ1 : μ (fun _ ↦ half) = 1 := by
          simp only [μ]
          rw [Finset.prod_eq_one fun j _ ↦ cut_eq_one hε hh0]
          simp
        by_cases hk : k < N
        · simp [tailShear, hk]
        · simp only [tailShear, hk, ite_false, hμ1, hΦ1, and_false]
          rw [Nat.add_sub_cancel' (not_lt.1 hk)]
      | succ n ih =>
        intro hn k
        have ih' := ih (Nat.le_of_succ_le hn)
        rw [hHs]
        change S n (H n (fun _ ↦ half)) k = _
        have hnN : n < N := hn
        simp only [S, hnN, dite_true]
        change coordShear ε n (sg n) (H n (fun _ ↦ half)) k = _
        set p := H n (fun _ ↦ half)
        have hpn : p n = half := by simpa [hnN] using ih' n
        have hsgp : sg n p = (y n : ℝ) - 1 / 2 := by
          simp only [sg]
          rw [Finset.prod_eq_one fun j hj ↦ cut_eq_one hε ?_, mul_one]
          rw [ih' j]
          split_ifs
          · exact hh0
          · exact hy j (Finset.mem_range.1 (Finset.mem_of_mem_erase hj))
        unfold coordShear
        by_cases hkn : k = n
        · subst hkn
          rw [Function.update_self, hsgp, hpn]
          simp only [Nat.not_succ_le_self, false_and, ite_false]
          apply Subtype.ext
          rw [tentI_val hε hε2 (hsgp ▸ hsgb k hnN p)]
          rw [hhalf, tent_half]; ring
        · rw [Function.update_of_ne hkn, ih' k]
          congr 1
          apply propext
          constructor
          · rintro ⟨h1, h2⟩; exact ⟨Nat.succ_le_of_lt (lt_of_le_of_ne h1 (Ne.symm hkn)), h2⟩
          · rintro ⟨h1, h2⟩; exact ⟨Nat.le_of_succ_le h1, h2⟩
    funext k
    rw [key N le_rfl k]
    simp
  · -- points outside the box are fixed
    have hzB : ∃ j < N, ε ≤ |(z j : ℝ) - 1 / 2| := by
      by_contra hne
      push Not at hne
      exact hzU (hbox z hne)
    obtain ⟨j, hjN, hj⟩ := hzB
    have hfixT : T z = z := by
      have hμ0 : μ z = 0 := by
        simp only [μ]
        rw [Finset.prod_eq_zero (Finset.mem_range.2 hjN) (cut_eq_zero hε hj)]
        simp
      funext k
      change tailShear N μ Φ z k = z k
      by_cases hk : k < N
      · simp [tailShear, hk]
      · simp only [tailShear, hk, ite_false, hμ0, hΦ0]
        rw [Nat.add_sub_cancel' (not_lt.1 hk)]
    have hfixS : ∀ i, S i z = z := fun i ↦ by
      by_cases hi : i < N
      · simp only [S, hi, dite_true]
        change coordShear ε i (sg i) z = z
        unfold coordShear
        by_cases hij : j = i
        · subst hij
          rw [Function.update_eq_self_iff]
          apply Subtype.ext
          rw [tentI_val hε hε2 (hsgb j hi z), tent_of_far hε hj]
        · have hsg0 : sg i z = 0 := by
            simp only [sg]
            rw [Finset.prod_eq_zero (Finset.mem_erase.2 ⟨hij, Finset.mem_range.2 hjN⟩)
              (cut_eq_zero hε hj), mul_zero]
          rw [hsg0, Function.update_eq_self_iff]
          apply Subtype.ext
          rw [tentI_val hε hε2 (by simpa using hε), tent_zero_left]
      · simp [S, hi]
    have : ∀ n, H n z = z := fun n ↦ by
      induction n with
      | zero => exact hfixT
      | succ n ih => rw [hHs, Homeomorph.trans_apply, ih, hfixS]
    exact this N

/-! ### Consequences -/

open TopologyByExample TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

/-- The Hilbert cube `ℕ → unitInterval` is locally bumpable. -/
theorem hilbertCube_localBump : LocalBump (ℕ → I) := by
  intro x U hU hxU
  obtain ⟨g, hgx⟩ := TopologyByExample.PolishSpaces.hilbertCube_homogeneous.out (fun _ ↦ half) x
  let U₀ : Set (ℕ → I) := g ⁻¹' U
  have hcU₀ : (fun _ ↦ half) ∈ U₀ := by change g _ ∈ U; rw [hgx]; exact hxU
  obtain ⟨V₀, hV₀o, hcV₀, hV₀U₀, hV₀⟩ := localBump_center U₀ (hU.preimage g.continuous) hcU₀
  refine ⟨g '' V₀, g.isOpenMap _ hV₀o, ⟨_, hcV₀, hgx⟩,
    by rintro _ ⟨z, hz, rfl⟩; exact hV₀U₀ hz, fun y ⟨y₀, hy₀, hy⟩ ↦ ?_⟩
  subst hy
  obtain ⟨h₀, hh₀c, hh₀⟩ := hV₀ y₀ hy₀
  refine ⟨g.symm.trans (h₀.trans g), ?_, fun z hzU ↦ ?_⟩
  · simp only [Homeomorph.trans_apply]
    rw [show g.symm x = fun _ ↦ half from g.injective (by simp [hgx]), hh₀c]
  · simp only [Homeomorph.trans_apply]
    rw [hh₀ (g.symm z) (fun hmem ↦ hzU (by simpa [U₀] using hmem)), g.apply_symm_apply]

/-- Removing a point from the Hilbert cube leaves a preconnected set. -/
theorem hilbertCube_isPreconnected_compl_singleton (p : ℕ → I) :
    IsPreconnected ({p}ᶜ : Set (ℕ → I)) := by
  let ι := {kv : ℕ × I // kv.2 ≠ p kv.1}
  let s : ι → Set (ℕ → I) := fun kv ↦ {z | z kv.val.1 = kv.val.2}
  have hs : ∀ kv, IsPreconnected (s kv) := fun kv ↦ by
    classical
    have : s kv = Set.pi univ
        (Function.update (fun _ : ℕ ↦ (univ : Set I)) kv.val.1 ({kv.val.2} : Set I)) := by
      ext z
      simp only [s, mem_ofPred_eq, mem_univ_pi]
      constructor
      · intro h i
        by_cases hi : i = kv.val.1
        · subst hi; simp [h]
        · simp [Function.update_of_ne hi]
      · intro h; simpa using h kv.val.1
    rw [this]
    exact isPreconnected_univ_pi fun i ↦ by
      by_cases hi : i = kv.val.1
      · subst hi; simpa using isPreconnected_singleton
      · simpa [Function.update_of_ne hi] using isPreconnected_univ
  have hU : (⋃ kv, s kv) = {p}ᶜ := by
    ext z
    simp only [mem_iUnion, mem_compl_singleton_iff, s, mem_ofPred_eq]
    constructor
    · rintro ⟨⟨⟨k, v⟩, hv⟩, h⟩ hzp
      subst hzp
      exact hv h.symm
    · intro hz
      obtain ⟨k, hk⟩ := Function.ne_iff.1 hz
      exact ⟨⟨⟨k, z k⟩, hk⟩, rfl⟩
  have hmeet : ∀ a b : ι, a.val.1 ≠ b.val.1 → (s a ∩ s b).Nonempty := fun a b hab ↦ by
    classical
    refine ⟨Function.update (fun _ ↦ b.val.2) a.val.1 a.val.2, ?_, ?_⟩
    · simp [s]
    · simp [s, Function.update_of_ne hab.symm]
  rw [← hU]
  refine IsPreconnected.iUnion_of_reflTransGen hs fun a b ↦ ?_
  let l : ℕ := a.val.1 + b.val.1 + 1
  obtain ⟨c, hc⟩ := exists_ne (p l)
  let m : ι := ⟨⟨l, c⟩, hc⟩
  have hal : a.val.1 ≠ l := by simp only [l]; omega
  have hbl : l ≠ b.val.1 := by simp only [l]; omega
  exact Relation.ReflTransGen.tail (Relation.ReflTransGen.single (hmeet a m hal)) (hmeet m b hbl)

end TopologyByExample.OpenProblems.Solutions.Sweep29HHilbertCube
