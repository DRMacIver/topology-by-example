/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SimonRetract.Space
public import TopologyByExample.OpenProblems.Resolved.PsiRemainder.Coordinates

/-!
# Projections onto countable cubes

For every continuous projection of Simon's compactum onto a metrizable
image, there is a nonempty clopen set whose complement already maps
onto that image. We also choose a sequence with every point as a limit
along some free ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.SimonRetract

open Set Filter Topology

open PsiRemainder TopologicalSpace

/-- Record membership in the clopen patches in the order given by `e`. -/
noncomputable def coord (e : OmegaOne ≃ Set ℕ) (x : K) (i : OmegaOne) : unitInterval :=
  by classical exact if x ∈ patch (e i) then 1 else 0

theorem continuous_coord (e : OmegaOne ≃ Set ℕ) : Continuous (coord e) := by
  classical
  apply continuous_pi
  intro i
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases h : x ∈ patch (e i)
  · apply (continuousAt_const (y := (1 : unitInterval))).congr
    filter_upwards [(clopen_patch _).isOpen.mem_nhds h] with y hy
    exact (ite_eq_left hy).symm
  · apply (continuousAt_const (y := (0 : unitInterval))).congr
    filter_upwards [(clopen_patch _).compl.isOpen.mem_nhds h] with y hy
    exact (ite_eq_right hy).symm

theorem equal_coord {e : OmegaOne ≃ Set ℕ} {x y : K} {i : OmegaOne}
    (h : coord e x i = coord e y i) : x ∈ patch (e i) ↔ y ∈ patch (e i) := by
  classical
  by_cases hx : x ∈ patch (e i) <;> by_cases hy : y ∈ patch (e i) <;>
    simp_all [coord]

theorem coord_embedding (e : OmegaOne ≃ Set ℕ) : IsEmbedding (coord e) := by
  refine ((continuous_coord e).isClosedEmbedding ?_).isEmbedding
  intro x y h
  apply Subtype.ext
  apply Ultrafilter.ext
  intro A
  obtain ⟨i, rfl⟩ := e.surjective A
  exact equal_coord (congrFun h i)

private theorem thin_patch {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    [T2Space Y] {π : K → Y} (hπ : Continuous π) :
    ∃ A, (patch A).Nonempty ∧ ∀ x, ∃ y ∉ patch A, π y = π x := by
  let T := π '' (range point)ᶜ
  have : Nonempty T := (dense_outside.nonempty.image π).to_subtype
  let w := denseSeq T
  choose z hz he using fun n ↦ (w n).prop
  obtain ⟨A, ha, _, hd⟩ := avoid_countable (countable_range z)
    (range_subset_iff.mpr hz) isOpen_univ univ_nonempty
  have hc : IsClosed (π '' (patch A)ᶜ) :=
    ((clopen_patch A).isOpen.isClosed_compl.isCompact.image hπ).isClosed
  have hi : T ⊆ π '' (patch A)ᶜ := by
    intro t ht
    have hh : IsClosed ((Subtype.val : T → Y) ⁻¹' (π '' (patch A)ᶜ)) :=
      hc.preimage continuous_subtypeVal
    refine closure_minimal (s := range w) ?_ hh (denseRange_denseSeq T ⟨t, ht⟩)
    rintro _ ⟨n, rfl⟩
    exact ⟨z n, fun h ↦ disjoint_left.mp hd h (mem_range_self n), he n⟩
  refine ⟨A, ha, fun x ↦ ?_⟩
  exact closure_minimal hi hc (mem_closure_image hπ.continuousAt (dense_outside x))

theorem spare (e : OmegaOne ≃ Set ℕ) (d : Frame) (hs : Small d) :
    ∃ i, (patch (e i)).Nonempty ∧ ∀ x, ∃ y ∉ patch (e i),
      ∀ r ∈ d.coords, coord e y r.1 = coord e x r.1 := by
  have : Countable d.coords := hs.2.to_subtype
  let π (x : K) (r : d.coords) := coord e x r.val.1
  have hπ : Continuous π :=
    continuous_pi fun r ↦ (continuous_apply r.val.1).comp (continuous_coord e)
  obtain ⟨A, ha, h⟩ := thin_patch hπ
  obtain ⟨i, rfl⟩ := e.surjective A
  refine ⟨i, ha, fun x ↦ ?_⟩
  obtain ⟨y, hy, he⟩ := h x
  exact ⟨y, hy, fun r hr ↦ congrFun he ⟨r, hr⟩⟩

theorem recurrent : ∃ y : ℕ → K, ∀ x, ∃ p, Free p ∧ Ultrafilter.extend y p = x := by
  obtain ⟨e, he⟩ := exists_surjective_nat (List ℕ)
  let y (n : ℕ) := point (e n.unpair.1)
  refine ⟨y, fun x ↦ ?_⟩
  have hn : (atTop ⊓ comap y (𝓝 x)).NeBot := by
    apply inf_neBot_iff.mpr
    rintro S hS T ⟨U, hU, ht⟩
    obtain ⟨m, hm⟩ := mem_atTop_sets.mp hS
    obtain ⟨_, hu, φ, rfl⟩ := mem_closure_iff_nhds.mp (dense_point x) U hU
    obtain ⟨n, rfl⟩ := he φ
    refine ⟨Nat.pair n m, hm _ ?_, ht ?_⟩
    · simpa using Nat.unpair_right_le (Nat.pair n m)
    · simpa [y] using hu
  obtain ⟨p, hp⟩ := (atTop ⊓ comap y (𝓝 x)).exists_ultrafilter_le
  refine ⟨p, ?_, ultrafilter_extend_eq_iff.mpr (tendsto_iff_comap.mpr (hp.trans inf_le_right))⟩
  rw [Free, Nat.cofinite_eq_atTop]
  exact hp.trans inf_le_left

end TopologyByExample.OpenProblems.Resolved.SimonRetract
