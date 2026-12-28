/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapBorst
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import Mathlib.Data.List.Forall2
import Mathlib.Tactic

/-!
# Borst's dimension for lists of finite open covers

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open RecentProgress3Part1 ClosedUnions
open scoped Ordinal

variable {Y : Type} [TopologicalSpace Y]

/-- A subspace induction follows from the closed-cut hierarchy. -/
theorem subspace [NormalSpace Y] (hu : Step (univ : Set Y) Limit) :
    SubspaceTransfiniteLargeIndLe (ω + 1) (univ : Set Y) := by
  intro A h₀ hs
  suffices h : ∀ β, ∀ K : Set Y, IsClosed K → Level β K → K ∈ A β from
    h _ _ isClosed_univ (.last hu)
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro K hc hk
    rcases eq_or_lt_of_le (show 0 ≤ β from zero_le) with he|hb
    · subst β
      exact h₀ K ((cut_succ_iff hc).mp
        (GeneralPosition.cut_le (Nat.zero_le 1) (show Cut 0 K from hk.empty)))
    have hp := (step_iff hc (fun T ↦ ∃ γ < β, Level γ T)
      (fun _ _ ⟨γ,hγ,ht⟩ h ↦ ⟨γ,hγ,ht.mono h⟩)).mpr (hk.lower hb)
    apply hs
    intro F U hF hU hfu
    obtain ⟨V,hV,h₁,h₂,γ,hγ,hv⟩ := hp F U hF hU hfu
    exact ⟨V,hV,h₁,h₂,γ,hγ,ih γ hγ _ (hc.isClosedEmbedding_subtypeVal.isClosedMap _
      isClosed_frontier) hv⟩

private abbrev Cover := Finset (Set Y)

private abbrev Refine (U : Cover (Y := Y)) (W : Set (Set Y)) :=
  (∀ V ∈ W, IsOpen V ∧ ∃ T ∈ U, V ⊆ T) ∧ W.PairwiseDisjoint id

private def pack (U : Fin 3 → Set Y) : Cover (Y := Y) := by
  classical
  exact Finset.univ.image U

omit [TopologicalSpace Y] in
private theorem mem_pack (U : Fin 3 → Set Y) (T : Set Y) :
    T ∈ pack U ↔ ∃ i, U i = T := by classical simp [pack]

private theorem pack_valid {U : Fin 3 → Set Y} (hu : Valid U) :
    (∀ T ∈ pack U, IsOpen T) ∧ (⋃ T ∈ pack U, T) = univ := by
  constructor
  · intro T hT
    obtain ⟨i,rfl⟩ := (mem_pack U T).mp hT
    exact hu.1 _
  · apply eq_univ_of_forall
    intro x
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hu.2 x
    exact mem_iUnion₂.mpr ⟨_,(mem_pack _ _).mpr ⟨i,rfl⟩,hi⟩

private theorem pack_play {U : Fin 3 → Set Y} {W : Set (Set Y)}
    (h : Refine (pack U) W) : Play U (⋃₀ W) := by
  refine play_sUnion (fun V hv ↦ ?_) h.2
  obtain ⟨ho,T,ht,hv⟩ := h.1 V hv
  obtain ⟨i,rfl⟩ := (mem_pack _ _).mp ht
  exact ⟨ho,i,hv⟩

private theorem extract {U V : Fin 3 → Set Y} {n : ℕ} (W : Fin n → Fin 3 → Set Y)
    {L : List (Set (Set Y))}
    (h : List.Forall₂ Refine (List.ofFn (pack ∘ W) ++ [pack V, pack U]) L) :
    ∃ (P Q : Set Y) (R : Fin n → Set Y), Play U P ∧ Play V Q ∧ (∀ i, Play (W i) (R i)) ∧
      ∀ x ∈ ⋃ A ∈ L, ⋃₀ A, x ∈ P ∪ Q ∨ ∃ i, x ∈ R i := by
  induction n generalizing L with
  | zero =>
    simp only [List.ofFn_zero,List.nil_append] at h
    obtain ⟨Q,l,hq,hl,rfl⟩ := List.forall₂_cons_left_iff.mp h
    obtain ⟨P,ll,hp,hll,rfl⟩ := List.forall₂_cons_left_iff.mp hl
    cases hll
    refine ⟨_,_,Fin.elim0,pack_play hp,pack_play hq,fun i ↦ Fin.elim0 i,?_⟩
    intro x hx
    obtain ⟨A,hA,hxx⟩ := mem_iUnion₂.mp hx
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hA
    rcases hA with rfl|rfl
    · exact .inl (.inr hxx)
    · exact .inl (.inl hxx)
  | succ n ih =>
    rw [List.ofFn_succ, List.cons_append] at h
    obtain ⟨T,l,ht,hl,rfl⟩ := List.forall₂_cons_left_iff.mp h
    obtain ⟨P,Q,R,hp,hq,hr,hcov⟩ := ih (fun i ↦ W i.succ) hl
    refine ⟨P,Q,Fin.cons (⋃₀ T) R,hp,hq,?_,?_⟩
    · intro i
      cases i using Fin.cases with
      | zero => exact pack_play ht
      | succ i => exact hr i
    · intro x hx
      obtain ⟨A,hA,hxx⟩ := mem_iUnion₂.mp hx
      rcases List.mem_cons.mp hA with rfl|ha
      · exact .inr ⟨0,hxx⟩
      rcases hcov x (mem_iUnion₂.mpr ⟨_,ha,hxx⟩) with h|⟨i,hi⟩
      · exact .inl h
      · exact .inr ⟨i.succ,hi⟩

private theorem tail {a : Finset (Set Y)} {l : List (Finset (Set Y))}
    (h : IsBorstCEssential (a :: l)) : IsBorstCEssential l := by
  refine ⟨fun U hU ↦ h.1 U (List.mem_cons_of_mem _ hU), ?_⟩
  rintro ⟨R,hr,hc⟩
  refine h.2 ⟨∅ :: R,.cons (by simp) hr,eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨W,hw,hx⟩ := mem_iUnion₂.mp (show x ∈ ⋃ V ∈ R, ⋃₀ V by rw [hc]; trivial)
  exact mem_iUnion₂.mpr ⟨_,List.mem_cons_of_mem _ hw,hx⟩

private theorem suffix (t : List (Finset (Set Y))) {l : List (Finset (Set Y))}
    (h : IsBorstCEssential (t ++ l)) : IsBorstCEssential l := by
  induction t with
  | nil => exact h
  | cons a t ih => exact ih (tail h)

/-- The least family closed under the defining rule for the list rank. -/
inductive ListRank : Ordinal.{0} → List (Finset (Set Y)) → Prop
  /-- Each essential one-step extension is assigned a strictly smaller rank. -/
  | node {β ls} (r : Finset (Set Y) → Ordinal.{0})
      (hr : ∀ U, IsBorstCEssential (U :: ls) → r U < β)
      (step : ∀ U, IsBorstCEssential (U :: ls) → ListRank (r U) (U :: ls)) : ListRank β ls

private theorem ListRank.down {β : Ordinal.{0}} {l : List (Finset (Set Y))}
    (h : ListRank β l) {U} (hu : IsBorstCEssential (U :: l)) :
    ∃ γ < β, ListRank γ (U :: l) := by
  cases h with | node r hr hs => exact ⟨_,hr _ hu,hs _ hu⟩

private theorem size {β : Ordinal.{0}} {l t : List (Finset (Set Y))}
    (h : ListRank β l) (ht : IsBorstCEssential (t ++ l)) : (t.length : Ordinal.{0}) ≤ β := by
  induction t using List.reverseRecOn generalizing l β with
  | nil => simp
  | append_singleton t a ih =>
    rw [List.append_assoc, List.singleton_append] at ht
    obtain ⟨γ,hγ,hr⟩ := h.down (suffix t ht)
    rw [List.length_append,List.length_singleton,Nat.cast_add_one,Order.add_one_le_iff]
    exact (ih hr ht).trans_lt hγ

/-- The essential ternary extensions obstruct the list rank bound too. -/
theorem Challenge.borst (h : Challenge Y) : ¬ BorstTransfiniteDimCLe (ω + 1) Y := by
  obtain ⟨U,V,hu,hv,-,hw⟩ := h
  have he (n : ℕ) : ∃ l, List.length l = n ∧
      IsBorstCEssential (l ++ [pack V, pack U]) := by
    obtain ⟨W,hv',-,-,ht⟩ := hw n
    refine ⟨List.ofFn (pack ∘ W),List.length_ofFn,?_,?_⟩
    · intro A ha
      rcases List.mem_append.mp ha with h|h
      · obtain ⟨i,rfl⟩ := List.mem_ofFn.mp h
        exact pack_valid (hv' i)
      · simp only [List.mem_cons,List.not_mem_nil,or_false] at h
        rcases h with rfl|rfl
        · exact pack_valid hv
        · exact pack_valid hu
    · rintro ⟨L,hl,hc⟩
      obtain ⟨P,Q,R,hp,hq,hr,hcov⟩ := extract W hl
      obtain ⟨x,hx,hy⟩ := ht P Q R hp hq hr
      exact (hcov x (by rw [hc]; trivial)).elim hx (fun ⟨i,hi⟩ ↦ hy i hi)
  intro hb
  obtain ⟨l,-,hl⟩ := he 0
  have h₂ := suffix l hl
  have h₁ := tail h₂
  have h' : ListRank (ω + 1) ([] : List (Finset (Set Y))) :=
    hb (fun β ↦ {l | ListRank β l}) (by
      intro β l hs
      choose! r hr h using hs
      exact .node r hr h)
  obtain ⟨β,hβ,hr⟩ := h'.down h₁
  obtain ⟨γ,hγ,hg⟩ := hr.down h₂
  obtain ⟨k,hk⟩ := Ordinal.lt_omega0.mp (hγ.trans_le (Order.lt_add_one_iff.mp hβ))
  obtain ⟨t,ht,he'⟩ := he (k+1)
  have hh := (size hg he').trans hk.le
  rw [ht] at hh
  exact Nat.not_succ_le_self k (by exact_mod_cast hh)

/-- Borst's covering dimension can exceed transfinite large inductive dimension. -/
theorem op2944 : ¬ BorstTransfiniteDimCLeTransfiniteLargeInd := by
  intro h
  obtain ⟨Y,t,hc,hm,hu,hl⟩ := compactum
  let _ := metrizableSpaceMetric Y
  exact hl.borst (h Y _ inferInstance hm (subspace hu))

end TopologyByExample.OpenProblems.Resolved.Gap
