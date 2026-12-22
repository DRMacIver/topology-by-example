/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Order
public import TopologyByExample.Forcing.RandomEscape.Offers
public import TopologyByExample.Forcing.CohenEscape.Records
import TopologyByExample.Forcing.RandomEscape.Fixed
import TopologyByExample.Forcing.RandomEscape.Columns

/-!
# Invariance of answers under changes in a reserved column

Fix the columns using only the record witnesses. Given a branch, bound
the columns used by each bit. At an ordinal avoiding all the bounds for
earlier bits, a change at any position in its column fixes all the witnesses
relevant to an offer. Since the matching relation is symmetric and total,
the impossibility of any offer below a condition also passes to its matches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel

variable {M : CTM.{u}} {F H a m k p q : ZFSet.{u}}

private theorem answer_of_fixed (c : Change M) (ha : a ∈ aleph1In M.carrier)
    (hF : ∀ d ∈ CohenEscape.records M.carrier, ∀ r ∈ apply F d, c.Links r r)
    (hH : ∀ i ∈ a, ∀ r ∈ apply H i, c.Links r r)
    (hm : m ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) (hl : c.Links p q)
    (h : Answer (c.poset (ZFSet.mem_insert _ _)) F H a m k p) :
    Answer (c.poset (ZFSet.mem_insert _ _)) F H a m k q := by
  have pass {t x y} (ht : t ∈ ZFSet.omega) (hxy : c.Links x y)
      (ho : Offer (c.poset (ZFSet.mem_insert _ _)) F H a m t x) :
      Offer (c.poset (ZFSet.mem_insert _ _)) F H a m t y := by
    obtain ⟨s, hs, hsa, ⟨r, hr, hxr⟩, hbits⟩ := ho
    have hr' := hF _ (CohenEscape.record_mem ha hm ht hs) r hr
    refine ⟨s, hs, hsa, ⟨r, hr, c.le hxy hr' hxr⟩, fun i hi ↦ ?_⟩
    obtain ⟨u, hu, hxu⟩ := hbits i hi
    exact ⟨u, hu, c.le hxy (hH i (hsa hi) u hu) hxu⟩
  rcases h with h | ⟨he, hn⟩
  · exact .inl (pass hk hl h)
  refine .inr ⟨he, ?_⟩
  rintro ⟨t, ht, v, hv, hvq, ho⟩
  obtain ⟨u, hu, hvu⟩ := c.total (ZFSet.mem_insert _ _) v hv
  exact hn ⟨t, ht, u, hu, c.le hvu hl.symm hvq, pass ht hvu ho⟩

/-- Columns can be chosen before the branch. For each branch a single function
bounds all exceptions to invariance under changes in these columns. -/
theorem exists_uniform_columns (b : Book M)
    (hF : F ∈ funsIn M.carrier (CohenEscape.records M.carrier)
      (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)))) :
    ∃ j ∈ M.carrier, IsInjection
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph2In M.carrier) j ∧
    ∀ H ∈ funsIn M.carrier (aleph1In M.carrier)
      (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier))),
    ∃ f ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f ∧
    ∀ a ∈ aleph1In M.carrier, (∀ i ∈ a, a ∉ apply f i) →
    ∀ n ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, ∀ c : Change M, c.toBook = b →
      c.atStage = apply j (ZFSet.pair a (ZFSet.pair n l)) →
    ∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ p q, c.Links p q →
      Answer (b.poset (ZFSet.mem_insert _ _)) F H a m k p →
      Answer (b.poset (ZFSet.mem_insert _ _)) F H a m k q := by
  obtain ⟨j, hj, hi, hrecords⟩ := exists_fresh_columns b.e_mem b.enum
    CohenEscape.records_mem CohenEscape.records_small hF
  refine ⟨j, hj, hi, fun H hH ↦ ?_⟩
  obtain ⟨f, hf, hff, hbits⟩ := exists_column_bounds b.e_mem b.enum hj hi hH
  refine ⟨f, hf, hff, ?_⟩
  intro a ha havoid n hn l hl c hb hc m hm k hk p q hpq
  subst b
  refine answer_of_fixed c ha ?_ ?_ hm hk hpq
  · intro d hd r hr
    obtain ⟨Y, hy, hY, h⟩ := hrecords d hd
    exact c.fixes_support hy hY (hc.symm ▸ h a ha n hn l hl) hr
  intro i hi' r hr
  obtain ⟨Y, hy, hY, h⟩ := hbits i (isOrdinal_aleph1In.isTransitive _ ha hi')
  exact c.fixes_support hy hY (hc.symm ▸ h a ha (havoid i hi') n hn l hl) hr

/-- For a given pair of record and branch maps, choose columns and bounds
so that the answers are invariant at every ordinal avoiding the earlier bounds. -/
theorem exists_invariant_columns (b : Book M)
    (hF : F ∈ funsIn M.carrier (CohenEscape.records M.carrier)
      (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier))))
    (hH : H ∈ funsIn M.carrier (aleph1In M.carrier)
      (cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)))) :
    ∃ j ∈ M.carrier, IsInjection
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph2In M.carrier) j ∧
    ∃ f ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f ∧
    ∀ a ∈ aleph1In M.carrier, (∀ i ∈ a, a ∉ apply f i) →
    ∀ n ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, ∀ c : Change M, c.toBook = b →
      c.atStage = apply j (ZFSet.pair a (ZFSet.pair n l)) →
    ∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ p q, c.Links p q →
      Answer (b.poset (ZFSet.mem_insert _ _)) F H a m k p →
      Answer (b.poset (ZFSet.mem_insert _ _)) F H a m k q := by
  obtain ⟨j, hj, hi, h⟩ := exists_uniform_columns b hF
  exact ⟨j, hj, hi, h H hH⟩

end TopologyByExample.Forcing.RandomEscape
