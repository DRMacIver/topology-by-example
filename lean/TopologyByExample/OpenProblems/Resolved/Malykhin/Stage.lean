/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Carry

/-!
# Passing both tests at the prepared stage

The last coordinates of a successor generic suffice to read all new
subsets of the naturals using tables in the previous extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {M : CTM.{u}} {B : Book M} {raw α D C f : ZFSet.{u}} {G : Set ZFSet.{u}}

open Book IndependentSplitting

theorem at_successor (h : Follows B raw) (hα : α ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hα)) G)
    (hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α))
    (hr : Ready (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα (B.res G α)) D C f) :
    ∃ A, Defeats (M.extend _ hG).carrier (aleph1In M.carrier) D C f A := by
  let F := fsFrame M.carrier
  have h0 := h.good α hα
  have hk : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hg : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hv := F.extension_res_subset B.mem B.func (B.index_succ hα) (B.index_lt hα) hG hK
  have h1 := ccc_aleph1In_eq M _ (B.hasCCC (B.index_lt hα)) hK
  have hh := F.coord_mem (hg F.W_mem) (genericSet_mem_genericExtension _ hG.toIsFilter)
    (hg (trans aleph2In_mem hα))
  refine defeat h1.symm hv hh ?_ ?_ hr
  · intro I hi hid e he hc
    let Q := F.stagePoset B.mem B.func (B.index_lt hα) (B.name_mem hα) h0 hK
    obtain ⟨-, hd, hgen⟩ := F.coord_succ (hβ := hα) h0 hG hK
    exact ⟨hid, hi, hk aleph1In_mem, Q.le_mem, he, nameValue_subset, hc,
      ZFSet.sep_subset, hd, hgen⟩
  · exact fun _ hx ↦ F.exists_succ_table (hβ := hα) h0 hG hK omega_mem hx

theorem at_stage (h : Follows B raw) (hα : α ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G)
    (hr : Ready (St hG (B.index_lt hα)) (aleph1In M.carrier) (B.rel hα (B.res G α)) D C f) :
    ∃ A, Defeats (St hG (B.index_succ hα)) (aleph1In M.carrier) D C f A := by
  have hs := B.index_succ hα
  have ha := B.index_lt hα
  have hl : α ⊆ insert α α := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx
  have e : B.res (B.res G (insert α α)) α = B.res G α :=
    (fsFrame M.carrier).res_res ha hs hl G
  have hK := res_generic hs ha hl (res_gen hG hs)
  apply at_successor h hα (res_gen hG hs) hK
  revert hK
  rw [e]
  exact fun _ ↦ hr

end TopologyByExample.Forcing.Malykhin
