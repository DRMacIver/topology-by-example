/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Projection

/-!
# Logical operations with closed presentations

Separate sections in one auxiliary function give simultaneous
witnesses. A disjunction fails if there are finite obstructions to
both alternatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {R Q : Predicate.{u}}
  {T U : Obstruction.{u}} {x y k t : ZFSet.{u}} {f g : Oracle.{u}}

theorem Projected.of_iff (h : m.Projected R) (he : ∀ t ∈ m.space, ∀ f, m.Total f →
    ∀ x ∈ m.objects, R t f x ↔ Q t f x) : m.Projected Q := by
  obtain ⟨T, ht, hs⟩ := h
  exact ⟨_, ht, fun t a f b x c ↦ (he _ a _ b _ c).symm.trans (hs _ a _ b _ c)⟩

theorem Projected.seed {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Binary m.space m.tests P) : m.Projected (fun t _ x ↦ P t x) := by
  have a := m.alg
  refine ⟨fun t x _ ↦ ¬ P t x, by trace_def a [h], fun t _ f _ x _ ↦ ?_⟩
  constructor
  · exact fun e ↦ ⟨_, m.zero, fun _ _ _ _ _ _ h ↦ h e⟩
  rintro ⟨g, -, he⟩
  exact of_not_not (he _ m.domain.empty _ m.domain.empty (Meets.empty m f) (Meets.empty m g))

theorem Projected.lookup {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Binary m.space m.tests P) :
    m.Projected (fun _ f x ↦ P (f (unpack x).1) (unpack x).2) := by
  have a := m.alg
  have ha := m.known
  refine ⟨fun _ x p ↦ ∃ y ∈ m.objects, ZFSet.pair (unpack x).1 y ∈ (unpack p).1 ∧
    ¬ P y (unpack x).2, by trace_def a [h], fun t _ f hf x hx ↦ ?_⟩
  have h₁ := (m.domain.projections hx).1
  constructor
  · refine fun hh ↦ ⟨_, m.zero, fun i _ j _ hi _ ↦ ?_⟩
    rintro ⟨y, hy, hp, hh'⟩
    rw [unpack_pair] at hp
    exact hh' ((hi _ h₁ _ hy hp) ▸ hh)
  rintro ⟨g, -, he⟩
  by_contra hn
  apply he _ (single (m.domain.pair h₁ (hf _ h₁))) _ m.domain.empty
    (Meets.singleton m f _) (Meets.empty m g)
  exact ⟨_, hf _ h₁, by simp, hn⟩

theorem Projected.pull {a : Oracle.{u}} (h : m.Projected R) (ha : Expr m.objects a) :
    m.Projected (fun t f x ↦ R t f (a x)) := by
  obtain ⟨T, ht, hs⟩ := h
  exact ⟨fun t x ↦ T t (a x), ht.app (.var 0) (expr_term ha (.var 1)) (.var 2),
    fun _ he _ hf _ hx ↦ hs _ he _ hf _ (ha.mem m.domain hx)⟩

theorem Projected.and (h : m.Projected R) (h' : m.Projected Q) :
    m.Projected (fun t f x ↦ R t f x ∧ Q t f x) := by
  classical
  obtain ⟨T, ht, hs⟩ := h
  obtain ⟨U, hu, hs'⟩ := h'
  have a := m.alg
  have ha := m.known
  have h₀ := m.domain.nat (zfNat_mem_omega 0)
  have h₁ := m.domain.nat (zfNat_mem_omega 1)
  have h₀' := m.sub h₀
  have h₁' := m.sub h₁
  refine ⟨fun t x p ↦ m.pull T (zfNat 0) t x p ∨ m.pull U (zfNat 1) t x p,
    by unfold Language.pull; trace_def a [ht, hu, m.contains_test], fun t h f hf x hx ↦ ?_⟩
  beta_reduce
  rw [hs _ h _ hf _ hx, hs' _ h _ hf _ hx]
  constructor
  · rintro ⟨⟨g, hg, hT⟩, y, hy, hU⟩
    let b : Oracle.{u} := fun z ↦
      if (unpack z).1 = zfNat 0 then g (unpack z).2 else y (unpack z).2
    have hb₀ : sectionAt b (zfNat 0) = g := by funext; simp [sectionAt, b]
    have hb₁ : sectionAt b (zfNat 1) = y := by
      funext
      simp [sectionAt, b, PartitionForcing.zfNat_injective.ne (by decide : 1 ≠ 0)]
    have ht' := (safe_pull (m := m) (T := T) (t := t) (x := x) (f := f) (g := b) h₀).mpr
      (hb₀.symm ▸ hT)
    have hu' := (safe_pull (m := m) (T := U) (t := t) (x := x) (f := f) (g := b) h₁).mpr
      (hb₁.symm ▸ hU)
    refine ⟨_, ?_, fun i hi j hj h₁ h₂ hp ↦ hp.elim
      (ht' i hi j hj h₁ h₂) (hu' i hi j hj h₁ h₂)⟩
    intro z hz
    unfold b
    split
    · exact hg _ (m.domain.projections hz).2
    exact hy _ (m.domain.projections hz).2
  rintro ⟨g, hg, he⟩
  exact ⟨⟨_, hg.sectionAt h₀, (safe_pull h₀).mp fun i hi j hj h₁ h₂ hbad ↦
      he _ hi _ hj h₁ h₂ (.inl hbad)⟩,
    _, hg.sectionAt h₁, (safe_pull h₁).mp fun i hi j hj h₁ h₂ hbad ↦
      he _ hi _ hj h₁ h₂ (.inr hbad)⟩

/-- A pair of finite collections contains an obstruction. -/
def Hit (m : Language.{u}) (T : Obstruction.{u}) : Obstruction.{u} :=
  fun t x p ↦ ∃ a ∈ m.objects, ∃ b ∈ m.objects, T t x (ZFSet.pair a b) ∧
    (∀ y ∈ m.objects, y ∈ a → y ∈ (unpack p).1) ∧ ∀ y ∈ m.objects, y ∈ b → y ∈ (unpack p).2

theorem hit_test (ht : Ternary m.space m.tests T) :
    Ternary m.space m.tests (m.Hit T) := by
  have a := m.alg
  have ha := m.known
  unfold Hit
  trace_def a [ht]

theorem Safe.miss (h : m.Safe T t x f g) {a b : ZFSet.{u}} (ha : m.Meets f a)
    (hb : m.Meets g b) : ¬ m.Hit T t x (ZFSet.pair a b) := by
  unfold Hit
  rw [unpack_pair]
  rintro ⟨i, hi, j, hj, ht, he, he'⟩
  exact h i hi j hj (fun _ hx _ hy hp ↦ ha _ hx _ hy (he _ (m.domain.pair hx hy) hp))
    (fun _ hx _ hy hp ↦ hb _ hx _ hy (he' _ (m.domain.pair hx hy) hp)) ht

theorem Projected.or (h : m.Projected R) (h' : m.Projected Q) :
    m.Projected (fun t f x ↦ R t f x ∨ Q t f x) := by
  obtain ⟨T, ht, hs⟩ := h
  obtain ⟨U, hu, hs'⟩ := h'
  have a := m.alg
  refine ⟨fun t x p ↦ m.Hit T t x p ∧ m.Hit U t x p,
    by trace_def a [hit_test ht, hit_test hu], fun t h f hf x hx ↦ ?_⟩
  beta_reduce
  rw [hs _ h _ hf _ hx, hs' _ h _ hf _ hx]
  constructor
  · rintro (⟨g, hg, he⟩ | ⟨g, hg, he⟩)
    · exact ⟨g, hg, fun _ _ _ _ h₁ h₂ h ↦ he.miss h₁ h₂ h.1⟩
    exact ⟨g, hg, fun _ _ _ _ h₁ h₂ h ↦ he.miss h₁ h₂ h.2⟩
  rintro ⟨g, hg, he⟩
  by_cases hT : m.Safe T t x f g
  · exact .inl ⟨g, hg, hT⟩
  right
  refine ⟨g, hg, fun i hi j hj h₁ h₂ hbad ↦ ?_⟩
  unfold Safe at hT
  push Not at hT
  obtain ⟨i', hi', j', hj', h₁', h₂', hbad'⟩ := hT
  apply he _ (union hi hi') _ (union hj hj') (h₁.union h₁') (h₂.union h₂')
  simp only [Hit, unpack_pair]
  exact ⟨⟨_, hi', _, hj', hbad', fun _ _ h ↦ ZFSet.mem_union.mpr (.inr h),
    fun _ _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩, _, hi, _, hj, hbad,
    fun _ _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩

end Language

end TopologyByExample.Forcing.CaptureSmall
