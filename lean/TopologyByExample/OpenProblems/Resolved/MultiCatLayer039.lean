/-
Copyright (c) 2026 Deklan Webster, Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov, Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer004
public import TopologyByExample.OpenProblems.Resolved.Helpers.KelleySpiral
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer038
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer066
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1Part03
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part03
public import TopologyByExample.OpenProblems.Resolved.SelectionAndRealsPart03
public import TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveysPart02
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.Consolidated.TreeLikePart02
public import TopologyByExample.Theorems.CorsonPerfectlyNormal
import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
import TopologyByExample.Theorems.HereditarySeparability
import TopologyByExample.Theorems.SparseTwin006

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer039`

DAG-level domain-clustered bundle of 19 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CorsonPerfectlyNormal.lean
section _Consolidated_001

/-!
# TBE-OP-6914: a perfectly normal Corson compact space that is not second countable

The catalogue asks whether there is a Corson compact space that is perfectly normal and not
second countable. The question is equivalent to the existence of a nonseparable perfectly normal
compact Hausdorff space (TBE-OP-4945):

* a separable Corson compact space is metrizable, hence second countable;
* a nonseparable perfectly normal compact Hausdorff space yields a perfectly normal Corson
  compact space that is not second countable
  (`CorsonPerfectlyNormal.exists_corsonCompact_perfectlyNormal_of_not_separable`).

The independence certificate for TBE-OP-4945 therefore transfers.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.CorsonPerfectlyNormal

open TopologyByExample.Forcing FrontierMined TopologicalSpace
open TopologyByExample.CorsonPerfectlyNormal

/-- TBE-OP-6914 is equivalent to TBE-OP-4945. -/
theorem op6914_iff_op4945 :
    Curated100Frontier6914 ↔ CompactHausdorffFrontierNotSeparablePerfectlyNormal := by
  constructor
  · rintro ⟨X, _, hX, hp, hs⟩
    exact ⟨X, inferInstance, hX.out.1, hX.out.2.1, hp,
      not_separableSpace_of_corsonCompact hs⟩
  · rintro ⟨K, _, _, _, _, hK⟩
    exact exists_corsonCompact_perfectlyNormal_of_not_separable hK

/-- TBE-OP-6914 is independent of ZFC. -/
def independent6914 : IndependentOfZFC Curated100Frontier6914 :=
  PerfectNormal.independent4945.congr op6914_iff_op4945.symm

end TopologyByExample.OpenProblems.Solutions.CorsonPerfectlyNormal

end

end _Consolidated_001

-- Source: DowSelection.lean
section _Consolidated_002

/-!
# An undetermined dense-set selection game in ZFC

On Dow's countable regular space the adaptive diagonal selection defeats
ONE. The uncountable π-weight defeats TWO. The children of every node
converge to it, so the space is crowded. It is Tychonoff since it is
countable, regular and T₁. The two formulations differ only in how they
encode finite histories and which separation properties they require.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Solutions.DowGame

open Opit2Ch01To17 TbeOp1292

private abbrev Tree := DowSpace boundingDowScale

private theorem crowded : IsCrowded Tree := by
  intro t ht
  have h := finite_cons_not_mem ht (mem_singleton t)
  apply (infinite_univ : (univ : Set ℕ).Infinite)
  refine h.subset fun j _ hj ↦ ?_
  have he : j :: (t : List ℕ) = t := mem_singleton_iff.mp hj
  exact not_cons_suffix_self j t ⟨[], he⟩

private theorem games :
    ¬ OneWinsG1 {A : Set Tree | Dense A} {A : Set Tree | Dense A} ∧
    ¬ TwoWinsG1 {A : Set Tree | Dense A} {A : Set Tree | Dense A} := by
  refine ⟨?_, no_two Tree aleph0_lt_topPiWeight⟩
  rintro ⟨σ, hσ, hw⟩
  obtain ⟨x, hx, hd⟩ := selection boundingDowScale σ hσ
  exact hw x hx hd

/-- TBE-OP-0200. Neither player has a winning strategy on Dow’s space. -/
public theorem op0200 : BernerJuhaszUndeterminedPointPickingGameZfc :=
  ⟨Tree, inferInstance, inferInstance, inferInstance, crowded, games⟩

private theorem prefix_eq {α : Type} (x : ℕ → α) (n : ℕ) :
    List.ofFn (fun i : Fin n ↦ x i.val) = (List.range n).map x := by
  apply List.ext_getElem (by simp)
  intro i _ _
  simp only [List.getElem_ofFn, List.getElem_map, List.getElem_range]

/-- TBE-OP-2636. The same example is Tychonoff and works with list histories. -/
public theorem op2636 : SpmAndArxivSurveys.TsabanZfcSpaceUndeterminedDenseSelectionGame := by
  refine ⟨Tree, inferInstance, inferInstance, ?_, ?_⟩
  · rintro ⟨σ, hσ, hw⟩
    apply games.1
    refine ⟨fun _ h ↦ σ (List.ofFn h), fun _ h ↦ hσ (List.ofFn h), ?_⟩
    intro x hx
    exact hw x (fun n ↦ by simpa only [prefix_eq] using hx n)
  · rintro ⟨τ, hτ⟩
    apply games.2
    refine ⟨fun _ h ↦ τ (List.ofFn h), ?_⟩
    intro A hA
    simp only [prefix_eq]
    exact hτ A hA

end TopologyByExample.OpenProblems.Solutions.DowGame

end _Consolidated_002

-- Source: PerfectNormalCcc.lean
section _Consolidated_003

/-!
# Countably compact and σ-compact perfectly normal spaces

Two questions are settled outright. A countably compact perfectly normal space has the
countable chain condition (TBE-OP-6987) and a base of cardinality at most the continuum
(TBE-OP-8877). Neither argument uses a separation axiom.

Five questions are equivalent to one of two sentences already known to be independent of
ZFC. In a perfectly normal space that is compact, σ-compact or σ-compact and weakly locally
compact, hereditary separability fails exactly when some compact subspace is not separable.
This identifies TBE-OP-7852, 8096, 8140 and 7440 with the existence of a compact
nonseparable perfectly normal space (TBE-OP-4829). In the countably compact case a closed
subspace fails to be separable, which identifies TBE-OP-7646 with the existence of a
countably compact nonseparable perfectly normal space (TBE-OP-4827).

The equivalences hold in the ambient universe, and the independence certificates are
transferred along them with `IndependentOfZFC.congr`. The models are those of
`PerfectNormal.models4829` and `PerfectNormal.models4827`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc

open Set Topology TopologicalSpace FrontierMined Forcing

/-- Every countably compact perfectly normal space has the countable chain condition. -/
theorem op6987 : ¬Curated100Frontier6987 := by
  rintro ⟨X, _, _, _, h⟩
  exact h fun _ hS hd ↦ countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace hS hd

/-- Every countably compact perfectly normal space has weight at most the continuum. -/
theorem op8877 : ¬Curated100Frontier8877 := by
  rintro ⟨X, _, _, _, h⟩
  exact h weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- A compact nonseparable subspace of a perfectly normal space witnesses TBE-OP-4829. -/
private theorem compact_witness {X : Type} [TopologicalSpace X] [PerfectlyNormalSpace X]
    {C : Set X} (hC : IsCompact C) (hn : ¬SeparableSpace C) :
    OtherPropsFrontier23T6AndNotSeparableAndCompact :=
  ⟨C, inferInstance, inferInstance, hn, isCompact_iff_compactSpace.mp hC⟩

/-- A compact perfectly normal space that is not hereditarily separable has a compact
nonseparable subspace, and conversely. -/
theorem iff7852 :
    Curated100Frontier7852 ↔ OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨X, _, _, _, hn⟩
    obtain ⟨C, hC, hs⟩ := exists_isCompact_not_separableSpace hn
    exact compact_witness hC hs
  · rintro ⟨X, _, hp, hn, hc⟩
    exact ⟨X, inferInstance, hc, hp, fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable⟩

/-- A σ-compact perfectly normal space that is not hereditarily separable has a compact
nonseparable subspace. -/
theorem iff8096 :
    Curated100Frontier8096 ↔ OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨X, _, _, _, hn⟩
    obtain ⟨C, hC, hs⟩ := exists_isCompact_not_separableSpace hn
    exact compact_witness hC hs
  · rintro ⟨X, _, hp, hn, _⟩
    exact ⟨X, inferInstance, hp, inferInstance,
      fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable⟩

/-- Weak local compactness does not change the σ-compact hereditary separability question. -/
theorem iff8140 :
    Curated100Frontier8140 ↔ OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨X, _, _, ⟨_, _⟩, hn⟩
    obtain ⟨C, hC, hs⟩ := exists_isCompact_not_separableSpace hn
    exact compact_witness hC hs
  · rintro ⟨X, _, hp, hn, _⟩
    exact ⟨X, inferInstance, hp, ⟨inferInstance, inferInstance⟩,
      fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable⟩

/-- Weak local compactness does not change the σ-compact separability question. -/
theorem iff7440 :
    Curated100Frontier7440 ↔ OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨X, _, hp, ⟨hs, _⟩, hn⟩
    exact PerfectNormal.op4826.mp ⟨X, inferInstance, hp, hn, hs⟩
  · rintro ⟨X, _, hp, hn, _⟩
    exact ⟨X, inferInstance, hp, ⟨inferInstance, inferInstance⟩, hn⟩

/-- A countably compact perfectly normal space that is not hereditarily separable has a
closed nonseparable subspace, and conversely. -/
theorem iff7646 :
    Curated100Frontier7646 ↔ OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  constructor
  · rintro ⟨X, _, _, _, hn⟩
    obtain ⟨C, hC, hs⟩ := exists_isClosed_not_separableSpace hn
    exact ⟨C, inferInstance, inferInstance, hs,
      isCountablyCompact_iff_countablyCompactSpace.mp hC.isCountablyCompact⟩
  · rintro ⟨X, _, hp, hn, hc⟩
    exact ⟨X, inferInstance, hc, hp, fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable⟩

/-- Independence of TBE-OP-7440, transferred from the compact nonseparability sentence. -/
def op7440 : IndependentOfZFC Curated100Frontier7440 :=
  PerfectNormal.independent4829.congr iff7440.symm

/-- Independence of TBE-OP-7646, transferred from the countably compact nonseparability
sentence. -/
def op7646 : IndependentOfZFC Curated100Frontier7646 :=
  PerfectNormal.independent4827.congr iff7646.symm

/-- Independence of TBE-OP-7852, transferred from the compact nonseparability sentence. -/
def op7852 : IndependentOfZFC Curated100Frontier7852 :=
  PerfectNormal.independent4829.congr iff7852.symm

/-- Independence of TBE-OP-8096, transferred from the compact nonseparability sentence. -/
def op8096 : IndependentOfZFC Curated100Frontier8096 :=
  PerfectNormal.independent4829.congr iff8096.symm

/-- Independence of TBE-OP-8140, transferred from the compact nonseparability sentence. -/
def op8140 : IndependentOfZFC Curated100Frontier8140 :=
  PerfectNormal.independent4829.congr iff8140.symm

end TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc

end

end _Consolidated_003

-- Source: TbeOp0562/Internal.lean
section _Consolidated_004

/-!
# The two cube bounds in a transitive model

The small cube map for the internal resolution uses an uncountable subfamily
of the ordinary binary coordinates on the internal power set of `ω₁`.
We verify the pattern condition for these coordinates. When `2^ℵ₁ = 𝔠`, the
larger cube is ruled out by a diagonal argument in the same model.

This reduces the negative model problem to constructing a compact Hausdorff
topology with the required coordinates and no converging sequence on the
internal power set of `ω₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T D P I κ : ZFSet.{0}}

/-- A family realizing every pattern cannot be as large as the carrier.
Separate the diagonal pattern inside the model. -/
theorem FamilyIn.no_injection (hx : X ∈ M) (hd : D ∈ M) (h : FamilyIn M X T D) :
    ¬ HasInjectionIn M X D := by
  rintro ⟨f, hf, hi⟩
  let diag := fun U : ZFSet.{0} ↦ ∃ y ∈ X, ZFSet.pair y U ∈ f ∧ y ∉ U
  let A := ZFSet.sep diag D
  have hdef : Definable1 M diag :=
    (Delta0Pred.bex_const trans hx ((Delta0Pred.pair_mem_const trans nonempty hf 0 1).and
      (Delta0Pred.mem nonempty 0 1).not)).toDefinable
  have ha : A ∈ M := sep_mem_of_definable hdef hd
  obtain ⟨O, _, _, hp⟩ := h.2
  obtain ⟨x, hx', _, he⟩ := hp A ha ZFSet.sep_subset
  obtain ⟨U, hu, -⟩ := hi.1.2 x hx'
  have hd' : U ∈ D := (ZFSet.pair_mem_prod.mp (hi.1.1 hu)).2
  have hn : x ∉ U := by
    intro hmem
    obtain ⟨_, y, hy, hpair, hnot⟩ := ZFSet.mem_sep.mp ((he U hd').mp hmem)
    exact hnot (hi.2 x hx' y hy U hd' hu hpair ▸ hmem)
  exact hn ((he U hd').mpr (ZFSet.mem_sep.mpr ⟨hd', x, hx', hu, hn⟩))

/-- On any internally small enough space the large cube image is impossible. -/
theorem not_cubeIn_of_injection (hx : X ∈ M) (hp : P ∈ M) (h : HasInjectionIn M X P) :
    ¬ CubeIn M X T P true := by
  rintro ⟨D, hd, hD, hinj⟩
  exact hD.no_injection hx hd (hasInjectionIn_trans hx hp hd h hinj)

/-- The positive side of binary coordinate `i` on a set of subsets. -/
def coordinate (X i : ZFSet.{0}) := ZFSet.sep (fun y ↦ i ∈ y) X

private theorem coordinate_definable (hx : X ∈ M) :
    Definable2 M (fun i U ↦ U = coordinate X i) := by
  have hd : Delta0Pred M (fun ρ ↦
      (∀ y ∈ ρ 1, y ∈ X ∧ ρ 0 ∈ y) ∧ (∀ y ∈ X, ρ 0 ∈ y → y ∈ ρ 1)) :=
    (Delta0Pred.ball trans 1 ((Delta0Pred.mem_const hx 0).and
      (Delta0Pred.mem nonempty 1 0))).and (Delta0Pred.ball_const trans hx
        ((Delta0Pred.mem nonempty 1 0).imp (Delta0Pred.mem nonempty 0 2)))
  refine hd.toDefinable.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨h, h'⟩
    exact ZFSet.ext fun y ↦ ⟨fun hy ↦ ZFSet.mem_sep.mpr (h y hy),
      fun hy ↦ h' y (ZFSet.mem_sep.mp hy).1 (ZFSet.mem_sep.mp hy).2⟩
  · intro he
    rw [he]
    exact ⟨fun _ hy ↦ ZFSet.mem_sep.mp hy, fun _ hy hi ↦ ZFSet.mem_sep.mpr ⟨hy, hi⟩⟩

/-- Clopen coordinates indexed by `I`. -/
def ClopenCoordinates (X T I : ZFSet.{0}) : Prop :=
  ∀ i ∈ I, coordinate X i ∈ T ∧ X \ coordinate X i ∈ T

/-- Any uncountable collection of ordinary clopen coordinates on an internal
power set gives the smaller cube image. -/
theorem cubeIn_of_clopen_coordinates (hk : κ ∈ M) (ht : T ∈ M) (hi : I ∈ M)
    (hsub : I ⊆ κ) (hunc : ¬ IsCountableIn M I)
    (htop : IsTopologyIn M (powersetIn M κ) T)
    (hc : ClopenCoordinates (powersetIn M κ) T I) :
    CubeIn M (powersetIn M κ) T P false := by
  let X := powersetIn M κ
  have hx : X ∈ M := powersetIn_mem hk
  obtain ⟨f, hf, hfun, hdom, he⟩ := mkFuncIn_mem hi
    (fun i h ↦ trans ht (hc i h).1) (coordinate_definable hx)
  have hF : ZFSet.IsFunc I (ran f) f := hdom ▸ hfun.isFunc_dom_ran
  have hrange : ∀ U ∈ ran f, ∃ i ∈ I, U = coordinate X i := by
    intro U hu
    obtain ⟨i, hpair⟩ := mem_ran.mp hu
    have hi' : i ∈ I := hdom ▸ mem_dom.mpr ⟨U, hpair⟩
    exact ⟨i, hi', (apply_eq_of_mem hfun hpair).symm.trans (he i hi')⟩
  have hInj : HasInjectionIn M I (ran f) := by
    refine ⟨f, hf, isInjection_of_apply_inj hF fun i hi' j hj hij ↦ ?_⟩
    rw [he i hi', he j hj] at hij
    have hc' : ({i} : ZFSet.{0}) ∈ X :=
      (mem_powersetIn hk).mpr ⟨singleton_mem (trans hi hi'),
        fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hsub hi'⟩
    have hmem : ({i} : ZFSet.{0}) ∈ coordinate X j :=
      hij ▸ ZFSet.mem_sep.mpr ⟨hc', ZFSet.mem_singleton.mpr rfl⟩
    exact (ZFSet.mem_singleton.mp (ZFSet.mem_sep.mp hmem).2).symm
  refine ⟨ran f, ran_mem hf, ?_, fun h ↦
    hunc (isCountableIn_of_hasInjectionIn hi (ran_mem hf) hInj h)⟩
  obtain ⟨O, ho, hO⟩ := htop.2.2.2 ∅ (empty_mem M) (ZFSet.empty_subset T)
  refine ⟨?_, O, ho, ?_, ?_⟩
  · intro U hu
    obtain ⟨i, hi', rfl⟩ := hrange U hu
    exact (hc i hi').1
  · intro U hu
    obtain ⟨i, hi', rfl⟩ := hrange U hu
    exact ⟨_, (hc i hi').2, fun x hx' _ ↦ ZFSet.mem_sdiff.trans (and_iff_right hx')⟩
  · intro A ha _
    let B := ZFSet.sep (fun i ↦ ∃ U ∈ A, ZFSet.pair i U ∈ f) I
    have hb : B ∈ M := by
      apply sep_mem_of_definable _ hi
      exact (Delta0Pred.bex_const trans ha
        (Delta0Pred.pair_mem_const trans nonempty hf 1 0)).toDefinable
    have hbX : B ∈ X := (mem_powersetIn hk).mpr ⟨hb, ZFSet.sep_subset.trans hsub⟩
    refine ⟨B, hbX, fun h ↦ ?_, fun U hu ↦ ?_⟩
    · obtain ⟨V, hv, -⟩ := (hO B hbX).mp h
      exact ZFSet.notMem_empty V hv
    · obtain ⟨i, hi', rfl⟩ := hrange U hu
      have hei : apply f i = coordinate X i := he i hi'
      conv_lhs => unfold coordinate
      rw [ZFSet.mem_sep, and_iff_right hbX, ZFSet.mem_sep, and_iff_right hi']
      constructor
      · rintro ⟨V, hv, hpair⟩
        rwa [← hei, apply_eq_of_mem hfun hpair]
      · intro hmem
        exact ⟨_, hmem, hei ▸ pair_apply_mem hfun (hdom ▸ hi')⟩

/-- The topological input needed inside the negative model. The carrier consists
of the internal subsets of `ω₁` and an uncountable set of the ordinary coordinates
is continuous in the proposed topology. -/
def HasResolutionIn (M : Set ZFSet.{0}) [TransitiveModel M] : Prop :=
  let X := powersetIn M (aleph1In M)
  ∃ T ∈ M, IsTopologyIn M X T ∧ CompactIn M X T false ∧ HausdorffIn X T ∧
    ¬ ConvergesIn M X T ∧ ∃ I ∈ M, I ⊆ aleph1In M ∧ ¬ IsCountableIn M I ∧
      ClopenCoordinates X T I

/-- At `2^ℵ₁ = 𝔠`, a resolution in the model refutes the first-order sentence. -/
theorem not_satisfies_sentence_of_resolution (hpow : PowerAleph1EqContinuumIn M)
    (h : HasResolutionIn M) : ¬ Satisfies M sentence := by
  obtain ⟨T, ht, htop, hk, hT, hn, I, hi, hsub, hunc, hc⟩ := h
  have hx := powersetIn_mem (M := M) aleph1In_mem
  intro hs
  exact not_cubeIn_of_injection hx (powersetIn_mem omega_mem) hpow
    (satisfies_sentence.mp hs _ hx T ht htop hk hT hn
      (cubeIn_of_clopen_coordinates aleph1In_mem ht hi hsub hunc htop hc))

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end

end _Consolidated_004

-- Source: TbeOp0722.lean
section _Consolidated_005

/-!
# TBE-OP-0722: a Kelley continuum whose product with `[0, 1]` is not Kelley

We disprove `PrajsPropertyOfKelleyProductInterval`, the question (Kato; Nadler; recorded by Prajs
among the classic problems of Topology Proceedings 2003) whether `X × [0, 1]` has the property of
Kelley for every metric continuum `X` with the property of Kelley.

The negative answer is Theorem 1 (1.1), (1.2) of J. J. Charatonik and W. J. Charatonik, *Property of
Kelley for the Cartesian products and hyperspaces*, Proc. Amer. Math. Soc. 136 (2008) 341–346 (read
in full in the authors' preprint). We use instead the doubled continuum of E. Castañeda-Alvarado and
I. Vidal-Escobar (Comment. Math. Univ. Carolin. 58 (2017) 359–369, Example 2.1; read in full), so
that one space settles both TBE-OP-0722 and TBE-OP-4475; the failure of the property for `X × [0,
1]` is Charatonik and Charatonik's argument run inside the first copy.

The witness is the continuum `X` of `KelleySpiral.Defs` (the construction of the cited
Example 2.1 written in cylinder coordinates, with a straight joining arc). It is a metric
continuum with the property of Kelley (`isMetricContinuum_X`, `hasPropertyOfKelley_X`), and
`not_hasPropertyOfKelley_prod` shows the failure for `X × [0, 1]`.

Departures from the papers: the property of Kelley is used in its Vietoris-neighbourhood form,
through a metric criterion; the lemma that a subcontinuum meeting the limit circle either contains
it or lies in it (which reduces the proof at points of the circle to the two cases treated in the
papers) and the description of the proper subcontinua of the circle as arcs are proved with our
own arguments; when the subcontinuum is a proper arc of the circle, the approximating continua are
explicit arcs on the nearby sheets rather than components of a preimage; and in place of the
components used in the papers for `X × [0, 1]`, a different argument, a "strip" lemma for the
thickening of the continuum `K`, is used. These arguments have not been checked by a human. Not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0722

open TopologyByExample.OpenProblems.PearlTopologyProceedings2
open TopologyByExample.OpenProblems.Solutions.KelleySpiral

/-- **TBE-OP-0722** fails: the doubled spiral continuum is a metric continuum with the property of
Kelley whose product with `[0, 1]` does not have the property of Kelley. -/
theorem disproved : ¬ PrajsPropertyOfKelleyProductInterval := fun h =>
  not_hasPropertyOfKelley_prod (h X isMetricContinuum_X hasPropertyOfKelley_X)

end TopologyByExample.OpenProblems.Solutions.TbeOp0722

end

end _Consolidated_005

-- Source: TbeOp0985.lean
section _Consolidated_006

/-!
# The conditional remote point assertion and the continuum hypothesis

The countable disjoint sum of compact label spaces constructed for TBE-OP-0382
refutes the conclusion of Dow's conditional question even under CH.
As a material implication the assertion is equivalent to
the negation of CH. The two models supplied by the library disagree on the
negated CH sentence. The link with the topological implication is proved in the
ambient set universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0985

open PearlTopologyProceedings1

/-- Independence certificate for the material implication in TBE-OP-0985. -/
def independent :
    Forcing.IndependentOfZFC PearlNewClassicDowChOpenCccHasRemotePoints :=
  Forcing.chIndependentOfZFC.neg.congr TbeOp0382.dow_conditional_iff_not_ch.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0985

end

end _Consolidated_006

-- Source: TbeOp1757.lean
section _Consolidated_007

/-!
# TBE-OP-1757: null-additivity transfers from `[0, 1]` to the Cantor space

Tsaban's survey of selection principles in *Open Problems in Topology II* (Chapter 9,
Problem 12.6, null-additive part) asks: if `X ⊆ [0, 1]` is null-additive in `ℝ`, is the set of
binary expansions of the points of `X` null-additive in the Cantor group `({0, 1}^ℕ, xor)`?
The statement takes both expansions of each dyadic rational; since null-additivity passes to
subsets, this also covers any choice of one expansion per point. The answer is yes by
Corollary 5.2 of O. Zindulka, *Null-additive sets and packing measures* (preprint,
arXiv:2610.05283; read directly), which he derives from his characterization of null-additive
subsets of `2^ω` and of `ℝ` as the sets of strict measure zero (Theorem 5.1).

The proof here is not a formalization of Zindulka's argument: it goes through a box-counting
property instead of his packing measures and Hausdorff measures of products:

* a null-additive set of reals is box-null (`TbeOp1003.isBoxNull_of_nullAdditive`, from the
  machinery written for TBE-OP-1003, following Shelah's characterization of null-additive sets
  with our own construction for the reals);
* the set of binary expansions of a box-null set of reals is box-null in the Cantor space
  (`cantorBoxNull_expansions`; Zindulka's counting step for Corollary 5.2: a ball of radius `2⁻ᴸ`
  meets at most three classes of expansions modulo their first `L` digits);
* box-null subsets of the Cantor space are null-additive (`isCantorNull_xor_of_cantorBoxNull`; a
  direct Borel–Cantelli argument of our own, in place of Zindulka's (i) ⇒ (iii) ⇒ (ii) of
  Theorem 5.1 through Hausdorff measure of products).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (isBoxNull_of_nullAdditive)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- **TBE-OP-1757** holds: if `X ⊆ [0, 1]` is null-additive in `ℝ`, then the set of all binary
expansions of the points of `X` is null-additive in `{0, 1}^ℕ` under coordinatewise xor. -/
theorem proved : TsabanNullAdditiveRealToCantor := by
  intro X _ hX Xc N hN
  exact isCantorNull_xor_of_cantorBoxNull
    (cantorBoxNull_expansions (isBoxNull_of_nullAdditive fun M hM => hX M hM)) hN

end TopologyByExample.OpenProblems.Solutions.TbeOp1757

end

end _Consolidated_007

-- Source: TbeOp2253/Johnstone.lean
section _Consolidated_008

/-!
# Order facts about Johnstone's dcpo

For Johnstone's dcpo `J = ℕ × (ℕ ∪ {∞})` (the type `JPt` of `TbeOp4380`, with
`(m, n) ≤ (m', n')` iff `m = m'` and `n ≤ n'`, or `n' = ∞` and `n ≤ m'`) we prove:

* `JPt.isDcpo`: `J` is a dcpo;
* `JPt.exists_isLUB_of_ordIrred`: every irreducible set (with respect to Scott-closed sets) that
  is bounded above has a supremum;
* principal ideals of points `(m, n)` with `n` finite are finite, and `(m, 0)` is minimal;
* `JPt.eq_inf_of_unbounded`: an element above `(m, k)` for arbitrarily large `k` is `(m, ∞)`.

The second item is the one-factor case of the strong completeness used by Chen and He
(arXiv:2609.40191, preprint, Section 4.2, where it is derived from quasicontinuity of the
principal ideals of `J`); the case analysis here is our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221
open TopologyByExample.OpenProblems.Solutions.TbeOp4380
open TopologyByExample.OpenProblems.Solutions.TbeOp4380.JPt

/-- A finite nonempty directed set has a greatest element. -/
theorem exists_isGreatest_of_finite_directed {X : Type*} [PartialOrder X] {d : Set X}
    (hfin : d.Finite) (hne : d.Nonempty) (hdir : DirectedOn (· ≤ ·) d) :
    ∃ g, IsGreatest d g := by
  obtain ⟨g, hg⟩ := hfin.exists_maximal hne
  exact ⟨g, hg.1, fun x hx ↦ by
    obtain ⟨c, hc, hgc, hxc⟩ := hdir g hg.1 x hx
    exact hxc.trans (hg.2 hc hgc)⟩

namespace JPt

/-- The points `(m, ∞)` are maximal. -/
theorem eq_of_inf_le {m : ℕ} {y : JPt} (h : inf m ≤ y) : y = inf m := by
  cases y with
  | fin m' n' => exact absurd h not_inf_le_fin
  | inf m' => rw [inf_le_inf_iff.1 h]

/-- The points below `(m, n)` with `n` finite are the `(m, k)` with `k ≤ n`. -/
theorem le_fin_iff {x : JPt} {m n : ℕ} : x ≤ fin m n ↔ ∃ k ≤ n, x = fin m k := by
  cases x with
  | fin m' k =>
    rw [fin_le_fin_iff]
    constructor
    · rintro ⟨rfl, hk⟩; exact ⟨k, hk, rfl⟩
    · rintro ⟨k', hk', h⟩
      cases h
      exact ⟨rfl, hk'⟩
  | inf m' =>
    simp only [not_inf_le_fin, false_iff]
    rintro ⟨k, -, h⟩
    cases h

/-- `(m, 0)` is minimal. -/
theorem eq_of_le_fin_zero {x : JPt} {m : ℕ} (h : x ≤ fin m 0) : x = fin m 0 := by
  obtain ⟨k, hk, rfl⟩ := le_fin_iff.1 h
  rw [Nat.le_zero.1 hk]

/-- Principal ideals of points with finite second coordinate are finite. -/
theorem finite_Iic_fin (m n : ℕ) : (Iic (fin m n)).Finite := by
  refine ((finite_Iic n).image (fun k ↦ fin m k)).subset ?_
  intro x hx
  obtain ⟨k, hk, rfl⟩ := le_fin_iff.1 hx
  exact ⟨k, hk, rfl⟩

/-- An element above `(m, k)` for arbitrarily large `k` is `(m, ∞)`. -/
theorem eq_inf_of_unbounded {m : ℕ} {v : JPt} (h : ∀ N, ∃ k, N ≤ k ∧ fin m k ≤ v) :
    v = inf m := by
  cases v with
  | fin m' n' =>
    obtain ⟨k, hk, hle⟩ := h (n' + 1)
    rw [fin_le_fin_iff] at hle
    omega
  | inf m' =>
    obtain ⟨k, hk, hle⟩ := h (m' + 1)
    rw [fin_le_inf_iff] at hle
    rcases hle with rfl | hle
    · rfl
    · omega

/-- Two points with finite second coordinate and a common upper bound with finite second
coordinate lie in the same column. -/
theorem col_eq_of_le_fin {m k m' k' m'' j : ℕ} (h₁ : fin m k ≤ fin m'' j)
    (h₂ : fin m' k' ≤ fin m'' j) : m = m' := by
  rw [fin_le_fin_iff] at h₁ h₂
  omega

/-- A nonempty directed set of points with finite second coordinates lies in one column. -/
theorem exists_col_of_directed {d : Set JPt} (hne : d.Nonempty) (hdir : DirectedOn (· ≤ ·) d)
    (hfin : ∀ m, inf m ∉ d) : ∃ m, ∀ x ∈ d, ∃ k, x = fin m k := by
  obtain ⟨x₀, hx₀⟩ := hne
  cases x₀ with
  | inf m => exact absurd hx₀ (hfin m)
  | fin m n₀ =>
    refine ⟨m, fun x hx ↦ ?_⟩
    obtain ⟨c, hc, h₁, h₂⟩ := hdir _ hx₀ x hx
    cases c with
    | inf m'' => exact absurd hc (hfin m'')
    | fin m'' j =>
      cases x with
      | inf m' => exact absurd h₂ not_inf_le_fin
      | fin m' k => exact ⟨k, by rw [col_eq_of_le_fin h₂ h₁]⟩

/-- A lower set of points with finite second coordinates bounded by `M` is Scott-closed. -/
theorem scottClosed_of_bounded {G : Set JPt} (hG : IsLowerSet G) (M : ℕ)
    (hb : ∀ x ∈ G, ∃ m k, k ≤ M ∧ x = fin m k) : ScottClosed G := by
  refine ⟨hG, fun d hd hne hdir a ha ↦ ?_⟩
  have hfin : ∀ m, inf m ∉ d := fun m hm ↦ by
    obtain ⟨_, _, _, h⟩ := hb _ (hd hm)
    cases h
  obtain ⟨m, hm⟩ := exists_col_of_directed hne hdir hfin
  have hsub : d ⊆ Iic (fin m M) := fun x hx ↦ by
    obtain ⟨k, rfl⟩ := hm x hx
    obtain ⟨m', k', hk', h⟩ := hb _ (hd hx)
    cases h
    exact ⟨rfl, hk'⟩
  exact hd (mem_of_finite_directed ((finite_Iic_fin m M).subset hsub) hne hdir ha)

/-- Johnstone's dcpo is a dcpo. -/
theorem isDcpo : IsDcpo JPt := by
  intro d hne hdir'
  have hdir : DirectedOn (· ≤ ·) d := hdir'
  by_cases hinf : ∃ m, inf m ∈ d
  · obtain ⟨m, hm⟩ := hinf
    refine ⟨inf m, fun x hx ↦ ?_, fun u hu ↦ hu _ hm⟩
    obtain ⟨c, hc, h₁, h₂⟩ := hdir _ hm x hx
    rw [eq_of_inf_le h₁] at h₂
    exact h₂
  push Not at hinf
  obtain ⟨m, hm⟩ := exists_col_of_directed hne hdir hinf
  by_cases hbd : ∃ N, ∀ x ∈ d, x ≤ fin m N
  · obtain ⟨N, hN⟩ := hbd
    obtain ⟨g, hg⟩ := exists_isGreatest_of_finite_directed
      ((finite_Iic_fin m N).subset fun x hx ↦ hN x hx) hne hdir
    exact ⟨g, fun x hx ↦ hg.2 hx, fun u hu ↦ hu g hg.1⟩
  · push Not at hbd
    refine ⟨inf m, fun x hx ↦ ?_, fun u hu ↦ ?_⟩
    · obtain ⟨k, rfl⟩ := hm x hx
      exact Or.inl rfl
    · refine le_of_eq (eq_inf_of_unbounded fun N ↦ ?_).symm
      obtain ⟨x, hx, hxN⟩ := hbd N
      obtain ⟨k, rfl⟩ := hm x hx
      refine ⟨k, ?_, hu _ hx⟩
      by_contra hk
      exact hxN ⟨rfl, by omega⟩

/-- **Bounded irreducible sets in Johnstone's dcpo have suprema.** -/
theorem exists_isLUB_of_ordIrred {S : Set JPt} (hS : OrdIrred S) {u : JPt}
    (hu : S ⊆ Iic u) : ∃ a, IsLUB S a := by
  by_cases hinf : ∃ m, inf m ∈ S
  · obtain ⟨m, hm⟩ := hinf
    have hum : u = inf m := eq_of_inf_le (hu hm)
    exact ⟨inf m, (IsGreatest.isLUB ⟨hm, fun x hx ↦ hum ▸ hu hx⟩)⟩
  push Not at hinf
  have hfin : ∀ x ∈ S, ∃ m k, x = fin m k := fun x hx ↦ by
    cases x with
    | fin m k => exact ⟨m, k, rfl⟩
    | inf m => exact absurd hx (hinf m)
  by_cases hbd : ∃ M, ∀ x ∈ S, ∃ m k, k ≤ M ∧ x = fin m k
  · obtain ⟨M, hM⟩ := hbd
    obtain ⟨s₀, hs₀⟩ := hS.1
    obtain ⟨p, h₀, rfl⟩ := hfin s₀ hs₀
    let G₁ : Set JPt := {x | ∃ k, k ≤ M ∧ x = fin p k}
    let G₂ : Set JPt := {x | ∃ m k, k ≤ M ∧ m ≠ p ∧ x = fin m k}
    have hG₁ : ScottClosed G₁ := by
      refine scottClosed_of_bounded (fun a b hba ha ↦ ?_) M fun x ⟨k, hk, hx⟩ ↦ ⟨p, k, hk, hx⟩
      obtain ⟨k, hk, rfl⟩ := ha
      obtain ⟨k', hk', rfl⟩ := le_fin_iff.1 hba
      exact ⟨k', hk'.trans hk, rfl⟩
    have hG₂ : ScottClosed G₂ := by
      refine scottClosed_of_bounded (fun a b hba ha ↦ ?_) M
        fun x ⟨m, k, hk, _, hx⟩ ↦ ⟨m, k, hk, hx⟩
      obtain ⟨m, k, hk, hmp, rfl⟩ := ha
      obtain ⟨k', hk', rfl⟩ := le_fin_iff.1 hba
      exact ⟨m, k', hk'.trans hk, hmp, rfl⟩
    have hcov : S ⊆ G₁ ∪ G₂ := fun x hx ↦ by
      obtain ⟨m, k, hk, rfl⟩ := hM x hx
      by_cases hmp : m = p
      · exact Or.inl ⟨k, hk, by rw [hmp]⟩
      · exact Or.inr ⟨m, k, hk, hmp, rfl⟩
    rcases hS.2 G₁ G₂ hG₁ hG₂ hcov with h | h
    · have hsub : S ⊆ Iic (fin p M) := fun x hx ↦ by
        obtain ⟨k, hk, rfl⟩ := h hx
        exact ⟨rfl, hk⟩
      obtain ⟨g, hg⟩ := ((finite_Iic_fin p M).subset hsub).exists_maximal ⟨_, hs₀⟩
      refine ⟨g, IsGreatest.isLUB ⟨hg.1, fun x hx ↦ ?_⟩⟩
      obtain ⟨k, -, rfl⟩ := h hx
      obtain ⟨j, -, rfl⟩ := h hg.1
      rcases le_total k j with hkj | hjk
      · exact ⟨rfl, hkj⟩
      · exact hg.2 hx ⟨rfl, hjk⟩
    · obtain ⟨m, k, -, hmp, h'⟩ := h hs₀
      cases h'
      exact absurd rfl hmp
  · push Not at hbd
    cases u with
    | fin m' n' =>
      obtain ⟨x, hx, hxM⟩ := hbd n'
      obtain ⟨k, hk, rfl⟩ := le_fin_iff.1 (hu hx)
      exact (hxM m' k hk rfl).elim
    | inf m' =>
      refine ⟨inf m', fun x hx ↦ hu hx, fun v hv ↦ ?_⟩
      refine le_of_eq (eq_inf_of_unbounded fun N ↦ ?_).symm
      obtain ⟨x, hx, hxM⟩ := hbd (max N m')
      obtain ⟨p, k, rfl⟩ := hfin x hx
      have hk : max N m' < k := by
        by_contra hk
        exact hxM p k (by omega) rfl
      have hp : p = m' := by
        rcases (fin_le_inf_iff.1 (hu hx)) with h | h
        · exact h
        · omega
      subst hp
      exact ⟨k, by omega, hv hx⟩

end JPt

end TopologyByExample.OpenProblems.Solutions.TbeOp2253

end

end _Consolidated_008

-- Source: TbeOp2617.lean
section _Consolidated_009

/-!
# Regular countably compact spaces with a continuous weak selection are weakly orderable

Problem TBE-OP-2617 (Gutev, *Recent Progress in General Topology III*, Problem 3.10, regular
case) asks whether every regular `T₁` countably compact space with a continuous weak selection is
weakly orderable. A regular `T₁` space is Hausdorff, so this is a special case of TBE-OP-2616,
Motooka's theorem (K. Motooka, *Weak selections and countable compactness*, Topology Proc. 53
(2019), Thm 1.5; his Thm 1.6 even gives suborderability in the regular case).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2617

open TopologyByExample.OpenProblems

/-- TBE-OP-2617 has a positive answer. -/
theorem proved : RecentProgress3Part2.ArticoCountablyCompactRegularWeakSelectionWeaklyOrderable :=
  by
  intro X _ _ _ _ h
  exact TbeOp2616.isWeaklyOrderable_of_countablyCompact h

end TopologyByExample.OpenProblems.Solutions.TbeOp2617

end

end _Consolidated_009

-- Source: TbeOp3369.lean
section _Consolidated_010

/-!
# TBE-OP-3369: small-displacement fixed-point-free maps on a tree-like continuum

Bellamy asked whether every tree-like continuum `X` admits `ε > 0` such that every self-map of
`X` moving each point less than `ε` has a fixed point. The answer is no: P. Minc, *A tree-like
continuum admitting fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46
(1992), 99-106, Theorem 4.2, constructs a tree-like continuum with, for every `ε > 0`, a
fixed-point-free self-map whose trajectories all have diameter less than `ε`; the paper presents
this as the answer to Bellamy's question, Problem 28 of W. Lewis's list of continuum theory
problems (Topology Proc. 8 (1983)).

The proof here follows the space and maps of the proof of Minc's Theorem 4.2: a closed subset of a
countable power of a factor space, with maps that act by a fixed-point-free map in one coordinate,
keep the earlier coordinates and send the later ones to a point of an invariant set
(`not_lewis28_of_fpf_of_stair`). It departs from the paper in two ways. The factor space is the
continuum formalized for TBE-OP-0122, TBE-OP-2075 and TBE-OP-2518, whose key ingredients are the
agents' own, in place of the paper's variants of Bellamy's continuum. The proof that the space is
tree-like is the agents' own (maps onto finite staircases of trees glued at single points,
`hasTreeCovers_stair`, `hasTreeCovers_union`), in place of the paper's Proposition 4.1, whose proof
rests on results of Case-Chamberlin and Sher that were not obtained. D. P. Bellamy's 1980 paper
was not obtained. The proof has not been checked by a human and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3369

open TopologyByExample.TreeLike.SmallDisplacement TopologyByExample.TreeLike.PeriodicPointFree
  TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- TBE-OP-3369: some tree-like metric continuum has, for every `ε > 0`, a fixed-point-free
continuous self-map moving every point by less than `ε`. -/
theorem disproved :
    ¬ Lewis28BellamyTreeLikeSmallDisplacementFpp :=
  not_lewis28_of_fpf_of_stair fm fm_ne isClosed_Zm mapsTo_fm_Zm ζm_mem σX σX_surjective σX_mono
    σX_sep fun m ↦ hasTreeCovers_stair (tmT_hasTreeCovers m) (finite_image_σX_Zm m) _ m

end TopologyByExample.OpenProblems.Solutions.TbeOp3369

end

end _Consolidated_010

-- Source: TbeOp4883.lean
section _Consolidated_011

/-!
# TBE-OP-4883: a first-countable $T_0$ Scott space that is not locally compact

We prove `FrontierMined.NonHausdorffFrontierFirstCountableScottNotLocallyCompact`: there is a
first-countable $T_0$ Scott space that is not locally compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4883

open TopologyByExample.OpenProblems

/-- TBE-OP-4883 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
first-countable $T_0$ Scott space that is not locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierFirstCountableScottNotLocallyCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.t0Space (Y := ℚ),
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.firstCountableTopology (Y := ℚ),
    SmythRat.not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4883

end

end _Consolidated_011

-- Source: TbeOp4892.lean
section _Consolidated_012

/-!
# TBE-OP-4892: a sober Scott space that is not a Baire space

We prove `FrontierMined.NonHausdorffFrontierSoberScottNotBaire`: there is a sober Scott space that
is not a Baire space. The witness is the space of nonempty compact subsets of `ℚ` with the upper
Vietoris topology (`SmythCarrier ℚ` with `smythTopology`), whose properties are proved in the files
of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4892

open TopologyByExample.OpenProblems

/-- TBE-OP-4892 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
sober Scott space that is not a Baire space. -/
theorem proved : FrontierMined.NonHausdorffFrontierSoberScottNotBaire :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_baireSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.soberSpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4892

end

end _Consolidated_012

-- Source: TbeOp4894.lean
section _Consolidated_013

/-!
# TBE-OP-4894: a second-countable $T_0$ Scott space that is not core-compact

We prove `FrontierMined.NonHausdorffFrontierSecondCountableScottNotCoreCompact`: there is a
second-countable $T_0$ Scott space that is not core-compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4894

open TopologyByExample.OpenProblems

/-- TBE-OP-4894 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
second-countable $T_0$ Scott space that is not core-compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierSecondCountableScottNotCoreCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_coreCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.secondCountableTopology (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4894

end

end _Consolidated_013

-- Source: TbeOp4895.lean
section _Consolidated_014

/-!
# TBE-OP-4895: a sober Scott space that is not locally compact

We prove `FrontierMined.NonHausdorffFrontierSoberScottNotLocallyCompact`: there is a sober Scott
space that is not locally compact. The witness is the space of nonempty compact subsets of `ℚ` with
the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`), whose properties are proved in
the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4895

open TopologyByExample.OpenProblems

/-- TBE-OP-4895 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
sober Scott space that is not locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierSoberScottNotLocallyCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_locallyCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.soberSpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4895

end

end _Consolidated_014

-- Source: TbeOp4898.lean
section _Consolidated_015

/-!
# TBE-OP-4898: a well-filtered $T_0$ Scott space that is not core-compact

We prove `FrontierMined.NonHausdorffFrontierWellFilteredScottNotCoreCompact`: there is a
well-filtered $T_0$ Scott space that is not core-compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4898

open TopologyByExample.OpenProblems

/-- TBE-OP-4898 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
well-filtered $T_0$ Scott space that is not core-compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierWellFilteredScottNotCoreCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_coreCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ),
    SmythRat.wellFilteredSpace (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4898

end

end _Consolidated_015

-- Source: TbeOp4899.lean
section _Consolidated_016

/-!
# TBE-OP-4899: a well-filtered $T_0$ Scott space that is not locally compact

We prove `FrontierMined.NonHausdorffFrontierWellFilteredScottNotLocallyCompact`: there is a
well-filtered $T_0$ Scott space that is not locally compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4899

open TopologyByExample.OpenProblems

/-- TBE-OP-4899 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
well-filtered $T_0$ Scott space that is not locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierWellFilteredScottNotLocallyCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_locallyCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ),
    SmythRat.wellFilteredSpace (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4899

end

end _Consolidated_016

-- Source: TbeOp4900.lean
section _Consolidated_017

/-!
# TBE-OP-4900: a well-filtered $T_0$ Scott space that is not a Baire space

We prove `FrontierMined.NonHausdorffFrontierWellFilteredScottNotBaire`: there is a well-filtered
$T_0$ Scott space that is not a Baire space. The witness is the space of nonempty compact subsets of
`ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`), whose properties are
proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4900

open TopologyByExample.OpenProblems

/-- TBE-OP-4900 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
well-filtered $T_0$ Scott space that is not a Baire space. -/
theorem proved : FrontierMined.NonHausdorffFrontierWellFilteredScottNotBaire :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_baireSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ),
    SmythRat.wellFilteredSpace (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4900

end

end _Consolidated_017

-- Source: TbeOp4901.lean
section _Consolidated_018

/-!
# TBE-OP-4901: a second-countable $T_0$ Scott space that is not locally compact

We prove `FrontierMined.NonHausdorffFrontierSecondCountableScottNotLocallyCompact`: there is a
second-countable $T_0$ Scott space that is not locally compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4901

open TopologyByExample.OpenProblems

/-- TBE-OP-4901 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
second-countable $T_0$ Scott space that is not locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierSecondCountableScottNotLocallyCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_locallyCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.secondCountableTopology (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4901

end

end _Consolidated_018

-- Source: TbeOp4902.lean
section _Consolidated_019

/-!
# TBE-OP-4902: a first-countable $T_0$ Scott space that is not core-compact

We prove `FrontierMined.NonHausdorffFrontierFirstCountableScottNotCoreCompact`: there is a
first-countable $T_0$ Scott space that is not core-compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4902

open TopologyByExample.OpenProblems

/-- TBE-OP-4902 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
first-countable $T_0$ Scott space that is not core-compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierFirstCountableScottNotCoreCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_coreCompactSpace,
    SmythRat.firstCountableTopology (Y := ℚ),
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4902

end

end _Consolidated_019
