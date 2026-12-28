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
import TopologyByExample.Forcing.QSetIteration.Product
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.TreeCentred.Absolute

/-!
# Adding a branch after making free sets

The fixed coherent Souslin tree can be forced with before or after the
iteration. Treating just trees preserves the node system, as seen by
adding the branch first. With the branch last each potential new Souslin
tree would give an order to which the iteration added an uncountable
antichain. Treating all relations gives the stronger free or bounded set
principle by the same argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows.PersistentBook

open TransitiveModel TreePoset Runs CoherentTree SouslinPair
open TopologyByExample.Forcing.CompactLSpaces

variable {mode : FreeScope} {M : CTM.{u}} {B : Book M} {S : ZFSet.{u}} {hS : S ∈ M.carrier}
  {ht : IsBinarySouslinTreeIn M.carrier S}
  {A : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}

local notation "T" => souslinTreePoset S hS ht

/-- Over the branch extension each order still has the requisite presentation. -/
theorem lift (h : PersistentBook mode B T A) :
    HasCCC M.carrier (prodPoset (B.poset B.index_top) T) ∧
    ∀ b, ∀ hb : IsGeneric T b, ∃ C : Book (M.extend _ hb), B.IsLift hb C ∧
      (mode = .trees → TreeStages C) := by
  refine And.imp_right (fun hl b hb ↦ ?_) (Book.lift_of_step
    (P := fun N O R ↦ mode = .trees → TreeStage N.carrier O R) h.good
    (souslinTreePoset_hasCCC S hS ht) ?_)
  · obtain ⟨C, hc, hs⟩ := hl b hb
    exact ⟨C, hc, fun e α hα K hK ↦ hs α hα K hK e⟩
  intro α hα K hK hT b hb
  have he := B.aleph1_stage (B.index_lt hα) hK
  have h1 := ccc_aleph1In_eq _ _ hT hb
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have ht' := isBinarySouslinTreeIn_of_hasCCC hs he hS ht hT
  have hv : (M.extend _ hK).carrier ⊆ ((M.extend _ hK).extend _ hb).carrier :=
    subset_genericExtension _ hb.one_mem
  have hr := B.listed_subset (B.index_lt hα) (apply B.f α) K
  obtain ⟨D, hd, hstep⟩ := h.each α hα K hK
  rw [← he] at hr ⊢
  by_cases hp : PersistentOrder mode (M.extend _ hK).carrier (T).P (T).le D
  · have hbd := hp.2.1.bounded hT hd hb
    rw [← h1] at hbd
    have hf := (hstep.1 hp).over hv h1 (fun _ ha hc hao ↦
      (souslinTree_countable_mem (M.extend _ hK) (hs hS) ht' hb aleph1In_mem ha hc hao).1)
      hbd
    have hccc := hf.ccc (h1.symm ▸ hr)
    have hchain := countable_chain_of_countable_bounded hbd
    rw [h1] at hccc hchain
    refine ⟨hccc, fun e ↦ ?_⟩
    obtain ⟨hD, hl⟩ := hp.2.2 e
    exact .inr ⟨D, hv hd, ⟨⟨hD.lt, hD.trans, hD.tree, hchain⟩, hl⟩, hf⟩
  have hc := (hstep.2 hp).1.mono hv
  exact ⟨hc.isCccOrder, fun _ ↦ .inl hc⟩

/-- Every relation satisfying the test in the final model was treated. -/
theorem free (h : PersistentBook mode B T A) {G} (hG : IsGeneric (B.poset B.index_top) G)
    {D} (hd : D ∈ (M.extend _ hG).carrier)
    (hp : PersistentOrder mode (M.extend _ hG).carrier (T).P (T).le D) :
    ∃ X ∈ (M.extend _ hG).carrier, X ⊆ aleph1In (M.extend _ hG).carrier ∧
      ¬ IsCountableIn (M.extend _ hG).carrier X ∧ ∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∉ D := by
  refine exists_antichain_of_freeTail h.late h.good hG hd hp.1 fun hm ho hstep ↦
    hstep.1 ⟨ho ▸ hp.1, ?_, fun e ↦ (hp.2.2 e).anti hm ho⟩
  rw [← ho]
  exact hp.2.1.anti hm (ho.symm ▸ aleph1In_mem)

/-- Every putative name for a Souslin tree contradicts the antichain
added when a corresponding order appeared on the list. -/
theorem noTree (h : PersistentBook .trees B T A) (hc : Coherent S)
    {G b} (hG : IsGeneric (B.poset B.index_top) G)
    (ht' : IsBinarySouslinTreeIn (M.extend _ hG).carrier S)
    (hb : IsGeneric ((T).after hG) b) :
    ¬ ExistsBinarySouslinTreeIn ((M.extend _ hG).extend _ hb).carrier := by
  intro hsou
  have hs : S ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hS
  obtain ⟨D, hd, hp, hr, ha⟩ := exists_persistent_order (hT := hs) (ht := ht') hc hb hsou
  obtain ⟨X, hx, hs, hn, hanti⟩ := h.free hG hd ⟨hp.highPairs, hr, fun _ ↦ hp⟩
  obtain ⟨x, hx, y, hy, e⟩ := ha X hx hs hn
  exact hanti x hx y hy e

/-- Applying the free set rule to all persistent relations suffices for
the free or bounded set principle after adding a branch. -/
theorem freeOrBounded (h : PersistentBook .relations B T A) (hc : Coherent S)
    {G b} (hG : IsGeneric (B.poset B.index_top) G)
    (ht' : IsBinarySouslinTreeIn (M.extend _ hG).carrier S)
    (hb : IsGeneric ((T).after hG) b) :
    FreeOrBoundedIn ((M.extend _ hG).extend _ hb).carrier := by
  by_contra hn
  have hs : S ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hS
  obtain ⟨D, hd, hp, hr, ha⟩ := exists_persistent_relation (hT := hs) (ht := ht') hc hb hn
  obtain ⟨X, hx, hs, hn, hanti⟩ := h.free hG hd ⟨hp, hr, fun e ↦ nomatch e⟩
  obtain ⟨x, hx, y, hy, e⟩ := ha X hx hs hn
  exact hanti x hx y hy e

assert_standard_axioms noTree
assert_standard_axioms freeOrBounded

end TopologyByExample.Forcing.PnRows.PersistentBook
