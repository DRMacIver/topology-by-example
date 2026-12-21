/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Normal
public import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Normal

/-!
# A resolution with fibres restricted to a closed set of the labels

Let `X` be a compact Hausdorff label space whose labels `f n` are isolated, and let `F` be the
closed set of the remaining points. In the labelled resolution `EfimovResolution.Space G f`
we keep only the points whose free coordinate lies in `F`. This subspace is closed, each of its
fibres over a countable ordinal is a copy of `F`, and it is completely normal when `X` is and the
labels accumulate at every point of `F`: the proof of `EfimovResolution.completelyNormal` goes
through with the density of the labels near `F` in place of the density of all their tails.

This file was written by Claude Opus (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace OnePoint Order

namespace TopologyByExample.ConnectedEfimov

open EfimovResolution

noncomputable section

/-- A subset of a space is completely normal if its separated subsets have disjoint
neighbourhoods in the space. -/
public theorem completelyNormalSpace_subtype {Y : Type*} [TopologicalSpace Y] {S : Set Y}
    (hsep : ∀ A B : Set Y, A ⊆ S → B ⊆ S → Disjoint (closure A) B → Disjoint A (closure B) →
      SeparatedNhds A B) : CompletelyNormalSpace S where
  completely_normal {A B} hAB hBA := by
    rw [← separatedNhds_iff_disjoint]
    have hcl (T : Set S) : closure T = Subtype.val ⁻¹' closure (Subtype.val '' T) :=
      IsInducing.subtypeVal.closure_eq_preimage_closure_image T
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hsep (Subtype.val '' A) (Subtype.val '' B)
      (fun _ ⟨a, _, ha⟩ ↦ ha ▸ a.property) (fun _ ⟨a, _, ha⟩ ↦ ha ▸ a.property)
      (disjoint_left.2 fun x hx ⟨b, hb, hbx⟩ ↦ disjoint_left.1 hAB
        (by rw [hcl]; exact (hbx ▸ hx : b.val ∈ _)) hb)
      (disjoint_left.2 fun x ⟨a, ha, hax⟩ hx ↦ disjoint_left.1 hBA ha
        (by rw [hcl]; exact (hax ▸ hx : a.val ∈ _)))
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtypeVal,
      hV.preimage continuous_subtypeVal, fun a ha ↦ hAU ⟨a, ha, rfl⟩,
      fun b hb ↦ hBV ⟨b, hb, rfl⟩, hUV.preimage _⟩

/-- Non-limit countable ordinals are isolated in the compact ordinal. -/
public theorem isOpen_singleton_of_not_isSuccLimit {b : OmegaOne} (hb : ¬ IsSuccLimit b) :
    IsOpen ({(b : Height)} : Set Height) := by
  have h : IsOpen ({b} : Set OmegaOne) := by
    rcases not_isSuccLimit_iff.1 hb with hmin | hpre
    · have : ({b} : Set OmegaOne) = Iic b := by
        ext x
        simp only [mem_singleton_iff, mem_Iic]
        exact ⟨fun hx ↦ hx ▸ le_rfl, fun hx ↦ le_antisymm hx (hmin hx)⟩
      rw [this]
      exact OmegaOne.isOpen_Iic b
    · simp only [IsSuccPrelimit, not_forall, not_not] at hpre
      obtain ⟨a, ha⟩ := hpre
      have : ({b} : Set OmegaOne) = Ioi a ∩ Iic b := by
        ext x
        simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic]
        refine ⟨fun hx ↦ by subst hx; exact ⟨ha.lt, le_rfl⟩, fun ⟨h1, h2⟩ ↦ ?_⟩
        rcases h2.lt_or_eq with h2 | h2
        · exact (ha.2 h1 h2).elim
        · exact h2
      rw [this]
      exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic b)
  rw [← image_singleton]
  exact OnePoint.isOpenEmbedding_coe.isOpenMap _ h

variable (G : Scheme) {X : Type} [TopologicalSpace X] (f : ℕ ↪ X) (F : Set X)

/-- The points of the resolution whose free coordinate lies in `F`. -/
@[expose] public def RSet : Set (Space G f) :=
  {p | ∀ b, height G f p = OnePoint.some b → coord G f b p ∈ F}

/-- The restricted resolution. -/
public abbrev R : Type := RSet G f F

/-- The restricted resolution is closed when the labels are isolated and form the complement
of `F`. -/
public theorem isClosed_RSet (hiso : ∀ n, IsOpen ({f n} : Set X))
    (hcov : ∀ x, x ∈ F ∨ ∃ n, x = f n) (hout : ∀ n, f n ∉ F) : IsClosed (RSet G f F) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro p hp
  simp only [RSet, mem_compl_iff, mem_ofPred_eq, not_forall] at hp
  obtain ⟨b, hb, hc⟩ := hp
  obtain ⟨k, hk⟩ := (hcov (coord G f b p)).resolve_left hc
  let S : Finset ℕ := (Finset.range ((k + 1) ^ 2)).filter (fun n ↦ label n = k)
  refine ⟨(initial G f b ∩ coord G f b ⁻¹' {f k}) \ (⋃ n ∈ S, band G f b n), ?_, ?_, ?_⟩
  · rintro q ⟨⟨hqi, hqc⟩, hqb⟩ hqR
    rw [initial_eq] at hqi
    rcases hqi with hq | hq
    · exact hout k ((mem_singleton_iff.1 hqc) ▸ hqR b hq)
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hq
      have hnk : label n = k :=
        f.injective (((q.property b).2 n hn).symm.trans (mem_singleton_iff.1 hqc))
      exact hqb (mem_iUnion₂.2 ⟨n, Finset.mem_filter.2
        ⟨Finset.mem_range.2 (hnk ▸ label_bound n), hnk⟩, hn⟩)
  · exact ((initial_clopen G f b).isOpen.inter ((hiso k).preimage (coord_cont G f b))).sdiff
      (isClosed_biUnion_finset fun n _ ↦ (band_clopen G f b n).isClosed)
  · refine ⟨⟨show height G f p ∈ cut b from hb.symm ▸ cut_mem.mpr le_rfl, hk⟩, fun h ↦ ?_⟩
    obtain ⟨n, -, hn⟩ := mem_iUnion₂.1 h
    exact G.out b n ((show height G f p = OnePoint.some b from hb) ▸
      (show height G f p ∈ G.block b n from hn))

omit [TopologicalSpace X] in
/-- Points at the same countable height with the same free coordinate coincide. -/
public theorem eq_of_height_coord {b : OmegaOne} {p q : Space G f}
    (hp : height G f p = OnePoint.some b) (hq : height G f q = OnePoint.some b)
    (he : coord G f b p = coord G f b q) : p = q := by
  refine same_point G f (hp.trans hq.symm) fun a ha ↦ ?_
  rw [OnePoint.coe_injective (ha.symm.trans hp)]
  exact he

omit [TopologicalSpace X] in
/-- Points at infinity coincide. -/
public theorem eq_of_height_infty {p q : Space G f} (hp : height G f p = ∞)
    (hq : height G f q = ∞) : p = q :=
  same_point G f (hp.trans hq.symm) fun b hb ↦ (OnePoint.coe_ne_infty b (hb.symm.trans hp)).elim

/-- A point of the resolution at height `b`. -/
@[expose] public def base (b : OmegaOne) : Space G f :=
  Classical.choose (height_surj G f (OnePoint.some b))

omit [TopologicalSpace X] in
public theorem sect_mem_graph (b : OmegaOne) (x : X) :
    (OnePoint.some b, update (base G f b).val.2 b x) ∈ graph G f := by
  intro c
  by_cases hc : c = b
  · subst hc
    exact ⟨fun h ↦ (h (cut_mem.mpr le_rfl)).elim, fun n hn ↦ (G.out c n hn).elim⟩
  · have hp := (base G f b).property c
    have hh : (base G f b).val.1 = OnePoint.some b :=
      Classical.choose_spec (height_surj G f (OnePoint.some b))
    rw [hh] at hp
    simp only [update_of_ne hc]
    exact hp

/-- The point at height `b` with free coordinate `x`. -/
@[expose] public def sect (b : OmegaOne) (x : X) : Space G f :=
  ⟨(OnePoint.some b, update (base G f b).val.2 b x), sect_mem_graph G f b x⟩

variable {G f}

omit [TopologicalSpace X] in
public theorem height_sect (b : OmegaOne) (x : X) : height G f (sect G f b x) = OnePoint.some b :=
  rfl

omit [TopologicalSpace X] in
public theorem coord_sect (b : OmegaOne) (x : X) : coord G f b (sect G f b x) = x := by
  simp only [coord, sect, update_self]

public theorem continuous_sect (b : OmegaOne) : Continuous (sect G f b) := by
  refine Continuous.subtype_mk (continuous_const.prodMk ?_) _
  exact continuous_const.update b continuous_id

omit [TopologicalSpace X] in
public theorem eq_sect {b : OmegaOne} {p : Space G f} (hp : height G f p = OnePoint.some b) :
    p = sect G f b (coord G f b p) :=
  eq_of_height_coord G f hp (height_sect b _) (coord_sect b _).symm

omit [TopologicalSpace X] in
public theorem sect_mem {b : OmegaOne} {x : X} (hx : x ∈ F) : sect G f b x ∈ RSet G f F := by
  intro c hc
  rw [height_sect] at hc
  rw [← OnePoint.coe_injective hc, coord_sect]
  exact hx

variable (G f) in
/-- The fibre of the restricted resolution over a countable ordinal. -/
@[expose] public def rfib (b : OmegaOne) : Set (R G f F) :=
  {p | height G f p.val = OnePoint.some b}

/-- The fibres of the restricted resolution are copies of `F`. -/
public theorem isPreconnected_rfib (hF : IsPreconnected F) (b : OmegaOne) :
    IsPreconnected (rfib G f F b) := by
  have : PreconnectedSpace F := isPreconnected_iff_preconnectedSpace.1 hF
  have heq : rfib G f F b =
      range (fun x : F ↦ (⟨sect G f b x.val, sect_mem F x.property⟩ : R G f F)) := by
    ext p
    refine ⟨fun hp ↦ ⟨⟨coord G f b p.val, p.property b hp⟩, Subtype.ext (eq_sect hp).symm⟩, ?_⟩
    rintro ⟨x, rfl⟩
    exact height_sect b x.val
  rw [heq, ← image_univ]
  exact isPreconnected_univ.image _
    (((continuous_sect b).comp continuous_subtypeVal).subtype_mk _).continuousOn

variable (G f)

section Normal

variable [CompactSpace X] [T2Space X]

private theorem club_fibres' (hden : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∀ k : ℕ, ∃ n ≥ k, f n ∈ U)
    {A : Set (Space G f)} (ha : ¬ ∃ b, A ⊆ initial G f b) (ht : ∀ p ∈ A, height G f p ≠ ∞) :
    ∃ C : Set OmegaOne, IsClub C ∧ ∀ b ∈ C, fibre G f b ∩ RSet G f F ⊆ closure A := by
  let D := OnePoint.some ⁻¹' (height G f '' A)
  have hD : ¬ BddAbove D := by
    rintro ⟨b, hb⟩
    refine ha ⟨b, fun p hp ↦ ?_⟩
    cases he : height G f p with
    | none => exact (ht p hp he).elim
    | some a =>
      have h : a ≤ b := hb (show a ∈ D from ⟨p, hp, he⟩)
      exact show height G f p ∈ cut b from he.symm ▸ cut_mem.mpr h
  obtain ⟨C, hC, hc⟩ := G.guesses D hD
  refine ⟨C, hC, fun b hb p ⟨hp, hpR⟩ ↦ mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨V, hv, hpv, s, hs⟩ := near_fibre G f hp ho hu
  obtain ⟨l, hl⟩ := s.exists_nat_subset_range
  obtain ⟨k, hk⟩ := hc b hb
  obtain ⟨m, hkm, hm⟩ := hden _ (hpR b hp) V (hv.mem_nhds hpv) (max k l)
  obtain ⟨n, hn, he, a, ⟨q, hq, hqa⟩, han⟩ := hk m (le_max_left _ _ |>.trans hkm)
  have hout : n ∉ s := fun h ↦
    (le_max_right _ _ |>.trans (hkm.trans hn)).not_gt (Finset.mem_range.mp (hl h))
  have hqn : q ∈ band G f b n := show height G f q ∈ G.block b n from hqa.symm ▸ han
  exact ⟨q, hs n hout (he.symm ▸ hm) hqn, hq⟩

omit [CompactSpace X] [T2Space X] in
private theorem avoids_club' {A B : Set (Space G f)} (hA : A ⊆ RSet G f F)
    (h : Disjoint (closure B) A) (ht : ∀ p ∈ A, height G f p ≠ ∞)
    {C : Set OmegaOne} (hc : IsClub C) (hb : ∀ b ∈ C, fibre G f b ∩ RSet G f F ⊆ closure B) :
    A ⊆ ⋃ b : C, height G f ⁻¹' gap b := by
  intro p hp
  cases he : height G f p with
  | none => exact (ht p hp he).elim
  | some t =>
    obtain ⟨b, hgap⟩ := gap_cover hc (show t ∉ C from fun h' ↦
      disjoint_left.mp h (hb _ h' ⟨he, hA hp⟩) hp)
    exact mem_iUnion.mpr ⟨b, show height G f p ∈ gap b from he.symm ▸ hgap⟩

variable [CompletelyNormalSpace X]

private theorem separated_RSet (hden : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∀ k : ℕ, ∃ n ≥ k, f n ∈ U)
    (A B : Set (Space G f)) (hAR : A ⊆ RSet G f F) (hBR : B ⊆ RSet G f F)
    (hab : Disjoint (closure A) B) (hba : Disjoint A (closure B)) : SeparatedNhds A B := by
  by_cases ha : ∃ b, A ⊆ initial G f b
  · obtain ⟨b, h⟩ := ha
    exact separate_bounded G f hab hba.symm b h
  by_cases hb : ∃ b, B ⊆ initial G f b
  · obtain ⟨b, h⟩ := hb
    exact (separate_bounded G f hba.symm hab b h).symm
  have hta : ∀ p ∈ A, height G f p ≠ ∞ :=
    fun p hp he ↦ disjoint_left.mp hba hp (avoids_top G f hb p he)
  have htb : ∀ p ∈ B, height G f p ≠ ∞ :=
    fun p hp he ↦ disjoint_left.mp hab (avoids_top G f ha p he) hp
  obtain ⟨C, hC, hca⟩ := club_fibres' G f F hden ha hta
  obtain ⟨D, hD, hdb⟩ := club_fibres' G f F hden hb htb
  have hc := hC.inter cof_ne hD
  have hA := avoids_club' G f F hAR hba.symm hta hc fun b h ↦ hdb b h.2
  have hB := avoids_club' G f F hBR hab htb hc fun b h ↦ hca b h.1
  have hsep : ∀ b : ↥(C ∩ D), SeparatedNhds (A ∩ height G f ⁻¹' gap b)
      (B ∩ height G f ⁻¹' gap b) := by
    intro b
    have hs : height G f ⁻¹' gap b ⊆ initial G f b.val :=
      preimage_mono (interior_subset.trans sdiff_subset)
    exact (separate_initial G f hab hba.symm b.val).mono
      (inter_subset_inter_right _ hs) (inter_subset_inter_right _ hs)
  exact (separate_pieces A B _ (fun b ↦ isOpen_interior.preimage (height_cont G f))
    (fun ha hb ↦ gap_unique ha hb) hsep).mono (subset_inter subset_rfl hA)
      (subset_inter subset_rfl hB)

/-- The restricted resolution is completely normal. -/
public theorem completelyNormal_R (hden : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∀ k : ℕ, ∃ n ≥ k, f n ∈ U) :
    CompletelyNormalSpace (R G f F) :=
  completelyNormalSpace_subtype (separated_RSet G f F hden)

end Normal

/-- The restricted resolution has no nontrivial convergent sequence. -/
public theorem sequentiallyDiscrete_R [T1Space X] (hx : ¬ HasNontrivialConvergentSequence X) :
    SequentiallyDiscreteSpace (R G f F) := by
  have := CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    (no_seq G f hx)
  refine ⟨fun u x hu ↦ ?_⟩
  filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    ((continuous_subtypeVal.tendsto x).comp hu)] with k hk
  exact Subtype.ext hk

end

end TopologyByExample.ConnectedEfimov
