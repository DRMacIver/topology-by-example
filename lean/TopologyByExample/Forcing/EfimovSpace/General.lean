/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Model

/-!
# Systems of nodes with refinements in finite support iterations

Consider a finite support iteration of length `ω₂` over a model of the continuum hypothesis which
adds Cohen reals at the limit stages and whose iterands are `σ`-centred partial orders. The other
iterands are arbitrary. The nodes of the last model have refinements for stationary families. If
the covering property for stationary sets holds along each branch of the last model, then they form
a system of nodes with refinements.

* `IsNodeBook`: the property of the iteration;
* `IsNodeBook.exists_isNodeModel`: the data which are used for the refinements;
* `IsNodeBook.refinedSplittingIn`: the last model has a system of nodes with refinements.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs EfimovTree

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {S : Setup M}
  {s I C D : ZFSet.{u}}

/-- The iterands are `σ`-centred partial orders, and Cohen reals are added at limit stages. -/
structure IsNodeBook (S : Setup M) (B : Book M) : Prop where
  good : ∀ α ∈ aleph2In M.carrier, B.Good α
  centring : ∀ {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ J W,
      IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) J W
  cohen : ∀ {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier), IsLim α → CohenAt B S.c hα

/-- The iteration for the independent splitting principle is an example. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsBook.isNodeBook (hB : IsBook S B) :
    IsNodeBook S B :=
  ⟨fun _ hα ↦ hB.good hα, fun hα _ hK ↦ hB.exists_centring hα hK, fun hα ↦ hB.cohenAt hα⟩

namespace IsNodeBook

theorem centredAt (hB : IsNodeBook S B) (hG : IsGeneric (B.poset B.index_top) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) : CentredAt hG hα := by
  obtain ⟨_, _, h⟩ := hB.centring hα _ (res_gen hG (B.index_lt hα))
  exact h.exists_map (ground_subset hG (B.index_lt hα) aleph1In_mem)

/-- The iteration has the properties which are used for the system of nodes. The numbering is the
indexing of the iteration. -/
theorem exists_isNodeModel (hB : IsNodeBook S B) (hCH : CHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ∃ I, IsNodeModel hG I S.d S.c ∧ ∀ b ∈ aleph1In M.carrier, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ S.e :=
  exists_isNodeModel_of_sorted hG hCH S.indexing S.e_mem S.blocks S.code hB.good
    (fun β hβ ↦ Sorted.sortedAt_of_centredAt hG hβ (hB.good β hβ) (hB.centredAt hG hβ))
    (fun _ hβ ↦ hB.cohen hβ)

end IsNodeBook

/-- **The last model of an iteration with the covering property has a system of nodes with
refinements.** -/
theorem IsNodeBook.refinedSplittingIn (hB : IsNodeBook S B) (hCH : CHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) (hcov : Covers S hG) :
    RefinedSplittingIn (M.extend _ hG).carrier := by
  obtain ⟨I, hM, hIe⟩ := hB.exists_isNodeModel hCH hG
  exact refinedSplittingIn_of_separates hG hM (hcov.separates hG hIe)

end TopologyByExample.Forcing.EfimovSpace
