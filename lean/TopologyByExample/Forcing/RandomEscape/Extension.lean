/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenEscape.Statement
public import TopologyByExample.Forcing.RandomEscape.Evaluation
public import TopologyByExample.Forcing.RandomEscape.Induction
import TopologyByExample.Forcing.RandomEscape.Gaps
import TopologyByExample.Forcing.RandomEscape.Invariance
import TopologyByExample.Forcing.RandomEscape.Meeting
import TopologyByExample.Forcing.RandomEscape.Reading

/-!
# Escape in the finite-support random extension

Choose the columns from the records alone. For a branch, restrict
attention to closure points of its support bound. At each such point
apply the invariant relation theorem to the offers padded with dummy
answers. A genuine offer in the filter excludes a dummy answer there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : CTM.{u}} {b : Book M} {I j a : ZFSet.{u}}

private theorem separated (hi : IsInjection
    (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
    (aleph2In M.carrier) j) (ha : a ∈ aleph1In M.carrier) :
    Separated (fun m i ↦ apply j (ZFSet.pair a (ZFSet.pair m i))) := by
  intro m hm n hn i hi' l hl he
  have he' := hi.apply_inj
    (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hm, hi'⟩⟩)
    (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hn, hl⟩⟩) he
  exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he').2).1

/-- The finite-support iteration of length ℵ₂ of single-real random forcing
gives escape for all finite positive tests in its extension. -/
theorem escape_extension (h : Bits b I) {G : Set ZFSet.{u}}
    (hg : IsGeneric (b.poset (ZFSet.mem_insert _ _)) G) :
    CohenEscape.EscapeIn (M.extend (b.poset (ZFSet.mem_insert _ _)) hg).carrier := by
  let P := b.poset (ZFSet.mem_insert _ _)
  have hccc := fsIter_hasCCC M b.book_mem b.func _ (ZFSet.mem_insert _ _)
  unfold CohenEscape.EscapeIn
  rw [ccc_aleph1In_eq M P hccc hg]
  intro R hR
  obtain ⟨F, hf, hfr⟩ := exists_reading M P hccc hg CohenEscape.records_mem hR
  obtain ⟨j, hj, hi, hcol⟩ := exists_uniform_columns b hf
  obtain ⟨g, hgm, hgap⟩ := gap_sequence M b.book_mem b.func b.enum b.stage b.good
    h.mem h.func h.spec hj hi hg
  refine ⟨g, hgm, ?_⟩
  intro X hx _
  obtain ⟨H, hh, hhx⟩ := exists_reading M P hccc hg aleph1In_mem hx
  obtain ⟨f, hfm, hff, hinv⟩ := hcol H hh
  refine ⟨f, subset_genericExtension P hg.one_mem hfm, hff, ?_⟩
  intro a ha hc ht N hn
  have havoid : ∀ i ∈ a, a ∉ apply f i := fun i hi hia ↦
    ZFSet.mem_irrefl a ((isOrdinal_aleph1In.mem ha).isTransitive _ (hc i hi) hia)
  obtain ⟨U, hu, he, hden⟩ := exists_answers P
    (trans (funsIn_mem CohenEscape.records_mem (cntSubsetsIn_mem P.P_mem)) hf)
    (trans (funsIn_mem aleph1In_mem (cntSubsetsIn_mem P.P_mem)) hh) ha
  have hp : Predense M.carrier b.order (aleph2In M.carrier) U := by
    intro m hm p hpp
    obtain ⟨k, hk, q, hq, hqr, hqp⟩ := hden m hm p hpp
    exact ⟨k, hk, q, hq, hqr, q, hq, hqp, P.le_refl q hq⟩
  have hhit := hits h (separated hi ha) (ZFSet.mem_insert _ _) U hu hp (by
    intro n hn i hi _ c hb hd m hm k hk p hpp q hl hpu
    exact (he m hm k hk q hl.symm.left).mpr (hinv a ha havoid n hn i hi c hb hd
      m hm k hk p q hl ((he m hm k hk p hpp).mp hpu)))
  obtain ⟨m, hm, hnm, k, hk, r, hr, hru, hz⟩ :=
    meets_hits b h.mem h.func h.spec hj hi ha hu hhit hg hn
  refine ⟨m, hm, hnm, k, hk, (offers_iff hg hfr hhx ha hm hk).mpr ⟨r, hr, ?_⟩,
    hgap a ha m hm k hk hz⟩
  obtain ⟨l, hl, ho⟩ := ht m hm
  obtain ⟨v, hv, hvo⟩ := (offers_iff hg hfr hhx ha hm hl).mp ho
  obtain ⟨q, hq, hqr, hqv⟩ := hg.directed hr hv
  exact ((he m hm k hk r (hg.subset hr)).mp hru).offer_of_compat hl hvo
    ⟨q, hg.subset hq, hqr, hqv⟩

end TopologyByExample.Forcing.RandomEscape
