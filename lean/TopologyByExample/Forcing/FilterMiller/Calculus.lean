/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.FilterMiller.Reals
public import TopologyByExample.Forcing.FilterMiller.Skeleton

/-!
# Definability of arithmetic and of operations on finite sets

Arithmetic, pairing and the operations on finite sets of natural numbers are definable over
every transitive model. The tactic `rdef` finds the definability of a predicate from its shape.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

variable {N : Set ZFSet.{u}}

/-- Definability is not affected by a new first variable. -/
theorem _root_.TopologyByExample.Forcing.DefinablePred.shift
    {P : (ℕ → ZFSet.{u}) → Prop} (h : DefinablePred N P) :
    DefinablePred N (fun ρ ↦ P (fun n ↦ ρ (n + 1))) := h.reindex (· + 1)

/-- Use a definability result after adding new variables. -/
macro "shifted " h:term : tactic => `(tactic| with_reducible first
  | exact $h
  | exact ($h).shift
  | exact ($h).shift.shift
  | exact ($h).shift.shift.shift
  | exact ($h).shift.shift.shift.shift
  | exact ($h).shift.shift.shift.shift.shift
  | exact ($h).shift.shift.shift.shift.shift.shift
  | exact ($h).shift.shift.shift.shift.shift.shift.shift
  | exact ($h).shift.shift.shift.shift.shift.shift.shift.shift)

variable {α β γ : Type} [Coded α] [Coded β] [Coded γ] [TransitiveModel N]

/-- Pairs are numbered by the pairing function. -/
instance : Coded (α × β) where
  enc p := Nat.pair (Coded.enc p.1) (Coded.enc p.2)
  dec n := (Coded.dec n.unpair.1, Coded.dec n.unpair.2)
  dec_enc p := by simp
  enc_dec n := by simp

section Rules

variable {t s : (ℕ → ZFSet.{u}) → α} {a b : (ℕ → ZFSet.{u}) → ℕ} {f g : (ℕ → ZFSet.{u}) → Finset ℕ}
  {S T : (ℕ → ZFSet.{u}) → Set α}

omit [TransitiveModel N] in
/-- The number of a definable element is definable. -/
theorem Term.enc (h : Term N t) : Term N (fun ρ ↦ Coded.enc (t ρ)) := by
  have h1 : DefinablePred N (fun ρ ↦ de α (ρ 0) = t (fun n ↦ ρ (n + 1))) := h
  refine h1.of_iff fun ρ _ ↦ ⟨fun h ↦ ?_, fun (h : de ℕ (ρ 0) = Coded.enc (t _)) ↦ ?_⟩
  · change _ = Coded.enc (t _)
    rw [← h]
    simp [de]
    rfl
  · have : Coded.dec (Coded.enc (t fun n ↦ ρ (n + 1))) = t fun n ↦ ρ (n + 1) := Coded.dec_enc _
    rw [← this, ← h]; rfl

omit [TransitiveModel N] in
/-- The element with a definable number is definable. -/
theorem Term.dec (h : Term N a) : Term N (fun ρ ↦ (Coded.dec (a ρ) : α)) := by
  have h1 : DefinablePred N (fun ρ ↦ de ℕ (ρ 0) = a (fun n ↦ ρ (n + 1))) := h
  refine h1.of_iff fun ρ _ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · change _ = Coded.dec (a _)
    rw [← h]
    rfl
  · have h := congrArg Coded.enc h
    simp only [de, Coded.enc_dec] at h
    exact h

/-- Successors are definable. -/
theorem Term.succ (h : Term N a) : Term N (fun ρ ↦ a ρ + 1) := by
  have h' : DefinablePred N (fun ρ ↦ de ℕ (ρ 0) = a (fun n ↦ ρ (n + 2))) := h.shift
  have he : DefinablePred N (fun ρ ↦ de ℕ (insert (ρ 0) (ρ 0) : ZFSet.{u}) = de ℕ (ρ 1)) :=
    (Term.ofDef (.succ (.var 0))).eq (.ofDef (.var 1))
  have h1 : DefinablePred N (fun ρ ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}),
      de ℕ x = a (fun n ↦ ρ (n + 1)) ∧ de ℕ (insert x x) = de ℕ (ρ 0)) := by zfdef [h', he]
  refine h1.of_iff fun ρ _ ↦ ?_
  have hs (n : ℕ) : de ℕ (insert (zfNat.{u} n) (zfNat n) : ZFSet.{u}) = n + 1 := nt_zfNat (n + 1)
  constructor
  · rintro ⟨x, hx, h1, h2⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    rw [hs] at h2
    change _ = a _ + 1
    rw [← h2, ← h1]
    simp [de, Coded.dec]
  · intro h
    exact ⟨zfNat (a fun n ↦ ρ (n + 1)), zfNat_mem_omega _, nt_zfNat _, by rw [hs, h]⟩

/-- Sums are definable. -/
theorem Term.add (ha : Term N a) (hb : Term N b) : Term N (fun ρ ↦ a ρ + b ρ) := by
  have h := Term.natRec (s := fun _ v _ ↦ v + 1) ha (Term.succ (.ofDef (.var 1))) hb
  convert h using 2 with ρ
  induction b ρ with
  | zero => rfl
  | succ n ih => simp only [← ih]; rfl

/-- Products are definable. -/
theorem Term.mul (ha : Term N a) (hb : Term N b) : Term N (fun ρ ↦ a ρ * b ρ) := by
  have h := Term.natRec (s := fun _ v ρ ↦ v + a ρ) (.const 0)
    (.add (.ofDef (.var 1)) ha.shift.shift) hb
  convert h using 2 with ρ
  induction b ρ with
  | zero => rfl
  | succ n ih => simp only [← ih]; rfl

/-- Powers are definable. -/
theorem Term.pow (ha : Term N a) (hb : Term N b) : Term N (fun ρ ↦ a ρ ^ b ρ) := by
  have h := Term.natRec (s := fun _ v ρ ↦ v * a ρ) (.const 1)
    (.mul (.ofDef (.var 1)) ha.shift.shift) hb
  convert h using 2 with ρ
  induction b ρ with
  | zero => rfl
  | succ n ih => simp only [← ih]; rfl

/-- The strict order of the natural numbers is definable. -/
theorem Term.lt (ha : Term N a) (hb : Term N b) : DefinablePred N (fun ρ ↦ a ρ < b ρ) :=
  (ex_coded (P := fun d ρ ↦ a ρ + d + 1 = b ρ)
    (Term.eq (.succ (.add ha.shift (.ofDef (.var 0)))) hb.shift)).of_iff fun ρ _ ↦
    ⟨fun ⟨_, h⟩ ↦ by omega, fun h ↦ ⟨b ρ - a ρ - 1, by omega⟩⟩

/-- The order of the natural numbers is definable. -/
theorem Term.le (ha : Term N a) (hb : Term N b) : DefinablePred N (fun ρ ↦ a ρ ≤ b ρ) :=
  (hb.lt ha).not.of_iff fun _ _ ↦ not_lt

omit [TransitiveModel N] in
/-- Definitions by cases are definable. -/
theorem Term.ite {p : (ℕ → ZFSet.{u}) → Prop} [∀ ρ, Decidable (p ρ)] (hp : DefinablePred N p)
    (ht : Term N t) (hs : Term N s) : Term N (fun ρ ↦ if p ρ then t ρ else s ρ) := by
  have h : DefinablePred N (fun ρ ↦ (p (fun n ↦ ρ (n + 1)) ∧ de α (ρ 0) = t (fun n ↦ ρ (n + 1))) ∨
      (¬ p (fun n ↦ ρ (n + 1)) ∧ de α (ρ 0) = s (fun n ↦ ρ (n + 1)))) :=
    (hp.shift.and ht).or (hp.shift.not.and hs)
  exact h.of_iff fun ρ _ ↦ by dsimp only; split_ifs with h <;> simp [h]

/-- The pairing function is definable. -/
theorem Term.natPair (ha : Term N a) (hb : Term N b) : Term N (fun ρ ↦ Nat.pair (a ρ) (b ρ)) :=
  .ite (ha.lt hb) (.add (.mul hb hb) ha) (.add (.add (.mul ha ha) ha) hb)

/-- Pairs of definable elements are definable. -/
theorem Term.prodMk {s : (ℕ → ZFSet.{u}) → β} (ht : Term N t) (hs : Term N s) :
    Term N (fun ρ ↦ (t ρ, s ρ)) := by
  convert Term.dec (α := α × β) (Term.natPair ht.enc hs.enc) using 2
  exact (Coded.dec_enc (α := α × β) _).symm

/-- First components are definable. -/
theorem Term.fst {t : (ℕ → ZFSet.{u}) → α × β} (ht : Term N t) : Term N (fun ρ ↦ (t ρ).1) :=
  (ex_coded (P := fun b ρ ↦ t (fun n ↦ ρ (n + 1)) = (de α (ρ 0), b))
    (ht.shift.shift.eq (.prodMk (.ofDef (.var 1)) (.ofDef (.var 0))))).of_iff fun _ _ ↦
    ⟨fun ⟨_, h⟩ ↦ by simp only [h], fun h ↦ ⟨_, Prod.ext h.symm rfl⟩⟩

/-- Second components are definable. -/
theorem Term.snd {t : (ℕ → ZFSet.{u}) → α × β} (ht : Term N t) : Term N (fun ρ ↦ (t ρ).2) :=
  (ex_coded (P := fun b ρ ↦ t (fun n ↦ ρ (n + 1)) = (b, de β (ρ 0)))
    (ht.shift.shift.eq (.prodMk (.ofDef (.var 0)) (.ofDef (.var 1))))).of_iff fun _ _ ↦
    ⟨fun ⟨_, h⟩ ↦ by simp only [h], fun h ↦ ⟨_, Prod.ext rfl h.symm⟩⟩

private theorem testBit_iff {n i : ℕ} :
    n.testBit i = true ↔ ∃ q r, n = (q + q + 1) * 2 ^ i + r ∧ r < 2 ^ i := by
  rw [Nat.testBit_eq_decide_div_mod_eq, decide_eq_true_iff]
  constructor
  · intro h
    refine ⟨n / 2 ^ i / 2, n % 2 ^ i, ?_, Nat.mod_lt _ (Nat.two_pow_pos i)⟩
    rw [show n / 2 ^ i / 2 + n / 2 ^ i / 2 + 1 = n / 2 ^ i by omega, Nat.div_add_mod']
  · rintro ⟨q, r, rfl, hr⟩
    rw [mul_comm, Nat.mul_add_div (Nat.two_pow_pos i), Nat.div_eq_of_lt hr]
    omega

/-- Membership in finite sets is definable. -/
theorem Term.finMem (ha : Term N a) (hf : Term N f) : DefinablePred N (fun ρ ↦ a ρ ∈ f ρ) := by
  have h : DefinablePred N (fun ρ ↦ ∃ q r, code (f ρ) = (q + q + 1) * 2 ^ (a ρ) + r ∧
      r < 2 ^ (a ρ)) := by
    refine ex_coded (ex_coded (.and (Term.eq (Term.enc hf).shift.shift ?_)
      (Term.lt (.ofDef (.var 0)) ?_)))
    · exact .add (.mul (.succ (.add (.ofDef (.var 1)) (.ofDef (.var 1))))
        (.pow (.const 2) ha.shift.shift)) (.ofDef (.var 0))
    · exact .pow (.const 2) ha.shift.shift
  refine h.of_iff fun ρ _ ↦ ?_
  rw [← testBit_iff, ← mem_fs, fs_code]

/-- A function with values in the finite sets is definable if membership is definable. -/
theorem Term.finset (h : DefinablePred N (fun ρ ↦ de ℕ (ρ 0) ∈ f (fun n ↦ ρ (n + 1)))) :
    Term N f := by
  have h' : DefinablePred N (fun ρ ↦ de ℕ (ρ 0) ∈ f (fun n ↦ ρ (n + 2))) :=
    h.reindex (fun | 0 => 0 | n + 1 => n + 2)
  exact (all_coded (P := fun i ρ ↦ i ∈ de (Finset ℕ) (ρ 0) ↔ i ∈ f (fun n ↦ ρ (n + 1)))
    ((Term.finMem (.ofDef (.var 0)) (.ofDef (.var 1))).iff h')).of_iff fun _ _ ↦ Finset.ext_iff.symm

/-- Unions of finite sets are definable. -/
theorem Term.union (hf : Term N f) (hg : Term N g) : Term N (fun ρ ↦ f ρ ∪ g ρ) :=
  .finset (((Term.finMem (.ofDef (.var 0)) hf.shift).or
    (Term.finMem (.ofDef (.var 0)) hg.shift)).of_iff fun _ _ ↦ Finset.mem_union.symm)

/-- Differences of finite sets are definable. -/
theorem Term.sdiff (hf : Term N f) (hg : Term N g) : Term N (fun ρ ↦ f ρ \ g ρ) :=
  .finset (((Term.finMem (.ofDef (.var 0)) hf.shift).and
    (Term.finMem (.ofDef (.var 0)) hg.shift).not).of_iff fun _ _ ↦ Finset.mem_sdiff.symm)

/-- Adding an element to a finite set is definable. -/
theorem Term.finInsert (ha : Term N a) (hf : Term N f) : Term N (fun ρ ↦ insert (a ρ) (f ρ)) :=
  .finset (((Term.eq (.ofDef (.var 0)) ha.shift).or
    (Term.finMem (.ofDef (.var 0)) hf.shift)).of_iff fun _ _ ↦ Finset.mem_insert.symm)

omit [TransitiveModel N] in
/-- The finite set with a definable code is definable. -/
theorem Term.fs (ha : Term N a) : Term N (fun ρ ↦ fs (a ρ)) := .dec ha

omit [TransitiveModel N] in
/-- The code of a definable finite set is definable. -/
theorem Term.code (hf : Term N f) : Term N (fun ρ ↦ code (f ρ)) := .enc hf

/-- Inclusion of finite sets is definable. -/
theorem Term.finSubset (hf : Term N f) (hg : Term N g) : DefinablePred N (fun ρ ↦ f ρ ⊆ g ρ) :=
  all_coded (P := fun i ρ ↦ i ∈ f ρ → i ∈ g ρ) ((Term.finMem (.ofDef (.var 0)) hf.shift).imp
    (Term.finMem (.ofDef (.var 0)) hg.shift))

/-- Inclusion of definable sets is definable. -/
theorem STerm.subset (hS : STerm N S) (hT : STerm N T) : DefinablePred N (fun ρ ↦ S ρ ⊆ T ρ) :=
  all_coded (P := fun i ρ ↦ i ∈ S ρ → i ∈ T ρ) ((Term.mem (.ofDef (.var 0)) hS.shift).imp
    (Term.mem (.ofDef (.var 0)) hT.shift))

/-- Unions of definable sets are definable. -/
theorem STerm.union (hS : STerm N S) (hT : STerm N T) : STerm N (fun ρ ↦ S ρ ∪ T ρ) :=
  ((Term.mem (.ofDef (.var 0)) hS.shift).or (Term.mem (.ofDef (.var 0)) hT.shift))

/-- Intersections of definable sets are definable. -/
theorem STerm.inter (hS : STerm N S) (hT : STerm N T) : STerm N (fun ρ ↦ S ρ ∩ T ρ) :=
  ((Term.mem (.ofDef (.var 0)) hS.shift).and (Term.mem (.ofDef (.var 0)) hT.shift))

/-- Complements of definable sets are definable. -/
theorem STerm.compl (hS : STerm N S) : STerm N (fun ρ ↦ (S ρ)ᶜ) :=
  (Term.mem (.ofDef (.var 0)) hS.shift).not

/-- Nonemptiness of finite sets is definable. -/
theorem Term.finNonempty (hf : Term N f) : DefinablePred N (fun ρ ↦ (f ρ).Nonempty) :=
  ex_coded (P := fun i ρ ↦ i ∈ f ρ) (Term.finMem (.ofDef (.var 0)) hf.shift)

/-- End extension is definable. -/
theorem Term.ext (hf : Term N f) (hg : Term N g) : DefinablePred N (fun ρ ↦ Ext (f ρ) (g ρ)) := by
  refine (hf.finSubset hg).and (all_coded (P := fun b ρ ↦ b ∈ g ρ → b ∉ f ρ → ∀ a ∈ f ρ, a < b) ?_)
  refine (Term.finMem (.ofDef (.var 0)) hg.shift).imp
    ((Term.finMem (.ofDef (.var 0)) hf.shift).not.imp ?_)
  exact all_coded (P := fun a ρ ↦ a ∈ f (fun n ↦ ρ (n + 1)) → a < de ℕ (ρ 0))
    ((Term.finMem (.ofDef (.var 0)) hf.shift.shift).imp
      (Term.lt (.ofDef (.var 0)) (.ofDef (.var 1))))

/-- The relation `Below` is definable. -/
theorem Term.below (hf : Term N f) (hg : Term N g) :
    DefinablePred N (fun ρ ↦ Below (f ρ) (g ρ)) := by
  refine all_coded (P := fun a ρ ↦ a ∈ f ρ → ∀ b ∈ g ρ, a < b) ?_
  refine (Term.finMem (.ofDef (.var 0)) hf.shift).imp ?_
  exact all_coded (P := fun b ρ ↦ b ∈ g (fun n ↦ ρ (n + 1)) → de ℕ (ρ 0) < b)
    ((Term.finMem (.ofDef (.var 0)) hg.shift.shift).imp
      (Term.lt (.ofDef (.var 1)) (.ofDef (.var 0))))

end Rules

/-- A definable function of the environment whose values are pairs of sets of finite sets. -/
structure PTerm (N : Set ZFSet.{u}) (p : (ℕ → ZFSet.{u}) → Pre) : Prop where
  Z : STerm N (fun ρ ↦ (p ρ).Z)
  S : STerm N (fun ρ ↦ (p ρ).S)

omit [TransitiveModel N] in
/-- Definability of pairs is not affected by a new first variable. -/
theorem PTerm.shift {p : (ℕ → ZFSet.{u}) → Pre} (h : PTerm N p) :
    PTerm N (fun ρ ↦ p (fun n ↦ ρ (n + 1))) := ⟨h.Z.shift, h.S.shift⟩

omit [TransitiveModel N] in
/-- A pair of definable sets is definable. -/
theorem PTerm.mk' {Z S : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (hZ : STerm N Z) (hS : STerm N S) :
    PTerm N (fun ρ ↦ ⟨Z ρ, S ρ⟩) := ⟨hZ, hS⟩

/-- Derive definability over a transitive model from the shape of a predicate. The optional list
gives definability results for the relations and terms occurring in it. -/
syntax "rdef" ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| rdef) => `(tactic| rdef [])
| `(tactic| rdef [$hs,*]) => do
  let ts := hs.getElems
  let alts ← ts.mapM fun h ↦ `(tactic| first | shifted $h | with_reducible apply $h)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| (
    repeat' ((try beta_reduce); first
      | with_reducible exact Term.ofDef (.var _)
      | with_reducible exact Term.const _
      | with_reducible exact STerm.const (by assumption)
      | with_reducible exact DefinablePred.prop' _
      | ($user:tactic)
      | with_reducible exact STerm.ofDef (.var _)
      | with_reducible refine PTerm.Z ?_
      | with_reducible refine PTerm.S ?_
      | with_reducible refine PTerm.mk' ?_ ?_
      | with_reducible refine Term.succ ?_
      | with_reducible refine Term.add ?_ ?_
      | with_reducible refine Term.mul ?_ ?_
      | with_reducible refine Term.pow ?_ ?_
      | with_reducible refine Term.prodMk ?_ ?_
      | with_reducible refine Term.fst ?_
      | with_reducible refine Term.snd ?_
      | with_reducible refine Term.fs ?_
      | with_reducible refine Term.code ?_
      | with_reducible refine Term.union ?_ ?_
      | with_reducible refine Term.sdiff ?_ ?_
      | with_reducible refine Term.finInsert ?_ ?_
      | with_reducible refine Term.ite ?_ ?_ ?_
      | with_reducible refine Term.ofDef ?_
      | with_reducible refine STerm.union ?_ ?_
      | with_reducible refine STerm.inter ?_ ?_
      | with_reducible refine STerm.compl ?_
      | with_reducible refine STerm.setOf ?_
      | with_reducible refine STerm.ofDef ?_
      | with_reducible refine Term.finMem ?_ ?_
      | with_reducible refine Term.mem ?_ ?_
      | with_reducible refine Term.lt ?_ ?_
      | with_reducible refine Term.le ?_ ?_
      | with_reducible refine Term.ext ?_ ?_
      | with_reducible refine Term.below ?_ ?_
      | with_reducible refine Term.finNonempty ?_
      | with_reducible refine Term.finSubset ?_ ?_
      | with_reducible refine STerm.subset ?_ ?_
      | with_reducible refine Term.eq ?_ ?_
      | with_reducible refine DefinablePred.not ?_
      | with_reducible refine DefinablePred.and ?_ ?_
      | with_reducible refine DefinablePred.or ?_ ?_
      | with_reducible refine DefinablePred.iff ?_ ?_
      | with_reducible refine ex_real ?_
      | with_reducible refine all_real ?_
      | with_reducible refine ex_coded ?_
      | with_reducible refine all_coded ?_
      | with_reducible refine DefinablePred.imp ?_ ?_)))

section Pairs

variable {Z : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} {p q : (ℕ → ZFSet.{u}) → Pre}
  {f : (ℕ → ZFSet.{u}) → Finset ℕ}

/-- Refinement of families is definable. -/
theorem STerm.refine {Z' : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (h : STerm N Z') (h' : STerm N Z) :
    DefinablePred N (fun ρ ↦ Refine (Z' ρ) (Z ρ)) := by
  unfold Refine
  rdef [h, h']

/-- The part of a pair above a node is definable. -/
theorem PTerm.above (hf : Term N f) (hp : PTerm N p) : PTerm N (fun ρ ↦ above (f ρ) (p ρ)) := by
  unfold FilterMiller.above
  rdef [hf, hp]

/-- The order between pairs is definable. -/
theorem PTerm.below (hq : PTerm N q) (hp : PTerm N p) :
    DefinablePred N (fun ρ ↦ Below' (q ρ) (p ρ)) := by
  have h : DefinablePred N (fun ρ ↦ Refine (q ρ).Z (p ρ).Z ∧ (q ρ).S ⊆ (p ρ).S) := by
    rdef [hq, hp, STerm.refine]
  exact h.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.refine, h.sub⟩⟩

end Pairs

end TopologyByExample.Forcing.FilterMiller
