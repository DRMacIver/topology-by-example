/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Splits
public import TopologyByExample.OpenProblems.Resolved.Tails
import Mathlib.Tactic

/-!
# Partitions of spaces with long products attached

If partitions of the base can be chosen compatible with clopen splittings of the pieces, then
partitions of the whole space split along a map of such spaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Tails

open ClosedUnions TopologyByExample.OpenProblems.Resolved.Splits

variable {T K ι : Type} {D : ι → Type} {g : ∀ i, D i → K} [TopologicalSpace K]
  [∀ i, TopologicalSpace (D i)]

theorem isOpen_image_pt {i : ι} {Z : Set (Rank T × D i)} (hZ : IsOpen Z) :
    IsOpen ((fun p : Rank T × D i ↦ pt g p.1 i p.2) '' Z) := by
  refine isOpen_iff_mem_nhds.2 ?_
  rintro _ ⟨⟨a, d⟩, hp, rfl⟩
  exact mem_nhds_pt (Filter.mem_of_superset (hZ.mem_nhds hp) fun q hq ↦ mem_image_of_mem _ hq)

theorem isClosedEmbedding_base [T2Space K] [CompactSpace K] [∀ i, CompactSpace (D i)]
    [∀ i, T2Space (D i)] : IsClosedEmbedding (base (T := T) g) :=
  have := t2Space (T := T) (g := g)
  continuous_base.isClosedEmbedding base_injective

theorem isClosedEmbedding_pt [T2Space K] [∀ i, CompactSpace (D i)]
    [∀ i, T2Space (D i)] (hg : ∀ i, Continuous (g i)) (b : Rank T) (i : ι) :
    IsClosedEmbedding fun p : Iic b × D i ↦ pt g p.1.val i p.2 := by
  have := t2Space (T := T) (g := g)
  have : CompactSpace (Iic b) := isCompact_iff_compactSpace.1 (Rank.isCompact_Iic b)
  refine Continuous.isClosedEmbedding ((continuous_pt hg i).comp
    (f := fun p : Iic b × D i ↦ (p.1.val, p.2)) (by fun_prop)) fun p q h ↦ ?_
  obtain ⟨h1, h2⟩ := pt_injective' h
  exact Prod.ext (Subtype.ext h1) h2

theorem isClopen_image_pt [T2Space K] [∀ i, CompactSpace (D i)]
    [∀ i, T2Space (D i)] (hg : ∀ i, Continuous (g i)) {b : Rank T} {i : ι} {Z : Set (Iic b × D i)}
    (hZ : IsClopen Z) : IsClopen ((fun p : Iic b × D i ↦ pt g p.1.val i p.2) '' Z) := by
  refine ⟨(isClosedEmbedding_pt hg b i).isClosedMap _ hZ.1, ?_⟩
  have h := isOpen_image_pt (g := g) (((Rank.isOpen_Iic b).isOpenMap_subtypeVal.prodMap
    IsOpenMap.id) _ hZ.2)
  rw [← image_comp] at h
  exact h

/-- A closed set disjoint from the base is contained in a box. -/
theorem exists_subset_box [CompactSpace K] [∀ i, CompactSpace (D i)] [∀ i, T2Space (D i)]
    {Z : Set (Tails T g)} (hZ : IsClosed Z) (h : ∀ k, base g k ∉ Z) : ∃ b Φ, Z ⊆ box g b Φ := by
  classical
  choose U hU b Φ hx using fun k ↦ mem_nhds_base.1 (hZ.isOpen_compl.mem_nhds (h k))
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun k ↦ interior (U k))
    (fun k ↦ isOpen_interior) fun k _ ↦ mem_iUnion.2 ⟨k, mem_interior_iff_mem_nhds.2 (hU k)⟩
  refine ⟨t.sup b, t.biUnion Φ, fun x hxZ ↦ ?_⟩
  obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 (ht (mem_univ (proj x)))
  by_contra hxb
  refine hx k x (interior_subset hxk) (fun h1 ↦ hxb ?_) hxZ
  obtain ⟨a, i, d, ha, hi, rfl⟩ := h1
  exact ⟨a, i, d, ha.trans (Finset.le_sup hk), Finset.mem_biUnion.2 ⟨k, hk, hi⟩, rfl⟩

/-- The set with a given trace on the base and product traces on the pieces. -/
def spread (g : ∀ i, D i → K) (P : Set K) (R : ∀ i, Set (D i)) : Set (Tails T g) :=
  {x | (∃ k ∈ P, x = base g k) ∨ ∃ a i, ∃ d ∈ R i, x = pt g a i d}

omit [TopologicalSpace K] [∀ i, TopologicalSpace (D i)] in
@[simp] theorem base_mem_spread {P : Set K} {R : ∀ i, Set (D i)} {k : K} :
    base g k ∈ spread (T := T) g P R ↔ k ∈ P := by
  refine ⟨?_, fun h ↦ .inl ⟨k, h, rfl⟩⟩
  rintro (⟨k', h, h'⟩ | ⟨a, i, d, -, h⟩)
  · rwa [base_injective h']
  · exact (base_ne_pt h).elim

omit [TopologicalSpace K] [∀ i, TopologicalSpace (D i)] in
@[simp] theorem pt_mem_spread {P : Set K} {R : ∀ i, Set (D i)} {a : Rank T} {i : ι} {d : D i} :
    pt g a i d ∈ spread g P R ↔ d ∈ R i := by
  refine ⟨?_, fun h ↦ .inr ⟨a, i, d, h, rfl⟩⟩
  rintro (⟨k', h, h'⟩ | ⟨a', i', d', h', h⟩)
  · exact (base_ne_pt h'.symm).elim
  · obtain ⟨-, h2⟩ := pt_injective h
    obtain ⟨rfl, h3⟩ := Sigma.mk.inj_iff.1 h2
    exact eq_of_heq h3 ▸ h'

theorem isClosed_spread [∀ i, CompactSpace (D i)] [∀ i, T2Space (D i)] {P : Set K}
    {R : ∀ i, Set (D i)} (hg : ∀ i, Continuous (g i)) (hP : IsClosed P)
    (hR : ∀ i, IsClosed (R i)) (h : ∀ i, ∀ d ∈ R i, g i d ∈ P) :
    IsClosed (spread (T := T) g P R) := by
  rw [← isOpen_compl_iff, isOpen_iff hg]
  refine ⟨fun i ↦ ?_, fun k hk ↦ ⟨Pᶜ, hP.isOpen_compl.mem_nhds fun h1 ↦
    hk (base_mem_spread.2 h1), ⊥, ∅, fun x hx _ hx' ↦ ?_⟩⟩
  · simp only [mem_compl_iff, pt_mem_spread]
    exact ((hR i).preimage continuous_snd).isOpen_compl
  · rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
    · exact hx (base_mem_spread.1 hx')
    · exact hx (h i d (pt_mem_spread.1 hx'))

section Main

variable {N C : ι → Type} [∀ i, TopologicalSpace (N i)] [∀ i, TopologicalSpace (C i)]
  [∀ i, CompactSpace (N i)] [∀ i, T2Space (N i)] [∀ i, TotallyDisconnectedSpace (N i)]
  [∀ i, CompactSpace (C i)] [∀ i, T2Space (C i)] {ν : ∀ i, N i → K}
  {G₀ : Type} {N₀ C₀ : ι → Type} [TopologicalSpace G₀] [∀ i, TopologicalSpace (N₀ i)]
  [∀ i, TopologicalSpace (C₀ i)] [∀ i, CompactSpace (N₀ i)] [∀ i, T2Space (N₀ i)]
  [∀ i, CompactSpace (C₀ i)] [∀ i, T2Space (C₀ i)] {ν₀ : ∀ i, N₀ i → G₀}

/-- Partitions split along a map of spaces with long products attached. -/
theorem splitCut_map [CompactSpace K] [T2Space K] [T2Space G₀] (hν : ∀ i, Continuous (ν i))
    (hν₀ : ∀ i, Continuous (ν₀ i)) (hC : ∀ i, Cut 2 (univ : Set (C i))) {h : G₀ → K}
    {n : ∀ i, N₀ i → N i} (hn : ∀ i, Continuous (n i)) {γ : ∀ i, C₀ i → C i} (hγ : ∀ i, Fine (γ i))
    (hm : ∀ i (d : N₀ i × C₀ i), h (ν₀ i d.1) = ν i (Prod.map (n i) (γ i) d).1)
    (H : ∀ A B : Set K, IsClosed A → IsClosed B → Disjoint A B → ∃ P Q : Set K, IsClosed P ∧
      IsClosed Q ∧ P ∪ Q = univ ∧ Disjoint P B ∧ Disjoint Q A ∧ Cut 1 (P ∩ Q) ∧
      ∃ (R : Set G₀) (E : ∀ i, Set (N i)), IsClopen R ∧ MapsTo h R P ∧ MapsTo h Rᶜ Q ∧
        ∀ i, IsClopen (E i) ∧ MapsTo (ν i) (E i) P ∧ MapsTo (ν i) (E i)ᶜ Q ∧
          ∀ x, n i x ∈ E i ↔ ν₀ i x ∈ R) :
    SplitCut (map (T := T) (g := fun i (d : N₀ i × C₀ i) ↦ ν₀ i d.1)
      (g' := fun i (d : N i × C i) ↦ ν i d.1) h id (fun i ↦ Prod.map (n i) (γ i)) hm) := by
  intro A B hA hB hAB
  have hg : ∀ i, Continuous fun d : N i × C i ↦ ν i d.1 := fun i ↦ (hν i).comp continuous_fst
  have hg₀ : ∀ i, Continuous fun d : N₀ i × C₀ i ↦ ν₀ i d.1 := fun i ↦
    (hν₀ i).comp continuous_fst
  obtain ⟨P, Q, hP, hQ, hPQ, hPB, hQA, hZ, R, E, hR, hRP, hRQ, hE⟩ := H _ _
    (hA.preimage continuous_base) (hB.preimage continuous_base) (hAB.preimage _)
  -- outside a box, the points of `A` and `B` lie on the prescribed sides
  let SP := spread (T := T) (fun i (d : N i × C i) ↦ ν i d.1) P fun i ↦ {d | d.1 ∈ E i}
  let SQ := spread (T := T) (fun i (d : N i × C i) ↦ ν i d.1) Q fun i ↦ {d | d.1 ∉ E i}
  have hSP : IsClosed SP := isClosed_spread hg hP
    (fun i ↦ (hE i).1.1.preimage continuous_fst) fun i d hd ↦ (hE i).2.1 hd
  have hSQ : IsClosed SQ := isClosed_spread hg hQ
    (fun i ↦ (hE i).1.compl.1.preimage continuous_fst) fun i d hd ↦ (hE i).2.2.1 hd
  have hSPQ : SP ∪ SQ = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
    · exact (hPQ.ge (mem_univ k)).imp base_mem_spread.2 base_mem_spread.2
    · exact (em (d.1 ∈ E i)).imp (pt_mem_spread (R := fun i ↦ {d : N i × C i | d.1 ∈ E i})).2
        (pt_mem_spread (R := fun i ↦ {d : N i × C i | d.1 ∉ E i})).2
  obtain ⟨b, Φ, hb⟩ := exists_subset_box (((hSP.inter hB).union (hSQ.inter hA))) (by
    rintro k (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact hPB.le_bot ⟨base_mem_spread.1 h1, h2⟩
    · exact hQA.le_bot ⟨base_mem_spread.1 h1, h2⟩)
  have : CompactSpace (Iic b) := isCompact_iff_compactSpace.1 (Rank.isCompact_Iic b)
  -- the partitions of the pieces in the box
  have hj (i) := isClosedEmbedding_pt (T := T) hg b i
  let r (i) : (Iic b × N i) × C i → Iic b × (N i × C i) := fun p ↦ (p.1.1, (p.1.2, p.2))
  have hr (i) : IsClosedEmbedding (r i) := Continuous.isClosedEmbedding (by fun_prop) fun p q h ↦ by
    simp only [r, Prod.mk.injEq] at h
    exact Prod.ext (Prod.ext h.1 h.2.1) h.2.2
  have hjr (i) := (hj i).comp (hr i)
  have key (i) := splitCut_prod (D := Iic b × N i) (C := C i) (hC i)
    (m := Prod.map (id : Iic b → Iic b) (n i)) (continuous_id.prodMap (hn i)) (hγ i) _ _
    (hA.preimage (hjr i).continuous) (hB.preimage (hjr i).continuous) (hAB.preimage _)
  choose P' Q' hP' hQ' hPQ' hPB' hQA' hZ' R' hR' hRP' hRQ' using key
  let f (i) := fun p : (Iic b × N i) × C i ↦
    pt (fun i (d : N i × C i) ↦ ν i d.1) p.1.1.val i (p.1.2, p.2)
  have hf (i) : IsClosedEmbedding (f i) := hjr i
  have hfbox (i) (hi : i ∈ Φ) (p) : f i p ∈ box _ b Φ := pt_mem_box.2 ⟨p.1.1.property, hi⟩
  have hbox := isClopen_box (T := T) (g := fun i (d : N i × C i) ↦ ν i d.1) b Φ
  have hcl {S : Set (Tails T fun i (d : N i × C i) ↦ ν i d.1)}
      {S' : ∀ i, Set ((Iic b × N i) × C i)} (hS : IsClosed S) (hS' : ∀ i, IsClosed (S' i)) :
      IsClosed ((S ∩ (box _ b Φ)ᶜ) ∪ ⋃ i ∈ Φ, f i '' S' i) :=
    (hS.inter hbox.compl.1).union
      (Φ.finite_toSet.isClosed_biUnion fun i _ ↦ (hf i).isClosedMap _ (hS' i))
  have hmem {S : Set (Tails T fun i (d : N i × C i) ↦ ν i d.1)}
      {S' : ∀ i, Set ((Iic b × N i) × C i)} (i) (hi : i ∈ Φ) (p) :
      f i p ∈ (S ∩ (box _ b Φ)ᶜ) ∪ ⋃ i ∈ Φ, f i '' S' i ↔ p ∈ S' i := by
    refine ⟨?_, fun h ↦ .inr (mem_iUnion₂.2 ⟨i, hi, mem_image_of_mem _ h⟩)⟩
    rintro (⟨-, h⟩ | h)
    · exact (h (hfbox i hi p)).elim
    · obtain ⟨j, hj, q, hq, h1⟩ := mem_iUnion₂.1 h
      obtain ⟨h2, h3⟩ := pt_injective h1
      obtain ⟨rfl, h4⟩ := Sigma.mk.inj_iff.1 h3
      rwa [← (hf j).injective h1]
  have hout {S : Set (Tails T fun i (d : N i × C i) ↦ ν i d.1)}
      {S' : ∀ i, Set ((Iic b × N i) × C i)} {x} (hx : x ∉ box _ b Φ) :
      x ∈ (S ∩ (box _ b Φ)ᶜ) ∪ ⋃ i ∈ Φ, f i '' S' i ↔ x ∈ S := by
    refine ⟨?_, fun h ↦ .inl ⟨h, hx⟩⟩
    rintro (⟨h, -⟩ | h)
    · exact h
    · obtain ⟨j, hj, q, hq, rfl⟩ := mem_iUnion₂.1 h
      exact (hx (hfbox j hj q)).elim
  have hin {x} (hx : x ∈ box (fun i (d : N i × C i) ↦ ν i d.1) b Φ) :
      ∃ i ∈ Φ, ∃ p, x = f i p := by
    obtain ⟨a, i, d, ha, hi, rfl⟩ := hx
    exact ⟨i, hi, ((⟨a, ha⟩, d.1), d.2), rfl⟩
  refine ⟨_, _, hcl hSP hP', hcl hSQ hQ', ?_, ?_, ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ box (fun i (d : N i × C i) ↦ ν i d.1) b Φ
    · obtain ⟨i, hi, p, rfl⟩ := hin hx
      exact ((hPQ' i).ge (mem_univ p)).imp (hmem i hi p).2 (hmem i hi p).2
    · exact (hSPQ.ge (mem_univ x)).imp (hout hx).2 (hout hx).2
  · refine Set.disjoint_left.2 fun x hx hxB ↦ ?_
    by_cases hxb : x ∈ box (fun i (d : N i × C i) ↦ ν i d.1) b Φ
    · obtain ⟨i, hi, p, rfl⟩ := hin hxb
      exact (hPB' i).le_bot ⟨(hmem i hi p).1 hx, hxB⟩
    · exact hxb (hb (.inl ⟨(hout hxb).1 hx, hxB⟩))
  · refine Set.disjoint_left.2 fun x hx hxA ↦ ?_
    by_cases hxb : x ∈ box (fun i (d : N i × C i) ↦ ν i d.1) b Φ
    · obtain ⟨i, hi, p, rfl⟩ := hin hxb
      exact (hQA' i).le_bot ⟨(hmem i hi p).1 hx, hxA⟩
    · exact hxb (hb (.inr ⟨(hout hxb).1 hx, hxA⟩))
  · refine Cut.mono (S := base _ '' (P ∩ Q) ∪ ⋃ i ∈ Φ, f i '' (P' i ∩ Q' i)) ?_ ?_
    · refine Cut.union_one (cut_image isClosedEmbedding_base hZ)
        (cut_one_biUnion_finset Φ (fun i _ ↦ (hf i).isClosedMap _ ((hP' i).inter (hQ' i)))
          fun i _ ↦ cut_image (hf i) (hZ' i))
        (isClosedEmbedding_base.isClosedMap _ (hP.inter hQ)) ?_
      exact Φ.finite_toSet.isClosed_biUnion fun i _ ↦
        (hf i).isClosedMap _ ((hP' i).inter (hQ' i))
    · rintro x ⟨hx1, hx2⟩
      by_cases hxb : x ∈ box (fun i (d : N i × C i) ↦ ν i d.1) b Φ
      · obtain ⟨i, hi, p, rfl⟩ := hin hxb
        exact .inr (mem_iUnion₂.2 ⟨i, hi, p, ⟨(hmem i hi p).1 hx1, (hmem i hi p).1 hx2⟩, rfl⟩)
      · have h1 := (hout hxb).1 hx1
        have h2 := (hout hxb).1 hx2
        rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
        · exact .inl ⟨k, ⟨base_mem_spread.1 h1, base_mem_spread.1 h2⟩, rfl⟩
        · exact ((pt_mem_spread (R := fun i ↦ {d : N i × C i | d.1 ∉ E i})).1 h2
            ((pt_mem_spread (R := fun i ↦ {d : N i × C i | d.1 ∈ E i})).1 h1)).elim
  · let Z (i) : Set (Iic b × (N₀ i × C₀ i)) := {p | ((p.1, p.2.1), p.2.2) ∈ R' i}
    have hZc (i) : IsClopen (Z i) := (hR' i).preimage (by fun_prop)
    let W : Set (Tails T fun i (d : N₀ i × C₀ i) ↦ ν₀ i d.1) :=
      (proj ⁻¹' R ∩ (box _ b Φ)ᶜ) ∪ ⋃ i ∈ Φ, (fun p : Iic b × (N₀ i × C₀ i) ↦
        pt (fun i (d : N₀ i × C₀ i) ↦ ν₀ i d.1) p.1.val i p.2) '' Z i
    have hW1 (k) : base _ k ∈ W ↔ k ∈ R := by
      refine ⟨?_, fun h ↦ .inl ⟨h, base_notMem_box⟩⟩
      rintro (⟨h, -⟩ | h)
      · exact h
      · obtain ⟨i, -, p, -, h⟩ := mem_iUnion₂.1 h
        exact (base_ne_pt h.symm).elim
    have hW2 {a : Rank T} {i : ι} (h : ¬(a ≤ b ∧ i ∈ Φ)) (d) : pt _ a i d ∈ W ↔ ν₀ i d.1 ∈ R := by
      refine ⟨?_, fun h1 ↦ .inl ⟨h1, fun h2 ↦ h (pt_mem_box.1 h2)⟩⟩
      rintro (⟨h1, -⟩ | h1)
      · exact h1
      · obtain ⟨j, hj, p, -, h2⟩ := mem_iUnion₂.1 h1
        obtain ⟨h3, h4⟩ := pt_injective h2
        obtain ⟨rfl, -⟩ := Sigma.mk.inj_iff.1 h4
        exact (h ⟨h3 ▸ p.1.property, hj⟩).elim
    have hW3 {a : Rank T} {i : ι} (ha : a ≤ b) (hi : i ∈ Φ) (d) :
        pt _ a i d ∈ W ↔ ((⟨a, ha⟩, d.1), d.2) ∈ R' i := by
      refine ⟨?_, fun h1 ↦ .inr (mem_iUnion₂.2 ⟨i, hi, (⟨a, ha⟩, d), h1, rfl⟩)⟩
      rintro (⟨-, h1⟩ | h1)
      · exact (h1 (pt_mem_box.2 ⟨ha, hi⟩)).elim
      · obtain ⟨j, hj, p, hp, h2⟩ := mem_iUnion₂.1 h1
        obtain ⟨h3, h4⟩ := pt_injective h2
        obtain ⟨rfl, h5⟩ := Sigma.mk.inj_iff.1 h4
        obtain rfl := eq_of_heq h5
        have h6 : p.1 = ⟨a, ha⟩ := Subtype.ext h3
        rwa [← h6]
    refine ⟨W, ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · refine ((hR.preimage continuous_proj).inter (isClopen_box b Φ).compl).union ?_
      exact Φ.finite_toSet.isClopen_biUnion fun i _ ↦ isClopen_image_pt hg₀ (hZc i)
    · rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
      · rw [map_base]
        exact (hout base_notMem_box).2 (base_mem_spread.2 (hRP ((hW1 k).1 hx)))
      · rw [map_pt]
        by_cases h1 : a ≤ b ∧ i ∈ Φ
        · exact (hmem i h1.2 ((⟨a, h1.1⟩, n i d.1), γ i d.2)).2 (hRP' i ((hW3 h1.1 h1.2 d).1 hx))
        · refine (hout fun h2 ↦ h1 (pt_mem_box.1 h2)).2 (pt_mem_spread.2 ?_)
          exact ((hE i).2.2.2 _).2 ((hW2 h1 d).1 hx)
    · rcases cases x with ⟨k, rfl⟩ | ⟨a, i, d, rfl⟩
      · rw [map_base]
        exact (hout base_notMem_box).2 (base_mem_spread.2 (hRQ fun h ↦ hx ((hW1 k).2 h)))
      · rw [map_pt]
        by_cases h1 : a ≤ b ∧ i ∈ Φ
        · exact (hmem i h1.2 ((⟨a, h1.1⟩, n i d.1), γ i d.2)).2
            (hRQ' i fun h ↦ hx ((hW3 h1.1 h1.2 d).2 h))
        · refine (hout fun h2 ↦ h1 (pt_mem_box.1 h2)).2 (pt_mem_spread.2 ?_)
          exact fun h ↦ hx ((hW2 h1 d).2 (((hE i).2.2.2 _).1 h))

end Main

end TopologyByExample.OpenProblems.Resolved.Tails
