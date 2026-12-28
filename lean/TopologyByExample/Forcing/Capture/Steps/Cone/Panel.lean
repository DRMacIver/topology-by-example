/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.CountableLists
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored
public import TopologyByExample.Forcing.Capture.Frame.Formula.Panel
public import TopologyByExample.Forcing.Capture.Steps.Cone.Lists

/-!
# A family of guides covering a positive cone

The tests of the configuration space already code all the possible
requests. Under CH we can index these by the first uncountable ordinal.
One family then contains a guide through each condition and a guide
witnessing each jointly positive test at every finite arity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureFrame
open Capture.Trace (Large TestGuide Scheme Read)
open CaptureFormula (OnTests Scales limits_of_sub lists_iff)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X S n U A K Ω W p : ZFSet.{u}} {Γ : ZFSet.{u} → ZFSet.{u} → Prop}
variable (C : PositiveCone V X n)

/-- The semantic properties required of the indexed guides on a cone. -/
structure Panel (C : PositiveCone V X n) (M : Set ZFSet.{u}) [TransitiveModel M]
    (Ω W : ZFSet.{u}) : Prop where
  /-- The whole indexed family belongs to the model. -/
  mem : W ∈ V
  /-- Each selected family of conditions is a guide. -/
  guide : ∀ η ∈ Ω, C.Guide (apply W η)
  /-- Every guide has discrepancy lists. -/
  captures : ∀ η ∈ Ω, C.Captures M (apply W η)
  /-- Each condition belongs to some guide in the family. -/
  covers : ∀ p ∈ C.poset.P, ∃ η ∈ Ω, p ∈ apply W η
  /-- Some guide makes the answer to a given jointly positive test positive. -/
  positive : ∀ m ∈ ZFSet.omega.{u}, ∀ R, BorelPair V X m n R →
    JointPositive V X m n (fun x z ↦ z ∈ C.base ∧ R x z) →
      ∃ η ∈ Ω, Positive V X m (ZFSet.sep (fun x ↦ Large (apply W η) (R x)) (tuples V X m))

/-- The filter requirements on the configuration algebra imply both cone requirements. -/
theorem of_onTests (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X)
    (hk : Scales M A K) (hu : U ∈ V)
    (hv : OnTests V S (tests V X S) C.base C.poset.P A K U) :
    C.Guide U ∧ C.Captures M U := by
  have hd := h.tuple_borel hs C.arity C.base_borel
  have hg : TestGuide V S (tests V X S) C.base C.accepts (fun _ _ ↦ True) U :=
    ⟨hv.1, hu, (limits_of_sub (h.algebra hs)
      (fun _ hA _ hz ↦ (h.algebra hs).sub hd (hv.1.sub _ hA hz))).mp hv.2.2.1,
      fun _ hA ↦ positive_mono (C.pos (hv.2.1 hA))
        fun _ hz ↦ ZFSet.mem_sep.mpr ⟨hv.1.sub _ hA hz, hz⟩,
      fun _ _ ↦ ⟨_, hv.1.univ, fun _ _ ↦ trivial⟩⟩
  have hguide := C.guide_of_testGuide h hs hg
  exact ⟨hguide, C.captures_of_lists hmv h hs hguide ((lists_iff hmv hk).mp hv.2.2.2)⟩

/-- The guide completion theorem supplies witnesses for the internal formula. -/
theorem onTests_for (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X)
    (hf : FreshSections V X) (hc : CHIn V) (hl : Localizes M V X) (hk : Scales M A K)
    (hΓ : Scheme S (tests V X S) C.accepts Γ) :
    ∃ U ∈ V, OnTests V S (tests V X S) C.base C.poset.P A K U ∧ ∀ x ∈ S, Large U (Γ x) := by
  obtain ⟨I, hi⟩ := C.presents
  obtain ⟨U, hu, ht⟩ := (C.countableCover h hs).guide hmv (h.frame hs) (h.stored hc)
    (C.positivity h hs hf) hi (h.localizes hmv hl) hΓ
  have hg := C.guide_of_testGuide h hs hu
  exact ⟨U, hu.mem, ⟨hu.toTestFilter, fun _ h ↦ hg.filter.subset h,
    (limits_of_sub (h.algebra hs) (fun _ hA _ hz ↦ (h.algebra hs).sub (hu.test hA) hz)).mpr
      hu.limits, (lists_iff hmv hk).mpr ht⟩, hu.initial⟩

/-- The constant family requesting one condition. -/
theorem constant_scheme (h : Base V X S) (hs : Sections V X) (hp : p ∈ C.poset.P) :
    Scheme S (tests V X S) C.accepts (fun _ z ↦ z ∈ p) :=
  ⟨Read.pred (h.algebra hs) (h.tuple_borel hs C.arity (C.borel_of_mem hp)) (.var 1),
    fun _ _ ↦ positive_mono (C.pos hp) fun _ hz ↦
      ZFSet.mem_sep.mpr ⟨C.sub hp hz, fun _ _ ↦ hz⟩⟩

/-- Decode an internal family of guides in any extension with the stated hypotheses. -/
theorem panel_of (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X)
    (hf : FreshSections V X) (hc : CHIn V) (hl : Localizes M V X) (hk : Scales M A K)
    (hw : W ∈ V) (ho : Ω ∈ V)
    (hw' : CaptureFormula.Panel V S (tests V X S) C.base C.poset.P A K Ω W) :
    C.Panel M Ω W := by
  have hg η (hη : η ∈ Ω) := C.of_onTests hmv h hs hk (apply_mem hw (trans ho hη)) (hw'.1 η hη)
  have pick {Γ} (hΓ : Scheme S (tests V X S) C.accepts Γ) :
      ∃ η ∈ Ω, ∀ x ∈ S, Large (apply W η) (Γ x) := by
    obtain ⟨U, hu, hv, hh⟩ := C.onTests_for hmv h hs hf hc hl hk hΓ
    exact hw'.realizes (h.algebra hs) (h.tuple_borel hs C.arity C.base_borel) hΓ.test hu hv hh
  refine ⟨hw, fun _ h ↦ (hg _ h).1, fun _ h ↦ (hg _ h).2, ?_, ?_⟩
  · intro p hp
    obtain ⟨η, hη, ht⟩ := pick (C.constant_scheme h hs hp)
    obtain ⟨q, hq, hh⟩ := ht _ h.domain.empty
    have hu := (hg η hη).1.filter
    exact ⟨η, hη, hu.upward hq hp ((C.le_iff (hu.subset hq) hp).mpr fun _ hz ↦ hh _ hz)⟩
  intro m hm R hr hp
  obtain ⟨A, ha, hpos, Γ, hΓ, hh⟩ := C.request_scheme h hs hf hm hr hp
  obtain ⟨η, hη, ht⟩ := pick hΓ
  refine ⟨η, hη, positive_mono hpos fun x hx ↦ ?_⟩
  have hx' := borel_sub C.ground (trans omega_mem hm) ha hx
  obtain ⟨D, hd, hd'⟩ := ht x (h.tuples_sub hm hx')
  exact ZFSet.mem_sep.mpr ⟨hx', D, hd, fun z hz ↦
    hh x hx z (C.sub ((hg η hη).1.filter.subset hd) hz) (hd' z hz)⟩

/-- CH suffices for indexing all requests, simultaneously at all arities. -/
theorem panel_formula (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X)
    (hf : FreshSections V X) (hc : CHIn V) (hl : Localizes M V X) (hk : Scales M A K) :
    ∃ W ∈ V, CaptureFormula.Panel V S (tests V X S) C.base C.poset.P A K (aleph1In V) W := by
  obtain ⟨U, hu, hv, -⟩ := C.onTests_for hmv h hs hf hc hl hk
    (C.constant_scheme h hs C.poset.one_mem_P)
  have ht := h.stored hc
  exact CaptureFormula.exists_panel ht.domain ht.tests C.base_mem C.poset.P_mem
    (hmv hk.widths.mem) (hmv hk.sizes.mem) aleph1In_mem ht.size hu hv

/-- There is a family of guides indexed by the first uncountable ordinal. -/
theorem exists_panel (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X)
    (hf : FreshSections V X) (hc : CHIn V) (hl : Localizes M V X) :
    ∃ W, C.Panel M (aleph1In V) W := by
  obtain ⟨A, K, hk⟩ := CaptureFormula.scales M
  obtain ⟨W, hw, hw'⟩ := C.panel_formula hmv h hs hf hc hl hk
  exact ⟨_, C.panel_of hmv h hs hf hc hl hk hw aleph1In_mem hw'⟩

end TopologyByExample.Forcing.PositiveCone
