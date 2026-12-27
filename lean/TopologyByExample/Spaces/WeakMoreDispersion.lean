/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductSize
public import TopologyByExample.Spaces.WeakProductSwitch
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.Analysis.Real.Cardinality

/-!
# A connected line avoiding a countable set

Fix one coordinate at an unused group value and vary another one through
the connected group. This works even in a countable weak power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [TopologicalSpace G] [PreconnectedSpace G] [Nontrivial G]

theorem group_uncountable [MetrizableSpace G] : Uncountable G := by
  let := metrizableSpaceMetric G
  obtain ⟨a, b, hn⟩ := exists_pair_ne G
  let f (g : G) := dist a g
  have hf : Continuous f := continuous_const.dist continuous_id
  refine ⟨fun hc ↦ ?_⟩
  have h := Cardinal.Real.Icc_countable_iff.mp
    ((countable_range f).mono (intermediate_value_univ a b hf))
  exact (dist_pos.mpr hn).not_ge (by simpa [f] using h)

variable [One G] {L : Set I}

theorem not_countable_dispersion [MetrizableSpace G] [Nontrivial I] :
    ¬HasCountableDispersionSet (Mixed G L) := by
  classical
  rintro ⟨D, hd, ht⟩
  have := group_uncountable (G := G)
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  obtain ⟨t, h⟩ := outside (hd.image fun x ↦ value (x.val i))
  let F : Set I := {i, j}
  have hf : F.Finite := (finite_singleton _).insert _
  let v (a : G) (k : F) : Factor G := Sum.inl (if k.val = i then t else a)
  let f (a : G) := fill (base G L) hf (v a)
  have hc : Continuous f := by
    apply (continuous_fill _ hf).comp
    refine continuous_pi fun k ↦ continuous_inl.comp ?_
    change Continuous (fun a : G ↦ if k.val = i then t else a)
    by_cases hki : k.val = i
    · simpa [hki] using (continuous_const : Continuous (fun _ : G ↦ t))
    simp only [hki, ite_false]
    exact continuous_id
  have hs : range f ⊆ Dᶜ := by
    rintro _ ⟨a, rfl⟩ ha
    apply h
    refine ⟨f a, ha, ?_⟩
    dsimp [f]
    rw [fill_in hf _ (mem_insert _ _)]
    simp [v, value]
  obtain ⟨a, b, hn⟩ := exists_pair_ne G
  have he : f a = f b := ht _ hs (isPreconnected_range hc)
    (mem_range_self a) (mem_range_self b)
  have he' := congrArg (fun x : Mixed G L ↦ x.val j) he
  dsimp [f] at he'
  rw [fill_in hf _ (by simp [F]), fill_in hf _ (by simp [F])] at he'
  exact hn (by simpa [v, hij.symm] using he')

end TopologyByExample.WeakProduct.Switch
