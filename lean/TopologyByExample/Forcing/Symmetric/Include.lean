/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Extension

/-!
# Comparison of support systems on a fixed forcing

Weakening the symmetry requirement can only add hereditarily symmetric
names. The automorphism groups may shrink and the families of permitted
supports may grow.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel


namespace Symmetric.System

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M} {S T : System P}

/-- Every supported name remains supported. Neither the names nor
their values need to be recoded. -/
structure Includes (T S : System P) : Prop where
  group : ∀ π, T.Preserves π → S.Preserves π
  supports : ∀ a ∈ S.basis.sets, ∃ b ∈ T.basis.sets, a ⊆ b

theorem Includes.of_subset (h : S.family = T.family) (hs : S.basis.sets ⊆ T.basis.sets) :
    T.Includes S where
  group _ := by unfold Preserves; rw [h]; exact id
  supports a ha := ⟨a, hs ha, fun _ h ↦ h⟩

namespace Includes

variable (h : T.Includes S)

include h

theorem supported {x : ZFSet.{u}} (hs : S.Supported x) : T.Supported x := by
  obtain ⟨a, ha, he⟩ := hs
  obtain ⟨b, hb, hab⟩ := h.supports a ha
  exact ⟨b, hb, fun π hp hf ↦ he π (h.group π hp) (hf.mono hab)⟩

theorem hs {x : ZFSet.{u}} (hx : S.HS x) : T.HS x := by
  obtain ⟨B, hb, hx, hc⟩ := hx
  refine ⟨B, hb, hx, fun t ht ↦ ?_⟩
  obtain ⟨hn, hs, hd⟩ := hc t ht
  exact ⟨hn, h.supported hs, hd⟩

theorem subset (G : Set ZFSet.{u}) : S.extension G ⊆ T.extension G := by
  intro x hx
  obtain ⟨τ, ht, rfl⟩ := mem_extension.mp hx
  exact (h.hs ht).val_mem G

end Includes
end Symmetric.System

end TopologyByExample.Forcing
