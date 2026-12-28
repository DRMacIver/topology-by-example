/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitUnion
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Theorems.TsabanSelection.LargeCovers
import Mathlib.Topology.MetricSpace.Perfect

/-!
# Two sets of reals whose large covers split and whose union has a large cover that does not

Under the continuum hypothesis there are two sets of infinite subsets of the natural numbers, both
regarded as sets of reals, such that every open large cover of either set is the disjoint union of
two large covers, while the large cover of their union by the sets `{s | n ∈ s}` is not.

L. Zdomskyy proved that the property is consistently preserved by finite unions: *A semifilter
approach to selection principles*, Comment. Math. Univ. Carolin. 46 (2005), 525–539.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SplitPromises

open SelectionPrinciples

/-- If the indices of every sequence of distinct open sets that contains each point infinitely often
can be divided into two parts with the same property, then every open large cover splits. -/
theorem splitCovers_of_index {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (h : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ x m, ∃ n ≥ m, x ∈ U n) →
      ∃ B : ℕ → Bool, ∀ x c m, ∃ n ≥ m, B n = c ∧ x ∈ U n) :
    SpmAndArxivSurveys.SplitCovers (SpmAndArxivSurveys.largeCovers X)
      (SpmAndArxivSurveys.largeCovers X) := by
  intro 𝒰 h𝒰
  have hX : Nonempty X := h𝒰.1.toIsCover.nonempty_type
  obtain ⟨V, hV, hVl, hVc⟩ := largeCovers_countable h𝒰
  have : Countable V := hVc.to_subtype
  have : Infinite V := ((hVl.2 hX.some).mono (sep_subset _ _)).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ V) := nonempty_equiv_of_countable
  let U (n : ℕ) : Set X := e n
  have hUinj : Function.Injective U := Subtype.val_injective.comp e.injective
  have hUV (n) : U n ∈ V := (e n).property
  have hφ (x : X) : {n | x ∈ U n}.Infinite := by
    refine fun hfin ↦ hVl.2 x ((hfin.image U).subset fun u hu ↦ ?_)
    obtain ⟨n, hn⟩ := e.surjective ⟨u, hu.1⟩
    have hn' : U n = u := congrArg Subtype.val hn
    exact ⟨n, (hn' ▸ hu.2 : x ∈ U n), hn'⟩
  obtain ⟨B, hB⟩ := h U (fun n ↦ hVl.1.isOpen _ (hUV n)) fun x m ↦
    ((hφ x).exists_gt m).imp fun n hn ↦ ⟨hn.2.le, hn.1⟩
  have hA (c : Bool) : U '' {n | B n = c} ∈ SpmAndArxivSurveys.largeCovers X := by
    have hi (x : X) : {u ∈ U '' {n | B n = c} | x ∈ u}.Infinite := by
      have h1 : {n | B n = c ∧ x ∈ U n}.Infinite :=
        infinite_of_forall_exists_gt fun m ↦
          (hB x c (m + 1)).imp fun n hn ↦ ⟨hn.2, Nat.lt_of_succ_le hn.1⟩
      refine (h1.image hUinj.injOn).mono ?_
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨mem_image_of_mem U hn.1, hn.2⟩
    refine ⟨⟨⟨(hi hX.some).nonempty.imp fun _ hu ↦ hu.1, fun x ↦ (hi x).nonempty, ?_⟩, ?_⟩, hi⟩
    · rintro ⟨n, -, hn⟩
      exact hVl.1.not_univ (hn ▸ hUV n)
    · rintro _ ⟨n, -, rfl⟩
      exact hVl.1.isOpen _ (hUV n)
  have hsub (c : Bool) : U '' {n | B n = c} ⊆ 𝒰 := by
    rintro _ ⟨n, -, rfl⟩
    exact hV (hUV n)
  refine ⟨U '' {n | B n = true}, 𝒰 \ U '' {n | B n = true}, disjoint_sdiff_right,
    union_sdiff_cancel (hsub true), ⟨_, subset_rfl, hA true⟩, U '' {n | B n = false},
    fun u hu ↦ ⟨hsub false hu, ?_⟩, hA false⟩
  obtain ⟨n, hn, rfl⟩ := hu
  rintro ⟨m, hm, hmn⟩
  rw [hUinj hmn] at hm
  exact absurd (Eq.trans (Eq.symm hm) hn) (by decide)

/-- The real points with a given label in a chain of stages. -/
def union (e : (ℕ → Bool) → ℝ) (f : OmegaOne → Stage) (c : Bool) : Set ℝ :=
  {r | ∃ a s, (c, s) ∈ (f a).1 ∧ e s = r}

/-- The open large covers of the set of all points with a given label split. -/
theorem split_union {e : (ℕ → Bool) → ℝ} (he : Continuous e) {f : OmegaOne → Stage}
    (hg : ∀ a, Good (f a)) (hm : Monotone f) (hf : ∀ q, ∃ a, Handles (f a) q) (c : Bool) :
    SpmAndArxivSurveys.SplitCovers (SpmAndArxivSurveys.largeCovers (union e f c))
      (SpmAndArxivSurveys.largeCovers (union e f c)) := by
  refine splitCovers_of_index fun U hU hUi ↦ ?_
  choose O hO hOU using fun n ↦ isOpen_induced_iff.mp (hU n)
  obtain ⟨a, ⟨s, hs, m, hsm⟩ | ⟨B, hB⟩⟩ :=
    hf (.inr (c, fun n ↦ ⟨e ⁻¹' O n, (hO n).preimage he⟩))
  · obtain ⟨n, hn, hsn⟩ := hUi ⟨e s, a, s, hs, rfl⟩ m
    exact (hsm n hn ((hOU n).symm.subset hsn)).elim
  · refine ⟨B, fun ⟨r, b, s, hs, hr⟩ d m ↦ ?_⟩
    subst hr
    obtain ⟨n, hn, hd, hsn⟩ := (hg (max a b)).keeps c s _ ((hm (le_max_right a b)).1 hs)
      ((hm (le_max_left a b)).2 hB) d m
    exact ⟨n, hn, hd, (hOU n).subset hsn⟩

/-- Under the continuum hypothesis there are two sets of reals whose open large covers split into
two large covers, such that the union of the two sets does not have this property. -/
theorem op2178 (hCH : continuum.{0} = aleph 1) :
    ¬ SpmAndArxivSurveys.SpmChSplitLambdaLambdaFiniteUnion := by
  obtain ⟨e, -, he, hinj⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    Cardinal.not_countable_real
  obtain ⟨f, hg, hm, hbase, hf⟩ := exists_stages hCH
  intro h
  have hS := h (union e f true) (union e f false) (split_union he hg hm hf true)
    (split_union he hg hm hf false)
  have hemb : IsClosedEmbedding e := he.isClosedEmbedding hinj
  choose O hO hOe using fun n : ℕ ↦ hemb.isInducing.isOpen_iff.mp
    (isOpen_iff_prefix.mpr fun s hs ↦ ⟨n + 1, fun s' h ↦ (h n (lt_add_one n)).trans hs⟩ :
      IsOpen {s : ℕ → Bool | s n = true})
  have hOe' (n s) : e s ∈ O n ↔ s n = true := Set.ext_iff.mp (hOe n) s
  let Z : Set ℝ := union e f true ∪ union e f false
  let W (n : ℕ) : Set Z := Subtype.val ⁻¹' O n
  have hpt (z : Z) : ∃ s : ℕ → Bool, e s = z ∧ ∀ m, ∃ n ≥ m, s n = true := by
    obtain ⟨z, ⟨a, s, hs, hz⟩ | ⟨a, s, hs, hz⟩⟩ := z
    · exact ⟨s, hz, (hg a).infinite _ hs⟩
    · exact ⟨s, hz, (hg a).infinite _ hs⟩
  have hmem (n : ℕ) : e (fun j ↦ decide (j ≠ n)) ∈ Z :=
    .inl ⟨⊥, _, (hbase ⊥).1 ⟨n, rfl⟩, rfl⟩
  have hW (n m : ℕ) : (⟨_, hmem n⟩ : Z) ∈ W m ↔ m ≠ n :=
    (hOe' m _).trans (by simp)
  have hWinj : Function.Injective W := by
    intro m n hmn
    by_contra hne
    exact (hW n n).mp (hmn ▸ (hW n m).mpr hne) rfl
  have hinf (z : Z) : {u ∈ range W | z ∈ u}.Infinite := by
    obtain ⟨s, hs, hsi⟩ := hpt z
    have h1 : {n | s n = true}.Infinite := infinite_of_forall_exists_gt fun m ↦
      (hsi (m + 1)).imp fun n hn ↦ ⟨hn.2, Nat.lt_of_succ_le hn.1⟩
    refine (h1.image hWinj.injOn).mono ?_
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨mem_range_self n, show z.val ∈ O n from hs ▸ (hOe' n s).mpr hn⟩
  obtain ⟨𝒜, ℬ, hd, hu, ⟨𝒜', hA', hA⟩, ℬ', hB', hB⟩ := hS (range W)
    ⟨⟨⟨range_nonempty W, fun z ↦ (hinf z).nonempty, fun ⟨n, hn⟩ ↦
      (hW n n).mp (hn ▸ mem_univ _) rfl⟩, by
        rintro _ ⟨n, rfl⟩
        exact (hO n).preimage continuous_subtypeVal⟩, hinf⟩
  classical
  obtain ⟨a, ⟨s, hs, hsA⟩ | ⟨s, hs, hsA⟩⟩ := hf (.inl fun n ↦ decide (W n ∈ 𝒜))
  · obtain ⟨u, hu', hz⟩ := hB.1.covers ⟨e s, .inl ⟨a, s, hs, rfl⟩⟩
    obtain ⟨n, rfl⟩ : u ∈ range W := hu ▸ .inr (hB' hu')
    exact hd.le_bot ⟨of_decide_eq_true (hsA n ((hOe' n s).mp hz)), hB' hu'⟩
  · obtain ⟨u, hu', hz⟩ := hA.1.covers ⟨e s, .inr ⟨a, s, hs, rfl⟩⟩
    obtain ⟨n, rfl⟩ : u ∈ range W := hu ▸ .inl (hA' hu')
    exact of_decide_eq_false (hsA n ((hOe' n s).mp hz)) (hA' hu')

end TopologyByExample.OpenProblems.Resolved.SplitPromises
