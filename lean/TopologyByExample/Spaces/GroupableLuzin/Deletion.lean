/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GroupableLuzin.Diagonal
public import TopologyByExample.Theorems.CountableDeletionGames
public import TopologyByExample.Theorems.GroupableSubcovers
public import TopologyByExample.Theorems.Consolidated.TbeOp0381

/-!
# Countable deletions preserve groupable ω-subcovers

The topology of countable deletions makes countable sets closed.
A cover member in the refinement has an open enlargement with only countably many
extra points. Group the enlargements subject to a prescribed finite set of points
which may not be deleted. Countable closure controls all possible deletions, and
a diagonal union gives a single grouping.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open SelectionPrinciples

variable {X : Type} [TopologicalSpace X] {U : Set (Set (CountableDeletion X))}

private theorem lifted_blocks (h : OmegaChooseGroupable X) (hu : U ∈ omegaCovers _)
    (V : Set (CountableDeletion X) → Set X)
    (hv : ∀ u ∈ U, IsOpen (V u) ∧ V u ≠ univ ∧ u ⊆ out ⁻¹' V u)
    (A : Finset (CountableDeletion X)) :
    ∃ B : ℕ → Set (Set (CountableDeletion X)),
      (∀ n, (B n).Finite ∧ (B n).Nonempty ∧ B n ⊆ {u ∈ U | ↑A ⊆ u}) ∧
      Pairwise (fun n m ↦ Disjoint (B n) (B m)) ∧
      ∀ s : Finset X, ∀ᶠ n in atTop, ∃ u ∈ B n, (s : Set X) ⊆ V u := by
  classical
  let W := {u ∈ U | ↑A ⊆ u}
  have hc : V '' W ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ ?_
    · rintro _ ⟨u, hu, rfl⟩
      exact (hv u hu.1).1
    · rintro ⟨u, hu, he⟩
      exact (hv u hu.1).2.1 he
    obtain ⟨u, hm, hs⟩ := hu.2.finite_subset (s.image mk ∪ A)
    refine ⟨_, mem_image_of_mem V (show u ∈ W from
      ⟨hm, fun x hx ↦ hs (Finset.mem_union_right _ hx)⟩), fun x hx ↦ ?_⟩
    exact (hv u hm).2.2 (show mk x ∈ u from
      hs (Finset.mem_union_left _ (Finset.mem_image_of_mem mk hx)))
  obtain ⟨D, hd, _, G, hg, hdis, heq, hcover⟩ := h _ hc
  choose! e hem heV using fun v (hv : v ∈ D) ↦ hd hv
  have hmem (n) : G n ⊆ D := heq ▸ subset_iUnion G n
  refine ⟨fun n ↦ e '' G n, fun n ↦ ⟨(hg n).1.image _, (hg n).2.image _,
    image_subset_iff.mpr fun v h ↦ hem v (hmem n h)⟩, fun n m hnm ↦ ?_, fun s ↦ ?_⟩
  · apply disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    have : w = v :=
      (heV w (hmem m hw)).symm.trans ((congrArg V he).trans (heV v (hmem n hv)))
    exact disjoint_left.mp (hdis hnm) hv (this ▸ hw)
  · filter_upwards [hcover s] with n hn
    obtain ⟨v, hv, hs⟩ := hn
    exact ⟨_, mem_image_of_mem e hv, hs.trans (heV v (hmem n hv)).symm.subset⟩

variable [SecondCountableTopology X] [T1Space X]

private theorem proper_enlargement {u : Set (CountableDeletion X)} (ho : IsOpen u)
    (hn : u ≠ univ) :
    ∃ v : Set X, (IsOpen v ∧ v ≠ univ ∧ u ⊆ out ⁻¹' v) ∧ (out ⁻¹' v \ u).Countable := by
  obtain ⟨v, hv, hs, hc⟩ := exists_open_diff ho
  obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem u).mp hn
  refine ⟨v \ {out x}, ⟨hv.sdiff isClosed_singleton, ?_, fun y hy ↦ ⟨hs hy, ?_⟩⟩, hc.mono ?_⟩
  · exact fun he ↦ (he.symm ▸ mem_univ (out x) : out x ∈ v \ {out x}).2 rfl
  · rintro (rfl : y = x)
    exact hx hy
  · rintro _ ⟨⟨hy, _⟩, hyu⟩
    exact ⟨hy, hyu⟩

/-- The countable-deletion refinement of a second-countable T₁ space has
groupable ω-subcovers whenever the original space does. -/
theorem omegaChooseGroupable (h : OmegaChooseGroupable X) :
    OmegaChooseGroupable (CountableDeletion X) := by
  classical
  intro U hu
  choose! V hv hc using fun u (hm : u ∈ U) ↦
    proper_enlargement (hu.1.isOpen _ hm) (fun he ↦ hu.1.not_univ (he ▸ hm))
  choose B hb hd he using lifted_blocks h hu V hv
  let op (n : ℕ) (A : Finset (CountableDeletion X)) :=
    ⋃ u ∈ B A n, out ⁻¹' V u \ u
  have ho (n A) : (op n A).Countable :=
    (hb A n).1.countable.biUnion fun u hm ↦ hc u ((hb A n).2.2 hm).1
  obtain ⟨D, _, hD, hcl⟩ := ScreenableDowker.exists_countable_closed op ho countable_empty
  let S := {A : Finset (CountableDeletion X) | ↑A ⊆ D}
  have hs : S.Countable := by
    refine ((countable_ofPred_finite_subset hD).preimage Finset.coe_injective).mono ?_
    exact fun A hA ↦ ⟨A.finite_toSet, hA⟩
  have : Countable S := hs.to_subtype
  have : Nonempty S := ⟨⟨∅, by simp [S]⟩⟩
  obtain ⟨a, ha⟩ := exists_surjective_nat S
  obtain ⟨C, hC, hdis, hlate⟩ := diagonal_blocks (fun i ↦ B (a i)) U
    (fun i n ↦ ⟨(hb _ n).1, (hb _ n).2.1, ((hb _ n).2.2).trans (sep_subset _ _)⟩)
    (fun i ↦ hd _)
  refine omegaGroupable_of_blocks hu C hC hdis fun s ↦ ?_
  obtain ⟨i, hi⟩ := ha ⟨(s.finite_toSet.inter_of_left D).toFinset, by simp [S]⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp (he (a i) (s.image out))
  filter_upwards [hlate i k] with n hn
  obtain ⟨m, hkm, hm⟩ := hn
  obtain ⟨u, hu, hsu⟩ := hk m hkm
  refine ⟨u, hm hu, fun x hx ↦ ?_⟩
  by_contra hxu
  have hxD : x ∈ D := hcl m (a i) (a i).property (mem_iUnion₂.mpr
    ⟨u, hu, hsu (Finset.mem_image_of_mem out hx), hxu⟩)
  apply hxu
  apply ((hb _ m).2.2 hu).2
  rw [hi]
  simpa using ⟨hx, hxD⟩

/-- Groupable ω-subcovers are invariant under this refinement. -/
theorem omegaChooseGroupable_iff :
    OmegaChooseGroupable (CountableDeletion X) ↔ OmegaChooseGroupable X :=
  ⟨fun h ↦ h.image continuousOut fun x ↦ ⟨mk x, rfl⟩, omegaChooseGroupable⟩

end TopologyByExample.CountableDeletion
