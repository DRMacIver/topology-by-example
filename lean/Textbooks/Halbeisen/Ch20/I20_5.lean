/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.5: a coherent sequence of injections of the countable ordinals

The statement asserts the existence of a sequence `⟨e_α : α < ω₁⟩` of functions, with `e α` a function from
`α` into `ω = ℕ` (the value of `e α ξ` matters only for `ξ < α < ω₁`), with three properties: each `e α`
is injective on `α`; for `α < β < ω₁` the functions `e α` and `e β` disagree at only finitely many points
of `α`; and the set of naturals missed by `e α` on `α` is infinite. This is the glossary's predicate
`IsLemma205Sequence`, the notion used by the later items on the tree `T_ω₁`.

The book's statement omits the infinite ordinals from the third clause: it is printed for `α ∈ ω`, where
it holds for every function because the image of a finite set is finite. The proof uses the clause at
infinite countable ordinals (at successors `γ + 1` and at the cofinal ordinals `γ_k` of a limit), and the
later construction of `T_ω₁` needs it there, so we assume the clause for every `α ∈ ω₁` (an erratum).
The repaired statement implies the literal one.

The sequence is a total function `Ordinal.{0} → Ordinal.{0} → ℕ`, as in the glossary's convention for
Chapter 20. The sequence is built by transfinite recursion: at each `α < ω₁` a function on `α` is chosen
that agrees with all earlier members up to finitely many points, is injective, and misses infinitely many
naturals. Successor steps add one point with a fresh value. At a limit, the values are repaired piece by
piece along a cofinal `ω`-sequence, with fresh values drawn from an infinite set that is almost disjoint from
all earlier ranges.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Classical

/-! ### Small rewriting facts -/

private lemma ite_of_pos {c : Prop} [Decidable c] {α : Type*} {a b : α} (h : c) :
    (if c then a else b) = a :=
  by simp [h]

private lemma ite_of_neg {c : Prop} [Decidable c] {α : Type*} {a b : α} (h : ¬c) :
    (if c then a else b) = b :=
  by simp [h]

private lemma dite_of_pos {c : Prop} [Decidable c] {α : Sort*} {t : c → α} {e : ¬c → α} (h : c) :
    dite c t e = t h := by
  simp [h]

private lemma not_lt_zero_ord (ξ : Ordinal.{0}) : ¬ ξ < 0 :=
  not_lt.2 bot_le

/-! ### Finite sets arising from coherence -/

private lemma finite_image_diff {f g : Ordinal.{0} → ℕ} {γ δ : Ordinal.{0}} (hle : γ ≤ δ)
    (hD : {ξ | ξ < γ ∧ f ξ ≠ g ξ}.Finite) : (f '' Iio γ \ g '' Iio δ).Finite := by
  refine (hD.image f).subset ?_
  rintro y ⟨⟨ξ, hξ, rfl⟩, hy⟩
  exact ⟨ξ, ⟨hξ, fun h => hy ⟨ξ, lt_of_lt_of_le hξ hle, h.symm⟩⟩, rfl⟩

/-- The points of `I` whose `g`-value lies in `T`. -/
private abbrev pieceBad (I : Set Ordinal.{0}) (g : Ordinal.{0} → ℕ) (T : Set ℕ) : Set Ordinal.{0} :=
  {ξ | ξ ∈ I ∧ g ξ ∈ T}

private lemma finite_pieceBad {g : Ordinal.{0} → ℕ} {I : Set Ordinal.{0}}
    (hg : InjOn g I) {T : Set ℕ} (hT : (T ∩ g '' I).Finite) : (pieceBad I g T).Finite := by
  have hinj : InjOn g (pieceBad I g T) := hg.mono (fun x hx => hx.1)
  refine Set.Finite.of_finite_image (hT.subset ?_) hinj
  rintro y ⟨x, hx, rfl⟩
  exact ⟨hx.2, x, hx.1, rfl⟩

/-- An injection of a finite set into an infinite set of naturals. -/
private lemma exists_injOn_finite_into {ι : Type*} {s : Set ι} (hs : s.Finite) {S : Set ℕ}
    (hS : S.Infinite) : ∃ φ : ι → ℕ, (∀ x ∈ s, φ x ∈ S) ∧ InjOn φ s := by
  classical
  obtain ⟨t, hts, htc⟩ := hS.exists_subset_card_eq hs.toFinset.card
  have e : hs.toFinset ≃ t := Fintype.equivOfCardEq (by simp [htc])
  refine ⟨fun x => if h : x ∈ hs.toFinset then ((e ⟨x, h⟩ : t) : ℕ) else 0, ?_, ?_⟩
  · intro x hx
    have hx' : x ∈ hs.toFinset := hs.mem_toFinset.2 hx
    simp only [dite_of_pos hx']
    exact hts (e ⟨x, hx'⟩).2
  · intro x hx y hy hxy
    have hx' : x ∈ hs.toFinset := hs.mem_toFinset.2 hx
    have hy' : y ∈ hs.toFinset := hs.mem_toFinset.2 hy
    simp only [dite_of_pos hx', dite_of_pos hy'] at hxy
    have h2 : (⟨x, hx'⟩ : hs.toFinset) = ⟨y, hy'⟩ := e.injective (Subtype.ext hxy)
    exact congrArg Subtype.val h2

/-! ### A diagonal set almost disjoint from a chain of sets -/

private def diagSet (B : ℕ → Set ℕ) (n : ℕ) : Set ℕ := (⋃ j ∈ Set.Iic n, B j)ᶜ

private lemma diagSet_infinite {B : ℕ → Set ℕ} (hco : ∀ n, (univ \ B n).Infinite)
    (hfin : ∀ j n, j ≤ n → (B j \ B n).Finite) (n : ℕ) : (diagSet B n).Infinite := by
  have hfu : (⋃ j ∈ Set.Iic n, (B j \ B n)).Finite :=
    (Set.finite_Iic n).biUnion fun j hj => hfin j n (Set.mem_Iic.1 hj)
  refine Set.Infinite.mono ?_ ((hco n).sdiff hfu)
  intro x hx
  obtain ⟨hx1, hx2⟩ := hx
  unfold diagSet
  intro hmem
  obtain ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.1 hmem
  exact hx2 (Set.mem_iUnion₂.2 ⟨j, hj, hxj, hx1.2⟩)

open scoped Classical in
private noncomputable def diagStep (B : ℕ → Set ℕ) (n prev : ℕ) : ℕ :=
  if h : ∃ x, x ∈ diagSet B n ∧ prev < x then Classical.choose h else 0

open scoped Classical in
private noncomputable def diagSeq (B : ℕ → Set ℕ) : ℕ → ℕ
  | 0 => diagStep B 0 0
  | n + 1 => diagStep B (n + 1) (diagSeq B n)

private lemma diagStep_spec {B : ℕ → Set ℕ} (hco : ∀ n, (univ \ B n).Infinite)
    (hfin : ∀ j n, j ≤ n → (B j \ B n).Finite) (n prev : ℕ) :
    diagStep B n prev ∈ diagSet B n ∧ prev < diagStep B n prev := by
  have h : ∃ x, x ∈ diagSet B n ∧ prev < x := by
    obtain ⟨x, hx, hlt⟩ := (diagSet_infinite hco hfin n).exists_gt prev
    exact ⟨x, hx, hlt⟩
  unfold diagStep
  rw [dite_of_pos h]
  exact Classical.choose_spec h

private lemma exists_diagonal (B : ℕ → Set ℕ) (hco : ∀ n, (univ \ B n).Infinite)
    (hfin : ∀ j n, j ≤ n → (B j \ B n).Finite) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ j, (range a ∩ B j).Finite := by
  have hspec := diagStep_spec hco hfin
  have ha_mem : ∀ n, diagSeq B n ∈ diagSet B n := by
    intro n
    cases n with
    | zero => exact (hspec 0 0).1
    | succ m => exact (hspec (m + 1) (diagSeq B m)).1
  have hmono : StrictMono (diagSeq B) := by
    apply strictMono_nat_of_lt_succ
    intro n
    exact (hspec (n + 1) (diagSeq B n)).2
  refine ⟨diagSeq B, hmono, fun j => ?_⟩
  refine ((Set.finite_Iio j).image (diagSeq B)).subset ?_
  rintro y ⟨⟨n, rfl⟩, hy⟩
  refine ⟨n, ?_, rfl⟩
  by_contra hnj
  have hjn : j ≤ n := le_of_not_gt hnj
  exact (show diagSeq B n ∉ ⋃ j' ∈ Set.Iic n, B j' from ha_mem n)
    (Set.mem_iUnion₂.2 ⟨j, Set.mem_Iic.2 hjn, hy⟩)

/-! ### The piece lemma: repairing a finite part of a function -/

open scoped Classical in
private lemma exists_piece (I : Set Ordinal.{0}) (g : Ordinal.{0} → ℕ) (hg : InjOn g I)
    (T S : Set ℕ) (hS : S.Infinite) (hT : (T ∩ g '' I).Finite) (hST : (S ∩ T).Finite)
    (hSg : (S ∩ g '' I).Finite) :
    ∃ Q : Ordinal.{0} → ℕ, (∀ ξ ∈ I, Q ξ ∉ T) ∧ InjOn Q I ∧
      {ξ | ξ ∈ I ∧ Q ξ ≠ g ξ}.Finite := by
  have hbadf : (pieceBad I g T).Finite := finite_pieceBad hg hT
  have hS'inf : (S \ ((S ∩ T) ∪ (S ∩ g '' I))).Infinite := hS.sdiff (hST.union hSg)
  obtain ⟨φ, hφS, hφinj⟩ := exists_injOn_finite_into hbadf hS'inf
  have hS'notT : ∀ x ∈ S \ ((S ∩ T) ∪ (S ∩ g '' I)), x ∉ T := fun x hx hxT =>
    hx.2 (Or.inl ⟨hx.1, hxT⟩)
  have hS'notg : ∀ x ∈ S \ ((S ∩ T) ∪ (S ∩ g '' I)), ∀ ξ ∈ I, x ≠ g ξ :=
    fun x hx ξ hξ hxg => hx.2 (Or.inr ⟨hx.1, ξ, hξ, hxg.symm⟩)
  refine ⟨fun ξ => if ξ ∈ pieceBad I g T then φ ξ else g ξ, ?_, ?_, ?_⟩
  · intro ξ hξ
    show (if ξ ∈ pieceBad I g T then φ ξ else g ξ) ∉ T
    by_cases hb : ξ ∈ pieceBad I g T
    · rw [ite_of_pos hb]
      exact hS'notT _ (hφS ξ hb)
    · rw [ite_of_neg hb]
      exact fun h => hb ⟨hξ, h⟩
  · intro ξ hξ η hη heq
    have heq' : (if ξ ∈ pieceBad I g T then φ ξ else g ξ) =
        (if η ∈ pieceBad I g T then φ η else g η) := heq
    by_cases hb1 : ξ ∈ pieceBad I g T <;> by_cases hb2 : η ∈ pieceBad I g T
    · rw [ite_of_pos hb1, ite_of_pos hb2] at heq'
      exact hφinj hb1 hb2 heq'
    · rw [ite_of_pos hb1, ite_of_neg hb2] at heq'
      exact absurd heq' (hS'notg _ (hφS ξ hb1) η hη)
    · rw [ite_of_neg hb1, ite_of_pos hb2] at heq'
      exact absurd heq'.symm (hS'notg _ (hφS η hb2) ξ hξ)
    · rw [ite_of_neg hb1, ite_of_neg hb2] at heq'
      exact hg hξ hη heq'
  · refine hbadf.subset ?_
    rintro ξ ⟨hξ, hne⟩
    by_cases hb : ξ ∈ pieceBad I g T
    · exact hb
    · exact absurd (show (if ξ ∈ pieceBad I g T then φ ξ else g ξ) = g ξ from ite_of_neg hb) hne

/-! ### The hypotheses of the construction -/

/-- The hypothesis on a family `E` of functions on the ordinals below `α`: each member is injective
on its domain with infinite range complement, and any two members agree off finitely many points. -/
abbrev HypSeq (α : Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) : Prop :=
  (∀ γ < α, InjOn (E γ) (Iio γ) ∧ (univ \ E γ '' Iio γ).Infinite) ∧
    ∀ γ δ, γ ≤ δ → δ < α → {ξ | ξ < γ ∧ E γ ξ ≠ E δ ξ}.Finite

/-- A function `f` is a good extension at `α` of the family `E`. -/
abbrev OkExt (α : Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) (f : Ordinal.{0} → ℕ) : Prop :=
  InjOn f (Iio α) ∧ (∀ γ < α, {ξ | ξ < γ ∧ f ξ ≠ E γ ξ}.Finite) ∧ (univ \ f '' Iio α).Infinite

private lemma okExt_congr {α : Ordinal.{0}} {E E' : Ordinal.{0} → Ordinal.{0} → ℕ}
    (h : ∀ γ < α, E γ = E' γ) {f : Ordinal.{0} → ℕ} (hf : OkExt α E f) : OkExt α E' f := by
  refine ⟨hf.1, fun γ hγ => ?_, hf.2.2⟩
  rw [← h γ hγ]
  exact hf.2.1 γ hγ

/-! ### Successor step -/

open scoped Classical in
private lemma ok_succ (γ : Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ)
    (hE : HypSeq (Order.succ γ) E) : ∃ f, OkExt (Order.succ γ) E f := by
  have hγ : γ < Order.succ γ := Order.lt_succ γ
  obtain ⟨hinj, hco⟩ := hE.1 γ hγ
  obtain ⟨n, hn⟩ := hco.nonempty
  have hnot : n ∉ E γ '' Iio γ := hn.2
  have hle : ∀ ξ, ξ < Order.succ γ → ξ = γ ∨ ξ < γ :=
    fun ξ hξ => (Order.le_of_lt_succ hξ).eq_or_lt
  set f : Ordinal.{0} → ℕ := fun ξ => if ξ = γ then n else E γ ξ with hf
  have hf_lt : ∀ ξ, ξ < γ → f ξ = E γ ξ := fun ξ hξ => ite_of_neg (ne_of_lt hξ)
  have hf_γ : f γ = n := ite_of_pos rfl
  refine ⟨f, ?_, ?_, ?_⟩
  · intro ξ hξ η hη h
    rcases hle ξ hξ with h1 | h1 <;> rcases hle η hη with h2 | h2
    · exact h1.trans h2.symm
    · rw [h1, hf_γ, hf_lt η h2] at h
      exact (hnot ⟨η, h2, h.symm⟩).elim
    · rw [h2, hf_γ, hf_lt ξ h1] at h
      exact (hnot ⟨ξ, h1, h⟩).elim
    · rw [hf_lt ξ h1, hf_lt η h2] at h
      exact hinj h1 h2 h
  · intro δ hδ
    have hδγ : δ ≤ γ := Order.le_of_lt_succ hδ
    refine (hE.2 δ γ hδγ hγ).subset ?_
    rintro ξ ⟨hξδ, hne⟩
    have hξγ : ξ < γ := lt_of_lt_of_le hξδ hδγ
    exact ⟨hξδ, fun h => hne (by rw [hf_lt ξ hξγ, h])⟩
  · have hsub : (univ \ E γ '' Iio γ) \ {n} ⊆ univ \ f '' Iio (Order.succ γ) := by
      rintro x ⟨⟨_, hx⟩, hxn⟩
      refine ⟨mem_univ _, ?_⟩
      rintro ⟨ξ, hξ, hfx⟩
      rcases hle ξ hξ with h1 | h1
      · exact hxn (by rw [mem_singleton_iff, ← hfx, h1, hf_γ])
      · exact hx ⟨ξ, h1, by rw [← hfx, hf_lt ξ h1]⟩
    exact Set.Infinite.mono hsub (hco.sdiff (Set.finite_singleton n))

/-! ### Cofinal sequences in countable limits -/

private noncomputable def cofSeq (g : ℕ → Ordinal.{0}) : ℕ → Ordinal.{0}
  | 0 => 0
  | k + 1 => Order.succ (max (cofSeq g k) (g k))

private lemma exists_cofinal (α : Ordinal.{0}) (hα : α < omegaOne) (hlim : Order.IsSuccLimit α) :
    ∃ γ : ℕ → Ordinal.{0}, γ 0 = 0 ∧ Monotone γ ∧ (∀ k, γ k < α) ∧ ∀ ξ < α, ∃ k, ξ < γ k := by
  have hα' : α < Ordinal.omega 1 := by
    unfold omegaOne at hα
    rwa [Cardinal.ord_aleph] at hα
  have hc : (Iio α).Countable := Cardinal.countable_Iio_of_lt_omega_one hα'

  have hpos : (0 : Ordinal.{0}) < α := lt_trans zero_lt_one (Ordinal.one_lt_of_isSuccLimit hlim)
  have : Countable (Iio α) := hc.to_subtype
  have : Nonempty (Iio α) := ⟨⟨0, hpos⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iio α)
  have hg : ∀ k, (e k : Ordinal.{0}) < α := fun k => (e k).2
  have hcov : ∀ ξ < α, ∃ k, ξ = (e k : Ordinal.{0}) := by
    intro ξ hξ
    obtain ⟨k, hk⟩ := he ⟨ξ, hξ⟩
    exact ⟨k, by rw [hk]⟩
  have hlt : ∀ k, cofSeq (fun k => (e k : Ordinal.{0})) k < α := by
    intro k
    induction k with
    | zero => exact hpos
    | succ k ih => exact hlim.succ_lt (max_lt ih (hg k))
  refine ⟨cofSeq (fun k => (e k : Ordinal.{0})), rfl, monotone_nat_of_le_succ fun k => ?_,
    hlt, fun ξ hξ => ?_⟩
  · show cofSeq (fun k => (e k : Ordinal.{0})) k ≤
      Order.succ (max (cofSeq (fun k => (e k : Ordinal.{0})) k) (e k : Ordinal.{0}))
    exact le_trans (le_max_left _ _) (Order.le_succ _)
  · obtain ⟨k, rfl⟩ := hcov ξ hξ
    exact ⟨k + 1, lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _)⟩

/-! ### The repaired sequence along a cofinal chain -/

/-- The pieces `[γ_k, γ_{k+1})` of the limit step. -/
abbrev pieceSet (γs : ℕ → Ordinal.{0}) (k : ℕ) : Set Ordinal.{0} :=
  {ξ | γs k ≤ ξ ∧ ξ < γs (k + 1)}

/-- The forbidden values of the piece `k`: the values already used below `γ_k`, and `A1`. -/
abbrev pieceT (γs : ℕ → Ordinal.{0}) (A1 : Set ℕ) (k : ℕ) (F : Ordinal.{0} → ℕ) : Set ℕ :=
  (F '' Iio (γs k)) ∪ A1

private def pieceSpec (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ)
    (k : ℕ) (F Q : Ordinal.{0} → ℕ) : Prop :=
  (∀ ξ ∈ pieceSet γs k, Q ξ ∉ pieceT γs A1 k F) ∧ InjOn Q (pieceSet γs k) ∧
    {ξ | ξ ∈ pieceSet γs k ∧ Q ξ ≠ E (γs (k + 1)) ξ}.Finite

open scoped Classical in
private noncomputable def pieceChoice (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ)
    (A1 : Set ℕ) (k : ℕ) (F : Ordinal.{0} → ℕ) : Ordinal.{0} → ℕ :=
  if h : ∃ Q, pieceSpec γs E A1 k F Q then Classical.choose h else F

open scoped Classical in
private noncomputable def seqF (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ)
    (A1 : Set ℕ) : ℕ → Ordinal.{0} → ℕ
  | 0 => fun _ => 0
  | k + 1 => fun ξ =>
    if ξ ∈ pieceSet γs k then pieceChoice γs E A1 k (seqF γs E A1 k) ξ else seqF γs E A1 k ξ

private lemma seqF_succ (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ)
    (k : ℕ) (ξ : Ordinal.{0}) :
    seqF γs E A1 (k + 1) ξ = if ξ ∈ pieceSet γs k then
      pieceChoice γs E A1 k (seqF γs E A1 k) ξ else seqF γs E A1 k ξ := rfl

private lemma seqF_succ_lt (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ)
    (k : ℕ) (ξ : Ordinal.{0}) (hξ : ξ < γs k) :
    seqF γs E A1 (k + 1) ξ = seqF γs E A1 k ξ := by
  have hn : ¬ (ξ ∈ pieceSet γs k) := fun h => not_le.2 hξ h.1
  rw [seqF_succ, ite_of_neg hn]

private lemma seqF_stable (γs : ℕ → Ordinal.{0}) (hmono : Monotone γs)
    (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ) (k : ℕ) (ξ : Ordinal.{0}) (hξ : ξ < γs k)
    (m : ℕ) (hm : k ≤ m) : seqF γs E A1 m ξ = seqF γs E A1 k ξ := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hm
  clear hm
  induction d with
  | zero => rfl
  | succ d ih =>
    show seqF γs E A1 (k + d + 1) ξ = _
    rw [seqF_succ_lt γs E A1 (k + d) ξ (lt_of_lt_of_le hξ (hmono (Nat.le_add_right k d)))]
    exact ih

/-- The invariant of the stage `k`: injective on `γ_k`, values avoid `A1`, and eventually equal to
`E γ_k`. -/
abbrev SeqInv (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ) (k : ℕ)
    (F : Ordinal.{0} → ℕ) : Prop :=
  InjOn F (Iio (γs k)) ∧ (∀ ξ < γs k, F ξ ∉ A1) ∧ {ξ | ξ < γs k ∧ F ξ ≠ E (γs k) ξ}.Finite

open scoped Classical in
private lemma seqF_inv (γs : ℕ → Ordinal.{0}) (α : Ordinal.{0})
    (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 A2 : Set ℕ) (h0 : γs 0 = 0) (hmono : Monotone γs)
    (hlt : ∀ k, γs k < α) (hE : HypSeq α E)
    (hA1fin : ∀ j, (A1 ∩ E (γs j) '' Iio (γs j)).Finite)
    (hA2fin : ∀ j, (A2 ∩ E (γs j) '' Iio (γs j)).Finite)
    (hdisj : ∀ x ∈ A2, x ∉ A1) (hA2inf : A2.Infinite) (k : ℕ) :
    SeqInv γs E A1 k (seqF γs E A1 k) := by
  induction k with
  | zero =>
    have hz : ∀ ξ, ¬ ξ < γs 0 := fun ξ hξ => by
      rw [h0] at hξ
      exact not_lt_zero_ord ξ hξ
    refine ⟨?_, ?_, ?_⟩
    · intro ξ hξ
      exact absurd hξ (hz ξ)
    · intro ξ hξ
      exact absurd hξ (hz ξ)
    · exact Set.Finite.subset Set.finite_empty (fun ξ hξ => absurd hξ.1 (hz ξ))
  | succ k ih =>
    obtain ⟨hinjk, hA1k, hfink⟩ := ih
    have hlt1 : ∀ ξ, ξ < γs (k + 1) → ξ < γs k ∨ ξ ∈ pieceSet γs k := by
      intro ξ hξ
      by_cases h : ξ < γs k
      · exact Or.inl h
      · exact Or.inr ⟨not_lt.1 h, hξ⟩
    have hgI : InjOn (E (γs (k + 1))) (pieceSet γs k) :=
      (hE.1 _ (hlt (k + 1))).1.mono (fun ξ hξ => hξ.2)
    have hDfin : {η | η < γs k ∧ seqF γs E A1 k η ≠ E (γs (k + 1)) η}.Finite := by
      refine ((hfink.union (hE.2 (γs k) (γs (k + 1)) (hmono (Nat.le_succ k))
        (hlt (k + 1)))).subset ?_)
      rintro η ⟨hη, hne⟩
      by_cases h : seqF γs E A1 k η = E (γs k) η
      · exact Or.inr ⟨hη, fun h' => hne (h.trans h')⟩
      · exact Or.inl ⟨hη, h⟩
    set F := seqF γs E A1 k with hF
    have hRg : ((F '' Iio (γs k)) ∩ (E (γs (k + 1)) '' pieceSet γs k)).Finite := by
      refine (hDfin.image F).subset ?_
      rintro y ⟨⟨η, hη, rfl⟩, ⟨ξ, hξ, hgx⟩⟩
      refine ⟨η, ⟨hη, ?_⟩, rfl⟩
      intro hFg
      have hηlt : η < γs (k + 1) := lt_of_lt_of_le hη (hmono (Nat.le_succ k))
      have heq : η = ξ := (hE.1 _ (hlt (k + 1))).1 hηlt hξ.2 (hFg.symm.trans hgx.symm)
      rw [heq] at hη
      exact absurd hξ.1 (not_le.2 hη)
    have hT : ((pieceT γs A1 k F) ∩ (E (γs (k + 1)) '' pieceSet γs k)).Finite := by
      refine (hRg.union (hA1fin (k + 1))).subset ?_
      rintro y ⟨hyT, ⟨ξ, hξ, hgy⟩⟩
      rcases hyT with hyR | hyA
      · exact Or.inl ⟨hyR, ⟨ξ, hξ, hgy⟩⟩
      · exact Or.inr ⟨hyA, ξ, hξ.2, hgy⟩
    have hST : (A2 ∩ pieceT γs A1 k F).Finite := by
      refine ((hA2fin k).union (hfink.image F)).subset ?_
      rintro y ⟨hyA2, hyT⟩
      rcases hyT with ⟨η, hη, rfl⟩ | hyA1
      · by_cases h : F η = E (γs k) η
        · exact Or.inl ⟨hyA2, η, hη, h.symm⟩
        · exact Or.inr ⟨η, ⟨hη, h⟩, rfl⟩
      · exact absurd hyA1 (hdisj _ hyA2)
    have hSg : (A2 ∩ E (γs (k + 1)) '' pieceSet γs k).Finite := by
      refine (hA2fin (k + 1)).subset ?_
      rintro y ⟨hyA, ⟨ξ, hξ, hgy⟩⟩
      exact ⟨hyA, ξ, hξ.2, hgy⟩
    have hex : ∃ Q, pieceSpec γs E A1 k F Q := by
      obtain ⟨Q, hQ1, hQ2, hQ3⟩ := exists_piece (pieceSet γs k) (E (γs (k + 1))) hgI
        (pieceT γs A1 k F) A2 hA2inf hT hST hSg
      exact ⟨Q, hQ1, hQ2, hQ3⟩
    have hP : pieceSpec γs E A1 k F (pieceChoice γs E A1 k F) := by
      unfold pieceChoice
      rw [dite_of_pos hex]
      exact Classical.choose_spec hex
    obtain ⟨hP1, hP2, hP3⟩ := hP
    have hG_lt : ∀ ξ, ξ < γs k → seqF γs E A1 (k + 1) ξ = F ξ :=
      fun ξ hξ => seqF_succ_lt γs E A1 k ξ hξ
    have hG_pc : ∀ ξ ∈ pieceSet γs k,
        seqF γs E A1 (k + 1) ξ = pieceChoice γs E A1 k F ξ := fun ξ hξ => by
      rw [seqF_succ, ite_of_pos hξ]
    refine ⟨?_, ?_, ?_⟩
    · intro ξ hξ η hη heq
      rcases hlt1 ξ hξ with h1 | h1 <;> rcases hlt1 η hη with h2 | h2
      · rw [hG_lt ξ h1, hG_lt η h2] at heq
        exact hinjk h1 h2 heq
      · rw [hG_lt ξ h1, hG_pc η h2] at heq
        exact (hP1 η h2 (Or.inl ⟨ξ, h1, heq⟩)).elim
      · rw [hG_pc ξ h1, hG_lt η h2] at heq
        exact (hP1 ξ h1 (Or.inl ⟨η, h2, heq.symm⟩)).elim
      · rw [hG_pc ξ h1, hG_pc η h2] at heq
        exact hP2 h1 h2 heq
    · intro ξ hξ hA
      rcases hlt1 ξ hξ with h1 | h1
      · rw [hG_lt ξ h1] at hA
        exact hA1k ξ h1 hA
      · rw [hG_pc ξ h1] at hA
        exact hP1 ξ h1 (Or.inr hA)
    · refine (((hfink.union (hE.2 (γs k) (γs (k + 1)) (hmono (Nat.le_succ k)) (hlt (k + 1)))).union
        hP3).subset ?_)
      rintro ξ ⟨hξ, hne⟩
      rcases hlt1 ξ hξ with h1 | h1
      · rw [hG_lt ξ h1] at hne
        by_cases h2 : F ξ = E (γs k) ξ
        · exact Or.inl (Or.inr ⟨h1, fun h' => hne (by rw [h2, h'])⟩)
        · exact Or.inl (Or.inl ⟨h1, h2⟩)
      · rw [hG_pc ξ h1] at hne
        exact Or.inr ⟨h1, hne⟩

/-- The sequence `f ξ = seqF k ξ` for any stage `k` with `ξ < γ_k`. -/
private noncomputable def limitFn (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ)
    (A1 : Set ℕ) (ξ : Ordinal.{0}) : ℕ :=
  if h : ∃ k, ξ < γs k then seqF γs E A1 (Nat.find h) ξ else 0

private lemma limitFn_eq (γs : ℕ → Ordinal.{0}) (hmono : Monotone γs)
    (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ) (m : ℕ) (ξ : Ordinal.{0}) (hξ : ξ < γs m) :
    limitFn γs E A1 ξ = seqF γs E A1 m ξ := by
  have h : ∃ k, ξ < γs k := ⟨m, hξ⟩
  unfold limitFn
  rw [dite_of_pos h]
  exact (seqF_stable γs hmono E A1 (Nat.find h) ξ (Nat.find_spec h) m
    (Nat.find_min' h hξ)).symm

/-- The limit step: a good extension at a countable limit. -/
private lemma ok_limit (α : Ordinal.{0}) (hα : α < omegaOne) (hlim : Order.IsSuccLimit α)
    (E : Ordinal.{0} → Ordinal.{0} → ℕ) (hE : HypSeq α E) : ∃ f, OkExt α E f := by
  obtain ⟨γs, h0, hmono, hlt, hcof⟩ := exists_cofinal α hα hlim
  have hcoh : ∀ j n, j ≤ n → {ξ | ξ < γs j ∧ E (γs j) ξ ≠ E (γs n) ξ}.Finite :=
    fun j n h => hE.2 _ _ (hmono h) (hlt n)
  obtain ⟨a, hamono, hadiag⟩ := exists_diagonal (fun j => E (γs j) '' Iio (γs j))
    (fun j => (hE.1 _ (hlt j)).2) (fun j n h => finite_image_diff (hmono h) (hcoh j n h))
  set A1 : Set ℕ := range (fun n => a (2 * n)) with hA1
  set A2 : Set ℕ := range (fun n => a (2 * n + 1)) with hA2
  have hA1inf : A1.Infinite := Set.infinite_range_of_injective (fun m n h => by
    have := hamono.injective h
    omega)
  have hA2inf : A2.Infinite := Set.infinite_range_of_injective (fun m n h => by
    have := hamono.injective h
    omega)
  have hdisj : ∀ x ∈ A2, x ∉ A1 := by
    rintro x ⟨m, rfl⟩ ⟨n, hn⟩
    have := hamono.injective hn
    omega
  have hA1fin : ∀ j, (A1 ∩ E (γs j) '' Iio (γs j)).Finite := fun j =>
    (hadiag j).subset (fun x hx => by
      obtain ⟨⟨n, hn⟩, hxB⟩ := hx
      exact ⟨⟨2 * n, hn⟩, hxB⟩)
  have hA2fin : ∀ j, (A2 ∩ E (γs j) '' Iio (γs j)).Finite := fun j =>
    (hadiag j).subset (fun x hx => by
      obtain ⟨⟨n, hn⟩, hxB⟩ := hx
      exact ⟨⟨2 * n + 1, hn⟩, hxB⟩)
  have hinv : ∀ k, SeqInv γs E A1 k (seqF γs E A1 k) := fun k =>
    seqF_inv γs α E A1 A2 h0 hmono hlt hE hA1fin hA2fin hdisj hA2inf k
  refine ⟨limitFn γs E A1, ?_, ?_, ?_⟩
  · intro ξ hξ η hη heq
    obtain ⟨k1, hk1⟩ := hcof ξ hξ
    obtain ⟨k2, hk2⟩ := hcof η hη
    have hm1 : ξ < γs (max k1 k2) := lt_of_lt_of_le hk1 (hmono (le_max_left _ _))
    have hm2 : η < γs (max k1 k2) := lt_of_lt_of_le hk2 (hmono (le_max_right _ _))
    rw [limitFn_eq γs hmono E A1 _ ξ hm1, limitFn_eq γs hmono E A1 _ η hm2] at heq
    exact (hinv (max k1 k2)).1 hm1 hm2 heq
  · intro γ' hγ'
    obtain ⟨k, hk⟩ := hcof γ' hγ'
    have hflip : {ξ | ξ < γ' ∧ E (γs k) ξ ≠ E γ' ξ}.Finite :=
      (hE.2 γ' (γs k) hk.le (hlt k)).subset (fun ξ hξ => ⟨hξ.1, fun h => hξ.2 h.symm⟩)
    refine (((hinv k).2.2).union hflip).subset ?_
    rintro ξ ⟨hξ, hne⟩
    have hξk : ξ < γs k := lt_trans hξ hk
    rw [limitFn_eq γs hmono E A1 k ξ hξk] at hne
    by_cases h : seqF γs E A1 k ξ = E (γs k) ξ
    · exact Or.inr ⟨hξ, fun h' => hne (by rw [h, h'])⟩
    · exact Or.inl ⟨hξk, h⟩
  · refine Set.Infinite.mono ?_ hA1inf
    intro x hx
    refine ⟨mem_univ _, ?_⟩
    rintro ⟨ξ, hξ, hfx⟩
    obtain ⟨k, hk⟩ := hcof ξ hξ
    rw [limitFn_eq γs hmono E A1 k ξ hk] at hfx
    exact (hinv k).2.1 ξ hk (by rw [hfx]; exact hx)

/-- Every countable stage has a good extension. -/
private lemma ok_exists (α : Ordinal.{0}) (hα : α < omegaOne)
    (E : Ordinal.{0} → Ordinal.{0} → ℕ) (hE : HypSeq α E) : ∃ f, OkExt α E f := by
  rcases Ordinal.zero_or_succ_or_isSuccLimit α with h0 | ⟨γ, rfl⟩ | hlim
  · subst h0
    refine ⟨fun _ => 0, ?_, ?_, ?_⟩
    · intro ξ hξ
      exact absurd hξ (not_lt_zero_ord ξ)
    · intro γ hγ
      exact absurd hγ (not_lt_zero_ord γ)
    · have hI : Iio (0 : Ordinal.{0}) = ∅ := by
        ext ξ
        exact ⟨fun h => absurd h (not_lt_zero_ord ξ), fun h => False.elim h⟩
      rw [hI, Set.image_empty, Set.sdiff_empty]
      exact Set.infinite_univ
  · exact ok_succ γ E hE
  · exact ok_limit α hα hlim E hE

/-! ### The transfinite recursion -/

/-- One recursion step: a good extension of the family below `α`, chosen when one exists. -/
private noncomputable def stepFn (α : Ordinal.{0})
    (R : ∀ y : Ordinal.{0}, y < α → (Ordinal.{0} → ℕ)) : Ordinal.{0} → ℕ :=
  if h : ∃ f, OkExt α (fun γ => if hγ : γ < α then R γ hγ else fun _ => 0) f then
    Classical.choose h else fun _ => 0

/-- The sequence of functions, by well-founded recursion on the ordinals. -/
private noncomputable def seqE : Ordinal.{0} → Ordinal.{0} → ℕ :=
  fun α => WellFounded.fix (C := fun _ => Ordinal.{0} → ℕ) wellFounded_lt
    (fun α R => stepFn α R) α

private lemma seqE_eq (α : Ordinal.{0}) : seqE α = stepFn α (fun y _ => seqE y) :=
  WellFounded.fix_eq _ _ α

private lemma seqE_ok (α : Ordinal.{0}) : α < omegaOne → OkExt α seqE (seqE α) := by
  refine WellFoundedLT.induction (motive := fun α => α < omegaOne → OkExt α seqE (seqE α)) α ?_
  intro α ih hα
  have hok : ∀ γ < α, OkExt γ seqE (seqE γ) := fun γ hγ => ih γ hγ (lt_trans hγ hα)
  have hyp : HypSeq α seqE := by
    refine ⟨fun γ hγ => ⟨(hok γ hγ).1, (hok γ hγ).2.2⟩, fun γ δ hγδ hδ => ?_⟩
    rcases eq_or_lt_of_le hγδ with h | h
    · rw [h]
      exact Set.finite_empty.subset (fun ξ hξ => absurd rfl hξ.2)
    · exact ((hok δ hδ).2.1 γ h).subset (fun ξ hξ => ⟨hξ.1, fun h' => hξ.2 h'.symm⟩)
  have key : ∀ (R : ∀ y : Ordinal.{0}, y < α → (Ordinal.{0} → ℕ)),
      (∀ γ (hγ : γ < α), R γ hγ = seqE γ) → OkExt α seqE (stepFn α R) := by
    intro R hR
    obtain ⟨f0, hf0⟩ := ok_exists α hα seqE hyp
    have hex : ∃ f, OkExt α (fun γ => if hγ : γ < α then R γ hγ else fun _ => 0) f :=
      ⟨f0, okExt_congr (fun γ hγ => by simp [hγ, hR γ hγ]) hf0⟩
    unfold stepFn
    rw [dite_of_pos hex]
    exact okExt_congr (fun γ hγ => by simp [hγ, hR γ hγ]) (Classical.choose_spec hex)
  rw [seqE_eq α]
  exact key _ (fun γ hγ => rfl)

/-- Halbeisen 20.5. There is a sequence `e` of functions on the ordinals below `ω₁` such that: each
`e α` is injective on `α`; for `α < β < ω₁`, the functions `e α` and `e β` agree on all but finitely
many points of `α`; and for each `α < ω₁`, infinitely many naturals are outside the image of `α`
under `e α`. The third clause is printed for `α ∈ ω` in the book (an erratum; see the module
docstring). -/
theorem exists_sequence_lemma_20_5 :
    ∃ e : Ordinal.{0} → Ordinal.{0} → ℕ,
      (∀ α < omegaOne, Set.InjOn (e α) (Set.Iio α)) ∧
      (∀ α β : Ordinal.{0}, α < β → β < omegaOne → {ξ | ξ < α ∧ e α ξ ≠ e β ξ}.Finite) ∧
      ∀ α < omegaOne, ((Set.univ : Set ℕ) \ e α '' Set.Iio α).Infinite := by
  refine ⟨seqE, fun α hα => (seqE_ok α hα).1, fun α β hαβ hβ => ?_,
    fun α hα => (seqE_ok α hα).2.2⟩
  exact ((seqE_ok β hβ).2.1 α hαβ).subset (fun ξ hξ => ⟨hξ.1, fun h => hξ.2 h.symm⟩)

/-- Halbeisen 20.5, in the glossary's terms: some sequence satisfies `IsLemma205Sequence`. -/
theorem exists_isLemma205Sequence : ∃ e : Ordinal.{0} → Ordinal.{0} → ℕ, IsLemma205Sequence e :=
  exists_sequence_lemma_20_5

end Halbeisen
