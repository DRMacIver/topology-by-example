/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import TopologyByExample.Axioms.Diamond
import TopologyByExample.Theorems.BorelGuesses.LeastNumber

/-!
# Sequences of bits which no Borel sequence guesses

Let `A γ`, for `γ < ω₁`, be Borel sets of reals. Each real `b` gives a sequence of `ω₁` bits, whose
`γ`-th bit says whether `b` belongs to `A γ`. The principle says that, whatever the sets `A γ`, some
sequence of `ω₁` bits is not given by any real. It follows from `𝔠 < 2 ^ ℵ₁`.

The principle implies a stronger form, in which the prediction of the bit at `δ` may use the earlier
bits, and in which the prediction fails above each countable ordinal. For the proof, a real codes a
countable set of ordinals, the bits at these ordinals and another real `r`. The other bits are
determined by recursion, each as the opposite of the bit predicted from `r` and the earlier bits. If
each sequence of bits were predicted wrongly at all large `δ`, for some `r`, then each sequence
would be given by a code.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample

/-- **Borel guesses are missed.** For each sequence of `ω₁` Borel sets of reals there is a sequence
of `ω₁` bits such that, for each real `b`, some bit differs from the truth value of `b ∈ A γ`. -/
@[expose] def BorelGuessesMissed : Prop :=
  ∀ A : OrdinalCombinatorics.OmegaOne → Set (ℕ → Bool), (∀ γ, MeasurableSet (A γ)) →
    ∃ g : OrdinalCombinatorics.OmegaOne → Bool, ∀ b, ∃ γ, ¬ (g γ = true ↔ b ∈ A γ)

private theorem mk_omegaOne : #OrdinalCombinatorics.OmegaOne = ℵ₁ := by
  simp [OrdinalCombinatorics.OmegaOne, RudinDowker.Index]

/-- **`𝔠 < 2 ^ ℵ₁` implies that Borel guesses are missed**: there are more sequences of bits than
reals. -/
theorem borelGuessesMissed_of_continuum_lt (h : (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁) :
    BorelGuessesMissed := by
  classical
  intro A _
  by_contra! hno
  choose b hb using hno
  have hinj : Function.Injective b := fun g g' he ↦ funext fun γ ↦
    Bool.eq_iff_iff.mpr ((hb g γ).trans (he ▸ (hb g' γ).symm))
  have := mk_le_of_injective hinj
  rw [← power_def, ← power_def, mk_bool, mk_nat, mk_omegaOne, two_power_aleph0] at this
  exact this.not_gt h

namespace BorelGuessesMissed

variable (h : BorelGuessesMissed) {W K : Type}

include h

/-- The principle for sets of codes in any uncountable standard Borel space and for any index set of
size `ℵ₁`. -/
theorem exists_bits (hW : #W = ℵ₁) [MeasurableSpace K] [StandardBorelSpace K] [Uncountable K]
    (G : K → W → Bool) (hG : ∀ γ, Measurable fun k ↦ G k γ) : ∃ g : W → Bool, ∀ k, G k ≠ g := by
  obtain ⟨e⟩ := Cardinal.eq.mp (mk_omegaOne.trans hW.symm)
  let φ : K ≃ᵐ (ℕ → Bool) :=
    PolishSpace.measurableEquivNatBoolOfNotCountable (not_countable_iff.mpr inferInstance)
  obtain ⟨g, hg⟩ := h (fun γ ↦ {b | G (φ.symm b) (e γ) = true}) fun γ ↦
    ((hG (e γ)).comp φ.symm.measurable) (measurableSet_singleton true)
  refine ⟨g ∘ e.symm, fun k hk ↦ ?_⟩
  obtain ⟨γ, hγ⟩ := hg (φ k)
  exact hγ (by simp [hk])

/-- **Guessing one bit.** Let `F δ g r` be a Borel statement about a sequence `g` of bits and a real
`r`, for each `δ`, which depends only on the bits of `g` before `δ`. If Borel guesses are missed,
then for some `g` the bit at `δ` is the truth value of `F δ g r` for unboundedly many `δ`, whatever
`r` is. -/
theorem exists_guess [LinearOrder W] [WellFoundedLT W] (hW : #W = ℵ₁)
    (hc : ∀ a : W, (Iic a).Countable) {R : Type} [MeasurableSpace R] [StandardBorelSpace R]
    (F : W → (W → Bool) → R → Prop) (hm : ∀ δ, Measurable fun p : (W → Bool) × R ↦ F δ p.1 p.2)
    (hF : ∀ δ g g' r, (∀ β < δ, g β = g' β) → (F δ g r ↔ F δ g' r)) :
    ∃ g : W → Bool, ∀ r b, ∃ δ, b < δ ∧ (F δ g r ↔ g δ = true) := by
  classical
  by_contra! hno
  have hne : Nonempty R := ⟨(hno fun _ ↦ true).choose⟩
  obtain ⟨x⟩ : Nonempty (W ↪ (ℕ → Bool)) := Cardinal.le_def _ _ |>.mp
    (hW.trans_le (by simpa using aleph_one_le_continuum))
  let K := (ℕ → ℕ → Bool) × (ℕ → Bool) × R
  -- the sequence with the code `k`
  let step (k : K) (δ : W) (f : ∀ β < δ, Bool) : Bool :=
    decide ((∃ n, k.1 n = x δ ∧ k.2.1 n = true) ∨ (¬ ∃ n, k.1 n = x δ) ∧
      ¬ F δ (fun β ↦ if hβ : β < δ then f β hβ else false) k.2.2)
  let G (k : K) : W → Bool := wellFounded_lt.fix (step k)
  have hG (k : K) (δ : W) : G k δ = step k δ fun β _ ↦ G k β := wellFounded_lt.fix_eq _ _
  have hGm (δ : W) : Measurable fun k ↦ G k δ := by
    induction δ using WellFoundedLT.induction with
    | ind δ ih =>
      have hx (n : ℕ) : Measurable fun k : K ↦ k.1 n = x δ :=
        BorelGuesses.measurable_eq (show Measurable fun k : K ↦ k.1 n from
          (measurable_pi_apply n).comp measurable_fst) (x δ)
      have hv (n : ℕ) : Measurable fun k : K ↦ k.2.1 n = true :=
        BorelGuesses.measurable_eq (show Measurable fun k : K ↦ k.2.1 n from
          (measurable_pi_apply n).comp (measurable_fst.comp measurable_snd)) true
      have hr : Measurable fun k : K ↦
          ((fun β ↦ if β < δ then G k β else false : W → Bool), k.2.2) := by
        refine (measurable_pi_iff.mpr fun β ↦ ?_).prodMk (measurable_snd.comp measurable_snd)
        by_cases hβ : β < δ
        · simpa [hβ] using ih β hβ
        · simp [hβ]
      have hp : Measurable fun k : K ↦ (∃ n, k.1 n = x δ ∧ k.2.1 n = true) ∨
          (¬ ∃ n, k.1 n = x δ) ∧ ¬ F δ (fun β ↦ if β < δ then G k β else false) k.2.2 :=
        (Measurable.exists fun n ↦ (hx n).and (hv n)).or
          ((Measurable.exists hx).not.and ((hm δ).comp hr).not)
      refine measurable_to_bool ?_
      convert measurableSet_setOfPred.mpr hp using 1
      ext k
      change G k δ = true ↔ _
      rw [hG]
      exact decide_eq_true_iff
  have : Uncountable K := by
    have : Uncountable (ℕ → Bool) := by
      rw [← aleph0_lt_mk_iff, ← power_def, mk_bool, mk_nat, two_power_aleph0]
      exact aleph0_lt_continuum
    infer_instance
  obtain ⟨g, hg⟩ := h.exists_bits hW G hGm
  obtain ⟨r, b, hrb⟩ := hno g
  obtain ⟨u, hu⟩ := (hc b).exists_eq_range ⟨b, le_rfl⟩
  have hub {β : W} : β ≤ b ↔ ∃ n, u n = β := (Set.ext_iff.mp hu β : _)
  refine hg (fun n ↦ x (u n), fun n ↦ g (u n), r) (funext fun δ ↦ ?_)
  induction δ using WellFoundedLT.induction with
  | ind δ ih =>
    rw [hG]
    refine Bool.eq_iff_iff.mpr (decide_eq_true_iff.trans ?_)
    simp only [x.injective.eq_iff]
    rcases le_or_gt δ b with hδ | hδ
    · obtain ⟨n, rfl⟩ := hub.mp hδ
      constructor
      · rintro (⟨m, hm, h⟩ | ⟨h, -⟩)
        exacts [hm ▸ h, (h ⟨n, rfl⟩).elim]
      · exact fun h ↦ Or.inl ⟨n, rfl, h⟩
    · have hno' : ¬ ∃ n, u n = δ := fun h ↦ (hub.mpr h).not_gt hδ
      have he : F δ (fun β ↦ if _ : β < δ then
          G (fun n ↦ x (u n), fun n ↦ g (u n), r) β else false) r ↔ F δ g r :=
        hF δ _ _ r fun β hβ ↦ by simpa [hβ] using ih β hβ
      have h := hrb δ hδ
      constructor
      · rintro (⟨n, hn, -⟩ | ⟨-, hF'⟩)
        · exact (hno' ⟨n, hn⟩).elim
        · have := he.not.mp hF'
          tauto
      · intro hgδ
        refine Or.inr ⟨hno', he.not.mpr ?_⟩
        tauto

end BorelGuessesMissed

end TopologyByExample
