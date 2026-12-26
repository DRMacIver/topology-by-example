/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Preparation

/-!
# Extending coherent families

Number a countable family injectively by natural numbers. To assign a
new domain, use the first member covering a coordinate, with zero as the
default. Each old assignment only sees deviations caused by finitely many
earlier members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E X s t v a b e i j k : ZFSet.{u}}

variable {wide : Bool} {Y : ZFSet.{u}}

/-- Choose the value from the first assignment with this coordinate. -/
def First (a e i j : ZFSet.{u}) : Prop :=
  (j = ∅ ∧ ∀ s ∈ a, i ∉ dom s) ∨
    ∃ s ∈ a, ∃ n ∈ ZFSet.omega, ZFSet.pair s n ∈ e ∧ ZFSet.pair i j ∈ s ∧
      ∀ t ∈ a, ∀ m ∈ n, ZFSet.pair t m ∈ e → i ∉ dom t

/-- The graph of the first available choice on `X`. -/
def priority (X a e : ZFSet.{u}) (Y : ZFSet.{u} := ZFSet.omega) :=
  ZFSet.pairSep (First a e) X Y

/-- The graph is internal. -/
theorem priority_mem (hY : Y ∈ V) (hX : X ∈ V) (ha : a ∈ V) (he : e ∈ V) :
    priority X a e Y ∈ V :=
  pairSep_mem (by unfold First; zfdef) hX hY

/-- Characterisation by the first available choice. -/
theorem mem_priority : ZFSet.pair i j ∈ priority X a e Y ↔
    i ∈ X ∧ j ∈ Y ∧ First a e i j := Filling.pair_mem_pairSep

/-- Every coordinate has a first value. -/
theorem first_exists {hD : D ∈ V} (ha : a ∈ (prep hD wide).P) (he : IsInjection a ZFSet.omega e)
    (i : ZFSet.{u}) : ∃ j ∈ letters V wide, First a e i j := by
  classical
  by_cases h : ∃ s ∈ a, i ∈ dom s
  · let P (n : ℕ) := ∃ s ∈ a, ZFSet.pair s (zfNat n) ∈ e ∧ i ∈ dom s
    have hn : ∃ n, P n := by
      obtain ⟨s, hs, hi⟩ := h
      obtain ⟨m, hm', -⟩ := he.1.2 s hs
      have hm := (ZFSet.pair_mem_prod.mp (he.1.1 hm')).2
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨n, s, hs, hm', hi⟩
    obtain ⟨s, hs, hns, hi⟩ := Nat.find_spec hn
    obtain ⟨j, hj⟩ := mem_dom.mp hi
    have hs' := (mem_assignments hD).mp ((mem_prep.mp ha).2.1 hs)
    refine ⟨j, (ZFSet.pair_mem_prod.mp (hs'.2.1 hj)).2,
      .inr ⟨s, hs, _, zfNat_mem_omega _, hns, hj, ?_⟩⟩
    intro t ht m hm he' hi'
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he.1.1 he')).2
    exact Nat.find_min hn ((zfNat_mem_zfNat_iff _ _).mp hm) ⟨t, ht, he', hi'⟩
  · exact ⟨_, omega_subset_letters (zfNat_mem_omega 0), .inl ⟨rfl, fun s hs hi ↦ h ⟨s, hs, hi⟩⟩⟩

/-- Injective numbering makes the first value unique. -/
theorem first_unique {hD : D ∈ V} (ha : a ∈ (prep hD wide).P) (he : IsInjection a ZFSet.omega e)
    (hj : First a e i j) (hk : First a e i k) : j = k := by
  rcases hj with ⟨rfl, h⟩ | ⟨s, hs, m, hm, hsm, hj, hs'⟩ <;>
    rcases hk with ⟨rfl, h'⟩ | ⟨t, ht, n, hn, htn, hk, ht'⟩
  · rfl
  · exact (h t ht (mem_dom.mpr ⟨_, hk⟩)).elim
  · exact (h' s hs (mem_dom.mpr ⟨_, hj⟩)).elim
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rcases lt_trichotomy m n with h | rfl | h
    · exact (ht' s hs _ ((zfNat_mem_zfNat_iff _ _).mpr h) hsm (mem_dom.mpr ⟨_, hj⟩)).elim
    · obtain rfl := he.2 s hs t ht _ (zfNat_mem_omega _) hsm htn
      exact ((mem_assignments hD).mp ((mem_prep.mp ha).2.1 hs)).2.2.1.2 i j k hj hk
    · exact (hs' t ht _ ((zfNat_mem_zfNat_iff _ _).mpr h) htn (mem_dom.mpr ⟨_, hk⟩)).elim

/-- The graph gives a total function on the prescribed domain. -/
theorem priority_func {hD : D ∈ V} (ha : a ∈ (prep hD wide).P) (he : IsInjection a ZFSet.omega e) :
    ZFSet.IsFunc X (letters V wide) (priority X a e (letters V wide)) := by
  refine ⟨Filling.pairSep_subset, fun i hi ↦ ?_⟩
  obtain ⟨j, hj, h⟩ := first_exists ha he i
  exact ⟨j, mem_priority.mpr ⟨hi, hj, h⟩, fun k hk ↦
    first_unique ha he (mem_priority.mp hk).2.2 h⟩

private def earlier (a e s : ZFSet.{u}) (n : ℕ) :=
  {i | ∃ t ∈ a, ∃ m ∈ zfNat n, ZFSet.pair t m ∈ e ∧ i ∈ clashes t s}

private theorem earlier_finite {hD : D ∈ V} (ha : a ∈ (prep hD wide).P)
    (he : IsInjection a ZFSet.omega e) (hs : s ∈ a) (n : ℕ) :
    (earlier a e s n).Finite := by
  induction n with
  | zero =>
    refine Set.finite_empty.subset ?_
    rintro _ ⟨_, _, m, hm, -⟩
    exact (ZFSet.notMem_empty m hm).elim
  | succ n ih =>
    by_cases h : ∃ t ∈ a, ZFSet.pair t (zfNat n) ∈ e
    · obtain ⟨t, ht, ht'⟩ := h
      refine (ih.union ((mem_prep.mp ha).2.2.2 t ht s hs)).subset ?_
      rintro i ⟨r, hr, m, hm, hr', hi⟩
      rcases ZFSet.mem_insert_iff.mp hm with rfl | hm
      · obtain rfl := he.2 r hr t ht _ (zfNat_mem_omega n) hr' ht'
        exact .inr hi
      · exact .inl ⟨r, hr, m, hm, hr', hi⟩
    · refine ih.subset ?_
      rintro i ⟨r, hr, m, hm, hr', hi⟩
      rcases ZFSet.mem_insert_iff.mp hm with rfl | hm
      · exact (h ⟨r, hr, hr'⟩).elim
      · exact ⟨r, hr, m, hm, hr', hi⟩

/-- Coherence of the graph with every old assignment. -/
theorem priority_coherent {hD : D ∈ V} (ha : a ∈ (prep hD wide).P)
    (he : IsInjection a ZFSet.omega e) (hs : s ∈ a) :
    Coherent (priority X a e (letters V wide)) s := by
  obtain ⟨n, hsn, -⟩ := he.1.2 s hs
  have hn := (ZFSet.pair_mem_prod.mp (he.1.1 hsn)).2
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine (earlier_finite ha he hs (n + 1)).subset ?_
  rintro i ⟨j, k, hj, hk, hne⟩
  rcases (mem_priority.mp hj).2.2 with ⟨_, hh⟩ | ⟨t, ht, m, hm, htm, hj', hh⟩
  · exact (hh s hs (mem_dom.mpr ⟨_, hk⟩)).elim
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have h : m ≤ n := le_of_not_gt fun h ↦
    hh s hs _ ((zfNat_mem_zfNat_iff _ _).mpr h) hsn (mem_dom.mpr ⟨_, hk⟩)
  exact ⟨t, ht, _, (zfNat_mem_zfNat_iff _ _).mpr (Nat.lt_succ_of_le h),
    htm, ⟨j, k, hj', hk, hne⟩⟩

/-- A condition can be extended by an assignment on any countable set of coordinates. -/
theorem exists_prep_cover {hD : D ∈ V} (ha : a ∈ (prep hD wide).P) (hX : X ∈ V)
    (hs : X ⊆ D) (hc : IsCountableIn V X) :
    ∃ s, (prep hD wide).Le (insert s a) a ∧ dom s = X := by
  obtain ⟨hm, -, ⟨e, he, hi⟩, -⟩ := mem_prep.mp ha
  have hf : ZFSet.IsFunc X (letters V wide) (priority X a e (letters V wide)) := priority_func ha hi
  have hp : priority X a e (letters V wide) ∈ assignments V X wide :=
    (mem_assignments hX).mpr ⟨priority_mem letters_mem hX hm he, hf.1, isFunction_of_isFunc hf,
      (dom_eq_of_isFunc hf).symm ▸ hc⟩
  exact ⟨_, insert_prep ha (assignments_mono hX hD hs hp)
    (fun _ ht ↦ priority_coherent ha hi ht), dom_eq_of_isFunc hf⟩

/-- A condition can cover its entire support by one of its members. -/
theorem exists_prep_anchor {hD : D ∈ V} (ha : a ∈ (prep hD wide).P) :
    ∃ s, (prep hD wide).Le (insert s a) a ∧ dom s = support a :=
  exists_prep_cover ha (support_mem (mem_prep.mp ha).1) (support_sub ha) (support_countable ha)

end TopologyByExample.Forcing.CapturePatterns
