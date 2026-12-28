/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Combinatorics.Hindman
public import Mathlib.SetTheory.Ordinal.Family
import Mathlib.Topology.Algebra.Semigroup

/-!
# Generic sequences of blocks for open families of sets

An ultrafilter on the finite sets of natural numbers that is idempotent for unions and contains the
sets with large minimum gives a simultaneous version of the theorems of Hindman and of
Nash-Williams, for open families of sets of natural numbers. Let blocks `w 0, w 1, …` and open
families `V 0, V 1, …` be given. We find consecutive finite sets `e 0, e 1, …` of indices such that
for each infinite union `t` of the sets `⋃ i ∈ e j, w i`, or a set that differs from it in finitely
many elements, the truth value of `t ∈ V (min (e j))` is the same for almost all `j` that are not
used in the union.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.BlockSequences

/-- There is an ultrafilter on the finite sets of natural numbers that is idempotent for unions and
contains, for each `n`, the family of nonempty sets without elements below `n`. -/
theorem exists_union_ultrafilter : ∃ 𝓊 : Ultrafilter (Finset ℕ),
    (∀ n, ∀ᶠ E : Finset ℕ in 𝓊, E.Nonempty ∧ ∀ i ∈ E, n ≤ i) ∧
      ∀ p : Finset ℕ → Prop,
        (∀ᶠ E : Finset ℕ in 𝓊, p E) ↔ ∀ᶠ E : Finset ℕ in 𝓊, ∀ᶠ F : Finset ℕ in 𝓊, p (E ∪ F) := by
  let : Semigroup (Finset ℕ) := { mul := (· ∪ ·), mul_assoc := Finset.union_assoc }
  let : Semigroup (Ultrafilter (Finset ℕ)) := Ultrafilter.semigroup
  let A (n : ℕ) : Set (Finset ℕ) := {E | E.Nonempty ∧ ∀ i ∈ E, n ≤ i}
  let S : Set (Ultrafilter (Finset ℕ)) := ⋂ n, {𝓊 | A n ∈ 𝓊}
  have hSc : IsClosed S := isClosed_iInter fun n ↦ ultrafilter_isClosed_basic (A n)
  have hSn : S.Nonempty := by
    have h1 : (⨅ n, 𝓟 (A n)).NeBot := by
      refine iInf_neBot_of_directed (directed_of_isDirected_le fun m n hmn ↦ ?_) fun n ↦ ?_
      · exact principal_mono.mpr fun E hE ↦ ⟨hE.1, fun i hi ↦ hmn.trans (hE.2 i hi)⟩
      · exact principal_neBot_iff.mpr ⟨{n}, by simp, by simp⟩
    obtain ⟨𝓊, h𝓊⟩ := (⨅ n, 𝓟 (A n)).exists_ultrafilter_le
    exact ⟨𝓊, mem_iInter.mpr fun n ↦ h𝓊 (mem_iInf_of_mem n (mem_principal_self _))⟩
  obtain ⟨𝓊, h𝓊, hid⟩ := exists_idempotent_in_compact_subsemigroup
    Ultrafilter.continuous_mul_left S hSn hSc.isCompact fun 𝓊 h𝓊 𝓋 h𝓋 ↦ by
      refine mem_iInter.mpr fun n ↦ ?_
      change ∀ᶠ E in (𝓊 * 𝓋 : Ultrafilter (Finset ℕ)), E ∈ A n
      rw [Ultrafilter.eventually_mul]
      filter_upwards [mem_iInter.mp h𝓊 n] with E hE
      filter_upwards [mem_iInter.mp h𝓋 n] with F hF
      exact ⟨hE.1.mono Finset.subset_union_left, fun i hi ↦
        (Finset.mem_union.mp hi).elim (hE.2 i) (hF.2 i)⟩
  refine ⟨𝓊, fun n ↦ mem_iInter.mp h𝓊 n, fun p ↦ ?_⟩
  conv_lhs => rw [← hid]
  exact Ultrafilter.eventually_mul 𝓊 𝓊 p

theorem eventually_iff_eventually {α : Type*} (𝓊 : Ultrafilter α) (p : α → Prop) :
    ∀ᶠ E in (𝓊 : Filter α), (p E ↔ ∀ᶠ E in (𝓊 : Filter α), p E) := by
  by_cases h : ∀ᶠ E in (𝓊 : Filter α), p E
  · filter_upwards [h] with E hE
    exact iff_of_true hE h
  · filter_upwards [Ultrafilter.eventually_not.mpr h] with E hE
    exact iff_of_false hE h

/-- A family of sets of natural numbers is open if membership is determined by an initial segment
of the set. -/
def PrefixOpen (O : Set (Set ℕ)) : Prop :=
  ∀ t ∈ O, ∃ l, ∀ t' : Set ℕ, (∀ n < l, n ∈ t' ↔ n ∈ t) → t' ∈ O

/-- A sequence of consecutive nonempty finite sets. -/
structure IsBlock (w : ℕ → Finset ℕ) : Prop where
  nonempty : ∀ i, (w i).Nonempty
  lt : ∀ {i j}, i < j → ∀ a ∈ w i, ∀ b ∈ w j, a < b

/-- The minimum of a block. -/
noncomputable def lo (w : ℕ → Finset ℕ) (k : ℕ) : ℕ := sInf (w k : Set ℕ)

namespace IsBlock

variable {w : ℕ → Finset ℕ} (hw : IsBlock w)

include hw

theorem lo_mem (k : ℕ) : lo w k ∈ w k := Nat.sInf_mem (hw.nonempty k)

theorem lt_lo {i k a : ℕ} (h : i < k) (ha : a ∈ w i) : a < lo w k := hw.lt h a ha _ (hw.lo_mem k)

theorem lo_strictMono : StrictMono (lo w) := fun i _ h ↦ hw.lt_lo h (hw.lo_mem i)

theorem le_of_mem {k a : ℕ} (ha : a ∈ w k) : k ≤ a :=
  (hw.lo_strictMono.le_apply).trans (Nat.sInf_le ha)

theorem lo_le {i k a : ℕ} (h : k ≤ i) (ha : a ∈ w i) : lo w k ≤ a :=
  (hw.lo_strictMono.monotone h).trans (Nat.sInf_le ha)

end IsBlock

section Rank

variable (𝓊 : Ultrafilter (Finset ℕ)) (w : ℕ → Finset ℕ) (O : Set (Set ℕ))

/-- The finite sets that reach the family `O` in less than `α` steps by adding generic blocks. -/
def Wins (α : Ordinal.{0}) : Finset ℕ → Prop := fun h ↦
  (h : Set ℕ) ∈ O ∨ ∃ β, ∃ _ : β < α, ∀ᶠ E : Finset ℕ in 𝓊, Wins β (h ∪ E.biUnion w)
termination_by α

/-- The finite sets that reach the family `O` by adding generic blocks. -/
def Win (h : Finset ℕ) : Prop := ∃ α, Wins 𝓊 w O α h

/-- The least number of steps. -/
noncomputable def rk (h : Finset ℕ) : Ordinal.{0} := sInf {α | Wins 𝓊 w O α h}

variable {𝓊 w O}

theorem Wins.mono {α β : Ordinal.{0}} (hαβ : α ≤ β) {h : Finset ℕ} (hh : Wins 𝓊 w O α h) :
    Wins 𝓊 w O β h := by
  rw [Wins] at hh ⊢
  exact hh.imp_right fun ⟨γ, hγ, hE⟩ ↦ ⟨γ, hγ.trans_le hαβ, hE⟩

theorem Win.wins_rk {h : Finset ℕ} (hh : Win 𝓊 w O h) : Wins 𝓊 w O (rk 𝓊 w O h) h :=
  csInf_mem (s := {α | Wins 𝓊 w O α h}) hh

theorem win_of_mem {h : Finset ℕ} (hh : (h : Set ℕ) ∈ O) : Win 𝓊 w O h := by
  refine ⟨0, ?_⟩
  rw [Wins]
  exact .inl hh

theorem win_of_eventually {h : Finset ℕ} (hh : ∀ᶠ E : Finset ℕ in 𝓊, Win 𝓊 w O (h ∪ E.biUnion w)) :
    Win 𝓊 w O h := by
  let β : Ordinal.{0} := ⨆ E : Finset ℕ, rk 𝓊 w O (h ∪ E.biUnion w)
  refine ⟨Order.succ β, ?_⟩
  rw [Wins]
  refine .inr ⟨β, Order.lt_succ β, ?_⟩
  filter_upwards [hh] with E hE
  exact hE.wins_rk.mono (Ordinal.le_iSup (fun E : Finset ℕ ↦ rk 𝓊 w O (h ∪ E.biUnion w)) E)

theorem Win.eventually_lt {h : Finset ℕ} (hh : Win 𝓊 w O h) (hO : (h : Set ℕ) ∉ O) :
    ∀ᶠ E : Finset ℕ in 𝓊, Win 𝓊 w O (h ∪ E.biUnion w) ∧
      rk 𝓊 w O (h ∪ E.biUnion w) < rk 𝓊 w O h := by
  have h1 := hh.wins_rk
  rw [Wins] at h1
  obtain ⟨β, hβ, hE⟩ := h1.resolve_left hO
  filter_upwards [hE] with E hE
  exact ⟨⟨β, hE⟩, (csInf_le' hE).trans_lt hβ⟩

end Rank

/-- The first index in a set of indices. -/
noncomputable def first (E : Finset ℕ) : ℕ := sInf (E : Set ℕ)

theorem first_mem {E : Finset ℕ} (hE : E.Nonempty) : first E ∈ E := Nat.sInf_mem hE

section Generic

variable (𝓊 : Ultrafilter (Finset ℕ)) (w : ℕ → Finset ℕ) (V : ℕ → Set (Set ℕ))

/-- The generic truth value for a finite set `h` in the family indexed by the first index of a block
of indices. -/
def Lim (h : Finset ℕ) : Prop := ∀ᶠ E : Finset ℕ in 𝓊, Win 𝓊 w (V (first E)) h

/-- The generic truth value after adding a block. -/
def Lim' (h : Finset ℕ) : Prop := ∀ᶠ E : Finset ℕ in 𝓊, Lim 𝓊 w V (h ∪ E.biUnion w)

/-- The requirements on a set of indices beyond `N`. -/
structure Generic (N : ℕ) (E : Finset ℕ) : Prop where
  nonempty : E.Nonempty
  le : ∀ i ∈ E, N ≤ i
  lim : ∀ h ∈ (Finset.range (lo w N)).powerset, (Win 𝓊 w (V (first E)) h ↔ Lim 𝓊 w V h) ∧
    (Lim 𝓊 w V (h ∪ E.biUnion w) ↔ Lim' 𝓊 w V h) ∧
    (Lim' 𝓊 w V (h ∪ E.biUnion w) ↔ Lim' 𝓊 w V h)
  stay : ∀ h ∈ (Finset.range (lo w N)).powerset, ∀ k ∈ Finset.range N, (h : Set ℕ) ∈ V k →
    ∀ a : Set ℕ, (∀ n < lo w (first E), n ∈ a ↔ n ∈ h) → a ∈ V k
  lose : ∀ h ∈ (Finset.range (lo w N)).powerset, ∀ k ∈ Finset.range N, ¬Win 𝓊 w (V k) h →
    ¬Win 𝓊 w (V k) (h ∪ E.biUnion w)
  win : ∀ h ∈ (Finset.range (lo w N)).powerset, ∀ k ∈ Finset.range N, Win 𝓊 w (V k) h →
    (h : Set ℕ) ∉ V k → Win 𝓊 w (V k) (h ∪ E.biUnion w) ∧
      rk 𝓊 w (V k) (h ∪ E.biUnion w) < rk 𝓊 w (V k) h

variable {𝓊 w V}

theorem eventually_generic (h𝓊 : ∀ n, ∀ᶠ E : Finset ℕ in 𝓊, E.Nonempty ∧ ∀ i ∈ E, n ≤ i)
    (hid : ∀ p : Finset ℕ → Prop, (∀ᶠ E : Finset ℕ in 𝓊, p E) ↔
      ∀ᶠ E : Finset ℕ in 𝓊, ∀ᶠ F : Finset ℕ in 𝓊, p (E ∪ F))
    (hw : IsBlock w) (hV : ∀ k, PrefixOpen (V k)) (N : ℕ) :
    ∀ᶠ E : Finset ℕ in 𝓊, Generic 𝓊 w V N E := by
  have h1 : ∀ᶠ E : Finset ℕ in 𝓊, ∀ h ∈ (Finset.range (lo w N)).powerset,
      (Win 𝓊 w (V (first E)) h ↔ Lim 𝓊 w V h) ∧
      (Lim 𝓊 w V (h ∪ E.biUnion w) ↔ Lim' 𝓊 w V h) ∧
      (Lim' 𝓊 w V (h ∪ E.biUnion w) ↔ Lim' 𝓊 w V h) := by
    refine (eventually_all_finset _).mpr fun h _ ↦ ?_
    refine (eventually_iff_eventually 𝓊 _).and ((eventually_iff_eventually 𝓊 _).and ?_)
    have h2 := hid fun E ↦ Lim 𝓊 w V (h ∪ E.biUnion w)
    simp only [Finset.union_biUnion, ← Finset.union_assoc] at h2
    have h3 := eventually_iff_eventually 𝓊
      fun E ↦ ∀ᶠ F : Finset ℕ in 𝓊, Lim 𝓊 w V (h ∪ E.biUnion w ∪ F.biUnion w)
    rwa [← h2] at h3
  have h2 : ∀ᶠ E : Finset ℕ in 𝓊, ∀ h ∈ (Finset.range (lo w N)).powerset, ∀ k ∈ Finset.range N,
      (h : Set ℕ) ∈ V k → ∀ a : Set ℕ, (∀ n < lo w (first E), n ∈ a ↔ n ∈ h) → a ∈ V k := by
    refine (eventually_all_finset _).mpr fun h _ ↦ (eventually_all_finset _).mpr fun k _ ↦ ?_
    by_cases hh : (h : Set ℕ) ∈ V k
    · obtain ⟨l, hl⟩ := hV k _ hh
      filter_upwards [h𝓊 l] with E hE _ a ha
      refine hl a fun n hn ↦ ha n (hn.trans_le ?_)
      exact (hE.2 _ (first_mem hE.1)).trans hw.lo_strictMono.le_apply
    · exact .of_forall fun E h ↦ (hh h).elim
  have h3 : ∀ᶠ E : Finset ℕ in 𝓊, ∀ h ∈ (Finset.range (lo w N)).powerset, ∀ k ∈ Finset.range N,
      ¬Win 𝓊 w (V k) h → ¬Win 𝓊 w (V k) (h ∪ E.biUnion w) := by
    refine (eventually_all_finset _).mpr fun h _ ↦ (eventually_all_finset _).mpr fun k _ ↦ ?_
    by_cases hh : Win 𝓊 w (V k) h
    · exact .of_forall fun E h ↦ (h hh).elim
    · filter_upwards [Ultrafilter.eventually_not.mpr (mt win_of_eventually hh)] with E hE _
      exact hE
  have h4 : ∀ᶠ E : Finset ℕ in 𝓊, ∀ h ∈ (Finset.range (lo w N)).powerset, ∀ k ∈ Finset.range N,
      Win 𝓊 w (V k) h → (h : Set ℕ) ∉ V k → Win 𝓊 w (V k) (h ∪ E.biUnion w) ∧
        rk 𝓊 w (V k) (h ∪ E.biUnion w) < rk 𝓊 w (V k) h := by
    refine (eventually_all_finset _).mpr fun h _ ↦ (eventually_all_finset _).mpr fun k _ ↦ ?_
    by_cases hh : Win 𝓊 w (V k) h ∧ (h : Set ℕ) ∉ V k
    · filter_upwards [hh.1.eventually_lt hh.2] with E hE _ _
      exact hE
    · exact .of_forall fun E h h' ↦ (hh ⟨h, h'⟩).elim
  filter_upwards [h𝓊 N, h1, h2, h3, h4] with E h0 h1 h2 h3 h4
  exact ⟨h0.1, h0.2, h1, h2, h3, h4⟩

end Generic

end TopologyByExample.OpenProblems.Resolved.BlockSequences
