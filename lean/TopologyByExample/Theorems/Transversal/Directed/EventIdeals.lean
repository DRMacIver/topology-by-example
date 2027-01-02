/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Directed.Basic
public import TopologyByExample.Theorems.Transversal.Directed.EventBlocks
public import TopologyByExample.Theorems.Transversal.Directed.EventVolumes

/-!
# Directed groupwise dense ideals from shrinking events

For a real `z`, a set of indices belongs to the ideal if some old sequence
of shrinking events covers `z` eventually along those indices. One sequence
can witness smallness for many pairs of a real and a set of indices at once.
Taking the same real throughout gives directedness. Taking the same indices
throughout shows why a non-null family of reals suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals

open Set Filter MeasureTheory
open Cardinal hiding univ
open CardinalCharacteristics Forcing.PartitionTight

namespace Events

variable {D : Set (Set ℕ)}

/-- The sets along which some shrinking sequence covers a given real eventually. -/
def ideal (D : Set (Set ℕ)) (z : ℝ) : Set (Set ℕ) :=
  {A | ∃ u, Shrinking D u ∧ ∀ᶠ n in atTop, n ∈ A → z ∈ event (u n)}

/-- A common witnessing sequence for a small family of memberships. -/
theorem joint (h : Forcing.OldReals.Basis D) (hb : ℵ₁ < boundingNumber)
    {ι : Type} (hi : #ι ≤ ℵ₁) {z : ι → ℝ} {A : ι → Set ℕ}
    (ha : ∀ i, A i ∈ ideal D (z i)) :
    ∃ v, Shrinking D v ∧ ∀ i, ∀ᶠ n in atTop, n ∈ A i → z i ∈ event (v n) := by
  change ∀ i, ∃ u, Shrinking D u ∧ ∀ᶠ n in atTop, n ∈ A i → z i ∈ event (u n) at ha
  choose u hu he using ha
  obtain ⟨v, hv, hsub⟩ := exists_upper h hb hi hu
  refine ⟨v, hv, fun i ↦ ?_⟩
  filter_upwards [he i, hsub i] with n hn hn'
  exact fun hmem ↦ event_mono hn' (hn hmem)

private theorem law (h : Forcing.OldReals.Basis D) (hb : ℵ₁ < boundingNumber) (z : ℝ) :
    Triple.WeakLaw (ideal D z) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro A B hs ⟨u, hu, he⟩
    exact ⟨u, hu, he.mono fun _ hn hmem ↦ hn (hs hmem)⟩
  · intro A B ha hb'
    have hi : #Bool ≤ ℵ₁ := (lt_aleph_one_iff.mpr mk_le_aleph0).le
    obtain ⟨v, hv, he⟩ := joint h hb hi (A := fun b ↦ if b then A else B) (z := fun _ ↦ z)
      (fun | true => ha | false => hb')
    exact ⟨v, hv, ((he true).and (he false)).mono fun _ hn hx ↦ hx.elim hn.1 hn.2⟩
  · intro A ha
    refine ⟨grid, shrinking_grid h.closed, ?_⟩
    rw [← Nat.cofinite_eq_atTop]
    exact ha.eventually_cofinite_notMem.mono fun _ hn hm ↦ (hn hm).elim

private theorem repeat_blocks (h : ArithClosed D) {u : ℕ → Code} (hu : Shrinking D u)
    (P : Blocks D) : Shrinking D (u ∘ P.index) := by
  refine ⟨?_, fun q ↦ P.tendsto.eventually (hu.small q)⟩
  have ha : Ar D fun p : ℕ × Code ↦ ∃ k, Graph P.index (p.1, k) ∧ Graph u (k, p.2) := by
    arith h [P.indices, hu.old]
  exact ha.of_iff fun p ↦ by simp only [Graph, exists_eq_left', Function.comp_apply]

private theorem intervals (h : Forcing.OldReals.Basis D) (z : ℝ) {f : ℕ → ℕ}
    (hf : StrictMono f) : ∃ I : Set ℕ, I.Infinite ∧
      (⋃ i ∈ I, Ico (f i) (f (i + 1))) ∈ ideal D z := by
  obtain ⟨P, -, hg⟩ := exists_blocks h fun n ↦ f (n + 1)
  let I := {i | ∃ k, i = P.start k ∧ z ∈ event (grid k) ∧ f (i + 1) ≤ P.start (k + 1)}
  refine ⟨I, infinite_of_forall_exists_gt fun m ↦ ?_, grid ∘ P.index,
    repeat_blocks h.closed (shrinking_grid h.closed) P, Eventually.of_forall fun n hn ↦ ?_⟩
  · obtain ⟨a, ha⟩ := eventually_atTop.mp hg
    obtain ⟨k, hk, hz⟩ := grid_hits z (max m a)
    exact ⟨P.start k, ⟨k, rfl, hz, ha k ((le_max_right _ _).trans hk.le)⟩,
      ((le_max_left _ _).trans_lt hk).trans_le P.strict.le_apply⟩
  · obtain ⟨i, ⟨k, rfl, hz, hk⟩, hl, hu⟩ := mem_iUnion₂.mp hn
    rw [Function.comp_apply, P.index_eq (hf.le_apply.trans hl) (hu.trans_le hk)]
    exact hz

/-- Each real gives a groupwise dense ideal directed modulo finite sets
for families of size below the bounding number. -/
theorem good (h : Forcing.OldReals.Basis D)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (hb : ℵ₁ < boundingNumber) (z : ℝ) : Good (ideal D z) := by
  have hw := law h hb z
  refine ⟨hw, ⟨fun _ ha ↦ ha.1, ?_, ?_⟩, ?_⟩
  · intro A ha B hb' hba
    refine ⟨hb', hw.lower ?_ (hw.union ha.2 (hw.finite hba))⟩
    exact fun n hn ↦ or_iff_not_imp_left.mpr fun hna ↦ ⟨hn, hna⟩
  · intro f hf
    obtain ⟨I, hi, hu⟩ := intervals h z hf
    refine ⟨I, hi, infinite_of_forall_exists_gt fun m ↦ ?_, hu⟩
    obtain ⟨i, hi, hm⟩ := hi.exists_gt m
    exact ⟨f i, mem_iUnion₂.mpr ⟨i, hi, le_rfl, hf (Nat.lt_succ_self _)⟩,
      hm.trans_le hf.le_apply⟩
  · intro F hf hF
    have h₂ : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by rw [succ_aleph, one_add_one_eq_two]
    have hi : #F ≤ ℵ₁ :=
      Order.lt_succ_iff.mp (hF.trans_le (boundingNumber_le_continuum.trans_eq (hc.trans h₂)))
    obtain ⟨v, hv, he⟩ := joint h hb hi (A := Subtype.val) (z := fun _ ↦ z) fun i ↦ hf i.property
    refine ⟨{n | z ∈ event (v n)}, ⟨v, hv, Eventually.of_forall fun _ ↦ id⟩, fun A ha ↦ ?_⟩
    obtain ⟨m, hm⟩ := eventually_atTop.mp (he ⟨A, ha⟩)
    exact (finite_Iio m).subset fun n hn ↦ lt_of_not_ge fun hmn ↦ hn.2 (hm n hmn hn.1)

end Events

/-- A non-null set of size `ℵ₁` indexes directed groupwise dense ideals
whose intersection is the ideal of finite sets. -/
theorem exists_directed {D : Set (Set ℕ)} (h : Forcing.OldReals.Basis D)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (hb : ℵ₁ < boundingNumber)
    (hn : nullUniformityNumber = ℵ₁) :
    ∃ (I : Type) (J : I → Set (Set ℕ)), #I = ℵ₁ ∧ (∀ i, Good (J i)) ∧
      ∀ E, (∀ i, E ∈ J i) → E.Finite := by
  have hex : ∃ Z : Set ℝ, volume Z ≠ 0 ∧ #Z = nullUniformityNumber := by
    change nullUniformityNumber ∈ {κ | ∃ Z : Set ℝ, volume Z ≠ 0 ∧ #Z = κ}
    exact csInf_mem ⟨_, univ, by rw [Real.volume_univ]; exact ENNReal.top_ne_zero, rfl⟩
  obtain ⟨Z, hz, hZ⟩ := hex
  have hi := hZ.trans hn
  refine ⟨Z, fun z ↦ Events.ideal D z, hi, fun z ↦ Events.good h hc hb z, fun E he ↦ ?_⟩
  by_contra hE
  obtain ⟨v, hv, hv'⟩ := Events.joint h hb hi.le (A := fun _ ↦ E) (z := Subtype.val) he
  exact hz (measure_mono_null (fun z hmem ↦ hv' ⟨z, hmem⟩) (hv.null hE))

end TopologyByExample.Alpha.Transversal.DirectedIdeals
