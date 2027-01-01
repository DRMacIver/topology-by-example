/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Fresh

/-!
# Preservation by the order with tests on indices

For a decision table write j at t if no condition with stem t
excludes j. For fixed j the successors making j newly available
form a small set. If infinitely many numbers are available already
we use that row. Otherwise first prevent all changes of availability
that can be prevented by a single assignment. A decision above the
bound must then pass through a stem at which a positive set of
successors makes new numbers available. The tests on indices apply
at this stem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

variable {A Pos Neg : ZFSet.{u}}

theorem uniform_rows (hi : I ∈ V) (hT : TestedIn V I) (hy : Y ∈ V)
    (hn : Tower.Narrow V A (aleph1In V)) (ha : A ∈ V)
    (hg : ∀ t ∈ natSeqs, ∀ j ∈ ZFSet.omega, ¬ Positive I fun k ↦ Avoid.Gap Y t k j) :
    ∃ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ξ ∈ η → ∀ t ∈ natSeqs,
      ((Often fun j ↦ ZFSet.pair t j ∈ Y) → Tower.Hits A η fun j ↦ ZFSet.pair t j ∈ Y) ∧
      (Positive I (Fresh Y t) → Offers I Y t A η) := by
  have hp : ∃ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ξ ∈ η → ∀ t ∈ natSeqs,
      Positive I (Fresh Y t) → Offers I Y t A η := by
    refine uniform_stems (by unfold Offers Positive Fresh Often Avoid.Gap snoc; zfdef)
      fun t ht ↦ ?_
    by_cases h : Positive I (Fresh Y t)
    · obtain ⟨ξ, hξ, hh⟩ := fresh_rows hT hy hn ha ht h (hg t ht)
      exact ⟨ξ, hξ, fun η hη hlt _ ↦ hh η hη hlt⟩
    exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun _ _ _ h' ↦ (h h').elim⟩
  obtain ⟨ξ, hξ, hh⟩ := hp
  obtain ⟨ζ, hζ, hh'⟩ := hn.sections ha natSeqs_mem isCountableIn_finSeqs_omega hy
  have ho := isOrdinal_aleph1In (M := V)
  rcases (ho.mem hξ).subset_total (ho.mem hζ) with h | h
  · exact ⟨ζ, hζ, fun η hη hlt t ht ↦ ⟨hh' η hη hlt _ ht,
      hh η hη ((ho.mem hξ).mem_of_subset_of_mem (ho.mem hη) h hlt) _ ht⟩⟩
  exact ⟨ξ, hξ, fun η hη hlt t ht ↦ ⟨hh' η hη
    ((ho.mem hζ).mem_of_subset_of_mem (ho.mem hη) h hlt) _ ht, hh η hη hlt _ ht⟩⟩

theorem gaps_small (hid : IdealIn V I) (hc : Avoid.IsCopy (assignments V I) R O e)
    (hy : ∀ t ∈ natSeqs, ∀ j, ZFSet.pair t j ∈ Y ↔ Avoid.Open (assignments V I) O e Neg t j)
    (hm : ∀ j p q, ZFSet.pair j p ∈ Neg → ZFSet.pair q p ∈ R → ZFSet.pair j q ∈ Neg)
    (ht : t ∈ natSeqs) (hj : j ∈ ZFSet.omega) : ¬ Positive I fun k ↦ Avoid.Gap Y t k j := by
  intro hp
  have h : ZFSet.pair t j ∉ Y := fun h ↦ hp ⟨∅, hid.2.2.1 _ ZFSet.omega_zero,
    fun _ _ hk ↦ (hk.2 h).elim⟩
  rw [hy _ ht] at h
  simp only [Avoid.Open, not_and, not_forall, not_not] at h
  obtain ⟨p, ho, φ, hφ, he, hn⟩ := h hj
  refine (mem_assignments.mp hφ).2.2 t ht (positive_mono hp fun k hk hg ↦ ?_)
  by_contra hfree
  have ht' := snoc_mem_finSeqs ht hk
  obtain ⟨q, hq, he'⟩ := hc.surj _ ht' _ hφ
  have hl := (hc.le_iff q hq p ho _ ht' t ht _ hφ _ hφ he' he).mpr (.step ht hk hfree)
  exact ((hy _ ht' j).mp hg.1).2 q hq _ hφ he' (hm _ _ _ hn hl)

/-- The orders obtained from ideals with index tests preserve narrowness. -/
theorem robust (hi : I ∈ V) (hid : IdealIn V I) (hT : TestedIn V I)
    (he : e ∈ V) (hc : Avoid.IsCopy (assignments V I) R (aleph1In V) e)
    (ha : A ∈ V) (hn : Tower.Narrow V A (aleph1In V))
    (hR : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V)) : Tower.Robust V A (aleph1In V) R := by
  intro Neg hNeg Pos hm hp hnp p hpos
  obtain ⟨Y, hy, -, hopen⟩ := exists_open_set (assignments_mem hi) aleph1In_mem he hNeg
  obtain ⟨ξ, hξ, hh⟩ := uniform_rows hi hT hy hn ha
    (fun _ ht _ hj ↦ gaps_small hid hc hopen hm ht hj)
  refine ⟨ξ, hξ, fun η hη hlt q hqp m hw ↦ ?_⟩
  obtain ⟨hq, hpo⟩ := ZFSet.pair_mem_prod.mp (hR hqp)
  obtain ⟨s, hs, φ, hφ, hq'⟩ := hc.total q hq
  by_cases ho : Often fun j ↦ ZFSet.pair s j ∈ Y
  · obtain ⟨j, hj, hmj, hja, hjy⟩ := (hh η hη hlt s hs).1 ho m hw
    exact ⟨j, hj, hmj, hja, ((hopen _ hs j).mp hjy).2 q hq _ hφ hq'⟩
  obtain ⟨b, hb, hbound⟩ := not_often ho
  have hu := union_assignments hid hφ (hold_mem hid hi hy)
  obtain ⟨v, hv, hv'⟩ := hc.surj s hs _ hu
  have hvq := (hc.le_iff v hv q hq s hs s hs _ hu _ hφ hv' hq').mpr
    (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨r, hrv, i, hi', hbi, hip⟩ := hpos v (hc.trans hv hq hpo hvq hqp) b hb
  have hr := (ZFSet.pair_mem_prod.mp (hR hrv)).1
  obtain ⟨t, ht, ψ, hψ, hr'⟩ := hc.total r hr
  have hl := (hc.le_iff r hr v hv t ht s hs _ hψ _ hu hr' hv').mp hrv
  have hit : ZFSet.pair t i ∈ Y := by
    refine (hopen t ht i).mpr ⟨hi', fun w hw χ hχ hw' hwneg ↦ ?_⟩
    have hboth := union_assignments hid hψ hχ
    obtain ⟨z, hz, hz'⟩ := hc.surj t ht _ hboth
    have hzr := (hc.le_iff z hz r hr t ht t ht _ hboth _ hψ hz' hr').mpr
      (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
    have hzw := (hc.le_iff z hz w hw t ht t ht _ hboth _ hχ hz' hw').mpr
      (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
    exact hnp i z (hm _ _ _ hwneg hzw) (hp _ _ _ hip hzr)
  obtain ⟨u, hu, hle, hf⟩ := first_change hs ht hl hi'
    (fun h ↦ ZFSet.mem_asymm hbi (hbound _ hi' h)) hit
  obtain ⟨Z, hz, hsmall⟩ := not_not.mp ((mem_assignments.mp hφ).2.2 _ hu)
  obtain ⟨j, hj, hmj, hja, k, hk, hkz, hgap⟩ := (hh η hη hlt _ hu).2 hf _ hz m hw
  have hu' := snoc_mem_finSeqs hu hk
  obtain ⟨w, hw, hw'⟩ := hc.surj _ hu' _ hφ
  have hl' := (ALe.step hu hk (fun h ↦ hkz (hsmall k hk h))).trans hle hu' hu
  have hwq := (hc.le_iff w hw q hq _ hu' s hs _ hφ _ hφ hw' hq').mpr hl'
  exact ⟨j, hj, hmj, hja, fun h ↦ ((hopen _ hu' j).mp hgap.1).2
    w hw _ hφ hw' (hm _ _ _ h hwq)⟩

end TopologyByExample.Forcing.Malykhin
