/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EventuallyDifferent
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Axioms.Independence.CH

/-!
# Ultrapowers of the reals and Archimedean equivalence under constructibility

Under `V = L` there is no uniform ultrafilter for which the Archimedean quotient of the ultrapower
of the real line has the cardinality of the continuum and is smaller than the ultrapower. The
Archimedean quotient is at least as large as the ultrapower of the natural numbers. If some
function to `ω₁` is not essentially countable, eventually different functions on `ω₁` give more
than `ℵ₁` classes of functions to the natural numbers. Otherwise every real function is
essentially countable, and by the continuum hypothesis the ultrapower of the reals is no larger
than `ℵ₁` times the ultrapower of the natural numbers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Cardinal Filter
open scoped Cardinal Ordinal Nat

namespace TopologyByExample.OpenProblems.Resolved.EventuallyDifferent

variable {κ : Type} (p : Ultrafilter κ)

/-- The class of a real function modulo an ultrafilter. -/
private def cl (f : κ → ℝ) : Set (κ → ℝ) := {g | {i | f i = g i} ∈ p}

/-- The Archimedean class of a real function modulo an ultrafilter. -/
private def ar (f : κ → ℝ) : Set (κ → ℝ) :=
  {g | ∃ n : ℕ, {i | |f i| ≤ (n : ℝ) * |g i| ∧ |g i| ≤ (n : ℝ) * |f i|} ∈ p}

private theorem cl_eq {f g : κ → ℝ} (h : ∀ᶠ i in (p : Filter κ), f i = g i) : cl p f = cl p g := by
  ext u
  constructor <;> intro hu
  · filter_upwards [h, hu] with i h1 h2 using h1.symm.trans h2
  · filter_upwards [h, hu] with i h1 h2 using h1.trans h2

private theorem mem_ar_self (f : κ → ℝ) : f ∈ ar p f :=
  ⟨1, Eventually.of_forall fun i ↦ by simp⟩

/-- The rapidly growing function which separates different natural numbers. -/
private def fast (h : κ → ℕ) : κ → ℝ := fun i ↦ ((h i)! : ℝ)

private theorem le_of_factorial {a b n : ℕ} (h : (b ! : ℝ) ≤ n * (a ! : ℝ)) (hab : a < b) :
    b ≤ n := by
  have h1 : b ! ≤ n * a ! := by exact_mod_cast h
  obtain ⟨c, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_zero_of_lt hab)
  rw [Nat.factorial_succ] at h1
  have h2 : a ! ≤ c ! := Nat.factorial_le (Nat.lt_succ_iff.mp hab)
  exact Nat.le_of_mul_le_mul_right (h1.trans (Nat.mul_le_mul_left n h2)) (Nat.factorial_pos c)

/-- Two different functions to the natural numbers with the same Archimedean class are both
essentially constant. -/
private theorem exists_constant {g h : κ → ℕ} (hgh : ar p (fast g) = ar p (fast h))
    (hne : ¬ ∀ᶠ i in (p : Filter κ), g i = h i) : ∃ c, ∀ᶠ i in (p : Filter κ), g i = c := by
  obtain ⟨n, hn⟩ : fast h ∈ ar p (fast g) := hgh ▸ mem_ar_self p (fast h)
  have hb : ∀ᶠ i in (p : Filter κ), g i ∈ Iic n := by
    filter_upwards [hn, Ultrafilter.eventually_not.mpr hne] with i hi hi'
    simp only [fast, Nat.abs_cast] at hi
    rcases lt_or_gt_of_ne hi' with h1 | h1
    · exact h1.le.trans (le_of_factorial hi.2 h1)
    · exact le_of_factorial hi.1 h1
  obtain ⟨c, _, hc⟩ := (Ultrafilter.eventually_exists_mem_iff (finite_Iic n)
    (P := fun c i ↦ g i = c)).mp (hb.mono fun i hi ↦ ⟨g i, hi, rfl⟩)
  exact ⟨c, hc⟩

/-- A family of pairwise different classes of functions to the natural numbers is no larger than
the Archimedean quotient, up to countably many members. -/
private theorem mk_le_archimedean {I : Type} (g : I → κ → ℕ)
    (hg : ∀ i j, (∀ᶠ x in (p : Filter κ), g i x = g j x) → i = j) :
    #I ≤ ℵ₀ + #(range (ar p)) := by
  classical
  let B : Set I := {i | ∃ c, ∀ᶠ x in (p : Filter κ), g i x = c}
  have hB : #B ≤ ℵ₀ := by
    rw [← mk_nat]
    refine mk_le_of_injective (f := fun i : B ↦ i.property.choose) fun i j hij ↦ Subtype.ext ?_
    refine hg _ _ ?_
    filter_upwards [i.property.choose_spec, j.property.choose_spec] with x h1 h2
    exact h1.trans ((show i.property.choose = j.property.choose from hij).trans h2.symm)
  have hC : #(Bᶜ : Set I) ≤ #(range (ar p)) := by
    refine mk_le_of_injective (f := fun i : (Bᶜ : Set I) ↦
      (⟨ar p (fast (g i)), mem_range_self _⟩ : range (ar p))) fun i j hij ↦ Subtype.ext ?_
    by_contra hne
    exact i.property (exists_constant p (Subtype.ext_iff.mp hij) fun h ↦ hne (hg _ _ h))
  rw [← mk_sum_compl B]
  exact add_le_add hB hC

/-- If the Archimedean quotient has size `ℵ₁`, then under `V = L` so does the ultrapower. -/
private theorem mk_ultrapower_le (hL : Forcing.Satisfies (univ : Set ZFSet.{0}) Forcing.axL.{0})
    (h : #(range (ar p)) ≤ ℵ₁) : #(range (cl p)) ≤ ℵ₁ := by
  have hsum : ℵ₀ + #(range (ar p)) ≤ ℵ₁ :=
    add_le_of_le (aleph0_le_aleph 1) (aleph0_le_aleph 1) h
  have hW : #OmegaOne = ℵ₁ := by
    change #(ω₁ : Ordinal.{0}).ToType = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  have hCH : (𝔠 : Cardinal.{0}) = ℵ₁ := Forcing.chIn_univ_iff.mp
    (Forcing.gchIn_implies_chIn (Forcing.gchIn_of_satisfies_axL hL))
  obtain ⟨F, hF⟩ := exists_family hL
  have hcount (f : κ → OmegaOne) : ∃ a, ∀ᶠ x in (p : Filter κ), f x < a := by
    by_contra hf
    refine (cantor (ℵ₁ : Cardinal.{0})).not_ge ?_
    rw [← hW, ← mk_set, hW]
    refine (mk_le_archimedean p (fun X x ↦ F X (f x)) fun X Y hXY ↦ ?_).trans hsum
    by_contra hne
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hF X Y hne)
    obtain ⟨b, hb⟩ := exists_gt a
    exact hf ⟨b, hXY.mono fun x hx ↦ (ha hx).trans_lt hb⟩
  obtain ⟨e⟩ : Nonempty (ℝ ↪ OmegaOne) := by
    rw [← Cardinal.le_def, mk_real, hCH, hW]
  have henc (a : OmegaOne) : ∃ f : OmegaOne → ℕ, InjOn f (Iio a) :=
    (exists_injOn_Iic a).imp fun _ h ↦ h.mono Iio_subset_Iic_self
  choose c hc using henc
  let rep (C : range (cl p)) : κ → ℝ := C.property.choose
  have hrep (C : range (cl p)) : cl p (rep C) = C := C.property.choose_spec
  choose a ha using fun C : range (cl p) ↦ hcount fun x ↦ e (rep C x)
  rw [mk_congr (Equiv.sigmaFiberEquiv a).symm, mk_sigma]
  have hfib (b : OmegaOne) : #{C // a C = b} ≤ ℵ₁ := by
    refine (mk_le_archimedean p (fun (C : {C // a C = b}) x ↦ c b (e (rep C.val x)))
      fun C D hCD ↦ Subtype.ext ?_).trans hsum
    rw [Subtype.ext_iff, ← hrep, ← hrep D.val]
    refine cl_eq p ?_
    filter_upwards [hCD, ha C.val, ha D.val] with x h1 h2 h3
    rw [C.property] at h2
    rw [D.property] at h3
    exact e.injective (hc b h2 h3 h1)
  refine (sum_le_sum _ _ hfib).trans ?_
  rw [sum_const', hW, mul_eq_self (aleph0_le_aleph 1)]

/-- Under `V = L`, no uniform ultrafilter has an Archimedean quotient of the ultrapower of the
real line which has the cardinality of the continuum and is smaller than the ultrapower. -/
theorem op2999_not_of_axL
    (hL : Forcing.Satisfies (univ : Set ZFSet.{0}) Forcing.axL.{0}) :
    ¬ BetaNatAndUltrafilters.UltrapowerRealsExceedsArchimedeanQuotient := by
  rintro ⟨κ, p, -, -, hlt, hc⟩
  have hCH : (𝔠 : Cardinal.{0}) = ℵ₁ := Forcing.chIn_univ_iff.mp
    (Forcing.gchIn_implies_chIn (Forcing.gchIn_of_satisfies_axL hL))
  have h1 : {C : Set (κ → ℝ) | ∃ f : κ → ℝ, C = {g : κ → ℝ | ∃ n : ℕ,
      {i : κ | |f i| ≤ (n : ℝ) * |g i| ∧ |g i| ≤ (n : ℝ) * |f i|} ∈ p}} = range (ar p) := by
    ext C
    exact exists_congr fun f ↦ eq_comm
  have h2 : {C : Set (κ → ℝ) | ∃ f : κ → ℝ, C = {g : κ → ℝ | {i : κ | f i = g i} ∈ p}} =
      range (cl p) := by
    ext C
    exact exists_congr fun f ↦ eq_comm
  rw [h1] at hc
  rw [h1, h2, hc] at hlt
  exact hlt.not_ge ((mk_ultrapower_le p hL (hc.trans hCH).le).trans hCH.ge)

end TopologyByExample.OpenProblems.Resolved.EventuallyDifferent
