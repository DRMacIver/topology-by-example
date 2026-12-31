/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Assembly
public import TopologyByExample.Spaces.Octagon.ProductRows

/-!
# The four families of relations on the central product

Split the overlap into its four components. Each relation at the central
product is the sum of four classes from the kernels at the four outer
products. The two rows arising from the double have especially simple
images under both attaching maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Prod.instModule

open Bridge

theorem four_relations {X : Type} [TopologicalSpace X]
    {B Z : Bool × Bool → Type} [∀ i, TopologicalSpace (B i)] [∀ i, TopologicalSpace (Z i)]
    (f : ∀ i, C(B i, X)) (g : ∀ i, C(B i, Z i)) (n : ℕ) (a : H X n) :
    Bridge.relation (collect f) (family g) n a ↔
      ∃ x y z w, hmap (g (false, false)) n x = 0 ∧ hmap (g (false, true)) n y = 0 ∧
        hmap (g (true, false)) n z = 0 ∧ hmap (g (true, true)) n w = 0 ∧
        (hmap (f (false, false)) n x + hmap (f (false, true)) n y) +
          (hmap (f (true, false)) n z + hmap (f (true, true)) n w) = a := by
  constructor
  · rintro ⟨t, ht, ht'⟩
    obtain ⟨⟨⟨x, y⟩, z, w⟩, rfl⟩ := (fourH B n).surjective t
    rw [four_collect] at ht
    rw [four_family, map_eq_zero_iff _ (fourH Z n).injective] at ht'
    exact ⟨x, y, z, w, congrArg (fun p ↦ p.1.1) ht', congrArg (fun p ↦ p.1.2) ht',
      congrArg (fun p ↦ p.2.1) ht', congrArg (fun p ↦ p.2.2) ht', ht⟩
  rintro ⟨x, y, z, w, hx, hy, hz, hw, ha⟩
  refine ⟨fourH B n ((x, y), z, w), (four_collect f n x y z w).trans ha, ?_⟩
  rw [four_family, hx, hy, hz, hw]
  exact map_zero _

theorem leftAttach_surjective (i : Side) (n : ℕ) : Surjective (hmap (leftAttach i) n) := by
  match n with
  | 0 => exact (hmap_zero_bijective _).2
  | 1 =>
    intro z
    obtain ⟨x, rfl⟩ := project_surjective i.1 z
    obtain ⟨u, hu⟩ := (hmap_equiv (modify i.2).toHomotopyEquiv 1).2 x
    exact ⟨u, (hmap_comp _ _ _ _).trans (congrArg (project i.1) hu)⟩
  | n + 2 =>
    have := core_vanish i.1 n
    exact fun _ ↦ ⟨0, Subsingleton.elim _ _⟩

theorem leftAttach_first (b : Bool) (z : H Surface 1) :
    hmap (leftAttach (b, false)) 1 z = project b z := by
  have he : leftAttach (b, false) = attaching b := ContinuousMap.ext fun _ ↦ rfl
  rw [he]
  rfl

namespace Octagon

theorem inner_low (i : Side) (n : ℕ) (z : H Surface n) :
    hmap (inner i) n (Double.low Surface n z) = Book.low Surface n z := by
  have he := along_natural (.id Surface) (side i) n (pointClass Double) z
  rw [point_map, hmap_id] at he
  exact he

theorem inner_high (i : Side) (n : ℕ) (z : H Surface n) :
    hmap (inner i) (n + 3) (Double.high Surface n z) = Book.high Surface n i z := by
  have he := along_natural (.id Surface) (side i) n Double.orientation z
  rw [hmap_id] at he
  exact he

theorem outer_low (i : Side) (n : ℕ) (z : H Surface n) :
    hmap (outer i) n (Double.low Surface n z) = Double.low _ n (hmap (leftAttach i) n z) := by
  have he := along_natural (leftAttach i) (.id Double) n (pointClass Double) z
  rw [hmap_id] at he
  exact he

theorem outer_high (i : Side) (n : ℕ) (z : H Surface n) :
    hmap (outer i) (n + 3) (Double.high Surface n z) =
      Double.high _ n (hmap (leftAttach i) n z) := by
  have he := along_natural (leftAttach i) (.id Double) n Double.orientation z
  rw [hmap_id] at he
  exact he

theorem outer_surjective (i : Side) (n : ℕ) : Surjective (hmap (outer i) n) := by
  by_cases h : n ≤ 2
  · intro x
    obtain ⟨z, rfl⟩ := (Double.low_bijective (Core.bases i.1) h).2 x
    obtain ⟨u, rfl⟩ := leftAttach_surjective i n z
    exact ⟨_, outer_low i n u⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 3 := ⟨n - 3, by omega⟩
  intro x
  obtain ⟨z, rfl⟩ := (Double.high_bijective (Core.bases i.1) (core_short _) m).2 x
  obtain ⟨u, rfl⟩ := leftAttach_surjective i m z
  exact ⟨_, outer_high i m u⟩

theorem low_zero (i : Side) {n : ℕ} (hn : n ≤ 2) (z : H Surface n) :
    hmap (outer i) n (Double.low Surface n z) = 0 ↔ hmap (leftAttach i) n z = 0 := by
  rw [outer_low, map_eq_zero_iff _ (Double.low_bijective (Core.bases i.1) hn).1]

theorem high_zero (i : Side) (n : ℕ) (z : H Surface n) :
    hmap (outer i) (n + 3) (Double.high Surface n z) = 0 ↔ hmap (leftAttach i) n z = 0 := by
  rw [outer_high, map_eq_zero_iff _
    (Double.high_bijective (Core.bases i.1) (core_short _) n).1]

theorem overlap_free (n : ℕ) : Module.Free ℤ (H (Σ _ : Side, Surface × Double) n) := by
  have := double_product_free Surface.bases n
  exact Module.Free.of_equiv (fourH (fun _ ↦ Surface × Double) n)

theorem first_relations (x : H (Surface × Book) 1) :
    Bridge.relation (collect inner) (family outer) 1 x := by
  obtain ⟨z, rfl⟩ := Book.low_surjective Surface.bases x
  obtain ⟨u, v, rfl, hu, hv⟩ := project_span z
  apply (four_relations inner outer _ _).mpr
  refine ⟨Double.low Surface 1 u, 0, Double.low Surface 1 v, 0,
    ?_, map_zero _, ?_, map_zero _, ?_⟩
  · rw [low_zero _ (by decide : 1 ≤ 2), leftAttach_first, hu]
  · rw [low_zero _ (by decide : 1 ≤ 2), leftAttach_first, hv]
  rw [inner_low, inner_low, map_zero, map_zero, add_zero, add_zero, map_add]

theorem vanish_one : Subsingleton (H Octagon 1) :=
  vanish_first (collect inner) (family outer)
    (four_injective outer 0 fun _ ↦ (hmap_zero_bijective _).1)
    (four_surjective outer 1 fun i ↦ outer_surjective i 1) first_relations

theorem trivial_first : TrivialFirstHomologySpace Octagon := ⟨vanish_one⟩

end Octagon

end TopologyByExample.CWOctagon
