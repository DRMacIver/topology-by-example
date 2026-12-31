/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.Product
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Definability.Operations

/-!
# Orders with ground labels controlling compatibility

Each condition has a positive and a negative label in finitely many coordinates.
Only finitely many numbers occur in a positive label and a given negative label
at the same coordinate. Compatibility follows if every such intersection on
the designated real is already internal to one of the two conditions.

This criterion passes to orders obtained by relabelling the conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitShield

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The positive label of `p` and negative label of `q` do not create any new
intersections on `c`. -/
@[expose] def Fits (X Y n c p q : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, ∀ m ∈ c, ZFSet.pair i m ∈ apply X p → ZFSet.pair i m ∈ apply Y q →
    ZFSet.pair i m ∈ apply X q ∨ ZFSet.pair i m ∈ apply Y p

/-- Ground graphs on a fixed set of conditions, with a sufficient compatibility
test using the real `c` in the extension. -/
structure Guard (M : Set ZFSet.{u}) [TransitiveModel M] (X Y n c : ZFSet.{u})
    (P : ForcingPoset N) : Prop where
  domain : P.P ∈ M
  index : n ∈ M
  finite : Set.Finite {i | i ∈ n}
  x_mem : X ∈ M
  y_mem : Y ∈ M
  x_func : ZFSet.IsFunc P.P (powersetIn M (ZFSet.prod n ZFSet.omega)) X
  y_func : ZFSet.IsFunc P.P (powersetIn M (ZFSet.prod n ZFSet.omega)) Y
  cross : ∀ p ∈ P.P, ∀ q ∈ P.P, Set.Finite {z | z ∈ apply X p ∧ z ∈ apply Y q}
  compat : ∀ p ∈ P.P, ∀ q ∈ P.P, Fits X Y n c p q → Fits X Y n c q p → P.Compat p q

/-- The order admits ground labels controlling compatibility. -/
@[expose] def Shield (M : Set ZFSet.{u}) [TransitiveModel M] (c : ZFSet.{u})
    (P : ForcingPoset N) : Prop :=
  ∃ X Y n, Guard M X Y n c P

/-- The compatibility test for one coordinate without tags. -/
@[expose] def Agrees (X Y c p q : ZFSet.{u}) : Prop :=
  ∀ m ∈ c, m ∈ apply X p → m ∈ apply Y q → m ∈ apply X q ∨ m ∈ apply Y p

variable {M : Set ZFSet.{u}} [TransitiveModel M] {c : ZFSet.{u}} {P Q : ForcingPoset N}

/-- A ground map reflecting compatibility pulls the labels back to its domain. -/
theorem Shield.pullback (h : Shield M c P) {e : ZFSet.{u}} (hd : Q.P ∈ M) (he : e ∈ M)
    (hf : ZFSet.IsFunc Q.P P.P e)
    (hc : ∀ p ∈ Q.P, ∀ q ∈ Q.P, P.Compat (apply e p) (apply e q) → Q.Compat p q) :
    Shield M c Q := by
  obtain ⟨X, Y, n, h⟩ := h
  have ht := powersetIn_mem (prod_mem h.index omega_mem)
  have hx := h.x_mem
  have hy := h.y_mem
  obtain ⟨X', hx', hxf, hxe⟩ := exists_selector_of_definable hd ht
    (P := fun p t ↦ t = apply X (apply e p)) (by zfdef)
    fun _ hp ↦ ⟨_, apply_mem_codomain h.x_func (apply_mem_codomain hf hp), rfl⟩
  obtain ⟨Y', hy', hyf, hye⟩ := exists_selector_of_definable hd ht
    (P := fun p t ↦ t = apply Y (apply e p)) (by zfdef)
    fun _ hp ↦ ⟨_, apply_mem_codomain h.y_func (apply_mem_codomain hf hp), rfl⟩
  refine ⟨X', Y', n, hd, h.index, h.finite, hx', hy', hxf, hyf,
    fun p hp q hq ↦ ?_, fun p hp q hq h₁ h₂ ↦ hc p hp q hq ?_⟩
  · simp only [hxe p hp, hye q hq]
    exact h.cross _ (apply_mem_codomain hf hp) _ (apply_mem_codomain hf hq)
  · simp only [Fits, hxe p hp, hxe q hq, hye p hp, hye q hq] at h₁ h₂
    exact h.compat _ (apply_mem_codomain hf hp) _ (apply_mem_codomain hf hq) h₁ h₂

private theorem tagged {D X : ZFSet.{u}} (hd : D ∈ M) (hx : X ∈ M)
    (hf : ZFSet.IsFunc D (powersetIn M ZFSet.omega) X) :
    ∃ T ∈ M, ZFSet.IsFunc D (powersetIn M (ZFSet.prod {∅} ZFSet.omega)) T ∧
      ∀ p ∈ D, apply T p = ZFSet.prod {∅} (apply X p) := by
  have h0 := singleton_mem (empty_mem M)
  have ht := prod_mem h0 (omega_mem (M := M))
  refine exists_selector_of_definable hd (powersetIn_mem ht)
    (P := fun p t ↦ t = ZFSet.prod {∅} (apply X p)) (by zfdef [definable_prod]) ?_
  intro p hp
  obtain ⟨h, hs⟩ := (mem_powersetIn omega_mem).mp (apply_mem_codomain hf hp)
  refine ⟨_, (mem_powersetIn ht).mpr ⟨prod_mem h0 h, ?_⟩, rfl⟩
  intro z hz
  obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hi, hs hm⟩

/-- One pair of labels per condition suffices, by using one common tag. -/
theorem Shield.single {X Y : ZFSet.{u}} (hd : P.P ∈ M) (hx : X ∈ M) (hy : Y ∈ M)
    (hxf : ZFSet.IsFunc P.P (powersetIn M ZFSet.omega) X)
    (hyf : ZFSet.IsFunc P.P (powersetIn M ZFSet.omega) Y)
    (hc : ∀ p ∈ P.P, ∀ q ∈ P.P, Set.Finite {m | m ∈ apply X p ∧ m ∈ apply Y q})
    (ha : ∀ p ∈ P.P, ∀ q ∈ P.P, Agrees X Y c p q → Agrees X Y c q p → P.Compat p q) :
    Shield M c P := by
  obtain ⟨X', hx', hxf', hxe⟩ := tagged hd hx hxf
  obtain ⟨Y', hy', hyf', hye⟩ := tagged hd hy hyf
  have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have drop (p) (hp : p ∈ P.P) (q) (hq : q ∈ P.P) (h : Fits X' Y' {∅} c p q) :
      Agrees X Y c p q := by
    intro m hm h₁ h₂
    specialize h ∅ h0 m hm
    simp only [hxe p hp, hxe q hq, hye p hp, hye q hq, ZFSet.pair_mem_prod,
      and_iff_right h0] at h
    exact h h₁ h₂
  refine ⟨X', Y', {∅}, hd, singleton_mem (empty_mem M), by simp, hx', hy', hxf', hyf',
    fun p hp q hq ↦ ?_, fun p hp q hq h₁ h₂ ↦ ha p hp q hq (drop p hp q hq h₁)
      (drop q hq p hp h₂)⟩
  refine ((hc p hp q hq).image (ZFSet.pair ∅)).subset ?_
  rintro z ⟨hz, hz'⟩
  rw [hxe p hp] at hz
  rw [hye q hq] at hz'
  obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ⟨m, ⟨hm, (ZFSet.pair_mem_prod.mp hz').2⟩, by rw [ZFSet.mem_singleton.mp hi]⟩

end TopologyByExample.Forcing.OrbitShield
