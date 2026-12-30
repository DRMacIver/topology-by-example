/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Change
import TopologyByExample.Slices.FiniteT0.BundlePart05

/-!
# Uniqueness for loops through two-sided attachments

The coordinate changes on different pieces match on the root.
Consequently the representation of every loop based in the root
is determined by the old representation and the crossing labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

open CategoryTheory VanKampen AsphericalUnion

namespace TwoSided

variable {X ι G : Type} [TopologicalSpace X] [Group G] (C : TwoSided X ι)

variable {A : FundamentalGroupoid C.root ⥤ SingleObj G}
  {F H : FundamentalGroupoid X ⥤ SingleObj G}

theorem unique (hf : C.Extends A F) (hh : C.Extends A H)
    (hc : ∀ i, label F (C.crossing i) = label H (C.crossing i))
    {r : X} (hr : r ∈ C.root) (p : Path r r) : label F p = label H p := by
  classical
  choose k hk he using fun i ↦ C.compare hf hh i (hc i)
  let d (x : X) := if hx : x ∈ C.root then (1 : G)
    else k ((C.cover x).resolve_left hx).choose x
  have hd (x : X) (hx : x ∈ C.root) : d x = 1 := dite_eq_left hx
  have hi (i : ι) (x : X) (hx : x ∈ C.body i) : d x = k i x := by
    by_cases hu : x ∈ C.root
    · exact (hd x hu).trans (hk i x ⟨hx, hu⟩).symm
    have hj := (C.cover x).resolve_left hu
    have hij : hj.choose = i := by_contra fun hn ↦ hu (C.meet _ _ hn ⟨hj.choose_spec, hx⟩)
    unfold d
    rw [dite_eq_right hu, hij]
  have hf' : F = Labelling.change H d := by
    apply FinitePoset.fundamentalGroupoid_functor_ext_of_openCover C.family C.isOpen
      (eq_univ_of_forall fun x ↦ mem_iUnion.mpr (C.covers x))
    intro j x y q hq
    change label F q = label (Labelling.change H d) q
    rw [Labelling.changed]
    cases j with
    | none =>
      rw [hd x (hq q.source_mem_range), hd y (hq q.target_mem_range), inv_one, one_mul, mul_one]
      exact (hf (liftPath q hq)).trans (hh (liftPath q hq)).symm
    | some i =>
      rw [hi i x (hq q.source_mem_range), hi i y (hq q.target_mem_range)]
      exact he i q hq
  rw [hf', Labelling.changed, hd _ hr, inv_one, one_mul, mul_one]

end TwoSided

end TopologyByExample.LineBridges
