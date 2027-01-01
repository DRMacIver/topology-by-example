/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CohenRowTraces
public import TopologyByExample.Theorems.AlphaProfile
public import TopologyByExample.Theorems.CohenAlpha.Colours
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# The Cohen trace hypothesis implies that α₁.₅ gives α₁

Ask for simultaneous infinite intersections with all earlier tests in
a list of length ω₂. Every trace almost contains every original row.
A diagonal union of tails then converges by the second trace condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal Ordinal Set Topology

namespace TopologyByExample.Alpha

open SetTheory.CohenRowTraces

namespace Cohen

/-- Separate two countable families of sets related by almost inclusion. -/
private theorem diagonal (s E : ℕ → Set ℕ) (he : ∀ n i, (s n \ E i).Finite) :
    ∃ B : Set ℕ, (∀ n, (s n \ B).Finite) ∧ ∀ i, (B \ E i).Finite := by
  let B := ⋃ n, {j ∈ s n | ∀ i ≤ n, j ∈ E i}
  refine ⟨B, fun n ↦ ?_, fun i ↦ ?_⟩
  · refine ((finite_Iic n).biUnion (t := fun i ↦ s n \ E i) fun i _ ↦ he n i).subset ?_
    rintro j ⟨hj, hmiss⟩
    by_contra h
    apply hmiss
    refine mem_iUnion.mpr ⟨n, hj, fun i hi ↦ ?_⟩
    exact by_contra fun hn ↦ h (mem_iUnion₂.mpr ⟨i, hi, hj, hn⟩)
  · refine ((finite_Iio i).biUnion (t := fun n ↦ s n \ E i) fun n _ ↦ he n i).subset ?_
    rintro j ⟨hj, hmiss⟩
    obtain ⟨n, hn, h⟩ := mem_iUnion.mp hj
    exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun hi ↦ hmiss (h i hi), hn, hmiss⟩

/-- Under the countable trace principle with continuum ℵ₂, simultaneous
infinite intersections for at most ℵ₁ tests on a fixed array suffice to
almost contain all its rows in a single converging set. -/
theorem capture (ht : Traces) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    {u : TopologicalSpace ℕ} {x : ℕ} {s : ℕ → Set ℕ}
    (h : ∀ F : Set (Set ℕ), #F ≤ ℵ₁ →
      ∃ A, @Converges ℕ u x A ∧ ∀ D ∈ F, D.Infinite → ∀ n, D ⊆ s n → (D ∩ A).Infinite) :
    ∃ B, @Converges ℕ u x B ∧ ∀ n, (s n \ B).Finite := by
  have hi : #Index = ℵ_ 2 := by rw [mk_toType, card_omega]
  obtain ⟨e⟩ : Nonempty (Index ≃ Set ℕ) := Cardinal.eq.mp (by rw [hi, mk_set_nat, hc])
  have bound (i : Index) : #(e '' Iio i) ≤ ℵ₁ := by
    refine mk_image_le.trans ?_
    have hlt : #(Iio i) < ℵ_ 2 :=
      (mk_Iio_lt i (by rw [hi, type_toType, ord_aleph])).trans_eq hi
    apply Order.lt_succ_iff.mp
    rwa [succ_aleph, one_add_one_eq_two]
  choose A ha hit using fun i ↦ h _ (bound i)
  obtain ⟨L, hL, hcof, htest⟩ := ht A
  have hl : L.Nonempty := by
    by_contra hn
    obtain ⟨i, hi⟩ := htest (fun _ ↦ ∅) (fun E hE ↦ (hn ⟨E, hE⟩).elim)
    obtain ⟨j, -, hj⟩ := hi 0
    exact hj
  obtain ⟨E, rfl⟩ := hL.exists_eq_range hl
  have he (n i : ℕ) : (s n \ E i).Finite := by
    let D := s n \ E i
    obtain ⟨j, hj, hsub⟩ := hcof _ (mem_range_self i) (e.symm D)
    have hd : D ∈ e '' Iio j := ⟨e.symm D, hj, e.apply_symm_apply D⟩
    by_contra hfin
    obtain ⟨m, hm, hm'⟩ := (hit j D hd hfin n sdiff_subset).nonempty
    exact hm.2 (hsub hm')
  obtain ⟨B, hb, hsub⟩ := diagonal s E he
  refine ⟨B, fun U hu ↦ ?_, hb⟩
  by_contra hbad
  have hinf : (B \ U).Infinite := hbad
  let W (k : ℕ) := (B \ U) \ Iic k
  have hw : ∀ T ∈ range E, ∀ k, (T ∩ W k).Nonempty := by
    rintro _ ⟨i, rfl⟩ k
    obtain ⟨m, hm, hm'⟩ := (hinf.sdiff ((hsub i).union (finite_Iic k))).nonempty
    refine ⟨m, ?_, hm, fun hmk ↦ hm' (.inr hmk)⟩
    exact by_contra fun hme ↦ hm' (.inl ⟨hm.1, hme⟩)
  obtain ⟨i, hi⟩ := htest W hw
  obtain ⟨k, hk⟩ := (ha i U hu).bddAbove
  obtain ⟨m, hm, hmu, hmk⟩ := hi k
  exact hmk (hk ⟨hm, hmu.2⟩)

end Cohen

/-- Under the Cohen trace hypothesis, α₁.₅ at a point implies α₁ there. -/
theorem Selects.one_of_half_of_traces (h : Hypothesis) {X : Type*} [TopologicalSpace X]
    {x : X} (hx : Selects .half x) : Selects .one x := by
  obtain ⟨u, a, -, -, -, he⟩ := point_model x
  have hhalf := (he .half).mpr hx
  apply (he .one).mp
  constructor
  intro y s hs _
  obtain ⟨B, hb, hcap⟩ := Cohen.capture h.1 h.2.1 fun F hf ↦
    Cohen.simultaneous (hhalf.out y) hs F (hf.trans_lt h.2.2)
  exact Rows.solution (k := .one) hs hb hcap

/-- Under the Cohen trace hypothesis, every α₁.₅ space is α₁. -/
theorem one_of_half_of_traces (h : Hypothesis) {X : Type*} [TopologicalSpace X]
    (hx : Space .half X) : Space .one X :=
  ⟨fun x ↦ Selects.one_of_half_of_traces h (hx.out x)⟩

end TopologyByExample.Alpha
