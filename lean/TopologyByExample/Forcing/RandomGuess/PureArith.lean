/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.RandomGuess.Stage
public import TopologyByExample.Forcing.StringMeasure.Weight
import TopologyByExample.Forcing.CreatureTower.Described
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Arithmetical relations given by one bounded formula

A relation between two sets of natural numbers and a natural number which is defined by an
arithmetical formula is given by a bounded formula of set theory whose only parameters are `ω` and
the set of the graphs of all programs. The formula does not depend on a model. So the relation can
be used in the formulas for posets which are evaluated in all stages of an iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionTight Encodable CreatureQSet
open scoped ENNReal

variable {α β : Type} [Primcodable α] [Primcodable β]

/-- The relation between two sets of natural numbers and an element of a countable type is given by
a bounded formula with the parameters `primSet` and `ω`. -/
def PAr (R : Set ℕ → Set ℕ → α → Prop) : Prop :=
  ∃ P : (ℕ → ZFSet.{u}) → Prop, PureDelta0 P ∧ ∀ ρ : ℕ → ZFSet.{u}, ρ 3 = primSet →
    ρ 4 = ZFSet.omega → ∀ (G U : Set ℕ) (n : ℕ), ρ 0 = zfNat n → ρ 1 = natSet G →
      ρ 2 = natSet U → (P ρ ↔ ∃ a, decode n = some a ∧ R G U a)

/-- The value of a primitive recursive function is given by a bounded formula. -/
theorem exists_delta0_graph {f : ℕ → ℕ} (hf : Nat.Primrec f) (i j p w : ℕ) :
    ∃ P : (ℕ → ZFSet.{u}) → Prop, PureDelta0 P ∧ ∀ ρ : ℕ → ZFSet.{u}, ρ p = primSet →
      ρ w = ZFSet.omega → ∀ n m : ℕ, ρ i = zfNat n → ρ j = zfNat m → (P ρ ↔ m = f n) := by
  obtain ⟨c, hc⟩ := exists_program.{u} hf
  refine ⟨_, PureDelta0.bex w ((PureDelta0.isNat c 0).and
    (pair_pair_mem 0 (i + 1) (j + 1) (p + 1))), ?_⟩
  intro ρ hp hw n m hi hj
  rw [← hc n m, ← hp, ← hi, ← hj, hw]
  constructor
  · rintro ⟨k, -, hk, h⟩
    have hk' : k = zfNat c := hk
    exact hk' ▸ h
  · exact fun h ↦ ⟨_, zfNat_mem_omega c, rfl, h⟩

namespace PAr

variable {R Q : Set ℕ → Set ℕ → α → Prop}

/-- Equivalent properties. -/
theorem of_iff (h : PAr.{u} R) (e : ∀ G U a, R G U a ↔ Q G U a) : PAr.{u} Q := by
  have : R = Q := funext fun G ↦ funext fun U ↦ funext fun a ↦ propext (e G U a)
  exact this ▸ h

/-- Decidable properties with a primitive recursive decision function. -/
theorem prim {R : α → Prop} (h : PrimrecPred R) : PAr.{u} (fun _ _ ↦ R) := by
  obtain ⟨_, h⟩ := h
  have hF : Primrec fun n : ℕ ↦ ((decode n : Option α).map fun a ↦
      encode (decide (R a))).getD 0 :=
    Primrec.option_getD.comp (Primrec.option_map .decode
      (Primrec.encode.comp (h.comp .snd))) (.const 0)
  obtain ⟨P, hP, hPi⟩ := exists_delta0_graph.{u} (Primrec.nat_iff.mp hF) 1 0 4 5
  refine ⟨_, PureDelta0.bex 4 ((PureDelta0.isNat 1 0).and hP), fun ρ h3 h4 G U n h0 _ _ ↦ ?_⟩
  have key : (1 = ((decode n : Option α).map fun a ↦ encode (decide (R a))).getD 0) ↔
      ∃ a, decode n = some a ∧ R a := by
    cases hn : (decode n : Option α) with
    | none => simp
    | some a =>
      by_cases ha : R a
      · simp [ha]
      · simp [ha]
  rw [← key, h4]
  constructor
  · rintro ⟨y, -, hy, h⟩
    exact (hPi _ h3 h4 n 1 h0 hy).mp h
  · exact fun h ↦ ⟨zfNat 1, zfNat_mem_omega 1, rfl, (hPi _ h3 h4 n 1 h0 rfl).mpr h⟩

private theorem codes : PAr.{u} (fun _ _ (_ : α) ↦ True) :=
  prim (PrimrecPred.of_eq (p := fun _ : α ↦ (0 : ℕ) = 0)
    (Primrec.eq.comp (.const 0) (.const 0)) (by simp))

/-- Conjunction. -/
theorem and (h : PAr.{u} R) (h' : PAr.{u} Q) : PAr.{u} (fun G U a ↦ R G U a ∧ Q G U a) := by
  obtain ⟨P, hP, h⟩ := h
  obtain ⟨P', hP', h'⟩ := h'
  refine ⟨_, hP.and hP', fun ρ h3 h4 G U n h0 h1 h2 ↦ ?_⟩
  rw [h ρ h3 h4 G U n h0 h1 h2, h' ρ h3 h4 G U n h0 h1 h2]
  cases hn : (decode n : Option α) with
  | none => simp
  | some a => simp

/-- Negation. -/
theorem not (h : PAr.{u} R) : PAr.{u} (fun G U a ↦ ¬ R G U a) := by
  obtain ⟨P, hP, h⟩ := h
  obtain ⟨P', hP', h'⟩ := codes.{u} (α := α)
  refine ⟨_, hP'.and hP.not, fun ρ h3 h4 G U n h0 h1 h2 ↦ ?_⟩
  rw [h ρ h3 h4 G U n h0 h1 h2, h' ρ h3 h4 G U n h0 h1 h2]
  cases hn : (decode n : Option α) with
  | none => simp
  | some a => simp

/-- Disjunction. -/
theorem or (h : PAr.{u} R) (h' : PAr.{u} Q) : PAr.{u} (fun G U a ↦ R G U a ∨ Q G U a) :=
  (not (and (not h) (not h'))).of_iff fun _ _ _ ↦ by tauto

/-- Implication. -/
theorem imp (h : PAr.{u} R) (h' : PAr.{u} Q) : PAr.{u} (fun G U a ↦ R G U a → Q G U a) :=
  (not (and h (not h'))).of_iff fun _ _ _ ↦ by tauto

/-- Equivalence. -/
theorem iff (h : PAr.{u} R) (h' : PAr.{u} Q) : PAr.{u} (fun G U a ↦ (R G U a ↔ Q G U a)) :=
  (and (imp h h') (imp h' h)).of_iff fun _ _ _ ↦ by tauto

/-- Substitution of a primitive recursive function. -/
theorem comp {P : Set ℕ → Set ℕ → β → Prop} (h : PAr.{u} P) {f : α → β} (hf : Primrec f) :
    PAr.{u} (fun G U a ↦ P G U (f a)) := by
  obtain ⟨P', hP', h⟩ := h
  obtain ⟨C, hC, hc⟩ := codes.{u} (α := α)
  have hF : Primrec fun n : ℕ ↦ ((decode n : Option α).map fun a ↦ encode (f a)).getD 0 :=
    Primrec.option_getD.comp (Primrec.option_map .decode
      (Primrec.encode.comp (hf.comp .snd))) (.const 0)
  obtain ⟨F, hF, hf⟩ := exists_delta0_graph.{u} (Primrec.nat_iff.mp hF) 1 0 4 5
  refine ⟨_, hC.and (PureDelta0.bex 4 (hF.and
    (hP'.reindex fun | 0 => 0 | i + 1 => i + 2))), fun ρ h3 h4 G U n h0 h1 h2 ↦ ?_⟩
  rw [hc ρ h3 h4 G U n h0 h1 h2, h4]
  have h5 (m : ℕ) := hf (envCons (zfNat m) ρ) h3 h4 n m h0 rfl
  have h6 (m : ℕ) := h (envCons (zfNat m) ρ ∘ fun | 0 => 0 | i + 1 => i + 2) h3 h4 G U m rfl h1 h2
  constructor
  · rintro ⟨⟨a, ha, -⟩, y, hy, h7, h8⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hy
    have h7 := (h5 m).mp h7
    simp only [ha, Option.map_some, Option.getD_some] at h7
    obtain ⟨b, hb, h8⟩ := (h6 m).mp h8
    rw [h7, encodek] at hb
    obtain rfl := Option.some.inj hb
    exact ⟨a, ha, h8⟩
  · rintro ⟨a, ha, h8⟩
    exact ⟨⟨a, ha, trivial⟩, _, zfNat_mem_omega (encode (f a)), (h5 _).mpr (by simp [ha]),
      (h6 _).mpr ⟨_, encodek _, h8⟩⟩

/-- Membership in the first set. -/
theorem mem_left {f : α → ℕ} (hf : Primrec f) : PAr.{u} (fun G _ a ↦ f a ∈ G) :=
  comp (P := fun G _ n ↦ n ∈ G) ⟨_, PureDelta0.mem 0 1, fun ρ _ _ G U n h0 h1 _ ↦ by
    rw [h0, h1]; simp⟩ hf

/-- Membership in the second set. -/
theorem mem_right {f : α → ℕ} (hf : Primrec f) : PAr.{u} (fun _ U a ↦ f a ∈ U) :=
  comp (P := fun _ U n ↦ n ∈ U) ⟨_, PureDelta0.mem 0 2, fun ρ _ _ G U n h0 _ h2 ↦ by
    rw [h0, h2]; simp⟩ hf

/-- A relation with two numbers is given by a bounded formula in which the numbers are different
variables. -/
theorem pairs {P : Set ℕ → Set ℕ → α × β → Prop} (h : PAr.{u} P) :
    ∃ F : (ℕ → ZFSet.{u}) → Prop, PureDelta0 F ∧ ∀ ρ : ℕ → ZFSet.{u}, ρ 3 = primSet →
      ρ 4 = ZFSet.omega → ∀ (G U : Set ℕ) (n m : ℕ), ρ 0 = zfNat n → ρ 1 = natSet G →
        ρ 2 = natSet U → ρ 5 = zfNat m →
          (F ρ ↔ ∃ a b, decode n = some a ∧ decode m = some b ∧ P G U (a, b)) := by
  obtain ⟨P', hP', h⟩ := h
  obtain ⟨F, hF, hf⟩ := exists_delta0_graph.{u} (f := fun n ↦ n.unpair.1)
    (Primrec.nat_iff.mp (Primrec.fst.comp Primrec.unpair)) 0 1 4 5
  obtain ⟨F', hF', hf'⟩ := exists_delta0_graph.{u} (f := fun n ↦ n.unpair.2)
    (Primrec.nat_iff.mp (Primrec.snd.comp Primrec.unpair)) 0 6 4 5
  refine ⟨_, PureDelta0.bex 4 ((hF.and hF').and
    (hP'.reindex fun | 0 => 0 | i + 1 => i + 2)), fun ρ h3 h4 G U n m h0 h1 h2 h5 ↦ ?_⟩
  have h6 (q : ℕ) := hf (envCons (zfNat q) ρ) h3 h4 q n rfl h0
  have h7 (q : ℕ) := hf' (envCons (zfNat q) ρ) h3 h4 q m rfl h5
  have h8 (q : ℕ) := h (envCons (zfNat q) ρ ∘ fun | 0 => 0 | i + 1 => i + 2) h3 h4 G U q rfl h1 h2
  rw [h4]
  have key (q : ℕ) (hn : n = q.unpair.1) (hm : m = q.unpair.2) :
      (∃ a, decode q = some a ∧ P G U a) ↔
        ∃ a b, decode n = some a ∧ decode m = some b ∧ P G U (a, b) := by
    rw [decode_prod_val, ← hn, ← hm]
    cases (decode n : Option α) with
    | none => simp
    | some a =>
      cases (decode m : Option β) with
      | none => simp
      | some b => simp
  constructor
  · rintro ⟨q, hq, ⟨h9, h10⟩, h11⟩
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    exact (key q ((h6 q).mp h9) ((h7 q).mp h10)).mp ((h8 q).mp h11)
  · intro h9
    have hn : n = (Nat.pair n m).unpair.1 := by simp
    have hm : m = (Nat.pair n m).unpair.2 := by simp
    exact ⟨_, zfNat_mem_omega (Nat.pair n m), ⟨(h6 _).mpr hn, (h7 _).mpr hm⟩,
      (h8 _).mpr ((key _ hn hm).mpr h9)⟩

/-- Existential quantification. -/
theorem ex {P : Set ℕ → Set ℕ → α → β → Prop}
    (h : PAr.{u} (fun G U (p : α × β) ↦ P G U p.1 p.2)) :
    PAr.{u} (fun G U a ↦ ∃ b, P G U a b) := by
  obtain ⟨F, hF, h⟩ := pairs h
  refine ⟨_, PureDelta0.bex 4 (hF.reindex fun | 5 => 0 | i => i + 1),
    fun ρ h3 h4 G U n h0 h1 h2 ↦ ?_⟩
  have h5 (m : ℕ) := h (envCons (zfNat m) ρ ∘ fun | 5 => 0 | i => i + 1) h3 h4 G U n m h0 h1 h2 rfl
  rw [h4]
  constructor
  · rintro ⟨m, hm, h6⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, b, ha, -, hab⟩ := (h5 m).mp h6
    exact ⟨a, ha, b, hab⟩
  · rintro ⟨a, ha, b, hab⟩
    exact ⟨_, zfNat_mem_omega (encode b), (h5 _).mpr ⟨a, b, ha, encodek b, hab⟩⟩

/-- Universal quantification. -/
theorem all {P : Set ℕ → Set ℕ → α → β → Prop}
    (h : PAr.{u} (fun G U (p : α × β) ↦ P G U p.1 p.2)) :
    PAr.{u} (fun G U a ↦ ∀ b, P G U a b) :=
  (not (ex (P := fun G U a b ↦ ¬ P G U a b) (not h))).of_iff fun _ _ _ ↦ by simp

/-- Equality of primitive recursive functions. -/
theorem eq {f g : α → β} (hf : Primrec f) (hg : Primrec g) :
    PAr.{u} (fun _ _ a ↦ f a = g a) := by
  classical exact prim (Primrec.eq.comp hf hg)

/-- Comparison of primitive recursive functions. -/
theorem le {f g : α → ℕ} (hf : Primrec f) (hg : Primrec g) :
    PAr.{u} (fun _ _ a ↦ f a ≤ g a) := prim (Primrec.nat_le.comp hf hg)

/-- Strict comparison of primitive recursive functions. -/
theorem lt {f g : α → ℕ} (hf : Primrec f) (hg : Primrec g) :
    PAr.{u} (fun _ _ a ↦ f a < g a) := prim (Primrec.nat_lt.comp hf hg)

/-- Membership in a list. -/
theorem listMem {f : α → β} {l : α → List β} (hf : Primrec f) (hl : Primrec l) :
    PAr.{u} (fun _ _ a ↦ f a ∈ l a) := by
  classical
  exact (prim ((Primrec.eq (α := β)).exists_mem_list.comp hl hf)).of_iff fun _ _ _ ↦ by simp

/-- Initial segments. -/
theorem listPrefix {f g : α → List β} (hf : Primrec f) (hg : Primrec g) :
    PAr.{u} (fun _ _ a ↦ f a <+: g a) :=
  (eq hf (Primrec.list_take.comp (Primrec.list_length.comp hf) hg)).of_iff fun _ _ _ ↦
    List.prefix_iff_eq_take.symm

/-- A statement about two sets of natural numbers is given by a bounded formula. -/
theorem sentence {R : Set ℕ → Set ℕ → Prop} (h : PAr.{u} fun G U (_ : ℕ) ↦ R G U) :
    ∃ F : (ℕ → ZFSet.{u}) → Prop, PureDelta0 F ∧ ∀ ρ : ℕ → ZFSet.{u}, ρ 3 = primSet →
      ρ 4 = ZFSet.omega → ∀ G U : Set ℕ, ρ 1 = natSet G → ρ 2 = natSet U → (F ρ ↔ R G U) := by
  obtain ⟨P, hP, h⟩ := h
  refine ⟨_, PureDelta0.bex 4 ((PureDelta0.isNat 0 0).and
    (hP.reindex fun | 0 => 0 | i + 1 => i + 2)), fun ρ h3 h4 G U h1 h2 ↦ ?_⟩
  have h5 := h (envCons (zfNat 0) ρ ∘ fun | 0 => 0 | i + 1 => i + 2) h3 h4 G U 0 rfl h1 h2
  have h6 : (∃ a : ℕ, decode 0 = some a ∧ R G U) ↔ R G U := by simp
  rw [h4, ← h6, ← h5]
  constructor
  · rintro ⟨y, -, hy, h⟩
    have hy' : y = zfNat 0 := hy
    exact hy' ▸ h
  · exact fun h ↦ ⟨_, zfNat_mem_omega 0, rfl, h⟩

end PAr

/-- Prove that a relation is arithmetical with a bounded formula, or that a function is primitive
recursive, from the shape of the expression. The arguments are known facts of these kinds. -/
syntax "parith" ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| parith) => `(tactic| parith [])
| `(tactic| parith [$hs,*]) => do
  let alts ← hs.getElems.mapM fun t ↦ `(tactic| first
    | with_reducible exact $t
    | with_reducible refine Primrec.comp $t ?_
    | with_reducible refine Primrec₂.comp $t ?_ ?_
    | with_reducible refine PAr.comp $t ?_)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| repeat' ((try beta_reduce); first
    | with_reducible exact primrec_self
    | with_reducible exact Primrec.id
    | with_reducible exact Primrec.fst
    | with_reducible exact Primrec.snd
    | with_reducible exact Primrec.const _
    | ($user:tactic)
    | with_reducible refine Primrec.fst.comp ?_
    | with_reducible refine Primrec.snd.comp ?_
    | with_reducible refine Primrec.pair ?_ ?_
    | with_reducible refine Primrec.option_some.comp ?_
    | with_reducible refine Primrec.encode.comp ?_
    | with_reducible refine Primrec.list_getElem?.comp ?_ ?_
    | with_reducible refine Primrec.list_append.comp ?_ ?_
    | with_reducible refine Primrec.list_cons.comp ?_ ?_
    | with_reducible refine Primrec.list_length.comp ?_
    | with_reducible refine Primrec.succ.comp ?_
    | with_reducible refine Primrec.nat_add.comp ?_ ?_
    | with_reducible refine Primrec.nat_sub.comp ?_ ?_
    | with_reducible refine PAr.and ?_ ?_
    | with_reducible refine PAr.or ?_ ?_
    | with_reducible refine PAr.not ?_
    | with_reducible refine PAr.eq ?_ ?_
    | with_reducible refine PAr.le ?_ ?_
    | with_reducible refine PAr.lt ?_ ?_
    | with_reducible refine PAr.listMem ?_ ?_
    | with_reducible refine PAr.listPrefix ?_ ?_
    | with_reducible refine PAr.ex ?_
    | with_reducible refine PAr.all ?_
    | with_reducible refine PAr.mem_left ?_
    | with_reducible refine PAr.mem_right ?_
    | with_reducible refine PAr.iff ?_ ?_
    | with_reducible refine PAr.imp ?_ ?_))

/-! ### Weights -/

/-- The bound for the weight is given by a bounded formula. -/
theorem par_le {F : Set ℕ → Set ℕ → α → Set Str}
    (hF : PAr.{u} fun G U (p : α × Str) ↦ p.2 ∈ F G U p.1) :
    PAr.{u} fun G U (p : α × ℕ) ↦ Le (F G U p.1) p.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → α × Str → Prop, PAr.{u} Q ∧
      ∀ G U a s, s ∈ F G U a ↔ Q G U (a, s) := ⟨_, hF, fun _ _ _ _ ↦ Iff.rfl⟩
  have hn : PAr.{u} fun _ _ (L : List Str) ↦ L.Nodup := by
    have : PAr.{u} fun _ _ (L : List Str) ↦
        ∀ i j : ℕ, i < j → j < L.length → ¬ L[i]? = L[j]? := by parith
    exact this.of_iff fun _ _ L ↦ List.nodup_iff_getElem?_ne_getElem?.symm
  simp only [Le, h]
  parith [hQ, hn, primrec_cost, Primrec.nat_mul, primrec_two_pow]

/-- Having finite weight is given by a bounded formula. -/
theorem par_small {F : Set ℕ → Set ℕ → α → Set Str}
    (hF : PAr.{u} fun G U (p : α × Str) ↦ p.2 ∈ F G U p.1) :
    PAr.{u} fun G U a ↦ weight (F G U a) ≠ ∞ := by
  have h1 : PAr.{u} fun G U (p : (α × ℕ) × Str) ↦ p.2 ∈ tail (F G U p.1.1) p.1.2 := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → α × Str → Prop, PAr.{u} Q ∧
        ∀ G U a s, s ∈ F G U a ↔ Q G U (a, s) := ⟨_, hF, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [tail, Set.mem_ofPred_eq, h]
    parith [hQ]
  have h2 := par_le (F := fun G U (q : α × ℕ) ↦ tail (F G U q.1) q.2) h1
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → (α × ℕ) × ℕ → Prop, PAr.{u} Q ∧
      ∀ G U a n m, Le (tail (F G U a) n) m ↔ Q G U ((a, n), m) := ⟨_, h2, fun _ _ _ _ _ ↦ Iff.rfl⟩
  simp only [small_iff, h]
  parith [hQ]

end TopologyByExample.Forcing.RandomGuess
