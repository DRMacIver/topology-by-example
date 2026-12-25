/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lottery.Union
public import TopologyByExample.Forcing.Boolean.Lottery.Selection

/-!
# Retain many particular witnesses in one Boolean forcing

Each witness can have stronger properties than the test used to
select its branch. Only the tests need to be expressible by requests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Lottery

variable {M : CTM.{u}} {I : Type*} [Finite I] [Nonempty I]

/-- Each desired endpoint occurs and all outcomes satisfy at least one indicated test. -/
theorem pack (N : I → CTM.{u}) (φ : I → CTM.{u} → Prop)
    (test : ∀ i, M.ByRequests (φ i))
    (h : ∀ i, M.carrier ⊂ (N i).carrier ∧ φ i (N i) ∧ Nonempty (M.History (N i))) :
    ∃ P : ForcingPoset M.carrier, (∀ i, N i ∈ P.booleanPoset.outcomes) ∧
      M.ForcesStrict P.booleanPoset (fun W => ∃ i, φ i W) := by
  have choose (i : I) : ∃ P : ForcingPoset M.carrier, M.ForcesStrict P (φ i) ∧
      N i ∈ P.outcomes := by
    obtain ⟨hs, hi, ⟨t⟩⟩ := h i
    exact t.select hs (test i) hi
  choose Q hq hw using choose
  obtain ⟨P, he⟩ := boolean_union Q
  refine ⟨P, fun i => he.symm ▸ Set.mem_iUnion.mpr ⟨i, hw i⟩, fun G hg => ?_⟩
  have hn : M.extend _ hg ∈ P.booleanPoset.outcomes := ⟨G, hg, rfl⟩
  obtain ⟨i, H, hh, he'⟩ := Set.mem_iUnion.mp (he ▸ hn)
  obtain ⟨hs, hf⟩ := hq i H hh
  exact ⟨he' ▸ hs, i, he' ▸ hf⟩

/-- Package recipes with independent extra requirements. The positive
witnesses still meet their whole requirements. Every generic satisfies
one of the weaker, expressible assertions. -/
theorem pack_recipes (φ ψ : I → CTM.{u} → Prop)
    (test : ∀ i, M.ByRequests (φ i)) (strong : ∀ i N, ψ i N → φ i N)
    (run : ∀ i, ∃ n, Nonempty (CTM.Recipe (ψ i) (n + 1) M)) :
    ∃ P : ForcingPoset M.carrier, (∀ i, ∃ N ∈ P.booleanPoset.outcomes, ψ i N) ∧
      M.ForcesStrict P.booleanPoset (fun W => ∃ i, φ i W) := by
  have hx (i : I) : ∃ N : CTM.{u}, M.carrier ⊂ N.carrier ∧ ψ i N ∧ Nonempty (M.History N) := by
    obtain ⟨_, ⟨r⟩⟩ := run i
    exact r.strict_run
  choose N hs hn ht using hx
  obtain ⟨P, hr, hp⟩ := pack N φ test fun i => ⟨hs i, strong i _ (hn i), ht i⟩
  exact ⟨P, fun i => ⟨_, hr i, hn i⟩, hp⟩

end Lottery

end TopologyByExample.Forcing
