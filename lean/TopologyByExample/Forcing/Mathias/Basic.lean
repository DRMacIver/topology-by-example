/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Definable
public import TopologyByExample.Forcing.Sacks.Fusion

/-!
# Mathias forcing inside a transitive model

A Mathias condition is given by a finite increasing sequence `s` and an infinite set `A` of natural
numbers larger than all terms of `s`. It is coded by the set of all one-step extensions of `s` by
members of `A`. This is a set of finite sequences, from which `s` and `A` can be recovered. A
stronger condition extends `s` by an increasing sequence of members of `A`, and shrinks `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace Mathias

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t v A B X p q k : ZFSet.{u}}

/-- The number `k` is larger than all terms of `s`. -/
def Above (s k : ZFSet.{u}) : Prop := ∀ v ∈ ran s, v ∈ k

/-- The members of `B` larger than all terms of `s`. -/
def tail (s B : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (Above s) B

/-- Finite sequences obtained from `s` by appending members of `B` in increasing order. -/
inductive Node (s B : ZFSet.{u}) : ZFSet.{u} → Prop
  | base : Node s B s
  | step {t k : ZFSet.{u}} : Node s B t → k ∈ B → Above t k → Node s B (snoc t k)

/-- The code of the condition given by `s` and `A`. -/
def code (s A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ k ∈ A, t = snoc s k) (finSeqs ZFSet.omega)

/-- The pair of `s` and `A` is a Mathias condition of the model. -/
structure Cond (N : Set ZFSet.{u}) (s A : ZFSet.{u}) : Prop where
  /-- The stem is a finite sequence. -/
  seq : s ∈ finSeqs ZFSet.omega
  /-- The stem is increasing. -/
  incr : Node ∅ ZFSet.omega s
  /-- The infinite part belongs to the model. -/
  mem : A ∈ N
  /-- The infinite part is infinite. -/
  inf : IsInfiniteSubOmega A
  /-- The infinite part lies above the stem. -/
  above : ∀ k ∈ A, Above s k

/-- A number above a larger number which is above `s` is itself above `s`. -/
theorem Above.mono {l : ZFSet.{u}} (h : Above s k) (hkl : k ∈ l) (hl : l ∈ ZFSet.omega) :
    Above s l :=
  fun v hv ↦ (isOrdinal_omega.mem hl).isTransitive _ hkl (h v hv)

/-- A number is above an extended sequence when it is above the sequence and the new term. -/
theorem above_snoc_iff {l : ZFSet.{u}} : Above (snoc s k) l ↔ Above s l ∧ k ∈ l := by
  constructor
  · intro h
    refine ⟨fun v hv ↦ ?_, h k (mem_ran.mpr ⟨_, mem_snoc.mpr (.inl rfl)⟩)⟩
    obtain ⟨a, ha⟩ := mem_ran.mp hv
    exact h v (mem_ran.mpr ⟨a, mem_snoc.mpr (.inr ha)⟩)
  · rintro ⟨h, hk⟩ v hv
    obtain ⟨a, ha⟩ := mem_ran.mp hv
    rcases mem_snoc.mp ha with he | ha
    · obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
      exact hk
    · exact h v (mem_ran.mpr ⟨a, ha⟩)

/-- The members of a tail. -/
theorem mem_tail : k ∈ tail s B ↔ k ∈ B ∧ Above s k := ZFSet.mem_sep

/-- A tail is a subset of the original set. -/
theorem tail_subset (s B : ZFSet.{u}) : tail s B ⊆ B := ZFSet.sep_subset

/-- Tails above the same sequence are monotone. -/
theorem tail_mono (h : A ⊆ B) : tail s A ⊆ tail s B :=
  fun _ hk ↦ mem_tail.mpr ⟨h (mem_tail.mp hk).1, (mem_tail.mp hk).2⟩

/-- The members of the code of a condition are the one-term extensions of its stem. -/
theorem mem_code (hs : s ∈ finSeqs ZFSet.omega) (hA : A ⊆ ZFSet.omega) :
    t ∈ code s A ↔ ∃ k ∈ A, t = snoc s k := by
  refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨k, hk, rfl⟩ := h
  exact snoc_mem_finSeqs hs (hA hk)

/-- The one-term extension of `s` by `k` belongs to the code exactly when `k` is in the set. -/
theorem snoc_mem_code (hs : s ∈ finSeqs ZFSet.omega) (hA : A ⊆ ZFSet.omega)
    (hk : k ∈ ZFSet.omega) : snoc s k ∈ code s A ↔ k ∈ A := by
  rw [mem_code hs hA]
  constructor
  · rintro ⟨l, hl, he⟩
    exact snoc_inj hs hk (hA hl) he ▸ hl
  · exact fun h ↦ ⟨k, h, rfl⟩

/-- A one-term extension differs from the original sequence. -/
theorem snoc_ne (s k : ZFSet.{u}) : snoc s k ≠ s := fun h ↦
  ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, h ▸ mem_snoc.mpr (.inl rfl)⟩)

/-- A one-term extension determines the sequence and the new term. -/
theorem snoc_stem_inj {l : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega)
    (ht : t ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
    (h : snoc s k = snoc t l) : s = t := by
  have h1 : s ⊆ t := ((subset_snoc_iff hs ht hl).mp (h ▸ subset_snoc s k)).resolve_left
    fun he ↦ snoc_ne s k (h.trans he.symm)
  have h2 : t ⊆ s := ((subset_snoc_iff ht hs hk).mp (h ▸ subset_snoc t l)).resolve_left
    fun he ↦ snoc_ne t l (h.symm.trans he.symm)
  exact ZFSet.ext fun _ ↦ ⟨fun h ↦ h1 h, fun h ↦ h2 h⟩

/-- An infinite set is nonempty. -/
theorem nonempty_of_inf (h : IsInfiniteSubOmega A) : ∃ k, k ∈ A :=
  let ⟨k, hk, _⟩ := h.2 _ ZFSet.omega_zero
  ⟨k, hk⟩

omit [TransitiveModel N] in
/-- A code determines the condition. -/
theorem Cond.code_inj (h : Cond N s A) (h' : Cond N t B) (he : code s A = code t B) :
    s = t ∧ A = B := by
  obtain ⟨k, hk⟩ := nonempty_of_inf h.inf
  obtain ⟨l, hl, hkl⟩ := (mem_code h'.seq h'.inf.1).mp
    (he ▸ (snoc_mem_code h.seq h.inf.1 (h.inf.1 hk)).mpr hk)
  obtain rfl := snoc_stem_inj h.seq h'.seq (h.inf.1 hk) (h'.inf.1 hl) hkl
  refine ⟨rfl, ZFSet.ext fun k ↦ ⟨fun hk ↦ ?_, fun hk ↦ ?_⟩⟩
  · exact (snoc_mem_code h.seq h'.inf.1 (h.inf.1 hk)).mp
      (he ▸ (snoc_mem_code h.seq h.inf.1 (h.inf.1 hk)).mpr hk)
  · exact (snoc_mem_code h.seq h.inf.1 (h'.inf.1 hk)).mp
      (he ▸ (snoc_mem_code h.seq h'.inf.1 (h'.inf.1 hk)).mpr hk)

namespace Node

/-- A node extends the stem. -/
theorem subset (h : Node s B t) : s ⊆ t := by
  induction h with
  | base => exact fun _ h ↦ h
  | step _ _ _ ih => exact fun _ h ↦ subset_snoc _ _ (ih h)

/-- A node is a finite sequence. -/
theorem seq (h : Node s B t) (hs : s ∈ finSeqs ZFSet.omega) (hB : B ⊆ ZFSet.omega) :
    t ∈ finSeqs ZFSet.omega := by
  induction h with
  | base => exact hs
  | step _ hk _ ih => exact snoc_mem_finSeqs ih (hB hk)

/-- Nodes over a set are nodes over any larger set. -/
theorem mono (h : Node s B t) (hBA : B ⊆ A) : Node s A t := by
  induction h with
  | base => exact .base
  | step _ hk ha ih => exact .step ih (hBA hk) ha

/-- Nodes above a node are nodes. -/
theorem trans (h : Node s A t) (h' : Node t B v) (hBA : B ⊆ A) : Node s A v := by
  induction h' with
  | base => exact h
  | step _ hk ha ih => exact .step ih (hBA hk) ha

/-- Between two nodes the added terms lie in the tail. -/
theorem above (h : Node s B t) : ∀ {k}, Above t k → Above s k := by
  intro k hk v hv
  obtain ⟨a, ha⟩ := mem_ran.mp hv
  exact hk v (mem_ran.mpr ⟨a, h.subset ha⟩)

/-- Tails decrease along nodes. -/
theorem tail_subset_tail (h : Node s B t) : tail t A ⊆ tail s A :=
  fun _ hk ↦ mem_tail.mpr ⟨(mem_tail.mp hk).1, h.above (mem_tail.mp hk).2⟩

/-- A node above `t` which extends a node `t` of the same tree is a node over `t`. -/
theorem of_subset (hs : s ∈ finSeqs ZFSet.omega) (hB : B ⊆ ZFSet.omega) (h : Node s B v)
    (ht : Node s B t) (hsub : t ⊆ v) : Node t (tail t B) v := by
  induction h with
  | base =>
    have he : t = s := ZFSet.ext fun _ ↦ ⟨fun h ↦ hsub h, fun h ↦ ht.subset h⟩
    exact he ▸ .base
  | @step v k hv hk ha ih =>
    rcases (subset_snoc_iff (ht.seq hs hB) (hv.seq hs hB) (hB hk)).mp hsub with rfl | h
    · exact .base
    · have := ih h
      exact .step this (mem_tail.mpr ⟨hk, this.above ha⟩) ha

/-- The first new term of a longer node. -/
theorem eq_or_first (h : Node s B t) : t = s ∨ ∃ k ∈ B, Above s k ∧ Node (snoc s k) B t := by
  induction h with
  | base => exact .inl rfl
  | step h hk ha ih =>
    rcases ih with rfl | ⟨l, hl, hal, h'⟩
    · exact .inr ⟨_, hk, ha, .base⟩
    · exact .inr ⟨l, hl, hal, .step h' hk ha⟩

end Node

/-! ### Conditions and nodes -/

omit [TransitiveModel N] in
/-- The set of a condition is its own tail above the stem. -/
theorem Cond.tail_eq (h : Cond N s A) : tail s A = A :=
  ZFSet.ext fun _ ↦ ⟨fun hk ↦ tail_subset _ _ hk, fun hk ↦ mem_tail.mpr ⟨hk, h.above _ hk⟩⟩

/-- Some natural number is larger than all terms of a finite sequence. -/
theorem exists_above (hs : s ∈ finSeqs ZFSet.omega) (h : Node ∅ ZFSet.omega s) :
    ∃ n ∈ ZFSet.omega, Above s n := by
  induction h with
  | base =>
    refine ⟨_, ZFSet.omega_zero, fun v hv ↦ ?_⟩
    obtain ⟨a, ha⟩ := mem_ran.mp hv
    exact (ZFSet.notMem_empty _ ha).elim
  | @step t k ht hk ha _ =>
    refine ⟨insert k k, ZFSet.omega_succ hk, above_snoc_iff.mpr
      ⟨ha.mono (ZFSet.mem_insert _ _) (ZFSet.omega_succ hk), ZFSet.mem_insert _ _⟩⟩

/-- The relation `Above` is given by a bounded formula. -/
theorem delta0_above (s k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Above (ρ s) (ρ k)) :=
  PureDelta0.ball_ran s (PureDelta0.mem 0 (k + 1))

/-- Tails belong to the model. -/
theorem tail_mem (hs : s ∈ N) (hB : B ∈ N) : tail s B ∈ N :=
  sep_mem_of_definable (((delta0_above 0 1).toDefinablePred.spec hs).of_iff
    fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]) hB

/-- A tail of an infinite set above an increasing sequence is infinite. -/
theorem inf_tail (hs : s ∈ finSeqs ZFSet.omega) (hi : Node ∅ ZFSet.omega s)
    (hB : IsInfiniteSubOmega B) : IsInfiniteSubOmega (tail s B) := by
  refine ⟨fun _ h ↦ hB.1 (tail_subset _ _ h), fun n hn ↦ ?_⟩
  obtain ⟨m, hm, hsm⟩ := exists_above hs hi
  have ho := isOrdinal_omega.{u}
  rcases (ho.mem hn).mem_trichotomous (ho.mem hm) with h | h | h
  · obtain ⟨k, hk, hmk⟩ := hB.2 m hm
    exact ⟨k, mem_tail.mpr ⟨hk, hsm.mono hmk (hB.1 hk)⟩,
      (ho.mem (hB.1 hk)).isTransitive _ hmk h⟩
  · obtain ⟨k, hk, hmk⟩ := hB.2 m hm
    exact ⟨k, mem_tail.mpr ⟨hk, hsm.mono hmk (hB.1 hk)⟩, h ▸ hmk⟩
  · obtain ⟨k, hk, hnk⟩ := hB.2 n hn
    exact ⟨k, mem_tail.mpr ⟨hk, hsm.mono ((ho.mem (hB.1 hk)).isTransitive _ hnk h) (hB.1 hk)⟩,
      hnk⟩

/-- Extending the stem of a condition. -/
theorem Cond.node (h : Cond N s A) (ht : Node s A t) : Cond N t (tail t A) := by
  have hs := ht.seq h.seq h.inf.1
  have hi : Node ∅ ZFSet.omega t := h.incr.trans ht h.inf.1
  exact ⟨hs, hi, tail_mem (trans (finSeqs_mem_of_mem omega_mem) hs) h.mem, inf_tail hs hi h.inf,
    fun _ hk ↦ (mem_tail.mp hk).2⟩

omit [TransitiveModel N] in
/-- Shrinking the infinite part of a condition. -/
theorem Cond.shrink (h : Cond N s A) (hX : X ∈ N) (hi : IsInfiniteSubOmega X) (hXA : X ⊆ A) :
    Cond N s X :=
  ⟨h.seq, h.incr, hX, hi, fun _ hk ↦ h.above _ (hXA hk)⟩

/-- The empty stem and all natural numbers form a condition. -/
theorem cond_top : Cond N ∅ ZFSet.omega :=
  ⟨empty_mem_finSeqs_omega, .base, omega_mem, ⟨fun _ h ↦ h, fun n hn ↦
    ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩, fun k _ v hv ↦ by
      obtain ⟨a, ha⟩ := mem_ran.mp hv
      exact (ZFSet.notMem_empty _ ha).elim⟩

/-! ### Bounded formulas -/

/-- Bounded form of `Node`, for a set `p` coding the condition. -/
def Flat (s p t : ZFSet.{u}) : Prop :=
  s ⊆ t ∧ ∀ i v, ZFSet.pair i v ∈ t → i ∈ dom s ∨
    (snoc s v ∈ p ∧ ∀ j w, ZFSet.pair j w ∈ t → j ∈ i → w ∈ v)

/-- The relation `Flat` is given by a bounded formula. -/
theorem delta0_flat (s p t : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Flat (ρ s) (ρ p) (ρ t)) :=
  (PureDelta0.subset s t).and (PureDelta0.ball_pair_mem t ((PureDelta0.mem_dom 1 (s + 2)).or
    ((PureDelta0.snoc_mem (p + 2) (s + 2) 0).and
      (PureDelta0.ball_pair_mem (t + 2) ((PureDelta0.mem 1 3).imp (PureDelta0.mem 0 2))))))

/-- Bounded form of the statement that a sequence is increasing. -/
def Increasing (s : ZFSet.{u}) : Prop :=
  ∀ i v, ZFSet.pair i v ∈ s → ∀ j w, ZFSet.pair j w ∈ s → j ∈ i → w ∈ v

/-- The property `Increasing` is given by a bounded formula. -/
theorem delta0_increasing (s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Increasing (ρ s)) :=
  PureDelta0.ball_pair_mem s (PureDelta0.ball_pair_mem (s + 2)
    ((PureDelta0.mem 1 3).imp (PureDelta0.mem 0 2)))

/-- A bounded description of nodes in terms of the code of a condition. -/
theorem node_iff (hs : s ∈ finSeqs ZFSet.omega) (hA : A ⊆ ZFSet.omega)
    (ht : t ∈ finSeqs ZFSet.omega) : Node s A t ↔ Flat s (code s A) t := by
  constructor
  · intro h
    clear ht
    induction h with
    | base => exact ⟨fun _ h ↦ h, fun i v h ↦ .inl (mem_dom.mpr ⟨v, h⟩)⟩
    | @step t k ht hk ha ih =>
      have htF := ht.seq hs hA
      refine ⟨fun _ h ↦ subset_snoc _ _ (ih.1 h), fun i v h ↦ ?_⟩
      rcases mem_snoc.mp h with he | h
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        refine .inr ⟨(snoc_mem_code hs hA (hA hk)).mpr hk, fun j w hj hji ↦ ?_⟩
        rcases mem_snoc.mp hj with he | hj
        · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
          exact (ZFSet.mem_irrefl _ hji).elim
        · exact ha _ (mem_ran.mpr ⟨j, hj⟩)
      · rcases ih.2 i v h with h' | ⟨h1, h2⟩
        · exact .inl h'
        refine .inr ⟨h1, fun j w hj hji ↦ ?_⟩
        rcases mem_snoc.mp hj with he | hj
        · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
          exact (ZFSet.mem_asymm hji (mem_dom.mpr ⟨v, h⟩)).elim
        · exact h2 j w hj hji
  · intro h
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    induction n generalizing t with
    | zero =>
      have he : s = t := finSeqs_eq_of_subset_dom_eq hs ht h.1 (ZFSet.ext fun x ↦
        ⟨fun hx ↦ finSeqs_subset_dom_of_subset h.1 hx, fun hx ↦ by
          rw [hn] at hx
          exact (ZFSet.notMem_empty _ hx).elim⟩)
      exact he ▸ .base
    | succ n ih =>
      by_cases he : s = t
      · exact he ▸ .base
      have hnt : zfNat n ∈ dom t := hn ▸ zfNat_mem_iff.mpr n.lt_succ_self
      have hsub : zfNat n ⊆ dom t := hn ▸ zfNat_subset_iff.mpr n.le_succ
      have hr := restrict_mem_finSeqs ht hsub (zfNat_mem_omega n)
      have hv := finSeqs_apply_mem_omega ht hnt
      have hdom := dom_restrict_of_subset hsub
      have hsn : t = snoc (restrict t (zfNat n)) (apply t (zfNat n)) := by
        rw [← restrict_succ_eq_snoc ht hnt]
        exact (hn ▸ finSeqs_restrict_self ht).symm
      have hst : s ⊆ restrict t (zfNat n) :=
        ((subset_snoc_iff hs hr hv).mp (hsn ▸ h.1)).resolve_left fun h' ↦ he (h'.trans hsn.symm)
      have hp := pair_apply_mem (finSeqs_isFunction ht) hnt
      have hr' : ∀ {x}, x ∈ restrict t (zfNat n) → x ∈ t := fun h ↦ (mem_restrict.mp h).1
      obtain ⟨h1, h2⟩ := (h.2 _ _ hp).resolve_left fun h' ↦ by
        have h' := finSeqs_subset_dom_of_subset hst h'
        rw [hdom] at h'
        exact ZFSet.mem_irrefl _ h'
      have hb := ih hr ⟨hst, fun i v hi ↦ (h.2 i v (hr' hi)).imp_right
        fun ⟨h, h'⟩ ↦ ⟨h, fun j w hj ↦ h' j w (hr' hj)⟩⟩ hdom
      rw [hsn]
      refine .step hb ((snoc_mem_code hs hA hv).mp h1) fun v hv ↦ ?_
      obtain ⟨a, ha⟩ := mem_ran.mp hv
      exact h2 a v (hr' ha) (hdom ▸ mem_dom.mpr ⟨v, ha⟩)

/-- A finite sequence is increasing exactly when it is a node above the empty stem. -/
theorem increasing_iff (hs : s ∈ finSeqs ZFSet.omega) :
    Node ∅ ZFSet.omega s ↔ Increasing s := by
  have he : dom (∅ : ZFSet.{u}) = ∅ := ZFSet.ext fun x ↦ ⟨fun h ↦ by
    obtain ⟨_, h⟩ := mem_dom.mp h
    exact (ZFSet.notMem_empty _ h).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  rw [node_iff empty_mem_finSeqs_omega (fun _ h ↦ h) hs]
  constructor
  · intro h i v hi
    rcases h.2 i v hi with h | h
    · exact (ZFSet.notMem_empty _ (he ▸ h)).elim
    · exact h.2
  · refine fun h ↦ ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun i v hi ↦ .inr ⟨?_, h i v hi⟩⟩
    have hv := (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom hs).1 hi)).2
    exact (snoc_mem_code empty_mem_finSeqs_omega (fun _ h ↦ h) hv).mpr hv

/-- Bounded form of the statement that `p` codes a condition with stem `s`. -/
def CodeOn (p s w : ZFSet.{u}) : Prop :=
  Increasing s ∧ (∀ t ∈ p, ∃ k ∈ w, t = snoc s k ∧ Above s k) ∧
    ∀ n ∈ w, ∃ k ∈ w, n ∈ k ∧ snoc s k ∈ p

/-- The relation `CodeOn` is given by a bounded formula. -/
theorem delta0_codeOn (p s w : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ CodeOn (ρ p) (ρ s) (ρ w)) :=
  (delta0_increasing s).and ((PureDelta0.ball p (PureDelta0.bex (w + 1)
    ((PureDelta0.isSnoc (s + 2) 0 1).and (delta0_above (s + 2) 0)))).and
      (PureDelta0.ball w (PureDelta0.bex (w + 1)
        ((PureDelta0.mem 1 0).and (PureDelta0.snoc_mem (p + 2) (s + 2) 0)))))

/-- Being the code of a given stem and set is a bounded formula. -/
theorem delta0_isCode (p s A : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    (∀ t ∈ ρ p, ∃ k ∈ ρ A, t = snoc (ρ s) k) ∧ ∀ k ∈ ρ A, snoc (ρ s) k ∈ ρ p) :=
  (PureDelta0.ball p (PureDelta0.bex (A + 1) (PureDelta0.isSnoc (s + 2) 0 1))).and
    (PureDelta0.ball A (PureDelta0.snoc_mem (p + 1) (s + 1) 0))

/-- Codes belong to the model. -/
theorem code_mem (hs : s ∈ N) (hA : A ∈ N) : code s A ∈ N :=
  sep_mem_of_definable ((((PureDelta0.bex 0 (PureDelta0.isSnoc 2 0 3)).toDefinablePred.spec
    hA).spec hs).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]) (finSeqs_mem_of_mem omega_mem)

/-- A set is the code of a stem and a set exactly when it has the required members. -/
theorem eq_code_iff (hs : s ∈ finSeqs ZFSet.omega) (hA : A ⊆ ZFSet.omega) :
    p = code s A ↔ (∀ t ∈ p, ∃ k ∈ A, t = snoc s k) ∧ ∀ k ∈ A, snoc s k ∈ p := by
  constructor
  · rintro rfl
    exact ⟨fun t ht ↦ (mem_code hs hA).mp ht, fun k hk ↦ (mem_code hs hA).mpr ⟨k, hk, rfl⟩⟩
  · rintro ⟨h1, h2⟩
    refine ZFSet.ext fun t ↦ ⟨fun ht ↦ (mem_code hs hA).mpr (h1 t ht), fun ht ↦ ?_⟩
    obtain ⟨k, hk, rfl⟩ := (mem_code hs hA).mp ht
    exact h2 k hk

/-- The bounded formula `CodeOn` recognises the codes of the conditions with a given stem. -/
theorem codeOn_iff (hp : p ∈ N) (hs : s ∈ finSeqs ZFSet.omega) :
    CodeOn p s ZFSet.omega ↔ ∃ A, Cond N s A ∧ p = code s A := by
  constructor
  · rintro ⟨h0, h1, h2⟩
    have hsN : s ∈ N := trans (finSeqs_mem_of_mem omega_mem) hs
    let A := ZFSet.sep (fun k ↦ snoc s k ∈ p) ZFSet.omega
    have hA : A ⊆ ZFSet.omega := ZFSet.sep_subset
    have hAN : A ∈ N := sep_mem_of_definable
      ((((PureDelta0.snoc_mem 0 1 2).toDefinablePred.spec hp).spec hsN).of_iff
        fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]) omega_mem
    refine ⟨A, ⟨hs, (increasing_iff hs).mpr h0, hAN, ⟨hA, fun n hn ↦ ?_⟩, fun k hk ↦ ?_⟩,
      (eq_code_iff hs hA).mpr ⟨fun t ht ↦ ?_, fun k hk ↦ (ZFSet.mem_sep.mp hk).2⟩⟩
    · obtain ⟨k, hk, hnk, h⟩ := h2 n hn
      exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, h⟩, hnk⟩
    · obtain ⟨hk, h⟩ := ZFSet.mem_sep.mp hk
      obtain ⟨l, hl, he, ha⟩ := h1 _ h
      exact snoc_inj hs hk hl he ▸ ha
    · obtain ⟨k, hk, rfl, -⟩ := h1 t ht
      exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, ht⟩, rfl⟩
  · rintro ⟨A, h, rfl⟩
    refine ⟨(increasing_iff hs).mp h.incr, fun t ht ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨k, hk, rfl⟩ := (mem_code hs h.inf.1).mp ht
      exact ⟨k, h.inf.1 hk, rfl, h.above k hk⟩
    · obtain ⟨k, hk, hnk⟩ := h.inf.2 n hn
      exact ⟨k, h.inf.1 hk, hnk, (snoc_mem_code hs h.inf.1 (h.inf.1 hk)).mpr hk⟩

/-- Bounded form of the order, with the set of finite sequences and `ω` as parameters. -/
def OrderOn (q p F w : ZFSet.{u}) : Prop :=
  ∃ s ∈ F, ∃ t ∈ F, CodeOn p s w ∧ CodeOn q t w ∧ Flat s p t ∧
    ∀ k ∈ w, snoc t k ∈ q → snoc s k ∈ p

/-- The relation `OrderOn` is given by a bounded formula. -/
theorem delta0_orderOn (q p F w : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    OrderOn (ρ q) (ρ p) (ρ F) (ρ w)) :=
  PureDelta0.bex F (PureDelta0.bex (F + 1) ((delta0_codeOn (p + 2) 1 (w + 2)).and
    ((delta0_codeOn (q + 2) 0 (w + 2)).and ((delta0_flat 1 (p + 2) 0).and (PureDelta0.ball (w + 2)
      ((PureDelta0.snoc_mem (q + 3) 1 0).imp (PureDelta0.snoc_mem (p + 3) 2 0)))))))

/-- The order in terms of stems and infinite parts. -/
theorem orderOn_iff (hq : q ∈ N) (hp : p ∈ N) :
    OrderOn q p (finSeqs ZFSet.omega) ZFSet.omega ↔ ∃ s A t X, Cond N s A ∧ Cond N t X ∧
      p = code s A ∧ q = code t X ∧ Node s A t ∧ X ⊆ A := by
  constructor
  · rintro ⟨s, hs, t, ht, h1, h2, h3, h4⟩
    obtain ⟨A, hA, rfl⟩ := (codeOn_iff hp hs).mp h1
    obtain ⟨X, hX, rfl⟩ := (codeOn_iff hq ht).mp h2
    refine ⟨s, A, t, X, hA, hX, rfl, rfl, (node_iff hs hA.inf.1 ht).mpr h3, fun k hk ↦ ?_⟩
    have hw := hX.inf.1 hk
    exact (snoc_mem_code hs hA.inf.1 hw).mp (h4 k hw ((snoc_mem_code ht hX.inf.1 hw).mpr hk))
  · rintro ⟨s, A, t, X, hA, hX, rfl, rfl, hn, hs⟩
    refine ⟨s, hA.seq, t, hX.seq, (codeOn_iff hp hA.seq).mpr ⟨A, hA, rfl⟩,
      (codeOn_iff hq hX.seq).mpr ⟨X, hX, rfl⟩, (node_iff hA.seq hA.inf.1 hX.seq).mp hn,
      fun k hk h ↦ ?_⟩
    exact (snoc_mem_code hA.seq hA.inf.1 hk).mpr (hs ((snoc_mem_code hX.seq hX.inf.1 hk).mp h))

end Mathias

open TransitiveModel Mathias

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t A X p q : ZFSet.{u}}

/-- The set of codes of Mathias conditions of the model. -/
def mathiasP (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ s ∈ finSeqs ZFSet.omega, CodeOn p s ZFSet.omega)
    (powersetIn N (finSeqs ZFSet.omega))

/-- The set of conditions belongs to the model. -/
theorem mathiasP_mem : mathiasP N ∈ N :=
  sep_mem_of_definable (((PureDelta0.bex 0 (delta0_codeOn 3 0 2)).toDefinablePred.spec
    (finSeqs_mem_of_mem omega_mem)).spec omega_mem
      |>.of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]) (powersetIn_mem (finSeqs_mem_of_mem omega_mem))

/-- The conditions are the codes of pairs of a stem and an infinite set. -/
theorem mem_mathiasP : p ∈ mathiasP N ↔ ∃ s A, Cond N s A ∧ p = code s A := by
  rw [mathiasP, ZFSet.mem_sep, mem_powersetIn (finSeqs_mem_of_mem omega_mem)]
  constructor
  · rintro ⟨⟨hp, -⟩, s, hs, h⟩
    exact ⟨s, (codeOn_iff hp hs).mp h⟩
  · rintro ⟨s, A, h, rfl⟩
    have hp : code s A ∈ N := code_mem (trans (finSeqs_mem_of_mem omega_mem) h.seq) h.mem
    exact ⟨⟨hp, ZFSet.sep_subset⟩, s, h.seq, (codeOn_iff hp h.seq).mpr ⟨A, h, rfl⟩⟩

/-- The Mathias order on codes. -/
def mathiasLe (N : Set ZFSet.{u}) [TransitiveModel N] : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ q p, z = ZFSet.pair q p ∧
    OrderOn q p (finSeqs ZFSet.omega) ZFSet.omega) (ZFSet.prod (mathiasP N) (mathiasP N))

/-- The order belongs to the model. -/
theorem mathiasLe_mem : mathiasLe N ∈ N :=
  sep_mem_of_definable (((PureDelta0.bex_pair 2 (delta0_orderOn 1 0 2 3)).toDefinablePred.spec
    (finSeqs_mem_of_mem omega_mem)).spec omega_mem
        |>.of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]) (prod_mem mathiasP_mem mathiasP_mem)

/-- The order in terms of stems and infinite sets. -/
theorem mem_mathiasLe : ZFSet.pair q p ∈ mathiasLe N ↔ ∃ s A t X, Cond N s A ∧ Cond N t X ∧
    p = code s A ∧ q = code t X ∧ Node s A t ∧ X ⊆ A := by
  rw [mathiasLe, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hq, hp⟩, _, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (orderOn_iff (trans mathiasP_mem hq) (trans mathiasP_mem hp)).mp h
  · rintro ⟨s, A, t, X, hA, hX, rfl, rfl, h⟩
    have hp : code s A ∈ mathiasP N := mem_mathiasP.mpr ⟨s, A, hA, rfl⟩
    have hq : code t X ∈ mathiasP N := mem_mathiasP.mpr ⟨t, X, hX, rfl⟩
    exact ⟨⟨hq, hp⟩, _, _, rfl, (orderOn_iff (trans mathiasP_mem hq)
      (trans mathiasP_mem hp)).mpr ⟨s, A, t, X, hA, hX, rfl, rfl, h⟩⟩

/-- Mathias forcing. -/
def mathiasPoset (N : Set ZFSet.{u}) [TransitiveModel N] : ForcingPoset N where
  P := mathiasP N
  le := mathiasLe N
  one := code ∅ ZFSet.omega
  P_mem := mathiasP_mem
  le_mem := mathiasLe_mem
  one_mem := code_mem (empty_mem _) omega_mem
  one_mem_P := mem_mathiasP.mpr ⟨_, _, cond_top, rfl⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun _ hp ↦ by
    obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hp
    exact mem_mathiasLe.mpr ⟨s, A, s, A, h, h, rfl, rfl, .base, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h k ↦ by
    obtain ⟨s, A, t, X, h1, h2, rfl, rfl, hn, hs⟩ := mem_mathiasLe.mp h
    obtain ⟨s', A', t', X', h1', h2', rfl, he, hn', hs'⟩ := mem_mathiasLe.mp k
    obtain ⟨rfl, rfl⟩ := h1.code_inj h2' he
    exact mem_mathiasLe.mpr ⟨_, _, _, _, h1', h2, rfl, rfl, hn'.trans hn hs',
      fun _ h ↦ hs' (hs h)⟩
  le_one := fun _ hp ↦ by
    obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hp
    exact mem_mathiasLe.mpr ⟨_, _, _, _, cond_top, h, rfl, rfl, h.incr, h.inf.1⟩

namespace Mathias

/-- The code of a condition belongs to the forcing. -/
theorem code_mem_P (h : Cond N s A) : code s A ∈ (mathiasPoset N).P :=
  mem_mathiasP.mpr ⟨s, A, h, rfl⟩

/-- The conditions below a given condition. -/
theorem le_code_iff (h : Cond N s A) : (mathiasPoset N).Le q (code s A) ↔
    ∃ t X, Cond N t X ∧ q = code t X ∧ Node s A t ∧ X ⊆ A := by
  refine mem_mathiasLe.trans ⟨?_, ?_⟩
  · rintro ⟨s', A', t, X, h1, h2, he, rfl, h'⟩
    obtain ⟨rfl, rfl⟩ := h.code_inj h1 he
    exact ⟨t, X, h2, rfl, h'⟩
  · rintro ⟨t, X, h2, rfl, h'⟩
    exact ⟨s, A, t, X, h, h2, rfl, rfl, h'⟩

/-- A node with a smaller infinite set gives a stronger condition. -/
theorem code_le_code (h : Cond N s A) (h' : Cond N t X) (hn : Node s A t) (hs : X ⊆ A) :
    (mathiasPoset N).Le (code t X) (code s A) :=
  (le_code_iff h).mpr ⟨t, X, h', rfl, hn, hs⟩

/-- The order between two codes. -/
theorem code_le_code_iff (h : Cond N s A) (h' : Cond N t X) :
    (mathiasPoset N).Le (code t X) (code s A) ↔ Node s A t ∧ X ⊆ A := by
  refine ⟨fun hl ↦ ?_, fun hl ↦ code_le_code h h' hl.1 hl.2⟩
  obtain ⟨t', X', h2, he, hn⟩ := (le_code_iff h).mp hl
  obtain ⟨rfl, rfl⟩ := h'.code_inj h2 he
  exact hn

end Mathias

end TopologyByExample.Forcing
