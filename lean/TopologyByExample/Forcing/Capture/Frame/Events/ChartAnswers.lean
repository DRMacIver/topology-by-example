/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.ChartDomain
public import TopologyByExample.Forcing.Capture.Frame.Events.ConfigurationEvents

/-!
# Existence of a label along a chart

A configuration test coding a partial graph supplies a domain on
each finite power. The domain is open as an event and Borel in each
extension with the section property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X S T E U b m t : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Read whether some label occurs at the given argument. -/
def answersAt (S U b Q E : ZFSet.{u}) :=
  ZFSet.pairSep (fun p u ↦ ∃ z ∈ S, At E p (ZFSet.pair (apply b u) z)) Q U

theorem answersAt_mem (hs : S ∈ V) (hu : U ∈ V) (hb : b ∈ V) :
    ∀ Q ∈ V, ∀ E ∈ V, answersAt S U b Q E ∈ V :=
  fun _ hq _ he ↦ pairSep_mem (by zfdef [def_app, app_mem, def_at]) hq hu

theorem def_answersAt (hs : S ∈ V) (hu : U ∈ V) (hb : b ∈ V) :
    Definable3 V fun A Q E ↦ A = answersAt S U b Q E := by
  refine definable_op₂ _ (answersAt_mem hs hu hb) ?_
  have hd : Definable3 V fun a Q E ↦ ∃ p ∈ Q, ∃ u ∈ U, a = ZFSet.pair p u ∧
      ∃ z ∈ S, At E p (ZFSet.pair (apply b u) z) := by zfdef [def_app, app_mem, def_at]
  exact hd.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- The domain is itself open. -/
theorem Code.answersAt (he : Code P S E) (hs : S ∈ M.carrier) (hu : U ∈ M.carrier)
    (hb : b ∈ M.carrier) : Code P U (answersAt S U b P.P E) := by
  have hv := he.mem
  exact .of_pred hu (by zfdef [def_app, app_mem, def_at])
    fun _ _ _ _ h _ _ ⟨z, hz, ha⟩ ↦ ⟨z, hz, he.down h ha⟩

/-- The interpretation works even on a joint filter without joint genericity. -/
theorem Code.happens_answersAt (he : Code P S E) (ht : t ∈ U) :
    Happens (CaptureEvents.answersAt S U b P.P E) G t ↔
      ∃ z ∈ S, Happens E G (ZFSet.pair (apply b t) z) := by
  constructor
  · rintro ⟨p, hp, ha⟩
    obtain ⟨-, -, z, hz, ha⟩ := Filling.pair_mem_pairSep.mp ha
    exact ⟨z, hz, p, hp, ha⟩
  rintro ⟨z, hz, p, hp, ha⟩
  exact ⟨p, hp, Filling.pair_mem_pairSep.mpr ⟨(he.parts ha).1, ht, z, hz, ha⟩⟩

/-- If the relation is a configuration test, the existence of an answer is Borel. -/
theorem Named.borel_answersAt (he : Named P S (tests M.carrier X S) E)
    (h : Base M.carrier X S) (hs : Sections M.carrier X)
    (hm : m ∈ ZFSet.omega) (hb : b ∈ charts M.carrier X S m)
    (hw : ∀ x : P.Generics, Sections (M.extend _ x.property).carrier X) :
    Borel P X m (answersAt S (tuples M.carrier X m) b P.P E) := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ h.mem_X _ hv
  have hb' := trans (charts_mem h.mem_X h.mem_S _ hv) hb
  refine Borel.of_happens (he.toCode.answersAt h.mem_S ht hb') h.mem_X hm fun G hg ↦ ?_
  have hi : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hx := h.lift hi
  have hA := ((configuration_iff h hs).mp he).2 G hg
  have hd := hx.proj (hw ⟨G, hg⟩) (hx.pred hA (.pair (.right .var) (.left .var)))
  refine (hx.read hd hm (h.absolute hx hm ▸ hb)).of_iff fun t ht ↦ ?_
  rw [tuples_ext hi h.mem_X hm] at ht
  rw [he.toCode.happens_answersAt ht]
  simp only [Capture.Trace.unpack_pair, ZFSet.mem_sep]
  exact exists_congr fun z ↦ and_congr_right fun hz ↦ and_iff_right
    (h.domain.pair (h.value hv hb ht) hz)

end TopologyByExample.Forcing.CaptureEvents
