/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Instances.AddCircle.Real
import TopologyByExample.Theorems.CompactHausdorffClasses
import Mathlib.Algebra.Category.Grp.Injective
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Algebra.EuclideanDomain.Int
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic

/-!
# Dual groups of discrete torsion-free groups

The dual of an abelian group `A` is the compact group of all homomorphisms from `A` to the circle
`ℝ / ℤ`, with the topology of pointwise convergence. Let `A` be torsion-free. We show:

* the dual is connected;
* the dual is dyadic: `A` embeds in a rational vector space, and therefore the dual is a continuous
  image of a product of copies of the dual of `ℚ`, which is compact and metrizable;
* the dual is locally connected if every finite subset of `A` lies in a finitely generated subgroup
  with torsion-free quotient. This is one half of a theorem of Pontryagin.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.DualGroups

/-- The circle group. -/
abbrev Circ : Type := AddCircle (1 : ℝ)

/-- The dual of a discrete abelian group, as a subgroup of a power of the circle. -/
def dual (A : Type) [AddCommGroup A] : AddSubgroup (A → Circ) where
  carrier := {χ | ∀ a b, χ (a + b) = χ a + χ b}
  zero_mem' _ _ := (add_zero _).symm
  add_mem' {χ ψ} hχ hψ a b := by
    change χ (a + b) + ψ (a + b) = (χ a + ψ a) + (χ b + ψ b)
    rw [hχ, hψ, add_add_add_comm]
  neg_mem' {χ} hχ a b := by
    change -χ (a + b) = -χ a + -χ b
    rw [hχ, neg_add]

variable {A B : Type} [AddCommGroup A] [AddCommGroup B]

/-- The homomorphism given by an element of the dual. -/
def hom (χ : dual A) : A →+ Circ := AddMonoidHom.mk' χ.val χ.property

/-- The element of the dual given by a homomorphism. -/
def ofHom (f : A →+ Circ) : dual A := ⟨f, map_add f⟩

theorem continuous_eval (a : A) : Continuous fun χ : dual A ↦ χ.val a :=
  (continuous_apply a).comp continuous_subtypeVal

instance compactSpace_dual : CompactSpace (dual A) := by
  have : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩
  refine isCompact_iff_compactSpace.mp (IsClosed.isCompact ?_)
  have h : ((dual A : AddSubgroup (A → Circ)) : Set (A → Circ)) =
      ⋂ a, ⋂ b, {χ | χ (a + b) = χ a + χ b} := by
    ext χ
    simp only [mem_iInter]
    rfl
  rw [h]
  exact isClosed_iInter fun a ↦ isClosed_iInter fun b ↦
    isClosed_eq (by fun_prop) (by fun_prop)

/-- Characters extend from subgroups. -/
theorem exists_extension {i : A →+ B} (hi : Function.Injective i) (f : A →+ Circ) :
    ∃ g : B →+ Circ, g.comp i = f :=
  (Module.Baer.of_divisible Circ).extension_property_addMonoidHom i hi f

/-- On a finite set, a character of a torsion-free group comes from a real homomorphism. -/
theorem exists_real [Module.IsTorsionFree ℤ A] (χ : A →+ Circ) {F : Set A} (hF : F.Finite) :
    ∃ f : A →+ ℝ, ∀ a ∈ F, ((f a : ℝ) : Circ) = χ a := by
  let S : Submodule ℤ A := Submodule.span ℤ F
  have : Module.Finite ℤ S := Module.Finite.span_of_finite ℤ hF
  have : Module.Free ℤ S := Module.free_of_finite_type_torsion_free'
  let π : ℝ →ₗ[ℤ] Circ := (QuotientAddGroup.mk' (AddSubgroup.zmultiples (1 : ℝ))).toIntLinearMap
  have hπ : Function.Surjective π := QuotientAddGroup.mk'_surjective _
  obtain ⟨h, hh⟩ := Module.projective_lifting_property π (χ.toIntLinearMap ∘ₗ S.subtype) hπ
  obtain ⟨f, hf⟩ := (Module.Baer.of_divisible ℝ).extension_property S.subtype
    S.injective_subtype h
  refine ⟨f.toAddMonoidHom, fun a ha ↦ ?_⟩
  have h1 : f a = h ⟨a, Submodule.subset_span ha⟩ := LinearMap.congr_fun hf ⟨a, _⟩
  have h2 := LinearMap.congr_fun hh ⟨a, Submodule.subset_span ha⟩
  change ((f a : ℝ) : Circ) = χ a
  rw [h1]
  exact h2

/-- The dual of a torsion-free group is connected. -/
theorem connectedSpace_dual [Module.IsTorsionFree ℤ A] : ConnectedSpace (dual A) := by
  let g (f : A →+ ℝ) (t : ℝ) : dual A :=
    ⟨fun a ↦ ((t * f a : ℝ) : Circ), fun a b ↦ by
      change ((t * f (a + b) : ℝ) : Circ) = ((t * f a : ℝ) : Circ) + ((t * f b : ℝ) : Circ)
      rw [map_add, mul_add]
      exact QuotientAddGroup.mk_add _ _ _⟩
  have hg (f : A →+ ℝ) : Continuous (g f) := Continuous.subtype_mk
    (continuous_pi fun a ↦ (AddCircle.continuous_mk' 1).comp (continuous_id.mul continuous_const)) _
  let S : Set (dual A) := ⋃ f, range (g f)
  have hS : IsPreconnected S := by
    refine isPreconnected_iUnion ⟨0, mem_iInter.mpr fun f ↦ ⟨0, Subtype.ext (funext fun a ↦ ?_)⟩⟩
      fun f ↦ isPreconnected_range (hg f)
    change ((0 * f a : ℝ) : Circ) = 0
    rw [zero_mul]
    rfl
  have hd : closure S = univ := by
    refine eq_univ_of_forall fun χ ↦ mem_closure_iff_nhds.mpr fun U hU ↦ ?_
    rw [nhds_subtype_eq_comap] at hU
    obtain ⟨V, hV, hVU⟩ := hU
    rw [nhds_pi] at hV
    obtain ⟨I, s, hs, hIV⟩ := Filter.mem_pi'.mp hV
    obtain ⟨f, hf⟩ := exists_real (hom χ) I.finite_toSet
    refine ⟨g f 1, hVU (hIV fun a ha ↦ ?_), mem_iUnion.mpr ⟨f, mem_range_self _⟩⟩
    have h1 : (g f 1).val a = χ.val a := by
      change ((1 * f a : ℝ) : Circ) = χ.val a
      rw [one_mul]
      exact hf a ha
    rw [h1]
    exact mem_of_mem_nhds (hs a)
  have : PreconnectedSpace (dual A) := ⟨hd ▸ hS.closure⟩
  exact { toNonempty := ⟨0⟩ }

/-- The dual of a torsion-free group is dyadic. -/
theorem dyadicSpace_dual {V : Type} [AddCommGroup V] [Module ℚ V] {i : A →+ V}
    (hi : Function.Injective i) : DyadicSpace (dual A) := by
  have : TopologicalSpace.MetrizableSpace (dual ℚ) :=
    IsEmbedding.subtypeVal.metrizableSpace
  have hQ : DyadicSpace (dual ℚ) := CompactHausdorff.compact_metrizable_dyadic
  obtain ⟨-, -, h | ⟨ι, g, hg, hgs⟩⟩ := hQ.out
  · exact (h.false 0).elim
  let β := Module.Basis.ofVectorSpace ℚ V
  let J := Module.Basis.ofVectorSpaceIndex ℚ V
  let F (c : J → dual ℚ) : dual A := ⟨fun a ↦ (β.repr (i a)).sum fun b q ↦ (c b).val q,
    fun a a' ↦ by
    change (β.repr (i (a + a'))).sum _ = _
    rw [map_add, map_add]
    exact Finsupp.sum_add_index' (fun b ↦ (hom (c b)).map_zero) fun b ↦ (c b).property⟩
  have hF : Continuous F := Continuous.subtype_mk (continuous_pi fun a ↦
    continuous_finsetSum _ fun b _ ↦ (continuous_eval _).comp (continuous_apply b)) _
  have hFs : Function.Surjective F := by
    intro χ
    obtain ⟨ψ, hψ⟩ := exists_extension hi (hom χ)
    refine ⟨fun b ↦ ⟨fun q ↦ ψ (q • β b), fun q r ↦ by
      change ψ ((q + r) • β b) = _
      rw [add_smul, map_add]⟩, ?_⟩
    refine Subtype.ext (funext fun a ↦ ?_)
    change ((β.repr (i a)).sum fun b q ↦ ψ (q • β b)) = χ.val a
    rw [← map_finsuppSum, ← Finsupp.linearCombination_apply, β.linearCombination_repr]
    exact DFunLike.congr_fun hψ a
  refine ⟨inferInstance, inferInstance, Or.inr ⟨J × ι, fun x ↦ F fun b ↦ g fun j ↦ x (b, j),
    hF.comp (continuous_pi fun b ↦ hg.comp (continuous_pi fun j ↦ continuous_apply (b, j))), ?_⟩⟩
  intro χ
  obtain ⟨c, rfl⟩ := hFs χ
  choose y hy using fun b ↦ hgs (c b)
  exact ⟨fun p ↦ y p.1 p.2, congrArg F (funext hy)⟩

/-- The dual is locally connected if every finite set lies in a finitely generated free subgroup
with torsion-free quotient. -/
theorem locallyConnectedSpace_dual (hA : ∀ F : Set A, F.Finite → ∃ P : Submodule ℤ A,
    F ⊆ P ∧ Module.Finite ℤ P ∧ Module.Free ℤ P ∧ Module.IsTorsionFree ℤ (A ⧸ P)) :
    LocallyConnectedSpace (dual A) := by
  have : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩
  have : LocallyConnectedSpace Circ :=
    (QuotientAddGroup.isQuotientMap_mk (N := AddSubgroup.zmultiples (1 : ℝ))).isCoinducing
      |>.locallyConnectedSpace
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun χ U hU ↦ ?_
  rw [nhds_subtype_eq_comap] at hU
  obtain ⟨V, hV, hVU⟩ := hU
  rw [nhds_pi] at hV
  obtain ⟨F, s, hs, hFV⟩ := Filter.mem_pi'.mp hV
  obtain ⟨P, hFP, _, _, _⟩ := hA F F.finite_toSet
  let b := Module.Free.chooseBasis ℤ P
  let ι := Module.Free.ChooseBasisIndex ℤ P
  have : Fintype ι := Module.Free.ChooseBasisIndex.fintype ℤ P
  -- restriction to the basis
  let r : dual A → ι → Circ := fun ψ j ↦ ψ.val (b j)
  have hr : Continuous r := continuous_pi fun j ↦ continuous_eval _
  have hformula (ψ : dual A) (p : P) : ψ.val p = ∑ j, b.repr p j • r ψ j := by
    have h1 : (p : A) = ∑ j, b.repr p j • (b j : A) := by
      conv_lhs => rw [← b.sum_repr p]
      simp only [Submodule.coe_sum, Submodule.coe_smul]
    change hom ψ p = ∑ j, b.repr p j • hom ψ (b j)
    rw [h1, map_sum]
    simp only [map_zsmul]
  have hrs : Function.Surjective r := by
    intro c
    obtain ⟨g, hg⟩ := exists_extension (i := P.subtype.toAddMonoidHom) P.injective_subtype
      (b.constr ℤ c).toAddMonoidHom
    refine ⟨ofHom g, funext fun j ↦ ?_⟩
    have h1 : g (b j) = b.constr ℤ c (b j) := DFunLike.congr_fun hg (b j)
    exact h1.trans (b.constr_basis ℤ c j)
  have hfib (c : ι → Circ) : IsConnected (r ⁻¹' {c}) := by
    obtain ⟨χ₀, hχ₀⟩ := hrs c
    have := connectedSpace_dual (A := A ⧸ P)
    let T : dual (A ⧸ P) → dual A := fun ψ ↦ ⟨fun a ↦ χ₀.val a + ψ.val (Submodule.Quotient.mk a),
      fun a a' ↦ by
        change χ₀.val (a + a') + hom ψ (Submodule.Quotient.mk (a + a')) = _
        rw [χ₀.property, Submodule.Quotient.mk_add, map_add]
        exact add_add_add_comm _ _ _ _⟩
    have hT : Continuous T := Continuous.subtype_mk
      (continuous_pi fun a ↦ continuous_const.add (continuous_eval _)) _
    convert isConnected_range hT
    ext ψ
    constructor
    · intro hψ
      have h1 (p : P) : ψ.val p = χ₀.val p := by
        rw [hformula, hformula, show r ψ = c from hψ, hχ₀]
      let δ : A →+ Circ := hom ψ - hom χ₀
      have hδ : ∀ p ∈ P.toAddSubgroup, δ p = 0 := fun p hp ↦ by
        change ψ.val p - χ₀.val p = 0
        rw [h1 ⟨p, hp⟩, sub_self]
      refine ⟨ofHom (QuotientAddGroup.lift P.toAddSubgroup δ hδ), Subtype.ext (funext fun a ↦ ?_)⟩
      change χ₀.val a + (ψ.val a - χ₀.val a) = ψ.val a
      exact add_sub_cancel _ _
    · rintro ⟨ψ, rfl⟩
      refine Eq.trans (funext fun j ↦ ?_) hχ₀
      change χ₀.val (b j) + hom ψ (Submodule.Quotient.mk (b j : A)) = χ₀.val (b j)
      rw [(Submodule.Quotient.mk_eq_zero P).mpr (b j).property, map_zero, add_zero]
  have hco : IsCoinducing r :=
    (IsQuotientMap.of_surjective_continuous hrs hr).isCoinducing
  -- a neighbourhood of the restriction which is mapped into `U`
  let W : Set (ι → Circ) := ⋂ a : F, {y | ∑ j, b.repr ⟨a.val, hFP a.property⟩ j • y j ∈ s a.val}
  have hW : W ∈ 𝓝 (r χ) := by
    refine iInter_mem.mpr fun a ↦ ?_
    have hcont : Continuous fun y : ι → Circ ↦
        ∑ j, b.repr ⟨a.val, hFP a.property⟩ j • y j :=
      continuous_finsetSum _ fun j _ ↦ (continuous_zsmul _).comp (continuous_apply j)
    refine hcont.continuousAt.preimage_mem_nhds ?_
    rw [← hformula χ ⟨a.val, hFP a.property⟩]
    exact hs a.val
  obtain ⟨W', hW', hWc, hWW⟩ := exists_mem_nhds_isClosed_subset hW
  let K := closure (connectedComponentIn W' (r χ))
  have hK : K ∈ 𝓝 (r χ) :=
    mem_of_superset (connectedComponentIn_mem_nhds hW') subset_closure
  have hKW : K ⊆ W := (closure_minimal (connectedComponentIn_subset _ _) hWc).trans hWW
  have hKc : IsConnected K :=
    (isConnected_connectedComponentIn_iff.mpr (mem_of_mem_nhds hW')).closure
  refine ⟨r ⁻¹' K, hr.continuousAt.preimage_mem_nhds hK,
    (hco.isConnected_preimage_of_isClosed hfib isClosed_closure hKc).isPreconnected, ?_⟩
  refine fun ψ hψ ↦ hVU (hFV fun a ha ↦ ?_)
  have h1 := mem_iInter.mp (hKW hψ) ⟨a, ha⟩
  have h2 := hformula ψ ⟨a, hFP ha⟩
  change ψ.val a ∈ s a
  rw [h2]
  exact h1

end TopologyByExample.OpenProblems.Resolved.DualGroups
