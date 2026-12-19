/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.RadialMore

/-!
# Pseudoradial spaces with Gδ point closures

If a well-ordered net leaves a sequentially closed set at its limit, the
terms avoid the closure of the limit singleton. Expressing this closure
as a countable intersection gives an ordinary cofinal sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.RadialMore.Pseudo

/-- Pseudoradial Gδ spaces are sequential. -/
theorem sequential_of_gdeltaSpace {X : Type*} [TopologicalSpace X] [Pseudo X]
    [GDeltaSpace X] : SequentialSpace X := by
  refine ⟨fun A ha ↦ Pseudo.out A ?_⟩
  intro S _ _ _ hs x ht
  by_contra hx
  have avoid (i : S) : i.val ∉ closure ({x} : Set X) := by
    intro hi
    have := GDeltaSpace.r0 (X := X)
    have hix : i.val ⤳ x := (specializes_iff_mem_closure.mpr hi).symm
    exact hx (ha (fun _ ↦ hs i.property) (tendsto_const_nhds.mono_right hix.nhds_le_nhds))
  obtain ⟨U, hu, he⟩ := (GDeltaSpace.out (isClosed_closure (s := {x}))).eq_iInter_nat
  have hx' : x ∈ ⋂ n, U n := he ▸ subset_closure (mem_singleton x)
  have tail (n : ℕ) : ∀ᶠ i : S in atTop, ∀ m ∈ Iic n, i.val ∈ U m :=
    (eventually_all_finite (finite_Iic n)).mpr fun m _ ↦
      ht ((hu m).mem_nhds (mem_iInter.mp hx' m))
  choose k hk using fun n ↦ eventually_atTop.mp (tail n)
  have hcof : Tendsto k atTop atTop := by
    refine tendsto_atTop.mpr fun i ↦ ?_
    have h := avoid i
    rw [he, mem_iInter] at h
    obtain ⟨m, hm⟩ := not_forall.mp h
    exact (eventually_ge_atTop m).mono fun n hn ↦
      le_of_not_gt fun hlt ↦ hm (hk n i hlt.le m hn)
  exact hx (ha (fun n ↦ hs (k n).property) (ht.comp hcof))

end TopologyByExample.RadialMore.Pseudo
