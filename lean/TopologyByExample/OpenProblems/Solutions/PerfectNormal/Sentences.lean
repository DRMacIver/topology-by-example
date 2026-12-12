/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Bridge.Basic

/-!
# First-order sentences for three perfectly normal space problems

The carrier and the topology are separate variables. Unbounded quantifiers range over
the model. In particular, only open covers belonging to the model are tested. Countability
and finiteness require injections in the model.

The compact nonseparable witness for TBE-OP-4829 works for TBE-OP-4827. Conversely a
witness for TBE-OP-4827 gives one for TBE-OP-4829 or TBE-OP-4864 according to its
internal compactness. Both deductions hold in the very same model.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing ZFFormula

/-- All opens lie in the carrier, which is open. The family is closed under binary
intersections and arbitrary unions, including the empty union. -/
def topologyF (x t : ℕ) : ZFFormula :=
  .and (.mem x t) <| .and (ball t (subset 0 (x + 1))) <| .and
    (ball t (ball (t + 1) (bex (t + 2) (ball (x + 3)
      ((ZFFormula.mem 0 1).iff (.and (.mem 0 2) (.mem 0 3)))))))
    (all ((subset 0 (t + 1)).imp (bex (t + 1) (ball (x + 2)
      ((ZFFormula.mem 0 1).iff (bex 2 (.mem 1 0)))))))

/-- Two sets cover the carrier. -/
def coverPairF (x a b : ℕ) : ZFFormula :=
  ball x ((ZFFormula.mem 0 (a + 1)).or (.mem 0 (b + 1)))

/-- If two opens cover the space, their complements have disjoint open neighbourhoods. -/
def normalF (x t : ℕ) : ZFFormula :=
  ball t (ball (t + 1) ((coverPairF (x + 2) 0 1).imp
    (bex (t + 2) (bex (t + 3) (.and (coverPairF (x + 4) 2 1)
      (.and (coverPairF (x + 4) 3 0) (ball (x + 4) (.not (.and (.mem 0 1) (.mem 0 2))))))))))

/-- The complement of each open set is a countable intersection of open sets. -/
def closedGdeltaF (x t w : ℕ) : ZFFormula :=
  ball t (.ex (.and (subset 0 (t + 2)) (.and (hasInjectionF 0 (w + 2))
    (ball (x + 2) ((ZFFormula.not (.mem 0 2)).iff (ball 1 (.mem 1 0)))))))

/-- A family covers the carrier. -/
def coversF (x f : ℕ) : ZFFormula :=
  ball x (bex (f + 1) (.mem 1 0))

/-- A subfamily covering the carrier and injecting into some natural number. -/
def finiteSubcoverF (x f w : ℕ) : ZFFormula :=
  .ex (.and (subset 0 (f + 1)) (.and (coversF (x + 1) 0)
    (bex (w + 1) (hasInjectionF 1 0))))

/-- Compactness, or countable compactness if the covers are restricted to countable ones. -/
def compactF (x t w : ℕ) (countableOnly : Bool) : ZFFormula :=
  all ((ZFFormula.and (subset 0 (t + 1)) (coversF (x + 1) 0)).imp
    (if countableOnly then (hasInjectionF 0 (w + 1)).imp (finiteSubcoverF (x + 1) 0 (w + 1))
     else finiteSubcoverF (x + 1) 0 (w + 1)))

/-- An internally countable subset of the carrier meets every nonempty open set. -/
def separableF (x t w : ℕ) : ZFFormula :=
  .ex (.and (subset 0 (x + 1)) (.and (hasInjectionF 0 (w + 1))
    (ball (t + 1) ((bex 0 top).imp (bex 1 (.mem 0 1))))))

/-- The bound variables in the body are the topology, its carrier, and omega, in that order. -/
def findSpace (extra : ZFFormula) : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (.ex (.and (topologyF 1 0) (.and (normalF 1 0)
    (.and (closedGdeltaF 1 0 2) (.and (compactF 1 0 2 true) extra)))))))

/-- A noncompact perfectly normal countably compact space. -/
def sentence4864 := findSpace (.not (compactF 1 0 2 false))

/-- A nonseparable perfectly normal compact space. -/
def sentence4829 := findSpace (.and (compactF 1 0 2 false) (.not (separableF 1 0 2)))

/-- A nonseparable perfectly normal countably compact space. -/
def sentence4827 := findSpace (.not (separableF 1 0 2))

theorem closed4864 : sentence4864.IsSentence := rfl
theorem closed4829 : sentence4829.IsSentence := rfl
theorem closed4827 : sentence4827.IsSentence := rfl

variable {M : Set ZFSet.{0}}

/-- The compact witness works in the countably compact case in the very same model. -/
theorem positive (h : Satisfies M sentence4829) : Satisfies M sentence4827 := by
  obtain ⟨w, hw, ho, x, hx, t, ht, hT, hn, hg, hc, _, hs⟩ := h
  exact ⟨w, hw, ho, x, hx, t, ht, hT, hn, hg, hc, hs⟩

/-- In any model, split a nonseparable witness according to its internal compactness. -/
theorem cases4827 (h : Satisfies M sentence4827) :
    Satisfies M sentence4829 ∨ Satisfies M sentence4864 := by
  obtain ⟨w, hw, ho, x, hx, t, ht, hT, hn, hg, hc, hs⟩ := h
  by_cases hk : Realize M (compactF 1 0 2 false) (envCons t (envCons x (envCons w fun _ ↦ ∅)))
  · exact Or.inl ⟨w, hw, ho, x, hx, t, ht, hT, hn, hg, hc, hk, hs⟩
  · exact Or.inr ⟨w, hw, ho, x, hx, t, ht, hT, hn, hg, hc, hk⟩

/-! ## Decoding each formula in a transitive model -/

variable [TransitiveModel M] {ρ : ℕ → ZFSet.{0}} {x t w : ℕ}

/-- Semantic form of the topology axioms. The family whose union is taken must be in M. -/
def IsTopologyIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) : Prop :=
  X ∈ T ∧ (∀ U ∈ T, U ⊆ X) ∧
    (∀ U ∈ T, ∀ V ∈ T, ∃ W ∈ T, ∀ p ∈ X, p ∈ W ↔ p ∈ V ∧ p ∈ U) ∧
    (∀ F ∈ M, F ⊆ T → ∃ W ∈ T, ∀ p ∈ X, p ∈ W ↔ ∃ U ∈ F, p ∈ U)

theorem realize_topologyF (hx : ρ x ∈ M) (ht : ρ t ∈ M) :
    Realize M (topologyF x t) ρ ↔ IsTopologyIn M (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  rw [topologyF, IsTopologyIn, realize_and, realize_and, realize_and]
  refine and_congr Iff.rfl (and_congr ?_ (and_congr ?_ ?_))
  · rw [realize_ball_of_transitive tr ht]
    refine forall_congr' fun U ↦ imp_congr_right fun hu ↦ ?_
    exact realize_subset tr (tr ht hu)
  · simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
      only [realize_iff, realize_and, realize_mem, realize_ball_of_transitive tr,
        realize_bex_of_transitive tr, envCons_zero, envCons_succ]
  · rw [realize_all]
    refine forall_congr' fun F ↦ imp_congr_right fun hf ↦ ?_
    rw [realize_imp, realize_subset tr hf]
    simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
      only [realize_iff, realize_mem, realize_ball_of_transitive tr,
        realize_bex_of_transitive tr, envCons_zero, envCons_succ]

/-- A two-element open cover gives disjoint neighbourhoods of the complements. -/
def NormalIn (X T : ZFSet.{0}) : Prop :=
  ∀ U ∈ T, ∀ V ∈ T, (∀ p ∈ X, p ∈ V ∨ p ∈ U) →
    ∃ A ∈ T, ∃ B ∈ T, (∀ p ∈ X, p ∈ V ∨ p ∈ A) ∧ (∀ p ∈ X, p ∈ U ∨ p ∈ B) ∧
      ∀ p ∈ X, ¬ (p ∈ B ∧ p ∈ A)

theorem realize_normalF (hx : ρ x ∈ M) (ht : ρ t ∈ M) :
    Realize M (normalF x t) ρ ↔ NormalIn (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
    only [normalF, coverPairF, NormalIn, realize_and, realize_or, realize_imp, realize_not,
      realize_mem, realize_ball_of_transitive tr, realize_bex_of_transitive tr,
      envCons_zero, envCons_succ]

/-- A family in the model witnesses each closed set being Gδ. -/
def ClosedGdeltaIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) : Prop :=
  ∀ U ∈ T, ∃ F ∈ M, F ⊆ T ∧ IsCountableIn M F ∧
    ∀ p ∈ X, p ∉ U ↔ ∀ V ∈ F, p ∈ V

theorem realize_closedGdeltaF (hx : ρ x ∈ M) (ht : ρ t ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (closedGdeltaF x t w) ρ ↔ ClosedGdeltaIn M (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  have hwm : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [closedGdeltaF, ClosedGdeltaIn, realize_ball_of_transitive tr ht]
  refine forall_congr' fun U ↦ imp_congr_right fun _ ↦ ?_
  rw [realize_ex]
  refine exists_congr fun F ↦ and_congr_right fun hf ↦ ?_
  rw [realize_and, realize_subset tr hf, realize_and, realize_hasInjectionF tr hf (by exact hwm),
    realize_ball_of_transitive tr (by exact hx)]
  refine and_congr Iff.rfl (and_congr ?_ ?_)
  · change HasInjectionIn M F (ρ w) ↔ _
    rw [hw, IsCountableIn]
  · exact forall_congr' fun p ↦ imp_congr_right fun _ ↦ by
      rw [realize_iff, realize_ball_of_transitive tr hf]
      rfl

/-- A countable set in the model meets every nonempty open. -/
def SeparableIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) : Prop :=
  ∃ D ∈ M, D ⊆ X ∧ IsCountableIn M D ∧ ∀ U ∈ T, (∃ _p ∈ U, True) → ∃ p ∈ D, p ∈ U

theorem realize_separableF (ht : ρ t ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (separableF x t w) ρ ↔ SeparableIn M (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  have hwm : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [separableF, SeparableIn, realize_ex]
  refine exists_congr fun D ↦ and_congr_right fun hd ↦ ?_
  rw [realize_and, realize_subset tr hd, realize_and, realize_hasInjectionF tr hd (by exact hwm),
    realize_ball_of_transitive tr (by exact ht)]
  refine and_congr Iff.rfl (and_congr ?_ ?_)
  · change HasInjectionIn M D (ρ w) ↔ _
    rw [hw, IsCountableIn]
  · refine forall_congr' fun U ↦ imp_congr_right fun hu ↦ ?_
    rw [realize_imp, realize_bex_of_transitive tr (tr ht hu), realize_bex_of_transitive tr hd]
    simp only [realize_top, realize_mem, envCons_zero, envCons_succ]

/-- A cover of X by a family F. -/
def Covers (X F : ZFSet.{0}) : Prop := ∀ p ∈ X, ∃ U ∈ F, p ∈ U

theorem realize_coversF {f : ℕ} (hx : ρ x ∈ M) (hf : ρ f ∈ M) :
    Realize M (coversF x f) ρ ↔ Covers (ρ x) (ρ f) := by
  have tr := TransitiveModel.trans (M := M)
  rw [coversF, Covers, realize_ball_of_transitive tr hx]
  exact forall_congr' fun p ↦ imp_congr_right fun _ ↦ by
    rw [realize_bex_of_transitive tr (by exact hf)]
    rfl

/-- Internal finite subcover, with a bound in omega. -/
def FiniteSubcoverIn (M : Set ZFSet.{0}) (X F : ZFSet.{0}) : Prop :=
  ∃ G ∈ M, G ⊆ F ∧ Covers X G ∧ ∃ n ∈ ZFSet.omega, HasInjectionIn M G n

theorem realize_finiteSubcoverF {f : ℕ} (hx : ρ x ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (finiteSubcoverF x f w) ρ ↔ FiniteSubcoverIn M (ρ x) (ρ f) := by
  have tr := TransitiveModel.trans (M := M)
  have hwm : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [finiteSubcoverF, FiniteSubcoverIn, realize_ex]
  refine exists_congr fun G ↦ and_congr_right fun hg ↦ ?_
  rw [realize_and, realize_subset tr hg, realize_and, realize_coversF (by exact hx) hg,
    realize_bex_of_transitive tr (by exact hwm)]
  refine and_congr Iff.rfl (and_congr Iff.rfl ?_)
  rw [← hw]
  refine exists_congr fun n ↦ and_congr_right fun hn ↦ ?_
  exact realize_hasInjectionF tr hg (tr hwm hn)

/-- Internal compactness with optional restriction to countable covers. -/
def CompactIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) (b : Bool) : Prop :=
  ∀ F ∈ M, F ⊆ T ∧ Covers X F →
    if b then IsCountableIn M F → FiniteSubcoverIn M X F else FiniteSubcoverIn M X F

theorem realize_compactF (b : Bool) (hx : ρ x ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (compactF x t w b) ρ ↔ CompactIn M (ρ x) (ρ t) b := by
  have tr := TransitiveModel.trans (M := M)
  have hwm : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [compactF, CompactIn, realize_all]
  refine forall_congr' fun F ↦ imp_congr_right fun hf ↦ ?_
  rw [realize_imp, realize_and, realize_subset tr hf, realize_coversF (by exact hx) hf]
  refine imp_congr Iff.rfl ?_
  cases b
  · exact realize_finiteSubcoverF (by exact hx) (by exact hw)
  · simp only [ite_true, realize_imp]
    rw [realize_hasInjectionF tr hf (by exact hwm), realize_finiteSubcoverF (by exact hx)
      (by exact hw)]
    simp only [envCons_zero, envCons_succ, IsCountableIn, hw]

/-- The common part of the witness in all three problems. -/
def BaseIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) : Prop :=
  IsTopologyIn M X T ∧ NormalIn X T ∧ ClosedGdeltaIn M X T ∧ CompactIn M X T true

/-- Semantic form of the shared existential quantifiers. -/
theorem satisfies_findSpace {extra : ZFFormula} {P : ZFSet.{0} → ZFSet.{0} → Prop}
    (h : ∀ X ∈ M, ∀ T ∈ M,
      Realize M extra (envCons T (envCons X (envCons ZFSet.omega fun _ ↦ ∅))) ↔ P X T) :
    Satisfies M (findSpace extra) ↔ ∃ X ∈ M, ∃ T ∈ M, BaseIn M X T ∧ P X T := by
  have tr := TransitiveModel.trans (M := M)
  have ho : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  unfold Satisfies findSpace
  rw [realize_ex]
  have aux : ∀ w ∈ M, Realize M (isOmega 0) (envCons w fun _ ↦ ∅) ↔ w = ZFSet.omega :=
    fun _ hw ↦ realize_isOmega_iff tr hw
  constructor
  · rintro ⟨w, hw, he, X, hx, T, ht, hT, hn, hg, hc, hp⟩
    obtain rfl := (aux w hw).mp he
    exact ⟨X, hx, T, ht, ⟨(realize_topologyF (by exact hx) ht).mp hT,
      (realize_normalF (by exact hx) ht).mp hn, (realize_closedGdeltaF (by exact hx) ht rfl).mp hg,
      (realize_compactF true (by exact hx) rfl).mp hc⟩, (h X hx T ht).mp hp⟩
  · rintro ⟨X, hx, T, ht, ⟨hT, hn, hg, hc⟩, hp⟩
    exact ⟨ZFSet.omega, ho, (aux _ ho).mpr rfl, X, hx, T, ht,
      (realize_topologyF (by exact hx) ht).mpr hT, (realize_normalF (by exact hx) ht).mpr hn,
      (realize_closedGdeltaF (by exact hx) ht rfl).mpr hg,
      (realize_compactF true (by exact hx) rfl).mpr hc, (h X hx T ht).mpr hp⟩

theorem satisfies4864 :
    Satisfies M sentence4864 ↔ ∃ X ∈ M, ∃ T ∈ M, BaseIn M X T ∧ ¬ CompactIn M X T false := by
  apply satisfies_findSpace
  intro X hx T _
  rw [realize_not, realize_compactF false (by exact hx) rfl]
  rfl

theorem satisfies4829 :
    Satisfies M sentence4829 ↔ ∃ X ∈ M, ∃ T ∈ M,
      BaseIn M X T ∧ CompactIn M X T false ∧ ¬ SeparableIn M X T := by
  apply satisfies_findSpace
  intro X hx T ht
  rw [realize_and, realize_not, realize_compactF false (by exact hx) rfl,
    realize_separableF ht rfl]
  rfl

theorem satisfies4827 :
    Satisfies M sentence4827 ↔ ∃ X ∈ M, ∃ T ∈ M, BaseIn M X T ∧ ¬ SeparableIn M X T := by
  apply satisfies_findSpace
  intro X _ T ht
  rw [realize_not, realize_separableF ht rfl]
  rfl

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
