/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Basic
import TopologyByExample.Theorems.MetricExtension.Finite

/-!
# Finite extension inside the Urysohn sphere

Embed a finite extension given by Solecki's theorem, align the original points by homogeneity
and apply homogeneity once more to extend each permutation of the larger space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Urysohn

variable {U : Type} [MetricSpace U]

/-- Two isometric embeddings of the same finite space differ by a global isometry. -/
theorem Sphere.align (h : Sphere U) {A : Type} [MetricSpace A] [Finite A]
    {f g : A → U} (hf : Isometry f) (hg : Isometry g) :
    ∃ σ : U ≃ᵢ U, ∀ x : A, σ (f x) = g x :=
  h.match_tuple (fun i j ↦ (hf.dist_eq i j).trans (hg.dist_eq i j).symm)

/-- Partial isometries of a finite subset extend to ambient isometries preserving a common
larger finite subset of the sphere. -/
theorem Sphere.hasEPPA (h : Sphere U) : HasEPPA U := by
  classical
  intro A
  obtain ⟨V, hV, m, e, hd, he, hext⟩ :=
    MetricExtension.exists_finite_extension A (fun x y ↦ h.2.2.1 x y)
  obtain ⟨j, hj⟩ := h.2.2.2.2 V hV hd
  obtain ⟨σ, hσ⟩ := h.align (hj.comp he) (g := fun a : A ↦ a.val) (Isometry.of_dist_eq
    fun _ _ ↦ rfl)
  let k := σ ∘ j
  have hk : Isometry k := σ.isometry.comp hj
  have hke (x : A) : k (e x) = x.val := hσ x
  let B := (Set.finite_range k).toFinset
  have hB (x : U) : x ∈ B ↔ x ∈ Set.range k := Set.Finite.mem_toFinset _
  refine ⟨B, fun x hx ↦ (hB x).mpr ⟨e ⟨x, hx⟩, hke _⟩, fun g ↦ ?_⟩
  let s : Set A := {a | g a ∈ A}
  let f : s → A := fun a ↦ ⟨g a.val, a.property⟩
  have hf : Isometry f := Isometry.of_dist_eq fun x y ↦ g.dist_eq x.val y.val
  obtain ⟨p, hp⟩ := hext s f hf
  obtain ⟨l, hl⟩ := h.align hk (hk.comp p.isometry)
  refine ⟨l, ?_, ?_⟩
  · intro x hx hg
    let a : s := ⟨⟨x, hx⟩, hg⟩
    exact (congrArg l (hke a.val).symm).trans
      ((hl (e a.val)).trans ((congrArg k (hp a)).trans (hke (f a))))
  · intro x hx
    obtain ⟨v, rfl⟩ := (hB x).mp hx
    exact (hB _).mpr ⟨p v, (hl v).symm⟩

end TopologyByExample.Urysohn
