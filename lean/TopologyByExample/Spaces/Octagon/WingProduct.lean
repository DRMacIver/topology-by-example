/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Wing

/-!
# Products and changes of parameter in a mapping cylinder

A factor on which the attaching map acts by the identity splits off
as a product. A homeomorphism of the domain changes only the
parametrization of the cylinder. Both operations preserve height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Wing

open Bridge

variable {A B C D : Type} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace C]
  [TopologicalSpace D] (g : C(A, B))

section

variable (D)

/-- Project a cylinder to the factor on which the attaching map acts. -/
def base : C(Wing (g.prodMap (.id D)), Wing g) :=
  Bridge.map (f := .id (A × D)) (g := g.prodMap (.id D)) (f' := .id A) (g' := g)
    .fst .fst .fst (fun _ ↦ rfl) (fun _ ↦ rfl)

/-- Move a passive coordinate outside the cylinder. -/
def separate : C(Wing (g.prodMap (.id D)), Wing g × D) :=
  (base D g).prodMk (desc (.id (A × D)) (g.prodMap (.id D)) .snd .snd
    (ContinuousMap.snd.comp .snd) (fun _ ↦ rfl) (fun _ ↦ rfl))

@[simp] theorem separate_left (x : A) (z : D) :
    separate D g (left (x, z)) = (left x, z) := rfl
@[simp] theorem separate_right (y : B) (z : D) :
    separate D g (right (y, z)) = (right y, z) := rfl
@[simp] theorem separate_mid (t : Ioo (0 : I) 1) (a : A) (z : D) :
    separate D g (mid t (a, z)) = (mid t a, z) := by
  apply Prod.ext
  · change base D g (mid t (a, z)) = mid t a
    unfold base
    erw [map_mid]
    rfl
  rfl

theorem separate_height (p : Wing (g.prodMap (.id D))) :
    height (separate D g p).1 = height p := by
  rcases p with ⟨x, z⟩ | ⟨y, z⟩ | ⟨t, a, z⟩
  · rfl
  · rfl
  rw [separate_mid]; rfl

theorem separate_bijective : Bijective (separate D g) := by
  constructor
  · intro p q h
    rcases p with ⟨x, z⟩ | ⟨y, z⟩ | ⟨t, a, z⟩ <;>
      rcases q with ⟨u, w⟩ | ⟨v, w⟩ | ⟨s, c, w⟩ <;>
      simp only [separate_left, separate_right, separate_mid, Prod.mk.injEq,
        left.injEq, right.injEq, mid.injEq, reduceCtorEq, false_and] at h ⊢
    · exact h
    · exact h
    exact ⟨h.1.1, h.1.2, h.2⟩
  rintro ⟨(x | y | ⟨t, a⟩), z⟩
  · exact ⟨left (x, z), rfl⟩
  · exact ⟨right (y, z), rfl⟩
  exact ⟨mid t (a, z), separate_mid _ _ _ _ _⟩

end

variable (e : C ≃ₜ A)

/-- A change of parameter at the free end. -/
def change : C(Wing (g.comp e.toContinuousMap), Wing g) :=
  Bridge.map e.toContinuousMap (.id _) e.toContinuousMap (fun _ ↦ rfl) (fun _ ↦ rfl)

theorem change_mid (t : Ioo (0 : I) 1) (a : C) : change g e (mid t a) = mid t (e a) := by
  unfold change
  erw [map_mid]
  rfl

theorem change_height (p : Wing (g.comp e.toContinuousMap)) :
    height (change g e p) = height p := by
  cases p with
  | left => rfl
  | right => rfl
  | mid => rw [change_mid]; rfl

theorem change_bijective : Bijective (change g e) := by
  refine ⟨Bridge.map_injective e.injective injective_id e.injective, ?_⟩
  rintro (x | y | ⟨t, a⟩)
  · obtain ⟨x, rfl⟩ := e.surjective x
    exact ⟨left x, rfl⟩
  · exact ⟨right y, rfl⟩
  obtain ⟨a, rfl⟩ := e.surjective a
  exact ⟨mid t a, change_mid _ _ _ _⟩

variable [CompactSpace A] [CompactSpace B] [CompactSpace C] [CompactSpace D]
  [T2Space A] [T2Space B] [T2Space C] [T2Space D]

theorem product_chart {n m : ℕ} (h : ∀ x : Wing g, 0 < height x → Chart n x)
    (hd : ∀ y : D, Chart m y) (z : Wing ((g.comp e.toContinuousMap).prodMap (.id D)))
    (hz : 0 < height z) : Chart (n + m) z := by
  let f := g.comp e.toContinuousMap
  let u := (Equiv.ofBijective _ (separate_bijective D f)).toHomeomorphOfContinuousClosed
    (separate D f).continuous (separate D f).continuous.isClosedMap
  let v := (Equiv.ofBijective _ (change_bijective g e)).toHomeomorphOfContinuousClosed
    (change g e).continuous (change g e).continuous.isClosedMap
  have hm : 0 < height (v (u z).1) := by
    change 0 < height (change g e (separate D f z).1)
    rw [change_height, separate_height]
    exact hz
  exact LocalModels.At.pull u.isOpenEmbedding (Chart.product
    (LocalModels.At.pull v.isOpenEmbedding (h _ hm)) (hd _))

end TopologyByExample.CWOctagon.Wing
