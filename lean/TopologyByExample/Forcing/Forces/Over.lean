/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Extension.Domain

/-!
# Forcing in every generic extension of a given kind

This is the semantic direction of the forcing theorem for a class of
names. The ground must be countable for this direction. For the truth
lemma inside a given generic extension no countability is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} {p : ZFSet.{u}}

/-- Test a formula with admissible names against all generics through a condition. -/
theorem IsNameDomain.forces_iff_all (D : IsNameDomain P H) (hm : M.Countable)
    (φ : ZFFormula) (hp : p ∈ P.P) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) (hn : ∀ i, H (ρ i)) :
    ForcesOver P H φ p ρ ↔
      ∀ G, IsGeneric P G → p ∈ G → Realize (nameExtension M H G) φ (val G ∘ ρ) := by
  constructor
  · exact fun h _ hg hp ↦ (D.truth hg φ hρ hn).mpr ⟨_, hp, h⟩
  intro h
  refine ForcesOver.of_dense hp fun q hq hqp ↦ ?_
  obtain ⟨G, hg, hqg⟩ := exists_generic_of_countable hm P hq
  obtain ⟨t, ht, hf⟩ := (D.truth hg φ hρ hn).mp (h G hg (hg.upward hqg hp hqp))
  obtain ⟨r, hr, hrq, hrt⟩ := hg.directed hqg ht
  exact ⟨r, hg.subset hr, hrq, hf.mono hrt⟩

end TopologyByExample.Forcing
