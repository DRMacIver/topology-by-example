/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Resolved.EventualGraph
import TopologyByExample.OpenProblems.Resolved.RecentProgress2
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.Topology.Instances.AddCircle.Real

/-!
# TBE-OP-3569. A non-Moscow quotient by a closed precompact subgroup

Take the additive group of the hyperreal field with its order topology.
All its Gδ sets are open, by Lucas Wiman's proof of the P-space property
in `TbeOp3286`. The closure of the positive half-line is not open, so
the group is not Moscow.

As a rational vector space the field embeds in the reals, since its
cardinality is at most the continuum. Reduction modulo the integers
gives a homomorphism to the circle with countable fibres. The construction
in `EventualGraph` now exhibits it as a quotient of a Moscow group by
a closed precompact subgroup.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.EventualGraph

private theorem not_moscow : ¬ IsMoscowSpace Hyperreal := by
  intro h
  have h0 : (0 : Hyperreal) ∈ closure (Ioi (0 : Hyperreal)) := by
    rw [closure_Ioi]
    exact (le_refl (0 : Hyperreal))
  obtain ⟨A, ha, hx, hs⟩ := h _ isOpen_Ioi _ h0
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  have ho := Solutions.TbeOp3286.hyperreal_p U hu
  rw [closure_Ioi] at hs
  have hmem : (0 : Hyperreal) ∈ interior (Ici (0 : Hyperreal)) :=
    mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset (ho.mem_nhds hx) hs)
  rw [interior_Ici] at hmem
  exact lt_irrefl (0 : Hyperreal) hmem

private theorem small_rank : Module.rank ℚ Hyperreal ≤ Module.rank ℚ ℝ := by
  refine (rank_le_card _ _).trans
    ((mk_le_of_surjective Hyperreal.ofSeq_surjective).trans ?_)
  rw [mk_arrow, lift_id, lift_id, mk_real, mk_nat, continuum_power_aleph0, Real.rank_rat_real]

/-- Arhangel'skii and Tkachenko, Open Problem 6.8.4. -/
public theorem op3569 :
    ¬ ArhangelskiiTkachenkoGroups2.MoscowGroupQuotientByClosedPrecompactSubgroupMoscow := by
  intro h
  obtain ⟨f, hf⟩ := rank_le_iff_exists_linearMap.mp small_rank
  let Q := Multiplicative Hyperreal
  let K := Multiplicative (AddCircle (1 : ℝ))
  let χ : Q →* K :=
    { toFun := fun x ↦ Multiplicative.ofAdd ((f x.toAdd : ℝ) : AddCircle (1 : ℝ))
      map_one' := by
        change ((f 0 : ℝ) : AddCircle (1 : ℝ)) = 0
        rw [map_zero, AddCircle.coe_zero]
      map_mul' := by
        intro x y
        change ((f (x.toAdd + y.toAdd) : ℝ) : AddCircle (1 : ℝ)) = _
        rw [map_add, AddCircle.coe_add]
        rfl }
  have hc (k : K) : {x | χ x = k}.Countable := by
    rcases Set.eq_empty_or_nonempty {x | χ x = k} with h0 | ⟨p, hp⟩
    · rw [h0]
      exact countable_empty
    let t (n : ℤ) := n • (1 : ℝ) + f p.toAdd
    have hi : Function.Injective (fun x : Q ↦ f x.toAdd) :=
      fun _ _ e ↦ Multiplicative.toAdd.injective (hf e)
    apply ((countable_range t).preimage hi).mono
    intro x hx
    have he : ((f x.toAdd - f p.toAdd : ℝ) : AddCircle (1 : ℝ)) = 0 := by
      rw [AddCircle.coe_sub, sub_eq_zero]
      exact (show χ x = k from hx).trans (show χ p = k from hp).symm
    obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp he
    exact ⟨n, eq_sub_iff_add_eq.mp hn⟩
  have : T2Space Q := inferInstanceAs (T2Space Hyperreal)
  have : Fact (0 < (1 : ℝ)) := ⟨zero_lt_one⟩
  exact not_moscow (quotient_moscow χ hc h)

end TopologyByExample.OpenProblems.Resolved.EventualGraph
