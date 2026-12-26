/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.SparseTwin044
import Mathlib.Topology.Baire.Lemmas

/-!
# Countable metacompactness and dense vertical sections

Let X be a P-space, Y second countable and Z a subspace of X × Y with
every vertical section dense and nonmeagre in Y. Countable metacompactness
descends from Z to X. Indeed the points at which an open set in the
product has a dense vertical section form an open set in X. A countable
family of such dense sections has to meet the corresponding fibre of Z
simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space is countably metacompact if every decreasing sequence of
closed sets with empty intersection admits open supersets with empty
intersection. -/
public theorem countablyMetacompactSpace_of_open_supersets
    (h : ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → Antitone F → ⋂ n, F n = ∅ →
      ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ ⋂ n, G n = ∅) :
    CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hc ho he ↦ ?_⟩
  have := hc.to_subtype
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat U
  let F (n : ℕ) := ⋂ u : U, ⋂ (_ : i u ≤ n), (u.val)ᶜ
  have hf (n) : IsClosed (F n) :=
    isClosed_iInter fun u ↦ isClosed_iInter fun _ ↦ (ho _ u.property).isClosed_compl
  have ha : Antitone F := fun _ _ hnm _ hx ↦ mem_iInter₂.mpr fun u hu ↦
    mem_iInter₂.mp hx u (hu.trans hnm)
  have hit (x : X) : ∃ n, ∃ u : U, i u = n ∧ x ∈ u.val := by
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (he.symm ▸ mem_univ x)
    exact ⟨_, ⟨u, hu⟩, rfl, hx⟩
  have hem : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨_, u, rfl, hu⟩ := hit x
    exact mem_iInter₂.mp (mem_iInter.mp hx (i u)) u le_rfl hu
  obtain ⟨G, hg, hs, hz⟩ := h F hf ha hem
  let V (u : U) := u.val ∩ ⋂ n ∈ Iio (i u), G n
  refine ⟨range V, forall_mem_range.mpr fun u ↦ (ho _ u.property).inter
    ((finite_Iio (i u)).isOpen_biInter fun n _ ↦ hg n),
    eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_, forall_mem_range.mpr fun u ↦
      ⟨_, u.property, inter_subset_left⟩⟩
  · obtain ⟨u, hu, hx⟩ := Nat.find_spec (hit x)
    refine mem_sUnion.mpr ⟨_, mem_range_self u, hx, mem_iInter₂.mpr fun n hn ↦
      hs n (mem_iInter₂.mpr fun v hv hxy ↦ ?_)⟩
    exact Nat.find_min (hit x) (hv.trans_lt ((mem_Iio.mp hn).trans_eq hu)) ⟨v, rfl, hxy⟩
  · obtain ⟨n, hn⟩ : ∃ n, x ∉ G n := by
      by_contra! ha
      exact (eq_empty_iff_forall_notMem.mp hz x) (mem_iInter.mpr ha)
    have hb : (V '' (i ⁻¹' Iic n)).Finite := ((finite_Iic n).preimage hi.injOn).image V
    apply (hb.preimage Subtype.val_injective.injOn).subset
    rintro ⟨_, u, rfl⟩ hx
    exact ⟨u, show i u ≤ n from le_of_not_gt fun hu ↦ hn (mem_iInter₂.mp hx.2 n hu), rfl⟩

/-- The points where an open set has dense vertical section form an open
set whenever the first factor is a P-space and the second is second countable. -/
public theorem isOpen_dense_sections [PSpace X] [SecondCountableTopology Y]
    {W : Set (X × Y)} (hw : IsOpen W) :
    IsOpen {x : X | Dense (Prod.mk x ⁻¹' W)} := by
  let G (b : countableBasis Y) := Prod.fst '' (Prod.snd ⁻¹' b.val ∩ W)
  have he : {x : X | Dense (Prod.mk x ⁻¹' W)} = ⋂ b, G b := by
    ext x
    rw [mem_ofPred_eq, (isBasis_countableBasis Y).dense_iff, mem_iInter]
    constructor
    · intro h b
      obtain ⟨y, hy, hw⟩ := h b.val b.property (nonempty_of_mem_countableBasis b.property)
      exact ⟨(x, y), ⟨hy, hw⟩, rfl⟩
    · intro h b hb _
      obtain ⟨⟨z, y⟩, ⟨hy, hw⟩, he⟩ := h ⟨b, hb⟩
      change z = x at he
      subst z
      exact ⟨y, hy, hw⟩
  rw [he]
  exact PSpace.isOpen_iInter G fun b ↦ isOpenMap_fst _
    (((isOpen_of_mem_countableBasis b.property).preimage continuous_snd).inter hw)

/-- A subspace with dense nonmeagre vertical sections reflects failure of
countable metacompactness of a P-space base. -/
public theorem countablyMetacompactSpace_of_dense_sections [PSpace X] [SecondCountableTopology Y]
    (Z : Set (X × Y)) (hd : ∀ x, Dense (Prod.mk x ⁻¹' Z))
    (hn : ∀ x, ¬ IsMeagre (Prod.mk x ⁻¹' Z)) [CountablyMetacompactSpace Z] :
    CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_open_supersets
  intro F hf ha he
  let f (z : Z) := z.val.1
  obtain ⟨U, hu, hs, hi⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (fun n ↦ f ⁻¹' F n) (fun n ↦ (hf n).preimage (continuous_fst.comp continuous_subtypeVal))
    (fun _ _ h ↦ preimage_mono (ha h)) (by rw [← preimage_iInter, he, preimage_empty])
  choose W hw hwu using fun n ↦ isOpen_induced_iff.mp (hu n)
  refine ⟨fun n ↦ {x : X | Dense (Prod.mk x ⁻¹' W n)},
    fun n ↦ isOpen_dense_sections (hw n), fun n x hx ↦ (hd x).mono ?_,
    eq_empty_iff_forall_notMem.mpr fun x hx ↦ hn x ?_⟩
  · intro y hy
    exact show (⟨(x, y), hy⟩ : Z) ∈ Subtype.val ⁻¹' W n from
      (hwu n).symm.subset (hs n hx)
  · have hm : IsMeagre (⋃ n, (Prod.mk x ⁻¹' W n)ᶜ) := isMeagre_iUnion fun n ↦
      (isClosed_compl_and_isNowhereDense_compl.mpr
        ⟨(hw n).preimage (continuous_const.prodMk continuous_id), mem_iInter.mp hx n⟩).2.isMeagre
    apply hm.mono
    intro y hy
    by_contra he
    apply eq_empty_iff_forall_notMem.mp hi ⟨(x, y), hy⟩
    exact mem_iInter.mpr fun n ↦ (hwu n).subset (not_not.mp fun h ↦ he (mem_iUnion.mpr ⟨n, h⟩))

end TopologyByExample
