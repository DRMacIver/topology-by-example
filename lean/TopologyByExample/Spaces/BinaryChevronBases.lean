/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Spaces.BinaryChevronProperties
import Mathlib.Data.Set.Countable

/-!
# Bases and networks on the full binary tree

As soon as a coordinate follows infinitely many others, the ordinary
topology has an uncountable disjoint family of nonempty open sets. Under
finite-coordinate tests a countable order gives a countable network, but
even here a base cannot be countable past the first limit level.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Cardinal Function

namespace TopologyByExample.BinaryChevron

variable {I : Type} [LinearOrder I] {whole : Bool}

private theorem uncountable_bits {J : Type} [Infinite J] : Uncountable (J → Bool) := by
  apply aleph0_lt_mk_iff.mp
  simp only [mk_arrow, lift_id, mk_bool]
  exact aleph0_lt_continuum.trans_le (two_power_aleph0 ▸
    power_le_power_left two_ne_zero (aleph0_le_mk J))

/-- Distinct full assignments already give uncountably many nodes. -/
theorem not_countable [Infinite I] : ¬ Countable (Tree I whole) := by
  have := uncountable_bits (J := I)
  intro hc
  have he : Injective (branch : (I → Bool) → Tree I whole) :=
    fun a b h ↦ funext fun i ↦ Option.some.inj (congrArg (fun x ↦ x.val i) h)
  exact _root_.not_countable (α := I → Bool) he.countable

private def extend {i : I} (a : Iio i → Bool) (j : I) : Bool :=
  if h : j < i then a ⟨j, h⟩ else false

private theorem extend_apply {i : I} (a : Iio i → Bool) (j : Iio i) :
    extend a j.val = a j := dite_eq_left j.property

/-- Past the first infinite level, the full prefix tests give uncountably
many pairwise disjoint open subsets. -/
theorem not_ccc (h : whole = true) (hI : ∃ i : I, (Iio i).Infinite) :
    ¬ (∀ S : Set (Set (Tree I whole)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  obtain ⟨i, hi⟩ := hI
  have : Infinite (Iio i) := hi.to_subtype
  have := uncountable_bits (J := Iio i)
  let S (a : Iio i → Bool) := cylinder (branch (extend a) : Tree I whole) {i}
  have hm (a : Iio i → Bool) : branch (extend a) ∈ S a := (mem_basic _ _).1
  have eq {a b : Iio i → Bool} {y : Tree I whole} (ha : y ∈ S a) (hb : y ∈ S b) : a = b := by
    funext j
    have h' : observes whole i j.val := Or.inr ⟨h, le_of_lt j.property⟩
    have he : extend a j.val = extend b j.val :=
      Option.some.inj ((ha i (Finset.mem_singleton_self _) _ h').symm.trans
        (hb i (Finset.mem_singleton_self _) _ h'))
    rwa [extend_apply, extend_apply] at he
  intro hc
  have hs : (range S).Countable := by
    apply hc
    · rintro _ ⟨a, rfl⟩
      exact ⟨isOpen_cylinder _ (fun _ _ ↦ nofun), _, hm a⟩
    · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
      exact disjoint_left.mpr fun _ ha hb ↦ hne (congrArg S (eq ha hb))
  have hin : Injective S := fun a _ he ↦ eq (hm a) (he ▸ hm a)
  have hm : Set.univ ⊆ S ⁻¹' range S := fun a _ ↦ mem_range_self a
  exact not_countable_univ ((hs.preimage hin).mono hm)

/-- A countable order with single-bit tests gives a countable network.
Use the domain as an upper bound to exclude strict extensions. -/
theorem countableNetwork [WellFoundedLT I] [Countable I] (h : whole = false) :
    CountableNetwork (Tree I whole) := by
  subst whole
  let T := insert Set.univ (range (Iio : I → Set I))
  let N (p : Set I × Finset (I × Option Bool)) :=
    {y : Tree I false | domain y ⊆ p.1 ∧ ∀ q ∈ p.2, y.val q.1 = q.2}
  have hc : T.Countable := (countable_range _).insert _
  refine ⟨N '' (T ×ˢ Set.univ), (hc.prod countable_univ).image _, ?_⟩
  intro x U hU hx
  obtain ⟨F, hF, hf⟩ := hU x hx
  have hd : domain x ∈ T := by
    by_cases he : (domain x)ᶜ.Nonempty
    · let i := wellFounded_lt.min (domain x)ᶜ he
      have hi : i ∉ domain x := wellFounded_lt.min_mem (domain x)ᶜ he
      refine Or.inr ⟨i, Set.ext fun j ↦ ⟨fun hj ↦ ?_, fun hj ↦ ?_⟩⟩
      · exact by_contra fun h ↦ wellFounded_lt.not_lt_min (domain x)ᶜ h hj
      · exact lt_of_not_ge fun h ↦ hi (x.initial h hj)
    exact Or.inl (eq_univ_of_forall fun i ↦ by_contra fun hi ↦ he ⟨i, hi⟩)
  let P := F.image (fun i ↦ (i, x.val i))
  refine ⟨N (domain x, P), mem_image_of_mem _ ⟨hd, trivial⟩, ⟨Subset.rfl, ?_⟩,
    fun y hy ↦ hf ⟨?_, ?_⟩⟩
  · intro q hq
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hq
    rfl
  · intro i hi j hj
    obtain rfl := hj.resolve_right fun e ↦ Bool.false_ne_true e.1
    exact hy.2 _ (Finset.mem_image_of_mem _ hi)
  · intro hp
    refine Tree.ext (funext fun i ↦ ?_)
    by_cases hi : x.val i = none
    · exact (by_contra fun hn ↦ hy.1 hn hi : y.val i = none).trans hi.symm
    exact hp i hi

/-- At a countably infinite limit followed by another bit, a countable base
would encode all assignments below that bit in countably many ways. -/
theorem not_secondCountable [Countable I] (h : whole = false)
    (hI : ∃ i : I, (Iio i).Infinite) : ¬ SecondCountableTopology (Tree I whole) := by
  subst whole
  obtain ⟨i, hi⟩ := hI
  have : Infinite (Iio i) := hi.to_subtype
  have := uncountable_bits (J := Iio i)
  intro hc
  obtain ⟨B, hB, _, hb⟩ := exists_countable_basis (Tree I false)
  let x (a : Iio i → Bool) := (before i (extend a) : Tree I false)
  have step (a : Iio i → Bool) :
      ∃ (U : B) (F : Finset I), (∀ j ∈ F, (x a).val j ≠ none) ∧
        basic (x a) F ⊆ U.val ∧ U.val ⊆ avoid (x a) := by
    obtain ⟨U, hu, hx, he⟩ := hb.exists_subset_of_mem_open
      (show x a ∈ avoid (x a) from fun _ ↦ rfl) (isOpen_avoid _)
    obtain ⟨F, hf, hs⟩ := hb.isOpen hu (x a) hx
    exact ⟨⟨U, hu⟩, F, hf, hs, he⟩
  choose U F hf using step
  let G (a : Iio i → Bool) := (F a).image (fun j ↦ (j, (x a).val j))
  let g (a : Iio i → Bool) := (U a, G a)
  have hin : Injective g := by
    intro a b he
    obtain ⟨hu, hg⟩ := Prod.mk.inj he
    let y := (branch (extend a) : Tree I false)
    have hp : Prefix (x a) y := by
      intro j hj
      have hji : j < i := by_contra fun hn ↦ hj (ite_eq_right hn)
      exact (ite_eq_left hji).symm
    have hn : y ∉ avoid (x a) := by
      intro h
      have h' : y.val i = none := (congrArg (fun t ↦ t.val i) (h hp)).trans
        (ite_eq_right (lt_irrefl i))
      exact Option.some_ne_none _ h'
    by_contra hn'
    apply hn
    apply (hf a).2.2
    rw [hu]
    apply (hf b).2.1
    refine ⟨fun j hj k hk ↦ ?_, fun h ↦ ?_⟩
    · obtain rfl := hk.resolve_right fun e ↦ Bool.false_ne_true e.1
      have hm : (k, (x b).val k) ∈ G a := hg.symm ▸ Finset.mem_image_of_mem _ hj
      obtain ⟨l, hl, hl'⟩ := Finset.mem_image.mp hm
      obtain ⟨rfl, hl'⟩ := Prod.mk.inj hl'
      exact (hp _ ((hf a).1 _ hl)).trans hl'
    · apply False.elim
      apply hn'
      funext j
      have hj : (x b).val j.val = some (extend b j.val) := ite_eq_left j.property
      have h' : extend a j.val = extend b j.val :=
        Option.some.inj ((h j.val (hj ▸ Option.some_ne_none _)).trans hj)
      rwa [extend_apply, extend_apply] at h'
  have := hB.to_subtype
  exact _root_.not_countable (α := Iio i → Bool) hin.countable

end TopologyByExample.BinaryChevron
