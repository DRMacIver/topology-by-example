/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Parabola
import Mathlib.LinearAlgebra.Countable
import Mathlib.LinearAlgebra.Span.Basic

/-!
# Choosing the generators on a single plane coordinate

For a designated generator we choose a point on the separating parabola. For any other
generator we use a horizontal line. Each forbidden translate and rational dilate meets
the chosen graph in finitely many points, except for the identity on the designated
curve. Discarding countably many parameters at each step gives a sequence with the
required trace in its rational span.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.BiconnectedGroups

private theorem finite_bad_parameters {P : Prop} {e c : ℝ}
    (he : e ≠ 0 → e = 1 ∧ c = 1 ∧ P) {q : ℚ} (hq : q ≠ 0) {h : ℝ × ℝ}
    (hex : ¬(q = 1 ∧ h = 0 ∧ P)) :
    {t : ℝ | parabola (q • (t, e * t ^ 2 + c) + h) = 0}.Finite := by
  let A := e - (q : ℝ)
  let B := -2 * h.1
  let C := c - (h.1 ^ 2 + 1 - h.2) / (q : ℝ)
  have hne : A ≠ 0 ∨ B ≠ 0 ∨ C ≠ 0 := by
    by_contra! hzero
    have heq : e = (q : ℝ) := sub_eq_zero.mp hzero.1
    obtain ⟨he1, hc1, hP⟩ := he (by rw [heq]; exact_mod_cast hq)
    have hq1 : q = 1 := by exact_mod_cast heq.symm.trans he1
    have hx : h.1 = 0 := by simpa [B] using hzero.2.1
    have hy : h.2 = 0 := by simpa [C, hx, hq1, hc1] using hzero.2.2
    exact hex ⟨hq1, Prod.ext hx hy, hP⟩
  refine (finite_quadratic A B C hne).subset ?_
  intro t ht
  have hgraph := (parabola_eq_zero_iff_graph q hq h (t, e * t ^ 2 + c)).mp ht
  change A * t ^ 2 + B * t + C = 0
  dsimp [A, B, C] at *
  linarith only [hgraph]

private theorem exists_avoiding_countable {V A : Set ℝ} (ho : IsOpen V)
    (hne : V.Nonempty) (hc : A.Countable) : ∃ t ∈ V, t ∉ A := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, b, ⟨ha, hb⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
  by_contra! hall
  exact (ha.trans hb).not_ge (Cardinal.Real.Ioo_countable_iff.mp (hc.mono (hs.trans hall)))

/-- The generator is independent of the old span. Any genuinely new combination on the
curve has to be precisely this generator, at a designated index. -/
private def Good (P : Prop) (U : Set (ℝ × ℝ)) (H : Submodule ℚ (ℝ × ℝ)) (x : ℝ × ℝ) : Prop :=
  x ∈ U ∧ (P → parabola x = 0) ∧ x ∉ H ∧
    ∀ q : ℚ, q ≠ 0 → ∀ h ∈ H, parabola (q • x + h) = 0 → q = 1 ∧ h = 0 ∧ P

private theorem choose_point {P : Prop} {U : Set (ℝ × ℝ)} (ho : IsOpen U)
    (hne : ∃ p ∈ U, P → parabola p = 0) (H : Submodule ℚ (ℝ × ℝ)) [Countable H] :
    ∃ x, Good P U H x := by
  classical
  obtain ⟨⟨a, b⟩, hab, hP⟩ := hne
  let e : ℝ := if P then 1 else 0
  let c : ℝ := if P then 1 else b
  let g (t : ℝ) := (t, e * t ^ 2 + c)
  have he : e ≠ 0 → e = 1 ∧ c = 1 ∧ P := by
    by_cases hp : P <;> simp [e, c, hp]
  have hg : Continuous g := continuous_id.prodMk
    ((continuous_const.mul (continuous_id.pow 2)).add continuous_const)
  have hga : g a = (a, b) := by
    by_cases hp : P
    · have hf : b - a ^ 2 - 1 = 0 := hP hp
      simp [g, e, c, hp]
      linarith
    · simp [g, e, c, hp]
  let bad := ⋃ q : ℚ, ⋃ (_ : q ≠ 0), ⋃ h : H, ⋃ (_ : ¬(q = 1 ∧ h.val = 0 ∧ P)),
    {t : ℝ | parabola (q • g t + h.val) = 0}
  have hc : bad.Countable := by
    refine countable_iUnion fun q ↦ countable_iUnion fun hq ↦ countable_iUnion fun h ↦
      countable_iUnion fun hex ↦ ?_
    exact (finite_bad_parameters he hq hex).countable
  have hV : (g ⁻¹' U).Nonempty := ⟨a, by rwa [mem_preimage, hga]⟩
  obtain ⟨t, ht, ht'⟩ := exists_avoiding_countable (ho.preimage hg) hV
    (hc.union (countable_range (fun h : H ↦ h.val.1)))
  refine ⟨g t, ht, ?_, ?_, ?_⟩
  · intro hp
    simpa [g, e, c, hp] using parabola_param t
  · exact fun h ↦ ht' (Or.inr ⟨⟨g t, h⟩, rfl⟩)
  · intro q hq h hh hzero
    by_contra hex
    exact ht' (Or.inl (mem_iUnion₂.mpr ⟨q, hq, mem_iUnion₂.mpr ⟨⟨h, hh⟩, hex, hzero⟩⟩))

private def seedSeq (E : Set ℕ) (U : ℕ → Set (ℝ × ℝ)) (ho : ∀ n, IsOpen (U n))
    (hne : ∀ n, ∃ p ∈ U n, n ∈ E → parabola p = 0) : ℕ → ℝ × ℝ :=
  wellFounded_lt.fix fun n rec ↦
    (choose_point (ho n) (hne n)
      (Submodule.span ℚ (range fun j : Iio n ↦ rec j j.property))).choose

private theorem seedSeq_good (E : Set ℕ) (U : ℕ → Set (ℝ × ℝ)) (ho : ∀ n, IsOpen (U n))
    (hne : ∀ n, ∃ p ∈ U n, n ∈ E → parabola p = 0) (n : ℕ) :
    Good (n ∈ E) (U n) (Submodule.span ℚ (seedSeq E U ho hne '' Iio n))
      (seedSeq E U ho hne n) := by
  conv_rhs => rw [seedSeq, WellFounded.fix_eq]
  rw [image_eq_range]
  exact (choose_point (ho n) (hne n)
    (Submodule.span ℚ (range fun j : Iio n ↦ seedSeq E U ho hne j))).choose_spec

variable {Y : Type*} [AddCommGroup Y] [Module ℚ Y]

private theorem stage {E : Set ℕ} {U : ℕ → Set (ℝ × ℝ)} {d : ℕ → ℝ × ℝ}
    (hg : ∀ n, Good (n ∈ E) (U n) (Submodule.span ℚ (d '' Iio n)) (d n))
    (x : ℕ → Y) (p : Y →ₗ[ℚ] (ℝ × ℝ)) (hx : ∀ n, p (x n) = d n)
    (n : ℕ) {y : Y} (hy : y ∈ Submodule.span ℚ (x '' Iio n)) :
    (p y = 0 → y = 0) ∧ (parabola (p y) = 0 → ∃ m ∈ E, x m = y) := by
  induction n generalizing y with
  | zero =>
    have he : y = 0 := by simpa using hy
    subst y
    simp [parabola]
  | succ n ih =>
    have he : Iio (n + 1) = insert n (Iio n) := Order.Iio_succ_eq_insert n
    rw [he, image_insert_eq, Submodule.mem_span_insert] at hy
    obtain ⟨q, z, hz, rfl⟩ := hy
    by_cases hq : q = 0
    · subst q
      simpa using ih hz
    let H := Submodule.span ℚ (d '' Iio n)
    have hpz : p z ∈ H := by
      have hm : MapsTo p (x '' Iio n) (d '' Iio n) := by
        rintro _ ⟨m, hm, rfl⟩
        exact ⟨m, hm, (hx m).symm⟩
      exact hm.submoduleSpan hz
    rw [map_add, map_smul, hx]
    constructor
    · intro h
      have hd : q • d n = -p z := eq_neg_of_add_eq_zero_left h
      exact ((hg n).2.2.1 ((H.smul_mem_iff hq).mp (hd.symm ▸ H.neg_mem hpz))).elim
    · intro h
      obtain ⟨rfl, hp0, hE⟩ := (hg n).2.2.2 q hq (p z) hpz h
      exact ⟨n, hE, by rw [one_smul, (ih hz).1 hp0, add_zero]⟩

private theorem finite_stage (x : ℕ → Y) {y : Y} (hy : y ∈ Submodule.span ℚ (range x)) :
    ∃ n, y ∈ Submodule.span ℚ (x '' Iio n) := by
  induction hy using Submodule.span_induction with
  | mem z hz =>
    obtain ⟨n, rfl⟩ := hz
    exact ⟨n + 1, Submodule.subset_span ⟨n, Nat.lt_succ_self _, rfl⟩⟩
  | zero => exact ⟨0, Submodule.zero_mem _⟩
  | add a b _ _ ha hb =>
    obtain ⟨n, hn⟩ := ha
    obtain ⟨m, hm⟩ := hb
    refine ⟨max n m, Submodule.add_mem _ ?_ ?_⟩
    · exact Submodule.span_mono (image_mono (Iio_subset_Iio (le_max_left n m))) hn
    · exact Submodule.span_mono (image_mono (Iio_subset_Iio (le_max_right n m))) hm
  | smul q z _ h =>
    obtain ⟨n, hn⟩ := h
    exact ⟨n, Submodule.smul_mem _ _ hn⟩

/-- Choose the plane coordinates of countably many generators in prescribed open sets.
For any lifts of those coordinates through a rational linear map, the elements of their
span projecting onto the parabola are precisely the designated generators. -/
theorem parabola_seed (E : Set ℕ) (U : ℕ → Set (ℝ × ℝ)) (ho : ∀ n, IsOpen (U n))
    (hne : ∀ n, ∃ p ∈ U n, n ∈ E → parabola p = 0) :
    ∃ d : ℕ → ℝ × ℝ, (∀ n, d n ∈ U n) ∧ (∀ n ∈ E, parabola (d n) = 0) ∧
    ∀ (x : ℕ → Y) (p : Y →ₗ[ℚ] (ℝ × ℝ)), (∀ n, p (x n) = d n) →
    ∀ y ∈ Submodule.span ℚ (range x), parabola (p y) = 0 → ∃ n ∈ E, x n = y := by
  have hg := seedSeq_good E U ho hne
  refine ⟨seedSeq E U ho hne, fun n ↦ (hg n).1, fun n ↦ (hg n).2.1, ?_⟩
  intro x p hx y hy h
  obtain ⟨n, hn⟩ := finite_stage x hy
  exact (stage hg x p hx n hn).2 h

end TopologyByExample.BiconnectedGroups
