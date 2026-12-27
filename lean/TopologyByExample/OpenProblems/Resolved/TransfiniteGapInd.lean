/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapBorst
public import Mathlib.Order.Filter.Bases.Finite
import Mathlib.Tactic

/-!
# Lower bounds for transfinite inductive dimensions

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Opit2Ch57To70
open scoped Ordinal Function

variable {Y : Type} [TopologicalSpace Y]

private theorem extend [CompletelyNormalSpace Y] {K : Set Y} {U O : Fin 3 → Set Y}
    (ho : ∀ i, IsOpen (O i) ∧ O i ⊆ U i)
    (hd : Pairwise (fun i j ↦ Disjoint (K ∩ O i) (K ∩ O j))) :
    ∃ P : Set Y, Play U P ∧ K \ P ⊆ K \ ⋃ i, O i := by
  have hcl {i j : Fin 3} (h : i ≠ j) : Disjoint (closure (K ∩ O i)) (K ∩ O j) := by
    have hs : K ∩ O i ⊆ (O j)ᶜ := fun _ hx hj ↦ disjoint_left.mp (hd h) hx ⟨hx.1,hj⟩
    exact disjoint_left.mpr fun _ hx hy ↦ closure_minimal hs (ho j).1.isClosed_compl hx hy.2
  have hs : Pairwise (Disjoint on fun i ↦ 𝓝ˢ (K ∩ O i)) :=
    fun _ _ h ↦ completely_normal (hcl h) (hcl h.symm).symm
  obtain ⟨V,hv,hdis⟩ := hs.exists_mem_filter_basis_of_disjoint fun i ↦ hasBasis_nhdsSet _
  let W := fun i ↦ V i ∩ O i
  refine ⟨⋃₀ range W, play_sUnion ?_ ?_, ?_⟩
  · rintro _ ⟨i,rfl⟩
    exact ⟨(hv i).1.inter (ho i).1, i, inter_subset_right.trans (ho i).2⟩
  · rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ h
    exact (hdis (fun e ↦ h (congrArg W e))).mono inter_subset_left inter_subset_left
  · rintro x ⟨hx,hn⟩
    refine ⟨hx,fun h ↦ ?_⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp h
    exact hn (mem_sUnion.mpr ⟨_,⟨i,rfl⟩,(hv i).2 ⟨hx,hi⟩,hi⟩)

private def Respond (R : Ordinal.{0} → Set Y → Prop) : Prop :=
  ∀ β K, 0 < β → R β K → ∀ U, Valid U →
    ∃ P, Play U P ∧ ∃ γ < β, ∃ S, R γ S ∧ K \ P ⊆ S

private theorem exhaust {R : Ordinal.{0} → Set Y → Prop} (hz : ∀ K, R 0 K → K = ∅)
    (hr : Respond R) {n : ℕ} (W : Fin n → Fin 3 → Set Y) (hW : ∀ i, Valid (W i))
    {β : Ordinal.{0}} {K : Set Y} (hk : R β K) (hb : β ≤ n) :
    ∃ P : Fin n → Set Y, (∀ i, Play (W i) (P i)) ∧ K ⊆ ⋃ i, P i := by
  induction n generalizing β K with
  | zero =>
    have h : β = 0 := by simpa using hb
    subst β
    exact ⟨Fin.elim0,fun i ↦ Fin.elim0 i,by rw [hz K hk]; exact empty_subset _⟩
  | succ n ih =>
    rcases eq_or_lt_of_le (show 0 ≤ β from zero_le) with he|he
    · subst β
      exact ⟨fun _ ↦ ∅,fun _ ↦ ⟨isOpen_empty,fun _ ↦ 0,by simp⟩,
        by rw [hz K hk]; exact empty_subset _⟩
    obtain ⟨P,hp,γ,hγ,S,hs,hk'⟩ := hr _ _ he hk (W 0) (hW 0)
    have hg : γ ≤ n := Order.lt_add_one_iff.mp (by simpa using hγ.trans_le hb)
    obtain ⟨Q,hq,hcov⟩ := ih (fun i ↦ W i.succ) (fun i ↦ hW _) hs hg
    refine ⟨Fin.cons P Q, ?_, fun x hx ↦ ?_⟩
    · intro i
      cases i using Fin.cases with
      | zero => exact hp
      | succ i => exact hq i
    · by_cases h : x ∈ P
      · exact mem_iUnion.mpr ⟨0,h⟩
      obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov (hk' ⟨hx,h⟩))
      exact mem_iUnion.mpr ⟨i.succ,hi⟩

/-- The first two steps would leave only finitely many responses. -/
theorem Challenge.ind [CompletelyNormalSpace Y] (h : Challenge Y) :
    ¬ TransfiniteIndMLe 3 (ω + 1) Y := by
  rintro ⟨R,ht,hz,hr⟩
  rw [index_eq] at ht
  have hs : Respond R := by
    intro β K hb hk U hu
    obtain ⟨O,ho,hd,γ,hγ,he⟩ := hr β K hb hk U (fun _ ↦ ∅)
      (fun i ↦ ⟨hu.1 i,isClosed_empty,by simp⟩) (by rw [hu.2]; exact subset_univ _)
      (fun _ _ _ ↦ by simp)
    obtain ⟨P,hp,hsub⟩ := extend (fun i ↦ ⟨(ho i).1,(ho i).2.2⟩) hd
    exact ⟨P,hp,γ,hγ,_,he,hsub⟩
  obtain ⟨U,V,hu,hv,-,hw⟩ := h
  obtain ⟨P,hp,β,hb,K,hk,ha⟩ := hs _ _ (by positivity) ht U hu
  rcases eq_or_lt_of_le (show 0 ≤ β from zero_le) with e|hβ
  · subst β
    obtain ⟨_, -, -, -, h⟩ := hw 0
    obtain ⟨x,hx,-⟩ := h P ∅ Fin.elim0 hp ⟨isOpen_empty,fun _ ↦ 0,by simp⟩
      (fun i ↦ Fin.elim0 i)
    have := ha (show x ∈ univ \ P from ⟨trivial,fun h ↦ hx (.inl h)⟩)
    rw [hz K hk] at this
    exact this
  obtain ⟨Q,hq,γ,hγ,S,hs',hb'⟩ := hs _ _ hβ hk V hv
  obtain ⟨n,hn⟩ := Ordinal.lt_omega0.mp (hγ.trans_le (Order.lt_add_one_iff.mp hb))
  obtain ⟨W,hW,-,-,h⟩ := hw n
  obtain ⟨T,hT,hcov⟩ := exhaust hz hs W hW hs' hn.le
  obtain ⟨x,hx,hy⟩ := h P Q T hp hq hT
  have hm := ha (show x ∈ univ \ P from ⟨trivial,fun h ↦ hx (.inl h)⟩)
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov (hb' ⟨hm,fun h ↦ hx (.inr h)⟩))
  exact hy i hi

/-- The binary and ternary inductive dimensions need not agree. -/
theorem op4598 : ¬ FedorchukTransfiniteIndMStability := by
  intro h
  obtain ⟨Y,t,hc,hm,hu,hl⟩ := compactum
  let _ := metrizableSpaceMetric Y
  exact hl.ind ((h 2 le_rfl Y hc hm _).mp (ind_two hu))

/-- Large inductive dimension and the finite-cover inductive dimension can differ. -/
theorem op4463 : ¬ FedorchukTransfiniteIndEqIndInfty := by
  intro h
  obtain ⟨Y,t,hc,hm,hu,hl⟩ := compactum
  let _ := metrizableSpaceMetric Y
  obtain ⟨R,ht,hz,hr⟩ := (h Y hc hm _).mp (trInd hu)
  exact hl.ind ⟨R,ht,hz,fun β K hb hk ↦ hr β K hb hk 3⟩

end TopologyByExample.OpenProblems.Resolved.Gap
