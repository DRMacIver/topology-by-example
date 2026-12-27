/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

import Mathlib.Topology.NatEmbedding
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UniformSpace.HeineCantor
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.Independence.NSVTower
import TopologyByExample.Cardinals.SpacesAdvanced
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
import TopologyByExample.Operators.Sum
import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
import all TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
public import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.DiamondScatteredQuotient
import all TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import all TopologyByExample.Theorems.DyadicCardinalCriteria
import TopologyByExample.Theorems.LindelofCharacterBound
import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.UniformConeCompact
import all TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
import all TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import Mathlib.Topology.EMetricSpace.Paracompact
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Spaces.ConcentricCircles
import TopologyByExample.Spaces.DoubleArrow
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Consolidated.Sweep29
import TopologyByExample.Theorems.TinyBundle019

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedCompactHausdorff`

Consolidated from 12 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CardinalRowReuse.lean
section _Consolidated_001

/-!
# Cardinal criteria for compact Hausdorff existence questions

The Gerlits–Efimov embedding places the Cantor cube of weight ℵ₁ in every
nonmetrizable dyadic compactum. Consequently that cube already decides
whether such a space can omit βℕ or can be sequentially compact. For an extremally
disconnected compactum failing the countable chain condition, the closures of
unions of disjoint open sets impose a lower bound on the weight. The Stone–Čech
compactification of the discrete space of cardinality ℵ₁ attains this bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CardinalRowReuse

open Topology TopologicalSpace FrontierMined Forcing

/-- A nonmetrizable dyadic compactum omitting βℕ exists exactly when CH fails. -/
theorem iff5000 : CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic ↔
    ¬Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨X, t, hc, hn, hd, hm, ht⟩ hCH
    exact hn (CompactHausdorff.containsBetaNat_of_dyadic_of_ch hCH hm)
  · intro h
    exact ⟨CantorCubeOmegaOne.Space, inferInstance, inferInstance,
      CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch h, CantorCubeOmegaOne.dyadicSpace,
      CantorCubeOmegaOne.not_metrizableSpace, inferInstance⟩

/-- Independence of TBE-OP-5000 through the CH certificate. -/
def op5000 : IndependentOfZFC
    CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic :=
  chIndependentOfZFC.neg.congr iff5000.symm

/-- A dyadic compactum can be sequentially compact without being first countable
exactly when the splitting number exceeds ℵ₁. -/
theorem iff5004 : CompactHausdorffRowMUA3x009NotFirstCountableAndSequentiallyCompactAndDyadic ↔
    ¬CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn, hs, ht⟩ he
    exact CompactHausdorff.not_seqCompactSpace_of_dyadic_of_splittingNumber_eq he
      (fun _ ↦ hn inferInstance) hs
  · intro h
    refine ⟨CantorCubeOmegaOne.Space, inferInstance, inferInstance, CantorCubeOmegaOne.dyadicSpace,
      ?_, CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one h, inferInstance⟩
    intro hfc
    have := CantorCubeOmegaOne.dyadicSpace
    exact CantorCubeOmegaOne.not_metrizableSpace CompactHausdorff.dyadic_firstCountable_metrizable

/-- Independence of TBE-OP-5004 through the splitting number certificate. -/
def op5004 : IndependentOfZFC
    CompactHausdorffRowMUA3x009NotFirstCountableAndSequentiallyCompactAndDyadic :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff5004.symm

/-- An extremally disconnected compactum of weight at most 𝔠 can fail ccc exactly if
the powers of ℵ₀ and ℵ₁ agree. -/
theorem iff5007 :
    CompactHausdorffRowMUA3x012WeightAtMostCAndNotCountableChainConditionAndEH8B2163 ↔
      (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum := by
  constructor
  · rintro ⟨X, t, hc, hn, hed, ht, hw⟩
    obtain ⟨B, hB, hBc⟩ := hw.out
    apply le_antisymm
    · have hb := CompactHausdorff.two_pow_aleph_one_le_mk_finset_basis_of_compact_ed_not_ccc hB hn
      exact hb.trans ((Cardinals.mk_finset_le_max_aleph0 B).trans
        (max_le Cardinal.aleph0_lt_continuum.le hBc))
    · rw [← Cardinal.two_power_aleph0]
      exact Cardinal.power_le_power_left (by norm_num) Cardinal.aleph0_lt_aleph_one.le
  · intro h
    exact ⟨StoneCechOmegaOne.Space, inferInstance, inferInstance,
      StoneCechOmegaOne.not_countableChainCondition, StoneCechOmegaOne.extremallyDisconnected,
      inferInstance, StoneCechOmegaOne.weightAtMostContinuum_of_two_pow_aleph_one h⟩

/-- Independence of TBE-OP-5007 through the cardinal arithmetic certificate. -/
def op5007 : IndependentOfZFC
    CompactHausdorffRowMUA3x012WeightAtMostCAndNotCountableChainConditionAndEH8B2163 :=
  powerAleph1EqContinuumIndependentOfZFC.congr iff5007.symm

end TopologyByExample.OpenProblems.Solutions.CardinalRowReuse

end
end _Consolidated_001

-- Source: CorsonTree.lean
section _Consolidated_002


/-!
# Filling the edges of the Corson tree compactum

Interpolate between the strict and weak principal initial segments at each node.
Use the binary stationary-set tree underlying the first-countable example in
`CompactHausdorffBatch6CorEb`. The vertices are all downward closed chains.
They contain the original path space as a closed retract with isolated complement.
Away from the vertices the space is a disjoint sum of open intervals.

The chain and cylinder lemmas adapt those of `CompactHausdorffCorsonNonEberlein`.
The continuation argument adapts the cone construction in `CompactHausdorffBatch6CorEb`.

This file was written by Codex (OpenAI's AI model), adapting work by Gemini
(Google's AI model), under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.CorsonTree

open FirstCountableCorsonNonEberlein hiding Space strictPrincipal strictPrincipal_apply root
  exists_cyl_subset cyl

/-- The predicate defining downward-closed chains in `T` as indicator functions `T → Bool`. -/
def IsChainDown (f : T → Bool) : Prop :=
  (∀ s t, f s = true → f t = true → s ≤ t ∨ t ≤ s) ∧
    (∀ s t, f t = true → s ≤ t → f s = true)

/-- The set of downward-closed chains is closed in the Cantor cube `T → Bool`. -/
theorem isClosed_isChainDown : IsClosed { f : T → Bool | IsChainDown f } := by
  have heq : { f : T → Bool | IsChainDown f } =
      (⋂ s : T, ⋂ t : T, { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s }) ∩
      (⋂ s : T, ⋂ t : T, { f : T → Bool | f t = true → s ≤ t → f s = true }) := by
    ext f
    simp only [IsChainDown, mem_ofPred_eq, mem_inter_iff, mem_iInter]
  rw [heq]
  refine (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_).inter
    (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_)
  · by_cases h : s ≤ t ∨ t ≤ s
    · have hset : { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s } = Set.univ := by
        ext f
        simp only [h, implies_true, ofPred_true, mem_univ]
      rw [hset]
      exact isClosed_univ
    · have hset : { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s } =
          ({ f : T → Bool | f s = true } ∩ { f : T → Bool | f t = true })ᶜ := by
        ext f
        cases hfs : f s <;> cases hft : f t <;> simp [h, hfs, hft]
      rw [hset]
      have ho1 : IsOpen { f : T → Bool | f s = true } :=
        show IsOpen ((fun f : T → Bool ↦ f s) ⁻¹' {true}) from
          (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply s)
      have ho2 : IsOpen { f : T → Bool | f t = true } :=
        show IsOpen ((fun f : T → Bool ↦ f t) ⁻¹' {true}) from
          (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply t)
      exact (ho1.inter ho2).isClosed_compl
  · by_cases h : s ≤ t
    · have hset : { f : T → Bool | f t = true → s ≤ t → f s = true } =
          ({ f : T → Bool | f t = true } ∩ { f : T → Bool | f s = false })ᶜ := by
        ext f
        cases hfs : f s <;> cases hft : f t <;> simp [h, hfs, hft]
      rw [hset]
      have ho1 : IsOpen { f : T → Bool | f t = true } :=
        show IsOpen ((fun f : T → Bool ↦ f t) ⁻¹' {true}) from
          (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply t)
      have ho2 : IsOpen { f : T → Bool | f s = false } :=
        show IsOpen ((fun f : T → Bool ↦ f s) ⁻¹' {false}) from
          (isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply s)
      exact (ho1.inter ho2).isClosed_compl
    · have hset : { f : T → Bool | f t = true → s ≤ t → f s = true } = Set.univ := by
        ext f
        simp only [h, IsEmpty.forall_iff, implies_true, ofPred_true, mem_univ]
      rw [hset]
      exact isClosed_univ

/-- Todorčević's Corson non-Eberlein compactum `Space : Type`: the closed subspace of `T → Bool`
consisting of all downward-closed chains in `T`. -/
abbrev Space : Type :=
  { f : T → Bool // IsChainDown f }

/-- The principal downward-closed chain `{ s : T | s ≤ t }` in `Space`. -/
def principal (t : T) : Space := by
  classical
  exact ⟨fun s ↦ decide (s ≤ t),
    fun s₁ s₂ h₁ h₂ ↦ tree_comparable (of_decide_eq_true h₁) (of_decide_eq_true h₂),
    fun s₁ s₂ h₂ h₁₂ ↦ decide_eq_true (h₁₂.trans (of_decide_eq_true h₂))⟩

/-- The strict principal downward-closed chain `{ s : T | s ≤ t ∧ s ≠ t }` in `Space`. -/
def strictPrincipal (t : T) : Space := by
  classical
  exact ⟨fun s ↦ decide (s ≤ t ∧ s ≠ t),
    fun s₁ s₂ h₁ h₂ ↦ tree_comparable (of_decide_eq_true h₁).1 (of_decide_eq_true h₂).1,
    fun s₁ s₂ h₂ h₁₂ ↦ decide_eq_true ⟨h₁₂.trans (of_decide_eq_true h₂).1, fun heq ↦
      (of_decide_eq_true h₂).2 (le_antisymm (of_decide_eq_true h₂).1 (heq ▸ h₁₂))⟩⟩

/-- Evaluating `principal t` at `s`. -/
theorem principal_apply (t s : T) : (principal t).val s = true ↔ s ≤ t := by
  classical
  simp only [principal, decide_eq_true_eq]

/-- Evaluating `strictPrincipal t` at `s`. -/
theorem strictPrincipal_apply (t s : T) : (strictPrincipal t).val s = true ↔ s ≤ t ∧ s ≠ t := by
  classical
  simp only [strictPrincipal, ne_eq, Bool.decide_and, decide_not, Bool.and_eq_true,
      decide_eq_true_eq, Bool.not_eq_eq_eq_not, Bool.not_true, decide_eq_false_iff_not]

/-- `principal t` and `strictPrincipal t` agree at every coordinate `u ≠ t`. -/
theorem principal_eq_strictPrincipal_of_ne {t u : T} (hu : u ≠ t) :
    (principal t).val u = (strictPrincipal t).val u := by
  cases h1 : (principal t).val u <;> cases h2 : (strictPrincipal t).val u
  · rfl
  · exact False.elim (Bool.false_ne_true (h1.symm.trans
      ((principal_apply t u).2 ((strictPrincipal_apply t u).1 h2).1)))
  · exact False.elim (Bool.false_ne_true (h2.symm.trans
      ((strictPrincipal_apply t u).2 ⟨(principal_apply t u).1 h1, hu⟩)))
  · rfl

/-- Basic cylinder neighbourhood in `Space` determined by a finite set of coordinates `S`. -/
private def cyl (x : Space) (S : Finset T) : Set Space :=
  { y : Space | ∀ t ∈ S, y.val t = x.val t }

private theorem isOpen_cyl (x : Space) (S : Finset T) : IsOpen (cyl x S) := by
  have heq : cyl x S = ⋂ t ∈ S, { y : Space | y.val t = x.val t } := by
    ext y
    simp only [cyl, mem_ofPred_eq, mem_iInter]
  rw [heq]
  refine isOpen_biInter_finset fun t _ ↦ ?_
  have heval : Continuous (fun y : Space ↦ y.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  exact show IsOpen ((fun y : Space ↦ y.val t) ⁻¹' {x.val t}) from
    (isOpen_discrete ({x.val t} : Set Bool)).preimage heval

private theorem exists_cyl_subset {U : Set Space} (hUo : IsOpen U) {x : Space} (hxU : x ∈ U) :
    ∃ S : Finset T, cyl x S ⊆ U := by
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, rfl⟩ := hUo
  obtain ⟨S, u, hu, hSu⟩ := isOpen_pi_iff.1 hWo x.val hxU
  refine ⟨S, fun y hy ↦ hSu fun t ht ↦ ?_⟩
  change y.val t ∈ u t
  rw [hy t ht]
  exact (hu t ht).2

instance : CompactSpace Space :=
  isCompact_iff_compactSpace.mp isClosed_isChainDown.isCompact

private abbrev P := FirstCountableCorsonNonEberlein.Space

private def path (x : P) : Space := ⟨x.val, x.property.1, x.property.2.1⟩

private theorem path_emb : IsClosedEmbedding path :=
  (continuous_subtypeVal.subtype_mk _).isClosedEmbedding
    fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : Space → _) h)

private theorem exists_min_le {t : T} {D : Set T} (hp : ∀ u ∈ D, u ≤ t) (hn : D.Nonempty) :
    ∃ m ∈ D, ∀ u ∈ D, m ≤ u := by
  let C := {v : {u : T // u ≤ t} | v.val ∈ D}
  obtain ⟨a, ha⟩ := hn
  have hc : C.Nonempty := ⟨⟨a, hp a ha⟩, ha⟩
  let m := (wellFounded_lt_Iic t).min C hc
  refine ⟨m.val, (wellFounded_lt_Iic t).min_mem C hc, fun u hu ↦ ?_⟩
  rcases tree_comparable m.property (hp u hu) with h | h
  · exact h
  exact le_of_eq (by
    by_contra he
    exact (wellFounded_lt_Iic t).not_lt_min C
      (show (⟨u, hp u hu⟩ : {u : T // u ≤ t}) ∈ C from hu) (lt_of_le_of_ne h (Ne.symm he)))

private abbrev base := FirstCountableCorsonNonEberlein.root

private def blank : Space := ⟨fun _ ↦ false, by simp [IsChainDown]⟩

private theorem blank_eq {b : Space} (hb : b.val base ≠ true) : b = blank := by
  ext t
  exact Bool.eq_false_iff.mpr fun h ↦ hb (b.property.2 _ _ h (root_le t))

private theorem top_eq {b : Space} {t : T} (h : b.val t = true)
    (hl : b.val (leftChild t) ≠ true) (hr : b.val (rightChild t) ≠ true) :
    b = principal t := by
  ext u
  by_cases hu : u ≤ t
  · rw [b.property.2 _ _ h hu, (principal_apply _ _).mpr hu]
  rw [Bool.eq_false_iff.mpr (mt (principal_apply _ _).mp hu)]
  apply Bool.eq_false_iff.mpr
  intro hh
  have htu := (b.property.1 u t hh h).resolve_left hu
  exact (lt_imp_left_or_right_le (lt_of_le_not_ge htu hu)).elim
    (fun hle ↦ hl (b.property.2 _ _ hh hle)) (fun hle ↦ hr (b.property.2 _ _ hh hle))

private theorem v_cases (b : Space) :
    b = blank ∨ (∃ t, b = principal t) ∨ ∃ p : P, b = path p := by
  by_cases he : b.val base = true
  · by_cases h : ∀ t, b.val t = true →
        b.val (leftChild t) = true ∨ b.val (rightChild t) = true
    · exact .inr (.inr ⟨⟨b.val, b.property.1, b.property.2, he, h⟩, rfl⟩)
    push Not at h
    obtain ⟨t, ht, hl, hr⟩ := h
    exact .inr (.inl ⟨t, top_eq ht hl hr⟩)
  exact .inl (blank_eq he)

private theorem isolated {b : Space} (hb : b ∉ range path) : IsOpen ({b} : Set Space) := by
  classical
  rcases v_cases b with rfl | ⟨t, rfl⟩ | ⟨p, rfl⟩
  · have he : {blank} = cyl blank {base} := by
      ext x
      exact ⟨fun h ↦ by rw [mem_singleton_iff.mp h]; exact fun _ _ ↦ rfl,
        fun h ↦ blank_eq (Bool.eq_false_iff.mp (h base (by simp only [Finset.mem_singleton])))⟩
    rw [he]
    exact isOpen_cyl _ _
  · have he : {principal t} = cyl (principal t) {t, leftChild t, rightChild t} := by
      ext x
      refine ⟨fun h ↦ by rw [mem_singleton_iff.mp h]; exact fun _ _ ↦ rfl, fun h ↦ ?_⟩
      apply top_eq
      · rw [h t (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]), principal_apply]
      · rw [h _ (by simp), ne_eq, principal_apply]; exact (lt_leftChild t).not_ge
      · rw [h _ (by simp), ne_eq, principal_apply]; exact (lt_rightChild t).not_ge
    rw [he]
    exact isOpen_cyl _ _
  · exact (hb (mem_range_self p)).elim

private theorem continuation (t : T) :
    ∃ p : P, p.val t = true ∧ ∀ u, p.val u = true → u ≤ t ∨
      (t.val.1 = u.val.1 ∧ t.val.2 <+: u.val.2) := by
  classical
  let extN : ℕ → T := fun n ↦ ⟨(t.val.1, t.val.2 ++ List.replicate n false), t.property⟩
  have hextN_mono : Monotone extN := by
    intro m n hmn
    refine Or.inl ⟨rfl, ?_⟩
    refine ⟨List.replicate (n - m) false, ?_⟩
    rw [List.append_assoc, ← List.replicate_add, Nat.add_sub_of_le hmn]
  let f : T → Bool := fun u ↦ decide (∃ n : ℕ, u ≤ extN n)
  have hf_path : IsPath f := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro u₁ u₂ h1 h2
      obtain ⟨n₁, hn1⟩ := of_decide_eq_true h1
      obtain ⟨n₂, hn2⟩ := of_decide_eq_true h2
      exact tree_comparable (hn1.trans (hextN_mono (le_max_left n₁ n₂)))
        (hn2.trans (hextN_mono (le_max_right n₁ n₂)))
    · intro u₁ u₂ h2 h12
      obtain ⟨n, hn⟩ := of_decide_eq_true h2
      exact decide_eq_true ⟨n, h12.trans hn⟩
    · exact decide_eq_true ⟨0, root_le _⟩
    · intro u hu
      obtain ⟨n, hn⟩ := of_decide_eq_true hu
      have hlt : u < extN (n + 1) := lt_of_le_of_lt hn (by
        refine lt_of_le_of_ne (hextN_mono (Nat.le_succ n)) fun heq ↦ ?_
        have := congrArg (fun x : T ↦ x.val.2.length) heq
        simp [extN] at this)
      rcases lt_imp_left_or_right_le hlt with hL | hR
      · exact Or.inl (decide_eq_true ⟨n + 1, hL⟩)
      · exact Or.inr (decide_eq_true ⟨n + 1, hR⟩)
  have h0 : extN 0 = t := Subtype.ext (Prod.ext rfl (by simp [extN]))
  refine ⟨⟨f, hf_path⟩, decide_eq_true ⟨0, h0.ge⟩, fun u hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := of_decide_eq_true hu
  have ht : t ≤ extN n := h0 ▸ hextN_mono (Nat.zero_le n)
  rcases tree_comparable hn ht with h | h
  · exact Or.inl h
  right
  rcases h with h | h
  · exact h
  exact (h.2.1 (Subset.antisymm h.1.1 (by
    rcases hn with hh | hh
    · exact hh.1.subset
    · exact hh.1.1))).elim

private theorem retract_exists :
    ∃ r : Space → P, Continuous r ∧ ∀ p : P, r (path p) = p := by
  classical
  let F := fun u : T ↦ insert blank
    (principal '' {t | t.val.1 = u.val.1 ∧ t.val.2 <+: u.val.2})
  have hF (u : T) : (F u).Finite := by
    apply Finite.insert
    apply Finite.image
    let g : ℕ → T := fun n ↦ ⟨(u.val.1, u.val.2.take n), u.property⟩
    apply ((finite_Iic u.val.2.length).image g).subset
    rintro t ⟨hs, hp⟩
    exact ⟨t.val.2.length, hp.length_le, Subtype.ext
      (Prod.ext hs.symm (List.prefix_iff_eq_take.mp hp).symm)⟩
  have hne (p : P) (u : T) : path p ∉ F u := by
    rintro (he | ⟨t, _, he⟩)
    · have h := congrArg (fun b : Space ↦ b.val base) he
      exact Bool.false_ne_true (h.symm.trans p.property.2.2.1)
    · have hh (s : T) : p.val s = true ↔ s ≤ t := by
        change (path p).val s = true ↔ _
        rw [← he, principal_apply]
      exact (p.property.2.2.2 t ((hh _).mpr le_rfl)).elim
        (fun h ↦ (lt_leftChild t).not_ge ((hh _).mp h))
        (fun h ↦ (lt_rightChild t).not_ge ((hh _).mp h))
  have h (b : Space) : ∃ p : P, ∀ u, b ∉ F u → p.val u = b.val u := by
    rcases v_cases b with rfl | ⟨t, rfl⟩ | ⟨p, rfl⟩
    · exact ⟨nonempty.some, fun _ hn ↦ (hn (Or.inl rfl)).elim⟩
    · obtain ⟨p, hp, he⟩ := continuation t
      refine ⟨p, fun u hu ↦ ?_⟩
      by_cases hle : u ≤ t
      · rw [p.property.2.1 u t hp hle, (principal_apply _ _).mpr hle]
      rw [Bool.eq_false_iff.mpr (mt (principal_apply _ _).mp hle)]
      exact Bool.eq_false_iff.mpr fun hh ↦ hu (.inr ⟨t, (he u hh).resolve_left hle, rfl⟩)
    · exact ⟨p, fun _ _ ↦ rfl⟩
  choose r hr using h
  refine ⟨r, continuous_iff_continuousAt.mpr fun b ↦ ?_, fun p ↦
    Subtype.ext (funext fun u ↦ hr _ _ (hne p u))⟩
  by_cases hb : b ∈ range path
  · obtain ⟨p, rfl⟩ := hb
    apply (IsInducing.subtypeVal (t := {f | IsPath f})).continuousAt_iff.mpr
    apply continuousAt_pi.mpr
    intro u
    have hc : Continuous (fun b : Space ↦ b.val u) :=
      (continuous_apply u).comp continuous_subtypeVal
    refine hc.continuousAt.congr ?_
    filter_upwards [(hF u).isClosed.isOpen_compl.mem_nhds (hne p u)] with x hx
    exact (hr x u hx).symm
  · apply tendsto_nhds_of_eventually_eq
    filter_upwards [(isolated hb).mem_nhds (mem_singleton b)] with y hy
    rw [mem_singleton_iff.mp hy]

private theorem vertices_paracompact : HereditarilyParacompactSpace Space := by
  classical
  obtain ⟨r, hr, he⟩ := retract_exists
  apply TodorcevicCorsonCompactHereditary.hereditarilyParacompact_of_open_paracompact
  intro S hs
  constructor
  intro A U ho hc
  let D := path ⁻¹' S
  have hd : IsOpen D := hs.preimage path_emb.continuous
  have : ParacompactSpace D := hereditarilyParacompactSpace.out D
  let g : D → S := fun p ↦ ⟨path p.val, p.property⟩
  have hg : Continuous g := (path_emb.continuous.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨V, hvo, hvc, hvl, hvu⟩ := precise_refinement (fun a ↦ g ⁻¹' U a)
    (fun a ↦ (ho a).preimage hg) (by rw [← preimage_iUnion, hc, preimage_univ])
  let f : S → P := r ∘ Subtype.val
  have hf : Continuous f := hr.comp continuous_subtypeVal
  let B := fun a ↦ U a ∩ f ⁻¹' (Subtype.val '' V a)
  have hbo (a) : IsOpen (B a) :=
    (ho a).inter ((hd.isOpenMap_subtypeVal _ (hvo a)).preimage hf)
  have hbc (x : S) (hx : x.val ∈ range path) : x ∈ ⋃ a, B a := by
    obtain ⟨p, hp⟩ := hx
    let b : D := ⟨p, show path p ∈ S from hp.symm ▸ x.property⟩
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show b ∈ ⋃ a, V a by rw [hvc]; exact mem_univ _)
    have hgb : g b = x := Subtype.ext hp
    exact mem_iUnion.mpr ⟨a, hgb ▸ (show g b ∈ U a from hvu a ha),
      b, ha, (show p = r x.val by rw [← hp, he])⟩
  have hdis (x : S) (hx : x.val ∉ range path) : IsOpen ({x} : Set S) := by
    have h : {x} = (Subtype.val : S → Space) ⁻¹' {x.val} := by
      ext y
      exact Subtype.val_injective.eq_iff.symm
    rw [h]
    exact (isolated hx).preimage continuous_subtypeVal
  choose a ha using fun x : S ↦ mem_iUnion.mp (show x ∈ ⋃ a, U a by rw [hc]; exact mem_univ _)
  let E := fun i ↦ {x | x ∉ ⋃ a, B a ∧ a x = i}
  have heo (i) : IsOpen (E i) := isOpen_iff_mem_nhds.mpr fun x hx ↦
    mem_of_superset ((hdis x (mt (hbc x) hx.1)).mem_nhds (mem_singleton x))
      (singleton_subset_iff.mpr hx)
  refine ⟨A, fun i ↦ B i ∪ E i, fun i ↦ (hbo i).union (heo i), ?_, ?_, fun i ↦
    ⟨i, union_subset inter_subset_left fun x hx ↦ hx.2 ▸ ha x⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ ⋃ a, B a
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, Or.inl hi⟩
    exact mem_iUnion.mpr ⟨a x, Or.inr ⟨hx, rfl⟩⟩
  intro x
  by_cases hx : f x ∈ D
  · obtain ⟨s, hs', hfin⟩ := hvl ⟨f x, hx⟩
    obtain ⟨L, hLs, hLo, hb⟩ := mem_nhds_iff.mp hs'
    have hL := (hd.isOpenMap_subtypeVal L hLo).mem_nhds (mem_image_of_mem _ hb)
    have hE : ∃ N ∈ 𝓝 x, ∀ y ∈ N, ∀ i, y ∈ E i → i = a x := by
      by_cases h : x.val ∈ range path
      · exact ⟨_, (isOpen_iUnion hbo).mem_nhds (hbc x h),
          fun _ hy _ hi ↦ (hi.1 hy).elim⟩
      exact ⟨{x}, (hdis x h).mem_nhds rfl, by rintro _ rfl i hi; exact hi.2.symm⟩
    obtain ⟨N, hn, hn'⟩ := hE
    refine ⟨(f ⁻¹' (Subtype.val '' L)) ∩ N, inter_mem (hf.continuousAt hL) hn,
      (hfin.insert (a x)).subset ?_⟩
    rintro i ⟨y, hy, hl, hyN⟩
    rcases hy with ⟨_, b, hb, he⟩ | h
    · obtain ⟨c, hc, he'⟩ := hl
      exact .inr ⟨b, hb, hLs (Subtype.val_injective (he'.trans he.symm) ▸ hc)⟩
    exact .inl (hn' y hyN i h)
  · have hn : x.val ∉ range path := by
      rintro ⟨p, hp⟩
      apply hx
      change path (r x.val) ∈ S
      rw [← hp, he, hp]
      exact x.property
    refine ⟨{x}, (hdis x hn).mem_nhds rfl, (finite_singleton (a x)).subset ?_⟩
    rintro i ⟨y, hy, rfl⟩
    rcases hy with ⟨_, b, _, he⟩ | h
    · exact (hx (he ▸ b.property)).elim
    exact h.2.symm

/-- A chain with at most its last entry partially filled. -/
def valid (f : T → ℝ) : Prop :=
  (∀ s, f s ∈ Icc 0 1) ∧
  (∀ s t, f s = 0 ∨ f t = 0 ∨ s ≤ t ∨ t ≤ s) ∧
  (∀ s t, s < t → f t = 0 ∨ f s = 1)

/-- The compactum obtained by filling all the jumps. -/
abbrev Tree := {f : T → ℝ // valid f}

instance : CompactSpace Tree := by
  have hc : IsClosed {f | valid f} := by
    simp only [valid, ofPred_and, ofPred_forall, ofPred_or]
    refine (isClosed_iInter fun s ↦ isClosed_Icc.preimage (continuous_apply s)).inter
      ((isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_).inter
        (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦ ?_))
    · exact (isClosed_eq (continuous_apply s) continuous_const).union
        ((isClosed_eq (continuous_apply t) continuous_const).union
          (isClosed_const.union isClosed_const))
    · exact (isClosed_eq (continuous_apply t) continuous_const).union
        (isClosed_eq (continuous_apply s) continuous_const)
  exact isCompact_iff_compactSpace.mp
    ((isCompact_univ_pi fun _ : T ↦ isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
      hc fun _ h _ _ ↦ h.1 _)

/-- The identity embedding has countable supports. -/
theorem corson : CorsonCompactSpace Tree := by
  refine ⟨⟨inferInstance, inferInstance, T, Subtype.val, IsEmbedding.subtypeVal, ?_⟩⟩
  exact fun x ↦ chain_countable fun s hs t ht ↦
    ((x.property.2.1 s t).resolve_left hs).resolve_left ht

/-- The vertices are the original downward closed chains. -/
def vertex (b : Space) : Tree :=
  ⟨fun s ↦ if b.val s then 1 else 0, by
    refine ⟨fun s ↦ ?_, fun s t ↦ ?_, fun s t h ↦ ?_⟩
    · dsimp only; split <;> simp
    · by_cases hs : b.val s = true
      · by_cases ht : b.val t = true
        · exact Or.inr (Or.inr (b.property.1 s t hs ht))
        · simp only [ite_eq_right_iff, one_ne_zero, imp_false, Bool.not_eq_true, ht,
            Bool.false_eq_true, ↓reduceIte, true_or, or_true]
      · simp only [hs, Bool.false_eq_true, ↓reduceIte, ite_eq_right_iff, one_ne_zero, imp_false,
          Bool.not_eq_true, true_or]
    · by_cases ht : b.val t = true
      · simp only [ite_eq_right_iff, one_ne_zero, imp_false, Bool.not_eq_true,
          b.property.2 s t ht h.le, ↓reduceIte, or_true]
      · simp [ht]⟩

theorem vertex_emb : IsClosedEmbedding vertex := by
  have hc : Continuous vertex := by
    refine Continuous.subtype_mk (continuous_pi fun t ↦ ?_) _
    exact (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℝ) else 0)).comp
      ((continuous_apply t).comp continuous_subtypeVal)
  apply hc.isClosedEmbedding
  intro b c h
  apply Subtype.ext
  funext s
  have he := congrFun (congrArg Subtype.val h) s
  cases hb : b.val s <;> cases hc : c.val s <;> simp [vertex, hb, hc] at he ⊢

theorem not_eberlein : ¬ EberleinCompactSpace Tree := by
  intro h
  exact not_eberleinCompactSpace
    (CompactHausdorff.eberleinCompactSpace_of_isClosedEmbedding (vertex_emb.comp path_emb))

open Classical in
lemma edge_mem (t : T) (r : Set.Icc (0 : ℝ) 1) :
    valid (fun s ↦ if s = t then r.val else (vertex (principal t)).val s) := by
  refine ⟨fun s ↦ ?_, fun s u ↦ ?_, fun s u h ↦ ?_⟩
  · dsimp only; split
    · exact r.property
    · exact (vertex (principal t)).property.1 s
  · by_cases hs : s ≤ t
    · by_cases hu : u ≤ t
      · exact Or.inr (Or.inr (tree_comparable hs hu))
      · right; left; simp only [ne_of_not_le hu, ↓reduceIte, vertex, principal_apply, hu]
    · left; simp only [ne_of_not_le hs, ↓reduceIte, vertex, principal_apply, hs]
  · by_cases hu : u ≤ t
    · have hs := h.trans_le hu
      simp only [vertex, principal_apply, hs.ne, ↓reduceIte, hs.le, or_true]
    · simp only [ne_of_not_le hu, ↓reduceIte, vertex, principal_apply, hu, true_or]

open Classical in
/-- The edge between the two principal chains at a node. -/
def edge (t : T) (r : Set.Icc (0 : ℝ) 1) : Tree :=
  ⟨fun s ↦ if s = t then r.val else (vertex (principal t)).val s, edge_mem t r⟩

theorem edge_cont (t : T) : Continuous (edge t) := by
  refine Continuous.subtype_mk (continuous_pi fun s ↦ ?_) _
  by_cases h : s = t
  · simpa only [h,
      ↓reduceIte] using (continuous_subtypeVal : Continuous (@Subtype.val ℝ (· ∈ Icc 0 1)))
  · simp only [h, ↓reduceIte, continuous_const]

private abbrev I := Set.Icc (0 : ℝ) 1

private theorem edge_self (t : T) (r : I) : (edge t r).val t = r.val := by simp only [edge,
    ↓reduceIte]

private theorem edge_other {s t : T} (h : s ≠ t) (r : I) :
    (edge t r).val s = (vertex (principal t)).val s := by simp only [edge, h, ↓reduceIte]

private theorem edge_zero (t : T) : edge t 0 = vertex (strictPrincipal t) := by
  ext s
  by_cases h : s = t
  · subst s
    simp only [edge_self, Icc.coe_zero, vertex, strictPrincipal_apply, ne_eq, Std.le_refl,
        not_true_eq_false, and_false, ↓reduceIte]
  · rw [edge_other h]
    simp only [vertex, principal_eq_strictPrincipal_of_ne h]

private theorem edge_one (t : T) : edge t 1 = vertex (principal t) := by
  ext s
  by_cases h : s = t
  · subst s
    simp only [edge_self, Icc.coe_one, vertex, principal_apply, Std.le_refl, ↓reduceIte]
  · exact edge_other h _

private def arc (t : T) : Set Tree := {x | x.val t ≠ 0 ∧ x.val t ≠ 1}

private theorem arc_open (t : T) : IsOpen (arc t) := by
  have hc : Continuous (fun x : Tree ↦ x.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  exact (isOpen_ne_fun hc continuous_const).inter (isOpen_ne_fun hc continuous_const)

private theorem on_arc {x : Tree} {t : T} (h : x ∈ arc t) :
    x = edge t ⟨x.val t, x.property.1 t⟩ := by
  ext s
  by_cases he : s = t
  · subst s
    rw [edge_self]
  rw [edge_other he]
  by_cases hs : s ≤ t
  · simp only [(x.property.2.2 s t (lt_of_le_of_ne hs he)).resolve_left h.1, vertex,
      principal_apply, hs, ↓reduceIte]
  · have hz : x.val s = 0 := by
      by_contra hn
      have hts := (((x.property.2.1 s t).resolve_left hn).resolve_left h.1).resolve_left hs
      exact h.2 ((x.property.2.2 t s (lt_of_le_of_ne hts (Ne.symm he))).resolve_left hn)
    simp only [hz, vertex, principal_apply, hs, ↓reduceIte]

private def roundVertex (x : Tree) : Space := by
  classical
  refine ⟨fun t ↦ decide (1/2 < x.val t), ?_, ?_⟩
  · intro s t hs ht
    simp only [decide_eq_true_eq] at hs ht
    exact ((x.property.2.1 s t).resolve_left (by linarith)).resolve_left (by linarith)
  · intro s t ht h
    rcases h.eq_or_lt with rfl | h
    · exact ht
    simp only [decide_eq_true_eq] at ht ⊢
    rw [(x.property.2.2 s t h).resolve_left (by linarith)]
    norm_num

private theorem cases_tree (x : Tree) :
    x = vertex (roundVertex x) ∨ ∃ t, x ∈ arc t := by
  by_cases h : ∃ t, x ∈ arc t
  · exact Or.inr h
  left
  ext t
  have ht : x.val t = 0 ∨ x.val t = 1 := by
    by_cases hz : x.val t = 0
    · exact Or.inl hz
    exact Or.inr (by_contra fun hn ↦ h ⟨t, hz, hn⟩)
  rcases ht with ht | ht <;> norm_num [vertex, roundVertex, ht]

private theorem principal_in {U : Set Space} (ho : IsOpen U)
    {b : Space} (hb : b ∈ U) (he : (⟨fun _ ↦ false, by simp [IsChainDown]⟩ : Space) ∉ U) :
    ∃ t, b.val t = true ∧ principal t ∈ U := by
  classical
  obtain ⟨S, hS⟩ := exists_cyl_subset ho hb
  let A := {t ∈ (S : Set T) | b.val t = true}
  have hne : A.Nonempty := by
    by_contra hn
    apply he
    apply hS
    intro t ht
    exact (Bool.eq_false_iff.mpr fun h ↦ hn ⟨t, ht, h⟩).symm
  obtain ⟨t, ht, hmax⟩ := ((S.finite_toSet).sep _).exists_maximal hne
  refine ⟨t, ht.2, hS ?_⟩
  intro u hu
  by_cases h : u ≤ t
  · rw [(principal_apply _ _).mpr h, b.property.2 _ _ ht.2 h]
  · have hb' : b.val u ≠ true := fun hh ↦
      h (hmax (show u ∈ A from ⟨hu, hh⟩) ((b.property.1 _ _ hh ht.2).resolve_left h))
    rw [Bool.eq_false_iff.mpr (mt (principal_apply _ _).mp h), Bool.eq_false_iff.mpr hb']

private def root : Space := ⟨fun _ ↦ false, by simp [IsChainDown]⟩

private theorem clopen_root {U : Set Tree} (ho : IsClopen U) (he : vertex root ∉ U) :
    U = ∅ := by
  have hzero (t : T) (r : I) (hr : edge t r ∈ U) : vertex (strictPrincipal t) ∈ U := by
    rw [← edge_zero]
    rcases isClopen_iff.mp (ho.preimage (edge_cont t)) with h | h
    · exact (notMem_empty r (h ▸ (show r ∈ edge t ⁻¹' U from hr))).elim
    exact show (0 : I) ∈ edge t ⁻¹' U from h.symm ▸ mem_univ _
  apply eq_empty_of_forall_notMem
  intro x hx
  have hv : ∃ b, vertex b ∈ U := by
    rcases cases_tree x with hh | ⟨t, ht⟩
    · exact ⟨_, hh ▸ hx⟩
    · exact ⟨_, hzero t _ ((on_arc ht) ▸ hx)⟩
  obtain ⟨b, hb⟩ := hv
  have hopen := ho.isOpen.preimage vertex_emb.continuous
  obtain ⟨t, _, ht⟩ := principal_in hopen (b := b) hb he
  obtain ⟨m, hm, hmin⟩ := exists_min_le
    (D := {s | s ≤ t ∧ vertex (principal s) ∈ U}) (fun _ h ↦ h.1) ⟨t, le_rfl, ht⟩
  obtain ⟨s, hs, hs'⟩ := principal_in hopen (b := strictPrincipal m)
    (hzero m 1 (by rw [edge_one]; exact hm.2)) he
  obtain ⟨hsm, hne⟩ := (strictPrincipal_apply m s).mp hs
  exact hne (le_antisymm hsm (hmin s ⟨hsm.trans hm.1, hs'⟩))

theorem connected : PreconnectedSpace Tree := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  by_cases h : vertex root ∈ U
  · exact Or.inr (compl_empty_iff.mp (clopen_root hU.compl (not_not.mpr h)))
  exact Or.inl (clopen_root hU h)



private theorem round_eq (b : Space) : roundVertex (vertex b) = b := by
  ext s
  cases h : b.val s <;> norm_num [roundVertex, vertex, h]

private theorem round_cont (b : Space) : ContinuousAt roundVertex (vertex b) := by
  apply (IsInducing.subtypeVal (t := {f | IsChainDown f})).continuousAt_iff.mpr
  apply continuousAt_pi.mpr
  intro t
  have hc : Continuous (fun x : Tree ↦ x.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  change Tendsto (fun x : Tree ↦ (roundVertex x).val t) _ _
  simp only [Function.comp_apply, round_eq]
  apply tendsto_nhds_of_eventually_eq
  cases h : b.val t
  · filter_upwards [hc.continuousAt (gt_mem_nhds
      (show (vertex b).val t < 1/2 by norm_num [vertex, h]))] with x hx
    exact decide_eq_false (not_lt.mpr (le_of_lt hx))
  · filter_upwards [hc.continuousAt (lt_mem_nhds
      (show (vertex b).val t > 1/2 by norm_num [vertex, h]))] with x hx
    exact decide_eq_true hx

private theorem rounds {x : Tree} {t : T} (h : x ∈ arc t) :
    roundVertex x ∈ ({principal t, strictPrincipal t} : Set Space) := by
  rw [on_arc h]
  by_cases hr : 1/2 < x.val t
  · left
    ext s
    by_cases he : s = t
    · subst s
      exact (decide_eq_true
        (show 1/2 < (edge t ⟨x.val t, x.property.1 t⟩).val t by rwa [edge_self])).trans
        ((principal_apply t t).mpr le_rfl).symm
    cases hs : (principal t).val s <;> norm_num [roundVertex, edge_other he, vertex, hs]
  · right
    apply Subtype.ext
    funext s
    by_cases he : s = t
    · subst s
      exact (decide_eq_false
        (show ¬1/2 < (edge t ⟨x.val t, x.property.1 t⟩).val t by rwa [edge_self])).trans
        (Bool.eq_false_iff.mpr fun he ↦ ((strictPrincipal_apply _ _).mp he).2 rfl).symm
    rw [← principal_eq_strictPrincipal_of_ne he]
    cases hs : (principal t).val s <;> norm_num [roundVertex, edge_other he, vertex, hs]


variable {A : Type} {S : Set Tree}

private theorem vertex_refine (hS : IsOpen S) (U : A → Set S) (ho : ∀ a, IsOpen (U a))
    (hc : ⋃ a, U a = univ) :
    ∃ V : A → Set S, (∀ a, IsOpen (V a)) ∧ LocallyFinite V ∧ (∀ a, V a ⊆ U a) ∧
      ∀ x : S, x.val = vertex (roundVertex x.val) → x ∈ ⋃ a, V a := by
  let D := vertex ⁻¹' S
  let g : D → S := fun b ↦ ⟨vertex b.val, b.property⟩
  have hg : Continuous g := (vertex_emb.continuous.comp continuous_subtypeVal).subtype_mk _
  have : ParacompactSpace D := vertices_paracompact.out D
  obtain ⟨R, hro, hrc, hrl, hru⟩ := precise_refinement (fun a ↦ g ⁻¹' U a)
    (fun a ↦ (ho a).preimage hg) (by rw [← preimage_iUnion, hc, preimage_univ])
  let f : S → Space := roundVertex ∘ Subtype.val
  let V := fun a ↦ U a ∩ interior (f ⁻¹' (Subtype.val '' R a))
  have hf (x : S) (hx : x.val = vertex (roundVertex x.val)) : ContinuousAt f x := by
    have h : ContinuousAt roundVertex x.val := by
      simpa only [← hx] using round_cont (roundVertex x.val)
    exact h.comp continuous_subtypeVal.continuousAt
  have hd (x : S) (hx : x.val = vertex (roundVertex x.val)) : f x ∈ D :=
    show vertex (roundVertex x.val) ∈ S by rw [← hx]; exact x.property
  refine ⟨V, fun a ↦ (ho a).inter isOpen_interior, ?_, fun _ ↦ inter_subset_left, ?_⟩
  · intro x
    rcases cases_tree x.val with hx | ⟨t, ht⟩
    · obtain ⟨s, hs, hfin⟩ := hrl ⟨f x, hd x hx⟩
      have hdOpen : IsOpen D := hS.preimage vertex_emb.continuous
      obtain ⟨B, hBs, hBo, hb⟩ := mem_nhds_iff.mp hs
      have hB := (hdOpen.isOpenMap_subtypeVal B hBo).mem_nhds (mem_image_of_mem _ hb)
      refine ⟨f ⁻¹' (Subtype.val '' B), hf x hx hB, hfin.subset ?_⟩
      rintro a ⟨y, hy, hy'⟩
      obtain ⟨b, hb, he⟩ := (show y ∈ f ⁻¹' (Subtype.val '' R a) from interior_subset hy.2)
      have hh : b.val ∈ Subtype.val '' B := by rw [he]; exact hy'
      obtain ⟨c, hc, hcb⟩ := hh
      exact ⟨b, hb, hBs (Subtype.val_injective hcb ▸ hc)⟩
    · let K := (Subtype.val : D → Space) ⁻¹' {principal t, strictPrincipal t}
      have hK : K.Finite := ((finite_singleton _).insert _).preimage
        Subtype.val_injective.injOn
      refine ⟨Subtype.val ⁻¹' arc t, continuous_subtypeVal.continuousAt
        ((arc_open t).mem_nhds ht), (hK.biUnion fun b _ ↦ hrl.point_finite b).subset ?_⟩
      rintro a ⟨y, hy, hy'⟩
      obtain ⟨b, hb, he⟩ := (show y ∈ f ⁻¹' (Subtype.val '' R a) from interior_subset hy.2)
      refine mem_iUnion₂.mpr ⟨b, ?_, hb⟩
      change b.val ∈ ({principal t, strictPrincipal t} : Set Space)
      rw [he]
      exact rounds hy'
  · intro x hx
    let b : D := ⟨f x, hd x hx⟩
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show b ∈ ⋃ a, R a by rw [hrc]; exact mem_univ _)
    have he : g b = x := Subtype.ext hx.symm
    refine mem_iUnion.mpr ⟨a, he ▸ (show g b ∈ U a from hru a ha), mem_interior_iff_mem_nhds.mpr ?_⟩
    have hdOpen : IsOpen D := hS.preimage vertex_emb.continuous
    exact hf x hx ((hdOpen.isOpenMap_subtypeVal _ (hro a)).mem_nhds (mem_image_of_mem _ ha))

private def piece (S : Set Tree) (t : T) : Set S := Subtype.val ⁻¹' arc t

private theorem piece_open (t : T) : IsOpen (piece S t) :=
  (arc_open t).preimage continuous_subtypeVal

private theorem one_arc {x : Tree} {t u : T} (h : x ∈ arc t) (hu : x ∈ arc u) : t = u := by
  by_contra hn
  have he := congrArg (fun y : Tree ↦ y.val u) (on_arc h)
  change x.val u = _ at he
  rw [edge_other (Ne.symm hn)] at he
  unfold vertex at he
  dsimp only at he
  split at he
  · exact hu.2 he
  · exact hu.1 he

private theorem arc_refine (t : T) (U : A → Set S) (ho : ∀ a, IsOpen (U a))
    (hc : ⋃ a, U a = univ) :
    ∃ V : A → Set S, (∀ a, IsOpen (V a)) ∧ LocallyFinite V ∧
      (∀ a, V a ⊆ U a ∩ piece S t) ∧ piece S t ⊆ ⋃ a, V a := by
  let D : Set S := Subtype.val ⁻¹' range (edge t)
  have hd : IsClosed D :=
    (isCompact_range (edge_cont t)).isClosed.preimage continuous_subtypeVal
  have hsub : piece S t ⊆ D := fun x h ↦ ⟨_, (on_arc h).symm⟩
  let e : D → I := fun x ↦ ⟨x.val.val.val t, x.val.val.property.1 t⟩
  have he : Continuous e :=
    ((continuous_apply t).comp
      (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_subtypeVal))).subtype_mk _
  have heq : edge t ∘ e = Subtype.val ∘ (Subtype.val : D → S) := by
    funext x
    obtain ⟨r, hr⟩ := (show x.val.val ∈ range (edge t) from x.property)
    have hh : e x = r := Subtype.ext (show x.val.val.val t = r.val by rw [← hr, edge_self])
    exact (congrArg (edge t) hh).trans hr
  have emb : IsEmbedding e := IsEmbedding.of_comp he (edge_cont t)
    (by rw [heq]; exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  have : MetrizableSpace D := emb.metrizableSpace
  let := metrizableSpaceMetric D
  obtain ⟨R, hro, hrc, hrl, hru⟩ := precise_refinement
    (fun a ↦ (Subtype.val : D → S) ⁻¹' U a)
    (fun a ↦ (ho a).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  choose B hBo hB using fun a ↦ isOpen_induced_iff.mp (hro a)
  refine ⟨fun a ↦ B a ∩ piece S t, fun a ↦ (hBo a).inter (piece_open _), ?_, ?_, ?_⟩
  · intro x
    by_cases hx : x ∈ D
    · obtain ⟨s, hs, hfin⟩ := hrl ⟨x, hx⟩
      rw [IsInducing.subtypeVal.nhds_eq_comap] at hs
      obtain ⟨N, hn, hNs⟩ := mem_comap.mp hs
      refine ⟨N, hn, hfin.subset ?_⟩
      rintro a ⟨y, ⟨hy, hy'⟩, hn'⟩
      exact ⟨⟨y, hsub hy'⟩, (hB a) ▸ (show (⟨y, hsub hy'⟩ : D) ∈ Subtype.val ⁻¹' B a from hy),
        hNs hn'⟩
    · refine ⟨Dᶜ, hd.isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
      rintro a ⟨y, hy, hn⟩
      exact (hn (hsub hy.2)).elim
  · rintro a x ⟨hx, hh⟩
    exact ⟨hru a (show (⟨x, hsub hh⟩ : D) ∈ R a by rw [← hB]; exact hx), hh⟩
  · intro x hx
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show (⟨x, hsub hx⟩ : D) ∈ ⋃ a, R a by
      rw [hrc]; exact mem_univ _)
    rw [← hB] at ha
    exact mem_iUnion.mpr ⟨a, ha, hx⟩


/-- At a vertex only finitely many edges meeting a given closed remainder
can enter a sufficiently small neighbourhood. -/
private theorem active_finite (O : Set S) (ho : IsOpen O)
    (hv : ∀ x : S, x.val = vertex (roundVertex x.val) → x ∈ O) (x : S) :
    ∃ N ∈ 𝓝 x, {t | ¬piece S t ⊆ O ∧ (piece S t ∩ N).Nonempty}.Finite := by
  rcases cases_tree x.val with hx | ⟨t, ht⟩
  · obtain ⟨G, hg, he⟩ := isOpen_induced_iff.mp ho
    obtain ⟨B, hb, hb'⟩ := isOpen_induced_iff.mp hg
    have hxb : x.val.val ∈ B := by
      change x ∈ Subtype.val ⁻¹' (Subtype.val ⁻¹' B)
      rw [hb', he]
      exact hv x hx
    obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hb x.val.val hxb
    let N := {y : S | ∀ i ∈ F, y.val.val i ∈ u i}
    have hn : N ∈ 𝓝 x := by
      have heq : N = ⋂ i ∈ F, {y : S | y.val.val i ∈ u i} := by ext; simp only [mem_ofPred_eq,
          mem_iInter, N]
      rw [heq]
      exact (biInter_mem F.finite_toSet).mpr fun i hi ↦
        ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal)).continuousAt
          ((hu i hi).1.mem_nhds (hu i hi).2)
    refine ⟨N, hn, F.finite_toSet.subset ?_⟩
    rintro t ⟨hnot, y, hy, hyN⟩
    by_contra ht
    apply hnot
    intro z hz
    rw [← he, ← hb']
    apply hsub
    intro i hi
    have hne : i ≠ t := fun h ↦ ht (h ▸ hi)
    have heq : z.val.val i = y.val.val i := by
      rw [on_arc (show z.val ∈ arc t from hz), on_arc (show y.val ∈ arc t from hy),
        edge_other hne, edge_other hne]
    rw [heq]
    exact hyN i hi
  · refine ⟨piece S t, (piece_open t).mem_nhds ht, (finite_singleton t).subset ?_⟩
    rintro u ⟨_, y, hy, hy'⟩
    exact one_arc hy hy'

private theorem refine_open (hS : IsOpen S) : ParacompactSpace S := by
  classical
  constructor
  intro A U ho hc
  obtain ⟨V, hVo, hVl, hVu, hVc⟩ := vertex_refine hS U ho hc
  choose W hWo hWl hWu hWc using fun t ↦ arc_refine t U ho hc
  let O := ⋃ a, V a
  let R := fun a ↦ V a ∪ ⋃ t, ⋃ (_ : ¬piece S t ⊆ O), W t a
  refine ⟨A, R, fun a ↦ (hVo a).union (isOpen_iUnion fun t ↦
    isOpen_iUnion fun _ ↦ hWo t a), ?_, ?_, fun a ↦ ⟨a, union_subset (hVu a)
      (iUnion₂_subset fun t _ ↦ (hWu t a).trans inter_subset_left)⟩⟩
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ O
    · obtain ⟨a, ha⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨a, Or.inl ha⟩
    obtain ⟨t, ht⟩ := (cases_tree x.val).resolve_left (mt (hVc x) hx)
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hWc t ht)
    exact mem_iUnion.mpr ⟨a, Or.inr (mem_iUnion₂.mpr ⟨t, fun h ↦ hx (h ht), ha⟩)⟩
  · intro x
    obtain ⟨N, hn, hf⟩ := active_finite O (isOpen_iUnion hVo) hVc x
    obtain ⟨M, hm, hfin⟩ := hVl x
    choose L hl hfl using fun t ↦ hWl t x
    let K := {t | ¬piece S t ⊆ O ∧ (piece S t ∩ N).Nonempty}
    refine ⟨M ∩ N ∩ ⋂ t ∈ K, L t, inter_mem (inter_mem hm hn)
      ((biInter_mem hf).mpr fun t _ ↦ hl t),
      (hfin.union (hf.biUnion fun t _ ↦ hfl t)).subset ?_⟩
    rintro a ⟨y, hy, ⟨hym, hyn⟩, hyl⟩
    rcases hy with hy | hy
    · exact Or.inl ⟨y, hy, hym⟩
    obtain ⟨t, ht, hyt⟩ := mem_iUnion₂.mp hy
    have htk : t ∈ K := ⟨ht, y, (hWu t a hyt).2, hyn⟩
    exact Or.inr (mem_iUnion₂.mpr ⟨t, htk, y, hyt, mem_iInter₂.mp hyl t htk⟩)

/-- Filling the edges preserves hereditary paracompactness. -/
theorem hereditary : HereditarilyParacompactSpace Tree :=
  TodorcevicCorsonCompactHereditary.hereditarilyParacompact_of_open_paracompact
    fun _ ↦ refine_open

private theorem separates (x : Tree) :
    ∃ C : Set T, C.Countable ∧ ∀ y : Tree, (∀ t ∈ C, y.val t = x.val t) → y = x := by
  classical
  rcases cases_tree x with hx | ⟨t, ht⟩
  · let b := roundVertex x
    let D := {t | b.val t = true}
    have hd : D.Countable := chain_countable fun s hs t ht ↦ b.property.1 s t hs ht
    have hcut : ∃ E : Set T, E.Finite ∧ (∀ t ∈ E, t ∉ D) ∧
        ∀ u, u ∉ D → (∀ t ∈ D, t ≤ u) → ∃ s ∈ E, s ≤ u := by
      rcases v_cases b with hb | ⟨t, hb⟩ | ⟨p, hp⟩
      · refine ⟨{base}, finite_singleton _, ?_, fun u _ _ ↦ ⟨base, rfl, root_le u⟩⟩
        rintro _ rfl
        simp only [hb, blank, Bool.false_eq_true, ofPred_false, mem_empty_iff_false,
            not_false_eq_true, D]
      · refine ⟨{leftChild t, rightChild t}, (finite_singleton _).insert _, ?_, ?_⟩
        · rintro s (rfl | rfl)
          · simpa [D, hb, principal_apply] using (lt_leftChild t).not_ge
          · simpa [D, hb, principal_apply] using (lt_rightChild t).not_ge
        intro u hu h
        have ht : t ∈ D := by simp only [hb, principal_apply, mem_ofPred_eq, Std.le_refl, D]
        rcases lt_imp_left_or_right_le (lt_of_le_of_ne (h t ht) (by rintro rfl; exact hu ht))
          with hl | hr
        · exact ⟨_, Or.inl rfl, hl⟩
        · exact ⟨_, Or.inr rfl, hr⟩
      · have hdp (t : T) : t ∈ D ↔ p.val t = true := by simp only [hp, path, mem_ofPred_eq, D]
        by_cases hu : ∃ u, ∀ t ∈ D, t ≤ u
        · obtain ⟨u, hu⟩ := hu
          obtain ⟨w, hw, hw', he, hle⟩ := exists_lub_of_upperBound (x := p)
            (fun t ht ↦ hu t ((hdp t).mpr ht))
          refine ⟨{w}, finite_singleton _, ?_, fun s _ h ↦
            ⟨w, rfl, hle s (fun t ht ↦ h t ((hdp t).mpr ht))⟩⟩
          rintro _ rfl
          rw [hdp, he, FirstCountableCorsonNonEberlein.strictPrincipal_apply]
          exact lt_irrefl _
        exact ⟨∅, finite_empty, by simp, fun u _ h ↦ (hu ⟨u, h⟩).elim⟩
    obtain ⟨E, hf, he, hcut⟩ := hcut
    have hval (t) : x.val t = if t ∈ D then 1 else 0 := by
      have hxb : x = vertex b := hx
      rw [hxb]
      simp only [vertex, mem_ofPred_eq, D]
    refine ⟨D ∪ E, hd.union hf.countable, fun y h ↦ ?_⟩
    ext u
    by_cases hu : u ∈ D
    · exact h u (.inl hu)
    rw [hval, ite_eq_right hu]
    by_contra hn
    have hub (t) (ht : t ∈ D) : t ≤ u := by
      have hty : y.val t = 1 := by rw [h t (.inl ht), hval, ite_eq_left ht]
      have hne : y.val t ≠ 0 := by simp only [hty, ne_eq, one_ne_zero, not_false_eq_true]
      exact (((y.property.2.1 t u).resolve_left hne).resolve_left hn).resolve_right
        fun hle ↦ hu (b.property.2 _ _ ht hle)
    obtain ⟨s, hs, hsu⟩ := hcut u hu hub
    have hsz : y.val s = 0 := by rw [h s (.inr hs), hval, ite_eq_right (he s hs)]
    rcases hsu.eq_or_lt with rfl | hlt
    · exact hn hsz
    exact zero_ne_one (hsz.symm.trans ((y.property.2.2 s u hlt).resolve_left hn))
  · refine ⟨{t}, finite_singleton t |>.countable, fun y h ↦ ?_⟩
    have he := h t rfl
    have hy : y ∈ arc t := ⟨he.symm ▸ ht.1, he.symm ▸ ht.2⟩
    exact (on_arc hy).trans ((congrArg (edge t) (Subtype.ext he)).trans (on_arc ht).symm)

/-- Each point is determined by a countable set of coordinates. -/
theorem first_countable : FirstCountableTopology Tree := by
  apply firstCountableTopology_of_regularSpace_of_isGδ_closure _
    (fun _ ↦ ⟨univ, univ_mem, isCompact_univ.isCountablyCompact⟩)
  intro x
  obtain ⟨C, hc, h⟩ := separates x
  have he : closure {x} = ⋂ t ∈ C, {y : Tree | y.val t = x.val t} := by
    rw [isClosed_singleton.closure_eq]
    ext y
    simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
    exact ⟨by rintro rfl _ _; rfl, h y⟩
  rw [he]
  exact IsGδ.biInter hc fun t _ ↦
    IsGδ.preimage ((continuous_apply t).comp continuous_subtypeVal) isClosed_singleton.isGδ

/-- The open edges form an uncountable disjoint family. -/
theorem not_chain_condition :
    ¬(∀ S : Set (Set Tree), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  have hn (t : T) : (arc t).Nonempty := by
    refine ⟨edge t ⟨1/2, by norm_num⟩, ?_⟩
    simp only [arc, mem_ofPred_eq, edge_self]
    norm_num
  have hinj : Injective arc := by
    intro t u he
    obtain ⟨x, hx⟩ := hn t
    exact one_arc hx (he ▸ hx)
  have hr : (range arc).Countable := by
    apply h
    · rintro _ ⟨t, rfl⟩
      exact ⟨arc_open t, hn t⟩
    · rintro _ ⟨t, rfl⟩ _ ⟨u, rfl⟩ hne
      exact disjoint_left.mpr fun _ ht hu ↦ hne (congrArg arc (one_arc ht hu))
  have : Countable T := Set.countable_univ_iff.mp (by simpa using hr.preimage hinj)
  have : MetrizableSpace (T → Bool) := inferInstance
  exact FirstCountableCorsonNonEberlein.not_metrizableSpace
    (IsEmbedding.subtypeVal (p := IsPath)).metrizableSpace

open FrontierMined

/-- The filled tree witnesses TBE-OP-5002. -/
theorem op5002 :
    CompactHausdorffRowMUA4x007HereditarilyParacompactAndNotEberleinCompactAnHE82895 :=
  ⟨Tree, inferInstance, inferInstance, connected, corson, not_eberlein, hereditary, inferInstance⟩

/-- The same tree witnesses TBE-OP-5005. -/
theorem op5005 :
    CompactHausdorffRowMUA4x010CompletelyNormalAndNotEberleinCompactAndCorsonH2C8EDE := by
  have := hereditary
  exact ⟨Tree, inferInstance, inferInstance,
    CompactHausdorff.hereditarilyParacompact_t2_completelyNormal,
    connected, corson, not_eberlein, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CorsonTree

end
end _Consolidated_002

-- Source: LargeSequentialProfiles.lean
section _Consolidated_003

open Set Topology TopologicalSpace Cardinal
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.LargeSequentialProfiles

open CompactHausdorff FrontierMined OrdinalCombinatorics

private theorem small {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [PerfectlyNormalSpace X] : CardinalityAtMostContinuum X := by
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum

/-- Opposing implications for TBE-OP-4844, triple 7 in the compact monograph. -/
public theorem split :
    (Diamond → ChFrontier43NotCardLeCAndSeqCompactAndHsep) ∧
    (SetTheory.MartinsAxiomKappa (aleph 1) → ¬ ChFrontier43NotCardLeCAndSeqCompactAndHsep) := by
  constructor
  · intro h
    obtain ⟨X, t, hc, ht, _, hh, _, hq, hb⟩ := Fedorchuk.exists_large_seqCompact h
    exact ⟨X, t, hc, ht, hb, hq, hh⟩
  · rintro h ⟨X, _, _, _, hb, _, _⟩
    have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
    exact hb small

end TopologyByExample.OpenProblems.Solutions.LargeSequentialProfiles

end _Consolidated_003

-- Source: SlowRay.lean
section _Consolidated_004

/-!
# The Higson compactification of the discrete ray

Take the closure of the evaluation map for all interval-valued functions with successive
differences tending to zero. This adapts the graph construction of Lucas Wiman for 5269.
Clopens have eventually constant traces, but no injective sequence converges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace Function
open scoped Uniformity OnePoint

namespace TopologyByExample.OpenProblems.Solutions.SlowRay

/-- A real sequence whose steps tend to zero. -/
def Slow (f : ℕ → ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, |f (n + 1) - f n| < ε

/-- The coordinates of the compactification. -/
abbrev Coord := {f : ℕ → unitInterval // Slow fun n ↦ f n}

/-- Evaluate all coordinates simultaneously. -/
def ev (n : ℕ) (f : Coord) : unitInterval := f.val n

/-- The compactification of the discrete ray. -/
abbrev Space := ↥(closure (range ev))

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isClosed_closure.isCompact

/-- The natural numbers in the compactification. -/
def ray (n : ℕ) : Space := ⟨ev n, subset_closure (mem_range_self n)⟩

/-- The ray is dense by construction. -/
theorem dense_ray : DenseRange ray := by
  intro x
  rw [closure_subtype]
  rw [← range_comp]
  exact x.property

instance : SeparableSpace Space := ⟨range ray, countable_range _, dense_ray⟩

/-- Uniform continuity on the compactification forces slow steps along the ray. -/
theorem slow_trace {g : Space → ℝ} (hg : Continuous g) : Slow (g ∘ ray) := by
  have h : Tendsto (fun n ↦ (ray (n + 1), ray n)) atTop (𝓤 Space) := by
    rw [uniformity_subtype, tendsto_comap_iff, Pi.uniformity, tendsto_iInf]
    intro f
    rw [tendsto_comap_iff, Metric.uniformity_basis_dist.tendsto_right_iff]
    intro ε hε
    simpa only [mem_ofPred_eq, comp_apply, Subtype.dist_eq, Real.dist_eq, ray, ev] using
      f.property ε hε
  have hh := (show Tendsto _ _ _ from CompactSpace.uniformContinuous_of_continuous hg).comp h
  rw [Metric.uniformity_basis_dist.tendsto_right_iff] at hh
  simpa only [mem_ofPred_eq, Slow, comp_apply, Real.dist_eq] using hh

/-- Extend a bounded slow function by the corresponding projection. -/
theorem extend_slow {f : ℕ → ℝ} (hf : Slow f) (hb : ∀ n, f n ∈ Icc 0 1) :
    ∃ g : Space → ℝ, Continuous g ∧ ∀ n, g (ray n) = f n := by
  let i : Coord := ⟨fun n ↦ ⟨f n, hb n⟩, hf⟩
  exact ⟨fun x ↦ (x.val i : ℝ), continuous_subtypeVal.comp
    ((continuous_apply i).comp continuous_subtypeVal), fun _ ↦ rfl⟩

private theorem sup_step {f : ℕ → ℕ → ℝ} (hb : ∀ j n, f j n ∈ Icc 0 1)
    {a b : ℕ} {ε : ℝ} (h : ∀ j, |f j a - f j b| ≤ ε) :
    (⨆ j, f j a) ≤ (⨆ j, f j b) + ε := by
  apply ciSup_le
  intro j
  have hj := le_ciSup (f := fun i ↦ f i b) (show BddAbove _ from
    ⟨1, forall_mem_range.mpr fun i ↦ (hb i b).2⟩) j
  exact (sub_le_iff_le_add'.mp (abs_le.mp (h j)).2).trans (by gcongr)

/-- A countable supremum remains slow when the step bounds vanish uniformly in the tail. -/
theorem slow_sup {f : ℕ → ℕ → ℝ} (hb : ∀ j n, f j n ∈ Icc 0 1)
    (hs : ∀ j, Slow (f j)) (hu : ∀ j n, |f j (n + 1) - f j n| ≤ 1 / ((j : ℝ) + 1)) :
    Slow (fun n ↦ ⨆ j, f j n) := by
  intro ε hε
  obtain ⟨J, hJ⟩ := eventually_atTop.1
    (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (half_pos hε)))
  have hsmall := (finite_Iio J).eventually_all.mpr
    fun j _ ↦ hs j _ (half_pos hε)
  filter_upwards [hsmall] with n hn
  have h (j : ℕ) : |f j (n + 1) - f j n| ≤ ε / 2 := by
    rcases lt_or_ge j J with hj | hj
    · exact (hn j hj).le
    · exact (hu j n).trans (hJ j hj).le
  refine lt_of_le_of_lt (abs_sub_le_iff.mpr ⟨?_, ?_⟩) (half_lt_self hε)
  · exact sub_le_iff_le_add'.mpr (sup_step hb h)
  · exact sub_le_iff_le_add'.mpr (sup_step hb (fun j ↦ by rw [abs_sub_comm]; exact h j))

private theorem sup_extend {f : ℕ → ℕ → ℝ} (hb : ∀ j n, f j n ∈ Icc 0 1)
    (hs : ∀ j, Slow (f j)) (hu : ∀ j n, |f j (n + 1) - f j n| ≤ 1 / ((j : ℝ) + 1)) :
    ∃ g : Space → ℝ, Continuous g ∧ (∀ j n, f j n ≤ g (ray n)) ∧
      (∀ n, (∀ j, f j n = 0) → g (ray n) = 0) := by
  have hle (j n : ℕ) : f j n ≤ ⨆ i, f i n :=
    le_ciSup (show BddAbove (range fun i ↦ f i n) from
      ⟨1, forall_mem_range.mpr fun i ↦ (hb i n).2⟩) j
  obtain ⟨g, hg, he⟩ := extend_slow (slow_sup hb hs hu) fun n ↦
    ⟨(hb 0 n).1.trans (hle 0 n), ciSup_le fun j ↦ (hb j n).2⟩
  exact ⟨g, hg, fun j n ↦ by rw [he]; exact hle j n, fun n hn ↦ by simp only [he, hn, ciSup_const]⟩

private def tent (a : ℕ → ℕ) (j n : ℕ) : ℝ :=
  max 0 (1 - |(n : ℝ) - a ((2 * j) ^ 2)| / (j + 1))

private theorem tent_zero {a : ℕ → ℕ} {j n : ℕ}
    (h : j + 1 + a ((2 * j) ^ 2) ≤ n ∨ j + 1 + n ≤ a ((2 * j) ^ 2)) : tent a j n = 0 := by
  apply max_eq_left
  rw [sub_nonpos, le_div_iff₀ (by positivity), one_mul, le_abs]
  rcases h with h | h
  · left
    rw [le_sub_iff_add_le]
    exact_mod_cast h
  · right
    rw [neg_sub, le_sub_iff_add_le]
    exact_mod_cast h

private theorem tent_step (a : ℕ → ℕ) (j n : ℕ) :
    |tent a j (n + 1) - tent a j n| ≤ 1 / ((j : ℝ) + 1) := by
  unfold tent
  refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le (by rw [sub_self, abs_zero]; positivity) ?_)
  rw [sub_sub_sub_cancel_left, ← sub_div, abs_div, abs_of_pos (show 0 < (j : ℝ) + 1 by positivity)]
  apply div_le_div_of_nonneg_right _ (by positivity)
  refine (abs_abs_sub_abs_le _ _).trans ?_
  rw [sub_sub_sub_cancel_right, Nat.cast_add, Nat.cast_one]
  simp only [sub_add_cancel_left, abs_neg, abs_one, Std.le_refl]

private theorem no_increasing {a : ℕ → ℕ} (ha : StrictMono a) {x : Space}
    (ht : Tendsto (ray ∘ a) atTop (𝓝 x)) : False := by
  have hb (j n : ℕ) : tent a j n ∈ Icc 0 1 :=
    ⟨le_max_left _ _, max_le zero_le_one (sub_le_self _ (by positivity))⟩
  have hs (j : ℕ) : Slow (tent a j) := by
    intro ε hε
    filter_upwards [eventually_ge_atTop (j + 1 + a ((2 * j) ^ 2))] with n hn
    rw [tent_zero (.inl (Nat.le_succ_of_le hn)), tent_zero (.inl hn)]
    simpa only [sub_self, abs_zero]
  obtain ⟨g, hg, hle, hz⟩ := sup_extend hb hs (tent_step a)
  have h := (hg.tendsto x).comp ht
  have he : 1 ≤ g x := by
    apply ge_of_tendsto (h.comp (tendsto_atTop_mono (f := id)
      (g := fun j : ℕ ↦ (2 * j) ^ 2) (fun j ↦ by dsimp only [id_eq]; nlinarith) tendsto_id))
    exact Eventually.of_forall fun j ↦ by
      have hj := hle j (a ((2 * j) ^ 2))
      unfold tent at hj
      rw [sub_self, abs_zero, zero_div, sub_zero, max_eq_right zero_le_one] at hj
      exact hj
  have ho : g x = 0 := by
    apply tendsto_nhds_unique (h.comp (tendsto_atTop_mono (f := id)
      (g := fun i : ℕ ↦ (2 * i + 1) ^ 2) (fun i ↦ by dsimp only [id_eq]; nlinarith) tendsto_id))
    apply tendsto_const_nhds.congr'
    refine Eventually.of_forall fun i ↦ (hz _ fun j ↦ tent_zero ?_).symm
    rcases le_or_gt j i with hji | hji
    · left
      exact (ha.add_le_nat _ _).trans (ha.monotone (by dsimp only; nlinarith))
    · right
      exact (ha.add_le_nat _ _).trans (ha.monotone (by dsimp only; nlinarith))
  linarith

private theorem separate_sequence {x : ℕ → Space} {p : Space} (hi : Injective x)
    (hp : ∀ n, x n ≠ p) (ht : Tendsto x atTop (𝓝 p)) :
    ∃ u : Space → ℝ, Continuous u ∧ (∀ j, 0 < u (x (2 * j))) ∧
      ∀ j, u (x (2 * j + 1)) < 0 := by
  let e : OnePoint ℕ → Space := OnePoint.rec p x
  have he : Continuous e := (OnePoint.continuous_iff_from_nat _).mpr ht
  have hin : Injective e := by
    intro a b
    induction a using OnePoint.rec <;> induction b using OnePoint.rec
    · exact fun _ ↦ rfl
    · exact fun h ↦ ((hp _) h.symm).elim
    · exact fun h ↦ ((hp _) h).elim
    · exact fun h ↦ congrArg OnePoint.some (hi h)
  let v : ℕ → ℝ := fun n ↦ if n % 2 = 0 then 1 / ((n : ℝ) + 1) else -(1 / ((n : ℝ) + 1))
  have hv : Tendsto v atTop (𝓝 0) := by
    apply tendsto_iff_dist_tendsto_zero.mpr
    convert tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ) using 1
    ext n
    rw [Real.dist_eq, sub_zero]
    unfold v
    split <;> simp only [abs_neg, abs_of_pos (show 0 < 1 / ((n : ℝ) + 1) by positivity)]
  let w : C(OnePoint ℕ, ℝ) :=
    ⟨OnePoint.rec 0 v, by rw [OnePoint.continuous_iff_from_nat]; exact hv⟩
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension (he.isClosedEmbedding hin) w
  have heq (n : ℕ) : g (x n) = v n := ContinuousMap.congr_fun hg (n : OnePoint ℕ)
  refine ⟨g, g.continuous, fun j ↦ ?_, fun j ↦ ?_⟩
  · rw [heq, show v (2 * j) = 1 / ((↑(2 * j : ℕ) : ℝ) + 1) from ite_eq_left (by omega)]
    positivity
  · rw [heq, show v (2 * j + 1) = -(1 / ((↑(2 * j + 1 : ℕ) : ℝ) + 1)) from ite_eq_right (by omega)]
    exact neg_neg_of_pos (by positivity)

private theorem truncate {b : ℕ → ℝ} (hb : ∀ n, b n ∈ Icc 0 1) (hs : Slow b) (j : ℕ) :
    ∃ f : ℕ → ℝ, (∀ n, f n ∈ Icc 0 1) ∧ Slow f ∧
      (∀ n, |f (n + 1) - f n| ≤ 1 / ((j : ℝ) + 1)) ∧ (∀ n, f n ≤ b n) ∧ f =ᶠ[atTop] b := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hs (1 / ((j : ℝ) + 1)) (by positivity))
  let d (n : ℕ) : ℝ := ((n : ℝ) - N) / ((j : ℝ) + 1)
  let f (n : ℕ) := min (b n) (max 0 (d n))
  have he : f =ᶠ[atTop] b := by
    filter_upwards [eventually_ge_atTop (N + j + 1)] with n hn
    apply min_eq_left
    refine (hb n).2.trans (le_max_of_le_right ?_)
    unfold d
    rw [le_div_iff₀ (by positivity), one_mul, le_sub_iff_add_le]
    exact_mod_cast (show j + 1 + N ≤ n by omega)
  refine ⟨f, fun n ↦ ⟨le_min (hb n).1 (le_max_left _ _),
    (min_le_left _ _).trans (hb n).2⟩, ?_, ?_, fun _ ↦ min_le_left _ _, he⟩
  · intro ε hε
    filter_upwards [hs ε hε, he, (tendsto_add_atTop_nat 1).eventually he] with n hn h1 h2
    change f (n + 1) = b (n + 1) at h2
    rwa [h1, h2]
  · intro n
    by_cases hn : N ≤ n
    · refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le (hN n hn).le ?_)
      refine (abs_max_sub_max_le_max _ _ _ _).trans
        (max_le (by rw [sub_self, abs_zero]; positivity) ?_)
      unfold d
      rw [← sub_div, sub_sub_sub_cancel_right, Nat.cast_add, Nat.cast_one,
        add_sub_cancel_left, abs_of_pos (by positivity)]
    · have hz (m : ℕ) (hm : m ≤ N) : f m = 0 := by
        have hd : d m ≤ 0 := div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr
          (by exact_mod_cast hm)) (by positivity)
        unfold f
        rw [max_eq_left hd, min_eq_right (hb m).1]
      rw [hz n (by omega), hz (n + 1) (by omega), sub_self, abs_zero]
      positivity

private theorem no_remainder {x : ℕ → Space} {p : Space} (hi : Injective x)
    (hp : ∀ n, x n ≠ p) (hr : ∀ n, x n ∉ range ray) (ht : Tendsto x atTop (𝓝 p)) :
    False := by
  obtain ⟨u, hu, he, ho⟩ := separate_sequence hi hp ht
  have hsep (j : ℕ) : Disjoint {z | u z ≤ 0} {x (2 * j)} :=
    disjoint_singleton_right.mpr (not_le.mpr (he j))
  choose b hb0 hb1 hb using fun j ↦ exists_continuous_zero_one_of_isClosed
    (isClosed_le hu continuous_const) isClosed_singleton (hsep j)
  choose f hf hs hd hle heq using fun j ↦ truncate (fun n ↦ hb j (ray n))
    (slow_trace (b j).continuous) j
  obtain ⟨g, hg, hge, hz⟩ := sup_extend hf hs hd
  have h := (hg.tendsto p).comp ht
  have h1 : 1 ≤ g p := by
    apply ge_of_tendsto (h.comp (tendsto_atTop_mono (f := id)
      (g := fun j : ℕ ↦ 2 * j) (fun j ↦ by dsimp only [id_eq]; omega) tendsto_id))
    refine Eventually.of_forall fun j ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.mp (heq j)
    have hcl := ((finite_Iio N).image ray).isClosed.isOpen_compl.inter_closure
      (t := range ray) (a := x (2 * j))
      ⟨fun hm ↦ hr _ (image_subset_range _ _ hm), dense_ray _⟩
    have hsub : (ray '' Iio N)ᶜ ∩ range ray ⊆ {z | b j z ≤ g z} := by
      rintro _ ⟨hn, n, rfl⟩
      have hn' : N ≤ n := not_lt.mp fun hl ↦ hn ⟨n, hl, rfl⟩
      exact (show f j n = b j (ray n) from hN n hn').ge.trans (hge j n)
    have hval : b j (x (2 * j)) ≤ g (x (2 * j)) :=
      closure_minimal hsub (isClosed_le (b j).continuous hg) hcl
    rwa [show b j (x (2 * j)) = 1 from hb1 j (mem_singleton _)] at hval
  have h0 : g p = 0 := by
    apply tendsto_nhds_unique (h.comp (tendsto_atTop_mono (f := id)
      (g := fun j : ℕ ↦ 2 * j + 1) (fun j ↦ by dsimp only [id_eq]; omega) tendsto_id))
    apply tendsto_const_nhds.congr'
    refine Eventually.of_forall fun j ↦ Eq.symm ?_
    have hcl := (isOpen_lt hu (continuous_const (y := 0))).inter_closure
      (t := range ray) (a := x (2 * j + 1)) ⟨ho j, dense_ray _⟩
    suffices {z | u z < 0} ∩ range ray ⊆ {z | g z = 0} from
      closure_minimal this (isClosed_eq hg continuous_const) hcl
    rintro _ ⟨hn, n, rfl⟩
    exact hz n fun i ↦ le_antisymm ((hle i n).trans
      (show b i (ray n) = 0 from hb0 i (le_of_lt hn)).le) (hf i n).1
  linarith

/-- No injective sequence converges, even in the remainder. -/
theorem no_sequence : ¬ HasNontrivialConvergentSequence Space := by
  rintro ⟨x, p, hi, ht⟩
  by_cases h : ∃ᶠ n in atTop, x n ∈ range ray
  · obtain ⟨φ, hφ, hmem⟩ := extraction_of_frequently_atTop h
    choose a ha using hmem
    have hia : Injective a := fun i j hij ↦ hφ.injective (hi (by rw [← ha, ← ha, hij]))
    obtain ⟨ψ, hψ, hm⟩ := strictMono_subseq_of_tendsto_atTop
      (show Tendsto a atTop atTop by simpa only [Nat.cofinite_eq_atTop] using hia.tendsto_cofinite)
    apply no_increasing hm (x := p)
    exact ((ht.comp hφ.tendsto_atTop).comp hψ.tendsto_atTop).congr'
      (Eventually.of_forall fun i ↦ (ha (ψ i)).symm)
  · have hne : ∀ᶠ n in atTop, x n ≠ p := by
      rw [← Nat.cofinite_eq_atTop]
      exact hi.tendsto_cofinite.eventually (show ∀ᶠ y in cofinite, y ≠ p from
        by simp [Filter.eventually_cofinite])
    obtain ⟨φ, hφ, ha⟩ := extraction_of_frequently_atTop
      (hne.and (not_frequently.mp h)).frequently
    exact no_remainder (hi.comp hφ.injective) (fun n ↦ (ha n).1) (fun n ↦ (ha n).2)
      (ht.comp hφ.tendsto_atTop)

/-- Clopen traces stabilize. A clopen neighbourhood basis at a cluster point would therefore
make the whole ray converge. -/
theorem not_zeroDimensional : ¬ ZeroDimensionalSpace Space := by
  intro h
  obtain ⟨p, hp⟩ := exists_clusterPt_of_compactSpace (map ray atTop)
  change MapClusterPt p atTop ray at hp
  apply no_increasing strictMono_id (x := p)
  apply tendsto_nhds.mpr
  intro U hU hpU
  obtain ⟨V, hV, hpV, hVU⟩ := exists_isClopen_mem_of_isOpen hU hpU
  have hs := slow_trace (hV.continuous_indicator (continuous_const (y := (1 : ℝ))))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hs 1 zero_lt_one)
  obtain ⟨M, hM, hm⟩ := frequently_atTop.mp (hp.frequently (hV.isOpen.mem_nhds hpV)) N
  refine mem_of_superset (Ici_mem_atTop M) fun n hn ↦ hVU ?_
  change ray n ∈ V
  induction n, hn using Nat.le_induction with
  | base => exact hm
  | succ n hn ih =>
    by_contra hout
    have he := hN n (hM.trans hn)
    simp only [comp_apply, hout, not_false_eq_true, indicator_of_notMem, ih, indicator_of_mem,
        zero_sub, abs_neg, abs_one, lt_self_iff_false] at he

open FrontierMined

/-- TBE-OP-5006, the separable version. -/
theorem op5006 :
    CompactHausdorffRowMUA3x011SeparableAndNotHasNontrivialConvergentSequenceHE26D13 :=
  ⟨Space, inferInstance, inferInstance, no_sequence, inferInstance, inferInstance,
    not_zeroDimensional⟩

/-- TBE-OP-4998, the countable chain condition version. -/
theorem op4998 :
    CompactHausdorffRowMUA3x003CountableChainConditionAndNotHasNontrivialConvH737D2F :=
  ⟨Space, inferInstance, inferInstance, countableChainCondition_of_separableSpace,
    no_sequence, inferInstance, not_zeroDimensional⟩

end TopologyByExample.OpenProblems.Solutions.SlowRay

end
end _Consolidated_004

-- Source: SmallTightProfiles.lean
section _Consolidated_005

open Set Topology TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.SmallTightProfiles

open CompactHausdorff

/-- The topological input from the small T-algebra models. -/
@[expose] public def Seed : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
    CardinalityAtMostContinuum X ∧ CountablyTightSpace X ∧ ¬ SeqCompactSpace X ∧
    ZeroDimensionalSpace X ∧ SeparableSpace X

open Cardinal FrontierMined

/-- The input from a binary T-algebra of height ω₁. The branch coding, not
the size of the Boolean algebra, is what bounds the cardinality. -/
@[expose] public def BranchModel (hs : Bool) : Prop :=
  2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 ∧
  ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ Infinite X ∧
    Nonempty (X ↪ (OmegaOne → Bool)) ∧ ZeroDimensionalSpace X ∧ SeparableSpace X ∧
    CountablyTightSpace X ∧ ¬ HasNontrivialConvergentSequence X ∧
    (hs = true → HereditarilySeparableSpace X)

/-- Cardinal reduction and the positive sides for TBE-OP-4522 and TBE-OP-4836. -/
public theorem branch_reduction {hs : Bool} (h : BranchModel hs) :
    Seed ∧ ChFrontier02CardLeCAndCountTightAndNotSeqCompact ∧
      (hs = true → ChFrontier35CardLeCAndNotSeqCompactAndHsep) := by
  obtain ⟨hp, X, t, hc, ht, hi, ⟨e⟩, hz, hs, hct, hn, hh⟩ := h
  have hcard : CardinalityAtMostContinuum X := by
    apply (Cardinal.mk_le_of_injective e.injective).trans
    simpa only [OmegaOne, mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const,
        lift_eq_id, id_eq, mk_toType, Ordinal.card_omega] using hp.le
  have hns : ¬ SeqCompactSpace X := fun _ ↦
    hn (seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr hi))
  exact ⟨⟨X, t, hc, ht, hcard, hct, hns, hz, hs⟩, ⟨X, t, hc, ht, hcard, hct, hns⟩,
    fun he ↦ ⟨X, t, hc, ht, hcard, hns, hh he⟩⟩

/-- The opposite side for both questions, in particular under CH. -/
public theorem exclude (h : 2 ^ (ℵ₁ : Cardinal.{0}) ≠ 𝔠) :
    ¬ ChFrontier02CardLeCAndCountTightAndNotSeqCompact ∧
      ¬ ChFrontier35CardLeCAndNotSeqCompactAndHsep := by
  constructor
  · rintro ⟨X, _, _, _, hx, _, hn⟩
    exact hn (not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact h hx)
  · rintro ⟨X, _, _, _, hx, hn, _⟩
    exact hn (not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact h hx)

end TopologyByExample.OpenProblems.Solutions.SmallTightProfiles

end _Consolidated_005

-- Source: TbeOp4521.lean
section _Consolidated_006

/-!
# TBE-OP-4521: compact Hausdorff ccc completely normal spaces of uncountable tightness

TBE-OP-4521 (`ChFrontier01CccAndNotCountTightAndT5`, Compact Hausdorff Study minimal unresolved
size-3 triple #1) asks whether there exists a compact Hausdorff, completely normal (`T₅`) space
satisfying the countable chain condition whose tightness is uncountable.

The answer depends on set theory, and this file packages a `SplitByConsistentHypotheses`
certificate backed by Model 6 (`MA(ℵ₁) + NSV`) and Model 1 (`L` / `CH`):

* **Positive under `MA(ℵ₁) ∧ ExistsNSVTower` (`of_maAlephOne_and_nsv`):** the Nyikos–Soukup–
  Veličković one-point compactification `NsvGammaNCompact.Space` is compact Hausdorff, separable
  (hence ccc), completely normal, and not countably tight.
* **Negative under `¬ (2^{ℵ₁} = 𝔠)`, in particular under `CH` (`not_of_ch`):** by Šapirovskiĭ's
  regular-open bound and Arhangel'skiĭ's free-sequence theorem
  (`CompactHausdorff.not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight`),
  every compact Hausdorff ccc completely normal space is countably tight whenever `2^{ℵ₁} ≠ 𝔠`.
* Both hypotheses are certified consistent with ZFC as closed first-order sentences faithful at the
  ambient universe `ZFSet.{0}` (`model6MAAndNSVConsistentWithZFC` and `chIndependentOfZFC`).

As for every `SplitByConsistentHypotheses` bundle, this certifies that the statement follows in
Lean from one ZFC-consistent hypothesis and fails under another; it is not a proof that a
set-theoretic sentence expressing the statement is independent of ZFC (see
`TopologyByExample.Forcing.Certificates.Basic`).

## Main results

* `of_maAlephOne_and_nsv`:
  `MartinsAxiomKappa (Cardinal.aleph 1) ∧ OrdinalCombinatorics.ExistsNSVTower →
    ChFrontier01CccAndNotCountTightAndT5`.
* `not_of_not_powerAleph1EqContinuum` and `not_of_ch`.
* `split`: `SplitByConsistentHypotheses ChFrontier01CccAndNotCountTightAndT5`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4521

open Cardinal TopologyByExample.Forcing TopologyByExample.SetTheory
open TopologyByExample.OrdinalCombinatorics TopologyByExample.OpenProblems.FrontierMined

/-- Under `MA(ℵ₁) ∧ ExistsNSVTower`, the NSV compactification `NsvGammaNCompact.Space` is compact
Hausdorff, separable (hence ccc), completely normal, and not countably tight. -/
theorem of_maAlephOne_and_nsv
    (h : MartinsAxiomKappa (Cardinal.aleph 1) ∧ ExistsNSVTower) :
    ChFrontier01CccAndNotCountTightAndT5 := by
  let X := NsvGammaNCompact.Space h.1 h.2
  have : CompactSpace X := NsvGammaNCompact.compactSpace h.1 h.2
  have : T2Space X := NsvGammaNCompact.t2Space h.1 h.2
  have : TopologicalSpace.SeparableSpace X := NsvGammaNCompact.separableSpace h.1 h.2
  have : CompletelyNormalSpace X := NsvGammaNCompact.completelyNormalSpace h.1 h.2
  refine ⟨X, inferInstance, inferInstance, inferInstance, ?_,
    NsvGammaNCompact.not_countablyTightSpace h.1 h.2, inferInstance⟩
  intro S hS hdisj
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense X
  have hpick : ∀ s : S, ∃ d ∈ D, d ∈ s.val := fun s => by
    obtain ⟨hopen, hne⟩ := hS s.val s.property
    obtain ⟨d, hds, hdD⟩ := hDdense.inter_open_nonempty s.val hopen hne
    exact ⟨d, hdD, hds⟩
  let f : S → D := fun s => ⟨(hpick s).choose, (hpick s).choose_spec.1⟩
  have hf : Function.Injective f := by
    intro s₁ s₂ hEq
    by_contra hne
    have hdis := hdisj s₁.property s₂.property (fun h => hne (Subtype.ext h))
    have h1 : (f s₁).val ∈ s₁.val := (hpick s₁).choose_spec.2
    have h2 : (f s₂).val ∈ s₂.val := (hpick s₂).choose_spec.2
    rw [← hEq] at h2
    exact Set.disjoint_left.mp hdis h1 h2
  have : Countable D := hDcnt.to_subtype
  exact Set.countable_coe_iff.mp hf.countable

/-- Under `2^{ℵ₁} ≠ 𝔠`, every compact Hausdorff ccc completely normal space is countably tight, so
TBE-OP-4521 fails. -/
theorem not_of_not_powerAleph1EqContinuum
    (h : ¬ (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    ¬ ChFrontier01CccAndNotCountTightAndT5 := by
  rintro ⟨X, _, _, _, hccc, hnt, _⟩
  exact hnt
    (CompactHausdorff.not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight
      hccc h)

/-- Under `CH`, `2^{ℵ₁} > ℵ₁ = 𝔠`, so TBE-OP-4521 fails. -/
theorem not_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ ChFrontier01CccAndNotCountTightAndT5 := by
  refine not_of_not_powerAleph1EqContinuum fun heq => ?_
  have hlt : Cardinal.aleph 1 < (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) :=
    Cardinal.cantor (Cardinal.aleph 1)
  rw [heq, hCH] at hlt
  exact lt_irrefl _ hlt

/-- TBE-OP-4521 (`ChFrontier01CccAndNotCountTightAndT5`) holds under `MA(ℵ₁) ∧ ExistsNSVTower`
(certified by Model 6) and fails under `CH` (certified by Model 1). This is not a proof that a
set-theoretic sentence expressing the statement is independent of ZFC, nor that Lean leaves it
undecided. -/
def split : SplitByConsistentHypotheses ChFrontier01CccAndNotCountTightAndT5 where
  pos := MartinsAxiomKappa (Cardinal.aleph 1) ∧ ExistsNSVTower
  neg := Cardinal.continuum.{0} = Cardinal.aleph 1
  posConsistent := model6MAAndNSVConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := of_maAlephOne_and_nsv
  not_of_neg := not_of_ch

end TopologyByExample.OpenProblems.Solutions.TbeOp4521

end
end _Consolidated_006

-- Source: CompactRadiality.lean
section _Consolidated_007

/-!
# Radiality of completely normal compacta under separation hypotheses

Use the model properties of Dow and Tall, Lemma 2.7 and Theorem 4.5.
The countable expansion argument is inspired by the super-density lemma of
Nyikos, Shapirovskii, Szentmiklóssy and Veličković. The model construction is external.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.CompactHausdorff

variable {X : Type} [TopologicalSpace X]

/-- The compact-set formulation of the expansion property used below.
In a completely normal compactum apply collectionwise Hausdorffness in the
open complement of the accumulation points of the discrete family. Normality
there lets one shrink the disjoint expansion to a locally finite one. -/
def CompactExpansion (X : Type) [TopologicalSpace X] : Prop :=
  ∀ {I : Type} (_ : #I ≤ ℵ₁) (d : I → X),
    (∀ i, ∃ U : Set X, IsOpen U ∧ d i ∈ U ∧ ∀ j, d j ∈ U → j = i) →
    ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ d i ∈ V i) ∧
      ∀ K : Set X, IsCompact K → Disjoint K (closure (range d)) →
        {i | (V i ∩ K).Nonempty}.Finite

variable [CompactSpace X] [T2Space X] {A : Set X} {x : X}

/-- Every infinite closed part of the closure meets the closure of a countable sample. -/
private theorem sample (he : CompactExpansion X) {F : Set X} (hc : IsClosed F)
    (hs : F ⊆ closure A) (hi : F.Infinite) :
    ∃ B ⊆ A, B.Countable ∧ (F ∩ closure B).Nonempty := by
  classical
  have := hi.to_subtype
  obtain ⟨e, h⟩ := exists_topology_isEmbedding_nat F
  let d : ℕ → X := Subtype.val ∘ e
  have hd : IsEmbedding d := IsEmbedding.subtypeVal.comp h
  have hd' : ∀ i, ∃ U : Set X, IsOpen U ∧ d i ∈ U ∧ ∀ j, d j ∈ U → j = i := by
    intro i
    obtain ⟨U, ho, hu⟩ := hd.isInducing.isOpen_iff.mp (isOpen_discrete ({i} : Set ℕ))
    refine ⟨U, ho, show i ∈ d ⁻¹' U from hu.symm ▸ mem_singleton i, fun j hj ↦ ?_⟩
    exact show j ∈ ({i} : Set ℕ) from hu ▸ (show j ∈ d ⁻¹' U from hj)
  obtain ⟨V, hv, hk⟩ := he (by simp only [mk_eq_aleph0, aleph0_le_aleph]) d hd'
  choose a ha using fun i ↦ mem_closure_iff.mp (hs (e i).property) (V i) (hv i).1 (hv i).2
  refine ⟨range a, range_subset_iff.mpr fun i ↦ (ha i).2, countable_range a, ?_⟩
  by_contra hn
  have hf := hk (closure (range a)) isClosed_closure.isCompact
    (disjoint_left.mpr fun _ hy hz ↦ hn ⟨_, closure_minimal
      (range_subset_iff.mpr fun i ↦ (e i).property) hc hz, hy⟩)
  exact infinite_univ (hf.subset fun i _ ↦ ⟨a i, (ha i).1, subset_closure (mem_range_self i)⟩)

omit [T2Space X] in
/-- Compactness turns a family of closed tests isolating a point into convergence. -/
private theorem test_limit {I : Type} [LinearOrder I] [Nonempty I]
    (C : I → Set X) (hc : ∀ i, IsClosed (C i)) (f : I → X) (hf : ∀ i, f i ∈ A)
    (ht : ∀ i j, i ≤ j → f j ∈ C i)
    (hs : ∀ y ∈ closure A, (∀ i, y ∈ C i) → y = x) : Tendsto f atTop (𝓝 x) := by
  classical
  rw [tendsto_nhds]
  intro U ho hx
  have hk := (isClosed_closure (s := A) |>.inter ho.isClosed_compl).isCompact
  obtain ⟨t, h⟩ := hk.elim_finite_subcover (fun i ↦ (C i)ᶜ)
    (fun i ↦ (hc i).isOpen_compl) (by
      rintro y ⟨hy, hn⟩
      by_contra hm
      exact hn ((hs y hy fun i ↦ by
        by_contra hi
        exact hm (mem_iUnion.mpr ⟨i, hi⟩)).symm ▸ hx))
  obtain ⟨b, hb⟩ := t.finite_toSet.bddAbove
  filter_upwards [eventually_ge_atTop b] with j hj
  by_contra hn
  obtain ⟨i, hi, hn'⟩ := mem_iUnion₂.mp (h ⟨subset_closure (hf j), hn⟩)
  exact hn' (ht i j ((hb hi).trans hj))

private theorem hit (he : CompactExpansion X) (hx : x ∈ closure A)
    (hn : ∀ B ⊆ A, B.Countable → x ∉ closure B)
    {I : Type} [Countable I] (C : I → Set X) (hc : ∀ i, IsClosed (C i))
    (hm : ∀ i, C i ∈ 𝓝 x) :
    ∃ B ⊆ A, B.Countable ∧ ∃ y ∈ closure B, ∀ i, y ∈ C i := by
  classical
  let F := closure A ∩ ⋂ i, C i
  have hf : IsClosed F := isClosed_closure.inter (isClosed_iInter hc)
  by_cases hi : F.Infinite
  · obtain ⟨B, hb, hbc, y, hy, hy'⟩ := sample he hf inter_subset_left hi
    exact ⟨B, hb, hbc, y, hy', mem_iInter.mp hy.2⟩
  have ho : (F \ {x})ᶜ ∈ 𝓝 x :=
    ((not_infinite.mp hi).sdiff.isClosed.isOpen_compl).mem_nhds (by simp)
  obtain ⟨K, hk, hkc, hks⟩ := exists_mem_nhds_isClosed_subset ho
  have step (t : Finset I) : ∃ a ∈ A, a ∈ K ∩ ⋂ i ∈ t, C i := by
    have ht : K ∩ ⋂ i ∈ t, C i ∈ 𝓝 x :=
      inter_mem hk ((biInter_finset_mem _).mpr fun i _ ↦ hm i)
    exact (mem_closure_iff_nhds.mp hx _ ht).imp fun _ h ↦ h.symm
  choose a ha ha' using step
  obtain ⟨y, ⟨hy, hyk⟩, hyc⟩ :=
    (isClosed_closure (s := range a) |>.inter hkc).isCompact.inter_iInter_nonempty C hc
      fun t ↦ ⟨a t, ⟨subset_closure (mem_range_self t), (ha' t).1⟩, (ha' t).2⟩
  have hs : range a ⊆ A := range_subset_iff.mpr ha
  have hne : y ≠ x := fun h ↦ hn _ hs (countable_range a) (h ▸ hy)
  exact (hks hyk ⟨⟨closure_mono hs hy, hyc⟩, hne⟩).elim

private abbrev Pick (A : Set X) (x : X) :=
  {p : X × Set X × Set X // p.2.1 ⊆ A ∧ p.2.1.Countable ∧ p.1 ∈ closure p.2.1 ∧
    IsOpen p.2.2 ∧ p.1 ∈ p.2.2 ∧ x ∉ closure p.2.2}

/-- A countable closed cover missing the point forces countable adherence. -/
private theorem no_countable_cover (he : CompactExpansion X) (hx : x ∈ closure A)
    (hn : ∀ B ⊆ A, B.Countable → x ∉ closure B)
    {I : Type} [Countable I] (K : I → Set X) (hk : ∀ i, IsClosed (K i))
    (hm : ∀ i, x ∉ K i) (ha : A ⊆ ⋃ i, K i) : False := by
  classical
  choose C hc hcc hcs using fun i ↦
    exists_mem_nhds_isClosed_subset ((hk i).isOpen_compl.mem_nhds (hm i))
  have step (i : OmegaOne) (g : ∀ j, j < i → Pick A x) :
      ∃ p : Pick A x, (∀ k, p.val.1 ∈ C k) ∧
        ∀ j (h : j < i), p.val.1 ∉ (g j h).val.2.2 ∧ (g j h).val.1 ∉ p.val.2.2 := by
    have := (OmegaOne.countable_Iio i).to_subtype
    let B := ⋃ j : Iio i, (g j j.property).val.2.1
    have hb : x ∉ closure B := hn _ (iUnion_subset fun j ↦ (g j j.property).property.1)
      (countable_iUnion fun j ↦ (g j j.property).property.2.1)
    obtain ⟨T, ht, htc, hts⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hb)
    choose V hv hvc hvs using fun j : Iio i ↦ exists_mem_nhds_isClosed_subset
      (isClosed_closure.isOpen_compl.mem_nhds (g j j.property).property.2.2.2.2.2)
    let W : I ⊕ Iio i → Set X := Sum.elim (fun k ↦ C k ∩ T) (fun j ↦ V j ∩ T)
    have hw : ∀ k, IsClosed (W k) := by
      rintro (k | j)
      · exact (hcc k).inter htc
      · exact (hvc j).inter htc
    have hw' : ∀ k, W k ∈ 𝓝 x := by
      rintro (k | j)
      · exact inter_mem (hc k) ht
      · exact inter_mem (hv j) ht
    obtain ⟨S, hs, hsc, y, hy, hyw⟩ := hit he hx hn W hw hw'
    have hyt : y ∈ T := by
      by_cases h : Nonempty (I ⊕ Iio i)
      · obtain ⟨k | j⟩ := h
        · exact (hyw (.inl k)).2
        · exact (hyw (.inr j)).2
      · have := not_nonempty_iff.mp h
        obtain ⟨z, _, hz⟩ := mem_closure_iff.mp hx univ isOpen_univ trivial
        obtain ⟨k, _⟩ := mem_iUnion.mp (ha hz)
        exact isEmptyElim (Sum.inl k : I ⊕ Iio i)
    have hyx : y ≠ x := fun h ↦ hn _ hs hsc (h ▸ hy)
    obtain ⟨U, hu, hyu, hus⟩ := normal_exists_closure_subset
      (isClosed_singleton (x := y)) ((isClosed_singleton (x := x)).union
        (isClosed_closure (s := B))).isOpen_compl
      (singleton_subset_iff.mpr (not_or.mpr ⟨hyx, hts hyt⟩))
    refine ⟨⟨(y, S, U), hs, hsc, hy, hu, hyu rfl, fun h ↦ hus h (.inl rfl)⟩,
      fun k ↦ (hyw (.inl k)).1, fun j h ↦ ⟨fun h' ↦ hvs ⟨j,h⟩
        (hyw (.inr ⟨j,h⟩)).1 (subset_closure h'), ?_⟩⟩
    exact fun h' ↦ hus (subset_closure h') (.inr (closure_mono
      (subset_iUnion (fun j : Iio i ↦ (g j j.property).val.2.1) ⟨j,h⟩)
      (g j h).property.2.2.1))
  choose pickNext hnext using step
  let p := (wellFounded_lt (α := OmegaOne)).fix pickNext
  have hp (i : OmegaOne) : (∀ k, (p i).val.1 ∈ C k) ∧
      ∀ j, j < i → (p i).val.1 ∉ (p j).val.2.2 ∧ (p j).val.1 ∉ (p i).val.2.2 := by
    have h := hnext i (fun j _ ↦ p j)
    rwa [show pickNext i (fun j _ ↦ p j) = p i from (WellFounded.fix_eq _ _ _).symm] at h
  let d := fun i ↦ (p i).val.1
  have hd : ∀ i, ∃ U : Set X, IsOpen U ∧ d i ∈ U ∧ ∀ j, d j ∈ U → j = i := by
    intro i
    refine ⟨_, (p i).property.2.2.2.1, (p i).property.2.2.2.2.1, fun j hj ↦ ?_⟩
    exact le_antisymm (le_of_not_gt fun h ↦ ((hp j).2 i h).1 hj)
      (le_of_not_gt fun h ↦ ((hp i).2 j h).2 hj)
  obtain ⟨V, hv, hfin⟩ := he (by simp [OmegaOne]) d hd
  have hcnt := countable_iUnion fun k ↦ (hfin (K k) (hk k).isCompact
    (disjoint_left.mpr fun _ hy hz ↦ hcs k (closure_minimal
      (range_subset_iff.mpr fun i ↦ (hp i).1 k) (hcc k) hz) hy)).countable
  apply not_countable_univ (α := OmegaOne)
  apply hcnt.mono
  intro i _
  obtain ⟨a, hav, haa⟩ := mem_closure_iff.mp
    (closure_mono (p i).property.1 (p i).property.2.2.1) (V i) (hv i).1 (hv i).2
  obtain ⟨k, hak⟩ := mem_iUnion.mp (ha haa)
  exact mem_iUnion.mpr ⟨k, a, hav, hak⟩

/-- The conclusion of Lemma 2.7 needed for countable samples, stated on their closures. -/
def CountableSampleLimits (X : Type) [TopologicalSpace X] : Prop :=
  ∀ B : Set X, B.Countable → closure B ⊆ seqClosure B

/-- Completely normal compacta are radial under two consequences of the
Dow–Tall model properties. -/
theorem radial_of_expansion (he : CompactExpansion X) (hl : CountableSampleLimits X) :
    RadialSpace X := by
  classical
  apply RadialSpace.of_net.{0, 0}
  intro A x hx
  by_cases h : ∃ B ⊆ A, B.Countable ∧ x ∈ closure B
  · obtain ⟨B, hb, hc, hm⟩ := h
    obtain ⟨f, hf, ht⟩ := hl B hc hm
    exact ⟨ℕ, inferInstance, inferInstance, inferInstance, f, fun i ↦ hb (hf i), ht⟩
  push Not at h
  let P : Set (Set (Set X)) := {s | (∀ a ∈ s, a ⊆ A ∧ x ∉ closure a) ∧ x ∈ closure (⋃₀ s)}
  have hne : P.Nonempty := by
    refine ⟨(fun a ↦ {a}) '' A, ?_, ?_⟩
    · rintro _ ⟨a, ha, rfl⟩
      exact ⟨singleton_subset_iff.mpr ha, h _ (singleton_subset_iff.mpr ha) (countable_singleton _)⟩
    · exact closure_mono (fun a ha ↦ mem_sUnion.mpr ⟨{a}, mem_image_of_mem _ ha, rfl⟩) hx
  let sizes := (fun t : Set (Set X) ↦ #t) '' P
  obtain ⟨s, hs, heq⟩ := wellFounded_lt.min_mem sizes (hne.image _)
  have hmin (t) (ht : t ∈ P) : #s ≤ #t := by
    change #s = _ at heq
    rw [heq]
    exact WellFoundedLT.min_le (mem_image_of_mem (fun t : Set (Set X) ↦ #t) ht)
  let B := ⋃₀ s
  have hb : B ⊆ A := sUnion_subset fun a ha ↦ (hs.1 a ha).1
  have hn : ∀ D ⊆ B, D.Countable → x ∉ closure D := fun D hd ↦ h D (hd.trans hb)
  have hunc : ¬ s.Countable := by
    intro hc
    have := hc.to_subtype
    apply no_countable_cover he hs.2 hn (fun i : s ↦ closure i.val)
      (fun _ ↦ isClosed_closure) (fun i ↦ (hs.1 i i.property).2)
    intro y hy
    obtain ⟨a, ha, hy⟩ := mem_sUnion.mp hy
    exact mem_iUnion.mpr ⟨⟨a, ha⟩, subset_closure hy⟩
  have hinf : ℵ₀ < #s := lt_of_not_ge (fun hle ↦ hunc (le_aleph0_iff_set_countable.mp hle))
  let I := (#s).ord.ToType
  have hi : #I = #s := by simp only [mk_toType, card_ord, I]
  have : Nonempty I := Cardinal.mk_ne_zero_iff.mp (hi ▸ (aleph0_pos.trans hinf).ne')
  let e : I ≃ s := Classical.choice (Cardinal.eq.mp hi)
  have small (i : I) : #(Iic i) < #s := by
    have hio : #(Iio i) < #s := by simpa [I] using mk_Iio_lt i (by simp [I])
    rw [show Iic i = insert i (Iio i) by ext; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]]
    exact mk_insert_le.trans_lt (add_lt_of_lt hinf.le hio (one_lt_aleph0.trans hinf))
  let L (i : I) := ⋃₀ ((fun j ↦ (e j).val) '' Iic i)
  have hL (i : I) : x ∉ closure (L i) := by
    intro hm
    apply (mk_image_le.trans_lt (small i)).not_ge
    refine hmin _ ⟨?_, hm⟩
    rintro _ ⟨j, _, rfl⟩
    exact hs.1 _ (e j).property
  choose C hc hcc hcs using fun i ↦
    exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds (hL i))
  let F := closure B ∩ ⋂ i, C i
  have hfin : F.Finite := by
    by_contra hin
    obtain ⟨D, hd, hdc, y, hy, hyd⟩ := sample he (isClosed_closure.inter
      (isClosed_iInter hcc)) (inter_subset_left (t := ⋂ i, C i)) hin
    have hd' (z : D) : ∃ i, z.val ∈ (e i).val := by
      obtain ⟨a, ha, hz⟩ := mem_sUnion.mp (hd z.property)
      exact ⟨e.symm ⟨a, ha⟩, by simpa only [Equiv.apply_symm_apply] using hz⟩
    choose f hf using hd'
    by_cases hbd : BddAbove (range f)
    · obtain ⟨i, hi⟩ := hbd
      apply hcs i (mem_iInter.mp hy.2 i)
      apply closure_mono _ hyd
      intro z hz
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ (show f ⟨z,hz⟩ ∈ Iic i from
        hi (mem_range_self _)), hf ⟨z,hz⟩⟩
    have := hdc.to_subtype
    apply no_countable_cover he hs.2 hn (fun z ↦ closure (L (f z)))
      (fun _ ↦ isClosed_closure) (fun z ↦ hL (f z))
    intro z hz
    obtain ⟨a, ha, ha'⟩ := mem_sUnion.mp hz
    obtain ⟨i, hi⟩ := e.surjective ⟨a, ha⟩
    obtain ⟨_, ⟨w, rfl⟩, hw⟩ := not_bddAbove_iff.mp hbd i
    exact mem_iUnion.mpr ⟨w, subset_closure (mem_sUnion.mpr
      ⟨_, mem_image_of_mem _ (show i ∈ Iic (f w) from hw.le), by simpa only [hi] using ha'⟩)⟩
  obtain ⟨T, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset
    (show (F \ {x})ᶜ ∈ 𝓝 x from hfin.sdiff.isClosed.isOpen_compl.mem_nhds (by simp))
  let W (i : I) := C i ∩ T
  have hw (i : I) : ∃ z ∈ B, ∀ j ≤ i, z ∈ W j := by
    by_contra hno
    push Not at hno
    let a (j : I) := B \ W j
    apply (mk_image_le (f := a) |>.trans_lt (small i)).not_ge
    apply hmin (a '' Iic i)
    constructor
    · rintro _ ⟨j, _, rfl⟩
      exact ⟨sdiff_subset.trans hb, fun hm ↦
        (mem_closure_iff_nhds.mp hm _ (inter_mem (hc j) ht)).elim fun _ hz ↦ hz.2.2 hz.1⟩
    · apply closure_mono _ hs.2
      intro z hz
      obtain ⟨j, hj, hm⟩ := hno z hz
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem a hj, hz, hm⟩
  choose f hf hft using hw
  refine ⟨I, inferInstance, inferInstance, inferInstance, f, fun i ↦ hb (hf i),
    test_limit W (fun i ↦ (hcc i).inter htc) f hf (fun i j h ↦ hft j i h) ?_⟩
  intro y hy hyw
  obtain ⟨i⟩ := ‹Nonempty I›
  by_contra hne
  exact hts (hyw i).2 ⟨⟨hy, mem_iInter.mpr fun j ↦ (hyw j).1⟩, hne⟩

/-- The relevant instance of locally compact collectionwise Hausdorffness.
A discrete family of points in a compactum is closed discrete in the open
complement of its accumulation points. -/
def SeparatePoints (X : Type) [TopologicalSpace X] : Prop :=
  ∀ {I : Type} (_ : #I ≤ ℵ₁) (d : I → X),
    (∀ i, ∃ U : Set X, IsOpen U ∧ d i ∈ U ∧ ∀ j, d j ∈ U → j = i) →
    ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ d i ∈ V i) ∧
      Pairwise fun i j ↦ Disjoint (V i) (V j)

omit [CompactSpace X] [T2Space X] in
/-- Shrink the union of the disjoint expansion away from its exterior. -/
theorem expansion_of_separatePoints [CompletelyNormalSpace X] (h : SeparatePoints X) :
    CompactExpansion X := by
  classical
  intro I hi d hd
  obtain ⟨V, hv, hp⟩ := h hi d hd
  let T := (closure (range d) ∪ ⋃ i, V i)ᶜ
  have ht : Disjoint (closure (range d)) T :=
    disjoint_left.mpr fun _ hz hm ↦ hm (.inl hz)
  have ht' : Disjoint (range d) (closure T) := by
    apply disjoint_left.mpr
    rintro _ ⟨i, rfl⟩ hm
    obtain ⟨z, hz, hzt⟩ := mem_closure_iff.mp hm _ (hv i).1 (hv i).2
    exact hzt (.inr (mem_iUnion.mpr ⟨i, hz⟩))
  obtain ⟨U, hu, W, hw, hdw⟩ := Filter.disjoint_iff.mp (completely_normal ht ht')
  refine ⟨fun i ↦ V i ∩ interior U, fun i ↦ ⟨(hv i).1.inter isOpen_interior,
    (hv i).2, mem_interior_iff_mem_nhds.mpr
      (mem_nhdsSet_iff_forall.mp hu _ (mem_range_self i))⟩, ?_⟩
  intro K hk hdis
  have hs : K ∩ closure U ⊆ ⋃ i, V i := by
    rintro z ⟨hz, hzu⟩
    by_contra hn
    have hzt : z ∈ T := not_or.mpr ⟨disjoint_left.mp hdis hz, hn⟩
    obtain ⟨a, haw, hau⟩ :=
      mem_closure_iff_nhds.mp hzu W (mem_nhdsSet_iff_forall.mp hw z hzt)
    exact disjoint_left.mp hdw hau haw
  obtain ⟨t, ht⟩ := (hk.inter_right isClosed_closure).elim_finite_subcover V (fun i ↦ (hv i).1) hs
  apply t.finite_toSet.subset
  rintro i ⟨z, ⟨hz, hzu⟩, hzk⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (ht ⟨hzk, subset_closure (interior_subset hzu)⟩)
  have hij : i = j := Classical.byContradiction fun hn ↦ disjoint_left.mp (hp hn) hz hzj
  exact hij.symm ▸ hj

/-- In the model of Dow and Tall (2018), Theorem 4.5 gives separation
and Lemma 2.7 gives first countability of each separable closed subspace. -/
theorem radial_of_separable_firstCountable [CompletelyNormalSpace X] (he : SeparatePoints X)
    (hl : ∀ K : Set X, IsClosed K → SeparableSpace K → FirstCountableTopology K) :
    RadialSpace X := by
  apply radial_of_expansion (expansion_of_separatePoints he)
  intro B hb x hx
  let K := closure B
  let D := (Subtype.val : K → X) ⁻¹' B
  have hi : Subtype.val '' D = B := image_preimage_eq_of_subset (by
    rw [Subtype.range_val]
    exact subset_closure)
  have hd : Dense D := by
    intro y
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, hi]
    exact y.property
  have := hl K isClosed_closure ⟨D, hb.preimage Subtype.val_injective, hd⟩
  let y : K := ⟨x, hx⟩
  obtain ⟨f, hf, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure D (hd y)
  exact ⟨fun n ↦ (f n).val, hf, continuous_subtypeVal.continuousAt.tendsto.comp ht⟩

open OpenProblems.FrontierMined Ostaszewski

/-- Opposing implications for TBE-OP-1341. The second hypothesis packages only
the two topological consequences used in the proof, not a forcing certificate. -/
theorem radialitySplit :
    (OrdinalCombinatorics.Diamond → ChZfcBoundary03NotRadialAndT5) ∧
    ((∀ (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
      [CompletelyNormalSpace Y], SeparatePoints Y ∧
        ∀ K : Set Y, IsClosed K → SeparableSpace K → FirstCountableTopology K) →
      ¬ ChZfcBoundary03NotRadialAndT5) := by
  constructor
  · intro h
    exact ⟨OstaszewskiCompact h, inferInstance, compactSpace_ostaszewskiCompact h,
      t2Space_ostaszewskiCompact h, not_radialSpace_ostaszewskiCompact h,
      completelyNormalSpace_ostaszewskiCompact h⟩
  · rintro h ⟨Y, _, _, _, hn, _⟩
    exact hn (radial_of_separable_firstCountable (h Y).1 (h Y).2)

end TopologyByExample.CompactHausdorff

end
end _Consolidated_007



-- Source: TbeOp4633.lean
section _Consolidated_010

/-!
# TBE-OP-4633: compact Hausdorff ccc space with `πχ(X) < t(X)`

TBE-OP-4633 (`PolytopeChStrictPicharLtTightnessCcc`) asks whether there exists in ZFC a compact
Hausdorff space `X` with countable cellularity (`c(X) ≤ ℵ₀`) satisfying `πχ(X) < t(X)`.

This file proves the statement in ZFC (`proved`) using the Stone–Čech compactification
`βℕ = Ultrafilter ℕ`:

* `Ultrafilter ℕ` is compact Hausdorff and contains the countable dense set `range pure` of
  isolated points.
* Because `range pure` is countable and dense, every pairwise disjoint family of nonempty open
  subsets injects into `ℕ`, so `topCellularity (Ultrafilter ℕ) ≤ ℵ₀`.
* Because every nonempty open set contains `pure n` for some `n : ℕ` and `{pure n}` is open,
  `{ {pure n} | n : ℕ }` is a countable local `π`-base at every point `x : Ultrafilter ℕ`, so
  `topPiCharacter (Ultrafilter ℕ) ≤ ℵ₀`.
* By `not_countablyTight_ultrafilter_nat`, `Ultrafilter ℕ` is not countably tight, so
  `ℵ₀ < topTightness (Ultrafilter ℕ)`.

Hence `topPiCharacter (Ultrafilter ℕ) ≤ ℵ₀ < topTightness (Ultrafilter ℕ)`.

## Main results

* `topCellularity_ultrafilter_nat_le`: `topCellularity (Ultrafilter ℕ) ≤ ℵ₀`.
* `topPiCharacter_ultrafilter_nat_le`: `topPiCharacter (Ultrafilter ℕ) ≤ ℵ₀`.
* `proved`: `PolytopeChStrictPicharLtTightnessCcc`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4633

open Cardinal Set Topology
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.TbeOp4634

/-- `Ultrafilter ℕ` has countable cellularity because `range pure` is a countable dense subset. -/
theorem topCellularity_ultrafilter_nat_le :
    topCellularity (Ultrafilter ℕ) ≤ (ℵ₀ : Cardinal.{0}) := by
  classical
  refine csSup_le' ?_
  rintro κ ⟨𝒰, h𝒰, hdisj, rfl⟩
  have hex : ∀ U : 𝒰, ∃ n : ℕ, (pure n : Ultrafilter ℕ) ∈ U.val := fun U =>
    denseRange_pure.exists_mem_open (h𝒰 U.val U.property).1 (h𝒰 U.val U.property).2
  choose f hf using hex
  have hf_inj : Function.Injective f := by
    intro U V hUV
    by_contra hne
    have hdj : Disjoint U.val V.val := hdisj U.property V.property (Subtype.coe_ne_coe.mpr hne)
    exact Set.disjoint_left.mp hdj (hf U) (hUV ▸ hf V)
  exact (Cardinal.mk_le_of_injective hf_inj).trans_eq Cardinal.mk_nat

/-- Every point of `Ultrafilter ℕ` has countable `π`-character, witnessed by the isolated
singletons `{pure n}`. -/
theorem topPiCharacterAt_ultrafilter_nat_le (x : Ultrafilter ℕ) :
    topPiCharacterAt (Ultrafilter ℕ) x ≤ (ℵ₀ : Cardinal.{0}) := by
  let P : Set (Set (Ultrafilter ℕ)) := Set.range (fun n : ℕ => ({pure n} : Set (Ultrafilter ℕ)))
  have hP_mem : #P ∈ {κ : Cardinal.{0} | ∃ Q : Set (Set (Ultrafilter ℕ)),
      (∀ U ∈ Q, IsOpen U ∧ U.Nonempty) ∧
      (∀ V, IsOpen V → x ∈ V → ∃ U ∈ Q, U ⊆ V) ∧ #Q = κ} := by
    refine ⟨P, ?_, ?_, rfl⟩
    · rintro _ ⟨n, rfl⟩
      have hopen : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
        have heq : ({pure n} : Set (Ultrafilter ℕ)) = {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
          ext u
          constructor
          · rintro rfl
            exact Set.mem_singleton n
          · intro hn
            exact Ultrafilter.coe_injective
              (Ultrafilter.unique (pure n) (Filter.le_pure_iff.mpr hn))
        rw [heq]
        exact ultrafilter_isOpen_basic {n}
      exact ⟨hopen, Set.singleton_nonempty _⟩
    · intro V hV hxV
      obtain ⟨n, hnV⟩ := denseRange_pure.exists_mem_open hV ⟨x, hxV⟩
      exact ⟨{pure n}, ⟨n, rfl⟩, Set.singleton_subset_iff.mpr hnV⟩
  exact (csInf_le' hP_mem).trans
    ((Cardinal.mk_range_le (f := fun n : ℕ => ({pure n} : Set (Ultrafilter ℕ)))).trans_eq
      Cardinal.mk_nat)

/-- `Ultrafilter ℕ` has countable `π`-character. -/
theorem topPiCharacter_ultrafilter_nat_le :
    topPiCharacter (Ultrafilter ℕ) ≤ (ℵ₀ : Cardinal.{0}) := by
  rw [topPiCharacter, ciSup_le_iff' bddAbove_of_small]
  exact topPiCharacterAt_ultrafilter_nat_le

/-- **TBE-OP-4633** holds in ZFC: `βℕ = Ultrafilter ℕ` is a compact Hausdorff ccc space with
`πχ(βℕ) ≤ ℵ₀ < t(βℕ)`. -/
theorem proved : PolytopeChStrictPicharLtTightnessCcc := by
  refine ⟨Ultrafilter ℕ, inferInstance, inferInstance, inferInstance,
    topCellularity_ultrafilter_nat_le, ?_⟩
  have htight : (ℵ₀ : Cardinal.{0}) < topTightness (Ultrafilter ℕ) := by
    rw [← not_le, topTightness_le_aleph0_iff]
    exact TopologyByExample.CompactHausdorff.not_countablyTight_ultrafilter_nat
  exact topPiCharacter_ultrafilter_nat_le.trans_lt htight

end TopologyByExample.OpenProblems.Solutions.TbeOp4633

end
end _Consolidated_010

-- Source: TbeOp4634.lean
section _Consolidated_011

/-!
# TBE-OP-4634: compact hereditarily separable spaces of uncountable character

TBE-OP-4634 asks for a compact Hausdorff hereditarily separable space `X` with
`t(X) ≤ ℵ₀ < χ(X)`. Since a hereditarily separable space is countably tight, this asks for a
compact Hausdorff hereditarily separable space that is not first countable. The answer depends
on set theory, and this file packages a `SplitByConsistentHypotheses` certificate with positive
hypothesis Jensen's diamond principle `◊` and negative hypothesis Martin's axiom for `ℵ₁`.

* Under `◊`, Fedorchuk's compactum (1975) is compact Hausdorff, hereditarily separable,
  countably tight and not first countable (`of_diamond`).
* Under `MA(ℵ₁)`, every compact Hausdorff hereditarily separable space is perfectly normal
  (Szentmiklóssy, 1980), and a countably compact perfectly normal space is first countable, so no
  such space exists (`not_of_maAlephOne`). The tightness clause is not used.
* Both hypotheses are certified consistent with ZFC, as set-theoretic sentences faithful to the
  Lean propositions when read in the ambient universe `ZFSet.{0}` (`split`).

What the certificate licenses is exactly this: the statement holds under `◊` and fails under
`MA(ℵ₁)`, and each of the two hypotheses is certified consistent with ZFC. It is **not** a proof
that any set-theoretic sentence expressing the statement is independent of ZFC: the two
implications are theorems of Lean's type theory about Lean's one universe, not derivations in
ZFC. Nor does it show that Lean leaves the statement undecided, since a sentence true in a
countable transitive model can fail in `ZFSet.{0}`.

Both halves are existing library theorems (Fedorchuk's compactum and Szentmiklóssy's theorem);
no paper was read in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4634

open TopologyByExample.Forcing TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4634 holds under `◊`: Fedorchuk's compactum is compact Hausdorff, hereditarily
separable, countably tight and not first countable. -/
theorem of_diamond (h : OrdinalCombinatorics.Diamond) :
    PolytopeChStrictTightnessLtCharacterHereditarilySeparable :=
  ⟨Fedorchuk.Space h, inferInstance, inferInstance, inferInstance, inferInstance,
    topTightness_le_aleph0_iff.2 (Fedorchuk.countablyTightSpace h),
    aleph0_lt_topCharacter_iff.2 (Fedorchuk.not_firstCountableTopology h)⟩

/-- TBE-OP-4634 fails under `MA(ℵ₁)`: a compact Hausdorff hereditarily separable space is then
perfectly normal (Szentmiklóssy), and a countably compact perfectly normal space is first
countable, so its character is countable. -/
theorem not_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ PolytopeChStrictTightnessLtCharacterHereditarilySeparable := by
  rintro ⟨X, _, _, _, _, -, hχ⟩
  have := CompactHausdorff.maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) hMA
  exact aleph0_lt_topCharacter_iff.1 hχ
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- TBE-OP-4634 (a compact Hausdorff hereditarily separable space of countable tightness and
uncountable character) holds under `◊` and fails under `MA(ℵ₁)`; both hypotheses are certified
consistent with ZFC as sentences faithful at the ambient universe. This is not a proof that the
statement is independent of ZFC, nor that Lean leaves it undecided. -/
def split :
    SplitByConsistentHypotheses PolytopeChStrictTightnessLtCharacterHereditarilySeparable where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := of_diamond
  not_of_neg := not_of_maAlephOne

end TopologyByExample.OpenProblems.Solutions.TbeOp4634

end
end _Consolidated_011

-- Source: CompactCharacter.lean
section _Consolidated_012

/-!
# Character and perfect normality of hereditarily separable compacta

Collapsing a closed set which is not a Gδ gives a point of uncountable character.
This identifies 4997 with 4634. The split below concerns the consistency of the two
hypotheses. Independence of the topological sentence needs an internal model argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CompactCharacter

open FrontierMined Conj3ScatteredNormalZD TbeOp4634

private theorem hs_image {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [HereditarilySeparableSpace X] {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    HereditarilySeparableSpace Y := by
  refine ⟨fun S ↦ ?_⟩
  have := HereditarilySeparableSpace.out (f ⁻¹' S)
  let g : ↥(f ⁻¹' S) → S := fun z ↦ ⟨f z, z.property⟩
  have hsur : Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨⟨x, hy⟩, rfl⟩
  exact hsur.denseRange.separableSpace ((hf.comp continuous_subtypeVal).subtype_mk _)

/-- TBE-OP-4997 and TBE-OP-4634 admit witnesses in exactly the same circumstances. -/
theorem op4997_iff_4634 :
    CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable ↔
      PolytopeChStrictTightnessLtCharacterHereditarilySeparable := by
  constructor
  · rintro ⟨X, _, _, _, hnp, _⟩
    have hbad : ¬ ∀ A : Set X, IsClosed A → IsGδ A :=
      fun h ↦ hnp (perfectlyNormalSpace_iff.mpr ⟨inferInstance, h⟩)
    push Not at hbad
    obtain ⟨A, hA, hn⟩ := hbad
    have hne : A.Nonempty := ne_empty_iff_nonempty.mp fun he ↦
      hn (he.symm ▸ isOpen_empty.isGδ)
    have hc := continuous_collapseOneMap A
    have hs := collapseOneMap_surjective hne
    have := hs.compactSpace hc
    have := t2Space_collapseOne hA hne
    have := hs_image hc hs
    refine ⟨CollapseOne X A, inferInstance, inferInstance, inferInstance, inferInstance,
      topTightness_le_aleph0_iff.mpr CompactHausdorff.hereditarilySeparable_countablyTight,
      aleph0_lt_topCharacter_iff.mpr fun _ ↦ hn ?_⟩
    simpa only [collapseOneMap_preimage_pt] using
      (IsGδ.singleton (CollapseOne.pt : CollapseOne X A)).preimage hc
  · rintro ⟨X, _, _, _, _, -, hχ⟩
    exact ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦
      aleph0_lt_topCharacter_iff.mp hχ
        firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace, inferInstance⟩

/-- Transfer Lucas Wiman's diamond and Martin's axiom split to 4997. -/
def split4997 : Forcing.SplitByConsistentHypotheses
    CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable where
  pos := split.pos
  neg := split.neg
  posConsistent := split.posConsistent
  negConsistent := split.negConsistent
  of_pos h := op4997_iff_4634.mpr (split.of_pos h)
  not_of_neg h h' := split.not_of_neg h (op4997_iff_4634.mp h')

end TopologyByExample.OpenProblems.Solutions.CompactCharacter

end
end _Consolidated_012
