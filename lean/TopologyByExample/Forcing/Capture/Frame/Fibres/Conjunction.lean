/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Fubini
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Joint
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Testing simultaneous requests

Each request on a tuple of parameters selects some of their coordinates
and tests a Borel relation on the resulting tuple and a common witness.
The conjunction is again jointly Borel. Uniform supports for its thin
sections can be chosen simultaneously for all finite lists of selections
in all finite arities, since the lists of indices form a countable set
inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame.Conjunction

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m n p B D E F α : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The tuple selected by the list of indices `α` satisfies the relation. -/
def Reads (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (α t z : ZFSet.{u}) : Prop :=
  ∃ x ∈ tuples V X m, (∀ i ∈ m, apply x i = apply t (apply α i)) ∧ R x z

/-- All selections in `F` work with the same witness from `B`. -/
def Meets (V : Set ZFSet.{u}) [TransitiveModel V] (X m B : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (F t z : ZFSet.{u}) : Prop :=
  z ∈ B ∧ ∀ α ∈ F, Reads V X m R α t z

/-- Every index used in a selection is available in a tuple of length `p`. -/
def Fits (m p F : ZFSet.{u}) : Prop := ∀ α ∈ F, ∀ i ∈ m, apply α i ∈ p

/-- A uniform support for the thin sections of a conjunction. Only selections
with indices in the parameter tuple are tested. -/
def Supports (V : Set ZFSet.{u}) [TransitiveModel V] (X m n B : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (p F D : ZFSet.{u}) : Prop :=
  Fits m p F → ∀ t ∈ tuples V X p, ∀ z ∈ tuples V X n, Distinct n z →
    CaptureVertices.Avoids n z D → CaptureVertices.Avoids n z (ran t) → Meets V X m B R F t z →
    ∀ E ∈ cntSubsetsIn V X, ∃ w ∈ tuples V X n, Distinct n w ∧
      CaptureVertices.Avoids n w E ∧ Meets V X m B R F t w

/-- Increasing the support preserves the implication. -/
theorem Supports.mono (h : Supports V X m n B R p F D) (he : D ⊆ E) :
    Supports V X m n B R p F E :=
  fun hf t ht z hz hd ha ↦ h hf t ht z hz hd (ha.mono he)

/-- A selection gives a jointly Borel test. -/
theorem reads (h : BorelPair V X m n R) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hp : p ∈ ZFSet.omega) (hα : ∀ i ∈ m, apply α i ∈ p) :
    BorelPair V X p n (Reads V X m R α) := by
  intro a ha f g hf hg
  obtain ⟨f', hf', he⟩ := hf.reindex hx (trans omega_mem ha) hp hm hα
  refine (h _ ha _ _ hf' hg).of_iff fun t ht ↦ ?_
  have hu := apply_mem_codomain hf'.func ht
  refine ⟨fun h ↦ ⟨_, hu, he _ ht, h⟩, ?_⟩
  rintro ⟨x, htx, hsel, hr⟩
  have e := eq_of_apply_eq ((mem_tuples hx hm).mp htx) ((mem_tuples hx hm).mp hu)
    fun _ hi ↦ (hsel _ hi).trans (he _ ht _ hi).symm
  exact e ▸ hr

private theorem def_reads (hd : Definable2 V R) (hx : X ∈ V) (hm : m ∈ V) :
    Definable3 V (Reads V X m R) := by
  have ht := tuples_mem _ hx _ hm
  unfold Reads
  zfdef [hd]

/-- Countably many selections with an internal index set can be tested together. -/
theorem meets (h : BorelPair V X m n R) (hd : Definable2 V R) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hp : p ∈ ZFSet.omega)
    (hb : B ∈ borel V X n) (hF : F ∈ V) (hc : IsCountableIn V F) (hf : Fits m p F) :
    BorelPair V X p n (Meets V X m B R F) :=
  (BorelPair.right hx hn hb).and
    (BorelPair.all hx hF hc (def_reads hd hx (trans omega_mem hm))
      fun _ hα ↦ reads h hx hm hp (hf _ hα)) hx

private theorem def_ran : Definable2 V fun S f ↦ S = ran f :=
  CohenSymmetry.definable_range.of_iff fun _ _ ↦ eq_comm

private theorem ran_closed : ∀ f ∈ V, ran f ∈ V := fun _ h ↦ ran_mem h

private theorem def_supports (hd : Definable2 V R) (hx : X ∈ V)
    (hm : m ∈ V) (hn : n ∈ V) (hb : B ∈ V) : Definable3 V (Supports V X m n B R) := by
  have ht := tuples_mem _ hx _ hn
  have hc := cntSubsetsIn_mem hx
  unfold Supports Fits Meets
  zfdef [def_tuples, tuples_mem, def_reads hd hx hm, definable_distinct, definable_avoids, def_ran,
    ran_closed]

/-- A support at one arity for one set of selections. -/
theorem support (h : BorelPair V X m n R) (hd : Definable2 V R)
    (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) (hs : Sections V X) (hf : FreshSections V X)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hp : p ∈ ZFSet.omega)
    (hb : B ∈ borel V X n) (hF : F ∈ V) (hc : IsCountableIn V F) :
    ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧ Supports V X m n B R p F D := by
  by_cases hfit : Fits m p F
  · obtain ⟨-, D, hD, hh⟩ :=
      (meets h hd hx hm hn hp hb hF hc hfit).sections hx hr hs hf hp hn
    obtain ⟨hv, hsub, hc⟩ := (mem_cntSubsetsIn hx).mp hD
    refine ⟨_, hv, hsub, hc, fun _ t ht z hz dz az atz htz E hE ↦ ?_⟩
    obtain ⟨hv, hsub, hc⟩ := (mem_cntSubsetsIn hx).mp hE
    obtain ⟨w, hw, dw, aw, htw⟩ := hh t ht z hz dz az atz htz E hv hsub hc
    exact ⟨_, hw, dw, aw, (ZFSet.mem_sep.mp htw).2⟩
  exact ⟨_, empty_mem V, ZFSet.empty_subset _, isCountableIn_empty, fun h ↦ (hfit h).elim⟩

/-- One support for all finite lists of selections, with any number of parameters. -/
theorem uniform_support (h : BorelPair V X m n R) (hd : Definable2 V R)
    (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) (hs : Sections V X) (hf : FreshSections V X)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hb : B ∈ borel V X n) :
    ∃ D ∈ cntSubsetsIn V X, ∀ H ∈ finSeqs (ZFSet.funs m ZFSet.omega),
      ∀ p ∈ ZFSet.omega.{u}, Supports V X m n B R p (ran H) D := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hv := trans hω hn
  have hS := def_supports hd hx (trans hω hm) hv (trans (borel_mem _ hx _ hv) hb)
  have hI := funs_mem hm hω
  have hi := finSeqs_mem_of_mem hI
  have hc := countable_seqs hI (countable_power hm hω isCountableIn_omega)
  have hAll : Definable2 V fun H D ↦ ∀ p ∈ ZFSet.omega.{u},
      Supports V X m n B R p (ran H) D := by zfdef [hS, def_ran, ran_closed]
  obtain ⟨D, hD, hsub, hc, hall⟩ := witness_union hi hc hx hAll fun H hH ↦ by
    obtain ⟨a, ha, hHf⟩ := mem_finSeqs.mp hH
    have hv := trans hi hH
    have hF := ran_mem hv
    have hcnt := isCountableIn_ran (trans hω ha) (countable_index ha) hv hHf
    have hP : Definable2 V fun p D ↦ Supports V X m n B R p (ran H) D := by zfdef [hS]
    obtain ⟨D, hD, hsub, hc, h'⟩ := witness_union hω isCountableIn_omega hx hP
      fun _ hp ↦ support h hd hx hr hs hf hm hn hp hb hF hcnt
    refine ⟨_, hD, hsub, hc, fun p hp ↦ ?_⟩
    obtain ⟨_, -, he, h⟩ := h' p hp
    exact h.mono he
  refine ⟨_, (mem_cntSubsetsIn hx).mpr ⟨hD, hsub, hc⟩, fun H hH p hp ↦ ?_⟩
  obtain ⟨_, -, he, h⟩ := hall H hH
  exact (h p hp).mono he

end TopologyByExample.Forcing.CaptureFrame.Conjunction
