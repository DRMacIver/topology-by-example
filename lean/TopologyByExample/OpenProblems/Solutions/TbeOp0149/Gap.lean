/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Data.Nat.Nth

/-!
# A Hausdorff gap and a λ′-set of size ℵ₁

We build Hausdorff's gap: two families `a α, b α` (for `α < ω₁`) of subsets of `ℕ` such that
`a β \ a α` and `b β \ b α` are finite for `β < α`, `a α ∩ b β` is finite for all `α, β`, and no
set `c` almost contains every `a α` while meeting every `b α` in a finite set.

The construction is by recursion on `α`, keeping a reserve of unused natural numbers and
maintaining Hausdorff's condition: for every `α` and `n`, only finitely many `β < α` have
`a α ∩ b β` contained in `{0, …, n - 1}`. This condition is what rules out a separating set.

As remarked by A. W. Miller ("On λ′-sets"), the left side `{a α}` of a Hausdorff gap is a
λ′-set: viewing sets of natural numbers as points of the Cantor space `ℕ → Bool`, every
countable set `C` is a relative `G_δ` in `C ∪ {a α}`. We prove this in the form used here:
for each countable `C` there are countably many closed sets, each disjoint from `C`, covering
every `a α` outside `C` (`TopologyByExample.OpenProblems.Solutions.TbeOp0149.exists_lambdaPrime`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

/-! ### Preliminaries on sets of natural numbers -/

private theorem exists_bound {s : Set ℕ} (hs : s.Finite) : ∃ k, ∀ y ∈ s, y < k :=
  let ⟨M, hM⟩ := hs.bddAbove
  ⟨M + 1, fun _ hy ↦ Nat.lt_succ_of_le (hM hy)⟩

private theorem exists_split {s : Set ℕ} (hs : s.Infinite) :
    ∃ S₁ S₂ S₃ : Set ℕ, S₁ ⊆ s ∧ S₂ ⊆ s ∧ S₃ ⊆ s ∧ S₁.Infinite ∧ S₂.Infinite ∧ S₃.Infinite ∧
      Disjoint S₁ S₂ ∧ Disjoint S₁ S₃ ∧ Disjoint S₂ S₃ := by
  have hs' : (Set.ofPred (· ∈ s)).Infinite := hs
  have hf : StrictMono (Nat.nth (· ∈ s)) := Nat.nth_strictMono hs'
  let S (i : ℕ) : Set ℕ := range fun k ↦ Nat.nth (· ∈ s) (3 * k + i)
  have hsub (i : ℕ) : S i ⊆ s := by
    rintro _ ⟨k, rfl⟩
    exact Nat.nth_mem_of_infinite hs' _
  have hinf (i : ℕ) : (S i).Infinite :=
    infinite_range_of_injective (hf.injective.comp fun a b (h : 3 * a + i = 3 * b + i) ↦ by omega)
  have hdisj (i j : ℕ) (hij : i < j) (hj : j < 3) : Disjoint (S i) (S j) := by
    rw [disjoint_left]
    rintro _ ⟨k, rfl⟩ ⟨k', h⟩
    have := hf.injective h
    omega
  exact ⟨S 0, S 1, S 2, hsub 0, hsub 1, hsub 2, hinf 0, hinf 1, hinf 2,
    hdisj 0 1 (by norm_num) (by norm_num), hdisj 0 2 (by norm_num) (by norm_num),
    hdisj 1 2 (by norm_num) (by norm_num)⟩

/-! ### The recursion step -/

/-- The conditions for a pair `a, b` to extend the towers `A, B` below `α`. -/
private structure Ext (A B : OmegaOne → Set ℕ) (α : OmegaOne) (a b : Set ℕ) : Prop where
  sub_a : ∀ β < α, (A β \ a).Finite
  sub_b : ∀ β < α, (B β \ b).Finite
  strict_a : ∀ β < α, (a \ A β).Infinite
  strict_b : ∀ β < α, (b \ B β).Infinite
  inf_a : a.Infinite
  inf_b : b.Infinite
  disj : Disjoint a b
  reserve : (a ∪ b)ᶜ.Infinite
  gap : ∀ n, {β | β < α ∧ a ∩ B β ⊆ Iio n}.Finite

/-- The towers `A, B` satisfy the extension conditions at every stage below `α`. -/
private def Good (A B : OmegaOne → Set ℕ) (α : OmegaOne) : Prop :=
  ∀ γ < α, Ext A B γ (A γ) (B γ)

private theorem Ext.congr {A B A' B' : OmegaOne → Set ℕ} {α : OmegaOne} {a b : Set ℕ}
    (hA : ∀ β < α, A' β = A β) (hB : ∀ β < α, B' β = B β) (h : Ext A B α a b) :
    Ext A' B' α a b where
  sub_a β hβ := by rw [hA β hβ]; exact h.sub_a β hβ
  sub_b β hβ := by rw [hB β hβ]; exact h.sub_b β hβ
  strict_a β hβ := by rw [hA β hβ]; exact h.strict_a β hβ
  strict_b β hβ := by rw [hB β hβ]; exact h.strict_b β hβ
  inf_a := h.inf_a
  inf_b := h.inf_b
  disj := h.disj
  reserve := h.reserve
  gap n := (h.gap n).subset fun β ⟨hβ, h'⟩ ↦ ⟨hβ, by rwa [hB β hβ] at h'⟩

section Step

variable {A B : OmegaOne → Set ℕ} {α : OmegaOne}

private theorem Good.sub_a (h : Good A B α) {β γ : OmegaOne} (hβγ : β ≤ γ) (hγ : γ < α) :
    (A β \ A γ).Finite := by
  rcases hβγ.eq_or_lt with rfl | hlt
  · simp
  · exact (h γ hγ).sub_a β hlt

private theorem Good.sub_b (h : Good A B α) {β γ : OmegaOne} (hβγ : β ≤ γ) (hγ : γ < α) :
    (B β \ B γ).Finite := by
  rcases hβγ.eq_or_lt with rfl | hlt
  · simp
  · exact (h γ hγ).sub_b β hlt

private theorem Good.cross (h : Good A B α) {β γ : OmegaOne} (hβ : β < α) (hγ : γ < α) :
    (A β ∩ B γ).Finite := by
  rcases le_total β γ with hle | hle
  · exact (h.sub_a hle hγ).subset fun y hy ↦
      ⟨hy.1, fun hy' ↦ disjoint_left.1 (h γ hγ).disj hy' hy.2⟩
  · exact (h.sub_b hle hβ).subset fun y hy ↦
      ⟨hy.2, fun hy' ↦ disjoint_left.1 (h β hβ).disj hy.1 hy'⟩

private theorem Good.res (h : Good A B α) {β γ : OmegaOne} (hβγ : β ≤ γ) (hγ : γ < α) :
    ((A γ ∪ B γ)ᶜ \ (A β ∪ B β)ᶜ).Finite := by
  refine ((h.sub_a hβγ hγ).union (h.sub_b hβγ hγ)).subset fun y ⟨hy, hy'⟩ ↦ ?_
  rcases not_not.1 hy' with h1 | h1
  · exact Or.inl ⟨h1, fun h2 ↦ hy (Or.inl h2)⟩
  · exact Or.inr ⟨h1, fun h2 ↦ hy (Or.inr h2)⟩

private theorem exists_ext_of_empty (he : ∀ β, ¬β < α) :
    ∃ p : Set ℕ × Set ℕ, Ext A B α p.1 p.2 := by
  obtain ⟨S₁, S₂, S₃, -, -, -, h₁, h₂, h₃, d₁₂, d₁₃, d₂₃⟩ := exists_split infinite_univ
  refine ⟨(S₁, S₂), ⟨fun β hβ ↦ (he β hβ).elim, fun β hβ ↦ (he β hβ).elim,
    fun β hβ ↦ (he β hβ).elim, fun β hβ ↦ (he β hβ).elim, h₁, h₂, d₁₂, h₃.mono ?_,
    fun n ↦ finite_empty.subset fun β hβ ↦ (he β hβ.1).elim⟩⟩
  intro y hy hy'
  rcases hy' with hy' | hy'
  · exact disjoint_left.1 d₁₃ hy' hy
  · exact disjoint_left.1 d₂₃ hy' hy

/-- A monotone sequence cofinal in the predecessors of `α`. -/
private theorem exists_cofinal (hα : ⊥ < α) :
    ∃ γ : ℕ → OmegaOne, (∀ k, γ k < α) ∧ Monotone γ ∧ ∀ β < α, ∃ k, β ≤ γ k := by
  obtain ⟨e, he⟩ := (OmegaOne.countable_Iio α).exists_eq_range ⟨⊥, hα⟩
  refine ⟨fun k ↦ (Finset.range (k + 1)).sup e, fun k ↦ (Finset.sup_lt_iff hα).2 fun j _ ↦ ?_,
    fun i j hij ↦ Finset.sup_mono (Finset.range_subset_range.2 (by omega)), fun β hβ ↦ ?_⟩
  · have : e j ∈ Iio α := he ▸ mem_range_self j
    exact this
  · obtain ⟨k, rfl⟩ : β ∈ range e := he ▸ hβ
    exact ⟨k, Finset.le_sup (f := e) (Finset.self_mem_range_succ k)⟩

private theorem exists_ext (h : Good A B α) : ∃ p : Set ℕ × Set ℕ, Ext A B α p.1 p.2 := by
  by_cases hne : ∀ β, ¬β < α
  · exact exists_ext_of_empty hne
  push Not at hne
  have hα : ⊥ < α := hne.elim fun β hβ ↦ bot_le.trans_lt hβ
  obtain ⟨γ, hγα, hγmono, hcof⟩ := exists_cofinal hα
  -- a pseudo-intersection of the reserves along `γ`
  have ht : ∀ k, ∃ t, k < t ∧ ∀ j ≤ k, t ∈ (A (γ j) ∪ B (γ j))ᶜ := by
    intro k
    have hfin : (⋃ j ∈ Iic k, ((A (γ k) ∪ B (γ k))ᶜ \ (A (γ j) ∪ B (γ j))ᶜ)).Finite :=
      (finite_Iic k).biUnion fun j hj ↦ h.res (hγmono hj) (hγα k)
    obtain ⟨t, ht, hkt⟩ := (((h (γ k) (hγα k)).reserve).sdiff hfin).exists_gt k
    refine ⟨t, hkt, fun j hj ↦ ?_⟩
    by_contra hn
    exact ht.2 (mem_biUnion (x := j) hj ⟨ht.1, hn⟩)
  choose t hkt htr using ht
  obtain ⟨s, hsinf, hsr⟩ : ∃ s : Set ℕ, s.Infinite ∧
      ∀ j, (s \ (A (γ j) ∪ B (γ j))ᶜ).Finite := by
    refine ⟨range t, infinite_of_forall_exists_gt fun k ↦ ⟨t k, mem_range_self k, hkt k⟩,
      fun j ↦ ((finite_Iio j).image t).subset ?_⟩
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    refine ⟨k, ?_, rfl⟩
    by_contra hkj
    exact hk (htr k j (not_lt.1 hkj))
  have hAs : ∀ β < α, (A β ∩ s).Finite := by
    intro β hβ
    obtain ⟨k, hk⟩ := hcof β hβ
    refine ((h.sub_a hk (hγα k)).union (hsr k)).subset fun y hy ↦ ?_
    by_cases hyA : y ∈ A (γ k)
    · exact Or.inr ⟨hy.2, fun hr' ↦ hr' (Or.inl hyA)⟩
    · exact Or.inl ⟨hy.1, hyA⟩
  have hBs : ∀ β < α, (B β ∩ s).Finite := by
    intro β hβ
    obtain ⟨k, hk⟩ := hcof β hβ
    refine ((h.sub_b hk (hγα k)).union (hsr k)).subset fun y hy ↦ ?_
    by_cases hyB : y ∈ B (γ k)
    · exact Or.inr ⟨hy.2, fun hr' ↦ hr' (Or.inr hyB)⟩
    · exact Or.inl ⟨hy.1, hyB⟩
  obtain ⟨S₁, S₂, S₃, hS₁, hS₂, hS₃, h₁, h₂, h₃, d₁₂, d₁₃, d₂₃⟩ := exists_split hsinf
  -- the cut-off points
  have hm : ∀ k, ∃ m, k ≤ m ∧ ∀ y ∈ A (γ k), (y ∈ s ∨ ∃ j < k, y ∈ B (γ j)) → y < m := by
    intro k
    have hfin : (A (γ k) ∩ s ∪ ⋃ j ∈ Iio k, A (γ k) ∩ B (γ j)).Finite :=
      (hAs _ (hγα k)).union ((finite_Iio k).biUnion fun j _ ↦ h.cross (hγα k) (hγα j))
    obtain ⟨M, hM⟩ := exists_bound hfin
    refine ⟨max k M, le_max_left _ _, fun y hy hy' ↦ (hM y ?_).trans_le (le_max_right _ _)⟩
    rcases hy' with hy' | ⟨j, hj, hy'⟩
    · exact Or.inl ⟨hy, hy'⟩
    · exact Or.inr (mem_biUnion (x := j) hj ⟨hy, hy'⟩)
  choose m hkm hm using hm
  -- the block of each predecessor
  obtain ⟨kk, hkk, hkk'⟩ : ∃ kk : OmegaOne → ℕ, (∀ β < α, β ≤ γ (kk β)) ∧
      ∀ β, ∀ j < kk β, γ j < β :=
    ⟨fun β ↦ sInf {k | β ≤ γ k}, fun β hβ ↦ Nat.sInf_mem (s := {k | β ≤ γ k}) (hcof β hβ),
      fun _ _ hj ↦ not_le.1 (Nat.notMem_of_lt_sInf hj)⟩
  -- the exceptional predecessors
  set Ex : Set OmegaOne := {β | β < α ∧ ∀ k, β < γ k → A (γ k) ∩ B β ⊆ Iio (m k)} with hEx
  have hExfin : ∀ j, (Ex ∩ Iic (γ j)).Finite := by
    intro j
    refine (((h (γ j) (hγα j)).gap (m j)).insert (γ j)).subset ?_
    rintro β ⟨⟨hβ, hβE⟩, hβj⟩
    rcases (show β ≤ γ j from hβj).eq_or_lt with rfl | hlt
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ ⟨hlt, hβE j hlt⟩
  -- the extra points for the exceptional predecessors
  have hx : ∀ β, ∃ x, β < α → x ∈ B β ∧ kk β < x ∧ x ∉ s ∧ ∀ j < kk β, x ∉ B (γ j) := by
    intro β
    by_cases hβ : β < α
    swap
    · exact ⟨0, fun h' ↦ (hβ h').elim⟩
    have hY : ((B β \ ⋃ j ∈ Iio (kk β), B (γ j)) \ s).Infinite := by
      rcases hk : kk β with _ | k
      · refine ((h β hβ).inf_b.sdiff (hBs β hβ)).mono ?_
        rintro y ⟨hy1, hy2⟩
        exact ⟨⟨hy1, by simp⟩, fun hs ↦ hy2 ⟨hy1, hs⟩⟩
      · have hδ : γ k < β := hkk' β k (by omega)
        have hF : (⋃ j ∈ Iio (k + 1), (B (γ j) \ B (γ k))).Finite :=
          (finite_Iio _).biUnion fun j hj ↦
            h.sub_b (hγmono (Nat.lt_succ_iff.1 hj)) (hγα k)
        refine ((((h β hβ).strict_b _ hδ).sdiff hF).sdiff (hBs β hβ)).mono ?_
        rintro y ⟨⟨⟨hyβ, hyk⟩, hyF⟩, hys⟩
        refine ⟨⟨hyβ, ?_⟩, fun hs ↦ hys ⟨hyβ, hs⟩⟩
        simp only [mem_iUnion, not_exists]
        intro j hj hyj
        exact hyF (mem_biUnion hj ⟨hyj, hyk⟩)
    obtain ⟨x, hxY, hkx⟩ := hY.exists_gt (kk β)
    exact ⟨x, fun _ ↦ ⟨hxY.1.1, hkx, hxY.2, fun j hj hxj ↦ hxY.1.2 (mem_biUnion hj hxj)⟩⟩
  choose x hx using hx
  -- the new sets
  set Base : Set ℕ := (⋃ k, A (γ k) \ Iio (m k)) ∪ x '' Ex with hBase
  have hBase_s : ∀ y ∈ Base, y ∉ s := by
    rintro y (hy | ⟨β, hβ, rfl⟩) hys
    · obtain ⟨k, hyk⟩ := mem_iUnion.1 hy
      exact hyk.2 (hm k y hyk.1 (Or.inl hys))
    · exact (hx β hβ.1).2.2.1 hys
  have hkey : ∀ j, (Base ∩ B (γ j)).Finite := by
    intro j
    refine (((finite_Iic j).biUnion fun k _ ↦ h.cross (hγα k) (hγα j)).union
      ((hExfin j).image x)).subset ?_
    rintro y ⟨hy | ⟨β, hβ, rfl⟩, hyj⟩
    · obtain ⟨k, hyk⟩ := mem_iUnion.1 hy
      by_cases hkj : k ≤ j
      · exact Or.inl (mem_biUnion (x := k) hkj ⟨hyk.1, hyj⟩)
      · exact (hyk.2 (hm k y hyk.1 (Or.inr ⟨j, not_le.1 hkj, hyj⟩))).elim
    · refine Or.inr ⟨β, ⟨hβ, ?_⟩, rfl⟩
      by_cases hkj : kk β ≤ j
      · exact (hkk β hβ.1).trans (hγmono hkj)
      · exact ((hx β hβ.1).2.2.2 j (not_le.1 hkj) hyj).elim
  have ha'B : ∀ β < α, ((Base ∪ S₁) ∩ B β).Finite := by
    intro β hβ
    obtain ⟨j, hj⟩ := hcof β hβ
    refine (((h.sub_b hj (hγα j)).union (hkey j)).union (hBs _ (hγα j))).subset ?_
    rintro y ⟨hy, hyβ⟩
    by_cases hyj : y ∈ B (γ j)
    · rcases hy with hy | hy
      · exact Or.inl (Or.inr ⟨hy, hyj⟩)
      · exact Or.inr ⟨hyj, hS₁ hy⟩
    · exact Or.inl (Or.inl ⟨hyβ, hyj⟩)
  refine ⟨(Base ∪ S₁, ((⋃ k, B (γ k)) \ (Base ∪ s)) ∪ S₂), ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro β hβ
    obtain ⟨k, hk⟩ := hcof β hβ
    refine ((h.sub_a hk (hγα k)).union (finite_Iio (m k))).subset ?_
    rintro y ⟨hyβ, hy⟩
    by_cases hyk : y ∈ A (γ k)
    · exact Or.inr (show y < m k from not_le.1 fun hle ↦
        hy (Or.inl (Or.inl (mem_iUnion.2 ⟨k, hyk, not_lt.2 hle⟩))))
    · exact Or.inl ⟨hyβ, hyk⟩
  · intro β hβ
    obtain ⟨k, hk⟩ := hcof β hβ
    refine (((h.sub_b hk (hγα k)).union (ha'B β hβ)).union (hBs β hβ)).subset ?_
    rintro y ⟨hyβ, hy⟩
    by_cases hyk : y ∈ B (γ k)
    · by_cases hyB : y ∈ Base
      · exact Or.inl (Or.inr ⟨Or.inl hyB, hyβ⟩)
      · by_cases hys : y ∈ s
        · exact Or.inr ⟨hyβ, hys⟩
        · exact (hy (Or.inl ⟨mem_iUnion.2 ⟨k, hyk⟩, fun h' ↦ h'.elim hyB hys⟩)).elim
    · exact Or.inl (Or.inl ⟨hyβ, hyk⟩)
  · intro β hβ
    refine (h₁.sdiff (hAs β hβ)).mono ?_
    rintro y ⟨hy1, hy2⟩
    exact ⟨Or.inr hy1, fun hA ↦ hy2 ⟨hA, hS₁ hy1⟩⟩
  · intro β hβ
    refine (h₂.sdiff (hBs β hβ)).mono ?_
    rintro y ⟨hy1, hy2⟩
    exact ⟨Or.inr hy1, fun hB ↦ hy2 ⟨hB, hS₂ hy1⟩⟩
  · exact h₁.mono subset_union_right
  · exact h₂.mono subset_union_right
  · rw [disjoint_left]
    rintro y (hy | hy) (⟨-, hy'⟩ | hy')
    · exact hy' (Or.inl hy)
    · exact hBase_s y hy (hS₂ hy')
    · exact hy' (Or.inr (hS₁ hy))
    · exact disjoint_left.1 d₁₂ hy hy'
  · refine h₃.mono fun y hy ↦ ?_
    rintro ((hyB | hy1) | (⟨-, hy'⟩ | hy2))
    · exact hBase_s y hyB (hS₃ hy)
    · exact disjoint_left.1 d₁₃ hy1 hy
    · exact hy' (Or.inr (hS₃ hy))
    · exact disjoint_left.1 d₂₃ hy2 hy
  · intro n
    refine (((finite_Iio n).biUnion fun k _ ↦ (h (γ k) (hγα k)).gap n).union
      (hExfin n)).subset ?_
    rintro β ⟨hβ, hbad⟩
    by_cases hE : β ∈ Ex
    · have h1 : x β < n := hbad ⟨Or.inl (Or.inr ⟨β, hE, rfl⟩), (hx β hβ).1⟩
      have h2 := (hx β hβ).2.1
      exact Or.inr ⟨hE, (hkk β hβ).trans (hγmono (by omega))⟩
    · obtain ⟨k, hβk, hsub⟩ : ∃ k, β < γ k ∧ ¬A (γ k) ∩ B β ⊆ Iio (m k) := by
        by_contra hc
        push Not at hc
        exact hE ⟨hβ, hc⟩
      obtain ⟨y, hy, hym⟩ := not_subset.1 hsub
      have hyn : y < n := hbad ⟨Or.inl (Or.inl (mem_iUnion.2 ⟨k, hy.1, hym⟩)), hy.2⟩
      have hmy : m k ≤ y := not_lt.1 hym
      have hk := hkm k
      refine Or.inl (mem_biUnion (x := k) (show k < n by omega) ⟨hβk, fun z hz ↦ ?_⟩)
      by_cases hzm : z < m k
      · exact show z < n by omega
      · exact hbad ⟨Or.inl (Or.inl (mem_iUnion.2 ⟨k, hz.1, hzm⟩)), hz.2⟩

end Step

/-! ### The recursion -/

open Classical in
/-- One step of the recursion: extend the towers built so far, provided they are good. -/
private def step (α : OmegaOne) (prev : ∀ β, β < α → Set ℕ × Set ℕ) : Set ℕ × Set ℕ :=
  if h : Good (fun β ↦ if h : β < α then (prev β h).1 else ∅)
      (fun β ↦ if h : β < α then (prev β h).2 else ∅) α then (exists_ext h).choose
  else (∅, ∅)

/-- The pairs `(a α, b α)` of the gap, by recursion on `α`. -/
private def pair : OmegaOne → Set ℕ × Set ℕ := wellFounded_lt.fix step

/-- The left side `a α` of the gap. -/
private def gapA (α : OmegaOne) : Set ℕ := (pair α).1

/-- The right side `b α` of the gap. -/
private def gapB (α : OmegaOne) : Set ℕ := (pair α).2

private theorem good (α : OmegaOne) : Ext gapA gapB α (gapA α) (gapB α) := by
  refine WellFoundedLT.induction (motive := fun α ↦ Ext gapA gapB α (gapA α) (gapB α)) α
    fun α ih ↦ ?_
  have hA : ∀ β < α, gapA β = (fun β ↦ if h : β < α then (pair β).1 else ∅) β :=
    fun β hβ ↦ by simp only [gapA, hβ, ↓reduceDIte]
  have hB : ∀ β < α, gapB β = (fun β ↦ if h : β < α then (pair β).2 else ∅) β :=
    fun β hβ ↦ by simp only [gapB, hβ, ↓reduceDIte]
  have hG : Good (fun β ↦ if h : β < α then (pair β).1 else ∅)
      (fun β ↦ if h : β < α then (pair β).2 else ∅) α := by
    intro γ hγ
    change Ext _ _ γ (if h : γ < α then (pair γ).1 else ∅) (if h : γ < α then (pair γ).2 else ∅)
    rw [dite_eq_left hγ, dite_eq_left hγ]
    exact (ih γ hγ).congr (fun β hβ ↦ (hA β (hβ.trans hγ)).symm)
      (fun β hβ ↦ (hB β (hβ.trans hγ)).symm)
  have hp : pair α = (exists_ext hG).choose := by
    have he : pair α = step α (fun β _ ↦ pair β) := WellFounded.fix_eq _ _ _
    rw [he]
    exact dite_eq_left hG
  have := (exists_ext hG).choose_spec
  rw [← hp] at this
  exact this.congr hA hB

private theorem good_lt (α : OmegaOne) : Good gapA gapB α := fun γ _ ↦ good γ

private theorem gapA_sub {β γ : OmegaOne} (h : β ≤ γ) : (gapA β \ gapA γ).Finite :=
  let ⟨_, hα⟩ := exists_gt γ
  (good_lt _).sub_a h hα

private theorem gapB_sub {β γ : OmegaOne} (h : β ≤ γ) : (gapB β \ gapB γ).Finite :=
  let ⟨_, hα⟩ := exists_gt γ
  (good_lt _).sub_b h hα

private theorem gapA_cross (β γ : OmegaOne) : (gapA β ∩ gapB γ).Finite :=
  let ⟨_, hα⟩ := exists_gt (max β γ)
  (good_lt _).cross ((le_max_left _ _).trans_lt hα) ((le_max_right _ _).trans_lt hα)

/-! ### The gap property -/

/-- No set separates the two sides of the gap. -/
private theorem not_separated (c : Set ℕ) :
    ¬∀ α, (gapA α \ c).Finite ∧ (c ∩ gapB α).Finite := by
  intro hc
  have hn : ∀ α, ∃ n, (∀ y ∈ gapA α, n ≤ y → y ∈ c) ∧ ∀ y ∈ c ∩ gapB α, y < n := by
    intro α
    obtain ⟨M, hM⟩ := exists_bound ((hc α).1.union (hc α).2)
    refine ⟨M, fun y hy hny ↦ ?_, fun y hy ↦ hM y (Or.inr hy)⟩
    by_contra hyc
    exact absurd (hM y (Or.inl ⟨hy, hyc⟩)) (not_lt.2 hny)
  choose n hn₁ hn₂ using hn
  obtain ⟨N, hN⟩ : ∃ N, ¬(n ⁻¹' {N}).Countable := by
    by_contra! hall
    exact not_countable (countable_univ_iff.1 ((countable_iUnion hall).mono
      fun α _ ↦ mem_iUnion.2 ⟨n α, rfl⟩))
  have hNinf : (n ⁻¹' {N}).Infinite := fun hf ↦ hN hf.countable
  set D : Set OmegaOne := range fun i ↦ (hNinf.natEmbedding _ i : OmegaOne)
  have hDinf : D.Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp (Function.Embedding.injective _))
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range _ : D.Countable)
  obtain ⟨α, hα, hαδ⟩ : ∃ α ∈ n ⁻¹' {N}, ¬α ≤ δ := by
    by_contra! hall
    exact hN ((OmegaOne.countable_Iic δ).mono fun α hα ↦ hall α hα)
  refine hDinf (((good α).gap N).subset ?_)
  rintro _ ⟨i, rfl⟩
  have hiN : n (hNinf.natEmbedding _ i : OmegaOne) = N := (hNinf.natEmbedding _ i).property
  have hαN : n α = N := hα
  refine ⟨(hδ ⟨i, rfl⟩).trans_lt (not_le.1 hαδ), fun y hy ↦ ?_⟩
  by_contra hyN
  have h1 := hn₁ α y hy.1 (by rw [hαN]; exact not_lt.1 hyN)
  have h2 := hn₂ _ y ⟨h1, hy.2⟩
  rw [hiN] at h2
  exact hyN h2

/-! ### The λ′ property -/

open Classical in
/-- The indicator function of a set of natural numbers, a point of the Cantor space. -/
private def code (s : Set ℕ) : ℕ → Bool := fun n ↦ decide (n ∈ s)

private theorem code_eq_true {s : Set ℕ} {n : ℕ} : code s n = true ↔ n ∈ s := by
  simp [code]

private theorem code_eq_false {s : Set ℕ} {n : ℕ} : code s n = false ↔ n ∉ s := by
  simp [code]

private theorem isClosed_cond (T : Set ℕ) (k : ℕ) (v : Bool) :
    IsClosed {x : ℕ → Bool | ∀ m ∈ T, k < m → x m = v} := by
  have : {x : ℕ → Bool | ∀ m ∈ T, k < m → x m = v} = ⋂ m ∈ T, ⋂ (_ : k < m), {x | x m = v} := by
    ext
    simp
  rw [this]
  exact isClosed_biInter fun m _ ↦
    isClosed_iInter fun _ ↦ isClosed_eq (continuous_apply m) continuous_const

private theorem exists_closed_family (x : ℕ → Bool) (γ : OmegaOne) (kk : OmegaOne → ℕ)
    (hkk : ∀ α, γ ≤ α → (∀ y ∈ gapA α ∩ gapB γ, y < kk α) ∧ ∀ y ∈ gapA γ \ gapA α, y < kk α)
    (θ : OmegaOne) (hθ : θ ≤ γ)
    (hθx : (gapA θ \ {n | x n = true}).Infinite ∨ ({n | x n = true} ∩ gapB θ).Infinite) :
    ∃ Q : ℕ → Set (ℕ → Bool), (∀ k, IsClosed (Q k)) ∧ (∀ k, x ∉ Q k) ∧
      ∀ α, γ ≤ α → ∀ k, kk α ≤ k → code (gapA α) ∈ Q k := by
  rcases hθx with hd | he
  · obtain ⟨g, hg⟩ := exists_bound (gapA_sub hθ)
    refine ⟨fun k ↦ {y | ∀ m ∈ gapA θ \ {n | x n = true}, max g k < m → y m = true},
      fun k ↦ isClosed_cond _ _ _, fun k hk ↦ ?_, fun α hα k hk ↦ ?_⟩
    · obtain ⟨m, hm, hlt⟩ := hd.exists_gt (max g k)
      exact hm.2 (hk m hm hlt)
    · intro m hm hlt
      have hmγ : m ∈ gapA γ := by
        by_contra hc
        exact absurd (hg m ⟨hm.1, hc⟩) (not_lt.2 ((le_max_left _ _).trans hlt.le))
      rw [code_eq_true]
      by_contra hc
      have := (hkk α hα).2 m ⟨hmγ, hc⟩
      have : k < m := (le_max_right _ _).trans_lt hlt
      omega
  · obtain ⟨g, hg⟩ := exists_bound (gapB_sub hθ)
    refine ⟨fun k ↦ {y | ∀ m ∈ gapB θ, max g k < m → y m = false},
      fun k ↦ isClosed_cond _ _ _, fun k hk ↦ ?_, fun α hα k hk ↦ ?_⟩
    · obtain ⟨m, hm, hlt⟩ := he.exists_gt (max g k)
      have h1 := hk m hm.2 hlt
      have h2 : x m = true := hm.1
      rw [h1] at h2
      exact Bool.false_ne_true h2
    · intro m hm hlt
      have hmγ : m ∈ gapB γ := by
        by_contra hc
        exact absurd (hg m ⟨hm, hc⟩) (not_lt.2 ((le_max_left _ _).trans hlt.le))
      rw [code_eq_false]
      intro hc
      have := (hkk α hα).1 m ⟨hc, hmγ⟩
      have : k < m := (le_max_right _ _).trans_lt hlt
      omega

/-- **A Hausdorff gap gives a λ′-set.** There is an injective family `a α` (`α < ω₁`) of points
of the Cantor space `ℕ → Bool`, each with infinitely many ones and infinitely many zeros, such
that for every countable set `C` of points there are countably many closed sets, each disjoint
from `C`, which together contain every `a α` not in `C`. In particular `C` is a relative `G_δ`
in `C ∪ {a α}`. The points are the indicator functions of the left side of Hausdorff's gap. -/
theorem exists_lambdaPrime :
    ∃ a : OmegaOne → (ℕ → Bool), Function.Injective a ∧
      (∀ α, {n | a α n = true}.Infinite ∧ {n | a α n = false}.Infinite) ∧
      ∀ C : Set (ℕ → Bool), C.Countable →
        ∃ K : ℕ → Set (ℕ → Bool), (∀ j, IsClosed (K j)) ∧ (∀ j, Disjoint (K j) C) ∧
          ∀ α, a α ∉ C → ∃ j, a α ∈ K j := by
  classical
  have hset : ∀ s : Set ℕ, {n | code s n = true} = s := fun s ↦ by ext; simp [code_eq_true]
  refine ⟨fun α ↦ code (gapA α), fun β γ hβγ ↦ ?_, fun α ↦ ⟨?_, ?_⟩, fun C hC ↦ ?_⟩
  · have h : gapA β = gapA γ := by rw [← hset (gapA β), ← hset (gapA γ)]; simp only [hβγ]
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact (good γ).strict_a β hlt (by rw [h]; simp)
    · exact (good β).strict_a γ hlt (by rw [h]; simp)
  · rw [hset]
    exact (good α).inf_a
  · refine (good α).inf_b.mono fun n hn ↦ ?_
    exact code_eq_false.2 fun ha ↦ disjoint_left.1 (good α).disj ha hn
  rcases C.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ univ, fun _ ↦ isClosed_univ, fun _ ↦ disjoint_empty _,
      fun _ _ ↦ ⟨0, mem_univ _⟩⟩
  obtain ⟨c, rfl⟩ := hC.exists_eq_range hne
  have hθ : ∀ i, ∃ θ, (gapA θ \ {n | c i n = true}).Infinite ∨
      ({n | c i n = true} ∩ gapB θ).Infinite := by
    intro i
    by_contra! hall
    exact not_separated {n | c i n = true} fun α ↦
      ⟨(hall α).1, (hall α).2⟩
  choose θ hθ using hθ
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range θ)
  have hkk : ∀ α, ∃ k, γ ≤ α →
      (∀ y ∈ gapA α ∩ gapB γ, y < k) ∧ ∀ y ∈ gapA γ \ gapA α, y < k := by
    intro α
    by_cases hα : γ ≤ α
    · obtain ⟨k, hk⟩ := exists_bound ((gapA_cross α γ).union (gapA_sub hα))
      exact ⟨k, fun _ ↦ ⟨fun y hy ↦ hk y (Or.inl hy), fun y hy ↦ hk y (Or.inr hy)⟩⟩
    · exact ⟨0, fun h ↦ (hα h).elim⟩
  choose kk hkk using hkk
  choose Q hQc hQx hQa using fun i ↦
    exists_closed_family (c i) γ kk hkk (θ i) (hγ ⟨i, rfl⟩) (hθ i)
  obtain ⟨f, hf⟩ := ((OmegaOne.countable_Iio γ).insert ⊥).exists_eq_range (insert_nonempty _ _)
  let S : ℕ → Set (ℕ → Bool) := fun j ↦
    if code (gapA (f j)) ∈ range c then ∅ else {code (gapA (f j))}
  refine ⟨fun j ↦ (⋂ i, Q i j) ∪ S j, fun j ↦ ?_, fun j ↦ ?_, fun α hα ↦ ?_⟩
  · refine (isClosed_iInter fun i ↦ hQc i j).union ?_
    simp only [S]
    split_ifs
    exacts [isClosed_empty, isClosed_singleton]
  · rw [disjoint_union_left]
    refine ⟨disjoint_left.2 ?_, ?_⟩
    · rintro y hy ⟨i, rfl⟩
      exact hQx i j (mem_iInter.1 hy i)
    · simp only [S]
      split_ifs with hm
      · exact empty_disjoint _
      · exact disjoint_singleton_left.2 hm
  · by_cases hγα : γ ≤ α
    · exact ⟨kk α, Or.inl (mem_iInter.2 fun i ↦ hQa i α hγα (kk α) le_rfl)⟩
    · obtain ⟨j, hj⟩ : α ∈ range f := hf ▸ mem_insert_of_mem _ (not_le.1 hγα)
      refine ⟨j, Or.inr ?_⟩
      simp only [S, hj, hα, ↓reduceIte]
      exact mem_singleton _

end TopologyByExample.OpenProblems.Solutions.TbeOp0149
