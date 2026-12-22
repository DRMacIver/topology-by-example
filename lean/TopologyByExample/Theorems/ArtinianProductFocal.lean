/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Products with a pointed monotone convergence space

Iteration starting at the least point in the specialisation order produces
a least fixed point varying continuously with an arbitrary parameter. This
gives the fixed-point property on products with an arbitrary factor having
the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.DSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [DSpace Y] [HasFocalPoint Y]

/-- The least fixed point of a continuous family of endomorphisms of a
$d$-space with a least element depends continuously on the parameter. -/
theorem continuous_least_fixed {g : X × Y → Y} (hg : Continuous g) :
    ∃ a : X → Y, Continuous a ∧ ∀ x, g (x, a x) = a x ∧
      ∀ y, g (x, y) = y → SpecLE (a x) y := by
  obtain ⟨p, hp⟩ := HasFocalPoint.out (X := Y)
  have hp' (y : Y) : SpecLE p y := specLE_iff_specializes.mpr (hp y)
  let G (x : X) (y : Y) := g (x, y)
  have hG (x : X) : Continuous (G x) := hg.comp (continuous_const.prodMk continuous_id)
  let f (n : ℕ) (x : X) := (G x)^[n] p
  have step (n : ℕ) (x : X) : f (n + 1) x = G x (f n x) :=
    Function.iterate_succ_apply' _ _ _
  have hc (n : ℕ) : Continuous (f n) := by
    induction n with
    | zero => exact continuous_const
    | succ n ih =>
      rw [show f (n + 1) = fun x ↦ g (x, f n x) from funext (step n)]
      exact hg.comp (continuous_id.prodMk ih)
  have inc (x : X) (n : ℕ) : SpecLE (f n x) (f (n + 1) x) := by
    induction n with
    | zero => exact hp' _
    | succ n ih =>
      rw [step (n + 1), step n]
      simpa only [step n] using ih.map (hG x)
  have mono (x : X) {m n : ℕ} (h : m ≤ n) : SpecLE (f m x) (f n x) := by
    induction h with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (inc _ _)
  let A (x : X) := range fun n ↦ f n x
  have hd (x : X) : DirectedOn SpecLE (A x) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨_, mem_range_self (max m n), mono x (le_max_left _ _), mono x (le_max_right _ _)⟩
  choose a ha hcl using fun x ↦
    exists_lub_and_mem_closure (A x) (range_nonempty _) (hd x)
  have hb (x : X) (n : ℕ) : SpecLE (f n x) (a x) := (ha x).1 _ (mem_range_self n)
  refine ⟨a, continuous_def.mpr fun U hu ↦ ?_, fun x ↦ ⟨?_, fun y hy ↦ ?_⟩⟩
  · have he : a ⁻¹' U = ⋃ n, f n ⁻¹' U := by
      ext x
      constructor
      · intro hx
        obtain ⟨_, hU, n, rfl⟩ := mem_closure_iff.mp (hcl x) _ hu hx
        exact mem_iUnion.mpr ⟨n, hU⟩
      intro hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      exact specLE_iff_forall_isOpen.mp (hb x n) _ hu hn
    rw [he]
    exact isOpen_iUnion fun n ↦ hu.preimage (hc n)
  · have := t0 (X := Y)
    refine SpecLE.antisymm ?_ ((ha x).2 _ ?_)
    · change a x ∈ G x ⁻¹' closure {a x}
      refine closure_minimal ?_ (isClosed_closure.preimage (hG x)) (hcl x)
      rintro _ ⟨n, rfl⟩
      change SpecLE (G x (f n x)) (a x)
      rw [← step]
      exact hb _ _
    rintro _ ⟨n, rfl⟩
    exact (inc x n).trans (by rw [step]; exact (hb x n).map (hG x))
  apply (ha x).2
  rintro _ ⟨n, rfl⟩
  induction n with
  | zero => exact hp' _
  | succ n ih =>
    change SpecLE (f (n + 1) x) y
    rw [step]
    exact (show G x y = y from hy) ▸ ih.map (hG x)

/-- A $d$-space with a focal point preserves the fixed-point property under
product with any other space. -/
theorem product_fixed [FixedPointProperty X] : FixedPointProperty (X × Y) := by
  constructor
  intro f hf
  obtain ⟨a, ha, h⟩ := continuous_least_fixed hf.snd
  obtain ⟨x, hx⟩ := FixedPointProperty.out (fun x ↦ (f (x, a x)).1)
    (hf.fst.comp (continuous_id.prodMk ha))
  exact ⟨(x, a x), Prod.ext hx (h x).1⟩

end TopologyByExample.DSpace
