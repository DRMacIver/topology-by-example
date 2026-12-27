/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.ForcingModel
public import TopologyByExample.Forcing.Boolean.Elementary.Relations
public import TopologyByExample.Forcing.Capture.Signs.Models.ExamCodes
public import TopologyByExample.Forcing.Capture.Signs.Models.NumericExtension
public import TopologyByExample.Forcing.Capture.Signs.Stages.NameLanguage

/-!
# Arithmetic with names in an elementary submodel

Let `Q` be a forcing order in an elementary submodel `N`. The open codes in `N` are
closed under complements, intersections and bounded projections, so also under the
formulas of the arithmetic language of `N` with a coded table as an oracle. Hence
the codes of an exam after an arithmetic change of positions can be chosen in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Elementary Capture.Trace CaptureFrame CaptureTraces CaptureEvents
open ForcingPoset Program Language Walsh

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {θ N X S : ZFSet.{u}}

/-- Combine two codes along a relation between configurations and pairs of configurations. -/
def relay (P S D E F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ p ∈ P, ∃ w ∈ S, x = ZFSet.pair p w ∧ ∃ d ∈ D, ∃ v ∈ S, ∃ v' ∈ S,
    ∃ c ∈ ZFSet.prod S S, c = ZFSet.pair v v' ∧ d = ZFSet.pair w c ∧
      ZFSet.pair p v ∈ E ∧ ZFSet.pair p v' ∈ F) (ZFSet.prod P S)

/-- An elementary submodel is closed under intersections. -/
theorem inter_mem_model {A B : ZFSet.{u}} (hk : ElemModel M.carrier θ N) (hA : A ∈ N)
    (hB : B ∈ N) : A ∩ B ∈ N := by
  have : ZFSet.sep (fun x ↦ x ∈ B) A ∈ N := by elem_sep_mem
  rwa [show ZFSet.sep (fun x ↦ x ∈ B) A = A ∩ B from ZFSet.ext fun x ↦ by simp] at this

section Relay

variable {D E F G' p w t y : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The relation coded by a relay. -/
theorem at_relay : At (relay Q.P S D E F) p w ↔ p ∈ Q.P ∧ w ∈ S ∧ ∃ v ∈ S, ∃ v' ∈ S,
    ZFSet.pair w (ZFSet.pair v v') ∈ D ∧ At E p v ∧ At F p v' := by
  unfold At relay
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, p', hp, w', hw, he, d, hd, v, hv, v', hv', c, -, rfl, rfl, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hw, v, hv, v', hv', hd, h⟩
  exact fun ⟨hp, hw, v, hv, v', hv', hd, h⟩ ↦ ⟨⟨hp, hw⟩, p, hp, w, hw, rfl, _, hd, v, hv, v', hv',
    _, ZFSet.pair_mem_prod.mpr ⟨hv, hv'⟩, rfl, rfl, h⟩

/-- A relay of open codes is an open code. -/
theorem relay_code (hS : S ∈ M.carrier) (hD : D ∈ M.carrier) (he : CaptureEvents.Code Q S E)
    (hf : CaptureEvents.Code Q S F) : CaptureEvents.Code Q S (relay Q.P S D E F) := by
  refine ⟨?_, ZFSet.sep_subset, fun p q w h hp ↦ ?_⟩
  · have hE := he.mem
    have hF := hf.mem
    have hP := Q.P_mem
    have hT := prod_mem hS hS
    unfold relay
    generalize ZFSet.prod S S = T at hT ⊢
    exact sep_mem_of_definable (by zfdef) (prod_mem hP hS)
  obtain ⟨-, hw, v, hv, v', hv', hd, h₁, h₂⟩ := at_relay.mp hp
  exact at_relay.mpr ⟨h.mem_left, hw, v, hv, v', hv', hd, he.down h h₁, hf.down h h₂⟩

/-- The interpretation of a relay. -/
theorem happens_relay (he : CaptureEvents.Code Q S E) (hf : CaptureEvents.Code Q S F)
    (hg : IsFilter Q G) : Happens (relay Q.P S D E F) G w ↔ w ∈ S ∧ ∃ v ∈ S, ∃ v' ∈ S,
      ZFSet.pair w (ZFSet.pair v v') ∈ D ∧ Happens E G v ∧ Happens F G v' := by
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨-, hw, v, hv, v', hv', hd, h₁, h₂⟩ := at_relay.mp h
    exact ⟨hw, v, hv, v', hv', hd, ⟨p, hp, h₁⟩, p, hp, h₂⟩
  rintro ⟨hw, v, hv, v', hv', hd, ⟨p, hp, h⟩, hh⟩
  obtain ⟨q, hq, hle, h'⟩ := hf.meet hg hp hh
  exact ⟨q, hq, at_relay.mpr ⟨hle.mem_left, hw, v, hv, v', hv', hd, he.down hle h, h'⟩⟩

variable (hk : ForcingModel Q θ N)
include hk

/-- The submodel is closed under relays. -/
theorem relay_mem (hS : S ∈ N) (hD : D ∈ N) (hE : E ∈ N) (hF : F ∈ N) :
    relay Q.P S D E F ∈ N := by
  have h := hk.points
  have hp := hk.prod_mem hS hS
  have hp' := hk.prod_mem h hS
  have hk := hk.toElemModel
  unfold relay
  generalize ZFSet.prod S S = T at hp ⊢
  elem_sep_mem

/-- The submodel is closed under complements of codes. -/
theorem opposite_mem (hS : S ∈ N) (hE : E ∈ N) : opposite Q S E ∈ N := by
  have h := hk.points
  have ho := hk.order
  have hp := hk.prod_mem h hS
  have hk := hk.toElemModel
  have : ZFSet.sep (fun x ↦ ∃ p ∈ Q.P, ∃ t ∈ S, x = ZFSet.pair p t ∧
      ∀ q ∈ Q.P, ZFSet.pair q p ∈ Q.le → ¬ ZFSet.pair q t ∈ E) (ZFSet.prod Q.P S) ∈ N := by
    elem_sep_mem
  convert this using 1
  refine ZFSet.ext fun x ↦ ?_
  rw [opposite, ZFSet.mem_sep]
  constructor
  · intro hx
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hx)
    have hh := pair_mem_pairSep.mp hx
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩, p, hp, t, ht, rfl, hh.2.2⟩
  rintro ⟨-, p, hp, t, ht, rfl, hh⟩
  exact pair_mem_pairSep.mpr ⟨hp, ht, hh⟩

end Relay

/-- A relation between generic filters, configurations and objects has a code in the submodel. -/
def Tracked (Q : ForcingPoset M.carrier) (N S H : ZFSet.{u})
    (R : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∃ E ∈ N, CaptureEvents.Code Q S E ∧ ∀ G, IsGeneric Q G → ∀ t ∈ S, ∀ y ∈ H,
    Happens E G (ZFSet.pair t y) ↔ R G t y

/-- Positions computed arithmetically from an exam. -/
def Positioned (w : Exam ℕ → ℕ → ℕ → ℕ) : Prop :=
  ∀ m : Language.{u}, ∀ [Numerical m], ∀ A : ZFSet.{u} → Oracle.{u} → Exam ℕ, m.Scalar A →
    m.Fn fun t f (p : ℕ × ℕ) ↦ w (A t f) p.1 p.2

section Closure

variable (hk : ForcingModel Q θ N)
  (F : Capture.Trace.Frame M.carrier S X (tests M.carrier X S))
  (hB : tests M.carrier X S ∈ N) (hs : Stored M.carrier S (tests M.carrier X S)) (hS : S ∈ N)
  {R T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {P : ZFSet.{u} → Prop}
include hk F hB hs hS

omit hB hs in
/-- Negation of a coded relation. -/
theorem Tracked.not (h : Tracked Q N S (core F) R) :
    Tracked Q N S (core F) fun G t y ↦ ¬ R G t y := by
  obtain ⟨E, hE, hc, h⟩ := h
  refine ⟨_, opposite_mem hk hS hE, opposite_code Q (hk.inside hS) hc.mem, fun G hg t ht y hy ↦ ?_⟩
  have hm := F.alg.pair ht (Core.sub F hy)
  exact (happens_opposite (hk.inside hS) hc hg hm).trans (not_congr (h G hg t ht y hy))

omit hB hs hS in
/-- Conjunction of coded relations. -/
theorem Tracked.and (h : Tracked Q N S (core F) R) (h' : Tracked Q N S (core F) T) :
    Tracked Q N S (core F) fun G t y ↦ R G t y ∧ T G t y := by
  obtain ⟨E, hE, hc, h⟩ := h
  obtain ⟨E', hE', hc', h'⟩ := h'
  exact ⟨_, inter_mem_model hk.toElemModel hE hE', hc.inter hc', fun G hg t ht y hy ↦
    (happens_inter hc hc' hg.toIsFilter).trans (and_congr (h G hg t ht y hy) (h' G hg t ht y hy))⟩

omit hB hs in
/-- A predicate of the language has a constant code. -/
theorem Tracked.const (h : Test (core F) (modelTests N (core F)) P) :
    Tracked Q N S (core F) fun _ _ y ↦ P y := by
  have hA := modelTest_iff.mp h
  obtain ⟨W, hW, hh⟩ : ∃ W ∈ N, ∀ w, w ∈ W ↔ w ∈ S ∧ ∃ t ∈ S, ∃ y ∈ ZFSet.sep P (core F),
      w = ZFSet.pair t y := by
    have hk := hk.toElemModel
    generalize ZFSet.sep P (core F) = A at hA ⊢
    exact ⟨_, by elem_sep_mem, fun _ ↦ ZFSet.mem_sep⟩
  refine ⟨_, hk.prod_mem hk.points hW, const_code Q (hk.inside hW) fun w hw ↦ ((hh w).mp hw).1,
    fun G hg t ht y hy ↦ (happens_const hg.toIsFilter).trans ((hh _).trans ?_)⟩
  constructor
  · rintro ⟨-, _, _, _, hy, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (ZFSet.mem_sep.mp hy).2
  exact fun h ↦ ⟨F.alg.pair ht (Core.sub F hy), t, ht, y, ZFSet.mem_sep.mpr ⟨hy, h⟩, rfl⟩

omit hs in
/-- Preimages under a relation on the core in the submodel. -/
theorem Tracked.image {A : ZFSet.{u}} (hA : A ∈ N) (h : Tracked Q N S (core F) R) :
    Tracked Q N S (core F) fun G t x ↦ ∃ y ∈ core F, ZFSet.pair x y ∈ A ∧ R G t y := by
  obtain ⟨E, hE, hc, h⟩ := h
  have hH := core_mem hk.toElemModel F hB
  have hp := hk.prod_mem hS hS
  have hp' := hk.prod_mem hS hp
  obtain ⟨D, hD, hh⟩ : ∃ D ∈ N, ∀ d, d ∈ D ↔ d ∈ ZFSet.prod S (ZFSet.prod S S) ∧
      ∃ t ∈ S, ∃ x ∈ core F, ∃ y ∈ core F, ZFSet.pair x y ∈ A ∧ ∃ w ∈ S, ∃ v ∈ S,
        ∃ c ∈ ZFSet.prod S S, w = ZFSet.pair t x ∧ v = ZFSet.pair t y ∧ c = ZFSet.pair v v ∧
          d = ZFSet.pair w c := by
    have hk := hk.toElemModel
    generalize ZFSet.prod S (ZFSet.prod S S) = K' at hp' ⊢
    generalize ZFSet.prod S S = K at hp ⊢
    generalize core F = H at hH ⊢
    exact ⟨_, by elem_sep_mem, fun _ ↦ ZFSet.mem_sep⟩
  refine ⟨_, relay_mem hk hS hD hE hE, relay_code (hk.inside hS) (hk.inside hD) hc hc,
    fun G hg t ht x hx ↦ (happens_relay hc hc hg.toIsFilter).trans ?_⟩
  have hm {y} (hy : y ∈ core F) := F.alg.pair ht (Core.sub F hy)
  constructor
  · rintro ⟨-, v, -, v', -, hd, h₁, -⟩
    obtain ⟨-, t', ht', x', hx', y, hy, ha, w, -, v₀, -, c, -, rfl, rfl, rfl, he⟩ := (hh _).mp hd
    obtain ⟨he, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
    exact ⟨y, hy, ha, (h G hg t ht y hy).mp h₁⟩
  rintro ⟨y, hy, ha, hr⟩
  have hr := (h G hg t ht y hy).mpr hr
  have hv := hm hy
  have hvv := ZFSet.pair_mem_prod.mpr ⟨hv, hv⟩
  exact ⟨hm hx, _, hv, _, hv, (hh _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm hx, hvv⟩, t, ht, x, hx, y, hy,
    ha, _, hm hx, _, hv, _, hvv, rfl, rfl, rfl, rfl⟩, hr, hr⟩

/-- Substitution of an expression. -/
theorem Tracked.pull (h : Tracked Q N S (core F) R) {g : ZFSet.{u} → ZFSet.{u}}
    (hg : Expr (core F) g) : Tracked Q N S (core F) fun G t y ↦ R G t (g y) := by
  have hH := core_mem hk.toElemModel F hB
  have hd := Core.domain F
  obtain ⟨A, hA, hh⟩ := expr_graph hk.toElemModel hH (core_sub_model hk.toElemModel F hB hs) hd hg
  obtain ⟨E, hE, hc, h⟩ := h.image hk F hB hS hA
  refine ⟨E, hE, hc, fun G hG t ht x hx ↦ (h G hG t ht x hx).trans ?_⟩
  exact ⟨fun ⟨y, hy, ha, hr⟩ ↦ by
    obtain rfl := (hh x hx y hy).mp ha
    exact hr,
    fun hr ↦ ⟨_, hg.mem hd hx, (hh x hx _ (hg.mem hd hx)).mpr rfl, hr⟩⟩

omit hs in
/-- Quantification over the core. -/
theorem Tracked.ex (h : Tracked Q N S (core F) R) :
    Tracked Q N S (core F) fun G t x ↦ ∃ y ∈ core F, R G t (ZFSet.pair x y) := by
  have hH := core_mem hk.toElemModel F hB
  have hd := Core.domain F
  obtain ⟨A, hA, hh⟩ : ∃ A ∈ N, ∀ a, a ∈ A ↔ a ∈ core F ∧ ∃ x ∈ core F, ∃ y ∈ core F,
      ∃ z ∈ core F, z = ZFSet.pair x y ∧ a = ZFSet.pair x z := by
    have hk := hk.toElemModel
    generalize core F = H at hH ⊢
    exact ⟨_, by elem_sep_mem, fun _ ↦ ZFSet.mem_sep⟩
  obtain ⟨E, hE, hc, h⟩ := h.image hk F hB hS hA
  refine ⟨E, hE, hc, fun G hG t ht x hx ↦ (h G hG t ht x hx).trans ?_⟩
  constructor
  · rintro ⟨z, hz, ha, hr⟩
    obtain ⟨-, x', hx', y, hy, z', hz', rfl, he⟩ := (hh _).mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨y, hy, hr⟩
  rintro ⟨y, hy, hr⟩
  have hm := hd.pair hx hy
  exact ⟨_, hm, (hh _).mpr ⟨hd.pair hx hm, x, hx, y, hy, _, hm, rfl, rfl⟩, hr⟩

/-- Codes in the submodel are closed under formulas with a coded oracle. -/
theorem Tracked.formula {P : Predicate.{u}} (h : (modelLanguage hk.toElemModel F hB hs).Formula P)
    {o : Set ZFSet.{u} → ZFSet.{u} → Oracle.{u}}
    (ho : ∀ G t, (modelLanguage hk.toElemModel F hB hs).Total (o G t))
    (hl : Tracked Q N S (core F) fun G t y ↦ o G t (unpack y).1 = (unpack y).2) :
    Tracked Q N S (core F) fun G t y ↦ P ∅ (o G t) y := by
  have hd := Core.domain F
  induction h with
  | seed hp => exact .const hk F hS (Unary.test (Binary.app hp (.const hd.empty) (.var 0)))
  | lookup => exact hl
  | neg _ ih => exact ih.not hk F hS
  | conj _ _ ih ih' => exact ih.and hk F ih'
  | ex _ ih => exact ih.ex hk F hB hS
  | pull _ hg ih => exact ih.pull hk F hB hs hS hg
  | of_iff _ he ih =>
    obtain ⟨E, hE, hc, h⟩ := ih
    exact ⟨E, hE, hc, fun G hg t ht y hy ↦
      (h G hg t ht y hy).trans (he _ hd.empty _ (ho G t) y hy)⟩

/-- The oracle reading a coded table at a configuration. -/
def readTable (S A : ZFSet.{u}) (G : Set ZFSet.{u}) (t : ZFSet.{u}) : Oracle.{u} :=
  oracle (input (CaptureEvents.eval S A G) t ∅ t ∅)

/-- The graph of the oracle has a code in the submodel. -/
theorem tracked_table {A : ZFSet.{u}} (hA : A ∈ N) (hc : CaptureEvents.Code Q S A) :
    Tracked Q N S (core F) fun G t y ↦ readTable S A G t (unpack y).1 = (unpack y).2 := by
  have hH := core_mem hk.toElemModel F hB
  have hd := Core.domain F
  have a := modelTests_algebra hk.toElemModel hH (core_sub_model hk.toElemModel F hB hs) hd
  have he := hd.empty
  have h₁ := hd.nat (zfNat_mem_omega 1)
  change insert ∅ ∅ ∈ core F at h₁
  have hr : Tracked Q N S (core F) fun G t y ↦ Happens A G (ZFSet.pair t y) :=
    ⟨A, hA, hc, fun _ _ _ _ _ _ ↦ Iff.rfl⟩
  have base : Tracked Q N S (core F) fun G t y ↦
      (unpack (unpack y).1).1 = ∅ ∧ Happens A G (ZFSet.pair t (unpack (unpack y).1).2) :=
    (Tracked.const hk F hS (P := fun y ↦ (unpack (unpack y).1).1 = ∅)
      (a.eq (.left (.left .var)) (.const he))).and hk F
      (hr.pull hk F hB hs hS (.right (.left .var)))
  have hz : Tracked Q N S (core F) fun _ _ y ↦ (unpack y).2 = ∅ :=
    .const hk F hS (a.eq (.right .var) (.const he))
  have ho : Tracked Q N S (core F) fun _ _ y ↦ (unpack y).2 = insert ∅ ∅ :=
    .const hk F hS (a.eq (.right .var) (.const h₁))
  obtain ⟨E, hE, hc', h⟩ := (((base.and hk F hz).not hk F hS).and hk F
    (((base.not hk F hS).and hk F ho).not hk F hS)).not hk F hS
  refine ⟨E, hE, hc', fun G hG t ht y hy ↦ (h G hG t ht y hy).trans ?_⟩
  have key : signal (input (CaptureEvents.eval S A G) t ∅ t ∅) (unpack y).1 ↔
      (unpack (unpack y).1).1 = ∅ ∧ Happens A G (ZFSet.pair t (unpack (unpack y).1).2) := by
    simp only [signal, input, unpack_pair, Program.positive, ZFSet.notMem_empty, and_false,
      or_false]
    exact and_congr_right fun _ ↦ hc.eval_iff
  have hn : (∅ : ZFSet.{u}) ≠ insert ∅ ∅ := fun h ↦
    ZFSet.notMem_empty ∅ ((congrArg (fun s ↦ ∅ ∈ s) h).mpr (ZFSet.mem_insert _ _))
  beta_reduce
  unfold readTable oracle Program.bit
  rw [← key]
  split <;> grind

/-- Arithmetic of a coded table is decided by a code in the submodel. -/
theorem exists_table_code {α : Type*} [Codec (modelLanguage hk.toElemModel F hB hs) α]
    {P : ZFSet.{u} → Oracle.{u} → α → Prop}
    (h : (modelLanguage hk.toElemModel F hB hs).Arith P) {A : ZFSet.{u}} (hA : A ∈ N)
    (hc : CaptureEvents.Code Q S A) :
    ∃ E ∈ N, CaptureEvents.Code Q S E ∧ ∀ G, IsGeneric Q G → ∀ t ∈ S, ∀ a,
      Happens E G (ZFSet.pair t ((modelLanguage hk.toElemModel F hB hs).write a)) ↔
        P ∅ (readTable S A G t) a := by
  have ho (G t) : (modelLanguage hk.toElemModel F hB hs).Total (readTable S A G t) := total _ _
  obtain ⟨R, hR, hh⟩ := h
  obtain ⟨E, hE, hc', he⟩ := Tracked.formula hk F hB hs hS hR ho
    (tracked_table hk F hB hs hS hA hc)
  exact ⟨E, hE, hc', fun G hg t ht a ↦ (he G hg t ht _ (Language.written _ a)).trans
    (hh _ (Core.domain F).empty _ (ho G t) a)⟩

/-- The codes of an exam after an arithmetic change of positions can be chosen in the
submodel. -/
theorem ExamCodes.expand_mem {T A B : ZFSet.{u}} (h : ExamCodes Q X S T A B)
    (hT : PartitionTight.primSet ∈ N) (hA : A ∈ N) (hB' : B ∈ N)
    {w : Exam ℕ → ℕ → ℕ → ℕ} (hw : Positioned.{u} w) (r : ℕ) :
    ∃ U ∈ N, ∃ V ∈ N, Changed Q S (tests M.carrier X S) (fun _ e t ↦ w (exam e t)) r A B U V := by
  let n := modelLanguage hk.toElemModel F hB hs
  let := model_numerical hk.toElemModel F hB hs hT
  have ha := Scalar.realAt (α := ℕ × ℕ × Finset ℕ) n 0
  have hp : n.Fn fun _ f (p : ℕ × ℕ) ↦ w (n.realAt f 0) p.1 p.2 := hw n _ ha
  obtain ⟨E₁, hE₁, hc₁, h₁⟩ := exists_table_code hk F hB hs hS hp hB' h.table.toCode
  obtain ⟨E₂, hE₂, hc₂, h₂⟩ := exists_table_code hk F hB hs hS
    (ha.reindex (w := fun _ f ↦ w (n.realAt f 0)) hp) hB' h.table.toCode
  have he (G t) : n.realAt (readTable S B G t) 0 = exam (CaptureEvents.eval S B G) t := by
    unfold readTable; rw [exam_read]
  have h₁ (G) (hG : IsGeneric Q G) (t) (ht : t ∈ S) (i l j) :
      Happens E₁ G (ZFSet.pair t (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat l)) (zfNat j))) ↔
        w (exam (CaptureEvents.eval S B G) t) i l = j := by
    refine (h₁ G hG t ht ((i, l), j)).trans ?_
    beta_reduce
    rw [← he]
  have h₂ (G) (hG : IsGeneric Q G) (t) (ht : t ∈ S) (i l s q) :
      Happens E₂ G (ZFSet.pair t (entry (i, l, s) q)) ↔ fraction q <
        matrix (exam (CaptureEvents.eval S B G) t) i l (s.image
          (w (exam (CaptureEvents.eval S B G) t) i)) := by
    refine (h₂ G hG t ht ((i, l, s), q)).trans ?_
    beta_reduce
    rw [← he]
  have hH := core_mem hk.toElemModel F hB
  have hp' := hk.prod_mem hS hS
  have hp'' := hk.prod_mem hS hp'
  have hr := hk.omega_sub (zfNat_mem_omega r)
  have hω := hk.omega_in
  have a := F.alg
  obtain ⟨D, hD, hd⟩ : ∃ D ∈ N, ∀ d, d ∈ D ↔ d ∈ ZFSet.prod S (ZFSet.prod S S) ∧
      ∃ t ∈ S, ∃ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ∃ z ∈ S, ∃ x ∈ S, ∃ y ∈ S, ∃ e ∈ S,
        ∃ e' ∈ S, x = ZFSet.pair t n ∧ y = ZFSet.pair t j ∧ e = ZFSet.pair (zfNat r) n ∧
          e' = ZFSet.pair e j ∧ ∃ w ∈ S, ∃ v ∈ S, ∃ v' ∈ S, ∃ c ∈ ZFSet.prod S S,
            w = ZFSet.pair x z ∧ v = ZFSet.pair t e' ∧ v' = ZFSet.pair y z ∧
              c = ZFSet.pair v v' ∧ d = ZFSet.pair w c := by
    have hk := hk.toElemModel
    generalize ZFSet.prod S (ZFSet.prod S S) = K' at hp'' ⊢
    generalize ZFSet.prod S S = K at hp' ⊢
    generalize zfNat r = r' at hr ⊢
    generalize ZFSet.omega = O at hω ⊢
    exact ⟨_, by elem_sep_mem, fun _ ↦ ZFSet.mem_sep⟩
  have hI : ZFSet.sep (fun y ↦ ∃ x : (ℕ × ℕ × Finset ℕ) × Fraction, n.write x = y) (core F) ∈ N :=
    modelTest_iff.mp (n.encoded ((ℕ × ℕ × Finset ℕ) × Fraction)).test
  obtain ⟨W, hW, hW'⟩ : ∃ W ∈ N, ∀ w, w ∈ W ↔ w ∈ S ∧ ∃ t ∈ S,
      ∃ y ∈ ZFSet.sep (fun y ↦ ∃ x : (ℕ × ℕ × Finset ℕ) × Fraction, n.write x = y) (core F),
        w = ZFSet.pair t y := by
    have hk := hk.toElemModel
    generalize ZFSet.sep _ (core F) = I at hI ⊢
    exact ⟨_, by elem_sep_mem, fun _ ↦ ZFSet.mem_sep⟩
  have hWc := const_code Q (hk.inside hW) fun w hw ↦ ((hW' w).mp hw).1
  have hc₃ := relay_code (hk.inside hS) (hk.inside hD) hc₁ h.labels.code
  let l := language F
  let := numerical F hs
  obtain ⟨b, k, -, hb⟩ := Selection.compile (m := l) (W := fun f ↦ w (l.realAt f 0))
    (w := fun _ e t ↦ w (exam e t)) hs (hw l _ (Scalar.realAt l 0))
    fun _ _ _ ↦ by rw [pair_exam]
  refine ⟨_, relay_mem hk hS hD hE₁ hA, _, inter_mem_model hk.toElemModel hE₂
    (hk.prod_mem hk.points hW), hc₃, hc₂.inter hWc, fun G hG L hL hsub hu hv ↦ ?_⟩
  let := numerical_enlarge (m := l) hL hsub
  refine hb.rewritten (m := l.enlarge hL hsub) (V := M.carrier) (r := r) (k := k)
    (fun m _ _ e _ he ↦ hw m _ (read_exam he)) hu hv (fun u ↦ ?_) fun u ↦ ?_
  · refine (hc₃.eval_iff.trans (happens_relay hc₁ h.labels.code hG.toIsFilter)).trans
      (and_congr_right fun hu' ↦ ?_)
    rw [Selection.labels_iff]
    constructor
    · rintro ⟨v, -, v', -, hh, hv₁, hv₂⟩
      obtain ⟨-, t, ht, i, hi, j, hj, z, hz, _, -, _, -, _, -, _, -, rfl, rfl, rfl, rfl, w, -,
        v, -, v', -, c, -, rfl, rfl, rfl, rfl, he⟩ := (hd _).mp hh
      obtain ⟨hw', he⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      refine ⟨t, ht, _, hi, z, hz, hw', (hb.label_iff hu ht _ _ _ _).mpr ?_⟩
      rw [(h₁ G hG t ht r i j).mp hv₁]
      exact (hu.at_iff ht hj).mp (h.labels.code.eval_iff.mpr hv₂)
    rintro ⟨t, ht, i, hi, z, hz, rfl, hh⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have hh := (hb.label_iff hu ht _ _ _ _).mp hh
    set j := w (exam (CaptureEvents.eval S B G) t) r i with hj'
    have hi' := a.nat hi
    have hj := a.nat (zfNat_mem_omega j)
    have hr' := a.nat (zfNat_mem_omega r)
    have m₁ := a.pair ht hi'
    have m₂ := a.pair ht hj
    have m₃ := a.pair hr' hi'
    have m₄ := a.pair m₃ hj
    have m₅ := a.pair ht m₄
    have m₆ := a.pair m₂ hz
    have m₇ := ZFSet.pair_mem_prod.mpr ⟨m₅, m₆⟩
    refine ⟨_, m₅, _, m₆, (hd _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu', m₇⟩, t, ht, _, hi, _,
      zfNat_mem_omega j, z, hz, _, m₁, _, m₂, _, m₃, _, m₄, rfl, rfl, rfl, rfl, _, hu', _, m₅, _,
      m₆, _, m₇, rfl, rfl, rfl, rfl, rfl⟩, ?_, ?_⟩
    · exact (h₁ G hG t ht r i j).mpr rfl
    exact h.labels.code.eval_iff.mp ((hu.at_iff ht (zfNat_mem_omega j)).mpr hh)
  refine ((hc₂.inter hWc).eval_iff.trans (happens_inter hc₂ hWc hG.toIsFilter)).trans ?_
  rw [Selection.coefficients_iff, happens_const hG.toIsFilter, hW']
  constructor
  · rintro ⟨hh, hu', t, ht, y, hy, rfl⟩
    obtain ⟨hy, ⟨⟨i, l, s⟩, q⟩, rfl⟩ := ZFSet.mem_sep.mp hy
    refine ⟨hu', t, ht, _, ZFSet.mem_sep.mpr ⟨Core.sub F hy, ((i, l, s), q), rfl⟩, rfl, ?_⟩
    exact (hb.compare ..).mpr ((h₂ G hG t ht i l s q).mp hh)
  rintro ⟨hu', t, ht, y, hy, rfl, hh⟩
  obtain ⟨-, ⟨⟨i, l, s⟩, q⟩, rfl⟩ := ZFSet.mem_sep.mp hy
  exact ⟨(h₂ G hG t ht i l s q).mpr ((hb.compare ..).mp hh), hu', t, ht, _,
    ZFSet.mem_sep.mpr ⟨n.written ((i, l, s), q), _, rfl⟩, rfl⟩

end Closure

end TopologyByExample.Forcing.CaptureSmall
