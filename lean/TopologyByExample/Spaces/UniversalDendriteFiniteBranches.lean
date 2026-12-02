/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoPiecePunctures
public import TopologyByExample.Spaces.UniversalDendrite

/-!
# No undesignated branch points in a finite attachment stage

Every finite stage starts from an interval and adds intervals only at its
specified ports. Removing any other point leaves at most two connected
pieces. The proof uses the actual monotone projection away from an old
attachment center and the actual height map at a new arm point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory

/-- A nonport point of a finite stage has a puncture covered by two connected pieces. -/
theorem twoPreconnectedCover_stage_nonport (n : ℕ) (c : (stage n).carrier)
    (hc : c ∉ range (stage n).port) : TwoPreconnectedCover ({c}ᶜ : Set (stage n).carrier) := by
  induction n with
  | zero => exact twoPreconnectedCover_interval_puncture c
  | succ n ih =>
    change c ∉ range (ArcAttachment.nextPort (attachmentPoint n) (stage n).port) at hc
    change TwoPreconnectedCover ({c}ᶜ : Set (ArcAttachment.Space (attachmentPoint n)))
    by_cases ht : ArcAttachment.height (attachmentPoint n) c = 0
    · let q := ArcAttachment.projection (attachmentPoint n) c
      have he : ArcAttachment.base (attachmentPoint n) q = c :=
        Subtype.ext (Prod.ext rfl ht.symm)
      have hq : q ∉ range (stage n).port := by
        rintro ⟨i, hi⟩
        apply hc
        refine ⟨2 * i, ?_⟩
        rw [ArcAttachment.nextPort_even, hi]
        exact he
      have hqp : q ≠ attachmentPoint n := by
        intro h
        exact hq ⟨currentPortIndex n, h.symm⟩
      rw [← he]
      exact ArcAttachment.twoPreconnectedCover_base_puncture (attachmentPoint n) hqp (ih q hq)
    · have hp : ArcAttachment.projection (attachmentPoint n) c = attachmentPoint n :=
        c.property.resolve_left ht
      have he : ArcAttachment.arm (attachmentPoint n)
          (ArcAttachment.height (attachmentPoint n) c) = c :=
        Subtype.ext (Prod.ext hp.symm rfl)
      rw [← he]
      exact ArcAttachment.twoPreconnectedCover_arm_puncture (attachmentPoint n) ht

/-- Three distinct complementary components at a finite stage force a designated port. -/
theorem stage_nonport_atMostTwo (n : ℕ) (c : (stage n).carrier)
    (hc : c ∉ range (stage n).port) : AtMostTwoPunctureComponents c :=
  (twoPreconnectedCover_stage_nonport n c hc).atMostTwo

end TopologyByExample.UniversalDendriteConstruction
