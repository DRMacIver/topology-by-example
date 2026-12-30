/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Forcing.Principles.Meagre
public import TopologyByExample.Forcing.SequentialModels.FreeIteration
public import TopologyByExample.Forcing.Iteration.Iterand.SmallNames
public import TopologyByExample.Forcing.Universe.AllLargePower
public import TopologyByExample.Forcing.Constructible.DiamondStat.Model
public import TopologyByExample.OpenProblems.Resolved.SilverModelSequence
public import TopologyByExample.Forcing.PartitionForcing.Iterate
public import TopologyByExample.Forcing.PartitionForcing.NowhereDense
public import TopologyByExample.Forcing.IndependentSplitting.Uniform
import TopologyByExample.Forcing.FormulaMeta.ElemTactic
import TopologyByExample.Forcing.Poset.Inclusion
import TopologyByExample.Forcing.Definability.Tail
import TopologyByExample.Forcing.CreatureQSet.Primitive
import Mathlib.Topology.Instances.CantorSet

/-!
# Fusion for the forcing that destroys nowhere dense ultrafilters

We use the order of Raghavan and Steprāns, *Nowhere dense ultrafilters and some weak
forms of selectivity*, §2. We fuse two sequences of conditions with matching tails.
Each takes turns deciding a dense set while the other changes only at high levels.
Thus the two fibres over zero grow disjointly, so at least one sequence admits a limit.

The countable support iteration guesses ultrafilter traces as diagonal relations at
limit stages. The generic rows rule out discreteness for each guessed trace. The
slalom property covers the body of each nowhere dense tree in the final extension by
the body of a nowhere dense tree in the ground model.

Parts of this construction adapt the library proofs on pure pairs by Gemini (Google's
AI model), iterand formulas, described orders and sequential models by Claude
(Anthropic's AI model), under the direction of David R. MacIver, and the Silver model
construction by GPT-6.3 Astra (OpenAI's AI model) under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3005

open Filter Set

/-- A matrix of binary suffixes. Row n has a still undetermined prefix of length d n.
The bits outside the suffix are ignored. -/
structure Matrix where
  /-- Free lengths. -/
  d : ℕ → ℕ
  /-- Assigned values. -/
  bit : ℕ → ℕ → Bool

namespace Matrix

variable {p q r : Matrix} {k : ℕ} {U : Ultrafilter ℕ}

/-- The admissible matrices for the ideal dual to U. -/
def Good (U : Ultrafilter ℕ) (p : Matrix) : Prop :=
  (∀ n, p.d n ≤ n) ∧ ∀ k, ∀ᶠ n in U, p.d n ≠ k

/-- Extension preserves links between equal free lengths. -/
structure Below (q p : Matrix) : Prop where
  /-- Free lengths may decrease. -/
  le : ∀ n, q.d n ≤ p.d n
  /-- Old assignments are kept. -/
  keep : ∀ n i, p.d n ≤ i → i < n → q.bit n i = p.bit n i
  /-- Equal free lengths remain equal. -/
  link : ∀ n m, p.d n = p.d m → q.d n = q.d m
  /-- Equal free lengths receive equal new bits. -/
  agree : ∀ n m, p.d n = p.d m → ∀ i, q.d n ≤ i → i < p.d n → q.bit n i = q.bit m i

theorem Below.refl (p : Matrix) : Below p p :=
  ⟨fun _ ↦ le_rfl, fun _ _ _ _ ↦ rfl, fun _ _ h ↦ h,
    fun _ _ _ _ h h' ↦ (h'.not_ge h).elim⟩

theorem Below.trans (h : Below r q) (g : Below q p) (hp : Good U p) : Below r p := by
  refine ⟨fun n ↦ (h.le n).trans (g.le n), fun n i hi hn ↦
    (h.keep n i ((g.le n).trans hi) hn).trans (g.keep n i hi hn),
    fun n m he ↦ h.link n m (g.link n m he), fun n m he i hi hn ↦ ?_⟩
  rcases lt_or_ge i (q.d n) with hlt | hge
  · exact h.agree n m (g.link n m he) i hi hlt
  rw [h.keep n i hge (hn.trans_le (hp.1 n)), h.keep m i (g.link n m he ▸ hge)
    (hn.trans_le (he.le.trans (hp.1 m)))]
  exact g.agree n m he i hge hn

theorem Good.high (h : Good U p) (k : ℕ) : ∀ᶠ n in U, k ≤ p.d n := by
  induction k with
  | zero => exact Eventually.of_forall fun _ ↦ Nat.zero_le _
  | succ k ih =>
    filter_upwards [ih, h.2 k] with n hn hne
    omega

/-- A finite choice of bits for each short row length. -/
abbrev Plan (k : ℕ) := Fin k → Fin k → Bool

/-- Extend a partial plan by zero. -/
def val (a : Plan k) (j i : ℕ) :=
  if h : j < k then if l : i < k then a ⟨j, h⟩ ⟨i, l⟩ else false else false

/-- Fill in all short rows according to a plan. -/
def assign (p : Matrix) (a : Plan k) : Matrix where
  d n := if p.d n < k then 0 else p.d n
  bit n i := if i < p.d n then val a (p.d n) i else p.bit n i

private theorem assign_good (h : Good U p) (a : Plan k) : Good U (assign p a) := by
  refine ⟨fun n ↦ ?_, fun j ↦ ?_⟩
  · simp only [assign]
    split
    · omega
    exact h.1 n
  filter_upwards [h.high k, h.2 j] with n hn he
  simpa [assign, hn.not_gt] using he

private theorem assign_below (p : Matrix) (a : Plan k) : Below (assign p a) p := by
  refine ⟨fun n ↦ ?_, fun n i hi _ ↦ ?_, fun n m he ↦ ?_, fun n m he i _ h ↦ ?_⟩
  · simp only [assign]
    split <;> omega
  · simp [assign, hi.not_gt]
  · simp [assign, he]
  · simp [assign, h, ← he]

/-- A step which leaves old nonzero free lengths below k unchanged and adds no new
rows with those lengths. -/
structure Protect (k : ℕ) (q p : Matrix) : Prop extends Below q p where
  /-- Nonzero short lengths stay fixed. -/
  old : ∀ n, p.d n < k → q.d n = p.d n
  /-- New nonzero lengths start at k. -/
  new : ∀ n, k ≤ p.d n → q.d n ≠ 0 → k ≤ q.d n

/-- Restore the short rows of the earlier condition. -/
def restore (p q : Matrix) (k : ℕ) : Matrix where
  d n := if p.d n < k then p.d n else q.d n
  bit n i := if p.d n < k then p.bit n i else q.bit n i

private theorem restore_step (hp : Good U p) (hq : Good U q) (a : Plan k)
    (h : Below q (assign p a)) (hz : ∀ n, q.d n < k → q.d n = 0) :
    Good U (restore p q k) ∧ Protect k (restore p q k) p ∧
      Below (assign (restore p q k) a) q := by
  have g := h.trans (assign_below p a) hp
  have tiny (n) (hn : p.d n < k) : q.d n = 0 :=
    Nat.eq_zero_of_le_zero (by simpa [assign, hn] using h.le n)
  have heq (n) : (assign (restore p q k) a).d n = q.d n := by
    by_cases hs : p.d n < k
    · simp [assign, restore, hs, tiny n hs]
    simp only [assign, restore, ite_eq_right hs]
    split
    · exact (hz n ‹_›).symm
    rfl
  refine ⟨⟨fun n ↦ ?_, fun j ↦ ?_⟩, ⟨⟨fun n ↦ ?_, fun n i hi hn ↦ ?_,
    fun n m e ↦ ?_, fun n m e i hi hn ↦ ?_⟩, fun n hn ↦ ?_, fun n hn hn' ↦ ?_⟩,
    ⟨fun n ↦ (heq n).le, fun n i hi hn ↦ ?_, fun n m e ↦ by rw [heq, heq, e],
      fun n m _ i hi hn ↦ (hn.not_ge (heq n ▸ hi)).elim⟩⟩
  · simp only [restore]
    split
    · exact hp.1 n
    exact hq.1 n
  · filter_upwards [hp.high k, hq.2 j] with n hn he
    simpa [restore, hn.not_gt] using he
  · simp only [restore]
    split
    · exact le_rfl
    exact g.le n
  · simp only [restore]
    split
    · rfl
    exact g.keep n i hi hn
  · simp [restore, e, g.link _ _ e]
  · by_cases hl : p.d n < k
    · simp [restore, hl, hn.not_ge] at hi
    simp only [restore, ite_eq_right hl, ← e] at hi ⊢
    exact g.agree n m e i hi hn
  · simp [restore, hn]
  · simp only [restore, ite_eq_right hn.not_gt] at hn' ⊢
    exact le_of_not_gt fun he ↦ hn' (hz n he)
  by_cases hl : p.d n < k
  · have hx := h.keep n i (by simp [assign, hl]) hn
    simpa [assign, restore, hl] using hx.symm
  simp [assign, restore, hl, hi.not_gt]

private theorem Protect.refl (k : ℕ) (p : Matrix) : Protect k p p :=
  ⟨Below.refl _, fun _ _ ↦ rfl, fun _ h _ ↦ h⟩

private theorem Protect.trans (h : Protect k r q) (g : Protect k q p) (hp : Good U p) :
    Protect k r p := by
  refine ⟨h.toBelow.trans g.toBelow hp, fun n hn ↦ ?_, fun n hn he ↦ ?_⟩
  · rw [h.old n ((g.le n).trans_lt hn), g.old n hn]
  exact h.new n (g.new n hn (by have := h.le n; omega)) he

private theorem Protect.assign (h : Protect k q p) (a : Plan k) :
    Below (Matrix.assign q a) (Matrix.assign p a) := by
  have eq (n) : (Matrix.assign q a).d n =
      if p.d n < k then 0 else q.d n := by
    by_cases hn : p.d n < k
    · simp [Matrix.assign, h.old n hn, hn]
    simp only [Matrix.assign, ite_eq_right hn]
    split
    · exact (by_contra fun he ↦ (h.new n (le_of_not_gt hn) (Ne.symm he)).not_gt ‹_›)
    rfl
  refine ⟨fun n ↦ ?_, fun n i hi hn ↦ ?_, fun n m he ↦ ?_, fun n m he i hi hn ↦ ?_⟩
  · rw [eq]
    simp only [Matrix.assign]
    split
    · exact le_rfl
    exact h.le n
  · by_cases hl : i < p.d n
    · have hs : p.d n < k := by
        by_contra hn'
        simp [Matrix.assign, hn', hl.not_ge] at hi
      simp [Matrix.assign, h.old n hs, hl]
    simp [Matrix.assign, hl, (h.le n |>.trans (le_of_not_gt hl)).not_gt,
      h.keep n i (le_of_not_gt hl) hn]
  · rw [eq, eq]
    simp only [Matrix.assign] at he
    split_ifs at he ⊢ <;> first | exact h.link n m he | omega
  · rw [eq] at hi
    simp only [Matrix.assign] at he hn
    split_ifs at hi he hn <;> try omega
    have hq := h.link n m he
    simp [Matrix.assign, hi.not_gt, ← hq, h.agree n m he i hi hn]

/-- Every further extension admits a common strengthening with a member. -/
def Predense (U : Ultrafilter ℕ) (p : Matrix) (W : Set Matrix) : Prop :=
  ∀ r, Good U r → Below r p → ∃ t ∈ W, Good U t ∧ ∃ s, Good U s ∧ Below s r ∧ Below s t ∧
    (s = r ∨ ∃ k : ℕ, s = assign r (fun _ _ : Fin k ↦ false))

/-- Copy the new bits, retaining at least k free bits on long rows. -/
def follow (k : ℕ) (q r : Matrix) : Matrix where
  d n := if q.d n < k then q.d n else max k (r.d n)
  bit n i := if i < q.d n then r.bit n i else q.bit n i

/-- The closure needed for the suborder on which decisions are made. -/
structure Closed (M : Set Matrix) : Prop where
  /-- Plans are finite. -/
  assigns : ∀ {p} {k : ℕ}, p ∈ M → ∀ a : Plan k, assign p a ∈ M
  /-- Short rows may be reset. -/
  restores : ∀ {p q}, p ∈ M → q ∈ M → ∀ k, restore p q k ∈ M
  /-- Free lengths can be synchronized. -/
  follows : ∀ {p q}, p ∈ M → q ∈ M → ∀ k, follow k p q ∈ M

/-- Density relative to M. -/
def DenseIn (U : Ultrafilter ℕ) (M D : Set Matrix) : Prop :=
  ∀ p ∈ M, Good U p → ∃ q ∈ D, Good U q ∧ q ∈ M ∧ Below q p

variable {M : Set Matrix}

private theorem prepare {D : Set Matrix} (hm : Closed M) (hd : DenseIn U M D)
    (hp : Good U p) (hpM : p ∈ M)
    (F : Finset (Plan k)) :
    ∃ q, Good U q ∧ q ∈ M ∧ Protect k q p ∧ ∃ W : Finset Matrix,
      (W : Set Matrix) ⊆ D ∧ W.card ≤ F.card ∧
        ∀ a ∈ F, ∃ t ∈ W, Good U t ∧ Below (assign q a) t := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨_, hp, hpM, .refl _ _, ∅, by simp⟩
  | @insert a F ha ih =>
    obtain ⟨q, hq, hqM, hqp, W, hw, hc, h⟩ := ih
    obtain ⟨r, hr, hrg, hrM, hrq⟩ := hd _ (hm.assigns hqM a) (assign_good hq a)
    obtain ⟨hs, hsq, hs'⟩ := restore_step hq (assign_good hrg a) a
      ((assign_below r a).trans hrq (assign_good hq a)) (by
        intro n hn
        simp only [assign] at hn ⊢
        split_ifs at hn ⊢ <;> omega)
    refine ⟨_, hs, hm.restores hqM (hm.assigns hrM a) k, hsq.trans hqp hp,
      insert r W, ?_, ?_, fun b hb ↦ ?_⟩
    · simpa using (Set.insert_subset hr hw)
    · rw [Finset.card_insert_of_notMem ha]
      exact (Finset.card_insert_le _ _).trans (Nat.succ_le_succ hc)
    rcases Finset.mem_insert.mp hb with rfl | hb
    · exact ⟨_, Finset.mem_insert_self _ _, hrg, hs'.trans (assign_below _ _) hrg⟩
    obtain ⟨t, ht, htg, htq⟩ := h b hb
    exact ⟨t, Finset.mem_insert_of_mem ht, htg, (hsq.assign b).trans htq htg⟩

private theorem compatible (h : Below r p) (k : ℕ) :
    ∃ a : Plan k, Below (assign r (fun _ _ : Fin k ↦ false)) (assign p a) := by
  classical
  let z : Plan k := fun _ _ ↦ false
  let s := assign r z
  have hle (n) : s.d n ≤ r.d n := (assign_below _ _).le n
  have hs (n) (hn : p.d n < k) : s.d n = 0 := by
    simp [s, assign, (h.le n).trans_lt hn]
  have link (n m) (he : p.d n = p.d m) : s.d n = s.d m :=
    (assign_below r z).link n m (h.link n m he)
  have agree (n m) (he : p.d n = p.d m) (i) (_hi : s.d n ≤ i) (hn : i < p.d n) :
      s.bit n i = s.bit m i := by
    by_cases hl : i < r.d n
    · simp [s, assign, hl, ← h.link n m he]
    simp [s, assign, hl, ← h.link n m he, h.agree n m he i (le_of_not_gt hl) hn]
  let a : Plan k := fun j i ↦ if h : ∃ n, p.d n = j.val then s.bit h.choose i else false
  refine ⟨a, ⟨fun n ↦ ?_, fun n i hi hn ↦ ?_, fun n m he ↦ ?_, fun n m he i hi hn ↦ ?_⟩⟩
  · by_cases hl : p.d n < k
    · exact (hs n hl).le.trans (Nat.zero_le _)
    simpa [s, assign, hl] using (show s.d n ≤ p.d n from (hle n).trans (h.le n))
  · by_cases hl : i < p.d n
    · have hk : p.d n < k := by
        by_contra hh
        simp [assign, hh, hl.not_ge] at hi
      have he : ∃ m, p.d m = p.d n := ⟨n, rfl⟩
      have hval := agree n he.choose he.choose_spec.symm i (by rw [hs n hk]; omega) hl
      change s.bit n i = (assign p a).bit n i
      simp only [assign, ite_eq_left hl, val, dite_eq_left hk, dite_eq_left (hl.trans hk),
        a, dite_eq_left he]
      exact hval
    rw [(assign_below r z).keep _ _ ((h.le n).trans (le_of_not_gt hl)) hn]
    simp [assign, hl, h.keep n i (le_of_not_gt hl) hn]
  · change s.d n = s.d m
    simp only [assign] at he
    split_ifs at he <;> first | exact link n m he | rw [hs n (by omega), hs m (by omega)]
  simp only [assign] at he hn
  split_ifs at he hn <;> try omega
  exact agree _ _ he _ hi hn

private theorem step {D : Set Matrix} (hm : Closed M) (hd : DenseIn U M D)
    (hp : Good U p) (hpM : p ∈ M) (k : ℕ) :
    ∃ q, Good U q ∧ q ∈ M ∧ Protect k q p ∧ ∃ W : Finset Matrix,
      (W : Set Matrix) ⊆ D ∧ W.card ≤ 2 ^ (k * k) ∧ Predense U q W := by
  classical
  obtain ⟨q, hq, hqM, hqp, W, hw, hc, h⟩ := prepare hm hd hp hpM (Finset.univ : Finset (Plan k))
  refine ⟨q, hq, hqM, hqp, W, hw, ?_, fun r hr hrq ↦ ?_⟩
  · simpa only [Plan, Finset.card_univ, Fintype.card_fun, Fintype.card_fin, Fintype.card_bool,
      ← pow_mul] using hc
  obtain ⟨a, ha⟩ := compatible hrq k
  obtain ⟨t, ht, htg, htq⟩ := h a (Finset.mem_univ _)
  exact ⟨t, ht, htg, _, assign_good hr _, assign_below _ _, ha.trans htq htg, .inr ⟨k, rfl⟩⟩

/-! ### Synchronizing the two fusion sequences -/

private def Sync (k : ℕ) (p q : Matrix) : Prop :=
  ∀ n, k ≤ p.d n ∨ k ≤ q.d n → p.d n = q.d n

private theorem Sync.symm (h : Sync k p q) : Sync k q p :=
  fun n hn ↦ (h n hn.symm).symm

private theorem sync_step (hq : Good U q) (hr : Good U r)
    (h : Sync k p q) (g : Protect k r p) (hk : 0 < k) :
    Good U (follow k q r) ∧ Protect k (follow k q r) q ∧ Sync (k + 1) r (follow k q r) ∧
      ∀ n, (follow k q r).d n = 0 → q.d n = 0 := by
  have he (n) (hn : k ≤ q.d n) : p.d n = q.d n := h n (.inr hn)
  have le (n) : (follow k q r).d n ≤ q.d n := by
    simp only [follow]
    split
    · exact le_rfl
    exact max_le (by omega) ((g.le n).trans_eq (he n (by omega)))
  refine ⟨⟨fun n ↦ (le n).trans (hq.1 n), fun j ↦ ?_⟩, ⟨⟨le, fun n i hi _ ↦ ?_,
    fun n m e ↦ ?_, fun n m e i hi hn ↦ ?_⟩, fun n hn ↦ ?_, fun n hn _ ↦ ?_⟩,
    fun n hn ↦ ?_, fun n hn ↦ ?_⟩
  · filter_upwards [hq.high k, hr.high k, hr.2 j] with n hn hm hj
    simpa [follow, hn.not_gt, max_eq_right hm] using hj
  · simp [follow, hi.not_gt]
  · by_cases hl : q.d n < k
    · simp [follow, ← e, hl]
    have e' := (he n (by omega)).trans (e.trans (he m (by omega)).symm)
    simp [follow, e, g.link n m e']
  · simp only [follow] at hi ⊢
    split_ifs at hi ⊢ <;> try omega
    have e' := (he n (by omega)).trans (e.trans (he m (by omega)).symm)
    exact g.agree n m e' i (by omega) (by rw [he n (by omega)]; exact hn)
  · simp [follow, hn]
  · simp [follow, hn.not_gt]
  · have := g.le n
    simp only [follow] at hn ⊢
    split_ifs at hn ⊢
    · have h' := h n (.inl (by omega))
      omega
    omega
  simp only [follow] at hn
  split_ifs at hn <;> omega

private theorem Protect.lower {j : ℕ} (h : Protect k q p) (hj : j ≤ k) : Protect j q p := by
  refine ⟨h.toBelow, fun n hn ↦ h.old n (hn.trans_le hj), fun n hn hz ↦ ?_⟩
  by_cases hl : p.d n < k
  · rwa [h.old n hl]
  exact hj.trans (h.new n (le_of_not_gt hl) hz)

private theorem Predense.down {W : Set Matrix} (h : Predense U p W) (hp : Good U p)
    (g : Below q p) : Predense U q W := fun r hr hrq ↦ h r hr (hrq.trans g hp)

private def SmallStep (U : Ultrafilter ℕ) (D : Set Matrix) (k : ℕ) (p : Matrix) :=
  ∃ W : Finset Matrix, (W : Set Matrix) ⊆ D ∧ W.card ≤ 2 ^ (k * k) ∧ Predense U p W

private structure Paired (M : Set Matrix) (U : Ultrafilter ℕ) (p : Matrix) (k : ℕ)
    (t : Matrix × Matrix) : Prop where
  fst : Good U t.1
  snd : Good U t.2
  fstM : t.1 ∈ M
  sndM : t.2 ∈ M
  sync : Sync k t.1 t.2
  free : ∀ n, t.1.d n = 0 → t.2.d n = 0 → p.d n = 0

private theorem advance {D : Set Matrix} (hm : Closed M) (hd : DenseIn U M D) (hk : 0 < k)
    {t : Matrix × Matrix} (h : Paired M U p k t) :
    ∃ t' : Matrix × Matrix, Paired M U p (k + 2) t' ∧
      Protect k t'.1 t.1 ∧ Protect k t'.2 t.2 ∧
      SmallStep U D (k + 1) t'.1 ∧ SmallStep U D (k + 1) t'.2 := by
  obtain ⟨a, ha, haM, ga, W, hw, hc, hp⟩ := step hm hd h.fst h.fstM k
  let b := follow k t.2 a
  obtain ⟨hb, gb, hs, hz⟩ := sync_step h.snd ha h.sync ga hk
  obtain ⟨c, hcc, hcM, gc, hc'⟩ := step hm hd hb (hm.follows h.sndM haM k) (k + 1)
  obtain ⟨he, ge, hs', hz'⟩ := sync_step ha hcc hs.symm gc (by omega)
  refine ⟨(_, c), ⟨he, hcc, hm.follows haM hcM _, hcM, hs'.symm, fun n hn hm ↦ ?_⟩,
    (ge.lower (Nat.le_succ k)).trans ga h.fst, (gc.lower (Nat.le_succ k)).trans gb h.snd,
    ⟨W, hw, hc.trans (Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul
      (Nat.le_succ k) (Nat.le_succ k))), hp.down ha ge.toBelow⟩, hc'⟩
  have hza := hz' n hn
  have hl : b.d n < k + 1 := by
    by_contra! hn'
    have eq := hs n (.inr hn')
    change a.d n = b.d n at eq
    omega
  have hzb := hz n ((gc.old n hl).symm.trans hm)
  have ht : t.1.d n < k := by
    by_contra! hn'
    have := h.sync n (.inl hn')
    omega
  exact h.free n ((ga.old n ht).symm.trans hza) hzb

private def diagonal (P : ℕ → Matrix) : Matrix := ⟨fun n ↦ (P n).d n, fun n i ↦ (P n).bit n i⟩

private theorem limit (P : ℕ → Matrix) (hg : ∀ j, Good U (P j))
    (hs : ∀ j, Protect (2 * j + 1) (P (j + 1)) (P j))
    (hz : ∀ᶠ n in U, ∀ j, (P j).d n ≠ 0) :
    Good U (diagonal P) ∧ ∀ j, Below (diagonal P) (P j) := by
  let q := diagonal P
  change Good U q ∧ ∀ j, Below q (P j)
  have below (j m : ℕ) (h : j ≤ m) : Below (P m) (P j) := by
    induction m, h using Nat.le_induction with
    | base => exact .refl _
    | succ m _ ih => exact (hs m).toBelow.trans ih (hg j)
  have keep (n m : ℕ) (h : n ≤ m) : (P m).d n = q.d n ∧
      ∀ i, q.d n ≤ i → i < n → (P m).bit n i = q.bit n i := by
    induction m, h using Nat.le_induction with
    | base => exact ⟨rfl, fun _ _ _ ↦ rfl⟩
    | succ m hm ih =>
      refine ⟨((hs m).old n (by have := (hg m).1 n; omega)).trans ih.1,
        fun i hi hn ↦ ((hs m).keep n i (ih.1.le.trans hi) hn).trans (ih.2 i hi hn)⟩
  have hgq : Good U q := by
    refine ⟨fun n ↦ (hg n).1 n, fun j ↦ ?_⟩
    filter_upwards [hz, (hg j).2 j] with n hn hj
    intro h
    suffices (P (max n j)).d n ≠ j from this ((keep n _ (le_max_left n j)).1.trans h)
    generalize he : max n j = m
    have hle : j ≤ m := he ▸ le_max_right _ _
    clear he
    induction m, hle using Nat.le_induction with
    | base => exact hj
    | succ m hm ih =>
      by_cases hl : (P m).d n < 2 * m + 1
      · rwa [(hs m).old n hl]
      have := (hs m).new n (le_of_not_gt hl) (hn _)
      omega
  have hle (j n) : q.d n ≤ (P j).d n :=
    (keep n _ (le_max_left n j)).1.ge.trans ((below _ _ (le_max_right n j)).le n)
  refine ⟨hgq, fun j ↦ ⟨hle j, fun n i hi hn ↦ ?_, fun n m e ↦ ?_,
    fun n m e i hi hn ↦ ?_⟩⟩
  · exact ((keep n _ (le_max_left n j)).2 i ((hle j n).trans hi) hn).symm.trans
      ((below _ _ (le_max_right n j)).keep n i hi hn)
  · let l := max (max n m) j
    rw [← (keep n l (by unfold l; omega)).1, ← (keep m l (by unfold l; omega)).1]
    exact (below j l (by unfold l; omega)).link n m e
  let l := max (max n m) j
  have h := below j l (by unfold l; omega)
  obtain ⟨en, hn'⟩ := keep n l (by unfold l; omega)
  obtain ⟨em, hm'⟩ := keep m l (by unfold l; omega)
  have hle' := ((h.link n m e).symm.le.trans en.le).trans hi
  rw [← hn' i hi (hn.trans_le ((hg j).1 n)),
    ← hm' i (em.ge.trans hle') (hn.trans_le (e.le.trans ((hg j).1 m)))]
  exact h.agree n m e i (en.le.trans hi) hn

open Topology

private theorem nowhere {D : Set (ℕ → Bool)} (hd : IsDiscrete D) : IsNowhereDense D := by
  refine isNowhereDense_iff_forall_notMem_nhds.mpr fun x hx h ↦ ?_
  obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hx' : x ∈ V := (show x ∈ V ∩ D from he.symm ▸ mem_singleton x).1
  have hh := mem_of_superset (inter_mem (hv.mem_nhds hx') h) hv.inter_closure
  rw [he, isClosed_singleton.closure_eq, ← mem_interior_iff_mem_nhds] at hh
  obtain ⟨_, ⟨y, n, rfl⟩, hxcy, hcy⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hh
      isOpen_interior
  have hxy : Function.update x n (!x n) ∈ PiNat.cylinder y n := by
    rw [PiNat.mem_cylinder_iff] at hxcy ⊢
    exact fun i hi ↦ (Function.update_of_ne hi.ne _ _).trans (hxcy i hi)
  have eq := congrFun (mem_singleton_iff.mp (interior_subset (hcy hxy))) n
  simp at eq

/-! ### Coding the order in a transitive model -/

section Internal

open Forcing Forcing.TransitiveModel Forcing.PartitionForcing Forcing.PPointLimit
open ZFSet (pair prod)

variable {V : Set ZFSet.{0}} [TransitiveModel V] {θ N a b u : ZFSet.{0}}

/-- An external ultrafilter whose restriction to the model is coded in it. -/
structure Trace (V : Set ZFSet.{0}) (U : Ultrafilter ℕ) (u : ZFSet.{0}) : Prop where
  mem : u ∈ V
  free : ∀ k : ℕ, ∀ᶠ n in (U : Filter ℕ), n ≠ k
  agrees : ∀ A ∈ V, A ⊆ ZFSet.omega → (A ∈ u ↔ ∀ᶠ n in U, zfNat n ∈ A)

private theorem allω {R : ZFSet.{0} → Prop} :
    (∀ n ∈ ZFSet.omega, R n) ↔ ∀ n, R (zfNat n) := by
  refine ⟨fun h n ↦ h _ (zfNat_mem_omega n), fun h n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact h n

private theorem exω {R : ZFSet.{0} → Prop} :
    (∃ n ∈ ZFSet.omega, R n) ↔ ∃ n, R (zfNat n) := by
  refine ⟨?_, fun ⟨n, h⟩ ↦ ⟨_, zfNat_mem_omega n, h⟩⟩
  rintro ⟨n, hn, h⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨_, h⟩

private abbrev Z := zfNat.{0} 0
private abbrev O := zfNat.{0} 1
private abbrev w := ZFSet.omega.{0}
private def base := prod w (prod (zfNat 2) w)

private theorem base_mem : base ∈ V :=
  prod_mem omega_mem (prod_mem (trans omega_mem (zfNat_mem_omega _)) omega_mem)

private def pack (L B : ZFSet.{0} → ZFSet.{0} → Prop) : ZFSet.{0} :=
  ZFSet.sep (fun t ↦ ∃ n ∈ w, ∃ i ∈ w,
    (t = pair n (pair Z i) ∧ L n i) ∨ (t = pair n (pair O i) ∧ B n i)) base

private abbrev D (x n i : ZFSet.{0}) := pair n (pair Z i) ∈ x
private abbrev B (x n i : ZFSet.{0}) := pair n (pair O i) ∈ x

private theorem pack_eq {L T : ZFSet.{0} → ZFSet.{0} → Prop} {x : ZFSet.{0}}
    (hx : x ⊆ base) (hd : ∀ n i, D x (zfNat n) (zfNat i) ↔ L (zfNat n) (zfNat i))
    (hb : ∀ n i, B x (zfNat n) (zfNat i) ↔ T (zfNat n) (zfNat i)) :
    x = pack L T := by
  apply ZFSet.ext
  intro z
  rw [pack, ZFSet.mem_sep]
  constructor
  · intro hz
    obtain ⟨n, hn, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hx hz)
    obtain ⟨k, hk, i, hi, rfl⟩ := ZFSet.mem_prod.mp ht
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (show k ∈ w from (show zfNat 2 ⊆ w from by
      exact isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)) hk)
    refine ⟨hx hz, _, zfNat_mem_omega n, _, zfNat_mem_omega i, ?_⟩
    have := zfNat_mem_iff.mp hk
    rcases (by omega : k = 0 ∨ k = 1) with rfl | rfl
    · exact .inl ⟨rfl, (hd _ _).mp hz⟩
    exact .inr ⟨rfl, (hb _ _).mp hz⟩
  rintro ⟨-, n, hn, i, hi, h⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  rcases h with ⟨rfl, h⟩ | ⟨rfl, h⟩
  · exact (hd _ _).mpr h
  exact (hb _ _).mpr h

/-- The free lengths and the rows of bits, with separate tags. -/
def code (p : Matrix) : ZFSet.{0} :=
  pack (fun x y ↦ ∃ n, x = zfNat n ∧ y = zfNat (p.d n))
    (fun x y ↦ ∃ n i, x = zfNat n ∧ y = zfNat i ∧ p.bit n i = true)

private theorem D_code (p : Matrix) (n i : ℕ) :
    D (code p) (zfNat n) (zfNat i) ↔ i = p.d n := by
  have hm : pair (zfNat n) (pair Z (zfNat i)) ∈ base :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_iff.mpr (by decide), zfNat_mem_omega _⟩⟩
  simp [D, code, pack, ZFSet.mem_sep, hm, w, exω, ZFSet.pair_inj,
    zfNat_injective.eq_iff]

private theorem B_code (p : Matrix) (n i : ℕ) :
    B (code p) (zfNat n) (zfNat i) ↔ p.bit n i = true := by
  have hm : pair (zfNat n) (pair O (zfNat i)) ∈ base :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_iff.mpr (by decide), zfNat_mem_omega _⟩⟩
  simp [B, code, pack, ZFSet.mem_sep, hm, w, exω, ZFSet.pair_inj,
    zfNat_injective.eq_iff]

private theorem code_eq {L T : ZFSet.{0} → ZFSet.{0} → Prop}
    (hd : ∀ n i, i = p.d n ↔ L (zfNat n) (zfNat i))
    (hb : ∀ n i, p.bit n i = true ↔ T (zfNat n) (zfNat i)) :
    code p = pack L T :=
  pack_eq (by unfold code pack; exact ZFSet.sep_subset) (fun n i ↦ (D_code _ _ _).trans (hd n i))
    fun n i ↦ (B_code _ _ _).trans (hb n i)

private theorem code_inj : Function.Injective code := by
  rintro ⟨d, b⟩ ⟨d', b'⟩ e
  have hd (n : ℕ) := (D_code ⟨d', b'⟩ n (d n)).mp (e ▸ (D_code ⟨d, b⟩ n (d n)).mpr rfl)
  have hb (n i : ℕ) : b n i = b' n i := by
    rw [Bool.eq_iff_iff]
    exact (B_code ⟨d, b⟩ n i).symm.trans (e.symm ▸ B_code ⟨d', b'⟩ n i)
  exact congrArg₂ Matrix.mk (funext hd) (funext fun n ↦ funext (hb n))

private def valid (u x : ZFSet.{0}) :=
  (∀ n ∈ w, ∃ d ∈ w, d ⊆ n ∧ ∀ j ∈ w, D x n j ↔ j = d) ∧
  ∀ k ∈ w, ∃ A ∈ u, A ⊆ w ∧ ∀ n ∈ w, n ∈ A ↔ ¬D x n k

private def carrier (V : Set ZFSet.{0}) [TransitiveModel V] (u : ZFSet.{0}) :=
  ZFSet.sep (valid u) (powersetIn V base)

private theorem carrier_mem (h : Trace V U u) : carrier V u ∈ V := by
  have hw : w ∈ V := omega_mem
  have hz : Z ∈ V := zfNat_mem _
  have := h.mem
  unfold carrier valid D
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem base_mem)

private theorem valid_iff (h : Trace V U u) (hp : code p ∈ V) :
    valid u (code p) ↔ Good U p := by
  simp only [valid, w, allω, exω, D_code, zfNat_subset_iff, zfNat_injective.eq_iff]
  unfold Good
  refine and_congr ⟨fun g n ↦ ?_, fun g n ↦ ⟨p.d n, g n, fun _ ↦ Iff.rfl⟩⟩
    (forall_congr' fun k ↦ ⟨?_, ?_⟩)
  · obtain ⟨i, hi, he⟩ := g n
    exact (he _ |>.mp rfl).trans_le hi
  · rintro ⟨A, ha, hw, he⟩
    filter_upwards [(h.agrees A (trans h.mem ha) hw).mp ha] with n hn
    exact Ne.symm ((he n).mp hn)
  · intro he
    let A := ZFSet.sep (fun n ↦ ¬D (code p) n (zfNat k)) w
    have hw : w ∈ V := omega_mem
    have hz : Z ∈ V := zfNat_mem _
    have hk : zfNat k ∈ V := zfNat_mem _
    have ha : A ∈ V := sep_mem_of_definable (by unfold D; zfdef) hw
    have hs : A ⊆ w := ZFSet.sep_subset
    have hf (n : ℕ) : zfNat n ∈ A ↔ ¬k = p.d n := by
      rw [ZFSet.mem_sep, D_code, and_iff_right (zfNat_mem_omega n)]
    refine ⟨A, (h.agrees A ha hs).mpr ?_, hs, hf⟩
    filter_upwards [he] with n hn
    exact (hf n).mpr hn.symm

private theorem carrier_iff (h : Trace V U u) :
    a ∈ carrier V u ↔ ∃ p, a = code p ∧ code p ∈ V ∧ Good U p := by
  classical
  rw [carrier, ZFSet.mem_sep, mem_powersetIn base_mem]
  constructor
  · rintro ⟨⟨ha, hs⟩, hv⟩
    have he := hv.1
    simp only [w, allω, exω] at he
    choose d _ hd using he
    let p : Matrix := ⟨d, fun n i ↦ decide (B a (zfNat n) (zfNat i))⟩
    have e : a = code p := by
      apply pack_eq hs
      · intro n i
        simp [hd, p, zfNat_injective.eq_iff]
      · intro n i
        simp [p, zfNat_injective.eq_iff]
    exact ⟨p, e, e ▸ ha, (valid_iff h (e ▸ ha)).mp (e ▸ hv)⟩
  rintro ⟨p, rfl, hp, hg⟩
  exact ⟨⟨hp, by unfold code pack; exact ZFSet.sep_subset⟩, (valid_iff h hp).mpr hg⟩

private def leOn (x y : ZFSet.{0}) :=
  ∀ n ∈ w, ∀ j ∈ w, ∀ l ∈ w, D x n j → D y n l →
    j ⊆ l ∧ (∀ i ∈ w, l ⊆ i → i ∈ n → (B x n i ↔ B y n i)) ∧
    ∀ m ∈ w, D y m l → D x m j ∧ ∀ i ∈ w, j ⊆ i → i ∈ l → (B x n i ↔ B x m i)

private theorem leOn_iff : leOn (code q) (code p) ↔ Below q p := by
  simp only [leOn, w, allω, D_code, B_code, zfNat_subset_iff, zfNat_mem_iff,
    ← Bool.eq_iff_iff]
  constructor
  · intro h
    have e (n) := h n (q.d n) (p.d n) rfl rfl
    exact ⟨fun n ↦ (e n).1, fun n ↦ (e n).2.1, fun n m he ↦ ((e n).2.2 m he).1,
      fun n m he ↦ ((e n).2.2 m he).2⟩
  rintro h n j l rfl rfl
  exact ⟨h.le n, h.keep n, fun m he ↦ ⟨h.link n m he, h.agree n m he⟩⟩

private theorem leOn_def : Definable2 V leOn := by
  have hw : w ∈ V := omega_mem
  have hz : Z ∈ V := zfNat_mem _
  have ho : O ∈ V := zfNat_mem _
  unfold leOn D B
  zfdef

private def start : Matrix := ⟨id, fun _ _ ↦ false⟩

private theorem start_mem : code start ∈ V := by
  have hw : w ∈ V := omega_mem
  have hz : Z ∈ V := zfNat_mem _
  have ho : O ∈ V := zfNat_mem _
  rw [code_eq (L := fun n i ↦ i = n) (T := fun n i ↦ n = i ∧ n ≠ i)
    (by simp [start, zfNat_injective.eq_iff]) (by simp [start])]
  unfold pack
  exact sep_mem_of_definable (by zfdef) base_mem

/-- The matrix poset in the transitive model. -/
def poset (h : Trace V U u) : ForcingPoset V :=
  ForcingPoset.ofRelation (carrier_mem h)
    ((carrier_iff h).mpr ⟨start, rfl, start_mem, fun _ ↦ le_rfl, h.free⟩) leOn_def
    (by rintro x hx; obtain ⟨p, rfl, -⟩ := (carrier_iff h).mp hx; exact leOn_iff.mpr (.refl _))
    (by
      intro x y z hx hy hz
      obtain ⟨q, rfl, -⟩ := (carrier_iff h).mp hx
      obtain ⟨r, rfl, -⟩ := (carrier_iff h).mp hy
      obtain ⟨p, rfl, -, hp⟩ := (carrier_iff h).mp hz
      exact fun h g ↦ leOn_iff.mpr ((leOn_iff.mp h).trans (leOn_iff.mp g) hp))
    (by
      intro x hx
      obtain ⟨p, rfl, -, hp⟩ := (carrier_iff h).mp hx
      exact leOn_iff.mpr ⟨hp.1, fun _ _ hi hn ↦ (hn.not_ge hi).elim,
        fun _ _ he ↦ congrArg p.d he, fun _ _ he _ _ _ ↦ by change _ = _ at he; cases he; rfl⟩)

private theorem le_iff (h : Trace V U u) :
    (poset h).Le (code q) (code p) ↔
      code q ∈ V ∧ Good U q ∧ code p ∈ V ∧ Good U p ∧ Below q p := by
  change pair _ _ ∈ ZFSet.pairSep leOn (carrier V u) (carrier V u) ↔ _
  simp only [ForcingPoset.mem_relation, carrier_iff h, code_inj.eq_iff, exists_eq_left',
    leOn_iff, and_assoc]

private theorem plan_mem (hm : Model V θ N) (hw : w ∈ N) (t : Plan k) :
    ∃ F ∈ N, ∀ n i, pair (zfNat n) (zfNat i) ∈ F ↔ val t n i = true := by
  classical
  have hN := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hw⟩
  let A := {v : Fin k × Fin k | t v.1 v.2 = true}
  let c (v : Fin k × Fin k) := pair (zfNat.{0} v.1.val) (zfNat v.2.val)
  have hn : c '' A ⊆ {z | z ∈ N} := by
    rintro _ ⟨v, -, rfl⟩
    exact hm.pair (hN (zfNat_mem_omega _)) (hN (zfNat_mem_omega _))
  have hf := (Set.toFinite A).image c
  obtain ⟨F, -, he⟩ := finite_mem (V := V) hf fun _ hz ↦ hm.trans (hn hz)
  refine ⟨F, hm.finite_mem hw (hf.subset fun _ h ↦ (he _).mp h)
    (fun z h ↦ hn ((he z).mp h)), fun n i ↦ ?_⟩
  rw [he]
  constructor
  · rintro ⟨⟨⟨x, hx⟩, ⟨y, hy⟩⟩, ht, h⟩
    simp only [c, ZFSet.pair_inj, zfNat_injective.eq_iff] at h
    obtain ⟨rfl, rfl⟩ := h
    simpa [val, hx, hy] using (show t ⟨x, hx⟩ ⟨y, hy⟩ = true from ht)
  intro h
  unfold val at h
  split_ifs at h with h₁ h₂
  exact ⟨(⟨n, h₁⟩, ⟨i, h₂⟩), h, rfl⟩

private theorem triple_eq (a b c s : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦
    ρ s = pair (ρ a) (pair (ρ b) (ρ c)) :=
  (PureDelta0.bex_pair s ((PureDelta0.eq 1 (a + 2)).and
    (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ ↦
      ⟨fun ⟨u, v, h, hu, hv⟩ ↦ (show u = ρ a from hu) ▸ (show v = _ from hv) ▸ h,
        fun h ↦ ⟨ρ a, pair (ρ b) (ρ c), h, rfl, rfl⟩⟩

private theorem closed_elem (hm : Model V θ N) (hw : w ∈ N) :
    Closed {p | code p ∈ N} := by
  have hθ := hm.mem
  have hreg := hm.regular
  have hω := hm.omega
  have hel := hm.elem.2.2
  have hn (i : ℕ) := elemSubmodel_omega_subset hθ hreg hω hel ⟨_, hw⟩ (zfNat_mem_omega i)
  have hz : Z ∈ N := hn _
  have ho : O ∈ N := hn _
  have hbase : base ∈ N := hm.prod_mem hw (hm.prod_mem (hn _) hw)
  constructor
  · intro p k hp t
    change code p ∈ N at hp
    change code (assign p t) ∈ N
    have hk := hn k
    obtain ⟨F, hF, ht⟩ := plan_mem hm hw t
    let L := fun n i ↦ ∃ j ∈ w, D (code p) n j ∧
      ((j ∈ zfNat k ∧ i = Z) ∨ (j ∉ zfNat k ∧ i = j))
    let T := fun n i ↦ ∃ j ∈ w, D (code p) n j ∧
      ((i ∈ j ∧ pair j i ∈ F) ∨ (i ∉ j ∧ B (code p) n i))
    rw [code_eq (L := L) (T := T) ?_ ?_]
    · unfold pack L T D B
      elem_sep_mem [pair_pair_mem, triple_eq]
    · intro n i
      simp [L, Z, w, exω, D_code, zfNat_injective.eq_iff, zfNat_mem_iff, assign]
      split <;> grind
    intro n i
    simp [T, w, exω, D_code, B_code, ht, zfNat_mem_iff, assign]
    split <;> grind
  · intro p q hp hq k
    change code p ∈ N at hp
    change code q ∈ N at hq
    change code (restore p q k) ∈ N
    have hk := hn k
    let L := fun n i ↦ ∃ j ∈ w, D (code p) n j ∧
      ((j ∈ zfNat k ∧ i = j) ∨ (j ∉ zfNat k ∧ D (code q) n i))
    let T := fun n i ↦ ∃ j ∈ w, D (code p) n j ∧
      ((j ∈ zfNat k ∧ B (code p) n i) ∨ (j ∉ zfNat k ∧ B (code q) n i))
    rw [code_eq (L := L) (T := T) ?_ ?_]
    · unfold pack L T D B
      elem_sep_mem [pair_pair_mem, triple_eq]
    · intro n i
      simp [L, w, exω, D_code, zfNat_mem_iff, zfNat_injective.eq_iff, restore]
      split <;> omega
    intro n i
    simp [T, w, exω, D_code, B_code, zfNat_mem_iff, restore]
    split <;> grind
  · intro p q hp hq k
    change code p ∈ N at hp
    change code q ∈ N at hq
    change code (follow k p q) ∈ N
    have hk := hn k
    let L := fun n i ↦ ∃ j ∈ w, D (code p) n j ∧ ∃ l ∈ w, D (code q) n l ∧
      ((j ∈ zfNat k ∧ i = j) ∨ (j ∉ zfNat k ∧
       ((l ∈ zfNat k ∧ i = zfNat k) ∨ (l ∉ zfNat k ∧ i = l))))
    let T := fun n i ↦ ∃ j ∈ w, D (code p) n j ∧
      ((i ∈ j ∧ B (code q) n i) ∨ (i ∉ j ∧ B (code p) n i))
    rw [code_eq (L := L) (T := T) ?_ ?_]
    · unfold pack L T D B
      elem_sep_mem [pair_pair_mem, triple_eq]
    · intro n i
      simp [L, w, exω, D_code, zfNat_mem_iff, zfNat_injective.eq_iff, follow]
      split <;> omega
    intro n i
    simp [T, w, exω, D_code, B_code, zfNat_mem_iff, follow]
    split <;> grind

private theorem assign_mem (hp : code p ∈ V) (t : Plan k) : code (assign p t) ∈ V := by
  obtain ⟨_, _, hm, h⟩ := exists_model (singleton_mem hp) (isCountableIn_singleton hp)
  have hpN := h (ZFSet.mem_singleton.mpr rfl)
  exact hm.trans ((closed_elem hm (hm.omega_mem hpN)).assigns hpN t)

private theorem mem_iff (h : Trace V U u) : code p ∈ (poset h).P ↔ code p ∈ V ∧ Good U p := by
  change code p ∈ carrier V u ↔ _
  simp only [carrier_iff h, code_inj.eq_iff, exists_eq_left']

/-! ### Constructing the fusion sequence inside the model -/

private theorem internal_meets (h : Trace V U u) {E : ZFSet.{0}} (j : ℕ)
    (he : ∀ n a, pair n a ∈ E → a ∈ N ∧ a ∈ (poset h).P)
    (hh : ∃ W : Finset Matrix, (W : Set Matrix) ⊆ {r | pair (zfNat j) (code r) ∈ E} ∧
      W.card ≤ 2 ^ j ∧ Predense U p W) :
    ∃ A ∈ powersetIn V (poset h).P, Silver.Meets (poset h) E (zfNat j) (code p) A := by
  classical
  obtain ⟨W, hw, hc, hpre⟩ := hh
  let C := W.image code
  have hd (a) (ha : a ∈ C) : pair (zfNat j) a ∈ E := by
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp ha
    exact hw hr
  have hs (a) (ha : a ∈ C) := (he _ _ (hd a ha)).2
  obtain ⟨A, ha, hA⟩ := finite_mem (V := V) C.finite_toSet fun x hx ↦
    trans (poset h).P_mem (hs x hx)
  refine ⟨A, (mem_powersetIn (poset h).P_mem).mpr
    ⟨ha, fun x hx ↦ hs x ((hA x).mp hx)⟩, ?_, fun x hx ↦ hd x ((hA x).mp hx),
    fun x hx hxq ↦ ?_⟩
  · apply (hasInjectionIn_iff_size ha (powersetIn_mem (trans omega_mem (zfNat_mem_omega j)))
      (by rw [size_powersetIn]; simp)).mpr
    have eq : {x | x ∈ A} = (C : Set ZFSet.{0}) := Set.ext hA
    rw [size_powersetIn, size, eq, Set.encard_coe_eq_coe_finsetCard]
    exact_mod_cast (Finset.card_image_le.trans hc : C.card ≤ 2 ^ j)
  obtain ⟨r, rfl, hr, hgr⟩ := (carrier_iff h).mp hx
  obtain ⟨t, ht, hgt, s, hgs, hsr, hst, hh⟩ := hpre r hgr ((le_iff h).mp hxq).2.2.2.2
  have htc : code t ∈ C := Finset.mem_image_of_mem code ht
  have htV := ((mem_iff h).mp (hs _ htc)).1
  have hsV : code s ∈ V := by
    rcases hh with rfl | ⟨k, rfl⟩
    · exact hr
    exact assign_mem hr _
  exact ⟨code t, (hA _).mpr htc, code s, (mem_iff h).mpr ⟨hsV, hgs⟩,
    (le_iff h).mpr ⟨hsV, hgs, hr, hgr, hsr⟩, (le_iff h).mpr ⟨hsV, hgs, htV, hgt, hst⟩⟩

private def cut (j : ℕ) := (2 * j + 2) * (2 * j + 2)

private def shield (k x y : ZFSet.{0}) :=
  ∀ n ∈ w, ∀ i ∈ w, ∀ j ∈ w, D x n i → D y n j →
    (j ∈ k → i = j) ∧ (k ⊆ j → i ≠ Z → k ⊆ i)

private theorem shield_iff :
    shield (zfNat k) (code q) (code p) ↔
      (∀ n, p.d n < k → q.d n = p.d n) ∧ (∀ n, k ≤ p.d n → q.d n ≠ 0 → k ≤ q.d n) := by
  simp only [shield, w, allω, D_code, Z, zfNat_mem_iff, zfNat_subset_iff,
    Ne, zfNat_injective.eq_iff]
  exact ⟨fun h ↦ ⟨fun n ↦ (h n _ _ rfl rfl).1, fun n ↦ (h n _ _ rfl rfl).2⟩,
    by rintro ⟨h, g⟩ n _ _ rfl rfl; exact ⟨h n, g n⟩⟩

private def together (k z x y : ZFSet.{0}) :=
  (∀ n ∈ w, ∀ i ∈ w, ∀ j ∈ w, D x n i → D y n j → k ⊆ i ∨ k ⊆ j → i = j) ∧
    ∀ n ∈ w, D x n Z → D y n Z → D z n Z

private theorem together_iff :
    together (zfNat k) (code p) (code q) (code r) ↔
      Sync k q r ∧ (∀ n, q.d n = 0 → r.d n = 0 → p.d n = 0) := by
  simp only [together, w, allω, D_code, Z, zfNat_subset_iff, zfNat_injective.eq_iff]
  exact ⟨fun h ↦ ⟨fun n ↦ h.1 n _ _ rfl rfl, fun n hq hr ↦ (h.2 n hq.symm hr.symm).symm⟩,
    by
      rintro ⟨h, g⟩
      exact ⟨by rintro n _ _ rfl rfl; exact h n, fun n hq hr ↦ (g n hq.symm hr.symm).symm⟩⟩

private def MeetsAt (Q : ForcingPoset V) (E n x : ZFSet.{0}) :=
  ∃ A ∈ powersetIn V Q.P, Silver.Meets Q E n x A

private def Progress (Q : ForcingPoset V) (E k l t x y : ZFSet.{0}) :=
  Q.Le y x ∧ shield k y x ∧ ∀ j ∈ w, l ⊆ j → j ∈ t → MeetsAt Q E j y

private theorem progress_def (Q : ForcingPoset V) {E : ZFSet.{0}} (he : E ∈ V) :
    DefinablePred V fun ρ ↦ Progress Q E (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have hw : w ∈ V := omega_mem
  have hz : Z ∈ V := zfNat_mem _
  have := powersetIn_mem Q.P_mem
  unfold Progress shield D MeetsAt
  zfdef [definable_le Q, Silver.meets_def Q he]

private def Jump (Q : ForcingPoset V) (E g f z n a b c d : ZFSet.{0}) :=
  ∃ k ∈ w, ∃ k' ∈ w, ∃ l ∈ w, ∃ t ∈ w,
    pair (pair n Z) k ∈ g ∧ pair (pair n O) k' ∈ g ∧
    pair (pair n Z) l ∈ f ∧ pair (pair n O) t ∈ f ∧ together k' z c d ∧
    Progress Q E k l t a c ∧ Progress Q E k l t b d

private theorem jump_def (Q : ForcingPoset V) {E g f z : ZFSet.{0}}
    (he : E ∈ V) (hg : g ∈ V) (hf : f ∈ V) (hz : z ∈ V) :
    DefinablePred V fun ρ ↦ Jump Q E g f z (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have hw : w ∈ V := omega_mem
  have h0 : Z ∈ V := zfNat_mem _
  have h1 : O ∈ V := zfNat_mem _
  unfold Jump together D
  zfdef
  · exact (progress_def Q he).reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | 3 => 5 | _ => 7)
  · exact (progress_def Q he).reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | 3 => 6 | _ => 8)

private def Budget (Q : ForcingPoset V) (E : ZFSet.{0}) (i : ℕ) (q : Matrix) :=
  ∀ j, cut i ≤ j → j < cut (i + 1) → MeetsAt Q E (zfNat j) (code q)

private theorem progress_iff (h : Trace V U u) {E : ZFSet.{0}} {i : ℕ}
    (hp : code p ∈ V) (hgp : Good U p) (hq : code q ∈ V) (hgq : Good U q) :
    Progress (poset h) E (zfNat (2 * i + 1)) (zfNat (cut i)) (zfNat (cut (i + 1)))
      (code p) (code q) ↔ Protect (2 * i + 1) q p ∧ Budget (poset h) E i q := by
  simp only [Progress, le_iff h, hp, hgp, hq, hgq, true_and, shield_iff, w, allω,
    zfNat_mem_iff, zfNat_subset_iff]
  exact ⟨fun ⟨a, ⟨b, c⟩, d⟩ ↦ ⟨⟨a, b, c⟩, d⟩, fun ⟨a, d⟩ ↦ ⟨a.toBelow, ⟨a.old, a.new⟩, d⟩⟩

private theorem jump_iff (h : Trace V U u) {E g f : ZFSet.{0}}
    (hg : ∀ a b c : ℕ, pair (pair (zfNat a) (zfNat b)) (zfNat c) ∈ g ↔ c = 2 * (a + b) + 1)
    (hf : ∀ a b c : ℕ, pair (pair (zfNat a) (zfNat b)) (zfNat c) ∈ f ↔ c = cut (a + b))
    {i : ℕ} {a b c d : Matrix}
    (ha : code a ∈ (poset h).P) (hb : code b ∈ (poset h).P)
    (hc : code c ∈ (poset h).P) (hd : code d ∈ (poset h).P) :
    Jump (poset h) E g f (code p) (zfNat i) (code a) (code b) (code c) (code d) ↔
    (Sync (2 * (i + 1) + 1) c d ∧ (∀ n, c.d n = 0 → d.d n = 0 → p.d n = 0)) ∧
    (Protect (2 * i + 1) c a ∧ Budget (poset h) E i c) ∧
    (Protect (2 * i + 1) d b ∧ Budget (poset h) E i d) := by
  rw [mem_iff h] at ha hb hc hd
  simp only [Jump, w, exω, Z, O, hg, hf, Nat.add_zero, together_iff]
  constructor
  · rintro ⟨k, k', l, t, rfl, rfl, rfl, rfl, ht, h₁, h₂⟩
    exact ⟨ht, (progress_iff h ha.1 ha.2 hc.1 hc.2).mp h₁,
      (progress_iff h hb.1 hb.2 hd.1 hd.2).mp h₂⟩
  rintro ⟨ht, h₁, h₂⟩
  exact ⟨_, _, _, _, rfl, rfl, rfl, rfl, ht, (progress_iff h ha.1 ha.2 hc.1 hc.2).mpr h₁,
    (progress_iff h hb.1 hb.2 hd.1 hd.2).mpr h₂⟩

private def batch (U : Ultrafilter ℕ) (E : ZFSet.{0}) (l : ℕ) : Set Matrix :=
  {q | ∀ j < l, ∃ t, pair (zfNat j) (code t) ∈ E ∧ Good U t ∧ Below q t}

private theorem dense_batch (h : Trace V U u) {E : ZFSet.{0}}
    (he : ∀ n a, pair n a ∈ E → a ∈ N ∧ a ∈ (poset h).P)
    (hd : ∀ n ∈ w, ∀ r ∈ N, r ∈ (poset h).P → ∃ a, pair n a ∈ E ∧ (poset h).Le a r)
    (hm : Model V θ N) (l : ℕ) : DenseIn U {p | code p ∈ N} (batch U E l) := by
  intro t ht ht'
  induction l with
  | zero => exact ⟨t, fun _ h ↦ (Nat.not_lt_zero _ h).elim, ht', ht, .refl _⟩
  | succ i ih =>
    obtain ⟨s, hs, hsg, hsm, hst⟩ := ih
    obtain ⟨r, hr, hrs⟩ := hd _ (zfNat_mem_omega i) _ hsm ((mem_iff h).mpr ⟨hm.trans hsm, hsg⟩)
    obtain ⟨q, rfl, -, hgq⟩ := (carrier_iff h).mp hrs.mem_left
    have hqs := ((le_iff h).mp hrs).2.2.2.2
    refine ⟨q, fun j hj ↦ ?_, hgq, (he _ _ hr).1, hqs.trans hst ht'⟩
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hj) with h | rfl
    · obtain ⟨u, hu, hug, hsu⟩ := hs j h
      exact ⟨u, hu, hug, hqs.trans hsu hug⟩
    exact ⟨q, hr, hgq, .refl _⟩

private theorem budget_of_step (h : Trace V U u) {E : ZFSet.{0}}
    (he : ∀ n a, pair n a ∈ E → a ∈ N ∧ a ∈ (poset h).P)
    {i : ℕ} (hs : SmallStep U (batch U E (cut (i + 1))) (2 * i + 2) q) :
    Budget (poset h) E i q := by
  classical
  intro j lo hj
  obtain ⟨W, hW, hcard, hpred⟩ := hs
  have ex (t) (ht : t ∈ W) : ∃ r, pair (zfNat j) (code r) ∈ E ∧ Good U r ∧ Below t r :=
    hW ht j hj
  choose f hf hg hb using ex
  let F : W → Matrix := fun t ↦ f t t.property
  apply internal_meets h j he
  refine ⟨W.attach.image F, ?_, ?_, fun t ht htq ↦ ?_⟩
  · intro u hu
    obtain ⟨v, -, rfl⟩ := Finset.mem_image.mp hu
    exact hf v v.property
  · exact Finset.card_image_le.trans (by
      rw [Finset.card_attach]
      exact hcard.trans (Nat.pow_le_pow_right (by decide) lo))
  obtain ⟨r, hr, -, a, ha, hat, har, hh⟩ := hpred t ht htq
  exact ⟨_, Finset.mem_image_of_mem F (Finset.mem_attach W ⟨r, hr⟩),
    hg r hr, a, ha, hat, har.trans (hb r hr) (hg r hr), hh⟩

private theorem diagonal_mem {f X : ZFSet.{0}} (hf : f ∈ V) (hX : X ∈ V)
    (hfunc : ZFSet.IsFunc w (prod X X) f) {P R : ℕ → Matrix}
    (he : ∀ i, apply f (zfNat i) = pair (code (P i)) (code (R i))) :
    code (diagonal P) ∈ V ∧ code (diagonal R) ∈ V := by
  have hw : w ∈ V := omega_mem
  have hz : Z ∈ V := zfNat_mem _
  have ho : O ∈ V := zfNat_mem _
  have ht (i : ℕ) (Y : ZFSet.{0} → ZFSet.{0} → Prop) :
      (∃ x ∈ X, ∃ y ∈ X, pair (zfNat i) (pair x y) ∈ f ∧ Y x y) ↔
        Y (code (P i)) (code (R i)) := by
    have hab := apply_mem_codomain hfunc (zfNat_mem_omega i)
    rw [he, ZFSet.pair_mem_prod] at hab
    simp only [pair_mem_iff_eq_apply hfunc (zfNat_mem_omega i), he, ZFSet.pair_inj]
    constructor
    · rintro ⟨_, -, _, -, ⟨rfl, rfl⟩, h⟩
      exact h
    exact fun h ↦ ⟨_, hab.1, _, hab.2, ⟨rfl, rfl⟩, h⟩
  constructor
  · let L := fun n i ↦ ∃ x ∈ X, ∃ y ∈ X, pair n (pair x y) ∈ f ∧ D x n i
    let T := fun n i ↦ ∃ x ∈ X, ∃ y ∈ X, pair n (pair x y) ∈ f ∧ B x n i
    rw [code_eq (L := L) (T := T) ?_ ?_]
    · unfold pack L T D B
      exact sep_mem_of_definable (by zfdef) base_mem
    · exact fun n i ↦ ((ht n (fun x _ ↦ D x (zfNat n) (zfNat i))).trans (D_code _ _ _)).symm
    exact fun n i ↦ ((ht n (fun x _ ↦ B x (zfNat n) (zfNat i))).trans (B_code _ _ _)).symm
  let L := fun n i ↦ ∃ x ∈ X, ∃ y ∈ X, pair n (pair x y) ∈ f ∧ D y n i
  let T := fun n i ↦ ∃ x ∈ X, ∃ y ∈ X, pair n (pair x y) ∈ f ∧ B y n i
  rw [code_eq (L := L) (T := T) ?_ ?_]
  · unfold pack L T D B
    exact sep_mem_of_definable (by zfdef) base_mem
  · exact fun n i ↦ ((ht n (fun _ y ↦ D y (zfNat n) (zfNat i))).trans (D_code _ _ _)).symm
  exact fun n i ↦ ((ht n (fun _ y ↦ B y (zfNat n) (zfNat i))).trans (B_code _ _ _)).symm

private theorem run (h : Trace V U u) {E : ZFSet.{0}} (hE : E ∈ V)
    (he : ∀ n a, pair n a ∈ E → a ∈ N ∧ a ∈ (poset h).P)
    (hd : ∀ n ∈ w, ∀ r ∈ N, r ∈ (poset h).P → ∃ a, pair n a ∈ E ∧ (poset h).Le a r)
    (hm : Model V θ N) (hp : code p ∈ N) (hgp : Good U p) :
    ∃ P R : ℕ → Matrix, P 0 = p ∧ R 0 = p ∧
    code (diagonal P) ∈ V ∧ code (diagonal R) ∈ V ∧
    (∀ i, Paired {r | code r ∈ N} U p (2 * i + 1) (P i, R i)) ∧
    ∀ i, (Protect (2 * i + 1) (P (i + 1)) (P i) ∧ Budget (poset h) E i (P (i + 1))) ∧
      (Protect (2 * i + 1) (R (i + 1)) (R i) ∧ Budget (poset h) E i (R (i + 1))) := by
  obtain ⟨g, hg, hg'⟩ := CreatureQSet.exists_graph_of_primrec (V := V)
    (f := fun a b ↦ 2 * (a + b) + 1)
    (Primrec.nat_add.comp (Primrec.nat_mul.comp (.const 2) Primrec.nat_add) (.const 1))
  have hl : Primrec₂ fun a b : ℕ ↦ 2 * (a + b) + 2 :=
    Primrec.nat_add.comp (Primrec.nat_mul.comp (.const 2) Primrec.nat_add) (.const 2)
  obtain ⟨f, hf, hf'⟩ := CreatureQSet.exists_graph_of_primrec (V := V)
    (f := fun a b ↦ cut (a + b)) (Primrec.nat_mul.comp hl hl)
  let Q := poset h
  let X := N ∩ Q.P
  have hx : X ∈ V := inter_mem hm.elem.1 Q.P_mem
  have hpx : code p ∈ X := ZFSet.mem_inter.mpr ⟨hp, (mem_iff h).mpr ⟨hm.trans hp, hgp⟩⟩
  obtain ⟨t, ht, htf, a, b, ha, hb, hab, hstep⟩ := partial_sequence hx hx hpx hpx
    (jump_def Q hE hg hf (hm.trans hp))
  have both (i) : a i ∈ X ∧ b i ∈ X :=
    ZFSet.pair_mem_prod.mp (hab i ▸ apply_mem_codomain htf (zfNat_mem_omega i))
  have rep (x) (hx : x ∈ X) : ∃ r, x = code r ∧ code r ∈ N ∧ Good U r := by
    obtain ⟨hn, hq⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨r, rfl, -, hr⟩ := (carrier_iff h).mp hq
    exact ⟨r, rfl, hn, hr⟩
  choose P hP hpN hpg using fun i ↦ rep _ (both i).1
  choose R hR hrN hrg using fun i ↦ rep _ (both i).2
  simp only [hP, hR] at hstep hab ha hb
  have hm' := closed_elem hm (hm.omega_mem hp)
  have hpQ (i) := (mem_iff h).mpr ⟨hm.trans (hpN i), hpg i⟩
  have hrQ (i) := (mem_iff h).mpr ⟨hm.trans (hrN i), hrg i⟩
  have jump (i) (hi : Paired {r | code r ∈ N} U p (2 * i + 1) (P i, R i)) :
      Jump Q E g f (code p) (zfNat i) (code (P i)) (code (R i)) (code (P (i + 1)))
        (code (R (i + 1))) := by
    obtain ⟨⟨c, d⟩, hc, hc', hd', hw, hw'⟩ := advance hm'
      (dense_batch h he hd hm (cut (i + 1))) (by omega) hi
    have hcQ := (mem_iff h).mpr ⟨hm.trans hc.fstM, hc.fst⟩
    have hdQ := (mem_iff h).mpr ⟨hm.trans hc.sndM, hc.snd⟩
    refine hstep i ⟨code c, ZFSet.mem_inter.mpr ⟨hc.fstM, hcQ⟩, code d,
      ZFSet.mem_inter.mpr ⟨hc.sndM, hdQ⟩,
      (jump_iff h hg' hf' (hpQ i) (hrQ i) hcQ hdQ).mpr
        ⟨⟨?_, hc.free⟩, ⟨hc', budget_of_step h he hw⟩, hd', budget_of_step h he hw'⟩⟩
    rw [show 2 * (i + 1) + 1 = 2 * i + 1 + 2 by omega]
    exact hc.sync
  have hP0 := code_inj ha
  have hR0 := code_inj hb
  obtain ⟨hdP, hdR⟩ := diagonal_mem ht hx htf hab
  have inv (i) : Paired {r | code r ∈ N} U p (2 * i + 1) (P i, R i) := by
    induction i with
    | zero =>
      rw [hP0, hR0]
      exact ⟨hgp, hgp, hp, hp, fun _ _ ↦ rfl, fun _ h _ ↦ h⟩
    | succ i ih =>
      have hh := ((jump_iff h hg' hf' (hpQ i) (hrQ i) (hpQ _) (hrQ _)).mp (jump i ih)).1
      exact ⟨hpg _, hrg _, hpN _, hrN _, hh.1, hh.2⟩
  exact ⟨P, R, hP0, hR0, hdP, hdR, inv, fun i ↦
    ((jump_iff h hg' hf' (hpQ i) (hrQ i) (hpQ _) (hrQ _)).mp (jump i (inv i))).2⟩

private theorem finish_run (h : Trace V U u) {E : ZFSet.{0}}
    (he : ∀ n a, pair n a ∈ E → a ∈ N ∧ a ∈ (poset h).P)
    (P : ℕ → Matrix) (hP : code (diagonal P) ∈ V)
    (h0 : P 0 ∈ batch U E (cut 0)) (hg : ∀ i, code (P i) ∈ V ∧ Good U (P i))
    (hs : ∀ i, Protect (2 * i + 1) (P (i + 1)) (P i) ∧ Budget (poset h) E i (P (i + 1)))
    (hz : ∀ᶠ n in U, ∀ i, (P i).d n ≠ 0) :
    ∃ q, (poset h).Le q (code (P 0)) ∧ ∀ j ∈ w, MeetsAt (poset h) E j q := by
  classical
  obtain ⟨hq, hb⟩ := limit P (fun i ↦ (hg i).2) (fun i ↦ (hs i).1) hz
  have hl (i) := (le_iff h).mpr ⟨hP, hq, (hg i).1, (hg i).2, hb i⟩
  refine ⟨_, hl 0, allω.mpr fun j ↦ ?_⟩
  by_cases hj : j < cut 0
  · obtain ⟨r, hr, hgr, hsr⟩ := h0 j hj
    apply internal_meets h j he
    refine ⟨{r}, by simpa, ?_, fun t ht htq ↦ ?_⟩
    · rw [Finset.card_singleton]
      exact Nat.one_le_pow _ _ (by decide)
    exact ⟨r, by simp, hgr, t, ht, .refl _, ((htq.trans (hb 0) (hg 0).2).trans hsr hgr),
      .inl rfl⟩
  have ex : ∃ i, j < cut (i + 1) := ⟨j, by unfold cut; nlinarith⟩
  let i := Nat.find ex
  have hi : j < cut (i + 1) := Nat.find_spec ex
  have lo : cut i ≤ j := by
    cases he : i with
    | zero => exact le_of_not_gt hj
    | succ m => exact le_of_not_gt (Nat.find_min ex (show m < i by omega))
  obtain ⟨A, ha, hh, hd, hp⟩ := (hs i).2 j lo hi
  exact ⟨A, ha, hh, hd, fun t ht hle ↦ hp _ ht (hle.trans (hl _))⟩

/-- The two synchronized tracks can be chosen in the model, together with finite
predense families of the required sizes. -/
theorem finitelyDecisive (h : Trace V U u) : FinitelyDecisive V (poset h) := by
  intro θ N hm _ _ E hE he hd a ha ha'
  obtain ⟨p, rfl, hp, hgp⟩ := (carrier_iff h).mp ha'
  obtain ⟨q, hqb, hgq, hqN, hqp⟩ := dense_batch h he hd hm (cut 0) _ ha hgp
  have hl := (le_iff h).mpr ⟨hm.trans hqN, hgq, hp, hgp, hqp⟩
  obtain ⟨P, R, hP, hR, hdP, hdR, hi, hs⟩ := run h hE he hd hm hqN hgq
  suffices ∃ t, (poset h).Le t (code q) ∧ ∀ j ∈ w, MeetsAt (poset h) E j t by
    obtain ⟨t, ht, h⟩ := this
    exact ⟨t, ht.trans hl, Silver.collect hE ht.mem_left h⟩
  rcases U.mem_or_compl_mem {n | ∀ j, (P j).d n ≠ 0} with hz | hz
  · rw [← hP]
    exact finish_run h he P hdP (hP.symm ▸ hqb)
      (fun i ↦ ⟨hm.trans (hi i).fstM, (hi i).fst⟩) (fun i ↦ (hs i).1) hz
  have mono (j m : ℕ) (h : j ≤ m) (n : ℕ) :
      (P m).d n ≤ (P j).d n ∧ (R m).d n ≤ (R j).d n := by
    induction m, h using Nat.le_induction with
    | base => exact ⟨le_rfl, le_rfl⟩
    | succ m _ ih => exact ⟨((hs m).1.1.le n).trans ih.1, ((hs m).2.1.le n).trans ih.2⟩
  rw [← hR]
  refine finish_run h he R hdR (hR.symm ▸ hqb)
    (fun i ↦ ⟨hm.trans (hi i).sndM, (hi i).snd⟩) (fun i ↦ (hs i).2) ?_
  filter_upwards [hz, hgq.2 0] with n hn hne
  intro j hj
  apply hn
  intro m hm
  apply hne
  exact (hi (max m j)).free n
    (Nat.eq_zero_of_le_zero ((mono _ _ (le_max_left m j) n).1.trans hm.le))
    (Nat.eq_zero_of_le_zero ((mono _ _ (le_max_right m j) n).2.trans hj.le))

/-! ### Avoiding nowhere dense trees -/

private def escapes (u T x : ZFSet.{0}) :=
  ∃ A ∈ u, ∀ n ∈ A, ∀ v ∈ rndBinSeqs, dom v = n →
    (∀ j ∈ w, D x n j → ∀ i ∈ n, j ⊆ i → (pair i O ∈ v ↔ B x n i)) →
    ∃ t ∈ rndBinSeqs, t ⊆ v ∧ t ∉ T

private def possible (T i j : ZFSet.{0}) :=
  i ⊆ j ∧ ∃ v ∈ rndBinSeqs, dom v ⊆ j ∧ Covering.Avoids T i v

private def best (T j i : ZFSet.{0}) :=
  (i = Z ∨ possible T i j) ∧ ∀ k ∈ w, possible T k j → k ⊆ i

private theorem best_choice {T : ZFSet.{0}} (hT : T ∈ V) :
    ∃ f ∈ V, ZFSet.IsFunc w w f ∧ ∀ j ∈ w, best T j (apply f j) := by
  classical
  have hw : w ∈ V := omega_mem
  have hz : Z ∈ V := zfNat_mem _
  have h2 : zfNat 2 ∈ V := zfNat_mem _
  have hr : rndBinSeqs.{0} ∈ V := rndBinSeqs_mem
  apply exists_selector_of_definable hw hw (P := best T)
  · unfold best possible Covering.Avoids
    zfdef
  refine allω.mpr fun j ↦ ?_
  let P (i : ℕ) := i = 0 ∨ possible T (zfNat i) (zfNat j)
  let d := Nat.findGreatest P j
  refine ⟨_, zfNat_mem_omega d, ?_, allω.mpr fun i hi ↦ ?_⟩
  · exact (Nat.findGreatest_spec (P := P) (Nat.zero_le j) (.inl rfl)).imp
      (fun h ↦ congrArg zfNat h) id
  exact zfNat_subset_iff.mpr (Nat.le_findGreatest (P := P) (zfNat_subset_iff.mp hi.1) (.inr hi))

private theorem words {T f : ZFSet.{0}} (hT : T ∈ V) (hf : f ∈ V) :
    ∃ g ∈ V, ZFSet.IsFunc w rndBinSeqs g ∧ ∀ j ∈ w,
      possible T (apply f j) j →
      dom (apply g j) ⊆ j ∧ Covering.Avoids T (apply f j) (apply g j) := by
  have hw : w ∈ V := omega_mem
  have h2 : zfNat 2 ∈ V := zfNat_mem _
  have hr : rndBinSeqs.{0} ∈ V := rndBinSeqs_mem
  apply exists_selector_of_definable hw hr
    (P := fun j v ↦ possible T (apply f j) j → dom v ⊆ j ∧ Covering.Avoids T (apply f j) v)
  · unfold possible Covering.Avoids
    zfdef
  intro j _
  by_cases h : possible T (apply f j) j
  · obtain ⟨v, hv, h'⟩ := h.2
    exact ⟨v, hv, fun _ ↦ h'⟩
  exact ⟨_, Covering.str_mem (fun _ ↦ false) 0, fun a ↦ (h a).elim⟩

private theorem possible_large {T : ZFSet.{0}} (h : IsNowhereDenseTree T) (i : ℕ) :
    ∃ b : ℕ, ∀ j, b ≤ j → possible T (zfNat i) (zfNat j) := by
  obtain ⟨v, hv, ha⟩ := Covering.exists_avoids h i
  obtain ⟨m, he⟩ := BinarySequence.seq_dom hv
  refine ⟨max m i, fun j hj ↦ ⟨zfNat_subset_iff.mpr (by omega), v, hv, ?_, ha⟩⟩
  rw [he]
  exact zfNat_subset_iff.mpr (by omega)

private theorem escape_dense (h : Trace V U u) {T : ZFSet.{0}} (hT : T ∈ V)
    (ht : IsNowhereDenseTree T) (hp : code p ∈ V) (hgp : Good U p) :
    ∃ y ∈ (poset h).P, (poset h).Le y (code p) ∧ escapes u T y := by
  classical
  have hw : w ∈ V := omega_mem
  have hz : Z ∈ V := zfNat_mem _
  have ho : O ∈ V := zfNat_mem _
  obtain ⟨f, hf, hff, hbest⟩ := best_choice hT
  obtain ⟨g, hg, hgf, hword⟩ := words hT hf
  choose d hd using fun j ↦ mem_omega_iff.mp (apply_mem_codomain hff (zfNat_mem_omega j))
  let q : Matrix := ⟨d ∘ p.d, fun n i ↦ if i < p.d n then
    decide (pair (zfNat i) O ∈ apply g (zfNat (p.d n))) else p.bit n i⟩
  have hq : code q ∈ V := by
    let L := fun n i ↦ ∃ j ∈ w, D (code p) n j ∧ i = apply f j
    let T := fun n i ↦ ∃ j ∈ w, D (code p) n j ∧
      ((i ∈ j ∧ pair i O ∈ apply g j) ∨ (i ∉ j ∧ B (code p) n i))
    rw [code_eq (L := L) (T := T) ?_ ?_]
    · unfold pack L T D B
      exact sep_mem_of_definable (by zfdef) base_mem
    · simp [L, w, exω, D_code, hd, zfNat_injective.eq_iff, q]
    intro n i
    simp [T, w, exω, D_code, B_code, zfNat_mem_iff, q]
    split <;> grind
  have hbd (j) := hbest _ (zfNat_mem_omega j)
  simp only [hd] at hbd
  have hle (j) : d j ≤ j := by
    rcases (hbd j).1 with e | h
    · exact (zfNat_injective e).trans_le (Nat.zero_le j)
    exact zfNat_subset_iff.mp h.1
  have hqg : Good U q := by
    refine ⟨fun n ↦ (hle _).trans (hgp.1 n), fun k ↦ ?_⟩
    obtain ⟨b, hb⟩ := possible_large ht (k + 1)
    filter_upwards [hgp.high b] with n hn
    exact (show k < d (p.d n) from zfNat_subset_iff.mp
      ((hbd _).2 _ (zfNat_mem_omega _) (hb _ hn))).ne'
  have hqp : Below q p :=
    ⟨fun n ↦ hle _, fun _ _ hi _ ↦ by simp [q, hi.not_gt], fun _ _ e ↦ congrArg d e,
      fun _ _ e _ _ hi ↦ by simp [q, ← e, hi]⟩
  refine ⟨_, (mem_iff h).mpr ⟨hq, hqg⟩, (le_iff h).mpr ⟨hq, hqg, hp, hgp, hqp⟩, ?_⟩
  let A := ZFSet.sep (fun n ↦ ¬D (code q) n Z) w
  have ha : A ∈ V := sep_mem_of_definable (by unfold D; zfdef) hw
  have hm : A ∈ u := by
    apply (h.agrees A ha ZFSet.sep_subset).mpr
    filter_upwards [hqg.2 0] with n hn
    exact ZFSet.mem_sep.mpr ⟨zfNat_mem_omega _, fun e ↦ hn ((D_code _ _ _).mp e).symm⟩
  refine ⟨A, hm, fun n hn v hv he hvq ↦ ?_⟩
  obtain ⟨hn, hz⟩ := ZFSet.mem_sep.mp hn
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hpos := (hbd (p.d n)).1.resolve_left (fun h ↦ hz ((D_code _ _ _).mpr
    (zfNat_injective h.symm)))
  have h1 := hword _ (zfNat_mem_omega (p.d n))
  rw [hd] at h1
  obtain ⟨hdom, havoid⟩ := h1 hpos
  refine havoid _ hv fun i hi c hc hci ↦ ?_
  have hfi := hdom (mem_dom.mpr ⟨_, hci⟩)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  have hil := zfNat_mem_iff.mp hfi
  have hin := zfNat_mem_iff.mpr (hil.trans_le (hgp.1 n))
  have hfV := BinarySequence.seq_isFunc hv
  rw [he] at hfV
  obtain ⟨b, hb, -⟩ := hfV.2 _ hin
  refine ⟨b, (ZFSet.pair_mem_prod.mp (hfV.1 hb)).2, hb, fun hdi ↦ ?_⟩
  have hbe := hvq _ (zfNat_mem_omega (q.d n)) ((D_code _ _ _).mpr rfl) _ hin hdi
  rw [B_code] at hbe
  have hh : pair (zfNat i) O ∈ v ↔ pair (zfNat i) O ∈ apply g (zfNat (p.d n)) := by
    simpa [q, hil] using hbe
  rcases eq_zero_or_one_of_mem_two hc with rfl | rfl
  · rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hfV.1 hb)).2 with rfl | rfl
    · rfl
    have hx := (isFunction_of_isFunc (BinarySequence.seq_isFunc
      (apply_mem_codomain hgf (zfNat_mem_omega (p.d n))))).2 _ _ _ hci (hh.mp hb)
    exact (Ne.symm (show Z ≠ O from fun e ↦ Nat.zero_ne_one (zfNat_injective e)) hx.symm).elim
  exact (isFunction_of_isFunc hfV).2 _ _ _ hb (hh.mpr hci)

private def votes (Y n i : ZFSet.{0}) :=
  i = n ∨ (i ∈ n ∧ ∃ x ∈ Y, ∃ j ∈ w, D x n j ∧ j ⊆ i ∧ B x n i)

private def row (Y : ZFSet.{0}) (n : ℕ) (i : ℕ) : Bool := by
  classical
  exact decide (votes Y (zfNat n) (zfNat i))

private theorem row_iff (Y : ZFSet.{0}) (n i : ℕ) :
    row Y n i = true ↔ votes Y (zfNat n) (zfNat i) := by
  unfold row
  classical
  exact decide_eq_true_iff

private theorem row_inj (Y : ZFSet.{0}) : Function.Injective (row Y) := by
  have ne (m n) (h : m < n) : row Y m ≠ row Y n := by
    intro e
    have := congrFun e n
    simp [row, votes, zfNat_mem_iff, zfNat_injective.eq_iff, h.ne', h.not_gt] at this
  intro m n e
  rcases lt_trichotomy m n with h | h | h
  · exact (ne _ _ h e).elim
  · exact h
  exact (ne _ _ h e.symm).elim

private theorem agree_row (h : Trace V U u) {G : Set ZFSet.{0}}
    (hG : IsGeneric (poset h) G) (hp : code p ∈ G)
    (n i : ℕ) (hn : p.d n ≤ i) (hi : i < n) :
    row (genericSet (poset h) G) n i = p.bit n i := by
  rw [Bool.eq_iff_iff]
  rw [row_iff]
  simp only [votes, zfNat_mem_iff, zfNat_injective.eq_iff,
    hi.ne, false_or, hi, true_and, mem_genericSet hG.subset]
  refine ⟨?_, fun he ↦ ⟨_, hp, _, zfNat_mem_omega (p.d n), (D_code _ _ _).mpr rfl,
    zfNat_subset_iff.mpr hn, (B_code _ _ _).mpr he⟩⟩
  rintro ⟨x, hx, j, hj, he, hij, hb⟩
  obtain ⟨q, rfl, -⟩ := (carrier_iff h).mp (hG.subset hx)
  obtain ⟨r, hr, hrp, hrq⟩ := hG.toIsFilter.directed hp hx
  obtain ⟨s, rfl, -⟩ := (carrier_iff h).mp (hG.subset hr)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain rfl := (D_code _ _ _).mp he
  rw [← ((le_iff h).mp hrp).2.2.2.2.keep n i hn hi,
    ((le_iff h).mp hrq).2.2.2.2.keep n i (zfNat_subset_iff.mp hij) hi]
  exact (B_code _ _ _).mp hb

open CantorTree

private theorem excludes (h : Trace V U u) {G : Set ZFSet.{0}}
    (hG : IsGeneric (poset h) G) {T : ZFSet.{0}} (hT : T ∈ V) (ht : IsNowhereDenseTree T) :
    ∃ A ∈ u, ∀ n : ℕ, zfNat n ∈ A → ¬InTreeBody (cantor.enc
      (row (genericSet (poset h) G) n)) T := by
  have hw : w ∈ V := omega_mem
  have hz : Z ∈ V := zfNat_mem _
  have ho : O ∈ V := zfNat_mem _
  have hr : rndBinSeqs.{0} ∈ V := rndBinSeqs_mem
  have hu := h.mem
  have he : Definable1 V (escapes u T) := by unfold escapes D B; zfdef
  obtain ⟨x, hx, ⟨A, ha, ha'⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem he (by
    intro q hq _
    obtain ⟨p, rfl, hp, hgp⟩ := (carrier_iff h).mp hq
    exact escape_dense h hT ht hp hgp)
  obtain ⟨p, rfl, -⟩ := (carrier_iff h).mp (hG.subset hx)
  refine ⟨A, ha, fun n hn hb ↦ ?_⟩
  let y := row (genericSet (poset h) G) n
  have hdom : dom (initial y n) = zfNat n := dom_eq_of_isFunc
    (isFunc_restrict_of_subset (isFunc_cantor y)
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n)))
  obtain ⟨t, ht', hs, ho⟩ := ha' _ hn _ (initial_mem y n) hdom (by
    intro j hj hd i hi hji
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain rfl := (D_code _ _ _).mp hd
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
    rw [initial, pair_mem_restrict, and_iff_left hi, CantorTree.pair_mem_iff, B_code]
    change alphabet.enc (y i) = alphabet.enc true ↔ _
    rw [alphabet.inj.eq_iff, show y i = p.bit n i from
      agree_row h hG hx _ _ (zfNat_subset_iff.mp hji) (zfNat_mem_iff.mp hi)])
  exact ho (hb _ ht' (fun _ h ↦ (mem_restrict.mp (hs h)).1))

/-! ### A first-order avoidance principle -/

private def Point (V : Set ZFSet.{0}) (u : ZFSet.{0}) :=
  (∀ A ∈ u, A ⊆ w) ∧ Z ∉ u ∧ (∀ A ∈ u, ∀ B ∈ u, A ∩ B ∈ u) ∧
    (∀ k ∈ w, w \ {k} ∈ u) ∧ ∀ A ∈ V, A ⊆ w → A ∈ u ∨ w \ A ∈ u

omit [TransitiveModel V] in
private theorem point_trace (hu : u ∈ V) (h : Point V u) : ∃ U, Trace V U u := by
  let F : Filter ℕ :=
    { sets := {s | ∃ A ∈ u, ∀ n : ℕ, zfNat n ∈ A → n ∈ s}
      univ_sets := ⟨_, h.2.2.2.1 _ (zfNat_mem_omega 0), fun _ _ ↦ Set.mem_univ _⟩
      sets_of_superset := by
        rintro _ _ ⟨A, ha, he⟩ hs
        exact ⟨A, ha, fun n hn ↦ hs (he n hn)⟩
      inter_sets := by
        rintro _ _ ⟨A, ha, he⟩ ⟨B, hb, hf⟩
        exact ⟨_, h.2.2.1 A ha B hb, fun n hn ↦ ⟨he n (ZFSet.mem_inter.mp hn).1,
          hf n (ZFSet.mem_inter.mp hn).2⟩⟩ }
  have hne : F.NeBot := by
    refine ⟨fun e ↦ ?_⟩
    have hh : (∅ : Set ℕ) ∈ F := e.symm ▸ (show (∅ : Set ℕ) ∈ (⊥ : Filter ℕ) from trivial)
    obtain ⟨A, ha, he⟩ := hh
    apply h.2.1
    suffices A = Z from this ▸ ha
    refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (h.1 A ha hx)
    exact (he i hx).elim
  let U := Ultrafilter.of F
  have hm {A : ZFSet.{0}} (ha : A ∈ u) : ∀ᶠ n in U, zfNat n ∈ A :=
    Ultrafilter.of_le F ⟨A, ha, fun _ h ↦ h⟩
  refine ⟨U, hu, fun k ↦ ?_, fun A hA hs ↦ ⟨fun ha ↦ hm ha, fun ha ↦ ?_⟩⟩
  · filter_upwards [hm (h.2.2.2.1 _ (zfNat_mem_omega k))] with n hn
    exact fun e ↦ (ZFSet.mem_sdiff.mp hn).2 (ZFSet.mem_singleton.mpr (congrArg zfNat e))
  rcases h.2.2.2.2 A hA hs with h|h
  · exact h
  obtain ⟨n, hn, h'⟩ := (ha.and (hm h)).exists
  exact ((ZFSet.mem_sdiff.mp h').2 hn).elim

/-- The generic set codes a family of tagged rows which avoids each nowhere dense
tree on a member of the ultrafilter. -/
public def Avoidance (V : Set ZFSet.{0}) : Prop :=
  ∀ u ∈ V, Point V u → ∃ Y ∈ V, ∀ T ∈ V, IsNowhereDenseTree T →
    ∃ A ∈ u, ∀ n ∈ A, ∀ x ∈ V, ZFSet.IsFunc w (zfNat 2) x →
      (∀ i ∈ w, pair i O ∈ x ↔ votes Y n i) → ¬ InTreeBody x T

private theorem sentence : HasSentence (fun V _ ↦ Avoidance V) := by
  apply HasSentence.of_uniform
  unfold Avoidance Point IsNowhereDenseTree votes D B InTreeBody w Z O
  uform_auto

private theorem row_iff' (Y : ZFSet.{0}) (n : ℕ) {x : ZFSet.{0}}
    (hx : ZFSet.IsFunc w (zfNat 2) x) :
    (∀ i ∈ w, pair i O ∈ x ↔ votes Y (zfNat n) i) ↔
    x = cantor.enc (row Y n) := by
  obtain ⟨y, rfl⟩ := (cantor.mem_iff _).mp
    (mem_cantorRealsIn.mpr ⟨Set.mem_univ _, hx⟩)
  rw [cantor.inj.eq_iff, funext_iff, allω]
  refine forall_congr' fun i ↦ ?_
  rw [CantorTree.pair_mem_iff]
  change (alphabet.enc (y i) = alphabet.enc true ↔ _) ↔ _
  rw [alphabet.inj.eq_iff, ← row_iff, Bool.eq_iff_iff (a := y i) (b := row Y n i)]

private theorem point_code (h : SetTheory.IsFreeUltrafilter U) :
    Point Set.univ (codeSetNatFamily U.sets) := by
  have hA (a) (ha : a ∈ codeSetNatFamily U.sets) : ∃ A ∈ U, a = codeSetNat A := by
    obtain ⟨_, A, hA, e⟩ := ZFSet.mem_sep.mp ha
    exact ⟨A, hA, e.symm⟩
  refine ⟨fun a ha ↦ ?_, fun ha ↦ ?_, fun a ha b hb ↦ ?_, allω.mpr fun k ↦ ?_,
    fun a _ hs ↦ ?_⟩
  · obtain ⟨_, _, rfl⟩ := hA a ha
    exact codeSetNat_subset_omega _
  · obtain ⟨A, ha, he⟩ := hA _ ha
    obtain ⟨n, hn⟩ := U.nonempty_of_mem ha
    exact ZFSet.notMem_empty (zfNat n) (show zfNat n ∈ Z from
      he.symm ▸ zfNat_mem_codeSetNat_iff.mpr hn)
  · obtain ⟨A, ha', rfl⟩ := hA a ha
    obtain ⟨B, hb', rfl⟩ := hA b hb
    rw [← codeSetNat_inter]
    exact codeSetNat_mem_codeSetNatFamily_iff.mpr (Filter.inter_mem ha' hb')
  · have he : w \ {zfNat k} = codeSetNat ({k}ᶜ : Set ℕ) := by
      ext x
      rw [ZFSet.mem_sdiff]
      by_cases hx : x ∈ w
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hx
        simp [hx, zfNat_mem_codeSetNat_iff, zfNat_injective.eq_iff]
      exact iff_of_false (fun h ↦ hx h.1) fun h ↦ hx (codeSetNat_subset_omega _ h)
    rw [he]
    exact codeSetNat_mem_codeSetNatFamily_iff.mpr (h (Set.finite_singleton k).compl_mem_cofinite)
  rcases U.mem_or_compl_mem (decodeSetNat a) with hu|hu
  · exact .inl (codeSetNat_decodeSetNat hs ▸ codeSetNat_mem_codeSetNatFamily_iff.mpr hu)
  have he : w \ a = codeSetNat (decodeSetNat a)ᶜ := by
    ext x
    rw [ZFSet.mem_sdiff]
    by_cases hx : x ∈ w
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hx
      rw [zfNat_mem_codeSetNat_iff, and_iff_right hx]
      rfl
    exact iff_of_false (fun h ↦ hx h.1) fun h ↦ hx (codeSetNat_subset_omega _ h)
  rw [he]
  exact .inr (codeSetNat_mem_codeSetNatFamily_iff.mpr hu)

/-- Avoidance rules out discrete ultrafilters and gives the positive answer vacuously. -/
theorem of_avoidance (h : Avoidance Set.univ) :
    QagtPartQ3.BanakhProtasovDiscreteUltrafilterIsTPoint := by
  intro U hu
  obtain ⟨Y, -, hy⟩ := h _ (Set.mem_univ _) (point_code hu.1)
  let e : (ℕ → Bool) → ℝ := Subtype.val ∘ cantorSetHomeomorphNatToBool.symm
  have he : IsEmbedding e :=
    IsEmbedding.subtypeVal.comp cantorSetHomeomorphNatToBool.symm.isEmbedding
  obtain ⟨A, ha, hd⟩ := hu.2 (e ∘ row Y) (he.injective.comp (row_inj _))
  rw [image_comp] at hd
  have hd' := hd.preimage he.continuous.continuousOn he.injective
  rw [preimage_image_eq _ he.injective] at hd'
  obtain ⟨B, hb, hbt⟩ := hy _ (Set.mem_univ _) (isNowhereDenseTree_tree (nowhere hd'))
  obtain ⟨_, C, hc, rfl⟩ := ZFSet.mem_sep.mp hb
  obtain ⟨n, hn, hm⟩ := U.nonempty_of_mem (Filter.inter_mem ha (show C ∈ U from hc))
  exact (hbt _ (zfNat_mem_codeSetNat_iff.mpr hm) _ (Set.mem_univ _) (isFunc_cantor _)
    ((row_iff' Y n (isFunc_cantor _)).mpr rfl)
    (subset_body_tree _ (mem_image_of_mem _ hn))).elim

/-! ### Reading an ultrafilter from the guessed relation -/

private def Named (V : Set ZFSet.{0}) (z u : ZFSet.{0}) :=
  ∃ α ∈ V, ∃ Y ∈ V, z = pair α Y ∧ ∀ A ∈ V, A ∈ u ↔ A ⊆ w ∧
    ∃ x ∈ α, ∃ y ∈ α, pair x (pair y w) ∈ Y ∧
      (∀ k ∈ w, k ∈ A ↔ pair x (pair k Z) ∈ Y) ∧
        ∀ k ∈ w, k ∈ A ↔ pair y (pair k Z) ∈ Y

private def task (V : Set ZFSet.{0}) (z u : ZFSet.{0}) :=
  u ∈ V ∧ Point V u ∧ Named V z u

private theorem task_unique {z u' : ZFSet.{0}} (h : task V z u) (h' : task V z u') : u = u' := by
  obtain ⟨hu, -, α, -, Y, -, rfl, hs⟩ := h
  obtain ⟨hu', -, β, -, W, -, e, ht⟩ := h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ ((hs x (trans hu hx)).trans
    (ht x (trans hu hx)).symm).mp hx, fun hx ↦ ((hs x (trans hu' hx)).trans
    (ht x (trans hu' hx)).symm).mpr hx⟩

private def active (V : Set ZFSet.{0}) (z : ZFSet.{0}) : Prop := ∃ u, task V z u

omit [TransitiveModel V] in
private theorem active_trace {z : ZFSet.{0}} (h : active V z) :
    ∃ U, Trace V U h.choose :=
  point_trace h.choose_spec.1 h.choose_spec.2.1

open Classical in
private def order (V : Set ZFSet.{0}) [TransitiveModel V] (z : ZFSet.{0}) : ForcingPoset V :=
  if h : active V z then poset (active_trace h).choose_spec
  else ForcingPoset.onePoint (code start) start_mem

private theorem of_task {z : ZFSet.{0}} (h : task V z u) :
    ∃ U, ∃ h : Trace V U u, order V z = poset h := by
  have ha : active V z := ⟨_, h⟩
  have e := task_unique h ha.choose_spec
  subst u
  exact ⟨_, (active_trace ha).choose_spec, dite_eq_left ha⟩

private theorem order_one (z : ZFSet.{0}) : (order V z).one = code start := by
  unfold order
  split <;> rfl

private theorem code_sub (p : Matrix) : code p ⊆ base := by
  unfold code pack
  exact ZFSet.sep_subset

private theorem order_sub (z : ZFSet.{0}) (ha : a ∈ (order V z).P) : a ⊆ base := by
  unfold order at ha
  split at ha
  · exact ((mem_powersetIn base_mem).mp (ZFSet.mem_sep.mp ha).1).2
  rw [show a = code start from ZFSet.mem_singleton.mp ha]
  exact code_sub _

private theorem order_decisive (z : ZFSet.{0}) : FinitelyDecisive V (order V z) := by
  unfold order
  split
  · exact finitelyDecisive _
  let Q := ForcingPoset.onePoint (code start) (start_mem (V := V))
  intro θ N hm _ _ E hE he hd p hp hp'
  refine ⟨p, .refl hp', E, hE, fun _ h ↦ h, fun i ↦ ⟨?_, fun r hr ↦ ?_⟩⟩
  · have hs : {a | pair (zfNat i) a ∈ E} ⊆ {code start} :=
      fun _ ha ↦ ZFSet.mem_singleton.mp (he _ _ ha).2
    exact (Set.encard_le_encard hs).trans (by
      rw [Set.encard_singleton]
      exact one_le_pow₀ one_le_two)
  obtain ⟨a, ha, ha'⟩ := hd _ (zfNat_mem_omega i) _ hp hp'
  exact ⟨a, ha, r, hr.mem_left, .refl hr.mem_left,
    ForcingPoset.onePoint_le.mpr ⟨(ForcingPoset.onePoint_le.mp hr).1,
      (ForcingPoset.onePoint_le.mp ha').1⟩⟩

private def testOrder (V : Set ZFSet.{0}) (x y z top : ZFSet.{0}) :=
  (x = top ∧ y = top) ∨
    ∃ u ∈ V, Point V u ∧ Named V z u ∧ x ⊆ base ∧ valid u x ∧ y ⊆ base ∧ valid u y ∧ leOn x y

private theorem order_uniform : TreePoset.Uniform.{0} fun V _ ρ ↦
    testOrder V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold testOrder Point Named valid leOn base B D w Z O
  uform_auto

private theorem testOrder_iff {z : ZFSet.{0}} (ha : a ∈ V) (hb : b ∈ V) :
    testOrder V a b z (code start) ↔ (order V z).Le a b := by
  constructor
  · rintro (⟨rfl, rfl⟩ | ⟨u, hu, hp, hn, hx, h1, hy, h2, hle⟩)
    · rw [← order_one (V := V) z]
      exact .refl (order V z).one_mem_P
    obtain ⟨U, h, e⟩ := of_task (V := V) (z := z) (u := u) ⟨hu, hp, hn⟩
    rw [e]
    exact ForcingPoset.mem_relation.mpr ⟨ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn base_mem).mpr ⟨ha, hx⟩, h1⟩, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn base_mem).mpr ⟨hb, hy⟩, h2⟩, hle⟩
  intro h
  unfold order at h
  split at h
  · rename_i hact
    change pair a b ∈ ZFSet.pairSep leOn (carrier V hact.choose) (carrier V hact.choose) at h
    obtain ⟨h1, h2, hle⟩ := ForcingPoset.mem_relation.mp h
    obtain ⟨ha, hx⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨hb, hy⟩ := ZFSet.mem_sep.mp h2
    exact .inr ⟨_, hact.choose_spec.1, hact.choose_spec.2.1, hact.choose_spec.2.2,
      ((mem_powersetIn base_mem).mp ha).2, hx, ((mem_powersetIn base_mem).mp hb).2, hy, hle⟩
  exact .inl (ForcingPoset.onePoint_le.mp h)

/-! ### The countable support iteration -/

variable {M : CTM.{0}} (Dg : NamedOrder.Guides M)

private def env (x y z t : ZFSet.{0}) : ℕ → ZFSet.{0}
  | 0 => x
  | 1 => y
  | 2 => z
  | _ => t

private def forces (β P le p σ τ : ZFSet.{0}) :=
  UniformForces M.carrier P le (Classical.choose order_uniform) p
    (env σ τ (Dg.pairName β P le) (check ∅ (code start)))

private theorem definable_forces : DefinablePred M.carrier fun ρ ↦
    forces Dg (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  let f : ℕ → ℕ := fun | 0 => 5 | 1 => 6 | 2 => 0 | _ => 7
  have h := DefinablePred.uniformForces (M := M.carrier) (Classical.choose order_uniform) 2 3 4 f
  replace h := DefinablePred.spec_tail h 7 (ν := fun _ ↦ check ∅ (code start)) fun _ ↦
    check_mem (empty_mem _) start_mem
  have ha := Dg.definable_pairName.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)
  refine (DefinablePred.ex (ha.and h)).of_iff fun ρ hρ ↦ ?_
  have key (g : ZFSet.{0}) :
      (fun i ↦ if i < 7 then envCons g ρ i else check ∅ (code start)) ∘ f =
        env (ρ 4) (ρ 5) g (check ∅ (code start)) := by
    funext i
    rcases i with _|_|_|i <;> rfl
  constructor
  · rintro ⟨g, -, hg, ht⟩
    change g = Dg.pairName (ρ 0) (ρ 1) (ρ 2) at hg
    subst g
    unfold forces
    rw [← key]
    exact ht
  intro ht
  unfold forces at ht
  rw [← key] at ht
  exact ⟨_, Dg.pairName_mem (hρ 0) (hρ 1), rfl, ht⟩

private theorem forces_iff {β : ZFSet.{0}} (hβ : β ∈ M.carrier)
    (P : ForcingPoset M.carrier) (ho : P.one = ∅) {G : Set ZFSet.{0}} (hG : IsGeneric P G)
    {σ τ : ZFSet.{0}} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) (hτ : τ ∈ M.carrier)
    (hτn : IsName P.P τ) :
    (∃ p ∈ G, forces Dg β P.P P.le p σ τ) ↔
    (order (M.extend P hG).carrier (Forcing.val G (Dg.pairName β P.P P.le))).Le
      (Forcing.val G σ) (Forcing.val G τ) := by
  let ρ := env σ τ (Dg.pairName β P.P P.le) (check ∅ (code start))
  have hρ (i) : ρ i ∈ M.carrier := by
    rcases i with _|_|_|i
    exacts [hσ, hτ, Dg.pairName_mem (le := P.le) hβ P.P_mem, check_mem (empty_mem _) start_mem]
  have hn (i) : IsName P.P (ρ i) := by
    rcases i with _|_|_|i
    exacts [hσn, hτn, Dg.isName_pairName (β := β) (le := P.le) (ho ▸ P.one_mem_P),
      isName_check (ho ▸ P.one_mem_P) _]
  refine (exists_congr fun p ↦ and_congr_right fun hp ↦ uniformForces_iff_forces P _
    (trans P.P_mem (hG.subset hp)) hρ).trans ((truth_lemma hG _ hρ hn).symm.trans ?_)
  have he := Classical.choose_spec order_uniform (M.extend P hG).carrier (Forcing.val G ∘ ρ) fun i ↦
    ⟨_, hρ i, hn i, rfl⟩
  refine he.trans ?_
  change testOrder _ (Forcing.val G σ) (Forcing.val G τ) _
    (Forcing.val G (check ∅ (code start))) ↔ _
  rw [val_check (ho ▸ hG.one_mem)]
  exact testOrder_iff ⟨σ, hσ, hσn, rfl⟩ ⟨τ, hτ, hτn, rfl⟩

open Iterand

private def iterand : Iterand M where
  names := niceN M.carrier (checkN base)
  ForcesLe := forces Dg
  one := check ∅ (code start)
  poset {β} _ P _ {G} hG := order (M.extend P hG).carrier (Forcing.val G (Dg.pairName β P.P P.le))
  names_mem := niceN_mem (checkN_mem base_mem)
  definable_names := definable_niceN (checkN_mem base_mem)
  isName_names P ho _ hτ := isName_niceN (checkN_mem base_mem) P.P_mem
    (fun _ ↦ isName_checkN (ho ▸ P.one_mem_P)) hτ
  definable_forcesLe := definable_forces Dg
  forcesLe_iff hβ P ho G hG σ hσ τ hτ := by
    have hB := niceN_mem (checkN_mem base_mem) P.P_mem P.le_mem
    have hn {τ} := isName_niceN (τ := τ) (le := P.le) (checkN_mem base_mem) P.P_mem
      fun _ ↦ isName_checkN (ho ▸ P.one_mem_P)
    exact forces_iff Dg hβ P ho hG (trans hB hσ) (hn hσ) (trans hB hτ) (hn hτ)
  one_mem := check_mem (empty_mem _) start_mem
  one_mem_names P ho := check_mem_niceN base_mem P.P_mem (ho ▸ P.one_mem_P) start_mem (code_sub _)
  poset_one hβ P ho G hG := (order_one _).trans (val_check (ho ▸ hG.one_mem) _).symm
  exists_name hβ P ho σ hσ hn := by
    obtain ⟨τ, hτ, h⟩ := exists_niceN M P ho base_mem hσ hn
    exact ⟨τ, hτ, fun {G} hG hm ↦ h G hG (order_sub _ hm)⟩

private def iteration : CSIterSpec M (aleph2In M.carrier) :=
  (iterand Dg).spec aleph2In_mem isOrdinal_aleph2In

private theorem base_small {θ : ZFSet.{0}} (ht : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hw : w ∈ θ) : base ∈ heredCardLtIn V θ := by
  have h := ordinal_mem_heredCardLtIn ht hr.1 hw
  have h2 := ordinal_mem_heredCardLtIn ht hr.1
    (hr.1.1.isTransitive _ hw (zfNat_mem_omega 2))
  exact prod_mem_heredCardLtIn ht hr hw h (prod_mem_heredCardLtIn ht hr hw h2 h)

private theorem pic : ProperIteration.AllPic (iteration Dg) := by
  intro γ hγ G hG
  unfold iteration
  rw [(iterand Dg).stage_eval_eq aleph2In_mem isOrdinal_aleph2In hγ hG]
  apply ProperIteration.isPicIn_of_countable (order_decisive _).isProper
  intro a ha
  exact subset_mem_heredCardLtIn_of_mem aleph1In_mem isRegularCardinalIn_aleph1In.1
    (trans (ForcingPoset.P_mem _) ha) (base_small aleph1In_mem isRegularCardinalIn_aleph1In
      omega_mem_aleph1In) (order_sub _ ha)

private theorem small : HasSmallNames (iteration Dg) := by
  intro γ P hcc hs
  have hm : base ∈ PartitionForcing.Small M.carrier :=
    base_small aleph2In_mem aleph2_regular omega_mem_aleph2
  have hw : IsCountableIn M.carrier w := hasInjectionIn_refl omega_mem
  have ht : IsCountableIn M.carrier (zfNat 2) :=
    hasInjectionIn_of_subset (zfNat_mem _) (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))
  have hc : IsCountableIn M.carrier base := isCountableIn_prod omega_mem
    (prod_mem (zfNat_mem _) omega_mem) hw (isCountableIn_prod (zfNat_mem _) omega_mem ht hw)
  obtain ⟨h1, h2⟩ := checkN_small base_mem (fun _ h ↦ small_trans hm h)
    (hasInjectionIn_trans base_mem omega_mem aleph1In_mem hc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  exact niceN_small hcc hs (checkN_mem base_mem) h1 h2

open StageReflect

private theorem reflect_point {W : Set ZFSet.{0}} (hVW : V ⊆ W)
    {α Y : ZFSet.{0}} (hα : α ∈ V) (hY : Y ∈ V) (hp : Point W u)
    (hs : ∀ z, z ∈ decodeRel V α Y ↔ z ∈ ZFSet.pairSep (· = ·) u u ∧ z ∈ V) :
    ∃ v, task V (pair α Y) v ∧ v ⊆ u := by
  let v := ZFSet.sep (fun A ↦ pair A A ∈ decodeRel V α Y) (powersetIn V w)
  have hv : v ∈ V := by
    have hd := decodeRel_mem hα hY
    exact sep_mem_of_definable (by zfdef) (powersetIn_mem omega_mem)
  have he (A) : A ∈ v ↔ A ∈ V ∧ A ∈ u := by
    unfold v
    rw [ZFSet.mem_sep, hs, mem_powersetIn omega_mem,
      ForcingPoset.mem_relation]
    exact ⟨fun h ↦ ⟨h.1.1, h.2.1.1⟩, fun ⟨ha, h⟩ ↦
      ⟨⟨ha, hp.1 A h⟩, ⟨h, h, rfl⟩, pair_mem ha ha⟩⟩
  have hu : v ⊆ u := fun A h ↦ ((he A).mp h).2
  refine ⟨v, ⟨hv, ⟨fun A h ↦ hp.1 A (hu h), fun h ↦ hp.2.1 (hu h), ?_, ?_, ?_⟩,
    α, hα, Y, hY, rfl, ?_⟩, hu⟩
  · intro A ha B hb
    exact (he _).mpr ⟨inter_mem (trans hv ha) (trans hv hb), hp.2.2.1 A (hu ha) B (hu hb)⟩
  · intro k hk
    exact (he _).mpr ⟨sdiff_mem omega_mem (singleton_mem (trans omega_mem hk)), hp.2.2.2.1 k hk⟩
  · intro A ha ht
    exact (hp.2.2.2.2 A (hVW ha) ht).imp (fun h ↦ (he _).mpr ⟨ha, h⟩)
      fun h ↦ (he _).mpr ⟨sdiff_mem omega_mem ha, h⟩
  intro A ha
  unfold v decodeRel
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  constructor
  · rintro ⟨h, -, a, -, b, -, e, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨((mem_powersetIn omega_mem).mp h).2, h'⟩
  rintro ⟨h, h'⟩
  have hA := (mem_powersetIn omega_mem).mpr ⟨ha, h⟩
  exact ⟨hA, ZFSet.pair_mem_prod.mpr ⟨hA, hA⟩, A, hA, A, hA, rfl, h'⟩

private theorem model_slalom {G : Set ZFSet.{0}} (hG : IsGeneric (full (iteration Dg)) G) :
    Slalom M.carrier (finalModel hG).carrier := by
  refine slalom_iteration (S := iteration Dg) ?_ _ (ZFSet.mem_insert _ _) G hG
  intro γ hγ K hK
  unfold iteration
  rw [(iterand Dg).stage_eval_eq aleph2In_mem isOrdinal_aleph2In hγ hK]
  exact order_decisive _

private theorem step_filter {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{0}}
    (hG : IsGeneric (full S) G) {α : ZFSet.{0}} (hα : α ∈ aleph2In M.carrier) :
    let Q := (csIterStageQ M S hα).eval (ProperIteration.generic_upTo hG hα)
    ∃ H, IsGeneric Q H ∧ genericSet Q H ∈ (finalModel hG).carrier := by
  obtain ⟨H, hH, e⟩ := NamedOrder.exists_step_eq hG hα
  refine ⟨H, hH, stage_subset hG (insert_self_mem_aleph2In hα) ?_⟩
  rw [e]
  exact genericSet_mem_genericExtension _ hH.toIsFilter

/-! ### The model with no discrete ultrafilters -/

private theorem model_with_guides (hgch : GCHIn M.carrier) (Dg : NamedOrder.Guides M) :
    ∃ N : CTM.{0}, Avoidance N.carrier := by
  let S := iteration Dg
  have hCH := gchIn_implies_chIn hgch
  have hAll : ProperIteration.AllPic S := pic Dg
  have hPs : (full S).P ⊆ PartitionForcing.Small M.carrier :=
    small_conditions_of_stage S (hAll.aleph2CC hCH) (small Dg) _ (ZFSet.mem_insert _ _)
  obtain ⟨c, hc, ⟨hcf, hcs⟩, hlist⟩ :=
    exists_list_of_small (S := S) hgch Dg.W_mem Dg.isListing Dg.e_mem Dg.isPairing hPs
  obtain ⟨ν, -, -, hν, hguess⟩ := exists_guessing_relations hAll hCH Dg.g_mem Dg.isGuessing
    Dg.e_mem Dg.isPairing hc hcf hcs Dg.i_mem Dg.isTripling
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (full S).one_mem_P
  refine ⟨finalModel hG, fun u hu hp ↦ ?_⟩
  let R := ZFSet.pairSep (· = ·) u u
  have hR : R ∈ (finalModel hG).carrier := pairSep_mem (by zfdef) hu hu
  have hA {A} (h : A ∈ u) : A ∈ powersetIn (finalModel hG).carrier w :=
    (mem_powersetIn omega_mem).mpr ⟨trans hu h, hp.1 A h⟩
  have hsub : R ⊆ prod (powersetIn (finalModel hG).carrier w)
      (powersetIn (finalModel hG).carrier w) := by
    intro z hz
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hA ha, hA hb⟩
  obtain ⟨α, hα, -, hcl, hs⟩ := hguess G hG R hR hsub (fun x _ ↦ x = x) (by zfdef)
    (fun x hx ↦ ⟨x, hx, rfl⟩) (fun _ _ _ _ _ _ _ _ ↦ rfl)
  have hlim : ZFSet.sUnion α = α := by
    ext z
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hy, hz⟩
      exact (isOrdinal_aleph2In.mem hα).isTransitive _ hy hz
    intro hz
    obtain ⟨γ, hγ, hz', -⟩ := hcl z hz
    exact ⟨_, hγ, hz'⟩
  let P := StageReflect.poset (S := S) hα
  let K := ProperIteration.upTo (S := S) α G
  let Y := Forcing.val K (apply ν α)
  have hαM : α ∈ M.carrier := trans aleph2In_mem hα
  have hY : Y ∈ (stage hG hα).carrier := by
    have h := Dg.guess_eq hlist hν hα hα fun _ h ↦ h
    exact ⟨_, h ▸ Dg.guess_mem hαM P.P_mem, h ▸ Dg.isName_guess P.one_mem_P, rfl⟩
  have hpair : Forcing.val K (Dg.pairName α P.P P.le) = pair α Y :=
    Dg.val_pairName hlist hν hα hα (fun _ h ↦ h) hlim hG
  obtain ⟨v, ht, hvu⟩ := reflect_point (stage_subset hG hα) (ground_stage hG hα hαM) hY hp hs
  obtain ⟨U, h, e⟩ := of_task ht
  have he : (csIterStageQ M S hα).eval (ProperIteration.generic_upTo hG hα) = poset h := by
    refine ((iterand Dg).stage_eval_eq aleph2In_mem isOrdinal_aleph2In hα
      (ProperIteration.generic_upTo hG hα)).trans ?_
    change order (stage hG hα).carrier (Forcing.val K (Dg.pairName α P.P P.le)) = _
    rw [hpair, e]
  have hstep := step_filter hG hα
  dsimp only at hstep
  rw [he] at hstep
  obtain ⟨H, hH, hH'⟩ := hstep
  refine ⟨_, hH', fun T hT ht ↦ ?_⟩
  obtain ⟨T', hT', ht', hi⟩ :=
    Slalom.exists_nowhereDense (ground_subset hG) (model_slalom Dg hG) hT ht
  obtain ⟨A, ha, hex⟩ := excludes h hH (ground_stage hG hα hT') ht'
  refine ⟨A, hvu ha, fun n hn x _ hx hv hb ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hp.1 A (hvu ha) hn)
  obtain rfl := (row_iff' _ i hx).mp hv
  exact hex i hn (hi _ hb)

private theorem model : ∃ N : CTM.{0}, Avoidance N.carrier := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{0}
  obtain ⟨Dg⟩ := NamedOrder.exists_guides hD
  exact model_with_guides (gchIn_of_satisfies_axL hL) Dg

end Internal
end Matrix

/-- In the avoidance model there are no discrete ultrafilters. -/
public theorem proved (h : Matrix.Avoidance Set.univ) :
    QagtPartQ3.BanakhProtasovDiscreteUltrafilterIsTPoint :=
  Matrix.of_avoidance h

/-- The avoidance hypothesis holds in a countable transitive model of ZFC. -/
public noncomputable def forcing : Forcing.ConsistentWithZFC (Matrix.Avoidance Set.univ) :=
  Classical.choice (Matrix.sentence.consistent Iff.rfl Matrix.model)

end TopologyByExample.OpenProblems.Resolved.TbeOp3005
