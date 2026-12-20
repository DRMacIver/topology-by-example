/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TargetSumsGuard
public import TopologyByExample.Theorems.FortissimoPowers
public import TopologyByExample.Theorems.CompactTests
import all TopologyByExample.Theorems.TargetSums
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.FortissimoPowers
import all TopologyByExample.Theorems.LeafBundle025

/-!
# Transfers for point, finite and compact covers

Full-history strategies, Markov strategies, prescribed observations and countable
subcovers on products and disjoint sums. The finite and compact games on a sum
have the same rules as the corresponding games on the product of inhabited factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

open Targets

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {k : Kind} {q : Quota} {r : Size} {m : Memory} {H : ℕ → ℕ → Prop} {s : ℕ → Finset ℕ}

namespace Rule

/-- A prescribed finite schedule gives another observation relation. -/
theorem schedule :
    Rule k (.bounded r) (fun n i ↦ i ∈ s n) X ↔ WinsWith k r s X := Iff.rfl

/-- The point rule with countable replies is Lindelöfness. -/
theorem lindelof (hc : ∀ n, H n n) :
    Rule .point .countable H X ↔ LindelofSpace X := by
  classical
  rw [countable hc]
  constructor
  · intro h
    refine ⟨isLindelof_of_countable_subcover fun U ho hs ↦ ?_⟩
    rcases isEmpty_or_nonempty X with hx | hx
    · exact ⟨∅, countable_empty, fun x _ ↦ isEmptyElim x⟩
    have cov (x : X) : ∃ i, x ∈ U i := mem_iUnion.mp (hs (mem_univ x))
    obtain ⟨i, -⟩ := cov (Classical.arbitrary _)
    have := Nonempty.intro i
    have legal : Legal .point (range U) := by
      refine ⟨range_nonempty _, forall_mem_range.mpr ho, fun h ↦ (h rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨j, hj⟩ := cov x
      exact ⟨_, mem_range_self _, singleton_subset_iff.mpr hj⟩
    obtain ⟨V, hv, ht, hw⟩ := h.out _ legal
    choose! f hf using fun v (h : v ∈ V) ↦ hv h
    refine ⟨_, ht.image f, fun x _ ↦ ?_⟩
    obtain ⟨v, hm, hx⟩ := hw {x} ⟨x, rfl⟩
    exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hm, (hf _ hm).symm ▸ hx rfl⟩
  intro h
  refine ⟨fun U hU ↦ ?_⟩
  obtain ⟨V, hv, ht, hw⟩ := isLindelof_univ.elim_countable_subcover_image
    (c := id) (b := U) hU.2.1 (fun x _ ↦ by
      obtain ⟨u, hu, hx⟩ := pick x U hU
      exact mem_iUnion₂.mpr ⟨u, hu, hx⟩)
  refine ⟨V, hv, ht, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨v, hm, hx⟩ := mem_iUnion₂.mp (hw (mem_univ x))
  exact ⟨v, hm, singleton_subset_iff.mpr hx⟩

/-- A rule on a pair implies the same rule on each coordinate. -/
theorem factors [Nonempty X] [Nonempty Y] (h : Rule .point q H (X × Y))
    (hc : ∀ n, H n n) : Rule .point q H X ∧ Rule .point q H Y :=
  ⟨h.surj hc continuous_fst (fun x ↦ ⟨(x, Classical.arbitrary _), rfl⟩),
    h.surj hc continuous_snd (fun y ↦ ⟨(Classical.arbitrary _, y), rfl⟩)⟩

private theorem split [Nonempty (Space k X)] [Nonempty (Space k Y)]
    (h : Rule .point q H (Space k X × Space k Y)) (hc : ∀ n, H n n) :
    Rule k q H X ∧ Rule k q H Y :=
  (h.factors hc).imp (upper hc).mpr (upper hc).mpr

/-- A finite or compact target rule on a sum restricts to both summands. -/
theorem summands (h : Rule k q H (X ⊕ Y)) (hk : k ≠ .point) (hc : ∀ n, H n n) :
    Rule k q H X ∧ Rule k q H Y := by
  have : Nonempty (Space k X) := ⟨⟨_, Targets.empty hk⟩⟩
  have : Nonempty (Space k Y) := ⟨⟨_, Targets.empty hk⟩⟩
  exact split ((sum hk hc).mp h) hc

/-- Every rule on a product of two inhabited spaces restricts to both factors. -/
theorem prod_factors [Nonempty X] [Nonempty Y] (h : Rule k q H (X × Y)) (hc : ∀ n, H n n) :
    Rule k q H X ∧ Rule k q H Y := by
  by_cases hk : k = .point
  · subst k
    exact h.factors hc
  exact ((sum_iff_prod hk hc).mpr h).summands hk hc

/-- A Markov summand preserves and reflects the exact observation rule
for either choice of simultaneous targets. -/
theorem sum_guard (hk : k ≠ .point) (hc : ∀ n, H n n) (hy : Wins k r .current Y) :
    Rule k (.bounded r) H (X ⊕ Y) ↔ Rule k (.bounded r) H X := by
  refine ⟨fun h ↦ (h.summands hk hc).1, fun h ↦ (sum hk hc).mpr ?_⟩
  exact ((upper hc).mp h).guard hc (wins.mp ((upper Memory.current.self).mp (wins.mpr hy)))
    (common hk) (common hk)

/-- A Markov factor preserves the exact observation rule on simultaneous targets. -/
theorem prod_guard (hk : k ≠ .point) (hc : ∀ n, H n n)
    (hx : Rule k (.bounded r) H X) (hy : Wins k r .current Y) :
    Rule k (.bounded r) H (X × Y) :=
  (upper hc).mpr (of_rect hc ((sum hk hc).mp ((sum_guard hk hc hy).mpr hx)))

private theorem pair_tree (hx : Wins k r .history X) (hy : Rule k q m.sees Y)
    (hq : q = .bounded r ∨ q = .countable) (hm : m = .history ∨ m = .sequence) :
    Rule .point q m.sees (Space k X × Space k Y) :=
  tree (wins.mp ((upper Memory.history.self).mp (wins.mpr hx)))
    ((upper m.self).mp hy) hq hm

/-- A full strategy and a second rule give their mixed product rule. -/
theorem prod_tree (hx : Wins k r .history X) (hy : Rule k q m.sees Y)
    (hq : q = .bounded r ∨ q = .countable) (hm : m = .history ∨ m = .sequence) :
    Rule k q m.sees (X × Y) :=
  (upper m.self).mpr (of_rect m.self (pair_tree hx hy hq hm))

/-- The same combination law holds on sums for simultaneous targets. -/
theorem sum_tree (hk : k ≠ .point) (hx : Wins k r .history X) (hy : Rule k q m.sees Y)
    (hq : q = .bounded r ∨ q = .countable) (hm : m = .history ∨ m = .sequence) :
    Rule k q m.sees (X ⊕ Y) :=
  (sum hk m.self).mpr (pair_tree hx hy hq hm)

end Rule

namespace TargetTransfers

/-- A countable list of targets cofinal under inclusion is a Markov guard. -/
theorem cofinal (K : ℕ → Set Y) (hk : ∀ n, k.target (K n))
    (h : ∀ L, k.target L → ∃ n, L ⊆ K n) (r : Size) : Wins k r .current Y := by
  have h' : Wins k .one .current Y := by
    refine Targets.kind_iff.mp (Targets.markov_iff.mpr
      ⟨range K, forall_mem_range.mpr hk, countable_range K, fun L hl ↦ ?_⟩)
    obtain ⟨n, hn⟩ := h L hl
    exact ⟨_, mem_range_self n, hn.trans subset_nhdsKer⟩
  cases r
  · exact h'
  exact h'.finite

/-- In particular, a hemicompact summand does not change the set of winning
observation rules in either compact-cover game. -/
theorem sum_hemi (hc : ∀ n, H n n) (hy : CompactTests.Hemicompact Y) :
    Rule .compact (.bounded r) H (X ⊕ Y) ↔ Rule .compact (.bounded r) H X := by
  obtain ⟨K, hk, h⟩ := hy.out
  exact Rule.sum_guard (by simp) hc (cofinal (k := .compact) K hk h r)

/-- On two inhabited spaces the sum and product tests agree for each schedule. -/
theorem schedule_iff [Nonempty X] [Nonempty Y] (hk : k ≠ .point) (hc : ∀ n, n ∈ s n) :
    WinsWith k r s (X ⊕ Y) ↔ WinsWith k r s (X × Y) :=
  Rule.sum_iff_prod (q := .bounded r) (H := fun n i ↦ i ∈ s n) hk hc

/-- A prescribed schedule works on the sum with a Markov summand exactly
when it works on the other summand. -/
theorem schedule_sum (hk : k ≠ .point) (hc : ∀ n, n ∈ s n) (hy : Wins k r .current Y) :
    WinsWith k r s (X ⊕ Y) ↔ WinsWith k r s X :=
  Rule.sum_guard (H := fun n i ↦ i ∈ s n) hk hc hy

/-- Reflection of standard game rules to summands. -/
theorem sum_factors (hk : k ≠ .point) (h : Wins k r m (X ⊕ Y)) :
    Wins k r m X ∧ Wins k r m Y :=
  ((Rule.wins.mpr h).summands hk m.self).imp Rule.wins.mp Rule.wins.mp

/-- Reflection of standard game rules to factors. -/
theorem prod_factors [Nonempty X] [Nonempty Y] (h : Wins k r m (X × Y)) :
    Wins k r m X ∧ Wins k r m Y :=
  ((Rule.wins.mpr h).prod_factors m.self).imp Rule.wins.mp Rule.wins.mp

/-- Reflection of countable subcovers to summands. -/
theorem sum_subcovers (hk : k ≠ .point) (h : CountableSubcover k (X ⊕ Y)) :
    CountableSubcover k X ∧ CountableSubcover k Y :=
  let c := Memory.current.self
  (((Rule.countable c).mpr h).summands hk c).imp (Rule.countable c).mp (Rule.countable c).mp

/-- Reflection of countable subcovers to factors. -/
theorem prod_subcovers [Nonempty X] [Nonempty Y] (h : CountableSubcover k (X × Y)) :
    CountableSubcover k X ∧ CountableSubcover k Y :=
  let c := Memory.current.self
  (((Rule.countable c).mpr h).prod_factors c).imp (Rule.countable c).mp (Rule.countable c).mp

/-- A pair of full-history strategies passes to the product. -/
theorem prod_history (hx : Wins k r .history X) (hy : Wins k r .history Y) :
    Wins k r .history (X × Y) :=
  Rule.wins.mp (Rule.prod_tree hx (Rule.wins.mpr hy) (.inl rfl) (.inl rfl))

/-- A product of inhabited spaces has a full-history strategy exactly when both do. -/
theorem prod_history_iff [Nonempty X] [Nonempty Y] :
    Wins k r .history (X × Y) ↔ Wins k r .history X ∧ Wins k r .history Y :=
  ⟨prod_factors, fun h ↦ prod_history h.1 h.2⟩

/-- The sum criterion for strategic compact-cover games. -/
theorem sum_history_iff :
    Wins .compact r .history (X ⊕ Y) ↔ Wins .compact r .history X ∧ Wins .compact r .history Y :=
  ⟨sum_factors (by simp), fun h ↦ Rule.wins.mp
    (Rule.sum_tree (by simp) h.1 (Rule.wins.mpr h.2) (.inl rfl) (.inl rfl))⟩

/-- Markov strategies pass to products for all target kinds. -/
theorem prod_markov (hx : Wins k r .current X) (hy : Wins k r .current Y) :
    Wins k r .current (X × Y) := by
  by_cases hk : k = .point
  · subst k
    exact Rule.markov_prod hx hy
  exact Rule.wins.mp (Rule.prod_guard hk Memory.current.self (Rule.wins.mpr hx) hy)

/-- The product criterion for Markov strategies. -/
theorem prod_markov_iff [Nonempty X] [Nonempty Y] :
    Wins k r .current (X × Y) ↔ Wins k r .current X ∧ Wins k r .current Y :=
  ⟨prod_factors, fun h ↦ prod_markov h.1 h.2⟩

/-- The sum criterion for Markov compact-cover strategies. -/
theorem sum_markov_iff :
    Wins .compact r .current (X ⊕ Y) ↔ Wins .compact r .current X ∧ Wins .compact r .current Y :=
  ⟨sum_factors (by simp), fun h ↦ Rule.wins.mp
    ((Rule.sum_guard (by simp) Memory.current.self h.2).mpr (Rule.wins.mpr h.1))⟩

/-- A strategic first factor preserves the corresponding selection principle. -/
theorem prod_selection (hx : Wins k r .history X) (hy : Wins k r .sequence Y) :
    Wins k r .sequence (X × Y) :=
  Rule.wins.mp (Rule.prod_tree hx (Rule.wins.mpr hy) (.inl rfl) (.inr rfl))

/-- A strategic first summand preserves the corresponding selection principle. -/
theorem sum_selection (hx : Wins .compact r .history X) (hy : Wins .compact r .sequence Y) :
    Wins .compact r .sequence (X ⊕ Y) :=
  Rule.wins.mp (Rule.sum_tree (by simp) hx (Rule.wins.mpr hy) (.inl rfl) (.inr rfl))

/-- A full point strategy suffices to preserve finite-target selection in products. -/
theorem prod_omega (hx : Wins .point r .history X) (hy : Wins .omega r .sequence Y) :
    Wins .omega r .sequence (X × Y) :=
  prod_selection (omega_strategy hx) hy

/-- A full point strategy suffices to preserve finite-target selection in sums. -/
theorem sum_omega (hx : Wins .point r .history X) (hy : Wins .omega r .sequence Y) :
    Wins .omega r .sequence (X ⊕ Y) :=
  Rule.wins.mp (Rule.sum_tree (by simp) (omega_strategy hx) (Rule.wins.mpr hy)
    (.inl rfl) (.inr rfl))

/-- A strategic finite-choice first factor preserves countable subcovers. -/
theorem prod_countable (hx : Wins k .fin .history X) (hy : CountableSubcover k Y) :
    CountableSubcover k (X × Y) :=
  let c := Memory.sequence.self
  (Rule.countable c).mp (Rule.prod_tree hx ((Rule.countable c).mpr hy) (.inr rfl) (.inr rfl))

/-- A strategic finite-choice first summand preserves countable compact subcovers. -/
theorem sum_countable (hx : Wins .compact .fin .history X) (hy : CountableSubcover .compact Y) :
    CountableSubcover .compact (X ⊕ Y) :=
  let c := Memory.sequence.self
  (Rule.countable c).mp
    (Rule.sum_tree (by simp) hx ((Rule.countable c).mpr hy) (.inr rfl) (.inr rfl))

/-- A strategic Menger first factor preserves the ordinary Lindelöf property. -/
theorem prod_lindelof (hx : Wins .point .fin .history X) (hy : LindelofSpace Y) :
    LindelofSpace (X × Y) :=
  let c := Memory.sequence.self
  (Rule.lindelof c).mp (Rule.prod_tree hx ((Rule.lindelof c).mpr hy) (.inr rfl) (.inr rfl))

/-- The symmetric Lindelöf transfer for a strategic second factor. -/
theorem prod_lindelof_right (hx : LindelofSpace X) (hy : Wins .point .fin .history Y) :
    LindelofSpace (X × Y) :=
  let c := Memory.sequence.self
  (Rule.lindelof c).mp (((Rule.lindelof c).mpr (prod_lindelof hy hx)).surj c
    (Homeomorph.prodComm Y X).continuous (Homeomorph.prodComm Y X).surjective)

/-- A strategic Menger first factor preserves the ω-Lindelöf property. -/
theorem prod_omega_countable (hx : Wins .point .fin .history X) (hy : CountableSubcover .omega Y) :
    CountableSubcover .omega (X × Y) :=
  prod_countable (omega_strategy hx) hy

/-- A strategic Menger first summand preserves the ω-Lindelöf property. -/
theorem sum_omega_countable (hx : Wins .point .fin .history X) (hy : CountableSubcover .omega Y) :
    CountableSubcover .omega (X ⊕ Y) :=
  let c := Memory.sequence.self
  (Rule.countable c).mp
    (Rule.sum_tree (by simp) (omega_strategy hx) ((Rule.countable c).mpr hy) (.inr rfl) (.inr rfl))

end TargetTransfers

end TopologyByExample.CoverGames
