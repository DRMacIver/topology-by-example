/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.SeparableBound
public import TopologyByExample.Forcing.Internal.CompactSequential

/-!
# Testing A and B on closures of countable sets

Countable tightness puts each closure witness in a separable closed
subspace. For B use the closure of the range of the sequence. The same
bound on separable Hausdorff spaces works for both reductions in ZF.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N] {S : Space M}

/-- Countable tightness passes to arbitrary subspaces. -/
theorem CountablyTight.subspace (ht : CountablyTight M S.carrier S.opens) (Y : S.Part) :
    CountablyTight M Y.val Y.traces := by
  intro A ha x hx h
  obtain ⟨hm, hs⟩ := (mem_powersetIn Y.mem).mp ha
  have ha' := (mem_powersetIn S.carrier_mem).mpr ⟨hm, fun _ h ↦ Y.subset (hs h)⟩
  obtain ⟨D, hd, hc, hadd⟩ := ht A ha' x (Y.subset hx) ((Y.adherent_iff hs hx).mp h)
  have hd' := ((mem_powersetIn hm).mp hd).2
  exact ⟨D, hd, hc, (Y.adherent_iff (fun _ h ↦ hs (hd' h)) hx).mpr hadd⟩

namespace Space

theorem Part.isClosed_iff_closure_subset (A : S.Part) : A.IsClosed ↔ A.closure ⊆ A := by
  refine ⟨fun h ↦ Part.closure_minimal (fun _ hi ↦ hi) h, fun h ↦ ?_⟩
  have e : A.closure = A := Part.ext fun _ ↦ ⟨fun hi ↦ h hi, fun hi ↦ A.subset_closure hi⟩
  exact e ▸ A.isClosed_closure

/-- Sequentiality can be tested on separable closed subspaces when the space
has countable tightness. No family of countable witnesses is chosen. -/
theorem sequential_of_closures (ht : CountablyTight M S.carrier S.opens)
    (h : ∀ D : S.Part, D.Countable → Sequential M D.closure.val D.closure.traces) :
    Sequential M S.carrier S.opens := by
  intro A ha hseq
  let E := S.part ha
  change E.IsClosed
  refine E.isClosed_iff_closure_subset.mpr fun x hx ↦ ?_
  obtain ⟨hx, hax⟩ := E.mem_closure_val.mp hx
  obtain ⟨D, hd, hc, hdx⟩ := ht _ ha _ hx hax
  obtain ⟨hm, hs⟩ := (mem_powersetIn E.mem).mp hd
  let B : S.Part := ⟨D, hm, fun _ hy ↦ E.subset (hs hy)⟩
  let Y := B.closure
  have hxY : x ∈ Y.val := B.mem_closure_val.mpr ⟨hx, hdx⟩
  have he : A ∩ Y.val ∈ powersetIn M Y.val :=
    (mem_powersetIn Y.mem).mpr ⟨inter_mem E.mem Y.mem, fun _ ha ↦ (ZFSet.mem_inter.mp ha).2⟩
  have hcl : Y.val \ (A ∩ Y.val) ∈ Y.traces := by
    refine h B hc _ he fun f hf y hy hfy ↦ ?_
    have hm' := inter_mem E.mem Y.mem
    obtain ⟨hfm, hu⟩ := (mem_funsIn omega_mem hm').mp hf
    have hf' : f ∈ funsIn M ZFSet.omega A := (mem_funsIn omega_mem E.mem).mpr
      ⟨hfm, isFunc_mono hu (fun _ ha ↦ (ZFSet.mem_inter.mp ha).1)⟩
    exact ZFSet.mem_inter.mpr ⟨hseq f hf' _ (Y.subset hy) (Y.converges_of_subspace hy hfy), hy⟩
  by_contra hn
  have had := (Y.adherent_iff B.subset_closure hxY).mpr hdx
  obtain ⟨y, hy, hy'⟩ := had _ hcl (ZFSet.mem_sdiff.mpr
    ⟨hxY, fun h ↦ hn (ZFSet.mem_inter.mp h).1⟩)
  exact (ZFSet.mem_sdiff.mp hy').2 (ZFSet.mem_inter.mpr ⟨hs hy, B.subset_closure hy⟩)

end Space

/-- Bounded tests suffice for every separable Hausdorff space. -/
theorem SpaceLaw.on_separable {P : ZFProperty.{u}} (L : SpaceLaw P)
    (hp : L.Tests M (sepBound M)) (Y : Space M)
    (hh : Hausdorff Y.carrier Y.opens) (hs : Separable M Y.carrier Y.opens) :
    L.test M Y.carrier Y.opens :=
  hp _ Y.carrier_mem _ Y.opens_mem Y.topology
    (hs.bound hh Y.carrier_mem Y.opens_mem Y.topology)

variable {e : Agreement M N}

theorem A.of_tests (hp : A.law.Tests M (sepBound M)) : A M := by
  refine ForSpaces.iff_forall.mpr fun S hc hh ht ↦ ?_
  refine Space.sequential_of_closures ht fun D hd ↦ ?_
  have h₂ := hh.subspace D.closure
  exact A.law.on_separable hp D.closure.subspace h₂ (D.separable_closure hd)
    (hc.closed_subspace D.isClosed_closure) h₂ (ht.subspace D.closure)

theorem B.of_tests (hp : B.law.Tests M (sepBound M)) : B M := by
  refine ForSpaces.iff_forall.mpr fun S hc hh hn ↦ ?_
  refine Space.seqCompact_of_closures fun D hd ↦ ?_
  have h₂ := hh.subspace D.closure
  exact B.law.on_separable hp D.closure.subspace h₂ (D.separable_closure hd)
    (hc.closed_subspace D.isClosed_closure) h₂ (hn.subspace D.closure)

theorem A.agrees (h : e.Protects (sepBound M)) : A N ↔ A M :=
  A.law.compare h (sepBound_eq h) A.of_tests A.of_tests

theorem B.agrees (h : e.Protects (sepBound M)) : B N ↔ B M :=
  B.law.compare h (sepBound_eq h) B.of_tests B.of_tests

end TopologyByExample.Forcing.Internal
