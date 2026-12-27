/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MovingSpace
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# The Moving-Off Property of a space with one point at the end of a tree of fans

Every family of nonempty compact subsets of the space `Pt` that moves off contains an infinite
subfamily with a discrete open expansion.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.MovingSpace

/-! ### Sequences of finite sets of natural numbers -/

private theorem exists_subset {A : ℕ → Set ℕ} (hA : ∀ n, (A n).Finite)
    (hp : ∀ m, {n | m ∈ A n}.Finite) {M : Set ℕ} (hM : M.Infinite) :
    ∃ M' ⊆ M, M'.Infinite ∧ (⋃ n ∈ M', A n) ∉ hyperfilter ℕ := by
  obtain ⟨v, hvM, hv⟩ := exists_seq_of_forall_finset_exists (· ∈ M)
    (fun x y ↦ x < y ∧ Disjoint (A x) (A y)) fun s _ ↦ by
      have h : (⋃ x ∈ s, (Iic x ∪ ⋃ m ∈ A x, {n | m ∈ A n})).Finite :=
        s.finite_toSet.biUnion fun x _ ↦ (finite_Iic x).union ((hA x).biUnion fun m _ ↦ hp m)
      obtain ⟨y, hy, hyn⟩ := (hM.sdiff h).nonempty
      refine ⟨y, hy, fun x hx ↦ ⟨?_, disjoint_left.2 fun m h1 h2 ↦ hyn ?_⟩⟩
      · by_contra h
        exact hyn (mem_biUnion hx (.inl (not_lt.1 h)))
      · exact mem_biUnion hx (.inr (mem_biUnion h1 h2))
  have hmono : StrictMono v := fun a b h ↦ (hv a b h).1
  have hd : ∀ a b, a ≠ b → Disjoint (A (v a)) (A (v b)) := fun a b h ↦ by
    rcases h.lt_or_gt with h | h
    · exact (hv a b h).2
    · exact (hv b a h).2.symm
  have hi : ∀ g : ℕ → ℕ, Function.Injective g → (range (v ∘ g)).Infinite := fun g hg ↦
    infinite_range_of_injective (hmono.injective.comp hg)
  by_cases h : (⋃ n ∈ range (v ∘ fun k ↦ 2 * k), A n) ∈ hyperfilter ℕ
  · refine ⟨range (v ∘ fun k ↦ 2 * k + 1), ?_, hi _ fun a b h ↦ by simpa using h, fun h' ↦ ?_⟩
    · rintro _ ⟨k, rfl⟩
      exact hvM _
    · refine (hyperfilter ℕ).empty_notMem ?_
      refine Filter.mem_of_superset (inter_mem h h') ?_
      rintro m ⟨h1, h2⟩
      simp only [mem_iUnion, mem_range, exists_prop, exists_exists_eq_and,
        Function.comp_apply] at h1 h2
      obtain ⟨a, ha⟩ := h1
      obtain ⟨b, hb⟩ := h2
      exact disjoint_left.1 (hd (2 * a) (2 * b + 1) (by omega)) ha hb
  · refine ⟨range (v ∘ fun k ↦ 2 * k), ?_, hi _ fun a b h ↦ by simpa using h, h⟩
    rintro _ ⟨k, rfl⟩
    exact hvM _

/-- Given countably many point-finite sequences of finite sets of natural numbers, there is one
subsequence along which no union belongs to the ultrafilter. -/
theorem exists_subseq {A : ℕ → ℕ → Set ℕ} (hA : ∀ j n, (A j n).Finite)
    (hp : ∀ j m, {n | m ∈ A j n}.Finite) :
    ∃ u : ℕ → ℕ, StrictMono u ∧ ∀ j, (⋃ k, A j (u k)) ∉ hyperfilter ℕ := by
  choose f hf hfi hfA using fun (j : ℕ) (M : {M : Set ℕ // M.Infinite}) ↦
    exists_subset (hA j) (hp j) M.property
  let D : ℕ → {M : Set ℕ // M.Infinite} := fun j ↦
    Nat.rec ⟨f 0 ⟨Set.univ, infinite_univ⟩, hfi _ _⟩ (fun j M ↦ ⟨f (j + 1) M, hfi _ _⟩) j
  have hD : ∀ j, ∃ M, (D j).val = f j M := fun j ↦ by
    cases j with
    | zero => exact ⟨_, rfl⟩
    | succ j => exact ⟨D j, rfl⟩
  have hDa : Antitone fun j ↦ (D j).val := antitone_nat_of_succ_le fun j ↦ hf (j + 1) (D j)
  obtain ⟨u, hu, huD⟩ := extraction_forall_of_frequently (P := fun j n ↦ n ∈ (D j).val)
    fun j ↦ Nat.frequently_atTop_iff_infinite.2 (D j).property
  refine ⟨u, hu, fun j h ↦ ?_⟩
  obtain ⟨M, hM⟩ := hD j
  have h1 : (⋃ k ∈ Iio j, A j (u k)) ∉ hyperfilter ℕ :=
    notMem_hyperfilter_of_finite ((finite_Iio j).biUnion fun k _ ↦ hA j (u k))
  have h2 := hfA j M
  rw [← hM] at h2
  refine (Ultrafilter.union_mem_iff.1 (Filter.mem_of_superset h ?_)).elim h1 h2
  refine iUnion_subset fun k ↦ ?_
  rcases lt_or_ge k j with hk | hk
  · exact subset_union_of_subset_left (subset_biUnion_of_mem (u := fun k ↦ A j (u k)) hk) _
  · exact subset_union_of_subset_right (subset_biUnion_of_mem (u := A j) (hDa hk (huD k))) _

/-! ### A criterion for the second condition on small sets -/

/-- Finite sets of ordinals such that each ordinal up to `γ` belongs to almost all of them. -/
theorem exists_finite_sets (γ : OmegaOne) : ∃ Φ : ℕ → Set OmegaOne,
    (∀ m, (Φ m).Finite) ∧ ∀ θ ≤ γ, {m | θ ∉ Φ m}.Finite := by
  obtain ⟨e, he⟩ := (OmegaOne.countable_Iic γ).exists_eq_range ⟨γ, mem_Iic.2 le_rfl⟩
  refine ⟨fun m ↦ e '' Iic m, fun m ↦ (finite_Iic m).image e, fun θ hθ ↦ ?_⟩
  obtain ⟨k, rfl⟩ := he.subset hθ
  refine (finite_Iio k).subset fun m hm ↦ ?_
  by_contra h
  exact hm ⟨k, mem_Iic.2 (not_lt.1 h), rfl⟩

private theorem mem_res (b : ℕ → OmegaOne × ℕ) {k i : ℕ} (h : k < i) : b k ∈ PiNat.res b i := by
  induction i, h using Nat.le_induction with
  | base => rw [PiNat.res_succ]; exact List.mem_cons_self
  | succ i _ ih => rw [PiNat.res_succ]; exact List.mem_cons_of_mem _ ih

/-- If infinitely many initial segments of `b` belong to a countable set, then `theta b` has a
bound that depends only on this set. -/
theorem exists_bound {B : Set Node} (hB : B.Countable) :
    ∃ γ, ∀ b : ℕ → OmegaOne × ℕ, (∃ᶠ i in atTop, PiNat.res b i ∈ B) → theta b ≤ γ := by
  have h : (⋃ t ∈ B, Prod.fst '' {x | x ∈ t}).Countable :=
    hB.biUnion fun t _ ↦ (t.finite_toSet.image _).countable
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable h
  obtain ⟨γ', h'⟩ := exists_gt γ
  refine ⟨γ', fun b hb ↦ theta_le fun k ↦ ?_⟩
  obtain ⟨i, hi, hiB⟩ := frequently_atTop.1 hb (k + 1)
  exact (hγ (mem_biUnion hiB ⟨b k, mem_res b hi, rfl⟩)).trans_lt h'

/-- A sufficient condition for the second condition on small sets. -/
theorem thin_of {B : Set Node} {γ : OmegaOne}
    (hγ : ∀ b : ℕ → OmegaOne × ℕ, (∃ᶠ i in atTop, PiNat.res b i ∈ B) → theta b ≤ γ) {Z : Set Pt}
    (h1 : ∀ t ∉ B, ∀ m ξ, .pt t m ξ ∉ Z)
    (h2 : ∀ t ∈ B, ∀ θ ≤ γ, {m | Pt.pt t m θ ∈ Z} ∉ hyperfilter ℕ) : Thin Z := by
  intro b
  by_cases h : ∃ᶠ i in atTop, PiNat.res b i ∈ B
  · refine .of_forall fun i ↦ ?_
    by_cases hi : PiNat.res b i ∈ B
    · exact h2 _ hi _ (hγ b h)
    · exact notMem_hyperfilter_of_finite (finite_empty.subset fun m hm ↦ h1 _ hi _ _ hm)
  · filter_upwards [not_frequently.1 h] with i hi
    exact notMem_hyperfilter_of_finite (finite_empty.subset fun m hm ↦ h1 _ hi _ _ hm)

/-! ### The fans met by a compact set -/

/-- The set of all `t` such that a given set meets the fan over `t`. -/
@[expose] def nodes (K : Set Pt) : Set Node := {t | .star t ∈ K ∨ ∃ m ξ, .pt t m ξ ∈ K}

/-- A compact set meets only finitely many fans. -/
theorem finite_nodes {K : Set Pt} (hK : IsCompact K) : (nodes K).Finite := by
  by_contra hinf
  let t' := Set.Infinite.natEmbedding _ hinf
  let t : ℕ → Node := fun n ↦ (t' n).val
  have ht : ∀ n k, t n = t k → n = k := fun n k h ↦ t'.injective (Subtype.ext h)
  have h1 : ∀ n, ∃ y ∈ K, y = .star (t n) ∨ ∃ m ξ, y = .pt (t n) m ξ := fun n ↦ by
    rcases (t' n).property with h | ⟨m, ξ, h⟩
    · exact ⟨_, h, .inl rfl⟩
    · exact ⟨_, h, .inr ⟨m, ξ, rfl⟩⟩
  choose y hyK hy using h1
  have hys : ∀ n s, y n = .star s → s = t n := fun n s h ↦ by
    rcases hy n with h' | ⟨_, _, h'⟩ <;> rw [h] at h' <;> cases h'
    rfl
  have hyp : ∀ n s m ξ, y n = .pt s m ξ → s = t n := fun n s m ξ h ↦ by
    rcases hy n with h' | ⟨_, _, h'⟩ <;> rw [h] at h' <;> cases h'
    rfl
  obtain ⟨γ, hγ⟩ := exists_bound (countable_range t)
  obtain ⟨Φ, hΦ, hΦγ⟩ := exists_finite_sets γ
  let Z : Set Pt := {x | ∃ n, x = y n ∨
    (y n = .star (t n) ∧ ∃ m ξ, x = .pt (t n) m ξ ∧ ξ ∉ Φ m)}
  have hZ : Small Z := by
    refine ⟨⟨?_, ?_, ?_⟩, thin_of hγ ?_ ?_⟩
    · rintro ⟨n, h | ⟨-, _, _, h, -⟩⟩
      · rcases hy n with h' | ⟨_, _, h'⟩ <;> rw [← h] at h' <;> cases h'
      · cases h
    · rintro s m ⟨n, h | ⟨-, _, _, h, -⟩⟩
      · have h2 := hys n s h.symm
        subst h2
        refine (hΦ m).subset fun ξ hξ ↦ ?_
        by_contra h3
        exact hξ ⟨n, .inr ⟨h.symm, m, ξ, rfl, h3⟩⟩
      · cases h
    · intro s m hs
      refine Set.Subsingleton.finite fun ξ hξ ζ hζ ↦ ?_
      have h2 : ∀ ξ, .pt s m ξ ∈ Z → ∃ n, y n = .pt s m ξ := by
        rintro ξ ⟨n, h | ⟨h, _, _, h', -⟩⟩
        · exact ⟨n, h.symm⟩
        · cases h'
          exact (hs ⟨n, .inl h.symm⟩).elim
      obtain ⟨n, hn⟩ := h2 ξ hξ
      obtain ⟨k, hk⟩ := h2 ζ hζ
      have h3 := ht n k ((hyp n _ _ _ hn).symm.trans (hyp k _ _ _ hk))
      subst h3
      rw [hn] at hk
      cases hk
      rfl
    · rintro s hs m ξ ⟨n, h | ⟨-, _, _, h, -⟩⟩
      · exact hs ⟨n, (hyp n _ _ _ h.symm).symm⟩
      · cases h
        exact hs ⟨n, rfl⟩
    · rintro _ ⟨n, rfl⟩ θ hθ
      refine notMem_hyperfilter_of_finite (((hΦγ θ hθ).union (Set.Subsingleton.finite
        (s := {m | y n = .pt (t n) m θ}) fun m hm l hl ↦ ?_)).subset ?_)
      · have h2 : Pt.pt (t n) m θ = _ := hm.symm.trans hl
        exact (Pt.pt.inj h2).2.1
      · rintro m ⟨k, h | ⟨-, _, _, h, h3⟩⟩
        · have h2 := ht n k (hyp k _ _ _ h.symm)
          subst h2
          exact .inr h.symm
        · have h2 := Pt.pt.inj h
          obtain ⟨-, rfl, rfl⟩ := h2
          exact .inl h3
  obtain ⟨x, hx⟩ := exists_cluster hK hyK
  have key : ∀ s, x ∉ fan s := fun s hs ↦ by
    refine hx _ (small_fan s).isClopen.isOpen hs
      (Set.Subsingleton.finite fun n hn k hk ↦ ht n k ?_)
    have h2 : ∀ n, y n ∈ fan s → s = t n := by
      rintro n (h | ⟨m, ξ, h⟩)
      · exact hys n s h
      · exact hyp n s m ξ h
    rw [← h2 n hn, ← h2 k hk]
  cases x with
  | p =>
    exact hx _ hZ.isClopen.isClosed.isOpen_compl hZ.1.1
      (finite_empty.subset fun n hn ↦ hn ⟨n, .inl rfl⟩)
  | star s => exact key s (.inl rfl)
  | pt s m ξ => exact key s (.inr ⟨m, ξ, rfl⟩)

/-! ### The Moving-Off Property -/

/-- Compact sets with a number, for the choice of a sequence of compact sets. -/
private def Before (x y : ℕ × Set Pt) : Prop :=
  x.1 < y.1 ∧ Disjoint x.2 y.2 ∧
    ∀ t ∈ nodes x.2, .star t ∉ y.2 ∧ ∀ m < y.1, ∀ ξ, .pt t m ξ ∉ y.2

/-- A sequence of pairwise disjoint members of a family that moves off, such that later members
miss the centres of the fans met by the earlier ones, and more and more of their rays. -/
theorem exists_seq {𝒦 : Set (Set Pt)} (hc : ∀ K ∈ 𝒦, IsCompact K)
    (hm : ∀ L : Set Pt, IsCompact L → ∃ K ∈ 𝒦, Disjoint K L) :
    ∃ K : ℕ → Set Pt, (∀ n, K n ∈ 𝒦 ∧ .p ∉ K n) ∧ (∀ n k, n ≠ k → Disjoint (K n) (K k)) ∧
      ∀ n k, n < k → ∀ t ∈ nodes (K n), .star t ∉ K k ∧ ∀ m < k, ∀ ξ, .pt t m ξ ∉ K k := by
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists
    (fun x : ℕ × Set Pt ↦ x.2 ∈ 𝒦 ∧ .p ∉ x.2) Before fun s hs ↦ by
      let j := s.sup Prod.fst + 1
      let ray : Node → ℕ → Set Pt := fun t m ↦ {x | x = .star t ∨ ∃ ξ, x = .pt t m ξ}
      let L : Set Pt := {.p} ∪ ⋃ x ∈ s, (x.2 ∪ ⋃ t ∈ nodes x.2, ⋃ m ∈ Iio j, ray t m)
      have hL : IsCompact L := by
        refine isCompact_singleton.union (s.finite_toSet.isCompact_biUnion fun x hx ↦ ?_)
        have hx' := hc _ (hs x hx).1
        exact hx'.union ((finite_nodes hx').isCompact_biUnion fun t _ ↦
          (finite_Iio j).isCompact_biUnion fun m _ ↦
            isCompact_of_subset_ray (t := t) (m := m) (.inl rfl) fun x hx ↦ hx)
      obtain ⟨K, hK, hKL⟩ := hm L hL
      have hmem : ∀ x ∈ s, ∀ t ∈ nodes x.2, ∀ m < j, ray t m ⊆ L := fun x hx t ht m hm y hy ↦
        .inr (mem_biUnion hx (.inr (mem_biUnion ht (mem_biUnion hm hy))))
      refine ⟨(j, K), ⟨hK, fun h ↦ disjoint_left.1 hKL h (.inl rfl)⟩, fun x hx ↦
        ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hx), ?_, fun t ht ↦ ⟨fun h ↦ ?_,
          fun m hm ξ h ↦ ?_⟩⟩⟩
      · exact disjoint_left.2 fun y hy h ↦ disjoint_left.1 hKL h (.inr (mem_biUnion hx (.inl hy)))
      · exact disjoint_left.1 hKL h (hmem x hx t ht 0 (Nat.succ_pos _) (.inl rfl))
      · exact disjoint_left.1 hKL h (hmem x hx t ht m hm (.inr ⟨ξ, rfl⟩))
  have hmono : StrictMono fun n ↦ (f n).1 := fun a b h ↦ (hr a b h).1
  refine ⟨fun n ↦ (f n).2, hf, fun n k h ↦ ?_, fun n k h t ht ↦ ?_⟩
  · rcases h.lt_or_gt with h | h
    · exact (hr n k h).2.1
    · exact (hr k n h).2.1.symm
  · have h1 := (hr n k h).2.2 t ht
    exact ⟨h1.1, fun m hm ξ ↦ h1.2 m (hm.trans_le (hmono.le_apply (x := k))) ξ⟩

end TopologyByExample.OpenProblems.Resolved.MovingSpace

end
