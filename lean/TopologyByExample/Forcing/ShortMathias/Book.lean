/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ShortMathias.Mathias
public import TopologyByExample.Forcing.CompactnessFails.WideHechler
import all TopologyByExample.Forcing.CompactnessFails.WideHechler
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerIteration.Reals
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Interleaving Hechler and ultrafilter Mathias forcing

Use Hechler forcing at zero and limits, and a σ-centred order adding an unsplit real at
successors. Both orders are given on a fixed set of the size of the final continuum.

The construction adapts the iteration of Hechler forcing in
`TopologyByExample.Forcing.CompactnessFails.WideHechler`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Frame

open TransitiveModel Hechler

/-- Stages with no last predecessor. -/
def LimitStage (α : ZFSet.{u}) : Prop := ∀ ξ ∈ α, ∃ η ∈ α, ξ ∈ η

/-- The alternation of the two kinds of iterands. -/
def Alternating (N : Set ZFSet.{u}) [TransitiveModel N] (α O R : ZFSet.{u}) : Prop :=
  (LimitStage α → ∃ e ∈ N, IsCopy N R O e) ∧
  (¬ LimitStage α → ShortMathias.Stage N O ZFSet.omega R)

private def Formula (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (LimitStage (ρ 3) → Hechler.Raw T ρ) ∧ (¬ LimitStage (ρ 3) → ShortMathias.Raw T ρ)

private theorem pure_formula : PureFormula Formula.{u} := by
  have h : PureFormula.{u} (fun _ ρ ↦ LimitStage (ρ 3)) :=
    (PureDelta0.ball 3 (PureDelta0.bex 4 (PureDelta0.mem 1 0))).toPureFormula
  exact (h.imp Hechler.pureFormula_raw).and (h.not.imp ShortMathias.pure_raw)

private theorem formula_iff {N : Set ZFSet.{u}} [TransitiveModel N] {R O α : ZFSet.{u}} :
    Formula N (env R O FS.{u} α) ↔ Alternating N α O R := by
  refine and_congr (imp_congr Iff.rfl Hechler.raw_iff) (imp_congr Iff.rfl ?_)
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, omega_mem, rfl, h⟩⟩

variable {M : CTM.{u}} (I : Frame M.carrier)

/-- The data at a stage of the iteration. -/
def IsMixedBook {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), I.Good β (I.le book β) (apply book β) ∧
    (∀ T : ForcingPoset M.carrier, I.StageCCC hb hbf T hβ) ∧
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      Alternating (M.extend _ hK).carrier β I.W
        (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K))

private theorem mixed_stage {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (hc : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
      Alternating (M.extend _ hK).carrier β I.W
        (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K))) :
    I.Good β (I.le book β) (apply book β) ∧
      ∀ T : ForcingPoset M.carrier, I.StageCCC hb hbf T hβ := by
  by_cases hl : LimitStage β
  · exact I.hechler_stage hb hbf hβ fun K hK ↦ (hc K hK).1 hl
  refine ⟨(I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (apply_mem_codomain hbf hβ)).mpr fun K hK ↦ ?_, fun T ↦
      I.stageCCC_of_sigmaCentred hb hbf T hβ fun _ K hK ↦
        ((hc K hK).2 hl).sigmaCentred rfl rfl⟩
  have h := (hc K hK).2 hl
  refine ⟨h.refl, h.top, fun ξ η ζ h1 h2 ↦ ?_⟩
  obtain ⟨hξ, hη, -⟩ := I.mem_eval.mp h1
  exact h.trans ξ hξ η hη ζ (I.mem_eval.mp h2).2.1 h1 h2

/-- The alternating iteration exists whenever all the intermediate reals can be indexed by
the common carrier of the posets. -/
theorem exists_hechler_mathias_book (hW : ZFSet.omega ⊆ I.W)
    (hWW : HasInjectionIn M.carrier (ZFSet.prod I.W I.W) I.W)
    (hpow : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K), HasInjectionIn
        (M.extend _ hK).carrier (powersetIn (M.extend _ hK).carrier ZFSet.omega) I.W) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      I.IsMixedBook hb hbf := by
  obtain ⟨book, hb, hbf, h⟩ := I.exists_book pure_formula.{u} (p := FS) FS_mem
    (fun book hb hbf α hα h ↦ (I.mixed_stage hb hbf hα fun K hK ↦
      formula_iff.mp (h K hK)).2 _) fun book hb hbf α hα hccc K hK ↦ by
      have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have hi := hWW.in_larger_model hsub
      have hp := hpow book hb hbf α hα hccc K hK
      by_cases hl : LimitStage α
      · obtain ⟨R, hR, hr, hc⟩ := exists_isCopy_of_power (hsub I.W_mem) hW hi hp
        exact ⟨R, hR, hr, formula_iff.mpr ⟨fun _ ↦ hc, fun h ↦ (h hl).elim⟩⟩
      · obtain ⟨R, hR, hr, hc⟩ := ShortMathias.exists_stage (hsub I.W_mem) hW hi hp
        exact ⟨R, hR, hr, formula_iff.mpr ⟨fun h ↦ (hl h).elim, fun _ ↦ hc⟩⟩
  refine ⟨book, hb, hbf, fun β hβ ↦ ?_⟩
  have hc (K) (hK : IsGeneric (I.before hb hbf hβ) K) := formula_iff.mp ((h β hβ).2 K hK)
  obtain ⟨h1, h2⟩ := I.mixed_stage hb hbf hβ hc
  exact ⟨h1, h2, hc⟩

variable {I} {book : ZFSet.{u}} {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
  {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Reals added over the previous level. The two conclusions apply at different stages. -/
def AddsReals (N V : Set ZFSet.{u}) [TransitiveModel V] (β : ZFSet.{u}) : Prop :=
  (LimitStage β →
    (∃ h ∈ omegaFunsIn V, ∀ f ∈ N, ZFSet.IsFunc ZFSet.omega ZFSet.omega f → EventuallyLe f h) ∧
    ∃ c ∈ cantorRealsIn V, ∀ T ∈ N, IsNowhereDenseTree T → ¬ InTreeBody c T) ∧
  (¬ LimitStage β → ∃ Y ∈ V, ShortMathias.Unsplit N Y)

/-- Each stage adds the required reals. -/
theorem IsMixedBook.exists_reals (h : I.IsMixedBook hb hbf) (hβ : β ∈ I.L)
    (hβ' : insert β β ∈ insert I.L I.L)
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hβ') G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β)) :
    AddsReals (M.extend _ hK).carrier (M.extend _ hG).carrier β := by
  obtain ⟨hgood, -, hcopy⟩ := h β hβ
  obtain ⟨H, hH, hHO, hdir, hgen⟩ := I.stage_generic (hβ := hβ) (hα := hβ') hgood hG hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hR := I.eval_mem_ext (N := (M.extend _ hK).carrier) hsub (apply_mem_codomain hbf hβ)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hNK : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    I.extend_subset hb hbf hβ' (ZFSet.mem_insert_of_mem _ hβ)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK hG rfl
  refine ⟨fun hl ↦ ?_, fun hl ↦ ((hcopy _ hK).2 hl).exists_unsplit
    (hsub I.W_mem) hR hNK hH hHO hdir hgen⟩
  obtain ⟨e, he, hc⟩ := (hcopy _ hK).1 hl
  obtain ⟨S, hS, h⟩ := exists_stems hc hR (hsub I.W_mem) he hNK hH hHO hdir hgen
  obtain ⟨E, hEM, hE, hE'⟩ := Hechler.exists_often (N := M.carrier)
  exact ⟨⟨_, mem_omegaFunsIn.mpr ⟨sUnion_mem hS, h.isFunc hE hE'⟩,
    fun f hf hff ↦ h.dominates hE hE' (mem_omegaFunsIn.mpr ⟨hf, hff⟩)⟩,
    h.exists_cohen (hsub hEM) hE hE' hNK hS⟩

end TopologyByExample.Forcing.Frame
