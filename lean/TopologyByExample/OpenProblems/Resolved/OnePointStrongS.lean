/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import all TopologyByExample.OpenProblems.Resolved.StrongSBooleanGroup
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# A nonnormal product from the strong S-space

For a separable locally compact Hausdorff space X, normality of the product with its
one-point compactification would separate the diagonal from the copy at infinity.
The sections of an open neighbourhood of the diagonal at countably many dense points
would then cover X by relatively compact sets. Todorčević's strong S-space violates
this conclusion. All finite powers of the product remain hereditarily separable,
so its free Boolean group gives a homogeneous version of the example.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Topology TopologicalSpace OnePoint
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.OnePointStrongS

/-- Sections through a countable dense set would give a countable compact cover. -/
private theorem obstruction {X : Type} [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [SeparableSpace X] (hn : ¬ LindelofSpace X) :
    ¬ NormalSpace (X × OnePoint X) := by
  intro h
  let A := {p : X × OnePoint X | (p.1 : OnePoint X) = p.2}
  let B := {p : X × OnePoint X | p.2 = ∞}
  have ha : IsClosed A := isClosed_eq (continuous_coe.comp continuous_fst) continuous_snd
  have hb : IsClosed B := isClosed_eq continuous_snd continuous_const
  obtain ⟨U, V, hu, hv, hau, hbv, hd⟩ := normal_separation ha hb
    (disjoint_left.mpr fun p hp he ↦ coe_ne_infty p.1 (hp.trans he))
  obtain ⟨D, hc, hdense⟩ := exists_countable_dense X
  have slice (d : D) : ∃ K : Set X, IsCompact K ∧
      ∀ y : X, (d.val, (y : OnePoint X)) ∈ U → y ∈ K := by
    have hh := (hv.preimage (continuous_const.prodMk continuous_id :
      Continuous (fun y : OnePoint X ↦ (d.val, y)))).mem_nhds
        (show ∞ ∈ (fun y : OnePoint X ↦ (d.val, y)) ⁻¹' V from hbv rfl)
    obtain ⟨K, ⟨_, hk⟩, hsub⟩ := hasBasis_nhds_infty.mem_iff.mp hh
    refine ⟨K, hk, fun y hy ↦ ?_⟩
    by_contra hny
    exact disjoint_left.mp hd hy (hsub (Or.inl ⟨y, hny, rfl⟩))
  choose K hk hK using slice
  have : Countable D := hc.to_subtype
  apply hn
  refine ⟨?_⟩
  have covered : ⋃ d, K d = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    have hopen := hu.preimage (continuous_id.prodMk continuous_const :
      Continuous (fun x : X ↦ (x, (y : OnePoint X))))
    obtain ⟨d, hdU, hdD⟩ := dense_iff_inter_open.mp hdense _ hopen ⟨y, hau rfl⟩
    exact mem_iUnion.mpr ⟨⟨d, hdD⟩, hK ⟨d, hdD⟩ y hdU⟩
  exact covered ▸ isLindelof_iUnion (fun i ↦ (hk i).isLindelof)

private abbrev T := TodorcevicStrongSSpace
private abbrev P := T × OnePoint T

/-- In a finite power, prescribe the coordinates at infinity. Each resulting piece
is a continuous image of a finite power of the original space. -/
private theorem powers (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) (n : ℕ) :
    HereditarilySeparableSpace (Fin n → P) := by
  classical
  let e := Fintype.equivFin (Fin n ⊕ Fin n)
  let I := Fin (Fintype.card (Fin n ⊕ Fin n))
  let f (S : Set (Fin n)) (a : I → T) (i : Fin n) : P :=
    (a (e (.inl i)), if i ∈ S then ∞ else (a (e (.inr i)) : OnePoint T))
  have hf (S : Set (Fin n)) : Continuous (f S) := by
    apply continuous_pi
    intro i
    apply Continuous.prodMk (continuous_apply _)
    by_cases hi : i ∈ S
    · simp only [hi, ↓reduceIte]
      exact continuous_const
    · simp only [hi, ↓reduceIte]
      exact continuous_coe.comp (continuous_apply _)
  have cover : ⋃ S, range (f S) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    let w : Fin n ⊕ Fin n → T := Sum.elim (fun i ↦ (x i).1)
      (fun i ↦ (x i).2.getD (x i).1)
    refine mem_iUnion.mpr ⟨{i | (x i).2 = ∞}, w ∘ e.symm, ?_⟩
    funext i
    simp only [f, Function.comp_apply, Equiv.symm_apply_apply, w, Sum.elim_inl, Sum.elim_inr,
      mem_ofPred_eq]
    generalize x i = z
    rcases z with ⟨z, y⟩
    induction y using OnePoint.rec with
    | infty => simp
    | coe y => simp [OnePoint.coe_ne_infty]; rfl
  have hb := TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch ch
  exact hereditarilySeparableSpace_of_iUnion cover (fun S ↦
    StrongSBooleanGroup.image_separable (hf S)
      (TodorcevicStrongSSpace.separableSpace_finite_power_subtype hb _))

/-- Separation and covering properties of the product. -/
private theorem plank (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    T2Space P ∧ ZeroDimensionalSpace P ∧ RealcompactSpace P ∧
      HereditarilySeparableSpace P ∧ ¬ NormalSpace P := by
  have hb := TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch ch
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.zeroDimensionalSpace hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  have := TodorcevicStrongSSpace.separableSpace hb
  have := TodorcevicStrongSSpace.submetrizableSpace hb
  have hr : RealcompactSpace T := by
    refine
      realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum ?_
    exact TodorcevicStrongSSpace.cardinality.le.trans (ch.ge.trans (cantor _).le)
  refine ⟨inferInstance, zeroDimensionalSpace_prod_iff.mpr ⟨inferInstance, inferInstance⟩,
    inferInstance, ?_, obstruction TodorcevicStrongSSpace.not_lindelofSpace⟩
  have he := StrongSBooleanGroup.image_separable (continuous_apply (0 : Fin 1))
    (powers ch 1).out
  have hfull : range (fun f : Fin 1 → P ↦ f 0) = Set.univ :=
    eq_univ_of_forall fun x ↦ ⟨fun _ ↦ x, rfl⟩
  exact hereditarilySeparableSpace_of_iUnion (K := fun _ : Unit ↦ range (fun f : Fin 1 → P ↦ f 0))
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨(), hfull.symm ▸ mem_univ x⟩) (fun _ ↦ he)

/-- The product is realcompact, as required for TBE-OP-7763. -/
public theorem op7763 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) : Curated100Frontier7763 := by
  obtain ⟨_, _, hr, hs, hn⟩ := plank ch
  exact ⟨P, inferInstance, hs, hr, hn⟩

/-- TBE-OP-7982 also follows from the locally compact product. -/
public theorem op7982 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) : Curated100Frontier7982 := by
  obtain ⟨ht, hz, _, hs, hn⟩ := plank ch
  exact ⟨P, inferInstance, inferInstance, hs, hn⟩

/-- Both factors have a clopen basis, giving TBE-OP-8114. -/
public theorem op8114 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) : Curated100Frontier8114 := by
  obtain ⟨_, hz, _, hs, hn⟩ := plank ch
  exact ⟨P, inferInstance, hs, hz, hn⟩

/-- The closed copy of the product obstructs normality of its Boolean group. -/
public theorem op7898 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) : Curated100Frontier7898 := by
  obtain ⟨ht, hz, _, _, hn⟩ := plank ch
  refine ⟨FreeBoolean P, inferInstance, ⟨inferInstance, inferInstance⟩, ?_, ?_⟩
  · apply hereditarilySeparableSpace_of_iUnion FreeBoolean.iUnion_range_word
    exact fun n ↦ StrongSBooleanGroup.image_separable (FreeBoolean.continuous_word n)
      (powers ch n).out
  · intro hg
    exact hn FreeBoolean.isClosedEmbedding_ι.normalSpace

/-- Failure of normality also suffices for TBE-OP-8411. -/
public theorem op8411 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) : Curated100Frontier8411 := by
  obtain ⟨G, t, hg, hs, hn⟩ := op7898 ch
  exact ⟨G, t, hg, hs, fun _ ↦ hn inferInstance⟩

/-- The group built for TBE-OP-7527 is homogeneous by translations. -/
public theorem op9561 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) : Curated100Frontier9561 := by
  obtain ⟨G, g, t, hg, _, hs, hn⟩ := StrongSBooleanGroup.example_group ch
  exact ⟨G, t, hs, ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩, hn⟩

end TopologyByExample.OpenProblems.Resolved.OnePointStrongS
