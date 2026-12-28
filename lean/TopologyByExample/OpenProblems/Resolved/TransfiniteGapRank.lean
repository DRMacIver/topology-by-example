/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapBorst
import Mathlib.Tactic

/-!
# An upper bound on Borst's rank from bounded extensions

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Opit2Ch57To70
open scoped Ordinal

variable {L : Type}

/-- Extension lengths at a given set of letters. -/
def lengths (M : Set (Set L)) (s : Set L) : Set ℕ :=
  {n | ∃ t : Set L, t.Finite ∧ Disjoint s t ∧ s ∪ t ∈ M ∧ t.ncard = n}

/-- Bound the first two steps separately, then use the longest extension. -/
theorem rank_low {M : Set (Set L)}
    (h : ∀ s : Set L, s.Finite → 1 < s.ncard → BddAbove (lengths M s)) :
    BorstOrdLe M (ω + 1) := by
  classical
  let r (s : Set L) : Ordinal.{0} :=
    if s.ncard = 0 then ω + 1 else if s.ncard = 1 then ω else ↑(sSup (lengths M s))
  refine ⟨r, by simp [r], ?_, ?_⟩
  · rintro s hs ⟨t,ht,hn,hd,hm⟩
    unfold r
    split_ifs with h₀ h₁
    · positivity
    · exact Ordinal.omega0_pos
    · have e : t.ncard ∈ lengths M s := ⟨t,ht,hd,hm,rfl⟩
      exact_mod_cast ((ncard_pos ht).mpr hn).trans_le (le_csSup (h s hs (by omega)) e)
  · rintro s a hs ha ⟨t,ht,-,hd,hm⟩
    have he := ncard_insert_of_notMem ha hs
    rcases lt_trichotomy s.ncard 1 with hz|ho|hn
    · have : s.ncard = 0 := by omega
      unfold r
      rw [he,this]
      simp
    · unfold r
      rw [he,ho]
      norm_num
    · have e : t.ncard ∈ lengths M (insert a s) := ⟨t,ht,hd,hm,rfl⟩
      obtain ⟨u,hu,hdis,hmem,hcard⟩ :=
        Nat.sSup_mem (show (lengths M (insert a s)).Nonempty from ⟨_,e⟩)
          (h _ (hs.insert _) (by omega))
      have hau : a ∉ u := fun hx ↦ disjoint_left.mp hdis (mem_insert _ _) hx
      have e' : u.ncard + 1 ∈ lengths M s := by
        refine ⟨insert a u,hu.insert _,disjoint_left.mpr ?_,?_,ncard_insert_of_notMem hau hu⟩
        · rintro x hx (rfl|hy)
          · exact ha hx
          · exact disjoint_left.mp hdis (.inr hx) hy
        · rwa [union_insert, ← insert_union]
      have hh : sSup (lengths M (insert a s)) < sSup (lengths M s) :=
        hcard ▸ (show u.ncard < sSup (lengths M s) from le_csSup (h _ hs hn) e')
      unfold r
      rw [ite_eq_right (show (insert a s).ncard ≠ 0 by omega),
        ite_eq_right (show (insert a s).ncard ≠ 1 by omega),
        ite_eq_right (show s.ncard ≠ 0 by omega),ite_eq_right hn.ne']
      exact_mod_cast hh

variable {Y : Type} [TopologicalSpace Y]

/-- A pair of disjoint closed sets. -/
def Pair (A B : Set Y) := IsClosed A ∧ IsClosed B ∧ Disjoint A B

/-- An open expansion of a pair, with its two sides still disjoint. -/
def Expands (A B P Q : Set Y) := IsOpen P ∧ IsOpen Q ∧ A ⊆ P ∧ B ⊆ Q ∧ Disjoint P Q

/-- Extend a binary cut on a subset to disjoint open sets containing the whole
prescribed pair. -/
theorem expand [CompletelyNormalSpace Y] {A B K : Set Y} {r : Set Y → Prop}
    (hp : Pair A B) (hk : Step K r) :
    ∃ P Q T, Expands A B P Q ∧ r T ∧ K \ (P ∪ Q) ⊆ T := by
  obtain ⟨U,V,hu,hv,hc,h₀,h₁,hr⟩ := hk A B hp.1 hp.2.1 hp.2.2
  let S := A ∪ (K \ V)
  let T := B ∪ (K \ U)
  have hs : closure S ⊆ A ∪ U :=
    closure_minimal (union_subset_union_right _ (fun _ hx ↦ (hc hx.1).resolve_right hx.2))
      (hp.1.union hu)
  have ht : closure T ⊆ B ∪ V :=
    closure_minimal (union_subset_union_right _ (fun _ hx ↦ (hc hx.1).resolve_left hx.2))
      (hp.2.1.union hv)
  have hst : SeparatedNhds S T := by
    apply separatedNhds_iff_disjoint.mpr
    apply completely_normal
    · apply disjoint_left.mpr
      intro x hx hy
      rcases hs hx with ha|ha <;> rcases hy with hb|hb
      · exact disjoint_left.mp hp.2.2 ha hb
      · exact disjoint_left.mp h₁ ((hc hb.1).resolve_left hb.2) ha
      · exact disjoint_left.mp h₀ ha hb
      · exact hb.2 ha
    · apply disjoint_left.mpr
      intro x hx hy
      rcases hx with ha|ha <;> rcases ht hy with hb|hb
      · exact disjoint_left.mp hp.2.2 ha hb
      · exact disjoint_left.mp h₁ hb ha
      · exact disjoint_left.mp h₀ ((hc ha.1).resolve_right ha.2) hb
      · exact ha.2 hb
  obtain ⟨P,Q,hP,hQ,hs,ht,hd⟩ := hst
  exact ⟨_,_,_,⟨hP,hQ,subset_union_left.trans hs,subset_union_left.trans ht,hd⟩,hr,
    fun _ hx ↦ ⟨hx.1,by_contra fun hn ↦ hx.2 (.inr (ht (.inr ⟨hx.1,hn⟩))),
      by_contra fun hn ↦ hx.2 (.inl (hs (.inr ⟨hx.1,hn⟩)))⟩⟩

open ClosedUnions

/-- Open expansions for all letters which together cover the indicated set. -/
def Solves (A B : L → Set Y) (s : Set L) (K : Set Y) : Prop :=
  ∃ P Q : L → Set Y, (∀ i ∈ s, Expands (A i) (B i) (P i) (Q i)) ∧
    ∀ x ∈ K, ∃ i ∈ s, x ∈ P i ∪ Q i

variable {A B : L → Set Y} {s : Set L} {K T : Set Y}

private theorem prepend {a : L} (ha : a ∉ s) {P Q : Set Y}
    (h : Expands (A a) (B a) P Q) (hk : K \ (P ∪ Q) ⊆ T) (ht : Solves A B s T) :
    Solves A B (insert a s) K := by
  classical
  obtain ⟨U,V,hu,hv⟩ := ht
  refine ⟨fun i ↦ if i = a then P else U i, fun i ↦ if i = a then Q else V i, ?_, ?_⟩
  · rintro i (rfl|hi)
    · simpa using h
    · simpa [show i ≠ a from fun e ↦ ha (e ▸ hi)] using hu i hi
  · intro x hx
    by_cases hm : x ∈ P ∪ Q
    · exact ⟨a,.inl rfl,by simpa using hm⟩
    obtain ⟨i,hi,he⟩ := hv x (hk ⟨hx,hm⟩)
    exact ⟨i,.inr hi,by simpa [show i ≠ a from fun e ↦ ha (e ▸ hi)] using he⟩

private theorem solve_cut [CompletelyNormalSpace Y] (hs : s.Finite)
    (hp : ∀ i ∈ s, Pair (A i) (B i)) (hk : Cut s.ncard K) : Solves A B s K := by
  induction s, hs using Set.Finite.induction_on generalizing K with
  | empty =>
    rw [ncard_empty] at hk
    exact ⟨fun _ ↦ ∅, fun _ ↦ ∅, by simp, by rw [show K = ∅ from hk]; simp⟩
  | @insert a s ha hs ih =>
    rw [ncard_insert_of_notMem ha hs] at hk
    obtain ⟨P,Q,T,h,ht,hsub⟩ := expand (r := Cut s.ncard) (hp a (.inl rfl)) hk
    exact prepend ha h hsub (ih (fun i hi ↦ hp i (.inr hi)) ht)

/-- Any family consisting of pairs that admit no simultaneous solution
has rank at most ω + 1 when two cuts leave finite dimension. -/
theorem rank_pairs [CompletelyNormalSpace Y] {M : Set (Set L)}
    (h : Step (univ : Set Y) Limit)
    (hp : ∀ s ∈ M, (∀ i ∈ s, Pair (A i) (B i)) ∧ ¬ Solves A B s univ) :
    BorstOrdLe M (ω + 1) := by
  apply rank_low
  intro s hs hn
  obtain ⟨a,ha,b,hb,hab⟩ := (one_lt_ncard hs).mp hn
  rcases (lengths M s).eq_empty_or_nonempty with he|⟨_,t,-,-,ht,-⟩
  · rw [he]
    exact bddAbove_empty
  obtain ⟨P,Q,T,h₁,hl,hsub⟩ := expand ((hp _ ht).1 a (.inl ha)) h
  obtain ⟨U,V,K,h₂,⟨k,hk⟩,hsub'⟩ := expand ((hp _ ht).1 b (.inl hb)) hl
  use k
  rintro _ ⟨u,hu,hd,hm,rfl⟩
  by_contra! hku
  let w := (s ∪ u) \ {a,b}
  have hw : w.Finite := (hs.union hu).sdiff
  have hwu : u ⊆ w := by
    intro x hx
    refine ⟨.inr hx, ?_⟩
    rintro (rfl|rfl)
    · exact disjoint_left.mp hd ha hx
    · exact disjoint_left.mp hd hb hx
  have hkw := GeneralPosition.cut_le (hku.le.trans (ncard_le_ncard hwu hw)) hk
  have hsol := solve_cut hw (fun i hi ↦ (hp _ hm).1 i hi.1) hkw
  have e : s ∪ u = insert a (insert b w) := by
    ext x
    simp only [w,mem_union,mem_insert_iff,Set.mem_sdiff,mem_singleton_iff]
    grind
  apply (hp _ hm).2
  rw [e]
  exact prepend (by simp [w,hab]) h₁ hsub (prepend (by simp [w]) h₂ hsub' hsol)

end TopologyByExample.OpenProblems.Resolved.Gap
