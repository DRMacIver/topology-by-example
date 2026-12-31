/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.BlockOrder
public import TopologyByExample.Forcing.DowCompacta.ColourOrder
public import TopologyByExample.Forcing.Cardinals.SmallSets

/-!
# Ground codes for the two finite approximation orders

Every possible colour condition or block condition at stage d has
a code in the ground model. Empty labels represent the top condition
after invalid entries are discarded. The sets used here do not involve
the new relation or the set of centres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U] {a b d L : ZFSet.{u}}

/-- Potential blocks have a centre and a finite set of indices. -/
def pieces (V : Set ZFSet.{u}) [TransitiveModel V] (d : ZFSet.{u}) :=
  ZFSet.prod d (finSubsetsIn V d)

/-- The two types of conditions before testing validity. -/
def codes (V : Set ZFSet.{u}) [TransitiveModel V] (d : ZFSet.{u}) :=
  ZFSet.prod (finSubsetsIn V (pieces V d)) (finSubsetsIn V (tags d)) ∪
    finSubsetsIn V (triples d)

/-- A labelling which lists every potential condition and sends label zero to zero. -/
def Lists (W X e : ZFSet.{u}) : Prop :=
  apply e ∅ = ∅ ∧ ∀ p ∈ X, ∃ i ∈ W, apply e i = p

theorem pieces_mem (hd : d ∈ V) : pieces V d ∈ V := prod_mem hd (finSubsetsIn_mem hd)

theorem codes_mem (hd : d ∈ V) : codes V d ∈ V :=
  union_mem (prod_mem (finSubsetsIn_mem (pieces_mem hd)) (finSubsetsIn_mem (tags_mem hd)))
    (finSubsetsIn_mem (triples_mem hd))

theorem codes_eq (hs : V ⊆ U) (hd : d ∈ V) : codes U d = codes V d := by
  have hp : pieces U d = pieces V d := by rw [pieces, finSubsetsIn_eq_of_subset hs hd, pieces]
  rw [codes, hp, finSubsetsIn_eq_of_subset hs (pieces_mem hd),
    finSubsetsIn_eq_of_subset hs (tags_mem hd), finSubsetsIn_eq_of_subset hs (triples_mem hd)]
  rfl

theorem codes_zero (hd : d ∈ V) : ∅ ∈ codes V d :=
  ZFSet.mem_union.mpr (.inr (empty_mem_finSubsetsIn (triples_mem hd)))

private theorem small_fin (ha : a ∈ V) (hs : SmallIn V a) : SmallIn V (finSubsetsIn V a) :=
  hasInjectionIn_finSubsetsIn ha aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hs

theorem codes_small (hd : d ∈ V) (hs : SmallIn V d) : SmallIn V (codes V d) := by
  have hw := smallIn_of_isCountableIn (omega_mem (M := V)) isCountableIn_omega
  have hp : SmallIn V (pieces V d) := smallIn_prod hd (finSubsetsIn_mem hd) hs (small_fin hd hs)
  have ht : SmallIn V (tags d) := smallIn_prod omega_mem hd hw hs
  have hc : SmallIn V (triples d) :=
    smallIn_prod (prod_mem hd hd) omega_mem (smallIn_prod hd hd hs hs) hw
  have hb := finSubsetsIn_mem (pieces_mem hd)
  have hf := finSubsetsIn_mem (tags_mem hd)
  exact hasInjectionIn_union_aleph1 (prod_mem hb hf) (finSubsetsIn_mem (triples_mem hd))
    (smallIn_prod hb hf (small_fin (pieces_mem hd) hp) (small_fin (tags_mem hd) ht))
    (small_fin (triples_mem hd) hc)

theorem fin_mono (ha : a ∈ V) (hb : b ∈ V) (hs : a ⊆ b) :
    finSubsetsIn V a ⊆ finSubsetsIn V b := fun _ h ↦
  mem_finSubsetsIn_of_finite hb (finite_of_mem_finSubsetsIn ha h)
    ((subset_of_mem_finSubsetsIn ha h).trans hs)

private theorem prod_mono {a' b' : ZFSet.{u}} (ha : a ⊆ a') (hb : b ⊆ b') :
    ZFSet.prod a b ⊆ ZFSet.prod a' b' := by
  intro t ht
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ht
  exact ZFSet.pair_mem_prod.mpr ⟨ha hx, hb hy⟩

theorem codes_mono (hd : d ∈ V) (hL : L ∈ V) (hs : d ⊆ L) : codes V d ⊆ codes V L := by
  have hb := fin_mono (pieces_mem hd) (pieces_mem hL) (prod_mono hs (fin_mono hd hL hs))
  have ht := fin_mono (tags_mem hd) (tags_mem hL) (prod_mono (fun _ h ↦ h) hs)
  have hc := fin_mono (triples_mem hd) (triples_mem hL) (prod_mono (prod_mono hs hs) (fun _ h ↦ h))
  intro p hp
  exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hp).imp (prod_mono hb ht ·) (hc ·))

theorem block_codes (hd : d ∈ V) {H D : ZFSet.{u}} (hH : H ∈ V) (hD : D ∈ V) (hs : D ⊆ d) :
    (blockOrder hd hH hD).P ⊆ codes V d := by
  have hm : blocks (finSubsetsIn V d) H D ⊆ pieces V d :=
    ZFSet.sep_subset.trans (prod_mono hs (fun _ h ↦ h))
  have hf := fin_mono (blocks_mem (finSubsetsIn_mem hd) hH hD) (pieces_mem hd) hm
  exact fun _ h ↦ ZFSet.mem_union.mpr (.inl (prod_mono hf (fun _ h ↦ h) h))

theorem colour_codes (hd : d ∈ V) {H : ZFSet.{u}} (hH : H ∈ V) :
    (colourOrder hd hH).P ⊆ codes V d :=
  fun _ h ↦ ZFSet.mem_union.mpr (.inr ((mem_colour hd hH).mp h).1)

theorem probe_code (hd : d ∈ V) {t : ZFSet.{u}} (ht : t ∈ d) : probe t ∈ codes V d :=
  block_codes hd (empty_mem V) (empty_mem V) (ZFSet.empty_subset _)
    (probe_mem hd (empty_mem V) (empty_mem V) ht)

end TopologyByExample.Forcing.DowCompacta
