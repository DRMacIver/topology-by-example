/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Mean

/-!
# Transport of invariant means

Pull test functions back along a continuous surjective homomorphism. Left invariance
passes to the target, as every translator has a lift.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.PathAmenability

variable {G H : Type*} [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]

private def pull (p : H →* G) (hp : Continuous p) (f : Test G) : Test H :=
  ⟨f.val ∘ p, by
    constructor
    · intro ε hε
      obtain ⟨U, hU, h1, h⟩ := f.property.1 ε hε
      refine ⟨p ⁻¹' U, hU.preimage hp, by simpa using h1, fun x y hxy ↦ h _ _ ?_⟩
      rwa [← map_inv, ← map_mul]
    obtain ⟨M, hM⟩ := f.property.2
    exact ⟨M, fun _ ↦ hM _⟩⟩

/-- Invariant means on the right uniformly continuous functions descend to continuous
surjective homomorphic images. -/
theorem invariant_of_surjective (p : H →* G) (hp : Continuous p) (hs : Function.Surjective p)
    (h : ∃ A : Average H, A.Invariant) : ∃ B : Average G, B.Invariant := by
  obtain ⟨A, hA⟩ := h
  let B : Average G := {
    app f := A.app (pull p hp f)
    add f g h he := A.add _ _ _ (fun x ↦ he (p x))
    smul c f h he := A.smul c _ _ (fun x ↦ he (p x))
    pos f hf := A.pos _ (fun x ↦ hf (p x))
    one f hf := A.one _ (fun x ↦ hf (p x))
    bound f M hf := A.bound _ _ (fun x ↦ hf (p x)) }
  refine ⟨B, fun g f h he ↦ ?_⟩
  obtain ⟨b, rfl⟩ := hs g
  refine hA b (pull p hp f) (pull p hp h) (fun x ↦ ?_)
  exact (he (p x)).trans (congrArg f.val (map_mul p b x).symm)

/-- Change the presentation of a path group by a multiplicative homeomorphism. -/
theorem invariant_of_homeomorph (e : G ≃ₜ H) (hm : ∀ a b, e (a * b) = e a * e b)
    (h : ∃ A : Average H, A.Invariant) : ∃ B : Average G, B.Invariant := by
  let m : G ≃* H := { toEquiv := e.toEquiv, map_mul' := hm }
  exact invariant_of_surjective m.symm.toMonoidHom e.symm.continuous e.symm.surjective h

end TopologyByExample.PathAmenability
