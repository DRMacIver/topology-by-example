/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Topology.Separation.Regular
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Binary tests on the Stone–Čech compactification

A row succeeds only if the function takes prescribed, opposite values
on every pair. Each function fails all sufficiently late rows because
it is constant on some member of the given family. Principal points
are reserved for switching off any accidental successes.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Function Filter Topology
open TopologyByExample.OpenProblems.TkachukCpOpenProblems

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CpBoolean

/-- The underlying compactification. -/
abbrev B := Ultrafilter ℕ

/-- Binary continuous functions, with pointwise convergence. -/
abbrev D := CpSpaceBool B

/-- A position specifies a row, a column and a prescribed bit. -/
abbrev Loc := ℕ × ℕ × Bool

/-- A family of distinct nonprincipal points on which the finite
row patterns eventually fail for every continuous function. -/
structure Tests where
  /-- A point for each position. -/
  p : Loc → B
  /-- Different positions use distinct points. -/
  inj : Injective p
  /-- Principal points are reserved for the switches. -/
  free : ∀ i (n : ℕ), p i ≠ pure n
  /-- Each continuous function eventually agrees on some tested pair. -/
  same : ∀ f : D, ∀ᶠ n in atTop, ∃ i ≤ n, f.val (p (n, i, false)) = f.val (p (n, i, true))

private theorem select {A : Type} (V : ℕ → Set A) (hV : ∀ i, (V i).Infinite) :
    ∃ f : ℕ → A, Injective f ∧ ∀ n, f n ∈ V n := by
  choose step hm hs using fun n (prev : Fin n → A) ↦
    (hV n).exists_notMem_finite (finite_range prev)
  let f (n : ℕ) := Nat.strongRecOn n (motive := fun _ ↦ A)
    (fun n prev ↦ step n fun i ↦ prev i.val i.isLt)
  have he (n : ℕ) : f n = step n (fun i ↦ f i.val) := by
    unfold f
    rw [Nat.strongRecOn_eq]
  have hn {i j : ℕ} (h : i < j) : f j ≠ f i := by
    rw [he j]
    exact fun e ↦ hs j (fun k ↦ f k.val) ⟨⟨i, h⟩, e.symm⟩
  refine ⟨f, ?_, fun n ↦ (he n).symm ▸ hm n (fun k ↦ f k.val)⟩
  intro i j e
  exact le_antisymm (le_of_not_gt (fun h ↦ hn h e)) (le_of_not_gt (fun h ↦ hn h e.symm))

theorem tests (V : ℕ → Set B) (hV : ∀ i, (V i).Infinite)
    (hp : ∀ i n, pure n ∉ V i)
    (hc : ∀ f : B → Bool, Continuous f → ∃ i, ∀ x ∈ V i, ∀ y ∈ V i, f x = f y) :
    Nonempty Tests := by
  obtain ⟨e⟩ : Nonempty (ℕ ≃ Loc) := nonempty_equiv_of_countable
  obtain ⟨g, hg, hm⟩ := select (fun i ↦ V (e i).2.1) (fun _ ↦ hV _)
  let p := g ∘ e.symm
  have hv (i : Loc) : p i ∈ V i.2.1 := by simpa [p] using hm (e.symm i)
  refine ⟨⟨p, hg.comp e.symm.injective, fun i n h ↦ hp _ n (h ▸ hv i), ?_⟩⟩
  intro f
  obtain ⟨i, hi⟩ := hc f.val f.property
  filter_upwards [eventually_ge_atTop i] with n hn
  exact ⟨i, hn, hi _ (hv (n, i, false)) _ (hv (n, i, true))⟩

theorem interpolate {F : Set B} (hf : F.Finite) (u : B → Bool) :
    ∃ f : D, EqOn f.val u F := by
  classical
  have hp (x : F) : ∃ U : Set B, IsClopen U ∧ x.val ∈ U ∧ U ⊆ (F \ {x.val})ᶜ :=
    exists_isClopen_mem_of_isOpen hf.sdiff.isClosed.isOpen_compl (by simp)
  choose U hu hm hs using hp
  have : Fintype F := hf.fintype
  let W := ⋃ i : F, if u i.val = true then U i else ∅
  have hw : IsClopen W :=
    isClopen_iUnion_of_finite fun i ↦ by
      split
      · exact hu i
      · exact isClopen_empty
  let f (x : B) := if x ∈ W then true else false
  have hc : Continuous f :=
    continuous_const.piecewise (by simp [hw.frontier_eq]) continuous_const
  refine ⟨⟨f, hc⟩, ?_⟩
  intro x hx
  change f x = u x
  have he : x ∈ W ↔ u x = true := by
    constructor
    · intro h
      obtain ⟨i, hi⟩ := mem_iUnion.mp h
      split_ifs at hi with hui
      · have he : x = i.val := by
          by_contra hn
          exact hs i hi ⟨hx, hn⟩
        exact he.symm ▸ hui
      · exact hi.elim
    · intro h
      refine mem_iUnion.mpr ⟨⟨x, hx⟩, ?_⟩
      rw [ite_eq_left h]
      exact hm _
  simp [f, he]

theorem erase {A : Set ℕ} (ha : A.Finite) (g : D) :
    ∃ f : D, (∀ n ∈ A, f.val (pure n) = false) ∧ ∀ x ∉ (pure : ℕ → B) '' A, f.val x = g.val x := by
  classical
  let U := (pure : ℕ → B) '' A
  have he : U = {p : B | A ∈ p} := by
    ext p
    constructor
    · rintro ⟨n, hn, rfl⟩
      exact Ultrafilter.mem_pure.mpr hn
    · intro h
      obtain ⟨n, hn, e⟩ := Ultrafilter.eq_pure_of_finite_mem ha h
      exact ⟨n, hn, e.symm⟩
  have hu : IsClopen U := he.symm ▸
    (show IsClopen {p : B | A ∈ p} from ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩)
  exact ⟨⟨U.piecewise (fun _ ↦ false) g.val,
      continuous_const.piecewise (by simp [hu.frontier_eq]) g.property⟩,
    fun _ hn ↦ piecewise_eq_of_mem U (fun _ ↦ false) g.val (mem_image_of_mem _ hn),
    fun _ hx ↦ piecewise_eq_of_notMem U (fun _ ↦ false) g.val hx⟩

end TopologyByExample.OpenProblems.Resolved.CpBoolean
