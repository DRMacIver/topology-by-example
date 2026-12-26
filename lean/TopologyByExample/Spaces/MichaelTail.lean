/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GenericLuzinSelection

/-!
# A set of reals concentrated on the rationals for finite-subset covers

Under CH enumerate the countable families of open sets by countable ordinals.
At stage α, consider every family listed so far and every finite set of
rationals and earlier points. If the members containing that finite set
have dense union, choose the next point in the union. These are countably
many dense open conditions.

If the family at stage β covers every finite set of rationals, it also covers
every finite set of rationals and points chosen from stage β onwards. In
fact, on removing the last point, every rational can take its place by
induction. The union used for that last choice thus contained the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.MichaelTail

open LuzinGeneric

private theorem next_point (U : OmegaOne → ℕ → Set ℝ) (ho : ∀ b n, IsOpen (U b n))
    (a : OmegaOne) (old : ∀ b, b < a → ℝ) :
    ∃ x, (∀ b (hb : b < a), x ≠ old b hb) ∧
      ∀ b ≤ a, ∀ A : Finset ℝ, (A : Set ℝ) ⊆
        realSeed ∪ range (fun c : Iio a ↦ old c c.prop) →
        Dense (extensionSet (U b) A) → x ∈ extensionSet (U b) A := by
  let S := realSeed ∪ range (fun c : Iio a ↦ old c c.prop)
  have := (OmegaOne.countable_Iio a).to_subtype
  have hs : S.Countable := realSeed_countable.union (countable_range _)
  have := (OmegaOne.countable_Iic a).to_subtype
  let T := {A : Finset ℝ | (A : Set ℝ) ⊆ S}
  have ht : T.Countable := by
    refine ((countable_ofPred_finite_subset hs).preimage Finset.coe_injective).mono ?_
    exact fun A h ↦ ⟨A.finite_toSet, h⟩
  have := ht.to_subtype
  let E (p : Iic a × T) := extensionSet (U p.1.val) p.2.val
  let D := {p | Dense (E p)}
  have hm : IsMeagre (S ∪ ⋃ p : D, (E p.val)ᶜ) :=
    (LuzinCH.isMeagre_of_countable hs).union (isMeagre_iUnion fun p ↦
      (isClosed_compl_and_isNowhereDense_compl.mpr
        ⟨isOpen_extensionSet (ho p.val.1) _, p.prop⟩).2.isMeagre)
  obtain ⟨x, hx⟩ := (dense_of_mem_residual hm).nonempty
  refine ⟨x, fun b hb he ↦ hx (.inl (.inr ⟨⟨b, hb⟩, he.symm⟩)), fun b hb A hA hd ↦ ?_⟩
  by_contra hn
  exact hx (.inr (mem_iUnion.mpr ⟨⟨(⟨b, hb⟩, ⟨A, hA⟩), hd⟩, hn⟩))

private noncomputable def point (U : OmegaOne → ℕ → Set ℝ) (ho : ∀ b n, IsOpen (U b n)) :
    OmegaOne → ℝ :=
  wellFounded_lt.fix fun a old ↦ (next_point U ho a old).choose

private theorem point_spec (U : OmegaOne → ℕ → Set ℝ) (ho : ∀ b n, IsOpen (U b n))
    (a : OmegaOne) :
    (∀ b < a, point U ho a ≠ point U ho b) ∧
      ∀ b ≤ a, ∀ A : Finset ℝ, (A : Set ℝ) ⊆
        realSeed ∪ range (fun c : Iio a ↦ point U ho c) →
        Dense (extensionSet (U b) A) → point U ho a ∈ extensionSet (U b) A := by
  have he : point U ho a = (next_point U ho a (fun c _ ↦ point U ho c)).choose := by
    rw [point, WellFounded.fix_eq]
  rw [he]
  exact (next_point U ho a (fun c _ ↦ point U ho c)).choose_spec

private theorem covers_finite (U : OmegaOne → ℕ → Set ℝ) (ho : ∀ b n, IsOpen (U b n))
    {b : OmegaOne} (hc : OmegaCovers (U b) realSeed)
    (I : Finset OmegaOne) (hi : ∀ a ∈ I, b ≤ a) :
    OmegaCovers (U b) (realSeed ∪ point U ho '' (I : Set OmegaOne)) := by
  induction I using Finset.induction_on_max with
  | empty => simpa using hc
  | insert a I hlt ih =>
    have hp := ih fun c h ↦ hi c (Finset.mem_insert_of_mem h)
    rw [Finset.coe_insert, image_insert_eq, union_insert]
    apply omegaCovers_insert
    intro A hA
    refine (point_spec U ho a).2 b (hi a (Finset.mem_insert_self _ _)) A ?_
      (dense_extensionSet (realSeed_dense.mono subset_union_left) hp hA)
    refine hA.trans (union_subset_union_right _ ?_)
    rintro _ ⟨c, h, rfl⟩
    exact ⟨⟨c, hlt c h⟩, rfl⟩

/-- Under CH there is an uncountable set of reals containing the rationals
such that any countable family of open sets covering all finite subsets
of the rationals covers all finite subsets off a countable exception set. -/
public theorem exists_set (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ S : Set ℝ, realSeed ⊆ S ∧ ¬S.Countable ∧ ∀ U : ℕ → Set ℝ,
      (∀ n, IsOpen (U n)) → OmegaCovers U realSeed →
        ∃ D : Set ℝ, D.Countable ∧ OmegaCovers U (S \ D) := by
  obtain ⟨V, hv⟩ := exists_openSequences_enumeration (Y := ℝ) ch
  let W (a : OmegaOne) (n : ℕ) := (V a 0 n : Set ℝ)
  have hw (a n) : IsOpen (W a n) := (V a 0 n).isOpen
  let p := point W hw
  have hi : Function.Injective p := by
    intro a b e
    exact le_antisymm (le_of_not_gt fun h ↦ (point_spec W hw a).1 b h e)
      (le_of_not_gt fun h ↦ (point_spec W hw b).1 a h e.symm)
  refine ⟨realSeed ∪ range p, subset_union_left, fun h ↦ ?_, fun U ho hc ↦ ?_⟩
  · apply not_countable_univ (α := OmegaOne)
    simpa only [preimage_range] using (h.mono subset_union_right).preimage hi
  obtain ⟨b, he⟩ := hv (fun _ n ↦ ⟨U n, ho n⟩)
  have e : W b = U := by funext n; simp [W, he]
  rw [← e] at hc ⊢
  refine ⟨p '' Iio b, (OmegaOne.countable_Iio b).image _, fun A hA ↦ ?_⟩
  have hf := (A.finite_toSet.preimage hi.injOn).inter_of_left (Ici b)
  refine covers_finite W hw hc hf.toFinset (fun a ha ↦ (hf.mem_toFinset.mp ha).2) A ?_
  intro x hx
  rcases (hA hx).1 with h | ⟨a, rfl⟩
  · exact .inl h
  · have hba : b ≤ a := le_of_not_gt fun hab ↦ (hA hx).2 ⟨a, mem_Iio.mpr hab, rfl⟩
    exact .inr ⟨a, hf.mem_toFinset.mpr ⟨hx, mem_Ici.mpr hba⟩, rfl⟩

end TopologyByExample.MichaelTail
