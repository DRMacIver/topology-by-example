/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Reflection
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Preservation of thin relations by countably closed forcing

If a condition forces an uncountable bounded set, choose a descending
sequence of conditions deciding arbitrarily high members of that set.
All these positive decisions together give an uncountable set in the
ground model. Every finite subset has a common strict upper bound for
the relation, since one condition decides all its elements positively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A countably closed forcing preserves thinness of a ground model relation. -/
theorem thin_preserved (hc : IsCountablyClosedIn M.carrier P) {G : Set ZFSet.{u}}
    (hg : IsGeneric P G) {S : ZFSet.{u}} (hs : FreePoset.Thin M.carrier S) :
    FreePoset.Thin (M.extend P hg).carrier S := by
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hw := aleph1In_mem (M := M.carrier)
  have he := countablyClosed_aleph1In_eq M P hc hg
  refine ⟨hsub hs.mem, he.symm ▸ hs.sub, ?_, fun c hm hf ↦ ?above⟩
  case above =>
    rw [he] at hf ⊢
    obtain ⟨hsu, hfi⟩ := (finitePartIn_iff hm).mp hf
    have hcm := mem_of_mem_finSubsetsIn hw (mem_finSubsetsIn_of_finite hw hfi hsu)
    exact hs.above c hcm ((finitePartIn_iff hcm).mpr ⟨hsu, hfi⟩)
  intro A hA hAw hb
  by_contra hnc
  have hu := unbounded_of_uncountable_aleph1 hA hAw hnc
  rw [he] at hu hAw hb
  have hS := hs.mem
  let L (c : ZFSet.{u}) := ∃ b ∈ aleph1In M.carrier, ∀ a ∈ c, a ∈ b ∧ ZFSet.pair a b ∈ S
  have good (c) (hf : c ∈ finSubsetsIn M.carrier (aleph1In M.carrier))
      (hd : ∀ a ∈ c, ∃ d ∈ aleph1In M.carrier, d ∈ A ∧ d = a) : L c := by
    obtain ⟨hm, -, hcf⟩ := (mem_finSubsetsIn hw).mp hf
    refine hb c (hsub hm) ((finitePartIn_iff (hsub hm)).mpr ⟨fun a ha ↦ ?_, hcf.finite⟩)
    obtain ⟨d, -, h, rfl⟩ := hd a ha
    exact h
  obtain ⟨Y, hY, hys, hr, hg⟩ := reflect_family hc hg hw hw (R := (· ∈ ·)) (T := Eq)
    (by zfdef) (by zfdef) (L := L) (by zfdef) hA (fun α ha ↦ by
      obtain ⟨a, h, hl⟩ := hu α ha
      exact ⟨a, hAw h, hl, h⟩) good
  have hy := hs.bounded Y hY hys fun c hm hf ↦ by
    obtain ⟨hcy, hcf⟩ := (finitePartIn_iff hm).mp hf
    exact hg c (mem_finSubsetsIn_of_finite hw hcf (hcy.trans hys)) hcy
  obtain ⟨δ, hd, hδ⟩ := exists_bound_of_isCountableIn_aleph1 hY hys hy
  obtain ⟨a, ha, hda, h⟩ := hr δ hd
  exact ZFSet.mem_asymm hda (hδ a (h a ha rfl))

end TopologyByExample.Forcing.FreeBranches
