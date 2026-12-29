/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Avoid
public import TopologyByExample.Forcing.RandomFree.Heavy
public import TopologyByExample.Forcing.RandomFree.Selection
public import TopologyByExample.Forcing.RandomSampling.Coins
import TopologyByExample.Forcing.Random.ChainCondition

/-!
# Good sets yield free sets

A good finite set admits a sequence of exactly its terms which is
acceptable for the relation name. If good sets exist for all sparse
arrays, the free or bounded principle therefore holds after adding
at least `ℵ₂` random reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel MeasureTheory

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {p E T : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- A good finite subset can be enumerated by an acceptable sequence. -/
theorem Thresholds.acceptable (h : Thresholds m p E T) (he : IsRelationName M P p E)
    {F : Finset ZFSet.{u}} (hw : ∀ x ∈ F, x ∈ W)
    {s : ZFSet.{u}} (hs : ∀ x, x ∈ s ↔ x ∈ F) (hg : Good M.carrier T s) :
    ∃ r, Acceptable m p E r ∧ ∀ x ∈ F, x ∈ ran r := by
  classical
  obtain ⟨r, hr, hrf⟩ := exists_finSeq_ran F hw
  refine ⟨r, acceptable_of_lt m he.mem_P hr fun β hb ↦ ?_, fun x hx ↦ (hrf x).mpr hx⟩
  have hβ := (hrf β).mp hb
  obtain ⟨f, hf⟩ := hg _ ((hs _).mpr hβ)
  let I := F.filter fun x ↦ x ∈ β
  have hi (x) (hx : x ∈ I) := (Finset.mem_filter.mp hx).1
  let S (x q : ZFSet.{u}) := ZFSet.pair q (ZFSet.pair x β) ∈ E
  have hS (x) : IsRegularSet P (S x) := he.regular _
  have hi' (x) (hx : x ∈ I) := hf x ((hs x).mpr (hi x hx)) (ZFSet.notMem_empty _)
  have hinj : Set.InjOn f (↑I : Set ZFSet.{u}) := fun x hx y hy ↦
    (hi' x hx).2.2.2 y ((hs y).mpr (hi y hy)) (ZFSet.notMem_empty _)
  obtain ⟨q, hqp, hperp, hμ⟩ := avoids m he.mem_P hS I f hinj fun x hx q hqp hq hμ ↦
    (hi' x hx).2.2.1 (mem_sectionIn.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hw _ (hi x hx),
      zfNat_mem_omega _⟩, (h β (hw _ hβ) x (hw _ (hi x hx)) (f x)).mpr
        ⟨(Finset.mem_filter.mp hx).2, q, hqp, hq, hμ⟩⟩)
  exact ⟨q, hqp, by linarith, fun x hx hxb ↦
    hperp _ (Finset.mem_filter.mpr ⟨(hrf _).mp hx, hxb⟩)⟩

/-- Sampling over a model with unbounded good sets gives the free or
bounded principle. -/
theorem freeOrBounded (ht : m.HasFreshThresholds) (hc : HasCCC M.carrier P)
    (hg : HasGoodSets M.carrier) {G} (hG : IsGeneric P G) :
    FreeOrBoundedIn (M.extend _ hG).carrier := by
  by_contra hn
  obtain ⟨p, hp, E, he, hno⟩ := exists_relationName hc hG hn
  have hw := aleph1In_mem (M := M.carrier)
  obtain ⟨ctx⟩ := ht.support (hG.subset hp) (prod_mem hw hw)
    (smallIn_prod hw hw (hasInjectionIn_refl hw) (hasInjectionIn_refl hw)) he.mem
  obtain ⟨T, htm, hts, h⟩ := exists_thresholds m he
  obtain ⟨X, hx, hxs, hxu, hgood⟩ := hg T (h.sparse htm he hc ctx hno) hts
  obtain ⟨H, hH, hpH, Y, hy, hys, hyu, hfree⟩ :=
    he.exists_free_of_unbounded m hc hx hxs hxu fun F hf ↦ by
      have hfw (x) (ha : x ∈ F) := hxs (hf x ha)
      obtain ⟨s, hsm, hs⟩ := exists_mem_finSubsetsIn hw F.finite_toSet hfw
      exact h.acceptable he hfw hs (hgood s hsm fun x ha ↦ hf x ((hs x).mp ha))
  have hω := ccc_aleph1In_eq M P hc hH
  exact (hno H hH hpH Y hy hys (not_isCountableIn_of_isCofinalAleph1In hy
    (hω.symm ▸ hys) hyu)).1 hfree

/-- Over a model with unbounded good sets, adding at least `ℵ₂` random
reals gives the free or bounded principle. -/
theorem random_freeOrBounded {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hw : ZFSet.omega ⊆ κ)
    (hu : ¬ SmallIn M.carrier κ) (hg : HasGoodSets M.carrier)
    {G} (hG : IsGeneric (randomPoset M.carrier κ hκ hw) G) :
    FreeOrBoundedIn (M.extend _ hG).carrier :=
  freeOrBounded (randomPoset_hasFreshThresholds hκ hw hu) (randomPoset_hasCCC hκ hw) hg hG

end TopologyByExample.Forcing.RandomFree
