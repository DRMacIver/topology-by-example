/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileBounded
public import TopologyByExample.OpenProblems.JournalFollowUps
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A tightness jump in the square under GCH

The paired rows cluster at zero, but all families of at most ℵ₁ rows
can be excluded with one coordinate. The matrix pattern construction
gives tightness at most ℵ₁ for the group itself.

Adapted from the proof of TBE-OP-0677 written by Codex under the
direction of Deklan Webster. This file was written by Codex (OpenAI's
AI model) working under the direction of David R. MacIver.
-/

open Set Cardinal Topology TopologyByExample.PLotsSpace

namespace TopologyByExample.OpenProblems.Resolved.ProfileFunctional

open Solutions.TbeOp0434

local notation "Γ" => OmegaTwo

variable (m : Γ → Col)

private noncomputable def row (i : Γ) (p : Bits →+ ZMod 2) : G m :=
  point m ⟨p.comp (Pi.evalAddMonoidHom (fun _ ↦ Bits) i), fun _ ↦ i,
    fun _ _ h ↦ congrArg p (h (mem_range_self 0))⟩

private noncomputable def pair (i : Γ) : G m × G m :=
  (row m i (AddMonoidHom.fst _ _), row m i (AddMonoidHom.snd _ _))

private theorem square_large (hl : ∀ b, Legal b (m b)) :
    ℵ₁ < topTightness (G m × G m) := by
  classical
  have hm : (0 : G m × G m) ∈ closure (range (pair m)) := by
    refine mem_closure_iff.mpr fun W hw hW ↦ ?_
    obtain ⟨U, V, hu, hv, hU, hV, hs⟩ := isOpen_prod_iff.mp hw 0 0 hW
    obtain ⟨F, hf⟩ := finite_test m hu hU
    obtain ⟨H, hh⟩ := finite_test m hv hV
    obtain ⟨i, hi⟩ := OmegaTwo.exists_gt_of_finite (F ∪ H).finite_toSet
    refine ⟨pair m i, hs ⟨hf _ ?_, hh _ ?_⟩, mem_range_self _⟩
    · intro b hb
      exact congrArg Prod.fst ((hl b i).mpr
        (hi b (Finset.mem_union_left _ hb)).le)
    · intro b hb
      exact congrArg Prod.snd ((hl b i).mpr
        (hi b (Finset.mem_union_right _ hb)).le)
  apply lt_of_not_ge
  intro h
  obtain ⟨B, hb, hc, hz⟩ := topTightness_le_iff.mp h _ _ hm
  choose r hr using fun x : B ↦ hb x.property
  obtain ⟨b, hgt⟩ := bound hc r
  have he : Continuous fun y : G m ↦ y.val b :=
    (continuous_apply b).comp continuous_subtypeVal
  have ho : IsOpen {x : G m × G m | (x.1.val b, x.2.val b) = (0 : Bits)} :=
    (isOpen_discrete ({0} : Set Bits)).preimage
      ((he.comp continuous_fst).prodMk (he.comp continuous_snd))
  obtain ⟨x, he, hx⟩ := mem_closure_iff.mp hz _ ho rfl
  let y : B := ⟨x, hx⟩
  rw [← show pair m (r y) = x from hr y] at he
  exact (hgt y).not_ge ((hl b (r y)).mp he)

/-- Under GCH the tightness of an ω-bounded Hausdorff Boolean group
can jump from at most ℵ₁ to strictly above ℵ₁ in its square. -/
public theorem op11253 (h : Cardinals.GCH.{0}) :
    JournalFollowUps.OmegaBoundedGroupTightnessJumpAleph1 := by
  obtain ⟨m, hl, hm⟩ := generic_matrix h
  exact ⟨Multiplicative (G m), inferInstance, inferInstance, inferInstance, inferInstance,
    omega_bounded m, tight m h hm, square_large m hl⟩

assert_standard_axioms op11253

end TopologyByExample.OpenProblems.Resolved.ProfileFunctional
