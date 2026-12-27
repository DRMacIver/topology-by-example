/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaDensity
public import TopologyByExample.Cardinals.StandardOrdinals

/-!
# Weight and density of homogeneous Σ-products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open Cardinals Cardinal

variable {X I : Type} [TopologicalSpace X] [Nontrivial X] [Infinite I]

/-- A cylinder base with at most continuum many members suffices when
the factor is second countable and the parameters have size at most continuum. -/
theorem small_weight [SecondCountableTopology X] (h : max #X #I = 𝔠) :
    WeightAtMostContinuum (Space X I) := by
  have hi : #(X × I) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id,
      mul_eq_max_of_aleph0_le_right (mk_ne_zero X) (aleph0_le_mk I)]
    exact h.le
  exact weight_le_continuum_iff.mp ((weight_subtype_le _).trans
    (Standard.weight_power_le hi
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum)))

/-- Every coordinate must occur in the support of an element of a dense
set. If the larger parameter has size greater than continuum, so does the density. -/
theorem large_density [T1Space X] (h : 𝔠 < max #X #I) :
    ¬ density (Space X I) ≤ 𝔠 := by
  intro hd
  obtain ⟨D, hD, hs⟩ := (density_le_iff aleph0_le_continuum).mp hd
  let B (x : D) := support Prod.fst x.val.val
  have he : ⋃ x, B x = Set.univ := by
    apply eq_univ_of_forall
    intro i
    obtain ⟨z, hz⟩ := exists_ne i.1
    have ho : IsOpen (project (b := Prod.fst) i ⁻¹' {i.1}ᶜ) :=
      isClosed_singleton.isOpen_compl.preimage (continuous_project i)
    obtain ⟨x, he, hx⟩ := hD.inter_open_nonempty _ ho
      ⟨line (base _) i z, fun h ↦ hz ((project_line _ _ _).symm.trans h)⟩
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, he⟩
  have hc (x : D) : #(B x) ≤ 𝔠 :=
    (le_aleph0_iff_set_countable.mpr x.val.property).trans aleph0_le_continuum
  have hb := (mk_iUnion_le B).trans ((mul_le_mul' hs
    (ciSup_le' hc)).trans_eq (mul_eq_self aleph0_le_continuum))
  rw [he, mk_univ, mk_prod, lift_id, lift_id,
    mul_eq_max_of_aleph0_le_right (mk_ne_zero X) (aleph0_le_mk I)] at hb
  exact h.not_ge hb

end TopologyByExample.HomogeneousSigma
