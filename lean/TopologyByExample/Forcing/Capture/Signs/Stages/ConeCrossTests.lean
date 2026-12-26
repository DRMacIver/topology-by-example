/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Letters.BasisMove
public import TopologyByExample.Forcing.Capture.Signs.Letters.ExamReading
public import TopologyByExample.Forcing.Capture.Signs.Models.ExamCodes
public import TopologyByExample.Forcing.Boolean.Definable
public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.Capture.Frame.Events.Agreement
public import TopologyByExample.Forcing.Capture.Frame.Events.Represent
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Extension
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored

/-!
# Reading a basis of a cone extension by a basis of the ground

A basis in an extension by a positive cone is read by one ground basis of the joint
parameter: the old parameter together with a tuple of the cone. The ground
basis lists distinct variables from the pool at every value of the joint parameter, and
not only near the generic tuple.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureEvents CaptureFrame CaptureTraces CaptureSmall CaptureSmall.Germ Filter
open CaptureSmall.Language
open Capture.Trace (Stored unpack unpack_pair row binary_row)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X S T E A p v : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Use one code below a condition and a constant elsewhere. -/
theorem CaptureEvents.Code.patch (he : Code P S E) (hs : S ∈ M.carrier) (hp : p ∈ P.P)
    (ha : A ∈ M.carrier) (hsub : A ⊆ S) :
    ∃ F, Code P S F ∧ ∀ x : P.Generics,
      (p ∈ x.val → eval S F x.val = eval S E x.val) ∧ (p ∉ x.val → eval S F x.val = A) := by
  let R q u := (P.Le q p ∧ At E q u) ∨ ((∀ r ∈ P.P, P.Le r q → ¬ P.Le r p) ∧ u ∈ A)
  have hd : Definable2 M.carrier R := by
    have hP := P.P_mem
    have hE := he.mem
    have hp' := trans hP hp
    unfold R
    zfdef [def_at, definable_le P]
  have hc : Code P S (ZFSet.pairSep R P.P S) := .of_pred hs hd fun q _ r _ hr u _ h ↦
    h.imp (fun h ↦ ⟨hr.trans h.1, he.down hr h.2⟩)
      fun h ↦ ⟨fun o ho hor ↦ h.1 o ho (hor.trans hr), h.2⟩
  refine ⟨_, hc, fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
  · ext u
    rw [hc.eval_iff, he.eval_iff]
    constructor
    · rintro ⟨q, hq, h⟩
      rcases (Filling.pair_mem_pairSep.mp h).2.2 with h | h
      · exact ⟨q, hq, h.2⟩
      obtain ⟨r, hr, hrq, hrp⟩ := x.property.directed hq hx
      exact (h.1 r (x.property.subset hr) hrq hrp).elim
    intro h
    obtain ⟨q, hq, hqp, h⟩ := he.meet x.property.toIsFilter hx h
    exact ⟨q, hq, Filling.pair_mem_pairSep.mpr ⟨x.property.subset hq, (he.parts h).2,
      .inl ⟨hqp, h⟩⟩⟩
  have hn : ¬ ∀ q ∈ x.val, P.Compat q p := fun h ↦ hx (x.property.mem_of_compat hp h)
  push Not at hn
  obtain ⟨q, hq, hn⟩ := hn
  ext u
  rw [hc.eval_iff]
  constructor
  · rintro ⟨r, hr, h⟩
    exact ((Filling.pair_mem_pairSep.mp h).2.2.resolve_left fun h ↦
      hx (x.property.upward hr hp h.1)).2
  exact fun h ↦ ⟨q, hq, Filling.pair_mem_pairSep.mpr ⟨x.property.subset hq, hsub h,
    .inr ⟨fun r hr hrq hrp ↦ hn ⟨r, hr, hrq, hrp⟩, h⟩⟩⟩

/-- Every Borel array of an extension with entries in a ground pool is the value of a
code which gives such an array in all extensions. -/
theorem CaptureSmall.Germ.exists_arrayCode (h : Base M.carrier X S) (hs : Sections M.carrier X)
    (hc : HasCCC M.carrier P) (hT : T ∈ M.carrier) (hsub : T ⊆ S) (hω : ZFSet.omega ⊆ T)
    (hg : IsGeneric P G) (hv : Array S (tests (M.extend _ hg).carrier X S) v)
    (hp : ∀ t ∈ S, ∀ n, seq v t n ∈ T) :
    ∃ A, ArrayCode P X S T A ∧ eval S A G = v := by
  have hM : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have a := h.algebra hs
  have hvS : v ⊆ S := (h.lift hM).test_sub hv.mem
  obtain ⟨B, hB⟩ := family P h.basis
  obtain ⟨E, hE, hEv⟩ := hB.represent h.basis hc hg (h.generated_extension hM hs ▸ hv.mem)
  have hn : Named P S (tests M.carrier X S) E := hB.named h.basis hE
  obtain ⟨τ, hτ, hτn, hτv⟩ := (h.lift hM).test_mem hv.mem
  obtain ⟨F, hF, hFτ⟩ := read_name P h.mem_S hτ hτn
  have hFv : eval S F G = v := by
    ext u
    rw [eval, ZFSet.mem_sep]
    exact ⟨fun hu ↦ hτv ▸ (hFτ G hg u hu.1).mp hu.2,
      fun hu ↦ ⟨hvS hu, (hFτ G hg u (hvS hu)).mpr (hτv.symm ▸ hu)⟩⟩
  obtain ⟨p₁, hp₁, hsame⟩ := same_of_eq h.mem_S hn.toCode hF hg (hEv.trans hFv.symm)
  let D := ZFSet.prod S ZFSet.omega
  have hD : D ∈ M.carrier := prod_mem h.mem_S omega_mem
  let σ : ℕ → ZFSet.{u} := fun | 0 => τ | 1 => check P.one D | _ => check P.one T
  have hR : TreePoset.Uniform.{u} fun _ _ ρ ↦ ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) :=
    .bounded (PureDelta0.isFunc 1 2 0)
  have hσ (i) : σ i ∈ M.carrier := by
    rcases i with _ | _ | i
    exacts [hτ, check_mem P.one_mem hD, check_mem P.one_mem hT]
  have hσ' (i) : IsName P.P (σ i) := by
    rcases i with _ | _ | i
    exacts [hτn, isName_check P.one_mem_P _, isName_check P.one_mem_P _]
  have key (x : P.Generics) : (∃ q ∈ x.val, hR.Forced M.carrier P.P P.le q σ) ↔
      ZFSet.IsFunc D T (val x.val τ) := by
    rw [← hR.truth hσ hσ' x.property]
    simp only [Function.comp_apply, σ, val_check x.property.one_mem]
  have hvT : ZFSet.IsFunc D T v := by
    refine ⟨fun z hz ↦ ?_, hv.func.2⟩
    obtain ⟨u, hu, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hv.func.1 hz)
    obtain ⟨t, ht, n, hn, rfl⟩ := ZFSet.mem_prod.mp hu
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ZFSet.pair_mem_prod.mpr ⟨hu, (hv.at_iff ht hn).mp hz ▸ hp t ht n⟩
  obtain ⟨p₂, hp₂, hf⟩ := (key ⟨G, hg⟩).mpr (hτv.symm ▸ hvT)
  obtain ⟨p, hpG, h₁, h₂⟩ := hg.directed hp₁ hp₂
  have hall (x : P.Generics) (hx : p ∈ x.val) : ZFSet.IsFunc D T (eval S E x.val) := by
    have hx₁ := x.property.upward hx h₁.mem_right h₁
    have hx₂ := x.property.upward hx h₂.mem_right h₂
    have hf := (key x).mp ⟨p₂, hx₂, hf⟩
    have he : eval S E x.val = val x.val τ := by
      rw [hsame.eq h.mem_S hn.toCode hF x.property hx₁]
      ext u
      rw [eval, ZFSet.mem_sep]
      refine ⟨fun hu ↦ (hFτ _ x.property u hu.1).mp hu.2, fun hu ↦ ?_⟩
      have huS : u ∈ S := by
        obtain ⟨w, hw, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hu)
        obtain ⟨t, ht, n, hn, rfl⟩ := ZFSet.mem_prod.mp hw
        exact a.pair (a.pair ht (a.nat hn)) (hsub hy)
      exact ⟨huS, (hFτ _ x.property u huS).mpr hu⟩
    exact he.symm ▸ hf
  have h0 : (∅ : ZFSet.{u}) ∈ T := hω (zfNat_mem_omega 0)
  obtain ⟨A, hA, hA0⟩ := array_of_listing (G := fun _ _ y ↦ y = ∅) a h.naturals
    ⟨by trace_def a, fun _ _ _ _ ↦ ⟨∅, ⟨a.empty, rfl⟩, fun _ h ↦ h.2⟩⟩
  obtain ⟨Q, hQ, hh⟩ := hn.toCode.patch h.mem_S (hg.subset hpG) (h.test_mem hA.mem)
    (h.test_sub hA.mem)
  have hor (x : P.Generics) : Array S (tests (M.extend _ x.property).carrier X S)
      (eval S Q x.val) ∧ ∀ t ∈ S, ∀ n, seq (eval S Q x.val) t n ∈ T := by
    have hx' : M.carrier ⊆ (M.extend _ x.property).carrier :=
      subset_genericExtension _ x.property.one_mem
    by_cases hx : p ∈ x.val
    · rw [(hh x).1 hx]
      have hf := hall x hx
      refine ⟨⟨((configuration_iff h hs).mp hn).2 _ x.property, ?_⟩, fun t ht n ↦ ?_⟩
      · refine ⟨fun z hz ↦ ?_, hf.2⟩
        obtain ⟨u, hu, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hu, hsub hy⟩
      exact apply_mem_codomain hf (ZFSet.pair_mem_prod.mpr ⟨ht, zfNat_mem_omega n⟩)
    rw [(hh x).2 hx]
    refine ⟨⟨h.tests_mono hx' hA.mem, hA.func⟩, fun t ht n ↦ ?_⟩
    rw [seq, hA0 t ht _ (zfNat_mem_omega n)]
    exact h0
  exact ⟨Q, ⟨hQ, fun x ↦ (hor x).1, fun x ↦ (hor x).2⟩, ((hh ⟨G, hg⟩).1 hpG).trans hEv⟩

/-- Read a joint array at the two components of a single parameter. -/
theorem CaptureSmall.Germ.exists_flat {B f : ZFSet.{u}} (a : Capture.Trace.Algebra S B)
    (hω : ZFSet.omega ∈ B) (hf : f ∈ arraysOn S B S) :
    ∃ g, Array S B g ∧ ∀ w ∈ S, ∀ i,
      seq g w i = atLetter f (joinArg (unpack w).1 i) (unpack w).2 := by
  have hb := binary_row a (ZFSet.mem_sep.mp hf).1
  have hr w (hw : w ∈ S) l (hl : l ∈ ZFSet.omega) y :
      row f (ZFSet.pair (ZFSet.pair (unpack w).1 l) (unpack w).2) y ↔
        atLetter f (ZFSet.pair (unpack w).1 l) (unpack w).2 = y :=
    row_atLetter hf (a.pair (a.projections hw).1 (a.nat hl)) (a.projections hw).2
  obtain ⟨g, hg, hh⟩ := array_of_listing (G := fun w l y ↦
    row f (ZFSet.pair (ZFSet.pair (unpack w).1 l) (unpack w).2) y) a hω
    ⟨by trace_def a [hb], fun w hw l hl ↦ ⟨_, ⟨atLetter_mem hf
      (a.pair (a.projections hw).1 (a.nat hl)) (a.projections hw).2, (hr w hw l hl _).mpr rfl⟩,
      fun _ h ↦ ((hr w hw l hl _).mp h.2).symm⟩⟩
  exact ⟨g, hg, fun w hw i ↦ ((hr w hw _ (zfNat_mem_omega i) _).mp
    (hh w hw _ (zfNat_mem_omega i))).symm⟩

namespace PositiveCone

variable {n : ZFSet.{u}} (C : PositiveCone M.carrier X n)

/-- A basis in the extension is read by a ground basis on the same pool. At every
joint parameter the ground list has no repetitions and stays in the pool. -/
theorem read_basis (h : Base M.carrier X S) (hs : Sections M.carrier X)
    (hf : FreshSections M.carrier X) (hc : TraceCCC M.carrier X)
    (ha : Stored M.carrier S (tests M.carrier X S)) (hT : T ∈ M.carrier) (hsub : T ⊆ S)
    (hω : ZFSet.omega ⊆ T) (hg : IsGeneric C.poset G)
    (hv : Basis S (tests (M.extend _ hg).carrier X S) T v) :
    ∃ b, Basis S (tests M.carrier X S) T b ∧ ∀ t ∈ S, ∀ i,
      ∀ᶠ z in C.filter hg, seq b (ZFSet.pair t z) i = seq v t i := by
  obtain ⟨A, hA, rfl⟩ := exists_arrayCode h hs (C.ccc hc) hT hsub hω hg hv.toArray
    fun t ht n ↦ hv.pool ht n
  obtain ⟨B⟩ := C.fixedBasis h hs hf hc ha hT hsub hω hA
  let m := language (h.frame hs)
  obtain ⟨k, hk, hk'⟩ := joint_positions (m := m) B.basis.toArray
    (G := fun t z i ↦ jointMove B.v B.f t z i) (jointMove_code (m := m) B.basis B.array)
  obtain ⟨b, hb, hb'⟩ := exists_flat (h.algebra hs) h.naturals hk
  have hv' w (hw : w ∈ S) i :
      seq b w i = seq B.v (unpack w).1 (jointMove B.v B.f (unpack w).1 (unpack w).2 i) := by
    obtain ⟨ht, hz⟩ := h.domain.projections hw
    exact (hb' w hw i).trans (hk' _ ht _ hz i)
  refine ⟨b, ⟨hb, fun w hw i j he ↦ ?_, fun w hw i ↦ ?_⟩, fun t ht i ↦ ?_⟩
  · rw [hv' w hw, hv' w hw] at he
    exact (jointMove B.v B.f _ _).injective (B.basis.inj (h.domain.projections hw).1 he)
  · rw [hv' w hw]
    exact B.sub (B.basis.pool (h.domain.projections hw).1 _)
  filter_upwards [C.eventually_tuple hg,
    B.eventually_move h hs ha ht ⟨G, hg⟩ (hv.inj ht) i] with z hz he
  rw [hv' _ (h.domain.pair ht (h.tuples_sub C.arity hz)), unpack_pair]
  exact he

/-- A test in the extension is read by one ground test of the joint parameter. -/
theorem read_test (h : Base M.carrier X S) (hs : Sections M.carrier X)
    (hc : TraceCCC M.carrier X) (hg : IsGeneric C.poset G)
    (he : E ∈ tests (M.extend _ hg).carrier X S) :
    ∃ e ∈ tests M.carrier X S, ∀ t ∈ S, ∀ y ∈ S,
      ∀ᶠ z in C.filter hg, row e (ZFSet.pair t z) y ↔ row E t y := by
  have hM : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨B, hB⟩ := family C.poset h.basis
  obtain ⟨F, hF, rfl⟩ := hB.represent h.basis (C.ccc hc) hg (h.generated_extension hM hs ▸ he)
  obtain ⟨e, he, hr⟩ := C.read_exam h hs hc (hB.named h.basis hF)
  exact ⟨e, he, fun t ht y hy ↦ hr t ht y hy ⟨G, hg⟩⟩

end PositiveCone

end TopologyByExample.Forcing
