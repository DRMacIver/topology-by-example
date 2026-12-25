/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.BackForth
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Uniform homeomorphisms of spaces of bounded functions do not preserve pseudocompactness

Let `X` be a convergent sequence and let `Y` be the disjoint union of a convergent sequence and an
infinite countable discrete space. The spaces `C_p^*(X)` and `C_p^*(Y)` of bounded continuous real
functions, with the uniformity of pointwise convergence, are uniformly homeomorphic, but `X` is
compact and `Y` is not pseudocompact.

A function on the convergent sequence is given by its limit and a null sequence. So the first
space is the product of the line and the space of null sequences, and the second one is the
product of the line, the space of null sequences and the space of bounded sequences. A uniform
homeomorphism between these spaces comes from a back and forth construction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.BoundedUniform

open QagtPartQ3 UniformPush

private abbrev X := OnePoint ℕ

private abbrev Y := OnePoint ℕ ⊕ ℕ

/-- The sequence belonging to a function on `Y`: the differences to the limit at even places, the
values on the discrete part at odd places. -/
private noncomputable def seqY (f : Y → ℝ) (n : ℕ) : ℝ :=
  if n % 2 = 0 then f (.inl (n / 2 : ℕ)) - f (.inl OnePoint.infty) else f (.inr (n / 2))

private noncomputable def seqX (f : X → ℝ) (n : ℕ) : ℝ := f (n : ℕ) - f OnePoint.infty

private noncomputable def funX (t : ℝ) (x : E) : X → ℝ :=
  fun a ↦ Option.elim (α := ℕ) a t fun n ↦ x n + t

private theorem funX_infty (t : ℝ) (x : E) : funX t x OnePoint.infty = t := rfl

private theorem funX_coe (t : ℝ) (x : E) (n : ℕ) : funX t x n = x n + t := rfl

private noncomputable def funY (t : ℝ) (x : E) : Y → ℝ :=
  Sum.elim (funX t fun n ↦ x (2 * n)) fun n ↦ x (2 * n + 1)

private def evens : Set ℕ := {n | n % 2 = 0}

private theorem good_univ {x : E} : x ∈ Good univ ↔ Tendsto x cofinite (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  simp only [Good, mem_univ, true_and, not_true_eq_false, false_implies, implies_true,
    exists_const, and_true, mem_ofPred_eq, eventually_cofinite, Real.dist_eq, sub_zero, not_lt]

private theorem good_evens {x : E} : x ∈ Good evens ↔
    (fun n ↦ x (2 * n)) ∈ Good univ ∧ ∃ l : ℕ, ∀ n, |x (2 * n + 1)| ≤ l := by
  constructor
  · rintro ⟨h1, l, hl⟩
    refine ⟨⟨fun ε hε ↦ ?_, 0, fun i hi ↦ absurd (mem_univ i) hi⟩, l, fun n ↦ hl _ ?_⟩
    · refine ((h1 ε hε).preimage (f := fun n ↦ 2 * n) ?_).subset fun n hn ↦
        ⟨show 2 * n % 2 = 0 by omega, hn.2⟩
      exact fun a _ b _ h ↦ by
        have h : 2 * a = 2 * b := h
        omega
    · change ¬ (2 * n + 1) % 2 = 0
      omega
  · rintro ⟨⟨h1, -⟩, l, hl⟩
    refine ⟨fun ε hε ↦ ((h1 ε hε).image fun n ↦ 2 * n).subset ?_, l, fun i hi ↦ ?_⟩
    · rintro i ⟨hi, hx⟩
      have hi : i % 2 = 0 := hi
      have he : 2 * (i / 2) = i := by omega
      exact ⟨i / 2, ⟨mem_univ _, by dsimp only; rwa [he]⟩, he⟩
    · have hi : ¬ i % 2 = 0 := hi
      have he : 2 * (i / 2) + 1 = i := by omega
      rw [← he]
      exact hl _

private theorem continuous_iff_seqX {f : X → ℝ} : Continuous f ↔ seqX f ∈ Good univ := by
  rw [good_univ, OnePoint.continuous_iff_from_discrete]
  constructor
  · intro h
    have := h.sub_const (f OnePoint.infty)
    rwa [sub_self] at this
  · intro h
    have := h.add_const (f OnePoint.infty)
    simpa only [seqX, sub_add_cancel, zero_add] using this

private theorem seqX_funX (t : ℝ) (x : E) : seqX (funX t x) = x :=
  funext fun n ↦ add_sub_cancel_right (x n) t

private theorem funX_seqX (f : X → ℝ) : funX (f OnePoint.infty) (seqX f) = f := by
  funext a
  induction a using OnePoint.rec with
  | infty => rfl
  | coe n => exact sub_add_cancel _ _

private theorem bounded_of_continuous {f : X → ℝ} (hf : Continuous f) :
    ∃ M : ℝ, ∀ x, |f x| ≤ M := by
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn hf.continuousOn
  exact ⟨M, fun x ↦ hM x (mem_univ x)⟩

private theorem seqY_funY (t : ℝ) (x : E) : seqY (funY t x) = x := by
  funext n
  by_cases h : n % 2 = 0
  · have he : 2 * (n / 2) = n := by omega
    rw [seqY, ite_eq_left h]
    change x (2 * (n / 2)) + t - t = x n
    rw [he, add_sub_cancel_right]
  · have he : 2 * (n / 2) + 1 = n := by omega
    rw [seqY, ite_eq_right h]
    change x (2 * (n / 2) + 1) = x n
    rw [he]

private theorem seqY_even (f : Y → ℝ) : (fun n ↦ seqY f (2 * n)) = seqX fun a ↦ f (.inl a) := by
  funext n
  have h1 : 2 * n % 2 = 0 := by omega
  have h2 : 2 * n / 2 = n := by omega
  simp only [seqY, h1, h2, ite_true, seqX]

private theorem seqY_odd (f : Y → ℝ) (n : ℕ) : seqY f (2 * n + 1) = f (.inr n) := by
  have h1 : ¬ (2 * n + 1) % 2 = 0 := by omega
  have h2 : (2 * n + 1) / 2 = n := by omega
  simp only [seqY, h1, h2, ite_false]

private theorem funY_seqY (f : Y → ℝ) : funY (f (.inl OnePoint.infty)) (seqY f) = f := by
  funext a
  rcases a with a | n
  · change funX _ (fun n ↦ seqY f (2 * n)) a = _
    rw [seqY_even]
    exact congrFun (funX_seqX fun a ↦ f (.inl a)) a
  · exact seqY_odd f n

private theorem seqY_mem {f : Y → ℝ} (hf : Continuous f) (hb : ∃ M : ℝ, ∀ y, |f y| ≤ M) :
    seqY f ∈ Good evens := by
  obtain ⟨M, hM⟩ := hb
  obtain ⟨l, hl⟩ := exists_nat_ge M
  refine good_evens.2 ⟨?_, l, fun n ↦ ?_⟩
  · rw [seqY_even]
    exact continuous_iff_seqX.1 (hf.comp continuous_inl)
  · rw [seqY_odd]
    exact (hM _).trans hl

private theorem funX_mem {t : ℝ} {x : E} (hx : x ∈ Good univ) : Continuous (funX t x) :=
  continuous_iff_seqX.2 (by rwa [seqX_funX])

private theorem funY_mem {t : ℝ} {x : E} (hx : x ∈ Good evens) :
    Continuous (funY t x) ∧ ∃ M : ℝ, ∀ y, |funY t x y| ≤ M := by
  obtain ⟨h1, l, hl⟩ := good_evens.1 hx
  have h2 := funX_mem (t := t) h1
  obtain ⟨M, hM⟩ := bounded_of_continuous h2
  refine ⟨h2.sumElim continuous_of_discreteTopology, max M l, ?_⟩
  rintro (a | n)
  · exact (hM a).trans (le_max_left _ _)
  · exact (hl n).trans (le_max_right _ _)

section Uniform

private theorem uc_seqX : UniformContinuous seqX :=
  uniformContinuous_pi.2 fun _ ↦ (uc_apply _).sub (uc_apply _)

private theorem uc_seqY : UniformContinuous seqY := uniformContinuous_pi.2 fun n ↦ by
  by_cases h : n % 2 = 0
  · simp only [seqY, h, ite_true]
    exact (uc_apply _).sub (uc_apply _)
  · simp only [seqY, h, ite_false]
    exact uc_apply _

private theorem uc_funX : UniformContinuous fun p : ℝ × E ↦ funX p.1 p.2 := by
  refine uniformContinuous_pi.2 fun a ↦ ?_
  induction a using OnePoint.rec with
  | infty => exact uniformContinuous_fst
  | coe n => exact ((uc_apply n).comp uniformContinuous_snd).add uniformContinuous_fst

private theorem uc_funY : UniformContinuous fun p : ℝ × E ↦ funY p.1 p.2 := by
  refine uniformContinuous_pi.2 fun a ↦ ?_
  rcases a with a | n
  · have h : UniformContinuous fun p : ℝ × E ↦ (p.1, fun n ↦ p.2 (2 * n)) :=
      uniformContinuous_fst.prodMk
        (uniformContinuous_pi.2 fun n ↦ (uc_apply (2 * n)).comp uniformContinuous_snd)
    exact (uc_apply a).comp (uc_funX.comp h)
  · exact (uc_apply (2 * n + 1)).comp uniformContinuous_snd

/-- Uniform continuity between powers of the line in terms of finitely many coordinates. -/
private theorem exists_finset {ι ι' : Type} {Φ : (ι → ℝ) → ι' → ℝ} (hΦ : UniformContinuous Φ)
    (F : Finset ι') {ε : ℝ} (hε : 0 < ε) : ∃ (A : Finset ι) (δ : ℝ), 0 < δ ∧
      ∀ f g : ι → ℝ, (∀ x ∈ A, |f x - g x| < δ) → ∀ y ∈ F, |Φ f y - Φ g y| < ε := by
  have h1 : ∀ᶠ p in uniformity (ι → ℝ), ∀ y ∈ F, |Φ p.1 y - Φ p.2 y| < ε :=
    (Filter.eventually_all_finset F).2 fun y _ ↦
      ((uc_apply y).comp hΦ) (Metric.dist_mem_uniformity hε)
  have h2 := Filter.HasBasis.iInf' fun i : ι ↦
    (Metric.uniformity_basis_dist (α := ℝ)).comap fun p : (ι → ℝ) × (ι → ℝ) ↦ (p.1 i, p.2 i)
  rw [Pi.uniformity] at h1
  obtain ⟨⟨I, d⟩, ⟨hI, hd⟩, hsub⟩ := h2.mem_iff.1 h1
  have h3 : ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ i ∈ I, δ < d i := (Filter.eventually_all_finite hI).2
    fun i hi ↦ mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (hd i hi))
  obtain ⟨δ, hδ, hδ0⟩ := (h3.and self_mem_nhdsWithin).exists
  refine ⟨hI.toFinset, δ, hδ0, fun f g hfg ↦ ?_⟩
  refine hsub (a := (f, g)) (mem_iInter₂.2 fun i hi ↦ ?_)
  exact (hfg i (hI.mem_toFinset.2 hi)).trans (hδ i hi)

end Uniform

private theorem areUnifHomeo : AreCpBoundedUnifHomeo X Y := by
  have he : evens.Infinite := infinite_of_injective_forall_mem (f := fun n : ℕ ↦ 2 * n)
    (fun a b h ↦ by
      have h : 2 * a = 2 * b := h
      omega) fun n ↦ show 2 * n % 2 = 0 by omega
  obtain ⟨H, hH⟩ := exists_uniformEquiv infinite_univ he
  have h1 (f : CpBounded X) : H (seqX f.val.val) ∈ Good evens :=
    (hH _).1 (continuous_iff_seqX.1 f.val.property)
  have h2 (g : CpBounded Y) : H.symm (seqY g.val.val) ∈ Good univ :=
    (hH _).2 (by rw [H.apply_symm_apply]; exact seqY_mem g.val.property g.property)
  let h : CpBounded X ≃ CpBounded Y :=
    { toFun f := ⟨⟨funY (f.val.val OnePoint.infty) (H (seqX f.val.val)), (funY_mem (h1 f)).1⟩,
        (funY_mem (h1 f)).2⟩
      invFun g := ⟨⟨funX (g.val.val (.inl OnePoint.infty)) (H.symm (seqY g.val.val)),
        funX_mem (h2 g)⟩, bounded_of_continuous (funX_mem (h2 g))⟩
      left_inv f := by
        refine Subtype.ext (Subtype.ext ?_)
        change funX (f.val.val OnePoint.infty) (H.symm (seqY (funY (f.val.val OnePoint.infty)
          (H (seqX f.val.val))))) = _
        rw [seqY_funY, H.symm_apply_apply, funX_seqX]
      right_inv g := by
        refine Subtype.ext (Subtype.ext ?_)
        change funY (g.val.val (.inl OnePoint.infty))
          (H (seqX (funX (g.val.val (.inl OnePoint.infty)) (H.symm (seqY g.val.val))))) = _
        rw [seqX_funX, H.apply_symm_apply, funY_seqY] }
  refine ⟨h, fun F ε hε ↦ ?_, fun F ε hε ↦ ?_⟩
  · have hu : UniformContinuous fun f : X → ℝ ↦ funY (f OnePoint.infty) (H (seqX f)) :=
      uc_funY.comp ((uc_apply _).prodMk (H.uniformContinuous.comp uc_seqX))
    obtain ⟨A, δ, hδ, hA⟩ := exists_finset hu F hε
    exact ⟨A, δ, hδ, fun f g hfg ↦ hA _ _ hfg⟩
  · have hu : UniformContinuous fun g : Y → ℝ ↦
        funX (g (.inl OnePoint.infty)) (H.symm (seqY g)) :=
      uc_funX.comp ((uc_apply _).prodMk (H.symm.uniformContinuous.comp uc_seqY))
    obtain ⟨A, δ, hδ, hA⟩ := exists_finset hu F hε
    exact ⟨A, δ, hδ, fun f g hfg ↦ hA _ _ hfg⟩

/-- **TBE-OP-1080**, negative answer. -/
theorem op1080 : ¬ TkachukCpBoundedUnifHomeoPreservesPseudocompact := fun h ↦ by
  have h1 := h X Y inferInstance inferInstance areUnifHomeo
  have hX : PseudocompactSpace X := ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩
  obtain ⟨M, hM⟩ := (h1.1 hX).bddAbove_and_bddBelow_range
    ⟨Sum.elim (fun _ : X ↦ (0 : ℝ)) (fun n : ℕ ↦ (n : ℝ)),
      continuous_const.sumElim continuous_of_discreteTopology⟩ |>.1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  exact hn.not_ge (hM ⟨.inr n, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.BoundedUniform

end
