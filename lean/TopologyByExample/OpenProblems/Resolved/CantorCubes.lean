/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.Resolved.MetacompactCoding
import TopologyByExample.Spaces.RigidCubeQuotient.Properties
import Mathlib.Analysis.Real.Cardinality

/-!
# `C_p(X)` is metacompact for every dyadic compactum

For a continuous function `f` on a Cantor cube `2 ^ κ` and `η > 0`, only finitely many
coordinates `α` admit two points differing only at `α` at which the values of `f` differ by more
than `η`. For every `ε > 0` there is `η` such that points agreeing at these coordinates have
values differing by at most `ε`. Take `η = 2 ^ (- i)` with the least possible `i`. If a function
`g` is close to `f` at suitable finitely many points, then the coordinates of `f` for `η` are among
those of `g`. If `i > 0`, then `g` also has a value differing by more than `ε` from
the one obtained by changing finitely many coordinates, each of which contributes less than `4 η`.
This bounds `i` in terms of `g` only. So there are finitely many possible sets of coordinates, and
rounding the values of `f` gives finitely many codes. The coding criterion shows that `C_p(2 ^ κ)`
is metacompact, and for a continuous image `X` of `2 ^ κ` the space `C_p(X)` is a closed subspace.

Every Tychonoff space embeds in a cube `[0, 1] ^ κ`, which is dyadic. So every Tychonoff space
embeds in a Tychonoff space `Y` with metacompact `C_p(Y)`, and a dyadic compactum `X` with
metacompact `C_p(X)` need not be metrizable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CantorCubes

variable {κ : Type}

/-- The Cantor cube. -/
local notation "Z" => κ → Bool

open Classical in
/-- The point which agrees with `y` on `A` and with `x` elsewhere. -/
private noncomputable def mix (x y : Z) (A : Finset κ) : Z := fun a ↦ if a ∈ A then y a else x a

private theorem mix_empty (x y : Z) : mix x y ∅ = x := by
  funext a
  simp [mix]

private theorem mix_insert_agree (x y : Z) (A : Finset κ) (α : κ) [DecidableEq κ] :
    ∀ β, β ≠ α → mix x y A β = mix x y (insert α A) β := by
  intro β hβ
  simp [mix, hβ]

private theorem mix_insert_eq {x y : Z} (A : Finset κ) {α : κ} [DecidableEq κ] (h : x α = y α) :
    mix x y A = mix x y (insert α A) := by
  funext β
  rcases eq_or_ne β α with rfl | hβ
  · simp [mix, h]
  · exact mix_insert_agree x y A α β hβ

private theorem mix_agree (x y : Z) {A : Finset κ} {a : κ} (h : a ∈ A) : mix x y A a = y a :=
  ite_eq_left h

/-- Changing the coordinates in `A` one at a time. -/
private theorem path [DecidableEq κ] (g : Z → ℝ) (x y : Z) {δ : ℝ} (A : Finset κ)
    (h : ∀ A' ⊆ A, ∀ α ∈ A, |g (mix x y A') - g (mix x y (insert α A'))| ≤ δ) :
    |g x - g (mix x y A)| ≤ A.card * δ := by
  induction A using Finset.induction_on with
  | empty => simp [mix_empty]
  | insert α A hα ih =>
    have h1 := ih fun A' hA' β hβ ↦
      h A' (hA'.trans (Finset.subset_insert _ _)) β (Finset.mem_insert_of_mem hβ)
    have h2 := h A (Finset.subset_insert _ _) α (Finset.mem_insert_self _ _)
    rw [Finset.card_insert_of_notMem hα]
    push_cast
    calc |g x - g (mix x y (insert α A))|
        ≤ |g x - g (mix x y A)| + |g (mix x y A) - g (mix x y (insert α A))| := abs_sub_le _ _ _
      _ ≤ (A.card + 1) * δ := by linarith

/-- Coordinates at which `f` changes by more than `η`. -/
private def jumps (η : ℝ) (f : Z → ℝ) : Set κ :=
  {α | ∃ x y : Z, (∀ β, β ≠ α → x β = y β) ∧ η < |f x - f y|}

private theorem jumps_anti {η η' : ℝ} (h : η ≤ η') (f : Z → ℝ) : jumps η' f ⊆ jumps η f :=
  fun _ ⟨x, y, hxy, hf⟩ ↦ ⟨x, y, hxy, h.trans_lt hf⟩

private theorem le_of_notMem_jumps {η : ℝ} {f : Z → ℝ} {α : κ} (h : α ∉ jumps η f) {x y : Z}
    (hxy : ∀ β, β ≠ α → x β = y β) : |f x - f y| ≤ η :=
  not_lt.1 fun h' ↦ h ⟨x, y, hxy, h'⟩

/-- A continuous function on the cube depends on finitely many coordinates up to `ε`. -/
private theorem exists_support {f : Z → ℝ} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ B : Finset κ, ∀ x y : Z, (∀ a ∈ B, x a = y a) → |f x - f y| < ε := by
  have h (x : Z) : ∃ F : Finset κ, ∀ y : Z, (∀ a ∈ F, y a = x a) → |f y - f x| < ε / 2 := by
    have ho : IsOpen (f ⁻¹' Metric.ball (f x) (ε / 2)) := Metric.isOpen_ball.preimage hf
    obtain ⟨F, u, hu, huV⟩ := isOpen_pi_iff.1 ho x (Metric.mem_ball_self (half_pos hε))
    refine ⟨F, fun y hy ↦ ?_⟩
    have h1 : y ∈ f ⁻¹' Metric.ball (f x) (ε / 2) := huV fun a ha ↦ by
      rw [hy a ha]
      exact (hu a ha).2
    exact h1
  choose F hF using h
  have ho (x : Z) : IsOpen {y : Z | ∀ a ∈ F x, y a = x a} := by
    simp only [ofPred_forall]
    refine isOpen_biInter_finset fun a _ ↦ ?_
    change IsOpen ((fun y : Z ↦ y a) ⁻¹' {x a})
    exact (isOpen_discrete _).preimage (continuous_apply a)
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _ ho
    fun x _ ↦ mem_iUnion.2 ⟨x, fun _ _ ↦ rfl⟩
  classical
  refine ⟨t.biUnion F, fun x y hxy ↦ ?_⟩
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.1 (ht (mem_univ x))
  have h1 := hF z x hxz
  have h2 := hF z y fun a ha ↦
    (hxy a (Finset.mem_biUnion.2 ⟨z, hz, ha⟩)).symm.trans (hxz a ha)
  have h1 := abs_lt.1 h1
  have h2 := abs_lt.1 h2
  exact abs_lt.2 ⟨by linarith, by linarith⟩

private theorem finite_jumps {f : Z → ℝ} (hf : Continuous f) {η : ℝ} (hη : 0 < η) :
    (jumps η f).Finite := by
  obtain ⟨B, hB⟩ := exists_support hf hη
  refine B.finite_toSet.subset ?_
  rintro α ⟨x, y, hxy, hf⟩
  by_contra hα
  refine absurd (hB x y fun a ha ↦ hxy a ?_) hf.not_gt
  rintro rfl
  exact hα ha

/-- The scales. -/
private noncomputable def scale (i : ℕ) : ℝ := (1 / 2) ^ i

private theorem scale_pos (i : ℕ) : 0 < scale i := by unfold scale; positivity

private theorem scale_succ (i : ℕ) : scale i = 2 * scale (i + 1) := by
  unfold scale
  rw [pow_succ]
  ring

private theorem scale_anti {i j : ℕ} (h : i ≤ j) : scale j ≤ scale i :=
  pow_le_pow_of_le_one (by norm_num) (by norm_num) h

private theorem exists_scale (q : ℕ) {ε : ℝ} (hε : 0 < ε) : ∃ i, q * scale i ≤ ε := by
  obtain ⟨i, hi⟩ := exists_pow_lt_of_lt_one (show 0 < ε / (q + 1) by positivity)
    (show (1 / 2 : ℝ) < 1 by norm_num)
  refine ⟨i, ?_⟩
  have h1 : scale i * (q + 1) < ε := (lt_div_iff₀ (by positivity)).1 hi
  have h2 := scale_pos i
  linarith

/-- The set `D` controls `f` up to `ε`. -/
private def Controls (D : Set κ) (f : Z → ℝ) (ε : ℝ) : Prop :=
  ∀ x y : Z, (∀ a ∈ D, x a = y a) → |f x - f y| ≤ ε

private theorem exists_controls {f : Z → ℝ} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ i, Controls (jumps (scale i) f) f ε := by
  classical
  obtain ⟨B, hB⟩ := exists_support hf (half_pos hε)
  obtain ⟨i, hi⟩ := exists_scale B.card (half_pos hε)
  refine ⟨i, fun x y hxy ↦ ?_⟩
  have h1 : |f x - f (mix x y B)| ≤ B.card * scale i := by
    refine path f x y B fun A' _ α _ ↦ ?_
    by_cases hα : α ∈ jumps (scale i) f
    · rw [mix_insert_eq A' (hxy α hα), sub_self, abs_zero]
      exact (scale_pos i).le
    · exact le_of_notMem_jumps hα (mix_insert_agree x y A' α)
  have h2 := hB (mix x y B) y fun a ha ↦ mix_agree x y ha
  calc |f x - f y| ≤ |f x - f (mix x y B)| + |f (mix x y B) - f y| := abs_sub_le _ _ _
    _ ≤ ε := by linarith

/-- The least index of a controlling scale. -/
private noncomputable def index (f : CpSpace Z) {ε : ℝ} (_ : 0 < ε) : ℕ :=
  sInf {i | Controls (jumps (scale i) f.val) f.val ε}

private theorem controls_index (f : CpSpace Z) {ε : ℝ} (hε : 0 < ε) :
    Controls (jumps (scale (index f hε)) f.val) f.val ε :=
  Nat.sInf_mem (s := {i | Controls (jumps (scale i) f.val) f.val ε})
    (exists_controls f.property hε)

private theorem not_controls (f : CpSpace Z) {ε : ℝ} (hε : 0 < ε) {i : ℕ} (hi : i < index f hε) :
    ¬ Controls (jumps (scale i) f.val) f.val ε := Nat.notMem_of_lt_sInf hi

/-- A long path of small steps. -/
private def LongPath (g : Z → ℝ) (ε δ : ℝ) : Prop :=
  ∃ (x y : Z) (A : Finset κ), ε < |g x - g (mix x y A)| ∧
    ∀ A' ⊆ A, ∀ α ∈ A, |g (mix x y A') - g (mix x y (open Classical in insert α A'))| < δ

/-- The coordinates outside `D` replaced by the value `false`. -/
private noncomputable def cut (D : Set κ) (x : Z) : Z :=
  fun a ↦ open Classical in if a ∈ D then x a else false

private theorem cut_agree (D : Set κ) (x : Z) : ∀ a ∈ D, x a = cut D x a := fun _ ha ↦
  (ite_eq_left ha).symm

private theorem finite_range_cut {D : Set κ} (hD : D.Finite) : (range (cut D)).Finite := by
  have := hD.to_subtype
  refine (finite_range fun (u : D → Bool) (a : κ) ↦
    open Classical in if h : a ∈ D then u ⟨a, h⟩ else false).subset ?_
  rintro _ ⟨x, rfl⟩
  refine ⟨fun a ↦ x a, funext fun a ↦ ?_⟩
  by_cases h : a ∈ D <;> simp [cut, h]

private theorem continuous_eval (x : Z) : Continuous fun g : CpSpace Z ↦ g.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- The relation between `f` and nearby functions `g`. -/
private def Near (f : CpSpace Z) {ε : ℝ} (hε : 0 < ε) (g : CpSpace Z) : Prop :=
  jumps (scale (index f hε)) f.val ⊆ jumps (scale (index f hε)) g.val ∧
    (∀ x, |g.val (cut (jumps (scale (index f hε)) f.val) x) -
      f.val (cut (jumps (scale (index f hε)) f.val) x)| < ε) ∧
    (0 < index f hε → LongPath g.val ε (4 * scale (index f hε)))

private theorem eventually_near (f : CpSpace Z) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ g in 𝓝 f, Near f hε g := by
  classical
  set i := index f hε with hi
  have hD := finite_jumps f.property (scale_pos i)
  have hdiff (x y : Z) : Continuous fun g : CpSpace Z ↦ |g.val x - g.val y| :=
    ((continuous_eval x).sub (continuous_eval y)).abs
  refine .and ?_ (.and ?_ ?_)
  · refine ((eventually_all_finite hD).2 fun α hα ↦ ?_).mono fun g hg α hα ↦ hg α hα
    obtain ⟨x, y, hxy, h⟩ := hα
    filter_upwards [(hdiff x y).continuousAt.eventually (lt_mem_nhds h)] with g hg
    exact ⟨x, y, hxy, hg⟩
  · have h1 : ∀ z ∈ range (cut (jumps (scale i) f.val)),
        ∀ᶠ g : CpSpace Z in 𝓝 f, |g.val z - f.val z| < ε := fun z _ ↦ by
      have h2 : Continuous fun g : CpSpace Z ↦ |g.val z - f.val z| :=
        ((continuous_eval z).sub continuous_const).abs
      exact h2.continuousAt.eventually (gt_mem_nhds (by simpa using hε))
    exact ((eventually_all_finite (finite_range_cut hD)).2 h1).mono
      fun g hg x ↦ hg _ (mem_range_self x)
  · by_cases h0 : 0 < i
    swap
    · exact .of_forall fun g h ↦ (h0 h).elim
    have h1 := not_controls f hε (Nat.sub_lt h0 one_pos)
    rw [← hi] at h1
    unfold Controls at h1
    push Not at h1
    obtain ⟨x, y, hxy, hf⟩ := h1
    obtain ⟨B, hB⟩ := exists_support f.property (sub_pos.2 hf)
    have h2 : ε < |f.val x - f.val (mix x y B)| := by
      have h3 := hB (mix x y B) y fun a ha ↦ mix_agree x y ha
      have h4 := abs_sub_le (f.val x) (f.val (mix x y B)) (f.val y)
      linarith
    have hsc : scale (i - 1) = 2 * scale i := by
      rw [scale_succ (i - 1), Nat.sub_add_cancel h0]
    have h3 : ∀ A' ⊆ B, ∀ α ∈ B,
        |f.val (mix x y A') - f.val (mix x y (insert α A'))| < 4 * scale i := by
      intro A' _ α _
      have hpos := scale_pos i
      by_cases hα : α ∈ jumps (scale (i - 1)) f.val
      · rw [mix_insert_eq A' (hxy α hα), sub_self, abs_zero]
        positivity
      · have h4 := le_of_notMem_jumps hα (mix_insert_agree x y A' α)
        rw [hsc] at h4
        linarith
    have h4 : ∀ᶠ g : CpSpace Z in 𝓝 f, ∀ A' ∈ B.powerset, ∀ α ∈ B,
        |g.val (mix x y A') - g.val (mix x y (insert α A'))| < 4 * scale i :=
      (Finset.eventually_all _).2 fun A' hA' ↦ (Finset.eventually_all _).2 fun α hα ↦
        (hdiff _ _).continuousAt.eventually
          (gt_mem_nhds (h3 A' (Finset.mem_powerset.1 hA') α hα))
    filter_upwards [(hdiff x (mix x y B)).continuousAt.eventually (lt_mem_nhds h2), h4]
      with g hg1 hg2 _
    refine ⟨x, y, B, hg1, fun A' hA' α hα ↦ ?_⟩
    convert hg2 A' (Finset.mem_powerset.2 hA') α hα

/-- The index of `f` is bounded in terms of any nearby function. -/
private theorem exists_index_le (g : CpSpace Z) {ε : ℝ} (hε : 0 < ε) :
    ∃ I, ∀ f, Near f hε g → index f hε ≤ I := by
  classical
  obtain ⟨B, hB⟩ := exists_support g.property (half_pos hε)
  obtain ⟨I, hI⟩ := exists_scale (B.card * 4) (half_pos hε)
  refine ⟨I, fun f hf ↦ ?_⟩
  by_contra hlt
  rw [not_le] at hlt
  obtain ⟨x, y, A, h1, h2⟩ := hf.2.2 (by omega)
  have h3 : |g.val x - g.val (mix x y (A ∩ B))| ≤
      (A ∩ B).card * (4 * scale (index f hε)) := by
    refine path g.val x y (A ∩ B) fun A' hA' α hα ↦ ?_
    convert (h2 A' (hA'.trans Finset.inter_subset_left) α (Finset.mem_inter.1 hα).1).le
  have h4 : |g.val (mix x y (A ∩ B)) - g.val (mix x y A)| < ε / 2 := by
    refine hB _ _ fun a ha ↦ ?_
    by_cases haA : a ∈ A <;> simp [mix, ha, haA]
  have h5 : ((A ∩ B).card : ℝ) * (4 * scale (index f hε)) ≤ B.card * (4 * scale I) := by
    have h6 : ((A ∩ B).card : ℝ) ≤ B.card := by
      exact_mod_cast Finset.card_le_card Finset.inter_subset_right
    have h7 := scale_anti hlt.le
    have h8 := scale_pos (index f hε)
    gcongr
  have h6 := abs_sub_le (g.val x) (g.val (mix x y (A ∩ B))) (g.val (mix x y A))
  push_cast at hI
  linarith

/-- Rounded values at the relevant points. -/
private noncomputable def code (f : CpSpace Z) {ε : ℝ} (hε : 0 < ε) : Z → ℤ :=
  fun x ↦ ⌊f.val (cut (jumps (scale (index f hε)) f.val) x) / ε⌋

private theorem close_of_code_eq {f f' : CpSpace Z} {ε : ℝ} (hε : 0 < ε)
    (h : code f hε = code f' hε) (x : Z) : |f.val x - f'.val x| ≤ 3 * ε := by
  have h1 := controls_index f hε x _ (cut_agree _ x)
  have h2 := controls_index f' hε x _ (cut_agree _ x)
  have h3 : |f.val (cut (jumps (scale (index f hε)) f.val) x) / ε -
      f'.val (cut (jumps (scale (index f' hε)) f'.val) x) / ε| < 1 :=
    Int.abs_sub_lt_one_of_floor_eq_floor (congrFun h x)
  rw [← sub_div, abs_div, abs_of_pos hε, div_lt_one hε] at h3
  have h1 := abs_le.1 h1
  have h2 := abs_le.1 h2
  have h3 := abs_lt.1 h3
  exact abs_le.2 ⟨by linarith, by linarith⟩

private theorem finite_codes (g : CpSpace Z) {ε : ℝ} (hε : 0 < ε) :
    ((fun f ↦ code f hε) '' {f | Near f hε g}).Finite := by
  obtain ⟨I, hI⟩ := exists_index_le g hε
  set D := jumps (scale I) g.val
  have hD : D.Finite := finite_jumps g.property (scale_pos I)
  have : Finite (range (cut D)) := (finite_range_cut hD).to_subtype
  obtain ⟨M, hM⟩ : ∃ M, ∀ x, |g.val x| ≤ M := by
    obtain ⟨M, hM⟩ := (isCompact_range g.property).isBounded.exists_norm_le
    exact ⟨M, fun x ↦ hM _ (mem_range_self x)⟩
  let S : Set (range (cut D) → ℤ) := {u | ∀ z, u z ∈ Icc ⌊(-M - ε) / ε⌋ ⌊(M + ε) / ε⌋}
  have hS : S.Finite := by
    have h1 : S = univ.pi fun _ ↦ Icc ⌊(-M - ε) / ε⌋ ⌊(M + ε) / ε⌋ := by
      ext u
      simp only [S, mem_ofPred_eq, mem_univ_pi]
    rw [h1]
    exact Set.Finite.pi fun _ ↦ finite_Icc _ _
  refine (hS.image fun u x ↦ u ⟨cut D x, mem_range_self x⟩).subset ?_
  rintro _ ⟨f, hf, rfl⟩
  have hsub : jumps (scale (index f hε)) f.val ⊆ D :=
    hf.1.trans (jumps_anti (scale_anti (hI f hf)) _)
  refine ⟨fun z ↦ code f hε z.val, fun z ↦ ?_, funext fun x ↦ ?_⟩
  · have h1 := abs_lt.1 (hf.2.1 z.val)
    have h2 := abs_le.1 (hM (cut (jumps (scale (index f hε)) f.val) z.val))
    constructor
    · exact Int.floor_le_floor (div_le_div_of_nonneg_right (by linarith) hε.le)
    · exact Int.floor_le_floor (div_le_div_of_nonneg_right (by linarith) hε.le)
  · have h1 : cut (jumps (scale (index f hε)) f.val) (cut D x) =
        cut (jumps (scale (index f hε)) f.val) x := by
      funext a
      by_cases ha : a ∈ jumps (scale (index f hε)) f.val
      · simp [cut, ha, hsub ha]
      · simp [cut, ha]
    simp only [code, h1]

/-- The function space of a Cantor cube is metacompact. -/
theorem metacompactSpace_cp_cantorCube (κ : Type) : MetacompactSpace (CpSpace (κ → Bool)) := by
  refine MetacompactCoding.metacompactSpace_cp (Code := (κ → Bool) → ℤ)
    (fun m f ↦ code f (scale_pos m)) (fun m f ↦ interior {g | Near f (scale_pos m) g})
    (fun _ _ ↦ isOpen_interior) (fun m f ↦ mem_interior_iff_mem_nhds.2 (eventually_near f _))
    (fun m g ↦ (finite_codes g (scale_pos m)).subset
      (image_mono fun f hf ↦
        interior_subset (s := {g | Near f (scale_pos m) g}) hf)) (δ := fun m ↦ 3 * scale m) ?_
    fun m f f' h ↦ close_of_code_eq _ h
  simpa [scale] using (tendsto_pow_atTop_nhds_zero_of_lt_one (show (0 : ℝ) ≤ 1 / 2 by norm_num)
    (by norm_num)).const_mul 3

/-- Composition with a quotient map is a closed embedding of function spaces. -/
theorem isClosedEmbedding_comp {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {q : X → Y}
    (hq : IsQuotientMap q) : IsClosedEmbedding fun f : CpSpace Y ↦
      (⟨f.val ∘ q, f.property.comp hq.continuous⟩ : CpSpace X) := by
  have hval : IsEmbedding fun (f : Y → ℝ) ↦ f ∘ q := by
    refine ⟨⟨?_⟩, hq.surjective.injective_comp_right⟩
    refine le_antisymm (continuous_iff_le_induced.1
      (continuous_pi fun x ↦ continuous_apply (q x))) ?_
    refine le_iInf fun y ↦ ?_
    obtain ⟨x, rfl⟩ := hq.surjective y
    rw [← continuous_iff_le_induced]
    exact @Continuous.comp (Y → ℝ) (X → ℝ) ℝ (.induced (fun f : Y → ℝ ↦ f ∘ q) inferInstance) _ _
      (fun f : Y → ℝ ↦ f ∘ q) (fun f : X → ℝ ↦ f x) (continuous_apply x) continuous_induced_dom
  refine ⟨.of_comp (Continuous.subtype_mk (hval.continuous.comp continuous_subtypeVal) _)
    continuous_subtypeVal (hval.comp ⟨⟨rfl⟩, Subtype.val_injective⟩), ?_⟩
  have hr : range (fun f : CpSpace Y ↦
      (⟨f.val ∘ q, f.property.comp hq.continuous⟩ : CpSpace X)) =
      ⋂ (x : X) (x' : X) (_ : q x = q x'), {g : CpSpace X | g.val x = g.val x'} := by
    ext g
    refine ⟨?_, fun h' ↦ ?_⟩
    · rintro ⟨f, rfl⟩
      exact mem_iInter₂.2 fun x x' ↦ mem_iInter.2 fun hx ↦ congrArg f.val hx
    · have h (x x' : X) (hx : q x = q x') : g.val x = g.val x' :=
        mem_iInter.1 (mem_iInter₂.1 h' x x') hx
      have h1 : g.val ∘ Function.surjInv hq.surjective ∘ q = g.val := funext fun x ↦
        h _ _ (Function.surjInv_eq hq.surjective (q x))
      refine ⟨⟨g.val ∘ Function.surjInv hq.surjective, hq.continuous_iff.2 ?_⟩, Subtype.ext h1⟩
      rw [Function.comp_assoc, h1]
      exact g.property
  rw [hr]
  exact isClosed_iInter fun x ↦ isClosed_iInter fun x' ↦ isClosed_iInter fun _ ↦
    isClosed_eq (f := fun g : CpSpace X ↦ g.val x) (g := fun g : CpSpace X ↦ g.val x')
      ((continuous_apply x).comp continuous_subtypeVal)
      ((continuous_apply x').comp continuous_subtypeVal)

/-- The function space of a dyadic compactum is metacompact. -/
theorem metacompactSpace_cp_of_dyadicSpace (X : Type) [TopologicalSpace X] [h : DyadicSpace X] :
    MetacompactSpace (CpSpace X) := by
  obtain ⟨hc, ht, hX | ⟨ι, f, hf, hs⟩⟩ := h.out
  · have : Subsingleton (CpSpace X) := ⟨fun f g ↦ Subtype.ext (Subsingleton.elim _ _)⟩
    exact ⟨fun U hU hc ↦ ⟨U, hU, hc, fun _ ↦ toFinite _, fun v hv ↦ ⟨v, hv, Subset.rfl⟩⟩⟩
  · have : MetacompactSpace {f : (ι → Bool) → ℝ // Continuous f} :=
      metacompactSpace_cp_cantorCube ι
    exact (isClosedEmbedding_comp (hf.isClosedMap.isQuotientMap hf hs)).metacompactSpace

/-- **TBE-OP-2277**, negative answer: the Cantor cube of the cardinality of the continuum. -/
theorem op2277 : ¬ CpTheoryAndFunctionSpaces.DyadicCompactCpMetacompactImpliesMetrizable :=
    fun h ↦ by
  have hd : DyadicSpace (ℝ → Bool) :=
    ⟨inferInstance, inferInstance, .inr ⟨ℝ, id, continuous_id, Function.surjective_id⟩⟩
  have hm := h (ℝ → Bool) inferInstance inferInstance (metacompactSpace_cp_cantorCube ℝ)
  -- a first countable power of `Bool` has countably many factors
  have h0 : (𝓝 (fun _ : ℝ ↦ false)).IsCountablyGenerated := inferInstance
  obtain ⟨U, hU⟩ := (𝓝 (fun _ : ℝ ↦ false)).exists_antitone_basis
  have h1 : ∀ n, ∃ F : Finset ℝ, ∀ x : ℝ → Bool, (∀ a ∈ F, x a = false) → x ∈ U n := fun n ↦ by
    obtain ⟨V, hVU, hV, hV0⟩ := mem_nhds_iff.1 (hU.mem n)
    obtain ⟨F, u, hu, huV⟩ := isOpen_pi_iff.1 hV _ hV0
    exact ⟨F, fun x hx ↦ hVU (huV fun a ha ↦ by rw [hx a ha]; exact (hu a ha).2)⟩
  choose F hF using h1
  have h2 : (univ : Set ℝ) ⊆ ⋃ n, (F n : Set ℝ) := fun a _ ↦ by
    by_contra ha
    have ho : IsOpen ((fun x : ℝ → Bool ↦ x a) ⁻¹' {false}) :=
      (isOpen_discrete _).preimage (continuous_apply a)
    have h3 : (fun x : ℝ → Bool ↦ x a) ⁻¹' {false} ∈ 𝓝 (fun _ : ℝ ↦ false) := ho.mem_nhds rfl
    obtain ⟨n, hn⟩ := hU.mem_iff.1 h3
    have h4 := hn (hF n (fun b ↦ decide (b = a)) fun b hb ↦ decide_eq_false ?_)
    · simp at h4
    · rintro rfl
      exact ha (mem_iUnion.2 ⟨n, hb⟩)
  exact Cardinal.not_countable_real ((countable_iUnion fun n ↦ (F n).countable_toSet).mono h2)

/-- A Tychonoff space embeds in a cube. -/
private theorem isEmbedding_evaluation (X : Type) [TopologicalSpace X] [T35Space X] :
    IsEmbedding fun (x : X) (g : C(X, unitInterval)) ↦ g x := by
  have hc : Continuous fun (x : X) (g : C(X, unitInterval)) ↦ g x :=
    continuous_pi fun g ↦ g.continuous
  have hind : IsInducing fun (x : X) (g : C(X, unitInterval)) ↦ g x := by
    refine isInducing_iff_nhds.2 fun x ↦ le_antisymm hc.continuousAt.le_comap ?_
    intro U hU
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
    obtain ⟨f, hf, hfx, hfV⟩ := CompletelyRegularSpace.completely_regular_isOpen x V hV hxV
    refine mem_comap.2 ⟨{p | p ⟨f, hf⟩ ∈ ({1}ᶜ : Set unitInterval)},
      (isOpen_compl_singleton.preimage (continuous_apply _)).mem_nhds ?_, fun y hy ↦ hVU ?_⟩
    · change f x ≠ 1
      rw [hfx]
      exact zero_ne_one
    · by_contra hyV
      exact hy (hfV hyV)
  exact hind.isEmbedding

/-- **TBE-OP-3874**: every Tychonoff space embeds in a Tychonoff space `Y` with metacompact
`C_p(Y)`. -/
theorem op3874 : CpTheoryAndFunctionSpaces.EverySpaceEmbedsInMetacompactCp := fun X _ _ ↦ by
  have := RigidCubeQuotient.dyadic_interval_cube C(X, unitInterval)
  exact ⟨C(X, unitInterval) → unitInterval, inferInstance, _, inferInstance,
    isEmbedding_evaluation X, metacompactSpace_cp_of_dyadicSpace _⟩

end TopologyByExample.OpenProblems.Resolved.CantorCubes

end
