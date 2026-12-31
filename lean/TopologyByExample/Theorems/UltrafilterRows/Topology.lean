/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterRows.Limits

/-!
# Ultrafilter limits of rows and their coordinate maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

variable {X Y : Type*}

/-- A free ultrafilter on the natural numbers. -/
def free : Ultrafilter ℕ := Ultrafilter.of atTop

/-- The $i$th row prescribed at $x$ converges to $x$ along the fixed
ultrafilter. No ordinary convergence along the row is required. -/
def filters (f : X → ℕ × ℕ → X) (x : X) (i : ℕ) : Ultrafilter X :=
  free.map (fun n ↦ f x (i, n))

/-- A copy of the set carrying the topology of the indicated rows. -/
def Space (_f : X → ℕ × ℕ → X) := X

instance (f : X → ℕ × ℕ → X) : TopologicalSpace (Space f) :=
  show TopologicalSpace X from topology (filters f)

/-- The underlying coordinate bijection. -/
def coord (f : X → ℕ × ℕ → X) : Space f ≃ X := Equiv.refl _

variable (f : X → ℕ × ℕ → X)

/-- Reading open sets at individual points. -/
theorem open_iff (U : Set (Space f)) :
    IsOpen U ↔ ∀ x ∈ U, ∀ i, ∀ᶠ n in (free : Filter ℕ), (coord f).symm (f (coord f x) (i, n)) ∈ U :=
  Iff.rfl

/-- It suffices that a whole row at $x$ belongs to $A$ to put the
corresponding point in the closure of $A$. -/
theorem hit (x : X) (i : ℕ) (A : Set X) (ha : ∀ n, f x (i, n) ∈ A) :
    (coord f).symm x ∈ closure (coord f ⁻¹' A) := by
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨n, hn⟩ := ((open_iff f _).mp hu _ hx i).exists
  exact ⟨_, hn, ha n⟩

theorem row_tendsto (i : ℕ) :
    Tendsto (fun n ↦ (i, n)) (free : Filter ℕ) cofinite := by
  have hi : Function.Injective (fun n : ℕ ↦ (i, n)) := fun _ _ h ↦ (Prod.mk.inj h).2
  exact hi.tendsto_cofinite.mono_left
    (by rw [Nat.cofinite_eq_atTop]; exact Ultrafilter.of_le _)

variable [TopologicalSpace Y] (e : X → Y)

/-- If each array converges off finite sets of entries in a target
space, the coordinate map to that space is continuous. -/
theorem continuous (ht : ∀ x, Tendsto (e ∘ f x) cofinite (𝓝 (e x))) :
    Continuous (e ∘ coord f) := by
  apply continuous_def.mpr
  intro V hv
  refine (open_iff f _).mpr fun x hx i ↦ ?_
  exact ((ht _).comp (row_tendsto i)).eventually (hv.eventually_mem hx)

theorem hausdorff [T2Space Y] (hi : Function.Injective e)
    (ht : ∀ x, Tendsto (e ∘ f x) cofinite (𝓝 (e x))) : T2Space (Space f) := by
  have h := continuous f e ht
  refine ⟨fun x y hn ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    t2_separation ((hi.comp (coord f).injective).ne hn)
  exact ⟨_, _, hu.preimage h, hv.preimage h, hx, hy, hd.preimage _⟩

theorem no_sequences [T2Space Y] (hi : Function.Injective e)
    (ht : ∀ x, Tendsto (e ∘ f x) cofinite (𝓝 (e x))) :
    SequentiallyDiscreteSpace (Space f) := by
  have := hausdorff f e hi ht
  exact sequential (X := Space f) (u := filters f) fun _ ↦ Iff.rfl

/-- The chosen ultrafilter is free. For arrays converging in a Hausdorff
coordinate space, the coordinate map is continuous and the space of rows
is Hausdorff and sequentially discrete. -/
theorem row_space [T2Space Y] (hi : Function.Injective e)
    (ht : ∀ x, Tendsto (e ∘ f x) cofinite (𝓝 (e x))) :
    (free : Filter ℕ) ≤ cofinite ∧ Continuous (e ∘ coord f) ∧ T2Space (Space f) ∧
      SequentiallyDiscreteSpace (Space f) :=
  ⟨by rw [Nat.cofinite_eq_atTop]; exact Ultrafilter.of_le _,
    continuous f e ht, hausdorff f e hi ht, no_sequences f e hi ht⟩

end

end TopologyByExample.UltrafilterRows
