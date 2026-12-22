/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseStrataPower

/-!
# Stratifying a power by the tails of coded sequences

Fix two points `a ≠ b` of a space `A` and a partially ordered set `P` with least element `⊥`
whose other elements are labelled by distinct binary sequences. A label `y` is coded by a sequence
of `a`s and `b`s that repeats each term of `y` infinitely often. Give a point of the power `ℕ → A`
the stratum `p` if it eventually agrees with the code of the label of `p`, and `⊥` if there is no
such `p`. All strata are dense. If every binary sequence is a label then the refinement is meagre
in itself, and it is not Lindelöf if `P` has uncountably many minimal elements above `⊥`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TailStrata

variable {A P : Type*} [PartialOrder P] [OrderBot P] (a b : A)

/-- The sequence of `a`s and `b`s that repeats each term of `y` infinitely often. -/
def code (y : ℕ → Bool) (n : ℕ) : A := bif y n.unpair.1 then a else b

/-- A sequence that is not eventually equal to any code. -/
def alt (n : ℕ) : A := if n.unpair.2 % 2 = 0 then a else b

variable {a b}

theorem code_eq_iff (h : a ≠ b) {y z : ℕ → Bool} {n : ℕ} :
    code a b y n = code a b z n ↔ y n.unpair.1 = z n.unpair.1 := by
  unfold code
  cases y n.unpair.1 <;> cases z n.unpair.1 <;> simp [h, h.symm]

theorem eq_of_code (h : a ≠ b) {y z : ℕ → Bool} (m : ℕ)
    (hyz : ∀ k ≥ m, code a b y k = code a b z k) : y = z := by
  funext i
  simpa using (code_eq_iff h).1 (hyz (Nat.pair i m) (Nat.right_le_pair i m))

theorem not_alt_code (h : a ≠ b) (y : ℕ → Bool) (m : ℕ) :
    ¬∀ k ≥ m, alt a b k = code a b y k := by
  intro hk
  have h₀ := hk (Nat.pair 0 (2 * m)) ((by lia : m ≤ 2 * m).trans (Nat.right_le_pair _ _))
  have h₁ := hk (Nat.pair 0 (2 * m + 1))
    ((by lia : m ≤ 2 * m + 1).trans (Nat.right_le_pair _ _))
  have h₂ : (2 * m + 1) % 2 ≠ 0 := by lia
  simp only [alt, code, Nat.unpair_pair, Nat.mul_mod_right, h₂, ite_true, ite_false] at h₀ h₁
  exact h (h₀.trans h₁.symm)

variable (z : {p : P // p ≠ ⊥} → ℕ → Bool)

open scoped Classical in
/-- The sequence whose tails lie in the stratum `p`. -/
noncomputable def target (a b : A) (p : P) : ℕ → A :=
  if h : p = ⊥ then alt a b else code a b (z ⟨p, h⟩)

theorem target_bot : target z a b ⊥ = alt a b := dite_eq_left rfl

theorem target_of_ne {p : P} (h : p ≠ ⊥) : target z a b p = code a b (z ⟨p, h⟩) := dite_eq_right h

variable {z}

theorem disjoint_target (h : a ≠ b) (hz : Function.Injective z) {p q : P} (hpq : p ≠ q) :
    Disjoint (powerTail (target z a b p)) (powerTail (target z a b q)) := by
  refine disjoint_powerTail fun n ↦ ?_
  by_contra! hk
  by_cases hp : p = ⊥
  · subst hp
    rw [target_bot, target_of_ne z hpq.symm] at hk
    exact not_alt_code h _ n hk
  · by_cases hq : q = ⊥
    · subst hq
      rw [target_bot, target_of_ne z hp] at hk
      exact not_alt_code h _ n fun k hkn ↦ (hk k hkn).symm
    · rw [target_of_ne z hp, target_of_ne z hq] at hk
      exact hpq (congrArg Subtype.val (hz (eq_of_code h n hk)))

variable (h : a ≠ b) (hz : Function.Injective z)

open scoped Classical in
/-- The stratum of a sequence is read off from its tail. -/
noncomputable def rank (z : {p : P // p ≠ ⊥} → ℕ → Bool) (a b : A) (x : ℕ → A) : P :=
  if hx : ∃ p, x ∈ powerTail (target z a b p) then hx.choose else ⊥

include h hz in
theorem rank_eq {x : ℕ → A} {p : P} (hx : x ∈ powerTail (target z a b p)) :
    rank z a b x = p := by
  have he : ∃ p, x ∈ powerTail (target z a b p) := ⟨p, hx⟩
  rw [rank, dite_eq_left he]
  by_contra hne
  exact disjoint_left.1 (disjoint_target h hz hne) he.choose_spec hx

include h in
theorem exists_flip (x : A) : ∃ y : A, y ≠ x := by
  by_cases hx : x = a
  · exact ⟨b, hx ▸ h.symm⟩
  · exact ⟨a, fun h' ↦ hx h'.symm⟩

variable [TopologicalSpace A]

/-- The stratification of the power by tails. -/
noncomputable def data : DenseStrata (ℕ → A) P where
  rank := rank z a b
  dense_fibre p := (dense_powerTail (target z a b p)).mono fun _ hx ↦ rank_eq h hz hx

theorem powerTail_subset (p : P) :
    powerTail (target z a b p) ⊆ (data h hz).rank ⁻¹' {p} := fun _ hx ↦ rank_eq h hz hx

theorem mem_powerTail_of_rank_ne {x : ℕ → A} (hx : (data h hz).rank x ≠ ⊥) :
    ∃ y, x ∈ powerTail (code a b y) := by
  have he : ∃ p, x ∈ powerTail (target z a b p) := by
    by_contra he
    exact hx (dite_eq_right he)
  obtain ⟨p, hp⟩ := he
  obtain rfl := rank_eq h hz hp
  have := target_of_ne (a := a) (b := b) z hx
  exact ⟨_, this ▸ hp⟩

/-- The sequences that agree with some code from the index `n` on. -/
def codeTails (a b : A) (n : ℕ) : Set (ℕ → A) := {x | ∃ y, ∀ k ≥ n, x k = code a b y k}

omit h in
theorem continuous_code (k : ℕ) : Continuous fun y : ℕ → Bool ↦ code a b y k :=
  (continuous_of_discreteTopology (f := fun i : Bool ↦ bif i then a else b)).comp
    (continuous_apply _)

theorem isClosed_codeTails [T2Space A] (n : ℕ) : IsClosed (codeTails a b n) := by
  have hc : IsClosed {q : (ℕ → A) × (ℕ → Bool) | ∀ k ≥ n, q.1 k = code a b q.2 k} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply k).comp continuous_fst)
        ((continuous_code k).comp continuous_snd)
  have he : codeTails a b n = Prod.fst '' {q : (ℕ → A) × (ℕ → Bool) |
      ∀ k ≥ n, q.1 k = code a b q.2 k} := by
    ext x
    exact ⟨fun ⟨y, hy⟩ ↦ ⟨(x, y), hy, rfl⟩, fun ⟨q, hq, hx⟩ ↦ hx ▸ ⟨q.2, hq⟩⟩
  exact he ▸ isClosedMap_fst_of_compactSpace _ hc

/-- Every stratum has a dense set of points that agree with no code from the index `n` on. -/
theorem dense_diff_codeTails (n : ℕ) (p : P) :
    Dense ((data h hz).rank ⁻¹' {p} \ codeTails a b n) := by
  classical
  intro x
  choose f hf using exists_flip h
  let w : ℕ → ℕ → A := fun m k ↦ if k < m then x k else
    if k = m + n then f (target z a b p k) else target z a b p k
  have hw : ∀ m, ∀ k ≥ m + n + 1, w m k = target z a b p k := fun m k hk ↦ by
    simp only [w, show ¬k < m by lia, show k ≠ m + n by lia, ite_false]
  refine mem_closure_of_tendsto (b := atTop) (f := w)
    (tendsto_pi_nhds.2 fun k ↦ tendsto_const_nhds.congr' ?_) (.of_forall fun m ↦
      ⟨powerTail_subset h hz p ⟨_, hw m⟩, fun ⟨y, hy⟩ ↦ ?_⟩)
  · filter_upwards [eventually_gt_atTop k] with m hm
    exact (ite_eq_left hm).symm
  · have hy' : ∀ k ≥ m + n + 1, target z a b p k = code a b y k := fun k hk ↦
      (hw m k hk).symm.trans (hy k (by lia))
    by_cases hp : p = ⊥
    · subst hp
      rw [target_bot] at hy'
      exact not_alt_code h _ _ hy'
    · rw [target_of_ne z hp] at hy'
      have hyz := eq_of_code h _ hy'
      have := hy (m + n) (by lia)
      simp only [w, show ¬m + n < m by lia, ite_true, ite_false] at this
      rw [target_of_ne z hp, hyz] at this
      exact hf _ this

theorem isMeagre_univ [T2Space A] [Nontrivial P] : IsMeagre (univ : Set (data h hz).Space) := by
  have ht : ∀ n, IsNowhereDense ((data h hz).forget ⁻¹' codeTails a b n) := fun n ↦
    ((isClosed_codeTails n).preimage (data h hz).continuous_forget).isNowhereDense_iff.2
      ((data h hz).interior_eq_empty (dense_diff_codeTails h hz n))
  refine ((data h hz).isNowhereDense_bot.isMeagre.union
    (isMeagre_iUnion fun m ↦ (ht m).isMeagre)).mono fun y _ ↦ ?_
  by_cases hy : (data h hz).rank ((data h hz).forget y) = ⊥
  · exact .inl hy
  · obtain ⟨c, n, hn⟩ := mem_powerTail_of_rank_ne h hz hy
    exact .inr (mem_iUnion.2 ⟨n, c, hn⟩)

/-- The codes form a compact set that meets each stratum above `⊥` in one point. -/
theorem not_lindelofSpace [T2Space A] (hs : Function.Surjective z)
    (hP : ¬{p : P | p ≠ ⊥ ∧ ∀ q ≤ p, q = ⊥ ∨ q = p}.Countable) :
    ¬LindelofSpace (data h hz).Space := by
  intro _
  set D := data h hz
  have hcode : ∀ (p : P) (hp : p ≠ ⊥), D.rank (code a b (z ⟨p, hp⟩)) = p := fun p hp ↦
    powerTail_subset h hz p ⟨0, fun k _ ↦ (congrFun (target_of_ne z hp) k).symm⟩
  let up : P → Set D.Space := fun p ↦ {y | (p = ⊥ → D.forget y ∉ codeTails a b 0) ∧
    p ≤ D.rank (D.forget y)}
  have hup : ∀ p, IsOpen (up p) := fun p ↦ by
    by_cases hp : p = ⊥
    · convert (isClosed_codeTails (a := a) (b := b) 0).isOpen_compl.preimage
        D.continuous_forget using 1
      ext y
      simp [up, hp]
    · simpa [up, hp] using D.isOpen_basic isOpen_univ p
  obtain ⟨T, hT, hTU⟩ := isLindelof_univ.elim_countable_subcover up hup fun y _ ↦ by
    by_cases hy : D.forget y ∈ codeTails a b 0
    · obtain ⟨c, hc⟩ := hy
      obtain ⟨⟨p, hp⟩, rfl⟩ := hs c
      have hy' : D.forget y = code a b (z ⟨p, hp⟩) := funext fun k ↦ hc k k.zero_le
      exact mem_iUnion.2 ⟨p, fun h ↦ (hp h).elim, (hcode p hp).ge.trans_eq (by rw [hy'])⟩
    · exact mem_iUnion.2 ⟨⊥, fun _ ↦ hy, bot_le⟩
  refine hP (hT.mono fun m ⟨hm, hmin⟩ ↦ ?_)
  obtain ⟨p, hp, hpo, hpm⟩ :=
    mem_iUnion₂.1 (hTU (mem_univ (D.forget.symm (code a b (z ⟨m, hm⟩)))))
  rcases hmin p (hpm.trans_eq (hcode m hm)) with h' | rfl
  · exact (hpo h' ⟨_, fun _ _ ↦ rfl⟩).elim
  · exact hp

end TopologyByExample.TailStrata
