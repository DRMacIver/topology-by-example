/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.TreeColumn
public import TopologyByExample.Forcing.Capture.Steps.Branch.Values
public import TopologyByExample.Forcing.Capture.Frame.Events.ConfigurationEvents
public import TopologyByExample.Forcing.Capture.Iteration.Basic.BorelLabels
public import TopologyByExample.Forcing.Capture.Signs.Small.Relabel
public import TopologyByExample.Forcing.Capture.Signs.Small.StationSigns
public import TopologyByExample.Forcing.Capture.Steps.Wide.TestTransfer

/-!
# Labels at the guides of a tree

Every name for an element of a ground set is decided by the nodes of some level. The
level is not unique, but the comparison table of a guide relates readings at different
levels, so the label of a name does not depend on the choice. Equality of labels is
equality of the readings on a large set of nodes, and such a set generates a region
marked by the guide. A Borel family of names is one name for a test. The order adds no
tests, so a single level decides the whole family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureTraces CaptureFrame CaptureIteration CaptureSmall TreePoset
open CaptureBranch CaptureGuides CaptureEvents
open CaptureSmall.Germ
open CaptureSmall.Levels (indices index)
open Capture.Trace (unpack_pair Large Algebra Stored inhabited row code row_code Unary Listing
  Frame)

section Reads

variable {V : CTM.{u}} {Ω π S X B T T' F E α β γ f g x y z k n t D p P : ZFSet.{u}}

/-- At the given parameter the array lists the values of the name on the nodes of a level. -/
structure Reads (H : Tall V.carrier Ω π) (S B : ZFSet.{u}) (a : H.poset.ElementName T)
    (α f x : ZFSet.{u}) : Prop where
  /-- The level is below the height. -/
  level : α ∈ Ω
  /-- The values are listed by an array. -/
  array : Array S B f
  /-- The parameter is a configuration. -/
  param : x ∈ S
  /-- Each node of the level decides the value. -/
  value : ∀ n ∈ ZFSet.omega, ∀ G : H.poset.Generics, cone Ω π α n ∈ G.val →
    a.eval G = atLetter f x n

variable {H : Tall V.carrier Ω π} {a b : H.poset.ElementName T}

/-- A node of a higher level reads the value at its projection. -/
theorem Reads.lower (r : Reads H S B a α f x) (hγ : γ ∈ Ω) (h : α ⊆ γ) (hn : n ∈ ZFSet.omega)
    (G : H.poset.Generics) (hg : cone Ω π γ n ∈ G.val) :
    a.eval G = atLetter f x (down π γ α n) := by
  have L := H.levels
  have hd := L.letter hγ r.level h hn
  exact r.value _ hd G (G.property.upward hg (mem_cones L r.level hd)
    (cone_le L (mem_cones L r.level hd) (mem_cone.mpr ⟨hγ, hn, h, rfl⟩)))

/-- Two readings are identified by the guide just when the names agree below a marked region. -/
theorem Reads.same_iff (r : Reads H S B a α f x) (s : Reads H S B b β g y)
    (A : Family V.carrier S B Ω π inhabited D)
    (hc : Levels.Coherent S (indices S B Ω) Ω π D E P) :
    same E (ZFSet.pair α f) (ZFSet.pair β g) x y ↔ ∃ p ∈ H.poset.P, Marks Ω D p ∧
      ∀ G : H.poset.Generics, p ∈ G.val → a.eval G = b.eval G := by
  have L := H.levels
  have key {γ} (hγ : γ ∈ Ω) (hα : α ⊆ γ) (hβ : β ⊆ γ) :
      same E (ZFSet.pair α f) (ZFSet.pair β g) x y ↔ Large (apply D γ) fun l ↦
        atLetter f x (down π γ α l) = atLetter g y (down π γ β l) := by
    have hh := hc.1 _ (index r.level r.array) _ (index s.level s.array) _ r.param _ s.param _ hγ
      (by simpa only [CaptureSmall.Levels.height, unpack_pair] using hα)
      (by simpa only [CaptureSmall.Levels.height, unpack_pair] using hβ)
    simpa only [CaptureSmall.Levels.read, CaptureSmall.Levels.height,
      CaptureSmall.Levels.array, unpack_pair] using hh
  constructor
  · obtain ⟨γ, hγ, hα, hβ⟩ := L.two r.level s.level
    rw [key hγ hα hβ]
    rintro ⟨Y, hY, he⟩
    have hY' : Y ∈ V.carrier := trans (apply_mem A.mem (trans L.indices hγ)) hY
    obtain ⟨k, hk, hh⟩ := (A.ultra _ hγ).witness _ hY
    have hp := generated L hγ hY' hk hh
    refine ⟨_, hp, ⟨γ, hγ, Y, hY, fun l hl ↦ ?_⟩, fun G hG ↦ ?_⟩
    · have hl' := (A.ultra _ hγ).nat hY hl
      exact mem_above.mpr ⟨hγ, hl', fun _ h ↦ h, by rwa [L.refl _ hγ _ hl']⟩
    obtain ⟨l, hl, hc⟩ := generic_cone L G.property hγ
    obtain ⟨δ, hδ, m, hm, h, h'⟩ := (compatible L (mem_cones L hγ hl) hp).mp
      (G.property.compat hc hG)
    rw [r.lower hγ hα hl G hc, s.lower hγ hβ hl G hc]
    exact he _ ((mem_cone.mp h).2.2.2 ▸ (mem_above.mp h').2.2.2)
  rintro ⟨p, hp, ⟨δ, hδ, hm⟩, he⟩
  obtain ⟨ε, hε, hα, hβ⟩ := L.two r.level s.level
  obtain ⟨γ, hγ, hεγ, hδγ⟩ := L.two hε hδ
  have hα' : α ⊆ γ := fun _ h ↦ hεγ (hα h)
  have hβ' : β ⊆ γ := fun _ h ↦ hεγ (hβ h)
  refine (key hγ hα' hβ').mpr ((A.ultra _ hγ).mono (marks_lift L A hp hδ hγ hδγ hm) ?_)
  intro l hl hn
  obtain ⟨G, hg, hG⟩ := exists_generic V H.poset (mem_cones L hγ hl)
  rw [← r.lower hγ hα' hl ⟨G, hg⟩ hG, ← s.lower hγ hβ' hl ⟨G, hg⟩ hG]
  exact he ⟨G, hg⟩ (hg.upward hG hp (cone_le L hp hn))

/-- The nodes of a level give the values of the name recorded in the array. -/
def Entries (P S T F α f : ZFSet.{u}) : Prop :=
  (∀ x ∈ S, ∀ n ∈ ZFSet.omega, atLetter f x n = atLetter f ∅ n) ∧
    ∀ n ∈ ZFSet.omega, atLetter f ∅ n ∈ T ∧
      ∃ p ∈ P, ZFSet.pair α n ∈ p ∧ ZFSet.pair p (atLetter f ∅ n) ∈ F

/-- Entries of an open graph are correct readings at every parameter. -/
theorem Entries.reads (e : Entries H.poset.P S T F α f) (hF : a.Realizes F) (hα : α ∈ Ω)
    (hf : Array S B f) (hx : x ∈ S) : Reads H S B a α f x := by
  refine ⟨hα, hf, hx, fun n hn G hg ↦ ?_⟩
  obtain ⟨-, p, hp, h, he⟩ := e.2 n hn
  rw [e.1 x hx n hn]
  exact (hF.iff G _).mp ⟨p, G.property.upward hg hp (cone_le H.levels hp h), he⟩

/-- Every name for an element of a ground set is read at some level. -/
theorem exists_entries (hs : Stored V.carrier S B) (hB : Algebra S B)
    (hω : ZFSet.omega ∈ B) (hT : T ∈ V.carrier) (hsub : T ⊆ S) (hF : a.Realizes F) :
    ∃ α ∈ Ω, ∃ f, Array S B f ∧ Entries H.poset.P S T F α f := by
  have hP := H.poset.P_mem
  have hF' := hF.code.mem
  obtain ⟨α, hα, h⟩ := H.high (P := fun q ↦ ∃ t ∈ T, ZFSet.pair q t ∈ F) (by zfdef) (by
    intro p hp
    obtain ⟨G, hg, hG⟩ := exists_generic V H.poset hp
    obtain ⟨q, hq, he⟩ := (hF.iff ⟨G, hg⟩ _).mpr rfl
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hG hq
    exact ⟨r, hg.subset hr, hrp, _, a.mem ⟨G, hg⟩, hF.code.down hrq he⟩)
  have hα' := trans H.levels.indices hα
  obtain ⟨g, hg, hgf, hh⟩ := exists_selector_of_definable
    (P := fun n t ↦ ∃ q ∈ H.poset.P, ZFSet.pair α n ∈ q ∧ ZFSet.pair q t ∈ F)
    omega_mem hT (by zfdef) (fun n hn ↦ by
      obtain ⟨q, hq, hn', t, ht, he⟩ := h α hα (fun _ h ↦ h) n hn
      exact ⟨t, ht, q, hq, hn', he⟩)
  have hg' : g ∈ B := by
    refine hs.countable hB hg (CaptureStart.graph_countable omega_mem
      isCountableIn_omega hg hgf) fun z hz ↦ ?_
    obtain ⟨n, hn, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact hB.pair (hB.nat hn) (hsub ht)
  have hl : Listing S B fun _ n t ↦ ZFSet.pair n t ∈ g := by
    refine ⟨Capture.Trace.Read.pred hB hg' (.pair (.var 1) (.var 2)), fun _ _ n hn ↦ ?_⟩
    obtain ⟨t, ht, hu⟩ := hgf.2 n hn
    exact ⟨t, ⟨hsub (ZFSet.pair_mem_prod.mp (hgf.1 ht)).2, ht⟩, fun _ h ↦ hu _ h.2⟩
  obtain ⟨f, hf, he⟩ := array_of_listing hB hω hl
  have val {x} (hx : x ∈ S) {n} (hn : n ∈ ZFSet.omega) : atLetter f x n = apply g n :=
    (apply_eq_of_mem (isFunction_of_isFunc hgf) (he x hx n hn)).symm
  refine ⟨α, hα, f, hf, fun x hx n hn ↦ by rw [val hx hn, val hB.empty hn], fun n hn ↦ ?_⟩
  rw [val hB.empty hn]
  exact ⟨apply_mem_codomain hgf hn, hh n hn⟩

/-- The values of a name of a test are recorded by one test at every high level. -/
theorem exists_level_test (h : Base V.carrier X S) (hs : Sections V.carrier X)
    (hCH : CHIn V.carrier) {E : ZFSet.{u}} (he : Named H.poset S (tests V.carrier X S) E) :
    ∃ α ∈ Ω, ∀ β ∈ Ω, α ⊆ β → ∃ g ∈ tests V.carrier X S, ∀ t ∈ S, ∀ n ∈ ZFSet.omega, ∀ y ∈ S,
      ∀ G : H.poset.Generics, cone Ω π β n ∈ G.val →
        (ZFSet.pair (ZFSet.pair t n) y ∈ g ↔ ZFSet.pair t y ∈ eval S E G.val) := by
  have hB := h.algebra hs
  have hst := h.stored hCH
  have hd {G} (hg : IsGeneric H.poset G) : eval S E G ∈ tests V.carrier X S := by
    have ht := ((configuration_iff h hs).mp he).2 G hg
    unfold Check Capture.Trace.Test at ht
    rwa [(H.fixed hg).tests_eq h hs] at ht
  obtain ⟨α, hα, hh⟩ := H.values h.mem_S he.toCode hst.tests (fun _ hy ↦ hB.sub hy) fun _ ↦ hd
  refine ⟨α, hα, fun β hβ hαβ ↦ ?_⟩
  obtain ⟨g, hg, hgf, hr⟩ := hh β hβ hαβ
  have gB {n} (hn : n ∈ ZFSet.omega) : apply g n ∈ tests V.carrier X S :=
    apply_mem_codomain hgf hn
  let Γ n z := ∃ t ∈ S, ∃ y ∈ S, z = ZFSet.pair (ZFSet.pair t n) y ∧ ZFSet.pair t y ∈ apply g n
  have hS := h.mem_S
  have hU := hst.union omega_mem isCountableIn_omega (Γ := Γ)
    (by unfold Γ; zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]) (by
      intro n hn
      have hn' := hB.nat hn
      have := gB hn
      have hh : Unary S (tests V.carrier X S) (Γ n) := by unfold Γ; trace_def hB
      exact hh.test)
  refine ⟨_, hU, fun t ht n hn y hy G hG ↦ ?_⟩
  rw [hr n hn _ G.property hG, ZFSet.mem_sep,
    and_iff_right (h.domain.pair (h.domain.pair ht (hB.nat hn)) hy)]
  refine ⟨?_, fun e ↦ ⟨n, hn, t, ht, y, hy, rfl, e⟩⟩
  rintro ⟨n', -, t', -, y', -, e, hh⟩
  obtain ⟨e', rfl⟩ := ZFSet.pair_inj.mp e
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
  exact hh

/-- One level reads all members of a Borel family of names. -/
theorem exists_family_reads (h : Base V.carrier X S) (hs : Sections V.carrier X)
    (hCH : CHIn V.carrier) (hsub : T ⊆ S) {v : ZFSet.{u} → H.poset.ElementName T}
    (hv : VariableFamily S v) (hb : BorelGraph X S v) :
    ∃ α ∈ Ω, ∃ f, ∀ t ∈ S, Reads H S (tests V.carrier X S) (v t) α f t := by
  have hB := h.algebra hs
  obtain ⟨E, he⟩ := hv.events h.mem_S h.domain
  obtain ⟨α, hα, hh⟩ := exists_level_test (H := H) h hs hCH (he.named hb h hs)
  obtain ⟨g, hg, hh⟩ := hh α hα fun _ h ↦ h
  have val {t n y} (ht : t ∈ S) (hn : n ∈ ZFSet.omega) (hy : y ∈ S) (G : H.poset.Generics)
      (hG : cone Ω π α n ∈ G.val) :
      ZFSet.pair (ZFSet.pair t n) y ∈ g ↔ (v t).eval G = y := by
    rw [hh t ht n hn y hy G hG, eval, ZFSet.mem_sep, and_iff_right (h.domain.pair ht hy)]
    exact he.pair h.domain G ht hy
  have hl : Listing S (tests V.carrier X S) fun t n y ↦ ZFSet.pair (ZFSet.pair t n) y ∈ g := by
    refine ⟨Capture.Trace.Read.pred hB hg (.pair (.pair (.var 0) (.var 1)) (.var 2)),
      fun t ht n hn ↦ ?_⟩
    obtain ⟨G, hG, hc⟩ := exists_generic V H.poset (mem_cones H.levels hα hn)
    have hm := hsub ((v t).mem ⟨G, hG⟩)
    exact ⟨_, ⟨hm, (val ht hn hm ⟨G, hG⟩ hc).mpr rfl⟩, fun y ⟨hy, e⟩ ↦
      ((val ht hn hy ⟨G, hG⟩ hc).mp e).symm⟩
  obtain ⟨f, hf, hh⟩ := array_of_listing hB (h.frame hs).naturals hl
  refine ⟨α, hα, f, fun t ht ↦ ⟨hα, hf, ht, fun n hn G hG ↦ ?_⟩⟩
  exact (val ht hn (hf.name ht hn) G hG).mp (hh t ht n hn)

/-- A label computed by the tables of a guide from the readings at some level. -/
def TreeLabel (S B Ω P T A E Q s w c k F y : ZFSet.{u}) : Prop :=
  y ∈ S ∧ ∃ α ∈ Ω, ∃ f, Array S B f ∧ Entries P S T F α f ∧
    Tagged S A E Q s w c k (ZFSet.pair α f) ∅ y

variable {N : Program.Device.{u}} {w q J R U Z i : ZFSet.{u}}
  (p : Rule.Stations V.carrier N S X B Ω π w q J R) (F' : Frame V.carrier S X B)
  (hs : Stored V.carrier S B) (A : Family V.carrier S B Ω π inhabited (restrict R Ω))
  (hk : k ∈ S)

include F' hs A hk

omit hk in
/-- A constant reading takes its value in the alphabet. -/
theorem Entries.fixed_mem {P : ZFSet.{u}} (L : Levels V.carrier Ω π)
    (e : Entries P S T F α f) (hα : α ∈ Ω)
    (hf : Array S B f) (hy : y ∈ S) (h : fixed p.Q (ZFSet.pair α f) ∅ y) : y ∈ T := by
  have a := F'.alg
  have hh := (p.station F' hs L A hα a.empty).fixed_spec hf a.empty hy h
  obtain ⟨n, rfl⟩ := hh.exists
  exact (e.2 _ (zfNat_mem_omega n)).1

/-- The tables of a guide on the tree satisfy the law of labels. -/
theorem treeLabelLaw (hT : T ∈ V.carrier) (hsub : T ⊆ S) (hclear : ∀ t ∈ T, ¬ HasTag k t)
    (hold : T ⊆ T') (hnew : ∀ t ∈ S, HasTag k t → t ∈ T')
    (hU : ∀ p, p ∈ U ↔ p ∈ H.poset.P ∧ Marks Ω (restrict R Ω) p)
    (hz : ∀ F ∈ V.carrier, F ⊆ ZFSet.prod H.poset.P T → ∀ y ∈ T', LabelAt Z i F y ↔
      TreeLabel S B Ω H.poset.P T (indices S B Ω) p.E p.Q p.s w p.c k F y) :
    LabelLaw H.poset T T' U Z i := by
  have L := H.levels
  have hB := F'.alg
  have hA {α f} (hα : α ∈ Ω) (hf : Array S B f) := index hα hf
  have label {a : H.poset.ElementName T} {F y} (hF : a.Realizes F) (hy : y ∈ T')
      (h : LabelAt Z i F y) := (hz F hF.code.mem hF.code.sub y hy).mp h
  constructor
  · intro a F hF
    obtain ⟨α, hα, f, hf, e⟩ := exists_entries hs hB F'.naturals hT hsub hF
    obtain ⟨y, ⟨hy, hl⟩, -⟩ := p.book.tagged F' hk (hA hα hf) hB.empty
    have hm : y ∈ T' := by
      rcases hl with h | ⟨-, h⟩
      · exact hold (e.fixed_mem p F' hs A L hα hf hy h)
      exact hnew y hy h.hasTag
    exact ⟨y, hm, (hz F hF.code.mem hF.code.sub y hm).mpr ⟨hy, α, hα, f, hf, e, hl⟩⟩
  · intro a b F G hF hG y hy hl z hz' hl'
    obtain ⟨hyS, α, hα, f, hf, e, ht⟩ := label hF hy hl
    obtain ⟨hzS, β, hβ, g, hg, e', ht'⟩ := label hG hz' hl'
    have hh := (e.reads hF hα hf hB.empty).same_iff (e'.reads hG hβ hg hB.empty) A p.coherent
    have he : y = z ↔ same p.E (ZFSet.pair α f) (ZFSet.pair β g) ∅ ∅ := by
      constructor
      · rintro rfl
        exact p.book.same_of_tagged (hA hα hf) (hA hβ hg) hB.empty hB.empty hyS
          (fun h ↦ hclear _ (e.fixed_mem p F' hs A L hα hf hyS h))
          (fun h ↦ hclear _ (e'.fixed_mem p F' hs A L hβ hg hyS h)) ht ht'
      · intro h
        exact (p.book.tagged F' hk (hA hβ hg) hB.empty).unique ⟨hyS, p.book.same_tagged hB
          (hA hα hf) (hA hβ hg) hB.empty hB.empty hyS h ht⟩ ⟨hzS, ht'⟩
    rw [he, hh]
    simp only [hU, and_assoc]
  intro a F hF y hy hl t hconst
  obtain ⟨hyS, α, hα, f, hf, e, ht⟩ := label hF hy hl
  have r := e.reads hF hα hf hB.empty
  have hv n : seq f ∅ n = t := by
    obtain ⟨G, hG, hc⟩ := exists_generic V H.poset (mem_cones L hα (zfNat_mem_omega n))
    exact (r.value _ (zfNat_mem_omega n) ⟨G, hG⟩ hc).symm.trans (hconst ⟨G, hG⟩)
  have htS : t ∈ S := hv 0 ▸ hf.seq_mem hB.empty 0
  let u := p.station F' hs L A hα hk
  exact (u.unique hf hB.empty).unique ⟨hyS, ht⟩
    ⟨htS, u.constant hf hB.empty htS (.of_forall hv)⟩

/-- One level reads a Borel family of names, so its labels form a Borel family. -/
theorem treeBorelLabels (h : Base V.carrier X S) (hs' : Sections V.carrier X)
    (hCH : CHIn V.carrier) (hB : B = tests V.carrier X S) (hsub : T ⊆ S)
    (hz : ∀ F ∈ V.carrier, F ⊆ ZFSet.prod H.poset.P T → ∀ y ∈ T', LabelAt Z i F y ↔
      TreeLabel S B Ω H.poset.P T (indices S B Ω) p.E p.Q p.s w p.c k F y) :
    BorelLabels H.poset X S T T' Z i := by
  subst hB
  intro v C hC hv hb l hl
  have a := F'.alg
  obtain ⟨α, hα, g, hr⟩ := exists_family_reads h hs' hCH hsub ⟨C, hC, hv⟩ hb
  have hg := (hr ∅ a.empty).array
  have hi := index hα hg
  have hd := p.book.graph_test F' hs hk hi
  refine ⟨_, hd.test, fun t ht z hzS ↦ ?_⟩
  refine (row_code h.domain ht hzS).trans ?_
  have hF := hv t ht
  obtain ⟨hy, he⟩ := hl t ht
  obtain ⟨hyS, β, hβ, f, hf, e, hh⟩ := (hz _ hF.code.mem hF.code.sub _ hy).mp he
  have hs := ((e.reads hF hβ hf a.empty).same_iff (hr t ht) A p.coherent).mpr
    ⟨_, H.poset.one_mem_P, marks_top H.levels A, fun _ _ ↦ rfl⟩
  have hh' := p.book.same_tagged a (index hβ hf) hi a.empty ht hyS hs hh
  exact ⟨fun hz' ↦ (p.book.tagged F' hk hi ht).unique ⟨hyS, hh'⟩ ⟨hzS, hz'⟩, fun hz' ↦ hz' ▸ hh'⟩

end Reads

namespace TreeColumn

variable {M V : CTM.{u}} {c : ColumnSetup M} {i W R U I e η Z F y : ZFSet.{u}}
  {H : Data V.carrier (aleph1In V.carrier) U}

/-- The formula for the entries computes labels with the tables of the guide. -/
theorem entry_iff {T : ZFSet.{u}} (p : TreeColumn c H i W R) (hη : η ∈ aleph1In M.carrier)
    (h : Prefix M V c.X c.S) (q : Rule.Stations V.carrier c.spec.device c.S c.X
      (tests V.carrier c.X c.S) (aleph1In V.carrier) (apply U (aleph1In V.carrier))
      c.spec.w c.spec.q (c.atGuide i (apply c.spec.w η)) (apply R η)) :
    TreeEntry V.carrier H.poset.P c.S (tests V.carrier c.X c.S) T (aleph1In V.carrier)
      c.spec.w e i R η F y ↔
    TreeLabel c.S (tests V.carrier c.X c.S) (aleph1In V.carrier) H.poset.P T
      (indices c.S (tests V.carrier c.X c.S) (aleph1In V.carrier)) q.E q.Q q.s c.spec.w q.c
      (tag c.spec.w e i (apply c.spec.w η)) F y := by
  have hσ : apply (apply R η) (aleph1In V.carrier) ∈ V.carrier :=
    apply_mem (apply_mem p.mem (h.sub (trans aleph1In_mem hη))) aleph1In_mem
  unfold TreeEntry TreeLabel
  simp only [Rule.stampLabel_iff hσ q.stamp_eq]
  refine and_congr_right fun _ ↦ exists_congr fun α ↦ and_congr_right fun _ ↦
    exists_congr fun f ↦ ?_
  exact ⟨fun ⟨a, b, d, e, l⟩ ↦ ⟨⟨a, b⟩, ⟨d, e⟩, l⟩, fun ⟨⟨a, b⟩, ⟨d, e⟩, l⟩ ↦ ⟨a, b, d, e, l⟩⟩

variable (p : TreeColumn c H i W R) (h : Prefix M V c.X c.S)
  (he : e ∈ M.carrier) (hin : IsInjection I (aleph1In M.carrier) e)
  (hi' : i ∈ M.carrier) (hsub : i ⊆ I) (hi : i ∈ I) (hη : η ∈ aleph1In M.carrier)
  (hz : ∀ F ∈ V.carrier, F ⊆ ZFSet.prod H.poset.P
    (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
      LabelAt Z η F y ↔ TreeEntry V.carrier H.poset.P c.S (tests V.carrier c.X c.S)
        (stagePool c.S c.spec.w e (insert i i)) (aleph1In V.carrier) c.spec.w e i R η F y)

include p h he hin hi' hi hη hz

include hsub in
/-- Labels at a guide compare names on the regions marked by that guide. -/
theorem labelLaw : LabelLaw H.poset (stagePool c.S c.spec.w e (insert i i))
    (stagePool c.S c.spec.w e i) (apply W η) Z η := by
  obtain ⟨q⟩ := p.stations η hη
  have f := h.base.frame h.sections
  have hg := f.vertex (apply_mem_codomain c.spec.distinct.1 hη)
  have hk := tag.mem f c.spec.distinct hin hi hg
  have hT := h.sub (FreshPool.mem c.base.mem_S c.spec.vertices he (insert_mem hi' hi'))
  refine treeLabelLaw q f (h.base.stored h.ch) (p.family h hη) hk hT
    (fun _ ht ↦ (mem_freshPool.mp ht).1) (fun _ ↦ stagePool.fresh hg)
    (FreshPool.anti (Plan.sub_succ i)) (fun _ ↦ stagePool.here c.spec.distinct hin hsub hi)
    (fun r ↦ ?_) fun F hF hs y hy ↦ (hz F hF hs y hy).trans (p.entry_iff hη h q)
  rw [p.record η hη]
  have hr := p.rows (h.one.symm ▸ hη)
  exact @hr r

omit he hi' in
/-- Labels at a guide preserve joint measurability of families of names. -/
theorem borelLabels : BorelLabels H.poset c.X c.S (stagePool c.S c.spec.w e (insert i i))
    (stagePool c.S c.spec.w e i) Z η := by
  obtain ⟨q⟩ := p.stations η hη
  have f := h.base.frame h.sections
  have hg := f.vertex (apply_mem_codomain c.spec.distinct.1 hη)
  exact treeBorelLabels q f (h.base.stored h.ch) (p.family h hη)
    (tag.mem f c.spec.distinct hin hi hg) h.base h.sections h.ch rfl
    (fun _ ht ↦ (mem_freshPool.mp ht).1)
    fun F hF hs y hy ↦ (hz F hF hs y hy).trans (p.entry_iff hη h q)

end TreeColumn

end TopologyByExample.Forcing.CaptureWide
