/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.OkunevImage.Series
public import TopologyByExample.OpenProblems.Solutions.CpFiniteImage.DoubleJump

/-!
# A surjection between pointwise function spaces

Let K be the double arrow and let D be the underlying set of the unit interval given the
discrete topology. From a sequence in Cₚ(K), reserve two terms for the offset and the scale.
The remaining pairs of terms specify positive and negative finite profiles via their jumps
across the split points of K. Their geometric series give the two parts of any function
in Cₚ(A(D)) after subtracting its value at infinity and normalizing its range. Since
Cₚ(ℕ × K) is the full sequence space of Cₚ(K), this gives a continuous surjection.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function _root_.OnePoint

namespace TopologyByExample.OpenProblems.Solutions.OkunevSeries

open FiniteCoordinates (Y)

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

private abbrev Params (D : Type) := ℝ × ℝ × (Bool → ℕ → Y D)

private def flatten (p : Params D) : CpSpace (_root_.OnePoint D) :=
  ⟨fun x ↦ p.1 + p.2.1 * (decode (p.2.2 true) x - decode (p.2.2 false) x),
    continuous_const.add (continuous_const.mul
      ((continuous_decode_right _).sub (continuous_decode_right _)))⟩

private theorem continuous_flatten : Continuous (flatten (D := D)) := by
  refine (continuous_pi fun x ↦ continuous_fst.add (continuous_snd.fst.mul (?_ : Continuous
    fun p : Params D ↦ decode (p.2.2 true) x - decode (p.2.2 false) x))).subtype_mk _
  exact ((continuous_decode_left x).comp ((continuous_apply true).comp continuous_snd.snd)).sub
    ((continuous_decode_left x).comp ((continuous_apply false).comp continuous_snd.snd))

private theorem surjective_flatten : Surjective (flatten (D := D)) := by
  classical
  intro f
  let a := f.val ∞
  let g (x : _root_.OnePoint D) : ℝ := f.val x - a
  have hc : Continuous g := f.property.sub continuous_const
  obtain ⟨m, hm⟩ := (isCompact_range hc.abs).bddAbove
  let M := max m 1
  have hM : 0 < M := lt_of_lt_of_le zero_lt_one (le_max_right ..)
  have hm' (x) : |g x / M| ≤ 1 := by
    rw [abs_div, abs_of_pos hM, div_le_one hM]
    exact (hm (mem_range_self x)).trans (le_max_left ..)
  let h (d : D) := g d / M
  have ht : Tendsto h cofinite (𝓝 0) := by
    have hh := ((continuous_iff_from_discrete g).mp hc).div_const M
    simpa [g, a, h] using hh
  have hp (d) : max (h d) 0 ∈ Icc (0 : ℝ) 1 :=
    ⟨le_max_right .., max_le ((le_abs_self _).trans (hm' _)) zero_le_one⟩
  have hn (d) : max (-h d) 0 ∈ Icc (0 : ℝ) 1 :=
    ⟨le_max_right .., max_le ((neg_le_abs _).trans (hm' _)) zero_le_one⟩
  obtain ⟨v, hv⟩ := encode (fun d ↦ max (h d) 0) hp
    (by simpa using ht.max (tendsto_const_nhds (x := (0 : ℝ))))
  obtain ⟨w, hw⟩ := encode (fun d ↦ max (-h d) 0) hn
    (by simpa using ht.neg.max (tendsto_const_nhds (x := (0 : ℝ))))
  refine ⟨(a, M, fun b ↦ cond b v w), Subtype.ext (funext fun x ↦ ?_)⟩
  induction x using OnePoint.rec with
  | infty => simp [flatten, a]
  | coe d =>
    change a + M * (decode v d - decode w d) = f.val d
    rw [hv, hw]
    have hh : max (h d) 0 - max (-h d) 0 = h d := by by_cases h0 : 0 ≤ h d <;> grind
    rw [hh]
    dsimp [h, g]
    field_simp
    ring

/-- The discrete label set of cardinality continuum. -/
abbrev Labels := WithDiscreteTopology unitInterval

/-- A real-valued function on a countable sum packs a scale, an offset and two sequences
of finite-support jump profiles. -/
theorem cp_surjection :
    ∃ φ : CpSpace (ℕ × DoubleArrow) → CpSpace (_root_.OnePoint Labels),
      Continuous φ ∧ Surjective φ := by
  classical
  let e := WithTopology.equiv unitInterval ⊥
  obtain ⟨J, hJ, hsJ⟩ := FiniteCoordinates.double_surjection
  let lift (v : Y unitInterval) : Y Labels := ⟨fun d ↦ v.val (e d),
    v.property.preimage e.injective.injOn⟩
  have hl : Continuous lift := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro d
    exact (continuous_apply (e d)).comp
      (continuous_subtypeVal (p := fun z : unitInterval → unitInterval ↦ {i | z i ≠ 0}.Finite))
  have hsl : Surjective lift := by
    intro v
    exact ⟨⟨fun d ↦ v.val (e.symm d), v.property.preimage e.symm.injective.injOn⟩,
      Subtype.ext (funext fun d ↦ by simp [lift])⟩
  let Φ := lift ∘ J
  have hΦ := hl.comp hJ
  have hsΦ := hsl.comp hsJ
  let K := DoubleArrow
  let T := Bool ⊕ (Bool × ℕ)
  let : Denumerable T := Denumerable.ofEncodableOfInfinite T
  let idx : T ≃ ℕ := Denumerable.eqv T
  let k₀ : K := ⊥
  let sec (i : T) (f : CpSpace (ℕ × K)) : CpSpace K :=
    ⟨fun k ↦ f.val (idx i, k), f.property.comp (continuous_const.prodMk continuous_id)⟩
  have hsec (i : T) : Continuous (sec i) := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro k
    exact (continuous_apply (idx i, k)).comp continuous_subtypeVal
  let P (f : CpSpace (ℕ × K)) : Params Labels :=
    (f.val (idx (.inl true), k₀), f.val (idx (.inl false), k₀),
      fun b n ↦ Φ (sec (.inr (b, n)) f))
  have hP : Continuous P := by
    exact ((continuous_apply _).comp continuous_subtypeVal).prodMk
      (((continuous_apply _).comp continuous_subtypeVal).prodMk
        (continuous_pi fun b ↦ continuous_pi fun n ↦ hΦ.comp (hsec (.inr (b, n)))))
  have hsP : Surjective P := by
    rintro ⟨a, M, p⟩
    choose w hw using fun b n ↦ hsΦ (p b n)
    let F : T → CpSpace K := Sum.elim
      (fun b ↦ ⟨fun _ ↦ cond b a M, continuous_const⟩) (fun i ↦ w i.1 i.2)
    let f : CpSpace (ℕ × K) := ⟨fun x ↦ (F (idx.symm x.1)).val x.2,
      continuous_prod_of_discrete_left.mpr (fun j ↦ (F (idx.symm j)).property)⟩
    refine ⟨f, Prod.ext ?_ (Prod.ext ?_ ?_)⟩
    · simp [P, f, F, Sum.elim]
    · simp [P, f, F, Sum.elim]
    · funext b n
      apply (congrArg Φ ?_).trans (hw b n)
      exact Subtype.ext (funext fun k ↦ by simp [sec, f, F, Sum.elim])
  exact ⟨flatten ∘ P, continuous_flatten.comp hP, surjective_flatten.comp hsP⟩

end TopologyByExample.OpenProblems.Solutions.OkunevSeries
