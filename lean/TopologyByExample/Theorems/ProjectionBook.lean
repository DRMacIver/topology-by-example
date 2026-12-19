/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Tactic.FinCases
public import TopologyByExample.Theorems.ProjectionBookPuncture
import all TopologyByExample.Theorems.ProjectionBookPuncture
public import TopologyByExample.Theorems.ProjectionGenerators
public import TopologyByExample.Theorems.ProjectionTag
import TopologyByExample.Spaces.CWThetaProductsTubes
import TopologyByExample.Spaces.Presentation.Results
import TopologyByExample.Spaces.TinyBundle020
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.CWNormal
import all TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Two book examples

The book preserves homotopy type while destroying weak local simple connectivity.
The attaching spaces are an acyclic presentation complex and the product of a
circle and a two-sphere. In the latter case the sphere remains a retract with
path connected fibres, excluding an H-space multiplication.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval
namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds LocalHomotopy PolishSpaces

namespace Book

variable {X Y K : Type} [TopologicalSpace X] [TopologicalSpace K]

private def Fibres (r : X → Y) (i : Y → X) : Prop :=
  ∀ x, JoinedIn {z | r z = r x} (i (r x)) x

private theorem extend [PathConnectedSpace K] {r : X → Y} {i : Y → X}
    (hf : Fibres r i) (g : C(K, X)) (A : Set K) (ha : A.Nonempty)
    (b : Y) (hg : ∀ k, r (g k) = b) :
    Fibres (Attach.paste (g := g) (A := A) r (fun _ ↦ b)) (Attach.old ∘ i) := by
  let R := Attach.paste (g := g) (A := A) r (fun _ ↦ b)
  have hj (k : K) : R (Attach.join g A k) = b :=
    Attach.paste_join (f := r) (h := fun _ ↦ b) (fun k _ ↦ (hg k).symm) k
  have hold (x : X) : JoinedIn {z | R z = r x} (Attach.old (i (r x))) (Attach.old x) :=
    ((hf x).map (Attach.continuous_old g A).continuousOn).mono
      (image_subset_iff.mpr (fun _ h ↦ h))
  unfold Fibres
  apply Attach.cases
  · exact hold
  · intro k
    change JoinedIn {z | R z = R (Attach.join g A k)} (Attach.old (i (R (Attach.join g A k))))
      (Attach.join g A k)
    rw [hj]
    obtain ⟨a, ha⟩ := ha
    have h := hold (g a)
    rw [hg, ← Attach.seam g A ha] at h
    obtain ⟨p⟩ := PathConnectedSpace.joined a k
    exact h.trans ⟨p.map (Attach.continuous_join g A), fun t ↦ hj (p t)⟩

private theorem sphere_obstruction (f : C(Circle, Circle × Tag.S)) (s : Tag.S)
    (hf : ∀ z, (f z).2 = s) : ¬ AdmitsHSpaceStructure (Space f) := by
  have := sphere_cwComplexSpace
  have := PolishSpaces.sphere_homogeneous
  have := unitInterval_contractible
  have : PathConnectedSpace E := Fan.connected
  let i (x : Tag.S) := ((1 : Circle), x)
  have hi : Fibres Prod.snd i := by
    rintro ⟨z, x⟩
    obtain ⟨p⟩ := PathConnectedSpace.joined (1 : Circle) z
    exact ⟨p.map (continuous_id.prodMk (continuous_const (y := x))), fun _ ↦ rfl⟩
  let r : C(Collar f, Tag.S) := ⟨Attach.paste Prod.snd (fun _ ↦ s),
    Attach.continuous_paste (fun p _ ↦ (hf p.1).symm) continuous_snd continuous_const⟩
  have hr : Fibres r (Attach.old ∘ i) :=
    extend hi (base f) _ ⟨(1, 0), rfl⟩ s (fun p ↦ hf p.1)
  have he (p : E × I) : r (rim f p) = s :=
    Attach.paste_join (f := Prod.snd) (h := fun _ ↦ s)
      (fun q _ ↦ (hf q.1).symm) (Bouquet.unitToCircle p.2, 1)
  let R : C(Space f, Tag.S) := ⟨Attach.paste r (fun _ ↦ s),
    Attach.continuous_paste (fun p _ ↦ (he p).symm) r.continuous continuous_const⟩
  let j : C(Tag.S, Space f) := ⟨fun x ↦ incl f (.old (i x)),
    (incl f).continuous.comp ((Attach.continuous_old _ _).comp
      (continuous_const.prodMk continuous_id))⟩
  intro h
  apply sphere_not_hSpace
  refine hSpace_of_fiber_paths R j (fun _ ↦ rfl) ?_ h
  intro y
  obtain ⟨p, hp⟩ := extend hr (rim f) seam ⟨(.hub, 1), Or.inr rfl⟩ s he y
  exact ⟨p.toContinuousMap, p.source, p.target, hp⟩

private theorem finite [CWComplexSpace X] [CompactSpace X] (f : C(Circle, X)) :
    FiniteRationalHomology (Space f) := by
  obtain ⟨_, h⟩ := cw_compact_hasEuler_all X
  obtain ⟨N, hn⟩ := Filter.eventually_atTop.mp (h ℚ).bounded
  refine ⟨⟨N, fun n hN ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hn n hN
    exact (homotopyEquivSingularHomologyEquiv ℚ (equiv f) n).toEquiv.subsingleton
  · have := (h ℚ).finite n
    exact Module.Finite.equiv (homotopyEquivSingularHomologyEquiv ℚ (equiv f) n).symm

private theorem inputs [hX : CWComplexSpace X] [CompactSpace X] [PathConnectedSpace X]
    [TorsionFreeHomologySpace X] (f : C(Circle, X)) (hw : ¬ WeakLocalSimple (Space f))
    (hn : ¬ AdmitsHSpaceStructure (Space f)) {p : Pattern}
    (hp : ∀ i, (i = 2 ∨ (i = 8 ∧ ¬ AbelianFundamentalGroupSpace X) ∨
      (i = 21 ∧ ¬ TrivialFirstHomologySpace X)) ↔ p i) : Inputs p := by
  rw [← show (fun i ↦ i = 2 ∨ (i = 8 ∧ ¬ AbelianFundamentalGroupSpace X) ∨
    (i = 21 ∧ ¬ TrivialFirstHomologySpace X)) = p from funext fun i ↦ propext (hp i)]
  have := hX.t2
  have := cw_compact_metrizable (X := X)
  have := cw_compact_separable (X := X)
  have := cw_locallyPathConnected (X := X)
  have := cw_compact_finiteDimensional (X := X)
  have := circle_cwComplexSpace
  have := unitInterval_cwComplexSpace
  have := cw_locallyPathConnected (X := Circle)
  have := cw_locallyPathConnected (X := I)
  let Y := Space f
  have : PathConnectedSpace Y := pathConnectedSpace_of_homotopyEquiv (equiv f)
  have : FiniteDimensionalSpace Y := dim f
  have : MetrizableSpace Y := metrizableSpace_of_t3_secondCountable _
  have := monotoneNormal_of_metrizable (X := Y)
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := Y)
  have := SigmaLocallyFiniteKNetwork.of_basis (X := Y)
  have := SigmaLocallyFiniteKNetwork.network (X := Y)
  have : CountableSpread Y := countableSpread_of_hereditarilyLindelof
  refine ⟨Y, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ finite f, fun i hi ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte,
      true_and, false_and, false_or, or_false, not_false_eq_true, not_true_eq_false,
      not_not, iff_true, iff_false] at hi ⊢
  · exact collectionwise_of_monotoneNormal
  · exact (inferInstance : FiniteDimensionalSpace Y)
  · exact hw
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · have : ParaLindelofSpace Y := para_of_lindelof
    exact meta_of_para
  · exact vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact abelianFundamentalGroupSpace_iff_of_homotopyEquiv (equiv f)
  · exact shrinking_of_perfectlyNormal
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))
  · exact hn
  · exact (CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
      (X := Y)).trans_lt (Cardinal.cantor _)
  · exact fun h ↦ not_countableExtent_of_exists_closed_discrete_continuum_le h
      countableExtent_of_countableSpread
  · exact CompactHausdorff.secondCountable_weightAtMostContinuum
  · exact (inferInstance : BaireSpace Y)
  · exact semiContractible_of_equiv (equiv f) (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact CountablePiCharacter.of_first
  · exact trivialFirstHomologySpace_iff_of_homotopyEquiv (equiv f)
  · exact perfectlyNormal_cozeroComplemented
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv (equiv f)).mpr inferInstance
  · exact WeaklyLindelofSpace.of_lindelof
  · exact (inferInstance : CompletelyNormalSpace Y)
  · exact (inferInstance : CompactlyCoherentSpace Y)
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv (equiv f)).mpr
      cw_compact_finitelyGeneratedHomology
  · exact finiteDimensional_secondCountable_regular_countableDimensional
  · exact HomeoGroups.compact_t2_compactOpenHomeoGroup

end Book

/-- The book attached to the acyclic presentation complex changes precisely
weak local simple connectivity and commutativity of the fundamental group. -/
theorem inputs_book_nonabelian : Inputs (Generators.changes [3, 9]) := by
  have := Presentation.Five.cw
  have := Presentation.Five.compact
  have := Presentation.Five.acyclic
  have := Presentation.Five.acyclic.pathConnected
  have := Presentation.Five.cw.t2
  have := acyclic_torsionFreeHomology (X := Presentation.Five.Space)
  obtain ⟨f, hf⟩ := Book.exists_not_weak (X := Presentation.Five.Space)
    (fun _ ↦ Presentation.Five.not_abelian simplyConnected_abelianFundamentalGroup)
  have : PathConnectedSpace (Book.Space f) := pathConnectedSpace_of_homotopyEquiv (Book.equiv f)
  refine Book.inputs f hf (fun _ ↦ Presentation.Five.not_abelian
    ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv (Book.equiv f)).mp
      pathConnected_admitsHSpaceStructure_abelianFundamentalGroup)) ?_
  intro i
  simp [Generators.changes, Presentation.Five.not_abelian, acyclic_trivialFirstHomology]
  omega

/-- The book attached in a circle fibre changes precisely weak local simple
connectivity and vanishing of first homology. -/
theorem inputs_book_first : Inputs (Generators.changes [3, 22]) := by
  have := circle_cwComplexSpace
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have : CWComplexSpace (Circle × Tag.S) := prod_cwComplex_of_locallyCompact_left
  have := CircleSphereStick.torsionFreeProduct
  have ha : AbelianFundamentalGroupSpace (Circle × Tag.S) :=
    prod_abelianFundamentalGroup_iff.mpr
      ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩
  have nf : ¬ TrivialFirstHomologySpace (Circle × Tag.S) :=
    fun h ↦ circle_not_trivialFirstHomology (prod_trivialFirstHomology_reflect.1 h)
  obtain ⟨x, p, hp⟩ := Book.essential_loop circle_not_simplyConnected
  obtain ⟨g, hg⟩ := LocalHomotopy.factor_loop p
  let s := Classical.arbitrary Tag.S
  let i : C(Circle, Circle × Tag.S) := ⟨fun z ↦ (z, s), continuous_id.prodMk continuous_const⟩
  let f := i.comp g
  have hq : ¬ (p.map i.continuous).Homotopic (Path.refl (i x)) :=
    fun h ↦ hp (h.map ⟨Prod.fst, continuous_fst⟩)
  refine Book.inputs f (Book.not_weak f _ hq (fun t ↦ congrArg i (hg t)))
    (Book.sphere_obstruction f s (fun _ ↦ rfl)) ?_
  intro j
  simp [Generators.changes, ha, nf]
  omega

end TopologyByExample.IndependentProjection
