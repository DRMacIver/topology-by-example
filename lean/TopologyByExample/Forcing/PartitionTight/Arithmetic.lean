/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public meta import Lean.Elab.Tactic.Basic
public import Mathlib.Computability.Primrec.List

/-!
# Families of sets of natural numbers closed under arithmetical definitions

We consider families of sets of natural numbers which are closed under complements, intersections,
projections and preimages under primitive recursive functions. Such a family contains all sets which
are defined by arithmetical formulas from its members. The sets of natural numbers in a countable
elementary submodel form a family of this kind.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PartitionTight

open Encodable

/-- A family of sets of natural numbers closed under arithmetical definitions. -/
structure ArithClosed (𝒩 : Set (Set ℕ)) : Prop where
  zero : {0} ∈ 𝒩
  compl : ∀ {S}, S ∈ 𝒩 → Sᶜ ∈ 𝒩
  inter : ∀ {S T}, S ∈ 𝒩 → T ∈ 𝒩 → S ∩ T ∈ 𝒩
  proj : ∀ {S}, S ∈ 𝒩 → {n | ∃ m, Nat.pair n m ∈ S} ∈ 𝒩
  comap : ∀ {S f}, S ∈ 𝒩 → Nat.Primrec f → f ⁻¹' S ∈ 𝒩

variable {α β γ : Type*} [Primcodable α] [Primcodable β] [Primcodable γ] {𝒩 : Set (Set ℕ)}

/-- The set of codes of the elements with a given property belongs to the family. -/
def Ar (𝒩 : Set (Set ℕ)) (R : α → Prop) : Prop := {n | ∃ a, decode n = some a ∧ R a} ∈ 𝒩

namespace Ar

variable {R Q : α → Prop}

/-- Equivalent properties. -/
theorem of_iff (h : Ar 𝒩 R) (e : ∀ a, R a ↔ Q a) : Ar 𝒩 Q := by
  have : R = Q := funext fun a ↦ propext (e a)
  exact this ▸ h

/-- Substitution of a primitive recursive function. -/
theorem comp (h𝒩 : ArithClosed 𝒩) {P : β → Prop} (h : Ar 𝒩 P) {f : α → β} (hf : Primrec f) :
    Ar 𝒩 (fun a ↦ P (f a)) := by
  have h1 := h𝒩.compl (h𝒩.comap h𝒩.zero hf)
  have h2 := h𝒩.comap (h𝒩.comap h Nat.Primrec.pred) hf
  have h3 := h𝒩.inter h1 h2
  unfold Ar
  convert h3 using 1
  ext n
  cases hn : (decode n : Option α) with
  | none => simp [hn]
  | some a => simp [hn]

/-- Decidable properties with a primitive recursive decision function. -/
theorem prim (h𝒩 : ArithClosed 𝒩) (h : PrimrecPred R) : Ar 𝒩 R := by
  obtain ⟨_, h⟩ := h
  have h0 : Ar 𝒩 (fun b : Bool ↦ b = true) := by
    have h1 := h𝒩.comap h𝒩.zero (f := fun n ↦ 1 - n + (n - 1))
      (Primrec.nat_iff.mp (Primrec.nat_add.comp
        (Primrec.nat_sub.comp (Primrec.const 1) Primrec.id)
        (Primrec.nat_sub.comp Primrec.id (Primrec.const 1))))
    unfold Ar
    convert h1 using 1
    ext n
    match n with
    | 0 => simp [show (decode 0 : Option Bool) = some false from rfl]
    | 1 => simp [show (decode 1 : Option Bool) = some true from rfl]
    | n + 2 => simp [show (decode (n + 2) : Option Bool) = none from
        Encodable.decode_ge_two _ (by omega)]
  exact (h0.comp h𝒩 h).of_iff fun a ↦ by simp

/-- Negation. -/
theorem not (h𝒩 : ArithClosed 𝒩) (h : Ar 𝒩 R) : Ar 𝒩 (fun a ↦ ¬ R a) := by
  have h1 : Ar 𝒩 (fun _ : α ↦ True) := prim h𝒩 (PrimrecPred.of_eq
    (p := fun _ : α ↦ (0 : ℕ) = 0) (Primrec.eq.comp (.const 0) (.const 0)) (by simp))
  have h2 := h𝒩.inter h1 (h𝒩.compl h)
  unfold Ar
  convert h2 using 1
  ext n
  cases hn : (decode n : Option α) <;> simp [hn]

/-- Conjunction. -/
theorem and (h𝒩 : ArithClosed 𝒩) (h : Ar 𝒩 R) (h' : Ar 𝒩 Q) : Ar 𝒩 (fun a ↦ R a ∧ Q a) := by
  have h2 := h𝒩.inter h h'
  unfold Ar
  convert h2 using 1
  ext n
  cases hn : (decode n : Option α) <;> simp [hn]

/-- Disjunction. -/
theorem or (h𝒩 : ArithClosed 𝒩) (h : Ar 𝒩 R) (h' : Ar 𝒩 Q) : Ar 𝒩 (fun a ↦ R a ∨ Q a) :=
  (not h𝒩 (and h𝒩 (not h𝒩 h) (not h𝒩 h'))).of_iff fun _ ↦ by tauto

/-- Implication. -/
theorem imp (h𝒩 : ArithClosed 𝒩) (h : Ar 𝒩 R) (h' : Ar 𝒩 Q) : Ar 𝒩 (fun a ↦ R a → Q a) :=
  (not h𝒩 (and h𝒩 h (not h𝒩 h'))).of_iff fun _ ↦ by tauto

/-- Existential quantification. -/
theorem ex (h𝒩 : ArithClosed 𝒩) {P : α → β → Prop} (h : Ar 𝒩 (fun p : α × β ↦ P p.1 p.2)) :
    Ar 𝒩 (fun a ↦ ∃ b, P a b) := by
  have h2 := h𝒩.proj h
  unfold Ar
  convert h2 using 1
  ext n
  simp only [Set.mem_ofPred_eq, decode_prod_val, Nat.unpair_pair, Option.bind_eq_some_iff,
    Option.map_eq_some_iff]
  constructor
  · rintro ⟨a, ha, b, hb⟩
    exact ⟨encode b, (a, b), ⟨a, ha, b, encodek b, rfl⟩, hb⟩
  · rintro ⟨m, _, ⟨a, ha, b, -, rfl⟩, hb⟩
    exact ⟨a, ha, b, hb⟩

/-- Universal quantification. -/
theorem all (h𝒩 : ArithClosed 𝒩) {P : α → β → Prop} (h : Ar 𝒩 (fun p : α × β ↦ P p.1 p.2)) :
    Ar 𝒩 (fun a ↦ ∀ b, P a b) :=
  (not h𝒩 (ex h𝒩 (P := fun a b ↦ ¬ P a b) (not h𝒩 h))).of_iff fun _ ↦ by simp

/-- Equality of primitive recursive functions. -/
theorem eq (h𝒩 : ArithClosed 𝒩) {f g : α → β} (hf : Primrec f) (hg : Primrec g) :
    Ar 𝒩 (fun a ↦ f a = g a) := by
  classical exact prim h𝒩 (Primrec.eq.comp hf hg)

/-- Comparison of primitive recursive functions. -/
theorem le (h𝒩 : ArithClosed 𝒩) {f g : α → ℕ} (hf : Primrec f) (hg : Primrec g) :
    Ar 𝒩 (fun a ↦ f a ≤ g a) := prim h𝒩 (Primrec.nat_le.comp hf hg)

/-- Strict comparison of primitive recursive functions. -/
theorem lt (h𝒩 : ArithClosed 𝒩) {f g : α → ℕ} (hf : Primrec f) (hg : Primrec g) :
    Ar 𝒩 (fun a ↦ f a < g a) := prim h𝒩 (Primrec.nat_lt.comp hf hg)

/-- Membership in a list. -/
theorem listMem (h𝒩 : ArithClosed 𝒩) {f : α → β} {l : α → List β} (hf : Primrec f)
    (hl : Primrec l) : Ar 𝒩 (fun a ↦ f a ∈ l a) := by
  classical
  exact (prim h𝒩 ((Primrec.eq (α := β)).exists_mem_list.comp hl hf)).of_iff fun _ ↦ by simp

/-- Initial segments. -/
theorem listPrefix (h𝒩 : ArithClosed 𝒩) {f g : α → List β} (hf : Primrec f) (hg : Primrec g) :
    Ar 𝒩 (fun a ↦ f a <+: g a) :=
  (eq h𝒩 hf (Primrec.list_take.comp (Primrec.list_length.comp hf) hg)).of_iff fun _ ↦
    List.prefix_iff_eq_take.symm

/-- Inclusion of lists. -/
theorem listSubset (h𝒩 : ArithClosed 𝒩) {f g : α → List β} (hf : Primrec f) (hg : Primrec g) :
    Ar 𝒩 (fun a ↦ f a ⊆ g a) :=
  (all h𝒩 (P := fun a b ↦ b ∈ f a → b ∈ g a) (imp h𝒩 (listMem h𝒩 .snd (hf.comp .fst))
    (listMem h𝒩 .snd (hg.comp .fst)))).of_iff fun _ ↦ Iff.rfl

end Ar

/-- The identity is primitive recursive. -/
theorem primrec_self : Primrec (fun a : α ↦ a) := Primrec.id


meta section

open Lean Elab Tactic

/-- Whether an expression is a chain of projections applied to the innermost bound variable. -/
def isProjection : Expr → Bool
  | .bvar 0 => true
  | .mdata _ e => isProjection e
  | .app (.app (.app (.const c _) _) _) e => (c == ``Prod.fst || c == ``Prod.snd) && isProjection e
  | _ => false

/-- Try the logical rules immediately on predicates. For primitive recursive functions,
recognise variables, constants and projections of the variable before trying the supplied facts.
Projections of any other term are left to the ordered search, since a supplied fact may be
about them. -/
elab "arith_shape " logic:tactic : tactic => withMainContext do
  let target := (← instantiateMVars (← getMainTarget)).consumeMData
  unless target.isAppOf ``Primrec do return ← evalTactic logic
  let f := target.appArg!.consumeMData
  let body := (mkApp f (mkBVar 0)).headBeta.consumeMData
  if body.isBVar then
    evalTactic (← `(tactic| with_reducible exact primrec_self))
  else if !body.hasLooseBVars then
    evalTactic (← `(tactic| with_reducible exact Primrec.const _))
  else if !body.isAppOf ``Prod.mk && !isProjection body then failure
  else match body.getAppFn.constName? with
    | some ``Prod.fst =>
      if body.isApp && body.appArg!.isBVar then
        evalTactic (← `(tactic| with_reducible exact Primrec.fst))
      else evalTactic (← `(tactic| with_reducible refine Primrec.fst.comp ?_))
    | some ``Prod.snd =>
      if body.isApp && body.appArg!.isBVar then
        evalTactic (← `(tactic| with_reducible exact Primrec.snd))
      else evalTactic (← `(tactic| with_reducible refine Primrec.snd.comp ?_))
    | some ``Prod.mk => evalTactic (← `(tactic| with_reducible refine Primrec.pair ?_ ?_))
    | _ => failure

/-- The arithmetic tactics share the primitive recursive rules. Each supplies the
composition theorem and the logical closure rules for its own notion of definability. -/
def arithTactic (hs : Array (TSyntax `term)) (comp : TSyntax `term) (logic : TSyntax `tactic) :
    MacroM (TSyntax `tactic) := do
  let alts ← hs.mapM fun t ↦ `(tactic| first
    | with_reducible exact $t
    | with_reducible refine Primrec.comp $t ?_
    | with_reducible refine Primrec₂.comp $t ?_ ?_
    | with_reducible refine $comp $t ?_)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  let step ← `(tactic| ((try beta_reduce); first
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
    | with_reducible refine Primrec.option_getD.comp ?_ ?_
    | with_reducible refine Primrec.encode.comp ?_
    | with_reducible refine Primrec.decode.comp ?_
    | with_reducible refine Primrec.list_getElem?.comp ?_ ?_
    | with_reducible refine Primrec.list_append.comp ?_ ?_
    | with_reducible refine Primrec.list_cons.comp ?_ ?_
    | with_reducible refine Primrec.list_length.comp ?_
    | with_reducible refine Primrec.list_take.comp ?_ ?_
    | with_reducible refine Primrec.list_drop.comp ?_ ?_
    | with_reducible refine Primrec.succ.comp ?_
    | with_reducible refine Primrec.nat_add.comp ?_ ?_
    | with_reducible refine Primrec.nat_sub.comp ?_ ?_
    | ($logic:tactic)))
  -- If a supplied rule needs priority or the caller expects residual goals, use
  -- the original order throughout.
  `(tactic| first
    | ((repeat' (first | arith_shape ($logic:tactic) | ($step:tactic))); done)
    | repeat' ($step:tactic))

end

/-- Prove that a property is arithmetical in members of the family, or that a function is
primitive recursive, from the shape of the expression. The arguments are the closure properties of
the family, followed by known facts of these kinds. -/
syntax "arith " ident ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| arith $h:ident) => `(tactic| arith $h:ident [])
| `(tactic| arith $h:ident [$hs,*]) => do
  arithTactic hs.getElems (← `(term| Ar.comp $h)) (← `(tactic| first
    | with_reducible refine Ar.and $h ?_ ?_
    | with_reducible refine Ar.or $h ?_ ?_
    | with_reducible refine Ar.not $h ?_
    | with_reducible refine Ar.eq $h ?_ ?_
    | with_reducible refine Ar.le $h ?_ ?_
    | with_reducible refine Ar.lt $h ?_ ?_
    | with_reducible refine Ar.listMem $h ?_ ?_
    | with_reducible refine Ar.listPrefix $h ?_ ?_
    | with_reducible refine Ar.listSubset $h ?_ ?_
    | with_reducible refine Ar.ex $h ?_
    | with_reducible refine Ar.all $h ?_
    | with_reducible refine Ar.imp $h ?_ ?_))

/-- **Dependent choice.** For an arithmetical total relation there is an arithmetical sequence. -/
theorem Ar.exists_seq {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {R : ℕ → ℕ → ℕ → Prop}
    (hR : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ R p.1 p.2.1 p.2.2) (h : ∀ j v, ∃ v', R j v v') :
    ∃ f : ℕ → ℕ, f 0 = 0 ∧ (∀ j, R j (f j) (f (j + 1))) ∧
      Ar 𝒩 fun p : ℕ × ℕ ↦ f p.1 = p.2 := by
  classical
  let f (j : ℕ) : ℕ := j.rec 0 fun j v ↦ Nat.find (h j v)
  have hf (j : ℕ) : f (j + 1) = Nat.find (h j (f j)) := rfl
  refine ⟨f, rfl, fun j ↦ hf j ▸ Nat.find_spec (h j (f j)), ?_⟩
  have h₁ : Ar 𝒩 fun p : ℕ × ℕ ↦ ∃ l : List ℕ, l[0]? = some 0 ∧ l[p.1]? = some p.2 ∧
      ∀ i v v' : ℕ, i < p.1 → l[i]? = some v → l[i + 1]? = some v' →
        R i v v' ∧ ∀ u, u < v' → ¬ R i v u := by
    obtain ⟨Q, hQ, hQR⟩ : ∃ Q : ℕ × ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ i v v', R i v v' ↔ Q (i, v, v') :=
      ⟨_, hR, fun _ _ _ ↦ Iff.rfl⟩
    simp only [hQR]
    arith h𝒩 [hQ]
  refine h₁.of_iff fun ⟨j, v⟩ ↦ ⟨?_, ?_⟩
  · rintro ⟨l, h0, hl, hs⟩
    have key (i : ℕ) : i ≤ j → l[i]? = some (f i) := by
      induction i with
      | zero => exact fun _ ↦ h0
      | succ i ih =>
        intro hi
        have hlen := (List.getElem?_eq_some_iff.mp hl).1
        obtain ⟨v', hv'⟩ : ∃ v', l[i + 1]? = some v' :=
          ⟨_, List.getElem?_eq_getElem (show i + 1 < l.length by dsimp at hlen; omega)⟩
        obtain ⟨h₁, h₂⟩ := hs i _ _ (by dsimp; omega) (ih (by omega)) hv'
        rw [hv', hf]
        exact congrArg some ((Nat.find_eq_iff _).mpr ⟨h₁, fun u hu ↦ h₂ u hu⟩).symm
    exact Option.some.inj ((key j le_rfl).symm.trans hl)
  · intro hv
    obtain rfl : f j = v := hv
    have hg {i : ℕ} (hi : i < j + 1) : ((List.range (j + 1)).map f)[i]? = some (f i) := by
      simp [hi]
    refine ⟨(List.range (j + 1)).map f, hg (by omega), hg (by omega), fun i v v' hi hv hv' ↦ ?_⟩
    dsimp at hi
    rw [hg (by omega)] at hv hv'
    obtain rfl := Option.some.inj hv
    obtain rfl := Option.some.inj hv'
    rw [hf]
    exact ⟨Nat.find_spec (h i (f i)), fun u hu ↦ Nat.find_min (h i (f i)) hu⟩

end TopologyByExample.Forcing.PartitionTight
