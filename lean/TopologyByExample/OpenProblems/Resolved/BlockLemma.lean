/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockDichotomy

/-!
# Uniformizing a sequence of open families along a block sequence

Let a block sequence, a countable collection `S` of sets of natural numbers that contains all sets
almost equal to the union of the blocks, and a sequence of open families be given such that every
finite subset of `S` is contained in infinitely many of the families. We find a coarser block
sequence and a subsequence of the families such that every member of `S` lies in almost all families
of the subsequence, and for every set that is almost equal to a union of infinitely many new blocks
the indices of the families it belongs to are, up to finitely many, all indices or the indices of
the blocks used.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.BlockSequences

/-- The union of all blocks. -/
def tot (z : ℕ → Finset ℕ) : Set ℕ := {m | ∃ i, m ∈ z i}

/-- The union of the blocks with index in a set. -/
def uni (z : ℕ → Finset ℕ) (s : Set ℕ) : Set ℕ := {m | ∃ i ∈ s, m ∈ z i}

/-- Two sets of natural numbers have the same large elements. -/
def Same (t t' : Set ℕ) : Prop := ∀ᶠ m in atTop, (m ∈ t ↔ m ∈ t')

theorem uni_univ (z : ℕ → Finset ℕ) : uni z univ = tot z := by simp [uni, tot]

/-- One step in the choice of a subsequence. -/
theorem exists_step {z : ℕ → Finset ℕ} (hz : IsBlock z) {τ : ℕ → Set ℕ}
    (hτ : ∀ t, Same t (tot z) → t ∈ range τ) {U : ℕ → Set (Set ℕ)} (hU : ∀ n, PrefixOpen (U n))
    (hinf : ∀ F : Set (Set ℕ), F.Finite → F ⊆ range τ → {n | ∀ t ∈ F, t ∈ U n}.Infinite)
    (k i q : ℕ) : ∃ p > q, ∃ i' > i, (∀ l < k, τ l ∈ U p) ∧
      ∀ a : Set ℕ, (∀ m, lo z i ≤ m → m < lo z i' → (m ∈ a ↔ m ∈ tot z)) → a ∈ U p := by
  let T (h : Finset ℕ) : Set ℕ := ↑h ∪ {m | m ∈ tot z ∧ lo z i ≤ m}
  let A : Finset (Finset ℕ) := (Finset.range (lo z i)).powerset
  obtain ⟨p, hp, hqp⟩ := (hinf (T '' A ∪ τ '' Iio k)
    ((A.finite_toSet.image T).union ((finite_Iio k).image τ)) (union_subset (by
      rintro _ ⟨h, hh, rfl⟩
      refine hτ _ ?_
      filter_upwards [eventually_ge_atTop (lo z i)] with m hm
      have h1 : m ∉ h := fun h1 ↦
        hm.not_gt (Finset.mem_range.mp (Finset.mem_powerset.mp hh h1))
      simp [T, h1, hm]) (image_subset_range τ _))).exists_gt q
  have h1 (h) (hh : h ∈ A) : T h ∈ U p := hp _ (.inl (mem_image_of_mem T hh))
  choose! l hl using fun h (hh : h ∈ A) ↦ hU p _ (h1 h hh)
  refine ⟨p, hqp, max (i + 1) (A.sup l), lt_max_of_lt_left i.lt_succ_self,
    fun j hj ↦ hp _ (.inr (mem_image_of_mem τ hj)), fun a ha ↦ ?_⟩
  classical
  let h : Finset ℕ := (Finset.range (lo z i)).filter (· ∈ a)
  have hh : h ∈ A := Finset.mem_powerset.mpr (Finset.filter_subset _ _)
  refine hl h hh a fun n hn ↦ ?_
  have h2 : n < lo z (max (i + 1) (A.sup l)) :=
    hn.trans_le ((Finset.le_sup hh).trans ((le_max_right _ _).trans hz.lo_strictMono.le_apply))
  rcases lt_or_ge n (lo z i) with h3 | h3
  · simp [T, h, h3, h3.not_ge]
  · simp [T, h, h3, h3.not_gt, ha n h3 h2]

/-- The main lemma on block sequences. -/
theorem exists_uniform {z : ℕ → Finset ℕ} (hz : IsBlock z) {S : Set (Set ℕ)} (hS : S.Countable)
    (hzS : ∀ t, Same t (tot z) → t ∈ S) {U : ℕ → Set (Set ℕ)} (hU : ∀ n, PrefixOpen (U n))
    (hinf : ∀ F : Set (Set ℕ), F.Finite → F ⊆ S → {n | ∀ t ∈ F, t ∈ U n}.Infinite) :
    ∃ (z' : ℕ → Finset ℕ) (n : ℕ → ℕ), IsBlock z' ∧ (∀ j, ∃ E : Finset ℕ, z' j = E.biUnion z) ∧
      StrictMono n ∧ (∀ t ∈ S, ∀ᶠ j in atTop, t ∈ U (n j)) ∧
      ∀ s : Set ℕ, s.Infinite → ∀ t, Same t (uni z' s) →
        (∀ᶠ j in atTop, t ∈ U (n j)) ∨ ∀ᶠ j in atTop, (t ∈ U (n j) ↔ j ∈ s) := by
  obtain ⟨τ, rfl⟩ := hS.exists_eq_range ⟨tot z, hzS _ (.of_forall fun _ ↦ Iff.rfl)⟩
  choose P hP I hI hτP hPa using exists_step hz hzS hU hinf
  let st : ℕ → ℕ × ℕ := Nat.rec (0, 0) fun k q ↦ (I k q.1 q.2, P k q.1 q.2)
  let i (k : ℕ) : ℕ := (st k).1
  let p (k : ℕ) : ℕ := P k (st k).1 (st k).2
  have hi : StrictMono i := strictMono_nat_of_lt_succ fun k ↦ hI k _ _
  have hp : StrictMono p := strictMono_nat_of_lt_succ fun k ↦ hP (k + 1) _ _
  let w (k : ℕ) : Finset ℕ := (Finset.Ico (i k) (i (k + 1))).biUnion z
  have hwz {k m : ℕ} (hm : m ∈ w k) : lo z (i k) ≤ m ∧ m < lo z (i (k + 1)) ∧ m ∈ tot z := by
    obtain ⟨j, hj, hm⟩ := Finset.mem_biUnion.mp hm
    rw [Finset.mem_Ico] at hj
    exact ⟨hz.lo_le hj.1 hm, hz.lt_lo hj.2 hm, j, hm⟩
  have hw : IsBlock w := by
    refine ⟨fun k ↦ ?_, fun {k l} hkl a ha b hb ↦ ?_⟩
    · obtain ⟨m, hm⟩ := hz.nonempty (i k)
      exact ⟨m, Finset.mem_biUnion.mpr
        ⟨i k, Finset.mem_Ico.mpr ⟨le_rfl, hi k.lt_succ_self⟩, hm⟩⟩
    · exact (hwz ha).2.1.trans_le
        ((hz.lo_strictMono.monotone (hi.monotone hkl)).trans (hwz hb).1)
  have hwm {k m : ℕ} (h1 : lo z (i k) ≤ m) (h2 : m < lo z (i (k + 1))) (hm : m ∈ tot z) :
      m ∈ w k := by
    obtain ⟨j, hj⟩ := hm
    refine Finset.mem_biUnion.mpr ⟨j, Finset.mem_Ico.mpr ⟨?_, ?_⟩, hj⟩
    · by_contra hc
      exact h1.not_gt (hz.lt_lo (not_le.mp hc) hj)
    · by_contra hc
      exact h2.not_ge (hz.lo_le (not_lt.mp hc) hj)
  obtain ⟨𝓊, N, e, H⟩ := exists_isGenericSeq hw (V := fun k ↦ U (p k)) fun k ↦ hU _
  have hfirst (j : ℕ) : N j ≤ first (e j) ∧ first (e j) < N (j + 1) :=
    ⟨(H.generic j).le _ (first_mem (H.generic j).nonempty),
      H.lt j _ (first_mem (H.generic j).nonempty)⟩
  have hjf (j : ℕ) : j ≤ first (e j) := H.strictMono.le_apply.trans (hfirst j).1
  refine ⟨fun j ↦ (e j).biUnion w, fun j ↦ p (first (e j)), H.isBlock, fun j ↦
    ⟨_, (Finset.biUnion_biUnion _ _ _).symm⟩, strictMono_nat_of_lt_succ fun j ↦
      hp ((hfirst j).2.trans_le (hfirst (j + 1)).1), ?_, fun s hs t ht ↦ ?_⟩
  · rintro _ ⟨l, rfl⟩
    filter_upwards [eventually_gt_atTop l] with j hj
    exact hτP _ _ _ l (hj.trans_le (hjf j))
  · have h1 : ∀ᶠ j in atTop, j ∈ s → t ∈ U (p (first (e j))) := by
      obtain ⟨J, hJ⟩ := eventually_atTop.mp ht
      filter_upwards [eventually_ge_atTop J] with j hj hjs
      refine hPa _ _ _ t fun m hm hm' ↦ (hJ m ?_).trans ⟨?_, fun hmt ↦ ?_⟩
      · exact hj.trans ((hjf j).trans (hi.le_apply.trans (hz.lo_strictMono.le_apply.trans hm)))
      · rintro ⟨_, _, hm⟩
        obtain ⟨k, _, hm⟩ := Finset.mem_biUnion.mp hm
        exact (hwz hm).2.2
      · exact ⟨j, hjs, Finset.mem_biUnion.mpr
          ⟨_, first_mem (H.generic j).nonempty, hwm hm hm' hmt⟩⟩
    refine (H.eventually_or hs ht).imp (fun h2 ↦ ?_) fun h2 ↦ ?_
    · filter_upwards [h1, h2] with j h1 h2
      exact (em (j ∈ s)).elim h1 h2
    · filter_upwards [h1, h2] with j h1 h2
      exact ⟨fun h ↦ by_contra fun hj ↦ h2 hj h, h1⟩

end TopologyByExample.OpenProblems.Resolved.BlockSequences
