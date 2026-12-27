/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Finite averaging

A mean is a normalized linear form that respects pointwise bounds on bounded
functions. Its values on unbounded functions carry no order requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

/-- A linear averaging operation with order control on bounded functions. -/
structure Mean (X : Type*) where
  /-- Underlying linear form. -/
  form : (X → ℝ) →ₗ[ℝ] ℝ
  /-- Preservation of constant bounds. -/
  bounds : ∀ (f : X → ℝ) (a b : ℝ), (∀ x, f x ∈ Icc a b) → form f ∈ Icc a b

namespace Mean

variable {X Y : Type*}

instance : CoeFun (Mean X) (fun _ ↦ (X → ℝ) → ℝ) := ⟨fun m ↦ m.form⟩

variable (m : Mean X)

@[simp]
theorem const (c : ℝ) : m (fun _ ↦ c) = c :=
  le_antisymm (m.bounds _ c c fun _ ↦ ⟨le_rfl, le_rfl⟩).2
    (m.bounds _ c c fun _ ↦ ⟨le_rfl, le_rfl⟩).1

theorem add (f g : X → ℝ) :
    m (fun x ↦ f x + g x) = m f + m g := m.form.map_add f g

theorem sub (f g : X → ℝ) :
    m (fun x ↦ f x - g x) = m f - m g := m.form.map_sub f g

theorem scale (c : ℝ) (f : X → ℝ) :
    m (fun x ↦ c * f x) = c * m f := m.form.map_smul c f

theorem sum {ι : Type*} (s : Finset ι) (f : ι → X → ℝ) :
    m (fun x ↦ ∑ i ∈ s, f i x) = ∑ i ∈ s, m (f i) := by
  rw [show (fun x ↦ ∑ i ∈ s, f i x) = ∑ i ∈ s, f i from
    funext fun x ↦ (Finset.sum_apply x s f).symm]
  exact map_sum m.form f s

theorem congr {f g : X → ℝ} (h : ∀ x, f x = g x) : m f = m g :=
  congrArg m (funext h)

theorem mono {f g : X → ℝ} {a b : ℝ} (hf : ∀ x, a ≤ f x) (hg : ∀ x, g x ≤ b)
    (h : ∀ x, f x ≤ g x) : m f ≤ m g := by
  have h' := (m.bounds (fun x ↦ g x - f x) 0 (b - a)
    fun x ↦ ⟨sub_nonneg.mpr (h x), sub_le_sub (hg x) (hf x)⟩).1
  rwa [m.sub, sub_nonneg] at h'

/-- Evaluation at a fixed point. -/
def point (x : X) : Mean X where
  form := LinearMap.proj x
  bounds _ _ _ h := h x

/-- Push forward an average along a map. -/
def map (f : X → Y) : Mean Y where
  form := {
    toFun := fun g ↦ m (g ∘ f)
    map_add' := fun g h ↦ m.add (g ∘ f) (h ∘ f)
    map_smul' := fun c g ↦ m.scale c (g ∘ f) }
  bounds g a b h := m.bounds (g ∘ f) a b fun x ↦ h (f x)

/-- Iterated averaging, first applying `n` and then `m`. -/
def prod (n : Mean Y) : Mean (X × Y) where
  form := {
    toFun := fun f ↦ m (fun x ↦ n (fun y ↦ f (x, y)))
    map_add' := by
      intro f g
      simp only [Pi.add_apply, n.add, m.add]
    map_smul' := by
      intro c f
      simp only [Pi.smul_apply, RingHom.id_apply, smul_eq_mul, n.scale, m.scale] }
  bounds f a b h := m.bounds _ a b fun x ↦ n.bounds _ a b fun y ↦ h (x, y)

theorem prod_eval (n : Mean Y) (f : X × Y → ℝ) :
    m.prod n f = m (fun x ↦ n (fun y ↦ f (x, y))) := rfl

end Mean
end
end TopologyByExample.InjectiveGroup
