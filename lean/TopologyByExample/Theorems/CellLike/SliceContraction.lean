/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Contracts
public import TopologyByExample.Theorems.CellLike.NearLine
public import TopologyByExample.Theorems.CellLike.NearBond

/-!
# Contraction of the bonding map on each slice

Interpolate toward one large vertex using the extra dimension
in the domain of the skeletal map. The compatibility lemma
keeps the entire homotopy inside the preceding slice.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

namespace Bond.Small

variable {B : Bond Q P} {d : ℝ}

theorem contracts (h : B.Small d) (hd : d ≤ cut P) (y : Poly Q) :
    ContractsWithin (fun x : slice y ↦ B.low x.val) (slice (B.a y)) := by
  obtain ⟨p, hp⟩ := large y
  let a := fun z : slice y × I ↦ z.1.val.val
  have ha (z : slice y × I) : Near (a z) y := z.1.property
  let F := fun z ↦ (ha z).line hp z.2
  have hf : Continuous F := Near.continuous_line
    (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_fst)) continuous_snd ha hp
  have hm (z) : F z ∈ skel Q 4 := (ha z).line_mem hp z.2 (show a z ∈ skel Q 3 from
    z.1.val.property)
  have hn (z) : Near (F z) y := (ha z).line_near hp _
  have hg : Continuous (B.b ∘ F) :=
    B.cont.comp_continuous hf hm
  refine ⟨B.low ⟨pt p, pt_skel (by decide) p⟩, fun z ↦ ⟨B.b (F z), B.mem _ (hm z)⟩,
    h.maps hd y (show (⟨pt p, pt_skel (by decide) p⟩ : skel Q 3) ∈ slice y from
      Near.vertex hp), hg.subtype_mk _, fun z ↦ h.near hd (hn z) (hm z), ?_, ?_⟩
  · intro x
    exact Subtype.ext (congrArg B.b ((ha (x, 0)).line_zero hp))
  · intro x
    exact Subtype.ext (congrArg B.b ((ha (x, 1)).line_one hp))

end Bond.Small

end Poly

end TopologyByExample.CellLike
