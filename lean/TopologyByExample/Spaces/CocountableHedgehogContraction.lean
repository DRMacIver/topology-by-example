/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CocountableHedgehog
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.TinyBundle046

/-!
# Radial contraction of the cocountable hedgehog

Every basic star about the centre is invariant under radial shrinking,
even when the allowed radii on the exceptional spines tend to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.SatW2CocountableHedgehog

/-- Multiply the height on each spine by the time parameter. -/
private def expand : I × Hedgehog → Hedgehog
  | (_, .center) => .center
  | (t, .spine i r) => radialPath i r t

private theorem continuous_expand_spine (i : OmegaOne) :
    Continuous (expand ∘ Prod.map _root_.id (Hedgehog.spine i)) := by
  let k (p : I × Ioc (0 : ℝ) 1) : I :=
    ⟨p.1.val * p.2.val, mul_nonneg p.1.property.1 p.2.property.1.le,
      (mul_le_of_le_one_left p.2.property.1.le p.1.property.2).trans p.2.property.2⟩
  have hk : Continuous k :=
    ((continuous_subtypeVal.comp continuous_fst).mul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  convert (radialPath i ⟨1, zero_lt_one, le_rfl⟩).continuous.comp hk using 1
  funext ⟨t, r⟩
  change radialPath i r t = radialPath i ⟨1, zero_lt_one, le_rfl⟩ (k (t, r))
  simp only [radialPath, Path.coe_mk_mk, k, mul_eq_zero, ne_of_gt r.property.1, or_false, mul_one]

private theorem continuous_expand : Continuous expand := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t, _ | ⟨i, r⟩⟩
  · rw [ContinuousAt, tendsto_nhds]
    intro U hu hc
    obtain ⟨hC, hε⟩ := hu.2 hc
    let C := {i | ∃ r, Hedgehog.spine i r ∉ U}
    choose ε he hm using hε
    have hs : starNhd C ε ⊆ U := by
      rintro z (rfl | ⟨j, s, rfl, hj | hlt⟩)
      · exact hc
      · exact by_contra fun hn ↦ hj ⟨s, hn⟩
      · exact hm j s hlt
    have hn : starNhd C ε ∈ 𝓝 Hedgehog.center :=
      (isOpen_starNhd hC he).mem_nhds (Or.inl rfl)
    filter_upwards [continuous_snd.continuousAt.preimage_mem_nhds hn] with p hp
    rcases p with ⟨s, _ | ⟨j, u⟩⟩
    · exact hc
    · exact hs (radialPath_mem_starNhd hp s)
  · have he : IsOpenEmbedding (Hedgehog.spine i) :=
      .of_continuous_injective_isOpenMap (continuous_spine i)
        (fun _ _ h ↦ (Hedgehog.spine.inj h).2) (fun _ h ↦ isOpen_spine_image i h)
    exact ((IsOpenEmbedding.id.prodMap he).continuousAt_iff (x := (t, r))).mp
      (continuous_expand_spine i).continuousAt

/-- The radial expansion keeps the centre fixed throughout. -/
def pointedExpansion :
    (ContinuousMap.const Hedgehog Hedgehog.center).HomotopyRel
      (ContinuousMap.id Hedgehog) {Hedgehog.center} where
  toFun := expand
  continuous_toFun := continuous_expand
  map_zero_left := by
    rintro (_ | ⟨i, r⟩)
    · rfl
    exact (radialPath i r).source
  map_one_left := by
    rintro (_ | ⟨i, r⟩)
    · rfl
    exact (radialPath i r).target
  prop' := by rintro _ _ (rfl : _ = Hedgehog.center); rfl

/-- Constant multiplication at the centre admits a homotopy unit. -/
theorem admitsHSpace : AdmitsHSpaceStructure Hedgehog :=
  admitsHSpace_of_pointed_contraction Hedgehog.center pointedExpansion

/-- The same homotopy contracts the space. -/
theorem contractible : ContractibleSpace Hedgehog :=
  (contractible_iff_id_nullhomotopic _).mpr
    ⟨Hedgehog.center, ⟨pointedExpansion.toHomotopy.symm⟩⟩

end TopologyByExample.SatW2CocountableHedgehog
