/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.PsiCode
import TopologyByExample.OpenProblems.Resolved.PsiCard
import TopologyByExample.OpenProblems.Resolved.PsiPerturb
import TopologyByExample.OpenProblems.Resolved.PsiSparse

/-!
# Uniform ψ-separability under the two Lindelöf Σ hypotheses

This answers Problem 11 in V. V. Tkachuk, *Cₚ-theory in 2022*.
We use the Lindelöf Σ property of the function space for the separating
system, and the Lindelöf Σ property of X for the cardinal bound and for
Lindelöfness of the square. The paired evaluations supplied by the system
are used to encode each uniform approximation.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Function
open Cardinal hiding univ
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Resolved.Retractions

namespace TopologyByExample.OpenProblems.Resolved.PsiLabels

variable {X : Type} [TopologicalSpace X]

private theorem countable_domain [Countable X] : IsUniformlyPsiSeparable X := by
  refine ⟨univ, fun f _ he ↦ ⟨f, mem_univ _, fun _ ↦ by simpa using he⟩, character univ ?_⟩
  intro f _
  exact ⟨univ, countable_univ, fun _ _ h ↦ Subtype.ext (funext fun x ↦ h x (mem_univ x))⟩

private theorem small (hX : IsLindelofSigmaSpace X) (x₀ : X)
    (S : System X) (B : Set S.T) (hb : Separates S B) (hc : #B ≤ ℵ₀) :
    IsUniformlyPsiSeparable X := by
  classical
  rcases B.eq_empty_or_nonempty with rfl | hn
  · have : Subsingleton X := ⟨fun x y ↦ hb x y (by simp)⟩
    exact countable_domain
  obtain ⟨a, ha⟩ := (le_aleph0_iff_set_countable.mp hc).exists_eq_range hn
  obtain ⟨c⟩ := card_bound hX (S.fn ∘ a) (fun n ↦ S.continuous_fn (a n))
    (fun x y h ↦ hb x y fun t ht ↦ by
      obtain ⟨i, rfl⟩ := show t ∈ range a by rwa [← ha]
      exact h i)
  have hle : #(CpSpace X) ≤ #ℝ := by
    refine (mk_le_of_injective c.injective).trans_eq ?_
    rw [mk_prod, lift_id, lift_id, ← power_def, mk_nat, mk_real, aleph0_power_aleph0,
      continuum_mul_self]
  obtain ⟨e⟩ := hle
  let d : CpSpace X ↪ (ℕ → Unit) × ℝ :=
    ⟨fun f ↦ (fun _ ↦ (), e f), fun _ _ he ↦ e.injective (congrArg Prod.snd he)⟩
  refine uniform x₀ (fun _ ↦ x₀) (fun _ ↦ x₀) d ?_
  exact fun f n ↦ ⟨f, fun x ↦ by simp only [sub_self, abs_zero]; positivity,
    fun _ _ _ ↦ Subsingleton.elim _ _⟩

private theorem uncountable (hX : IsLindelofSigmaSpace X) (x₀ : X)
    (S : System X) (B : Set S.T) (hb : Separates S B) (hc : ℵ₀ < #B)
    (hmin : ∀ C, Separates S C → #B ≤ #C) :
    IsUniformlyPsiSeparable X := by
  classical
  have := hX.1
  have := square_lindelof hX
  let I := (#B).ord.ToType
  have hi : #I = #B := mk_ord_toType _
  have : Infinite I := by
    by_contra h
    have := not_infinite_iff_finite.mp h
    exact (hc.trans_le hi.ge).not_ge (lt_aleph0_iff_finite.mpr this).le
  obtain ⟨e⟩ := Cardinal.eq.mp hi
  obtain ⟨c⟩ := card_bound hX (fun i ↦ S.fn (e i)) (fun i ↦ S.continuous_fn (e i))
    (fun x y h ↦ hb x y fun t ht ↦ by
      obtain ⟨i, he⟩ := e.surjective ⟨t, ht⟩
      simpa only [he] using h i)
  have hseg (i : I) : #(Iio i) < #I := mk_Iio_lt i (by rw [hi, Ordinal.type_toType])
  obtain ⟨p, hp, ha, hin⟩ := pairs S (hc.trans_le hi.ge) hseg
    (fun C hs ↦ hi.trans_le (hmin C hs))
  refine uniform x₀ (fun i ↦ (p i).1) (fun i ↦ (p i).2) c ?_
  intro f n
  obtain ⟨g, hg, he, hu⟩ := perturb (fun i ↦ (p i).1) (fun i ↦ (p i).2) hp hin
    (sparse ha) (c f).1 f.val f.property (1 / ((n : ℝ) + 1)) (by positivity)
  exact ⟨⟨g, hg⟩, he, hu⟩

/-- TBE-OP-3138 has a positive answer in ZFC. -/
public theorem op3138 : TkachukBothLindelofSigmaCpUniformlyPsiSeparable := by
  intro X _ hX hC
  have := hX.1
  rcases isEmpty_or_nonempty X with h | hx
  · exact countable_domain
  let x₀ := Classical.choice hx
  obtain ⟨_, hn⟩ := exists_network_of_cp hC
  obtain ⟨S⟩ := hn.system_of_t35
  obtain ⟨B, hb, hm⟩ := smallest S
  rcases le_or_gt #B ℵ₀ with hc | hc
  · exact small hX x₀ S B hb hc
  · exact uncountable hX x₀ S B hb hc hm

end TopologyByExample.OpenProblems.Resolved.PsiLabels
