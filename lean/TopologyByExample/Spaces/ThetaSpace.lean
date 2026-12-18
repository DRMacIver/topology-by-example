/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.KCSquare
import Mathlib.Tactic.TypeStar

/-!
# Theta spaces: many arcs between two points, with filtered neighbourhoods

Fix a type `ι` and a filter `F` on `ι`. The space `TP F` consists of two points `x` and `y` and,
for each `i ∈ ι`, an open arc `{b i t | 0 < t < 1}` joining them. A set `U` is open when each of
its traces on the arcs is open, when `x ∈ U` forces `U` to contain an initial segment of every
arc and the whole first half `(0, 1/2]` of the arcs indexed by some member of `F`, and
symmetrically for `y` with final segments and second halves.

* Every arc, closed up with `x` and `y`, is a continuous image of `[0, 1]`. The open set of points
  of `U` whose initial segment lies in `U` is an arc-connected neighbourhood of `x` (two of its
  points are joined through `x`, or along their common arc), so `TP F` is locally arc connected.
* If `F` contains the complements of countable sets and `ι` is uncountable (we use the
  co-countable filter on `ℝ`), every compact set meets only finitely many arcs; such a set lies
  in the closed Hausdorff subspace formed by `x`, `y` and finitely many arcs, so it is closed, and
  likewise in the square. Thus `TP F` and its square are KC (hence `TP F` has unique sequential
  limits), while `x` and `y` cannot be separated: their neighbourhoods share the midpoint of an arc
  indexed by a member of `F`.
* If `F` is a free ultrafilter on `ℕ`, deleting `x`, `y` and the rational points of every arc
  leaves a totally disconnected set, so there is a countable dispersion set. The midpoints of the
  arcs accumulate at `x`, but a sequence of midpoints converging to `x` would make its sequence of
  indices converge to `F`, which is impossible in `βℕ`; so the set of midpoints is sequentially
  closed but not closed, and `TP F` is not sequential.

The declarations are in the namespace `TopologyByExample.ThetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample.ThetaSpace

/-- The open unit interval, parametrising the arcs. -/
abbrev J : Type := Ioo (0 : ℝ) 1

/-- Points of the theta space over a filter `F` on `ι`. -/
inductive TP {ι : Type} (F : Filter ι) : Type
  /-- The first end point. -/
  | x : TP F
  /-- The second end point. -/
  | y : TP F
  /-- The point with parameter `t` on the arc `i`. -/
  | b (i : ι) (t : J) : TP F

namespace TP

variable {ι : Type} {F : Filter ι}

theorem b_injective {i j : ι} {s t : J} (h : (b i s : TP F) = b j t) : i = j ∧ s = t := by
  cases h; exact ⟨rfl, rfl⟩

/-- The trace of a set on the arc `i`. -/
def sl (U : Set (TP F)) (i : ι) : Set J := {t | b i t ∈ U}

/-- The neighbourhood condition at `x`. -/
def XCond (F : Filter ι) (U : Set (TP F)) : Prop :=
  (∀ i, ∃ ε > 0, ∀ t : J, (t : ℝ) < ε → b i t ∈ U) ∧
    {i | ∀ t : J, (t : ℝ) ≤ 1 / 2 → b i t ∈ U} ∈ F

/-- The neighbourhood condition at `y`. -/
def YCond (F : Filter ι) (U : Set (TP F)) : Prop :=
  (∀ i, ∃ ε > 0, ∀ t : J, 1 - ε < (t : ℝ) → b i t ∈ U) ∧
    {i | ∀ t : J, 1 / 2 ≤ (t : ℝ) → b i t ∈ U} ∈ F

theorem XCond.mono {U V : Set (TP F)} (h : XCond F U) (hUV : U ⊆ V) : XCond F V :=
  ⟨fun i ↦ let ⟨ε, hε, h'⟩ := h.1 i; ⟨ε, hε, fun t ht ↦ hUV (h' t ht)⟩,
    mem_of_superset h.2 fun _ hi t ht ↦ hUV (hi t ht)⟩

theorem YCond.mono {U V : Set (TP F)} (h : YCond F U) (hUV : U ⊆ V) : YCond F V :=
  ⟨fun i ↦ let ⟨ε, hε, h'⟩ := h.1 i; ⟨ε, hε, fun t ht ↦ hUV (h' t ht)⟩,
    mem_of_superset h.2 fun _ hi t ht ↦ hUV (hi t ht)⟩

theorem XCond.inter {U V : Set (TP F)} (hU : XCond F U) (hV : XCond F V) : XCond F (U ∩ V) := by
  refine ⟨fun i ↦ ?_, mem_of_superset (inter_mem hU.2 hV.2) fun i hi t ht ↦ ⟨hi.1 t ht, hi.2 t ht⟩⟩
  obtain ⟨ε, hε, h⟩ := hU.1 i
  obtain ⟨δ, hδ, h'⟩ := hV.1 i
  exact ⟨min ε δ, lt_min hε hδ, fun t ht ↦
    ⟨h t (ht.trans_le (min_le_left _ _)), h' t (ht.trans_le (min_le_right _ _))⟩⟩

theorem YCond.inter {U V : Set (TP F)} (hU : YCond F U) (hV : YCond F V) : YCond F (U ∩ V) := by
  refine ⟨fun i ↦ ?_, mem_of_superset (inter_mem hU.2 hV.2) fun i hi t ht ↦ ⟨hi.1 t ht, hi.2 t ht⟩⟩
  obtain ⟨ε, hε, h⟩ := hU.1 i
  obtain ⟨δ, hδ, h'⟩ := hV.1 i
  refine ⟨min ε δ, lt_min hε hδ, fun t ht ↦ ⟨h t ?_, h' t ?_⟩⟩
  · linarith [min_le_left ε δ]
  · linarith [min_le_right ε δ]

instance : TopologicalSpace (TP F) where
  IsOpen U := (∀ i, IsOpen (sl U i)) ∧ (x ∈ U → XCond F U) ∧ (y ∈ U → YCond F U)
  isOpen_univ := ⟨fun _ ↦ by simp [sl], fun _ ↦ ⟨fun _ ↦ ⟨1, one_pos, fun _ _ ↦ mem_univ _⟩,
    by simp⟩, fun _ ↦ ⟨fun _ ↦ ⟨1, one_pos, fun _ _ ↦ mem_univ _⟩, by simp⟩⟩
  isOpen_inter U V hU hV := ⟨fun i ↦ (hU.1 i).inter (hV.1 i),
    fun h ↦ (hU.2.1 h.1).inter (hV.2.1 h.2), fun h ↦ (hU.2.2 h.1).inter (hV.2.2 h.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun i ↦ ?_, fun ⟨u, hu, hxu⟩ ↦ ((hS u hu).2.1 hxu).mono (subset_sUnion_of_mem hu),
      fun ⟨u, hu, hyu⟩ ↦ ((hS u hu).2.2 hyu).mono (subset_sUnion_of_mem hu)⟩
    have : sl (⋃₀ S) i = ⋃ u ∈ S, sl u i := by ext; simp only [sl, mem_sUnion, mem_ofPred_eq,
        mem_iUnion, exists_prop]
    rw [this]
    exact isOpen_biUnion fun u hu ↦ (hS u hu).1 i

theorem isOpen_iff {U : Set (TP F)} :
    IsOpen U ↔ (∀ i, IsOpen (sl U i)) ∧ (x ∈ U → XCond F U) ∧ (y ∈ U → YCond F U) := Iff.rfl

/-- The points of an arc with parameter in `S`. -/
def bo (i : ι) (S : Set J) : Set (TP F) := {p | ∃ t ∈ S, p = b i t}

theorem isOpen_bo (i : ι) {S : Set J} (hS : IsOpen S) : IsOpen (bo (F := F) i S) := by
  have hx : (x : TP F) ∉ bo i S := by rintro ⟨_, _, h⟩; cases h
  have hy : (y : TP F) ∉ bo i S := by rintro ⟨_, _, h⟩; cases h
  refine ⟨fun j ↦ ?_, fun h ↦ (hx h).elim, fun h ↦ (hy h).elim⟩
  by_cases hj : j = i
  · subst hj
    convert hS
    ext t
    simp only [sl, bo, mem_ofPred_eq]
    exact ⟨fun ⟨s, hs, h⟩ ↦ (b_injective h).2 ▸ hs, fun h ↦ ⟨t, h, rfl⟩⟩
  · convert isOpen_empty
    ext t
    simp only [sl, bo, mem_ofPred_eq, mem_empty_iff_false, iff_false]
    exact fun ⟨s, _, h⟩ ↦ hj (b_injective h).1

/-! ### Arcs -/

/-- The closed arc `i`, parametrised by `[0, 1]`. -/
noncomputable def br (i : ι) (t : Icc (0 : ℝ) 1) : TP F :=
  if h₀ : (t : ℝ) = 0 then x else if h₁ : (t : ℝ) = 1 then y else
    b i ⟨t, lt_of_le_of_ne t.property.1 (Ne.symm h₀), lt_of_le_of_ne t.property.2 h₁⟩

theorem br_zero (i : ι) : br (F := F) i ⟨0, by simp⟩ = x := by simp [br]

theorem br_one (i : ι) : br (F := F) i ⟨1, by simp⟩ = y := by simp [br]

theorem br_mem (i : ι) (t : J) : br (F := F) i ⟨t, t.property.1.le, t.property.2.le⟩ = b i t := by
  simp only [br, t.property.1.ne', ↓reduceDIte, t.property.2.ne, Subtype.coe_eta]

theorem br_eq_x {i : ι} {t : Icc (0 : ℝ) 1} : br (F := F) i t = x ↔ (t : ℝ) = 0 := by
  unfold br
  split_ifs <;> simp_all

theorem br_eq_y {i : ι} {t : Icc (0 : ℝ) 1} : br (F := F) i t = y ↔ (t : ℝ) = 1 := by
  unfold br
  split_ifs <;> simp_all

theorem br_eq_b' {i j : ι} {t : Icc (0 : ℝ) 1} {s : J} :
    br (F := F) i t = b j s ↔ i = j ∧ (t : ℝ) = s := by
  unfold br
  split_ifs with h₀ h₁
  · simp only [false_iff, not_and]
    exact fun _ h ↦ s.property.1.ne' (h ▸ h₀)
  · simp only [false_iff, not_and]
    exact fun _ h ↦ s.property.2.ne (h ▸ h₁)
  · simp only [b.injEq, Subtype.ext_iff]

/-- Equal points on two closed arcs are a common end point, or the same point of one arc. -/
theorem br_eq_br {i j : ι} {s t : Icc (0 : ℝ) 1} (h : br (F := F) i s = br j t) :
    ((s : ℝ) = 0 ∧ (t : ℝ) = 0) ∨ ((s : ℝ) = 1 ∧ (t : ℝ) = 1) ∨ (i = j ∧ s = t) := by
  cases hp : br (F := F) i s with
  | x => rw [hp] at h; exact Or.inl ⟨br_eq_x.1 hp, br_eq_x.1 h.symm⟩
  | y => rw [hp] at h; exact Or.inr (Or.inl ⟨br_eq_y.1 hp, br_eq_y.1 h.symm⟩)
  | b k r =>
    rw [hp] at h
    obtain ⟨rfl, h₁⟩ := br_eq_b'.1 hp
    obtain ⟨rfl, h₂⟩ := br_eq_b'.1 h.symm
    exact Or.inr (Or.inr ⟨rfl, Subtype.ext (h₁.trans h₂.symm)⟩)

theorem br_injective (i : ι) : Function.Injective (br (F := F) i) := by
  intro s t h
  rcases br_eq_br h with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨-, h₁⟩
  · exact Subtype.ext (h₁.trans h₂.symm)
  · exact Subtype.ext (h₁.trans h₂.symm)
  · exact h₁

theorem continuous_br (i : ι) : Continuous (br (F := F) i) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun t ht ↦ ?_
  by_cases h₀ : (t : ℝ) = 0
  · have hx : x ∈ U := by simpa only [mem_preimage, br, h₀, ↓reduceDIte] using ht
    obtain ⟨ε, hε, hεU⟩ := (hU.2.1 hx).1 i
    refine ⟨{s | (s : ℝ) < min ε 1}, fun s hs ↦ ?_,
      isOpen_lt continuous_subtypeVal continuous_const, by
        change (t : ℝ) < min ε 1
        rw [h₀]
        exact lt_min hε one_pos⟩
    have hs' : (s : ℝ) < min ε 1 := hs
    by_cases hs₀ : (s : ℝ) = 0
    · simpa only [mem_preimage, br, hs₀, ↓reduceDIte] using hx
    · have hs₁ : (s : ℝ) ≠ 1 := by linarith [min_le_right ε 1]
      simp only [mem_preimage, br, hs₀, hs₁, ↓reduceDIte]
      exact hεU _ (hs'.trans_le (min_le_left _ _))
  by_cases h₁ : (t : ℝ) = 1
  · have hy : y ∈ U := by simpa only [mem_preimage, br, h₁, one_ne_zero, ↓reduceDIte] using ht
    obtain ⟨ε, hε, hεU⟩ := (hU.2.2 hy).1 i
    refine ⟨{s | max (1 - ε) 0 < (s : ℝ)}, fun s hs ↦ ?_,
      isOpen_lt continuous_const continuous_subtypeVal, by
        change max (1 - ε) 0 < (t : ℝ)
        rw [h₁]
        exact max_lt (by linarith) one_pos⟩
    have hs' : max (1 - ε) 0 < (s : ℝ) := hs
    by_cases hs₁ : (s : ℝ) = 1
    · have hs₀ : (s : ℝ) ≠ 0 := by rw [hs₁]; norm_num
      simpa only [mem_preimage, br, hs₁, one_ne_zero, ↓reduceDIte] using hy
    · have hs₀ : (s : ℝ) ≠ 0 := by linarith [le_max_right (1 - ε) 0]
      simp only [mem_preimage, br, hs₀, hs₁, ↓reduceDIte]
      exact hεU _ ((le_max_left _ _).trans_lt hs')
  · set t' : J := ⟨t, lt_of_le_of_ne t.property.1 (Ne.symm h₀), lt_of_le_of_ne t.property.2 h₁⟩
      with ht'
    have htU : b i t' ∈ U := by
      simpa only [mem_preimage, br, h₀, ↓reduceDIte, h₁] using ht
    obtain ⟨W, hW, hWsl⟩ := isOpen_induced_iff.1 (hU.1 i)
    have htW : (t : ℝ) ∈ W := by
      have : t' ∈ sl U i := htU
      rw [← hWsl] at this
      exact this
    refine ⟨{s | (s : ℝ) ∈ W ∩ Ioo 0 1}, fun s hs ↦ ?_,
      (hW.inter isOpen_Ioo).preimage continuous_subtypeVal,
      ⟨htW, lt_of_le_of_ne t.property.1 (Ne.symm h₀), lt_of_le_of_ne t.property.2 h₁⟩⟩
    obtain ⟨hsW, hs0, hs1⟩ := hs
    have : (⟨s, hs0, hs1⟩ : J) ∈ sl U i := by rw [← hWsl]; exact hsW
    change br i s ∈ U
    rw [show br (F := F) i s = b i ⟨s, hs0, hs1⟩ from br_eq_b'.2 ⟨rfl, rfl⟩]
    exact this

theorem lt_add_mul_sub {lo a c r : ℝ} (ha : lo < a) (hc : lo < c) (h0 : 0 ≤ r) (h1 : r ≤ 1) :
    lo < a + r * (c - a) := by
  rcases h0.eq_or_lt with rfl | h0
  · simpa only [zero_mul, add_zero] using ha
  · nlinarith [mul_pos h0 (sub_pos.2 hc), mul_nonneg (sub_nonneg.2 h1) (sub_pos.2 ha).le]

theorem add_mul_sub_lt {hi a c r : ℝ} (ha : a < hi) (hc : c < hi) (h0 : 0 ≤ r) (h1 : r ≤ 1) :
    a + r * (c - a) < hi := by
  rcases h0.eq_or_lt with rfl | h0
  · simpa only [zero_mul, add_zero] using ha
  · nlinarith [mul_pos h0 (sub_pos.2 hc), mul_nonneg (sub_nonneg.2 h1) (sub_pos.2 ha).le]

/-- The affine path in `[0, 1]` from `a` to `c`. -/
noncomputable def aff (a c : Icc (0 : ℝ) 1) : Path a c where
  toFun s := ⟨a + s * (c - a), by
    constructor <;> nlinarith [a.property.1, a.property.2, c.property.1, c.property.2,
      s.property.1, s.property.2]⟩
  continuous_toFun := by fun_prop
  source' := by ext; simp only [Icc.coe_zero, zero_mul, add_zero]
  target' := by ext; simp only [Icc.coe_one, one_mul, add_sub_cancel]

theorem aff_apply (a c : Icc (0 : ℝ) 1) (s : unitInterval) :
    ((aff a c s : Icc (0 : ℝ) 1) : ℝ) = a + s * (c - a) := rfl

theorem aff_injective {a c : Icc (0 : ℝ) 1} (h : a ≠ c) : Function.Injective (aff a c) := by
  intro s t hst
  have := congrArg Subtype.val hst
  simp only [aff_apply] at this
  have hca : (c : ℝ) - a ≠ 0 := sub_ne_zero.2 fun h' ↦ h (Subtype.ext h'.symm)
  exact Subtype.ext (mul_right_cancel₀ hca (by linarith))

/-- The arc `i` between the parameters `a` and `c`. -/
noncomputable def seg (i : ι) (a c : Icc (0 : ℝ) 1) : Path (br (F := F) i a) (br i c) :=
  (aff a c).map (continuous_br i)

theorem seg_apply (i : ι) (a c : Icc (0 : ℝ) 1) (s : unitInterval) :
    seg (F := F) i a c s = br i (aff a c s) := rfl

theorem seg_injective (i : ι) {a c : Icc (0 : ℝ) 1} (h : a ≠ c) :
    Function.Injective (seg (F := F) i a c) :=
  (br_injective i).comp (aff_injective h)

/-- Two injective paths meeting only at the junction concatenate to an injective path. -/
theorem injective_trans {X : Type*} [TopologicalSpace X] {a c d : X} (γ : Path a c) (δ : Path c d)
    (hγ : Function.Injective γ) (hδ : Function.Injective δ)
    (h : ∀ s t, γ s = δ t → (s : ℝ) = 1 ∧ (t : ℝ) = 0) : Function.Injective (γ.trans δ) := by
  have key : ∀ s t : unitInterval, (s : ℝ) ≤ 1 / 2 → ¬ (t : ℝ) ≤ 1 / 2 →
      (γ.trans δ) s ≠ (γ.trans δ) t := by
    intro s t hs ht heq
    rw [Path.trans_apply, Path.trans_apply, dite_eq_left hs, dite_eq_right ht] at heq
    have := (h _ _ heq).2
    simp only at this
    exact ht (by linarith)
  intro s t hst
  by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
  · rw [Path.trans_apply, Path.trans_apply, dite_eq_left hs, dite_eq_left ht] at hst
    have := congrArg Subtype.val (hγ hst)
    exact Subtype.ext (by simp only at this; linarith)
  · exact (key s t hs ht hst).elim
  · exact (key t s ht hs hst.symm).elim
  · rw [Path.trans_apply, Path.trans_apply, dite_eq_right hs, dite_eq_right ht] at hst
    have := congrArg Subtype.val (hδ hst)
    exact Subtype.ext (by simp only at this; linarith)

/-- A path whose values lie in `V`, as a path in `V`. -/
def pathIn {X : Type*} [TopologicalSpace X] {V : Set X} {p q : V} (γ : Path (p : X) q)
    (h : ∀ s, γ s ∈ V) : Path p q where
  toFun s := ⟨γ s, h s⟩
  continuous_toFun := γ.continuous.subtype_mk _
  source' := Subtype.ext γ.source
  target' := Subtype.ext γ.target

theorem pathIn_injective {X : Type*} [TopologicalSpace X] {V : Set X} {p q : V}
    {γ : Path (p : X) q} (h : ∀ s, γ s ∈ V) (hγ : Function.Injective γ) :
    Function.Injective (pathIn γ h) := fun _ _ hst ↦ hγ (congrArg Subtype.val hst)

/-! ### Local arc connectedness -/

/-- The flip exchanging the two end points and reversing the arcs. -/
def flip : TP F → TP F
  | x => y
  | y => x
  | b i t => b i ⟨1 - t, by linarith [t.property.2], by linarith [t.property.1]⟩

theorem flip_flip (p : TP F) : flip (flip p) = p := by
  cases p with
  | x => rfl
  | y => rfl
  | b i t => simp only [flip, sub_sub_cancel, Subtype.coe_eta]

theorem continuous_flip : Continuous (flip (F := F)) := by
  refine continuous_def.2 fun U hU ↦ ⟨fun i ↦ ?_, fun hx ↦ ?_, fun hy ↦ ?_⟩
  · have hσ : Continuous fun t : J ↦
        (⟨1 - t, by linarith [t.property.2], by linarith [t.property.1]⟩ : J) :=
      (continuous_const.sub continuous_subtypeVal).subtype_mk _
    exact (hU.1 i).preimage hσ
  · obtain ⟨h₁, h₂⟩ := hU.2.2 hx
    refine ⟨fun i ↦ ?_, mem_of_superset h₂ fun i hi t ht ↦ hi _ (by simp; linarith)⟩
    obtain ⟨ε, hε, h⟩ := h₁ i
    exact ⟨ε, hε, fun t ht ↦ h _ (by simp; linarith)⟩
  · obtain ⟨h₁, h₂⟩ := hU.2.1 hy
    refine ⟨fun i ↦ ?_, mem_of_superset h₂ fun i hi t ht ↦ hi _ (by simp; linarith)⟩
    obtain ⟨ε, hε, h⟩ := h₁ i
    exact ⟨ε, hε, fun t ht ↦ h _ (by simp; linarith)⟩

/-- The flip as a homeomorphism. -/
def flipHomeomorph : TP F ≃ₜ TP F where
  toFun := flip
  invFun := flip
  left_inv := flip_flip
  right_inv := flip_flip
  continuous_toFun := continuous_flip
  continuous_invFun := continuous_flip

/-- The star of `U` at `x`: `x` and the points whose initial segment lies in `U`. -/
def star (U : Set (TP F)) : Set (TP F) :=
  {p | p = x ∨ ∃ i t, p = b i t ∧ ∀ s : J, s ≤ t → b i s ∈ U}

theorem star_subset {U : Set (TP F)} (hx : x ∈ U) : star U ⊆ U := by
  rintro p (rfl | ⟨i, t, rfl, h⟩)
  · exact hx
  · exact h t le_rfl

theorem isOpen_star {U : Set (TP F)} (hU : IsOpen U) (hx : x ∈ U) : IsOpen (star U) := by
  refine ⟨fun i ↦ isOpen_iff_forall_mem_open.2 fun t ht ↦ ?_, fun _ ↦ ?_,
    fun h ↦ by rcases h with h | ⟨_, _, h, _⟩ <;> cases h⟩
  · obtain ⟨i', t', he, hseg⟩ := (show b i t ∈ star U from ht).resolve_left (by simp)
    obtain ⟨rfl, rfl⟩ := b_injective he
    obtain ⟨W, hW, hWsl⟩ := isOpen_induced_iff.1 (hU.1 i)
    have htW : (t : ℝ) ∈ W := by
      have : t ∈ sl U i := hseg t le_rfl
      rw [← hWsl] at this
      exact this
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hW _ htW
    refine ⟨{s | (s : ℝ) < t + δ}, fun s hs ↦ Or.inr ⟨i, s, rfl, fun r hr ↦ ?_⟩,
      isOpen_lt continuous_subtypeVal continuous_const, by simp [hδ]⟩
    by_cases hrt : r ≤ t
    · exact hseg r hrt
    · have hr' : (r : ℝ) ∈ W := hball (by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        have : (t : ℝ) < r := not_le.1 hrt
        have : (r : ℝ) ≤ s := hr
        have : (s : ℝ) < t + δ := hs
        constructor <;> linarith)
      have : r ∈ sl U i := by rw [← hWsl]; exact hr'
      exact this
  · obtain ⟨h₁, h₂⟩ := hU.2.1 hx
    refine ⟨fun i ↦ ?_, mem_of_superset h₂ fun i hi t ht ↦
      Or.inr ⟨i, t, rfl, fun s hs ↦ hi s (le_trans (show (s : ℝ) ≤ t from hs) ht)⟩⟩
    obtain ⟨ε, hε, h⟩ := h₁ i
    exact ⟨ε, hε, fun t ht ↦ Or.inr ⟨i, t, rfl, fun s hs ↦
      h s (lt_of_le_of_lt (show (s : ℝ) ≤ t from hs) ht)⟩⟩

/-- The path from `x` along the arc `i` to the parameter `t`. -/
noncomputable def toB (i : ι) (t : J) : Path (x : TP F) (b i t) :=
  (seg i ⟨0, by simp⟩ ⟨t, t.property.1.le, t.property.2.le⟩).cast (br_zero i).symm
    (br_mem i t).symm

theorem toB_apply (i : ι) (t : J) (s : unitInterval) :
    toB (F := F) i t s = br i (aff ⟨0, by simp⟩ ⟨t, t.property.1.le, t.property.2.le⟩ s) := rfl

theorem toB_injective (i : ι) (t : J) : Function.Injective (toB (F := F) i t) :=
  seg_injective i (fun h ↦ t.property.1.ne (congrArg Subtype.val h))

theorem toB_mem_star {U : Set (TP F)} {i : ι} {t : J} (ht : b i t ∈ star U) (s : unitInterval) :
    toB i t s ∈ star U := by
  obtain ⟨i', t', he, hseg⟩ := ht.resolve_left (by simp)
  obtain ⟨rfl, rfl⟩ := b_injective he
  rw [toB_apply]
  unfold br
  split_ifs with h₀ h₁
  · exact Or.inl rfl
  · exfalso
    simp only [aff_apply] at h₁
    nlinarith [t.property.2, s.property.2, s.property.1, t.property.1]
  · refine Or.inr ⟨i, _, rfl, fun r hr ↦ hseg r (le_trans hr ?_)⟩
    change (_ : ℝ) ≤ t
    simp only [aff_apply]
    nlinarith [t.property.1, s.property.2]

instance injectivelyPathConnectedSpace_star (U : Set (TP F)) : InjectivelyPathConnectedSpace
    (star U) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨p, hp⟩ := p
  obtain ⟨q, hq⟩ := q
  -- arcs from `x`
  have hx : (x : TP F) ∈ star U := Or.inl rfl
  let fromX : ∀ (i : ι) (t : J) (ht : b i t ∈ star U), Path (⟨x, hx⟩ : star U) ⟨b i t, ht⟩ :=
    fun i t ht ↦ pathIn (toB i t) (toB_mem_star ht)
  have fromX_inj : ∀ i t ht, Function.Injective (fromX i t ht) := fun i t _ ↦
    pathIn_injective _ (toB_injective i t)
  have hp' := hp
  have hq' := hq
  rcases hp' with rfl | ⟨i, t, rfl, -⟩ <;> rcases hq' with rfl | ⟨j, s, rfl, -⟩
  · exact (hpq rfl).elim
  · exact ⟨fromX j s _, fromX_inj j s _⟩
  · exact ⟨(fromX i t hp).symm, (fromX_inj i t hp).comp fun _ _ h ↦ by simpa using h⟩
  · by_cases hij : i = j
    · subst hij
      have hts : t ≠ s := fun h ↦ hpq (by subst h; rfl)
      have hne : (⟨t, t.property.1.le, t.property.2.le⟩ : Icc (0 : ℝ) 1) ≠
          ⟨s, s.property.1.le, s.property.2.le⟩ :=
        fun h ↦ hts (Subtype.ext (Subtype.mk.inj h))
      let γ : Path (b i t : TP F) (b i s) :=
        (seg i ⟨t, t.property.1.le, t.property.2.le⟩ ⟨s, s.property.1.le, s.property.2.le⟩).cast
          (br_mem i t).symm (br_mem i s).symm
      have hmem : ∀ r, γ r ∈ star U := fun r ↦ by
        obtain ⟨_, _, he, hsegt⟩ := hp.resolve_left (by simp)
        obtain ⟨_, _, he', hsegs⟩ := hq.resolve_left (by simp)
        obtain ⟨rfl, rfl⟩ := b_injective he
        obtain ⟨rfl, rfl⟩ := b_injective he'
        change br i (aff _ _ r) ∈ star U
        unfold br
        split_ifs with h₀ h₁
        · exact Or.inl rfl
        · exfalso
          simp only [aff_apply] at h₁
          exact (add_mul_sub_lt t.property.2 s.property.2 r.property.1 r.property.2).ne h₁
        · refine Or.inr ⟨i, _, rfl, fun r' hr' ↦ ?_⟩
          rcases le_total t s with hle | hle
          · refine hsegs r' (le_trans hr' ?_)
            change (_ : ℝ) ≤ s
            simp only [aff_apply]
            have : (t : ℝ) ≤ s := hle
            nlinarith [r.property.2, r.property.1]
          · refine hsegt r' (le_trans hr' ?_)
            change (_ : ℝ) ≤ t
            simp only [aff_apply]
            have : (s : ℝ) ≤ t := hle
            nlinarith [r.property.2, r.property.1]
      exact ⟨pathIn γ hmem, pathIn_injective _ (seg_injective i hne)⟩
    · refine ⟨(fromX i t hp).symm.trans (fromX j s hq), injective_trans _ _
        ((fromX_inj i t hp).comp fun _ _ h ↦ by simpa using h) (fromX_inj j s hq) ?_⟩
      intro r r' h
      have h' := congrArg Subtype.val h
      change toB i t (σ r) = toB j s r' at h'
      rw [toB_apply, toB_apply] at h'
      rcases br_eq_br h' with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨h₁, -⟩
      · simp only [aff_apply] at h₁ h₂
        have ht0 := t.property.1
        have hs0 := s.property.1
        constructor
        · have : (σ r : ℝ) = 0 := by
            rcases mul_eq_zero.1 (show (σ r : ℝ) * t = 0 by linarith) with h | h
            · exact h
            · linarith
          simp only [coe_symm_eq] at this
          linarith
        · rcases mul_eq_zero.1 (show (r' : ℝ) * s = 0 by linarith) with h | h
          · exact h
          · linarith
      · exfalso
        simp only [aff_apply] at h₁
        nlinarith [t.property.2, (σ r).property.2, (σ r).property.1, t.property.1]
      · exact (hij h₁).elim

instance : LocallyInjectivelyPathConnectedSpace (TP F) := by
  have atX : ∀ U : Set (TP F), IsOpen U → x ∈ U →
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V := fun U hU hx ↦
    ⟨star U, isOpen_star hU hx, Or.inl rfl, star_subset hx, inferInstance⟩
  refine ⟨fun p U hU hp ↦ ?_⟩
  cases p with
  | x => exact atX U hU hp
  | y =>
    obtain ⟨V, hV, hxV, hVU, hVa⟩ := atX (flip ⁻¹' U) (hU.preimage continuous_flip) hp
    refine ⟨flip ⁻¹' V, hV.preimage continuous_flip, hxV, fun q hq ↦ ?_, ?_⟩
    · have := hVU hq
      rwa [mem_preimage, flip_flip] at this
    · have he : flipHomeomorph '' V = flip ⁻¹' V := by
        ext q
        simp only [mem_image, mem_preimage]
        exact ⟨fun ⟨r, hr, hrq⟩ ↦ by rw [← hrq]; simpa [flipHomeomorph, flip_flip] using hr,
          fun h ↦ ⟨flip q, h, flip_flip q⟩⟩
      rw [← he]
      exact injectivelyPathConnectedSpace_of_homeomorph (flipHomeomorph.image V) hVa
  | b i t =>
    obtain ⟨W, hW, hWsl⟩ := isOpen_induced_iff.1 (hU.1 i)
    have htW : (t : ℝ) ∈ W := by
      have : t ∈ sl U i := hp
      rw [← hWsl] at this
      exact this
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hW _ htW
    let S : Set J := {s | (s : ℝ) ∈ Metric.ball (t : ℝ) δ}
    refine ⟨bo i S, isOpen_bo i (Metric.isOpen_ball.preimage continuous_subtypeVal),
      ⟨t, by simp [S, hδ], rfl⟩, ?_, ⟨fun p q hpq ↦ ?_⟩⟩
    · rintro _ ⟨s, hs, rfl⟩
      have : s ∈ sl U i := by rw [← hWsl]; exact hball hs
      exact this
    · obtain ⟨_, s, hs, rfl⟩ := p
      obtain ⟨_, s', hs', rfl⟩ := q
      have hne : (⟨s, s.property.1.le, s.property.2.le⟩ : Icc (0 : ℝ) 1) ≠
          ⟨s', s'.property.1.le, s'.property.2.le⟩ :=
        fun h ↦ hpq (by
          have : s = s' := Subtype.ext (Subtype.mk.inj h)
          subst this; rfl)
      let γ : Path (b i s : TP F) (b i s') :=
        (seg i ⟨s, s.property.1.le, s.property.2.le⟩ ⟨s', s'.property.1.le, s'.property.2.le⟩).cast
          (br_mem i s).symm (br_mem i s').symm
      have hmem : ∀ r, γ r ∈ bo i S := fun r ↦ by
        change br i (aff _ _ r) ∈ bo i S
        have h0 : 0 < ((aff (⟨s, s.property.1.le, s.property.2.le⟩ : Icc (0 : ℝ) 1)
            ⟨s', s'.property.1.le, s'.property.2.le⟩ r : Icc (0 : ℝ) 1) : ℝ) := by
          simp only [aff_apply]
          exact lt_add_mul_sub s.property.1 s'.property.1 r.property.1 r.property.2
        have h1 : ((aff (⟨s, s.property.1.le, s.property.2.le⟩ : Icc (0 : ℝ) 1)
            ⟨s', s'.property.1.le, s'.property.2.le⟩ r : Icc (0 : ℝ) 1) : ℝ) < 1 := by
          simp only [aff_apply]
          exact add_mul_sub_lt s.property.2 s'.property.2 r.property.1 r.property.2
        refine ⟨⟨_, h0, h1⟩, ?_, by simp [br, h0.ne', h1.ne]⟩
        have hs1 : (s : ℝ) ∈ Metric.ball (t : ℝ) δ := hs
        have hs2 : (s' : ℝ) ∈ Metric.ball (t : ℝ) δ := hs'
        rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hs1 hs2
        change _ ∈ Metric.ball (t : ℝ) δ
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        simp only [aff_apply]
        have l := lt_add_mul_sub (lo := (t : ℝ) - δ) (a := s) (c := s') (by linarith [hs1.1])
          (by linarith [hs2.1]) r.property.1 r.property.2
        have u := add_mul_sub_lt (hi := (t : ℝ) + δ) (a := s) (c := s') (by linarith [hs1.2])
          (by linarith [hs2.2]) r.property.1 r.property.2
        constructor <;> linarith
      exact ⟨pathIn γ hmem, pathIn_injective _ (seg_injective i hne)⟩

/-! ### Some open sets -/

theorem b_mem_bo {i j : ι} {S : Set J} {s : J} : (b j s : TP F) ∈ bo i S ↔ j = i ∧ s ∈ S := by
  constructor
  · rintro ⟨t, ht, h⟩
    obtain ⟨rfl, rfl⟩ := b_injective h
    exact ⟨rfl, ht⟩
  · rintro ⟨rfl, hs⟩
    exact ⟨s, hs, rfl⟩

theorem x_notMem_bo {i : ι} {S : Set J} : (x : TP F) ∉ bo i S := by
  rintro ⟨_, _, h⟩; cases h

theorem y_notMem_bo {i : ι} {S : Set J} : (y : TP F) ∉ bo i S := by
  rintro ⟨_, _, h⟩; cases h

theorem b_mem_setOf {Q : ι → J → Prop} {i : ι} {t : J} :
    (b i t : TP F) ∈ {p : TP F | ∃ i t, p = b i t ∧ Q i t} ↔ Q i t := by
  constructor
  · rintro ⟨_, _, h, hq⟩
    obtain ⟨rfl, rfl⟩ := b_injective h
    exact hq
  · exact fun h ↦ ⟨i, t, rfl, h⟩

/-- A union of open pieces of the arcs is open. -/
theorem isOpen_arcs (P : ι → Set J) (hP : ∀ i, IsOpen (P i)) :
    IsOpen {p : TP F | ∃ i t, p = b i t ∧ t ∈ P i} := by
  refine ⟨fun i ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · have : sl {p : TP F | ∃ i t, p = b i t ∧ t ∈ P i} i = P i := by
      ext t
      exact b_mem_setOf (Q := fun i t ↦ t ∈ P i)
    rw [this]
    exact hP i
  · obtain ⟨_, _, h, -⟩ := h; cases h
  · obtain ⟨_, _, h, -⟩ := h; cases h

/-- A neighbourhood of `x`: the arcs outside `A`, and initial segments `(0, c i)` of the others. -/
def ux (A : Set ι) (c : ι → ℝ) : Set (TP F) :=
  {p | p = x ∨ ∃ i t, p = b i t ∧ (i ∉ A ∨ (t : ℝ) < c i)}

/-- A neighbourhood of `y`: the arcs outside `A`, and final segments `(c i, 1)` of the others. -/
def uy (A : Set ι) (c : ι → ℝ) : Set (TP F) :=
  {p | p = y ∨ ∃ i t, p = b i t ∧ (i ∉ A ∨ c i < (t : ℝ))}

theorem x_mem_ux {A : Set ι} {c : ι → ℝ} : (x : TP F) ∈ ux A c := Or.inl rfl

theorem y_mem_uy {A : Set ι} {c : ι → ℝ} : (y : TP F) ∈ uy A c := Or.inl rfl

theorem y_notMem_ux {A : Set ι} {c : ι → ℝ} : (y : TP F) ∉ ux A c := by simp [ux]

theorem x_notMem_uy {A : Set ι} {c : ι → ℝ} : (x : TP F) ∉ uy A c := by simp [uy]

theorem b_mem_ux {A : Set ι} {c : ι → ℝ} {i : ι} {t : J} :
    (b i t : TP F) ∈ ux A c ↔ i ∉ A ∨ (t : ℝ) < c i := by
  refine ⟨fun h ↦ ?_, fun h ↦ Or.inr ⟨i, t, rfl, h⟩⟩
  rcases h with h | h
  · cases h
  · exact b_mem_setOf.1 h

theorem b_mem_uy {A : Set ι} {c : ι → ℝ} {i : ι} {t : J} :
    (b i t : TP F) ∈ uy A c ↔ i ∉ A ∨ c i < (t : ℝ) := by
  refine ⟨fun h ↦ ?_, fun h ↦ Or.inr ⟨i, t, rfl, h⟩⟩
  rcases h with h | h
  · cases h
  · exact b_mem_setOf.1 h

theorem isOpen_ux {A : Set ι} (hA : Aᶜ ∈ F) {c : ι → ℝ} (hc : ∀ i, 0 < c i) :
    IsOpen (ux (F := F) A c) := by
  refine ⟨fun i ↦ ?_, fun _ ↦ ⟨fun i ↦ ⟨c i, hc i, fun t ht ↦ b_mem_ux.2 (Or.inr ht)⟩,
    mem_of_superset hA fun i hi t _ ↦ b_mem_ux.2 (Or.inl hi)⟩, fun h ↦ (y_notMem_ux h).elim⟩
  by_cases hi : i ∈ A
  · have : sl (ux (F := F) A c) i = {t : J | (t : ℝ) < c i} := by
      ext t
      exact b_mem_ux.trans (by simp [hi])
    rw [this]
    exact isOpen_lt continuous_subtypeVal continuous_const
  · have : sl (ux (F := F) A c) i = univ := by
      ext t
      exact b_mem_ux.trans (by simp [hi])
    rw [this]
    exact isOpen_univ

theorem isOpen_uy {A : Set ι} (hA : Aᶜ ∈ F) {c : ι → ℝ} (hc : ∀ i, c i < 1) :
    IsOpen (uy (F := F) A c) := by
  refine ⟨fun i ↦ ?_, fun h ↦ (x_notMem_uy h).elim, fun _ ↦
    ⟨fun i ↦ ⟨1 - c i, by linarith [hc i], fun t ht ↦ b_mem_uy.2 (Or.inr (by linarith))⟩,
    mem_of_superset hA fun i hi t _ ↦ b_mem_uy.2 (Or.inl hi)⟩⟩
  by_cases hi : i ∈ A
  · have : sl (uy (F := F) A c) i = {t : J | c i < (t : ℝ)} := by
      ext t
      exact b_mem_uy.trans (by simp [hi])
    rw [this]
    exact isOpen_lt continuous_const continuous_subtypeVal
  · have : sl (uy (F := F) A c) i = univ := by
      ext t
      exact b_mem_uy.trans (by simp [hi])
    rw [this]
    exact isOpen_univ

/-- The end points cannot be separated when `F` is a proper filter. -/
theorem not_t2Space [F.NeBot] : ¬T2Space (TP F) := by
  intro _
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation (show (x : TP F) ≠ y by simp)
  obtain ⟨i, hi₁, hi₂⟩ := Filter.nonempty_of_mem (inter_mem (hU.2.1 hxU).2 (hV.2.2 hyV).2)
  let m : J := ⟨1 / 2, by norm_num, by norm_num⟩
  exact hUV.ne_of_mem (hi₁ m le_rfl) (hi₂ m le_rfl) rfl

/-! ### Compact sets meet finitely many arcs -/

/-- The end points and the arcs indexed by `A`. -/
def fj (A : Set ι) : Set (TP F) := {p | p = x ∨ p = y ∨ ∃ i ∈ A, ∃ t, p = b i t}

theorem b_mem_fj {A : Set ι} {i : ι} {t : J} : (b i t : TP F) ∈ fj A ↔ i ∈ A := by
  constructor
  · rintro (h | h | ⟨j, hj, s, h⟩)
    · cases h
    · cases h
    · obtain ⟨rfl, -⟩ := b_injective h
      exact hj
  · exact fun h ↦ Or.inr (Or.inr ⟨i, h, t, rfl⟩)

theorem fj_mono {A B : Set ι} (h : A ⊆ B) : fj (F := F) A ⊆ fj B := by
  rintro p (rfl | rfl | ⟨i, hi, t, rfl⟩)
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr ⟨i, h hi, t, rfl⟩)

theorem isClosed_fj (A : Set ι) : IsClosed (fj (F := F) A) := by
  have : (fj (F := F) A)ᶜ = {p | ∃ i t, p = b i t ∧ t ∈ {_s : J | i ∉ A}} := by
    ext p
    cases p with
    | x => simp [fj]
    | y => simp [fj]
    | b i t => exact (not_congr b_mem_fj).trans (b_mem_setOf (Q := fun i _ ↦ i ∉ A)).symm
  rw [← isOpen_compl_iff, this]
  exact isOpen_arcs _ fun _ ↦ isOpen_const

/-- Two distinct points of `fj A` have neighbourhoods that are disjoint on `fj A`. -/
theorem exists_sep {A : Set ι} (hA : Aᶜ ∈ F) {p q : TP F} (hp : p ∈ fj A) (hq : q ∈ fj A)
    (hpq : p ≠ q) : ∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V := by
  have swap : ∀ {p q : TP F}, (∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ q ∈ U ∧ p ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V) → ∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V := fun ⟨U, V, hU, hV, hq, hp, h⟩ ↦
    ⟨V, U, hV, hU, hp, hq, fun z hz hzV hzU ↦ h z hz hzU hzV⟩
  have hxy : ∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V := by
    refine ⟨ux A fun _ ↦ 1 / 2, uy A fun _ ↦ 1 / 2, isOpen_ux hA fun _ ↦ by norm_num,
      isOpen_uy hA fun _ ↦ by norm_num, x_mem_ux, y_mem_uy, ?_⟩
    rintro z (rfl | rfl | ⟨i, hi, t, rfl⟩) hU hV
    · exact x_notMem_uy hV
    · exact y_notMem_ux hU
    · rcases b_mem_ux.1 hU with h | h
      · exact h hi
      rcases b_mem_uy.1 hV with h' | h'
      · exact h' hi
      · exact lt_asymm h h'
  have hxb : ∀ i ∈ A, ∀ t : J, ∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ b i t ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V := by
    intro i _ t
    refine ⟨ux A fun _ ↦ (t : ℝ) / 2, bo i {s | (t : ℝ) / 2 < s},
      isOpen_ux hA fun _ ↦ half_pos t.property.1,
      isOpen_bo i (isOpen_lt continuous_const continuous_subtypeVal), x_mem_ux,
      ⟨t, half_lt_self t.property.1, rfl⟩, ?_⟩
    rintro z (rfl | rfl | ⟨j, hj, s, rfl⟩) hU hV
    · exact x_notMem_bo hV
    · exact y_notMem_ux hU
    · obtain ⟨rfl, hs⟩ := b_mem_bo.1 hV
      rcases b_mem_ux.1 hU with h | h
      · exact h hj
      · exact lt_asymm h hs
  have hyb : ∀ i ∈ A, ∀ t : J, ∃ U V : Set (TP F), IsOpen U ∧ IsOpen V ∧ y ∈ U ∧ b i t ∈ V ∧
      ∀ z ∈ fj A, z ∈ U → z ∉ V := by
    intro i _ t
    have h₁ : (t : ℝ) < (1 + t) / 2 := by linarith [t.property.2]
    refine ⟨uy A fun _ ↦ (1 + (t : ℝ)) / 2, bo i {s | (s : ℝ) < (1 + t) / 2},
      isOpen_uy hA fun _ ↦ by linarith [t.property.2],
      isOpen_bo i (isOpen_lt continuous_subtypeVal continuous_const), y_mem_uy,
      ⟨t, h₁, rfl⟩, ?_⟩
    rintro z (rfl | rfl | ⟨j, hj, s, rfl⟩) hU hV
    · exact x_notMem_uy hU
    · exact y_notMem_bo hV
    · obtain ⟨rfl, hs⟩ := b_mem_bo.1 hV
      rcases b_mem_uy.1 hU with h | h
      · exact h hj
      · exact lt_asymm h hs
  have hbb : ∀ (i j : ι) (t s : J), (b i t : TP F) ≠ b j s → ∃ U V : Set (TP F), IsOpen U ∧
      IsOpen V ∧ b i t ∈ U ∧ b j s ∈ V ∧ ∀ z ∈ fj A, z ∈ U → z ∉ V := by
    intro i j t s hne
    by_cases hij : i = j
    · subst hij
      have hts : t ≠ s := fun h ↦ hne (h ▸ rfl)
      obtain ⟨u, v, hu, hv, htu, hsv, huv⟩ := t2_separation hts
      refine ⟨bo i u, bo i v, isOpen_bo i hu, isOpen_bo i hv, ⟨t, htu, rfl⟩, ⟨s, hsv, rfl⟩, ?_⟩
      rintro z - ⟨r, hr, rfl⟩ ⟨r', hr', h⟩
      obtain ⟨-, rfl⟩ := b_injective h
      exact huv.ne_of_mem hr hr' rfl
    · refine ⟨bo i univ, bo j univ, isOpen_bo i isOpen_univ, isOpen_bo j isOpen_univ,
        ⟨t, trivial, rfl⟩, ⟨s, trivial, rfl⟩, ?_⟩
      rintro z - ⟨r, -, rfl⟩ ⟨r', -, h⟩
      exact hij (b_injective h).1
  rcases hp with rfl | rfl | ⟨i, hi, t, rfl⟩ <;> rcases hq with rfl | rfl | ⟨j, hj, s, rfl⟩
  · exact (hpq rfl).elim
  · exact hxy
  · exact hxb j hj s
  · exact swap hxy
  · exact (hpq rfl).elim
  · exact hyb j hj s
  · exact swap (hxb i hi t)
  · exact swap (hyb i hi t)
  · exact hbb i j t s hpq

theorem t2Space_fj {A : Set ι} (hA : Aᶜ ∈ F) : T2Space (fj (F := F) A) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hpU, hqV, h⟩ :=
    exists_sep hA p.property q.property fun h ↦ hpq (Subtype.ext h)
  exact ⟨_, _, hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal, hpU, hqV,
    Set.disjoint_left.2 fun z hzU hzV ↦ h z z.property hzU hzV⟩

/-- The indices of the arcs that a set meets. -/
def arcs (K : Set (TP F)) : Set ι := {i | ∃ t, b i t ∈ K}

theorem subset_fj_arcs (K : Set (TP F)) : K ⊆ fj (arcs K) := by
  intro p hp
  cases p with
  | x => exact Or.inl rfl
  | y => exact Or.inr (Or.inl rfl)
  | b i t => exact Or.inr (Or.inr ⟨i, ⟨t, hp⟩, t, rfl⟩)

/-- If `F` contains the complements of the countable sets, a compact set meets finitely many
arcs. -/
theorem finite_arcs (hF : ∀ C : Set ι, C.Countable → Cᶜ ∈ F) {K : Set (TP F)}
    (hK : IsCompact K) : (arcs K).Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding _ hinf
  let C : Set ι := range fun n ↦ (e n : ι)
  have hCi : C.Infinite := infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  have hCK : ∀ i ∈ C, ∃ t, b i t ∈ K := by
    rintro _ ⟨n, rfl⟩
    exact (e n).property
  have : Nonempty J := ⟨⟨1 / 2, by norm_num, by norm_num⟩⟩
  choose! tt htt using hCK
  have hC : Cᶜ ∈ F := hF C (countable_range _)
  have hUx : IsOpen (ux (F := F) C fun i ↦ tt i) := isOpen_ux hC fun i ↦ (tt i).property.1
  have hUy : IsOpen (uy (F := F) C fun i ↦ tt i) := isOpen_uy hC fun i ↦ (tt i).property.2
  have hcover : K ⊆ ⋃ i : ι, (ux (F := F) C fun i ↦ tt i) ∪ (uy C fun i ↦ tt i) ∪ bo i univ := by
    intro p _
    obtain ⟨i₀, -⟩ := hCi.nonempty
    cases p with
    | x => exact mem_iUnion.2 ⟨i₀, Or.inl (Or.inl x_mem_ux)⟩
    | y => exact mem_iUnion.2 ⟨i₀, Or.inl (Or.inr y_mem_uy)⟩
    | b i t => exact mem_iUnion.2 ⟨i, Or.inr ⟨t, trivial, rfl⟩⟩
  obtain ⟨G, hG⟩ := hK.elim_finite_subcover
    (fun i : ι ↦ (ux (F := F) C fun i ↦ tt i) ∪ (uy C fun i ↦ tt i) ∪ bo i univ)
    (fun i ↦ (hUx.union hUy).union (isOpen_bo i isOpen_univ)) hcover
  · obtain ⟨j, hjC, hjG⟩ := (hCi.sdiff G.finite_toSet).nonempty
    have := hG (htt j hjC)
    simp only [mem_iUnion, exists_prop] at this
    obtain ⟨i, hiG, (h | h) | h⟩ := this
    · rcases b_mem_ux.1 h with h | h
      · exact h hjC
      · exact lt_irrefl _ h
    · rcases b_mem_uy.1 h with h | h
      · exact h hjC
      · exact lt_irrefl _ h
    · obtain ⟨rfl, -⟩ := b_mem_bo.1 h
      exact hjG hiG

/-- A space is KC when every compact set lies in a closed Hausdorff subspace. -/
theorem kcSpace_of_cover {X : Type*} [TopologicalSpace X]
    (h : ∀ K : Set X, IsCompact K → ∃ Y, IsClosed Y ∧ K ⊆ Y ∧ T2Space Y) :
    TopologyByExample.KCSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  obtain ⟨Y, hY, hKY, _⟩ := h K hK
  have hK' : IsCompact ((↑) ⁻¹' K : Set Y) := by
    rw [Topology.IsEmbedding.subtypeVal.isCompact_iff, Subtype.image_preimage_coe,
      inter_eq_right.2 hKY]
    exact hK
  have := hY.isClosedMap_subtypeVal _ hK'.isClosed
  rwa [Subtype.image_preimage_coe, inter_eq_right.2 hKY] at this

theorem kcSpace (hF : ∀ C : Set ι, C.Countable → Cᶜ ∈ F) : TopologyByExample.KCSpace (TP F) :=
  kcSpace_of_cover fun K hK ↦ ⟨fj (arcs K), isClosed_fj _, subset_fj_arcs K,
    t2Space_fj (hF _ (finite_arcs hF hK).countable)⟩

theorem kcSquare (hF : ∀ C : Set ι, C.Countable → Cᶜ ∈ F) : KCSquare (TP F) := by
  refine ⟨kcSpace_of_cover fun K hK ↦ ?_⟩
  set A := arcs (Prod.fst '' K) ∪ arcs (Prod.snd '' K)
  have hA : A.Finite := (finite_arcs hF (hK.image continuous_fst)).union
    (finite_arcs hF (hK.image continuous_snd))
  have := t2Space_fj (F := F) (hF _ hA.countable)
  exact ⟨fj A ×ˢ fj A, (isClosed_fj A).prod (isClosed_fj A), fun p hp ↦
    ⟨fj_mono subset_union_left (subset_fj_arcs _ (mem_image_of_mem _ hp)),
      fj_mono subset_union_right (subset_fj_arcs _ (mem_image_of_mem _ hp))⟩,
    (Homeomorph.Set.prod _ _).isEmbedding.t2Space⟩

/-! ### A countable dispersion set -/

/-- The end points and the rational points of the arcs. -/
def ratPts : Set (TP F) :=
  {p | p = x ∨ p = y ∨ ∃ i t, p = b i t ∧ (t : ℝ) ∈ range ((↑) : ℚ → ℝ)}

theorem countable_ratPts [Countable ι] : (ratPts : Set (TP F)).Countable := by
  have : (ratPts : Set (TP F)) ⊆ {x, y} ∪
      range fun iq : ι × ℚ ↦ br iq.1 (projIcc 0 1 zero_le_one (iq.2 : ℝ)) := by
    rintro p (rfl | rfl | ⟨i, t, rfl, q, hq⟩)
    · exact Or.inl (Or.inl rfl)
    · exact Or.inl (Or.inr rfl)
    · refine Or.inr ⟨(i, q), br_eq_b'.2 ⟨rfl, ?_⟩⟩
      simp only
      rw [hq, projIcc_of_mem _ ⟨t.property.1.le, t.property.2.le⟩]
  exact Countable.mono this (((countable_singleton _).insert _).union (countable_range _))

/-- Everything on the arcs except the part of the arc `j` from the parameter `r` on. -/
def cutL (j : ι) (r : ℝ) : Set (TP F) :=
  {p | ∃ i t, p = b i t ∧ t ∈ {w : J | i = j → (w : ℝ) < r}}

/-- The part of the arc `j` after the parameter `r`. -/
def cutR (j : ι) (r : ℝ) : Set (TP F) :=
  {p | ∃ i t, p = b i t ∧ t ∈ {w : J | i = j ∧ r < (w : ℝ)}}

theorem b_mem_cutL {i j : ι} {t : J} {r : ℝ} :
    (b i t : TP F) ∈ cutL j r ↔ (i = j → (t : ℝ) < r) :=
  b_mem_setOf (Q := fun i t ↦ i = j → (t : ℝ) < r)

theorem b_mem_cutR {i j : ι} {t : J} {r : ℝ} :
    (b i t : TP F) ∈ cutR j r ↔ i = j ∧ r < (t : ℝ) :=
  b_mem_setOf (Q := fun i t ↦ i = j ∧ r < (t : ℝ))

theorem isOpen_cutL (j : ι) (r : ℝ) : IsOpen (cutL (F := F) j r) := by
  refine isOpen_arcs _ fun i ↦ ?_
  by_cases h : i = j
  · simpa only [h, forall_const] using isOpen_lt continuous_subtypeVal (continuous_const (y := r))
  · simp only [h, IsEmpty.forall_iff, ofPred_true, isOpen_univ]

theorem isOpen_cutR (j : ι) (r : ℝ) : IsOpen (cutR (F := F) j r) := by
  refine isOpen_arcs _ fun i ↦ ?_
  by_cases h : i = j
  · simpa only [h, true_and] using isOpen_lt (continuous_const (y := r)) continuous_subtypeVal
  · simp only [h, false_and, ofPred_false, isOpen_empty]

theorem disjoint_cut (j : ι) (r : ℝ) : Disjoint (cutL (F := F) j r) (cutR j r) := by
  refine Set.disjoint_left.2 ?_
  rintro _ ⟨i, t, rfl, h⟩ h'
  obtain ⟨hij, hr⟩ := b_mem_cutR.1 h'
  exact lt_asymm (h hij) hr

theorem isTotallyDisconnected_compl_ratPts :
    IsTotallyDisconnected (ratPts : Set (TP F))ᶜ := by
  have hb : ∀ z ∈ (ratPts : Set (TP F))ᶜ, ∃ i t, z = b i t ∧
      (t : ℝ) ∉ range ((↑) : ℚ → ℝ) := by
    intro z hz
    cases z with
    | x => exact (hz (Or.inl rfl)).elim
    | y => exact (hz (Or.inr (Or.inl rfl))).elim
    | b i t => exact ⟨i, t, rfl, fun h ↦ hz (Or.inr (Or.inr ⟨i, t, rfl, h⟩))⟩
  have hcov : ∀ (j : ι) (r : ℚ), (ratPts : Set (TP F))ᶜ ⊆ cutL j r ∪ cutR j r := by
    intro j r z hz
    obtain ⟨i, t, rfl, ht⟩ := hb z hz
    by_cases hij : i = j
    · rcases lt_or_gt_of_ne (show (t : ℝ) ≠ r from fun h ↦ ht ⟨r, h.symm⟩) with h | h
      · exact Or.inl (b_mem_cutL.2 fun _ ↦ h)
      · exact Or.inr (b_mem_cutR.2 ⟨hij, h⟩)
    · exact Or.inl (b_mem_cutL.2 fun h ↦ (hij h).elim)
  have key : ∀ p ∈ (ratPts : Set (TP F))ᶜ, ∀ q ∈ (ratPts : Set (TP F))ᶜ, p ≠ q →
      ∃ u v : Set (TP F), IsOpen u ∧ IsOpen v ∧ (ratPts : Set (TP F))ᶜ ⊆ u ∪ v ∧ p ∈ u ∧
        q ∈ v ∧ Disjoint u v := by
    intro p hp q hq hpq
    obtain ⟨i, t, rfl, -⟩ := hb p hp
    obtain ⟨j, s, rfl, -⟩ := hb q hq
    by_cases hij : i = j
    · subst hij
      have hts : (t : ℝ) ≠ s := fun h ↦ hpq (by rw [Subtype.ext h])
      rcases lt_or_gt_of_ne hts with h | h
      · obtain ⟨r, hr₁, hr₂⟩ := exists_rat_btwn h
        exact ⟨cutL i r, cutR i r, isOpen_cutL i r, isOpen_cutR i r, hcov i r,
          b_mem_cutL.2 fun _ ↦ hr₁, b_mem_cutR.2 ⟨rfl, hr₂⟩, disjoint_cut i r⟩
      · obtain ⟨r, hr₁, hr₂⟩ := exists_rat_btwn h
        exact ⟨cutR i r, cutL i r, isOpen_cutR i r, isOpen_cutL i r,
          union_comm (cutL (F := F) i r) _ ▸ hcov i r,
          b_mem_cutR.2 ⟨rfl, hr₂⟩, b_mem_cutL.2 fun _ ↦ hr₁, (disjoint_cut i r).symm⟩
    · obtain ⟨r, -, hr₂⟩ := exists_rat_btwn s.property.1
      exact ⟨cutL j r, cutR j r, isOpen_cutL j r, isOpen_cutR j r, hcov j r,
        b_mem_cutL.2 fun h ↦ (hij h).elim, b_mem_cutR.2 ⟨rfl, hr₂⟩, disjoint_cut j r⟩
  intro s hs hpre p hp q hq
  by_contra hpq
  obtain ⟨u, v, hu, hv, hcov', hpu, hqv, huv⟩ := key p (hs hp) q (hs hq) hpq
  obtain ⟨z, -, hzu, hzv⟩ := hpre u v hu hv (hs.trans hcov') ⟨p, hp, hpu⟩ ⟨q, hq, hqv⟩
  exact huv.ne_of_mem hzu hzv rfl

theorem hasCountableDispersionSet [Countable ι] : HasCountableDispersionSet (TP F) :=
  ⟨⟨ratPts, countable_ratPts, isTotallyDisconnected_compl_ratPts⟩⟩

/-! ### Failure of sequentiality over a free ultrafilter -/

/-- The midpoint of the arcs. -/
noncomputable def mid : J := ⟨1 / 2, by norm_num, by norm_num⟩

/-- A sequence of midpoints converging to an end point has indices converging to `F`. -/
theorem tendsto_of_tendsto_end {k : ℕ → ι} {p : TP F} (hp : p = x ∨ p = y)
    (h : Tendsto (fun n ↦ (b (k n) mid : TP F)) atTop (𝓝 p)) : Tendsto k atTop F := by
  rw [tendsto_def]
  intro A hA
  rcases hp with rfl | rfl
  · have hU : IsOpen (ux (F := F) Aᶜ fun _ ↦ 1 / 2) :=
      isOpen_ux (by rwa [compl_compl]) fun _ ↦ by norm_num
    filter_upwards [h (hU.mem_nhds x_mem_ux)] with n hn
    rcases b_mem_ux.1 hn with h | h
    · simpa only [mem_preimage, mem_compl_iff, not_not] using h
    · exact absurd h (lt_irrefl _)
  · have hU : IsOpen (uy (F := F) Aᶜ fun _ ↦ 1 / 2) :=
      isOpen_uy (by rwa [compl_compl]) fun _ ↦ by norm_num
    filter_upwards [h (hU.mem_nhds y_mem_uy)] with n hn
    rcases b_mem_uy.1 hn with h | h
    · simpa only [mem_preimage, mem_compl_iff, not_not] using h
    · exact absurd h (lt_irrefl _)

end TP

/-- No sequence of natural numbers converges to a free ultrafilter. -/
theorem not_tendsto_hyperfilter (k : ℕ → ℕ) : ¬Tendsto k atTop (hyperfilter ℕ : Filter ℕ) := by
  intro hk
  have _ : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  have _ := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  have h := (Ultrafilter.tendsto_pure_self (hyperfilter ℕ)).comp hk
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ h).exists
  have hmem : ({k n} : Set ℕ) ∈ hyperfilter ℕ := by
    rw [← hn]
    exact Ultrafilter.mem_pure.2 (mem_singleton _)
  exact notMem_hyperfilter_of_finite (finite_singleton _) hmem

open TP in
/-- Over a free ultrafilter on `ℕ`, the midpoints of the arcs form a sequentially closed set
whose closure contains `x`. -/
theorem not_sequentialSpace : ¬SequentialSpace (TP (hyperfilter ℕ : Filter ℕ)) := by
  intro _
  let E : Set (TP (hyperfilter ℕ : Filter ℕ)) := range fun n ↦ b n mid
  have hxE : x ∈ closure E := by
    rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨i, hi⟩ := Filter.nonempty_of_mem (hU.2.1 hxU).2
    exact ⟨b i mid, hi mid le_rfl, i, rfl⟩
  have hE : IsSeqClosed E := by
    intro u p hu hup
    choose k hk using hu
    have hu' : u = fun n ↦ b (k n) mid := funext fun n ↦ (hk n).symm
    rw [hu'] at hup
    cases p with
    | x => exact (not_tendsto_hyperfilter k (tendsto_of_tendsto_end (Or.inl rfl) hup)).elim
    | y => exact (not_tendsto_hyperfilter k (tendsto_of_tendsto_end (Or.inr rfl) hup)).elim
    | b j t =>
      by_cases ht : t = mid
      · exact ⟨j, by rw [ht]⟩
      · exfalso
        have hN : IsOpen (bo (F := (hyperfilter ℕ : Filter ℕ)) j {w | w ≠ mid}) :=
          isOpen_bo j isOpen_ne
        obtain ⟨n, hn⟩ := (hup.eventually (hN.mem_nhds ⟨t, ht, rfl⟩)).exists
        have hn' : b (k n) mid ∈ bo j {w | w ≠ mid} := hn
        exact absurd rfl (b_mem_bo.1 hn').2
  obtain ⟨n, hn⟩ := hE.isClosed.closure_subset hxE
  cases hn

theorem cocountable_compl_mem (C : Set ℝ) (hC : C.Countable) : Cᶜ ∈ (cocountable : Filter ℝ) :=
  mem_cocountable.2 (by rwa [compl_compl])

theorem cocountable_neBot : (cocountable : Filter ℝ).NeBot := by
  refine ⟨fun h ↦ Cardinal.not_countable_real ?_⟩
  have h' : (∅ : Set ℝ) ∈ (cocountable : Filter ℝ) := h.symm ▸ mem_bot
  simpa only [compl_empty] using mem_cocountable.1 h'

end TopologyByExample.ThetaSpace
