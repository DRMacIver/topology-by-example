/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsGood
public import TopologyByExample.OpenProblems.Resolved.FilterModelsRun
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.Cardinals.FiniteSequences

/-!
# Skeletons with promises in a transitive model

Sequences of pairs with promises can be chosen in a transitive model. We use this to carry
out the skeleton construction while the promise grows. The countable union of the promises of the
stages is a promise, for which the resulting condition is wide.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q d : Pre} {𝒜 ℬ x : ZFSet.{u}}
  {o s t : Finset ℕ}

/-! ### Components of pairs -/

open Classical in
/-- The first component of an ordered pair. -/
noncomputable def left (x : ZFSet.{u}) : ZFSet.{u} :=
  if h : ∃ a b, x = ZFSet.pair a b then h.choose else ∅

open Classical in
/-- The second component of an ordered pair. -/
noncomputable def right (x : ZFSet.{u}) : ZFSet.{u} :=
  if h : ∃ b a, x = ZFSet.pair a b then h.choose else ∅

/-- The first component of `pair a b` is `a`. -/
@[simp] theorem left_pair (a b : ZFSet.{u}) : left (ZFSet.pair a b) = a := by
  have h : ∃ a' b', ZFSet.pair a b = ZFSet.pair a' b' := ⟨a, b, rfl⟩
  rw [left, dite_eq_left h]
  obtain ⟨b', hb⟩ := h.choose_spec
  exact (ZFSet.pair_inj.mp hb).1.symm

/-- The second component of `pair a b` is `b`. -/
@[simp] theorem right_pair (a b : ZFSet.{u}) : right (ZFSet.pair a b) = b := by
  have h : ∃ b' a', ZFSet.pair a b = ZFSet.pair a' b' := ⟨b, a, rfl⟩
  rw [right, dite_eq_left h]
  obtain ⟨a', hb⟩ := h.choose_spec
  exact (ZFSet.pair_inj.mp hb).2.symm

private theorem defTerm_part {F : ZFSet.{u} → ZFSet.{u}}
    (h1 : ∀ x, (¬ ∃ a b, x = ZFSet.pair a b) → F x = ∅)
    (hd : DefinablePred V fun ρ ↦ ∃ a ∈ V, ∃ b ∈ V, ρ 1 = ZFSet.pair a b ∧
      ρ 0 = F (ZFSet.pair a b))
    (hm : ∀ a ∈ V, ∀ b ∈ V, F (ZFSet.pair a b) ∈ V) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm V t) : DefTerm V fun ρ ↦ F (t ρ) := by
  have hpair {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V := by
    rw [ZFSet.pair] at h
    have h' : ({a, b} : ZFSet.{u}) ∈ V := trans h (by simp)
    exact ⟨trans h' (by simp), trans h' (by simp)⟩
  refine .app1 ?_ (fun x hx ↦ ?_) ht
  · have h2 : DefinablePred V fun ρ ↦ ¬ ∃ a ∈ V, ∃ b ∈ V, ρ 1 = ZFSet.pair a b := by zfdef
    have h3 : DefinablePred V fun ρ ↦ ρ 0 = ∅ := by zfdef
    refine (hd.or (h2.and h3)).of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
    · rintro (⟨a, _, b, _, h, h'⟩ | ⟨h, h'⟩)
      · exact h ▸ h'
      · refine h'.trans (h1 _ fun ⟨a, b, he⟩ ↦ h ?_).symm
        have := hpair (he ▸ hρ 1)
        exact ⟨a, this.1, b, this.2, he⟩
    · by_cases he : ∃ a b, ρ 1 = ZFSet.pair a b
      · obtain ⟨a, b, he⟩ := he
        have := hpair (he ▸ hρ 1)
        exact .inl ⟨a, this.1, b, this.2, he, by rw [← he]; exact h⟩
      · exact .inr ⟨fun ⟨a, _, b, _, h⟩ ↦ he ⟨a, b, h⟩, h.trans (h1 _ he)⟩
  · by_cases he : ∃ a b, x = ZFSet.pair a b
    · obtain ⟨a, b, rfl⟩ := he
      exact hm _ (hpair hx).1 _ (hpair hx).2
    · rw [h1 _ he]
      exact empty_mem _

/-- The first component is definable. -/
theorem defTerm_left {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ left (t ρ) := by
  refine defTerm_part (F := left) (fun x h ↦ dite_eq_right h) ?_
    (fun a ha b _ ↦ by rwa [left_pair]) ht
  simp only [left_pair]
  zfdef

/-- The second component is definable. -/
theorem defTerm_right {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ right (t ρ) := by
  refine defTerm_part (F := right) (fun x h ↦ dite_eq_right fun ⟨b, a, h'⟩ ↦ h ⟨a, b, h'⟩) ?_
    (fun a _ b hb ↦ by rwa [right_pair]) ht
  simp only [right_pair]
  zfdef

/-- The values of a function in the model on numerals are definable. -/
theorem defTerm_apply {f A : ZFSet.{u}} (hf : f ∈ V) (hA : A ∈ V)
    (hF : ZFSet.IsFunc ZFSet.omega A f) : DefTerm V fun ρ ↦ apply f (zfNat (de ℕ (ρ 0))) := by
  have hv (n : ℕ) := apply_mem_codomain hF (zfNat_mem_omega n)
  refine ⟨fun ρ _ ↦ trans hA (hv _), ?_⟩
  have h : DefinablePred V fun ρ ↦ ∃ y ∈ V, y = en (de ℕ (ρ 1)) ∧ ZFSet.pair y (ρ 0) ∈ f :=
    .ex' (.and (.eq' (.var 0) (.en (.ofDef (.var 2)))) (by zfdef))
  refine h.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, trans omega_mem (en_mem_omega _), rfl, ?_⟩⟩
  · rintro ⟨_, _, rfl, h⟩
    exact (apply_eq_of_mem (isFunction_of_isFunc hF) h).symm
  · rw [h]
    exact pair_apply_mem (isFunction_of_isFunc hF)
      ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega _)

/-- A definable sequence of sets can be evaluated at a definable number. -/
theorem defTerm_at {B : ℕ → ZFSet.{u}} (hB : DefTerm V fun ρ ↦ B (de ℕ (ρ 0)))
    {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) : DefTerm V fun ρ ↦ B (t ρ) := by
  refine ⟨fun ρ _ ↦ ?_, ?_⟩
  · have := hB.mem (fun _ ↦ en (t ρ)) fun _ ↦ trans omega_mem (en_mem_omega _)
    rwa [de_en] at this
  · have h : Definable2 V fun x k ↦ x = B (de ℕ k) := hB.graph
    exact (h.app (.var 0) (.en ht.shift)).of_iff fun _ _ ↦ by simp only [de_en]

/-! ### Dependent choice -/

/-- Sequences of pairs with promises can be chosen inside the model. -/
theorem exists_states {𝒳 : Pre → ZFSet.{u} → Prop}
    (h𝒳 : DefinablePred V fun ρ ↦ 𝒳 (dp (ρ 0)) (ρ 1)) (hG : ∀ p 𝒜, 𝒳 p 𝒜 → Good V p 𝒜)
    {R : ℕ → Pre → ZFSet.{u} → Pre → ZFSet.{u} → Prop}
    (hR : DefinablePred V fun ρ ↦ R (de ℕ (ρ 0)) (dp (ρ 1)) (ρ 2) (dp (ρ 3)) (ρ 4))
    (h0 : 𝒳 p 𝒜) (htot : ∀ n p 𝒜, 𝒳 p 𝒜 → ∃ q ℬ, 𝒳 q ℬ ∧ R n p 𝒜 q ℬ) :
    ∃ (P : ℕ → Pre) (B : ℕ → ZFSet.{u}), P 0 = p ∧ B 0 = 𝒜 ∧ (∀ n, 𝒳 (P n) (B n)) ∧
      (∀ n, R n (P n) (B n) (P (n + 1)) (B (n + 1))) ∧ PTerm V (fun ρ ↦ P (de ℕ (ρ 0))) ∧
      DefTerm V fun ρ ↦ B (de ℕ (ρ 0)) := by
  let C := powersetIn V (finSeqs ZFSet.omega)
  have hC : C ∈ V := powersetIn_mem (finSeqs_mem_of_mem omega_mem)
  let A := ZFSet.sep (fun x ↦ 𝒳 (dp (left x)) (right x)) (ZFSet.prod C (promises V))
  have h2 : Definable2 V fun x y ↦ 𝒳 (dp x) y := h𝒳
  have hA : A ∈ V := sep_mem_of_definable
    ((h2.app (defTerm_left (.var 0)) (defTerm_right (.var 0))).of_iff fun _ _ ↦ Iff.rfl)
    (prod_mem hC promises_mem)
  have hcd {p : Pre} {𝒜 : ZFSet.{u}} (h : 𝒳 p 𝒜) : ZFSet.pair (cd p) 𝒜 ∈ A :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn (finSeqs_mem_of_mem omega_mem)).mpr
      ⟨(hG _ _ h).real.cd, cd_subset p⟩, (hG _ _ h).rows.mem_promises⟩, by simpa using h⟩
  obtain ⟨f, hf, hF, h0', h1⟩ := exists_sequence_of_definable hA (hcd h0)
    (R := fun k x y ↦ R (de ℕ k) (dp (left x)) (right x) (dp (left y)) (right y))
    (app_five (P := fun k x a y b ↦ R (de ℕ k) (dp x) a (dp y) b) hR (.var 0)
      (defTerm_left (.var 1)) (defTerm_right (.var 1)) (defTerm_left (.var 2))
      (defTerm_right (.var 2))) fun k _ x hx ↦ by
      obtain ⟨q, ℬ, hq, h⟩ := htot (de ℕ k) _ _ (ZFSet.mem_sep.mp hx).2
      exact ⟨_, hcd hq, by simpa using h⟩
  have hv (n : ℕ) := ZFSet.mem_sep.mp (apply_mem_codomain hF (zfNat_mem_omega n))
  have hT := defTerm_apply hf hA hF
  refine ⟨fun n ↦ dp (left (apply f (zfNat n))), fun n ↦ right (apply f (zfNat n)), ?_, ?_,
    fun n ↦ (hv n).2, fun n ↦ ?_, .dp (defTerm_left hT), defTerm_right hT⟩
  · change dp (left (apply f ∅)) = p
    rw [h0', left_pair, dp_cd]
  · change right (apply f ∅) = 𝒜
    rw [h0', right_pair]
  · have := h1 _ (zfNat_mem_omega n)
    rwa [show de ℕ (zfNat.{u} n) = n from nt_zfNat n] at this

/-! ### Countable unions of promises -/

/-- The union of a definable sequence of promises is a promise of the model. -/
theorem exists_union {B : ℕ → ZFSet.{u}} (hB : DefTerm V fun ρ ↦ B (de ℕ (ρ 0)))
    (hr : ∀ n, Rows V (B n)) : ∃ ℬ, Rows V ℬ ∧ ∀ a, a ∈ ℬ ↔ ∃ n, a ∈ B n := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  let X := ZFSet.sep (fun x ↦ ∃ k ∈ ZFSet.omega.{u}, x = B (de ℕ k)) (promises V)
  have hX : X ∈ V := by
    refine sep_mem_of_definable (P := fun x ↦ ∃ k ∈ ZFSet.omega.{u}, x = B (de ℕ k)) ?_
      promises_mem
    exact .bex' (.const hw) (.eq' (.var 1) hB)
  have hmem (n : ℕ) : B n ∈ X := ZFSet.mem_sep.mpr
    ⟨(hr n).mem_promises, zfNat n, zfNat_mem_omega n, by rw [show de ℕ (zfNat.{u} n) = n from
      nt_zfNat n]⟩
  have hc : IsCountableIn V X := by
    obtain ⟨E, hE, hEf, hEs⟩ := exists_selector_of_definable hX hw (P := fun x k ↦ x = B (de ℕ k))
      (.eq' (.var 0) (defTerm_at hB (.ofDef (.var 1))))
      fun x hx ↦ (ZFSet.mem_sep.mp hx).2
    refine ⟨E, hE, hEf, fun x hx y hy k _ h h' ↦ ?_⟩
    have h1 := hEs x hx
    have h2 := hEs y hy
    rw [apply_eq_of_mem (isFunction_of_isFunc hEf) h] at h1
    rw [apply_eq_of_mem (isFunction_of_isFunc hEf) h'] at h2
    exact h1.trans h2.symm
  refine ⟨_, rows_sUnion hX hc fun 𝒜 h ↦ ?_, fun a ↦ ?_⟩
  · obtain ⟨-, k, -, rfl⟩ := ZFSet.mem_sep.mp h
    exact hr _
  · rw [ZFSet.mem_sUnion]
    refine ⟨fun ⟨𝒜, h, ha⟩ ↦ ?_, fun ⟨n, h⟩ ↦ ⟨_, hmem n, h⟩⟩
    obtain ⟨-, k, -, rfl⟩ := ZFSet.mem_sep.mp h
    exact ⟨_, ha⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
