/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Agreement
public import TopologyByExample.Forcing.Boolean.Equality
public import TopologyByExample.Forcing.Capture.Frame.Events.ReadGraph

/-!
# Propagation of gaps in generated graphs

At each cut read the partial graph as a name with arbitrary values
outside its domain. If the domain at an earlier point is empty, the
domain at every later cut must then be purely empty. This reduces the
coverage problem to propagation of a single Boolean event.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.ForcingPoset.GermDiagram

open Filter CaptureEvents

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {S : ZFSet.{u}} {ι : Type v}
  {D : GermDiagram Q S ι} {i j : ι} {a : Q.ElementName S}

/-- A generated graph presented by open codes. -/
structure Chart (D : GermDiagram Q S ι) (a : Q.ElementName S) extends D.Generated a where
  /-- The code at a given cut. -/
  graph : ι → ZFSet.{u}
  /-- Open codes for the alphabet at each cut. -/
  code : ∀ i, Code (D.poset i) (D.pool i) (graph i)
  /-- Interpretation as a relation on the generic points. -/
  iff : ∀ i (x : D.Point i) t, Happens (graph i) x.val t ↔ entry i x t

namespace Chart

variable (A : D.Chart a)

/-- A name agreeing with all entries of the partial graph. -/
theorem read (i : ι) : ∃ c : D.Variable i, ∀ x t, A.entry i x t → c.eval x = t := by
  obtain ⟨c, hc⟩ := ElementName.totalize (D.mem i) (A.code i) fun x ↦ by
    by_cases h : ∃ t, A.entry i x t
    · obtain ⟨t, ht⟩ := h
      exact ⟨_, A.mem i x t ht, fun r hr ↦ A.unique ((A.iff i x r).mp hr) ht⟩
    obtain ⟨G, hg, -⟩ := exists_generic M Q Q.one_mem_P
    exact ⟨_, D.sub i (a.mem ⟨G, hg⟩), fun r hr ↦ (h ⟨r, (A.iff i x r).mp hr⟩).elim⟩
  exact ⟨c, fun x t h ↦ hc x t ((A.iff i x t).mpr h)⟩

/-- An empty graph at this point. -/
def Gap (i : ι) (x : D.Point i) := ¬ ∃ t, A.entry i x t

/-- The assertion of a gap is Boolean. -/
theorem gap_iff (i : ι) (x : D.Point i) :
    x.property.point (((A.code i).name (D.mem i)).equal
      ((D.poset i).checkName (TransitiveModel.empty_mem _))) ↔ A.Gap i x := by
  rw [Name.point_equal, Code.eval_name, Name.eval_checkName]
  constructor
  · rintro h ⟨t, ht⟩
    have hm := (A.code i).eval_iff.mpr ((A.iff i x t).mpr ht)
    rw [h] at hm
    exact ZFSet.notMem_empty _ hm
  intro h
  ext t
  rw [(A.code i).eval_iff, A.iff]
  exact iff_of_false (fun ht ↦ h ⟨_, ht⟩) (ZFSet.notMem_empty _)

/-- A gap persists on a purely true event at every later cut. -/
theorem propagate (h : D.before i j) {x : D.Point i} (hx : A.Gap i x) :
    ∀ᶠ y in germFilter (D.route h) x, A.Gap j y := by
  refine (truthFilter_decides (A.gap_iff j)).resolve_right fun he ↦ ?_
  obtain ⟨c, hc⟩ := A.read j
  refine hx ⟨_, A.step h x c (he.mono fun y hy ↦ ?_)⟩
  obtain ⟨t, ht⟩ := not_not.mp hy
  rw [hc y t ht]
  exact ht

end Chart

end TopologyByExample.Forcing.ForcingPoset.GermDiagram
