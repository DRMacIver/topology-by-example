/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Test
import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Connected images in groups without small subgroups

A nontrivial image of a connected group cannot have bounded exponent.
A finite list of powers in a neighbourhood test would put the entire
cyclic subgroup in it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {A B : Type} [Group A] [TopologicalSpace A] [IsTopologicalGroup A]
  [ConnectedSpace A] [Group B] [TopologicalSpace B]

/-- A proper subgroup of a connected topological group has dense complement. -/
theorem dense_outside (K : Subgroup A) {x : A} (hx : x ∉ K) : Dense (K : Set A)ᶜ := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨y, hy⟩
  by_contra he
  have hK : IsOpen (K : Set A) := K.isOpen_of_mem_nhds
    (mem_of_superset (hu.mem_nhds hy) fun z hz ↦ by_contra fun hn ↦ he ⟨z, hz, hn⟩)
  have ht := IsClopen.eq_univ ⟨K.isClosed_of_isOpen hK, hK⟩ ⟨1, K.one_mem⟩
  exact hx (show x ∈ (K : Set A) by rw [ht]; exact mem_univ x)

/-- A homomorphism into a group with no small subgroups whose image has
bounded exponent is trivial. -/
theorem trivial_of_bounded [IsTopologicalGroup B] (h : Small B) {f : A →* B}
    (hf : Continuous f) {n : ℕ} (hn : 0 < n) (hp : ∀ x, f x ^ n = 1) (x : A) :
    f x = 1 := by
  obtain ⟨V, hv, ht⟩ := h
  have hk : (f.ker : Set A) ∈ 𝓝 1 := by
    let W (k : Fin n) := {a | f a ^ (k : ℕ) ∈ V}
    have hw (k : Fin n) : W k ∈ 𝓝 (1 : A) :=
      (hf.pow (k : ℕ)).continuousAt.preimage_mem_nhds (by simpa using hv)
    refine mem_of_superset (iInter_mem.mpr hw) fun a ha ↦ ?_
    have hfin := isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, hp a⟩
    have hbot : Subgroup.zpowers (f a) = ⊥ := by
      apply ht
      rw [← hfin.powers_eq_zpowers]
      intro b hb
      obtain ⟨m, rfl⟩ := (Submonoid.mem_powers_iff _ _).mp hb
      rw [pow_eq_pow_mod _ (hp a)]
      exact mem_iInter.mp ha ⟨m % n, Nat.mod_lt _ hn⟩
    exact Subgroup.mem_bot.mp (hbot ▸ Subgroup.mem_zpowers (f a))
  have ho := f.ker.isOpen_of_mem_nhds hk
  have he : (f.ker : Set A) = univ :=
    IsClopen.eq_univ ⟨f.ker.isClosed_of_isOpen ho, ho⟩ ⟨1, f.ker.one_mem⟩
  exact (show x ∈ (f.ker : Set A) by rw [he]; exact mem_univ _)

end TopologyByExample.HereditaryNss
