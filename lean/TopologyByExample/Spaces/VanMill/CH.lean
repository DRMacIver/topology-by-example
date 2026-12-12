/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.GDelta.MetrizableSpace
public import TopologyByExample.Theorems.SierpinskiContinuum

/-!
# Van Mill's constant-or-translation dichotomy

The topological step in van Mill's Theorem 4.1 only needs a countable set of candidate
values and displacements. Take ambient closures of the corresponding pieces. Away
from a countable exceptional set these closed sets are disjoint and cover. Along any
path avoiding the exceptional set, Sierpiński's theorem forces a single choice. One
dense path connected subset suffices to determine the map everywhere on its domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function

namespace TopologyByExample.VanMill

variable {G : Type} [TopologicalSpace G] {ι : Type} [Countable ι]

/-- A countable closed cover with countably many exceptions and overlaps contains
the whole space as one of its members if every cocountable set contains a dense
path connected subset. -/
theorem exists_univ_of_countable_overlaps
    (hpath : ∀ K : Set G, K.Countable → ∃ D : Set G, Dense D ∧ IsPathConnected D ∧ Disjoint D K)
    (F : ι → Set G) (hF : ∀ i, IsClosed (F i)) (hmiss : (⋃ i, F i)ᶜ.Countable)
    (hover : ∀ i j, i ≠ j → (F i ∩ F j).Countable) : ∃ i, F i = univ := by
  let K := (⋃ i, F i)ᶜ ∪ ⋃ i, ⋃ j, ⋃ (_ : i ≠ j), F i ∩ F j
  have hk : K.Countable := hmiss.union (countable_iUnion fun i ↦ countable_iUnion fun j ↦
    countable_iUnion fun h ↦ hover i j h)
  obtain ⟨D, hd, ⟨x, hx, hxD⟩, hdK⟩ := hpath K hk
  have hcov : D ⊆ ⋃ i, F i := fun y hy ↦ by
    by_contra hn
    exact disjoint_left.mp hdK hy (Or.inl hn)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  refine ⟨i, eq_univ_of_forall fun y ↦ closure_minimal ?_ (hF i) (hd y)⟩
  intro z hz
  obtain ⟨γ, hγ⟩ := hxD hz
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov hz)
  have hpair : Pairwise (Disjoint on fun k ↦ γ ⁻¹' F k) := by
    intro a b hab
    apply disjoint_left.mpr
    intro t ha hb
    exact disjoint_left.mp hdK (hγ t) (Or.inr (mem_iUnion.mpr ⟨a, mem_iUnion.mpr
      ⟨b, mem_iUnion.mpr ⟨hab, ha, hb⟩⟩⟩))
  have hfull : ⋃ k, γ ⁻¹' F k = univ := by
    rw [← preimage_iUnion]
    exact eq_univ_of_forall fun t ↦ hcov (hγ t)
  have he : i = j := PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ
    (F := fun k ↦ γ ⁻¹' F k) (fun k ↦ (hF k).preimage γ.continuous) hpair hfull
    ⟨0, by simpa using hi⟩ ⟨1, by simpa using hj⟩
  exact he.symm ▸ hj

variable [PolishSpace G] [AddCommGroup G] [IsTopologicalAddGroup G]
  (H : AddSubgroup G)
  (hhit : ∀ K : Set G, IsGδ K → ¬K.Countable → (K ∩ (H : Set G)).Nonempty)
  (hpath : ∀ K : Set G, K.Countable → ∃ D : Set G, Dense D ∧ IsPathConnected D ∧ Disjoint D K)

include hhit hpath

omit [IsTopologicalAddGroup G] in
/-- A continuous selection from a countable family of maps with countable pairwise
coincidence sets agrees with a single member, even after countably many deletions. -/
theorem single_selection (A : Set H) (hA : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ)
    (p : ι → H → H) (hp : ∀ i, Continuous (p i))
    (he : ∀ i j, i ≠ j → {x | p i x = p j x}.Countable)
    (hc : ∀ x ∈ Aᶜ, ∃ i, f x = p i x) : ∃ i, ∀ x ∈ Aᶜ, f x = p i x := by
  let v : H → G := Subtype.val
  let E (i : ι) := {x ∈ Aᶜ | f x = p i x}
  let F (i : ι) := closure (v '' E i)
  have hd (i : ι) {x : H} (hx : x ∈ Aᶜ) (hi : v x ∈ F i) : f x = p i x := by
    have hx' : x ∈ closure (E i) := by
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
      exact hi
    have heq : EqOn f (p i) (E i) := fun _ h ↦ h.2
    exact heq.of_subset_closure (t := closure (E i) ∩ Aᶜ) (hf.mono inter_subset_right)
      (hp i).continuousOn (fun _ h ↦ ⟨subset_closure h, h.1⟩) inter_subset_left ⟨hx', hx⟩
  have hsmall (K : Set G) (hK : IsGδ K) (B : Set H) (hb : B.Countable)
      (hsub : ∀ x : H, v x ∈ K → x ∈ B) : K.Countable := by
    refine Countable.of_sdiff (t := v '' B) ?_ (hb.image _)
    by_contra hu
    obtain ⟨x, ⟨hx, hn⟩, hxH⟩ := hhit _ (hK.inter (hb.image v).isGδ_compl) hu
    exact hn ⟨⟨x, hxH⟩, hsub _ hx, rfl⟩
  have hmiss : (⋃ i, F i)ᶜ.Countable := by
    refine hsmall _ ?_ A hA ?_
    · rw [compl_iUnion]
      exact IsGδ.iInter_of_isOpen fun i ↦ isClosed_closure.isOpen_compl
    · intro x hx
      by_contra hn
      obtain ⟨i, hi⟩ := hc x hn
      exact hx (mem_iUnion.mpr ⟨i, subset_closure ⟨x, ⟨hn, hi⟩, rfl⟩⟩)
  have hover (i j : ι) (hij : i ≠ j) : (F i ∩ F j).Countable := by
    refine hsmall _ (isClosed_closure.inter isClosed_closure).isGδ _ (hA.union (he i j hij)) ?_
    intro x hx
    by_cases ha : x ∈ A
    · exact Or.inl ha
    · exact Or.inr ((hd i ha hx.1).symm.trans (hd j ha hx.2))
  obtain ⟨i, hi⟩ := exists_univ_of_countable_overlaps hpath F
    (fun _ ↦ isClosed_closure) hmiss hover
  exact ⟨i, fun x hx ↦ hd i hx (hi.symm ▸ mem_univ (v x))⟩

/-- The topological step in van Mill's Theorem 4.1. Under CH every set of cardinality
less than the continuum is countable, so the diagonal construction supplies such an
`S` for each continuous self-map. -/
theorem constant_or_translation (bool : ∀ x : H, x + x = 0)
    (A : Set H) (hA : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ)
    (S : Set H) (hS : S.Countable) (hc : ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S) :
    (∃ a : H, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a := by
  have : Countable S := hS.to_subtype
  let p : S ⊕ S → H → H := Sum.elim (fun s _ ↦ s.val) (fun s x ↦ x + s.val)
  have hp : ∀ i, Continuous (p i) := by
    rintro (s | s)
    · exact continuous_const
    · exact continuous_id.add continuous_const
  have he : ∀ i j, i ≠ j → {x | p i x = p j x}.Countable := by
    rintro (s | s) (t | t) hn <;> apply Set.Subsingleton.countable <;> intro x hx y hy
    · exact (hn (congrArg Sum.inl (Subtype.ext hx))).elim
    · exact add_right_cancel (show x + t.val = y + t.val from Eq.trans (Eq.symm hx) hy)
    · exact add_right_cancel (show x + s.val = y + s.val from Eq.trans hx (Eq.symm hy))
    · exact (hn (congrArg Sum.inr (Subtype.ext (add_left_cancel hx)))).elim
  have hcov : ∀ x ∈ Aᶜ, ∃ i, f x = p i x := by
    intro x hx
    rcases hc x hx with hs | hs
    · exact ⟨Sum.inl ⟨_, hs⟩, rfl⟩
    · refine ⟨Sum.inr ⟨_, hs⟩, ?_⟩
      change f x = x + (f x + x)
      rw [add_comm (f x), ← add_assoc, bool, zero_add]
  obtain ⟨s | s, hs⟩ := single_selection H hhit hpath A hA f hf p hp he hcov
  · exact Or.inl ⟨s.val, hs⟩
  · exact Or.inr ⟨s.val, hs⟩

/-- Van Mill's Theorem 4.1 for a subgroup with the diagonal property, allowing
a countable exceptional set in the domain. -/
theorem constant_or_translation_of_ch (bool : ∀ x : H, x + x = 0)
    (hdiag : ∀ A : Set H, A.Countable → ∀ f : H → H, ContinuousOn f Aᶜ →
      ∃ S : Set H, Cardinal.mk S < Cardinal.continuum ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S)
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (A : Set H) (hA : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ) :
    (∃ a : H, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a := by
  obtain ⟨S, hs, hc⟩ := hdiag A hA f hf
  rw [hCH, Cardinal.lt_aleph_one_iff, Cardinal.le_aleph0_iff_set_countable] at hs
  exact constant_or_translation H hhit hpath bool A hA f hf S hs hc

end TopologyByExample.VanMill
