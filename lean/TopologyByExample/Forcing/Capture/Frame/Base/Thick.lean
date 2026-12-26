/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Ordinary
public import TopologyByExample.Forcing.CreatureQSet.Thin
public import TopologyByExample.Forcing.CreatureQSet.Slaloms
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import Mathlib.Order.Filter.Finite

/-!
# Positive sets of letters for coding a subset of a Q-set

A letter denotes a label at one level. A positive set has pieces of arbitrarily
large norm arbitrarily late, even after prescribing the bits at any finitely
many indices. Its complement need not be positive. We establish the ideal laws
and the prescription lemma used to reduce the positivity test to countably
many indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel


open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S X B Y a δ z q i j l d e O : ZFSet.{u}} {D : Params M}
  {R T U : ZFSet.{u} → Prop}

/-- The natural number representing label `d` at level `j`. -/
def letter (j d : ℕ) : ZFSet.{u} := pairNat (zfNat j) (zfNat d)

/-- Every letter is a natural number. -/
theorem letter_mem (j d : ℕ) : letter.{u} j d ∈ ZFSet.omega :=
  pairNat_mem_omega (zfNat_mem_omega _) (zfNat_mem_omega _)

/-- The set of letters has large pieces meeting all finite requests. -/
def Large (D : Params M) (Y : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop :=
  ∀ a, Small (aleph1In M) a → ∀ n k : ℕ, ∃ j ≥ k, ∃ O, D.BigAt j n O ∧
    ∀ d ∈ O, R (letter j d) ∧ ∀ α ∈ a, D.Right Y α j d

/-- Large sets contain some letter. -/
theorem Large.witness (h : Large D Y R) : ∃ l ∈ ZFSet.omega, R l := by
  obtain ⟨j, -, O, hb, hr⟩ := h ∅ .empty 0 0
  obtain ⟨d, hd⟩ := hb.nonempty
  exact ⟨_, letter_mem j d, (hr d hd).1⟩

/-- Largeness passes to supersets. -/
theorem Large.mono (h : Large D Y R) (ht : ∀ l ∈ ZFSet.omega, R l → T l) : Large D Y T := by
  intro a ha n k
  obtain ⟨j, hj, O, hb, hr⟩ := h a ha n k
  exact ⟨j, hj, O, hb, fun d hd ↦ ⟨ht _ (letter_mem j d) (hr d hd).1, (hr d hd).2⟩⟩

/-- Two colours cannot both omit large pieces. -/
theorem Large.cover (h : Large D Y R) (htu : ∀ l ∈ ZFSet.omega, R l → T l ∨ U l) :
    Large D Y T ∨ Large D Y U := by
  by_contra! hc
  obtain ⟨ht, hu⟩ := hc
  unfold Large at ht hu
  push Not at ht hu
  obtain ⟨a, ha, n, k, ht⟩ := ht
  obtain ⟨b, hb, m, r, hu⟩ := hu
  obtain ⟨j, hj, O, hg, hr⟩ := h _ (ha.union hb) (max n m + 1) (max k r)
  let K (i : ℕ) := {d | if i = 0 then T (letter j d) else U (letter j d)}
  have hC := Num.add_two_le_C j
  obtain ⟨i, -, O', ho, hg'⟩ := hg.colour K (by
    intro d hd
    rcases htu _ (letter_mem _ _) (hr d hd).1 with he | he
    · exact ⟨0, by omega, by simpa [K] using he⟩
    · exact ⟨1, by omega, by simpa [K] using he⟩)
  by_cases hi : i = 0
  · obtain ⟨d, hd, hf⟩ := ht j (by omega) O' (hg'.mono (le_max_left _ _))
    have hd' := ho hd
    obtain ⟨α, hα, he⟩ := hf (by simpa [K, hi] using hd'.2)
    exact he ((hr d hd'.1).2 α (ZFSet.mem_union.mpr (.inl hα)))
  · obtain ⟨d, hd, hf⟩ := hu j (by omega) O' (hg'.mono (le_max_right _ _))
    have hd' := ho hd
    obtain ⟨α, hα, he⟩ := hf (by simpa [K, hi] using hd'.2)
    exact he ((hr d hd'.1).2 α (ZFSet.mem_union.mpr (.inr hα)))

/-- Any two of the functions are eventually distinct. -/
theorem separate (D : Params M) {α α' : ZFSet.{u}} (hα : α ∈ aleph1In M)
    (hα' : α' ∈ aleph1In M) :
    ∀ᶠ j in atTop, D.pt α j = D.pt α' j → α = α' := by
  have hlt {l l'} (hl : l ∈ aleph1In M) (hl' : l' ∈ aleph1In M) (h : l' ∈ l) :
      ∀ᶠ j in atTop, D.pt l j ≠ D.pt l' j := by
    refine (D.family.diff l hl l' h).mono fun j hj he ↦ ?_
    exact hj _ ((pair_mem_x hl).mpr rfl) ((pair_mem_x hl').mpr (he ▸ rfl))
  rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous
      (isOrdinal_aleph1In.mem hα') with h | h | h
  · exact (hlt hα' hα h).mono fun j hj he ↦ (hj he.symm).elim
  · exact .of_forall fun _ _ ↦ h
  · exact (hlt hα hα' h).mono fun j hj he ↦ (hj he).elim

/-- At sufficiently late levels, prescribe all the requested bits at once
provided each one can be prescribed separately. -/
theorem prescribe (D : Params M) (Y : ZFSet.{u}) (ha : Small (aleph1In M) a) :
    ∀ᶠ j in atTop, ∀ n O, D.BigAt j (n + 2) O →
      (∀ α ∈ a, ∃ d ∈ O, D.Right Y α j d) →
      ∃ O' ⊆ O, D.BigAt j n O' ∧ ∀ d ∈ O', ∀ α ∈ a, D.Right Y α j d := by
  classical
  obtain ⟨b, hb⟩ := ha.1.exists_finset_coe
  have hba {α : ZFSet.{u}} : α ∈ b ↔ α ∈ a := by rw [← Finset.mem_coe, hb]; rfl
  have hd : ∀ᶠ j in atTop, ∀ α ∈ b, ∀ α' ∈ b, D.pt α j = D.pt α' j → α = α' :=
    (Filter.eventually_all_finset b).mpr fun α hα ↦
      (Filter.eventually_all_finset b).mpr fun α' hα' ↦
        separate D (ha.2 (hba.mp hα)) (ha.2 (hba.mp hα'))
  filter_upwards [hd, Filter.eventually_ge_atTop (2 * b.card)] with j hj hc
  intro n O hg hr
  let s := b.image fun α ↦ D.pt α j
  have hs : s ⊆ Finset.range (Num.P j) := fun p hp ↦ by
    obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hp
    exact Finset.mem_range.mpr (pt_lt (ha.2 (hba.mp hα)) _)
  let σ (p : ℕ) : Prop := ∃ α ∈ b, D.pt α j = p ∧ α ∈ Y
  have hσ {α} (hα : α ∈ b) : σ (D.pt α j) ↔ α ∈ Y :=
    ⟨fun ⟨α', hα', he, hY⟩ ↦ hj α' hα' α hα he ▸ hY, fun h ↦ ⟨α, hα, rfl, h⟩⟩
  have hs' : s.card ≤ b.card := Finset.card_image_le
  obtain ⟨O', ho, hg'⟩ := D.sys.prescribe hg s hs (by omega) σ (by
    intro d hd p hp
    obtain ⟨hp, hf⟩ := Finset.mem_inter.mp hp
    obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨d', hd', he⟩ := hr α (hba.mp hα)
    rw [right_iff (ha.2 (hba.mp hα)) (D.sys.lt hg d' hd')] at he
    rw [(mem_fixed.mp hf).2 d hd d' hd', he, hσ hα])
  refine ⟨O', fun d hd ↦ (ho hd).1, hg', fun d hd α hα ↦ ?_⟩
  exact (right_iff (ha.2 hα) (D.sys.lt hg _ (ho hd).1)).mpr
    (((ho hd).2 _ (Finset.mem_image_of_mem _ (hba.mpr hα))).trans (hσ (hba.mpr hα)))

/-- Sets containing all sufficiently late levels are large. -/
theorem large_tail (D : Params M) (Y : ZFSet.{u})
    (hr : ∀ᶠ j in atTop, ∀ d, R (letter j d)) : Large D Y R := by
  intro a ha n k
  obtain ⟨j, hh, hp, hj, hk⟩ := (hr.and ((prescribe D Y ha).and
    ((Filter.eventually_ge_atTop (n + 2)).and (Filter.eventually_ge_atTop k)))).exists
  obtain ⟨O, -, hg, ho⟩ := hp n _ (D.bigAt_all hj) (by
    intro α hα
    exact exists_right (fun _ hd ↦ hd) (ha.2 hα) (by rw [D.fixed_all]; simp))
  exact ⟨j, hk, O, hg, fun d hd ↦ ⟨hh d, ho d hd⟩⟩

end Coding

end TopologyByExample.Forcing.Capture
