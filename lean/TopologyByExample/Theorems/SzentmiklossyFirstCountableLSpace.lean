/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne

/-!
# `TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MartinAxiomCentredSubfamily
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
section _Consolidated_002

/-!
# Szentmiklóssy: under `MA(ℵ₁)` there is no first-countable regular `L`-space

Under `MA(ℵ₁)` every regular, hereditarily Lindelöf, first-countable space is separable
(`TopologyByExample.Szentmiklossy.separableSpace_of_martinsAxiom`).

A non-separable space has a left-separated `ω₁`-sequence `x α ∉ closure {x β | β < α}`; regularity
gives open `V α ∋ x α` whose closures miss the earlier points. The poset of finite sets `p` of
indices with `x β ∉ V α` for `α < β` in `p` is ccc: after a Δ-system argument and a thinning to
blocks of equal size and increasing position, a condensation argument in the hereditarily
Lindelöf, first-countable space finds two blocks with no obstruction between them
(`exists_pair_clear`). `MA(ℵ₁)` then provides an uncountable centred family of singleton conditions,
that is an uncountable discrete subspace, which a hereditarily Lindelöf space cannot have.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Szentmiklossy

variable {X : Type*} [TopologicalSpace X]

/-- In a hereditarily Lindelöf space, an uncountable set has a point all of whose neighbourhoods
meet it in an uncountable set. -/
theorem exists_mem_forall_nhds_uncountable [HereditarilyLindelofSpace X] {Z : Set X}
    (hZ : ¬ Z.Countable) : ∃ z ∈ Z, ∀ U ∈ 𝓝 z, ¬ (U ∩ Z).Countable := by
  by_contra h
  push Not at h
  choose! U hU hUc using h
  obtain ⟨t, htc, htZ, hcov⟩ := (HereditarilyLindelofSpace.isLindelof Z).elim_nhds_subcover U hU
  refine hZ ((htc.biUnion fun x hx ↦ hUc x (htZ x hx)).mono fun z hz ↦ ?_)
  obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 (hcov hz)
  exact mem_biUnion hx ⟨hzx, hz⟩

/-- An uncountable family of finite sets of countable ordinals contains an `ω₁`-sequence of
distinct members with a common kernel `Δ`, whose remainders have a common size `n` and lie
block-wise increasingly. -/
theorem exists_delta_block_sequence (A : Set (Finset OmegaOne)) (hA : ¬ A.Countable) :
    ∃ (Δ : Finset OmegaOne) (n : ℕ) (p : OmegaOne → Finset OmegaOne), Function.Injective p ∧
      (∀ ξ, p ξ ∈ A) ∧ (∀ ξ, Δ ⊆ p ξ) ∧ (∀ ξ, (p ξ \ Δ).card = n) ∧
      ∀ ξ ζ, ξ < ζ → ∀ a ∈ p ξ \ Δ, ∀ b ∈ p ζ \ Δ, a < b := by
  classical
  let E : Set (Set OmegaOne) := (fun p : Finset OmegaOne ↦ (p : Set OmegaOne)) '' A
  have hE : ¬ E.Countable := fun h ↦
    hA (countable_of_injective_of_countable_image Finset.coe_injective.injOn h)
  obtain ⟨C, hCE, hC, Δ₀, hΔ₀, hpair⟩ := SetTheory.exists_uncountable_delta_system E
    (by rintro _ ⟨p, -, rfl⟩; exact p.finite_toSet) hE
  let A₁ : Set (Finset OmegaOne) := {p ∈ A | (p : Set OmegaOne) ∈ C}
  have hA₁ : ¬ A₁.Countable := fun h ↦ hC
    ((h.image fun p : Finset OmegaOne ↦ (p : Set OmegaOne)).mono fun c hc ↦ by
      obtain ⟨p, hpA, rfl⟩ := hCE hc
      exact ⟨p, ⟨hpA, hc⟩, rfl⟩)
  let Δ : Finset OmegaOne := hΔ₀.toFinset
  have hpair' : ∀ p ∈ A₁, ∀ q ∈ A₁, p ≠ q → (p : Set OmegaOne) ∩ q = Δ₀ := fun p hp q hq hpq ↦
    hpair _ hp.2 _ hq.2 fun h ↦ hpq (Finset.coe_injective h)
  have hΔp : ∀ p ∈ A₁, Δ ⊆ p := by
    intro p hp
    obtain ⟨q, hq, hqp⟩ : ∃ q ∈ A₁, q ≠ p := by
      by_contra h
      push Not at h
      exact hA₁ ((countable_singleton p).mono fun q hq ↦ h q hq)
    intro d hd
    have : d ∈ (p : Set OmegaOne) ∩ q := by
      rw [hpair' p hp q hq hqp.symm]; simpa [Δ] using hd
    exact this.1
  have hdisj : ∀ p ∈ A₁, ∀ q ∈ A₁, p ≠ q → Disjoint (p \ Δ) (q \ Δ) := by
    intro p hp q hq hpq
    rw [Finset.disjoint_left]
    intro a hap haq
    have : a ∈ (p : Set OmegaOne) ∩ q := ⟨(Finset.mem_sdiff.1 hap).1, (Finset.mem_sdiff.1 haq).1⟩
    rw [hpair' p hp q hq hpq] at this
    exact (Finset.mem_sdiff.1 hap).2 (by simpa [Δ] using this)
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ¬ {p ∈ A₁ | (p \ Δ).card = n}.Countable := by
    by_contra h
    push Not at h
    have hU : (⋃ n : ℕ, {p ∈ A₁ | (p \ Δ).card = n}).Countable := countable_iUnion h
    exact hA₁ (hU.mono fun p hp ↦ mem_iUnion.2 ⟨(p \ Δ).card,
      show p ∈ {q ∈ A₁ | (q \ Δ).card = (p \ Δ).card} from ⟨hp, rfl⟩⟩)
  set A₂ : Set (Finset OmegaOne) := {p ∈ A₁ | (p \ Δ).card = n} with hA₂
  -- the next member of the sequence
  have hnext : ∀ T : Set (Finset OmegaOne), ∃ p : Finset OmegaOne, T.Countable →
      (p ∈ A₂ ∧ p ∉ T ∧ ∀ q ∈ T, ∀ a ∈ q \ Δ, ∀ b ∈ p \ Δ, a < b) := by
    intro T
    by_cases hT : T.Countable
    · have hS : (⋃ q ∈ T, ((q \ Δ : Finset OmegaOne) : Set OmegaOne)).Countable :=
        hT.biUnion fun q _ ↦ (q \ Δ).countable_toSet
      obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable hS
      have hbad : ({p ∈ A₂ | ∃ b ∈ p \ Δ, b ≤ δ}).Countable := by
        refine ((OmegaOne.countable_Iic δ).biUnion fun b _ ↦
          (Set.Subsingleton.countable (s := {p ∈ A₂ | b ∈ p \ Δ}) ?_)).mono ?_
        · intro p hp q hq
          by_contra hpq
          exact Finset.disjoint_left.1 (hdisj p hp.1.1 q hq.1.1 hpq) hp.2 hq.2
        · rintro p ⟨hpA, b, hb, hbδ⟩
          exact mem_iUnion₂.2 ⟨b, hbδ, hpA, hb⟩
      obtain ⟨p, hpA₂, hp⟩ := not_subset.1 fun h ↦ hn ((hT.union hbad).mono h)
      refine ⟨p, fun _ ↦ ⟨hpA₂, fun h ↦ hp (Or.inl h), fun q hq a ha b hb ↦ ?_⟩⟩
      have haδ : a ≤ δ := hδ (mem_iUnion₂.2 ⟨q, hq, ha⟩)
      by_contra hba
      exact hp (Or.inr ⟨hpA₂, b, hb, (not_lt.1 hba).trans haδ⟩)
    · exact ⟨∅, fun h ↦ absurd h hT⟩
  choose next hnext using hnext
  let p : OmegaOne → Finset OmegaOne :=
    WellFounded.fix (wellFounded_lt (α := OmegaOne))
      fun ξ rec ↦ next (range fun ζ : Iio ξ ↦ rec ζ ζ.property)
  have hp : ∀ ξ, p ξ = next (range fun ζ : Iio ξ ↦ p ζ) := fun ξ ↦
    WellFounded.fix_eq _ _ _
  have hT : ∀ ξ, (range fun ζ : Iio ξ ↦ p ζ).Countable := fun ξ ↦
    have := (OmegaOne.countable_Iio ξ).to_subtype
    countable_range _
  have hspec : ∀ ξ, p ξ ∈ A₂ ∧ p ξ ∉ (range fun ζ : Iio ξ ↦ p ζ) ∧
      ∀ q ∈ (range fun ζ : Iio ξ ↦ p ζ), ∀ a ∈ q \ Δ, ∀ b ∈ p ξ \ Δ, a < b := fun ξ ↦ by
    rw [hp ξ]; exact hnext _ (hT ξ)
  refine ⟨Δ, n, p, ?_, fun ξ ↦ (hspec ξ).1.1.1, fun ξ ↦ hΔp _ (hspec ξ).1.1, fun ξ ↦
    (hspec ξ).1.2, fun ξ ζ hξζ a ha b hb ↦ (hspec ζ).2.2 _ ⟨⟨ξ, hξζ⟩, rfl⟩ a ha b hb⟩
  intro ξ ζ h
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact (hspec ζ).2.1 ⟨⟨ξ, hlt⟩, h⟩
  · exact (hspec ξ).2.1 ⟨⟨ζ, hlt⟩, h.symm⟩

section Clear

variable [FirstCountableTopology X] [HereditarilyLindelofSpace X]
  {x : OmegaOne → X} {V : OmegaOne → Set X} {Q : OmegaOne → Finset OmegaOne}

/-- The core of the chain condition argument. Let `Q ξ` be finite blocks of indices, each lying
entirely above the earlier ones, and `x` an injective sequence with `x β ∉ closure (V α)` for
`β < α`. For sub-blocks `R ξ ⊆ Q ξ` of common size `n`, any two uncountable sets of indices have
uncountable subsets `A'`, `B'` such that no `x b`, `b ∈ R j` with `j ∈ B'`, lies in the closure of
any `V a` with `a ∈ Q i`, `i ∈ A'`. -/
theorem exists_clear_of_card (hx : Function.Injective x)
    (hsep : ∀ β α, β < α → x β ∉ closure (V α))
    (hQ : ∀ ξ ζ, ξ < ζ → ∀ a ∈ Q ξ, ∀ b ∈ Q ζ, a < b) (n : ℕ) :
    ∀ (R : OmegaOne → Finset OmegaOne), (∀ ξ, R ξ ⊆ Q ξ) → (∀ ξ, (R ξ).card = n) →
      ∀ A B : Set OmegaOne, ¬ A.Countable → ¬ B.Countable →
        ∃ A' ⊆ A, ∃ B' ⊆ B, ¬ A'.Countable ∧ ¬ B'.Countable ∧
          ∀ i ∈ A', ∀ j ∈ B', ∀ a ∈ Q i, ∀ b ∈ R j, x b ∉ closure (V a) := by
  induction n with
  | zero =>
    intro R _ hR A B hA hB
    refine ⟨A, subset_rfl, B, subset_rfl, hA, hB, fun i _ j _ a _ b hb ↦ ?_⟩
    simp [Finset.card_eq_zero.1 (hR j)] at hb
  | succ n ih =>
    intro R hRQ hR A B hA hB
    choose m hm using fun j ↦ Finset.card_pos.1 (by rw [hR j]; omega)
    have hmono : StrictMono m := fun j j' h ↦ hQ j j' h _ (hRQ _ (hm j)) _ (hRQ _ (hm j'))
    have hinj : Function.Injective (fun j ↦ x (m j)) := hx.comp hmono.injective
    -- a condensation point of the points `x (m j)`, `j ∈ B`
    have hZ : ¬ ((fun j ↦ x (m j)) '' B).Countable := fun h ↦
      hB (countable_of_injective_of_countable_image hinj.injOn h)
    obtain ⟨z, ⟨j₀, hj₀B, rfl⟩, hz⟩ := exists_mem_forall_nhds_uncountable hZ
    -- the indices of `A` above `j₀`
    have hA₁ : ¬ (A ∩ Ioi j₀).Countable := fun h ↦ hA
      ((h.union (OmegaOne.countable_Iic j₀)).mono fun i hi ↦
        (lt_or_ge j₀ i).elim (fun h ↦ Or.inl ⟨hi, h⟩) fun h ↦ Or.inr h)
    -- a closed set avoiding `z`
    let K : OmegaOne → Set X := fun i ↦ ⋃ a ∈ Q i, closure (V a)
    have hKc : ∀ i, IsClosed (K i) := fun i ↦
      (Q i).finite_toSet.isClosed_biUnion fun a _ ↦ isClosed_closure
    have hzK : ∀ i ∈ A ∩ Ioi j₀, x (m j₀) ∉ K i := by
      intro i hi hzi
      obtain ⟨a, ha, hza⟩ := mem_iUnion₂.1 hzi
      exact hsep _ _ (hQ j₀ i hi.2 _ (hRQ _ (hm j₀)) a ha) hza
    obtain ⟨W, hW⟩ := (𝓝 (x (m j₀))).exists_antitone_basis
    have hk : ∀ i ∈ A ∩ Ioi j₀, ∃ k, W k ⊆ (K i)ᶜ := fun i hi ↦ by
      obtain ⟨k, -, hk⟩ := hW.toHasBasis.mem_iff.1 ((hKc i).isOpen_compl.mem_nhds (hzK i hi))
      exact ⟨k, hk⟩
    obtain ⟨k, hkA⟩ : ∃ k, ¬ {i ∈ A ∩ Ioi j₀ | W k ⊆ (K i)ᶜ}.Countable := by
      by_contra h
      push Not at h
      refine hA₁ ((countable_iUnion h).mono fun i hi ↦ ?_)
      obtain ⟨k, hk⟩ := hk i hi
      exact mem_iUnion.2 ⟨k, hi, hk⟩
    -- the indices of `B` whose point lies in `W k`
    have hB₁ : ¬ {j ∈ B | x (m j) ∈ W k}.Countable := fun h ↦ by
      refine hz (W k) (hW.toHasBasis.mem_of_mem trivial) ((h.image fun j ↦ x (m j)).mono ?_)
      rintro y ⟨hyW, j, hjB, rfl⟩
      exact ⟨j, ⟨hjB, hyW⟩, rfl⟩
    obtain ⟨A', hA'A, B', hB'B, hA', hB', hAB⟩ := ih (fun j ↦ (R j).erase (m j))
      (fun j ↦ (Finset.erase_subset _ _).trans (hRQ j))
      (fun j ↦ by rw [Finset.card_erase_of_mem (hm j), hR j]; rfl) _ _ hkA hB₁
    refine ⟨A', fun i hi ↦ (hA'A hi).1.1, B', fun j hj ↦ (hB'B hj).1, hA', hB', ?_⟩
    intro i hi j hj a ha b hb
    by_cases hbm : b = m j
    · subst hbm
      intro hmem
      exact (hA'A hi).2 ((hB'B hj).2) (mem_iUnion₂.2 ⟨a, ha, hmem⟩)
    · exact hAB i hi j hj a ha b (Finset.mem_erase.2 ⟨hbm, hb⟩)

end Clear

/-- The poset: finite sets of indices `p` such that `x β ∉ V α` whenever `α < β` lie in `p`,
ordered by inclusion (larger sets are stronger). -/
abbrev Cond (x : OmegaOne → X) (V : OmegaOne → Set X) : Type :=
  {p : Finset OmegaOne // ∀ α ∈ p, ∀ β ∈ p, α < β → x β ∉ V α}

section Ccc

variable [FirstCountableTopology X] [HereditarilyLindelofSpace X]
  {x : OmegaOne → X} {V : OmegaOne → Set X}

/-- **The poset `Cond x V` has the countable chain condition.** -/
theorem Cond.ccc (hx : Function.Injective x) (hsep : ∀ β α, β < α → x β ∉ closure (V α)) :
    SetTheory.CCC (Cond x V) := by
  classical
  intro A hA
  by_contra hAc
  have hA' : ¬ (Subtype.val '' A).Countable := fun h ↦
    hAc (countable_of_injective_of_countable_image Subtype.val_injective.injOn h)
  obtain ⟨Δ, n, p, hpinj, hpA, hΔ, hcard, hblock⟩ := exists_delta_block_sequence _ hA'
  choose a haA hap using hpA
  obtain ⟨A₁, -, B₁, -, hA₁, hB₁, hAB⟩ := exists_clear_of_card hx hsep
    (Q := fun ξ ↦ p ξ \ Δ) hblock n (fun ξ ↦ p ξ \ Δ) (fun _ ↦ subset_rfl) hcard univ univ
    (not_countable (α := OmegaOne) |> fun h hc ↦ h (countable_univ_iff.1 hc))
    (not_countable (α := OmegaOne) |> fun h hc ↦ h (countable_univ_iff.1 hc))
  obtain ⟨i, hi⟩ : A₁.Nonempty :=
    ne_empty_iff_nonempty.1 fun h ↦ hA₁ (h ▸ countable_empty)
  obtain ⟨j, hj, hij⟩ : ∃ j ∈ B₁, i < j := by
    by_contra h
    push Not at h
    exact hB₁ ((OmegaOne.countable_Iic i).mono fun j hj ↦ h j hj)
  have hne : a i ≠ a j := fun h ↦
    hij.ne (hpinj ((hap i).symm.trans ((congrArg Subtype.val h).trans (hap j))))
  refine hA (a i) (haA i) (a j) (haA j) hne ⟨⟨p i ∪ p j, ?_⟩, ?_, ?_⟩
  · intro α hα β hβ hαβ
    have hi' := (a i).property
    have hj' := (a j).property
    rw [hap] at hi' hj'
    rcases Finset.mem_union.1 hα with hαi | hαj <;> rcases Finset.mem_union.1 hβ with hβi | hβj
    · exact hi' α hαi β hβi hαβ
    · by_cases hαΔ : α ∈ Δ
      · exact hj' α (hΔ j hαΔ) β hβj hαβ
      by_cases hβΔ : β ∈ Δ
      · exact hi' α hαi β (hΔ i hβΔ) hαβ
      exact fun hmem ↦ hAB i hi j hj α (Finset.mem_sdiff.2 ⟨hαi, hαΔ⟩) β
        (Finset.mem_sdiff.2 ⟨hβj, hβΔ⟩) (subset_closure hmem)
    · by_cases hαΔ : α ∈ Δ
      · exact hi' α (hΔ i hαΔ) β hβi hαβ
      by_cases hβΔ : β ∈ Δ
      · exact hj' α hαj β (hΔ j hβΔ) hαβ
      exact absurd hαβ (not_lt.2 (hblock i j hij β (Finset.mem_sdiff.2 ⟨hβi, hβΔ⟩) α
        (Finset.mem_sdiff.2 ⟨hαj, hαΔ⟩)).le)
    · exact hj' α hαj β hβj hαβ
  · change (a i).val ⊆ p i ∪ p j
    rw [hap]; exact Finset.subset_union_left
  · change (a j).val ⊆ p i ∪ p j
    rw [hap]; exact Finset.subset_union_right

end Ccc

/-- A non-separable space has a left-separated `ω₁`-sequence. -/
theorem exists_leftSeparated (hns : ¬ SeparableSpace X) :
    ∃ x : OmegaOne → X, ∀ α, x α ∉ closure (x '' Iio α) := by
  have hex : ∀ s : Set X, s.Countable → ∃ y, y ∉ closure s := fun s hs ↦ by
    by_contra h
    push Not at h
    exact hns ⟨⟨s, hs, dense_iff_closure_eq.2 (eq_univ_of_forall h)⟩⟩
  obtain ⟨y₀, -⟩ := hex ∅ countable_empty
  choose G hG using fun s : Set X ↦ show ∃ y, s.Countable → y ∉ closure s by
    by_cases hs : s.Countable
    · obtain ⟨y, hy⟩ := hex s hs
      exact ⟨y, fun _ ↦ hy⟩
    · exact ⟨y₀, fun h ↦ absurd h hs⟩
  let x : OmegaOne → X := WellFounded.fix (wellFounded_lt (α := OmegaOne))
    fun α rec ↦ G (range fun β : Iio α ↦ rec β β.property)
  have hx : ∀ α, x α = G (x '' Iio α) := fun α ↦ by
    rw [show x α = G (range fun β : Iio α ↦ x β) from WellFounded.fix_eq _ _ _]
    congr 1
    ext y
    simp
  refine ⟨x, fun α ↦ ?_⟩
  rw [hx α]
  exact hG _ ((OmegaOne.countable_Iio α).image x)

section Main

variable [RegularSpace X] [FirstCountableTopology X] [HereditarilyLindelofSpace X]

/-- **Szentmiklóssy.** Under `MA(ℵ₁)` a regular, hereditarily Lindelöf, first-countable space is
separable. -/
theorem separableSpace_of_martinsAxiom (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    SeparableSpace X := by
  by_contra hns
  obtain ⟨x, hx⟩ := exists_leftSeparated hns
  -- open sets `V α ∋ x α` whose closures miss the earlier points
  have hV : ∀ α, ∃ V : Set X, IsOpen V ∧ x α ∈ V ∧ closure V ⊆ (closure (x '' Iio α))ᶜ := fun α ↦ by
    obtain ⟨N, ⟨hN, hNc⟩, hNsub⟩ := (closed_nhds_basis (x α)).mem_iff.1
      (isClosed_closure.isOpen_compl.mem_nhds (hx α))
    exact ⟨interior N, isOpen_interior, mem_interior_iff_mem_nhds.2 hN,
      (closure_minimal interior_subset hNc).trans hNsub⟩
  choose V hVo hxV hclV using hV
  have hsep : ∀ β α, β < α → x β ∉ closure (V α) := fun β α h hmem ↦
    hclV α hmem (subset_closure ⟨β, h, rfl⟩)
  have hinj : Function.Injective x := fun β α h ↦ by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact hsep β α hlt (h ▸ subset_closure (hxV α))
    · exact hsep α β hlt (h ▸ subset_closure (hxV β))
  have hccc := Cond.ccc hinj hsep
  have : Nonempty (Cond x V) := ⟨⟨∅, by simp⟩⟩
  obtain ⟨F, hF, hcent⟩ := SetTheory.exists_uncountable_centred_of_martinsAxiom hMA hccc
    fun α ↦ (⟨{α}, by simp⟩ : Cond x V)
  have hdisc : ∀ α ∈ F, ∀ β ∈ F, α < β → x β ∉ V α := by
    intro α hα β hβ hαβ
    obtain ⟨r, hr⟩ := hcent {α, β} (by simp [hα, hβ, Set.insert_subset_iff])
    have hαr : α ∈ r.val := hr α (by simp) (by simp)
    have hβr : β ∈ r.val := hr β (by simp) (by simp)
    exact r.property α hαr β hβr hαβ
  have hZ : ¬ (x '' F).Countable := fun h ↦
    hF (countable_of_injective_of_countable_image hinj.injOn h)
  obtain ⟨z, ⟨α, hαF, rfl⟩, hz⟩ := exists_mem_forall_nhds_uncountable hZ
  refine hz (V α) ?_ ((countable_singleton (x α)).mono ?_)
  · exact (hVo α).mem_nhds (hxV α)
  · rintro _ ⟨hmem, β, hβF, rfl⟩
    rcases lt_trichotomy β α with h | h | h
    · exact absurd (subset_closure hmem) (hsep β α h)
    · rw [h]; rfl
    · exact absurd hmem (hdisc α hαF β hβF h)


end Main

/-- A space with a point-countable base is first countable: the base members containing a point
form a countable neighbourhood base. -/
theorem firstCountableTopology_of_pointCountable_base {B : Set (Set X)}
    (hB : IsTopologicalBasis B) (hpc : ∀ x : X, {U ∈ B | x ∈ U}.Countable) :
    FirstCountableTopology X :=
  ⟨fun x ↦ Filter.HasCountableBasis.isCountablyGenerated ⟨hB.nhds_hasBasis (a := x), hpc x⟩⟩

/-- **Szentmiklóssy, point-countable-base form.** Under `MA(ℵ₁)` every regular, hereditarily
Lindelöf space with a point-countable base is separable. -/
theorem separableSpace_of_pointCountable_base [RegularSpace X] [HereditarilyLindelofSpace X]
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) {B : Set (Set X)}
    (hB : IsTopologicalBasis B) (hpc : ∀ x : X, {U ∈ B | x ∈ U}.Countable) :
    SeparableSpace X :=
  have := firstCountableTopology_of_pointCountable_base hB hpc
  separableSpace_of_martinsAxiom hMA

end TopologyByExample.Szentmiklossy

end
end _Consolidated_002
