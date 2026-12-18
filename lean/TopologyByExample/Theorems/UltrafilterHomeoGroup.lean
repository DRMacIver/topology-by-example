/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Theorems.SparseTwin042

/-!
# The homeomorphism group of the free ultrafilter topology

For a free ultrafilter `F` on `ℕ`, the autohomeomorphism group of the ultrafilter topology is not a
topological group in the compact-open topology. Compact sets are finite, so a compact-open
neighbourhood of the identity only constrains finitely many points. Two transpositions through a
point `y` outside all of these constraints move a fixed point `x` to a second fixed point `c`.

## Main results

* `TopologyByExample.UltrafilterTopology.exists_swap`: transpositions are homeomorphisms.
* `TopologyByExample.UltrafilterTopology.not_compactOpenHomeoGroup`: composition is not
  continuous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterTopology

variable {F : Ultrafilter ℕ}

/-- For a free ultrafilter, every transposition of two points is a homeomorphism of the
ultrafilter topology. -/
theorem exists_swap (hF : (F : Filter ℕ) ≤ cofinite) (a b : UltrafilterTopology F) :
    ∃ h : UltrafilterTopology F ≃ₜ UltrafilterTopology F,
      h a = b ∧ h b = a ∧ ∀ z, z ≠ a → z ≠ b → h z = z := by
  classical
  have hc : Continuous (Equiv.swap a b) := by
    constructor
    intro U hu
    rcases isOpen_iff.mp hu with hu | he
    · have hh : ({a, b} : Set (UltrafilterTopology F))ᶜ ∈ filter F :=
        Ultrafilter.compl_mem_iff_notMem.mpr (notMem_filter_of_finite hF (by simp))
      refine isOpen_iff.mpr (.inl (mem_of_superset (inter_mem hu hh) ?_))
      rintro z ⟨hz, hne⟩
      simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hne
      simpa [Equiv.swap_apply_of_ne_of_ne hne.1 hne.2] using hz
    simp [he]
  exact ⟨⟨Equiv.swap a b, hc, hc⟩, Equiv.swap_apply_left _ _, Equiv.swap_apply_right _ _,
    fun z ha hb ↦ Equiv.swap_apply_of_ne_of_ne ha hb⟩

/-- For a free ultrafilter, the homeomorphism group of the ultrafilter topology is not a
topological group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup (hF : (F : Filter ℕ) ≤ cofinite) :
    ¬ CompactOpenHomeoGroup (UltrafilterTopology F) := by
  have := t1Space hF
  let x : UltrafilterTopology F := (equivNat F).symm 0
  let c : UltrafilterTopology F := (equivNat F).symm 1
  have hxc : x ≠ c := fun h ↦ zero_ne_one ((equivNat F).symm.injective h)
  refine HomeoGroups.not_compactOpenHomeoGroup_of_composition x (W := {c}ᶜ)
    isClosed_singleton.isOpen_compl hxc ?_
  intro P hP hPo
  have hS : (⋃ p ∈ P, p.1).Finite :=
    hP.biUnion fun p hp ↦ anticompactSpace.finite_of_isCompact _ (hPo p hp).1
  let Q := {p ∈ P | x ∈ p.1 ∨ c ∈ p.1}
  have hO : (⋂ p ∈ Q, p.2) ∈ filter F := by
    refine (biInter_mem (hP.subset (sep_subset _ _))).2 fun p hp ↦
      mem_filter_of_isOpen (hPo p hp.1).2.1 ?_
    rcases hp.2 with h | h
    exacts [⟨x, (hPo p hp.1).2.2 h⟩, ⟨c, (hPo p hp.1).2.2 h⟩]
  have hT : (insert x (insert c (⋃ p ∈ P, p.1))).Finite := (hS.insert c).insert x
  obtain ⟨y, hyO, hyT⟩ :
      ((⋂ p ∈ Q, p.2) \ insert x (insert c (⋃ p ∈ P, p.1))).Nonempty :=
    Ultrafilter.nonempty_of_mem
      (sdiff_mem hO ((filter F).compl_mem_iff_notMem.2 (notMem_filter_of_finite hF hT)))
  simp only [mem_insert_iff, mem_iUnion, not_or, not_exists] at hyT
  obtain ⟨hyx, hyc, hyP⟩ := hyT
  have hyQ : ∀ p ∈ Q, y ∈ p.2 := fun p hp ↦ mem_iInter₂.1 hyO p hp
  obtain ⟨g, hgx, -, hg⟩ := exists_swap hF x y
  obtain ⟨f, hfy, hfc, hf⟩ := exists_swap hF y c
  refine ⟨g, f, fun p hp k hk ↦ ?_, fun p hp k hk ↦ ?_, ?_⟩
  · have hky : k ≠ y := fun h ↦ hyP p hp (h ▸ hk)
    by_cases hkx : k = x
    · subst hkx
      rw [hgx]
      exact hyQ p ⟨hp, .inl hk⟩
    · rw [hg k hkx hky]
      exact (hPo p hp).2.2 hk
  · have hky : k ≠ y := fun h ↦ hyP p hp (h ▸ hk)
    by_cases hkc : k = c
    · subst hkc
      rw [hfc]
      exact hyQ p ⟨hp, .inr hk⟩
    · rw [hf k hky hkc]
      exact (hPo p hp).2.2 hk
  · rw [hgx, hfy]
    exact fun h ↦ h rfl

/-- The free ultrafilter topology of the hyperfilter does not have a compact-open topological
homeomorphism group. -/
theorem not_compactOpenHomeoGroup_hyperfilter :
    ¬ CompactOpenHomeoGroup (UltrafilterTopology (hyperfilter ℕ)) :=
  not_compactOpenHomeoGroup hyperfilter_le_cofinite

end TopologyByExample.UltrafilterTopology
