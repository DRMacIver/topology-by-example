/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.Ground
public import TopologyByExample.Forcing.CaptureWideModels.Localization
public import TopologyByExample.Forcing.CaptureModels.Present
public import TopologyByExample.Forcing.CaptureSchedule.Covering
public import TopologyByExample.Forcing.CaptureSchedule.Run
import TopologyByExample.Forcing.CaptureFrame.Frame

/-!
# Wide prefix invariants, parameter setup, covering, and stage serving

We supply the `wide := true` counterparts of `CaptureModels/{Present,Ready}.lean`
and `CaptureSchedule/Run.lean`:

1. `WideSource.data`: produces a configuration space `S`, `Base s.middle.carrier s.X S`,
   and `Data s.middle.carrier S s.X (seeds s.middle.carrier s.X S)`.
2. `WidePresent`: the prefix preservation bundle (`sub`, `one`, `ch`, `base`, `gen`,
   `sections`, `reals`, `configurations`) over any extension `V ⊇ s.middle.carrier`.
3. `wide_present_of_data`: builds `WidePresent` from `HasCCC`, `Sections`,
   `LocalizesIn`, and `Capture.Trace.Localizes`.
4. `wide_valid` and `wide_covering`: `Params.Valid V` and `MeagreCoveringEqAleph1In V`
   directly from `WidePresent` via `CaptureIteration.Plan.{valid, covering}`.
5. `wide_serve_graph`: serves any speed or graph-coding request `W ∈ V` from
   `WidePresent`, yielding a `NodeFilter` ultrafilter `U ∈ V` satisfying both
   `Stage graph` and `Measurable S (tests V s.X S)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureTraces CaptureFrame CaptureFormula CaptureModels
open CaptureIteration CaptureIteration.Plan CreatureQSet Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Configuration space and fixed stage parameters over a `WideSource`. -/
abbrev WideSource.Parameters (s : WideSource.{u}) (S : ZFSet.{u}) :=
  Data s.middle.carrier S s.X (seeds s.middle.carrier s.X S)

/-- Existence of a configuration space `S` and fixed stage parameters `D`
for any `WideSource`. -/
theorem WideSource.data (s : WideSource.{u}) :
    ∃ S, Base s.middle.carrier s.X S ∧ Nonempty (s.Parameters S) := by
  have h := s.prepared
  obtain ⟨S, hb⟩ := exists_base h.mem h.reals
  obtain ⟨f, hf, -, hs⟩ := h.indexed
  have hi := hasInjectionIn_of_hasSurjectionIn h.mem aleph1In_mem ⟨f, hf, hs⟩
  obtain ⟨r, hr⟩ := Capture.exists_recoding h.mem h.reals hi h.uncountable
  exact ⟨S, hb, CaptureFormula.data hb.mem_S hb.seeds_mem hr⟩

/-- Alias for `CaptureModels.Present`, collecting all prefix hypotheses needed
to serve prediction and graph-coding requests at a wide iteration stage. -/
abbrev WidePresent (s : WideSource.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (S : ZFSet.{u}) : Prop :=
  Present s.middle.carrier V s.X S

/-- Assemble `WidePresent` at any proper prefix `j ∈ aleph2In s.middle.carrier`
of a wide iteration satisfying `HasCCC`, `Sections`, and both localization
properties. -/
theorem wide_present_of_data (s : WideSource.{u}) {S f j : ZFSet.{u}}
    (hb : Base s.middle.carrier s.X S)
    (J : s.base.Iter f j) (hc : HasCCC s.middle.carrier J.poset)
    (hj : j ∈ aleph2In s.middle.carrier)
    {G : Set ZFSet.{u}} (hg : IsGeneric J.poset G)
    (hsec : Sections (s.middle.extend _ hg).carrier s.X)
    (hloc_in : LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
      s.middle.carrier (s.middle.extend _ hg).carrier)
    (hloc_cfg : ∀ (V' : Set ZFSet.{u}) [TransitiveModel V'],
      V' = (s.middle.extend _ hg).carrier →
      Capture.Trace.Localizes s.middle.carrier V' S (tests V' s.X S)) :
    WidePresent s (s.middle.extend _ hg).carrier S := by
  have hv : s.middle.carrier ⊆ (s.middle.extend _ hg).carrier :=
    subset_genericExtension _ hg.one_mem
  have hb' := hb.lift hv
  exact ⟨hv, ccc_aleph1In_eq _ _ hc hg, wide_prefix_ch J hc s.prepared.ch hj hg,
    hb', generated hb hv hsec, hsec, hloc_in, hloc_cfg _ rfl⟩

/-- Graph-coding parameters stay valid in any `WidePresent` extension. -/
theorem wide_valid (s : WideSource.{u}) {S : ZFSet.{u}}
    (P : Params s.middle.carrier) (hp : WidePresent s V S) :
    P.Valid V :=
  CaptureIteration.Plan.valid P hp.sub hp.one hp.reals

/-- Meagre covering equals `ℵ₁` in any extension satisfying ground localization
and preserving `ω₁` (including the final `ω₂`-length wide iteration extension). -/
theorem wide_covering (s : WideSource.{u})
    (hv : s.middle.carrier ⊆ V) (h₁ : aleph1In V = aleph1In s.middle.carrier)
    (hl : LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
      s.middle.carrier V) :
    MeagreCoveringEqAleph1In V :=
  CaptureIteration.Plan.covering s.prepared.ch hv h₁ hl

/-- Serving any speed or graph-coding request `W ∈ V` from `WidePresent`,
exposing the full `NodeFilter` (including `Narrow.IsUltra`, `Measurable`,
and prediction/coding). -/
theorem wide_serve_graph (s : WideSource.{u}) {S : ZFSet.{u}}
    (D : s.Parameters S) (P : Params s.middle.carrier)
    (hp : WidePresent s V S) {j W : ZFSet.{u}} (hw : W ∈ V) :
    ∃ U ∈ V, Narrow.IsUltra V U ∧
      Stage graph V U (D.token (D.graphs P)) j W ∧
      NodeFilter s.middle.carrier V S (tests V s.X S) U ∧
      (ZFSet.IsFunc ZFSet.omega ZFSet.omega W → Predicting U D.e W (ran D.R)) ∧
      (¬ ZFSet.IsFunc ZFSet.omega ZFSet.omega W → Encode V U (D.graphs P) W) := by
  obtain ⟨U, huM, huU, hst⟩ :=
    D.serve_graph (j := j) hp.sub hp.one hp.gen (hp.base.frame hp.sections)
      (hp.base.stored hp.ch) hp.configurations hw (wide_valid s P hp)
  have hiff := (D.stage_iff hp.sub (D.graphs_mem P) hp.gen
    (hp.base.algebra hp.sections) huM).mp hst
  exact ⟨U, huM, huU, hst, hiff.1, hiff.2.1, hiff.2.2⟩

end TopologyByExample.Forcing.CaptureWideModels
