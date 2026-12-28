/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
import TopologyByExample.OpenProblems.Resolved.FortPower
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# Hereditarily metacompact iterated function spaces

Suppose a Tychonoff space `Z` has an uncountable point-finite family of nonempty open sets. Choose
nonzero functions supported in these sets. The series
`∑ n, 2 ^ (-n) • f (h (n, x n))`, where `h` is an injection of pairs of indices into indices and
the infinite coordinates of `x` are left out, embeds the countable power of the one-point
compactification of a discrete space of cardinality `ℵ₁` in `C_p(Z)`. This power is not
hereditarily metacompact. So if `C_p(X)` and `C_p(C_p(X))` are hereditarily metacompact, then
point-finite open families in `C_p(X)` are countable, and `C_p(X)` is hereditarily Lindelöf.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.IteratedMetacompact

open FortPower

variable {Z : Type} [TopologicalSpace Z]

private theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem exists_pairing : ∃ h : ℕ × OmegaOne → OmegaOne, Function.Injective h := by
  have h : #(ℕ × OmegaOne) ≤ #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, mk_omegaOne, mk_nat]
    exact mul_le_of_le (aleph0_le_aleph 1) (aleph0_le_aleph 1) le_rfl
  obtain ⟨e⟩ := (le_def _ _).mp h
  exact ⟨e, e.injective⟩

/-- A sequence avoiding the countable sets attached to its earlier terms. -/
private theorem exists_free (S : OmegaOne → Set OmegaOne) (hS : ∀ a, (S a).Countable) :
    ∃ j : OmegaOne → OmegaOne, ∀ η ξ, η < ξ → j ξ ∉ S (j η) := by
  have hex (C : Set OmegaOne) : ∃ y, C.Countable → y ∉ C := by
    by_cases h : C.Countable
    · obtain ⟨y, hy⟩ := SetTheory.exists_notMem_omegaOne_of_countable h
      exact ⟨y, fun _ ↦ hy⟩
    · exact ⟨⊥, fun h' ↦ (h h').elim⟩
  choose G hG using hex
  let j : OmegaOne → OmegaOne := WellFounded.fix (wellFounded_lt (α := OmegaOne))
    fun ξ rec ↦ G (⋃ η : Iio ξ, S (rec η.val η.property))
  have hj (ξ : OmegaOne) : j ξ = G (⋃ η : Iio ξ, S (j η.val)) := WellFounded.fix_eq _ _ _
  refine ⟨j, fun η ξ h ↦ ?_⟩
  have hc : (⋃ η : Iio ξ, S (j η.val)).Countable := by
    have := (OmegaOne.countable_Iio ξ).to_subtype
    exact countable_iUnion fun η ↦ hS _
  rw [hj ξ]
  exact fun h' ↦ hG _ hc (mem_iUnion.mpr ⟨⟨η, h⟩, h'⟩)

/-- The data for the embedding: functions with point-finite supports and a triangular matrix of
values. -/
private structure Data (Z : Type) [TopologicalSpace Z] where
  f : OmegaOne → Z → ℝ
  cont : ∀ a, Continuous (f a)
  bound : ∀ a z, ‖f a z‖ ≤ 1
  finite : ∀ z, {a | f a z ≠ 0}.Finite
  z : OmegaOne → Z
  diag : ∀ a, f a (z a) ≠ 0
  upper : ∀ a b, a < b → f b (z a) = 0

private theorem exists_data [T35Space Z] (V : OmegaOne → Set Z) (hVo : ∀ a, IsOpen (V a))
    (hVn : ∀ a, (V a).Nonempty) (hVf : ∀ z, {a | z ∈ V a}.Finite) : Nonempty (Data Z) := by
  choose z hz using hVn
  have hf (a : OmegaOne) : ∃ f : Z → ℝ, Continuous f ∧ (∀ y, ‖f y‖ ≤ 1) ∧ f (z a) ≠ 0 ∧
      ∀ y, f y ≠ 0 → y ∈ V a := by
    obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular (z a) _
      (hVo a).isClosed_compl (not_not.mpr (hz a))
    refine ⟨fun y ↦ 1 - (f y : ℝ), by fun_prop, fun y ↦ ?_, by simp [h0], fun y hy ↦ ?_⟩
    · rw [Real.norm_eq_abs, abs_le]
      constructor <;> linarith [(f y).property.1, (f y).property.2]
    · by_contra hn
      have := h1 hn
      simp only [Pi.one_apply] at this
      exact hy (by simp [this])
  choose f hfc hfb hfz hfV using hf
  have hfin (y : Z) : {a | f a y ≠ 0}.Finite := (hVf y).subset fun a h ↦ hfV a y h
  obtain ⟨j, hj⟩ := exists_free (fun a ↦ {b | f b (z a) ≠ 0}) fun a ↦ (hfin _).countable
  have hinj : Function.Injective j := by
    intro η ξ h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact hj η ξ hlt (by rw [mem_ofPred_eq, h]; exact hfz _)
    · exact hj ξ η hlt (by rw [mem_ofPred_eq, h]; exact hfz _)
  exact ⟨{
    f := fun a ↦ f (j a)
    cont := fun a ↦ hfc _
    bound := fun a ↦ hfb _
    finite := fun y ↦ (hfin y).preimage hinj.injOn
    z := fun a ↦ z (j a)
    diag := fun a ↦ hfz _
    upper := fun a b h ↦ not_not.mp (hj a b h) }⟩

section Embedding

variable (d : Data Z) (h : ℕ × OmegaOne → OmegaOne)

/-- A term of the series. -/
private noncomputable def term (n : ℕ) (t : OnePoint T) (y : Z) : ℝ :=
  t.elim 0 fun a : T ↦ (1 / 2 : ℝ) ^ n * d.f (h (n, a)) y

private theorem term_infty (n : ℕ) (y : Z) : term d h n OnePoint.infty y = 0 := rfl

private theorem term_coe (n : ℕ) (a : T) (y : Z) :
    term d h n a y = (1 / 2 : ℝ) ^ n * d.f (h (n, a)) y := rfl

private theorem norm_term (n : ℕ) (t : OnePoint T) (y : Z) :
    ‖term d h n t y‖ ≤ (1 / 2 : ℝ) ^ n := by
  induction t using OnePoint.rec with
  | infty => rw [term_infty, norm_zero]; positivity
  | coe a =>
    rw [term_coe, norm_mul, norm_pow, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2)]
    exact mul_le_of_le_one_right (by positivity) (d.bound _ _)

private theorem continuous_term_left (n : ℕ) (t : OnePoint T) : Continuous (term d h n t) := by
  induction t using OnePoint.rec with
  | infty => exact continuous_const
  | coe a => exact continuous_const.mul (d.cont _)

variable {h}

private theorem continuous_term_right (hh : Function.Injective h) (n : ℕ) (y : Z) :
    Continuous fun t ↦ term d h n t y := by
  rw [OnePoint.continuous_iff]
  refine ⟨?_, continuous_of_discreteTopology⟩
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
  refine tendsto_const_nhds.congr' ?_
  have hfin : {a : T | d.f (h (n, a)) y ≠ 0}.Finite :=
    (d.finite y).preimage (hh.comp (Prod.mk_right_injective n)).injOn
  filter_upwards [hfin.compl_mem_cofinite] with a ha
  rw [term_infty, term_coe, not_not.mp ha, mul_zero]

private theorem summable_term (x : ℕ → OnePoint T) (y : Z) :
    Summable fun n ↦ term d h n (x n) y :=
  .of_norm_bounded summable_geometric_two fun n ↦ norm_term d h n _ y

/-- The embedding of the countable power. -/
private noncomputable def Phi (h : ℕ × OmegaOne → OmegaOne) (x : ℕ → OnePoint T) : CpSpace Z :=
  ⟨fun y ↦ ∑' n, term d h n (x n) y, continuous_tsum (fun n ↦ continuous_term_left d h n _)
    summable_geometric_two fun n y ↦ norm_term d h n _ y⟩

private theorem continuous_Phi (hh : Function.Injective h) : Continuous (Phi d h) := by
  refine Continuous.subtype_mk (continuous_pi fun y ↦ ?_) _
  exact continuous_tsum (fun n ↦ (continuous_term_right d hh n y).comp (continuous_apply n))
    summable_geometric_two fun n x ↦ norm_term d h n _ y

private theorem Phi_ne (hh : Function.Injective h) {x x' : ℕ → OnePoint T} {n : ℕ} {a : T}
    (h1 : x n = a) (h2 : x' n ≠ a)
    (hmin : ∀ m (b : T), (x m = b ∧ x' m ≠ b) ∨ (x' m = b ∧ x m ≠ b) → h (n, a) ≤ h (m, b)) :
    Phi d h x ≠ Phi d h x' := by
  intro he
  let y : Z := d.z (h (n, a))
  have hzero {m : ℕ} {b : T} (hb : (x m = b ∧ x' m ≠ b) ∨ (x' m = b ∧ x m ≠ b))
      (hne : (m, b) ≠ (n, a)) : term d h m b y = 0 := by
    rw [term_coe, d.upper _ _ (lt_of_le_of_ne (hmin m b hb) (hh.ne hne.symm)), mul_zero]
  have hother (m : ℕ) (hm : m ≠ n) : term d h m (x m) y = term d h m (x' m) y := by
    by_cases heq : x m = x' m
    · rw [heq]
    have hl : term d h m (x m) y = 0 := by
      by_cases hi : x m = OnePoint.infty
      · rw [hi, term_infty]
      · obtain ⟨b, hb⟩ := OnePoint.ne_infty_iff_exists.mp hi
        rw [← hb]
        exact hzero (Or.inl ⟨hb.symm, fun h ↦ heq (hb.symm.trans h.symm)⟩)
          fun h ↦ hm (Prod.ext_iff.mp h).1
    have hr : term d h m (x' m) y = 0 := by
      by_cases hi : x' m = OnePoint.infty
      · rw [hi, term_infty]
      · obtain ⟨b, hb⟩ := OnePoint.ne_infty_iff_exists.mp hi
        rw [← hb]
        exact hzero (Or.inr ⟨hb.symm, fun h ↦ heq (h.trans hb)⟩)
          fun h ↦ hm (Prod.ext_iff.mp h).1
    rw [hl, hr]
  have hn : term d h n (x' n) y = 0 := by
    by_cases hi : x' n = OnePoint.infty
    · rw [hi, term_infty]
    · obtain ⟨b, hb⟩ := OnePoint.ne_infty_iff_exists.mp hi
      rw [← hb]
      refine hzero (Or.inr ⟨hb.symm, fun h ↦ h2 ?_⟩) fun h ↦ h2 ?_
      · rw [← hb, ← h, h1]
      · rw [← hb, show b = a from (Prod.ext_iff.mp h).2]
  have hsum : ∑' m, (term d h m (x m) y - term d h m (x' m) y) = 0 := by
    rw [(summable_term d x y).tsum_sub (summable_term d x' y), sub_eq_zero]
    exact congrFun (congrArg Subtype.val he) y
  rw [tsum_eq_single n fun m hm ↦ sub_eq_zero.mpr (hother m hm), hn, sub_zero, h1, term_coe] at hsum
  exact mul_ne_zero (by positivity) (d.diag _) hsum

private theorem injective_Phi (hh : Function.Injective h) : Function.Injective (Phi d h) := by
  intro x x' he
  by_contra hne
  let D : Set OmegaOne := {c | ∃ m, ∃ b : T, h (m, b) = c ∧
    ((x m = b ∧ x' m ≠ b) ∨ (x' m = b ∧ x m ≠ b))}
  have hD : D.Nonempty := by
    obtain ⟨m, hm⟩ := Function.ne_iff.mp hne
    by_cases hi : x m = OnePoint.infty
    · obtain ⟨b, hb⟩ := OnePoint.ne_infty_iff_exists.mp (hi ▸ hm.symm)
      exact ⟨_, m, b, rfl, Or.inr ⟨hb.symm, by rw [hi]; exact OnePoint.infty_ne_coe b⟩⟩
    · obtain ⟨b, hb⟩ := OnePoint.ne_infty_iff_exists.mp hi
      exact ⟨_, m, b, rfl, Or.inl ⟨hb.symm, fun h ↦ hm (hb.symm.trans h.symm)⟩⟩
  obtain ⟨n, a, hc, hor⟩ := wellFounded_lt.min_mem D hD
  have hmin (m : ℕ) (b : T) (hb : (x m = b ∧ x' m ≠ b) ∨ (x' m = b ∧ x m ≠ b)) :
      h (n, a) ≤ h (m, b) := by
    rw [hc]
    exact not_lt.mp (wellFounded_lt.not_lt_min D ⟨m, b, rfl, hb⟩)
  rcases hor with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Phi_ne d hh h1 h2 hmin he
  · exact Phi_ne d hh h1 h2 (fun m b hb ↦ hmin m b hb.symm) he.symm

end Embedding

/-- If `C_p(Z)` is hereditarily metacompact, then `Z` has no uncountable point-finite family of
nonempty open sets. -/
private theorem no_family [T35Space Z] (hm : ∀ S : Set (CpSpace Z), MetacompactSpace S)
    (V : OmegaOne → Set Z) (hVo : ∀ a, IsOpen (V a)) (hVn : ∀ a, (V a).Nonempty)
    (hVf : ∀ z, {a | z ∈ V a}.Finite) : False := by
  obtain ⟨d⟩ := exists_data V hVo hVn hVf
  obtain ⟨h, hh⟩ := exists_pairing
  have : T2Space (CpSpace Z) := inferInstanceAs (T2Space {f : Z → ℝ // Continuous f})
  have he : IsEmbedding (Phi d h) :=
    ((continuous_Phi d hh).isClosedEmbedding (injective_Phi d hh)).isEmbedding
  exact not_metacompactSpace
    ((TopologyByExample.Homeomorph.metacompactSpace_iff (he.homeomorphImage S)).mpr (hm _))

/-- The iterated function spaces with their topologies. -/
private noncomputable def chain (X : Type) [t : TopologicalSpace X] :
    ℕ → (F : Type) × TopologicalSpace F
  | 0 => ⟨X, t⟩
  | n + 1 => ⟨@CpSpace (chain X n).1 (chain X n).2,
      @instTopologicalSpaceCpSpace (chain X n).1 (chain X n).2⟩

private theorem main (X : Type) [TopologicalSpace X]
    (h : ∀ (F : ℕ → Type) [∀ n, TopologicalSpace (F n)],
      TkachukCpOpenProblems.IsCpIterChain X F → ∀ n : ℕ, ∀ S : Set (F (n + 1)),
        MetacompactSpace ↥S) : HereditarilyLindelofSpace (CpSpace X) := by
  have h0 := @h (fun n ↦ (chain X n).1) (fun n ↦ (chain X n).2)
    ⟨⟨Homeomorph.refl X⟩, fun n ↦
      ⟨@Homeomorph.refl (chain X (n + 1)).1 (chain X (n + 1)).2⟩⟩
  have hm1 : ∀ S : Set (CpSpace X), MetacompactSpace S := h0 0
  have hm2 : ∀ S : Set (CpSpace (CpSpace X)), MetacompactSpace S := h0 1
  have : T35Space (CpSpace X) := inferInstanceAs (T35Space {f : X → ℝ // Continuous f})
  refine ⟨fun A _ ↦ isLindelof_of_countable_subcover fun {ι} U hU hA ↦ ?_⟩
  let Y : Set (CpSpace X) := ⋃ i, U i
  have hY : IsOpen Y := isOpen_iUnion hU
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := (hm1 Y).pointFinite_refinement
    (range fun i ↦ (Subtype.val ⁻¹' U i : Set Y))
    (by rintro _ ⟨i, rfl⟩; exact (hU i).preimage continuous_subtypeVal)
    (eq_univ_of_forall fun y ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp y.property
      exact mem_sUnion.mpr ⟨_, ⟨i, rfl⟩, hi⟩)
  let V' : Set (Set Y) := {v ∈ V | v.Nonempty}
  have hc : V'.Countable := by
    by_contra hc
    have h1 : #OmegaOne ≤ #V' := by
      rw [mk_omegaOne, ← succ_aleph0, Order.succ_le_iff, ← not_le, le_aleph0_iff_set_countable]
      exact hc
    obtain ⟨j⟩ := (le_def _ _).mp h1
    refine no_family hm2 (fun a ↦ Subtype.val '' (j a).val)
      (fun a ↦ hY.isOpenMap_subtypeVal _ (hVo _ (j a).property.1))
      (fun a ↦ (j a).property.2.image _) fun z ↦ ?_
    by_cases hz : z ∈ Y
    · refine ((hVf ⟨z, hz⟩).preimage
        (f := fun a ↦ (⟨(j a).val, (j a).property.1⟩ : V)) ?_).subset ?_
      · exact fun a _ b _ hab ↦ j.injective (Subtype.ext (Subtype.mk.inj hab))
      · rintro a ⟨y, hy, rfl⟩
        exact hy
    · refine Set.Finite.subset finite_empty ?_
      rintro a ⟨y, -, rfl⟩
      exact hz y.property
  have hi (v : Set Y) (hv : v ∈ V') : ∃ i, v ⊆ Subtype.val ⁻¹' U i := by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := hVU v hv.1
    exact ⟨i, h⟩
  rcases isEmpty_or_nonempty ι with he | he
  · exact ⟨∅, countable_empty, fun x hx ↦ (mem_iUnion.mp (hA hx)).elim fun i ↦ (he.false i).elim⟩
  choose! i hi using hi
  refine ⟨i '' V', hc.image i, fun x hx ↦ ?_⟩
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV.symm ▸ mem_univ (⟨x, hA hx⟩ : Y) : _ ∈ ⋃₀ V)
  exact mem_biUnion (mem_image_of_mem i ⟨hv, _, hxv⟩) (hi v ⟨hv, _, hxv⟩ hxv)

/-- TBE-OP-4155: if all iterated function spaces of a Tychonoff space are hereditarily metacompact,
then the function space is hereditarily Lindelöf. -/
public theorem op4155 :
    TkachukCpOpenProblems.IteratedCpHereditarilyMetacompactImpliesHereditarilyLindelof :=
  fun X _ _ h ↦ main X h

/-- TBE-OP-4393: the same for compact spaces. -/
public theorem op4393 :
    TkachukCpOpenProblems.CompactIteratedCpHereditarilyMetacompactImpliesHereditarilyLindelof :=
  fun X _ _ _ _ h ↦ main X h

end TopologyByExample.OpenProblems.Resolved.IteratedMetacompact
