/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Nyikos–Soukup–Veličković `T₅*` `γℕ` compactum and `OCA` refutation

This file formalizes the combinatorial axioms, the hereditarily normal `γℕ` compactification, and
the Open Coloring Axiom (`OCA`) obstructions from Nyikos–Soukup–Veličković (1995):

1. **Combinatorial set-theoretic axioms**:
   * `OrdinalCombinatorics.IsIncreasingOmega1Tower`: strictly `⊆*`-increasing `ω₁`-tower of infinite
     subsets of `ℕ`.
   * `OrdinalCombinatorics.nsvPoset` and `OrdinalCombinatorics.ExistsNSVTower`: the NSV (1995,
     p. 15) forcing posets `P(A, C)` over clubs `C ⊆ ω₁` and the existence of a tower for which
     every `P(A, C)` has the countable chain condition.
   * `SetTheory.OCA`: Todorčević's Open Coloring Axiom for separable metric spaces.
2. **The NSV `T₅*` `γℕ` space and its one-point compactification**:
   * `GammaNSpace.GammaN A`: the locally compact Hausdorff space `ℕ ⊕ ω₁` associated to an
     increasing `ω₁`-tower `A`.
   * **NSV Lemma 2.1** (`GammaNSpace.completelyNormalSpace_gammaN_of_maAlephOne_ccc`): under
     `MA(ℵ₁)`, if `P(A, C)` is ccc for every club `C ⊆ ω₁`, then `GammaN A` is completely normal.
   * `NsvGammaNCompact.Space hMA hNSV`: the Alexandroff one-point compactification
     `OnePoint (GammaN A)` under `MA(ℵ₁) ∧ ExistsNSVTower`, together with its full compactum
     profile (`CompactSpace`, `T2Space`, `CardinalityAtMostContinuum`, `WeightAtMostContinuum`,
     `SeparableSpace`, `ScatteredSpace`, `ZeroDimensionalSpace`, `CompletelyNormalSpace`,
     `RadialSpace`, `¬CountablyTightSpace`, `¬HereditarilySeparableSpace`,
     `¬HereditarilyParacompactSpace`).
3. **Consequences of `OCA`**:
   * **NSV Theorem 1.1** (`CompactHausdorff.oca_not_completelyNormal_gammaN`): under `OCA`, no
     `γℕ`-space `GammaN A` is completely normal.
   * `CompactHausdorff.oca_and_maAlephOne_implies_not_existsNSVTower`: `OCA` and `MA(ℵ₁)` together
     refute `ExistsNSVTower`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open scoped TopologyByExample OnePoint

/-! ## Section 1: Purely combinatorial NSV tower axiom -/

namespace TopologyByExample.OrdinalCombinatorics

/-- An increasing `ω₁`-tower of infinite subsets of `ℕ`: each `A α` is infinite, and for `α < β`,
`A α \ A β` is finite while `A β \ A α` is infinite. -/
def IsIncreasingOmega1Tower (A : _root_.TopologyByExample.OmegaOne → Set ℕ) : Prop :=
  (∀ α, (A α).Infinite) ∧
  (∀ α β, α < β → (A α \ A β).Finite ∧ (A β \ A α).Infinite)

/-- The basic natural-number piece `u_A(ξ, α, k) = (A α \ A ξ) \ {0, ..., k - 1}` of an increasing
`ω₁`-tower `A` (Nyikos–Soukup–Veličković 1995, p. 15). -/
def nsvBasicSet (A : _root_.TopologyByExample.OmegaOne → Set ℕ)
    (ξ α : _root_.TopologyByExample.OmegaOne) (k : ℕ) : Set ℕ :=
  (A α \ A ξ) \ (Finset.range k : Set ℕ)

/-- The index set `S(C)` of triples `(ξ, α, k)` with `ξ < α` and `(ξ, α] ∩ C = ∅`
(Nyikos–Soukup–Veličković 1995, p. 15). -/
def nsvTriples (C : Set _root_.TopologyByExample.OmegaOne) : Type :=
  {t : _root_.TopologyByExample.OmegaOne × _root_.TopologyByExample.OmegaOne × ℕ //
    t.1 < t.2.1 ∧ ∀ β ∈ C, ¬(t.1 < β ∧ β ≤ t.2.1)}

/-- The NSV forcing poset `P(A, C)` of pairs `(F₀, F₁)` of finite subsets of `S(C)` whose
`nsvBasicSet` unions are disjoint (Nyikos–Soukup–Veličković 1995, p. 15). -/
def nsvPoset (A : _root_.TopologyByExample.OmegaOne → Set ℕ)
    (C : Set _root_.TopologyByExample.OmegaOne) : Type :=
  {p : Finset (nsvTriples C) × Finset (nsvTriples C) //
    ∀ t₀ ∈ p.1, ∀ t₁ ∈ p.2,
      Disjoint (nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2)
        (nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2)}

instance instPreorderNsvPoset (A : _root_.TopologyByExample.OmegaOne → Set ℕ)
    (C : Set _root_.TopologyByExample.OmegaOne) : Preorder (nsvPoset A C) where
  le p q := p.val.1 ⊆ q.val.1 ∧ p.val.2 ⊆ q.val.2
  le_refl _ := ⟨subset_rfl, subset_rfl⟩
  le_trans _ _ _ h₁ h₂ := ⟨h₁.1.trans h₂.1, h₁.2.trans h₂.2⟩

instance instNonemptyNsvPoset (A : _root_.TopologyByExample.OmegaOne → Set ℕ)
    (C : Set _root_.TopologyByExample.OmegaOne) : Nonempty (nsvPoset A C) :=
  ⟨⟨(∅, ∅), fun _ ht₀ ↦ by simp only [Finset.notMem_empty] at ht₀⟩⟩

/-- Existence of an increasing `ω₁`-tower `A` on `ℕ` such that the NSV poset `P(A, C)` has the
countable chain condition for every club `C ⊆ ω₁`. -/
def ExistsNSVTower : Prop :=
  ∃ A : _root_.TopologyByExample.OmegaOne → Set ℕ,
    IsIncreasingOmega1Tower A ∧
    ∀ C : Set _root_.TopologyByExample.OmegaOne, IsClub C →
      SetTheory.CCC (nsvPoset A C)

end TopologyByExample.OrdinalCombinatorics

/-! ## Section 2: Todorčević's Open Coloring Axiom (`OCA`) -/

namespace TopologyByExample.SetTheory

/-- **Todorčević's Open Coloring Axiom (`OCA`)**: for every separable metric space `X` and every
symmetric open subset `K₀ ⊆ X × X`, either `X` has an uncountable `K₀`-homogeneous subset, or `X`
is a countable union of subsets containing no distinct pair from `K₀`. -/
def OCA : Prop :=
  ∀ (X : Type) [MetricSpace X] [SeparableSpace X] (K₀ : Set (X × X)),
    IsOpen K₀ → (∀ x y, (x, y) ∈ K₀ → (y, x) ∈ K₀) →
    (∃ H : Set X, ¬H.Countable ∧ ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ K₀) ∨
    (∃ C : ℕ → Set X, (⋃ n, C n) = Set.univ ∧
      ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, x ≠ y → (x, y) ∉ K₀)

end TopologyByExample.SetTheory

/-! ## Section 3: The `γℕ`-space `GammaN A` and NSV Lemma 2.1 -/

namespace TopologyByExample

namespace GammaNSpace

open OrdinalCombinatorics

/-- The locally compact `γℕ`-space `γ(A)` on `ℕ ⊕ OmegaOne` built from an increasing `ω₁`-tower
`A`. -/
def GammaN (_A : OmegaOne → Set ℕ) : Type := ℕ ⊕ OmegaOne

variable {A : OmegaOne → Set ℕ}

/-- Natural number point of `GammaN A`. -/
@[match_pattern] def nat (n : ℕ) : GammaN A := Sum.inl n

/-- Ordinal remainder point of `GammaN A`. -/
@[match_pattern] def idx (α : OmegaOne) : GammaN A := Sum.inr α

/-- Recursor for `GammaN A`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : GammaN A → Sort*} (nat : ∀ n, C (nat n))
    (idx : ∀ α, C (idx α)) : ∀ x : GammaN A, C x
  | Sum.inl n => nat n
  | Sum.inr α => idx α

theorem nat_injective : Injective (nat : ℕ → GammaN A) := Sum.inl_injective
theorem idx_injective : Injective (idx : OmegaOne → GammaN A) := Sum.inr_injective
@[simp] theorem nat_inj {m n : ℕ} : (nat m : GammaN A) = nat n ↔ m = n := nat_injective.eq_iff
@[simp] theorem idx_inj {α β : OmegaOne} : (idx α : GammaN A) = idx β ↔ α = β :=
  idx_injective.eq_iff
@[simp] theorem nat_ne_idx (n : ℕ) (α : OmegaOne) : (nat n : GammaN A) ≠ idx α := nofun
@[simp] theorem idx_ne_nat (n : ℕ) (α : OmegaOne) : (idx α : GammaN A) ≠ nat n := nofun

/-- Lower tower map on `WithBot OmegaOne`, sending `⊥` to `∅`. -/
def lowA (A : OmegaOne → Set ℕ) : WithBot OmegaOne → Set ℕ
  | ⊥ => ∅
  | (γ : OmegaOne) => A γ

@[simp] theorem lowA_bot : lowA A ⊥ = ∅ := rfl
@[simp] theorem lowA_coe (γ : OmegaOne) : lowA A γ = A γ := rfl

theorem tower_almostSubset_le (hA : IsIncreasingOmega1Tower A) {α β : OmegaOne} (h : α ≤ β) :
    (A α \ A β).Finite := by
  rcases eq_or_lt_of_le h with rfl | hlt
  · simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
  · exact (hA.2 α β hlt).1

theorem lowA_almostSubset (hA : IsIncreasingOmega1Tower A) {g g' : WithBot OmegaOne} (h : g ≤ g') :
    (lowA A g \ lowA A g').Finite := by
  induction g with
  | bot => simp only [lowA_bot, empty_sdiff, finite_empty]
  | coe γ =>
    induction g' with
    | bot => exact absurd h (by simp only [le_bot_iff, WithBot.coe_ne_bot, not_false_eq_true])
    | coe δ => exact tower_almostSubset_le hA (WithBot.coe_le_coe.1 h)

/-- Basic clopen compact neighbourhood `B(g, α, F)` in `GammaN A`. -/
def basic (A : OmegaOne → Set ℕ) (g : WithBot OmegaOne) (α : OmegaOne) (F : Finset ℕ) :
    Set (GammaN A) :=
  idx '' {β : OmegaOne | g < β ∧ β ≤ α} ∪ nat '' ((A α \ lowA A g) \ F)

@[simp] theorem idx_mem_basic {g : WithBot OmegaOne} {α β : OmegaOne} {F : Finset ℕ} :
    idx β ∈ basic A g α F ↔ g < β ∧ β ≤ α := by
  simp only [basic, mem_union, mem_image, mem_ofPred_eq, idx_inj, exists_eq_right, Set.mem_sdiff,
      SetLike.mem_coe, nat_ne_idx, and_false, exists_const, or_false]

@[simp] theorem nat_mem_basic {g : WithBot OmegaOne} {α : OmegaOne} {F : Finset ℕ} {n : ℕ} :
    nat n ∈ basic A g α F ↔ n ∈ A α ∧ n ∉ lowA A g ∧ n ∉ F := by
  simp only [basic, mem_union, mem_image, mem_ofPred_eq, idx_ne_nat, and_false, exists_const,
      Set.mem_sdiff, SetLike.mem_coe, and_assoc, nat_inj, ↓existsAndEq, and_true, false_or]

theorem basic_anti {g : WithBot OmegaOne} {α : OmegaOne} {F F' : Finset ℕ} (h : F ⊆ F') :
    basic A g α F' ⊆ basic A g α F := by
  intro x hx
  cases x with
  | nat n =>
    simp only [nat_mem_basic] at hx ⊢
    exact ⟨hx.1, hx.2.1, fun hn ↦ hx.2.2 (h hn)⟩
  | idx β => simpa only [idx_mem_basic] using hx

theorem exists_basic_subset (hA : IsIncreasingOmega1Tower A) {g g' : WithBot OmegaOne}
    {α β : OmegaOne} (hg : g ≤ g') (hβα : β ≤ α) (F : Finset ℕ) :
    ∃ F' : Finset ℕ, F ⊆ F' ∧ basic A g' β F' ⊆ basic A g α F := by
  classical
  have hfin : ((A β \ A α) ∪ (lowA A g \ lowA A g')).Finite :=
    (tower_almostSubset_le hA hβα).union (lowA_almostSubset hA hg)
  refine ⟨F ∪ hfin.toFinset, Finset.subset_union_left, fun x hx ↦ ?_⟩
  cases x with
  | nat n =>
    simp only [nat_mem_basic, Finset.mem_union, Set.Finite.mem_toFinset, mem_union, Set.mem_sdiff,
      not_or, not_and, not_not] at hx ⊢
    obtain ⟨hβ, hg', hF, h1, h2⟩ := hx
    exact ⟨h1 hβ, fun h ↦ hg' (h2 h), hF⟩
  | idx γ =>
    simp only [idx_mem_basic] at hx ⊢
    exact ⟨hg.trans_lt hx.1, hx.2.trans hβα⟩

/-- Neighbourhood filters defining the topology on `GammaN A`. -/
def nhdsFilter (A : OmegaOne → Set ℕ) : GammaN A → Filter (GammaN A)
  | Sum.inl n => pure (nat n)
  | Sum.inr α => ⨅ (p : WithBot OmegaOne × Finset ℕ) (_ : p.1 < α), 𝓟 (basic A p.1 α p.2)

theorem hasBasis_nhdsFilter_idx (hA : IsIncreasingOmega1Tower A) (α : OmegaOne) :
    (nhdsFilter A (idx α)).HasBasis (fun p : WithBot OmegaOne × Finset ℕ ↦ p.1 < α)
      fun p ↦ basic A p.1 α p.2 := by
  classical
  refine hasBasis_biInf_principal' (fun p hp q hq ↦ ?_) ⟨(⊥, ∅), WithBot.bot_lt_coe α⟩
  obtain ⟨F₁, -, h₁⟩ := exists_basic_subset hA (le_max_left p.1 q.1) le_rfl p.2 (α := α)
  obtain ⟨F₂, -, h₂⟩ := exists_basic_subset hA (le_max_right p.1 q.1) le_rfl q.2 (α := α)
  exact ⟨(max p.1 q.1, F₁ ∪ F₂), max_lt hp hq,
    (basic_anti Finset.subset_union_left).trans h₁, (basic_anti Finset.subset_union_right).trans h₂⟩

theorem basic_mem_nhdsFilter (hA : IsIncreasingOmega1Tower A) {g : WithBot OmegaOne}
    {α : OmegaOne} {F : Finset ℕ} {x : GammaN A} (hx : x ∈ basic A g α F) :
    basic A g α F ∈ nhdsFilter A x := by
  rcases x with n | β
  · exact mem_pure.2 hx
  · change idx β ∈ basic A g α F at hx
    rw [idx_mem_basic] at hx
    obtain ⟨F', -, hF'⟩ := exists_basic_subset hA le_rfl hx.2 F (g := g)
    exact mem_of_superset ((hasBasis_nhdsFilter_idx hA β).mem_of_mem (i := (g, F')) hx.1) hF'

/-- The topology on `GammaN A` (meaningful when `IsIncreasingOmega1Tower A`). -/
instance instTopologicalSpace (A : OmegaOne → Set ℕ) : TopologicalSpace (GammaN A) :=
  .mkOfNhds (nhdsFilter A)

theorem nhds_eq_nhdsFilter (hA : IsIncreasingOmega1Tower A) (x : GammaN A) :
    𝓝 x = nhdsFilter A x := by
  refine TopologicalSpace.nhds_mkOfNhds _ _ (fun x ↦ ?_) fun x s hs ↦ ?_
  · rcases x with n | α
    · exact le_rfl
    · exact pure_le_iff.2 fun s hs ↦ by
        obtain ⟨p, hp, hps⟩ := (hasBasis_nhdsFilter_idx hA α).mem_iff.1 hs
        exact hps (idx_mem_basic.2 ⟨hp, le_rfl⟩)
  · rcases x with n | α
    · exact eventually_pure.2 hs
    · obtain ⟨p, hp, hps⟩ := (hasBasis_nhdsFilter_idx hA α).mem_iff.1 hs
      filter_upwards [(hasBasis_nhdsFilter_idx hA α).mem_of_mem hp] with y hy
      exact mem_of_superset (basic_mem_nhdsFilter hA hy) hps

theorem hasBasis_nhds_idx (hA : IsIncreasingOmega1Tower A) (α : OmegaOne) :
    (𝓝 (idx α : GammaN A)).HasBasis (fun p : WithBot OmegaOne × Finset ℕ ↦ p.1 < α)
      fun p ↦ basic A p.1 α p.2 := by
  rw [nhds_eq_nhdsFilter hA]; exact hasBasis_nhdsFilter_idx hA α

theorem isOpen_singleton_nat (hA : IsIncreasingOmega1Tower A) (n : ℕ) :
    IsOpen ({nat n} : Set (GammaN A)) :=
  isOpen_iff_mem_nhds.2 fun x hx ↦ by
    rw [mem_singleton_iff.1 hx, nhds_eq_nhdsFilter hA]; exact mem_pure.2 rfl

theorem isOpen_image_nat (hA : IsIncreasingOmega1Tower A) (S : Set ℕ) :
    IsOpen (nat '' S : Set (GammaN A)) := by
  have hEq : (nat '' S : Set (GammaN A)) = ⋃ n ∈ S, {nat n} := by
    ext x; simp only [mem_image, eq_comm, mem_iUnion, mem_singleton_iff, exists_prop]
  rw [hEq]
  exact isOpen_biUnion fun n _ ↦ isOpen_singleton_nat hA n

theorem isOpen_basic (hA : IsIncreasingOmega1Tower A) (g : WithBot OmegaOne) (α : OmegaOne)
    (F : Finset ℕ) : IsOpen (basic A g α F) :=
  isOpen_iff_mem_nhds.2 fun _ hx ↦ by
    rw [nhds_eq_nhdsFilter hA]; exact basic_mem_nhdsFilter hA hx

/-- `GammaN A` is Hausdorff for any increasing `ω₁`-tower `A`. -/
theorem t2Space (hA : IsIncreasingOmega1Tower A) : T2Space (GammaN A) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hnat : ∀ (n : ℕ) (α : OmegaOne), ∃ u v : Set (GammaN A), IsOpen u ∧ IsOpen v ∧
      nat n ∈ u ∧ idx α ∈ v ∧ Disjoint u v := fun n α ↦
    ⟨{nat n}, basic A ⊥ α {n}, isOpen_singleton_nat hA n, isOpen_basic hA ⊥ α {n}, rfl,
      idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩, by simp⟩
  have hidx : ∀ {α β : OmegaOne}, α < β → ∃ u v : Set (GammaN A), IsOpen u ∧ IsOpen v ∧
      idx α ∈ u ∧ idx β ∈ v ∧ Disjoint u v := fun {α β} hlt ↦ by
    refine ⟨basic A ⊥ α ∅, basic A α β ∅, isOpen_basic hA _ _ _, isOpen_basic hA _ _ _,
      idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩,
      idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hlt, le_rfl⟩, disjoint_left.2 ?_⟩
    rintro (n | γ) hx hx'
    · change nat n ∈ basic A ⊥ α ∅ at hx
      change nat n ∈ basic A α β ∅ at hx'
      simp only [nat_mem_basic, lowA_coe] at hx hx'
      exact hx'.2.1 hx.1
    · change idx γ ∈ basic A ⊥ α ∅ at hx
      change idx γ ∈ basic A α β ∅ at hx'
      simp only [idx_mem_basic, WithBot.coe_lt_coe] at hx hx'
      exact (hx'.1.trans_le hx.2).false
  rcases x with m | α <;> rcases y with n | β
  · exact ⟨{nat m}, {nat n}, isOpen_singleton_nat hA m, isOpen_singleton_nat hA n, rfl, rfl,
      disjoint_singleton.2 hxy⟩
  · exact hnat m β
  · obtain ⟨u, v, hu, hv, h1, h2, hd⟩ := hnat n α
    exact ⟨v, u, hv, hu, h2, h1, hd.symm⟩
  · rcases lt_or_gt_of_ne (fun h ↦ hxy (congrArg idx h)) with hlt | hgt
    · exact hidx hlt
    · obtain ⟨u, v, hu, hv, h1, h2, hd⟩ := hidx hgt
      exact ⟨v, u, hv, hu, h2, h1, hd.symm⟩

/-- `GammaN A` is first countable at every point. -/
theorem firstCountableTopology (hA : IsIncreasingOmega1Tower A) :
    FirstCountableTopology (GammaN A) := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | nat n => rw [nhds_eq_nhdsFilter hA]; exact Filter.isCountablyGenerated_pure _
  | idx α =>
    have hcnt : ({p : WithBot OmegaOne × Finset ℕ | p.1 < α}).Countable := by
      have hsub : {p : WithBot OmegaOne × Finset ℕ | p.1 < α} ⊆
          (insert (⊥ : WithBot OmegaOne) (((↑) : OmegaOne → WithBot OmegaOne) '' Iio α)) ×ˢ
            (Set.univ : Set (Finset ℕ)) := by
        rintro ⟨g, F⟩ hg
        refine ⟨?_, mem_univ F⟩
        induction g with
        | bot => exact mem_insert _ _
        | coe γ => exact mem_insert_of_mem _ ⟨γ, mem_Iio.2 (WithBot.coe_lt_coe.1 hg), rfl⟩
      exact (((OmegaOne.countable_Iio α).image _).insert _ |>.prod countable_univ).mono hsub
    exact (Filter.HasCountableBasis.mk (hasBasis_nhds_idx hA α) hcnt).isCountablyGenerated

/-- Downward basic set `downSet A α = basic A ⊥ α ∅`. -/
def downSet (A : OmegaOne → Set ℕ) (α : OmegaOne) : Set (GammaN A) := basic A ⊥ α ∅

theorem isOpen_downSet (hA : IsIncreasingOmega1Tower A) (α : OmegaOne) :
    IsOpen (downSet A α) := isOpen_basic hA ⊥ α ∅

/-- Every `downSet A α` is compact. -/
theorem isCompact_downSet (hA : IsIncreasingOmega1Tower A) (α : OmegaOne) :
    IsCompact (downSet A α) := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    have hαmem : idx α ∈ ⋃ i, U i := hcov (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩)
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hαmem
    obtain ⟨⟨g, F⟩, hgα, hsub⟩ := (hasBasis_nhds_idx hA α).mem_iff.1 ((hUo i₀).mem_nhds hi₀)
    have hfin : IsCompact (nat '' ((F : Set ℕ) ∩ A α) : Set (GammaN A)) :=
      ((F.finite_toSet.inter_of_left _).image nat).isCompact
    have hrest : ∃ L ⊆ downSet A α, IsCompact L ∧ downSet A α ⊆ basic A g α F ∪ L := by
      induction g with
      | bot =>
        refine ⟨nat '' ((F : Set ℕ) ∩ A α), ?_, hfin, ?_⟩
        · rintro _ ⟨n, ⟨_, hnC⟩, rfl⟩; exact nat_mem_basic.2 ⟨hnC, by simp, by simp⟩
        · rintro (n | β) hx
          · change nat n ∈ downSet A α at hx
            have hnC : n ∈ A α := (nat_mem_basic.1 hx).1
            by_cases hnF : n ∈ F
            · exact Or.inr ⟨n, ⟨hnF, hnC⟩, rfl⟩
            · exact Or.inl (nat_mem_basic.2 ⟨hnC, by simp, hnF⟩)
          · change idx β ∈ downSet A α at hx
            exact Or.inl (idx_mem_basic.2 ⟨WithBot.bot_lt_coe β, (idx_mem_basic.1 hx).2⟩)
      | coe γ =>
        have hγα : γ < α := WithBot.coe_lt_coe.1 hgα
        refine ⟨(downSet A γ \ nat '' (A α)ᶜ) ∪ nat '' ((F : Set ℕ) ∩ A α),
          union_subset ?_ ?_, ((ih γ hγα).diff (isOpen_image_nat hA _)).union hfin, ?_⟩
        · rintro (n | β) ⟨hxγ, hxnot⟩
          · change nat n ∈ downSet A α
            refine nat_mem_basic.2 ⟨?_, by simp, by simp⟩
            by_contra hnC
            exact hxnot ⟨n, hnC, rfl⟩
          · change idx β ∈ downSet A γ at hxγ
            exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe β, (idx_mem_basic.1 hxγ).2.trans hγα.le⟩
        · rintro _ ⟨n, ⟨_, hnC⟩, rfl⟩; exact nat_mem_basic.2 ⟨hnC, by simp, by simp⟩
        · rintro (n | β) hx
          · change nat n ∈ downSet A α at hx
            have hnC : n ∈ A α := (nat_mem_basic.1 hx).1
            by_cases hnγ : n ∈ A γ
            · refine Or.inr (Or.inl ⟨nat_mem_basic.2 ⟨hnγ, by simp, by simp⟩, ?_⟩)
              rintro ⟨m, hm, hEq⟩
              exact hm ((Sum.inl.inj hEq) ▸ hnC)
            · by_cases hnF : n ∈ F
              · exact Or.inr (Or.inr ⟨n, ⟨hnF, hnC⟩, rfl⟩)
              · exact Or.inl (nat_mem_basic.2 ⟨hnC, hnγ, hnF⟩)
          · change idx β ∈ downSet A α at hx
            have hβα : β ≤ α := (idx_mem_basic.1 hx).2
            by_cases hβγ : β ≤ γ
            · refine Or.inr (Or.inl ⟨idx_mem_basic.2 ⟨WithBot.bot_lt_coe β, hβγ⟩, ?_⟩)
              rintro ⟨_, _, hEq⟩; exact Sum.inl_ne_inr hEq
            · exact Or.inl (idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (lt_of_not_ge hβγ), hβα⟩)
    obtain ⟨L, hLsub, hLk, hLcov⟩ := hrest
    obtain ⟨t, ht⟩ := hLk.elim_finite_subcover U hUo (hLsub.trans hcov)
    classical
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rcases hLcov hx with hxB | hxL
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hsub hxB⟩
    · obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.1 (ht hxL)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hit, hxi⟩

/-- Every basic set `basic A g α F` is compact. -/
theorem isCompact_basic (hA : IsIncreasingOmega1Tower A) (g : WithBot OmegaOne) (α : OmegaOne)
    (F : Finset ℕ) : IsCompact (basic A g α F) := by
  let gSet : Set (GammaN A) := match g with | ⊥ => ∅ | (γ : OmegaOne) => downSet A γ
  have hsub : basic A g α F = (downSet A α \ gSet) \ nat '' (F : Set ℕ) := by
    ext x
    cases x with
    | nat n =>
      cases g with
      | bot => simp only [basic, WithBot.bot_lt_coe, true_and, lowA_bot, sdiff_empty, mem_union,
          mem_image, mem_ofPred_eq, idx_ne_nat, and_false, exists_const, Set.mem_sdiff,
          SetLike.mem_coe, nat_inj, exists_eq_right, false_or, downSet, Finset.coe_empty, gSet]
      | coe γ => simp only [basic, WithBot.coe_lt_coe, lowA_coe, mem_union, mem_image,
          mem_ofPred_eq, idx_ne_nat, and_false, exists_const, Set.mem_sdiff, SetLike.mem_coe,
          and_assoc, nat_inj, ↓existsAndEq, and_true, false_or, downSet, WithBot.bot_lt_coe,
          true_and, lowA_bot, sdiff_empty, Finset.coe_empty, exists_eq_right, gSet]
    | idx β =>
      cases g with
      | bot => simp only [basic, WithBot.bot_lt_coe, true_and, lowA_bot, sdiff_empty, mem_union,
          mem_image, mem_ofPred_eq, idx_inj, exists_eq_right, Set.mem_sdiff, SetLike.mem_coe,
          nat_ne_idx, and_false, exists_const, or_false, downSet, Finset.coe_empty,
          not_false_eq_true, and_true, gSet]
      | coe γ =>
        simp only [gSet, idx_mem_basic, Set.mem_sdiff, downSet, WithBot.bot_lt_coe, true_and,
          mem_image, nat_ne_idx, and_false, exists_false, not_false_eq_true, and_true,
          WithBot.coe_lt_coe]
        exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h2, not_le.2 h1⟩, fun ⟨h2, h1⟩ ↦ ⟨lt_of_not_ge h1, h2⟩⟩
  rw [hsub]
  have hopen1 : IsOpen gSet := by
    cases g with
    | bot => exact isOpen_empty
    | coe γ => exact isOpen_downSet hA γ
  exact ((isCompact_downSet hA α).diff hopen1).diff (isOpen_image_nat hA F)

/-- Every basic set `basic A g α F` is clopen. -/
theorem isClosed_basic (hA : IsIncreasingOmega1Tower A) (g : WithBot OmegaOne) (α : OmegaOne)
    (F : Finset ℕ) : IsClosed (basic A g α F) := by
  have : T2Space (GammaN A) := t2Space hA
  exact (isCompact_basic hA g α F).isClosed

/-- `GammaN A` is locally compact. -/
theorem locallyCompactSpace (hA : IsIncreasingOmega1Tower A) : LocallyCompactSpace (GammaN A) := by
  have : T2Space (GammaN A) := t2Space hA
  have : WeaklyLocallyCompactSpace (GammaN A) := ⟨fun x ↦ by
    cases x with
    | nat n =>
      exact ⟨{nat n}, isCompact_singleton, (isOpen_singleton_nat hA n).mem_nhds rfl⟩
    | idx α =>
      exact ⟨downSet A α, isCompact_downSet hA α,
        (isOpen_downSet hA α).mem_nhds (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩)⟩⟩
  infer_instance

/-- Every compact subset of `GammaN A` is contained in `downSet A α ∪ nat '' F` for some `α` and
finite `F ⊆ ℕ`. -/
theorem exists_compact_bound (hA : IsIncreasingOmega1Tower A) {K : Set (GammaN A)}
    (hK : IsCompact K) :
    ∃ (α : OmegaOne) (F : Finset ℕ), K ⊆ downSet A α ∪ nat '' (F : Set ℕ) := by
  classical
  let U : GammaN A → Set (GammaN A)
    | Sum.inl n => {nat n}
    | Sum.inr α => downSet A α
  have hUo : ∀ x, IsOpen (U x) := by
    intro x; cases x with
    | nat n => exact isOpen_singleton_nat hA n
    | idx α => exact isOpen_downSet hA α
  have hcov : K ⊆ ⋃ x, U x := fun x _ ↦ mem_iUnion.2 ⟨x, by
    cases x with
    | nat n => rfl
    | idx α => exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, le_rfl⟩⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  let α : OmegaOne := t.sup fun x ↦ match x with | Sum.inl _ => ⊥ | Sum.inr β => β
  let extra : GammaN A → Set ℕ
    | Sum.inl n => {n}
    | Sum.inr β => A β \ A α
  have hfin_nat : (⋃ x ∈ t, extra x).Finite := by
    refine t.finite_toSet.biUnion fun x hx ↦ ?_
    cases x with
    | nat n => exact finite_singleton n
    | idx β => exact tower_almostSubset_le hA (Finset.le_sup (f := fun x : GammaN A ↦
        match x with | Sum.inl _ => (⊥ : OmegaOne) | Sum.inr β => β) hx)
  refine ⟨α, hfin_nat.toFinset, fun x hx ↦ ?_⟩
  obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.1 (ht hx)
  cases y with
  | nat n =>
    have hxn : x = nat n := hxy
    subst hxn
    refine Or.inr ⟨n, hfin_nat.mem_toFinset.2 (mem_iUnion₂.2 ⟨nat n, hyt, rfl⟩), rfl⟩
  | idx β =>
    have hβα : β ≤ α := Finset.le_sup (f := fun x : GammaN A ↦
      match x with | Sum.inl _ => (⊥ : OmegaOne) | Sum.inr β => β) hyt
    cases x with
    | nat m =>
      have hmβ : m ∈ A β := (nat_mem_basic.1 hxy).1
      by_cases hmα : m ∈ A α
      · exact Or.inl (nat_mem_basic.2 ⟨hmα, by simp, by simp⟩)
      · exact Or.inr ⟨m, hfin_nat.mem_toFinset.2 (mem_iUnion₂.2 ⟨idx β, hyt, hmβ, hmα⟩), rfl⟩
    | idx γ =>
      exact Or.inl (idx_mem_basic.2 ⟨WithBot.bot_lt_coe γ, (idx_mem_basic.1 hxy).2.trans hβα⟩)

/-- `GammaN A` is scattered. -/
theorem scatteredSpace (hA : IsIncreasingOmega1Tower A) : ScatteredSpace (GammaN A) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  by_cases hnat : ∃ n : ℕ, nat n ∈ S
  · obtain ⟨n, hn⟩ := hnat
    exact ⟨nat n, hn, {nat n}, (isOpen_singleton_nat hA n).mem_nhds rfl, by simp only [inf_le_left]⟩
  · let T : Set OmegaOne := {α : OmegaOne | idx α ∈ S}
    have hidx_ne : T.Nonempty := by
      obtain ⟨x, hx⟩ := hSne
      cases x with
      | nat n => exact False.elim (hnat ⟨n, hx⟩)
      | idx α => exact ⟨α, hx⟩
    let α₀ : OmegaOne := wellFounded_lt.min T hidx_ne
    have hα₀_mem : idx α₀ ∈ S := wellFounded_lt.min_mem T hidx_ne
    refine ⟨idx α₀, hα₀_mem, downSet A α₀, (isOpen_downSet hA α₀).mem_nhds
      (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α₀, le_rfl⟩), ?_⟩
    intro x ⟨hmem, hS⟩
    cases x with
    | nat n => exact False.elim (hnat ⟨n, hS⟩)
    | idx β =>
      have hle : β ≤ α₀ := (idx_mem_basic.1 hmem).2
      have hnotlt : ¬β < α₀ := fun hlt ↦ wellFounded_lt.not_lt_min T hS hlt
      exact congrArg idx (le_antisymm hle (le_of_not_gt hnotlt))

/-- `range nat` is dense in `GammaN A`. -/
theorem dense_range_nat (hA : IsIncreasingOmega1Tower A) :
    Dense (range (nat : ℕ → GammaN A)) := by
  refine dense_iff_inter_open.2 fun U hUo ⟨x, hx⟩ ↦ ?_
  cases x with
  | nat n => exact ⟨nat n, hx, n, rfl⟩
  | idx α =>
    obtain ⟨⟨g, F⟩, hgα, hsub⟩ := (hasBasis_nhds_idx hA α).mem_iff.1 (hUo.mem_nhds hx)
    have hinf : (A α \ lowA A g).Infinite := by
      cases g with
      | bot => simpa only [lowA_bot, sdiff_empty] using hA.1 α
      | coe γ => exact (hA.2 γ α (WithBot.coe_lt_coe.1 hgα)).2
    obtain ⟨n, ⟨hnC, hng⟩, hnF⟩ := (hinf.sdiff F.finite_toSet).nonempty
    exact ⟨nat n, hsub (nat_mem_basic.2 ⟨hnC, hng, hnF⟩), n, rfl⟩

/-- `idx : OmegaOne → GammaN A` is continuous. -/
theorem continuous_idx (hA : IsIncreasingOmega1Tower A) :
    Continuous (idx : OmegaOne → GammaN A) := by
  refine continuous_iff_continuousAt.2 fun α ↦ ?_
  rw [ContinuousAt, (hasBasis_nhds_idx hA α).tendsto_right_iff]
  rintro ⟨g, F⟩ hgα
  have hIic_open : ∀ α : OmegaOne, IsOpen (Iic α) := fun α ↦ by
    have hEq : Iic α = Iio (Order.succ α) := by ext β; simp only [mem_Iic, Iio_succ]
    rw [hEq]
    exact isOpen_Iio
  cases g with
  | bot =>
    filter_upwards [(hIic_open α).mem_nhds (mem_Iic.2 le_rfl)] with β hβ
    exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe β, hβ⟩
  | coe γ =>
    have hγα : γ < α := WithBot.coe_lt_coe.1 hgα
    have hopen : IsOpen (Ioc γ α) := (isOpen_Ioi (a := γ)).inter (hIic_open α)
    filter_upwards [hopen.mem_nhds ⟨hγα, le_rfl⟩] with β ⟨hγβ, hβα⟩
    exact idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hγβ, hβα⟩

/-- `downSet A α` is countable for every `α : OmegaOne`. -/
theorem countable_downSet (α : OmegaOne) : (downSet A α).Countable := by
  have hsub : downSet A α ⊆ idx '' Iic α ∪ range nat := by
    rintro (n | β) hx
    · exact Or.inr ⟨n, rfl⟩
    · exact Or.inl ⟨β, (idx_mem_basic.1 hx).2, rfl⟩
  have hIic : (Iic α).Countable := by
    have : Iic α = insert α (Iio α) := by ext β; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]
    rw [this]
    exact (OmegaOne.countable_Iio α).insert α
  exact ((hIic.image idx).union (countable_range nat)).mono hsub

/-- Any two separated subsets of a `downSet A α` can be separated by disjoint open sets in
`GammaN A`. -/
private theorem sep_in_downSet (hA : IsIncreasingOmega1Tower A) (α : OmegaOne)
    {E F : Set (GammaN A)} (hEsub : E ⊆ downSet A α) (hFsub : F ⊆ downSet A α)
    (hEF : Disjoint (closure E) F) (hFE : Disjoint E (closure F)) :
    ∃ U V : Set (GammaN A), IsOpen U ∧ IsOpen V ∧ E ⊆ U ∧ F ⊆ V ∧ Disjoint U V := by
  classical
  have : T2Space (GammaN A) := t2Space hA
  have : LocallyCompactSpace (GammaN A) := locallyCompactSpace hA
  have : RegularSpace (GammaN A) := inferInstance
  have hEcnt : E.Countable := (countable_downSet α).mono hEsub
  have hFcnt : F.Countable := (countable_downSet α).mono hFsub
  rcases E.eq_empty_or_nonempty with rfl | hEne
  · exact ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, Set.empty_disjoint _⟩
  rcases F.eq_empty_or_nonempty with rfl | hFne
  · exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, Set.disjoint_empty _⟩
  obtain ⟨e, he_surj⟩ := hEcnt.exists_eq_range hEne
  obtain ⟨f, hf_surj⟩ := hFcnt.exists_eq_range hFne
  have hpickU : ∀ n : ℕ, ∃ W : Set (GammaN A), IsOpen W ∧ e n ∈ W ∧ Disjoint (closure W) F := by
    intro n
    have hen : e n ∉ closure F := disjoint_left.1 hFE (he_surj ▸ mem_range_self n)
    obtain ⟨K, hKnhds, hKc, hKF⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hen)
    obtain ⟨W, hWK, hWo, heW⟩ := mem_nhds_iff.1 hKnhds
    refine ⟨W, hWo, heW, disjoint_left.2 fun z hzW hzF ↦ ?_⟩
    exact hKF (closure_minimal hWK hKc hzW) (subset_closure hzF)
  have hpickV : ∀ n : ℕ, ∃ W : Set (GammaN A), IsOpen W ∧ f n ∈ W ∧ Disjoint (closure W) E := by
    intro n
    have hfn : f n ∉ closure E := disjoint_right.1 hEF (hf_surj ▸ mem_range_self n)
    obtain ⟨K, hKnhds, hKc, hKE⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hfn)
    obtain ⟨W, hWK, hWo, hfW⟩ := mem_nhds_iff.1 hKnhds
    refine ⟨W, hWo, hfW, disjoint_left.2 fun z hzW hzE ↦ ?_⟩
    exact hKE (closure_minimal hWK hKc hzW) (subset_closure hzE)
  choose U hUo heU hUF using hpickU
  choose V hVo hfV hVE using hpickV
  refine MrowkaQSetConstruction.separated_of_countable_open_covers hUo hVo ?_ ?_ hUF hVE
  · intro x hx
    rw [he_surj] at hx
    obtain ⟨n, rfl⟩ := hx
    exact mem_iUnion.2 ⟨n, heU n⟩
  · intro x hx
    rw [hf_surj] at hx
    obtain ⟨n, rfl⟩ := hx
    exact mem_iUnion.2 ⟨n, hfV n⟩

/-- Key bridge lemma: if two `nsvBasicSet`s are disjoint, then the corresponding `GammaN A` basic
sets are also disjoint (their ordinal intervals cannot overlap, since any shared ordinal `γ`
would yield infinitely many common natural numbers). -/
private theorem disjoint_basic_of_disjoint_nsvBasicSet (hA : IsIncreasingOmega1Tower A)
    {ξ₀ α₀ ξ₁ α₁ : OmegaOne} {k₀ k₁ : ℕ}
    (hd : Disjoint (nsvBasicSet A ξ₀ α₀ k₀) (nsvBasicSet A ξ₁ α₁ k₁)) :
    Disjoint (basic A ξ₀ α₀ (Finset.range k₀)) (basic A ξ₁ α₁ (Finset.range k₁)) := by
  rw [disjoint_left]
  rintro (n | γ) hx₀ hx₁
  · have h0 : n ∈ nsvBasicSet A ξ₀ α₀ k₀ := by
      have := nat_mem_basic.1 hx₀
      exact ⟨⟨this.1, this.2.1⟩, this.2.2⟩
    have h1 : n ∈ nsvBasicSet A ξ₁ α₁ k₁ := by
      have := nat_mem_basic.1 hx₁
      exact ⟨⟨this.1, this.2.1⟩, this.2.2⟩
    exact disjoint_left.1 hd h0 h1
  · have h0 := idx_mem_basic.1 hx₀
    have h1 := idx_mem_basic.1 hx₁
    have hξ₀γ : ξ₀ < γ := WithBot.coe_lt_coe.1 h0.1
    have hξ₁γ : ξ₁ < γ := WithBot.coe_lt_coe.1 h1.1
    let ξ : OmegaOne := max ξ₀ ξ₁
    have hξγ : ξ < γ := max_lt hξ₀γ hξ₁γ
    have hinf : (A γ \ A ξ).Infinite := (hA.2 ξ γ hξγ).2
    have hbad : ((A γ \ A α₀) ∪ (A γ \ A α₁) ∪ (A ξ₀ \ A ξ) ∪ (A ξ₁ \ A ξ) ∪
        (Finset.range k₀ : Set ℕ) ∪ (Finset.range k₁ : Set ℕ)).Finite :=
      (((((tower_almostSubset_le hA h0.2).union (tower_almostSubset_le hA h1.2)).union
        (tower_almostSubset_le hA (le_max_left ξ₀ ξ₁))).union
        (tower_almostSubset_le hA (le_max_right ξ₀ ξ₁))).union
        (Finset.range k₀).finite_toSet).union (Finset.range k₁).finite_toSet
    obtain ⟨n, ⟨hnγ, hnξ⟩, hnbad⟩ := (hinf.sdiff hbad).nonempty
    simp only [mem_union, Set.mem_sdiff, not_or, not_and, not_not] at hnbad
    obtain ⟨⟨⟨⟨⟨hnα₀, hnα₁⟩, hnξ₀⟩, hnξ₁⟩, hnk₀⟩, hnk₁⟩ := hnbad
    have hmem0 : n ∈ nsvBasicSet A ξ₀ α₀ k₀ :=
      ⟨⟨hnα₀ hnγ, fun h ↦ hnξ (hnξ₀ h)⟩, hnk₀⟩
    have hmem1 : n ∈ nsvBasicSet A ξ₁ α₁ k₁ :=
      ⟨⟨hnα₁ hnγ, fun h ↦ hnξ (hnξ₁ h)⟩, hnk₁⟩
    exact disjoint_left.1 hd hmem0 hmem1

/-- Bounded-ordinal case for NSV Lemma 2.1: if `E', F' ⊆ GammaN A` are separated and the ordinal
part `{α | idx α ∈ E'}` is bounded above by `β₀`, then `E'` and `F'` can be separated by disjoint
open sets. -/
private theorem sep_of_bddAbove_ord (hA : IsIncreasingOmega1Tower A)
    {E' F' : Set (GammaN A)} (hE'F' : Disjoint (closure E') F')
    (hF'E' : Disjoint E' (closure F')) {β₀ : OmegaOne}
    (hβ₀ : ∀ α, idx α ∈ E' → α ≤ β₀) :
    ∃ U₁ V₁ : Set (GammaN A), IsOpen U₁ ∧ IsOpen V₁ ∧ E' ⊆ U₁ ∧ F' ⊆ V₁ ∧ Disjoint U₁ V₁ := by
  let W : Set (GammaN A) := downSet A β₀
  have hWo : IsOpen W := isOpen_downSet hA β₀
  have hWc : IsClosed W := isClosed_basic hA ⊥ β₀ ∅
  obtain ⟨Ua, Va, hUao, hVao, hEUa, hFVa, hUVa⟩ :=
    sep_in_downSet hA β₀ inter_subset_right inter_subset_right
      (hE'F'.mono (closure_mono inter_subset_left) inter_subset_left)
      (hF'E'.mono inter_subset_left (closure_mono inter_subset_left))
  have hE'out_open : IsOpen (E' ∩ Wᶜ) := by
    have hEq : E' ∩ Wᶜ = nat '' {n : ℕ | nat n ∈ E' ∩ Wᶜ} := by
      ext x
      cases x with
      | nat n => simp only [mem_inter_iff, mem_compl_iff, mem_image, mem_ofPred_eq, nat_inj,
          exists_eq_right]
      | idx α =>
        simp only [mem_image, nat_ne_idx, and_false, exists_false, iff_false]
        rintro ⟨hxE', hxW⟩
        exact hxW (idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, hβ₀ α hxE'⟩)
    rw [hEq]
    exact isOpen_image_nat hA _
  let Ub : Set (GammaN A) := E' ∩ Wᶜ
  let Vb : Set (GammaN A) := Wᶜ ∩ (closure E')ᶜ
  refine ⟨(Ua ∩ W) ∪ Ub, (Va ∩ W) ∪ Vb, (hUao.inter hWo).union hE'out_open,
    (hVao.inter hWo).union (hWc.isOpen_compl.inter isClosed_closure.isOpen_compl), ?_, ?_, ?_⟩
  · intro x hx
    by_cases hxW : x ∈ W
    · exact Or.inl ⟨hEUa ⟨hx, hxW⟩, hxW⟩
    · exact Or.inr ⟨hx, hxW⟩
  · intro x hx
    by_cases hxW : x ∈ W
    · exact Or.inl ⟨hFVa ⟨hx, hxW⟩, hxW⟩
    · exact Or.inr ⟨hxW, disjoint_right.1 hE'F' hx⟩
  · rw [disjoint_left]
    rintro x (⟨hxU, hxW⟩ | ⟨hxE', hxW⟩) (⟨hxV, hxW'⟩ | ⟨hxW', hxNotCl⟩)
    · exact disjoint_left.1 hUVa hxU hxV
    · exact hxW' hxW
    · exact hxW hxW'
    · exact hxNotCl (subset_closure hxE')

/-- When both ordinal parts `{α | idx α ∈ E'}` and `{α | idx α ∈ F'}` are unbounded in `OmegaOne`,
their common closure `{α | idx α ∈ closure E' ∧ idx α ∈ closure F'}` is a club in `OmegaOne`. -/
private theorem isClub_common_closure (hA : IsIncreasingOmega1Tower A)
    {E' F' : Set (GammaN A)}
    (hE₁_bdd : ¬BddAbove {α : OmegaOne | idx α ∈ E'})
    (hF₁_bdd : ¬BddAbove {α : OmegaOne | idx α ∈ F'}) :
    IsClub {α : OmegaOne | idx α ∈ closure E' ∧ idx α ∈ closure F'} := by
  classical
  let E₁ : Set OmegaOne := {α : OmegaOne | idx α ∈ E'}
  let F₁ : Set OmegaOne := {α : OmegaOne | idx α ∈ F'}
  let C : Set OmegaOne := {α : OmegaOne | idx α ∈ closure E' ∧ idx α ∈ closure F'}
  have hC_closed : IsClosed C :=
    (isClosed_closure.preimage (continuous_idx hA)).inter
      (isClosed_closure.preimage (continuous_idx hA))
  refine ⟨?_, ?_⟩
  · intro s hsC hSne _ α hα
    exact hC_closed.closure_subset (closure_mono hsC (hα.mem_closure hSne))
  · intro β
    have hE_gt : ∀ γ : OmegaOne, ∃ δ ∈ E₁, γ < δ := fun γ ↦ by
      by_contra hall; push Not at hall; exact hE₁_bdd ⟨γ, fun δ hδ ↦ hall δ hδ⟩
    have hF_gt : ∀ γ : OmegaOne, ∃ δ ∈ F₁, γ < δ := fun γ ↦ by
      by_contra hall; push Not at hall; exact hF₁_bdd ⟨γ, fun δ hδ ↦ hall δ hδ⟩
    let step : ℕ → OmegaOne → OmegaOne := fun n γ ↦
      if n % 2 = 0 then Classical.choose (hE_gt γ) else Classical.choose (hF_gt γ)
    let seq : ℕ → OmegaOne := Nat.rec (Classical.choose (hE_gt β)) step
    have hseq_lt : ∀ n, seq n < seq (n + 1) := fun n ↦ by
      change seq n < step n (seq n)
      dsimp only [step]
      split_ifs
      · exact (Classical.choose_spec (hE_gt (seq n))).2
      · exact (Classical.choose_spec (hF_gt (seq n))).2
    have hseq_mono : StrictMono seq := strictMono_nat_of_lt_succ hseq_lt
    have hseq_even : ∀ k, seq (2 * k + 1) ∈ E₁ := fun k ↦ by
      change step (2 * k) (seq (2 * k)) ∈ E₁
      simp only [step, Nat.mul_mod_right, ↓reduceIte]
      exact (Classical.choose_spec (hE_gt (seq (2 * k)))).1
    have hseq_odd : ∀ k, seq (2 * k + 2) ∈ F₁ := fun k ↦ by
      change step (2 * k + 1) (seq (2 * k + 1)) ∈ F₁
      have hmod : (2 * k + 1) % 2 ≠ 0 := by omega
      simp only [step, hmod, ↓reduceIte]
      exact (Classical.choose_spec (hF_gt (seq (2 * k + 1)))).1
    have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
    let lam : OmegaOne := sSup (range seq)
    have hle_lam : ∀ n, seq n ≤ lam := fun n ↦ le_csSup hbdd ⟨n, rfl⟩
    have hβ_le : β ≤ lam := (Classical.choose_spec (hE_gt β)).2.le.trans (hle_lam 0)
    have hlam_mem : lam ∈ C := by
      constructor
      · rw [mem_closure_iff_nhds_basis (hasBasis_nhds_idx hA lam)]
        rintro ⟨g, K⟩ hglam
        cases g with
        | bot =>
          exact ⟨idx (seq 1), by simpa [E₁] using hseq_even 0,
            idx_mem_basic.2 ⟨WithBot.bot_lt_coe _, hle_lam 1⟩⟩
        | coe γ =>
          have hγlt : γ < lam := WithBot.coe_lt_coe.1 hglam
          have hnotub : ¬∀ n, seq n ≤ γ := fun hub ↦
            hγlt.not_ge (csSup_le (range_nonempty seq) (forall_mem_range.2 hub))
          push Not at hnotub
          obtain ⟨m, hm⟩ := hnotub
          have hlt' : γ < seq (2 * m + 1) :=
            hm.trans_le (hseq_mono.monotone (show m ≤ 2 * m + 1 by omega))
          exact ⟨idx (seq (2 * m + 1)), hseq_even m,
            idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hlt', hle_lam (2 * m + 1)⟩⟩
      · rw [mem_closure_iff_nhds_basis (hasBasis_nhds_idx hA lam)]
        rintro ⟨g, K⟩ hglam
        cases g with
        | bot =>
          exact ⟨idx (seq 2), by simpa [F₁] using hseq_odd 0,
            idx_mem_basic.2 ⟨WithBot.bot_lt_coe _, hle_lam 2⟩⟩
        | coe γ =>
          have hγlt : γ < lam := WithBot.coe_lt_coe.1 hglam
          have hnotub : ¬∀ n, seq n ≤ γ := fun hub ↦
            hγlt.not_ge (csSup_le (range_nonempty seq) (forall_mem_range.2 hub))
          push Not at hnotub
          obtain ⟨m, hm⟩ := hnotub
          have hlt' : γ < seq (2 * m + 2) :=
            hm.trans_le (hseq_mono.monotone (show m ≤ 2 * m + 2 by omega))
          exact ⟨idx (seq (2 * m + 2)), hseq_odd m,
            idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hlt', hle_lam (2 * m + 2)⟩⟩
    exact ⟨lam, hlam_mem, hβ_le⟩

/-- Single-side density step for NSV Lemma 2.1: given `α > ⊥` outside a closed set `C` and with
`idx α ∉ closure F'`, and a finite family `H` of `nsvTriples C` whose ordinal intervals avoid `α`,
construct a triple `t₀ = (ξ, α, k) ∈ nsvTriples C` whose basic set avoids `F'` and is disjoint from
every `nsvBasicSet A` in `H`. -/
private theorem nsv_exists_extending_triple (hA : IsIncreasingOmega1Tower A)
    {C : Set OmegaOne} (hC_closed : IsClosed C) {F' : Set (GammaN A)}
    {α : OmegaOne} (hα_gt : ⊥ < α) (hα_notC : α ∉ C) (hα_notclF : idx α ∉ closure F')
    (H : Finset (nsvTriples C)) (hH : ∀ t ∈ H, α ∉ Ioc t.val.1 t.val.2.1) :
    ∃ t₀ : nsvTriples C, t₀.val.2.1 = α ∧
      Disjoint (Ioc t₀.val.1 t₀.val.2.1) {γ : OmegaOne | idx γ ∈ F'} ∧
      Disjoint (nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2) {n : ℕ | nat n ∈ F'} ∧
      ∀ t₁ ∈ H, Disjoint (nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2)
        (nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2) := by
  classical
  have hU_C : Cᶜ ∈ 𝓝 α := hC_closed.isOpen_compl.mem_nhds hα_notC
  obtain ⟨ξ₁, hξ₁α, hξ₁C⟩ : ∃ ξ₁ < α, ∀ β ∈ C, ¬(ξ₁ < β ∧ β ≤ α) := by
    obtain ⟨ξ₁, hξ₁α, hsub⟩ := exists_Ioc_subset_of_mem_nhds hU_C ⟨⊥, hα_gt⟩
    exact ⟨ξ₁, hξ₁α, fun β hβC hβIoc ↦ hsub hβIoc hβC⟩
  obtain ⟨⟨g₂, K₂⟩, hg₂α, hK₂sub⟩ :=
    (hasBasis_nhds_idx hA α).mem_iff.1 (isClosed_closure.isOpen_compl.mem_nhds hα_notclF)
  let ξ₂ : OmegaOne := match g₂ with | ⊥ => ⊥ | (γ : OmegaOne) => γ
  have hξ₂α : ξ₂ < α := by
    cases g₂ with
    | bot => exact hα_gt
    | coe γ => exact WithBot.coe_lt_coe.1 hg₂α
  have hξ₂_ge : g₂ ≤ ξ₂ := by
    cases g₂ with
    | bot => exact bot_le
    | coe γ => exact le_rfl
  obtain ⟨K₂', _, hK₂'sub⟩ := exists_basic_subset hA hξ₂_ge le_rfl K₂ (α := α)
  let k₂ : ℕ := K₂'.sup id + 1
  have hK₂'_sub_range : K₂' ⊆ Finset.range k₂ := fun n hn ↦
    Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := id) hn))
  have hbase_disj_F : Disjoint (basic A ξ₂ α (Finset.range k₂)) F' :=
    disjoint_left.2 fun x hx hxF' ↦
      hK₂sub (hK₂'sub (basic_anti hK₂'_sub_range hx)) (subset_closure hxF')
  let ξp : OmegaOne := H.sup fun t ↦ if t.val.2.1 < α then t.val.2.1 else ⊥
  have hξp_lt : ξp < α := by
    rw [Finset.sup_lt_iff hα_gt]
    intro t _
    split_ifs with hlt
    · exact hlt
    · exact hα_gt
  let ξ : OmegaOne := max (max ξ₁ ξ₂) ξp
  have hξα : ξ < α := max_lt (max_lt hξ₁α hξ₂α) hξp_lt
  have hξ₁_le : ξ₁ ≤ ξ := (le_max_left ξ₁ ξ₂).trans (le_max_left _ _)
  have hξ₂_le : ξ₂ ≤ ξ := (le_max_right ξ₁ ξ₂).trans (le_max_left _ _)
  have hξp_le : ξp ≤ ξ := le_max_right _ _
  have hfin_bad : ((A ξ₂ \ A ξ) ∪ ⋃ t ∈ H,
      ((A α \ A ξ) ∩ (A t.val.2.1 \ A t.val.1))).Finite := by
    refine (tower_almostSubset_le hA hξ₂_le).union (H.finite_toSet.biUnion fun t ht ↦ ?_)
    have hα_notIoc : α ∉ Ioc t.val.1 t.val.2.1 := hH t ht
    by_cases hlt : t.val.2.1 < α
    · have hle : t.val.2.1 ≤ ξ :=
        (show t.val.2.1 ≤ ξp from by
          have := Finset.le_sup (f := fun s : nsvTriples C ↦
            if s.val.2.1 < α then s.val.2.1 else ⊥) ht
          simpa only [ge_iff_le, hlt, ↓reduceIte] using this).trans hξp_le
      exact (tower_almostSubset_le hA hle).subset fun n ⟨⟨_, hnξ⟩, ⟨hnt, _⟩⟩ ↦ ⟨hnt, hnξ⟩
    · have hα_le_t1 : α ≤ t.val.1 := by
        by_contra hgt
        exact hα_notIoc ⟨lt_of_not_ge hgt, le_of_not_gt hlt⟩
      exact (tower_almostSubset_le hA hα_le_t1).subset fun n ⟨⟨hnα, _⟩, ⟨_, hnt1⟩⟩ ↦ ⟨hnα, hnt1⟩
  let k : ℕ := max k₂ (hfin_bad.toFinset.sup id + 1)
  let t₀ : nsvTriples C := ⟨(ξ, α, k), hξα, fun β hβC ⟨hξβ, hβα⟩ ↦
    hξ₁C β hβC ⟨hξ₁_le.trans_lt hξβ, hβα⟩⟩
  refine ⟨t₀, rfl, ?_, ?_, ?_⟩
  · refine disjoint_left.2 fun γ ⟨hξγ, hγα⟩ hγF₁ ↦ disjoint_left.1 hbase_disj_F ?_ hγF₁
    exact idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (hξ₂_le.trans_lt hξγ), hγα⟩
  · refine disjoint_left.2 fun n ⟨⟨hnα, hnξ⟩, hnk⟩ hnF₀ ↦ disjoint_left.1 hbase_disj_F ?_ hnF₀
    have hnk₂ : n ∉ Finset.range k₂ := fun h ↦ hnk
      (Finset.mem_range.2 ((Finset.mem_range.1 h).trans_le (le_max_left _ _)))
    have hnξ₂ : n ∉ A ξ₂ := fun h ↦ by
      have hmem : n ∈ hfin_bad.toFinset := hfin_bad.mem_toFinset.2 (Or.inl ⟨h, hnξ⟩)
      have hlt_k : n < k :=
        (Nat.lt_succ_of_le (Finset.le_sup (f := id) hmem)).trans_le (le_max_right _ _)
      exact hnk (Finset.mem_range.2 hlt_k)
    exact nat_mem_basic.2 ⟨hnα, hnξ₂, hnk₂⟩
  · intro t₁ ht₁
    refine disjoint_left.2 fun n ⟨⟨hnα, hnξ⟩, hnk⟩ ⟨⟨hnt₁, hnt₁'⟩, _⟩ ↦ ?_
    have hmem : n ∈ hfin_bad.toFinset :=
      hfin_bad.mem_toFinset.2 (Or.inr (mem_iUnion₂.2 ⟨t₁, ht₁, ⟨hnα, hnξ⟩, ⟨hnt₁, hnt₁'⟩⟩))
    have hlt_k : n < k :=
      (Nat.lt_succ_of_le (Finset.le_sup (f := id) hmem)).trans_le (le_max_right _ _)
    exact hnk (Finset.mem_range.2 hlt_k)

/-- **NSV Lemma 2.1 (p. 15–16)**: Assuming `MA(ℵ₁)`, if `A` is an increasing `ω₁`-tower such that
`nsvPoset A C` has the countable chain condition for every club `C ⊆ ω₁`, then `GammaN A` is
completely normal (`T₅*`). -/
theorem completelyNormalSpace_gammaN_of_maAlephOne_ccc
    (hMA : SetTheory.MartinsAxiomKappa (aleph 1))
    (hA : IsIncreasingOmega1Tower A)
    (hCCC : ∀ C : Set OmegaOne, IsClub C → SetTheory.CCC (nsvPoset A C)) :
    CompletelyNormalSpace (GammaN A) := by
  classical
  have : T2Space (GammaN A) := t2Space hA
  refine ⟨fun E F hEF hFE ↦ separatedNhds_iff_disjoint.1 ?_⟩
  -- Step 1: Separate on the clopen countable set `W₀ = downSet A ⊥` and reduce to `E', F' ⊆ W₀ᶜ`.
  let W₀ : Set (GammaN A) := downSet A ⊥
  have hW₀o : IsOpen W₀ := isOpen_downSet hA ⊥
  have hW₀c : IsClosed W₀ := isClosed_basic hA ⊥ ⊥ ∅
  obtain ⟨U₀, V₀, hU₀o, hV₀o, hEU₀, hFV₀, hUV₀⟩ :=
    sep_in_downSet hA ⊥ inter_subset_right inter_subset_right
      (hEF.mono (closure_mono inter_subset_left) inter_subset_left)
      (hFE.mono inter_subset_left (closure_mono inter_subset_left))
  suffices hrest : ∃ U₁ V₁ : Set (GammaN A), IsOpen U₁ ∧ IsOpen V₁ ∧
      E ∩ W₀ᶜ ⊆ U₁ ∧ F ∩ W₀ᶜ ⊆ V₁ ∧ Disjoint U₁ V₁ by
    obtain ⟨U₁, V₁, hU₁o, hV₁o, hEU₁, hFV₁, hUV₁⟩ := hrest
    refine ⟨(U₀ ∩ W₀) ∪ (U₁ ∩ W₀ᶜ), (V₀ ∩ W₀) ∪ (V₁ ∩ W₀ᶜ),
      (hU₀o.inter hW₀o).union (hU₁o.inter hW₀c.isOpen_compl),
      (hV₀o.inter hW₀o).union (hV₁o.inter hW₀c.isOpen_compl), ?_, ?_, ?_⟩
    · intro x hx
      by_cases hxW : x ∈ W₀
      · exact Or.inl ⟨hEU₀ ⟨hx, hxW⟩, hxW⟩
      · exact Or.inr ⟨hEU₁ ⟨hx, hxW⟩, hxW⟩
    · intro x hx
      by_cases hxW : x ∈ W₀
      · exact Or.inl ⟨hFV₀ ⟨hx, hxW⟩, hxW⟩
      · exact Or.inr ⟨hFV₁ ⟨hx, hxW⟩, hxW⟩
    · rw [disjoint_left]
      rintro x (⟨hxU, hxW⟩ | ⟨hxU, hxW⟩) (⟨hxV, hxW'⟩ | ⟨hxV, hxW'⟩)
      · exact disjoint_left.1 hUV₀ hxU hxV
      · exact hxW' hxW
      · exact hxW hxW'
      · exact disjoint_left.1 hUV₁ hxU hxV
  let E' : Set (GammaN A) := E ∩ W₀ᶜ
  let F' : Set (GammaN A) := F ∩ W₀ᶜ
  have hE'F' : Disjoint (closure E') F' :=
    hEF.mono (closure_mono inter_subset_left) inter_subset_left
  have hF'E' : Disjoint E' (closure F') :=
    hFE.mono inter_subset_left (closure_mono inter_subset_left)
  let E₁ : Set OmegaOne := {α : OmegaOne | idx α ∈ E'}
  let F₁ : Set OmegaOne := {α : OmegaOne | idx α ∈ F'}
  let E₀ : Set ℕ := {n : ℕ | nat n ∈ E'}
  let F₀ : Set ℕ := {n : ℕ | nat n ∈ F'}
  have hE₁_gt : ∀ α ∈ E₁, ⊥ < α := fun α hα ↦ by
    refine bot_lt_iff_ne_bot.2 fun hbot ↦ hα.2 ?_
    rw [hbot]; exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe ⊥, le_rfl⟩
  have hF₁_gt : ∀ α ∈ F₁, ⊥ < α := fun α hα ↦ by
    refine bot_lt_iff_ne_bot.2 fun hbot ↦ hα.2 ?_
    rw [hbot]; exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe ⊥, le_rfl⟩
  by_cases hE₁_bdd : BddAbove E₁
  · obtain ⟨β₀, hβ₀⟩ := hE₁_bdd
    exact sep_of_bddAbove_ord hA hE'F' hF'E' hβ₀
  by_cases hF₁_bdd : BddAbove F₁
  · obtain ⟨β₀, hβ₀⟩ := hF₁_bdd
    obtain ⟨V₁, U₁, hV₁o, hU₁o, hFV₁, hEU₁, hVU₁⟩ :=
      sep_of_bddAbove_ord hA hF'E'.symm hE'F'.symm hβ₀
    exact ⟨U₁, V₁, hU₁o, hV₁o, hEU₁, hFV₁, hVU₁.symm⟩
  -- Step 2: Form the club `C` and the restricted ccc forcing poset `Q ⊆ nsvPoset A C`.
  let C : Set OmegaOne := {α : OmegaOne | idx α ∈ closure E' ∧ idx α ∈ closure F'}
  have hC_closed : IsClosed C :=
    (isClosed_closure.preimage (continuous_idx hA)).inter
      (isClosed_closure.preimage (continuous_idx hA))
  have hC_club : IsClub C := isClub_common_closure hA hE₁_bdd hF₁_bdd
  let S₀ : Set (nsvTriples C) :=
    {t | Disjoint (Ioc t.val.1 t.val.2.1) F₁ ∧
      Disjoint (nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2) F₀}
  let S₁ : Set (nsvTriples C) :=
    {t | Disjoint (Ioc t.val.1 t.val.2.1) E₁ ∧
      Disjoint (nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2) E₀}
  let Q : Type := {p : nsvPoset A C // (∀ t ∈ p.val.1, t ∈ S₀) ∧ (∀ t ∈ p.val.2, t ∈ S₁)}
  let : Preorder Q := Preorder.lift Subtype.val
  let : Nonempty Q := ⟨⟨⟨(∅, ∅), fun _ ht ↦ by simp at ht⟩, fun _ ht ↦ by simp at ht,
    fun _ ht ↦ by simp only [Finset.notMem_empty] at ht⟩⟩
  have hQ_ccc : SetTheory.CCC Q := by
    intro X hX
    have hX' : SetTheory.IsForcingAntichain (Subtype.val '' X : Set (nsvPoset A C)) := by
      rintro _ ⟨p, hpX, rfl⟩ _ ⟨q, hqX, rfl⟩ hpq ⟨r, hpr, hqr⟩
      apply hX p hpX q hqX (fun h ↦ hpq (congrArg Subtype.val h))
      have hdisj : ∀ t₀ ∈ p.val.val.1 ∪ q.val.val.1, ∀ t₁ ∈ p.val.val.2 ∪ q.val.val.2,
          Disjoint (nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2)
            (nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2) := fun t₀ ht₀ t₁ ht₁ ↦
        r.property t₀ ((Finset.mem_union.1 ht₀).elim (fun h ↦ hpr.1 h) (fun h ↦ hqr.1 h))
          t₁ ((Finset.mem_union.1 ht₁).elim (fun h ↦ hpr.2 h) (fun h ↦ hqr.2 h))
      let r' : Q := ⟨⟨(p.val.val.1 ∪ q.val.val.1, p.val.val.2 ∪ q.val.val.2), hdisj⟩,
        fun t ht ↦ (Finset.mem_union.1 ht).elim (p.property.1 t) (q.property.1 t),
        fun t ht ↦ (Finset.mem_union.1 ht).elim (p.property.2 t) (q.property.2 t)⟩
      exact ⟨r', ⟨Finset.subset_union_left, Finset.subset_union_left⟩,
        ⟨Finset.subset_union_right, Finset.subset_union_right⟩⟩
    exact (hCCC C hC_club _ hX').preimage Subtype.val_injective |>.mono (subset_preimage_image _ _)
  let D₀ (α : OmegaOne) : Set Q := {p | ∃ t ∈ p.val.val.1, t.val.2.1 = α}
  let D₁ (β : OmegaOne) : Set Q := {p | ∃ t ∈ p.val.val.2, t.val.2.1 = β}
  have hD₀_cof : ∀ α ∈ E₁, IsCofinal (D₀ α) := fun α hα p ↦ by
    obtain ⟨t₀, ht₀α, hIoc, hNat, hdisj⟩ :=
      nsv_exists_extending_triple hA hC_closed (hE₁_gt α hα)
        (fun hC ↦ disjoint_left.1 hF'E' hα hC.2) (disjoint_left.1 hF'E' hα) p.val.val.2
        (fun t ht ↦ disjoint_right.1 (p.property.2 t ht).1 hα)
    refine ⟨⟨⟨(insert t₀ p.val.val.1, p.val.val.2), fun s₀ hs₀ s₁ hs₁ ↦
      (Finset.mem_insert.1 hs₀).elim (fun h ↦ h ▸ hdisj s₁ hs₁)
        (fun hs₀' ↦ p.val.property s₀ hs₀' s₁ hs₁)⟩,
      fun s hs ↦ (Finset.mem_insert.1 hs).elim (fun h ↦ h ▸ ⟨hIoc, hNat⟩) (p.property.1 s),
      p.property.2⟩, ⟨t₀, Finset.mem_insert_self _ _, ht₀α⟩,
      ⟨Finset.subset_insert _ _, subset_rfl⟩⟩
  have hD₁_cof : ∀ β ∈ F₁, IsCofinal (D₁ β) := fun β hβ p ↦ by
    obtain ⟨t₁, ht₁β, hIoc, hNat, hdisj⟩ :=
      nsv_exists_extending_triple hA hC_closed (hF₁_gt β hβ)
        (fun hC ↦ disjoint_right.1 hE'F' hβ hC.1) (disjoint_right.1 hE'F' hβ) p.val.val.1
        (fun t ht ↦ disjoint_right.1 (p.property.1 t ht).1 hβ)
    refine ⟨⟨⟨(p.val.val.1, insert t₁ p.val.val.2), fun s₀ hs₀ s₁ hs₁ ↦
      (Finset.mem_insert.1 hs₁).elim (fun h ↦ h ▸ (hdisj s₀ hs₀).symm)
        (fun hs₁' ↦ p.val.property s₀ hs₀ s₁ hs₁')⟩,
      p.property.1,
      fun s hs ↦ (Finset.mem_insert.1 hs).elim (fun h ↦ h ▸ ⟨hIoc, hNat⟩) (p.property.2 s)⟩,
      ⟨t₁, Finset.mem_insert_self _ _, ht₁β⟩, ⟨subset_rfl, Finset.subset_insert _ _⟩⟩
  -- Step 3: Apply `MA(ℵ₁)` and assemble the disjoint open sets `U ⊇ E'` and `V ⊇ F'`.
  let 𝒟 : Set (Set Q) := (D₀ '' E₁) ∪ (D₁ '' F₁)
  have h𝒟_cof : ∀ d ∈ 𝒟, IsCofinal d := by
    rintro d (⟨α, hα, rfl⟩ | ⟨β, hβ, rfl⟩)
    · exact hD₀_cof α hα
    · exact hD₁_cof β hβ
  have h𝒟_card : #𝒟 ≤ aleph 1 := by
    have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
    have h1 : #(D₀ '' E₁) ≤ aleph 1 :=
      calc #(D₀ '' E₁) ≤ #E₁ := Cardinal.mk_image_le
        _ ≤ #(univ : Set OmegaOne) := Cardinal.mk_le_mk_of_subset (subset_univ E₁)
        _ = aleph 1 := by rw [Cardinal.mk_univ, hΩ]
    have h2 : #(D₁ '' F₁) ≤ aleph 1 :=
      calc #(D₁ '' F₁) ≤ #F₁ := Cardinal.mk_image_le
        _ ≤ #(univ : Set OmegaOne) := Cardinal.mk_le_mk_of_subset (subset_univ F₁)
        _ = aleph 1 := by rw [Cardinal.mk_univ, hΩ]
    exact (Cardinal.mk_union_le _ _).trans
      ((add_le_add h1 h2).trans (Cardinal.add_eq_self (aleph0_le_aleph 1)).le)
  obtain ⟨G, hGfilt, hGmeet⟩ :=
    (SetTheory.martinsAxiomKappa_iff_cofinal (aleph 1)).1 hMA Q hQ_ccc 𝒟 h𝒟_cof h𝒟_card
  let U : Set (GammaN A) :=
    (⋃ p ∈ G, ⋃ t ∈ p.val.val.1, basic A t.val.1 t.val.2.1 (Finset.range t.val.2.2)) ∪
      nat '' E₀
  let V : Set (GammaN A) :=
    (⋃ p ∈ G, ⋃ t ∈ p.val.val.2, basic A t.val.1 t.val.2.1 (Finset.range t.val.2.2)) ∪
      nat '' F₀
  refine ⟨U, V, ?_, ?_, ?_, ?_, ?_⟩
  · exact (isOpen_biUnion fun p _ ↦ isOpen_biUnion fun t _ ↦ isOpen_basic hA _ _ _).union
      (isOpen_image_nat hA E₀)
  · exact (isOpen_biUnion fun p _ ↦ isOpen_biUnion fun t _ ↦ isOpen_basic hA _ _ _).union
      (isOpen_image_nat hA F₀)
  · rintro (n | α) hx
    · exact Or.inr ⟨n, hx, rfl⟩
    · obtain ⟨p, hpG, t, ht, htα⟩ := hGmeet (D₀ α) (Or.inl ⟨α, hx, rfl⟩)
      refine Or.inl (mem_iUnion₂.2 ⟨p, hpG, mem_iUnion₂.2 ⟨t, ht, ?_⟩⟩)
      exact idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (htα ▸ t.property.1), le_of_eq htα.symm⟩
  · rintro (n | β) hx
    · exact Or.inr ⟨n, hx, rfl⟩
    · obtain ⟨p, hpG, t, ht, htβ⟩ := hGmeet (D₁ β) (Or.inr ⟨β, hx, rfl⟩)
      refine Or.inl (mem_iUnion₂.2 ⟨p, hpG, mem_iUnion₂.2 ⟨t, ht, ?_⟩⟩)
      exact idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (htβ ▸ t.property.1), le_of_eq htβ.symm⟩
  · rw [disjoint_left]
    rintro x (hxU | ⟨n, hnE₀, rfl⟩) (hxV | ⟨m, hmF₀, hEq⟩)
    · obtain ⟨p, hpG, hxU'⟩ := mem_iUnion₂.1 hxU
      obtain ⟨t₀, ht₀, hx₀⟩ := mem_iUnion₂.1 hxU'
      obtain ⟨q, hqG, hxV'⟩ := mem_iUnion₂.1 hxV
      obtain ⟨t₁, ht₁, hx₁⟩ := mem_iUnion₂.1 hxV'
      obtain ⟨r, -, hpr, hqr⟩ := hGfilt.2.1 p hpG q hqG
      have hd := r.val.property t₀ (hpr.1 ht₀) t₁ (hqr.2 ht₁)
      exact disjoint_left.1 (disjoint_basic_of_disjoint_nsvBasicSet hA hd) hx₀ hx₁
    · subst hEq
      obtain ⟨p, hpG, hxU'⟩ := mem_iUnion₂.1 hxU
      obtain ⟨t₀, ht₀, hx₀⟩ := mem_iUnion₂.1 hxU'
      have hmem : m ∈ nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2 := by
        have := nat_mem_basic.1 hx₀; exact ⟨⟨this.1, this.2.1⟩, this.2.2⟩
      exact disjoint_left.1 (p.property.1 t₀ ht₀).2 hmem hmF₀
    · obtain ⟨p, hpG, hxV'⟩ := mem_iUnion₂.1 hxV
      obtain ⟨t₁, ht₁, hx₁⟩ := mem_iUnion₂.1 hxV'
      have hmem : n ∈ nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2 := by
        have := nat_mem_basic.1 hx₁; exact ⟨⟨this.1, this.2.1⟩, this.2.2⟩
      exact disjoint_left.1 (p.property.2 t₁ ht₁).2 hmem hnE₀
    · have hnm : n = m := nat_injective hEq.symm
      subst hnm
      exact disjoint_left.1 hE'F' (subset_closure hnE₀) hmF₀

/-! ### `MA(ℵ₁)` implies every SFIP family of size `≤ ℵ₁` has a pseudo-intersection -/

section PseudoIntersectionMA

private structure PICond (F : Set (Set ℕ)) where
  s : Finset ℕ
  E : Finset ↥F

private instance instPreorderPICond (F : Set (Set ℕ)) : Preorder (PICond F) where
  le p q := p.s ⊆ q.s ∧ p.E ⊆ q.E ∧ ∀ n ∈ q.s, n ∉ p.s → ∀ x ∈ p.E, n ∈ (x : Set ℕ)
  le_refl _ := ⟨subset_rfl, subset_rfl, fun _ hn hn' ↦ absurd hn hn'⟩
  le_trans _ q _ h1 h2 :=
    ⟨h1.1.trans h2.1, h1.2.1.trans h2.2.1, fun n hn hnp x hx ↦ by
      by_cases hnq : n ∈ q.s
      · exact h1.2.2 n hnq hnp x hx
      · exact h2.2.2 n hn hnq x (h1.2.1 hx)⟩

private instance instNonemptyPICond (F : Set (Set ℕ)) : Nonempty (PICond F) := ⟨⟨∅, ∅⟩⟩

private lemma piCond_ccc (F : Set (Set ℕ)) : SetTheory.CCC (PICond F) := by
  classical
  refine SetTheory.isSigmaCentred_ccc ⟨range (fun s : Finset ℕ ↦ {p : PICond F | p.s = s}),
    countable_range _, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩ G hG
    have hqs : ∀ q ∈ G, q.s = s := fun q hq ↦ hG (Finset.mem_coe.2 hq)
    refine ⟨⟨s, G.biUnion (fun q ↦ q.E)⟩, fun q hq ↦ ⟨?_, Finset.subset_biUnion_of_mem _ hq, ?_⟩⟩
    · exact (hqs q hq).subset
    · intro m hm hmq _ _; exact (hmq (by rw [hqs q hq]; exact hm)).elim
  · exact eq_univ_of_forall fun p ↦ mem_sUnion.2 ⟨{q : PICond F | q.s = p.s}, ⟨p.s, rfl⟩, rfl⟩

/-- Under `MA(ℵ₁)`, every family `F` of at most `ℵ₁` subsets of `ℕ` with the strong finite
intersection property admits an infinite pseudo-intersection. -/
theorem hasPseudoIntersection_of_maAlephOne
    (hMA : SetTheory.MartinsAxiomKappa (aleph 1))
    {F : Set (Set ℕ)} (hs : CardinalCharacteristics.HasSFIP F) (hcard : #F ≤ aleph 1) :
    CardinalCharacteristics.HasPseudoIntersection F := by
  classical
  rcases F.eq_empty_or_nonempty with rfl | ⟨x0, hx0⟩
  · exact ⟨univ, infinite_univ, by simp⟩
  let dset (x : ↥F) (n : ℕ) : Set (PICond F) := {p | x ∈ p.E ∧ n < p.s.card}
  let D : Set (Set (PICond F)) := range (fun xn : ↥F × ℕ ↦ dset xn.1 xn.2)
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨⟨x, n⟩, rfl⟩
    refine ⟨fun p q hpq hp ↦ ⟨hpq.2.1 hp.1, lt_of_lt_of_le hp.2 (Finset.card_le_card hpq.1)⟩,
      fun p ↦ ?_⟩
    have hA : (⋂ y ∈ p.E, (y : Set ℕ)).Infinite := by
      have h := hs (p.E.image Subtype.val) fun z hz ↦ by
        obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hz)
        exact y.property
      simpa only [iInter_coe_set, Finset.mem_image, Subtype.exists, exists_and_right,
          exists_eq_right, iInter_exists] using h
    obtain ⟨T, hT, hTcard⟩ := (hA.sdiff p.s.finite_toSet).exists_subset_card_eq (n + 1)
    refine ⟨⟨p.s ∪ T, insert x p.E⟩, ⟨Finset.mem_insert_self _ _, ?_⟩, Finset.subset_union_left,
      Finset.subset_insert _ _, fun m hm hmp y hy ↦ ?_⟩
    · have hle : T.card ≤ (p.s ∪ T).card := Finset.card_le_card Finset.subset_union_right
      exact Nat.lt_of_lt_of_le (Nat.lt_succ_self n)
        (by change n + 1 ≤ (p.s ∪ T).card; rw [← hTcard]; exact hle)
    · have hmT : m ∈ T := (Finset.mem_union.1 hm).resolve_left hmp
      exact mem_iInter₂.1 (hT (Finset.mem_coe.2 hmT)).1 y hy
  have hDcard : #D ≤ aleph 1 := by
    calc #D ≤ #(↥F × ℕ) := Cardinal.mk_range_le
      _ = #F * ℵ₀ := by simp only [mk_prod, lift_eq_id, id_eq, mk_eq_aleph0]
      _ ≤ aleph 1 * aleph 1 := mul_le_mul' hcard (aleph0_le_aleph 1)
      _ = aleph 1 := Cardinal.mul_eq_self (aleph0_le_aleph 1)
  obtain ⟨G, hGf, hmeet⟩ := hMA (PICond F) (piCond_ccc F) D hD hDcard
  refine ⟨{n | ∃ p ∈ G, n ∈ p.s}, ?_, fun x hx ↦ ?_⟩
  · refine infinite_of_forall_exists_gt fun a ↦ ?_
    obtain ⟨p, hpG, hpd⟩ := hmeet (dset ⟨x0, hx0⟩ (a + 1)) ⟨(⟨x0, hx0⟩, a + 1), rfl⟩
    have hcardp : a + 1 < p.s.card := hpd.2
    by_contra hcon
    push Not at hcon
    have hsub : p.s ⊆ Finset.range (a + 1) := fun b hb ↦
      Finset.mem_range.2 (Nat.lt_succ_of_le (hcon b ⟨p, hpG, hb⟩))
    have := Finset.card_le_card hsub
    simp only [Finset.card_range] at this
    omega
  · obtain ⟨p, hpG, hpd⟩ := hmeet (dset ⟨x, hx⟩ 0) ⟨(⟨x, hx⟩, 0), rfl⟩
    refine p.s.finite_toSet.subset fun n ⟨⟨r, hrG, hnr⟩, hnx⟩ ↦ ?_
    by_contra hnp
    obtain ⟨q, -, hpq, hrq⟩ := hGf.2.1 p hpG r hrG
    exact hnx (hpq.2.2 n (hrq.1 hnr) (fun h ↦ hnp (Finset.mem_coe.2 h)) ⟨x, hx⟩ hpd.1)

end PseudoIntersectionMA

end GammaNSpace

/-! ## Section 4: The NSV `T₅*` `γℕ` compactum `NsvGammaNCompact.Space` -/

namespace NsvGammaNCompact

open OrdinalCombinatorics GammaNSpace

/-- The chosen NSV tower witness from `ExistsNSVTower`. -/
def tower (hNSV : ExistsNSVTower) : OmegaOne → Set ℕ :=
  Classical.choose hNSV

theorem tower_isIncreasing (hNSV : ExistsNSVTower) :
    IsIncreasingOmega1Tower (tower hNSV) :=
  (Classical.choose_spec hNSV).1

theorem tower_ccc (hNSV : ExistsNSVTower) (C : Set OmegaOne) (hC : IsClub C) :
    SetTheory.CCC (nsvPoset (tower hNSV) C) :=
  (Classical.choose_spec hNSV).2 C hC

/-- The Alexandroff one-point compactification of the NSV `T₅*` `γℕ`-space under
`MA(ℵ₁) ∧ ExistsNSVTower`. -/
def Space (_hMA : SetTheory.MartinsAxiomKappa (aleph 1)) (hNSV : ExistsNSVTower) : Type :=
  OnePoint (GammaN (tower hNSV))

section Properties

variable (hMA : SetTheory.MartinsAxiomKappa (aleph 1)) (hNSV : ExistsNSVTower)

instance instTopologicalSpace : TopologicalSpace (Space hMA hNSV) :=
  inferInstanceAs (TopologicalSpace (OnePoint (GammaN (tower hNSV))))

theorem compactSpace : CompactSpace (Space hMA hNSV) :=
  inferInstanceAs (CompactSpace (OnePoint (GammaN (tower hNSV))))

theorem t2Space : T2Space (Space hMA hNSV) := by
  have : T2Space (GammaN (tower hNSV)) := GammaNSpace.t2Space (tower_isIncreasing hNSV)
  have : LocallyCompactSpace (GammaN (tower hNSV)) :=
    GammaNSpace.locallyCompactSpace (tower_isIncreasing hNSV)
  exact inferInstanceAs (T2Space (OnePoint (GammaN (tower hNSV))))

theorem nonempty : Nonempty (Space hMA hNSV) :=
  ⟨(∞ : OnePoint (GammaN (tower hNSV)))⟩

theorem nontrivial : Nontrivial (Space hMA hNSV) :=
  ⟨⟨(∞ : OnePoint (GammaN (tower hNSV))),
    ((GammaNSpace.nat 0 : GammaN (tower hNSV)) : OnePoint _),
    OnePoint.infty_ne_coe _⟩⟩

theorem cardinalityAtMostContinuum : #(Space hMA hNSV) ≤ 𝔠 := by
  change #(Option (ℕ ⊕ OmegaOne)) ≤ 𝔠
  have hΩ : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  have h1 : #(ℕ ⊕ OmegaOne) ≤ 𝔠 := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_denumerable, hΩ]
    exact (add_le_add Cardinal.aleph0_lt_continuum.le Cardinal.aleph_one_le_continuum).trans
      (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le
  rw [Cardinal.mk_option]
  exact (add_le_add h1 (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)).trans
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le).le

theorem weightAtMostContinuum : WeightAtMostContinuum (Space hMA hNSV) := by
  have := compactSpace hMA hNSV
  have := t2Space hMA hNSV
  exact CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hMA hNSV)

theorem scatteredSpace : ScatteredSpace (Space hMA hNSV) := by
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  rw [scatteredSpace_iff_exists_isolated]
  intro S hSne
  by_cases hsub : (S ∩ range ((↑) : L → OnePoint L)).Nonempty
  · let T : Set L := ((↑) : L → OnePoint L) ⁻¹' S
    have hTne : T.Nonempty := by rcases hsub with ⟨_, hS, x, rfl⟩; exact ⟨x, hS⟩
    obtain ⟨x₀, hx₀T, U, hU, hUsub⟩ :=
      scatteredSpace_iff_exists_isolated.1 (GammaNSpace.scatteredSpace hA) T hTne
    obtain ⟨W, hWU, hWo, hx₀W⟩ := mem_nhds_iff.1 hU
    have hWopen : IsOpen ((OnePoint.some '' W : Set (OnePoint L)) : Set (Space hMA hNSV)) :=
      (OnePoint.isOpen_iff_of_notMem
        (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
        (by simpa only [preimage_image_eq W OnePoint.coe_injective] using hWo)
    refine ⟨(x₀ : OnePoint L), hx₀T, (OnePoint.some '' W : Set (OnePoint L)),
      hWopen.mem_nhds ⟨x₀, hx₀W, rfl⟩, ?_⟩
    rintro _ ⟨⟨x, hxW, rfl⟩, hxS⟩
    exact congrArg ((↑) : L → OnePoint L) (hUsub ⟨hWU hxW, hxS⟩)
  · have hSinf : S = {(∞ : OnePoint L)} := by
      ext z
      constructor
      · intro hz
        cases z with
        | none => rfl
        | some x => exact False.elim (hsub ⟨(x : OnePoint L), hz, x, rfl⟩)
      · rintro rfl
        obtain ⟨z, hz⟩ := hSne
        cases z with
        | none => exact hz
        | some x => exact False.elim (hsub ⟨(x : OnePoint L), hz, x, rfl⟩)
    subst hSinf
    exact ⟨(∞ : OnePoint L), rfl, Set.univ, univ_mem, by rw [univ_inter]; exact Subset.rfl⟩

theorem zeroDimensionalSpace : ZeroDimensionalSpace (Space hMA hNSV) := by
  have := compactSpace hMA hNSV
  have := t2Space hMA hNSV
  have := scatteredSpace hMA hNSV
  have : TotallyDisconnectedSpace (Space hMA hNSV) := ScatteredSpace.totallyDisconnectedSpace
  have : TotallySeparatedSpace (Space hMA hNSV) := inferInstance
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

theorem separableSpace : SeparableSpace (Space hMA hNSV) := by
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  let N : Set (Space hMA hNSV) := range fun n : ℕ ↦ ((GammaNSpace.nat n : L) : OnePoint L)
  refine ⟨⟨N, countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  cases x with
  | some y =>
    have hV : IsOpen (((↑) : L → OnePoint L) ⁻¹' U) := hUo.preimage OnePoint.continuous_coe
    obtain ⟨z, hzV, n, rfl⟩ := (GammaNSpace.dense_range_nat hA).inter_open_nonempty _ hV ⟨y, hxU⟩
    exact ⟨((GammaNSpace.nat n : L) : OnePoint L), hzV, n, rfl⟩
  | none =>
    obtain ⟨K, ⟨_, hKk⟩, hKsub⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 (hUo.mem_nhds hxU)
    obtain ⟨α, F, hKF⟩ := GammaNSpace.exists_compact_bound hA hKk
    have hinf : (tower hNSV (Order.succ α) \ tower hNSV α).Infinite :=
      (hA.2 α (Order.succ α) (Order.lt_succ α)).2
    obtain ⟨n, ⟨_, hnA⟩, hnF⟩ := (hinf.sdiff F.finite_toSet).nonempty
    have hnotK : (GammaNSpace.nat n : L) ∉ K := fun h ↦ by
      rcases hKF h with h1 | ⟨m, hmF, hEq⟩
      · exact hnA (GammaNSpace.nat_mem_basic.1 h1).1
      · exact hnF ((Sum.inl.inj hEq) ▸ hmF)
    exact ⟨((GammaNSpace.nat n : L) : OnePoint L), hKsub (Or.inl ⟨_, hnotK, rfl⟩), n, rfl⟩

theorem completelyNormalSpace : CompletelyNormalSpace (Space hMA hNSV) := by
  have hA := tower_isIncreasing hNSV
  have : T2Space (GammaN (tower hNSV)) := GammaNSpace.t2Space hA
  have : LocallyCompactSpace (GammaN (tower hNSV)) := GammaNSpace.locallyCompactSpace hA
  have : CompletelyNormalSpace (GammaN (tower hNSV)) :=
    GammaNSpace.completelyNormalSpace_gammaN_of_maAlephOne_ccc hMA hA (tower_ccc hNSV)
  exact MrowkaQSetConstruction.completelyNormalSpace_onePoint_of_locallyCompact_t2
    (X := GammaN (tower hNSV))

theorem radialSpace : RadialSpace (Space hMA hNSV) := by
  classical
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  have : FirstCountableTopology L := GammaNSpace.firstCountableTopology hA
  refine RadialSpace.of_net fun S x hx ↦ ?_
  cases x with
  | some y =>
    have hcg : (𝓝 (y : OnePoint L)).IsCountablyGenerated := by
      have : Filter.map ((↑) : L → OnePoint L) (𝓝 y) = 𝓝 (y : OnePoint L) :=
        OnePoint.isOpenEmbedding_coe.map_nhds_eq y
      rw [← this]; infer_instance
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 (y : OnePoint L))
    have hpick : ∀ n : ℕ, ∃ a ∈ S, a ∈ U n := fun n ↦ by
      obtain ⟨a, haU, haS⟩ := mem_closure_iff_nhds.1 hx (U n) (hU.mem n)
      exact ⟨a, haS, haU⟩
    choose a haS haU using hpick
    exact ⟨ℕ, inferInstance, inferInstance, inferInstance, a, haS,
      hU.tendsto_right_iff.2 fun n _ ↦
        eventually_ge_atTop n |>.mono fun m hm ↦ hU.antitone hm (haU m)⟩
  | none =>
    by_cases hinf : (∞ : OnePoint L) ∈ S
    · exact ⟨ℕ, inferInstance, inferInstance, inferInstance, fun _ ↦ (∞ : OnePoint L),
        fun _ ↦ hinf, tendsto_const_nhds⟩
    let S₀ : Set ℕ := {n : ℕ | ((GammaNSpace.nat n : L) : OnePoint L) ∈ S}
    let T : Set OmegaOne := {α : OmegaOne | ((GammaNSpace.idx α : L) : OnePoint L) ∈ S}
    by_cases hT_unb : ∀ β : OmegaOne, ∃ α ∈ T, β < α
    · let g : OmegaOne → OmegaOne := fun β ↦ Classical.choose (hT_unb β)
      have hg_spec : ∀ ξ, g ξ ∈ T ∧ ξ < g ξ := fun ξ ↦ Classical.choose_spec (hT_unb ξ)
      refine ⟨OmegaOne, inferInstance, inferInstance, inferInstance,
        fun ξ ↦ ((GammaNSpace.idx (g ξ) : L) : OnePoint L), fun ξ ↦ (hg_spec ξ).1, ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      obtain ⟨α, F, hKF⟩ := GammaNSpace.exists_compact_bound hA hK.2
      filter_upwards [eventually_ge_atTop α] with ξ hξ
      refine Or.inl ⟨GammaNSpace.idx (g ξ), fun hmem ↦ ?_, rfl⟩
      rcases hKF hmem with h1 | ⟨_, _, hEq⟩
      · exact (hξ.trans_lt (hg_spec ξ).2).not_ge (GammaNSpace.idx_mem_basic.1 h1).2
      · exact Sum.inl_ne_inr hEq
    · push Not at hT_unb
      obtain ⟨β₀, hβ₀⟩ := hT_unb
      have hS₀_inf : ∀ α : OmegaOne, (S₀ \ tower hNSV α).Infinite := by
        intro α hfin
        let γ : OmegaOne := max α β₀
        have hK_fin : (S₀ \ tower hNSV γ).Finite :=
          (hfin.union (GammaNSpace.tower_almostSubset_le hA (le_max_left α β₀))).subset
            fun n ⟨hnS, hnγ⟩ ↦
              if hnα : n ∈ tower hNSV α then Or.inr ⟨hnα, hnγ⟩ else Or.inl ⟨hnS, hnα⟩
        let K : Set L := GammaNSpace.downSet (tower hNSV) γ ∪
          GammaNSpace.nat '' (S₀ \ tower hNSV γ)
        have hKk : IsCompact K :=
          (GammaNSpace.isCompact_downSet hA γ).union
            (hK_fin.image GammaNSpace.nat).isCompact
        have : T2Space L := GammaNSpace.t2Space hA
        have hnhd : (((↑) : L → OnePoint L) '' Kᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 ∞ :=
          OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
        obtain ⟨z, hz, hzS⟩ := mem_closure_iff_nhds.1 hx _ hnhd
        rcases hz with ⟨y, hyK, rfl⟩ | rfl
        · rcases y with n | δ
          · by_cases hnγ : n ∈ tower hNSV γ
            · exact hyK (Or.inl (GammaNSpace.nat_mem_basic.2 ⟨hnγ, by simp, by simp⟩))
            · exact hyK (Or.inr ⟨n, ⟨hzS, hnγ⟩, rfl⟩)
          · have hδ : δ ≤ β₀ := hβ₀ δ hzS
            exact hyK (Or.inl (GammaNSpace.idx_mem_basic.2
              ⟨WithBot.bot_lt_coe δ, hδ.trans (le_max_right α β₀)⟩))
        · exact hinf hzS
      -- Use `MA(ℵ₁)` (`𝔭 > ℵ₁`) on `ℱ = range (fun α ↦ S₀ \ tower hNSV α)`.
      let ℱ : Set (Set ℕ) := range fun α : OmegaOne ↦ S₀ \ tower hNSV α
      have hℱ_sfip : CardinalCharacteristics.HasSFIP ℱ := by
        intro G hG
        by_cases hGne : G.Nonempty
        · have hpick : ∀ X : G, ∃ α : OmegaOne, S₀ \ tower hNSV α = X.val := fun X ↦
            hG (Finset.mem_coe.2 X.property)
          choose αOf hαOf using hpick
          let αmax : OmegaOne := G.attach.sup αOf
          have hdiff : (⋃ X ∈ G.attach, tower hNSV (αOf X) \ tower hNSV αmax).Finite :=
            G.attach.finite_toSet.biUnion fun X hX ↦
              GammaNSpace.tower_almostSubset_le hA (Finset.le_sup (f := αOf) hX)
          refine ((hS₀_inf αmax).sdiff hdiff).mono ?_
          rintro n ⟨⟨hnS, hnmax⟩, hnot⟩
          refine mem_iInter₂.2 fun X hXG ↦ ?_
          have hXeq : S₀ \ tower hNSV (αOf ⟨X, hXG⟩) = X := hαOf ⟨X, hXG⟩
          rw [← hXeq]
          refine ⟨hnS, fun hmem ↦ hnot
            (mem_iUnion₂.2 ⟨⟨X, hXG⟩, Finset.mem_attach _ _, hmem, hnmax⟩)⟩
        · rw [Finset.not_nonempty_iff_eq_empty.1 hGne]
          simpa only [Finset.notMem_empty, iInter_of_empty, iInter_univ] using infinite_univ
      have hℱ_card : #ℱ ≤ aleph 1 := by
        calc #ℱ ≤ #OmegaOne := Cardinal.mk_range_le
          _ = aleph 1 := TodorcevicStrongSSpace.cardinality
      obtain ⟨P, hPinf, hPpi⟩ :=
        GammaNSpace.hasPseudoIntersection_of_maAlephOne hMA hℱ_sfip hℱ_card
      let R' : Set ℕ := P ∩ S₀
      have hR'inf : R'.Infinite := by
        have hfin : (P \ S₀).Finite :=
          (hPpi (S₀ \ tower hNSV ⊥) ⟨⊥, rfl⟩).subset fun n ⟨hnP, hnS⟩ ↦ ⟨hnP, fun h ↦ hnS h.1⟩
        refine (hPinf.sdiff hfin).mono ?_
        rintro n ⟨hnP, hnot⟩
        exact ⟨hnP, by by_contra hnS; exact hnot ⟨hnP, hnS⟩⟩
      have hR'ad : ∀ α : OmegaOne, (R' ∩ tower hNSV α).Finite := fun α ↦
        (hPpi (S₀ \ tower hNSV α) ⟨α, rfl⟩).subset fun n ⟨⟨hnP, _⟩, hnα⟩ ↦
          ⟨hnP, fun h ↦ h.2 hnα⟩
      have hne : ∀ k : ℕ, ∃ n ∈ R', k < n := fun k ↦ hR'inf.exists_gt k
      let seq : ℕ → ℕ := Nat.rec (Classical.choose (hne 0))
        fun _ prev ↦ Classical.choose (hne prev)
      have hseq_mem : ∀ m, seq m ∈ R' := by
        intro m; cases m with
        | zero => exact (Classical.choose_spec (hne 0)).1
        | succ m => exact (Classical.choose_spec (hne (seq m))).1
      have hseq_mono : StrictMono seq :=
        strictMono_nat_of_lt_succ fun m ↦ (Classical.choose_spec (hne (seq m))).2
      refine ⟨ℕ, inferInstance, inferInstance, inferInstance,
        fun m ↦ ((GammaNSpace.nat (seq m) : L) : OnePoint L),
        fun m ↦ (hseq_mem m).2, ?_⟩
      refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_
      obtain ⟨α, F, hKF⟩ := GammaNSpace.exists_compact_bound hA hK.2
      have hbad : ({m : ℕ | seq m ∈ tower hNSV α ∪ (F : Set ℕ)}).Finite := by
        have hfin : (R' ∩ (tower hNSV α ∪ (F : Set ℕ))).Finite := by
          rw [inter_union_distrib_left]
          exact (hR'ad α).union (F.finite_toSet.inter_of_right R')
        exact (hfin.preimage hseq_mono.injective.injOn).subset fun m hm ↦ ⟨hseq_mem m, hm⟩
      obtain ⟨M, hM⟩ := hbad.bddAbove
      filter_upwards [eventually_ge_atTop (M + 1)] with m hm
      refine Or.inl ⟨GammaNSpace.nat (seq m), fun hmem ↦ ?_, rfl⟩
      have hnot : seq m ∉ tower hNSV α ∪ (F : Set ℕ) := fun h ↦ by
        have hle : m ≤ M := hM h
        omega
      rcases hKF hmem with h1 | ⟨k, hkF, hEq⟩
      · exact hnot (Or.inl (GammaNSpace.nat_mem_basic.1 h1).1)
      · exact hnot (Or.inr ((Sum.inl.inj hEq) ▸ hkF))

theorem not_countablyTightSpace : ¬CountablyTightSpace (Space hMA hNSV) := by
  intro hct
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  let infPt : Space hMA hNSV := (∞ : OnePoint L)
  let S : Set (Space hMA hNSV) := range fun α : OmegaOne ↦ ((GammaNSpace.idx α : L) : OnePoint L)
  have hinf_cl : infPt ∈ closure S := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨K, ⟨_, hKk⟩, hKsub⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hU
    obtain ⟨α, F, hKF⟩ := GammaNSpace.exists_compact_bound hA hKk
    refine ⟨((GammaNSpace.idx (Order.succ α) : L) : OnePoint L),
      hKsub (Or.inl ⟨_, fun hmem ↦ ?_, rfl⟩), Order.succ α, rfl⟩
    rcases hKF hmem with h1 | ⟨_, _, hEq⟩
    · exact (Order.lt_succ α).not_ge (GammaNSpace.idx_mem_basic.1 h1).2
    · exact Sum.inl_ne_inr hEq
  obtain ⟨C, hCS, hCcnt, hinfC⟩ := hct.out S infPt hinf_cl
  let I : Set OmegaOne := {α : OmegaOne | ((GammaNSpace.idx α : L) : OnePoint L) ∈ C}
  have hIcnt : I.Countable := hCcnt.preimage (OnePoint.coe_injective.comp Sum.inr_injective)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hIcnt
  let K : Set L := GammaNSpace.downSet (tower hNSV) β
  have hKk : IsCompact K := GammaNSpace.isCompact_downSet hA β
  have : T2Space L := GammaNSpace.t2Space hA
  have hnhd : (((↑) : L → OnePoint L) '' Kᶜ ∪ {∞} : Set (OnePoint L)) ∈ 𝓝 infPt :=
    OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKk.isClosed, hKk⟩
  obtain ⟨z, hz, hzC⟩ := mem_closure_iff_nhds.1 hinfC _ hnhd
  obtain ⟨α, rfl⟩ := hCS hzC
  rcases hz with ⟨y, hyK, hyEq⟩ | hEq
  · have hy : y = GammaNSpace.idx α := OnePoint.coe_injective hyEq
    subst hy
    exact hyK (GammaNSpace.idx_mem_basic.2 ⟨WithBot.bot_lt_coe α, hβ hzC⟩)
  · exact OnePoint.coe_ne_infty _ hEq

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace (Space hMA hNSV) := by
  intro hhs
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  let S : Set (Space hMA hNSV) := range fun α : OmegaOne ↦ ((GammaNSpace.idx α : L) : OnePoint L)
  have : SeparableSpace S := hhs.out S
  obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense S
  let I : Set OmegaOne := {α : OmegaOne | ∃ e ∈ E, e.val = ((GammaNSpace.idx α : L) : OnePoint L)}
  have hIcnt : I.Countable := by
    have hinj : Injective (fun α : OmegaOne ↦ ((GammaNSpace.idx α : L) : OnePoint L)) :=
      OnePoint.coe_injective.comp Sum.inr_injective
    have hsub : I ⊆ (fun α : OmegaOne ↦ ((GammaNSpace.idx α : L) : OnePoint L)) ⁻¹'
        (Subtype.val '' E) := by
      rintro α ⟨e, heE, heEq⟩; exact ⟨e, heE, heEq⟩
    exact ((hEcnt.image Subtype.val).preimage hinj).mono hsub
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hIcnt
  let γ : OmegaOne := Order.succ β
  let U : Set (Space hMA hNSV) :=
    ((↑) : L → OnePoint L) '' GammaNSpace.basic (tower hNSV) β γ ∅
  have hUpre : ((↑) : L → OnePoint L) ⁻¹' U = GammaNSpace.basic (tower hNSV) β γ ∅ :=
    preimage_image_eq _ OnePoint.coe_injective
  have hUo : IsOpen U :=
    (OnePoint.isOpen_iff_of_notMem (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
      (hUpre ▸ GammaNSpace.isOpen_basic hA β γ ∅)
  have hγ_mem : (⟨((GammaNSpace.idx γ : L) : OnePoint L), γ, rfl⟩ : S) ∈ Subtype.val ⁻¹' U :=
    ⟨GammaNSpace.idx γ,
      GammaNSpace.idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (Order.lt_succ β), le_rfl⟩, rfl⟩
  obtain ⟨e, heU, heE⟩ := hEdense.inter_open_nonempty (Subtype.val ⁻¹' U)
    (hUo.preimage continuous_subtypeVal) ⟨_, hγ_mem⟩
  rcases e.property with ⟨α, hα⟩
  rcases heU with ⟨y, hyB, hyEq⟩
  have hy : y = GammaNSpace.idx α := OnePoint.coe_injective (hyEq.trans hα.symm)
  subst hy
  have hβα : β < α := WithBot.coe_lt_coe.1 (GammaNSpace.idx_mem_basic.1 hyB).1
  have hαβ : α ≤ β := hβ ⟨e, heE, hα.symm⟩
  exact hβα.not_ge hαβ

theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace (Space hMA hNSV) := by
  intro hhp
  have hA := tower_isIncreasing hNSV
  let L := GammaN (tower hNSV)
  -- The subspace `Y = ℕ ∪ {Order.succ α | α : OmegaOne}` is separable with uncountable closed
  -- discrete subset `{Order.succ α | α : OmegaOne}`.
  let Nset : Set (Space hMA hNSV) := range fun n : ℕ ↦ ((GammaNSpace.nat n : L) : OnePoint L)
  let SuccSet : Set (Space hMA hNSV) :=
    range fun α : OmegaOne ↦ ((GammaNSpace.idx (Order.succ α) : L) : OnePoint L)
  let Y : Set (Space hMA hNSV) := Nset ∪ SuccSet
  have : ParacompactSpace Y := hhp.out Y
  have hYsep : SeparableSpace Y := by
    let D : Set Y := {y : Y | y.val ∈ Nset}
    refine ⟨⟨D, ?_, ?_⟩⟩
    · have hNcnt : Nset.Countable := countable_range _
      exact hNcnt.preimage Subtype.val_injective
    · rw [dense_iff_inter_open]
      rintro U hUo ⟨⟨x, hxY⟩, hxU⟩
      rw [isOpen_induced_iff] at hUo
      obtain ⟨V, hVo, rfl⟩ := hUo
      rcases hxY with ⟨n, rfl⟩ | ⟨α, rfl⟩
      · exact ⟨⟨((GammaNSpace.nat n : L) : OnePoint L), Or.inl ⟨n, rfl⟩⟩, hxU, ⟨n, rfl⟩⟩
      · have hV' : IsOpen (((↑) : L → OnePoint L) ⁻¹' V) := hVo.preimage OnePoint.continuous_coe
        obtain ⟨z, hzV, n, rfl⟩ :=
          (GammaNSpace.dense_range_nat hA).inter_open_nonempty _ hV'
            ⟨GammaNSpace.idx (Order.succ α), hxU⟩
        exact ⟨⟨((GammaNSpace.nat n : L) : OnePoint L), Or.inl ⟨n, rfl⟩⟩, hzV, ⟨n, rfl⟩⟩
  let Lsub : Set Y := {y : Y | y.val ∈ SuccSet}
  have hLclosed : IsClosed Lsub := by
    have hcomp : Lsubᶜ = Subtype.val ⁻¹' Nset := by
      ext ⟨x, hxY⟩
      simp only [mem_compl_iff, mem_ofPred_eq, mem_preimage, Lsub]
      constructor
      · intro hnot
        exact hxY.resolve_right hnot
      · rintro ⟨n, rfl⟩ ⟨α, hEq⟩
        exact Sum.inl_ne_inr (OnePoint.coe_injective hEq.symm)
    rw [← isOpen_compl_iff, hcomp]
    have hNopen : IsOpen Nset := by
      have hNpre : ((↑) : L → OnePoint L) ⁻¹' Nset = range GammaNSpace.nat := by
        ext x
        simp only [mem_range, Nset]
        exact ⟨fun ⟨n, h⟩ ↦ ⟨n, OnePoint.coe_injective h⟩, fun ⟨n, h⟩ ↦ ⟨n, congrArg _ h⟩⟩
      refine (OnePoint.isOpen_iff_of_notMem
        (by rintro ⟨n, h⟩; exact OnePoint.coe_ne_infty _ h)).2 ?_
      rw [hNpre, ← image_univ]
      exact GammaNSpace.isOpen_image_nat hA univ
    exact hNopen.preimage continuous_subtypeVal
  have hLdisc : DiscreteTopology Lsub := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨⟨x, hxY⟩, ⟨α, hxα⟩⟩
    let U : Set (Space hMA hNSV) :=
      ((↑) : L → OnePoint L) '' GammaNSpace.basic (tower hNSV) α (Order.succ α) ∅
    have hUpre : ((↑) : L → OnePoint L) ⁻¹' U = GammaNSpace.basic (tower hNSV) α (Order.succ α) ∅ :=
      preimage_image_eq _ OnePoint.coe_injective
    have hUo : IsOpen U :=
      (OnePoint.isOpen_iff_of_notMem (by rintro ⟨_, _, h⟩; exact OnePoint.coe_ne_infty _ h)).2
        (hUpre ▸ GammaNSpace.isOpen_basic hA α (Order.succ α) ∅)
    rw [isOpen_induced_iff]
    refine ⟨Subtype.val ⁻¹' U, hUo.preimage continuous_subtypeVal, ?_⟩
    ext ⟨⟨z, hzY⟩, ⟨β, hzβ⟩⟩
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · rintro ⟨y, hyB, hyEq⟩
      have hy : y = GammaNSpace.idx (Order.succ β) := OnePoint.coe_injective (hyEq.trans hzβ.symm)
      subst hy
      have h1 := GammaNSpace.idx_mem_basic.1 hyB
      have hαβ : α < Order.succ β := WithBot.coe_lt_coe.1 h1.1
      have hβα : Order.succ β ≤ Order.succ α := h1.2
      have hle1 : Order.succ α ≤ Order.succ β := Order.succ_le_of_lt hαβ
      have hzx : z = x := by
        have hz' : z = ((GammaNSpace.idx (Order.succ β) : L) : OnePoint L) := hzβ.symm
        have hx' : x = ((GammaNSpace.idx (Order.succ α) : L) : OnePoint L) := hxα.symm
        rw [hz', hx']
        exact congrArg (fun γ ↦ ((GammaNSpace.idx γ : L) : OnePoint L)) (le_antisymm hβα hle1)
      exact Subtype.ext (Subtype.ext hzx)
    · intro hEq
      have hzx : z = x := congrArg (fun p : Lsub ↦ p.val.val) hEq
      have hsucc : Order.succ β = Order.succ α :=
        Sum.inr_injective (OnePoint.coe_injective (hzβ.trans (hzx.trans hxα.symm)))
      have hz_eq : z = (((GammaNSpace.idx (Order.succ α) : L) : OnePoint L) : Space hMA hNSV) := by
        have hz' : z = (((GammaNSpace.idx (Order.succ β) : L) : OnePoint L) : Space hMA hNSV) :=
          hzβ.symm
        rw [hz', hsucc]
      rw [hz_eq]
      exact ⟨GammaNSpace.idx (Order.succ α),
        GammaNSpace.idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 (Order.lt_succ α), le_rfl⟩, rfl⟩
  have hLcnt : Lsub.Countable :=
    MrowkaQSetConstruction.countable_of_closed_discrete_of_separable_paracompact hLclosed hLdisc
  have hΩcnt : (univ : Set OmegaOne).Countable := by
    let f : OmegaOne → Y := fun α ↦
      ⟨((GammaNSpace.idx (Order.succ α) : L) : OnePoint L), Or.inr ⟨α, rfl⟩⟩
    have hf_inj : Injective f := fun α β h ↦ by
      have h1 : Order.succ α = Order.succ β :=
        Sum.inr_injective (OnePoint.coe_injective (congrArg Subtype.val h))
      exact Order.succ_injective h1
    have hsub : (univ : Set OmegaOne) ⊆ f ⁻¹' Lsub := fun α _ ↦ ⟨α, rfl⟩
    exact (hLcnt.preimage hf_inj).mono hsub
  have hΩcard : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  have hle : #OmegaOne ≤ ℵ₀ :=
    Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hΩcnt)
  rw [hΩcard] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

end Properties

end NsvGammaNCompact

/-! ## Section 5: NSV Theorem 1.1 under `OCA` -/

namespace CompactHausdorff

open OrdinalCombinatorics GammaNSpace

section OcaGammaN

private abbrev Bool3 := Bool × Bool × Bool

private abbrev CodeSpace := ℕ → Bool3

private instance instMetricSpaceCodeSpace : MetricSpace CodeSpace :=
  PiNat.metricSpaceOfDiscreteUniformity (E := fun _ : ℕ ↦ Bool3)
    (fun _ ↦ DiscreteUniformity.eq_principal_setRelId Bool3)

private instance instSeparableSpaceCodeSpace : SeparableSpace CodeSpace := by
  have : SecondCountableTopology CodeSpace := inferInstance
  infer_instance

private abbrev NSVTriple :=
  {t : OmegaOne × OmegaOne × OmegaOne // t.1 < t.2.1 ∧ t.2.1 < t.2.2}

private def tripleU (A : OmegaOne → Set ℕ) (t : NSVTriple) : Set ℕ :=
  A t.val.1 ∩ A t.val.2.1 ∩ A t.val.2.2

private def tripleV (A : OmegaOne → Set ℕ) (t : NSVTriple) : Set ℕ :=
  A t.val.2.1 ∩ A t.val.2.2

private def tripleW (A : OmegaOne → Set ℕ) (t : NSVTriple) : Set ℕ :=
  A t.val.2.2

private def tripleCode (A : OmegaOne → Set ℕ) (t : NSVTriple) : CodeSpace :=
  open Classical in
  fun n ↦ (decide (n ∈ tripleU A t), decide (n ∈ tripleV A t), decide (n ∈ tripleW A t))

private lemma tripleCode_injective {A : OmegaOne → Set ℕ} (hA : IsIncreasingOmega1Tower A) :
    Injective (tripleCode A) := by
  classical
  intro t₁ t₂ h
  have hU : tripleU A t₁ = tripleU A t₂ := by
    ext n
    have := congrArg (fun f : CodeSpace ↦ (f n).1) h
    simpa only [tripleCode, decide_eq_decide] using this
  have hV : tripleV A t₁ = tripleV A t₂ := by
    ext n
    have := congrArg (fun f : CodeSpace ↦ (f n).2.1) h
    simpa only [tripleCode, decide_eq_decide] using this
  have hW : tripleW A t₁ = tripleW A t₂ := by
    ext n
    have := congrArg (fun f : CodeSpace ↦ (f n).2.2) h
    simpa only [tripleCode, decide_eq_decide] using this
  have heq_of_symmDiff_fin : ∀ {α β : OmegaOne}, (A α \ A β).Finite → (A β \ A α).Finite → α = β :=
    fun {α β} h1 h2 ↦ by
      rcases lt_trichotomy α β with hlt | rfl | hgt
      · exact False.elim ((hA.2 α β hlt).2 h2)
      · rfl
      · exact False.elim ((hA.2 β α hgt).2 h1)
  have hμ : t₁.val.2.2 = t₂.val.2.2 := by
    apply heq_of_symmDiff_fin
    · change (tripleW A t₁ \ tripleW A t₂).Finite; rw [hW]; simp only [_root_.sdiff_self,
        bot_eq_empty, finite_empty]
    · change (tripleW A t₂ \ tripleW A t₁).Finite; rw [hW]; simp only [_root_.sdiff_self,
        bot_eq_empty, finite_empty]
  have hη : t₁.val.2.1 = t₂.val.2.1 := by
    have hVfin₁ : (A t₁.val.2.1 \ tripleV A t₁).Finite :=
      (hA.2 t₁.val.2.1 t₁.val.2.2 t₁.property.2).1.subset
        fun n ⟨h1, h2⟩ ↦ ⟨h1, fun h3 ↦ h2 ⟨h1, h3⟩⟩
    have hVfin₂ : (A t₂.val.2.1 \ tripleV A t₂).Finite :=
      (hA.2 t₂.val.2.1 t₂.val.2.2 t₂.property.2).1.subset
        fun n ⟨h1, h2⟩ ↦ ⟨h1, fun h3 ↦ h2 ⟨h1, h3⟩⟩
    apply heq_of_symmDiff_fin
    · exact hVfin₁.subset fun n ⟨h1, h2⟩ ↦ ⟨h1, fun h3 ↦ h2 (hV ▸ h3).1⟩
    · exact hVfin₂.subset fun n ⟨h1, h2⟩ ↦ ⟨h1, fun h3 ↦ h2 (hV.symm ▸ h3).1⟩
  have hξ : t₁.val.1 = t₂.val.1 := by
    have hUfin₁ : (A t₁.val.1 \ tripleU A t₁).Finite :=
      ((hA.2 t₁.val.1 t₁.val.2.1 t₁.property.1).1.union
        (hA.2 t₁.val.1 t₁.val.2.2 (t₁.property.1.trans t₁.property.2)).1).subset
        fun n ⟨h1, h2⟩ ↦ by
          by_cases hη' : n ∈ A t₁.val.2.1
          · exact Or.inr ⟨h1, fun hμ' ↦ h2 ⟨⟨h1, hη'⟩, hμ'⟩⟩
          · exact Or.inl ⟨h1, hη'⟩
    have hUfin₂ : (A t₂.val.1 \ tripleU A t₂).Finite :=
      ((hA.2 t₂.val.1 t₂.val.2.1 t₂.property.1).1.union
        (hA.2 t₂.val.1 t₂.val.2.2 (t₂.property.1.trans t₂.property.2)).1).subset
        fun n ⟨h1, h2⟩ ↦ by
          by_cases hη' : n ∈ A t₂.val.2.1
          · exact Or.inr ⟨h1, fun hμ' ↦ h2 ⟨⟨h1, hη'⟩, hμ'⟩⟩
          · exact Or.inl ⟨h1, hη'⟩
    apply heq_of_symmDiff_fin
    · exact hUfin₁.subset fun n ⟨h1, h2⟩ ↦ ⟨h1, fun h3 ↦ h2 (hU ▸ h3).1.1⟩
    · exact hUfin₂.subset fun n ⟨h1, h2⟩ ↦ ⟨h1, fun h3 ↦ h2 (hU.symm ▸ h3).1.1⟩
  exact Subtype.ext (Prod.ext hξ (Prod.ext hη hμ))

private def ocaEdge (p q : CodeSpace) : Prop :=
  (∃ n : ℕ, (p n).2.1 = true ∧ (p n).1 = false ∧ (q n).2.2 = true ∧ (q n).2.1 = false) ∧
  (∃ m : ℕ, (q m).1 = true ∧ (p m).2.2 = false)

private lemma isOpen_ocaEdge : IsOpen {pq : CodeSpace × CodeSpace | ocaEdge pq.1 pq.2} := by
  have h1 : IsOpen {pq : CodeSpace × CodeSpace |
      ∃ n : ℕ, (pq.1 n).2.1 = true ∧ (pq.1 n).1 = false ∧
        (pq.2 n).2.2 = true ∧ (pq.2 n).2.1 = false} := by
    have hEq : {pq : CodeSpace × CodeSpace |
        ∃ n : ℕ, (pq.1 n).2.1 = true ∧ (pq.1 n).1 = false ∧
          (pq.2 n).2.2 = true ∧ (pq.2 n).2.1 = false} =
        ⋃ n : ℕ, {pq : CodeSpace × CodeSpace | (pq.1 n).2.1 = true} ∩
          {pq : CodeSpace × CodeSpace | (pq.1 n).1 = false} ∩
          {pq : CodeSpace × CodeSpace | (pq.2 n).2.2 = true} ∩
          {pq : CodeSpace × CodeSpace | (pq.2 n).2.1 = false} := by
      ext pq; simp only [mem_ofPred_eq, mem_iUnion, mem_inter_iff, and_assoc]
    rw [hEq]
    refine isOpen_iUnion fun n ↦ IsOpen.inter (IsOpen.inter (IsOpen.inter ?_ ?_) ?_) ?_
    · exact (isOpen_discrete {true}).preimage
        ((continuous_fst.comp continuous_snd).comp ((continuous_apply n).comp continuous_fst))
    · exact (isOpen_discrete {false}).preimage
        (continuous_fst.comp ((continuous_apply n).comp continuous_fst))
    · exact (isOpen_discrete {true}).preimage
        ((continuous_snd.comp continuous_snd).comp ((continuous_apply n).comp continuous_snd))
    · exact (isOpen_discrete {false}).preimage
        ((continuous_fst.comp continuous_snd).comp ((continuous_apply n).comp continuous_snd))
  have h2 : IsOpen {pq : CodeSpace × CodeSpace |
      ∃ m : ℕ, (pq.2 m).1 = true ∧ (pq.1 m).2.2 = false} := by
    have hEq : {pq : CodeSpace × CodeSpace |
        ∃ m : ℕ, (pq.2 m).1 = true ∧ (pq.1 m).2.2 = false} =
        ⋃ m : ℕ, {pq : CodeSpace × CodeSpace | (pq.2 m).1 = true} ∩
          {pq : CodeSpace × CodeSpace | (pq.1 m).2.2 = false} := by
      ext pq; simp only [mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    rw [hEq]
    refine isOpen_iUnion fun m ↦ IsOpen.inter ?_ ?_
    · exact (isOpen_discrete {true}).preimage
        (continuous_fst.comp ((continuous_apply m).comp continuous_snd))
    · exact (isOpen_discrete {false}).preimage
        ((continuous_snd.comp continuous_snd).comp ((continuous_apply m).comp continuous_fst))
  exact h1.inter h2

private lemma oca_finite_nat_diff_open {A : OmegaOne → Set ℕ} (hA : IsIncreasingOmega1Tower A)
    (ξ : WithBot OmegaOne) (α : OmegaOne) {U : Set (GammaN A)} (hUo : IsOpen U)
    (hsub : basic A ξ α ∅ \ U ⊆ range nat) :
    ({n : ℕ | nat n ∈ basic A ξ α ∅ \ U}).Finite := by
  classical
  have hcomp : IsCompact (basic A ξ α ∅ \ U) := (isCompact_basic hA _ _ _).diff hUo
  have hopen : ∀ x : GammaN A, IsOpen (if ∃ n, x = nat n then {x} else ∅) := by
    intro x; split_ifs with h
    · obtain ⟨n, rfl⟩ := h; exact isOpen_singleton_nat hA n
    · exact isOpen_empty
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover _ hopen fun x hx ↦ by
    obtain ⟨n, rfl⟩ := hsub hx
    refine mem_iUnion.2 ⟨nat n, ?_⟩
    simp only [nat_inj, exists_eq', ↓reduceIte, mem_singleton_iff]
  have hfin : (basic A ξ α ∅ \ U).Finite := by
    refine (t.finite_toSet).subset fun x hx ↦ ?_
    obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.1 (ht hx)
    split_ifs at hxy with hy
    · rw [mem_singleton_iff.1 hxy]; exact hyt
    · exact hxy.elim
  exact hfin.preimage nat_injective.injOn

private lemma oca_half1_fix_countable {A : OmegaOne → Set ℕ} (hA : IsIncreasingOmega1Tower A)
    {H : Set (range (tripleCode A))}
    (hHhom : ∀ x ∈ H, ∀ y ∈ H, x ≠ y →
      ocaEdge x.val y.val ∨ ocaEdge y.val x.val)
    (ξ : OmegaOne) :
    ({t : NSVTriple | (⟨tripleCode A t, t, rfl⟩ : range (tripleCode A)) ∈ H ∧
      t.val.1 = ξ}).Countable := by
  classical
  let S : Set CodeSpace := range (tripleCode A)
  let Tξ : Set NSVTriple := {t | (⟨tripleCode A t, t, rfl⟩ : S) ∈ H ∧ t.val.1 = ξ}
  change Tξ.Countable
  by_contra hunc
  have hM : ∀ t : Tξ, ∃ M : ℕ, A ξ \ A t.val.val.2.2 ⊆ Finset.range M := fun t ↦ by
    have hlt : ξ < t.val.val.2.2 :=
      t.property.2 ▸ (t.val.property.1.trans t.val.property.2)
    have hfin : (A ξ \ A t.val.val.2.2).Finite := (hA.2 ξ _ hlt).1
    exact ⟨hfin.toFinset.sup id + 1, fun n hn ↦
      Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := id) (hfin.mem_toFinset.2 hn)))⟩
  choose M hMspec using hM
  have hcov : Tξ = ⋃ K : ℕ, {t : NSVTriple | ∃ ht : t ∈ Tξ, M ⟨t, ht⟩ ≤ K} := by
    ext t
    simp only [mem_iUnion, mem_ofPred_eq]
    exact ⟨fun ht ↦ ⟨M ⟨t, ht⟩, ht, le_rfl⟩, fun ⟨_, ht, _⟩ ↦ ht⟩
  have hexK : ∃ K : ℕ, ¬({t : NSVTriple | ∃ ht : t ∈ Tξ, M ⟨t, ht⟩ ≤ K}).Countable := by
    by_contra hall
    push Not at hall
    exact hunc (hcov ▸ countable_iUnion hall)
  obtain ⟨K, hKunc⟩ := hexK
  let TK : Set NSVTriple := {t : NSVTriple | ∃ ht : t ∈ Tξ, M ⟨t, ht⟩ ≤ K}
  let pref : NSVTriple → (Fin K → Bool3) := fun t i ↦ tripleCode A t i.val
  have hcov2 : TK = ⋃ g : Fin K → Bool3, {t ∈ TK | pref t = g} := by ext t; simp only [mem_iUnion,
      mem_ofPred_eq, exists_and_left, ↓existsAndEq, and_true]
  have hex_g : ∃ g : Fin K → Bool3, ¬({t ∈ TK | pref t = g}).Countable := by
    by_contra hall
    push Not at hall
    exact hKunc (by change TK.Countable; rw [hcov2]; exact countable_iUnion hall)
  obtain ⟨g, hgunc⟩ := hex_g
  have hnot_sub : ¬({t ∈ TK | pref t = g}).Subsingleton := fun hs ↦ hgunc hs.countable
  rw [Set.not_subsingleton_iff] at hnot_sub
  obtain ⟨t₁, ⟨⟨ht₁ξ, hM₁⟩, hpref₁⟩, t₂, ⟨⟨ht₂ξ, hM₂⟩, hpref₂⟩, hne⟩ := hnot_sub
  have hcode_ne : (⟨tripleCode A t₁, t₁, rfl⟩ : S) ≠ ⟨tripleCode A t₂, t₂, rfl⟩ := fun h ↦
    hne (tripleCode_injective hA (congrArg Subtype.val h))
  have hedge := hHhom _ ht₁ξ.1 _ ht₂ξ.1 hcode_ne
  have hno_u_diff_w : ∀ s₁ s₂ : NSVTriple, s₁.val.1 = ξ → s₂.val.1 = ξ →
      (A ξ \ A s₁.val.2.2 ⊆ Finset.range K) → pref s₁ = pref s₂ →
      ∀ m, ¬((tripleCode A s₂ m).1 = true ∧ (tripleCode A s₁ m).2.2 = false) := by
    intro s₁ s₂ _ hs₂ hs₁K hpr m ⟨hm1, hm2⟩
    have hmu : m ∈ tripleU A s₂ := by simpa only [tripleCode, decide_eq_true_eq] using hm1
    have hmw : m ∉ tripleW A s₁ := by simpa only [tripleCode, decide_eq_false_iff_not] using hm2
    have hmξ : m ∈ A ξ := hs₂ ▸ hmu.1.1
    have hmK : m < K := Finset.mem_range.1 (hs₁K ⟨hmξ, hmw⟩)
    have hm1' : (tripleCode A s₁ m).1 = true := by
      change (pref s₁ ⟨m, hmK⟩).1 = true
      rw [hpr]
      exact hm1
    have hmu₁ : m ∈ tripleU A s₁ := by simpa only [tripleCode, decide_eq_true_eq] using hm1'
    exact hmw hmu₁.2
  have hK₁ : A ξ \ A t₁.val.2.2 ⊆ Finset.range K :=
    (hMspec ⟨t₁, ht₁ξ⟩).trans (Finset.range_mono hM₁)
  have hK₂ : A ξ \ A t₂.val.2.2 ⊆ Finset.range K :=
    (hMspec ⟨t₂, ht₂ξ⟩).trans (Finset.range_mono hM₂)
  rcases hedge with ⟨_, m, hm1, hm2⟩ | ⟨_, m, hm1, hm2⟩
  · exact hno_u_diff_w t₁ t₂ ht₁ξ.2 ht₂ξ.2 hK₁ (hpref₁.trans hpref₂.symm) m ⟨hm1, hm2⟩
  · exact hno_u_diff_w t₂ t₁ ht₂ξ.2 ht₁ξ.2 hK₂ (hpref₂.trans hpref₁.symm) m ⟨hm1, hm2⟩

private lemma oca_half1_contradiction {A : OmegaOne → Set ℕ} (hA : IsIncreasingOmega1Tower A)
    (hCN : CompletelyNormalSpace (GammaN A))
    {H : Set (range (tripleCode A))} (hHunc : ¬H.Countable)
    (hHhom : ∀ x ∈ H, ∀ y ∈ H, x ≠ y →
      ocaEdge x.val y.val ∨ ocaEdge y.val x.val) : False := by
  classical
  let S : Set CodeSpace := range (tripleCode A)
  let T_H : Set NSVTriple := {t | (⟨tripleCode A t, t, rfl⟩ : S) ∈ H}
  have hTH_unc : ¬T_H.Countable := by
    intro hcnt
    apply hHunc
    have hsub : H ⊆ (fun t : NSVTriple ↦ (⟨tripleCode A t, t, rfl⟩ : S)) '' T_H := by
      rintro ⟨x, t, rfl⟩ hxH; exact ⟨t, hxH, rfl⟩
    exact (hcnt.image _).mono hsub
  have hex_gt : ∀ γ : OmegaOne, ∃ t ∈ T_H, γ < t.val.1 := by
    intro γ
    by_contra hall
    push Not at hall
    have hIic : (Iic γ).Countable := by
      have : Iic γ = insert γ (Iio γ) := by ext β; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]
      rw [this]; exact (OmegaOne.countable_Iio γ).insert γ
    have hsub : T_H ⊆ ⋃ ξ ∈ Iic γ, {t ∈ T_H | t.val.1 = ξ} := fun t ht ↦
      mem_iUnion₂.2 ⟨t.val.1, hall t ht, ht, rfl⟩
    exact hTH_unc ((hIic.biUnion fun ξ _ ↦ oca_half1_fix_countable hA hHhom ξ).mono hsub)
  let recStep (α : OmegaOne) (f : ∀ β < α, NSVTriple) : NSVTriple :=
    let Sprev : Set OmegaOne := range fun β : Iio α ↦ (f β.val β.property).val.2.2
    let γ : OmegaOne := if h : BddAbove Sprev then Classical.choose h else ⊥
    Classical.choose (hex_gt γ)
  let seq : OmegaOne → NSVTriple := wellFounded_lt.fix recStep
  have hseq_eq : ∀ α, seq α = recStep α (fun β _ ↦ seq β) := fun α ↦
    wellFounded_lt.fix_eq recStep α
  have hseq_mem : ∀ α, seq α ∈ T_H := fun α ↦ by
    rw [hseq_eq α]; exact (Classical.choose_spec (hex_gt _)).1
  have hseq_sep : ∀ {β α : OmegaOne}, β < α → (seq β).val.2.2 < (seq α).val.1 := by
    intro β α hβα
    rw [hseq_eq α]; dsimp only [recStep]
    have hbdd : BddAbove (range fun δ : Iio α ↦ (seq δ.val).val.2.2) := by
      have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
      exact OmegaOne.bddAbove_of_countable (countable_range _)
    simp only [hbdd, ↓reduceDIte]
    have hle : (seq β).val.2.2 ≤ Classical.choose hbdd :=
      Classical.choose_spec hbdd ⟨⟨β, hβα⟩, rfl⟩
    exact hle.trans_lt (Classical.choose_spec (hex_gt (Classical.choose hbdd))).2
  have hseq_inj : Injective seq := fun α β h ↦ by
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · have h1 := hseq_sep hlt; rw [h] at h1
      exact False.elim ((h1.trans ((seq β).property.1.trans (seq β).property.2)).false)
    · rfl
    · have h1 := hseq_sep hgt; rw [h] at h1
      exact False.elim ((h1.trans ((seq β).property.1.trans (seq β).property.2)).false)
  let E : Set (GammaN A) := ⋃ α : OmegaOne, idx '' Ioc (seq α).val.1 (seq α).val.2.1
  let F : Set (GammaN A) := ⋃ α : OmegaOne, idx '' Ioc (seq α).val.2.1 (seq α).val.2.2
  have hEF : Disjoint (closure E) F := by
    rw [disjoint_left]
    rintro _ hxcl ⟨_, ⟨α, rfl⟩, γ, ⟨hη, hμ⟩, rfl⟩
    have hnhd : basic A (seq α).val.2.1 γ ∅ ∈ 𝓝 (idx γ : GammaN A) :=
      (isOpen_basic hA _ _ _).mem_nhds (idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hη, le_rfl⟩)
    obtain ⟨z, hzB, hzE⟩ := mem_closure_iff_nhds.1 hxcl _ hnhd
    obtain ⟨_, ⟨β, rfl⟩, δ, ⟨hξβ, hηβ⟩, rfl⟩ := hzE
    have hδ := idx_mem_basic.1 hzB
    have h1 : (seq α).val.2.1 < δ := WithBot.coe_lt_coe.1 hδ.1
    rcases lt_trichotomy β α with hlt | rfl | hgt
    · exact (hηβ.trans_lt ((seq β).property.2.trans
        ((hseq_sep hlt).trans (seq α).property.1))).asymm h1
    · exact h1.not_ge hηβ
    · exact (hδ.2.trans_lt (hμ.trans_lt (hseq_sep hgt))).asymm hξβ
  have hFE : Disjoint E (closure F) := by
    rw [disjoint_left]
    rintro _ ⟨_, ⟨α, rfl⟩, γ, ⟨hξ, hη⟩, rfl⟩ hxcl
    have hnhd : basic A (seq α).val.1 γ ∅ ∈ 𝓝 (idx γ : GammaN A) :=
      (isOpen_basic hA _ _ _).mem_nhds (idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hξ, le_rfl⟩)
    obtain ⟨z, hzB, hzF⟩ := mem_closure_iff_nhds.1 hxcl _ hnhd
    obtain ⟨_, ⟨β, rfl⟩, δ, ⟨hηβ, hμβ⟩, rfl⟩ := hzF
    have hδ := idx_mem_basic.1 hzB
    have h1 : (seq α).val.1 < δ := WithBot.coe_lt_coe.1 hδ.1
    rcases lt_trichotomy β α with hlt | rfl | hgt
    · exact (hμβ.trans_lt (hseq_sep hlt)).asymm h1
    · exact (hδ.2.trans hη).not_gt hηβ
    · exact (hδ.2.trans_lt (hη.trans_lt ((seq α).property.2.trans (hseq_sep hgt)))).asymm
        ((seq β).property.1.trans hηβ)
  obtain ⟨U, V, hUo, hVo, hEU, hFV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hEF hFE)
  have hU_bound : ∀ α : OmegaOne, ∃ k : ℕ,
      ∀ n ∈ tripleV A (seq α) \ tripleU A (seq α), k ≤ n → nat n ∈ U := fun α ↦ by
    have hfin := oca_finite_nat_diff_open hA (seq α).val.1 (seq α).val.2.1 hUo <| by
      rintro (n | γ) ⟨hxK, hxnotU⟩
      · exact ⟨n, rfl⟩
      · have hγ := idx_mem_basic.1 hxK
        exact (hxnotU (hEU (mem_iUnion.2 ⟨α, γ, ⟨WithBot.coe_lt_coe.1 hγ.1, hγ.2⟩, rfl⟩))).elim
    refine ⟨hfin.toFinset.sup id + 1, fun n ⟨hnV, hnU⟩ hkn ↦ ?_⟩
    have hnK : nat n ∈ basic A (seq α).val.1 (seq α).val.2.1 ∅ :=
      nat_mem_basic.2 ⟨hnV.1, fun h ↦ hnU ⟨⟨h, hnV.1⟩, hnV.2⟩, by simp⟩
    by_contra hnotU
    have hle : n ≤ hfin.toFinset.sup id :=
      Finset.le_sup (f := id) (hfin.mem_toFinset.2 ⟨hnK, hnotU⟩)
    omega
  have hV_bound : ∀ α : OmegaOne, ∃ m : ℕ,
      ∀ n ∈ tripleW A (seq α) \ tripleV A (seq α), m ≤ n → nat n ∈ V := fun α ↦ by
    have hfin := oca_finite_nat_diff_open hA (seq α).val.2.1 (seq α).val.2.2 hVo <| by
      rintro (n | γ) ⟨hxK, hxnotV⟩
      · exact ⟨n, rfl⟩
      · have hγ := idx_mem_basic.1 hxK
        exact (hxnotV (hFV (mem_iUnion.2 ⟨α, γ, ⟨WithBot.coe_lt_coe.1 hγ.1, hγ.2⟩, rfl⟩))).elim
    refine ⟨hfin.toFinset.sup id + 1, fun n ⟨hnW, hnV⟩ hmn ↦ ?_⟩
    have hnK : nat n ∈ basic A (seq α).val.2.1 (seq α).val.2.2 ∅ :=
      nat_mem_basic.2 ⟨hnW, fun h ↦ hnV ⟨h, hnW⟩, by simp⟩
    by_contra hnotV
    have hle : n ≤ hfin.toFinset.sup id :=
      Finset.le_sup (f := id) (hfin.mem_toFinset.2 ⟨hnK, hnotV⟩)
    omega
  choose kOf hkOf using hU_bound
  choose mOf hmOf using hV_bound
  have hΩunc : ¬(univ : Set OmegaOne).Countable := by
    intro hcnt
    have hΩcard : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
    have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hcnt)
    rw [hΩcard] at hle
    exact (Cardinal.aleph0_lt_aleph_one).not_ge hle
  have hcovK : (univ : Set OmegaOne) = ⋃ K : ℕ, {α : OmegaOne | kOf α ≤ K ∧ mOf α ≤ K} := by
    ext α; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]
    exact ⟨max (kOf α) (mOf α), le_max_left _ _, le_max_right _ _⟩
  have hexK : ∃ K : ℕ, ¬({α : OmegaOne | kOf α ≤ K ∧ mOf α ≤ K}).Countable := by
    by_contra hall; push Not at hall; exact hΩunc (hcovK ▸ countable_iUnion hall)
  obtain ⟨K, hKunc⟩ := hexK
  let ΩK : Set OmegaOne := {α : OmegaOne | kOf α ≤ K ∧ mOf α ≤ K}
  let pref : OmegaOne → (Fin K → Bool3) := fun α i ↦ tripleCode A (seq α) i.val
  have hcov_g : ΩK = ⋃ g : Fin K → Bool3, {α ∈ ΩK | pref α = g} := by ext α; simp only [mem_iUnion,
      mem_ofPred_eq, exists_and_left, ↓existsAndEq, and_true]
  have hex_g : ∃ g : Fin K → Bool3, ¬({α ∈ ΩK | pref α = g}).Countable := by
    by_contra hall; push Not at hall
    exact hKunc (by change ΩK.Countable; rw [hcov_g]; exact countable_iUnion hall)
  obtain ⟨g, hgunc⟩ := hex_g
  have hnot_sub : ¬({α ∈ ΩK | pref α = g}).Subsingleton := fun hs ↦ hgunc hs.countable
  rw [Set.not_subsingleton_iff] at hnot_sub
  obtain ⟨α, ⟨⟨hkα, hmα⟩, hprα⟩, β, ⟨⟨hkβ, hmβ⟩, hprβ⟩, hαβ⟩ := hnot_sub
  have hcode_ne : (⟨tripleCode A (seq α), seq α, rfl⟩ : S) ≠
      ⟨tripleCode A (seq β), seq β, rfl⟩ := fun h ↦
    hαβ (hseq_inj (tripleCode_injective hA (congrArg Subtype.val h)))
  have hedge := hHhom _ (hseq_mem α) _ (hseq_mem β) hcode_ne
  have hkill : ∀ γ δ : OmegaOne, kOf γ ≤ K → mOf δ ≤ K → pref γ = pref δ →
      ¬ocaEdge (tripleCode A (seq γ)) (tripleCode A (seq δ)) := by
    intro γ δ hkγ hmδ hpr ⟨⟨n, h1, h2, h3, h4⟩, _⟩
    have hnVγ : n ∈ tripleV A (seq γ) := by simpa only [tripleCode, decide_eq_true_eq] using h1
    have hnUγ : n ∉ tripleU A (seq γ) := by simpa only [tripleCode,
        decide_eq_false_iff_not] using h2
    have hnWδ : n ∈ tripleW A (seq δ) := by simpa only [tripleCode, decide_eq_true_eq] using h3
    have hnVδ : n ∉ tripleV A (seq δ) := by simpa only [tripleCode,
        decide_eq_false_iff_not] using h4
    have hKn : K ≤ n := by
      by_contra hlt
      have hnK : n < K := lt_of_not_ge hlt
      have h1' : (tripleCode A (seq δ) n).2.1 = true := by
        change (pref δ ⟨n, hnK⟩).2.1 = true; rw [← hpr]; exact h1
      rw [h4] at h1'; exact Bool.false_ne_true h1'
    exact disjoint_left.1 hUV (hkOf γ n ⟨hnVγ, hnUγ⟩ (hkγ.trans hKn))
      (hmOf δ n ⟨hnWδ, hnVδ⟩ (hmδ.trans hKn))
  rcases hedge with h1 | h2
  · exact hkill α β hkα hmβ (hprα.trans hprβ.symm) h1
  · exact hkill β α hkβ hmα (hprβ.trans hprα.symm) h2

private lemma oca_half2_contradiction {A : OmegaOne → Set ℕ} (hA : IsIncreasingOmega1Tower A)
    (C : ℕ → Set (range (tripleCode A))) (hCcov : ⋃ k, C k = Set.univ)
    (hChom : ∀ k, ∀ x ∈ C k, ∀ y ∈ C k, x ≠ y →
      ¬(ocaEdge x.val y.val ∨ ocaEdge y.val x.val)) : False := by
  classical
  let S : Set CodeSpace := range (tripleCode A)
  let T_k (k : ℕ) : Set NSVTriple := {t | (⟨tripleCode A t, t, rfl⟩ : S) ∈ C k}
  have hT_cov : ∀ t : NSVTriple, ∃ k : ℕ, t ∈ T_k k := fun t ↦ by
    have : (⟨tripleCode A t, t, rfl⟩ : S) ∈ ⋃ k, C k := hCcov.symm ▸ mem_univ _
    obtain ⟨k, hk⟩ := mem_iUnion.1 this
    exact ⟨k, hk⟩
  let L (k : ℕ) : Set ℕ := ⋃ t ∈ T_k k, (tripleV A t \ tripleU A t)
  have hα_ex : ∀ k : ℕ, ∃ α : OmegaOne,
      ∀ n ∈ L k, ∃ t ∈ T_k k, t.val.2.2 < α ∧ n ∈ tripleV A t \ tripleU A t := by
    intro k
    have hpick : ∀ n : L k, ∃ t ∈ T_k k, n.val ∈ tripleV A t \ tripleU A t := fun n ↦ by
      obtain ⟨t, ht, hnt⟩ := mem_iUnion₂.1 n.property
      exact ⟨t, ht, hnt⟩
    choose tOf htOf hnOf using hpick
    obtain ⟨β, hβ⟩ :=
      OmegaOne.bddAbove_of_countable (countable_range fun n : L k ↦ (tOf n).val.2.2)
    refine ⟨Order.succ β, fun n hn ↦ ⟨tOf ⟨n, hn⟩, htOf ⟨n, hn⟩, ?_, hnOf ⟨n, hn⟩⟩⟩
    exact (hβ ⟨⟨n, hn⟩, rfl⟩).trans_lt (Order.lt_succ β)
  choose αOf hαOf using hα_ex
  obtain ⟨αstar, hαstar⟩ := OmegaOne.bddAbove_of_countable (countable_range αOf)
  have hL_disj : ∀ (k : ℕ) (t' : NSVTriple), t' ∈ T_k k → αstar ≤ t'.val.1 →
      Disjoint (L k) (tripleW A t' \ tripleV A t') := by
    intro k t' ht' hle
    rw [disjoint_left]
    intro n hnL ⟨hnW', hnV'⟩
    obtain ⟨t, ht, htlt, hnV, hnU⟩ := hαOf k n hnL
    have ht_lt_t' : t.val.2.2 < t'.val.1 := (htlt.trans_le (hαstar ⟨k, rfl⟩)).trans_le hle
    have hne : (⟨tripleCode A t, t, rfl⟩ : S) ≠ ⟨tripleCode A t', t', rfl⟩ := fun h ↦ by
      have hEq : t = t' := tripleCode_injective hA (congrArg Subtype.val h)
      rw [hEq] at ht_lt_t'
      exact (ht_lt_t'.trans (t'.property.1.trans t'.property.2)).false
    have hinf : (A t'.val.1 \ A t.val.2.2).Infinite := (hA.2 _ _ ht_lt_t').2
    have hbad : ((A t'.val.1 \ A t'.val.2.1) ∪ (A t'.val.1 \ A t'.val.2.2)).Finite :=
      (hA.2 _ _ t'.property.1).1.union (hA.2 _ _ (t'.property.1.trans t'.property.2)).1
    obtain ⟨m, ⟨hm1, hm2⟩, hmbad⟩ := (hinf.sdiff hbad).nonempty
    simp only [mem_union, Set.mem_sdiff, not_or, not_and, not_not] at hmbad
    have hmU' : m ∈ tripleU A t' := ⟨⟨hm1, hmbad.1 hm1⟩, hmbad.2 hm1⟩
    have hedge : ocaEdge (tripleCode A t) (tripleCode A t') :=
      ⟨⟨n, by simpa [tripleCode] using hnV, by simpa [tripleCode] using hnU,
          by simpa [tripleCode] using hnW', by simpa [tripleCode] using hnV'⟩,
        ⟨m, by simpa [tripleCode] using hmU', by simp [tripleCode, tripleW, hm2]⟩⟩
    exact hChom k _ ht _ ht' hne (Or.inl hedge)
  -- Strictly decreasing `ω₁`-chain `K' η = {k | ((A η \ A αstar) \ L k).Finite}`.
  let K' (η : OmegaOne) : Set ℕ := {k : ℕ | ((A η \ A αstar) \ L k).Finite}
  have hK'_anti : ∀ {η₁ η₂ : OmegaOne}, η₁ < η₂ → K' η₂ ⊆ K' η₁ := by
    intro η₁ η₂ hlt k hk
    refine ((hA.2 η₁ η₂ hlt).1.union hk).subset fun n ⟨⟨hn1, hnα⟩, hnL⟩ ↦ ?_
    by_cases hn2 : n ∈ A η₂
    · exact Or.inr ⟨⟨hn2, hnα⟩, hnL⟩
    · exact Or.inl ⟨hn1, hn2⟩
  have hK'_strict : ∀ {η₁ η₂ : OmegaOne},
      αstar < η₁ → η₁ < η₂ → ∃ k, k ∈ K' η₁ ∧ k ∉ K' η₂ := by
    intro η₁ η₂ hαη₁ hη₁η₂
    let t : NSVTriple := ⟨(αstar, η₁, η₂), hαη₁, hη₁η₂⟩
    obtain ⟨k, hk⟩ := hT_cov t
    refine ⟨k, ?_, ?_⟩
    · refine (hA.2 η₁ η₂ hη₁η₂).1.subset fun n ⟨⟨hn1, hnα⟩, hnL⟩ ↦ ⟨hn1, fun hn2 ↦ ?_⟩
      exact hnL (mem_iUnion₂.2 ⟨t, hk, ⟨hn1, hn2⟩, fun h ↦ hnα h.1.1⟩)
    · have hd := hL_disj k t hk le_rfl
      have hinf : (A η₂ \ A η₁).Infinite := (hA.2 η₁ η₂ hη₁η₂).2
      have hfin : (A αstar \ A η₁).Finite := (hA.2 αstar η₁ hαη₁).1
      have hsub : (A η₂ \ A η₁) \ (A αstar \ A η₁) ⊆ (A η₂ \ A αstar) \ L k := by
        intro n ⟨⟨hn2, hn1⟩, hnα⟩
        have hnotα : n ∉ A αstar := fun h ↦ hnα ⟨h, hn1⟩
        have hnotL : n ∉ L k := fun hL ↦ disjoint_left.1 hd hL ⟨hn2, fun h ↦ hn1 h.1⟩
        exact ⟨⟨hn2, hnotα⟩, hnotL⟩
      intro hfin2
      exact (hinf.sdiff hfin) (hfin2.subset hsub)
  have hpick : ∀ η : Ioi αstar, ∃ k : ℕ, k ∈ K' η.val ∧ k ∉ K' (Order.succ η.val) := fun η ↦
    hK'_strict η.property (Order.lt_succ η.val)
  choose φ hφ_in hφ_out using hpick
  have hφ_inj : Injective φ := by
    intro η₁ η₂ hEq
    rcases lt_trichotomy η₁.val η₂.val with hlt | heq | hgt
    · have hle : Order.succ η₁.val ≤ η₂.val := Order.succ_le_of_lt hlt
      have hsub : K' η₂.val ⊆ K' (Order.succ η₁.val) := by
        rcases eq_or_lt_of_le hle with hEq' | hlt'
        · rw [hEq']
        · exact hK'_anti hlt'
      exact False.elim (hφ_out η₁ (hsub (hEq ▸ hφ_in η₂)))
    · exact Subtype.ext heq
    · have hle : Order.succ η₂.val ≤ η₁.val := Order.succ_le_of_lt hgt
      have hsub : K' η₁.val ⊆ K' (Order.succ η₂.val) := by
        rcases eq_or_lt_of_le hle with hEq' | hlt'
        · rw [hEq']
        · exact hK'_anti hlt'
      exact False.elim (hφ_out η₂ (hsub (hEq.symm ▸ hφ_in η₁)))
  have hIoi_cnt : (Ioi αstar).Countable := countable_coe_iff.1 hφ_inj.countable
  have hIic_cnt : (Iic αstar).Countable := by
    have : Iic αstar = insert αstar (Iio αstar) := by ext β; simp only [mem_Iic, le_iff_eq_or_lt,
        insert_Iio]
    rw [this]; exact (OmegaOne.countable_Iio αstar).insert αstar
  have hΩcnt : (univ : Set OmegaOne).Countable := by
    have hEq : (univ : Set OmegaOne) = Iic αstar ∪ Ioi αstar := by ext β; simp only [mem_univ,
        Iic_union_Ioi]
    rw [hEq]; exact hIic_cnt.union hIoi_cnt
  have hΩcard : #OmegaOne = aleph 1 := TodorcevicStrongSSpace.cardinality
  have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hΩcnt)
  rw [hΩcard] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

/-- **NSV Theorem 1.1 (p. 13)**: under `OCA`, no `γℕ`-space `GammaN A` is completely normal. -/
theorem oca_not_completelyNormal_gammaN (hOCA : SetTheory.OCA)
    (A : OmegaOne → Set ℕ) (hA : IsIncreasingOmega1Tower A) :
    ¬CompletelyNormalSpace (GammaN A) := by
  classical
  intro hCN
  let S : Set CodeSpace := range (tripleCode A)
  have : SecondCountableTopology S := inferInstance
  have : SeparableSpace S := inferInstance
  let K₀ : Set (S × S) := {xy | ocaEdge xy.1.val xy.2.val ∨ ocaEdge xy.2.val xy.1.val}
  have hK₀_open : IsOpen K₀ := by
    have hmap1 : Continuous (fun xy : S × S ↦ (xy.1.val, xy.2.val)) :=
      (continuous_subtypeVal.comp continuous_fst).prodMk (continuous_subtypeVal.comp continuous_snd)
    have hmap2 : Continuous (fun xy : S × S ↦ (xy.2.val, xy.1.val)) :=
      (continuous_subtypeVal.comp continuous_snd).prodMk (continuous_subtypeVal.comp continuous_fst)
    exact (isOpen_ocaEdge.preimage hmap1).union (isOpen_ocaEdge.preimage hmap2)
  have hK₀_symm : ∀ x y : S, (x, y) ∈ K₀ → (y, x) ∈ K₀ := fun _ _ h ↦ h.symm
  rcases hOCA S K₀ hK₀_open hK₀_symm with ⟨H, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
  · exact oca_half1_contradiction hA hCN hHunc hHhom
  · exact oca_half2_contradiction hA C hCcov hChom

/-- `OCA` and `MA(ℵ₁)` together refute `ExistsNSVTower`. -/
theorem oca_and_maAlephOne_implies_not_existsNSVTower (hOCA : SetTheory.OCA)
    (hMA : SetTheory.MartinsAxiomKappa (aleph 1)) :
    ¬OrdinalCombinatorics.ExistsNSVTower := by
  rintro ⟨A, hA, hCCC⟩
  exact oca_not_completelyNormal_gammaN hOCA A hA
    (GammaNSpace.completelyNormalSpace_gammaN_of_maAlephOne_ccc hMA hA hCCC)

end OcaGammaN

end CompactHausdorff

end TopologyByExample
