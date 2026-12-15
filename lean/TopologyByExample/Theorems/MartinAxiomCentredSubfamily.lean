/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne

/-!
# Under `MA(ℵ₁)`, uncountable families in a ccc poset have uncountable centred subfamilies

Let `P` be a ccc forcing poset and `s : ω₁ → P`. Under `MA(ℵ₁)` there is an uncountable set `F` of
indices such that `{s α | α ∈ F}` is centred
(`SetTheory.exists_uncountable_centred_of_martinsAxiom`).

The proof first finds a condition `q` such that every extension of `q` is compatible with
uncountably many `s α` (otherwise a maximal antichain of conditions compatible with only countably
many `s α` yields a contradiction), then applies `MA(ℵ₁)` to the extensions of `q` with the dense
sets "some `s α` with `α ≥ γ` lies below", `γ < ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.SetTheory

variable {P : Type} [Preorder P]

/-- An uncountable type has an element outside any countable set. -/
theorem exists_notMem_omegaOne_of_countable {I : Set OmegaOne} (hI : I.Countable) :
    ∃ β, β ∉ I := by
  by_contra h
  push Not at h
  exact not_countable (α := OmegaOne) (countable_univ_iff.1 (hI.mono fun x _ ↦ h x))

/-- In a ccc poset, a family `s : ω₁ → P` has a condition `q` all of whose extensions are
compatible with uncountably many members of the family. -/
theorem exists_forall_ge_uncountable_compatible (hccc : CCC P) (s : OmegaOne → P) :
    ∃ q : P, ∀ r, q ≤ r → ¬ {α | Compatible r (s α)}.Countable := by
  by_contra hne
  push Not at hne
  -- the conditions compatible with only countably many members
  let Bad : Set P := {r | {α | Compatible r (s α)}.Countable}
  have hBad : ∀ q : P, ∃ r ∈ Bad, q ≤ r := fun q ↦ by
    obtain ⟨r, hqr, hr⟩ := hne q
    exact ⟨r, hr, hqr⟩
  obtain ⟨A, hAB, hAmax⟩ : ∃ A ∈ {A : Set P | A ⊆ Bad ∧ IsForcingAntichain A},
      ∀ A' ∈ {A : Set P | A ⊆ Bad ∧ IsForcingAntichain A}, A ⊆ A' → A' = A := by
    have hch : ∀ c ⊆ {A : Set P | A ⊆ Bad ∧ IsForcingAntichain A}, IsChain (· ⊆ ·) c →
        ∃ ub ∈ {A : Set P | A ⊆ Bad ∧ IsForcingAntichain A}, ∀ A ∈ c, A ⊆ ub := by
      intro c hcs hc
      refine ⟨⋃₀ c, ⟨sUnion_subset fun A hA ↦ (hcs hA).1, ?_⟩, fun A hA ↦ subset_sUnion_of_mem hA⟩
      rintro p ⟨A, hA, hpA⟩ q ⟨A', hA', hqA'⟩ hpq
      rcases hc.total hA hA' with h | h
      · exact (hcs hA').2 p (h hpA) q hqA' hpq
      · exact (hcs hA).2 p hpA q (h hqA') hpq
    obtain ⟨A, hA, hAm⟩ := zorn_subset _ hch
    exact ⟨A, hA, fun A' hA' h ↦ (hAm hA' h).antisymm h⟩
  have hAc : A.Countable := hccc A hAB.2
  have hI : (⋃ r ∈ A, {α | Compatible r (s α)}).Countable :=
    hAc.biUnion fun r hr ↦ hAB.1 hr
  obtain ⟨β, hβ⟩ := exists_notMem_omegaOne_of_countable hI
  obtain ⟨r', hr'B, hr'⟩ := hBad (s β)
  by_cases hcomp : ∃ r ∈ A, Compatible r' r
  · obtain ⟨r, hrA, u, hu, hru⟩ := hcomp
    exact hβ (mem_biUnion hrA ⟨u, hru, hr'.trans hu⟩)
  · push Not at hcomp
    have hr'A : r' ∉ A := fun h ↦ hcomp r' h ⟨r', le_rfl, le_rfl⟩
    have := hAmax (insert r' A) ⟨insert_subset hr'B hAB.1, fun p hp q hq hpq ↦ ?_⟩
      (subset_insert _ _)
    · exact hr'A (this ▸ mem_insert _ _)
    · rcases hp with rfl | hp <;> rcases hq with rfl | hq
      · exact absurd rfl hpq
      · exact fun h ↦ hcomp q hq h
      · exact fun ⟨u, h1, h2⟩ ↦ hcomp p hp ⟨u, h2, h1⟩
      · exact hAB.2 p hp q hq hpq

/-- The poset of extensions of a condition `q` is again ccc. -/
theorem ccc_Ici (hccc : CCC P) (q : P) : CCC (Ici q) := by
  intro A hA
  have hinj : Set.InjOn (Subtype.val : Ici q → P) A := Subtype.val_injective.injOn
  refine countable_of_injective_of_countable_image hinj (hccc ((↑) '' A) ?_)
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hab ⟨u, hau, hbu⟩
  exact hA a ha b hb (fun e ↦ hab (by rw [e])) ⟨⟨u, a.property.trans hau⟩, hau, hbu⟩

/-- **Under `MA(ℵ₁)` a family `s : ω₁ → P` in a ccc poset has an uncountable centred subfamily.** -/
theorem exists_uncountable_centred_of_martinsAxiom (hMA : MartinsAxiomKappa ℵ₁) (hccc : CCC P)
    (s : OmegaOne → P) :
    ∃ F : Set OmegaOne, ¬ F.Countable ∧
      ∀ t : Finset OmegaOne, (t : Set OmegaOne) ⊆ F → ∃ p : P, ∀ α ∈ t, s α ≤ p := by
  obtain ⟨q, hq⟩ := exists_forall_ge_uncountable_compatible hccc s
  have : Nonempty (Ici q) := ⟨⟨q, le_rfl⟩⟩
  let D : Set (Set (Ici q)) :=
    range fun γ : OmegaOne ↦ {r : Ici q | ∃ α, γ ≤ α ∧ s α ≤ r.val}
  have hO : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨G, ⟨hGne, hGdir, hGlow⟩, hGD⟩ := hMA (Ici q) (ccc_Ici hccc q) D
    (by
      rintro _ ⟨γ, rfl⟩
      refine ⟨fun r r' hrr' ⟨α, hα, hsr⟩ ↦ ⟨α, hα, hsr.trans hrr'⟩, fun r ↦ ?_⟩
      obtain ⟨α, hα, hrα⟩ : ∃ α, Compatible r.val (s α) ∧ γ ≤ α := by
        by_contra h
        push Not at h
        exact hq r.val r.property ((OmegaOne.countable_Iio γ).mono fun α hα ↦ h α hα)
      obtain ⟨u, hru, hsu⟩ := hα
      exact ⟨⟨u, r.property.trans hru⟩, ⟨α, hrα, hsu⟩, hru⟩)
    ((mk_range_le).trans hO.le)
  have hex : ∀ t : Finset OmegaOne, (∀ α ∈ t, ∃ r ∈ G, s α ≤ r.val) →
      ∃ r ∈ G, ∀ α ∈ t, s α ≤ r.val := by
    intro t
    induction t using Finset.induction_on with
    | empty => intro _; obtain ⟨r, hr⟩ := hGne; exact ⟨r, hr, by simp⟩
    | insert a t _ ih =>
      intro h
      obtain ⟨r, hrG, hr⟩ := ih fun α hα ↦ h α (Finset.mem_insert_of_mem hα)
      obtain ⟨r', hr'G, hr'⟩ := h a (Finset.mem_insert_self _ _)
      obtain ⟨u, huG, hru, hr'u⟩ := hGdir r hrG r' hr'G
      refine ⟨u, huG, fun α hα ↦ ?_⟩
      rcases Finset.mem_insert.1 hα with rfl | hα
      · exact hr'.trans hr'u
      · exact (hr α hα).trans hru
  refine ⟨{α | ∃ r ∈ G, s α ≤ r.val}, fun hc ↦ ?_, fun t ht ↦ ?_⟩
  · obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hc
    obtain ⟨γ, hγ⟩ := exists_gt b
    obtain ⟨r, hrG, α, hα, hsr⟩ := hGD _ ⟨γ, rfl⟩
    exact absurd (hb ⟨r, hrG, hsr⟩) (not_le_of_gt (hγ.trans_le hα))
  · obtain ⟨r, -, hr⟩ := hex t fun α hα ↦ ht hα
    exact ⟨r.val, hr⟩

end TopologyByExample.SetTheory
