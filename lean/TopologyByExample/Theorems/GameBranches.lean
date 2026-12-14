/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.AtTopBot.Finset
public import Mathlib.Order.Filter.Finite
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Fintype.Pi

/-!
# Simultaneous choice of incomparable binary words

Given finitely many sets of words, each escaping every finite union of branches,
choose one word from each so that no branch contains two of the chosen words.
For each set take a net escaping the branches. Along an ultrafilter, the
zero-padded words have a coordinatewise limit. When choosing a word we avoid
all these limits, so later choices can be made incompatible with this one.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.BranchGame

/-- An infinite binary path. -/
abbrev Path := ℕ → Bool

/-- A finite binary word together with its length. -/
abbrev Word := Σ n : ℕ, Fin n → Bool

/-- The initial segment of length n. -/
def initialWord (b : Path) (n : ℕ) : Word := ⟨n, fun i ↦ b i.val⟩

/-- A branch of the binary tree. -/
def line (b : Path) : Set Word := {x | ∀ i : Fin x.1, x.2 i = b i.val}

theorem prefix_mem (b : Path) (n : ℕ) : initialWord b n ∈ line b := fun _ ↦ rfl

/-- Words outside finitely many specified branches. -/
def misses (x : Word) (F : Finset Path) : Prop := ∀ b ∈ F, x ∉ line b

/-- A large set of words escapes every finite union of branches. -/
def Large (A : Set Word) : Prop := ∀ F : Finset Path, ∃ x ∈ A, misses x F

private def pad (x : Word) : Path := fun n ↦ if h : n < x.1 then x.2 ⟨n, h⟩ else false

private theorem comparable {x y : Word} {b : Path} (hx : x ∈ line b) (hy : y ∈ line b)
    (h : x.1 ≤ y.1) : x ∈ line (pad y) := by
  intro i
  have hi := i.isLt.trans_le h
  simp only [pad, dite_eq_left hi]
  exact (hx i).trans (hy ⟨i.val, hi⟩).symm

/-- The limit path records the words which are eventually initial segments. -/
private theorem escape (A : Set Word) (hA : Large A) :
    ∃ b : Path, ∀ F : Finset Path, ∀ E : Finset Word, (∀ y ∈ E, y ∉ line b) →
      ∃ x ∈ A, misses x F ∧ ∀ y ∈ E, ∀ c : Path, x ∈ line c → y ∉ line c := by
  classical
  choose f hf hm using hA
  let u := Ultrafilter.of (atTop : Filter (Finset Path))
  have lim (n : ℕ) : ∃ v : Bool, ∀ᶠ I in u, pad (f I) n = v := by
    rcases u.em (fun I ↦ pad (f I) n = true) with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, h.mono fun I hi ↦ by simpa using hi⟩
  choose b hb using lim
  refine ⟨b, fun F E he ↦ ?_⟩
  have avoid (c : Path) : ∀ᶠ I in u, f I ∉ line c :=
    ((eventually_finset_mem_atTop c).filter_mono (Ultrafilter.of_le _)).mono
      fun I hi ↦ hm I c hi
  have sep (y : Word) (hy : y ∈ E) :
      ∀ᶠ I in u, ∀ c : Path, f I ∈ line c → y ∉ line c := by
    have hall := eventually_all.mpr (fun i : Fin y.1 ↦ hb i.val)
    filter_upwards [hall, avoid (pad y)] with I hi hn c hc hyc
    rcases le_total (f I).1 y.1 with h | h
    · exact hn (comparable hc hyc h)
    exact he y hy fun i ↦ (comparable hyc hc h i).trans (hi i)
  obtain ⟨I, hI, hi⟩ := ((eventually_all_finset F |>.mpr fun c _ ↦ avoid c).and
    ((eventually_all_finset E).mpr sep)).exists
  exact ⟨f I, hf I, hI, hi⟩

/-- Simultaneously choose one word in each large set, no two on a common path. -/
theorem choose_incomparable {ι : Type} [Finite ι] (A : ι → Set Word) (hA : ∀ i, Large (A i)) :
    ∃ f : ι → Word, (∀ i, f i ∈ A i) ∧
      ∀ i j, i ≠ j → ∀ c : Path, f i ∈ line c → f j ∉ line c := by
  classical
  let := Fintype.ofFinite ι
  choose b hb using fun i ↦ escape _ (hA i)
  let F := Finset.univ.image b
  have sel (s : Finset ι) : ∃ f : ι → Word, (∀ i ∈ s, f i ∈ A i ∧ misses (f i) F) ∧
      ∀ i ∈ s, ∀ j ∈ s, i ≠ j → ∀ c : Path, f i ∈ line c → f j ∉ line c := by
    induction s using Finset.induction_on with
    | empty => exact ⟨fun _ ↦ initialWord (fun _ ↦ false) 0, by simp⟩
    | @insert i s hi ih =>
      obtain ⟨f, hf, hd⟩ := ih
      have he : ∀ y ∈ s.image f, y ∉ line (b i) := by
        intro y hy
        obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hy
        exact (hf j hj).2 _ (Finset.mem_image_of_mem b (Finset.mem_univ i))
      obtain ⟨x, hx, hm, hs⟩ := hb i F _ he
      let g := Function.update f i x
      have hg (j) (hj : j ∈ s) : g j = f j :=
        Function.update_of_ne (fun h : j = i ↦ hi (h ▸ hj)) _ _
      have gi : g i = x := Function.update_self ..
      refine ⟨g, ?_, ?_⟩
      · intro j hj
        rcases Finset.mem_insert.mp hj with rfl | hj
        · rw [gi]
          exact ⟨hx, hm⟩
        · rw [hg j hj]
          exact hf j hj
      intro j hj k hk h c
      rcases Finset.mem_insert.mp hj with e₁ | hjs <;>
        rcases Finset.mem_insert.mp hk with e₂ | hks
      · exact (h (e₁.trans e₂.symm)).elim
      · rw [e₁, gi, hg k hks]
        exact hs _ (Finset.mem_image_of_mem f hks) c
      · rw [hg j hjs, e₂, gi]
        exact fun h₁ h₂ ↦ hs _ (Finset.mem_image_of_mem f hjs) c h₂ h₁
      · rw [hg j hjs, hg k hks]
        exact hd _ hjs _ hks h c
  obtain ⟨f, hf, hd⟩ := sel Finset.univ
  exact ⟨f, fun i ↦ (hf i (Finset.mem_univ i)).1,
    fun i j ↦ hd i (Finset.mem_univ i) j (Finset.mem_univ j)⟩

/-- Meeting every basic cell arbitrarily high after finitely many branch deletions. -/
def Hit (U : ℕ → Set Word) (R : Set Path) (A : Set Word) : Prop :=
  ∀ i (F : Finset Path), (↑F : Set Path) ⊆ R → ∀ n : ℕ,
    ∃ x ∈ A, x ∈ U i ∧ n ≤ x.1 ∧ misses x F

/-- Sufficiently long prefixes of a path avoid a fixed finite set of other paths. -/
theorem off_line {b : Path} {F : Finset Path} (hb : b ∉ F) :
    ∃ n : ℕ, ∀ x ∈ line b, n ≤ x.1 → misses x F := by
  have h (c : Path) (hc : c ∈ F) :
      ∀ᶠ n : ℕ in atTop, ∀ x ∈ line b, n ≤ x.1 → x ∉ line c := by
    obtain ⟨j, hj⟩ := Function.ne_iff.mp (show b ≠ c from fun e ↦ hb (e ▸ hc))
    filter_upwards [eventually_ge_atTop (j + 1)] with n hn x hx hnx hxc
    let i : Fin x.1 := ⟨j, hn.trans hnx⟩
    exact hj ((hx i).symm.trans (hxc i))
  obtain ⟨n, hn⟩ := ((eventually_all_finset F).mpr h).exists
  exact ⟨n, fun x hx hnx c hc ↦ hn c hc x hx hnx⟩

/-- Any set which is not large admits a finite cover by branches. -/
theorem covered {A : Set Word} (h : ¬ Large A) :
    ∃ K : Finset Path, ∀ x ∈ A, ∃ b ∈ K, x ∈ line b := by
  unfold Large misses at h
  push Not at h
  exact h

/-- On a set covered by K, excluding F eventually amounts to excluding K ∩ F. -/
theorem cutoff (K F : Finset Path) :
    ∃ n : ℕ, ∀ x : Word, n ≤ x.1 → (∃ b ∈ K, x ∈ line b) →
      (∀ b ∈ K, b ∈ F → x ∉ line b) → misses x F := by
  have h (b : Path) (_ : b ∈ K) :
      ∀ᶠ n : ℕ in atTop, ∀ x ∈ line b, n ≤ x.1 → b ∉ F → misses x F := by
    by_cases hb : b ∈ F
    · exact Eventually.of_forall fun _ _ _ _ hn ↦ (hn hb).elim
    obtain ⟨n, hn⟩ := off_line hb
    filter_upwards [eventually_ge_atTop n] with m hm x hx hmx _
    exact hn x hx (hm.trans hmx)
  obtain ⟨n, hn⟩ := ((eventually_all_finset K).mpr h).exists
  refine ⟨n, ?_⟩
  rintro x hx ⟨b, hb, hxb⟩ ha
  exact hn b hb x hxb hx (fun hf ↦ ha b hb hf hxb)

end TopologyByExample.BranchGame
