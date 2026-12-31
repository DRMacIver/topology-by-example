/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmetaExpansions

/-!
# Countable covers obtained from discrete families

We use only the finite-order refinement lemma, in ZFC. A condition
on open sets can be imposed on a countable cover of a closed subspace
by checking unions of discrete families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SubmetaCover

open DiamondMetaLindelof

universe u

variable {X : Type u} [TopologicalSpace X] {P : Set X → Prop}

/-- Cover a subset by countably many open sets satisfying the given condition. -/
@[expose] def Covered (P : Set X → Prop) (S : Set X) : Prop :=
  ∃ D : Set (Set X), D.Countable ∧ (∀ U ∈ D, IsOpen U ∧ P U) ∧ S ⊆ ⋃₀ D

theorem Covered.mono {S T : Set X} (h : Covered P S) (hs : T ⊆ S) : Covered P T := by
  obtain ⟨D, hc, hp, hd⟩ := h
  exact ⟨D, hc, hp, hs.trans hd⟩

theorem Covered.single {U : Set X} (ho : IsOpen U) (hp : P U) : Covered P U :=
  ⟨{U}, countable_singleton _, by rintro _ rfl; exact ⟨ho, hp⟩, by simp⟩

theorem Covered.union {S T : Set X} (h : Covered P S) (h' : Covered P T) : Covered P (S ∪ T) := by
  obtain ⟨D, hc, hp, hd⟩ := h
  obtain ⟨E, he, hq, ht⟩ := h'
  exact ⟨D ∪ E, hc.union he, fun U hu ↦ hu.elim (hp U) (hq U),
    by rw [sUnion_union]; exact union_subset_union hd ht⟩

theorem Covered.iUnion {S : ℕ → Set X} (h : ∀ n, Covered P (S n)) :
    Covered P (⋃ n, S n) := by
  choose D hc hp hd using h
  refine ⟨⋃ n, D n, countable_iUnion hc, ?_, iUnion_subset fun n ↦
    (hd n).trans (sUnion_mono (subset_iUnion D n))⟩
  intro U hu
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact hp n U hn

/-- The union of selected members of a discrete family of closed sets is closed. -/
theorem closed_union {I : Type*} {C : I → Set X} (hc : ∀ i, IsClosed (C i))
    (hd : DiamondMetaLindelof.IsDiscreteFamily C) (J : Set I) : IsClosed (⋃ i ∈ J, C i) := by
  rw [biUnion_eq_iUnion]
  refine LocallyFinite.isClosed_iUnion ?_ fun i ↦ hc _
  intro x
  obtain ⟨W, ho, hx, hw⟩ := hd x
  exact ⟨W, ho.mem_nhds hx, hw.finite.preimage Subtype.val_injective.injOn⟩

/-- No two distinct members of a discrete family can meet. -/
theorem unique_index {I : Type*} {C : I → Set X} (hd : DiamondMetaLindelof.IsDiscreteFamily C)
    {x : X} {i j} (hi : x ∈ C i) (hj : x ∈ C j) : i = j := by
  obtain ⟨W, -, hx, hw⟩ := hd x
  exact hw ⟨x, hi, hx⟩ ⟨x, hj, hx⟩

/-- Choosing one point per member gives a closed discrete subspace. -/
theorem representatives [T1Space X] {I : Type u} {C : I → Set X} (hn : ∀ i, (C i).Nonempty)
    (hd : DiamondMetaLindelof.IsDiscreteFamily C) :
    ∃ f : I → X, Function.Injective f ∧ IsClosed (range f) ∧ IsDiscrete (range f) := by
  choose f hf using hn
  have hi : Function.Injective f := fun i j he ↦ unique_index hd (hf i) (he.symm ▸ hf j)
  have hm : DiamondMetaLindelof.IsDiscreteFamily (fun i ↦ {f i}) := by
    intro x
    obtain ⟨U, ho, hx, hu⟩ := hd x
    refine ⟨U, ho, hx, ?_⟩
    rintro i ⟨_, rfl, hi⟩ j ⟨_, rfl, hj⟩
    exact hu ⟨_, hf i, hi⟩ ⟨_, hf j, hj⟩
  refine ⟨f, hi, ?_, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  · simpa only [iUnion_true, mem_univ, iUnion_singleton_eq_range] using
      closed_union (fun i ↦ isClosed_singleton) hm univ
  rintro _ ⟨i, rfl⟩
  obtain ⟨U, ho, hx, hu⟩ := hd (f i)
  refine ⟨U, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hx, mem_range_self _⟩)⟩
  rintro _ ⟨h, j, rfl⟩
  exact congrArg f (hu ⟨_, hf j, h⟩ ⟨_, hf i, hx⟩)

private def desired (P : Set X → Prop) (B : Set (Set X)) : Set X :=
  {x | ∃ b ∈ B, P b ∧ x ∈ b}

/-- A discrete family suffices to test whether every closed set covered by
good open sets admits a countable such cover. -/
theorem of_discrete [SubmetacompactSpace X] (hmono : ∀ {U V}, U ⊆ V → P V → P U)
    (hd : ∀ {I : Type u} {C : I → Set X}, (∀ i, IsClosed (C i)) →
      (∀ i, (C i).Nonempty) → DiamondMetaLindelof.IsDiscreteFamily C → ∀ J : Set I,
      (∀ i ∈ J, ∃ U, IsOpen U ∧ P U ∧ C i ⊆ U) → Covered P (⋃ i ∈ J, C i))
    {F : Set X} (hf : IsClosed F) (hp : ∀ x ∈ F, ∃ U, IsOpen U ∧ P U ∧ x ∈ U) :
    Covered P F := by
  classical
  let A := insert Fᶜ {U : Set X | IsOpen U ∧ P U}
  have ho : ∀ U ∈ A, IsOpen U := by
    rintro _ (rfl | h)
    · exact hf.isOpen_compl
    exact h.1
  have hc : ⋃₀ A = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ F
    · obtain ⟨U, hu, hu', hux⟩ := hp x hx
      exact ⟨U, Or.inr ⟨hu, hu'⟩, hux⟩
    exact ⟨Fᶜ, Or.inl rfl, hx⟩
  let Q (B : Set (Set X)) := Covered P (desired P B)
  have h0 : Q ∅ := ⟨∅, countable_empty, by simp, by simp [desired]⟩
  have hu {B D : Set (Set X)} (hb : Q B) (hd : Q D) : Q (B ∪ D) := by
    apply (Covered.union hb hd).mono
    rintro x ⟨b, h | h, hbp, hx⟩
    · exact Or.inl ⟨b, h, hbp, hx⟩
    exact Or.inr ⟨b, h, hbp, hx⟩
  have hw (B : ℕ → Set (Set X)) (hb : ∀ n, Q (B n)) : Q (⋃ n, B n) := by
    apply (Covered.iUnion (S := fun n ↦ desired P (B n)) hb).mono
    rintro x ⟨b, h, hbp, hx⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact mem_iUnion.mpr ⟨n, b, hn, hbp, hx⟩
  suffices ∃ B, OpenRefinement A B ∧ Q B by
    obtain ⟨B, hb, hq⟩ := this
    refine Covered.mono hq fun x hx ↦ ?_
    obtain ⟨b, hb', hxb⟩ := Refinements.member hb.cover x
    obtain ⟨a, rfl | h, hs⟩ := hb.refines b hb'
    · exact (hs hxb hx).elim
    exact ⟨b, hb', hmono hs h.2, hxb⟩
  refine refinement_of_expansions (P := Q) h0 @hu hw ?_ ho hc
  intro I C G hcl hn hdis hop hsub
  let J := {i | P (G i)}
  obtain ⟨D, hD, ht, hcov⟩ := hd hcl hn hdis J fun i hi ↦ ⟨G i, hop i, hi, hsub i⟩
  let W i := if i ∈ J then G i ∩ ⋃₀ D else G i
  refine ⟨W, ?_, D, hD, ht, ?_⟩
  · intro i
    unfold W
    split
    · rename_i hi
      exact ⟨(hop i).inter (isOpen_sUnion fun U h ↦ (ht U h).1),
        fun x hx ↦ ⟨hsub i hx, hcov (mem_iUnion₂.mpr ⟨i, hi, hx⟩)⟩, inter_subset_left⟩
    exact ⟨hop i, hsub i, subset_rfl⟩
  rintro x ⟨_, ⟨i, rfl⟩, hi, hx⟩
  by_cases he : i ∈ J
  · rw [show W i = _ from ite_eq_left he] at hx
    exact hx.2
  rw [show W i = _ from ite_eq_right he] at hi
  exact (he hi).elim

end TopologyByExample.SubmetaCover
