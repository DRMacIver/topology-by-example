/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.ChoiceStep
public import TopologyByExample.Wip.EightModels.Trees.ListRequest

/-!
# Systems of requests

A system is a countable family of subsets of `ω`, each with a finite tuple of elements of `X` as a
parameter, which is given by a test. It is directed if its sets are nonempty and any two of them
contain a third. We consider the extensions of directed systems by new requests: every family of
sets with parameters can be decided; for a bounded array whose values are decided there is one
narrow list for all parameters; and the systems of a countable chain have a common extension.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.EightModels.Trees

open Encodable

variable {X : Type*} {R R' A : List X → ℕ × ℕ → Prop}

/-- Every set of the system is nonempty, and any two sets contain a third set of the system. -/
@[expose] def Dir (R : List X → ℕ × ℕ → Prop) : Prop :=
  (∀ l n, ∃ k, R l (n, k)) ∧ ∀ l n l' n', ∃ l'' n'', ∀ k, R l'' (n'', k) →
    R l (n, k) ∧ R l' (n', k)

/-- Every set of the system `R` contains a set of the system `R'`. -/
@[expose] def Ext (R' R : List X → ℕ × ℕ → Prop) : Prop :=
  ∀ l n, ∃ l' n', ∀ k, R' l' (n', k) → R l (n, k)

/-- The system contains a subset of the set with the parameters `l` and `n`. -/
@[expose] def Frc (R A : List X → ℕ × ℕ → Prop) (l : List X) (n : ℕ) : Prop :=
  ∃ l' n', ∀ k, R l' (n', k) → A l (n, k)

/-- The system decides all sets of the family `A`. -/
@[expose] def Dec (R A : List X → ℕ × ℕ → Prop) : Prop :=
  ∀ l n, Frc R A l n ∨ Frc R (fun l p ↦ ¬ A l p) l n

theorem Ext.refl (R : List X → ℕ × ℕ → Prop) : Ext R R := fun l n ↦ ⟨l, n, fun _ h ↦ h⟩

theorem Ext.trans {R'' : List X → ℕ × ℕ → Prop} (h : Ext R'' R') (h' : Ext R' R) : Ext R'' R :=
  fun l n ↦
    let ⟨l', n', h'⟩ := h' l n
    let ⟨l'', n'', h⟩ := h l' n'
    ⟨l'', n'', fun k hk ↦ h' k (h k hk)⟩

theorem Frc.ext {l : List X} {n : ℕ} (h : Frc R A l n) (h' : Ext R' R) : Frc R' A l n :=
  let ⟨l₁, n₁, h⟩ := h
  let ⟨l₂, n₂, h'⟩ := h' l₁ n₁
  ⟨l₂, n₂, fun k hk ↦ h k (h' k hk)⟩

theorem Dec.ext (h : Dec R A) (h' : Ext R' R) : Dec R' A := fun l n ↦
  (h l n).imp (·.ext h') (·.ext h')

theorem Dir.common (h : Dir R) {l l' : List X} {n n' : ℕ} {A A' : List X → ℕ × ℕ → Prop}
    (hA : Frc R A l n) (hA' : Frc R A' l' n') : ∃ k, A l (n, k) ∧ A' l' (n', k) :=
  let ⟨l₁, n₁, h₁⟩ := hA
  let ⟨l₂, n₂, h₂⟩ := hA'
  let ⟨l₃, n₃, h₃⟩ := h.2 l₁ n₁ l₂ n₂
  let ⟨k, hk⟩ := h.1 l₃ n₃
  ⟨k, h₁ k (h₃ k hk).1, h₂ k (h₃ k hk).2⟩

theorem Dir.exists_le (h : Dir R) (s : List (List X × ℕ)) : ∃ l n, ∀ k, R l (n, k) →
    ∀ p ∈ s, R p.1 (p.2, k) := by
  induction s with
  | nil => exact ⟨[], 0, by simp⟩
  | cons p s ih =>
    obtain ⟨l, n, ih⟩ := ih
    obtain ⟨l', n', h'⟩ := h.2 p.1 p.2 l n
    exact ⟨l', n', fun k hk ↦ List.forall_mem_cons.mpr ⟨(h' k hk).1, ih k (h' k hk).2⟩⟩

theorem Dir.cons (h : Dir R) : Cons R := fun s ↦
  let ⟨l, n, h'⟩ := h.exists_le s
  let ⟨k, hk⟩ := h.1 l n
  ⟨k, h' k hk⟩

variable [LinearOrder X] {𝓑 : Set (List X → ℕ → Prop)} {𝓓 : Set (ℕ → X)}

/-- The forced sets of a family form a test. -/
theorem bor_frc (h𝓑 : TestClass 𝓑 𝓓) (hR : Bor 𝓑 R) (hA : Bor 𝓑 A) : Bor 𝓑 (Frc R A) := by
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  unfold Frc
  tests h𝓑 hd [hR, hA]

/-- **Directed systems.** A family with the finite intersection property is contained in a directed
system. -/
theorem exists_dir (h𝓑 : TestClass 𝓑 𝓓) {β : Type} [Primcodable β] {R : List X → β × ℕ → Prop}
    (hR : Bor 𝓑 R) (hc : Cons R) : ∃ R' : List X → ℕ × ℕ → Prop, Bor 𝓑 R' ∧ Dir R' ∧
      ∀ l b, ∃ l' n', ∀ k, R' l' (n', k) → R l (b, k) := by
  classical
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  let c (n : ℕ) : List (List (ℕ ⊕ ℕ) × β) := (decode n).getD []
  have hcp : Primrec c := Primrec.option_getD.comp Primrec.decode (.const _)
  let R' (w : List X) (p : ℕ × ℕ) : Prop := ∀ q ∈ c p.1, R (q.1.map (look d w)) (q.2, p.2)
  have key (s : List (List X × β)) : ∃ w n, ∀ k, R' w (n, k) ↔ ∀ p ∈ s, R p.1 (p.2, k) := by
    obtain ⟨q, hq⟩ := exists_names_list (w := s.flatMap Prod.fst) (s := s)
      fun p hp x hx ↦ List.mem_flatMap.mpr ⟨p, hp, hx⟩
    replace hq := hq d id
    simp only [List.map_id, List.map_id_fun', id] at hq
    refine ⟨s.flatMap Prod.fst, encode q, fun k ↦ ?_⟩
    conv_rhs => rw [← hq, List.forall_mem_map]
    simp [R', c]
  refine ⟨R', by tests h𝓑 hd [hR, hcp], ⟨fun w n ↦ ?_, fun w n w' n' ↦ ?_⟩, fun l b ↦ ?_⟩
  · obtain ⟨k, hk⟩ := hc ((c n).map fun q ↦ (q.1.map (look d w), q.2))
    exact ⟨k, List.forall_mem_map.mp hk⟩
  · obtain ⟨w'', n'', h⟩ := key (((c n).map fun q ↦ (q.1.map (look d w), q.2)) ++
      (c n').map fun q ↦ (q.1.map (look d w'), q.2))
    refine ⟨w'', n'', fun k hk ↦ ?_⟩
    have := (h k).mp hk
    rw [List.forall_mem_append, List.forall_mem_map, List.forall_mem_map] at this
    exact this
  · obtain ⟨w, n, h⟩ := key [(l, b)]
    exact ⟨w, n, fun k hk ↦ (h k).mp hk (l, b) (by simp)⟩

/-- **Decisions.** A directed system has an extension which decides a given family. -/
theorem exists_dec (h𝓑 : TestClass 𝓑 𝓓) (hR : Bor 𝓑 R) (hD : Dir R) (hA : Bor 𝓑 A) {m : ℕ}
    (hm : ∀ l p, A l p → l.length ≤ m) :
    ∃ R' : List X → ℕ × ℕ → Prop, Bor 𝓑 R' ∧ Dir R' ∧ Ext R' R ∧ Dec R' A := by
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  obtain ⟨v, hv, h⟩ := choosable h𝓑 m (fun _ l p ↦ R l p) (fun _ l p ↦ A l p)
    (by unfold Bor₂; tests h𝓑 hd [hR]) (by unfold Bor₂; tests h𝓑 hd [hA]) fun _ ↦ hD.cons
  have hv' : Bor 𝓑 fun l (n : ℕ) ↦ v [] l n :=
    Bor.comp₂ h𝓑 hd hv Tm.nil Tm.self (Nm.data .id)
  let S (l : List X) (p : (ℕ ⊕ ℕ) × ℕ) : Prop := (∀ n, p.1 = .inl n → R l (n, p.2)) ∧
    ∀ n, p.1 = .inr n → l.length ≤ m → (A l (n, p.2) ↔ v [] l n)
  have hS : Bor 𝓑 S := by tests h𝓑 hd [hR, hA, hv']
  obtain ⟨R', hR', hD', he⟩ := exists_dir h𝓑 hS fun s ↦ by
    obtain ⟨k, hk, hk'⟩ := h [] (s.flatMap fun p ↦ p.2.elim (fun n ↦ [(p.1, n)]) fun _ ↦ [])
      ((s.filter fun p ↦ p.1.length ≤ m).flatMap fun p ↦ p.2.elim (fun _ ↦ []) fun n ↦ [(p.1, n)])
      fun p hp ↦ by
        obtain ⟨q, hq, hp⟩ := List.mem_flatMap.mp hp
        have := (List.mem_filter.mp hq).2
        rcases q with ⟨l, n | n⟩ <;> simp_all
    refine ⟨k, fun p hp ↦ ⟨fun n hn ↦ hk (p.1, n) ?_, fun n hn hl ↦ hk' (p.1, n) ?_⟩⟩
    · have hn : p.2 = .inl n := hn
      exact List.mem_flatMap.mpr ⟨p, hp, by simp [hn]⟩
    · have hn : p.2 = .inr n := hn
      exact List.mem_flatMap.mpr ⟨p, List.mem_filter.mpr ⟨hp, by simpa using hl⟩, by simp [hn]⟩
  refine ⟨R', hR', hD', fun l n ↦ ?_, fun l n ↦ ?_⟩
  · obtain ⟨l', n', h'⟩ := he l (.inl n)
    exact ⟨l', n', fun k hk ↦ (h' k hk).1 n rfl⟩
  · obtain ⟨l', n', h'⟩ := he l (.inr n)
    by_cases hl : l.length ≤ m
    · by_cases hv : v [] l n
      · exact .inl ⟨l', n', fun k hk ↦ ((h' k hk).2 n rfl hl).mpr hv⟩
      · exact .inr ⟨l', n', fun k hk ↦ mt ((h' k hk).2 n rfl hl).mp hv⟩
    · exact .inr ⟨[], 0, fun k _ h ↦ hl (hm _ _ h)⟩

/-- **Countable chains.** The systems of a countable chain of directed systems have a common
directed extension. -/
theorem exists_join (h𝓑 : TestClass 𝓑 𝓓) {T : ℕ → List X → ℕ × ℕ → Prop}
    (hT : Bor 𝓑 fun l (p : (ℕ × ℕ) × ℕ) ↦ T p.1.1 l (p.1.2, p.2)) (hD : ∀ i, Dir (T i))
    (hc : ∀ i j, Ext (T j) (T i) ∨ Ext (T i) (T j)) :
    ∃ R' : List X → ℕ × ℕ → Prop, Bor 𝓑 R' ∧ Dir R' ∧ ∀ i, Ext R' (T i) := by
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  have hu : Primrec fun p : ℕ × ℕ ↦ (p.1.unpair, p.2) :=
    .pair (Primrec.unpair.comp .fst) .snd
  have hcom (i j : ℕ) : ∃ e, Ext (T e) (T i) ∧ Ext (T e) (T j) :=
    (hc i j).elim (fun h ↦ ⟨j, h, .refl _⟩) fun h ↦ ⟨i, .refl _, h⟩
  refine ⟨fun l p ↦ T p.1.unpair.1 l (p.1.unpair.2, p.2), Bor.comp h𝓑 hd hT Tm.self (Nm.data hu),
    ⟨fun l n ↦ (hD n.unpair.1).1 l n.unpair.2, fun l n l' n' ↦ ?_⟩,
    fun i l n ↦ ⟨l, Nat.pair i n, by simp⟩⟩
  obtain ⟨e, h, h'⟩ := hcom n.unpair.1 n'.unpair.1
  obtain ⟨l₁, n₁, h⟩ := h l n.unpair.2
  obtain ⟨l₂, n₂, h'⟩ := h' l' n'.unpair.2
  obtain ⟨l₃, n₃, h₃⟩ := (hD e).2 l₁ n₁ l₂ n₂
  refine ⟨l₃, Nat.pair e n₃, fun k hk ↦ ?_⟩
  simp only [Nat.unpair_pair] at hk
  exact ⟨h k (h₃ k hk).1, h' k (h₃ k hk).2⟩

/-- The requests for a list, together with the old requests. -/
private def Req' (R A F : List X → ℕ × ℕ → Prop) (S : ℕ → ℕ → Prop) (B Q : ℕ → ℕ) (l : List X)
    (p : Option ℕ × ℕ) : Prop :=
  (∀ n, p.1 = some n → R l (n, p.2)) ∧ (p.1 = none → ∀ j e, A l (Nat.pair j e, p.2) →
    F l (j, e) ∨ ∃ c, S j c ∧ ∃ i, i < Q j * Q j ∧ c / B j ^ i % B j = e)

private theorem bor_req' (h𝓑 : TestClass 𝓑 𝓓) (hR : Bor 𝓑 R) (hA : Bor 𝓑 A)
    {F : List X → ℕ × ℕ → Prop} (hF : Bor 𝓑 F) {S : ℕ → ℕ → Prop}
    (hS : Bor 𝓑 fun (_ : List X) (p : ℕ × ℕ) ↦ S p.1 p.2) {B Q : ℕ → ℕ} (hB : Primrec B)
    (hQ : Primrec Q) : Bor 𝓑 (Req' R A F S B Q) := by
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  have hp : Primrec₂ Nat.pair := Primrec₂.natPair
  have hpow : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow
  obtain ⟨W, hW, hWb⟩ : ∃ W : List X → ℕ × ℕ → Prop, (∀ j e, S j e ↔ W [] (j, e)) ∧ Bor 𝓑 W :=
    ⟨_, fun _ _ ↦ Iff.rfl, hS⟩
  have h₁ : Bor 𝓑 fun (_ : List X) (p : ℕ × ℕ) ↦
      ∃ c, S p.1 c ∧ ∃ i, i < Q p.1 * Q p.1 ∧ c / B p.1 ^ i % B p.1 = p.2 := by
    simp only [hW]
    tests h𝓑 hd [hWb, hB, hQ, hpow, Primrec.nat_mul, Primrec.nat_div, Primrec.nat_mod]
  obtain ⟨G, hG, hGb⟩ : ∃ G : List X → ℕ × ℕ → Prop, (∀ j e, (∃ c, S j c ∧
      ∃ i, i < Q j * Q j ∧ c / B j ^ i % B j = e) ↔ G [] (j, e)) ∧ Bor 𝓑 G :=
    ⟨_, fun _ _ ↦ Iff.rfl, h₁⟩
  unfold Req'
  simp only [hG]
  tests h𝓑 hd [hR, hA, hF, hGb, hp, Primrec.option_some]

/-- **Lists.** Let `A` be the graph of a bounded array whose values are decided by the system. Then
there is one list for all parameters such that the system can be extended by the sets on which every
value is the limit or belongs to the list. -/
theorem exists_dir_list (h𝓑 : TestClass 𝓑 𝓓) (hR : Bor 𝓑 R) (hD : Dir R) (hA : Bor 𝓑 A)
    (hAR : Dec R A) (hAu : ∀ l j k, ∃! e, A l (Nat.pair j e, k)) {B Q : ℕ → ℕ}
    (hAb : ∀ l j e k, A l (Nat.pair j e, k) → e < B j) (hB : Primrec B) (hQ : Primrec Q)
    (hQm : Monotone Q) (hQu : ∀ n, ∃ j, n < Q j) {Λ : (ℕ → ℕ → Prop) → Prop}
    (hΛ : ∀ S, Λ S → Bor 𝓑 fun (_ : List X) (p : ℕ × ℕ) ↦ S p.1 p.2)
    (hloc : ∀ G : List X → ℕ → ℕ, (Bor 𝓑 fun l (p : ℕ × ℕ) ↦ G l p.1 = p.2) →
      (∀ l j, G l j < B j ^ (Q j * Q j)) → ∃ S, Λ S ∧ ∀ l, ∃ k, ∀ j ≥ k, S j (G l j)) :
    ∃ S, Λ S ∧ ∃ R' : List X → ℕ × ℕ → Prop, Bor 𝓑 R' ∧ Dir R' ∧ Ext R' R ∧
      ∀ l, ∃ l' n', ∀ k, R' l' (n', k) → ∀ j e, A l (Nat.pair j e, k) →
        Frc R A l (Nat.pair j e) ∨ ∃ c, S j c ∧ ∃ i < Q j * Q j, digit (B j) c i = e := by
  obtain ⟨d, hd, -⟩ := h𝓑.sect h𝓑.zero
  choose g hg hgu using hAu
  have hg' (l j k e) : g l j k = e ↔ A l (Nat.pair j e, k) :=
    ⟨fun h ↦ h ▸ hg l j k, fun h ↦ (hgu l j k e h).symm⟩
  have hex (l : List X) (j : ℕ) : ∃ e, Frc R A l (Nat.pair j e) := by
    by_contra! h
    have h' (e : ℕ) := (hAR l (Nat.pair j e)).resolve_left (h e)
    choose l' n' h' using h'
    obtain ⟨l₁, n₁, h₁⟩ := hD.exists_le ((List.range (B j)).map fun e ↦ (l' e, n' e))
    obtain ⟨k, hk⟩ := hD.1 l₁ n₁
    refine h' (g l j k) k (h₁ k hk _ (List.mem_map_of_mem (List.mem_range.mpr ?_))) (hg l j k)
    exact hAb _ _ _ _ (hg l j k)
  choose v hv using hex
  have hv' (l j e) : v l j = e ↔ Frc R A l (Nat.pair j e) := by
    refine ⟨fun h ↦ h ▸ hv l j, fun h ↦ ?_⟩
    obtain ⟨k, hk, hk'⟩ := hD.common (hv l j) h
    exact ((hg' _ _ _ _).mpr hk).symm.trans ((hg' _ _ _ _).mpr hk')
  have hp : Primrec₂ Nat.pair := Primrec₂.natPair
  have hF := bor_frc h𝓑 hR hA
  have hgb : Bor 𝓑 fun l (p : (ℕ × ℕ) × ℕ) ↦ g l p.1.1 p.1.2 = p.2 := by
    simp only [hg']
    tests h𝓑 hd [hA, hp]
  have hvb : Bor 𝓑 fun l (p : ℕ × ℕ) ↦ v l p.1 = p.2 := by
    simp only [hv']
    tests h𝓑 hd [hF, hp]
  obtain ⟨S, hS, h⟩ := exists_list h𝓑 hR hD.cons hgb hvb (fun l j ↦ by
    obtain ⟨z, n, h⟩ := hv l j
    exact ⟨z, n, fun k hk ↦ (hg' _ _ _ _).mpr (h k hk)⟩) hB
    (fun l j k ↦ hAb _ _ _ _ (hg l j k)) hQ hQm hQu hloc
  have hSb := hΛ S hS
  let F (l : List X) (p : ℕ × ℕ) : Prop := Frc R A l (Nat.pair p.1 p.2)
  have hFb : Bor 𝓑 F := by tests h𝓑 hd [hF, hp]
  have hT := bor_req' h𝓑 hR hA hFb hSb hB hQ
  obtain ⟨R', hR', hD', he⟩ := exists_dir h𝓑 hT fun s ↦ by
    obtain ⟨k, hk, hk'⟩ := h (s.flatMap fun p ↦ p.2.elim [] fun n ↦ [(p.1, n)])
      (s.map Prod.fst)
    refine ⟨k, fun p hp ↦ ⟨fun n (hn : p.2 = some n) ↦ hk (p.1, n)
      (List.mem_flatMap.mpr ⟨p, hp, by simp [hn]⟩), fun _ j e he ↦ ?_⟩⟩
    obtain rfl := (hg' _ _ _ _).mpr he
    exact (hk' p.1 (List.mem_map_of_mem hp) j).imp (fun h ↦ (hv' _ _ _).mp h.symm) fun h ↦ h
  refine ⟨S, hS, R', hR', hD', fun l n ↦ ?_, fun l ↦ ?_⟩
  · obtain ⟨l', n', h'⟩ := he l (some n)
    exact ⟨l', n', fun k hk ↦ (h' k hk).1 n rfl⟩
  · obtain ⟨l', n', h'⟩ := he l none
    exact ⟨l', n', fun k hk ↦ (h' k hk).2 rfl⟩

end TopologyByExample.EightModels.Trees
