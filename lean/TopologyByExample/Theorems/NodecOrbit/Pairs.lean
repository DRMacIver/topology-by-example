/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Recursion
public import TopologyByExample.Theorems.NodecOrbit.Direction

/-!
# Products of nonempty open sets map onto Baire space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch Free)
open BooleanLuzin

namespace Good

variable {S : Set Branch} (hs : Good S) {r s : Free}

include hs

/-- Every open patch captures the entire space of tails beyond some
fixed coordinate. -/
theorem tails {U : Set (Lift r S)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ k, ∀ x ∈ S, ∃ z ∈ U, ∀ i ≥ k, project z i = x i := by
  obtain ⟨z, hz⟩ := hn
  obtain ⟨V, hv, hm, ht⟩ := (model _ _).isOpen_iff.mp ho z hz
  obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem
    (show V ∈ (direction r).point (project z) from hm)
  obtain ⟨k, hk⟩ := RigidTraces.cyl_basis (hv.mem_nhds ha)
  refine ⟨k, fun x hx ↦ ?_⟩
  let y : Branch := fun i ↦ if i < k then a i else x i
  have he : x ⊕ₙ y ∈ seed := by
    refine ⟨k, fun i hi ↦ ?_⟩
    simp [plus, y, not_lt_of_ge hi]
  have hy : y ∈ S := by simpa only [cancel] using hs.add _ hx _ (hs.seed_subset he)
  have hh : y ∈ V := hk (PiNat.mem_cylinder_iff.mpr fun _ hi ↦ ite_eq_left hi)
  exact ⟨⟨⟨y, hy⟩⟩, ht (mem_trace hv hh), fun i hi ↦ ite_eq_right (not_lt_of_ge hi)⟩

/-- The two copies may use unrelated prescriptions on the shells. -/
theorem onto_tails {U : Set (Lift r S)} {V : Set (Lift s S)}
    (ho : IsOpen U) (hn : U.Nonempty) (ho' : IsOpen V) (hn' : V.Nonempty) :
    ∃ k : ℕ, ∀ f : Branch, ∃ x ∈ U, ∃ y ∈ V, ∀ n,
      code (project x (n + k)) (project y (n + k)) = f n := by
  obtain ⟨i, hi⟩ := hs.tails ho hn
  obtain ⟨j, hj⟩ := hs.tails ho' hn'
  let k := max i j
  refine ⟨k, fun f ↦ ?_⟩
  obtain ⟨a, ha, b, hb, he⟩ := hs.hits (fun n ↦ f (n - k))
  obtain ⟨x, hx, hA⟩ := hi a ha
  obtain ⟨y, hy, hB⟩ := hj b hb
  refine ⟨x, hx, y, hy, fun n ↦ ?_⟩
  have hnk : k ≤ n + k := Nat.le_add_left _ _
  rw [hA _ ((le_max_left _ _).trans hnk), hB _ ((le_max_right _ _).trans hnk)]
  exact (congrFun he (n + k)).trans (congrArg f (Nat.add_sub_cancel n k))

/-- Each nonempty open subspace of a product maps continuously onto
Baire space. -/
theorem onto_patch {W : Set (Lift r S × Lift s S)} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ f : W → Branch, Continuous f ∧ Surjective f := by
  obtain ⟨⟨x, y⟩, hx⟩ := hn
  obtain ⟨U, V, hu, hv, hxu, hyv, hw⟩ := isOpen_prod_iff.mp ho x y hx
  obtain ⟨k, hk⟩ := hs.onto_tails hu ⟨x, hxu⟩ hv ⟨y, hyv⟩
  let g : W → Branch × Branch := fun w ↦ (project w.val.1, project w.val.2)
  have hg : Continuous g :=
    (continuous_project.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_project.comp (continuous_snd.comp continuous_subtypeVal))
  refine ⟨fun w n ↦ read (g w).1 (g w).2 (n + k),
    continuous_pi fun n ↦ (continuous_apply (n + k)).comp (continuous_read.comp hg), ?_⟩
  intro f
  obtain ⟨p, hp, q, hq, he⟩ := hk f
  exact ⟨⟨(p, q), hw ⟨hp, hq⟩⟩, funext he⟩

theorem onto :
    ∃ f : Lift r S × Lift s S → Branch, Continuous f ∧ Surjective f := by
  let g : Lift r S × Lift s S → Branch × Branch := fun z ↦ (project z.1, project z.2)
  have hg : Continuous g :=
    (continuous_project.comp continuous_fst).prodMk (continuous_project.comp continuous_snd)
  refine ⟨_, continuous_read.comp hg, ?_⟩
  intro f
  obtain ⟨x, hx, y, hy, he⟩ := hs.hits f
  exact ⟨(⟨⟨x, hx⟩⟩, ⟨⟨y, hy⟩⟩), he⟩

end Good

end TopologyByExample.NodecOrbit
