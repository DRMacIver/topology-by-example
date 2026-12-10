/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import Mathlib.Data.Finsupp.Interval
import Mathlib.Topology.Algebra.Indicator

/-!
# TBE-OP-2719: a dense metacompact subspace of `C_p(ω₁ + 1)`

Tkachuk's Problem 19 in *Open Problems in Topology II* (Ch. 55, p. 598) asks whether the space
`C_p(ω₁ + 1)` of real continuous functions on the compact ordinal `ω₁ + 1`, with the pointwise
topology, has a dense metacompact subspace. It does (`proved`).

Let `D` be the set of rational step functions `∑ qᵢ · 1_{[0, αᵢ]}` (finitely many terms,
`αᵢ ≤ ω₁`). Each initial segment `[0, α]` is clopen, so these functions are continuous, and
finite interpolation from the top down shows that `D` is dense. The coefficient at `α < ω₁` is
`f(α) - f(α + 1)` and the coefficient at `ω₁` is `f(ω₁)`, so each coefficient is a continuous
function of `f`. Number the rationals injectively, with `0` numbered `0`. For `c ∈ D`, the open
set `W_c` of those `f ∈ D` whose coefficient at each index in the support of `c` avoids the
finitely many rationals numbered below that of `c` contains `c`, and a given `d ∈ D` lies in
`W_c` only for the finitely many `c` whose coefficient numbers are pointwise below those of `d`.
Intersecting each `W_c` with a member of a given open cover containing `c` gives a point-finite
open refinement.

No published source recording this answer was found; it may well be known. The argument and
its Lean proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean; they have not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2719

open Set Topology Function
open scoped OnePoint

noncomputable section

private abbrev K := OnePoint OmegaOne
private abbrev Index := WithTop OmegaOne
private abbrev Coeff := Index →₀ ℚ

private def index (x : K) : Index := x
private def point (a : Index) : K := a

private def value (c : Coeff) (a : Index) : ℚ :=
  c.sum fun i q ↦ if a ≤ i then q else 0

private theorem value_single (a i : Index) (q : ℚ) :
    value (Finsupp.single i q) a = if a ≤ i then q else 0 :=
  Finsupp.sum_single_index (by simp)

private theorem value_add (c d : Coeff) (a : Index) :
    value (c + d) a = value c a + value d a :=
  Finsupp.sum_add_index' (by simp) (by intro i q r; split <;> simp)

private theorem clopen_cut (i : Index) : IsClopen {x : K | index x ≤ i} := by
  induction i using WithTop.recTopCoe with
  | top => simpa using (isClopen_univ : IsClopen (univ : Set K))
  | coe a =>
    have he : {x : K | index x ≤ (a : Index)} =
        ((↑) : OmegaOne → K) '' Iic a := by
      ext x
      induction x using OnePoint.rec with
      | infty =>
        change (⊤ : Index) ≤ ↑a ↔ (∞ : K) ∈ _
        simp
      | coe x =>
        change (↑x : Index) ≤ ↑a ↔ OnePoint.some x ∈ _
        simp
    rw [he]
    exact ⟨((OmegaOne.isCompact_Iic a).image OnePoint.continuous_coe).isClosed,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic a)⟩

private theorem continuous_value (c : Coeff) :
    Continuous (fun x : K ↦ (value c (index x) : ℝ)) := by
  induction c using Finsupp.induction_linear with
  | zero => simpa [value] using (continuous_const : Continuous (fun _ : K ↦ (0 : ℝ)))
  | add c d hc hd => simpa only [value_add, Rat.cast_add, Pi.add_def] using hc.add hd
  | single i q =>
    have he : (fun x : K ↦ (value (Finsupp.single i q) (index x) : ℝ)) =
        {x : K | index x ≤ i}.indicator (fun _ ↦ (q : ℝ)) := by
      funext x
      by_cases hx : index x ≤ i <;> simp [value_single, hx]
    rw [he]
    exact
      (clopen_cut i).continuous_indicator (continuous_const (y := (q : ℝ)))

private def step (c : Coeff) : CpSpace K :=
  ⟨_, continuous_value c⟩

private theorem interpolate (s : Finset Index) (r : Index → ℚ) :
    ∃ c : Coeff, ∀ a ∈ s, value c a = r a := by
  classical
  induction s using Finset.induction_on_min with
  | empty => exact ⟨0, by simp⟩
  | insert a s ha ih =>
    obtain ⟨c, hc⟩ := ih
    refine ⟨c + Finsupp.single a (r a - value c a), ?_⟩
    intro b hb
    rcases Finset.mem_insert.mp hb with rfl | hb
    · rw [value_add, value_single]; simp
    · rw [value_add, value_single, ite_eq_right (not_le.mpr (ha b hb)), add_zero, hc b hb]

private theorem dense_steps : Dense (range step) := by
  classical
  rw [dense_iff_inter_open]
  rintro U hU ⟨f, hf⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨s, u, hu, hsub⟩ := isOpen_pi_iff.mp hV f.val hf
  have hr : ∀ x ∈ s, ∃ q : ℚ, (q : ℝ) ∈ u x := by
    intro x hx
    obtain ⟨_, hq, ⟨q, rfl⟩⟩ := Rat.denseRange_cast.inter_open_nonempty (u x)
      (hu x hx).1 ⟨_, (hu x hx).2⟩
    exact ⟨q, hq⟩
  choose r hr using hr
  let q (a : Index) : ℚ := if h : point a ∈ s then r _ h else 0
  obtain ⟨c, hc⟩ := interpolate (s.image index) q
  refine ⟨step c, hsub ?_, mem_range_self c⟩
  intro x hx
  change (value c (index x) : ℝ) ∈ u x
  rw [hc _ (Finset.mem_image_of_mem _ hx)]
  simpa [q, point, index, Finset.mem_coe.mp hx] using hr x hx

private def readCoeff (i : Index) (f : CpSpace K) : ℝ :=
  i.recTopCoe (f.val ∞) (fun a ↦ f.val a - f.val (Order.succ a : OmegaOne))

private theorem continuous_readCoeff (i : Index) : Continuous (readCoeff i) := by
  have he (x : K) : Continuous (fun f : CpSpace K ↦ f.val x) :=
    (continuous_apply x).comp continuous_subtypeVal
  induction i using WithTop.recTopCoe with
  | top => exact he ∞
  | coe a => exact (he a).sub (he (Order.succ a : OmegaOne))

private theorem readCoeff_step (i : Index) (c : Coeff) : readCoeff i (step c) = (c i : ℝ) := by
  induction c using Finsupp.induction_linear with
  | zero =>
    induction i using WithTop.recTopCoe <;> simp [readCoeff, step, value]
  | add c d hc hd =>
    induction i using WithTop.recTopCoe with
    | top =>
      simpa [readCoeff, step, value_add] using congrArg₂ (· + ·) hc hd
    | coe a =>
      simp [readCoeff, step, value_add] at hc hd ⊢
      linarith
  | single j q =>
    induction i using WithTop.recTopCoe with
    | top =>
      change (value _ ⊤ : ℝ) = _
      simp [value_single, Finsupp.single_apply]
    | coe a =>
      change (value _ (↑a) : ℝ) - (value _ (↑(Order.succ a)) : ℝ) = _
      induction j using WithTop.recTopCoe with
      | top => simp [value_single]
      | coe b =>
        rcases lt_trichotomy a b with h | rfl | h
        · simp [value_single, h.le, Order.succ_le_of_lt h, h.ne.symm]
        · simp [value_single, not_le.mpr (Order.lt_succ a)]
        · have hh : ¬ Order.succ a ≤ b := not_le.mpr (h.trans (Order.lt_succ a))
          simp [value_single, not_le.mpr h, hh, h.ne]

private def number (q : ℚ) : ℕ :=
  if q = 0 then 0 else Encodable.encode q + 1

private theorem number_zero : number 0 = 0 := by simp [number]

private theorem number_injective : Injective number := by
  intro q r h
  by_cases hq : q = 0 <;> by_cases hr : r = 0 <;> simp_all [number]

private def encoded (c : Coeff) : Index →₀ ℕ :=
  c.mapRange number number_zero

private theorem finite_lower (c : Coeff) : {d | encoded d ≤ encoded c}.Finite := by
  apply Set.Finite.of_injOn (t := Icc 0 (encoded c)) (f := encoded)
  · exact fun d hd ↦ ⟨fun _ ↦ Nat.zero_le _, hd⟩
  · exact (Finsupp.mapRange_injective number number_zero number_injective).injOn
  · exact Set.finite_Icc _ _

private def lowerValues (q : ℚ) : Set ℝ :=
  (Rat.cast : ℚ → ℝ) '' {r | number r < number q}

private theorem closed_lowerValues (q : ℚ) : IsClosed (lowerValues q) := by
  exact (((Set.finite_Iio (number q)).preimage number_injective.injOn).image
    (Rat.cast : ℚ → ℝ)).isClosed

private theorem mem_lowerValues (q r : ℚ) : (r : ℝ) ∈ lowerValues q ↔ number r < number q := by
  simp [lowerValues]

private abbrev D := range step

private def patch (c : Coeff) : Set D :=
  ⋂ i ∈ c.support, {f : D | readCoeff i f.val ∉ lowerValues (c i)}

private theorem open_patch (c : Coeff) : IsOpen (patch c) := by
  apply c.support.finite_toSet.isOpen_biInter
  intro i _
  exact (closed_lowerValues (c i)).isOpen_compl.preimage
    ((continuous_readCoeff i).comp continuous_subtypeVal)

private theorem patch_iff (c d : Coeff) :
    (⟨step d, mem_range_self d⟩ : D) ∈ patch c ↔ encoded c ≤ encoded d := by
  simp only [patch, mem_iInter, mem_ofPred_eq, readCoeff_step, mem_lowerValues, not_lt]
  constructor
  · intro h i
    by_cases hi : i ∈ c.support
    · exact h i hi
    · simp [encoded, Finsupp.notMem_support_iff.mp hi, number_zero]
  · exact fun h i _ ↦ h i

private theorem metacompact_steps : MetacompactSpace D := by
  classical
  constructor
  intro U hUo hU
  have hchoose (c : Coeff) : ∃ V ∈ U, (⟨step c, mem_range_self c⟩ : D) ∈ V := by
    apply mem_sUnion.mp
    rw [hU]
    trivial
  choose member hmem hpt using hchoose
  let V (c : Coeff) := member c ∩ patch c
  refine ⟨range V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨c, rfl⟩
    exact (hUo _ (hmem c)).inter (open_patch c)
  · apply eq_univ_of_forall
    rintro ⟨_, c, rfl⟩
    exact mem_sUnion.mpr ⟨V c, mem_range_self c, hpt c, (patch_iff c c).mpr le_rfl⟩
  · rintro ⟨_, d, rfl⟩
    apply Set.Finite.of_injOn (f := Subtype.val) _ Subtype.val_injective.injOn
      ((finite_lower d).image V)
    rintro ⟨_, c, rfl⟩ hc
    exact ⟨c, (patch_iff c d).mp hc.2, rfl⟩
  · rintro _ ⟨c, rfl⟩
    exact ⟨member c, hmem c, inter_subset_left⟩

/-- Rational step functions form a dense metacompact subspace of the ordinal function space. -/
theorem proved : CpTheoryAndFunctionSpaces.CpOmegaOnePlusOneDenseMetacompactSubspace :=
  ⟨D, dense_steps, metacompact_steps⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2719
