/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCondensationSplit
import all TopologyByExample.Theorems.AlphaWeakRankCover

/-!
# Countability from successive uncountable subsets

At each stage choose a point and countably many successors. The
closure of the chosen points contains all potential accumulation
points. Following a branch through this countable family allows one
to avoid each of them in turn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [HereditarilyParacompactSpace X] [Weak X]

/-- A countability criterion using hereditary paracompactness, weak bases
and countability of the closure of every countable set. -/
theorem countable_of_splitting (hs : ∀ x : X, (saturation {x}).Countable)
    (hn : ∀ P : Set X, NoetherianSpace P → P.Countable)
    (hc : ∀ P : Set X, P.Countable → (closure P).Countable)
    {K : Set X} (hk : WayBelowOpen K univ) : K.Countable := by
  classical
  by_contra h
  obtain ⟨B, -, hb, hfinite⟩ := detection hk
  let I := {A : Set X | A ⊆ K ∧ ¬A.Countable}
  let root : I := ⟨K, Subset.rfl, h⟩
  have ne (A : I) : A.val.Nonempty :=
    ne_empty_iff_nonempty.mp fun he ↦ A.property.2 (he.symm ▸ countable_empty)
  choose p hp using ne
  have next (A : I) : ∃ F : Set I, F.Countable ∧
      (∀ T ∈ F, T.val ⊆ A.val \ {p A}) ∧
      ∀ y : X, ∃ T ∈ F, ∃ n, Disjoint T.val (B y n) := by
    have hu : ¬ (A.val \ {p A}).Countable := by
      intro he
      apply A.property.2
      exact (he.insert (p A)).mono fun z hz ↦
        or_iff_not_imp_left.mpr fun he ↦ ⟨hz, he⟩
    have hw : WayBelowOpen (A.val \ {p A}) univ := by
      refine ⟨subset_univ _, fun U ho he ↦ ?_⟩
      obtain ⟨G, hg, hf, hg'⟩ := hk.2 U ho he
      exact ⟨G, hg, hf, sdiff_subset.trans (A.property.1.trans hg')⟩
    obtain ⟨F, hf, ht, he⟩ := split_large hs hn hb hw hu
    refine ⟨Subtype.val ⁻¹' F, hf.preimage Subtype.val_injective,
      fun _ h ↦ (ht _ h).1, fun y ↦ ?_⟩
    obtain ⟨T, ht', n, hd⟩ := he y
    have hT := ht T ht'
    exact ⟨⟨T, hT.1.trans (sdiff_subset.trans A.property.1), hT.2⟩, ht', n, hd⟩
  choose F hF hsub he using next
  obtain ⟨R, hr, hroot, hR⟩ := countable_orbit hF root
  let D := closure (p '' R)
  have hd : D.Countable := hc _ (hr.image p)
  obtain ⟨d, hd'⟩ := hd.exists_eq_range
    ⟨p root, subset_closure (mem_image_of_mem p hroot)⟩
  have step (n : ℕ) (A : R) :
      ∃ T : R, T.val.val ⊆ A.val.val \ {p A.val} ∧
        ∃ k, Disjoint T.val.val (B (d n) k) := by
    obtain ⟨T, ht, hk⟩ := he A.val (d n)
    exact ⟨⟨T, hR _ A.property ht⟩, hsub _ _ ht, hk⟩
  choose child hchild hdis using step
  let a : ℕ → R := Nat.rec ⟨root, hroot⟩ child
  let u (n : ℕ) := p (a n).val
  have hm : Antitone fun n ↦ (a n).val.val :=
    antitone_nat_of_succ_le fun n ↦ (hchild n (a n)).trans sdiff_subset
  have hne {i j : ℕ} (hij : i < j) : u j ≠ u i :=
    (hchild i (a i) (hm (Nat.succ_le_of_lt hij) (hp (a j).val))).2
  have hin : Function.Injective u := by
    intro i j h
    exact le_antisymm (le_of_not_gt fun hj ↦ hne hj h)
      (le_of_not_gt fun hi ↦ hne hi h.symm)
  apply infinite_range_of_injective hin
  refine hfinite _ (range_subset_iff.mpr fun n ↦ (a n).val.property.1 (hp _)) ?_
  intro y
  by_cases hy : y ∈ D
  · obtain ⟨n, rfl⟩ := (show y ∈ range d from hd' ▸ hy)
    obtain ⟨k, hd⟩ := hdis n (a n)
    refine ⟨k, ((finite_Iic n).image u).subset ?_⟩
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact ⟨i, mem_Iic.mpr (le_of_not_gt fun hni ↦ disjoint_left.mp hd
      (hm (Nat.succ_le_of_lt hni) (hp _)) hi), rfl⟩
  obtain ⟨n, hn⟩ := hb _ isClosed_closure.isOpen_compl y hy
  refine ⟨n, finite_empty.subset ?_⟩
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact (hn hi (subset_closure (mem_image_of_mem p (a i).property))).elim

end TopologyByExample.RadialMore.Weak
