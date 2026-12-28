/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.VariableEvents
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Extension
public import TopologyByExample.Forcing.Capture.Frame.Rank.Pull

/-!
# Names for tests on configurations

Under the section property in the ground, old tests generate the tests
in any extension. Thus the general machinery for names of generated
sets applies. A name can be tested on each of the old charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel ForcingPoset CaptureFrame CaptureVertices CaptureTraces CaptureRank

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {T S X E m b : ZFSet.{u}} {v : ZFSet.{u} → P.ElementName T}

/-- A name for a test can be verified independently at each generic point. -/
theorem configuration_iff (h : Base M.carrier X S) (hs : Sections M.carrier X) :
    Named P S (tests M.carrier X S) E ↔ Code P S E ∧
      ∀ G, ∀ hg : IsGeneric P G, Check (M.extend _ hg).carrier X S (Happens E G) := by
  have he G (hg : IsGeneric P G) :=
    h.generated_extension (W := (M.extend _ hg).carrier) (subset_genericExtension _ hg.one_mem) hs
  constructor
  · refine fun he' ↦ ⟨he'.toCode, fun G hg ↦ ?_⟩
    unfold Check Capture.Trace.Test
    rw [he G hg]
    exact he'.test G hg
  rintro ⟨hc, ht⟩
  exact ⟨hc, fun G hg ↦ by rw [← he G hg]; exact ht G hg⟩

/-- Along a chart one obtains a name for a Borel set of tuples. -/
theorem Named.chart (he : Named P S (tests M.carrier X S) E)
    (h : Base M.carrier X S) (hs : Sections M.carrier X) (hm : m ∈ ZFSet.omega)
    (hb : b ∈ charts M.carrier X S m) :
    Borel P X m (pull P (tuples M.carrier X m) b E) := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have hbv := trans (charts_mem h.mem_X h.mem_S _ hv) hb
  refine Borel.of_happens (pull_code (tuples_mem _ h.mem_X _ hv) hbv he.toCode)
    h.mem_X hm fun G hg ↦ ?_
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hw := h.lift hv
  have hb' := h.absolute hw hm ▸ hb
  refine (hw.read (((configuration_iff h hs).mp he).2 G hg) hm hb').of_iff fun t ht ↦ ?_
  rw [tuples_ext hv h.mem_X hm] at ht
  exact (happens_pull hg ht).symm

/-- A Borel graph makes its open code a name for a configuration test. -/
theorem VariableCode.named (he : VariableCode S v E) (hv : BorelGraph X S v)
    (h : Base M.carrier X S) (hs : Sections M.carrier X) :
    Named P S (tests M.carrier X S) E := by
  refine (configuration_iff h hs).mpr ⟨he.toCode, fun G hg ↦ ?_⟩
  obtain ⟨A, ha, hh⟩ := hv ⟨G, hg⟩
  have hw : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine ((h.lift hw).pred ha (.pair (.left .var) (.right .var))).of_iff fun u hu ↦ ?_
  obtain ⟨hl, hr⟩ := h.domain.projections hu
  exact (hh _ hl _ hr).trans (he.iff ⟨G, hg⟩ u hu).symm

end TopologyByExample.Forcing.CaptureEvents
