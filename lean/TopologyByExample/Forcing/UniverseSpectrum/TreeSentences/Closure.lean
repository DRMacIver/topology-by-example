/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Tuples
public import TopologyByExample.Forcing.UniverseSpectrum.TreeSentences.Basic

/-!
# Closing a formula about Cantor space and the first uncountable ordinal

Bind the two parameters by their internal characterizations. For a
transitive model these characterize the exact sets used by the existing
universe properties. No external enumeration of the reals is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open TransitiveModel

/-- An internal set with exactly the Cantor reals of the model as members. -/
def CantorSet (N : Set ZFSet.{u}) (C : ZFSet.{u}) : Prop :=
  ∀ x ∈ N, x ∈ C ↔ ZFSet.IsFunc ZFSet.omega (zfNat 2) x

/-- Transitivity suffices to check the graph test on internal arguments. -/
theorem cantorSet_iff {N : Set ZFSet.{u}} [TransitiveModel N]
    {C : ZFSet.{u}} (hc : C ∈ N) : CantorSet N C ↔ C = cantorRealsIn N := by
  constructor
  · intro h
    ext x
    rw [mem_cantorRealsIn]
    exact ⟨fun hx => ⟨trans hc hx, (h x (trans hc hx)).mp hx⟩,
      fun ⟨hx, hf⟩ => (h x hx).mpr hf⟩
  · rintro rfl x hx
    rw [mem_cantorRealsIn, and_iff_right hx]

namespace Expresses

/-- A formula recognizing the internal Cantor space. -/
theorem cantorSet (i : ℕ) : Expresses.{u} (fun N ρ => CantorSet N (ρ i)) :=
  ((of_delta (PureDelta0.mem 0 (i + 1))).iff (cantorReal 0)).forall_set

/-- Bind the Cantor space and first uncountable ordinal of the model,
then close the formula. -/
theorem cantor_sentence {E : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Expresses (fun N ρ => E N (ρ 0) (ρ 1))) :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N],
      Satisfies N φ ↔ E N (cantorRealsIn N) (aleph1In N) := by
  have he : Sentential (fun N => ∃ a ∈ N, FirstUncountable N a ∧
      ∃ C ∈ N, CantorSet N C ∧ E N C a) :=
    ((first 0).and ((cantorSet 0).and h).exists_set).exists_set.sentence
  obtain ⟨φ, hφ, hs⟩ := he.exists_sentence
  refine ⟨φ, hφ, fun N _ => (hs N).trans ⟨?_, ?_⟩⟩
  · rintro ⟨a, _, ha, C, hc, he, hp⟩
    rwa [firstUncountable_iff.mp ha, (cantorSet_iff hc).mp he] at hp
  · exact fun hp => ⟨_, aleph1In_mem, firstUncountable_iff.mpr rfl,
      _, cantorRealsIn_mem, (cantorSet_iff cantorRealsIn_mem).mpr rfl, hp⟩

/-- A point lies in the body of exactly one member of the given family. -/
theorem uniqueTree (K x : ℕ) :
    Expresses.{u} (fun _ ρ => ∃! T, T ∈ ρ K ∧ InTreeBody (ρ x) T) := by
  have h : Expresses.{u} (fun _ ρ => ∃ T ∈ ρ K, InTreeBody (ρ x) T ∧
      ∀ U ∈ ρ K, InTreeBody (ρ x) U → U = T) :=
    exists_mem K ((inTreeBody (x + 1) 0).and (forall_mem (K + 1)
      ((inTreeBody (x + 2) 0).imp (of_delta (PureDelta0.eq 0 1)))))
  refine h.of_iff fun _ _ _ _ _ => ⟨?_, ?_⟩
  · rintro ⟨T, ht, hx, hu⟩
    exact ⟨T, ⟨ht, hx⟩, fun U hU => hu U hU.1 hU.2⟩
  · rintro ⟨T, ⟨ht, hx⟩, hu⟩
    exact ⟨T, ht, hx, fun U hU hu' => hu U ⟨hU, hu'⟩⟩

end Expresses

end TopologyByExample.Forcing.Reflection
