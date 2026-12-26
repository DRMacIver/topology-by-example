/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.ProjectiveMeasure.TailPoint
import TopologyByExample.OpenProblems.Resolved.ProjectiveMeasure.PuncturedProduct
import TopologyByExample.OpenProblems.Resolved.ProjectiveMeasure.TraceMeasure

/-!
# A projectively Rothberger space with a non-atomic regular Borel measure

Under CH rank the reals by the countable ordinals. The sparse product
formed from these ranks has countable clopen initial segments. A punctured
product embeds it as a closed subspace in a projectively countable space.
Measuring a Borel set by its sections on a club gives a finite measure
there. Regularity here means approximation from inside by closed sets and
from outside by open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open QagtPartQ1 ClubTrace

/-- Under CH, the assertion of pure atomicity in TBE-OP-3025 fails. -/
public theorem not_op3025_of_ch (hCH : continuum.{0} = aleph 1) :
    ¬MatveevProjectivelyRothbergerBorelMeasurePurelyAtomic := by
  intro h
  have hω : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  obtain ⟨r⟩ := Cardinal.eq.mp ((mk_real.trans hCH).trans hω.symm)
  let b (z : Rows r) := z.val.1
  have hb (a : OmegaOne) : IsClopen {z | b z ≤ a} := by
    have hf : Continuous b := continuous_fst.comp continuous_subtypeVal
    exact ⟨isClosed_Iic.preimage hf, (OmegaOne.isOpen_Iic a).preimage hf⟩
  have hc (a : OmegaOne) : {z | b z ≤ a}.Countable := by
    have ha := OmegaOne.countable_Iic a
    have hi : Function.Injective (Subtype.val : Rows r → OmegaOne × ℝ) := Subtype.val_injective
    refine ((ha.prod (ha.preimage r.injective)).preimage hi).mono ?_
    intro z hz
    change z.val.1 ≤ a ∧ r z.val.2 ≤ a
    exact ⟨hz, z.property.trans hz⟩
  have : Nonempty (Rows r) := ⟨⟨(r 0, 0), le_rfl⟩⟩
  have : T35Space (OmegaOne × ℝ) := inferInstance
  have : T35Space (Rows r) := inferInstance
  obtain ⟨Y, _, p, e, _, he, hr, hp⟩ := TailPoint.extension b hb hc
  obtain ⟨X, t, v, hx, hv⟩ := PuncturedProduct.exists_embedding hp he hr
  obtain ⟨μ, hμ, hn⟩ := exists_measure hv
  exact hn (h X μ hx hμ)

end TopologyByExample.OpenProblems.Resolved
