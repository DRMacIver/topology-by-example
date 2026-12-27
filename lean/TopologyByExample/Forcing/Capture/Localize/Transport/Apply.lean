/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Projection
public import TopologyByExample.Forcing.Capture.Localize.Transport.Match
public import TopologyByExample.Forcing.Capture.Localize.Transport.Projection

/-!
# Transport from pure truth at the empty cut

When pure projection preserves Borel events, the guide of a
condition and its tail pattern give the matching relation for
transport of sections and the trace chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureTraces CaptureIteration CapturePatterns
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X j b w x y z v m n A B C T E F Y I J K L f g α β a p q r s t u : ZFSet.{u}}
  {D : ZFSet.{u} → ZFSet.{u} → Prop}

section

variable {C : Plan V} (I₀ : C.Iter f ∅) (J : C.Iter f j)

/-- Matching a common pattern implies compatibility at the larger cut. -/
theorem matches_compat (hp : p ∈ J.augmented.P) (hr : r ∈ J.augmented.P)
    (hq : q ∈ I₀.augmented.P) (hh : Matches I₀ J p q) (hh' : Matches I₀ J r q) :
    J.augmented.Compat p r := by
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hr
  obtain ⟨u, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp hq
  have h := matches_pair I₀ J hh
  have h' := matches_pair I₀ J hh'
  rw [full_guide (J.mem_iff.mp ha)] at h
  rw [full_guide (J.mem_iff.mp hx)] at h'
  have hwf := C.sys.function (System.mem_poset.mp hw).1
  exact prod_compat (J.compat_of_agree (J.mem_iff.mp ha) (J.mem_iff.mp hx)
    (fun i e e' he he' ↦ hwf.2 i e e' (h.2.2 he) (h'.2.2 he')))
    ((System.compat_iff hb hy).mpr (fun i e e' he he' ↦ hwf.2 i e e' (h.2.1 he) (h'.2.1 he')))

/-- The event at the empty cut expresses existence of a match in the filter. -/
theorem happens_rho_zero (hG : IsGeneric I₀.augmented G) (ht : t ∈ T) :
    Happens (C.rho f ∅ j T E) G t ↔
      ∃ p ∈ J.augmented.P, CaptureEvents.Forces J.augmented E p t ∧ ∃ q ∈ G, Matches I₀ J p q := by
  constructor
  · rintro ⟨q, hq, h⟩
    obtain ⟨u, hu, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq)
    obtain ⟨a, ha, b, hb, hf, hs⟩ := (I₀.at_rho J (hG.subset hq) ht).mp h
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hf, _, hq,
      a, ha, b, hb, rfl, u, hu, w, hw, rfl, hs⟩
  rintro ⟨_, -, hf, _, hq, a, ha, b, hb, rfl, u, -, w, -, rfl, hs⟩
  exact ⟨_, hq, (I₀.at_rho J (hG.subset hq) ht).mpr ⟨a, ha, b, hb, hf, hs⟩⟩

end

variable {C : Plan M.carrier} (I₀ : C.Iter f ∅) (J : C.Iter f j)

/-- Borel measurability of pure projections of tuple events to the empty cut. -/
def Projects (I₀ : C.Iter f ∅) (J : C.Iter f j) (X : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ E, Borel J.augmented X m E →
    Borel I₀.augmented X m (C.rho f ∅ j (tuples M.carrier X m) E)

/-- Pure projection to cut zero supplies all hypotheses of the transport argument. -/
theorem projection (hx : X ∈ M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hf : ∀ G, ∀ hG : IsGeneric I₀.augmented G, FixedCounts M.carrier (M.extend _ hG).carrier)
    (hb : Projects I₀ J X) : Projection J.augmented I₀.augmented X (Matches I₀ J) :=
  ⟨hx, J.prod_tail_ccc hc, I₀.prod_tail_ccc hc, def_matches I₀ J, match_exists I₀ J,
    fun _ _ _ _ ↦ matches_down I₀ J, fun _ _ _ ↦ matches_compat I₀ J, hf,
    fun m hm E he ↦ ⟨_, hb m hm E he, fun _ hG _ ht ↦ happens_rho_zero I₀ J hG ht⟩⟩

end TopologyByExample.Forcing.CaptureTransport
