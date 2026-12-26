/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.Rows

/-!
# Making a conditionally Borel event Borel everywhere

When an event is Borel on a dense set below a condition, masking the
event by that condition gives a name with Borel interpretations in
every generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X m n A B C T E F Y I J K L f g α β a p q r s t u : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Agreement with a Borel event below a condition. -/
def BorelOn (P : ForcingPoset M.carrier) (X m E p : ZFSet.{u}) : Prop :=
  ∃ F ∈ M.carrier, Borel P X m F ∧ CaptureEvents.Same P (tuples M.carrier X m) E F p

/-- Being locally Borel is definable in the ground model. -/
theorem def_borelOn (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier) (hm : m ∈ M.carrier) :
    Definable2 M.carrier (BorelOn P X m) := by
  unfold BorelOn Borel
  zfdef [def_named hc (cylinders_basis hx hm), CaptureEvents.def_same P (tuples_mem _ hx _ hm)]

/-- A Borel interpretation is witnessed on a cone through the generic filter. -/
theorem borel_on (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Code P (tuples M.carrier X m) E) (hH : IsGeneric P H)
    (ha : eval (tuples M.carrier X m) E H ∈ borel (M.extend _ hH).carrier X m)
    (hp : p ∈ H) : ∃ q ∈ P.P, P.Le q p ∧ BorelOn P X m E q := by
  obtain ⟨F, hf, hh⟩ := borel_name hc hH hx hm ha
  obtain ⟨a, ha, he⟩ := same_of_eq (tuples_mem _ hx _ (trans omega_mem hm)) he
    hf.toCode hH hh.symm
  obtain ⟨q, hq, hqp, hqa⟩ := hH.directed hp ha
  exact ⟨_, hH.subset hq, hqp, _, hf.mem, hf, he.mono hqa⟩

/-- Masking over a cone does not change the value on a filter through the cone. -/
theorem mask_eq (hH : IsGeneric P H) (hp : p ∈ H) (he : Code P T E) :
    eval T (mask (cone P p) T E) H = eval T E H := by
  have hd := region_cone (hH.subset hp)
  have hh : ∃ q ∈ H, q ∈ cone P p :=
    ⟨_, hp, ZFSet.mem_sep.mpr ⟨hH.subset hp, .refl (hH.subset hp)⟩⟩
  ext t
  rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep, happens_mask hH.toIsFilter hd he,
    and_iff_right hh]

/-- If local Borel agreement is dense on the cone, masking gives a Borel event. -/
theorem borel_mask (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Code P (tuples M.carrier X m) E) (hp : p ∈ P.P)
    (hd : ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧ BorelOn P X m E r) :
    Borel P X m (mask (cone P p) (tuples M.carrier X m) E) := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hv
  have hb := mask_code ht (region_cone hp) he
  refine (borel_iff hx hm).mpr ⟨hb, fun H hH ↦ ?_⟩
  by_cases hh : p ∈ H
  · have hev := he.mem
    have hdef : Definable1 M.carrier (BorelOn P X m E) := by zfdef [def_borelOn hc hx hv]
    obtain ⟨r, hr, ⟨F, -, hf, heq⟩, -⟩ := hH.meets_definable_denseBelow hh hdef hd
    rw [mask_eq hH hh he, heq.eq ht he hf.toCode hH hr]
    exact ((borel_iff hx hm).mp hf).2 _ hH
  have h0 : eval (tuples M.carrier X m) (mask (cone P p) (tuples M.carrier X m) E) H = ∅ := by
    ext t
    rw [hb.eval_iff]
    constructor
    · rintro ⟨q, hq, ha⟩
      exact (hh (hH.upward hq hp (ZFSet.mem_sep.mp ((at_mask he).mp ha).1).2)).elim
    exact fun h ↦ (ZFSet.notMem_empty _ h).elim
  rw [h0]
  have hs : M.carrier ⊆ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  exact (borel_closed (hs hx) (hs hv)).empty

end TopologyByExample.Forcing.CaptureTransport
