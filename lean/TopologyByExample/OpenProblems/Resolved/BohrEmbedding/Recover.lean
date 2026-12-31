/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Markers
public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Doubles
public import Mathlib.Data.Finsupp.Encodable

/-!
# Recovering the original binary vector

The Boolean output, after translation and restriction to the marker
coordinates, recovers every vector of doubles. On the direct sum of
order four the same formula gives the forbidden scalar tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrEmbedding

open BohrRetract Finsupp

variable {I D : Type} [AddCommGroup D] {f : D → Two I}
  {w : ℕ → D} {t : ℕ → I} {L : ℕ → AddSubgroup D}

theorem Marks.read (hm : Marks f w t L) (S : Finset ℕ) (n : ℕ) :
    (f (∑ j ∈ S, w j) - f 0) (t n) = if n ∈ S then 1 else 0 := by
  rw [Finsupp.sub_apply]
  split_ifs with hn
  · have hS : ∑ j ∈ S.erase n, w j ∈ L n :=
      (L n).sum_mem fun j hj ↦ hm.other _ _ (Finset.mem_erase.mp hj).1.symm
    rw [← Finset.add_sum_erase S w hn, (hm.fixed n _ hS).2]
    exact (by decide : ∀ a b : ZMod 2, a ≠ b → a - b = 1) _ _ (hm.changes n)
  have hS : ∑ j ∈ S, w j ∈ L n :=
    (L n).sum_mem fun j hj ↦ hm.other _ _ (fun h ↦ hn (h.symm ▸ hj))
  rw [(hm.fixed n _ hS).1, sub_self]

theorem Marks.recover (hm : Marks f w t L) (u : Four ℕ →+ D) (hu : ∀ n, u (vector n) = w n) :
    ∃ p : Two I →+ doubles.range, ∀ v : doubles.range, p (f (u v.val) - f 0) = v := by
  let π : Two I →+ Two ℕ := comapDomain.addMonoidHom hm.injective
  refine ⟨doubles.rangeRestrict.comp π, fun v ↦ ?_⟩
  obtain ⟨x, hx⟩ := v.property
  apply Subtype.ext
  change doubles (π (f (u v.val) - f 0)) = v.val
  rw [← hx]
  apply congrArg doubles
  rw [doubles_sum, map_sum]
  simp_rw [hu]
  ext n
  change (f (∑ j ∈ x.support, w j) - f 0) (t n) = x n
  simp only [hm.read, mem_support_iff]
  exact (by decide : ∀ a : ZMod 2, (if a ≠ 0 then 1 else 0) = a) _

theorem impossible (hm : Marks f w t L) (hf : Matches f)
    (u : Four ℕ →+ D) (hu : ∀ n, u (vector n) = w n) : False := by
  obtain ⟨p, hp⟩ := hm.recover u hu
  have := doubles_infinite
  exact conflict four_killed doubles_lift (hf.recover u p hp)

end TopologyByExample.OpenProblems.Resolved.BohrEmbedding
