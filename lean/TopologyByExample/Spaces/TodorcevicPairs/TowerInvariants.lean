/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Tower
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Cardinals.SpacesCore
import TopologyByExample.Cardinals.TinyBundle004

/-!
# Density and character of the tower compactum

Every support is bounded in the initial ordinal of the tower number.
A dense family must meet every coordinate, so it has at least this
cardinality. The empty support has the same lower bound on its
pseudocharacter, since each neighbourhood contains all but finitely
many singleton supports.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.TodorcevicPairs.Tower

open Cardinals

instance : Infinite Space :=
  aleph0_le_mk_iff.mp (aleph0_le_continuum.trans_eq cardinality.symm)

private theorem cofinal {ι : Type} (b : ι → Index)
    (h : ∀ i, ∃ a, i < b a) : 𝔱 ≤ #ι := by
  have h' : IsCofinal (range b) := by
    intro i
    obtain ⟨a, ha⟩ := h i
    exact ⟨b a, mem_range_self _, ha.le⟩
  rw [towerNumber_eq_cof, ← Ordinal.cof_toType]
  exact (Order.cof_le h').trans mk_range_le

private theorem weight_upper : weight Space ≤ 𝔱 := by
  have e : (Index → Bool) ≃ₜ CantorCube (#Index) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) Cardinal.outMkEquiv.symm
  have ht : ℵ₀ ≤ #Index := aleph0_lt_towerNumber.le.trans_eq mk_toType_towerLength.symm
  exact (weight_subtype_le carrier).trans_eq
    ((weight_homeomorph e).trans ((CantorCube.weight_eq ht).trans mk_toType_towerLength))

/-- Every dense family has size at least the tower number. -/
theorem density_eq : density Space = 𝔱 := by
  refine le_antisymm ((density_le_weight _).trans weight_upper) ?_
  obtain ⟨D, hd, hD⟩ := exists_dense_mk_le_density Space
  choose b hb using fun x : D ↦ (show Allowed (support x.val.val) from x.val.property).bounded
  apply (cofinal b _).trans hD
  intro i
  let U := {x : Space | x.val i = true}
  have ho : IsOpen U :=
    (isOpen_discrete {true}).preimage
      ((continuous_apply (A := fun _ : Index ↦ Bool) i).comp continuous_subtypeVal)
  have hu : U.Nonempty := by
    refine ⟨point {i} (allowed_singleton i), ?_⟩
    change i ∈ support (point {i} (allowed_singleton i)).val
    rw [support_point]
    exact mem_singleton i
  obtain ⟨x, hx, hx'⟩ := hd.inter_open_nonempty U ho hu
  exact ⟨⟨x, hx'⟩, hb ⟨x, hx'⟩ _ hx⟩

/-- Density reaches the weight of the ambient cube. -/
theorem weight_eq : weight Space = 𝔱 :=
  weight_upper.antisymm (density_eq.ge.trans (density_le_weight _))

private theorem empty_point : ∃ x : Space, support x.val = ∅ := by
  have ha : Allowed ∅ := by simp [Allowed, traces]
  exact ⟨point ∅ ha, support_point _ _⟩

/-- The empty support cannot be isolated by fewer than 𝔱 open sets. -/
theorem pseudocharacter_eq : pseudocharacter Space = 𝔱 := by
  refine le_antisymm ((pseudocharacter_le_character _).trans
    ((character_le_weight _).trans weight_upper)) ?_
  obtain ⟨x, hx⟩ := empty_point
  obtain ⟨U, ho, he, hu⟩ := (pseudocharacter_le_iff
    (X := Space) (aleph0_le_pseudocharacter Space)).mp le_rfl x
  have hm : x ∈ ⋂₀ U := he.symm ▸ mem_singleton x
  choose F hF using fun u : U ↦ finite_tests IsInducing.subtypeVal
    ((ho u u.property).mem_nhds (mem_sInter.mp hm _ u.property))
  choose b hb using fun u : U ↦ exists_forall_lt_of_countable_towerLength
    (F u).countable_toSet
  apply (cofinal b _).trans hu
  intro i
  let y := point {i} (allowed_singleton i)
  have hy : support y.val = {i} := support_point _ _
  by_contra! hn
  have hh : y ∈ ⋂₀ U := by
    refine mem_sInter.mpr fun V hV ↦ hF ⟨V, hV⟩ y ?_
    intro j hj
    have hji : j ≠ i := ((hb ⟨V, hV⟩ j hj).trans_le (hn ⟨V, hV⟩)).ne
    have hx' : x.val j ≠ true := show j ∉ support x.val by simp [hx]
    have hy' : y.val j ≠ true := show j ∉ support y.val by simp [hy, hji]
    exact (Bool.eq_false_iff.mpr hy').trans (Bool.eq_false_iff.mpr hx').symm
  rw [he, mem_singleton_iff] at hh
  rw [hh, hx] at hy
  exact (singleton_nonempty i).ne_empty hy.symm

/-- The character is also the tower number. -/
theorem character_eq : character Space = 𝔱 :=
  le_antisymm ((character_le_weight _).trans weight_upper)
    (pseudocharacter_eq.ge.trans (pseudocharacter_le_character _))

end TopologyByExample.TodorcevicPairs.Tower
