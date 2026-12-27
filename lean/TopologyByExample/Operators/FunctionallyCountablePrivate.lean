/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.SharedExtension

/-!
# Continuous images of private and shared extensions

The private leaves specialise to their original points. A shared point
specialises to every original point, so a map into a T₁ space is constant
as soon as the original space is nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space Y]

namespace PrivateExtension

/-- Continuous maps to a T₁ space factor through the projection. -/
theorem factor_map {f : PrivateExtension X → Y} (hf : Continuous f) :
    f ∘ base ∘ proj = f := by
  funext z
  have hs : z ⤳ base (proj z) := specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho h
  exact (hs.map hf).eq.symm

/-- Private leaves preserve and reflect functional countability. -/
theorem functionallyCountable_iff :
    FunctionallyCountable (PrivateExtension X) ↔ FunctionallyCountable X := by
  refine ⟨fun h ↦ h.image continuous_proj (fun x ↦ ⟨base x, rfl⟩), fun h f hf ↦ ?_⟩
  rw [← factor_map hf]
  exact (h (f ∘ base) (hf.comp embedding.continuous)).mono
    (range_comp_subset_range proj (f ∘ base))

end PrivateExtension

namespace SharedExtension

/-- Every continuous map into a T₁ space is constant when there is an original point. -/
theorem map_eq_hub [Nonempty X] {f : SharedExtension X → Y} (hf : Continuous f)
    (z : SharedExtension X) : f z = f (hub 0) := by
  have h (x : X) (n : ℕ) : f (hub n) = f (base x) := by
    have hs : hub n ⤳ base x := specializes_iff_forall_open.mpr fun _ ho hx ↦ (ho.2 x hx).2 n
    exact (hs.map hf).eq
  cases z with
  | base x => exact (h x 0).symm
  | leaf x =>
    have hs : leaf x ⤳ base x := specializes_iff_forall_open.mpr fun _ ho hx ↦ (ho.2 x hx).1
    exact (hs.map hf).eq.trans (h x 0).symm
  | hub n =>
    obtain ⟨x⟩ := ‹Nonempty X›
    exact (h x n).trans (h x 0).symm

/-- The shared extension of any nonempty space is strongly connected. -/
theorem stronglyConnected [Nonempty X] : StronglyConnectedSpace (SharedExtension X) :=
  ⟨fun f x y ↦ (map_eq_hub f.continuous x).trans (map_eq_hub f.continuous y).symm⟩

/-- If the original space is empty only the countably many shared points remain. -/
theorem functionallyCountable : FunctionallyCountable (SharedExtension X) := by
  rcases isEmpty_or_nonempty X with h | h
  · have : Countable (SharedExtension X) := by
      refine (show Surjective (hub : ℕ → SharedExtension X) from ?_).countable
      rintro (x | x | n)
      · exact isEmptyElim x
      · exact isEmptyElim x
      · exact ⟨n, rfl⟩
    exact FunctionallyCountable.of_countable
  exact FunctionallyCountable.of_stronglyConnected (h := stronglyConnected)

end SharedExtension

end TopologyByExample
