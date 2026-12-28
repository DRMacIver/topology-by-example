/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Ambient.Maximum
public import TopologyByExample.Forcing.Cichon.Ambient.Change

/-!
# Forcing on the original poset from a calculation in its completion

Given an ambient forcing P, choose any small Boolean presentation of its
completion. The first-order statement forced by P can be read as a statement
about the two ideals in generic extensions of sufficiently closed countable
hulls. In particular, a calculation in P.SmallValues gives the forcing
statement for P itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Filter Reflection BooleanForcing Thinning

variable {P : ForcingPoset (Set.univ : Set ZFSet.{u})}
    {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

/-- Forcing with ground parameters agrees with the interpretation on
frames for any ccc presentation of the completion. -/
theorem ForcingPoset.forces_iff_frames (e : P.Values ≃o B) (hc : BooleanCCC B)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Forces P φ P.one (check P.one ∘ ρ) ↔
      ∀ᶠ t in frames B, Realize t.N φ (t.s.π ∘ ρ) := by
  rw [(presentationMap_dense e).ambient_top_iff φ ρ]
  refine ⟨fun h => ?_, ambient_of_frames hc⟩
  filter_upwards [eventually_frame ((forces_check_iff_generics (poset B) φ ρ).mp h)]
    with t ht using ht t.P t.restrict t.G t.generic

/-- The ambient first-order assertion at these ten ordinals is equivalent
to the concrete assertion on all internal families of sets in the frames. -/
theorem ForcingPoset.forces_values_iff (e : P.Values ≃o B) (hc : BooleanCCC B)
    (p : Targets.{u} 4) :
    Forces P valuesFormula.{u} P.one (check P.one ∘ Cichon.groundEntries p ∘ slot) ↔
      ∀ᶠ t in frames B, Cichon.ExactIn t.N (Cichon.entries t.s p) := by
  rw [ForcingPoset.forces_iff_frames e hc]
  refine eventually_congr ?_
  filter_upwards [eventually_charts B, eventually_frame (Cichon.eventually_entries p)]
    with t ht hs
  exact ht.realize_iff (v := Cichon.entries t.s p) (fun i =>
    subset_genericExtension t.P t.generic.one_mem (hs i).1)

/-- The closed sentence has the promised internal meaning in the same frames. -/
theorem ForcingPoset.forces_diagram_iff (e : P.Values ≃o B) (hc : BooleanCCC B)
    (d : Pattern 4) :
    Forces P (diagramSentence.{u} d) P.one (fun _ => check P.one ∅) ↔
      ∀ᶠ t in frames B, Cichon.PatternIn t.N d := by
  refine (ForcingPoset.forces_iff_frames e hc (diagramSentence.{u} d)
    (fun _ => ∅)).trans (eventually_congr ?_)
  filter_upwards [eventually_charts B] with t ht
  have he : t.s.π ∘ (fun _ : ℕ => (∅ : ZFSet.{u})) = fun _ => ∅ :=
    funext fun _ => t.s.nat 0
  rw [he]
  exact ht.satisfies_iff

variable {p : Targets.{u} 4} {d : Pattern 4}

/-- The uncollapsed values on the original poset, directly from its small completion. -/
theorem Cichon.Forces.original_values (h : Cichon.Forces P.SmallValues p)
    (hc : HasCCC Set.univ P) :
    TopologyByExample.Forcing.Forces P valuesFormula.{u} P.one
      (check P.one ∘ Cichon.groundEntries p ∘ slot) := by
  let := P.nontrivial_smallValues
  exact ((presentationMap_dense P.smallValuesIso.symm).ambient_top_iff _ _).mpr
    (h.ambient_values hc.smallValues)

/-- The closed diagram sentence on the original poset. -/
theorem Cichon.Forces.original_diagram (h : Cichon.Forces P.SmallValues p)
    (hc : HasCCC Set.univ P) (hd : p.Matches d) :
    TopologyByExample.Forcing.Forces P (diagramSentence.{u} d) P.one
      (fun _ => check P.one ∅) := by
  let := P.nontrivial_smallValues
  exact ((presentationMap_dense P.smallValuesIso.symm).ambient_top_iff _ (fun _ => ∅)).mpr
    (h.ambient_diagram hc.smallValues hd)

end TopologyByExample.Forcing
