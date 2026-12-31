/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Tactic

/-!
# Compact families of countable subsets of the first uncountable ordinal

For each index β, require that whenever two labels above β are both
selected, the earlier label has small code in the numbering at the later
one. Each resulting selection is countable. Every finite selection works
at all but finitely many indices. This obstructs a monotone cofinal
compact cover parametrized by Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.StrongInterval

open OmegaOne

private def selections (b : OmegaOne) : Set (OmegaOne → Bool) :=
  {s | ∀ i j : OmegaOne, b < i → i < j → coherentSeq j b < coherentSeq j i →
    ¬ (s i = true ∧ s j = true)}

private theorem compact_selections (b : OmegaOne) : IsCompact (selections b) := by
  apply IsClosed.isCompact
  unfold selections
  simp only [ofPred_forall]
  refine isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ ?_
  have h (k : OmegaOne) : IsOpen {s : OmegaOne → Bool | s k = true} :=
    IsOpen.preimage (f := fun s : OmegaOne → Bool ↦ s k)
      (continuous_apply k) (isOpen_discrete ({true} : Set Bool))
  exact ((h i).inter (h j)).isClosed_compl

private theorem countable_selection (b : OmegaOne) {s : OmegaOne → Bool}
    (hs : s ∈ selections b) : {i | s i = true}.Countable := by
  classical
  let T := {i | b < i ∧ s i = true}
  suffices T.Countable from ((countable_Iic b).union this).mono fun i hi ↦
    or_iff_not_imp_left.mpr fun h ↦ ⟨lt_of_not_ge h, hi⟩
  by_contra hn
  have hi : T.Infinite := fun hf ↦ hn hf.countable
  let f := hi.natEmbedding T
  let g (n : ℕ) := (f n).val
  obtain ⟨a, ha⟩ := bddAbove_of_countable (countable_range g)
  obtain ⟨j, hj, hj'⟩ := not_subset.mp (show ¬ T ⊆ Iic a from
    fun h ↦ hn ((countable_Iic a).mono h))
  have hinj : Injective g := Subtype.val_injective.comp f.injective
  refine (infinite_range_of_injective hinj)
    ((finite_coherentSeq_le j (coherentSeq j b)).subset ?_)
  rintro _ ⟨n, rfl⟩
  have hlt : g n < j := (ha (mem_range_self n)).trans_lt (lt_of_not_ge hj')
  exact ⟨hlt, le_of_not_gt fun h ↦ hs _ _ (f n).property.1 hlt h ⟨(f n).property.2, hj.2⟩⟩

private theorem finite_exceptions {s : OmegaOne → Bool} (hs : {i | s i = true}.Finite) :
    {b | s ∉ selections b}.Finite := by
  refine (hs.biUnion fun i _ ↦ hs.biUnion fun j _ ↦
    finite_coherentSeq_le j (coherentSeq j i)).subset ?_
  intro b hb
  change ¬ ∀ i j, _ at hb
  push Not at hb
  obtain ⟨i, j, hb, hij, hlt, hi, hj⟩ := hb
  exact mem_biUnion hi (mem_biUnion hj ⟨hb.trans hij, hlt.le⟩)

private theorem calibre (p : OmegaOne → ℕ → ℕ) :
    ∃ q : ℕ → ℕ, {i | p i ≤ q}.Infinite := by
  classical
  let A (n : ℕ) (s : Fin n → ℕ) := {i | ∀ k : Fin n, p i k = s k}
  let B (n : ℕ) := ⋃ s, ⋃ (_ : (A n s).Countable), A n s
  have hb : (⋃ n, B n).Countable :=
    countable_iUnion fun n ↦ countable_iUnion fun s ↦ countable_iUnion fun h ↦ h
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem (⋃ n, B n)).mp (fun h ↦
    (not_countable_univ_iff (α := OmegaOne)).mpr inferInstance (h ▸ hb))
  have step (n : ℕ) (i : OmegaOne) : ∃ j > i, ∀ k < n, p j k = p a k := by
    by_contra! h
    refine ha (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨fun k ↦ p a k, ?_, fun _ ↦ rfl⟩⟩)
    refine (countable_Iic i).mono (fun j hj ↦ mem_Iic.mpr (le_of_not_gt fun hgt ↦ ?_))
    obtain ⟨k, hk, hk'⟩ := h j hgt
    exact hk' (hj ⟨k, hk⟩)
  choose f hf hg using step
  let g := Nat.rec (motive := fun _ ↦ OmegaOne) a f
  have hmono : StrictMono g := strictMono_nat_of_lt_succ fun n ↦ hf n (g n)
  have bound (k : ℕ) : ∃ m, ∀ n, p (g n) k ≤ m := by
    obtain ⟨m, hm⟩ := ((finite_Iic (k + 1)).image fun i ↦ p (g i) k).bddAbove
    refine ⟨max m (p a k), fun n ↦ ?_⟩
    rcases le_or_gt n (k + 1) with h | h
    · exact (hm (mem_image_of_mem _ h)).trans (le_max_left _ _)
    cases n with
    | zero => omega
    | succ n => exact (hg n (g n) k (by omega)).le.trans (le_max_right _ _)
  choose q hq using bound
  refine ⟨q, (infinite_range_of_injective hmono.injective).mono ?_⟩
  rintro _ ⟨n, rfl⟩
  exact fun k ↦ hq k n

/-- All finite selections must work simultaneously in one piece. -/
public theorem finite_selections {Z : Type} [TopologicalSpace Z]
    (S : Set Z) (D : (ℕ → ℕ) → Set Z) (hm : Monotone D)
    (hc : ∀ K, IsCompact K → K ⊆ S → ∃ p, K ⊆ D p)
    (g : (OmegaOne → Bool) → Z) (hg : Continuous g)
    (hs : ∀ s, {i | s i = true}.Countable → g s ∈ S) :
    ∃ p, ∀ s, {i | s i = true}.Finite → g s ∈ D p := by
  choose p hp using fun b ↦ hc _ ((compact_selections b).image hg) (by
    rintro _ ⟨s, h, rfl⟩
    exact hs s (countable_selection b h))
  obtain ⟨q, hq⟩ := calibre p
  refine ⟨q, fun s h ↦ ?_⟩
  obtain ⟨b, hb, h'⟩ := not_subset.mp (show ¬ {i | p i ≤ q} ⊆ {b | s ∉ selections b}
    from fun hsub ↦ hq ((finite_exceptions h).subset hsub))
  exact hm hb (hp b (mem_image_of_mem g (by_contra h')))

end TopologyByExample.OpenProblems.Resolved.StrongInterval
