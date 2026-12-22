/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Squarefree
public import Mathlib.NumberTheory.Real.Irrational
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SparseTwin005

/-!
# `TopologyByExample.Spaces.SparseTwin008`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ArithmeticProgression
section _Consolidated_001

/-!
# Arithmetic progression topologies on the positive integers

The Golomb space and the Kirch space are the positive integers with a topology whose basic open
sets are arithmetic progressions `{y | y ≡ b [MOD a]}` with `a` coprime to `b`, where the
modulus `a` ranges over all positive integers (Golomb) or over the squarefree ones (Kirch). In
this file we treat both at once: a `ModulusSet` is a set of positive moduli containing `1` and
every prime and closed under least common multiples, and `ArithProgSpace M` is the positive
integers with the topology in which a set is open when each of its points `x` lies in it
together with a progression `{y | y ≡ x [MOD a]}`, with `a ∈ M` coprime to `x`.

## Main definitions

* `TopologyByExample.ModulusSet`: an admissible set of moduli.
* `TopologyByExample.ArithProgSpace`: the positive integers with the topology of `M`.
* `TopologyByExample.ArithProgSpace.prog`: the progression `{y | y ≡ x [MOD a]}`.

## Main statements

* `TopologyByExample.ArithProgSpace.hasBasis_nhds`: the progressions `prog a x` with `a ∈ M`
  coprime to `x` form a neighbourhood base at `x`.
* Instances: `Countable`, `SecondCountableTopology`, `T2Space` (two points are separated by
  their residues modulo a prime larger than both).
* `TopologyByExample.ArithProgSpace.mem_closure_prog_of_dvd`: the closure of a basic progression
  of modulus `a` contains every multiple of `a`.
* `TopologyByExample.ArithProgSpace.closure_inter_closure_nonempty`: the closures of any two
  nonempty open sets meet; so the space is preconnected and not Urysohn.
* `TopologyByExample.ArithProgSpace.not_hasIsolatedPoint`: no point is isolated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- An admissible set of moduli for an arithmetic progression topology on the positive integers:
positive, containing `1` and every prime, and closed under least common multiples. -/
structure ModulusSet where
  /-- The admissible moduli. -/
  Mem : ℕ → Prop
  /-- Admissible moduli are positive. -/
  pos : ∀ {a}, Mem a → 0 < a
  /-- `1` is admissible. -/
  one_mem : Mem 1
  /-- The least common multiple of two admissible moduli is admissible. -/
  lcm_mem : ∀ {a b}, Mem a → Mem b → Mem (Nat.lcm a b)
  /-- Every prime is admissible. -/
  prime_mem : ∀ {p}, p.Prime → Mem p

/-! ### Arithmetic facts -/

/-- A solution of two congruences, positive, when the residues agree modulo the gcd of the
moduli. -/
theorem exists_pos_modEq_modEq {c a u v : ℕ} (hc : 0 < c) (ha : 0 < a)
    (h : u ≡ v [MOD Nat.gcd c a]) : ∃ z, 0 < z ∧ z ≡ u [MOD c] ∧ z ≡ v [MOD a] := by
  obtain ⟨k, hk1, hk2⟩ := Nat.chineseRemainder' h
  refine ⟨k + c * a, by positivity, ?_, ?_⟩
  · exact (show k + c * a ≡ k [MOD c] by simp [Nat.ModEq, Nat.add_mul_mod_self_left]).trans hk1
  · exact (show k + c * a ≡ k [MOD a] by simp [Nat.ModEq, Nat.add_mul_mod_self_right]).trans hk2

/-- Two numbers congruent modulo `a` are coprime to `a` together. -/
theorem coprime_iff_of_modEq {a x y : ℕ} (h : y ≡ x [MOD a]) :
    Nat.Coprime a y ↔ Nat.Coprime a x := by
  simp only [Nat.Coprime, Nat.gcd_comm a, h.gcd_eq]

/-- The positive integers with an arithmetic progression topology. The topology is given by the
instance below; the type is a copy of `ℕ+`, so as not to inherit its discrete topology. -/
def ArithProgSpace (_M : ModulusSet) : Type := ℕ+

namespace ArithProgSpace

variable {M : ModulusSet}

/-- The positive integer underlying a point. -/
def val (x : ArithProgSpace M) : ℕ := PNat.val x

/-- The point given by a positive integer. -/
def mk (n : ℕ) (hn : 0 < n) : ArithProgSpace M := (⟨n, hn⟩ : ℕ+)

@[simp] theorem val_mk (n : ℕ) (hn : 0 < n) : (mk n hn : ArithProgSpace M).val = n := rfl

theorem val_pos (x : ArithProgSpace M) : 0 < x.val := PNat.pos x

theorem val_injective : Function.Injective (val : ArithProgSpace M → ℕ) := PNat.coe_injective

@[simp] theorem val_inj {x y : ArithProgSpace M} : x.val = y.val ↔ x = y := val_injective.eq_iff

/-- The space is countable. -/
instance : Countable (ArithProgSpace M) := inferInstanceAs (Countable ℕ+)

/-- The space is nonempty. -/
instance : Nonempty (ArithProgSpace M) := ⟨mk 1 one_pos⟩

/-- The arithmetic progression of the points congruent to `x` modulo `a`. -/
def prog (a : ℕ) (x : ArithProgSpace M) : Set (ArithProgSpace M) := {y | y.val ≡ x.val [MOD a]}

@[simp] theorem mem_prog {a : ℕ} {x y : ArithProgSpace M} : y ∈ prog a x ↔ y.val ≡ x.val [MOD a] :=
  Iff.rfl

theorem mem_prog_self (a : ℕ) (x : ArithProgSpace M) : x ∈ prog a x := Nat.ModEq.refl _

theorem prog_eq_of_mem {a : ℕ} {x y : ArithProgSpace M} (h : y ∈ prog a x) : prog a y = prog a x :=
  ext fun _ ↦ ⟨fun hz ↦ Nat.ModEq.trans hz h, fun hz ↦ Nat.ModEq.trans hz h.symm⟩

theorem prog_subset_prog {a c : ℕ} (h : a ∣ c) (x : ArithProgSpace M) : prog c x ⊆ prog a x :=
  fun _ hy ↦ Nat.ModEq.of_dvd h hy

theorem prog_lcm (a c : ℕ) (x : ArithProgSpace M) : prog (Nat.lcm a c) x = prog a x ∩ prog c x :=
  ext fun _ ↦ Nat.modEq_and_modEq_iff_modEq_lcm.symm

theorem coprime_of_mem_prog {a : ℕ} {x y : ArithProgSpace M} (h : y ∈ prog a x)
    (hx : Nat.Coprime a x.val) : Nat.Coprime a y.val :=
  (coprime_iff_of_modEq h).2 hx

/-- A set is open if each of its points `x` lies in it together with a progression modulo some
admissible `a` coprime to `x`. -/
instance instTopologicalSpace : TopologicalSpace (ArithProgSpace M) where
  IsOpen U := ∀ x ∈ U, ∃ a, M.Mem a ∧ Nat.Coprime a x.val ∧ prog a x ⊆ U
  isOpen_univ x _ := ⟨1, M.one_mem, Nat.coprime_one_left _, subset_univ _⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨a, ha, hax, has⟩ := hs x hx.1
    obtain ⟨c, hc, hcx, hct⟩ := ht x hx.2
    refine ⟨Nat.lcm a c, M.lcm_mem ha hc,
      Nat.Coprime.coprime_dvd_left (Nat.lcm_dvd_mul a c) (Nat.Coprime.mul_left hax hcx), ?_⟩
    rw [prog_lcm]
    exact inter_subset_inter has hct
  isOpen_sUnion S hS x := by
    rintro ⟨t, ht, hx⟩
    obtain ⟨a, ha, hax, hat⟩ := hS t ht x hx
    exact ⟨a, ha, hax, hat.trans (subset_sUnion_of_mem ht)⟩

theorem isOpen_iff {U : Set (ArithProgSpace M)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ a, M.Mem a ∧ Nat.Coprime a x.val ∧ prog a x ⊆ U :=
  Iff.rfl

/-- A basic progression is open. -/
theorem isOpen_prog {a : ℕ} (ha : M.Mem a) {x : ArithProgSpace M} (hx : Nat.Coprime a x.val) :
    IsOpen (prog a x) := fun _ hy ↦
  ⟨a, ha, coprime_of_mem_prog hy hx, (prog_eq_of_mem hy).subset⟩

/-- The basic progressions through `x` form a neighbourhood base at `x`. -/
theorem hasBasis_nhds (x : ArithProgSpace M) :
    (𝓝 x).HasBasis (fun a ↦ M.Mem a ∧ Nat.Coprime a x.val) (prog · x) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨a, ⟨ha, hax⟩, hat⟩ ↦
    mem_of_superset ((isOpen_prog ha hax).mem_nhds (mem_prog_self a x)) hat⟩⟩
  obtain ⟨U, hUt, hU, hxU⟩ := mem_nhds_iff.1 ht
  obtain ⟨a, ha, hax, haU⟩ := hU x hxU
  exact ⟨a, ⟨ha, hax⟩, haU.trans hUt⟩

/-- The space is first countable. -/
instance : FirstCountableTopology (ArithProgSpace M) :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

/-- The space is second countable. -/
instance : SecondCountableTopology (ArithProgSpace M) := inferInstance

/-- Two distinct points lie in disjoint progressions modulo a prime larger than both. -/
instance : T2Space (ArithProgSpace M) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpp⟩ := Nat.exists_infinite_primes (x.val + y.val + 1)
  have hxp : x.val < p := by have := y.val_pos; omega
  have hyp : y.val < p := by have := x.val_pos; omega
  have hcop : ∀ z : ArithProgSpace M, z.val < p → Nat.Coprime p z.val := fun z hz ↦
    (Nat.Prime.coprime_iff_not_dvd hpp).2 fun hd ↦
      absurd (Nat.le_of_dvd z.val_pos hd) (not_le.2 hz)
  refine ⟨prog p x, prog p y, isOpen_prog (M.prime_mem hpp) (hcop x hxp),
    isOpen_prog (M.prime_mem hpp) (hcop y hyp), mem_prog_self _ _, mem_prog_self _ _, ?_⟩
  refine disjoint_left.2 fun z hzx hzy ↦ hxy ?_
  have h : x.val ≡ y.val [MOD p] := (Nat.ModEq.symm hzx).trans hzy
  rw [← val_inj]
  simpa only [val_inj, Nat.ModEq, Nat.mod_eq_of_lt hxp, Nat.mod_eq_of_lt hyp] using h

/-! ### Closures of progressions -/

/-- The closure of a basic progression of modulus `a` contains every multiple of `a`. -/
theorem mem_closure_prog_of_dvd {a : ℕ} (ha : 0 < a) (b : ArithProgSpace M)
    {x : ArithProgSpace M} (hx : a ∣ x.val) : x ∈ closure (prog a b) := by
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds x)).2 fun c ⟨hc, hcx⟩ ↦ ?_
  have hca : Nat.Coprime c a := Nat.Coprime.coprime_dvd_right hx hcx
  obtain ⟨z, hz, hzc, hza⟩ := exists_pos_modEq_modEq (u := x.val) (v := b.val) (M.pos hc) ha
    (by rw [hca.gcd_eq_one]; exact Nat.modEq_one)
  exact ⟨mk z hz, hzc, hza⟩

/-- The closures of any two nonempty open sets meet: both contain a common multiple of the
moduli of basic progressions inside them. -/
theorem closure_inter_closure_nonempty (U V : Set (ArithProgSpace M)) (hU : IsOpen U)
    (hV : IsOpen V) (hU' : U.Nonempty) (hV' : V.Nonempty) : (closure U ∩ closure V).Nonempty := by
  obtain ⟨x, hx⟩ := hU'
  obtain ⟨y, hy⟩ := hV'
  obtain ⟨a, ha, -, haU⟩ := hU x hx
  obtain ⟨c, hc, -, hcV⟩ := hV y hy
  have hpos : 0 < a * c := Nat.mul_pos (M.pos ha) (M.pos hc)
  exact ⟨mk (a * c) hpos,
    closure_mono haU (mem_closure_prog_of_dvd (M.pos ha) x (by simp)),
    closure_mono hcV (mem_closure_prog_of_dvd (M.pos hc) y (by simp))⟩

/-- The space is preconnected. -/
instance : PreconnectedSpace (ArithProgSpace M) :=
  (preconnectedSpace_and_not_t25_of_closure_inter_closure closure_inter_closure_nonempty).1

/-- The space is not Urysohn: `1` and `2` have no neighbourhoods with disjoint closures. -/
theorem not_t25Space : ¬T25Space (ArithProgSpace M) := fun h ↦ by
  have := (preconnectedSpace_and_not_t25_of_closure_inter_closure
    (closure_inter_closure_nonempty (M := M))).2.2 h
  have h12 := Subsingleton.elim (mk 1 one_pos : ArithProgSpace M) (mk 2 two_pos)
  simpa only [val_mk, OfNat.one_ne_ofNat] using congrArg val h12

/-- Every progression through `x` with a positive modulus contains a point other than `x`. -/
theorem exists_ne_mem_prog {a : ℕ} (ha : 0 < a) (x : ArithProgSpace M) :
    ∃ y ∈ prog a x, y ≠ x := by
  refine ⟨mk (x.val + a) (by have := x.val_pos; omega), ?_, fun h ↦ ?_⟩
  · simp only [mem_prog, Nat.ModEq, val_mk, Nat.add_mod_right]
  · have := congrArg val h
    simp only [val_mk, Nat.add_eq_left] at this
    omega

/-- No point is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint (ArithProgSpace M) := by
  rintro ⟨x, hx⟩
  obtain ⟨a, ha, -, hax⟩ := hx x rfl
  obtain ⟨y, hy, hyx⟩ := exists_ne_mem_prog (M.pos ha) x
  exact hyx (hax hy)

end ArithProgSpace

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.IrrationalSlope
section _Consolidated_002

/-!
# The irrational slope topology

Bing's countable connected Hausdorff space. Its points are the rational points `(x, y)` of the
closed upper half-plane, `y ≥ 0`. Fix the irrational slope `θ = √3`. Each point `p = (x, y)` has
two *projections* on the horizontal axis, the points `x - y / θ` and `x + y / θ` where the lines
through `p` of slopes `θ` and `-θ` meet the axis (both are `x` when `y = 0`). A basic
neighbourhood of `p` consists of `p` together with the rational points of the axis within `ε` of
one of its projections.

## Main definitions

* `TopologyByExample.slope`: the slope `θ = √3`.
* `TopologyByExample.IrrationalSlope`: the space.
* `TopologyByExample.IrrationalSlope.proj`: the two projections of a point.
* `TopologyByExample.IrrationalSlope.nhd`: the basic neighbourhoods.

## Main statements

* `TopologyByExample.IrrationalSlope.hasBasis_nhds`: the basic neighbourhoods form a
  neighbourhood base.
* Instances: `Countable`, `SecondCountableTopology`, `T2Space` (distinct points have distinct
  projections, since `θ` is irrational), `PreconnectedSpace`.
* `TopologyByExample.IrrationalSlope.closure_inter_closure_nonempty`: the closures of any two
  nonempty open sets meet.
* `TopologyByExample.IrrationalSlope.not_t25Space`: the space is not Urysohn.
* `TopologyByExample.IrrationalSlope.not_locallyConnectedSpace`,
  `TopologyByExample.IrrationalSlope.not_semiregularSpace`: the space is neither locally connected
  nor semiregular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The slope of the irrational slope topology, `θ = √3`. -/
noncomputable def slope : ℝ := √3

theorem slope_pos : 0 < slope := Real.sqrt_pos.2 (by norm_num)

theorem irrational_slope : Irrational slope := by
  simpa only [slope, Nat.cast_ofNat] using Nat.prime_three.irrational_sqrt

/-- If `a = b / θ` for rationals `a` and `b`, then `a = b = 0`. -/
theorem eq_zero_of_eq_div_slope {a b : ℚ} (h : (a : ℝ) = b / slope) : a = 0 ∧ b = 0 := by
  have hs := slope_pos.ne'
  by_cases hb : b = 0
  · subst hb
    simpa only [and_true, Rat.cast_zero, zero_div, Rat.cast_eq_zero] using h
  · have ha : a ≠ 0 := by
      rintro rfl
      have h' : (b : ℝ) = 0 ∨ slope = 0 := by simpa only [Rat.cast_eq_zero, Rat.cast_zero,
          div_eq_zero_iff] using h.symm
      rcases h' with h' | h'
      · exact hb (by exact_mod_cast h')
      · exact hs h'
    exfalso
    refine irrational_slope ⟨b / a, ?_⟩
    push_cast
    rw [h]
    field_simp

/-- The points of the irrational slope topology: the rational points of the closed upper
half-plane. -/
def IrrationalSlope : Type := {p : ℚ × ℚ // 0 ≤ p.2}

namespace IrrationalSlope

/-- The first coordinate. -/
def x (p : IrrationalSlope) : ℚ := p.val.1

/-- The second coordinate. -/
def y (p : IrrationalSlope) : ℚ := p.val.2

theorem y_nonneg (p : IrrationalSlope) : 0 ≤ p.y := p.property

/-- The point with coordinates `a` and `b ≥ 0`. -/
def mk (a b : ℚ) (hb : 0 ≤ b) : IrrationalSlope := ⟨(a, b), hb⟩

@[simp] theorem x_mk (a b : ℚ) (hb : 0 ≤ b) : (mk a b hb).x = a := rfl

@[simp] theorem y_mk (a b : ℚ) (hb : 0 ≤ b) : (mk a b hb).y = b := rfl

theorem ext {p q : IrrationalSlope} (hx : p.x = q.x) (hy : p.y = q.y) : p = q :=
  Subtype.ext (Prod.ext hx hy)

/-- The space is countable. -/
instance : Countable IrrationalSlope := inferInstanceAs (Countable {p : ℚ × ℚ // 0 ≤ p.2})

/-- The point `(0, 1)`. -/
def top : IrrationalSlope := mk 0 1 zero_le_one

/-- The space is nonempty. -/
instance : Nonempty IrrationalSlope := ⟨top⟩

/-- The two projections of a point on the axis: `x - y / θ` (for `false`) and `x + y / θ` (for
`true`). -/
noncomputable def proj (p : IrrationalSlope) : Bool → ℝ
  | false => p.x - p.y / slope
  | true => p.x + p.y / slope

theorem proj_of_y_eq_zero {p : IrrationalSlope} (hp : p.y = 0) (i : Bool) : p.proj i = p.x := by
  cases i <;> simp [proj, hp]

theorem proj_false_le_proj_true (p : IrrationalSlope) : p.proj false ≤ p.proj true := by
  have := div_nonneg (Rat.cast_nonneg.2 p.y_nonneg) slope_pos.le
  simp only [proj]
  linarith

/-- Distinct points have distinct projections: if a projection of `p` equals one of `q`, then
`p = q`. -/
theorem eq_of_proj_eq {p q : IrrationalSlope} {i j : Bool} (h : p.proj i = q.proj j) : p = q := by
  have hp := p.y_nonneg
  have hq := q.y_nonneg
  cases i <;> cases j <;> simp only [proj] at h
  · obtain ⟨h1, h2⟩ := eq_zero_of_eq_div_slope (a := p.x - q.x) (b := p.y - q.y)
      (by push_cast; rw [sub_div]; linarith)
    exact ext (by linarith) (by linarith)
  · obtain ⟨h1, h2⟩ := eq_zero_of_eq_div_slope (a := p.x - q.x) (b := p.y + q.y)
      (by push_cast; rw [add_div]; linarith)
    exact ext (by linarith) (by linarith)
  · obtain ⟨h1, h2⟩ := eq_zero_of_eq_div_slope (a := q.x - p.x) (b := p.y + q.y)
      (by push_cast; rw [add_div]; linarith)
    exact ext (by linarith) (by linarith)
  · obtain ⟨h1, h2⟩ := eq_zero_of_eq_div_slope (a := q.x - p.x) (b := p.y - q.y)
      (by push_cast; rw [sub_div]; linarith)
    exact ext (by linarith) (by linarith)

/-- The basic neighbourhood of `p` of radius `ε`: the point `p` together with the points of the
axis within `ε` of a projection of `p`. -/
def nhd (p : IrrationalSlope) (ε : ℝ) : Set IrrationalSlope :=
  {q | q = p ∨ q.y = 0 ∧ ∃ i, |(q.x : ℝ) - p.proj i| < ε}

theorem mem_nhd_self (p : IrrationalSlope) (ε : ℝ) : p ∈ nhd p ε := Or.inl rfl

theorem nhd_mono {p : IrrationalSlope} {ε δ : ℝ} (h : ε ≤ δ) : nhd p ε ⊆ nhd p δ := by
  rintro q (rfl | ⟨hq, i, hi⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨hq, i, hi.trans_le h⟩

/-- An axis point within `ε` of a projection of `p` lies in `nhd p ε`. -/
theorem mem_nhd_of_y_eq_zero {p q : IrrationalSlope} {ε : ℝ} (hq : q.y = 0) {i : Bool}
    (h : |(q.x : ℝ) - p.proj i| < ε) : q ∈ nhd p ε :=
  Or.inr ⟨hq, i, h⟩

/-- A set is open if it contains a basic neighbourhood of each of its points. -/
instance instTopologicalSpace : TopologicalSpace IrrationalSlope where
  IsOpen U := ∀ p ∈ U, ∃ ε > 0, nhd p ε ⊆ U
  isOpen_univ p _ := ⟨1, one_pos, subset_univ _⟩
  isOpen_inter s t hs ht p hp := by
    obtain ⟨ε, hε, hεs⟩ := hs p hp.1
    obtain ⟨δ, hδ, hδt⟩ := ht p hp.2
    exact ⟨min ε δ, lt_min hε hδ, fun q hq ↦
      ⟨hεs (nhd_mono (min_le_left _ _) hq), hδt (nhd_mono (min_le_right _ _) hq)⟩⟩
  isOpen_sUnion S hS p := by
    rintro ⟨t, ht, hp⟩
    obtain ⟨ε, hε, hεt⟩ := hS t ht p hp
    exact ⟨ε, hε, hεt.trans (subset_sUnion_of_mem ht)⟩

theorem isOpen_iff {U : Set IrrationalSlope} : IsOpen U ↔ ∀ p ∈ U, ∃ ε > 0, nhd p ε ⊆ U :=
  Iff.rfl

/-- For an axis point `q`, `nhd q δ` is the set of axis points within `δ` of `q`. -/
theorem nhd_of_y_eq_zero {q : IrrationalSlope} (hq : q.y = 0) (δ : ℝ) (hδ : 0 < δ) :
    nhd q δ = {r | r.y = 0 ∧ |(r.x : ℝ) - q.x| < δ} := by
  ext r
  simp only [nhd, mem_ofPred_eq, proj_of_y_eq_zero hq, exists_const]
  constructor
  · rintro (rfl | h)
    · exact ⟨hq, by simpa using hδ⟩
    · exact h
  · exact Or.inr

/-- The basic neighbourhoods are open. -/
theorem isOpen_nhd (p : IrrationalSlope) {ε : ℝ} (hε : 0 < ε) : IsOpen (nhd p ε) := by
  rintro q (rfl | ⟨hq, i, hi⟩)
  · exact ⟨ε, hε, subset_rfl⟩
  · refine ⟨ε - |(q.x : ℝ) - q.proj i - (p.proj i - q.proj i)|, ?_, ?_⟩
    · rw [proj_of_y_eq_zero hq]; simpa only [sub_self, zero_sub, neg_sub, gt_iff_lt,
        sub_pos] using hi
    · rw [nhd_of_y_eq_zero hq _ (by rw [proj_of_y_eq_zero hq]; simpa using hi)]
      rintro r ⟨hr, hrq⟩
      refine mem_nhd_of_y_eq_zero hr (i := i) ?_
      rw [proj_of_y_eq_zero hq] at hrq
      simp only [sub_sub_sub_cancel_right] at hrq
      calc |(r.x : ℝ) - p.proj i| ≤ |(r.x : ℝ) - q.x| + |(q.x : ℝ) - p.proj i| :=
            abs_sub_le _ _ _
        _ < ε := by linarith

/-- The basic neighbourhoods of `p` form a neighbourhood base at `p`. -/
theorem hasBasis_nhds (p : IrrationalSlope) : (𝓝 p).HasBasis (fun ε : ℝ ↦ 0 < ε) (nhd p) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨ε, hε, hεt⟩ ↦
    mem_of_superset ((isOpen_nhd p hε).mem_nhds (mem_nhd_self p ε)) hεt⟩⟩
  obtain ⟨U, hUt, hU, hpU⟩ := mem_nhds_iff.1 ht
  obtain ⟨ε, hε, hεU⟩ := hU p hpU
  exact ⟨ε, hε, hεU.trans hUt⟩

/-- The space is first countable. -/
instance : FirstCountableTopology IrrationalSlope := by
  refine ⟨fun p ↦ ?_⟩
  have h : (𝓝 p).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ nhd p (1 / ((n : ℝ) + 1))) :=
    (hasBasis_nhds p).to_hasBasis (fun ε hε ↦ by
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        exact ⟨n, trivial, nhd_mono hn.le⟩)
      fun n _ ↦ ⟨1 / ((n : ℝ) + 1), Nat.one_div_pos_of_nat, subset_rfl⟩
  exact h.isCountablyGenerated

/-- The space is second countable. -/
instance : SecondCountableTopology IrrationalSlope := inferInstance

/-- Distinct points have disjoint basic neighbourhoods: those of radius half the least distance
between a projection of one and a projection of the other. -/
instance : T2Space IrrationalSlope := by
  refine ⟨fun p q hpq ↦ ?_⟩
  have hpos : ∀ i j, 0 < |p.proj i - q.proj j| := fun i j ↦
    abs_pos.2 (sub_ne_zero.2 fun h ↦ hpq (eq_of_proj_eq h))
  set D := min (min |p.proj false - q.proj false| |p.proj false - q.proj true|)
    (min |p.proj true - q.proj false| |p.proj true - q.proj true|)
  have hD : 0 < D := lt_min (lt_min (hpos _ _) (hpos _ _)) (lt_min (hpos _ _) (hpos _ _))
  have hle : ∀ i j, D ≤ |p.proj i - q.proj j| := by
    intro i j
    cases i <;> cases j
    · exact (min_le_left _ _).trans (min_le_left _ _)
    · exact (min_le_left _ _).trans (min_le_right _ _)
    · exact (min_le_right _ _).trans (min_le_left _ _)
    · exact (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨nhd p (D / 2), nhd q (D / 2), isOpen_nhd p (by positivity),
    isOpen_nhd q (by positivity), mem_nhd_self _ _, mem_nhd_self _ _, ?_⟩
  refine disjoint_left.2 fun r hrp hrq ↦ ?_
  -- In each case some projection of `p` is within `D` of some projection of `q`.
  obtain ⟨i, j, hij⟩ : ∃ i j, |p.proj i - q.proj j| < D := by
    rcases hrp with rfl | ⟨hr, i, hi⟩ <;> rcases hrq with h | ⟨hr', j, hj⟩
    · exact absurd h hpq
    · refine ⟨false, j, ?_⟩
      rw [proj_of_y_eq_zero hr']
      linarith
    · subst h
      refine ⟨i, false, ?_⟩
      rw [proj_of_y_eq_zero hr, abs_sub_comm]
      linarith
    · refine ⟨i, j, ?_⟩
      calc |p.proj i - q.proj j| ≤ |p.proj i - r.x| + |(r.x : ℝ) - q.proj j| := abs_sub_le _ _ _
        _ < D := by rw [abs_sub_comm] at hi; linarith
  exact (hle i j).not_gt hij

/-! ### Closures -/

/-- A point one of whose projections is within `ε` of a projection of `p` lies in the closure of
`nhd p ε`. -/
theorem mem_closure_nhd {p q : IrrationalSlope} {ε : ℝ} {i j : Bool}
    (h : |q.proj j - p.proj i| < ε) : q ∈ closure (nhd p ε) := by
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds q)).2 fun δ hδ ↦ ?_
  have hlo : max (q.proj j - δ) (p.proj i - ε) < min (q.proj j + δ) (p.proj i + ε) := by
    rw [abs_lt] at h
    refine max_lt (lt_min ?_ ?_) (lt_min ?_ ?_) <;> linarith
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlo
  refine ⟨mk r 0 le_rfl, mem_nhd_of_y_eq_zero rfl (i := j) ?_,
    mem_nhd_of_y_eq_zero rfl (i := i) ?_⟩
  · rw [abs_lt]; simp only [x_mk]
    constructor <;> linarith [le_max_left (q.proj j - δ) (p.proj i - ε),
      min_le_left (q.proj j + δ) (p.proj i + ε)]
  · rw [abs_lt]; simp only [x_mk]
    constructor <;> linarith [le_max_right (q.proj j - δ) (p.proj i - ε),
      min_le_right (q.proj j + δ) (p.proj i + ε)]

/-- For reals `α ≤ β` and `η > 0` there is a point whose projections are within `η` of `α` and
`β`. -/
theorem exists_proj_near {α β η : ℝ} (hαβ : α ≤ β) (hη : 0 < η) :
    ∃ q : IrrationalSlope, |q.proj false - α| < η ∧ |q.proj true - β| < η := by
  have hs := slope_pos
  obtain ⟨v, hv1, hv2⟩ := exists_rat_btwn
    (show slope * (β - α) / 2 < slope * (β - α) / 2 + slope * η / 2 by
      have : 0 < slope * η / 2 := by positivity
      linarith)
  obtain ⟨u, hu1, hu2⟩ := exists_rat_btwn
    (show (α + β) / 2 - η / 2 < (α + β) / 2 + η / 2 by linarith)
  have hv0 : (0 : ℝ) ≤ v := le_of_lt (lt_of_le_of_lt (by
    have : 0 ≤ β - α := by linarith
    positivity) hv1)
  refine ⟨mk u v (by exact_mod_cast hv0), ?_, ?_⟩
  · -- `v / θ` is within `η / 2` of `(β - α) / 2`.
    have h1 : (β - α) / 2 < v / slope := by
      rw [lt_div_iff₀ hs]; linarith
    have h2 : (v : ℝ) / slope < (β - α) / 2 + η / 2 := by
      rw [div_lt_iff₀ hs]; linarith
    simp only [proj, x_mk, y_mk]
    rw [abs_lt]; constructor <;> linarith
  · have h1 : (β - α) / 2 < v / slope := by
      rw [lt_div_iff₀ hs]; linarith
    have h2 : (v : ℝ) / slope < (β - α) / 2 + η / 2 := by
      rw [div_lt_iff₀ hs]; linarith
    simp only [proj, x_mk, y_mk]
    rw [abs_lt]; constructor <;> linarith

/-- The closures of any two nonempty open sets meet. -/
theorem closure_inter_closure_nonempty (U V : Set IrrationalSlope) (hU : IsOpen U)
    (hV : IsOpen V) (hU' : U.Nonempty) (hV' : V.Nonempty) : (closure U ∩ closure V).Nonempty := by
  obtain ⟨p, hp⟩ := hU'
  obtain ⟨p', hp'⟩ := hV'
  obtain ⟨ε, hε, hεU⟩ := hU p hp
  obtain ⟨δ, hδ, hδV⟩ := hV p' hp'
  have hU2 : closure (nhd p (min ε δ)) ⊆ closure U :=
    closure_mono ((nhd_mono (min_le_left _ _)).trans hεU)
  have hV2 : closure (nhd p' (min ε δ)) ⊆ closure V :=
    closure_mono ((nhd_mono (min_le_right _ _)).trans hδV)
  rcases le_total (p.proj false) (p'.proj false) with h | h
  · obtain ⟨q, hq1, hq2⟩ := exists_proj_near h (lt_min hε hδ)
    exact ⟨q, hU2 (mem_closure_nhd hq1), hV2 (mem_closure_nhd hq2)⟩
  · obtain ⟨q, hq1, hq2⟩ := exists_proj_near h (lt_min hε hδ)
    exact ⟨q, hU2 (mem_closure_nhd hq2), hV2 (mem_closure_nhd hq1)⟩

/-- The space is preconnected. -/
instance : PreconnectedSpace IrrationalSlope :=
  (preconnectedSpace_and_not_t25_of_closure_inter_closure closure_inter_closure_nonempty).1

/-- The space is not Urysohn. -/
theorem not_t25Space : ¬T25Space IrrationalSlope := fun h ↦ by
  have := (preconnectedSpace_and_not_t25_of_closure_inter_closure
    closure_inter_closure_nonempty).2.2 h
  have h' := Subsingleton.elim top (mk 0 0 le_rfl)
  have := congrArg y h'
  simp only [top, y_mk, one_ne_zero] at this

/-- Every basic neighbourhood of `p` contains a point other than `p`. -/
theorem exists_ne_mem_nhd (p : IrrationalSlope) {ε : ℝ} (hε : 0 < ε) :
    ∃ q ∈ nhd p ε, q ≠ p := by
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show p.proj false < p.proj false + ε by linarith)
  refine ⟨mk r 0 le_rfl, mem_nhd_of_y_eq_zero rfl (i := false) ?_, fun h ↦ ?_⟩
  · rw [abs_lt]; simp only [x_mk]; constructor <;> linarith
  · have hy : p.y = 0 := by rw [← h]; rfl
    have hx : p.x = r := by rw [← h]; rfl
    rw [proj_of_y_eq_zero hy, hx] at hr1
    exact lt_irrefl _ hr1

/-- No point is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint IrrationalSlope := by
  rintro ⟨p, hp⟩
  obtain ⟨ε, hε, hεp⟩ := hp p rfl
  obtain ⟨q, hq, hqp⟩ := exists_ne_mem_nhd p hε
  exact hqp (hεp hq)

/-! ### Local connectedness and semiregularity -/

theorem top_y : top.y = 1 := rfl

/-- The points of `nhd top ε` other than `top` lie on the axis. -/
theorem y_eq_zero_of_mem_nhd_top {q : IrrationalSlope} {ε : ℝ} (hq : q ∈ nhd top ε)
    (hne : q ≠ top) : q.y = 0 := by
  rcases hq with rfl | ⟨hq, -⟩
  · exact absurd rfl hne
  · exact hq

/-- The space is not locally connected: an open set `V` with `top ∈ V ⊆ nhd top 1` splits at an
irrational number just below the left projection of `top` into the axis points of `V` to the left
of it, and the rest. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace IrrationalSlope := by
  intro hlc
  obtain ⟨V, hVW, hVo, htV, hVc⟩ :=
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hlc) top (nhd top 1)
      ((isOpen_nhd top one_pos).mem_nhds (mem_nhd_self _ _))
  obtain ⟨δ, hδ, hδV⟩ := hVo top htV
  set a := top.proj false
  obtain ⟨c, hc, hc1, hc2⟩ := exists_irrational_btwn (show a - δ < a by linarith)
  have hxc : ∀ q : IrrationalSlope, (q.x : ℝ) ≠ c := fun q h ↦ hc ⟨q.x, h⟩
  -- The two open sets.
  set u : Set IrrationalSlope := {q | q.y = 0 ∧ (q.x : ℝ) < c}
  set v : Set IrrationalSlope := {q | q = top ∨ q.y = 0 ∧ c < (q.x : ℝ)}
  have hu : IsOpen u := by
    rintro q ⟨hq, hqc⟩
    refine ⟨c - q.x, by linarith, ?_⟩
    rw [nhd_of_y_eq_zero hq _ (by linarith)]
    rintro r ⟨hr, hrq⟩
    exact ⟨hr, by rw [abs_lt] at hrq; linarith⟩
  have hv : IsOpen v := by
    rintro q (rfl | ⟨hq, hqc⟩)
    · refine ⟨a - c, by linarith, ?_⟩
      rintro r (rfl | ⟨hr, i, hi⟩)
      · exact Or.inl rfl
      · refine Or.inr ⟨hr, ?_⟩
        have hle : a ≤ top.proj i := by cases i <;> simp [a, top.proj_false_le_proj_true]
        rw [abs_lt] at hi
        linarith
    · refine ⟨q.x - c, by linarith, ?_⟩
      rw [nhd_of_y_eq_zero hq _ (by linarith)]
      rintro r ⟨hr, hrq⟩
      exact Or.inr ⟨hr, by rw [abs_lt] at hrq; linarith⟩
  have hsub : V ⊆ u ∪ v := by
    intro q hq
    by_cases hqt : q = top
    · exact Or.inr (Or.inl hqt)
    · have hy := y_eq_zero_of_mem_nhd_top (hVW hq) hqt
      rcases lt_or_gt_of_ne (hxc q) with h | h
      · exact Or.inl ⟨hy, h⟩
      · exact Or.inr (Or.inr ⟨hy, h⟩)
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hc1
  have hru : (mk r 0 le_rfl) ∈ V ∩ u := by
    refine ⟨hδV (mem_nhd_of_y_eq_zero rfl (i := false) ?_), rfl, hr2⟩
    rw [abs_lt]; simp only [x_mk]; constructor <;> linarith
  obtain ⟨w, -, hwu, hwv⟩ := hVc.isPreconnected u v hu hv hsub ⟨_, hru⟩ ⟨top, htV, Or.inl rfl⟩
  rcases hwv with rfl | ⟨-, hwc⟩
  · exact absurd hwu.1 (by simp [top_y])
  · exact absurd hwu.2 (not_lt.2 hwc.le)

/-- The point `(η, 1)`. -/
def shifted (η : ℚ) : IrrationalSlope := mk η 1 zero_le_one

theorem proj_shifted (η : ℚ) (i : Bool) : (shifted η).proj i = top.proj i + η := by
  cases i <;> simp [proj, shifted, top] <;> ring

/-- The space is not semiregular: a regular open set `V` with `top ∈ V ⊆ nhd top 1` contains a
basic neighbourhood `nhd top δ`, and the interior of the closure of `nhd top δ` contains the point
`(η, 1)` for small `η > 0`, which is not in `nhd top 1`. -/
theorem not_semiregularSpace : ¬SemiregularSpace IrrationalSlope := by
  intro h
  rw [semiregularSpace_iff_isRegularOpen] at h
  obtain ⟨V, hV, htV, hVW⟩ :=
    h.exists_subset_of_mem_open (mem_nhd_self top 1) (isOpen_nhd top one_pos)
  obtain ⟨δ, hδ, hδV⟩ := hV.isOpen top htV
  obtain ⟨η, hη1, hη2⟩ := exists_rat_btwn (show (0 : ℝ) < δ / 2 by positivity)
  have hsub : nhd (shifted η) (δ / 2) ⊆ closure (nhd top δ) := by
    rintro q (rfl | ⟨hq, i, hi⟩)
    · refine mem_closure_nhd (i := false) (j := false) ?_
      rw [proj_shifted, add_sub_cancel_left, abs_of_pos hη1]
      linarith
    · refine subset_closure (mem_nhd_of_y_eq_zero hq (i := i) ?_)
      rw [proj_shifted] at hi
      calc |(q.x : ℝ) - top.proj i| ≤ |(q.x : ℝ) - (top.proj i + η)| + |(η : ℝ)| := by
            have e : (q.x : ℝ) - top.proj i = ((q.x : ℝ) - (top.proj i + η)) + η := by ring
            rw [e]
            exact abs_add_le _ _
        _ < δ := by rw [abs_of_pos hη1]; linarith
  have hmem : shifted η ∈ V := by
    rw [← isRegularOpen_iff.1 hV]
    refine interior_maximal (hsub.trans (closure_mono hδV)) (isOpen_nhd _ (by positivity))
      (mem_nhd_self _ _)
  have hne : shifted η ≠ top := by
    intro he
    have hx : η = 0 := congrArg x he
    exact hη1.ne' (by exact_mod_cast hx)
  have := y_eq_zero_of_mem_nhd_top (hVW hmem) hne
  simp only [shifted, y_mk, one_ne_zero] at this

end IrrationalSlope

end TopologyByExample

end
end _Consolidated_002
