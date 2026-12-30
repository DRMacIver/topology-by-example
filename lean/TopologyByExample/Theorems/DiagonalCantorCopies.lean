/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopies
import TopologyByExample.Theorems.AlsterCompactDiagonal

/-!
# Cantor copies from a Gδ diagonal

In an uncountable compact space with a Gδ diagonal, split closed
uncountable sets in two while deciding membership in countably many
separating sets. The resulting branch map is an embedding. Closed
siblings let us read off the bits even without Hausdorff separation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.GDeltaSpace

variable {X : Type*} [TopologicalSpace X]

/-- A closed uncountable piece retained in the construction. -/
private structure Piece (X : Type*) [TopologicalSpace X] where
  /-- The underlying set. -/
  carrier : Set X
  /-- The set is closed. -/
  closed : IsClosed carrier
  /-- The set is uncountable. -/
  large : ¬ carrier.Countable

/-- Retain an uncountable closed part on the outside of a Gδ set. -/
private theorem outside (P : Piece X) {S : Set X} (hs : IsGδ S)
    (h : ¬ (P.carrier ∩ Sᶜ).Countable) :
    ∃ Q : Piece X, Q.carrier ⊆ P.carrier ∩ Sᶜ := by
  obtain ⟨U, ho, he⟩ := hs.eq_iInter_nat
  obtain ⟨n, hn⟩ : ∃ n, ¬ (P.carrier ∩ (U n)ᶜ).Countable := by
    by_contra! hall
    apply h
    rw [he, compl_iInter, inter_iUnion]
    exact countable_iUnion hall
  refine ⟨⟨_, P.closed.inter (ho n).isClosed_compl, hn⟩, inter_subset_inter_right _ ?_⟩
  exact compl_subset_compl.mpr (he ▸ iInter_subset U n)

/-- Some member of a countable separating family splits the piece into two
uncountable parts. Otherwise discard the small sides simultaneously. -/
private theorem cuts (D : ℕ → Set X)
    (sep : ∀ x y : X, x ≠ y → ∃ n, x ∈ D n ∧ y ∉ D n) (P : Piece X) :
    ∃ n, ¬ (P.carrier ∩ D n).Countable ∧ ¬ (P.carrier ∩ (D n)ᶜ).Countable := by
  classical
  by_contra! bad
  let E (n : ℕ) := if (P.carrier ∩ D n).Countable then P.carrier ∩ D n
    else P.carrier ∩ (D n)ᶜ
  have small (n : ℕ) : (E n).Countable := by
    unfold E
    split
    · assumption
    · exact bad n ‹_›
  have hs : (P.carrier \ ⋃ n, E n).Subsingleton := by
    intro x hx y hy
    by_contra h
    obtain ⟨n, hxD, hyD⟩ := sep x y h
    by_cases he : (P.carrier ∩ D n).Countable
    · exact hx.2 (mem_iUnion.mpr ⟨n, by unfold E; rw [ite_eq_left he]; exact ⟨hx.1, hxD⟩⟩)
    · exact hy.2 (mem_iUnion.mpr ⟨n, by unfold E; rw [ite_eq_right he]; exact ⟨hy.1, hyD⟩⟩)
  apply P.large
  refine (hs.countable.union (countable_iUnion small)).mono fun x hx ↦ ?_
  exact or_iff_not_imp_right.mpr fun hn ↦ ⟨hx, hn⟩

private theorem next_pair [CompactSpace X] (hd : IsGδ (diagonal X))
    (D : ℕ → Set X) (hc : ∀ n, IsClosed (D n))
    (sep : ∀ x y : X, x ≠ y → ∃ n, x ∈ D n ∧ y ∉ D n) (n : ℕ) (P : Piece X) :
    ∃ Q : Bool → Piece X, (∀ b, (Q b).carrier ⊆ P.carrier) ∧
      (∀ b, (Q b).carrier ⊆ D n ∨ (Q b).carrier ⊆ (D n)ᶜ) ∧
      Disjoint (Q false).carrier (Q true).carrier := by
  have dec : ∃ R : Piece X, R.carrier ⊆ P.carrier ∧
      (R.carrier ⊆ D n ∨ R.carrier ⊆ (D n)ᶜ) := by
    by_cases h : (P.carrier ∩ D n).Countable
    · have h' : ¬ (P.carrier ∩ (D n)ᶜ).Countable := by
        intro he
        apply P.large
        refine (h.union he).mono fun x hx ↦ ?_
        by_cases hxD : x ∈ D n
        · exact Or.inl ⟨hx, hxD⟩
        · exact Or.inr ⟨hx, hxD⟩
      obtain ⟨R, hr⟩ := outside P (compact_isGdelta hd (hc n).isCompact) h'
      exact ⟨R, hr.trans inter_subset_left, .inr (hr.trans inter_subset_right)⟩
    exact ⟨⟨_, P.closed.inter (hc n), h⟩, inter_subset_left, .inl inter_subset_right⟩
  obtain ⟨R, hr, hdec⟩ := dec
  obtain ⟨k, hk, hk'⟩ := cuts D sep R
  obtain ⟨T, ht⟩ := outside R (compact_isGdelta hd (hc k).isCompact) hk'
  let S : Piece X := ⟨_, R.closed.inter (hc k), hk⟩
  let Q (b : Bool) := if b then T else S
  have hq (b : Bool) : (Q b).carrier ⊆ R.carrier := by
    cases b
    · exact inter_subset_left
    · exact ht.trans inter_subset_left
  refine ⟨Q, fun b ↦ (hq b).trans hr,
    fun b ↦ hdec.imp (hq b).trans (hq b).trans, ?_⟩
  exact Set.disjoint_left.mpr fun _ hx hy ↦ (ht hy).2 hx.2

private theorem common [CompactSpace X] (P : ℕ → Piece X)
    (hd : ∀ n, (P (n + 1)).carrier ⊆ (P n).carrier) :
    ∃ x, ∀ n, x ∈ (P n).carrier := by
  have hn (n : ℕ) : (P n).carrier.Nonempty :=
    Set.ne_empty_iff_nonempty.mp fun h ↦ (P n).large (h.symm ▸ countable_empty)
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (P n).carrier) hd hn (P 0).closed.isCompact fun n ↦ (P n).closed
  exact ⟨x, mem_iInter.mp hx⟩

/-- Every neighbourhood of the unique branch point contains a whole stage. -/
private theorem inside [CompactSpace X] (P : ℕ → Piece X)
    (hd : ∀ n, (P (n + 1)).carrier ⊆ (P n).carrier) {x : X}
    (he : ∀ y, (∀ n, y ∈ (P n).carrier) → y = x)
    {U : Set X} (hu : IsOpen U) (hx : x ∈ U) : ∃ n, (P n).carrier ⊆ U := by
  by_contra! h
  let C (n : ℕ) := (P n).carrier ∩ Uᶜ
  have hc (n : ℕ) : IsClosed (C n) := (P n).closed.inter hu.isClosed_compl
  have hn (n : ℕ) : (C n).Nonempty := by
    obtain ⟨y, hy, hy'⟩ := Set.not_subset.mp (h n)
    exact ⟨y, hy, hy'⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed C
    (fun n ↦ inter_subset_inter_left _ (hd n)) hn (hc 0).isCompact hc
  have e := he y fun n ↦ (mem_iInter.mp hy n).1
  exact (mem_iInter.mp hy 0).2 (e.symm ▸ hx)

private abbrev Branch := ℕ → Bool

/-- The forward implication uses shrinking along a branch. The converse
reads each digit by avoiding the other closed child of the current node. -/
private theorem branch_embedding [CompactSpace X] (P : Branch → ℕ → Piece X)
    (start : ∀ a b, P a 0 = P b 0)
    (step : ∀ a b n, P a n = P b n → a n = b n → P a (n + 1) = P b (n + 1))
    (apart : ∀ a n, ∃ S : Set X, IsClosed S ∧ Disjoint (P a (n + 1)).carrier S ∧
      ∀ b, P b n = P a n → b n ≠ a n → (P b (n + 1)).carrier ⊆ S)
    (down : ∀ a n, (P a (n + 1)).carrier ⊆ (P a n).carrier)
    (f : Branch → X) (mem : ∀ a n, f a ∈ (P a n).carrier)
    (unique : ∀ a y, (∀ n, y ∈ (P a n).carrier) → y = f a) : IsEmbedding f := by
  have forward (a : Branch) : Tendsto f (𝓝 a) (𝓝 (f a)) := by
    have agree (n : ℕ) : ∀ᶠ b in 𝓝 a, P b n = P a n := by
      induction n with
      | zero => exact .of_forall fun b ↦ start b a
      | succ n ih =>
        have hd : ∀ᶠ b in 𝓝 a, b n = a n :=
          (continuous_apply n).continuousAt (isOpen_discrete {a n} |>.mem_nhds rfl)
        filter_upwards [ih, hd] with b h k using step b a n h k
    rw [tendsto_nhds]
    intro U hu hx
    obtain ⟨n, hn⟩ := inside (P a) (down a) (unique a) hu hx
    filter_upwards [agree n] with b hb
    exact hn (hb ▸ mem b n)
  have back (a : Branch) (l : Filter Branch) (ht : Tendsto f l (𝓝 (f a))) :
      l ≤ 𝓝 a := by
    have digit (n : ℕ) (h : ∀ᶠ b in l, P b n = P a n) : ∀ᶠ b in l, b n = a n := by
      obtain ⟨S, hs, hd, hS⟩ := apart a n
      have hfa : f a ∈ Sᶜ := Set.disjoint_left.mp hd (mem a _)
      filter_upwards [h, ht (hs.isOpen_compl.mem_nhds hfa)] with b hb hfb
      exact by_contra fun hne ↦ hfb (hS b hb hne (mem b _))
    have agree (n : ℕ) : ∀ᶠ b in l, P b n = P a n := by
      induction n with
      | zero => exact .of_forall fun b ↦ start b a
      | succ n ih =>
        filter_upwards [ih, digit n ih] with b h k using step b a n h k
    exact tendsto_id'.mp (tendsto_pi_nhds.mpr fun n ↦
      tendsto_const_nhds.congr' ((digit n (agree n)).mono fun _ h ↦ h.symm))
  refine ⟨isInducing_iff_nhds.mpr fun a ↦ le_antisymm (tendsto_iff_comap.mp (forward a))
    (back a _ tendsto_comap), ?_⟩
  intro a b e
  have ht : Tendsto f (pure a) (𝓝 (f b)) := e ▸ tendsto_pure_nhds f a
  exact tendsto_nhds_unique (tendsto_pure_nhds id a) (tendsto_id'.mpr (back b _ ht))

/-- A compact space with a Gδ diagonal contains a Cantor copy as soon as
it is uncountable. No separation hypothesis is needed. -/
theorem cantor_of_uncountable [CompactSpace X] (hd : IsGδ (diagonal X))
    (hu : ¬ Countable X) : ContainsCantorSet X := by
  classical
  obtain ⟨B, hb, hc, hs⟩ := closed_separating hd
  obtain ⟨D, he⟩ := (hb.insert univ).exists_eq_range (insert_nonempty _ _)
  have hcl (n : ℕ) : IsClosed (D n) := by
    have h : D n ∈ insert univ B := he.symm ▸ mem_range_self n
    rcases h with h | h
    · rw [show D n = univ from h]
      exact isClosed_univ
    · exact hc _ h
  have sep (x y : X) (h : x ≠ y) : ∃ n, x ∈ D n ∧ y ∉ D n := by
    obtain ⟨S, hS, hx, hy⟩ := hs x y h
    obtain ⟨n, rfl⟩ := show S ∈ range D from he ▸ mem_insert_of_mem _ hS
    exact ⟨n, hx, hy⟩
  choose Q hsub hdec hdis using next_pair hd D hcl sep
  let root : Piece X := ⟨univ, isClosed_univ, fun h ↦ hu (countable_univ_iff.mp h)⟩
  let P (a : Branch) : ℕ → Piece X :=
    Nat.rec (motive := fun _ ↦ Piece X) root (fun n R ↦ Q n R (a n))
  have step (a : Branch) (n : ℕ) : P a (n + 1) = Q n (P a n) (a n) := rfl
  have down (a : Branch) (n : ℕ) : (P a (n + 1)).carrier ⊆ (P a n).carrier :=
    hsub n (P a n) (a n)
  choose f hf using fun a ↦ common (P a) (down a)
  refine ⟨f, branch_embedding P (fun _ _ ↦ rfl) ?_ ?_ down f hf ?_⟩
  · intro a b n h k
    rw [step, step, h, k]
  · intro a n
    refine ⟨(Q n (P a n) (!(a n))).carrier, (Q n (P a n) (!(a n))).closed, ?_, ?_⟩
    · rw [step]
      cases a n
      · exact hdis n (P a n)
      · exact (hdis n (P a n)).symm
    · intro b h k
      have e : b n = !(a n) := by
        cases h₁ : a n <;> cases h₂ : b n <;> simp [h₁, h₂] at k ⊢
      rw [step, h, e]
  · intro a y hy
    by_contra h
    obtain ⟨n, hyD, hfD⟩ := sep y (f a) h
    rcases hdec n (P a n) (a n) with h | h
    · exact hfD (h (hf a (n + 1)))
    · exact h (hy (n + 1)) hyD

/-- A Gδ diagonal makes the absence of Cantor copies equivalent to
countability of all compact sets. -/
theorem compactSetsCountable_of_no_cantor (hd : IsGδ (diagonal X))
    (hn : ¬ ContainsCantorSet X) : CompactSetsCountable X := by
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have he : diagonal K = (fun z : K × K ↦ (z.1.val, z.2.val)) ⁻¹' diagonal X := by
    ext z
    exact ⟨fun h ↦ congrArg Subtype.val h, fun h ↦ Subtype.ext h⟩
  have hK : IsGδ (diagonal K) := by
    rw [he]
    exact hd.preimage (by fun_prop)
  by_contra hu
  exact hn ((cantor_of_uncountable hK (fun h ↦ hu h.to_set)).embedding IsEmbedding.subtypeVal)

end TopologyByExample.GDeltaSpace

end
