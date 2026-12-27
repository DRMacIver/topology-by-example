/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsLocal
public import TopologyByExample.Theorems.RetractGames
import TopologyByExample.Theorems.TinyBundle045

/-!
# Covering obstructions in larger powers

The countable power fails Menger by projection to a fresh factor each inning.
In uncountable powers Stone's factor obstruction applies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof CoverGames

variable (m : Matrix) (A : Type)

/-- Every infinite power admits the countable power as a retract. -/
theorem not_menger [Infinite A] : ¬ Wins .point .fin .sequence (A → m.space) := by
  let e := Infinite.natEmbedding A
  let p : (A → m.space) → ℕ → m.space := fun v n ↦ v (e n)
  let i : (ℕ → m.space) → A → m.space := fun v a ↦ v (invFun e a)
  have hp : Continuous p := continuous_pi fun _ ↦ continuous_apply _
  have hi : Continuous i := continuous_pi fun _ ↦ continuous_apply _
  have he : LeftInverse p i := fun _ ↦ funext fun n ↦
    congrArg _ (leftInverse_invFun e.injective n)
  exact fun h ↦ not_compact m (compact_of_power (h.of_retract hi hp he))

/-- Stone's theorem rules out normality of uncountable powers. -/
theorem not_normal [Uncountable A] : ¬ NormalSpace (A → m.space) := by
  intro hn
  have hc := countable_non_countablyCompact_factors_of_normal_pi (fun _ : A ↦ m.space)
  exact not_countable (α := A) (countable_univ_iff.mp
    (hc.mono fun _ _ ↦ not_countablyCompact m))

/-- The uncountable powers are regular but not Lindelöf. -/
theorem not_lindelof [Uncountable A] : ¬ LindelofSpace (A → m.space) := by
  intro hl
  have : ParacompactSpace (A → m.space) := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact not_normal m A normalSpace_of_paracompactSpace_of_t2Space

theorem not_gdeltaPoints [Uncountable A] :
    ¬ ∀ x : A → m.space, IsGδ ({x} : Set (A → m.space)) := by
  classical
  intro h
  obtain ⟨u, v, hne⟩ := exists_pair_ne m.space
  let x := fun _ : A ↦ u
  obtain ⟨U, ho, he⟩ := (h x).eq_iInter_nat
  have hx (n) : x ∈ U n := mem_iInter.mp (he ▸ mem_singleton _) n
  choose F V hV hU using fun n ↦ isOpen_pi_iff.mp (ho n) x (hx n)
  have hc := countable_iUnion fun n ↦ (F n).countable_toSet
  obtain ⟨a, _, ha⟩ := not_subset.mp fun h ↦
    not_countable (α := A) (countable_univ_iff.mp (hc.mono h))
  have hm : update x a v ∈ ⋂ n, U n := by
    refine mem_iInter.mpr fun n ↦ hU n ?_
    intro j hj
    have hne : j ≠ a := fun h ↦ ha (mem_iUnion.mpr ⟨n, h ▸ hj⟩)
    rw [update_of_ne hne]
    exact (hV n j hj).2
  rw [← he, mem_singleton_iff] at hm
  exact hne (show u = v from (congrFun hm a).symm.trans (update_self ..))

end TopologyByExample.PowerRows
