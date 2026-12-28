/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import TopologyByExample.Theorems.DenseSets
import Mathlib.Order.OrderIsoNat

/-!
# Specialisation chains and finite discrete subspaces

When every discrete subspace is finite, failure of Noetherianity produces
an infinite strict specialisation chain. A Δ-space has finite singleton
closures and a Noetherian Δ-space is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace NoInfiniteDiscreteSubspace

/-- A chain of opens yields an infinite strict specialisation chain or an infinite
discrete subspace, according to the specialisations between the successive choices. -/
theorem exists_specializes_chain [h : NoInfiniteDiscreteSubspace X] (hn : ¬NoetherianSpace X) :
    ∃ g : ℕ → X, ∀ i j, i < j → g i ⤳ g j ∧ ¬g j ⤳ g i := by
  change ¬WellFoundedGT (Opens X) at hn
  rw [WellFoundedGT, RelEmbedding.wellFounded_iff_isEmpty, not_isEmpty_iff] at hn
  obtain ⟨a⟩ := hn
  let U : ℕ → Opens X := fun n ↦ a n
  have hu : StrictMono U := fun _ _ hlt ↦ a.map_rel_iff.2 hlt
  choose f hf hnot using fun n ↦
    Set.not_subset.mp (show ¬ (U (n + 1) : Set X) ⊆ U n from (hu n.lt_succ_self).not_ge)
  have hskip {n m : ℕ} (hlt : n < m) : ¬f m ⤳ f n :=
    fun hsp ↦ hnot m (hsp.mem_open (U m).isOpen (hu.monotone hlt (hf n)))
  have hi : Injective f := fun _ _ he ↦
    le_antisymm (le_of_not_gt fun h ↦ hskip h (specializes_of_eq he))
      (le_of_not_gt fun h ↦ hskip h (specializes_of_eq he.symm))
  let : IsTrans X Specializes := ⟨fun _ _ _ ↦ Specializes.trans⟩
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (· ⤳ ·) f
  · exact ⟨f ∘ g, fun i j hij ↦ ⟨hg i j hij, hskip (g.strictMono hij)⟩⟩
  exfalso
  refine (infinite_range_of_injective (hi.comp g.injective)) (h.out _ ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  have ho := (U (g n + 1)).isOpen.sdiff
    (isClosed_biUnion_finset (s := Finset.range n) (fun i _ ↦
      isClosed_closure (s := ({f (g i)} : Set X))))
  refine ⟨_, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ?_)⟩
  · rintro _ ⟨⟨hx, hx'⟩, m, rfl⟩
    rcases lt_trichotomy m n with hlt | rfl | hgt
    · exact (hx' (mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr hlt,
        subset_closure (mem_singleton _)⟩)).elim
    · rfl
    · exact (hnot (g m) (hu.monotone (g.strictMono hgt) hx)).elim
  · refine ⟨⟨hf (g n), ?_⟩, mem_range_self _⟩
    intro hx
    obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp hx
    exact hg i n (Finset.mem_range.mp hi) (specializes_iff_mem_closure.mpr he)

variable [NoInfiniteDiscreteSubspace X]

/-- A middle point of a strict chain cannot be open or closed. -/
theorem noetherian_of_tHalf (h : THalfSpace X) : NoetherianSpace X := by
  by_contra hn
  obtain ⟨g, hg⟩ := exists_specializes_chain hn
  rcases h (g 1) with ho | hc
  · have he : g 0 = g 1 := (hg 0 1 (by decide)).1.mem_open ho (mem_singleton _)
    exact (hg 0 1 (by decide)).2 (specializes_of_eq he.symm)
  · have he : g 2 = g 1 := (hg 1 2 (by decide)).1.mem_closed hc (mem_singleton _)
    exact (hg 1 2 (by decide)).2 (specializes_of_eq he)

/-- A middle singleton of a strict chain is nowhere dense but not closed. -/
theorem noetherian_of_nodec (h : NodecSpace X) : NoetherianSpace X := by
  by_contra hn
  obtain ⟨g, hg⟩ := exists_specializes_chain hn
  have hd : IsNowhereDense ({g 1} : Set X) := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hs := specializes_iff_mem_closure.mpr (interior_subset hx)
    have hx₀ := (hg 0 1 (by decide)).1.trans hs
    exact (hg 0 1 (by decide)).2
      (specializes_iff_mem_closure.mpr (interior_subset (hx₀.mem_open isOpen_interior hx)))
  have he : g 2 = g 1 := (hg 1 2 (by decide)).1.mem_closed (h _ hd) (mem_singleton _)
  exact (hg 1 2 (by decide)).2 (specializes_of_eq he)

end NoInfiniteDiscreteSubspace

namespace DeltaSetSpace

/-- In a Δ-space without infinite discrete subspaces all open sets are compact. -/
theorem noetherian [NoInfiniteDiscreteSubspace X] (h : DeltaSetSpace X) :
    NoetherianSpace X := by
  by_contra hn
  obtain ⟨g, hg⟩ := NoInfiniteDiscreteSubspace.exists_specializes_chain hn
  have hi : Injective g := fun i j he ↦
    le_antisymm (le_of_not_gt fun h ↦ (hg j i h).2 (specializes_of_eq he))
      (le_of_not_gt fun h ↦ (hg i j h).2 (specializes_of_eq he.symm))
  refine infinite_range_of_injective hi ((h.finite_closure (g 0)).subset ?_)
  rintro _ ⟨n, rfl⟩
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact subset_closure (mem_singleton _)
  exact (hg 0 n hn).1.mem_closure

/-- Every closed set in a Noetherian Δ-space is countable. In the infinite case
a function unbounded on the set yields a cover by proper closed subsets. -/
theorem countable_closed [NoetherianSpace X] (h : DeltaSetSpace X) (A : Closeds X) :
    (A : Set X).Countable := by
  apply wellFounded_lt.induction A
  clear A
  intro A ih
  by_cases ha : (A : Set X).Finite
  · exact ha.countable
  let e := Set.Infinite.natEmbedding _ ha
  obtain ⟨f, hf⟩ := (Subtype.val_injective.comp e.injective).hasLeftInverse
  obtain ⟨g, hfg, hc⟩ := iff_majorants.mp h f
  let B : ℕ → Closeds X := fun n ↦ A ⊓ ⟨{x | g x ≤ n}, hc n⟩
  have hb (n : ℕ) : B n < A := by
    refine lt_of_le_not_ge inf_le_left fun hle ↦ ?_
    have he : g (e (n + 1)) ≤ n := (hle (e (n + 1)).property).2
    exact n.not_succ_le_self ((hf (n + 1)).symm.le.trans ((hfg _).trans he))
  have hu : (⋃ n, (B n : Set X)).Countable := countable_iUnion fun n ↦ ih (B n) (hb n)
  apply hu.mono
  intro x hx
  exact mem_iUnion.mpr ⟨g x, show x ∈ B (g x) from ⟨hx, le_refl (g x)⟩⟩

/-- Noetherian Δ-spaces are countable. -/
theorem countable [NoetherianSpace X] (h : DeltaSetSpace X) : Countable X :=
  countable_univ_iff.mp (h.countable_closed ⊤)

end DeltaSetSpace

end TopologyByExample
