/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSignals
import Mathlib.Topology.NatEmbedding
import Mathlib.Topology.UrysohnsLemma

/-!
# Separated rows and controls

A nonclosed countable set has many new closure points when every
closed countable set is discrete. Reserve one side of a continuous
cut for a sequence of controls. On the other side choose countably
many rows of disjoint neighborhoods. A finite restriction misses
one entire column of the array.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpSignals

variable {X : Type} [TopologicalSpace X] [T35Space X]

private theorem shrink {O : Set X} (ho : IsOpen O) {x : X} (hx : x ∈ O) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ closure V ⊆ O := by
  obtain ⟨V, hV, hxV, h⟩ := isTopologicalBasis_opens.exists_closure_subset (ho.mem_nhds hx)
  exact ⟨V, hV, hxV, h⟩

private theorem columns (D : Set X) (hd : D.Infinite)
    (hn : ∀ x ∈ D, ∀ V : Set X, IsOpen V → x ∈ V → V.Infinite)
    {O : Set X} (ho : IsOpen O) (hs : D ⊆ O) :
    ∃ W : ℕ → Set X, (∀ i, IsOpen (W i) ∧ (W i).Infinite ∧ W i ⊆ O) ∧
      Pairwise (fun i j ↦ Disjoint (closure (W i)) (closure (W j))) := by
  classical
  have : Infinite D := hd.to_subtype
  obtain ⟨V, hinf, hop, hdj⟩ := exists_seq_infinite_isOpen_pairwise_disjoint D
  choose p hp using fun i ↦ (hinf i).nonempty
  choose A ha e using fun i ↦ isOpen_induced_iff.mp (hop i)
  choose B hb hpb hba using fun i ↦ shrink ((ha i).inter ho)
    (show (p i).val ∈ A i ∩ O from ⟨show p i ∈ Subtype.val ⁻¹' A i by
      rw [e i]; exact hp i, hs (p i).property⟩)
  let R (i : ℕ) := B i ∩ ⋂ j ∈ Finset.range i, (closure (B j))ᶜ
  have hr (i : ℕ) : IsOpen (R i) :=
    (hb i).inter (isOpen_biInter_finset fun _ _ ↦ isClosed_closure.isOpen_compl)
  have hrp (i : ℕ) : (p i).val ∈ R i := by
    refine ⟨hpb i, mem_iInter₂.mpr fun j hj hj' ↦ ?_⟩
    have h : p i ∈ Subtype.val ⁻¹' A j := (hba j hj').1
    rw [e j] at h
    exact disjoint_left.mp (hdj (Finset.mem_range.mp hj).ne) h (hp i)
  have sep {i j : ℕ} (h : i < j) : Disjoint (R i) (R j) :=
    disjoint_left.mpr fun _ hx hy ↦
      mem_iInter₂.mp hy.2 i (Finset.mem_range.mpr h) (subset_closure hx.1)
  choose W hw hpw hwr using fun i ↦ shrink (hr i) (hrp i)
  refine ⟨W, fun i ↦ ⟨hw i, hn _ (p i).property _ (hw i) (hpw i), fun x hx ↦
    (hba i (subset_closure (hwr i (subset_closure hx)).1)).2⟩, ?_⟩
  intro i j hij
  exact Disjoint.mono (hwr i) (hwr j)
    ((lt_or_gt_of_ne hij).elim sep fun h ↦ (sep h).symm)

private theorem vanish (W : ℕ → Set X)
    (hd : Pairwise (fun i j ↦ Disjoint (closure (W i)) (closure (W j))))
    (F : Set X) (hf : F.Finite) (f : CpSpace X) :
    ∃ (u : CpSpace X) (i : ℕ), EqOn u.val f.val F ∧ ∀ x ∈ W i, u.val x = 0 := by
  classical
  have hm : ∃ i, ∀ x ∈ F, x ∉ closure (W i) := by
    by_contra! h
    choose x hF hw using h
    have hi : Injective x := by
      intro i j he
      by_contra hne
      exact disjoint_left.mp (hd hne) (hw i) (he.symm ▸ hw j)
    exact (infinite_range_of_injective hi) (hf.subset (range_subset_iff.mpr hF))
  obtain ⟨i, hi⟩ := hm
  choose g hg hz hg1 using fun x : F ↦ CompletelyRegularSpace.completely_regular_isOpen x.val _
    (isClosed_closure (s := W i)).isOpen_compl (hi x.val x.property)
  let := hf.fintype
  let c (x : X) := ∏ p : F, (g p x : ℝ)
  have hc : Continuous c :=
    continuous_finsetProd _ fun p _ ↦ continuous_subtypeVal.comp (hg p)
  refine ⟨⟨fun x ↦ (1 - c x) * f.val x, (continuous_const.sub hc).mul f.property⟩, i, ?_, ?_⟩
  · intro x hx
    have he : c x = 0 := Finset.prod_eq_zero (Finset.mem_univ (⟨x, hx⟩ : F))
      (by rw [show g ⟨x, hx⟩ x = 0 from hz ⟨x, hx⟩]; rfl)
    change (1 - c x) * f.val x = _
    rw [he, sub_zero, one_mul]
  · intro x hx
    have he : c x = 1 := Finset.prod_eq_one fun p _ ↦ by
      rw [show g p x = 1 from hg1 p (not_not.mpr (subset_closure hx))]
      rfl
    change (1 - c x) * f.val x = _
    rw [he, sub_self, zero_mul]

private abbrev Idx := (ℕ × ℕ) ⊕ (ℕ × ℕ)

private def col : Idx → ℕ := Sum.elim Prod.snd Prod.snd

private theorem sample (W : ℕ → Set X) (ho : ∀ i, IsOpen (W i)) (hi : ∀ i, (W i).Infinite)
    (hd : Pairwise (fun i j ↦ Disjoint (closure (W i)) (closure (W j)))) :
    ∃ v : Idx → X, Injective v ∧ (∀ i, v i ∈ W (col i)) ∧
      ∃ U : X → Set X, (∀ i, IsOpen (U (v i)) ∧ v i ∈ U (v i) ∧ U (v i) ⊆ W (col i)) ∧
        (range v).PairwiseDisjoint U := by
  classical
  have aux (i : ℕ) : ∃ A : ℕ → Set X, (∀ j, IsOpen (A j) ∧ (A j).Nonempty ∧ A j ⊆ W i) ∧
      Pairwise (fun j k ↦ Disjoint (A j) (A k)) := by
    have : Infinite (W i) := (hi i).to_subtype
    obtain ⟨B, hB, hbo, hbd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint (W i)
    exact ⟨fun j ↦ Subtype.val '' B j, fun j ↦ ⟨(ho i).isOpenMap_subtypeVal _ (hbo j),
      (hB j).nonempty.image _, image_subset_iff.mpr fun x _ ↦ x.property⟩,
      fun _ _ h ↦ disjoint_image_of_injective Subtype.val_injective (hbd h)⟩
  choose A ha hdj using aux
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Idx
  let S (i : Idx) := A (col i) (e i)
  have hs : Pairwise (fun i j ↦ Disjoint (S i) (S j)) := by
    intro i j hij
    by_cases h : col i = col j
    · unfold S
      rw [h]
      exact hdj _ (he.ne hij)
    exact (hd h).mono ((ha _ (e i)).2.2.trans subset_closure)
      ((ha _ (e j)).2.2.trans subset_closure)
  choose v hv using fun i ↦ (ha (col i) (e i)).2.1
  have hin : Injective v := by
    intro i j h
    by_contra hh
    exact disjoint_left.mp (hs hh) (hv i) (h.symm ▸ hv j)
  let U x := S (invFun v x)
  have hU (i) : U (v i) = S i := congrArg S (leftInverse_invFun hin i)
  refine ⟨v, hin, fun i ↦ (ha _ _).2.2 (hv i), U, ?_, ?_⟩
  · intro i
    rw [hU]
    exact ⟨(ha _ _).1, hv i, (ha _ _).2.2⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    change Disjoint (U (v i)) (U (v j))
    rw [hU, hU]
    exact hs (fun h ↦ hij (congrArg v h))

private theorem many (h : ∀ D : Set X, D.Countable → IsClosed D → IsDiscrete D)
    {A : Set X} (hc : A.Countable) {x : X} (hx : x ∈ closure A \ A)
    {O : Set X} (ho : IsOpen O) (hxo : x ∈ O) : ((closure A \ A) ∩ O).Infinite := by
  intro hf
  obtain ⟨V, hv, hxv, hvo⟩ := shrink ho hxo
  let E := A ∩ V
  have he : (closure E).Countable := by
    refine (hc.union hf.countable).mono fun z hz ↦ ?_
    by_cases hza : z ∈ A
    · exact .inl hza
    exact .inr ⟨⟨closure_mono inter_subset_left hz, hza⟩,
      hvo (closure_mono inter_subset_right hz)⟩
  have hd := h _ he isClosed_closure
  have : DiscreteTopology (closure E) := isDiscrete_iff_discreteTopology.mp hd
  have he' : IsClosed E := by
    have hh := (isClosed_closure (s := E)).isClosedMap_subtypeVal _
      (isClosed_discrete (Subtype.val ⁻¹' E : Set (closure E)))
    rwa [Subtype.image_preimage_coe, inter_eq_self_of_subset_right subset_closure] at hh
  exact hx.2 (show x ∈ E from he'.closure_eq ▸
    (show x ∈ closure E from hv.closure_inter ⟨hx.1, hxv⟩)).1

/-- Split the accumulation set and put a column of samples in each of disjoint regions. -/
public theorem sites (X : Type) [TopologicalSpace X] [T35Space X]
    (h : ∀ D : Set X, D.Countable → IsClosed D → IsDiscrete D)
    (A : Set X) (hc : A.Countable) (hn : ¬ IsClosed A) : Nonempty (Sites X) := by
  classical
  obtain ⟨x, hx⟩ := Set.sdiff_nonempty.mpr
    (show ¬ closure A ⊆ A from fun hs ↦ hn (isClosed_of_closure_subset hs))
  obtain ⟨y, hy, hne⟩ := Set.not_subset.mp (show ¬ (closure A \ A) ∩ univ ⊆ {x} from
    fun hs ↦ many h hc hx isOpen_univ (mem_univ _) ((finite_singleton x).subset hs))
  obtain ⟨g, hg, hgy, hgx⟩ := CompletelyRegularSpace.completely_regular_isOpen y _
    (isOpen_compl_singleton (x := x)) (show y ∈ ({x} : Set X)ᶜ from hne)
  let r (p : X) : ℝ := g p
  have hr : Continuous r := continuous_subtypeVal.comp hg
  let U := {p | 2 / 3 < r p}
  let O := {p | r p < 1 / 3}
  have hu : IsOpen U := isOpen_lt continuous_const hr
  have ho : IsOpen O := isOpen_lt hr continuous_const
  have hxu : x ∈ U := by
    change 2 / 3 < (g x : ℝ)
    rw [show g x = 1 from hgx (not_not.mpr rfl)]
    norm_num
  have hyo : y ∈ O := by
    change (g y : ℝ) < 1 / 3
    rw [hgy]
    norm_num
  have hxu' : x ∈ closure (A ∩ U) := hu.closure_inter ⟨hx.1, hxu⟩
  have hi : (A ∩ U).Infinite := fun hf ↦ hx.2
    (show x ∈ A ∩ U from hf.isClosed.closure_eq ▸ hxu').1
  have : Infinite (A ∩ U : Set X) := hi.to_subtype
  have : Countable (A ∩ U : Set X) := (hc.mono inter_subset_left).to_subtype
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := (A ∩ U : Set X))
  let z (n : ℕ) := (e n).val
  have hz : range z = A ∩ U := by
    ext a
    exact ⟨by rintro ⟨n, rfl⟩; exact (e n).property,
      fun ha ↦ ⟨e.symm ⟨a, ha⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩⟩
  have hnon (p) (hp : p ∈ (closure A \ A) ∩ O) (V) (hv : IsOpen V) (hpv : p ∈ V) :
      V.Infinite := (many h hc hp.1 hv hpv).mono inter_subset_right
  obtain ⟨W, hw, hd⟩ := columns _ (many h hc hy.1 ho hyo) hnon ho inter_subset_right
  obtain ⟨v, hv, hvw, B, hb, hbd⟩ :=
    sample W (fun i ↦ (hw i).1) (fun i ↦ (hw i).2.1) hd
  let a n i := v (.inl (n, i))
  let b n i := v (.inr (n, i))
  have eq : dispatch a b = v := by funext i; cases i <;> rfl
  have hvo (i) : r (v i) < 1 / 3 := (hw _).2.2 (hvw i)
  have hzu (n) : 2 / 3 < r (z n) := (e n).property.2
  refine ⟨⟨a, b, z, Subtype.val_injective.comp e.injective, ⟨x, hz.symm ▸ hxu', ?_⟩,
    ?_, eq.symm ▸ hv, ?_, ?_⟩⟩
  · rw [hz]
    exact fun hm ↦ hx.2 hm.1
  · let c (p : X) := max 0 (min 1 (3 * r p - 1))
    have hzero (i) : c (v i) = 0 := max_eq_left ((min_le_right _ _).trans (by linarith [hvo i]))
    refine ⟨c, by unfold c; fun_prop, fun _ _ ↦ ⟨hzero _, hzero _⟩, fun n ↦ ?_⟩
    exact max_eq_right (le_min zero_le_one (by linarith [hzu n])) |>.trans
      (min_eq_left (by linarith [hzu n]))
  · rw [eq]
    refine ⟨B, ?_, hbd⟩
    rintro _ ⟨i, rfl⟩
    refine ⟨(hb i).1, (hb i).2.1, fun n hmem ↦ ?_⟩
    have hh : r (z n) < 1 / 3 := (hw _).2.2 ((hb i).2.2 hmem)
    linarith [hzu n]
  · intro F hF f
    obtain ⟨u, i, hu', hz'⟩ := vanish W hd F hF f
    refine ⟨u, hu', ?_⟩
    filter_upwards [eventually_ge_atTop i] with n hn
    exact ⟨i, hn, (hz' _ (hvw (.inl (n, i)))).trans (hz' _ (hvw (.inr (n, i)))).symm⟩

end TopologyByExample.OpenProblems.Resolved.CpSignals
