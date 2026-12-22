/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Stems
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# The bookkeeping of the iteration

The property of a stage is expressed uniformly in all models, so that the bookkeeping theorem for
finite support iterations applies. The property is required only at the stages where the given
family is still unbounded.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- The statement that a relation is a stage is uniform in the model. The variables are the
relation, the length, the set of natural numbers, the set of sequences and the family. -/
private theorem pure_stage : PureFormula.{u} (fun T ρ ↦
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
private def Property (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ W ∈ T, ∃ Q ∈ T, ∃ B ∈ T, ∃ q ∈ T, q = ZFSet.pair Q B ∧ ρ 2 = ZFSet.pair W q ∧
    ((∀ D ∈ T, (∀ n ∈ W, ∃ v ∈ W, ZFSet.pair n v ∈ D) →
      ∃ ξ ∈ ρ 1, ∀ m ∈ W, ∃ n ∈ W, m ⊆ n ∧ ∃ v ∈ W,
        ZFSet.pair n v ∈ D ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B) →
      Stage T (ρ 1) W Q B (ρ 0))

private theorem pure_property : PureFormula (Property.{u}) := by
  have h := pure_stage.{u}.reindex (fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 2 | _ => 1)
  unfold Property
  refine pure_ex (pure_ex (pure_ex (pure_ex (PureFormula.and ?_ (PureFormula.and ?_
    (PureFormula.imp ?_ ?_))))))
  · exact (PureDelta0.isPair 2 1 0).toPureFormula
  · exact (PureDelta0.isPair 3 0 6).toPureFormula
  · pure_terms
  · exact h.of_iff fun _ _ _ _ ↦ Iff.rfl

private theorem property_iff {T : Set ZFSet.{u}} [TransitiveModel T] {R O Q B : ZFSet.{u}}
    (hQ : Q ∈ T) (hB : B ∈ T) :
    Property T (FSBook.env R O (ZFSet.pair ZFSet.omega (ZFSet.pair Q B))) ↔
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
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := P.P_mem
  have hPP := powersetIn_mem hP
  let 𝒞 := ZFSet.sep (fun X ↦ ∃ k ∈ ZFSet.omega, ∀ ξ ∈ P.P, ξ ∈ X ↔ ZFSet.pair ξ k ∈ c)
    (powersetIn N P.P)
  have h𝒞 : 𝒞 ∈ N := by
    refine sep_mem' hPP ?_
    definable_terms
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (I := 𝒞) (B := ZFSet.omega)
    (P := fun X k ↦ ∀ ξ ∈ P.P, ξ ∈ X ↔ ZFSet.pair ξ k ∈ c) h𝒞 hωN (by
      unfold Definable2
      definable_terms) (fun X hX ↦ (ZFSet.mem_sep.mp hX).2)
  refine ⟨𝒞, h𝒞, ⟨F, hF, isInjection_of_apply_inj hFf fun X hX Y hY he ↦ ?_⟩, fun X hX ↦ ?_,
    fun ξ hξ ↦ ?_⟩
  · have hXP := ((mem_powersetIn hP).mp (ZFSet.mem_sep.mp hX).1).2
    have hYP := ((mem_powersetIn hP).mp (ZFSet.mem_sep.mp hY).1).2
    have h₁ := hFs X hX
    have h₂ := hFs Y hY
    rw [← he] at h₂
    ext ξ
    exact ⟨fun h ↦ (h₂ ξ (hXP h)).mpr ((h₁ ξ (hXP h)).mp h),
      fun h ↦ (h₁ ξ (hYP h)).mpr ((h₂ ξ (hYP h)).mp h)⟩
  · obtain ⟨hXm, k, hk, hXk⟩ := ZFSet.mem_sep.mp hX
    have hXP := ((mem_powersetIn hP).mp hXm).2
    refine ⟨hXP, fun A hA hAX ⟨n, f, hf, hfb⟩ ↦ ?_⟩
    have aux (n : ℕ) : ∀ A ∈ N, A ⊆ X → ∀ g ∈ N, IsBijection (zfNat n) A g →
        A = ∅ ∨ ∃ ζ ∈ P.P, ZFSet.pair ζ k ∈ c ∧ ∀ η ∈ A, ZFSet.pair ζ η ∈ P.le := by
      induction n with
      | zero =>
        intro A _ _ g _ hg
        refine .inl ((ZFSet.eq_empty _).mpr fun η hη ↦ ?_)
        obtain ⟨i, hi, _⟩ := hg.2.2 η hη
        exact ZFSet.notMem_empty _ hi
      | succ n ih =>
        intro A hA hAX g hg hgb
        obtain ⟨η, hη, h1, h2, h3⟩ := b3_isBijection_sdiff_singleton hA hg hgb
        have hηP := hXP (hAX hη)
        have hηk := (hXk η hηP).mp (hAX hη)
        have hcase {x : ZFSet.{u}} (hx : x ∈ A) : x = η ∨ x ∈ A \ {η} := by
          by_cases hxη : x = η
          · exact .inl hxη
          · exact .inr (ZFSet.mem_sdiff.mpr ⟨hx, fun h ↦ hxη (ZFSet.mem_singleton.mp h)⟩)
        have hs : A \ {η} ⊆ X := fun x hx ↦ hAX (ZFSet.mem_sdiff.mp hx).1
        rcases ih _ h1 hs _ h2 h3 with h0 | ⟨ζ, hζ, hζk, hle⟩
        · refine .inr ⟨η, hηP, hηk, fun x hx ↦ ?_⟩
          rcases hcase hx with rfl | hx
          · exact h.refl _ hηP
          · exact (ZFSet.notMem_empty x (h0 ▸ hx)).elim
        · obtain ⟨θ, hθ, hθk, h₁, h₂⟩ := hcol k hk ζ hζ η hηP hζk hηk
          refine .inr ⟨θ, hθ, hθk, fun x hx ↦ ?_⟩
          rcases hcase hx with rfl | hx
          · exact h₂
          · exact P.le_trans h₁ (hle x hx)
    rcases aux n A hA hAX f hf hfb with rfl | ⟨ζ, hζ, -, hle⟩
    · exact ⟨P.one, P.one_mem_P, fun p hp ↦ (ZFSet.notMem_empty _ hp).elim⟩
    · exact ⟨ζ, hζ, hle⟩
  · obtain ⟨k, hk, hξk⟩ := htot ξ hξ
    have hkN := TransitiveModel.trans hωN hk
    refine ⟨ZFSet.sep (fun ξ ↦ ZFSet.pair ξ k ∈ c) P.P, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hP).mpr ⟨?_, ZFSet.sep_subset⟩, k, hk, fun ξ hξ ↦
        ZFSet.mem_sep.trans (and_iff_right hξ)⟩, ZFSet.mem_sep.mpr ⟨hξ, hξk⟩⟩
    refine sep_mem' hP ?_
    definable_terms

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
  obtain ⟨book, hb, hbf, h⟩ := FSBook.exists_book M pure_property
      (p := ZFSet.pair ZFSet.omega (ZFSet.pair rndBinSeqs B))
      (pair_mem omega_mem (pair_mem hQ hB)) fun book hb hbf α hα K hK ↦ by
    have hccc := fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ hccc hK
    have hch' : CHIn (M.extend _ hK).carrier := by
      have := b3_ch_ccc_powerset_omega_bound M _ hccc aleph1In_mem omega_subset_aleph1In
        (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hch) (b3_hasInjectionIn_fsDomain_aleph1 hα) hK
      change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
      rwa [h1]
    have hB' : B ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hB
    by_cases hu : Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B
    · obtain ⟨R, hR, hRs, h⟩ := exists_stage hch' hB' (h1.symm ▸ hu) hdown
      rw [h1] at hRs h
      exact ⟨R, hR, hRs, (property_iff rndBinSeqs_mem hB').mpr fun _ ↦ h⟩
    · exact ⟨∅, empty_mem _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        (property_iff rndBinSeqs_mem hB').mpr fun h ↦ (hu h).elim⟩
  exact ⟨book, hb, hbf, fun α hα K hK ↦
    (property_iff (T := (M.extend _ hK).carrier) rndBinSeqs_mem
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
          (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hbf hα) hG.1 hK) := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hF := apply_mem_codomain hbf hα
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) (apply book α) := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    have hc := h K hK
    refine ⟨fun ξ hξ ↦ hc.refl ξ hξ, fun ξ hξ ↦ hc.top ξ hξ ∅ h0 rfl, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) := by
    exact (h K hK).isSigmaCentredIn rfl rfl
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, hs⟩

end

end TopologyByExample.Forcing.CanjarIteration
