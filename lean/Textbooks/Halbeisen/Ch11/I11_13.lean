/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Ch11.I11_10

/-!
# Halbeisen 11.13: P-points, Q-points and Ramsey ultrafilters through functions

The item characterises three kinds of free ultrafilter on `ω` by a condition on functions `ω → ω`. A
function `f` is finite-to-one when each of its fibres is finite. The restriction of `f` to a set `x` is
constant, finite-to-one, or one-to-one according to the usual condition on the values `f n` for `n ∈ x`. The
three parts are stated as three separate theorems, each a biconditional between a glossary predicate
(`IsPPointUltrafilter`, `IsQPointUltrafilter`, `IsRamseyUltrafilter`) and a condition on functions.

The restriction is written with `∃ c, ∀ n ∈ x, f n = c` (constant), `IsFiniteToOneOn f x` (finite-to-one) and
`Set.InjOn f x` (one-to-one). Membership in the ultrafilter is `x ∈ U`. The ultrafilter is free, as the item
assumes; the freeness hypothesis is kept as an explicit hypothesis of each theorem, since the right-hand side
of each biconditional holds for a principal ultrafilter.

Each function `f` is turned into the indexed partition of `ω` by its fibres, and conversely every indexed
partition arises this way from a function; the three parts then follow from the glossary definitions. Part (c)
uses the characterisation of Ramsey ultrafilters as the ultrafilters that are both P-points and Q-points, which
is Halbeisen 11.10 (imported from `Halbeisen.Ch11.I11_10`), together with the fact that a constant restriction
of a finite-to-one map cannot lie in a free ultrafilter. In the other direction, Ramsey ultrafilters are
handled by colouring pairs with the test "the two values agree".

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A member of a free ultrafilter is infinite. -/
private lemma infinite_of_mem_free {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {x : Set ℕ}
    (hx : x ∈ U) : x.Infinite :=
  ((isFreeFilter_iff _).1 hU).1 x hx

/-- The fibres of a function form an indexed partition of `ω`. -/
private lemma fibre_isIndexedPartition (f : ℕ → ℕ) :
    IsIndexedPartition (fun k => {n | f n = k}) := by
  refine ⟨?_, fun m n hmn => ?_⟩
  · ext n
    simp only [mem_iUnion, mem_ofPred_eq, mem_univ, iff_true]
    exact ⟨f n, rfl⟩
  · ext x
    simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
    intro h1 h2
    exact hmn (h1.symm.trans h2)

/-- Every indexed partition of `ω` is the family of fibres of some function. -/
private lemma exists_fun_of_isIndexedPartition {u : ℕ → Set ℕ} (hu : IsIndexedPartition u) :
    ∃ f : ℕ → ℕ, ∀ k n, n ∈ u k ↔ f n = k := by
  have hcov : ∀ n, ∃ k, n ∈ u k := by
    intro n
    have hn : n ∈ ⋃ k, u k := by
      rw [hu.1]
      exact mem_univ n
    simpa using hn
  choose f hf using hcov
  refine ⟨f, fun k n => ⟨fun hn => ?_, fun hk => ?_⟩⟩
  · by_contra hne
    have hmem : n ∈ u k ∩ u (f n) := ⟨hn, hf n⟩
    rw [hu.2 k (f n) (Ne.symm hne)] at hmem
    simp at hmem
  · rw [← hk]
    exact hf n

/-- The sufficiency half of 11.13(a), with the finite-to-one alternative. -/
private lemma isPPoint_of_forall (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U)
    (h : ∀ f : ℕ → ℕ, ∃ x ∈ U, (∃ c : ℕ, ∀ n ∈ x, f n = c) ∨ IsFiniteToOneOn f x) :
    IsPPointUltrafilter U := by
  unfold IsPPointUltrafilter
  refine ⟨hU, fun u hu => ?_⟩
  obtain ⟨f, hf⟩ := exists_fun_of_isIndexedPartition hu
  obtain ⟨x, hxU, hx⟩ := h f
  rcases hx with ⟨c, hc⟩ | hfin
  · have hsub : x ⊆ u c := fun n hn => (hf c n).2 (hc n hn)
    have huc : u c ∈ U := Filter.mem_of_superset hxU hsub
    refine Or.inl ⟨c, huc, fun m hm => ?_⟩
    by_contra hne
    have hmem : u m ∩ u c ∈ U := Filter.inter_mem hm huc
    rw [hu.2 m c hne] at hmem
    exact (Set.finite_empty.not_infinite) (infinite_of_mem_free hU hmem)
  · refine Or.inr ⟨x, hxU, fun k => ?_⟩
    exact (hfin k).subset (fun n hn => ⟨hn.1, (hf k n).1 hn.2⟩)

/-- The sufficiency half of 11.13(b). -/
private lemma isQPoint_of_forall (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U)
    (h : ∀ f : ℕ → ℕ, IsFiniteToOne f → ∃ x ∈ U, Set.InjOn f x) :
    IsQPointUltrafilter U := by
  unfold IsQPointUltrafilter
  refine ⟨hU, fun u hu hfin => ?_⟩
  obtain ⟨f, hf⟩ := exists_fun_of_isIndexedPartition hu
  have hfibre : ∀ k, {n | f n = k} = u k := fun k => Set.ext fun n => (hf k n).symm
  have hfin' : IsFiniteToOne f := fun k => by
    rw [hfibre k]
    exact hfin k
  obtain ⟨x, hxU, hinj⟩ := h f hfin'
  refine ⟨x, hxU, fun n => ?_⟩
  intro a ha b hb
  apply hinj ha.1 hb.1
  rw [(hf n a).1 ha.2, (hf n b).1 hb.2]

/-- The colour of a pair `{a, b}` with `a ≠ b` is `0` exactly when `f` takes the same value on both. -/
private lemma pairColour_eq_zero_iff (f : ℕ → ℕ) {a b : ℕ} (hab : a ≠ b) :
    (if ((({a, b} : Finset ℕ)).image f).card < ({a, b} : Finset ℕ).card then (0 : Fin 2) else 1) = 0 ↔
      f a = f b := by
  rw [Finset.card_pair hab]
  by_cases h : f a = f b
  · simp [Finset.image_insert, h]
  · simp [Finset.image_insert, Finset.card_pair h, h]

/-- Halbeisen 11.13(a). A free ultrafilter `U` on `ω` is a P-point exactly when every map `f : ω → ω` becomes
constant or finite-to-one on some member of `U`. -/
theorem isPPointUltrafilter_iff_exists_const_or_finiteToOneOn (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔
      ∀ f : ℕ → ℕ, ∃ x ∈ U, (∃ c : ℕ, ∀ n ∈ x, f n = c) ∨ IsFiniteToOneOn f x := by
  refine ⟨fun hP f => ?_, isPPoint_of_forall U hU⟩
  obtain ⟨-, hPart⟩ := hP
  rcases hPart (fun k => {n | f n = k}) (fibre_isIndexedPartition f) with
    ⟨c, hc, -⟩ | ⟨x, hxU, hfin⟩
  · exact ⟨{n | f n = c}, hc, Or.inl ⟨c, fun n hn => hn⟩⟩
  · exact ⟨x, hxU, Or.inr fun k => (hfin k).subset fun n hn => ⟨hn.1, hn.2⟩⟩

/-- Halbeisen 11.13(b). A free ultrafilter `U` on `ω` is a Q-point exactly when each finite-to-one map
`f : ω → ω` is injective on some member of `U`. -/
theorem isQPointUltrafilter_iff_exists_injOn_of_finiteToOne (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsQPointUltrafilter U ↔
      ∀ f : ℕ → ℕ, IsFiniteToOne f → ∃ x ∈ U, Set.InjOn f x := by
  refine ⟨fun hQ f hf => ?_, isQPoint_of_forall U hU⟩
  obtain ⟨-, hQPart⟩ := hQ
  obtain ⟨x, hxU, hx⟩ := hQPart (fun k => {n | f n = k}) (fibre_isIndexedPartition f) hf
  refine ⟨x, hxU, fun a ha b hb hab => ?_⟩
  exact hx (f a) ⟨ha, rfl⟩ ⟨hb, hab.symm⟩

/-- Halbeisen 11.13(c). A free ultrafilter `U` on `ω` is Ramsey exactly when every map `f : ω → ω` becomes
constant or injective on some member of `U`. -/
theorem isRamseyUltrafilter_iff_exists_const_or_injOn (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsRamseyUltrafilter U ↔
      ∀ f : ℕ → ℕ, ∃ x ∈ U, (∃ c : ℕ, ∀ n ∈ x, f n = c) ∨ Set.InjOn f x := by
  refine ⟨fun hR f => ?_, fun h => ?_⟩
  · obtain ⟨-, hRam⟩ := hR
    -- Colour a pair by whether `f` separates its two points.
    let col : Finset ℕ → Fin 2 := fun s => if (s.image f).card < s.card then 0 else 1
    obtain ⟨x, hxU, c, hc⟩ := hRam col
    have hpair : ∀ {a b : ℕ}, a ∈ x → b ∈ x → a ≠ b → col {a, b} = c := by
      intro a b ha hb hab
      refine hc {a, b} ?_
      show (({a, b} : Finset ℕ) : Set ℕ) ⊆ x ∧ ({a, b} : Finset ℕ).card = 2
      refine ⟨?_, Finset.card_pair hab⟩
      intro y hy
      rw [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hy
      rcases hy with rfl | rfl
      · exact ha
      · exact hb
    have key : ∀ {a b : ℕ}, a ≠ b → (col {a, b} = 0 ↔ f a = f b) :=
      fun hab => pairColour_eq_zero_iff f hab
    by_cases hc0 : c = 0
    · obtain ⟨n0, hn0⟩ := (infinite_of_mem_free hU hxU).nonempty
      refine ⟨x, hxU, Or.inl ⟨f n0, fun n hn => ?_⟩⟩
      by_cases hn0' : n = n0
      · rw [hn0']
      · have h1 : col {n0, n} = 0 := by
          rw [hpair hn0 hn (Ne.symm hn0'), hc0]
        exact ((key (Ne.symm hn0')).1 h1).symm
    · refine ⟨x, hxU, Or.inr fun a ha b hb hab => ?_⟩
      by_contra hne
      have h1 : col {a, b} = c := hpair ha hb hne
      have h2 : col {a, b} = 0 := (key hne).2 hab
      exact hc0 (h1.symm.trans h2)
  · have hP : IsPPointUltrafilter U := by
      refine isPPoint_of_forall U hU fun f => ?_
      obtain ⟨x, hxU, hx⟩ := h f
      refine ⟨x, hxU, ?_⟩
      rcases hx with ⟨c, hc⟩ | hinj
      · exact Or.inl ⟨c, hc⟩
      · refine Or.inr fun k => ?_
        apply Set.Subsingleton.finite
        rintro a ⟨ha1, ha2⟩ b ⟨hb1, hb2⟩
        exact hinj ha1 hb1 (ha2.trans hb2.symm)
    have hQ : IsQPointUltrafilter U := by
      refine isQPoint_of_forall U hU fun f hf => ?_
      obtain ⟨x, hxU, hx⟩ := h f
      rcases hx with ⟨c, hc⟩ | hinj
      · exfalso
        have hsub : x ⊆ {n | f n = c} := fun n hn => hc n hn
        exact infinite_of_mem_free hU hxU ((hf c).subset hsub)
      · exact ⟨x, hxU, hinj⟩
    exact (isRamseyUltrafilter_iff_pPoint_and_qPoint U).2 ⟨hP, hQ⟩

end Halbeisen
