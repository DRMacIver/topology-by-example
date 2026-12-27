/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinProductGroup

/-!
# Open cylinders with no nonidentity supported homeomorphism

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BernsteinCross

open BernsteinAction

variable (A : Set Index)

/-- Fixing every point outside a cylinder restricting two coordinates
forces a continuous self-map to fix every point inside as well. -/
theorem fixed {i j : A} (hij : i ≠ j) (a : Space i.val) (b : Space j.val)
    {f : Product A → Product A} (hf : Continuous f)
    (h : ∀ z, z i = a ∨ z j = b → f z = z) (x : Product A) : f x = x := by
  classical
  funext k
  by_cases hi : k = i
  · subst k
    let y := update x j b
    have he : y i = x i := update_of_ne hij _ _
    exact ((depends A hf i he.symm).trans (congrFun
      (h y (.inr (update_self _ _ _))) i)).trans he
  let y := update x i a
  have he : y k = x k := update_of_ne hi _ _
  exact ((depends A hf k he.symm).trans (congrFun
    (h y (.inl (update_self _ _ _))) k)).trans he

theorem not_local [Nontrivial A] : ¬StronglyLocallyHomogeneousSpace (Product A) := by
  have (i : A) := nontrivial i.val
  obtain ⟨i, j, hn⟩ := exists_pair_ne A
  let x : Product A := 0
  obtain ⟨a, ha⟩ := exists_ne (x i)
  obtain ⟨b, hb⟩ := exists_ne (x j)
  let W := {z : Product A | z i ≠ a} ∩ {z | z j ≠ b}
  have hw : IsOpen W :=
    (isOpen_ne_fun (continuous_apply i) continuous_const).inter
      (isOpen_ne_fun (continuous_apply j) continuous_const)
  intro h
  obtain ⟨U, ho, hx, hu, hm⟩ := h.out x W hw ⟨ha.symm, hb.symm⟩
  have hs : U = {x} := by
    refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr hx)
    obtain ⟨f, hf, he⟩ := hm y hy x hx
    have he' : ∀ z, z i = a ∨ z j = b → f z = z := by
      intro z hz
      exact he _ fun h' ↦ hz.elim (hu h').1 (hu h').2
    exact (fixed A hn a b f.continuous he' y).symm.trans hf
  have := product_nontrivial A
  have := product_connected A
  have : PerfectSpace (Product A) := by infer_instance
  exact hasIsolatedPoint_iff_not_perfectSpace.mp ⟨x, hs ▸ ho⟩ this

end TopologyByExample.BernsteinCross
