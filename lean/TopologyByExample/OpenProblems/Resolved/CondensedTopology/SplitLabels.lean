/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitKnaster
public import TopologyByExample.Forcing.Combinatorics.ClubRegular
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Finite labels and the Knaster property at larger regular cardinals

Consider a family of finite partial functions with values in the natural
numbers indexed by a regular uncountable cardinal. Either a maximal family
agreeing on overlaps is cofinal, or some coordinate of an earlier function
occurs with a fixed value cofinally often. In the second case we remove
that coordinate and repeat.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OpenSplit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ F f : ZFSet.{u}}

private def Unbounded (κ A : ZFSet.{u}) : Prop := ∀ i ∈ κ, ∃ j ∈ A, i ∈ j

private theorem fibre {A I : ZFSet.{u}} (hκ : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (hA : A ∈ V) (hAs : A ⊆ κ) (hu : Unbounded κ A)
    (hI : I ∈ V) (hs : ∃ μ ∈ κ, HasInjectionIn V I μ)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R)
    (h : ∀ i ∈ A, ∃ a ∈ I, R a i) :
    ∃ a ∈ I, ∃ B ∈ V, B ⊆ A ∧ Unbounded κ B ∧ ∀ i ∈ B, R a i := by
  by_contra! hn
  have hex (a) (ha : a ∈ I) : ∃ b ∈ κ, ∀ i ∈ A, R a i → b ∉ i := by
    have ham := trans hI ha
    have hB : ZFSet.sep (R a) A ∈ V := sep_mem_of_definable (by zfdef [hd]) hA
    have hh : ¬ Unbounded κ (ZFSet.sep (R a) A) :=
      fun hh ↦ by
        obtain ⟨i, hi, hnot⟩ := hn a ha _ hB ZFSet.sep_subset hh
        exact hnot (ZFSet.mem_sep.1 hi).2
    unfold Unbounded at hh
    push Not at hh
    obtain ⟨b, hb, h'⟩ := hh
    exact ⟨b, hb, fun i hi hy ↦ h' i (ZFSet.mem_sep.2 ⟨hi, hy⟩)⟩
  obtain ⟨b, hb, h'⟩ := exists_bound_of_regular hκ hr hI hs
    (R := fun a b ↦ ∀ i ∈ A, R a i → b ∉ i) (by zfdef [hd]) hex
  obtain ⟨i, hi, hbi⟩ := hu b hb
  obtain ⟨a, ha, hai⟩ := h i hi
  obtain ⟨c, hcb, hc⟩ := h' a ha
  exact hc i hi hai ((hr.1.1.1.mem (hAs hi)).mem_trans hcb hbi)

private def agree (F f R i j : ZFSet.{u}) :=
  ∀ x ∈ dom (apply F (apply f i)), x ∈ dom (apply F (apply f j)) → x ∉ R →
    apply (apply F (apply f i)) x = apply (apply F (apply f j)) x

private theorem thin (hκ : κ ∈ V) (hr : IsRegularUncountableIn V κ)
    (hF : F ∈ V) (hf : f ∈ V)
    (hv : ∀ i ∈ κ, ∀ x ∈ dom (apply F (apply f i)), apply (apply F (apply f i)) x ∈ ZFSet.omega)
    (k : ℕ) :
    ∀ {A R : ZFSet.{u}}, A ∈ V → A ⊆ κ → Unbounded κ A → R ∈ V →
      (∀ i ∈ A, HasBijectionIn V (zfNat k) (dom (apply F (apply f i)) \ R)) →
      ∃ B ∈ V, B ⊆ A ∧ Unbounded κ B ∧ ∀ i ∈ B, ∀ j ∈ B, agree F f R i j := by
  let D (i) := dom (apply F (apply f i))
  have hD {i} (hi : i ∈ κ) : D i ∈ V := dom_mem (apply_mem hF (apply_mem hf (trans hκ hi)))
  induction k with
  | zero =>
    intro A R hA _ hu _ h
    refine ⟨A, hA, subset_rfl, hu, fun i hi _ _ x hx _ hxr ↦ ?_⟩
    obtain ⟨_, -, -, hp⟩ := h i hi
    obtain ⟨m, hm, -⟩ := hp.2 x (ZFSet.mem_sdiff.2 ⟨hx, hxr⟩)
    exact (ZFSet.notMem_empty m hm).elim
  | succ k ih =>
    intro A R hA has hu hR h
    obtain ⟨B, hB, -, hbs, hgood, hmax⟩ :=
      exists_maximal_pairwise hA (empty_mem V) (R := agree F f R)
        (by unfold agree; zfdef) (fun i j hij x hx hx' hxr ↦ (hij x hx' hx hxr).symm)
        (ZFSet.empty_subset _) (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
    by_cases hb : Unbounded κ B
    · refine ⟨B, hB, hbs, hb, fun i hi j hj ↦ ?_⟩
      by_cases he : i = j
      · subst j
        exact fun _ _ _ _ ↦ rfl
      exact hgood i hi j hj he
    unfold Unbounded at hb
    push Not at hb
    obtain ⟨b, hb, hbound⟩ := hb
    have ho := hr.1.1.1
    have hb' := (isLimitOrdinal_of_isCardinalIn hκ hr.1.1 hr.1.2.1).2.2 _ hb
    have hsmall : ∃ μ ∈ κ, HasInjectionIn V B μ := by
      refine ⟨_, hb', hasInjectionIn_of_subset hB fun i hi ↦ ?_⟩
      rcases (ho.mem (has (hbs hi))).mem_trichotomous (ho.mem hb) with h | rfl | h
      · exact ZFSet.mem_insert_of_mem _ h
      · exact ZFSet.mem_insert _ _
      · exact (hbound i hi h).elim
    have inter (i) (hi : i ∈ A) : ∃ j ∈ B, ∃ x ∈ D j, x ∉ R ∧ x ∈ D i := by
      rcases hmax i hi with h' | ⟨j, hj, h'⟩
      · obtain ⟨_, -, hg, -⟩ := h i hi
        obtain ⟨hx, hxr⟩ := ZFSet.mem_sdiff.1
          (apply_mem_codomain hg.1 (zfNat_mem_iff.2 k.succ_pos))
        exact ⟨i, h', _, hx, hxr, hx⟩
      unfold agree at h'
      push Not at h'
      obtain ⟨x, hx, hxj, hxr, -⟩ := h'
      exact ⟨j, hj, x, hxj, hxr, hx⟩
    obtain ⟨j, hj, C, hC, hcs, hcu, hcommon⟩ := fibre hκ hr hA has hu hB hsmall
      (R := fun j i ↦ ∃ x ∈ D j, x ∉ R ∧ x ∈ D i) (by unfold D; zfdef) inter
    have hd := sdiff_mem (hD (has (hbs hj))) hR
    obtain ⟨x, hx, E, hE, hes, heu, hxE⟩ :=
      fibre hκ hr hC (fun _ h ↦ has (hcs h)) hcu hd
        ⟨_, hr.2, isCountableIn_of_isFiniteIn hd ⟨k + 1, h j (hbs hj)⟩⟩
        (R := fun x i ↦ x ∈ D i) (by unfold D; zfdef) fun i hi ↦ by
          obtain ⟨x, hx, hxr, hxi⟩ := hcommon i hi
          exact ⟨x, ZFSet.mem_sdiff.2 ⟨hx, hxr⟩, hxi⟩
    have hxm := trans hd hx
    obtain ⟨n, -, L, hL, hls, hlu, he⟩ :=
      fibre hκ hr hE (fun _ h ↦ has (hcs (hes h))) heu omega_mem
        ⟨_, hr.2, hasInjectionIn_refl omega_mem⟩
        (R := fun n i ↦ apply (apply F (apply f i)) x = n) (by zfdef)
        fun i hi ↦ ⟨_, hv i (has (hcs (hes hi))) x (hxE i hi), rfl⟩
    have hla : L ⊆ A := fun _ hi ↦ hcs (hes (hls hi))
    obtain ⟨Y, hY, hys, hyu, hya⟩ := ih hL (fun _ hi ↦ has (hla hi)) hlu (insert_mem hxm hR)
      fun i hi ↦ by
        have heq : D i \ insert x R = (D i \ R) \ {x} := ZFSet.ext fun z ↦ by
          simp only [ZFSet.mem_sdiff, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
          tauto
        exact heq ▸ hasBijectionIn_sdiff_singleton (sdiff_mem (hD (has (hla hi))) hR)
          (ZFSet.mem_sdiff.2 ⟨hxE i (hls hi), (ZFSet.mem_sdiff.1 hx).2⟩) (h i (hla hi))
    refine ⟨Y, hY, fun _ hy ↦ hla (hys hy), hyu, fun i hi j hj z hzi hzj hzr ↦ ?_⟩
    by_cases hzx : z = x
    · subst z
      exact (he i (hys hi)).trans (he j (hys hj)).symm
    exact hya i hi j hj z hzi hzj (fun h ↦ hzr ((ZFSet.mem_insert_iff.1 h).resolve_left hzx))

/-- A sufficient hypothesis for the Knaster property of every regular
uncountable length. A label is a finite partial function with natural
number values. Agreement on overlaps suffices for compatibility. -/
structure FiniteLabels (P : ForcingPoset V) (F : ZFSet.{u}) : Prop where
  /-- The assignment is in the ground model. -/
  mem : F ∈ V
  /-- Each condition has only finitely many labels. -/
  finite : ∀ p ∈ P.P, IsFiniteIn V (dom (apply F p))
  /-- The labels are natural numbers. -/
  natural : ∀ p ∈ P.P, ∀ x ∈ dom (apply F p), apply (apply F p) x ∈ ZFSet.omega
  /-- Two conditions with consistent labels are compatible. -/
  linked : ∀ p ∈ P.P, ∀ q ∈ P.P, (∀ x ∈ dom (apply F p), x ∈ dom (apply F q) →
    apply (apply F p) x = apply (apply F q) x) → P.Compat p q

/-- The finite label argument works at each regular uncountable length. -/
theorem FiniteLabels.knaster {P : ForcingPoset V} (hl : FiniteLabels P F)
    (hκ : κ ∈ V) (hr : IsRegularUncountableIn V κ) : CofinalKnaster P κ := by
  intro f hf hff
  have hF := hl.mem
  have hu : Unbounded κ κ := fun i hi ↦
    ⟨_, (isLimitOrdinal_of_isCardinalIn hκ hr.1.1 hr.1.2.1).2.2 _ hi, ZFSet.mem_insert _ _⟩
  obtain ⟨n, hn, A, hA, has, hau, he⟩ := fibre hκ hr hκ subset_rfl hu omega_mem
    ⟨_, hr.2, hasInjectionIn_refl omega_mem⟩
    (R := fun n i ↦ HasBijectionIn V n (dom (apply F (apply f i))))
    (by have hb := definable_hasBijectionIn (V := V); zfdef [hb]) fun i hi ↦ by
      obtain ⟨k, hk⟩ := hl.finite _ (apply_mem_codomain hff hi)
      exact ⟨_, zfNat_mem_omega k, hk⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.1 hn
  obtain ⟨B, hB, hbs, hbu, h⟩ := thin hκ hr hF hf
    (fun _ hi ↦ hl.natural _ (apply_mem_codomain hff hi)) k hA has hau (empty_mem V)
      fun i hi ↦ by
        have h0 (x : ZFSet.{u}) : x \ ∅ = x := ZFSet.ext fun _ ↦ by simp
        rw [h0]
        exact he i hi
  refine ⟨B, hB, fun _ hi ↦ has (hbs hi), hbu, fun i hi j hj ↦ ?_⟩
  exact hl.linked _ (apply_mem_codomain hff (has (hbs hi))) _
    (apply_mem_codomain hff (has (hbs hj)))
    fun x hxi hxj ↦ h i hi j hj x hxi hxj (ZFSet.notMem_empty x)

/-- Transfer to any larger cut by restricting the list to a cofinal
increasing map in the ground model. -/
theorem CofinalKnaster.reindex {P : ForcingPoset V} (hk : CofinalKnaster P κ)
    (hκ : κ ∈ V) {δ d : ZFSet.{u}} (hδ : δ ∈ V) (ho : ZFSet.IsOrdinal δ)
    (hd : d ∈ V) (hdf : ZFSet.IsFunc κ δ d)
    (hm : ∀ i ∈ κ, ∀ j ∈ κ, i ∈ j → apply d i ∈ apply d j)
    (hu : ∀ i ∈ δ, ∃ j ∈ κ, i ∈ apply d j) : CofinalKnaster P δ := by
  intro f hf hff
  obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hκ P.P_mem
    (P := fun i p ↦ p = apply f (apply d i)) (by zfdef) fun i hi ↦
      ⟨_, apply_mem_codomain hff (apply_mem_codomain hdf hi), rfl⟩
  obtain ⟨B, hB, hbs, hbu, hc⟩ := hk g hg hgf
  let A := ZFSet.sep (fun i ↦ ∃ j ∈ B, i = apply d j) δ
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) hδ
  refine ⟨A, hA, ZFSet.sep_subset, fun i hi ↦ ?_, fun i hi j hj ↦ ?_⟩
  · obtain ⟨j, hj, hij⟩ := hu i hi
    obtain ⟨k, hk, hjk⟩ := hbu j hj
    have hkd := apply_mem_codomain hdf (hbs hk)
    exact ⟨_, ZFSet.mem_sep.2 ⟨hkd, k, hk, rfl⟩,
      (ho.mem hkd).mem_trans hij (hm j hj k (hbs hk) hjk)⟩
  obtain ⟨-, a, ha, rfl⟩ := ZFSet.mem_sep.1 hi
  obtain ⟨-, b, hb, rfl⟩ := ZFSet.mem_sep.1 hj
  rw [← he a (hbs ha), ← he b (hbs hb)]
  exact hc a ha b hb

end TopologyByExample.Forcing.OpenSplit
