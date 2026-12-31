/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.RigidGround
public import TopologyByExample.Theorems.SpreadClosure.Cellularity
public import TopologyByExample.Theorems.SpreadClosure.Cofinal

/-!
# A countably compact, countably tight, nonseparable ccc space

The finite subsets of the reals form a directed set with large
cofinality. They control density and π-weight while leaving
cellularity and π-character countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

open Cardinals

/-- The countable modification of the topology layered by finite sets of reals. -/
abbrev Tagged := Modified fixedMark

namespace Tagged

/-- Its cardinality is unchanged by the refinements. -/
theorem card : #Tagged = 𝔠 := (mk_congr (tag fixedMark).symm).trans card_fixed

/-- The empty label retains countable compactness. -/
theorem countablyCompact : CountablyCompactSpace Tagged := by
  have := Layered.countablyCompact (ℓ := fixedMark) (p := ∅) fun _ ↦ Finset.empty_subset _
  exact CountableModification.countablyCompactSpace

/-- Countable tightness is built into the modification. -/
theorem tight : CountablyTightSpace Tagged := CountableModification.countablyTightSpace

/-- The labels are directed, so every disjoint family is countable. -/
theorem chain :
    ∀ S : Set (Set Tagged), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := ccc

/-- The countable π-base of the ground yields countable local π-bases. -/
theorem localPi : CountablePiCharacter Tagged := by
  have := CountablePiWeight.character (X := FixedBase)
  exact piCharacter

/-- Clopens of the ground still separate points. -/
theorem separated : TotallySeparatedSpace Tagged := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
  obtain ⟨U,hu,hx,hy⟩ :=
    exists_isClopen_of_totally_separated ((tag fixedMark).symm.injective.ne hxy)
  exact ⟨_,hu.preimage continuous_forget,hx,hy⟩

/-- Open sets have open closure. -/
theorem extremal : ExtremallyDisconnected Tagged := extremallyDisconnected

/-- The ground has no infinite compact subspaces. -/
theorem anticompact : AnticompactSpace Tagged := by
  have := Layered.anticompact (ℓ := fixedMark) (s := ∅) (t := {0}) (by simp)
  exact CountableModification.anticompactSpace

/-- The cofinality of the finite labels gives the full density and π-weight. -/
theorem density_piWeight : density Tagged = 𝔠 ∧ piWeight Tagged = 𝔠 := by
  have hd := aleph0_le_density Tagged
  obtain ⟨C,hc,hm⟩ := (density_le_iff_cofinal (ℓ := fixedMark) hd).mp le_rfl
  let f (c : C) : Set ℝ := c.val
  have hu : (⋃ c : C, f c) = univ := by
    refine eq_univ_of_forall fun r ↦ ?_
    obtain ⟨q,hq,he⟩ := hc {r}
    exact mem_iUnion.mpr ⟨⟨q,hq⟩,he (Finset.mem_singleton_self _)⟩
  have hl : 𝔠 ≤ density Tagged := by
    rw [← mk_real,← mk_univ,← hu]
    refine (mk_iUnion_le _).trans ((mul_le_mul' hm (ciSup_le' fun c ↦ ?_)).trans_eq
      (mul_eq_self hd))
    exact (mk_le_aleph0_iff.mpr c.val.finite_toSet.countable).trans hd
  have hh : piWeight Tagged ≤ 𝔠 :=
    piWeight_le_of_cofinal aleph0_le_continuum (C := univ) (fun p ↦ ⟨p,mem_univ _,le_rfl⟩)
      (mk_univ.trans card_mark).le
  have h := density_le_piWeight Tagged
  exact ⟨le_antisymm (h.trans hh) hl,le_antisymm hh (hl.trans h)⟩

/-- A countable set cannot see a cofinal family of labels. -/
theorem not_separable : ¬ SeparableSpace Tagged := fun h ↦
  aleph0_lt_continuum.ne ((density_eq_aleph0_iff.mpr h).symm.trans density_piWeight.1)

end Tagged

end TopologyByExample.SpreadClosure
