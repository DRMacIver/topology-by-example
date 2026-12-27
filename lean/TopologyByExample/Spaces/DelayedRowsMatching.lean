/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DelayedRowsPatterns
public import TopologyByExample.Spaces.DiamondRowsMatching

/-!
# Matching bits in bounded and unbounded positions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

variable {m : ℕ} {T : Set Ω}

private theorem above (ht : ¬ T.Countable) (c : Ω) (v : Ω → Fin m → Ω)
    (hd : T.Pairwise fun a b ↦ Disjoint (range (v a)) (range (v b))) :
    ∃ B ⊆ T, (¬ B.Countable) ∧ ∀ a ∈ B, ∀ i, c ≤ v a i := by
  have hs (i : Ω) : {a ∈ T | i ∈ range (v a)}.Subsingleton :=
    fun _ ha _ hb ↦ Classical.byContradiction fun hn ↦
      disjoint_left.mp (hd ha.1 hb.1 hn) ha.2 hb.2
  have hc := (OmegaOne.countable_Iio c).biUnion fun i _ ↦ (hs i).countable
  refine ⟨{a ∈ T | ∀ i, c ≤ v a i}, fun _ h ↦ h.1, ?_, fun _ h ↦ h.2⟩
  intro h
  refine ht ((hc.union h).mono fun a ha ↦ ?_)
  by_cases he : ∀ i, c ≤ v a i
  · exact Or.inr ⟨ha, he⟩
  obtain ⟨j, hj⟩ := not_forall.mp he
  exact Or.inl (mem_biUnion (lt_of_not_ge hj) ⟨ha, mem_range_self j⟩)

/-- Disjoint column tuples have a matching pair of indices. On positions
of bounded support both evaluations are zero. On all other positions the
eventual pattern property realizes the bits of the later tuple. -/
theorem Eventual.matching {X : Set Cantor} (h : Eventual X) : Matching X := by
  classical
  intro K _ T m ht z hz v hi hd
  obtain ⟨U, hU, hu, c, hc⟩ := thin_supports ht z
  obtain ⟨W, hW, hw, hhigh⟩ := above hu c v (hd.mono hU)
  obtain ⟨B, hB, hb, he⟩ := thin hw (fun a i j ↦ z a i (v a j))
  have hsub := hB.trans (hW.trans hU)
  by_cases hm : 0 < m
  · have hinj : InjOn v B := by
      intro a ha b hb hab
      by_contra hn
      exact disjoint_left.mp (hd (hsub ha) (hsub hb) hn) (mem_range_self ⟨0, hm⟩)
        (by rw [← hab]; exact mem_range_self _)
    have hlarge : ¬ (v '' B).Countable := fun hh ↦ hb
      (MapsTo.countable_of_injOn (mapsTo_image v B) hinj hh)
    have hdisj : PairwiseDisjointTuples (v '' B) := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hn
      exact hd (hsub ha) (hsub hb) (ne_of_apply_ne _ hn)
    obtain ⟨δ, G, hG, hg, hp⟩ :=
      h hm _ hlarge (by rintro _ ⟨a, ha, rfl⟩; exact hi a (hsub ha)) hdisj
    choose r hmem hv using fun s : G ↦ hG s.property
    have : Countable G := hg.to_subtype
    obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range r)
    obtain ⟨b, hbt, hgood⟩ := not_subset.mp (fun hh ↦
      hb (((OmegaOne.countable_Iic d).union (hc δ)).mono hh))
    have hdb : d < b := lt_of_not_ge fun h ↦ hgood (Or.inl h)
    let A := range (z b) \ PowBelow δ
    have hs : A ⊆ X \ PowBelow δ := by
      rintro _ ⟨⟨i, rfl⟩, hn⟩
      exact ⟨hz b i, hn⟩
    obtain ⟨s, hsg, hs'⟩ := hp A hs (finite_range _ |>.sdiff) (fun y j ↦ y (v b j))
    let a := r ⟨s, hsg⟩
    have hat : a ∈ B := hmem _
    have hev : v a = s := hv _
    refine ⟨a, hsub hat, b, hsub hbt, (hd (mem_range_self _)).trans_lt hdb, ?_⟩
    intro i j
    refine Eq.trans ?_ (congrFun (congrFun (he b hbt a hat) i) j)
    by_cases hy : z b i ∈ PowBelow δ
    · have hx : z b i ∈ PowBelow c := Classical.byContradiction fun hn ↦
        hgood (Or.inr ⟨hW (hB hbt), i, hy, hn⟩)
      exact (hx _ (hhigh a (hB hat) j)).trans (hx _ (hhigh b (hB hbt) j)).symm
    rw [hev]
    exact hs' _ ⟨mem_range_self i, hy⟩ j
  obtain ⟨a, ha⟩ : B.Nonempty := ne_empty_iff_nonempty.mp (fun h ↦ hb (h ▸ countable_empty))
  obtain ⟨b, hb', hba⟩ := not_subset.mp (fun h ↦ hb ((OmegaOne.countable_Iic a).mono h))
  exact ⟨a, hsub ha, b, hsub hb', lt_of_not_ge hba, fun _ j ↦
    (hm (Nat.zero_lt_of_lt j.isLt)).elim⟩

end TopologyByExample.DelayedRows
