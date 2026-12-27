/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StringMeasure.Weight
public import TopologyByExample.Forcing.AlphaModels.RealPoset

/-!
# Forcing a sequence of strings which avoids sets of finite weight

A condition consists of a finite sequence of strings, its stem, and a function which assigns to each
finite sequence of strings a set of strings of finite weight. It promises that each later extension
of a sequence `u` by one string avoids the set assigned to `u`. This is the variant of Hechler
forcing for the ideal of sets of finite weight. A condition is coded by one set of natural numbers,
whose even members describe the stem and whose odd members describe the assignment. The class of
conditions and the order are given by bounded formulas, so there is a `RealPoset`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open PartitionTight RandomGuess Encodable
open scoped ENNReal

/-- The string sequence `t` is an initial segment of the stem coded by `p`. -/
def St (p : Set ℕ) (t : List Str) : Prop := t = [] ∨ encode t + encode t ∈ p

/-- The set of strings which the condition coded by `p` assigns to `u`. -/
def Av (p : Set ℕ) (u : List Str) : Set Str := {k | encode (u, k) + encode (u, k) + 1 ∈ p}

/-- The stem coded by `p` is `s`. -/
def IsStem (p : Set ℕ) (s : List Str) : Prop := ∀ t, St p t ↔ t <+: s

/-- The codes of conditions. -/
def Cond (p : Set ℕ) : Prop := (∃ s, IsStem p s) ∧ ∀ u, weight (Av p u) ≠ ∞

/-- The sequence `t` extends `s`, and the new terms avoid the assigned sets. -/
def Reach (φ : List Str → Set Str) (s t : List Str) : Prop :=
  s <+: t ∧ ∀ u k, s <+: u → u ++ [k] <+: t → k ∉ φ u

/-- The condition coded by `p` is stronger than the condition coded by `q`. -/
def Le (p q : Set ℕ) : Prop :=
  (∀ t, St q t → St p t) ∧ (∀ u k, k ∈ Av q u → k ∈ Av p u) ∧
    ∀ s, IsStem q s → ∀ u k, s <+: u → St p (u ++ [k]) → k ∉ Av q u

variable {p q r : Set ℕ} {s t v : List Str} {φ ψ : List Str → Set Str}

theorem IsStem.unique (h : IsStem p s) (h' : IsStem p t) : s = t :=
  ((h' s).mp ((h s).mpr List.prefix_rfl)).eq_of_length_le
    ((h t).mp ((h' t).mpr List.prefix_rfl)).length_le

/-- The order in terms of the stems and the assignments. -/
theorem le_iff_reach (hp : IsStem p t) (hq : IsStem q s) :
    Le p q ↔ (∀ u, Av q u ⊆ Av p u) ∧ Reach (Av q) s t := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨fun u k ↦ h2 u k, (hp s).mp (h1 s ((hq s).mpr List.prefix_rfl)),
      fun u k hu hk ↦ h3 s hq u k hu ((hp _).mpr hk)⟩
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun r hr ↦ (hp r).mpr (((hq r).mp hr).trans h2), fun u k hk ↦ h1 u hk,
      fun s' hs' u k hu hk ↦ ?_⟩
    obtain rfl := hq.unique hs'
    exact h3 u k hu ((hp _).mp hk)

theorem Reach.refl (φ : List Str → Set Str) (s : List Str) : Reach φ s s :=
  ⟨List.prefix_rfl, fun u k hu hk ↦ by
    have := hu.length_le
    have := hk.length_le
    simp only [List.length_append, List.length_singleton] at this
    omega⟩

theorem Reach.trans (h : Reach φ s t) (h' : Reach ψ t v) (hs : ∀ u, φ u ⊆ ψ u) :
    Reach φ s v := by
  refine ⟨h.1.trans h'.1, fun u k hu hk ↦ ?_⟩
  have hu' : u <+: v := (List.prefix_append u [k]).trans hk
  rcases Nat.lt_or_ge u.length t.length with hl | hl
  · exact h.2 u k hu (List.prefix_of_prefix_length_le hk h'.1 (by simpa using hl))
  · exact fun hk' ↦ h'.2 u k (List.prefix_of_prefix_length_le h'.1 hu' hl) hk (hs u hk')

/-- One more string may be added if it is not to be avoided. -/
theorem Reach.step {k : Str} (h : k ∉ φ s) : Reach φ s (s ++ [k]) := by
  refine ⟨List.prefix_append _ _, fun u l hu hl ↦ ?_⟩
  have h1 := hu.length_le
  have h2 := hl.length_le
  simp only [List.length_append, List.length_singleton] at h2
  have h3 := hl.eq_of_length (by simp only [List.length_append, List.length_singleton]; omega)
  obtain ⟨rfl, h4⟩ := List.append_inj' h3 rfl
  obtain rfl := List.singleton_inj.mp h4
  exact h

theorem Reach.mono (h : Reach ψ s t) (hs : ∀ u, φ u ⊆ ψ u) : Reach φ s t :=
  ⟨h.1, fun u k hu hk hk' ↦ h.2 u k hu hk (hs u hk')⟩

theorem isStem_empty : IsStem ∅ [] := fun t ↦ by simp [St]

/-- The set which codes a stem and an assignment. -/
def ofPair (s : List Str) (φ : List Str → Set Str) : Set ℕ :=
  {n | (∃ t : List Str, n = encode t + encode t ∧ t <+: s) ∨
    ∃ a : List Str × Str, n = encode a + encode a + 1 ∧ a.2 ∈ φ a.1}

theorem isStem_ofPair (s : List Str) (φ : List Str → Set Str) : IsStem (ofPair s φ) s := by
  intro t
  constructor
  · rintro (rfl | ⟨t', h, ht⟩ | ⟨a, h, -⟩)
    · exact List.nil_prefix
    · obtain rfl := encode_injective (show encode t = encode t' by omega)
      exact ht
    · omega
  · exact fun h ↦ .inr (.inl ⟨t, rfl, h⟩)

theorem av_ofPair (s : List Str) (φ : List Str → Set Str) (u : List Str) :
    Av (ofPair s φ) u = φ u := by
  ext k
  constructor
  · rintro (⟨t, h, -⟩ | ⟨a, h, ha⟩)
    · omega
    · obtain rfl := encode_injective (show encode (u, k) = encode a by omega)
      exact ha
  · exact fun h ↦ .inr ⟨(u, k), rfl, h⟩

theorem cond_ofPair (s : List Str) (h : ∀ u, weight (φ u) ≠ ∞) : Cond (ofPair s φ) :=
  ⟨⟨s, isStem_ofPair s φ⟩, fun u ↦ by rw [av_ofPair]; exact h u⟩

/-- The code belongs to each arithmetically closed family which contains the assignment. -/
theorem ofPair_mem {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) (s : List Str)
    (h : Ar 𝒩 fun a : List Str × Str ↦ a.2 ∈ φ a.1) : ofPair s φ ∈ 𝒩 := by
  have h1 : Ar 𝒩 fun n : ℕ ↦ (∃ t : List Str, n = encode t + encode t ∧ t <+: s) ∨
      ∃ a : List Str × Str, n = encode a + encode a + 1 ∧ a.2 ∈ φ a.1 := by
    arith h𝒩 [h]
  unfold Ar at h1
  convert h1 using 1
  ext n
  simp [ofPair]

/-- The assignment of a condition is arithmetical in its code. -/
theorem ar_av {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) (hp : p ∈ 𝒩) :
    Ar 𝒩 fun a : List Str × Str ↦ a.2 ∈ Av p a.1 := by
  have h1 : Ar 𝒩 fun n : ℕ ↦ n ∈ p := by simpa [Ar] using hp
  simp only [Av, Set.mem_ofPred_eq]
  arith h𝒩 [h1]

/-! ### The union of two conditions with the same stem -/

theorem av_union (p q : Set ℕ) (u : List Str) : Av (p ∪ q) u = Av p u ∪ Av q u := rfl

theorem IsStem.union (hp : IsStem p s) (hq : IsStem q s) : IsStem (p ∪ q) s := fun t ↦ by
  have h : St (p ∪ q) t ↔ St p t ∨ St q t := by simp only [St, Set.mem_union]; tauto
  rw [h, hp t, hq t, or_self]

theorem Cond.union (hp : Cond p) (hq : Cond q) (h : IsStem p s) (h' : IsStem q s) :
    Cond (p ∪ q) :=
  ⟨⟨s, h.union h'⟩, fun u ↦ ne_top_of_le_ne_top (ENNReal.add_ne_top.mpr ⟨hp.2 u, hq.2 u⟩)
    (av_union p q u ▸ weight_union_le _ _)⟩

theorem union_mem {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) (hp : p ∈ 𝒩) (hq : q ∈ 𝒩) :
    p ∪ q ∈ 𝒩 := by
  rw [← compl_compl (p ∪ q), Set.compl_union]
  exact h𝒩.compl (h𝒩.inter (h𝒩.compl hp) (h𝒩.compl hq))

/-! ### Bounded formulas -/

section Formulas

variable {α : Type} [Primcodable α]

theorem par_st_left {f : α → List Str} (hf : Primrec f) :
    PAr.{u} fun G _ a ↦ St G (f a) := by
  unfold St
  parith [hf]

theorem par_st_right {f : α → List Str} (hf : Primrec f) :
    PAr.{u} fun _ U a ↦ St U (f a) := by
  unfold St
  parith [hf]

theorem par_av_left {f : α → List Str} {g : α → Str} (hf : Primrec f) (hg : Primrec g) :
    PAr.{u} fun G _ a ↦ g a ∈ Av G (f a) := by
  simp only [Av, Set.mem_ofPred_eq]
  parith [hf, hg]

theorem par_av_right {f : α → List Str} {g : α → Str} (hf : Primrec f) (hg : Primrec g) :
    PAr.{u} fun _ U a ↦ g a ∈ Av U (f a) := by
  simp only [Av, Set.mem_ofPred_eq]
  parith [hf, hg]

theorem par_isStem_left {f : α → List Str} (hf : Primrec f) :
    PAr.{u} fun G _ a ↦ IsStem G (f a) := by
  unfold IsStem
  parith [par_st_left (.snd), hf]

theorem par_isStem_right {f : α → List Str} (hf : Primrec f) :
    PAr.{u} fun _ U a ↦ IsStem U (f a) := by
  unfold IsStem
  parith [par_st_right (.snd), hf]

theorem par_cond : PAr.{u} fun G _ (_ : α) ↦ Cond G := by
  have h1 : PAr.{u} fun G _ (u : List Str) ↦ weight (Av G u) ≠ ∞ :=
    par_small (F := fun G _ u ↦ Av G u) (par_av_left .fst .snd)
  exact PAr.and (PAr.ex (P := fun G _ (_ : α) s ↦ IsStem G s) (par_isStem_left .snd))
    (PAr.all (P := fun G _ (_ : α) u ↦ weight (Av G u) ≠ ∞) (h1.comp .snd))

theorem par_le_poset : PAr.{u} fun G U (_ : α) ↦ Le G U := by
  have h1 : PAr.{u} fun G U (x : (α × List Str) × List Str × Str) ↦
      x.1.2 <+: x.2.1 → St G (x.2.1 ++ [x.2.2]) → ¬ x.2.2 ∈ Av U x.2.1 :=
    PAr.imp (PAr.listPrefix (by parith) (by parith)) (PAr.imp (par_st_left (by parith))
      (PAr.not (par_av_right (by parith) (by parith))))
  have h2 : PAr.{u} fun G U (_ : α) ↦ ∀ s : List Str, IsStem U s → ∀ x : List Str × Str,
      s <+: x.1 → St G (x.1 ++ [x.2]) → ¬ x.2 ∈ Av U x.1 :=
    PAr.all (P := fun G U (_ : α) s ↦ IsStem U s → ∀ x : List Str × Str,
      s <+: x.1 → St G (x.1 ++ [x.2]) → ¬ x.2 ∈ Av U x.1) (PAr.imp (par_isStem_right .snd)
        (PAr.all (P := fun G U (a : α × List Str) (x : List Str × Str) ↦
          a.2 <+: x.1 → St G (x.1 ++ [x.2]) → ¬ x.2 ∈ Av U x.1) h1))
  have h3 : PAr.{u} fun G U (_ : α) ↦ ∀ t : List Str, St U t → St G t :=
    PAr.all (P := fun G U (_ : α) t ↦ St U t → St G t)
      (PAr.imp (par_st_right .snd) (par_st_left .snd))
  have h4 : PAr.{u} fun G U (_ : α) ↦ ∀ x : List Str × Str, x.2 ∈ Av U x.1 → x.2 ∈ Av G x.1 :=
    PAr.all (P := fun G U (_ : α) (x : List Str × Str) ↦ x.2 ∈ Av U x.1 → x.2 ∈ Av G x.1)
      (PAr.imp (par_av_right (by parith) (by parith)) (par_av_left (by parith) (by parith)))
  refine (h3.and (h4.and h2)).of_iff fun G U _ ↦ ?_
  simp only [Le, Prod.forall]

end Formulas

/-- The poset of sequences of strings which avoid sets of finite weight. -/
def summablePoset : RealPoset.{u} where
  Cond := Cond
  Le := Le
  Stem G n := ∃ s : List Str, n = encode s ∧ IsStem G s
  par_cond := par_cond
  par_le := par_le_poset
  par_stem := PAr.ex (P := fun G _ (n : ℕ) (s : List Str) ↦ n = encode s ∧ IsStem G s)
    (PAr.and (by parith) (par_isStem_left .snd))
  refl := fun ⟨⟨_, hs⟩, _⟩ ↦ (le_iff_reach hs hs).mpr ⟨fun _ ↦ subset_rfl, .refl _ _⟩
  trans := by
    rintro G U V ⟨⟨s, hs⟩, -⟩ ⟨⟨t, ht⟩, -⟩ ⟨⟨v, hv⟩, -⟩ h1 h2
    obtain ⟨h1, h3⟩ := (le_iff_reach hs ht).mp h1
    obtain ⟨h2, h4⟩ := (le_iff_reach ht hv).mp h2
    exact (le_iff_reach hs hv).mpr ⟨fun u ↦ (h2 u).trans (h1 u), h4.trans h3 h2⟩
  empty := ⟨⟨[], isStem_empty⟩, fun u ↦ by
    rw [show Av ∅ u = ∅ from rfl]
    simp [weight]⟩
  le_empty := fun ⟨⟨_, hs⟩, _⟩ ↦ (le_iff_reach hs isStem_empty).mpr
    ⟨fun _ _ h ↦ h.elim, List.nil_prefix, fun _ _ _ _ h ↦ h⟩
  exists_stem := fun ⟨⟨s, hs⟩, _⟩ ↦ ⟨_, s, rfl, hs⟩
  join G U := G ∪ U
  ar_join h𝒩 _ _ hG hU := union_mem h𝒩 hG hU
  join_spec := by
    rintro G U _ hG hU ⟨s, rfl, hs⟩ ⟨t, h, ht⟩
    obtain rfl := encode_injective h
    have h1 := hs.union ht
    exact ⟨hG.union hU hs ht, ⟨s, rfl, h1⟩,
      (le_iff_reach h1 hs).mpr ⟨fun _ _ ↦ .inl, .refl _ _⟩,
      (le_iff_reach h1 ht).mpr ⟨fun _ _ ↦ .inr, .refl _ _⟩⟩

end TopologyByExample.Forcing.SummableLaver
