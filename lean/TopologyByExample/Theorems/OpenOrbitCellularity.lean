/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.Baire.Lemmas
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.TinyBundle063
import Mathlib.Tactic.TypeStar

/-!
# The countable chain condition from disjoint translates

In a Baire space with commuting homeomorphisms and open orbits, a
countable local π-base lets us find many translates of an open set
inside the closure of another. A countable dense family of translates
then distinguishes members of a disjoint open family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.OpenOrbitsSpace

open CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X]

private lemma clopen (p : X) : IsClopen (orbit p) :=
  CdhOrbits.isClopen_of_invariant fun e _ ↦ (map_mem_orbit_iff e).symm

private lemma family [CountablePiCharacter X] (p : X) :
    ∃ B : ℕ → Set X, (∀ n, IsOpen (B n) ∧ (B n).Nonempty ∧ B n ⊆ orbit p) ∧
      ∀ U : Set X, IsOpen U → p ∈ U → ∃ n, B n ⊆ U := by
  classical
  obtain ⟨B, hb, hs⟩ := PiBounds.local_family p
  refine ⟨fun n ↦ if B n ⊆ orbit p then B n else orbit p, fun n ↦ ?_, fun U hu hp ↦ ?_⟩
  · dsimp only
    split
    · exact ⟨(hb _ (mem_range_self n)).1, (hb _ (mem_range_self n)).2, ‹_›⟩
    · exact ⟨(clopen p).isOpen, ⟨_, mem_orbit_self _⟩, Subset.rfl⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hs _ (hu.inter (clopen p).isOpen) ⟨hp, mem_orbit_self p⟩
  refine ⟨n, ?_⟩
  simpa only [ite_eq_left (hn.trans inter_subset_right)] using hn.trans inter_subset_left

private lemma translates [WeaklyLindelofSpace X] (p : X) (B : Set X)
    (ho : IsOpen B) (hn : B.Nonempty)
    (hs : B ⊆ orbit p) :
    ∃ J : Set (X ≃ₜ X), J.Countable ∧
      ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ orbit p → ∃ g ∈ J, ∃ x ∈ B, g x ∈ V := by
  let U (g : X ≃ₜ X) := (orbit p)ᶜ ∪ g '' B
  have hc (y : X) : ∃ g, y ∈ U g := by
    by_cases hy : y ∈ orbit p
    · obtain ⟨x, hx⟩ := hn
      obtain ⟨g, hg⟩ := exists_map_eq (hs hx) hy
      exact ⟨g, Or.inr ⟨x, hx, hg⟩⟩
    exact ⟨Homeomorph.refl X, Or.inl hy⟩
  obtain ⟨J, hj, hd⟩ := WeaklyLindelofSpace.elim U
    (fun g ↦ (clopen p).isClosed.isOpen_compl.union (g.isOpenMap _ ho)) hc
  refine ⟨J, hj, fun V hv hne hsub ↦ ?_⟩
  obtain ⟨y, hy, hu⟩ := hd.inter_open_nonempty _ hv hne
  obtain ⟨g, hg, hgy⟩ := mem_iUnion₂.mp hu
  obtain ⟨x, hx, rfl⟩ := hgy.resolve_left (fun h ↦ h (hsub hy))
  exact ⟨g, hg, x, hx, hy⟩

omit [OpenOrbitsSpace X] in
private lemma commute [AbelianHomeomorphismGroup X] (g h : X ≃ₜ X) (x : X) :
    g (h x) = h (g x) :=
  congrArg (fun u : X ≃ₜ X ↦ u x) (AbelianHomeomorphismGroup.out h g)

private def region (p : X) (B W : Set X) :=
  orbit p ∩ ⋂ h : X ≃ₜ X, ⋂ _ : h p ∈ B, h ⁻¹' closure W

private lemma large_region [AbelianHomeomorphismGroup X] [BaireSpace X] (p : X) (B : ℕ → Set X)
    (hb : ∀ U : Set X, IsOpen U → p ∈ U → ∃ n, B n ⊆ U)
    (W : Set X) (ho : IsOpen W) (hn : (W ∩ orbit p).Nonempty) :
    ∃ n, (interior (region p (B n) W)).Nonempty := by
  have hc (n : ℕ) : IsClosed (region p (B n) W) :=
    (clopen p).isClosed.inter (isClosed_iInter fun h ↦ isClosed_iInter fun _ ↦
      isClosed_closure.preimage h.continuous)
  have hcov : W ∩ orbit p ⊆ ⋃ n, region p (B n) W := by
    rintro _ ⟨hw, g, rfl⟩
    obtain ⟨n, hs⟩ := hb _ (ho.preimage g.continuous) hw
    refine mem_iUnion.mpr ⟨n, ⟨g, rfl⟩, mem_iInter₂.mpr fun h hy ↦ ?_⟩
    exact subset_closure (show h (g p) ∈ W from (commute g h p) ▸ (show g (h p) ∈ W from hs hy))
  by_contra! h
  have hem := interior_iUnion_eq_empty_of_isClosed_nat hc fun n ↦ by
    unfold IsNowhereDense
    rw [(hc n).closure_eq]
    exact h n
  exact (not_nonempty_iff_eq_empty.mpr hem)
    (hn.mono (interior_maximal hcov (ho.inter (clopen p).isOpen)))

omit [OpenOrbitsSpace X] in
private lemma witness (p : X) (B W : Set X) (g h k : X ≃ₜ X)
    (hh : h p ∈ B) (hk : g (k p) ∈ interior (region p B W)) :
    h (g (k p)) ∈ interior (closure W) := by
  refine interior_maximal ?_ (h.isOpenMap _ isOpen_interior) (mem_image_of_mem h hk)
  rintro _ ⟨x, hx, rfl⟩
  exact mem_iInter₂.mp (interior_subset hx).2 h hh

omit [OpenOrbitsSpace X] in
private lemma overlap {A B : Set X} (ha : IsOpen A)
    (hd : Disjoint A B) {x : X} (hx : x ∈ interior (closure A))
    (hy : x ∈ interior (closure B)) : False := by
  obtain ⟨y, hb, hya⟩ := mem_closure_iff.mp (interior_subset hx) _ isOpen_interior hy
  obtain ⟨z, hza, hzb⟩ := mem_closure_iff.mp (interior_subset hb) _ ha hya
  exact disjoint_left.mp hd hza hzb

variable [WeaklyLindelofSpace X] [AbelianHomeomorphismGroup X] [BaireSpace X]
  [CountablePiCharacter X]

private lemma countable_orbit (p : X) (S : Set (Set X))
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) :
    {W ∈ S | (W ∩ orbit p).Nonempty}.Countable := by
  obtain ⟨B, hb, hs⟩ := family p
  choose J hj ht using fun n ↦ translates p (B n) (hb n).1 (hb n).2.1 (hb n).2.2
  let T (n : ℕ) (g : X ≃ₜ X) := {W ∈ S | ∃ h : X ≃ₜ X, h p ∈ B n ∧
    g (h p) ∈ interior (region p (B n) W)}
  have unique (n : ℕ) (g : X ≃ₜ X) : (T n g).Subsingleton := by
    rintro W ⟨hw, h, hh, h₁⟩ V ⟨hv, k, hk, h₂⟩
    by_contra hn
    apply overlap (ho W hw).1 (hd hw hv hn) (witness p _ W g k h hk h₁)
    rw [commute k g, commute k h, commute g h]
    exact witness p _ V g h k hh h₂
  apply (countable_iUnion fun n ↦ (hj n).biUnion fun g _ ↦ (unique n g).countable).mono
  rintro W ⟨hw, hne⟩
  obtain ⟨n, hn⟩ := large_region p B hs W (ho W hw).1 hne
  obtain ⟨g, hg, x, hx, hv⟩ := ht n _ isOpen_interior hn (interior_subset.trans inter_subset_left)
  obtain ⟨h, rfl⟩ := (hb n).2.2 hx
  exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨g, hg, hw, h, hx, hv⟩⟩

/-- In a weakly Lindelöf Baire space, commuting homeomorphisms and open orbits
give the countable chain condition under countable π-character. -/
theorem ccc (S : Set (Set X)) (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  obtain ⟨J, hj, ht⟩ := WeaklyLindelofSpace.elim (orbit (X := X))
    (fun x ↦ (clopen x).isOpen) (fun x ↦ ⟨x, mem_orbit_self x⟩)
  apply (hj.biUnion fun p _ ↦ countable_orbit p S ho hd).mono
  intro W hw
  obtain ⟨x, hx, h⟩ := ht.inter_open_nonempty _ (ho W hw).1 (ho W hw).2
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨p, hp, hw, x, hx, hxp⟩

end TopologyByExample.OpenOrbitsSpace
