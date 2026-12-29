/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitList.Stage
public import TopologyByExample.Forcing.OrbitCardinals.Projection
public import TopologyByExample.Forcing.FreeBranches.Filter
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.HereditaryRows.FreeReduction
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Free sets from the distinguished factor

At a stage where the two names are accurate, use a product with the free set
forcing for a common thin relation as its distinguished factor. The final model
has a generic filter on this factor over the prefix. The embedding of the
original relation pulls back a cofinal free set from this filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitList

open TransitiveModel FreePoset

/-- The stage order has a distinguished factor adding a free set for a relation
into which the scheduled relation embeds. -/
@[expose] def Serves (V : Set ZFSet.{u}) [TransitiveModel V] (R S e : ZFSet.{u}) : Prop :=
  ∃ A, R = OrbitProduct.order (aleph1In V) (finSubsetsIn V (aleph1In V)) e A ∧
    (∀ d ∈ finSubsetsIn V (aleph1In V), Hechler.IsPre (aleph1In V) (apply A d)) ∧
    ∃ T, Thin V T ∧ (∃ a ∈ V, IsCopy (freeParts V T) (promises V T) (apply A ∅) (aleph1In V) a) ∧
      ∃ b ∈ V, FreeBranches.Embeds V S b T

variable {M : CTM.{u}} {B : Book M} {F U k c e : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier

/-- The free or bounded set principle follows if accurate stages with the last tag
always supply the indicated factor. -/
theorem Lists.freeOrBoundedIn (h : Lists M F U k c) (he : OrbitProduct.Codes M.carrier e)
    (hgood : ∀ α ∈ κ, B.Good α)
    (hf : ∀ α, ∀ hα : α ∈ κ, α ≠ ∅ → apply k α = zfNat 3 → Accurate B F U c hα →
      ∀ H, ∀ hh : IsGeneric (B.poset (B.index_lt hα)) H,
        Serves (M.extend _ hh).carrier (B.rel hα H) (B.listed (B.index_lt hα) (apply F α) H) e)
    (hg : IsGeneric (B.poset B.index_top) G) : FreeOrBoundedIn (M.extend _ hg).carrier := by
  refine freeOrBoundedIn_of_thin fun S hs _ ↦ ?_
  obtain ⟨α, hα, ht, hk, heq, ha⟩ := h.stage hg hs ((omega_subset_alephNatIn 2) ZFSet.omega_zero)
  have hn : α ≠ ∅ := fun h ↦ ZFSet.notMem_empty _ (h ▸ ht)
  have hi := B.index_lt hα
  have hr := Book.res_generic B.index_top hi (B.index_subset hi) hg
  have hm := Book.extend_mono B.index_top hi (B.index_subset hi) hg hr
  obtain ⟨A, hR, hp, T, hu, ⟨a, hac, hcopy⟩, b, hb, hemb⟩ := hf α hα hn hk ha _ hr
  rw [heq] at hemb
  obtain ⟨H, hH, hf⟩ := OrbitCardinals.first_generic he hg hα (hgood α hα) hr hR hp
  have hfree := hemb.free_of_filter hm hb hu hac hcopy hH hf.sub hf.dir fun D hd h ↦
    hf.meets D hd fun i hi ↦ by
      obtain ⟨j, hj, -, hji⟩ := h i hi
      exact ⟨j, hj, hji⟩
  have h1 := (B.aleph1_stage B.index_top hg).trans (B.aleph1_stage hi hr).symm
  rw [← h1] at hfree
  obtain ⟨X, hX, hx, hco, hfx⟩ := hfree
  exact ⟨X, hX, hx, SubOstaszewski.not_isCountableIn_of_unbounded hX hx hco, hfx⟩

assert_standard_axioms Lists.freeOrBoundedIn

end TopologyByExample.Forcing.OrbitList
