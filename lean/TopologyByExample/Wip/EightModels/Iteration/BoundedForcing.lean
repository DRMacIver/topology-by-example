/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.UltraNames
import TopologyByExample.Forcing.Miller.Uniform

/-!
# Forcing for formulas with quantifiers over ground sets

We consider formulas about a generic filter `G` and sets of the ground model. The atoms say that
`x ∈ y`, and that `x` belongs to the set `{x | ∃ r ∈ G, (x, r) ∈ y}` named by `y`, or by a
distinguished set `K`. Every quantifier ranges over the elements of a set of the ground model.
Quantifiers over the natural numbers or over
the sets of natural numbers of the extension are of this kind, since the latter have names in a set
of the ground model.

The forcing relation for these formulas is given by a formula in which all quantifiers are bounded
by the poset and by the parameters. So it does not mention the model, and it has the same meaning in
all models which contain the poset and the parameters. This is used for the tasks in an iteration.

* `Fm`, `Fm.Holds`, `Fm.Forces`: the formulas, their truth, and the forcing relation.
* `Fm.definable_forces`: the forcing relation is definable, uniformly in the poset.
* `Fm.holds_iff`: the truth lemma.
* `Fm.forces_iff`: a formula is forced if and only if it holds for all generic filters.

The application follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

/-- Infinitely many arguments of a definable relation can be replaced by parameters. -/
theorem definablePred_params {M : Set ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : DefinablePred M P) (k : ℕ) {c : ℕ → ZFSet.{u}} (hc : ∀ i, c i ∈ M) :
    DefinablePred M fun ρ ↦ P fun i ↦ if i < k then ρ i else c (i - k) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨φ.reindex fun n ↦ if n % 2 = 0 then if n / 2 < k then n else 2 * (2 * (n / 2 - k)) + 1
    else 2 * (2 * (n / 2) + 1) + 1, interleave c σ, fun i ↦ ?_, fun ρ hρ ↦ ?_⟩
  · rcases Nat.even_or_odd' i with ⟨j, rfl | rfl⟩
    · rw [interleave_even]; exact hc j
    · rw [interleave_odd]; exact hσ j
  · rw [realize_reindex]
    beta_reduce
    rw [h _ fun i ↦ ?_]
    · refine iff_of_eq (congrArg _ (funext fun n ↦ ?_))
      rcases Nat.even_or_odd' n with ⟨j, rfl | rfl⟩
      · have h1 : 2 * j % 2 = 0 := by omega
        have h2 : 2 * j / 2 = j := by omega
        simp only [Function.comp_apply, h1, h2, ite_true, interleave_even]
        split_ifs
        · rw [interleave_even]
        · rw [interleave_odd, interleave_even]
      · have h1 : ¬ (2 * j + 1) % 2 = 0 := by omega
        have h2 : (2 * j + 1) / 2 = j := by omega
        simp only [Function.comp_apply, h1, h2, ite_false, interleave_odd]
    · split_ifs
      · exact hρ i
      · exact hc _

/-- Formulas with quantifiers over the elements of sets of the ground model. Variables are numbered
from the innermost quantifier. -/
inductive Fm : Type
  /-- The `i`-th set belongs to the `j`-th one. -/
  | mem (i j : ℕ)
  /-- The `i`-th set belongs to the set named by the `j`-th one. -/
  | val (i j : ℕ)
  /-- The `i`-th set belongs to the set named by the distinguished name `K`. -/
  | dist (i : ℕ)
  /-- Negation. -/
  | not (φ : Fm)
  /-- Conjunction. -/
  | and (φ ψ : Fm)
  /-- There is an element of the `i`-th set. -/
  | ex (i : ℕ) (φ : Fm)

namespace Fm

/-- Truth of a formula for the filter `G`. -/
@[expose] def Holds (G : Set ZFSet.{u}) (K : ZFSet.{u}) : Fm → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, ρ => ρ i ∈ ρ j
  | .val i j, ρ => ∃ r ∈ G, ZFSet.pair (ρ i) r ∈ ρ j
  | .dist i, ρ => ∃ r ∈ G, ZFSet.pair (ρ i) r ∈ K
  | .not φ, ρ => ¬ Holds G K φ ρ
  | .and φ ψ, ρ => Holds G K φ ρ ∧ Holds G K ψ ρ
  | .ex i φ, ρ => ∃ x ∈ ρ i, Holds G K φ (envCons x ρ)

/-- The forcing relation for the poset `P` with the order `le`. -/
@[expose] def Forces (P le K : ZFSet.{u}) : Fm → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, _, ρ => ρ i ∈ ρ j
  | .val i j, p, ρ => ∀ q ∈ P, ZFSet.pair q p ∈ le → ∃ r ∈ P, ZFSet.pair r q ∈ le ∧
      ∃ s ∈ P, ZFSet.pair r s ∈ le ∧ ZFSet.pair (ρ i) s ∈ ρ j
  | .dist i, p, ρ => ∀ q ∈ P, ZFSet.pair q p ∈ le → ∃ r ∈ P, ZFSet.pair r q ∈ le ∧
      ∃ s ∈ P, ZFSet.pair r s ∈ le ∧ ZFSet.pair (ρ i) s ∈ K
  | .not φ, p, ρ => ∀ q ∈ P, ZFSet.pair q p ∈ le → ¬ Forces P le K φ q ρ
  | .and φ ψ, p, ρ => Forces P le K φ p ρ ∧ Forces P le K ψ p ρ
  | .ex i φ, p, ρ => ∀ q ∈ P, ZFSet.pair q p ∈ le →
      ∃ r ∈ P, ZFSet.pair r q ∈ le ∧ ∃ x ∈ ρ i, Forces P le K φ r (envCons x ρ)

/-- **The forcing relation is definable**, uniformly in the poset, the condition and the
parameters. -/
theorem definable_forces {M : Set ZFSet.{u}} [TransitiveModel M] (φ : Fm)
    (P le K p : ℕ) (σ : ℕ → ℕ) :
    DefinablePred M fun ρ ↦ Forces (ρ P) (ρ le) (ρ K) φ (ρ p) (ρ ∘ σ) := by
  induction φ generalizing P le K p σ with
  | mem i j => exact .mem nonempty (σ i) (σ j)
  | val i j =>
    exact .ball trans P ((PureDelta0.pair_mem 0 (p + 1) (le + 1)).toDefinablePred.imp
      (.bex trans (P + 1) ((PureDelta0.pair_mem 0 1 (le + 2)).toDefinablePred.and
        (.bex trans (P + 2) ((PureDelta0.pair_mem 1 0 (le + 3)).toDefinablePred.and
          (PureDelta0.pair_mem (σ i + 3) 0 (σ j + 3)).toDefinablePred)))))
  | dist i =>
    exact .ball trans P ((PureDelta0.pair_mem 0 (p + 1) (le + 1)).toDefinablePred.imp
      (.bex trans (P + 1) ((PureDelta0.pair_mem 0 1 (le + 2)).toDefinablePred.and
        (.bex trans (P + 2) ((PureDelta0.pair_mem 1 0 (le + 3)).toDefinablePred.and
          (PureDelta0.pair_mem (σ i + 3) 0 (K + 3)).toDefinablePred)))))
  | and φ ψ hφ hψ => exact (hφ P le K p σ).and (hψ P le K p σ)
  | not φ ih =>
    exact .ball trans P ((PureDelta0.pair_mem 0 (p + 1) (le + 1)).toDefinablePred.imp
      (ih (P + 1) (le + 1) (K + 1) 0 (fun i ↦ σ i + 1)).not)
  | ex i φ ih =>
    have h : DefinablePred M (fun ρ ↦ Forces (ρ (P + 3)) (ρ (le + 3)) (ρ (K + 3)) φ (ρ 1)
        (envCons (ρ 0) (fun i ↦ ρ (σ i + 3)))) := by
      refine (ih (P + 3) (le + 3) (K + 3) 1 (fun | 0 => 0 | i + 1 => σ i + 3)).of_iff fun ρ _ ↦ ?_
      apply Iff.of_eq
      apply congrArg
      funext i
      cases i <;> rfl
    exact .ball trans P ((PureDelta0.pair_mem 0 (p + 1) (le + 1)).toDefinablePred.imp
      (.bex trans (P + 1) ((PureDelta0.pair_mem 0 1 (le + 2)).toDefinablePred.and
        (.bex trans (σ i + 2) h))))

section Truth

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {p q K K' : ZFSet.{u}}
  {ρ : ℕ → ZFSet.{u}} {φ : Fm}

private theorem env_mem (hρ : ∀ i, ρ i ∈ M.carrier) {x : ZFSet.{u}} (hx : x ∈ M.carrier) (i : ℕ) :
    envCons x ρ i ∈ M.carrier := by
  cases i
  · exact hx
  · exact hρ _

/-- Truth depends only on the set named by the distinguished name. -/
theorem holds_congr (h : ∀ x, (∃ r ∈ G, ZFSet.pair x r ∈ K) ↔ ∃ r ∈ G, ZFSet.pair x r ∈ K') :
    Holds G K φ ρ ↔ Holds G K' φ ρ := by
  induction φ generalizing ρ with
  | mem i j | val i j => exact Iff.rfl
  | dist i => exact h _
  | not φ ih => exact not_congr ih
  | and φ ψ hφ hψ => exact and_congr hφ hψ
  | ex i φ ih => exact exists_congr fun x ↦ and_congr_right fun _ ↦ ih

/-- Forcing passes to stronger conditions. -/
theorem Forces.mono (h : Forces Q.P Q.le K φ p ρ) (hq : Q.Le q p) : Forces Q.P Q.le K φ q ρ := by
  induction φ generalizing ρ with
  | mem i j => exact h
  | val i j | dist i => exact fun r hr hrq ↦ h r hr (Q.le_trans hrq hq)
  | not φ ih => exact fun r hr hrq ↦ h r hr (Q.le_trans hrq hq)
  | and φ ψ hφ hψ => exact ⟨hφ h.1, hψ h.2⟩
  | ex i φ ih => exact fun r hr hrq ↦ h r hr (Q.le_trans hrq hq)

/-- A formula which is forced densely below `p` is forced by `p`. -/
theorem Forces.of_dense (h : ∀ q ∈ Q.P, Q.Le q p → ∃ r ∈ Q.P, Q.Le r q ∧ Forces Q.P Q.le K φ r ρ)
    (hp : p ∈ Q.P) : Forces Q.P Q.le K φ p ρ := by
  induction φ generalizing ρ with
  | mem i j => exact let ⟨_, _, _, h⟩ := h p hp (Q.le_refl p hp); h
  | val i j | dist i | ex i φ ih =>
    intro q hq hqp
    obtain ⟨r, hr, hrq, h'⟩ := h q hq hqp
    obtain ⟨s, hs, hsr, h'⟩ := h' r hr (Q.le_refl r hr)
    exact ⟨s, hs, Q.le_trans hsr hrq, h'⟩
  | not φ ih =>
    intro q hq hqp h1
    obtain ⟨r, hr, hrq, h'⟩ := h q hq hqp
    exact h' r hr (Q.le_refl r hr) (h1.mono hrq)
  | and φ ψ hφ hψ =>
    exact ⟨hφ fun q hq hqp ↦ let ⟨r, hr, h1, h2⟩ := h q hq hqp; ⟨r, hr, h1, h2.1⟩,
      hψ fun q hq hqp ↦ let ⟨r, hr, h1, h2⟩ := h q hq hqp; ⟨r, hr, h1, h2.2⟩⟩

private theorem definable_forces_at (hK : K ∈ M.carrier) (φ : Fm) (hρ : ∀ i, ρ i ∈ M.carrier) :
    Definable1 M.carrier fun p ↦ Forces Q.P Q.le K φ p ρ := by
  refine (definablePred_params (definable_forces φ 1 2 3 0 (· + 4)) 1
    (c := envCons Q.P (envCons Q.le (envCons K ρ)))
    (env_mem (env_mem (env_mem hρ hK) Q.le_mem) Q.P_mem)).of_iff fun _ _ ↦ ?_
  exact Iff.rfl

private theorem definable_forces_ex (hK : K ∈ M.carrier) (φ : Fm) (hρ : ∀ i, ρ i ∈ M.carrier)
    {X : ZFSet.{u}} (hX : X ∈ M.carrier) :
    Definable1 M.carrier fun p ↦ ∃ x ∈ X, Forces Q.P Q.le K φ p (envCons x ρ) := by
  have h := (definable_forces (M := M.carrier) φ 3 4 5 1
    fun | 0 => 0 | i + 1 => i + 6).bex trans 1
  refine (definablePred_params h 1 (c := envCons X (envCons Q.P (envCons Q.le (envCons K ρ))))
    (env_mem (env_mem (env_mem (env_mem hρ hK) Q.le_mem) Q.P_mem) hX)).of_iff fun _ _ ↦ ?_
  refine exists_congr fun x ↦ and_congr_right fun _ ↦ ?_
  apply iff_of_eq
  apply congrArg
  funext i
  cases i <;> rfl

/-- **The truth lemma.** -/
theorem holds_iff (hG : IsGeneric Q G) (hK : K ∈ M.carrier) (hρ : ∀ i, ρ i ∈ M.carrier) :
    Holds G K φ ρ ↔ ∃ p ∈ G, Forces Q.P Q.le K φ p ρ := by
  induction φ generalizing ρ with
  | mem i j => exact ⟨fun h ↦ ⟨_, hG.one_mem, h⟩, fun ⟨_, _, h⟩ ↦ h⟩
  | val i j =>
    constructor
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, fun q hq hqr ↦ ⟨q, hq, Q.le_refl q hq, r, hG.subset hr, hqr, h⟩⟩
    · rintro ⟨p, hp, h⟩
      have h1 := hρ i
      have h2 := hρ j
      have hle := Q.le_mem
      have hP := Q.P_mem
      obtain ⟨r, hr, s, hs, hrs, h⟩ := exists_mem_generic hG hp (R := fun r ↦ ∃ s ∈ Q.P,
        ZFSet.pair r s ∈ Q.le ∧ ZFSet.pair (ρ i) s ∈ ρ j) (by zfdef) h
      exact ⟨s, hG.upward hr hs hrs, h⟩
  | dist i =>
    constructor
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, fun q hq hqr ↦ ⟨q, hq, Q.le_refl q hq, r, hG.subset hr, hqr, h⟩⟩
    · rintro ⟨p, hp, h⟩
      have h1 := hρ i
      have hle := Q.le_mem
      have hP := Q.P_mem
      obtain ⟨r, hr, s, hs, hrs, h⟩ := exists_mem_generic hG hp (R := fun r ↦ ∃ s ∈ Q.P,
        ZFSet.pair r s ∈ Q.le ∧ ZFSet.pair (ρ i) s ∈ K) (by zfdef) h
      exact ⟨s, hG.upward hr hs hrs, h⟩
  | not φ ih =>
    constructor
    · intro h
      rcases generic_dichotomy hG (definable_forces_at hK φ hρ) with ⟨q, hq, h'⟩ | ⟨q, hq, h'⟩
      · exact (h ((ih hρ).mpr ⟨q, hq, h'⟩)).elim
      · exact ⟨q, hq, fun r _ hr ↦ h' r hr⟩
    · rintro ⟨p, hp, h⟩ h'
      obtain ⟨q, hq, h'⟩ := (ih hρ).mp h'
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
      exact h r (hG.subset hr) hrp (h'.mono hrq)
  | and φ ψ hφ hψ =>
    constructor
    · rintro ⟨h1, h2⟩
      obtain ⟨p, hp, h1⟩ := (hφ hρ).mp h1
      obtain ⟨q, hq, h2⟩ := (hψ hρ).mp h2
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
      exact ⟨r, hr, h1.mono hrp, h2.mono hrq⟩
    · rintro ⟨p, hp, h1, h2⟩
      exact ⟨(hφ hρ).mpr ⟨p, hp, h1⟩, (hψ hρ).mpr ⟨p, hp, h2⟩⟩
  | ex i φ ih =>
    constructor
    · rintro ⟨x, hx, h⟩
      obtain ⟨p, hp, h⟩ := (ih (env_mem hρ (trans (hρ i) hx))).mp h
      exact ⟨p, hp, fun q hq hqp ↦ ⟨q, hq, Q.le_refl q hq, x, hx, h.mono hqp⟩⟩
    · rintro ⟨p, hp, h⟩
      have hi := hρ i
      have hd : Definable1 M.carrier fun r ↦ ∃ x ∈ ρ i, Forces Q.P Q.le K φ r (envCons x ρ) := by
        exact definable_forces_ex hK φ hρ hi
      obtain ⟨r, hr, x, hx, h⟩ := exists_mem_generic hG hp hd h
      exact ⟨x, hx, (ih (env_mem hρ (trans hi hx))).mpr ⟨r, hr, h⟩⟩

/-- **A formula is forced if and only if it holds for all generic filters.** -/
theorem forces_iff (hK : K ∈ M.carrier) (hρ : ∀ i, ρ i ∈ M.carrier) (hp : p ∈ Q.P) :
    Forces Q.P Q.le K φ p ρ ↔ ∀ G, IsGeneric Q G → p ∈ G → Holds G K φ ρ := by
  refine ⟨fun h G hG hpG ↦ (holds_iff hG hK hρ).mpr ⟨p, hpG, h⟩, fun h ↦ .of_dense ?_ hp⟩
  intro q hq hqp
  obtain ⟨G, hG, hqG⟩ := exists_generic M Q hq
  obtain ⟨r, hr, h1⟩ := (holds_iff hG hK hρ).mp (h G hG (hG.upward hqG hp hqp))
  obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hqG hr
  exact ⟨s, hG.subset hs, hsq, h1.mono hsr⟩

end Truth

end Fm

end TopologyByExample.Forcing.EightModels

end
