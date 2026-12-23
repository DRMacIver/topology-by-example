/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWords.Bounds

/-!
# Reading projected words

Exactly one pure answer is possible at each position, since the
alphabet there is finite. The calculation composes across nested
segments even if the fixed pattern and the prefix filter were
chosen separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- Pure answers to the letters at one position form a partition. -/
theorem answer_unique (B : C.Built R Z d f j) (I : C.Iter f i) (hi : i ⊆ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ha : Alphabet M.carrier Y H)
    (he : Names B.iter.poset X m H E) (hs : C.Pattern i s) (hg : IsGeneric I.poset G)
    (ht : t ∈ tuples M.carrier X m) (hn : n ∈ ZFSet.omega) :
    ∃! y, ZFSet.pair n y ∈ H ∧ Answer B.iter i s (apply E (ZFSet.pair n y)) G t := by
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hv := trans hT ht
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  have h₁ : ∃ y, ZFSet.pair (zfNat l) y ∈ H ∧
      Answer B.iter i s (apply E (ZFSet.pair (zfNat l) y)) G t := by
    by_contra! hn'
    let A := ZFSet.pair (zfNat l) '' PartitionForcing.slice H l
    have hm' : ∀ a ∈ A, a ∈ H := by
      rintro _ ⟨y, hy, rfl⟩
      exact hy
    obtain ⟨q, hq, -, hh⟩ := reject_finite (E := E) B I hi hc hs hg hT ht
      (follows_empty B.iter hg) ((ha.finite l).image (ZFSet.pair (zfNat l)))
      (fun _ h ↦ (he.borel _ (hm' _ h)).toCode) (by
        rintro _ ⟨y, hy, rfl⟩
        exact hn' _ hy)
    obtain ⟨K, hk, hq'⟩ := exists_generic M _ hq.mem
    obtain ⟨y, ⟨hy, hy'⟩, -⟩ := he.reads _ hk _ ht _ hn
    exact (hh _ ⟨y, hy, rfl⟩).false (he.borel _ hy).toCode hk.toIsFilter hq' hy'
  obtain ⟨y, hy, p, hp, hp'⟩ := h₁
  refine ⟨_, ⟨hy, _, hp, hp'⟩, ?_⟩
  rintro z ⟨hz, q, hq, hq'⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hp.meet hq hi hg hs.fn
  obtain ⟨K, hk, hr'⟩ := exists_generic M _ hr.mem
  exact (he.reads _ hk _ ht _ hn).unique
    ⟨hz, (hq'.mono hrq).truth (he.borel _ hz).mem hv hk hr'⟩
    ⟨hy, (hp'.mono hrp).truth (he.borel _ hy).mem hv hk hr'⟩

/-- Projecting over a segment of length zero does nothing. -/
theorem projects_self (I : C.Iter f i) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Names I.poset X m H E) : Projects I I s X m H E E := by
  refine ⟨he, fun G hg t ht a ha ↦ ?_⟩
  have hc := (he.borel _ ha).toCode
  constructor
  · rintro ⟨p, hp, h⟩
    refine ⟨p, ⟨hg.subset hp, ?_, matches_refl⟩, hc.forces h⟩
    rw [(I.mem_iff.mp (hg.subset hp)).cut_eq (fun _ h ↦ h)]
    exact hp
  rintro ⟨p, hp, hf⟩
  exact hf.truth hc.mem (trans (tuples_mem _ hx _ (trans omega_mem hm)) ht) hg
    (by simpa only [(I.mem_iff.mp hp.mem).cut_eq (fun _ h ↦ h)] using hp.cut)

/-- A pure projection can be used in place of the augmented event over
an intermediate cut, at each condition. -/
theorem Projects.forces (B : C.Built R Z d f j) (I : C.Iter f i) (hi : i ⊆ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hs : C.Pattern i s)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Names B.iter.poset X m H E) (hf : Projects I B.iter s X m H E F)
    (ht : t ∈ tuples M.carrier X m) (ha : a ∈ H) (hp : p ∈ I.poset.P) :
    CaptureEvents.Forces I.poset (apply F a) p t ↔
      I.Supported s (C.rho f i j (tuples M.carrier X m)
        (cylinder B.iter (tuples M.carrier X m) (apply E a))) p t := by
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hv := trans hT ht
  have hE := (he.borel _ ha).toCode
  have h' := cylinder_code hT hE
  rw [CaptureEvents.forces_iff (hf.names.borel _ ha).toCode hv,
    I.supported_iff hp hs hc hv (I.rho_code B.iter hT h'.mem)]
  exact forall₂_congr fun G hg ↦ forall_congr' fun _ ↦ (hf.iff G hg t ht a ha).trans
    ((answer_iff hE).trans (I.seen_rho B.iter hi hg hs hc hT ht h'.mem).symm)

/-- Two readings of the same terminal word are related by projection. -/
theorem between (B : C.Built R Z d f δ) (I : C.Iter f i) (J : C.Iter f j)
    (hij : i ⊆ j) (hj : j ⊆ δ) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hs : C.Pattern i s) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Names B.iter.poset X m H E)
    (hi : Projects I B.iter s X m H E F) (hk : Projects J B.iter s X m H E W) :
    Projects I J s X m H W F := by
  refine ⟨hi.names, fun G hg t ht a ha ↦ ?_⟩
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hE := (he.borel _ ha).toCode
  rw [hi.iff _ hg _ ht _ ha, answer_iff hE,
    ← B.witness_compose I J hij hj hc hT ht (cylinder_code hT hE) hs]
  have eq := fun p hp ↦ Projects.forces B J hj hc (hs.tail I.mem J.mem hij)
    hx hm he hk ht ha (p := p) hp
  constructor
  · rintro ⟨p, hp, hg, hm, hf⟩
    exact ⟨_, ⟨hp, hg, hm⟩, (eq _ hp).mpr hf⟩
  rintro ⟨p, hp, hf⟩
  exact ⟨_, hp.mem, hp.cut, hp.match_guide, (eq _ hp.mem).mp hf⟩

end TopologyByExample.Forcing.CaptureWords
