/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactNetworkTests
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.ForcingBaseTwin092
import TopologyByExample.Theorems.GDeltaProperties
import Mathlib.Topology.GDelta.Basic
import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.TypeStar

/-!
# Compact subsets of Rothberger spaces with countable pseudocharacter

An uncountable compact set would give a tree of uncountable remainders.
Two single selections suffice to follow a branch avoiding a finite subcover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.RothbergerCompact

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Every countable open cover of the space has a finite subfamily covering this set. -/
def Small (K : Set X) : Prop :=
  ∀ V : ℕ → Set X, (∀ n, IsOpen (V n)) → (∀ x, x ∈ ⋃ n, V n) →
    ∃ t : Finset ℕ, K ⊆ ⋃ i ∈ t, V i

private theorem select [Nonempty X] (h : Wins .point .one .sequence X)
    (V : ℕ → X → Set X) (ho : ∀ n x, IsOpen (V n x)) (hx : ∀ n x, x ∈ V n x) :
    ∃ f : ℕ → X, ∀ x, ∃ n, x ∈ V n (f n) := by
  obtain ⟨F, -, hw⟩ := h.out
  have hl (n : ℕ) : Legal .point (range (V n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (ho n), fun he ↦ (he rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact ⟨_, mem_range_self x, singleton_subset_iff.mpr (hx n x)⟩
  obtain ⟨hs, hc⟩ := hw _ hl
  have single (n : ℕ) : ∃ x, F (fun i ↦ range (V i)) n = {V n x} := by
    obtain ⟨s, he⟩ := (hs n).2
    obtain ⟨a, rfl⟩ := (hs n).1 (he.symm ▸ mem_singleton s)
    exact ⟨a, he⟩
  choose f hf using single
  refine ⟨f, fun x ↦ ?_⟩
  obtain ⟨s, hmem, hsub⟩ := hc {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
  rw [hf n, mem_singleton_iff] at hn
  exact ⟨n, hn ▸ hsub (mem_singleton x)⟩

private def Apart (F : ℕ → ℕ) (i j : ℕ) : Prop := F i < j ∨ F j < i

private theorem many_hits {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n))
    (hu : ∀ x m, ∃ i ≥ m, x ∈ U i) {F : ℕ → ℕ} (hm : Monotone F)
    (x : X) (m a : ℕ) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ s : Finset ℕ, s.card ≤ m →
      ∃ i ≥ a, W ⊆ U i ∧ ∀ j ∈ s, Apart F i j := by
  induction m generalizing a with
  | zero =>
    obtain ⟨i, hi, hx⟩ := hu x a
    refine ⟨U i, ho i, hx, fun s hs ↦ ⟨i, hi, subset_rfl, ?_⟩⟩
    exact fun j hj ↦ False.elim (Nat.not_lt_of_ge hs (Finset.card_pos.mpr ⟨j, hj⟩))
  | succ m ih =>
    obtain ⟨i, hi, hx⟩ := hu x a
    obtain ⟨W, hw, hxw, h⟩ := ih (max a (F (F i) + 1))
    refine ⟨U i ∩ W, (ho i).inter hw, ⟨hx, hxw⟩, fun s hs ↦ ?_⟩
    by_cases he : ∀ j ∈ s, Apart F i j
    · exact ⟨i, hi, inter_subset_left, he⟩
    push Not at he
    obtain ⟨j, hj, hbad⟩ := he
    obtain ⟨k, hk, hsub, hsep⟩ := h (s.erase j) (by
      rw [Finset.card_erase_of_mem hj]
      omega)
    refine ⟨k, le_trans (le_max_left _ _) hk, inter_subset_right.trans hsub, ?_⟩
    intro t ht
    by_cases hte : t = j
    · subst t
      have hjle : j ≤ F i := le_of_not_gt fun hl ↦ hbad (Or.inl hl)
      exact Or.inr ((hm hjle).trans_lt ((le_max_right _ _).trans hk))
    exact hsep t (Finset.mem_erase.mpr ⟨hte, ht⟩)

private theorem sparse_hits [Nonempty X] (h : Wins .point .one .sequence X)
    {K : Set X} (hk : Small K) {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n))
    (hu : ∀ x m, ∃ i ≥ m, x ∈ U i) {F : ℕ → ℕ} (hm : Monotone F) (a : ℕ) :
    ∃ s : Finset ℕ, (∀ i ∈ s, a ≤ i) ∧ (∀ i ∈ s, ∀ j ∈ s, i < j → Apart F i j) ∧
      K ⊆ ⋃ i ∈ s, U i := by
  choose V hv hx hs using fun m x ↦ many_hits ho hu hm x m a
  obtain ⟨f, hf⟩ := select h V hv hx
  obtain ⟨t, ht⟩ := hk (fun n ↦ V n (f n)) (fun n ↦ hv n _)
    (fun x ↦ mem_iUnion.mpr (hf x))
  suffices ∀ t : Finset ℕ, ∃ s : Finset ℕ, s.card ≤ t.card ∧ (∀ i ∈ s, a ≤ i) ∧
      (∀ i ∈ s, ∀ j ∈ s, i < j → Apart F i j) ∧
      (⋃ i ∈ t, V i (f i)) ⊆ ⋃ i ∈ s, U i by
    obtain ⟨s, -, ha, hb, hc⟩ := this t
    exact ⟨s, ha, hb, ht.trans hc⟩
  intro b
  induction b using Finset.induction_on_max with
  | empty => exact ⟨∅, le_rfl, by simp, by simp, by simp⟩
  | insert m b hlt ih =>
    obtain ⟨s, hcard, ha, hb, hc⟩ := ih
    have hbm : b.card ≤ m :=
      (Finset.card_le_card (show b ⊆ Finset.range m from fun i hi ↦
        Finset.mem_range.mpr (hlt i hi))).trans_eq (Finset.card_range _)
    obtain ⟨k, hk, hsub, he⟩ := hs m (f m) s (hcard.trans hbm)
    refine ⟨insert k s, ?_, ?_, ?_, ?_⟩
    · rw [Finset.card_insert_of_notMem (show m ∉ b from fun h ↦ lt_irrefl m (hlt m h))]
      exact (Finset.card_insert_le _ _).trans (Nat.add_le_add_right hcard 1)
    · intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi₀
      · exact hk
      exact ha i hi₀
    · intro i hi j hj hij
      rcases Finset.mem_insert.mp hi with rfl | hi₀ <;>
        rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (lt_irrefl _ hij).elim
      · exact he _ hj
      · exact Or.symm (he _ hi₀)
      exact hb _ hi₀ _ hj hij
    · simp only [Finset.set_biUnion_insert]
      exact union_subset_union hsub hc

omit [TopologicalSpace X] in
private theorem avoid {A U : ℕ → Set X} {F : ℕ → ℕ} (hF : ∀ i, i ≤ F i)
    (step : ∀ i j, j ≤ i → ∃ k ≤ F i, A k ⊆ A j \ U i)
    (large : ∀ j, (A j).Nonempty) (s : Finset ℕ) (a : ℕ)
    (ha : ∀ i ∈ s, a ≤ i) (hs : ∀ i ∈ s, ∀ j ∈ s, i < j → Apart F i j) :
    ∃ x ∈ A a, x ∉ ⋃ i ∈ s, U i := by
  induction s using Finset.induction_on_min generalizing a with
  | empty =>
    obtain ⟨x, hx⟩ := large a
    exact ⟨x, hx, by simp⟩
  | insert i s hlt ih =>
    obtain ⟨k, hk, hsub⟩ := step i a (ha i (Finset.mem_insert_self _ _))
    have hnext (j : ℕ) (hj : j ∈ s) : k ≤ j := by
      have h := hs i (Finset.mem_insert_self _ _) j (Finset.mem_insert_of_mem hj) (hlt j hj)
      exact hk.trans (h.resolve_right (not_lt.mpr ((hlt j hj).le.trans (hF j)))).le
    obtain ⟨x, hx, hx'⟩ := ih k hnext
      (fun _ hi _ hj ↦ hs _ (Finset.mem_insert_of_mem hi) _ (Finset.mem_insert_of_mem hj))
    refine ⟨x, (hsub hx).1, ?_⟩
    rw [Finset.set_biUnion_insert]
    exact fun h ↦ hx' (h.resolve_left (hsub hx).2)

private theorem thin [Nonempty X] (h : Wins .point .one .sequence X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) (A : Set X) (ha : ¬A.Countable) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ x, ∃ n, x ∈ U n) ∧
      ∀ n, ¬(A \ U n).Countable := by
  have step (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ¬(A \ V).Countable := by
    obtain ⟨V, ho, hx⟩ := (hg x).eq_iInter_nat
    have he : ∃ n, ¬(A \ V n).Countable := by
      by_contra! hf
      apply ha
      refine ((countable_singleton x).union (countable_iUnion hf)).mono ?_
      intro y hy
      by_cases hxy : y = x
      · exact Or.inl hxy
      have hn : y ∉ ⋂ n, V n := by rw [← hx]; exact hxy
      rw [mem_iInter, not_forall] at hn
      obtain ⟨n, hn⟩ := hn
      exact Or.inr (mem_iUnion.mpr ⟨n, hy, hn⟩)
    obtain ⟨n, hn⟩ := he
    exact ⟨V n, ho n, mem_iInter.mp (hx ▸ mem_singleton x) n, hn⟩
  choose V ho hx hl using step
  obtain ⟨f, hf⟩ := select h (fun _ ↦ V) (fun _ ↦ ho) (fun _ ↦ hx)
  exact ⟨fun n ↦ V (f n), fun n ↦ ho _, hf, fun n ↦ hl _⟩

private theorem tree [Nonempty X] (h : Wins .point .one .sequence X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) {K : Set X} (hl : ¬K.Countable) :
    ∃ (A : ℕ → Set X) (V : ℕ → X → Set X) (a : ℕ), A a = K ∧ (∀ i, (A i).Nonempty) ∧
      (∀ i x, IsOpen (V i x)) ∧ (∀ i x, x ∈ V i x) ∧
      ∀ i x, ∃ j, A j ⊆ A i \ V i x := by
  let T := {S : Set X // ¬S.Countable}
  choose U ho hc hd using fun S : T ↦ thin h hg S.val S.property
  let A : List ℕ → T := List.rec ⟨K, hl⟩ fun n _ S ↦ ⟨S.val \ U S n, hd S n⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (List ℕ)
  obtain ⟨a, ha⟩ := he []
  choose g hg' using hc
  refine ⟨fun i ↦ (A (e i)).val, fun i x ↦ U (A (e i)) (g (A (e i)) x), a,
    by dsimp only; rw [ha], fun i ↦ ?_, fun i x ↦ ho _ _, fun i x ↦ hg' _ _, ?_⟩
  · apply ne_empty_iff_nonempty.mp
    change (A (e i)).val ≠ ∅
    exact fun h0 ↦ (A (e i)).property (by rw [h0]; exact countable_empty)
  intro i x
  obtain ⟨j, hj⟩ := he (g (A (e i)) x :: e i)
  exact ⟨j, by dsimp only; rw [hj]⟩

/-- The relative form only needs a finite subcover of the set from each countable cover. -/
theorem countable_of_small (h : Wins .point .one .sequence X) (hg : ∀ x : X, IsGδ ({x} : Set X))
    {K : Set X} (hk : Small K) : K.Countable := by
  by_contra hl
  have : Nonempty X := (ne_empty_iff_nonempty.mp (show K ≠ ∅ from
    fun he ↦ hl (he.symm ▸ countable_empty))).to_subtype |>.map Subtype.val
  obtain ⟨A, V, a, ha, hne, ho, hx, step⟩ := tree h hg hl
  choose g hg' using step
  let W (n : ℕ) (x : X) := ⋂ i ∈ Finset.range (n + 1), V i x
  have hw (n : ℕ) (x : X) : IsOpen (W n x) :=
    isOpen_biInter_finset fun _ _ ↦ ho _ _
  have hxw (n : ℕ) (x : X) : x ∈ W n x := mem_iInter₂.mpr fun _ _ ↦ hx _ _
  choose f hf using fun m : ℕ ↦ select h (fun n ↦ W (Nat.pair m n))
    (fun _ ↦ hw _) (fun _ ↦ hxw _)
  let u (n : ℕ) := f (Nat.unpair n).1 (Nat.unpair n).2
  let U (n : ℕ) := W n (u n)
  have hu (x : X) (m : ℕ) : ∃ i ≥ m, x ∈ U i := by
    obtain ⟨n, hn⟩ := hf m x
    exact ⟨Nat.pair m n, Nat.left_le_pair _ _, by simpa only [U, u, Nat.unpair_pair]⟩
  let b (n : ℕ) := max n ((Finset.range (n + 1)).sup fun j ↦ g j (u n))
  let F (n : ℕ) := (Finset.range (n + 1)).sup b
  have hb (n : ℕ) : b n ≤ F n := Finset.le_sup (f := b) (Finset.self_mem_range_succ n)
  have hm : Monotone F := fun _ _ hle ↦
    Finset.sup_le fun _ hx ↦ Finset.le_sup (Finset.range_mono (Nat.succ_le_succ hle) hx)
  have hf' (n : ℕ) : n ≤ F n := le_trans (le_max_left _ _) (hb n)
  have next (i j : ℕ) (hji : j ≤ i) : ∃ k ≤ F i, A k ⊆ A j \ U i := by
    have hj : j ∈ Finset.range (i + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hji)
    refine ⟨g j (u i), le_trans ?_ (hb i), ?_⟩
    · exact le_trans (Finset.le_sup (f := fun k ↦ g k (u i)) hj) (le_max_right _ _)
    exact (hg' j (u i)).trans (sdiff_subset_sdiff_right
      (show U i ⊆ V j (u i) from iInter₂_subset j hj))
  obtain ⟨s, hmin, hs, hcov⟩ := sparse_hits h hk (fun n ↦ hw n (u n)) hu hm a
  obtain ⟨x, hmem, hmiss⟩ := avoid hf' next hne s a hmin hs
  exact hmiss (hcov (ha ▸ hmem))

/-- Every compact subset of a Rothberger space with countable pseudocharacter is countable. -/
theorem countable (h : Wins .point .one .sequence X) (hg : ∀ x : X, IsGδ ({x} : Set X))
    {K : Set X} (hk : IsCompact K) : K.Countable :=
  countable_of_small h hg (fun V ho hc ↦ hk.elim_finite_subcover V ho (fun x _ ↦ hc x))

/-- A σ-relatively compact Rothberger space with countable pseudocharacter is countable. -/
theorem countable_space [hr : SigmaRelative X] (h : Wins .point .one .sequence X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : Countable X := by
  classical
  obtain ⟨s, he, hs⟩ := hr.out
  rw [← countable_univ_iff, ← he]
  refine countable_iUnion fun n ↦ countable_of_small h hg ?_
  intro V ho hc
  have hl : Legal .point (range V) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr ho, fun he ↦ (he rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc x)
    exact ⟨_, mem_range_self i, singleton_subset_iff.mpr hi⟩
  obtain ⟨W, hw, hf, hc'⟩ := hs n _ hl
  choose! g hg' using fun U (hu : U ∈ W) ↦ hw hu
  refine ⟨(hf.image g).toFinset, fun x hx ↦ ?_⟩
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc' hx)
  exact mem_iUnion₂.mpr ⟨g U, (hf.image g).mem_toFinset.mpr (mem_image_of_mem g hu),
    by rw [hg' U hu]; exact hx⟩

/-- Paths have countable compact image, hence are constant by Sierpiński's theorem. -/
theorem pathless (h : Wins .point .one .sequence X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : TotallyPathDisconnectedSpace X := by
  have : T1Space X := t1Space_of_gdeltaPoints hg
  refine ⟨fun x y hxy ↦ ?_⟩
  let p := hxy.somePath
  have : Countable (range p) := (countable h hg (isCompact_range p.continuous)).to_subtype
  have he := PreconnectedSpace.constant_of_countable (f := Set.rangeFactorization p)
    (x := 0) (y := 1) inferInstance p.continuous.rangeFactorization
  have hp : p 0 = p 1 := congrArg Subtype.val he
  simpa only [Path.source, Path.target] using hp

/-- Countable tightness follows by testing on the countable compact subspaces. -/
theorem tight [CompactlyCoherentSpace X] (h : Wins .point .one .sequence X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : CountablyTightSpace X := by
  refine countablyTight_of_compact_tests fun K hk ↦ ?_
  have : Countable K := (countable h hg hk).to_subtype
  exact ⟨fun A _ hx ↦ ⟨A, subset_rfl, A.to_countable, hx⟩⟩

end TopologyByExample.RothbergerCompact
