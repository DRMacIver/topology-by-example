/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OrdinalCodes
public import TopologyByExample.Forcing.Logic.Laws

/-!
# The Hartogs ordinal of any set without Choice or Foundation

Replacement collects the order types coded by relations on X.
The resulting ordinal is the least one not injecting into X.
The construction applies to any set, with no need for Infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {X A B : M.Domain}

theorem Hartogs.unique [M.Has .extensionality] [M.Has .separation]
    (h : M.Hartogs X A) (k : M.Hartogs X B) : A = B := by
  rcases h.1.compare k.1 with e | e | e
  · exact (h.2.1 (k.2.2 A e)).elim
  · exact e
  · exact (k.2.1 (h.2.2 B e)).elim

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem Hartogs.mem (h : M.Hartogs X A) : B ∈ A ↔ M.Ordinal B ∧ M.BoundedBy B X := by
  refine ⟨fun e => ⟨h.1.mem e, h.2.2 B e⟩, ?_⟩
  rintro ⟨ho, he⟩
  rcases ho.compare h.1 with e | rfl | e
  · exact e
  · exact (h.2.1 he).elim
  · exact (h.2.1 (he.mono (ho.1 _ e) (subset_refl X))).elim

theorem exists_hartogs [M.Has .replacement] (X : M.Domain) : ∃ K, M.Hartogs X K := by
  let code := fun R A => ∃ f, M.OrdinalCode X A f R
  let D := M.cut (M.power (M.product X X)) fun R => ∃ A, code R A
  have d (R) : R ∈ D ↔ R ∈ M.power (M.product X X) ∧ ∃ A, code R A := mem_cut
  have he : ∀ R ∈ D, ∃ A, code R A ∧ ∀ B, code R B → B = A := by
    intro R hr
    obtain ⟨_, A, f, h⟩ := (d R).mp hr
    exact ⟨A, ⟨f, h⟩, fun _ ⟨_, k⟩ => k.unique h⟩
  obtain ⟨K, e⟩ := replace D (R := code) (by set_definable) he
  have spec (A) : A ∈ K ↔ M.Ordinal A ∧ M.BoundedBy A X := by
    refine (e A).trans ⟨?_, ?_⟩
    · rintro ⟨_, _, _, h⟩
      exact ⟨h.1, h.2.1.bound⟩
    · rintro ⟨ha, hs⟩
      obtain ⟨f, hf⟩ := hs.witness
      obtain ⟨R, hr, h⟩ := OrdinalCode.exists_code ha hf
      exact ⟨R, (d R).mpr ⟨hr, A, f, h⟩, f, h⟩
  have trans : M.TransitiveSet K := by
    intro A ha B hb
    obtain ⟨ho, h⟩ := (spec A).mp ha
    exact (spec B).mpr ⟨ho.mem hb, h.mono (ho.1 _ hb) (subset_refl X)⟩
  have ord := ordinal_of_transitive trans fun A ha => ((spec A).mp ha).1
  exact ⟨K, ord, fun h => ord.not_self ((spec K).mpr ⟨ord, h⟩),
    fun A ha => ((spec A).mp ha).2⟩

derive_law exists_hartogs

variable [M.Has .replacement]

/-- A canonical representative for use in further comprehensions. -/
def hartogs (X : M.Domain) : M.Domain := Classical.choose (exists_hartogs X)

theorem hartogs_spec (X : M.Domain) : M.Hartogs X (hartogs X) :=
  Classical.choose_spec (exists_hartogs X)

theorem hartogs.graph_iff : M.Hartogs X A ↔ A = hartogs X :=
  ⟨fun h => h.unique (hartogs_spec X), fun h => h.symm ▸ hartogs_spec X⟩

end TopologyByExample.Forcing.MembershipModel
