/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeCompact
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.TinyBundle033
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Thinning near a compact subgroup of small weight

A family of closed neighbourhoods separating the identity inside the
subgroup keeps the number of prescribed cutoffs below the bounding
number. Accumulation points of the selected set lie in the subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Absorber

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

open Cardinal hiding univ
open Cardinals CardinalCharacteristics

variable [T2Space G]

/-- Impose fewer than 𝔟 closed neighbourhood tests and pass them simultaneously. -/
private theorem pass_tests (K : Subgroup G) (hw : weight K < Cardinal.lift.{u} boundingNumber)
    (R : ℕ → Set G) (hr : ∀ n, (R n).Countable ∧ Converges 1 (R n)) :
    ∃ A ⊆ ⋃ n, R n, (∀ n, (R n \ A).Finite) ∧
      ∀ z ∈ K, AccPt z (𝓟 A) → z = 1 := by
  classical
  obtain ⟨B, hb, hc⟩ := exists_basis_mk_le_weight K
  let I := {W : B // (1 : K) ∈ W.val}
  have hi : #I < Cardinal.lift.{u} boundingNumber :=
    ((mk_subtype_le _).trans hc).trans_lt hw
  obtain ⟨e⟩ : Nonempty (I ↪ boundingNumber.out) :=
    lift_mk_le'.mp (by rw [lift_uzero, mk_out]; exact hi.le)
  have : _root_.Small.{0} I := small_of_injective e.injective
  let r : Shrink.{0} I ≃ I := (equivShrink I).symm
  have hI : #(Shrink.{0} I) < boundingNumber := by
    apply Cardinal.lift_lt.{0, u}.mp
    rwa [lift_mk_shrink'']
  have lift (i : Shrink.{0} I) : ∃ W ∈ 𝓝 (1 : G), IsClosed W ∧
      (Subtype.val : K → G) ⁻¹' W ⊆ (r i).val.val := by
    have hu := (hb.isOpen (r i).val.property).mem_nhds (r i).property
    rw [IsEmbedding.subtypeVal.isInducing.nhds_eq_comap] at hu
    obtain ⟨V, hv, hs⟩ := mem_comap.mp hu
    obtain ⟨W, hw, hwc, hsub⟩ := exists_mem_nhds_isClosed_subset hv
    exact ⟨W, hw, hwc, (preimage_mono hsub).trans hs⟩
  choose W hw hcl hs using lift
  obtain ⟨A, ha, he, ht⟩ := WideDiscrete.thin (s := R) (fun n ↦ (hr n).1) W
    (fun i n ↦ (hr n).2 _ (hw i)) hI
  refine ⟨A, ha, he, ?_⟩
  intro z hz hz'
  by_contra hn
  let w : K := ⟨z, hz⟩
  have hne : (1 : K) ≠ w := fun h ↦ hn (congrArg Subtype.val h).symm
  obtain ⟨V, hv, h1, hsub⟩ := hb.mem_nhds_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds hne)
  obtain ⟨i, hi⟩ := r.surjective ⟨⟨V, hv⟩, h1⟩
  have hnot : z ∉ W i := by
    intro hm
    have hw := hs i (show w ∈ (Subtype.val : K → G) ⁻¹' W i from hm)
    rw [hi] at hw
    exact hsub hw rfl
  exact Set.Infinite.of_accPt (hz'.nhds_inter ((hcl i).isOpen_compl.mem_nhds hnot))
    ((ht i).subset fun _ h ↦ ⟨h.2, h.1⟩)

/-- If all late rows approach a compact subgroup inside a fixed compact set,
the row selection can be made to converge. -/
theorem thin {C : Set G} (hc : IsCompact C)
    (K : Subgroup G) (hw : weight K < Cardinal.lift.{u} boundingNumber)
    (T : ℕ → Set G) (ht : ∀ n, T n ⊆ C) (hlim : ∀ z, (∀ n, z ∈ closure (T n)) → z ∈ K)
    (R : ℕ → Set G) (hr : ∀ n, (R n).Countable ∧ Converges 1 (R n))
    (hs : ∀ n, ∀ j ≥ n, R j ⊆ T n) :
    ∃ A ⊆ ⋃ n, R n, (∀ n, (R n \ A).Finite) ∧ Converges 1 A := by
  obtain ⟨A, ha, he, hacc⟩ := pass_tests K hw R hr
  refine ⟨A, ha, he, ?_⟩
  intro V hv
  by_contra hi
  have hsub : A ⊆ C := ha.trans <| iUnion_subset fun n ↦ (hs n n le_rfl).trans (ht n)
  obtain ⟨z, -, hz⟩ := hc.isCountablyCompact.exists_accPt_of_infinite
    (sdiff_subset.trans hsub) (show (A \ V).Infinite from hi)
  have hzk : z ∈ K := by
    apply hlim
    intro n
    by_contra hn
    have hf := (finite_Iio n).biUnion fun i _ ↦ (hr i).2 V hv
    refine Set.Infinite.of_accPt (hz.nhds_inter (isClosed_closure.isOpen_compl.mem_nhds hn))
      (hf.subset ?_)
    rintro x ⟨hx, hA, hV⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (ha hA)
    exact mem_biUnion (lt_of_not_ge fun h ↦ hx (subset_closure (hs n i h hi))) ⟨hi, hV⟩
  have heq := hacc z hzk (hz.mono (principal_mono.mpr sdiff_subset))
  subst z
  exact Set.Infinite.of_accPt (hz.nhds_inter hv) (finite_empty.subset fun _ h ↦ h.2.2 h.1)

end TopologyByExample.Alpha.Absorber
