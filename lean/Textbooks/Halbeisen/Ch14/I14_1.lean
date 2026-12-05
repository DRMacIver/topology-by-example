/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 14.1: a non-ccc poset with no generic filter for an open dense family

The item gives a poset that is not ccc together with a family of ℵ₁ open dense subsets such that no filter
on the poset is generic for the family. The witness is the glossary poset `Fn(ω, ω₁)` of finite partial
functions from `ℕ` into `ω₁`, ordered by extension, and the family consists of the sets of functions whose
range contains a given ordinal below `ω₁` together with the sets of functions whose domain contains a given
natural number. The claims are stated about this named poset and family, and the existential claim is
derived from them. The carrier of `ω₁` is taken as a type through `Ordinal.ToType`, so the poset lies in
`Type` as the chapter requires.

Convention: the no-generic-filter claim carries the open-and-dense condition on the family as an explicit
hypothesis, as the glossary's dropped-conditions record requires. The proof does not use that hypothesis.
The proof follows the book: the antichain of conditions with a single value at `0` witnesses the failure of
ccc, the two kinds of sets are open and dense by extending a condition at a point outside its finite domain,
and a generic filter picks, for each `α < ω₁`, a witness point of the filter, and directedness makes those
points distinct for distinct `α`, which contradicts the countability of `ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 14.1. The family `𝒟` of the book's proof in `Fn(ω, ω₁)`: the sets of finite partial
functions whose range contains a given `α < ω₁`, together with the sets of finite partial functions whose
domain contains a given `n ∈ ω`. -/
def fnDenseFamily : Set (Set (FnPoset ℕ omegaOne.ToType)) :=
  Set.range (fun α : omegaOne.ToType => {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α}) ∪
    Set.range (fun n : ℕ => {p : FnPoset ℕ omegaOne.ToType | n ∈ p.dom})

-- LOCAL DEF
/-- Halbeisen 14.1. The condition of `Fn(ω, ω₁)` with domain `{0}` that takes the value `α` at `0`. -/
def fnValueAtZero (α : omegaOne.ToType) : FnPoset ℕ omegaOne.ToType :=
  ⟨fun i => if i = 0 then some α else none, by
    refine (Set.finite_singleton (0 : ℕ)).subset ?_
    intro i hi
    by_contra h
    simp_all⟩

-- LOCAL DEF
/-- Halbeisen 14.1. The set `{⟨0, α⟩ : α < ω₁}` of the book's proof: the conditions of `Fn(ω, ω₁)`
that take some value `α < ω₁` at `0`. -/
def fnZeroAntichain : Set (FnPoset ℕ omegaOne.ToType) :=
  Set.range fnValueAtZero

/-- Halbeisen 14.1. Cardinality of the carrier of `ω₁`: it has cardinality `ℵ₁`. -/
private theorem mk_omegaOne_toType : Cardinal.mk omegaOne.ToType = Cardinal.aleph 1 := by
  rw [Cardinal.mk_toType, card_omegaOne]

/-- Halbeisen 14.1. The carrier of `ω₁` is uncountable. -/
private theorem not_countable_omegaOne_toType : ¬ Countable omegaOne.ToType := by
  intro h
  have h1 : Cardinal.mk omegaOne.ToType ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 h
  rw [mk_omegaOne_toType] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- Halbeisen 14.1. The carrier of `ω₁` is nonempty, since it is not countable. -/
private theorem omegaOne_toType_nonempty : Nonempty omegaOne.ToType := by
  by_contra h
  rw [not_nonempty_iff] at h
  exact not_countable_omegaOne_toType inferInstance

/-- Halbeisen 14.1. The value of `fnValueAtZero α` at `0` is `α`. -/
private theorem fnValueAtZero_zero (α : omegaOne.ToType) : (fnValueAtZero α).1 0 = some α := by
  simp [fnValueAtZero]

/-- Halbeisen 14.1. The map `α ↦ fnValueAtZero α` is injective. -/
private theorem fnValueAtZero_injective : Function.Injective fnValueAtZero := by
  intro α β h
  have h0 : (fnValueAtZero α).1 0 = (fnValueAtZero β).1 0 := congrArg (fun p => p.1 0) h
  rw [fnValueAtZero_zero, fnValueAtZero_zero] at h0
  exact Option.some_injective _ h0

/-- Halbeisen 14.1. Two distinct conditions of `fnZeroAntichain` are incompatible: a common extension
would take two different values at `0`. -/
private theorem fnZeroAntichain_pairwise :
    ∀ p ∈ fnZeroAntichain, ∀ q ∈ fnZeroAntichain, p ≠ q → Halbeisen.Incompatible (· ≤ ·) p q := by
  rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne ⟨r, hαr, hβr⟩
  apply hne
  have h1 : (fnValueAtZero α).1 0 ≠ none := by rw [fnValueAtZero_zero]; exact Option.some_ne_none α
  have h2 : (fnValueAtZero β).1 0 ≠ none := by rw [fnValueAtZero_zero]; exact Option.some_ne_none β
  have ha : r.1 0 = some α := by
    have := (show ∀ i, (fnValueAtZero α).1 i ≠ none → r.1 i = (fnValueAtZero α).1 i from hαr) 0 h1
    rw [this, fnValueAtZero_zero]
  have hb : r.1 0 = some β := by
    have := (show ∀ i, (fnValueAtZero β).1 i ≠ none → r.1 i = (fnValueAtZero β).1 i from hβr) 0 h2
    rw [this, fnValueAtZero_zero]
  have hαβ : α = β := Option.some_injective _ (ha.symm.trans hb)
  rw [hαβ]

/-- Halbeisen 14.1. The set `fnZeroAntichain` is a forcing antichain of `Fn(ω, ω₁)`: any two of its
distinct members are incompatible. -/
theorem fnZeroAntichain_isForcingAntichain :
    Halbeisen.IsForcingAntichain (· ≤ ·) fnZeroAntichain := by
  exact fnZeroAntichain_pairwise

/-- Halbeisen 14.1. The forcing antichain `fnZeroAntichain` of `Fn(ω, ω₁)` is uncountable. -/
theorem fnZeroAntichain_not_countable : ¬ fnZeroAntichain.Countable := by
  intro h
  have := h.to_subtype
  have hf : Function.Injective (fun α : omegaOne.ToType =>
      (⟨fnValueAtZero α, ⟨α, rfl⟩⟩ : fnZeroAntichain)) := by
    intro α β hab
    exact fnValueAtZero_injective (congrArg Subtype.val hab)
  exact not_countable_omegaOne_toType (hf.countable)

/-- Halbeisen 14.1. The poset `Fn(ω, ω₁)` is not ccc, witnessed by the uncountable forcing antichain
`fnZeroAntichain`. -/
theorem fn_not_ccc : ¬ CCC (FnPoset ℕ omegaOne.ToType) :=
  fun h => fnZeroAntichain_not_countable (h _ fnZeroAntichain_isForcingAntichain)

/-- Halbeisen 14.1. Extending a condition by a new value at a point of its complement. The condition
agrees with `p` on the old domain and takes the value `v` at `n`. -/
private def fnUpdate {J : Type} (p : FnPoset ℕ J) (n : ℕ) (v : J) : FnPoset ℕ J :=
  ⟨Function.update p.1 n (some v), by
    refine (p.2.insert n).subset ?_
    intro i hi
    simp only [Set.mem_ofPred_eq] at hi
    by_cases h : i = n
    · rw [h]
      exact Set.mem_insert _ _
    · rw [Function.update_of_ne h] at hi
      exact Set.mem_insert_of_mem _ hi⟩

/-- Halbeisen 14.1. The updated condition takes the value `v` at `n`. -/
private theorem fnUpdate_val {J : Type} (p : FnPoset ℕ J) (n : ℕ) (v : J) :
    (fnUpdate p n v).1 n = some v := by
  simp [fnUpdate]

/-- Halbeisen 14.1. If `p` is undefined at `n`, then the updated condition extends `p`. -/
private theorem fnUpdate_ge {J : Type} (p : FnPoset ℕ J) (n : ℕ) (v : J) (hn : p.1 n = none) :
    p ≤ fnUpdate p n v := by
  have hle : ∀ i, p.1 i ≠ none → (fnUpdate p n v).1 i = p.1 i := by
    intro i hi
    have hne : i ≠ n := by
      rintro rfl
      exact hi hn
    show Function.update p.1 n (some v) i = p.1 i
    exact Function.update_of_ne hne _ _
  exact hle

/-- Halbeisen 14.1. Every finite partial function is undefined at some natural number. -/
private theorem fn_exists_none {J : Type} (p : FnPoset ℕ J) : ∃ n : ℕ, p.1 n = none := by
  obtain ⟨N, hN⟩ := p.2.bddAbove
  refine ⟨N + 1, ?_⟩
  by_contra h
  have hmem : N + 1 ∈ {i | (p.1 i).isSome} := Option.isSome_iff_ne_none.mpr h
  have := hN hmem
  omega

/-- Halbeisen 14.1. The set of conditions with value `α` somewhere is upward closed. -/
private theorem fnValue_upper {J : Type} (α : J) :
    IsUpperSet {p : FnPoset ℕ J | ∃ n : ℕ, p.1 n = some α} := by
  intro p q hpq hp
  obtain ⟨n, hn⟩ := hp
  have hpq' : ∀ i, p.1 i ≠ none → q.1 i = p.1 i := hpq
  refine ⟨n, ?_⟩
  rw [hpq' n (by rw [hn]; exact Option.some_ne_none α), hn]

/-- Halbeisen 14.1. The set of conditions whose domain contains `n` is upward closed. -/
private theorem fnDom_upper {J : Type} (n : ℕ) :
    IsUpperSet {p : FnPoset ℕ J | n ∈ p.dom} := by
  intro p q hpq hp
  have hpq' : ∀ i, p.1 i ≠ none → q.1 i = p.1 i := hpq
  have hp' : (p.1 n).isSome = true := hp
  have hq : q.1 n = p.1 n := hpq' n (Option.isSome_iff_ne_none.mp hp')
  show (q.1 n).isSome = true
  rw [hq]
  exact hp'

/-- Halbeisen 14.1. The set of conditions with value `α` somewhere is cofinal. -/
private theorem fnValue_cofinal (α : omegaOne.ToType) :
    IsCofinal {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α} := by
  intro p
  obtain ⟨n, hn⟩ := fn_exists_none p
  exact ⟨fnUpdate p n α, ⟨n, fnUpdate_val p n α⟩, fnUpdate_ge p n α hn⟩

/-- Halbeisen 14.1. The set of conditions whose domain contains `n` is cofinal. -/
private theorem fnDom_cofinal (n : ℕ) :
    IsCofinal {p : FnPoset ℕ omegaOne.ToType | n ∈ p.dom} := by
  intro p
  by_cases h : p.1 n = none
  · obtain ⟨β⟩ := omegaOne_toType_nonempty
    refine ⟨fnUpdate p n β, ?_, fnUpdate_ge p n β h⟩
    show ((fnUpdate p n β).1 n).isSome = true
    rw [fnUpdate_val]
    rfl
  · exact ⟨p, Option.isSome_iff_ne_none.mpr h, le_refl p⟩

/-- Halbeisen 14.1. Every member of the family `𝒟` is open and dense in `Fn(ω, ω₁)`. -/
theorem fnDenseFamily_open_dense : ∀ d ∈ fnDenseFamily, IsUpperSet d ∧ IsCofinal d := by
  rintro d (⟨α, rfl⟩ | ⟨n, rfl⟩)
  · exact ⟨fnValue_upper α, fnValue_cofinal α⟩
  · exact ⟨fnDom_upper n, fnDom_cofinal n⟩

/-- Halbeisen 14.1. The family `𝒟` has cardinality `ℵ₁`. -/
theorem fnDenseFamily_card : Cardinal.mk fnDenseFamily = Cardinal.aleph 1 := by
  have hup : Cardinal.mk fnDenseFamily ≤ Cardinal.aleph 1 := by
    unfold fnDenseFamily
    refine (Cardinal.mk_union_le _ _).trans ?_
    have hA : Cardinal.mk (Set.range (fun α : omegaOne.ToType =>
        {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α})) ≤ Cardinal.aleph 1 := by
      rw [← mk_omegaOne_toType]
      exact Cardinal.mk_range_le
    have hB : Cardinal.mk (Set.range (fun n : ℕ =>
        {p : FnPoset ℕ omegaOne.ToType | n ∈ p.dom})) ≤ Cardinal.aleph 1 := by
      refine Cardinal.mk_range_le.trans ?_
      rw [Cardinal.mk_nat]
      exact Cardinal.aleph0_lt_aleph_one.le
    exact Cardinal.add_le_of_le Cardinal.aleph0_lt_aleph_one.le hA hB
  have hlow : Cardinal.aleph 1 ≤ Cardinal.mk fnDenseFamily := by
    rw [← mk_omegaOne_toType]
    have hinj : Function.Injective (fun α : omegaOne.ToType =>
        (⟨{p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α},
          Or.inl ⟨α, rfl⟩⟩ : fnDenseFamily)) := by
      intro α β hab
      have hD : {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α} =
          {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some β} :=
        congrArg Subtype.val hab
      have hmem : fnValueAtZero α ∈ {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some β} := by
        rw [← hD]
        exact ⟨0, fnValueAtZero_zero α⟩
      obtain ⟨n, hn⟩ := hmem
      have hn0 : n = 0 := by
        by_contra hne
        have : (fnValueAtZero α).1 n = none := by
          simp [fnValueAtZero, hne]
        rw [this] at hn
        exact Option.some_ne_none β hn.symm
      subst hn0
      rw [fnValueAtZero_zero] at hn
      exact Option.some_injective _ hn
    exact Cardinal.mk_le_of_injective hinj
  exact le_antisymm hup hlow

/-- Halbeisen 14.1. A generic filter picks a witness point `p_α ∈ G ∩ D_α` for each `α < ω₁`. Directedness
of `G` makes the witness positions distinct for distinct `α`, which embeds `ω₁` into `ℕ`. -/
private theorem fnDenseFamily_not_generic (G : Set (FnPoset ℕ omegaOne.ToType))
    (hG : IsGenericFilter fnDenseFamily G) :
    False := by
  have hdir : DirectedOn (· ≤ ·) G := hG.1.2.1
  have hmeet : ∀ α : omegaOne.ToType, ∃ p ∈ G, ∃ n : ℕ, p.1 n = some α := by
    intro α
    have hd : {p : FnPoset ℕ omegaOne.ToType | ∃ n : ℕ, p.1 n = some α} ∈ fnDenseFamily :=
      Or.inl ⟨α, rfl⟩
    obtain ⟨p, hpG, n, hn⟩ := hG.2 _ hd
    exact ⟨p, hpG, n, hn⟩
  choose f hfG g hg using hmeet
  have hinj : Function.Injective g := by
    intro α β hab
    obtain ⟨r, hrG, hfr, hbr⟩ := hdir (f α) (hfG α) (f β) (hfG β)
    have h1 : r.1 (g α) = some α := by
      have := (show ∀ i, (f α).1 i ≠ none → r.1 i = (f α).1 i from hfr) (g α)
        (by rw [hg α]; exact Option.some_ne_none α)
      rw [this, hg α]
    have h2 : r.1 (g β) = some β := by
      have := (show ∀ i, (f β).1 i ≠ none → r.1 i = (f β).1 i from hbr) (g β)
        (by rw [hg β]; exact Option.some_ne_none β)
      rw [this, hg β]
    rw [← hab, h1] at h2
    exact Option.some_injective _ h2
  exact not_countable_omegaOne_toType (hinj.countable)

/-- Halbeisen 14.1. Under the restored hypothesis that the members of the family are open and dense,
no filter on `Fn(ω, ω₁)` is generic for the family. -/
theorem fnDenseFamily_no_generic_filter
    (hD : ∀ d ∈ fnDenseFamily, IsUpperSet d ∧ IsCofinal d) :
    ∀ G : Set (FnPoset ℕ omegaOne.ToType), ¬ IsGenericFilter fnDenseFamily G := by
  -- The argument is not needed: the contradiction uses only the witnesses of the dense sets `D_α`.
  have _hUsed := hD
  intro G hG
  exact fnDenseFamily_not_generic G hG

/-- Halbeisen 14.1. There is a poset that is not ccc, together with a family of `ℵ₁` open dense subsets
of it, such that no filter on the poset is generic for the family. -/
theorem exists_nonccc_poset_open_dense_family_no_generic_filter :
    ∃ (P : Type) (_ : Preorder P) (D : Set (Set P)), ¬ CCC P ∧
      (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) ∧ Cardinal.mk D = Cardinal.aleph 1 ∧
      ∀ G : Set P, ¬ IsGenericFilter D G :=
  ⟨FnPoset ℕ omegaOne.ToType, inferInstance, fnDenseFamily, fn_not_ccc, fnDenseFamily_open_dense,
    fnDenseFamily_card, fnDenseFamily_no_generic_filter fnDenseFamily_open_dense⟩

end Halbeisen
