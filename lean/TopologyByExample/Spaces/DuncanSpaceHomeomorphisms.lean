/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Theorems.TotallySeparatedInversion

/-!
# Compact-open inversion on Duncan's space

Toggling membership of finitely many positive integers preserves asymptotic density
and defines an involutive homeomorphism. Thus deleting a finite block of terms leaves
the point in its original orbit. A compact set bounds each coordinate, so deleting a
sufficiently long block far out in the sequence escapes the compact set while keeping
the point in a prescribed neighbourhood. Hence Duncan's space does not have a
compact-open topological homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.DuncanSpace

open HomeoGroups

private theorem range_ext {x y : DuncanSpace} (h : range x.val.1 = range y.val.1) : x = y := by
  apply sequence_injective
  funext i
  exact eq_of_agree_range y.property.1 x.property.1 (N := i) (fun _ _ ↦ by rw [h]) le_rfl

/-- Two points of Duncan's space whose ranges agree above some bound lie in one orbit of the
homeomorphism group. -/
theorem exists_homeomorph_of_range_agree_above {x y : DuncanSpace} {M : ℕ}
    (h : ∀ k ≥ M, k ∈ range x.val.1 ↔ k ∈ range y.val.1) :
    ∃ e : DuncanSpace ≃ₜ DuncanSpace, e x = y := by
  -- At each number where x and y disagree, reverse the membership bit of z.
  let S (z : DuncanSpace) := {k | (k ∈ range x.val.1 ↔ k ∈ range y.val.1) ↔ k ∈ range z.val.1}
  have htail (z : DuncanSpace) (k : ℕ) (hk : M ≤ k) : k ∈ range z.val.1 ↔ k ∈ S z :=
    ⟨fun hz ↦ iff_of_true (h k hk) hz, fun hz ↦ hz.mp (h k hk)⟩
  have h0 (z : DuncanSpace) : 0 ∉ S z :=
    fun hz ↦ zero_notMem_range z (hz.mp (iff_of_false (zero_notMem_range x) (zero_notMem_range y)))
  have hinf (z : DuncanSpace) : (S z).Infinite := by
    apply ((infinite_range_of_injective z.property.1.injective).sdiff (finite_Iio M)).mono
    exact fun k hk ↦ (htail z k (not_lt.mp hk.2)).mp hk.1
  let t (z : DuncanSpace) := ofSet (S z) (h0 z) (hinf z) z.val.2
    ((hasDensity_range z).of_agree_above M (htail z))
  have ht (z : DuncanSpace) : range (t z).val.1 = S z := range_ofSet
  have hi : Function.Involutive t := by
    intro z
    apply range_ext
    ext k
    rw [ht]
    simp only [S, mem_ofPred_eq, ht]
    tauto
  have hc : Continuous t := by
    apply continuous_iff_continuousAt.mpr
    intro z U hU
    obtain ⟨N, ε, hε, hsub⟩ := exists_agree_range_subset hU
    apply mem_of_superset (prefix_density_mem_nhds z N hε)
    intro w hw
    refine hsub (t w) (fun k hk ↦ ?_) hw.2
    have hr : k ∈ range w.val.1 ↔ k ∈ range z.val.1 := by
      constructor
      · rintro ⟨i, rfl⟩
        exact ⟨i, (hw.1 i ((w.property.1.id_le i).trans_lt hk)).symm⟩
      · rintro ⟨i, rfl⟩
        exact ⟨i, hw.1 i ((z.property.1.id_le i).trans_lt hk)⟩
    rw [ht, ht]
    exact iff_congr Iff.rfl hr
  refine ⟨⟨⟨t, t, hi, hi⟩, hc, hc⟩, ?_⟩
  change t x = y
  apply range_ext
  ext k
  rw [ht]
  simp only [S, mem_ofPred_eq]
  tauto

/-- Duncan's space does not have a compact-open topological homeomorphism group: inversion is
discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup DuncanSpace := by
  apply not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit positiveIntegers
  rintro z ⟨e, he⟩ K V hK hV hz
  have hb (n : ℕ) : ∃ b, ∀ u ∈ K, u.val.1 n ≤ b := by
    obtain ⟨b, hb⟩ :=
      (hK.image ((continuous_apply n).comp continuous_sequence)).finite_of_discrete.bddAbove
    exact ⟨b, fun u hu ↦ hb (mem_image_of_mem _ hu)⟩
  choose b hb using hb
  obtain ⟨n, hn⟩ := ((tendsto_deleteBlock z (fun i ↦ b i + 1)).eventually
    (hV.mem_nhds hz)).exists
  let m := b n + 1
  obtain ⟨f, hf⟩ := exists_homeomorph_of_range_agree_above (x := z) (y := deleteBlock z n m)
    (M := z.val.1 (n + m))
    (range_skipBlock_agree_above z.property.1 n m)
  refine ⟨deleteBlock z n m, hn, ?_, e.trans f, by rw [Homeomorph.trans_apply, he, hf]⟩
  intro hmem
  have hle := hb n _ hmem
  change z.val.1 (if n < n then n else n + m) ≤ b n at hle
  rw [ite_eq_right (lt_irrefl _)] at hle
  have hlarge : n + (b n + 1) ≤ z.val.1 (n + m) := z.property.1.id_le _
  omega

end TopologyByExample.DuncanSpace
