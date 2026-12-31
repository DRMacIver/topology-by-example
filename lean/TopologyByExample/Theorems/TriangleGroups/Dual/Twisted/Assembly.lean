/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Packets
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Block

/-!
# The map from product chains to components

A product generator contributes its vertical orbit as the
coefficient of its horizontal cell. This gives every chain in
the three-component complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz Dual.Extension Product

attribute [local instance] vertexAction edgeAction

variable {G D S U Y A : Type} [Group G] [Group D] [MulAction G S] [MulAction D U]
  [AddCommGroup A]

theorem packet_box (r : G →* D) (K : Subgroup D) [K.Normal] (i : S → U → Y)
    (f : Ch Y →ₗ[ℤ] A) (j : Orb G S (Base K U) →ₗ[ℤ] A)
    (h : ∀ s u, f (atom (i s u)) = j (packet r K s u)) (x y) :
    f (box i x y) = j (put ((orbitRep K U).comp r) x (descend K y)) := by
  let a := (orbitRep K U).comp r
  suffices f.comp ((box i).flip y) = j.comp ((put a).flip (descend K y)) from
    DFunLike.congr_fun this x
  apply on_atoms
  intro s
  suffices f.comp (box i (atom s)) = (j.comp (put a (atom s))).comp (descend K) from
    DFunLike.congr_fun this y
  apply on_atoms
  intro u
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply,
    box_atom, h, put_atom, descend, push_atom]
  rfl

variable {t : Signature} (R : Resolution G) (r : G →* t.D) (L : Surface t)

/-- Inclusion in surface degree zero. -/
def addV (n) : Level R (n + 2) L.F₀ →ₗ[ℤ] Block R L n := LinearMap.inl _ _ _

/-- Inclusion in surface degree one. -/
def addE (n) : Level R (n + 1) L.F₁ →ₗ[ℤ] Block R L n :=
  (LinearMap.inr _ _ _).comp (LinearMap.inl _ _ _)

/-- Inclusion in surface degree two. -/
def addC (n) : Level R n L.F₂ →ₗ[ℤ] Block R L n :=
  (LinearMap.inr _ _ _).comp (LinearMap.inr _ _ _)

/-- Project onto the three horizontal chain groups with vertical coefficients. -/
def assemble (n) : Ch (B R t n) →ₗ[ℤ] Block R L n :=
  lin fun
  | .inl (s, u) => addV R L n (packet r L.K s u)
  | .inr (.inl (s, u)) => addE R L n (packet r L.K s u)
  | .inr (.inr (s, u)) => addC R L n (packet r L.K s u)

theorem assemble_v (n x y) : assemble R r L n (v R t n x y) =
    addV R L n (put (L.a₀.comp r) x (descend L.K y)) :=
  packet_box (Y := B R t n) (S := H R (n + 2)) (U := Vertex t) r L.K (fun s u ↦ .inl (s, u))
    (assemble R r L n) (addV R L n) (fun _ _ ↦ by rw [assemble, lin_atom]) x y

theorem assemble_e (n x y) : assemble R r L n (e R t n x y) =
    addE R L n (put (L.a₁.comp r) x (descend L.K y)) :=
  packet_box (Y := B R t n) (S := H R (n + 1)) (U := Edge t) r L.K (fun s u ↦ .inr (.inl (s, u)))
    (assemble R r L n) (addE R L n) (fun _ _ ↦ by rw [assemble, lin_atom]) x y

theorem assemble_c (n x y) : assemble R r L n (c R t n x y) =
    addC R L n (put (L.a₂.comp r) x (descend L.K y)) :=
  packet_box (Y := B R t n) (S := H R n) (U := t.W) r L.K (fun s u ↦ .inr (.inr (s, u)))
    (assemble R r L n) (addC R L n) (fun _ _ ↦ by rw [assemble, lin_atom]) x y

theorem assemble_onto [∀ i, Finite (Orbits G (H R i))] (n) :
    Function.Surjective (assemble R r L n) := by
  rintro ⟨x, y, z⟩
  let M := LinearMap.range (assemble R r L n)
  have hv : addV R L n x ∈ M :=
    packet_span r L.K _ _ (fun s u ↦ ⟨atom (.inl (s, u)), lin_atom _ _⟩) x
  have he : addE R L n y ∈ M :=
    packet_span r L.K _ _ (fun s u ↦ ⟨atom (.inr (.inl (s, u))), lin_atom _ _⟩) y
  have hc : addC R L n z ∈ M :=
    packet_span r L.K _ _ (fun s u ↦ ⟨atom (.inr (.inr (s, u))), lin_atom _ _⟩) z
  have h := M.add_mem hv (M.add_mem he hc)
  change (x, 0, 0) + ((0, y, 0) + (0, 0, z)) ∈ M at h
  change (x, y, z) ∈ M
  simpa only [Prod.mk_add_mk, add_zero, zero_add] using h

end TopologyByExample.TriangleGroups.Dual.Twisted
