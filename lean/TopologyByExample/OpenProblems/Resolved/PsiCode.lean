/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.SparseTwin023
import Mathlib.Analysis.Real.Cardinality

/-!
# Uniform approximation by functions with countable identifying sets

A target function has a code consisting of a sequence of pair indices
and a real number. First perturb the function slightly, making the signed
differences on its designated pairs unique. Then shift it by a small
constant so that the value at a fixed point records those differences,
the real number and the precision. Comparing on the designated pairs
recovers the index sequence, hence the target and its approximation.

The small shift uses the construction from TBE-OP-2762 with a larger
parameter set and David R. MacIver's Novák recursion.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Function
open Cardinal hiding univ
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.PsiLabels

private noncomputable abbrev err (n : ℕ) := 1 / ((n : ℝ) + 1)

private abbrev Signal := ℝ × ℕ × ℝ × (ℕ → ℝ)

private theorem tags : ∃ tag : Signal → ℝ, Injective tag ∧
    ∀ v, tag v ∈ Ioo v.1 (v.1 + err v.2.1) := by
  classical
  have he : #(ℕ → ℝ) = 𝔠 := by rw [← power_def, mk_nat, mk_real, continuum_power_aleph0]
  have hp : #Signal = 𝔠 := by
    simp only [Signal, mk_prod, lift_id, he, mk_real, mk_nat, continuum_mul_self,
      aleph0_mul_continuum]
  obtain ⟨e⟩ : Nonempty (Signal ≃ NovakRecursion.Index 𝔠) :=
    Cardinal.eq.mp (hp.trans (mk_ord_toType 𝔠).symm)
  let C (a : NovakRecursion.Index 𝔠) :=
    Ioo (e.symm a).1 ((e.symm a).1 + err (e.symm a).2.1)
  have hc (a) : 𝔠 ≤ #(C a) :=
    (mk_Ioo_real (lt_add_of_pos_right _ Nat.one_div_pos_of_nat)).ge
  let j := NovakRecursion.points 𝔠 aleph0_lt_continuum.le id C hc
  exact ⟨j ∘ e, (NovakRecursion.points_injective _ _ _ _ _).comp e.injective,
    fun p ↦ by simpa only [Function.comp_apply, j, C, Equiv.symm_apply_apply] using
      (NovakRecursion.points_spec _ aleph0_lt_continuum.le id _ hc (e p)).1⟩

variable {X I : Type} [TopologicalSpace X]

/-- A countable set of distinguishing evaluations suffices at each point. -/
public theorem character (D : Set (CpSpace X))
    (hD : ∀ f ∈ D, ∃ A : Set X, A.Countable ∧
      ∀ g ∈ D, (∀ x ∈ A, f.val x = g.val x) → f = g) :
    topPseudocharacter D ≤ ℵ₀ := by
  unfold topPseudocharacter
  refine ciSup_le' fun f ↦ ?_
  obtain ⟨A, hc, h⟩ := hD _ f.property
  have hg : IsGδ ({f} : Set D) := by
    let F (x : X) : D → ℝ := fun g ↦ g.val.val x
    have hF (x) : Continuous (F x) :=
      (continuous_apply x).comp (continuous_subtypeVal.comp continuous_subtypeVal)
    have he : ({f} : Set D) = ⋂ x ∈ A, F x ⁻¹' {F x f} := by
      ext g
      refine ⟨fun hg ↦ ?_, fun hg ↦ ?_⟩
      · rw [mem_singleton_iff.mp hg]
        exact mem_iInter₂.mpr fun _ _ ↦ rfl
      · exact Subtype.ext (h _ g.property fun x hx ↦
          (show F x g = F x f from mem_iInter₂.mp hg x hx).symm).symm
    rw [he]
    exact IsGδ.biInter hc fun x _ ↦ isClosed_singleton.isGδ.preimage (hF x)
  obtain ⟨T, ho, hc, he⟩ := hg
  have hm : #T ∈ {κ : Cardinal | ∃ U : Set (Set D), (∀ V ∈ U, IsOpen V) ∧
      ⋂₀ U = {f} ∧ #U = κ} := ⟨T, ho, he.symm, rfl⟩
  exact (csInf_le' hm).trans hc.le_aleph0

/-- Encoding a target by signed differences and a single tagged value. -/
public theorem uniform (x₀ : X) (p q : I → X)
    (c : CpSpace X ↪ (ℕ → I) × ℝ)
    (hp : ∀ (f : CpSpace X) (n : ℕ), ∃ g : CpSpace X,
      (∀ x, |g.val x - f.val x| < 1 / ((n : ℝ) + 1)) ∧
      ∀ m i, g.val (p ((c f).1 m)) - g.val (q ((c f).1 m)) = g.val (p i) - g.val (q i) →
        (c f).1 m = i) :
    IsUniformlyPsiSeparable X := by
  classical
  obtain ⟨tag, ht, htag⟩ := tags
  choose g hg hd using hp
  let v (f : CpSpace X) (n : ℕ) : Signal :=
    ((g f n).val x₀, n, (c f).2,
      fun m ↦ (g f n).val (p ((c f).1 m)) - (g f n).val (q ((c f).1 m)))
  let u (f : CpSpace X) (n : ℕ) : CpSpace X :=
    ⟨fun x ↦ (g f n).val x + (tag (v f n) - (g f n).val x₀),
      (g f n).property.add continuous_const⟩
  have hu (f n) : (u f n).val x₀ = tag (v f n) := by simp [u]
  have diff (f n i) : (u f n).val (p i) - (u f n).val (q i) =
      (g f n).val (p i) - (g f n).val (q i) := by simp [u]
  let D := {w | ∃ f n, w = u f n}
  refine ⟨D, ?_, character D ?_⟩
  · intro f ε he
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos he)
    refine ⟨u f n, ⟨f, n, rfl⟩, fun x ↦ ?_⟩
    have h₁ : (g f n).val x₀ < tag (v f n) := (htag (v f n)).1
    have h₂ : tag (v f n) < (g f n).val x₀ + err n := (htag (v f n)).2
    change err n < ε / 2 at hn
    change |(g f n).val x + (tag (v f n) - (g f n).val x₀) - f.val x| < ε
    rw [abs_lt]
    constructor <;> linarith [(abs_lt.mp (hg f n x)).1, (abs_lt.mp (hg f n x)).2]
  · rintro _ ⟨f, n, rfl⟩
    let a := (c f).1
    refine ⟨insert x₀ (range (p ∘ a) ∪ range (q ∘ a)),
      ((countable_range _).union (countable_range _)).insert _, ?_⟩
    rintro _ ⟨f', n', rfl⟩ h
    have h₀ := h x₀ (mem_insert _ _)
    rw [hu, hu] at h₀
    have hv := ht h₀
    have hnn : n = n' := congrArg (fun w : Signal ↦ w.2.1) hv
    subst n'
    have hff : f = f' := by
      apply c.injective
      refine Prod.ext (funext fun m ↦ ?_) (congrArg (fun w : Signal ↦ w.2.2.1) hv)
      symm
      apply hd f' n m
      calc
        _ = (v f n).2.2.2 m := congrArg (fun w : Signal ↦ w.2.2.2 m) hv.symm
        _ = (u f n).val (p (a m)) - (u f n).val (q (a m)) := (diff f n (a m)).symm
        _ = (u f' n).val (p (a m)) - (u f' n).val (q (a m)) :=
          congrArg₂ (· - ·) (h _ (Or.inr (Or.inl ⟨m, rfl⟩))) (h _ (Or.inr (Or.inr ⟨m, rfl⟩)))
        _ = _ := diff f' n _
    rw [hff]

end TopologyByExample.OpenProblems.Resolved.PsiLabels
