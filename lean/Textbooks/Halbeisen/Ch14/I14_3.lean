/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.3: the poset of finite partial functions satisfies the chain condition

The item says that whenever the codomain `J` is countable, the poset `Fn(I, J)` of finite partial
functions from an arbitrary set `I` to `J`, ordered by the forcing order, satisfies the countable
chain condition. The Lean statement takes `Fn(I, J)` to be `FnPoset I J` and the chain condition to be
the glossary notion `CCC`, in which every forcing antichain is countable. The codomain is given the
instance `[Countable J]`, which admits finite as well as countably infinite sets, as the book's
convention does. The index set `I` is arbitrary.

The proof follows the book. Take an uncountable antichain, pass to the family of domains, apply the
Δ-system argument to that family, and then find uncountably many conditions that agree on the common
root. The Δ-system step is the statement of Halbeisen 14.2. That item is stated in its own file, and this
file proves the same statement privately (`deltaSystem_aux`), in the form it is needed here: with a
bound on the sizes of the members.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u v

open Set

/-- A private form of the Δ-system argument (Halbeisen 14.2) with a bound on the sizes of the members.
The induction is on the bound. In the step, either some point lies in uncountably many members, and
we remove that point and apply the hypothesis to the smaller sets, or every point lies in only
countably many members, and a maximal pairwise disjoint subfamily is uncountable, with root empty. -/
private theorem deltaSystem_aux {α : Type u} (n : ℕ) : ∀ E : Set (Set α),
    (∀ x ∈ E, x.Finite ∧ x.ncard ≤ n) → ¬ E.Countable →
      ∃ C ⊆ E, ¬ C.Countable ∧ ∃ Δ : Set α, Δ.Finite ∧
        ∀ x ∈ C, ∀ y ∈ C, x ≠ y → x ∩ y = Δ := by
  induction n with
  | zero =>
    intro E hE hnc
    exfalso
    apply hnc
    refine (countable_singleton (∅ : Set α)).mono fun x hx => ?_
    obtain ⟨hfin, hcard⟩ := hE x hx
    rw [mem_singleton_iff]
    exact (Set.ncard_eq_zero hfin).1 (Nat.le_zero.1 hcard)
  | succ n ih =>
    intro E hE hnc
    by_cases hx : ∃ x : α, ¬ {A ∈ E | x ∈ A}.Countable
    · obtain ⟨x, hx⟩ := hx
      have key : ∀ A : Set α, x ∈ A → A = insert x (A \ {x}) := fun A hA => by
        rw [Set.insert_sdiff_singleton, Set.insert_eq_of_mem hA]
      have hE' : ∀ B ∈ (fun A => A \ {x}) '' {A ∈ E | x ∈ A}, B.Finite ∧ B.ncard ≤ n := by
        rintro B ⟨A, ⟨hAE, hxA⟩, rfl⟩
        obtain ⟨hfin, hcard⟩ := hE A hAE
        refine ⟨hfin.subset sdiff_subset, ?_⟩
        rw [Set.ncard_sdiff_singleton_of_mem hxA]
        omega
      have hnc' : ¬ ((fun A => A \ {x}) '' {A ∈ E | x ∈ A}).Countable := by
        intro hc
        apply hx
        refine Set.countable_of_injective_of_countable_image ?_ hc
        rintro A ⟨hAE, hxA⟩ B ⟨hBE, hxB⟩ hAB
        have hAB' : A \ {x} = B \ {x} := hAB
        calc A = insert x (A \ {x}) := key A hxA
          _ = insert x (B \ {x}) := by rw [hAB']
          _ = B := (key B hxB).symm
      obtain ⟨C', hC'E, hC'nc, Δ', hΔ', hpair'⟩ := ih _ hE' hnc'
      refine ⟨{A ∈ E | x ∈ A ∧ A \ {x} ∈ C'}, fun A hA => hA.1, ?_, insert x Δ', hΔ'.insert x, ?_⟩
      · intro hc
        apply hC'nc
        refine (hc.image (fun A => A \ {x})).mono fun B hB => ?_
        obtain ⟨A, ⟨hAE, hxA⟩, hAB⟩ := hC'E hB
        have hAB' : A \ {x} = B := hAB
        refine ⟨A, ⟨hAE, hxA, ?_⟩, hAB⟩
        rw [hAB']
        exact hB
      · rintro A ⟨hAE, hxA, hA'⟩ B ⟨hBE, hxB, hB'⟩ hAB
        have hne : A \ {x} ≠ B \ {x} := by
          intro h
          apply hAB
          calc A = insert x (A \ {x}) := key A hxA
            _ = insert x (B \ {x}) := by rw [h]
            _ = B := (key B hxB).symm
        have hinter := hpair' _ hA' _ hB' hne
        ext z
        constructor
        · rintro ⟨hzA, hzB⟩
          by_cases hzx : z = x
          · subst hzx
            exact Set.mem_insert _ _
          · refine Set.mem_insert_of_mem _ ?_
            have hz : z ∈ (A \ {x}) ∩ (B \ {x}) := ⟨⟨hzA, hzx⟩, ⟨hzB, hzx⟩⟩
            rw [hinter] at hz
            exact hz
        · rintro (hzx | hz)
          · rw [hzx]
            exact ⟨hxA, hxB⟩
          · have hz' : z ∈ (A \ {x}) ∩ (B \ {x}) := by
              rw [hinter]
              exact hz
            exact ⟨hz'.1.1, hz'.2.1⟩
    · push Not at hx
      obtain ⟨m, hm⟩ := zorn_subset {D : Set (Set α) | D ⊆ E ∧ D.PairwiseDisjoint id} (by
        intro c hc hchain
        refine ⟨⋃₀ c, ⟨sUnion_subset fun s hs => (hc hs).1, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
        intro a ha b hb hab
        obtain ⟨s, hs, has⟩ := ha
        obtain ⟨t, ht, hbt⟩ := hb
        show Disjoint a b
        rcases eq_or_ne s t with rfl | hst
        · exact (hc hs).2 has hbt hab
        rcases hchain hs ht hst with hsub | hsub
        · exact (hc ht).2 (hsub has) hbt hab
        · exact (hc hs).2 has (hsub hbt) hab)
      obtain ⟨hmE, hmD⟩ := hm.1
      have hcover : ∀ A ∈ E, A.Nonempty → ∃ d ∈ m, (A ∩ d).Nonempty := by
        intro A hAE hAne
        by_cases hAm : A ∈ m
        · exact ⟨A, hAm, by rw [inter_self]; exact hAne⟩
        by_contra hno
        have hmem : insert A m ∈ {D : Set (Set α) | D ⊆ E ∧ D.PairwiseDisjoint id} :=
          ⟨insert_subset_iff.2 ⟨hAE, hmE⟩, hmD.insert fun j hj _ =>
            Set.disjoint_iff_inter_eq_empty.2
              (Set.not_nonempty_iff_eq_empty.1 fun h => hno ⟨j, hj, h⟩)⟩
        have hmax : insert A m ≤ m := hm.2 hmem (subset_insert A m)
        exact hAm (hmax (mem_insert A m))
      have hsub : E ⊆ {∅} ∪ ⋃ d ∈ m, ⋃ y ∈ d, {A ∈ E | y ∈ A} := by
        intro A hAE
        by_cases hA : A.Nonempty
        · obtain ⟨d, hdm, z, hzA, hzd⟩ := hcover A hAE hA
          exact Set.mem_union_right _ (mem_biUnion hdm (mem_biUnion hzd ⟨hAE, hzA⟩))
        · exact Set.mem_union_left _ (mem_singleton_iff.2 (Set.not_nonempty_iff_eq_empty.1 hA))
      have hmnc : ¬ m.Countable := by
        intro hmc
        refine hnc (((countable_singleton (∅ : Set α)).union
          (hmc.biUnion fun d hd => ((hE d (hmE hd)).1.countable).biUnion fun y _ => hx y)).mono hsub)
      exact ⟨m, hmE, hmnc, ∅, finite_empty, fun a ha b hb hab =>
        Set.disjoint_iff_inter_eq_empty.1 (hmD ha hb hab)⟩

/-- Halbeisen 14.3. If `I` is an arbitrary set and `J` is countable, then the poset of finite partial
functions from `I` to `J` satisfies the countable chain condition. -/
theorem fnPoset_ccc {I : Type u} {J : Type v} [Countable J] : CCC (FnPoset I J) := by
  intro A hA
  by_contra hAnc
  have hEfin : ∀ K ∈ FnPoset.dom '' A, K.Finite := by
    rintro K ⟨p, _, rfl⟩
    exact p.2
  -- For a finite set `K`, the conditions of `A` with domain `K` form a countable family: such a
  -- condition is determined by its values on `K`, and there are countably many such values.
  have hfib : ∀ K : Set I, K.Finite → {p | p ∈ A ∧ p.dom = K}.Countable := by
    intro K hK
    have : Finite K := hK.to_subtype
    have hval : ∀ p : FnPoset I J, ∀ i, i ∉ p.dom → p.1 i = none := fun p i hi => by
      simpa [FnPoset.dom] using hi
    refine Set.countable_of_injective_of_countable_image
      (f := fun p : FnPoset I J => fun i : K => p.1 i.1) ?_ (Set.to_countable _)
    rintro p ⟨hpA, hpK⟩ q ⟨hqA, hqK⟩ hpq
    apply Subtype.ext
    funext i
    by_cases hi : i ∈ K
    · exact congrFun hpq ⟨i, hi⟩
    · have hpi : i ∉ p.dom := by
        rw [hpK]
        exact hi
      have hqi : i ∉ q.dom := by
        rw [hqK]
        exact hi
      rw [hval p i hpi, hval q i hqi]
  -- The domains of the conditions of `A` do not form a countable family.
  have hEnc : ¬ (FnPoset.dom '' A).Countable := by
    intro hEc
    apply hAnc
    refine (hEc.biUnion fun K hK => hfib K (hEfin K hK)).mono fun p hp => ?_
    exact mem_biUnion ⟨p, hp, rfl⟩ ⟨hp, rfl⟩
  -- Some bound on the sizes of the domains gives an uncountable family.
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ¬ {K ∈ FnPoset.dom '' A | K.ncard ≤ n}.Countable := by
    by_contra hcon
    push Not at hcon
    apply hEnc
    have hsub : FnPoset.dom '' A ⊆ ⋃ n : ℕ, {K ∈ FnPoset.dom '' A | K.ncard ≤ n} :=
      fun K hK => Set.mem_iUnion.2 ⟨K.ncard, hK, le_rfl⟩
    exact (Set.countable_iUnion hcon).mono hsub
  obtain ⟨C, hCE, hCnc, Δ, hΔ, hpair⟩ := deltaSystem_aux n {K ∈ FnPoset.dom '' A | K.ncard ≤ n}
    (fun K hK => ⟨hEfin K hK.1, hK.2⟩) hn
  -- The conditions of `A` whose domains lie in `C` form an uncountable family.
  have hPnc : ¬ {p | p ∈ A ∧ p.dom ∈ C}.Countable := by
    intro hPc
    apply hCnc
    refine (hPc.image FnPoset.dom).mono ?_
    intro K hK
    obtain ⟨p, hpA, hpK⟩ := (hCE hK).1
    exact ⟨p, ⟨hpA, by rw [hpK]; exact hK⟩, hpK⟩
  -- Restricted to the common root `Δ`, the values take countably many forms, so uncountably many
  -- of them agree on `Δ`.
  obtain ⟨v, hv⟩ : ∃ v : (↥Δ → Option J),
      ¬ {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = v}.Countable := by
    have : Finite Δ := hΔ.to_subtype
    by_contra hcon
    push Not at hcon
    apply hPnc
    have hsub : {p | p ∈ A ∧ p.dom ∈ C} ⊆ ⋃ w : (↥Δ → Option J),
        {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = w} :=
      fun p hp => Set.mem_iUnion.2 ⟨fun i : ↥Δ => p.1 i.1, hp.1, hp.2, rfl⟩
    exact (Set.countable_iUnion hcon).mono hsub
  -- Among these, the domains form an uncountable set, so two of them differ.
  have hdomnc : ¬ (FnPoset.dom '' {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = v}).Countable := by
    intro hc
    apply hv
    have hfinK : ∀ K ∈ FnPoset.dom '' {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = v},
        K.Finite := by
      rintro K ⟨p, _, rfl⟩
      exact p.2
    refine (hc.biUnion fun K hK => hfib K (hfinK K hK)).mono fun p hp => ?_
    exact mem_biUnion ⟨p, hp, rfl⟩ ⟨hp.1, rfl⟩
  have hdiff : ∃ K1 ∈ FnPoset.dom '' {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = v},
      ∃ K2 ∈ FnPoset.dom '' {p | p ∈ A ∧ p.dom ∈ C ∧ (fun i : ↥Δ => p.1 i.1) = v}, K1 ≠ K2 := by
    by_contra hcon
    push Not at hcon
    exact hdomnc (Set.Subsingleton.finite fun K1 hK1 K2 hK2 => hcon K1 hK1 K2 hK2).countable
  obtain ⟨K1, ⟨p1, hp1, hd1⟩, K2, ⟨p2, hp2, hd2⟩, hK12⟩ := hdiff
  have hK1C : K1 ∈ C := by
    rw [← hd1]
    exact hp1.2.1
  have hK2C : K2 ∈ C := by
    rw [← hd2]
    exact hp2.2.1
  have hinter := hpair K1 hK1C K2 hK2C hK12
  have hne : p1 ≠ p2 := by
    rintro rfl
    exact hK12 (hd1.symm.trans hd2)
  -- Two distinct domains in `C` meet in `Δ`, and the two conditions agree on `Δ`.
  have hagree : ∀ i, p1.1 i ≠ none → p2.1 i ≠ none → p1.1 i = p2.1 i := by
    intro i h1 h2
    have hi1 : i ∈ K1 := by
      rw [← hd1]
      exact Option.isSome_iff_ne_none.2 h1
    have hi2 : i ∈ K2 := by
      rw [← hd2]
      exact Option.isSome_iff_ne_none.2 h2
    have hiΔ : i ∈ Δ := by
      rw [← hinter]
      exact ⟨hi1, hi2⟩
    have e1 := congrFun hp1.2.2 ⟨i, hiΔ⟩
    have e2 := congrFun hp2.2.2 ⟨i, hiΔ⟩
    exact e1.trans e2.symm
  -- The union of the two conditions is a finite partial function.
  have hsupp : ∀ i, ((p1.1 i).or (p2.1 i)).isSome → i ∈ FnPoset.dom p1 ∪ FnPoset.dom p2 := by
    intro i hi
    by_cases h : p1.1 i = none
    · right
      rw [h, Option.none_or] at hi
      exact hi
    · left
      exact Option.isSome_iff_ne_none.2 h
  have hfinr : {i | ((p1.1 i).or (p2.1 i)).isSome}.Finite :=
    (p1.2.union p2.2).subset hsupp
  have hcomp : Halbeisen.Compatible (· ≤ ·) p1 p2 := by
    unfold Halbeisen.Compatible
    refine ⟨⟨fun i => (p1.1 i).or (p2.1 i), hfinr⟩, ?_, ?_⟩
    · intro i hi
      show (p1.1 i).or (p2.1 i) = p1.1 i
      cases hx : p1.1 i with
      | none => exact absurd hx hi
      | some a => rfl
    · intro i hi
      show (p1.1 i).or (p2.1 i) = p2.1 i
      cases hx : p1.1 i with
      | none => rfl
      | some a =>
        have hag := hagree i (by rw [hx]; exact Option.some_ne_none a) hi
        rw [hx] at hag
        rw [← hag]
        rfl
  exact hA p1 hp1.1 p2 hp2.1 hne hcomp

end Halbeisen
