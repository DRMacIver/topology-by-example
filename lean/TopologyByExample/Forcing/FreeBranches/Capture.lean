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
Meet these requests simultaneously for all records of a single
condition in the filter. Above that condition's labels, a record
from the chain has to copy its earlier labels from one old branch.
The witness against this branch gives a contradiction.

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

/-- A positive decision of a label missing at the index of a record. -/
private def Miss (E p a : ZFSet.{u}) : Prop :=
  a ∈ p ∧ ∃ b ∈ p, ZFSet.pair p (snd (snd b)) ∈ E ∧ ZFSet.pair (fst a) (snd b) ∉ p

private theorem closed_misses (hg : IsGeneric (prep hI) G) (hp : p ∈ G) (hE : E ∈ V)
    (hm : ∀ p q z, (prep hI).Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E)
    (hw : ∀ q ∈ G, ∀ a ∈ q, ∃ r, (prep hI).Le r q ∧ Miss E r a) :
    ∃ q ∈ G, (prep hI).Le q p ∧ ∀ a ∈ q, Miss E q a := by
  have hf : Definable2 V (Miss E) := by
    unfold Miss
    zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
      first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h
  have hstep ⦃q r a⦄ (h : (prep hI).Le r q) (ha : Miss E q a) : Miss E r a := by
    obtain ⟨ha, b, hb, he, hn⟩ := ha
    have hi := (parts ((mem_prep.mp h.mem_right).2.1 ha)).1
    exact ⟨prep_sub h ha, b, prep_sub h hb, hm _ _ _ h he, fun hv ↦ hn
      ((prep_le.mp h).2.2.keep hi ⟨a, ha, rfl⟩ hv ⟨b, hb, .inr rfl⟩)⟩
  have hP := (prep hI).P_mem
  obtain ⟨t, ht, htp, hdec⟩ := hg.exists_decides hp (Q := fun t ↦
    ∃ a ∈ t, ¬ ∃ r ∈ (prep hI).P, (prep hI).Le r t ∧ Miss E r a)
    (by zfdef [definable_le (prep hI), hf])
  replace hdec := hdec.resolve_left fun ⟨a, ha, hn⟩ ↦ by
    obtain ⟨r, hr, h⟩ := hw t ht a ha
    exact hn ⟨r, hr.mem_left, hr, h⟩
  obtain ⟨q, hq, hmiss, hqt⟩ := hg.meets_definable_denseBelow ht
    (Q := fun q ↦ ∀ a ∈ q, Miss E q a) (by zfdef [hf]) fun x hx hxt ↦ by
      obtain ⟨q, hq, hh⟩ := refine_all hx hf hstep fun y hy a ha ↦ by
        by_contra hn
        exact hdec y hy.mem_left (hy.trans hxt) ⟨a, ha, fun ⟨r, _, h, hr⟩ ↦ hn ⟨r, h, hr⟩⟩
      exact ⟨q, hq.mem_left, hq, hh⟩
  exact ⟨q, hq, hqt.trans htp, hmiss⟩

variable {M : CTM.{u}} {hM : I ∈ M.carrier} {Y : ZFSet.{u}}

theorem trace_mem (hg : IsGeneric (prep hM) G) :
    trace hM G ∈ (M.extend (prep hM) hg).carrier :=
  sUnion_mem (genericSet_mem_genericExtension (prep hM) hg.toIsFilter)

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
  obtain ⟨E, hE, hm, he⟩ := exists_decisions M (prep hM) hg hY aleph1In_mem
  obtain ⟨a, ha, -, -⟩ := hu _ zero_mem_aleph1
  obtain ⟨p, hp, ha⟩ := (mem_trace hg).mp ha
  obtain ⟨q, hq, hqp, hmiss⟩ := closed_misses hg hp hE hm fun x hx b hb ↦ by
    have hi := (parts ((mem_prep.mp (hg.subset hx)).2.1 hb)).1
    have hx' : ¬ ∀ c ∈ trace hM G, snd (snd c) ∈ Y → ZFSet.pair (fst b) (snd c) ∈ trace hM G :=
      fun h ↦ hn ⟨_, hi, h⟩
    push Not at hx'
    obtain ⟨c, hc, hy, hnc⟩ := hx'
    obtain ⟨t, ht, htc⟩ := (he _ (hw hc)).mp hy
    obtain ⟨u, hu, hcu⟩ := (mem_trace hg).mp hc
    obtain ⟨r, hr, hrx, hrt⟩ := hg.directed hx ht
    obtain ⟨s, hs, hsr, hsu⟩ := hg.directed hr hu
    exact ⟨s, hsr.trans hrx, prep_sub (hsr.trans hrx) hb, c, prep_sub hsu hcu,
      hm _ _ _ (hsr.trans hrt) htc, fun h ↦ hnc ((mem_trace hg).mpr ⟨s, hs, h⟩)⟩
  obtain ⟨γ, hγ, hb⟩ := bound hr (hg.subset hq)
  obtain ⟨b, ht, hby, hγb⟩ := hu γ hγ
  have hs := H.extends_union ((mem_genericSet hg.subset).mpr hq)
  obtain ⟨i, -, -, hcopy⟩ := hs.2 _ (parts (H.records_sub ht)).1
  have move {c} (hcq : c ∈ q) (hce : ZFSet.pair q (snd (snd c)) ∈ E) :
      ZFSet.pair i (snd c) ∈ q := by
    have hct := hs.1 hcq
    have hcy := (he _ (hw hct)).mpr ⟨q, hq, hce⟩
    have hv := hc c hct hcy b ht hby (mem_aleph1In_trans (hw ht) (hb c hcq).1 hγb)
    simpa only [snd_pair] using hcopy _ hv fst_pair ⟨c, hcq, .inr (by rw [snd_pair])⟩
  obtain ⟨-, c, hcq, hce, -⟩ := hmiss _ (prep_sub hqp ha)
  obtain ⟨-, d, hd, hde, hnd⟩ := hmiss _ (move hcq hce)
  rw [fst_pair] at hnd
  exact hnd (move hd hde)

end TopologyByExample.Forcing.FreeBranches
