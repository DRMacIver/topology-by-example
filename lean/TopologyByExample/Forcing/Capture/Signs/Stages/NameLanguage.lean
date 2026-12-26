/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.SectionTests

/-!
# The arithmetic language of an elementary submodel

The subsets of the hereditarily finite core which belong to an elementary submodel
are closed under first-order definitions over the core, so they are the tests of a
numerical language. Equality of size of finite objects and the table of primitive
recursive functions have bounded definitions with parameters in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Elementary Capture.Trace

/-- The subsets of `H` belonging to `N`. -/
def modelTests (N H : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (· ∈ N) H.powerset

section Core

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N H S X B : ZFSet.{u}}
  {P Q : ZFSet.{u} → Prop} {f g : ZFSet.{u} → ZFSet.{u}}

/-- A predicate is a test if its trace belongs to the submodel. -/
theorem modelTest_iff : Test H (modelTests N H) P ↔ ZFSet.sep P H ∈ N :=
  ZFSet.mem_sep.trans (and_iff_right (ZFSet.mem_powerset.mpr ZFSet.sep_subset))

variable (hk : ElemModel V θ N) (hH : H ∈ N) (hsub : H ⊆ N) (hd : Domain H)
include hk hH hsub hd

/-- An expression has a graph in the submodel. -/
theorem expr_graph (hf : Expr H f) :
    ∃ G ∈ N, ∀ z ∈ H, ∀ y ∈ H, ZFSet.pair z y ∈ G ↔ f z = y := by
  have he := hk.empty
  have mk {R : ZFSet.{u} → ZFSet.{u} → Prop} {f : ZFSet.{u} → ZFSet.{u}}
      (h : ZFSet.sep (fun w ↦ ∃ z ∈ H, ∃ y ∈ H, w = ZFSet.pair z y ∧ R z y) H ∈ N)
      (hh : ∀ z ∈ H, ∀ y ∈ H, R z y ↔ f z = y) :
      ∃ G ∈ N, ∀ z ∈ H, ∀ y ∈ H, ZFSet.pair z y ∈ G ↔ f z = y := by
    refine ⟨_, h, fun z hz y hy ↦ ?_⟩
    rw [ZFSet.mem_sep, and_iff_right (hd.pair hz hy), ← hh z hz y hy]
    refine ⟨fun ⟨_, _, _, _, e, h⟩ ↦ ?_, fun h ↦ ⟨z, hz, y, hy, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact h
  induction hf with
  | var => exact mk (R := fun z y ↦ z = y) (by elem_sep_mem) fun _ _ _ _ ↦ Iff.rfl
  | @const c hc =>
    have hc := hsub hc
    exact mk (R := fun _ y ↦ c = y) (by elem_sep_mem) fun _ _ _ _ ↦ Iff.rfl
  | @pair f g hf hg ih ih' =>
    obtain ⟨G, hG, h⟩ := ih
    obtain ⟨G', hG', h'⟩ := ih'
    refine mk (R := fun z y ↦ ∃ u ∈ H, ∃ v ∈ H, y = ZFSet.pair u v ∧ ZFSet.pair z u ∈ G ∧
      ZFSet.pair z v ∈ G') (by elem_sep_mem) fun z hz y hy ↦ ⟨?_, ?_⟩
    · rintro ⟨u, hu, v, hv, rfl, h₁, h₂⟩
      rw [(h _ hz _ hu).mp h₁, (h' _ hz _ hv).mp h₂]
    rintro rfl
    exact ⟨_, hf.mem hd hz, _, hg.mem hd hz, rfl, (h _ hz _ (hf.mem hd hz)).mpr rfl,
      (h' _ hz _ (hg.mem hd hz)).mpr rfl⟩
  | @left f hf ih =>
    obtain ⟨G, hG, h⟩ := ih
    refine mk (R := fun z y ↦ ∃ u ∈ H, ZFSet.pair z u ∈ G ∧ ((∃ v ∈ H, u = ZFSet.pair y v) ∨
      (∀ a ∈ H, ∀ b ∈ H, ¬ u = ZFSet.pair a b) ∧ y = ∅)) (by elem_sep_mem)
      fun z hz y hy ↦ ?_
    have hm := hf.mem hd hz
    have key : (∃ v ∈ H, f z = ZFSet.pair y v) ∨
        (∀ a ∈ H, ∀ b ∈ H, ¬ f z = ZFSet.pair a b) ∧ y = ∅ ↔ (unpack (f z)).1 = y := by
      rcases unpack_cases (f z) with e | e
      · constructor
        · rintro (⟨v, -, e'⟩ | ⟨h', -⟩)
          · simp [e']
          exact (h' _ (hd.projections hm).1 _ (hd.projections hm).2 e).elim
        rintro rfl
        exact .inl ⟨_, (hd.projections hm).2, e⟩
      rw [e]
      constructor
      · rintro (⟨v, -, e'⟩ | ⟨-, rfl⟩)
        · rw [e', unpack_pair] at e
          exact (congrArg Prod.fst e).symm
        rfl
      rintro rfl
      by_cases h' : ∃ a ∈ H, ∃ b ∈ H, f z = ZFSet.pair a b
      · obtain ⟨a, _, b, hb, e'⟩ := h'
        have e₁ := e
        rw [e', unpack_pair] at e₁
        exact .inl ⟨b, hb, e'.trans (congrArg (ZFSet.pair · b) (congrArg Prod.fst e₁))⟩
      push Not at h'
      exact .inr ⟨h', rfl⟩
    rw [← key]
    refine ⟨fun ⟨u, hu, h₁, h₂⟩ ↦ (h _ hz _ hu).mp h₁ ▸ h₂, fun h₂ ↦ ⟨_, hm, ?_, h₂⟩⟩
    exact (h _ hz _ hm).mpr rfl
  | @right f hf ih =>
    obtain ⟨G, hG, h⟩ := ih
    refine mk (R := fun z y ↦ ∃ u ∈ H, ZFSet.pair z u ∈ G ∧ ((∃ v ∈ H, u = ZFSet.pair v y) ∨
      (∀ a ∈ H, ∀ b ∈ H, ¬ u = ZFSet.pair a b) ∧ y = ∅)) (by elem_sep_mem)
      fun z hz y hy ↦ ?_
    have hm := hf.mem hd hz
    have key : (∃ v ∈ H, f z = ZFSet.pair v y) ∨
        (∀ a ∈ H, ∀ b ∈ H, ¬ f z = ZFSet.pair a b) ∧ y = ∅ ↔ (unpack (f z)).2 = y := by
      rcases unpack_cases (f z) with e | e
      · constructor
        · rintro (⟨v, -, e'⟩ | ⟨h', -⟩)
          · simp [e']
          exact (h' _ (hd.projections hm).1 _ (hd.projections hm).2 e).elim
        rintro rfl
        exact .inl ⟨_, (hd.projections hm).1, e⟩
      rw [e]
      constructor
      · rintro (⟨v, -, e'⟩ | ⟨-, rfl⟩)
        · rw [e', unpack_pair] at e
          exact (congrArg Prod.snd e).symm
        rfl
      rintro rfl
      by_cases h' : ∃ a ∈ H, ∃ b ∈ H, f z = ZFSet.pair a b
      · obtain ⟨a, ha, b, _, e'⟩ := h'
        have e₁ := e
        rw [e', unpack_pair] at e₁
        exact .inl ⟨a, ha, e'.trans (congrArg (ZFSet.pair a) (congrArg Prod.snd e₁))⟩
      push Not at h'
      exact .inr ⟨h', rfl⟩
    rw [← key]
    refine ⟨fun ⟨u, hu, h₁, h₂⟩ ↦ (h _ hz _ hu).mp h₁ ▸ h₂, fun h₂ ↦ ⟨_, hm, ?_, h₂⟩⟩
    exact (h _ hz _ hm).mpr rfl

/-- The subsets of the core in the submodel form an algebra of tests. -/
theorem modelTests_algebra : Algebra H (modelTests N H) := by
  have get {P} (h : Test H (modelTests N H) P) : ∃ E ∈ N, ∀ x ∈ H, x ∈ E ↔ P x :=
    ⟨_, modelTest_iff.mp h, fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩
  have put {P Q : ZFSet.{u} → Prop} (h : ZFSet.sep P H ∈ N) (he : ∀ x ∈ H, P x ↔ Q x) :
      Test H (modelTests N H) Q := (modelTest_iff.mpr h).of_iff he
  refine ⟨hd, fun A hA ↦ ZFSet.mem_powerset.mp (ZFSet.mem_sep.mp hA).1, fun P hP ↦ ?_,
    fun P Q hP hQ ↦ ?_, fun P hP ↦ ?_, fun A hA f hf ↦ ?_, fun f g hf hg ↦ ?_, fun f g hf hg ↦ ?_⟩
  · obtain ⟨E, hE, h⟩ := get hP
    exact put (P := fun x ↦ ¬ x ∈ E) (by elem_sep_mem) fun x hx ↦ not_congr (h x hx)
  · obtain ⟨E, hE, h⟩ := get hP
    obtain ⟨F, hF, h'⟩ := get hQ
    exact put (P := fun x ↦ x ∈ E ∧ x ∈ F) (by elem_sep_mem) fun x hx ↦
      and_congr (h x hx) (h' x hx)
  · obtain ⟨E, hE, h⟩ := get hP
    exact put (P := fun z ↦ ∃ y ∈ H, ZFSet.pair y z ∈ E) (by elem_sep_mem) fun z hz ↦
      exists_congr fun y ↦ and_congr_right fun hy ↦ h _ (hd.pair hy hz)
  · have hA := (ZFSet.mem_sep.mp hA).2
    obtain ⟨G, hG, h⟩ := expr_graph hk hH hsub hd hf
    refine put (P := fun z ↦ ∃ y ∈ H, ZFSet.pair z y ∈ G ∧ y ∈ A) (by elem_sep_mem) fun z hz ↦ ?_
    refine ⟨fun ⟨y, hy, he, hh⟩ ↦ (h z hz y hy).mp he ▸ hh, fun hh ↦ ⟨_, hf.mem hd hz, ?_, hh⟩⟩
    exact (h z hz _ (hf.mem hd hz)).mpr rfl
  all_goals
    obtain ⟨G, hG, h⟩ := expr_graph hk hH hsub hd hf
    obtain ⟨G', hG', h'⟩ := expr_graph hk hH hsub hd hg
  · refine put (P := fun z ↦ ∃ y ∈ H, ZFSet.pair z y ∈ G ∧ ZFSet.pair z y ∈ G')
      (by elem_sep_mem) fun z hz ↦ ?_
    refine ⟨fun ⟨y, hy, e, e'⟩ ↦ ((h z hz y hy).mp e).trans ((h' z hz y hy).mp e').symm,
      fun e ↦ ⟨_, hf.mem hd hz, (h z hz _ (hf.mem hd hz)).mpr rfl,
        (h' z hz _ (hf.mem hd hz)).mpr e.symm⟩⟩
  refine put (P := fun z ↦ ∃ y ∈ H, ∃ y' ∈ H, ZFSet.pair z y ∈ G ∧ ZFSet.pair z y' ∈ G' ∧ y ∈ y')
    (by elem_sep_mem) fun z hz ↦ ?_
  refine ⟨fun ⟨y, hy, y', hy', e, e', hh⟩ ↦ (h z hz y hy).mp e ▸ (h' z hz y' hy').mp e' ▸ hh,
    fun hh ↦ ⟨_, hf.mem hd hz, _, hg.mem hd hz, (h z hz _ (hf.mem hd hz)).mpr rfl,
      (h' z hz _ (hg.mem hd hz)).mpr rfl, hh⟩⟩

end Core

section Names

open CaptureFrame CaptureTraces CaptureEvents ForcingPoset Program Language Walsh

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {θ N X S : ZFSet.{u}}

section Setup

variable (hk : ElemModel M.carrier θ N)
  (F : Capture.Trace.Frame M.carrier S X (tests M.carrier X S))
  (hB : tests M.carrier X S ∈ N)
  (hs : Stored M.carrier S (tests M.carrier X S))

include hk hB hs

/-- The core is contained in the submodel. -/
theorem core_sub_model : core F ⊆ N := hk.countable_sub (core_mem hk F hB) (Core.countable F hs)

/-- The numerical language of the submodel on the hereditarily finite core. -/
def modelLanguage : Language.{u} :=
  ⟨core F, modelTests N (core F),
    modelTests_algebra hk (core_mem hk F hB) (core_sub_model hk F hB hs) (Core.domain F),
    ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr (Core.domain F).nat, hk.omega_in⟩,
    core F, ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr fun _ h ↦ h, core_mem hk F hB⟩,
    Core.domain F, fun _ hx ↦ (Core.small F hx).1⟩

/-- The language contains all arithmetic operations. -/
theorem model_numerical (hT : PartitionTight.primSet ∈ N) :
    Numerical (modelLanguage hk F hB hs) := by
  have hH := core_mem hk F hB
  have hsub := core_sub_model hk F hB hs
  have hd := Core.domain F
  have a := modelTests_algebra hk hH hsub hd
  constructor
  · intro f hf
    obtain ⟨g, hg, he⟩ := hk.exists_graph hT hf
    have h : Test (core F) (modelTests N (core F)) (· ∈ g) :=
      modelTest_iff.mpr (by elem_sep_mem)
    have hb : Binary (core F) (modelTests N (core F)) fun _ x ↦ x ∈ g :=
      Unary.app (h.unary a) (.var 1)
    refine Language.Arith.start (m := modelLanguage hk F hB hs) hb ?_
    rintro _ _ ⟨⟨i, j⟩, k⟩
    exact (he _ _ _).trans eq_comm
  have hh {K} (hK : K ∈ N) : ∃ E ∈ N, ∀ w, w ∈ E ↔ w ∈ K ∧
      ∃ x ∈ K, ∃ y ∈ K, w = ZFSet.pair x y ∧ ∃ f ∈ K, (∀ u ∈ x, ∃ v ∈ y, ZFSet.pair u v ∈ f) ∧
        (∀ v ∈ y, ∃ u ∈ x, ZFSet.pair u v ∈ f) ∧ ∀ u ∈ x, ∀ u' ∈ x, ∀ v ∈ y, ∀ v' ∈ y,
          ZFSet.pair u v ∈ f → ZFSet.pair u' v' ∈ f → (u = u' ↔ v = v') :=
    ⟨_, by elem_sep_mem, fun _ ↦ ZFSet.mem_sep⟩
  obtain ⟨E, hE, h⟩ := hh hH
  have hE' : E ∈ modelTests N (core F) := ZFSet.mem_sep.mpr
    ⟨ZFSet.mem_powerset.mpr fun w hw ↦ ((h w).mp hw).1, hE⟩
  have hb : Binary (core F) (modelTests N (core F)) fun x y ↦ ZFSet.pair x y ∈ E := by
    trace_def a
  refine Read.of_iff hd hb fun ρ hρ ↦ ?_
  refine (h _).trans ((and_iff_right (hd.pair (hρ 0) (hρ 1))).trans ?_)
  constructor
  · rintro ⟨x, hx, y, hy, he, hh⟩
    obtain ⟨h₀, h₁⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₀ ▸ hx, h₁ ▸ hy, h₀ ▸ h₁ ▸ (size_eq_iff F hx hy).mpr hh⟩
  exact fun ⟨hx, hy, he⟩ ↦ ⟨_, hx, _, hy, rfl, (size_eq_iff F hx hy).mp he⟩

end Setup

end Names

end TopologyByExample.Forcing.CaptureSmall
