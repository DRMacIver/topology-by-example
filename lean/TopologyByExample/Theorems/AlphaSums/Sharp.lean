/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Powers
public import TopologyByExample.Theorems.AlphaSums.Rank
public import TopologyByExample.Spaces.AlphaTreeCodes
import all TopologyByExample.Spaces.PairAlphaTree

/-!
# Sharp timing separation on the tree of increasing words

All well-founded sums of P⁺ rules succeed at the root, simultaneously.
The single Fσδ rule requiring density above a stem fails. This yields
a Katětov obstruction in ZFC, independently of any realization theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha

open Choice Timing

/-- On an Fσ topology the Fσδ timing rule can already give a different
answer from every Fσ rule and every well-founded iteration of them. -/
theorem Tree.iterated_separation (e : ℕ ≃ List ℕ) :
    let x : Tree.Point := (∅ : Finset ℕ)
    (∀ J, Iterated J → Static x (· ∉ J)) ∧ ¬ Static x (· ∉ nwd e) := by
  intro x
  obtain ⟨f, hf⟩ := exists_surjective_nat Tree.Point
  refine ⟨fun _ ↦ Tree.bisequential.static x, fun hs ↦ Tree.negative ?_⟩
  have ho (y : Tree.Point) (hy : y ≠ x) : IsOpen {y} :=
    fun hm ↦ (hy (Eq.symm hm)).elim
  exact (space_iff_at ho _).mpr ((openCodes_timing hf (Tree.analytic_openCodes f) x e).1.mp hs)

/-- The nowhere dense ideal does not reduce to any well-founded sum of
P⁺ rules containing Fin. -/
theorem Timing.nwd_not_below (e : ℕ ≃ List ℕ) {J : Set (Set ℕ)}
    (hj : Law J) (hi : Iterated J) : ¬ Below (nwd e) J := by
  obtain ⟨h, hn⟩ := Tree.iterated_separation e
  exact fun hle ↦ hn (static_of_below (law_nwd e) hj hle (h J hi))

/-- No finite Fubini power of Fin is high enough in the Katětov order. -/
theorem Timing.nwd_not_below_stage (e : ℕ ≃ List ℕ) (n : ℕ) :
    ¬ Below (nwd e) (stage n) :=
  nwd_not_below e (law_stage n) (iterated_stage n)

end TopologyByExample.Alpha
