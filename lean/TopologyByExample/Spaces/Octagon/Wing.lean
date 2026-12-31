/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Chart
public import TopologyByExample.Spaces.Octagon.Hub

/-!
# Interior charts on one leg of a star

Each leg whose attaching map at the centre is injective embeds in the
star. Its complement of the central face is open, so charts at positive
height in a single mapping cylinder give charts in the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

theorem Bridge.map_injective {A B X Y Z W : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace W]
    {f : C(A, X)} {g : C(A, Y)} {f' : C(B, Z)} {g' : C(B, W)}
    {l : C(X, Z)} {r : C(Y, W)} {k : C(A, B)}
    {hl : ∀ a, l (f a) = f' (k a)} {hr : ∀ a, r (g a) = g' (k a)}
    (il : Injective l) (ir : Injective r) (ik : Injective k) :
    Injective (Bridge.map l r k hl hr) := by
  intro x y h
  cases x <;> cases y <;> simp only [map_left, map_right, map_mid, left.injEq, right.injEq,
    mid.injEq, reduceCtorEq] at h ⊢
  · exact il h
  · exact ir h
  exact ⟨h.1, ik h.2⟩

/-- A single mapping cylinder, with free initial end. -/
abbrev Wing {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (g : C(A, B)) :=
  Bridge (.id A) g

namespace Hub

variable {ι X : Type} [TopologicalSpace X] {A Y : ι → Type} [∀ i, TopologicalSpace (A i)]
  [∀ i, TopologicalSpace (Y i)] (f : ∀ i, C(A i, X)) (g : ∀ i, C(A i, Y i)) (i : ι)

/-- Inclusion of a single leg, with its central face. -/
def single : C(Wing (g i), Hub f g) :=
  Bridge.map (f i) (summand Y i) (summand A i) (fun _ ↦ rfl) (fun _ ↦ rfl)

theorem single_injective (hf : Injective (f i)) : Injective (single f g i) :=
  Bridge.map_injective hf sigma_mk_injective sigma_mk_injective

theorem single_mid (t : Ioo (0 : I) 1) (a : A i) :
    single f g i (mid t a) = mid t ⟨i, a⟩ := by
  unfold single
  erw [map_mid]
  rfl

/-- A leg with its central face removed. -/
def blade : Set (Hub f g) :=
  {z | match z with
    | left _ => False
    | right y => y.1 = i
    | mid _ a => a.1 = i}

@[simp] theorem left_blade (x : X) : left x ∉ blade f g i := fun h ↦ h
@[simp] theorem right_blade (j : ι) (y : Y j) : right ⟨j, y⟩ ∈ blade f g i ↔ j = i := Iff.rfl
@[simp] theorem mid_blade (t : Ioo (0 : I) 1) (j : ι) (a : A j) :
    mid t ⟨j, a⟩ ∈ blade f g i ↔ j = i := Iff.rfl

theorem line_blade (t : I) (a : Σ j, A j) :
    line (collect f) (family g) t a ∈ blade f g i ↔ 0 < t ∧ a.1 = i := by
  by_cases ht : t = 0
  · simp [ht]
  have hp := lt_of_le_of_ne unitInterval.nonneg' (Ne.symm ht)
  rw [and_iff_right hp, line, dite_eq_right ht]
  split <;> exact Iff.rfl

theorem blade_open : IsOpen (blade f g i) := by
  have hr : last (collect f) (family g) ⁻¹' blade f g i = range (@Sigma.mk ι Y i) := by
    ext ⟨j, y⟩
    rw [mem_preimage, last_apply, right_blade]
    refine ⟨fun h ↦ ?_, ?_⟩
    · subst j; exact ⟨_, rfl⟩
    rintro ⟨x, h⟩
    exact congrArg Sigma.fst h.symm
  have ht : tube (collect f) (family g) ⁻¹' blade f g i =
      Ioi (0 : I) ×ˢ range (@Sigma.mk ι A i) := by
    ext ⟨t, j, a⟩
    rw [mem_preimage, tube_apply, line_blade, mem_prod, mem_Ioi]
    refine and_congr_right fun _ ↦ ⟨fun h ↦ ?_, ?_⟩
    · change j = i at h
      subst j; exact ⟨_, rfl⟩
    rintro ⟨x, h⟩
    exact congrArg Sigma.fst h.symm
  have hl : first (collect f) (family g) ⁻¹' blade f g i = ∅ :=
    eq_empty_of_forall_notMem fun x ↦ left_blade f g i x
  rw [Bridge.isOpen_iff, hl, hr, ht]
  exact ⟨isOpen_empty, isOpenMap_sigmaMk.isOpen_range,
    isOpen_Ioi.prod isOpenMap_sigmaMk.isOpen_range⟩

theorem blade_lift (z : Hub f g) (hz : z ∈ blade f g i) :
    ∃ y, 0 < height y ∧ single f g i y = z := by
  rcases z with x | ⟨j, y⟩ | ⟨t, j, a⟩
  · exact False.elim hz
  · obtain rfl : j = i := hz
    exact ⟨right y, zero_lt_one, rfl⟩
  obtain rfl : j = i := hz
  exact ⟨mid t a, t.property.1, single_mid _ _ _ _ _⟩

theorem blade_chart [CompactSpace (Wing (g i))] [T2Space (Hub f g)]
    (hf : Injective (f i)) {n : ℕ} (h : ∀ y : Wing (g i), 0 < height y → Chart n y)
    (z : Hub f g) (hz : z ∈ blade f g i) : Chart n z := by
  have hs : blade f g i ⊆ range (single f g i) := by
    intro p hp
    obtain ⟨y, _, hy⟩ := blade_lift f g i p hp
    exact ⟨y, hy⟩
  obtain ⟨y, hy, rfl⟩ := blade_lift f g i z hz
  exact Chart.compact _ (single_injective _ _ _ hf) (h y hy)
    (mem_of_superset ((blade_open _ _ _).mem_nhds hz) hs)

end Hub

end TopologyByExample.CWOctagon
