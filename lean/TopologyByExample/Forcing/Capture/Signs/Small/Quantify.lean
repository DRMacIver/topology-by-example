/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Closure

/-!
# Projecting countable quantifiers

An existential choice is recorded at the empty set. Universal
quantification uses a separate section for every object. This gives
closed presentations for both a formula and its negation.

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

private theorem pair_ne_empty (x y : ZFSet.{u}) : ZFSet.pair x y ≠ ∅ := by
  have : ({x} : ZFSet.{u}) ∈ ZFSet.pair x y := ZFSet.mem_pair.mpr (.inl rfl)
  exact fun h ↦ ZFSet.notMem_empty _ (h ▸ this)

theorem Projected.ex (h : m.Projected R) :
    m.Projected (fun t f x ↦ ∃ y ∈ m.objects, R t f (ZFSet.pair x y)) := by
  classical
  obtain ⟨T, ht, hs⟩ := h
  have a := m.alg
  have ha := m.known
  have h₀ := m.domain.empty
  refine ⟨fun t x p ↦ ∃ y ∈ m.objects, ZFSet.pair ∅ y ∈ (unpack p).2 ∧
    m.pull T ∅ t (ZFSet.pair x y) p,
    by unfold Language.pull; trace_def a [ht, m.contains_test], fun t h f hf x hx ↦ ?_⟩
  constructor
  · rintro ⟨y, hy, h'⟩
    obtain ⟨g, hg, hg'⟩ := (hs _ h _ hf _ (m.domain.pair hx hy)).mp h'
    let b : Oracle.{u} := fun z ↦ if z = ∅ then y else g (unpack z).2
    have he : sectionAt b ∅ = g := by funext; simp [sectionAt, b, pair_ne_empty]
    have hT := (safe_pull (m := m) (T := T) (t := t) (x := ZFSet.pair x y)
      (f := f) (g := b) h₀).mpr (he.symm ▸ hg')
    refine ⟨b, fun z hz ↦ ?_, fun i hi j hj h₁ h₂ hbad ↦ ?_⟩
    · unfold b
      split
      · exact hy
      exact hg _ (m.domain.projections hz).2
    obtain ⟨z, hz, hp, he⟩ := hbad
    rw [unpack_pair] at hp
    have hyz : y = z := by simpa [b] using h₂ _ h₀ _ hz hp
    exact hT _ hi _ hj h₁ h₂ (hyz.symm ▸ he)
  rintro ⟨g, hg, h⟩
  have hy := hg _ h₀
  refine ⟨_, hy, (hs _ ‹t ∈ m.space› _ hf _ (m.domain.pair hx hy)).mpr
    ⟨_, hg.sectionAt h₀, (safe_pull h₀).mp ?_⟩⟩
  intro a ha b hb h₁ h₂ hp
  simp only [Language.pull, unpack_pair] at hp
  obtain ⟨c, hc, hcont, he⟩ := hp
  refine h _ ha _ (union hb (single (m.domain.pair h₀ hy))) h₁
    (h₂.union (Meets.singleton m g ∅)) ?_
  simp only [Language.pull, unpack_pair]
  exact ⟨_, hy, ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)), c, hc,
    fun _ hx _ hy h ↦ ZFSet.mem_union.mpr (.inl (hcont _ hx _ hy h)), he⟩

theorem Projected.all (h : m.Projected R) :
    m.Projected (fun t f x ↦ ∀ y ∈ m.objects, R t f (ZFSet.pair x y)) := by
  obtain ⟨T, ht, hs⟩ := h
  have a := m.alg
  have ha := m.known
  refine ⟨fun t x p ↦ ∃ y ∈ m.objects, m.pull T y t (ZFSet.pair x y) p,
    by unfold Language.pull; trace_def a [ht, m.contains_test], fun t h f hf x hx ↦ ?_⟩
  constructor
  · intro hh
    have hy y (hy : y ∈ m.objects) :=
      (hs _ h _ hf _ (m.domain.pair hx hy)).mp (hh y hy)
    choose! g hg hg' using hy
    let b : Oracle.{u} := fun z ↦ g (unpack z).1 (unpack z).2
    refine ⟨b, fun z hz ↦ hg _ (m.domain.projections hz).1 _ (m.domain.projections hz).2,
      fun i hi j hj h₁ h₂ hbad ↦ ?_⟩
    obtain ⟨y, hy, he⟩ := hbad
    have he' : sectionAt b y = g y := by funext; simp [sectionAt, b]
    have hT := (safe_pull (m := m) (T := T) (t := t) (x := ZFSet.pair x y)
      (f := f) (g := b) hy).mpr (he'.symm ▸ hg' _ hy)
    exact hT _ hi _ hj h₁ h₂ he
  rintro ⟨g, hg, h'⟩ y hy
  exact (hs _ h _ hf _ (m.domain.pair hx hy)).mpr
    ⟨_, hg.sectionAt hy, (safe_pull hy).mp (fun i hi j hj h₁ h₂ he ↦
      h' _ hi _ hj h₁ h₂ ⟨_, hy, he⟩)⟩

theorem Formula.both (h : m.Formula R) :
    m.Projected R ∧ m.Projected (fun t f x ↦ ¬ R t f x) := by
  have a := m.alg
  induction h with
  | seed hp =>
    exact ⟨Projected.seed hp, Projected.seed (Read.not a hp)⟩
  | lookup =>
    exact ⟨Projected.lookup (P := Eq) (by trace_def a),
      Projected.lookup (P := fun x y ↦ ¬ x = y) (by trace_def a)⟩
  | neg h ih =>
    exact ⟨ih.2, ih.1.of_iff fun _ _ _ _ _ _ ↦ not_not.symm⟩
  | conj h h' ih ih' =>
    exact ⟨ih.1.and ih'.1, (ih.2.or ih'.2).of_iff fun _ _ _ _ _ _ ↦ by tauto⟩
  | ex h ih =>
    refine ⟨ih.1.ex, ih.2.all.of_iff fun _ _ _ _ _ _ ↦ ?_⟩
    simp
  | pull h he ih => exact ⟨ih.1.pull he, ih.2.pull he⟩
  | of_iff h he ih =>
    exact ⟨ih.1.of_iff he, ih.2.of_iff fun t ht f hf x hx ↦ not_congr (he t ht f hf x hx)⟩

end Language

end TopologyByExample.Forcing.CaptureSmall
