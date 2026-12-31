/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsLeadingTrace
public import TopologyByExample.Theorems.AlphaProductsLeadingChoices

/-!
# Matching traces inside dense subspaces of powers

A convergent sequence of nonroot labels fills in the gaps left by
coordinates where a point agrees with the centre. At every fixed
coordinate the marks therefore agree on membership in each neighbourhood
of the root for all but finitely many of the representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Leading

variable {X : Type*} [TopologicalSpace X] [T1Space X] {r : X}
  {e : ℕ ≃ {x : X // x ≠ r}} {I T : Type*}

private theorem eventually_large {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {f : T → Y} (hf : Injective f) {b : T → ℕ} (hb : Injective b) (x : T) (n : ℕ) :
    ∀ᶠ t in comap f (𝓝 (f x)), t = x ∨ n ≤ b t := by
  let F := b ⁻¹' Iio n \ {x}
  have hn : f x ∉ f '' F := by
    rintro ⟨y, hy, he⟩
    exact hy.2 (hf he)
  have ho : (f '' F)ᶜ ∈ 𝓝 (f x) :=
    (((finite_Iio n).preimage hb.injOn).sdiff.image f).isClosed.isOpen_compl.mem_nhds hn
  refine mem_comap.mpr ⟨_, ho, fun t ht ↦ or_iff_not_imp_left.mpr ?_⟩
  exact fun h ↦ le_of_not_gt fun h' ↦ ht ⟨t, ⟨h', h⟩, rfl⟩

private theorem tends_marks (v : T → I → Group e) (x : T) (l : Filter T) :
    Tendsto v l (𝓝 (v x)) ↔ ∀ i, Tendsto (fun t ↦ marked (v x i) (v t i)) l (𝓝 r) := by
  rw [tendsto_pi_nhds]
  apply forall_congr'
  intro i
  rw [marked_nhds, marked_self, tendsto_comap_iff]
  rfl

/-- At any chosen point of a countable subspace one can reproduce
the whole neighbourhood filter in any dense subset of the power. -/
theorem dense_traces [Countable I] [Nonempty I]
    {D : Set (I → Group e)} (hd : Dense D) {u : ℕ → {z : X // z ≠ r}}
    (hu : Tendsto (fun j ↦ (u j).val) atTop (𝓝 r)) :
    CountableTraces (I → Group e) D := by
  classical
  intro S hS x
  have := hS.to_subtype
  obtain ⟨b, hb⟩ := Countable.exists_injective_nat S
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat I
  obtain ⟨z, hz⟩ := hd.nonempty
  let a : D := ⟨z, hz⟩
  have hn : ¬IsOpen ({r} : Set X) := by
    intro h
    obtain ⟨n, hne⟩ := (hu.eventually (eventually_mem_set.mpr (h.mem_nhds rfl))).exists
    exact (u n).property hne
  let v : S → I → Group e := Subtype.val
  let m t i := marked (v x i) (v t i)
  let p t i : {z : X // z ≠ r} := if h : m t i = r then u (b t) else ⟨m t i, h⟩
  obtain ⟨f, hi, hx, hf⟩ := choose_marked hd hn x a hb hc p
  let w : S → I → Group e := Subtype.val ∘ f
  have he (l : Filter S) (h : ∀ n, ∀ᶠ t in l, t = x ∨ n ≤ b t) :
      Tendsto v l (𝓝 (v x)) ↔ Tendsto w l (𝓝 (w x)) := by
    rw [tends_marks, tends_marks]
    refine forall_congr' fun i ↦ ?_
    have eq (U : Set X) (hU : U ∈ 𝓝 r) :
        ∀ᶠ t in l, marked (v x i) (v t i) ∈ U ↔ marked (w x i) (w t i) ∈ U := by
      obtain ⟨N, hN⟩ := eventually_atTop.1 (hu.eventually (eventually_mem_set.mpr hU))
      filter_upwards [h (max N (c i))] with t ht
      by_cases htx : t = x
      · rw [htx, marked_self, marked_self]
      have ht := ht.resolve_left htx
      change m t i ∈ U ↔ marked ((f x).val i) ((f t).val i) ∈ U
      rw [hx, hf t htx i (le_trans (le_max_right _ _) ht)]
      unfold p
      split
      · rename_i he
        rw [he]
        exact iff_of_true (mem_of_mem_nhds hU) (hN _ ((le_max_left _ _).trans ht))
      rfl
    exact ⟨fun hv ↦ tendsto_def.mpr fun U hU ↦
      (Filter.eventually_congr (eq U hU)).mp (hv.eventually (eventually_mem_set.mpr hU)),
      fun hw ↦ tendsto_def.mpr fun U hU ↦
        (Filter.eventually_congr (eq U hU)).mpr (hw.eventually (eventually_mem_set.mpr hU))⟩
  refine ⟨f, hi, ?_⟩
  rw [nhds_subtype_eq_comap, nhds_subtype_eq_comap, comap_comap]
  have hv : Injective v := Subtype.val_injective
  have hw : Injective w := Subtype.val_injective.comp hi
  exact le_antisymm
    (tendsto_iff_comap.mp ((he _ (eventually_large hv hb x)).mp tendsto_comap))
    (tendsto_iff_comap.mp ((he _ (eventually_large hw hb x)).mpr tendsto_comap))

end TopologyByExample.Alpha.Leading
