/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.CaptureWords.Phrase

/-!
# Enforcing a bound without changing the prefix

Safety is closed under taking stronger conditions. Moreover, it
holds at a condition if and only if the desired comparison holds
in every generic through that condition. This lets us apply pure
realization to safety itself.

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

/-- A stronger condition still enforces the same comparisons. -/
theorem Safe.mono (h : Safe I J H E F L t p) (hl : J.poset.Le q p) :
    Safe I J H E F L t q :=
  fun _ ha hn _ hr hq ↦ h _ ha hn _ hr (hq.trans hl)

/-- A semantic characterization of safety. -/
theorem safe_iff (I : C.Iter f i) (J : C.Iter f j) (hi : i ⊆ j)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Names J.poset X m H E) (hf : Names I.poset X m H F)
    (ht : t ∈ tuples M.carrier X m) :
    Safe I J H E F L t p ↔ ∀ G, IsGeneric J.poset G → p ∈ G → ∀ a ∈ H,
      a ∉ L → Happens (apply E a) G t → Happens (apply F a) (C.project i G) t := by
  have hv := trans (tuples_mem _ hx _ (trans omega_mem hm)) ht
  constructor
  · intro h G hg hp a ha hn hh
    obtain ⟨q, hq, hl, hat⟩ := (he.borel _ ha).toCode.meet hg.toIsFilter hp hh
    exact (h a ha hn q (hg.subset hq) hl hat).truth (hf.borel _ ha).mem hv
      (J.project_generic I hi hg) (J.cut_mem_project I hi hg hq)
  intro h a ha hn q hq hl hat
  by_contra hne
  obtain ⟨r, hr, hle, hno⟩ := refute_of_not hne
  have hrq := J.splice_le I hi (J.mem_iff.mp hq) hle
  obtain ⟨G, hg, hu⟩ := exists_generic M J.poset hrq.mem_left
  have hr' := J.cut_mem_project I hi hg hu
  rw [splice_cut (I.mem_iff.mp hr)] at hr'
  exact hno.false (hf.borel _ ha).toCode (J.project_generic I hi hg).toIsFilter hr'
    (h G hg (hg.upward hu hl.mem_right (hrq.trans hl)) a ha hn ⟨q, hg.upward hu hq hrq, hat⟩)

/-- Safety is an open event, with the tuple as parameter. -/
theorem safe_code (I : C.Iter f i) (J : C.Iter f j)
    (ht : T ∈ M.carrier) (hh : H ∈ M.carrier) (he : E ∈ M.carrier)
    (hf : F ∈ M.carrier) (hl : L ∈ M.carrier) :
    Code J.poset T (ZFSet.pairSep (fun p t ↦ Safe I J H E F L t p) J.poset.P T) := by
  refine Code.of_pred ht ?_ fun _ _ _ _ h _ _ h' ↦ h'.mono h
  have hp := J.poset.P_mem
  have hi := I.mem
  unfold Safe
  zfdef [definable_le J.poset, def_at, def_forces I.poset, def_app, app_mem]

/-- When a suitable matching condition exists over every generic,
one such condition can be taken with literally empty prefix. -/
theorem enforce (B : C.Built R Z d f j) (I : C.Iter f i) (hi : i ⊆ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hp : C.Pattern i s)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hh : H ∈ M.carrier)
    (he : Names B.iter.poset X m H E) (hf : Names I.poset X m H F)
    (hl : L ∈ M.carrier) (ht : t ∈ tuples M.carrier X m)
    (h : ∀ G, IsGeneric I.poset G →
      ∃ p, Follows B.iter i s G p ∧ Safe I B.iter H E F L t p) :
    ∃ p ∈ B.iter.poset.P, restrict p i = ∅ ∧ Matches i j s p ∧ Safe I B.iter H E F L t p := by
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hD := safe_code I B.iter hT hh he.mem hf.mem hl
  have hD' := cylinder_code hT hD
  have h₀ := I.poset.one_mem_P
  have hs := (I.supported_iff h₀ hp hc (trans hT ht)
    (I.rho_code B.iter hT hD'.mem)).mpr (by
      intro G hg _
      rw [I.seen_rho B.iter hi hg hp hc hT ht hD'.mem, ← answer_iff hD]
      obtain ⟨p, hp', hsafe⟩ := h G hg
      exact ⟨p, hp', hD.forces (Filling.pair_mem_pairSep.mpr ⟨hp'.mem, ht, hsafe⟩)⟩)
  obtain ⟨p, hp', hpi, hpm, hps⟩ := B.realize I hi hc hT ht hD' hp h₀ hs
  refine ⟨p, hp', hpi, hpm, (safe_iff I B.iter hi hx hm he hf ht).mpr ?_⟩
  intro G hg hpg
  obtain ⟨q, hq, hat⟩ := ((supported_cylinder hD).mp hps).truth hD.mem (trans hT ht) hg hpg
  exact (safe_iff I B.iter hi hx hm he hf ht).mp
    (Filling.pair_mem_pairSep.mp hat).2.2 G hg hq

end TopologyByExample.Forcing.CaptureWords
