/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Assembly

/-!
# The orbit relation in the three components

The component map identifies exactly those integral chains with
equal images on total orbits. To see injectivity downstairs, recover
the orbit of each cell from the corresponding component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz Dual.Extension

attribute [local instance] vertexAction edgeAction

variable {G T : Type} [Group G] [Group T] {t : Signature} (R : Resolution G)
  {p : T →* G} {q : T →* t.D} {r : G →* t.D} {L : Surface t} (F : Monodromy p q r L.K)

include F

theorem assemble_move (n) (s) (g : T) :
    assemble R r L n (atom (moveBy R p q n g s)) = assemble R r L n (atom s) := by
  rcases s with ⟨x, u⟩ | ⟨x, u⟩ | ⟨x, u⟩
  · rw [assemble, lin_atom, lin_atom]
    exact congrArg (addV R L n) (F.packet_move g x u)
  · rw [assemble, lin_atom, lin_atom]
    exact congrArg (addE R L n) (F.packet_move g x u)
  rw [assemble, lin_atom, lin_atom]
  exact congrArg (addC R L n) (F.packet_move g x u)

variable [∀ i, Finite (Orbits G (H R i))]

theorem assemble_unpack (n) :
    letI := diagonal R p q n
    ∃ j : Block R L n →ₗ[ℤ] Base T (B R t n), j.comp (assemble R r L n) = descend T := by
  let _ := diagonal R p q n
  let f (s : B R t n) := atom (orbitOf T s)
  have hi (g : T) (s : B R t n) : f (g • s) = f s := congrArg atom (orbit_smul g s)
  obtain ⟨j₀, h₀⟩ := F.unpack (fun (s : H R (n + 2)) (u : Vertex t) ↦ f (.inl (s, u)))
    (fun g s u ↦ hi g (.inl (s, u)))
  obtain ⟨j₁, h₁⟩ := F.unpack (fun (s : H R (n + 1)) (u : Edge t) ↦ f (.inr (.inl (s, u))))
    (fun g s u ↦ hi g (.inr (.inl (s, u))))
  obtain ⟨j₂, h₂⟩ := F.unpack (fun (s : H R n) (u : t.W) ↦ f (.inr (.inr (s, u))))
    (fun g s u ↦ hi g (.inr (.inr (s, u))))
  refine ⟨j₀.coprod (j₁.coprod j₂), ?_⟩
  apply on_atoms
  rintro (⟨s, u⟩ | ⟨s, u⟩ | ⟨s, u⟩)
  · rw [LinearMap.comp_apply, assemble, lin_atom, descend, push_atom]
    change j₀ (packet r L.K s u) + (j₁ 0 + j₂ 0) = _
    rw [h₀, map_zero, map_zero, add_zero, add_zero]
  · rw [LinearMap.comp_apply, assemble, lin_atom, descend, push_atom]
    change j₀ 0 + (j₁ (packet r L.K s u) + j₂ 0) = _
    rw [h₁, map_zero, map_zero, add_zero, zero_add]
  rw [LinearMap.comp_apply, assemble, lin_atom, descend, push_atom]
  change j₀ 0 + (j₁ 0 + j₂ (packet r L.K s u)) = _
  rw [h₂, map_zero, map_zero, zero_add, zero_add]

theorem assemble_equal (n) (x y : Ch (B R t n)) :
    letI := diagonal R p q n
    assemble R r L n x = assemble R r L n y ↔ descend T x = descend T y := by
  let _ := diagonal R p q n
  constructor
  · intro he
    obtain ⟨j, hj⟩ := assemble_unpack R F n
    rw [← hj, LinearMap.comp_apply, LinearMap.comp_apply, he]
  intro he
  let j := lin fun i : Orbits T (B R t n) ↦ assemble R r L n (atom i.out)
  have hj : j.comp (descend T) = assemble R r L n := by
    apply on_atoms
    intro s
    unfold j
    rw [LinearMap.comp_apply, descend, push_atom, lin_atom]
    obtain ⟨g, hg⟩ := (orbitOf_eq T (orbitOf T s).out s).mp (Quotient.out_eq _)
    rw [← hg]
    exact assemble_move R F n s g
  rw [← hj, LinearMap.comp_apply, LinearMap.comp_apply, he]

end TopologyByExample.TriangleGroups.Dual.Twisted
