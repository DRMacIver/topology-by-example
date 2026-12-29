/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowChain
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Distributivity of the small-set forcing

Meet ℵω open dense requirements in order. After meeting each
requirement, append a marker recording the earlier markers. No initial
segment at which a marker is needed has length ℵω.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Narrow

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {b δ f : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

private def Step (b : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (i f p : ZFSet.{u}) : Prop :=
  b ⊆ p ∧ R i p ∧ ∀ j ∈ i, apply f j ⊆ p ∧ sqTop (apply f j) ∈ sqTop p ∧
    sqTop (apply f j) ∈ apply p (sqTop p)

private theorem definable_step (hb : b ∈ M) (hr : Definable2 M R) :
    Definable3 M (Step b R) := by
  unfold Step sqTop
  zfdef [hr]

private theorem chain_of_step (hδ : δ ∈ height M) (hf : f ∈ M) (hu : IsFunc δ (pool M) f)
    (he : ∀ i ∈ δ, Step b R i (restrict f i) (apply f i)) :
    Chain M δ f := by
  have h (i) (hi : i ∈ δ) (j) (hj : j ∈ i) : apply f j ⊆ apply f i ∧
      sqTop (apply f j) ∈ sqTop (apply f i) ∧
      sqTop (apply f j) ∈ apply (apply f i) (sqTop (apply f i)) := by
    have hj' : j ∈ dom f := (dom_eq_of_isFunc hu).symm ▸ (height_ord.mem hδ).subset_of_mem hi hj
    have hs := (he i hi).2.2 j hj
    rwa [apply_restrict (isFunction_of_isFunc hu) hj' hj] at hs
  exact ⟨hδ, hf, hu, fun i hi j hj ↦ (h i hi j hj).1, fun i hi j hj ↦ (h i hi j hj).2.1,
    fun i hi j hj ↦ (h i hi j hj).2.2⟩

private theorem bound (C : Chain M δ f) (hb : b ∈ pool M)
    (he : ∀ i ∈ δ, Step b R i (restrict f i) (apply f i)) :
    ∃ p ∈ pool M, b ⊆ p ∧ ∀ i ∈ δ, apply f i ⊆ p := by
  rcases eq_empty_or_nonempty δ with rfl | ⟨i, hi⟩
  · exact ⟨b, hb, subset_rfl, fun _ h ↦ (notMem_empty _ h).elim⟩
  obtain ⟨p, hp, hs⟩ := C.lower
  exact ⟨p, hp, (he i hi).1.trans (hs i hi), hs⟩

/-- Any ℵω definable open dense requirements can be met below a given condition. -/
theorem meet (hr : Definable2 M R)
    (hm : ∀ i ∈ width M, ∀ p ∈ pool M, ∀ q ∈ pool M, p ⊆ q → R i p → R i q)
    (hd : ∀ i ∈ width M, ∀ p ∈ pool M, ∃ q ∈ pool M, p ⊆ q ∧ R i q)
    (hb : b ∈ pool M) : ∃ p ∈ pool M, b ⊆ p ∧ ∀ i ∈ width M, R i p := by
  have hs := definable_step (mem_pool.mp hb).1 hr
  obtain ⟨f, hf, he⟩ := exists_ord_seq_of_step width_mem isOrdinal_alephOmegaIn pool_mem hb hs
      fun i hi f hf hu he ↦ by
    have C := chain_of_step (height_ord.subset_of_mem width_lt hi) hf hu he
    obtain ⟨p, hp, hbp, hsub⟩ := bound C hb he
    obtain ⟨q, hq, hpq, hR⟩ := hd i hi p hp
    obtain ⟨A, ha, heq, hinj, _⟩ := C.marker_set
    have hA : A ⊆ dom q := by
      intro z hz
      obtain ⟨j, hj, rfl⟩ := (heq z).mp hz
      exact finSeqs_subset_dom_of_subset ((hsub j hj).trans hpq) (C.entry hj).last
    obtain ⟨r, hr, hqr, htop, hv⟩ := append hq ha hA ⟨i, hi, hinj⟩
    refine ⟨r, hr, hbp.trans (hpq.trans hqr), hm i hi q hq r hr hqr hR, fun j hj ↦ ?_⟩
    have hj' := (heq _).mpr ⟨j, hj, rfl⟩
    rw [hv, htop]
    exact ⟨(hsub j hj).trans (hpq.trans hqr), hA hj', hj'⟩
  obtain ⟨hf, hu⟩ := (mem_funsIn width_mem pool_mem).mp hf
  obtain ⟨p, hp, hbp, hsub⟩ := bound (chain_of_step width_lt hf hu he) hb he
  exact ⟨p, hp, hbp, fun i hi ↦ hm i hi _ (apply_mem_codomain hu hi) _ hp (hsub i hi)
    (he i hi).2.1⟩

theorem distributive : Distributive (poset M) (width M) := by
  intro R hr hm b hb
  have hd (i) (_hi : i ∈ width M) (p) (hp : p ∈ pool M) :
      ∃ q ∈ pool M, p ⊆ q ∧ (poset M).DecidesAt R i q := by
    by_cases h : ∃ q ∈ pool M, p ⊆ q ∧ R i q
    · obtain ⟨q, hq, hsub, hR⟩ := h
      exact ⟨q, hq, hsub, Or.inl hR⟩
    exact ⟨p, hp, subset_rfl, Or.inr fun r hr hle hR ↦ h ⟨r, hr, (le_iff.mp hle).2.2, hR⟩⟩
  have closed (i) (hi : i ∈ width M) (p) (hp : p ∈ pool M) (q) (hq : q ∈ pool M)
      (hs : p ⊆ q) (h : (poset M).DecidesAt R i p) : (poset M).DecidesAt R i q := by
    have hle := le_iff.mpr ⟨hq, hp, hs⟩
    exact h.imp (hm i hi p hp q hq hle) fun ht r hr hle' ↦ ht r hr (hle'.trans hle)
  obtain ⟨p, hp, hsub, h⟩ := meet ((poset M).definable_decidesAt hr) closed hd hb
  exact ⟨p, hp, le_iff.mpr ⟨hp, hb, hsub⟩, h⟩

end TopologyByExample.Forcing.Narrow
