/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.RemainderSquare
import TopologyByExample.OpenProblems.Resolved.RemainderStars
import TopologyByExample.Theorems.SparseTwin010

/-!
# There is no continuous mean on ℕ*

On the square of some open neighbourhood a continuous operation on ℕ*
depends on at most one argument. Symmetry would make it constant there,
while idempotence distinguishes all the points of the neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RemainderMean

open Set Filter Topology

open RemainderStars PearlTopologyProceedings2

/-- A continuous symmetric operation cannot agree with the diagonal on any neighbourhood. -/
theorem no_local_mean {m : BetaNatRemainder × BetaNatRemainder → BetaNatRemainder}
    (hm : Continuous m) (hs : ∀ x y, m (x, y) = m (y, x)) (p : BetaNatRemainder)
    (hd : ∀ᶠ x in 𝓝 p, m (x, x) = x) : False := by
  obtain ⟨𝒰, ho, _, hc, h⟩ := RemainderSquare.op2962 m hm
  obtain ⟨U, hU, hp⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ p : p ∈ ⋃₀ 𝒰)
  obtain ⟨V, hv, hV, hpV⟩ := mem_nhds_iff.mp hd
  have he (q : BetaNatRemainder) (hq' : q ∈ U ∩ V) : q = p := by
    obtain ⟨hq, hqV⟩ := hq'
    have hq' : m (q, q) = q := hv hqV
    have hp' : m (p, p) = p := hv hpV
    rcases h U hU U hU with hl | hr
    · rw [← hq', ← hp', hl q hq q hq p hp, hs, hl p hp q hq p hp]
    · rw [← hq', ← hp', hr q hq p hp q hq, hs, hr q hq p hp p hp]
  obtain ⟨A, ha, hu⟩ := exists_star_subset ((ho _ hU).inter hV) ⟨hp, hpV⟩
  obtain ⟨B, hb, hi, hj⟩ := exists_infinite_subset_infinite_sdiff (infinite_of_mem ha)
  obtain ⟨q, hq⟩ := star_nonempty hi
  have hs : star A ⊆ star B := fun r hr ↦ by
    rw [he r (hu hr), ← he q (hu (mem_of_superset hq hb))]
    exact hq
  exact hj (star_subset_iff.mp hs)

/-- Negative answer to Rudin's question on means on ℕ*, TBE-OP-2152. -/
theorem no_mean : ¬ RudinD8BetaNatRemainderAdmitsMean := by
  rintro ⟨m, hm, hd, hs⟩
  obtain ⟨p, _⟩ := star_nonempty infinite_univ
  exact no_local_mean hm hs p (Eventually.of_forall hd)

end TopologyByExample.OpenProblems.Resolved.RemainderMean
