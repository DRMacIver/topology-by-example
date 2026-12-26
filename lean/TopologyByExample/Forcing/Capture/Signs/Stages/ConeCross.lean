/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.ConeCrossTests
public import TopologyByExample.Forcing.Capture.Signs.Stages.StepColumn
public import TopologyByExample.Forcing.Capture.Signs.Stages.GoodStations
public import TopologyByExample.Forcing.Boolean.Elementary.Relations
public import TopologyByExample.Forcing.NoNewReals.Eval

/-!
# The signs pass a cone order

If the signs meet all exams of a countable model at one stage, they meet all exams of the
lifted model after forcing with a positive cone. An exam and a basis in the extension are
read by ground tests of a joint parameter, the old parameter together with a tuple of the
cone. The readings can be chosen in the model, so the signs meet the joint exam at every
joint parameter. Being met is an arithmetic property, so it holds in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureEvents CaptureFrame CaptureTraces CaptureSmall CaptureSmall.Germ Filter
open CaptureSmall.Language CaptureSmall.Program Elementary
open Capture.Trace (Stored Binary Ternary Read unpack unpack_pair row binary_row)

variable {M : CTM.{u}} {X S T E A Z b e v t n : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Membership of a nested pair is a bounded formula. -/
private theorem pure_pair₂ (a b y f : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ y) ∈ ρ f := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ r ∈ ρ f, ∃ A ∈ r, ∃ w ∈ A,
      w = ZFSet.pair (ρ a) (ρ b) ∧ r = ZFSet.pair w (ρ y) := by pure_delta0
  refine h.of_iff fun ρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨r, hr, -, -, w, -, rfl, rfl⟩
    exact hr
  exact ⟨_, h, _, ZFSet.mem_pair.mpr (.inl rfl), _, ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩

/-- Membership of a pair nested twice is a bounded formula. -/
private theorem pure_pair₃ (a b d y f : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ d)) (ρ y) ∈ ρ f := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ r ∈ ρ f, ∃ A ∈ r, ∃ w ∈ A, ∃ B ∈ w, ∃ x ∈ B,
      x = ZFSet.pair (ρ a) (ρ b) ∧ w = ZFSet.pair x (ρ d) ∧ r = ZFSet.pair w (ρ y) := by
    pure_delta0
  refine h.of_iff fun ρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨r, hr, -, -, w, -, -, -, x, -, rfl, rfl, rfl⟩
    exact hr
  exact ⟨_, h, _, ZFSet.mem_pair.mpr (.inl rfl), _, ZFSet.mem_singleton.mpr rfl, _,
    ZFSet.mem_pair.mpr (.inl rfl), _, ZFSet.mem_singleton.mpr rfl, rfl, rfl, rfl⟩

/-- Lookup outside the natural numbers returns the default value. -/
private theorem atLetter_junk {B l w : ZFSet.{u}} (hb : Array S B b) (hl : l ∉ ZFSet.omega) :
    atLetter b w l = ∅ := by
  refine apply_eq_empty_of_notMem_dom fun h ↦ hl ?_
  rw [dom_eq_of_isFunc hb.func] at h
  exact (ZFSet.pair_mem_prod.mp h).2

namespace PositiveCone

variable (C : PositiveCone M.carrier X n)

/-- The signals given by a joint exam, a joint basis and a fixed set of signs are
trace tests of the cone letter. -/
private theorem input_visible (F : Capture.Trace.Frame M.carrier S X (tests M.carrier X S))
    (he : e ∈ tests M.carrier X S) (hb : Array S (tests M.carrier X S) b)
    (hZ : Z ∈ tests M.carrier X S) (ht : t ∈ S) : (language F).Visible fun z ↦
      oracle (input e (ZFSet.pair t z) b (ZFSet.pair t z) Z) := by
  let m := language F
  refine ⟨fun _ _ ↦ total m _, ?_⟩
  let Q z i := ((unpack i).1 = ∅ ∧ row e (ZFSet.pair t z) (unpack i).2) ∨
    ((unpack i).1 = insert ∅ ∅ ∧ (((unpack i).2 ∈ ZFSet.omega ∧
      ∃ y ∈ S, row b (ZFSet.pair (ZFSet.pair t z) (unpack i).2) y ∧ y ∈ Z) ∨
      ((unpack i).2 ∉ ZFSet.omega ∧ ∅ ∈ Z)))
  have a := F.alg
  have hω := F.naturals
  have hK : m.objects ∈ tests M.carrier X S := m.known
  have h1 : (insert ∅ ∅ : ZFSet.{u}) ∈ S := a.nat (zfNat_mem_omega 1)
  have h0 := a.empty
  have hQ : Binary S (tests M.carrier X S) Q := by
    unfold Q
    trace_def a [binary_row a he, binary_row a hb.mem]
  have hh : Ternary S (tests M.carrier X S) fun z i y ↦ i ∈ m.objects ∧
      ((Q z i ∧ y = ∅) ∨ (¬ Q z i ∧ y = insert ∅ ∅)) := by
    trace_def a [hQ]
  refine Read.of_iff a.toDomain hh fun ρ hρ ↦ and_congr_right fun _ ↦ ?_
  have hs : signal (input e (ZFSet.pair t (ρ 0)) b (ZFSet.pair t (ρ 0)) Z) (ρ 1) ↔
      Q (ρ 0) (ρ 1) := by
    simp only [signal, input, unpack_pair, Q, Program.positive]
    refine or_congr Iff.rfl (and_congr_right fun _ ↦ ?_)
    by_cases hl : (unpack (ρ 1)).2 ∈ ZFSet.omega
    · simp only [hl, true_and, not_true_eq_false, false_and, or_false]
      have hw := a.pair ht (hρ 0)
      exact ⟨fun h ↦ ⟨_, hb.name hw hl, (hb.at_iff hw hl).mpr rfl, h⟩,
        fun ⟨_, _, h, h'⟩ ↦ by rwa [(hb.at_iff hw hl).mp h]⟩
    simp only [hl, false_and, not_false_eq_true, true_and, false_or, atLetter_junk hb hl]
  unfold oracle Program.bit
  split <;> grind

/-- If the signs meet the joint exam at almost all cone letters, they meet the exam in the
extension that it reads. -/
theorem grade_of_eventually (h : Base M.carrier X S) (hs : Sections M.carrier X)
    (ha : Stored M.carrier S (tests M.carrier X S)) (hg : IsGeneric C.poset G)
    {B : ZFSet.{u}} (he : e ∈ tests M.carrier X S) (hb : Array S (tests M.carrier X S) b)
    (hv : Array S B v) (hZ : Z ∈ tests M.carrier X S) (ht : t ∈ S)
    (hE : ∀ y ∈ S, ∀ᶠ z in C.filter hg, row e (ZFSet.pair t z) y ↔ row E t y)
    (hvb : ∀ i, ∀ᶠ z in C.filter hg, seq b (ZFSet.pair t z) i = seq v t i)
    (hz : ∀ᶠ z in C.filter hg, Grade e (ZFSet.pair t z) b Z) : Grade E t v Z := by
  let F := h.frame hs
  let m := language F
  let := numerical F ha
  have hvt : m.Arith fun _ f i ↦ votes m f i = true := by
    simp_rw [votes_iff]
    aform
  have hp := arithmetic_grade (α := ℕ) (Scalar.realAt m 0) hvt
  have hlim i (hi : i ∈ m.objects) : ∀ᶠ z in C.filter hg,
      oracle (input e (ZFSet.pair t z) b (ZFSet.pair t z) Z) i = oracle (input E t v t Z) i := by
    have h₁ := hE _ (m.sub (m.domain.projections hi).2)
    have h₂ : ∀ᶠ z in C.filter hg,
        atLetter b (ZFSet.pair t z) (unpack i).2 = atLetter v t (unpack i).2 := by
      by_cases hl : (unpack i).2 ∈ ZFSet.omega
      · obtain ⟨j, hj⟩ := mem_omega_iff.mp hl
        rw [hj]
        exact hvb j
      exact Eventually.of_forall fun z ↦ (atLetter_junk hb hl).trans (atLetter_junk hv hl).symm
    filter_upwards [h₁, h₂] with z h₁ h₂
    simp only [oracle, signal, input, unpack_pair, Program.positive, h₁, h₂]
  have hh := (C.eventually_arith hg h ha (F := F) (input_visible F he hb hZ ht) (total m _) hlim
    (P := fun f (_ : ℕ) ↦ MeetsExam (m.realAt f 0) (votes m f)) hp 0).mp (hz.mono fun z hz ↦ by
      rw [exam_read, votes_input]
      exact hz)
  rwa [exam_read, votes_input] at hh

end PositiveCone

/-- The pool of a stage in an elementary submodel belongs to the submodel. -/
theorem Elementary.ElemModel.pool_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ N w i I : ZFSet.{u}} (hk : ElemModel V θ N) (hS : S ∈ N) (hw : w ∈ N) (he : e ∈ N)
    (hi : i ∈ N) (hwf : ZFSet.IsFunc (aleph1In V) X w) (hef : ZFSet.IsFunc I (aleph1In V) e)
    (hsub : i ⊆ I) : FreshPool S w e i ∈ N := by
  have hΩ := hk.first
  have hm : ZFSet.sep (fun z ↦ ¬ ∃ o ∈ i, ∃ g ∈ S, ∃ A ∈ z, ∃ v ∈ A, ∃ k ∈ A, ∃ B ∈ k,
      ∃ x ∈ B, ∃ β ∈ aleph1In V, ZFSet.pair o β ∈ e ∧ ZFSet.pair β x ∈ w ∧
        k = ZFSet.pair x g ∧ z = ZFSet.pair k v) S ∈ N := by
    elem_sep_mem
  convert hm using 1
  ext z
  rw [mem_freshPool, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨fun h ↦ ?_, fun h o ho g hg ⟨v, hv⟩ ↦ h ?_⟩
  · rintro ⟨o, ho, g, hg, -, -, v, -, _, -, -, -, x, -, β, -, hβ, hx, rfl, rfl⟩
    refine h o ho g hg ⟨v, ?_⟩
    rw [tag, apply_eq_of_mem (isFunction_of_isFunc hef) hβ,
      apply_eq_of_mem (isFunction_of_isFunc hwf) hx]
  have hβ : apply e o ∈ aleph1In V := apply_mem_codomain hef (hsub ho)
  have hp {x y : ZFSet.{u}} : ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y :=
    ZFSet.mem_pair.mpr (.inr rfl)
  exact ⟨o, ho, g, hg, {tag w e o g, v}, hv ▸ hp, v, ZFSet.mem_pair.mpr (.inr rfl), _,
    ZFSet.mem_pair.mpr (.inl rfl), _, hp, _, ZFSet.mem_pair.mpr (.inl rfl), _, hβ,
    CaptureVertices.graph hef (hsub ho), CaptureVertices.graph hwf hβ, rfl, hv⟩

namespace PositiveCone

variable (C : PositiveCone M.carrier X n) {θ N : ZFSet.{u}}

/-- Exams and bases of the lifted model are read by ground tests in the model. -/
theorem readings_in_model (hk : ForcingModel C.poset θ N) (hN : IsCountableIn M.carrier N)
    (h : Base M.carrier X S) (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hc : TraceCCC M.carrier X) (ha : Stored M.carrier S (tests M.carrier X S))
    (hS : S ∈ N) (hB : tests M.carrier X S ∈ N) (hT : T ∈ N) (hsub : T ⊆ S)
    (hω : ZFSet.omega ⊆ T) (hg : IsGeneric C.poset G) :
    (∀ v ∈ genericSubmodel C.poset N G, Basis S (tests (M.extend _ hg).carrier X S) T v →
      ∃ b ∈ N, Basis S (tests M.carrier X S) T b ∧ ∀ t ∈ S, ∀ i,
        ∀ᶠ z in C.filter hg, seq b (ZFSet.pair t z) i = seq v t i) ∧
    ∀ E ∈ genericSubmodel C.poset N G, E ∈ tests (M.extend _ hg).carrier X S →
      ∃ e ∈ N, e ∈ tests M.carrier X S ∧ ∀ t ∈ S, ∀ y ∈ S,
        ∀ᶠ z in C.filter hg, row e (ZFSet.pair t z) y ↔ row E t y := by
  have hK := hk.lift (C.ccc hc) hg
  have hsubK {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel C.poset N G :=
    (ZFSet.mem_inter.mp ((hk.trace (C.ccc hc) hg (singleton_mem (hk.inside hx))).symm ▸
      ZFSet.mem_inter.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩)).1
  have hdown {x A : ZFSet.{u}} (hx : x ∈ genericSubmodel C.poset N G) (hxA : x ∈ A)
      (hA : A ∈ N) : x ∈ N :=
    (ZFSet.mem_inter.mp (hk.trace (C.ccc hc) hg (hk.inside hA) ▸
      ZFSet.mem_inter.mpr ⟨hx, hxA⟩)).1
  have hev {R : ZFSet.{u} → Prop} : (∀ᶠ z in C.filter hg, R z) ↔
      ∃ p ∈ genericSet C.poset G, ∀ z ∈ p, R z := by
    rw [C.sets.eventually_iff hg]
    exact exists_congr fun p ↦ and_congr_left fun _ ↦ (mem_genericSet hg.subset).symm
  have hgK : genericSet C.poset G ∈ genericSubmodel C.poset N G :=
    (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, NoNewReals.gDot_mem_model
      ⟨hk.mem, hk.regular, hk.large, (hk.toCountable hN).toIsCountableElemSubmodel⟩
      hk.one hk.points, isName_gDot C.poset.one_mem_P, val_gDot hg.toIsFilter⟩
  generalize genericSet C.poset G = g at hev hgK
  have hSK := hsubK hS
  have hTK := hsubK hT
  have hBK := hsubK hB
  have hDK := hK.prod_mem hSK hK.omega_in
  have hωK := hK.omega_in
  generalize hD : ZFSet.prod S ZFSet.omega = D at hDK
  constructor
  · intro v hvK hv
    obtain ⟨d, hb, hr⟩ := C.read_basis h hs hf hc ha (hk.inside hT) hsub hω hg hv
    have hrow t (ht : t ∈ S) z (hz : z ∈ tuples M.carrier X n) (i : ℕ) y :
        ZFSet.pair (ZFSet.pair (ZFSet.pair t z) (zfNat i)) y ∈ d ↔
          seq d (ZFSet.pair t z) i = y :=
      hb.at_iff (h.domain.pair ht (h.tuples_sub C.arity hz)) (zfNat_mem_omega i)
    have hex : ∃ b ∈ genericSubmodel C.poset N G, b ∈ tests M.carrier X S ∧
        ZFSet.IsFunc D S b ∧
        (∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ y ∈ S,
          ZFSet.pair (ZFSet.pair t i) y ∈ b → ZFSet.pair (ZFSet.pair t j) y ∈ b → i = j) ∧
        (∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ y ∈ S, ZFSet.pair (ZFSet.pair t i) y ∈ b → y ∈ T) ∧
        ∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ y ∈ S, ZFSet.pair (ZFSet.pair t i) y ∈ v →
          ∃ p ∈ g, ∀ z ∈ p, ZFSet.pair (ZFSet.pair (ZFSet.pair t z) i) y ∈ b := by
      elem_witness [pure_pair₂, pure_pair₃]
      refine ⟨d, hK.down (hK.member hBK) hb.mem, hb.mem, hD ▸ hb.func, ?_, ?_, ?_⟩
      · intro t ht i hi j hj y _ h₁ h₂
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        exact congrArg zfNat (hb.inj ht
          (((hb.at_iff ht hi).mp h₁).trans ((hb.at_iff ht hj).mp h₂).symm))
      · intro t ht i hi y _ h'
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        exact (hb.at_iff ht hi).mp h' ▸ hb.pool ht i
      intro t ht i hi y _ h'
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      refine hev.mp ?_
      filter_upwards [C.eventually_tuple hg, hr t ht i] with z hz he
      exact (hrow t ht z hz i y).mpr (he.trans ((hv.at_iff ht hi).mp h'))
    obtain ⟨b, hbK, hb, hfun, hinj, hpool, hread⟩ := hex
    have hbA : Array S (tests M.carrier X S) b := ⟨hb, hD.symm ▸ hfun⟩
    have hat t (ht : t ∈ S) (i : ℕ) : ZFSet.pair (ZFSet.pair t (zfNat i)) (seq b t i) ∈ b :=
      (hbA.at_iff ht (zfNat_mem_omega i)).mpr rfl
    refine ⟨b, hdown hbK hb hB, ⟨hbA, fun t ht i j he ↦ ?_, fun t ht i ↦
      hpool t ht _ (zfNat_mem_omega i) _ (hbA.seq_mem ht i) (hat t ht i)⟩, fun t ht i ↦ ?_⟩
    · exact PartitionForcing.zfNat_injective (hinj t ht _ (zfNat_mem_omega i) _
        (zfNat_mem_omega j) _ (hbA.seq_mem ht i) (hat t ht i) (he ▸ hat t ht j))
    have hh := hev.mpr (hread t ht _ (zfNat_mem_omega i) _ (hv.seq_mem ht i)
      ((hv.at_iff ht (zfNat_mem_omega i)).mpr rfl))
    filter_upwards [C.eventually_tuple hg, hh] with z hz he
    exact (hbA.at_iff (h.domain.pair ht (h.tuples_sub C.arity hz)) (zfNat_mem_omega i)).mp he
  intro E hEK hE
  obtain ⟨d, hd, hr⟩ := C.read_test h hs hc hg hE
  have hex : ∃ e ∈ genericSubmodel C.poset N G, e ∈ tests M.carrier X S ∧
      ∀ t ∈ S, ∀ y ∈ S, ∃ p ∈ g, ∀ z ∈ p,
        (ZFSet.pair (ZFSet.pair t z) y ∈ e ↔ ZFSet.pair t y ∈ E) := by
    elem_witness [pure_pair₂]
    exact ⟨d, hK.down (hK.member hBK) hd, hd, fun t ht y hy ↦ hev.mp (hr t ht y hy)⟩
  obtain ⟨e, heK, he, hr⟩ := hex
  exact ⟨e, hdown heK he hB, he, fun t ht y hy ↦ hev.mpr (hr t ht y hy)⟩

end PositiveCone

namespace CaptureWide

variable {V : CTM.{u}} {c : ColumnSetup M} {i W R : ZFSet.{u}}

/-- If the signs pass at one stage they still pass after forcing with a positive cone. -/
theorem cone_crosses (D : PositiveCone V.carrier c.X n) {θ N j δ : ZFSet.{u}}
    (a : ReadyModel c V e i W R Z D.poset θ N j δ) {G : Set ZFSet.{u}}
    (hg : IsGeneric D.poset G) :
    c.Passing (V.extend _ hg) (genericSubmodel D.poset N G) e (insert i i) δ := by
  have h := a.here.base
  have hs := a.here.sections
  have ha := h.stored a.here.ch
  have hii : insert i i ⊆ j := fun x hx ↦
    (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ a.proper) fun h ↦ a.below h
  have hT := a.model.toElemModel.pool_mem (X := c.X) a.space a.number a.stages
    (a.model.insert a.current a.current) (a.here.one.symm ▸ c.spec.distinct.1)
    (a.here.one.symm ▸ a.inj.1) hii
  have hsub : stagePool c.S c.spec.w e (insert i i) ⊆ c.S := ZFSet.sep_subset
  obtain ⟨hr, hr'⟩ := D.readings_in_model a.forcing a.model.countable h hs a.here.full.fresh
    a.here.full.ccc ha a.space a.algebra hT hsub
    (FreshPool.naturals fun _ hn ↦ h.domain.nat hn) hg
  intro v hv hb E hE t ht
  obtain ⟨hv, -⟩ := ZFSet.mem_inter.mp hv
  obtain ⟨hE, hE'⟩ := ZFSet.mem_inter.mp hE
  obtain ⟨b, hbN, hb', hvb⟩ := hr v hv hb
  obtain ⟨e', heN, he, hEe⟩ := hr' E hE hE'
  refine D.grade_of_eventually h hs ha hg he hb'.toArray hb.toArray a.signs_mem ht (hEe t ht)
    (hvb t ht) ?_
  filter_upwards [D.eventually_tuple hg] with z hz
  exact a.passing b (ZFSet.mem_inter.mpr ⟨hbN, hb'.mem⟩) ⟨hb'.toArray, hb'.inj, fun _ hw n ↦
    FreshPool.anti (fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx) (hb'.pool hw n)⟩ e'
    (ZFSet.mem_inter.mpr ⟨heN, he⟩) _ (h.domain.pair ht (h.tuples_sub D.arity hz))

end CaptureWide

end TopologyByExample.Forcing
