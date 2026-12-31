/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.PavingBridge
public import TopologyByExample.Spaces.Octagon.BridgeMiddle

/-!
# A finite star of mapping cylinders

Each leg joins one outer space to the central space. We use a disjoint
union for the domain of the attaching maps, so the whole star is a single
double mapping cylinder. This allows the same description for a book of
pages and for a circle of product sectors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

variable {ι κ : Type} {X : Type} [TopologicalSpace X] {A Y : ι → Type}
  [∀ i, TopologicalSpace (A i)] [∀ i, TopologicalSpace (Y i)]

/-- Inclusion of one summand. -/
def summand (A : ι → Type) [∀ i, TopologicalSpace (A i)] (i : ι) : C(A i, Σ j, A j) :=
  ⟨Sigma.mk i, continuous_sigmaMk⟩

/-- Map out of a disjoint union. -/
def collect (f : ∀ i, C(A i, X)) : C((Σ i, A i), X) :=
  ⟨fun p ↦ f p.1 p.2, continuous_sigma fun i ↦ (f i).continuous⟩

/-- Map from a disjoint union to a disjoint union, preserving the index. -/
def family (g : ∀ i, C(A i, Y i)) : C((Σ i, A i), (Σ i, Y i)) :=
  collect fun i ↦ (summand Y i).comp (g i)

@[simp] theorem summand_apply (i : ι) (a : A i) : summand A i a = ⟨i, a⟩ := rfl
@[simp] theorem collect_apply (f : ∀ i, C(A i, X)) (i : ι) (a : A i) :
    collect f ⟨i, a⟩ = f i a := rfl
@[simp] theorem family_apply (g : ∀ i, C(A i, Y i)) (i : ι) (a : A i) :
    family g ⟨i, a⟩ = ⟨i, g i a⟩ := rfl

/-- Dimensions in a disjoint union. -/
def sumLevel (d : ∀ i, A i → ℕ) (z : Σ i, A i) := d z.1 z.2

theorem Paved.sigma [Finite ι] {d : ∀ i, A i → ℕ} (h : ∀ i, Paved (d i)) :
    Paved (sumLevel d) := by
  choose J hJ t ht using h
  let T (p : Σ i, J i) : Tile (sumLevel d) :=
    (t p.1 p.2).embed (summand A p.1) sigma_mk_injective fun _ ↦ rfl
  have he (i : ι) (k : J i) : (T ⟨i, k⟩).piece.cell = summand A i '' (t i k).piece.cell := by
    rw [FixedPointIndex.Piece.cell, FixedPointIndex.Piece.cell, image_image]
    rfl
  refine ⟨Σ i, J i, inferInstance, T, ?_⟩
  rintro ⟨i, z⟩
  obtain ⟨k, hk, hk'⟩ := ht i z
  refine ⟨⟨i, k⟩, ?_, ?_⟩
  · change Sigma.mk i z ∈ (T ⟨i, k⟩).piece.cell
    rw [he]
    exact mem_image_of_mem (summand A i) hk
  rintro ⟨j, l⟩ h
  rw [he] at h
  obtain ⟨x, hx, h⟩ := h
  change Sigma.mk j x = Sigma.mk i z at h
  cases h
  exact congrArg (Sigma.mk _) (hk' _ hx)

/-- A star of mapping cylinders with common central space. -/
abbrev Hub (f : ∀ i, C(A i, X)) (g : ∀ i, C(A i, Y i)) := Bridge (collect f) (family g)

namespace Hub

open Bridge

variable (f : ∀ i, C(A i, X)) (g : ∀ i, C(A i, Y i))

/-- Initial end of all legs. -/
def base : C(X, Hub f g) := first (collect f) (family g)

/-- Final end of one leg. -/
def tip (i : ι) : C(Y i, Hub f g) := (last (collect f) (family g)).comp (summand Y i)

/-- Parametrize a leg. -/
def leg (i : ι) : C(I × A i, Hub f g) :=
  (tube (collect f) (family g)).comp ((ContinuousMap.id I).prodMap (summand A i))

@[simp] theorem base_apply (x : X) : base f g x = left x := rfl
@[simp] theorem tip_apply (i : ι) (y : Y i) : tip f g i y = right ⟨i, y⟩ := rfl
@[simp] theorem leg_apply (i : ι) (t : I) (a : A i) :
    leg f g i (t, a) = line (collect f) (family g) t ⟨i, a⟩ := rfl

/-- The map induced by a change of index. -/
def reindex (u : κ → ι) : C(Hub (fun j ↦ f (u j)) (fun j ↦ g (u j)), Hub f g) :=
  Bridge.map (.id X) (collect fun j ↦ summand Y (u j)) (collect fun j ↦ summand A (u j))
    (fun _ ↦ rfl) (fun _ ↦ rfl)

@[simp]
theorem reindex_left (u : κ → ι) (x : X) : reindex f g u (left x) = left x := rfl

@[simp]
theorem reindex_right (u : κ → ι) (j : κ) (y : Y (u j)) :
    reindex f g u (right ⟨j, y⟩) = right ⟨u j, y⟩ := rfl

@[simp]
theorem reindex_line (u : κ → ι) (j : κ) (t : I) (a : A (u j)) :
    reindex f g u (line _ _ t ⟨j, a⟩) = line _ _ t ⟨u j, a⟩ := by
  unfold reindex
  erw [map_line]
  rfl

@[simp]
theorem reindex_mid (u : κ → ι) (j : κ) (t : Ioo (0 : I) 1) (a : A (u j)) :
    reindex f g u (mid t ⟨j, a⟩) = mid t ⟨u j, a⟩ := by
  rw [← line_mid, reindex_line, line_mid]


theorem reindex_injective {u : κ → ι} (hu : Injective u) : Injective (reindex f g u) := by
  have he {B : ι → Type} (j k : κ) (a : B (u j)) (b : B (u k))
      (h : Sigma.mk (u j) a = Sigma.mk (u k) b) :
      (⟨j, a⟩ : Σ i, B (u i)) = ⟨k, b⟩ := by
    obtain rfl := hu (congrArg Sigma.fst h)
    exact congrArg (Sigma.mk _) (sigma_mk_injective h)
  intro p q hp
  rcases p with x | ⟨j, a⟩ | ⟨t, j, a⟩ <;>
    rcases q with y | ⟨k, b⟩ | ⟨s, k, b⟩ <;> simp only [reindex_left, reindex_right,
      reindex_mid, left.injEq, right.injEq, mid.injEq, reduceCtorEq] at hp ⊢ <;>
      first | exact hp | exact he _ _ _ _ hp | exact ⟨hp.1, he _ _ _ _ hp.2⟩

theorem pathConnected [PathConnectedSpace X] [∀ i, Nonempty (A i)]
    [∀ i, PathConnectedSpace (Y i)] : PathConnectedSpace (Hub f g) := by
  apply Bridge.pathConnected
  rintro ⟨i, y⟩
  let a : A i := Classical.arbitrary _
  exact ⟨⟨i, a⟩, (PathConnectedSpace.joined (g i a) y).map continuous_sigmaMk⟩

variable {f g}

theorem paved [Finite ι] {d : ∀ i, A i → ℕ} {e : ∀ i, Y i → ℕ} {l : X → ℕ}
    (hf : ∀ i a, l (f i a) ≤ d i a) (hg : ∀ i a, e i (g i a) ≤ d i a)
    (hd : ∀ i, Paved (d i)) (hl : Paved l) (he : ∀ i, Paved (e i)) :
    Paved (level (f := collect f) (g := family g) (sumLevel d) l (sumLevel e)) :=
  Bridge.paved (fun p ↦ hf p.1 p.2) (fun p ↦ hg p.1 p.2) (.sigma hd) hl (.sigma he)

end Hub

end TopologyByExample.CWOctagon
