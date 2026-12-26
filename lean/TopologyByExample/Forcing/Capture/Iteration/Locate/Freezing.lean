/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Section

/-!
# Freezing the second filter in a Borel product name

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F K L Y p q r x y z t u w a b c i j k n m s f g ξ η α β δ d e U : ZFSet.{u}}

variable {P Q : ForcingPoset M.carrier}

/-- Throughout a cone of the second order the original event is
equivalent to a test on the first order alone. -/
def Reads (P Q : ForcingPoset M.carrier) (T E F y : ZFSet.{u}) :=
  ∀ w ∈ Q.P, Q.Le w y → ∀ p ∈ P.P, ∀ t ∈ T,
    CaptureEvents.Forces (prodPoset P Q) E (ZFSet.pair p w) t ↔
      CaptureEvents.Forces P F p t

/-- Reading is first-order. -/
theorem reads_def (P Q : ForcingPoset M.carrier) (ht : T ∈ M.carrier) :
    Definable3 M.carrier (Reads P Q T) := by
  have hp := P.P_mem
  have hq := Q.P_mem
  unfold Reads
  zfdef [definable_le Q, def_forces P, def_forces (prodPoset P Q)]

/-- Any stronger condition still gives the same reading. -/
theorem Reads.mono (h : Reads P Q T E F y) (hw : Q.Le w y) : Reads P Q T E F w :=
  fun _ hv hl ↦ h _ hv (hl.trans hw)

/-- Equality for one generic second filter gives a single cone
on which the first-order name suffices simultaneously for all parameters. -/
theorem freeze (hh : IsGeneric Q H) (ht : T ∈ M.carrier)
    (he : Code (prodPoset P Q) T E) (hf : Code P T F)
    (hs : Same P T (portion P H T E) F P.one) : ∃ y ∈ H, Reads P Q T E F y := by
  let R w := ∀ p ∈ P.P, ∀ t ∈ T,
    (At E (ZFSet.pair p w) t → CaptureEvents.Forces P F p t) ∧
    (At F p t → ¬ Refutes (prodPoset P Q) E (ZFSet.pair p w) t)
  have hm := P.P_mem
  have he' := he.mem
  have hf' := hf.mem
  have hd : Definable1 M.carrier R := by
    unfold R
    zfdef [def_at, def_forces P, def_refutes (prodPoset P Q)]
  have hR w (hw : w ∈ H) : R w := by
    intro p hp t ht
    constructor
    · exact fun h ↦ hs.1 _ hp (P.le_one _ hp) _ ht (at_portion.mpr ⟨hp, ht, _, hw, h⟩)
    intro h hn
    obtain ⟨q, hq, hl, ha⟩ := hs.2 _ hp (P.le_one _ hp) _ ht h _ hp (.refl hp)
    obtain ⟨-, -, z, hz, ha⟩ := at_portion.mp ha
    obtain ⟨v, hv, hw', hz'⟩ := hh.directed hw hz
    exact hn _ (ZFSet.pair_mem_prod.mpr ⟨hq, hh.subset hv⟩) (prodPoset_le_iff.mpr ⟨hl, hw'⟩)
      (he.down (prodPoset_le_iff.mpr ⟨.refl hq, hz'⟩) ha)
  obtain ⟨y, hy, hr⟩ := eventually_below hh hd hR
  refine ⟨_, hy, fun w hw hl p hp t ht ↦ ⟨?_, ?_⟩⟩
  · intro h q hq hu
    obtain ⟨u, hu, hul, ha⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hq, hw⟩)
      (prodPoset_le_iff.mpr ⟨hu, .refl hw⟩)
    obtain ⟨r, hr', v, hv, rfl⟩ := ZFSet.mem_prod.mp hu
    obtain ⟨hrq, hvw⟩ := prodPoset_le_iff.mp hul
    obtain ⟨s, hs, hsr, he⟩ := (hr _ hv (hvw.trans hl) _ hr' _ ht).1 ha _ hr' (.refl hr')
    exact ⟨_, hs, hsr.trans hrq, he⟩
  intro h
  by_contra hn
  obtain ⟨u, hu, hul, hr'⟩ := refute_of_not hn
  obtain ⟨q, hq, v, hv, rfl⟩ := ZFSet.mem_prod.mp hu
  obtain ⟨hqp, hvw⟩ := prodPoset_le_iff.mp hul
  obtain ⟨r, ht', hrq, ha⟩ := h _ hq hqp
  exact (hr _ hv (hvw.trans hl) _ ht' _ ht).2 ha
    (hr'.mono (prodPoset_le_iff.mpr ⟨hrq, .refl hv⟩))

/-- Locally replace a product test by a test in the first coordinate. -/
theorem read_named (hh : IsGeneric Q H) (h : FixedCounts M.carrier (M.extend _ hh).carrier)
    (hc : HasCCC (M.extend _ hh).carrier (P.lift h.sub))
    (hb : Basis M.carrier T K) (he : Named (prodPoset P Q) T K E) :
    ∃ y ∈ H, ∃ F, Named P T K F ∧ Reads P Q T E F y := by
  obtain ⟨F, hf, hs⟩ := old_named h hc hb (portion_named hh hb he)
  obtain ⟨y, hy, hh⟩ := freeze hh hb.domain he.toCode hf.toCode hs
  exact ⟨_, hy, _, hf, hh⟩

end TopologyByExample.Forcing.CaptureLocate
