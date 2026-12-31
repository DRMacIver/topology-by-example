/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPairMultiplicity

/-!
# Category and size of the common topology on the ordinals

Every nonempty open set contains all but countably many ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology Cardinal

namespace TopologyByExample.OrdinalPair

noncomputable section


/-- Every proper closed set is countable. -/
theorem small {A : Set Space} (ha : IsClosed A) {x : Space} (hx : x ∉ A) :
    A.Countable := by
  have hc : IsCompact (base ⁻¹' A) :=
    ((OnePoint.isClosed_iff_of_notMem (s := extend x ⁻¹' A) hx).mp
      (ha.preimage (extend_continuous x))).2
  obtain ⟨b, hb⟩ := hc.bddAbove
  refine (((OmegaOne.countable_Iic b).image base).insert top).mono ?_
  intro y hy
  rcases cases y with rfl | ⟨a, rfl⟩
  · exact .inl rfl
  · exact .inr ⟨a, hb hy, rfl⟩

instance : Uncountable Space := base_inj.uncountable

private theorem meet {U V : Set Space}
    (hu : Uᶜ.Countable) (hv : Vᶜ.Countable) : (U ∩ V).Nonempty := by
  have he : Uᶜ ∪ Vᶜ ≠ Set.univ := by
    intro he
    exact not_countable (α := Space) (countable_univ_iff.mp (he ▸ hu.union hv))
  simpa using nonempty_compl.mpr he

instance : PreirreducibleSpace Space where
  isPreirreducible_univ _ _ hu hv hn hm := by
    obtain ⟨a, ha, hb⟩ := meet (small hu.isClosed_compl (not_not.mpr hn.choose_spec.2))
      (small hv.isClosed_compl (not_not.mpr hm.choose_spec.2))
    exact ⟨a, trivial, ha, hb⟩

instance : BaireSpace Space where
  baire_property U ho hd := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦
      meet (small hv.isClosed_compl (not_not.mpr hn.choose_spec)) ?_
    rw [compl_iInter]
    exact countable_iUnion fun n ↦
      small (ho n).isClosed_compl (not_not.mpr (hd n).nonempty.choose_spec)

/-- The underlying set has cardinality ℵ₁. -/
theorem size : #Space = ℵ₁ := by
  change #(Option (Ordinal.omega 1).ToType) = _
  rw [mk_option, mk_toType, Ordinal.card_omega]
  exact Cardinal.add_eq_left aleph0_lt_aleph_one.le (one_le_aleph0.trans aleph0_lt_aleph_one.le)

end

end TopologyByExample.OrdinalPair
