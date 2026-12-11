/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1


/-!
# Two reductions for box powers and shift orbits

Failure of normality in Lawrence’s box power rules out paracompactness.
For shift orbits in the remainder of the integers, a point lying outside all maximal orbit
closures would give an infinite ascending chain, the configuration excluded by Zelenyuk.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.BoxAndShiftImplications

/-- An orbit not contained in any maximal orbit closure generates a strictly increasing chain. -/
public theorem ascending_of_no_maximal :
    BetaNatAndUltrafilters.ExistsUltrafilterOutsideMaximalShiftOrbitClosure →
    PearlTopologyProceedings1.PearlS03ShiftOrbitClosuresBetaIntAscending := by
  classical
  rintro ⟨u, h⟩
  let C (v : BetaDiscreteRemainder ℤ) := closure
    {w : BetaDiscreteRemainder ℤ | ∃ k : ℤ, w.val = v.val.map (fun z ↦ z + k)}
  let P := {v : BetaDiscreteRemainder ℤ // u ∈ C v}
  have hu : u ∈ C u := subset_closure ⟨0, by simp⟩
  have step (p : P) : ∃ q : P, C p.val ⊂ C q.val := by
    obtain ⟨v, hv⟩ := h p.val p.property
    exact ⟨⟨v, hv.le p.property⟩, hv⟩
  let chain : ℕ → P := Nat.rec ⟨u, hu⟩ (fun _ p ↦ (step p).choose)
  exact ⟨fun n ↦ (chain n).val, fun n ↦ (step (chain n)).choose_spec⟩

/-- Hausdorffness of a box power suffices to turn paracompactness into normality. -/
public theorem box_normal_of_paracompact :
    Opit1SetTheoretic.RudinBoxOmegaPlusOneOmegaOneParacompact →
    SetTheoreticFlagship.BoxOmegaPlusOneOmegaOneNormal := by
  classical
  let X := OmegaOne → OnePoint ℕ
  let t : TopologicalSpace X := generateFrom {S | ∃ U : OmegaOne → Set (OnePoint ℕ),
    (∀ i, IsOpen (U i)) ∧ S = Set.pi univ U}
  intro hp
  let : TopologicalSpace X := t
  let : ParacompactSpace X := hp
  have liftOpen (i : OmegaOne) (U : Set (OnePoint ℕ)) (hU : IsOpen U) :
      IsOpen {f : X | f i ∈ U} := by
    apply isOpen_generateFrom_of_mem
    refine ⟨fun j ↦ if j = i then U else univ, fun j ↦ ?_, ?_⟩
    · by_cases h : j = i <;> simp [h, hU]
    · ext f
      constructor
      · intro hf j _
        by_cases h : j = i <;> simp_all
      · intro hf
        simpa using hf i (mem_univ i)
  let : T2Space X := by
    constructor
    intro f g hfg
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hfg
    obtain ⟨U, V, ho, hv, hf, hg, hd⟩ := t2_separation hi
    exact ⟨_, _, liftOpen i U ho, liftOpen i V hv, hf, hg, hd.preimage (fun f : X ↦ f i)⟩
  exact inferInstanceAs (NormalSpace X)

end TopologyByExample.OpenProblems.Solutions.BoxAndShiftImplications
