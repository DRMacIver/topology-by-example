/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailLevels

/-!
# Adjoining the last cut to the generating family

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

/-- Include the singleton consisting of the last coordinate. -/
def closedTails (I : Type) [LinearOrder I] : Set (Set (WithTop I)) :=
  insert {⊤} (tails I)

/-- The enlarged Boolean group with a final cut at the last coordinate. -/
abbrev Ambient (I : Type) [LinearOrder I] := Row (span (closedTails I))

variable {I : Type} [LinearOrder I]

theorem tails_sub : tails I ⊆ closedTails I := subset_insert _ _

/-- The extra group element. -/
def last (I : Type) [LinearOrder I] : Ambient I := ⟨{⊤}, span_contains (mem_insert _ _)⟩

instance : CommGroup (Ambient I) where
  __ := differenceGroup span_zero span_difference
  mul_comm x y := Row.ext (symmDiff_comm x.val y.val)

instance : IsTopologicalGroup (Ambient I) where
  continuous_inv := continuous_id
  continuous_mul := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨x, y⟩ hx
    obtain ⟨A, ha, hs⟩ := RankedP.isOpen_iff.mp hu (x * y) hx
    have ho := (box_clopen x ha).isOpen.prod (box_clopen y ha).isOpen
    refine mem_of_superset (ho.mem_nhds ⟨mem_box, mem_box⟩) ?_
    rintro ⟨z, w⟩ ⟨hz, hw⟩
    apply hs
    change Agree (z.val ∆ w.val) (x.val ∆ y.val) A
    intro i hi
    rw [mem_symmDiff, mem_symmDiff, hz i hi, hw i hi]

/-- Include the original group into the group with a last cut. -/
def incl (I : Type) [LinearOrder I] : Space I →* Ambient I where
  toFun x := ⟨x.val, span_mono tails_sub x.mem⟩
  map_one' := rfl
  map_mul' _ _ := rfl

theorem continuous_incl (I : Type) [LinearOrder I] : Continuous (incl I) :=
  continuous_include (span_mono tails_sub)

theorem embedding (I : Type) [LinearOrder I] : IsEmbedding (incl I) := by
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    ((continuous_incl I).continuousAt.le_comap) ?_, fun _ _ h ↦
      Row.ext (congrArg (fun y : Ambient I ↦ y.val) h)⟩
  intro U hu
  obtain ⟨K, hk, hs⟩ := basic hu
  exact ⟨_, (box_clopen (incl I x) hk).isOpen.mem_nhds mem_box, hs⟩

theorem last_outside [Nonempty I] : last I ∉ range (incl I) := by
  rintro ⟨x, he⟩
  have hh : x.val = {⊤} := congrArg (fun y : Ambient I ↦ y.val) he
  obtain ⟨b, hb⟩ := settled x
  rw [hh] at hb
  exact WithTop.coe_ne_top ((hb b le_rfl).mpr rfl)

end TopologyByExample.OrdinalTail
