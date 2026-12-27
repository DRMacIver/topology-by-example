/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointDomain
public import TopologyByExample.Theorems.SmallClasses

/-!
# Closure and convergence at the point of an ideal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

theorem injective : Function.Injective I.point := Option.some_injective _

@[simp] theorem point_ne (d : D) : I.point d ≠ I.star := by
  exact Option.some_ne_none _

/-- Complements of small subsets of isolated points are neighbourhoods
of the distinguished point. -/
theorem neighbourhood {A : Set D} (h : I.Small A) :
    (I.point '' A)ᶜ ∈ 𝓝 I.star := by
  refine IsOpen.mem_nhds (I.isOpen_iff.mpr fun _ ↦ I.mono ?_ h) ?_
  · intro d hd
    exact (I.injective.mem_set_image).mp (not_not.mp hd)
  rintro ⟨d, _, he⟩
  exact I.point_ne d he

/-- Precisely the positive subsets of isolated points accumulate at the
extra point. -/
theorem accumulates {A : Set D} : I.star ∈ closure (I.point '' A) ↔ ¬ I.Small A := by
  refine ⟨fun h ha ↦ ?_, fun h ↦ mem_closure_iff.mpr fun U hu hx ↦ ?_⟩
  · obtain ⟨x, he, hx⟩ := mem_closure_iff_nhds.mp h _ (I.neighbourhood ha)
    exact he hx
  by_contra he
  refine h (I.mono ?_ (I.isOpen_iff.mp hu hx))
  intro d hd hm
  exact he ⟨I.point d, hm, mem_image_of_mem _ hd⟩

/-- A sequence approaches the extra point precisely if it eventually
escapes every small set. -/
theorem converges {x : ℕ → D} :
    Tendsto (I.point ∘ x) atTop (𝓝 I.star) ↔
      ∀ A, I.Small A → ∀ᶠ n in atTop, x n ∉ A := by
  refine ⟨fun h A ha ↦ ?_, fun h ↦ tendsto_def.mpr fun U hu ↦ ?_⟩
  · filter_upwards [h (I.neighbourhood ha)] with n hn
    exact fun he ↦ hn (mem_image_of_mem _ he)
  obtain ⟨V, hv, ho, hs⟩ := mem_nhds_iff.mp hu
  filter_upwards [h _ (I.isOpen_iff.mp ho hs)] with n hn
  exact hv (not_not.mp hn)

theorem almost [Uncountable D] : AlmostDiscreteSpace I.Domain := by
  refine ⟨I.star, fun h ↦ ?_, fun x hx ↦ ?_⟩
  · exact not_countable_univ (α := D) ((I.countable (I.isOpen_iff.mp h rfl)).mono
      fun d _ ↦ I.point_ne d)
  cases x with
  | none => exact (hx rfl).elim
  | some d => exact I.isOpen_point d

end System

end TopologyByExample.IdealPoint
