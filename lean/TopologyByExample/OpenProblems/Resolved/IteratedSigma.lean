/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.CpOmegaOnePlusOne.SigmaMetacompact
import TopologyByExample.OpenProblems.Resolved.FortRetractions

/-!
# Iterated function spaces of the one-point compactification of a discrete space of size `ω₁`

Let `X` be the one-point compactification of a discrete space of size `ω₁`. Every subspace of every
iterated function space `C_{p,n}(X)`, `n ≥ 1`, is `σ`-metacompact, but `C_p(X)` is not hereditarily
Lindelöf, because the characteristic functions of the isolated points form an uncountable discrete
subspace. This answers Problem 4.5.19 of V. V. Tkachuk's *A Cp-Theory Problem Book* in the
negative, also for compact spaces.

The proof uses a system of retractions of length `ω₁` on each iterated function space, together with
compatible structures of Lindelöf `Σ`-spaces and dense unions of countably many invariant compact
sets. These are passed on from two consecutive iterated function spaces to the next one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Order OnePoint

public section

namespace TopologyByExample.OpenProblems.Resolved.RetractionSystem

open TkachukCpOpenProblems

/-- The structure which is passed on along the iterated function spaces. -/
private def IsStage (T : Type) [TopologicalSpace T] : Prop :=
  T2Space T ∧ Nonempty T ∧ ∃ (r : OmegaOne → T → T) (h : IsSystem r),
    (∀ t, ∃ ξ, r ξ t = t) ∧ Nonempty (Sigma r) ∧ Nonempty (Sigma (dual r h.continuous)) ∧
      (∃ K : ℕ → Set T, IsDenseFamily r K) ∧
        ∃ K : ℕ → Set (CpSpace T), IsDenseFamily (dual r h.continuous) K

private theorem IsStage.cpSpace {T : Type} [TopologicalSpace T] (h : IsStage T) :
    IsStage (CpSpace T) := by
  obtain ⟨_, _, r, h, hr, ⟨S⟩, ⟨S'⟩, ⟨K, hK⟩, hK'⟩ := h
  have := t2Space (T := T)
  obtain ⟨N, hN⟩ := S.exists_isFamily
  obtain ⟨N', hN'⟩ := S'.exists_isFamily
  have hf := h.fixed_dual hN hr
  exact ⟨t2Space, ⟨⟨fun _ ↦ 0, continuous_const⟩⟩, _, h.dual, hf, ⟨S'⟩,
    h.nonempty_sigma_dual_dual S hN' (h.dual.fixed_dual hN' hf), hK', hK.dual_dual h.continuous⟩

private theorem IsStage.sigmaMetacompact {T : Type} [TopologicalSpace T] (h : IsStage T)
    (S : Set (CpSpace T)) : SigmaMetacompact S := by
  obtain ⟨_, _, r, h, hr, ⟨S⟩, -, ⟨K, hK⟩, -⟩ := h
  obtain ⟨N, hN⟩ := S.exists_isFamily
  exact hereditary h hN hK (h.fixed_dual hN hr) _

private theorem isStage_onePoint {D : Type} [TopologicalSpace D] [DiscreteTopology D]
    {e : D → OmegaOne} (he : Injective e) : IsStage (OnePoint D) :=
  ⟨inferInstance, inferInstance, cut e, isSystem_cut he, exists_cut_eq e,
    nonempty_sigma_of_compactSpace _, nonempty_sigma_cut he, ⟨_, isDenseFamily_univ _⟩,
    exists_isDenseFamily_cut he⟩

/-- The function spaces of homeomorphic spaces are homeomorphic. -/
private def cpCongr {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    CpSpace X ≃ₜ CpSpace Y where
  toFun f := ⟨f.val ∘ e.symm, f.property.comp e.symm.continuous⟩
  invFun f := ⟨f.val ∘ e, f.property.comp e.continuous⟩
  left_inv f := Subtype.ext (funext fun x ↦ congrArg f.val (e.symm_apply_apply x))
  right_inv f := Subtype.ext (funext fun y ↦ congrArg f.val (e.apply_symm_apply y))
  continuous_toFun := continuous_of_eval fun y ↦ continuous_eval (e.symm y)
  continuous_invFun := continuous_of_eval fun x ↦ continuous_eval (e x)

/-- **Iterated function spaces.** For the one-point compactification of a discrete space of size at
most `ω₁`, every subspace of each iterated function space is `σ`-metacompact. -/
theorem sigmaMetacompact_iterated {D : Type} [TopologicalSpace D] [DiscreteTopology D]
    {e : D → OmegaOne} (he : Injective e) {F : ℕ → Type} [∀ n, TopologicalSpace (F n)]
    (hF : IsCpIterChain (OnePoint D) F) (n : ℕ) (S : Set (F (n + 1))) :
    SigmaMetacompact S := by
  have key (n : ℕ) : ∃ (T : Type) (_ : TopologicalSpace T), IsStage T ∧ Nonempty (F n ≃ₜ T) := by
    induction n with
    | zero => exact ⟨OnePoint D, _, isStage_onePoint he, hF.1⟩
    | succ n ih =>
      obtain ⟨T, _, hT, ⟨u⟩⟩ := ih
      obtain ⟨v⟩ := hF.2 n
      exact ⟨CpSpace T, _, hT.cpSpace, ⟨v.trans (cpCongr u)⟩⟩
  obtain ⟨T, _, hT, ⟨u⟩⟩ := key n
  obtain ⟨v⟩ := hF.2 n
  let w := v.trans (cpCongr u)
  exact CpOrdinal.isSigmaMetacompact_of_homeomorph (hT.sigmaMetacompact (w '' S)) (w.image S).symm

/-- The function space of the one-point compactification of an uncountable discrete space is not
hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace {D : Type} [TopologicalSpace D] [DiscreteTopology D]
    [Uncountable D] : ¬ HereditarilyLindelofSpace (CpSpace (OnePoint D)) := by
  classical
  intro h
  have hc (i : D) : Continuous fun t : OnePoint D ↦ if t = i then (1 : ℝ) else 0 := by
    refine (OnePoint.continuous_iff_from_discrete _).mpr (tendsto_const_nhds.congr' ?_)
    filter_upwards [(finite_singleton i).compl_mem_cofinite] with j hj
    rw [ite_eq_right fun h ↦ hj (OnePoint.coe_injective h), ite_eq_right (OnePoint.infty_ne_coe i)]
  let c (i : D) : CpSpace (OnePoint D) := ⟨_, hc i⟩
  have hcc (i j : D) : (c i).val j = if j = i then 1 else 0 := by
    change (if (j : OnePoint D) = i then (1 : ℝ) else 0) = _
    simp only [OnePoint.coe_eq_coe]
  have hl : IsLindelof (range c) := HereditarilyLindelofSpace.isLindelof _
  obtain ⟨s, hs, hsc⟩ := hl.elim_countable_subcover (fun i : D ↦ {f | 0 < f.val i})
    (fun i ↦ isOpen_lt continuous_const (continuous_eval _)) (by
      rintro _ ⟨i, rfl⟩
      refine mem_iUnion.mpr ⟨i, ?_⟩
      change 0 < (c i).val i
      rw [hcc, ite_eq_left rfl]
      exact one_pos)
  refine not_countable_univ (α := D) (hs.mono fun i _ ↦ ?_)
  obtain ⟨j, hj, hij⟩ := mem_iUnion₂.mp (hsc (mem_range_self i))
  have h1 : 0 < (c i).val j := hij
  rw [hcc] at h1
  split_ifs at h1 with h2
  · exact h2 ▸ hj
  · exact absurd h1 (lt_irrefl 0)

private theorem exists_index : ∃ (D : Type) (_ : TopologicalSpace D) (_ : DiscreteTopology D)
    (_ : Uncountable D) (e : D → OmegaOne), Injective e :=
  ⟨OmegaOne, ⊥, @DiscreteTopology.mk _ ⊥ rfl, inferInstance, id, injective_id⟩

/-- **TBE-OP-4762.** There is a compact Hausdorff space all of whose iterated function spaces are
hereditarily `σ`-metacompact, although its function space is not hereditarily Lindelöf. -/
theorem op4762 : ¬ CompactIteratedCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof := by
  intro h
  obtain ⟨D, _, _, _, e, he⟩ := exists_index
  exact not_hereditarilyLindelofSpace (h (OnePoint D) inferInstance inferInstance inferInstance
    fun F _ hF n S ↦ sigmaMetacompact_iterated he hF n S)

/-- **TBE-OP-4733.** There is a Tychonoff space all of whose iterated function spaces are
hereditarily `σ`-metacompact, although its function space is not hereditarily Lindelöf. -/
theorem op4733 : ¬ IteratedCpHereditarilySigmaMetacompactImpliesHereditarilyLindelof :=
  fun h ↦ op4762 fun X _ hX _ _ hF ↦ h X hX hF

end TopologyByExample.OpenProblems.Resolved.RetractionSystem
