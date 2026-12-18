/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, Evgenii Pavlov, David R. MacIver
-/
module

import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Set.Card
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.Torsion
import Mathlib.Logic.Encodable.Basic
import Mathlib.NumberTheory.Padics.ProperSpace
import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.Order.PartialSups
public import Mathlib.Order.Zorn
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part02
import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.SparseTwin017
import TopologyByExample.Theorems.SparseTwin022
import TopologyByExample.Theorems.Consolidated.GeneralLayer012
import TopologyByExample.Theorems.Consolidated.GeneralLayer030
import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer032
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.Theorems.Consolidated.GeneralLayer017
import all TopologyByExample.Spaces.ManyChainsTop.Basic

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part03`

Consolidated from 23 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1089.lean
section _Consolidated_001

/-!
# TBE-OP-1089: non-metrizable locally convex spaces are discretely selective

We prove `QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscretelySelective`: every
non-metrizable Hausdorff locally convex real topological vector space is discretely selective,
that is, from every sequence of nonempty open sets one can select one point from each so that
the selected points form a closed discrete set. Selecting a point from each member of a discrete
family of open shrinkings gives such a set, since the space is `T₁`.

This is Problem 40 of V. V. Tkachuk's survey in Questions Answers Gen. Topology 41 (2023). It
follows from his theorem that a non-metrizable locally convex space has the discrete shrinking
property (Acta Math. Hungar. 170 (2023), 709–720; publisher abstract read, full text not read)
together with Proposition 5.17(a) of the survey (read), by which the discrete shrinking
property implies discrete selectivity. The proof formalized here is our own reconstruction,
not taken from the paper (see
`TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1089

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking

/-- **TBE-OP-1089** holds: every non-metrizable Hausdorff locally convex real topological vector
space is discretely selective. -/
theorem proved : QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscretelySelective := by
  intro V _ _ _ h hnm U hU
  have : T2Space V := h.1
  obtain ⟨V', z, hV', hdisc⟩ := exists_discreteFamily_shrinking h hnm U hU
  exact ⟨z, fun n => (hV' n).2.2 (hV' n).2.1,
    IsDiscreteFamily.isClosed_isDiscrete_range hdisc fun n => (hV' n).2.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1089

end
end _Consolidated_001

-- Source: TbeOp3175.lean
section _Consolidated_002

/-!
# TBE-OP-3175: non-metrizable locally convex spaces have the disjoint shrinking property

We prove `QagtPartQ3.TkachukNonmetrizableLocallyConvexDisjointShrinking`: every non-metrizable
Hausdorff locally convex real topological vector space has the disjoint shrinking property, that
is, every sequence of nonempty open sets has pairwise disjoint nonempty open subsets. This follows
from the discrete shrinking property, since the members of a discrete family are pairwise
disjoint.

This is Problem 39 of V. V. Tkachuk's survey in Questions Answers Gen. Topology 41 (2023), and
the result is due to him (Acta Math. Hungar. 170 (2023), 709–720): its publisher abstract (read;
the full text was not) states that a locally convex space has the disjoint shrinking property
if and only if its weight is uncountable, and that it has the discrete shrinking property if
and only if it is not metrizable. The survey (Proposition 5.17(a), read) notes that the
discrete shrinking property implies the disjoint one. The proof formalized here is our own
reconstruction, not taken from the paper (see
`TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3175

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking

/-- **TBE-OP-3175** holds: every non-metrizable Hausdorff locally convex real topological vector
space has the disjoint shrinking property. -/
theorem proved : QagtPartQ3.TkachukNonmetrizableLocallyConvexDisjointShrinking := by
  intro V _ _ _ h hnm U hU
  obtain ⟨V', z, hV', hdisc⟩ := exists_discreteFamily_shrinking h hnm U hU
  exact ⟨V', fun n => ⟨(hV' n).1, ⟨z n, (hV' n).2.1⟩, (hV' n).2.2⟩,
    IsDiscreteFamily.pairwise_disjoint hdisc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3175

end
end _Consolidated_002

-- Source: ComponentQuotient.lean
section _Consolidated_003

/-!
# A nonminimal quotient by the identity component

Dikranjan, He and Peng ask in *Open questions on products of minimal groups*,
QAGT 42 (2024), Question 5.10, p. 98, whether commutativity can be dropped
from Theorem 5.9(a). Our example is countably compact and minimal, has a
compact identity component, and has a nonminimal component quotient.

Let B consist of the countably supported points of the Boolean cube indexed
by the reals. It is dense in the cube but misses the nonidentity constant
function, so the closed diagonal subgroup witnesses nonminimality.

At each index take a pair of circles. Each element of B acts on the resulting
torus A by interchanging the circles at the indices in its support. Form the
semidirect product W of A by B. It is countably compact since the supports of
the second coordinates of any sequence have countable union. Its identity
component is A by connectedness of A and total disconnectedness of B.

To prove minimality, take any coarser Hausdorff group topology on W. The
compact subgroup A keeps its topology. Conjugating the point that puts
(-1,1) at each index then continuously recovers the second coordinate.
Removing that coordinate by group multiplication recovers the first as well.

The shift and product topology adapt Solutions.TbeOp0244.Wreath. The compact
truncation argument adapts Deklan Webster's proof for TBE-OP-0327.
This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Function Topology Filter TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.ComponentQuotient
open QagtPartQ3
noncomputable section

private abbrev F := Multiplicative (ZMod 2)
private abbrev B := sigmaProduct ℝ F
private abbrev A := ℝ → F → Circle
private abbrev disc : TopologicalSpace F := ⊥
attribute [local instance] disc
private instance : DiscreteTopology F := ⟨rfl⟩
private instance : IsTopologicalGroup F := by
  exact { continuous_mul := continuous_of_discreteTopology
          continuous_inv := continuous_of_discreteTopology }

private def shift : B →* MulAut A where
  toFun g := {
    toFun := fun f i j => f i (j * g.val i)
    invFun := fun f i j => f i (j * (g.val i)⁻¹)
    left_inv := fun f => by funext i j; simp only [inv_mul_cancel_right]
    right_inv := fun f => by funext i j; simp only [mul_inv_cancel_right]
    map_mul' := fun _ _ => rfl }
  map_one' := by
    apply MulEquiv.ext
    intro f
    funext i j
    change f i (j * 1) = f i j
    simp only [mul_one]
  map_mul' g h := by
    apply MulEquiv.ext
    intro f
    funext i j
    change f i (j * (g.val i * h.val i)) = f i ((j * g.val i) * h.val i)
    rw [mul_assoc]

private abbrev W := SemidirectProduct A B shift

private abbrev coords : W ≃ A × B := SemidirectProduct.equivProd
private abbrev space : TopologicalSpace W := TopologicalSpace.induced coords inferInstance
attribute [local instance] space

private theorem inducing : IsInducing coords := ⟨rfl⟩

private theorem t2 : T2Space W := coords.injective.isEmbedding_induced.t2Space
attribute [local instance] t2

private theorem left_cont : Continuous (SemidirectProduct.left : W → A) :=
  continuous_fst.comp inducing.continuous

private theorem right_cont : Continuous (SemidirectProduct.right : W → B) :=
  continuous_snd.comp inducing.continuous

private theorem shift_cont : Continuous (fun p : B × A => shift p.1 p.2) := by
  refine continuous_pi fun i => continuous_pi fun j => ?_
  let u : F × A → Circle := fun p => p.2 i (j * p.1)
  have hu : Continuous u := continuous_prod_of_discrete_left.mpr fun d =>
    (continuous_apply (j * d)).comp (continuous_apply i)
  have hi : Continuous (fun p : B × A => p.1.val i) :=
    (continuous_apply i).comp (continuous_subtypeVal.comp continuous_fst)
  exact hu.comp (hi.prodMk continuous_snd)

private theorem topGroup : IsTopologicalGroup W where
  continuous_mul := by
    apply inducing.continuous_iff.mpr
    exact ((left_cont.comp continuous_fst).mul
      (shift_cont.comp ((right_cont.comp continuous_fst).prodMk
        (left_cont.comp continuous_snd)))).prodMk
      ((right_cont.comp continuous_fst).mul (right_cont.comp continuous_snd))
  continuous_inv := by
    apply inducing.continuous_iff.mpr
    exact (shift_cont.comp (right_cont.inv.prodMk left_cont.inv)).prodMk right_cont.inv

attribute [local instance] topGroup

private abbrev inl : A →* W := SemidirectProduct.inl
private abbrev inr : B →* W := SemidirectProduct.inr

private theorem cont_inl : Continuous inl :=
  inducing.continuous_iff.mpr (continuous_id.prodMk continuous_const)

private theorem cont_inr : Continuous inr :=
  inducing.continuous_iff.mpr (continuous_const.prodMk continuous_id)

private theorem sigma_dense : DenseRange B.subtype := by
  intro x
  apply mem_closure_iff.mpr
  intro U hu hx
  obtain ⟨_, ⟨V, J, _, rfl⟩, hxJ, hJU⟩ :=
    (isTopologicalBasis_pi fun _ : ℝ =>
      isTopologicalBasis_opens (α := F)).mem_nhds_iff.mp (hu.mem_nhds hx)
  refine ⟨(J : Set ℝ).mulIndicator x, hJU ?_,
    ⟨⟨_, J.countable_toSet.mono mulSupport_mulIndicator_subset⟩, rfl⟩⟩
  intro i hi
  rw [mulIndicator_of_mem hi]
  exact hxJ i hi

private theorem not_minimal : ¬ IsMinimalGroup B := by
  let diag : F →* (ℝ → F) := MonoidHom.pi (fun _ => MonoidHom.id F)
  have hc : Continuous diag := continuous_of_discreteTopology
  have hn : diag.range ≠ ⊥ := by
    intro he
    obtain ⟨a, ha⟩ := exists_ne (1 : F)
    have hh : diag a ∈ diag.range := ⟨a, rfl⟩
    rw [he, Subgroup.mem_bot] at hh
    exact ha (congrFun hh 0)
  apply TbeOp1153.not_isMinimalGroup_of_closedSubgroup B.subtype continuous_subtypeVal
    sigma_dense diag.range (isCompact_range hc).isClosed hn
  rintro d ⟨a, he⟩
  by_cases ha : a = 1
  · exact Subtype.ext (he.symm.trans (by rw [ha, map_one]; rfl))
  have hh : (univ : Set ℝ).Countable :=
    d.property.mono fun i _ => show d.val i ≠ 1 from fun h => ha ((congrFun he i).trans h)
  exact (not_countable (α := ℝ) (countable_univ_iff.mp hh)).elim

private def pulse (j : F) : Circle := if j = 1 then Circle.exp Real.pi else 1

private def readout (b : F) : F → Circle := fun j => pulse (j * b)

private theorem readout_embedding : IsEmbedding readout := by
  apply (Continuous.isClosedEmbedding
    (continuous_of_discreteTopology (f := readout)) ?_).isEmbedding
  intro a b h
  by_contra hn
  have he := congrFun h a⁻¹
  have hne : a⁻¹ * b ≠ 1 := fun h => hn (inv_mul_eq_one.mp h)
  exact Circle.exp_pi_ne_one (by simpa [readout, pulse, hne] using he)

private def marker : A := fun _ => pulse

private theorem conjugate (w : W) :
    w * inl marker * w⁻¹ = inl (shift w.right marker) := by
  have h : w = inl w.left * inr w.right :=
    (SemidirectProduct.inl_left_mul_inr_right w).symm
  have hs : inl (shift w.right marker) = inr w.right * inl marker * (inr w.right)⁻¹ := by
    rw [← map_inv]
    exact SemidirectProduct.inl_aut _ _
  calc
    _ = inl w.left * (inr w.right * inl marker * (inr w.right)⁻¹) * (inl w.left)⁻¹ := by
      conv_lhs => rw [h]
      simp only [mul_inv_rev, mul_assoc]
    _ = _ := by
      rw [← hs, ← map_inv, ← map_mul, ← map_mul, mul_comm w.left, mul_assoc, mul_inv_cancel,
        mul_one]

private theorem minimal : IsMinimalGroup W := by
  refine ⟨topGroup, t2, ?_⟩
  have hl : ∀ U, IsOpen[space] U → IsOpen (inl ⁻¹' U) := fun _ h => cont_inl.isOpen_preimage _ h
  have hr : ∀ U, IsOpen[space] U → IsOpen (inr ⁻¹' U) := fun _ h => cont_inr.isOpen_preimage _ h
  intro t ht hg hT
  have hli : Continuous[inferInstance, t] inl :=
    ⟨fun _ hs => hl _ (ht _ hs)⟩
  have hri : Continuous[inferInstance, t] inr :=
    ⟨fun _ hs => hr _ (ht _ hs)⟩
  have he : IsEmbedding inl := (hli.isClosedEmbedding SemidirectProduct.inl_injective).isEmbedding
  have hc : Continuous (fun w : W => shift w.right marker) := by
    apply he.continuous_iff.mpr
    exact ((continuous_id.mul (continuous_const (y := inl marker))).mul continuous_id.inv).congr
      conjugate
  have hq : Continuous (fun w : W => w.right) := by
    apply IsEmbedding.subtypeVal.continuous_iff.mpr
    refine continuous_pi fun i => readout_embedding.continuous_iff.mpr ?_
    exact (continuous_apply i).comp hc
  have ha : Continuous (fun w : W => w.left) := by
    apply he.continuous_iff.mpr
    refine (continuous_id.mul (hri.comp hq).inv).congr fun w => ?_
    change w * (inr w.right)⁻¹ = inl w.left
    rw [mul_inv_eq_iff_eq_mul]
    exact (SemidirectProduct.inl_left_mul_inr_right w).symm
  apply le_antisymm _ ht
  apply continuous_id_iff_le.mp
  exact (continuous_induced_rng.mpr (ha.prodMk hq) :
    Continuous[t, space] (id : W → W))

private theorem countably_compact : CountablyCompactSpace W := by
  refine isCountablyCompact_univ_iff.mp (.of_seq_clusterPt fun x _ => ?_)
  obtain ⟨s, hs, hx⟩ := SigmaProduct.common_support (countable_range fun n => (x n).right)
  let cut : (ℝ → F) → B := fun f =>
    ⟨s.mulIndicator f, hs.mono mulSupport_mulIndicator_subset⟩
  have hc : Continuous cut := by
    refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
    by_cases hi : i ∈ s
    · simpa only [mulIndicator_of_mem hi] using (continuous_apply (A := fun _ : ℝ => F) i)
    · simp only [mulIndicator_of_notMem hi]
      exact continuous_const
  let g (p : A × (ℝ → F)) : W := ⟨p.1, cut p.2⟩
  have hg : Continuous g := inducing.continuous_iff.mpr (continuous_fst.prodMk
    (hc.comp continuous_snd))
  have hmem : ∀ n, x n ∈ range g := fun n =>
    ⟨((x n).left, (x n).right.val), SemidirectProduct.ext rfl
      (Subtype.ext (mulIndicator_eq_self.mpr (hx _ (mem_range_self n))))⟩
  obtain ⟨a, _, ha⟩ :=
    (isCompact_range hg).isCountablyCompact.seq_clusterPt x (Eventually.of_forall hmem)
  exact ⟨a, mem_univ _, ha⟩

private abbrev q : W →* B := SemidirectProduct.rightHom

private theorem component (w : W) :
    q w = 1 ↔ ∃ C : Set W, IsConnected C ∧ (1 : W) ∈ C ∧ w ∈ C := by
  constructor
  · intro h
    refine ⟨range inl, isConnected_range cont_inl, ⟨1, map_one _⟩, w.left, ?_⟩
    have hw : w.right = 1 := h
    have he := SemidirectProduct.inl_left_mul_inr_right w
    rwa [hw, map_one, mul_one] at he
  · rintro ⟨C, hc, h1, hw⟩
    have hp := (hc.image q right_cont.continuousOn).isPreconnected.subsingleton
    exact (hp (mem_image_of_mem q hw) (mem_image_of_mem q h1)).trans (map_one q)

/-- A countably compact minimal group can have a nonminimal component quotient. -/
public theorem op0681 :
    ¬ DikranjanHePengNonAbelianCountablyCompactMinimalQuotientByComponent := by
  intro h
  have ho : IsOpenMap q :=
    isOpenMap_snd.comp (coords.toHomeomorphOfIsInducing inducing).isOpenMap
  exact not_minimal (h W B q minimal countably_compact inferInstance inferInstance
    right_cont ho (fun b => ⟨inr b, rfl⟩) component)

end
end TopologyByExample.OpenProblems.Solutions.ComponentQuotient

end _Consolidated_003

-- Source: CriticalPowers/CriticalBound.lean
section _Consolidated_004

/-!
# Bounding the critical power by the continuum

A nonminimal power misses a nontrivial closed subgroup of its compact
completion. Inside that subgroup take a nontrivial first countable closed
subgroup, of cardinal at most continuum. Retain one coordinate for each
nonidentity element witnessing that it misses the original group.

The completion argument adapts Lucas Wiman's proof for 0898.
This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.CriticalPowers
open Set Function Topology TopologicalSpace Cardinal Filter
open TbeOp0898 TbeOp1153 QagtPartQ3

private theorem completion_of_dense (G : Type) [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (D : Subgroup G) (hd : Dense (D : Set G))
    [CountablyCompactSpace D] :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (ι : G →* K), IsEmbedding ι ∧ DenseRange ι := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsUniformGroup G := isUniformGroup_of_commGroup
  have htbG : TotallyBounded (univ : Set G) := by
    have h := (totallyBounded_univ_of_countablyCompact (H := D)).image
      (show UniformContinuous (Subtype.val : D → G) from uniformContinuous_subtypeVal)
    rw [image_univ, Subtype.range_coe] at h
    exact hd.closure_eq ▸ h.closure
  have _ : IsUniformAddGroup (Additive G) :=
    ⟨(uniformContinuous_div : UniformContinuous fun p : G × G => p.1 / p.2)⟩
  have _ : T0Space (Additive G) := inferInstanceAs (T0Space G)
  let C := UniformSpace.Completion (Additive G)
  have htb : TotallyBounded (univ : Set C) := by
    have h0 : TotallyBounded (univ : Set (Additive G)) :=
      htbG
    have h1 := (h0.image (UniformSpace.Completion.uniformContinuous_coe (Additive G))).closure
    rwa [image_univ, (UniformSpace.Completion.denseRange_coe).closure_range] at h1
  have _ : CompactSpace C :=
    ⟨isCompact_iff_totallyBounded_isComplete.mpr ⟨htb, isComplete_univ⟩⟩
  have _ : T2Space (Multiplicative C) := inferInstanceAs (T2Space C)
  let ι : G →* Multiplicative C :=
    { toFun := fun g => Multiplicative.ofAdd ((Additive.ofMul g : Additive G) : C)
      map_one' := congrArg Multiplicative.ofAdd (UniformSpace.Completion.coe_zero)
      map_mul' := fun a b => congrArg Multiplicative.ofAdd
        (UniformSpace.Completion.coe_add (Additive.ofMul a) (Additive.ofMul b)) }
  refine ⟨Multiplicative C, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ι, ?_, ?_⟩
  · exact (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).isEmbedding
  · exact UniformSpace.Completion.denseRange_coe

private theorem small_card (K : Type) [CommGroup K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [T2Space K] [FirstCountableTopology K] :
    #K ≤ 𝔠 := by
  let := IsTopologicalGroup.rightUniformSpace K
  have : (uniformity K).IsCountablyGenerated := Filter.comap.isCountablyGenerated _ _
  have : MetrizableSpace K := UniformSpace.metrizableSpace
  let := TopologicalSpace.metrizableSpaceMetric K
  have : SecondCountableTopology K := inferInstance
  exact TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0

variable {G K : Type} [CommGroup G] [CommGroup K] [TopologicalSpace G]
  [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K] [T2Space K]

private def extend (f : G →* K) (I : Type) : (I → G) →* (I → K) where
  toFun x i := f (x i)
  map_one' := funext fun _ ↦ map_one f
  map_mul' x y := funext fun i ↦ map_mul f (x i) (y i)

/-- Nonminimality is witnessed on at most continuum many coordinates. -/
theorem small_failure (f : G →* K) (hf : IsEmbedding f) (hd : DenseRange f)
    (I : Type) (h : ¬ IsMinimalGroup (I → G)) :
    ∃ J : Type, #J ≤ 𝔠 ∧ ¬ IsMinimalGroup (J → G) := by
  have he : IsEmbedding (extend f I) :=
    IsEmbedding.piMap (fun _ : I ↦ hf)
  obtain ⟨N, hn, hn', hmiss⟩ : ∃ N : Subgroup (I → K), IsClosed (N : Set (I → K)) ∧
      N ≠ ⊥ ∧ ∀ d, d ≠ 1 → extend f I d ∉ N := by
    by_contra! hbad
    exact h (isMinimalGroup_of_forall_closedSubgroup (extend f I) he.toIsInducing
      he.injective hbad)
  have : CompactSpace N := isCompact_iff_compactSpace.mp hn.isCompact
  obtain ⟨a, ha⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hn'
  obtain ⟨M, hc, hne, hfc⟩ := exists_closed_firstCountable_subgroup ha
  have : CompactSpace M := isCompact_iff_compactSpace.mp hc.isCompact
  let J := {x : M // x ≠ 1}
  have aux (x : J) : ∃ i, x.val.val.val i ∉ Set.range f := by
    by_contra! hall
    choose d hd' using hall
    have eq : extend f I d = x.val.val.val := funext hd'
    have hne' : d ≠ 1 := by
      rintro rfl
      apply x.property
      apply Subtype.ext
      apply Subtype.ext
      exact eq.symm.trans (map_one _)
    exact hmiss d hne' (eq.symm ▸ x.val.val.property)
  choose select hsel using aux
  let r : M →* (J → K) :=
    { toFun := fun x j ↦ x.val.val (select j)
      map_one' := rfl
      map_mul' := fun _ _ ↦ rfl }
  have hr : Continuous r := continuous_pi fun j ↦
    (continuous_apply (A := fun _ : I ↦ K) (select j)).comp
      (show Continuous (fun x : M ↦ x.val.val) from
        continuous_subtypeVal.comp continuous_subtypeVal)
  have hrn : r.range ≠ ⊥ := by
    intro heq
    obtain ⟨x, hx⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hne
    let j : J := ⟨x, hx⟩
    have hrx : r x ∈ r.range := ⟨x, rfl⟩
    rw [heq, Subgroup.mem_bot] at hrx
    exact hsel j ⟨1, (map_one f).trans (congrFun hrx j).symm⟩
  refine ⟨J, (mk_le_of_injective (Subtype.val_injective (p := fun x : M ↦ x ≠ 1))).trans
    (small_card M), ?_⟩
  have hj : IsEmbedding (extend f J) := IsEmbedding.piMap (fun _ : J ↦ hf)
  have hjd : DenseRange (extend f J) := DenseRange.piMap (fun _ : J ↦ hd)
  apply not_isMinimalGroup_of_closedSubgroup (extend f J) hj.continuous hjd r.range
    (isCompact_range hr).isClosed hrn
  rintro d ⟨x, hx⟩
  by_cases hx' : x = 1
  · apply hj.injective
    rw [← hx, hx', map_one, map_one]
  · let j : J := ⟨x, hx'⟩
    exact (hsel j ⟨d j, (congrFun hx j).symm⟩).elim

/-- A nonminimal power can already be detected in at most continuum many coordinates. -/
theorem critical_le (hm : IsMinimalGroup G) (hs : IsStronglyPseudocompactGroup G) :
    critPowerMinimality G ≤ 𝔠 := by
  obtain ⟨_, _, D, hd, hc⟩ := hs
  have := hm.1
  have := hm.2.1
  unfold critPowerMinimality
  by_cases h : ∀ I : Type, IsMinimalGroup (I → G)
  · exact (csInf_le (OrderBot.bddBelow _) (Or.inr ⟨rfl, h⟩)).trans
      (one_lt_aleph0.trans aleph0_lt_continuum).le
  push Not at h
  obtain ⟨I, hi⟩ := h
  obtain ⟨K, _, _, _, _, _, f, hf, hfd⟩ := completion_of_dense G D hd
  obtain ⟨J, hj, hj'⟩ := small_failure f hf hfd I hi
  exact (csInf_le (OrderBot.bddBelow _) (Or.inl ⟨J, rfl, hj'⟩)).trans hj

end TopologyByExample.OpenProblems.Solutions.CriticalPowers

end
end _Consolidated_004

-- Source: SigmaCritical.lean
section _Consolidated_005

/-!
# A σ-compact abelian group whose first nonminimal power is uncountable

This answers the countability question in Dikranjan, He and Peng,
*Open questions on products of minimal groups*, QAGT 42 (2024), Problem 4.21.
We construct a dense subgroup H of the 2-adic integers. Any countable family
of 2-adic integers can be multiplied into H by one nonzero scalar. This makes
each countable power minimal by the closed subgroup criterion from 1153.
But H misses every 2^a/3, so the power indexed by all 2-adic integers misses
a nontrivial compact line except at zero.

Write χ_m(x) for the residue modulo 2^m divided by 2^m in the circle.
At step i we double the precision from m = 2^i to 2m. Assign each step
a dimension k by unpairing i, so every dimension occurs infinitely often.
For the first k entries of a given sequence, choose an extension of the
current multiplier minimizing the maximum norm of the k characters χ_{2m}.

The attainable vectors form a coset of the subgroup of vectors at precision m.
That subgroup contains all vectors chosen at previous steps of dimension k.
Thus whenever the minimum exceeds 1/(k+1), the chosen vector is separated
from every earlier such vector. Compactness of the k-torus gives a bound B(k)
on the number of failures, independent of the sequence.

Define H by allowing a single integer C to multiply both the threshold and
the bound in all dimensions. This gives a countable union of closed sets.
The jth coordinate of the scaled sequence passes with C = j+1, since at
dimensions k ≤ j the relaxed threshold is at least one.

The continuity argument follows Lucas Wiman's residue calculation for
Hilbert–Smith. This proof was developed by Codex (OpenAI GPT-6) under the
direction of Evgenii Pavlov.
-/

open Set Function Filter Topology Cardinal
namespace TopologyByExample.OpenProblems.Solutions.SigmaCritical
noncomputable section

local notation "R" => ℤ_[2]
local notation "T" => UnitAddCircle

private def χ (m : ℕ) : R →+ T :=
  ZMod.toAddCircle.comp (PadicInt.toZModPow m).toAddMonoidHom

private theorem cont (m : ℕ) : Continuous (χ m) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  refine (continuousAt_const (y := χ m x)).congr_of_eventuallyEq ?_
  have hp : 0 < (2 : ℝ) ^ (-(m : ℤ)) := by positivity
  filter_upwards [Metric.ball_mem_nhds x hp] with y hy
  have h : ‖y - x‖ ≤ (2 : ℝ) ^ (-(m : ℤ)) := by
    exact le_of_lt (by simpa only [Metric.mem_ball, dist_eq_norm] using hy)
  rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, PadicInt.norm_le_pow_iff_mem_span_pow,
    ← PadicInt.ker_toZModPow, RingHom.mem_ker, map_sub, sub_eq_zero] at h
  exact congrArg ZMod.toAddCircle h

private theorem compat (m : ℕ) (x : R) : χ (m + m) ((2 : R) ^ m * x) = χ m x := by
  refine congrFun (PadicInt.denseRange_natCast.equalizer ((cont (m + m)).comp
    (show Continuous (fun y : R ↦ (2 : R) ^ m * y) by fun_prop)) (cont m) ?_) x
  funext a
  change ZMod.toAddCircle (PadicInt.toZModPow (m + m) ((2 : R) ^ m * (a : R))) =
    ZMod.toAddCircle (PadicInt.toZModPow m (a : R))
  rw [map_mul, map_pow, map_ofNat, map_natCast, map_natCast,
    show (2 : ZMod (2 ^ (m + m))) ^ m * a = ↑((2 : ℕ) ^ m * a) by push_cast; rfl,
    ZMod.toAddCircle_natCast, ZMod.toAddCircle_natCast]
  congr 1
  push_cast
  rw [pow_add]
  field_simp

private theorem zero_high {m n : ℕ} (h : n ≤ m) (x : R) :
    χ n ((2 : R) ^ m * x) = 0 := by
  have he : PadicInt.toZModPow n ((2 : R) ^ m * x) = 0 := by
    rw [← RingHom.mem_ker, PadicInt.ker_toZModPow, Ideal.mem_span_singleton]
    exact dvd_mul_of_dvd_left (pow_dvd_pow _ h) _
  change ZMod.toAddCircle (PadicInt.toZModPow n _) = _
  rw [he, map_zero]

private def vec (x : ℕ → R) (k m : ℕ) (t : R) : Fin k → T :=
  fun i ↦ χ m (t * x i)

private theorem nest (x : ℕ → R) (k : ℕ) {i j : ℕ} (h : i ≤ j) (t : R) :
    ∃ u, vec x k (2 ^ j) u = vec x k (2 ^ i) t := by
  induction j, h using Nat.le_induction with
  | base => exact ⟨t, rfl⟩
  | succ j _ ih =>
    obtain ⟨u, hu⟩ := ih
    refine ⟨(2 : R) ^ (2 ^ j) * u, ?_⟩
    rw [← hu, pow_succ, mul_two]
    funext a
    simp only [vec, mul_assoc, compat]

private def step (x : ℕ → R) (i : ℕ) (t : R) : Prop :=
  ∀ u : R, ‖vec x i.unpair.1 (2 ^ (i + 1)) t‖ ≤
    ‖vec x i.unpair.1 (2 ^ (i + 1)) (t + (2 : R) ^ (2 ^ i) * u)‖

private theorem step_closed (x : ℕ → R) (i : ℕ) : IsClosed {t | step x i t} := by
  have hc : Continuous (vec x i.unpair.1 (2 ^ (i + 1))) :=
    continuous_pi fun _ ↦ (cont _).comp (continuous_id.mul continuous_const)
  simp only [step, ofPred_forall]
  exact isClosed_iInter fun u ↦ isClosed_le hc.norm
    (hc.comp (continuous_id.add continuous_const)).norm

/-- Choose a single multiplier realizing all the successive minima. -/
private theorem choose_all (x : ℕ → R) :
    ∃ t : R, t ≠ 0 ∧ ∀ i, step x i t := by
  let S (n : ℕ) := {t : R | χ 1 t = χ 1 1 ∧ ∀ i < n, step x i t}
  have closed (n) : IsClosed (S n) := by
    simp only [S, ofPred_and, ofPred_forall]
    exact (isClosed_eq (cont _) continuous_const).inter
      (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ step_closed x i)
  have ne (n) : (S n).Nonempty := by
    induction n with
    | zero => exact ⟨1, rfl, by simp only [not_lt_zero, IsEmpty.forall_iff, implies_true]⟩
    | succ n ih =>
      obtain ⟨t, ht, hs⟩ := ih
      let b := (2 : R) ^ (2 ^ n)
      let f (u : R) := ‖vec x n.unpair.1 (2 ^ (n + 1)) (t + b * u)‖
      have hf : Continuous f := Continuous.norm (continuous_pi fun j ↦ (cont _).comp
        ((continuous_const.add (continuous_const.mul continuous_id)).mul continuous_const))
      obtain ⟨a, _, ha⟩ := isCompact_univ.exists_isMinOn univ_nonempty hf.continuousOn
      refine ⟨t + b * a, ?_, ?_⟩
      · rw [map_add, ht, zero_high (by exact Nat.one_le_pow n 2 (by decide)), add_zero]
      intro i hi
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with h | rfl
      · have eq (y : R) :
            vec x i.unpair.1 (2 ^ (i + 1)) (y + b * a) = vec x i.unpair.1 (2 ^ (i + 1)) y := by
          funext j
          simp only [vec, add_mul, map_add, b, mul_assoc,
            zero_high (pow_le_pow_right₀ (by decide : 1 ≤ (2 : ℕ)) h), add_zero]
        intro u
        rw [eq, add_right_comm, eq]
        exact hs i h u
      · intro u
        have H : f a ≤ f (a + u) := ha (mem_univ _)
        simpa only [f, b, mul_add, add_assoc] using H
  obtain ⟨t, ht⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
    (fun n _ h ↦ ⟨h.1, fun i hi ↦ h.2 i (by omega)⟩) ne (closed 0).isCompact closed
  rw [mem_iInter] at ht
  refine ⟨t, ?_, fun i ↦ (ht (i + 1)).2 i (by omega)⟩
  rintro rfl
  have h := (ht 0).1
  change ZMod.toAddCircle (PadicInt.toZModPow 1 0) = ZMod.toAddCircle (PadicInt.toZModPow 1 1) at h
  rw [ZMod.toAddCircle_inj, map_zero, map_one] at h
  exact (by decide : (0 : ZMod (2 ^ 1)) ≠ 1) h

/-- A packing bound in each fixed dimension. -/
private theorem packing (k : ℕ) :
    ∃ n : ℕ, ∀ (s : Finset ℕ) (y : ℕ → Fin k → T),
    (∀ i ∈ s, ∀ j ∈ s, i < j → (1 : ℝ) / (k + 1) < dist (y j) (y i)) → s.card ≤ n := by
  let r : ℝ := 1 / (k + 1)
  obtain ⟨A, _, ha, hc⟩ := (isCompact_univ (X := Fin k → T)).finite_cover_balls
    (show 0 < r / 2 by unfold r; positivity)
  refine ⟨ha.toFinset.card, fun s y h ↦ ?_⟩
  have hv (i : ℕ) : ∃ z ∈ A, dist (y i) z < r / 2 :=
    by simpa only [Metric.mem_ball, exists_prop] using mem_iUnion₂.mp (hc (mem_univ (y i)))
  choose f hf hg using hv
  apply Finset.card_le_card_of_injOn f (fun i _ ↦ ha.mem_toFinset.mpr (hf i))
  have neq (i) (hi : i ∈ s) (j) (hj : j ∈ s) (hij : i < j) (e : f i = f j) : False := by
    have d := dist_triangle_right (y j) (y i) (f i)
    have a := hg j
    rw [← e] at a
    have b : r < dist (y j) (y i) := h i hi j hj hij
    linarith [hg i]
  intro i hi j hj e
  exact le_antisymm (le_of_not_gt fun h ↦ neq j hj i hi h e.symm)
    (le_of_not_gt fun h ↦ neq i hi j hj h e)

private def B (k : ℕ) := (packing k).choose
private def test (i : ℕ) := χ (2 ^ (i + 1))

private def passes (C : ℕ) (z : R) : Prop :=
  ∀ (k : ℕ) (s : Finset ℕ), (∀ i ∈ s, (Nat.unpair i).1 = k) →
    (∀ i ∈ s, (C : ℝ) / (k + 1) < ‖test i z‖) → s.card ≤ C * B k

/-- A failed step contributes a new separated point. -/
private theorem pass_step (x : ℕ → R) (t : R) (ht : ∀ i, step x i t) (a : ℕ) :
    passes (a + 1) (t * x a) := by
  intro k s hk h
  have ha : a < k ∨ s = ∅ := by
    by_cases e : s = ∅
    · exact Or.inr e
    obtain ⟨i, hi⟩ := Finset.ne_empty_iff_nonempty.mp e
    have hl := h i hi
    have hu := AddCircle.norm_le_half_period 1 (x := test i (t * x a)) one_ne_zero
    norm_num at hl hu
    left
    by_contra! hh
    rw [div_lt_iff₀ (by positivity)] at hl
    nlinarith [show (k : ℝ) ≤ a by exact_mod_cast hh]
  rcases ha with ha | rfl
  · let y (i : ℕ) := vec x k (2 ^ (i + 1)) t
    refine ((packing k).choose_spec s y ?_).trans (Nat.le_mul_of_pos_left _ (by omega))
    intro i hi j hj hij
    have lo : 1 / ((k : ℝ) + 1) < ‖y j‖ := by
      refine lt_of_le_of_lt ?_ ((h j hj).trans_le (norm_le_pi_norm (y j) (⟨a, ha⟩ : Fin k)))
      exact div_le_div_of_nonneg_right (by simp) (by positivity)
    obtain ⟨u, hu⟩ := nest x k (show i + 1 ≤ j from hij) t
    have he : y j - y i = vec x k (2 ^ (j + 1)) (t + (2 : R) ^ (2 ^ j) * -u) := by
      change y j - vec x k (2 ^ (i + 1)) t = _
      rw [← hu]
      funext z
      simp only [y, vec, Pi.sub_apply, add_mul, map_add, mul_assoc, neg_mul,
        pow_succ 2 j, mul_two, compat, map_neg, sub_eq_add_neg]
    rw [dist_eq_norm, he]
    have hv := ht j (-u)
    rw [hk j hj] at hv
    exact lo.trans_le hv
  · simp only [Finset.card_empty, zero_le]

private theorem pass_closed (C : ℕ) : IsClosed {z | passes C z} := by
  have eq : {z | passes C z} =
      ⋂ k : ℕ, ⋂ s : Finset ℕ, ⋂ (_ : ∀ i ∈ s, (Nat.unpair i).1 = k),
        ⋂ (_ : C * B k < s.card), ⋃ i ∈ s, {z | ‖test i z‖ ≤ (C : ℝ) / (k + 1)} := by
    ext z
    simp only [passes, mem_ofPred_eq, mem_iInter, mem_iUnion]
    constructor
    · intro h k s hk hc
      by_contra! hh
      exact hc.not_ge (h k s hk hh)
    · intro h k s hk hh
      by_contra! hc
      obtain ⟨i, hi, he⟩ := h k s hk hc
      exact (hh i hi).not_ge he
  rw [eq]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun s ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_biUnion_finset fun i _ ↦
      isClosed_le (cont _).norm continuous_const

private theorem pass_add {C D : ℕ} {x y : R} (hx : passes C x) (hy : passes D y) :
    passes (C + D) (x + y) := by
  classical
  intro k s hk h
  let P (i : ℕ) := (C : ℝ) / (k + 1) < ‖test i x‖
  have h1 := hx k (s.filter P) (fun i hi ↦ hk i (Finset.mem_filter.mp hi).1)
    (fun _ hi ↦ (Finset.mem_filter.mp hi).2)
  have h2 : (s.filter (fun i ↦ ¬P i)).card ≤ D * B k := by
    apply hy k _ (fun i hi ↦ hk i (Finset.mem_filter.mp hi).1)
    intro i hi
    obtain ⟨his, hn⟩ := Finset.mem_filter.mp hi
    have ht := h i his
    rw [map_add, Nat.cast_add, add_div] at ht
    exact lt_of_not_ge fun hh ↦ ht.not_ge
      ((norm_add_le _ _).trans (add_le_add (not_lt.mp hn) hh))
  rw [add_mul, ← Finset.card_filter_add_card_filter_not (s := s) P]
  exact Nat.add_le_add h1 h2

private abbrev A := Multiplicative R

private def H : Subgroup A where
  carrier := {z | ∃ C, passes C z.toAdd}
  one_mem' := by
    refine ⟨0, fun k s _ h ↦ ?_⟩
    have hs : s = ∅ := Finset.eq_empty_of_forall_notMem fun i hi ↦ by simpa using h i hi
    simp only [hs, Finset.card_empty, zero_mul, Std.le_refl]
  mul_mem' := by
    rintro a b ⟨c, hc⟩ ⟨d, hd⟩
    exact ⟨_, pass_add hc hd⟩
  inv_mem' := by
    rintro a ⟨c, hc⟩
    exact ⟨c, fun k s hk h ↦ hc k s hk fun i hi ↦ by simpa using h i hi⟩

private theorem sigma : SigmaCompactSpace H := by
  have h : IsSigmaCompact (H : Set A) := by
    rw [show (H : Set A) = ⋃ C : ℕ, {z : A | passes C z.toAdd} by
      ext z; rw [mem_iUnion]; rfl]
    exact isSigmaCompact_iUnion _ fun i ↦
      (show IsClosed {z : A | passes i z.toAdd} from pass_closed i).isCompact.isSigmaCompact
  exact isSigmaCompact_iff_sigmaCompactSpace.mp h

/-- A 2-adic integer of the form 2^a/3 fails every sufficiently precise test. -/
private theorem away {z : R} {a n : ℕ} (hz : 3 * z = 2 ^ a) (hn : a < n) :
    1 / 7 < ‖χ n z‖ := by
  let r := (PadicInt.toZModPow n z).val
  let N : ℕ := 2 ^ n
  have hN : 0 < N := by unfold N; positivity
  have hd : 2 * 2 ^ a ≤ N := by
    rw [mul_comm, ← pow_succ]
    exact pow_le_pow_right₀ (by decide) hn
  have hmod : 2 ^ a ≡ 3 * r [MOD N] := by
    rw [← ZMod.natCast_eq_natCast_iff]
    have h := congrArg (PadicInt.toZModPow n) hz
    unfold N r
    push_cast
    rw [ZMod.natCast_zmod_val]
    rw [map_mul, map_pow, map_ofNat, map_ofNat] at h
    exact h.symm
  change 2 ^ a % N = 3 * r % N at hmod
  have hne : 3 * r ≠ 2 ^ a := by
    intro h
    have he : 3 ∣ 2 ^ a := ⟨r, h.symm⟩
    exact (by decide : ¬ 3 ∣ 2) (Nat.prime_three.dvd_of_dvd_pow he)
  have hl : N ≤ 3 * r := by
    by_contra! h
    exact hne ((Nat.mod_eq_of_lt h).symm.trans
      (hmod.symm.trans (Nat.mod_eq_of_lt (by omega))))
  have hu : 3 * r ≤ 2 * N + 2 ^ a := by
    obtain ⟨b, hb⟩ := Nat.ModEq.dvd' hmod
    have hr : r < N := ZMod.val_lt _
    have h : b < 3 := by
      by_contra! hg
      have := Nat.mul_le_mul_left N hg
      omega
    have := Nat.mul_le_mul_left N (show b ≤ 2 by omega)
    omega
  change _ < ‖ZMod.toAddCircle (PadicInt.toZModPow n z)‖
  rw [ZMod.toAddCircle_apply, UnitAddCircle.norm_eq]
  change 1 / 7 < |(r : ℝ) / N - ↑(round ((r : ℝ) / N))|
  have h₁ : 1 / 7 < (r : ℝ) / N := by
    rw [lt_div_iff₀ (by positivity)]
    linarith [show (N : ℝ) ≤ 3 * r by exact_mod_cast hl, show (0 : ℝ) < N by positivity]
  have h₂ : (r : ℝ) / N ≤ 5 / 6 := by
    rw [div_le_iff₀ (by positivity)]
    linarith [show 6 * (r : ℝ) ≤ 5 * N by exact_mod_cast (by omega : 6 * r ≤ 5 * N)]
  generalize round ((r : ℝ) / N) = j
  rcases le_or_gt j 0 with hj | hj
  · exact lt_of_lt_of_le (by linarith [show (j : ℝ) ≤ 0 by exact_mod_cast hj] :
      1 / 7 < (r : ℝ) / N - j) (le_abs_self _)
  · have hj' : (1 : ℝ) ≤ j := by exact_mod_cast (by omega : 1 ≤ j)
    exact lt_of_lt_of_le (by linarith : 1 / 7 < -((r : ℝ) / N - j)) (neg_le_abs _)

private theorem outside {z : R} {a : ℕ} (hz : 3 * z = 2 ^ a) :
    Multiplicative.ofAdd z ∉ H := by
  rintro ⟨C, hc⟩
  let k := 7 * C
  let f (j : ℕ) := Nat.pair k (a + j)
  let s := (Finset.range (C * B k + 1)).image f
  have he : s.card = C * B k + 1 := by
    rw [Finset.card_image_of_injective _ (show Injective f by
      intro i j h
      exact Nat.add_left_cancel (Nat.pair_eq_pair.mp h).2), Finset.card_range]
  have hs : s.card ≤ C * B k := by
    refine hc k s ?_ ?_
    · intro i hi
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      simp only [Nat.unpair_pair, f]
    · intro i hi
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      have hi : a + j ≤ f j := Nat.right_le_pair _ _
      have hj : f j + 1 < 2 ^ (f j + 1) := Nat.lt_two_pow_self
      refine lt_trans ?_ (away hz (by omega : a < 2 ^ (f j + 1)))
      rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
      unfold k
      push_cast
      linarith
  omega

private theorem dense : Dense (H : Set A) := by
  have h1 : Multiplicative.ofAdd (1 : R) ∈ H := by
    refine ⟨1, fun k s hk h ↦ ?_⟩
    have hs : s = ∅ := by
      by_contra! hn
      obtain ⟨i, hi⟩ := hn
      have hl := h i hi
      let n := 2 ^ (i + 1)
      have hi' : i + 1 < n := Nat.lt_two_pow_self
      have he : k ≤ i := (hk i hi) ▸ Nat.unpair_left_le i
      have hN : k + 1 < 2 ^ n := by have := Nat.lt_two_pow_self (n := n); omega
      have hp : 2 ≤ 2 ^ n := by omega
      change (↑(1 : ℕ) : ℝ) / (k + 1) < ‖ZMod.toAddCircle (PadicInt.toZModPow n 1)‖ at hl
      rw [map_one, show (1 : ZMod (2 ^ n)) = ↑(1 : ℕ) by simp, ZMod.toAddCircle_natCast,
        (AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr, abs_of_pos (by positivity)] at hl
      · rw [Nat.cast_one] at hl
        exact hl.not_ge (one_div_le_one_div_of_le (by positivity) (by exact_mod_cast hN.le))
      · rw [abs_of_pos (by positivity), abs_one, Nat.cast_one]
        exact one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast hp)
    simp only [hs, Finset.card_empty, one_mul, zero_le]
  have hd : DenseRange (fun n : ℕ ↦ Multiplicative.ofAdd (n : R)) := PadicInt.denseRange_natCast
  apply hd.mono
  rintro _ ⟨n, rfl⟩
  have he : Multiplicative.ofAdd (n : R) = Multiplicative.ofAdd (1 : R) ^ n := by
    apply Multiplicative.toAdd.injective
    change (n : R) = n • (1 : R)
    simp only [nsmul_eq_mul, mul_one]
  change Multiplicative.ofAdd (n : R) ∈ H
  rw [he]
  exact H.pow_mem h1 n

private def scale (a : R) (x : A) : A := Multiplicative.ofAdd (a * x.toAdd)

/-- Closed subgroups are stable under 2-adic scaling. -/
private theorem scale_mem {J : Type} (N : Subgroup (J → A)) (h : IsClosed (N : Set (J → A)))
    {x : J → A} (hx : x ∈ N) (a : R) : (fun j ↦ scale a (x j)) ∈ N := by
  let f (a : R) : J → A := fun j ↦ scale a (x j)
  have hc : Continuous f := continuous_pi fun j ↦
    (show Continuous (fun a : R ↦ a * (x j).toAdd) by fun_prop)
  apply PadicInt.denseRange_natCast.induction_on a (p := fun a ↦ f a ∈ N) (h.preimage hc)
  intro k
  have he : f k = x ^ k := by
    funext j
    rw [Pi.pow_apply]
    apply Multiplicative.toAdd.injective
    change (k : R) * (x j).toAdd = k • (x j).toAdd
    exact (nsmul_eq_mul _ _).symm
  rw [he]
  exact N.pow_mem hx _

private theorem scale_inj (a : R) (ha : a ≠ 0) (x : A) (h : scale a x = 1) : x = 1 := by
  apply Multiplicative.toAdd.injective
  have he : a * x.toAdd = 0 := congrArg Multiplicative.toAdd h
  exact (mul_eq_zero.mp he).resolve_left ha

private def embed (H : Subgroup A) (J : Type) : (J → H) →* (J → A) where
  toFun x j := (x j).val
  map_one' := rfl
  map_mul' _ _ := rfl

private theorem rescale {J : Type} [Countable J] (x : J → A) :
    ∃ a : R, a ≠ 0 ∧ ∀ j, scale a (x j) ∈ H := by
  rcases isEmpty_or_nonempty J with ho | ho
  · exact ⟨1, one_ne_zero, fun j ↦ isEmptyElim j⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat J
  let y (i : ℕ) := (x (f i)).toAdd
  obtain ⟨t, ht, hs⟩ := choose_all y
  refine ⟨t, ht, fun j ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hf j
  exact ⟨_, pass_step y t hs i⟩

private theorem small_power (J : Type) [Countable J] :
    IsMinimalGroup (J → H) := by
  let g := embed H J
  have he : IsEmbedding g := IsEmbedding.piMap (fun _ : J ↦ IsEmbedding.subtypeVal)
  apply TbeOp1153.isMinimalGroup_of_forall_closedSubgroup g he.toIsInducing he.injective
  intro N hc hn
  obtain ⟨⟨x, hx⟩, hne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hn
  have hx' : x ≠ 1 := fun he ↦ hne (Subtype.ext he)
  obtain ⟨a, ha, h⟩ := rescale x
  refine ⟨fun j ↦ ⟨_, h j⟩, ?_, scale_mem N hc hx a⟩
  intro hy
  apply hx'
  exact funext fun j ↦ scale_inj a ha (x j) (congrArg Subtype.val (congrFun hy j))

private theorem single_minimal : IsMinimalGroup H := by
  apply TbeOp1153.isMinimalGroup_of_forall_closedSubgroup H.subtype
    IsInducing.subtypeVal Subtype.val_injective
  intro N hc hn
  obtain ⟨⟨x, hx⟩, hne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hn
  have hx' : x ≠ 1 := fun he ↦ hne (Subtype.ext he)
  obtain ⟨a, ha, h⟩ := rescale (fun _ : Unit ↦ x)
  let p : (Unit → A) →* A := Pi.evalMonoidHom _ ()
  have hy : (fun _ : Unit ↦ x) ∈ N.comap p := hx
  exact ⟨⟨_, h ()⟩, fun he ↦ hx' (scale_inj a ha x (congrArg Subtype.val he)),
    scale_mem _ (hc.preimage (continuous_apply ())) hy a⟩

private def line : A →* (R → A) where
  toFun t a := Multiplicative.ofAdd (t.toAdd * a)
  map_one' := by
    funext a
    apply Multiplicative.toAdd.injective
    exact zero_mul a
  map_mul' := by
    intro x y
    funext a
    apply Multiplicative.toAdd.injective
    exact add_mul x.toAdd y.toAdd a

/-- In the full power the line of all multiples witnesses failure of minimality. -/
private theorem large_failure : ¬ IsMinimalGroup (R → H) := by
  let g := embed H R
  have he : IsEmbedding g := IsEmbedding.piMap (fun _ : R ↦ IsEmbedding.subtypeVal)
  have hd' : DenseRange (@Subtype.val A (fun x ↦ x ∈ H)) :=
    dense.mono (fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩)
  have hg : DenseRange g := DenseRange.piMap (fun _ : R ↦ hd')
  have hc : Continuous line := continuous_pi fun a ↦
    (show Continuous (fun t : R ↦ t * a) by fun_prop)
  have hN : IsClosed (line.range : Set (R → A)) := (isCompact_range hc).isClosed
  have hn : line.range ≠ ⊥ := by
    obtain ⟨a, ha⟩ := exists_ne (1 : A)
    intro h
    have hm : line a ∈ line.range := ⟨a, rfl⟩
    rw [h, Subgroup.mem_bot] at hm
    apply ha
    apply Multiplicative.toAdd.injective
    have he : a.toAdd * 1 = 0 := congrArg Multiplicative.toAdd (congrFun hm 1)
    rwa [mul_one] at he
  apply TbeOp1153.not_isMinimalGroup_of_closedSubgroup g he.continuous hg _ hN hn
  rintro d ⟨a, ha⟩
  have ha1 : a = 1 := by
    apply Multiplicative.toAdd.injective
    by_contra hn
    let t := a.toAdd
    have ht : t ≠ 0 := hn
    let b : R := ↑(PadicInt.unitCoeff ht)⁻¹
    have heq : t * b = (2 : R) ^ t.valuation := by
      calc
        t * b = (↑(PadicInt.unitCoeff ht) * (2 : R) ^ t.valuation) * b := by
          exact congrArg (· * b) (by simpa only [Nat.cast_ofNat] using PadicInt.unitCoeff_spec ht)
        _ = _ := by rw [mul_right_comm]; simp only [Units.mul_inv, one_mul, b]
    have h3 : IsUnit (3 : R) := PadicInt.isUnit_iff.mpr (by
      simpa using (PadicInt.norm_natCast_eq_one_iff (p := 2) (n := 3)).mpr (by decide))
    obtain ⟨c, hc⟩ := isUnit_iff_dvd_one.mp h3
    have hout : 3 * (t * (b * c)) = 2 ^ t.valuation := by
      rw [← mul_assoc t, heq, mul_left_comm, ← hc, mul_one]
    apply outside hout
    change line a (b * c) ∈ H
    rw [ha]
    exact (d _).property
  apply he.injective
  rw [← ha, ha1, map_one, map_one]

open QagtPartQ3

/-- A σ-compact minimal abelian group can have uncountable critical power. -/
public theorem op1555 : ¬ DikranjanHePengSigmaCompactAbelianCritPowerCountable := by
  intro h
  have ht := h H single_minimal sigma
  refine aleph0_lt_aleph_one.not_ge (le_trans ?_ ht)
  unfold critPowerMinimality
  refine le_csInf ⟨#R, .inl ⟨R, rfl, large_failure⟩⟩ ?_
  rintro _ (⟨J, rfl, hj⟩ | ⟨_, hall⟩)
  · rw [aleph_one_le_iff]
    by_contra! hh
    have := mk_le_aleph0_iff.mp hh
    exact hj (small_power J)
  · exact (large_failure (hall R)).elim

end
end TopologyByExample.OpenProblems.Solutions.SigmaCritical

end _Consolidated_005

-- Source: Solenoid.lean
section _Consolidated_006

/-!
# Prüfer groups are minimizable modulo compact

Dikranjan, He and Peng ask which primes p give a Prüfer group that is
minimizable modulo compact in *Open questions on products of minimal
groups*, QAGT 42 (2024), Question 2.4, p. 83. They conjecture that no
prime works. We find that every prime works.

Let T be the circle and S the universal solenoid, realized as the group
of all homomorphisms ℚ → T with the topology of pointwise convergence.
It is compact as a closed subgroup of a product of circles, and torsion-free
because ℚ is divisible. Evaluation at 1 is a continuous surjection π onto T.

Take any nonzero subgroup P of T. The inverse image H of P under π has
compact kernel and quotient P. To prove H minimal, let N be a nonzero
closed subgroup of S and take x ≠ 0 in N. If π(x) has finite order n,
then nx is a nonzero element of N in the kernel. Otherwise π(N) is a
closed subgroup containing a dense cyclic subgroup, so π(N) = T. Thus
in either case H meets N nontrivially. The minimality criterion applies.

Finally take P to consist of the points killed by powers of p. We check
the defining properties of the Prüfer group, including divisibility
and the exact number of points killed by p.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Function Topology TopologicalSpace Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.Solenoid
open QagtPartQ3 TbeOp1153
noncomputable section

local notation "T" => AddCircle (1 : ℝ)

private abbrev P (p : ℕ) := AddCommGroup.primaryComponent T p

private theorem div_prime (p q : ℕ) (hp : p.Prime) (hq : q.Prime) (x : P p) :
    ∃ y : P p, q • y = x := by
  obtain ⟨k, hk⟩ := AddCommGroup.mem_primaryComponent.mp x.property
  by_cases he : p = q
  · subst q
    obtain ⟨a, ha⟩ := QuotientAddGroup.mk_surjective x.val
    let b : T := ↑(a / (p : ℝ))
    have hb : p • b = x.val := by
      rw [show b = ↑(a / (p : ℝ)) by rfl, ← AddCircle.coe_nsmul, nsmul_eq_mul,
        mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr hp.ne_zero)]
      exact ha
    refine ⟨⟨b, AddCommGroup.mem_primaryComponent.mpr ⟨k+1, ?_⟩⟩, Subtype.ext hb⟩
    rw [pow_succ, mul_smul, hb, hk]
  · have hc := (Nat.coprime_primes hq hp).mpr (Ne.symm he) |>.pow_right k
    have e := congrArg (fun n : ℤ => n • x) (Nat.gcd_eq_gcd_ab q (p^k))
    have h : (p^k) • x = 0 := Subtype.ext hk
    rw [hc.gcd_eq_one, Nat.cast_one, one_smul, add_smul, mul_smul,
      mul_comm (↑(p^k) : ℤ), mul_smul, natCast_zsmul, natCast_zsmul, h, smul_zero, add_zero] at e
    exact ⟨_, e.symm⟩

private theorem divisible (p : ℕ) (hp : p.Prime) (n : ℕ) (hn : 0 < n)
    (x : P p) : ∃ y : P p, n • y = x := by
  induction n using Nat.recOnMul generalizing x with
  | zero => omega
  | one => exact ⟨x, one_smul _ _⟩
  | prime q hq => exact div_prime _ _ hp hq x
  | mul a b ha hb =>
    have ha' : 0 < a := Nat.pos_of_mul_pos_right hn
    have hb' : 0 < b := Nat.pos_of_mul_pos_left hn
    obtain ⟨y, hy⟩ := ha ha' x
    obtain ⟨z, hz⟩ := hb hb' y
    exact ⟨z, by rw [mul_smul, hz, hy]⟩

private theorem torsion_card (p : ℕ) (hp : p.Prime) :
    #{x : P p | p • x = 0} = (p : Cardinal) := by
  let a : T := ↑((1 : ℝ) / p)
  have ho : addOrderOf a = p := AddCircle.addOrderOf_period_div hp.pos
  have ha : p • a = 0 := by rw [← ho]; exact addOrderOf_nsmul_eq_zero _
  have h (n : ℕ) : p • (n • a) = 0 := by rw [smul_comm, ha, smul_zero]
  let f (n : Fin p) : {x : P p | p • x = 0} :=
    ⟨⟨n.val • a, AddCommGroup.mem_primaryComponent.mpr ⟨1, by rw [pow_one, h]⟩⟩,
      Subtype.ext (h n)⟩
  have hi : Injective f := by
    intro n m he
    apply Fin.ext
    exact nsmul_injOn_Iio_addOrderOf (x := a)
      (show n.val < addOrderOf a by rw [ho]; exact n.isLt)
      (show m.val < addOrderOf a by rw [ho]; exact m.isLt)
      (congrArg (fun z => z.val.val) he)
  have hs : Surjective f := by
    rintro ⟨x, hx⟩
    obtain ⟨m, hm, he⟩ := (AddCircle.nsmul_eq_zero_iff (u := x.val) hp.pos).mp
      (congrArg Subtype.val hx)
    rw [AddCircle.natCast_div_mul_eq_nsmul] at he
    exact ⟨⟨m, hm⟩, Subtype.ext (Subtype.ext he)⟩
  exact (Cardinal.mk_congr (Equiv.ofBijective f ⟨hi, hs⟩)).symm.trans (mk_fin p)

private theorem is_prufer (p : ℕ) (hp : p.Prime) : IsPruferGroup p (Multiplicative (P p)) := by
  refine ⟨⟨hp.one_lt, fun _ _ => hp.dvd_mul.mp⟩, ?_, ?_, torsion_card p hp⟩
  · intro x
    obtain ⟨k, hk⟩ := AddCommGroup.mem_primaryComponent.mp x.toAdd.property
    exact ⟨k, Subtype.ext hk⟩
  · exact fun x n hn => divisible p hp n hn x.toAdd

private def coeHom : (ℚ →+ T) →+ (ℚ → T) where
  toFun := DFunLike.coe
  map_zero' := rfl
  map_add' _ _ := rfl

private abbrev S := coeHom.range

private instance : CompactSpace S :=
  isCompact_iff_compactSpace.mp (AddMonoidHom.isClosed_range_coe ℚ T).isCompact

private def π : S →+ T where
  toFun f := f.val 1
  map_zero' := rfl
  map_add' _ _ := rfl

private lemma pi_cont : Continuous π :=
  (continuous_apply (A := fun _ : ℚ => T) 1).comp continuous_subtypeVal

private lemma pi_surj : Surjective π := by
  intro y
  obtain ⟨a, rfl⟩ := QuotientAddGroup.mk_surjective y
  let f : ℚ →+ T :=
    { toFun := fun r => ↑((r : ℝ) * a)
      map_zero' := by simp only [Rat.cast_zero, zero_mul, QuotientAddGroup.mk_zero]
      map_add' := by intros; simp only [Rat.cast_add, add_mul, QuotientAddGroup.mk_add] }
  refine ⟨⟨_, f, rfl⟩, ?_⟩
  change (↑(((1 : ℚ) : ℝ) * a) : T) = (↑a : T)
  simp only [Rat.cast_one, one_mul]

private lemma torsion_free (x : S) (n : ℕ) (hn : n ≠ 0) (he : n • x = 0) : x = 0 := by
  obtain ⟨y, f, rfl⟩ := x
  apply Subtype.ext
  funext r
  have h := congrArg (fun t : S => t.val (r / n)) he
  change n • f (r / n) = 0 at h
  rw [← map_nsmul, nsmul_eq_mul, mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr hn)] at h
  exact h

private lemma hits (P : AddSubgroup T) (a : T) (ha : a ∈ P) (ha' : a ≠ 0)
    (N : AddSubgroup S) (hc : IsClosed (N : Set S)) (hn : N ≠ ⊥) :
    ∃ y ∈ N, y ≠ 0 ∧ π y ∈ P := by
  obtain ⟨⟨x, hx⟩, hx0⟩ := AddSubgroup.ne_bot_iff_exists_ne_zero.mp hn
  have hx' : x ≠ 0 := fun h => hx0 (Subtype.ext h)
  by_cases ho : addOrderOf (π x) = 0
  · have hd := AddCircle.denseRange_zsmul_iff.mpr ho
    have hmem : a ∈ π '' (N : Set S) := by
      apply ((hc.isCompact.image pi_cont).isClosed).closure_subset
      apply closure_mono _ (hd a)
      rintro _ ⟨k, rfl⟩
      exact ⟨k • x, N.zsmul_mem hx k, map_zsmul π k x⟩
    obtain ⟨y, hy, rfl⟩ := hmem
    exact ⟨y, hy, fun he => ha' (he ▸ map_zero π), ha⟩
  · refine ⟨_, N.nsmul_mem hx (addOrderOf (π x)), fun he => hx' (torsion_free x _ ho he), ?_⟩
    rw [map_nsmul, addOrderOf_nsmul_eq_zero]
    exact P.zero_mem

private theorem minimal_lift (P : AddSubgroup T) (a : T) (ha : a ∈ P) (ha' : a ≠ 0) :
    IsMinimalGroup (Multiplicative (P.comap π)) := by
  let H := P.comap π
  have he : IsEmbedding (AddMonoidHom.toMultiplicative H.subtype) :=
    IsEmbedding.subtypeVal (p := fun x => x ∈ H)
  have : T2Space (Multiplicative S) := inferInstanceAs (T2Space S)
  apply isMinimalGroup_of_forall_closedSubgroup _ he.toIsInducing he.injective
  intro N hc hn
  let N' : AddSubgroup S := AddSubgroup.toSubgroup.symm N
  have hn' : N' ≠ ⊥ := fun heq => hn (by simpa [N'] using congrArg AddSubgroup.toSubgroup heq)
  obtain ⟨x, hx, hx', hπ⟩ := hits P a ha ha' N' hc hn'
  exact ⟨Multiplicative.ofAdd (⟨x, hπ⟩ : H), fun h => hx'
    (congrArg (fun z : Multiplicative H => z.toAdd.val) h), hx⟩

/-- Every nonzero abstract subgroup of the circle is minimizable modulo compact. -/
public theorem circle_subgroup (P : AddSubgroup (AddCircle (1 : ℝ))) (hn : P ≠ ⊥) :
    IsMinimizableModuloCompact (Multiplicative P) := by
  obtain ⟨⟨a, ha⟩, ha0⟩ := AddSubgroup.ne_bot_iff_exists_ne_zero.mp hn
  have ha' : a ≠ 0 := fun h => ha0 (Subtype.ext h)
  let H := P.comap π
  let g : H →+ P := (π.comp H.subtype).codRestrict P fun y => y.property
  have hs : Surjective g := by
    intro y
    obtain ⟨x, hx⟩ := pi_surj y.val
    exact ⟨⟨x, show π x ∈ P by rw [hx]; exact y.property⟩, Subtype.ext hx⟩
  have hc : IsCompact (g.ker : Set H) := by
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    have he : Subtype.val '' (g.ker : Set H) = {x : S | π x = 0} := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        exact congrArg Subtype.val (show g y = 0 from hy)
      · intro hx
        have hx' : π x = 0 := hx
        exact ⟨⟨x, show π x ∈ P by rw [hx']; exact P.zero_mem⟩, Subtype.ext hx', rfl⟩
    rw [he]
    exact (isClosed_eq pi_cont continuous_const).isCompact
  exact ⟨Multiplicative H, inferInstance, inferInstance, AddSubgroup.toSubgroup g.ker,
    AddMonoidHom.toMultiplicative g, minimal_lift _ a ha ha', hc, hs, fun _ => Iff.rfl⟩

/-- Every prime works in Question 2.4. -/
public theorem all_primes (p : ℕ) (hp : Nat.Prime p) :
    ∃ (G : Type) (_ : CommGroup G), IsPruferGroup p G ∧ IsMinimizableModuloCompact G := by
  let a : T := ↑((1 : ℝ) / p)
  have ho : addOrderOf a = p := AddCircle.addOrderOf_period_div hp.pos
  have ha : a ∈ P p := by
    refine AddCommGroup.mem_primaryComponent.mpr ⟨1, ?_⟩
    rw [pow_one, ← ho, addOrderOf_nsmul_eq_zero]
  have ha' : a ≠ 0 := by
    intro he
    rw [he, addOrderOf_zero] at ho
    exact hp.ne_one ho.symm
  have hn : P p ≠ ⊥ := by
    intro h
    rw [h] at ha
    exact ha' ha
  exact ⟨Multiplicative (P p), inferInstance, is_prufer p hp, circle_subgroup _ hn⟩

/-- In particular, there exists a minimizable modulo compact Prüfer group. -/
public theorem op1165 : DikranjanHePengPruferGroupMinimizableModCompact :=
  ⟨2, all_primes _ Nat.prime_two⟩

end
end TopologyByExample.OpenProblems.Solutions.Solenoid

end _Consolidated_006

-- Source: TbeOp1685.lean
section _Consolidated_007

/-!
# TBE-OP-1685: ZFC disproof of `max{𝔟, 𝔰, cov(𝒩)} < ∆ < Σ < non(ℳ)`

We disprove `QagtPartQ3.BanakhProtasovStrictInequalitiesDeltaSigma` (Banakh–Protasov,
*Questions and Answers in General Topology* 40(2), Problem 2.3) by formalizing the ZFC inequality
`non(ℳ) ≤ ∆` of Brech, Brendle, and Telles (*The coarse weight of indiscrete coarse structures*,
Theorem 13).

The proof proceeds in three steps:
1. Eventually different reals: every family `F ⊆ ℕ → ℕ` of size `< non(ℳ)` admits `t : ℕ → ℕ`
   eventually different from every `f ∈ F`.
2. Slalom avoidance: for any `h : ℕ → ℕ` with `1 ≤ h n`, every family `Φ` of `h`-bounded
   slaloms on `ℕ` of size `< non(ℳ)` is eventually avoided by some `g : ℕ → ℕ`.
3. Combinatorial core: if an indiscrete finitary coarse structure `ℰ` on `ℕ` had a base `ℬ` of
   size `< non(ℳ)`, a function `g : ℕ → ℕ` avoiding the section-union slaloms of `ℬ` and
   `n ↦ {0, …, n}` would generate via iteration an infinite `ℰ`-discrete subset of `ℕ`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1685

open Set Filter Cardinal
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-! ### Basic cardinality bounds for `nonMeagre` -/

private lemma isNowhereDense_singleton_real (x : ℝ) : IsNowhereDense ({x} : Set ℝ) := by
  rw [isClosed_singleton.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro y hy
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior y hy
  have h1 : y + ε / 2 ∈ Metric.ball y ε := by
    rw [Metric.mem_ball, Real.dist_eq]
    have : y + ε / 2 - y = ε / 2 := by ring
    rw [this, abs_of_pos (half_pos hε)]
    linarith
  have h2 : y + ε / 2 = x := by simpa only [mem_singleton_iff] using interior_subset (hball h1)
  have h3 : y = x := by simpa only [mem_singleton_iff] using interior_subset hy
  linarith

private lemma isMeagre_of_countable_real {A : Set ℝ} (hA : A.Countable) : IsMeagre A := by
  have hsub : A ⊆ ⋃ x ∈ A, ({x} : Set ℝ) := fun x hx => mem_biUnion hx rfl
  exact IsMeagre.mono hsub
    (isMeagre_biUnion hA fun x _ => (isNowhereDense_singleton_real x).isMeagre)

private lemma not_isMeagre_univ_real : ¬ IsMeagre (univ : Set ℝ) := by
  intro hm
  have h0 : (∅ : Set ℝ) ∈ residual ℝ := by simpa only [IsMeagre, compl_univ] using hm
  obtain ⟨x, hx⟩ := (dense_of_mem_residual h0).nonempty
  exact hx

private lemma aleph0_le_nonMeagre : ℵ₀ ≤ nonMeagre := by
  unfold nonMeagre
  refine le_csInf ⟨#(univ : Set ℝ), univ, not_isMeagre_univ_real, rfl⟩ ?_
  rintro κ ⟨A, hA, rfl⟩
  by_contra hlt
  push Not at hlt
  exact hA (isMeagre_of_countable_real (Cardinal.mk_le_aleph0_iff.mp (le_of_lt hlt)))

private lemma add_one_lt_nonMeagre {κ : Cardinal.{0}} (hκ : κ < nonMeagre) :
    κ + 1 < nonMeagre := by
  rcases lt_or_ge κ ℵ₀ with h | h
  · exact lt_of_lt_of_le (Cardinal.add_lt_aleph0 h Cardinal.one_lt_aleph0) aleph0_le_nonMeagre
  · rwa [Cardinal.add_one_eq h]

/-! ### Interval index for a strictly increasing sequence starting at `0` -/

private lemma exists_lt_succ {s : ℕ → ℕ} (hs : StrictMono s) (n : ℕ) : ∃ j, n < s (j + 1) :=
  ⟨n, lt_of_lt_of_le (Nat.lt_succ_self n) (hs.id_le (n + 1))⟩

private noncomputable def blockIdx {s : ℕ → ℕ} (hs : StrictMono s) (n : ℕ) : ℕ :=
  Nat.find (exists_lt_succ hs n)

private lemma blockIdx_spec {s : ℕ → ℕ} (hs : StrictMono s) (hs0 : s 0 = 0) (n : ℕ) :
    s (blockIdx hs n) ≤ n ∧ n < s (blockIdx hs n + 1) := by
  refine ⟨?_, Nat.find_spec (exists_lt_succ hs n)⟩
  rcases Nat.eq_zero_or_pos (blockIdx hs n) with h | h
  · rw [h, hs0]; exact Nat.zero_le _
  · have hmin := Nat.find_min (exists_lt_succ hs n)
      (show blockIdx hs n - 1 < blockIdx hs n by omega)
    rw [Nat.sub_add_cancel h] at hmin
    omega

private lemma blockIdx_eq {s : ℕ → ℕ} (hs : StrictMono s) (hs0 : s 0 = 0) {n j : ℕ}
    (h₁ : s j ≤ n) (h₂ : n < s (j + 1)) : blockIdx hs n = j := by
  obtain ⟨h₃, h₄⟩ := blockIdx_spec hs hs0 n
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have := hs.monotone (show blockIdx hs n + 1 ≤ j by omega); omega
  · have := hs.monotone (show j + 1 ≤ blockIdx hs n by omega); omega

private lemma blockIdx_mono {s : ℕ → ℕ} (hs : StrictMono s) (hs0 : s 0 = 0) :
    Monotone (blockIdx hs) := by
  intro a b hab
  obtain ⟨ha, _⟩ := blockIdx_spec hs hs0 a
  obtain ⟨_, hb⟩ := blockIdx_spec hs hs0 b
  have hlt : s (blockIdx hs a) < s (blockIdx hs b + 1) := lt_of_le_of_lt (le_trans ha hab) hb
  have := hs.lt_iff_lt.mp hlt
  omega

/-! ### Step 1: Eventually different reals from cardinality `< non(ℳ)` -/

/-- Cumulative maximum of `f` up to `n`. -/
private def fHat (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  (Finset.range (n + 1)).sup f

private lemma le_fHat (f : ℕ → ℕ) {m n : ℕ} (h : m ≤ n) : f m ≤ fHat f n :=
  Finset.le_sup (f := f) (Finset.mem_range.mpr (by omega))

/-- Interval partition endpoints associated to `f : ℕ → ℕ`. -/
private def theta (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => max (theta f k) (fHat f (theta f k)) + 1

private lemma theta_zero (f : ℕ → ℕ) : theta f 0 = 0 := rfl

private lemma strictMono_theta (f : ℕ → ℕ) : StrictMono (theta f) :=
  strictMono_nat_of_lt_succ fun k => by
    simp only [theta]
    omega

private lemma fHat_lt_theta_succ (f : ℕ → ℕ) (k : ℕ) :
    fHat f (theta f k) < theta f (k + 1) := by
  simp only [theta]
  omega

/-- If no function in `ℕ → ℕ` is eventually different from `F`, then for every interval partition
`s` there is `f' ∈ F` whose `theta`-intervals contain infinitely many `s`-intervals. -/
private lemma exists_covering_theta {F : Set (ℕ → ℕ)}
    (hcov : ∀ t : ℕ → ℕ, ∃ f ∈ F, {n : ℕ | t n = f n}.Infinite)
    {s : ℕ → ℕ} (hs : StrictMono s) (hs0 : s 0 = 0) :
    ∃ f' ∈ F, ∀ N : ℕ, ∃ k ≥ N, ∃ r : ℕ,
      theta f' k ≤ s r ∧ s (r + 1) ≤ theta f' (k + 1) := by
  let H : ℕ → ℕ := fun n => s (blockIdx hs n + 2)
  have hH_mono : Monotone H := fun a b hab =>
    hs.monotone (Nat.add_le_add_right (blockIdx_mono hs hs0 hab) 2)
  obtain ⟨f', hf'F, hinf⟩ := hcov (fun n => H (H n))
  refine ⟨f', hf'F, fun N => ?_⟩
  obtain ⟨n, hn, hge⟩ := hinf.exists_gt (theta f' N)
  have hfn : H (H n) = f' n := hn
  set k := blockIdx (strictMono_theta f') n with hk_def
  obtain ⟨hk₁, hk₂⟩ := blockIdx_spec (strictMono_theta f') (theta_zero f') n
  rw [← hk_def] at hk₁ hk₂
  have hNk : N ≤ k := by
    have : theta f' N < theta f' (k + 1) := lt_trans hge hk₂
    have := (strictMono_theta f').lt_iff_lt.mp this
    omega
  by_cases hcmp : H n ≤ theta f' (k + 1)
  · refine ⟨k, hNk, blockIdx hs n + 1, ?_, hcmp⟩
    have hn_lt := (blockIdx_spec hs hs0 n).2
    omega
  · push Not at hcmp
    let p := theta f' (k + 1)
    have hnp : n ≤ p := le_of_lt hk₂
    have hHp : H p < theta f' (k + 2) := by
      calc H p ≤ H (H n) := hH_mono (le_of_lt hcmp)
        _ = f' n := hfn
        _ ≤ fHat f' p := le_fHat f' hnp
        _ < theta f' (k + 2) := fHat_lt_theta_succ f' (k + 1)
    refine ⟨k + 1, by omega, blockIdx hs p + 1, ?_, le_of_lt hHp⟩
    have hp_lt := (blockIdx_spec hs hs0 p).2
    omega

/-- At stage `n`, decode `f n` as a list of `(intervalIndex, word)` pairs and pick the first
entry whose interval index has not yet been used. -/
private def pickFrom (f : ℕ → ℕ) (U : Finset ℕ) (n : ℕ) : Option (ℕ × List Bool) :=
  match Encodable.decode (α := List (ℕ × List Bool)) (f n) with
  | none => none
  | some L => L.find? (fun p => decide (p.1 ∉ U))

/-- Set of `theta`-interval indices already claimed before stage `n`. -/
private def used (f : ℕ → ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 =>
    match pickFrom f (used f n) n with
    | none => used f n
    | some p => insert p.1 (used f n)

/-- The `(intervalIndex, word)` pair chosen at stage `n`, if any. -/
private def choice (f : ℕ → ℕ) (n : ℕ) : Option (ℕ × List Bool) :=
  pickFrom f (used f n) n

private lemma card_used_le (f : ℕ → ℕ) (n : ℕ) : (used f n).card ≤ n := by
  induction n with
  | zero => simp only [used, Finset.card_empty, Std.le_refl]
  | succ n ih =>
    simp only [used]
    cases hpick : pickFrom f (used f n) n with
    | none => simpa only [Nat.succ_eq_add_one] using Nat.le_succ_of_le ih
    | some p =>
      exact le_trans (Finset.card_insert_le _ _) (by omega)

private lemma used_subset_succ (f : ℕ → ℕ) (n : ℕ) : used f n ⊆ used f (n + 1) := by
  simp only [used]
  cases hpick : pickFrom f (used f n) n with
  | none => exact Subset.rfl
  | some p => exact Finset.subset_insert _ _

private lemma used_mono (f : ℕ → ℕ) : Monotone (used f) :=
  monotone_nat_of_le_succ (used_subset_succ f)

private lemma choice_notMem_used {f : ℕ → ℕ} {n : ℕ} {p : ℕ × List Bool}
    (h : choice f n = some p) : p.1 ∉ used f n := by
  simp only [choice, pickFrom] at h
  cases hd : Encodable.decode (α := List (ℕ × List Bool)) (f n) with
  | none => simp only [hd, reduceCtorEq] at h
  | some L =>
    simp only [hd] at h
    have hsat := List.find?_some h
    simpa only [decide_not, Bool.not_eq_eq_eq_not, Bool.not_true,
        decide_eq_false_iff_not] using hsat

private lemma choice_mem_used_succ {f : ℕ → ℕ} {n : ℕ} {p : ℕ × List Bool}
    (h : choice f n = some p) : p.1 ∈ used f (n + 1) := by
  simp only [used]
  change (match choice f n with | none => used f n | some q => insert q.1 (used f n)) |> (p.1 ∈ ·)
  rw [h]
  exact Finset.mem_insert_self _ _

private lemma choice_fst_inj {f : ℕ → ℕ} {n₁ n₂ : ℕ} {p₁ p₂ : ℕ × List Bool}
    (h₁ : choice f n₁ = some p₁) (h₂ : choice f n₂ = some p₂) (heq : p₁.1 = p₂.1) :
    n₁ = n₂ := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · have hmem : p₁.1 ∈ used f n₂ := used_mono f (by omega) (choice_mem_used_succ h₁)
    rw [heq] at hmem
    exact choice_notMem_used h₂ hmem
  · have hmem : p₂.1 ∈ used f n₁ := used_mono f (by omega) (choice_mem_used_succ h₂)
    rw [← heq] at hmem
    exact choice_notMem_used h₁ hmem

/-- The Cantor-space sequence `y_{f, f'}` assembled from the non-overlapping choices of `f`
placed on the `theta f'` intervals. -/
private noncomputable def ySeq (f f' : ℕ → ℕ) (i : ℕ) : Bool :=
  open Classical in
  let k := blockIdx (strictMono_theta f') i
  if h : ∃ n w, choice f n = some (k, w) then
    ((Classical.choose (Classical.choose_spec h))[i - theta f' k]?).getD false
  else false

private lemma ySeq_eq_of_choice (f f' : ℕ → ℕ) {n k : ℕ} {w : List Bool}
    (hc : choice f n = some (k, w)) {i : ℕ}
    (hi₁ : theta f' k ≤ i) (hi₂ : i < theta f' (k + 1)) :
    ySeq f f' i = (w[i - theta f' k]?).getD false := by
  have hk : blockIdx (strictMono_theta f') i = k :=
    blockIdx_eq (strictMono_theta f') (theta_zero f') hi₁ hi₂
  have hex : ∃ n' w', choice f n' = some (k, w') := ⟨n, w, hc⟩
  simp only [ySeq, hk, hex, ↓reduceDIte]
  have hspec := Classical.choose_spec (Classical.choose_spec hex)
  have hn : Classical.choose hex = n := choice_fst_inj hspec hc rfl
  have hopt : some (k, Classical.choose (Classical.choose_spec hex)) = some (k, w) := by
    rw [← hspec, hn, hc]
  have hw : Classical.choose (Classical.choose_spec hex) = w :=
    (Prod.mk.inj (Option.some.inj hopt)).2
  rw [hw]

/-- Dual of Blass Theorem 5.9 (eventually different reals): any family `F ⊆ ℕ → ℕ` of
cardinality strictly below `non(ℳ)` admits a function eventually different from every member. -/
private lemma exists_eventually_ne_of_mk_lt_nonMeagre {F : Set (ℕ → ℕ)} (hF : #F < nonMeagre) :
    ∃ t : ℕ → ℕ, ∀ f ∈ F, ∀ᶠ n in atTop, t n ≠ f n := by
  by_contra hno
  push Not at hno
  have hcov : ∀ t : ℕ → ℕ, ∃ f ∈ F, {n : ℕ | t n = f n}.Infinite := by
    intro t
    obtain ⟨f, hf, hfreq⟩ := hno t
    refine ⟨f, hf, ?_⟩
    rw [Set.infinite_iff_exists_gt]
    intro N
    obtain ⟨n, hn, hnt⟩ := Filter.frequently_atTop.mp hfreq (N + 1)
    exact ⟨n, hnt, by omega⟩
  have hF_inf : F.Infinite := by
    intro hfin
    let t : ℕ → ℕ := fun n => 1 + hfin.toFinset.sup (fun f => f n)
    obtain ⟨f, hf, hinf⟩ := hcov t
    obtain ⟨n, hn⟩ := hinf.nonempty
    have hle : f n ≤ hfin.toFinset.sup (fun g => g n) :=
      Finset.le_sup (f := fun g : ℕ → ℕ => g n) (hfin.mem_toFinset.mpr hf)
    have : t n = f n := hn
    dsimp only [t] at this
    omega
  have haleph : ℵ₀ ≤ #F := Cardinal.infinite_iff.mp hF_inf.to_subtype
  let Y : Set (ℕ → Bool) := range (fun p : F × F => ySeq p.1.val p.2.val)
  have hY_not_meagre : ¬ IsMeagre Y := by
    intro hYm
    obtain ⟨s, hs, hs0, q, hYB⟩ := exists_B_of_isMeagre hYm
    obtain ⟨f', hf'F, hcover⟩ := exists_covering_theta hcov hs hs0
    -- Build a strictly increasing sequence `K` of `theta f'`-interval indices covering `s`-blocks.
    choose nextK hnextK_ge hnextK_r using hcover
    let K : ℕ → ℕ := fun m => Nat.rec (nextK 0) (fun _ prev => nextK (prev + 1)) m
    have hK_mono : StrictMono K := strictMono_nat_of_lt_succ fun m => by
      change K m < nextK (K m + 1)
      have := hnextK_ge (K m + 1)
      omega
    have hK_cover : ∀ m, ∃ r, theta f' (K m) ≤ s r ∧ s (r + 1) ≤ theta f' (K m + 1) := by
      intro m
      cases m with
      | zero => exact hnextK_r 0
      | succ m => exact hnextK_r (K m + 1)
    let wordQ : ℕ → List Bool := fun k =>
      List.ofFn (fun a : Fin (theta f' (k + 1) - theta f' k) => q (theta f' k + a.val))
    let L : ℕ → List (ℕ × List Bool) := fun n =>
      List.ofFn (fun j : Fin (n + 1) => (K j.val, wordQ (K j.val)))
    let t : ℕ → ℕ := fun n => Encodable.encode (L n)
    obtain ⟨f, hfF, hinf⟩ := hcov t
    have hyY : ySeq f f' ∈ Y := ⟨⟨⟨f, hfF⟩, ⟨f', hf'F⟩⟩, rfl⟩
    obtain ⟨R, hR⟩ := eventually_atTop.mp (hYB hyY)
    -- At every stage `n` with `t n = f n`, `choice f n` picks some `(K j, wordQ (K j))`.
    have hstage : ∀ n, t n = f n →
        ∃ k w, choice f n = some (k, w) ∧
          ∃ r, theta f' k ≤ s r ∧ s (r + 1) ≤ theta f' (k + 1) ∧
            ∀ i, s r ≤ i → i < s (r + 1) → ySeq f f' i = q i := by
      intro n hn
      have hcard_lt : (used f n).card < ((Finset.univ : Finset (Fin (n + 1))).image
          (fun j : Fin (n + 1) => K j.val)).card := by
        rw [Finset.card_image_of_injective _ (fun a b hab => Fin.ext (hK_mono.injective hab)),
          Finset.card_univ, Fintype.card_fin]
        have := card_used_le f n
        omega
      obtain ⟨k₀, hk₀_mem, hk₀_not⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard_lt
      obtain ⟨j₀, -, rfl⟩ := Finset.mem_image.mp hk₀_mem
      have hex_mem : ∃ p ∈ L n, decide (p.1 ∉ used f n) = true := by
        refine ⟨(K j₀.val, wordQ (K j₀.val)), ?_, by simpa using hk₀_not⟩
        simp only [L, List.mem_ofFn]
        exact ⟨j₀, rfl⟩
      have hne_none : (L n).find? (fun p => decide (p.1 ∉ used f n)) ≠ none := by
        rw [ne_eq, List.find?_eq_none]
        push Not
        obtain ⟨p, hpL, hpsat⟩ := hex_mem
        exact ⟨p, hpL, by simp only [hpsat]⟩
      obtain ⟨⟨k, w⟩, hfind⟩ := Option.ne_none_iff_exists'.mp hne_none
      have hch : choice f n = some (k, w) := by
        simp only [choice, pickFrom, ← hn, t, Encodable.encodek]
        exact hfind
      have hmemL : (k, w) ∈ L n := List.mem_of_find?_eq_some hfind
      simp only [L, List.mem_ofFn] at hmemL
      obtain ⟨j, hj⟩ := hmemL
      have hk_eq : K j.val = k := (Prod.mk.inj hj).1
      have hw_eq : wordQ (K j.val) = w := (Prod.mk.inj hj).2
      obtain ⟨r, hr₁, hr₂⟩ := hK_cover j.val
      rw [hk_eq] at hr₁ hr₂ hw_eq
      refine ⟨k, w, hch, r, hr₁, hr₂, fun i hi₁ hi₂ => ?_⟩
      have hi_lo : theta f' k ≤ i := le_trans hr₁ hi₁
      have hi_hi : i < theta f' (k + 1) := lt_of_lt_of_le hi₂ hr₂
      rw [ySeq_eq_of_choice f f' hch hi_lo hi_hi, ← hw_eq]
      have hsub : i - theta f' k < (wordQ k).length := by
        simp only [wordQ, List.length_ofFn]
        omega
      rw [List.getElem?_eq_getElem hsub]
      simp only [Option.getD_some, wordQ, List.getElem_ofFn]
      congr 1
      omega
    -- Map each `n` with `t n = f n` to the corresponding `r < R`; this map is injective.
    have hmap : ∀ n ∈ {n : ℕ | t n = f n},
        ∃ r < R, ∃ k w, choice f n = some (k, w) ∧
          theta f' k ≤ s r ∧ s (r + 1) ≤ theta f' (k + 1) := by
      intro n hn
      obtain ⟨k, w, hch, r, hr₁, hr₂, hag⟩ := hstage n hn
      refine ⟨r, ?_, k, w, hch, hr₁, hr₂⟩
      by_contra hge
      push Not at hge
      obtain ⟨i, hi₁, hi₂, hne⟩ := hR r hge
      exact hne (hag i hi₁ hi₂)
    choose rOf hrOf_lt kOf wOf hchOf hrOf_lo hrOf_hi using hmap
    let g : {n : ℕ | t n = f n} → ℕ := fun x => rOf x.val x.property
    have hg_inj : Function.Injective g := by
      rintro ⟨nx, hx⟩ ⟨ny, hy⟩ hxy
      have hsr_lt : s (rOf nx hx) < s (rOf nx hx + 1) := hs (Nat.lt_succ_self _)
      have hx_in₁ : theta f' (kOf nx hx) ≤ s (rOf nx hx) := hrOf_lo nx hx
      have hx_in₂ : s (rOf nx hx) < theta f' (kOf nx hx + 1) :=
        lt_of_lt_of_le hsr_lt (hrOf_hi nx hx)
      have hy_in₁ : theta f' (kOf ny hy) ≤ s (rOf nx hx) := by
        simpa [g, hxy] using hrOf_lo ny hy
      have hy_in₂ : s (rOf nx hx) < theta f' (kOf ny hy + 1) := by
        have h' : s (rOf ny hy) < theta f' (kOf ny hy + 1) :=
          lt_of_lt_of_le (hs (Nat.lt_succ_self _)) (hrOf_hi ny hy)
        simpa [g, hxy] using h'
      have hk_eq : kOf nx hx = kOf ny hy := by
        have h1 := blockIdx_eq (strictMono_theta f') (theta_zero f') hx_in₁ hx_in₂
        have h2 := blockIdx_eq (strictMono_theta f') (theta_zero f') hy_in₁ hy_in₂
        exact h1.symm.trans h2
      exact Subtype.ext (choice_fst_inj (hchOf nx hx) (hchOf ny hy) hk_eq)
    have : Infinite {n : ℕ | t n = f n} := hinf.to_subtype
    have hrange_inf : (range g).Infinite := Set.infinite_range_of_injective hg_inj
    have hrange_fin : (range g).Finite := (Set.finite_lt_nat R).subset <| by
      rintro _ ⟨⟨nx, hx⟩, rfl⟩
      exact hrOf_lt nx hx
    exact hrange_inf hrange_fin
  -- Transfer non-meagreness from `Y ⊆ ℕ → Bool` to `val '' Y ⊆ ℝ`.
  let Z : Set ℝ := val '' Y
  have hZ_not_meagre : ¬ IsMeagre Z := by
    intro hZm
    have hpre : IsMeagre (val ⁻¹' Z) := isMeagre_preimage_val hZm
    exact hY_not_meagre (hpre.mono (subset_preimage_image val Y))
  have hZ_le_F : #Z ≤ #F := by
    calc #Z ≤ #Y := Cardinal.mk_image_le
      _ ≤ #(F × F) := Cardinal.mk_range_le
      _ = #F * #F := by simp only [mk_prod, lift_eq_id, id_eq]
      _ = #F := Cardinal.mul_eq_self haleph
  have hnon_le_Z : nonMeagre ≤ #Z :=
    csInf_le (OrderBot.bddBelow _) ⟨Z, hZ_not_meagre, rfl⟩
  exact not_lt_of_ge (le_trans hnon_le_Z hZ_le_F) hF

/-! ### Step 2: Slalom avoidance from eventually different reals -/

private def blockStart (h : ℕ → ℕ) (n : ℕ) : ℕ :=
  (Finset.range n).sum h

private lemma blockStart_zero (h : ℕ → ℕ) : blockStart h 0 = 0 := by
  simp only [blockStart, Finset.range_zero, Finset.sum_empty]

private lemma blockStart_succ (h : ℕ → ℕ) (n : ℕ) :
    blockStart h (n + 1) = blockStart h n + h n := by
  simp [blockStart, Finset.sum_range_succ]

private lemma strictMono_blockStart {h : ℕ → ℕ} (hh : ∀ n, 1 ≤ h n) :
    StrictMono (blockStart h) :=
  strictMono_nat_of_lt_succ fun n => by
    rw [blockStart_succ]
    have := hh n
    omega

/-- Convert an `h`-bounded slalom `φ : ℕ → Finset ℕ` into a function `ℕ → ℕ` by diagonalizing
across the `j`-th coordinate of the `j`-th element of `φ n` on the `n`-th block. -/
private noncomputable def slalomToFn {h : ℕ → ℕ} (hh : ∀ n, 1 ≤ h n)
    (φ : ℕ → Finset ℕ) (m : ℕ) : ℕ :=
  let hs := strictMono_blockStart hh
  let n := blockIdx hs m
  let j := m - blockStart h n
  let L := (φ n).sort (· ≤ ·)
  match L[j]? with
  | none => 0
  | some code =>
    match Encodable.decode (α := List ℕ) code with
    | none => 0
    | some w => (w[j]?).getD 0

/-- Any family of `h`-bounded slaloms of cardinality `< non(ℳ)` is eventually avoided by some
`g : ℕ → ℕ`. -/
private lemma exists_avoid_slaloms {h : ℕ → ℕ} (hh : ∀ n, 1 ≤ h n)
    {Φ : Set (ℕ → Finset ℕ)} (hΦ_card : ∀ φ ∈ Φ, ∀ n, (φ n).card ≤ h n)
    (hΦ_mk : #Φ < nonMeagre) :
    ∃ g : ℕ → ℕ, ∀ φ ∈ Φ, ∀ᶠ n in atTop, g n ∉ φ n := by
  let F : Set (ℕ → ℕ) := (slalomToFn hh) '' Φ
  have hF_mk : #F < nonMeagre := lt_of_le_of_lt Cardinal.mk_image_le hΦ_mk
  obtain ⟨t, ht⟩ := exists_eventually_ne_of_mk_lt_nonMeagre hF_mk
  let g : ℕ → ℕ := fun n =>
    Encodable.encode (List.ofFn (fun j : Fin (h n) => t (blockStart h n + j.val)))
  refine ⟨g, fun φ hφ => ?_⟩
  obtain ⟨M, hM⟩ := eventually_atTop.mp (ht (slalomToFn hh φ) ⟨φ, hφ, rfl⟩)
  refine eventually_atTop.mpr ⟨M, fun n hn hmem => ?_⟩
  let L := (φ n).sort (· ≤ ·)
  have hmemL : g n ∈ L := (Finset.mem_sort (· ≤ ·)).mpr hmem
  obtain ⟨j, hjL, hj_eq⟩ := List.mem_iff_getElem.mp hmemL
  have hL_len : L.length = (φ n).card := Finset.length_sort (· ≤ ·)
  have hj_lt : j < h n := lt_of_lt_of_le (hL_len ▸ hjL) (hΦ_card φ hφ n)
  let m := blockStart h n + j
  have hs := strictMono_blockStart hh
  have hm_ge : M ≤ m := le_trans hn (le_trans (hs.id_le n) (Nat.le_add_right _ _))
  have hm_idx : blockIdx hs m = n := by
    refine blockIdx_eq hs (blockStart_zero h) (Nat.le_add_right _ _) ?_
    rw [blockStart_succ]
    omega
  have hm_sub : m - blockStart h n = j := Nat.add_sub_cancel_left _ _
  have heq : slalomToFn hh φ m = t m := by
    simp only [slalomToFn, hm_idx, hm_sub]
    change (match L[j]? with
      | none => 0
      | some code => match Encodable.decode (α := List ℕ) code with
        | none => 0
        | some w => (w[j]?).getD 0) = t m
    rw [List.getElem?_eq_getElem hjL, hj_eq]
    simp only [g, Encodable.encodek]
    have hj_len : j < (List.ofFn (fun j' : Fin (h n) => t (blockStart h n + j'.val))).length := by
      simpa only [List.length_ofFn] using hj_lt
    rw [List.getElem?_eq_getElem hj_len]
    simp only [Option.getD_some, List.getElem_ofFn]
    rfl
  exact hM m hm_ge heq.symm

/-! ### Step 3: Combinatorial core and disproof of TBE-OP-1685 -/

/-- No indiscrete finitary coarse structure on `ℕ` has a base of cardinality `< non(ℳ)`. -/
private lemma nonMeagre_le_base_mk {ℰ ℬ : Set (Set (ℕ × ℕ))}
    (hFin : IsFinitaryCoarseNat ℰ) (hInd : IsIndiscreteCoarseNat ℰ)
    (hℬ_sub : ℬ ⊆ ℰ) (hBase : ∀ E ∈ ℰ, ∃ B ∈ ℬ, E ⊆ B) :
    nonMeagre ≤ #ℬ := by
  by_contra hlt
  push Not at hlt
  -- Extract uniform section bounds for each entourage `B ∈ ℬ`.
  have hBfin : ∀ B : ℬ, IsFinitaryEntourage B.val := fun B => hFin.2 B.val (hℬ_sub B.property)
  choose bound hbound using hBfin
  let rowFin : ∀ (B : ℬ) (k : ℕ), Finset ℕ := fun B k => (hbound B k).1.toFinset
  let colFin : ∀ (B : ℬ) (k : ℕ), Finset ℕ := fun B k => (hbound B k).2.2.1.toFinset
  have hrow_card : ∀ (B : ℬ) (k : ℕ), (rowFin B k).card ≤ bound B := fun B k => by
    have hnc := (hbound B k).2.1
    rw [Set.ncard_eq_toFinset_card _ (hbound B k).1] at hnc
    exact hnc
  have hcol_card : ∀ (B : ℬ) (k : ℕ), (colFin B k).card ≤ bound B := fun B k => by
    have hnc := (hbound B k).2.2.2
    rw [Set.ncard_eq_toFinset_card _ (hbound B k).2.2.1] at hnc
    exact hnc
  let h : ℕ → ℕ := fun n => (n + 1) ^ 2
  have hh : ∀ n, 1 ≤ h n := fun n => Nat.one_le_pow 2 (n + 1) (Nat.succ_pos n)
  let slalom : ℬ → ℕ → Finset ℕ := fun B n =>
    if 2 * bound B ≤ n then
      (Finset.range (n + 1)).biUnion (fun k => rowFin B k ∪ colFin B k)
    else ∅
  have hslalom_card : ∀ (B : ℬ) (n : ℕ), (slalom B n).card ≤ h n := by
    intro B n
    dsimp only [slalom, h]
    split_ifs with hcond
    · calc ((Finset.range (n + 1)).biUnion (fun k => rowFin B k ∪ colFin B k)).card
          ≤ ∑ k ∈ Finset.range (n + 1), (rowFin B k ∪ colFin B k).card := Finset.card_biUnion_le
        _ ≤ ∑ k ∈ Finset.range (n + 1), ((rowFin B k).card + (colFin B k).card) :=
            Finset.sum_le_sum fun k _ => Finset.card_union_le _ _
        _ ≤ ∑ _k ∈ Finset.range (n + 1), (2 * bound B) :=
            Finset.sum_le_sum fun k _ => by
              have := hrow_card B k
              have := hcol_card B k
              omega
        _ = (n + 1) * (2 * bound B) := by simp only [Finset.sum_const, Finset.card_range,
            Nat.nsmul_eq_mul]
        _ ≤ (n + 1) ^ 2 := by nlinarith
    · simp only [Finset.card_empty, zero_le]
  let ψ : ℕ → Finset ℕ := fun n => Finset.range (n + 1)
  have hψ_card : ∀ n, (ψ n).card ≤ h n := fun n => by
    simp only [ψ, h, Finset.card_range]
    nlinarith
  let Φ : Set (ℕ → Finset ℕ) := insert ψ (range slalom)
  have hΦ_card : ∀ φ ∈ Φ, ∀ n, (φ n).card ≤ h n := by
    rintro φ (rfl | ⟨B, rfl⟩) n
    · exact hψ_card n
    · exact hslalom_card B n
  have hΦ_mk : #Φ < nonMeagre := by
    have hle : #Φ ≤ #ℬ + 1 := by
      calc #Φ ≤ #(range slalom) + 1 := Cardinal.mk_insert_le
        _ ≤ #ℬ + 1 := add_le_add Cardinal.mk_range_le le_rfl
    exact lt_of_le_of_lt hle (add_one_lt_nonMeagre hlt)
  obtain ⟨g, hg⟩ := exists_avoid_slaloms hh hΦ_card hΦ_mk
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.mp (hg ψ (mem_insert _ _))
  -- Iterate `g` from `n₀` to form a strictly increasing sequence `a`.
  let a : ℕ → ℕ := fun k => Nat.rec n₀ (fun _ prev => g prev) k
  have ha_ge : ∀ k, n₀ ≤ a k := by
    intro k
    induction k with
    | zero => exact le_rfl
    | succ k ih =>
      have hgt : a k < g (a k) := by
        have hnot := hn₀ (a k) ih
        simp only [ψ, Finset.mem_range, not_lt] at hnot
        omega
      exact le_trans ih (le_of_lt hgt)
  have ha_mono : StrictMono a := strictMono_nat_of_lt_succ fun k => by
    change a k < g (a k)
    have hnot := hn₀ (a k) (ha_ge k)
    simp only [ψ, Finset.mem_range, not_lt] at hnot
    omega
  have hA_inf : (range a).Infinite := Set.infinite_range_of_injective ha_mono.injective
  obtain ⟨E, hE, hnotDisc⟩ := hInd (range a) hA_inf
  obtain ⟨B, hB, hEB⟩ := hBase E hE
  let B' : ℬ := ⟨B, hB⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg (slalom B') (mem_insert_of_mem _ ⟨B', rfl⟩))
  let K := max N (2 * bound B')
  -- Show `{x ∈ range a | ∃ y ∈ range a, y ≠ x ∧ (x, y) ∈ E} ⊆ a '' (Finset.range (K + 1))`.
  have hsub : {x ∈ range a | ∃ y ∈ range a, y ≠ x ∧ (x, y) ∈ E} ⊆
      a '' (Finset.range (K + 1) : Set ℕ) := by
    rintro x ⟨⟨i, rfl⟩, ⟨y, ⟨j, rfl⟩, hne, hxyE⟩⟩
    have hxyB : (a i, a j) ∈ B := hEB hxyE
    have hij : i ≠ j := fun h => hne (by rw [h])
    have hi_le : i ≤ K := by
      rcases lt_or_gt_of_ne hij with hlt_ij | hlt_ji
      · obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
        by_contra hi_gt
        have hKj' : K ≤ j' := by omega
        have haj'_N : N ≤ a j' := le_trans (le_max_left _ _) (le_trans hKj' (ha_mono.id_le j'))
        have haj'_b : 2 * bound B' ≤ a j' :=
          le_trans (le_max_right _ _) (le_trans hKj' (ha_mono.id_le j'))
        have hai_le : a i ≤ a j' := ha_mono.monotone (by omega)
        have hmem : g (a j') ∈ slalom B' (a j') := by
          simp only [slalom, haj'_b, ↓reduceIte, Finset.mem_biUnion, Finset.mem_range,
            Finset.mem_union]
          refine ⟨a i, by omega, Or.inl ?_⟩
          simpa [rowFin] using hxyB
        exact hN (a j') haj'_N hmem
      · obtain ⟨i', rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
        by_contra hi_gt
        have hKi' : K ≤ i' := by omega
        have hai'_N : N ≤ a i' := le_trans (le_max_left _ _) (le_trans hKi' (ha_mono.id_le i'))
        have hai'_b : 2 * bound B' ≤ a i' :=
          le_trans (le_max_right _ _) (le_trans hKi' (ha_mono.id_le i'))
        have haj_le : a j ≤ a i' := ha_mono.monotone (by omega)
        have hmem : g (a i') ∈ slalom B' (a i') := by
          simp only [slalom, hai'_b, ↓reduceIte, Finset.mem_biUnion, Finset.mem_range,
            Finset.mem_union]
          refine ⟨a j, by omega, Or.inr ?_⟩
          simpa [colFin] using hxyB
        exact hN (a i') hai'_N hmem
    exact ⟨i, by simp only [Finset.coe_range, mem_Iio]; omega, rfl⟩
  have hfin : {x ∈ range a | ∃ y ∈ range a, y ≠ x ∧ (x, y) ∈ E}.Finite :=
    ((Finset.range (K + 1)).finite_toSet.image a).subset hsub
  exact hnotDisc hfin

/-- Every indiscrete finitary coarse structure on `ℕ` has coarse weight at least `non(ℳ)`. -/
private lemma nonMeagre_le_coarseWeightNat {ℰ : Set (Set (ℕ × ℕ))}
    (hFin : IsFinitaryCoarseNat ℰ) (hInd : IsIndiscreteCoarseNat ℰ) :
    nonMeagre ≤ coarseWeightNat ℰ := by
  unfold coarseWeightNat
  refine le_csInf ⟨#ℰ, ℰ, Subset.rfl, rfl, fun E hE => ⟨E, hE, Subset.rfl⟩⟩ ?_
  rintro κ ⟨ℬ, hℬ_sub, rfl, hBase⟩
  exact nonMeagre_le_base_mk hFin hInd hℬ_sub hBase

/-- Verified resolution of TBE-OP-1685: the ZFC inequality `non(ℳ) ≤ ∆` refutes
`max{𝔟, 𝔰, cov(𝒩)} < ∆ < Σ < non(ℳ)`. -/
public theorem disproved : ¬ BanakhProtasovStrictInequalitiesDeltaSigma := by
  rintro ⟨hlow, hds, hsn⟩
  have hpos : 0 < deltaCoarseCard := lt_of_le_of_lt zero_le hlow
  have hlt : deltaCoarseCard < nonMeagre := lt_trans hds hsn
  let S : Set Cardinal.{0} :=
    {κ : Cardinal.{0} | ∃ ℰ, IsFinitaryCoarseNat ℰ ∧ IsIndiscreteCoarseNat ℰ ∧
      coarseWeightNat ℰ = κ}
  rcases S.eq_empty_or_nonempty with hEmpty | hNonempty
  · have hzero : deltaCoarseCard = 0 := by
      change sInf S = 0
      simp only [hEmpty, Cardinal.sInf_empty]
    rw [hzero] at hpos
    exact lt_irrefl 0 hpos
  · have hge : nonMeagre ≤ deltaCoarseCard := by
      refine le_csInf hNonempty ?_
      rintro κ ⟨ℰ, hFin, hInd, rfl⟩
      exact nonMeagre_le_coarseWeightNat hFin hInd
    exact not_lt_of_ge hge hlt

end TopologyByExample.OpenProblems.Solutions.TbeOp1685

end _Consolidated_007

-- Source: TbeOp0634.lean
section _Consolidated_008

/-!
# TBE-OP-0634: `C_p([0,1],[0,1])` has the Banakh property

Direct oscillation argument. `U k` is the set of `f` for which some level `n > k` has every grid
interval `[i/n, (i+1)/n]` containing a point where `f > 2/3` and a point where `f < 1/3`.
Each `U k` is open and dense; a compact set meeting every `U k` yields (by metrizability of
compact subsets via restriction to a countable dense set) a pointwise convergent subsequence
whose limit `g` is uniformly continuous, and Baire category in `[0,1]` gives a point where the
subsequence stays `1/12` away from `g` infinitely often, a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0634

open Set Filter Topology Function
open TopologyByExample.OpenProblems.QagtPartQ3

local notation "𝕀" => Set.Icc (0 : ℝ) 1

/-- The space `C_p([0,1],[0,1])`. -/
abbrev Y := CpUnitInterval 𝕀

/-- `x` lies in the grid interval `[i/n, (i+1)/n]`. -/
def J (n i : ℕ) (x : 𝕀) : Prop := (i : ℝ) / n ≤ (x : ℝ) ∧ (x : ℝ) ≤ ((i : ℝ) + 1) / n

/-- The open dense sets. -/
def U (k : ℕ) : Set Y :=
  ⋃ n : ℕ, ⋃ (_ : k < n), ⋂ i : Fin n, ⋃ x : 𝕀, ⋃ y : 𝕀, ⋃ (_ : J n i x ∧ J n i y),
    {f : Y | (2 / 3 : ℝ) < (f.val x : ℝ) ∧ (f.val y : ℝ) < 1 / 3}

theorem mem_U {k : ℕ} {f : Y} : f ∈ U k ↔ ∃ n, k < n ∧ ∀ i : Fin n, ∃ x y : 𝕀,
    (J n i x ∧ J n i y) ∧ (2 / 3 : ℝ) < (f.val x : ℝ) ∧ (f.val y : ℝ) < 1 / 3 := by
  simp only [U, mem_iUnion, mem_iInter, mem_ofPred_eq, exists_prop]

theorem continuous_eval' (x : 𝕀) : Continuous fun f : Y => (f.val x : ℝ) :=
  continuous_subtypeVal.comp ((continuous_apply x).comp continuous_subtypeVal)

theorem isOpen_U (k : ℕ) : IsOpen (U k) := by
  refine isOpen_iUnion fun n => isOpen_iUnion fun _ => isOpen_iInter_of_finite fun i =>
    isOpen_iUnion fun x => isOpen_iUnion fun y => isOpen_iUnion fun _ => ?_
  rw [Set.ofPred_and]
  exact (isOpen_lt continuous_const (continuous_eval' x)).inter
    (isOpen_lt (continuous_eval' y) continuous_const)

theorem exists_finite_of_mem_nhds' {g : Y} {O : Set Y} (hO : O ∈ 𝓝 g) :
    ∃ P : Set 𝕀, P.Finite ∧ ∃ t : 𝕀 → Set 𝕀, (∀ y, t y ∈ 𝓝 (g.val y)) ∧
      ∀ g' : Y, (∀ y ∈ P, g'.val y ∈ t y) → g' ∈ O := by
  obtain ⟨u, hu, hsub⟩ := (mem_nhds_induced (fun g : Y => g.val) g O).1 hO
  rw [nhds_pi, Filter.mem_pi] at hu
  obtain ⟨I, hI, t, ht, hIt⟩ := hu
  exact ⟨I, hI, t, ht, fun g' hg' => hsub (hIt hg')⟩

theorem exists_fresh_point (n : ℕ) (i : ℕ) (hi : i < n) (E : Set 𝕀) (hE : E.Finite) :
    ∃ x : 𝕀, J n i x ∧ x ∉ E := by
  have hn : (0 : ℝ) < n := by exact_mod_cast (Nat.zero_lt_of_lt hi)
  have hlt : (i : ℝ) / n < ((i : ℝ) + 1) / n := div_lt_div_of_pos_right (by linarith) hn
  have hinf := ((Set.Icc_infinite hlt).sdiff (hE.image Subtype.val))
  obtain ⟨r, ⟨hr1, hr2⟩, hrE⟩ := hinf.nonempty
  have h0 : (0 : ℝ) ≤ (i : ℝ) / n := by positivity
  have h1 : ((i : ℝ) + 1) / n ≤ 1 := by
    rw [div_le_one hn]; exact_mod_cast hi
  refine ⟨⟨r, le_trans h0 hr1, le_trans hr2 h1⟩, ⟨hr1, hr2⟩, fun hx => hrE ⟨_, hx, rfl⟩⟩

theorem dense_U (k : ℕ) : Dense (U k) := by
  rw [dense_iff_inter_open]
  rintro O hO ⟨f, hfO⟩
  obtain ⟨P, hP, t, ht, hsub⟩ := exists_finite_of_mem_nhds' (hO.mem_nhds hfO)
  set n := k + 1
  have hx : ∀ i : Fin n, ∃ x : 𝕀, J n i x ∧ x ∉ P := fun i => exists_fresh_point n i i.isLt P hP
  choose x hxJ hxP using hx
  have hy : ∀ i : Fin n, ∃ y : 𝕀, J n i y ∧ y ∉ P ∪ range x := fun i =>
    exists_fresh_point n i i.isLt _ (hP.union (finite_range x))
  choose y hyJ hyP using hy
  obtain ⟨ψ1, hψ1c, hψ10, hψ1I, hψ1S⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp3160.exists_bump
      (hP.union (finite_range y)) (Finset.univ.image x) (by
        intro z hz
        simp only [Finset.mem_image, Finset.mem_univ, true_and] at hz
        obtain ⟨j, rfl⟩ := hz
        rintro (h | ⟨i, hi⟩)
        · exact hxP j h
        · exact hyP i (Or.inr ⟨j, hi.symm⟩))
  obtain ⟨ψ2, hψ2c, hψ20, hψ2I, hψ2S⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp3160.exists_bump
      (hP.union (finite_range x)) (Finset.univ.image y) (by
        intro z hz
        simp only [Finset.mem_image, Finset.mem_univ, true_and] at hz
        obtain ⟨j, rfl⟩ := hz
        exact hyP j)
  let h : 𝕀 → 𝕀 := fun z =>
    Set.projIcc 0 1 zero_le_one ((f.val z : ℝ) + 2 * ψ1 z - 2 * ψ2 z)
  have hc : Continuous h := continuous_projIcc.comp
    (((continuous_subtypeVal.comp f.property).add (continuous_const.mul hψ1c)).sub
      (continuous_const.mul hψ2c))
  refine ⟨⟨h, hc⟩, hsub _ fun p hp => ?_, ?_⟩
  · have e1 : ψ1 p = 0 := hψ1I p (Or.inl hp)
    have e2 : ψ2 p = 0 := hψ2I p (Or.inl hp)
    change h p ∈ t p
    simp only [h, e1, e2, mul_zero, add_zero, sub_zero, Set.projIcc_val]
    exact mem_of_mem_nhds (ht p)
  · rw [mem_U]
    refine ⟨n, Nat.lt_succ_self k, fun i => ⟨x i, y i, ⟨hxJ i, hyJ i⟩, ?_, ?_⟩⟩
    · have e2 : ψ2 (x i) = 0 := hψ2I _ (Or.inr ⟨i, rfl⟩)
      have g1 : 1 ≤ ψ1 (x i) := hψ1S _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))
      have hf0 : (0 : ℝ) ≤ (f.val (x i) : ℝ) := (f.val (x i)).property.1
      change (2 / 3 : ℝ) < (h (x i) : ℝ)
      simp only [h, e2, mul_zero, sub_zero]
      rw [Set.projIcc_of_right_le _ (by linarith)]
      norm_num
    · have e1 : ψ1 (y i) = 0 := hψ1I _ (Or.inr ⟨i, rfl⟩)
      have g2 : 1 ≤ ψ2 (y i) := hψ2S _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))
      have hf1 : (f.val (y i) : ℝ) ≤ 1 := (f.val (y i)).property.2
      change (h (y i) : ℝ) < 1 / 3
      simp only [h, e1, mul_zero, add_zero]
      rw [Set.projIcc_of_le_left _ (by linarith)]
      norm_num

theorem exists_tendsto_subseq {K : Set Y} (hK : IsCompact K) (f : ℕ → Y) (hf : ∀ k, f k ∈ K) :
    ∃ g ∈ K, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ z : 𝕀, Tendsto (fun j => ((f (φ j)).val z : ℝ)) atTop (𝓝 (g.val z : ℝ)) := by
  obtain ⟨s, hsc, hsd⟩ := TopologicalSpace.exists_countable_dense 𝕀
  have : Countable s := hsc.to_subtype
  let r : Y → (s → ℝ) := fun f q => (f.val q : ℝ)
  have hr : Continuous r := continuous_pi fun q => continuous_eval' q
  have hinj : Injective r := by
    intro f g hfg
    apply Subtype.ext
    refine Continuous.ext_on hsd f.property g.property ?_
    intro q hq
    exact Subtype.ext (congrFun hfg ⟨q, hq⟩)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let rK : K → (s → ℝ) := fun f => r f.val
  have hemb : IsClosedEmbedding rK :=
    (hr.comp continuous_subtypeVal).isClosedEmbedding (fun a b h => Subtype.ext (hinj h))
  obtain ⟨a, ⟨g, hgK, rfl⟩, φ, hφ, hlim⟩ :=
    (hK.image hr).tendsto_subseq (x := fun k => r (f k)) (fun k => mem_image_of_mem r (hf k))
  refine ⟨g, hgK, φ, hφ, fun z => ?_⟩
  have h1 : Tendsto (fun j => (⟨f (φ j), hf _⟩ : K)) atTop (𝓝 ⟨g, hgK⟩) :=
    hemb.isEmbedding.isInducing.tendsto_nhds_iff.mpr hlim
  exact (((continuous_eval' z).comp continuous_subtypeVal).tendsto _).comp h1

theorem compact_subset (K : Set Y) (hK : IsCompact K) : ∃ k, K ⊆ (U k)ᶜ := by
  by_contra hcon
  push Not at hcon
  have : ∀ k, ∃ f ∈ K, f ∈ U k := fun k => by
    obtain ⟨f, hfK, hf⟩ := not_subset.mp (hcon k)
    exact ⟨f, hfK, by simpa only [mem_compl_iff, not_not] using hf⟩
  choose f hfK hfU using this
  choose n hn hosc using fun k => mem_U.mp (hfU k)
  obtain ⟨g, -, φ, hφ, hlim⟩ := exists_tendsto_subseq hK f hfK
  have hgu : UniformContinuous (fun z : 𝕀 => (g.val z : ℝ)) :=
    CompactSpace.uniformContinuous_of_continuous (continuous_subtypeVal.comp g.property)
  obtain ⟨δ, hδ, hδg⟩ := Metric.uniformContinuous_iff.mp hgu (1 / 6) (by norm_num)
  let W : ℕ → Set 𝕀 := fun j => {z | (1 / 12 : ℝ) < |((f (φ j)).val z : ℝ) - g.val z|}
  have hWo : ∀ j, IsOpen (W j) := fun j => isOpen_lt continuous_const
    (((continuous_subtypeVal.comp (f (φ j)).property).sub
      (continuous_subtypeVal.comp g.property)).abs)
  let V : ℕ → Set 𝕀 := fun m => ⋃ j, ⋃ (_ : m ≤ j), W j
  have hVo : ∀ m, IsOpen (V m) := fun m => isOpen_iUnion fun j => isOpen_iUnion fun _ => hWo j
  have hVd : ∀ m, Dense (V m) := by
    intro m
    rw [Metric.dense_iff]
    intro z0 ε hε
    obtain ⟨J0, hJ0⟩ := exists_nat_gt (1 / min δ ε)
    set j := max m J0 with hjdef
    set N := n (φ j) with hNdef
    have hjN : j < N := lt_of_le_of_lt (hφ.id_le j) (hn (φ j))
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (Nat.zero_lt_of_lt hjN)
    have hmin : 0 < min δ ε := lt_min hδ hε
    have hN : 1 / (N : ℝ) < min δ ε := by
      have hJN : (J0 : ℝ) < N := by exact_mod_cast lt_of_le_of_lt (le_max_right m J0) hjN
      rw [div_lt_iff₀ hNpos]
      rw [div_lt_iff₀ hmin] at hJ0
      nlinarith
    have hz0 := z0.property
    set i := min ⌊(z0 : ℝ) * N⌋₊ (N - 1) with hidef
    have hN1 : 1 ≤ N := by omega
    have hiN : i < N := lt_of_le_of_lt (min_le_right _ _) (by omega)
    have hi1 : (i : ℝ) ≤ z0 * N :=
      (Nat.cast_le.2 (min_le_left _ _)).trans (Nat.floor_le (mul_nonneg hz0.1 hNpos.le))
    have hi2 : (z0 : ℝ) * N ≤ i + 1 := by
      rcases le_total ⌊(z0 : ℝ) * N⌋₊ (N - 1) with h | h
      · rw [hidef, min_eq_left h]
        exact (Nat.lt_floor_add_one _).le
      · rw [hidef, min_eq_right h, Nat.cast_sub hN1]
        have : (z0 : ℝ) * N ≤ N := by nlinarith [hz0.2]
        simpa only [Nat.cast_one, sub_add_cancel, ge_iff_le] using this
    have hzl : (i : ℝ) / N ≤ z0 := by rw [div_le_iff₀ hNpos]; exact hi1
    have hzr : (z0 : ℝ) ≤ ((i : ℝ) + 1) / N := by rw [le_div_iff₀ hNpos]; exact hi2
    have hsplit : ((i : ℝ) + 1) / N = i / N + 1 / N := by ring
    have hclose : ∀ w : 𝕀, J N i w → dist w z0 ≤ 1 / N := by
      rintro w ⟨hw1, hw2⟩
      rw [Subtype.dist_eq, Real.dist_eq, abs_sub_le_iff]
      constructor <;> linarith
    obtain ⟨x, y, ⟨hx, hy⟩, hfx, hfy⟩ := hosc (φ j) ⟨i, hiN⟩
    have hxy : dist x y < δ := by
      have : dist x y ≤ 1 / N := by
        obtain ⟨hx1, hx2⟩ := hx
        obtain ⟨hy1, hy2⟩ := hy
        rw [Subtype.dist_eq, Real.dist_eq, abs_sub_le_iff]
        constructor <;> linarith
      exact lt_of_le_of_lt this (lt_of_lt_of_le hN (min_le_left _ _))
    have hg := hδg hxy
    rw [Real.dist_eq] at hg
    have hball : ∀ w : 𝕀, J N i w → w ∈ Metric.ball z0 ε := fun w hw =>
      Metric.mem_ball.2 (lt_of_le_of_lt (hclose w hw) (lt_of_lt_of_le hN (min_le_right _ _)))
    have hmV : ∀ w : 𝕀, w ∈ W j → w ∈ V m := fun w hw =>
      mem_iUnion₂.2 ⟨j, le_max_left _ _, hw⟩
    by_cases hxW : x ∈ W j
    · exact ⟨x, hball x hx, hmV x hxW⟩
    · by_cases hyW : y ∈ W j
      · exact ⟨y, hball y hy, hmV y hyW⟩
      · exfalso
        simp only [W, mem_ofPred_eq, not_lt] at hxW hyW
        rw [abs_le] at hxW hyW
        rw [abs_lt] at hg
        obtain ⟨_, _⟩ := hxW
        obtain ⟨_, _⟩ := hyW
        obtain ⟨_, _⟩ := hg
        linarith
  have : Nonempty 𝕀 := ⟨⟨0, le_refl _, zero_le_one⟩⟩
  obtain ⟨z, hz⟩ := (dense_iInter_of_isOpen_nat hVo hVd).nonempty
  obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp (hlim z) (1 / 12) (by norm_num)
  obtain ⟨j, hj, hjW⟩ := mem_iUnion₂.mp (mem_iInter.mp hz M)
  have h1 := hM j hj
  rw [Real.dist_eq] at h1
  exact absurd hjW (not_lt.2 h1.le)

/-- Verified resolution of TBE-OP-0634. -/
public theorem proved : TkachukCpIntervalIntervalHasBanakhProp :=
  ⟨fun k => (U k)ᶜ, fun k => isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_U k, dense_U k⟩,
    fun K hK => compact_subset K hK⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0634

end _Consolidated_008

-- Source: TbeOp3160.lean
section _Consolidated_009

/-!
# TBE-OP-3160: `C_p(X)` has the Banakh property for first-countable pseudocompact non-scattered `X`

We prove `QagtPartQ3.TkachukFirstCountablePseudocompactNonScatteredCpBanakh`, Tkachuk's question
whether `C_p(X)` has the Banakh property (a sequence of closed nowhere dense sets swallowing every
compact set) whenever `X` is a first-countable pseudocompact non-scattered Tychonoff space. The
positive answer is Corollary 3.5 of M. Krupski, K. Kucharski and W. Marciszewski,
*Characterizing function spaces which have the property (B) of Banakh*, Rev. R. Acad. Cienc.
Exactas Fís. Nat. Ser. A Mat. RACSAM 119 (2025), Art. 75 (read in the arXiv preprint version,
arXiv:2407.18618v1, whose numbering we use). Here `C_p(X)` is the space of continuous real
functions on `X` with the topology of pointwise convergence.

Let `P` be a nonempty preperfect set and let `S 0, S 1, …` be the finite sets `block` of the
imported `Banakh` module (built inside `P`).
Following the proof of their Proposition 3.1, the sets `U k = { f | ∃ n, k < f on S n }` are open
and dense in `C_p(X)`, so their complements are closed and nowhere dense. If a compact set `K`
met every `U k`, pick `f k ∈ K ∩ U k`. Evaluations are bounded on `K`; this forces the witnesses
`n k` to be unbounded, and then first countability lets us choose open sets `V i`, each meeting
the sequence, with the closure of `V (i + 1)` inside `V i` and inside `{ f (k i) > k i }` for an
increasing sequence `k i`. Pseudocompactness gives a point in all these closures, at which the
evaluations on `K` are unbounded. The published proof instead combines Proposition 3.1 with
V. V. Tkachuk, Bull. Belg. Math. Soc. Simon Stevin 28 (2021), Theorem 3.19 (cited there for the
fact that a first-countable pseudocompact space with property `(κ)` is scattered), which we have
not read; this last part of the argument is our own reconstruction, not a published argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3160

open TopologyByExample.OpenProblems

variable {X : Type} [TopologicalSpace X]

/-- A first-countable pseudocompact Tychonoff space that is not scattered has `C_p(X)` with the
Banakh property. -/
theorem hasBanakhProp_cpSpace [T35Space X] [FirstCountableTopology X] [PseudocompactSpace X]
    (hX : ¬ ScatteredSpace X) : QagtPartQ3.HasBanakhProp (CpSpace X) := by
  classical
  obtain ⟨P, hP, x₀, hx₀⟩ : ∃ P : Set X, Preperfect P ∧ P.Nonempty := by
    by_contra h
    push Not at h
    exact hX ⟨h⟩
  choose B hB using fun x : X => (𝓝 x).exists_antitone_basis
  have hBm : ∀ x n, B x n ∈ 𝓝 x := fun x n => (hB x).toHasBasis.mem_of_mem trivial
  set p := pt P x₀ B with hp
  set S := block P x₀ B with hS
  let U : ℕ → Set (CpSpace X) := fun k => {f | ∃ n, ∀ y ∈ S n, (k : ℝ) < f.val y}
  have hUo : ∀ k, IsOpen (U k) := by
    intro k
    have : U k = ⋃ n, ⋂ y ∈ S n, {f : CpSpace X | (k : ℝ) < f.val y} := by
      ext f; simp only [mem_ofPred_eq, mem_iUnion, mem_iInter, U]
    rw [this]
    exact isOpen_iUnion fun n => isOpen_biInter_finset fun y _ =>
      isOpen_lt continuous_const (continuous_eval y)
  have hUd : ∀ k, Dense (U k) := by
    intro k
    rw [dense_iff_inter_open]
    rintro O hO ⟨f, hf⟩
    obtain ⟨I, hI, t, ht, hIt⟩ := exists_finite_of_mem_nhds (hO.mem_nhds hf)
    obtain ⟨n, hn⟩ := exists_block_disjoint hP hx₀ hBm hI
    obtain ⟨ψ, hψc, hψ0, hψI, hψS⟩ := exists_bump hI (S n) hn
    set c : ℝ := k + ∑ y ∈ S n, |f.val y| + 1 with hc
    have hc0 : 0 ≤ c := by
      have := Finset.sum_nonneg fun y (_ : y ∈ S n) => abs_nonneg (f.val y)
      positivity
    let g : CpSpace X := ⟨fun x => f.val x + c * ψ x, f.property.add (continuous_const.mul hψc)⟩
    refine ⟨g, hIt g fun y hy => ?_, n, fun y hy => ?_⟩
    · simpa [g, hψI y hy] using mem_of_mem_nhds (ht y)
    · have h1 : -|f.val y| ≤ f.val y := neg_abs_le _
      have h2 : |f.val y| ≤ ∑ z ∈ S n, |f.val z| :=
        Finset.single_le_sum (f := fun z => |f.val z|) (fun z _ => abs_nonneg _) hy
      have h3 : c ≤ c * ψ y := le_mul_of_one_le_right hc0 (hψS y hy)
      change (k : ℝ) < f.val y + c * ψ y
      linarith
  refine ⟨fun k => (U k)ᶜ, fun k => isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨hUo k, hUd k⟩, fun K hK => ?_⟩
  by_contra hcon
  have hmeet : ∀ k, ∃ f ∈ K, f ∈ U k := by
    intro k
    by_contra h
    push Not at h
    exact hcon ⟨k, fun f hf hfU => h f hf hfU⟩
  choose f hfK n hn using hmeet
  -- Evaluations are bounded above on `K`.
  have hbdd : ∀ x, ∃ c : ℝ, ∀ g ∈ K, g.val x ≤ c := fun x => by
    obtain ⟨c, hc⟩ := hK.bddAbove_image (continuous_eval x).continuousOn
    exact ⟨c, fun g hg => hc ⟨g, hg, rfl⟩⟩
  choose c hc using hbdd
  -- The witnesses `n k` are unbounded.
  have hunb : ∀ N k₀ : ℕ, ∃ k, k₀ < k ∧ N ≤ n k := by
    intro N k₀
    have hev : ∀ᶠ k : ℕ in atTop, k₀ < k ∧ ∀ m ∈ Finset.range N, c (p (Nat.pair 0 m)) < k := by
      refine (eventually_gt_atTop k₀).and ?_
      rw [eventually_all_finset]
      exact fun m _ => tendsto_natCast_atTop_atTop.eventually_gt_atTop _
    obtain ⟨k, hk₀, hk⟩ := hev.exists
    refine ⟨k, hk₀, ?_⟩
    by_contra hlt
    push Not at hlt
    have hmem : p (Nat.pair 0 (n k)) ∈ S (n k) :=
      Finset.mem_image.mpr ⟨0, by simp, rfl⟩
    have h1 := hn k _ hmem
    have h2 := hc (p (Nat.pair 0 (n k))) _ (hfK k)
    have h3 := hk (n k) (Finset.mem_range.mpr hlt)
    linarith
  -- One step of the nested construction.
  have hstep : ∀ (k : ℕ) (V : Set X), IsOpen V → (∃ j, p j ∈ V) → ∃ k' : ℕ, ∃ V' : Set X,
      k < k' ∧ IsOpen V' ∧ (∃ j, p j ∈ V') ∧ closure V' ⊆ V ∧
        closure V' ⊆ {x | (k' : ℝ) < (f k').val x} := by
    rintro k V hV ⟨j, hj⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_block_meets hP hx₀ hB j (hV.mem_nhds hj))
    obtain ⟨k', hkk, hNk⟩ := hunb N k
    obtain ⟨y, hyS, hyV⟩ := hN _ hNk
    have hyW : y ∈ {x | (k' : ℝ) < (f k').val x} := hn k' y hyS
    have hWo : IsOpen {x | (k' : ℝ) < (f k').val x} :=
      isOpen_lt continuous_const (f k').property
    obtain ⟨t, htn, htc, hts⟩ := exists_mem_nhds_isClosed_subset
      ((hV.inter hWo).mem_nhds ⟨hyV, hyW⟩)
    obtain ⟨j', -, rfl⟩ := Finset.mem_image.mp hyS
    have hcl : closure (interior t) ⊆ V ∩ {x | (k' : ℝ) < (f k').val x} :=
      (closure_minimal interior_subset htc).trans hts
    exact ⟨k', interior t, hkk, isOpen_interior, ⟨_, mem_interior_iff_mem_nhds.mpr htn⟩,
      hcl.trans inter_subset_left, hcl.trans inter_subset_right⟩
  choose! K' V' hK' using hstep
  let st : ℕ → ℕ × Set X := fun i =>
    Nat.rec (0, univ) (fun _ q => (K' q.1 q.2, V' q.1 q.2)) i
  have hst : ∀ i, st (i + 1) = (K' (st i).1 (st i).2, V' (st i).1 (st i).2) := fun _ => rfl
  have hinv : ∀ i, IsOpen (st i).2 ∧ ∃ j, p j ∈ (st i).2 := by
    intro i
    induction i with
    | zero => exact ⟨isOpen_univ, 0, mem_univ _⟩
    | succ i ih =>
      obtain ⟨-, ho, hj, -⟩ := hK' _ _ ih.1 ih.2
      rw [hst]
      exact ⟨ho, hj⟩
  have hprop : ∀ i, (st i).1 < (st (i + 1)).1 ∧ closure (st (i + 1)).2 ⊆ (st i).2 ∧
      closure (st (i + 1)).2 ⊆ {x | ((st (i + 1)).1 : ℝ) < (f (st (i + 1)).1).val x} := by
    intro i
    obtain ⟨hlt, -, -, h1, h2⟩ := hK' _ _ (hinv i).1 (hinv i).2
    rw [hst]
    exact ⟨hlt, h1, h2⟩
  have hge : ∀ i, i ≤ (st i).1 := by
    intro i
    induction i with
    | zero => exact Nat.zero_le _
    | succ i ih => exact Nat.succ_le_of_lt (ih.trans_lt (hprop i).1)
  obtain ⟨x, hx⟩ := exists_mem_forall_closure (fun i => (st i).2) (fun i => (hinv i).1)
    (fun i => by obtain ⟨j, hj⟩ := (hinv i).2; exact ⟨_, hj⟩) (fun i => (hprop i).2.1)
  obtain ⟨i, hi⟩ := exists_nat_gt (c x)
  have h1 : ((st (i + 1)).1 : ℝ) < (f (st (i + 1)).1).val x := (hprop i).2.2 (hx (i + 1))
  have h2 := hc x _ (hfK (st (i + 1)).1)
  have h3 : ((i + 1 : ℕ) : ℝ) ≤ ((st (i + 1)).1 : ℝ) := Nat.cast_le.mpr (hge (i + 1))
  push_cast at h3
  linarith

/-- **TBE-OP-3160** holds: every first-countable pseudocompact non-scattered Tychonoff space `X`
has `C_p(X)` with the Banakh property (Krupski–Kucharski–Marciszewski, Corollary 3.5; the last
step of the proof here is our own reconstruction, see the module docstring). -/
theorem proved : QagtPartQ3.TkachukFirstCountablePseudocompactNonScatteredCpBanakh := by
  intro X _ hT hF hP hS
  exact hasBanakhProp_cpSpace hS

end TopologyByExample.OpenProblems.Solutions.TbeOp3160

end
end _Consolidated_009

-- Source: DiscreteSelection/Blocks.lean
section _Consolidated_010

/-!
# A criterion for winning the discrete selection game

We use countably many pairs of disjoint compact blocks. In each round the picker can
shrink any block off the finite support of the current move. Compactness leaves a point
in each nested sequence of blocks. If the two blocks of some pair are sufficiently close
in the values of a given function, the surviving points of that pair exclude all late
responses from a neighbourhood of the function.

The finite interpolation and history recursion come from the solution of TBE-OP-3187.
The final two-point neighbourhood argument adapts that file, written by Claude under
the direction of Lucas Wiman.
This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.DiscreteSelection

open QagtPartQ3 (CpUnitInterval IsDiscretelyGSelective)
open TbeOp3187 (exists_center exists_cp_eqOn histState histState_induction
  isClosed_and_isDiscrete_of_finite)

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A system of disjoint blocks that can be shrunk off finite sets and detect every
continuous function via a pair with small oscillation gives a winning strategy. -/
theorem selective_of_blocks (E : ℕ → Set X) (B : ℕ → Set (Set X))
    (hne : ∀ i, (B i).Nonempty)
    (hB : ∀ i C, C ∈ B i → C.Nonempty ∧ IsClosed C ∧ C ⊆ E i)
    (hshrink : ∀ i C, C ∈ B i → ∀ Q : Set X, Q.Finite →
      ∃ D ∈ B i, D ⊆ C ∧ Disjoint Q D)
    (hdis : Pairwise fun i j ↦ Disjoint (E i) (E j))
    (hosc : ∀ f : CpUnitInterval X, ∃ i, ∀ a ∈ E (2 * i), ∀ b ∈ E (2 * i + 1),
      |(f.val a : ℝ) - (f.val b : ℝ)| < 1 / 2) :
    IsDiscretelyGSelective (CpUnitInterval X) := by
  classical
  let Move := {U : Set (CpUnitInterval X) // IsOpen U ∧ U.Nonempty}
  let State := (i : ℕ) → B i
  choose g Q hQ hg using fun U : Move ↦ exists_center U
  let s₀ : State := fun i ↦ ⟨(hne i).choose, (hne i).choose_spec⟩
  have hstep (s : State) (U : Move) :
      ∃ t : State, ∀ i, (t i).val ⊆ (s i).val ∧ Disjoint (Q U) (t i).val := by
    choose D hD hsub hd using fun i ↦ hshrink i (s i).val (s i).property (Q U) (hQ U)
    exact ⟨fun i ↦ ⟨D i, hD i⟩, fun i ↦ ⟨hsub i, hd i⟩⟩
  choose step hstep using hstep
  let W (n : ℕ) (h : Fin (n + 1) → Move) : State := histState s₀ step n h
  have hlast (n : ℕ) (h : Fin (n + 1) → Move) (i : ℕ) :
      Disjoint (Q (h (Fin.last n))) ((W n h) i).val := by
    cases n <;> exact (hstep _ _ i).2
  let block (s : State) (n r : ℕ) : Set X := ⋃ j : Fin (n + 1), (s (2 * j.val + r)).val
  have hblock (s : State) (n r : ℕ) : IsClosed (block s n r) :=
    isClosed_iUnion_of_finite fun j ↦ (hB _ _ (s (2 * j.val + r)).property).2.1
  have hans (n : ℕ) (h : Fin (n + 1) → Move) :
      ∃ f : CpUnitInterval X, f ∈ (h (Fin.last n)).val ∧
        (∀ x ∈ block (W n h) n 0, (f.val x : ℝ) = 0) ∧
        ∀ x ∈ block (W n h) n 1, (f.val x : ℝ) = 1 := by
    have hab : Disjoint (block (W n h) n 0) (block (W n h) n 1) := by
      refine disjoint_left.2 fun x hx hy ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      obtain ⟨j, hj⟩ := mem_iUnion.mp hy
      exact disjoint_left.1 (hdis (show 2 * i.val + 0 ≠ 2 * j.val + 1 by omega))
        ((hB _ _ ((W n h) _).property).2.2 hi) ((hB _ _ ((W n h) _).property).2.2 hj)
    have hq (r : ℕ) : Disjoint (Q (h (Fin.last n))) (block (W n h) n r) :=
      disjoint_iUnion_right.mpr fun _ ↦ hlast n h _
    obtain ⟨f, hf, ha, hb⟩ := exists_cp_eqOn (g (h (Fin.last n))) (hblock _ _ _) (hblock _ _ _)
      (hQ _).isClosed hab (disjoint_union_right.mpr ⟨hq 0, hq 1⟩)
    exact ⟨f, hg _ f hf, ha, hb⟩
  choose ans hans using hans
  refine ⟨ans, fun n h ↦ (hans n h).1, fun U ↦ ?_⟩
  let play (n : ℕ) := ans n fun j ↦ U j.val
  let C (n i : ℕ) := ((W n fun j ↦ U j.val) i).val
  have hC (n i : ℕ) : C n i ∈ B i := ((W n fun j ↦ U j.val) i).property
  have hsurv (i : ℕ) : ∃ x, ∀ n, x ∈ C n i := by
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ C n i) (fun n ↦ (hstep (W n fun j ↦ U j.val) (U (n + 1)) i).1)
      (fun n ↦ (hB _ _ (hC n i)).1) (hB _ _ (hC 0 i)).2.1.isCompact
      (fun n ↦ (hB _ _ (hC n i)).2.1)
    exact ⟨x, mem_iInter.mp hx⟩
  choose x hx using hsurv
  refine isClosed_and_isDiscrete_of_finite fun f ↦ ?_
  obtain ⟨N, hN⟩ := hosc f
  let a := x (2 * N)
  let b := x (2 * N + 1)
  have hab := hN a ((hB _ _ (hC 0 _)).2.2 (hx _ 0)) b ((hB _ _ (hC 0 _)).2.2 (hx _ 0))
  have ev (z : X) : Continuous fun h : CpUnitInterval X ↦ (h.val z : ℝ) :=
    continuous_subtypeVal.comp ((continuous_apply z).comp continuous_subtypeVal)
  refine ⟨{h | dist (h.val a : ℝ) (f.val a) < 1 / 4} ∩ {h | dist (h.val b : ℝ) (f.val b) < 1 / 4},
    inter_mem ((ev a).continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num)))
      ((ev b).continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num))), ?_⟩
  refine ((finite_Iio N).image play).subset ?_
  rintro _ ⟨⟨ha, hb⟩, ⟨n, rfl⟩⟩
  refine ⟨n, ?_, rfl⟩
  by_contra hn
  let j : Fin (n + 1) := ⟨N, by change ¬n < N at hn; omega⟩
  have ha0 := (hans n (fun j ↦ U j.val)).2.1 a
    (mem_iUnion.mpr ⟨j, by simpa only [Nat.add_zero, j, a] using hx (2 * N) n⟩)
  have hb1 := (hans n (fun j ↦ U j.val)).2.2 b
    (mem_iUnion.mpr ⟨j, by simpa only [j, b] using hx (2 * N + 1) n⟩)
  change dist ((ans n _).val a : ℝ) (f.val a) < _ at ha
  change dist ((ans n _).val b : ℝ) (f.val b) < _ at hb
  rw [ha0, Real.dist_eq, abs_lt] at ha
  rw [hb1, Real.dist_eq, abs_lt] at hb
  rw [abs_lt] at hab
  linarith [ha.1, hb.2, hab.1]

end TopologyByExample.OpenProblems.Solutions.DiscreteSelection

end
end
end _Consolidated_010

-- Source: TbeOp3187.lean
section _Consolidated_011

/-!
# TBE-OP-3187: `C_p(X, [0, 1])` is discretely `g`-selective for uncountable first-countable compacta

We prove `QagtPartQ3.TkachukUncountableFirstCountableCompactCpIDiscretelyGSelective`, the
question of V. V. Tkachuk (*`C_p`-theory in 2022*, Questions and Answers in General Topology 41
(2023), Problem 49) whether, for every uncountable first-countable compact space `X`, Player P
has a winning strategy in the discrete selection game `CD(C_p(X, [0, 1]))` of Definition 5.35 of
the same survey. The answer is yes.

The condensation points of `X` form a nonempty set without isolated points
(`condensationPoints_nonempty`, `exists_mem_condensationPoints_ne`), and every point has a
countable neighbourhood base, so `isDiscretelyGSelective_of_crowded` applies. That theorem adapts
the proof of Theorem 5.49 of the survey, which treats zero-dimensional crowded pseudocompact
spaces: the adequate-set bookkeeping, the enlargement step `(∗)` and the final compactness
argument are taken from it, while the use of closed neighbourhoods of points of a crowded set in
place of clopen pieces, the Urysohn functions used for the answers, and the condensation-point
argument are the agents' own. No source that was read states this answer. The argument has not
been checked by a human and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3187

open TopologyByExample.OpenProblems

/-- **TBE-OP-3187** (positive answer): for every uncountable first-countable compact Hausdorff
space `X`, the space `C_p(X, [0, 1])` is discretely `g`-selective. -/
theorem proved : QagtPartQ3.TkachukUncountableFirstCountableCompactCpIDiscretelyGSelective := by
  intro X _ _ _ hX _
  obtain ⟨p, hp⟩ := condensationPoints_nonempty hX
  exact isDiscretelyGSelective_of_crowded hp fun x hx U hU ↦
    exists_mem_condensationPoints_ne hx hU

end TopologyByExample.OpenProblems.Solutions.TbeOp3187

end
end _Consolidated_011

-- Source: TbeOp4553.lean
section _Consolidated_012

/-!
# TBE-OP-4553: Universal normal `T₁`-space of weak density at most `τ`

We prove `QagtPartQ3.BeshimovUniversalNormalSpaceBoundedWeakDensity`
(Beshimov et al., QAGT 44(1), Problem 2.29, p. 10): for every infinite cardinal `τ`, there exists a
normal `T₁`-space `T` of weak density at most `τ` into which every normal `T₁`-space `X` of weak
density at most `τ` embeds topologically.

## Proof

Given `τ : Cardinal.{0}` with `ℵ₀ ≤ τ`, let `K := τ.out`, `J := K → Bool`, and take the same
Tychonoff cube `T := J → unitInterval` from `TbeOp4552`:

1. **`HasWeakDensityLe T τ`:** By `TbeOp4552.exists_dense_subset_cube`, `T` has a dense subset `D`
   of cardinality `≤ τ`. Taking `ι := ↥D` and `ℬ d := {U | IsOpen U ∧ d.val ∈ U}` gives at most
   `τ` centered families of nonempty open sets whose union is a `π`-base of `T`.
2. **Universality:** Let `X` be a normal `T₁`-space with `HasWeakDensityLe X τ`, witnessed by
   `ι : Type` (`#ι ≤ τ`) and centered families `ℬ : ι → Set (Set X)` forming a `π`-base. Define
   `Φ : RegOpen X → Set ι` by `Φ R := {i : ι | ∃ U ∈ ℬ i, U ⊆ R.val}`. If `Φ R₁ = Φ R₂`, then
   for any `x ∈ R₁` and open `W ∋ x`, the `π`-base property yields `U ∈ ℬ i` with `U ⊆ W ∩ R₁`,
   so `i ∈ Φ R₁ = Φ R₂`, yielding `U' ∈ ℬ i` with `U' ⊆ R₂`; centeredness gives
   `(U ∩ U').Nonempty`, hence `(W ∩ R₂).Nonempty`. Thus `R₁ ⊆ closure R₂` and symmetrically
   `R₂ ⊆ closure R₁`, forcing `R₁ = R₂`. Hence `#(RegOpen X) ≤ #(Set ι) = 2 ^ #ι ≤ 2 ^ τ = #J`,
   and `TbeOp4552.exists_isEmbedding_cube_of_mk_regOpen_le` produces a topological embedding
   `X → T`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4553

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp4552
open Set Cardinal

/-- Every space with a dense subset of cardinality `≤ τ` has weak density at most `τ`. -/
lemma hasWeakDensityLe_of_dense {T : Type} [TopologicalSpace T] {τ : Cardinal.{0}}
    {D : Set T} (hDdense : Dense D) (hDcard : #D ≤ τ) : HasWeakDensityLe T τ := by
  refine ⟨↥D, fun d ↦ {U : Set T | IsOpen U ∧ d.val ∈ U}, hDcard, ?_, ?_⟩
  · intro d
    refine ⟨fun U hU ↦ ⟨hU.1, ⟨d.val, hU.2⟩⟩, ?_⟩
    intro F hF
    refine ⟨d.val, mem_iInter₂.mpr fun U hU ↦ (hF (Finset.mem_coe.mpr hU)).2⟩
  · intro V hVo hVne
    obtain ⟨x, hxV, hxD⟩ := hDdense.inter_open_nonempty V hVo hVne
    exact ⟨⟨x, hxD⟩, V, ⟨hVo, hxV⟩, Subset.rfl⟩

/-- **TBE-OP-4553** is true: for every infinite cardinal `τ`, the Tychonoff cube `[0, 1]^(2^τ)`
is a universal normal `T₁`-space of weak density at most `τ`. -/
theorem proved : QagtPartQ3.BeshimovUniversalNormalSpaceBoundedWeakDensity := by
  intro τ hτ
  let K : Type := τ.out
  have hKcard : #K = τ := Cardinal.mk_out τ
  have _ : Infinite K := Cardinal.infinite_iff.mpr (hKcard ▸ hτ)
  let J : Type := K → Bool
  have _ : Infinite J := by
    refine Cardinal.infinite_iff.mpr ?_
    calc
      ℵ₀ ≤ τ := hτ
      _ = #K := hKcard.symm
      _ ≤ (2 : Cardinal.{0}) ^ #K := le_of_lt (Cardinal.cantor #K)
      _ = #J := by simp only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const,
          lift_eq_id, id_eq, J]
  obtain ⟨D, hDdense, hDcard⟩ := exists_dense_subset_cube (K := K)
  refine ⟨J → unitInterval, inferInstance, inferInstance, inferInstance,
    hasWeakDensityLe_of_dense hDdense (hKcard ▸ hDcard), ?_⟩
  intro X _ _ _ ⟨ι, ℬ, hιcard, hℬcent, hℬpi⟩
  let Φ : RegOpen X → Set ι := fun R ↦ {i : ι | ∃ U ∈ ℬ i, U ⊆ R.val}
  have hΦinj : Function.Injective Φ := by
    intro R₁ R₂ hEq
    have hsub_cl : ∀ A B : RegOpen X, Φ A = Φ B → A.val ⊆ closure B.val := by
      intro A B hAB x hxA
      rw [mem_closure_iff]
      intro W hWo hxW
      obtain ⟨i, U, hUℬ, hUsub⟩ := hℬpi (W ∩ A.val) (hWo.inter (isOpen_regOpen A)) ⟨x, hxW, hxA⟩
      have hiA : i ∈ Φ A := ⟨U, hUℬ, hUsub.trans inter_subset_right⟩
      have hiB : i ∈ Φ B := hAB ▸ hiA
      obtain ⟨U', hU'ℬ, hU'sub⟩ := hiB
      classical
      have hFsub : (↑({U, U'} : Finset (Set X)) : Set (Set X)) ⊆ ℬ i := by
        intro S hS
        simp only [Finset.coe_insert, Finset.coe_singleton, mem_insert_iff,
          mem_singleton_iff] at hS
        rcases hS with rfl | rfl <;> assumption
      obtain ⟨y, hy⟩ := (hℬcent i).2 {U, U'} hFsub
      have hyU : y ∈ U := mem_iInter₂.mp hy U (by simp)
      have hyU' : y ∈ U' := mem_iInter₂.mp hy U' (by simp)
      exact ⟨y, (hUsub hyU).1, hU'sub hyU'⟩
    have hcl_eq : closure R₁.val = closure R₂.val := Subset.antisymm
      (closure_minimal (hsub_cl R₁ R₂ hEq) isClosed_closure)
      (closure_minimal (hsub_cl R₂ R₁ hEq.symm) isClosed_closure)
    apply Subtype.ext
    rw [← R₁.property, ← R₂.property, hcl_eq]
  have hRegCard : #(RegOpen X) ≤ #J := by
    calc
      #(RegOpen X) ≤ #(Set ι) := Cardinal.mk_le_of_injective hΦinj
      _ = (2 : Cardinal.{0}) ^ #ι := Cardinal.mk_set
      _ ≤ (2 : Cardinal.{0}) ^ #K := Cardinal.power_le_power_left (by norm_num) (hKcard ▸ hιcard)
      _ = #J := by simp only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const,
          lift_eq_id, id_eq, J]
  exact exists_isEmbedding_cube_of_mk_regOpen_le hRegCard

end TopologyByExample.OpenProblems.Solutions.TbeOp4553

end
end _Consolidated_012

-- Source: TbeOp4775.lean
section _Consolidated_013

/-!
# TBE-OP-4775: Alexandroff `T₀`-spaces with `Ind = m ≤ n = ind`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactLargeAndSmallInd` (Question 3.9 of the source):
for all positive integers `m ≤ n` there is an Alexandroff `T₀`-space with `Ind = m` and
`ind = n`.

The space is the comb `AlexPoset.Comb (m + 1) n ℓ` with `ℓ i = i - 1`: a chain
`q 0 < ⋯ < q (n - 1)` and minimal points `p 0, p 1` below `q 0` and `p i` below `q (i - 1)` for
`2 ≤ i ≤ m`. Its height is `n`, so `ind = n`. A nonempty closed set contains a minimal point
`p i`, so the frontier of an open set containing it lies in the minimal points and
`q 0, …, q (i - 2)`, of height `≤ m - 1`; hence `Ind ≤ m`. Conversely the closed point `p m` has
the minimal neighbourhood `{p m, q (m - 1), …, q (n - 1)}`, whose frontier contains the same
configuration one size smaller; by induction `Ind ≥ m` (`AlexPoset.not_largeInd_of_config`).

The question is Question 3.9 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper.
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4775

/-- Every pair `Ind = m ≤ n = ind` of positive integers is realised by an Alexandroff
`T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactLargeAndSmallInd := by
  intro m n hm hmn
  let ℓ : ℕ → ℕ := fun i => i - 1
  have h0 : ℓ 0 = 0 := rfl
  refine ⟨Comb (m + 1) n ℓ, inferInstance, isAlexandroffSpace, inferInstance,
    ⟨⟨Comb.p 0⟩, ?_, Or.inr ?_⟩, Comb.ind_exact (Nat.succ_pos m) (by omega) h0⟩
  · have := Comb.largeInd_le (b := n) (m - 1) (Nat.succ_pos m) h0
      fun i hi => by simp only [ℓ]; omega
    rwa [Nat.sub_add_cancel hm] at this
  · refine Comb.not_largeInd (m - 1) (fun i => ⟨min i m, by omega⟩)
      (fun j => ⟨min (j - 1) (n - 1), by omega⟩) ?_ ?_ ?_ ?_
    · intro i hi j hj h
      have := congrArg Fin.val h
      simp only at this
      omega
    · intro i j h1 h2 h3
      simp only [ℓ]
      omega
    · intro i j h1 h2 h3
      simp only [ℓ]
      omega
    · intro j j' h1 h2 h3
      simp only
      omega

end TopologyByExample.OpenProblems.Solutions.TbeOp4775

end
end _Consolidated_013

-- Source: TbeOp4776.lean
section _Consolidated_014

/-!
# TBE-OP-4776: Alexandroff `T₀`-spaces with `Ind = m ≤ n = dim`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactLargeIndAndCoveringDim` (Question 4.32 of the
source): for all positive integers `m ≤ n` there is an Alexandroff `T₀`-space with `Ind = m`
and `dim = n`.

The space is the comb `AlexPoset.Comb (n + 1) m ℓ` with `ℓ i = i - (n - m) - 1`: a chain
`q 0 < ⋯ < q (m - 1)` and `n + 1` minimal points, the first `n - m + 1` of them below `q 0` and
the point `p (n - m + i)` below `q (i - 1)` for `1 ≤ i ≤ m`. All minimal points lie below
`q (m - 1)`, so `dim = n`. A nonempty closed set contains a minimal point `p i`, so the frontier
of an open set containing it lies in the minimal points and `q 0, …, q (ℓ i - 1)`, of height
`≤ m - 1`; hence `Ind ≤ m`. Conversely the closed point `p n` has the minimal neighbourhood
`{p n, q (m - 1)}`, whose frontier contains the same configuration one size smaller; by
induction `Ind ≥ m` (`AlexPoset.not_largeInd_of_config`).

The question is Question 4.32 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper.
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4776

/-- Every pair `Ind = m ≤ n = dim` of positive integers is realised by an Alexandroff
`T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactLargeIndAndCoveringDim := by
  intro m n hm hmn
  let ℓ : ℕ → ℕ := fun i => i - (n - m) - 1
  have h0 : ℓ 0 = 0 := by simp only [zero_tsub, zero_le, Nat.sub_eq_zero_of_le, ℓ]
  refine ⟨Comb (n + 1) m ℓ, inferInstance, isAlexandroffSpace, inferInstance,
    ⟨⟨Comb.p 0⟩, ?_, Or.inr ?_⟩, Comb.dim_exact n hm h0 fun i hi => by simp only [ℓ]; omega⟩
  · have := Comb.largeInd_le (b := m) (m - 1) (Nat.succ_pos n) h0
      fun i hi => by simp only [ℓ]; omega
    rwa [Nat.sub_add_cancel hm] at this
  · refine Comb.not_largeInd (m - 1) (fun i => ⟨min (i + (n - m)) n, by omega⟩)
      (fun j => ⟨min (j - 1) (m - 1), by omega⟩) ?_ ?_ ?_ ?_
    · intro i hi j hj h
      have := congrArg Fin.val h
      simp only at this
      omega
    · intro i j h1 h2 h3
      simp only [ℓ]
      omega
    · intro i j h1 h2 h3
      simp only [ℓ]
      omega
    · intro j j' h1 h2 h3
      simp only
      omega

end TopologyByExample.OpenProblems.Solutions.TbeOp4776

end
end _Consolidated_014

-- Source: TbeOp4778.lean
section _Consolidated_015

/-!
# TBE-OP-4778: Alexandroff `T₀`-spaces with `ind = m` and `dim = n`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactSmallIndAndCoveringDim` (Question 4.35 of the
source): for all positive integers `m, n` there is an Alexandroff `T₀`-space with `ind = m` and
`dim = n`. The answer is yes, by a short construction: the "broom" with `n + 1` minimal points
below the bottom of a chain of `m` points, with the upper-set topology. Its height is `m`, so
`ind = m`, and all `n + 1` minimal points lie below the top of the chain, so `dim = n`
(`AlexPoset.Comb` with `ℓ = 0`).

The question is Question 4.35 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper. The answer follows quickly from two facts recorded in that
survey: `ind` of an Alexandroff `T₀`-space is the height of its specialization order, and the
covering dimension of a finite space is determined by its minimal open sets.
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4778

/-- Every pair `(ind, dim) = (m, n)` of positive integers is realised by an Alexandroff
`T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactSmallIndAndCoveringDim := fun m n hm _ =>
  ⟨Comb (n + 1) m (fun _ => 0), inferInstance, isAlexandroffSpace, inferInstance,
    Comb.ind_exact (Nat.succ_pos n) hm rfl, Comb.dim_exact n hm rfl fun _ _ => hm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4778

end
end _Consolidated_015

-- Source: TbeOp4779.lean
section _Consolidated_016

/-!
# TBE-OP-4779: Alexandroff `T₀`-spaces with `ind = m` and `dim_q = n`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactSmallIndAndQuasiDim` (Question 6.12 of the
source): for all positive integers `m, n` there is an Alexandroff `T₀`-space with `ind = m` and
quasi covering dimension `dim_q = n`. The answer is yes, by a short construction: the "broom"
with `n + 1` minimal points below the bottom of a chain of `m` points, with the upper-set
topology. Its height is `m`, so `ind = m`; its width is `n + 1` and its `n + 1` minimal points
form an antichain with dense upper closure below the top of the chain, so `dim_q = n`
(`AlexPoset.Comb` with `ℓ = 0`).

The question is Question 6.12 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper. The answer follows quickly from two facts recorded in that
survey: `ind` of an Alexandroff `T₀`-space is the height of its specialization order, and `dim_q` is
the supremum of the covering dimensions of the open dense subspaces.
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4779

/-- Every pair `(ind, dim_q) = (m, n)` of positive integers is realised by an Alexandroff
`T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactSmallIndAndQuasiDim := fun m n hm hn =>
  ⟨Comb (n + 1) m (fun _ => 0), inferInstance, isAlexandroffSpace, inferInstance,
    Comb.ind_exact (Nat.succ_pos n) hm rfl, (Comb.quasi_exact n hm rfl fun _ _ => hm).1,
    ((Comb.quasi_exact n hm rfl fun _ _ => hm).2.resolve_left (by omega))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4779

end
end _Consolidated_016

-- Source: AlexandroffDimension/Tail.lean
section _Consolidated_017

/-!
# Combs with a tail

`Tail m c` is the partial order with minimal points `p 0, …, p m` (the teeth), a chain
`q 0 < ⋯ < q (m - 1)` (the spine) and a chain `r 0 < ⋯ < r (c - 1)` (the tail), where
`p i < q j` exactly when `i - 1 ≤ j`, and `p m < r k` for every `k`; it carries the upper-set
(Alexandroff) topology. Without the tail it is the comb used for `TBE-OP-4775` with `n = m`.

For `m ≥ 1`:

* `exactLargeInd`: `Ind (Tail m c) = m`;
* `frontier_largeInd_le`: if `F` is closed and contains the tooth `p i`, the frontier of the
  upper closure of `F` has `Ind ≤ i - 1`; it is empty if `F` contains no tooth
  (`frontier_upperClosure_eq_empty`).

The tail never meets these frontiers, so it does not change the dimension; it only multiplies
the closed sets with a given upper closure. The computations are the agents' own; they are not
claimed as new and have not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.AlexPoset

/-- The comb with a tail: teeth `p i` (`i ≤ m`), spine `q j` (`j < m`), tail `r k` (`k < c`). -/
inductive Tail (m c : ℕ) : Type
  | p : Fin (m + 1) → Tail m c
  | q : Fin m → Tail m c
  | r : Fin c → Tail m c

namespace Tail

variable {m c : ℕ}

/-- The order relation of `Tail`. -/
def le : Tail m c → Tail m c → Prop
  | .p i, .p i' => i = i'
  | .p i, .q j => (i : ℕ) - 1 ≤ j
  | .p i, .r _ => (i : ℕ) = m
  | .q _, .p _ => False
  | .q j, .q j' => j ≤ j'
  | .q _, .r _ => False
  | .r _, .p _ => False
  | .r _, .q _ => False
  | .r k, .r k' => k ≤ k'

instance : PartialOrder (Tail m c) where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp only [le] <;> intro h1 h2
    all_goals first
      | exact h1.elim
      | exact h2.elim
      | exact h1
      | exact le_trans h1 h2
      | (subst h1; exact h2)
  le_antisymm x y := by
    cases x <;> cases y <;> simp only [le] <;> intro h1 h2
    all_goals first
      | exact h1.elim
      | exact h2.elim
      | exact congrArg _ (le_antisymm h1 h2)
      | (subst h1; rfl)

/-- Two teeth are comparable only when equal. -/
@[simp] theorem p_le_p {i i' : Fin (m + 1)} : (p i : Tail m c) ≤ p i' ↔ i = i' := Iff.rfl
/-- `p i ≤ q j` iff `i - 1 ≤ j`. -/
@[simp] theorem p_le_q {i : Fin (m + 1)} {j : Fin m} :
    (p i : Tail m c) ≤ q j ↔ (i : ℕ) - 1 ≤ j := Iff.rfl
/-- `p i ≤ r k` iff `i = m`. -/
@[simp] theorem p_le_r {i : Fin (m + 1)} {k : Fin c} : (p i : Tail m c) ≤ r k ↔ (i : ℕ) = m :=
  Iff.rfl
/-- The spine is ordered as `Fin m`. -/
@[simp] theorem q_le_q {j j' : Fin m} : (q j : Tail m c) ≤ q j' ↔ j ≤ j' := Iff.rfl
/-- The tail is ordered as `Fin c`. -/
@[simp] theorem r_le_r {k k' : Fin c} : (r k : Tail m c) ≤ r k' ↔ k ≤ k' := Iff.rfl
/-- No spine point lies below a tooth. -/
@[simp] theorem not_q_le_p {j : Fin m} {i : Fin (m + 1)} : ¬ (q j : Tail m c) ≤ p i := id
/-- No spine point lies below a tail point. -/
@[simp] theorem not_q_le_r {j : Fin m} {k : Fin c} : ¬ (q j : Tail m c) ≤ r k := id
/-- No tail point lies below a tooth. -/
@[simp] theorem not_r_le_p {k : Fin c} {i : Fin (m + 1)} : ¬ (r k : Tail m c) ≤ p i := id
/-- No tail point lies below a spine point. -/
@[simp] theorem not_r_le_q {k : Fin c} {j : Fin m} : ¬ (r k : Tail m c) ≤ q j := id

instance : TopologicalSpace (Tail m c) := Topology.upperSet _
instance : Topology.IsUpperSet (Tail m c) := ⟨rfl⟩

/-- The rank `p i ↦ 0`, `q j ↦ j + 1`, `r k ↦ k + 1`. -/
def rank : Tail m c → ℕ
  | .p _ => 0
  | .q j => j + 1
  | .r k => k + 1

/-- The rank is strictly monotone. -/
theorem rank_strictMono : StrictMono (rank : Tail m c → ℕ) := by
  intro x y hxy
  cases x <;> cases y <;> simp only [lt_iff_le_not_ge, p_le_p, p_le_q, p_le_r, q_le_q, r_le_r,
    not_q_le_p, not_q_le_r, not_r_le_p, not_r_le_q, rank, false_and, Fin.le_def] at hxy ⊢
  all_goals omega

/-- Anything below a tooth is that tooth. -/
theorem eq_of_le_p {x : Tail m c} {i : Fin (m + 1)} (h : x ≤ p i) : x = p i := by
  cases x with
  | p i' => exact congrArg _ (p_le_p.1 h)
  | q j => exact absurd h not_q_le_p
  | r k => exact absurd h not_r_le_p

/-- A nonempty closed set contains a tooth. -/
theorem exists_p_mem {F : Set (Tail m c)} (hF : IsClosed F) (hne : F.Nonempty) :
    ∃ i, p i ∈ F := by
  obtain ⟨x, hx⟩ := hne
  cases x with
  | p i => exact ⟨i, hx⟩
  | q j => exact ⟨0, isClosed_iff.1 hF (show (p 0 : Tail m c) ≤ q j by simp) hx⟩
  | r k => exact ⟨Fin.last m, isClosed_iff.1 hF (show (p (Fin.last m) : Tail m c) ≤ r k by
      simp) hx⟩

/-- The frontier of the upper closure of a closed set misses the tail, and contains only spine
points `q j` with `j + 1 ≤ i - 1` for every tooth `p i` of the set. -/
theorem rank_le_of_mem_frontier {F : Set (Tail m c)} (hF : IsClosed F) {y : Tail m c}
    (hy : y ∈ frontier (upperClosure F : Set (Tail m c))) {i : Fin (m + 1)} (hi : p i ∈ F) :
    rank y ≤ (i : ℕ) - 1 := by
  obtain ⟨hyW, v, hv, hyv⟩ := (mem_frontier_iff (upperClosure F).upper).1 hy
  obtain ⟨a, ha, hav⟩ := mem_upperClosure.1 hv
  cases y with
  | p _ => simp only [rank, zero_le]
  | q j =>
    simp only [rank]
    by_contra hcon
    exact hyW (mem_upperClosure.2 ⟨p i, hi, by simp only [p_le_q]; omega⟩)
  | r k =>
    exfalso
    have hpm : p (Fin.last m) ∈ F := by
      cases v with
      | p _ => exact absurd hyv not_r_le_p
      | q _ => exact absurd hyv not_r_le_q
      | r _ =>
        cases a with
        | p i' =>
          have : (i' : ℕ) = m := p_le_r.1 hav
          rwa [show i' = Fin.last m from Fin.ext this] at ha
        | q _ => exact absurd hav not_q_le_r
        | r k' => exact isClosed_iff.1 hF (show (p (Fin.last m) : Tail m c) ≤ r k' by simp) ha
    exact hyW (mem_upperClosure.2 ⟨_, hpm, by simp⟩)

/-- If a closed set contains no tooth, the frontier of its upper closure is empty. -/
theorem frontier_upperClosure_eq_empty {F : Set (Tail m c)} (hF : IsClosed F)
    (h : ∀ i, p i ∉ F) : frontier (upperClosure F : Set (Tail m c)) = ∅ := by
  have : F = ∅ := by
    by_contra hne
    obtain ⟨i, hi⟩ := exists_p_mem hF (ne_empty_iff_nonempty.1 hne)
    exact h i hi
  subst this
  simp only [upperClosure_empty, UpperSet.coe_top, frontier_empty]

/-- The frontier of the upper closure of a closed set containing the tooth `p i` has
`Ind ≤ h` whenever `i - 1 ≤ h`. -/
theorem frontier_largeInd_le {F : Set (Tail m c)} (hF : IsClosed F) {i : Fin (m + 1)}
    (hi : p i ∈ F) {h : ℕ} (hh : (i : ℕ) - 1 ≤ h) :
    LargeInductiveDimLe h (frontier (upperClosure F : Set (Tail m c))) :=
  largeInd_le_of_rank h (fun y => rank y.val) (fun _ _ hxy => rank_strictMono hxy)
    fun y => (rank_le_of_mem_frontier hF y.property hi).trans hh

/-- The frontier of the upper closure of a closed set without teeth has `Ind ≤ h`. -/
theorem frontier_largeInd_le_of_forall {F : Set (Tail m c)} (hF : IsClosed F)
    (h0 : ∀ i, p i ∉ F) (h : ℕ) :
    LargeInductiveDimLe h (frontier (upperClosure F : Set (Tail m c))) := by
  have : IsEmpty (frontier (upperClosure F : Set (Tail m c))) := by
    rw [frontier_upperClosure_eq_empty hF h0]
    infer_instance
  exact largeInd_of_isEmpty h _

/-- `Ind (Tail m c) ≤ m` for `m ≥ 1`. -/
theorem largeInd_le (hm : 1 ≤ m) : LargeInductiveDimLe m (Tail m c) := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  refine largeInd_succ_of_upperClosure fun F hF => ?_
  by_cases h : ∃ i, p i ∈ F
  · obtain ⟨i, hi⟩ := h
    exact frontier_largeInd_le hF hi (by have := i.isLt; omega)
  · exact frontier_largeInd_le_of_forall hF (fun i hi => h ⟨i, hi⟩) k

/-- `Ind (Tail m c) = m` for `m ≥ 1`. -/
theorem exactLargeInd (hm : 1 ≤ m) : ExactLargeInd m (Tail m c) := by
  refine ⟨⟨p 0⟩, largeInd_le hm, Or.inr ?_⟩
  refine not_largeInd_of_config (m - 1) (fun i => p ⟨min i m, by omega⟩)
    (fun j => q ⟨min (j - 1) (m - 1), by omega⟩) ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro i _ a ha
    exact eq_of_le_p ha
  · intro i hi j hj h
    have := congrArg Fin.val (p_le_p.1 h.le)
    simp only at this
    omega
  · intro i j h1 h2 h3
    simp only [p_le_q]
    omega
  · intro i j h1 h2 h3 h
    simp only [p_le_q] at h
    omega
  · intro j j' h1 h2 h3
    simp only [q_le_q, Fin.le_def]
    omega

end Tail

end TopologyByExample.OpenProblems.Solutions.AlexPoset

end
end _Consolidated_017

-- Source: DisjointLocalPiBase/Dichotomy.lean
section _Consolidated_018

/-!
# Disjoint local `π`-bases in compact spaces of countable tightness

H. Barriga-Acosta and A. Dow, *Discrete selectivity and disjoint local `π`-bases* (preprint
dated July 22, 2025; read in full), Theorem 3.2: in a compact space, every point either has a
countable disjoint local `π`-base or there is a free `ω₁`-sequence. Corollary 3.3: in a compact
space of countable tightness every point has a countable disjoint local `π`-base. This answers
Question 5.9 of Gruenhage and Tkachuk (Quaestiones Math. 47 (2024); not read).

* `exists_isFreeSeq_of_not_hasDisjointLocalPiBase`: in a compact Hausdorff space, a point with
  no disjoint local `π`-base yields a free `ω₁`-sequence.
* `not_countablyTightSpace_of_isFreeSeq`: a compact space with a free `ω₁`-sequence is not
  countably tight (the standard argument). The same statement, for sequences indexed by a
  different model of `ω₁`, is
  `TopologyByExample.CompactHausdorff.not_countablyTightSpace_of_isFreeSeq`; it is restated here
  for the type `TopologyByExample.OmegaOne` used in the construction.
* `hasDisjointLocalPiBase_of_countablyTightSpace`: Corollary 3.3, without the countability of
  the `π`-base (which is not needed here).

What follows the preprint: the transfinite choice of functions `f α` vanishing at the point,
with the pattern `f ξ = 0` on the later sets and `f ξ = 1` on the earlier ones (items (2), (5)
and Claim 3.2.1 there), and the final verification that the chosen points form a free
sequence. The agents' own changes: the countable elementary submodels of the preprint are
replaced by the sets `zOn f S β`, defined from the chosen functions alone, and Proposition 3.1
of the preprint is replaced by `hasDisjointLocalPiBase_of_piNetwork`. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.DisjointLocalPiBase

variable {X : Type} [TopologicalSpace X]

/-- An `ω₁`-sequence is *free* if at every stage the closures of the initial segment and of the
tail are disjoint. -/
def IsFreeSeq (y : OmegaOne → X) : Prop :=
  ∀ ξ : OmegaOne, Disjoint (closure (y '' Iio ξ)) (closure (y '' Ici ξ))

/-- A compact space with a free `ω₁`-sequence is not countably tight. -/
theorem not_countablyTightSpace_of_isFreeSeq [CompactSpace X] {y : OmegaOne → X}
    (hy : IsFreeSeq y) : ¬ CountablyTightSpace X := by
  intro hct
  have hne : (⋂ ξ : OmegaOne, closure (y '' Ici ξ)).Nonempty := by
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_
      (fun ξ ↦ ⟨y ξ, subset_closure ⟨ξ, mem_Ici.2 le_rfl, rfl⟩⟩)
      (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
    exact Antitone.directed_ge fun a b hab ↦ closure_mono (image_mono (Ici_subset_Ici.2 hab))
  obtain ⟨z, hz⟩ := hne
  have hz0 : z ∈ closure (range y) :=
    closure_mono (image_subset_range y _) (mem_iInter.1 hz (Classical.arbitrary _))
  obtain ⟨C, hCsub, hCc, hzC⟩ := hct.out (range y) z hz0
  have hidx : ∀ c : C, ∃ ξ, y ξ = c.val := fun c ↦ hCsub c.property
  choose idx hidx using hidx
  have : Countable C := hCc.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range idx)
  obtain ⟨ξ, hξ⟩ := exists_gt b
  have hCξ : C ⊆ y '' Iio ξ := fun c hc ↦
    ⟨idx ⟨c, hc⟩, (hb ⟨⟨c, hc⟩, rfl⟩).trans_lt hξ, hidx ⟨c, hc⟩⟩
  exact Set.disjoint_left.1 (hy ξ) (closure_mono hCξ hzC) (mem_iInter.1 hz ξ)

/-- The set where `f ξ = 0` for `ξ ∈ S` with `ξ ≤ β` and `f ξ = 1` for `ξ ∈ S` with
`β < ξ`. -/
def zOn (f : OmegaOne → X → ℝ) (S : Set OmegaOne) (β : OmegaOne) : Set X :=
  {y | ∀ ξ ∈ S, (ξ ≤ β → f ξ y = 0) ∧ (β < ξ → f ξ y = 1)}

omit [TopologicalSpace X] in
/-- `zOn f S β` shrinks as `S` grows. -/
theorem zOn_anti {f : OmegaOne → X → ℝ} {S T : Set OmegaOne} (h : S ⊆ T) (β : OmegaOne) :
    zOn f T β ⊆ zOn f S β := fun _ hy ξ hξ ↦ hy ξ (h hξ)

omit [TopologicalSpace X] in
/-- `zOn f S β` depends only on the functions at the stages in `S`. -/
theorem zOn_congr {f g : OmegaOne → X → ℝ} {S : Set OmegaOne} (hfg : ∀ ξ ∈ S, f ξ = g ξ)
    (β : OmegaOne) : zOn f S β = zOn g S β := by
  ext y
  refine forall₂_congr fun ξ hξ ↦ ?_
  rw [hfg ξ hξ]

/-- `zOn f S β` is closed when the functions at the stages in `S` are continuous. -/
theorem isClosed_zOn {f : OmegaOne → X → ℝ} {S : Set OmegaOne}
    (hf : ∀ ξ ∈ S, Continuous (f ξ)) (β : OmegaOne) : IsClosed (zOn f S β) := by
  have heq : zOn f S β =
      ⋂ ξ ∈ S, (if ξ ≤ β then f ξ ⁻¹' {0} else f ξ ⁻¹' {1}) := by
    ext y
    simp only [zOn, mem_iInter]
    refine forall₂_congr fun ξ _ ↦ ?_
    by_cases h : ξ ≤ β
    · simp only [h, forall_const, not_lt.2 h, IsEmpty.forall_iff, and_true, ↓reduceIte,
        mem_preimage, mem_singleton_iff]
    · simp only [h, IsEmpty.forall_iff, not_le.1 h, forall_const, true_and, ↓reduceIte,
        mem_preimage, mem_singleton_iff]
  rw [heq]
  refine isClosed_biInter fun ξ hξ ↦ ?_
  split_ifs
  · exact isClosed_singleton.preimage (hf ξ hξ)
  · exact isClosed_singleton.preimage (hf ξ hξ)

/-- The requirement on the function chosen at stage `α`: it is continuous, vanishes at `x`, and
takes the value `1` somewhere on each set `zOn f (Iio α) β`, `β < α`. -/
def Good (x : X) (f : OmegaOne → X → ℝ) (α : OmegaOne) (h : X → ℝ) : Prop :=
  Continuous h ∧ h x = 0 ∧ ∀ β < α, ∃ y ∈ zOn f (Iio α) β, h y = 1

/-- `Good` at stage `α` depends only on the functions at the earlier stages. -/
theorem good_congr {x : X} {f g : OmegaOne → X → ℝ} {α : OmegaOne} {h : X → ℝ}
    (hfg : ∀ ξ < α, f ξ = g ξ) : Good x f α h ↔ Good x g α h := by
  simp only [Good, zOn_congr (S := Iio α) hfg]

/-- If the functions at the stages of a lower set `S` satisfy `Good`, every `zOn f S β` with
`β ∈ S` is nonempty, by compactness. -/
theorem nonempty_zOn [CompactSpace X] {x : X} {f : OmegaOne → X → ℝ} {S : Set OmegaOne}
    (hS : ∀ ξ ∈ S, Iic ξ ⊆ S) (hgood : ∀ ξ ∈ S, Good x f ξ (f ξ)) {β : OmegaOne}
    (hβ : β ∈ S) : (zOn f S β).Nonempty := by
  have heq : zOn f S β = ⋂ ξ : S, zOn f (Iic ξ) β := by
    ext y
    simp only [zOn, mem_iInter, mem_Iic]
    exact ⟨fun hy ξ ξ' hξ' ↦ hy ξ' (hS ξ ξ.property hξ'), fun hy ξ hξ ↦ hy ⟨ξ, hξ⟩ ξ le_rfl⟩
  have hcl : ∀ ξ : S, IsClosed (zOn f (Iic ξ) β) := fun ξ ↦
    isClosed_zOn (fun ξ' h ↦ (hgood ξ' (hS _ ξ.property h)).1) β
  have : Nonempty S := ⟨⟨β, hβ⟩⟩
  rw [heq]
  refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_ ?_
    (fun ξ ↦ (hcl ξ).isCompact) hcl
  · exact Antitone.directed_ge fun a b hab ↦ zOn_anti (Iic_subset_Iic.2 hab) β
  · intro ξ
    rcases le_or_gt (ξ : OmegaOne) β with h | h
    · refine ⟨x, fun ξ' hξ' ↦ ⟨fun _ ↦ (hgood ξ' (hS _ ξ.property hξ')).2.1, fun h' ↦ ?_⟩⟩
      exact absurd (h'.trans_le ((mem_Iic.1 hξ').trans h)) (lt_irrefl _)
    · obtain ⟨y, hy, hy1⟩ := (hgood ξ ξ.property).2.2 β h
      refine ⟨y, fun ξ' hξ' ↦ ?_⟩
      rcases (mem_Iic.1 hξ').lt_or_eq with h' | h'
      · exact hy ξ' h'
      · rw [h']
        exact ⟨fun h'' ↦ absurd h'' (not_le.2 h), fun _ ↦ hy1⟩

omit [TopologicalSpace X] in
/-- On the countable initial segment `Iio α`, the sets `zSet` of `Basic` are the sets
`zOn f (Iio α) β`. -/
theorem zSet_eq_zOn (f : OmegaOne → X → ℝ) {α : OmegaOne} (β : Iio α) :
    zSet (fun ξ : Iio α ↦ f ξ) β = zOn f (Iio α) β := by
  ext y
  simp only [zSet, zOn, mem_ofPred_eq, Subtype.forall]
  rfl

/-- The heart of the construction: if `x` has no disjoint local `π`-base and the earlier
stages satisfy `Good`, a function satisfying `Good` at stage `α` exists. -/
theorem exists_good [CompactSpace X] [T2Space X] {x : X} (hND : ¬ HasDisjointLocalPiBase x)
    {f : OmegaOne → X → ℝ} {α : OmegaOne} (ih : ∀ ξ < α, Good x f ξ (f ξ)) :
    ∃ h, Good x f α h := by
  have hne : ∀ β < α, (zOn f (Iio α) β).Nonempty := fun β hβ ↦
    nonempty_zOn (fun ξ hξ _ h ↦ lt_of_le_of_lt (mem_Iic.1 h) hξ) ih hβ
  have hnet : ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ β < α, ¬ zOn f (Iio α) β ⊆ W := by
    by_contra hcon
    push Not at hcon
    apply hND
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    refine hasDisjointLocalPiBase_of_piNetwork (I := Iio α) (fun ξ ↦ f ξ)
      (fun ξ ↦ (ih ξ ξ.property).1) (fun β ↦ ?_) (fun W hW hxW ↦ ?_)
    · rw [zSet_eq_zOn]
      exact hne β β.property
    · obtain ⟨β, hβ, hsub⟩ := hcon W hW hxW
      exact ⟨⟨β, hβ⟩, (zSet_eq_zOn f ⟨β, hβ⟩) ▸ hsub⟩
  obtain ⟨W, hW, hxW, hW'⟩ := hnet
  obtain ⟨h, hh0, hh1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    hW.isClosed_compl (disjoint_singleton_left.2 (not_not.2 hxW))
  refine ⟨h, h.continuous, by simpa only [Pi.zero_apply] using hh0 (mem_singleton x), fun β hβ ↦ ?_⟩
  obtain ⟨y, hyZ, hyW⟩ := not_subset.1 (hW' β hβ)
  exact ⟨y, hyZ, by simpa only [Pi.one_apply] using hh1 hyW⟩

/-- Extend a family given on `Iio α` by zero. -/
noncomputable def extend (α : OmegaOne) (g : ∀ ξ, ξ < α → X → ℝ) : OmegaOne → X → ℝ :=
  fun ξ ↦ if h : ξ < α then g ξ h else 0

open Classical in
/-- One step of the recursion: a function satisfying `Good`, if there is one. -/
noncomputable def step (x : X) (α : OmegaOne) (g : ∀ ξ, ξ < α → X → ℝ) : X → ℝ :=
  if h : ∃ k, Good x (extend α g) α k then h.choose else 0

/-- The functions chosen by transfinite recursion over `ω₁`. -/
noncomputable def seqF (x : X) : OmegaOne → X → ℝ :=
  wellFounded_lt.fix (fun α g ↦ step x α g)

/-- The recursion equation for `seqF`. -/
theorem seqF_eq (x : X) (α : OmegaOne) : seqF x α = step x α (fun ξ _ ↦ seqF x ξ) :=
  wellFounded_lt.fix_eq _ α

/-- Every stage of the recursion satisfies `Good`. -/
theorem good_seqF [CompactSpace X] [T2Space X] {x : X} (hND : ¬ HasDisjointLocalPiBase x)
    (α : OmegaOne) : Good x (seqF x) α (seqF x α) := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
    have hcongr : ∀ k, Good x (extend α fun ξ _ ↦ seqF x ξ) α k ↔ Good x (seqF x) α k :=
      fun k ↦ good_congr fun ξ hξ ↦ by simp only [extend, hξ, ↓reduceDIte]
    obtain ⟨k, hk⟩ := exists_good hND ih
    have hex : ∃ k, Good x (extend α fun ξ _ ↦ seqF x ξ) α k := ⟨k, (hcongr k).2 hk⟩
    rw [seqF_eq, step]
    split
    · exact (hcongr _).1 (Classical.choose_spec ‹_›)
    · exact absurd hex ‹_›

/-- Barriga-Acosta–Dow, Theorem 3.2 (in the form needed here): in a compact Hausdorff space, a
point without a disjoint local `π`-base yields a free `ω₁`-sequence. -/
theorem exists_isFreeSeq_of_not_hasDisjointLocalPiBase [CompactSpace X] [T2Space X] {x : X}
    (hND : ¬ HasDisjointLocalPiBase x) : ∃ y : OmegaOne → X, IsFreeSeq y := by
  have hg := good_seqF hND
  have hne : ∀ β, (zOn (seqF x) univ β).Nonempty := fun β ↦
    nonempty_zOn (fun _ _ ↦ subset_univ _) (fun ξ _ ↦ hg ξ) (mem_univ β)
  choose y hy using hne
  refine ⟨y, fun ξ ↦ ?_⟩
  have hc := (hg ξ).1
  have h1 : y '' Iio ξ ⊆ seqF x ξ ⁻¹' {1} := by
    rintro _ ⟨β, hβ, rfl⟩
    exact (hy β ξ trivial).2 hβ
  have h0 : y '' Ici ξ ⊆ seqF x ξ ⁻¹' {0} := by
    rintro _ ⟨η, hη, rfl⟩
    exact (hy η ξ trivial).1 hη
  refine Disjoint.mono (closure_minimal h1 (isClosed_singleton.preimage hc))
    (closure_minimal h0 (isClosed_singleton.preimage hc)) ?_
  refine Set.disjoint_left.2 fun z hz1 hz0 ↦ ?_
  simp only [mem_preimage, mem_singleton_iff] at hz1 hz0
  rw [hz1] at hz0
  exact one_ne_zero hz0

/-- Barriga-Acosta–Dow, Corollary 3.3 (without countability of the `π`-base): every point of a
compact Hausdorff space of countable tightness has a disjoint local `π`-base. -/
theorem hasDisjointLocalPiBase_of_countablyTightSpace [CompactSpace X] [T2Space X]
    [CountablyTightSpace X] (x : X) : HasDisjointLocalPiBase x := by
  by_contra h
  obtain ⟨y, hy⟩ := exists_isFreeSeq_of_not_hasDisjointLocalPiBase h
  exact not_countablyTightSpace_of_isFreeSeq hy ‹_›

end TopologyByExample.DisjointLocalPiBase

end
end _Consolidated_018

-- Source: CSigma/Restriction.lean
section _Consolidated_019

/-!
# Sub-dcpos with the same Scott-closed sets

Let `D` be a dcpo and `P ⊆ D` a sub-dcpo (closed under directed suprema computed in `D`). Chen and
He (*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191,
preprint, Definition 3.3 and Proposition 3.4) give two sufficient conditions for restriction
`C ↦ C ∩ P` to be an order isomorphism from the Scott-closed sets of `D` to those of `P`:

* *directed lifting*: whenever `p ∈ P` lies below the supremum of a directed set `E ⊆ D`, `p` is
  the supremum of a directed set `B ⊆ P` each member of which lies below a member of `E`;
* *density*: a Scott-closed set of `D` containing every point of `P` below `x` contains `x`
  (Chen–He's condition (SD), which they derive from *bridge density*).

`IsTwoEquable` packages the three conditions, and `isDcpo_and_areScottClosedIso` proves that `P`,
with the induced order, is a dcpo whose Scott-closed-set lattice is isomorphic to that of `D`.
The inverse of restriction is `C ↦ {x | every point of P below x lies in C}`, the set `H_C` of
the proof of Chen–He's Proposition 3.4; we use it directly instead of passing through Scott
closures and their Theorem 3.2. `not_arePosetIso_of_top` records that a poset with a top is not
isomorphic to one without.

The file also contains two general order-theoretic tools used in the counterexamples: an upper
bound for finitely many members of a directed set, and the fact that if a directed set is covered
by finitely many classes then one class is cofinal (`exists_cofinal_fiber`). The latter replaces
Chen–He's passage to cofinal subsequences of increasing sequences in countable dcpos.

The arXiv version of Chen–He (v1) was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

variable {D : Type} [PartialOrder D]

/-! ### Directed sets -/

/-- Finitely many members of a nonempty directed set have an upper bound in the set. -/
theorem DirectedOn.exists_ub_finset {A : Set D} (hA : DirectedOn (· ≤ ·) A) (hne : A.Nonempty)
    (s : Finset D) (hs : ∀ x ∈ s, x ∈ A) : ∃ u ∈ A, ∀ x ∈ s, x ≤ u := by
  classical
  induction s using Finset.induction_on with
  | empty => obtain ⟨u, hu⟩ := hne; exact ⟨u, hu, by simp⟩
  | insert a s _ ih =>
    obtain ⟨u, huA, hu⟩ := ih fun x hx ↦ hs x (Finset.mem_insert_of_mem hx)
    obtain ⟨v, hvA, hav, huv⟩ := hA a (hs a (Finset.mem_insert_self a s)) u huA
    refine ⟨v, hvA, fun x hx ↦ ?_⟩
    rcases Finset.mem_insert.1 hx with rfl | hx
    · exact hav
    · exact (hu x hx).trans huv

/-- If a nonempty directed set is covered by finitely many classes (the fibres of `f` over a
finite set `S`), then some class is cofinal in it. -/
theorem exists_cofinal_fiber {β : Type*} {A : Set D} (hA : DirectedOn (· ≤ ·) A)
    (hne : A.Nonempty) (f : D → β) (S : Finset β) (hf : ∀ a ∈ A, f a ∈ S) :
    ∃ c, ∀ a ∈ A, ∃ b ∈ A, f b = c ∧ a ≤ b := by
  classical
  by_contra hcon
  push Not at hcon
  choose g hgA hg using hcon
  obtain ⟨u, huA, hu⟩ := DirectedOn.exists_ub_finset hA hne (S.image g) (by
    intro x hx
    obtain ⟨c, -, rfl⟩ := Finset.mem_image.1 hx
    exact hgA c)
  exact hg (f u) u huA rfl (hu _ (Finset.mem_image_of_mem g (hf u huA)))

/-- A cofinal subset of a directed set is directed. -/
theorem DirectedOn.of_cofinal {A C : Set D} (hA : DirectedOn (· ≤ ·) A) (hCA : C ⊆ A)
    (hcof : ∀ a ∈ A, ∃ c ∈ C, a ≤ c) : DirectedOn (· ≤ ·) C := by
  intro x hx y hy
  obtain ⟨z, hzA, hxz, hyz⟩ := hA x (hCA hx) y (hCA hy)
  obtain ⟨c, hc, hzc⟩ := hcof z hzA
  exact ⟨c, hc, hxz.trans hzc, hyz.trans hzc⟩

/-- A cofinal subset of a set has the same least upper bounds. -/
theorem isLUB_iff_of_cofinal {A C : Set D} (hCA : C ⊆ A) (hcof : ∀ a ∈ A, ∃ c ∈ C, a ≤ c)
    {x : D} : IsLUB C x ↔ IsLUB A x := by
  have hub : upperBounds C = upperBounds A := by
    ext u
    refine ⟨fun hu a ha ↦ ?_, fun hu c hc ↦ hu (hCA hc)⟩
    obtain ⟨c, hc, hac⟩ := hcof a ha
    exact hac.trans (hu hc)
  unfold IsLUB IsLeast lowerBounds
  rw [hub]

/-- In a set with a greatest element, that element is the least upper bound. -/
theorem isLUB_of_isGreatest {A : Set D} {x : D} (h : IsGreatest A x) : IsLUB A x :=
  h.isLUB

/-! ### Scott-closed sets -/

/-- The empty set is Scott-closed. -/
theorem scottClosed_empty : ScottClosed (∅ : Set D) :=
  ⟨isLowerSet_empty, fun _ hd hne _ _ _ ↦ by
    obtain ⟨x, hx⟩ := hne
    exact absurd (hd hx) (notMem_empty x)⟩

/-- The union of two Scott-closed sets is Scott-closed. -/
theorem ScottClosed.union {A B : Set D} (hA : ScottClosed A) (hB : ScottClosed B) :
    ScottClosed (A ∪ B) := by
  refine ⟨hA.1.union hB.1, fun d hd hne hdir x hx ↦ ?_⟩
  by_cases hdA : ∀ a ∈ d, ∃ b ∈ d, a ≤ b ∧ b ∈ A
  · -- the part of `d` in `A` is cofinal
    let C := d ∩ A
    have hCd : C ⊆ d := inter_subset_left
    have hcof : ∀ a ∈ d, ∃ c ∈ C, a ≤ c := fun a ha ↦ by
      obtain ⟨b, hb, hab, hbA⟩ := hdA a ha
      exact ⟨b, ⟨hb, hbA⟩, hab⟩
    obtain ⟨a, ha⟩ := hne
    obtain ⟨c, hc, -⟩ := hcof a ha
    exact Or.inl (hA.2 inter_subset_right ⟨c, hc⟩ (DirectedOn.of_cofinal hdir hCd hcof)
      ((isLUB_iff_of_cofinal hCd hcof).2 hx))
  · push Not at hdA
    obtain ⟨a, ha, haA⟩ := hdA
    let C := d ∩ Ici a
    have hCd : C ⊆ d := inter_subset_left
    have hcof : ∀ b ∈ d, ∃ c ∈ C, b ≤ c := fun b hb ↦ by
      obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
      exact ⟨c, ⟨hc, hac⟩, hbc⟩
    have hCB : C ⊆ B := fun c hc ↦ by
      rcases hd hc.1 with h | h
      · exact absurd h (haA c hc.1 hc.2)
      · exact h
    exact Or.inr (hB.2 hCB ⟨a, ha, le_rfl⟩ (DirectedOn.of_cofinal hdir hCd hcof)
      ((isLUB_iff_of_cofinal hCd hcof).2 hx))

/-! ### Sub-dcpos and restriction -/

/-- The three conditions of Chen–He's Proposition 3.4 for a subset `P` of a poset `D`: `P` is a
sub-dcpo, has directed lifting, and is dense in the sense of condition (SD). -/
structure IsTwoEquable (P : Set D) : Prop where
  /-- `P` is closed under directed suprema computed in `D`. -/
  subDcpo : DirSupClosed P
  /-- Directed lifting. -/
  lifting : ∀ E : Set D, E.Nonempty → DirectedOn (· ≤ ·) E → ∀ x, IsLUB E x → ∀ p ∈ P, p ≤ x →
    ∃ B ⊆ P, B.Nonempty ∧ DirectedOn (· ≤ ·) B ∧ IsLUB B p ∧ ∀ b ∈ B, ∃ e ∈ E, b ≤ e
  /-- Density: a Scott-closed set containing every point of `P` below `x` contains `x`. -/
  dense : ∀ x : D, ∀ G : Set D, ScottClosed G → (∀ p ∈ P, p ≤ x → p ∈ G) → x ∈ G

variable {P : Set D}

/-- A sub-dcpo of a dcpo is a dcpo in the induced order. -/
theorem isDcpo_subtype (hD : IsDcpo D) (hP : DirSupClosed P) : IsDcpo P := by
  intro A hne hdir
  have hne' : (Subtype.val '' A).Nonempty := hne.image _
  have hdir' : DirectedOn (· ≤ ·) (Subtype.val '' A) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
    exact ⟨c, ⟨c, hc, rfl⟩, hac, hbc⟩
  obtain ⟨s, hs1, hs2⟩ := hD _ hne' hdir'
  have hsP : s ∈ P := hP (by rintro _ ⟨a, -, rfl⟩; exact a.property) hne' hdir'
    ⟨by rintro _ ⟨a, ha, rfl⟩; exact hs1 _ ⟨a, ha, rfl⟩,
      fun u hu ↦ hs2 u fun a ha ↦ hu ha⟩
  refine ⟨⟨s, hsP⟩, fun a ha ↦ hs1 a ⟨a, ha, rfl⟩, fun u hu ↦ ?_⟩
  exact hs2 u (by rintro _ ⟨a, ha, rfl⟩; exact hu a ha)

/-- A directed subset of `P` whose supremum in `D` lies in `P` has the same supremum in `P`. -/
theorem isLUB_subtype {B : Set D} (hBP : B ⊆ P) {p : D} (hp : p ∈ P) (hB : IsLUB B p) :
    IsLUB {b : P | b.val ∈ B} ⟨p, hp⟩ :=
  ⟨fun _ hb ↦ hB.1 hb, fun _ hu ↦ hB.2 fun b hb ↦ hu (show (⟨b, hBP hb⟩ : P).val ∈ B from hb)⟩

/-- The inverse of restriction: the points all of whose `P`-predecessors lie in `C`. -/
def hull (P : Set D) (C : Set P) : Set D := {x | ∀ p (hp : p ∈ P), p ≤ x → (⟨p, hp⟩ : P) ∈ C}

/-- Under directed lifting, `hull P C` is Scott-closed whenever `C` is Scott-closed in `P`. -/
theorem scottClosed_hull (h : IsTwoEquable P) {C : Set P} (hC : ScottClosed C) :
    ScottClosed (hull P C) := by
  refine ⟨fun x y hyx hx p hp hpy ↦ hx p hp (hpy.trans hyx), fun E hE hne hdir x hx ↦ ?_⟩
  intro p hp hpx
  obtain ⟨B, hBP, hBne, hBdir, hBp, hBE⟩ := h.lifting E hne hdir x hx p hp hpx
  have hBne' : {b : P | b.val ∈ B}.Nonempty := by
    obtain ⟨b, hb⟩ := hBne; exact ⟨⟨b, hBP hb⟩, hb⟩
  have hBdir' : DirectedOn (· ≤ ·) {b : P | b.val ∈ B} := by
    intro a ha b hb
    obtain ⟨c, hc, hac, hbc⟩ := hBdir a.val ha b.val hb
    exact ⟨⟨c, hBP hc⟩, hc, hac, hbc⟩
  refine hC.2 (fun b hb ↦ ?_) hBne' hBdir' (isLUB_subtype hBP hp hBp)
  obtain ⟨e, heE, hbe⟩ := hBE b.val hb
  exact hE heE b.val b.property hbe

/-- In a dcpo, the supremum in a sub-dcpo `P` of a directed subset of `P` is its supremum in
`D`. -/
theorem isLUB_val_of_isLUB (hD : IsDcpo D) (hP : DirSupClosed P) {A : Set P} (hne : A.Nonempty)
    (hdir : DirectedOn (· ≤ ·) A) {s : P} (hs : IsLUB A s) : IsLUB (Subtype.val '' A) s.val := by
  have hne' : (Subtype.val '' A).Nonempty := hne.image _
  have hdir' : DirectedOn (· ≤ ·) (Subtype.val '' A) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
    exact ⟨c, ⟨c, hc, rfl⟩, hac, hbc⟩
  obtain ⟨u, hu1, hu2⟩ := hD _ hne' hdir'
  have hu : IsLUB (Subtype.val '' A) u := ⟨fun a ha ↦ hu1 a ha, fun v hv ↦ hu2 v fun a ha ↦ hv ha⟩
  have huP : u ∈ P := hP (by rintro _ ⟨a, -, rfl⟩; exact a.property) hne' hdir' hu
  have h1 : s ≤ ⟨u, huP⟩ := hs.2 fun a ha ↦ hu.1 ⟨a, ha, rfl⟩
  have h2 : u ≤ s.val := hu.2 (by rintro _ ⟨a, ha, rfl⟩; exact hs.1 ha)
  have : s.val = u := le_antisymm h1 h2
  rw [this]; exact hu

/-- Restriction of a Scott-closed set of a dcpo `D` to a sub-dcpo `P` is Scott-closed in `P`. -/
theorem scottClosed_restrict (hD : IsDcpo D) (hP : DirSupClosed P) {G : Set D}
    (hG : ScottClosed G) : ScottClosed {p : P | p.val ∈ G} := by
  refine ⟨fun a b hba ha ↦ hG.1 hba ha, fun A hA hne hdir s hs ↦ ?_⟩
  have hdir' : DirectedOn (· ≤ ·) (Subtype.val '' A) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
    exact ⟨c, ⟨c, hc, rfl⟩, hac, hbc⟩
  exact hG.2 (by rintro _ ⟨a, ha, rfl⟩; exact hA ha) (hne.image _) hdir'
    (isLUB_val_of_isLUB hD hP hne hdir hs)

/-- Restriction is inverted by `hull`, on Scott-closed sets of `P`. -/
theorem restrict_hull {C : Set P} (hC : ScottClosed C) : {p : P | p.val ∈ hull P C} = C := by
  ext p
  exact ⟨fun h ↦ h p.val p.property le_rfl, fun h q hq hqp ↦
    hC.1 (show (⟨q, hq⟩ : P) ≤ p from hqp) h⟩

/-- `hull` inverts restriction, on Scott-closed sets of `D`, under density. -/
theorem hull_restrict (h : IsTwoEquable P) {G : Set D} (hG : ScottClosed G) :
    hull P {p : P | p.val ∈ G} = G := by
  ext x
  exact ⟨fun hx ↦ h.dense x G hG fun p hp hpx ↦ hx p hp hpx,
    fun hx p _ hpx ↦ hG.1 hpx hx⟩

/-- **Chen–He, Proposition 3.4.** A subset `P` of a dcpo `D` satisfying `IsTwoEquable` is a dcpo
in the induced order, and the Scott-closed-set lattices of `D` and `P` are isomorphic (by
restriction). -/
theorem isDcpo_and_areScottClosedIso (hD : IsDcpo D) (h : IsTwoEquable P) :
    IsDcpo P ∧ AreScottClosedIso D P := by
  refine ⟨isDcpo_subtype hD h.subDcpo, ?_⟩
  let e : {F : Set D // IsClosed[scottTop D] F} ≃ {F : Set P // IsClosed[scottTop P] F} :=
    { toFun := fun G ↦ ⟨{p : P | p.val ∈ G.val}, isClosed_scottTop_iff.2
        (scottClosed_restrict hD h.subDcpo (isClosed_scottTop_iff.1 G.property))⟩
      invFun := fun C ↦ ⟨hull P C.val, isClosed_scottTop_iff.2
        (scottClosed_hull h (isClosed_scottTop_iff.1 C.property))⟩
      left_inv := fun G ↦ Subtype.ext (hull_restrict h (isClosed_scottTop_iff.1 G.property))
      right_inv := fun C ↦ Subtype.ext (restrict_hull (isClosed_scottTop_iff.1 C.property)) }
  refine ⟨e, fun F₁ F₂ ↦ ⟨fun h12 p hp ↦ h12 hp, fun h12 x hx ↦ ?_⟩⟩
  have hx' : x ∈ hull P (e F₁).val := by
    rw [show hull P (e F₁).val = F₁.val from congrArg Subtype.val (e.left_inv F₁)]; exact hx
  have : hull P (e F₁).val ⊆ hull P (e F₂).val := fun y hy p hp hpy ↦ h12 (hy p hp hpy)
  have h2 := this hx'
  rwa [show hull P (e F₂).val = F₂.val from congrArg Subtype.val (e.left_inv F₂)] at h2

/-- A poset with a greatest element is not order-isomorphic to a poset without one. -/
theorem not_arePosetIso_of_top {Q : Type} [PartialOrder Q] {t : D} (ht : ∀ x, x ≤ t)
    (hQ : ∀ q : Q, ∃ q' : Q, ¬ q' ≤ q) : ¬ ArePosetIso D Q := by
  rintro ⟨e, he⟩
  obtain ⟨q', hq'⟩ := hQ (e t)
  apply hq'
  have := (he (e.symm q') t).1 (ht _)
  rwa [Equiv.apply_symm_apply] at this

end TopologyByExample.OpenProblems.Solutions.CSigma

end
end _Consolidated_019

-- Source: ScottSober/Isolation.lean
section _Consolidated_020

/-!
# A countable family of directed sets detecting Scott openness

A complete lattice `K` is *meet-continuous* if `x ⊓ sSup D` is the supremum of the meets
`x ⊓ d`, `d ∈ D`, for every nonempty directed set `D`. For a countable meet-continuous complete
lattice we prove, following Xu and Ji (*Every countable meet-continuous lattice is Scott sober*,
arXiv:2609.19612, preprint, Section 3), that an upper set is Scott open as soon as it passes
the tests `testSet t d = { x ⊔ d | t ⊓ d ≤ x < t }` for the pairs `(t, d)` for which the punctured
interval `[t ⊓ d, t)` is nonempty, directed and has supremum `t` (their Proposition 3.3; their
condition `t ≰ d` is replaced by the equivalent nonemptiness of `[t ⊓ d, t)`). Since `K × K` is
countable, this is a countable family of directed sets.

The steps are Xu–Ji's Lemma 2.1 (a countable ideal has a cofinal increasing sequence, here
`exists_cofinal_seq`), Lemma 3.1 (isolation of a point of a set by a single meet coordinate,
`exists_isolated`), Lemma 3.2 (a directed punctured interval inside a nonprincipal ideal,
`exists_punctured`) and Proposition 3.3 (`scottOpen_of_tests`). In the proof of Lemma 3.1 the
principal ideal `↓r` is enumerated as `n ↦ e n ⊓ r` for a surjection `e : ℕ → K`.

The arXiv version (v1) of Xu–Ji, an unrefereed preprint, was read directly; the Lean proofs
follow their arguments, with the departures noted above and in the docstrings.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.ScottSober

/-- A complete lattice is *meet-continuous* if binary meets distribute over nonempty directed
suprema. -/
def MeetContinuous (K : Type) [CompleteLattice K] : Prop :=
  ∀ (x : K) (D : Set K), D.Nonempty → DirectedOn (· ≤ ·) D → x ⊓ sSup D ≤ ⨆ d ∈ D, x ⊓ d

variable {K : Type} [CompleteLattice K]

/-- Meet-continuity for increasing sequences. -/
theorem MeetContinuous.inf_iSup (hK : MeetContinuous K) (x : K) {p : ℕ → K} (hp : Monotone p) :
    x ⊓ ⨆ n, p n = ⨆ n, x ⊓ p n := by
  apply le_antisymm
  · rw [← sSup_range]
    refine (hK x _ (range_nonempty p) (directedOn_range.2 hp.directed_le)).trans ?_
    exact iSup₂_le fun d ⟨n, hn⟩ ↦ hn ▸ le_iSup (fun n ↦ x ⊓ p n) n
  · exact iSup_le fun n ↦ inf_le_inf_left _ (le_iSup p n)

/-- A Scott-open set: an upper set inaccessible by suprema of nonempty directed sets. -/
def ScottOpen (U : Set K) : Prop :=
  IsUpperSet U ∧ ∀ D : Set K, D.Nonempty → DirectedOn (· ≤ ·) D → sSup D ∈ U → (D ∩ U).Nonempty

/-- An ideal: a nonempty directed lower set. -/
def IsIdl (J : Set K) : Prop := J.Nonempty ∧ IsLowerSet J ∧ DirectedOn (· ≤ ·) J

/-- An ideal is closed under binary joins. -/
theorem IsIdl.sup_mem {J : Set K} (hJ : IsIdl J) {a b : K} (ha : a ∈ J) (hb : b ∈ J) :
    a ⊔ b ∈ J := by
  obtain ⟨c, hc, hac, hbc⟩ := hJ.2.2 a ha b hb
  exact hJ.2.1 (sup_le hac hbc) hc

/-- **Xu–Ji, Lemma 2.1.** A countable ideal has a cofinal increasing sequence. -/
theorem exists_cofinal_seq [Countable K] {J : Set K} (hJ : IsIdl J) :
    ∃ p : ℕ → K, Monotone p ∧ (∀ n, p n ∈ J) ∧ ∀ j ∈ J, ∃ n, j ≤ p n := by
  obtain ⟨e, he⟩ := (Set.to_countable J).exists_eq_range hJ.1
  have hmem : ∀ n, e n ∈ J := fun n ↦ he ▸ mem_range_self n
  refine ⟨partialSups e, (partialSups e).monotone, fun n ↦ ?_, fun j hj ↦ ?_⟩
  · induction n with
    | zero => rw [partialSups_zero]; exact hmem 0
    | succ n ih =>
      rw [← Order.succ_eq_add_one, partialSups_succ]
      exact hJ.sup_mem ih (hmem _)
  · obtain ⟨n, rfl⟩ := he ▸ hj
    exact ⟨n, le_partialSups e n⟩

/-- **Xu–Ji, Lemma 3.1.** In a countable meet-continuous complete lattice, let `p` be an
increasing sequence. Every nonempty set `S` below `⨆ n, p n` has a point `t` that is isolated
in `S` by a single meet coordinate `· ⊓ p m`. -/
theorem exists_isolated [Countable K] (hK : MeetContinuous K) {p : ℕ → K} (hp : Monotone p)
    {S : Set K} (hS : S.Nonempty) (hSr : ∀ y ∈ S, y ≤ ⨆ n, p n) :
    ∃ t ∈ S, ∃ m, ∀ y ∈ S, y ⊓ p m = t ⊓ p m → y = t := by
  by_contra! hne
  set r := ⨆ n, p n with hr
  obtain ⟨e, he⟩ := exists_surjective_nat K
  -- distinct points below `r` differ at all late meet coordinates
  have hshift : ∀ w ≤ r, ∀ m, w = ⨆ n, w ⊓ p (n + (m + 1)) := fun w hw m ↦ by
    rw [← hK.inf_iSup w (fun a b h ↦ hp (Nat.add_le_add_right h _)), hp.iSup_nat_add,
      ← hr, inf_eq_left.2 hw]
  have sep : ∀ y z, y ≤ r → z ≤ r → y ≠ z → ∀ m, ∃ m' > m, y ⊓ p m' ≠ z ⊓ p m' := by
    intro y z hy hz hyz m
    by_contra! h
    apply hyz
    rw [hshift y hy m, hshift z hz m]
    exact iSup_congr fun n ↦ h _ (by omega)
  -- one step of the diagonal construction
  have hstep : ∀ (n : ℕ) (s : ℕ × K), s.2 ∈ S → ∃ s' : ℕ × K, s'.2 ∈ S ∧ s.1 < s'.1 ∧
      s'.2 ⊓ p s.1 = s.2 ⊓ p s.1 ∧ s'.2 ⊓ p s'.1 ≠ e n ⊓ r ⊓ p s'.1 := by
    rintro n ⟨m, w⟩ hw
    obtain ⟨y', hy'S, hy'm, hy'w⟩ := hne w hw m
    obtain ⟨y, hyS, hym, hye⟩ : ∃ y ∈ S, y ⊓ p m = w ⊓ p m ∧ y ≠ e n ⊓ r := by
      by_cases hwe : w = e n ⊓ r
      · exact ⟨y', hy'S, hy'm, hwe ▸ hy'w⟩
      · exact ⟨w, hw, rfl, hwe⟩
    obtain ⟨m', hm', hne'⟩ := sep y (e n ⊓ r) (hSr y hyS) inf_le_right hye m
    exact ⟨(m', y), hyS, hm', hym, hne'⟩
  choose! f hfS hflt hfeq hfne using hstep
  obtain ⟨w₀, hw₀⟩ := hS
  obtain ⟨st, hst0, hst⟩ : ∃ st : ℕ → ℕ × K, st 0 = (0, w₀) ∧ ∀ n, st (n + 1) = f n (st n) :=
    ⟨fun n ↦ Nat.rec (0, w₀) (fun n s ↦ f n s) n, rfl, fun _ ↦ rfl⟩
  have hS' : ∀ n, (st n).2 ∈ S := by
    intro n
    induction n with
    | zero => rw [hst0]; exact hw₀
    | succ n ih => rw [hst]; exact hfS n _ ih
  set m := fun n ↦ (st n).1 with hm
  set b := fun n ↦ (st n).2 ⊓ p (m n) with hb
  have hmono : Monotone m := monotone_nat_of_le_succ fun n ↦ by
    simp only [hm, hst]; exact (hflt n _ (hS' n)).le
  have hpm : ∀ {k n}, k ≤ n → p (m k) ≤ p (m n) := fun h ↦ hp (hmono h)
  -- `b (n + 1)` restricts to `b n`
  have hb1 : ∀ n, b (n + 1) ⊓ p (m n) = b n := fun n ↦ by
    simp only [hb, inf_assoc, inf_eq_right.2 (hpm (Nat.le_succ n))]
    simp only [hm, hst]
    exact hfeq n _ (hS' n)
  have hbmono : Monotone b := monotone_nat_of_le_succ fun n ↦ by
    rw [← hb1 n]; exact inf_le_left
  have hbk : ∀ n k, n ≤ k → b k ⊓ p (m n) = b n := by
    intro n k hnk
    induction k, hnk using Nat.le_induction with
    | base => exact inf_eq_left.2 inf_le_right
    | succ k hnk ih =>
      rw [← inf_eq_right.2 (hpm hnk), ← inf_assoc, hb1 k, ih]
  set bb := ⨆ n, b n
  have hbb : ∀ n, bb ⊓ p (m n) = b n := by
    intro n
    rw [inf_comm, hK.inf_iSup _ hbmono]
    refine le_antisymm (iSup_le fun k ↦ ?_) ?_
    · rcases le_total n k with h | h
      · rw [inf_comm, hbk n k h]
      · exact inf_le_right.trans (hbmono h)
    · exact le_iSup_of_le n (by rw [inf_comm, hbk n n le_rfl])
  have hbbr : bb ≤ r := iSup_le fun n ↦ inf_le_right.trans (le_iSup p _)
  obtain ⟨N, hN⟩ := he bb
  apply hfne N (st N) (hS' N)
  rw [← hst, hN, inf_eq_left.2 hbbr]
  exact (hbb (N + 1)).symm

/-- **Xu–Ji, Lemma 3.2.** A nonprincipal ideal `J` of a countable meet-continuous complete
lattice contains a punctured interval `[s, t)` whose supremum `t` lies outside `J`. -/
theorem exists_punctured [Countable K] (hK : MeetContinuous K) {J : Set K} (hJ : IsIdl J)
    (hr : sSup J ∉ J) :
    ∃ s t, s ∈ J ∧ s ≤ t ∧ t ≤ sSup J ∧ t ∉ J ∧ Ico s t ⊆ J ∧ sSup (Ico s t) = t := by
  obtain ⟨p, hp, hpJ, hcof⟩ := exists_cofinal_seq hJ
  have hrp : sSup J = ⨆ n, p n := le_antisymm
    (sSup_le fun j hj ↦ let ⟨n, hn⟩ := hcof j hj; hn.trans (le_iSup p n))
    (iSup_le fun n ↦ le_sSup (hpJ n))
  obtain ⟨t, ⟨htr, htJ⟩, m, hiso⟩ := exists_isolated hK hp (S := {y | y ≤ sSup J ∧ y ∉ J})
    ⟨_, le_rfl, hr⟩ fun y hy ↦ hrp ▸ hy.1
  have hsJ : t ⊓ p m ∈ J := hJ.2.1 inf_le_right (hpJ m)
  have hIco : Ico (t ⊓ p m) t ⊆ J := by
    rintro x ⟨hsx, hxt⟩
    by_contra hxJ
    have hxm : x ⊓ p m = t ⊓ p m :=
      le_antisymm (inf_le_inf_right _ hxt.le) (le_inf hsx inf_le_right)
    exact hxt.ne (hiso x ⟨hxt.le.trans htr, hxJ⟩ hxm)
  refine ⟨t ⊓ p m, t, hsJ, inf_le_left, htr, htJ, hIco, ?_⟩
  refine le_antisymm (sSup_le fun x hx ↦ hx.2.le) ?_
  calc t = t ⊓ ⨆ n, p n := (inf_eq_left.2 (hrp ▸ htr)).symm
    _ = ⨆ n, t ⊓ p n := hK.inf_iSup t hp
    _ ≤ sSup (Ico (t ⊓ p m) t) := iSup_le fun n ↦ by
        have hmem : t ⊓ p (n + m) ∈ J := hJ.2.1 inf_le_right (hpJ _)
        refine le_sSup_of_le (b := t ⊓ p (n + m)) ⟨inf_le_inf_left _ (hp (by omega)),
          lt_of_le_of_ne inf_le_left fun h ↦ htJ (h ▸ hmem)⟩ ?_
        exact inf_le_inf_left _ (hp (by omega))

/-! ### The tests -/

/-- The punctured interval `[t ⊓ d, t)` is nonempty, directed and has supremum `t`. -/
def IsTest (t d : K) : Prop :=
  (Ico (t ⊓ d) t).Nonempty ∧ DirectedOn (· ≤ ·) (Ico (t ⊓ d) t) ∧ sSup (Ico (t ⊓ d) t) = t

/-- The test set `{ x ⊔ d | t ⊓ d ≤ x < t }`. -/
def testSet (t d : K) : Set K := (· ⊔ d) '' Ico (t ⊓ d) t

/-- A test set is nonempty. -/
theorem IsTest.nonempty {t d : K} (h : IsTest t d) : (testSet t d).Nonempty := h.1.image _

/-- A test set is directed. -/
theorem IsTest.directedOn {t d : K} (h : IsTest t d) : DirectedOn (· ≤ ·) (testSet t d) := by
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, hxz, hyz⟩ := h.2.1 x hx y hy
  exact ⟨z ⊔ d, ⟨z, hz, rfl⟩, sup_le_sup_right hxz d, sup_le_sup_right hyz d⟩

/-- The supremum of the test set of `(t, d)` is `t ⊔ d`. -/
theorem IsTest.sSup_eq {t d : K} (h : IsTest t d) : sSup (testSet t d) = t ⊔ d := by
  refine le_antisymm (sSup_le ?_) (sup_le ?_ ?_)
  · rintro _ ⟨x, hx, rfl⟩
    exact sup_le_sup_right hx.2.le d
  · conv_lhs => rw [← h.2.2]
    exact sSup_le fun x hx ↦ le_sSup_of_le ⟨x, hx, rfl⟩ le_sup_left
  · obtain ⟨x, hx⟩ := h.1
    exact le_sSup_of_le ⟨x, hx, rfl⟩ le_sup_right

/-- The union of a nonempty chain of ideals is an ideal. -/
theorem isIdl_sUnion {c : Set (Set K)} (hc : IsChain (· ⊆ ·) c) (hne : c.Nonempty)
    (h : ∀ I ∈ c, IsIdl I) : IsIdl (⋃₀ c) := by
  obtain ⟨I₀, hI₀⟩ := hne
  refine ⟨(h I₀ hI₀).1.mono (subset_sUnion_of_mem hI₀), ?_, ?_⟩
  · rintro a b hba ⟨I, hI, ha⟩
    exact ⟨I, hI, (h I hI).2.1 hba ha⟩
  · rintro a ⟨I₁, hI₁, ha⟩ b ⟨I₂, hI₂, hb⟩
    rcases hc.total hI₁ hI₂ with h12 | h21
    · obtain ⟨z, hz, hz'⟩ := (h I₂ hI₂).2.2 a (h12 ha) b hb
      exact ⟨z, ⟨I₂, hI₂, hz⟩, hz'⟩
    · obtain ⟨z, hz, hz'⟩ := (h I₁ hI₁).2.2 a ha b (h21 hb)
      exact ⟨z, ⟨I₁, hI₁, hz⟩, hz'⟩

/-- **Xu–Ji, Proposition 3.3.** In a countable meet-continuous complete lattice, an upper set
that passes every test is Scott open. -/
theorem scottOpen_of_tests [Countable K] (hK : MeetContinuous K) {U : Set K} (hU : IsUpperSet U)
    (h : ∀ t d, IsTest t d → t ⊔ d ∈ U → (testSet t d ∩ U).Nonempty) : ScottOpen U := by
  refine ⟨hU, fun D hD hdir hsup ↦ ?_⟩
  by_contra hDU
  rw [not_nonempty_iff_eq_empty, ← disjoint_iff_inter_eq_empty] at hDU
  set r := sSup D
  let 𝒮 : Set (Set K) := {I | IsIdl I ∧ D ⊆ I ∧ I ⊆ Iic r ∧ Disjoint I U}
  have hD𝒮 : {z | ∃ d ∈ D, z ≤ d} ∈ 𝒮 := by
    refine ⟨⟨hD.mono fun d hd ↦ ⟨d, hd, le_rfl⟩, fun a b hba ⟨d, hd, had⟩ ↦ ⟨d, hd, hba.trans had⟩,
      ?_⟩, fun d hd ↦ ⟨d, hd, le_rfl⟩, fun z ⟨d, hd, hzd⟩ ↦ hzd.trans (le_sSup hd), ?_⟩
    · rintro a ⟨d₁, hd₁, h₁⟩ b ⟨d₂, hd₂, h₂⟩
      obtain ⟨d, hd, h₁d, h₂d⟩ := hdir d₁ hd₁ d₂ hd₂
      exact ⟨d, ⟨d, hd, le_rfl⟩, h₁.trans h₁d, h₂.trans h₂d⟩
    · rw [disjoint_left]
      rintro z ⟨d, hd, hzd⟩ hzU
      exact disjoint_left.1 hDU hd (hU hzd hzU)
  obtain ⟨J, -, hJmax⟩ := zorn_subset_nonempty 𝒮 (fun c hc𝒮 hc hne ↦ ⟨⋃₀ c,
    ⟨isIdl_sUnion hc hne fun I hI ↦ (hc𝒮 hI).1,
      let ⟨I, hI⟩ := hne; (hc𝒮 hI).2.1.trans (subset_sUnion_of_mem hI),
      sUnion_subset fun I hI ↦ (hc𝒮 hI).2.2.1,
      disjoint_sUnion_left.2 fun I hI ↦ (hc𝒮 hI).2.2.2⟩,
    fun _ ↦ subset_sUnion_of_mem⟩) _ hD𝒮
  obtain ⟨⟨hJ, hDJ, hJr, hJU⟩, hmax⟩ := hJmax
  have hsJ : sSup J = r := le_antisymm (sSup_le hJr) (sSup_le_sSup hDJ)
  have hrJ : sSup J ∉ J := fun h ↦ disjoint_left.1 hJU h (hsJ ▸ hsup)
  obtain ⟨s, t, hs, hst, htr, htJ, hIco, hsup'⟩ := exists_punctured hK hJ hrJ
  rw [hsJ] at htr
  -- maximality: some `d₀ ∈ J` has `t ⊔ d₀ ∈ U`
  obtain ⟨d₀, hd₀, hd₀U⟩ : ∃ d₀ ∈ J, t ⊔ d₀ ∈ U := by
    by_contra! hno
    let J' : Set K := {z | ∃ j ∈ J, z ≤ j ⊔ t}
    have hJ' : J' ∈ 𝒮 := by
      refine ⟨⟨let ⟨j, hj⟩ := hJ.1; ⟨j, j, hj, le_sup_left⟩,
        fun a b hba ⟨j, hj, haj⟩ ↦ ⟨j, hj, hba.trans haj⟩, ?_⟩,
        fun d hd ↦ ⟨d, hDJ hd, le_sup_left⟩,
        fun z ⟨j, hj, hzj⟩ ↦ hzj.trans (sup_le (hJr hj) htr), ?_⟩
      · rintro a ⟨j₁, hj₁, h₁⟩ b ⟨j₂, hj₂, h₂⟩
        exact ⟨(j₁ ⊔ j₂) ⊔ t, ⟨j₁ ⊔ j₂, hJ.sup_mem hj₁ hj₂, le_rfl⟩,
          h₁.trans (sup_le_sup_right le_sup_left t), h₂.trans (sup_le_sup_right le_sup_right t)⟩
      · rw [disjoint_left]
        rintro z ⟨j, hj, hzj⟩ hzU
        exact hno j hj (sup_comm j t ▸ hU hzj hzU)
    have hJJ' := hmax hJ' fun j hj ↦ ⟨j, hj, le_sup_left⟩
    obtain ⟨j, hj⟩ := hJ.1
    exact htJ (hJJ' ⟨j, hj, le_sup_right⟩)
  set d := s ⊔ d₀
  have hdJ : d ∈ J := hJ.sup_mem hs hd₀
  have hsa : s ≤ t ⊓ d := le_inf hst le_sup_left
  have hIco' : Ico (t ⊓ d) t ⊆ J := fun x hx ↦ hIco ⟨hsa.trans hx.1, hx.2⟩
  have hlt : ∀ x ∈ J, x ≤ t → x < t := fun x hx hxt ↦ lt_of_le_of_ne hxt fun h ↦ htJ (h ▸ hx)
  have htest : IsTest t d := by
    have hamem : t ⊓ d ∈ Ico (t ⊓ d) t := ⟨le_rfl, lt_of_le_of_ne inf_le_left fun h ↦
      htJ (hJ.2.1 (h ▸ inf_le_right) hdJ)⟩
    refine ⟨⟨_, hamem⟩, ?_, ?_⟩
    · intro x hx y hy
      exact ⟨x ⊔ y, ⟨hx.1.trans le_sup_left, hlt _ (hJ.sup_mem (hIco' hx) (hIco' hy))
        (sup_le hx.2.le hy.2.le)⟩, le_sup_left, le_sup_right⟩
    · refine le_antisymm (sSup_le fun x hx ↦ hx.2.le) ?_
      conv_lhs => rw [← hsup']
      refine sSup_le fun x hx ↦ le_sSup_of_le (b := x ⊔ t ⊓ d) ⟨le_sup_right, ?_⟩ le_sup_left
      exact hlt _ (hJ.sup_mem (hIco hx) (hIco' hamem)) (sup_le hx.2.le inf_le_left)
  obtain ⟨_, ⟨x, hx, rfl⟩, hxU⟩ :=
    h t d htest (hU (sup_le_sup_left le_sup_right t) hd₀U)
  exact disjoint_left.1 hJU (hJ.sup_mem (hIco' hx) hdJ) hxU

end TopologyByExample.OpenProblems.Solutions.ScottSober

end
end _Consolidated_020

-- Source: SoberMultiplier.lean
section _Consolidated_021


/-!
# A sober product multiplier which is not core-compact

Take the countably many chains with a common top from TBE-OP-5131. Every
irreducible Scott-closed subset of its product with a poset is a rectangle.
Cut off the part above a fixed point of a chain, keeping all fibres containing
the top intact. This leaves a Scott-closed set because only the top can be a
directed supremum without being attained. Irreducibility then forces all
nonempty fibres to coincide.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SoberMultiplier

open QagtPartQ3 TbeOp0221 TbeOp5131 ManyChainsTop

local instance : PartialOrder ManyChainsTop where
  le := SpecLE
  le_refl := specLE_refl
  le_trans _ _ _ := SpecLE.trans
  le_antisymm _ _ := SpecLE.antisymm

private theorem topology_eq : scottTop ManyChainsTop = instTopologicalSpace := by
  conv_rhs => rw [← generateFrom_setOfPred_isOpen instTopologicalSpace]
  unfold scottTop
  congr 1
  ext U
  rw [Set.mem_ofPred_eq, Set.mem_ofPred_eq, scottTopologySpace.isOpen_iff_isScottOpenSpec,
    IsScottOpenSpec, isSaturated_iff_forall_specLE]
  refine and_congr Iff.rfl ⟨?_, ?_⟩
  · intro h D hn hd x hx
    exact h D hn (fun a ha b hb ↦ hd a ha b hb) x hx.1 hx.2
  · intro h D hn hd x hu hl
    exact h D hn (fun a ha b hb ↦ hd a ha b hb) x ⟨hu, hl⟩

private theorem chains_sober : @IsSoberSpace ManyChainsTop (scottTop ManyChainsTop) := by
  rw [topology_eq]
  intro F hc hi
  obtain ⟨x, hx⟩ := ManyChainsTop.sober.sober hi hc
  refine ⟨x, hx, fun y hy ↦ SpecLE.antisymm ?_ ?_⟩
  · exact (show closure {y} ⊆ closure {x} from (hy.trans hx.symm).subset) (specLE_refl y)
  · exact (show closure {x} ⊆ closure {y} from (hx.trans hy.symm).subset) (specLE_refl x)

private theorem chains_dcpo : IsDcpo ManyChainsTop := by
  intro D hn hd
  have hi : IsIrreducible D := by
    refine ⟨hn, ?_⟩
    rintro U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    exact ⟨z, hz, specLE_iff_forall_isOpen.mp hxz U hu hxu,
      specLE_iff_forall_isOpen.mp hyz V hv hyv⟩
  obtain ⟨x, hx⟩ := ManyChainsTop.sober.sober hi.closure isClosed_closure
  refine ⟨x, fun d hd ↦ ?_, fun y hy ↦ ?_⟩
  · exact hx.symm.subset (subset_closure hd)
  · exact closure_minimal (show D ⊆ closure {y} from fun d h ↦ hy d h)
      isClosed_closure (hx.subset (specLE_refl x))

private theorem chains_not_core :
    ¬ @IsCoreCompactSpace ManyChainsTop (scottTop ManyChainsTop) := by
  rw [topology_eq]
  intro h
  apply not_coreCompactSpace
  constructor
  intro U hu x hx
  obtain ⟨V, hv, hxv, hsub, hcov⟩ := h x U hu hx
  refine ⟨V, hv, hxv, hsub, fun C ho hc ↦ ?_⟩
  obtain ⟨F, hf, hF⟩ := hcov C ho hc
  refine ⟨↑F, fun W hw ↦ hf W hw, F.finite_toSet, fun z hz ↦ ?_⟩
  obtain ⟨W, hw, hzw⟩ := mem_iUnion₂.mp (hF hz)
  exact mem_sUnion.mpr ⟨W, hw, hzw⟩

/-- Every nonempty subset with a supremum below the top attains it. -/
private theorem attained {D : Set ManyChainsTop} (hn : D.Nonempty)
    {x : ManyChainsTop} (hx : IsLUB D x) (hne : x ≠ top) : x ∈ D := by
  rcases pt_or_top x with h | ⟨m, k, rfl⟩
  · exact (hne h).elim
  by_contra h
  have aux (y) (hy : y ∈ D) : y ≤ pt m (k - 1) ∧ 0 < k := by
    have hl := specLE_iff.mp (hx.1 hy)
    rcases pt_or_top y with rfl | ⟨i, j, rfl⟩
    · exact False.elim hl
    obtain ⟨rfl, hj⟩ := hl
    have hjk : j ≠ k := fun e ↦ h (e ▸ hy)
    exact ⟨specLE_iff.mpr ⟨rfl, by omega⟩, by omega⟩
  obtain ⟨y, hy⟩ := hn
  have hk := (aux y hy).2
  have hm : pt m k ≤ pt m (k - 1) := hx.2 (fun z hz ↦ (aux z hz).1)
  have ht := (specLE_iff.mp hm).2
  omega

variable {P Q : Type} [PartialOrder P] [PartialOrder Q]

/-- The preimage of a Scott-closed set under a monotone map preserving suprema. -/
private theorem pull {f : P → Q} (hm : Monotone f)
    (hs : ∀ {D : Set P} {a}, D.Nonempty → IsLUB D a → IsLUB (f '' D) (f a))
    {F : Set Q} (hc : ScottClosed F) : ScottClosed (f ⁻¹' F) := by
  refine ⟨fun _ _ h hx ↦ hc.1 (hm h) hx, ?_⟩
  intro D hd hn hdir a ha
  exact hc.2 (image_subset_iff.mpr hd) (hn.image f)
    (hdir.mono_comp (fun _ _ h ↦ hm h)) (hs hn ha)

private theorem left {F : Set P} (hc : ScottClosed F) :
    ScottClosed {z : P × Q | z.1 ∈ F} :=
  pull (P := P × Q) (f := Prod.fst) (by intro a b h; exact h.1) (fun _ h ↦ (isLUB_prod.mp h).1) hc

private theorem right {F : Set Q} (hc : ScottClosed F) :
    ScottClosed {z : P × Q | z.2 ∈ F} :=
  pull (P := P × Q) (f := Prod.snd) (by intro a b h; exact h.2) (fun _ h ↦ (isLUB_prod.mp h).2) hc

private theorem row {F : Set (P × Q)} (hc : ScottClosed F) (x : P) :
    ScottClosed {y | (x, y) ∈ F} := by
  refine pull (Q := P × Q) (f := fun y ↦ (x, y)) (by intro a b h; exact ⟨le_rfl, h⟩) ?_ hc
  intro D a hn ha
  rw [isLUB_prod, image_image, image_image]
  exact ⟨by simp [hn], by simpa using ha⟩

private theorem col {F : Set (P × Q)} (hc : ScottClosed F) (y : Q) :
    ScottClosed {x | (x, y) ∈ F} := by
  refine pull (Q := P × Q) (f := fun x ↦ (x, y)) (by intro a b h; exact ⟨h, le_rfl⟩) ?_ hc
  intro D a hn ha
  rw [isLUB_prod, image_image, image_image]
  exact ⟨by simpa using ha, by simp [hn]⟩

variable {F : Set (ManyChainsTop × Q)}

/-- Remove points above a threshold in the first coordinate, except in full fibres. -/
private theorem cut (hc : ScottClosed F) (x : ManyChainsTop) :
    ScottClosed {z | z ∈ F ∧ (x ≤ z.1 → (top, z.2) ∈ F)} := by
  refine ⟨fun _ _ h hz ↦ ⟨hc.1 h hz.1, fun hx ↦
    (row hc top).1 h.2 (hz.2 (hx.trans h.1))⟩, ?_⟩
  intro D hd hn hdir a ha
  have hf := hc.2 (fun _ hz ↦ (hd hz).1) hn hdir ha
  refine ⟨hf, fun hx ↦ ?_⟩
  by_cases he : a.1 = top
  · rw [← he]
    exact hf
  obtain ⟨d, hdD, hda⟩ := attained (hn.image Prod.fst) (isLUB_prod.mp ha).1 he
  apply (right (P := ManyChainsTop) (row hc top)).2 _ hn hdir ha
  intro e heD
  obtain ⟨c, hcD, hdc, hec⟩ := hdir d hdD e heD
  exact (row hc top).1 hec.2 ((hd hcD).2 (hx.trans (hda ▸ hdc.1)))

/-- Each pair of points contributes the two other corners of its rectangle. -/
private theorem corner (hc : ScottClosed F) (hi : OrdIrred F)
    {a b : ManyChainsTop × Q} (ha : a ∈ F) (hb : b ∈ F) : (a.1, b.2) ∈ F := by
  let C := {x | (x, b.2) ∈ F}
  let T := {y | (top, y) ∈ F}
  have cover : F ⊆ {z | z.1 ∈ C} ∪ {z | z.2 ∈ T} := by
    intro z hz
    by_cases ht : (top, z.2) ∈ F
    · exact Or.inr ht
    left
    have hcov : F ⊆ {p | p ∈ F ∧ (z.1 ≤ p.1 → (top, p.2) ∈ F)} ∪
        {p | (z.1, p.2) ∈ F} := by
      intro p hp
      by_cases h : z.1 ≤ p.1
      · exact Or.inr (hc.1 ⟨h, le_rfl⟩ hp)
      exact Or.inl ⟨hp, fun h' ↦ (h h').elim⟩
    exact ((hi.2 _ _ (cut hc z.1) (right (row hc z.1)) hcov).resolve_left
      (fun h ↦ ht ((h hz).2 le_rfl))) hb
  rcases hi.2 _ _ (left (col hc b.2)) (right (row hc top)) cover with h | h
  · exact h ha
  · exact (col hc b.2).1 (show a.1 ≤ top from specLE_iff.mpr trivial) (h hb)

private theorem principal (hs : @IsSoberSpace Q (scottTop Q)) {S : Set P} (hi : OrdIrred S)
    (f : P → Q) (hf : ∀ {A}, ScottClosed A → ScottClosed (f ⁻¹' A))
    (hc : ScottClosed (f '' S)) : ∃ y, f '' S = Iic y := by
  have hir : OrdIrred (f '' S) := by
    refine ⟨hi.1.image _, fun A B ha hb h ↦ ?_⟩
    exact (hi.2 _ _ (hf ha) (hf hb) (image_subset_iff.mp h)).imp
      image_subset_iff.mpr image_subset_iff.mpr
  obtain ⟨y, hy, -⟩ := hs _ (isClosed_scottTop_iff.mpr hc) (isIrreducible_scottTop_iff.mpr hir)
  exact ⟨y, hy.symm.trans (closure_singleton_scottTop _)⟩

private theorem multiplier (hs : @IsSoberSpace Q (scottTop Q)) :
    @IsSoberSpace (ManyChainsTop × Q) (scottTop (ManyChainsTop × Q)) := by
  apply isSoberSpace_of_forall
  intro S hc hi
  obtain ⟨a, ha⟩ := hi.1
  have h₁ : Prod.fst '' S = {x | (x, a.2) ∈ S} := by
    ext x
    exact ⟨by rintro ⟨b, hb, rfl⟩; exact corner hc hi hb ha, fun h ↦ ⟨(x, a.2), h, rfl⟩⟩
  have h₂ : Prod.snd '' S = {y | (a.1, y) ∈ S} := by
    ext y
    exact ⟨by rintro ⟨b, hb, rfl⟩; exact corner hc hi ha hb, fun h ↦ ⟨(a.1, y), h, rfl⟩⟩
  obtain ⟨x, hx⟩ := principal chains_sober hi Prod.fst (fun h ↦ left h) (h₁ ▸ col hc a.2)
  obtain ⟨y, hy⟩ := principal hs hi Prod.snd (fun h ↦ right h) (h₂ ▸ row hc a.1)
  refine ⟨(x, y), Subset.antisymm (fun z hz ↦ ⟨hx.subset (mem_image_of_mem _ hz),
    hy.subset (mem_image_of_mem _ hz)⟩) ?_⟩
  intro z hz
  obtain ⟨b, hb, he⟩ := hx.symm.subset (mem_Iic.mpr hz.1)
  obtain ⟨c, hc', he'⟩ := hy.symm.subset (mem_Iic.mpr hz.2)
  exact (Prod.ext he he' : (b.1, c.2) = z) ▸ corner hc hi hb hc'

/-- TBE-OP-0811. The many-chains dcpo preserves sobriety in every Scott product
with a sober dcpo, but fails core-compactness. -/
public theorem op0811 : ¬ ZhaoSoberProductMultiplierImpliesCoreCompactScott :=
  fun h ↦ chains_not_core (h ManyChainsTop chains_dcpo chains_sober (fun _ _ _ hs ↦ multiplier hs))

end TopologyByExample.OpenProblems.Solutions.SoberMultiplier

end _Consolidated_021

-- Source: TbeOp2253/Reconstruct.lean
section _Consolidated_022

/-!
# Reconstructing a dcpo from its lattice of Scott-closed sets

`isCSigmaDetermined_of_gen` is a sufficient condition for a dcpo `D` to be `C_σ`-determined
(every dcpo with an isomorphic lattice of Scott-closed sets is order-isomorphic to `D`):

* every element of `D` is the supremum of a directed set of elements with finite principal
  lower sets, and
* every irreducible Scott-closed set of `D` that is bounded above has a supremum.

This is a variant of the local reconstruction theorem of Chen and He (*Cσ-unique dcpos:
intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint, Theorem 4.3, read
directly), which asks for local domination and for generators whose principal ideals are
`C_σ`-unique. We use instead generators with finite principal ideals, and the second condition
(boundedly irreducible sets have suprema) in place of local domination. The argument is our
own streamlining of theirs, phrased with the order-theoretic notions of
`TbeOp2253.Lattice` on the poset `Cl X` of Scott-closed sets:

* in every poset, principal ideals `↓y` are compact elements of `Cl X` (`isCompactEl_pr`);
* under the second condition, compact elements of `Cl D` are principal ideals
  (`exists_eq_pr_of_isCompactEl`): the family of irreducible closed sets below a principal ideal
  `↓z` with `z ∈ C` is closed under directed suprema, and contains a set above `C`;
* a join-prime closed set with finitely many closed subsets is a principal ideal
  (`exists_eq_pr_of_finite`).

Given an isomorphism `Φ : Cl D ≃o Cl Q`, the inverse image of each `↓y` is a compact element,
hence `↓ g y`; `g` is an order embedding, and the generators show that `g` is onto.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221

variable {X : Type} [PartialOrder X]

/-- The Scott-closed subsets of `X`, ordered by inclusion. -/
abbrev Cl (X : Type) [PartialOrder X] : Type := {F : Set X // IsClosed[scottTop X] F}

/-- The underlying set of an element of `Cl X` is Scott-closed. -/
theorem Cl.scottClosed (F : Cl X) : ScottClosed F.val := isClosed_scottTop_iff.1 F.property

/-- Packaging a Scott-closed set as an element of `Cl X`. -/
def Cl.mk (F : Set X) (hF : ScottClosed F) : Cl X := ⟨F, isClosed_scottTop_iff.2 hF⟩

/-- The union of two Scott-closed sets is Scott-closed. -/
theorem scottClosed_union {A B : Set X} (hA : ScottClosed A) (hB : ScottClosed B) :
    ScottClosed (A ∪ B) :=
  isClosed_scottTop_iff.1 (@IsClosed.union X A B (scottTop X) (isClosed_scottTop_iff.2 hA)
    (isClosed_scottTop_iff.2 hB))

/-- The empty set is Scott-closed. -/
theorem scottClosed_empty' : ScottClosed (∅ : Set X) :=
  isClosed_scottTop_iff.1 (@isClosed_empty X (scottTop X))

/-- The principal ideal of `x` as an element of `Cl X`. -/
def pr (x : X) : Cl X := Cl.mk (Iic x) (scottClosed_Iic x)

/-- `↓x ⊆ F` exactly when `x ∈ F`. -/
theorem pr_le_iff_mem {x : X} {F : Cl X} : pr x ≤ F ↔ x ∈ F.val :=
  ⟨fun h ↦ h (le_refl x), fun h _ hy ↦ F.scottClosed.1 hy h⟩

/-- Principal ideals are ordered as their generators. -/
theorem pr_le_pr {x y : X} : pr x ≤ pr y ↔ x ≤ y :=
  Iic_subset_Iic

/-- `pr` is injective. -/
theorem pr_injective : Injective (pr : X → Cl X) := fun _ _ h ↦
  Iic_inj.1 (congrArg Subtype.val h)

/-- The union is a least upper bound of two Scott-closed sets. -/
theorem isLUB_pair_cl (A B : Cl X) :
    IsLUB ({A, B} : Set (Cl X)) (Cl.mk (A.val ∪ B.val) (scottClosed_union A.scottClosed
      B.scottClosed)) := by
  refine ⟨?_, fun G hG ↦ ?_⟩
  · rintro F (rfl | rfl)
    · exact subset_union_left (s := F.val)
    · exact subset_union_right (t := F.val)
  · exact union_subset (hG (mem_insert A _)) (hG (mem_insert_of_mem A rfl))

/-- Every family of Scott-closed sets has a least upper bound. -/
theorem exists_isLUB_cl (𝓕 : Set (Cl X)) : ∃ S : Cl X, IsLUB 𝓕 S := by
  let S : Cl X := ⟨⋂₀ {G | IsClosed[scottTop X] G ∧ ∀ A ∈ 𝓕, A.val ⊆ G},
    @isClosed_sInter X (scottTop X) _ fun _ hG ↦ hG.1⟩
  refine ⟨S, fun A hA ↦ subset_sInter fun G hG ↦ hG.2 A hA, fun G hG ↦ ?_⟩
  exact sInter_subset_of_mem ⟨G.property, fun A hA ↦ hG hA⟩

/-- **Chen–He, Lemma 2.2.** The principal ideal of the supremum of a nonempty directed set is
the least upper bound of the principal ideals of its elements. -/
theorem isLUB_pr_image {B : Set X} (hne : B.Nonempty) (hdir : DirectedOn (· ≤ ·) B) {s : X}
    (hs : IsLUB B s) : IsLUB (pr '' B) (pr s) := by
  refine ⟨?_, fun G hG ↦ ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact pr_le_pr.2 (hs.1 hb)
  · have hB : B ⊆ G.val := fun b hb ↦ pr_le_iff_mem.1 (hG (mem_image_of_mem pr hb))
    exact pr_le_iff_mem.2 (G.scottClosed.2 hB hne hdir hs)

/-- The image of a directed set under a monotone map is directed. -/
theorem directedOn_image_of_monotone {Y Z : Type*} [Preorder Y] [Preorder Z] {f : Y → Z}
    (hf : Monotone f) {B : Set Y} (hdir : DirectedOn (· ≤ ·) B) :
    DirectedOn (· ≤ ·) (f '' B) := by
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
  exact ⟨f z, mem_image_of_mem f hz, hf hxz, hf hyz⟩

/-- A least upper bound of two Scott-closed sets is their union. -/
theorem eq_union_of_isLUB {A B S : Cl X} (h : IsLUB ({A, B} : Set (Cl X)) S) :
    S.val = A.val ∪ B.val :=
  congrArg Subtype.val (h.unique (isLUB_pair_cl A B))

/-- Principal ideals are join-prime in `Cl X`. -/
theorem isJP_pr (x : X) : IsJP (pr x) := by
  refine ⟨⟨Cl.mk ∅ scottClosed_empty', fun h ↦ h (le_refl x)⟩, fun b c s hs hle ↦ ?_⟩
  have hx : x ∈ s.val := pr_le_iff_mem.1 hle
  rw [eq_union_of_isLUB hs] at hx
  rcases hx with hx | hx
  · exact Or.inl (pr_le_iff_mem.2 hx)
  · exact Or.inr (pr_le_iff_mem.2 hx)

/-- A join-prime element of `Cl X` is an irreducible Scott-closed set. -/
theorem IsJP.ordIrred {C : Cl X} (h : IsJP C) : OrdIrred C.val := by
  refine ⟨?_, fun F₁ F₂ h₁ h₂ hsub ↦ ?_⟩
  · by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    obtain ⟨b, hb⟩ := h.1
    exact hb fun x hx ↦ by rw [hne] at hx; exact absurd hx (notMem_empty x)
  · exact h.2 (Cl.mk F₁ h₁) (Cl.mk F₂ h₂) _ (isLUB_pair_cl _ _) hsub

/-- In every poset, principal ideals are compact elements of `Cl X`. -/
theorem isCompactEl_pr (y : X) : IsCompactEl (pr y) := by
  intro 𝓕 h𝓕 s hs hys
  let Z : Set X := {z | pr z ∈ 𝓕}
  have hZ : ScottClosed Z := by
    refine ⟨fun a b hba ha ↦ h𝓕.lower _ ha _ (isJP_pr b) (pr_le_pr.2 hba), ?_⟩
    intro d hd hne hdir a ha
    refine h𝓕.dir (pr '' d) (image_subset_iff.2 hd) (hne.image pr) ?_ (pr a)
      (isLUB_pr_image hne hdir ha)
    exact directedOn_image_of_monotone (fun _ _ h ↦ pr_le_pr.2 h) hdir
  have hsZ : s ≤ Cl.mk Z hZ := hs.2 fun A hA z hz ↦
    h𝓕.lower A hA (pr z) (isJP_pr z) (pr_le_iff_mem.2 hz)
  exact hsZ (pr_le_iff_mem.1 hys)

/-- **Compact closed sets are principal** when boundedly irreducible Scott-closed sets have
suprema (our form of Chen–He, Proposition 4.1(iii)–(iv) and Step 3 of Theorem 4.3). -/
theorem exists_eq_pr_of_isCompactEl (hD : IsDcpo X)
    (hsc : ∀ A : Set X, ScottClosed A → OrdIrred A → ∀ z, A ⊆ Iic z → ∃ a, IsLUB A a)
    {C : Cl X} (hC : IsCompactEl C) : ∃ z, C = pr z := by
  let 𝓐 : Set (Cl X) := {A | IsJP A ∧ ∃ z ∈ C.val, A ≤ pr z}
  have h𝓐 : IsSClosedFam 𝓐 := by
    refine ⟨fun a ha ↦ ha.1, fun a ha b hb hba ↦ ?_, fun 𝒟 h𝒟 hne hdir S hS ↦ ?_⟩
    · obtain ⟨z, hz, haz⟩ := ha.2
      exact ⟨hb, z, hz, hba.trans haz⟩
    refine ⟨isJP_of_directed hne hdir (fun d hd ↦ (h𝒟 hd).1) hS, ?_⟩
    have hsup : ∀ A ∈ 𝒟, ∃ a ∈ C.val, IsLUB A.val a := by
      intro A hA
      obtain ⟨z, hz, hAz⟩ := (h𝒟 hA).2
      obtain ⟨a, ha⟩ := hsc A.val A.scottClosed (h𝒟 hA).1.ordIrred z hAz
      exact ⟨a, C.scottClosed.1 (ha.2 fun x hx ↦ hAz hx) hz, ha⟩
    have : Nonempty X := ⟨(hsup _ hne.some_mem).choose⟩
    choose! σ hσC hσ using hsup
    have hmono : ∀ A ∈ 𝒟, ∀ A' ∈ 𝒟, A ≤ A' → σ A ≤ σ A' := fun A hA A' hA' hle ↦
      (hσ A hA).2 fun x hx ↦ (hσ A' hA').1 (hle hx)
    have hEdir : DirectedOn (· ≤ ·) (σ '' 𝒟) := by
      rintro _ ⟨A, hA, rfl⟩ _ ⟨A', hA', rfl⟩
      obtain ⟨B, hB, h1, h2⟩ := hdir A hA A' hA'
      exact ⟨σ B, mem_image_of_mem σ hB, hmono A hA B hB h1, hmono A' hA' B hB h2⟩
    obtain ⟨a, ha1, ha2⟩ := hD (σ '' 𝒟) (hne.image σ) fun x hx y hy ↦ hEdir x hx y hy
    have haC : a ∈ C.val := C.scottClosed.2 (image_subset_iff.2 fun A hA ↦ hσC A hA)
      (hne.image σ) hEdir ⟨ha1, fun u hu ↦ ha2 u hu⟩
    refine ⟨a, haC, hS.2 fun A hA x hx ↦ ?_⟩
    exact ((hσ A hA).1 hx).trans (ha1 _ (mem_image_of_mem σ hA))
  obtain ⟨S, hS⟩ := exists_isLUB_cl 𝓐
  have hCS : C ≤ S := fun z hz ↦
    pr_le_iff_mem.1 (hS.1 (⟨isJP_pr z, z, hz, le_refl _⟩ : pr z ∈ 𝓐))
  obtain ⟨-, z, hz, hCz⟩ := hC 𝓐 h𝓐 S hS hCS
  exact ⟨z, le_antisymm hCz (pr_le_iff_mem.2 hz)⟩

/-- A finite nonempty directed set contains its least upper bound. -/
theorem mem_of_finite_directed {d : Set X} (hfin : d.Finite) (hne : d.Nonempty)
    (hdir : DirectedOn (· ≤ ·) d) {a : X} (ha : IsLUB d a) : a ∈ d := by
  obtain ⟨g, hg⟩ := hfin.exists_maximal hne
  have hgr : IsGreatest d g := ⟨hg.1, fun x hx ↦ by
    obtain ⟨c, hc, hgc, hxc⟩ := hdir g hg.1 x hx
    exact hxc.trans (hg.2 hc hgc)⟩
  rw [ha.unique hgr.isLUB]; exact hg.1

/-- A join-prime Scott-closed set with finitely many Scott-closed subsets is a principal
ideal. -/
theorem exists_eq_pr_of_finite {C : Cl X} (hC : IsJP C) (hfin : (Iic C).Finite) :
    ∃ q, C = pr q := by
  have hCfin : C.val.Finite := by
    refine Set.Finite.of_finite_image (f := pr) (hfin.subset ?_) pr_injective.injOn
    rintro _ ⟨x, hx, rfl⟩
    exact pr_le_iff_mem.2 hx
  have hne : C.val.Nonempty := hC.ordIrred.1
  obtain ⟨q, hq⟩ := hCfin.exists_maximal hne
  let T : Set X := C.val \ {q}
  have hT : ScottClosed T := by
    refine ⟨fun a b hba ha ↦ ⟨C.scottClosed.1 hba ha.1, fun hbq ↦ ?_⟩, ?_⟩
    · have hbq' : b = q := hbq
      rw [hbq'] at hba
      exact ha.2 (mem_singleton_iff.2 (le_antisymm (hq.2 ha.1 hba) hba))
    · intro d hd hne' hdir a ha
      exact hd (mem_of_finite_directed ((hCfin.subset sdiff_subset).subset hd) hne' hdir ha)
  have hcov : C ≤ Cl.mk (Iic q ∪ T) (scottClosed_union (scottClosed_Iic q) hT) := by
    intro x hx
    by_cases hxq : x = q
    · exact Or.inl (le_of_eq hxq)
    · exact Or.inr ⟨hx, hxq⟩
  rcases hC.2 (pr q) (Cl.mk T hT) _ (isLUB_pair_cl _ _) hcov with h | h
  · exact ⟨q, le_antisymm h (pr_le_iff_mem.2 hq.1)⟩
  · exact absurd rfl (h hq.1).2

/-- If `↓b` is finite, `pr b` has finitely many elements below it in `Cl X`. -/
theorem finite_Iic_pr {b : X} (h : (Iic b).Finite) : (Iic (pr b)).Finite := by
  refine Set.Finite.of_finite_image (f := Subtype.val) (h.powerset.subset ?_)
    Subtype.val_injective.injOn
  rintro _ ⟨F, hF, rfl⟩
  exact hF

/-- **Reconstruction theorem** (variant of Chen–He, Theorem 4.3). A dcpo in which every element
is a directed supremum of elements with finite principal ideals, and every bounded irreducible
Scott-closed set has a supremum, is `C_σ`-determined. -/
theorem isCSigmaDetermined_of_gen {D : Type} [PartialOrder D] (hD : IsDcpo D)
    (hgen : ∀ x : D, ∃ B : Set D, B.Nonempty ∧ DirectedOn (· ≤ ·) B ∧ IsLUB B x ∧
      ∀ b ∈ B, (Iic b).Finite)
    (hsc : ∀ A : Set D, ScottClosed A → OrdIrred A → ∀ z, A ⊆ Iic z → ∃ a, IsLUB A a) :
    IsCSigmaDetermined D := by
  refine ⟨hD, fun Q _ hQ ⟨e, he⟩ ↦ ?_⟩
  let Φ : Cl D ≃o Cl Q := ⟨e, fun {a b} ↦ (he a b).symm⟩
  have hg : ∀ y : Q, ∃ x : D, Φ.symm (pr y) = pr x := fun y ↦
    exists_eq_pr_of_isCompactEl hD hsc ((isCompactEl_pr y).map Φ.symm)
  choose g hg using hg
  have hemb : ∀ y y' : Q, g y ≤ g y' ↔ y ≤ y' := by
    intro y y'
    rw [← pr_le_pr, ← hg, ← hg, Φ.symm.le_iff_le, pr_le_pr]
  have hsurj : Surjective g := by
    intro x
    obtain ⟨B, hne, hdir, hB, hfin⟩ := hgen x
    have hb : ∀ b ∈ B, ∃ q : Q, Φ (pr b) = pr q := fun b hb ↦
      exists_eq_pr_of_finite ((isJP_pr b).map Φ) (finite_Iic_map Φ (finite_Iic_pr (hfin b hb)))
    let B' : Set Q := {q | ∃ b ∈ B, Φ (pr b) = pr q}
    have himg : Φ '' (pr '' B) = pr '' B' := by
      ext F
      constructor
      · rintro ⟨_, ⟨b, hb', rfl⟩, rfl⟩
        obtain ⟨q, hq⟩ := hb b hb'
        exact ⟨q, ⟨b, hb', hq⟩, hq.symm⟩
      · rintro ⟨q, ⟨b, hb', hq⟩, rfl⟩
        exact ⟨pr b, mem_image_of_mem pr hb', hq⟩
    have hne' : B'.Nonempty := by
      obtain ⟨b, hb'⟩ := hne
      obtain ⟨q, hq⟩ := hb b hb'
      exact ⟨q, b, hb', hq⟩
    have hdir' : DirectedOn (· ≤ ·) B' := by
      rintro q ⟨b, hb₁, hq⟩ q' ⟨b', hb₁', hq'⟩
      obtain ⟨c, hc, hbc, hbc'⟩ := hdir b hb₁ b' hb₁'
      obtain ⟨r, hr⟩ := hb c hc
      refine ⟨r, ⟨c, hc, hr⟩, ?_, ?_⟩
      · change q ≤ r
        rw [← pr_le_pr, ← hq, ← hr, Φ.le_iff_le, pr_le_pr]; exact hbc
      · change q' ≤ r
        rw [← pr_le_pr, ← hq', ← hr, Φ.le_iff_le, pr_le_pr]; exact hbc'
    obtain ⟨w, hw1, hw2⟩ := hQ B' hne' fun x hx y hy ↦ hdir' x hx y hy
    have h1 : IsLUB (pr '' B') (pr w) := isLUB_pr_image hne' hdir' ⟨hw1, fun u hu ↦ hw2 u hu⟩
    have h2 : IsLUB (pr '' B') (Φ (pr x)) := by
      rw [← himg, Φ.isLUB_image']; exact isLUB_pr_image hne hdir hB
    have h3 : Φ (pr x) = pr w := h2.unique h1
    refine ⟨w, pr_injective ?_⟩
    rw [← hg w, ← h3, Φ.symm_apply_apply]
  have hinj : Injective g := fun y y' h ↦
    le_antisymm ((hemb y y').1 h.le) ((hemb y' y).1 h.ge)
  let φ : Q ≃ D := Equiv.ofBijective g ⟨hinj, hsurj⟩
  refine ⟨φ.symm, fun x x' ↦ ?_⟩
  rw [← hemb, show g (φ.symm x) = x from φ.apply_symm_apply x,
    show g (φ.symm x') = x' from φ.apply_symm_apply x']

end TopologyByExample.OpenProblems.Solutions.TbeOp2253

end
end _Consolidated_022

-- Source: TbeOp0831.lean
section _Consolidated_023

/-!
# Countable pseudocharacter need not reflect from discrete closures in Cₚ(X)

For Problem 63 of V. V. Tkachuk, *Cₚ-theory in 2022*, Questions Answers Gen.
Topology 41 (2023), we take the distinct rows of a binary matrix as a subspace
of the product cube on ω₂. Each discrete family of continuous functions has
size at most ℵ₁. Its closure admits a continuous injection into the countable power
of the real line, while the full function space has uncountable pseudocharacter.

The matrix construction follows an informal argument developed for this problem.
The formal proof replaces the strong matrix coloring in that argument by a
rectangular coloring and finite tests. The reference for the walk argument is
given in the coloring module.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.TierA.Op0831

/-- A negative answer to TBE-OP-0831 in ZFC. -/
theorem not_discretely_countable_pseudocharacter :
    ¬ QagtPartQ3.TkachukCpDiscretelyCountablePseudocharImpliesCountablePseudochar := by
  obtain ⟨x, hd, hp, hz, hs⟩ := exists_matrix
  exact not_discretely_countable_pseudocharacter_of_matrix x hd hp hz hs

end TopologyByExample.OpenProblems.TierA.Op0831

end
end _Consolidated_023
