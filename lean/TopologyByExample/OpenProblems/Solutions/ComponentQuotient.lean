/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.TbeOp0327
import TopologyByExample.OpenProblems.Solutions.TbeOp1153.Criterion
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Data.ZMod.Basic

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
open QagtPartQ3 TbeOp0327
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
    left_inv := fun f => by funext i j; simp
    right_inv := fun f => by funext i j; simp
    map_mul' := fun _ _ => rfl }
  map_one' := by
    apply MulEquiv.ext
    intro f
    funext i j
    change f i (j * 1) = f i j
    simp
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
  obtain ⟨s, hs, hx⟩ := common_support (countable_range fun n => (x n).right)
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
