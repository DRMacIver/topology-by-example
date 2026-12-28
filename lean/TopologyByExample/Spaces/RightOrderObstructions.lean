/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Spaces.OmegaOneTopNoetherian
public import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Analysis.Real.Sqrt

/-!
# Two obstructions in right-ray topologies

Local π-bases at the added endpoint of the countable ordinals cannot
be countable. On the real unit interval the squaring map witnesses
nonrigidity of the right order topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace OmegaOneTopNoetherian

/-- A strict upper bound for one choice from each proposed basic open
set yields a smaller neighbourhood of the endpoint. -/
theorem not_countablePiCharacter : ¬ CountablePiCharacter OmegaOneTopNoetherian := by
  intro h
  obtain ⟨B, ⟨hb, hs⟩, hc⟩ := h.out ⊤
  have hit (U : B) : ∃ a, coe a ∈ U.val := by
    obtain ⟨ho, x, hx⟩ := hb U.val U.property
    exact ho.2 (ho.1 le_top hx)
  choose a ha using hit
  have := hc.to_subtype
  obtain ⟨b, hh⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨t, ht⟩ := exists_gt b
  obtain ⟨U, hu, hv⟩ := hs _ (isOpen_Ici_coe t) (coe_le_top t)
  exact ht.not_ge ((coe_le_coe.mp (hv (ha ⟨U, hu⟩))).trans (hh (mem_range_self _)))

end OmegaOneTopNoetherian

namespace RightOrderSourceRepresentatives

open WithUpper

local notation "J" => Icc (0 : ℝ) 1

private noncomputable def squareIso : J ≃o J where
  toFun x := ⟨x.val ^ 2, sq_nonneg _, pow_le_one₀ x.property.1 x.property.2⟩
  invFun y := ⟨Real.sqrt y.val, Real.sqrt_nonneg _, Real.sqrt_le_one.mpr y.property.2⟩
  left_inv x := Subtype.ext (Real.sqrt_sq x.property.1)
  right_inv y := Subtype.ext (Real.sq_sqrt y.property.1)
  map_rel_iff' {x y} := sq_le_sq₀ x.property.1 y.property.1

private theorem continuous_iso (e : J ≃o J) :
    Continuous (fun x : WithUpper J ↦ toUpper (e (ofUpper x))) := by
  rw [IsUpper.isTopologicalBasis_insert_univ_subbasis.continuous_iff]
  rintro _ (rfl | ⟨a, rfl⟩)
  · exact isOpen_univ
  have he : (fun x : WithUpper J ↦ toUpper (e (ofUpper x))) ⁻¹' (Iic a)ᶜ =
      (Iic (toUpper (e.symm (ofUpper a))))ᶜ := by
    ext x
    exact not_congr e.le_symm_apply.symm
  rw [he]
  exact isClosed_Iic.isOpen_compl

/-- Squaring the coordinate moves the midpoint. -/
theorem interval_not_rigid : ¬ RigidSpace (WithUpper J) := by
  intro h
  let g : WithUpper J ≃ₜ WithUpper J :=
    ⟨ofUpper.trans (squareIso.toEquiv.trans toUpper),
      continuous_iso squareIso, continuous_iso squareIso.symm⟩
  let x : J := ⟨1/2, by constructor <;> norm_num⟩
  have he := congrArg (fun e : WithUpper J ≃ₜ WithUpper J ↦ (ofUpper (e (toUpper x))).val)
    (h.out g)
  change ((1 : ℝ) / 2) ^ 2 = 1 / 2 at he
  norm_num at he

end RightOrderSourceRepresentatives

end TopologyByExample
