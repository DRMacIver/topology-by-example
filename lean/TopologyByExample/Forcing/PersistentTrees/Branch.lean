/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PersistentTrees.Schedule
public import TopologyByExample.Forcing.QSetIteration.Lift
public import TopologyByExample.Forcing.Souslin.Poset
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CoherentTree.Persistent
import TopologyByExample.Forcing.Preservation.SouslinProduct
import TopologyByExample.Forcing.QSetIteration.Product
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.TreeCentred.Absolute

/-!
# Adding a branch after making antichains

The fixed coherent Souslin tree can be forced with before or after the
iteration. With the branch first the iteration preserves the node system.
With the branch last each potential new Souslin tree would give an order
to which the iteration added an uncountable antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows.PersistentBook

open TransitiveModel TreePoset Runs CoherentTree SouslinPair
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}} {B : Book M} {S : ZFSet.{u}} {hS : S ∈ M.carrier}
  {ht : IsBinarySouslinTreeIn M.carrier S}
  {A : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}

local notation "T" => souslinTreePoset S hS ht

/-- Over the branch extension each order still has the requisite presentation. -/
theorem lift (h : PersistentBook B T A) :
    HasCCC M.carrier (prodPoset (B.poset B.index_top) T) ∧
    ∀ b, ∀ hb : IsGeneric T b, ∃ C : Book (M.extend _ hb), B.IsLift hb C ∧ TreeStages C := by
  refine Book.lift_of_step (P := fun N O R ↦ TreeStage N.carrier O R) h.stages.good
    (souslinTreePoset_hasCCC S hS ht) ?_
  intro α hα K hK hT b hb
  have he := B.aleph1_stage (B.index_lt hα) hK
  have h1 := ccc_aleph1In_eq _ _ hT hb
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have ht' := isBinarySouslinTreeIn_of_hasCCC hs he hS ht hT
  have hv : (M.extend _ hK).carrier ⊆ ((M.extend _ hK).extend _ hb).carrier :=
    subset_genericExtension _ hb.one_mem
  suffices hst : TreeStage ((M.extend _ hK).extend _ hb).carrier (aleph1In M.carrier)
      (B.rel hα K) from ⟨hst.ccc (h1.trans he) (B.listed_subset _ (apply B.f α) K), hst⟩
  obtain ⟨D, hd, hstep⟩ := h.each α hα K hK
  rw [← he]
  by_cases hp : PersistentOrder (M.extend _ hK).carrier (T).P (T).le D
  · have hid : IndexTree ((M.extend _ hK).extend _ hb).carrier
        (aleph1In (M.extend _ hK).carrier) D :=
      ⟨hp.1.1.lt, hp.1.1.trans, hp.1.1.tree, hp.2.chain hT hd hb⟩
    exact .inr ⟨D, hv hd, ⟨hid, hp.1.2⟩, (hstep.1 hp).over hv h1 (fun _ ha hc hao ↦
      (souslinTree_countable_mem (M.extend _ hK) (hs hS) ht' hb aleph1In_mem ha hc hao).1)
      (h1.symm ▸ hid)⟩
  exact .inl ((hstep.2 hp).1.mono hv)

/-- Every putative name for a Souslin tree contradicts the antichain
added when a corresponding order appeared on the list. -/
theorem noTree (h : PersistentBook B T A) (hc : Coherent S)
    {G b} (hG : IsGeneric (B.poset B.index_top) G)
    (ht' : IsBinarySouslinTreeIn (M.extend _ hG).carrier S)
    (hb : IsGeneric ((T).after hG) b) :
    ¬ ExistsBinarySouslinTreeIn ((M.extend _ hG).extend _ hb).carrier := by
  intro hsou
  have hs : S ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hS
  obtain ⟨D, hd, hp, hr, ha⟩ := exists_persistent_order (hT := hs) (ht := ht') hc hb hsou
  obtain ⟨X, hx, hs, hn, hanti⟩ := exists_antichain_of_freeTail h.late h.stages.good hG
    hd hp.1 fun hm ho hstep ↦ hstep.1 ⟨hp.anti hm ho, ho ▸ hr.anti hm⟩
  obtain ⟨x, hx, y, hy, e⟩ := ha X hx hs hn
  exact hanti x hx y hy e

/-- Transfer a covered node system through the iteration and branch extension. -/
theorem extension (h : PersistentBook B T A) (hc : Coherent S)
    {b U} (hb : IsGeneric T b) (hU : IsGroundNodes (M.extend _ hb).carrier U)
    (hN : IsThinning (M.extend _ hb) (NodeClass (M.extend _ hb) U)) :
    ∃ G, ∃ hG : IsGeneric (B.poset B.index_top) G,
      IsBinarySouslinTreeIn (M.extend _ hG).carrier S ∧ ∃ hb' : IsGeneric ((T).after hG) b,
      ¬ ExistsBinarySouslinTreeIn ((M.extend _ hG).extend _ hb').carrier ∧
      CoveredNodesIn ((M.extend _ hG).extend _ hb').carrier := by
  obtain ⟨hp, hL⟩ := h.lift
  obtain ⟨C, hl, hst⟩ := hL b hb
  obtain ⟨G, hG, -⟩ := exists_generic (M.extend _ hb) (C.poset C.index_top)
    (ForcingPoset.one_mem_P _)
  obtain ⟨hG₀, hb', he⟩ := hl.top hG
  have ht' := prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS ht hp hG₀
  exact ⟨G, hG₀, ht', hb', h.noTree hc hG₀ ht' hb', he ▸ hst.covered hU hN hG⟩

assert_standard_axioms extension

end TopologyByExample.Forcing.PnRows.PersistentBook
