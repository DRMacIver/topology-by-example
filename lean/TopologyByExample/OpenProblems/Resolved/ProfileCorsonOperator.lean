/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.ContinuousMap.Ideals
import Mathlib.Topology.ContinuousMap.StoneWeierstrass
import Mathlib.Tactic

/-!
# Corson compacta and quotients of continuous function spaces

The closed ideal of multipliers annihilating a bounded functional on `C(K, ℝ)`
determines a compact support with the countable chain condition. In a model where
every such Corson compactum is metrizable, this gives a countability bound for the
images of monomials in a Corson embedding of `K`. For a bounded linear surjection
to `C(L, ℝ)` these images give a Corson embedding of `L`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology TopologicalSpace
open ContinuousMap

namespace TopologyByExample.OpenProblems.Resolved.ProfileCorsonOperator

open CompactaAndHomogeneity

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  (φ : C(K, ℝ) →L[ℝ] ℝ)

private def nullIdeal : Ideal C(K, ℝ) where
  carrier := {f | ∀ g, φ (g * f) = 0}
  add_mem' {f g} hf hg h := by rw [mul_add, map_add, hf, hg, add_zero]
  zero_mem' h := by rw [mul_zero, map_zero]
  smul_mem' c f hf g := by rw [smul_eq_mul, ← mul_assoc]; exact hf _

private def carrier : Set K := (setOfIdeal (nullIdeal φ))ᶜ

omit [CompactSpace K] [T2Space K] in
private theorem carrier_closed : IsClosed (carrier φ) :=
  (setOfIdeal_open _).isClosed_compl

private theorem zero_of_carrier {f : C(K, ℝ)} (h : ∀ x ∈ carrier φ, f x = 0) :
    φ f = 0 := by
  have hc : IsClosed (nullIdeal φ : Set C(K, ℝ)) := by
    change IsClosed {f : C(K, ℝ) | ∀ g, φ (g * f) = 0}
    simp only [ofPred_forall]
    exact isClosed_iInter fun g ↦ isClosed_eq
      (φ.continuous.comp (continuous_const.mul continuous_id)) continuous_const
  have hf : f ∈ idealOfSet ℝ (setOfIdeal (nullIdeal φ)) :=
    mem_idealOfSet.mpr fun x hx ↦ h x hx
  rw [idealOfSet_ofIdeal_isClosed hc] at hf
  change ∀ g, φ (g * f) = 0 at hf
  simpa only [one_mul] using hf 1

private theorem carrier_bound (f : C(K, ℝ)) {r : ℝ} (hr : 0 ≤ r)
    (h : ∀ x ∈ carrier φ, |f x| ≤ r) : |φ f| ≤ ‖φ‖ * r := by
  let g : C(K, ℝ) := ⟨fun x ↦ max (-r) (min r (f x)), by fun_prop⟩
  have he : φ (f - g) = 0 := by
    refine zero_of_carrier φ fun x hx ↦ ?_
    obtain ⟨hl, hu⟩ := abs_le.mp (h x hx)
    exact sub_eq_zero.mpr (by simp only [g, coe_mk, min_eq_right hu, max_eq_right hl])
  rw [map_sub, sub_eq_zero] at he
  rw [he, ← Real.norm_eq_abs]
  refine φ.le_of_opNorm_le_of_le le_rfl ((norm_le g hr).mpr fun x ↦ ?_)
  rw [Real.norm_eq_abs]
  exact abs_le.mpr ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩

private theorem witness (U : Set (carrier φ)) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ f : C(K, ℝ), φ f = 1 ∧ ∀ x : carrier φ, x ∉ U → f x = 0 := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp ho
  have hxv : x.val ∈ V := show x ∈ Subtype.val ⁻¹' V by rw [he]; exact hx
  obtain ⟨g, hg, hxg, -⟩ := exists_continuous_zero_one_of_isClosed
    hv.isClosed_compl isClosed_singleton (disjoint_singleton_right.mpr (not_not.mpr hxv))
  have hgn : g ∉ nullIdeal φ := fun h ↦
    zero_ne_one (((notMem_setOfIdeal.mp x.property) h).symm.trans (hxg (mem_singleton _)))
  change ¬ ∀ f, φ (f * g) = 0 at hgn
  obtain ⟨f, hf⟩ := not_forall.mp hgn
  refine ⟨(φ (f * g))⁻¹ • (f * g), by rw [map_smul, smul_eq_mul, inv_mul_cancel₀ hf], ?_⟩
  intro y hy
  have hy' : y.val ∈ Vᶜ := fun hm ↦ hy (he ▸ (show y ∈ Subtype.val ⁻¹' V from hm))
  simp [hg hy']

private theorem carrier_ccc (S : Set (Set (carrier φ)))
    (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) :
    S.Countable := by
  classical
  choose f hf hg using fun s : S ↦ witness φ s.val (hS _ s.prop).1 (hS _ s.prop).2
  have bound (n : ℕ) (t : Finset S) (ht : ∀ s ∈ t, ‖f s‖ ≤ n) :
      (t.card : ℝ) ≤ ‖φ‖ * n := by
    have h := carrier_bound φ (∑ s ∈ t, f s) (Nat.cast_nonneg n)
    suffices ∀ x ∈ carrier φ, |(∑ s ∈ t, f s) x| ≤ (n : ℝ) by
      simpa [hf] using h this
    intro x hx
    rw [ContinuousMap.sum_apply]
    by_cases he : ∃ s ∈ t, (⟨x, hx⟩ : carrier φ) ∈ s.val
    · obtain ⟨s, hs, hxs⟩ := he
      rw [Finset.sum_eq_single_of_mem s hs]
      · exact (Real.norm_eq_abs _ ▸ (f s).norm_coe_le_norm x).trans (ht s hs)
      exact fun j _ hj ↦ hg j ⟨x, hx⟩ fun h ↦
        disjoint_left.mp (hd j.prop s.prop (mt Subtype.ext hj)) h hxs
    push Not at he
    rw [Finset.sum_eq_zero fun s hs ↦ hg s ⟨x, hx⟩ (he s hs), abs_zero]
    exact Nat.cast_nonneg n
  have hfin (n : ℕ) : {s : S | ‖f s‖ ≤ n}.Finite := by
    by_contra h
    obtain ⟨m, hm⟩ := exists_nat_gt (‖φ‖ * n)
    obtain ⟨t, ht, ht'⟩ := Set.Infinite.exists_subset_card_eq h m
    exact hm.not_ge (ht' ▸ bound n t fun _ hs ↦ ht hs)
  apply countable_coe_iff.mp
  apply countable_univ_iff.mp
  refine (countable_iUnion fun n ↦ (hfin n).countable).mono fun s _ ↦ ?_
  obtain ⟨n, h⟩ := exists_nat_gt ‖f s‖
  exact mem_iUnion.mpr ⟨n, h.le⟩

private theorem countable_images (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1))
    (hK : CorsonCompactSpace K) {I : Type} (F : I → C(K, ℝ))
    (hF : ∀ x, {i | F i x ≠ 0}.Countable) : {i | φ (F i) ≠ 0}.Countable := by
  have : CompactSpace (carrier φ) := isCompact_iff_compactSpace.mp (carrier_closed φ).isCompact
  obtain ⟨-, -, Γ, e, he, he'⟩ := hK.out
  have : CorsonCompactSpace (carrier φ) :=
    ⟨inferInstance, inferInstance, Γ, e ∘ Subtype.val, he.comp IsEmbedding.subtypeVal,
      fun x ↦ he' x.val⟩
  have : MetrizableSpace (carrier φ) :=
    CompactHausdorff.maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii (carrier_ccc φ) hMA
  let := metrizableSpaceMetric (carrier φ)
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (carrier φ)
  refine (hc.biUnion fun x _ ↦ hF x.val).mono fun i hi ↦ ?_
  by_contra hn
  apply hi
  apply zero_of_carrier
  intro x hx
  have h : ∀ z : carrier φ, z ∈ D → (F i) z = 0 := fun z hz ↦
    by_contra fun h ↦ hn (mem_biUnion hz h)
  exact closure_minimal (show D ⊆ {z : carrier φ | F i z = 0} from h)
    (isClosed_eq ((F i).continuous.comp continuous_subtypeVal) continuous_const) (hd ⟨x, hx⟩)

private abbrev Tests {Γ : Type} (u : Γ → C(K, ℝ)) := Submonoid.closure (range u)

omit [CompactSpace K] [T2Space K] in
private theorem countable_tests {Γ : Type} (u : Γ → C(K, ℝ))
    (x : K) (hx : {i | u i x ≠ 0}.Countable) : {f : Tests u | f.val x ≠ 0}.Countable := by
  let S := {i | u i x ≠ 0}
  have : Countable S := hx.to_subtype
  let w : S → C(K, ℝ) := fun i ↦ u i.val
  have hc : (Submonoid.closure (range w) : Set C(K, ℝ)).Countable := by
    rw [← FreeMonoid.mrange_lift, MonoidHom.coe_mrange]
    exact countable_range _
  refine (hc.preimage Subtype.val_injective).mono fun f hf ↦ ?_
  change f.val x ≠ 0 at hf
  change f.val ∈ Submonoid.closure (range w)
  have h (g : C(K, ℝ)) (hg : g ∈ Tests u) : g x ≠ 0 → g ∈ Submonoid.closure (range w) := by
    induction hg using Submonoid.closure_induction with
    | mem g hg =>
      obtain ⟨i, rfl⟩ := hg
      exact fun h ↦ Submonoid.subset_closure ⟨⟨i, h⟩, rfl⟩
    | one => exact fun _ ↦ one_mem _
    | mul g f _ _ ih ig =>
      rw [ContinuousMap.mul_apply, mul_ne_zero_iff]
      exact fun ⟨hg, hf⟩ ↦ mul_mem (ih hg) (ig hf)
  exact h _ f.prop hf

omit [T2Space K] in
private theorem agree {Γ : Type} (u : Γ → C(K, ℝ))
    (hu : ∀ x y : K, x ≠ y → ∃ i, u i x ≠ u i y) (ψ : C(K, ℝ) →L[ℝ] ℝ)
    (h : ∀ f : Tests u, φ f.val = ψ f.val) (g : C(K, ℝ)) : φ g = ψ g := by
  let A := Algebra.adjoin ℝ (range u)
  have hA : A.SeparatesPoints := by
    intro x y hxy
    obtain ⟨i, hi⟩ := hu x y hxy
    exact ⟨u i, ⟨u i, Algebra.subset_adjoin (mem_range_self _), rfl⟩, hi⟩
  have hsub : A.toSubmodule ≤ LinearMap.ker (φ.toLinearMap - ψ.toLinearMap) := by
    unfold A
    rw [Algebra.adjoin_eq_span]
    exact Submodule.span_le.mpr fun f hf ↦ sub_eq_zero.mpr (h ⟨f, hf⟩)
  have hd := continuousMap_mem_subalgebra_closure_of_separatesPoints A hA g
  change g ∈ closure (A : Set C(K, ℝ)) at hd
  exact closure_minimal (show (A : Set C(K, ℝ)) ⊆ {f | φ f = ψ f}
    from fun f hf ↦ sub_eq_zero.mp (hsub hf)) (isClosed_eq φ.continuous ψ.continuous) hd

variable {L : Type} [TopologicalSpace L]

omit [T2Space K] in
private theorem eval_after {T : C(K, ℝ) → C(L, ℝ)} (hT : IsBoundedLinearCK T) (y : L) :
    ∃ u : C(K, ℝ) →L[ℝ] ℝ, ∀ f, u f = T f y := by
  let v : C(K, ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun f ↦ T f y
      map_add' := fun f g ↦ hT.1 f g y
      map_smul' := fun c f ↦ hT.2.1 c f y }
  obtain ⟨M, -, hM⟩ := hT.2.2
  refine ⟨v.mkContinuous M ?_, fun _ ↦ rfl⟩
  intro f
  rw [Real.norm_eq_abs]
  exact hM f _ (norm_nonneg _) (fun x ↦ (Real.norm_eq_abs _).symm ▸ f.norm_coe_le_norm x) y

omit [CompactSpace K] [T2Space K] in
/-- With Martin's axiom at ℵ₁, being Corson passes from `K` to `L` along a bounded
linear surjection from `C(K, ℝ)` to `C(L, ℝ)`. -/
public theorem corson_of_surjection (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1))
    (hK : CorsonCompactSpace K) [CompactSpace L] [T2Space L]
    {T : C(K, ℝ) → C(L, ℝ)} (hT : IsBoundedLinearCK T) (hs : Surjective T) :
    CorsonCompactSpace L := by
  obtain ⟨hC, hH, Γ, e, he, he'⟩ := hK.out
  let u (i : Γ) : C(K, ℝ) := ⟨fun x ↦ e x i, (continuous_apply i).comp he.continuous⟩
  let F (y : L) (t : Tests u) := T t.val y
  have hc : Continuous F := continuous_pi fun t ↦ (T t.val).continuous
  choose v hv using eval_after hT
  refine ⟨inferInstance, inferInstance, Tests u, F, (hc.isClosedEmbedding ?_).isEmbedding, ?_⟩
  · intro y z hyz
    have hu (x w : K) (h : x ≠ w) : ∃ i, u i x ≠ u i w := by
      by_contra! hn
      exact h (he.injective (funext hn))
    have h (g : C(L, ℝ)) : g y = g z := by
      obtain ⟨f, rfl⟩ := hs g
      rw [← hv, ← hv]
      apply agree (v y) u hu (v z)
      intro t
      rw [hv, hv]
      exact congrFun hyz t
    by_contra hn
    obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed
      isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hn)
    exact zero_ne_one ((hg (mem_singleton y)).symm.trans ((h g).trans (hg' (mem_singleton z))))
  intro y
  have h := countable_images (v y) hMA hK (fun t : Tests u ↦ t.val)
    (fun x ↦ countable_tests u x (he' x))
  simpa only [hv, F] using h

/-- Consistency of preservation of Corson compactness under Banach isomorphism of `C(K)`. -/
public theorem op208 (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    KoszmiderCorsonPreservedByCkIsomorphism := by
  rintro K L _ _ hK _ _ ⟨T, S, hT, -, -, hs⟩
  exact corson_of_surjection hMA hK hT (fun g ↦ ⟨S g, hs g⟩)

assert_standard_axioms op208

end TopologyByExample.OpenProblems.Resolved.ProfileCorsonOperator
