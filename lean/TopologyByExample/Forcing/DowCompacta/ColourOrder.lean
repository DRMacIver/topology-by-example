/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Prefixes
public import TopologyByExample.Forcing.DowCompacta.Blocks
public import TopologyByExample.Forcing.Poset.Inclusion
public import TopologyByExample.Forcing.Poset.Generic
import TopologyByExample.Forcing.Model.Naturals

/-!
# The finite approximation order for rectangles

A condition assigns colours to finitely many nonincidences. Each colour
is a rectangle in the complement of the relation, and pairs may receive
several colours. The absence of a uniqueness requirement makes union a
common extension whenever no cross incidence occurs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

/-- All triples to which the colour condition can apply. -/
def triples (d : ZFSet.{u}) := ZFSet.prod (ZFSet.prod d d) ZFSet.omega

/-- The finite sets of triples which do not create a cross incidence. -/
def colourConditions (f d H : ZFSet.{u}) := ZFSet.sep (Safe d H) f

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d H p q : ZFSet.{u}}

theorem triples_mem (hd : d ∈ V) : triples d ∈ V := prod_mem (prod_mem hd hd) omega_mem

theorem mark_mem {x y n : ZFSet.{u}} (hx : x ∈ d) (hy : y ∈ d) (hn : n ∈ ZFSet.omega) :
    mark x y n ∈ triples d :=
  ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, hn⟩

theorem mark_eq {x y n a b m : ZFSet.{u}} :
    mark x y n = mark a b m ↔ (x = a ∧ y = b) ∧ n = m := by
  simp only [mark, ZFSet.pair_inj]

/-- Force the nonincidence relation to be the union of countably many rectangles. -/
def colourOrder (hd : d ∈ V) (hH : H ∈ V) : ForcingPoset V :=
  .ofExtension (A := colourConditions (finSubsetsIn V (triples d)) d H)
    (sep_mem_of_definable (by unfold Safe mark; zfdef) (finSubsetsIn_mem (triples_mem hd)))
    (ZFSet.mem_sep.mpr ⟨empty_mem_finSubsetsIn (triples_mem hd), fun _ _ _ _ _ _ _ _ _ _ h ↦
      (ZFSet.notMem_empty _ h).elim⟩)

variable (hd : d ∈ V) (hH : H ∈ V)

theorem mem_colour :
    p ∈ (colourOrder hd hH).P ↔ p ∈ finSubsetsIn V (triples d) ∧ Safe d H p := ZFSet.mem_sep

theorem colour_le :
    (colourOrder hd hH).Le p q ↔ p ∈ (colourOrder hd hH).P ∧ q ∈ (colourOrder hd hH).P ∧ q ⊆ p :=
  ForcingPoset.ofExtension_le

/-- Every uncovered pair can receive a colour unused by the condition. -/
theorem colour_extend (hp : p ∈ (colourOrder hd hH).P) {x y : ZFSet.{u}}
    (hx : x ∈ d) (hy : y ∈ d) (hne : ZFSet.pair y x ∉ H) :
    ∃ n ∈ ZFSet.omega, insert (mark x y n) p ∈ (colourOrder hd hH).P := by
  obtain ⟨hf, hs⟩ := (mem_colour hd hH).mp hp
  obtain ⟨hu, hfin⟩ := (mem_finSubsetsIn_iff (triples_mem hd)).mp hf
  obtain ⟨n, hn, hfresh⟩ := exists_omega_bound_finite (hfin.image pairSnd) (by
    rintro _ ⟨t, ht, rfl⟩
    obtain ⟨a, -, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hu ht)
    rwa [pairSnd_pair])
  have fresh (a b : ZFSet.{u}) : mark a b n ∉ p := fun h ↦
    ZFSet.mem_irrefl _ (hfresh n ⟨_, h, pairSnd_pair _ _⟩)
  refine ⟨n, hn, (mem_colour hd hH).mpr
    ⟨insert_mem_finSubsetsIn (triples_mem hd) (mark_mem hx hy hn) hf, ?_⟩⟩
  intro a ha b hb i hi j hj m hm hu hv
  rcases ZFSet.mem_insert_iff.mp hu with he | hu
  · obtain ⟨⟨rfl, rfl⟩, rfl⟩ := mark_eq.mp he
    rcases ZFSet.mem_insert_iff.mp hv with he | hv
    · obtain ⟨⟨rfl, rfl⟩, -⟩ := mark_eq.mp he
      exact hne
    exact (fresh _ _ hv).elim
  rcases ZFSet.mem_insert_iff.mp hv with he | hv
  · exact (fresh a b ((mark_eq.mp he).2 ▸ hu)).elim
  exact hs a ha b hb i hi j hj m hm hu hv

/-- Any set containing exactly the triples seen in the generic is a specialisation. -/
theorem generic_special {G : Set ZFSet.{u}} (hG : IsGeneric (colourOrder hd hH) G)
    {c : ZFSet.{u}} (hc : ∀ t, t ∈ c ↔ ∃ p ∈ G, t ∈ p) : Special d H c := by
  constructor
  · intro x hx y hy a ha b hb n hn hm ht
    obtain ⟨p, hp, hpm⟩ := (hc _).mp hm
    obtain ⟨q, hq, hqt⟩ := (hc _).mp ht
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact ((mem_colour hd hH).mp (hG.subset hr)).2 _ hx _ hy _ ha _ hb _ hn
      (((colour_le hd hH).mp hrp).2.2 hpm) (((colour_le hd hH).mp hrq).2.2 hqt)
  intro x hx y hy h
  have hxV := trans hd hx
  have hyV := trans hd hy
  obtain ⟨p, hp, n, hn, hm⟩ := hG.meets_of_refinements
    (F := fun p ↦ ∃ n ∈ ZFSet.omega, mark x y n ∈ p) (by unfold mark; zfdef) (by
      intro q hq
      obtain ⟨n, hn, he⟩ := colour_extend hd hH (hG.subset hq) hx hy h
      exact ⟨_, he, (colour_le hd hH).mpr ⟨he, hG.subset hq, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩,
        n, hn, ZFSet.mem_insert _ _⟩)
  exact ⟨n, hn, (hc _).mpr ⟨p, hp, hm⟩⟩

end TopologyByExample.Forcing.DowCompacta
