/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.SparseTwin032
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.SparseTwin049`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.MooreLSpace.ClosingOff
section _Consolidated_001

/-!
# Closing off, reflection, and oscillation along concatenated lists

This file replaces the countable elementary submodels of Moore's proof of the oscillation
theorem by an abstract closing-off argument. A countable ordinal `δ` is closed under a
countable-valued operation `F : Ω → Set Ω` if `F ν` lies below `δ` for every `ν < δ`. Such `δ`
are unbounded, and can be taken to be limits of closed limits. Given parameters with countably
many values of each rank, a closed `δ` above the rank of a parameter reflects unboundedness of
a set and the existence of a witness.

## Main results

* `exists_closedUnder`: unboundedly many limits closed under `F` that are limits of closed limits.
* `reflect_unbounded`, `reflect_witness`: reflection of unboundedness and of witnesses.
* `countable_range_restr`: for a coherent sequence `e`, only countably many restrictions
  `e β ↾ γ` occur.
* `oscList_append`, `sort_union_of_lt`: oscillation along a concatenation, and sorting a union of
  two separated finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- `δ` is closed under the countable-valued operation `F`. -/
def ClosedUnder (F : Ω → Set Ω) (δ : Ω) : Prop := ∀ ν < δ, ∀ x ∈ F ν, x < δ

/-- Closure under a union of operations. -/
theorem closedUnder_union {F G : Ω → Set Ω} {δ : Ω} :
    ClosedUnder (F ⊔ G) δ ↔ ClosedUnder F δ ∧ ClosedUnder G δ :=
  ⟨fun h ↦ ⟨fun ν hν x hx ↦ h ν hν x (Or.inl hx), fun ν hν x hx ↦ h ν hν x (Or.inr hx)⟩,
    fun h ν hν x hx ↦ hx.elim (h.1 ν hν x) (h.2 ν hν x)⟩

/-- The supremum of the iterates of an inflationary map: a limit `δ > γ` such that every
`β < δ` lies below some `x` with `g x < δ`. -/
private theorem exists_iterate_sup (g : Ω → Ω) (hg : ∀ x, x < g x) (γ : Ω) :
    ∃ δ, γ < δ ∧ IsSuccLimit δ ∧ ∀ β < δ, ∃ x, β ≤ x ∧ g x < δ := by
  set s : ℕ → Ω := fun n ↦ g^[n] γ
  have hs : ∀ n, s (n + 1) = g (s n) := fun n ↦ Function.iterate_succ_apply' g n γ
  have hbdd : BddAbove (range s) := OmegaOne.bddAbove_of_countable (countable_range s)
  have hlt : ∀ n, s n < ⨆ m, s m := fun n ↦
    (hs n ▸ hg (s n)).trans_le (le_ciSup hbdd (n + 1))
  have key : ∀ β < ⨆ m, s m, ∃ x, β ≤ x ∧ g x < ⨆ m, s m := fun β hβ ↦ by
    obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 hβ
    exact ⟨s n, hn.le, hs n ▸ hlt (n + 1)⟩
  refine ⟨⨆ m, s m, hlt 0, ?_, key⟩
  refine ⟨fun hmin ↦ (hlt 0).not_ge (hmin.eq_bot ▸ bot_le), isSuccPrelimit_of_succ_lt ?_⟩
  intro β hβ
  obtain ⟨x, hβx, hx⟩ := key β hβ
  exact (succ_le_of_lt (hβx.trans_lt (hg x))).trans_lt hx

/-- Closing off: unboundedly many limits `δ` closed under `F` that are themselves limits of
closed limits. -/
theorem exists_closedUnder (F : Ω → Set Ω) (hF : ∀ ν, (F ν).Countable) (γ : Ω) :
    ∃ δ, γ < δ ∧ IsSuccLimit δ ∧ ClosedUnder F δ ∧
      ∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ' := by
  -- a strict upper bound of `x` and of every `F ν` with `ν ≤ x`
  have hG : ∀ x, ∃ y, x < y ∧ ∀ ν ≤ x, ∀ z ∈ F ν, z < y := fun x ↦ by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      ((OmegaOne.countable_Iic x).biUnion fun ν _ ↦ hF ν)
    obtain ⟨y, hy⟩ := exists_gt (max x b)
    exact ⟨y, (le_max_left _ _).trans_lt hy, fun ν hν z hz ↦
      (hb (mem_biUnion (x := ν) (mem_Iic.2 hν) hz)).trans_lt ((le_max_right _ _).trans_lt hy)⟩
  choose G hGx hGF using hG
  -- closed limits are unbounded
  have hC : ∀ x, ∃ y, x < y ∧ IsSuccLimit y ∧ ClosedUnder F y := fun x ↦ by
    obtain ⟨δ, hxδ, hδ, hcl⟩ := exists_iterate_sup G hGx x
    refine ⟨δ, hxδ, hδ, fun ν hν z hz ↦ ?_⟩
    obtain ⟨y, hνy, hy⟩ := hcl ν hν
    exact (hGF y ν hνy z hz).trans hy
  choose H hxH hHlim hHcl using hC
  obtain ⟨δ, hγδ, hδ, hcl⟩ := exists_iterate_sup H hxH γ
  refine ⟨δ, hγδ, hδ, fun ν hν z hz ↦ ?_, fun β hβ ↦ ?_⟩
  · obtain ⟨y, hνy, hy⟩ := hcl ν hν
    exact (hHcl y ν (hνy.trans_lt (hxH y)) z hz).trans hy
  · obtain ⟨y, hβy, hy⟩ := hcl β hβ
    exact ⟨H y, hβy.trans_lt (hxH y), hy, hHlim y, hHcl y⟩

/-- Reflection of unboundedness: a closed `δ` above the rank of `p` that lies in `D p` forces
`D p` to be unbounded. -/
theorem reflect_unbounded {P : Type*} (rk : P → Ω) (hP : ∀ ν, {p | rk p ≤ ν}.Countable)
    (D : P → Set Ω) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, rk p < δ → δ ∈ D p → ¬BddAbove (D p) := by
  classical
  let ub : P → Ω := fun p ↦ if h : BddAbove (D p) then h.some else ⊥
  refine ⟨fun ν ↦ ub '' {p | rk p ≤ ν}, fun ν ↦ (hP ν).image ub, ?_⟩
  intro δ hδ p hp hδp hbdd
  have hub : ub p < δ := hδ (rk p) hp (ub p) ⟨p, show rk p ≤ rk p from le_rfl, rfl⟩
  have : δ ≤ ub p := by
    simp only [ub, hbdd, ↓reduceDIte]
    exact hbdd.some_mem hδp
  exact hub.not_ge this

/-- Reflection of witnesses: a closed `δ` above the rank of `p` sees a witness of rank `< δ`
whenever a witness exists. -/
theorem reflect_witness {P W : Type*} (rk : P → Ω) (hP : ∀ ν, {p | rk p ≤ ν}.Countable)
    (wr : W → Ω) (S : P → Set W) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, rk p < δ → (S p).Nonempty → ∃ w ∈ S p, wr w < δ := by
  classical
  let wp : P → Ω := fun p ↦ if h : (S p).Nonempty then wr h.some else ⊥
  refine ⟨fun ν ↦ wp '' {p | rk p ≤ ν}, fun ν ↦ (hP ν).image wp, ?_⟩
  intro δ hδ p hp hne
  have hw : wp p < δ := hδ (rk p) hp (wp p) ⟨p, show rk p ≤ rk p from le_rfl, rfl⟩
  simp only [wp, hne, ↓reduceDIte] at hw
  exact ⟨hne.some, hne.some_mem, hw⟩

/-- Restriction of `e β` to `Iio γ` (zero elsewhere): the parameters `e β ↾ γ`. -/
noncomputable def restr (e : Ω → Ω → ℕ) (γ β : Ω) : Ω → ℕ := fun α ↦ if α < γ then e β α else 0

/-- Only countably many restrictions `e β ↾ γ` occur. -/
theorem countable_range_restr {e : Ω → Ω → ℕ} (he : CoherentFTO e) (γ : Ω) :
    (range (restr e γ)).Countable := by
  set g := restr e γ γ
  -- the functions differing from `g` only on a given finite set `t` form a countable set
  have hT : ∀ t : Set Ω, t.Finite → {f : Ω → ℕ | ∀ α, f α ≠ g α → α ∈ t}.Countable := by
    intro t ht
    have := ht.to_subtype
    refine (mapsTo_univ (fun f (x : t) ↦ f x) _).countable_of_injOn ?_ countable_univ
    intro f hf f' hf' hff'
    funext α
    by_cases hα : α ∈ t
    · exact congrFun hff' ⟨α, hα⟩
    · rw [not_imp_comm.1 (hf α) hα, not_imp_comm.1 (hf' α) hα]
  refine (((OmegaOne.countable_Iio γ).image (restr e γ)).union
    ((countable_ofPred_finite_subset (OmegaOne.countable_Iio γ)).biUnion
      fun t ht ↦ hT t ht.1)).mono ?_
  rintro _ ⟨β, rfl⟩
  rcases lt_or_ge β γ with hβ | hβ
  · exact Or.inl ⟨β, hβ, rfl⟩
  refine Or.inr (mem_biUnion (x := {α | α < γ ∧ e β α ≠ e γ α}) ⟨?_, fun α hα ↦ hα.1⟩ ?_)
  · rcases hβ.eq_or_lt with rfl | hβ
    · simp
    · exact he.finite_ne β γ hβ
  · intro α hα
    simp only [g, restr] at hα
    split_ifs at hα with h
    · exact ⟨h, hα⟩
    · exact absurd rfl hα

/-- `oscList` across a concatenation: the counts of the two pieces plus the junction term. -/
theorem oscList_append (s t : Ω → ℕ) (l₁ l₂ : List Ω) (y : Ω) :
    oscList s t (l₁ ++ y :: l₂) = oscList s t l₁ + oscList s t (y :: l₂) +
      (match l₁.getLast? with
        | some x => if s x ≤ t x ∧ t y < s y then 1 else 0
        | none => 0) := by
  induction l₁ with
  | nil => simp [oscList]
  | cons x r ih =>
    cases r with
    | nil => simp [oscList, add_comm]
    | cons x' r =>
      rw [List.cons_append, List.cons_append, oscList, ← List.cons_append, ih,
        List.getLast?_cons_cons, oscList]
      ring

/-- Sorting a union of two separated finite sets. -/
theorem sort_union_of_lt (A B : Finset Ω) (h : ∀ x ∈ A, ∀ y ∈ B, x < y) :
    (A ∪ B).sort (· ≤ ·) = A.sort (· ≤ ·) ++ B.sort (· ≤ ·) := by
  refine List.Perm.eq_of_pairwise' (Finset.pairwise_sort _ _) ?_ ?_
  · refine List.pairwise_append.2 ⟨Finset.pairwise_sort _ _, Finset.pairwise_sort _ _, ?_⟩
    intro x hx y hy
    exact (h x (by simpa using hx) y (by simpa using hy)).le
  · rw [List.perm_ext_iff_of_nodup (Finset.sort_nodup _ _)]
    · simp
    · refine List.nodup_append.2 ⟨Finset.sort_nodup _ _, Finset.sort_nodup _ _, ?_⟩
      intro x hx y hy hxy
      subst hxy
      exact (h x (by simpa using hx) x (by simpa using hy)).false

end TopologyByExample.OpenProblems.Solutions.MooreLSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.MooreLSpace.Walks
section _Consolidated_002

/-!
# Walks on the countable ordinals and the lower trace

We fix a C-sequence on `Ω = ω₁`: `cSeq α` consists of `⊥` and the running maxima of an
enumeration of the ordinals below `α`. It lies below `α` (for `⊥ < α`), is cofinal in `α`, and
meets every initial segment `Iio γ`, `γ < α`, in a finite set. The walk from `β` down to `α < β`
steps to `step α β`, the least element of `cSeq β` that is at least `α`. The lower trace
`lowerTrace α β` collects, along the walk, the maxima `maxBelow α β` of `cSeq β` below `α`,
keeping only those not exceeded later; it satisfies `LowerTraceAxioms`.

## Main results

* `lowerTrace_of_lt`: the unfolding equation of `lowerTrace`.
* `lowerTraceAxioms`: the lower trace satisfies `LowerTraceAxioms`.
* `coherentFTO_coherentSeq`: the library's coherent sequence satisfies `CoherentFTO`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

open TopologyByExample.OmegaOne

/-- The library's coherent sequence satisfies the interface. -/
theorem coherentFTO_coherentSeq : CoherentFTO coherentSeq :=
  ⟨finite_coherentSeq_le, fun _ _ h ↦ finite_coherentSeq_ne h⟩

/-- The running maxima of the enumeration `enumIio α`. -/
noncomputable def runMax (α : Ω) (n : ℕ) : Ω :=
  (Finset.range (n + 1)).sup' (by simp) (fun j ↦ enumIio α j)

theorem enumIio_le_runMax (α : Ω) {j n : ℕ} (h : j ≤ n) : enumIio α j ≤ runMax α n :=
  Finset.le_sup' (fun j ↦ enumIio α j) (Finset.mem_range.2 (Nat.lt_succ_of_le h))

theorem runMax_mono (α : Ω) : Monotone (runMax α) := fun _ _ h ↦
  Finset.sup'_mono _ (Finset.range_subset_range.2 (Nat.succ_le_succ h)) _

/-- A C-sequence: `⊥` together with the running maxima of an enumeration of `Iio α`. -/
noncomputable def cSeq (α : Ω) : Set Ω :=
  insert ⊥ (range (runMax α))

/-- The C-sequence of `α` lies below `α`, for `⊥ < α`. -/
theorem cSeq_subset {α : Ω} (hα : ⊥ < α) : cSeq α ⊆ Iio α := by
  rintro _ (rfl | ⟨n, rfl⟩)
  · exact hα
  · exact (Finset.sup'_lt_iff _).2 fun j _ ↦ enumIio_lt ⟨⊥, hα⟩ j

/-- The C-sequence of `β` is cofinal below `β`. -/
theorem exists_cSeq_ge {α β : Ω} (h : α < β) : ∃ c ∈ cSeq β, α ≤ c := by
  obtain ⟨j, hj⟩ := exists_enumIio_eq h
  exact ⟨runMax β j, mem_insert_of_mem _ (mem_range_self j), hj ▸ enumIio_le_runMax β le_rfl⟩

/-- The C-sequence of `α` meets each initial segment `Iio γ`, `γ < α`, in a finite set. -/
theorem finite_cSeq_inter {α γ : Ω} (h : γ < α) : (cSeq α ∩ Iio γ).Finite := by
  obtain ⟨j, hj⟩ := exists_enumIio_eq h
  refine ((Finset.range j).finite_toSet.image (runMax α)).insert ⊥ |>.subset ?_
  rintro _ ⟨rfl | ⟨k, rfl⟩, hk⟩
  · exact mem_insert _ _
  · refine mem_insert_of_mem _ ⟨k, Finset.mem_range.2 ?_, rfl⟩
    by_contra hjk
    exact (hj ▸ enumIio_le_runMax α le_rfl |>.trans (runMax_mono α (not_lt.1 hjk))).not_gt hk

/-- `⊥` belongs to every C-sequence. -/
theorem bot_mem_cSeq (α : Ω) : ⊥ ∈ cSeq α := mem_insert _ _

/-- One step of the walk from `β` down to `α`: `min (C β \ α)`. -/
noncomputable def step (α β : Ω) : Ω := sInf {c ∈ cSeq β | α ≤ c}

theorem step_mem {α β : Ω} (h : α < β) : step α β ∈ {c ∈ cSeq β | α ≤ c} :=
  csInf_mem (exists_cSeq_ge h)

theorem step_le {α β c : Ω} (hc : c ∈ cSeq β) (hac : α ≤ c) : step α β ≤ c :=
  csInf_le (OrderBot.bddBelow _) ⟨hc, hac⟩

/-- A step of the walk goes strictly down. -/
theorem step_lt {α β : Ω} (h : α < β) : step α β < β :=
  cSeq_subset (bot_le.trans_lt h) (step_mem h).1

/-- A step of the walk towards `α` does not go below `α`. -/
theorem le_step {α β : Ω} (h : α < β) : α ≤ step α β :=
  (step_mem h).2

/-- `max (C β ∩ α)` (for `⊥ < α`; junk value `⊥` otherwise). -/
noncomputable def maxBelow (α β : Ω) : Ω := sSup (cSeq β ∩ Iio α)

theorem maxBelow_mem {α β : Ω} (hα : ⊥ < α) (h : α < β) : maxBelow α β ∈ cSeq β ∩ Iio α :=
  Set.Nonempty.csSup_mem ⟨⊥, bot_mem_cSeq β, hα⟩ (finite_cSeq_inter h)

theorem le_maxBelow {α β c : Ω} (h : α < β) (hc : c ∈ cSeq β) (hca : c < α) :
    c ≤ maxBelow α β :=
  le_csSup (finite_cSeq_inter h).bddAbove ⟨hc, hca⟩

/-- The lower trace of the walk from `β` to `α`, by well-founded recursion on `β`. -/
noncomputable def lowerTrace : Ω → Ω → Finset Ω := fun α ↦
  wellFounded_lt.fix fun β rec ↦
    if h : α < β then
      have hs : step α β < β := step_lt h
      insert (maxBelow α β) ((rec (step α β) hs).filter (maxBelow α β ≤ ·))
    else ∅

/-- The unfolding equation of the lower trace. -/
theorem lowerTrace_of_lt {α β : Ω} (h : α < β) :
    lowerTrace α β =
      insert (maxBelow α β) ((lowerTrace α (step α β)).filter (maxBelow α β ≤ ·)) := by
  rw [lowerTrace, WellFounded.fix_eq, dite_eq_left_iff.mpr fun h' ↦ (h' h).elim]

/-- The lower trace is empty unless `α < β`. -/
theorem lowerTrace_of_not_lt {α β : Ω} (h : ¬α < β) : lowerTrace α β = ∅ := by
  rw [lowerTrace, WellFounded.fix_eq, dite_eq_right_iff.mpr fun h' ↦ (h h').elim]

theorem maxBelow_mem_lowerTrace {α β : Ω} (h : α < β) :
    maxBelow α β ∈ lowerTrace α β := by
  rw [lowerTrace_of_lt h]
  exact Finset.mem_insert_self _ _

/-- The least element of the lower trace is `maxBelow α β`. -/
theorem min_lowerTrace {α β : Ω} (h : α < β) :
    ∀ x ∈ lowerTrace α β, maxBelow α β ≤ x := by
  rw [lowerTrace_of_lt h]
  intro x hx
  rcases Finset.mem_insert.1 hx with rfl | hx
  · exact le_rfl
  · exact (Finset.mem_filter.1 hx).2

theorem lowerTrace_self (α : Ω) : lowerTrace α α = ∅ :=
  lowerTrace_of_not_lt (lt_irrefl α)

theorem lowerTrace_lt {α : Ω} (hα : ⊥ < α) (β : Ω) : ∀ ξ ∈ lowerTrace α β, ξ < α := by
  induction β using WellFoundedLT.induction with
  | _ β ih =>
    by_cases h : α < β
    · rw [lowerTrace_of_lt h]
      intro ξ hξ
      rcases Finset.mem_insert.1 hξ with rfl | hξ
      · exact (maxBelow_mem hα h).2
      · exact ih _ (step_lt h) ξ (Finset.mem_filter.1 hξ).1
    · simp [lowerTrace_of_not_lt h]

theorem lowerTrace_nonempty {α β : Ω} (h : α < β) :
    (lowerTrace α β).Nonempty :=
  ⟨_, maxBelow_mem_lowerTrace h⟩

/-- Moore's Fact 1 for `⊥ < α`: lower traces concatenate along `α ≤ β ≤ γ` when separated. -/
theorem lowerTrace_concat_of_bot_lt {α β γ : Ω} (hα : ⊥ < α) (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ lowerTrace β γ, ∀ y ∈ lowerTrace α β, x < y) :
    lowerTrace α γ = lowerTrace α β ∪ lowerTrace β γ := by
  induction γ using WellFoundedLT.induction with
  | _ γ ih =>
    rcases hαβ.eq_or_lt with rfl | hαβ
    · rw [lowerTrace_self, Finset.empty_union]
    rcases hβγ.eq_or_lt with rfl | hβγ
    · rw [lowerTrace_self, Finset.union_empty]
    have hβ : ⊥ < β := hα.trans hαβ
    set m := maxBelow β γ with hm
    have hmA : ∀ y ∈ lowerTrace α β, m < y := hsep m (maxBelow_mem_lowerTrace hβγ)
    have hmα : m < α :=
      (hmA _ (maxBelow_mem_lowerTrace hαβ)).trans (maxBelow_mem hα hαβ).2
    have hmem := maxBelow_mem hβ hβγ
    -- `cSeq γ` has no element in `[α, β)`.
    have hgap : ∀ c ∈ cSeq γ, c < β → c < α := fun c hc hcβ ↦
      (le_maxBelow hβγ hc hcβ).trans_lt hmα
    have hmax : maxBelow α γ = m :=
      le_antisymm (le_maxBelow hβγ (maxBelow_mem hα (hαβ.trans hβγ)).1
          ((maxBelow_mem hα (hαβ.trans hβγ)).2.trans hαβ))
        (le_maxBelow (hαβ.trans hβγ) hmem.1 hmα)
    have hstep : step α γ = step β γ := by
      have h1 := step_mem (hαβ.trans hβγ)
      have h2 := step_mem hβγ
      refine le_antisymm (step_le h2.1 (hαβ.le.trans h2.2)) (step_le h1.1 ?_)
      by_contra hlt
      exact (hgap _ h1.1 (not_le.1 hlt)).not_ge h1.2
    set γ₁ := step β γ
    have hsep' : ∀ x ∈ lowerTrace β γ₁, ∀ y ∈ lowerTrace α β, x < y := by
      intro x hx y hy
      by_cases hxm : m ≤ x
      · refine hsep x ?_ y hy
        rw [lowerTrace_of_lt hβγ]
        exact Finset.mem_insert_of_mem (Finset.mem_filter.2 ⟨hx, hxm⟩)
      · exact (not_le.1 hxm).trans (hmA y hy)
    have ih' := ih γ₁ (step_lt hβγ) (le_step hβγ) hsep'
    rw [lowerTrace_of_lt (hαβ.trans hβγ), hmax, hstep, ih', lowerTrace_of_lt hβγ, ← hm]
    ext x
    simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_union]
    constructor
    · rintro (rfl | ⟨hx | hx, hmx⟩)
      · exact Or.inr (Or.inl rfl)
      · exact Or.inl hx
      · exact Or.inr (Or.inr ⟨hx, hmx⟩)
    · rintro (hx | rfl | ⟨hx, hmx⟩)
      · exact Or.inr ⟨Or.inl hx, (hmA x hx).le⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨Or.inr hx, hmx⟩

/-- Moore's Fact 2: at a limit `δ`, the traces `L ξ δ` for `ξ` close to `δ` lie above `γ₀`. -/
theorem lowerTrace_limit (δ : Ω) (hδ : IsSuccLimit δ) (γ₀ : Ω) (hγ₀ : γ₀ < δ) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ < δ → ∀ x ∈ lowerTrace ξ δ, γ₀ < x := by
  obtain ⟨c, hc, hsc⟩ := exists_cSeq_ge (hδ.succ_lt hγ₀)
  refine ⟨c, cSeq_subset (bot_le.trans_lt hγ₀) hc, fun ξ hcξ hξδ x hx ↦ ?_⟩
  exact (lt_succ γ₀).trans_le
    (hsc.trans ((le_maxBelow hξδ hc hcξ).trans (min_lowerTrace hξδ x hx)))

/-- Moore's Fact 1: lower traces concatenate along `α ≤ β ≤ γ` when separated. At `α = ⊥`
the separation hypothesis fails unless a piece is empty, since `lowerTrace ⊥ β ⊆ {⊥}`. -/
theorem lowerTrace_concat {α β γ : Ω} (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ lowerTrace β γ, ∀ y ∈ lowerTrace α β, x < y) :
    lowerTrace α γ = lowerTrace α β ∪ lowerTrace β γ := by
  rcases (bot_le : ⊥ ≤ α).lt_or_eq with hα | rfl
  · exact lowerTrace_concat_of_bot_lt hα hαβ hβγ hsep
  rcases hαβ.eq_or_lt with rfl | hαβ
  · rw [lowerTrace_self, Finset.empty_union]
  rcases hβγ.eq_or_lt with rfl | hβγ
  · rw [lowerTrace_self, Finset.union_empty]
  have hbot : maxBelow ⊥ β = ⊥ := by simp [maxBelow]
  have := hsep _ (maxBelow_mem_lowerTrace hβγ) _ (maxBelow_mem_lowerTrace hαβ)
  exact absurd (this.trans_eq hbot) not_lt_bot

/-- The lower trace satisfies the interface. -/
theorem lowerTraceAxioms : LowerTraceAxioms lowerTrace where
  self := lowerTrace_self
  lt _ β hα := lowerTrace_lt hα β
  nonempty _ _ _ h := lowerTrace_nonempty h
  concat _ _ _ hαβ hβγ hsep := lowerTrace_concat hαβ hβγ hsep
  limit := lowerTrace_limit

end TopologyByExample.OpenProblems.Solutions.MooreLSpace

end
end _Consolidated_002
