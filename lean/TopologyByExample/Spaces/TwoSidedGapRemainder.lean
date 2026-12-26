/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwoSidedGapProperties
public import Mathlib.Topology.Separation.CompletelyRegular
import TopologyByExample.Theorems.CompactnessVariants

/-!
# Compactifications of two-sided gap spaces

When the layers capture every infinite set, each neighbourhood of a point
at infinity in a Hausdorff compactification contains a tail of one of the
two ordinal sides. Inseparability of the tails forces a singleton remainder.
Conversely a missed infinite set separates the space into two noncompact
clopen pieces, giving distinct points of the Stone–Čech remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TwoSidedGap
namespace Data

variable (G : Data)

/-- A closed set with bounded traces on both sides is compact if capture holds. -/
theorem isCompact_of_bounded (h : G.Captures) {F : Set G.Space} (hc : IsClosed F)
    (hb : ∀ s, BddAbove (G.edge s ⁻¹' F)) : IsCompact F := by
  choose a ha using hb
  let K := ⋃ s, G.patch s (a s)
  have hk : IsCompact K := isCompact_iUnion fun s ↦ G.isCompact_patch s _
  have ho : IsOpen K := isOpen_iUnion fun s ↦ G.isOpen_block s _ _ _
  have hi (x) (hx : x ∈ F \ K) : IsOpen {x} := by
    cases x with
    | point n => exact G.isOpen_pt n
    | index s i =>
      rcases (bot_le : ⊥ ≤ i).eq_or_lt with rfl | h'
      · exact G.isOpen_bottom s
      exact (hx.2 (mem_iUnion.mpr ⟨s, G.edge_mem_block.mpr ⟨rfl, h', ha s hx.1⟩⟩)).elim
  have hf : (F \ K).Finite := by
    by_contra! h'
    have := G.countablyCompactSpace_of_captures h
    exact not_pseudocompactSpace_of_isClosed_of_isOpen_singleton h' (hc.sdiff ho) hi
      inferInstance
  apply (hk.union hf.isCompact).of_isClosed_subset hc
  exact fun _ hx ↦ or_iff_not_imp_left.mpr fun h' ↦ ⟨hx, h'⟩

private theorem bounded_of_disjoint {A B : Set OmegaOne} (ha : IsClosed A)
    (hu : ¬BddAbove A) (hb : IsClosed B) (hd : Disjoint A B) : BddAbove B := by
  by_contra h
  obtain ⟨m, hlim, hm⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove hu h
  have hm' := hlim.bot_lt
  have mem {S : Set OmegaOne} (hc : IsClosed S)
      (hs : ∀ b < m, ∃ i ∈ S, b < i ∧ i < m) : m ∈ S := by
    by_contra h'
    obtain ⟨b, hbm, hsub⟩ := exists_Ioc_subset_of_mem_nhds
      (hc.isOpen_compl.mem_nhds h') ⟨⊥, hm'⟩
    obtain ⟨i, hi, hbi, him⟩ := hs b hbm
    exact hsub ⟨hbi, him.le⟩ hi
  exact disjoint_left.mp hd (mem ha fun b h' ↦ (hm b h').1)
    (mem hb fun b h' ↦ (hm b h').2)

variable {Y : Type} [TopologicalSpace Y] {f : G.Space → Y}

private theorem meets_remainder [CompactSpace Y] (hf : IsEmbedding f)
    {F : Set G.Space} (hc : IsClosed F) (hn : ¬IsCompact F) :
    ∃ p ∈ closure (f '' F), p ∉ range f := by
  by_contra! h
  have he : closure (f '' F) = f '' F := by
    apply Subset.antisymm _ subset_closure
    intro p hp
    obtain ⟨x, rfl⟩ := h p hp
    refine ⟨x, ?_, rfl⟩
    rwa [← hc.closure_eq, hf.closure_eq_preimage_closure_image, mem_preimage]
  exact hn (hf.isCompact_iff.mpr (he ▸ isClosed_closure.isCompact))

/-- In any Hausdorff compactification, each neighbourhood of a point in the
remainder contains a tail of one of the sides. -/
theorem tail_of_remainder [T2Space Y] [CompactSpace Y] (h : G.Captures)
    (hf : IsDenseEmbedding f) {p : Y} (hp : p ∉ range f) {U : Set Y}
    (hu : IsOpen U) (hpu : p ∈ U) :
    ∃ s i, ∀ j, i < j → f (G.edge s j) ∈ U := by
  obtain ⟨W, hw, hc, hwu⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hpu)
  have hcont := hf.isEmbedding.continuous
  have hn : ¬IsCompact (f ⁻¹' W) := by
    intro hk
    have hp' : p ∈ closure (f '' (f ⁻¹' W)) := by
      rw [mem_closure_iff_nhds]
      intro V hv
      obtain ⟨_, ⟨hx, h'⟩, x, rfl⟩ := mem_closure_iff_nhds.mp (hf.dense p) (V ∩ W)
        (inter_mem hv hw)
      exact ⟨_, hx, x, h', rfl⟩
    rw [(hk.image hcont).isClosed.closure_eq] at hp'
    exact hp (image_subset_range _ _ hp')
  obtain ⟨s, hs⟩ := not_forall.mp (mt (G.isCompact_of_bounded h (hc.preimage hcont)) hn)
  have he := (G.isClosedEmbedding_edge s).continuous
  obtain ⟨i, hi⟩ := bounded_of_disjoint ((hc.preimage hcont).preimage he) hs
    ((hu.isClosed_compl.preimage hcont).preimage he)
    (disjoint_left.mpr fun _ hx hy ↦ hy (hwu hx))
  exact ⟨s, i, fun j hj ↦ by_contra fun h' ↦ hj.not_ge (hi h')⟩

/-- If the gap captures infinite sets then every Hausdorff compactification
has precisely one point in its remainder. -/
theorem cardinality_remainder [T2Space Y] [CompactSpace Y] (h : G.Captures)
    (hf : IsDenseEmbedding f) : #{p | p ∉ range f} = 1 := by
  obtain ⟨p, _, hp⟩ := G.meets_remainder hf.isEmbedding isClosed_univ
    (fun hk ↦ G.not_lindelofSpace (by have := isCompact_univ_iff.mp hk; infer_instance))
  have : Nonempty {p | p ∉ range f} := ⟨⟨p, hp⟩⟩
  have : Subsingleton {p | p ∉ range f} := by
    constructor
    rintro ⟨x, hx⟩ ⟨y, hy⟩
    apply Subtype.ext
    change x = y
    by_contra hxy
    obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation hxy
    obtain ⟨s, i, hi⟩ := G.tail_of_remainder h hf hx hu hxu
    obtain ⟨t, j, hj⟩ := G.tail_of_remainder h hf hy hv hyv
    by_cases he : s = t
    · subst t
      obtain ⟨k, hk⟩ := exists_gt (max i j)
      exact disjoint_left.mp hd (hi k ((le_max_left _ _).trans_lt hk))
        (hj k ((le_max_right _ _).trans_lt hk))
    have hU := hu.preimage hf.isEmbedding.continuous
    have hV := hv.preimage hf.isEmbedding.continuous
    cases s <;> cases t
    · exact he rfl
    · exact G.not_disjoint_tails hU hV hi hj (hd.preimage f)
    · exact G.not_disjoint_tails hV hU hj hi (hd.symm.preimage f)
    exact he rfl
  exact mk_eq_one _


/-- The Stone–Čech remainder is a singleton exactly in the capturing case. -/
theorem stoneCech_remainder_iff :
    #{p : StoneCech G.Space | p ∉ range (stoneCechUnit : G.Space → StoneCech G.Space)} = 1 ↔
      G.Captures := by
  classical
  refine ⟨fun h ↦ ?_, fun h ↦ G.cardinality_remainder h isDenseEmbedding_stoneCechUnit⟩
  by_contra hn
  obtain ⟨E, hi, hc, ho, he⟩ := G.infinite_clopen_of_not_captures hn
  have hn₁ : ¬IsCompact E := by
    intro hk
    obtain ⟨t, _, ht⟩ := hk.elim_nhds_subcover (fun x ↦ {x}) fun x hx ↦
      (ho x hx).mem_nhds rfl
    apply hi
    apply t.finite_toSet.subset
    intro x hx
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp (ht hx)
    exact (mem_singleton_iff.mp hxa).symm ▸ ha
  have hn₂ : ¬IsCompact Eᶜ := by
    intro hk
    have h' := (G.isClosedEmbedding_edge false).isCompact_preimage hk
    rw [show G.edge false ⁻¹' Eᶜ = Set.univ from eq_univ_of_forall (he false)] at h'
    exact OmegaOne.not_compactSpace (isCompact_univ_iff.mp h')
  obtain ⟨p, hp, hp'⟩ := G.meets_remainder isEmbedding_stoneCechUnit hc.isClosed hn₁
  obtain ⟨q, hq, hq'⟩ := G.meets_remainder isEmbedding_stoneCechUnit hc.isOpen.isClosed_compl hn₂
  have heq : p = q := mk_le_one_iff_set_subsingleton.mp h.le hp' hq'
  let g : G.Space → Bool := fun x ↦ decide (x ∈ E)
  have hg : Continuous g := by
    rw [continuous_bool_rng true]
    have hg' : g ⁻¹' {true} = E := by
      ext x
      exact decide_eq_true_iff
    rwa [hg']
  have hp₁ : stoneCechExtend hg p = true := by
    apply closure_minimal _ (isClosed_singleton.preimage (continuous_stoneCechExtend hg)) hp
    rintro _ ⟨x, hx, rfl⟩
    exact (stoneCechExtend_stoneCechUnit hg x).trans (decide_eq_true hx)
  have hq₂ : stoneCechExtend hg q = false := by
    apply closure_minimal _ (isClosed_singleton.preimage (continuous_stoneCechExtend hg)) hq
    rintro _ ⟨x, hx, rfl⟩
    exact (stoneCechExtend_stoneCechUnit hg x).trans (decide_eq_false hx)
  rw [heq, hq₂] at hp₁
  exact Bool.false_ne_true hp₁

end Data
end TopologyByExample.TwoSidedGap
