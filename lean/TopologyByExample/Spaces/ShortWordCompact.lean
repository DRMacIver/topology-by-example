/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ShortWords
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CompactOpenBases
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Data.List.OfFn
import Mathlib.Tactic.TypeStar

/-!
# Compact subsets and dimension of short words

If countable sets of letters are closed, every countable family of words
is locally finite as a family of singletons. If the alphabet is a countable
union of discrete subspaces, so is the space of words.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.ShortWord

variable {X : Type*}

/-- Words can be read as lists without loss. -/
theorem cardinality (h : #X ≤ 𝔠) : #(ShortWord X) ≤ 𝔠 := by
  let f (w : ShortWord X) := List.ofFn w.letters
  have hf : Function.Injective f := by
    rintro ⟨n, u⟩ ⟨m, v⟩ he
    change List.ofFn u = List.ofFn v at he
    have hl : n = m := by simpa using congrArg List.length he
    subst m
    exact congrArg (mk n) (List.ofFn_injective he)
  exact (mk_le_of_injective hf).trans
    ((mk_list_le_max X).trans (max_le aleph0_le_continuum h))

/-- The alphabet embeds as a set of words. -/
theorem uncountable [Uncountable X] : ¬Countable (ShortWord X) := by
  intro h
  exact not_countable (letter_injective (X := X)).countable

variable [TopologicalSpace X]

/-- Every countable set of words meets some neighbourhood of each word in a finite set. -/
theorem finite_near (h : ∀ s : Set X, s.Countable → IsClosed s)
    {D : Set (ShortWord X)} (hD : D.Countable) (w : ShortWord X) :
    ∃ U : Set (ShortWord X), IsOpen U ∧ w ∈ U ∧ (U ∩ D).Finite := by
  let T := ⋃ v ∈ D, range v.letters
  have hT : T.Countable := hD.biUnion fun _ _ ↦ countable_range _
  let V := (T \ range w.letters)ᶜ
  refine ⟨bounded w.len V, isOpen_bounded _ (h _ (hT.mono sdiff_subset)).isOpen_compl,
    ⟨le_rfl, fun _ hx hs ↦ hs.2 hx⟩, (finite_bounded w.len (finite_range w.letters)).subset ?_⟩
  rintro v ⟨⟨hl, hv⟩, hd⟩
  exact ⟨hl, fun _ hx ↦ by_contra fun hn ↦ hv hx ⟨mem_biUnion hd hx, hn⟩⟩

/-- A compact set of words is finite when countable sets of letters are closed. -/
theorem anticompact (h : ∀ s : Set X, s.Countable → IsClosed s) :
    AnticompactSpace (ShortWord X) := by
  constructor
  intro K hk
  by_contra hi
  obtain ⟨D, hsub, hd, hinf⟩ := Set.Infinite.exists_subset_countable_infinite hi
  choose U ho hu hf using finite_near h hd
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U ho fun w _ ↦ mem_iUnion.mpr ⟨w, hu w⟩
  apply hinf
  refine (t.finite_toSet.biUnion fun w _ ↦ hf w).subset ?_
  intro v hv
  obtain ⟨w, hw, hmem⟩ := mem_iUnion₂.mp (ht (hsub hv))
  exact mem_biUnion (show w ∈ (t : Set _) from hw) ⟨hmem, hv⟩

/-- Any open set on one level can be extended by all shorter words. -/
theorem isOpen_below {n : ℕ} {V : Set (Fin n → X)} (hV : IsOpen V) :
    IsOpen ({w : ShortWord X | w.len < n} ∪ mk n '' V) := by
  refine ⟨fun m ↦ ?_, fun w hw v hl _ ↦ Or.inl ?_⟩
  · rcases lt_trichotomy m n with h | rfl | h
    · convert isOpen_univ (X := Fin m → X) using 1
      exact eq_univ_of_forall fun _ ↦ Or.inl h
    · convert hV using 1
      ext f
      simp [mem_image]
    · convert isOpen_empty (X := Fin m → X) using 1
      apply eq_empty_of_forall_notMem
      rintro f (hf | ⟨g, _, he⟩)
      · exact h.not_gt hf
      · exact h.ne (congrArg len he)
  · rcases hw with hw | ⟨f, _, rfl⟩
    · exact hl.trans hw
    · exact hl

/-- Specify a length and a colour of each letter to obtain discrete subspaces. -/
theorem countableDimensional
    (h : ∃ c : X → ℕ, ∀ x, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, c y = c x → y = x) :
    CountableDimensionalSpace (ShortWord X) := by
  obtain ⟨c, hc⟩ := h
  let d (w : ShortWord X) : Σ n, Fin n → ℕ := ⟨w.len, c ∘ w.letters⟩
  refine CountableDimensionalSpace.of_discrete_pieces d ?_
  rintro ⟨n, f⟩
  choose U ho hf hu using fun i ↦ hc (f i)
  let V : Set (Fin n → X) := {g | ∀ i, g i ∈ U i}
  have hv : IsOpen V := by
    simp only [V, ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦ (ho i).preimage (continuous_apply i)
  refine ⟨_, isOpen_below hv, Or.inr ⟨f, hf, rfl⟩, ?_⟩
  rintro w (hw | ⟨g, hg, rfl⟩) he
  · exact ((show w.len < n from hw).ne (congrArg Sigma.fst he)).elim
  · have eq : c ∘ g = c ∘ f := by simpa [d] using he
    exact congrArg (mk n) (funext fun i ↦ hu i (g i) (hg i) (congrFun eq i))

end TopologyByExample.ShortWord
