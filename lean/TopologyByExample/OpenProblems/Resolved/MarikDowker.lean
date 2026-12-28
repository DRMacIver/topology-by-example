/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MarikSpace
public import TopologyByExample.Theorems.GridProperties

/-!
# The recursively defined space on `𝔠 × ω` is not countably paracompact

Suppose that the closed sets of all points of level at least `n` have open neighbourhoods `V n`
without a common point. In every column `α` there is then a level `m α` such that the points of the
levels `m α` and `m α + 1` are separated by a closed set, which is one of countably many. The good
neighbourhoods which witness this are given by finite sets of indices. The columns are the union of
countably many sets which are homogeneous for these finite sets, in the sense of the `Δ`-system
lemma. We choose a column in each of the homogeneous sets such that the finite sets are disjoint
outside the roots, and a column `α` whose code describes the values at the chosen points. Then the
point of `α` with level `m α` lies in the neighbourhood that belongs to the chosen column of a
homogeneous set containing `α`, a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.MarikSpace

/-! ### Homogeneous sets -/

section Homogeneous

variable {T J Q : Type} (g : T → Finset J) (q : T → J → Q)

/-- A set of columns is homogeneous with a given root. -/
private def Homogeneous (S : Set T) (R : Finset J) : Prop :=
  (∀ α ∈ S, R ⊆ g α) ∧ (∀ α ∈ S, ∀ β ∈ S, ∀ i ∈ R, q α i = q β i) ∧
    ∀ C : Set J, C.Countable → ∃ β ∈ S, ∀ i ∈ g β, i ∈ C → i ∈ R

private theorem exists_homogeneous_aux [Countable Q] (n : ℕ) : ∀ (S : Set T) (R : Finset J),
    (∀ α ∈ S, R ⊆ g α ∧ (g α).card ≤ R.card + n) →
    (∀ α ∈ S, ∀ β ∈ S, ∀ i ∈ R, q α i = q β i) →
    ∃ 𝒮 : Set (Set T × Finset J), 𝒮.Countable ∧ (∀ α ∈ S, ∃ p ∈ 𝒮, α ∈ p.1) ∧
      ∀ p ∈ 𝒮, Homogeneous g q p.1 p.2 ∧ p.1 ⊆ S := by
  classical
  induction n with
  | zero =>
    intro S R h1 h2
    rcases S.eq_empty_or_nonempty with rfl | ⟨β, hβ⟩
    · exact ⟨∅, countable_empty, by simp, by simp⟩
    refine ⟨{(S, R)}, countable_singleton _, fun α hα => ⟨_, rfl, hα⟩, ?_⟩
    rintro _ rfl
    refine ⟨⟨fun α hα => (h1 α hα).1, h2, fun C _ => ⟨β, hβ, fun i hi _ => ?_⟩⟩, subset_rfl⟩
    rwa [Finset.eq_of_subset_of_card_le (h1 β hβ).1 (h1 β hβ).2]
  | succ n ih =>
    intro S R h1 h2
    by_cases hom : ∀ C : Set J, C.Countable → ∃ β ∈ S, ∀ i ∈ g β, i ∈ C → i ∈ R
    · refine ⟨{(S, R)}, countable_singleton _, fun α hα => ⟨_, rfl, hα⟩, ?_⟩
      rintro _ rfl
      exact ⟨⟨fun α hα => (h1 α hα).1, h2, hom⟩, subset_rfl⟩
    push Not at hom
    obtain ⟨C, hC, hom⟩ := hom
    let S' (R' : Finset J) (s : R' → Q) : Set T :=
      {α ∈ S | (g α).filter (· ∈ C) = R' ∧ ∀ i : R', q α i = s i}
    have h3 (R' : Finset J) (s : R' → Q) : ∃ 𝒮 : Set (Set T × Finset J), 𝒮.Countable ∧
        (∀ α ∈ S' R' s, ∃ p ∈ 𝒮, α ∈ p.1) ∧
        ∀ p ∈ 𝒮, Homogeneous g q p.1 p.2 ∧ p.1 ⊆ S' R' s := by
      refine ih (S' R' s) (R ∪ R') ?_ ?_
      · rintro α ⟨hα, rfl, -⟩
        refine ⟨Finset.union_subset (h1 α hα).1 (Finset.filter_subset _ _), ?_⟩
        obtain ⟨i, h4, h5, h6⟩ := hom α hα
        have h7 : R.card < (R ∪ (g α).filter (· ∈ C)).card := by
          refine Finset.card_lt_card (Finset.ssubset_iff_of_subset Finset.subset_union_left
            |>.mpr ⟨i, ?_, h6⟩)
          exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨h4, h5⟩)
        have := (h1 α hα).2
        lia
      · rintro α ⟨hα, -, h4⟩ β ⟨hβ, -, h5⟩ i hi
        rcases Finset.mem_union.mp hi with hi | hi
        · exact h2 α hα β hβ i hi
        · exact (h4 ⟨i, hi⟩).trans (h5 ⟨i, hi⟩).symm
    choose 𝒮 h4 h5 h6 using h3
    have h7 : {R' : Finset J | (R' : Set J) ⊆ C}.Countable := by
      refine ((countable_ofPred_finite_subset hC).preimage_of_injOn
        (f := fun R' : Finset J => (R' : Set J)) Finset.coe_injective.injOn).mono ?_
      exact fun R' hR' => ⟨R'.finite_toSet, hR'⟩
    refine ⟨⋃ R' ∈ {R' : Finset J | (R' : Set J) ⊆ C}, ⋃ s, 𝒮 R' s,
      h7.biUnion fun R' _ => countable_iUnion fun s => h4 R' s, fun α hα => ?_, fun p hp => ?_⟩
    · obtain ⟨p, hp, h8⟩ := h5 ((g α).filter (· ∈ C)) (fun i => q α i) α ⟨hα, rfl, fun _ => rfl⟩
      refine ⟨p, mem_biUnion (x := (g α).filter (· ∈ C)) ?_ (mem_iUnion.mpr ⟨_, hp⟩), h8⟩
      intro i hi
      exact (Finset.mem_filter.mp hi).2
    · obtain ⟨R', -, hp⟩ := mem_iUnion₂.mp hp
      obtain ⟨s, hp⟩ := mem_iUnion.mp hp
      exact ⟨(h6 R' s p hp).1, (h6 R' s p hp).2.trans fun α hα => hα.1⟩

/-- The columns are the union of a sequence of homogeneous sets. -/
private theorem exists_homogeneous [Nonempty T] [Countable Q] {Θ : Type} [Countable Θ]
    (θ : T → Θ) : ∃ (S : ℕ → Set T) (R : ℕ → Finset J), (∀ α, ∃ n, α ∈ S n) ∧
      ∀ n, Homogeneous g q (S n) (R n) ∧ ∀ α ∈ S n, ∀ β ∈ S n, θ α = θ β := by
  have h1 (t : Θ × ℕ) := exists_homogeneous_aux g q t.2 {α | θ α = t.1 ∧ (g α).card = t.2} ∅
    (fun α hα => ⟨Finset.empty_subset _, by simp [hα.2]⟩) (by simp)
  choose 𝒮 h2 h3 h4 using h1
  have h5 (α : T) : ∃ p ∈ ⋃ t, 𝒮 t, α ∈ p.1 := by
    obtain ⟨p, hp, h⟩ := h3 (θ α, (g α).card) α ⟨rfl, rfl⟩
    exact ⟨p, mem_iUnion.mpr ⟨_, hp⟩, h⟩
  obtain ⟨p, hp, -⟩ := h5 (Classical.arbitrary T)
  obtain ⟨f, hf⟩ := (countable_iUnion h2).exists_eq_range ⟨p, hp⟩
  refine ⟨fun n => (f n).1, fun n => (f n).2, fun α => ?_, fun n => ?_⟩
  · obtain ⟨p, hp, h⟩ := h5 α
    rw [hf] at hp
    obtain ⟨n, rfl⟩ := hp
    exact ⟨n, h⟩
  · have hn : f n ∈ ⋃ t, 𝒮 t := by rw [hf]; exact mem_range_self n
    obtain ⟨t, ht⟩ := mem_iUnion.mp hn
    refine ⟨(h4 t _ ht).1, fun α hα β hβ => ?_⟩
    exact ((h4 t _ ht).2 hα).1.trans ((h4 t _ ht).2 hβ).1.symm

/-- Members of the homogeneous sets for which the finite sets are disjoint outside the roots. -/
private theorem exists_choice {S : ℕ → Set T} {R : ℕ → Finset J}
    (h : ∀ n, Homogeneous g q (S n) (R n)) : ∃ β : ℕ → T, (∀ n, β n ∈ S n) ∧
      (∀ n, ∀ i ∈ g (β n), ∀ n', i ∈ R n' → i ∈ R n) ∧
      ∀ n n', n' < n → ∀ i ∈ g (β n), i ∈ g (β n') → i ∈ R n := by
  have h1 (n : ℕ) (C : {C : Set J // C.Countable}) := (h n).2.2 C.val C.property
  choose b hb hb' using h1
  let C : ℕ → {C : Set J // C.Countable} := fun n => Nat.rec
    ⟨⋃ n, (R n : Set J), countable_iUnion fun n => (R n).countable_toSet⟩
    (fun n C => ⟨C.val ∪ g (b n C), C.property.union (g (b n C)).countable_toSet⟩) n
  have hC (n : ℕ) : (C (n + 1)).val = (C n).val ∪ g (b n (C n)) := rfl
  have hmono : Monotone fun n => (C n).val :=
    monotone_nat_of_le_succ fun n => by rw [hC]; exact subset_union_left
  refine ⟨fun n => b n (C n), fun n => hb n _, fun n i hi n' hi' => hb' n _ i hi ?_,
    fun n n' hn i hi hi' => hb' n _ i hi ?_⟩
  · exact hmono (Nat.zero_le n) (mem_iUnion.mpr ⟨n', hi'⟩)
  · refine hmono (Nat.succ_le_of_lt hn) ?_
    rw [Nat.succ_eq_add_one]
    change i ∈ (C (n' + 1)).val
    rw [hC]
    exact .inr hi'

end Homogeneous

/-! ### Failure of countable paracompactness -/

variable {J : Type} [LinearOrder J] [WellFoundedLT J] {F : Frame J}

private theorem exists_open_of_countablyParacompact [CountablyParacompactSpace (Space F)] :
    ∃ V : ℕ → Set (Space F), (∀ n, IsOpen (V n)) ∧ (∀ n x, n ≤ x.2 → x ∈ V n) ∧
      ∀ x, ∃ n, x ∉ V n := by
  let L (n : ℕ) : Set (Space F) := {x | x.2 < n}
  obtain ⟨𝒱, h1, h2, h3, h4⟩ := CountablyParacompactSpace.locallyFinite_refinement (range L)
    (countable_range L) (by rintro _ ⟨n, rfl⟩; exact isOpen_level n)
    (sUnion_eq_univ_iff.mpr fun x => ⟨_, ⟨x.2 + 1, rfl⟩, Nat.lt_succ_self _⟩)
  refine ⟨fun n => ⋃₀ {v ∈ 𝒱 | ¬ v ⊆ L n}, fun n => isOpen_sUnion fun v hv => h1 v hv.1,
    fun n x hx => ?_, fun x => ?_⟩
  · obtain ⟨v, hv, hxv⟩ := sUnion_eq_univ_iff.mp h2 x
    exact ⟨v, ⟨hv, fun h => absurd (h hxv) (not_lt.mpr hx)⟩, hxv⟩
  · have h5 : ∀ v ∈ 𝒱, ∃ n, v ⊆ L n := by
      intro v hv
      obtain ⟨_, ⟨n, rfl⟩, h⟩ := h4 v hv
      exact ⟨n, h⟩
    choose! f hf using h5
    have h6 : (f '' {v ∈ 𝒱 | x ∈ v}).Finite := by
      refine Finite.image _ (((h3.point_finite x).image Subtype.val).subset ?_)
      rintro v ⟨hv, hxv⟩
      exact ⟨⟨v, hv⟩, hxv, rfl⟩
    obtain ⟨n, hn⟩ := h6.bddAbove
    refine ⟨n, ?_⟩
    rintro ⟨v, ⟨hv, h7⟩, hxv⟩
    exact h7 ((hf v hv).trans fun z hz => lt_of_lt_of_le hz (hn ⟨v, ⟨hv, hxv⟩, rfl⟩))

/-- The space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace (Space F) := by
  classical
  intro _
  obtain ⟨V, hVo, hV, hV'⟩ := exists_open_of_countablyParacompact (F := F)
  choose a ha using fun α : Pt => hV' (α, 0)
  let Z (i : ℕ) : Set (Space F) := closure {x | x.2 = 0 ∧ a x.1 = i}
  have hZc (i : ℕ) : IsClosed (Z i) := isClosed_closure
  have hZV (i : ℕ) : Disjoint (Z i) (V i) := by
    refine Disjoint.closure_left ?_ (hVo i)
    rw [disjoint_left]
    rintro ⟨α, m⟩ ⟨h1, h2⟩ h3
    obtain rfl : m = 0 := h1
    obtain rfl : a α = i := h2
    exact ha α h3
  have hm (α : Pt) : ∃ m : ℕ, ((α, m) : Space F) ∈ Z (a α) ∧ ((α, m + 1) : Space F) ∉ Z (a α) := by
    by_contra! h
    have h1 (m : ℕ) : ((α, m) : Space F) ∈ Z (a α) := by
      induction m with
      | zero => exact subset_closure (X := Space F) ⟨rfl, rfl⟩
      | succ m ih => exact h m ih
    exact disjoint_left.mp (hZV (a α)) (h1 (a α)) (hV _ _ le_rfl)
  choose m hm1 hm2 using hm
  have hg (α : Pt) : ∃ 𝒢 l E, Good F (α, m α + 1) 𝒢 l E ∧
      Disjoint (nhd F (sep F) (α, m α + 1) 𝒢 l E) (Z (a α)) := by
    obtain ⟨𝒢, l, E, h⟩ := (isClosed_iff (F := F) (Q := Z (a α))).mp (hZc (a α)) _ (hm2 α)
    obtain ⟨𝒢', l', E', h1, h2⟩ := exists_good (F := F) (α, m α + 1) 𝒢 l E
    exact ⟨𝒢', l', E', h2, h.mono_left h1⟩
  choose 𝒢 l E hG hZ using hg
  let q (α : Pt) (j : J) : Bool × List Bool :=
    (sep F j (α, m α + 1), (List.range (l α)).map (bit F j α))
  obtain ⟨S, R, hS, hR⟩ := exists_homogeneous 𝒢 q fun α => (a α, m α, l α)
  obtain ⟨β, hβ1, hβ2, hβ3⟩ := exists_choice 𝒢 q fun n => (hR n).1
  let U (j : J) : Val := if h : ∃ n, j ∈ 𝒢 (β n) ∧ j ∉ R n then
    (fun i => if i = m (β h.choose) then some (sep F j (β h.choose, m (β h.choose) + 1)) else none,
      (List.range (l (β h.choose))).map (bit F j (β h.choose))) else (fun _ => none, [])
  have hU1 (n : ℕ) (j : J) (h1 : j ∈ 𝒢 (β n)) (h2 : j ∉ R n) :
      U j = (fun i => if i = m (β n) then some (sep F j (β n, m (β n) + 1)) else none,
        (List.range (l (β n))).map (bit F j (β n))) := by
    have h : ∃ n, j ∈ 𝒢 (β n) ∧ j ∉ R n := ⟨n, h1, h2⟩
    have h3 : h.choose = n := by
      rcases lt_trichotomy h.choose n with h4 | h4 | h4
      · exact (h2 (hβ3 _ _ h4 j h1 h.choose_spec.1)).elim
      · exact h4
      · exact (h.choose_spec.2 (hβ3 _ _ h4 j h.choose_spec.1 h1)).elim
    simp only [U, dite_eq_left h, h3]
  have hU2 (n : ℕ) (j : J) (h1 : j ∈ R n) : U j = (fun _ => none, []) := by
    refine dite_eq_right ?_
    rintro ⟨n', h2, h3⟩
    exact h3 (hβ2 n' j h2 n h1)
  obtain ⟨α, hα1, hα2⟩ := F.exists_val (⋃ n, (𝒢 (β n) : Set J))
    (countable_iUnion fun n => (𝒢 (β n)).countable_toSet)
    (⋃ n, Prod.fst '' (E (β n) : Set (Pt × ℕ)))
    (countable_iUnion fun n => (E (β n)).countable_toSet.image _) U
  obtain ⟨n, hn⟩ := hS α
  obtain ⟨⟨hR1, hR2, -⟩, hR3⟩ := hR n
  have hθ := hR3 α hn (β n) (hβ1 n)
  simp only [Prod.mk.injEq] at hθ
  obtain ⟨h1, h2, h3⟩ := hθ
  have hval (j : J) (hj : j ∈ 𝒢 (β n)) : F.val α j = U j := hα2 j (mem_iUnion.mpr ⟨n, hj⟩)
  have hq (j : J) (hj : j ∈ R n) := hR2 α hn (β n) (hβ1 n) j hj
  simp only [q, Prod.mk.injEq] at hq
  have h4 : (α, m α) ∈ nhd F (sep F) (β n, m (β n) + 1) (𝒢 (β n)) (l (β n)) (E (β n)) := by
    refine (hG (β n)).mem ?_ ?_ ?_ ?_
    · change m α < m (β n) + 1
      lia
    · exact fun h => hα1 (mem_iUnion.mpr ⟨n, _, h, rfl⟩)
    · intro j hj i hi
      by_cases hjR : j ∈ R n
      · have h5 := (hq j hjR).2
        rw [h3] at h5
        exact List.map_inj_left.mp h5 i (List.mem_range.mpr hi)
      · have h5 : (F.val α j).2 = (List.range (l (β n))).map (bit F j (β n)) := by
          rw [hval j hj, hU1 n j hj hjR]
        change (F.val α j).2.getD i _ = _
        rw [h5]
        simp [List.getD, hi]
    · intro j hj hact hH hK
      by_cases hjR : j ∈ R n
      · have h5 : (F.val α j).1 (m α) = none := by rw [hval j hj, hU2 n j hjR]
        rw [sep_of_none hH hK h5]
        exact (hq j hjR).1
      · refine sep_of_some hact hH hK ?_
        change (F.val α j).1 (m α) = _
        rw [hval j hj, hU1 n j hj hjR]
        exact ite_eq_left h2
  exact disjoint_left.mp (hZ (β n)) h4 (h1 ▸ hm1 α)

end TopologyByExample.OpenProblems.Resolved.MarikSpace
