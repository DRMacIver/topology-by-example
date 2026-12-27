/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp0932

/-!
# Intermediate Whitney values through a point of an arbitrary subcontinuum

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Topology TopologicalSpace Filter
open OpenProblems.Solutions.TbeOp0932

variable {X : Type*} [MetricSpace X] [CompactSpace X]
  {w : NonemptyCompacts X → ℝ}

/-- Every intermediate Whitney value occurs on a subcontinuum through a given
point. First maximise below the value, then minimise above it among continua
containing that maximiser. This keeps the two continua comparable. -/
theorem level_inside (hw : Continuous w) (hm : StrictMono w) (hz : ∀ x : X, w {x} = 0)
    {G : NonemptyCompacts X} (hg : IsConnected (G : Set X)) {x : X} (hx : x ∈ G)
    {t : ℝ} (ht : 0 ≤ t) (hG : t ≤ w G) :
    ∃ L ≤ G, x ∈ L ∧ IsConnected (L : Set X) ∧ w L = t := by
  let P := {L : NonemptyCompacts X | L ≤ G} ∩ {L | IsConnected (L : Set X)}
  have hc : IsClosed P :=
    (isClosed_le continuous_id continuous_const).inter isClosed_connected_compacts
  have hcl (J : NonemptyCompacts X) : IsClosed (P ∩ {L | J ≤ L}) :=
    hc.inter (isClosed_le continuous_const continuous_id)
  obtain ⟨A, ⟨⟨⟨ha, hac⟩, hxa⟩, hat⟩, hmax⟩ :=
    ((hcl {x}).inter (isClosed_le hw continuous_const)).isCompact.exists_isMaxOn
      (show ((P ∩ {L | ({x} : NonemptyCompacts X) ≤ L}) ∩ {L | w L ≤ t}).Nonempty from
        ⟨{x}, ⟨⟨NonemptyCompacts.singleton_le_iff.mpr hx, isConnected_singleton⟩,
          le_refl ({x} : NonemptyCompacts X)⟩,
          (hz x).trans_le ht⟩) hw.continuousOn
  change A ≤ G at ha
  change ({x} : NonemptyCompacts X) ≤ A at hxa
  have hxa' := NonemptyCompacts.singleton_le_iff.mp hxa
  rcases (show w A ≤ t from hat).eq_or_lt with e | hl
  · exact ⟨A, ha, hxa', hac, e⟩
  obtain ⟨B, ⟨⟨⟨hb, hbc⟩, hab⟩, hbt⟩, hmin⟩ :=
    ((hcl A).inter (isClosed_le continuous_const hw)).isCompact.exists_isMinOn
      (show ((P ∩ {L | A ≤ L}) ∩ {L | t ≤ w L}).Nonempty from
        ⟨G, ⟨⟨le_refl G, hg⟩, ha⟩, hG⟩) hw.continuousOn
  change B ≤ G at hb
  change A ≤ B at hab
  rcases (show t ≤ w B from hbt).eq_or_lt with e | hr
  · exact ⟨B, hb, hab hxa', hbc, e.symm⟩
  obtain ⟨C, hcc, h₁, h₂⟩ := exists_intermediate_continuum hac hbc
    (lt_of_le_of_ne hab (fun e ↦ (hl.trans hr).ne (congrArg w e)))
  have hp : C ∈ P := ⟨h₂.le.trans hb, hcc⟩
  rcases le_total (w C) t with ht | ht
  · exact ((hm h₁).not_ge (hmax ⟨⟨hp, hxa.trans h₁.le⟩, ht⟩)).elim
  · exact ((hm h₂).not_ge (hmin ⟨⟨hp, h₁.le⟩, ht⟩)).elim

end TopologyByExample.FibreInterpolation
