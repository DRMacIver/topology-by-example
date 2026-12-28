/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Computability.PartrecCode
public import TopologyByExample.Forcing.CreatureQSet.Primitive
public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.PartitionTight.Arithmetic
public import TopologyByExample.Forcing.PartitionTight.Labels
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# Closure of elementary submodels under bounded definitions

A countable elementary submodel is closed under separation by bounded formulas with parameters in
it, and it contains a witness for every such formula which has one. We describe these formulas by a
small calculus. All primitive recursive functions can be read off from one set of natural numbers,
which belongs to every transitive model. If this set belongs to an elementary submodel, then the
sets of natural numbers in the submodel are closed under arithmetical definitions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet

/-! ### Bounded definitions with parameters -/

/-- The property is given by a bounded formula with parameters in `N`. -/
def BDef (N : ZFSet.{u}) (R : (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ (R' : (ℕ → ZFSet.{u}) → Prop) (ν : ℕ → ZFSet.{u}), PureDelta0 R' ∧ (∀ i, ν i ∈ N) ∧
    ∀ ρ, R ρ ↔ R' (interleave ρ ν)

/-- The function is a variable or a constant in `N`. -/
def BTerm (N : ZFSet.{u}) (t : (ℕ → ZFSet.{u}) → ZFSet.{u}) : Prop :=
  ∃ c ∈ N, ∀ k, ∃ i, ∀ ρ ν : ℕ → ZFSet.{u}, ν k = c → interleave ρ ν i = t ρ

variable {N : ZFSet.{u}} {t s r c : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P Q : (ℕ → ZFSet.{u}) → Prop}

/-- Constants. -/
theorem BTerm.const {a : ZFSet.{u}} (h : a ∈ N) : BTerm N (fun _ ↦ a) :=
  ⟨a, h, fun k ↦ ⟨2 * k + 1, fun ρ ν hν ↦ by rw [interleave_odd, hν]⟩⟩

/-- Variables. -/
theorem BTerm.var (h : ∃ a, a ∈ N) (i : ℕ) : BTerm N (fun ρ ↦ ρ i) :=
  let ⟨a, ha⟩ := h
  ⟨a, ha, fun _ ↦ ⟨2 * i, fun ρ ν _ ↦ interleave_even ρ ν i⟩⟩

/-- Terms after adding a new first variable. -/
theorem BTerm.shift (h : BTerm N t) : BTerm N (fun ρ ↦ t (fun i ↦ ρ (i + 1))) := by
  obtain ⟨a, ha, h⟩ := h
  refine ⟨a, ha, fun k ↦ ?_⟩
  obtain ⟨i, hi⟩ := h k
  obtain ⟨j, rfl | rfl⟩ := Nat.even_or_odd' i
  · refine ⟨2 * (j + 1), fun ρ ν hν ↦ ?_⟩
    change _ = t (fun i ↦ ρ (i + 1))
    rw [← hi _ ν hν, interleave_even, interleave_even]
  · refine ⟨2 * j + 1, fun ρ ν hν ↦ ?_⟩
    change _ = t (fun i ↦ ρ (i + 1))
    rw [← hi _ ν hν, interleave_odd, interleave_odd]

namespace BDef

/-- Negation. -/
theorem not (h : BDef N P) : BDef N (fun ρ ↦ ¬ P ρ) :=
  let ⟨_, ν, h, hν, e⟩ := h
  ⟨_, ν, h.not, hν, fun ρ ↦ not_congr (e ρ)⟩

/-- Conjunction. -/
theorem and (h : BDef N P) (h' : BDef N Q) : BDef N (fun ρ ↦ P ρ ∧ Q ρ) := by
  obtain ⟨R, ν, h, hν, e⟩ := h
  obtain ⟨R', ν', h', hν', e'⟩ := h'
  refine ⟨_, interleave ν ν', (h.reindex leftParamMap).and (h'.reindex rightParamMap),
    interleave_mem (M := {z | z ∈ N}) hν hν', fun ρ ↦ ?_⟩
  rw [interleave_comp_leftParamMap, interleave_comp_rightParamMap]
  exact and_congr (e ρ) (e' ρ)

/-- Equivalent properties. -/
theorem of_iff (h : BDef N P) (e : ∀ ρ, P ρ ↔ Q ρ) : BDef N Q :=
  let ⟨_, ν, h, hν, e'⟩ := h
  ⟨_, ν, h, hν, fun ρ ↦ (e ρ).symm.trans (e' ρ)⟩

/-- Disjunction. -/
theorem or (h : BDef N P) (h' : BDef N Q) : BDef N (fun ρ ↦ P ρ ∨ Q ρ) :=
  (h.not.and h'.not).not.of_iff fun _ ↦ by tauto

/-- Implication. -/
theorem imp (h : BDef N P) (h' : BDef N Q) : BDef N (fun ρ ↦ P ρ → Q ρ) :=
  (h.and h'.not).not.of_iff fun _ ↦ by tauto

/-- Bounded existential quantification. -/
theorem bex (ht : BTerm N t) {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : BDef N (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) : BDef N (fun ρ ↦ ∃ x ∈ t ρ, Q x ρ) := by
  obtain ⟨R, ν, h, hν, e⟩ := h
  obtain ⟨a, ha, ht⟩ := ht
  obtain ⟨i, hi⟩ := ht 0
  -- The new parameters are `a` followed by the old ones.
  refine ⟨_, envCons a ν, PureDelta0.bex i (h.reindex fun n ↦ if n % 2 = 0 then
    (if n = 0 then 0 else n - 2 + 1) else n + 2 + 1), fun j ↦ by cases j <;> simp [ha, hν],
    fun ρ ↦ ?_⟩
  rw [hi ρ (envCons a ν) rfl]
  refine exists_congr fun x ↦ and_congr_right fun _ ↦ ?_
  rw [show Q x ρ ↔ R (interleave (envCons x ρ) ν) from e (envCons x ρ)]
  apply iff_of_eq
  congr 1
  funext n
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' n
  · rw [interleave_even]
    rcases k with _ | k
    · rfl
    · have h1 : 2 * (k + 1) % 2 = 0 := by omega
      have h2 : 2 * (k + 1) - 2 + 1 = 2 * k + 1 := by omega
      simp only [Function.comp_apply, h1, ↓reduceIte, Nat.mul_eq_zero, h2, envCons_succ]
      simp
  · have h1 : ¬ (2 * k + 1) % 2 = 0 := by omega
    have h2 : 2 * k + 1 + 2 = 2 * (k + 1) + 1 := by omega
    simp only [Function.comp_apply, h1, ↓reduceIte, h2, envCons_succ, interleave_odd]

/-- Bounded universal quantification. -/
theorem ball (ht : BTerm N t) {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : BDef N (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) : BDef N (fun ρ ↦ ∀ x ∈ t ρ, Q x ρ) :=
  (bex ht (Q := fun x ρ ↦ ¬ Q x ρ) h.not).not.of_iff fun _ ↦ by simp

theorem atom {A : ℕ → ℕ → ℕ → ℕ → (ℕ → ZFSet.{u}) → Prop}
    {B : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : ∀ i j k l, PureDelta0 (A i j k l)) (hB : ∀ i j k l ρ, A i j k l ρ ↔
      B (ρ i) (ρ j) (ρ k) (ρ l)) (ht : BTerm N t) (hs : BTerm N s) (hr : BTerm N r)
    (hc : BTerm N c) : BDef N (fun ρ ↦ B (t ρ) (s ρ) (r ρ) (c ρ)) := by
  obtain ⟨a, ha, ht⟩ := ht
  obtain ⟨b, hb, hs⟩ := hs
  obtain ⟨d, hd, hr⟩ := hr
  obtain ⟨e, he, hc⟩ := hc
  obtain ⟨i, hi⟩ := ht 0
  obtain ⟨j, hj⟩ := hs 1
  obtain ⟨k, hk⟩ := hr 2
  obtain ⟨l, hl⟩ := hc 3
  refine ⟨_, fun | 0 => a | 1 => b | 2 => d | _ => e, hA i j k l, fun n ↦ ?_, fun ρ ↦ ?_⟩
  · rcases n with _ | _ | _ | n <;> assumption
  · rw [hB, hi _ _ rfl, hj _ _ rfl, hk _ _ rfl, hl _ _ rfl]

/-- Membership. -/
theorem mem (ht : BTerm N t) (hs : BTerm N s) : BDef N (fun ρ ↦ t ρ ∈ s ρ) :=
  atom (B := fun a b _ _ ↦ a ∈ b) (fun i j _ _ ↦ PureDelta0.mem i j) (fun _ _ _ _ _ ↦ Iff.rfl)
    ht hs ht ht

/-- Equality. -/
theorem eq (ht : BTerm N t) (hs : BTerm N s) : BDef N (fun ρ ↦ t ρ = s ρ) :=
  atom (B := fun a b _ _ ↦ a = b) (fun i j _ _ ↦ PureDelta0.eq i j) (fun _ _ _ _ _ ↦ Iff.rfl)
    ht hs ht ht

/-- Being a given pair. -/
theorem isPair (ht : BTerm N t) (hs : BTerm N s) (hr : BTerm N r) :
    BDef N (fun ρ ↦ t ρ = ZFSet.pair (s ρ) (r ρ)) :=
  atom (B := fun a b c _ ↦ a = ZFSet.pair b c) (fun i j k _ ↦ PureDelta0.isPair j k i)
    (fun _ _ _ _ _ ↦ Iff.rfl) ht hs hr ht

/-- Membership of pairs. -/
theorem pairMem (ht : BTerm N t) (hs : BTerm N s) (hr : BTerm N r) :
    BDef N (fun ρ ↦ ZFSet.pair (t ρ) (s ρ) ∈ r ρ) :=
  atom (B := fun a b c _ ↦ ZFSet.pair a b ∈ c) (fun i j k _ ↦ PureDelta0.pair_mem i j k)
    (fun _ _ _ _ _ ↦ Iff.rfl) ht hs hr ht

/-- Membership of triples. -/
theorem tripleMem (ht : BTerm N t) (hs : BTerm N s) (hr : BTerm N r) (hc : BTerm N c) :
    BDef N (fun ρ ↦ ZFSet.pair (t ρ) (ZFSet.pair (s ρ) (r ρ)) ∈ c ρ) := by
  refine atom (B := fun a b c d ↦ ZFSet.pair a (ZFSet.pair b c) ∈ d)
    (fun i j k l ↦ PureDelta0.bex l (PureDelta0.bex 0 (PureDelta0.bex 0
      ((PureDelta0.isPair (j + 3) (k + 3) 0).and (PureDelta0.isPair (i + 3) 0 2)))))
    (fun i j k l ρ ↦ ?_) ht hs hr hc
  constructor
  · rintro ⟨z, hz, u, -, q, -, h1, h2⟩
    change q = ZFSet.pair (ρ j) (ρ k) at h1
    change z = ZFSet.pair (ρ i) q at h2
    rwa [← h1, ← h2]
  · intro h
    refine ⟨_, h, {ρ i, ZFSet.pair (ρ j) (ρ k)}, ?_, _, ?_, rfl, rfl⟩
    · change _ ∈ ZFSet.pair _ _
      simp [ZFSet.pair]
    · exact ZFSet.mem_pair.mpr (.inr rfl)

/-- Appending a value to a sequence is a bounded operation. -/
theorem isSnoc (ht : BTerm N t) (hs : BTerm N s) (hr : BTerm N r) :
    BDef N (fun ρ ↦ t ρ = snoc (s ρ) (r ρ)) :=
  BDef.atom (B := fun a b c _ ↦ a = snoc b c) (fun i j k _ ↦ PureDelta0.isSnoc j k i)
    (fun _ _ _ _ _ ↦ Iff.rfl) ht hs hr ht

end BDef

/-- Prove that a property is given by a bounded formula with parameters in a set. The first argument
says that this set has an element. The list contains proofs of membership of parameters. -/
syntax "bdef " ident (" [" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| bdef $h:ident) => `(tactic| bdef $h:ident [])
| `(tactic| bdef $h:ident [$hs,*]) => do
  let alts ← hs.getElems.mapM fun t ↦ `(tactic| first
    | with_reducible exact BTerm.const $t
    | with_reducible exact $t)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| repeat' ((try beta_reduce); first
    | with_reducible exact BTerm.var $h _
    | with_reducible exact BTerm.const (by assumption)
    | ($user:tactic)
    | with_reducible refine BDef.tripleMem ?_ ?_ ?_ ?_
    | with_reducible refine BDef.pairMem ?_ ?_ ?_
    | with_reducible refine BDef.isPair ?_ ?_ ?_
    | with_reducible refine BDef.mem ?_ ?_
    | with_reducible refine BDef.eq ?_ ?_
    | with_reducible refine BDef.not ?_
    | with_reducible refine BDef.and ?_ ?_
    | with_reducible refine BDef.or ?_ ?_
    | with_reducible refine BDef.bex ?_ ?_
    | with_reducible refine BDef.ball ?_ ?_
    | with_reducible refine BDef.imp ?_ ?_))

/-! ### Elementary submodels -/

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ A B X x : ZFSet.{u}}

private theorem reflect (h : Model V θ N) {R : ZFSet.{u} → Prop} (hR : BDef N (fun ρ ↦ R (ρ 0))) :
    ∃ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ N) ∧ ∀ x ∈ heredCardLtIn V θ,
      (Realize {z | z ∈ heredCardLtIn V θ} φ (envCons x ρ) ↔ R x) := by
  obtain ⟨R', ν, hd, hν, e⟩ := hR
  have hh := heredCardLtIn_isTransitive h.mem h.regular.1
  obtain ⟨φ, _, hφ⟩ := hd.reindex (fun n ↦ if n % 2 = 0 then 0 else n / 2 + 1)
  refine ⟨φ, ν, hν, fun x hx ↦ ?_⟩
  rw [hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ hh _ hu hv) _ (fun i ↦ by
    cases i with
    | zero => exact hx
    | succ i => exact h.elem.2.2.1 (hν i)), show R x ↔ _ from e fun _ ↦ x]
  apply iff_of_eq
  congr 1
  funext n
  unfold interleave
  simp only [Function.comp_apply]
  split_ifs <;> rfl

/-- Elementary submodels are closed under separation by bounded formulas. -/
theorem sep_mem_model (h : Model V θ N) (hA : A ∈ N) {R : ZFSet.{u} → Prop}
    (hR : BDef N (fun ρ ↦ R (ρ 0))) : ZFSet.sep R A ∈ N := by
  have hd : Definable1 V R := by
    obtain ⟨R', ν, hd, hν, e⟩ := hR
    obtain ⟨φ, _, hφ⟩ := hd
    refine ⟨φ, ν, fun i ↦ h.trans (hν i), fun ρ hρ ↦ ?_⟩
    rw [hφ V TransitiveModel.trans _ (interleave_mem hρ fun i ↦ h.trans (hν i)), ← e]
  have hh := heredCardLtIn_isTransitive h.mem h.regular.1
  obtain ⟨φ, ρ, hρ, hφ⟩ := reflect h hR
  refine elemSubmodel_sep_mem h.elem.2.2 hh (φ := φ) hρ hA (subset_mem_heredCardLtIn_of_mem
    h.mem h.regular.1 (sep_mem_of_definable hd (h.trans hA)) (h.elem.2.2.1 hA) ZFSet.sep_subset)
      ZFSet.sep_subset
      fun x hx ↦ ?_
  rw [hφ x (hh _ (h.elem.2.2.1 hA) hx), ZFSet.mem_sep, and_iff_right hx]

/-- If a bounded formula with parameters in the submodel is satisfied by a subset of a member, then
it is satisfied by a member of the submodel. -/
theorem exists_mem_model (h : Model V θ N) (hB : B ∈ N) {R : ZFSet.{u} → Prop}
    (hR : BDef N (fun ρ ↦ R (ρ 0))) (hx : x ∈ V) (hxB : x ⊆ B) (hRx : R x) : ∃ y ∈ N, R y := by
  obtain ⟨φ, ρ, hρ, hφ⟩ := reflect h hR
  have hxH := subset_mem_heredCardLtIn_of_mem h.mem h.regular.1 hx (h.elem.2.2.1 hB) hxB
  obtain ⟨y, hy, hy'⟩ := elemSubmodel_witness h.elem.2.2 hρ ⟨x, hxH, (hφ x hxH).mpr hRx⟩
  exact ⟨y, hy, (hφ y (h.elem.2.2.1 hy)).mp hy'⟩

/-- Relations in the submodel contain functions in the submodel with the same domain. -/
theorem exists_uniformization (h : Model V θ N) (hA : A ∈ N) (hX : X ∈ N) (hB : B ∈ N) :
    ∃ f ∈ N, (∀ z ∈ f, z ∈ B) ∧ (∀ a ∈ A, ∀ x ∈ X, ZFSet.pair a x ∈ B →
      ∃ y ∈ X, ZFSet.pair a y ∈ f) ∧
      ∀ a ∈ A, ∀ x ∈ X, ∀ y ∈ X, ZFSet.pair a x ∈ f → ZFSet.pair a y ∈ f → x = y := by
  have hne : ∃ a, a ∈ N := ⟨A, hA⟩
  have hAV := h.trans hA
  have hXV := h.trans hX
  have hBV := h.trans hB
  let I := ZFSet.sep (fun a ↦ ∃ x ∈ X, ZFSet.pair a x ∈ B) A
  have hI : I ∈ V := h.trans (sep_mem_model h hA (by bdef hne))
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hI hXV
    (P := fun a x ↦ ZFSet.pair a x ∈ B)
    (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hBV 0 1).toDefinable
    fun a ha ↦ (ZFSet.mem_sep.mp ha).2
  have hFn := isFunction_of_isFunc hFf
  have hFB : F ⊆ B := fun z hz ↦ by
    obtain ⟨a, ha, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    exact apply_eq_of_mem hFn hz ▸ hFs a ha
  refine exists_mem_model h hB (R := fun f ↦ (∀ z ∈ f, z ∈ B) ∧ (∀ a ∈ A, ∀ x ∈ X,
    ZFSet.pair a x ∈ B → ∃ y ∈ X, ZFSet.pair a y ∈ f) ∧ ∀ a ∈ A, ∀ x ∈ X, ∀ y ∈ X,
      ZFSet.pair a x ∈ f → ZFSet.pair a y ∈ f → x = y) (by bdef hne) hF hFB
    ⟨fun z hz ↦ hFB hz, fun a ha x hx hB ↦ ?_, fun a _ x _ y _ h1 h2 ↦ hFn.2 _ _ _ h1 h2⟩
  have haI : a ∈ I := ZFSet.mem_sep.mpr ⟨ha, x, hx, hB⟩
  exact ⟨_, apply_mem_codomain hFf haI, pair_apply_mem hFn (by rwa [dom_eq_of_isFunc hFf])⟩

/-! ### Primitive recursive functions -/

/-- The set of all triples `(c, (n, m))` such that the program with number `c` has the value `m` at
the argument `n`. -/
def primSet : ZFSet.{u} := ZFSet.sep (fun z ↦ ∃ c n m : ℕ,
  z = ZFSet.pair (zfNat c) (ZFSet.pair (zfNat n) (zfNat m)) ∧
    m ∈ Nat.Partrec.Code.eval (Denumerable.ofNat Nat.Partrec.Code c) n)
  (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))

/-- The triples in the set. -/
theorem mem_primSet {c n m : ℕ} : ZFSet.pair (zfNat c) (ZFSet.pair (zfNat n) (zfNat m)) ∈
    primSet.{u} ↔ m ∈ Nat.Partrec.Code.eval (Denumerable.ofNat Nat.Partrec.Code c) n := by
  rw [primSet, ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega c,
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega m⟩⟩)]
  constructor
  · rintro ⟨c', n', m', he, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
    rwa [zfNat_injective h1, zfNat_injective h2, zfNat_injective h3]
  · exact fun h ↦ ⟨c, n, m, rfl, h⟩

/-- Every primitive recursive function has a program. -/
theorem exists_program {f : ℕ → ℕ} (hf : Nat.Primrec f) : ∃ c : ℕ, ∀ n m : ℕ,
    ZFSet.pair (zfNat c) (ZFSet.pair (zfNat n) (zfNat m)) ∈ primSet.{u} ↔ m = f n := by
  obtain ⟨c, hc⟩ := Nat.Partrec.Code.exists_code.mp (Nat.Partrec.of_primrec hf)
  refine ⟨Encodable.encode c, fun n m ↦ ?_⟩
  rw [mem_primSet, Denumerable.ofNat_encode, hc]
  exact Part.mem_some_iff

/-- The set belongs to every transitive model. -/
theorem primSet_mem : primSet.{u} ∈ V := by
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := V) Primrec₂.natPair
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V)
    (f := fun k b ↦ Encodable.encode (Nat.Partrec.Code.evaln k
      (Denumerable.ofNat Nat.Partrec.Code b.unpair.1) b.unpair.2)) (Primrec.encode.comp
      (Nat.Partrec.Code.primrec_evaln.comp (Primrec.pair (Primrec.pair Primrec.fst
        ((Primrec.ofNat _).comp (Primrec.fst.comp (Primrec.unpair.comp Primrec.snd))))
        (Primrec.snd.comp (Primrec.unpair.comp Primrec.snd)))))
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : ZFSet.sep (fun z ↦ ∃ c ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
      z = ZFSet.pair c (ZFSet.pair n m) ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair c n) b ∈ π ∧ ZFSet.pair (ZFSet.pair k b) (insert m m) ∈ φ)
      (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega)) ∈ V :=
    sep_mem_of_definable (by zfdef) (prod_mem hω (prod_mem hω hω))
  convert h1 using 1
  unfold primSet
  congr 1
  funext z
  simp only [exists_mem_omega, hpi]
  refine propext (exists_congr fun c ↦ exists_congr fun n ↦ exists_congr fun m ↦
    and_congr_right fun _ ↦ ?_)
  rw [Nat.Partrec.Code.evaln_complete]
  refine exists_congr fun k ↦ ?_
  have h2 (b : ℕ) : ZFSet.pair (ZFSet.pair (zfNat k) (zfNat b))
      (insert (zfNat m) (zfNat m)) ∈ φ ↔ _ := hp k b (m + 1)
  simp only [h2, exists_eq_left, Nat.unpair_pair]
  rw [eq_comm, show m + 1 = Encodable.encode (some m) from rfl, Encodable.encode_inj]
  rfl

/-- A countable elementary submodel which contains the primitive recursive functions. -/
structure ArithModel (V : Set ZFSet.{u}) [TransitiveModel V] (θ N : ZFSet.{u}) : Prop where
  model : Model V θ N
  prim : primSet ∈ N

namespace ArithModel

/-- The submodel is not empty. -/
theorem nonempty (h : ArithModel V θ N) : ∃ a, a ∈ N := ⟨_, h.prim⟩

/-- The set of natural numbers belongs to the submodel. -/
theorem omega (h : ArithModel V θ N) : ZFSet.omega ∈ N :=
  elemSubmodel_omega_mem h.model.mem h.model.regular h.model.omega h.model.elem.2.2 h.nonempty

/-- Natural numbers belong to the submodel. -/
theorem nat (h : ArithModel V θ N) (n : ℕ) : zfNat n ∈ N :=
  elemSubmodel_omega_subset h.model.mem h.model.regular h.model.omega h.model.elem.2.2 h.nonempty
    (zfNat_mem_omega n)

/-- Sets of natural numbers defined by bounded formulas belong to the submodel. -/
theorem real (h : ArithModel V θ N) {R : ZFSet.{u} → Prop} (hR : BDef N (fun ρ ↦ R (ρ 0))) :
    {n | R (zfNat n)} ∈ reals N := by
  have h1 := sep_mem_model h.model h.omega hR
  change natSet _ ∈ N
  convert h1 using 1
  ext x
  rw [natSet, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hx ↦ ?_
  constructor
  · rintro ⟨n, hn, rfl⟩
    exact hn
  · intro hR
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨n, hR, rfl⟩

/-- The sets of natural numbers in the submodel are closed under arithmetical definitions. -/
theorem arithClosed (h : ArithModel V θ N) : ArithClosed (reals N) := by
  have hne := h.nonempty
  have hω := h.omega
  have hp := h.prim
  have hcomap {S : Set ℕ} {f : ℕ → ℕ} (hS : natSet S ∈ N) (hf : Nat.Primrec f) :
      {n | f n ∈ S} ∈ reals N := by
    obtain ⟨c, hc⟩ := exists_program.{u} hf
    have hcN := h.nat c
    have := h.real (R := fun x ↦ ∃ y ∈ ZFSet.omega.{u}, y ∈ natSet S ∧
      ZFSet.pair (zfNat c) (ZFSet.pair x y) ∈ primSet) (by bdef hne)
    simpa only [exists_mem_omega, hc, zfNat_mem_natSet, exists_eq_right] using this
  refine ⟨?_, fun {S} hS ↦ ?_, fun {S T} hS hT ↦ ?_, fun {S} hS ↦ ?_, fun hS hf ↦ hcomap hS hf⟩
  · have := h.real (R := fun x ↦ ∀ y ∈ x, ¬ y = y) (by bdef hne)
    convert this using 1
    ext n
    simp only [not_true_eq_false, imp_false, Set.mem_singleton_iff, Set.mem_ofPred_eq]
    constructor
    · rintro rfl y hy
      exact ZFSet.notMem_empty _ hy
    · intro h
      by_contra hn
      exact h _ (zfNat_mem_iff.mpr (Nat.pos_of_ne_zero hn))
  · have hS : natSet S ∈ N := hS
    have := h.real (R := fun x ↦ ¬ x ∈ natSet S) (by bdef hne)
    simp only [zfNat_mem_natSet] at this
    exact this
  · have hS : natSet S ∈ N := hS
    have hT : natSet T ∈ N := hT
    have := h.real (R := fun x ↦ x ∈ natSet S ∧ x ∈ natSet T) (by bdef hne)
    simp only [zfNat_mem_natSet] at this
    exact this
  · have hS : natSet S ∈ N := hS
    obtain ⟨c, hc⟩ := exists_program.{u} Nat.Primrec.left
    have hcN := h.nat c
    have := h.real (R := fun x ↦ ∃ y ∈ ZFSet.omega.{u}, y ∈ natSet S ∧
      ZFSet.pair (zfNat c) (ZFSet.pair y x) ∈ primSet) (by bdef hne)
    simp only [exists_mem_omega, hc, zfNat_mem_natSet] at this
    convert this using 1
    ext n
    exact ⟨fun ⟨m, hm⟩ ↦ ⟨_, hm, by simp⟩, fun ⟨q, hq, hn⟩ ↦ ⟨q.unpair.2, by
      rw [show n = q.unpair.1 from hn, Nat.pair_unpair]; exact hq⟩⟩

end ArithModel

end TopologyByExample.Forcing.PartitionTight
