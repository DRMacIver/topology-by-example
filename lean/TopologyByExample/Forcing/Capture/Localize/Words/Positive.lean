/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Global.Eventual
public import TopologyByExample.Forcing.Capture.Localize.Words.Phrase
public import TopologyByExample.Forcing.Capture.Iteration.Projection.PositivePattern

/-!
# One list for a positive set of possibilities

Take a pattern preserving the positivity of a given test. On a
partial pattern reading the projection of that test, each tuple
admitting a witness still admits one below any matching condition.
In particular we can use the condition which ensures localization
of the word at this tuple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureEvents CaptureRank CaptureLists CaptureStart
open CaptureIteration CaptureIteration.Plan CapturePatterns CaptureProjection
open PartitionForcing
open Capture.Trace (Alphabet Budget)

variable {M : CTM.{u}} {C : Plan M.carrier true} {X m Y H E D j f s p : ZFSet.{u}}
  {I : C.Iter f ∅} {J : C.Iter f j} {c : ℕ → ℕ}

/-- A matching condition at the empty cut agrees with every subpattern. -/
theorem agree_of_matches (hp : p ∈ J.poset.P) (hs : C.Pattern ∅ s)
    (h : Matches ∅ j s p C.indices) {v : ZFSet.{u}} (hv : v ⊆ s) :
    Agree (guide p C.indices) v := by
  intro k a b ha hb
  have hk : k ∈ dom (guide p C.indices) := mem_dom.mpr ⟨_, ha⟩
  have hp' := J.mem_iff.mp hp
  rw [hp'.dom_eq] at hk
  exact hs.fn.2 _ _ _ (h.entry (hp'.bound hk) (ZFSet.notMem_empty _) ha) (hv hb)

/-- Ground localization of the projected word supplies one list on a
positive set of possibilities for the original word. -/
theorem Strong.positive_bound (h : Strong I J X) (B : LocalizationHypotheses J ∅ X)
    (hx : X ∈ M.carrier) (hl : Localizes M.carrier M.carrier X)
    (hs : Descends J X) (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c)
    (ha : Alphabet M.carrier Y H) (he : Names J.poset X m H E)
    (hd : Borel J.poset X m D) (hn : ¬ Thin M.carrier X m (Realizes J D ∅)) :
    ∃ L, Slim M.carrier Y c L ∧ ¬ Thin M.carrier X m
      (fun t ↦ ∃ p ∈ J.poset.P, At D p t ∧ Captures J Y H E t L p) := by
  obtain ⟨u, hu, hu'⟩ := hs _ hm _ hd hn
  have hu₀ : u ∈ (C.sys.tail I.mem).P := System.mono (sdiff_mem C.sys.coords I.mem)
    (fun _ hj ↦ ZFSet.mem_sdiff.mpr ⟨J.sub hj, ZFSet.notMem_empty _⟩) hu
  obtain ⟨G, hg, hug⟩ := exists_generic M _ hu₀
  have hpat := pattern_of_generic (C := C) (hi := I.mem) hg
  have hst := (B.sound.cut (ZFSet.empty_subset j)).stable rfl I
  obtain ⟨hfix, hthin⟩ := hst _ hg
  have hp := projection B I (ZFSet.empty_subset _) (ZFSet.empty_subset _) hx
  obtain ⟨F, hf⟩ := hp (M.extend _ hg).carrier hfix _ (System.total_mem hg) hpat _ hm _ _ ha _ he
  obtain ⟨L, hL, hcap⟩ := exact_bound_of_localizes (N := (M.extend _ hg).carrier)
    hx hl hpat hm hc ha he hf h hfix (System.total_mem hg)
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hcc : HasCCC (M.extend _ hg).carrier (I.poset.lift hfix.sub) :=
    fun _ ha h ↦ hthin _ ha h.1 h.2
  have hb := B.borel I (ZFSet.empty_subset _) (ZFSet.empty_subset _) _ hm _ hd
  obtain ⟨v, hv, A, _, hread⟩ := CaptureLocate.read_named hg hfix hcc
    (cylinders_basis hx (trans omega_mem hm)) hb
  have huv : Agree u v := fun _ _ _ ha hb ↦
    hpat.fn.2 _ _ _ (System.sub_total hg hug ha) (System.sub_total hg hv hb)
  refine ⟨L, hL, ?_⟩
  rintro ⟨Z, hZ, hsub, hcnt, hno⟩
  refine hu' _ (System.mem_poset.mp (hg.subset hv)).1 huv ⟨Z, hZ, hsub, hcnt, ?_⟩
  rintro t ht hdt hat ⟨p, hp, hag, hforce⟩
  have hF := hread.cut hT hd.toCode ht (hg.subset hv) hp hag hforce
  obtain ⟨q, hq, hmatch, hbound⟩ := hcap _ ht
  have hq' := I.mem_iff.mpr ((J.mem_iff.mp hq).cut I.mem)
  have heq := (zero_trivial I _ (I.mem_iff.mpr ((J.mem_iff.mp hp).cut I.mem))).trans
    (zero_trivial I _ hq').symm
  rw [heq] at hF
  obtain ⟨r, hr, _, hr'⟩ := hread.extend (ZFSet.empty_subset _) B.sound B.mixing hT
    hd.toCode ht (hg.subset hv) hq (agree_of_matches hq hpat hmatch (System.sub_total hg hv))
    (.refl hq') hF
  obtain ⟨w, hw, hwr, hwt⟩ := hr' _ hr.mem_left (.refl hr.mem_left)
  exact hno _ ht hdt hat ⟨w, hw, hwt, hbound.below (hwr.trans hr)⟩

end TopologyByExample.Forcing.CaptureWords
