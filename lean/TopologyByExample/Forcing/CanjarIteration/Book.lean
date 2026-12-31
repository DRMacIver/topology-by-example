/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Stems
public import TopologyByExample.Forcing.HechlerIteration.Book
import TopologyByExample.Forcing.MartinAxiom.CentredColours

/-!
# The bookkeeping of the iteration

The property of a stage is expressed uniformly in all models, so that the bookkeeping theorem for
finite support iterations applies. The property is required only at the stages where the given
family is still unbounded.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- The statement that a relation is a stage is uniform in the model. The variables are the
relation, the length, the set of natural numbers, the set of sequences and the family. -/
theorem pure_stage : PureFormula.{u} (fun T ρ ↦
    Stage T (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 0)) := by
  have h₁ : PureFormula.{u} (fun T ρ ↦
      (∀ ξ ∈ ρ 1, ZFSet.pair ξ ξ ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 1, ∀ z ∈ ρ 1, z = ∅ → ZFSet.pair ξ z ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ ζ ∈ ρ 1, ZFSet.pair ξ η ∈ ρ 0 → ZFSet.pair η ζ ∈ ρ 0 →
        ZFSet.pair ξ ζ ∈ ρ 0) ∧
      (∃ c ∈ T, (∀ ξ ∈ ρ 1, ∃ k ∈ ρ 2, ZFSet.pair ξ k ∈ c) ∧ ∀ k ∈ ρ 2, ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1,
        ZFSet.pair ξ k ∈ c → ZFSet.pair η k ∈ c → ∃ ζ ∈ ρ 1, ZFSet.pair ζ k ∈ c ∧
          ZFSet.pair ζ ξ ∈ ρ 0 ∧ ZFSet.pair ζ η ∈ ρ 0)) := by
    pure_terms
  have h₂ : PureFormula.{u} (fun T ρ ↦
      ∀ D ∈ T, (∀ ξ ∈ ρ 1, ∀ n ∈ ρ 2, ∃ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 ∧ ∃ v ∈ ρ 2,
        ZFSet.pair η (ZFSet.pair n v) ∈ D) →
      ∃ r ∈ ρ 1, ∀ ξ ∈ ρ 1, ∀ m ∈ ρ 2, ∃ n ∈ ρ 2, m ⊆ n ∧ ∃ η ∈ ρ 1, ∃ v ∈ ρ 2,
        ZFSet.pair η (ZFSet.pair n v) ∈ D ∧ ZFSet.pair r (ZFSet.pair n v) ∈ ρ 4 ∧
          ∃ ζ ∈ ρ 1, ZFSet.pair ζ η ∈ ρ 0 ∧ ZFSet.pair ζ ξ ∈ ρ 0) := by
    pure_terms
  have h₃ : PureFormula.{u} (fun T ρ ↦
      ∃ e ∈ T, (∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 → ∀ a ∈ ρ 2, ZFSet.pair ξ a ∈ e →
        ZFSet.pair η a ∈ e) ∧
      (∀ ξ ∈ ρ 1, ∀ n ∈ ρ 2, ∃ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 ∧
        ∃ a ∈ ρ 2, n ⊆ a ∧ ZFSet.pair η a ∈ e) ∧
      ∀ A ∈ T, A ⊆ ρ 2 → ∀ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 ∧ ∃ k ∈ ρ 2,
        (∀ ζ ∈ ρ 1, ZFSet.pair ζ η ∈ ρ 0 → ∀ a ∈ ρ 2, k ⊆ a → ZFSet.pair ζ a ∈ e → a ∈ A) ∨
        (∀ ζ ∈ ρ 1, ZFSet.pair ζ η ∈ ρ 0 → ∀ a ∈ ρ 2, k ⊆ a → ZFSet.pair ζ a ∈ e →
          ¬ a ∈ A)) := by
    pure_terms
  have h₄ : PureFormula.{u} (fun T ρ ↦
      ∃ c ∈ T, (∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 → ∀ s ∈ ρ 3, ∀ t ∈ ρ 3,
        ZFSet.pair ξ s ∈ c → ZFSet.pair η t ∈ c → s ⊆ t) ∧
      ∀ X ∈ T, (∀ s ∈ ρ 3, ∃ t ∈ ρ 3, s ⊆ t ∧ ¬ t ∈ X) → ∀ ξ ∈ ρ 1, ∃ η ∈ ρ 1,
        ZFSet.pair η ξ ∈ ρ 0 ∧ ∃ t ∈ ρ 3, ZFSet.pair η t ∈ c ∧ ¬ t ∈ X) := by
    pure_terms
  exact (h₁.and (h₂.and (h₃.and h₄))).of_iff fun T _ ρ _ ↦
    ⟨fun ⟨⟨a, b, c, d⟩, e, f, g⟩ ↦ ⟨a, b, c, d, e, f, g⟩,
      fun ⟨a, b, c, d, e, f, g⟩ ↦ ⟨⟨a, b, c, d⟩, e, f, g⟩⟩

/-- The property handed to the bookkeeping theorem. -/
def stageProperty (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ W ∈ T, ∃ Q ∈ T, ∃ B ∈ T, ∃ q ∈ T, q = ZFSet.pair Q B ∧ ρ 2 = ZFSet.pair W q ∧
    ((∀ D ∈ T, (∀ n ∈ W, ∃ v ∈ W, ZFSet.pair n v ∈ D) →
      ∃ ξ ∈ ρ 1, ∀ m ∈ W, ∃ n ∈ W, m ⊆ n ∧ ∃ v ∈ W,
        ZFSet.pair n v ∈ D ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B) →
      Stage T (ρ 1) W Q B (ρ 0))

/-- The conditional requirement at a Canjar stage is first-order. -/
theorem pure_stageProperty : PureFormula (stageProperty.{u}) := by
  have h := pure_stage.{u}.reindex (fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 2 | _ => 1)
  unfold stageProperty
  refine pure_ex (pure_ex (pure_ex (pure_ex (PureFormula.and ?_ (PureFormula.and ?_
    (PureFormula.imp ?_ ?_))))))
  · exact (PureDelta0.isPair 2 1 0).toPureFormula
  · exact (PureDelta0.isPair 3 0 6).toPureFormula
  · pure_terms
  · exact h.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- For the bookkeeping parameters the requirement applies exactly when `B` is unbounded. -/
theorem stageProperty_iff {T : Set ZFSet.{u}} [TransitiveModel T] {R O Q B : ZFSet.{u}}
    (hQ : Q ∈ T) (hB : B ∈ T) :
    stageProperty T (FSBook.env R O (ZFSet.pair ZFSet.omega (ZFSet.pair Q B))) ↔
      (Unbounded T O B → Stage T O ZFSet.omega Q B R) := by
  constructor
  · rintro ⟨W, _, Q', _, B', _, q, _, hq, hp, h⟩
    subst hq
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (show ZFSet.pair ZFSet.omega (ZFSet.pair Q B) = _ from hp)
    obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp h₂
    subst h₁ h₂ h₃
    exact h
  · exact fun h ↦ ⟨_, omega_mem, Q, hQ, B, hB, _, pair_mem hQ hB, rfl, rfl, h⟩

/-- The sets of one colour show that the preorder of a stage is σ-centred. -/
theorem Stage.isSigmaCentredIn {N : Set ZFSet.{u}} [TransitiveModel N] {O R Q B : ZFSet.{u}}
    {P : ForcingPoset N} (hO : P.P = O) (hR : P.le = R) (h : Stage N O ZFSet.omega Q B R) :
    IsSigmaCentredIn N P := by
  subst hO hR
  obtain ⟨c, hc, htot, hcol⟩ := h.colour
  exact isSigmaCentredIn_of_covering_colours (M := N) P P.P_mem hc htot
    (centredColours_of_directed ⟨_, P.one_mem_P⟩ (fun A hA ↦
      have hA := (mem_finSubsetsIn P.P_mem).mp hA
      ⟨hA.2.1, hA.2.2.finite⟩) h.refl h.trans hcol)

/-- A Canjar stage can be required at any point of an iteration, including one which uses other
orders. The requirement is vacuous if `B` has ceased to be unbounded. -/
theorem exists_stageProperty (M : CTM.{u}) (hch : CHIn M.carrier) {B : ZFSet.{u}}
    (hB : B ∈ M.carrier)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B)
    {book α : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
    ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      stageProperty (M.extend _ hK).carrier (FSBook.env R (aleph1In M.carrier)
        (ZFSet.pair ZFSet.omega (ZFSet.pair rndBinSeqs B))) := by
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)) hK
  have hch' := fsIter_chIn M hb hbf hα hch hK
  have hB' : B ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hB
  by_cases hu : Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B
  · obtain ⟨R, hR, hRs, h⟩ := exists_stage hch' hB' (h1.symm ▸ hu) hdown
    rw [h1] at hRs h
    exact ⟨R, hR, hRs, (stageProperty_iff rndBinSeqs_mem hB').mpr fun _ ↦ h⟩
  · exact ⟨∅, empty_mem _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      (stageProperty_iff rndBinSeqs_mem hB').mpr fun h ↦ (hu h).elim⟩

/-- The iteration has the stage property wherever the family is still unbounded. -/
theorem exists_book (M : CTM.{u}) (hch : CHIn M.carrier) {B : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
        (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B →
          Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega rndBinSeqs B
            (fsEvalRel M.carrier (apply book α) (genericSet (FSBook.before M hb hbf hα) K)) := by
  have hQ : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨book, hb, hbf, h⟩ := FSBook.exists_book M pure_stageProperty
      (p := ZFSet.pair ZFSet.omega (ZFSet.pair rndBinSeqs B))
      (pair_mem omega_mem (pair_mem hQ hB)) fun _ hb hbf _ hα _ hK ↦
        exists_stageProperty M hch hB hdown hb hbf hα hK
  exact ⟨book, hb, hbf, fun α hα K hK ↦
    (stageProperty_iff (T := (M.extend _ hK).carrier) rndBinSeqs_mem
      (subset_genericExtension _ hK.one_mem hB)).mp (h α hα K hK)⟩

section

variable (M : CTM.{u}) {book α Q B : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
  (hα : α ∈ aleph2In M.carrier)

/-- A stage is a ccc preorder, and it is σ-centred in the extension. -/
theorem stageGood (h : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
      Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega Q B
        (fsEvalRel M.carrier (apply book α) (genericSet (FSBook.before M hb hbf hα) K))) :
    ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α),
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
          (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hbf hα) hG.1 hK) :=
  fsIter_good_of_sigmaCentred M hb hbf hα fun K hK ↦ ⟨_, rfl, (h K hK).refl,
    fun ξ hξ ↦ (h K hK).top ξ hξ ∅ (omega_subset_aleph1In ZFSet.omega_zero) rfl, (h K hK).trans,
    fun _ hQ hR ↦ (h K hK).isSigmaCentredIn hQ hR⟩

end

end TopologyByExample.Forcing.CanjarIteration
