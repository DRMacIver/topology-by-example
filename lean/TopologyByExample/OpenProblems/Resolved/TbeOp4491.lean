/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import all TopologyByExample.OpenProblems.Resolved.EfdClass
import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import Mathlib.Topology.ShrinkingLemma

/-!
# Ordinary compact ANRs detect finite covering dimension

If an ordinary compact ANR is an absolute extensor for a compact metric space,
it remains an absolute extensor for a disjoint union of copies. Use one copy for
each sequence of disjoint closed pairs. Smirnov weak infinite dimensionality
of the union gives a uniform bound on the size of essential families. This
bounds the multiplicity needed for open refinements. The result for iterated
joins then follows from the closure theorem for finite-dimensionality detectors.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4491

open QagtPartQ1

variable {X L : Type} [TopologicalSpace X] [TopologicalSpace L]

private theorem discreteSum {I : Type} [TopologicalSpace I] [DiscreteTopology I]
    (h : IsAbsExtensor X L) : IsAbsExtensor (I × X) L := by
  intro F hF f hf
  let s (i : I) : X → I × X := fun x ↦ (i, x)
  have hs : ∀ i, Continuous (s i) := fun _ ↦ continuous_const.prodMk continuous_id
  choose g hg hgf using fun i ↦ h (s i ⁻¹' F) (hF.preimage (hs i))
    (fun x ↦ f ⟨s i x, x.property⟩)
    (hf.comp (((hs i).comp continuous_subtypeVal).subtype_mk _))
  exact ⟨fun p ↦ g p.1 p.2, continuous_prod_of_discrete_left.2 hg,
    fun p ↦ hgf p.val.1 ⟨p.val.2, p.property⟩⟩

private theorem widOfAE [MetrizableSpace X] (h : IsAbsExtensor X L) : IsLWid L X := by
  refine ⟨inferInstance, inferInstance, fun F f hf ↦ ?_⟩
  obtain ⟨g, hg, he⟩ := h (F 0) (hf 0).1 (f 0) (hf 0).2
  exact ⟨1, fun _ ↦ 0, Function.injective_of_subsingleton _, fun _ ↦ univ,
    fun _ ↦ ⟨isOpen_univ, subset_univ _⟩, eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨0, mem_univ x⟩,
    fun _ ↦ ⟨univ.domRestrict g,
      hg.continuousOn.domRestrict, fun x hx _ ↦ he ⟨x, hx⟩⟩⟩

private structure Pair (X : Type) [TopologicalSpace X] where
  a : Set X
  b : Set X
  ca : IsClosed a
  cb : IsClosed b
  disj : Disjoint a b

private def Separates (X : Type) [TopologicalSpace X] (k : ℕ) : Prop :=
  ∀ p : Fin k → Pair X, ∃ U V : Fin k → Set X,
    (∀ i, IsOpen (U i) ∧ IsOpen (V i) ∧ Disjoint (U i) (V i) ∧
      (p i).a ⊆ U i ∧ (p i).b ⊆ V i) ∧ ⋃ i, U i ∪ V i = univ

private theorem closedOnSum {I : Type} [TopologicalSpace I] [DiscreteTopology I]
    {A : I → Set X} (h : ∀ i, IsClosed (A i)) :
    IsClosed {p : I × X | p.2 ∈ A p.1} := by
  have e : {p : I × X | p.2 ∈ A p.1}ᶜ = ⋃ i, ({i} : Set I) ×ˢ (A i)ᶜ := by
    ext p
    simp
  rw [← isOpen_compl_iff, e]
  exact isOpen_iUnion fun i ↦ (isOpen_discrete _).prod (h i).isOpen_compl

private theorem uniformBound [MetrizableSpace X] (h : IsAbsExtensor X L)
    (ho : IsOrdinaryANR L) : ∃ k, Separates X k := by
  let I := ℕ → Pair X
  let : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  let A (n : ℕ) := {z : I × X | z.2 ∈ (z.1 n).a}
  let B (n : ℕ) := {z : I × X | z.2 ∈ (z.1 n).b}
  have hw := (ho (I × X)).1 (widOfAE (discreteSum h))
  obtain ⟨k, idx, hi, U, V, hUV, hc⟩ := hw.2.2 A B fun n ↦
    ⟨closedOnSum (A := fun i : I ↦ (i n).a) (fun i ↦ (i n).ca),
      closedOnSum (A := fun i : I ↦ (i n).b) (fun i ↦ (i n).cb),
      disjoint_left.2 fun z ha hb ↦ disjoint_left.1 (z.1 n).disj ha hb⟩
  refine ⟨k, fun p ↦ ?_⟩
  let q : I := Function.extend idx p (fun _ ↦ ⟨∅, ∅, isClosed_empty, isClosed_empty,
    disjoint_empty _⟩)
  have hq : ∀ j, q (idx j) = p j := fun j ↦ hi.extend_apply _ _ _
  let s : X → I × X := fun x ↦ (q, x)
  have hs : Continuous s := continuous_const.prodMk continuous_id
  refine ⟨fun j ↦ s ⁻¹' U j, fun j ↦ s ⁻¹' V j, fun j ↦ ⟨(hUV j).1.preimage hs,
    (hUV j).2.1.preimage hs, (hUV j).2.2.1.preimage s,
    fun x hx ↦ (hUV j).2.2.2.1 ?_, fun x hx ↦ (hUV j).2.2.2.2 ?_⟩,
    eq_univ_of_forall fun x ↦ ?_⟩
  · change x ∈ (q (idx j)).a
    rwa [hq]
  · change x ∈ (q (idx j)).b
    rwa [hq]
  · by_contra hx
    have hm : s x ∈ ⋂ j, (U j ∪ V j)ᶜ := mem_iInter.2 fun j hj ↦ hx (mem_iUnion.2 ⟨j, hj⟩)
    rw [hc] at hm
    exact hm


variable {k m : ℕ} [NormalSpace X]

private theorem eliminate (h : Separates X k) (e : Fin (k + 1) ↪ Fin m)
    (W : Fin m → Set X) (hw : ∀ i, IsOpen (W i)) (hc : ⋃ i, W i = univ) :
    ∃ R : Fin m → Set X, (∀ i, IsOpen (R i)) ∧ (⋃ i, R i = univ) ∧
      (∀ i, R i ⊆ W i) ∧ ∀ x, ¬ ∀ j, x ∈ R (e j) := by
  classical
  obtain ⟨F, hFc, hF, hFW⟩ := exists_iUnion_eq_closed_subset hw (fun _ ↦ toFinite _) hc
  let a (j : Fin k) := e j.succ
  let p : Fin k → Pair X := fun j ↦ ⟨F (a j), (W (a j))ᶜ, hF _, (hw _).isClosed_compl,
    disjoint_left.2 fun _ hx hx' ↦ hx' (hFW _ hx)⟩
  obtain ⟨U, V, huv, hcov⟩ := h p
  obtain ⟨C, hCc, hC, hCU⟩ := exists_iUnion_eq_closed_subset
    (fun j ↦ (huv j).1.union (huv j).2.1) (fun _ ↦ toFinite _) hcov
  let cut (i : Fin m) := if i = e 0 then ⋃ j, C j \ V j else
    ⋃ j, {x : X | a j = i} ∩ (C j \ U j)
  have hcut : ∀ i, IsClosed (cut i) := by
    intro i
    unfold cut
    split
    · exact isClosed_iUnion_of_finite fun j ↦ (hC j).sdiff (huv j).2.1
    · exact isClosed_iUnion_of_finite fun j ↦ isClosed_const.inter ((hC j).sdiff (huv j).1)
  have hne : ∀ j, a j ≠ e 0 := fun j h' ↦ Fin.succ_ne_zero j (e.injective h')
  have hkeep : ∀ j, U j ⊆ W (a j) \ cut (a j) := by
    intro j x hx
    refine ⟨by_contra fun hn ↦ disjoint_left.1 (huv j).2.2.1 hx ((huv j).2.2.2.2 hn), ?_⟩
    unfold cut
    rw [ite_eq_right (hne j)]
    intro hc'
    obtain ⟨l, hl, _, hlu⟩ := mem_iUnion.1 hc'
    have he : l = j := Fin.succ_injective _ (e.injective hl)
    exact hlu (he.symm ▸ hx)
  refine ⟨fun i ↦ W i \ cut i, fun i ↦ (hw i).sdiff (hcut i), eq_univ_of_forall fun x ↦ ?_,
    fun _ ↦ sdiff_subset, fun x hx ↦ ?_⟩
  · by_cases hxu : ∃ j, x ∈ U j
    · obtain ⟨j, hj⟩ := hxu
      exact mem_iUnion.2 ⟨a j, hkeep j hj⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hFc.symm.subset (mem_univ x))
    refine mem_iUnion.2 ⟨i, hFW i hi, ?_⟩
    unfold cut
    split
    · intro h'
      obtain ⟨j, hj, hv⟩ := mem_iUnion.1 h'
      exact hxu ⟨j, (hCU j hj).resolve_right hv⟩
    · intro h'
      obtain ⟨j, hj, _, _⟩ := mem_iUnion.1 h'
      exact hxu ⟨j, (huv j).2.2.2.1
        (show x ∈ F (a j) from (show a j = i from hj).symm ▸ hi)⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (hCc.symm.subset (mem_univ x))
    have h₁ : x ∉ cut (e 0) := (hx 0).2
    have h₂ : x ∉ cut (a j) := (hx j.succ).2
    unfold cut at h₁ h₂
    rw [ite_eq_left rfl] at h₁
    rw [ite_eq_right (hne j)] at h₂
    exact disjoint_left.1 (huv j).2.2.1
      (by_contra fun h' ↦ h₂ (mem_iUnion.2 ⟨j, rfl, hj, h'⟩))
      (by_contra fun h' ↦ h₁ (mem_iUnion.2 ⟨j, hj, h'⟩))

private theorem dimension (h : Separates X k) : OpenProblems.CoveringDimLe k X := by
  classical
  intro m U hu hc
  have hr : ∀ S : Set (Fin (k + 1) ↪ Fin m), S.Finite →
      ∃ R : Fin m → Set X, (∀ i, IsOpen (R i)) ∧ (⋃ i, R i = univ) ∧
        (∀ i, R i ⊆ U i) ∧ ∀ e ∈ S, ∀ x, ¬ ∀ j, x ∈ R (e j) := by
    intro S hs
    induction S, hs using Set.Finite.induction_on with
    | empty => exact ⟨U, hu, hc, fun _ ↦ Subset.rfl, fun _ he ↦ (notMem_empty _ he).elim⟩
    | @insert e S _ _ ih =>
      obtain ⟨W, hw, hwc, hwu, he⟩ := ih
      obtain ⟨R, hR, hRc, hRW, hRe⟩ := eliminate h e W hw hwc
      refine ⟨R, hR, hRc, fun i ↦ (hRW i).trans (hwu i), ?_⟩
      rintro a (rfl | ha) x
      · exact hRe x
      exact fun hx ↦ he a ha x fun j ↦ hRW _ (hx j)
  obtain ⟨R, hR, hRc, hRU, hRe⟩ := hr univ (toFinite _)
  refine ⟨m, R, fun i ↦ ⟨hR i, i, hRU i⟩, hRc, fun x ↦ ?_⟩
  by_contra! hx
  let s := {j | x ∈ R j}
  obtain ⟨e⟩ : Nonempty (Fin (k + 1) ↪ s) :=
    Function.Embedding.nonempty_of_card_le (by
      rw [Fintype.card_fin, fintypeCard_eq_ncard]
      exact hx.le)
  exact hRe (e.trans (Function.Embedding.subtype _)) (mem_univ _) x fun j ↦ (e j).property

/-- Every ordinary ANR-compactum belongs to Fedorchuk's class efd-C. -/
public theorem proved : FedorchukOrdinaryANRSubsetEfdC := by
  intro L _ hL ho
  apply EfdClass.Nice.isEfdC
  refine ⟨hL.1, hL.2.1, hL.2.2.1, NbhdExtensor.nbhdExt_of_isANRCompact hL, ?_⟩
  intro X _ _ hm hX
  obtain ⟨k, hk⟩ := uniformBound hX ho
  exact ⟨k, dimension hk⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp4491
