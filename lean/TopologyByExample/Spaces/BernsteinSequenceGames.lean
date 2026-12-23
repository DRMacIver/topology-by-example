/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinSequence
import all TopologyByExample.Spaces.BernsteinSequence
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Spaces.BernsteinFort
import all TopologyByExample.Spaces.BernsteinFort

/-!
# Covers of compact sets in the Bernstein sequence space

The complements of single points close to a point `q` outside the Bernstein set form
k-covers, since compact sets are countable. Finitely many points from each of a sequence of
shrinking neighbourhoods of `q` form a compact set together with the added point. So the
space is not k-Menger.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open BernsteinUncountableClosed

namespace BernsteinSequence

private theorem countable_coords' {K : Set BernsteinSequence} (hK : IsCompact K) :
    (coords K).Countable := by
  have ho : IsOpen (pt '' D) := isOpen_iff_forall_mem_open.mpr fun _ ⟨x, hx, h⟩ ↦
    ⟨{pt x}, singleton_subset_iff.mpr ⟨x, hx, rfl⟩, isolated hx, h.symm⟩
  have hc := countable_coords (hK.inter_right ho.isClosed_compl)
    (fun x hx hm ↦ hm.2 ⟨x, hx, rfl⟩)
  refine ((countD.image Subtype.val).union hc).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  by_cases h : x ∈ D
  · exact Or.inl ⟨_, h, rfl⟩
  · exact Or.inr ⟨x, ⟨hx, fun ⟨y, hy, he⟩ ↦ h (inj he ▸ hy)⟩, rfl⟩

open CoverGames in
/-- Finitely many members of each of a sequence of k-covers need not form a k-cover. -/
theorem not_kMenger : ¬Wins .compact .fin .sequence BernsteinSequence := by
  classical
  rintro ⟨F, _, hw⟩
  obtain ⟨q, hq, hcon⟩ := BernsteinFort.exists_condensation
  let U (n : ℕ) : Set (Set BernsteinSequence) :=
    {u | ∃ b : bern, b.val ∈ Metric.ball q (1 / (n + 1)) ∧ ({pt b}ᶜ : Set BernsteinSequence) = u}
  have hfree (n : ℕ) {A : Set ℝ} (hA : A.Countable) :
      ∃ b : bern, b.val ∈ Metric.ball q (1 / ((n : ℝ) + 1)) ∧ b.val ∉ A := by
    by_contra! h
    exact hcon _ Nat.one_div_pos_of_nat (hA.mono fun x hx ↦ h ⟨x, hx.1⟩ hx.2)
  have hU (n : ℕ) : Legal .compact (U n) := by
    refine ⟨?_, ?_, ?_, fun K hK ↦ ?_⟩
    · obtain ⟨b, hb, _⟩ := hfree n countable_empty
      exact ⟨_, b, hb, rfl⟩
    · rintro _ ⟨b, _, rfl⟩
      exact isOpen_compl_singleton
    · rintro _ ⟨b, _, he⟩
      have hb : pt b ∈ ({pt b}ᶜ : Set BernsteinSequence) := he ▸ mem_univ _
      exact hb rfl
    · obtain ⟨b, hb, hn⟩ := hfree n (countable_coords' (show IsCompact K from hK))
      exact ⟨_, ⟨b, hb, rfl⟩, subset_compl_singleton_iff.mpr fun h ↦ hn ⟨b, h, rfl⟩⟩
  obtain ⟨hs, hc⟩ := hw U hU
  let P (n : ℕ) : Set BernsteinSequence := {x | ∃ b : bern, x = pt b ∧ {pt b}ᶜ ∈ F U n}
  have hP (n) : (P n).Finite := by
    refine Set.Finite.of_finite_image
      (f := fun x : BernsteinSequence ↦ ({x} : Set BernsteinSequence))
      (((hs n).2.image compl).subset ?_) singleton_injective.injOn
    rintro _ ⟨_, ⟨b, rfl, hb⟩, rfl⟩
    exact ⟨_, hb, compl_compl _⟩
  have hnear (n) (b : bern) (hb : pt b ∈ P n) : b.val ∈ Metric.ball q (1 / ((n : ℝ) + 1)) := by
    obtain ⟨b', he, hb'⟩ := hb
    obtain ⟨b'', hb'', he'⟩ := (hs n).1 hb'
    have h1 : b = b' := Option.some.inj he
    have h2 : b'' = b' := Option.some.inj (singleton_injective (compl_injective he'))
    rwa [h1, ← h2]
  have hK : IsCompact (insert p (⋃ n, P n)) := by
    refine isCompact_iff_finite_subcover.mpr fun V ho hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
    obtain ⟨C, hC, hCb, hm⟩ := (ho i).1 hi
    obtain ⟨ε, hε, hd⟩ := Metric.isOpen_iff.mp hC.isOpen_compl q fun h ↦ hq (hCb h)
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    have hf : (insert p (⋃ n, P n) \ V i).Finite := by
      refine ((finite_Iic N).biUnion fun n _ ↦ hP n).subset ?_
      rintro x ⟨rfl | hx, hn⟩
      · exact (hn hi).elim
      obtain ⟨n, hx⟩ := mem_iUnion.mp hx
      refine mem_biUnion (by_contra fun h ↦ ?_) hx
      obtain ⟨b, rfl, _⟩ := id hx
      refine hn (hm b fun hb ↦ hd (Metric.ball_subset_ball ?_ (hnear n b hx)) hb)
      exact (Nat.one_div_le_one_div (le_of_not_ge h)).trans hN.le
    obtain ⟨T, hT⟩ := hf.isCompact.elim_finite_subcover V ho (sdiff_subset.trans hcov)
    refine ⟨insert i T, fun x hx ↦ ?_⟩
    by_cases h : x ∈ V i
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
    · obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (hT ⟨hx, h⟩)
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjx⟩
  obtain ⟨u, hu, hKu⟩ := hc _ hK
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  obtain ⟨b, _, rfl⟩ := (hs n).1 hn
  exact hKu (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, b, rfl, hn⟩)) rfl

end BernsteinSequence

end TopologyByExample
