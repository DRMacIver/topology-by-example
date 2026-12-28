/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoreCoverage
public import TopologyByExample.Cardinals.GchConsistency
public import TopologyByExample.Cardinals.StandardCountArens
public import TopologyByExample.Cardinals.StandardLines
public import TopologyByExample.Cardinals.StandardNovakDouble
public import TopologyByExample.Cardinals.StandardOrdered
public import TopologyByExample.Cardinals.StandardPlank
public import TopologyByExample.Forcing.HigherSouslin.ApproximateNames
public import TopologyByExample.Forcing.HigherSouslin.CofinalChains
public import TopologyByExample.Forcing.HigherSouslin.DenseChains
public import TopologyByExample.Forcing.HigherSouslin.Iterate
public import TopologyByExample.Forcing.LeftSeparated.HigherSouslin
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.ForkPower
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ScaleDcpo
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.SparseGapGrid
import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
import TopologyByExample.Theorems.MediumCluster9MainClosures
import all TopologyByExample.Operators.DuplicateTransfers
import all TopologyByExample.Spaces.CountableCoreProfile
import all TopologyByExample.Spaces.DomainTheorySpaces
import all TopologyByExample.Spaces.NoetherianMAD
import all TopologyByExample.Spaces.NovakCofiniteExtension
import all TopologyByExample.Spaces.ScaleDcpo
import all TopologyByExample.Spaces.SparseGapGrid
import all TopologyByExample.Spaces.SparseTwin023

/-!
# `TopologyByExample.Cardinals.LeafBundle001`

Sparse DAG bundle of 23 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.BelowContinuum
section _Consolidated_001

/-!
# All 384 weak orders strictly below the continuum

Retain the countable benchmark but drop the position of the continuum.
The Hasse inequalities and w ≤ max (|X|, χ) are then complete under the
large-continuum hypothesis. In fact one can put all six values strictly
below the continuum at the same time. The construction only takes six
summands and works uniformly with repeated levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- Append the continuum as the unique largest level. -/
def below (s : Rank6) := s.insertShared (s.maxVal + 1)

/-- Supply the density by a final-segment space, or a countable space at
level zero. The other five summands control c, L, χ, min(w, |X|) and |X|. -/
def recipe (s : Rank6) : GapSum.Recipe :=
  (if s.d = 0 then .beth (.disc 0) else .tail (Fin.ofNat 6 (s.d - 1)),
   .adSub (Fin.ofNat 8 s.c),
   [.niem (Fin.ofNat 8 s.L), .cdcube (Fin.ofNat 8 s.chi),
    .sorg (Fin.ofNat 8 (min s.w s.card)), .sub (Fin.ofNat 8 s.card)])

/-- All the ranks computed from the uniform recipe agree with the prescribed ones. -/
theorem recipe_check :
    dense6List.all (fun s ↦ decide (GapSum.rank (recipe s) = below s)) = true := by
  decide +kernel

/-- Every weak order on the six functions with the countable benchmark
from the list is realised strictly below a sufficiently large continuum. -/
theorem below_realised (h : aleph 6 < (𝔠 : Cardinal.{0}))
    {s : Rank6} (hs : s ∈ dense6List) : Realised (below s) := by
  have he := of_decide_eq_true (List.all_eq_true.mp recipe_check s hs)
  rw [← he]
  exact GapSum.rank_realised h _

/-- The Hasse constraints and the weight bound are necessary and sufficient
for a densely numbered order strictly below the continuum. -/
theorem below_iff (h : aleph 6 < (𝔠 : Cardinal.{0}))
    (s : Rank6) (hs : s.isDense = true) :
    Realised (below s) ↔
      s.c ≤ s.d ∧ s.d ≤ s.w ∧ s.L ≤ s.w ∧ s.chi ≤ s.w ∧ s.d ≤ s.card ∧
        s.L ≤ s.card ∧ s.w ≤ max s.card s.chi := by
  constructor
  · rintro ⟨X, t, hi, ht, he⟩
    have hv := denseRank8_isZfcCore X
    rw [he] at hv
    simp only [below, Rank6.insertShared, Rank8.isZfcCore, Bool.and_eq_true] at hv
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨_, hcd⟩, hdw⟩, hlw⟩, hcw⟩, hdx⟩, hlx⟩, hw⟩,
      _⟩, _⟩, _⟩, _⟩, _⟩, _⟩ := hv
    exact ⟨of_decide_eq_true hcd, of_decide_eq_true hdw, of_decide_eq_true hlw,
      of_decide_eq_true hcw, of_decide_eq_true hdx, of_decide_eq_true hlx, of_decide_eq_true hw⟩
  · rintro ⟨hcd, hdw, hlw, hcw, hdx, hlx, hw⟩
    have hlt (i : ℕ) (hi : i ∈ s.toList) : i < 7 := by
      have ha := List.all_eq_true.mp hs i hi
      simp only [Bool.and_eq_true] at ha
      exact of_decide_eq_true ha.1
    apply below_realised h
    exact mem_dense6List_of_valid s (hlt _ (by simp [Rank6.toList]))
      (hlt _ (by simp [Rank6.toList])) (hlt _ (by simp [Rank6.toList]))
      (hlt _ (by simp [Rank6.toList])) (hlt _ (by simp [Rank6.toList]))
      (hlt _ (by simp [Rank6.toList])) hcd hdx hlx hdw hlw hcw hw hs

assert_standard_axioms below_realised
assert_standard_axioms below_iff

end TopologyByExample.Cardinals.Coverage

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.JointConsistency
section _Consolidated_002

/-!
# A single model for all the hypotheses in the GCH classification

Start with both first-countable witnesses and GCH. Add three higher
Souslin trees in descending order, preserving the two witnesses at every
step. The final countable transitive model satisfies the conjunction
of the four closed sentences.

The consistency certificate concerns this conjunction. The classification
of the 304 profiles is a Lean consequence of the four hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The four hypotheses hold in one countable transitive model of ZFC. -/
theorem exists_ctm_gch_higherSouslinTrees123_bucketD :
    ∃ M : CTM.{u}, GCHIn M.carrier ∧ ExistsHigherSouslinTrees123In M.carrier ∧
      ExistsSmallLindelofBaseIn M.carrier ∧ ExistsClosedDiscreteBaseIn M.carrier := by
  obtain ⟨M, hg, hd⟩ := exists_ctm_gch_leftSepBase.{u}
  have hpres : PreservedByHigherSouslin fun N : CTM.{u} ↦
      ExistsSmallLindelofBaseIn N.carrier ∧ ExistsClosedDiscreteBaseIn N.carrier := by
    intro N hGCH κ hκM hκReg hω G P hG hD
    exact higherSouslinPoset_preserves_leftSepBase N hGCH hκM hκReg hω hG hD.1 hD.2
  exact hpres.add_trees123 M hg hd

/-- One closed sentence expressing the joint hypotheses. -/
def gchHigherSouslinBucketDSentence : ZFFormula :=
  gchSentence.and (existsHigherSouslinTrees123Sentence.and
    (existsSmallLindelofBaseSentence.and existsClosedDiscreteBaseSentence))

theorem isSentence_gchHigherSouslinBucketDSentence :
    gchHigherSouslinBucketDSentence.IsSentence := rfl

/-- Interpretation of the joint sentence inside a transitive model. -/
theorem satisfies_gchHigherSouslinBucketDSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M gchHigherSouslinBucketDSentence ↔
      GCHIn M ∧ ExistsHigherSouslinTrees123In M ∧
        ExistsSmallLindelofBaseIn M ∧ ExistsClosedDiscreteBaseIn M := by
  simp only [gchHigherSouslinBucketDSentence, Satisfies, Realize]
  exact and_congr satisfies_gchSentence_iff
    (and_congr satisfies_existsHigherSouslinTrees123Sentence_iff
      (and_congr (satisfies_existsSmallLindelofBaseSentence_iff M)
        (satisfies_existsClosedDiscreteBaseSentence_iff M)))

/-- A simultaneous realisation of all four closed sentences. -/
theorem exists_ctm_satisfies_gchHigherSouslinBucketDSentence :
    ∃ M : CTM.{u}, Satisfies M.carrier gchHigherSouslinBucketDSentence := by
  obtain ⟨M, h⟩ := exists_ctm_gch_higherSouslinTrees123_bucketD.{u}
  exact ⟨M, satisfies_gchHigherSouslinBucketDSentence_iff.mpr h⟩

/-- The ZFC calculus does not refute the conjunction of the four hypotheses. -/
theorem not_provable_not_gchHigherSouslinBucketDSentence :
    ¬ Provable zfcTheory (.not gchHigherSouslinBucketDSentence) :=
  not_provable_zfc_not_of_ctm exists_ctm_satisfies_gchHigherSouslinBucketDSentence.{0}

assert_standard_axioms not_provable_not_gchHigherSouslinBucketDSentence
assert_standard_axioms exists_ctm_gch_higherSouslinTrees123_bucketD
assert_standard_axioms exists_ctm_satisfies_gchHigherSouslinBucketDSentence

end TopologyByExample.Forcing

namespace TopologyByExample.Cardinals

open TopologyByExample.Forcing

/-- In the ambient universe the joint sentence expresses exactly the four
hypotheses used in the original constructions. -/
theorem satisfies_gchHigherSouslinBucketDSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) gchHigherSouslinBucketDSentence ↔
      GCH.{0} ∧ ExistsHigherSouslinTrees123 ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness :=
  satisfies_gchHigherSouslinBucketDSentence_iff.trans
    (and_congr gchIn_univ_iff (and_congr existsHigherSouslinTrees123In_univ_iff
      (and_congr existsBucketD1WitnessIn_univ_iff existsBucketD2WitnessIn_univ_iff)))

/-- Joint consistency of GCH, the three higher Souslin trees and both
first-countable witnesses. -/
def gchAndHigherSouslinTrees123AndBucketDConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsHigherSouslinTrees123 ∧
      ExistsBucketD1Witness ∧ ExistsBucketD2Witness) where
  sentence := gchHigherSouslinBucketDSentence
  isSentence := isSentence_gchHigherSouslinBucketDSentence
  faithful := satisfies_gchHigherSouslinBucketDSentence_univ_iff
  model := exists_ctm_satisfies_gchHigherSouslinBucketDSentence.{0}

/-- Only the first of the two base systems is required to reach the GCH bound. -/
theorem Coverage.exact_of_base_system (hg : GCH.{0}) (h₁ : ExistsBucketD1Witness) :
    realisedRows.ncard = 304 ∧ ∀ r : Rank8, Coverage.Realised r ↔ r ∈ gchCandidates := by
  have hw := Coverage.smallDegree_realised (ch_of_gch hg) h₁
  exact ⟨(Coverage.core_exact hg).mpr hw, fun _ ↦ Coverage.realised_iff hg hw⟩

/-- The joint hypotheses give precisely the 304 profiles on the GCH list. -/
theorem Coverage.joint_exact
    (h : GCH.{0} ∧ ExistsHigherSouslinTrees123 ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness) :
    realisedRows.ncard = 304 ∧ ∀ r : Rank8, Coverage.Realised r ↔ r ∈ gchCandidates := by
  exact Coverage.exact_of_base_system h.1 h.2.2.1

assert_standard_axioms Coverage.exact_of_base_system
assert_standard_axioms gchAndHigherSouslinTrees123AndBucketDConsistentWithZFC
assert_standard_axioms Coverage.joint_exact

end TopologyByExample.Cardinals

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardCountColumn
section _Consolidated_003

/-!
# Arens space inside the compactified column-limit grid

Deleting the old whole-grid limit gives an open copy of Arens space.
Indeed, a compact set contains only finitely many column limits. In
the converse direction a set containing the old whole-grid limit and
only finitely many column limits is necessarily compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter ArensSpace ColumnLimitGrid
open scoped _root_.OnePoint

/-- The top of Arens space goes to infinity and the rest of the grid is fixed. -/
def arensToOnePoint : ArensSpace → OnePoint ColumnLimitGrid
  | .top => ∞
  | .lim m => col m
  | .pt m n => grid (m, n)

private theorem arens_inj : Function.Injective arensToOnePoint := by
  intro x y
  cases x <;> cases y <;> simp [arensToOnePoint]

private theorem arens_continuous : Continuous arensToOnePoint := by
  rw [continuous_def]
  intro U hu
  obtain ⟨hc, ho⟩ := OnePoint.isOpen_def.mp hu
  refine ArensSpace.isOpen_iff.mpr ⟨fun m hm ↦ ho.2 m hm, fun h ↦ ?_⟩
  exact eventually_cofinite.mpr (finiteColumns (hc h))

private theorem arens_open : IsOpenMap arensToOnePoint := by
  intro U hu
  let V := (OnePoint.some : ColumnLimitGrid → _) ⁻¹' (arensToOnePoint '' U)
  have hn : corner ∉ V := by
    rintro ⟨x, -, he⟩
    cases x <;> simp [arensToOnePoint] at he
  have he (m : ℕ) : col m ∈ V ↔ ArensSpace.lim m ∈ U :=
    show arensToOnePoint (.lim m) ∈ arensToOnePoint '' U ↔ .lim m ∈ U from
      arens_inj.mem_set_image
  refine OnePoint.isOpen_def.mpr ⟨?_, fun h ↦ (hn h).elim, fun m hm ↦ ?_⟩
  · intro hx
    have ht : ArensSpace.top ∈ U := arens_inj.mem_set_image.mp hx
    have hf := eventually_cofinite.mp ((ArensSpace.isOpen_iff.mp hu).2 ht)
    have hk := (compactCone grid corner (fun _ h ↦ h.1) (grid ⁻¹' Vᶜ)).union
      (hf.image col).isCompact
    have heq : insert corner (grid '' (grid ⁻¹' Vᶜ)) ∪
        col '' {m | ArensSpace.lim m ∉ U} = Vᶜ := by
      ext y
      cases y <;> simp [hn, he]
    exact heq ▸ hk
  exact ((ArensSpace.isOpen_iff.mp hu).1 m ((he m).mp hm)).mono fun n h ↦
    mem_image_of_mem arensToOnePoint h

theorem arens_openEmbedding : IsOpenEmbedding arensToOnePoint :=
  .of_continuous_injective_isOpenMap arens_continuous arens_inj arens_open

theorem opc_column_character : character (OnePoint ColumnLimitGrid) = dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  refine le_antisymm ((character_le_iff hk).mpr ?_)
    (arens_character.symm.trans_le (character_le_inducing arens_openEmbedding.isInducing))
  intro x
  cases x with
  | coe y =>
    have hy : character ColumnLimitGrid = ℵ₀ := character_eq_aleph0_iff.mpr inferInstance
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp (hy.trans_le hk) y
    refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
  | infty =>
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp arens_character.le .top
    refine ⟨Set.image arensToOnePoint '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨arens_open _ (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage arens_continuous) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩

assert_standard_axioms arens_openEmbedding
assert_standard_axioms opc_column_character

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.StandardCountNoetherian
section _Consolidated_004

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
      (S := {i}) (g := j) (by simpa only [Finset.mem_singleton, ne_eq] using hj)
    have hn : ¬branch j ⊆ branch i := by simpa only [Finset.mem_singleton, iUnion_iUnion_eq_left,
        empty_subset, sup_of_le_right] using h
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
    simpa only [ge_iff_le, mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const,
        lift_eq_id, id_eq, mk_eq_aleph0, two_power_aleph0] using h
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
end _Consolidated_004

-- Source: TopologyByExample.Cardinals.StandardCountBranch
section _Consolidated_005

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
  rw [← show #(Set ℕ) = 𝔠 by simp only [mk_set, mk_eq_aleph0, two_power_aleph0]]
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
    simp only [height, Rat.cast_sub, Rat.cast_one, sub_lt_self_iff, zero_lt_one]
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
end _Consolidated_005

-- Source: TopologyByExample.Cardinals.StandardCountDuplicate
section _Consolidated_006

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
end _Consolidated_006

-- Source: TopologyByExample.Cardinals.StandardCountSparse
section _Consolidated_007

/-!
# The sparse gap grid

Independent tail thresholds above a point give a base of size at
most the dominating number. For the reverse inequality delete one
point in each row, placing it so far to the right that diagonal rays
eventually pass to its left. Reading out horizontal thresholds of
a π-base yields a dominating family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter Spaces Spaces.SparseGapGrid

/-- The pointwise order on sequences on any countable index set
has a cofinal family of size at most the dominating number. -/
theorem pointwise_cofinal (I : Type) [Countable I] :
    ∃ F : Set (I → ℕ), #F ≤ dominatingNumber ∧ ∀ g, ∃ f ∈ F, g ≤ f := by
  classical
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  obtain ⟨D, hd, hm⟩ := exists_dominating_cardinal_eq
  let b (p : ℕ × D) (i : I) := max p.1 (p.2.val (e i))
  refine ⟨range b, mk_range_le.trans ?_, ?_⟩
  · rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]
  intro g
  let G := Function.extend e g (fun _ ↦ 0)
  obtain ⟨f, hf, hh⟩ := hd G
  obtain ⟨j, hj⟩ := eventually_atTop.mp hh
  let m := (Finset.range j).sup G
  refine ⟨_, mem_range_self (m, ⟨f, hf⟩), fun i ↦ ?_⟩
  have hg : G (e i) = g i := he.extend_apply _ _ _
  rw [← hg]
  rcases lt_or_ge (e i) j with h | h
  · exact le_max_of_le_left (Finset.le_sup (f := G) (Finset.mem_range.mpr h))
  exact le_max_of_le_right (hj _ h)

private def upperTail (x : X) (g : X → ℕ) : Set X :=
  insert x {z | ∃ y : X, x.val ≤ y.val ∧ y.val ≤ z.val ∧ ∃ n : ℕ, g y ≤ n ∧
    (z = shift y n 0 ∨ z = shift y 0 n ∨ z = shift y (t n) (t n))}

private theorem upperTail_open (x : X) (g : X → ℕ) : IsOpen (upperTail x g) := by
  intro z hz y hy
  have hxy : x.val ≤ y.val := by
    rcases hz with rfl | ⟨w, hxw, hwz, -⟩
    · exact hy
    exact hxw.trans (hwz.trans hy)
  filter_upwards [eventually_ge_atTop (g y), tails_upper y] with n hn h
  exact ⟨Or.inr ⟨y, hxy, h.1, n, hn, .inl rfl⟩, Or.inr ⟨y, hxy, h.2.1, n, hn, .inr (.inl rfl)⟩,
    Or.inr ⟨y, hxy, h.2.2, n, hn, .inr (.inr rfl)⟩⟩

theorem sparse_character : character X ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  rw [character_le_iff hk]
  intro x
  obtain ⟨F, hF, hcof⟩ := pointwise_cofinal X
  refine ⟨upperTail x '' F, ?_, ?_, mk_image_le.trans hF⟩
  · rintro _ ⟨g, -, rfl⟩
    exact ⟨upperTail_open _ _, mem_insert _ _⟩
  intro U hu hx
  choose! g hg using fun y hy ↦ eventually_atTop.mp (hu x hx y hy)
  obtain ⟨f, hf, hfg⟩ := hcof g
  refine ⟨_, mem_image_of_mem _ hf, ?_⟩
  rintro z (rfl | ⟨y, hy, -, n, hn, he⟩)
  · exact hx
  have h := hg y hy n ((hfg y).trans hn)
  rcases he with rfl | rfl | rfl
  · exact h.1
  · exact h.2.1
  exact h.2.2

private def avoidGraph (g : ℕ → ℕ) : Set X :=
  {p | p.val.i ≠ 2 * p.val.j + g p.val.j.toNat}

private theorem avoidGraph_open (g : ℕ → ℕ) : IsOpen (avoidGraph g) := by
  intro _ _ y _
  filter_upwards [eventually_ge_atTop (2 * y.val.j + g y.val.j.toNat - y.val.i + 1).toNat,
    eventually_ge_atTop (y.val.i - 2 * y.val.j + 1).toNat] with n hn hm
  have := t_large n
  simp only [avoidGraph, mem_ofPred_eq, shift, add_zero]
  omega

private theorem row_thresholds {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ f : ℕ → ℕ, ∀ᶠ j : ℕ in atTop, ∀ i : ℕ, f j ≤ i → (⟨⟨i, j⟩⟩ : X) ∈ U := by
  obtain ⟨x, hx⟩ := hn
  let y (j : ℕ) : X := ⟨⟨x.val.i, j⟩⟩
  choose! f hf using fun j hj ↦ eventually_atTop.mp (ho x hx (y j) hj)
  refine ⟨fun j ↦ (x.val.i + f j).toNat, ?_⟩
  filter_upwards [eventually_ge_atTop (x.val.j + 2).toNat] with j hj
  intro i hi
  have hxy : x.val ≤ (y j).val := ⟨le_rfl, Or.inr (by simp only [y]; omega)⟩
  have he : (⟨⟨i, j⟩⟩ : X) = shift (y j) (i - x.val.i).toNat 0 := by
    simp only [shift, Int.ofNat_toNat, add_zero, X.ext_iff, GapGrid.X.ext_iff, and_true, y]
    omega
  rw [he]
  exact (hf j hxy _ (by omega)).1

theorem sparse_piWeight : dominatingNumber ≤ piWeight X := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight X
  choose f hf using fun b : B ↦ row_thresholds (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨V, hv, hs⟩ := hr _ (avoidGraph_open g)
    ⟨⟨⟨-1, 0⟩⟩, by simp [avoidGraph]⟩
  let b : B := ⟨V, hv⟩
  refine ⟨_, mem_range_self b, ?_⟩
  filter_upwards [hf b] with j hj
  by_contra hn
  have h := hs (hj (2 * j + g j) (by omega))
  simp only [avoidGraph, ne_eq, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, mem_ofPred_eq,
      Int.toNat_natCast, not_true_eq_false] at h

assert_standard_axioms sparse_character
assert_standard_axioms sparse_piWeight

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_007

-- Source: TopologyByExample.Cardinals.StandardCountCompactCode
section _Consolidated_008

/-!
# Coding compact sets in countable metric spaces

A code is a monotone family of compact sets indexed by sequences of
natural numbers. Countably many codes may be merged using finite
unions. Clipping each of a sequence of compact sets to a shrinking
ball about a centre and adjoining the centre gives a further code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace CompactCodes

open Metric Filter

/-- A monotone family of compact subsets. -/
structure Code (X : Type) [MetricSpace X] where
  /-- Evaluation at a sequence of naturals. -/
  value : (ℕ → ℕ) → Set X
  monotone : Monotone value
  compact : ∀ f, IsCompact (value f)

variable {X I : Type} [MetricSpace X]

theorem exists_combine [Countable I] (C : I → Code X) :
    ∃ D : Code X, ∀ i f, ∃ g, (C i).value f ⊆ D.value g := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  let V (f : ℕ → ℕ) := ⋃ i ∈ e ⁻¹' Iic (f 0), (C i).value f
  refine ⟨⟨V, ?_, ?_⟩, ?_⟩
  · intro f g h
    exact iUnion₂_mono' fun i hi ↦ ⟨i, le_trans hi (h 0), (C i).monotone h⟩
  · intro f
    exact ((finite_Iic (f 0)).preimage he.injOn).isCompact_biUnion fun i _ ↦ (C i).compact f
  intro i f
  let g (n : ℕ) := max (f n) (e i)
  exact ⟨g, fun z h ↦ mem_iUnion₂.mpr
    ⟨i, le_max_right (f 0) (e i), (C i).monotone (show f ≤ g from fun n ↦ le_max_left _ _) h⟩⟩

/-- Merge countably many codes into one that covers all their values. -/
def combine [Countable I] (C : I → Code X) : Code X := (exists_combine C).choose

theorem subset_combine [Countable I] (C : I → Code X) (i : I) (f : ℕ → ℕ) :
    ∃ g, (C i).value f ⊆ (combine C).value g := (exists_combine C).choose_spec i f

/-- A sequence of positive radii shrinking to zero. -/
def radius (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

/-- Add the centre to the union of the clipped sets. -/
def assemble (x : X) (K : ℕ → Set X) :=
  insert x (⋃ n, K n ∩ closedBall x (radius n))

theorem assemble_mono (x : X) {K L : ℕ → Set X} (h : ∀ n, K n ⊆ L n) :
    assemble x K ⊆ assemble x L :=
  insert_subset_insert (iUnion_mono fun n ↦ inter_subset_inter_left _ (h n))

theorem compact_assemble (x : X) {K : ℕ → Set X} (h : ∀ n, IsCompact (K n)) :
    IsCompact (assemble x K) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  obtain ⟨ε, hp, he⟩ := Metric.isOpen_iff.mp (ho i) x hi
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hp)
  have hk := (finite_Iio N).isCompact_biUnion fun n _ ↦ (h n).inter_right
    (isClosed_closedBall (x := x) (ε := radius n))
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho (by
    intro y hy
    obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp hy
    exact hc (Or.inr (mem_iUnion.mpr ⟨n, hn⟩)))
  refine ⟨insert i s, ?_⟩
  rintro y (rfl | hy)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases lt_or_ge n N with hl | hl
  · obtain ⟨j, hj, hU⟩ := mem_iUnion₂.mp (hs (mem_iUnion₂.mpr ⟨n, hl, hn⟩))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hU⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _,
    he (mem_ball.mpr ((mem_closedBall.mp hn.2).trans_lt (hN n hl)))⟩

/-- Use the rows of a two-dimensional array to choose compact sets independently. -/
def centres (C : Code X) (x : X) : Code X where
  value f := assemble x (fun n ↦ C.value (fun j ↦ f (Nat.pair n j)))
  monotone _ _ h := assemble_mono x fun _ ↦ C.monotone fun _ ↦ h _
  compact _ := compact_assemble x fun _ ↦ C.compact _

theorem subset_centres (C : Code X) (x : X) (f : ℕ → ℕ → ℕ) :
    ∃ g, assemble x (fun n ↦ C.value (f n)) ⊆ (centres C x).value g := by
  refine ⟨fun i ↦ f i.unpair.1 i.unpair.2, ?_⟩
  simp only [centres, Nat.unpair_pair, Std.le_refl]

end CompactCodes

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_008

-- Source: TopologyByExample.Cardinals.StandardCountCompactStages
section _Consolidated_009

/-!
# Compact sets obtained at countable stages

At each countable ordinal we merge all earlier codes, then allow one
further shrinking union about any point. Sets contained in some output
are closed under finite unions and shrinking unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace CompactCodes

variable {X : Type} [MetricSpace X] [Countable X]

/-- Include all centres and retain previously available outputs. -/
def extendCode (C : Code X) : Code X :=
  combine (fun o : Option X ↦ o.elim C (centres C))

private theorem subset_extend (C : Code X) (f : ℕ → ℕ) :
    ∃ g, C.value f ⊆ (extendCode C).value g :=
  subset_combine (fun o : Option X ↦ o.elim C (centres C)) none f

private theorem centres_extend (C : Code X) (x : X) (f : ℕ → ℕ) :
    ∃ g, (centres C x).value f ⊆ (extendCode C).value g :=
  subset_combine (fun o : Option X ↦ o.elim C (centres C)) (some x) f

/-- Combine an initial segment of codes at a countable stage. -/
def joinEarlier (a : OmegaOne) (D : Iio a → Code X) : Code X :=
  let _ : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  combine D

/-- Codes indexed by countable ordinals. -/
def stage : OmegaOne → Code X :=
  (wellFounded_lt (α := OmegaOne)).fix fun a rec ↦
    extendCode (joinEarlier a (fun i ↦ rec i.val i.property))

private def earlier (a : OmegaOne) : Code X := joinEarlier a (fun i ↦ stage i.val)

private theorem stage_eq (a : OmegaOne) :
    stage (X := X) a = extendCode (earlier a) := by
  unfold stage
  rw [WellFounded.fix_eq]
  rfl

private theorem subset_earlier {a b : OmegaOne} (h : a < b) (f : ℕ → ℕ) :
    ∃ g, (stage (X := X) a).value f ⊆ (earlier b).value g := by
  let _ : Countable (Iio b) := (OmegaOne.countable_Iio b).to_subtype
  exact subset_combine (fun i : Iio b ↦ stage (X := X) i.val) ⟨a, h⟩ f

/-- A set covered by an output at some countable ordinal. -/
def Good (K : Set X) := ∃ a f, K ⊆ (stage a).value f

theorem Good.mono {K L : Set X} (h : Good K) (hs : L ⊆ K) : Good L := by
  obtain ⟨a, f, hf⟩ := h
  exact ⟨a, f, hs.trans hf⟩

theorem Good.union {K L : Set X} (h : Good K) (h' : Good L) : Good (K ∪ L) := by
  obtain ⟨a, f, hf⟩ := h
  obtain ⟨b, g, hg⟩ := h'
  obtain ⟨c, hc⟩ := exists_gt (max a b)
  obtain ⟨u, hu⟩ := subset_earlier (X := X) ((le_max_left _ _).trans_lt hc) f
  obtain ⟨v, hv⟩ := subset_earlier (X := X) ((le_max_right _ _).trans_lt hc) g
  obtain ⟨w, hw⟩ := subset_extend (earlier (X := X) c) (u ⊔ v)
  refine ⟨c, w, ?_⟩
  rw [stage_eq]
  exact (union_subset (hf.trans (hu.trans ((earlier c).monotone le_sup_left)))
    (hg.trans (hv.trans ((earlier c).monotone le_sup_right)))).trans hw

theorem good_finite_union {I : Type} (s : Finset I) {K : I → Set X} (h : ∀ i, Good (K i)) :
    Good (⋃ i ∈ s, K i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
    exact ⟨⊥, fun _ ↦ 0, empty_subset _⟩
  | @insert i s _ ih =>
    rw [Finset.set_biUnion_insert]
    exact (h i).union ih

theorem good_assemble (x : X) {K : ℕ → Set X} (h : ∀ n, Good (K n)) :
    Good (assemble x K) := by
  choose a f hf using h
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨c, hc⟩ := exists_gt b
  choose u hu using fun n ↦ subset_earlier (X := X)
    ((hb (mem_range_self n)).trans_lt hc) (f n)
  obtain ⟨v, hv⟩ := subset_centres (earlier c) x u
  obtain ⟨w, hw⟩ := centres_extend (earlier c) x v
  refine ⟨c, w, ?_⟩
  rw [stage_eq]
  exact (assemble_mono x fun n ↦ (hf n).trans (hu n)).trans (hv.trans hw)

end CompactCodes

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_009

-- Source: TopologyByExample.Cardinals.StandardCountCompactCofinal
section _Consolidated_010

/-!
# Compact cofinality of countable metric spaces

A compact set is covered by some code. Otherwise the set of points
where no relative neighbourhood is so covered has an isolated point,
by scatteredness. A small compact neighbourhood of that point splits
into shrinking pieces that are each covered, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Metric CardinalCharacteristics Filter

namespace CompactCodes

variable {X : Type} [MetricSpace X] [Countable X]

private theorem good_local {K T : Set X} (ht : IsCompact T) (hs : T ⊆ K)
    (h : ∀ x ∈ T, ∃ V ∈ 𝓝[K] x, Good V) : Good T := by
  choose V hv hg using h
  obtain ⟨s, hc⟩ := ht.elim_nhdsWithin_subcover' V
    (fun x hx ↦ nhdsWithin_mono x hs (hv x hx))
  exact (good_finite_union s (K := fun t : T ↦ V _ t.property)
    fun t ↦ hg _ t.property).mono hc

private theorem good_centre (x : X) {T : Set X} (hs : T ⊆ closedBall x (radius 0))
    (h : ∀ n, Good (T \ ball x (radius (n + 1)))) : Good T := by
  refine (good_assemble x h).mono ?_
  intro y hy
  by_contra hn
  have he : y ≠ x := fun h ↦ hn (Or.inl h)
  have hp (n : ℕ) : y ∈ closedBall x (radius n) := by
    induction n with
    | zero => exact hs hy
    | succ n ih =>
      have hb : y ∈ ball x (radius (n + 1)) := by
        by_contra hb
        exact hn (Or.inr (mem_iUnion.mpr ⟨n, ⟨hy, hb⟩, ih⟩))
      exact ball_subset_closedBall hb
  obtain ⟨n, hlt⟩ := exists_nat_one_div_lt (dist_pos.mpr he)
  exact hlt.not_ge (mem_closedBall.mp (hp n))

theorem good_compact {K : Set X} (hk : IsCompact K) : Good K := by
  let Bad := {x : K | ¬ ∃ V ∈ 𝓝[K] x.val, Good V}
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hsc : ScatteredSpace K := CompactHausdorff.compact_t2_countable_scattered
  apply good_local hk (Subset.refl K)
  intro z hz
  by_contra hn
  obtain ⟨x, hx, U, hu, hiso⟩ := scatteredSpace_iff_exists_isolated.mp hsc Bad ⟨⟨z, hz⟩, hn⟩
  obtain ⟨V, hv, ho, hxv⟩ := _root_.mem_nhds_iff.mp hu
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  have hnh : W ∩ closedBall x.val (radius 0) ∈ 𝓝 x.val :=
    inter_mem (hw.mem_nhds hxv) (closedBall_mem_nhds _ (radius_pos 0))
  obtain ⟨S, hs, hclosed, hsub⟩ := exists_mem_nhds_isClosed_subset hnh
  refine hx ⟨K ∩ S, inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds hs),
    good_centre x.val (fun _ hy ↦ (hsub hy.2).2) ?_⟩
  intro n
  refine good_local (T := (K ∩ S) \ ball x.val (radius (n + 1)))
    ((hk.inter_right hclosed).inter_right isOpen_ball.isClosed_compl)
    (sdiff_subset.trans inter_subset_left) ?_
  rintro y ⟨⟨hy, hys⟩, hm⟩
  by_contra hbad
  have he : (⟨y, hy⟩ : K) = x := hiso ⟨hv (hsub hys).1, hbad⟩
  have hyx : y = x.val := congrArg Subtype.val he
  exact hm (mem_ball.mpr (by simpa only [hyx, dist_self] using radius_pos (n + 1)))

end CompactCodes

open CompactCodes

/-- The cofinality of compact subsets of a countable metric space, by inclusion,
is at most the dominating number. -/
theorem cof_compacts_le_dominating (X : Type) [MetricSpace X] [Countable X] :
    Order.cof {K : Set X // IsCompact K} ≤ dominatingNumber := by
  obtain ⟨F, hf, hd⟩ := pointwise_cofinal ℕ
  let e (p : OmegaOne × F) : {K : Set X // IsCompact K} :=
    ⟨(stage p.1).value p.2.val, (stage p.1).compact _⟩
  refine le_trans (b := #(range e)) (Order.cof_le ?_) (mk_range_le.trans ?_)
  · intro K
    obtain ⟨a, g, hg⟩ := good_compact K.property
    obtain ⟨f, hm, h⟩ := hd g
    exact ⟨_, mem_range_self (a, ⟨f, hm⟩), hg.trans ((stage a).monotone h)⟩
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  have hs := aleph_one_le_iff.mpr (aleph0_lt_boundingNumber.trans_le
    boundingNumber_le_dominatingNumber)
  rw [mk_prod, lift_id, lift_id, mk_omegaOne]
  exact (mul_le_mul' hs hf).trans_eq (mul_eq_self hk)

assert_standard_axioms cof_compacts_le_dominating

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_010

-- Source: TopologyByExample.Cardinals.StandardCountRationals
section _Consolidated_011

/-!
# Character of the one-point compactification of the rationals

At infinity local bases correspond to cofinal families of compact
subsets. For the lower bound choose rational sequences approaching
irrational points near zero. Any compact subset misses each sequence
eventually, but can be required to contain one given term of each.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter CompactCodes

/-- The original character and compact cofinality together determine character
after adjoining a point at infinity to a Hausdorff space. -/
theorem character_onePoint_eq_max_cof (X : Type) [TopologicalSpace X] [T2Space X] :
    character (OnePoint X) = max (character X) (Order.cof {s : Set X // IsCompact s}) := by
  let κ := max (character X) (Order.cof {s : Set X // IsCompact s})
  have hk : ℵ₀ ≤ κ := (aleph0_le_character _).trans (le_max_left _ _)
  refine le_antisymm ((character_le_iff hk).mpr ?_) (max_le (character_le_onePoint _) ?_)
  · intro x
    cases x with
    | coe y =>
      obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp (le_max_left _ _) y
      refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
      · rintro _ ⟨b, hB, rfl⟩
        exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
      intro U hu hx
      obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
      exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
    | infty =>
      obtain ⟨F, hf, hc⟩ := Order.exists_cof_eq {s : Set X // IsCompact s}
      let V (s : {s : Set X // IsCompact s}) := (OnePoint.some '' s.val)ᶜ
      refine ⟨V '' F, ?_, ?_, mk_image_le.trans (hc.trans_le (le_max_right _ _))⟩
      · rintro _ ⟨s, -, rfl⟩
        exact ⟨OnePoint.isOpen_compl_image_coe.mpr ⟨s.property.isClosed, s.property⟩,
          OnePoint.infty_notMem_image_coe⟩
      intro U hu hx
      obtain ⟨s, hs, h⟩ := hf ⟨(OnePoint.some ⁻¹' U)ᶜ, ((OnePoint.isOpen_iff_of_mem hx).mp hu).2⟩
      refine ⟨_, mem_image_of_mem _ hs, fun z hz ↦ ?_⟩
      cases z with
      | infty => exact hx
      | coe y => exact by_contra fun hn ↦ hz (mem_image_of_mem _ (h hn))
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (aleph0_le_character (OnePoint X))).mp
    le_rfl OnePoint.infty
  let f (b : B) : {s : Set X // IsCompact s} :=
    ⟨(OnePoint.some ⁻¹' b.val)ᶜ, (OnePoint.isOpen_iff_of_mem
      (ho _ b.property).2 |>.mp (ho _ b.property).1).2⟩
  refine le_trans (b := #(range f)) (Order.cof_le ?_) (mk_range_le.trans hb)
  intro s
  obtain ⟨b, hB, hs⟩ := hr _ (OnePoint.isOpen_compl_image_coe.mpr
    ⟨s.property.isClosed, s.property⟩) OnePoint.infty_notMem_image_coe
  exact ⟨_, mem_range_self ⟨b, hB⟩, fun y hy hu ↦ hs hu (mem_image_of_mem _ hy)⟩

private theorem rational_array :
    ∃ q : ℕ → ℕ → ℚ, (∀ g : ℕ → ℕ, Tendsto (fun n ↦ q n (g n)) atTop (𝓝 0)) ∧
      ∀ K : Set ℚ, IsCompact K → ∀ n, ∀ᶠ j in atTop, q n j ∉ K := by
  choose z hi hz hu using fun n ↦ exists_irrational_btwn (radius_pos n)
  choose q hlo hhi using fun n j ↦ exists_rat_btwn
    (max_lt (hz n) (sub_lt_self (z n) (radius_pos j)))
  have hr : Tendsto radius atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  refine ⟨q, ?_, ?_⟩
  · intro g
    rw [Rat.isEmbedding_coe_real.tendsto_nhds_iff, Rat.cast_zero]
    exact squeeze_zero (fun n ↦ (le_max_left _ _).trans (hlo n (g n)).le)
      (fun n ↦ (hhi n (g n)).le.trans (hu n).le) hr
  intro K hk n
  have ht : Tendsto (fun j ↦ (q n j : ℝ)) atTop (𝓝 (z n)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le
      (show Tendsto (fun j ↦ z n - radius j) atTop (𝓝 (z n)) by
        simpa only [sub_zero] using tendsto_const_nhds (x := z n) |>.sub hr)
      tendsto_const_nhds (fun j ↦ (le_max_right _ _).trans (hlo n j).le)
        (fun j ↦ (hhi n j).le)
  have hn : z n ∉ ((↑) : ℚ → ℝ) '' K := fun h ↦ hi n (image_subset_range _ _ h)
  have hc := (hk.image Rat.continuous_coe_real).isClosed.isOpen_compl.mem_nhds hn
  exact (ht.eventually hc).mono fun j h hq ↦ h (mem_image_of_mem _ hq)

theorem cof_compacts_rationals :
    Order.cof {K : Set ℚ // IsCompact K} = dominatingNumber := by
  refine le_antisymm (cof_compacts_le_dominating _) (Order.le_cof_iff.mpr ?_)
  intro F hF
  obtain ⟨q, hq, he⟩ := rational_array
  choose f hf using fun a : F ↦ fun n ↦ eventually_atTop.mp (he a.val.val a.val.property n)
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) mk_range_le
  intro g
  obtain ⟨K, hK, hs⟩ := hF ⟨_, (hq g).isCompact_insert_range⟩
  let a : F := ⟨K, hK⟩
  exact ⟨_, mem_range_self a, Eventually.of_forall fun n ↦ le_of_not_ge fun hn ↦
    hf a n _ hn (hs (Or.inr (mem_range_self n)))⟩

theorem opc_rationals_character : character (OnePoint ℚ) = dominatingNumber := by
  rw [character_onePoint_eq_max_cof, cof_compacts_rationals,
    character_eq_aleph0_iff.mpr inferInstance]
  exact max_eq_right (aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber)

theorem opc_rationals_square_character :
    character (OnePoint ℚ × OnePoint ℚ) = dominatingNumber := by
  rw [character_prod, opc_rationals_character, max_self]

assert_standard_axioms cof_compacts_rationals
assert_standard_axioms opc_rationals_square_character

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_011

-- Source: TopologyByExample.Cardinals.StandardForkPower
section _Consolidated_012

/-!
# Cardinal invariants of the fork power

Although the fork power has uncountable cellularity and π-character, it is
Lindelöf. Iteratively closing a countable set of coordinates under the
restrictions used by a chosen family of cylinders gives a countable cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Fork

open ForkPower

private def support (x : ForkPower) := {i | x.val i ≠ some false}

private def graph (x : ForkPower) : Set (OmegaOne × Option Bool) :=
  (fun i ↦ (i, x.val i)) '' support x

private theorem graph_finite (x : ForkPower) : (graph x).Finite :=
  x.finite_support.image _

private theorem graph_injective : Function.Injective graph := by
  have h {x y : ForkPower} (he : graph x = graph y) (i : OmegaOne)
      (hi : x.val i ≠ some false) : x.val i = y.val i := by
    have hm : (i, x.val i) ∈ graph y := he ▸ mem_image_of_mem _ hi
    obtain ⟨j, _, hj⟩ := hm
    obtain rfl := congrArg Prod.fst hj
    exact (congrArg Prod.snd hj).symm
  intro x y he
  apply ForkPower.ext
  funext i
  by_cases hx : x.val i = some false
  · by_cases hy : y.val i = some false
    · exact hx.trans hy.symm
    exact (h he.symm i hy).symm
  exact h he i hx

theorem size : #ForkPower ≤ ℵ₁ := by
  let f (x : ForkPower) := (graph_finite x).toFinset
  have hi : Function.Injective f := by
    intro x y he
    apply graph_injective
    simpa [f] using congrArg
      (fun s : Finset (OmegaOne × Option Bool) ↦ (s : Set (OmegaOne × Option Bool))) he
  apply (mk_le_of_injective hi).trans
  rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_omegaOne]
  exact (mul_le_mul' le_rfl (mk_le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
    (mul_eq_self aleph0_lt_aleph_one.le)

theorem character_bound : character ForkPower ≤ ℵ₁ := by
  rw [character_le_iff aleph0_lt_aleph_one.le]
  intro x
  let b (i : OmegaOne) := cylinder x (Iic i)
  refine ⟨range b, ?_, ?_, mk_range_le.trans_eq mk_omegaOne⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨isOpen_cylinder _ (OmegaOne.countable_Iic _), fun _ _ _ ↦ rfl⟩
  intro U hu hx
  obtain ⟨D, hd, hs⟩ := ForkPower.isOpen_iff.mp hu x hx
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable hd
  exact ⟨_, mem_range_self i, fun _ h ↦ hs fun j hj ↦ h j (hi hj)⟩

theorem weight_bound : weight ForkPower ≤ ℵ₁ :=
  (weight_le_max_card_character _).trans
    (max_le ((card_le_iff aleph0_lt_aleph_one.le).mpr size) character_bound)

private def overwrite (x : ForkPower) (i : OmegaOne) : ForkPower where
  val j := if j = i then some true else x.val j
  finite_support := by
    refine (x.finite_support.insert i).subset fun j h ↦ ?_
    by_cases he : j = i
    · exact Or.inl he
    exact Or.inr (show x.val j ≠ some false by simpa [he] using h)

theorem size_eq : #ForkPower = ℵ₁ := by
  apply le_antisymm size
  rw [← mk_omegaOne]
  apply mk_le_of_injective (f := overwrite origin)
  intro i j h
  by_contra he
  have hn := congrArg (fun x : ForkPower ↦ x.val i) h
  simp only [overwrite, origin, ↓reduceIte, he, Option.some.injEq, Bool.true_eq_false] at hn

theorem piCharacter_lower : ℵ₁ ≤ piCharacter ForkPower := by
  rw [aleph_one_le_iff, lt_iff_not_ge]
  intro hn
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp hn origin
  let _ : Countable B := (le_aleph0_iff_set_countable.mp hb).to_subtype
  choose x hx using fun b : B ↦ (ho _ b.property).2
  choose D hd hs using fun b : B ↦ ForkPower.isOpen_iff.mp (ho _ b.property).1 _ (hx b)
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion hd)
  obtain ⟨i, hi⟩ := exists_gt a
  obtain ⟨U, hu, hU⟩ := hr _ (isOpen_cylinder origin (countable_singleton i)) (fun _ _ _ ↦ rfl)
  let b : B := ⟨U, hu⟩
  have hm : overwrite (x b) i ∈ U := by
    apply hs b
    intro j hj _
    have hji : j ≠ i := ((ha (mem_iUnion.mpr ⟨b, hj⟩)).trans_lt hi).ne
    simp only [overwrite, hji, ↓reduceIte]
  have h := hU hm i (mem_singleton _) (by simp [origin])
  simp only [overwrite, ↓reduceIte, origin, Option.some.injEq, Bool.true_eq_false] at h

private def based (C : Set OmegaOne) := {x | support x ⊆ C}

private theorem countable_based {C : Set OmegaOne} (hc : C.Countable) :
    (based C).Countable := by
  have hf := countable_ofPred_finite_subset (hc.prod (countable_univ (α := Option Bool)))
  apply (hf.preimage graph_injective).mono
  intro x hx
  refine ⟨graph_finite x, ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  exact ⟨hx hi, mem_univ _⟩

private theorem stable (D : ForkPower → Set OmegaOne) (hd : ∀ x, (D x).Countable) :
    ∃ C : Set OmegaOne, C.Countable ∧ ∀ x ∈ based C, D x ⊆ C := by
  let E : ℕ → Set OmegaOne := Nat.rec ∅ fun _ S ↦ S ∪ ⋃ x ∈ based S, D x
  have hE (n : ℕ) : (E n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((countable_based ih).biUnion fun x _ ↦ hd x)
  have hm : Monotone E := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨⋃ n, E n, countable_iUnion hE, ?_⟩
  intro x hx
  let _ : Finite (support x) := x.finite_support.to_subtype
  choose m hm' using fun i : support x ↦ mem_iUnion.mp (hx i.property)
  obtain ⟨n, hn⟩ := (finite_range m).bddAbove
  have hb : x ∈ based (E n) := fun i hi ↦
    hm (hn (mem_range_self (⟨i, hi⟩ : support x))) (hm' ⟨i, hi⟩)
  exact fun i hi ↦ mem_iUnion.mpr ⟨n + 1, Or.inr (mem_iUnion₂.mpr ⟨x, hb, hi⟩)⟩

theorem lindelof : lindelofDegree ForkPower ≤ ℵ₀ := by
  classical
  rw [lindelofDegree_le_iff le_rfl]
  intro U ho hc
  choose V hv hu using fun x : ForkPower ↦ mem_sUnion.mp (hc.symm ▸ mem_univ x)
  choose D hd hs using fun x ↦ ForkPower.isOpen_iff.mp (ho _ (hv x)) _ (hu x)
  obtain ⟨C, hC, h⟩ := stable D hd
  refine ⟨V '' based C, image_subset_iff.mpr (fun x _ ↦ hv x),
    le_aleph0_iff_set_countable.mpr ((countable_based hC).image _), eq_univ_of_forall ?_⟩
  intro y
  let x : ForkPower :=
    ⟨fun i ↦ if i ∈ C then y.val i else some false, y.finite_support.subset fun i hi ↦
      fun he ↦ hi (by change y.val i = some false at he; simp only [he, ite_self])⟩
  have hx : x ∈ based C := by
    intro i hi
    by_contra hn
    exact hi (by simp only [hn, ↓reduceIte, x])
  refine mem_sUnion.mpr ⟨V x, mem_image_of_mem _ hx, hs x ?_⟩
  intro i hi _
  simp only [h _ hx hi, ↓reduceIte, x]

assert_standard_axioms lindelof
assert_standard_axioms piCharacter_lower

end Fork

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_012

-- Source: TopologyByExample.Cardinals.StandardLongLex
section _Consolidated_013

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
end _Consolidated_013

-- Source: TopologyByExample.Cardinals.StandardNovakExtent
section _Consolidated_014

/-!
# Extent and the cofinite extension

The original space embeds as a closed subspace of its cofinite extension.
Conversely the extension is a continuous image of the product of the space
with a compact T₁ factor. This gives equality of extent, including for
corresponding powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- One lift of each point of a closed discrete set is closed discrete in a T₁ domain. -/
theorem extent_le_of_surjective [T1Space X] {f : X → Y}
    (hf : Continuous f) (hs : Function.Surjective f) : extent Y ≤ extent X := by
  choose g hg using hs
  have hi : Function.Injective g := Function.RightInverse.injective hg
  rw [extent_le_iff (aleph0_le_extent X)]
  intro D hc hd
  have h (E : Set Y) (he : E ⊆ D) : IsClosed (g '' E) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    have hE := isClosed_of_subset_discrete_closed he hd hc
    by_cases hm : f x ∈ E
    · have hF := isClosed_of_subset_discrete_closed
        ((sdiff_subset (s := E) (t := {f x})).trans he) hd hc
      refine ⟨(f ⁻¹' (E \ {f x})ᶜ) ∩ {g (f x)}ᶜ, ?_,
        (hF.isOpen_compl.preimage hf).inter isClosed_singleton.isOpen_compl,
        fun h ↦ h.2 rfl, fun heq ↦ hx ⟨_, hm, heq.symm⟩⟩
      rintro _ ⟨hu, hn⟩ ⟨y, hy, rfl⟩
      have heq : y = f x := by_contra fun h ↦ hu (by
        rw [hg]
        exact ⟨hy, h⟩)
      exact hn (congrArg g heq)
    refine ⟨f ⁻¹' Eᶜ, ?_, hE.isOpen_compl.preimage hf, hm⟩
    rintro _ hu ⟨y, hy, rfl⟩
    exact hu (by rwa [hg])
  rw [← mk_image_eq (s := D) hi]
  refine mk_le_extent (h D (Subset.refl _)) (isDiscrete_iff_forall_mem_exists_isClosed.mpr ?_)
  intro E he
  have him := image_preimage_eq_of_subset (he.trans (image_subset_range g D))
  refine ⟨E, ?_, inter_eq_left.mpr he⟩
  rw [← him]
  apply h
  rintro y hy
  obtain ⟨z, hz, hz'⟩ := he hy
  exact hi hz' ▸ hz

/-- Projection of a closed discrete set along a compact factor is closed discrete
with finite fibres. -/
theorem extent_prod_compact_le [CompactSpace Y] : extent (X × Y) ≤ extent X := by
  rw [extent_le_iff (aleph0_le_extent X)]
  intro D hc hd
  let E := Prod.fst '' D
  have hE : IsClosed E := isClosedMap_fst_of_compactSpace _ hc
  have he : IsDiscrete E := by
    rw [isDiscrete_iff_forall_mem_exists_isClosed]
    intro A ha
    have hA : IsClosed A := by
      have eq : Prod.fst '' (D ∩ Prod.fst ⁻¹' A) = A := by
        rw [image_inter_preimage, inter_eq_right.mpr ha]
      rw [← eq]
      exact isClosedMap_fst_of_compactSpace _
        (isClosed_of_subset_discrete_closed inter_subset_left hd hc)
    exact ⟨A, hA, inter_eq_left.mpr ha⟩
  let F (e : E) := D ∩ Prod.fst ⁻¹' {e.val}
  have hF (e : E) : (F e).Finite := by
    have hk : IsCompact ((Prod.fst : X × Y → X) ⁻¹' {e.val}) := by
      rw [← prod_univ]
      exact isCompact_singleton.prod isCompact_univ
    exact (hk.inter_left hc).finite (hd.mono inter_subset_left)
  have hs : D ⊆ ⋃ e, F e :=
    fun z hz ↦ mem_iUnion.mpr ⟨⟨_, mem_image_of_mem _ hz⟩, hz, rfl⟩
  have hk := aleph0_le_extent X
  exact (mk_le_mk_of_subset hs).trans ((mk_iUnion_le F).trans
    ((mul_le_mul' (mk_le_extent hE he) (ciSup_le' fun e ↦
      (le_aleph0_iff_set_countable.mpr (hF e).countable).trans hk)).trans_eq (mul_eq_self hk)))

open Spaces.NovakCofiniteExtension

/-- The cofinite extension contains a closed copy of the base. -/
theorem cofiniteExtension_embedding : IsClosedEmbedding (base (X := X)) :=
  closedEmbedding_base

private abbrev K := A ⊕ Unit

private theorem t1K : T1Space K := by
  constructor
  rintro (a|u)
  · rw [← image_singleton]
    exact isClosedMap_inl _ isClosed_singleton
  · rw [← image_singleton]
    exact isClosedMap_inr _ isClosed_singleton

private def extend (z : X × K) : Extension X :=
  Sum.elim extra (fun _ ↦ base z.1) z.2

private theorem extend_continuous : Continuous (extend (X := X)) := by
  have hc := continuous_extra (X := X)
  have he : extend (X := X) = Sum.elim (fun y : X × A ↦ extra y.2)
      (fun y : X × Unit ↦ base y.1) ∘ Homeomorph.prodSumDistrib := by
    funext z
    rcases z with ⟨x, _|_⟩ <;> rfl
  rw [he]
  exact ((hc.comp continuous_snd).sumElim
    (cofiniteExtension_embedding.continuous.comp continuous_fst)).comp
      Homeomorph.prodSumDistrib.continuous

omit [TopologicalSpace X] in
private theorem extend_surjective [Nonempty X] : Function.Surjective (extend (X := X)) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  rintro (y|a)
  · exact ⟨(y, .inr ()), rfl⟩
  · exact ⟨(x, .inl a), rfl⟩

theorem cofiniteExtension_extent_square [Nonempty X] [T1Space X] :
    extent (Extension X × Extension X) = extent (X × X) := by
  refine le_antisymm ?_ (extent_le_of_isClosedEmbedding
    (cofiniteExtension_embedding.prodMap cofiniteExtension_embedding))
  let f := fun z : (X × X) × (K × K) ↦ (extend (z.1.1, z.2.1), extend (z.1.2, z.2.2))
  have hc : Continuous f := (extend_continuous.comp
    (continuous_fst.fst.prodMk continuous_snd.fst)).prodMk
      (extend_continuous.comp (continuous_fst.snd.prodMk continuous_snd.snd))
  have := t1K
  refine (extent_le_of_surjective hc ?_).trans extent_prod_compact_le
  rintro ⟨x, y⟩
  obtain ⟨⟨a, b⟩, ha⟩ := extend_surjective x
  obtain ⟨⟨c, d⟩, hc⟩ := extend_surjective y
  exact ⟨((a, c), (b, d)), Prod.ext ha hc⟩

theorem cofiniteExtension_extent_power [Nonempty X] [T1Space X] (I : Type) :
    extent (I → Extension X) = extent (I → X) := by
  refine le_antisymm ?_ (extent_le_of_isClosedEmbedding
    (IsClosedEmbedding.piMap fun _ : I ↦ cofiniteExtension_embedding))
  let f := fun z : (I → X) × (I → K) ↦ fun i ↦ extend (z.1 i, z.2 i)
  have hc : Continuous f := continuous_pi fun i ↦ extend_continuous.comp
    (((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd))
  have := t1K
  refine (extent_le_of_surjective hc ?_).trans extent_prod_compact_le
  intro x
  choose y hy using fun i ↦ extend_surjective (x i)
  exact ⟨(fun i ↦ (y i).1, fun i ↦ (y i).2), funext hy⟩

assert_standard_axioms cofiniteExtension_extent_power
assert_standard_axioms cofiniteExtension_extent_square

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_014

-- Source: TopologyByExample.Cardinals.StandardNovakCofinite
section _Consolidated_015

/-!
# Novák's space with a cofinite extension

The old copy is closed and the cofinite points influence every nonempty
open set. To form a base, choose an old basic open or the empty set and
a finite list of cofinite points to omit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

/-- Extend each open set by the complement of the closed subspace. -/
theorem lindelofDegree_le_closedEmbedding {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsClosedEmbedding f) :
    lindelofDegree X ≤ lindelofDegree Y := by
  rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree Y)]
  intro B ho hb
  by_cases hn : B.Nonempty
  · let V := fun b : B ↦ (f '' b.valᶜ)ᶜ
    have hopen (b : B) : IsOpen (V b) :=
      (hf.isClosedMap _ (ho _ b.property).isClosed_compl).isOpen_compl
    have hcov : (⋃ b, V b) = Set.univ := by
      refine eq_univ_iff_forall.mpr fun y ↦ ?_
      by_cases hy : y ∈ range f
      · obtain ⟨x, rfl⟩ := hy
        obtain ⟨b, hB, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ B by rw [hb]; trivial)
        refine mem_iUnion.mpr ⟨⟨b, hB⟩, ?_⟩
        rintro ⟨z, hz, he⟩
        exact hz (hf.injective he ▸ hx)
      obtain ⟨b, hB⟩ := hn
      exact mem_iUnion.mpr ⟨⟨b, hB⟩, fun he ↦ hy (image_subset_range _ _ he)⟩
    obtain ⟨s, hs, hc⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hopen hcov
    rw [lift_id, lift_id] at hs
    refine ⟨Subtype.val '' s, ?_, mk_image_le.trans hs, eq_univ_iff_forall.mpr fun x ↦ ?_⟩
    · rintro _ ⟨b, _, rfl⟩
      exact b.property
    obtain ⟨b, hB, hx⟩ := mem_iUnion₂.mp
      (show f x ∈ ⋃ b ∈ s, V b by rw [hc]; trivial)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hB,
      by_contra fun he ↦ hx (mem_image_of_mem _ he)⟩
  exact ⟨B, Subset.refl _, (le_aleph0_iff_set_countable.mpr
    (not_nonempty_iff_eq_empty.mp hn ▸ countable_empty)).trans (aleph0_le_lindelofDegree Y), hb⟩

open Spaces.NovakCofiniteExtension

private theorem mk_A : #A = 𝔠 := (mk_congr CofiniteTopology.of.symm).trans mk_real

theorem novakCofinite_size : #Space = 2 ^ 𝔠 := by
  change #(NovakSpace.Carrier ⊕ A) = _
  rw [mk_sum, lift_id, lift_id, NovakSpace.cardinal_carrier, NovakAccumulation.κ, mk_A]
  exact add_eq_left (aleph0_le_continuum.trans (cantor _).le) (cantor _).le

theorem novakCofinite_spread : 𝔠 ≤ spread Space :=
  novak_spread.trans (spread_le_of_isEmbedding cofiniteExtension_embedding.isEmbedding)

theorem novakCofinite_tightness : 𝔠 ≤ tightness Space :=
  novak_tightness.trans (tightness_le_of_isEmbedding cofiniteExtension_embedding.isEmbedding)

theorem novakCofinite_lindelofDegree : 𝔠 ≤ lindelofDegree Space :=
  novak_lindelofDegree.trans (lindelofDegree_le_closedEmbedding cofiniteExtension_embedding)

theorem novakCofinite_pseudocharacter : 𝔠 ≤ pseudocharacter Space :=
  novak_pseudocharacter.trans (pseudocharacter_le_of_injective
    cofiniteExtension_embedding.continuous cofiniteExtension_embedding.injective)

theorem novakCofinite_piCharacter : 𝔠 ≤ piCharacter Space := by
  let x : Space := base (novakNat 0)
  have hk := aleph0_le_piCharacter Space
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff hk).mp le_rfl x
  let F := fun b : B ↦ (extra ⁻¹' b.val)ᶜ
  have hf (b : B) : (F b).Finite := (ho _ b.property).1.2 (ho _ b.property).2
  have hs : (Set.univ : Set A) ⊆ ⋃ b, F b := by
    intro a _
    have hx : x ∈ ({extra a} : Set Space)ᶜ := by
      intro h
      cases (show (Sum.inl (novakNat 0) : NovakSpace.Carrier ⊕ A) = Sum.inr a from h)
    obtain ⟨b, hB, hs⟩ := hr _ isClosed_singleton.isOpen_compl hx
    exact mem_iUnion.mpr ⟨⟨b, hB⟩, fun h ↦ hs h rfl⟩
  rw [← mk_A, ← mk_univ]
  exact (mk_le_mk_of_subset hs).trans ((mk_iUnion_le F).trans
    ((mul_le_mul' hb (ciSup_le' fun b ↦
      (le_aleph0_iff_set_countable.mpr (hf b).countable).trans hk)).trans_eq (mul_eq_self hk)))

private abbrev Old := NovakSpace.Carrier

private def basic (U : Set Old) (F : Finset A) : Set Space :=
  base '' U ∪ extra '' (F : Set A)ᶜ

private theorem open_basic {U : Set Old} (ho : IsOpen U) (F : Finset A) :
    IsOpen (basic U F) := by
  constructor
  · change IsOpen ((Sum.inl : Old → Old ⊕ A) ⁻¹' (Sum.inl '' U ∪ Sum.inr '' (F : Set A)ᶜ))
    rwa [preimage_union, preimage_inl_image_inr, preimage_image_eq _ Sum.inl_injective, union_empty]
  intro _
  change ((Sum.inr : A → Old ⊕ A) ⁻¹' (Sum.inl '' U ∪ Sum.inr '' (F : Set A)ᶜ))ᶜ.Finite
  rw [preimage_union, preimage_inr_image_inl, preimage_image_eq _ Sum.inr_injective,
    empty_union, compl_compl]
  exact F.finite_toSet

theorem novakCofinite_weight : weight Space ≤ 𝔠 := by
  classical
  obtain ⟨B, hb, hcnt⟩ := (weight_le_iff aleph0_le_continuum).mp novak_weight
  let C := insert ∅ B
  have hC : #C ≤ 𝔠 := mk_insert_le.trans
    ((add_le_add hcnt (one_lt_aleph0.le.trans aleph0_le_continuum)).trans_eq
      (add_eq_self aleph0_le_continuum))
  let V := fun p : C × Finset A ↦ basic p.1.val p.2
  refine (weight_le_iff aleph0_le_continuum).mpr
    ⟨range V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    apply open_basic
    exact p.1.property.elim (fun h ↦ h.symm ▸ isOpen_empty) hb.isOpen
  · intro x U hx hu
    have hf := hu.2 ⟨x, hx⟩
    have he : (↑hf.toFinset : Set A)ᶜ = extra ⁻¹' U := by rw [hf.coe_toFinset, compl_compl]
    have hs (b : C) (h : b.val ⊆ base ⁻¹' U) : V (b, hf.toFinset) ⊆ U :=
      union_subset (image_subset_iff.mpr h) (image_subset_iff.mpr he.subset)
    rcases x with y|a
    · obtain ⟨b, hB, hy, ht⟩ := hb.exists_subset_of_mem_open
        (show y ∈ base ⁻¹' U from hx) hu.1
      let c : C := ⟨b, mem_insert_of_mem _ hB⟩
      exact ⟨_, mem_range_self (c, hf.toFinset), Or.inl (mem_image_of_mem _ hy), hs c ht⟩
    let c : C := ⟨∅, mem_insert _ _⟩
    exact ⟨_, mem_range_self (c, hf.toFinset),
      Or.inr (mem_image_of_mem extra (he.ge (show a ∈ extra ⁻¹' U from hx))), hs c (empty_subset _)⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hC ((mk_finset_le_max_aleph0 A).trans
    (max_le aleph0_le_continuum mk_A.le))).trans_eq (mul_eq_self aleph0_le_continuum)

assert_standard_axioms novakCofinite_weight
assert_standard_axioms novakCofinite_piCharacter
assert_standard_axioms novakCofinite_lindelofDegree

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_015

-- Source: TopologyByExample.Cardinals.StandardNovakPowers
section _Consolidated_016

/-!
# Squares and countable powers of the two Novák constructions

Projections transfer Lindelöf degree and π-character. Fixed slices or
constant functions witness the lower bounds for the subspace invariants.
In both cases the cofinite extension leaves the extent unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open NovakSpace Spaces.NovakCofiniteExtension CorePowerTransfers

/-- Push a local π-base through an open continuous surjection. -/
theorem piCharacter_le_openSurjection {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f) (hs : Function.Surjective f) :
    piCharacter Y ≤ piCharacter X := by
  have hk := aleph0_le_piCharacter X
  rw [piCharacter_le_iff hk]
  intro y
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨B, ⟨hb, hr⟩, hcnt⟩ := (piCharacter_le_iff hk).mp le_rfl x
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, mk_image_le.trans hcnt⟩
  · rintro _ ⟨b, h, rfl⟩
    exact ⟨ho _ (hb _ h).1, (hb _ h).2.image _⟩
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage hf) hx
  exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩

private theorem power_size {X : Type} (hx : #X = 2 ^ 𝔠) : #(ℕ → X) = 2 ^ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id, mk_nat, hx, ← power_mul, continuum_mul_aleph0]

private theorem square_size {X : Type} (hx : #X = 2 ^ 𝔠) : #(X × X) = 2 ^ 𝔠 := by
  rw [mk_prod, lift_id, hx]
  exact mul_eq_self (aleph0_le_continuum.trans (cantor _).le)

theorem novakSquare_tightness : 𝔠 ≤ tightness (Carrier × Carrier) :=
  novak_tightness.trans (tightness_le_of_isEmbedding (isEmbedding_prodMkLeft (novakNat 0)))

theorem novakSquare_spread : 𝔠 ≤ spread (Carrier × Carrier) :=
  novak_spread.trans (spread_le_of_isEmbedding (isEmbedding_prodMkLeft (novakNat 0)))

theorem novakSquare_pseudocharacter : 𝔠 ≤ pseudocharacter (Carrier × Carrier) :=
  novak_pseudocharacter.trans (pseudocharacter_le_of_injective
    (isEmbedding_prodMkLeft (novakNat 0)).continuous (isEmbedding_prodMkLeft _).injective)

theorem novakSquare_lindelofDegree : 𝔠 ≤ lindelofDegree (Carrier × Carrier) :=
  novak_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective continuous_fst
    fun x ↦ ⟨(x, x), rfl⟩)

theorem novakSquare_piCharacter : piCharacter (Carrier × Carrier) ≤ ℵ₀ :=
  piCharacter_prod_le ((piCharacter_le_piWeight _).trans novak_piWeight)
    ((piCharacter_le_piWeight _).trans novak_piWeight)

theorem novakPower_size : #(ℕ → Carrier) = 2 ^ 𝔠 := power_size cardinal_carrier

theorem novakPower_tightness : 𝔠 ≤ tightness (ℕ → Carrier) :=
  novak_tightness.trans (tightness_le_of_isEmbedding isEmbedding_const_nat)

theorem novakPower_spread : 𝔠 ≤ spread (ℕ → Carrier) :=
  novak_spread.trans (spread_le_of_isEmbedding isEmbedding_const_nat)

theorem novakPower_pseudocharacter : 𝔠 ≤ pseudocharacter (ℕ → Carrier) :=
  novak_pseudocharacter.trans (pseudocharacter_le_of_injective
    isEmbedding_const_nat.continuous isEmbedding_const_nat.injective)

theorem novakPower_lindelofDegree : 𝔠 ≤ lindelofDegree (ℕ → Carrier) :=
  novak_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective (continuous_apply 0)
    fun x ↦ ⟨fun _ ↦ x, rfl⟩)

theorem novakPower_piWeight : piWeight (ℕ → Carrier) ≤ ℵ₀ := by
  refine piWeight_power_of_isolated novakNat_dense ?_ le_rfl (mk_range_le.trans_eq mk_nat)
  rintro _ ⟨n, rfl⟩
  exact novakNat_open n

theorem novakCofiniteSquare_size : #(Space × Space) = 2 ^ 𝔠 := square_size novakCofinite_size

theorem novakCofiniteSquare_weight : weight (Space × Space) ≤ 𝔠 := by
  rw [weight_prod, max_self]
  exact novakCofinite_weight

theorem novakCofiniteSquare_tightness : 𝔠 ≤ tightness (Space × Space) :=
  novakCofinite_tightness.trans
    (tightness_le_of_isEmbedding (isEmbedding_prodMkLeft (base (novakNat 0))))

theorem novakCofiniteSquare_spread : 𝔠 ≤ spread (Space × Space) :=
  novakCofinite_spread.trans
    (spread_le_of_isEmbedding (isEmbedding_prodMkLeft (base (novakNat 0))))

theorem novakCofiniteSquare_pseudocharacter : 𝔠 ≤ pseudocharacter (Space × Space) :=
  novakCofinite_pseudocharacter.trans (pseudocharacter_le_of_injective
    (isEmbedding_prodMkLeft (base (novakNat 0))).continuous (isEmbedding_prodMkLeft _).injective)

theorem novakCofiniteSquare_lindelofDegree : 𝔠 ≤ lindelofDegree (Space × Space) :=
  novakCofinite_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective continuous_fst
    fun x ↦ ⟨(x, x), rfl⟩)

theorem novakCofiniteSquare_piCharacter : 𝔠 ≤ piCharacter (Space × Space) :=
  novakCofinite_piCharacter.trans (piCharacter_le_openSurjection continuous_fst
    isOpenMap_fst fun x ↦ ⟨(x, x), rfl⟩)

theorem novakCofinitePower_size : #(ℕ → Space) = 2 ^ 𝔠 := power_size novakCofinite_size

theorem novakCofinitePower_weight : weight (ℕ → Space) ≤ 𝔠 :=
  weight_power_le (mk_nat.trans_le aleph0_le_continuum) novakCofinite_weight

theorem novakCofinitePower_tightness : 𝔠 ≤ tightness (ℕ → Space) :=
  novakCofinite_tightness.trans (tightness_le_of_isEmbedding isEmbedding_const_nat)

theorem novakCofinitePower_spread : 𝔠 ≤ spread (ℕ → Space) :=
  novakCofinite_spread.trans (spread_le_of_isEmbedding isEmbedding_const_nat)

theorem novakCofinitePower_pseudocharacter : 𝔠 ≤ pseudocharacter (ℕ → Space) :=
  novakCofinite_pseudocharacter.trans (pseudocharacter_le_of_injective
    isEmbedding_const_nat.continuous isEmbedding_const_nat.injective)

theorem novakCofinitePower_lindelofDegree : 𝔠 ≤ lindelofDegree (ℕ → Space) :=
  novakCofinite_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective
    (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩)

theorem novakCofinitePower_piCharacter : 𝔠 ≤ piCharacter (ℕ → Space) :=
  novakCofinite_piCharacter.trans (piCharacter_le_openSurjection (continuous_apply 0)
    (isOpenMap_eval 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩)

theorem novakCofiniteSquare_extent :
    extent (Space × Space) = extent (Carrier × Carrier) :=
  have : Nonempty Carrier := ⟨novakNat 0⟩
  cofiniteExtension_extent_square

theorem novakCofinitePower_extent : extent (ℕ → Space) = extent (ℕ → Carrier) :=
  have : Nonempty Carrier := ⟨novakNat 0⟩
  cofiniteExtension_extent_power _

assert_standard_axioms novakPower_piWeight
assert_standard_axioms novakCofiniteSquare_piCharacter
assert_standard_axioms novakCofinitePower_weight
assert_standard_axioms novakCofinitePower_extent

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_016

-- Source: TopologyByExample.Cardinals.StandardTailExamples
section _Consolidated_017

/-!
# Examples of right-order tail extensions

The half-disc axis forces spread continuum in both extensions built on
the half-disc. For the circles with extra points, use second countability
before adjoining the tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

theorem mk_tail_omegaOne : #OmegaOneTailOmegaOne = ℵ₁ := mk_tail mk_omegaOne.le

theorem weight_tail_longCircle : weight OmegaOneTailLongCircle ≤ ℵ₁ :=
  weight_tail_le weight_longCircle le_rfl

theorem piCharacter_tail_longCircle : piCharacter OmegaOneTailLongCircle ≤ ℵ₀ :=
  piCharacter_tail_le.trans_eq piCharacter_longCircle

theorem weight_tail_sierpinskiCircle : weight OmegaOneTailSierpinskiCircle ≤ ℵ₁ := by
  let := Theorems.MediumCluster9MainClosures.sierpinskiCircle_secondCountable
  exact weight_tail_secondCountable

theorem hereditaryDensity_tail_sierpinskiCircle :
    hereditaryDensity OmegaOneTailSierpinskiCircle ≤ ℵ₀ := by
  let := Theorems.MediumCluster9MainClosures.sierpinskiCircle_secondCountable
  exact hereditaryDensity_tail_secondCountable

private theorem loop_secondCountable : SecondCountableTopology (IndiscreteLoopBlowUp Circle) := by
  let := circle_hasClosedPoint
  exact IndiscreteLoopBlowUp.secondCountableTopology_iff.mpr inferInstance

theorem weight_tail_loop : weight OmegaOneTailIndiscreteLoopCircle ≤ ℵ₁ := by
  let := loop_secondCountable
  exact weight_tail_secondCountable

theorem hereditaryDensity_tail_loop : hereditaryDensity OmegaOneTailIndiscreteLoopCircle ≤ ℵ₀ := by
  let := loop_secondCountable
  exact hereditaryDensity_tail_secondCountable

private theorem halfDisc_spread : 𝔠 ≤ spread HalfDisc :=
  HalfDisc.cardinal_axis.symm.trans_le
    (mk_le_spread (isDiscrete_iff_discreteTopology.mpr HalfDisc.discreteTopology_axis))

theorem spread_tail_halfDisc : 𝔠 ≤ spread OmegaOneTailHalfDisc :=
  halfDisc_spread.trans
    (spread_le_of_isEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding)

theorem spread_tail_halfDiscPlusPoint : 𝔠 ≤ spread OmegaOneTailHalfDiscPlusPoint :=
  halfDisc_spread.trans (spread_le_of_isEmbedding
    (RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding.comp IsEmbedding.inl))

assert_standard_axioms weight_tail_loop
assert_standard_axioms hereditaryDensity_tail_sierpinskiCircle
assert_standard_axioms spread_tail_halfDiscPlusPoint

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_017

-- Source: TopologyByExample.Cardinals.StandardNovakTail
section _Consolidated_018

/-!
# Ordinal tails on Novák's space

Both spaces contain the original Novák space. In the second example the
indiscrete factor and a single isolated summand preserve countable π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open NovakSpace

private abbrev I := WithTopology Bool ⊤

private abbrev Y := (Carrier × I) ⊕ Unit

private theorem tail_size {X : Type} (h : #X = 2 ^ 𝔠) :
    #(RightOrderOmegaOneTail X) = 2 ^ 𝔠 := by
  change #(X ⊕ OmegaOne) = _
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, h]
  exact add_eq_left (aleph0_le_continuum.trans (cantor _).le)
    (aleph_one_le_continuum.trans (cantor _).le)

theorem tailNovak_size : #OmegaOneTailNovak = 2 ^ 𝔠 := tail_size cardinal_carrier

theorem tailNovak_weight : weight OmegaOneTailNovak ≤ 𝔠 :=
  weight_tail_le novak_weight aleph_one_le_continuum

theorem tailNovak_piCharacter : piCharacter OmegaOneTailNovak ≤ ℵ₀ :=
  piCharacter_tail_le.trans ((piCharacter_le_piWeight _).trans novak_piWeight)

theorem tailNovak_spread : 𝔠 ≤ spread OmegaOneTailNovak :=
  novak_spread.trans
    (spread_le_of_isEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding)

theorem tailNovak_tightness : 𝔠 ≤ tightness OmegaOneTailNovak :=
  novak_tightness.trans
    (tightness_le_of_isEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding)

private theorem emb : ∃ f : Carrier → OmegaOneTailNovakIndiscrete, IsEmbedding f :=
  ⟨_, RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding.comp
    (IsEmbedding.inl.comp (isEmbedding_prodMkLeft (WithTopology.toTopology ⊤ false)))⟩

theorem tailNovakIndiscrete_size : #OmegaOneTailNovakIndiscrete = 2 ^ 𝔠 := by
  apply tail_size
  have hk := aleph0_le_continuum.trans (cantor (𝔠 : Cardinal.{0})).le
  rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, cardinal_carrier,
    mk_congr (WithTopology.equiv Bool ⊤), mk_bool, mk_unit]
  have h2 : (2 : Cardinal.{0}) ≤ ℵ₀ := by exact_mod_cast (natCast_lt_aleph0 (n := 2)).le
  rw [NovakAccumulation.κ, Cardinal.mul_eq_left hk (h2.trans hk) (by norm_num)]
  exact add_eq_left hk (one_lt_aleph0.le.trans hk)

theorem tailNovakIndiscrete_weight : weight OmegaOneTailNovakIndiscrete ≤ 𝔠 := by
  have : Nonempty Carrier := ⟨novakNat 0⟩
  apply weight_tail_le _ aleph_one_le_continuum
  rw [weight_sum, weight_prod]
  exact max_le (max_le novak_weight
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum))
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum)

private theorem piWeight_Y : piWeight Y ≤ ℵ₀ := by
  let V (n : ℕ) : Set Y := Sum.inl '' ({novakNat n} ×ˢ (Set.univ : Set I))
  let W : Set Y := range Sum.inr
  have hc : (insert W (range V)).Countable := (countable_range _).insert _
  refine (piWeight_le_iff le_rfl).mpr ⟨_, ⟨?_, ?_⟩, le_aleph0_iff_set_countable.mpr hc⟩
  · rintro _ (rfl | ⟨n, rfl⟩)
    · exact ⟨IsOpenEmbedding.inr.isOpen_range, range_nonempty _⟩
    · exact ⟨IsOpenEmbedding.inl.isOpenMap _ ((novakNat_open n).prod isOpen_univ),
        ((singleton_nonempty _).prod univ_nonempty).image _⟩
  intro U hu hn
  obtain ⟨⟨x, i⟩ | ⟨⟩, hx⟩ := hn
  · obtain ⟨A, B, ha, hb, hxA, hiB, hs⟩ := isOpen_prod_iff.mp
      (hu.preimage continuous_inl) x i hx
    obtain ⟨_, hm, n, rfl⟩ := dense_iff_inter_open.mp novakNat_dense _ ha ⟨x, hxA⟩
    have he := ((IndiscreteTopology.isOpen_iff _).mp hb).resolve_left (nonempty_of_mem hiB).ne_empty
    exact ⟨_, mem_insert_of_mem _ (mem_range_self n), image_subset_iff.mpr
      ((prod_mono (singleton_subset_iff.mpr hm) he.ge).trans hs)⟩
  · refine ⟨W, mem_insert _ _, ?_⟩
    rintro _ ⟨⟨⟩, rfl⟩
    exact hx

theorem tailNovakIndiscrete_piCharacter : piCharacter OmegaOneTailNovakIndiscrete ≤ ℵ₀ :=
  piCharacter_tail_le.trans ((piCharacter_le_piWeight _).trans piWeight_Y)

theorem tailNovakIndiscrete_spread : 𝔠 ≤ spread OmegaOneTailNovakIndiscrete :=
  novak_spread.trans (spread_le_of_isEmbedding emb.choose_spec)

theorem tailNovakIndiscrete_tightness : 𝔠 ≤ tightness OmegaOneTailNovakIndiscrete :=
  novak_tightness.trans (tightness_le_of_isEmbedding emb.choose_spec)

assert_standard_axioms tailNovakIndiscrete_piCharacter
assert_standard_axioms tailNovakIndiscrete_weight
assert_standard_axioms tailNovakIndiscrete_spread

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_018

-- Source: TopologyByExample.Cardinals.StandardCPlus
section _Consolidated_019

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
end _Consolidated_019

-- Source: TopologyByExample.Cardinals.StandardOrdinalExtra
section _Consolidated_020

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
  simpa only [not_lt_bot, ofPred_false, subset_singleton_iff, mem_empty_iff_false,
      IsEmpty.forall_iff, implies_true,
      sup_of_le_left] using ScatteredOmegaOneInterval.isOpen_singleton_union_lt t ⊥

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
end _Consolidated_020

-- Source: TopologyByExample.Cardinals.StandardOrigins
section _Consolidated_021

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
end _Consolidated_021

-- Source: TopologyByExample.Cardinals.StandardPixleyRoy
section _Consolidated_022

/-!
# Independent families and local bases in Pixley–Roy spaces

Each finite membership pattern in an independent family can be realised on
a set of full cardinality, by repeating each point of an independent example.
Local bases in the Pixley–Roy hyperspace are assembled from those at finitely
many points. At singleton sets this estimate is exact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals

universe u

/-- On any infinite set there are as many independent subsets as its power
set, with every finite prescription realised by a set of full cardinality. -/
theorem exists_independent_family (X : Type u) [Infinite X] :
    ∃ f : Set X → Set X, Function.Injective f ∧
      ∀ P N : Finset (Set X), Disjoint P N →
        #((⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) : Set X) = #X := by
  obtain ⟨e⟩ : Nonempty ((IndepCarrier X × X) ≃ X) := Cardinal.eq.mp (by
    rw [mk_prod, lift_id, lift_id, mk_indepCarrier, mul_eq_self (aleph0_le_mk X)])
  let f (S : Set X) := (fun x ↦ (e.symm x).1) ⁻¹' indepSet S
  have h (P N : Finset (Set X)) (hd : Disjoint P N) :
      #((⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) : Set X) = #X := by
    obtain ⟨p, hp, hn⟩ := (indepSet_bool_comb_infinite P N hd).nonempty
    apply le_antisymm (mk_set_le _)
    have hm (x : X) : e (p, x) ∈ (⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) := by
      simpa only [f, mem_inter_iff, mem_iInter, mem_compl_iff, mem_preimage,
        e.symm_apply_apply] using And.intro hp hn
    exact mk_le_of_injective (f := fun x ↦
      (⟨e (p, x), hm x⟩ : ↥((⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) : Set X)))
      fun _ _ he ↦ (Prod.mk.inj (e.injective (congrArg Subtype.val he))).2
  refine ⟨f, ?_, h⟩
  intro A B he
  by_contra hn
  have hc := h {A} {B} (Finset.disjoint_singleton.mpr hn)
  apply (aleph0_pos.trans_le (aleph0_le_mk X)).ne
  simpa only [Finset.mem_singleton, iInter_iInter_eq_left, he, inf_compl_self, bot_eq_empty,
      mk_eq_zero] using hc

/-- Character is preserved under the Pixley–Roy construction on finite sets. -/
theorem PixleyRoy.character_eq (X : Type u) [TopologicalSpace X] :
    character (PixleyRoy X) = character X := by
  classical
  apply le_antisymm
  · have hk := aleph0_le_character X
    rw [character_le_iff hk]
    intro F
    choose B ho hb hc using fun x : F.toFinset ↦
      (character_le_iff hk).mp le_rfl x.val
    let D := ⋃ x, B x
    have hd : #D ≤ character X := (mk_iUnion_le _).trans
      ((mul_le_mul' (mk_le_aleph0.trans hk) (ciSup_le' hc)).trans_eq (mul_eq_self hk))
    let U (S : Finset D) := ⋃ b ∈ S, b.val
    let J := {S : Finset D | (F.toFinset : Set X) ⊆ U S}
    let V (j : J) := interval F.toFinset (U j.val)
    refine ⟨range V, ?_, ?_, mk_range_le.trans ((mk_set_le _).trans
      ((mk_finset_le_max_aleph0 D).trans (max_le hk hd)))⟩
    · rintro _ ⟨j, rfl⟩
      refine ⟨isOpen_interval _ (isOpen_biUnion fun b _ ↦ ?_), Subset.rfl, j.property⟩
      obtain ⟨x, hx⟩ := mem_iUnion.mp b.property
      exact (ho x _ hx).1
    intro W hw hw'
    obtain ⟨T, ht, hT, hs⟩ := PixleyRoy.isOpen_iff.mp hw F hw'
    choose b hB hsub using fun x : F.toFinset ↦ hb x T ht (hT x.property)
    let g (x : F.toFinset) : D := ⟨b x, mem_iUnion.mpr ⟨x, hB x⟩⟩
    let S := F.toFinset.attach.image g
    have hS : S ∈ J := fun x hx ↦ mem_iUnion₂.mpr
      ⟨g ⟨x, hx⟩, Finset.mem_image_of_mem _ (Finset.mem_attach _ _), (ho _ _ (hB ⟨x, hx⟩)).2⟩
    refine ⟨_, mem_range_self (f := V) ⟨S, hS⟩, fun G hG ↦ hs ⟨hG.1, hG.2.trans ?_⟩⟩
    intro x hx
    obtain ⟨c, hc, hx'⟩ := mem_iUnion₂.mp hx
    obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hc
    exact hsub z hx'
  have hk := aleph0_le_character (PixleyRoy X)
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff hk).mp le_rfl (single x)
  choose V hv hx hs using fun b : B ↦
    PixleyRoy.isOpen_iff.mp (ho _ b.property).1 _ (ho _ b.property).2
  refine ⟨range V, ?_, ?_, mk_range_le.trans hc⟩
  · rintro _ ⟨b, rfl⟩
    exact ⟨hv b, hx b (Finset.mem_singleton_self _)⟩
  intro W hw hxw
  obtain ⟨b, hB, hsub⟩ := hb _ (isOpen_interval {x} hw)
    (show single x ∈ _ from ⟨Subset.rfl, by simpa [single] using hxw⟩)
  let j : B := ⟨b, hB⟩
  refine ⟨_, mem_range_self j, ?_⟩
  intro y hy
  have hg : (⟨{x, y}⟩ : PixleyRoy X) ∈ interval (single x).toFinset (V j) := by
    refine ⟨?_, ?_⟩
    · simp only [single, Finset.singleton_subset_iff, Finset.mem_insert, Finset.mem_singleton,
        true_or]
    simp only [Finset.coe_insert, Finset.coe_singleton]
    exact insert_subset (hx j (Finset.mem_singleton_self _)) (singleton_subset_iff.mpr hy)
  exact (hsub (hs j hg)).2 (show y ∈ ({x, y} : Finset X) by simp)

assert_standard_axioms exists_independent_family
assert_standard_axioms PixleyRoy.character_eq

end TopologyByExample.Cardinals

end
end _Consolidated_022

-- Source: TopologyByExample.Cardinals.StandardScaleSizes
section _Consolidated_023

/-!
# Cardinalities of two second-countable scale spaces

The Scott space has countable stages indexed by a set of size 𝔡.
The metric example consists of the finite modifications of an
eventually increasing scale of length ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics ScaleDcpo in
theorem scaleDcpo_size : #ScaleDcpo = dominatingNumber := by
  have hi : #DominatingIndex = dominatingNumber := cardinal_dominatingIndex
  refine le_antisymm ?_ ?_
  · let f (p : DominatingIndex × ℕ) := point p.1 p.2
    have hs : Function.Surjective f := by
      intro x
      obtain ⟨a, n, he⟩ := x.mem
      exact ⟨(a, n), eq_of_val he.symm⟩
    refine (mk_le_of_surjective hs).trans_eq ?_
    rw [mk_prod, lift_id, lift_id, hi, mk_nat, mul_aleph0_eq aleph0_lt_dominatingNumber.le]
  have h : Function.Injective (fun a ↦ point a 0) := by
    intro a b hab
    have he : pt a 0 = pt b 0 := congrArg ScaleDcpo.val hab
    exact (ScaleDcpo.rank he.le).antisymm (ScaleDcpo.rank he.ge)
  exact hi.symm.trans_le (mk_le_of_injective h)

open OpenProblems.Solutions.TbeOp1778 in
theorem fitzpatrickZhou_size :
    #OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = ℵ₁ := by
  change #Carrier = ℵ₁
  refine le_antisymm ?_ ?_
  · have he : Carrier = ⋃ a, tailClass (scale a) := by
      ext x
      simp only [Carrier, mem_ofPred_eq, tailClass, mem_iUnion]
    rw [he]
    have hk := aleph0_lt_aleph_one.le
    exact (mk_iUnion_le _).trans ((mul_le_mul' mk_omegaOne.le
      (ciSup_le' fun a ↦ le_aleph0_iff_set_countable.mpr (countable_tailClass (scale a)))).trans_eq
        (mul_aleph0_eq hk))
  have := uncountable_carrier
  exact aleph_one_le_iff.mpr (lt_of_not_ge fun h ↦
    not_countable (le_aleph0_iff_set_countable.mp h).to_subtype)

assert_standard_axioms scaleDcpo_size
assert_standard_axioms fitzpatrickZhou_size

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_023
