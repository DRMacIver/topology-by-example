/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.First
import TopologyByExample.Forcing.JointPoints.Closure

/-!
# Finite changes invisible on an initial segment

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M}
  {R D π N z j e C Y A p q i α β g h : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

open OrbitTree

variable {b ξ δ : ZFSet.{u}}

/-- A change invisible on a node acts strictly beyond its last bit. -/
theorem above (hg : g ∈ Γ) (hξ : ξ ∈ W) (he : node (add b g) ξ = node b ξ)
    (hδ : δ ∈ g) : ξ ∈ δ := by
  have hh := subset_of_mem_finSubsetsIn aleph1In_mem hg hδ
  suffices hn : δ ∉ insert ξ ξ by
    rcases (isOrdinal_aleph1In.mem hξ).mem_trichotomous (isOrdinal_aleph1In.mem hh) with
      h | rfl | h
    exacts [h, (hn (ZFSet.mem_insert _ _)).elim, (hn (ZFSet.mem_insert_of_mem _ h)).elim]
  intro hd
  have eq := (ZFSet.pair_inj.mp he).2
  have h : δ ∈ add b g ↔ δ ∈ b := by
    simpa only [ZFSet.mem_inter, and_iff_left hd] using Iff.of_eq (congrArg (δ ∈ ·) eq)
  rw [mem_add] at h
  tauto

theorem above_of_eq (hg : g ∈ Γ) (hh : h ∈ Γ) (hξ : ξ ∈ W)
    (he : node (add b g) ξ = node (add b h) ξ) (hδ : δ ∈ add g h) : ξ ∈ δ := by
  refine above (b := add b h) (add_fin aleph1In_mem hg hh) hξ ?_ hδ
  rwa [add_assoc, add_comm g, add_left_cancel]

/-- A condition fixed separately at each changed position is fixed by the whole change. -/
theorem Table.fixed (t : Table M.carrier π e C Y A) (l : Layout M.carrier R D π N z j e C Y)
    (hg : g ∈ Γ) (hp : p ∈ fsDomain M.carrier κ)
    (hfix : ∀ δ ∈ g, apply (apply A {δ}) p = p) :
    apply (apply A g) p = p := by
  revert hfix
  refine CompactPoints.Joint.fin_induction aleph1In_mem hg
    (P := fun w ↦ (∀ δ ∈ w, apply (apply A {δ}) p = p) → apply (apply A w) p = p)
    (fun _ ↦ t.id l hp) fun δ hδ w hw ih h ↦ ?_
  have he := ih fun i hi ↦ h i (ZFSet.mem_insert_of_mem δ hi)
  by_cases hw' : δ ∈ w
  · have h' : insert δ w = w := by
      ext i
      rw [ZFSet.mem_insert_iff]
      exact ⟨fun h ↦ h.elim (fun e ↦ e.symm ▸ hw') (fun u ↦ u), Or.inr⟩
    rwa [h']
  have h' : insert δ w = add {δ} w := by
    ext i
    rw [ZFSet.mem_insert_iff, mem_add, ZFSet.mem_singleton]
    by_cases hi : i = δ
    · simp [hi, hw']
    simp [hi]
  rw [h', ← t.mul l (singleton_mem_finSubsetsIn aleph1In_mem hδ) hp hw, he]
  exact h δ (ZFSet.mem_insert _ _)

end TopologyByExample.Forcing.Orbit
