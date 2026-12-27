/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Real
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Posets represented by sets of positive measure

A `MeasureRep` represents the conditions of a poset in a transitive model by measurable subsets
of positive measure of a probability space, which need not belong to the model. The representation
respects the order, intersections of positive measure and finite unions. Finitely many
members of a maximal antichain of the model cover the space up to any positive error, and measures
can be compared in the model.

A set of conditions is regular if it is closed under stronger conditions, and contains each
condition below which it is dense. The conditions in a regular set approximate its union, and so
do the conditions with no extension in the set for the complement of the union.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory

/-- A representation of a poset in a transitive model by measurable sets of positive measure. -/
structure MeasureRep (M : Set ZFSet.{u}) [TransitiveModel M] (P : ForcingPoset M) where
  /-- The probability space. -/
  X : Type v
  /-- Its measurable sets. -/
  [measurableSpace : MeasurableSpace X]
  /-- The measure. -/
  μ : Measure X
  /-- The space has measure one. -/
  [isProbabilityMeasure : IsProbabilityMeasure μ]
  /-- The set represented by a condition. -/
  c : ZFSet.{u} → Set X
  /-- Conditions represent measurable sets. -/
  meas : ∀ p ∈ P.P, MeasurableSet (c p)
  /-- Conditions have positive measure. -/
  pos : ∀ p ∈ P.P, 0 < μ.real (c p)
  /-- Stronger conditions represent smaller sets. -/
  mono : ∀ p q, P.Le p q → c p ⊆ c q
  /-- Conditions meeting in positive measure have a meet. -/
  inter : ∀ p ∈ P.P, ∀ q ∈ P.P, 0 < μ.real (c p ∩ c q) →
    ∃ r, P.Le r p ∧ P.Le r q ∧ c r = c p ∩ c q
  /-- The union of two represented sets is represented. -/
  union : ∀ p ∈ P.P, ∀ q ∈ P.P, ∃ r ∈ P.P, c r = c p ∪ c q
  /-- Finitely many members of a maximal antichain cover almost everything. -/
  exhaust : ∀ A ∈ M, A ⊆ P.P → P.IsAntichain A → (∀ p ∈ P.P, ∃ a ∈ A, P.Compat p a) →
    ∀ ε : ℝ, 0 < ε → ∃ Q : Finset ZFSet.{u}, (∀ q ∈ Q, q ∈ A) ∧ μ.real (⋃ q ∈ Q, c q)ᶜ < ε
  /-- Integral multiples of measures can be compared in the model. -/
  compare : ∀ B : ℕ, DefinablePred M (fun ρ ↦ ρ 0 ∈ P.P ∧ ρ 1 ∈ P.P ∧ ∃ a b : ℕ,
    ρ 2 = zfNat a ∧ ρ 3 = zfNat b ∧ (a : ℝ) * μ.real (c (ρ 0)) ≤ B * b * μ.real (c (ρ 1)))

attribute [instance] MeasureRep.measurableSpace MeasureRep.isProbabilityMeasure

/-- A definable set of conditions which is closed under stronger conditions and contains each
condition below which it is dense. -/
structure IsRegularSet {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (S : ZFSet.{u} → Prop) : Prop where
  /-- The set is definable in the model. -/
  definable : Definable1 M S
  /-- The set is closed under stronger conditions. -/
  down : ∀ p q, P.Le q p → S p → S q
  /-- The set contains each condition below which it is dense. -/
  up : ∀ p ∈ P.P, (∀ q, P.Le q p → ∃ r, P.Le r q ∧ S r) → S p

/-- The conditions without extensions in `S`. -/
@[expose] def Perp {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (S : ZFSet.{u} → Prop) (p : ZFSet.{u}) : Prop :=
  p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p → ¬ S q

/-- The conditions with no extension in a regular set form a regular set. -/
theorem IsRegularSet.perp {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
    {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) : IsRegularSet P (Perp P S) where
  definable := ((DefinablePred.mem_const P.P_mem 0).and (DefinablePred.ball_const trans P.P_mem
    ((P.delta0_le 0 1).toDefinable.imp (hS.definable.reindex (fun _ ↦ 0)).not))).of_iff
      fun _ _ ↦ Iff.rfl
  down p q hqp h := ⟨hqp.mem_left, fun r hr hrq ↦ h.2 r hr (hrq.trans hqp)⟩
  up p hp h := ⟨hp, fun q hq hqp hSq ↦ by
    obtain ⟨r, hrq, hr⟩ := h q hqp
    exact hr.2 r hr.1 (.refl hr.1) (hS.down _ _ hrq hSq)⟩

namespace MeasureRep

section Basic

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} (m : MeasureRep.{u, v} M P)
include m

/-- Conditions meeting in positive measure are compatible. -/
theorem null_of_not_compat {p q : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P)
    (h : ¬ P.Compat p q) : m.μ.real (m.c p ∩ m.c q) = 0 := by
  by_contra h0
  obtain ⟨r, h1, h2, -⟩ := m.inter p hp q hq (lt_of_le_of_ne measureReal_nonneg (Ne.symm h0))
  exact h ⟨r, h1.mem_left, h1, h2⟩

/-- Finitely many almost disjoint members of a definable dense set cover almost everything. -/
theorem exhaust_dense {D : ZFSet.{u} → Prop} (hD : Definable1 M D)
    (hd : ∀ p ∈ P.P, ∃ q, P.Le q p ∧ D q) {ε : ℝ} (hε : 0 < ε) :
    ∃ Q : Finset ZFSet.{u}, (∀ q ∈ Q, q ∈ P.P ∧ D q) ∧
      (∀ q ∈ Q, ∀ r ∈ Q, q ≠ r → m.μ.real (m.c q ∩ m.c r) = 0) ∧
      m.μ.real (⋃ q ∈ Q, m.c q)ᶜ < ε := by
  obtain ⟨A, hA, hAD, hmax⟩ := exists_max_antichain_in_subset P
    (sep_mem_of_definable hD P.P_mem) ZFSet.sep_subset
  obtain ⟨hAM, ha⟩ := (mem_antichainsIn P).mp hA
  have hAP (q : ZFSet.{u}) (h : q ∈ A) := ZFSet.mem_sep.mp (hAD h)
  obtain ⟨Q, hQ, h⟩ := m.exhaust A hAM (fun q h ↦ (hAP q h).1) ha (fun p hp ↦ by
    obtain ⟨q, hqp, hq⟩ := hd p hp
    obtain ⟨a, haA, r, hr, hrq, hra⟩ := hmax q (ZFSet.mem_sep.mpr ⟨hqp.mem_left, hq⟩)
    exact ⟨a, haA, r, hr, hrq.trans hqp, hra⟩) ε hε
  exact ⟨Q, fun q h ↦ hAP q (hQ q h), fun q hq r hr hne ↦ m.null_of_not_compat (hAP q (hQ q hq)).1
    (hAP r (hQ r hr)).1 (ha.2 q (hQ q hq) r (hQ r hr) hne), h⟩

/-- Finitely many almost disjoint conditions which lie in a regular set, or have no extension in
it, cover almost everything. -/
theorem exhaust_decides {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) {ε : ℝ} (hε : 0 < ε) :
    ∃ Q : Finset ZFSet.{u}, (∀ q ∈ Q, q ∈ P.P ∧ (S q ∨ Perp P S q)) ∧
      (∀ q ∈ Q, ∀ r ∈ Q, q ≠ r → m.μ.real (m.c q ∩ m.c r) = 0) ∧
      m.μ.real (⋃ q ∈ Q, m.c q)ᶜ < ε :=
  m.exhaust_dense (D := fun q ↦ S q ∨ Perp P S q)
    ((hS.definable.or hS.perp.definable).of_iff fun _ _ ↦ Iff.rfl) (fun p hp ↦ by
    by_cases h : ∃ q ∈ P.P, P.Le q p ∧ S q
    · obtain ⟨q, -, h1, h2⟩ := h
      exact ⟨q, h1, .inl h2⟩
    · push Not at h
      exact ⟨p, .refl hp, .inr ⟨hp, h⟩⟩) hε

/-- Finite nonempty unions of represented sets are represented. -/
theorem exists_biUnion (Q : Finset ZFSet.{u}) (hne : Q.Nonempty) (hQ : ∀ q ∈ Q, q ∈ P.P) :
    ∃ r ∈ P.P, m.c r = ⋃ q ∈ Q, m.c q := by
  induction hne using Finset.Nonempty.cons_induction with
  | singleton a => exact ⟨a, hQ a (by simp), by simp⟩
  | cons a s ha _ ih =>
    obtain ⟨r, hr, hrc⟩ := ih fun q hq ↦ hQ q (Finset.mem_cons_of_mem hq)
    obtain ⟨t, ht, htc⟩ := m.union a (hQ a (Finset.mem_cons_self _ _)) r hr
    exact ⟨t, ht, by rw [htc, hrc]; simp⟩

/-- The union of the sets represented by the conditions with a property. -/
@[expose] def event (S : ZFSet.{u} → Prop) : Set m.X := ⋃ q ∈ {q | q ∈ P.P ∧ S q}, m.c q

/-- The set of a condition with a property lies in the event of the property. -/
theorem subset_event {S : ZFSet.{u} → Prop} {q : ZFSet.{u}} (hq : q ∈ P.P) (h : S q) :
    m.c q ⊆ m.event S := fun _ hx ↦ Set.mem_biUnion (Set.mem_ofPred.mpr ⟨hq, h⟩) hx

/-- A condition whose set is contained in a finite union of sets meets one of them. -/
theorem exists_pos_of_subset {r : ZFSet.{u}} (hr : r ∈ P.P) {Q : Finset ZFSet.{u}}
    {d : ZFSet.{u} → Set m.X} (h : m.c r ⊆ ⋃ q ∈ Q, d q) :
    ∃ q ∈ Q, 0 < m.μ.real (m.c r ∩ d q) := by
  by_contra hno
  push Not at hno
  refine (m.pos r hr).not_ge ?_
  calc m.μ.real (m.c r) ≤ m.μ.real (⋃ q ∈ Q, m.c r ∩ d q) :=
        measureReal_mono (fun x hx ↦ by
          obtain ⟨q, hq, hxq⟩ := Set.mem_iUnion₂.mp (h hx)
          exact Set.mem_iUnion₂.mpr ⟨q, hq, hx, hxq⟩) (measure_ne_top _ _)
    _ ≤ ∑ q ∈ Q, m.μ.real (m.c r ∩ d q) := measureReal_biUnion_finset_le _ _
    _ ≤ 0 := Finset.sum_nonpos hno

end Basic

section Countable

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
include m

omit m in
/-- Only countably many conditions have a given property. -/
theorem countable_setOf (S : ZFSet.{u} → Prop) : {q | q ∈ P.P ∧ S q}.Countable :=
  M.countable.mono fun _ h ↦ M.model.trans P.P_mem h.1

/-- The event of a property of conditions is measurable. -/
theorem measurableSet_event (S : ZFSet.{u} → Prop) : MeasurableSet (m.event S) :=
  .biUnion (countable_setOf S) fun q hq ↦ m.meas q hq.1

/-- A condition with no extension in `S` is almost disjoint from the union of `S`. -/
theorem null_inter_event {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) {q : ZFSet.{u}}
    (hq : Perp P S q) : m.μ.real (m.c q ∩ m.event S) = 0 := by
  have h : m.μ (⋃ r ∈ {r | r ∈ P.P ∧ S r}, m.c q ∩ m.c r) = 0 := by
    refine (measure_biUnion_null_iff (countable_setOf S)).mpr fun r hr ↦ ?_
    refine (measureReal_eq_zero_iff).mp (m.null_of_not_compat hq.1 hr.1 ?_)
    rintro ⟨t, ht, htq, htr⟩
    exact hq.2 t ht htq (hS.down _ _ htr hr.2)
  rw [event, Set.inter_iUnion₂, measureReal_def, h, ENNReal.toReal_zero]

/-- The unions of a regular set and of the conditions without extensions in it cover almost
everything. -/
theorem null_compl {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) :
    m.μ.real (m.event S ∪ m.event (Perp P S))ᶜ = 0 := by
  refine le_antisymm (le_of_forall_pos_lt_add fun ε hε ↦ ?_) measureReal_nonneg
  obtain ⟨Q, hQ, -, h⟩ := m.exhaust_decides hS hε
  rw [zero_add]
  refine (measureReal_mono (Set.compl_subset_compl.mpr ?_)).trans_lt h
  refine Set.iUnion₂_subset fun q hq ↦ ?_
  rcases (hQ q hq).2 with h | h
  · exact (m.subset_event (hQ q hq).1 h).trans Set.subset_union_left
  · exact (m.subset_event (hQ q hq).1 h).trans Set.subset_union_right

/-- A condition in a regular set, below `p`, which almost fills the part of `p` in the set. -/
theorem exists_approx {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) {p : ZFSet.{u}}
    (hp : p ∈ P.P) (h0 : 0 < m.μ.real (m.c p ∩ m.event S)) {ε : ℝ} (hε : 0 < ε) :
    ∃ r, P.Le r p ∧ S r ∧ m.μ.real ((m.c p ∩ m.event S) \ m.c r) < ε := by
  classical
  obtain ⟨Q, hQ, -, h⟩ := m.exhaust_decides hS (lt_min hε h0)
  let Q₁ := Q.filter fun q ↦ S q ∧ 0 < m.μ.real (m.c p ∩ m.c q)
  have hex (q : ZFSet.{u}) : ∃ r, q ∈ Q₁ → P.Le r p ∧ P.Le r q ∧ m.c r = m.c p ∩ m.c q := by
    by_cases hq : q ∈ Q₁
    · obtain ⟨hq, -, h⟩ := Finset.mem_filter.mp hq
      obtain ⟨r, hr⟩ := m.inter p hp q (hQ q hq).1 h
      exact ⟨r, fun _ ↦ hr⟩
    · exact ⟨∅, fun h ↦ (hq h).elim⟩
  choose t ht using hex
  let V := ⋃ q ∈ Q₁, m.c p ∩ m.c q
  -- the part of `p` in the set and outside `V` is small
  have hV : m.μ.real ((m.c p ∩ m.event S) \ V) < min ε (m.μ.real (m.c p ∩ m.event S)) := by
    refine lt_of_le_of_lt ?_ h
    have hn : m.μ.real (⋃ q ∈ Q \ Q₁, m.c p ∩ m.event S ∩ m.c q) = 0 := by
      refine le_antisymm ((measureReal_biUnion_finset_le _ _).trans
        (Finset.sum_nonpos fun q hq ↦ ?_)) measureReal_nonneg
      obtain ⟨hq, hq1⟩ := Finset.mem_sdiff.mp hq
      rcases (hQ q hq).2 with hS' | hS'
      · have : ¬ 0 < m.μ.real (m.c p ∩ m.c q) := fun h ↦ hq1 (Finset.mem_filter.mpr ⟨hq, hS', h⟩)
        exact (measureReal_mono (by gcongr; exact Set.inter_subset_left)).trans (not_lt.mp this)
      · refine (measureReal_mono ?_).trans (m.null_inter_event hS hS').le
        exact fun x hx ↦ ⟨hx.2, hx.1.2⟩
    calc _ ≤ m.μ.real ((⋃ q ∈ Q, m.c q)ᶜ ∪ ⋃ q ∈ Q \ Q₁, m.c p ∩ m.event S ∩ m.c q) := by
          refine measureReal_mono fun x ⟨hx, hxV⟩ ↦ ?_
          by_cases hxQ : x ∈ ⋃ q ∈ Q, m.c q
          · obtain ⟨q, hq, hxq⟩ := Set.mem_iUnion₂.mp hxQ
            refine .inr (Set.mem_iUnion₂.mpr
              ⟨q, Finset.mem_sdiff.mpr ⟨hq, fun h ↦ hxV ?_⟩, hx, hxq⟩)
            exact Set.mem_iUnion₂.mpr ⟨q, h, hx.1, hxq⟩
          · exact .inl hxQ
      _ ≤ _ := measureReal_union_le _ _
      _ = _ := by rw [hn, add_zero]
  have hne : Q₁.Nonempty := by
    by_contra hne
    rw [Finset.not_nonempty_iff_eq_empty] at hne
    have : V = ∅ := by simp [V, hne]
    rw [this, Set.sdiff_empty] at hV
    exact (hV.trans_le (min_le_right _ _)).false
  obtain ⟨r₀, hr₀, hc⟩ := m.exists_biUnion (Q₁.image t) (hne.image t) fun q hq ↦ by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hq
    exact (ht a ha).1.mem_left
  have hcV : m.c r₀ = V := by
    rw [hc, Finset.set_biUnion_finset_image]
    exact Set.iUnion₂_congr fun q hq ↦ (ht q hq).2.2
  have hVp : V ⊆ m.c p := Set.iUnion₂_subset fun q _ ↦ Set.inter_subset_left
  have hcp : m.c p ∩ m.c r₀ = V := by rw [hcV, Set.inter_eq_right.mpr hVp]
  obtain ⟨r, hrp, hr0, hrc⟩ := m.inter p hp r₀ hr₀ (by rw [hcp, ← hcV]; exact m.pos r₀ hr₀)
  rw [hcp] at hrc
  refine ⟨r, hrp, hS.up r hrp.mem_left fun q hq ↦ ?_, hrc ▸ hV.trans_le (min_le_left _ _)⟩
  obtain ⟨a, ha, hpos⟩ := m.exists_pos_of_subset hq.mem_left
    (((m.mono q r hq).trans hrc.subset).trans (Set.Subset.refl V))
  rw [← (ht a ha).2.2] at hpos
  obtain ⟨s, hsq, hst, -⟩ := m.inter q hq.mem_left (t a) (ht a ha).1.mem_left hpos
  exact ⟨s, hsq, hS.down _ _ (hst.trans (ht a ha).2.1) (Finset.mem_filter.mp ha).2.1⟩

/-- A condition below `p` without extensions in a regular set, which almost fills the part of `p`
outside the union of the set. -/
theorem exists_approx_perp {S : ZFSet.{u} → Prop} (hS : IsRegularSet P S) {p : ZFSet.{u}}
    (hp : p ∈ P.P) (h0 : 0 < m.μ.real (m.c p \ m.event S)) {ε : ℝ} (hε : 0 < ε) :
    ∃ r, P.Le r p ∧ Perp P S r ∧ m.μ.real ((m.c p \ m.event S) \ m.c r) < ε := by
  have hle (T : Set m.X) : m.μ.real ((m.c p \ m.event S) \ T) ≤
      m.μ.real ((m.c p ∩ m.event (Perp P S)) \ T) := by
    calc _ ≤ m.μ.real ((m.c p ∩ m.event (Perp P S)) \ T ∪
          (m.event S ∪ m.event (Perp P S))ᶜ) := by
          refine measureReal_mono fun x ⟨⟨hx, hxS⟩, hT⟩ ↦ ?_
          by_cases h : x ∈ m.event (Perp P S)
          · exact .inl ⟨⟨hx, h⟩, hT⟩
          · exact .inr fun h' ↦ h'.elim hxS h
      _ ≤ _ := measureReal_union_le _ _
      _ = _ := by rw [m.null_compl hS, add_zero]
  obtain ⟨r, hrp, hr, h⟩ := m.exists_approx hS.perp hp (by
    simpa using h0.trans_le (by simpa using hle ∅)) hε
  exact ⟨r, hrp, hr, (hle _).trans_lt h⟩

/-- The largest condition has measure one. -/
theorem measure_one : m.μ.real (m.c P.one) = 1 := by
  refine le_antisymm measureReal_le_one
    (le_of_forall_pos_lt_add fun ε hε ↦ ?_)
  obtain ⟨Q, hQ, h⟩ := m.exhaust {P.one} (singleton_mem P.one_mem)
    (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ P.one_mem_P)
    ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ P.one_mem_P, fun p hp q hq hne ↦
      (hne ((ZFSet.mem_singleton.mp hp).trans (ZFSet.mem_singleton.mp hq).symm)).elim⟩
    (fun p hp ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, p, hp, .refl hp, P.le_one p hp⟩) ε hε
  have h1 : (⋃ q ∈ Q, m.c q) ⊆ m.c P.one :=
    Set.iUnion₂_subset fun q hq ↦ (ZFSet.mem_singleton.mp (hQ q hq) ▸ subset_rfl)
  have h2 := (measureReal_mono (μ := m.μ) (Set.compl_subset_compl.mpr h1)).trans_lt h
  rw [measureReal_compl (m.meas _ P.one_mem_P)] at h2
  simp only [probReal_univ] at h2
  linarith

end Countable

end MeasureRep

end TopologyByExample.Forcing
