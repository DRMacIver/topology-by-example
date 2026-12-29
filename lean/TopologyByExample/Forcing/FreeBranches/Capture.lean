/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Fusion
public import TopologyByExample.Forcing.FreeBranches.Extend

/-!
# Capturing unbounded chains of labels

Suppose no one index carries all labels of a chain. For each index
used by a condition there is an extension witnessing its failure.
For each index prescribe a cut beyond which such a witness is
already available. Close a condition under these requests. Above that
condition's labels, a record from the chain copies the earlier marks
from one old branch, including the witness against this branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I p a E : ZFSet.{u}}
  {hI : I ∈ V} {G : Set ZFSet.{u}}

/-- All the labelled records added by the filter. -/
@[expose] def trace (hI : I ∈ V) (G : Set ZFSet.{u}) := ZFSet.sUnion (genericSet (prep hI) G)

theorem systems_generic (hg : IsGeneric (prep hI) G) : Systems hI (genericSet (prep hI) G) := by
  have he := @mem_genericSet _ _ _ _ hg.subset
  refine ⟨fun _ h ↦ hg.subset (he.mp h), fun _ hx _ hy ↦ ?_⟩
  obtain ⟨r, hr, h₁, h₂⟩ := hg.directed (he.mp hx) (he.mp hy)
  exact ⟨_, he.mpr hr, h₁, h₂⟩

theorem mem_trace (hg : IsGeneric (prep hI) G) :
    a ∈ trace hI G ↔ ∃ p ∈ G, a ∈ p := by
  simp only [trace, ZFSet.mem_sUnion, mem_genericSet hg.subset]

/-- Satisfy a monotone request on every record of a condition in the filter.
It suffices that the requests can be met individually below its members. -/
theorem refine_in_filter (hg : IsGeneric (prep hI) G) (hp : p ∈ G)
    {D : ZFSet.{u} → ZFSet.{u} → Prop}
    (hf : Definable2 V D)
    (hstep : ∀ ⦃q r a⦄, (prep hI).Le r q → D q a → D r a)
    (hw : ∀ q ∈ G, ∀ a ∈ q, ∃ r, (prep hI).Le r q ∧ D r a) :
    ∃ q ∈ G, (prep hI).Le q p ∧ ∀ a ∈ q, D q a := by
  have hP := (prep hI).P_mem
  obtain ⟨t, ht, htp, hdec⟩ := hg.exists_decides hp (Q := fun t ↦
    ∃ a ∈ t, ¬ ∃ r ∈ (prep hI).P, (prep hI).Le r t ∧ D r a)
    (by zfdef [definable_le (prep hI), hf])
  replace hdec := hdec.resolve_left fun ⟨a, ha, hn⟩ ↦ by
    obtain ⟨r, hr, h⟩ := hw t ht a ha
    exact hn ⟨r, hr.mem_left, hr, h⟩
  obtain ⟨q, hq, hmiss, hqt⟩ := hg.meets_definable_denseBelow ht
    (Q := fun q ↦ ∀ a ∈ q, D q a) (by zfdef [hf]) fun x hx hxt ↦ by
      obtain ⟨q, hq, hh⟩ := refine_all hx hf hstep fun y hy a ha ↦ by
        by_contra hn
        exact hdec y hy.mem_left (hy.trans hxt) ⟨a, ha, fun ⟨r, _, h, hr⟩ ↦ hn ⟨r, h, hr⟩⟩
      exact ⟨q, hq.mem_left, hq, hh⟩
  exact ⟨q, hq, hqt.trans htp, hmiss⟩

variable {M : CTM.{u}} {hM : I ∈ M.carrier} {Y : ZFSet.{u}}

theorem trace_mem (hg : IsGeneric (prep hM) G) :
    trace hM G ∈ (M.extend (prep hM) hg).carrier :=
  sUnion_mem (genericSet_mem_genericExtension (prep hM) hg.toIsFilter)

/-- A branch can be found which carries all marks of the chain up to
a prescribed bound depending on that branch. The set of acceptable cuts
belongs to the extension by the preparation. The chain need not. -/
theorem capture_below (hg : IsGeneric (prep hM) G) (hr : Ranked I (aleph1In M.carrier))
    {D : ZFSet.{u}} (hD : D ∈ (M.extend _ hg).carrier)
    (hd : ∀ i ∈ I, ∃ γ ∈ aleph1In M.carrier, ∀ δ ∈ aleph1In M.carrier, γ ∈ δ →
      ZFSet.pair i δ ∈ D)
    (hu : ∀ γ ∈ aleph1In M.carrier, ∃ a ∈ trace hM G, snd (snd a) ∈ Y ∧ γ ∈ snd (snd a))
    (hc : ∀ a ∈ trace hM G, snd (snd a) ∈ Y → ∀ b ∈ trace hM G, snd (snd b) ∈ Y →
      snd (snd a) ∈ snd (snd b) → ZFSet.pair (fst b) (snd a) ∈ trace hM G) :
    ∃ i ∈ I, ∃ δ ∈ aleph1In M.carrier, ZFSet.pair i δ ∈ D ∧
      ∀ a ∈ trace hM G, snd (snd a) ∈ Y → snd (snd a) ∈ δ → ZFSet.pair i (snd a) ∈ trace hM G := by
  have H := systems_generic hg
  have hw {a} (ha : a ∈ trace hM G) : snd (snd a) ∈ aleph1In M.carrier :=
    (mark_parts (parts (H.records_sub ha)).2.1).2.1
  obtain ⟨E, hE, hm, he⟩ := exists_decisions M (prep hM) hg hD (prod_mem hM aleph1In_mem)
  let A (q a : ZFSet.{u}) :=
    ∃ c ∈ q, ZFSet.pair q (ZFSet.pair (fst a) (snd (snd c))) ∈ E
  have hf : Definable2 M.carrier A := by
    unfold A
    zfdef [definable_fst (V := M.carrier), definable_snd (V := M.carrier)] <;>
      first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h
  obtain ⟨a, ha, hay, -⟩ := hu _ zero_mem_aleph1
  obtain ⟨p, hp, hap⟩ := (mem_trace hg).mp ha
  obtain ⟨q, hq, hqp, hcut⟩ := refine_in_filter hg hp hf
    (fun _ _ _ h ⟨c, hc, h'⟩ ↦ ⟨c, prep_sub h hc, hm _ _ _ h h'⟩)
    fun x hx b hb ↦ by
      have hi := (parts ((mem_prep.mp (hg.subset hx)).2.1 hb)).1
      obtain ⟨γ, hγ, h⟩ := hd _ hi
      obtain ⟨c, hc, -, hl⟩ := hu γ hγ
      obtain ⟨t, ht, ht'⟩ := (he _ (ZFSet.pair_mem_prod.mpr ⟨hi, hw hc⟩)).mp (h _ (hw hc) hl)
      obtain ⟨u, hu, hcu⟩ := (mem_trace hg).mp hc
      obtain ⟨r, hr, hrx, hrt⟩ := hg.directed hx ht
      obtain ⟨s, -, hsr, hsu⟩ := hg.directed hr hu
      exact ⟨s, hsr.trans hrx, c, prep_sub hsu hcu, hm _ _ _ (hsr.trans hrt) ht'⟩
  obtain ⟨γ, hγ, hb⟩ := bound hr (hg.subset hq)
  obtain ⟨b, ht, hby, hγb⟩ := hu γ hγ
  have hs := H.extends_union ((mem_genericSet hg.subset).mpr hq)
  obtain ⟨i, hi, -, hcopy⟩ := hs.2 _ (parts (H.records_sub ht)).1
  have move {c} (hct : c ∈ trace hM G) (hcy : snd (snd c) ∈ Y)
      (ho : Old q (snd (snd c))) (hl : snd (snd c) ∈ γ) : ZFSet.pair i (snd c) ∈ q := by
    have hv := hc c hct hcy b ht hby (mem_aleph1In_trans (hw ht) hl hγb)
    simpa only [snd_pair] using hcopy _ hv fst_pair (by rwa [snd_pair])
  have haq := prep_sub hqp hap
  obtain ⟨c, hcq, hce⟩ := hcut _ (move ha hay ⟨a, haq, .inr rfl⟩ (hb _ haq).1)
  rw [fst_pair] at hce
  have hwc := hw (hs.1 hcq)
  refine ⟨i, hi, _, hwc, (he _ (ZFSet.pair_mem_prod.mpr ⟨hi, hwc⟩)).mpr ⟨q, hq, hce⟩,
    fun d hdt hdy hl ↦ hs.1 (move hdt hdy ⟨c, hcq, .inl hl⟩ ?_)⟩
  exact mem_aleph1In_trans hγ hl (hb _ hcq).1

/-- A chain of records with unbounded labels lies on one branch. -/
theorem capture (hg : IsGeneric (prep hM) G) (hr : Ranked I (aleph1In M.carrier))
    (hY : Y ∈ (M.extend (prep hM) hg).carrier)
    (hu : ∀ γ ∈ aleph1In M.carrier, ∃ a ∈ trace hM G, snd (snd a) ∈ Y ∧ γ ∈ snd (snd a))
    (hc : ∀ a ∈ trace hM G, snd (snd a) ∈ Y → ∀ b ∈ trace hM G, snd (snd b) ∈ Y →
      snd (snd a) ∈ snd (snd b) → ZFSet.pair (fst b) (snd a) ∈ trace hM G) :
    ∃ i ∈ I, ∀ a ∈ trace hM G, snd (snd a) ∈ Y → ZFSet.pair i (snd a) ∈ trace hM G := by
  by_contra hn
  have H := systems_generic hg
  have hw {a} (ha : a ∈ trace hM G) : snd (snd a) ∈ aleph1In M.carrier :=
    (mark_parts (parts (H.records_sub ha)).2.1).2.1
  have sub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hw' := sub aleph1In_mem
  have hi := sub hM
  have ht := trace_mem hg
  let D := ZFSet.pairSep (fun i δ ↦ ∃ c ∈ trace hM G, snd (snd c) ∈ Y ∧ snd (snd c) ∈ δ ∧
    ZFSet.pair i (snd c) ∉ trace hM G) I (aleph1In M.carrier)
  have hd : D ∈ (M.extend _ hg).carrier := by
    refine pairSep_mem ?_ hi hw'
    zfdef [definable_snd (V := (M.extend _ hg).carrier)] <;> exact fun _ h ↦ snd_mem h
  suffices h : ∀ i ∈ I, ∃ γ ∈ aleph1In M.carrier, ∀ δ ∈ aleph1In M.carrier, γ ∈ δ →
      ZFSet.pair i δ ∈ D by
    obtain ⟨i, -, δ, -, he, hf⟩ := capture_below hg hr hd h hu hc
    obtain ⟨-, -, c, hc, hy, hl, hn⟩ := pair_mem_pairSep.mp he
    exact hn (hf c hc hy hl)
  intro i hi
  have h : ¬ ∀ c ∈ trace hM G, snd (snd c) ∈ Y → ZFSet.pair i (snd c) ∈ trace hM G :=
    fun h ↦ hn ⟨_, hi, h⟩
  push Not at h
  obtain ⟨c, hc, hy, hn⟩ := h
  exact ⟨_, hw hc, fun δ hδ hl ↦ pair_mem_pairSep.mpr ⟨hi, hδ, c, hc, hy, hl, hn⟩⟩

end TopologyByExample.Forcing.FreeBranches
