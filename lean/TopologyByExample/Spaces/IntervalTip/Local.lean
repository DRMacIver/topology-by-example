/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTip.Topology
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Spaces.LongSpaceCardinalities

/-!
# Local bases of the long ray with an open interval

The endpoint still has a well-ordered neighbourhood base but now a single
nonempty open set suffices as a local π-base. Away from the endpoint the
usual countable bases work.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open scoped OnePoint

namespace TopologyByExample.IntervalTip

open Space

private theorem base_nhds (x : OnePoint LongRay) :
    𝓝 (base x) = Filter.comap proj (𝓝 x) := by
  apply le_antisymm
  · exact (continuous_proj.tendsto (base x)).le_comap
  · intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact mem_comap.mpr ⟨_, (ho.preimage continuous_base).mem_nhds hx,
      (proj_preimage_subset ho Subset.rfl).trans hv⟩

/-- The long bases lift along the retraction. -/
theorem well_based : RadialMore.WellBased Space := by
  constructor
  rintro (x | t)
  · rw [base_nhds]
    exact (RadialMore.closedLong.out x).comap proj
  · rw [← open_tip.map_nhds_eq]
    exact (RadialMore.based_countable (𝓝 t)).map tip

private theorem local_pi {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y]
    {e : Y → Space} (he : IsOpenEmbedding e) (y : Y) :
    ∃ B, Sapirovskii.IsLocalPiBase (e y) B ∧ B.Countable := by
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := CountablePiCharacter.of_first.out y
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.image e)⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨he.isOpenMap _ (hb U hu).1, (hb U hu).2.image e⟩
  · intro U hu hx
    obtain ⟨V, hv, hs⟩ := hr _ (hu.preimage he.continuous) hx
    exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hs⟩

/-- The new interval lies inside every neighbourhood of the endpoint. -/
theorem countable_pi : CountablePiCharacter Space := by
  constructor
  rintro ((_ | x) | t)
  · refine ⟨{range tip}, ⟨?_, ?_⟩, countable_singleton _⟩
    · rintro _ rfl
      exact ⟨open_tip.isOpen_range, range_nonempty _⟩
    · exact fun U hu hx ↦ ⟨_, rfl, (isOpen_iff.mp hu).2.2 hx⟩
  · exact local_pi open_ray x
  · exact local_pi open_tip t

/-- The two pieces give the continuum cardinal bound. -/
theorem card : #Space ≤ 𝔠 := by
  have hs : Function.Surjective (Sum.elim base tip) := by
    rintro (x | t)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr t, rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  have hl : #(OnePoint LongRay) = 𝔠 := LongSpaceCardinalities.closedLongRay
  have hi : #unitInterval ≤ 𝔠 := (mk_subtype_le _).trans mk_real.le
  rw [mk_sum, lift_uzero, lift_uzero, hl]
  exact (add_le_add le_rfl hi).trans_eq continuum_add_self

end TopologyByExample.IntervalTip
