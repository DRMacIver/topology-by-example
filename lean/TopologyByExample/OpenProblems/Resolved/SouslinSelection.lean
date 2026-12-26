/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchSums
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import Mathlib.Data.Finset.Option
public import Mathlib.Basic.Finite.Prod

/-!
# A Souslin tree separates `S₁(𝒟_open, 𝒟_open)` from `S₁(𝒟_Ω, 𝒟_Ω)`

Let `X` be the sum of two copies of the branch space of a normal binary Souslin tree; it is a
Hausdorff space with a base of clopen sets. It satisfies `S₁(𝒟_open, 𝒟_open)`, because a dense and
upwards closed set of nodes contains a whole countable level. It does not satisfy
`S₁(𝒟_Ω, 𝒟_Ω)`: consider the finite unions of cones in which no node used in the first copy is
comparable with a node used in the second copy. Given countably many of them, take a node `s`
above the levels of all nodes used. None of them meets the cone of the first child of `s` in the
first copy and the cone of the second child in the second copy.

So the existence of such a space, asked for in TBE-OP-2606 (M. Scheepers, *Selection principles in
topology*, in E. Pearl (ed.), *Open Problems in Topology II*), is consistent with ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.BranchSums

open SuslinLine Opit2Ch01To17

variable {T : BinarySouslinTree}

/-- The space satisfies `S₁(𝒟_open, 𝒟_open)`. -/
theorem selectionS1_openDense (T : BinarySouslinTree) :
    SelectionS1 (openDenseFamilies (Space T)) (openDenseFamilies (Space T)) := by
  intro 𝒰 h𝒰
  have h1 (k : ℕ × Bool) : ∃ α, ∀ t : T.Node, α ≤ T.height t → ∃ U ∈ 𝒰 k.1, cone k.2 t ⊆ U := by
    refine exists_level (D := {t | ∃ U ∈ 𝒰 k.1, cone k.2 t ⊆ U}) ?_ fun s ↦ ?_
    · rintro s ⟨U, hU, hs⟩ t hst
      exact ⟨U, hU, (cone_mono _ hst).trans hs⟩
    · obtain ⟨p, hp, U, hU, hpU⟩ := (h𝒰 k.1).2.inter_open_nonempty _ (isOpen_cone k.2 s)
        (cone_nonempty k.2 s)
      obtain ⟨t, ht, htU⟩ := ((h𝒰 k.1).1 U hU).1 p hpU
      rw [hp.1] at htU
      rcases comp_of_mem hp (show p ∈ cone k.2 t from ⟨hp.1, ht⟩) with h | h
      · exact ⟨t, ⟨U, hU, htU⟩, h⟩
      · exact ⟨s, ⟨U, hU, (cone_mono _ h).trans htU⟩, T.prefix_refl s⟩
  choose α hα using h1
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  have hβ' (k) : α k ≤ β := hβ (mem_range_self k)
  have hlev (t : T.Node) : ∃ s, T.height s = β ∧ ∃ t', T.Prefix t t' ∧ T.Prefix s t' := by
    obtain ⟨t', ht', htt'⟩ := T.normal t (max β (T.height t)) (le_max_right _ _)
    obtain ⟨s, hs, hst⟩ := T.initial t' β (ht' ▸ le_max_left _ _)
    exact ⟨s, hs, t', htt', hst⟩
  have : Countable {t : T.Node | T.height t = β} := countable_level β
  have : Nonempty {t : T.Node | T.height t = β} := by
    obtain ⟨s, hs, -⟩ := hlev (Classical.arbitrary _)
    exact ⟨⟨s, hs⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ({t : T.Node | T.height t = β} × Bool)
  choose U hU hUe using fun n ↦ hα (n, (e n).2) (e n).1
    ((hβ' _).trans (e n).1.property.out.ge)
  refine ⟨U, hU, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1 _ (hU n)
  · refine dense_iff_inter_open.2 fun V hV hne ↦ ?_
    obtain ⟨i, t, ht⟩ := exists_cone_subset hV hne
    obtain ⟨s, hs, t', htt', hst'⟩ := hlev t
    obtain ⟨n, hn⟩ := he (⟨s, hs⟩, i)
    obtain ⟨p, hp⟩ := cone_nonempty i t'
    refine ⟨p, ht (cone_mono i htt' hp), U n, mem_range_self n, hUe n ?_⟩
    rw [hn]
    exact cone_mono i hst' hp

/-- Finitely many dense and upwards closed conditions can be met simultaneously. -/
private theorem exists_generic {P κ : Type} {r : P → P → Prop} (hrefl : ∀ p, r p p)
    (htrans : ∀ p q s, r p q → r q s → r p s) (Q : κ → P → Prop)
    (hup : ∀ k p q, Q k p → r p q → Q k q) (hd : ∀ k p, ∃ q, r p q ∧ Q k q) (K : Finset κ)
    (p : P) : ∃ q, r p q ∧ ∀ k ∈ K, Q k q := by
  classical
  induction K using Finset.induction_on with
  | empty => exact ⟨p, hrefl p, by simp⟩
  | insert k K hk ih =>
    obtain ⟨q, hpq, hq⟩ := ih
    obtain ⟨s, hqs, hs⟩ := hd k q
    refine ⟨s, htrans _ _ _ hpq hqs, fun l hl ↦ ?_⟩
    rcases Finset.mem_insert.1 hl with rfl | hl
    · exact hs
    · exact hup l q s (hq l hl) hqs

/-- Nodes can be extended so that finitely many nodes on one side are incomparable with finitely
many nodes on the other side. -/
private theorem exists_incomparable {ι : Type} (side : ι → Bool) (F : Finset ι)
    (n : ι → T.Node) : ∃ n' : ι → T.Node, (∀ i, T.Prefix (n i) (n' i)) ∧
      ∀ i ∈ F, ∀ j ∈ F, side i = true → side j = false → ¬ Comp (n' i) (n' j) := by
  classical
  obtain ⟨n', h1, h2⟩ := exists_generic (r := fun n n' : ι → T.Node ↦ ∀ i, T.Prefix (n i) (n' i))
    (fun n i ↦ T.prefix_refl _) (fun _ _ _ h h' i ↦ T.prefix_trans (h i) (h' i))
    (fun (k : ι × ι) n ↦ side k.1 = true → side k.2 = false → ¬ Comp (n k.1) (n k.2))
    (fun k p q hp hpq h h' ↦ not_comp_mono (hp h h') (hpq _) (hpq _))
    (fun k p ↦ by
      by_cases hk : k.1 = k.2
      · refine ⟨p, fun i ↦ T.prefix_refl _, fun h h' ↦ ?_⟩
        rw [hk, h'] at h
        exact absurd h Bool.false_ne_true
      · obtain ⟨s, t, hs, ht, hst⟩ := exists_not_comp (p k.1) (p k.2)
        refine ⟨Function.update (Function.update p k.1 s) k.2 t, fun i ↦ ?_, fun _ _ ↦ ?_⟩
        · by_cases h2 : i = k.2
          · subst h2
            rwa [Function.update_self]
          · rw [Function.update_of_ne h2]
            by_cases h1 : i = k.1
            · subst h1
              rwa [Function.update_self]
            · rw [Function.update_of_ne h1]
              exact T.prefix_refl _
        · rwa [Function.update_self, Function.update_of_ne hk, Function.update_self])
    (F ×ˢ F) n
  exact ⟨n', h1, fun i hi j hj ↦ h2 (i, j) (Finset.mk_mem_product hi hj)⟩

/-- The union of the cones of the nodes in `a`, in the first copy, and of the nodes in `c`, in the
second copy. -/
private def pairUnion (a c : Set T.Node) : Set (Space T) :=
  (⋃ t ∈ a, cone true t) ∪ ⋃ t ∈ c, cone false t

private theorem exists_of_mem_true {a c : Set T.Node} {p : Space T} {x : T.Node}
    (h : p ∈ pairUnion a c) (hx : p ∈ cone true x) : ∃ t ∈ a, Comp t x := by
  rcases h with h | h
  · obtain ⟨t, ht, hp⟩ := mem_iUnion₂.1 h
    exact ⟨t, ht, comp_of_mem hp hx⟩
  · obtain ⟨t, ht, hp⟩ := mem_iUnion₂.1 h
    exact absurd (hx.1.symm.trans hp.1) (by simp)

private theorem exists_of_mem_false {a c : Set T.Node} {p : Space T} {x : T.Node}
    (h : p ∈ pairUnion a c) (hx : p ∈ cone false x) : ∃ t ∈ c, Comp t x := by
  rcases h with h | h
  · obtain ⟨t, ht, hp⟩ := mem_iUnion₂.1 h
    exact absurd (hx.1.symm.trans hp.1) (by simp)
  · obtain ⟨t, ht, hp⟩ := mem_iUnion₂.1 h
    exact ⟨t, ht, comp_of_mem hp hx⟩

/-- The family which witnesses the failure of `S₁(𝒟_Ω, 𝒟_Ω)`. -/
private def pairFamily (T : BinarySouslinTree) : Set (Set (Space T)) :=
  {U | (IsOpen U ∧ U.Nonempty ∧ ¬ Dense U) ∧ ∃ a c : Set T.Node, a.Finite ∧ c.Finite ∧
    U = pairUnion a c ∧ ∀ t ∈ a, ∀ u ∈ c, ¬ Comp t u}

private theorem exists_meeting (F : Finset (Set (Space T)))
    (hF : ∀ V ∈ F, IsOpen V ∧ V.Nonempty) :
    ∃ U ∈ pairFamily T, ∀ V ∈ F, (U ∩ V).Nonempty := by
  classical
  suffices h : ∀ F : Finset (Set (Space T)), (∀ V ∈ F, IsOpen V ∧ V.Nonempty) → F.Nonempty →
      ∃ U ∈ pairFamily T, ∀ V ∈ F, (U ∩ V).Nonempty by
    have t : T.Node := Classical.arbitrary _
    obtain ⟨U, hU, h1⟩ := h (insert univ F) (fun V hV ↦ by
      rcases Finset.mem_insert.1 hV with rfl | hV
      · exact ⟨isOpen_univ, (cone_nonempty true t).mono (subset_univ _)⟩
      · exact hF V hV) (Finset.insert_nonempty _ _)
    exact ⟨U, hU, fun V hV ↦ h1 V (Finset.mem_insert_of_mem hV)⟩
  intro F hF hne
  have h1 (V : Set (Space T)) : ∃ (i : Bool) (t : T.Node), V ∈ F → cone i t ⊆ V := by
    by_cases hV : V ∈ F
    · obtain ⟨i, t, h⟩ := exists_cone_subset (hF V hV).1 (hF V hV).2
      exact ⟨i, t, fun _ ↦ h⟩
    · exact ⟨true, Classical.arbitrary _, fun h ↦ absurd h hV⟩
  choose i n hn using h1
  obtain ⟨n', hn', hinc⟩ := exists_incomparable
    (fun o : Option (Set (Space T)) ↦ o.elim false i) (Finset.insertNone F)
    (fun o ↦ o.elim (Classical.arbitrary T.Node) n)
  have hfin (b : Bool) : ({V | V ∈ F ∧ i V = b} : Set (Set (Space T))).Finite :=
    F.finite_toSet.subset fun V hV ↦ hV.1
  let a : Set T.Node := (fun V ↦ n' (some V)) '' {V | V ∈ F ∧ i V = true}
  let c : Set T.Node := (fun V ↦ n' (some V)) '' {V | V ∈ F ∧ i V = false}
  have hsub (V) (hV : V ∈ F) : cone (i V) (n' (some V)) ⊆ pairUnion a c ∩ V := by
    refine subset_inter ?_ ((cone_mono _ (hn' (some V))).trans (hn V hV))
    cases hi : i V
    · exact (subset_iUnion₂ (s := fun t (_ : t ∈ c) ↦ cone false t) (n' (some V))
        ⟨V, ⟨hV, hi⟩, rfl⟩).trans subset_union_right
    · exact (subset_iUnion₂ (s := fun t (_ : t ∈ a) ↦ cone true t) (n' (some V))
        ⟨V, ⟨hV, hi⟩, rfl⟩).trans subset_union_left
  have hmeet (V) (hV : V ∈ F) : (pairUnion a c ∩ V).Nonempty :=
    (cone_nonempty _ _).mono (hsub V hV)
  refine ⟨pairUnion a c, ⟨⟨?_, ?_, fun hd ↦ ?_⟩, a, c, ?_, ?_, rfl, ?_⟩, hmeet⟩
  · exact (isOpen_biUnion fun t _ ↦ isOpen_cone true t).union
      (isOpen_biUnion fun t _ ↦ isOpen_cone false t)
  · obtain ⟨V, hV⟩ := hne
    exact (hmeet V hV).mono inter_subset_left
  · obtain ⟨p, hp, hpU⟩ := hd.inter_open_nonempty _ (isOpen_cone true (n' none))
      (cone_nonempty _ _)
    obtain ⟨_, ⟨V, hV, rfl⟩, h⟩ := exists_of_mem_true hpU hp
    exact hinc (some V) (Finset.some_mem_insertNone.2 hV.1) none (Finset.none_mem_insertNone)
      hV.2 rfl h
  · exact (hfin _).image _
  · exact (hfin _).image _
  · rintro _ ⟨V, hV, rfl⟩ _ ⟨W, hW, rfl⟩
    exact hinc (some V) (Finset.some_mem_insertNone.2 hV.1) (some W)
      (Finset.some_mem_insertNone.2 hW.1) hV.2 hW.2

/-- The space does not satisfy `S₁(𝒟_Ω, 𝒟_Ω)`. -/
theorem not_selectionS1_omegaOpenDense (T : BinarySouslinTree) :
    ¬ SelectionS1 (omegaOpenDenseFamilies (Space T)) (omegaOpenDenseFamilies (Space T)) := by
  classical
  intro h
  have hfam : pairFamily T ∈ omegaOpenDenseFamilies (Space T) := by
    refine ⟨⟨fun U hU ↦ hU.1, dense_iff_inter_open.2 fun V hV hne ↦ ?_⟩, exists_meeting⟩
    obtain ⟨U, hU, h1⟩ := exists_meeting {V} (by simpa using ⟨hV, hne⟩)
    obtain ⟨p, hpU, hpV⟩ := h1 V (Finset.mem_singleton_self V)
    exact ⟨p, hpV, U, hU, hpU⟩
  obtain ⟨U, hU, hUr⟩ := h (fun _ ↦ pairFamily T) fun _ ↦ hfam
  choose a c ha hc hUac hinc using fun n ↦ (hU n).2
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable
    ((countable_iUnion fun n ↦ ((ha n).countable.union (hc n).countable)).image T.height)
  have hα' {n t} (ht : t ∈ a n ∪ c n) : T.height t ≤ α :=
    hα (mem_image_of_mem _ (mem_iUnion_of_mem n ht))
  obtain ⟨s, hs⟩ : ∃ s : T.Node, α ≤ T.height s := by
    obtain ⟨s, hs, -⟩ := T.normal (Classical.arbitrary _) (max α (T.height (Classical.arbitrary _)))
      (le_max_right _ _)
    exact ⟨s, hs ▸ le_max_left _ _⟩
  have hlow {t x : T.Node} (ht : T.height t ≤ α) (hx : T.Prefix s x)
      (hsx : T.height s < T.height x) (htx : Comp t x) : T.Prefix t s := by
    rcases htx with h1 | h1
    · exact prefix_of_height_le h1 hx (ht.trans hs)
    · exact absurd (h1.1.trans (ht.trans hs)) (not_le.2 hsx)
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hUr.2 {cone true (T.left s), cone false (T.right s)} (by
    intro V hV
    rcases Finset.mem_insert.1 hV with rfl | hV
    · exact ⟨isOpen_cone _ _, cone_nonempty _ _⟩
    · rw [Finset.mem_singleton.1 hV]
      exact ⟨isOpen_cone _ _, cone_nonempty _ _⟩)
  obtain ⟨p, hp, hpx⟩ := hn (cone true (T.left s)) (by simp)
  obtain ⟨q, hq, hqy⟩ := hn (cone false (T.right s)) (by simp)
  rw [hUac] at hp hq
  obtain ⟨t, ht, htx⟩ := exists_of_mem_true hp hpx
  obtain ⟨u, hu, huy⟩ := exists_of_mem_false hq hqy
  refine hinc n t ht u hu (Comp.of_prefix (u := s) ?_ ?_)
  · exact hlow (hα' (Or.inl ht)) (T.prefix_left s) (by
      rw [T.height_left]; exact Order.lt_succ _) htx
  · exact hlow (hα' (Or.inr hu)) (T.prefix_right s) (by
      rw [T.height_right]; exact Order.lt_succ _) huy

/-- TBE-OP-2606 holds if there is a normal binary Souslin tree. -/
theorem op2606_of_souslinTree (h : SuslinLine.ExistsBinarySouslinTree) :
    ScheepersOpenDenseSelectionNotOmegaOpenDense := by
  obtain ⟨T⟩ := h
  exact ⟨Space T, inferInstance, selectionS1_openDense T, not_selectionS1_omegaOpenDense T⟩

end TopologyByExample.OpenProblems.Resolved.BranchSums

end
