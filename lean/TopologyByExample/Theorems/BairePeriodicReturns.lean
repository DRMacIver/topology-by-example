/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitTranslates
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Topology.Baire.Lemmas

/-!
# Returns to a local π-base under commuting periodic maps

The countable chain condition supplies countably many shifts meeting each
local test on a dense open set. Commutativity lets us repeat such returns
until the initial shift disappears by periodicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OrbitRestrictions

open Set Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem dense_choices {ι : Type*} (V : ι → Set X) (ho : ∀ i, IsOpen (V i))
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∃ J : Set ι, J.Countable ∧ ∃ D : Set X, IsOpen D ∧ Dense D ∧
      ∀ x ∈ D, (∃ i, x ∈ V i) → ∃ j ∈ J, x ∈ V j := by
  let A := ⋃ i, V i
  have hA : IsOpen A := isOpen_iUnion ho
  have : WeaklyLindelofSpace A :=
    WeaklyLindelofSpace.of_ccc (ccc_of_isOpenEmbedding hA.isOpenEmbedding_subtypeVal hccc)
  obtain ⟨J, hj, hd⟩ := WeaklyLindelofSpace.elim (fun i ↦ (Subtype.val : A → X) ⁻¹' V i)
    (fun i ↦ (ho i).preimage continuous_subtypeVal)
    (fun x ↦ show ∃ i, x.val ∈ V i from mem_iUnion.mp x.property)
  let D := (closure A)ᶜ ∪ ⋃ i ∈ J, V i
  refine ⟨J, hj, D, isClosed_closure.isOpen_compl.union
    (isOpen_biUnion fun i _ ↦ ho i), dense_iff_inter_open.mpr ?_, ?_⟩
  · rintro W hw ⟨x, hx⟩
    by_cases ha : x ∈ closure A
    · obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp ha _ hw hx
      obtain ⟨z, hz, hm'⟩ := hd.inter_open_nonempty _ (hw.preimage continuous_subtypeVal)
        ⟨⟨y, hm⟩, hy⟩
      obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hm'
      exact ⟨z, hz, Or.inr (mem_iUnion₂.mpr ⟨i, hi, h⟩)⟩
    exact ⟨x, hx, Or.inl ha⟩
  rintro x (hx | hx) h
  · exact (hx (subset_closure (mem_iUnion.mpr h))).elim
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hx
  exact ⟨i, hi, hm⟩

variable [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X]

private theorem hit_of_return (H : Set (X ≃ₜ X)) (hc : H.Countable) (p : X) :
    ∃ D : Set X, D.Countable ∧ ∀ g : X ≃ₜ X,
      (∀ U, IsOpen U → p ∈ U → ∃ h ∈ H, h (g p) ∈ U) → g p ∈ closure D := by
  have := hc.to_subtype
  let word := fun l : List H ↦ l.foldr (fun h t ↦ t.trans h.val) (Homeomorph.refl X)
  refine ⟨range fun l ↦ word l p, countable_range _, fun g hg ↦ mem_closure_iff.mpr ?_⟩
  intro V hv hx
  have step (n : ℕ) (hn : 0 < n) : ∃ l : List H, word l (g^[n] p) ∈ V := by
    induction n with
    | zero => exact (lt_irrefl _ hn).elim
    | succ n ih =>
      rcases n.eq_zero_or_pos with rfl | h
      · exact ⟨[], hx⟩
      obtain ⟨l, hl⟩ := ih h
      have ht := (word l).continuous.comp (g.continuous.iterate n)
      obtain ⟨b, hb, he⟩ := hg _ (hv.preimage ht) hl
      have hcomm (k : ℕ) (z : X) : b (g^[k] z) = g^[k] (b z) := by
        have hbg : Function.Commute b g :=
          fun y ↦ congrArg (fun f : X ≃ₜ X ↦ f y) (AbelianHomeomorphismGroup.out g b)
        exact hbg.iterate_right k z
      refine ⟨⟨b, hb⟩ :: l, ?_⟩
      change b (word l (g^[n+1] p)) ∈ V
      have hbw (z : X) : b (word l z) = word l (b z) :=
        congrArg (fun f : X ≃ₜ X ↦ f z) (AbelianHomeomorphismGroup.out (word l) b)
      rw [hbw, Function.iterate_succ_apply, hcomm]
      exact he
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out g
  obtain ⟨l, hl⟩ := step n hn
  rw [he] at hl
  exact ⟨word l p, hl, mem_range_self l⟩

variable [CountablePiCharacter X]

private theorem orbit_dense_choices (p : X)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∃ D : Set X, D.Countable ∧ ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ (∀ n, Dense (W n)) ∧
      ∀ g : X ≃ₜ X, g p ∈ ⋂ n, W n → g p ∈ closure D := by
  let O := range fun g : X ≃ₜ X ↦ g p
  by_cases hi : p ∈ interior (closure O)
  · obtain ⟨B, hb, hsub⟩ := PiBounds.local_family p
    choose J hj W hw hd hm using fun n : ℕ ↦ dense_choices
      (fun t : X ≃ₜ X ↦ t ⁻¹' B n)
      (fun t ↦ ((hb _ (mem_range_self n)).1).preimage t.continuous) hccc
    obtain ⟨D, hc, hh⟩ := hit_of_return (⋃ n, J n) (countable_iUnion hj) p
    refine ⟨D, hc, W, hw, hd, fun g hx ↦ hh g fun U hu hp ↦ ?_⟩
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hsub _ (hu.inter isOpen_interior) ⟨hp, hi⟩
    obtain ⟨ho, y, hy⟩ := hb _ (mem_range_self n)
    obtain ⟨_, hmem, k, rfl⟩ := mem_closure_iff.mp (interior_subset (hn hy).2) _ ho hy
    obtain ⟨t, ht, ht'⟩ := hm n _ (mem_iInter.mp hx n) ⟨g.symm.trans k, by simpa⟩
    exact ⟨t, mem_iUnion.mpr ⟨n, ht⟩, (hn ht').1⟩
  have hd : Dense (closure O)ᶜ := by
    refine dense_iff_inter_open.mpr ?_
    rintro U hu ⟨x, hx⟩
    by_contra h
    have hs : U ⊆ closure O := fun y hy ↦ by_contra fun hm ↦ h ⟨y, hy, hm⟩
    obtain ⟨_, hg, g, rfl⟩ := mem_closure_iff.mp (hs hx) _ hu hx
    refine hi (interior_maximal (show g ⁻¹' U ⊆ closure O from ?_)
      (hu.preimage g.continuous) hg)
    intro y hy
    refine mem_closure_iff.mpr fun V hv hm ↦ ?_
    obtain ⟨_, ⟨z, hz, he⟩, f, hf⟩ := mem_closure_iff.mp (hs hy) _ (g.isOpenMap V hv)
      (mem_image_of_mem g hm)
    exact ⟨z, hz, f.trans g.symm, by simp [hf, ← he]⟩
  refine ⟨∅, countable_empty, fun _ ↦ (closure O)ᶜ, fun _ ↦ isClosed_closure.isOpen_compl,
    fun _ ↦ hd, fun g hg ↦ ?_⟩
  exact (mem_iInter.mp hg 0 (subset_closure (mem_range_self g))).elim

/-- Countable cellularity gives separability for Baire spaces of countable
π-character with countably many orbits of commuting periodic homeomorphisms. -/
theorem periodic_baire [BaireSpace X] [Countable (Quotient (homeoOrbitSetoid X))]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SeparableSpace X := by
  let Q := Quotient (homeoOrbitSetoid X)
  choose D hd W hw hc hm using fun q : Q ↦ orbit_dense_choices q.out hccc
  have h := dense_iInter_of_isOpen (f := fun i : Q × ℕ ↦ W i.1 i.2)
    (fun i ↦ hw _ _) (fun i ↦ hc _ _)
  refine ⟨⋃ q, D q, countable_iUnion hd, dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  obtain ⟨x, hx, ha⟩ := h.inter_open_nonempty _ hu hn
  let q : Q := Quotient.mk (homeoOrbitSetoid X) x
  obtain ⟨g, hg⟩ := Quotient.exact (Quotient.out_eq q)
  have hh : x ∈ closure (D q) := by
    rw [← hg]
    apply hm q g
    rw [hg]
    exact mem_iInter.mpr fun n ↦ mem_iInter.mp ha (q, n)
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hh _ hu hx
  exact ⟨y, hy, mem_iUnion.mpr ⟨q, hy'⟩⟩

/-- The case of finitely many orbits. -/
theorem periodic_baire_finite [BaireSpace X] [FinitelyManyOrbitsSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SeparableSpace X := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  exact periodic_baire hccc

/-- Open orbits suffice too, since disjoint nonempty open sets are countable in number. -/
theorem periodic_baire_open [BaireSpace X] [OpenOrbitsSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SeparableSpace X := by
  let q := Quotient.mk (homeoOrbitSetoid X)
  let O := fun a : Quotient (homeoOrbitSetoid X) ↦ {y | q y = a}
  have hO (a) : IsOpen (O a) ∧ (O a).Nonempty := by
    have he : O a = {y | ∃ h : X ≃ₜ X, h a.out = y} := by
      ext y
      exact ⟨fun hy ↦ Quotient.exact (a.out_eq.trans (show q y = a from hy).symm),
        fun hy ↦ (Quotient.sound (s := homeoOrbitSetoid X) hy).symm.trans a.out_eq⟩
    exact ⟨he.symm ▸ OpenOrbitsSpace.out a.out, a.out, a.out_eq⟩
  have hm : (range O).Countable := by
    apply hccc _ (forall_mem_range.mpr hO)
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
    exact disjoint_left.mpr fun y hy hz ↦ h (congrArg O ((show q y = a from hy).symm.trans hz))
  have : Countable (Quotient (homeoOrbitSetoid X)) := by
    have hi : Function.Injective O := by
      intro a b h
      have ha : a.out ∈ O a := a.out_eq
      rw [h] at ha
      exact a.out_eq.symm.trans ha
    have := hm.to_subtype
    exact Function.Injective.countable (f := fun a ↦ (⟨O a, mem_range_self a⟩ : range O))
      fun _ _ e ↦ hi (congrArg Subtype.val e)
  exact periodic_baire hccc

end TopologyByExample.OrbitRestrictions
