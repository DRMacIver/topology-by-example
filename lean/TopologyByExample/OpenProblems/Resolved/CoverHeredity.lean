/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.QagtPartQ1
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Topology.TietzeExtension

/-!
# Closed subspaces of lf-C and sf-C spaces

A closed subspace of an sf-C space is lf-C. A locally finite cover of
the subspace gives disjoint open pieces at each of countably many levels.
A continuous function bounds the level required at each point. Extending
this function enables us to encode the pieces in a star-finite open cover
of the ambient space. This proves TBE-OP-4593 and TBE-OP-4768.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CoverHeredity

open Set Filter Topology TopologicalSpace Opit2Ch57To70

variable {X : Type} [TopologicalSpace X]

private def Pieces (U P : Set (Set X)) : Prop :=
  (∀ V ∈ P, IsOpen V ∧ ∃ u ∈ U, V ⊆ u) ∧ P.PairwiseDisjoint id

private def StarFinite (U : Set (Set X)) : Prop :=
  (∀ u ∈ U, IsOpen u) ∧ ⋃₀ U = univ ∧ ∀ u ∈ U, {v ∈ U | (u ∩ v).Nonempty}.Finite

section Levels

variable {ι : Type} (f : BumpCovering ι X univ)

/-- A strict gap separates the chosen finite set from all remaining indices. -/
private def patch (S : Finset ι) : Set X :=
  {x | ∃ r ∈ Ioo ((1 : ℝ) / 2) 1, (∀ i ∈ S, r < f i x) ∧ ∀ i ∉ S, f i x < r}

private theorem open_patch (S : Finset ι) : IsOpen (patch f S) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨r, hr, hS, hSc⟩
  let E (i : {i // i ∉ S}) := {y | r ≤ f i y}
  have he : LocallyFinite E := by
    apply (f.locallyFinite.comp_injective
      (Subtype.val_injective (p := fun i ↦ i ∉ S))).subset
    intro i y hy
    exact ne_of_gt (((show (0 : ℝ) < 1 / 2 by norm_num).trans hr.1).trans_le hy)
  have hcl := he.isClosed_iUnion fun i ↦
    isClosed_le continuous_const (f i).continuous
  refine ⟨(⋂ i ∈ S, {y | r < f i y}) ∩ (⋃ i, E i)ᶜ, ?_, ?_,
    mem_iInter₂.mpr hS, ?_⟩
  · rintro y ⟨h, h'⟩
    refine ⟨r, hr, mem_iInter₂.mp h, fun i hi ↦ lt_of_not_ge fun hle ↦ ?_⟩
    exact h' (mem_iUnion.mpr ⟨⟨i, hi⟩, hle⟩)
  · exact (isOpen_biInter_finset fun i _ ↦
      isOpen_lt continuous_const (f i).continuous).inter hcl.isOpen_compl
  · intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact (hSc _ i.property).not_ge hi

private theorem patch_mono {S T : Finset ι} {x : X} {s t : ℝ} (h : s ≤ t)
    (hT : ∀ i ∈ T, t < f i x) (hS : ∀ i ∉ S, f i x < s) : T ⊆ S := by
  intro i hi
  exact by_contra fun hn ↦ (h.trans_lt (hT _ hi)).asymm (hS _ hn)

private def layer (n : ℕ) : Set (Set X) :=
  {V | ∃ S : Finset ι, S.Nonempty ∧ S.card = n ∧ V = patch f S}

private theorem layer_pieces {U : Set (Set X)} (g : BumpCovering U X univ)
    (hg : g.IsSubordinate Subtype.val) (n : ℕ) : Pieces U (layer g n) := by
  constructor
  · rintro _ ⟨S, ⟨i, hi⟩, _, rfl⟩
    refine ⟨open_patch _ _, i, i.property, fun x hx ↦ hg i (subset_closure ?_)⟩
    obtain ⟨r, hr, h, -⟩ := hx
    exact ne_of_gt ((show (0 : ℝ) < 1 / 2 by norm_num).trans (hr.1.trans (h _ hi)))
  rintro _ ⟨S, _, hs, rfl⟩ _ ⟨T, _, ht, rfl⟩ hne
  apply disjoint_left.mpr
  rintro x ⟨s, _, hS, hS'⟩ ⟨t, _, hT, hT'⟩
  apply hne
  apply congrArg (patch g)
  rcases le_total s t with h | h
  · exact (Finset.eq_of_subset_of_card_le (patch_mono g h hT hS') (hs.trans ht.symm).le).symm
  exact Finset.eq_of_subset_of_card_le (patch_mono g h hS hT') (ht.trans hs.symm).le

private def height : C(X, ℝ) :=
  ⟨fun x ↦ 2 * ∑ᶠ i, f i x, continuous_const.mul
    (continuous_finsum (fun i ↦ (f i).continuous) f.locallyFinite)⟩

private theorem layer_covers (x : X) :
    ∃ n : ℕ, (n : ℝ) ≤ height f x ∧ x ∈ ⋃₀ layer f n := by
  classical
  let I := (f.point_finite x).toFinset
  have mem (i : ι) : i ∈ I ↔ f i x ≠ 0 := Set.Finite.mem_toFinset _
  have hfin := I.finite_toSet.image fun i ↦ f i x
  obtain ⟨r, hr, hn⟩ := not_subset.mp
    (show ¬ Ioo ((1 : ℝ) / 2) 1 ⊆ _ from fun hs ↦
      (Set.Ioo_infinite (by norm_num : (1 : ℝ) / 2 < 1)).not_finite (hfin.subset hs))
  let S := I.filter fun i ↦ r < f i x
  have hS (i : ι) : i ∈ S ↔ r < f i x := by
    have hr' : 0 < r := lt_trans (by norm_num) hr.1
    rw [show S = _ from rfl, Finset.mem_filter, mem]
    exact and_iff_right_of_imp fun h ↦ (hr'.trans h).ne'
  have hne : S.Nonempty := by
    obtain ⟨i, hi⟩ := f.eventuallyEq_one' x (mem_univ _)
    exact ⟨i, (hS i).mpr (hr.2.trans_eq hi.eq_of_nhds.symm)⟩
  refine ⟨S.card, ?_, mem_sUnion.mpr ⟨_, ⟨S, hne, rfl, rfl⟩, r, hr,
    fun i hi ↦ (hS i).mp hi, fun i hi ↦ ?_⟩⟩
  · change (S.card : ℝ) ≤ 2 * ∑ᶠ i, f i x
    rw [finsum_eq_sum_of_support_subset _ (show Function.support (fun i ↦ f i x) ⊆ I from
      fun i hi ↦ (mem i).mpr hi), Finset.mul_sum]
    calc
      (S.card : ℝ) = ∑ _i ∈ S, (1 : ℝ) := by simp
      _ ≤ ∑ i ∈ S, 2 * f i x := Finset.sum_le_sum fun i hi ↦ by
        linarith [hr.1.trans ((hS i).mp hi)]
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
        fun i _ _ ↦ mul_nonneg (by norm_num) (f.nonneg i x)
  · refine lt_of_le_of_ne (le_of_not_gt (mt (hS i).mpr hi)) fun he ↦ hn ⟨i, ?_, he⟩
    exact (mem i).mpr (show f i x ≠ 0 by rw [he]; linarith [hr.1])

end Levels

/-- Compress a locally finite cover of a closed set into a star-finite cover
of the ambient space whose members split on the closed set. -/
private theorem compress [NormalSpace X] {F : Set X} (hf : IsClosed F) (U : Set (Set F))
    (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) (hl : LocallyFinite (fun u : U ↦ u.val)) :
    ∃ W : Set (Set X), StarFinite W ∧
      ∀ w ∈ W, ∃ P, Pieces U P ∧ (Subtype.val : F → X) ⁻¹' w ⊆ ⋃₀ P := by
  have : NormalSpace F := hf.isClosedEmbedding_subtypeVal.normalSpace
  obtain ⟨f, hsub⟩ := BumpCovering.exists_isSubordinate_of_locallyFinite isClosed_univ
    Subtype.val (fun i ↦ ho i i.property) hl (by rw [iUnion_subtype, ← sUnion_eq_biUnion, hu])
  obtain ⟨g, hg⟩ := (height f).exists_restrict_eq hf
  let W (p : ℕ × ℕ) :=
    {x | (p.1 : ℝ) - 1 < |g x| ∧ |g x| < (p.1 : ℝ) + 1} \
      ((Subtype.val : F → X) '' (⋃₀ layer f p.2)ᶜ)
  let L := {p : ℕ × ℕ | p.2 ≤ p.1 + 1}
  refine ⟨W '' L, ⟨?_, eq_univ_of_forall ?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, -, rfl⟩
    have ht : IsOpen (⋃₀ layer f p.2) :=
      isOpen_sUnion fun _ hv ↦ ((layer_pieces f hsub _).1 _ hv).1
    have hc := hf.isClosedEmbedding_subtypeVal.isClosedMap _ ht.isClosed_compl
    exact ((isOpen_lt continuous_const g.continuous.abs).inter
      (isOpen_lt g.continuous.abs continuous_const)).sdiff hc
  · intro x
    let m := ⌊|g x|⌋₊
    have hm : |g x| < (m : ℝ) + 1 := Nat.lt_floor_add_one _
    have hm' : (m : ℝ) - 1 < |g x| := by
      have hm₀ : (m : ℝ) ≤ |g x| := Nat.floor_le (abs_nonneg _)
      linarith
    by_cases hx : x ∈ F
    · let y : F := ⟨x, hx⟩
      obtain ⟨n, hn, hy⟩ := layer_covers f y
      have he : g x = height f y := DFunLike.congr_fun hg y
      have hnm : (n : ℝ) < (m : ℝ) + 1 :=
        (hn.trans (he ▸ le_abs_self (g x))).trans_lt hm
      refine mem_sUnion.mpr ⟨_, ⟨(m, n), show n ≤ m + 1 by exact_mod_cast hnm.le, rfl⟩,
        ⟨hm', hm⟩, ?_⟩
      rintro ⟨z, hz, he⟩
      exact hz ((show y = z from Subtype.ext he.symm) ▸ hy)
    refine mem_sUnion.mpr ⟨_, ⟨(m, 0), Nat.zero_le _, rfl⟩, ⟨hm', hm⟩, ?_⟩
    rintro ⟨z, -, rfl⟩
    exact hx z.property
  · rintro _ ⟨p, -, rfl⟩
    apply (((finite_Iic (p.1 + 2)).prod (finite_Iic (p.1 + 3))).image W).subset
    rintro _ ⟨⟨q, hq, rfl⟩, x, hx, hx'⟩
    have hq' : (q.1 : ℝ) < (p.1 : ℝ) + 2 := by linarith [hx.1.2, hx'.1.1]
    have h : q.1 ≤ p.1 + 2 := by exact_mod_cast hq'.le
    exact ⟨q, ⟨h, (show q.2 ≤ q.1 + 1 from hq).trans (Nat.add_le_add_right h 1)⟩, rfl⟩
  rintro _ ⟨p, -, rfl⟩
  exact ⟨_, layer_pieces f hsub p.2, fun x hx ↦
    by_contra fun hn ↦ hx.2 ⟨x, hn, rfl⟩⟩

/-- On restricting a disjoint refinement to the subspace, split the trace
of each member along the disjoint pieces provided by the compression. -/
private theorem split_pieces {F : Set X} {U : Set (Set F)} {W V : Set (Set X)}
    (hw : ∀ w ∈ W, ∃ P, Pieces U P ∧ (Subtype.val : F → X) ⁻¹' w ⊆ ⋃₀ P)
    (hv : Pieces W V) :
    ∃ T, Pieces U T ∧ (Subtype.val : F → X) ⁻¹' (⋃₀ V) ⊆ ⋃₀ T := by
  have step (v : V) : ∃ P, Pieces U P ∧ (Subtype.val : F → X) ⁻¹' v.val ⊆ ⋃₀ P := by
    obtain ⟨w, hw', hs⟩ := (hv.1 _ v.property).2
    obtain ⟨P, hp, h⟩ := hw w hw'
    exact ⟨P, hp, (preimage_mono hs).trans h⟩
  choose P hp hs using step
  let T := {t : Set F | ∃ v : V, ∃ u ∈ P v, t = Subtype.val ⁻¹' v.val ∩ u}
  refine ⟨T, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨v, u, hu, rfl⟩
    obtain ⟨ho, b, hb, hub⟩ := (hp v).1 _ hu
    exact ⟨((hv.1 _ v.property).1.preimage continuous_subtypeVal).inter ho, b, hb,
      inter_subset_right.trans hub⟩
  · rintro _ ⟨v, u, hu, rfl⟩ _ ⟨v', u', hu', rfl⟩ hne
    apply disjoint_left.mpr
    rintro x ⟨hx, hy⟩ ⟨hx', hy'⟩
    obtain rfl : v = v' := Subtype.ext (hv.2.elim_set v.property v'.property x.val hx hx')
    obtain rfl := (hp v).2.elim_set hu hu' x hy hy'
    exact hne rfl
  intro x hx
  obtain ⟨v, hv', hx⟩ := mem_sUnion.mp hx
  obtain ⟨u, hu, hy⟩ := mem_sUnion.mp (hs ⟨v, hv'⟩ hx)
  exact mem_sUnion.mpr ⟨_, ⟨⟨v, hv'⟩, u, hu, rfl⟩, hx, hy⟩

/-- Stronger than either closed-heredity statement. -/
public theorem lf_of_closed_sf {F : Set X} (h : QagtPartQ1.IsSfCSpace X)
    (hf : IsClosed F) : IsLfCSpace F := by
  obtain ⟨hn, ht, h⟩ := h
  refine ⟨hf.isClosedEmbedding_subtypeVal.normalSpace, inferInstance, ?_⟩
  intro U hu
  choose W hw hs using fun n ↦ compress hf (U n) (hu n).1 (hu n).2.1 (hu n).2.2
  obtain ⟨V, hv, he⟩ := h W hw
  choose T hT hcov using fun n ↦ split_pieces (V := V n) (hs n) (hv n)
  apply not_not.mpr
  refine ⟨T, hT, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.ge (mem_univ x.val))
  exact mem_iUnion.mpr ⟨n, hcov n hn⟩

private theorem sf_of_lf (h : IsLfCSpace X) : QagtPartQ1.IsSfCSpace X := by
  refine ⟨h.1, h.2.1, fun U hu ↦ not_not.mp (h.2.2 U fun n ↦
    ⟨(hu n).1, (hu n).2.1, fun x ↦ ?_⟩)⟩
  obtain ⟨u, hu', hx⟩ := mem_sUnion.mp ((hu n).2.1.ge (mem_univ x))
  refine ⟨u, ((hu n).1 _ hu').mem_nhds hx, ?_⟩
  apply (((hu n).2.2 u hu').preimage Subtype.val_injective.injOn).subset
  rintro v ⟨y, hy, hu⟩
  exact ⟨v.property, y, hu, hy⟩

/-- Closed-heredity for locally finite covers (TBE-OP-4593). -/
public theorem op4593 : FedorchukClosedSubspaceOfLfC :=
  fun _ _ h _ hf ↦ lf_of_closed_sf (sf_of_lf h) hf

/-- Closed-heredity for star-finite covers (TBE-OP-4768). -/
public theorem op4768 : QagtPartQ1.FedorchukClosedSubspaceOfSfCSpace :=
  fun _ _ _ h hf ↦ sf_of_lf (lf_of_closed_sf h hf)

end TopologyByExample.OpenProblems.Resolved.CoverHeredity
