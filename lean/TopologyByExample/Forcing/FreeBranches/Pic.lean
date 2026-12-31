/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Copies
public import TopologyByExample.Forcing.ProperIteration.DirectedMasters
import TopologyByExample.Forcing.ThinSets.Joint.Masters
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# The proper isomorphism condition for the labelling order

The master for a pair of models is the union of a directed family
meeting all dense sets of the first model, together with its image
in the second. An index is a set of hereditarily countable tags.
Thus any active index shared by the two unions is fixed by the
isomorphism, and the two orders on the branches agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows ProperIteration TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I θ K L h D E p q : ZFSet.{u}} {hI : I ∈ V}

local notation "HC" => heredCardLtIn V (aleph1In V)

private theorem mark_hc (hs : ∀ i ∈ I, i ⊆ HC) {v : ZFSet.{u}}
    (hv : v ∈ marks I (aleph1In V)) : v ∈ HC := by
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hv
  obtain ⟨i, hi, hai⟩ := ZFSet.mem_sUnion.mp ha
  exact pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
    (hs i hi hai) (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hb)

private theorem copy_unions (hs : ∀ i ∈ I, i ⊆ HC) (H : IsoPair V θ K L h)
    (hD : Systems hI D) (hK : D ⊆ K) (hE : Systems hI E)
    (he : ∀ t, t ∈ E ↔ ∃ r ∈ D, apply h r = t) :
    Copies I (ZFSet.sUnion D) (ZFSet.sUnion E) ∧ Copies I (ZFSet.sUnion E) (ZFSet.sUnion D) := by
  have sub {i v} (hv : ZFSet.pair i v ∈ ZFSet.sUnion D) : i ∈ K := by
    obtain ⟨r, hr, ha⟩ := ZFSet.mem_sUnion.mp hv
    exact (H.model₁.unpair (H.model₁.countable_subset (hK hr)
      (mem_prep.mp (hD.sub hr)).2.2.1 ha)).1
  have move {j v} : ZFSet.pair j v ∈ ZFSet.sUnion E ↔
      ∃ i ∈ K, apply h i = j ∧ ZFSet.pair i v ∈ ZFSet.sUnion D := by
    constructor
    · intro hv
      obtain ⟨t, ht, ha⟩ := ZFSet.mem_sUnion.mp hv
      obtain ⟨r, hr, rfl⟩ := (he _).mp ht
      obtain ⟨-, hrsub, hc, -⟩ := mem_prep.mp (hD.sub hr)
      obtain ⟨a, hz, hpair⟩ := (H.mem_image (hK hr) hc).mp ha
      obtain ⟨i, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp (hrsub hz)).1
      obtain ⟨hi, hw'⟩ := H.model₁.unpair (H.model₁.countable_subset (hK hr) hc hz)
      rw [H.map_pair hi hw', H.fix hw' (mark_hc hs hw)] at hpair
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨i, hi, rfl, ZFSet.mem_sUnion.mpr ⟨r, hr, hz⟩⟩
    rintro ⟨i, hi, rfl, hv⟩
    have hc := mark_hc hs (pair_mem_records.mp (hD.records_sub hv)).2.1
    obtain ⟨r, hr, ha⟩ := ZFSet.mem_sUnion.mp hv
    have ht := (mem_prep.mp (hD.sub hr)).2.2.1
    have hk := (H.model₁.unpair (H.model₁.countable_subset (hK hr) ht ha)).2
    exact ZFSet.mem_sUnion.mpr ⟨_, (he _).mpr ⟨r, hr, rfl⟩, (H.mem_image (hK hr) ht).mpr
      ⟨_, ha, by rw [H.map_pair hi hk, H.fix hk hc]⟩⟩
  have list (i) (hi : i ∈ K) (v) :
      ZFSet.pair i v ∈ ZFSet.sUnion D ↔ ZFSet.pair (apply h i) v ∈ ZFSet.sUnion E := by
    rw [move]
    exact ⟨fun hv ↦ ⟨i, hi, rfl, hv⟩, fun ⟨j, hj, hji, hv⟩ ↦ H.inj hj hi hji ▸ hv⟩
  constructor
  · rintro i hi ⟨a, ha, rfl⟩
    have hv := ((parts (hD.records_sub ha)).2.2.2 ▸ ha :
      ZFSet.pair (fst a) (snd a) ∈ ZFSet.sUnion D)
    have hk := sub hv
    have hj := (pair_mem_records.mp (hE.records_sub ((list _ hk _).mp hv))).1
    refine ⟨_, hj, ?_, list _ hk⟩
    rintro ⟨b, hb, he⟩
    have hw := ((parts (hE.records_sub hb)).2.2.2 ▸ hb :
      ZFSet.pair (fst b) (snd b) ∈ ZFSet.sUnion E)
    rw [he] at hw
    obtain ⟨j, hjK, hji, hbj⟩ := move.mp hw
    have hjI := (pair_mem_records.mp (hD.records_sub hbj)).1
    have hj' := ThinSets.IdealFamily.index_eq H hjK (hji.symm ▸ hk) (hs _ hjI)
      (hji.symm ▸ hs _ hi)
    exact (congrArg (apply h) (hj'.trans hji).symm).trans hji
  rintro j hj ⟨b, hb, rfl⟩
  have hw := ((parts (hE.records_sub hb)).2.2.2 ▸ hb :
    ZFSet.pair (fst b) (snd b) ∈ ZFSet.sUnion E)
  obtain ⟨i, hk, hi, hv⟩ := move.mp hw
  have hi' := (pair_mem_records.mp (hD.records_sub hv)).1
  refine ⟨_, hi', ?_, fun v ↦ by rw [← hi]; exact (list _ hk v).symm⟩
  rintro ⟨a, ha, he⟩
  have ht := ((parts (hD.records_sub ha)).2.2.2 ▸ ha :
    ZFSet.pair (fst a) (snd a) ∈ ZFSet.sUnion D)
  rw [he] at ht
  exact (ThinSets.IdealFamily.index_eq H hk (hi.symm ▸ sub ht) (hs _ hi')
    (hi.symm ▸ hs _ hj)).trans hi

/-- For indices consisting of hereditarily countable tags, the preparation
satisfies the proper isomorphism condition. -/
theorem pic (hI : I ∈ V) (hs : ∀ i ∈ I, i ⊆ HC) : IsPicIn V (prep hI) := by
  apply HasPairedMasters.isPicIn
  apply HasPairedMasters.of_directed
  intro θ K L h H D hD hK hdm hc E hE hm hd he
  have hx : Systems hI D := ⟨hD.sub, hD.directed⟩
  have hy : Systems hI E := ⟨hE.sub, hE.directed⟩
  obtain ⟨h₁, h₂⟩ := copy_unions hs H hx hK hy he
  obtain ⟨hlx, hly⟩ := compatible_of_copies (hx.mem hdm hc) (hy.mem hm hd) h₂ h₁
  exact ⟨_, fun _ h ↦ hlx.trans (hx.le hdm hc h), fun _ h ↦ hly.trans (hy.le hm hd h)⟩

end TopologyByExample.Forcing.FreeBranches
