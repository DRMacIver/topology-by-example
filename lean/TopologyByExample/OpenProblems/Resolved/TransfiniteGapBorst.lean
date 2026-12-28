/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapLevels
import Mathlib.Tactic

/-!
# Lower bounds for ranks of finite sets of covers

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Opit2Ch57To70
open scoped Ordinal

variable {L : Type} {M : Set (Set L)}

/-- Nonempty extensions in the tree for Borst's rank. -/
def Extends (M : Set (Set L)) (s : Set L) :=
  ∃ t : Set L, t.Finite ∧ t.Nonempty ∧ Disjoint s t ∧ s ∪ t ∈ M

private theorem rank_card {r : Set L → Ordinal.{0}}
    (hp : ∀ s : Set L, s.Finite → Extends M s → 0 < r s)
    (hd : ∀ (s : Set L) (a : L), s.Finite → a ∉ s → Extends M (insert a s) →
      r (insert a s) < r s) {s t : Set L} (hs : s.Finite) (ht : t.Finite)
    (h : Disjoint s t) (hm : s ∪ t ∈ M) : (t.ncard : Ordinal.{0}) ≤ r s := by
  induction t, ht using Set.Finite.induction_on generalizing s with
  | empty => simp
  | @insert a t ha ht ih =>
    rw [ncard_insert_of_notMem ha ht, Nat.cast_add_one, Order.add_one_le_iff]
    have h' : a ∉ s := fun h' ↦ disjoint_left.mp h h' (mem_insert _ _)
    rcases t.eq_empty_or_nonempty with rfl|hne
    · simpa using hp s hs ⟨_,ht.insert a,insert_nonempty _ _,h,hm⟩
    have hd' : Disjoint (insert a s) t := by
      apply disjoint_left.mpr
      rintro _ (rfl|hx) ht'
      · exact ha ht'
      · exact disjoint_left.mp h hx (.inr ht')
    rw [union_insert, ← insert_union] at hm
    exact (ih (hs.insert _) hd' hm).trans_lt (hd s a hs h' ⟨_,ht,hne,hd',hm⟩)

/-- Two fixed letters allowing arbitrarily long extensions force rank above ω + 1. -/
theorem rank_high {a b : L} (hab : a ≠ b)
    (h : ∀ n : ℕ, ∃ t : Set L, t.Finite ∧ t.ncard = n ∧ Disjoint {b,a} t ∧ {b,a} ∪ t ∈ M) :
    ¬ BorstOrdLe M (ω + 1) := by
  rintro ⟨r,hr,hp,hd⟩
  obtain ⟨t,ht,he,hdis,hm⟩ := h 1
  have hn : t.Nonempty := (ncard_pos ht).mp (by omega)
  have h₁ : r {a} < r ∅ := by
    rw [show ({a} : Set L) = insert a ∅ by simp]
    refine hd ∅ a finite_empty (notMem_empty _) ⟨insert b t,ht.insert b,
      insert_nonempty _ _,?_,?_⟩
    · rw [show insert a (∅ : Set L) = {a} by simp]
      exact disjoint_singleton_left.mpr fun ha ↦ ha.elim hab
        (fun hx ↦ disjoint_left.mp hdis (by simp) hx)
    · rw [insert_union, singleton_union] at hm
      simpa using hm
  have h₂ := hd {a} b (finite_singleton _) (by simpa using hab.symm)
    ⟨t,ht,hn,hdis,hm⟩
  obtain ⟨k,hk⟩ := Ordinal.lt_omega0.mp (h₂.trans_le (Order.lt_add_one_iff.mp (h₁.trans_le hr)))
  obtain ⟨s,hs,he,hdis,hm⟩ := h (k + 1)
  have hh := rank_card hp hd ((finite_singleton a).insert b) hs hdis hm
  rw [he] at hh
  exact (Nat.not_succ_le_self k) (by exact_mod_cast (hh.trans hk.le))

variable {Y : Type} [TopologicalSpace Y]

/-- Combine a family of pairwise disjoint open refinements into one labeled region. -/
theorem play_sUnion {U : Fin 3 → Set Y} {W : Set (Set Y)}
    (hw : ∀ V ∈ W, IsOpen V ∧ ∃ i, V ⊆ U i) (hd : W.PairwiseDisjoint id) :
    Play U (⋃₀ W) := by
  classical
  choose! r hr using fun V h ↦ (hw V h).2
  let g (x : Y) := if hx : x ∈ ⋃₀ W then r (mem_sUnion.mp hx).choose else 0
  have he : ∀ V ∈ W, ∀ x ∈ V, g x = r V := by
    intro V hv x hx
    have h : x ∈ ⋃₀ W := mem_sUnion_of_mem hx hv
    unfold g
    rw [dite_eq_left h]
    have hm := (mem_sUnion.mp h).choose_spec
    exact congrArg r (by_contra fun e ↦ disjoint_left.mp (hd hm.1 hv e) hm.2 hx)
  refine ⟨isOpen_sUnion fun V hv ↦ (hw V hv).1, g, ?_⟩
  intro p hp
  obtain ⟨V, hv, hm⟩ := mem_sUnion.mp hp
  rw [he V hv p hm]
  exact ⟨hr V hv hm, Eventually.mono ((hw V hv).1.mem_nhds hm) (he V hv)⟩

/-- The argument applies to every faithful coding of ternary covers. -/
theorem Challenge.high (h : Challenge Y) (c : (Fin 3 → Set Y) → L)
    (hc : Function.Injective c) (D : L → Set (Set Y))
    (he : ∀ U, D (c U) = range U) (v : L → Prop) (hv : ∀ U, Valid U → v (c U)) :
    ¬ BorstOrdLe {s : Set L | s.Finite ∧ s.Nonempty ∧ (∀ u ∈ s, v u) ∧
      IsEssentialCoverFamily (fun u : s ↦ D u.val)} (ω + 1) := by
  obtain ⟨U,V,hu,hv',hne,hW⟩ := h
  apply rank_high (show c U ≠ c V from hc.ne hne)
  intro n
  obtain ⟨W,hw,hi,hn,ht⟩ := hW n
  let t := range (c ∘ W)
  let s := ({c V,c U} : Set L) ∪ t
  have ha : c U ∈ s := .inl (.inr rfl)
  have hb : c V ∈ s := .inl (.inl rfl)
  have hd (i) : c (W i) ∈ s := .inr ⟨i,rfl⟩
  refine ⟨t,finite_range _,by rw [ncard_range_of_injective (hc.comp hi), Nat.card_fin],
    ?_, ((finite_singleton _).insert _).union (finite_range _), ⟨_,ha⟩, ?_, ?_⟩
  · apply disjoint_left.mpr
    rintro _ h ⟨i,rfl⟩
    exact h.elim (fun e ↦ (hn i).2 (hc e)) (fun e ↦ (hn i).1 (hc e))
  · rintro _ ((rfl|rfl)|⟨i,rfl⟩)
    · exact hv _ hv'
    · exact hv _ hu
    · exact hv _ (hw i)
  · rintro ⟨R,hR,hcov⟩
    have hp (A : Fin 3 → Set Y) (hA : c A ∈ s) : Play A (⋃₀ R ⟨_,hA⟩) := by
      obtain ⟨ho,hd⟩ := hR ⟨_,hA⟩
      refine play_sUnion (fun T hT ↦ ?_) hd
      obtain ⟨ht,S,hS,hsub⟩ := ho T hT
      change S ∈ D (c A) at hS
      rw [he] at hS
      obtain ⟨i,rfl⟩ := hS
      exact ⟨ht,i,hsub⟩
    obtain ⟨x,hx,hy⟩ := ht _ _ _ (hp U ha) (hp V hb) (fun i ↦ hp (W i) (hd i))
    obtain ⟨⟨w,hw⟩,h⟩ := iUnion_eq_univ_iff.mp hcov x
    rcases hw with ((rfl|rfl)|⟨i,rfl⟩)
    · exact hx (.inr h)
    · exact hx (.inl h)
    · exact hy i h

/-- A variable-arity rank bound fails already on the arity-three subfamily. -/
theorem Challenge.infinity (h : Challenge Y) : ¬ TransfiniteDimInftyLe (ω + 1) Y :=
  h.high (Sigma.mk (β := fun k : ℕ ↦ Fin k → Set Y) 3) sigma_mk_injective
    (fun u : Σ k : ℕ, Fin k → Set Y ↦ range u.snd) (fun _ ↦ rfl)
    (fun u ↦ (∀ i, IsOpen (u.snd i)) ∧ ⋃ i, u.snd i = univ) (fun _ h ↦ h)

/-- Repeating the first open set allows any larger arity. -/
theorem Challenge.dim (h : Challenge Y) {m : ℕ} (hm : 3 ≤ m) :
    ¬ TransfiniteDimMLe m (ω + 1) Y := by
  let p : Fin m → Fin 3 := fun i ↦ if h : i.val < 3 then ⟨i.val,h⟩ else 0
  have hp : Function.Surjective p := fun i ↦ ⟨i.castLE hm, by simp [p, i.isLt]⟩
  apply h.high (fun U ↦ U ∘ p) (fun U V he ↦ funext fun j ↦ by
    obtain ⟨i,rfl⟩ := hp j
    exact congrFun he i) (fun u ↦ range u) (fun _ ↦ hp.range_comp _)
    (fun u ↦ (∀ i, IsOpen (u i)) ∧ ⋃ i, u i = univ)
  intro U hu
  refine ⟨fun i ↦ hu.1 _, iUnion_eq_univ_iff.mpr fun x ↦ ?_⟩
  obtain ⟨j,hj⟩ := iUnion_eq_univ_iff.mp hu.2 x
  obtain ⟨i,rfl⟩ := hp j
  exact ⟨i,hj⟩

/-- The variable-arity covering rank can exceed large inductive dimension. -/
theorem op4222 : ¬ FedorchukTransfiniteDimInftyLeTrInd := by
  intro h
  obtain ⟨Y,t,hc,hm,hu,hl⟩ := compactum
  exact hl.infinity (h Y _ hc hm (trInd hu))

/-- No fixed arity at least three gives the proposed universal upper bound. -/
theorem op4594 : ¬ FedorchukTransfiniteDimMLeTrInd := by
  rintro ⟨m,h₃,h⟩
  obtain ⟨Y,t,hc,hm,hu,hl⟩ := compactum
  exact hl.dim h₃ (h Y _ hc hm (trInd hu))

end TopologyByExample.OpenProblems.Resolved.Gap
