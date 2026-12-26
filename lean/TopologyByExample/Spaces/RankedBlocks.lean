/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RelabelledBlocks
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.Disconnectedness

/-!
# Labels above their blocks

Give each point a countable ordinal rank with continuum many points available at
each rank. Since the blocks are countable we can label each strictly above its
members. The least rank in any nonempty set then witnesses scatteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.RankedBlocks

open RelabelledBlocks
open InjectiveMAD (Block)

/-- The underlying set has size continuum. -/
theorem cardinal_carrier : #InjectiveMAD.Space = 𝔠 := by
  let e : InjectiveMAD.Space ≃ Set ℕ :=
    ⟨InjectiveMAD.Space.bits, InjectiveMAD.Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_set, mk_nat, two_power_aleph0]

theorem exists_levels :
    Nonempty (InjectiveMAD.Space ≃ OmegaOne × InjectiveMAD.Space) := by
  apply Cardinal.eq.mp
  rw [← mul_def, cardinal_carrier, show #OmegaOne = ℵ₁ by
    rw [OmegaOne, mk_toType, Ordinal.card_omega]]
  exact le_antisymm (le_mul_of_one_le_left zero_le (one_le_aleph0.trans (aleph0_le_aleph 1)))
    ((mul_le_mul' aleph_one_le_continuum le_rfl).trans_eq continuum_mul_self)

/-- Assign levels, with a separate copy of the carrier on each. -/
def levels : InjectiveMAD.Space ≃ OmegaOne × InjectiveMAD.Space :=
  Classical.choice exists_levels

theorem exists_above (A : Block) : ∃ a : OmegaOne, ∀ x ∈ A.val, (levels x).1 < a := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((InjectiveMAD.countable_block A).image fun x ↦ (levels x).1)
  obtain ⟨a, ha⟩ := exists_gt b
  exact ⟨a, fun _ hx ↦ lt_of_le_of_lt (hb (mem_image_of_mem _ hx)) ha⟩

/-- Put each label above its block, using the original label to distinguish
blocks assigned to the same level. -/
def labels : Labels where
  toFun A := levels.symm ((exists_above A).choose, InjectiveMAD.label A)
  inj' _ _ h := InjectiveMAD.label_injective (congrArg Prod.snd (levels.symm.injective h))

/-- The relabelled space before compactifying. -/
abbrev Ground := RelabelledBlocks.Space labels

/-- The one-point compactification with ranked labels. -/
abbrev Space := OnePoint Ground

/-- The ordinal used to isolate points. -/
def rank (x : Ground) : OmegaOne := (levels x).1

theorem rank_lt {A : Block} {x : Ground} (hx : x ∈ block labels A) :
    rank x < rank (label labels A) := by
  change (levels x).1 < (levels (levels.symm
    ((exists_above A).choose, InjectiveMAD.label A))).1
  rw [Equiv.apply_symm_apply]
  exact (exists_above A).choose_spec x hx

instance : ScatteredSpace Ground := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hs
  obtain ⟨_, ⟨x, hx, rfl⟩, hmin⟩ := wellFounded_lt.has_min (rank '' s) (hs.image rank)
  let U := insert x {y | rank y < rank x}
  have ho : IsOpen U := by
    intro A ha
    have hle : rank (label labels A) ≤ rank x := ha.elim
      (fun he ↦ le_of_eq (congrArg rank he)) (fun h ↦ le_of_lt h)
    exact finite_empty.subset fun y hy ↦ hy.2 (Or.inr ((rank_lt hy.1).trans_le hle))
  refine ⟨x, hx, U, ho.mem_nhds (mem_insert _ _), ?_⟩
  exact fun y hy ↦ hy.1.resolve_right (hmin _ (mem_image_of_mem rank hy.2))

theorem scattered : ScatteredSpace Space := scatteredSpace_onePoint_iff.mpr inferInstance

end TopologyByExample.RankedBlocks
