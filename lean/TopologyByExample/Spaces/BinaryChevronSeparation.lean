/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BinaryChevronProperties

/-!
# Isolated nodes and neighbourhood operators

In the ordinary chevron topology every choice of basic neighbourhoods meets
the criterion for monotone normality in Nyikos, *Various topologies on trees*,
Definition 4.1, as in his Theorem 4.2. The effect of retaining only finitely many bits is already
visible in the isolated points after the first limit level.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.BinaryChevron

variable {I : Type*} [LinearOrder I] {whole : Bool}

private theorem tested {x : Tree I whole} {F : Finset I} (hs : basic x F ⊆ {x})
    {k : I} (hk : k ∈ domain x) : ∃ i ∈ F, observes whole i k := by
  let f (j : I) := if j = k then some (!(x.val k).getD false) else x.val j
  have hd (j : I) : f j ≠ none ↔ x.val j ≠ none := by
    by_cases he : j = k
    · subst j
      exact iff_of_true (by dsimp only [f]; rw [ite_eq_left rfl]; nofun) hk
    rw [show f j = x.val j from ite_eq_right he]
  let y : Tree I whole := ⟨f, fun i j hij h ↦ (hd i).mpr (x.initial hij ((hd j).mp h))⟩
  have hn : y.val k ≠ x.val k := by
    change f k ≠ x.val k
    dsimp only [f]
    rw [ite_eq_left rfl]
    cases h : x.val k with
    | none => exact (hk h).elim
    | some b => exact fun he ↦ (Bool.not_eq_self b).mp (Option.some.inj he)
  by_contra he
  have hy : y ∈ basic x F := by
    refine ⟨fun i hi j hj ↦ ite_eq_right ?_, fun hp ↦ (hn (hp k hk)).elim⟩
    exact fun e ↦ he ⟨i, hi, e ▸ hj⟩
  exact hn (congrArg (fun p ↦ p.val k) (show y = x from hs hy))

/-- A node is isolated precisely at finite length, or at a successor level
in the chevron topology. -/
theorem isolated_iff (x : Tree I whole) : IsOpen ({x} : Set (Tree I whole)) ↔
    (domain x).Finite ∨ whole = true ∧ ∃ i : I, IsGreatest (domain x) i := by
  constructor
  · intro ho
    obtain ⟨F, hF, hf⟩ := ho x rfl
    by_cases h : whole = true ∧ F.Nonempty
    · refine Or.inr ⟨h.1, F.max' h.2, hF _ (F.max'_mem h.2), fun k hk ↦ ?_⟩
      obtain ⟨i, hi, he⟩ := tested hf hk
      exact (he.elim le_of_eq And.right).trans (F.le_max' _ hi)
    refine Or.inl (F.finite_toSet.subset fun k hk ↦ ?_)
    obtain ⟨i, hi, he⟩ := tested hf hk
    exact (he.resolve_right fun e ↦ h ⟨e.1, i, hi⟩) ▸ hi
  · rintro (h | ⟨h, i, hi⟩)
    · exact isolated_of_finite x h
    exact isolated_of_last x h hi

variable {x y z : Tree I true} {F G : Finset I}

private theorem centre_of_prefix (h : Prefix x y) (hG : ∀ i ∈ G, y.val i ≠ none)
    (hx : z ∈ basic x F) (hy : z ∈ basic y G) : x ∈ basic y G := by
  refine ⟨fun i hi j hj ↦ ?_, fun hp ↦ Tree.ext (funext fun i ↦ ?_)⟩
  · have hxi : x.val i ≠ none := by
      intro hn
      have hp : Prefix x z := by
        intro k hk
        have hki := le_of_not_gt fun hik ↦ x.initial hik.le hk hn
        exact (hy.1 i hi k (Or.inr ⟨rfl, hki⟩)).trans (h k hk)
      have he := hy.1 i hi i (Or.inl rfl)
      exact hG i hi (he.symm.trans ((congrArg (fun t ↦ t.val i) (hx.2 hp)).trans hn))
    exact (h j (x.initial (hj.elim le_of_eq And.right) hxi)).symm
  · by_cases hi : x.val i = none
    · have he : y.val i = none := by_contra fun hn ↦ hn ((hp i hn).symm.trans hi)
      exact hi.trans he.symm
    exact (h i hi).symm

private theorem crossing (hF : ∀ i ∈ F, x.val i ≠ none)
    (hG : ∀ i ∈ G, y.val i ≠ none) (hx : z ∈ basic x F) (hy : z ∈ basic y G) :
    x ∈ basic y G ∨ y ∈ basic x F := by
  by_cases h : Prefix x y
  · exact Or.inl (centre_of_prefix h hG hx hy)
  by_cases k : Prefix y x
  · exact Or.inr (centre_of_prefix k hF hy hx)
  by_cases hc : x ∈ cylinder y G
  · exact Or.inl ⟨hc, fun hp ↦ (k hp).elim⟩
  change ¬ ∀ i ∈ G, ∀ j, observes true i j → x.val j = y.val j at hc
  push Not at hc
  obtain ⟨i, hi, j, hj, hn⟩ := hc
  refine Or.inr ⟨fun l hl m hm ↦ ?_, fun hp ↦ (h hp).elim⟩
  have hlj : l < j := lt_of_not_ge fun hjl ↦
    hn ((hx.1 l hl j (Or.inr ⟨rfl, hjl⟩)).symm.trans (hy.1 i hi j hj))
  have hmi := (hm.elim le_of_eq And.right).trans (hlj.le.trans (hj.elim le_of_eq And.right))
  exact (hy.1 i hi m (Or.inr ⟨rfl, hmi⟩)).symm.trans (hx.1 l hl m hm)

/-- In the chevron topology basic neighbourhoods themselves give a monotone
normality operator. -/
theorem normalityOperator (h : whole = true) :
    ∃ m : Tree I whole → Set (Tree I whole) → Set (Tree I whole),
      (∀ x U, IsOpen U → x ∈ U → IsOpen (m x U) ∧ x ∈ m x U) ∧
      ∀ x U, IsOpen U → x ∈ U → ∀ y V, IsOpen V → y ∈ V →
        (m x U ∩ m y V).Nonempty → x ∈ V ∨ y ∈ U := by
  subst whole
  have step (x : Tree I true) (U : Set (Tree I true)) :
      ∃ F : Finset I, (∀ i ∈ F, x.val i ≠ none) ∧ (IsOpen U → x ∈ U → basic x F ⊆ U) := by
    by_cases hx : IsOpen U ∧ x ∈ U
    · obtain ⟨F, hF, hf⟩ := hx.1 x hx.2
      exact ⟨F, hF, fun _ _ ↦ hf⟩
    exact ⟨∅, fun _ hi ↦ (Finset.notMem_empty _ hi).elim, fun hU hu ↦ (hx ⟨hU, hu⟩).elim⟩
  choose F hf using step
  refine ⟨fun x U ↦ basic x (F x U), fun x U _ _ ↦
    ⟨isOpen_basic x (hf x U).1, mem_basic _ _⟩, ?_⟩
  rintro x U hU hu y V hV hv ⟨z, hx, hy⟩
  exact (crossing (hf x U).1 (hf y V).1 hx hy).imp
    (fun h ↦ (hf y V).2 hV hv h) (fun h ↦ (hf x U).2 hU hu h)

end TopologyByExample.BinaryChevron
