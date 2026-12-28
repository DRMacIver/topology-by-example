/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Band
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Prescribe

/-!
# Finite witnesses robust under further column prescriptions

A witness only needs a finite set of letters and numerical parameters.
It can therefore be checked by looking up a relation on natural numbers,
before any predicates on the letters are specified.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Walsh

variable {L P Y b : ZFSet.{u}} {R T : ZFSet.{u} → Prop}
  {t q d j : ℕ} {E : Finset ℕ}

/-- A ticket is available after any small prescription off the exceptional columns. -/
def Works (L : ZFSet.{u}) (t q d j : ℕ) (E : Finset ℕ) (R : ZFSet.{u} → Prop) : Prop :=
  ∀ S : Finset (Col j), S.card ≤ t → (∀ p ∈ S, p.val ∉ E) → ∀ A ⊆ S,
    Has L (fun l ↦ R l ∧ ∃ r : Finset (Col j), letter L j r = l ∧
      ∀ p ∈ S, p ∈ r ↔ p ∈ A) q d j

/-- A relation involving only finite objects and the fixed encoding of letters. -/
def Static (L : ZFSet.{u}) (t q d j : ℕ) (E W : Finset ℕ) :=
  Works L t q d j E (fun l ↦ ∃ n ∈ W, l = zfNat n)

theorem Works.mono (h : Works L t q d j E R)
    (hm : ∀ r, R (letter L j r) → T (letter L j r)) : Works L t q d j E T := by
  intro s hs he A ha
  obtain ⟨u, hu, hk⟩ := h s hs he A ha
  exact ⟨u, hu, fun i hi ↦ ⟨hm _ (hk i hi).1, (hk i hi).2⟩⟩

omit [TransitiveModel V] in
theorem finite_witness (hl : Letters V L) :
    Works L t q d j E R ↔ ∃ W, Static L t q d j E W ∧ ∀ n ∈ W, R (zfNat n) := by
  classical
  constructor
  · intro h
    choose f hf using fun r : Finset (Col j) ↦ mem_omega_iff.mp (hl.nat r)
    refine ⟨(Finset.univ.image f).filter fun n ↦ R (zfNat n), h.mono ?_,
      fun _ hn ↦ (Finset.mem_filter.mp hn).2⟩
    intro r hr
    exact ⟨f r, Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem f (Finset.mem_univ _),
      (hf r) ▸ hr⟩, hf r⟩
  rintro ⟨W, hw, hr⟩
  refine Works.mono hw ?_
  rintro r ⟨n, hn, he⟩
  exact he.symm ▸ hr n hn

theorem Works.mask (h : Works L t q d j E R) (hD : Data V L P Y)
    (hb : Small (aleph1In V) b) (ht : {a | a ∈ b}.ncard ≤ t)
    (hd : Set.InjOn (fun α ↦ column P α j) {α | α ∈ b})
    (he : ∀ α ∈ b, (column P α j).val ∉ E) :
    Has L (fun l ↦ R l ∧ Mask L P Y b l) q d j := by
  let X := Finset.univ.filter fun p : Col j ↦ p.val ∈ E
  have h₁ : ∀ α ∈ b, column P α j ∉ X :=
    fun α hα hp ↦ he α hα (Finset.mem_filter.mp hp).2
  obtain ⟨s, hs, hdis, A, ha, hm⟩ := hD.prescribe_raw hb hd h₁
  have h₂ : ∀ p ∈ s, p.val ∉ E := fun p hp he' ↦
    Finset.disjoint_left.mp hdis hp (Finset.mem_filter.mpr ⟨Finset.mem_univ p, he'⟩)
  obtain ⟨u, hu, hk⟩ := h s (hs.trans ht) h₂ A ha
  refine ⟨u, hu, fun i hi ↦ ?_⟩
  obtain ⟨hr, r, hr', hf⟩ := hk i hi
  exact ⟨hr, hr' ▸ hm r hf⟩

variable {β γ κ : Type*} [Fintype β] [Fintype γ] [DecidableEq κ]
  {D k n : ℕ} {x : ZFSet.{u} → β → κ} {g : β → κ} {e : β → Bool} {A : Finset β}
  {u : Ticket q j} {F : ZFSet.{u} → γ → Series κ} {C ε δ : ℝ}
  {H U B : Series κ} {z : κ → Bool}

theorem Prepared.works
    (h : Prepared L (Screen R x F n) x A g e F D k d t C ε δ u H U B)
    (hu : u.Valid D) (hj : D + 1 ≤ j) (hw : 2 ^ (Fintype.card β + t + 3) ≤ w (D + 1) j)
    (hz : 0 < score (quota (Fintype.card β) t) (length q D) H U B z) :
    Works L t q (D + 1) j (u.exc.image Fin.val) (Pass R x e F δ z) := by
  intro s hs he A ha
  have hdis : Disjoint s u.exc := Finset.disjoint_left.mpr fun p hp hp' ↦
    he p hp (Finset.mem_image_of_mem _ hp')
  obtain ⟨K, hK, hc, hr⟩ := h.many z hz s hs hdis A ha
  refine hu.has_of_many hj hw ⟨K, hK, hc, fun i hi ↦ ?_⟩
  obtain ⟨hfit, hpass, hp⟩ := hr i hi
  exact ⟨⟨hpass.1, hp⟩, _, rfl, hfit⟩

end TopologyByExample.Forcing.CaptureSmall
