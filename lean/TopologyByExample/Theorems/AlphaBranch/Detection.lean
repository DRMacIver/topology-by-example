/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Internal
public import TopologyByExample.Theorems.AlphaBranch.Homeomorphic
import all TopologyByExample.Spaces.PsiBranches
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The two tests for α₂ of compactified branch families

For arbitrary sets of binary labels, two independent tasks arise
from clustering the rows. Countable sets of missing paths must admit
external Gδ separation. At present paths, the first-difference levels
must admit simultaneous thinning. The second test is automatic for
λ-sets, the first for Hurewicz sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149

variable {T : Set Bits}

open PiNat

/-- Both tests together suffice for α₂ on the compactified branches. -/
theorem two_of_tests
    (he : ∀ C : Set Bits, C.Countable → Disjoint C T →
      ∃ G, IsGδ G ∧ C ⊆ G ∧ Disjoint G T)
    (hi : SelectsDepartures T) : Space .two (branches T).compactum := by
  classical
  let A := range (branches T).trace
  apply (Psi.space_iff_selects (branches T).almostDisjoint (converges_iff A)).mpr
  intro s hs _
  have ha (n) : Avoids A (s n) := (converges_iff _ _).mp (hs n).2.2
  choose y hy using fun n ↦ concentrate ((hs n).2.1)
  obtain ⟨R, hr, hR⟩ := hi.internal_rows ha hy
  obtain ⟨G, hg, hG, hd⟩ := he _ ((countable_range y).mono sdiff_subset)
    (disjoint_sdiff_left (s := T) (t := range y))
  obtain ⟨U, ho, rfl⟩ := hg.eq_iInter_nat
  let V (n) := ⋂ i ∈ Iic n, U i
  have hv (n) : IsOpen (V n) := (finite_Iic n).isOpen_biInter fun i _ ↦ ho i
  have hV (n) (hn : y n ∉ T) : y n ∈ V n :=
    mem_iInter₂.mpr fun i _ ↦ mem_iInter.mp (hG ⟨mem_range_self n, hn⟩) i
  let B (n) := if y n ∈ T then R n else
    {p ∈ s n | ∀ x : Bits, p ∈ range (prefixCode x) → x ∈ V n}
  have hb (n) : B n ⊆ s n ∧ (B n).Infinite := by
    by_cases hn : y n ∈ T
    · simpa only [B, ite_eq_left hn] using hr n hn
    simp only [B, ite_eq_right hn]
    exact ⟨fun _ hp ↦ hp.1, hy n _ (hv n) (hV n hn)⟩
  have hf (x : T) : {n | (B n ∩ (branches T).trace x).Nonempty}.Finite := by
    obtain ⟨j, hj⟩ := not_forall.mp (mt mem_iInter.mpr (disjoint_right.mp hd x.property))
    refine ((hR x).union (finite_Iio j)).subset ?_
    rintro n ⟨p, hp, hx⟩
    by_cases hn : y n ∈ T
    · exact .inl ⟨hn, p, by simpa only [B, ite_eq_left hn] using hp, hx⟩
    simp only [B, ite_eq_right hn] at hp
    exact .inr (show n < j from lt_of_not_ge fun h ↦
      hj (mem_iInter₂.mp (hp.2 x.val hx) j h))
  refine ⟨⋃ n, B n, iUnion_mono fun n ↦ (hb n).1, to_countable _,
    (hb 0).2.mono (subset_iUnion B 0), (converges_iff _ _).mpr ?_,
    fun n ↦ (hb n).2.mono (subset_inter (hb n).1 (subset_iUnion B n))⟩
  rintro _ ⟨x, rfl⟩
  refine ((hf x).biUnion fun n _ ↦ ha n _ (mem_range_self x)).subset fun p hp ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp hp.1
  exact mem_iUnion₂.mpr ⟨n, ⟨p, hn, hp.2⟩, (hb n).1 hn, hp.2⟩

/-- The exact pair of external and internal tests for α₂. -/
theorem two_iff_tests :
    Space .two (branches T).compactum ↔
      (∀ C : Set Bits, C.Countable → Disjoint C T →
        ∃ G, IsGδ G ∧ C ⊆ G ∧ Disjoint G T) ∧ SelectsDepartures T :=
  ⟨fun h ↦ ⟨fun _ ↦ external h, selectsDepartures_of_two h⟩, fun h ↦ two_of_tests h.1 h.2⟩

/-- Hurewicz labels leave only the internal test. -/
theorem two_iff_selectsDepartures (hh : SelectionPrinciples.Hurewicz T) :
    Space .two (branches T).compactum ↔ SelectsDepartures T :=
  ⟨selectsDepartures_of_two, two_of_tests (external_of_hurewicz hh)⟩

end TopologyByExample.Alpha.Branch
