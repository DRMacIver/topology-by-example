/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic

/-!
# Two convergent families in a Moscow group

Move the two families by separately prescribed right translations. Some pair has
relative displacement arbitrarily close, on both sides, to that of the translations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MoscowObstruction

variable {H : Type} [Group H]

/-- An error on each side of a group element. -/
def Near (V : Set H) (x y : H) : Prop :=
  ∃ l ∈ V, ∃ r ∈ V, y = l⁻¹ * x * r

theorem Near.chain {V W : Set H} (h : ∀ l ∈ V, ∀ r ∈ V, l * r ∈ W)
    {x y z : H} (hxy : Near V x y) (hyz : Near V y z) : Near W x z := by
  obtain ⟨l, hl, r, hr, rfl⟩ := hxy
  obtain ⟨a, ha, b, hb, rfl⟩ := hyz
  exact ⟨l * a, h l hl a ha, r * b, h r hr b hb, by group⟩

variable [TopologicalSpace H] [IsTopologicalGroup H]

theorem halve {W : Set H} (hw : W ∈ 𝓝 (1 : H)) :
    ∃ V ∈ 𝓝 (1 : H), ∀ l ∈ V, ∀ r ∈ V, l * r ∈ W := by
  obtain ⟨V, ho, h₁, hv⟩ := exists_open_nhds_one_mul_subset hw
  exact ⟨V, ho.mem_nhds h₁, fun l hl r hr ↦ hv ⟨l, hl, r, hr, rfl⟩⟩

omit [IsTopologicalGroup H] in
private theorem hit {b : ℝ → H} (hb : Tendsto b cofinite (𝓝 1))
    {G : Set H} (hg : IsGδ G) (he : 1 ∈ G) : ∃ j, b j ∈ G := by
  obtain ⟨U, ho, rfl⟩ := hg.eq_iInter_nat
  have hc (n : ℕ) : {j | b j ∉ U n}.Countable := by
    have ht := hb (ho n |>.mem_nhds (mem_iInter.mp he n))
    exact (mem_cofinite.mp ht).countable
  have h := countable_iUnion hc
  obtain ⟨j, hj⟩ := (ne_univ_iff_exists_notMem _).mp
    (show (⋃ n, {j | b j ∉ U n}) ≠ univ from fun e ↦
      not_countable_univ (α := ℝ) (e ▸ h))
  exact ⟨j, mem_iInter.mpr fun n ↦ by
    by_contra hn
    exact hj (mem_iUnion.mpr ⟨n, hn⟩)⟩

/-- Right translations can depend on the entire index. -/
theorem crossing (hm : IsMoscowSpace H) {a : Finset ℝ → H} {b : ℝ → H}
    (ha : Tendsto a atTop (𝓝 1)) (hb : Tendsto b cofinite (𝓝 1))
    (s : Finset ℝ → H) (t : ℝ → H) {V : Set H} (hv : V ∈ 𝓝 (1 : H)) :
    ∃ i j, Near V ((s i)⁻¹ * t j) ((a i * s i)⁻¹ * (b j * t j)) := by
  obtain ⟨W, hw, ho, h₁⟩ := mem_nhds_iff.mp hv
  let test (x y : H) := {u : H | (u * y)⁻¹ * (x * y) ∈ W}
  have hop (x y : H) : IsOpen (test x y) :=
    ho.preimage (show Continuous fun u : H ↦ (u * y)⁻¹ * (x * y) by fun_prop)
  have hs (x y : H) : x ∈ test x y := by simpa [test] using h₁
  let U := ⋃ i, test (a i) (s i)
  have hu : 1 ∈ closure U := by
    apply mem_closure_of_tendsto ha
    exact Eventually.of_forall fun i ↦ mem_iUnion.mpr ⟨i, hs _ _⟩
  obtain ⟨G, hg, he, hsub⟩ := hm U (isOpen_iUnion fun i ↦ hop _ _) 1 hu
  obtain ⟨j, hj⟩ := hit hb hg he
  obtain ⟨u, h₁', h₂⟩ := mem_closure_iff.mp (hsub hj) _ (hop _ (t j)) (hs _ _)
  obtain ⟨i, hi⟩ := mem_iUnion.mp h₂
  exact ⟨i, j, (u * s i)⁻¹ * (a i * s i), hw hi,
    (u * t j)⁻¹ * (b j * t j), hw h₁', by group⟩

end TopologyByExample.OpenProblems.Resolved.MoscowObstruction
