/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterIntervalCover
public import TopologyByExample.Spaces.UltrafilterIntervalExtensions
public import TopologyByExample.Spaces.UltrafilterIntervalFibres
public import TopologyByExample.Spaces.UltrafilterIntervalFinite
public import TopologyByExample.Theorems.Connectedness
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.NormNum

/-!
# Four regions with ultrafilter endpoints

Connectedness and compactness vary independently. Every nonempty
region has cardinality two to the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.UltrafilterIntervals

open Space

/-- The prescribed intervals and neighbourhoods are open. The ordinary
line is densely embedded and the coordinate projection is continuous. -/
theorem neighbourhoods :
    (∀ a b : ℝ, a < b → IsOpen (segment a b)) ∧
    (∀ x a b : ℝ, a < x → x < b → IsOpen (ordinary x a b)) ∧
    (∀ x s A, IsOpen (patch x s A)) ∧
    IsEmbedding line ∧ DenseRange line ∧ Continuous coord :=
  ⟨fun _ _ ↦ isOpen_segment, fun _ _ _ ↦ isOpen_ordinary, isOpen_patch,
    embedding_line, dense_line, continuous_coord⟩

/-- Each entire left or right fibre is a closed embedded copy of the remainder. -/
theorem closed_embedding_tip (x : ℝ) (s : Bool) : IsClosedEmbedding (tip x s) :=
  ⟨embedding_tip x s, closed_fibre x s⟩

namespace Domain

variable (D : Domain)

/-- A region contains an ordinary point. -/
theorem nonempty_region : Nonempty D.Region := by
  obtain ⟨x, hx⟩ := D.nonempty
  exact ⟨⟨line x, hx⟩⟩

/-- The ordinary point and any point of its right fibre are distinct. -/
theorem nontrivial_region : Nontrivial D.Region := by
  obtain ⟨x, hx⟩ := D.nonempty
  obtain ⟨p⟩ := (inferInstance : Nonempty StoneCechRemainder)
  exact ⟨⟨⟨line x, hx⟩, ⟨tip x true p, tip_mem_fill D.isOpen hx⟩,
    fun e ↦ by cases congrArg Subtype.val e⟩⟩

/-- Connectedness in the convention allowing the empty space. -/
theorem preconnectedSpace_iff : PreconnectedSpace D.Region ↔ D.carrier.OrdConnected :=
  ⟨fun h ↦ D.connectedSpace_iff.mp
    { toPreconnectedSpace := h, toNonempty := D.nonempty_region },
    fun h ↦ (D.connectedSpace_iff.mpr h).toPreconnectedSpace⟩

/-- There are two points that no path joins. -/
theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace D.Region := by
  intro h
  have := D.nonempty_region
  exact D.not_pathConnectedSpace PathPreconnectedSpace.pathConnectedSpace

/-- A single fibre already has the cardinality of the whole region. -/
theorem cardinality : #D.Region = 2 ^ 𝔠 := by
  obtain ⟨f, hf⟩ := D.closed_remainder
  refine le_antisymm ?_ (StoneCechRemainder.cardinality.ge.trans (mk_le_of_injective hf.injective))
  let code : Space → ℝ × Option (Bool × StoneCechRemainder)
    | line x => (x, none)
    | tip x s p => (x, some (s, p))
  have hi : Function.Injective code := by
    rintro (x | ⟨x, s, p⟩) (y | ⟨y, t, q⟩) <;> simp [code]
  refine (mk_subtype_le _).trans ((mk_le_of_injective hi).trans ?_)
  have hC : 𝔠 ≤ 2 ^ 𝔠 := (Cardinal.cantor _).le
  have hN := aleph0_le_continuum.trans hC
  have hB : (2 : Cardinal) ≤ 2 ^ 𝔠 :=
    (mk_bool ▸ (mk_lt_aleph0 (α := Bool)).le).trans hN
  simp only [mk_prod, lift_id, mk_option, mk_real, mk_bool, StoneCechRemainder.cardinality,
    mul_eq_right hN hB (by norm_num), add_one_eq hN,
    mul_eq_right hN hC (aleph0_pos.trans_le aleph0_le_continuum).ne', le_refl]

private theorem unbounded (h : ∀ x : ℝ, 0 < x → x ∈ D.carrier) :
    ¬ FiniteIntervals D.carrier := by
  intro hf
  have := D.compactSpace_iff.mpr hf
  have hc : Continuous (coord ∘ (Subtype.val : D.Region → Space)) :=
    continuous_coord.comp continuous_subtypeVal
  obtain ⟨b, hb⟩ := (isCompact_range hc).bddAbove
  obtain ⟨x, hx⟩ := exists_gt (max b 0)
  have hm : x ∈ range (coord ∘ (Subtype.val : D.Region → Space)) :=
    ⟨⟨line x, h x (max_lt_iff.mp hx).2⟩, rfl⟩
  exact (max_lt_iff.mp hx).1.not_ge (hb hm)

/-- The ordinary open interval between zero and one. -/
def unit : Domain := ⟨Ioo 0 1, isOpen_Ioo, nonempty_Ioo.mpr zero_lt_one⟩

/-- The unit interval is order-convex. -/
theorem unit_interval : unit.carrier.OrdConnected := ordConnected_Ioo

/-- The unit interval is a finite union of bounded intervals. -/
theorem unit_finite : FiniteIntervals unit.carrier :=
  ⟨{(0, 1)}, finite_singleton _, by simp, by simp [unit]⟩

/-- Two neighbouring open intervals. -/
def split : Domain := ⟨Ioo (-1) 0 ∪ Ioo 0 1, isOpen_Ioo.union isOpen_Ioo,
  (nonempty_Ioo.mpr zero_lt_one).mono subset_union_right⟩

/-- The intervening zero is missing. -/
theorem split_gap : ¬ split.carrier.OrdConnected := by
  intro h
  have h0 : (0 : ℝ) ∈ split.carrier := ordConnected_iff.mp h (-1 / 2)
    (by norm_num [split]) (1 / 2) (by norm_num [split]) (by norm_num) (by norm_num)
  norm_num [split] at h0

/-- The trace is a union of two bounded intervals. -/
theorem split_finite : FiniteIntervals split.carrier :=
  ⟨{(-1, 0), (0, 1)}, (finite_singleton _).insert _, by simp, by simp [split]⟩

/-- The whole ordinary line. -/
def full : Domain := ⟨univ, isOpen_univ, univ_nonempty⟩

/-- The real line is order-convex. -/
theorem full_interval : full.carrier.OrdConnected := ordConnected_univ

/-- The real line is unbounded. -/
theorem full_not_finite : ¬ FiniteIntervals full.carrier :=
  full.unbounded fun _ _ ↦ mem_univ _

/-- The ordinary line without zero. -/
def punctured : Domain :=
  ⟨{0}ᶜ, isClosed_singleton.isOpen_compl, 1, one_ne_zero⟩

/-- The missing zero separates the two half-lines. -/
theorem punctured_gap : ¬ punctured.carrier.OrdConnected := by
  intro h
  have h0 : (0 : ℝ) ∈ punctured.carrier := ordConnected_iff.mp h (-1)
    (by norm_num [punctured]) 1 (by norm_num [punctured]) (by norm_num) (by norm_num)
  exact h0 rfl

/-- The positive half-line remains unbounded. -/
theorem punctured_not_finite : ¬ FiniteIntervals punctured.carrier :=
  punctured.unbounded fun _ h ↦ h.ne'

end Domain

end TopologyByExample.UltrafilterIntervals
