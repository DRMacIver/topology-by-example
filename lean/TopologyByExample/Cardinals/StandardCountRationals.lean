/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCountCompactCofinal
public import TopologyByExample.Cardinals.StandardOnePoint
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Cardinals.Operators
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Character of the one-point compactification of the rationals

At infinity local bases correspond to cofinal families of compact
subsets. For the lower bound choose rational sequences approaching
irrational points near zero. Any compact subset misses each sequence
eventually, but can be required to contain one given term of each.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter CompactCodes

/-- The original character and compact cofinality together determine character
after adjoining a point at infinity to a Hausdorff space. -/
theorem character_onePoint_eq_max_cof (X : Type) [TopologicalSpace X] [T2Space X] :
    character (OnePoint X) = max (character X) (Order.cof {s : Set X // IsCompact s}) := by
  let κ := max (character X) (Order.cof {s : Set X // IsCompact s})
  have hk : ℵ₀ ≤ κ := (aleph0_le_character _).trans (le_max_left _ _)
  refine le_antisymm ((character_le_iff hk).mpr ?_) (max_le (character_le_onePoint _) ?_)
  · intro x
    cases x with
    | coe y =>
      obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp (le_max_left _ _) y
      refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
      · rintro _ ⟨b, hB, rfl⟩
        exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
      intro U hu hx
      obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
      exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
    | infty =>
      obtain ⟨F, hf, hc⟩ := Order.exists_cof_eq {s : Set X // IsCompact s}
      let V (s : {s : Set X // IsCompact s}) := (OnePoint.some '' s.val)ᶜ
      refine ⟨V '' F, ?_, ?_, mk_image_le.trans (hc.trans_le (le_max_right _ _))⟩
      · rintro _ ⟨s, -, rfl⟩
        exact ⟨OnePoint.isOpen_compl_image_coe.mpr ⟨s.property.isClosed, s.property⟩,
          OnePoint.infty_notMem_image_coe⟩
      intro U hu hx
      obtain ⟨s, hs, h⟩ := hf ⟨(OnePoint.some ⁻¹' U)ᶜ, ((OnePoint.isOpen_iff_of_mem hx).mp hu).2⟩
      refine ⟨_, mem_image_of_mem _ hs, fun z hz ↦ ?_⟩
      cases z with
      | infty => exact hx
      | coe y => exact by_contra fun hn ↦ hz (mem_image_of_mem _ (h hn))
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (aleph0_le_character (OnePoint X))).mp
    le_rfl OnePoint.infty
  let f (b : B) : {s : Set X // IsCompact s} :=
    ⟨(OnePoint.some ⁻¹' b.val)ᶜ, (OnePoint.isOpen_iff_of_mem
      (ho _ b.property).2 |>.mp (ho _ b.property).1).2⟩
  refine le_trans (b := #(range f)) (Order.cof_le ?_) (mk_range_le.trans hb)
  intro s
  obtain ⟨b, hB, hs⟩ := hr _ (OnePoint.isOpen_compl_image_coe.mpr
    ⟨s.property.isClosed, s.property⟩) OnePoint.infty_notMem_image_coe
  exact ⟨_, mem_range_self ⟨b, hB⟩, fun y hy hu ↦ hs hu (mem_image_of_mem _ hy)⟩

private theorem rational_array :
    ∃ q : ℕ → ℕ → ℚ, (∀ g : ℕ → ℕ, Tendsto (fun n ↦ q n (g n)) atTop (𝓝 0)) ∧
      ∀ K : Set ℚ, IsCompact K → ∀ n, ∀ᶠ j in atTop, q n j ∉ K := by
  choose z hi hz hu using fun n ↦ exists_irrational_btwn (radius_pos n)
  choose q hlo hhi using fun n j ↦ exists_rat_btwn
    (max_lt (hz n) (sub_lt_self (z n) (radius_pos j)))
  have hr : Tendsto radius atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  refine ⟨q, ?_, ?_⟩
  · intro g
    rw [Rat.isEmbedding_coe_real.tendsto_nhds_iff, Rat.cast_zero]
    exact squeeze_zero (fun n ↦ (le_max_left _ _).trans (hlo n (g n)).le)
      (fun n ↦ (hhi n (g n)).le.trans (hu n).le) hr
  intro K hk n
  have ht : Tendsto (fun j ↦ (q n j : ℝ)) atTop (𝓝 (z n)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le
      (show Tendsto (fun j ↦ z n - radius j) atTop (𝓝 (z n)) by
        simpa using tendsto_const_nhds (x := z n) |>.sub hr)
      tendsto_const_nhds (fun j ↦ (le_max_right _ _).trans (hlo n j).le)
        (fun j ↦ (hhi n j).le)
  have hn : z n ∉ ((↑) : ℚ → ℝ) '' K := fun h ↦ hi n (image_subset_range _ _ h)
  have hc := (hk.image Rat.continuous_coe_real).isClosed.isOpen_compl.mem_nhds hn
  exact (ht.eventually hc).mono fun j h hq ↦ h (mem_image_of_mem _ hq)

theorem cof_compacts_rationals :
    Order.cof {K : Set ℚ // IsCompact K} = dominatingNumber := by
  refine le_antisymm (cof_compacts_le_dominating _) (Order.le_cof_iff.mpr ?_)
  intro F hF
  obtain ⟨q, hq, he⟩ := rational_array
  choose f hf using fun a : F ↦ fun n ↦ eventually_atTop.mp (he a.val.val a.val.property n)
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) mk_range_le
  intro g
  obtain ⟨K, hK, hs⟩ := hF ⟨_, (hq g).isCompact_insert_range⟩
  let a : F := ⟨K, hK⟩
  exact ⟨_, mem_range_self a, Eventually.of_forall fun n ↦ le_of_not_ge fun hn ↦
    hf a n _ hn (hs (Or.inr (mem_range_self n)))⟩

theorem opc_rationals_character : character (OnePoint ℚ) = dominatingNumber := by
  rw [character_onePoint_eq_max_cof, cof_compacts_rationals,
    character_eq_aleph0_iff.mpr inferInstance]
  exact max_eq_right (aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber)

theorem opc_rationals_square_character :
    character (OnePoint ℚ × OnePoint ℚ) = dominatingNumber := by
  rw [character_prod, opc_rationals_character, max_self]

assert_standard_axioms cof_compacts_rationals
assert_standard_axioms opc_rationals_square_character

end TopologyByExample.Cardinals.Standard
