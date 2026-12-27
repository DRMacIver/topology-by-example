/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.LocalBaseCuts
import all TopologyByExample.Theorems.Subspaces.LocalBaseCuts
import all TopologyByExample.Theorems.Subspaces.DiamondStar

/-!
# Countable paracompactness from a σ-locally countable base

For each layer, cover the space by basic open sets meeting only countably
many members of that layer. The diamond-star cuts for these covers keep
an earlier basic open set away from all later blocks. Within its own block
we use a countable enumeration to exclude it at every sufficiently late step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Order Topology TopologicalSpace

namespace TopologyByExample.Subspaces

open OrdinalCombinatorics LindelofPieces

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Y : Type*} [TopologicalSpace Y]

namespace LocalBase

variable {A : ℕ → Set (Set Y)} {B : Ω → Set Y} {U : ℕ → Ω → Set Y}
  {F : ℕ → Set Y}

private theorem point_countable
    (hl : ∀ i x, ∃ V ∈ 𝓝 x, {T ∈ A i | (T ∩ V).Nonempty}.Countable) (x : Y) :
    {T ∈ ⋃ i, A i | x ∈ T}.Countable := by
  have hc (i) : {T ∈ A i | x ∈ T}.Countable := by
    obtain ⟨V, hv, hc⟩ := hl i x
    refine hc.mono ?_
    exact fun _ ht ↦ ⟨ht.1, x, ht.2, mem_of_mem_nhds hv⟩
  refine (countable_iUnion hc).mono ?_
  rintro T ⟨ht, hx⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp ht
  exact mem_iUnion.mpr ⟨i, hi, hx⟩

private theorem layer_covers {D : Ω → Set Y} (hd : IsTopologicalBasis (range D))
    (hb : IsTopologicalBasis (⋃ i, A i))
    (hl : ∀ i x, ∃ V ∈ 𝓝 x, {T ∈ A i | (T ∩ V).Nonempty}.Countable) :
    ∃ (B : Ω → Set Y) (U : ℕ → Ω → Set Y), (⋃ i, A i) ⊆ range B ∧
      (∀ n i, IsOpen (U n i)) ∧ (∀ n y, ∃ i, y ∈ U n i) ∧
      (∀ n y, {V ∈ range (U n) | y ∈ V}.Countable) ∧
      ∀ n i, {T ∈ A n | (T ∩ U n i).Nonempty}.Countable := by
  classical
  obtain ⟨B, hB⟩ := indexed_open hd (fun _ h ↦ hb.isOpen h) (point_countable hl)
  have hsub : (⋃ i, A i) ⊆ range B := fun _ h ↦ hB.symm.subset (.inr h)
  let Q (n : ℕ) (i : Ω) := {T ∈ A n | (T ∩ B i).Nonempty}.Countable
  let U (n : ℕ) (i : Ω) := if Q n i then B i else ∅
  refine ⟨B, U, hsub, fun n i ↦ ?_, fun n x ↦ ?_, fun n x ↦ ?_, fun n i ↦ ?_⟩
  · unfold U
    split
    · exact hb.insert_empty.isOpen (hB.subset (mem_range_self i))
    · exact isOpen_empty
  · obtain ⟨V, hv, hc⟩ := hl n x
    obtain ⟨T, ht, hx, hs⟩ := hb.mem_nhds_iff.mp hv
    obtain ⟨i, rfl⟩ := hsub ht
    have hi : Q n i := by
      refine hc.mono ?_
      exact fun _ h ↦ ⟨h.1, h.2.mono (inter_subset_inter_right _ hs)⟩
    exact ⟨i, by rwa [show U n i = B i from ite_eq_left hi]⟩
  · refine (point_countable hl x).mono ?_
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    have h : U n i ∈ insert ∅ (⋃ k, A k) := by
      unfold U
      split
      · exact hB.subset (mem_range_self i)
      · exact .inl rfl
    exact ⟨h.resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hi⟩), hi⟩
  · unfold U
    split
    · assumption
    · refine countable_empty.mono ?_
      rintro T ⟨-, x, -, hx⟩
      exact hx.elim

-- Two basic sets can interact inside a block only when the layer test
-- has bounded the index of the first one by the end of that block.
private theorem shrinks_on_cuts [RegularSpace Y]
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (he : ⋂ n, F n = ∅)
    (hb : IsTopologicalBasis (⋃ i, A i)) (hsub : (⋃ i, A i) ⊆ range B)
    (ho : ∀ n i, IsOpen (U n i)) (hcov : ∀ n y, ∃ i, y ∈ U n i)
    (hl : ∀ n i, {T ∈ A n | (T ∩ U n i).Nonempty}.Countable)
    {W : Set Y} (hw : IsOpen W) {E : Set Ω} (hE : IsClub E)
    (hcut : ∀ a ∈ E, ∀ i, closure (portion B W a) ∩ F i ⊆ initial (U i) a) :
    Shrinks F W := by
  classical
  let L (b : Ω) := ⋃ i, Function.invFun B '' {T ∈ A i | (T ∩ U i b).Nonempty}
  have hL (b) : (L b).Countable := countable_iUnion fun i ↦ (hl i b).image _
  let C := E ∩ {a : Ω | ∀ b < a, L b ⊆ Iio a}
  have hC : IsClub C := hE.inter uncountable_cof (club_of_bounds L hL)
  obtain ⟨q, hq, hlt, hmin⟩ := block_ends hC
  choose e hinj using fun a : Ω ↦ countable_iff_exists_injOn.mp (to_countable (Iio a))
  let J (a : Ω) (n : ℕ) := {j ∈ Iio a | e a j ≤ n ∧ closure (B j) ⊆ (F n)ᶜ}
  have hf (a n) : (J a n).Finite := Set.Finite.of_finite_image
    ((finite_Iic n).subset (image_subset_iff.mpr fun _ h ↦ h.2.1))
    ((hinj a).mono fun _ h ↦ h.1)
  let G (i n : ℕ) := ⋃ b, U i b \ (closure (earlier C B W (q b)) ∪
    ⋃ j ∈ J (q b) n, closure (B j))
  have hg (i n) : IsOpen (G i n) := isOpen_iUnion fun b ↦
    (ho i b).sdiff (isClosed_closure.union
      ((hf _ _).isClosed_biUnion fun _ _ ↦ isClosed_closure))
  have hG (n i : ℕ) (hi : i ≤ n) : F n ⊆ G i n := by
    intro y hy
    let M := {b | y ∈ U i b}
    have hm : M.Nonempty := hcov i y
    let b := wellFounded_lt.min M hm
    refine mem_iUnion.mpr ⟨b, wellFounded_lt.min_mem M hm, fun h ↦ ?_⟩
    rcases h with h | h
    · have hp := earlier_cut hC (fun a h ↦ hcut a h.1 i) (q b) ⟨h, ha hi hy⟩
      obtain ⟨a, hca, hya⟩ := mem_iUnion₂.mp hp
      obtain ⟨c, hc, hyc⟩ := mem_iUnion₂.mp hya
      have hcb : b ≤ c := le_of_not_gt (wellFounded_lt.not_lt_min M hyc)
      exact not_lt_of_ge (hmin b a hca.1 (hcb.trans_lt hc)) hca.2
    · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp h
      exact hj.2.2 hyj hy
  refine ⟨fun n ↦ ⋃ i ∈ Iic n, (G i n)ᶜ,
    fun n ↦ (finite_Iic n).isClosed_biUnion fun i _ ↦ (hg i n).isClosed_compl,
    fun n ↦ iUnion₂_subset fun i hi ↦ compl_subset_compl.mpr (hG n i hi), fun x hx ↦ ?_⟩
  obtain ⟨m, hm⟩ : ∃ m, x ∉ F m :=
    not_forall.mp fun h ↦ notMem_empty x (he.subset (mem_iInter.mpr h))
  obtain ⟨D, hd, hdcl, hdsub⟩ := exists_mem_nhds_isClosed_subset
    ((hc m).isOpen_compl.mem_nhds hm)
  obtain ⟨T, ht, hxt, hT⟩ := hb.mem_nhds_iff.mp (Filter.inter_mem (hw.mem_nhds hx) hd)
  let j := Function.invFun B T
  have hj : B j = T := Function.invFun_eq (hsub ht)
  obtain ⟨i, hi⟩ := mem_iUnion.mp ht
  let n := max i (max m (e (q j) j))
  have hmn : m ≤ n := (le_max_left _ _).trans (le_max_right _ _)
  have hen : e (q j) j ≤ n := (le_max_right _ _).trans (le_max_right _ _)
  have hin : i ≤ n := le_max_left _ _
  refine mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨i, hin, fun hxg ↦ ?_⟩⟩
  obtain ⟨b, hxb, hmiss⟩ := mem_iUnion.mp hxg
  have hjb : j < q b := (hq b).2 b (hlt b) (mem_iUnion.mpr
    ⟨i, mem_image_of_mem _ ⟨hi, x, hxt, hxb⟩⟩)
  have heq : q j = q b := by
    refine le_antisymm (hmin j _ (hq b) hjb) (le_of_not_gt fun h ↦ ?_)
    have hp : x ∈ portion B W (q j) :=
      mem_iUnion₂.mpr ⟨j, ⟨hj.subset.trans (hT.trans inter_subset_left), hlt j⟩, hj.symm ▸ hxt⟩
    exact hmiss (.inl (subset_closure (mem_iUnion₂.mpr ⟨q j, ⟨hq j, h⟩, hp⟩)))
  have hcl : closure (B j) ⊆ (F n)ᶜ := by
    refine (closure_minimal (hj.subset.trans (hT.trans inter_subset_right)) hdcl).trans ?_
    exact hdsub.trans (compl_subset_compl.mpr (ha hmn))
  have hjn : j ∈ J (q b) n := ⟨hjb, heq ▸ hen, hcl⟩
  exact hmiss (.inr (mem_iUnion₂.mpr ⟨j, hjn, subset_closure (hj.symm ▸ hxt)⟩))

private theorem shrinks_base [T4Space Y] (hd : DiamondStar)
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (he : ⋂ n, F n = ∅)
    {D : Ω → Set Y} (hD : IsTopologicalBasis (range D))
    (hb : IsTopologicalBasis (⋃ i, A i))
    (hl : ∀ i x, ∃ V ∈ 𝓝 x, {T ∈ A i | (T ∩ V).Nonempty}.Countable) :
    Shrinks F univ := by
  obtain ⟨B, U, hsub, ho, hcov, hp, hcount⟩ := layer_covers hD hb hl
  have hL (S : Set Y) := isLindelof_closure_of_pointCountableBasis hb
    (point_countable hl) (S := S)
  obtain ⟨H, W, -, hs, hw, hHW, C, hC, hcut⟩ := cuts hd hc ha he hL B ho hcov hp
  have hW := shrinks_on_cuts hc ha he hb hsub ho hcov hcount hw hC hcut
  have eq : Hᶜ ∪ W = univ := eq_univ_of_forall fun x ↦ or_iff_not_imp_left.mpr
    fun h ↦ hHW (not_not.mp h)
  rw [← eq]
  exact shrinks_union hs hW

end LocalBase

/-- Under diamond-star, a normal Hausdorff space of weight at most ℵ₁
with a σ-locally countable base is countably paracompact. -/
public theorem countablyParacompact_of_diamondStar_sigmaLocallyCountableBase
    [T4Space Y] (hd : DiamondStar) {D : Ω → Set Y} (hD : IsTopologicalBasis (range D))
    {A : ℕ → Set (Set Y)} (hb : IsTopologicalBasis (⋃ i, A i))
    (hl : ∀ i x, ∃ V ∈ 𝓝 x, {T ∈ A i | (T ∩ V).Nonempty}.Countable) :
    CountablyParacompactSpace Y :=
  LocalBase.paracompact_of_shrinks fun _ hc ha he _ ↦
    LocalBase.shrinks_base hd hc ha he hD hb hl

end TopologyByExample.Subspaces
