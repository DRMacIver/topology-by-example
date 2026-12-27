/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.Property
public import TopologyByExample.Forcing.FilterLaver.Stationary
public import TopologyByExample.Forcing.HechlerQSet.Book

/-!
# Iterations with filter-Laver posets

Over a model of GCH with the diamond principle for stationary systems there is a finite support
iteration of length `ω₂` with five kinds of iterands. At successor stages there are Hechler
forcing, the posets which avoid the ideals given by a sequence `B` and a relation, the names with a
given first-order property `Ψ`, and names with a second first-order property `Λ`. At the other
stages a name for a family of `ℵ₁` sets of natural numbers is listed, and the filter-Laver poset of
this family is used if the family is sequential. Each name is listed at some stage of uncountable
cofinality which is closed under any given test.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver

open TransitiveModel ZFFormula Avoid Tower OCAZFC MillerReflect TrivialAutomorphisms

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- In every generic extension by stage `α` the relation named by `F` fits the family named by
`F₀`. -/
@[expose] def AlwaysFits (F₀ F : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
    Fits (M.extend _ hK).carrier
      (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
      (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K)) (aleph1In M.carrier)

/-- A name for relations that fit a family is good, and its values are σ-centred. -/
theorem AlwaysFits.stageGood {F₀ F α : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}
    (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (hF : F ∈ fsNicePreorders M.carrier)
    (hc : AlwaysFits M hb hbf F₀ F hα) :
    ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) F,
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
          (ZFSet.mem_insert_of_mem _ hα) hF hG.1 hK) := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F :=
    (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ (hc K hK).preorder h0 ZFSet.sep_subset
  have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) :=
    (hc K hK).isSigmaCentredIn (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier)
      (subset_genericExtension _ hK.one_mem) hF₀
        (genericSet_mem_genericExtension _ hK.toIsFilter)) h0 rfl rfl
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, hs⟩

private theorem ne_succ_of_countablyBounded {N : Set ZFSet.{u}} [TransitiveModel N] {α : ZFSet.{u}}
    (hα : α ∈ N) (h : CountablyBounded N α) : ∀ γ ∈ α, α ≠ insert γ γ := by
  rintro γ hγ he
  have hγN := trans hα hγ
  obtain ⟨β, hβ, hs⟩ := h {γ} (singleton_mem hγN)
    (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hγ) (isCountableIn_of_isFiniteIn (singleton_mem hγN)
      (isFiniteIn_insert hγN (empty_mem N) isFiniteIn_empty))
  have h1 : γ ∈ β := hs (ZFSet.mem_singleton.mpr rfl)
  rw [he] at hβ
  rcases ZFSet.mem_insert_iff.mp hβ with rfl | h2
  · exact ZFSet.mem_irrefl _ h1
  · exact ZFSet.mem_asymm h1 h2

/-- Relations which fit the listed families can be used at each stage of an iteration over a model
of the continuum hypothesis. -/
private theorem followable_alwaysFits (hCH : CHIn M.carrier) :
    Book.Rule.Followable (M := M) fun B F₀ F _ hα ↦ AlwaysFits M B.mem B.func F₀ F hα := by
  obtain ⟨Ξ, hΞ, hspec⟩ := FilterLaver.exists_property.{u}
  have hs {P : ForcingPoset M.carrier} {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
      aleph1In M.carrier ∈ (M.extend P hK).carrier :=
    subset_genericExtension _ hK.one_mem aleph1In_mem
  refine (Book.followable_companion hΞ Hechler.FS_mem fun B α hα K hK S hS _ ↦ ?_).congr
    fun B F₀ hF₀ F _ α hα ↦ forall₂_congr fun K hK ↦
      hspec _ _ _ _ (B.listed_mem _ hF₀ hK) (hs hK)
  obtain ⟨h1, hCH'⟩ := FSBook.stage_ch M B.mem B.func hCH hα hK
  obtain ⟨R, hR, hRs, h⟩ := exists_fits hCH' hS
  rw [h1] at hRs h
  exact ⟨R, hR, hRs, (hspec _ _ _ _ hS (hs hK)).mpr h⟩

/-- **The iteration.** Each iterand has the property `Ψ` or `Λ`, or is a copy of Hechler forcing or
of a poset which avoids an ideal, or fits a family. The first four kinds are used cofinally often:
`Ψ` for each name which has it at all late stages, and the avoiding posets for each name which does
not have it at any late stage. The last kind is used for each name at some closed stage. -/
theorem exists_filter_book (hGCH : GCHIn M.carrier) (hD : DiamondStatIn M.carrier)
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p B : ZFSet.{u}}
    (hp : p ∈ M.carrier) (hB : B ∈ M.carrier)
    {Λ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΛ : PureFormula Λ) {q : ZFSet.{u}}
    (hq : q ∈ M.carrier)
    (hΛx : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], CHIn N →
      ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ Λ N (FSBook.env R (aleph1In N) q)) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        FSBook.Always M hb hbf Ψ p (apply book α) hα ∨
          Hechler.AlwaysCopy M hb hbf (apply book α) hα ∨
          (∃ F₀ ∈ fsNicePreorders M.carrier, Avoid.AlwaysCopy M hb hbf B F₀ (apply book α) hα) ∨
          FSBook.Always M hb hbf Λ q (apply book α) hα ∨
          ∃ F₀ ∈ fsNicePreorders M.carrier, AlwaysFits M hb hbf F₀ (apply book α) hα) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M hb hbf Ψ p F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) ∧
      (∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        Hechler.AlwaysCopy M hb hbf (apply book α) hα) ∧
      (∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        FSBook.Always M hb hbf Λ q (apply book α) hα) ∧
      (∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          ¬ FSBook.Always M hb hbf Ψ p F₀ hα) →
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
          Avoid.AlwaysCopy M hb hbf B F₀ (apply book α) hα) ∧
      ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ P, ClosureTest M.carrier P →
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), CountablyBounded M.carrier α ∧
          ClosedFor P α ∧ AlwaysFits M hb hbf F₀ (apply book α) hα := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨rst, ht, htf, hth⟩ := exists_stationary_bookkeeping hGCH hD
  obtain ⟨B', h1, h2, h3⟩ := Book.exists_kinds_book_reserved
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
    (L := ![(Book.Has Ψ p).keep fun B' F₀ F _ hα ↦ Avoid.AlwaysCopy M B'.mem B'.func B F₀ F hα,
      fun B' _ F _ hα ↦ Hechler.AlwaysCopy M B'.mem B'.func F hα, Book.Has Λ q]) (fun i ↦ by
        fin_cases i
        · exact (Avoid.followable_alwaysCopy M hCH hB).keep (Book.isRule_has hΨ hp)
        · exact Hechler.followable_alwaysCopy M hCH
        · exact Book.followable_has hΛ hq fun B' α hα K hK ↦
            let ⟨h1, hCH'⟩ := FSBook.stage_ch M B'.mem B'.func hCH hα hK
            h1 ▸ hΛx _ hCH') (followable_alwaysFits M hCH) ht htf
  refine ⟨B'.f, B'.mem, B'.func, fun α hα ↦ ?_, fun F hF α₀ hα₀ h ↦ ?_,
    h3 1 _ FSBook.empty_nice, h3 2 _ FSBook.empty_nice, fun F₀ hF₀ α₀ hα₀ h ↦ ?_,
    fun F₀ hF₀ P hP ↦ ?_⟩
  · by_cases hn : ∀ γ ∈ α, α ≠ insert γ γ
    · exact .inr (.inr (.inr (.inr ⟨_, apply_mem_codomain htf hα, h1 α hα hn⟩)))
    obtain ⟨i, F₀, hF₀, h⟩ := h2 α hα hn
    fin_cases i
    · exact (Book.Rule.keep_or (T := Book.Has Ψ p) (L := fun B' F₀ F _ hα ↦
        Avoid.AlwaysCopy M B'.mem B'.func B F₀ F hα) h).imp_right fun h ↦ .inr (.inl ⟨F₀, hF₀, h⟩)
    · exact .inr (.inl h)
    · exact .inr (.inr (.inr (.inl h)))
  · obtain ⟨α, hα, hα₀α, h'⟩ := h3 0 F hF α₀ hα₀
    exact ⟨α, hα, hα₀α, (h'.resolve_right fun h' ↦ h'.1 (h α hα hα₀α)).2⟩
  · obtain ⟨α, hα, hα₀α, h'⟩ := h3 0 F₀ hF₀ α₀ hα₀
    exact ⟨α, hα, hα₀α, (h'.resolve_left fun h' ↦ h α hα hα₀α h'.1).2⟩
  · obtain ⟨α, hα, hαb, hcl, he⟩ := hth F₀ hF₀ P hP
    exact ⟨α, hα, hαb, hcl, he ▸ h1 α hα (ne_succ_of_countablyBounded (trans aleph2In_mem hα) hαb)⟩

end TopologyByExample.Forcing.FilterLaver
