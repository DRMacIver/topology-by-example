/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Portions
public import TopologyByExample.Forcing.Capture.Iteration.Projection.ChangeTable
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Regular
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Suffix

/-!
# A bound on changes along a fixed suffix

At each cut the disjoint increments become a family of Borel names on
the prefix after adjoining the corresponding tail. This bounds the
possible changes for each substitution. These bounds continue to work
in the extension by the entire suffix, where one can combine them and
apply the rank argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRank CaptureWide CaptureStart
open CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier true} {W : Set ZFSet.{u}} [TransitiveModel W]
  {i δ f X m n l μ H x s α t : ZFSet.{u}} {K : C.Iter f δ} {c : Cuts M.carrier i δ x}
  {R : Step M.carrier}

/-- An increment is possible at this cut along the assignment. -/
abbrev ChangeAt (K : C.Iter f δ) (c : Cuts M.carrier i δ x) (X m : ZFSet.{u})
    (R : Step M.carrier) (H s : ZFSet.{u}) :=
  MovesAt (orders K c) (tuples M.carrier X m) R H
    (CapturePatterns.patterns M.carrier C.κ C.B true) s

/-- Some cut admits a change at the specified tuple. -/
def ActiveAt (K : C.Iter f δ) (c : Cuts M.carrier i δ x) (X m : ZFSet.{u})
    (R : Step M.carrier) (H s α t : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ChangeAt K c X m R H s n α t

namespace Regular

variable (h : Regular (orders K c) X m R H)
include h

/-- Changes along the assignment are precisely the possible witnesses for
the portion of the increment obtained by fixing the tail. -/
theorem changeAt_iff (hn : n ∈ ZFSet.omega) (hα : α ∈ aleph1In M.carrier) :
    ChangeAt K c X m R H s n α t ↔
      ∃ p ∈ (K.stage _ (c.inside n hn)).poset.P,
        At (portion (K.stage _ (c.inside n hn)).poset (C.follows (apply x n) s)
          (tuples M.carrier X m) (increment (orders K c) (tuples M.carrier X m) R H α n)) p t := by
  have I := K.stage _ (c.inside n hn)
  constructor
  · rintro ⟨-, -, ht, w, -, hws, p, -, ha⟩
    have hpair : ZFSet.pair p w ∈ I.augmented.P := ((h.borel_increment hα hn).parts ha).1
    obtain ⟨hp, hw⟩ := ZFSet.pair_mem_prod.mp hpair
    exact ⟨_, hp, at_portion.mpr ⟨hp, ht, _, ⟨hw, hws⟩, ha⟩⟩
  rintro ⟨p, hp, ha⟩
  obtain ⟨-, ht, w, ⟨hw, hws⟩, ha⟩ := at_portion.mp ha
  have hw' : w ∈ (C.sys.tail I.mem).P := hw
  exact ⟨hn, hα, ht, _, (System.mem_poset.mp hw').1, hws, _, trans I.poset.P_mem hp, ha⟩

/-- At a single cut the possible changes are eventually thin after any substitution.
The larger model is only assumed to preserve countable subsets of old sets. -/
theorem thin_at (hw : FixedCounts M.carrier W) (hs : C.Pattern i s)
    (hn : n ∈ ZFSet.omega) (hsafe : Safe (K.stage _ (c.inside n hn)))
    (ht : TraceStable (K.stage _ (c.inside n hn)) X)
    (hl : l ∈ ZFSet.omega) (hμ : Map W X m l μ) :
    EventuallyThin W X l fun α t ↦ ChangeAt K c X m R H s n α (apply μ t) := by
  have hi : i ∈ M.carrier := c.first ▸ trans K.mem (c.inside _ (zfNat_mem_omega 0))
  have I := K.stage _ (c.inside n hn)
  have hH := (hs.tail hi I.mem (c.lower hn)).generic rfl I.mem
  have hf := hsafe.prepared.fixed hH
  have hx := h.vertices
  have hm := h.arity
  have hμ' := (old_map hw.sub hx hm hl hμ).mono hf.sub hx hm hl
  have hnv := trans (omega_mem (M := M.carrier)) hn
  have hd : Definable2 M.carrier fun α E ↦ E =
      increment (orders K c) (tuples M.carrier X m) R H α n := by zfdef [h.def_increment]
  obtain ⟨β, hβ, hh⟩ := possible_disjoint_portions hH hf (hsafe.stays hH)
    hx hm hl hμ' hd (fun _ hα ↦ h.borel_increment hα hn) (ht _ hH)
    fun _ hg _ hα _ hβ _ ht ↦ h.disjoint hn hg hα hβ ht
  rw [hf.aleph1] at hβ hh
  refine ⟨_, hw.aleph1.symm ▸ hβ, fun α hα hle ↦ ?_⟩
  rw [hw.aleph1] at hα
  obtain ⟨D, hd, hdx, hc, hh⟩ := thin_up hw hx hl (thin_down hf hx hl (hh _ hα hle))
  exact ⟨_, hd, hdx, hc, fun _ ht hdis hav hch ↦
    hh _ ht hdis hav ((h.changeAt_iff hn hα).mp hch)⟩

/-- Under pointwise persistence there is a single countable stage with no changes
at any parameter or cut along the assignment. -/
theorem stop_at (hw : FixedCounts M.carrier W) (hs : C.Pattern i s) (hsv : s ∈ W)
    (hsafe : ∀ j, ∀ hj : j ∈ δ, Safe (K.stage _ hj))
    (ht : ∀ j, ∀ hj : j ∈ δ, TraceStable (K.stage _ hj) X)
    (hp : Persistent M.carrier X m (ActiveAt K c X m R H s)) :
    ∃ α ∈ aleph1In M.carrier, ∀ t ∈ tuples M.carrier X m, ¬ ActiveAt K c X m R H s α t := by
  have hx := h.vertices
  have hm := h.arity
  have hy := CapturePatterns.patterns_mem C.sys.coords C.sys.mem true
  have hd : Definable3 W (ChangeAt K c X m R H s) := def_movesAt h.toApprox hy hw.sub hsv
  have hr : Definable2 W (ActiveAt K c X m R H s) := by unfold ActiveAt; zfdef [hd]
  have hp' : Persistent W X m (ActiveAt K c X m R H s) := by
    rw [Persistent, hw.aleph1, tuples_ext hw.sub hx hm]
    exact hp
  have hstop := stop (hw.sub hx) hm hr hp' (by
    intro l hl μ hμ
    have hv := hμ.mem
    have hd' : Definable3 W fun n α t ↦ ChangeAt K c X m R H s n α (apply μ t) := by
      zfdef [hd, def_app, app_mem]
    obtain ⟨α, hα, hh⟩ := CaptureRank.union (hw.sub hx) (trans omega_mem hl)
      omega_mem isCountableIn_omega hd' fun n hn ↦
        h.thin_at hw hs hn (hsafe _ (c.inside n hn)) (ht _ (c.inside n hn)) hl hμ
    exact ⟨_, hα, hh _ hα (fun _ h ↦ h)⟩)
  rw [hw.aleph1, tuples_ext hw.sub hx hm] at hstop
  exact hstop

end Regular

end TopologyByExample.Forcing.CaptureProjection
