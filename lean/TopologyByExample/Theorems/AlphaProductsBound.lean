/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCountable
public import TopologyByExample.Spaces.WideDiscreteScale
public import TopologyByExample.Theorems.AlphaGroupSelection
public import TopologyByExample.Theorems.AlphaSelection
import all TopologyByExample.Theorems.AlphaSelection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# The exact size bound for α₁ products

A product of α₁ spaces still has α₁ when fewer than the bounding number of
factors have nontrivial topology. At and above this bound even α₄ fails for
a nonempty product. The factors may be different and need no separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics WideDiscrete

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- The thinning on each factor gives one test per non-indiscrete factor. -/
theorem one_pi_of_small (hsz : #{i : I | NontrivialTopology (Y i)} < boundingNumber)
    (h : ∀ i, Space .one (Y i)) : Space .one (∀ i, Y i) := by
  constructor
  intro x s hs _
  choose t ht hlim using fun i ↦ trim_coordinate (continuous_apply i) (h i)
    x s (fun n ↦ ⟨(hs n).1, (hs n).2.2⟩)
  let B (i : {i : I | NontrivialTopology (Y i)}) := ⋃ n, t i.val n
  obtain ⟨A, ha, he, hb⟩ := thin (s := s) (fun n ↦ (hs n).1) B
    (fun i n ↦ (ht i.val n).subset
      (sdiff_subset_sdiff Subset.rfl (subset_iUnion (t i.val) n))) hsz
  refine ⟨A, ha, (countable_iUnion (fun n ↦ (hs n).1)).mono ha, ?_, converges_pi ?_, he⟩
  · intro hf
    exact (hs 0).2.1 (((he 0).union hf).subset fun _ hy ↦
      or_iff_not_imp_right.mpr fun hn ↦ ⟨hy, hn⟩)
  intro i U hu
  rcases TopologicalSpace.indiscrete_or_nontrivial (Y i) with hi | hi
  · rw [IndiscreteTopology.nhds_eq, mem_top] at hu
    subst U
    simp
  refine ((hb ⟨i, hi⟩).union (hlim i U hu)).subset fun y hy ↦ ?_
  exact or_iff_not_imp_right.mpr fun hn ↦ ⟨hy.1, fun h ↦ hn ⟨h, hy.2⟩⟩

/-- Countable products of α₁ spaces have α₁. -/
theorem one_pi [Countable I] (h : ∀ i, Space .one (Y i)) : Space .one (∀ i, Y i) :=
  one_pi_of_small (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber) h

/-- At each non-indiscrete coordinate choose one value excluded by a
neighbourhood of another. -/
private theorem two_values {X : Type*} [TopologicalSpace X] (x : X) :
    ∃ a b : X, ∃ V ∈ 𝓝 b, NontrivialTopology X → a ∉ V := by
  by_cases h : NontrivialTopology X
  · obtain ⟨a, b, hab⟩ := h.exists_not_inseparable
    obtain ⟨V, ho, ⟨ha, hb⟩ | ⟨hb, ha⟩⟩ := not_inseparable_iff_exists_open.mp hab
    · exact ⟨b, a, V, ho.mem_nhds ha, fun _ ↦ hb⟩
    exact ⟨a, b, V, ho.mem_nhds hb, fun _ ↦ ha⟩
  exact ⟨x, x, univ, univ_mem, fun hh ↦ (h hh).elim⟩

variable [Nonempty (∀ i, Y i)]

/-- A nonempty α₄ product has fewer than 𝔟 non-indiscrete factors. -/
theorem small_of_four_pi (h : Space .four (∀ i, Y i)) :
    #{i : I | NontrivialTopology (Y i)} < boundingNumber := by
  classical
  by_contra! hn
  obtain ⟨F, hf, hs⟩ := exists_unbounded_cardinal_eq
  have : Nonempty F := by
    by_contra he
    exact hf ⟨fun _ ↦ 0, fun f ha ↦ (he ⟨⟨f, ha⟩⟩).elim⟩
  obtain ⟨e⟩ : #F ≤ #{i : I | NontrivialTopology (Y i)} := hs.le.trans hn
  let g : F → I := fun f ↦ (e f).val
  have hg : Injective g := Subtype.val_injective.comp e.injective
  let q : I → F := invFun g
  have hq (f : F) : q (g f) = f := leftInverse_invFun hg f
  obtain ⟨x⟩ := ‹Nonempty (∀ i, Y i)›
  choose a b V hb ha using fun i ↦ two_values (x i)
  let p (n k : ℕ) (i : I) := if Scale.test n k (.inr (q i)) then a i else b i
  have ht (n) : Tendsto (p n) atTop (𝓝 b) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [Scale.stops n (.inr (q i))] with k hk
    exact (ite_eq_right hk).symm
  obtain ⟨l, k, hl, hd⟩ := sequence_diagonal ht
  refine hf ⟨k, fun f hF ↦ ?_⟩
  let t : F := ⟨f, hF⟩
  filter_upwards [(tendsto_pi_nhds.mp hd (g t)).eventually (hb _)] with n hx
  by_contra! hle
  have hu : Scale.test (l n) (k n) (.inr (q (g t))) := by
    rw [hq]
    exact ⟨n, hl.id_le n, hle.le⟩
  change p (l n) (k n) (g t) ∈ V (g t) at hx
  simp only [p, ite_eq_left hu] at hx
  exact ha _ (e t).property hx

/-- Exact criterion for α₁ of a nonempty product, with no separation assumption. -/
theorem one_pi_iff : Space .one (∀ i, Y i) ↔
    (∀ i, Space .one (Y i)) ∧ #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
  ⟨fun h ↦ ⟨of_pi h, small_of_four_pi (three_four (two_three (one_two h)))⟩,
    fun h ↦ one_pi_of_small h.2 h.1⟩

/-- The exact criterion for α₁, together with the necessity of its size bound for α₄. -/
theorem one_pi_bounds :
    (Space .one (∀ i, Y i) ↔
      (∀ i, Space .one (Y i)) ∧ #{i : I | NontrivialTopology (Y i)} < boundingNumber) ∧
    (Space .four (∀ i, Y i) → #{i : I | NontrivialTopology (Y i)} < boundingNumber) :=
  ⟨one_pi_iff, small_of_four_pi⟩

end TopologyByExample.Alpha
