/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Separation.Hausdorff

/-!
# A countable set converging to a part of the closure

Let `X` be a locally compact Hausdorff space with a point-countable family `W` of open
σ-compact sets, one of which, `W o`, has compact closure. If `h ∈ W o` lies in no other
member of the family, and `h` is in the closure of a set `Z` (whose closure the family
covers) but not in `Z`, then `Z ∩ W o` contains a countably infinite set `Y` such that every
open set containing the part of `closure Z` covered by `W o` alone contains all but finitely
many points of `Y`. This is Lemma 6 of Gruenhage and Koszmider (Fund. Math. 149 (1996)).

The points of `Y` are chosen recursively: each new point avoids finitely many of the compact
sets, contained in other members of the family, that are attached to the earlier points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.MaMetaLindelof

open Set Topology

universe u v

/-- An open σ-compact set in a locally compact space is the union of the interiors of a
sequence of compact subsets. -/
private lemma exists_compact_interior_cover {X : Type u} [TopologicalSpace X]
    [LocallyCompactSpace X] {U : Set X} (hU : IsOpen U) (hs : IsSigmaCompact U) :
    ∃ L : ℕ → Set X, (∀ k, IsCompact (L k)) ∧ (∀ k, L k ⊆ U) ∧
      ∀ x ∈ U, ∃ k, x ∈ interior (L k) := by
  obtain ⟨K, hK, hKU⟩ := hs
  have : ∀ n, ∃ L, IsCompact L ∧ K n ⊆ interior L ∧ L ⊆ U := fun n =>
    exists_compact_between (hK n) hU ((subset_iUnion K n).trans hKU.subset)
  choose L hLc hKL hLU using this
  refine ⟨L, hLc, hLU, fun x hx => ?_⟩
  rw [← hKU, mem_iUnion] at hx
  obtain ⟨n, hn⟩ := hx
  exact ⟨n, hKL n hn⟩

/-- For each point `y`, the compact sets `L j k` with `j ≠ o` and `y ∈ W j` can be listed
(with padding by `∅`) as a sequence of compact sets avoiding `h`. -/
private lemma exists_enum {X : Type u} [TopologicalSpace X] {J : Type v} (W : J → Set X)
    (hWpc : ∀ x, {j | x ∈ W j}.Countable) (o : J) (L : J → ℕ → Set X)
    (hLc : ∀ j k, IsCompact (L j k)) (hLW : ∀ j k, L j k ⊆ W j) {h : X}
    (hhH : ∀ j, j ≠ o → h ∉ W j) (y : X) :
    ∃ f : ℕ → Set X, (∀ m, IsCompact (f m)) ∧ (∀ m, h ∉ f m) ∧
      ∀ j, j ≠ o → y ∈ W j → ∀ k, ∃ m, f m = L j k := by
  let S : Set J := {j | j ≠ o ∧ y ∈ W j}
  have hS : S.Countable := (hWpc y).mono fun j hj => hj.2
  have : Countable S := hS.to_subtype
  let F : Set (Set X) := insert ∅ (range fun p : S × ℕ => L p.1 p.2)
  have hF : F.Countable := (countable_range _).insert ∅
  obtain ⟨f, hf⟩ := hF.exists_eq_range ⟨∅, mem_insert _ _⟩
  have hmem : ∀ m, f m = ∅ ∨ ∃ j, j ≠ o ∧ ∃ k, f m = L j k := by
    intro m
    have : f m ∈ F := by rw [hf]; exact mem_range_self m
    rcases this with h0 | ⟨⟨⟨j, hj⟩, k⟩, hjk⟩
    · exact Or.inl h0
    · exact Or.inr ⟨j, hj.1, k, hjk.symm⟩
  refine ⟨f, fun m => ?_, fun m => ?_, fun j hj hy k => ?_⟩
  · rcases hmem m with h0 | ⟨j, -, k, hjk⟩
    · rw [h0]; exact isCompact_empty
    · rw [hjk]; exact hLc j k
  · rcases hmem m with h0 | ⟨j, hj, k, hjk⟩
    · rw [h0]; exact notMem_empty h
    · rw [hjk]; exact fun hh => hhH j hj (hLW j k hh)
  · have : L j k ∈ F := Or.inr ⟨(⟨j, hj, hy⟩, k), rfl⟩
    rw [hf] at this
    exact this

/-- **Gruenhage–Koszmider, Lemma 6.** In a locally compact Hausdorff space with a
point-countable family `W` of open σ-compact sets, let `W o` have compact closure, let `h ∈ W o`
lie in no other `W j`, and let `h ∈ closure Z \ Z`, where the family covers `closure Z`. Then
`Z ∩ W o` contains a countably infinite set `Y` such that every open set containing
`(W o \ ⋃ j ≠ o, W j) ∩ closure Z` contains all but finitely many points of `Y`. -/
theorem exists_countable_converging_subset {X : Type u} [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] {J : Type v} (W : J → Set X) (hWo : ∀ j, IsOpen (W j))
    (hWs : ∀ j, IsSigmaCompact (W j)) (hWpc : ∀ x, {j | x ∈ W j}.Countable) (o : J)
    (hOc : IsCompact (closure (W o))) {Z : Set X} (hcov : closure Z ⊆ ⋃ j, W j) {h : X}
    (hhW : h ∈ W o) (hhH : ∀ j, j ≠ o → h ∉ W j) (hhZ : h ∈ closure Z) (hhZ' : h ∉ Z) :
    ∃ Y : Set X, Y ⊆ Z ∩ W o ∧ Y.Countable ∧ Y.Infinite ∧
      ∀ G : Set X, IsOpen G → (W o \ ⋃ j ∈ {j | j ≠ o}, W j) ∩ closure Z ⊆ G →
        (Y \ G).Finite := by
  classical
  choose L hLc hLW hLi using fun j => exists_compact_interior_cover (hWo j) (hWs j)
  choose e hec heh heL using exists_enum W hWpc o L hLc hLW hhH
  -- the set to be avoided at stage `n`, given the earlier points `s`
  let R : ℕ → Finset X → Set X := fun n s =>
    ((s : Set X) \ {h}) ∪ ⋃ y ∈ s, ⋃ m ∈ Finset.range n, e y m
  have hnext : ∀ n s, ∃ x, x ∈ Z ∧ x ∈ W o ∧ x ∉ R n s := by
    intro n s
    have hRc : IsClosed (R n s) :=
      (s.finite_toSet.sdiff).isClosed.union
        (isClosed_biUnion_finset fun y _ =>
          isClosed_biUnion_finset fun m _ => (hec y m).isClosed)
    have hhR : h ∉ R n s := by
      rintro (⟨-, hh⟩ | hh)
      · exact hh rfl
      · obtain ⟨y, -, hy⟩ := mem_iUnion₂.1 hh
        obtain ⟨m, -, hm⟩ := mem_iUnion₂.1 hy
        exact heh y m hm
    obtain ⟨x, ⟨hxW, hxR⟩, hxZ⟩ :=
      mem_closure_iff.1 hhZ _ ((hWo o).sdiff hRc) ⟨hhW, hhR⟩
    exact ⟨x, hxZ, hxW, hxR⟩
  choose nxt hnZ hnW hnR using hnext
  let T : ℕ → Finset X := fun n => Nat.rec ∅ (fun n s => insert (nxt n s) s) n
  let y : ℕ → X := fun n => nxt n (T n)
  have hT : ∀ n i, i < n → y i ∈ T n := by
    intro n
    induction n with
    | zero => intro i hi; exact absurd hi (Nat.not_lt_zero _)
    | succ n ih =>
      intro i hi
      change y i ∈ insert (nxt n (T n)) (T n)
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
      · exact Finset.mem_insert_of_mem (ih i hi)
      · exact Finset.mem_insert_self _ _
  have hyZ : ∀ n, y n ∈ Z := fun n => hnZ n (T n)
  have hyW : ∀ n, y n ∈ W o := fun n => hnW n (T n)
  have hyh : ∀ n, y n ≠ h := fun n hn => hhZ' (hn ▸ hyZ n)
  have hyR : ∀ n i m, i < n → m < n → y n ∉ e (y i) m := fun n i m hi hm hmem =>
    hnR n (T n) (Or.inr (mem_iUnion₂.2
      ⟨y i, hT n i hi, mem_iUnion₂.2 ⟨m, Finset.mem_range.2 hm, hmem⟩⟩))
  have hne : ∀ i n, i < n → y i ≠ y n := fun i n hi heq =>
    hnR n (T n) (Or.inl ⟨Finset.mem_coe.2 (heq ▸ hT n i hi : y n ∈ T n), hyh n⟩)
  have hinj : Function.Injective y := by
    intro a b hab
    rcases lt_trichotomy a b with h1 | h1 | h1
    · exact absurd hab (hne a b h1)
    · exact h1
    · exact absurd hab.symm (hne b a h1)
  -- each compact set `L j k` with `j ≠ o` contains only finitely many of the points
  have hfin : ∀ j, j ≠ o → ∀ k, (range y ∩ L j k).Finite := by
    intro j hj k
    by_cases hex : ∃ i, y i ∈ L j k
    · obtain ⟨i, hi⟩ := hex
      obtain ⟨m, hm⟩ := heL (y i) j hj (hLW j k hi) k
      refine ((finite_Iic (max i m)).image y).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      refine ⟨n, ?_, rfl⟩
      by_contra hlt
      rw [mem_Iic, not_le, max_lt_iff] at hlt
      exact hyR n i m hlt.1 hlt.2 (by rwa [hm])
    · refine finite_empty.subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      exact hex ⟨n, hn⟩
  refine ⟨range y, ?_, countable_range y, infinite_range_of_injective hinj, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨hyZ n, hyW n⟩
  intro G hG hHG
  have key : (range y ∩ (closure (W o) \ G)).Finite := by
    refine (hOc.diff hG).induction_on (p := fun s => (range y ∩ s).Finite) (by simp) ?_ ?_ ?_
    · intro s t hst ht
      exact ht.subset (inter_subset_inter_right _ hst)
    · intro s t hs ht
      rw [inter_union_distrib_left]
      exact hs.union ht
    · intro z hz
      by_cases hzZ : z ∈ closure Z
      · obtain ⟨j, hj, hzj⟩ : ∃ j, j ≠ o ∧ z ∈ W j := by
          by_cases hzo : z ∈ W o
          · by_contra hcon
            refine hz.2 (hHG ⟨⟨hzo, fun hmem => ?_⟩, hzZ⟩)
            obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.1 hmem
            exact hcon ⟨j, hj, hzj⟩
          · obtain ⟨j, hzj⟩ := mem_iUnion.1 (hcov hzZ)
            exact ⟨j, fun hjo => hzo (hjo ▸ hzj), hzj⟩
        obtain ⟨k, hk⟩ := hLi j z hzj
        exact ⟨interior (L j k), mem_nhdsWithin_of_mem_nhds (isOpen_interior.mem_nhds hk),
          (hfin j hj k).subset (inter_subset_inter_right _ interior_subset)⟩
      · refine ⟨(closure Z)ᶜ,
          mem_nhdsWithin_of_mem_nhds (isClosed_closure.isOpen_compl.mem_nhds hzZ), ?_⟩
        refine finite_empty.subset ?_
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        exact hn (subset_closure (hyZ n))
  refine key.subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨⟨n, rfl⟩, subset_closure (hyW n), hn⟩

end TopologyByExample.MaMetaLindelof
