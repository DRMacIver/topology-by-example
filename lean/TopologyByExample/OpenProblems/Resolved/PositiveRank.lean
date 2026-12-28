/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.PositiveArity
import all TopologyByExample.OpenProblems.Resolved.WeakCClosedFamilies
import TopologyByExample.OpenProblems.Resolved.CwnRefine
import Mathlib.Tactic.Choose
import Mathlib.Tactic.FinCases

/-!
# Comparing the Borst ranks of positive and binary systems

A single binary test replaces each nonempty family. Different families
may get the same test, but two such families can never occur together
in an essential system. Shrink the first side of one expansion inside
the first side of the other. The two expansions then cover the space.
Thus the replacement is injective separately on each essential set,
which suffices to pull back the ordinal rank.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PositiveArity

open Opit2Ch57To70 NonemptyClosedFamilies

variable {X : Type} [TopologicalSpace X]

variable {I J : Type}

/-- Borst's rank is monotone under a map preserving membership and
injective on each member of the source family. -/
theorem rank_mono {M : Set (Set I)} {N : Set (Set J)} (f : I → J)
    (hf : ∀ s ∈ M, InjOn f s ∧ f '' s ∈ N) {α : Ordinal.{0}}
    (hn : BorstOrdLe N α) : BorstOrdLe M α := by
  obtain ⟨r, h0, hp, hs⟩ := hn
  have step {s : Set I}
      (h : ∃ t : Set I, t.Finite ∧ t.Nonempty ∧ Disjoint s t ∧ s ∪ t ∈ M) :
      InjOn f s ∧ ∃ u : Set J, u.Finite ∧ u.Nonempty ∧ Disjoint (f '' s) u ∧ f '' s ∪ u ∈ N := by
    obtain ⟨t, ht, hne, hd, hu⟩ := h
    obtain ⟨hi, hh⟩ := hf _ hu
    rw [image_union] at hh
    refine ⟨hi.mono subset_union_left, f '' t, ht.image _, hne.image _, ?_, hh⟩
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact disjoint_left.mp hd hx (hi (Or.inr hy) (Or.inl hx) he ▸ hy)
  refine ⟨fun s ↦ r (f '' s), by simpa using h0, fun s he h ↦ hp _ (he.image _) (step h).2,
    fun s i he hi h ↦ ?_⟩
  obtain ⟨hi', hu⟩ := step h
  change r (f '' insert i s) < r (f '' s)
  rw [image_insert_eq] at hu ⊢
  refine hs _ _ (he.image _) ?_ hu
  rintro ⟨x, hx, hx'⟩
  exact hi (hi' (mem_insert_of_mem _ hx) (mem_insert _ _) hx' ▸ hx)

private theorem no_cover {Φ : I → Set (Set X)} {A B : I → Set X}
    (ht : ∀ i, Test (Φ i) (A i) (B i)) (he : IsEssentialClosedSystems Φ)
    (U V : I → Set X)
    (hv : ∀ i, IsOpen (U i) ∧ IsOpen (V i) ∧ Disjoint (U i) (V i) ∧
      A i ⊆ U i ∧ B i ⊆ V i) (hc : ∀ x, ∃ i, x ∈ U i ∪ V i) : False := by
  choose O ho hs using fun i ↦ (ht i).2.2.2 _ _ (hv i).1 (hv i).2.1
    (hv i).2.2.1 (hv i).2.2.2.1 (hv i).2.2.2.2
  refine he.2 ⟨O, ho, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := hc x
  exact mem_iUnion.mpr ⟨i, hs i hi⟩

private theorem distinct [NormalSpace X] {Φ : I → Set (Set X)} {A B : I → Set X}
    (ht : ∀ i, Test (Φ i) (A i) (B i)) (he : IsEssentialClosedSystems Φ)
    (i j : I) (ha : A i = A j) (hb : B i = B j) : i = j := by
  classical
  by_contra hn
  choose U hu hs hc using fun k ↦ normal_exists_closure_subset
    (ht k).1 (ht k).2.1.isOpen_compl (disjoint_left.mp (ht k).2.2.1)
  obtain ⟨V, hv, hV, hw⟩ := normal_exists_closure_subset (ht i).1 (hu j)
    (show A i ⊆ U j by rw [ha]; exact hs j)
  let W k := if k = i then V else U k
  have h (k : I) : IsOpen (W k) ∧ A k ⊆ W k ∧ closure (W k) ⊆ (B k)ᶜ := by
    by_cases hk : k = i
    · subst k
      rw [show W i = V from ite_eq_left rfl, hb]
      exact ⟨hv, hV, hw.trans (subset_closure.trans (hc j))⟩
    rw [show W k = U k from ite_eq_right hk]
    exact ⟨hu k, hs k, hc k⟩
  apply no_cover ht he W (fun k ↦ (closure (W k))ᶜ)
  · exact fun k ↦ ⟨(h k).1, isClosed_closure.isOpen_compl,
      disjoint_compl_right.mono_left subset_closure, (h k).2.1, fun _ hx hy ↦ (h k).2.2 hy hx⟩
  · intro x
    by_cases hx : x ∈ closure V
    · exact ⟨j, Or.inl (by rw [show W j = U j from ite_eq_right (Ne.symm hn)]; exact hw hx)⟩
    · exact ⟨i, Or.inr (by rw [show W i = V from ite_eq_left rfl]; exact hx)⟩

private theorem image_essential {Φ : I → Set (Set X)} {A B : I → Set X}
    (ht : ∀ i, Test (Φ i) (A i) (B i)) (he : IsEssentialClosedSystems Φ)
    (g : I → J) (hg : Function.Surjective g) {Ψ : J → Set (Set X)}
    (hp : ∀ i, Ψ (g i) = {A i, B i}) : IsEssentialClosedSystems Ψ := by
  classical
  obtain ⟨k, _⟩ := he.1
  refine ⟨⟨g k, A k, by rw [hp]; exact mem_insert _ _⟩, ?_⟩
  rintro ⟨O, ho, hc⟩
  let U (i : I) := O (g i) (A i)
  let V (i : I) := if A i = B i then ∅ else O (g i) (B i)
  apply no_cover ht he U V
  · intro i
    have ha : A i ∈ Ψ (g i) := by rw [hp]; exact mem_insert _ _
    have hb : B i ∈ Ψ (g i) := by rw [hp]; exact mem_insert_of_mem _ (mem_singleton _)
    obtain ⟨hu, hs⟩ := (ho _).1 _ ha
    by_cases h : A i = B i
    · rw [show V i = ∅ from ite_eq_left h]
      exact ⟨hu, isOpen_empty, disjoint_empty _, hs, fun y hy ↦
        (disjoint_left.mp (ht i).2.2.1 (h.symm ▸ hy) hy).elim⟩
    · rw [show V i = O (g i) (B i) from ite_eq_right h]
      exact ⟨hu, ((ho _).1 _ hb).1, (ho _).2 ha hb h, hs, ((ho _).1 _ hb).2⟩
  · intro x
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ x))
    obtain ⟨i, rfl⟩ := hg j
    obtain ⟨C, hC, hy⟩ := mem_iUnion₂.mp hj
    rw [hp] at hC
    refine ⟨i, ?_⟩
    rcases (show C = A i ∨ C = B i from hC) with rfl | rfl
    · exact Or.inl hy
    by_cases h : A i = B i
    · exact Or.inl (show x ∈ O (g i) (A i) by rw [h]; exact hy)
    · exact Or.inr (by rw [show V i = O (g i) (B i) from ite_eq_right h]; exact hy)

private abbrev Family (X : Type) := Σ k : ℕ, Fin k → Set X

private def Good (q : Family X) : Prop :=
  0 < q.fst ∧ (∀ i, IsClosed (q.snd i)) ∧
    Pairwise (fun i j ↦ Disjoint (q.snd i) (q.snd j))

private theorem choose_pair (hc : IsCollectionwiseNormal X) (q : Family X) :
    ∃ A B, Good q → Test (range q.snd) A B := by
  by_cases hh : Good q
  · have hfin := finite_range q.snd
    have hcl : ∀ F ∈ range q.snd, IsClosed F := by
      rintro _ ⟨i, rfl⟩
      exact hh.2.1 i
    have hd : (range q.snd).PairwiseDisjoint id := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
      exact hh.2.2 (fun e ↦ hne (congrArg q.snd e))
    have hn : (range q.snd).Nonempty := ⟨_, mem_range_self ⟨0, hh.1⟩⟩
    obtain ⟨A, B, ht⟩ := test hc hn hcl (WeakCClosedFamilies.discrete_finite hfin hcl hd)
    exact ⟨A, B, fun _ ↦ ht⟩
  · exact ⟨∅, ∅, fun h ↦ (hh h).elim⟩

/-- On a collectionwise normal space the binary bound controls every
finite positive arity, at exactly the same ordinal. -/
theorem positive_of_binary (hc : IsCollectionwiseNormal X) {α : Ordinal.{0}}
    (hh : TransfiniteDimWmLe 2 α X) : positiveWeakDimLe α X := by
  classical
  have : NormalSpace X := CwnRefine.normalSpace hc
  choose A B h using choose_pair hc
  let t (q : Family X) (i : Fin 2) : Set X := if i = 0 then A q else B q
  have h0 (q) : t q 0 = A q := ite_eq_left rfl
  have h1 (q) : t q 1 = B q := ite_eq_right (by decide)
  refine rank_mono t (fun σ hσ ↦ ?_) hh
  obtain ⟨hf, hn, hg, he⟩ := hσ
  have ht (i : σ) : Test (range i.val.snd) (A i.val) (B i.val) := h i.val (hg _ i.property)
  refine ⟨?_, hf.image t, hn.image t, ?_, ?_⟩
  · intro q hq r hr heq
    have ha := congrFun heq 0
    have hb := congrFun heq 1
    rw [h0, h0] at ha
    rw [h1, h1] at hb
    exact congrArg Subtype.val (distinct ht he ⟨q, hq⟩ ⟨r, hr⟩ ha hb)
  · rintro _ ⟨q, hq, rfl⟩
    have hq' := ht ⟨q, hq⟩
    refine ⟨fun i ↦ ?_, fun i j hij ↦ ?_⟩
    · fin_cases i
      · exact (h0 q).symm ▸ hq'.1
      · exact (h1 q).symm ▸ hq'.2.1
    · fin_cases i <;> fin_cases j
      · exact (hij rfl).elim
      · change Disjoint (t q 0) (t q 1)
        rw [h0, h1]
        exact (show Disjoint (A q) (B q) from hq'.2.2.1)
      · change Disjoint (t q 1) (t q 0)
        rw [h1, h0]
        exact (show Disjoint (B q) (A q) from hq'.2.2.1.symm)
      · exact (hij rfl).elim
  · let g (i : σ) : t '' σ := ⟨t i.val, mem_image_of_mem _ i.property⟩
    have hg' : Function.Surjective g := by
      rintro ⟨_, q, hq, rfl⟩
      exact ⟨⟨q, hq⟩, rfl⟩
    refine image_essential ht he g hg' (fun i ↦ ?_)
    change range (t i.val) = {A i.val, B i.val}
    ext C
    constructor
    · rintro ⟨j, rfl⟩
      fin_cases j
      · exact Or.inl (h0 _)
      · exact Or.inr (h1 _)
    · rintro (rfl | h')
      · exact ⟨0, h0 _⟩
      · exact ⟨1, (h1 _).trans (show C = B i.val from h').symm⟩

/-- TBE-OP-11588. There is no gap with the positive-arity definition. -/
theorem op11588 : ¬ positiveWeakDimensionGap := by
  rintro ⟨X, t, α, hK, hm, hb, hn⟩
  exact hn (positive_of_binary WeakCClosedFamilies.cwn hb)

end TopologyByExample.OpenProblems.Resolved.PositiveArity
