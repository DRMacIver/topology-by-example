/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FreeTower.Profile
import TopologyByExample.Forcing.FreeTower.Catching
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# A permutation tower with small splitting and bounding numbers

Use free set orders at every successor stage. The tower and the free set orders
both preserve enough catching relations to keep a splitting family and an
unbounded family from the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel UniverseProfile

/-- **Cell 7, with a strict power gap and no Souslin trees.** -/
theorem exists_small : ∃ N : CTM.{u},
    (withoutTree true true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, A, D, h⟩ := exists_ground.{u}
  have hr := followable h.ch h.mem h.available
  obtain ⟨B, ht, hf, -, -, hs⟩ :=
    exists_schedule h.ch h.mem h.lists h.available h.ok h.stages hr hr
  have hg : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, Uses B (rule A) hα → B.Good α :=
    fun _ _ h ↦ good h.choose_spec.2
  refine h.exists_profile true false ht hf (hs.good h.ok ht hg hg) fun G hG ↦ ?_
  have hk : KeepsSpined M.carrier (M.extend _ hG).carrier
      (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    intro r hr E he hei hp hc
    have hu := Book.catchesLabelled_extend_of_succ (ι := Unit) (B := B)
      (singleton_mem (empty_mem M.carrier)) omega_mem (prod_mem omega_mem omega_mem)
      countable_questions (fun _ ↦ hr) (fun _ ↦ he) (fun _ ↦ hei) (fun _ ↦ labelled hc)
      (fun β hβ hg ih _ hG _ ↦ catches_step h.ok h.full ht hr he hei hp hβ hg
        (fun hn ↦ or_self_iff.mp ((hs β hβ hn).imp_right or_self_iff.mp))
        (fun γ hγ hs K hk ↦ ih γ hs hγ K hk ()) hG)
      _ B.index_top G hG ()
    exact hu.catches (ZFSet.mem_singleton.mpr rfl) ZFSet.omega_zero
  obtain ⟨hb, hs⟩ := hk.boundingNumber_and_splittingNumber h.ch (B.subset_ext _ hG)
    (B.aleph1_stage B.index_top hG)
  exact ⟨iff_of_true rfl hs, iff_of_false Bool.false_ne_true (not_not_intro hb)⟩

assert_standard_axioms exists_small

end TopologyByExample.Forcing.FreeTower
