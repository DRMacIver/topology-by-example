/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5CompactSeparatorReductionQuotient

/-!
# Compact countable dispersion sets

In a dispersion-free metrizable biconnected space, a compact countable
separator is a dispersion set. Two compact countable dispersion sets cannot
be disjoint, and a partition of one into two compact cells selects a
dispersion cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] [Nontrivial X] [BiconnectedSpace X]

/-- A dispersion set in a nontrivial preconnected metric space is nonempty. -/
theorem nonempty_of_isTotallyDisconnected_compl {K : Set X}
    (htd : IsTotallyDisconnected Kᶜ) : K.Nonempty := by
  by_contra hne
  have heq : K = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact hxy (htd univ (by simp [heq]) isPreconnected_univ (mem_univ x) (mem_univ y))

/-- Two compact countable dispersion sets in a metrizable biconnected space
cannot be disjoint. -/
theorem inter_nonempty_of_compact_countable_dispersion_sets
    {L M : Set X} (hLc : IsCompact L) (hMc : IsCompact M)
    (hLcount : L.Countable) (hMcount : M.Countable)
    (hLt : IsTotallyDisconnected Lᶜ) (hMt : IsTotallyDisconnected Mᶜ) :
    (L ∩ M).Nonempty := by
  classical
  by_contra hne
  have hdisj : Disjoint L M := disjoint_iff_inter_eq_empty.mpr
    (Set.not_nonempty_iff_eq_empty.mp hne)
  let K : Bool → Set X := fun b ↦ if b then M else L
  have hd : Pairwise fun i j ↦ Disjoint (K i) (K j) := by
    intro i j hij
    cases i <;> cases j
    · exact (hij rfl).elim
    · exact hdisj
    · exact hdisj.symm
    · exact (hij rfl).elim
  have hc : ∀ i, IsCompact (K i) := by intro i; cases i <;> assumption
  have hcount : ∀ i, (K i).Countable := by intro i; cases i <;> assumption
  let Q := Conj5CompactCollapse.Space K hd
  let q : X → Q := Conj5CompactCollapse.map K hd
  let : T1Space Q := Conj5CompactCollapse.t1Space K hd (fun i ↦ (hc i).isClosed)
  let : BiconnectedSpace Q := Conj5CompactCollapse.biconnectedSpace K hd hc hcount
  let : Nontrivial Q := Conj5CompactCollapse.nontrivial K hd hc hcount
  obtain ⟨x, hx⟩ := nonempty_of_isTotallyDisconnected_compl hLt
  obtain ⟨y, hy⟩ := nonempty_of_isTotallyDisconnected_compl hMt
  have hfx : q ⁻¹' {q x} = L :=
    Conj5CompactCollapse.preimage_singleton_map K hd (i := false) hx
  have hfy : q ⁻¹' {q y} = M :=
    Conj5CompactCollapse.preimage_singleton_map K hd (i := true) hy
  have hxt : IsTotallyDisconnected ({q x}ᶜ : Set Q) := by
    apply (Conj5CompactCollapse.isTotallyDisconnected_preimage_iff K hd hc hcount _).mp
    change IsTotallyDisconnected (q ⁻¹' {q x}ᶜ)
    simpa only [preimage_compl, hfx] using hLt
  have hyt : IsTotallyDisconnected ({q y}ᶜ : Set Q) := by
    apply (Conj5CompactCollapse.isTotallyDisconnected_preimage_iff K hd hc hcount _).mp
    change IsTotallyDisconnected (q ⁻¹' {q y}ᶜ)
    simpa only [preimage_compl, hfy] using hMt
  have hxy : q x = q y := dispersion_point_unique_of_t1_nontrivial_preconnected hxt hyt
  have hxM : x ∈ M := by
    rw [← hfy]
    exact hxy
  exact disjoint_left.mp hdisj hx hxM

/-- A partition of a compact countable dispersion set into two compact cells
has a dispersion cell, in a dispersion-free metrizable biconnected space. -/
theorem isTotallyDisconnected_compl_left_or_right_of_compact_countable_partition
    (hnd : ¬HasDispersionPoint X) {L M : Set X}
    (hLc : IsCompact L) (hMc : IsCompact M)
    (hLcount : L.Countable) (hMcount : M.Countable) (hdisj : Disjoint L M)
    (htd : IsTotallyDisconnected (L ∪ M)ᶜ) :
    IsTotallyDisconnected Lᶜ ∨ IsTotallyDisconnected Mᶜ := by
  let K : Bool → Set X := fun b ↦ if b then M else L
  have hd : Pairwise fun i j ↦ Disjoint (K i) (K j) := by
    intro i j hij
    cases i <;> cases j
    · exact (hij rfl).elim
    · exact hdisj
    · exact hdisj.symm
    · exact (hij rfl).elim
  have hc : ∀ i, IsCompact (K i) := by intro i; cases i <;> assumption
  have hcount : ∀ i, (K i).Countable := by intro i; cases i <;> assumption
  have hKt : IsTotallyDisconnected (⋃ i, K i)ᶜ := by
    have heq : (⋃ i, K i) = L ∪ M := by
      ext x
      simp only [mem_iUnion, K]
      constructor
      · rintro ⟨i, hi⟩
        cases i
        · exact Or.inl hi
        · exact Or.inr hi
      · rintro (hi | hi)
        · exact ⟨false, hi⟩
        · exact ⟨true, hi⟩
    rwa [heq]
  obtain ⟨i, hi⟩ := Conj5CompactCollapse.exists_dispersion_cell K hd hnd hc hcount hKt
  cases i
  · exact Or.inl hi
  · exact Or.inr hi

omit [Nontrivial X] [BiconnectedSpace X] in
/-- The complement of a closed separator is not preconnected. -/
theorem ClosedSeparator.not_isPreconnected_compl {S : Set X}
    (hsep : ClosedSeparator S) : ¬IsPreconnected Sᶜ := by
  rintro hconn
  obtain ⟨_, U, V, hU, hV, hUV, ⟨u, hu⟩, ⟨v, hv⟩, heq⟩ := hsep
  obtain ⟨z, _, hzU, hzV⟩ := hconn U V hU hV heq.symm.subset
    ⟨u, heq ▸ Or.inl hu, hu⟩ ⟨v, heq ▸ Or.inr hv, hv⟩
  exact disjoint_left.mp hUV hzU hzV

omit [Nontrivial X] in
/-- A compact countable separator in a dispersion-free metrizable biconnected
space has totally disconnected complement. -/
theorem isTotallyDisconnected_compl_of_compact_countable_separator
    (hnd : ¬HasDispersionPoint X) {S : Set X} (hSc : IsCompact S)
    (hScount : S.Countable) (hsep : ClosedSeparator S) : IsTotallyDisconnected Sᶜ := by
  classical
  have hSne : S.Nonempty := by
    by_contra hn
    have heq : S = ∅ := Set.not_nonempty_iff_eq_empty.mp hn
    exact hsep.not_isPreconnected_compl (by simpa [heq] using isPreconnected_univ (α := X))
  obtain ⟨x, hx⟩ := hSne
  let K : Unit → Set X := fun _ ↦ S
  have hd : Pairwise fun i j ↦ Disjoint (K i) (K j) := by
    intro i j hij
    exact (hij (Subsingleton.elim i j)).elim
  let Q := Conj5CompactCollapse.Space K hd
  let q : X → Q := Conj5CompactCollapse.map K hd
  let : T1Space Q := Conj5CompactCollapse.t1Space K hd (fun _ ↦ hSc.isClosed)
  let : BiconnectedSpace Q := Conj5CompactCollapse.biconnectedSpace K hd
    (fun _ ↦ hSc) (fun _ ↦ hScount)
  have hfx : q ⁻¹' {q x} = S :=
    Conj5CompactCollapse.preimage_singleton_map K hd (i := ()) hx
  have hnot : ¬IsPreconnected ({q x}ᶜ : Set Q) := by
    intro hconn
    have hpre : IsPreconnected (q ⁻¹' ({q x}ᶜ : Set Q)) :=
      isPreconnected_preimage_of_closed_surjective_of_subsingleton_fibers
        (Conj5CompactCollapse.isClosedMap_map K hd (fun _ ↦ hSc.isClosed))
        (Conj5CompactCollapse.map_surjective K hd) hconn (by
          intro y hy z hz w hw
          rcases (Conj5CompactCollapse.map_eq_map_iff K hd).mp (hz.trans hw.symm) with
            heq | ⟨i, hzi, _⟩
          · exact heq
          · have hzy : q z = q x := (Conj5CompactCollapse.map_eq_map_iff K hd).mpr
              (Or.inr ⟨(), hzi, hx⟩)
            exact (hy (hz.symm.trans hzy)).elim)
    exact hsep.not_isPreconnected_compl (by simpa only [preimage_compl, hfx] using hpre)
  have hhas : HasDispersionPoint Q := by
    by_contra hn
    exact hnot (isPreconnected_compl_singleton_of_biconnected_not_dispersion hn (q x))
  obtain ⟨i, hi⟩ := Conj5CompactCollapse.exists_dispersion_cell_of_hasDispersionPoint
    K hd hnd (fun _ ↦ hSc) (fun _ ↦ hScount) hhas
  exact hi

end TopologyByExample
