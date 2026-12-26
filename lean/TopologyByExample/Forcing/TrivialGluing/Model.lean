/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Calculus
public import TopologyByExample.Forcing.TrivialGluing.Core
import TopologyByExample.Forcing.Internal.Selector

/-!
# Gluing countably many partial functions in a transitive model

The gluing theorem of `TopologyByExample.Forcing.TrivialGluing.Core`, for a set of partial functions
in a transitive model `N` of ZFC and a sequence of partial functions in `N`. All hypotheses concern
the sets of natural numbers in `N` only, and the relation obtained is in `N`. The model need not be
countable, and no generic set is used.

* `exists_sequence_real`, `exists_greedy_real`: sequences in `N` of sets of natural numbers with a
  given definable property, and of natural numbers chosen step by step.
* `exists_glued_real`: gluing in `N`, for the matching relation.
* `exists_induced_real`: gluing in `N`, for a map `Φ` which is an automorphism modulo finite sets on
  the sets in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller

variable {N : Set ZFSet.{u}} [TransitiveModel N] {α : Type} [Coded α]

/-! ### Definability -/

/-- Finiteness of definable sets is definable. -/
theorem finite_def {S : (ℕ → ZFSet.{u}) → Set α} (hS : STerm N S) :
    DefinablePred N (fun ρ ↦ (S ρ).Finite) := by
  have h1 : DefinablePred N (fun ρ ↦ ∃ m : ℕ, ∀ a : α, a ∈ S ρ → Coded.enc a < m) :=
    ex_coded (all_coded (.imp (Term.mem (.ofDef (.var 0)) hS.shift.shift)
      (Term.lt (Term.enc (.ofDef (.var 0))) (.ofDef (.var 1)))))
  refine h1.of_iff fun ρ _ ↦ ⟨fun ⟨m, hm⟩ ↦ ?_, fun h ↦ ?_⟩
  · refine ((finite_Iio m).image (Coded.dec : ℕ → α)).subset fun a ha ↦ ?_
    exact ⟨Coded.enc a, hm a ha, Coded.dec_enc a⟩
  · obtain ⟨b, hb⟩ := (h.image (Coded.enc : α → ℕ)).bddAbove
    exact ⟨b + 1, fun a ha ↦ Nat.lt_succ_of_le (hb ⟨a, ha, rfl⟩)⟩

/-- The least element of a definable set of natural numbers is definable. -/
theorem sInf_def {S : (ℕ → ZFSet.{u}) → Set ℕ} (hS : STerm N S) :
    Term N (fun ρ ↦ sInf (S ρ)) := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
      (de ℕ (ρ 0) ∈ S (fun n ↦ ρ (n + 1)) ∧ ∀ b : ℕ, b ∈ S (fun n ↦ ρ (n + 1)) → de ℕ (ρ 0) ≤ b) ∨
        (de ℕ (ρ 0) = 0 ∧ ∀ b : ℕ, b ∉ S (fun n ↦ ρ (n + 1)))) :=
    .or (.and (Term.mem (v 0) hS.shift)
        (all_coded (.imp (Term.mem (v 0) hS.shift.shift) (Term.le (v 1) (v 0)))))
      (.and (Term.eq (v 0) (.const 0)) (all_coded (.not (Term.mem (v 0) hS.shift.shift))))
  refine h1.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro (⟨h2, h3⟩ | ⟨h2, h3⟩)
    · exact le_antisymm (h3 _ (Nat.sInf_mem ⟨_, h2⟩)) (Nat.sInf_le h2)
    · change _ = sInf (S fun n ↦ ρ (n + 1))
      rw [h2, eq_empty_of_forall_notMem h3, Nat.sInf_empty]
  · intro (h2 : _ = sInf (S fun n ↦ ρ (n + 1)))
    rw [h2]
    rcases (S fun n ↦ ρ (n + 1)).eq_empty_or_nonempty with h3 | h3
    · exact .inr ⟨by rw [h3, Nat.sInf_empty], fun b hb ↦ by simp [h3] at hb⟩
    · exact .inl ⟨Nat.sInf_mem h3, fun b hb ↦ Nat.sInf_le hb⟩

/-- Membership in the terms of a sequence of sets in the model is definable. -/
theorem mem_seq_def {T : ℕ → Set α} (hT : Real N {q : ℕ × α | q.2 ∈ T q.1})
    {n : (ℕ → ZFSet.{u}) → ℕ} {a : (ℕ → ZFSet.{u}) → α} (ha : Term N a) (hn : Term N n) :
    DefinablePred N (fun ρ ↦ a ρ ∈ T (n ρ)) :=
  (Term.mem (.prodMk hn ha) (.const hT)).of_iff fun _ _ ↦ Iff.rfl

/-- The terms of a sequence in the model are definable. -/
theorem seq_def {x : ℕ → α} (hx : Real N {q : ℕ × α | q.2 = x q.1})
    {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term N n) : Term N (fun ρ ↦ x (n ρ)) :=
  (Term.mem (.prodMk hn.shift (.ofDef (.var 0))) (.const hx)).of_iff fun _ _ ↦ Iff.rfl

/-- The terms of a sequence of sets in the model are in the model. -/
theorem real_term {T : ℕ → Set α} (hT : Real N {q : ℕ × α | q.2 ∈ T q.1}) (n : ℕ) :
    Real N (T n) :=
  STerm.real (.setOf (P := fun a _ ↦ a ∈ T n) (mem_seq_def hT (.ofDef (.var 0)) (.const n)))

/-! ### Sequences in the model -/

/-- If for each `n` some set in the model has the definable property `P n`, then there is a sequence
of such sets in the model. -/
theorem exists_sequence_real {P : ℕ → Set α → Prop}
    (hP : DefinablePred N (fun ρ ↦ P (de ℕ (ρ 0)) (rd α (ρ 1)))) (h : ∀ n, ∃ T, Real N T ∧ P n T) :
    ∃ T : ℕ → Set α, Real N {q : ℕ × α | q.2 ∈ T q.1} ∧ ∀ n, P n (T n) := by
  have hP' : Definable2 N (fun y z ↦ P (de ℕ y) (rd α z)) := hP.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (M := N) omega_mem
    (powersetIn_mem omega_mem) hP' fun y _ ↦ by
      obtain ⟨T, hT, h⟩ := h (de ℕ y)
      exact ⟨st T, (mem_powersetIn omega_mem).mpr ⟨hT, st_subset T⟩, by rwa [rd_st]⟩
  have hn (n : ℕ) : de ℕ (zfNat.{u} n) = n := nt_zfNat n
  refine ⟨fun n ↦ rd α (apply F (zfNat n)), ?_, fun n ↦ by
    simpa only [hn] using hFs _ (zfNat_mem_omega n)⟩
  have hFp {y : ZFSet.{u}} (hy : y ∈ ZFSet.omega) : ZFSet.pair y (apply F y) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hy)
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × α) (ρ k)) := .ofDef (.var k)
  have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ y ∈ (ZFSet.omega : ZFSet.{u}),
      ∃ z ∈ powersetIn N ZFSet.omega, ZFSet.pair y z ∈ F ∧ de ℕ y = (de (ℕ × α) (ρ 0)).1 ∧
        (de (ℕ × α) (ρ 0)).2 ∈ rd α z) := by
    have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ F) :=
      ((Delta0Pred.pair_mem_const trans nonempty hF 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl
    exact .bex_const trans omega_mem (.bex_const trans (powersetIn_mem omega_mem)
      (.and h2 (.and (Term.eq (.ofDef (.var 1)) (w 2).fst)
        (Term.mem (w 2).snd (.ofDef (.var 0))))))
  refine STerm.real (.setOf (h1.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ?_⟩))
  · rintro ⟨y, hy, z, -, h3, h4, h5⟩
    obtain rfl : z = apply F y := (apply_eq_of_mem (isFunction_of_isFunc hFf) h3).symm
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    rw [hn] at h4
    exact h4 ▸ h5
  · exact ⟨_, zfNat_mem_omega _, _, apply_mem_codomain hFf (zfNat_mem_omega _),
      hFp (zfNat_mem_omega _), hn _, h⟩

/-- Choose the terms of a sequence in the model one after the other, subject to conditions on each
term and on each pair of terms. -/
theorem exists_greedy_real {A : ℕ → α → Prop} {B : ℕ → α → ℕ → α → Prop}
    (hA : Real N {q : ℕ × α | A q.1 q.2})
    (hB : Real N {q : (ℕ × α) × ℕ × α | B q.1.1 q.1.2 q.2.1 q.2.2})
    (h : ∀ (s : ℕ) (y : ℕ → α), ∃ x, A s x ∧ ∀ t < s, B s x t (y t)) :
    ∃ x : ℕ → α, Real N {q : ℕ × α | q.2 = x q.1} ∧
      ∀ s, A s (x s) ∧ ∀ t < s, B s (x s) t (x t) := by
  -- the admissible values at `s`, when the finite set `f` codes the earlier ones
  let G (s : ℕ) (f : Finset ℕ) : Set ℕ := {m | A s (Coded.dec m) ∧
    ∀ q : ℕ × α, q.1 < s → Coded.enc q ∈ f → B s (Coded.dec m) q.1 q.2}
  have hG {s : (ℕ → ZFSet.{u}) → ℕ} {f : (ℕ → ZFSet.{u}) → Finset ℕ} (hs : Term N s)
      (hf : Term N f) : STerm N (fun ρ ↦ G (s ρ) (f ρ)) := by
    have hm : Term N (fun ρ : ℕ → ZFSet.{u} ↦ (Coded.dec (de ℕ (ρ 0)) : α)) :=
      Term.dec (.ofDef (.var 0))
    have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × α) (ρ 0)) := .ofDef (.var 0)
    exact .setOf (.and ((Term.mem (.prodMk hs.shift hm) (.const hA)).of_iff fun _ _ ↦ Iff.rfl)
      (all_coded (.imp (Term.lt hq.fst hs.shift.shift) (.imp (Term.finMem hq.enc hf.shift.shift)
        ((Term.mem (.prodMk (.prodMk hs.shift.shift hm.shift) hq) (.const hB)).of_iff
          fun _ _ ↦ Iff.rfl)))))
  let v (s : ℕ) (f : Finset ℕ) : α := Coded.dec (sInf (G s f))
  let F (s : ℕ) : Finset ℕ := Nat.rec (motive := fun _ ↦ Finset ℕ) ∅
    (fun k f ↦ insert (Coded.enc (k, v k f)) f) s
  have hF : Term N (fun ρ : ℕ → ZFSet.{u} ↦ F (de (ℕ × α) (ρ 0)).1) := by
    have h1 : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
    have h2 : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Finset ℕ) (ρ 1)) := .ofDef (.var 1)
    exact Term.natRec (s := fun k f _ ↦ insert (Coded.enc (k, v k f)) f) (.const ∅)
      (.finInsert (.enc (.prodMk h1 (.dec (sInf_def (hG h1 h2))))) h2)
      (Term.fst (.ofDef (.var 0)))
  let x (s : ℕ) : α := v s (F s)
  have hmem (s : ℕ) : ∀ t < s, Coded.enc (t, x t) ∈ F s := by
    induction s with
    | zero => exact fun t ht ↦ (Nat.not_lt_zero t ht).elim
    | succ s ih =>
      intro t ht
      change _ ∈ insert (Coded.enc (s, x s)) (F s)
      rcases (Nat.lt_succ_iff_lt_or_eq.mp ht) with h1 | rfl
      exacts [Finset.mem_insert_of_mem (ih t h1), Finset.mem_insert_self _ _]
  have hmem' (s : ℕ) : ∀ q : ℕ × α, Coded.enc q ∈ F s → q.2 = x q.1 := by
    induction s with
    | zero => exact fun q hq ↦ (Finset.notMem_empty _ hq).elim
    | succ s ih =>
      intro q hq
      change _ ∈ insert (Coded.enc (s, x s)) (F s) at hq
      rcases Finset.mem_insert.mp hq with h1 | h1
      · have h2 := congrArg (Coded.dec : ℕ → ℕ × α) h1
        rw [Coded.dec_enc, Coded.dec_enc] at h2
        rw [h2]
      · exact ih q h1
  refine ⟨x, ?_, fun s ↦ ?_⟩
  · have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × α) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (Term.eq hq.snd (.dec (sInf_def (hG hq.fst hF)))))
  · obtain ⟨a, h1, h2⟩ := h s x
    have h3 : (G s (F s)).Nonempty := by
      refine ⟨Coded.enc a, ?_, fun q hq hqF ↦ ?_⟩
      · rwa [Coded.dec_enc]
      · rw [Coded.dec_enc, hmem' s q hqF]
        exact h2 _ hq
    obtain ⟨h4, h5⟩ := Nat.sInf_mem h3
    exact ⟨h4, fun t ht ↦ h5 (t, x t) ht (hmem s t ht)⟩

/-! ### Gluing -/

/-- The relations coded by the members of a set. -/
@[expose] def reads (W : ZFSet.{u}) : Set (Set (ℕ × ℕ)) := rd (ℕ × ℕ) '' {X | X ∈ W}

theorem mem_reads {W X : ZFSet.{u}} (hX : X ∈ W) : rd (ℕ × ℕ) X ∈ reads W := ⟨X, hX, rfl⟩

/-- The matching relation of a set in the model is definable. -/
theorem matches_def {W : ZFSet.{u}} (hW : W ∈ N) {C E : (ℕ → ZFSet.{u}) → Set ℕ} (hC : STerm N C)
    (hE : STerm N E) : DefinablePred N (fun ρ ↦ Matches (reads W) (C ρ) (E ρ)) := by
  have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have h0 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ {p : ℕ × ℕ | p ∈ rd (ℕ × ℕ) (ρ 0) ∧
      ¬(p.1 ∈ C (fun n ↦ ρ (n + 1)) ↔ p.2 ∈ E (fun n ↦ ρ (n + 1)))}.Finite) :=
    finite_def (.setOf (.and (Term.mem hq (.ofDef (.var 1)))
      (.not (.iff (Term.mem hq.fst hC.shift.shift) (Term.mem hq.snd hE.shift.shift)))))
  have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∀ X ∈ W,
      {p : ℕ × ℕ | p ∈ rd (ℕ × ℕ) X ∧ ¬(p.1 ∈ C ρ ↔ p.2 ∈ E ρ)}.Finite) :=
    .ball_const trans hW h0
  exact h1.of_iff fun ρ _ ↦ ⟨by rintro h _ ⟨X, hX, rfl⟩; exact h X hX,
    fun h X hX ↦ h _ (mem_reads hX)⟩

variable {W : ZFSet.{u}} {h : ℕ → Set (ℕ × ℕ)}

theorem upTo_def (hN : Real N {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1}) {n : (ℕ → ZFSet.{u}) → ℕ}
    {a : (ℕ → ZFSet.{u}) → ℕ × ℕ} (ha : Term N a) (hn : Term N n) :
    DefinablePred N (fun ρ ↦ a ρ ∈ upTo h (n ρ)) :=
  ex_coded (P := fun k ρ ↦ k ≤ n ρ ∧ a ρ ∈ h k) (.and (Term.le (.ofDef (.var 0)) hn.shift)
    (mem_seq_def hN ha.shift (.ofDef (.var 0))))

/-- Finitely many of the functions suffice for the members of `W`. -/
private theorem exists_bound (hWN : W ∈ N) (hW : ∀ X ∈ reads W, PartialInj X)
    (hN : Real N {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1}) (hh : ∀ k, PartialInj (h k))
    (hcov : ∀ X ∈ reads W, ∃ k, (X \ h k).Finite)
    (hs : ∀ E, Real N E → ∃ C, Real N C ∧ Matches (reads W) C E)
    (hl : ∀ c : Set ℕ, Real N c → c.Infinite → ∃ X ∈ reads W, {q ∈ X | q.1 ∈ c}.Infinite) :
    ∃ n, ∀ X ∈ reads W, (X \ upTo h n).Finite := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
  by_contra! hno
  have hd : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∀ q : ℕ × ℕ, q ∈ rd (ℕ × ℕ) (ρ 2) →
      q ∈ rd (ℕ × ℕ) (ρ 0) ∧ q ∉ upTo h (de ℕ (ρ 1))) :=
    all_coded (.imp (Term.mem (w 0) (.ofDef (.var 3))) (.and (Term.mem (w 0) (.ofDef (.var 1)))
      (.not (upTo_def hN (w 0) (v 2)))))
  -- a sequence of infinite parts of members of `W` which avoid the first functions
  obtain ⟨Y, hYN, hY⟩ := exists_sequence_real (N := N) (α := ℕ × ℕ)
    (P := fun n Y ↦ ¬ Y.Finite ∧ ∃ X ∈ W, ∀ q, q ∈ Y → q ∈ rd (ℕ × ℕ) X ∧ q ∉ upTo h n)
    (.and (.not (finite_def (.ofDef (.var 1)))) (.bex_const trans hWN hd)) fun n ↦ by
      obtain ⟨_, ⟨X, hX, rfl⟩, h1⟩ := hno n
      exact ⟨_, STerm.real (.setOf (.and (Term.mem (w 0) (.const (real_rd (trans hWN hX))))
        (.not (upTo_def hN (w 0) (.const n))))), h1, X, hX, fun q hq ↦ hq⟩
  -- the pairs selected
  have hun {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : Term N (fun ρ ↦ (t ρ).unpair.1) :=
    Term.fst (Term.dec (α := ℕ × ℕ) ht)
  obtain ⟨p, hpN, hp⟩ := exists_greedy_real (N := N) (A := fun s q ↦ q ∈ Y s.unpair.1)
    (B := fun s q t q' ↦ Apart h s.unpair.1 q t.unpair.1 q')
    (by
      have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
      exact STerm.real (.setOf (mem_seq_def hYN hq.snd (hun hq.fst))))
    (by
      have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ((ℕ × ℕ × ℕ) × ℕ × ℕ × ℕ) (ρ 0)) :=
        .ofDef (.var 0)
      exact STerm.real (.setOf (.and (.not (Term.eq hq.fst.snd hq.snd.snd)) (all_coded
        (.imp (Term.le (v 0) (hun hq.fst.fst).shift) (.imp (Term.le (v 0) (hun hq.snd.fst).shift)
          (.and (.not (mem_seq_def hN (Term.prodMk hq.fst.snd.fst hq.snd.snd.snd).shift (v 0)))
            (.not (mem_seq_def hN (Term.prodMk hq.snd.snd.fst hq.fst.snd.snd).shift (v 0))))))))))
    fun s y ↦ by
      obtain ⟨hi, X, hX, h1⟩ := hY s.unpair.1
      exact exists_apart hh ((hW _ (mem_reads hX)).mono fun q hq ↦ (h1 q hq).1) hi _ s y
        fun t ↦ t.unpair.1
  have hsel : Selected (reads W) h p := by
    refine ⟨fun n ↦ ?_, fun s ↦ (hp s).2⟩
    obtain ⟨-, X, hX, h1⟩ := hY n
    refine ⟨_, mem_reads hX, fun s hs ↦ ?_⟩
    have h2 := h1 _ (hs ▸ (hp s).1)
    exact ⟨h2.1, fun k hk h3 ↦ h2.2 ⟨k, hk, h3⟩⟩
  have hright {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) :
      STerm N (fun ρ ↦ rightTail p (t ρ)) :=
    .setOf (ex_coded (.and (Term.le ht.shift.shift (hun (v 0)))
      (Term.eq (seq_def hpN (v 0)).snd (v 1))))
  have hleft {t a : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) (ha : Term N a) :
      DefinablePred N (fun ρ ↦ a ρ ∈ leftTail p (t ρ)) :=
    ex_coded (.and (Term.le ht.shift (hun (v 0))) (Term.eq (seq_def hpN (v 0)).fst ha.shift))
  -- sets matching the right tails
  obtain ⟨C, hCN, hC⟩ := exists_sequence_real (N := N) (α := ℕ)
    (P := fun k C ↦ Matches (reads W) C (rightTail p k))
    (matches_def hWN (.ofDef (.var 1)) (hright (v 0))) fun k ↦
      hs _ (STerm.real (hright (.const k)))
  -- a pseudo-intersection
  obtain ⟨c, hcN, hc⟩ := exists_greedy_real (N := N) (α := ℕ)
    (A := fun m l ↦ m ≤ l ∧ ∀ i, i ≤ m → l ∈ leftTail p i ∧ l ∈ C i) (B := fun _ _ _ _ ↦ True)
    (STerm.real (.setOf (.and (Term.le (w 0).fst (w 0).snd) (all_coded
      (.imp (Term.le (v 0) (w 1).fst) (.and (hleft (v 0) (w 1).snd)
        (mem_seq_def hCN (w 1).snd (v 0))))))))
    (STerm.real (.setOf (.prop' True))) fun m _ ↦ by
      obtain ⟨l, h1, h2⟩ := (hsel.infinite hW hC m).exists_gt m
      exact ⟨l, ⟨h2.le, h1⟩, fun _ _ ↦ trivial⟩
  have hci : (range c).Infinite := infinite_of_not_bddAbove fun ⟨b, hb⟩ ↦
    absurd ((hc (b + 1)).1.1.trans (hb ⟨b + 1, rfl⟩)) (by omega)
  obtain ⟨Z, hZ, hZi⟩ := hl (range c)
    (STerm.real (.setOf (ex_coded (Term.eq (seq_def hcN (v 0)) (v 1))))) hci
  obtain ⟨k, hk⟩ := hcov Z hZ
  refine false_of_selected hsel hW hC (fun k ↦ ((finite_Iio k).image c).subset ?_) hZ hZi hk
  rintro _ ⟨⟨m, rfl⟩, h1⟩
  exact ⟨m, not_le.mp fun h2 ↦ h1 ((hc m).1.2 k h2), rfl⟩

/-- **Gluing in a transitive model.** Let `W` be a set in `N` of one-to-one partial functions, each
of them contained modulo a finite set in one of the one-to-one partial functions `h k`, where the
sequence `h` is in `N`. Suppose that each set of natural numbers in `N` is matched by one in `N`,
and that each infinite one in `N` has an infinite intersection with the domain of a member of `W`,
and with the range of one. Then one relation in `N` with finite rows contains the members of `W`
modulo finite sets, and gives the image of every set in `N`. -/
theorem exists_glued_real (hWN : W ∈ N) (hW : ∀ X ∈ reads W, PartialInj X)
    (hN : Real N {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1}) (hh : ∀ k, PartialInj (h k))
    (hcov : ∀ X ∈ reads W, ∃ k, (X \ h k).Finite)
    (hs : ∀ E, Real N E → ∃ C, Real N C ∧ Matches (reads W) C E)
    (hl : ∀ c : Set ℕ, Real N c → c.Infinite → ∃ X ∈ reads W, {q ∈ X | q.1 ∈ c}.Infinite)
    (hr : ∀ c : Set ℕ, Real N c → c.Infinite → ∃ X ∈ reads W, {q ∈ X | q.2 ∈ c}.Infinite) :
    ∃ H : Set (ℕ × ℕ), Real N H ∧ (∀ l, {j | (l, j) ∈ H}.Finite) ∧
      (∀ X ∈ reads W, (X \ H).Finite) ∧
      ∀ c E, Real N c → Real N E → Matches (reads W) c E → image H c =* E := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
  obtain ⟨n, hn⟩ := exists_bound hWN hW hN hh hcov hs hl
  obtain ⟨ψ, hψN, hψ⟩ := exists_greedy_real (N := N) (A := fun _ x ↦ x ≤ (n + 1) * (n + 1))
    (B := fun i x j y ↦ Conflict h n i j → x ≠ y)
    (STerm.real (.setOf (Term.le (w 0).snd (.const _))))
    (by
      have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ((ℕ × ℕ) × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
      exact STerm.real (.setOf (.imp (ex_coded (.and
        (upTo_def hN (.prodMk (v 0) hq.fst.fst.shift) (.const n))
        (upTo_def hN (.prodMk (v 0) hq.snd.fst.shift) (.const n))))
        (.not (Term.eq hq.fst.snd hq.snd.snd)))))
    fun i y ↦ let ⟨x, h1, h2⟩ := exists_colour hh n i y; ⟨x, h1, fun j _ ↦ h2 j⟩
  have hc (i j : ℕ) (hij : i ≠ j) (h1 : Conflict h n i j) : ψ i ≠ ψ j := by
    rcases hij.lt_or_gt with h2 | h2
    · exact ((hψ j).2 i h2 (let ⟨l, h3, h4⟩ := h1; ⟨l, h4, h3⟩)).symm
    · exact (hψ i).2 j h2 h1
  obtain ⟨C, hCN, hC⟩ := exists_sequence_real (N := N) (α := ℕ)
    (P := fun b C ↦ Matches (reads W) C {j | ψ j = b})
    (matches_def hWN (.ofDef (.var 1)) (.setOf (Term.eq (seq_def hψN (v 0)) (v 1)))) fun b ↦
      hs _ (STerm.real (.setOf (Term.eq (seq_def hψN (v 0)) (.const b))))
  have hH : Real N (thin h n ψ C) :=
    STerm.real (.setOf (.and (upTo_def hN (w 0) (.const n))
      (mem_seq_def hCN (w 0).fst (seq_def hψN (w 0).snd))))
  have h1 (X) (hX : X ∈ reads W) :=
    finite_diff_thin (fun j ↦ (hψ j).1) (fun b _ ↦ hC b) hX (hn X hX)
  refine ⟨thin h n ψ C, hH, finite_row_thin hh, h1, fun c E hcN hEN hcE ↦
    image_almostEq (finite_row_thin hh) h1 (fun X hX ↦ finite_thin_diff hh (fun j ↦ (hψ j).1) hc
      (fun b _ ↦ hC b) hX (hn X hX)) hW hcE (hl _ ?_) (hr _ ?_)⟩
  · exact STerm.real (.setOf (.and (Term.mem (v 0) (.const hcN)) (ex_coded
      (.and (Term.mem (.prodMk (v 1) (v 0)) (.const hH)) (.not (Term.mem (v 0) (.const hEN)))))))
  · exact STerm.real (.setOf (.and (Term.mem (v 0) (.const hEN)) (.not (ex_coded
      (.and (Term.mem (v 0) (.const hcN)) (Term.mem (.prodMk (v 0) (v 1)) (.const hH)))))))

/-- **Automorphisms induced on a dense family of sets in a transitive model.** Let `Φ` be an
automorphism, modulo finite sets, of the sets of natural numbers in `N`. Let `W` be a set in `N` of
one-to-one partial functions which induce `Φ` on those subsets of their domains which are in `N`,
and let every infinite set in `N` meet the domain of some member of `W` in an infinite set. If each
member of `W` is contained, modulo a finite set, in one of the one-to-one partial functions `h k`,
where the sequence `h` is in `N`, then a relation in `N` with finite rows induces `Φ` on all sets in
`N`. -/
theorem exists_induced_real {Φ : Set ℕ → Set ℕ} (hm : ∀ A, Real N A → Real N (Φ A))
    (hi : ∀ A, Real N A → ∀ B, Real N B → Φ (A ∩ B) =* Φ A ∩ Φ B)
    (hf : ∀ A, Real N A → A.Finite → (Φ A).Finite)
    (hs : ∀ E, Real N E → ∃ C, Real N C ∧ Φ C =* E)
    (hWN : W ∈ N) (hW : ∀ X ∈ reads W, PartialInj X)
    (hind : ∀ X ∈ reads W, ∀ c, Real N c → (∀ l ∈ c, ∃ j, (l, j) ∈ X) → image X c =* Φ c)
    (hN : Real N {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1}) (hh : ∀ k, PartialInj (h k))
    (hcov : ∀ X ∈ reads W, ∃ k, (X \ h k).Finite)
    (hl : ∀ c : Set ℕ, Real N c → c.Infinite → ∃ X ∈ reads W, {q ∈ X | q.1 ∈ c}.Infinite) :
    ∃ H : Set (ℕ × ℕ), Real N H ∧ (∀ l, {j | (l, j) ∈ H}.Finite) ∧
      ∀ c, Real N c → image H c =* Φ c := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have h0 : Real N (∅ : Set ℕ) :=
    STerm.real ((DefinablePred.prop' False).of_iff fun _ _ ↦ Iff.rfl)
  have hM {C E : Set ℕ} (hC : Real N C) (hCE : Φ C =* E) : Matches (reads W) C E := by
    refine matches_of_induced (S := {A | Real N A}) hi (hf ∅ h0 finite_empty) hW hind ?_ hC hCE
    rintro _ ⟨X, hX, rfl⟩ c (hc : Real N c)
    have hd : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ j, (de ℕ (ρ 0), j) ∈ rd (ℕ × ℕ) X) :=
      ex_coded (Term.mem (.prodMk (v 1) (v 0)) (.const (real_rd (trans hWN hX))))
    exact ⟨STerm.real (.setOf (.and (Term.mem (v 0) (.const hc)) hd)),
      STerm.real (.setOf (.and (.not (Term.mem (v 0) (.const hc))) hd))⟩
  obtain ⟨H, hHN, hHf, -, hH⟩ := exists_glued_real hWN hW hN hh hcov
    (fun E hE ↦ let ⟨C, hC, h1⟩ := hs E hE; ⟨C, hC, hM hC h1⟩) hl fun E hE hEi ↦ by
      obtain ⟨C, hC, h1⟩ := hs E hE
      obtain ⟨X, hX, h2⟩ := hl C hC fun h3 ↦ hEi (h1.symm.finite_of_finite (hf C hC h3))
      exact ⟨X, hX, (hM hC h1).infinite hX h2⟩
  exact ⟨H, hHN, hHf, fun c hc ↦ hH c _ hc (hm c hc) (hM hc (AlmostEq.refl _))⟩

end TopologyByExample.TrivialGluing
