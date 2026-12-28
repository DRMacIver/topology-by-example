/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.UltranormalClopenBases
import TopologyByExample.Spaces.DescendingTree

/-!
# A perfectly normal homogeneous space which is not countably tight

Let `D` be the product of `ℕ` and `ω₁`. A subset of `D` is small if it is countable outside
finitely many columns `{n} × ω₁`. The points of the space are the finite subsets of `D`, and the
neighbourhoods of `g` consist of the finite sets having the same trace as `g` on a given small set.
This is a Hausdorff Boolean topological group with respect to symmetric difference. Every open set
is a countable union of open and closed sets, so the space is perfectly normal. The empty set is in
the closure of the set of all one-point sets, but not in the closure of a countable subset of it.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ColumnGroup

/-- The index set. -/
abbrev D : Type := ℕ × OmegaOne

/-- Countable outside finitely many columns. -/
def Small (A : Set D) : Prop := ∃ n, {d ∈ A | n ≤ d.1}.Countable

theorem Small.union {A B : Set D} (hA : Small A) (hB : Small B) : Small (A ∪ B) := by
  obtain ⟨m, hm⟩ := hA
  obtain ⟨n, hn⟩ := hB
  refine ⟨max m n, (hm.union hn).mono ?_⟩
  rintro d ⟨hd | hd, hd'⟩
  · exact Or.inl ⟨hd, (le_max_left _ _).trans hd'⟩
  · exact Or.inr ⟨hd, (le_max_right _ _).trans hd'⟩

/-- The union of the first `n` columns. -/
def col (n : ℕ) : Set D := {d | d.1 < n}

theorem small_col (n : ℕ) : Small (col n) := by
  refine ⟨n, countable_empty.mono ?_⟩
  rintro d ⟨hd, hd'⟩
  exact (not_lt.2 hd' hd).elim

theorem not_small_univ : ¬ Small univ := by
  rintro ⟨n, hn⟩
  refine not_countable (α := OmegaOne) (countable_univ_iff.1
    ((hn.preimage (f := fun α : OmegaOne ↦ (n, α)) fun _ _ h ↦ congrArg Prod.snd h).mono ?_))
  exact fun α _ ↦ ⟨mem_univ _, le_rfl⟩

/-- The finite subsets of the index set. -/
def Space : Type := Finset D

/-- The finite sets with the same trace as `g` on `A`. -/
def nbd (g : Space) (A : Set D) : Set Space :=
  {k : Finset D | ∀ d ∈ A, d ∈ k ↔ Membership.mem (γ := Finset D) g d}

theorem mem_nbd_self (g : Space) (A : Set D) : g ∈ nbd g A := fun _ _ ↦ Iff.rfl

theorem nbd_anti (g : Space) {A B : Set D} (h : A ⊆ B) : nbd g B ⊆ nbd g A :=
  fun _ hk d hd ↦ hk d (h hd)

theorem nbd_eq {g k : Space} {A : Set D} (h : k ∈ nbd g A) : nbd k A = nbd g A := by
  ext l
  exact ⟨fun hl d hd ↦ (hl d hd).trans (h d hd), fun hl d hd ↦ (hl d hd).trans (h d hd).symm⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ g ∈ U, ∃ A, Small A ∧ nbd g A ⊆ U
  isOpen_univ _ _ := ⟨col 0, small_col 0, subset_univ _⟩
  isOpen_inter U V hU hV g hg := by
    obtain ⟨A, hA, hAU⟩ := hU g hg.1
    obtain ⟨B, hB, hBV⟩ := hV g hg.2
    exact ⟨A ∪ B, hA.union hB, subset_inter ((nbd_anti g subset_union_left).trans hAU)
      ((nbd_anti g subset_union_right).trans hBV)⟩
  isOpen_sUnion 𝒰 h𝒰 g := by
    rintro ⟨U, hU, hg⟩
    obtain ⟨A, hA, hAU⟩ := h𝒰 U hU g hg
    exact ⟨A, hA, hAU.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ g ∈ U, ∃ A, Small A ∧ nbd g A ⊆ U := Iff.rfl

theorem isClopen_nbd (g : Space) {A : Set D} (hA : Small A) : IsClopen (nbd g A) := by
  refine ⟨isOpen_compl_iff.1 fun k hk ↦ ⟨A, hA, fun l hl hlg ↦ hk ?_⟩,
    fun k hk ↦ ⟨A, hA, (nbd_eq hk).subset⟩⟩
  rw [← nbd_eq hlg, nbd_eq hl]
  exact mem_nbd_self k A

open Classical in
/-- Translation by `g`. -/
noncomputable def shift (g k : Space) : Space := symmDiff (α := Finset D) g k

theorem shift_shift (g k : Space) : shift g (shift g k) = k :=
  symmDiff_symmDiff_cancel_left (α := Finset D) g k

open Classical in
theorem mem_symmDiff_congr {g k l : Finset D} {d : D} (h : d ∈ l ↔ d ∈ k) :
    d ∈ symmDiff g l ↔ d ∈ symmDiff g k := by
  rw [Finset.mem_symmDiff, Finset.mem_symmDiff, h]

theorem continuous_shift (g : Space) : Continuous (shift g) := by
  classical
  refine continuous_def.2 fun U hU k hk ↦ ?_
  obtain ⟨A, hA, hAU⟩ := hU _ hk
  refine ⟨A, hA, fun l hl ↦ hAU fun d hd ↦ ?_⟩
  exact mem_symmDiff_congr (hl d hd)

instance homogeneousSpace : HomogeneousSpace Space := ⟨fun g k ↦ by
  classical
  let s : Space := shift g k
  refine ⟨⟨⟨shift s, shift s, shift_shift s, shift_shift s⟩, continuous_shift s,
    continuous_shift s⟩, ?_⟩
  change symmDiff (α := Finset D) (symmDiff (α := Finset D) g k) g = k
  rw [symmDiff_comm (α := Finset D) _ g]
  exact symmDiff_symmDiff_cancel_left (α := Finset D) g k⟩

/-- Every open set is a countable union of open and closed sets. -/
theorem exists_clopen_union (U : Set Space) (hU : IsOpen U) :
    ∃ F : ℕ → Set Space, (∀ n, IsClopen (F n)) ∧ (⋃ n, F n) = U := by
  classical
  choose! A hA hAU using hU
  let V : ℕ → Space → Set Space := fun n k ↦ nbd k (A k ∪ col n)
  have hV (n : ℕ) (k : Space) (hk : k ∈ U) : IsClopen (V n k) :=
    isClopen_nbd k ((hA k hk).union (small_col n))
  let K : ℕ → Set Space := fun n ↦ {k : Finset D | ∀ d ∈ k, d ∈ col n}
  let F : ℕ → Set Space := fun n ↦ ⋃ k ∈ U ∩ K n, V n k
  let tr : ℕ → Space → Space := fun n g ↦ (Finset.filter (fun d ↦ d ∈ col n) g : Finset D)
  have htr (n : ℕ) {g k : Space} (hk : k ∈ K n) (hg : g ∈ V n k) : k = tr n g := by
    refine Finset.ext fun d ↦ ?_
    refine ⟨fun hd ↦ Finset.mem_filter.2 ⟨(hg d (Or.inr (hk d hd))).2 hd, hk d hd⟩, fun hd ↦ ?_⟩
    exact (hg d (Or.inr (Finset.mem_filter.1 hd).2)).1 (Finset.mem_filter.1 hd).1
  have htr' (n : ℕ) {g k : Space} (hk : k ∈ nbd g (col n)) : tr n k = tr n g := by
    refine Finset.ext fun d ↦ ?_
    refine Finset.mem_filter.trans (Iff.trans ?_ Finset.mem_filter.symm)
    exact and_congr_left fun hd ↦ hk d hd
  refine ⟨F, fun n ↦ ⟨isOpen_compl_iff.1 fun g hg ↦ ?_, isOpen_biUnion fun k hk ↦
    (hV n k hk.1).isOpen⟩, Subset.antisymm (iUnion_subset fun n ↦ iUnion₂_subset fun k hk ↦
    (nbd_anti k subset_union_left).trans (hAU k hk.1)) fun g hg ↦ ?_⟩
  · by_cases h : tr n g ∈ U
    · have hgV : g ∉ V n (tr n g) := fun h' ↦ hg (mem_biUnion (x := tr n g)
        ⟨h, fun d hd ↦ (Finset.mem_filter.1 hd).2⟩ h')
      refine ⟨A (tr n g) ∪ col n, (hA _ h).union (small_col n), fun l hl hlF ↦ hgV ?_⟩
      obtain ⟨k, hk, hlk⟩ := mem_iUnion₂.1 hlF
      rw [htr n hk.2 hlk, htr' n (nbd_anti g subset_union_right hl)] at hlk
      have h1 : nbd l (A (tr n g) ∪ col n) = nbd (tr n g) (A (tr n g) ∪ col n) := nbd_eq hlk
      change g ∈ nbd (tr n g) (A (tr n g) ∪ col n)
      rw [← h1, nbd_eq hl]
      exact mem_nbd_self g _
    · refine ⟨col n, small_col n, fun l hl hlF ↦ h ?_⟩
      obtain ⟨k, hk, hlk⟩ := mem_iUnion₂.1 hlF
      rw [← htr' n hl, ← htr n hk.2 hlk]
      exact hk.1
  · let n := Finset.sup (g : Finset D) fun d ↦ d.1 + 1
    refine mem_iUnion.2 ⟨n, mem_biUnion (x := g) ⟨hg, fun d hd ↦ ?_⟩ (mem_nbd_self _ _)⟩
    exact Nat.lt_of_succ_le (Finset.le_sup (f := fun d : D ↦ d.1 + 1) hd)

instance perfectlyNormalSpace : PerfectlyNormalSpace Space := by
  have h1 : UltranormalSpace Space := .of_countable_clopen_unions exists_clopen_union
  have h2 : NormalSpace Space := ⟨fun s t hs ht hst ↦ by
    obtain ⟨W, hW, hsW, htW⟩ := h1.out s t hs ht hst
    exact ⟨W, Wᶜ, hW.isOpen, hW.compl.isOpen, hsW, htW, disjoint_compl_right⟩⟩
  refine { closed_gdelta := fun C hC ↦ ?_ }
  obtain ⟨F, hF, hFC⟩ := exists_clopen_union _ hC.isOpen_compl
  rw [← compl_compl C, ← hFC, compl_iUnion]
  exact .iInter_of_isOpen fun n ↦ (hF n).compl.isOpen

theorem not_countablyTightSpace : ¬ CountablyTightSpace Space := by
  intro h
  let s : D → Space := fun d ↦ ({d} : Finset D)
  let e : Space := (∅ : Finset D)
  have h1 : e ∈ closure (range s) := by
    refine mem_closure_iff.2 fun U hU he ↦ ?_
    obtain ⟨A, hA, hAU⟩ := hU e he
    obtain ⟨d, hd⟩ : ∃ d, d ∉ A := by
      by_contra hall
      push Not at hall
      exact not_small_univ (eq_univ_of_forall hall ▸ hA)
    refine ⟨s d, hAU fun d' hd' ↦ ?_, d, rfl⟩
    refine iff_of_false (fun h ↦ hd ?_) (Finset.notMem_empty d')
    rwa [← Finset.mem_singleton.1 h]
  obtain ⟨C, hC, hCc, heC⟩ := h.out _ e h1
  let A : Set D := s ⁻¹' C
  have hA : Small A := ⟨0, (hCc.preimage (f := s) fun _ _ h ↦ Finset.singleton_injective h).mono
    fun d hd ↦ hd.1⟩
  obtain ⟨k, hk, hkC⟩ := mem_closure_iff.1 heC _ (isClopen_nbd e hA).isOpen (mem_nbd_self e A)
  obtain ⟨d, rfl⟩ := hC hkC
  exact Finset.notMem_empty d ((hk d hkC).1 (Finset.mem_singleton_self d))

/-- TBE-OP-10790: a homogeneous perfectly normal space which is not countably tight. -/
theorem op10790 : FrontierMined.Curated100Frontier10790 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Resolved.ColumnGroup
