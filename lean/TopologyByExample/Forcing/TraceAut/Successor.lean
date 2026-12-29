/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.NoNew
public import TopologyByExample.Forcing.TraceAut.TraceCut
import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
import TopologyByExample.Forcing.Sequence.Binary
import TopologyByExample.Forcing.TraceAut.Cofinal

/-!
# Countably generated cuts at successor stages

Stages settling all questions about finite binary strings add no subsets
of the integers. At the other active stages use countable traces in the
iterand, with the last coordinates of the generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {B : Book M}
  {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The two permitted kinds of active stage in the iteration. -/
@[expose] def TraceSteps (B : Book M) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      CountableTraces (aleph1In M.carrier) (B.rel hβ K) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) rndBinSeqs (B.rel hβ K)

private theorem mem_old {U : Set ZFSet.{u}} [TransitiveModel U]
    (h : ∀ A ∈ V, A ⊆ rndBinSeqs → A ∈ U) : subsets V ⊆ subsets U := by
  intro x hx
  obtain ⟨hm, hs⟩ := mem_subsets.mp hx
  let A := ZFSet.sep (fun w ↦ dom w ∈ x) rndBinSeqs
  have ha : A ∈ U := h _ (sep_mem_of_definable (by zfdef) rndBinSeqs_mem) ZFSet.sep_subset
  have he : x = ZFSet.sep (fun n ↦ ∃ w ∈ A, dom w = n) ZFSet.omega := by
    ext n
    rw [ZFSet.mem_sep]
    constructor
    · intro hn
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hs hn)
      have hf := rndOfFinBool_isFunc.{u} (fun _ : Fin j ↦ false)
      have hd := dom_eq_of_isFunc hf
      exact ⟨zfNat_mem_omega _, _, ZFSet.mem_sep.mpr
        ⟨mem_finSeqs.mpr ⟨_, zfNat_mem_omega _, hf⟩, hd.symm ▸ hn⟩, hd⟩
    · rintro ⟨_, w, hw, rfl⟩
      exact (ZFSet.mem_sep.mp hw).2
  exact mem_subsets.mpr ⟨he.symm ▸ sep_mem_of_definable (by zfdef) omega_mem, hs⟩

/-- The old cuts are countably generated even when calculated in any later model. -/
theorem cuts_succ (hf : TraceSteps B) (hβ : β ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (hv : (M.extend _ hG).carrier ⊆ V) :
    Cuts V (subsets (M.extend _ hK).carrier) (subsets (M.extend _ hG).carrier) := by
  have hh : (M.extend _ hK).carrier ⊆ V := Set.Subset.trans
    ((fsFrame M.carrier).extension_res_subset B.mem B.func (B.index_succ hβ)
      (B.index_lt hβ) hG hK) hv
  have hrefl := Cuts.refl (subsets_mono hh)
  intro x hx
  by_cases hg : B.Good β
  · rcases hf _ hβ hg _ hK with ht | hs
    · obtain ⟨hc, hct⟩ := fsStagePoset_traces M B.mem B.func hβ hg hK ht
      obtain ⟨D, hd, hm, he⟩ := (fsFrame M.carrier).exists_succ_table (hb := B.mem)
        (hbf := B.func) (hβ := hβ) (hα := B.index_succ hβ) hg hG hK omega_mem
        (mem_subsets.mp (compl_mem hx)).1
      have hlast := (fsFrame M.carrier).coord_succ (hb := B.mem) (hbf := B.func)
        (hβ := hβ) (hα := B.index_succ hβ) hg hG hK
      exact basis_of_traces hh hc hct ZFSet.sep_subset hlast.2.1 hlast.2.2
        (subsets_mono hv hx) hd hm he
    · exact hrefl x (mem_old (V := (M.extend _ hG).carrier)
        (fun _ ↦ Book.no_new_settles hβ hg hG hK rndBinSeqs_mem hs) hx)
  · exact hrefl x (mem_old (V := (M.extend _ hG).carrier)
      (fun _ ↦ Book.no_new_bad hβ hg hG hK rndBinSeqs_mem) hx)

end TopologyByExample.Forcing.TraceAut
