/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.Property
public import TopologyByExample.Forcing.FilterLaver.Stationary
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerSouslin.Book
import all TopologyByExample.Forcing.HechlerQSet.Book
import all TopologyByExample.Forcing.TowerQSet.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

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

/-- The iterand `F` at stage `α`, where the name `F₀` is listed: this name itself, if it always has
the property `Ψ`; a copy of Hechler forcing for the empty name; a name with the property `Λ` for the
marked name; and a copy of the poset which avoids the ideal given by `B` and `F₀` otherwise. -/
private def Listed (Ψ Λ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (p B q F₀ F : ZFSet.{u})
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : Prop :=
  (FSBook.Always M hb hbf Ψ p F₀ hα ∧ F = F₀) ∨ (¬ FSBook.Always M hb hbf Ψ p F₀ hα ∧
    ((F₀ = b3FBad M.carrier ∧ Hechler.AlwaysCopy M hb hbf F hα) ∨ (F₀ ≠ b3FBad M.carrier ∧
      ((F₀ = mark M.carrier {∅} ∧ FSBook.Always M hb hbf Λ q F hα) ∨
        (F₀ ≠ mark M.carrier {∅} ∧ Avoid.AlwaysCopy M hb hbf B F₀ F hα)))))

private theorem realize_pair {τ : ZFFormula} {Ξ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hτ : ∀ T : Set ZFSet.{u}, IsTransitiveClass T →
      ∀ F ∈ T, ∀ F₀ ∈ T, ∀ G ∈ T, ∀ O ∈ T, ∀ c ∈ T, ZFSet.pair F₀ c ∈ T → ∀ R ∈ T, ∀ S ∈ T,
        (∀ z, z ∈ R ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
          ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) →
        (∀ z, z ∈ S ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
          ∃ A ∈ ran F₀, ZFSet.pair z A ∈ F₀ ∧ ∃ t ∈ A, t ∈ G) →
        (Realize T τ (FSBook.env' F G O (ZFSet.pair F₀ c)) ↔ Ξ T (Avoid.env R S O c)))
    {d F₀ F α : ZFSet.{u}} (hd : d ∈ M.carrier) (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
    fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K) ∈ (M.extend _ hK).carrier ∧
      (Realize (M.extend _ hK).carrier τ
        (FSBook.env' F (genericSet (FSBook.before M hb hbf hα) K) (aleph1In M.carrier)
          (ZFSet.pair F₀ d)) ↔ Ξ (M.extend _ hK).carrier (Avoid.env
            (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
            (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K))
            (aleph1In M.carrier) d)) := by
  have hNM := fsNicePreorders_mem (M := M.carrier)
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hG : genericSet (FSBook.before M hb hbf hα) K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
  exact ⟨hE hF₀, hτ _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) F₀
    (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) d (hs hd) (hs (pair_mem (trans hNM hF₀) hd)) _
    (hE hF) _ (hE hF₀) (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)⟩

/-- The iterand for a listed name can be chosen by a definable condition on the previous stages. -/
private theorem exists_rule (hCH : CHIn M.carrier)
    {Ψ Λ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) (hΛ : PureFormula Λ)
    {p B q raw : ZFSet.{u}} (hp : p ∈ M.carrier) (hB : B ∈ M.carrier) (hq : q ∈ M.carrier)
    (hΛx : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], CHIn N →
      ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ Λ N (FSBook.env R (aleph1In N) q))
    (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) raw) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      DefinablePred M.carrier (fun ρ ↦ P (ρ 0) (ρ 1) (ρ 2) (ρ 3)) ∧
      ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
        (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
        ∀ γ ∈ aleph2In M.carrier, ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
          (∃ F ∈ fsNicePreorders M.carrier, P γ α (fsIterLe M.carrier book α) F) ∧
          ∀ F ∈ fsNicePreorders M.carrier, P γ α (fsIterLe M.carrier book α) F →
            Listed M hb hbf Ψ Λ p B q (apply raw γ) F hα := by
  obtain ⟨Φ, hΦ, hspec⟩ := Hechler.exists_property.{u}
  obtain ⟨Θ, hΘ, hspecΘ⟩ := Avoid.exists_property.{u}
  obtain ⟨φ, hφ⟩ := FSBook.exists_formula hΦ
  obtain ⟨ψ, hψ⟩ := FSBook.exists_formula hΨ
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  obtain ⟨χ, hχ⟩ := FSBook.exists_formula hΛ
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hFSM : Hechler.FS.{u} ∈ M.carrier := Hechler.FS_mem
  have hbad : b3FBad M.carrier ∈ fsNicePreorders M.carrier := b3FBad_mem_fsNicePreorders
  let b := mark M.carrier {∅}
  have hbN : b ∈ fsNicePreorders M.carrier := mark_mem cnt_singleton
  let c := ZFSet.pair Hechler.FS B
  have hcM : c ∈ M.carrier := pair_mem hFSM hB
  let L₁ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier ψ p α l ∅ F
  let L₂ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier φ Hechler.FS α l ∅ F
  let L₃ (α l F₀ F : ZFSet.{u}) := FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α l ∅ F
  let L₄ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier χ q α l ∅ F
  let P₀ (γ α l F : ZFSet.{u}) := ∃ F₀ ∈ fsNicePreorders M.carrier, ZFSet.pair γ F₀ ∈ raw ∧
    ((L₁ α l F₀ ∧ F = F₀) ∨ (¬ L₁ α l F₀ ∧ ((F₀ = b3FBad M.carrier ∧ L₂ α l F) ∨
      (F₀ ≠ b3FBad M.carrier ∧ ((F₀ = b ∧ L₄ α l F) ∨ (F₀ ≠ b ∧ L₃ α l F₀ F))))))
  have hP : DefinablePred M.carrier (fun ρ ↦ P₀ (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
    -- the variables are `F₀, γ, α, l, F`
    have h₁ := (FSBook.definable_loc (M := M.carrier) ψ hp 3 4 0 1).spec (empty_mem M.carrier)
    have h₂ := (FSBook.definable_loc (M := M.carrier) φ hFSM 3 4 0 5).spec (empty_mem M.carrier)
    have h₃ := FSBook.definable_loc_pair (M := M.carrier) θ hcM 2 3 4 0
    have h₄ := (FSBook.definable_loc (M := M.carrier) χ hq 3 4 0 5).spec (empty_mem M.carrier)
    exact DefinablePred.bex_const trans hNM
      ((Delta0Pred.pair_mem_const trans nonempty hr 1 0).toDefinable.and
        ((h₁.and (DefinablePred.eq nonempty 4 0)).or (h₁.not.and
          (((DefinablePred.eq_const (trans hNM hbad) 0).and h₂).or
            ((DefinablePred.eq_const (trans hNM hbad) 0).not.and
              (((DefinablePred.eq_const (trans hNM hbN) 0).and h₄).or
                ((DefinablePred.eq_const (trans hNM hbN) 0).not.and h₃)))))))
  refine ⟨P₀, hP, fun book hb hbf γ hγ α hα ↦ ?_⟩
  have h₁ {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) :
      L₁ α (fsIterLe M.carrier book α) F ↔ FSBook.Always M hb hbf Ψ p F hα :=
    FSBook.loc_iff M hb hbf hψ hp hF hα
  have h₂ {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₂ α (fsIterLe M.carrier book α) F) : Hechler.AlwaysCopy M hb hbf F hα := fun K hK ↦
    (hspec _ _ _).mp ((FSBook.loc_iff M hb hbf hφ hFSM hF hα).mp h K hK)
  have h₄ {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₄ α (fsIterLe M.carrier book α) F) : FSBook.Always M hb hbf Λ q F hα :=
    (FSBook.loc_iff M hb hbf hχ hq hF hα).mp h
  have hpM {F₀ d : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (hd : d ∈ M.carrier) :
      ZFSet.pair F₀ d ∈ M.carrier := pair_mem (trans hNM hF₀) hd
  have hreal₃ {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K) : Realize (M.extend _ hK).carrier θ
        (FSBook.env' F (genericSet (FSBook.before M hb hbf hα) K) (aleph1In M.carrier)
          (ZFSet.pair F₀ c)) ↔ ∃ e ∈ (M.extend _ hK).carrier,
            Avoid.IsCopy (small (M.extend _ hK).carrier B
                (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K)))
              (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
              (aleph1In M.carrier) e := by
    obtain ⟨h1, h2⟩ := realize_pair M hb hbf hθ hcM hF₀ hF hα K hK
    exact h2.trans (hspecΘ _ _ _ _ _ (subset_genericExtension _ hK.one_mem hB) h1)
  have h₃ {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₃ α (fsIterLe M.carrier book α) F₀ F) : Avoid.AlwaysCopy M hb hbf B F₀ F hα :=
    fun K hK ↦ (hreal₃ hF₀ hF hα K hK).mp ((FSBook.loc_iff_realize M hb hbf (hpM hF₀ hcM) hF
      hα).mp h K hK)
  have hraw : ZFSet.pair γ (apply raw γ) ∈ raw := (pair_mem_iff_apply hrf hγ).mpr rfl
  refine ⟨?_, fun F hF ↦ ?_⟩
  · have hF₀ := apply_mem_codomain hrf hγ
    by_cases h : L₁ α (fsIterLe M.carrier book α) (apply raw γ)
    · exact ⟨_, hF₀, _, hF₀, hraw, .inl ⟨h, rfl⟩⟩
    by_cases hbd : apply raw γ = b3FBad M.carrier
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc M hφ hFSM hb hbf hα fun K hK ↦ by
        obtain ⟨R, hR, hRs, h⟩ := Hechler.exists_copy M hb hbf hCH hα hK
        exact ⟨R, hR, hRs, (hspec _ _ _).mpr h⟩
      exact ⟨F, hF, _, hF₀, hraw, .inr ⟨h, .inl ⟨hbd, hl⟩⟩⟩
    by_cases hbm : apply raw γ = b
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc M hχ hq hb hbf hα fun K hK ↦ by
        obtain ⟨h1, hCH'⟩ := stage_ch M hb hbf hCH hα hK
        exact h1 ▸ hΛx _ hCH'
      exact ⟨F, hF, _, hF₀, hraw, .inr ⟨h, .inr ⟨hbd, .inl ⟨hbm, hl⟩⟩⟩⟩
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc_of_realize M θ (hpM hF₀ hcM) hb hbf hα
        (Q := fun K hK R ↦ ∃ e ∈ (M.extend _ hK).carrier, Avoid.IsCopy (small
          (M.extend _ hK).carrier B
          (fsEvalRel M.carrier (apply raw γ) (genericSet (FSBook.before M hb hbf hα) K))) R
            (aleph1In M.carrier) e) (fun K hK F hF ↦ hreal₃ hF₀ hF hα K hK) fun K hK ↦ by
          have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
          exact Avoid.exists_copy M hb hbf hCH hα hK (hs hB) (fsEvalRel_mem_ext
            (N := (M.extend _ hK).carrier) hs hF₀ (genericSet_mem_genericExtension _ hK.toIsFilter))
      exact ⟨F, hF, _, hF₀, hraw, .inr ⟨h, .inr ⟨hbd, .inr ⟨hbm, hl⟩⟩⟩⟩
  · rintro ⟨F₀, hF₀, hr₀, h⟩
    obtain rfl := hri.2 _ _ _ hr₀ hraw
    exact h.imp (fun h ↦ ⟨(h₁ hF₀ hα).mp h.1, h.2⟩) fun h ↦ ⟨mt (h₁ hF₀ hα).mpr h.1,
      h.2.imp (fun h ↦ ⟨h.1, h₂ hF hα h.2⟩) fun h ↦ ⟨h.1,
        h.2.imp (fun h ↦ ⟨h.1, h₄ hF hα h.2⟩) fun h ↦ ⟨h.1, h₃ hF₀ hF hα h.2⟩⟩⟩

/-- The relations that fit a listed family can be chosen by a definable condition on the previous
stages. -/
private theorem exists_rule_fits (hCH : CHIn M.carrier) {rst : ZFSet.{u}} (ht : rst ∈ M.carrier)
    (htf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) rst) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 M.carrier P ∧
      ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
        (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
        ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
          (∃ F ∈ fsNicePreorders M.carrier, P α (fsIterLe M.carrier book α) F) ∧
          ∀ F ∈ fsNicePreorders M.carrier, P α (fsIterLe M.carrier book α) F →
            AlwaysFits M hb hbf (apply rst α) F hα := by
  obtain ⟨Ξ, hΞ, hspecΞ⟩ := FilterLaver.exists_property.{u}
  obtain ⟨σ, hσ⟩ := FSBook.exists_formula_pair hΞ
  have hti := isFunction_of_isFunc htf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hFSM : Hechler.FS.{u} ∈ M.carrier := Hechler.FS_mem
  let L₅ (α l F₀ F : ZFSet.{u}) := FSBook.Loc M.carrier σ (ZFSet.pair F₀ Hechler.FS) α l ∅ F
  refine ⟨fun α l F ↦ ∃ F₀ ∈ fsNicePreorders M.carrier, ZFSet.pair α F₀ ∈ rst ∧ L₅ α l F₀ F,
    (DefinablePred.bex_const trans hNM
      ((Delta0Pred.pair_mem_const trans nonempty ht 1 0).toDefinable.and
        (FSBook.definable_loc_pair (M := M.carrier) σ hFSM 1 2 3 0))).of_iff fun _ _ ↦ Iff.rfl,
    fun book hb hbf α hα ↦ ?_⟩
  have hpM {F₀ d : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (hd : d ∈ M.carrier) :
      ZFSet.pair F₀ d ∈ M.carrier := pair_mem (trans hNM hF₀) hd
  have hreal₅ {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K) : Realize (M.extend _ hK).carrier σ
        (FSBook.env' F (genericSet (FSBook.before M hb hbf hα) K) (aleph1In M.carrier)
          (ZFSet.pair F₀ Hechler.FS)) ↔ Fits (M.extend _ hK).carrier
            (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
            (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K))
              (aleph1In M.carrier) := by
    obtain ⟨h1, h2⟩ := realize_pair M hb hbf hσ hFSM hF₀ hF hα K hK
    exact h2.trans (hspecΞ _ _ _ _ h1 (subset_genericExtension _ hK.one_mem aleph1In_mem))
  have h₅ {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₅ α (fsIterLe M.carrier book α) F₀ F) : AlwaysFits M hb hbf F₀ F hα :=
    fun K hK ↦ (hreal₅ hF₀ hF hα K hK).mp ((FSBook.loc_iff_realize M hb hbf (hpM hF₀ hFSM) hF
      hα).mp h K hK)
  have hrst : ZFSet.pair α (apply rst α) ∈ rst := (pair_mem_iff_apply htf hα).mpr rfl
  have hF₀ := apply_mem_codomain htf hα
  refine ⟨?_, fun F hF ↦ ?_⟩
  · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc_of_realize M σ (hpM hF₀ hFSM) hb hbf hα
      (Q := fun K hK R ↦ Fits (M.extend _ hK).carrier R
        (fsEvalRel M.carrier (apply rst α) (genericSet (FSBook.before M hb hbf hα) K))
          (aleph1In M.carrier)) (fun K hK F hF ↦ hreal₅ hF₀ hF hα K hK) fun K hK ↦ by
        obtain ⟨h1, hCH'⟩ := stage_ch M hb hbf hCH hα hK
        exact h1 ▸ exists_fits hCH' (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier)
          (subset_genericExtension _ hK.one_mem) hF₀
            (genericSet_mem_genericExtension _ hK.toIsFilter))
    exact ⟨F, hF, _, hF₀, hrst, hl⟩
  · rintro ⟨F₁, hF₁, hr₁, h⟩
    obtain rfl := hti.2 _ _ _ hr₁ hrst
    exact h₅ hF₀ hF hα h

/-- **The iteration.** Each iterand has the property `Ψ` or `Λ`, or is a copy of Hechler forcing or
of a poset which avoids an ideal, or fits a family. The first four kinds are used cofinally often:
`Ψ` for each name which has it at all late stages, and the avoiding posets for each nontrivial name
which does not. The last kind is used for each name at some closed stage. -/
theorem exists_filter_book (hGCH : GCHIn M.carrier) (hD : DiamondStatIn M.carrier)
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p B : ZFSet.{u}}
    (hp : p ∈ M.carrier) (hr0 : ∀ T R, Ψ T (FSBook.env R (aleph1In M.carrier) p) →
      ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R) (hB : B ∈ M.carrier)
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
          ¬ FSBook.Always M hb hbf Ψ p F₀ hα ∧ ∃ K, IsGeneric (FSBook.before M hb hbf hα) K ∧
            fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K) ≠ ∅) →
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
          Avoid.AlwaysCopy M hb hbf B F₀ (apply book α) hα) ∧
      ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ P, ClosureTest M.carrier P →
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), CountablyBounded M.carrier α ∧
          ClosedFor P α ∧ AlwaysFits M hb hbf F₀ (apply book α) hα := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  obtain ⟨rst, ht, htf, hth⟩ := exists_stationary_bookkeeping hGCH hD
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hbad : b3FBad M.carrier ∈ fsNicePreorders M.carrier := b3FBad_mem_fsNicePreorders
  let b := mark M.carrier {∅}
  have hbN : b ∈ fsNicePreorders M.carrier := mark_mem cnt_singleton
  obtain ⟨P₀, hP₀, hP₀s⟩ := exists_rule M hCH hΨ hΛ hp hB hq hΛx hr hrf
  obtain ⟨P₅, hP₅, hP₅s⟩ := exists_rule_fits M hCH ht htf
  let P (α l F : ZFSet.{u}) := (∃ γ ∈ α, α = insert γ γ ∧ P₀ γ α l F) ∨
    ((¬ ∃ γ ∈ α, α = insert γ γ) ∧ P₅ α l F)
  have hS : Definable2 M.carrier (fun γ α : ZFSet.{u} ↦ α = insert γ γ) := by zfdef
  have hP : Definable3 M.carrier P := by
    have hs := hS.reindex (fun | 0 => 0 | _ => 1)
    exact ((DefinablePred.bex trans 0 (hs.and hP₀)).or
      ((DefinablePred.bex trans 0 hs).not.and hP₅)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  have hsuc {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) : insert γ γ ∈ aleph2In M.carrier :=
    isLimitOrdinal_aleph2In.2.2 γ hγ
  have hinj {γ δ : ZFSet.{u}} (h : insert γ γ = insert δ δ) : γ = δ := by
    have h1 : γ ∈ insert δ δ := h ▸ ZFSet.mem_insert γ γ
    have h2 : δ ∈ insert γ γ := h ▸ ZFSet.mem_insert δ δ
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
    · exact h1
    rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact h2.symm
    · exact (ZFSet.mem_asymm h1 h2).elim
  have hbP₀ (γ : ZFSet.{u}) (hγ : γ ∈ aleph2In M.carrier) (hα : insert γ γ ∈ aleph2In M.carrier) :
      Listed M hb hbf Ψ Λ p B q (apply raw γ) (apply book (insert γ γ)) hα := by
    obtain ⟨⟨F, hF, h⟩, h'⟩ := hP₀s book hb hbf γ hγ _ hα
    rcases hs _ _ _ (hbC _ hα) ⟨F, hF, .inl ⟨γ, ZFSet.mem_insert _ _, rfl, h⟩⟩ with
      ⟨δ, -, he, h⟩ | ⟨h, -⟩
    · obtain rfl := hinj he
      exact h' _ (apply_mem_codomain hbf hα) h
    · exact (h ⟨γ, ZFSet.mem_insert _ _, rfl⟩).elim
  have hbS (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (hn : ¬ ∃ γ ∈ α, α = insert γ γ) :
      AlwaysFits M hb hbf (apply rst α) (apply book α) hα := by
    obtain ⟨⟨F, hF, h⟩, h'⟩ := hP₅s book hb hbf α hα
    rcases hs _ _ _ (hbC α hα) ⟨F, hF, .inr ⟨hn, h⟩⟩ with ⟨γ, hγ, he, -⟩ | ⟨-, h⟩
    · exact (hn ⟨γ, hγ, he⟩).elim
    · exact h' _ (apply_mem_codomain hbf hα) h
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hev {a : ZFSet.{u}} (ha : a ∈ cntSubsetsIn M.carrier (fsDomain M.carrier
      (aleph2In M.carrier))) (h : ∅ ∈ a) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      {K : Set ZFSet.{u}} (hK : IsGeneric (FSBook.before M hb hbf hα) K) := eval_mark ha
        ((mem_genericSet hK.subset).mpr hK.one_mem : ∅ ∈ genericSet _ K) h
  -- each name is listed before some late successor stage
  have hhit (F : ZFSet.{u}) (hF : F ∈ fsNicePreorders M.carrier) (α₀ : ZFSet.{u})
      (hα₀ : α₀ ∈ aleph2In M.carrier) : ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        Listed M hb hbf Ψ Λ p B q F (apply book α) hα := by
    obtain ⟨γ, hγ, hαγ, rfl⟩ := hrh F hF α₀ hα₀
    exact ⟨_, hsuc hγ, ZFSet.mem_insert_of_mem _ hαγ, hbP₀ γ hγ _⟩
  refine ⟨book, hb, hbf, fun α hα ↦ ?_, fun F hF α₀ hα₀ h ↦ ?_, fun α₀ hα₀ ↦ ?_,
    fun α₀ hα₀ ↦ ?_, ?_, fun F₀ hF₀ P hP ↦ ?_⟩
  · by_cases hn : ∃ γ ∈ α, α = insert γ γ
    · obtain ⟨γ, hγ, rfl⟩ := hn
      have hγ2 := isOrdinal_aleph2In.isTransitive _ hα hγ
      rcases hbP₀ γ hγ2 hα with ⟨h, he⟩ | ⟨-, ⟨-, h⟩ | ⟨-, ⟨-, h⟩ | ⟨-, h⟩⟩⟩
      · exact .inl (he ▸ h)
      · exact .inr (.inl h)
      · exact .inr (.inr (.inr (.inl h)))
      · exact .inr (.inr (.inl ⟨_, apply_mem_codomain hrf hγ2, h⟩))
    · exact .inr (.inr (.inr (.inr ⟨_, apply_mem_codomain htf hα, hbS α hα hn⟩)))
  · obtain ⟨α, hα, hα₀α, h'⟩ := hhit F hF α₀ hα₀
    exact ⟨α, hα, hα₀α, (h'.resolve_right fun h' ↦ h'.1 (h α hα hα₀α)).2⟩
  · obtain ⟨α, hα, hα₀α, h'⟩ := hhit _ hbad α₀ hα₀
    refine ⟨α, hα, hα₀α, ?_⟩
    rcases h' with ⟨h', -⟩ | ⟨-, h' | h'⟩
    · exact (not_always M hb hbf hr0 hα (fun K _ ↦ ⟨∅, h0, by
        rw [eval_bad]
        exact ZFSet.notMem_empty _⟩) h').elim
    · exact h'.2
    · exact (h'.1 rfl).elim
  · obtain ⟨α, hα, hα₀α, h'⟩ := hhit _ hbN α₀ hα₀
    refine ⟨α, hα, hα₀α, ?_⟩
    rcases h' with ⟨h', -⟩ | ⟨-, h' | ⟨-, h' | h'⟩⟩
    · refine (not_always M hb hbf hr0 hα (fun K hK ↦ ⟨_, omega_subset_aleph1In
        (ZFSet.omega_succ ZFSet.omega_zero), fun hm ↦ ?_⟩) h').elim
      rw [hev cnt_singleton (ZFSet.mem_singleton.mpr rfl) hα hK, ZFSet.mem_singleton] at hm
      have hs := ZFSet.mem_insert (∅ : ZFSet.{u}) ∅
      rw [(ZFSet.pair_inj.mp hm).1] at hs
      exact ZFSet.notMem_empty _ hs
    · exact (mark_ne_bad cnt_singleton (ZFSet.mem_singleton.mpr rfl) h'.1).elim
    · exact h'.2
    · exact (h'.1 rfl).elim
  · -- the marked name is replaced by another name for the same relation
    have hgen (F₀ : ZFSet.{u}) (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (hne : F₀ ≠ b)
        (α₀ : ZFSet.{u}) (hα₀ : α₀ ∈ aleph2In M.carrier)
        (h : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          ¬ FSBook.Always M hb hbf Ψ p F₀ hα ∧ ∃ K, IsGeneric (FSBook.before M hb hbf hα) K ∧
            fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K) ≠ ∅) :
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
          Avoid.AlwaysCopy M hb hbf B F₀ (apply book α) hα := by
      obtain ⟨α, hα, hα₀α, h'⟩ := hhit F₀ hF₀ α₀ hα₀
      refine ⟨α, hα, hα₀α, ?_⟩
      rcases h' with ⟨h', -⟩ | ⟨-, h' | ⟨-, h' | h'⟩⟩
      · exact ((h α hα hα₀α).1 h').elim
      · obtain ⟨K, -, hK⟩ := (h α hα hα₀α).2
        exact (hK (h'.1 ▸ eval_bad)).elim
      · exact (hne h'.1).elim
      · exact h'.2
    intro F₀ hF₀ α₀ hα₀ h
    by_cases hne : F₀ = b
    · subst hne
      have he {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
          (hK : IsGeneric (FSBook.before M hb hbf hα) K) :=
        (hev cnt_pair (ZFSet.mem_pair.mpr (.inl rfl)) hα hK).trans
          (hev cnt_singleton (ZFSet.mem_singleton.mpr rfl) hα hK).symm
      obtain ⟨α, hα, hα₀α, hc⟩ := hgen (mark M.carrier {∅, {ZFSet.pair ∅ ∅}}) (mark_mem cnt_pair)
        mark_pair_ne α₀ hα₀ fun α hα hlt ↦ by
          obtain ⟨h1, K, hK, h2⟩ := h α hα hlt
          exact ⟨fun h' ↦ h1 fun K hK ↦ he hα hK ▸ h' K hK, K, hK, he hα hK ▸ h2⟩
      exact ⟨α, hα, hα₀α, fun K hK ↦ he hα hK ▸ hc K hK⟩
    · exact hgen F₀ hF₀ hne α₀ hα₀ h
  · obtain ⟨α, hα, hαb, hcl, he⟩ := hth F₀ hF₀ P hP
    exact ⟨α, hα, hαb, hcl, he ▸ hbS α hα fun ⟨γ, hγ, h⟩ ↦
      ne_succ_of_countablyBounded (trans aleph2In_mem hα) hαb γ hγ h⟩

end TopologyByExample.Forcing.FilterLaver
