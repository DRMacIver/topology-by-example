/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SuccessorEdgePlank.Basic
public import TopologyByExample.Cardinals.StarLocalCounting
public import TopologyByExample.Cardinals.StarInequalities
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Tactic.TypeStar

/-!
# The star-Lindelöf degree of the ordinal plank with a successor edge

The top points form a closed discrete set. Their vertical lines
are open, pairwise disjoint and locally countable. Thus no countable
subfamily of a suitable open cover has full star.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.SuccessorEdgePlank

open Cardinals

/-- The edge is precisely the inverse image of the final point. -/
theorem closed_tips : IsClosed (range tip) := by
  have he : range tip = (fun x : Space ↦ x.val.2) ⁻¹' {∞} := by
    ext p
    constructor
    · rintro ⟨i, rfl⟩
      rfl
    intro hp
    have h : p.val.2 = ∞ := hp
    obtain ⟨i, hi⟩ := p.property.resolve_left (not_not.mpr h)
    exact ⟨i, Subtype.ext (Prod.ext hi h.symm)⟩
  rw [he]
  exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

/-- The cardinality of the plank. -/
theorem cardinality : #Space = aleph 1 := by
  refine le_antisymm ((mk_set_le carrier).trans_eq ?_)
    (OrdinalCardinalities.omegaOne.symm.le.trans (mk_le_of_injective tip_injective))
  change #(OmegaOne × Option OmegaOne) = aleph 1
  rw [mk_prod, lift_id, lift_id, mk_option, OrdinalCardinalities.omegaOne,
    add_one_eq (aleph0_le_aleph _), Cardinal.mul_eq_self (aleph0_le_aleph _)]

private def line (a : OmegaOne) : Set Space := {p | p.val.1 = Order.succ a}

private theorem open_line (a : OmegaOne) : IsOpen (line a) :=
  (open_succ a).preimage (continuous_fst.comp continuous_subtypeVal)

private theorem line_disjoint (a b : OmegaOne) (h : (line a ∩ line b).Nonempty) : a = b := by
  obtain ⟨p, ha, hb⟩ := h
  exact Order.succ_injective ((show p.val.1 = Order.succ a from ha).symm.trans hb)

/-- The edge is discrete. -/
theorem discrete_tips : IsDiscrete (range tip) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨a, rfl⟩
  refine ⟨line a, open_line a, ?_⟩
  ext p
  constructor
  · rintro ⟨hp, b, rfl⟩
    exact congrArg tip (Order.succ_injective hp)
  rintro rfl
  exact ⟨rfl, mem_range_self _⟩

private theorem locallyCountable_lines (x : Space) :
    ∃ V : Set Space, IsOpen V ∧ x ∈ V ∧ {i | (line i ∩ V).Nonempty}.Countable := by
  let V := (fun p : Space ↦ p.val.1) ⁻¹' Iic x.val.1
  have ho : IsOpen V :=
    (OmegaOne.isOpen_Iic _).preimage (continuous_fst.comp continuous_subtypeVal)
  refine ⟨V, ho, show x.val.1 ≤ x.val.1 from le_rfl, (OmegaOne.countable_Iio x.val.1).mono ?_⟩
  rintro i ⟨p, hi, hp⟩
  exact (Order.lt_succ i).trans_le ((show p.val.1 = Order.succ i from hi).ge.trans hp)

/-- The disjoint open lines give the lower bound on the star-Lindelöf degree. -/
theorem alephOne_le_starLindelofDegree : aleph 1 ≤ starLindelofDegree Space := by
  rw [← OrdinalCardinalities.omegaOne]
  exact mk_le_starLindelofDegree_of_markers tip closed_tips line open_line (fun _ ↦ rfl)
    line_disjoint locallyCountable_lines

/-- A countable choice of cover members does not always suffice. -/
theorem not_starLindelof : ¬ StarCover.StarLindelof Space := by
  rw [← starLindelofDegree_eq_aleph0_iff]
  exact ne_of_gt (aleph_one_le_iff.mp alephOne_le_starLindelofDegree)

/-- The density of the plank. -/
theorem density_eq : density Space = aleph 1 := by
  have h := (density_le_of_dense (dense_univ : Dense (univ : Set Space)))
  rw [mk_univ, cardinality, max_eq_right (aleph0_le_aleph _)] at h
  exact le_antisymm h (alephOne_le_starLindelofDegree.trans
    ((starLindelofDegree_le_weakExtent _).trans (weakExtent_le_density _)))

/-- The weak extent of the plank. -/
theorem weakExtent_eq : weakExtent Space = aleph 1 :=
  le_antisymm ((weakExtent_le_density _).trans_eq density_eq)
    (alephOne_le_starLindelofDegree.trans (starLindelofDegree_le_weakExtent _))

/-- The star-Lindelöf degree of the plank. -/
theorem starLindelofDegree_eq : starLindelofDegree Space = aleph 1 :=
  le_antisymm ((starLindelofDegree_le_weakExtent _).trans_eq weakExtent_eq)
    alephOne_le_starLindelofDegree

/-- The cellularity of the plank. -/
theorem cellularity_eq : cellularity Space = aleph 1 :=
  le_antisymm ((cellularity_le_density _).trans_eq density_eq)
    (alephOne_le_starLindelofDegree.trans ((starLindelofDegree_le_weakLindelofDegree _).trans
      (weakLindelofDegree_le_cellularity _)))

/-- The extent of the plank. -/
theorem extent_eq : extent Space = aleph 1 := by
  refine le_antisymm ((extent_le_iff (aleph0_le_aleph _)).mpr ?_)
    (weakExtent_eq.symm.le.trans (weakExtent_le_extent _))
  exact fun s _ _ ↦ (mk_set_le s).trans_eq cardinality

/-- The edge has size continuum under CH. -/
theorem closedDiscrete_of_ch (h : continuum.{0} = aleph 1) :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨_, closed_tips, discrete_tips, ?_⟩
  rw [h, ← OrdinalCardinalities.omegaOne]
  simpa only [lift_id] using (mk_range_eq_of_injective tip_injective).ge

/-- In the absence of CH even the entire plank is smaller than continuum. -/
theorem no_closedDiscrete_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    ¬ ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  rintro ⟨s, -, -, hs⟩
  exact h (le_antisymm (hs.trans ((mk_set_le s).trans_eq cardinality)) aleph_one_le_continuum)

end TopologyByExample.SuccessorEdgePlank
