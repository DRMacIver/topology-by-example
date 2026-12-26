/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Choices

/-!
# Borel choices for tuples of bounded length

We prove the lemma on Borel choices for families with parameters by induction on the length of the
tuples of parameters. Let `D` be a countable set which reflects all tests in question. First the
decisions are made for the tuples in `D` and the outer parameters. If a tuple has other members, let
`y` be the last one. We consider auxiliary families of subsets of `D`: the set of the elements
which satisfy a given test satisfied by `y`, and the sets of the elements for which the decision at
the tuple with this element in the place of `y` is positive. The decisions about the latter families
exist by the induction hypothesis, and they are taken as the decisions at the original tuple.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.EightModels.Trees

open Encodable

variable {X : Type*} [LinearOrder X] {𝓑 : Set (List X → ℕ → Prop)} {𝓓 : Set (ℕ → X)} {d : ℕ → X}

/-! ### The auxiliary families on a countable set -/

section Step

variable {β γ δ τ : Type} [Primcodable β] [Primcodable γ] [Primcodable δ] [Primcodable τ]

/-- There are a sequence and auxiliary families of sets of its places which reflect a given test:
if the test holds at `y` then it holds at the terms of the sequence in one of the places. -/
private theorem exists_reflecting (h𝓑 : TestClass 𝓑 𝓓) {T : List X → List X → τ → Prop}
    (hT : Bor₂ 𝓑 T) : ∃ d ∈ 𝓓, ∃ F : List X → List X → τ × ℕ → Prop, Bor₂ 𝓑 F ∧
      (∀ b, Cons (F b)) ∧ ∀ y a w t, y ∉ a → y ∉ w → T a (y :: w) t →
        ∀ i, F (y :: a) w (t, i) → T a (d i :: w) t := by
  obtain ⟨e, he, -⟩ := h𝓑.sect h𝓑.zero
  obtain ⟨d, hd, h⟩ := Bor.sect h𝓑 (R := fun l (b : ℕ × List (List (ℕ ⊕ ℕ) × τ)) ↦ ∀ p ∈ b.2,
    T ((l.drop 1).take b.1) (l.getD 0 (e 0) :: p.1.map (look e ((l.drop 1).drop b.1))) p.2)
    (by tests h𝓑 he [hT])
  refine ⟨d, hd, fun b w p ↦ 0 < b.length → b.getD 0 (d 0) ∉ b.drop 1 → b.getD 0 (d 0) ∉ w →
    T (b.drop 1) (b.getD 0 (d 0) :: w) p.1 → T (b.drop 1) (d p.2 :: w) p.1, ?_, fun b s ↦ ?_,
    fun y a w t ha hw ht i hi ↦ ?_⟩
  · unfold Bor₂
    tests h𝓑 hd [hT]
  · classical
    rcases b with _ | ⟨y, a⟩
    · exact ⟨0, fun _ _ h ↦ (Nat.lt_irrefl 0 h).elim⟩
    by_cases hy : y ∈ a
    · exact ⟨0, fun _ _ _ h ↦ (h (by simpa using hy)).elim⟩
    let s' := s.filter fun p ↦ y ∉ p.1 ∧ T a (y :: p.1) p.2
    obtain ⟨q, hq⟩ := exists_names_list (w := s'.flatMap Prod.fst) (s := s')
      fun p hp x hx ↦ List.mem_flatMap.mpr ⟨p, hp, hx⟩
    replace hq := hq e id
    simp only [List.map_id, List.map_id_fun', id] at hq
    have hs' : ∀ p ∈ s', y ∉ p.1 ∧ T a (y :: p.1) p.2 := fun p hp ↦ by
      simpa using (List.mem_filter.mp hp).2
    have hq₁ : ∀ p ∈ q.map fun p ↦ (p.1.map (look e (s'.flatMap Prod.fst)), p.2), p ∈ s' :=
      fun p hp ↦ by rwa [hq] at hp
    have hq' := List.forall_mem_map.mp hq₁
    obtain ⟨i, -, hi⟩ := h (a ++ s'.flatMap Prod.fst) (a.length, q) y (by
      simp only [List.mem_append, List.mem_flatMap, not_or, not_exists, not_and]
      exact ⟨hy, fun p hp ↦ (hs' p hp).1⟩) fun p hp ↦ by
        simpa using (hs' _ (hq' p hp)).2
    refine ⟨i, fun p hp _ _ h1 h2 ↦ ?_⟩
    have hp' : p ∈ s' := List.mem_filter.mpr ⟨hp, by simpa using ⟨h1, h2⟩⟩
    have hp₁ : p ∈ q.map fun p ↦ (p.1.map (look e (s'.flatMap Prod.fst)), p.2) := by
      rwa [hq]
    obtain ⟨p', hp₂, rfl⟩ := List.mem_map.mp hp₁
    simpa using hi p' hp₂
  · simpa using hi (by simp) (by simpa using ha) (by simpa using hw) (by simpa using ht)

/-! ### Elements outside the countable set -/

omit [Primcodable β] [Primcodable γ] [Primcodable δ] [Primcodable τ]

/-- The element is neither a parameter nor a member of the sequence. -/
private def Out (d : ℕ → X) (a : List X) (x : X) : Prop := x ∉ a ∧ ∀ i, x ≠ d i

/-- The element `y` is the last member of the tuple which is outside. -/
private def Top (d : ℕ → X) (a l : List X) (y : X) : Prop :=
  y ∈ l ∧ Out d a y ∧ ∀ x ∈ l, Out d a x → x ≤ y

open scoped Classical in
/-- The number of members of the tuple which are outside. -/
private noncomputable def cnt (d : ℕ → X) (a l : List X) : ℕ :=
  (l.toFinset.filter (Out d a)).card

/-- Replace `y` by `x`. -/
private def rep (y x : X) (l : List X) : List X := l.map fun t ↦ if t = y then x else t

private theorem exists_top {a l : List X} (h : ∃ x ∈ l, Out d a x) : ∃ y, Top d a l y := by
  classical
  obtain ⟨x, hx, hxo⟩ := h
  obtain ⟨y, hy, hm⟩ := (l.toFinset.filter (Out d a)).exists_max_image id
    ⟨x, Finset.mem_filter.mpr ⟨List.mem_toFinset.mpr hx, hxo⟩⟩
  obtain ⟨hy, hyo⟩ := Finset.mem_filter.mp hy
  exact ⟨y, List.mem_toFinset.mp hy, hyo, fun z hz hzo ↦
    hm z (Finset.mem_filter.mpr ⟨List.mem_toFinset.mpr hz, hzo⟩)⟩

private theorem Top.unique {a l : List X} {y y' : X} (h : Top d a l y) (h' : Top d a l y') :
    y = y' := le_antisymm (h'.2.2 y h.1 h.2.1) (h.2.2 y' h'.1 h'.2.1)

private theorem cnt_rep {a l : List X} {y : X} (h : y ∈ l) (ho : Out d a y) (i : ℕ) :
    cnt d a (rep y (d i) l) < cnt d a l := by
  classical
  have h1 : y ∈ l.toFinset.filter (Out d a) :=
    Finset.mem_filter.mpr ⟨List.mem_toFinset.mpr h, ho⟩
  refine lt_of_le_of_lt (Finset.card_le_card (t := (l.toFinset.filter (Out d a)).erase y)
    fun x hx ↦ ?_) (Finset.card_erase_lt_of_mem h1)
  obtain ⟨hx, hxo⟩ := Finset.mem_filter.mp hx
  obtain ⟨t, ht, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hx)
  split_ifs at hxo ⊢ with hty
  · exact (hxo.2 i rfl).elim
  · exact Finset.mem_erase.mpr ⟨hty, Finset.mem_filter.mpr ⟨List.mem_toFinset.mpr ht, hxo⟩⟩

private theorem rep_eq_self {l : List X} {y x : X} (h : y ∉ l) : rep y x l = l := by
  refine (List.map_congr_left fun t ht ↦ ?_).trans (List.map_id l)
  exact ite_eq_right fun he : t = y ↦ h (he ▸ ht)

private theorem cnt_rep_le {a l : List X} {y : X} (ho : Out d a y) (i : ℕ) :
    cnt d a (rep y (d i) l) ≤ cnt d a l := by
  by_cases h : y ∈ l
  · exact (cnt_rep h ho i).le
  · rw [rep_eq_self h]

private theorem rep_names {u : List X} {y x : X} (h : y ∉ u) (hd : ∀ i, y ≠ d i)
    (q : List (ℕ ⊕ ℕ)) : rep y x (q.map (look d (y :: u))) = q.map (look d (x :: u)) := by
  unfold rep
  rw [List.map_map]
  refine List.map_congr_left fun s _ ↦ ?_
  rcases s with (_ | n) | j
  · simp [look]
  · have : u.getD n (d 0) ≠ y := by
      by_cases hn : n < u.length
      · simp only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hn, Option.getD_some]
        exact fun he ↦ h (he ▸ List.getElem_mem hn)
      · simpa [hn] using (hd 0).symm
    simpa [look] using fun he ↦ (this (by simpa using he)).elim
  · simp [look, (hd j).symm]

/-- A tuple whose last outside member is `y` is described by the other outside members. -/
private theorem exists_wit {a l : List X} {y : X} {j : ℕ} (h : Top d a l y)
    (hc : cnt d a l ≤ j + 1) : ∃ (z : List X) (q : List (ℕ ⊕ ℕ)), y ∉ z ∧ z.length ≤ j ∧
      q.map (look d (y :: (a ++ z))) = l := by
  classical
  let z := ((l.toFinset.filter (Out d a)).erase y).toList
  have hz (x : X) : x ∈ z ↔ x ≠ y ∧ x ∈ l ∧ Out d a x := by simp [z]
  have h1 : y ∈ l.toFinset.filter (Out d a) :=
    Finset.mem_filter.mpr ⟨List.mem_toFinset.mpr h.1, h.2.1⟩
  have key : ∀ l' : List X, (∀ x ∈ l', x ∈ l) →
      ∃ q : List (ℕ ⊕ ℕ), q.map (look d (y :: (a ++ z))) = l' := by
    intro l' hl
    induction l' with
    | nil => exact ⟨[], rfl⟩
    | cons x l' ih =>
      obtain ⟨q, hq⟩ := ih fun t ht ↦ hl t (List.mem_cons_of_mem _ ht)
      suffices hs : ∃ s, look d (y :: (a ++ z)) s = x from
        let ⟨s, hs⟩ := hs
        ⟨s :: q, by rw [List.map_cons, hs, hq]⟩
      by_cases hx : x ∈ y :: (a ++ z)
      · refine ⟨.inl ((y :: (a ++ z)).idxOf x), ?_⟩
        have := List.idxOf_lt_length_iff.mpr hx
        simp only [look, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem this,
          Option.getD_some, List.getElem_idxOf]
      · simp only [List.mem_cons, List.mem_append, hz, not_or, not_and] at hx
        have := hx.2.2 hx.1 (hl x List.mem_cons_self)
        simp only [Out, hx.2.1, not_false_eq_true, true_and, not_forall, not_not] at this
        obtain ⟨i, hi⟩ := this
        exact ⟨.inr i, hi.symm⟩
  obtain ⟨q, hq⟩ := key l fun _ h ↦ h
  refine ⟨z, q, fun h ↦ ((hz y).mp h).1 rfl, ?_, hq⟩
  rw [Finset.length_toList, Finset.card_erase_of_mem h1]
  exact Nat.sub_le_of_le_add hc

end Step

/-! ### Limits along the auxiliary families -/

section Main

/-- The choice is possible for tuples of length at most `m`, uniformly in outer parameters. -/
@[expose] def Choosable (𝓑 : Set (List X → ℕ → Prop)) (m : ℕ) : Prop :=
  ∀ {β γ : Type} [Primcodable β] [Primcodable γ] (R : List X → List X → β × ℕ → Prop)
    (P : List X → List X → γ × ℕ → Prop), Bor₂ 𝓑 R → Bor₂ 𝓑 P → (∀ a, Cons (R a)) →
      ∃ v : List X → List X → γ → Prop, Bor₂ 𝓑 v ∧
        ∀ (a : List X) (s : List (List X × β)) (t : List (List X × γ)),
          (∀ p ∈ t, p.1.length ≤ m) → ∃ k, (∀ p ∈ s, R a p.1 (p.2, k)) ∧
            ∀ p ∈ t, (P a p.1 (p.2, k) ↔ v a p.1 p.2)

variable {β γ δ τ : Type} [Primcodable β] [Primcodable γ] [Primcodable δ] [Primcodable τ]
  {R : List X → List X → β × ℕ → Prop} {P : List X → List X → γ × ℕ → Prop}
  {T : List X → List X → τ → Prop} {v : List X → List X → γ → Prop}
  {F : List X → List X → δ × ℕ → Prop} {j m : ℕ}

/-- The decisions `v` for tuples with at most `j` outside members are limits along `F`. -/
private structure Approx (𝓑 : Set (List X → ℕ → Prop)) (d : ℕ → X)
    (R : List X → List X → β × ℕ → Prop) (P : List X → List X → γ × ℕ → Prop)
    (T : List X → List X → τ → Prop) (j : ℕ) (v : List X → List X → γ → Prop)
    (F : List X → List X → δ × ℕ → Prop) : Prop where
  bor : Bor₂ 𝓑 v
  borF : Bor₂ 𝓑 F
  cons : ∀ b, Cons (F b)
  refl : ∀ y a w t, y ∉ a → y ∉ w → T a (y :: w) t →
    ∃ z u, ∀ i, F (y :: a) z (u, i) → T a (d i :: w) t
  lim : ∀ y a l n, Top d a l y → cnt d a l ≤ j →
    ∃ z u, ∀ i, F (y :: a) z (u, i) → (v a l n ↔ v a (rep y (d i) l) n)
  base : ∀ (a : List X) (s : List (List X × β)) (t : List (List X × γ)),
    (∀ p ∈ t, ∀ x ∈ p.1, ¬ Out d a x) → ∃ k, (∀ p ∈ s, R a p.1 (p.2, k)) ∧
      ∀ p ∈ t, (P a p.1 (p.2, k) ↔ v a p.1 p.2)

/-- The description of a tuple by its last outside member and the other ones. -/
private def Wit (d : ℕ → X) (j : ℕ) (a l : List X) (y : X) (z : List X) (q : List (ℕ ⊕ ℕ)) :
    Prop := Top d a l y ∧ y ∉ z ∧ z.length ≤ j ∧ q.map (look d (y :: (a ++ z))) = l

/-- The decision at a tuple is the limit of the decisions for the terms of the sequence in the place
of the last outside member. -/
private def limDec (d : ℕ → X) (j : ℕ) (v : List X → List X → γ → Prop)
    (v₁ : List X → List X → List (ℕ ⊕ ℕ) × γ → Prop) (a l : List X) (n : γ) : Prop :=
  ((∀ x ∈ l, ¬ Out d a x) ∧ v a l n) ∨
    ∃ (i : ℕ) (z : List X) (q : List (ℕ ⊕ ℕ)), Wit d j a l (l.getD i (d 0)) z q ∧
      v₁ (l.getD i (d 0) :: a) z (q, n)

/-- The set of the terms of the sequence for which the decision is positive. -/
private def limSet (d : ℕ → X) (v : List X → List X → γ → Prop) (b z : List X)
    (e : (List (ℕ ⊕ ℕ) × γ) × ℕ) : Prop :=
  v (b.drop 1) (e.1.1.map (look d (d e.2 :: (b.drop 1 ++ z)))) e.1.2

/-- The auxiliary family with the new sets. -/
private def limFam (d : ℕ → X) (j : ℕ) (v : List X → List X → γ → Prop)
    (v₁ : List X → List X → List (ℕ ⊕ ℕ) × γ → Prop) (F : List X → List X → δ × ℕ → Prop)
    (b z : List X) (e : (δ ⊕ (List (ℕ ⊕ ℕ) × γ)) × ℕ) : Prop :=
  (∀ u, e.1 = .inl u → F b z (u, e.2)) ∧
    ∀ e', e.1 = .inr e' → z.length ≤ j → (limSet d v b z (e', e.2) ↔ v₁ b z e')

private theorem bor_out (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) :
    Bor₂ 𝓑 fun a u (_ : Unit) ↦ Out d a (u.getD 0 (d 0)) := by
  unfold Bor₂ Out
  tests h𝓑 hd

private theorem bor_top (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) :
    Bor₂ 𝓑 fun a u (_ : Unit) ↦ Top d a (u.drop 1) (u.getD 0 (d 0)) := by
  unfold Bor₂ Top Out
  tests h𝓑 hd

private theorem bor_limSet (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) (hv : Bor₂ 𝓑 v) :
    Bor₂ 𝓑 (limSet d v) := by
  unfold Bor₂ limSet
  tests h𝓑 hd [hv]

private theorem bor_limFam (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) (hv : Bor₂ 𝓑 v)
    {v₁ : List X → List X → List (ℕ ⊕ ℕ) × γ → Prop} (hv₁ : Bor₂ 𝓑 v₁) (hF : Bor₂ 𝓑 F) :
    Bor₂ 𝓑 (limFam d j v v₁ F) := by
  have := bor_limSet h𝓑 hd hv
  unfold Bor₂ limFam
  tests h𝓑 hd [hF, hv₁, this]

private theorem bor_limDec (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) (hv : Bor₂ 𝓑 v)
    {v₁ : List X → List X → List (ℕ ⊕ ℕ) × γ → Prop} (hv₁ : Bor₂ 𝓑 v₁) :
    Bor₂ 𝓑 (limDec d j v v₁) := by
  obtain ⟨Q, hQ, hQb⟩ : ∃ Q : List X → List X → Unit → Prop,
      (∀ a y l, Q a (y :: l) () ↔ Top d a l y) ∧ Bor₂ 𝓑 Q :=
    ⟨_, fun a y l ↦ by simp, bor_top h𝓑 hd⟩
  obtain ⟨Q', hQ', hQb'⟩ : ∃ Q' : List X → List X → Unit → Prop,
      (∀ a y, Q' a [y] () ↔ Out d a y) ∧ Bor₂ 𝓑 Q' := ⟨_, fun a y ↦ by simp, bor_out h𝓑 hd⟩
  unfold Bor₂
  simp only [limDec, Wit, ← hQ, ← hQ']
  tests h𝓑 hd [hv, hv₁, hQb, hQb']

omit [Primcodable β] [Primcodable τ] in
private theorem Approx.succ (h𝓑 : TestClass 𝓑 𝓓) (hd : d ∈ 𝓓) (h : Approx 𝓑 d R P T j v F)
    (hj : Choosable 𝓑 j) : ∃ (v' : List X → List X → γ → Prop)
      (F' : List X → List X → (δ ⊕ (List (ℕ ⊕ ℕ) × γ)) × ℕ → Prop),
        Approx 𝓑 d R P T (j + 1) v' F' := by
  classical
  have hv := h.bor
  have hF := h.borF
  obtain ⟨v₁, hv₁, hc⟩ := hj F (limSet d v) hF (bor_limSet h𝓑 hd hv) h.cons
  let F' := limFam d j v v₁ F
  have hF' (b : List X) : Cons (F' b) := by
    intro s
    obtain ⟨i, hi, hi'⟩ := hc b
      (s.filterMap fun p ↦ p.2.elim (fun u ↦ some (p.1, u)) fun _ ↦ none)
      ((s.filterMap fun p ↦ p.2.elim (fun _ ↦ none) fun e ↦ some (p.1, e)).filter
        fun p ↦ p.1.length ≤ j) (fun p hp ↦ by simpa using (List.mem_filter.mp hp).2)
    refine ⟨i, fun p hp ↦ ⟨fun u hu ↦ ?_, fun e he hl ↦ ?_⟩⟩
    · exact hi (p.1, u) (List.mem_filterMap.mpr ⟨p, hp, by simp only at hu; simp [hu]⟩)
    · exact hi' (p.1, e) (List.mem_filter.mpr
        ⟨List.mem_filterMap.mpr ⟨p, hp, by simp only at he; simp [he]⟩, by simpa using hl⟩)
  let v' := limDec d j v v₁
  -- the auxiliary set given by a description consists of the places where `v` has the right value
  have hP {a l : List X} {y : X} {z : List X} {q : List (ℕ ⊕ ℕ)} (hw : Wit d j a l y z q) (n : γ)
      {i : ℕ} (hi : F' (y :: a) z (.inr (q, n), i)) :
      v a (rep y (d i) l) n ↔ v₁ (y :: a) z (q, n) := by
    obtain ⟨ht, hz, hl, rfl⟩ := hw
    rw [← hi.2 _ rfl hl, rep_names (by simp [ht.2.1.1, hz]) ht.2.1.2]
    simp [limSet]
  have h1 {a l : List X} {y : X} {z : List X} {q : List (ℕ ⊕ ℕ)} (hw : Wit d j a l y z q) (n : γ) :
      v' a l n ↔ v₁ (y :: a) z (q, n) := by
    constructor
    · rintro (⟨h, -⟩ | ⟨i, z', q', hw', h⟩)
      · exact (h y hw.1.1 hw.1.2.1).elim
      · obtain he := hw'.1.unique hw.1
        rw [he] at hw' h
        obtain ⟨k, hk⟩ := hF' (y :: a) [(z, .inr (q, n)), (z', .inr (q', n))]
        rw [← hP hw n (hk (z, .inr (q, n)) (by simp)), hP hw' n (hk (z', .inr (q', n)) (by simp))]
        exact h
    · intro h
      obtain ⟨i, hi, he⟩ := List.getElem_of_mem hw.1.1
      have : l.getD i (d 0) = y := by simp [hi, he]
      exact .inr ⟨i, z, q, this.symm ▸ hw, this.symm ▸ h⟩
  have h2 {a l : List X} (hl : cnt d a l ≤ j) (n : γ) : v' a l n ↔ v a l n := by
    by_cases ho : ∃ x ∈ l, Out d a x
    · obtain ⟨y, hy⟩ := exists_top ho
      obtain ⟨z, q, hz, hzl, hq⟩ := exists_wit hy (hl.trans j.le_succ)
      have hw : Wit d j a l y z q := ⟨hy, hz, hzl, hq⟩
      obtain ⟨z', u, hu⟩ := h.lim y a l n hy hl
      obtain ⟨i, hi⟩ := hF' (y :: a) [(z, .inr (q, n)), (z', .inl u)]
      rw [h1 hw, ← hP hw n (hi (z, .inr (q, n)) (by simp)),
        hu i ((hi (z', .inl u) (by simp)).1 u rfl)]
    · push Not at ho
      exact ⟨fun h' ↦ h'.elim And.right fun ⟨i, z, q, hw, _⟩ ↦
        (ho _ hw.1.1 hw.1.2.1).elim, fun h ↦ .inl ⟨ho, h⟩⟩
  refine ⟨v', F', ⟨bor_limDec h𝓑 hd hv hv₁, bor_limFam h𝓑 hd hv hv₁ hF, hF',
    fun y a w t hy hyw ht ↦ ?_, fun y a l n hy hl ↦ ?_, fun a s t ht ↦ ?_⟩⟩
  · obtain ⟨z, u, hu⟩ := h.refl y a w t hy hyw ht
    exact ⟨z, .inl u, fun i hi ↦ hu i (hi.1 u rfl)⟩
  · obtain ⟨z, q, hz, hzl, hq⟩ := exists_wit hy hl
    have hw : Wit d j a l y z q := ⟨hy, hz, hzl, hq⟩
    refine ⟨z, .inr (q, n), fun i hi ↦ ?_⟩
    rw [h1 hw, ← hP hw n hi, h2 (Nat.lt_succ_iff.mp ((cnt_rep hy.1 hy.2.1 i).trans_le hl))]
  · obtain ⟨k, hk, hk'⟩ := h.base a s t ht
    refine ⟨k, hk, fun p hp ↦ (hk' p hp).trans ⟨fun h ↦ .inl ⟨ht p hp, h⟩, fun h ↦ ?_⟩⟩
    exact h.elim And.right fun ⟨i, z, q, hw, _⟩ ↦ (ht p hp _ hw.1.1 hw.1.2.1).elim

/-- The test to be reflected: the sets described by the data have no common element. -/
private def Empty (e : ℕ → X) (R : List X → List X → β × ℕ → Prop)
    (P : List X → List X → γ × ℕ → Prop) (a w : List X)
    (t : List (List (ℕ ⊕ ℕ) × β) × List ((List (ℕ ⊕ ℕ) × γ) × Bool)) : Prop :=
  ¬ ∃ k : ℕ, (∀ p ∈ t.1, R a (p.1.map (look e w)) (p.2, k)) ∧
    ∀ p ∈ t.2, (P a (p.1.1.map (look e w)) (p.1.2, k) ↔ p.2 = true)

omit [Primcodable β] in
private theorem Approx.exists_common {e : ℕ → X} (h : Approx 𝓑 d R P (Empty e R P) j v F)
    (a : List X) (s : List (List X × β)) (t : List (List X × γ))
    (ht : ∀ p ∈ t, cnt d a p.1 ≤ j) : ∃ k, (∀ p ∈ s, R a p.1 (p.2, k)) ∧
      ∀ p ∈ t, (P a p.1 (p.2, k) ↔ v a p.1 p.2) := by
  classical
  induction hN : cnt d a (t.flatMap Prod.fst) using Nat.strong_induction_on generalizing s t with
  | _ N ih =>
  by_cases ho : ∃ x ∈ t.flatMap Prod.fst, Out d a x
  swap
  · push Not at ho
    exact h.base a s t fun p hp x hx ↦ ho x (List.mem_flatMap.mpr ⟨p, hp, hx⟩)
  obtain ⟨y, hy⟩ := exists_top ho
  by_contra hno
  let w := (s.flatMap Prod.fst ++ t.flatMap Prod.fst).filter (· ≠ y)
  have hyw : y ∉ w := fun h ↦ by simpa using (List.mem_filter.mp h).2
  have hw {x : X} (hx : x ∈ s.flatMap Prod.fst ++ t.flatMap Prod.fst) : x ∈ y :: w := by
    by_cases hxy : x = y
    · exact hxy ▸ List.mem_cons_self
    · exact List.mem_cons_of_mem _ (List.mem_filter.mpr ⟨hx, by simpa using hxy⟩)
  obtain ⟨q, hq⟩ := exists_names_list (w := y :: w) (s := s) fun p hp x hx ↦
    hw (List.mem_append_left _ (List.mem_flatMap.mpr ⟨p, hp, hx⟩))
  obtain ⟨r, hr⟩ := exists_names_list (w := y :: w)
    (s := t.map fun p ↦ (p.1, (p.2, decide (v a p.1 p.2)))) fun p' hp' x hx ↦ by
      obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hp'
      exact hw (List.mem_append_right _ (List.mem_flatMap.mpr ⟨p, hp, hx⟩))
  -- the substitution of `x` for `y`
  have key (x : X) : Empty e R P a (x :: w) (q, r.map fun p ↦ ((p.1, p.2.1), p.2.2)) ↔
      ¬ ∃ k, (∀ p ∈ s, R a (rep y x p.1) (p.2, k)) ∧
        ∀ p ∈ t, (P a (rep y x p.1) (p.2, k) ↔ v a p.1 p.2) := by
    have hrw : (y :: w).map (fun t ↦ if t = y then x else t) = x :: w := by
      rw [List.map_cons, ite_eq_left rfl]
      exact congrArg _ (rep_eq_self hyw)
    have hq := hq e fun t ↦ if t = y then x else t
    have hr := hr e fun t ↦ if t = y then x else t
    rw [hrw] at hq hr
    unfold Empty
    refine not_congr (exists_congr fun k ↦ and_congr ?_ ?_)
    · have h1 : (∀ p ∈ s.map fun p ↦ (rep y x p.1, p.2), R a p.1 (p.2, k)) ↔
          ∀ p ∈ q.map fun p ↦ (p.1.map (look e (x :: w)), p.2), R a p.1 (p.2, k) := by
        rw [hq]; rfl
      rw [List.forall_mem_map, List.forall_mem_map] at h1
      exact h1.symm
    · have h1 : (∀ p ∈ (t.map fun p ↦ (p.1, (p.2, decide (v a p.1 p.2)))).map fun p ↦
            (rep y x p.1, p.2), (P a p.1 (p.2.1, k) ↔ p.2.2 = true)) ↔
          ∀ p ∈ r.map fun p ↦ (p.1.map (look e (x :: w)), p.2),
            (P a p.1 (p.2.1, k) ↔ p.2.2 = true) := by
        rw [hr]; rfl
      rw [List.forall_mem_map, List.forall_mem_map, List.forall_mem_map] at h1
      rw [List.forall_mem_map]
      simpa using h1.symm
  have hrep (l : List X) : rep y y l = l :=
    (List.map_congr_left fun t _ ↦ by split_ifs with h <;> simp [h]).trans (List.map_id l)
  obtain ⟨z₀, u₀, h₀⟩ := h.refl y a w _ hy.2.1.1 hyw ((key y).mpr (by simpa only [hrep] using hno))
  have hlim (p : List X × γ) (hp : p ∈ t) : ∃ c : List X × δ, ∀ i, F (y :: a) c.1 (c.2, i) →
      (v a p.1 p.2 ↔ v a (rep y (d i) p.1) p.2) := by
    by_cases hyp : y ∈ p.1
    · obtain ⟨z, u, hu⟩ := h.lim y a p.1 p.2 ⟨hyp, hy.2.1, fun x hx ↦
        hy.2.2 x (List.mem_flatMap.mpr ⟨p, hp, hx⟩)⟩ (ht p hp)
      exact ⟨(z, u), hu⟩
    · exact ⟨(z₀, u₀), fun i _ ↦ by rw [rep_eq_self hyp]⟩
  have : Nonempty (List X × δ) := ⟨(z₀, u₀)⟩
  choose! f hf using hlim
  obtain ⟨i, hi⟩ := h.cons (y :: a) ((z₀, u₀) :: t.map f)
  refine (key (d i)).mp (h₀ i (hi _ List.mem_cons_self)) ?_
  have hflat : (t.map fun p ↦ (rep y (d i) p.1, p.2)).flatMap Prod.fst =
      rep y (d i) (t.flatMap Prod.fst) := by
    rw [List.flatMap_map, rep, List.map_flatMap]
    rfl
  obtain ⟨k, hk, hk'⟩ := ih _ (hN ▸ hflat ▸ cnt_rep hy.1 hy.2.1 i)
    (s.map fun p ↦ (rep y (d i) p.1, p.2)) (t.map fun p ↦ (rep y (d i) p.1, p.2))
    (List.forall_mem_map.mpr fun p hp ↦ (cnt_rep_le hy.2.1 i).trans (ht p hp)) rfl
  rw [List.forall_mem_map] at hk hk'
  exact ⟨k, hk, fun p hp ↦ (hk' p hp).trans
    (hf p hp i (hi _ (List.mem_cons_of_mem _ (List.mem_map_of_mem hp)))).symm⟩

private theorem cnt_le_length (a l : List X) : cnt d a l ≤ l.length := by
  classical
  exact (Finset.card_filter_le _ _).trans l.toFinset_card_le

/-- **The lemma on Borel choices.** -/
theorem choosable (h𝓑 : TestClass 𝓑 𝓓) (m : ℕ) : Choosable 𝓑 m := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro β γ _ _ R P hR hP hc
  obtain ⟨e, he, -⟩ := h𝓑.sect h𝓑.zero
  obtain ⟨d, hd, F, hF, hFc, hrefl⟩ := exists_reflecting h𝓑 (T := Empty e R P)
    (by unfold Bor₂ Empty; tests h𝓑 he [hR, hP])
  obtain ⟨v₀, hv₀, hv₀'⟩ := exists_choice_zero h𝓑
    (P := fun a (e : (List (ℕ ⊕ ℕ) × γ) × ℕ) ↦ P a (e.1.1.map (look d a)) (e.1.2, e.2)) hR
    (by tests h𝓑 hd [hP]) hc
  have hbase : Approx 𝓑 d R P (Empty e R P) 0
      (fun a l n ↦ ∃ c : List (ℕ ⊕ ℕ), c.map (look d a) = l ∧ v₀ a (c, n)) F := by
    refine ⟨by unfold Bor₂; tests h𝓑 hd [hv₀], hF, hFc, fun y a w t hy hyw ht ↦
      ⟨w, t, hrefl y a w t hy hyw ht⟩, fun y a l n hy hl ↦ ?_, fun a s t ht ↦ ?_⟩
    · obtain ⟨z, q, -, hz, -⟩ := exists_wit (j := 0) hy (hl.trans (Nat.zero_le _))
      have := cnt_rep hy.1 hy.2.1 0
      omega
    · have hn (p : List X × γ) (hp : p ∈ t) : ∃ c : List (ℕ ⊕ ℕ), c.map (look d a) = p.1 := by
        have hx : ∀ x ∈ p.1, x ∈ a ∨ ∃ i, d i = x := fun x hx ↦ by
          have := ht p hp x hx
          simp only [Out, not_and, not_forall, not_not] at this
          by_cases h : x ∈ a
          · exact .inl h
          · obtain ⟨i, hi⟩ := this h
            exact .inr ⟨i, hi.symm⟩
        generalize p.1 = l at hx
        induction l with
        | nil => exact ⟨[], rfl⟩
        | cons x l ih =>
          obtain ⟨c, hc⟩ := ih fun t ht ↦ hx t (List.mem_cons_of_mem _ ht)
          suffices hs : ∃ s, look d a s = x from
            let ⟨s, hs⟩ := hs
            ⟨s :: c, by rw [List.map_cons, hs, hc]⟩
          rcases hx x List.mem_cons_self with h | ⟨i, hi⟩
          · obtain ⟨n, hn, h⟩ := List.getElem_of_mem h
            exact ⟨.inl n, by simp [look, hn, h]⟩
          · exact ⟨.inr i, hi⟩
      choose! c hc using hn
      obtain ⟨k, hk, hk'⟩ := hv₀' a s (t.map fun p ↦ (c p, p.2))
      refine ⟨k, hk, fun p hp ↦ ?_⟩
      have h1 := hk' (c p, p.2) (List.mem_map_of_mem (f := fun p ↦ (c p, p.2)) hp)
      simp only [hc p hp] at h1
      refine h1.trans ⟨fun h ↦ ⟨_, hc p hp, h⟩, fun ⟨c', hc', h⟩ ↦ ?_⟩
      obtain ⟨k, -, hk⟩ := hv₀' a [] [(c p, p.2), (c', p.2)]
      have h2 := hk (c p, p.2) (by simp)
      have h3 := hk (c', p.2) (by simp)
      simp only [hc p hp] at h2
      simp only [hc'] at h3
      exact h2.mp (h3.mpr h)
  have hall (j : ℕ) (hj : j ≤ m) : ∃ (δ : Type) (_ : Primcodable δ)
      (v : List X → List X → γ → Prop) (F : List X → List X → δ × ℕ → Prop),
        Approx 𝓑 d R P (Empty e R P) j v F := by
    induction j with
    | zero => exact ⟨_, inferInstance, _, _, hbase⟩
    | succ j ihj =>
      obtain ⟨δ, _, v, F, h⟩ := ihj (Nat.le_of_succ_le hj)
      obtain ⟨v', F', h'⟩ := h.succ h𝓑 hd (ih j hj)
      exact ⟨_, inferInstance, v', F', h'⟩
  obtain ⟨δ, _, v, F, h⟩ := hall m le_rfl
  exact ⟨v, h.bor, fun a s t ht ↦ h.exists_common a s t fun p hp ↦
    (cnt_le_length a p.1).trans (ht p hp)⟩

end Main

end TopologyByExample.EightModels.Trees
