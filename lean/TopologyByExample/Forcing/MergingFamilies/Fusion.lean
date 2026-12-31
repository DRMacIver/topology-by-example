/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MergingFamilies.Family

/-!
# Fusion for trees of finite sets relative to a merging family

From a choice function for a merging family one obtains a sequence of finite sets, each beyond the
preceding ones, which is divided into infinitely many members of the family. If the states of
a construction are numbered and the steps from the state `i` are the finite sets with
numbers `(i, l)`, then the nodes of all states which are reached form a condition. As the finite
sets are blocks, a node determines the states which lead to it, and so the part of the
condition above the node of a state is contained in the condition given by this state.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller

variable {N : Set ZFSet.{u}} {H : ZFSet.{u}} {c q : Set (Finset ℕ)} {o s t : Finset ℕ}

/-! ### Blocks -/

/-- A finite set lies below its code. -/
theorem lt_code {a : ℕ} (h : a ∈ s) : a < code s :=
  Nat.lt_two_pow_self.trans_le (Finset.single_le_sum (f := fun i ↦ 2 ^ i)
    (fun _ _ ↦ Nat.zero_le _) h)

/-- The finite sets `w n` are nonempty, and each lies beyond the preceding ones. -/
structure Blocks (w : ℕ → Finset ℕ) : Prop where
  /-- The sets are nonempty. -/
  nonempty : ∀ n, (w n).Nonempty
  /-- Later sets lie beyond earlier ones. -/
  below : ∀ ⦃m n⦄, m < n → Below (w m) (w n)

/-- Two blocks with a common element are equal. -/
theorem Blocks.eq {w : ℕ → Finset ℕ} (hw : Blocks w) {m n a : ℕ} (hm : a ∈ w m) (hn : a ∈ w n) :
    m = n := by
  rcases lt_trichotomy m n with h | h | h
  · exact (lt_irrefl a (hw.below h a hm a hn)).elim
  · exact h
  · exact (lt_irrefl a (hw.below h a hn a hm)).elim

section Model

variable [TransitiveModel N]

/-- A function of the model can be applied to definable elements. -/
theorem Fn.app {α β : Type} [Coded α] [Coded β] {f : α → β} (hf : Fn N f)
    {t : (ℕ → ZFSet.{u}) → α} (ht : Term N t) : Term N (fun ρ ↦ f (t ρ)) :=
  .app1 ((hf.eq (Term.ofDef (α := β) (.var 1))).reindex (fun | 0 => 1 | _ => 0) |>.of_iff
    fun _ _ ↦ eq_comm) ht

/-- **Sparse choice.** Given a choice function `v` for a merging family and a rule `φ` for the first
argument, which may depend on a lower bound, there is a sequence of blocks chosen by this rule, and
for each `i` the blocks with the numbers `(i, l)` form a member of the family. -/
theorem Combining.exists_blocks {v : ℕ × ℕ → Finset ℕ} (hv : Combining N H v) {φ : ℕ × ℕ → ℕ}
    (hφ : Fn N φ) (h : ∀ n b, (v (φ (n, b), n.unpair.2)).Nonempty ∧
      ∀ a ∈ v (φ (n, b), n.unpair.2), b ≤ a) :
    ∃ w : ℕ → Finset ℕ, Fn N w ∧ Blocks w ∧
      (∀ n, ∃ b, w n = v (φ (n, b), n.unpair.2) ∧ ∀ m < n, ∀ a ∈ w m, a < b) ∧
      ∀ i, st {u | ∃ l, u = w (Nat.pair i l)} ∈ H := by
  let W (n b : ℕ) : Finset ℕ := v (φ (n, b), n.unpair.2)
  let b (n : ℕ) : ℕ := Nat.rec (motive := fun _ ↦ ℕ) 0 (fun n k ↦ k + code (W n k) + 1) n
  have hun {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : Term N (fun ρ ↦ (t ρ).unpair) :=
    Term.dec (α := ℕ × ℕ) ht
  have hW {t s : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) (hs : Term N s) :
      Term N (fun ρ ↦ W (t ρ) (s ρ)) :=
    hv.1.app (.prodMk (hφ.app (.prodMk ht hs)) (.snd (hun ht)))
  have hb {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : Term N (fun ρ ↦ b (t ρ)) :=
    Term.natRec (b := fun _ ↦ 0) (s := fun n k _ ↦ k + code (W n k) + 1) (.const 0)
      (.succ (.add (.ofDef (.var 1)) (.code (hW (.ofDef (.var 0)) (.ofDef (.var 1)))))) ht
  have hbs (n : ℕ) : b (n + 1) = b n + code (W n (b n)) + 1 := rfl
  have hmono : Monotone b := monotone_nat_of_le_succ fun n ↦ by rw [hbs]; omega
  have hlt {m n a : ℕ} (hmn : m < n) (ha : a ∈ W m (b m)) : a < b n := by
    have h1 := lt_code ha
    have h2 : b (m + 1) ≤ b n := hmono hmn
    rw [hbs] at h2
    omega
  refine ⟨fun n ↦ W n (b n), hW (.ofDef (.var 0)) (hb (.ofDef (.var 0))), ⟨fun n ↦ (h n _).1,
    fun m n hmn a ha c hc ↦ (hlt hmn ha).trans_le ((h n _).2 c hc)⟩,
    fun n ↦ ⟨b n, rfl, fun m hm a ha ↦ hlt hm ha⟩, fun i ↦ ?_⟩
  have := hv.2 (fun l ↦ φ (Nat.pair i l, b (Nat.pair i l))) (hφ.app (.prodMk
    (.natPair (.const i) (.ofDef (.var 0))) (hb (.natPair (.const i) (.ofDef (.var 0))))))
  convert this using 5
  simp [W]

end Model

/-! ### States -/

/-- The data of a construction with numbered states: the condition of a state, its stem and
its depth, the state after each step, and the blocks. -/
structure Plan where
  /-- The condition of a state. -/
  r : ℕ → Set (Finset ℕ)
  /-- The stem of a state. -/
  τ : ℕ → Finset ℕ
  /-- The depth of a state. -/
  dep : ℕ → ℕ
  /-- The state after the step with a given number. -/
  σ : ℕ → ℕ
  /-- The finite sets added in the steps. -/
  w : ℕ → Finset ℕ

/-- The set `A` contains the state `i₀` and all states which are obtained from its members. -/
def Plan.IsClosed (P : Plan) (i₀ : ℕ) (A : Set ℕ) : Prop :=
  i₀ ∈ A ∧ ∀ i ∈ A, ∀ l, P.σ (Nat.pair i l) ∈ A

/-- The states which belong to all closed sets of the model. -/
def Plan.reached (P : Plan) (N : Set ZFSet.{u}) (i₀ : ℕ) : Set ℕ :=
  {i | ∀ A : Set ℕ, Real N A → P.IsClosed i₀ A → i ∈ A}

/-- The nodes of the states which are reached. -/
def Plan.tree (P : Plan) (N : Set ZFSet.{u}) (i₀ : ℕ) : Set (Finset ℕ) :=
  {t | ∃ i ∈ P.reached N i₀, t = P.τ i}

/-- The requirements on a plan. -/
structure Plan.Good (P : Plan) (N : Set ZFSet.{u}) (H : ZFSet.{u}) (i₀ : ℕ) (A : Set ℕ) :
    Prop where
  /-- The conditions are given by a member of the model. -/
  def_r : STerm N (fun ρ ↦ P.r (de ℕ (ρ 0)))
  /-- The stems are given by a function of the model. -/
  def_τ : Fn N P.τ
  /-- The depths are given by a function of the model. -/
  def_dep : Fn N P.dep
  /-- The steps are given by a function of the model. -/
  def_σ : Fn N P.σ
  /-- The finite sets added are blocks. -/
  blocks : Blocks P.w
  /-- The admissible states form a member of the model. -/
  real : Real N A
  /-- The admissible states are closed under the steps. -/
  closed : P.IsClosed i₀ A
  /-- The state gives a condition with the right stem. -/
  cond : ∀ i ∈ A, IsCond H (P.r i) (P.τ i)
  /-- The steps are nodes of the condition. -/
  below : ∀ i ∈ A, ∀ l, Below (P.τ i) (P.w (Nat.pair i l))
  /-- The step adds the given finite set to the stem. -/
  τ_σ : ∀ i ∈ A, ∀ l, P.τ (P.σ (Nat.pair i l)) = P.τ i ∪ P.w (Nat.pair i l)
  /-- The conditions become stronger. -/
  r_σ : ∀ i ∈ A, ∀ l, P.r (P.σ (Nat.pair i l)) ⊆ P.r i
  /-- The depth increases by one. -/
  dep_σ : ∀ i ∈ A, ∀ l, P.dep (P.σ (Nat.pair i l)) = P.dep i + 1
  /-- The finite sets added in a state form a member of the family. -/
  steps : ∀ i ∈ A, st {u | ∃ l, u = P.w (Nat.pair i l)} ∈ H

namespace Plan.Good

variable [TransitiveModel N] {P : Plan} {i₀ i j : ℕ} {A : Set ℕ}

omit [TransitiveModel N] in
/-- The first state is reached. -/
theorem _root_.TopologyByExample.Forcing.MergeTree.Plan.start_reached :
    i₀ ∈ P.reached N i₀ := fun _ _ h ↦ h.1

omit [TransitiveModel N] in
/-- The states obtained from a state which is reached are reached. -/
theorem _root_.TopologyByExample.Forcing.MergeTree.Plan.step_reached (h : i ∈ P.reached N i₀)
    (l : ℕ) : P.σ (Nat.pair i l) ∈ P.reached N i₀ := fun B hB hc ↦ hc.2 i (h B hB hc) l

/-- The set of the states which are reached belongs to the model. -/
theorem real_reached (h : P.Good N H i₀ A) : Real N (P.reached N i₀) := by
  refine STerm.real (T := P.reached N i₀) (all_real ?_)
  unfold Plan.IsClosed
  have h1 : Term N (fun ρ ↦ P.σ (Nat.pair (de ℕ (ρ 1)) (de ℕ (ρ 0)))) :=
    h.def_σ.app (.natPair (.ofDef (.var 1)) (.ofDef (.var 0)))
  have h2 : DefinablePred N (fun ρ ↦ i₀ ∈ rd ℕ (ρ 0)) :=
    (Term.const i₀).mem (.ofDef (.var 0))
  refine .imp (.and h2 (all_coded (.imp ?_ (all_coded (h1.mem (.ofDef (.var 2)))))))
    (Term.mem (.ofDef (.var 1)) (.ofDef (.var 0)))
  exact Term.mem (.ofDef (.var 0)) (.ofDef (.var 1))

/-- Induction over the states which are reached. -/
theorem induction (h : P.Good N H i₀ A) {Q : ℕ → Prop}
    (hQ : DefinablePred N (fun ρ ↦ Q (de ℕ (ρ 0)))) (h0 : Q i₀)
    (h1 : ∀ i ∈ P.reached N i₀, i ∈ A → Q i → ∀ l, Q (P.σ (Nat.pair i l)))
    (hi : i ∈ P.reached N i₀) : Q i := by
  refine (hi {i | i ∈ P.reached N i₀ ∧ i ∈ A ∧ Q i} (STerm.real (T := _) ?_)
    ⟨⟨start_reached, h.closed.1, h0⟩, fun i hi l ↦ ⟨step_reached hi.1 l, h.closed.2 i hi.2.1 l,
      h1 i hi.1 hi.2.1 hi.2.2 l⟩⟩).2.2
  exact .and (Term.mem (.ofDef (.var 0)) (.const h.real_reached))
    (.and (Term.mem (.ofDef (.var 0)) (.const h.real)) hQ)

omit [TransitiveModel N] in
/-- The states which are reached are admissible. -/
theorem mem_of_reached (h : P.Good N H i₀ A) (hi : i ∈ P.reached N i₀) : i ∈ A :=
  hi A h.real h.closed

/-- The stem of the first state is an initial segment of all stems. -/
theorem ext_start (h : P.Good N H i₀ A) (hi : i ∈ P.reached N i₀) : Ext (P.τ i₀) (P.τ i) := by
  refine h.induction (Q := fun i ↦ Ext (P.τ i₀) (P.τ i)) ?_ (.refl _) (fun i _ hi ih l ↦ ?_) hi
  · exact Term.ext (.const _) (h.def_τ.app (.ofDef (.var 0)))
  · rw [h.τ_σ i hi l]
    exact ih.trans (h.below i hi l).ext

/-- A state which is reached is the first one or is obtained by a step. -/
theorem eq_or_step (h : P.Good N H i₀ A) (hi : i ∈ P.reached N i₀) :
    i = i₀ ∨ ∃ j, j ∈ P.reached N i₀ ∧ ∃ l, i = P.σ (Nat.pair j l) := by
  refine h.induction (Q := fun i ↦ i = i₀ ∨ ∃ j, j ∈ P.reached N i₀ ∧ ∃ l, i = P.σ (Nat.pair j l))
    ?_ (.inl rfl) (fun i hi _ _ l ↦ .inr ⟨i, hi, l, rfl⟩) hi
  refine .or ((Term.ofDef (.var 0)).eq (.const _)) (ex_coded (.and
    (Term.mem (.ofDef (.var 0)) (.const h.real_reached)) (ex_coded ?_)))
  exact (Term.ofDef (.var 2)).eq (h.def_σ.app (.natPair (.ofDef (.var 1)) (.ofDef (.var 0))))

/-- If the stem of a state is an initial segment of the stem of another one, then the two states are
equal, or the second one is deeper; and its condition is stronger. -/
theorem of_ext (h : P.Good N H i₀ A) (hj : j ∈ P.reached N i₀) : ∀ i, i ∈ P.reached N i₀ →
    Ext (P.τ i) (P.τ j) → (i = j ∨ P.dep i < P.dep j) ∧ P.r j ⊆ P.r i := by
  refine h.induction (Q := fun j ↦ ∀ i, i ∈ P.reached N i₀ →
    Ext (P.τ i) (P.τ j) → (i = j ∨ P.dep i < P.dep j) ∧ P.r j ⊆ P.r i) ?_ (fun i hi hij ↦ ?_)
    (fun j hjr hj ih l i hi hij ↦ ?_) hj
  · have h1 := h.def_τ.app (.ofDef (.var 0))
    have h2 := h.def_τ.app (.ofDef (.var 1))
    have h3 := h.def_dep.app (.ofDef (.var 0))
    have h4 := h.def_dep.app (.ofDef (.var 1))
    have h5 : STerm N (fun ρ ↦ P.r (de ℕ (ρ 1))) :=
      (h.def_r.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
    refine all_coded (.imp (Term.mem (.ofDef (.var 0)) (.const h.real_reached))
      (.imp (h1.ext h2) (.and (.or ((Term.ofDef (.var 0)).eq (.ofDef (.var 1))) (h3.lt h4)) ?_)))
    exact h5.subset h.def_r
  · -- a stem below the first one is the first one
    have he := hij.antisymm (h.ext_start hi)
    rcases h.eq_or_step hi with rfl | ⟨k, hk, l, rfl⟩
    · exact ⟨.inl rfl, subset_rfl⟩
    · have hkA := h.mem_of_reached hk
      obtain ⟨a, ha⟩ := h.blocks.nonempty (Nat.pair k l)
      rw [h.τ_σ k hkA l] at he
      have h1 := (h.ext_start hk).1 (he ▸ Finset.mem_union_right _ ha)
      exact (lt_irrefl a (h.below k hkA l a h1 a ha)).elim
  · have hstep : Ext (P.τ i) (P.τ j) →
        (i = P.σ (Nat.pair j l) ∨ P.dep i < P.dep (P.σ (Nat.pair j l))) ∧
          P.r (P.σ (Nat.pair j l)) ⊆ P.r i := fun he ↦ by
      obtain ⟨h1, h2⟩ := ih i hi he
      refine ⟨.inr ?_, (h.r_σ j hj l).trans h2⟩
      rw [h.dep_σ j hj l]
      rcases h1 with rfl | h1 <;> omega
    rcases h.eq_or_step hi with rfl | ⟨k, hk, m, rfl⟩
    · exact hstep (h.ext_start hjr)
    have hkA := h.mem_of_reached hk
    rw [h.τ_σ k hkA m, h.τ_σ j hj l] at hij
    by_cases hc : ∃ a ∈ P.w (Nat.pair k m), a ∈ P.w (Nat.pair j l)
    · obtain ⟨a, ha, hb⟩ := hc
      rw [h.blocks.eq ha hb]
      exact ⟨.inl rfl, subset_rfl⟩
    push Not at hc
    refine hstep ?_
    rw [h.τ_σ k hkA m]
    obtain ⟨a, ha⟩ := h.blocks.nonempty (Nat.pair k m)
    have haj := (Finset.mem_union.mp (hij.1 (Finset.mem_union_right _ ha))).resolve_right (hc a ha)
    refine ⟨fun b hb ↦ ?_, fun b hb hbn ↦ hij.2 b (Finset.mem_union_left _ hb) hbn⟩
    refine (Finset.mem_union.mp (hij.1 hb)).resolve_right fun hbw ↦ ?_
    rcases Finset.mem_union.mp hb with hb | hb
    · exact absurd (h.below k hkA m b hb a ha) (h.below j hj l a haj b hbw).le.not_gt
    · exact hc b hb hbw

/-- Below each state which is reached there are states of all smaller depths. -/
theorem exists_dep (h : P.Good N H i₀ A) {n : ℕ} (hn : P.dep i₀ ≤ n) (hj : j ∈ P.reached N i₀) :
    n ≤ P.dep j → ∃ i, i ∈ P.reached N i₀ ∧ P.dep i = n ∧ Ext (P.τ i) (P.τ j) := by
  refine h.induction (Q := fun j ↦ n ≤ P.dep j → ∃ i, i ∈ P.reached N i₀ ∧ P.dep i = n ∧
    Ext (P.τ i) (P.τ j)) ?_ (fun h' ↦ ⟨i₀, start_reached, hn.antisymm h', .refl _⟩)
    (fun j hjr hj ih l h' ↦ ?_) hj
  · have h1 := h.def_τ.app (.ofDef (.var 0))
    have h2 := h.def_τ.app (.ofDef (.var 1))
    have h3 := h.def_dep.app (.ofDef (.var 0))
    exact .imp ((Term.const n).le h3) (ex_coded (.and (Term.mem (.ofDef (.var 0))
      (.const h.real_reached)) (.and (h3.eq (.const n)) (h1.ext h2))))
  · rw [h.dep_σ j hj l] at h'
    rcases h'.lt_or_eq with h' | h'
    · obtain ⟨i, hi, h1, h2⟩ := ih (Nat.lt_succ_iff.mp h')
      exact ⟨i, hi, h1, h2.trans (h.τ_σ j hj l ▸ (h.below j hj l).ext)⟩
    · exact ⟨_, step_reached hjr l, (h.dep_σ j hj l).trans h'.symm, .refl _⟩

/-- The tree belongs to the model. -/
theorem real_tree (h : P.Good N H i₀ A) : Real N (P.tree N i₀) :=
  STerm.real (T := P.tree N i₀) (ex_coded (.and (Term.mem (.ofDef (.var 0))
    (.const h.real_reached)) ((Term.ofDef (.var 1)).eq (h.def_τ.app (.ofDef (.var 0))))))

/-- The part of the tree above the stem of a state is contained in the condition of this state. -/
theorem above_subset (h : P.Good N H i₀ A) (hi : i ∈ P.reached N i₀) :
    above (P.τ i) (P.tree N i₀) ⊆ P.r i := by
  rintro _ ⟨⟨j, hj, rfl⟩, he⟩
  exact (h.of_ext hj i hi he).2 (h.cond j (h.mem_of_reached hj)).stem

/-- **Fusion.** The tree is a condition. -/
theorem isCond (h : P.Good N H i₀ A) (hH : Merging N H) :
    IsCond H (P.tree N i₀) (P.τ i₀) where
  stem := ⟨i₀, start_reached, rfl⟩
  ext := by
    rintro _ ⟨i, hi, rfl⟩
    exact h.ext_start hi
  steps := by
    rintro _ ⟨i, hi, rfl⟩
    have hiA := h.mem_of_reached hi
    refine hH.up (h.steps i hiA) (STerm.real (T := Steps _ _)
      (.steps (.const h.real_tree) (.const _))) ?_
    rintro _ ⟨l, rfl⟩
    exact ⟨h.blocks.nonempty _, h.below i hiA l, _, step_reached hi l, (h.τ_σ i hiA l).symm⟩

/-- Every condition contained in the tree has a node above which it is contained in the condition
of a state of a given depth. -/
theorem exists_state (h : P.Good N H i₀ A) (hH : Merging N H) (hc : IsCond H c o)
    (hcP : c ⊆ P.tree N i₀) {n : ℕ} (hn : P.dep i₀ ≤ n) :
    ∃ t ∈ c, ∃ i ∈ P.reached N i₀, P.dep i = n ∧ Ext (P.τ i) t ∧ above t c ⊆ P.r i := by
  -- there are nodes of arbitrarily large depth
  have hdeep : ∀ k, ∃ j ∈ P.reached N i₀, P.τ j ∈ c ∧ k ≤ P.dep j := fun k ↦ by
    induction k with
    | zero =>
      obtain ⟨j, hj, he⟩ := hcP hc.stem
      exact ⟨j, hj, he ▸ hc.stem, Nat.zero_le _⟩
    | succ k ih =>
      obtain ⟨j, hj, hjc, hk⟩ := ih
      obtain ⟨u, ⟨a, ha⟩, hbu, huc⟩ :
          ∃ u, u ∈ Steps c (P.τ j) :=
        hH.exists_mem (hc.steps _ hjc)
      obtain ⟨j', hj', he⟩ := hcP huc
      refine ⟨j', hj', he ▸ huc, ?_⟩
      rcases (h.of_ext hj' j hj (he ▸ hbu.ext)).1 with rfl | h1
      · exact (lt_irrefl a (hbu a (he ▸ Finset.mem_union_right _ ha) a ha)).elim
      · omega
  obtain ⟨j, hj, hjc, hnj⟩ := hdeep n
  obtain ⟨i, hi, hin, hij⟩ := h.exists_dep hn hj hnj
  exact ⟨_, hjc, i, hi, hin, hij, fun t ht ↦ h.above_subset hi ⟨hcP ht.1, hij.trans ht.2⟩⟩

end Plan.Good

end TopologyByExample.Forcing.MergeTree
