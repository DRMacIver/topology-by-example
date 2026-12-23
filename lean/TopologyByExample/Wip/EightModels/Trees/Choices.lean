/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.TestClass

/-!
# Borel choices for an ultrafilter with parameters

Let countably many families of subsets of `ω` with parameters from a set `X` be given by tests, and
suppose that any finitely many members, with arbitrary parameters, have a common element. Let
further families be given. Then for all tuples of a bounded length we can decide, by a test, whether
the set given by the tuple or its complement is added, so that any finitely many of the resulting
sets still have a common element. So an ultrafilter can be constructed in such a way that its values
on families with parameters are given by tests.

For the parameters outside a countable set `D` the decision is the limit of the decisions for
parameters in `D`, with respect to auxiliary families of subsets of `D`, to which the lemma applies
with a smaller number of parameters.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.EightModels.Trees

open Encodable

variable {X : Type*} [LinearOrder X] {𝓑 : Set (List X → ℕ → Prop)} {𝓓 : Set (ℕ → X)} {d : ℕ → X}

/-- Any finitely many of the sets given by the relation have a common element. -/
@[expose] def Cons {β : Type*} (R : List X → β × ℕ → Prop) : Prop :=
  ∀ s : List (List X × β), ∃ k, ∀ p ∈ s, R p.1 (p.2, k)

omit [LinearOrder X] in
/-- Every tuple of members of `w` is described by names of places of `w`, and this description is
compatible with maps. -/
theorem exists_names {w l : List X} (h : ∀ x ∈ l, x ∈ w) :
    ∃ c : List (ℕ ⊕ ℕ), ∀ (d : ℕ → X) (φ : X → X), c.map (look d (w.map φ)) = l.map φ := by
  classical
  refine ⟨l.map fun x ↦ .inl (w.idxOf x), fun d φ ↦ ?_⟩
  rw [List.map_map]
  refine List.map_congr_left fun x hx ↦ ?_
  have := List.idxOf_lt_length_iff.mpr (h x hx)
  simp [look, this]

omit [LinearOrder X] in
/-- The same for finitely many tuples with data. -/
theorem exists_names_list {β : Type*} {w : List X} {s : List (List X × β)}
    (h : ∀ p ∈ s, ∀ x ∈ p.1, x ∈ w) : ∃ q : List (List (ℕ ⊕ ℕ) × β), ∀ (d : ℕ → X) (φ : X → X),
      q.map (fun p ↦ (p.1.map (look d (w.map φ)), p.2)) = s.map fun p ↦ (p.1.map φ, p.2) := by
  choose f hf using fun p : {p // p ∈ s} ↦ exists_names (h p.val p.property)
  refine ⟨s.attach.map fun p ↦ (f p, p.val.2), fun d φ ↦ ?_⟩
  rw [List.map_map]
  refine (List.map_congr_left (g := fun p : {p // p ∈ s} ↦ (p.val.1.map φ, p.val.2))
    fun p _ ↦ congrArg (·, p.val.2) (hf p d φ)).trans ?_
  conv_rhs => rw [← List.attach_map_subtype_val s, List.map_map]
  rfl

/-! ### Families without parameters -/

section Zero

variable {β γ : Type} [Primcodable β] [Primcodable γ] {R : List X → List X → β × ℕ → Prop}
  {P : List X → γ × ℕ → Prop}

/-- The first decisions are compatible with the given sets. -/
private def Ok (d : ℕ → X) (R : List X → List X → β × ℕ → Prop) (P : List X → γ × ℕ → Prop)
    (a : List X) (σ : List Bool) : Prop :=
  ∀ (w : List X) (q : List (List (ℕ ⊕ ℕ) × β)), ∃ k : ℕ,
    (∀ p ∈ q, R a (p.1.map (look d w)) (p.2, k)) ∧
      ∀ e : γ, encode e < σ.length → (P a (e, k) ↔ σ.getD (encode e) false = true)

omit [LinearOrder X] [Primcodable β] in
private theorem ok_iff {a : List X} {σ : List Bool} : Ok d R P a σ ↔
    ∀ s : List (List X × β), ∃ k : ℕ, (∀ p ∈ s, R a p.1 (p.2, k)) ∧
      ∀ e : γ, encode e < σ.length → (P a (e, k) ↔ σ.getD (encode e) false = true) := by
  constructor
  · intro h s
    obtain ⟨q, hq⟩ := exists_names_list (w := s.flatMap Prod.fst) (s := s)
      fun p hp x hx ↦ List.mem_flatMap.mpr ⟨p, hp, hx⟩
    obtain ⟨k, hk, hk'⟩ := h (s.flatMap Prod.fst) q
    have := hq d id
    simp only [List.map_id, List.map_id_fun', id] at this
    exact ⟨k, this ▸ List.forall_mem_map.mpr hk, hk'⟩
  · intro h w q
    obtain ⟨k, hk, hk'⟩ := h (q.map fun p ↦ (p.1.map (look d w), p.2))
    exact ⟨k, List.forall_mem_map.mp hk, hk'⟩

omit [LinearOrder X] [Primcodable β] in
private theorem ok_succ {a : List X} {σ : List Bool} (h : Ok d R P a σ) :
    Ok d R P a (σ ++ [true]) ∨ Ok d R P a (σ ++ [false]) := by
  simp only [ok_iff] at *
  by_contra! hc
  obtain ⟨⟨s, hs⟩, t, ht⟩ := hc
  obtain ⟨k, hk, hkσ⟩ := h (s ++ t)
  obtain ⟨e, he, hs⟩ := hs k fun p hp ↦ hk p (List.mem_append_left _ hp)
  obtain ⟨e', he', ht⟩ := ht k fun p hp ↦ hk p (List.mem_append_right _ hp)
  simp only [List.length_append, List.length_singleton] at he he'
  have key {b : Bool} {e : γ} (he : encode e < σ.length + 1)
      (hs : ¬ (P a (e, k) ↔ (σ ++ [b]).getD (encode e) false = true)) :
      encode e = σ.length ∧ ¬ (P a (e, k) ↔ b = true) := by
    rcases Nat.lt_succ_iff_lt_or_eq.mp he with h | h
    · refine (hs ?_).elim
      rw [hkσ e h]
      simp [h, List.getElem?_append_left]
    · exact ⟨h, by simpa [h] using hs⟩
  obtain ⟨h1, h2⟩ := key (b := true) he (by tauto)
  obtain ⟨h1', h2'⟩ := key (b := false) he' (by tauto)
  obtain rfl := encode_injective (h1.trans h1'.symm)
  tauto

/-- The decisions are made in order, and are positive when this is possible. -/
private def Good (d : ℕ → X) (R : List X → List X → β × ℕ → Prop) (P : List X → γ × ℕ → Prop)
    (a : List X) (σ : List Bool) : Prop :=
  ∀ i < σ.length, σ.getD i false = true ↔ Ok d R P a (σ.take i ++ [true])

omit [LinearOrder X] [Primcodable β] in
private theorem Good.take_eq {a : List X} {σ τ : List Bool} (hσ : Good d R P a σ)
    (hτ : Good d R P a τ) {i : ℕ} (h : i ≤ σ.length) (h' : i ≤ τ.length) :
    σ.take i = τ.take i := by
  induction i with
  | zero => simp
  | succ i ih =>
    have h1 := hσ i h
    rw [ih (by omega) (by omega), ← hτ i h'] at h1
    rw [List.take_add_one, List.take_add_one, ih (by omega) (by omega)]
    congr 2
    simp only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (show i < σ.length from h),
      List.getElem?_eq_getElem (show i < τ.length from h'), Option.getD_some] at h1 ⊢
    exact congrArg some (Bool.eq_iff_iff.mpr h1)

omit [LinearOrder X] [Primcodable β] in
private theorem exists_good {a : List X} (h : Cons (R a)) (n : ℕ) :
    ∃ σ : List Bool, σ.length = n ∧ Good d R P a σ ∧ Ok d R P a σ := by
  classical
  induction n with
  | zero =>
    refine ⟨[], rfl, fun i hi ↦ (Nat.not_lt_zero _ hi).elim, ok_iff.mpr fun s ↦ ?_⟩
    obtain ⟨k, hk⟩ := h s
    exact ⟨k, hk, fun e he ↦ (Nat.not_lt_zero _ he).elim⟩
  | succ n ih =>
    obtain ⟨σ, rfl, hσ, hok⟩ := ih
    refine ⟨σ ++ [decide (Ok d R P a (σ ++ [true]))], by simp, fun i hi ↦ ?_, ?_⟩
    · simp only [List.length_append, List.length_singleton] at hi
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
      · rw [List.take_append_of_le_length h.le, ← hσ i h]
        simp [h, List.getElem?_append_left]
      · simp
    · by_cases h : Ok d R P a (σ ++ [true])
      · simp [h]
      · simpa [h] using (ok_succ hok).resolve_left h

/-- **The choice for families without parameters**, uniformly in outer parameters `a`. -/
theorem exists_choice_zero (h𝓑 : TestClass 𝓑 𝓓) (hR : Bor₂ 𝓑 R) (hP : Bor 𝓑 P)
    (hc : ∀ a, Cons (R a)) : ∃ v : List X → γ → Prop, Bor 𝓑 v ∧
      ∀ (a : List X) (s : List (List X × β)) (t : List γ), ∃ k, (∀ p ∈ s, R a p.1 (p.2, k)) ∧
        ∀ e ∈ t, (P a (e, k) ↔ v a e) := by
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  have hg := Primrec.list_getD false
  have ht : Primrec₂ fun (σ : List Bool) i ↦ σ.take i := Primrec.list_take.swap
  have hok : Bor 𝓑 (Ok d R P) := by
    unfold Ok
    tests h𝓑 hd [hR, hP, hg]
  refine ⟨fun a e ↦ ∃ σ : List Bool, σ.length = encode e + 1 ∧
    (∀ i, i < σ.length → (σ.getD i false = true ↔ Ok d R P a (σ.take i ++ [true]))) ∧
    σ.getD (encode e) false = true, ?_, fun a s t ↦ ?_⟩
  · tests h𝓑 hd [hok, hg, ht]
  · obtain ⟨N, hN⟩ : ∃ N, ∀ e ∈ t, encode e < N := by
      induction t with
      | nil => exact ⟨0, fun _ h ↦ (List.not_mem_nil h).elim⟩
      | cons e t ih =>
        obtain ⟨N, hN⟩ := ih
        refine ⟨max N (encode e + 1), fun e' he' ↦ ?_⟩
        rcases List.mem_cons.mp he' with rfl | he'
        · exact lt_max_of_lt_right (Nat.lt_succ_self _)
        · exact lt_max_of_lt_left (hN e' he')
    obtain ⟨σ, hl, hσ, hok⟩ := exists_good (d := d) (P := P) (hc a) N
    obtain ⟨k, hk, hk'⟩ := ok_iff.mp hok s
    refine ⟨k, hk, fun e he ↦ ?_⟩
    have hle : encode e < σ.length := hl.symm ▸ hN e he
    rw [hk' e hle]
    have h1 {τ : List Bool} (hτ : τ.length = encode e + 1) (h : Good d R P a τ) :
        τ.getD (encode e) false = σ.getD (encode e) false := by
      have := congrArg (·.getD (encode e) false)
        (h.take_eq hσ (i := encode e + 1) hτ.ge hle)
      simpa [List.getElem?_take] using this
    constructor
    · intro h
      have hlen : (σ.take (encode e + 1)).length = encode e + 1 := by simp; omega
      have hgood : Good d R P a (σ.take (encode e + 1)) := fun i hi ↦ by
        rw [hlen] at hi
        rw [List.take_take, min_eq_left hi.le, ← hσ i (by omega)]
        simp [hi]
      exact ⟨_, hlen, hgood, (h1 hlen hgood).trans h⟩
    · rintro ⟨τ, hτ, hgood, h⟩
      exact (h1 hτ hgood).symm.trans h

end Zero

end TopologyByExample.EightModels.Trees
