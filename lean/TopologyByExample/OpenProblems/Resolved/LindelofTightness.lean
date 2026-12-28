/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import Mathlib.Data.Set.FiniteExhaustion

/-!
# Compact spaces separated by a Lindelöf family of functions, under the proper forcing axiom

Let `K` be a compact Hausdorff space and let `L` be a Lindelöf space of continuous real functions
on `K`, with the topology of pointwise convergence, which separates the points of `K`. Under the
proper forcing axiom `K` has countable tightness. This is a theorem of A. V. Arhangel'skii.

Suppose that a set `A` has a point `z` in its closure which is not in the closure of a countable
subset of `A`. Let `T` be the union of the closures of the countable subsets of `A`. Call a subset
of `T` countably closed if it contains the closures of its countable subsets, and take a maximal
family of countably closed sets with the finite intersection property that contains each set on
which one given member of `L` has the same value as at `z`. The forcing argument of Dow and Juhász
gives a sequence `x η`, `η < ω₁`, and functions `l δ` in `L` such that `l δ` takes the value
`l δ z` at `x ζ` for `ζ ≥ δ` and is far from this value at `x η` for `η < δ`. A complete
accumulation point of the functions `l δ` in `L` cannot be continuous at a complete accumulation
point of the points `x η`.

## References

* A. V. Arhangel'skii, *Topological function spaces*, Kluwer (1992), Chapter IV.
* A. Dow and I. Juhász, *Spaces of countable free set number and PFA*, Proc. Amer. Math. Soc. 151
  (2023), 2253–2260.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Cardinal
open TopologyByExample.CompactHausdorff

public section

namespace TopologyByExample.OpenProblems.Resolved.LindelofTightness

/-- A sequence of length `ω₁` in a Lindelöf space has a point which lies in every closed set
containing a tail of the terms with indices in a given uncountable set. -/
theorem exists_mem_of_tail {ι L : Type} [LinearOrder ι] [TopologicalSpace L] [LindelofSpace L]
    (hb : ∀ s : Set ι, s.Countable → ∃ γ, ∀ i ∈ s, i ≤ γ) {W : Set ι}
    (hW : ∀ γ, ∃ δ ∈ W, γ < δ) (l : ι → L) :
    ∃ y, ∀ C : Set L, IsClosed C → (∃ γ, ∀ δ ∈ W, γ < δ → l δ ∈ C) → y ∈ C := by
  by_contra! h
  choose C hC hγ hy using h
  choose γ hγ using hγ
  obtain ⟨s, hs, hsu⟩ := LindelofSpace.elim_nhds_subcover (fun y ↦ (C y)ᶜ)
    fun y ↦ (hC y).isOpen_compl.mem_nhds (hy y)
  obtain ⟨β, hβ⟩ := hb (γ '' s) (hs.image γ)
  obtain ⟨δ, hδ, hβδ⟩ := hW β
  have hm : l δ ∈ ⋃ y ∈ s, (C y)ᶜ := hsu ▸ mem_univ _
  obtain ⟨y, hys, hn⟩ := mem_iUnion₂.mp hm
  exact hn (hγ y δ hδ ((hβ _ (mem_image_of_mem γ hys)).trans_lt hβδ))

section Family

variable {K : Type} [TopologicalSpace K]

/-- The union of the closures of the countable subsets. -/
private def hull (A : Set K) : Set K := {x | ∃ C ⊆ A, C.Countable ∧ x ∈ closure C}

private theorem subset_hull (A : Set K) : A ⊆ hull A := fun x hx ↦
  ⟨{x}, singleton_subset_iff.mpr hx, countable_singleton x, subset_closure rfl⟩

private theorem closure_subset_hull {A C : Set K} (hC : C ⊆ hull A) (hc : C.Countable) :
    closure C ⊆ hull A := by
  choose! D hD hDc hx using fun x (h : x ∈ C) ↦ hC h
  refine fun x hxC ↦ ⟨⋃ c ∈ C, D c, iUnion₂_subset hD, hc.biUnion hDc, ?_⟩
  refine closure_minimal (fun c hcC ↦ ?_) isClosed_closure hxC
  exact closure_mono (subset_biUnion_of_mem hcC) (hx c hcC)

private theorem hull_hull (A : Set K) : hull (hull A) = hull A :=
  Subset.antisymm (fun _ ⟨_, hC, hc, hx⟩ ↦ closure_subset_hull hC hc hx) (subset_hull _)

private theorem hull_mono {A B : Set K} (h : A ⊆ B) : hull A ⊆ hull B :=
  fun _ ⟨C, hC, hc, hx⟩ ↦ ⟨C, hC.trans h, hc, hx⟩

private theorem hull_subset_closure (A : Set K) : hull A ⊆ closure A :=
  fun _ ⟨_, hC, _, hx⟩ ↦ closure_mono hC hx

private theorem hull_eq_of_isClosed {A : Set K} (h : IsClosed A) : hull A = A :=
  Subset.antisymm ((hull_subset_closure A).trans h.closure_subset) (subset_hull A)

private theorem hull_inter {A B : Set K} (hA : hull A = A) (hB : hull B = B) :
    hull (A ∩ B) = A ∩ B :=
  Subset.antisymm (subset_inter ((hull_mono inter_subset_left).trans hA.subset)
    ((hull_mono inter_subset_right).trans hB.subset)) (subset_hull _)

/-- A point in the closure of every tail of a sequence. -/
private theorem exists_tail [CompactSpace K] (t : ℕ → K) :
    ∃ x, ∀ n, x ∈ closure (t '' Ici n) := by
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_mapClusterPt (f := atTop) (u := t) (by simp)
  refine ⟨x, fun n ↦ ?_⟩
  exact mem_closure_iff_clusterPt.mpr
    (ClusterPt.mono hx (le_principal_iff.mpr (image_mem_map (Ici_mem_atTop n))))

private theorem tail_mem {A : Set K} (hA : hull A = A) {t : ℕ → K} {n : ℕ}
    (ht : ∀ m, n ≤ m → t m ∈ A) {x : K} (hx : x ∈ closure (t '' Ici n)) : x ∈ A := by
  rw [← hA]
  exact ⟨_, by rintro _ ⟨m, hm, rfl⟩; exact ht m hm, (to_countable _).image t, hx⟩

/-- Families of countably closed sets with the finite intersection property. -/
private def Centered (T : Set K) (F : Set (Set K)) : Prop :=
  (∀ A ∈ F, A ⊆ T ∧ hull A = A) ∧ ∀ C ⊆ F, C.Finite → (T ∩ ⋂₀ C).Nonempty

private theorem exists_maximal (T : Set K) {B : Set (Set K)} (hB : Centered T B) :
    ∃ F, Maximal (Centered T) F ∧ B ⊆ F := by
  obtain ⟨F, hBF, hF⟩ := zorn_subset_nonempty {F | Centered T F} (fun c hc hch hn ↦ by
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · rintro A ⟨F, hF, hA⟩
      exact (hc hF).1 A hA
    · intro C hC hf
      obtain ⟨D, hd, hcd⟩ :=
        hch.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn hf hC
      exact (hc hd).2 C hcd hf) B hB
  exact ⟨F, hF, hBF⟩

private theorem mem_of_meets {T : Set K} {F : Set (Set K)} (hF : Maximal (Centered T) F)
    {H : Set K} (hT : H ⊆ T) (hH : hull H = H)
    (hm : ∀ C ⊆ F, C.Finite → (H ∩ ⋂₀ C).Nonempty) : H ∈ F := by
  suffices h : Centered T (insert H F) from hF.2 h (subset_insert _ _) (mem_insert _ _)
  refine ⟨?_, fun C hC hf ↦ ?_⟩
  · rintro A (rfl | hA)
    exacts [⟨hT, hH⟩, hF.1.1 A hA]
  · have hs : C \ {H} ⊆ F := fun a ha ↦ (mem_insert_iff.mp (hC ha.1)).resolve_left ha.2
    obtain ⟨x, hxH, hx⟩ := hm _ hs hf.sdiff
    refine ⟨x, hT hxH, fun A hA ↦ ?_⟩
    by_cases h : A = H
    · exact h ▸ hxH
    · exact hx A ⟨hA, h⟩

/-- Countable sets of samples for the finite subfamilies. -/
private theorem exists_samples {T : Set K} {F : Set (Set K)} (hF : Centered T F)
    (C : Set (Set T)) : ∃ S : Set T, S.Countable ∧
      (C.Finite → (∀ A ∈ C, hull (Subtype.val '' A) ∈ F) →
        ∃ x ∈ T, ∀ A ∈ C, x ∈ closure (Subtype.val '' (A ∩ S))) := by
  by_cases h : C.Finite ∧ ∀ A ∈ C, hull (Subtype.val '' A) ∈ F
  · obtain ⟨x, hxT, hx⟩ := hF.2 ((fun A ↦ hull (Subtype.val '' A)) '' C)
      (by rintro _ ⟨A, hA, rfl⟩; exact h.2 A hA) (h.1.image _)
    choose! D hD hDc hxD using fun A (hA : A ∈ C) ↦ hx _ (mem_image_of_mem _ hA)
    refine ⟨Subtype.val ⁻¹' ⋃ A ∈ C, D A,
      (h.1.countable.biUnion hDc).preimage Subtype.val_injective,
      fun _ _ ↦ ⟨x, hxT, fun A hA ↦ closure_mono (fun y hy ↦ ?_) (hxD A hA)⟩⟩
    obtain ⟨a, ha, rfl⟩ := hD A hA hy
    exact ⟨a, ⟨ha, mem_iUnion₂.mpr ⟨A, hA, hy⟩⟩, rfl⟩
  · exact ⟨∅, countable_empty, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩

/-- Countable subfamilies have a common point in the closures of the samples. -/
private theorem exists_common [CompactSpace K] {T : Set K} (hT : hull T = T) {F : Set (Set K)}
    (pick : Set (Set T) → Set T) (hpc : ∀ C, (pick C).Countable)
    (hp : ∀ C : Set (Set T), C.Finite → (∀ A ∈ C, hull (Subtype.val '' A) ∈ F) →
        ∃ x ∈ T, ∀ A ∈ C, x ∈ closure (Subtype.val '' (A ∩ pick C)))
    (B : Set (Set T)) (hB : ∀ A ∈ B, hull (Subtype.val '' A) ∈ F) (hc : B.Countable) :
    (⋂ A ∈ B, (Subtype.val ⁻¹' hull (Subtype.val '' A) ∩
      Subtype.val ⁻¹' closure (Subtype.val '' (A ∩ samples pick B)) : Set T)).Nonempty := by
  let E := Set.Countable.finiteExhaustion hc
  have hE (n : ℕ) : E n ⊆ B := (subset_iUnion E n).trans E.iUnion_eq.subset
  choose t ht hPt using fun n ↦ hp (E n) (E.finite n) fun A hA ↦ hB A (hE n hA)
  obtain ⟨x, hx⟩ := exists_tail t
  refine ⟨⟨x, tail_mem hT (n := 0) (fun m _ ↦ ht m) (hx 0)⟩, mem_iInter₂.mpr fun A hA ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (E.iUnion_eq.symm ▸ hA : A ∈ ⋃ n, E n)
  have hm (m : ℕ) (hm : n ≤ m) := hPt m A (E.mono hm hn)
  refine ⟨tail_mem (hull_hull _) (fun m h ↦ ⟨_, image_mono inter_subset_left,
    ((hpc (E m)).mono inter_subset_right).image _, hm m h⟩) (hx n), ?_⟩
  refine closure_minimal ?_ isClosed_closure (hx n)
  rintro _ ⟨m, h, rfl⟩
  refine closure_mono (image_mono (inter_subset_inter_right _ fun y hy ↦ ?_)) (hm m h)
  exact mem_iUnion₂.mpr ⟨E m, ⟨E.finite _, hE _⟩, hy⟩

end Family

variable {K L : Type} [TopologicalSpace K] [TopologicalSpace L]

omit [TopologicalSpace L] in
/-- The points at which finitely many functions have the same values as at a point of the closure
of a countably closed set. -/
private theorem exists_agree [CompactSpace K] {T : Set K} (hT : hull T = T) {z : K}
    (hz : z ∈ closure T) (φ : L → K → ℝ) (hφ : ∀ l, Continuous (φ l)) (s : Finset L) :
    ∃ x ∈ T, ∀ l ∈ s, φ l x = φ l z := by
  have h (n : ℕ) : ∃ x ∈ T, ∀ l ∈ s, |φ l x - φ l z| < 1 / (n + 1) := by
    have ho : IsOpen (⋂ l ∈ s, {x | |φ l x - φ l z| < 1 / ((n : ℝ) + 1)}) :=
      isOpen_biInter_finset fun l _ ↦
        isOpen_lt ((hφ l).sub continuous_const).abs continuous_const
    obtain ⟨x, hx, hxT⟩ := mem_closure_iff.mp hz _ ho (by
      simp only [mem_iInter, mem_ofPred_eq, sub_self, abs_zero]
      exact fun _ _ ↦ Nat.one_div_pos_of_nat)
    exact ⟨x, hxT, by simpa using hx⟩
  choose t ht hl using h
  obtain ⟨x, hx⟩ := exists_tail t
  refine ⟨x, tail_mem hT (n := 0) (fun m _ ↦ ht m) (hx 0), fun l hls ↦ ?_⟩
  have hb (n : ℕ) : |φ l x - φ l z| ≤ 1 / (n + 1) := by
    refine closure_minimal (s := t '' Ici n) (t := {x | |φ l x - φ l z| ≤ 1 / ((n : ℝ) + 1)})
      ?_ (isClosed_le ((hφ l).sub continuous_const).abs continuous_const) (hx n)
    rintro _ ⟨m, hm, rfl⟩
    exact (hl m l hls).le.trans (one_div_le_one_div_of_le (by positivity)
      (by exact_mod_cast Nat.succ_le_succ (mem_Ici.mp hm)))
  have h0 : |φ l x - φ l z| ≤ 0 :=
    ge_of_tendsto' (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)) hb
  exact sub_eq_zero.mp (abs_nonpos_iff.mp h0)

/-- **Arhangel'skii.** Under the proper forcing axiom a compact space has countable tightness if a
Lindelöf space of continuous functions separates its points. -/
theorem countablyTightSpace_of_pfa [CompactSpace K] [LindelofSpace L] (hP : SetTheory.PFA)
    (φ : L → K → ℝ) (hφ : ∀ l, Continuous (φ l)) (hφ' : ∀ k, Continuous fun l ↦ φ l k)
    (hs : ∀ a b, (∀ l, φ l a = φ l b) → a = b) : CountablyTightSpace K := by
  classical
  refine ⟨fun A z hzA ↦ ?_⟩
  by_contra! hn
  let T := hull A
  have hT : hull T = T := hull_hull A
  have hzT : z ∉ T := fun ⟨C, hC, hc, hz⟩ ↦ hn C hC hc hz
  have hz : z ∈ closure T := closure_mono (subset_hull A) hzA
  let G (l : L) : Set K := T ∩ {x | φ l x = φ l z}
  have hG (l : L) : hull (G l) = G l :=
    hull_inter hT (hull_eq_of_isClosed (isClosed_eq (hφ l) continuous_const))
  obtain ⟨F, hF, hGF⟩ := exists_maximal T (B := range G) ⟨by
      rintro _ ⟨l, rfl⟩
      exact ⟨inter_subset_left, hG l⟩, fun C hC hf ↦ by
      have := hf.fintype
      choose g hg using fun A : C ↦ hC A.property
      obtain ⟨x, hxT, hx⟩ := exists_agree hT hz φ hφ (Finset.univ.image g)
      exact ⟨x, hxT, fun A hA ↦ (hg ⟨A, hA⟩).subset
        ⟨hxT, hx _ (Finset.mem_image_of_mem g (Finset.mem_univ _))⟩⟩⟩
  choose pick hpc hp using exists_samples hF.1
  have hsep (t : T) : ∃ l, φ l t.val ≠ φ l z := by
    by_contra! h
    exact hzT (hs _ _ h ▸ t.property)
  choose y hy using hsep
  have haway (t : T) : Subtype.val '' {s : T | φ (y t) s.val = φ (y t) z} = G (y t) := by
    ext x
    exact ⟨by rintro ⟨s, h, rfl⟩; exact ⟨s.property, h⟩, fun h ↦ ⟨⟨x, h.1⟩, h.2, rfl⟩⟩
  let D : DJData K T :=
    { ι := Subtype.val
      𝒜 := {A | hull (Subtype.val '' A) ∈ F}
      cl := fun A ↦ Subtype.val ⁻¹' hull (Subtype.val '' A)
      pick := pick
      pick_countable := fun C _ _ ↦ hpc C
      Z_nonempty := fun B hB hc ↦ exists_common hT pick hpc hp B (fun A hA ↦ hB hA) hc
      U := fun t ↦ {x | |φ (y t) t.val - φ (y t) z| / 2 < |φ (y t) x - φ (y t) z|}
      away := fun t ↦ {s | φ (y t) s.val = φ (y t) z}
      U_open := fun t ↦ isOpen_lt continuous_const ((hφ _).sub continuous_const).abs
      mem_U := fun t ↦ half_lt_self (abs_pos.mpr (sub_ne_zero.mpr (hy t)))
      away_mem := fun t ↦ by
        change hull (Subtype.val '' {s : T | φ (y t) s.val = φ (y t) z}) ∈ F
        rw [haway, hG]
        exact hGF (mem_range_self _)
      H_has_A := fun H hH ↦ ⟨H, mem_of_meets hF
        ((hull_mono (by rintro _ ⟨t, -, rfl⟩; exact t.property)).trans hT.subset) (hull_hull _)
        fun C hC hf ↦ by
          have hval (c : Set K) (hc : c ∈ C) :
              Subtype.val '' (Subtype.val ⁻¹' c : Set T) = c :=
            (Subtype.image_preimage_coe T c).trans
              (inter_eq_self_of_subset_right (hF.1.1 c (hC hc)).1)
          obtain ⟨t, htH, ht⟩ := hH ((fun c ↦ Subtype.val ⁻¹' c) '' C) (by
            rintro _ ⟨c, hc, rfl⟩
            change hull (Subtype.val '' (Subtype.val ⁻¹' c : Set T)) ∈ F
            rw [hval c hc, (hF.1.1 c (hC hc)).2]
            exact hC hc) (hf.image _).countable
          refine ⟨t.val, subset_hull _ (mem_image_of_mem _ htH), fun c hc ↦ ?_⟩
          have h := mem_iInter₂.mp ht _ (mem_image_of_mem _ hc)
          change t.val ∈ hull (Subtype.val '' (Subtype.val ⁻¹' c : Set T)) at h
          rwa [hval c hc, (hF.1.1 c (hC hc)).2] at h, Subset.rfl⟩ }
  obtain ⟨x, hx⟩ := D.exists_sequence_of_pfa hP
  choose s hl hr using hx
  let d (t : T) : ℝ := |φ (y t) t.val - φ (y t) z|
  have hd (t : T) : 0 < d t := abs_pos.mpr (sub_ne_zero.mpr (hy t))
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ∀ γ, ∃ δ ∈ {δ | 1 / ((n : ℝ) + 1) < d (s δ) / 2}, γ < δ := by
    by_contra! h
    choose γ hγ using h
    obtain ⟨β, hβ⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range γ)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos (hd (s β)))
    exact (hγ n β hn).not_gt (hβ (mem_range_self n))
  obtain ⟨l, hlC⟩ := exists_mem_of_tail (fun A hA ↦
    (OrdinalCombinatorics.exists_bound_of_countable hA).imp fun b hb i hi ↦ (hb hi).le) hn
    fun δ ↦ y (s δ)
  obtain ⟨p, -, hp⟩ := isCompact_univ.exists_mapClusterPt (f := atTop)
    (u := fun η ↦ (x η).val) (by simp)
  have hpc (γ) : p ∈ closure ((fun η ↦ (x η).val) '' Ici γ) := mem_closure_iff_clusterPt.mpr
    (ClusterPt.mono hp (le_principal_iff.mpr (image_mem_map (Ici_mem_atTop γ))))
  have hpz : φ l p = φ l z := by
    refine hlC {l | φ l p = φ l z} (isClosed_eq (hφ' p) (hφ' z))
      ⟨Classical.arbitrary _, fun δ _ _ ↦ ?_⟩
    refine closure_minimal ?_ (isClosed_eq (hφ _) continuous_const) (hpc δ)
    rintro _ ⟨ζ, hζ, rfl⟩
    have h := (hr δ ζ hζ).1
    change (x ζ).val ∈
      hull (Subtype.val '' {t : T | φ (y (s δ)) t.val = φ (y (s δ)) z}) at h
    rw [haway, hG] at h
    exact h.2
  have hfar (η) : 1 / ((n : ℝ) + 1) ≤ |φ l (x η).val - φ l z| := by
    refine hlC {l | 1 / ((n : ℝ) + 1) ≤ |φ l (x η).val - φ l z|}
      (isClosed_le continuous_const ((hφ' _).sub (hφ' _)).abs) ⟨η, fun δ hδ h ↦ ?_⟩
    have h' : d (s δ) / 2 < |φ (y (s δ)) (x η).val - φ (y (s δ)) z| := hl δ η h
    exact (lt_trans hδ h').le
  have h : p ∈ {p | 1 / ((n : ℝ) + 1) ≤ |φ l p - φ l z|} := by
    refine closure_minimal ?_ (isClosed_le continuous_const ((hφ l).sub continuous_const).abs)
      (hpc (Classical.arbitrary _))
    rintro _ ⟨η, -, rfl⟩
    exact hfar η
  rw [mem_ofPred_eq, hpz, sub_self, abs_zero] at h
  exact absurd h (not_le.mpr Nat.one_div_pos_of_nat)

end TopologyByExample.OpenProblems.Resolved.LindelofTightness
