/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.ListTowerSpace

/-!
# Finite selections from a small nonmeagre set

Given countably many unions of cones, take a single list approximating all their closed
complements infinitely often. For union number `n`, take an approximation at an index at least
`n`. Its complement is a compact subset of the union. Eventually it covers every relevant
cone above a fixed countable ordinal, since a nonempty intersection with the approximation
would have measure greater than the approximation error. Diagonalisation takes care of
the remaining countably many cones.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology MeasureTheory Filter TopologicalSpace Cardinal
open scoped ENNReal

namespace TopologyByExample.ConeSpaces

open CardinalCharacteristics

/-- Countably many closed sets on an initial segment have clopen supersets which eventually
miss each sufficiently late tower set whenever the original intersection has measure zero. -/
def SimultaneousAvoidance (K : OmegaOne → Set Pt) : Prop :=
  ∀ b (F : ℕ → Set Pt), (∀ n, IsClosed (F n)) → (∀ n, Det (Iio b) (F n)) →
    ∃ a' ≥ b, ∃ E : ℕ → Set Pt, (∀ n, IsClopen (E n)) ∧ (∀ n, F n ⊆ E n) ∧
      ∀ a ≥ a', ∀ᶠ n in atTop, mass K (K a ∩ F n) = 0 → Disjoint (K a) (E n)

/-- Taking a common list index makes the ordinal bound independent of the closed set. -/
theorem exists_listTower_simultaneous (h : meagreUniformityNumber = ℵ₁) :
    ∃ K, ListTower K ∧ SimultaneousAvoidance K := by
  classical
  obtain ⟨r, hr, hr1⟩ := ENNReal.exists_pos_sum_of_countable' one_ne_zero ℕ
  have lists (μ : Measure Pt) (b : OmegaOne) :
      ∃ C, IsProbabilityMeasure μ → CapturesMany μ (Iio b) r C := by
    by_cases hμ : IsProbabilityMeasure μ
    · obtain ⟨C, hC⟩ := capturesMany_of_nonmeagre h r hr μ _ (OmegaOne.countable_Iio b)
      exact ⟨C, fun _ ↦ hC⟩
    · exact ⟨fun _ _ ↦ ∅, fun h ↦ (hμ h).elim⟩
  choose C hC using lists
  obtain ⟨K, hK, hbound⟩ := exists_listTower_with_bounds (hr1.trans ENNReal.one_lt_top).ne C
    (fun μ b hμ ↦ (hC μ b hμ).single)
  refine ⟨K, hK, fun b F hF hd ↦ ?_⟩
  let μ := mass (trunc b K)
  have hc := hC μ b inferInstance
  obtain ⟨ξ, hξ⟩ := hc.capture F hF hd
  choose j hj hj' using fun n ↦ ((hξ n).and_eventually (eventually_ge_atTop n)).exists
  let E := fun n ↦ C μ b ξ (j n)
  have he (n) : E n ∈ Clop (Iio b) := hc.clop _ _
  refine ⟨max b ξ, le_max_left _ _, E, fun n ↦ isClopen_of_mem_clop (he n),
    fun n ↦ (hj n).1, fun a ha ↦ ?_⟩
  obtain ⟨k, hk⟩ := eventually_atTop.1
    (hbound b ξ a ((le_max_left _ _).trans ha) ((le_max_right _ _).trans ha))
  refine eventually_atTop.2 ⟨k, fun n hn hzero ↦ disjoint_left.2 fun x hx hxE ↦ ?_⟩
  have hle := hk (j n) (hn.trans (hj' n)) ⟨x, hxE, hx⟩
  have hm (c : OmegaOne) : MeasurableSet (trunc b K c) := by
    by_cases hcb : c < b
    · rw [trunc_of_lt hcb]
      exact hK.measurableSet c
    · simp only [trunc, ite_eq_right hcb, MeasurableSet.univ]
  have heq : μ (E n \ F n) = mass K (E n \ F n) :=
    mass_congr hm hK.measurableSet (fun c hc ↦ trunc_of_lt hc K)
      ((measurableSet_of_mem_clop (he n)).diff
        (measurableSet_of_isClosed (OmegaOne.countable_Iio b) (hF n) (hd n)))
      ((Clop.det (he n)).diff (hd n))
  have hsub : E n ∩ K a ⊆ (K a ∩ F n) ∪ (E n \ F n) := by
    rintro y ⟨hy, hyK⟩
    by_cases hyF : y ∈ F n
    · exact .inl ⟨hyK, hyF⟩
    · exact .inr ⟨hy, hyF⟩
  refine (hj n).2.not_ge (hle.trans ((measure_mono hsub).trans ((measure_union_le _ _).trans ?_)))
  rw [hzero, zero_add, heq]

namespace ListTower

variable {K : OmegaOne → Set Pt} (h : ListTower K)
include h

/-- If a closed set on earlier coordinates misses a cone, its intersection with the
corresponding tower set is null. The coordinate of the cone can still be set to true. -/
theorem mass_inter_eq_zero {a : OmegaOne} {F : Set Pt} (hF : IsClosed F)
    (hd : Det (Iio a) F) (hmiss : ∀ y ∈ cone K a, y.val ∉ F) : mass K (K a ∩ F) = 0 := by
  by_contra hn
  have hm := (h.measurableSet a).inter (measurableSet_of_isClosed (OmegaOne.countable_Iio a) hF hd)
  have hp := mass_true_ne_zero h.measurableSet hm (h.det a) ((h.det a).inter hd)
    inter_subset_left hn
  apply hp
  have ht : MeasurableSet {x : Pt | x a = true} :=
    measurableSet_eq_fun (measurable_pi_apply a) measurable_const
  rw [mass, Measure.map_apply (measurable_twist h.measurableSet) (hm.inter ht)]
  have h0 : twist K ⁻¹' (K a ∩ F ∩ {x | x a = true}) = ∅ := by
    refine eq_empty_of_forall_notMem fun w hw ↦ ?_
    exact hmiss ⟨twist K w, fun b hb ↦ ((twist_iff (h.det b) w).1 hb).2⟩ hw.2 hw.1.2
  rw [h0, measure_empty]

/-- Finite selections from simultaneous clopen approximation. -/
theorem finiteSelections_of_simultaneous (hs : SimultaneousAvoidance K) :
    FiniteSelections (cone K) := by
  intro D
  obtain ⟨e, f, hf⟩ := h.isConeSpace.exists_enums D
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun p : ℕ × ℕ ↦ e p.1 p.2)
  let O (n : ℕ) : Set Pt := ⋃ i, {x | x (e n i) = true}
  have ho (n) : IsOpen (O n) := isOpen_iUnion fun i ↦ (isClopen_true _).isOpen
  have hd (n) : Det (Iio (Order.succ b)) (O n) := by
    refine Det.iUnion fun i x y hxy hx ↦ ?_
    exact (hxy _ (Order.lt_succ_of_le (hb ⟨(n, i), rfl⟩))).symm.trans hx
  obtain ⟨a', ha', E, he, hsub, havoid⟩ := hs (Order.succ b) (fun n ↦ (O n)ᶜ)
    (fun n ↦ (ho n).isClosed_compl) (fun n ↦ (hd n).compl)
  have cover (n) : ∃ m, (E n)ᶜ ⊆ ⋃ i ∈ Iic m, {x : Pt | x (e n i) = true} := by
    have hcov : (E n)ᶜ ⊆ O n := compl_subset_comm.mp (hsub n)
    obtain ⟨t, ht⟩ := (he n).compl.isClosed.isCompact.elim_finite_subcover
      (fun i ↦ {x : Pt | x (e n i) = true}) (fun i ↦ (isClopen_true _).isOpen) hcov
    obtain ⟨m, hm⟩ := t.bddAbove
    exact ⟨m, ht.trans (biUnion_subset_biUnion_left fun i hi ↦ hm hi)⟩
  choose g hg using cover
  -- Enlarge the selections to handle the countable initial segment as well.
  obtain ⟨G, hG⟩ := isEventuallyBounded_of_countable
    (((OmegaOne.countable_Iio a').image f).insert g)
  refine IsConeSpace.exists_finiteSelections e G fun a ↦ ?_
  rcases lt_or_ge a a' with ha | ha
  · obtain ⟨k, hk⟩ := eventually_atTop.1 (hG (f a) (Or.inr (mem_image_of_mem f ha)))
    exact ⟨k, fun n hn hD ↦ ⟨(hf a n hD).1, (hf a n hD).2.trans
      (biUnion_subset_biUnion_left fun i hi ↦ le_trans hi (hk n hn))⟩⟩
  · obtain ⟨k, hk⟩ := eventually_atTop.1 ((hG g (Or.inl rfl)).and (havoid a ha))
    refine ⟨k, fun n hn hD ↦ ⟨(hf a n hD).1, fun y hy ↦ ?_⟩⟩
    have hdis := (hk n hn).2 (h.mass_inter_eq_zero (ho n).isClosed_compl
      ((hd n).compl.mono (Iio_subset_Iio (ha'.trans ha))) fun z hz hz' ↦ by
        obtain ⟨i, _, hzi⟩ := mem_iUnion₂.1 ((hf a n hD).2 hz)
        exact hz' (mem_iUnion.2 ⟨i, hzi⟩))
    have hye : y.val ∈ (E n)ᶜ := fun hyE ↦ disjoint_left.1 hdis (y.property a hy) hyE
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (hg n hye)
    exact mem_iUnion₂.2 ⟨i, le_trans hi (hk n hn).1, hyi⟩

end ListTower

/-- A nonmeagre set of size aleph one gives Lindelöf cones with finite selections. -/
theorem strongLindelofCones_of_nonmeagre (h : meagreUniformityNumber = ℵ₁) :
    StrongLindelofCones := by
  obtain ⟨K, hK, hs⟩ := exists_listTower_simultaneous h
  exact ⟨Twisted K, inferInstance, cone K, _, hK.isConeSpace,
    hK.finiteSelections_of_simultaneous hs⟩

end TopologyByExample.ConeSpaces
