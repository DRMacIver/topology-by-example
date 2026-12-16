/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Order.WithTop
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.ConsolidatedPart01
public import TopologyByExample.Cardinals.ConsolidatedPart02
public import TopologyByExample.Cardinals.ConsolidatedPart03
public import TopologyByExample.Cardinals.ConsolidatedPart04
public import TopologyByExample.Cardinals.ConsolidatedPart06
public import TopologyByExample.Cardinals.ConsolidatedPart07
public import TopologyByExample.Cardinals.ConsolidatedPart08
public import TopologyByExample.Cardinals.ConsolidatedPart09
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.ConsolidatedPart10
public import TopologyByExample.Operators.ConsolidatedPart05
import all TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
import all TopologyByExample.Spaces.CountableCoreExampleTopology
public import TopologyByExample.Spaces.CountableCoreProfile
import all TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
import all TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.FortissimoTwoToC
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LexicographicPlaneGroup
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.LongRationalRay
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.MichaelLineTimesIrrationals
public import TopologyByExample.Spaces.NoetherianMAD
import all TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.TychonoffPlank
import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.LinesWithOrigins

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart10`

Consolidated from 33 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.LargePowerLayerSpaceRank
section _Consolidated_001

/-!
# The order of the layered first-countable space

The number of points forces the density by the bound on the cardinality
of first-countable Hausdorff spaces. A discrete summand fixes both
cellularity and Lindelöf degree without increasing density or character.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.Layers

variable {κ μ : Cardinal.{0}}

namespace Point

theorem mk_point (s : Scheme κ μ) : #(Point s) = μ := by
  have h := s.countable_le.trans s.le
  have e : Point s ≃ List ℕ × (s.A ⊕ s.S) :=
    ⟨fun x ↦ (x.tag, x.label), fun x ↦ ⟨x.1, x.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  apply le_antisymm
  · rw [mk_congr e, mk_prod, mk_sum, lift_id, lift_id, lift_id, lift_id, s.mk_A]
    exact Cardinal.mul_le_of_le h (mk_le_aleph0.trans h)
      ((add_le_add le_rfl (s.mk_S.trans s.le)).trans_eq (Cardinal.add_eq_self h))
  refine s.mk_A.ge.trans ?_
  exact mk_le_of_injective (f := fun a : s.A ↦ (⟨[], .inl a⟩ : Point s))
    fun _ _ he ↦ Sum.inl.inj (congrArg label he)

instance (s : Scheme κ μ) : Infinite (Point s) :=
  aleph0_le_mk_iff.mp (by rw [mk_point]; exact s.countable_le.trans s.le)

theorem card_eq (s : Scheme κ μ) : card (Point s) = μ :=
  (card_eq_mk _).trans (mk_point s)

theorem density_eq (s : Scheme 𝔠 (Order.succ 𝔠)) :
    density (Point s) = Order.succ 𝔠 := by
  refine le_antisymm ((density_le_card _).trans_eq (card_eq s)) (Order.succ_le_of_lt ?_)
  by_contra! h
  have hc := card_le_density_pow_character (Point s)
  rw [card_eq, character_eq] at hc
  exact (Order.lt_succ (𝔠 : Cardinal.{0})).not_ge
    (hc.trans ((power_le_power_right h).trans_eq continuum_power_aleph0))

theorem weight_eq (s : Scheme κ μ) (hd : density (Point s) = μ) : weight (Point s) = μ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    (hd.ge.trans (density_le_weight _))
  rw [card_eq, character_eq, max_eq_left (s.countable_le.trans s.le)]

end Point

/-- The six values of the layered space with a discrete summand. -/
theorem vec (s : Scheme κ μ) (hd : density (Point s) = μ) :
    classicSixVec (Point s ⊕ DiscreteCard κ) =
      ![κ, μ, μ, κ, ℵ₀, μ] := by
  have := DiscreteCard.infinite s.countable_le
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, Point.cellularity_le, hd,
    Point.weight_eq s hd, Point.lindelofDegree_le, Point.character_eq, Point.card_eq,
    DiscreteCard.cellularity_eq s.countable_le, DiscreteCard.density_eq s.countable_le,
    DiscreteCard.weight_eq s.countable_le, DiscreteCard.lindelofDegree_eq s.countable_le,
    DiscreteCard.character_eq, DiscreteCard.card_eq s.countable_le, s.le]

end TopologyByExample.Cardinals.Layers

namespace TopologyByExample.Cardinals.BranchTests

open Layers

/-- A scheme suffices for a first-countable realisation of the last GCH order. -/
theorem rank_of_scheme (s : Scheme 𝔠 (Order.succ 𝔠)) : Coverage.Realised Coverage.smallDegree := by
  have := DiscreteCard.infinite (aleph0_le_continuum : ℵ₀ ≤ (𝔠 : Cardinal.{0}))
  refine ⟨Point s ⊕ DiscreteCard 𝔠, inferInstance, inferInstance, inferInstance, ?_⟩
  have he : classicEightVec (Point s ⊕ DiscreteCard 𝔠) = fun i ↦
      succChain ((![0, 1, 1, 2, 2, 1, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun (vec s (Point.density_eq s)) 0
    · exact congrFun (vec s (Point.density_eq s)) 1
    · exact congrFun (vec s (Point.density_eq s)) 2
    · exact congrFun (vec s (Point.density_eq s)) 3
    · exact congrFun (vec s (Point.density_eq s)) 4
    · exact congrFun (vec s (Point.density_eq s)) 5
  rw [he, denseRank8_comp_strictMono succChain_strictMono]
  rfl

assert_standard_axioms rank_of_scheme

end TopologyByExample.Cardinals.BranchTests

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerBranchClassification
section _Consolidated_002

/-!
# Exact classification of the Classic Six under GCH

A family with simultaneous high splits provides the missing first-countable
space. Thus under GCH every order satisfying the necessary inequalities and
the arithmetic restrictions occurs, without any further combinatorial
assumption.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- The branch construction needs only arithmetic at and below the continuum. -/
theorem smallDegree_of_arithmetic (h : BranchTests.Selection.Arithmetic) :
    Realised smallDegree := by
  obtain ⟨f⟩ := BranchTests.exists_family_of_arithmetic h
  exact BranchTests.rank_of_scheme (BranchTests.scheme f)

/-- First countability with c = L = 𝔠 strictly smaller than d = w = |X|. -/
theorem smallDegree_of_gch (h : GCH.{0}) : Realised smallDegree :=
  smallDegree_of_arithmetic (BranchTests.Selection.arithmetic_of_gch h)

/-- Under GCH the 304 candidates are exactly the orders of infinite Hausdorff spaces. -/
theorem gch_classification (h : GCH.{0}) :
    realisedRows.ncard = 304 ∧ ∀ r : Rank8, Realised r ↔ r ∈ gchCandidates :=
  ⟨(core_exact h).mpr (smallDegree_of_gch h), fun _ ↦ realised_iff h (smallDegree_of_gch h)⟩

assert_standard_axioms smallDegree_of_arithmetic
assert_standard_axioms gch_classification

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerSingularCells
section _Consolidated_003

/-!
# Isolating ordinary labels

One layer suffices to make the cellularity large. Keep the special points as
limits, but isolate all ordinary points. This retains the covering bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals

namespace Layers

variable {κ μ : Cardinal.{0}}

/-- A single layer with all ordinary points isolated. -/
structure Cells (s : Scheme κ μ) where
  /-- The label of the point. -/
  val : s.A ⊕ s.S

namespace Cells

variable {s : Scheme κ μ}

/-- At the special points, allow ordinary labels that can pass the current test. -/
def basic (x : Cells s) (n : ℕ) : Set (Cells s) :=
  {y | y = x ∨ (∃ t, x.val = Sum.inr t) ∧ (∃ a, y.val = Sum.inl a) ∧
    ∃ m, s.test x.val n ≤ s.test y.val m}

theorem self_mem (x : Cells s) (n : ℕ) : x ∈ x.basic n := Or.inl rfl

theorem basic_mono (x : Cells s) {n m : ℕ} (h : n ≤ m) : x.basic m ⊆ x.basic n := by
  rintro y (rfl | ⟨hx, hy, k, hk⟩)
  · exact self_mem _ _
  · exact Or.inr ⟨hx, hy, k, (s.mono _ h).trans hk⟩

instance : TopologicalSpace (Cells s) where
  IsOpen U := ∀ x ∈ U, ∃ n, x.basic n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((basic_mono x (le_max_left _ _)).trans hm)
      ((basic_mono x (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hu V hv x hxv
    exact ⟨n, hn.trans (subset_sUnion_of_mem hv)⟩

theorem open_iff {U : Set (Cells s)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ n, x.basic n ⊆ U := Iff.rfl

theorem open_basic (x : Cells s) (n : ℕ) : IsOpen (x.basic n) := by
  apply open_iff.mpr
  rintro y (rfl | h)
  · exact ⟨n, Subset.rfl⟩
  refine ⟨0, ?_⟩
  rintro z (rfl | ⟨⟨t, ht⟩, _⟩)
  · exact Or.inr h
  obtain ⟨a, ha⟩ := h.2.1
  exact absurd (ht.symm.trans ha) (by simp)

theorem extends_test {x y : Cells s} {n : ℕ} (h : y ∈ x.basic n) :
    ∃ m, s.test x.val n ≤ s.test y.val m := by
  rcases h with rfl | h
  · exact ⟨n, le_rfl⟩
  · exact h.2.2

instance : T2Space (Cells s) where
  t2 x y h := by
    obtain ⟨n, hn⟩ := s.separate x.val y.val (fun he ↦ h (by cases x; cases y; cases he; rfl))
    refine ⟨_, _, open_basic x n, open_basic y n, self_mem x n, self_mem y n,
      disjoint_left.mpr ?_⟩
    intro z hx hy
    obtain ⟨a, ha⟩ := extends_test hx
    obtain ⟨b, hb⟩ := extends_test hy
    exact hn (s.test z.val (max a b)) (ha.trans (s.mono _ (le_max_left _ _)))
      (hb.trans (s.mono _ (le_max_right _ _)))

theorem character_eq (s : Scheme κ μ) : character (Cells s) = ℵ₀ := by
  refine le_antisymm ((character_le_iff le_rfl).mpr ?_) (aleph0_le_character _)
  intro x
  refine ⟨range x.basic, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_basic x n, self_mem x n⟩
  · intro U hu hx
    obtain ⟨n, hn⟩ := open_iff.mp hu x hx
    exact ⟨_, mem_range_self n, hn⟩

/-- The isolated point carrying the given ordinary label. -/
def ordinary (a : s.A) : Cells s := ⟨.inl a⟩

theorem open_ordinary (a : s.A) : IsOpen ({ordinary a} : Set (Cells s)) := by
  apply open_iff.mpr
  rintro _ (rfl : _ = ordinary a)
  refine ⟨0, ?_⟩
  rintro y (rfl | ⟨⟨_, h⟩, _⟩)
  · rfl
  · cases h

instance : Infinite (Cells s) := by
  have : Infinite s.A := aleph0_le_mk_iff.mp ((s.countable_le.trans s.le).trans_eq s.mk_A.symm)
  exact Infinite.of_injective (ordinary (s := s))
    (fun _ _ he ↦ Sum.inl.inj (congrArg Cells.val he))

theorem card_eq (s : Scheme κ μ) : card (Cells s) = μ := by
  let e : Cells s ≃ s.A ⊕ s.S := ⟨Cells.val, Cells.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [card_eq_mk, mk_congr e, mk_sum, lift_id, lift_id, s.mk_A]
  exact le_antisymm ((add_le_add le_rfl (s.mk_S.trans s.le)).trans_eq
    (Cardinal.add_eq_self (s.countable_le.trans s.le))) le_self_add

theorem cellularity_eq (s : Scheme κ μ) : cellularity (Cells s) = μ := by
  refine le_antisymm ((cellularity_le_card _).trans_eq (card_eq s)) ?_
  let f (a : s.A) : Set (Cells s) := {ordinary a}
  have hi : Injective f := fun _ _ h ↦ Sum.inl.inj (congrArg Cells.val (singleton_injective h))
  refine (mk_range_eq f hi |>.trans s.mk_A).ge.trans ?_
  apply mk_le_cellularity
  · rintro _ ⟨a, rfl⟩
    exact ⟨open_ordinary a, singleton_nonempty _⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)

theorem density_eq (s : Scheme κ μ) : density (Cells s) = μ :=
  le_antisymm ((density_le_card _).trans_eq (card_eq s))
    ((cellularity_eq s).ge.trans (cellularity_le_density _))

theorem weight_eq (s : Scheme κ μ) : weight (Cells s) = μ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    ((density_eq s).ge.trans (density_le_weight _))
  rw [card_eq, character_eq, max_eq_left (s.countable_le.trans s.le)]

theorem lindelofDegree_le (s : Scheme κ μ) : lindelofDegree (Cells s) ≤ κ := by
  rw [lindelofDegree_le_iff s.countable_le]
  intro U ho hcov
  have hp (p : s.S) : ∃ u ∈ U, (⟨.inr p⟩ : Cells s) ∈ u :=
    mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose v hv hmem using hp
  let R := {a : s.A | ∀ p, ordinary a ∉ v p}
  have hr : #R ≤ κ := by
    by_contra! h
    obtain ⟨p, ha⟩ := s.capture R h
    obtain ⟨n, hn⟩ := open_iff.mp (ho _ (hv p)) _ (hmem p)
    obtain ⟨a, ha, m, hm⟩ := ha n
    exact ha p (hn (Or.inr ⟨⟨p, rfl⟩, ⟨a, rfl⟩, m, hm⟩))
  have hR (a : R) : ∃ u ∈ U, ordinary a.val ∈ u :=
    mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose w hw hbw using hR
  refine ⟨range v ∪ range w, union_subset (range_subset_iff.mpr hv) (range_subset_iff.mpr hw),
    (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans s.mk_S)
      (mk_range_le.trans hr)).trans_eq (Cardinal.add_eq_self s.countable_le)), ?_⟩
  refine eq_univ_of_forall ?_
  rintro ⟨a | p⟩
  · by_cases ha : a ∈ R
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (⟨a, ha⟩ : R)), hbw _⟩
    · obtain ⟨p, hvp⟩ := not_forall.mp ha
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self p), not_not.mp hvp⟩
  · exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self p), hmem p⟩

theorem vec (s : Scheme κ μ) :
    classicSixVec (Cells s ⊕ DiscreteCard κ) =
      ![μ, μ, μ, κ, ℵ₀, μ] := by
  have := DiscreteCard.infinite s.countable_le
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, cellularity_eq, density_eq, weight_eq,
    lindelofDegree_le, character_eq, card_eq,
    DiscreteCard.cellularity_eq s.countable_le, DiscreteCard.density_eq s.countable_le,
    DiscreteCard.weight_eq s.countable_le, DiscreteCard.lindelofDegree_eq s.countable_le,
    DiscreteCard.character_eq, DiscreteCard.card_eq s.countable_le, s.le]

end Cells

end Layers

/-- A high-splitting family gives maximal cellularity with small Lindelöf degree. -/
theorem SingularTests.exists_cells {μ : Cardinal.{0}} (f : SingularTests.Family μ)
    (h : aleph 1 ≤ μ) : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, aleph 1, ℵ₀, μ] := by
  let s := SingularTests.scheme h f
  have := DiscreteCard.infinite (aleph0_le_aleph 1 : ℵ₀ ≤ (aleph.{0} 1))
  exact ⟨Layers.Cells s ⊕ DiscreteCard (aleph 1), inferInstance, inferInstance,
    inferInstance, Layers.Cells.vec s⟩

assert_standard_axioms SingularTests.exists_cells

end TopologyByExample.Cardinals

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerSingularPower
section _Consolidated_004

/-!
# Countable powers of layered spaces

Group disjoint basic cylinders by their finite supports, tags and
intensities. Each group has a common finite index set for all tests.
The merging property therefore bounds its cardinality, and there are
only countably many such groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Cardinals.Layers

open Cardinal Set Function TopologicalSpace

variable {κ μ : Cardinal.{0}} {s : Scheme κ μ}

private abbrev Box (s : Scheme κ μ) := Σ I : Finset ℕ, I → Point s × ℕ

private def cylinder (b : Box s) : Set (ℕ → Point s) :=
  ⋂ i : b.1, (fun y : ℕ → Point s ↦ y i.val) ⁻¹' ((b.2 i).1.basic (b.2 i).2)

private theorem cylinder_basis (s : Scheme κ μ) :
    IsTopologicalBasis (range (cylinder (s := s))) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨b, rfl⟩
    refine isOpen_iInter_of_finite fun i ↦ ?_
    have hc : Continuous (fun y : ℕ → Point s ↦ y i.val) := continuous_apply i.val
    exact (Point.open_basic _ _).preimage hc
  intro x U hx ho
  obtain ⟨I, V, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  have hex (i : I) : ∃ n, (x i).basic n ⊆ V i :=
    Point.open_iff.mp (hv _ i.property).1 _ (hv _ i.property).2
  choose n hn using hex
  let b : Box s := ⟨I, fun i ↦ (x i, n i)⟩
  refine ⟨_, mem_range_self b, mem_iInter.mpr fun i ↦ Point.self_mem _ _, ?_⟩
  exact fun y hy ↦ hs fun i hi ↦ hn ⟨i, hi⟩ (mem_iInter.mp hy ⟨i, hi⟩)

private theorem weight_le (s : Scheme κ μ) : weight (ℕ → Point s) ≤ μ := by
  have hm := s.countable_le.trans s.le
  refine (weight_le_iff hm).mpr ⟨_, cylinder_basis s, mk_range_le.trans ?_⟩
  change #(Σ I : Finset ℕ, I → Point s × ℕ) ≤ μ
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans
    (Cardinal.mul_le_of_le hm (mk_le_aleph0.trans hm) (ciSup_le' fun I ↦ ?_))
  rw [mk_arrow, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_nat, Point.mk_point,
    Cardinal.mul_aleph0_eq hm, mk_fintype]
  exact power_nat_le hm

private abbrev Shape := Σ I : Finset ℕ, I → List ℕ × ℕ

private def shape (b : Box s) : Shape := ⟨b.1, fun i ↦ ((b.2 i).1.tag, (b.2 i).2)⟩

private theorem bound_group {I : Type} (t : Shape) (b : I → Box s)
    (ht : ∀ i, shape (b i) = t)
    (hd : ∀ i j, (∃ y, y ∈ cylinder (b i) ∧ y ∈ cylinder (b j)) → i = j) : #I ≤ κ := by
  have hex (i : I) : ∃ x : (a : t.1) → Point s,
      (∀ a, (x a).tag = (t.2 a).1) ∧
      ∀ y : ℕ → Point s, (∀ a : t.1, y a ∈ (x a).basic (t.2 a).2) →
        y ∈ cylinder (b i) := by
    rw [← ht i]
    exact ⟨fun a ↦ ((b i).2 a).1, fun _ ↦ rfl, fun _ h ↦ mem_iInter.mpr h⟩
  choose x hx hx' using hex
  let J := Σ a : t.1, Fin ((t.2 a).1.length + 1)
  let F (i : I) (j : J) := (x i j.1).condition (t.2 j.1).2 j.2
  have he (i j : I) (h : ∀ a, ∃ p, F i a ≤ p ∧ F j a ≤ p) : i = j := by
    choose f hf hg using h
    have ho (a : t.1) := Point.next_layer (s := s) (t.2 a).1 (t.2 a).2
      (fun l ↦ f ⟨a, l⟩)
    choose y hy using ho
    obtain ⟨z⟩ := (inferInstance : Nonempty (Point s))
    let w (l : ℕ) := if h : l ∈ t.1 then y ⟨l, h⟩ else z
    have hw (a : t.1) : w a = y a := by simp [w, a.property]
    refine hd i j ⟨w, hx' i _ (fun a ↦ ?_), hx' j _ (fun a ↦ ?_)⟩
    · rw [hw]
      exact hy a _ (hx i a) (fun l ↦ hf ⟨a, l⟩)
    · rw [hw]
      exact hy a _ (hx j a) (fun l ↦ hg ⟨a, l⟩)
  have hi : Injective F := fun i j hij ↦ he i j fun a ↦
    ⟨F j a, (congrFun hij a).le, le_rfl⟩
  rw [← mk_range_eq F hi]
  by_contra! h
  obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, hne, hj⟩ := s.merge _ h
  exact hne (congrArg F (he i j hj))

private theorem cells_le (s : Scheme κ μ) : cellularity (ℕ → Point s) ≤ κ := by
  rw [cellularity_le_iff s.countable_le]
  intro U ho hd
  have hex (u : U) : ∃ b : Box s, cylinder b ⊆ u.val := by
    obtain ⟨x, hx⟩ := (ho _ u.property).2
    obtain ⟨_, ⟨b, rfl⟩, _, h⟩ := (cylinder_basis s).exists_subset_of_mem_open hx
      (ho _ u.property).1
    exact ⟨b, h⟩
  choose b hb using hex
  let f (u : U) := shape (b u)
  refine (mk_le_mk_mul_of_mk_preimage_le (c := κ) f ?_).trans
    (Cardinal.mul_le_of_le s.countable_le (mk_le_aleph0.trans s.countable_le) le_rfl)
  intro t
  let I := ↥(f ⁻¹' {t})
  apply bound_group t (fun u : I ↦ b u.val) (fun u ↦ u.property)
  rintro u v ⟨y, hy, hz⟩
  by_contra hne
  have hdisj := hd u.val.property v.val.property
    (fun he ↦ hne (Subtype.ext (Subtype.ext he)))
  exact Set.disjoint_left.mp hdisj (hb u.val hy) (hb v.val hz)

/-- A countable power preserves density, weight and first countability,
and still satisfies the original bound on cellularity. -/
theorem power_bounds (s : Scheme κ μ) (hd : density (Point s) = μ) :
    cellularity (ℕ → Point s) ≤ κ ∧ density (ℕ → Point s) = μ ∧
    weight (ℕ → Point s) = μ ∧ character (ℕ → Point s) = ℵ₀ ∧
    card (ℕ → Point s) = μ ^ ℵ₀ := by
  have h : μ ≤ density (ℕ → Point s) := hd.ge.trans
    (density_le_of_continuous_surjective (continuous_apply (0 : ℕ)) (fun x ↦ ⟨fun _ ↦ x, rfl⟩))
  have hw := density_le_weight (ℕ → Point s)
  have := character_eq_aleph0_iff.mp (Point.character_eq s)
  refine ⟨cells_le s, le_antisymm (hw.trans (weight_le s)) h,
    le_antisymm (weight_le s) (h.trans hw), character_eq_aleph0_iff.mpr inferInstance, ?_⟩
  rw [card_eq_mk, mk_arrow, lift_id, lift_id, Point.mk_point, mk_nat]

assert_standard_axioms power_bounds

end TopologyByExample.Cardinals.Layers

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.LargePowerSingularLarger
section _Consolidated_005

/-!
# Raising the Lindelöf degree of layered spaces

Keep all positive layers as a dense set and make the bottom layer
closed discrete by a neighbourhood refinement. In larger countable powers,
any dense set of the original density omits enough points for the same
argument. Density of the retained set prevents an increase in cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.Cardinals
namespace PlateauDense

variable {X : Type} [TopologicalSpace X] {D : Set X}

theorem cellularity_le_of_dense (hd : Dense D) : cellularity (Point D) ≤ cellularity X := by
  refine (cellularity_le_iff (aleph0_le_cellularity X)).mpr ?_
  intro S ho hdj
  have h (U : S) : ∃ (x : Point D) (V : Set X), IsOpen V ∧ x.val ∈ V ∧ cut x V ⊆ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    exact ⟨x, open_iff.mp (ho _ U.property).1 x hx⟩
  choose x V hv hx hs using h
  have hdisj {U W : S} (hne : U ≠ W) : Disjoint (V U) (V W) := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty _ ((hv U).inter (hv W)) ⟨z, hz, hz'⟩
    exact disjoint_left.mp (hdj U.property W.property (fun he ↦ hne (Subtype.ext he)))
      (hs U (a := ⟨y⟩) (Or.inr ⟨hy.1, hyD⟩)) (hs W (Or.inr ⟨hy.2, hyD⟩))
  have hinj : Injective V := by
    intro U W he
    by_contra hne
    exact disjoint_left.mp (hdisj hne) (hx U) (he ▸ hx U)
  rw [← mk_range_eq V hinj]
  refine (cellularity_le_iff (aleph0_le_cellularity X)).mp le_rfl (range V) ?_ ?_
  · rintro _ ⟨U, rfl⟩
    exact ⟨hv U, (x U).val, hx U⟩
  · rintro _ ⟨U, rfl⟩ _ ⟨W, rfl⟩ hne
    exact hdisj (fun h ↦ hne (congrArg V h))

theorem le_density (D : Set X) : density X ≤ density (Point D) := by
  refine density_le_of_continuous_surjective (f := Point.val) (continuous_def.mpr ?_)
    (fun x ↦ ⟨⟨x⟩, rfl⟩)
  intro V hv
  refine open_iff.mpr fun x hx ↦ ⟨V, hv, hx, ?_⟩
  rintro y (rfl | hy)
  · exact hx
  exact hy.1

theorem density_le {μ : Cardinal.{0}} (hm : ℵ₀ ≤ μ) (hd : Dense D) (hD : #D ≤ μ) :
    density (Point D) ≤ μ := by
  refine (density_le_iff hm).mpr ⟨Point.mk '' D, ?_, mk_image_le.trans hD⟩
  rw [dense_iff_inter_open]
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp ho x hx
  obtain ⟨z, hz, hzd⟩ := hd.inter_open_nonempty V hv ⟨_, hxv⟩
  exact ⟨⟨z⟩, hvs (Or.inr ⟨hz, hzd⟩), z, hzd, rfl⟩

theorem mk_compl_le_lindelofDegree (D : Set X) : #(Dᶜ : Set X) ≤ lindelofDegree (Point D) := by
  let U : Point D → Set (Point D) := fun x ↦ cut x univ
  have hu (x : Point D) : IsOpen (U x) := open_cut x isOpen_univ trivial
  have hcov : (⋃ x, U x) = Set.univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, Or.inl rfl⟩
  obtain ⟨J, hj, hJ⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hu hcov
  simp only [lift_id] at hj
  have hsub : Dᶜ ⊆ Point.val '' J := by
    intro x hx
    have hmem : (⟨x⟩ : Point D) ∈ ⋃ j ∈ J, U j := hJ.symm ▸ mem_univ _
    obtain ⟨j, hjJ, h⟩ := mem_iUnion₂.mp hmem
    exact h.elim (fun he ↦ ⟨j, hjJ, congrArg Point.val he.symm⟩) fun h' ↦ (hx h'.2).elim
  exact (mk_le_mk_of_subset hsub).trans (mk_image_le.trans hj)

theorem exists_vec [Infinite X] [T2Space X] {κ μ θ : Cardinal.{0}}
    (hk : ℵ₀ ≤ κ) (hkm : κ ≤ μ) (hmt : μ ≤ θ)
    (hc : cellularity X ≤ κ) (hχ : character X = ℵ₀) (hs : card X = θ)
    (D : Set X) (hd : Dense D) (hD : #D ≤ μ) (hcD : θ ≤ #(Dᶜ : Set X)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (d : Cardinal.{0}),
      Infinite Y ∧ T2Space Y ∧ density X ≤ d ∧ d ≤ μ ∧
      classicSixVec Y = ![κ, d, θ, θ, ℵ₀, θ] := by
  let e : Point D ≃ X := ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have : Infinite (Point D) := Infinite.of_injective _ e.symm.injective
  have hcard : card (Point D) = θ := by rw [card_eq_mk, mk_congr e, ← card_eq_mk, hs]
  have hcell := (cellularity_le_of_dense hd).trans hc
  have hL := le_antisymm ((lindelofDegree_le_card _).trans hcard.le)
    (hcD.trans (mk_compl_le_lindelofDegree D))
  have hχ' := le_antisymm ((character_le D).trans hχ.le) (aleph0_le_character _)
  have hkt := hkm.trans hmt
  have hw := le_antisymm ((weight_le_max_card_character _).trans
    (max_le hcard.le (hχ'.le.trans (hk.trans hkt)))) (hL.ge.trans (lindelofDegree_le_weight _))
  have := DiscreteCard.infinite hk
  refine ⟨Point D ⊕ DiscreteCard κ, inferInstance, max (density (Point D)) κ, inferInstance,
    inferInstance, (le_density D).trans (le_max_left _ _),
    max_le (density_le (hk.trans hkm) hd hD) hkm, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, hcell, hw, hL, hχ', hcard, hkt,
    DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk,
    DiscreteCard.lindelofDegree_eq hk, DiscreteCard.character_eq, DiscreteCard.card_eq hk]

end PlateauDense

namespace Layers
variable {μ θ : Cardinal.{0}}

private theorem dense_positive (s : Scheme (aleph 1) μ) : Dense {x : Point s | x.tag ≠ []} := by
  rw [dense_iff_inter_open]
  rintro U ho ⟨x, hx⟩
  obtain ⟨n, hn⟩ := Point.open_iff.mp ho x hx
  let f (i : Fin (x.tag.length + 1)) := x.condition n i
  obtain ⟨a, ha⟩ := Point.record_surjective s (List.ofFn f)
  let y : Point s := ⟨x.tag ++ [n], .inl a⟩
  refine ⟨y, hn ⟨0, by simp [Point.level, y], ?_, ?_, ?_⟩, by simp [y]⟩
  · intro i hi
    change i < x.tag.length at hi
    simp [Point.intensity, y, List.getElem?_append_left hi, List.getElem?_eq_getElem hi]
  · simp [Point.intensity, y, Point.level]
  · intro i hi
    change i ≤ x.tag.length at hi
    have hy : i < y.level := by simpa [Point.level, y] using hi
    have he : y.condition 0 i = f ⟨i, Nat.lt_succ_of_le hi⟩ := by
      rw [Point.condition, ite_eq_left hy]
      change (Point.record s a)[i]?.getD s.bot = _
      rw [ha, List.getElem?_eq_getElem (by simpa using hi), List.getElem_ofFn]
      rfl
    rw [he]

private theorem exists_same (s : Scheme (aleph 1) μ) :
    ∃ (X : Type) (_ : TopologicalSpace X) (d : Cardinal.{0}), Infinite X ∧ T2Space X ∧
      density (Point s) ≤ d ∧ d ≤ μ ∧ classicSixVec X = ![aleph 1, d, μ, μ, ℵ₀, μ] := by
  let D := {x : Point s | x.tag ≠ []}
  refine PlateauDense.exists_vec s.countable_le s.le le_rfl (Point.cellularity_le s)
    (Point.character_eq s) (Point.card_eq s) D (dense_positive s)
    ((mk_subtype_le _).trans_eq (Point.mk_point s)) (s.mk_A.ge.trans ?_)
  exact mk_le_of_injective (f := fun a : s.A ↦
    (⟨⟨[], .inl a⟩, by simp [D]⟩ : ↥(Dᶜ))) fun _ _ he ↦
      Sum.inl.inj (congrArg Point.label (congrArg Subtype.val he))

/-- Raise the Lindelöf degree to the size of the layer scheme. -/
theorem exists_L_le {L : Cardinal.{0}} (s : Scheme (aleph 1) L) :
    ∃ (X : Type) (_ : TopologicalSpace X) (d w : Cardinal.{0}), Infinite X ∧ T2Space X ∧
      d ≤ L ∧ w ≤ L ∧ classicSixVec X = ![aleph 1, d, w, L, ℵ₀, L] := by
  obtain ⟨X, t, d, hi, ht, _, hd, hv⟩ := exists_same s
  exact ⟨X, t, d, L, hi, ht, hd, le_rfl, hv⟩

/-- A refinement of the layered space or its countable power with maximal
Lindelöf degree, retaining the original density and first countability. -/
theorem exists_largerL (s : Scheme (aleph 1) μ) (hd : density (Point s) = μ)
    (h : θ = μ ∨ θ = μ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, θ, θ, ℵ₀, θ] := by
  by_cases he : θ = μ
  · subst θ
    obtain ⟨X, t, d, hi, ht, hl, hu, hv⟩ := exists_same s
    rw [le_antisymm hu (hd.ge.trans hl)] at hv
    exact ⟨X, t, hi, ht, hv⟩
  obtain ⟨hc, hd', _, hχ, hs⟩ := power_bounds s hd
  rw [← h.resolve_left he] at hs
  have hmt := hd'.ge.trans ((density_le_card _).trans_eq hs)
  obtain ⟨D, hD, hdD⟩ := exists_dense_mk_le_density (ℕ → Point s)
  have hs' : #(univ : Set (ℕ → Point s)) = θ := by rw [mk_univ, ← card_eq_mk, hs]
  have hlt := (hdD.trans_eq hd').trans_lt ((lt_of_le_of_ne hmt (Ne.symm he)).trans_eq hs'.symm)
  have hcompl : #(Dᶜ : Set (ℕ → Point s)) = θ := by
    simpa only [Set.compl_eq_univ_sdiff] using (mk_sdiff_eq_left infinite_univ hlt).trans hs'
  obtain ⟨X, t, d, hi, ht, hl, hu, hv⟩ := PlateauDense.exists_vec s.countable_le s.le hmt
    hc hχ hs D hD (hdD.trans_eq hd') hcompl.ge
  rw [le_antisymm hu (hd'.ge.trans hl)] at hv
  exact ⟨X, t, hi, ht, hv⟩

assert_standard_axioms exists_L_le
assert_standard_axioms exists_largerL

end Layers
end TopologyByExample.Cardinals

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.LargePowerSingularVec
section _Consolidated_006

/-!
# The layered space from a family with small levels

When the number of branches is greater than continuum and at most ℵ_ω,
the first-countable bound on cardinality gives the density exactly. A
discrete summand of size ℵ₁ pins down cellularity and Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.SingularTests

open Layers

variable {μ : Cardinal.{0}}

theorem density_eq (f : Family μ) (h : aleph 1 ≤ μ) (hc : 𝔠 < μ)
    (hm : μ ≤ aleph Ordinal.omega0) : density (Point (scheme h f)) = μ := by
  exact (density_eq_card_of_le_alephOmega _ (Point.character_eq (scheme h f))
    (hc.trans_eq (Point.card_eq _).symm) ((Point.card_eq _).le.trans hm)).trans (Point.card_eq _)

/-- First-countable spaces with cellularity and Lindelöf degree ℵ₁ and
density, weight and size all equal to the number of branches. -/
theorem exists_base (f : Family μ) (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, μ, aleph 1, ℵ₀, μ] := by
  have h := aleph_one_le_continuum.trans hc.le
  have := DiscreteCard.infinite (aleph0_le_aleph (1 : Ordinal.{0}))
  exact ⟨Point (scheme h f) ⊕ DiscreteCard (aleph 1), inferInstance, inferInstance,
    inferInstance, vec _ (density_eq f h hc hm)⟩

assert_standard_axioms exists_base

end TopologyByExample.Cardinals.SingularTests

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.LargePowerSingularLift
section _Consolidated_007

/-!
# Lindelöf degree in the countable power of the layered space

Test ordinary points by the layer tag and a prefix of their branch. Test
special points by singletons. Along a sequence of growing tests excluding
each previous approximation, the union of the initial segments of the
original branch gives a special node. It belongs to the chosen anchors
because it is an actual prefix and the approximations approach it.
Fixing each approximation through the next test keeps the witnessed
split inside this node, so all sequences with these prefixes converge
to the same special point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Filter Topology

namespace TopologyByExample.Cardinals.SingularTests

open Layers
open NodeTree (Node Near)

variable {μ : Cardinal.{0}} {h : aleph 1 ≤ μ} {f : Family μ}

local instance : Infinite I :=
  aleph0_le_mk_iff.mp ((aleph0_le_aleph _).trans_eq (mk_ord_toType _).symm)

private abbrev X (h : aleph 1 ≤ μ) (f : Family μ) := Layers.Point (scheme h f)

private def checkAt (x : X h f) (i : I) : Set (X h f) :=
  match x.label with
  | .inr _ => {x}
  | .inl a => {y | ∃ b : f.B, y = ⟨x.tag, .inl b⟩ ∧ ∀ j ≤ i, b.val j = a.val j}

private theorem self_checkAt (x : X h f) (i : I) : x ∈ checkAt x i := by
  rcases x with ⟨t, a | s⟩
  · exact ⟨a, rfl, fun _ _ ↦ rfl⟩
  exact rfl

private theorem checkAt_separate (x y : X h f) (hne : x ≠ y) :
    ∃ i, ∀ j ≥ i, y ∉ checkAt x j := by
  rcases x with ⟨t, a | s⟩
  · rcases y with ⟨u, b | v⟩
    · by_cases he : a = b
      · refine ⟨Classical.arbitrary I, fun j _ hy ↦ ?_⟩
        obtain ⟨c, hc, _⟩ := hy
        exact hne (Layers.Point.ext (congrArg Layers.Point.tag hc).symm (congrArg Sum.inl he))
      obtain ⟨i, hi⟩ := Function.ne_iff.mp
        (show (a : f.B).val ≠ (b : f.B).val from fun h ↦ he (Subtype.ext h))
      refine ⟨i, fun j hj hy ↦ ?_⟩
      obtain ⟨c, hc, hcb⟩ := hy
      have hbc : b = c := Sum.inl.inj (congrArg Layers.Point.label hc)
      subst c
      exact hi (hcb i hj).symm
    · refine ⟨Classical.arbitrary I, fun j _ hy ↦ ?_⟩
      obtain ⟨c, hc, _⟩ := hy
      cases hc
  exact ⟨Classical.arbitrary I, fun _ _ hy ↦ hne hy.symm⟩

private theorem small_tests (h : aleph 1 ≤ μ) (f : Family μ) :
    ∃ T : Set (Set (X h f)), #T ≤ aleph 1 ∧ ∀ x i, checkAt x i ∈ T := by
  let Code := Σ i : I, range (fun b : f.B ↦ fun j : Iic i ↦ b.val j.val)
  have hk := aleph0_le_aleph (1 : Ordinal.{0})
  have hc : #Code ≤ aleph 1 := by
    rw [mk_sigma]
    exact (sum_le_mk_mul_iSup _).trans ((mul_le_mul' (mk_ord_toType _).le
      (ciSup_le' f.prefixes)).trans_eq (mul_eq_self hk))
  let g (p : List ℕ × (Code ⊕ f.anchors)) : Set (X h f) :=
    match p.2 with
    | .inr s => {⟨p.1, .inr s⟩}
    | .inl z => {y | ∃ b : f.B, y = ⟨p.1, .inl b⟩ ∧ ∀ j, ∀ hj : j ≤ z.1,
        b.val j = z.2.val ⟨j, hj⟩}
  refine ⟨range g, mk_range_le.trans ?_, fun x i ↦ ?_⟩
  · rw [mk_prod, mk_sum, lift_id, lift_id, lift_id, lift_id]
    exact (mul_le_mul' (mk_le_aleph0.trans hk)
      ((add_le_add hc (mk_anchors_le f)).trans_eq (add_eq_self hk))).trans_eq (mul_eq_self hk)
  rcases x with ⟨t, a | s⟩
  · refine ⟨(t, .inl ⟨i, _, mem_range_self (a : f.B)⟩), ?_⟩
    ext y
    simp [g, checkAt]
  exact ⟨(t, .inr s), rfl⟩

private theorem node_basic (t : List ℕ) (b : f.anchors) (n : ℕ) :
    ∃ i ∈ b.val.dom, ∀ c : f.B, Near b.val i c.val →
      (⟨t, .inl c⟩ : X h f) ∈ Layers.Point.basic (⟨t, .inr b⟩ : X h f) n := by
  obtain ⟨i, hi, he⟩ := Layers.Branches.realizes_node (f := input h f) b.property n
  refine ⟨i, hi, fun c hc ↦ ?_⟩
  obtain ⟨m, hm⟩ := he c hc
  apply Layers.Point.captured (m := m)
  change Layers.Branches.test (f := input h f) (.inr b) n ≤
    Layers.Branches.test (f := input h f) (.inl c) m
  intro d hd
  obtain rfl := Finset.mem_singleton.mp hd
  refine ⟨_, Finset.mem_singleton_self _, ?_⟩
  rintro ⟨a, l⟩ ⟨hl, rfl⟩
  obtain ⟨j, hj, hsplit, hlt⟩ := hm.2.2
  exact ⟨hm.1.trans hl, hm.2.1, j, hj, hsplit, hlt.trans_le hl⟩

private theorem stable_limit (x : X h f) (s : ℕ → I) (y : ℕ → X h f) (hs : Monotone s)
    (hy : ∀ᶠ n in atTop, y n ∈ checkAt x (s n) ∧ y n ∉ checkAt x (s (n + 1))) :
    ∃ z : X h f, ∀ u : ℕ → X h f, (∀ᶠ n in atTop, u n ∈ checkAt (y n) (s (n + 1))) →
      Tendsto u atTop (𝓝 z) := by
  classical
  rcases x with ⟨t, a | v⟩
  case inr =>
    obtain ⟨n, h₁, h₂⟩ := hy.exists
    exact (h₂ h₁).elim
  let R := {i : I | ∃ n, i ≤ s n}
  let p : Node I := ⟨R, fun i ↦ if i ∈ R then a.val i else false,
    ⟨s, fun _ ↦ Iff.rfl⟩, fun _ hi ↦ ite_eq_right hi⟩
  have he (i : I) (hi : i ∈ p.dom) : p.bits i = a.val i := ite_eq_left hi
  have hall (i : I) (hi : i ∈ p.dom) : ∀ᶠ n in atTop,
      ∀ w ∈ checkAt (y n) (s (n + 1)), ∃ c : f.B, w = ⟨t, .inl c⟩ ∧ Near p i c.val := by
    obtain ⟨k, hk⟩ := hi
    filter_upwards [hy, eventually_ge_atTop k] with n hn hkn
    obtain ⟨b, hb, ha⟩ := hn.1
    have hd : ∃ j ≤ s (n + 1), b.val j ≠ a.val j := by
      by_contra! ho
      exact hn.2 ⟨b, hb, ho⟩
    obtain ⟨j, hj, hd⟩ := hd
    rw [hb]
    intro w hw
    obtain ⟨c, hc, he'⟩ := hw
    refine ⟨c, hc, fun l hl ↦ ?_, j, ⟨n + 1, hj⟩, ?_⟩
    · have hle := hl.trans (hk.trans (hs hkn))
      exact (he' l (hle.trans (hs (Nat.le_succ _)))).trans
        ((ha l hle).trans (he l (p.mem_of_le ⟨k, hk⟩ hl)).symm)
    · rw [he' j hj, he j ⟨n + 1, hj⟩]
      exact hd
  have hp : p ∈ f.anchors := by
    refine ⟨⟨a, fun i hi ↦ (he i hi).symm⟩, fun i hi ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hall i hi).exists
    obtain ⟨c, _, hc⟩ := hn _ (self_checkAt _ _)
    exact ⟨c, hc⟩
  let b : f.anchors := ⟨p, hp⟩
  refine ⟨⟨t, .inr b⟩, fun u hu ↦ tendsto_nhds.mpr ?_⟩
  intro V ho hv
  obtain ⟨n, hn⟩ := Layers.Point.open_iff.mp ho _ hv
  obtain ⟨i, hi, h'⟩ := node_basic (h := h) t b n
  filter_upwards [hu, hall i hi] with k hk h
  obtain ⟨c, heq, hc⟩ := h _ hk
  change u k ∈ V
  rw [heq]
  exact hn (h' c hc)

/-- Countable powers of the layered branch space still have small Lindelöf degree. -/
theorem power_lindelof (h : aleph 1 ≤ μ) (f : Family μ) :
    lindelofDegree (ℕ → Layers.Point (scheme h f)) ≤ aleph 1 := by
  obtain ⟨T, ht, hp⟩ := small_tests h f
  exact power_lindelof_of_tests (aleph0_le_aleph _) checkAt self_checkAt checkAt_separate
    ht hp stable_limit

assert_standard_axioms power_lindelof

end TopologyByExample.Cardinals.SingularTests

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.LargePowerSingularProduct
section _Consolidated_008

/-!
# The six cardinal functions of the layered countable power

The first-countable layered space has density and weight equal to its
size. The countable power preserves these values and keeps cellularity
and Lindelöf degree at most ℵ₁, but its cardinality is the countable
power of the number of branches. At ℵ_ω this is a strict increase.
A discrete summand of size ℵ₁ gives exact values for the two bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.SingularTests

open Layers

/-- The countable power realises a jump in size at the first singular cardinal. -/
theorem exists_product {μ : Cardinal.{0}} (f : Family μ) (hc : 𝔠 < μ)
    (hm : μ ≤ aleph Ordinal.omega0) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, μ, aleph 1, ℵ₀, μ ^ ℵ₀] := by
  have h := aleph_one_le_continuum.trans hc.le
  have hk := aleph0_le_aleph (1 : Ordinal.{0})
  have := DiscreteCard.infinite hk
  obtain ⟨hcell, hd, hw, hχ, hs⟩ := power_bounds _ (density_eq f h hc hm)
  have hl := power_lindelof h f
  have hle : aleph 1 ≤ μ ^ ℵ₀ :=
    h.trans ((hd.ge.trans (density_le_card _)).trans_eq hs)
  refine ⟨(ℕ → Point (scheme h f)) ⊕ DiscreteCard (aleph 1), inferInstance, inferInstance,
    inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, hcell, hd, hw, hχ, hs, hl, hle, h,
    DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk,
    DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk,
    DiscreteCard.character_eq, DiscreteCard.card_eq hk]

assert_standard_axioms exists_product

end TopologyByExample.Cardinals.SingularTests

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.LargePowerSingularSum
section _Consolidated_009

/-!
# Combining first-countable constructions

Partial punctures adjust the weight. An isolated layer raises cellularity
and a dense refinement raises the Lindelöf degree. A finite disjoint sum
takes the coordinatewise maximum of the six values.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.SingularTests

private theorem exists_sum_of (f : Family (aleph Ordinal.omega0))
    {c μ w L θ : Cardinal.{0}} (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0)
    (hc₁ : aleph 1 ≤ c) (hc₂ : c ≤ μ) (hw : μ ≤ w) (hws : w ≤ θ)
    (hl : aleph 1 ≤ L) (hlw : L ≤ w) (hl' : L ≤ μ ∨ L = θ)
    (ht : θ = μ ∨ θ = μ ^ ℵ₀)
    (hb : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, μ, aleph 1, ℵ₀, θ]) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![c, μ, w, L, ℵ₀, θ] := by
  have ha : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, w, aleph 1, ℵ₀, θ] := by
    rcases hw.eq_or_lt with rfl | h
    · exact hb
    obtain ⟨X, t, hi, ht₂, hv⟩ := hb
    exact exists_weight hv h hws
  obtain ⟨X, tx, hix, htx, hx⟩ := ha
  obtain ⟨g⟩ := f.restrict (hc₂.trans hm)
  obtain ⟨Y, ty, hiy, hty, hy⟩ := exists_cells g hc₁
  have hv : ∃ (Z : Type) (_ : TopologicalSpace Z) (d v : Cardinal.{0}), Infinite Z ∧ T2Space Z ∧
      d ≤ μ ∧ v ≤ w ∧ classicSixVec Z = ![aleph 1, d, v, L, ℵ₀, L] := by
    rcases hl' with h | rfl
    · obtain ⟨g⟩ := f.restrict (h.trans hm)
      obtain ⟨Z, tz, d, v, hi, htz, hd, hv, he⟩ := Layers.exists_L_le (scheme hl g)
      exact ⟨Z, tz, d, v, hi, htz, hd.trans h, hv.trans hlw, he⟩
    · obtain ⟨g⟩ := f.restrict hm
      have h := hc₁.trans hc₂
      obtain ⟨Z, tz, hi, htz, he⟩ := Layers.exists_largerL (scheme h g)
        (density_eq g h hc hm) ht
      exact ⟨Z, tz, μ, L, hi, htz, le_rfl, hlw, he⟩
  obtain ⟨Z, tz, d, v, hiz, htz, hd, hv, hz⟩ := hv
  refine ⟨(X ⊕ Y) ⊕ Z, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sum, hx, hy, hz]
  fin_cases i <;> simp [hc₁, hc₂, hc₂.trans hw, hc₂.trans (hw.trans hws), hl, hd, hv,
    hlw.trans hws]

/-- Simultaneous adjustment of cellularity, weight and Lindelöf degree. -/
theorem exists_sum (f : Family (aleph Ordinal.omega0))
    {c μ w L θ : Cardinal.{0}} (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0)
    (hc₁ : aleph 1 ≤ c) (hc₂ : c ≤ μ) (hw : μ ≤ w) (hws : w ≤ θ)
    (hl : aleph 1 ≤ L) (hlw : L ≤ w) (hl' : L ≤ μ ∨ L = θ)
    (ht : θ = μ ∨ θ = μ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![c, μ, w, L, ℵ₀, θ] := by
  refine exists_sum_of f hc hm hc₁ hc₂ hw hws hl hlw hl' ht ?_
  obtain ⟨g⟩ := f.restrict hm
  rcases ht with rfl | rfl
  · exact exists_base g hc hm
  · exact exists_product g hc hm

open Set

/-- Refine a dense subspace of any size strictly above the density, to raise
the Lindelöf degree without changing any other coordinate of the sum. -/
theorem raise_degree {X : Type} [TopologicalSpace X] [Infinite X] [T2Space X]
    {c μ w L θ : Cardinal.{0}} (hv : classicSixVec X = ![c, μ, w, aleph 1, ℵ₀, θ])
    (hl : μ < L) (hlw : L ≤ w) (hls : L ≤ θ) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Infinite Z ∧ T2Space Z ∧
      classicSixVec Z = ![c, μ, w, L, ℵ₀, θ] := by
  have hc : cellularity X = c := congrFun hv 0
  have hd : density X = μ := congrFun hv 1
  have hχ : character X = ℵ₀ := congrFun hv 4
  have hs : card X = θ := congrFun hv 5
  have hω := (aleph0_le_cellularity X).trans_eq hc
  have hcm := hc.ge.trans ((cellularity_le_density X).trans_eq hd)
  have hl₀ := hω.trans (hcm.trans hl.le)
  obtain ⟨D, hD, hm⟩ := exists_dense_mk_le_density X
  obtain ⟨U, hu⟩ := le_mk_iff_exists_set.mp (hls.trans_eq (hs.symm.trans (card_eq_mk X)))
  let E := D ∪ U
  have he : #E = L := by
    refine le_antisymm ((mk_union_le _ _).trans ?_)
      (hu.ge.trans (mk_le_mk_of_subset subset_union_right))
    exact (add_le_add ((hm.trans_eq hd).trans hl.le) hu.le).trans_eq (Cardinal.add_eq_self hl₀)
  have : Infinite E := aleph0_le_mk_iff.mp (hl₀.trans_eq he.symm)
  have hde : Dense E := hD.mono subset_union_left
  let B := (Subtype.val : E → X) ⁻¹' D
  have hb : Dense B := by
    rw [dense_iff_inter_open]
    rintro V hv' ⟨x, hx⟩
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv'
    obtain ⟨y, hy, hyd⟩ := dense_iff_inter_open.mp hD W hw ⟨x.val, hx⟩
    exact ⟨⟨y, Or.inl hyd⟩, hy, hyd⟩
  have hbμ : #B ≤ μ := by
    let f (x : B) : D := ⟨x.val.val, x.property⟩
    have hi : Function.Injective f :=
      fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun x : D ↦ x.val) h))
    exact (mk_le_of_injective hi).trans (hm.trans_eq hd)
  have hu' : #(univ : Set E) = L := mk_univ.trans he
  have hbc : #(Bᶜ : Set E) = L := by
    rw [Set.compl_eq_univ_sdiff, mk_sdiff_eq_left infinite_univ
      (hbμ.trans_lt (hl.trans_eq hu'.symm)), hu']
  have hce : cellularity E ≤ c := (cellularity_dense_subtype hde).le.trans_eq hc
  have hχe := le_antisymm ((character_subtype_le E).trans_eq hχ) (aleph0_le_character E)
  obtain ⟨Y, t, d, hi, ht, _, hd', hy⟩ := PlateauDense.exists_vec hω hcm hl.le
    hce hχe ((card_eq_mk E).trans he) B hb hbμ hbc.ge
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
  have hl₁ := (aleph_one_le_iff.mpr ((hω.trans hcm).trans_lt hl))
  funext i
  rw [classicSixVec_sum, hv, hy]
  fin_cases i <;> simp [hd', hlw, hl₁, hls]

/-- All degrees between ℵ₁ and the prescribed weight are possible. -/
theorem exists_sum_general (f : Family (aleph Ordinal.omega0))
    {c μ w L θ : Cardinal.{0}} (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0)
    (hc₁ : aleph 1 ≤ c) (hc₂ : c ≤ μ) (hw : μ ≤ w) (hws : w ≤ θ)
    (hl : aleph 1 ≤ L) (hlw : L ≤ w) (ht : θ = μ ∨ θ = μ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![c, μ, w, L, ℵ₀, θ] := by
  rcases le_or_gt L μ with h | h
  · exact exists_sum f hc hm hc₁ hc₂ hw hws hl hlw (Or.inl h) ht
  obtain ⟨X, t, hi, ht₂, hv⟩ := exists_sum f hc hm hc₁ hc₂ hw hws le_rfl (hl.trans hlw)
    (Or.inl (hc₁.trans hc₂)) ht
  exact raise_degree hv h hlw (hlw.trans hws)

assert_standard_axioms exists_sum_general

end TopologyByExample.Cardinals.SingularTests

end

end _Consolidated_009

-- Source: TopologyByExample.Cardinals.LargePowerSingularRecipes
section _Consolidated_010

/-!
# Profiles at a singular density

The number of branches fixes the density at ℵ_ω. Its countable power
is strictly larger by König's theorem. The two successors of the continuum
still lie below ℵ_ω and supply the intermediate levels for cellularity
and Lindelöf degree. The weight is either the density or the size of
the countable power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

namespace SingularRecipes

/-- The strictly ordered cardinal levels used at singular density. -/
noncomputable def scale : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => ℵ₁
  | 2 => aleph 2
  | 3 => 𝔠
  | 4 => Order.succ 𝔠
  | 5 => Order.succ (Order.succ 𝔠)
  | 6 => aleph Ordinal.omega0
  | n + 7 => (Order.succ^[n]) (aleph Ordinal.omega0 ^ ℵ₀)

/-- Arithmetic needed for all eight levels to be distinct. -/
abbrev Hyp : Prop := aleph.{0} 2 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0

theorem scale_strictMono (h : Hyp) : StrictMono scale := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  match n with
  | 0 => exact aleph0_lt_aleph_one
  | 1 => exact aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 2)
  | 2 => exact h.1
  | 3 => exact Order.lt_succ _
  | 4 => exact Order.lt_succ _
  | 5 =>
    have hl := isNormal_aleph.{0}.map_isSuccLimit Ordinal.isSuccLimit_omega0
    exact hl.succ_lt (hl.succ_lt h.2)
  | 6 =>
    have ht := Cardinal.lt_power_cof_ord (aleph0_le_aleph Ordinal.omega0.{0})
    rw [ord_aleph, Ordinal.cof_omega Ordinal.isSuccLimit_omega0, Ordinal.cof_omega0] at ht
    exact ht
  | n + 7 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

/-- Levels of cellularity, weight, Lindelöf degree and cardinality respectively. -/
abbrev Params := ℕ × ℕ × ℕ × ℕ

/-- Normalising a choice of levels to its weak order. -/
def rank (p : Params) : Rank8 :=
  denseRankNat8 ![0, 3, p.1, 6, p.2.1, p.2.2.1, 0, p.2.2.2]

/-- The order constraints of the sum construction at these levels. -/
def valid (p : Params) : Bool :=
  let (c, w, L, t) := p
  decide (1 ≤ c ∧ c ≤ 6 ∧ 6 ≤ w ∧ w ≤ t ∧ 1 ≤ L ∧ L ≤ w ∧ t ≤ 7)

/-- Choices of levels for profiles excluded by GCH. -/
def recipes : List Params :=
  [(3, 6, 3, 7), (3, 6, 6, 7), (3, 7, 3, 7), (3, 7, 6, 7), (3, 7, 7, 7), (3, 6, 4, 6),
   (3, 6, 4, 7), (3, 7, 4, 7), (6, 6, 3, 7), (6, 7, 3, 7), (4, 6, 3, 6), (4, 6, 3, 7),
   (4, 6, 4, 7), (4, 6, 6, 7), (4, 7, 3, 7), (4, 7, 4, 7), (4, 7, 6, 7), (4, 7, 7, 7),
   (4, 6, 5, 6), (4, 6, 5, 7), (4, 7, 5, 7), (6, 6, 4, 7), (6, 7, 4, 7), (5, 6, 4, 6),
   (5, 6, 4, 7), (5, 7, 4, 7), (1, 6, 1, 6), (1, 6, 1, 7), (1, 6, 3, 6), (1, 6, 3, 7),
   (1, 6, 6, 6), (1, 6, 6, 7), (1, 7, 1, 7), (1, 7, 3, 7), (1, 7, 6, 7), (1, 7, 7, 7),
   (1, 6, 4, 6), (1, 6, 4, 7), (1, 7, 4, 7), (3, 6, 1, 6), (3, 6, 1, 7), (3, 7, 1, 7),
   (6, 6, 1, 6), (6, 6, 1, 7), (6, 7, 1, 7), (4, 6, 1, 6), (4, 6, 1, 7), (4, 7, 1, 7),
   (1, 6, 2, 6), (1, 6, 2, 7), (1, 7, 2, 7), (2, 6, 1, 6), (2, 6, 1, 7), (2, 7, 1, 7)]

theorem recipes_valid : recipes.all valid = true := by decide +kernel

theorem rank_realised (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : Hyp) {p : Params} (hp : valid p = true) : Realised (rank p) := by
  obtain ⟨c, w, L, t⟩ := p
  simp only [valid, decide_eq_true_eq] at hp
  obtain ⟨hc, hc', hw, hwt, hl, hlw, ht⟩ := hp
  have hm := (scale_strictMono h).monotone
  have hl' : scale L ≤ scale 6 ∨ scale L = scale t := by
    rcases show L ≤ 6 ∨ L = t by omega with hle | he
    · exact Or.inl (hm hle)
    exact Or.inr (congrArg scale he)
  have hs : scale t = scale 6 ∨ scale t = scale 6 ^ ℵ₀ := by
    rcases show t = 6 ∨ t = 7 by omega with rfl | rfl
    · exact Or.inl rfl
    exact Or.inr rfl
  obtain ⟨X, tx, hi, hT, hv⟩ := SingularTests.exists_sum f h.2 le_rfl
    (hm hc) (hm hc') (hm hw) (hm hwt) (hm hl) (hm hlw) hl' hs
  refine ⟨X, tx, hi, hT, ?_⟩
  let v : Fin 8 → ℕ := ![0, 3, c, 6, w, L, 0, t]
  have he : classicEightVec X = fun i ↦ scale (v i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (scale_strictMono h)]
  rfl

private theorem hyp_of_six
    (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0) : Hyp := by
  have h₂ : (2 : Ordinal) < 6 := by exact_mod_cast (by decide : (2 : ℕ) < 6)
  exact ⟨(aleph_lt_aleph.mpr h₂).trans h.1, h.2⟩

end SingularRecipes

/-- First-countable profiles obtained simultaneously from a family at ℵ_ω. -/
def singularGaps : List Rank8 := SingularRecipes.recipes.map SingularRecipes.rank

theorem singularGaps_summary :
    singularGaps.length = 54 ∧ isStrictlySorted (singularGaps.map Rank8.key) = true ∧
      singularGaps.all (fun r ↦ !r.isGchRule) = true := by
  decide +kernel

theorem singularGaps_length : singularGaps.length = 54 := singularGaps_summary.1

theorem singularGaps_sorted : isStrictlySorted (singularGaps.map Rank8.key) = true :=
  singularGaps_summary.2.1

theorem singularGaps_nodup : singularGaps.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key singularGaps singularGaps_sorted

theorem singularGaps_not_gch {r : Rank8} (hr : r ∈ singularGaps) : r.isGchRule = false := by
  simpa using List.all_eq_true.mp singularGaps_summary.2.2 r hr

/-- All 54 profiles share a single sufficient hypothesis. -/
theorem singularGaps_realised (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : aleph 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0)
    {r : Rank8} (hr : r ∈ singularGaps) : Realised r := by
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hr
  exact SingularRecipes.rank_realised f (SingularRecipes.hyp_of_six h)
    (List.all_eq_true.mp SingularRecipes.recipes_valid p hp)

/-- The same construction gives the first-countable profile allowed by GCH. -/
theorem smallDegree_of_singular (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : aleph 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0) : Realised smallDegree := by
  have he : smallDegree = SingularRecipes.rank (3, 6, 3, 6) := by decide +kernel
  rw [he]
  exact SingularRecipes.rank_realised f (SingularRecipes.hyp_of_six h) (by decide)

assert_standard_axioms singularGaps_realised
assert_standard_axioms smallDegree_of_singular

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_010

-- Source: TopologyByExample.Cardinals.LargePowerSingularObstructions
section _Consolidated_011

/-!
# Conditional witnesses beyond the singular cardinal countable power bound

The 32 orders excluded by the countable power bound have one or two levels
strictly between density and cardinality. A countable power of the layered
space supplies the cardinality. The first and, if needed, second successors
of the density supply the intermediate levels. These implications assume
a sufficiently large countable power along with a suitable branch family.
They do not establish the consistency of those assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage
namespace SingularRecipes

private noncomputable abbrev μ := aleph.{0} Ordinal.omega0

private noncomputable def extended (two : Bool) : ℕ → Cardinal.{0}
  | 7 => Order.succ μ
  | 8 => if two then Order.succ (Order.succ μ) else μ ^ ℵ₀
  | n + 9 => (Order.succ^[n]) (if two then μ ^ ℵ₀ else Order.succ (μ ^ ℵ₀))
  | k => scale k

private def bound (two : Bool) : Prop :=
  (if two then Order.succ (Order.succ μ) else Order.succ μ) < μ ^ ℵ₀

private theorem extended_strictMono (h : Hyp) {two : Bool} (hs : bound two) :
    StrictMono (extended two) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  have hm := scale_strictMono h
  match n with
  | 0 => exact hm (Nat.lt_succ_self 0)
  | 1 => exact hm (Nat.lt_succ_self 1)
  | 2 => exact hm (Nat.lt_succ_self 2)
  | 3 => exact hm (Nat.lt_succ_self 3)
  | 4 => exact hm (Nat.lt_succ_self 4)
  | 5 => exact hm (Nat.lt_succ_self 5)
  | 6 => exact Order.lt_succ μ
  | 7 =>
    cases two
    · exact hs
    exact Order.lt_succ (Order.succ μ)
  | 8 =>
    cases two
    · exact Order.lt_succ (μ ^ ℵ₀)
    exact hs
  | n + 9 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

private def allowed (two : Bool) (p : Params) : Bool :=
  let (c, w, L, t) := p
  decide (1 ≤ c ∧ c ≤ 6 ∧ 6 ≤ w ∧ w ≤ t ∧ 1 ≤ L ∧ L ≤ w ∧ t = if two then 9 else 8)

private theorem realised_extended (f : SingularTests.Family μ)
    (h : Hyp) {two : Bool} (hs : bound two) {p : Params} (hp : allowed two p = true) :
    Realised (rank p) := by
  obtain ⟨c, w, L, t⟩ := p
  simp only [allowed, decide_eq_true_eq] at hp
  obtain ⟨hc, hc', hw, hwt, hl, hlw, ht⟩ := hp
  have hm := (extended_strictMono h hs).monotone
  have he : extended two t = μ ^ ℵ₀ := by rw [ht]; cases two <;> rfl
  obtain ⟨X, tx, hi, hT, hv⟩ := SingularTests.exists_sum_general f h.2 le_rfl
    (hm hc) (hm hc') (hm hw) (hm hwt) (hm hl) (hm hlw) (Or.inr he)
  refine ⟨X, tx, hi, hT, ?_⟩
  let v : Fin 8 → ℕ := ![0, 3, c, 6, w, L, 0, t]
  have he' : classicEightVec X = fun i ↦ extended two (v i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he', denseRank8_comp_strictMono (extended_strictMono h hs)]
  rfl

/-- The 28 choices with one intermediate level. -/
def single : List Params :=
  [(3, 7, 3, 8), (3, 7, 6, 8), (3, 7, 7, 8), (3, 8, 7, 8), (3, 7, 4, 8), (6, 7, 3, 8),
   (6, 7, 6, 8), (6, 7, 7, 8), (6, 8, 7, 8), (4, 7, 3, 8), (4, 7, 4, 8), (4, 7, 6, 8),
   (4, 7, 7, 8), (4, 8, 7, 8), (4, 7, 5, 8), (6, 7, 4, 8), (5, 7, 4, 8), (1, 7, 1, 8),
   (1, 7, 3, 8), (1, 7, 6, 8), (1, 7, 7, 8), (1, 8, 7, 8), (1, 7, 4, 8), (3, 7, 1, 8),
   (6, 7, 1, 8), (4, 7, 1, 8), (1, 7, 2, 8), (2, 7, 1, 8)]

/-- The four choices with two intermediate levels. -/
def double : List Params :=
  [(3, 8, 7, 9), (6, 8, 7, 9), (4, 8, 7, 9), (1, 8, 7, 9)]

private theorem single_valid : single.all (allowed false) = true := by decide +kernel
private theorem double_valid : double.all (allowed true) = true := by decide +kernel

end SingularRecipes

open SingularRecipes

/-- Orders with one level strictly between density and cardinality. -/
def singleSuccObstructions : List Rank8 := single.map rank

/-- Orders with two levels strictly between density and cardinality. -/
def doubleSuccObstructions : List Rank8 := double.map rank

private theorem counts :
    singleSuccObstructions.length = 28 ∧ doubleSuccObstructions.length = 4 ∧
    singleSuccObstructions.all (fun r ↦ decide (r.d + 2 = r.card)) = true ∧
    doubleSuccObstructions.all (fun r ↦ decide (r.d + 3 = r.card)) = true ∧
    schObstructions.all (fun r ↦ decide (r ∈ singleSuccObstructions ++
      doubleSuccObstructions)) = true := by
  decide +kernel

theorem singleSuccObstructions_length : singleSuccObstructions.length = 28 := counts.1

theorem doubleSuccObstructions_length : doubleSuccObstructions.length = 4 := counts.2.1

theorem schObstructions_partition :
    schObstructions.Perm (singleSuccObstructions ++ doubleSuccObstructions) := by
  refine (List.subperm_of_subset schObstructions_nodup ?_).perm_of_length_le ?_
  · intro r hr
    exact of_decide_eq_true (List.all_eq_true.mp counts.2.2.2.2 r hr)
  simp [singleSuccObstructions_length, doubleSuccObstructions_length,
    schObstructions_length]

theorem singleSuccObstructions_subset : singleSuccObstructions ⊆ schObstructions :=
  fun _ hr ↦ schObstructions_partition.mem_iff.mpr (List.mem_append_left _ hr)

theorem doubleSuccObstructions_subset : doubleSuccObstructions ⊆ schObstructions :=
  fun _ hr ↦ schObstructions_partition.mem_iff.mpr (List.mem_append_right _ hr)

/-- One strict intermediate cardinal suffices for 28 orders. -/
theorem singleSuccObstructions_realised (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : aleph 2 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0)
    (hs : Order.succ (aleph.{0} Ordinal.omega0) < aleph Ordinal.omega0 ^ ℵ₀)
    {r : Rank8} (hr : r ∈ singleSuccObstructions) : Realised r := by
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hr
  exact realised_extended f h (two := false) hs (List.all_eq_true.mp single_valid p hp)

/-- Two strict intermediate cardinals suffice for all 32 orders excluded
by the countable power bound. -/
theorem schObstructions_realised (f : SingularTests.Family (aleph Ordinal.omega0))
    (h : aleph 2 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} Ordinal.omega0)
    (hs : Order.succ (Order.succ (aleph.{0} Ordinal.omega0)) < aleph Ordinal.omega0 ^ ℵ₀)
    {r : Rank8} (hr : r ∈ schObstructions) : Realised r := by
  rcases List.mem_append.mp (schObstructions_partition.mem_iff.mp hr) with h₁ | h₂
  · exact singleSuccObstructions_realised f h ((Order.lt_succ _).trans hs) h₁
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp h₂
  exact realised_extended f h (two := true) hs (List.all_eq_true.mp double_valid p hp)

assert_standard_axioms singleSuccObstructions_realised
assert_standard_axioms schObstructions_realised

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_011

-- Source: TopologyByExample.Cardinals.SpectrumRelative
section _Consolidated_012

/-!
# The exact model input for the 32 countable power obstructions

A single initial model with CH and a sufficiently large countable power at
ℵ_ω suffices for all the positive hypotheses. GCH supplies the negative
hypothesis. Only the positive construction requires the initial model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing
open scoped Ordinal

namespace TopologyByExample.Cardinals.Coverage

theorem continuum_interval_of_seven (h : (𝔠 : Cardinal.{0}) = aleph 7) :
    aleph.{0} 2 < 𝔠 ∧ (𝔠 : Cardinal.{0}) < aleph ω := by
  rw [h]
  exact ⟨aleph_lt_aleph.mpr (by exact_mod_cast (by decide : (2 : ℕ) < 7)),
    aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 7)⟩

theorem excluded_by_gch {r : Rank8} (hr : r ∈ schObstructions) (h : GCH.{0}) : ¬Realised r := by
  rintro ⟨X, t, hi, ht, he⟩
  exact not_realised_of_sch (sch_of_gch h) hr X he

/-- A lower bound of ℵ_(ω+2) in the initial model suffices for the 28
orders with just one intermediate level. -/
def singleSuccSplit
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ Singular.CountablePowerIn M.carrier 2)
    {r : Rank8} (hr : r ∈ singleSuccObstructions) :
    SplitByConsistentHypotheses (Realised r) where
  pos := Nonempty (SingularTests.Family (aleph ω)) ∧ (𝔠 : Cardinal.{0}) = aleph 7 ∧
    Order.succ (aleph.{0} ω) < (aleph.{0} ω) ^ ℵ₀
  neg := GCH.{0}
  posConsistent := Singular.singularFamilyGapConsistentWithZFC 1 h
  negConsistent := gchConsistentWithZFC
  of_pos hp :=
    singleSuccObstructions_realised hp.1.some (continuum_interval_of_seven hp.2.1) hp.2.2 hr
  not_of_neg := excluded_by_gch (singleSuccObstructions_subset hr)

/-- A lower bound of ℵ_(ω+3) in the initial model suffices for all 32 orders. -/
def obstructionSplit
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ Singular.CountablePowerIn M.carrier 3)
    {r : Rank8} (hr : r ∈ schObstructions) :
    SplitByConsistentHypotheses (Realised r) where
  pos := Nonempty (SingularTests.Family (aleph ω)) ∧ (𝔠 : Cardinal.{0}) = aleph 7 ∧
    Order.succ (Order.succ (aleph.{0} ω)) < (aleph.{0} ω) ^ ℵ₀
  neg := GCH.{0}
  posConsistent := Singular.singularFamilyGapConsistentWithZFC 2 h
  negConsistent := gchConsistentWithZFC
  of_pos hp := schObstructions_realised hp.1.some (continuum_interval_of_seven hp.2.1) hp.2.2 hr
  not_of_neg := excluded_by_gch hr

assert_standard_axioms singleSuccSplit
assert_standard_axioms obstructionSplit

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_012

-- Source: TopologyByExample.Cardinals.StandardBox
section _Consolidated_013

/-!
# The countable box power of the reals

Pointwise domination gives neighbourhood bases of size 𝔡 by shrinking
box radii. The sequences with no zero coordinates are dense, and any
subfamily still accumulating at zero must have size at least 𝔡. This
gives matching lower bounds on tightness and π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open BoxRealPower CardinalCharacteristics Filter Metric

theorem box_cellularity : 𝔠 ≤ cellularity Space := by
  rw [← mk_real, ← mk_range_eq _ drift_boxes_injective]
  apply mk_le_cellularity
  · rintro _ ⟨r, rfl⟩
    exact ⟨isOpen_unitBox _, ⟨_, mem_unitBox _⟩⟩
  rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
  exact disjoint_drift_boxes (fun he ↦ hne (he ▸ rfl))

private def radius (k : ℕ) : ℝ := 1 / (k + 1 : ℝ)

private theorem radius_pos (k : ℕ) : 0 < radius k := by unfold radius; positivity

private theorem radius_anti : Antitone radius := by
  intro m n h
  apply one_div_le_one_div_of_le (by positivity)
  gcongr

private def around (x : Space) (f : ℕ → ℕ) : Set Space :=
  box (fun i ↦ ball (x.coord i) (radius (f i)))

private theorem around_open (x : Space) (f : ℕ → ℕ) : IsOpen (around x f) :=
  isOpen_box (fun _ ↦ isOpen_ball)

private theorem mem_around (x : Space) (f : ℕ → ℕ) : x ∈ around x f :=
  fun _ ↦ mem_ball_self (radius_pos _)

private theorem around_refines {U : Set Space} {x : Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ g : ℕ → ℕ, ∀ f, g ≤ f → around x f ⊆ U := by
  obtain ⟨_, ⟨V, hV, rfl⟩, hv, hs⟩ := BoxRealPower.basis.isOpen_iff.mp ho x hx
  choose ε hp hr using fun i ↦ Metric.mem_nhds_iff.mp ((hV i).mem_nhds (hv i))
  choose g hg using fun i ↦ exists_nat_one_div_lt (hp i)
  refine ⟨g, fun f hf y hy ↦ hs fun i ↦ hr i ?_⟩
  exact ball_subset_ball ((radius_anti (hf i)).trans (hg i).le) (hy i)

theorem box_character : character Space ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  rw [character_le_iff hk]
  intro x
  obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
  let b (p : ℕ × F) := around x (fun i ↦ max p.1 (p.2.val i))
  refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨around_open _ _, mem_around _ _⟩
  · intro U ho hx
    obtain ⟨g, hg⟩ := around_refines ho hx
    obtain ⟨f, hf, hh⟩ := hd g
    obtain ⟨j, hj⟩ := eventually_atTop.mp hh
    let m := (Finset.range j).sup g
    refine ⟨_, mem_range_self (m, ⟨f, hf⟩), hg _ fun i ↦ ?_⟩
    rcases lt_or_ge i j with h | h
    · exact le_max_of_le_left (Finset.le_sup (f := g) (Finset.mem_range.mpr h))
    exact le_max_of_le_right (hj i h)
  rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]

private def nonzeroCoords : Set Space := {x | ∀ i, x.coord i ≠ 0}

private theorem dense_nonzeroCoords : Dense nonzeroCoords := by
  rw [dense_iff_inter_open]
  intro U ho ⟨x, hx⟩
  obtain ⟨g, hg⟩ := around_refines ho hx
  have h : ∀ i, ∃ r ∈ ball (x.coord i) (radius (g i)), r ≠ 0 := by
    intro i
    by_cases he : x.coord i = 0
    · rw [he]
      have hp := radius_pos (g i)
      refine ⟨radius (g i) / 2, ?_, by positivity⟩
      rw [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos (by positivity)]
      linarith
    exact ⟨_, mem_ball_self (radius_pos _), he⟩
  choose y hy hn using h
  exact ⟨⟨y⟩, hg _ le_rfl hy, hn⟩

private def origin : Space := ⟨fun _ ↦ 0⟩

private theorem dominates_of_mem_closure {D : Set Space} (hd : D ⊆ nonzeroCoords)
    (hx : origin ∈ closure D) : dominatingNumber ≤ #D := by
  choose g hg using fun d : D ↦ fun i ↦ exists_nat_one_div_lt (abs_pos.mpr (hd d.property i))
  refine le_trans (b := #(range g)) (IsDominating.dominatingNumber_le ?_) mk_range_le
  intro f
  obtain ⟨d, hm, hD⟩ := mem_closure_iff.mp hx _ (around_open origin f) (mem_around _ _)
  refine ⟨_, mem_range_self ⟨d, hD⟩, Eventually.of_forall fun i ↦ ?_⟩
  have h : |d.coord i| < radius (f i) := by
    simpa [Real.dist_eq, origin] using mem_ball.mp (hm i)
  exact le_of_not_gt (fun he ↦ (h.trans_le (radius_anti he.le)).not_ge (hg ⟨d, hD⟩ i).le)

theorem box_tightness : dominatingNumber ≤ tightness Space := by
  obtain ⟨D, hd, hb, hx⟩ := (tightness_le_iff (aleph0_le_tightness Space)).mp le_rfl
    nonzeroCoords origin (dense_nonzeroCoords origin)
  exact (dominates_of_mem_closure hd hx).trans hb

theorem box_piCharacter : dominatingNumber ≤ piCharacter Space := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff (aleph0_le_piCharacter Space)).mp le_rfl origin
  choose d hm hd using fun b : B ↦ dense_nonzeroCoords.inter_open_nonempty _
    (ho b.val b.property).1 (ho b.val b.property).2
  refine (dominates_of_mem_closure (D := range d) ?_ ?_).trans (mk_range_le.trans hb)
  · rintro _ ⟨b, rfl⟩
    exact hd b
  rw [_root_.mem_closure_iff]
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ hu hx
  exact ⟨_, hs (hm ⟨b, hB⟩), mem_range_self _⟩

assert_standard_axioms box_cellularity
assert_standard_axioms box_tightness
assert_standard_axioms box_piCharacter
assert_standard_axioms box_character

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_013

-- Source: TopologyByExample.Cardinals.StandardCompact
section _Consolidated_014

/-!
# Weight from networks and local bases

A separating family of pairs of disjoint open sets yields a base of the
same infinite size on any compact Hausdorff space. A network supplies
such a family, so network weight coincides with weight. This recovers
the weight of the one-point compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.Cardinals.Standard

variable {X Y I : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{u}}

/-- Weight cannot increase under passage to an embedded space. -/
theorem weight_le_of_embedding {f : X → Y} (hf : IsEmbedding f) : weight X ≤ weight Y :=
  (weight_homeomorph hf.toHomeomorph).trans_le (weight_subtype_le _)

/-- A union of small bases on open subspaces gives a small base. -/
theorem weight_le_of_open_cover (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ)
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (hw : ∀ i, weight (U i) ≤ κ) : weight X ≤ κ := by
  choose B hb hs using fun i ↦ (weight_le_iff hk).mp (hw i)
  rw [weight_le_iff hk]
  refine ⟨_, isTopologicalBasis_of_cover ho (iUnion_eq_univ_iff.mpr hc) hb, ?_⟩
  exact (mk_iUnion_le _).trans ((mul_le_mul' hi (ciSup_le' fun i ↦
    mk_image_le.trans (hs i))).trans_eq (mul_eq_self hk))

/-- In a compact space the first members of a separating family of pairs
of disjoint open sets form a subbase. -/
theorem weight_le_of_separating_pairs [CompactSpace X] (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ)
    (U V : I → Set X) (ho : ∀ i, IsOpen (U i) ∧ IsOpen (V i) ∧ Disjoint (U i) (V i))
    (hs : ∀ x y : X, x ≠ y → ∃ i, x ∈ U i ∧ y ∈ V i) : weight X ≤ κ := by
  let B (s : Finset I) := ⋂ i ∈ s, U i
  rw [weight_le_iff hk]
  refine ⟨range B, ?_, mk_range_le.trans ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨s, rfl⟩
      exact isOpen_biInter_finset fun i _ ↦ (ho i).1
    intro x W hx hw
    let J := {i : I // x ∈ U i}
    have hcov : Wᶜ ⊆ ⋃ j : J, V j.val := by
      intro y hy
      obtain ⟨i, hu, hv⟩ := hs x y (fun e ↦ hy (e ▸ hx))
      exact mem_iUnion.mpr ⟨⟨i, hu⟩, hv⟩
    obtain ⟨t, ht⟩ := hw.isClosed_compl.isCompact.elim_finite_subcover _
      (fun j : J ↦ (ho j.val).2.1) hcov
    classical
    refine ⟨B (t.image Subtype.val), mem_range_self _, ?_, ?_⟩
    · refine mem_iInter₂.mpr fun i hi ↦ ?_
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      exact j.property
    · intro y hy
      by_contra hn
      obtain ⟨j, hj, hv⟩ := mem_iUnion₂.mp (ht hn)
      exact Set.disjoint_left.mp (ho j.val).2.2
        (mem_iInter₂.mp hy _ (Finset.mem_image_of_mem _ hj)) hv
  · rcases finite_or_infinite I with h | h
    · exact (mk_le_aleph0 (α := Finset I)).trans hk
    · exact (mk_finset_of_infinite I).trans_le hi

/-- A compact Hausdorff space has weight at most its network weight. -/
theorem weight_le_networkWeight_of_compact (X : Type u) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] : weight X ≤ networkWeight X := by
  obtain ⟨N, hn, hs⟩ := exists_network_mk_le_networkWeight X
  let P (p : N × N) (U V : Set X) :=
    IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ p.1.val ⊆ U ∧ p.2.val ⊆ V
  let I := {p : N × N // ∃ U V, P p U V}
  choose U V h using fun i : I ↦ i.property
  have hκ := aleph0_le_networkWeight X
  refine weight_le_of_separating_pairs hκ ?_ U V
    (fun i ↦ ⟨(h i).1, (h i).2.1, (h i).2.2.1⟩) ?_
  · refine (mk_subtype_le _).trans ?_
    rw [mk_prod, lift_id]
    exact (mul_le_mul' hs hs).trans_eq (mul_eq_self hκ)
  · intro x y hxy
    obtain ⟨A, B, ha, hb, hx, hy, hd⟩ := t2_separation hxy
    obtain ⟨a, hna, hxa, haA⟩ := hn x A ha hx
    obtain ⟨b, hnb, hyb, hbB⟩ := hn y B hb hy
    let i : I := ⟨(⟨a, hna⟩, ⟨b, hnb⟩), A, B, ha, hb, hd, haA, hbB⟩
    exact ⟨i, (h i).2.2.2.1 hxa, (h i).2.2.2.2 hyb⟩

/-- In compact Hausdorff spaces weight and network weight coincide. -/
theorem weight_eq_networkWeight_of_compact (X : Type u) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] : weight X = networkWeight X :=
  le_antisymm (weight_le_networkWeight_of_compact X) (networkWeight_le_weight X)

/-- Adjoining the point at infinity does not increase the network weight. -/
theorem networkWeight_onePoint_le (X : Type u) [TopologicalSpace X] :
    networkWeight (OnePoint X) ≤ networkWeight X := by
  obtain ⟨N, hn, hs⟩ := exists_network_mk_le_networkWeight X
  have hκ := aleph0_le_networkWeight X
  rw [networkWeight_le_iff hκ]
  refine ⟨(image OnePoint.some '' N) ∪ {{OnePoint.infty}}, ?_, ?_⟩
  · rintro (_ | x) U ho hx
    · exact ⟨_, Or.inr rfl, rfl, singleton_subset_iff.mpr hx⟩
    · obtain ⟨A, ha, hxa, hs⟩ := hn x _ (ho.preimage OnePoint.continuous_coe) hx
      exact ⟨_, Or.inl (mem_image_of_mem _ ha), mem_image_of_mem _ hxa, image_subset_iff.mpr hs⟩
  · exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hs)
      ((le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hκ)).trans_eq
      (add_eq_self hκ))

/-- One-point compactification does not increase weight in the locally compact Hausdorff case. -/
theorem weight_onePoint_le (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X]
    [T2Space X] : weight (OnePoint X) ≤ weight X :=
  (weight_le_networkWeight_of_compact _).trans
    ((networkWeight_onePoint_le X).trans (networkWeight_le_weight X))

/-- The original space embeds in the compactification, giving equality. -/
theorem weight_onePoint (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X]
    [T2Space X] : weight (OnePoint X) = weight X :=
  le_antisymm (weight_onePoint_le X)
    (weight_le_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding)

/-- Choose a point in each local π-base element from any prescribed dense range. -/
theorem exists_small_accumulating_image {f : I → X} (hf : DenseRange f) (x : X) :
    ∃ S : Set I, #S ≤ piCharacter X ∧ x ∈ closure (f '' S) := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ :=
    (piCharacter_le_iff (aleph0_le_piCharacter X)).mp le_rfl x
  have hex (b : B) : ∃ i, f i ∈ b.val := by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ :=
      (show Dense (range f) from hf).exists_mem_open (ho _ b.property).1 (ho _ b.property).2
    exact ⟨i, h⟩
  choose g hg using hex
  refine ⟨range g, mk_range_le.trans hb, mem_closure_iff.mpr ?_⟩
  intro U hu hx
  obtain ⟨b, h, hs⟩ := hr _ hu hx
  exact ⟨_, hs (hg ⟨b, h⟩), mem_image_of_mem _ (mem_range_self _)⟩

/-- If every countable subset lies in a compact closed set, infinity in
the one-point compactification has uncountable π-character. -/
theorem aleph_one_le_piCharacter_onePoint (X : Type u) [TopologicalSpace X] [NoncompactSpace X]
    (h : ∀ S : Set X, S.Countable → ∃ K : Set X, IsClosed K ∧ IsCompact K ∧ S ⊆ K) :
    ℵ₁ ≤ piCharacter (OnePoint X) := by
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image OnePoint.denseRange_coe
    (OnePoint.infty : OnePoint X)
  obtain ⟨K, hk, hkc, hsk⟩ := h _ (le_aleph0_iff_set_countable.mp (hs.trans hc))
  have ho := OnePoint.isOpen_compl_image_coe.mpr ⟨hk, hkc⟩
  obtain ⟨_, hn, hm⟩ := mem_closure_iff.mp hx _ ho (by simp)
  exact hn (image_mono hsk hm)

assert_standard_axioms weight_onePoint
assert_standard_axioms aleph_one_le_piCharacter_onePoint

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_014

-- Source: TopologyByExample.Cardinals.StandardCountNoetherian
section _Consolidated_015

/-!
# π-weight of almost-disjoint Noetherian spaces

Each nonempty open can miss only finitely many blocks. On the other
hand the complement of every single block is a nonempty open set.
Thus a π-base has at least as many members as there are blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

theorem mk_le_of_countable_cover {I A : Type} {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (ha : #A ≤ κ) (V : A → Set I) (hc : ∀ a, (V a).Countable)
    (hh : ∀ i, ∃ a, i ∈ V a) : #I ≤ κ := by
  have hsub : Set.univ ⊆ ⋃ a, V a := fun i _ ↦ mem_iUnion.mpr (hh i)
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hsub).trans ((mk_iUnion_le _).trans ((mul_le_mul' ha
    (ciSup_le' fun a ↦ (le_aleph0_iff_set_countable.mpr (hc a)).trans hk)).trans_eq
      (mul_eq_self hk)))

theorem mk_le_piWeight_of_omitted {X I : Type} [TopologicalSpace X] (D : I → Set X)
    (ho : ∀ i, IsClosed (D i) ∧ (D i)ᶜ.Nonempty)
    (hf : ∀ V, IsOpen V → V.Nonempty → {i | D i ⊆ Vᶜ}.Countable) :
    #I ≤ piWeight X := by
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := exists_piBase_mk_le_piWeight X
  refine mk_le_of_countable_cover (aleph0_le_piWeight _) hc
    (fun b ↦ {i | D i ⊆ b.valᶜ}) (fun b ↦ hf _ (hb _ b.property).1 (hb _ b.property).2) ?_
  intro i
  obtain ⟨V, hv, hs⟩ := hr _ (ho i).1.isOpen_compl (ho i).2
  exact ⟨⟨V, hv⟩, fun _ hm hu ↦ hs hu hm⟩

open AlmostDisjointNoetherianNat in
theorem almostDisjoint_piWeight : 𝔠 ≤ piWeight AlmostDisjointNoetherianNat := by
  classical
  rw [← show #(ℕ → Bool) = 𝔠 by simp [two_power_aleph0]]
  refine mk_le_piWeight_of_omitted branch ?_ ?_
  · intro i
    refine ⟨isClosed_iff.2 (Or.inr ⟨∅, {i}, finite_empty, by simp⟩), ?_⟩
    obtain ⟨j, hj⟩ := exists_ne i
    have h := not_branch_subset_of_not_mem (F := ∅) finite_empty
      (S := {i}) (g := j) (by simpa using hj)
    have hn : ¬branch j ⊆ branch i := by simpa using h
    obtain ⟨x, -, hx⟩ := not_subset.mp hn
    exact ⟨x, hx⟩
  rintro V hv ⟨x, hx⟩
  rcases isClosed_iff.1 hv.isClosed_compl with he | ⟨F, S, hF, he⟩
  · exact absurd hx (show x ∈ Vᶜ from he.symm ▸ mem_univ x)
  rw [he]
  exact S.countable_toSet.mono fun i hi ↦ by_contra fun hn ↦
    not_branch_subset_of_not_mem hF hn hi

open NoetherianMAD in
theorem noetherianMAD_piWeight : 𝔠 ≤ piWeight Space := by
  have hm : 𝔠 ≤ #infiniteMADFamily := by
    have h := (mk_le_mk_of_subset binaryBranchFamily_subset_infiniteMADFamily)
    have he := mk_range_eq_of_injective injective_binaryBranch
    simp only [lift_id] at he
    rw [binaryBranchFamily, he] at h
    simpa [two_power_aleph0] using h
  refine hm.trans (mk_le_piWeight_of_omitted (fun A ↦ piece (.inl A)) ?_ ?_)
  · intro A
    refine ⟨isClosed_piece _, point, ?_⟩
    rintro ⟨n, -, he⟩
    cases he
  rintro V hv ⟨x, hx⟩
  obtain ⟨F, hf, -, hF⟩ := hv x hx
  refine (hf.preimage Sum.inl_injective.injOn).countable.mono ?_
  intro A hA
  let i : ↥infiniteMADFamily ⊕ Space := .inl A
  by_contra hn
  have hi : (piece i).Infinite :=
    (maximal_infiniteMADFamily.infinite_members _ A.property).image injective_nat.injOn
  refine hi ((hf.biUnion fun j hj ↦ finite_inter (i := i) (j := j)
    (fun he ↦ hn (show i ∈ F from he.symm ▸ hj))).subset ?_)
  intro y hy
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hF (hA hy))
  exact mem_iUnion₂.mpr ⟨j, hj, hy, hyj⟩

assert_standard_axioms almostDisjoint_piWeight
assert_standard_axioms noetherianMAD_piWeight

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_015

-- Source: TopologyByExample.Cardinals.StandardCountBranch
section _Consolidated_016

/-!
# Weight and π-weight of the countable branch space

Neighbourhoods at height zero can omit only finitely many of the given
negative-cut branches. However, below the finitely many excluded cuts
of a given basic open set, the exclusions remove only finitely many
points. Rational rays with finite deletions give a countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CountableCoreExample

theorem branch_weight : 𝔠 ≤ weight Point := by
  classical
  obtain ⟨B, hb, hc⟩ := exists_basis_mk_le_weight Point
  let x (j : ℕ) : Point := ⟨0, 0, j⟩
  let omitted (V : Set Point) := {S : Set ℕ | (∃ j, x j ∈ V) ∧ branch (family S) ⊆ Vᶜ}
  rw [← show #(Set ℕ) = 𝔠 by simp [two_power_aleph0]]
  refine mk_le_of_countable_cover (aleph0_le_weight _) hc (fun b ↦ omitted b.val) ?_ ?_
  · intro b
    by_cases h : ∃ j, x j ∈ b.val
    · obtain ⟨j, hj⟩ := h
      obtain ⟨_, ⟨a, s, F, rfl⟩, hx, hs⟩ :=
        basis.exists_subset_of_mem_open hj (hb.isOpen b.property)
      refine (s.countable_toSet.preimage family_injective).mono ?_
      intro S hS
      by_contra hn
      have ht := (family_cut S).trans_lt
        ((show (-1 : ℝ) < height (x j) by simp [x, height]).trans hx.1)
      have hf := finite_missed (F := F) (s := s) ht hn
      apply infinite_range_of_injective (upper_injective (family S))
      exact hf.subset fun z hz ↦ ⟨.inr hz, fun hu ↦ hS.2 (.inr hz) (hs hu)⟩
    exact (countable_empty).mono fun _ hS ↦ (h hS.1).elim
  intro S
  obtain ⟨j, -, hj⟩ := fresh 0 0 {family S} ∅
  have hn : x j ∉ branch (family S) := hj _ (Finset.mem_singleton_self _)
  obtain ⟨V, hv, hx, hs⟩ := hb.exists_subset_of_mem_open hn (isClosed_branch _).isOpen_compl
  exact ⟨⟨V, hv⟩, ⟨j, hx⟩, fun _ hm hu ↦ hs hu hm⟩

theorem branch_piWeight : piWeight Point = ℵ₀ := by
  classical
  let U (p : ℚ × Finset Point) := basic p.1 ∅ p.2
  refine le_antisymm ((piWeight_le_iff le_rfl).mpr ⟨range U, ⟨?_, ?_⟩,
    mk_range_le.trans mk_le_aleph0⟩) (aleph0_le_piWeight _)
  · rintro _ ⟨⟨q, F⟩, rfl⟩
    obtain ⟨j, hj, hk⟩ := fresh (q - 1) 0 ∅ F
    refine ⟨isOpen_basic _ _ _, ⟨q - 1, 0, j⟩, ?_, hj, hk⟩
    simp [height]
  rintro V ho ⟨x, hx⟩
  obtain ⟨_, ⟨a, s, F, rfl⟩, -, hs⟩ := basis.exists_subset_of_mem_open hx ho
  obtain ⟨b, hb⟩ := (s.finite_toSet.image cut).bddBelow
  obtain ⟨q, -, hq⟩ := exists_rat_btwn
    (show min a b - 1 < min a b from sub_lt_self _ zero_lt_one)
  have hf := s.finite_toSet.biUnion fun k hk ↦ by
    have he := (lt_min_iff.mp hq).2.trans_le (hb (mem_image_of_mem cut hk))
    exact branch_eventually k (p := fun z ↦ q < height z)
      ((lower_tendsto k).eventually_const_lt he) ((upper_tendsto k).eventually_const_lt he)
  refine ⟨_, mem_range_self (q, F ∪ hf.toFinset), ?_⟩
  intro z hz
  have hm := hz.2.1
  simp only [Finset.mem_union, Set.Finite.mem_toFinset, not_or] at hm
  exact hs ⟨hz.1.trans (lt_min_iff.mp hq).1, hm.1, fun k hk hu ↦
    hm.2 (mem_iUnion₂.mpr ⟨k, hk, hu, hz.1.not_gt⟩)⟩

assert_standard_axioms branch_weight
assert_standard_axioms branch_piWeight

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_016

-- Source: TopologyByExample.Cardinals.StandardCountDuplicate
section _Consolidated_017

/-!
# π-weight under duplication and cofinite-point extensions

Any nonempty open set in an Alexandroff duplicate contains a nonempty
finite open set. In the cofinite-point extension of an infinite space
a π-base lifts directly from the open dense original.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open AlexandroffDuplicate

theorem duplicate_piWeight_countable {X : Type} [TopologicalSpace X] [Countable X] :
    piWeight (AlexandroffDuplicate X) = ℵ₀ := by
  let : Countable (AlexandroffDuplicate X) := countable_iff.mpr inferInstance
  let B := {V : Set (AlexandroffDuplicate X) | IsOpen V ∧ V.Nonempty ∧ V.Finite}
  refine le_antisymm ((piWeight_le_iff le_rfl).mpr ⟨B,
    ⟨fun _ h ↦ ⟨h.1, h.2.1⟩, ?_⟩, ?_⟩) (aleph0_le_piWeight _)
  · intro V hv hn
    obtain ⟨A, hs, ho, ha, hf⟩ := finite_open hv hn
    exact ⟨A, ⟨ho, ha, hf⟩, hs⟩
  · refine (mk_le_mk_of_subset (show B ⊆ range (fun s : Finset (AlexandroffDuplicate X) ↦
        (s : Set (AlexandroffDuplicate X))) from ?_)).trans (mk_range_le.trans mk_le_aleph0)
    exact fun V hv ↦ ⟨hv.2.2.toFinset, hv.2.2.coe_toFinset⟩

open CofinitePoint in
theorem cofinitePoint_piWeight_le {X : Type} [TopologicalSpace X] [Infinite X] :
    piWeight (CofinitePoint X) ≤ piWeight X := by
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := exists_piBase_mk_le_piWeight X
  rw [piWeight_le_iff (aleph0_le_piWeight _)]
  refine ⟨Set.image base '' B, ⟨?_, ?_⟩, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨openEmbedding.isOpenMap V (hb _ hv).1, (hb _ hv).2.image base⟩
  intro V ho hn
  obtain ⟨U, hu, hs⟩ := hr _ ho.1 (trace_nonempty ho hn)
  exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mpr hs⟩

open CountableCoreExample

private theorem point_infinite : Infinite Point :=
  Infinite.of_injective (fun j : ℕ ↦ (⟨0, 0, j⟩ : Point)) (by simp [Function.Injective])

theorem duplicateBranch_piWeight : piWeight (AlexandroffDuplicate Point) = ℵ₀ :=
  duplicate_piWeight_countable

theorem duplicateBranch_weight : 𝔠 ≤ weight (AlexandroffDuplicate Point) :=
  branch_weight.trans (weight_le_of_embedding innerEmbedding)

theorem cofiniteBranch_piWeight : piWeight (CofinitePoint Point) = ℵ₀ := by
  let := point_infinite
  exact le_antisymm (cofinitePoint_piWeight_le.trans_eq branch_piWeight) (aleph0_le_piWeight _)

theorem cofiniteBranch_weight : 𝔠 ≤ weight (CofinitePoint Point) :=
  branch_weight.trans (weight_le_of_embedding CofinitePoint.openEmbedding.isEmbedding)

theorem cofiniteDuplicateBranch_piWeight :
    piWeight (CofinitePoint (AlexandroffDuplicate Point)) = ℵ₀ := by
  let := point_infinite
  let : Infinite (AlexandroffDuplicate Point) := Infinite.of_injective _ innerEmbedding.injective
  exact le_antisymm (cofinitePoint_piWeight_le.trans_eq duplicateBranch_piWeight)
    (aleph0_le_piWeight _)

theorem cofiniteDuplicateBranch_weight :
    𝔠 ≤ weight (CofinitePoint (AlexandroffDuplicate Point)) :=
  duplicateBranch_weight.trans (weight_le_of_embedding CofinitePoint.openEmbedding.isEmbedding)

assert_standard_axioms cofiniteDuplicateBranch_piWeight
assert_standard_axioms cofiniteDuplicateBranch_weight

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_017

-- Source: TopologyByExample.Cardinals.StandardLimits
section _Consolidated_018

/-!
# Small complements and isolated points

Countable complements bound the number of points omitted by a family of
open sets. At a point with only such neighbourhoods, isolating families
must be large, but closure can always be witnessed by at most ℵ₁ points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X I : Type u} [TopologicalSpace X]

/-- An injection into the isolated points gives a disjoint family of open singletons. -/
theorem mk_le_cellularity_of_isolated {f : I → X} (hf : Function.Injective f)
    (ho : ∀ i, IsOpen ({f i} : Set X)) : #I ≤ cellularity X := by
  let g := fun i ↦ ({f i} : Set X)
  have hg : Function.Injective g := fun _ _ h ↦ hf (singleton_injective h)
  rw [← mk_range_eq g hg]
  apply mk_le_cellularity
  · rintro _ ⟨i, rfl⟩
    exact ⟨ho i, singleton_nonempty _⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact disjoint_singleton.mpr (fun h ↦ hij (congrArg singleton h))

omit [TopologicalSpace X] in
private theorem mk_le_of_countable_omissions (x : X) (B : Set (Set X)) {κ : Cardinal.{u}}
    (hk : ℵ₀ ≤ κ) (hb : #B ≤ κ) (hc : ∀ b ∈ B, bᶜ.Countable)
    (hs : ∀ y, y ≠ x → ∃ b ∈ B, y ∉ b) : #X ≤ κ := by
  have hcov : (univ : Set X) ⊆ {x} ∪ ⋃ b : B, b.valᶜ := by
    intro y _
    by_cases h : y = x
    · exact Or.inl h
    obtain ⟨b, hB, hy⟩ := hs y h
    exact Or.inr (mem_iUnion.mpr ⟨⟨b, hB⟩, hy⟩)
  have hU : #(⋃ b : B, b.valᶜ) ≤ κ :=
    (mk_iUnion_le _).trans ((mul_le_mul' hb (ciSup_le' fun b ↦
      (le_aleph0_iff_set_countable.mpr (hc _ b.property)).trans hk)).trans_eq (mul_eq_self hk))
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hcov).trans ((mk_union_le _ _).trans
    ((add_le_add ((le_aleph0_iff_set_countable.mpr (countable_singleton x)).trans hk) hU).trans_eq
      (add_eq_self hk)))

/-- Pseudocharacter detects the full size of a T₁ space if some point has
only cocountable neighbourhoods. -/
theorem mk_le_pseudocharacter [T1Space X] (x : X)
    (hc : ∀ U : Set X, IsOpen U → x ∈ U → Uᶜ.Countable) : #X ≤ pseudocharacter X := by
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff
    (X := X) (aleph0_le_pseudocharacter X)).mp le_rfl x
  have hx : x ∈ ⋂₀ B := he.symm ▸ mem_singleton x
  apply mk_le_of_countable_omissions x B (aleph0_le_pseudocharacter X) hb
    (fun b h ↦ hc b (ho b h) (mem_sInter.mp hx b h))
  intro y hy
  by_contra! hn
  exact hy (show y ∈ ({x} : Set X) from he ▸ mem_sInter.mpr hn)

/-- If every nonempty open set has countable complement, even local
π-bases must jointly omit every point but possibly their centre. -/
theorem mk_le_piCharacter [T1Space X] (x : X)
    (hc : ∀ U : Set X, IsOpen U → U.Nonempty → Uᶜ.Countable) : #X ≤ piCharacter X := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff
    (X := X) (aleph0_le_piCharacter X)).mp le_rfl x
  apply mk_le_of_countable_omissions x B (aleph0_le_piCharacter X) hb
    (fun b h ↦ hc b (ho b h).1 (ho b h).2)
  intro y hy
  obtain ⟨b, hB, hsub⟩ := hr _ (isClosed_singleton (X := X) (x := y)).isOpen_compl hy.symm
  exact ⟨b, hB, fun h ↦ hsub h rfl⟩

/-- A small set of isolated points accumulating at each non-isolated
point supplies local π-bases of the same size. -/
theorem piCharacter_le_of_closure {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ)
    (h : ∀ x : X, ¬ IsOpen ({x} : Set X) → ∃ D : Set X, #D ≤ κ ∧
      (∀ d ∈ D, IsOpen ({d} : Set X)) ∧ x ∈ closure D) : piCharacter X ≤ κ := by
  rw [piCharacter_le_iff hk]
  intro x
  have he : ∃ D : Set X, #D ≤ κ ∧ (∀ d ∈ D, IsOpen ({d} : Set X)) ∧ x ∈ closure D := by
    by_cases ho : IsOpen ({x} : Set X)
    · exact ⟨{x}, (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk,
        by simpa using ho, subset_closure (mem_singleton _)⟩
    exact h x ho
  obtain ⟨D, hd, ho, hx⟩ := he
  refine ⟨(fun x ↦ ({x} : Set X)) '' D, ⟨?_, ?_⟩, mk_image_le.trans hd⟩
  · rintro _ ⟨d, hD, rfl⟩
    exact ⟨ho d hD, singleton_nonempty _⟩
  intro U hU hxU
  obtain ⟨d, hdU, hdD⟩ := mem_closure_iff.mp hx _ hU hxU
  exact ⟨{d}, mem_image_of_mem _ hdD, singleton_subset_iff.mpr hdU⟩

omit [TopologicalSpace X] in
/-- A set of size ℵ₁ meets every cocountable set. -/
theorem inter_nonempty {D U : Set X} (hd : #D = ℵ₁) (hc : Uᶜ.Countable) :
    (U ∩ D).Nonempty := by
  by_contra h
  have hs : D ⊆ Uᶜ := fun x hx hu ↦ h ⟨x, hu, hx⟩
  exact (aleph_one_le_iff.mp hd.ge).not_ge (le_aleph0_iff_set_countable.mpr (hc.mono hs))

/-- Cocountable neighbourhoods at all non-isolated points bound tightness. -/
theorem tightness_le_aleph_one
    (hc : ∀ x : X, ¬ IsOpen ({x} : Set X) → ∀ U : Set X, IsOpen U → x ∈ U → Uᶜ.Countable) :
    tightness X ≤ ℵ₁ := by
  rw [tightness_le_iff aleph0_lt_aleph_one.le]
  intro A x hx
  by_cases hm : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr hm,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans aleph0_lt_aleph_one.le,
      subset_closure (mem_singleton _)⟩
  have hn : ¬ IsOpen ({x} : Set X) := by
    intro ho
    obtain ⟨y, hy, hyA⟩ := mem_closure_iff.mp hx _ ho (mem_singleton x)
    exact hm ((mem_singleton_iff.mp hy) ▸ hyA)
  rcases le_total #A ℵ₁ with ha | ha
  · exact ⟨A, Subset.rfl, ha, hx⟩
  obtain ⟨D, hs, hd⟩ := le_mk_iff_exists_subset.mp ha
  exact ⟨D, hs, hd.le, mem_closure_iff.mpr fun U ho hu ↦
    inter_nonempty hd (hc x hn U ho hu)⟩

/-- When every nonempty open is cocountable, every subspace has density at most ℵ₁. -/
theorem hereditaryDensity_le_aleph_one
    (hc : ∀ U : Set X, IsOpen U → U.Nonempty → Uᶜ.Countable) : hereditaryDensity X ≤ ℵ₁ := by
  rw [hereditaryDensity_le_iff aleph0_lt_aleph_one.le]
  intro S
  rw [density_le_iff aleph0_lt_aleph_one.le]
  rcases le_total #S ℵ₁ with hs | hs
  · exact ⟨univ, dense_univ, mk_univ.trans_le hs⟩
  obtain ⟨D, hd⟩ := le_mk_iff_exists_set.mp hs
  refine ⟨D, dense_iff_inter_open.mpr ?_, hd.le⟩
  intro U ho hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨x, hx⟩ := hu
  exact inter_nonempty hd ((hc _ hv ⟨x.val, hx⟩).preimage Subtype.val_injective)

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_018

-- Source: TopologyByExample.Cardinals.StandardFortissimo
section _Consolidated_019

/-!
# Fortissimo spaces

At the added point a local basis must omit each countable subset
of the isolated points. A local π-base has a different requirement.
Singletons from any ℵ₁ isolated points suffice, but a countable family
can always be defeated by removing one isolated point from each open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Fortissimo TopologicalSpace

variable {X : Type u}

theorem fortissimo_cellularity (X : Type u) :
    #X ≤ cellularity (Fortissimo X) :=
  mk_le_cellularity_of_isolated some_injective isOpen_singleton_some

theorem fortissimo_complement {U : Set (Fortissimo X)} (ho : IsOpen U) (h : point ∈ U) :
    Uᶜ.Countable := by
  have hc := (Fortissimo.isOpen_iff.mp ho h).image Fortissimo.some
  rw [← preimage_compl, image_some_preimage_some (by simpa using h)] at hc
  exact hc

theorem fortissimo_pseudocharacter (X : Type u) :
    #(Fortissimo X) ≤ pseudocharacter (Fortissimo X) :=
  mk_le_pseudocharacter point fun _ ↦ fortissimo_complement

theorem fortissimo_tightness (X : Type u) : tightness (Fortissimo X) ≤ ℵ₁ := by
  apply tightness_le_aleph_one
  intro x hn
  cases x with
  | point => exact fun _ ↦ fortissimo_complement
  | coe x => exact (hn (isOpen_singleton_some x)).elim

theorem fortissimo_piCharacter [Uncountable X] : piCharacter (Fortissimo X) = ℵ₁ := by
  apply le_antisymm
  · apply piCharacter_le_of_closure aleph0_lt_aleph_one.le
    intro x hn
    cases x with
    | coe x => exact (hn (isOpen_singleton_some x)).elim
    | point =>
      obtain ⟨D, hd⟩ := le_mk_iff_exists_set.mp
        (aleph_one_le_iff.mpr (aleph0_lt_mk (α := X)))
      refine ⟨Fortissimo.some '' D, mk_image_le.trans_eq hd, ?_, point_mem_closure ?_⟩
      · rintro _ ⟨x, _, rfl⟩
        exact isOpen_singleton_some x
      exact fun hc ↦ (aleph_one_le_iff.mp hd.ge).not_ge (le_aleph0_iff_set_countable.mpr hc)
  apply aleph_one_le_iff.mpr
  by_contra! h
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp h point
  have he (b : B) : ∃ x : X, (x : Fortissimo X) ∈ b.val := by
    obtain ⟨y, hy⟩ := (ho _ b.property).2
    cases y with
    | coe x => exact ⟨x, hy⟩
    | point =>
      have hc := Fortissimo.isOpen_iff.mp (ho _ b.property).1 hy
      by_contra! hn
      exact _root_.not_countable (α := X)
        (countable_univ_iff.mp (hc.mono fun x _ ↦ hn x))
  choose f hf using he
  have : Countable B := mk_le_aleph0_iff.mp hb
  have hc := (countable_range f).image Fortissimo.some
  have hop := (isClosed_of_countable (hc.preimage some_injective)).isOpen_compl
  obtain ⟨b, hB, hsub⟩ := hr _ hop (by simp)
  exact hsub (hf ⟨b, hB⟩) (mem_image_of_mem _ (mem_range_self _))

/-- A cofinal family of countable sets gives the weight upper bound. -/
theorem fortissimo_weight {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (hx : #X ≤ κ)
    (h : CountableCover X κ) : weight (Fortissimo X) ≤ κ := by
  obtain ⟨B, hb, hc, hr⟩ := h
  let f (b : Set X) := (Fortissimo.some '' b)ᶜ
  let g (x : X) := ({(x : Fortissimo X)} : Set (Fortissimo X))
  refine (weight_le_iff hk).mpr ⟨f '' B ∪ range g,
    isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (⟨b, hB, rfl⟩ | ⟨x, rfl⟩)
    · exact (isClosed_of_countable
        (((hc _ hB).image Fortissimo.some).preimage some_injective)).isOpen_compl
    exact isOpen_singleton_some x
  · intro y U hy ho
    cases y with
    | coe x => exact ⟨_, Or.inr (mem_range_self x), rfl, singleton_subset_iff.mpr hy⟩
    | point =>
      obtain ⟨b, hB, hsub⟩ := hr _ (Fortissimo.isOpen_iff.mp ho hy)
      refine ⟨_, Or.inl (mem_image_of_mem _ hB), ?_, fun z hz ↦ ?_⟩
      · simp [f]
      cases z with
      | point => exact hy
      | coe x => exact by_contra fun hn ↦ hz (mem_image_of_mem _ (hsub hn))
  exact (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hb)
    (mk_range_le.trans hx)).trans_eq (add_eq_self hk))

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_019

-- Source: TopologyByExample.Cardinals.StandardFortissimoExamples
section _Consolidated_020

/-!
# Four sizes of Fortissimo space

For ℵ₁ and ℵ₂ use cofinal families on initial segments. For the
continuum and its power set all countable sequences already fit
inside a family of the required cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open FortissimoCardinalities

theorem fortissimo_one_weight : weight (Fortissimo AlephOne) ≤ ℵ₁ := by
  have h : #AlephOne ≤ ℵ₁ := by rw [mk_toType, Ordinal.card_omega]
  exact fortissimo_weight aleph0_lt_aleph_one.le h (CountableCover.alephOne h)

theorem fortissimo_one_piCharacter : piCharacter (Fortissimo AlephOne) = ℵ₁ := by
  let : Uncountable AlephOne := alephOne_uncountable
  exact fortissimo_piCharacter

private theorem mk_two : #AlephTwo = aleph 2 := by rw [mk_toType, Ordinal.card_omega]

theorem fortissimo_two_weight : weight (Fortissimo AlephTwo) ≤ aleph 2 :=
  fortissimo_weight (aleph0_le_aleph _) mk_two.le (CountableCover.alephTwo mk_two.le)

theorem fortissimo_two_cellularity : aleph 2 ≤ cellularity (Fortissimo AlephTwo) :=
  mk_two.ge.trans (fortissimo_cellularity AlephTwo)

theorem fortissimo_two_pseudocharacter :
    #(Fortissimo AlephTwo) ≤ pseudocharacter (Fortissimo AlephTwo) :=
  fortissimo_pseudocharacter AlephTwo

theorem fortissimo_two_tightness : tightness (Fortissimo AlephTwo) ≤ ℵ₁ :=
  fortissimo_tightness _

theorem fortissimo_two_piCharacter : piCharacter (Fortissimo AlephTwo) = ℵ₁ := by
  let : Uncountable AlephTwo := alephTwo_uncountable
  exact fortissimo_piCharacter

theorem fortissimo_real_cellularity : (𝔠 : Cardinal.{0}) ≤ cellularity (Fortissimo ℝ) :=
  mk_real.ge.trans (fortissimo_cellularity ℝ)

theorem fortissimo_real_pseudocharacter : #(Fortissimo ℝ) ≤ pseudocharacter (Fortissimo ℝ) :=
  fortissimo_pseudocharacter ℝ

theorem fortissimo_real_tightness : tightness (Fortissimo ℝ) ≤ ℵ₁ :=
  fortissimo_tightness _

theorem fortissimo_real_piCharacter : piCharacter (Fortissimo ℝ) = ℵ₁ :=
  fortissimo_piCharacter

private theorem mk_power : #(Set ℝ) = 2 ^ 𝔠 := by rw [mk_set, mk_real]

theorem fortissimo_power_weight : weight (Fortissimo (Set ℝ)) ≤ 2 ^ 𝔠 := by
  apply fortissimo_weight (aleph0_le_continuum.trans (cantor 𝔠).le) mk_power.le
  apply CountableCover.of_power
  rw [mk_power, ← power_mul, mul_aleph0_eq aleph0_le_continuum]

theorem fortissimo_power_cellularity : 2 ^ 𝔠 ≤ cellularity (Fortissimo (Set ℝ)) :=
  mk_power.ge.trans (fortissimo_cellularity _)

theorem fortissimo_power_pseudocharacter :
    #(Fortissimo (Set ℝ)) ≤ pseudocharacter (Fortissimo (Set ℝ)) :=
  fortissimo_pseudocharacter _

theorem fortissimo_power_tightness : tightness (Fortissimo (Set ℝ)) ≤ ℵ₁ :=
  fortissimo_tightness _

theorem fortissimo_power_piCharacter : piCharacter (Fortissimo (Set ℝ)) = ℵ₁ := by
  let : Uncountable (Set ℝ) := FortissimoTwoToC.uncountable
  exact fortissimo_piCharacter

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_020

-- Source: TopologyByExample.Cardinals.StandardLines
section _Consolidated_021

/-!
# Cellular families in the Michael line and lexicographic orders

Open singletons at the irrational points of the Michael line give continuum
many disjoint open sets. In lexicographic squares and cubes, use open
intervals in individual vertical fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.Cardinals.Standard

/-- An indexed cellular family contributes its full size to the cellularity. -/
theorem mk_le_cellularity_of_pairwise {I X : Type} [TopologicalSpace X]
    (f : I → Set X) (ho : ∀ i, IsOpen (f i)) (hn : ∀ i, (f i).Nonempty)
    (hd : ∀ ⦃i j⦄, i ≠ j → Disjoint (f i) (f j)) : #I ≤ cellularity X := by
  have hi : Function.Injective f := by
    intro i j h
    by_contra hne
    obtain ⟨x, hx⟩ := hn i
    exact Set.disjoint_left.mp (hd hne) hx (h ▸ hx)
  rw [← mk_range_eq f hi]
  apply mk_le_cellularity
  · rintro _ ⟨i, rfl⟩
    exact ⟨ho i, hn i⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact hd (fun e ↦ h (congrArg f e))

/-- An open vertical interval over each point of the first factor. -/
theorem mk_le_cellularity_lex {A B : Type} [LinearOrder A] [LinearOrder B]
    [TopologicalSpace (A ×ₗ B)] [OrderTopology (A ×ₗ B)]
    {a b c : B} (hab : a < b) (hbc : b < c) : #A ≤ cellularity (A ×ₗ B) := by
  refine mk_le_cellularity_of_pairwise (fun x ↦ Ioo (toLex (x, a)) (toLex (x, c)))
    (fun _ ↦ isOpen_Ioo) (fun x ↦ ⟨toLex (x, b), Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, hab⟩),
      Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, hbc⟩)⟩) ?_
  intro x y h
  exact Set.disjoint_left.mpr fun z hz hz' ↦ h
    ((ProdLex.fst_eq_of_mem_Ioo hz).symm.trans (ProdLex.fst_eq_of_mem_Ioo hz'))

/-- Irrational points are isolated in the Michael line. -/
theorem cellularity_michaelLine : 𝔠 ≤ cellularity MichaelLine := by
  rw [← KatetovSubspace.mk_irrational]
  exact mk_le_cellularity_of_isolated
    (f := fun x : {r : ℝ | Irrational r} ↦ MichaelLine.toReal.symm x.val)
    (MichaelLine.toReal.symm.injective.comp Subtype.val_injective)
    (fun x ↦ MichaelLine.isOpen_singleton x.property)

/-- Pull the disjoint open singletons back along the first projection. -/
theorem cellularity_michaelLine_times_irrationals : 𝔠 ≤ cellularity (MichaelLine × (ℕ → ℕ)) :=
  cellularity_michaelLine.trans
    (cellularity_le_of_continuous_surjective continuous_fst Prod.fst_surjective)

/-- Vertical intervals witness cellularity continuum in the lexicographic square. -/
theorem cellularity_lexSquare : 𝔠 ≤ cellularity LexicographicSquare := by
  obtain ⟨b, h, h'⟩ := exists_between (show (0 : unitInterval) < 1 from zero_lt_one)
  rw [← mk_unitInterval]
  exact mk_le_cellularity_lex h h'

open LexicographicIntervalCantor in
/-- A middle point of the Cantor set suffices to make each vertical interval nonempty. -/
theorem cellularity_lexCantor : 𝔠 ≤ cellularity Space := by
  rw [← mk_unitInterval]
  exact mk_le_cellularity_lex (a := Cantor.botPt) (b := Cantor.thirdPt) (c := Cantor.topPt)
    (show (0 : ℝ) < 1 / 3 by norm_num) (show (1 / 3 : ℝ) < 1 by norm_num)

open LexicographicHilbertCube in
/-- Prescribing the first coordinate yields continuum many disjoint open intervals. -/
theorem cellularity_lexHilbert : 𝔠 ≤ cellularity LexicographicHilbertCube := by
  rw [← mk_unitInterval]
  refine mk_le_cellularity_of_pairwise
    (fun t ↦ Ioo (prefixPoint ⊥ 0 t 0) (prefixPoint ⊥ 0 t 1)) (fun _ ↦ isOpen_Ioo)
    (fun _ ↦ nonempty_Ioo.mpr (prefixPoint_tail_lt _ _ _ zero_lt_one)) ?_
  intro t u h
  exact Set.disjoint_left.mpr fun z hz hz' ↦ h
    ((coordinate_eq_of_mem_interval hz).symm.trans (coordinate_eq_of_mem_interval hz'))

open LexicographicPlane

private theorem mk_rDisc : #RDisc = 𝔠 :=
  (mk_congr (⟨RDisc.val, RDisc.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩ : RDisc ≃ ℝ)).trans mk_real

/-- The lexicographic plane has continuum many points. -/
theorem mk_lexPlane : #X = 𝔠 := by
  change #(RDisc × ℝ) = 𝔠
  simp only [mk_prod, lift_id, mk_rDisc, mk_real, continuum_mul_self]

/-- Each vertical fibre is open and homeomorphic to the ordinary real line. -/
theorem character_lexPlane : character X = ℵ₀ :=
  character_eq_aleph0_iff.mpr (inferInstanceAs (FirstCountableTopology (RDisc × ℝ)))

/-- The vertical lines form a cellular family. -/
theorem cellularity_lexPlane : 𝔠 ≤ cellularity X := by
  change 𝔠 ≤ cellularity (RDisc × ℝ)
  rw [← mk_rDisc]
  exact (mk_le_cellularity_of_isolated (f := id) Function.injective_id
    (fun _ ↦ isOpen_discrete _)).trans
    (cellularity_le_of_continuous_surjective continuous_fst Prod.fst_surjective)

/-- The row at height zero is closed and discrete. -/
theorem extent_lexPlane : 𝔠 ≤ extent X := by
  change 𝔠 ≤ extent (RDisc × ℝ)
  rw [← mk_rDisc]
  have he : IsClosedEmbedding (fun x : RDisc ↦ (x, (0 : ℝ))) :=
    ⟨isEmbedding_prodMkLeft _, (isClosedMap_prodMk_right _).isClosed_range⟩
  exact (mk_le_card _).trans ((card_le_extent_of_discrete _).trans
    (extent_le_of_isClosedEmbedding he))

assert_standard_axioms cellularity_michaelLine_times_irrationals
assert_standard_axioms cellularity_lexCantor
assert_standard_axioms extent_lexPlane

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_021

-- Source: TopologyByExample.Cardinals.StandardLong
section _Consolidated_022

/-!
# The long line and its relatives

Bounded closed intervals in the long line are arcs, so a cover by ℵ₁
bounded open intervals yields weight at most ℵ₁. The long ray admits
the same argument with initial segments. On compactifying the open
long ray, a countable sequence at its short end supplies a countable
local π-base at infinity. The closed long ray has no such sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace Topology OrderDual

namespace TopologyByExample.Cardinals.Standard

/-- Replacing each ordinal by a rational interval still gives ℵ₁ points. -/
theorem mk_longRationalRay : #LongRationalRay = ℵ₁ := by
  apply le_antisymm
  · change #(OmegaOne × Ico (0 : ℚ) 1) ≤ ℵ₁
    simp only [mk_prod, mk_omegaOne, lift_id]
    exact (mul_le_mul' le_rfl (mk_le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le)
  · rw [← mk_omegaOne]
    exact mk_le_of_injective (f := fun α : OmegaOne ↦ (toLex (α, qIcoZero) : LongRationalRay))
      fun _ _ h ↦ congrArg (fun x : LongRationalRay ↦ (ofLex x).1) h

private def edge (α : OmegaOne) : LongRay := LongRay.ofOmegaOne (Order.succ α)

private theorem lt_edge (p : LongRay) : p < edge (ofLex p).1 := LongRay.lt_toLex_succ p

private theorem bot_lt_edge (α : OmegaOne) : (⊥ : LongRay) < edge α :=
  Prod.Lex.toLex_lt_toLex.mpr (Or.inl (bot_le.trans_lt (Order.lt_succ α)))

private theorem weight_le_of_arc {X : Type} [TopologicalSpace X] {U V : Set X}
    (hs : U ⊆ V) (h : Nonempty (V ≃ₜ unitInterval)) : weight U ≤ ℵ₁ := by
  obtain ⟨e⟩ := h
  exact (weight_le_of_embedding (IsEmbedding.inclusion hs)).trans
    ((weight_homeomorph e).trans_le
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))

/-- Initial segments bounded by block endpoints cover the long ray. -/
theorem weight_longRay : weight LongRay ≤ ℵ₁ := by
  refine weight_le_of_open_cover aleph0_lt_aleph_one.le mk_omegaOne.le
    (fun α ↦ Iio (edge α)) (fun _ ↦ isOpen_Iio) (fun p ↦ ⟨_, lt_edge p⟩) fun α ↦ ?_
  exact weight_le_of_arc (V := Icc ⊥ (edge α)) (fun _ h ↦ ⟨bot_le, le_of_lt h⟩)
    (LongRay.nonempty_homeomorph_Icc (bot_lt_edge α))

/-- The open long ray is a subspace of the long ray. -/
theorem weight_openLongRay : weight OpenLongRay ≤ ℵ₁ :=
  (weight_subtype_le _).trans weight_longRay

private def left (α : OmegaOne) : LongLine :=
  toLex (Sum.inl (toDual (⟨edge α, bot_lt_edge α⟩ : OpenLongRay)))

private def right (α : OmegaOne) : LongLine := toLex (Sum.inr (edge α))

/-- The long line is a union of ℵ₁ open subintervals of arcs. -/
theorem weight_longLine : weight LongLine ≤ ℵ₁ := by
  open Sum.Lex in
    refine weight_le_of_open_cover aleph0_lt_aleph_one.le mk_omegaOne.le
      (fun α ↦ Ioo (left α) (right α)) (fun _ ↦ isOpen_Ioo) ?_ (fun α ↦
        weight_le_of_arc Ioo_subset_Icc_self
          (LongLine.nonempty_homeomorph_Icc (inl_lt_inr _ _)))
  intro x
  obtain ⟨a | b, rfl⟩ := toLex.surjective x
  · exact ⟨(ofLex (ofDual a).val).1, Sum.Lex.inl_lt_inl_iff.mpr (lt_edge (ofDual a).val),
      Sum.Lex.inl_lt_inr _ _⟩
  · exact ⟨(ofLex b).1, Sum.Lex.inl_lt_inr _ _, Sum.Lex.inr_lt_inr_iff.mpr (lt_edge b)⟩

/-- The closed long ray has weight at most ℵ₁. -/
theorem weight_closedLongRay : weight (OnePoint LongRay) ≤ ℵ₁ :=
  (weight_onePoint_le _).trans weight_longRay

/-- The long circle has weight at most ℵ₁. -/
theorem weight_longCircle : weight (OnePoint OpenLongRay) ≤ ℵ₁ :=
  (weight_onePoint_le _).trans weight_openLongRay

/-- Every countable set of ordinary points lies in a compact initial segment. -/
theorem piCharacter_closedLongRay : ℵ₁ ≤ piCharacter (OnePoint LongRay) := by
  apply aleph_one_le_piCharacter_onePoint
  intro S hs
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hs
  exact ⟨Icc ⊥ b, isClosed_Icc, isCompact_Icc, fun _ h ↦ ⟨bot_le, hb h⟩⟩

/-- The short end of the open long ray gives a countable local π-base at infinity. -/
theorem piCharacter_longCircle : piCharacter (OnePoint OpenLongRay) = ℵ₀ := by
  refine le_antisymm ((piCharacter_le_iff le_rfl).mpr ?_) (aleph0_le_piCharacter _)
  have hc : piCharacter OpenLongRay ≤ ℵ₀ := (piCharacter_le_character _).trans_eq
    (character_eq_aleph0_iff.mpr inferInstance)
  rintro (_ | x)
  · let V (n : ℕ) := OnePoint.some '' Iio (OpenLongRay.r n)
    refine ⟨range V, ⟨?_, ?_⟩, mk_range_le.trans_eq mk_nat⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Iio,
        (show (Iio (OpenLongRay.r n)).Nonempty from
          ⟨_, OpenLongRay.r_strictAnti (Nat.lt_succ_self n)⟩).image _⟩
    · intro U ho hx
      obtain ⟨ab, _, h⟩ := LongCircle.hasBasis_nhds_infty.mem_iff.mp (ho.mem_nhds hx)
      obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt ab.1
      refine ⟨_, mem_range_self n, image_subset_iff.mpr ?_⟩
      intro y hy
      exact h (Or.inl (mem_image_of_mem _ (show y ∈ (Icc ab.1 ab.2)ᶜ from
        fun he ↦ (lt_trans hy hn).not_ge he.1)))
  · obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp hc x
    refine ⟨image OnePoint.some '' B, ⟨?_, ?_⟩, mk_image_le.trans hb⟩
    · rintro _ ⟨b, h, rfl⟩
      exact ⟨OnePoint.isOpenEmbedding_coe.isOpenMap _ (ho b h).1, (ho b h).2.image _⟩
    · intro U hu hx
      obtain ⟨b, h, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
      exact ⟨_, mem_image_of_mem _ h, image_subset_iff.mpr hs⟩

open AlteredLongRay in
/-- Add the prescribed ℵ₁ neighbourhoods of the extra point to a base on the long ray. -/
theorem weight_alteredLongRay : weight AlteredLongRay ≤ ℵ₁ := by
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp weight_longRay
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨(image ofLongRay '' B) ∪ range U, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_range_le.trans_eq mk_omegaOne)).trans_eq
      (add_eq_self aleph0_lt_aleph_one.le))⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨b, h, rfl⟩ | ⟨α, rfl⟩)
    · exact isOpenEmbedding_ofLongRay.isOpenMap _ (hb.isOpen h)
    · exact isOpen_U α
  intro x W hx hw
  rcases eq_infty_or_exists x with rfl | ⟨y, rfl⟩
  · obtain ⟨α, hα⟩ := (AlteredLongRay.isOpen_iff.mp hw).2 hx
    exact ⟨_, Or.inr (mem_range_self α), mem_insert _ _, hα⟩
  obtain ⟨b, h, hy, hsub⟩ := hb.exists_subset_of_mem_open hx (hw.preimage continuous_ofLongRay)
  exact ⟨_, Or.inl (mem_image_of_mem _ h), mem_image_of_mem _ hy, image_subset_iff.mpr hsub⟩

open AlteredLongRay in
/-- The new point still lies beyond every countable set of ordinary points. -/
theorem piCharacter_alteredLongRay : ℵ₁ ≤ piCharacter AlteredLongRay := by
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image denseRange_ofLongRay infty
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((le_aleph0_iff_set_countable.mp (hs.trans hc)).image fun x ↦ (ofLex x).1)
  obtain ⟨_, h, x, hS, rfl⟩ :=
    mem_closure_iff.mp hx _ (isOpen_U (Order.succ b)) (mem_insert _ _)
  exact (Order.lt_succ b).not_ge
    ((ofLongRay_mem_U.mp h).1.trans (hb (mem_image_of_mem _ hS)))

/-- A convergent transfinite sequence missing its limit witnesses
uncountable pseudocharacter at that point. -/
theorem aleph_one_le_pseudocharacter {X : Type} [TopologicalSpace X] [T1Space X]
    (f : OmegaOne → X) (x : X) (hne : ∀ α, f α ≠ x)
    (ht : ∀ U : Set X, IsOpen U → x ∈ U → ∃ α, ∀ β ≥ α, f β ∈ U) :
    ℵ₁ ≤ pseudocharacter X := by
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff le_rfl).mp hc x
  have hx : x ∈ ⋂₀ B := he.symm ▸ mem_singleton x
  choose g hg using fun b : B ↦ ht b.val (ho _ b.property) (mem_sInter.mp hx _ b.property)
  have : Countable B := mk_le_aleph0_iff.mp hb
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
  apply hne α
  exact mem_singleton_iff.mp (show f α ∈ ({x} : Set X) from he ▸
    mem_sInter.mpr fun b h ↦ hg ⟨b, h⟩ α (hα (mem_range_self _)))

open AlteredLongRay in
/-- Every neighbourhood of the extra point contains a tail of the half-height points. -/
theorem pseudocharacter_alteredLongRay : ℵ₁ ≤ pseudocharacter AlteredLongRay := by
  let := T2Space.of_injective_continuous toClosedLongRay_injective continuous_toClosedLongRay
  apply aleph_one_le_pseudocharacter (fun α ↦ ofLongRay (toLex (α, icoHalf))) infty
    (fun _ ↦ ofLongRay_ne_infty _)
  intro W ho hx
  obtain ⟨α, h⟩ := (AlteredLongRay.isOpen_iff.mp ho).2 hx
  exact ⟨α, fun β hβ ↦ h (ofLongRay_mem_U.mpr
    (LongRay.upper_anti hβ (LongRay.toLex_half_mem_upper β)))⟩

open LongRationalRay Filter in
/-- Every closed discrete subset of the long rational ray is bounded, hence countable. -/
theorem extent_longRationalRay : extent LongRationalRay = ℵ₀ := by
  refine le_antisymm ((extent_le_iff le_rfl).mpr ?_) (aleph0_le_extent _)
  intro D hc hd
  rw [le_aleph0_iff_set_countable]
  by_contra hn
  have hex (α : OmegaOne) : ∃ x ∈ D, α < (ofLex x).1 := by
    by_contra! h
    exact hn ((LongRationalRay.countable_Iio (embOmegaOne (Order.succ α))).mono
      fun x hx ↦ Prod.Lex.toLex_lt_toLex.mpr (Or.inl ((h x hx).trans_lt (Order.lt_succ α))))
  choose f hD hf using hex
  let a : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ b ↦ (ofLex (f b)).1) n
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hf (a n)
  have hb := OmegaOne.bddAbove_of_countable (countable_range a)
  let p := embOmegaOne (⨆ n, a n)
  have he : Tendsto (embOmegaOne ∘ a) atTop (𝓝 p) :=
    (isEmbedding_embOmegaOne.continuous.tendsto _).comp (tendsto_atTop_ciSup ha.monotone hb)
  have hle (n : ℕ) : f (a n) < embOmegaOne (a (n + 2)) :=
    Prod.Lex.toLex_lt_toLex.mpr (Or.inl (ha (Nat.lt_succ_self (n + 1))))
  have ht : Tendsto (fun n ↦ f (a n)) atTop (𝓝 p) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le he (he.comp (tendsto_add_atTop_nat 2))
      (fun n ↦ Prod.Lex.toLex_le_toLex.mpr (Or.inl (hf (a n)))) (fun n ↦ (hle n).le)
  have hp := hc.mem_of_tendsto ht (.of_forall fun n ↦ hD _)
  obtain ⟨U, hu, heq⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ hp
  have hpu : p ∈ U := (show p ∈ U ∩ D from heq.symm ▸ mem_singleton _).1
  obtain ⟨n, h⟩ := (ht.eventually (hu.mem_nhds hpu)).exists
  apply ((hle n).trans_le (embOmegaOne_strictMono.monotone (le_ciSup hb (n + 2)))).ne
  exact mem_singleton_iff.mp (heq ▸ (show f (a n) ∈ U ∩ D from ⟨h, hD _⟩))

assert_standard_axioms extent_longRationalRay
assert_standard_axioms pseudocharacter_alteredLongRay
assert_standard_axioms weight_longLine
assert_standard_axioms piCharacter_longCircle
assert_standard_axioms piCharacter_alteredLongRay

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_022

-- Source: TopologyByExample.Cardinals.StandardNetwork
section _Consolidated_023

/-!
# The network weight of a cocountable topology

Viewing incidence in a network from the side of points gives a family
of sets in which no member is covered by countably many others. This
gives a combinatorial expression for the network weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X I : Type u}

/-- Each set is separated from every countable union of the others. -/
def Separates (A : X → Set I) : Prop :=
  ∀ x : X, ∀ s : Set X, s.Countable → x ∉ s → ∃ i ∈ A x, ∀ y ∈ s, i ∉ A y

/-- The least infinite size of an index set supporting a family indexed by X
in which no member is covered by countably many others. -/
def countableSeparation (X : Type u) : Cardinal.{u} :=
  max ℵ₀ (sInf {κ : Cardinal.{u} | ∃ (I : Type u) (A : X → Set I), Separates A ∧ #I = κ})

theorem countableSeparation_le {A : X → Set I} (ha : Separates A) {κ : Cardinal.{u}}
    (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ) : countableSeparation X ≤ κ := by
  apply max_le hk
  exact le_trans (b := #I) (csInf_le (OrderBot.bddBelow _) ⟨I, A, ha, rfl⟩) hi

private theorem separation_set_nonempty (X : Type u) :
    {κ : Cardinal.{u} | ∃ (I : Type u) (A : X → Set I), Separates A ∧ #I = κ}.Nonempty := by
  refine ⟨#X, X, fun x ↦ {x}, ?_, rfl⟩
  exact fun x s _ hx ↦ ⟨x, rfl, fun y hy h ↦ hx ((mem_singleton_iff.mp h).symm ▸ hy)⟩

/-- A network separates any point from any countable set missing it,
and such a separation family conversely supplies a network. -/
theorem networkWeight_cocountable (X : Type u) :
    networkWeight (CocountableTopology X) = countableSeparation X := by
  let e : X ≃ CocountableTopology X := CocountableTopology.of
  apply le_antisymm
  · obtain ⟨I, A, ha, hi⟩ := csInf_mem (separation_set_nonempty X)
    let N (i : I) := {x : CocountableTopology X | i ∈ A (e.symm x)}
    refine (networkWeight_le_iff (le_max_left _ _)).mpr
      ⟨range N, ?_, mk_range_le.trans (hi.trans_le (le_max_right _ _))⟩
    intro x U ho hx
    have hc := (CocountableTopology.isOpen_iff.mp ho ⟨x, hx⟩).preimage e.injective
    obtain ⟨i, hi, hs⟩ := ha (e.symm x) _ hc (by simpa using hx)
    refine ⟨N i, mem_range_self _, hi, fun y hy ↦ ?_⟩
    by_contra hn
    exact hs (e.symm y) (by simpa using hn) hy
  obtain ⟨N, hN, hn⟩ := exists_network_mk_le_networkWeight (CocountableTopology X)
  let A (x : X) := {i : N | e x ∈ i.val}
  refine countableSeparation_le (A := A) ?_ (aleph0_le_networkWeight _) hn
  intro x s hs hx
  have ho : IsOpen (e '' s)ᶜ := (hs.image e).isClosed_cocountableTopology.isOpen_compl
  obtain ⟨U, hu, hm, hsub⟩ := hN (e x) _ ho (by simpa using hx)
  exact ⟨⟨U, hu⟩, hm, fun y hy h ↦ hsub h (mem_image_of_mem e hy)⟩

theorem aleph_one_le_sepCountable : (ℵ₁ : Cardinal.{0}) ≤ countableSeparation ℝ := by
  rw [← networkWeight_cocountable]
  have hd : ℵ₀ < density (CocountableTopology ℝ) :=
    lt_of_le_of_ne (aleph0_le_density _) (fun he ↦ CocountableTopology.not_separableSpace
      (density_eq_aleph0_iff.mp he.symm))
  exact aleph_one_le_iff.mpr (hd.trans_le (density_le_networkWeight _))

theorem sepCountable_le_continuum : countableSeparation ℝ ≤ 𝔠 := by
  rw [← networkWeight_cocountable]
  refine (networkWeight_le_card _).trans (max_le aleph0_le_continuum ?_)
  exact ((mk_congr (CocountableTopology.of (X := ℝ))).symm.trans mk_real).le

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_023

-- Source: TopologyByExample.Cardinals.StandardOmegaArens
section _Consolidated_024

/-!
# Arens–Fort at ω₁

A tail of the columns, with an individual ordinal cutoff inside each
column, forms a typical neighbourhood of the limit point. Refining such
neighbourhoods amounts to eventual domination on ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open OmegaOneArensFort Order Filter

private def block (i : OmegaOne) (f : OmegaOne → OmegaOne) : Set OmegaOneArensFort :=
  {pt} ∪ {x | ∃ a b, x = leaf a b ∧ i ≤ a ∧ f a ≤ b}

private theorem leaf_block {i a b : OmegaOne} {f : OmegaOne → OmegaOne} :
    leaf a b ∈ block i f ↔ i ≤ a ∧ f a ≤ b := by
  simp [block]

private theorem block_open (i : OmegaOne) (f : OmegaOne → OmegaOne) : IsOpen (block i f) := by
  intro _
  refine ⟨Iio i, OmegaOne.countable_Iio i, fun a ha ↦
    (OmegaOne.countable_Iio (f a)).mono ?_⟩
  exact fun b hb ↦ lt_of_not_ge fun h ↦ hb (leaf_block.mpr ⟨le_of_not_gt ha, h⟩)

private theorem block_subset {U : Set OmegaOneArensFort} (ho : IsOpen U) (hp : pt ∈ U) :
    ∃ (i : OmegaOne) (f : OmegaOne → OmegaOne), block i f ⊆ U := by
  obtain ⟨E, hc, h⟩ := ho hp
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable hc
  choose! f hf using fun a ha ↦ OmegaOne.bddAbove_of_countable (h a ha)
  refine ⟨succ i, fun a ↦ succ (f a), ?_⟩
  rintro _ (rfl | ⟨a, b, rfl, ha, hb⟩)
  · exact hp
  have hne : a ∉ E := fun he ↦ (lt_succ i).not_ge (ha.trans (hi he))
  exact by_contra fun hn ↦ (lt_succ (f a)).not_ge (hb.trans (hf a hne hn))

/-- Every nonempty open set contains an isolated leaf. -/
theorem omegaArens_leaf {U : Set OmegaOneArensFort} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ a b, leaf a b ∈ U := by
  obtain ⟨x, hx⟩ := hu
  cases x with
  | leaf a b => exact ⟨a, b, hx⟩
  | pt =>
    obtain ⟨i, f, hs⟩ := block_subset ho hx
    exact ⟨i, f i, hs (leaf_block.mpr ⟨le_rfl, le_rfl⟩)⟩

private theorem block_mono {i j : OmegaOne} {f g : OmegaOne → OmegaOne}
    (hs : block i f ⊆ block j g) : g ≤ᶠ[atTop] f :=
  (eventually_ge_atTop i).mono fun _ ha ↦
    (leaf_block.mp (hs (leaf_block.mpr ⟨ha, le_rfl⟩))).2

private theorem dominating_le : dominatingOne ≤ character OmegaOneArensFort := by
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := OmegaOneArensFort)
    (aleph0_le_character _)).mp le_rfl pt
  choose i f hf using fun b : B ↦ block_subset (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (DominatesOne.le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hB, hs⟩ := hr _ (block_open ⊥ g) (Or.inl rfl)
  exact ⟨_, mem_range_self ⟨b, hB⟩, block_mono ((hf ⟨b, hB⟩).trans hs)⟩

private theorem character_le : character OmegaOneArensFort ≤ dominatingOne := by
  have hk := (aleph.monotone (show (1 : Ordinal.{0}) ≤ 2 by norm_num)).trans
    aleph_two_le_dominatingOne
  have h0 := aleph0_lt_aleph_one.le.trans hk
  rw [character_le_iff h0]
  intro x
  cases x with
  | pt =>
    obtain ⟨F, hd, hm⟩ := exists_dominatingOne
    let b (p : OmegaOne × F) := block p.1 p.2.val
    refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨block_open _ _, Or.inl rfl⟩
    · intro U ho hx
      obtain ⟨i, f, hs⟩ := block_subset ho hx
      obtain ⟨g, hg, h⟩ := hd f
      obtain ⟨j, hj⟩ := eventually_atTop.1 h
      refine ⟨_, mem_range_self (max i j, ⟨g, hg⟩), fun y hy ↦ hs ?_⟩
      rcases hy with rfl | ⟨a, d, rfl, h₁, h₂⟩
      · exact Or.inl rfl
      exact leaf_block.mpr ⟨(le_max_left i j).trans h₁,
        (hj _ ((le_max_right i j).trans h₁)).trans h₂⟩
    rw [mk_prod, lift_id, lift_id, mk_omegaOne, hm]
    exact (mul_le_mul' hk le_rfl).trans_eq (mul_eq_self h0)
  | leaf a b =>
    exact ⟨{{leaf a b}}, by simpa using isOpen_singleton_leaf a b,
      fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans h0⟩

theorem omegaArens_character : character OmegaOneArensFort = dominatingOne :=
  le_antisymm character_le dominating_le

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_024

-- Source: TopologyByExample.Cardinals.StandardOmegaArensValues
section _Consolidated_025

/-!
# The isolated points in Arens–Fort at ω₁

Each column is closed discrete and the leaf singletons form a π-base.
A countable collection of nonempty open sets misses a whole neighbourhood
in the sense that none of them refines it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open OmegaOneArensFort

private theorem mk_pairs : #(OmegaOne × OmegaOne) = ℵ₁ := by
  rw [mk_prod, lift_id, mk_omegaOne, mul_eq_self aleph0_lt_aleph_one.le]

theorem omegaArens_size : #OmegaOneArensFort = ℵ₁ := by
  let f : Option (OmegaOne × OmegaOne) → OmegaOneArensFort
    | none => pt
    | some (a, b) => leaf a b
  have hf : Function.Bijective f := by
    constructor
    · rintro (_ | ⟨a, b⟩) (_ | ⟨c, d⟩) <;> simp [f]
    · rintro (_ | ⟨a, b⟩)
      · exact ⟨none, rfl⟩
      · exact ⟨some (a, b), rfl⟩
  rw [← mk_congr (Equiv.ofBijective f hf), mk_option, mk_pairs,
    add_one_eq aleph0_lt_aleph_one.le]

theorem omegaArens_cellularity : (ℵ₁ : Cardinal.{0}) ≤ cellularity OmegaOneArensFort := by
  have h : Function.Injective (leaf ⊥) := fun _ _ he ↦ (leaf.inj he).2
  exact mk_omegaOne.ge.trans (mk_le_cellularity_of_isolated h (isOpen_singleton_leaf ⊥))

private theorem open_except_columns {E : Set OmegaOne} (he : E.Countable) :
    IsOpen (⋃ a ∈ E, range (leaf a))ᶜ := by
  intro _
  refine ⟨E, he, fun a ha ↦ countable_empty.mono ?_⟩
  intro b hb
  obtain ⟨a', ha', h⟩ := mem_iUnion₂.mp (not_not.mp hb)
  obtain ⟨b', heq⟩ := h
  exact (ha ((leaf.inj heq).1 ▸ ha')).elim

theorem omegaArens_extent : (ℵ₁ : Cardinal.{0}) ≤ extent OmegaOneArensFort := by
  have hi : Function.Injective (leaf ⊥) := fun _ _ he ↦ (leaf.inj he).2
  have hc : IsClosed (range (leaf ⊥)) :=
    isOpen_compl_iff.mp (by simpa using open_except_columns (countable_singleton (⊥ : OmegaOne)))
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  refine mk_le_extent hc (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨b, rfl⟩
  exact ⟨_, isOpen_singleton_leaf _ _, inter_eq_left.mpr
    (singleton_subset_iff.mpr (mem_range_self _))⟩

theorem omegaArens_piWeight : piWeight OmegaOneArensFort ≤ ℵ₁ := by
  let f (p : OmegaOne × OmegaOne) := ({leaf p.1 p.2} : Set OmegaOneArensFort)
  refine (piWeight_le_iff aleph0_lt_aleph_one.le).mpr
    ⟨range f, ⟨?_, ?_⟩, mk_range_le.trans_eq mk_pairs⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨isOpen_singleton_leaf _ _, singleton_nonempty _⟩
  intro U ho hu
  obtain ⟨a, b, h⟩ := omegaArens_leaf ho hu
  exact ⟨_, mem_range_self (a, b), singleton_subset_iff.mpr h⟩

theorem omegaArens_piCharacter : (ℵ₁ : Cardinal.{0}) ≤ piCharacter OmegaOneArensFort := by
  apply aleph_one_le_iff.mpr
  by_contra! h
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp h pt
  have : Countable B := mk_le_aleph0_iff.mp hb
  choose a b h using fun U : B ↦ omegaArens_leaf (ho _ U.property).1 (ho _ U.property).2
  have hp : pt ∈ (⋃ i ∈ range a, range (leaf i))ᶜ := by simp
  obtain ⟨U, hB, hs⟩ := hr _ (open_except_columns (countable_range a)) hp
  exact hs (h ⟨U, hB⟩) (mem_iUnion₂.mpr ⟨_, mem_range_self _, mem_range_self _⟩)

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_025

-- Source: TopologyByExample.Cardinals.StandardOrdered
section _Consolidated_026

/-!
# Cardinal functions at a new last point

Cofinal subsets of the original order give neighbourhood bases at the
last point. Conversely, a cardinal below which all sets are bounded
bounds the π-character, pseudocharacter and tightness from below.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Topology

namespace TopologyByExample.Cardinals.Standard

universe u
variable {I X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- Choose finitely many members of a given open cover for each compact piece. -/
theorem lindelofDegree_le_of_compact_cover (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ)
    (K : I → Set X) (hc : ∀ i, IsCompact (K i)) (he : ∀ x, ∃ i, x ∈ K i) :
    lindelofDegree X ≤ κ := by
  rw [lindelofDegree_le_iff hk]
  intro U ho hu
  have hex (i : I) : ∃ V ⊆ U, Set.Finite V ∧ K i ⊆ ⋃₀ V := by
    simpa only [id, Set.sUnion_eq_biUnion] using
      (hc i).elim_finite_subcover_image (c := id) ho
        (by simpa only [id, ← Set.sUnion_eq_biUnion, hu] using subset_univ (K i))
  choose V hv hf hcov using hex
  refine ⟨⋃ i, V i, iUnion_subset hv, (mk_iUnion_le _).trans ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · exact (mul_le_mul' hi (ciSup_le' fun i ↦
      (le_aleph0_iff_set_countable.mpr (hf i).countable).trans hk)).trans_eq (mul_eq_self hk)
  · obtain ⟨i, hi⟩ := he x
    exact sUnion_mono (subset_iUnion V i) (hcov i hi)

variable [LinearOrder X] [OrderTopology X] [Nonempty X]

private theorem exists_tail {U : Set (WithTop X)} (ho : IsOpen U) (ht : ⊤ ∈ U) :
    ∃ a : X, Ioi (a : WithTop X) ⊆ U := by
  obtain ⟨b, hb, hs⟩ := nhds_top_basis.mem_iff.mp (ho.mem_nhds ht)
  obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
  exact ⟨a, hs⟩

/-- Use a cofinal subset to bound the character at the new last point. -/
theorem character_withTop_le (hχ : character X ≤ κ) (hi : #I ≤ κ)
    (b : I → X) (hc : ∀ x, ∃ i, x ≤ b i) : character (WithTop X) ≤ κ := by
  have hk := (aleph0_le_character X).trans hχ
  rw [character_le_iff hk]
  intro x
  by_cases ht : x = ⊤
  · subst x
    refine ⟨range (fun i ↦ Ioi (b i : WithTop X)), ?_, ?_, mk_range_le.trans hi⟩
    · rintro _ ⟨i, rfl⟩
      exact ⟨isOpen_Ioi, WithTop.coe_lt_top _⟩
    · intro U ho ht
      obtain ⟨a, ha⟩ := exists_tail ho ht
      obtain ⟨i, h⟩ := hc a
      exact ⟨_, mem_range_self i, (Ioi_subset_Ioi (WithTop.coe_le_coe.mpr h)).trans ha⟩
  obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp ht
  obtain ⟨B, ho, hr, hs⟩ := (character_le_iff hk).mp hχ a
  refine ⟨image ((↑) : X → WithTop X) '' B, ?_, ?_, mk_image_le.trans hs⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact ⟨WithTop.isOpenEmbedding_coe.isOpenMap _ (ho _ hu).1, mem_image_of_mem _ (ho _ hu).2⟩
  · intro U hU hx
    obtain ⟨u, hu, hs⟩ := hr _ (hU.preimage WithTop.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mpr hs⟩

variable [NoMaxOrder X]

private theorem denseRange_withTop : DenseRange ((↑) : X → WithTop X) := by
  intro x
  by_cases ht : x = ⊤
  · subst x
    refine mem_closure_iff.mpr ?_
    intro U ho ht
    obtain ⟨a, ha⟩ := exists_tail ho ht
    obtain ⟨b, hb⟩ := exists_gt a
    exact ⟨_, ha (WithTop.coe_lt_coe.mpr hb), mem_range_self _⟩
  exact subset_closure (WithTop.ne_top_iff_exists.mp ht)

/-- All points of a small set below the last point lie below a common cutoff. -/
theorem withTop_lower (h : ∀ S : Set X, #S < κ → BddAbove S) :
    κ ≤ piCharacter (WithTop X) ∧ κ ≤ tightness (WithTop X) ∧
      κ ≤ pseudocharacter (WithTop X) := by
  have hcl (S : Set X) (hs : #S < κ) :
      (⊤ : WithTop X) ∉ closure (((↑) : X → WithTop X) '' S) := by
    obtain ⟨a, ha⟩ := h S hs
    intro ht
    obtain ⟨_, hlt, x, hx, rfl⟩ :=
      mem_closure_iff.mp ht _ isOpen_Ioi (WithTop.coe_lt_top a)
    exact (WithTop.coe_lt_coe.mp hlt).not_ge (ha hx)
  refine ⟨?_, ?_, ?_⟩
  · by_contra! hn
    obtain ⟨S, hs, ht⟩ := exists_small_accumulating_image denseRange_withTop (⊤ : WithTop X)
    exact hcl S (hs.trans_lt hn) ht
  · by_contra! hn
    obtain ⟨B, hb, hs, ht⟩ := (tightness_le_iff (aleph0_le_tightness _)).mp le_rfl _ _
      (denseRange_withTop (⊤ : WithTop X))
    have hex (b : B) : ∃ x : X, (x : WithTop X) = b.val := hb b.property
    choose f hf using hex
    apply hcl (range f) (mk_range_le.trans_lt (hs.trans_lt hn))
    refine closure_mono ?_ ht
    intro b hb
    exact ⟨_, mem_range_self (⟨b, hb⟩ : B), hf _⟩
  · by_contra! hn
    obtain ⟨U, ho, he, hs⟩ := (pseudocharacter_le_iff (aleph0_le_pseudocharacter _)).mp
      le_rfl (⊤ : WithTop X)
    have ht : (⊤ : WithTop X) ∈ ⋂₀ U := by rw [he]; exact mem_singleton _
    choose f hf using fun u : U ↦ exists_tail (ho _ u.property) (mem_sInter.mp ht _ u.property)
    obtain ⟨a, ha⟩ := h (range f) (mk_range_le.trans_lt (hs.trans_lt hn))
    obtain ⟨b, hb⟩ := exists_gt a
    have hm : (b : WithTop X) ∈ ⋂₀ U := mem_sInter.mpr fun u hu ↦
      hf ⟨u, hu⟩ (WithTop.coe_lt_coe.mpr ((ha (mem_range_self _)).trans_lt hb))
    rw [he, mem_singleton_iff] at hm
    exact WithTop.coe_ne_top hm

assert_standard_axioms lindelofDegree_le_of_compact_cover
assert_standard_axioms character_withTop_le
assert_standard_axioms withTop_lower

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_026

-- Source: TopologyByExample.Cardinals.StandardCPlus
section _Consolidated_027

/-!
# Two closed orders of cardinality continuum-successor

The initial ordinal of cardinality 𝔠⁺ and the long ray of this length
both have cofinality 𝔠⁺. Their final points and cellular families give
matching lower bounds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Topology

namespace TopologyByExample.Cardinals.Standard

open ClosedOrdinalCPlus

/-- A subset of size κ⁺ in a linear order whose closed initial segments have
size at most κ must be cofinal, so the whole order has size κ⁺. -/
theorem mk_of_small_initial_segments {X : Type} [LinearOrder X] {κ : Cardinal}
    (hk : ℵ₀ ≤ κ) (h : κ < #X) (hs : ∀ x : X, #(Iic x) ≤ κ) :
    #X = Order.succ κ := by
  refine le_antisymm ?_ (Order.succ_le_of_lt h)
  obtain ⟨S, he⟩ := le_mk_iff_exists_set.mp (Order.succ_le_of_lt h)
  have hn : ¬ BddAbove S := by
    rintro ⟨x, hx⟩
    exact (Order.lt_succ κ).not_ge (he.symm.trans_le ((mk_le_mk_of_subset hx).trans (hs x)))
  have hu : (⋃ s : S, Iic s.val) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs, hx⟩ := not_bddAbove_iff.mp hn x
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, hx.le⟩
  rw [← mk_univ, ← hu]
  exact (mk_iUnion_le _).trans ((mul_le_mul' he.le
    ((ciSup_le' fun s : S ↦ hs s.val).trans (Order.le_succ _))).trans_eq
    (mul_eq_self (hk.trans (Order.le_succ _))))

/-- Cellular families transfer along open embeddings. -/
theorem cellularity_le_of_openEmbedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) : cellularity X ≤ cellularity Y := by
  rw [cellularity_le_iff (aleph0_le_cellularity _)]
  intro U ho hd
  refine mk_le_cellularity_of_pairwise (fun u : U ↦ f '' u.val)
    (fun u ↦ hf.isOpenMap _ (ho _ u.property).1)
    (fun u ↦ (ho _ u.property).2.image _) ?_
  intro u v h
  exact disjoint_image_of_injective hf.injective
    (hd u.property v.property (fun he ↦ h (Subtype.ext he)))

/-- The ordered set of indices has size continuum-successor. -/
theorem mk_cPlus : #CPlus = Order.succ 𝔠 :=
  mk_of_small_initial_segments aleph0_lt_continuum.le
    (lt_of_not_ge CPlus.not_card_le_continuum) CPlus.card_Iic_le_continuum

private theorem aleph0_le_succC : ℵ₀ ≤ Order.succ (𝔠 : Cardinal.{0}) :=
  aleph0_lt_continuum.le.trans (Order.le_succ _)

/-- Adding a final point leaves the size unchanged. -/
theorem mk_closedOrdinalCPlus : #ClosedOrdinalCPlus.Space = Order.succ 𝔠 := by
  change #(Option CPlus) = _
  rw [mk_option, mk_cPlus, add_eq_max aleph0_le_succC, max_eq_left (one_le_aleph0.trans
    aleph0_le_succC)]

/-- Each successor ordinal is an isolated point. -/
theorem cellularity_closedOrdinalCPlus : Order.succ 𝔠 ≤ cellularity ClosedOrdinalCPlus.Space := by
  rw [← mk_cPlus]
  refine le_trans ?_ (cellularity_le_of_openEmbedding WithTop.isOpenEmbedding_coe)
  refine mk_le_cellularity_of_isolated Order.succ_injective ?_
  intro a
  have he : ({Order.succ a} : Set CPlus) = Ioo a (Order.succ (Order.succ a)) := by
    ext x
    rw [mem_singleton_iff, mem_Ioo, Order.lt_succ_iff, ← Order.succ_le_iff]
    exact ⟨fun h ↦ ⟨h.ge, h.le⟩, fun h ↦ le_antisymm h.2 h.1⟩
  rw [he]
  exact isOpen_Ioo

private theorem ordinal_lower :
    Order.succ 𝔠 ≤ piCharacter ClosedOrdinalCPlus.Space ∧
    Order.succ 𝔠 ≤ tightness ClosedOrdinalCPlus.Space ∧
    Order.succ 𝔠 ≤ pseudocharacter ClosedOrdinalCPlus.Space :=
  withTop_lower fun _ hs ↦ CPlus.bddAbove_of_card_le_continuum (Order.lt_succ_iff.mp hs)

theorem piCharacter_closedOrdinalCPlus : Order.succ 𝔠 ≤ piCharacter ClosedOrdinalCPlus.Space :=
  ordinal_lower.1

theorem tightness_closedOrdinalCPlus : Order.succ 𝔠 ≤ tightness ClosedOrdinalCPlus.Space :=
  ordinal_lower.2.1

theorem pseudocharacter_closedOrdinalCPlus :
    Order.succ 𝔠 ≤ pseudocharacter ClosedOrdinalCPlus.Space := ordinal_lower.2.2

open ClosedLongRayCPlus

/-- The interval factor and the final point leave the cardinality unchanged. -/
theorem mk_closedLongRayCPlus : #ClosedLongRayCPlus.Space = Order.succ 𝔠 := by
  change #(Option (CPlus × Ico (0 : ℝ) 1)) = _
  rw [mk_option, mk_prod, lift_id, lift_id, mk_cPlus, mk_Ico_real zero_lt_one,
    Cardinal.mul_eq_left aleph0_le_succC (Order.le_succ _)
      (ne_of_gt (zero_lt_one.trans (one_lt_aleph0.trans aleph0_lt_continuum))),
    add_eq_max aleph0_le_succC,
    max_eq_left (one_le_aleph0.trans aleph0_le_succC)]

/-- An open interval in each vertical fibre supplies a cellular family. -/
theorem cellularity_closedLongRayCPlus : Order.succ 𝔠 ≤ cellularity ClosedLongRayCPlus.Space := by
  rw [← mk_cPlus]
  refine le_trans ?_ (cellularity_le_of_openEmbedding WithTop.isOpenEmbedding_coe)
  let a : Ico (0 : ℝ) 1 := ⟨0, by norm_num⟩
  let b : Ico (0 : ℝ) 1 := ⟨1 / 2, by norm_num⟩
  let c : Ico (0 : ℝ) 1 := ⟨3 / 4, by norm_num⟩
  exact mk_le_cellularity_lex (a := a) (b := b) (c := c)
    (show (0 : ℝ) < 1 / 2 by norm_num) (show (1 : ℝ) / 2 < 3 / 4 by norm_num)

private theorem long_lower :
    Order.succ 𝔠 ≤ piCharacter ClosedLongRayCPlus.Space ∧
    Order.succ 𝔠 ≤ tightness ClosedLongRayCPlus.Space ∧
    Order.succ 𝔠 ≤ pseudocharacter ClosedLongRayCPlus.Space := by
  apply withTop_lower
  intro S hs
  obtain ⟨a, ha⟩ := CPlus.bddAbove_of_card_le_continuum
    (S := (fun p : LongRayCPlus ↦ (ofLex p).1) '' S)
    (mk_image_le.trans (Order.lt_succ_iff.mp hs))
  refine ⟨toLex (Order.succ a, (ofLex (⊥ : LongRayCPlus)).2), fun x hx ↦ ?_⟩
  obtain ⟨⟨b, t⟩, rfl⟩ := toLex.surjective x
  exact Prod.Lex.toLex_le_toLex.mpr (Or.inl ((ha (mem_image_of_mem _ hx)).trans_lt
    (Order.lt_succ a)))

theorem piCharacter_closedLongRayCPlus : Order.succ 𝔠 ≤ piCharacter ClosedLongRayCPlus.Space :=
  long_lower.1

theorem tightness_closedLongRayCPlus : Order.succ 𝔠 ≤ tightness ClosedLongRayCPlus.Space :=
  long_lower.2.1

theorem pseudocharacter_closedLongRayCPlus :
    Order.succ 𝔠 ≤ pseudocharacter ClosedLongRayCPlus.Space := long_lower.2.2

/-- Compact Hausdorffness bounds the weight by the cardinality. -/
theorem weight_closedOrdinalCPlus : weight ClosedOrdinalCPlus.Space ≤ Order.succ 𝔠 := by
  let := ClosedOrdinalCPlus.compactSpace
  exact (weight_le_networkWeight_of_compact _).trans ((networkWeight_le_card _).trans
    ((card_le_iff aleph0_le_succC).mpr mk_closedOrdinalCPlus.le))

/-- Compact Hausdorffness bounds the weight by the cardinality. -/
theorem weight_closedLongRayCPlus : weight ClosedLongRayCPlus.Space ≤ Order.succ 𝔠 := by
  let := ClosedLongRayCPlus.compactSpace
  exact (weight_le_networkWeight_of_compact _).trans ((networkWeight_le_card _).trans
    ((card_le_iff aleph0_le_succC).mpr mk_closedLongRayCPlus.le))

assert_standard_axioms mk_closedOrdinalCPlus
assert_standard_axioms cellularity_closedOrdinalCPlus
assert_standard_axioms pseudocharacter_closedOrdinalCPlus
assert_standard_axioms mk_closedLongRayCPlus
assert_standard_axioms cellularity_closedLongRayCPlus
assert_standard_axioms pseudocharacter_closedLongRayCPlus

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_027

-- Source: TopologyByExample.Cardinals.StandardLongLex
section _Consolidated_028

/-!
# The long lexicographic ray and its product

The block projection witnesses high cellularity. Compact initial
segments bound the Lindelöf degree, while the cofinality of the
ordered sum controls the local invariants at the added endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Topology

namespace TopologyByExample.Cardinals.Standard

open LongLexicographicRay

/-- The minima of the blocks are cofinal. -/
theorem longLex_cofinal (x : LongLexicographicRay) : ∃ i, x ≤ ofOmegaOne i :=
  ⟨_, (lt_ofOmegaOne_iff.mpr (Order.lt_succ (ofLex x).1)).le⟩

/-- Projection onto a single block witnesses high cellularity. -/
theorem cellularity_longLex : 𝔠 ≤ cellularity LongLexicographicRay :=
  cellularity_lexHilbert.trans (cellularity_le_of_continuous_surjective
    (continuous_blockClamp ⊥) (surjective_blockClamp ⊥))

/-- One compact initial segment per ordinal suffices. -/
theorem lindelofDegree_longLex : lindelofDegree LongLexicographicRay ≤ ℵ₁ :=
  lindelofDegree_le_of_compact_cover aleph0_lt_aleph_one.le mk_omegaOne.le
    (fun i ↦ Iic (ofOmegaOne i)) (fun i ↦ by
      simpa only [Icc_bot] using isCompact_Icc (a := (⊥ : LongLexicographicRay))
        (b := ofOmegaOne i)) longLex_cofinal

private theorem character_longLex : character LongLexicographicRay ≤ ℵ₁ :=
  (character_eq_aleph0_iff.mpr MainClosures.longLexicographicRay_firstCountableTopology).trans_le
    aleph0_lt_aleph_one.le

/-- First countability away from the endpoint and the cofinal block minima at it. -/
theorem character_longLexClosed : character LongLexicographicClosedRay ≤ ℵ₁ :=
  character_withTop_le character_longLex mk_omegaOne.le ofOmegaOne longLex_cofinal

/-- Countably many points cannot accumulate at the last point. -/
theorem piCharacter_longLexClosed : ℵ₁ ≤ piCharacter LongLexicographicClosedRay :=
  (withTop_lower (X := LongLexicographicRay) (κ := ℵ₁) fun _ hs ↦
    bddAbove_of_countable (le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp hs))).1

/-- The first factor supplies a cellular family. -/
theorem cellularity_longLexProduct : 𝔠 ≤ cellularity LongLexicographicProduct :=
  cellularity_longLex.trans
    (cellularity_le_of_continuous_surjective (Y := LongLexicographicRay)
      (X := LongLexicographicRay × LongLexicographicClosedRay) continuous_fst Prod.fst_surjective)

/-- The compact second factor preserves the Lindelöf degree. -/
theorem lindelofDegree_longLexProduct : lindelofDegree LongLexicographicProduct ≤ ℵ₁ :=
  (lindelofDegree_prod_compact_right LongLexicographicRay LongLexicographicClosedRay).trans_le
    lindelofDegree_longLex

/-- Both factors have character at most ℵ₁. -/
theorem character_longLexProduct : character LongLexicographicProduct ≤ ℵ₁ :=
  (character_prod LongLexicographicRay LongLexicographicClosedRay).trans_le
    (max_le character_longLex character_longLexClosed)

/-- The second factor has uncountable π-character. -/
theorem piCharacter_longLexProduct : ℵ₁ ≤ piCharacter LongLexicographicProduct :=
  piCharacter_longLexClosed.trans
    (piCharacter_le_of_isOpenMap (X := LongLexicographicRay × LongLexicographicClosedRay)
      isOpenMap_snd continuous_snd Prod.snd_surjective)

assert_standard_axioms cellularity_longLexProduct
assert_standard_axioms lindelofDegree_longLexProduct
assert_standard_axioms character_longLexProduct
assert_standard_axioms piCharacter_longLexProduct

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_028

-- Source: TopologyByExample.Cardinals.StandardOrdinalExtra
section _Consolidated_029

/-!
# Ordinal levels of scattered spaces

The scattered interval has continuum many isolated points in its bottom
level. In an open cover, each level admits a finite subcover by compactness
of the ordinary interval, applied to neighbourhoods one level up.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

theorem mk_twoCopiesAlex : #OmegaOneTwoCopiesAlexSpace = ℵ₁ := by
  let e : OmegaOneTwoCopiesAlexSpace ≃ OmegaOne × Bool :=
    ⟨fun p ↦ p.val, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_id, lift_id, mk_omegaOne]
  exact mul_eq_left aleph0_lt_aleph_one.le (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
    (mk_ne_zero_iff.mpr inferInstance)

theorem cellularity_scatteredInterval : 𝔠 ≤ cellularity ScatteredOmegaOneInterval := by
  rw [← mk_unitInterval]
  refine mk_le_cellularity_of_isolated (f := fun t ↦ (⟨t, ⊥⟩ : ScatteredOmegaOneInterval))
    (fun _ _ h ↦ congrArg ScatteredOmegaOneInterval.coord h) fun t ↦ ?_
  simpa using ScatteredOmegaOneInterval.isOpen_singleton_union_lt t ⊥

theorem lindelofDegree_scatteredInterval : lindelofDegree ScatteredOmegaOneInterval ≤ ℵ₁ := by
  rw [lindelofDegree_le_iff aleph0_lt_aleph_one.le]
  intro U ho hu
  have layer (α : OmegaOne) : ∃ A : Set (Set ScatteredOmegaOneInterval), A ⊆ U ∧
      A.Countable ∧ ∀ t, (⟨t, α⟩ : ScatteredOmegaOneInterval) ∈ ⋃₀ A := by
    have hex (t : unitInterval) : ∃ W ∈ U, ∃ V : Set unitInterval, IsOpen V ∧ t ∈ V ∧
        ∀ s ∈ V, (⟨s, α⟩ : ScatteredOmegaOneInterval) ∈ W := by
      obtain ⟨W, hw, ht⟩ := mem_sUnion.mp
        (show (⟨t, Order.succ α⟩ : ScatteredOmegaOneInterval) ∈ ⋃₀ U by rw [hu]; trivial)
      obtain ⟨V, hv, ht, hs⟩ := (ScatteredOmegaOneInterval.isOpen_iff.mp (ho W hw)).2
        t (Order.succ α) ht (bot_le.trans_lt (Order.lt_succ α))
      exact ⟨W, hw, V, hv, ht, fun s h ↦ hs s h α (Order.lt_succ α)⟩
    choose W hw V hv ht hs using hex
    obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover V hv
      (fun t _ ↦ mem_iUnion.mpr ⟨t, ht t⟩)
    refine ⟨W '' ↑F, image_subset_iff.mpr (fun t _ ↦ hw t),
      (F.finite_toSet.image W).countable, fun t ↦ ?_⟩
    obtain ⟨s, hsf, hts⟩ := mem_iUnion₂.mp (hF (mem_univ t))
    exact mem_sUnion.mpr ⟨W s, mem_image_of_mem _ hsf, hs s t hts⟩
  choose A hs hc ha using layer
  refine ⟨⋃ α, A α, iUnion_subset hs, (mk_iUnion_le _).trans ?_, eq_univ_of_forall ?_⟩
  · exact (mul_le_mul' mk_omegaOne.le (ciSup_le' fun α ↦
      (le_aleph0_iff_set_countable.mpr (hc α)).trans aleph0_lt_aleph_one.le)).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le)
  · rintro ⟨t, α⟩
    exact sUnion_mono (subset_iUnion A α) (ha α t)

private theorem lindelofDegree_scatteredExtension {X I : Type} [TopologicalSpace X]
    [TopologicalSpace I] [DiscreteTopology I] [Countable I]
    {f : ScatteredOmegaOneInterval → X} {g : I → X} (hf : Continuous f)
    (hs : Function.Surjective (Sum.elim f g)) : lindelofDegree X ≤ ℵ₁ := by
  refine (lindelofDegree_le_of_continuous_surjective
    (hf.sumElim continuous_of_discreteTopology) hs).trans ?_
  rw [lindelofDegree_sum]
  exact max_le lindelofDegree_scatteredInterval
    ((lindelofDegree_le_card _).trans (max_le aleph0_lt_aleph_one.le
      (mk_le_aleph0.trans aleph0_lt_aleph_one.le)))

open ScatteredOmegaOneDoubleTop in
theorem cellularity_scatteredDoubleTop : 𝔠 ≤ cellularity ScatteredOmegaOneDoubleTop := by
  refine cellularity_scatteredInterval.trans (cellularity_le_of_openEmbedding
    (IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_base base_injective ?_))
  intro U hU
  refine ⟨?_, fun _ ⟨_, _, h⟩ ↦ by cases h⟩
  rwa [preimage_image_eq U base_injective]

open ScatteredOmegaOneDoubleTop in
theorem lindelofDegree_scatteredDoubleTop : lindelofDegree ScatteredOmegaOneDoubleTop ≤ ℵ₁ := by
  refine lindelofDegree_scatteredExtension (g := top) continuous_base ?_
  rintro (x | b)
  · exact ⟨.inl x, rfl⟩
  · exact ⟨.inr b, rfl⟩

open ScatteredOmegaOneNatTail in
theorem cellularity_scatteredNatTail : 𝔠 ≤ cellularity ScatteredOmegaOneNatTail :=
  cellularity_scatteredInterval.trans (cellularity_le_of_openEmbedding isOpenEmbedding_base)

open ScatteredOmegaOneNatTail in
theorem lindelofDegree_scatteredNatTail : lindelofDegree ScatteredOmegaOneNatTail ≤ ℵ₁ := by
  refine lindelofDegree_scatteredExtension (g := tail) continuous_base ?_
  rintro (x | n)
  · exact ⟨.inl x, rfl⟩
  · exact ⟨.inr n, rfl⟩

assert_standard_axioms mk_twoCopiesAlex
assert_standard_axioms cellularity_scatteredDoubleTop
assert_standard_axioms lindelofDegree_scatteredDoubleTop
assert_standard_axioms cellularity_scatteredNatTail
assert_standard_axioms lindelofDegree_scatteredNatTail

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_029

-- Source: TopologyByExample.Cardinals.StandardOrdinalFan
section _Consolidated_030

/-!
# Vaughan's space and its two-apex quotient

The ordinal fan has countable π-character. Each apex is approached along
one sequence of isolated points. At a limit column one can approach from
successor columns on the same row. Removing the other apex and each of
the countably many closed rows exhibits each apex as a Gδ point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Filter Order

namespace TopologyByExample.Cardinals.Standard

open VaughanSpace OrdinalFan

private def vaughanCode : VaughanSpace → OmegaOne × (ℕ ⊕ Bool)
  | pt a n => (a, .inl n)
  | tip a _ => (a, .inr (tipColour a))
  | top a _ c => (a, .inr c)

private theorem vaughanCode_injective : Function.Injective vaughanCode := by
  rintro (⟨a, m⟩ | ⟨a, h⟩ | ⟨a, h, c⟩) (⟨b, n⟩ | ⟨b, k⟩ | ⟨b, k, d⟩) he <;>
    simp only [vaughanCode, Prod.mk.injEq, Sum.inl.injEq, Sum.inr.injEq,
      reduceCtorEq, and_false] at he <;> grind

theorem mk_vaughan : #VaughanSpace = ℵ₁ := by
  refine le_antisymm ((mk_le_of_injective vaughanCode_injective).trans ?_) ?_
  · rw [mk_prod, lift_id, lift_id, mk_omegaOne]
    exact (mul_le_mul' le_rfl (mk_le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le)
  rw [← mk_omegaOne]
  exact mk_le_of_injective (f := fun a ↦ pt a 0) fun _ _ h ↦ congrArg rank h

theorem mk_ordinalFan : #OrdinalFan = ℵ₁ := by
  refine le_antisymm ((mk_le_of_surjective surjective_collapse).trans_eq mk_vaughan) ?_
  rw [← mk_omegaOne]
  exact mk_le_of_injective (f := fun a ↦ grid a 0) fun _ _ h ↦ (grid.inj h).1

private theorem open_grid {a : OmegaOne} (ha : ¬IsSuccLimit a) (n : ℕ) :
    IsOpen ({grid a n} : Set OrdinalFan) := by
  apply isOpen_coinduced.mpr
  have he : collapse ⁻¹' {grid a n} = {pt a n} := by
    ext x
    cases x <;> simp [collapse]
  rw [he, ← basic_pt_of_not_isSuccLimit ha n (⊥, 0)]
  exact isOpen_basic (isIndex_bot _ _)

theorem piCharacter_ordinalFan : piCharacter OrdinalFan ≤ ℵ₀ := by
  apply piCharacter_le_of_closure le_rfl
  rintro (⟨a, i⟩ | ⟨c⟩) hn
  · have ha : IsSuccLimit a := by_contra fun h ↦ hn (open_grid h i)
    let f (b : OmegaOne) := grid (succ b) i
    refine ⟨f '' Iio a, le_aleph0_iff_set_countable.mpr ((OmegaOne.countable_Iio a).image f),
      ?_, mem_closure_iff.mpr ?_⟩
    · rintro _ ⟨b, _, rfl⟩
      exact open_grid (not_isSuccLimit_succ b) i
    intro U hu hx
    obtain ⟨k, hk, hs⟩ := (hasBasis_nhds (pt a i)).mem_iff.mp
      ((hu.preimage continuous_collapse).mem_nhds (show pt a i ∈ collapse ⁻¹' U from hx))
    have h := hk.lt ha
    exact ⟨f k.1, hs (show pt (succ k.1) i ∈ basic (pt a i) k from
      ⟨_, rfl, fun _ ↦ ⟨lt_succ _, (ha.succ_lt h).le⟩, fun hn ↦ (hn ha).elim⟩),
      mem_image_of_mem f h⟩
  · obtain ⟨a, _, ha, rfl⟩ := exists_gt_tipColour ⊥ c
    refine ⟨range (grid a), le_aleph0_iff_set_countable.mpr (countable_range _), ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact open_grid ha n
    exact mem_closure_of_tendsto
      ((continuous_collapse.tendsto _).comp (tendsto_pt_tip a ha))
      (Eventually.of_forall fun n ↦ mem_range_self n)

private theorem open_row (a : OmegaOne) (i : ℕ) :
    IsOpen ((fun b ↦ grid b i) '' Iic a) := by
  apply isOpen_coinduced.mpr
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨b, hb, h⟩ := hx
  cases x with
  | tip | top => cases h
  | pt c j =>
    obtain ⟨rfl, rfl⟩ := grid.inj h
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ 0) fun y hy ↦ ?_
    obtain ⟨d, rfl⟩ := exists_pt_of_mem_basic_pt hy
    exact ⟨d, (rank_le_of_mem_basic hy).trans hb, rfl⟩

private theorem grid_gdelta (a : OmegaOne) (i : ℕ) : IsGδ ({grid a i} : Set OrdinalFan) := by
  let U := (fun b ↦ grid b i) '' Iic a
  have ho : IsOpen U := open_row a i
  have hc : (U \ {grid a i}).Countable :=
    ((OmegaOne.countable_Iic a).image (fun b ↦ grid b i)).mono sdiff_subset
  have he : U ∩ (U \ {grid a i})ᶜ = {grid a i} := by
    have hx : grid a i ∈ U := mem_image_of_mem _ (mem_Iic.mpr le_rfl)
    ext x
    simp only [mem_inter_iff, mem_compl_iff, Set.mem_sdiff, mem_singleton_iff]
    grind
  exact he ▸ ho.isGδ.inter hc.isGδ_compl

private theorem closed_row (i : ℕ) : IsClosed (range fun a ↦ grid a i) := by
  have he : (range fun a ↦ grid a i) = collapse '' (range fun a ↦ pt a i) :=
    range_comp collapse (fun a ↦ pt a i)
  rw [he]
  apply isClosedMap_collapse
  refine isClosed_of_forall fun y hy ↦ ?_
  obtain ⟨k, hk, hd⟩ := exists_basic_subset_ne_pt (i := i) (y := y)
    (fun a h ↦ hy ⟨a, h.symm⟩)
  exact ⟨k, hk, fun z hz ⟨a, h⟩ ↦ hd z hz a h.symm⟩

theorem pseudocharacter_ordinalFan : pseudocharacter OrdinalFan = ℵ₀ := by
  rw [pseudocharacter_eq_aleph0_iff]
  rintro (⟨a, i⟩ | ⟨c⟩)
  · exact grid_gdelta _ _
  have he : ({apex c} : Set OrdinalFan) =
      {apex (!c)}ᶜ ∩ ⋂ i : ℕ, (range fun a ↦ grid a i)ᶜ := by
    ext x
    cases x with
    | grid a i => simp
    | apex b => cases c <;> cases b <;> simp
  rw [he]
  exact isClosed_singleton.isOpen_compl.isGδ.inter
    (IsGδ.iInter_of_isOpen fun i ↦ (closed_row i).isOpen_compl)

assert_standard_axioms mk_ordinalFan
assert_standard_axioms piCharacter_ordinalFan
assert_standard_axioms pseudocharacter_ordinalFan

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_030

-- Source: TopologyByExample.Cardinals.StandardFanTrue
section _Consolidated_031

/-!
# Character and weight of the ordinal fan

At the true apex each neighbourhood covers a final rectangle of the grid.
Otherwise arbitrarily high rows would omit unbounded sets of ranks.
A simultaneous limit of those ranks would give arbitrarily high omissions
on a true column. The bounded part of the fibre is compact, so a finite
union of members of a fixed base suffices there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Order

namespace TopologyByExample.Cardinals.Standard

namespace OrdinalFanOrder

open VaughanSpace OrdinalFan OmegaOne

/-- Countably many unbounded sets approach a common countable limit from below. -/
private theorem common_limit (A : ℕ → Set OmegaOne) (ha : ∀ i, ¬ BddAbove (A i)) :
    ∃ μ, IsSuccLimit μ ∧ ∀ i, ∀ b < μ, ∃ a ∈ A i, b < a ∧ a < μ := by
  choose f hf using fun i ↦ not_bddAbove_iff.mp (ha i)
  have step (n : ℕ) (x : OmegaOne) : ∃ y : OmegaOne, x < y ∧ ∀ i ≤ n, f i x ≤ y := by
    obtain ⟨y, hy⟩ := bddAbove_of_countable
      ((to_countable (Iic n)).image (fun i ↦ f i x))
    have h (i) (hi : i ≤ n) : f i x ≤ y := hy (mem_image_of_mem _ hi)
    exact ⟨y, (hf n x).2.trans_le (h n le_rfl), h⟩
  choose g hg h' using step
  let t (n : ℕ) : OmegaOne := Nat.rec ⊥ g n
  have hm : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ hg n (t n)
  let μ := ⨆ n, t n
  have hle (n : ℕ) : t n ≤ μ := le_ciSup (bddAbove_of_countable (countable_range _)) n
  have hlt (n : ℕ) : t n < μ := (hm n.lt_succ_self).trans_le (hle (n + 1))
  refine ⟨μ, ⟨not_isMin_of_lt (hlt 0), isSuccPrelimit_iff_succ_lt.mpr ?_⟩, ?_⟩
  · intro b hb
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hb
    exact (succ_le_of_lt hn).trans_lt (hlt n)
  intro i b hb
  obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hb
  let m := max i n
  exact ⟨f i (t m), (hf _ _).1, (hn.trans_le (hm.monotone (le_max_right i n))).trans
    (hf i (t m)).2, (h' m (t m) i (le_max_left _ _)).trans_lt (hlt (m + 1))⟩

/-- Neighbourhoods of the true apex contain a final rectangle. -/
theorem final_rectangle {U : Set OrdinalFan} (hu : IsOpen U) (hx : apex true ∈ U) :
    ∃ b : OmegaOne, ∃ n : ℕ, ∀ a > b, ∀ i ≥ n, grid a i ∈ U := by
  let A (i : ℕ) := {a : OmegaOne | grid a i ∉ U}
  suffices ∃ n, ∀ i ≥ n, BddAbove (A i) by
    obtain ⟨n, hn⟩ := this
    choose d hd using fun i : Ici n ↦ hn i.val i.property
    obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range d)
    exact ⟨b, n, fun a ha i hi ↦ by_contra fun h ↦
      ha.not_ge ((hd (⟨i, hi⟩ : Ici n) h).trans (hb (mem_range_self _)))⟩
  by_contra! h
  choose r hr hb using h
  obtain ⟨μ, hμ, hl⟩ := common_limit (A ∘ r) hb
  have ho := hu.preimage continuous_collapse
  obtain ⟨k, hk, hs⟩ := (hasBasis_nhds _).mem_iff.mp
    (ho.mem_nhds (show top μ hμ true ∈ collapse ⁻¹' U from hx))
  let i := r k.2
  have hm : pt μ i ∈ collapse ⁻¹' U :=
    hs ⟨hk.lt hμ, le_rfl, colour_pt_of_isSuccLimit hμ, hr k.2⟩
  obtain ⟨l, h, hs⟩ := (hasBasis_nhds _).mem_iff.mp (ho.mem_nhds hm)
  obtain ⟨a, ha, h₁, h₂⟩ := hl k.2 l.1 (h.lt hμ)
  exact ha (hs (show pt a i ∈ basic (pt μ i) l from
    ⟨a, rfl, fun _ ↦ ⟨h₁, h₂.le⟩, fun hn ↦ (hn hμ).elim⟩))

private def finalPart (b : OmegaOne) (n : ℕ) : Set VaughanSpace :=
  {x | b < rank x} ∩ {x | OffStrip n x} ∩ {x | IsExtra false x}ᶜ

private theorem open_finalPart (b : OmegaOne) (n : ℕ) : IsOpen (finalPart b n) := by
  have ho : IsOpen {x | b < rank x} := by
    have he : {x | b < rank x} = {x | rank x ≤ b}ᶜ := by ext; simp
    rw [he]
    exact (isClosed_setOf_rank_le b).isOpen_compl
  refine (ho.inter (isOpen_iff_mem_nhds.mpr ?_)).inter (isClosed_setOf_isExtra _).isOpen_compl
  intro x hx
  exact (hasBasis_nhds _).mem_of_superset (isIndex_bot _ n)
    (fun _ h ↦ offStrip_of_mem_basic hx h)

private theorem cover_finalPart {U : Set OrdinalFan} (hx : apex true ∈ U)
    {b : OmegaOne} {n : ℕ} (h : ∀ a > b, ∀ i ≥ n, grid a i ∈ U) :
    finalPart b n ⊆ collapse ⁻¹' U := by
  rintro (⟨a, i⟩ | ⟨a, ha⟩ | ⟨a, ha, c⟩) ⟨⟨hb, hn⟩, he⟩
  · exact h a hb i hn
  · change tipColour a ≠ false at he
    simpa [collapse, Bool.eq_true_of_not_eq_false he] using hx
  · change c ≠ false at he
    simpa [collapse, Bool.eq_true_of_not_eq_false he] using hx

private theorem fibre_apex (x : VaughanSpace) : collapse x = apex true ↔ IsExtra true x := by
  cases x <;> simp [collapse, IsExtra]

private theorem small_basis : ∃ B : Set (Set VaughanSpace), IsTopologicalBasis B ∧ #B ≤ ℵ₁ :=
  (weight_le_iff aleph0_lt_aleph_one.le).mp (weight_le_of_card_character
    ((card_le_iff aleph0_lt_aleph_one.le).mpr mk_vaughan.le)
    ((character_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))

private theorem local_le_of_fibre {x : OrdinalFan} (D : Set (Set VaughanSpace))
    (hd : #D ≤ ℵ₁) (h : ∀ U : Set OrdinalFan, IsOpen U → x ∈ U →
      ∃ V ∈ D, IsOpen V ∧ collapse ⁻¹' {x} ⊆ V ∧ V ⊆ collapse ⁻¹' U) :
    localCharacter OrdinalFan x ≤ ℵ₁ := by
  let C := {V ∈ D | IsOpen V ∧ collapse ⁻¹' {x} ⊆ V}
  let q (V : Set VaughanSpace) := (collapse '' Vᶜ)ᶜ
  refine (localCharacter_le_of_basis (B := q '' C) ?_ ?_).trans
    (mk_image_le.trans ((mk_le_mk_of_subset (show C ⊆ D from fun _ h ↦ h.1)).trans hd))
  · rintro _ ⟨V, h, rfl⟩
    refine ⟨(isClosedMap_collapse _ h.2.1.isClosed_compl).isOpen_compl, ?_⟩
    rintro ⟨y, hy, he⟩
    exact hy (h.2.2 he)
  · intro U hu hx
    obtain ⟨V, hv, ho, hs, he⟩ := h U hu hx
    refine ⟨q V, mem_image_of_mem _ (show V ∈ C from ⟨hv, ho, hs⟩), ?_⟩
    intro y hy
    obtain ⟨z, rfl⟩ := surjective_collapse y
    exact he (by_contra fun hz ↦ hy ⟨z, hz, rfl⟩)

theorem localCharacter_grid (a : OmegaOne) (i : ℕ) :
    localCharacter OrdinalFan (grid a i) ≤ ℵ₁ := by
  obtain ⟨B, hb, hs⟩ := small_basis
  refine local_le_of_fibre B hs fun U hu hx ↦ ?_
  obtain ⟨V, hv, h, hV⟩ := hb.exists_subset_of_mem_open
    (show pt a i ∈ collapse ⁻¹' U from hx) (hu.preimage continuous_collapse)
  refine ⟨V, hv, hb.isOpen hv, ?_, hV⟩
  have he : collapse ⁻¹' {grid a i} = {pt a i} := by
    ext x
    cases x <;> simp [collapse]
  rwa [he, singleton_subset_iff]

theorem localCharacter_true : localCharacter OrdinalFan (apex true) ≤ ℵ₁ := by
  classical
  obtain ⟨B, hb, hs⟩ := small_basis
  let Y (p : OmegaOne × ℕ × Finset B) : Set VaughanSpace :=
    finalPart p.1 p.2.1 ∪ ⋃ j ∈ p.2.2, j.val
  refine local_le_of_fibre (range Y) (mk_range_le.trans ?_) ?_
  · have hf : #(Finset B) ≤ ℵ₁ := by
      cases finite_or_infinite B with
      | inl h => exact mk_le_aleph0.trans aleph0_lt_aleph_one.le
      | inr h => exact (mk_finset_of_infinite B).trans_le hs
    simp only [mk_prod, lift_id, mk_omegaOne, mk_nat]
    exact (mul_le_mul' le_rfl ((mul_le_mul' aleph0_lt_aleph_one.le hf).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le))).trans_eq (mul_eq_self aleph0_lt_aleph_one.le)
  intro U hu hx
  obtain ⟨b, n, hr⟩ := final_rectangle hu hx
  let S := {j : B | j.val ⊆ collapse ⁻¹' U}
  have hc := (isCompact_setOf_rank_le b).inter_right (isClosed_setOf_isExtra true)
  obtain ⟨F, hF, hf, hc⟩ := hc.elim_finite_subcover_image (b := S) (c := Subtype.val)
    (fun j _ ↦ hb.isOpen j.property) (by
      intro z hz
      obtain ⟨V, hv, h, hV⟩ := hb.exists_subset_of_mem_open
        (show z ∈ collapse ⁻¹' U from
          show collapse z ∈ U by rw [(fibre_apex z).mpr hz.2]; exact hx)
        (hu.preimage continuous_collapse)
      exact mem_iUnion₂.mpr ⟨⟨V, hv⟩, hV, h⟩)
  refine ⟨Y (b, n, hf.toFinset), mem_range_self _, (open_finalPart b n).union
    (isOpen_biUnion fun j _ ↦ hb.isOpen j.property), ?_, ?_⟩
  · intro z hz
    have he := (fibre_apex z).mp hz
    rcases le_or_gt (rank z) b with h | h
    · obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (hc ⟨h, he⟩)
      exact Or.inr (mem_iUnion₂.mpr ⟨j, hf.mem_toFinset.mpr hj, h⟩)
    refine Or.inl ⟨⟨h, ?_⟩, fun h' ↦ disjoint_left.mp disjoint_setOf_isExtra he h'⟩
    change OffStrip n z
    cases z with
    | pt => exact he.elim
    | tip | top => trivial
  · exact union_subset (cover_finalPart hx hr) (iUnion₂_subset fun j hj ↦
      hF (hf.mem_toFinset.mp hj))

end OrdinalFanOrder

open OrdinalFanOrder

/-- The threshold cofinality exactly measures character. -/
theorem character_ordinalFan : character OrdinalFan = ordinalFanCof := by
  rw [ordinalFanCof_eq]
  refine le_antisymm (max_le (aleph0_lt_aleph_one.le.trans uncountable_cof)
    (ciSup_le' ?_)) (localCharacter_false.ge.trans (localCharacter_le_character _))
  rintro (⟨a, i⟩ | ⟨c⟩)
  · exact (localCharacter_grid _ _).trans uncountable_cof
  cases c
  · exact localCharacter_false.le
  · exact localCharacter_true.trans uncountable_cof

/-- The space has only ℵ₁ points, so weight agrees with character. -/
theorem weight_ordinalFan : weight OrdinalFan = ordinalFanCof :=
  le_antisymm (weight_le_of_card_character
    ((card_le_iff (aleph0_lt_aleph_one.le.trans aleph_one_le_ordinalFanCof)).mpr
      (mk_ordinalFan.trans_le aleph_one_le_ordinalFanCof)) character_ordinalFan.le)
    (character_ordinalFan.ge.trans (character_le_weight _))

assert_standard_axioms character_ordinalFan
assert_standard_axioms weight_ordinalFan

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_031

-- Source: TopologyByExample.Cardinals.StandardOrdinals
section _Consolidated_032

/-!
# Cardinal functions on ordinal products

Finite intersections of cylinders bound the weight of powers. In the
planks an open projection onto the closed ordinal interval transfers
its uncountable π-character. The Alexandroff plank changes the topology
at the corner, where countable subsets of the dense columns still have
bounded ordinal projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace Topology OnePoint

namespace TopologyByExample.Cardinals.Standard

/-- A power has weight at most the maximum of the original weight and the index size. -/
theorem weight_power_le {I X : Type} [TopologicalSpace X] {κ : Cardinal}
    (hi : #I ≤ κ) (hw : weight X ≤ κ) : weight (I → X) ≤ κ := by
  classical
  have hκ := (aleph0_le_weight X).trans hw
  obtain ⟨B, hb, hs⟩ := (weight_le_iff hκ).mp hw
  let C (p : I × B) := {f : I → X | f p.1 ∈ p.2.val}
  let A (F : Finset (I × B)) := ⋂ p ∈ F, C p
  rw [weight_le_iff hκ]
  refine ⟨range A, ?_, mk_range_le.trans ((mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max _).trans (max_le hκ ?_)))⟩
  · refine IsTopologicalBasis.of_isOpen_of_subset ?_
      (isTopologicalBasis_pi (X := fun _ : I ↦ X) fun _ ↦ hb) ?_
    · rintro _ ⟨F, rfl⟩
      exact isOpen_biInter_finset fun p _ ↦ (hb.isOpen p.2.property).preimage
        (continuous_apply p.1)
    · rintro _ ⟨U, F, hu, rfl⟩
      let g (i : F) : I × B := (i.val, ⟨U i.val, hu _ i.property⟩)
      refine ⟨Finset.univ.image g, ?_⟩
      ext f
      simp only [A, C, mem_iInter, Finset.mem_image, Finset.mem_univ, true_and,
        forall_exists_index, forall_apply_eq_imp_iff, Set.mem_ofPred_eq, g, mem_pi]
      exact Subtype.forall
  · simp only [mk_prod, lift_id]
    exact (mul_le_mul' hi hs).trans_eq (mul_eq_self hκ)

/-- The first-countable space of countable ordinals has weight at most ℵ₁. -/
theorem weight_omegaOne : weight OmegaOne ≤ ℵ₁ :=
  (weight_le_max_card_character _).trans
    (max_le ((card_le_iff aleph0_lt_aleph_one.le).mpr mk_omegaOne.le)
      ((character_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))

/-- Countable powers preserve the upper bound ℵ₁ on weight. -/
theorem weight_omegaOnePower : weight (ℕ → OmegaOne) ≤ ℵ₁ :=
  weight_power_le (mk_nat.trans_le aleph0_lt_aleph_one.le) weight_omegaOne

/-- Adjoining the last point preserves the weight bound. -/
theorem weight_omegaOnePlusOne : weight (OnePoint OmegaOne) ≤ ℵ₁ :=
  (weight_onePoint_le _).trans weight_omegaOne

/-- Every countable set of countable ordinals lies in a compact initial segment. -/
theorem piCharacter_omegaOnePlusOne : ℵ₁ ≤ piCharacter (OnePoint OmegaOne) := by
  apply aleph_one_le_piCharacter_onePoint
  intro S hs
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hs
  exact ⟨Iic b, isClosed_Iic, OmegaOne.isCompact_Iic b, fun _ h ↦ hb h⟩

/-- Product weight for the ordinal by its successor. -/
theorem weight_omegaOne_times_successor : weight (OmegaOne × OnePoint OmegaOne) ≤ ℵ₁ := by
  rw [weight_prod]
  exact max_le weight_omegaOne weight_omegaOnePlusOne

/-- Project onto the closed ordinal. -/
theorem piCharacter_omegaOne_times_successor : ℵ₁ ≤ piCharacter (OmegaOne × OnePoint OmegaOne) :=
  piCharacter_omegaOnePlusOne.trans
    (piCharacter_le_of_isOpenMap isOpenMap_snd continuous_snd Prod.snd_surjective)

/-- The second coordinate of the Tychonoff plank is homeomorphic to compactified ℕ. -/
theorem weight_tychonoffPlank :
    weight (OnePoint OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ≤ ℵ₁ := by
  have hw : weight (OnePoint OmegaOne × OnePoint ℕ) ≤ ℵ₁ := by
    rw [weight_prod, weight_onePoint ℕ]
    exact max_le weight_omegaOnePlusOne
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp hw
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨_, TychonoffPlank.onePointHomeomorph.symm.isInducing.isTopologicalBasis hb, ?_⟩
  have h := (mk_image_le_lift (s := B)
    (f := preimage TychonoffPlank.onePointHomeomorph.symm)).trans (lift_le.mpr hs)
  simpa using h

/-- Open continuous surjections transfer uncountable π-character across universes. -/
theorem aleph_one_le_piCharacter_of_isOpenMap {X : Type*} {Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (hs : Function.Surjective f) (hp : ℵ₁ ≤ piCharacter Y) : ℵ₁ ≤ piCharacter X := by
  rw [aleph_one_le_iff] at hp ⊢
  by_contra! h
  refine hp.not_ge ((piCharacter_le_iff le_rfl).mpr ?_)
  intro y
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨B, ⟨hb, hr⟩, hsB⟩ := (piCharacter_le_iff le_rfl).mp h x
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, le_aleph0_iff_set_countable.mpr
    ((le_aleph0_iff_set_countable.mp hsB).image _)⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨ho _ (hb U hU).1, (hb U hU).2.image f⟩
  · intro V hV hx
    obtain ⟨U, hU, hsub⟩ := hr _ (hV.preimage hc) hx
    exact ⟨_, mem_image_of_mem _ hU, image_subset_iff.mpr hsub⟩

/-- The first projection of the plank is an open surjection. -/
theorem piCharacter_tychonoffPlank :
    ℵ₁ ≤ piCharacter (OnePoint OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  aleph_one_le_piCharacter_of_isOpenMap isOpenMap_fst continuous_fst
    (fun x ↦ ⟨(x, TychonoffPlank.natHomeomorphIio ∞), rfl⟩) piCharacter_omegaOnePlusOne

/-- Passing to the deleted plank does not increase weight. -/
theorem weight_deletedTychonoffPlank : weight DeletedTychonoffPlank ≤ ℵ₁ := by
  refine (weight_subtype_le _).trans ?_
  rw [weight_prod, weight_onePoint ℕ]
  exact max_le weight_omegaOnePlusOne
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)

/-- The first projection of the deleted plank remains an open surjection. -/
theorem piCharacter_deletedTychonoffPlank : ℵ₁ ≤ piCharacter DeletedTychonoffPlank :=
  piCharacter_omegaOnePlusOne.trans (piCharacter_le_of_isOpenMap
    (isOpenMap_fst.comp isOpen_compl_singleton.isOpenMap_subtypeVal)
    (continuous_fst.comp continuous_subtypeVal)
    (fun x ↦ ⟨DeletedTychonoffPlank.mkNat x 0, rfl⟩))

/-- The deleted ordinal square embeds in the product of two compactified ordinals. -/
theorem weight_deletedOrdinalSquare : weight DeletedOrdinalSquare ≤ ℵ₁ := by
  refine (weight_subtype_le _).trans ?_
  rw [weight_prod, max_self, ← weight_homeomorph OmegaOnePlusOne.homeomorphWithTop]
  exact weight_omegaOnePlusOne

/-- The deleted ordinal square has an open projection onto the whole closed ordinal. -/
theorem piCharacter_deletedOrdinalSquare : ℵ₁ ≤ piCharacter DeletedOrdinalSquare := by
  have h := piCharacter_omegaOnePlusOne
  rw [piCharacter_homeomorph OmegaOnePlusOne.homeomorphWithTop] at h
  exact h.trans (piCharacter_le_of_isOpenMap
    (isOpenMap_fst.comp isOpen_compl_singleton.isOpenMap_subtypeVal)
    (continuous_fst.comp continuous_subtypeVal)
    (fun x ↦ ⟨DeletedOrdinalSquare.right x ⊥, rfl⟩))

open AlexandroffPlank

/-- Only the neighbourhoods of the corner require extra base elements. -/
theorem weight_alexandroffPlank : weight AlexandroffPlank ≤ ℵ₁ := by
  have hw : weight Base ≤ ℵ₁ := by
    let : Nonempty (Icc (-1 : ℝ) 1) := ⟨one⟩
    change weight (OnePoint OmegaOne × Icc (-1 : ℝ) 1) ≤ ℵ₁
    rw [weight_prod]
    exact max_le weight_omegaOnePlusOne
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp hw
  let A := fun p : OmegaOne × ℕ ↦ ofP '' U p.1 p.2
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨(preimage toP '' B) ∪ range A, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_range_le.trans ?_)).trans_eq
      (add_eq_self aleph0_lt_aleph_one.le))⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ (⟨b, h, rfl⟩ | ⟨p, rfl⟩)
      · exact (hb.isOpen h).preimage continuous_toP
      · exact isOpen_U p.1 p.2
    intro x W hx ho
    by_cases he : toP x = corner
    · obtain ⟨α, n, h⟩ := ((AlexandroffPlank.isOpen_iff.mp ho) _ hx).2 he
      exact ⟨A (α, n), Or.inr (mem_range_self _),
        ⟨corner, mem_insert _ _, by rw [← he, ofP_toP]⟩, image_subset_iff.mpr h⟩
    obtain ⟨b, h, hxb, hsub⟩ := hb.mem_nhds_iff.mp
      (((AlexandroffPlank.isOpen_iff.mp ho) _ hx).1 he)
    exact ⟨_, Or.inl (mem_image_of_mem _ h), hxb, hsub⟩
  · simp only [mk_prod, mk_nat, mk_omegaOne, lift_id]
    exact (mul_le_mul' le_rfl aleph0_lt_aleph_one.le).trans_eq (mul_eq_self aleph0_lt_aleph_one.le)

/-- Countably many points from the dense columns have bounded ordinal coordinates. -/
theorem piCharacter_alexandroffPlank : ℵ₁ ≤ piCharacter AlexandroffPlank := by
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image
    (f := fun p : OmegaOne × Icc (-1 : ℝ) 1 ↦ col p.1 p.2)
    dense_range_col (ofP corner)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((le_aleph0_iff_set_countable.mp (hs.trans hc)).image Prod.fst)
  obtain ⟨_, ⟨p, hp, he⟩, s, hS, rfl⟩ := mem_closure_iff.mp hx _ (isOpen_U b 0)
    (mem_image_of_mem _ (mem_insert _ _))
  have h : p.1 = (s.1 : OnePoint OmegaOne) := congrArg (fun x ↦ (toP x).1) he
  rcases hp with rfl | hp
  · exact coe_ne_infty _ h.symm
  exact hp.1 ⟨s.1, hb (mem_image_of_mem _ hS), h.symm⟩

/-- A row away from the corner retains the ordinal limit and its uncountable pseudocharacter. -/
theorem pseudocharacter_alexandroffPlank : ℵ₁ ≤ pseudocharacter AlexandroffPlank := by
  let := T2Space.of_injective_continuous (f := toP)
    (fun _ _ h ↦ congrArg ofP h) continuous_toP
  apply aleph_one_le_pseudocharacter (fun α ↦ row one α) (row one ∞)
    (fun α h ↦ coe_ne_infty α (congrArg (fun x ↦ (toP x).1) h))
  intro W ho hx
  have hc : one ≠ zero := fun h ↦ one_ne_zero (congrArg Subtype.val h)
  obtain ⟨b, hb⟩ := TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty
    ((ho.preimage (continuous_row hc)).mem_nhds hx)
  exact ⟨Order.succ b, fun β hβ ↦ hb _ ((Order.lt_succ b).trans_le hβ)⟩

assert_standard_axioms weight_omegaOnePower
assert_standard_axioms weight_alexandroffPlank
assert_standard_axioms piCharacter_alexandroffPlank
assert_standard_axioms pseudocharacter_alexandroffPlank

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_032

-- Source: TopologyByExample.Cardinals.StandardOrigins
section _Consolidated_033

/-!
# Lines with multiple origins

The origins are closed discrete. The opposite bound on weight comes
from taking one countable base per sheet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.Standard

open WithOrigins

/-- The extent counts the origins, with the usual countable minimum. -/
theorem origins_extent_and_weight (I : Type) :
    extent (LineWithOrigins I) = max ℵ₀ #I ∧ weight (LineWithOrigins I) = max ℵ₀ #I := by
  let f : I → LineWithOrigins I := origin
  have hc {D : Set (LineWithOrigins I)} (h : D ⊆ range f) : IsClosed D := by
    rw [← image_preimage_eq_of_subset h]
    exact isClosed_origin_image _
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun D hD ↦ ⟨D, hc hD, inter_eq_self_of_subset_left hD⟩
  have he : max ℵ₀ #I ≤ extent (LineWithOrigins I) := by
    refine max_le (aleph0_le_extent _) ?_
    rw [← mk_range_eq f origin_injective]
    exact mk_le_extent (hc Subset.rfl) hd
  have hw : weight (LineWithOrigins I) ≤ max ℵ₀ #I := by
    refine weight_le_of_open_cover (le_max_left _ _) (le_max_right _ _)
      (fun i : I ↦ range (chart i : ℝ → LineWithOrigins I)) isOpen_range_chart
      (iUnion_eq_univ_iff.mp iUnion_range_chart) fun i ↦ ?_
    rw [← weight_homeomorph (isOpenEmbedding_chart i).isEmbedding.toHomeomorph,
      weight_eq_aleph0_iff.mpr inferInstance]
    exact le_max_left _ _
  have h := (extent_le_lindelofDegree (LineWithOrigins I)).trans (lindelofDegree_le_weight _)
  exact ⟨(h.trans hw).antisymm he, hw.antisymm (he.trans h)⟩

theorem continuum_le_extent_origins : (𝔠 : Cardinal) ≤ extent (LineWithOrigins ℝ) := by
  rw [(origins_extent_and_weight ℝ).1, mk_real]
  exact le_max_right _ _

theorem power_le_extent_origins : (2 : Cardinal) ^ 𝔠 ≤ extent (LineWithOrigins (Set ℝ)) := by
  rw [(origins_extent_and_weight (Set ℝ)).1, mk_set, mk_real]
  exact le_max_right _ _

assert_standard_axioms origins_extent_and_weight

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_033
