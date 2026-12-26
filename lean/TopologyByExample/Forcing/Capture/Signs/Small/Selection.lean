/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Choice
public import TopologyByExample.Forcing.Capture.Signs.Small.Quantify

/-!
# Uniform selection for arithmetical predicates

A single oracle codes an input function and a second function witnessing
its membership in the projected set. Each forbidden pair of finite patterns
can be checked on a finite part of this combined oracle.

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

/-- Every forbidden pair of patterns is absent from this finite state. -/
def Permits (m : Language.{u}) (T : Obstruction.{u}) (x t d : ZFSet.{u}) :=
  ∀ a ∈ m.objects, ∀ b ∈ m.objects,
    (∀ i ∈ m.objects, ∀ y ∈ m.objects, ZFSet.pair i y ∈ a →
      ∃ z ∈ m.objects, ZFSet.pair i z ∈ d ∧ (unpack z).1 = y) →
    (∀ i ∈ m.objects, ∀ y ∈ m.objects, ZFSet.pair i y ∈ b →
      ∃ z ∈ m.objects, ZFSet.pair i z ∈ d ∧ (unpack z).2 = y) →
    ¬ T t x (ZFSet.pair a b)

theorem permits_test (hT : Ternary m.space m.tests T) (hx : x ∈ m.objects) :
    Binary m.space m.tests (m.Permits T x) := by
  have a := m.alg
  have ha := m.known
  have hx' := m.sub hx
  unfold Permits
  trace_def a [hT]

theorem Safe.feasible (hs : m.Safe T t x f g) (hf : m.Total f) (hg : m.Total g) :
    Pruning.Feasible m.objects (fun t d ↦ Single m.objects d ∧ m.Permits T x t d) t := by
  let z : Oracle.{u} := fun i ↦ ZFSet.pair (f i) (g i)
  have hz : m.Total z := fun i hi ↦ m.domain.pair (hf _ hi) (hg _ hi)
  refine ⟨m.Meets z, Meets.empty _ _, fun d _ hd ↦ ⟨⟨?_, ?_⟩, ?_⟩⟩
  · exact fun i hi _ hy _ hy' h h' ↦ (hd _ hi _ hy h).symm.trans (hd _ hi _ hy' h')
  · intro a ha b hb h₁ h₂
    refine hs _ ha _ hb ?_ ?_
    · intro i hi y hy hp
      obtain ⟨w, hw, h, rfl⟩ := h₁ i hi y hy hp
      rw [← hd i hi w hw h]
      simp [z]
    intro i hi y hy hp
    obtain ⟨w, hw, h, rfl⟩ := h₂ i hi y hy hp
    rw [← hd i hi w hw h]
    simp [z]
  intro i hi
  refine ⟨_, hz i hi, fun j hj y hy hp ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hp with he | hm
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  exact hd j hj y hy hm

theorem Approximated.safe (ha : m.Approximated (m.Permits T x) t f) (hf : m.Total f) :
    m.Safe T t x (fun i ↦ (unpack (f i)).1) (fun i ↦ (unpack (f i)).2) := by
  intro a ha' b hb h₁ h₂
  have hh := ((m.finite a ha').union (m.finite b hb)).image (fun z ↦ (unpack z).1)
  have hi : ∀ i ∈ (fun z ↦ (unpack z).1) '' ({z | z ∈ a} ∪ {z | z ∈ b}),
      i ∈ m.objects := by
    rintro _ ⟨p, h | h, rfl⟩
    · exact (m.domain.projections (m.domain.trans ha' h)).1
    exact (m.domain.projections (m.domain.trans hb h)).1
  obtain ⟨d, hd, hp, he⟩ := ha _ hh hi
  refine hp a ha' b hb (fun i hi y hy h ↦ ⟨_, hf i hi, he i ?_, h₁ _ hi _ hy h⟩)
    (fun i hi y hy h ↦ ⟨_, hf i hi, he i ?_, h₂ _ hi _ hy h⟩)
  · exact ⟨_, Or.inl h, by simp⟩
  exact ⟨_, Or.inr h, by simp⟩

theorem Visible.left {f : ZFSet.{u} → Oracle.{u}} (hf : m.Visible f) :
    m.Visible (fun t i ↦ (unpack (f t i)).1) := by
  have a := m.alg
  have ha := m.known
  refine ⟨fun _ ht _ hi ↦ (m.domain.projections (hf.total _ ht _ hi)).1, ?_⟩
  have ht : Ternary m.space m.tests fun t x y ↦ ∃ z ∈ m.objects,
      (x ∈ m.objects ∧ f t x = z) ∧ (unpack z).1 = y := by trace_def a [hf.graph]
  refine Read.of_iff a.toDomain ht fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, _, ⟨hx, rfl⟩, he⟩
    exact ⟨hx, he⟩
  exact fun h ↦ ⟨_, hf.total _ (hρ 0) _ h.1, ⟨h.1, rfl⟩, h.2⟩

theorem Complete.select (hm : m.Complete) (hr : m.Formula R) (hx : x ∈ m.objects) :
    ∃ g, m.Visible g ∧ ∀ t ∈ m.space, (∃ f, m.Total f ∧ R t f x) → R t (g t) x := by
  obtain ⟨T, ht, he⟩ := hr.both.1
  obtain ⟨w, hw, hw'⟩ := hm _ (permits_test ht hx)
  refine ⟨_, hw.left, ?_⟩
  rintro t ht ⟨f, hf, hr⟩
  obtain ⟨g, hg, hs⟩ := (he _ ht _ hf x hx).mp hr
  have ha := (hw' _ ht (hs.feasible hf hg)).safe (hw.total _ ht)
  exact (he _ ht _ (hw.left.total _ ht) _ hx).mpr
    ⟨_, fun _ hi ↦ (m.domain.projections (hw.total _ ht _ hi)).2, ha⟩

theorem Complete.project (hm : m.Complete) (hr : m.Formula R) (hx : x ∈ m.objects) :
    Unary m.space m.tests fun t ↦ ∃ f, m.Total f ∧ R t f x := by
  obtain ⟨g, hg, hs⟩ := hm.select hr hx
  have ht := Binary.app (hr.eval hg) (.var 0) (.const (m.sub hx))
  refine Read.of_iff m.alg.toDomain ht fun ρ hρ ↦ ?_
  exact ⟨fun h ↦ ⟨_, hg.total _ (hρ 0), h.2⟩, fun h ↦ ⟨hx, hs _ (hρ 0) h⟩⟩

end Language

end TopologyByExample.Forcing.CaptureSmall
