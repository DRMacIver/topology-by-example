/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Algebra.MulAction
public import Mathlib.Order.Filter.Cofinite

/-!
# A nontransitive shift with a dense nonmeagre orbit

The binary functions with at most one true coordinate form a compact
shift space. The points with one true coordinate constitute a dense open
orbit. The constant false function gives the other orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GlimmEffros

open MulAction

namespace Shift

/-- Binary functions with support of size at most one. -/
def carrier (G : Type*) : Set (G → Bool) :=
  {x | ∀ i j, x i = true → x j = true → i = j}

/-- A compact space on which to act by shifts. -/
abbrev Space (G : Type*) := ↥(carrier G)

variable {G : Type*}

theorem closed_carrier : IsClosed (carrier G) := by
  simp only [carrier, ofPred_forall, imp_iff_not_or, ofPred_or]
  refine isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ ?_
  have h (k : G) : IsClosed {x : G → Bool | ¬x k = true} := by
    have hc : Continuous (fun x : G → Bool ↦ x k) := continuous_apply k
    exact (isClosed_discrete {v : Bool | ¬v = true}).preimage hc
  exact (h i).union ((h j).union isClosed_const)

theorem compact : CompactSpace (Space G) :=
  isCompact_iff_compactSpace.mp closed_carrier.isCompact

theorem polish [Countable G] : PolishSpace (Space G) := by
  have : PolishSpace (G → Bool) := {}
  exact closed_carrier.polishSpace

/-- The fixed point. -/
def blank (G : Type*) : Space G :=
  ⟨fun _ ↦ false, fun _ _ h ↦ (Bool.false_ne_true h).elim⟩

/-- The singleton support at a given element. -/
def pulse (i : G) : Space G := by
  classical
  exact ⟨fun j ↦ decide (j = i),
    fun _ _ h k ↦ (of_decide_eq_true h).trans (of_decide_eq_true k).symm⟩

theorem pulse_spec (i j : G) : (pulse i).val j = true ↔ j = i := by
  classical
  simp [pulse]

theorem pulse_ne_blank (i : G) : pulse i ≠ blank G :=
  fun he ↦ Bool.false_ne_true ((congrArg (fun p : Space G ↦ p.val i) he).symm.trans
    ((pulse_spec i i).mpr rfl))

theorem pulse_or_blank (x : Space G) : x ∈ range pulse ∨ x = blank G := by
  by_cases h : ∃ i, x.val i = true
  · obtain ⟨i, hi⟩ := h
    refine Or.inl ⟨i, Subtype.ext (funext fun j ↦ ?_)⟩
    apply Bool.eq_iff_iff.mpr
    rw [pulse_spec]
    exact ⟨fun he ↦ he.symm ▸ hi, fun hj ↦ x.property _ _ hj hi⟩
  · refine Or.inr (Subtype.ext (funext fun i ↦ ?_))
    exact Bool.eq_false_iff.mpr fun he ↦ h ⟨i, he⟩

theorem dense_pulse [Infinite G] : Dense (range (pulse : G → Space G)) := by
  have ht : Tendsto (pulse : G → Space G) cofinite (𝓝 (blank G)) := by
    rw [tendsto_subtype_rng, tendsto_pi_nhds]
    intro i
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_cofinite_ne i] with j hj
    exact Bool.eq_false_iff.mpr fun he ↦ hj ((pulse_spec j i).mp he).symm
  intro x
  rcases pulse_or_blank x with hx | rfl
  · exact subset_closure hx
  · exact mem_closure_of_tendsto ht (Eventually.of_forall mem_range_self)

theorem open_pulse : IsOpen (range (pulse : G → Space G)) := by
  have he : range pulse = {blank G}ᶜ := by
    ext x
    constructor
    · rintro ⟨i, rfl⟩
      exact pulse_ne_blank i
    · exact fun h ↦ (pulse_or_blank x).resolve_right h
  rw [he]
  exact isClosed_singleton.isOpen_compl

variable [Group G]

/-- Translation of supports. -/
def act (g : G) (x : Space G) : Space G :=
  ⟨fun i ↦ x.val (g⁻¹ * i),
    fun _ _ h k ↦ mul_left_cancel (x.property _ _ h k)⟩

theorem act_one (x : Space G) : act 1 x = x := by
  ext i
  simp [act]

theorem act_mul (g h : G) (x : Space G) : act (g * h) x = act g (act h x) := by
  ext i
  simp [act, mul_assoc]

theorem continuous_act [TopologicalSpace G] [DiscreteTopology G] :
    Continuous (fun p : G × Space G ↦ act p.1 p.2) := by
  refine continuous_prod_of_discrete_left.mpr fun g ↦ ?_
  have hc : Continuous (fun x : Space G ↦ fun i : G ↦ x.val (g⁻¹ * i)) :=
    continuous_pi fun i ↦ (continuous_apply (g⁻¹ * i)).comp continuous_subtypeVal
  exact hc.subtype_mk _

theorem act_pulse (g : G) : act g (pulse 1) = pulse g := by
  ext i
  apply Bool.eq_iff_iff.mpr
  change (pulse 1).val (g⁻¹ * i) = true ↔ _
  rw [pulse_spec, pulse_spec, inv_mul_eq_one, eq_comm]

theorem orbit_pulse : {y : Space G | ∃ g : G, act g (pulse 1) = y} = range pulse := by
  ext y
  simp only [act_pulse, mem_ofPred_eq, mem_range]

end Shift

end TopologyByExample.GlimmEffros
