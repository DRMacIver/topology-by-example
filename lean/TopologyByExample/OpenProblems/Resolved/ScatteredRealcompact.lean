/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Resolved.LineLimits
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.RealcompactFibres
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

/-!
# A scattered realcompact space that is not totally separated

The space consists of the points of the plane with rational coordinates, which are isolated, one
limit point at every irrational height `y`, and two points `bot` and `top` at the left and the right
end of the plane. The limit point at height `y` is the limit of a sequence of rational points that
converges in the plane. A neighbourhood of `bot` contains all points far enough to the left, and a
neighbourhood of `top` all points far enough to the right.

If a clopen set contains `bot` but not `top`, its set `U` of rational points and the complement of
`U` have closures that meet every horizontal line. The sequences are chosen such that for some
height the sequence meets both `U` and its complement in infinite sets, which is impossible. The
space maps injectively and continuously to the plane, hence is realcompact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LineLimits

/-- An enumeration of all sets of rational points by the irrational numbers. -/
noncomputable def cut : Height → Set (ℚ × ℚ) := exists_index.choose

theorem surjective_cut : Function.Surjective cut := exists_index.choose_spec

/-- The first coordinate of the limit point at the height `y`. -/
noncomputable def abscissa (y : Height) : ℝ := (exists_limit (cut y) y.property).choose

/-- The set of rational points converging to the limit point at the height `y`. -/
noncomputable def seq (y : Height) : Set (ℚ × ℚ) :=
  (exists_limit (cut y) y.property).choose_spec.choose

theorem converges_seq (y : Height) : Converges (seq y) (abscissa y, y) :=
  (exists_limit (cut y) y.property).choose_spec.choose_spec.1

theorem infinite_seq (y : Height) (h1 : ∃ s, (s, y.val) ∈ closure (plane '' cut y))
    (h2 : ∃ s, (s, y.val) ∈ closure (plane '' (cut y)ᶜ)) :
    (seq y ∩ cut y).Infinite ∧ (seq y ∩ (cut y)ᶜ).Infinite :=
  (exists_limit (cut y) y.property).choose_spec.choose_spec.2 h1 h2

/-- The points of the space. -/
inductive Space : Type
  /-- The isolated points. -/
  | iso : ℚ × ℚ → Space
  /-- The limit points. -/
  | lim : Height → Space
  /-- The left end. -/
  | bot : Space
  /-- The right end. -/
  | top : Space

open Space

/-- All points of the plane part with first coordinate `t` belong to `W`. -/
def Fibre (W : Set Space) (t : ℝ) : Prop :=
  (∀ d : ℚ × ℚ, (d.1 : ℝ) = t → iso d ∈ W) ∧ ∀ y, abscissa y = t → lim y ∈ W

theorem Fibre.mono {V W : Set Space} (h : V ⊆ W) {t : ℝ} (ht : Fibre V t) : Fibre W t :=
  ⟨fun d hd ↦ h (ht.1 d hd), fun y hy ↦ h (ht.2 y hy)⟩

theorem Fibre.inter {V W : Set Space} {t : ℝ} (hV : Fibre V t) (hW : Fibre W t) :
    Fibre (V ∩ W) t :=
  ⟨fun d hd ↦ ⟨hV.1 d hd, hW.1 d hd⟩, fun y hy ↦ ⟨hV.2 y hy, hW.2 y hy⟩⟩

instance : TopologicalSpace Space where
  IsOpen W := (∀ y, lim y ∈ W → {d ∈ seq y | iso d ∉ W}.Finite) ∧
    (bot ∈ W → ∀ᶠ t in atBot, Fibre W t) ∧ (top ∈ W → ∀ᶠ t in atTop, Fibre W t)
  isOpen_univ := ⟨fun y _ ↦ by simp, fun _ ↦ Eventually.of_forall fun t ↦
    ⟨fun _ _ ↦ mem_univ _, fun _ _ ↦ mem_univ _⟩, fun _ ↦ Eventually.of_forall fun t ↦
    ⟨fun _ _ ↦ mem_univ _, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter V W hV hW := by
    refine ⟨fun y hy ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
    · refine ((hV.1 y hy.1).union (hW.1 y hy.2)).subset ?_
      rintro d ⟨hd, hn⟩
      by_cases h : iso d ∈ V
      · exact Or.inr ⟨hd, fun h' ↦ hn ⟨h, h'⟩⟩
      · exact Or.inl ⟨hd, h⟩
    · filter_upwards [hV.2.1 h.1, hW.2.1 h.2] with t h1 h2 using h1.inter h2
    · filter_upwards [hV.2.2 h.1, hW.2.2 h.2] with t h1 h2 using h1.inter h2
  isOpen_sUnion S hS := by
    refine ⟨fun y ⟨V, hV, hy⟩ ↦ ?_, fun ⟨V, hV, hy⟩ ↦ ?_, fun ⟨V, hV, hy⟩ ↦ ?_⟩
    · exact ((hS V hV).1 y hy).subset fun d hd ↦ ⟨hd.1, fun h ↦ hd.2 ⟨V, hV, h⟩⟩
    · exact ((hS V hV).2.1 hy).mono fun t ↦ Fibre.mono (subset_sUnion_of_mem hV)
    · exact ((hS V hV).2.2 hy).mono fun t ↦ Fibre.mono (subset_sUnion_of_mem hV)

theorem isOpen_iff {W : Set Space} : IsOpen W ↔
    (∀ y, lim y ∈ W → {d ∈ seq y | iso d ∉ W}.Finite) ∧
    (bot ∈ W → ∀ᶠ t in atBot, Fibre W t) ∧ (top ∈ W → ∀ᶠ t in atTop, Fibre W t) := Iff.rfl

/-- A set is open if it is a neighbourhood of its points in the plane part and contains neither
end. -/
theorem isOpen_of_plane {W : Set Space} (h : ∀ y, lim y ∈ W → {d ∈ seq y | iso d ∉ W}.Finite)
    (hb : bot ∉ W) (ht : top ∉ W) : IsOpen W :=
  ⟨h, fun h ↦ (hb h).elim, fun h ↦ (ht h).elim⟩

/-- The sequences at two different heights have finitely many common points. -/
theorem finite_inter_seq {y z : Height} (h : y ≠ z) : (seq y ∩ seq z).Finite := by
  have hd : 0 < dist ((abscissa y, y.val) : ℝ × ℝ) (abscissa z, z.val) :=
    dist_pos.2 fun he ↦ h (Subtype.ext (congrArg Prod.snd he))
  refine ((converges_seq y _ (half_pos hd)).union (converges_seq z _ (half_pos hd))).subset ?_
  rintro d ⟨h1, h2⟩
  by_contra hn
  have h3 : dist (plane d) (abscissa y, y.val) < _ := not_le.1 fun h ↦ hn (Or.inl ⟨h1, h⟩)
  have h4 : dist (plane d) (abscissa z, z.val) < _ := not_le.1 fun h ↦ hn (Or.inr ⟨h2, h⟩)
  have := dist_triangle_left ((abscissa y, y.val) : ℝ × ℝ) (abscissa z, z.val) (plane d)
  linarith

/-- A subset of the plane part whose points form a set converging to a limit point, together with
this limit point, is clopen. -/
theorem isClopen_of_subset_seq {y : Height} {A : Set (ℚ × ℚ)} (hA : A ⊆ seq y)
    (hf : (seq y \ A).Finite) : IsClopen (insert (lim y) (iso '' A)) := by
  have hiso : ∀ d, iso d ∈ insert (lim y) (iso '' A) ↔ d ∈ A := by
    intro d
    constructor
    · rintro (h | ⟨e, he, h⟩)
      · exact nomatch h
      · injection h with h
        exact h ▸ he
    · exact fun h ↦ Or.inr ⟨d, h, rfl⟩
  have hlim : ∀ z, lim z ∈ insert (lim y) (iso '' A) ↔ z = y := by
    intro z
    constructor
    · rintro (h | ⟨e, he, h⟩)
      · injection h
      · exact nomatch h
    · exact fun h ↦ Or.inl (congrArg lim h)
  have hdist : ∀ d ∈ A, 1 ≤ |(d.1 : ℝ) - abscissa y| → d ∈ {d ∈ seq y | 1 ≤
      dist (plane d) (abscissa y, y.val)} := by
    intro d hd h
    refine ⟨hA hd, h.trans ?_⟩
    rw [← Real.dist_eq]
    exact le_max_left _ _
  have hfin := converges_seq y 1 one_pos
  let B : Set ℝ := (fun d : ℚ × ℚ ↦ (d.1 : ℝ)) '' {d ∈ seq y | 1 ≤
      dist (plane d) (abscissa y, y.val)}
  have hB : B.Finite := hfin.image _
  have hgood : ∀ t : ℝ, 1 < |t - abscissa y| → t ∉ B →
      Fibre (insert (lim y) (iso '' A))ᶜ t := by
    intro t ht htB
    refine ⟨fun d hd h ↦ htB ⟨d, hdist d ((hiso d).1 h) (hd ▸ ht.le), hd⟩, fun z hz h ↦ ?_⟩
    rw [(hlim z).1 h] at hz
    rw [hz, sub_self, abs_zero] at ht
    exact absurd ht (by norm_num)
  refine ⟨⟨fun z hz ↦ ?_, fun _ ↦ ?_, fun _ ↦ ?_⟩, isOpen_of_plane (fun z hz ↦ ?_) ?_ ?_⟩
  · have hne : z ≠ y := fun h ↦ hz ((hlim z).2 h)
    refine (finite_inter_seq hne).subset ?_
    rintro d ⟨hd, h⟩
    exact ⟨hd, hA ((hiso d).1 (not_not.1 h))⟩
  · filter_upwards [eventually_lt_atBot (abscissa y - 1),
      atBot_le_cofinite hB.compl_mem_cofinite] with t h1 h2
    exact hgood t (by rw [abs_of_neg] <;> linarith) h2
  · filter_upwards [eventually_gt_atTop (abscissa y + 1),
      atTop_le_cofinite hB.compl_mem_cofinite] with t h1 h2
    exact hgood t (by rw [abs_of_pos] <;> linarith) h2
  · rw [(hlim z).1 hz]
    exact hf.subset fun d hd ↦ ⟨hd.1, fun h ↦ hd.2 ((hiso d).2 h)⟩
  · rintro (h | ⟨e, he, h⟩) <;> exact nomatch h
  · rintro (h | ⟨e, he, h⟩) <;> exact nomatch h

theorem isClopen_iso (d : ℚ × ℚ) : IsClopen ({iso d} : Set Space) := by
  have hfin : ({(d.1 : ℝ)} : Set ℝ).Finite := finite_singleton _
  have hgood : ∀ t ∈ ({(d.1 : ℝ)} : Set ℝ)ᶜ, Fibre ({iso d}ᶜ) t := by
    intro t ht
    refine ⟨fun e he h ↦ ht ?_, fun z _ h ↦ nomatch h⟩
    have h' : iso e = iso d := h
    injection h' with h'
    rw [mem_singleton_iff, ← he, h']
  refine ⟨⟨fun z _ ↦ (finite_singleton d).subset ?_, fun _ ↦ ?_, fun _ ↦ ?_⟩,
    isOpen_of_plane (fun z hz ↦ nomatch hz) (fun h ↦ nomatch h) fun h ↦ nomatch h⟩
  · rintro e ⟨-, he⟩
    have h' : iso e = iso d := not_not.1 he
    injection h'
  · filter_upwards [atBot_le_cofinite hfin.compl_mem_cofinite] with t ht using hgood t ht
  · filter_upwards [atTop_le_cofinite hfin.compl_mem_cofinite] with t ht using hgood t ht

/-- Extension of a function on the plane to the space by values at the two ends. -/
noncomputable def extend {Z : Type*} (G : ℝ × ℝ → Z) (a b : Z) : Space → Z
  | .iso d => G (plane d)
  | .lim y => G (abscissa y, y.val)
  | .bot => a
  | .top => b

theorem continuous_extend {Z : Type*} [TopologicalSpace Z] {G : ℝ × ℝ → Z} (hG : Continuous G)
    {a b : Z} (ha : ∀ O, IsOpen O → a ∈ O → ∀ᶠ t in atBot, ∀ s, G (t, s) ∈ O)
    (hb : ∀ O, IsOpen O → b ∈ O → ∀ᶠ t in atTop, ∀ s, G (t, s) ∈ O) :
    Continuous (extend G a b) := by
  refine continuous_def.2 fun O hO ↦ ⟨fun y hy ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hO.preimage hG) (abscissa y, y.val) hy
    refine (converges_seq y ε hε).subset ?_
    rintro d ⟨hd, hn⟩
    exact ⟨hd, not_lt.1 fun h ↦ hn (hball h)⟩
  · filter_upwards [ha O hO h] with t ht
    exact ⟨fun d hd ↦ by subst hd; exact ht d.2, fun y hy ↦ by subst hy; exact ht y⟩
  · filter_upwards [hb O hO h] with t ht
    exact ⟨fun d hd ↦ by subst hd; exact ht d.2, fun y hy ↦ by subst hy; exact ht y⟩

/-- A clopen neighbourhood contained in an open set gives a separating function. -/
theorem exists_function_of_isClopen {C K : Set Space} (hC : IsClopen C) {x : Space} (hx : x ∈ C)
    (hCK : C ⊆ K) : ∃ f : Space → unitInterval, Continuous f ∧ f x = 0 ∧ EqOn f 1 Kᶜ := by
  classical
  refine ⟨C.piecewise (fun _ ↦ 0) fun _ ↦ 1, ?_, piecewise_eq_of_mem _ _ _ hx, fun z hz ↦
    piecewise_eq_of_notMem _ _ _ fun h ↦ hz (hCK h)⟩
  exact continuous_const.piecewise (by simp [hC.frontier_eq]) continuous_const

instance : CompletelyRegularSpace Space := by
  refine completelyRegularSpace_iff_isOpen.2 fun x K hK hx ↦ ?_
  rcases x with d | y | _ | _
  · exact exists_function_of_isClopen (isClopen_iso d) rfl (singleton_subset_iff.2 hx)
  · refine exists_function_of_isClopen (isClopen_of_subset_seq (y := y)
      (A := {d ∈ seq y | iso d ∈ K}) (fun d hd ↦ hd.1) ((hK.1 y hx).subset ?_)) (mem_insert _ _)
      (insert_subset hx ?_)
    · rintro d ⟨hd, h⟩
      exact ⟨hd, fun h' ↦ h ⟨hd, h'⟩⟩
    · rintro _ ⟨d, hd, rfl⟩
      exact hd.2
  · obtain ⟨N, hN⟩ := eventually_atBot.1 (hK.2.1 hx)
    let G : ℝ × ℝ → unitInterval := fun u ↦ projIcc 0 1 zero_le_one (u.1 - (N - 1))
    have hGc : Continuous G := continuous_projIcc.comp (by fun_prop)
    have hG1 : ∀ t s : ℝ, ¬ t ≤ N → G (t, s) = 1 := fun t s ht ↦
      projIcc_of_right_le _ (by push Not at ht; simp only; linarith)
    refine ⟨extend G 0 1, continuous_extend hGc
      (fun O _ hO ↦ ?_) (fun O _ hO ↦ ?_), rfl, ?_⟩
    · filter_upwards [eventually_le_atBot (N - 1)] with t ht s
      have : G (t, s) = 0 := projIcc_of_le_left _ (by simp only; linarith)
      rwa [this]
    · filter_upwards [eventually_gt_atTop N] with t ht s
      rwa [hG1 t s (not_le.2 ht)]
    · rintro (d | y | _ | _) h
      · exact hG1 _ _ fun h' ↦ h ((hN _ h').1 d rfl)
      · exact hG1 _ _ fun h' ↦ h ((hN _ h').2 y rfl)
      · exact (h hx).elim
      · rfl
  · obtain ⟨N, hN⟩ := eventually_atTop.1 (hK.2.2 hx)
    let G : ℝ × ℝ → unitInterval := fun u ↦ projIcc 0 1 zero_le_one (N + 1 - u.1)
    have hGc : Continuous G := continuous_projIcc.comp (by fun_prop)
    have hG1 : ∀ t s : ℝ, ¬ N ≤ t → G (t, s) = 1 := fun t s ht ↦
      projIcc_of_right_le _ (by push Not at ht; simp only; linarith)
    refine ⟨extend G 1 0, continuous_extend hGc
      (fun O _ hO ↦ ?_) (fun O _ hO ↦ ?_), rfl, ?_⟩
    · filter_upwards [eventually_lt_atBot N] with t ht s
      rwa [hG1 t s (not_le.2 ht)]
    · filter_upwards [eventually_ge_atTop (N + 1)] with t ht s
      have : G (t, s) = 0 := projIcc_of_le_left _ (by simp only; linarith)
      rwa [this]
    · rintro (d | y | _ | _) h
      · exact hG1 _ _ fun h' ↦ h ((hN _ h').1 d rfl)
      · exact hG1 _ _ fun h' ↦ h ((hN _ h').2 y rfl)
      · rfl
      · exact (h hx).elim

/-- The plane is squeezed towards the two ends of a horizontal segment. -/
noncomputable def squeeze (u : ℝ × ℝ) : ℝ × ℝ :=
  (Real.arctan u.1, Real.arctan u.2 * (1 + u.1 ^ 2)⁻¹)

theorem continuous_squeeze : Continuous squeeze := by
  refine (Real.continuous_arctan.comp continuous_fst).prodMk
    ((Real.continuous_arctan.comp continuous_snd).mul (Continuous.inv₀ (by fun_prop) fun u ↦ ?_))
  positivity

theorem squeeze_injective : Function.Injective squeeze := by
  intro u v h
  have h1 : u.1 = v.1 := Real.arctan_injective (congrArg Prod.fst h)
  have h2 : Real.arctan u.2 * (1 + u.1 ^ 2)⁻¹ = Real.arctan v.2 * (1 + v.1 ^ 2)⁻¹ :=
    congrArg Prod.snd h
  rw [h1] at h2
  have h3 : (1 + v.1 ^ 2)⁻¹ ≠ 0 := by positivity
  exact Prod.ext h1 (Real.arctan_injective (mul_right_cancel₀ h3 h2))

theorem eventually_squeeze {l : Filter ℝ} {c : ℝ} (hc : Tendsto Real.arctan l (𝓝 c))
    (hl : Tendsto (fun t : ℝ ↦ (1 + t ^ 2)⁻¹) l (𝓝 0)) (O : Set (ℝ × ℝ)) (hO : IsOpen O)
    (h : (c, 0) ∈ O) : ∀ᶠ t in l, ∀ s, squeeze (t, s) ∈ O := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO _ h
  have h1 := Metric.tendsto_nhds.1 hc ε hε
  have h2 := Metric.tendsto_nhds.1 (hl.const_mul 2) ε hε
  filter_upwards [h1, h2] with t h1 h2 s
  refine hball (max_lt h1 (lt_of_le_of_lt ?_ h2))
  have h3 : 0 < (1 + t ^ 2)⁻¹ := by positivity
  simp only [squeeze, Real.dist_eq, mul_zero, sub_zero, abs_mul, abs_of_pos h3]
  refine mul_le_mul_of_nonneg_right ?_ h3.le
  rw [abs_two]
  have h4 := Real.arctan_lt_pi_div_two s
  have h5 := Real.neg_pi_div_two_lt_arctan s
  have h6 := Real.pi_le_four
  exact abs_le.2 ⟨by linarith, by linarith⟩

/-- An injective map of the space to the plane. -/
noncomputable def toPlane : Space → ℝ × ℝ :=
  extend squeeze (-(Real.pi / 2), 0) (Real.pi / 2, 0)

theorem continuous_toPlane : Continuous toPlane := by
  have hb : Tendsto (fun t : ℝ ↦ (1 + t ^ 2)⁻¹) atBot (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_left _ _
      (by simpa only [Function.comp_def, sq_abs] using
        (tendsto_pow_atTop (α := ℝ) two_ne_zero).comp tendsto_abs_atBot_atTop))
  have ht : Tendsto (fun t : ℝ ↦ (1 + t ^ 2)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_left _ _
      (tendsto_pow_atTop two_ne_zero))
  exact continuous_extend continuous_squeeze
    (eventually_squeeze (Real.tendsto_arctan_atBot.mono_right nhdsWithin_le_nhds) hb)
    (eventually_squeeze (Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds) ht)

theorem toPlane_injective : Function.Injective toPlane := by
  have hb : ∀ u, squeeze u ≠ (-(Real.pi / 2), 0) := fun u h ↦
    (Real.neg_pi_div_two_lt_arctan u.1).ne' (congrArg Prod.fst h)
  have ht : ∀ u, squeeze u ≠ (Real.pi / 2, 0) := fun u h ↦
    (Real.arctan_lt_pi_div_two u.1).ne (congrArg Prod.fst h)
  have hbt : ((-(Real.pi / 2), 0) : ℝ × ℝ) ≠ (Real.pi / 2, 0) := fun h ↦ by
    have := congrArg Prod.fst h
    simp only at this
    linarith [Real.pi_pos]
  have hil : ∀ (d : ℚ × ℚ) (y : Height), plane d ≠ (abscissa y, y.val) := fun d y h ↦
    y.property ⟨d.2, congrArg Prod.snd h⟩
  rintro (d | y | _ | _) (e | z | _ | _) h
  · have h' := squeeze_injective h
    exact congrArg iso (Prod.ext (Rat.cast_injective (congrArg Prod.fst h'))
      (Rat.cast_injective (congrArg Prod.snd h')))
  · exact (hil _ _ (squeeze_injective h)).elim
  · exact (hb _ h).elim
  · exact (ht _ h).elim
  · exact (hil _ _ (squeeze_injective h).symm).elim
  · exact congrArg lim (Subtype.ext (congrArg Prod.snd (squeeze_injective h)))
  · exact (hb _ h).elim
  · exact (ht _ h).elim
  · exact (hb _ h.symm).elim
  · exact (hb _ h.symm).elim
  · rfl
  · exact (hbt h).elim
  · exact (ht _ h.symm).elim
  · exact (ht _ h.symm).elim
  · exact (hbt h.symm).elim
  · rfl

instance : T2Space Space := T2Space.of_injective_continuous toPlane_injective continuous_toPlane

theorem realcompactSpace : TopologyByExample.RealcompactSpace Space := by
  have : TopologyByExample.RealcompactSpace (ℝ × ℝ) := TopologyByExample.RealcompactSpace.prod
  have := hereditaryRealcompact_of_countable_fibres continuous_toPlane fun y ↦
    (subsingleton_singleton.preimage toPlane_injective).countable
  exact realcompact_of_hereditary

theorem scatteredSpace : TopologyByExample.ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases h1 : ∃ d, iso d ∈ s
  · obtain ⟨d, hd⟩ := h1
    exact ⟨iso d, hd, {iso d}, (isClopen_iso d).2.mem_nhds rfl, inter_subset_left⟩
  by_cases h2 : ∃ y, lim y ∈ s
  · obtain ⟨y, hy⟩ := h2
    refine ⟨lim y, hy, _, (isClopen_of_subset_seq (y := y) Subset.rfl (by simp)).2.mem_nhds
      (mem_insert _ _), ?_⟩
    rintro _ ⟨rfl | ⟨d, -, rfl⟩, h⟩
    · rfl
    · exact (h1 ⟨d, h⟩).elim
  have h3 : ∀ x ∈ s, x = bot ∨ x = top := by
    rintro (d | y | _ | _) hx
    · exact (h1 ⟨d, hx⟩).elim
    · exact (h2 ⟨y, hx⟩).elim
    · exact Or.inl rfl
    · exact Or.inr rfl
  obtain ⟨x, hx⟩ := hs
  classical
  let z : Space := if x = bot then top else bot
  refine ⟨x, hx, {z}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds ?_, ?_⟩
  · rcases h3 x hx with rfl | rfl <;> simp [z]
  · rintro w ⟨hw, hws⟩
    rcases h3 x hx with rfl | rfl <;> rcases h3 w hws with rfl | rfl <;> simp_all [z]

/-- The two ends are not separated by a clopen set. -/
theorem top_mem_of_isClopen {W : Set Space} (hW : IsClopen W) (hb : bot ∈ W) : top ∈ W := by
  by_contra ht
  obtain ⟨y, hy⟩ := surjective_cut {d | iso d ∈ W}
  obtain ⟨M, hM⟩ := eventually_atBot.1 (hW.2.2.1 hb)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hW.1.isOpen_compl.2.2 ht)
  have key : ∀ (A : Set (ℚ × ℚ)) (O : Set ℝ) (s : ℝ), IsOpen O → s ∈ O →
      (∀ d : ℚ × ℚ, (d.1 : ℝ) ∈ O → d ∈ A) → (s, y.val) ∈ closure (plane '' A) := by
    intro A O s hO hs h
    refine mem_closure_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨u, ⟨hu1, hu2⟩, d, rfl⟩ := mem_closure_iff_nhds.1 (denseRange_plane (s, y.val)) _
      (inter_mem hV ((hO.preimage continuous_fst).mem_nhds hs))
    exact ⟨plane d, hu1, d, h d hu2, rfl⟩
  have h1 := key (cut y) (Iio M) (M - 1) isOpen_Iio (by simp) fun d hd ↦ by
    rw [hy]
    exact (hM _ (le_of_lt hd)).1 d rfl
  have h2 := key (cut y)ᶜ (Ioi N) (N + 1) isOpen_Ioi (by simp) fun d hd ↦ by
    rw [hy]
    exact (hN _ (le_of_lt hd)).1 d rfl
  obtain ⟨h3, h4⟩ := infinite_seq y ⟨_, h1⟩ ⟨_, h2⟩
  rw [hy] at h3 h4
  by_cases hl : lim y ∈ W
  · exact h4 ((hW.2.1 y hl).subset fun d hd ↦ ⟨hd.1, hd.2⟩)
  · exact h3 ((hW.1.isOpen_compl.1 y hl).subset fun d hd ↦ ⟨hd.1, fun h ↦ h hd.2⟩)

theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace Space := by
  intro h
  obtain ⟨W, hW, hb, ht⟩ := exists_isClopen_of_totally_separated
    (show (bot : Space) ≠ top from fun h ↦ nomatch h)
  exact ht (top_mem_of_isClopen hW hb)

open FrontierMined

/-- There is a scattered realcompact space that is not totally separated. -/
theorem op11014 : Curated100Frontier11014 :=
  ⟨Space, inferInstance, realcompactSpace, scatteredSpace, not_totallySeparatedSpace⟩

/-- There is a scattered realcompact space that is not zero-dimensional. -/
theorem op11015 : Curated100Frontier11015 :=
  ⟨Space, inferInstance, realcompactSpace, scatteredSpace,
    fun _ ↦ not_totallySeparatedSpace inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.LineLimits
