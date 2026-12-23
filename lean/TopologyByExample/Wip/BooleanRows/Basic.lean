/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties

/-!
# Realisations that remember the last forcing

For a predicate on models, record a ground and a forcing such that *every* generic
gives a strict extension satisfying the predicate. A change in a property witnesses
strictness. Specialise this to a joint assignment of the thirteen universe properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

/-- Some forcing over some ground always gives a strict extension satisfying `φ`. -/
def ByForcing (φ : CTM.{u} → Prop) : Prop :=
  ∃ (M : CTM) (P : ForcingPoset M.carrier), ∀ (G : Set ZFSet) (hG : IsGeneric P G),
    M.carrier ⊂ (M.extend P hG).carrier ∧ φ (M.extend P hG)

namespace ByForcing

variable {φ ψ : CTM.{u} → Prop}

/-- Changing a truth value witnesses that an extension is strict. -/
theorem of_change (M : CTM.{u}) (P : ForcingPoset M.carrier) (h : ¬ φ M)
    (hf : ∀ G (hG : IsGeneric P G), φ (M.extend P hG)) : ByForcing φ := by
  refine ⟨M, P, fun G hG ↦ ⟨⟨subset_genericExtension P hG.one_mem, fun hs ↦ ?_⟩, hf G hG⟩⟩
  have he : M = M.extend P hG := by
    have ext : ∀ {N K : CTM.{u}}, N.carrier = K.carrier → N = K := by
      rintro ⟨N, _, _⟩ ⟨K, _, _⟩ hNK
      change N = K at hNK
      subst K
      rfl
    exact ext (Set.Subset.antisymm (subset_genericExtension P hG.one_mem) hs)
  exact h (he.symm ▸ hf G hG)

/-- A consequence can be certified using exactly the same forcing and ground. -/
theorem mono (h : ByForcing φ) (f : ∀ N, φ N → ψ N) : ByForcing ψ := by
  obtain ⟨M, P, hp⟩ := h
  exact ⟨M, P, fun G hG ↦ ⟨(hp G hG).1, f _ (hp G hG).2⟩⟩

/-- Realise a uniform forcing certificate. -/
theorem exists_model (h : ByForcing φ) : ∃ N, φ N := by
  obtain ⟨M, P, hp⟩ := h
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨_, (hp G hG).2⟩

end ByForcing

namespace UniverseProfile

/-- A strict final step forces the whole profile, uniformly in the generic. -/
def UniformlyPresented (v : UniverseProfile) : Prop :=
  ByForcing fun N : CTM.{u} ↦ v.Holds N.carrier

/-- A profile with witnesses for a ground, poset and generic. -/
def Presented (v : UniverseProfile) : Prop :=
  ∃ (M : CTM.{u}) (P : ForcingPoset M.carrier) (G : Set ZFSet) (hG : IsGeneric P G),
    v.Holds (M.extend P hG).carrier

variable {v : UniverseProfile}

/-- A uniform certificate gives a particular forcing realisation. -/
theorem UniformlyPresented.presented (h : UniformlyPresented.{u} v) : Presented.{u} v := by
  obtain ⟨M, P, hp⟩ := h
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨M, P, G, hG, (hp G hG).2⟩

/-- Forgetting the ground and generic gives the original existential assertion. -/
theorem Presented.realised (h : Presented.{u} v) : Realised.{u} v := by
  obtain ⟨M, P, G, hG, hv⟩ := h
  exact ⟨M.extend P hG, hv⟩

end UniverseProfile

end TopologyByExample.Forcing
