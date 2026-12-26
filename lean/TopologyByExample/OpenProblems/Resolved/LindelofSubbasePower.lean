/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofSubbase

/-!
# Lindelöf subbases: the exponential step

Binary sequences of length at most a given ordinal, each with a label from a set carrying a rich
family, form a set of exponential size. It has a family in which countably intersecting subfamilies
have common points and the complement of each point is a finite union of members.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.LindelofSubbase

variable {α W κ : Type} [LinearOrder α]

/-- A binary sequence, of length an initial segment of `α` or all of `α`. -/
structure Node (α : Type) [LinearOrder α] where
  /-- The length. -/
  len : WithTop α
  /-- The values, equal to `false` beyond the length. -/
  val : α → Bool
  /-- There are no values beyond the length. -/
  eq_false : ∀ a : α, len ≤ a → val a = false

namespace Node

/-- The sequence `s` is an initial segment of `t`. -/
def Le (s t : Node α) : Prop := s.len ≤ t.len ∧ ∀ a : α, a < s.len → s.val a = t.val a

/-- The first difference of `s` and `t` is at `a`. -/
def SplitsAt (s t : Node α) (a : α) : Prop :=
  a < s.len ∧ a < t.len ∧ s.val a ≠ t.val a ∧ ∀ b < a, s.val b = t.val b

theorem Le.refl (s : Node α) : s.Le s := ⟨le_rfl, fun _ _ ↦ rfl⟩

theorem Le.trans {s t u : Node α} (h : s.Le t) (h' : t.Le u) : s.Le u :=
  ⟨h.1.trans h'.1, fun a ha ↦ (h.2 a ha).trans (h'.2 a (ha.trans_le h.1))⟩

theorem Le.eq {s t : Node α} (h : s.Le t) (hl : s.len = t.len) : s = t := by
  obtain ⟨l, v, hv⟩ := s
  obtain ⟨l', v', hv'⟩ := t
  cases hl
  congr
  funext a
  rcases lt_or_ge (a : WithTop α) l with ha | ha
  · exact h.2 a ha
  · rw [hv a ha, hv' a ha]

theorem SplitsAt.not_le {s t : Node α} {a : α} (h : s.SplitsAt t a) : ¬ s.Le t :=
  fun h' ↦ h.2.2.1 (h'.2 a h.1)

theorem SplitsAt.not_ge {s t : Node α} {a : α} (h : s.SplitsAt t a) : ¬ t.Le s :=
  fun h' ↦ h.2.2.1 (h'.2 a h.2.1).symm

theorem SplitsAt.unique {s t : Node α} {a b : α} (h : s.SplitsAt t a) (h' : s.SplitsAt t b) :
    a = b := by
  rcases lt_trichotomy a b with hab | hab | hab
  · exact (h.2.2.1 (h'.2.2.2 a hab)).elim
  · exact hab
  · exact (h'.2.2.1 (h.2.2.2 b hab)).elim

/-- Two sequences are comparable or have a first difference. -/
theorem trichotomy [WellFoundedLT α] (s t : Node α) :
    s.Le t ∨ (t.Le s ∧ t.len < s.len) ∨ ∃ a, s.SplitsAt t a := by
  by_cases h : ∃ a : α, a < s.len ∧ a < t.len ∧ s.val a ≠ t.val a
  · obtain ⟨a, ⟨h1, h2, h3⟩, hmin⟩ := wellFounded_lt.has_min {a : α | _} h
    refine .inr (.inr ⟨a, h1, h2, h3, fun b hb ↦ ?_⟩)
    by_contra hn
    have hb' : (b : WithTop α) < a := WithTop.coe_lt_coe.mpr hb
    exact hmin b ⟨hb'.trans h1, hb'.trans h2, hn⟩ hb
  · push Not at h
    rcases le_or_gt s.len t.len with hl | hl
    · exact .inl ⟨hl, fun a ha ↦ h a ha (ha.trans_le hl)⟩
    · exact .inr (.inl ⟨⟨hl.le, fun a ha ↦ (h a (ha.trans hl) ha).symm⟩, hl⟩)

end Node

variable (lab : W → WithTop α) (star : WithTop α → W) (c : κ → Set W)

/-- The labelled sequences: a sequence with a point of the block of its length. -/
abbrev Tree : Type := {p : Node α × W // lab p.2 = p.1.len}

/-- The family on the labelled sequences. The first kind consists of the sequences with given values
up to `a`; the second one transports a member of the given family along a sequence. -/
def treeFamily : ((α → Bool) × α) ⊕ (Node α × κ) → Set (Tree lab)
  | .inl (g, a) => {p | a < p.val.1.len ∧ ∀ b ≤ a, p.val.1.val b = g b}
  | .inr (t, i) => {p | (p.val.1.Le t ∧ p.val.2 ∈ c i) ∨
      ∃ a : α, p.val.1.SplitsAt t a ∧ star a ∈ c i}

variable {lab star c} [WellFoundedLT α]

/-- The complement of a point of the tree is a finite union of members and a finite set. -/
theorem treeFamily_splits (hstar : ∀ l, lab (star l) = l)
    (hs : ∀ w, ∃ F : Set κ, F.Finite ∧ ∃ P : Set W, P.Finite ∧
      ∀ v, v ≠ w ↔ v ∈ P ∨ ∃ i ∈ F, v ∈ c i) (x : Tree lab) :
    ∃ F : Set (((α → Bool) × α) ⊕ (Node α × κ)), F.Finite ∧ ∃ A : Set (Tree lab), A.Countable ∧
      ∀ y, y ≠ x ↔ y ∈ A ∨ ∃ i ∈ F, y ∈ treeFamily lab star c i := by
  classical
  obtain ⟨⟨t, k⟩, hk⟩ := x
  obtain ⟨F, hF, P, hP, h⟩ := hs k
  have hinj : Injective star := LeftInverse.injective hstar
  let G₁ : Set (((α → Bool) × α) ⊕ (Node α × κ)) := (fun i ↦ .inr (t, i)) '' F
  let G₂ : Set (((α → Bool) × α) ⊕ (Node α × κ)) :=
    (fun q : α × Bool ↦ .inl (update t.val q.1 q.2, q.1)) ''
      ({a : α | (a : WithTop α) = t.len} ×ˢ univ)
  let G₃ : Set (((α → Bool) × α) ⊕ (Node α × κ)) :=
    (fun a : α ↦ .inl (update t.val a (!t.val a), a)) '' {a | star a ∈ P ∧ a < t.len}
  have hG₂ : ({a : α | (a : WithTop α) = t.len}).Finite :=
    Set.Subsingleton.finite fun a ha b hb ↦ WithTop.coe_injective (ha.trans hb.symm)
  have hG₃ : ({a : α | star a ∈ P ∧ a < t.len}).Finite :=
    (hP.preimage (hinj.comp WithTop.coe_injective).injOn).subset fun a ha ↦ ha.1
  let A : Set (Tree lab) := {p | p.val.1.Le t ∧ p.val.2 ∈ P}
  have hA : A.Finite := by
    refine Finite.of_finite_image (f := fun p ↦ p.val.2) (hP.subset ?_) ?_
    · rintro _ ⟨p, hp, rfl⟩
      exact hp.2
    · rintro ⟨⟨s, l⟩, hl⟩ hp ⟨⟨s', l'⟩, hl'⟩ hp' he
      dsimp only at he
      subst he
      have : s.len = s'.len := hl.symm.trans hl'
      have hs' : s = s' := by
        refine Node.Le.eq ⟨this.le, fun a ha ↦ ?_⟩ this
        rw [hp.1.2 a ha, hp'.1.2 a (this ▸ ha)]
      subst hs'
      rfl
  refine ⟨G₁ ∪ G₂ ∪ G₃, ((hF.image _).union ((hG₂.prod finite_univ).image _)).union (hG₃.image _),
    A, hA.countable, ?_⟩
  rintro ⟨⟨s, l⟩, hl⟩
  constructor
  · intro hne
    rcases s.trichotomy t with hst | ⟨hts, hlt⟩ | ⟨a, ha⟩
    · have hlk : l ≠ k := by
        rintro rfl
        exact hne (Subtype.ext (Prod.ext (hst.eq (hl.symm.trans hk)) rfl))
      rcases (h l).mp hlk with hlP | ⟨i, hi, hli⟩
      · exact .inl ⟨hst, hlP⟩
      · exact .inr ⟨_, .inl (.inl ⟨i, hi, rfl⟩), .inl ⟨hst, hli⟩⟩
    · obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp hlt.ne_top
      refine .inr ⟨_, .inl (.inr ⟨(a, s.val a), ⟨ha, mem_univ _⟩, rfl⟩), ha ▸ hlt, fun b hb ↦ ?_⟩
      rcases hb.lt_or_eq with hb | rfl
      · rw [update_of_ne hb.ne]
        exact (hts.2 b (ha ▸ WithTop.coe_lt_coe.mpr hb)).symm
      · rw [update_self]
    · have hak : star a ≠ k := by
        intro he
        have : (a : WithTop α) = t.len := by rw [← hstar a, he]; exact hk
        exact ha.2.1.ne this
      rcases (h _).mp hak with hP' | ⟨i, hi, hai⟩
      · refine .inr ⟨_, .inr ⟨a, ⟨hP', ha.2.1⟩, rfl⟩, ha.1, fun b hb ↦ ?_⟩
        rcases hb.lt_or_eq with hb | rfl
        · rw [update_of_ne hb.ne]
          exact ha.2.2.2 b hb
        · rw [update_self]
          exact Bool.eq_not.mpr ha.2.2.1
      · exact .inr ⟨_, .inl (.inl ⟨i, hi, rfl⟩), .inr ⟨a, ha, hai⟩⟩
  · intro hy he
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp (Subtype.ext_iff.mp he)
    rcases hy with hy | ⟨_, (⟨i, hi, rfl⟩ | ⟨⟨a, e⟩, ⟨ha, -⟩, rfl⟩) | ⟨a, ha, rfl⟩, hy⟩
    · exact (h _).mpr (.inl hy.2) rfl
    · rcases hy with hy | ⟨a, ha, _⟩
      · exact (h _).mpr (.inr ⟨i, hi, hy.2⟩) rfl
      · exact ha.2.2.1 rfl
    · exact hy.1.ne ha
    · have := hy.2 a le_rfl
      simp at this

/-- Countably intersecting subfamilies have common points. -/
theorem treeFamily_good (hc : ∀ J : Set κ, (∀ K ⊆ J, K.Countable → ∃ w, ∀ i ∈ K, w ∈ c i) →
      ∀ l, ∃ w, lab w = l ∧ ∀ i ∈ J, w ∈ c i) (hstar : ∀ l, lab (star l) = l) :
    Good (treeFamily lab star c) := by
  classical
  intro J hJ
  have hJ₂ {K L : Set (((α → Bool) × α) ⊕ (Node α × κ))} (hK : K ⊆ J) (hKc : K.Countable)
      (hL : L ⊆ J) (hLc : L.Countable) : ∃ p : Tree lab,
        (∀ i ∈ K, p ∈ treeFamily lab star c i) ∧ ∀ i ∈ L, p ∈ treeFamily lab star c i := by
    obtain ⟨p, hp⟩ := hJ (K ∪ L) (union_subset hK hL) (hKc.union hLc)
    exact ⟨p, fun i hi ↦ hp i (.inl hi), fun i hi ↦ hp i (.inr hi)⟩
  let Dec (a : α) (g : α → Bool) : Prop := ∃ K ⊆ J, K.Countable ∧ ∀ p : Tree lab,
    (∀ i ∈ K, p ∈ treeFamily lab star c i) → a < p.val.1.len ∧ ∀ b ≤ a, p.val.1.val b = g b
  have hdec {a a' : α} {g g' : α → Bool} (h : Dec a g) (h' : Dec a' g') {b : α} (hb : b ≤ a)
      (hb' : b ≤ a') : g b = g' b := by
    obtain ⟨K, hK, hKc, h⟩ := h
    obtain ⟨L, hL, hLc, h'⟩ := h'
    obtain ⟨p, hp, hp'⟩ := hJ₂ hK hKc hL hLc
    exact ((h p hp).2 b hb).symm.trans ((h' p hp').2 b hb')
  have hlow {a b : α} {g : α → Bool} (h : Dec a g) (hb : b ≤ a) : Dec b g := by
    obtain ⟨K, hK, hKc, h⟩ := h
    exact ⟨K, hK, hKc, fun p hp ↦ ⟨(WithTop.coe_le_coe.mpr hb).trans_lt (h p hp).1,
      fun d hd ↦ (h p hp).2 d (hd.trans hb)⟩⟩
  -- the limit sequence
  obtain ⟨t, ht, htn⟩ : ∃ t : Node α, (∀ a : α, a < t.len → Dec a t.val) ∧
      ∀ a : α, (a : WithTop α) = t.len → ∀ g, ¬ Dec a g := by
    let v (a : α) : Bool := if h : ∃ g, Dec a g then h.choose a else false
    have hv {a : α} {g : α → Bool} (h : Dec a g) : ∀ b ≤ a, g b = v b := fun b hb ↦ by
      have h' : ∃ g, Dec b g := ⟨g, hlow h hb⟩
      simp only [v, dite_eq_left h']
      exact hdec h h'.choose_spec hb le_rfl
    have hvd {a : α} {g : α → Bool} (h : Dec a g) : Dec a v := by
      have h' := hv h
      obtain ⟨K, hK, hKc, h⟩ := h
      exact ⟨K, hK, hKc, fun p hp ↦ ⟨(h p hp).1, fun b hb ↦ ((h p hp).2 b hb).trans (h' b hb)⟩⟩
    by_cases hall : ∀ a, ∃ g, Dec a g
    · refine ⟨⟨⊤, v, fun a ha ↦ (WithTop.coe_ne_top (top_le_iff.mp ha)).elim⟩, fun a _ ↦ ?_,
        fun a ha ↦ (WithTop.coe_ne_top ha).elim⟩
      obtain ⟨g, hg⟩ := hall a
      exact hvd hg
    · push Not at hall
      obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min {a : α | ∀ g, ¬ Dec a g} hall
      refine ⟨⟨a, v, fun b hb ↦ ?_⟩, fun b hb ↦ ?_, fun b hb ↦ ?_⟩
      · refine dite_eq_right fun ⟨g, hg⟩ ↦ ha g (hlow hg (WithTop.coe_le_coe.mp hb))
      · by_contra hn
        exact hmin b (fun g hg ↦ hn (hvd hg)) (WithTop.coe_lt_coe.mp hb)
      · exact WithTop.coe_injective hb ▸ ha
  -- the members which do not depend on the block
  have hfree (k : W) (hk : lab k = t.len) (i) (hi : i ∈ J)
      (hik : ∀ u j, i = .inr (u, j) → t.Le u → k ∈ c j) :
      (⟨(t, k), hk⟩ : Tree lab) ∈ treeFamily lab star c i := by
    rcases i with ⟨g, a⟩ | ⟨u, j⟩
    · have hD : Dec a g := ⟨{.inl (g, a)}, singleton_subset_iff.mpr hi, countable_singleton _,
        fun p hp ↦ hp (.inl (g, a)) rfl⟩
      have hlt : (a : WithTop α) < t.len := by
        by_contra! hge
        obtain ⟨b, hb⟩ := WithTop.ne_top_iff_exists.mp (hge.trans_lt (WithTop.coe_lt_top a)).ne
        exact htn b hb g (hlow hD (WithTop.coe_le_coe.mp (hb ▸ hge)))
      exact ⟨hlt, fun b hb ↦ hdec (ht a hlt) hD hb hb⟩
    · rcases t.trichotomy u with h | ⟨h, hlt⟩ | ⟨a, ha⟩
      · exact .inl ⟨h, hik u j rfl h⟩
      · obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp hlt.ne_top
        obtain ⟨K, hK, hKc, hd⟩ := ht a (ha ▸ hlt)
        obtain ⟨p, hp, hp'⟩ := hJ₂ hK hKc (singleton_subset_iff.mpr hi) (countable_singleton _)
        obtain ⟨h1, h2⟩ := hd p hp
        rcases hp' _ rfl with ⟨h3, _⟩ | ⟨b, hb, _⟩
        · exact ((h1.trans_le h3.1).ne ha).elim
        · have hba : b < a := WithTop.coe_lt_coe.mp (ha ▸ hb.2.1)
          exact (hb.2.2.1 ((h2 b hba.le).trans (h.2 b hb.2.1).symm)).elim
      · obtain ⟨K, hK, hKc, hd⟩ := ht a ha.1
        obtain ⟨p, hp, hp'⟩ := hJ₂ hK hKc (singleton_subset_iff.mpr hi) (countable_singleton _)
        obtain ⟨h1, h2⟩ := hd p hp
        have hpa : p.val.1.SplitsAt u a := ⟨h1, ha.2.1, by rw [h2 a le_rfl]; exact ha.2.2.1,
          fun b hb ↦ (h2 b hb.le).trans (ha.2.2.2 b hb)⟩
        rcases hp' _ rfl with ⟨h3, _⟩ | ⟨b, hb, hbj⟩
        · exact (hpa.not_le h3).elim
        · exact .inr ⟨a, ha, hpa.unique hb ▸ hbj⟩
  by_cases hcase : ∃ K ⊆ J, K.Countable ∧ ∀ p : Tree lab,
      (∀ i ∈ K, p ∈ treeFamily lab star c i) → t.Le p.val.1 ∧ t.len < p.val.1.len
  · obtain ⟨K, hK, hKc, hd⟩ := hcase
    refine ⟨⟨(t, star t.len), hstar _⟩, fun i hi ↦ hfree _ (hstar _) i hi ?_⟩
    rintro u j rfl htu
    obtain ⟨p₀, hp₀⟩ := hJ K hK hKc
    obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp (hd p₀ hp₀).2.ne_top
    have hn := htn a ha (update t.val a (u.val a))
    obtain ⟨p, hp, hpn⟩ : ∃ p : Tree lab,
        (∀ i ∈ insert (.inr (u, j)) K, p ∈ treeFamily lab star c i) ∧
        ¬(a < p.val.1.len ∧ ∀ b ≤ a, p.val.1.val b = update t.val a (u.val a) b) := by
      by_contra! hall
      exact hn ⟨_, insert_subset hi hK, hKc.insert _, hall⟩
    obtain ⟨h1, h2⟩ := hd p fun i hi ↦ hp i (mem_insert_of_mem _ hi)
    have hpa : p.val.1.val a ≠ u.val a := fun he ↦ hpn ⟨ha ▸ h2, fun b hb ↦ by
      rcases hb.lt_or_eq with hb | rfl
      · rw [update_of_ne hb.ne]
        exact (h1.2 b (ha ▸ WithTop.coe_lt_coe.mpr hb)).symm
      · rw [update_self, he]⟩
    rcases hp _ (mem_insert _ _) with ⟨h3, _⟩ | ⟨b, hb, hbj⟩
    · exact (hpa (h3.2 a (ha ▸ h2))).elim
    · have hau : (a : WithTop α) < u.len := by
        refine lt_of_le_of_ne (ha ▸ htu.1) fun he ↦ ?_
        have hut : t = u := htu.eq (ha.symm.trans he)
        exact hb.not_ge (hut ▸ h1)
      have hs : p.val.1.SplitsAt u a := ⟨ha ▸ h2, hau, hpa, fun b hb ↦
        (h1.2 b (ha ▸ WithTop.coe_lt_coe.mpr hb)).symm.trans
          (htu.2 b (ha ▸ WithTop.coe_lt_coe.mpr hb))⟩
      rw [← ha, hs.unique hb]
      exact hbj
  · push Not at hcase
    have hC : ∀ K ⊆ {j | ∃ u, t.Le u ∧ .inr (u, j) ∈ J}, K.Countable →
        ∃ w, ∀ i ∈ K, w ∈ c i := by
      intro K hK hKc
      have : Nonempty (Node α) := ⟨t⟩
      have hK' : ∀ j, j ∈ K → ∃ u, t.Le u ∧ .inr (u, j) ∈ J := fun j hj ↦ hK hj
      choose! u hu huJ using hK'
      obtain ⟨p, hp, hpt⟩ := hcase ((fun j ↦ .inr (u j, j)) '' K) (image_subset_iff.mpr huJ)
        (hKc.image _)
      rcases p.val.1.trichotomy t with h | ⟨h, hlt⟩ | ⟨a, ha⟩
      · refine ⟨p.val.2, fun j hj ↦ ?_⟩
        rcases hp _ ⟨j, hj, rfl⟩ with h' | ⟨b, hb, _⟩
        · exact h'.2
        · exact (hb.not_le (h.trans (hu j hj))).elim
      · exact ((hpt h).not_gt hlt).elim
      · refine ⟨star a, fun j hj ↦ ?_⟩
        have hs : p.val.1.SplitsAt (u j) a := ⟨ha.1, ha.2.1.trans_le (hu j hj).1,
          by rw [← (hu j hj).2 a ha.2.1]; exact ha.2.2.1, fun b hb ↦ (ha.2.2.2 b hb).trans
            ((hu j hj).2 b ((WithTop.coe_lt_coe.mpr hb).trans ha.2.1))⟩
        rcases hp _ ⟨j, hj, rfl⟩ with h' | ⟨b, hb, hbj⟩
        · exact (hs.not_le h'.1).elim
        · exact hs.unique hb ▸ hbj
    obtain ⟨w, hw, h⟩ := hc _ hC t.len
    exact ⟨⟨(t, w), hw⟩, fun i hi ↦ hfree w hw i hi fun u j he htu ↦ h j ⟨u, htu, he ▸ hi⟩⟩

end TopologyByExample.OpenProblems.Resolved.LindelofSubbase
