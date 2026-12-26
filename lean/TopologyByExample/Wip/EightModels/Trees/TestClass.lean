/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Computability.Primrec.List

/-!
# Classes of tests on finite tuples

Let `X` be a linearly ordered set, for example a set of points of the Cantor space with the
lexicographic order. A test is a relation between finite tuples of elements of `X` and natural
numbers. We state the closure properties of the Borel tests which are used in the choice of an
ultrafilter with parameters from `X`. The most important ones are that a quantifier over `X`
does not lead out of the class, and the section property: if a test is satisfied by some element
outside the given tuple, then it is satisfied by a member of one countable sequence which is also
outside the tuple. We then derive a calculus for the tests whose arguments are elements of
countable types.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.EightModels.Trees

open Encodable

variable {X : Type*} {α β γ δ : Type*} [Primcodable α] [Primcodable β] [Primcodable γ]
  [Primcodable δ]

/-- The element with a given name: the name is a place in a tuple or in a sequence. Places after the
end of the tuple are names of the first term of the sequence. -/
def look (d : ℕ → X) (l : List X) : ℕ ⊕ ℕ → X
  | .inl i => l.getD i (d 0)
  | .inr j => d j

/-- The closure properties of the Borel tests on the finite powers of `X`. The set `𝓓` consists of
the admitted sequences in `X`. -/
structure TestClass [LinearOrder X] (𝓑 : Set (List X → ℕ → Prop)) (𝓓 : Set (ℕ → X)) : Prop where
  zero : (fun _ n ↦ n = 0) ∈ 𝓑
  compl : ∀ {R}, R ∈ 𝓑 → (fun l n ↦ ¬ R l n) ∈ 𝓑
  inter : ∀ {R S}, R ∈ 𝓑 → S ∈ 𝓑 → (fun l n ↦ R l n ∧ S l n) ∈ 𝓑
  proj : ∀ {R}, R ∈ 𝓑 → (fun l n ↦ ∃ m, R l (Nat.pair n m)) ∈ 𝓑
  comap : ∀ {R d} {f : ℕ × ℕ → ℕ} {p : ℕ × ℕ → List (ℕ ⊕ ℕ)}, R ∈ 𝓑 → d ∈ 𝓓 → Primrec f →
    Primrec p →
    (fun l n ↦ R ((p (l.length, n)).map (look d l)) (f (l.length, n))) ∈ 𝓑
  lt : (fun l _ ↦ ∃ x y t, l = x :: y :: t ∧ x < y) ∈ 𝓑
  tuple : ∀ {R}, R ∈ 𝓑 → (fun l n ↦ ∃ z : List X, R (z ++ l) (Nat.pair z.length n)) ∈ 𝓑
  sect : ∀ {R}, R ∈ 𝓑 → ∃ d ∈ 𝓓, ∀ l n, ∀ y ∉ l, R (y :: l) n → ∃ i, d i ∉ l ∧ R (d i :: l) n

/-! ### Terms -/

/-- A function whose value depends only on the length of the tuple and on the countable data, and
which is primitive recursive. -/
def Nm (g : List X → β → γ) : Prop := ∃ g' : ℕ × β → γ, Primrec g' ∧ ∀ l b, g l b = g' (l.length, b)

/-- A function whose values are tuples of named elements. -/
def Tm (d : ℕ → X) (f : List X → β → List X) : Prop :=
  ∃ p : ℕ × β → List (ℕ ⊕ ℕ), Primrec p ∧ ∀ l b, f l b = (p (l.length, b)).map (look d l)

namespace Nm

theorem len : Nm fun (l : List X) (_ : β) ↦ l.length := ⟨_, .fst, fun _ _ ↦ rfl⟩

theorem data {g : β → γ} (h : Primrec g) : Nm fun (_ : List X) b ↦ g b :=
  ⟨_, h.comp .snd, fun _ _ ↦ rfl⟩

theorem comp {f : γ → δ} (hf : Primrec f) {g : List X → β → γ} (hg : Nm g) :
    Nm fun l b ↦ f (g l b) :=
  let ⟨_, h, e⟩ := hg
  ⟨_, hf.comp h, fun l b ↦ congrArg f (e l b)⟩

theorem pair {f : List X → β → γ} {g : List X → β → δ} (hf : Nm f) (hg : Nm g) :
    Nm fun l b ↦ (f l b, g l b) :=
  let ⟨_, h, e⟩ := hf
  let ⟨_, h', e'⟩ := hg
  ⟨_, h.pair h', fun l b ↦ Prod.ext (e l b) (e' l b)⟩

theorem comp₂ {f : γ → δ → α} (hf : Primrec₂ f) {g : List X → β → γ} {g' : List X → β → δ}
    (hg : Nm g) (hg' : Nm g') : Nm fun l b ↦ f (g l b) (g' l b) :=
  comp (f := fun p : γ × δ ↦ f p.1 p.2) hf (hg.pair hg')

end Nm

namespace Tm

variable {d : ℕ → X} {f g : List X → β → List X}

theorem length (hf : Tm d f) : Nm fun l b ↦ (f l b).length :=
  let ⟨_, h, e⟩ := hf
  ⟨_, Primrec.list_length.comp h, fun l b ↦ by beta_reduce; rw [e, List.length_map]⟩

theorem length_of {𝓓 : Set (ℕ → X)} (_ : d ∈ 𝓓) (hf : Tm d f) : Nm fun l b ↦ (f l b).length :=
  hf.length

theorem self : Tm d fun l (_ : β) ↦ l :=
  ⟨fun p ↦ (List.range p.1).map .inl, Primrec.list_map (Primrec.list_range.comp .fst)
    (Primrec.sumInl.comp .snd), fun l b ↦ List.ext_getElem (by simp) fun i h _ ↦ by
      simp [look, h]⟩

theorem nil : Tm d fun _ (_ : β) ↦ [] := ⟨_, .const [], fun _ _ ↦ rfl⟩

theorem append (hf : Tm d f) (hg : Tm d g) : Tm d fun l b ↦ f l b ++ g l b :=
  let ⟨_, h, e⟩ := hf
  let ⟨_, h', e'⟩ := hg
  ⟨_, Primrec.list_append.comp h h', fun l b ↦ by beta_reduce; rw [e, e', List.map_append]⟩

theorem cons {e : List X → β → X} (he : Tm d fun l b ↦ [e l b]) (hg : Tm d g) :
    Tm d fun l b ↦ e l b :: g l b := he.append hg

theorem take (hf : Tm d f) {n : List X → β → ℕ} (hn : Nm n) :
    Tm d fun l b ↦ (f l b).take (n l b) :=
  let ⟨_, h, e⟩ := hf
  let ⟨_, h', e'⟩ := hn
  ⟨_, Primrec.list_take.comp h' h, fun l b ↦ by beta_reduce; rw [e, e', List.map_take]⟩

theorem drop (hf : Tm d f) {n : List X → β → ℕ} (hn : Nm n) :
    Tm d fun l b ↦ (f l b).drop (n l b) :=
  let ⟨_, h, e⟩ := hf
  let ⟨_, h', e'⟩ := hn
  ⟨_, Primrec.list_drop.comp h' h, fun l b ↦ by beta_reduce; rw [e, e', List.map_drop]⟩

/-- Naming elements of a tuple of named elements. -/
theorem look_look (l : List X) (p : List (ℕ ⊕ ℕ)) (s : ℕ ⊕ ℕ) :
    look d (p.map (look d l)) s = look d l (s.elim (fun i ↦ p.getD i (.inr 0)) .inr) := by
  rcases s with i | j
  · change (p.map (look d l)).getD i (look d l (.inr 0)) = _
    by_cases h : i < p.length <;> simp [h, look]
  · rfl

/-- A tuple which is described by a list of names. -/
theorem names {q : List X → β → List (ℕ ⊕ ℕ)} (hq : Nm q) (hf : Tm d f) :
    Tm d fun l b ↦ (q l b).map (look d (f l b)) := by
  obtain ⟨p, h, e⟩ := hf
  obtain ⟨q', h', e'⟩ := hq
  have h1 : Primrec fun y : (ℕ × β) × (ℕ ⊕ ℕ) ↦
      y.2.elim (fun i ↦ (p y.1).getD i (.inr 0)) (.inr : ℕ → ℕ ⊕ ℕ) :=
    (Primrec.sumCasesOn .snd
      ((Primrec.list_getD (.inr 0)).comp (h.comp (Primrec.fst.comp .fst)) .snd).to₂
      (Primrec.sumInr.comp .snd).to₂).of_eq fun ⟨x, s⟩ ↦ by cases s <;> rfl
  refine ⟨fun x ↦ (q' x).map fun s ↦ s.elim (fun i ↦ (p x).getD i (.inr 0)) .inr,
    Primrec.list_map h' h1.to₂, fun l b ↦ ?_⟩
  beta_reduce
  rw [e, e', List.map_map]
  exact List.map_congr_left fun s _ ↦ look_look l _ s

theorem look {s : List X → β → ℕ ⊕ ℕ} (hs : Nm s) (hf : Tm d f) :
    Tm d fun l b ↦ [look d (f l b) (s l b)] :=
  names (hs.comp₂ Primrec.list_cons (Nm.data (.const []))) hf

theorem getD {n : List X → β → ℕ} (hn : Nm n) (hf : Tm d f) :
    Tm d fun l b ↦ [(f l b).getD (n l b) (d 0)] := look (hn.comp Primrec.sumInl) hf

theorem const {n : List X → β → ℕ} (hn : Nm n) : Tm d fun l b ↦ [d (n l b)] :=
  look (hn.comp Primrec.sumInr) self

end Tm

/-! ### Tests with countable data -/

/-- The relation between tuples and elements of a countable type is a test. -/
def Bor (𝓑 : Set (List X → ℕ → Prop)) (R : List X → β → Prop) : Prop :=
  (fun l n ↦ ∃ b, decode n = some b ∧ R l b) ∈ 𝓑

/-- The relation between pairs of tuples and elements of a countable type is a test. -/
def Bor₂ (𝓑 : Set (List X → ℕ → Prop)) (Q : List X → List X → β → Prop) : Prop :=
  Bor 𝓑 fun l (p : ℕ × β) ↦ Q (l.take p.1) (l.drop p.1) p.2

namespace Bor

variable [LinearOrder X] {𝓑 : Set (List X → ℕ → Prop)} {𝓓 : Set (ℕ → X)} {d : ℕ → X}
  {R S : List X → β → Prop}

omit [LinearOrder X] in
theorem of_iff (h : Bor 𝓑 R) (e : ∀ l b, R l b ↔ S l b) : Bor 𝓑 S := by
  have : R = S := funext fun l ↦ funext fun b ↦ propext (e l b)
  exact this ▸ h

omit [LinearOrder X] in
private theorem nat_iff {R : List X → ℕ → Prop} : Bor 𝓑 R ↔ R ∈ 𝓑 := by
  unfold Bor
  simp

private theorem primNat (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {Q : ℕ → Prop} (hQ : PrimrecPred Q) :
    (fun (_ : List X) n ↦ Q n) ∈ 𝓑 := by
  obtain ⟨_, hQ⟩ := hQ
  have := h𝓑.comap (p := fun _ ↦ []) h𝓑.zero hd
    ((Primrec.cond hQ (.const 0) (.const 1)).comp .snd) (.const [])
  convert this using 3 with l n
  by_cases h : Q n <;> simp [h]

theorem comp (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {R : List X → γ → Prop} (hR : Bor 𝓑 R)
    {f : List X → β → List X} {g : List X → β → γ} (hf : Tm d f) (hg : Nm g) :
    Bor 𝓑 fun l b ↦ R (f l b) (g l b) := by
  obtain ⟨p, hp, ep⟩ := hf
  obtain ⟨g', hg', eg⟩ := hg
  have h1 := primNat h𝓑 hd (Q := fun n ↦ (decode n : Option β).isSome = true)
    ⟨inferInstance, by simpa using Primrec.option_isSome.comp Primrec.decode⟩
  have h2 := h𝓑.comap hR hd
    (f := fun x ↦ (decode x.2 : Option β).elim 0 fun b ↦ encode (g' (x.1, b)))
    (p := fun x ↦ (decode x.2 : Option β).elim [] fun b ↦ p (x.1, b))
    ((Primrec.option_casesOn (Primrec.decode.comp .snd) (.const 0) (Primrec.encode.comp
      (hg'.comp (.pair (Primrec.fst.comp .fst) .snd))).to₂).of_eq fun x ↦ by
        cases (decode x.2 : Option β) <;> rfl)
    ((Primrec.option_casesOn (Primrec.decode.comp .snd) (.const [])
      (hp.comp (.pair (Primrec.fst.comp .fst) .snd)).to₂).of_eq fun x ↦ by
        cases (decode x.2 : Option β) <;> rfl)
  have h3 := h𝓑.inter h1 h2
  unfold Bor
  convert h3 using 3 with l n
  cases h : (decode n : Option β) with
  | none => simp
  | some b => simp [ep, eg]

theorem prim (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {Q : γ → Prop} (hQ : PrimrecPred Q)
    {g : List X → β → γ} (hg : Nm g) : Bor 𝓑 fun l b ↦ Q (g l b) := by
  refine comp h𝓑 hd (R := fun _ c ↦ Q c) ?_ Tm.nil hg
  obtain ⟨_, hQ⟩ := hQ
  have := primNat h𝓑 hd
    (Q := fun n ↦ ((decode n : Option γ).elim false fun c ↦ decide (Q c)) = true)
    ⟨inferInstance, by
      simpa using (Primrec.option_casesOn Primrec.decode (.const false) (hQ.comp .snd).to₂).of_eq
        fun x ↦ by cases (decode x : Option γ) <;> rfl⟩
  unfold Bor
  convert this using 3 with l n
  cases h : (decode n : Option γ) <;> simp

theorem and (h𝓑 : TestClass 𝓑 𝓓) (h : Bor 𝓑 R) (h' : Bor 𝓑 S) :
    Bor 𝓑 fun l b ↦ R l b ∧ S l b := by
  have := h𝓑.inter h h'
  unfold Bor
  convert this using 3 with l n
  cases h : (decode n : Option β) <;> simp

theorem not (h𝓑 : TestClass 𝓑 𝓓) (h : Bor 𝓑 R) : Bor 𝓑 fun l b ↦ ¬ R l b := by
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  have := h𝓑.inter (primNat h𝓑 hd (Q := fun n ↦ (decode n : Option β).isSome = true)
    ⟨inferInstance, by simpa using Primrec.option_isSome.comp Primrec.decode⟩) (h𝓑.compl h)
  unfold Bor
  convert this using 3 with l n
  cases h : (decode n : Option β) <;> simp

theorem or (h𝓑 : TestClass 𝓑 𝓓) (h : Bor 𝓑 R) (h' : Bor 𝓑 S) : Bor 𝓑 fun l b ↦ R l b ∨ S l b :=
  (not h𝓑 (and h𝓑 (not h𝓑 h) (not h𝓑 h'))).of_iff fun _ _ ↦ by tauto

theorem imp (h𝓑 : TestClass 𝓑 𝓓) (h : Bor 𝓑 R) (h' : Bor 𝓑 S) :
    Bor 𝓑 fun l b ↦ R l b → S l b :=
  (not h𝓑 (and h𝓑 h (not h𝓑 h'))).of_iff fun _ _ ↦ by tauto

theorem iff (h𝓑 : TestClass 𝓑 𝓓) (h : Bor 𝓑 R) (h' : Bor 𝓑 S) :
    Bor 𝓑 fun l b ↦ (R l b ↔ S l b) :=
  (and h𝓑 (imp h𝓑 h h') (imp h𝓑 h' h)).of_iff fun _ _ ↦ by tauto

theorem ex (h𝓑 : TestClass 𝓑 𝓓) {P : List X → β → γ → Prop}
    (h : Bor 𝓑 fun l (p : β × γ) ↦ P l p.1 p.2) : Bor 𝓑 fun l b ↦ ∃ c, P l b c := by
  have := h𝓑.proj h
  unfold Bor
  convert this using 3 with l n
  simp only [decode_prod_val, Nat.unpair_pair, Option.bind_eq_some_iff, Option.map_eq_some_iff]
  constructor
  · rintro ⟨a, ha, b, hb⟩
    exact ⟨encode b, (a, b), ⟨a, ha, b, encodek b, rfl⟩, hb⟩
  · rintro ⟨m, _, ⟨a, ha, b, -, rfl⟩, hb⟩
    exact ⟨a, ha, b, hb⟩

theorem all (h𝓑 : TestClass 𝓑 𝓓) {P : List X → β → γ → Prop}
    (h : Bor 𝓑 fun l (p : β × γ) ↦ P l p.1 p.2) : Bor 𝓑 fun l b ↦ ∀ c, P l b c :=
  (not h𝓑 (ex h𝓑 (P := fun l b c ↦ ¬ P l b c) (not h𝓑 h))).of_iff fun _ _ ↦ by simp

/-- A quantifier over the finite tuples. -/
theorem exTuple (h𝓑 : TestClass 𝓑 𝓓) {P : List X → β → List X → Prop}
    (h : Bor 𝓑 fun l (p : ℕ × β) ↦ P (l.drop p.1) p.2 (l.take p.1)) :
    Bor 𝓑 fun l b ↦ ∃ z, P l b z := by
  have := h𝓑.tuple h
  unfold Bor
  convert this using 3 with l n
  simp only [decode_prod_val, Nat.unpair_pair, Option.bind_eq_some_iff, Option.map_eq_some_iff]
  constructor
  · rintro ⟨b, hb, z, hz⟩
    exact ⟨z, (z.length, b), ⟨z.length, rfl, b, hb, rfl⟩, by simpa using hz⟩
  · rintro ⟨z, _, ⟨_, h, b, hb, rfl⟩, hz⟩
    obtain rfl := Option.some.inj ((encodek z.length).symm.trans h)
    exact ⟨b, hb, z, by simpa using hz⟩

theorem allTuple (h𝓑 : TestClass 𝓑 𝓓) {P : List X → β → List X → Prop}
    (h : Bor 𝓑 fun l (p : ℕ × β) ↦ P (l.drop p.1) p.2 (l.take p.1)) :
    Bor 𝓑 fun l b ↦ ∀ z, P l b z :=
  (not h𝓑 (exTuple h𝓑 (P := fun l b z ↦ ¬ P l b z) (not h𝓑 h))).of_iff fun _ _ ↦ by simp

theorem comp₂ (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {Q : List X → List X → γ → Prop}
    (hQ : Bor₂ 𝓑 Q) {f f' : List X → β → List X} {g : List X → β → γ} (hf : Tm d f)
    (hf' : Tm d f') (hg : Nm g) : Bor 𝓑 fun l b ↦ Q (f l b) (f' l b) (g l b) :=
  (comp h𝓑 hd hQ (hf.append hf') (hf.length.pair hg)).of_iff fun l b ↦ by simp

theorem eq (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {f g : List X → β → γ} (hf : Nm f) (hg : Nm g) :
    Bor 𝓑 fun l b ↦ f l b = g l b := by
  classical
  exact prim h𝓑 hd (Q := fun p : γ × γ ↦ p.1 = p.2) Primrec.eq (hf.pair hg)

theorem lt (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {f g : List X → β → ℕ} (hf : Nm f) (hg : Nm g) :
    Bor 𝓑 fun l b ↦ f l b < g l b :=
  prim h𝓑 hd (Q := fun p : ℕ × ℕ ↦ p.1 < p.2) Primrec.nat_lt (hf.pair hg)

theorem le (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {f g : List X → β → ℕ} (hf : Nm f) (hg : Nm g) :
    Bor 𝓑 fun l b ↦ f l b ≤ g l b :=
  prim h𝓑 hd (Q := fun p : ℕ × ℕ ↦ p.1 ≤ p.2) Primrec.nat_le (hf.pair hg)

/-- Comparison of two named elements. -/
theorem ltX (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {e e' : List X → β → X}
    (he : Tm d fun l b ↦ [e l b]) (he' : Tm d fun l b ↦ [e' l b]) :
    Bor 𝓑 fun l b ↦ e l b < e' l b :=
  (comp h𝓑 hd (nat_iff.mpr h𝓑.lt) (he.append he') (Nm.data (.const 0))).of_iff fun l b ↦ by simp

theorem leX (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {e e' : List X → β → X}
    (he : Tm d fun l b ↦ [e l b]) (he' : Tm d fun l b ↦ [e' l b]) :
    Bor 𝓑 fun l b ↦ e l b ≤ e' l b := (not h𝓑 (ltX h𝓑 hd he' he)).of_iff fun _ _ ↦ not_lt

theorem eqX (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {e e' : List X → β → X}
    (he : Tm d fun l b ↦ [e l b]) (he' : Tm d fun l b ↦ [e' l b]) :
    Bor 𝓑 fun l b ↦ e l b = e' l b :=
  (and h𝓑 (leX h𝓑 hd he he') (leX h𝓑 hd he' he)).of_iff fun _ _ ↦ le_antisymm_iff.symm

/-- A property of all members of a tuple of named elements. -/
theorem allMem (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {f : List X → β → List X} (hf : Tm d f)
    {P : List X → β → X → Prop}
    (h : Bor 𝓑 fun l (p : β × ℕ) ↦ P l p.1 ((f l p.1).getD p.2 (d 0))) :
    Bor 𝓑 fun l b ↦ ∀ x ∈ f l b, P l b x := by
  refine (all h𝓑 (P := fun l b i ↦ i < (f l b).length → P l b ((f l b).getD i (d 0)))
    (imp h𝓑 (lt h𝓑 hd (Nm.data .snd) ?_) h)).of_iff fun l b ↦ ?_
  · obtain ⟨p, hp, e⟩ := hf.length
    exact ⟨_, hp.comp (.pair .fst (Primrec.fst.comp .snd)), fun l b ↦ e l b.1⟩
  · constructor
    · intro h x hx
      obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hx
      simpa [hi] using h i hi
    · intro h i hi
      simpa [hi] using h _ (List.getElem_mem hi)

theorem mem (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {f : List X → β → List X} (hf : Tm d f)
    {e : List X → β → X} (he : Tm d fun l b ↦ [e l b]) : Bor 𝓑 fun l b ↦ e l b ∈ f l b := by
  refine (not h𝓑 (allMem h𝓑 hd hf (P := fun l b x ↦ ¬ x = e l b)
    (not h𝓑 (eqX h𝓑 hd ?_ ?_)))).of_iff fun l b ↦ by simp
  · obtain ⟨p, hp, e⟩ := hf
    exact Tm.getD (Nm.data .snd) ⟨_, hp.comp (.pair .fst (Primrec.fst.comp .snd)),
      fun l b ↦ e l b.1⟩
  · obtain ⟨p, hp, e⟩ := he
    exact ⟨_, hp.comp (.pair .fst (Primrec.fst.comp .snd)), fun l b ↦ e l b.1⟩

theorem eqTuple (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {f g : List X → β → List X} (hf : Tm d f)
    (hg : Tm d g) : Bor 𝓑 fun l b ↦ f l b = g l b := by
  have h1 {f : List X → β → List X} (hf : Tm d f) :
      Tm d fun l (b : β × ℕ) ↦ [(f l b.1).getD b.2 (d 0)] := by
    obtain ⟨p, hp, e⟩ := hf
    exact Tm.getD (Nm.data .snd) ⟨_, hp.comp (.pair .fst (Primrec.fst.comp .snd)),
      fun l b ↦ e l b.1⟩
  refine (and h𝓑 (eq h𝓑 hd hf.length hg.length) (all h𝓑
    (P := fun l b i ↦ (f l b).getD i (d 0) = (g l b).getD i (d 0))
    (eqX h𝓑 hd (h1 hf) (h1 hg)))).of_iff fun l b ↦ ⟨fun ⟨h, h'⟩ ↦ ?_, fun h ↦ by simp [h]⟩
  refine List.ext_getElem h fun i hi hi' ↦ ?_
  simpa [hi, hi'] using h' i

/-- A property of all members of a list of countable data. -/
theorem allIn (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) {f : List X → β → List γ} (hf : Nm f)
    {P : List X → β → γ → Prop} (h : Bor 𝓑 fun l (p : β × γ) ↦ P l p.1 p.2) :
    Bor 𝓑 fun l b ↦ ∀ x ∈ f l b, P l b x := by
  obtain ⟨p, hp, e⟩ := hf
  have h1 : Nm fun l (b : (β × ℕ) × γ) ↦ (f l b.1.1)[b.1.2]? :=
    ⟨_, Primrec.list_getElem?.comp (hp.comp (.pair .fst (Primrec.fst.comp (Primrec.fst.comp .snd))))
      (Primrec.snd.comp (Primrec.fst.comp .snd)), fun l b ↦ by beta_reduce; rw [e]⟩
  refine (all h𝓑 (P := fun l b i ↦ ∀ c, (f l b)[i]? = some c → P l b c)
    (all h𝓑 (P := fun l (b : β × ℕ) c ↦ (f l b.1)[b.2]? = some c → P l b.1 c)
    (imp h𝓑 (eq h𝓑 hd h1 (Nm.data (Primrec.option_some.comp .snd)))
      (comp h𝓑 hd h Tm.self (Nm.data (.pair (Primrec.fst.comp .fst) .snd)))))).of_iff
    fun l b ↦ ?_
  constructor
  · intro h x hx
    obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hx
    exact h i _ (List.getElem?_eq_getElem hi)
  · exact fun h i c hc ↦ h c (List.mem_of_getElem? hc)

/-- **The section property** for tests with countable data. -/
theorem sect (h𝓑 : TestClass 𝓑 𝓓) (hR : Bor 𝓑 R) :
    ∃ d ∈ 𝓓, ∀ l b, ∀ y ∉ l, R (y :: l) b → ∃ i, d i ∉ l ∧ R (d i :: l) b := by
  obtain ⟨d, hd, h⟩ := h𝓑.sect hR
  refine ⟨d, hd, fun l b y hy hb ↦ ?_⟩
  obtain ⟨i, hi, b', hb', h'⟩ := h l (encode b) y hy ⟨b, encodek b, hb⟩
  obtain rfl := Option.some.inj ((encodek b).symm.trans hb')
  exact ⟨i, hi, h'⟩

end Bor

/-- Prove that a relation is a test, that a function has named values, or that a function is
primitive recursive, from the shape of the expression. The arguments are the closure properties of
the class, the membership of the sequence, and known facts of these kinds. -/
syntax "tests " ident ident ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| tests $h:ident $hd:ident) => `(tactic| tests $h:ident $hd:ident [])
| `(tactic| tests $h:ident $hd:ident [$hs,*]) => do
  let alts ← hs.getElems.mapM fun t ↦ `(tactic| first
    | with_reducible exact $t
    | with_reducible refine Primrec.comp $t ?_
    | with_reducible refine Primrec₂.comp $t ?_ ?_
    | with_reducible refine Nm.comp $t ?_
    | with_reducible refine Nm.comp₂ $t ?_ ?_
    | with_reducible refine Bor.comp $h $hd $t ?_ ?_
    | with_reducible refine Bor.comp₂ $h $hd $t ?_ ?_ ?_)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| repeat' ((try beta_reduce); first
    | with_reducible exact Primrec.id
    | with_reducible exact Primrec.fst
    | with_reducible exact Primrec.snd
    | with_reducible exact Primrec.const _
    | ($user:tactic)
    | with_reducible refine Primrec.fst.comp ?_
    | with_reducible refine Primrec.snd.comp ?_
    | with_reducible refine Primrec.pair ?_ ?_
    | with_reducible refine Primrec.encode.comp ?_
    | with_reducible refine Primrec.list_append.comp ?_ ?_
    | with_reducible refine Primrec.list_cons.comp ?_ ?_
    | with_reducible refine Primrec.list_length.comp ?_
    | with_reducible refine Primrec.list_take.comp ?_ ?_
    | with_reducible refine Primrec.list_drop.comp ?_ ?_
    | with_reducible refine Primrec.succ.comp ?_
    | with_reducible refine Primrec.nat_add.comp ?_ ?_
    | with_reducible refine Primrec.sumInl.comp ?_
    | with_reducible refine Primrec.sumInr.comp ?_
    | with_reducible exact Nm.len
    | with_reducible refine Nm.data ?_
    | with_reducible refine Tm.length_of $hd ?_
    | with_reducible refine Nm.pair ?_ ?_
    | with_reducible refine Nm.comp Primrec.fst ?_
    | with_reducible refine Nm.comp Primrec.snd ?_
    | with_reducible refine Nm.comp Primrec.encode ?_
    | with_reducible refine Nm.comp Primrec.succ ?_
    | with_reducible refine Nm.comp Primrec.list_length ?_
    | with_reducible refine Nm.comp Primrec.sumInl ?_
    | with_reducible refine Nm.comp Primrec.sumInr ?_
    | with_reducible refine Nm.comp₂ Primrec.nat_add ?_ ?_
    | with_reducible refine Nm.comp₂ Primrec.list_append ?_ ?_
    | with_reducible refine Nm.comp₂ Primrec.list_cons ?_ ?_
    | with_reducible exact Tm.self
    | with_reducible exact Tm.nil
    | with_reducible refine Tm.look ?_ ?_
    | with_reducible refine Tm.getD ?_ ?_
    | with_reducible refine Tm.const ?_
    | with_reducible refine Tm.names ?_ ?_
    | with_reducible refine Tm.take ?_ ?_
    | with_reducible refine Tm.drop ?_ ?_
    | with_reducible refine Tm.append ?_ ?_
    | with_reducible refine Tm.cons ?_ ?_
    | with_reducible refine Bor.and $h ?_ ?_
    | with_reducible refine Bor.or $h ?_ ?_
    | with_reducible refine Bor.not $h ?_
    | with_reducible refine Bor.iff $h ?_ ?_
    | with_reducible refine Bor.exTuple $h ?_
    | with_reducible refine Bor.allTuple $h ?_
    | with_reducible refine Bor.allMem $h $hd ?_ ?_
    | with_reducible refine Bor.allIn $h $hd ?_ ?_
    | with_reducible refine Bor.ex $h ?_
    | with_reducible refine Bor.all $h ?_
    | with_reducible refine Bor.eqX $h $hd ?_ ?_
    | with_reducible refine Bor.leX $h $hd ?_ ?_
    | with_reducible refine Bor.ltX $h $hd ?_ ?_
    | with_reducible refine Bor.eqTuple $h $hd ?_ ?_
    | with_reducible refine Bor.eq $h $hd ?_ ?_
    | with_reducible refine Bor.le $h $hd ?_ ?_
    | with_reducible refine Bor.lt $h $hd ?_ ?_
    | with_reducible refine Bor.mem $h $hd ?_ ?_
    | with_reducible refine Bor.imp $h ?_ ?_))

end TopologyByExample.EightModels.Trees
