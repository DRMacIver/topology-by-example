/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TripleArrow.LocalCompactness
public import TopologyByExample.Spaces.DispersionExtension

/-!
# A locally compact nonpseudocompact space with a dispersion point

Index the triple arrows by countably many Cantor spaces. Multiply the
height on each fibre by its integer index. Adjoin a point whose least
neighbourhood also contains the region where this function is below one.
Every nonempty clopen set in the original space meets this region, since
it contains a whole fibre. Hence the extension is connected. The new
point is a dispersion point, and truncating the function from below
at one still gives an unbounded continuous real function.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace TripleArrowFibres

/-- Scale the heights by the index of the Cantor space. -/
noncomputable def scaled (p : TripleArrowFibres (ℕ × (ℕ → Bool))) : ℝ :=
  p.base.1 * (p.value.height : ℝ)

/-- The scaled height is continuous. -/
theorem continuous_scaled : Continuous scaled :=
  ((continuous_of_discreteTopology (f := ((↑) : ℕ → ℝ))).comp continuous_base.fst).mul
    (continuous_subtypeVal.comp continuous_level)

/-- The scaled height is unbounded. -/
theorem unbounded_scaled : ¬ BddAbove (range scaled) := by
  rintro ⟨b, hb⟩
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have h := hb (mem_range_self (mk (n, fun _ ↦ false) (TripleArrow.mid 1)))
  exact hn.not_ge (by simpa [scaled, TripleArrow.height_mid] using h)

private theorem index_not_isolated (t : ℕ × (ℕ → Bool)) : (𝓝[≠] t).NeBot := by
  let u (n : ℕ) := (t.1, Function.update t.2 n (!t.2 n))
  have hu : Tendsto u atTop (𝓝[≠] t) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨tendsto_const_nhds.prodMk_nhds
      (tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_), ?_⟩
    · filter_upwards [eventually_gt_atTop i] with n hn
      exact (Function.update_of_ne hn.ne _ _).symm
    · refine Eventually.of_forall fun n h ↦ ?_
      have he := congrFun (congrArg Prod.snd (show u n = t from h)) n
      simp [u] at he
  exact hu.neBot

/-- Every nonempty clopen subset contains a point of scaled height zero. -/
theorem exists_scaled_zero {S : Set (TripleArrowFibres (ℕ × (ℕ → Bool)))}
    (hs : IsClopen S) (hn : S.Nonempty) : ∃ p ∈ S, scaled p = 0 := by
  have : ∀ t : ℕ × (ℕ → Bool), (𝓝[≠] t).NeBot := index_not_isolated
  obtain ⟨⟨t, x⟩, hx⟩ := hn
  exact ⟨_, clopen_fibre hs hx (TripleArrow.mid 0), by simp [scaled, TripleArrow.height_mid]⟩

end TripleArrowFibres

open TripleArrowFibres

/-- The triple arrow fibres with a point attached to the region of scaled height below one. -/
abbrev TripleArrowDispersion := DispersionExtension.Space {p | scaled p < 1}

namespace TripleArrowDispersion

instance : HasDispersionPoint TripleArrowDispersion := by
  apply DispersionExtension.hasDispersionPoint
  intro S hs hn
  obtain ⟨p, hp, he⟩ := exists_scaled_zero hs hn
  exact ⟨p, hp, show scaled p < 1 from he.trans_lt zero_lt_one⟩

instance : LocallyCompactSpace TripleArrowDispersion :=
  DispersionExtension.locallyCompact (isOpen_lt continuous_scaled continuous_const)

/-- The extension is not pseudocompact. -/
theorem not_pseudocompact : ¬ PseudocompactSpace TripleArrowDispersion :=
  DispersionExtension.not_pseudocompact continuous_scaled unbounded_scaled (fun _ h ↦ h)

end TripleArrowDispersion

end TopologyByExample
