/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.SubsetCodes
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Support
public import TopologyByExample.Forcing.RandomGuess.Coordinate
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic
public import TopologyByExample.Forcing.Boolean.GuidedIter.GoodParameters
public import TopologyByExample.Forcing.Capture.Steps.Wide.PrefixPool
public import TopologyByExample.Forcing.Capture.Signs.Models.ExamCodes
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.MasterPattern
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Determines

/-!
# Values of names along a pattern of an elementary submodel

Let `K` be an elementary submodel containing two orders `P` and `Q`, and let `t` be a
pattern that meets every dense subset of `Q` in `K`. A name in `K` for a subset of `S`
over the product of the two orders becomes a name over `P` once a suitable part of `t`
is fixed, and both the part and the new name belong to `K`. So the value of the
original name at a pair of generic filters lies in the generic submodel for `P`, for
every generic filter on `Q` which contains that part of `t`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Elementary CaptureEvents CaptureLocate

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {θ K S B E F t y : ZFSet.{u}}

/-- Membership of a nested pair is a bounded formula. -/
private theorem pure_pair₂ (a b y f : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ y) ∈ ρ f := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ r ∈ ρ f, ∃ A ∈ r, ∃ w ∈ A,
      w = ZFSet.pair (ρ a) (ρ b) ∧ r = ZFSet.pair w (ρ y) := by pure_delta0
  refine h.of_iff fun ρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨r, hr, -, -, w, -, rfl, rfl⟩
    exact hr
  exact ⟨_, h, _, ZFSet.mem_pair.mpr (.inl rfl), _, ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩

/-- The part of `t` in `K` meets every dense subset of `Q` belonging to `K`. -/
def MeetsDense (Q : ForcingPoset M.carrier) (K t : ZFSet.{u}) : Prop :=
  ∀ D ∈ K, Q.IsDense D → ∃ y ∈ D, y ∈ K ∧ y ⊆ t

/-- Below every condition of `Q` the name `E` can be replaced by a name over `P`. -/
def Readable (P Q : ForcingPoset M.carrier) (S B E : ZFSet.{u}) : Prop :=
  ∀ q ∈ Q.P, ∃ y, Q.Le y q ∧ ∃ F, Named P S B F ∧ Reads P Q S E F y

/-- Forcing for a product, with the quantifiers over the two orders separated. -/
private theorem forces_prod {p w z : ZFSet.{u}} :
    CaptureEvents.Forces (prodPoset P Q) E (ZFSet.pair p w) z ↔
      ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → ∀ v ∈ Q.P, ZFSet.pair v w ∈ Q.le →
        ∃ q' ∈ P.P, ZFSet.pair q' q ∈ P.le ∧ ∃ v' ∈ Q.P, ZFSet.pair v' v ∈ Q.le ∧
          ZFSet.pair (ZFSet.pair q' v') z ∈ E := by
  constructor
  · intro h q hq hqp v hv hvw
    obtain ⟨r, hr, hl, ha⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hq, hv⟩)
      (prodPoset_le_iff.mpr ⟨hqp, hvw⟩)
    obtain ⟨q', hq', v', hv', rfl⟩ := ZFSet.mem_prod.mp hr
    obtain ⟨h₁, h₂⟩ := prodPoset_le_iff.mp hl
    exact ⟨q', hq', h₁, v', hv', h₂, ha⟩
  intro h r hr hl
  obtain ⟨q, hq, v, hv, rfl⟩ := ZFSet.mem_prod.mp hr
  obtain ⟨h₁, h₂⟩ := prodPoset_le_iff.mp hl
  obtain ⟨q', hq', h₁, v', hv', h₂, ha⟩ := h q hq h₁ v hv h₂
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hq', hv'⟩, prodPoset_le_iff.mpr ⟨h₁, h₂⟩, ha⟩

/-- A readable name in `K` has a reading in `K`, on a part of the pattern in `K`. -/
theorem exists_frozen (h : ElemModel M.carrier θ K) (hP : P.P ∈ K) (hPl : P.le ∈ K)
    (hQ : Q.P ∈ K) (hQl : Q.le ∈ K) (hS : S ∈ K) (hE : E ∈ K) (hr : Readable P Q S B E)
    (ht : MeetsDense Q K t) :
    ∃ y ∈ K, y ∈ Q.P ∧ y ⊆ t ∧ ∃ F ∈ K, Named P S B F ∧ Reads P Q S E F y := by
  let R p w z := ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → ∀ v ∈ Q.P, ZFSet.pair v w ∈ Q.le →
    ∃ q' ∈ P.P, ZFSet.pair q' q ∈ P.le ∧ ∃ v' ∈ Q.P, ZFSet.pair v' v ∈ Q.le ∧
      ZFSet.pair (ZFSet.pair q' v') z ∈ E
  let D := ZFSet.sep (fun y ↦ ∀ w ∈ Q.P, ZFSet.pair w y ∈ Q.le → ∀ p ∈ P.P, ∀ z ∈ S,
    (R p w z ↔ R p y z)) Q.P
  have hD : D ∈ K := by
    simp only [D, R, iff_def]
    generalize P.P = A at *
    generalize P.le = B at *
    generalize Q.P = A' at *
    generalize Q.le = B' at *
    elem_sep_mem [pure_pair₂]
  have hdense : Q.IsDense D := by
    intro q hq
    obtain ⟨y, hy, F, -, hF⟩ := hr q hq
    have hyQ := hy.mem_left
    refine ⟨y, ZFSet.mem_sep.mpr ⟨hyQ, fun w hw hwy p hp z hz ↦ ?_⟩, hy⟩
    exact forces_prod.symm.trans ((hF w hw hwy p hp z hz).trans
      ((hF y hyQ (.refl hyQ) p hp z hz).symm.trans forces_prod))
  obtain ⟨y, hyD, hyK, hyt⟩ := ht D hD hdense
  obtain ⟨hyQ, hstab⟩ := ZFSet.mem_sep.mp hyD
  let F := ZFSet.sep (fun r ↦ ∃ p ∈ P.P, ∃ z ∈ S, r = ZFSet.pair p z ∧ R p y z)
    (ZFSet.prod P.P S)
  have hF : F ∈ K := by
    have hA := h.prod_mem hP hS
    simp only [F, R]
    generalize ZFSet.prod P.P S = B₀ at *
    generalize P.P = A at *
    generalize P.le = B at *
    generalize Q.P = A' at *
    generalize Q.le = B' at *
    elem_sep_mem [pure_pair₂]
  obtain ⟨y₁, hy₁, F₁, hc, hF₁⟩ := hr y hyQ
  have hy₁Q := hy₁.mem_left
  have hiff {p z : ZFSet.{u}} (hp : p ∈ P.P) (hz : z ∈ S) :
      ZFSet.pair p z ∈ F ↔ CaptureEvents.Forces P F₁ p z := by
    have h₁ : ZFSet.pair p z ∈ F ↔ R p y z := by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, _, _, _, _, he, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h
      exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hz⟩, p, hp, z, hz, rfl, h⟩
    exact h₁.trans ((hstab y₁ hy₁Q hy₁ p hp z hz).symm.trans (forces_prod.symm.trans
      (hF₁ y₁ hy₁Q (.refl hy₁Q) p hp z hz)))
  have hcode : Code P S F := by
    refine ⟨h.inside hF, ZFSet.sep_subset, fun p q z hqp ha ↦ ?_⟩
    obtain ⟨hp, hz⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp ha).1
    exact (hiff hqp.mem_left hz).mpr (((hiff hp hz).mp ha).mono hqp)
  have hnamed : Named P S B F := by
    refine ⟨hcode, fun G hg ↦ ?_⟩
    have he : eval S F G = eval S F₁ G := by
      ext z
      rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep]
      refine and_congr_right fun hz ↦ ⟨fun ⟨p, hp, ha⟩ ↦ ?_, fun ⟨p, hp, ha⟩ ↦ ?_⟩
      · exact ((hiff (hg.subset hp) hz).mp ha).truth hc.mem (trans (h.inside hS) hz) hg hp
      exact ⟨p, hp, (hiff (hg.subset hp) hz).mpr (hc.toCode.forces ha)⟩
    exact he ▸ hc.test G hg
  refine ⟨y, hyK, hyQ, hyt, F, hF, hnamed, fun w hw hwy p hp z hz ↦ ?_⟩
  have h₁ : CaptureEvents.Forces (prodPoset P Q) E (ZFSet.pair p w) z ↔
      CaptureEvents.Forces P F₁ p z :=
    forces_prod.trans ((hstab w hw hwy p hp z hz).trans
      ((hstab y₁ hy₁Q hy₁ p hp z hz).symm.trans (forces_prod.symm.trans
        (hF₁ y₁ hy₁Q (.refl hy₁Q) p hp z hz))))
  refine h₁.trans ⟨fun hf ↦ hcode.forces ((hiff hp hz).mpr hf), fun hf q hq hqp ↦ ?_⟩
  obtain ⟨r, hr', hrq, ha⟩ := hf q hq hqp
  obtain ⟨u, hu, hur, hau⟩ := (hiff hr' hz).mp ha r hr' (.refl hr')
  exact ⟨u, hu, hur.trans hrq, hau⟩

/-- The value of a code in `K` belongs to the generic submodel. -/
theorem Elementary.ForcingModel.eval_mem {G : Set ZFSet.{u}} (h : ForcingModel P θ K)
    (hk : IsCountableIn M.carrier K) (hc : HasCCC M.carrier P) (hg : IsGeneric P G)
    (hS : S ∈ K) (hF : F ∈ K) : eval S F G ∈ genericSubmodel P K G := by
  have hm : PPointLimit.Model M.carrier θ K :=
    ⟨h.mem, h.regular, h.large, (h.toCountable hk).toIsCountableElemSubmodel⟩
  have el := h.lift hc hg
  have hSL := RandomGuess.sub_extend hm h.one hg.one_mem hg hS
  have hFL := RandomGuess.sub_extend hm h.one hg.one_mem hg hF
  have hgL := RandomGuess.genericSet_extend hm h.one hg.one_mem h.points hg
  have he : eval S F G = ZFSet.sep (fun z ↦ ∃ p ∈ genericSet P G, ZFSet.pair p z ∈ F) S := by
    ext z
    rw [eval, ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun p ↦
      and_congr_left fun _ ↦ (mem_genericSet hg.subset).symm
  rw [he]
  generalize genericSet P G = g at *
  elem_sep_mem

namespace CaptureIteration.Plan

open CaptureWide CapturePatterns CaptureProjection CaptureFrame CaptureSmall
open CaptureSmall.Germ CaptureSmall.Program

variable {C : Plan M.carrier true} {i j f s X T A x k : ZFSet.{u}} {I : C.Iter f i}
  {J : C.Iter f j}

/-- A partial assignment which is generic over the elementary submodel `K` at every cut
belonging to `K`. -/
structure Master (C : Plan M.carrier true) (θ K t : ZFSet.{u}) : Prop where
  /-- The submodel is elementary. -/
  model : ElemModel M.carrier θ K
  /-- The set of coordinates belongs to the submodel. -/
  coords : C.κ ∈ K
  /-- The set of patterns belongs to the submodel. -/
  patterns : patterns M.carrier C.κ C.B true ∈ K
  /-- The assignment is a pattern. -/
  pattern : t ∈ CapturePatterns.patterns M.carrier C.κ C.B true
  /-- Every dense set of remaining patterns in the submodel is met. -/
  meets : ∀ i ∈ K, i.IsOrdinal → i ⊆ C.κ → ∀ hi : i ∈ M.carrier,
    MeetsDense (C.sys.tail hi) K t

/-- At a safe cut every test over the augmented order has local readings. -/
theorem _root_.TopologyByExample.Forcing.CaptureWide.Safe.readable (h : Safe I)
    (hb : Basis M.carrier S B) (he : Named I.augmented S B E) :
    Readable I.poset (C.sys.tail I.mem) S B E := by
  intro q hq
  obtain ⟨H, hh, hqH⟩ := exists_generic M _ hq
  obtain ⟨y, hy, F, hf, hr⟩ := read_named hh (h.prepared.fixed hh) (h.stays hh) hb he
  obtain ⟨w, -, hwy, hwq⟩ := hh.directed hy hqH
  exact ⟨w, hwq, F, hf, hr.mono hwy⟩

/-- A reading on a part of a pattern gives the value at every point on that pattern. -/
theorem _root_.TopologyByExample.Forcing.CaptureLocate.Reads.eval_point
    (h : Reads I.poset (C.sys.tail I.mem) S E F y) (hy : y ∈ (C.sys.tail I.mem).P)
    (hs : C.Pattern i s) (hys : y ⊆ s) (hc : C.Sound f i) (hS : S ∈ M.carrier)
    (he : Code I.augmented S E) (hf : Code I.poset S F) (x : I.poset.Generics) :
    eval S E (hs.point hc x).val = eval S F x.val := by
  ext z
  rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right fun hz ↦ (I.seen_joint x.property hs hc (trans hS hz) he).symm.trans
    (h.seen hy hs.fn hys x.property hS hz hf)

namespace Master

variable (h : Master C θ K t)
include h

/-- The remaining patterns at a cut form an element of the submodel. -/
theorem tail_mem (hi : i ∈ K) (hi' : i ∈ M.carrier) : (C.sys.tail hi').P ∈ K := by
  have hd : C.κ \ i ∈ K := by
    have he : C.κ \ i = ZFSet.sep (fun x ↦ ¬ x ∈ i) C.κ := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sdiff, ZFSet.mem_sep]
    rw [he]
    have hκ := h.coords
    have hm := h.model
    generalize C.κ = κ at *
    elem_sep_mem
  exact h.model.sep_dom h.patterns hd

/-- The order of the remaining patterns is an element of the submodel. -/
theorem order_mem (hi : i ∈ K) (hi' : i ∈ M.carrier) : (C.sys.tail hi').le ∈ K := by
  have hP := h.tail_mem hi hi'
  have he : (C.sys.tail hi').le = ZFSet.sep (fun z ↦ ∃ p ∈ (C.sys.tail hi').P,
      ∃ q ∈ (C.sys.tail hi').P, z = ZFSet.pair p q ∧ ∀ x ∈ q, x ∈ p)
        (ZFSet.prod (C.sys.tail hi').P (C.sys.tail hi').P) := by
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · intro hz
      have hz' := (C.sys.tail hi').le_subset hz
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz'
      exact ⟨hz', p, hp, q, hq, rfl, fun _ hx ↦ ((System.le_iff (H := C.sys)).mp hz).2.2 hx⟩
    rintro ⟨-, p, hp, q, hq, rfl, hs⟩
    exact (System.le_iff (H := C.sys)).mpr ⟨hp, hq, fun _ ↦ hs _⟩
  rw [he]
  have hprod := h.model.prod_mem hP hP
  have hm := h.model
  generalize ZFSet.prod (C.sys.tail hi').P (C.sys.tail hi').P = R at *
  generalize (C.sys.tail hi').P = P at *
  elem_sep_mem

/-- The assignment extends to a total pattern at any cut. -/
theorem extend : ∃ s, (∀ i, C.Iter f i → C.Pattern i s) ∧ t ⊆ s := by
  obtain ⟨s, hs, ht⟩ := Pattern.extend (C := C) h.pattern
  exact ⟨s, fun i I ↦ hs.tail (empty_mem _) I.mem (ZFSet.empty_subset _), ht⟩

/-- A test in the submodel becomes a test over the prefix order in the submodel. -/
theorem freeze (hi : i ∈ K) (hP : I.poset.P ∈ K) (hl : I.poset.le ∈ K) (hI : Safe I)
    (hb : Basis M.carrier S B) (hS : S ∈ K) (he : Named I.augmented S B E) (hE : E ∈ K) :
    ∃ F ∈ K, Named I.poset S B F ∧ ∀ s, ∀ hs : C.Pattern i s, t ⊆ s → ∀ hc : C.Sound f i,
      ∀ x : I.poset.Generics, eval S E (hs.point hc x).val = eval S F x.val := by
  obtain ⟨y, -, hy, hyt, F, hF, hf, hr⟩ := exists_frozen h.model hP hl (h.tail_mem hi I.mem)
    (h.order_mem hi I.mem) hS hE (hI.readable hb he) (h.meets i hi I.ord I.sub I.mem)
  exact ⟨F, hF, hf, fun s hs hts hc x ↦ hr.eval_point hy hs (fun _ hz ↦ hts (hyt hz)) hc
    hb.domain he.toCode hf.toCode x⟩

/-- Codes for an exam in the submodel become codes over the prefix order. -/
theorem freeze_exam (hi : i ∈ K) (hP : I.poset.P ∈ K) (hl : I.poset.le ∈ K) (hI : Safe I)
    (hsound : C.Sound f i) (b : Base M.carrier X S) (hsec : CaptureTraces.Sections M.carrier X)
    (hS : S ∈ K) (c : ExamCodes I.augmented X S T A F) (hA : A ∈ K) (hF : F ∈ K) :
    ∃ A' ∈ K, ∃ F' ∈ K, ExamCodes I.poset X S T A' F' ∧
      ∀ s, ∀ hs : C.Pattern i s, t ⊆ s → ∀ hc : C.Sound f i, ∀ x : I.poset.Generics,
        eval S A (hs.point hc x).val = eval S A' x.val ∧
          eval S F (hs.point hc x).val = eval S F' x.val := by
  have hb : Basis M.carrier S (tests M.carrier X S) :=
    ⟨b.mem_S, tests_mem b.mem_X b.mem_S, fun _ ha ↦ b.test_sub ha⟩
  obtain ⟨A', hA', ha, hae⟩ := h.freeze hi hP hl hI hb hS (c.labels.named b hsec) hA
  obtain ⟨F', hF', hf, hfe⟩ := h.freeze hi hP hl hI hb hS c.table hF
  obtain ⟨s, hs, hts⟩ := h.extend (f := f)
  have hx (x : I.poset.Generics) := hae s (hs i I) hts hsound x
  refine ⟨A', hA', F', hF', ⟨⟨ha.toCode, fun x ↦ ⟨?_, ?_⟩, fun x ↦ ?_⟩, fun x ↦ ?_, hf⟩,
    fun s hs hts hc x ↦ ⟨hae s hs hts hc x, hfe s hs hts hc x⟩⟩
  · exact ((configuration_iff b hsec).mp ha).2 _ x.property
  · exact hx x ▸ (c.labels.array _).func
  · exact hx x ▸ c.labels.pool _
  exact hx x ▸ c.inj _

/-- Every coordinate in the submodel has a value in the submodel. -/
theorem value (h0 : ∅ ∈ K) (hk : k ∈ K) (hk' : k ∈ C.κ) :
    ∃ v ∈ K, ZFSet.pair k v ∈ t := by
  have hm := empty_mem M.carrier
  have hP := h.tail_mem h0 hm
  let D := ZFSet.sep (fun y ↦ k ∈ dom y) (C.sys.tail hm).P
  have hD : D ∈ K := by
    have hmod := h.model
    have he : D = ZFSet.sep (fun y ↦ ∃ z ∈ y, ∃ w ∈ z, ∃ v ∈ w, z = ZFSet.pair k v)
        (C.sys.tail hm).P := by
      ext y
      rw [ZFSet.mem_sep, ZFSet.mem_sep, mem_dom]
      refine and_congr_right fun _ ↦ ⟨fun ⟨v, hv⟩ ↦ ?_, fun ⟨_, hz, _, _, v, _, he⟩ ↦ ⟨v, he ▸ hz⟩⟩
      exact ⟨_, hv, _, ZFSet.mem_pair.mpr (.inr rfl), v, ZFSet.mem_pair.mpr (.inr rfl), rfl⟩
    rw [he]
    generalize (C.sys.tail hm).P = P at *
    elem_sep_mem
  have hd : (C.sys.tail hm).IsDense D := by
    intro q hq
    obtain ⟨H, hh, hqH⟩ := exists_generic M _ hq
    have hp := pattern_of_generic (C := C) hh
    have hkV := trans C.sys.coords hk'
    obtain ⟨y, hy, hys, hky⟩ := hp.covers {k} (singleton_mem hkV)
      (fun _ hz ↦ ZFSet.mem_singleton.mp hz ▸ ZFSet.mem_sdiff.mpr ⟨hk', ZFSet.notMem_empty _⟩)
      (isCountableIn_singleton hkV)
    have hyH : y ∈ H := (System.mem_iff_sub_total hh hy).mpr hys
    obtain ⟨w, hw, hwy, hwq⟩ := hh.directed hyH hqH
    obtain ⟨v, hv⟩ := mem_dom.mp (hky (ZFSet.mem_singleton.mpr rfl))
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hwq.mem_left, mem_dom.mpr
      ⟨v, ((System.le_iff (H := C.sys)).mp hwy).2.2 hv⟩⟩, hwq⟩
  obtain ⟨y, hyD, hyK, hyt⟩ := h.meets ∅ h0 ZFSet.isOrdinal_empty (ZFSet.empty_subset _) hm D hD hd
  obtain ⟨hyP, hky⟩ := ZFSet.mem_sep.mp hyD
  obtain ⟨v, hv⟩ := mem_dom.mp hky
  have hfn := C.sys.function (System.mem_poset.mp hyP).1
  refine ⟨v, ?_, hyt hv⟩
  rw [← apply_eq_of_mem hfn hv]
  exact h.model.lookup hyK hk

/-- Changing the value at one coordinate, both in the submodel, preserves genericity. -/
theorem change {v : ZFSet.{u}} (hk : k ∈ K) (hk' : k ∈ C.κ) (hv : v ∈ K) (hv' : v ∈ C.indices) :
    Master C θ K (overlay t {ZFSet.pair k v}) := by
  have hκ := C.sys.coords
  have hkV := trans hκ hk'
  have hvV := trans (letters_mem (wide := true)) hv'
  have hdom : dom {ZFSet.pair k v} = {k} := by
    ext x
    rw [mem_dom, ZFSet.mem_singleton]
    exact ⟨fun ⟨w, hw⟩ ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hw)).1,
      fun hx ↦ ⟨v, hx ▸ ZFSet.mem_singleton.mpr rfl⟩⟩
  have hea : {ZFSet.pair k v} ∈ assignments M.carrier C.κ true := by
    refine (mem_assignments hκ).mpr ⟨singleton_mem (pair_mem hkV hvV), fun z hz ↦ ?_,
      ⟨fun z hz ↦ ⟨k, v, ZFSet.mem_singleton.mp hz⟩, fun a b c hb hc ↦ ?_⟩,
      hdom ▸ isCountableIn_singleton hkV⟩
    · exact ZFSet.mem_singleton.mp hz ▸ ZFSet.pair_mem_prod.mpr ⟨hk', hv'⟩
    exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).2.trans
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hc)).2.symm
  have hep : {ZFSet.pair k v} ∈ CapturePatterns.patterns M.carrier C.κ C.B true := by
    refine C.sys.mem_patterns.mpr ⟨hea, fun w hw ↦ (Set.finite_singleton k).subset ?_⟩
    rintro x ⟨a, -, ha, -⟩
    exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp ha)).1
  have hover {q r : ZFSet.{u}} (hq : q ∈ CapturePatterns.patterns M.carrier C.κ C.B true)
      (hr : r ∈ CapturePatterns.patterns M.carrier C.κ C.B true) :
      overlay q r ∈ CapturePatterns.patterns M.carrier C.κ C.B true := by
    obtain ⟨hq, hqc⟩ := C.sys.mem_patterns.mp hq
    obtain ⟨hr, hrc⟩ := C.sys.mem_patterns.mp hr
    exact C.sys.mem_patterns.mpr
      ⟨overlay_assignment hκ hq hr, fun w hw ↦ (hqc w hw).overlay (hrc w hw)⟩
  refine ⟨h.model, h.coords, h.patterns, hover h.pattern hep, fun i hi ho hs hi' D hD hd ↦ ?_⟩
  have hmod := h.model
  have hP := h.tail_mem hi hi'
  have hdP {q : ZFSet.{u}} (hq : q ∈ (C.sys.tail hi').P) :
      ∃ d ∈ D, d ∈ (C.sys.tail hi').P ∧ q ⊆ d := by
    obtain ⟨d, hd, hl⟩ := hd q hq
    exact ⟨d, hd, hl.mem_left, ((System.le_iff (H := C.sys)).mp hl).2.2⟩
  by_cases hki : k ∈ i
  · have hD' : ZFSet.sep (· ∈ D) (C.sys.tail hi').P ∈ K := by
      generalize (C.sys.tail hi').P = P at *
      elem_sep_mem
    obtain ⟨y, hyD, hyK, hyt⟩ := h.meets i hi ho hs hi' _ hD' fun q hq ↦
      have ⟨d, hd, hl⟩ := hd q hq
      ⟨d, ZFSet.mem_sep.mpr ⟨hl.mem_left, hd⟩, hl⟩
    obtain ⟨hyP, hyD⟩ := ZFSet.mem_sep.mp hyD
    refine ⟨y, hyD, hyK, fun z hz ↦ ?_⟩
    have hy := System.mem_poset.mp hyP
    obtain ⟨a, b, rfl⟩ := (C.sys.function hy.1).1 z hz
    refine pair_mem_overlay.mpr (.inr ⟨hyt hz, fun ha ↦ ?_⟩)
    have hak := ZFSet.mem_singleton.mp (hdom ▸ ha)
    exact (ZFSet.mem_sdiff.mp (hy.2 (mem_dom.mpr ⟨b, hz⟩))).2 (hak ▸ hki)
  let D' := ZFSet.sep (fun y ↦ ∃ d ∈ D, ∀ z ∈ d, z = ZFSet.pair k v ∨
    (z ∈ y ∧ ∀ x ∈ z, ∀ w ∈ x, ¬ z = ZFSet.pair k w)) (C.sys.tail hi').P
  have hD' : D' ∈ K := by
    simp only [D']
    generalize (C.sys.tail hi').P = P at *
    elem_sep_mem
  have hdense : (C.sys.tail hi').IsDense D' := by
    intro q hq
    have hq' := System.mem_poset.mp hq
    have hqe : overlay q {ZFSet.pair k v} ∈ (C.sys.tail hi').P := by
      refine System.mem_poset.mpr ⟨hover hq'.1 hep, fun x hx ↦ ?_⟩
      rw [dom_overlay, ZFSet.mem_union, hdom] at hx
      exact hx.elim (hq'.2 ·) fun hx ↦
        ZFSet.mem_singleton.mp hx ▸ ZFSet.mem_sdiff.mpr ⟨hk', hki⟩
    obtain ⟨d, hdD, hdP, hsub⟩ := hdP hqe
    have hd' := System.mem_poset.mp hdP
    have hfd := C.sys.function hd'.1
    have hy : overlay d q ∈ (C.sys.tail hi').P := by
      refine System.mem_poset.mpr ⟨hover hd'.1 hq'.1, fun x hx ↦ ?_⟩
      rw [dom_overlay, ZFSet.mem_union] at hx
      exact hx.elim (hd'.2 ·) (hq'.2 ·)
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hy, d, hdD, fun z hz ↦ ?_⟩,
      (System.le_iff (H := C.sys)).mpr ⟨hy, hq, sub_overlay _ _⟩⟩
    obtain ⟨a, b, rfl⟩ := hfd.1 z hz
    by_cases hak : a = k
    · subst hak
      exact .inl (congrArg _ (hfd.2 _ _ _ hz (hsub (sub_overlay _ _
        (ZFSet.mem_singleton.mpr rfl)))))
    refine .inr ⟨pair_mem_overlay.mpr ?_, fun _ _ _ _ he ↦ hak (ZFSet.pair_inj.mp he).1⟩
    by_cases haq : a ∈ dom q
    · obtain ⟨b', hb'⟩ := mem_dom.mp haq
      have hb := hsub (pair_mem_overlay.mpr (.inr ⟨hb', fun ha ↦
        hak (ZFSet.mem_singleton.mp (hdom ▸ ha))⟩))
      exact .inl (hfd.2 _ _ _ hb hz ▸ hb')
    exact .inr ⟨hz, haq⟩
  obtain ⟨y, hyD, hyK, hyt⟩ := h.meets i hi ho hs hi' D' hD' hdense
  obtain ⟨d, hdK, hd⟩ : ∃ d ∈ K, d ∈ D ∧ ∀ z ∈ d, z = ZFSet.pair k v ∨
      (z ∈ y ∧ ∀ x ∈ z, ∀ w ∈ x, ¬ z = ZFSet.pair k w) := by
    obtain ⟨u, hu, hz⟩ := (ZFSet.mem_sep.mp hyD).2
    elem_witness using ⟨u, hmod.down (hmod.member hD) hu, hu, hz⟩
  refine ⟨d, hd.1, hdK, fun z hz ↦ ?_⟩
  rcases hd.2 z hz with rfl | ⟨hzy, hne⟩
  · exact sub_overlay _ _ (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨a, b, rfl⟩ := (C.sys.function (System.mem_poset.mp (ZFSet.mem_sep.mp hyD).1).1).1 z hzy
  refine pair_mem_overlay.mpr (.inr ⟨hyt hzy, fun ha ↦ ?_⟩)
  exact hne _ (ZFSet.mem_pair.mpr (.inr rfl)) b (ZFSet.mem_pair.mpr (.inr rfl))
    (ZFSet.mem_singleton.mp (hdom ▸ ha) ▸ rfl)

end Master

/-- The assignment of a good model is generic over the model at every cut in it. -/
theorem _root_.TopologyByExample.Forcing.GuidedIter.GoodModel.master {D : ZFSet.{u}}
    {hD : D ∈ M.carrier} {G : Set ZFSet.{u}} {hg : IsGeneric (prep hD true) G}
    (a : GuidedIter.GoodModel M hD hg θ) (ho : D.IsOrdinal) :
    Master (widePlan hg ho) θ a.K a.t := by
  have hm := a.hK.toElemModel
  have hDK := a.ground a.D_mem
  refine ⟨hm, hDK, ?_, (System.mem_poset.mp a.ht_mem).1, fun i hi hio hs hiV E hE hd ↦ ?_⟩
  · have he : CapturePatterns.patterns (M.extend _ hg).carrier D (anchors hg) true =
        (threads hg).P := ZFSet.ext fun p ↦
      ⟨fun hp ↦ System.mem_poset.mpr ⟨hp, (generic_system hg).dom_subset hp⟩,
        fun hp ↦ (System.mem_poset.mp hp).1⟩
    exact he ▸ a.threads_mem
  have hiM : i ∈ M.carrier := by
    rcases hio.eq_or_mem_of_subset ho hs with rfl | h
    exacts [hD, trans hD h]
  have hi₀ : i ∈ a.K₀ := (a.inter_ground i).mp ⟨hi, hiM⟩
  have hdiff : D \ i ∈ a.K₀ := by
    have he : D \ i = ZFSet.sep (fun x ↦ ¬ x ∈ i) D := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sdiff, ZFSet.mem_sep]
    rw [he]
    have hκ := a.D_mem
    have hm := a.hK₀.toElemModel
    elem_sep_mem
  have hsub : D \ i ⊆ D := fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
  obtain ⟨y, ⟨hyK, hy⟩, hyE⟩ := (a.tail_generic hdiff hsub).meets_dense E hE hd
  exact ⟨y, hyE, hyK, fun _ hz ↦ (mem_restrict.mp (hy hz)).1⟩

end CaptureIteration.Plan

end TopologyByExample.Forcing
