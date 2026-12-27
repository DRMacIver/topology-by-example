/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
import Mathlib.Tactic.TypeStar

/-!
# Arbitrary products for two sequential forms of pseudocompactness

A sequence of basic open sets imposes restrictions on only countably
many coordinates. One diagonal subsequence then works simultaneously
on all of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open Set Filter Topology

variable {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]

private theorem boxes {W : ℕ → Set (∀ i, A i)}
    (ho : ∀ n, IsOpen (W n)) (hn : ∀ n, (W n).Nonempty) :
    ∃ U : ℕ → ∀ i, Set (A i), (∀ n i, IsOpen (U n i)) ∧ (∀ n i, (U n i).Nonempty) ∧
      (∀ n (x : ∀ i, A i), (∀ i, x i ∈ U n i) → x ∈ W n) ∧
      {i | ∃ n, U n i ≠ univ}.Countable := by
  classical
  choose a ha using hn
  choose F V hv hs using fun n ↦ isOpen_pi_iff.mp (ho n) _ (ha n)
  let U (n : ℕ) (i : ι) := if i ∈ F n then V n i else univ
  refine ⟨U, ?_, ?_, ?_, ?_⟩
  · intro n i
    unfold U
    split
    · exact (hv n i ‹_›).1
    · exact isOpen_univ
  · intro n i
    refine ⟨a n i, ?_⟩
    unfold U
    split
    · exact (hv n i ‹_›).2
    · exact mem_univ _
  · intro n x hx
    apply hs n
    intro i hi
    simpa only [U, ite_eq_left (show i ∈ F n from hi)] using hx i
  · refine (countable_iUnion fun n ↦ (F n).finite_toSet.countable).mono ?_
    rintro i ⟨n, hn⟩
    exact mem_iUnion.mpr ⟨n, Classical.byContradiction fun he ↦ hn (ite_eq_right he)⟩

private theorem eventually_thin {φ ψ : ℕ → ℕ} (hφ : StrictMono φ) (hψ : StrictMono ψ)
    (hm : ∀ᶠ n in atTop, ψ n ∈ range φ) {p : ℕ → Prop}
    (hp : ∀ᶠ n in atTop, p (φ n)) : ∀ᶠ n in atTop, p (ψ n) := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp hp
  refine (hm.and (hψ.tendsto_atTop.eventually (eventually_ge_atTop (φ k)))).mono ?_
  rintro n ⟨⟨m, he⟩, hn⟩
  rw [← he] at hn ⊢
  exact hk _ (hφ.le_iff_le.mp hn)

private theorem diagonal {J : Set ι} (hj : J.Countable)
    (p : ι → (ℕ → ℕ) → Prop)
    (h : ∀ i (φ : ℕ → ℕ), StrictMono φ → ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ p i (φ ∘ ψ))
    (hd : ∀ i (φ ψ : ℕ → ℕ), StrictMono φ → StrictMono ψ →
      (∀ᶠ n in atTop, ψ n ∈ range φ) → p i φ → p i ψ) :
    ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ ∀ i ∈ J, p i ψ := by
  have : Countable J := hj.to_subtype
  rcases isEmpty_or_nonempty J with he | hne
  · exact ⟨id, strictMono_id, fun i hi ↦ isEmptyElim (⟨i, hi⟩ : J)⟩
  obtain ⟨e, he⟩ := exists_surjective_nat J
  let M := {φ : ℕ → ℕ // StrictMono φ}
  choose g hg hp using fun n (φ : M) ↦ h (e n).val φ.val φ.property
  let S (n : ℕ) : M := Nat.rec ⟨id, strictMono_id⟩
    (fun i φ ↦ ⟨φ.val ∘ g i φ, φ.property.comp (hg i φ)⟩) n
  have ha : Antitone (fun n ↦ range (S n).val) := by
    refine antitone_nat_of_succ_le fun n ↦ ?_
    rintro _ ⟨k, rfl⟩
    exact mem_range_self (g n (S n) k)
  let ψ := fun n ↦ (S (n + 1)).val n
  have hψ : StrictMono ψ := by
    refine strictMono_nat_of_lt_succ fun n ↦ (S (n + 1)).property ?_
    exact lt_of_lt_of_le (Nat.lt_succ_self n) ((hg (n + 1) (S (n + 1))).id_le (n + 1))
  refine ⟨ψ, hψ, fun i hi ↦ ?_⟩
  obtain ⟨n, heq⟩ := he ⟨i, hi⟩
  have he' : (e n).val = i := congrArg Subtype.val heq
  rw [← he']
  exact hd _ (S (n + 1)).val ψ (S (n + 1)).property hψ
    ((eventually_ge_atTop n).mono fun m hm ↦ ha (Nat.succ_le_succ hm) (mem_range_self m))
    (hp n (S n))

/-- Sequential pseudocompactness is productive for arbitrary products. -/
theorem SequentiallyPseudocompactSpace.pi (h : ∀ i, SequentiallyPseudocompactSpace (A i)) :
    SequentiallyPseudocompactSpace (∀ i, A i) := by
  intro W ho hn
  obtain ⟨U, hu, hm, hs, hj⟩ := boxes ho hn
  let p (i : ι) (φ : ℕ → ℕ) :=
    ∃ x : A i, ∀ V ∈ 𝓝 x, ∀ᶠ n in atTop, (V ∩ U (φ n) i).Nonempty
  have thin (i : ι) (φ : ℕ → ℕ) (_ : StrictMono φ) :
      ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ p i (φ ∘ ψ) := by
    obtain ⟨x, ψ, hψ, hx⟩ := h i (fun n ↦ U (φ n) i) (fun n ↦ hu (φ n) i)
      (fun n ↦ hm (φ n) i)
    exact ⟨ψ, hψ, x, hx⟩
  have stable (i : ι) (φ ψ : ℕ → ℕ) (hφ : StrictMono φ) (hψ : StrictMono ψ)
      (he : ∀ᶠ n in atTop, ψ n ∈ range φ) (hp : p i φ) : p i ψ := by
    obtain ⟨x, hx⟩ := hp
    exact ⟨x, fun V hv ↦ eventually_thin (p := fun k ↦ (V ∩ U k i).Nonempty)
      hφ hψ he (hx V hv)⟩
  obtain ⟨φ, hφ, hh⟩ := diagonal hj p thin stable
  have hall (i : ι) : p i φ := by
    by_cases hi : ∃ n, U n i ≠ univ
    · exact hh i hi
    obtain ⟨x, -⟩ := hm 0 i
    refine ⟨x, fun V hv ↦ Eventually.of_forall fun n ↦ ?_⟩
    rw [not_not.mp ((not_exists.mp hi) (φ n))]
    exact ⟨x, mem_of_mem_nhds hv, mem_univ _⟩
  unfold p at hall
  choose x hx using hall
  refine ⟨x, φ, hφ, fun V hv ↦ ?_⟩
  obtain ⟨O, hov, ho, hxo⟩ := mem_nhds_iff.mp hv
  obtain ⟨F, B, hb, hsub⟩ := isOpen_pi_iff.mp ho x hxo
  have he : ∀ᶠ n in atTop, ∀ i ∈ F, (B i ∩ U (φ n) i).Nonempty :=
    (eventually_all_finset F).mpr fun i hi ↦ hx i _ ((hb i hi).1.mem_nhds (hb i hi).2)
  refine he.mono fun n hn ↦ ?_
  have hl (i : ι) : ∃ y ∈ U (φ n) i, i ∈ F → y ∈ B i := by
    by_cases hi : i ∈ F
    · obtain ⟨y, hy, hy'⟩ := hn i hi
      exact ⟨y, hy', fun _ ↦ hy⟩
    obtain ⟨y, hy⟩ := hm (φ n) i
    exact ⟨y, hy, fun h ↦ False.elim (hi h)⟩
  choose y hy hy' using hl
  exact ⟨y, hov (hsub hy'), hs _ y hy⟩

/-- Arbitrary products of selectively sequentially pseudocompact spaces. -/
theorem SelectivelySequentiallyPseudocompactSpace.pi
    (h : ∀ i, SelectivelySequentiallyPseudocompactSpace (A i)) :
    SelectivelySequentiallyPseudocompactSpace (∀ i, A i) := by
  intro W ho hn
  obtain ⟨U, hu, hm, hs, hj⟩ := boxes ho hn
  let p (i : ι) (φ : ℕ → ℕ) :=
    ∃ v : ℕ → A i, (∀ n, v n ∈ U n i) ∧ ∃ x, Tendsto (v ∘ φ) atTop (𝓝 x)
  have thin (i : ι) (φ : ℕ → ℕ) (hφ : StrictMono φ) :
      ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ p i (φ ∘ ψ) := by
    obtain ⟨u, hu, x, ψ, hψ, ht⟩ := h i (fun n ↦ U (φ n) i)
      (fun n ↦ hu (φ n) i) (fun n ↦ hm (φ n) i)
    obtain ⟨v, hv, he⟩ := extend_choice (U := fun n ↦ U n i) (fun n ↦ hm n i) hφ hu
    refine ⟨ψ, hψ, v, hv, x, ?_⟩
    rwa [← Function.comp_assoc, he]
  have stable (i : ι) (φ ψ : ℕ → ℕ) (hφ : StrictMono φ) (hψ : StrictMono ψ)
      (he : ∀ᶠ n in atTop, ψ n ∈ range φ) (hp : p i φ) : p i ψ := by
    obtain ⟨v, hv, x, ht⟩ := hp
    refine ⟨v, hv, x, tendsto_def.mpr fun V hh ↦ ?_⟩
    exact eventually_thin (p := fun k ↦ v k ∈ V) hφ hψ he (ht.eventually hh)
  obtain ⟨φ, hφ, hh⟩ := diagonal hj p thin stable
  have hall (i : ι) : p i φ := by
    by_cases hi : ∃ n, U n i ≠ univ
    · exact hh i hi
    obtain ⟨x, -⟩ := hm 0 i
    refine ⟨fun _ ↦ x, fun n ↦ ?_, x, tendsto_const_nhds⟩
    rw [not_not.mp ((not_exists.mp hi) n)]
    exact mem_univ _
  unfold p at hall
  choose v hv x ht using hall
  exact ⟨fun n i ↦ v i n, fun n ↦ hs n _ (fun i ↦ hv i n), x, φ, hφ,
    tendsto_pi_nhds.mpr ht⟩

end TopologyByExample
