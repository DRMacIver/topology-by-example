/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# Countable spread of function spaces under Martin's axiom

Let `X` be a completely regular space with a left-separated sequence `(x α)` of length `ω₁`, and
let `f α` be a continuous function which is `1` at `x α` and vanishes at the earlier points.
Consider the finite sets of indices `p` such that `f α (x β) < 1 / 2` for all `α < β` in `p`. If
this order has the countable chain condition, then under `MA(ℵ₁)` there is an uncountable set of
indices all of whose pairs have this property, and the corresponding functions form a discrete
subspace of `C_p(X)`. Otherwise a `Δ`-system of incompatible conditions gives blocks of indices
such that the sums of the functions over the blocks form a discrete subspace. So under `MA(ℵ₁)` a
completely regular space whose function space has countable spread is hereditarily separable.

The conclusion is contained in a theorem of S. Todorcevic (Ann. New York Acad. Sci. 705 (1993)).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Cardinal TopologyByExample.Szentmiklossy

namespace TopologyByExample.OpenProblems.Resolved.MartinSpread

variable {X : Type} [TopologicalSpace X]

private theorem countable_of_isDiscrete {Y : Type} [TopologicalSpace Y] (hs : topSpread Y ≤ ℵ₀)
    {D : Set Y} (hd : IsDiscrete D) : D.Countable := by
  have hb : BddAbove {κ : Cardinal.{0} | ∃ D : Set Y, IsDiscrete D ∧ #D = κ} :=
    ⟨#Y, by rintro _ ⟨D, -, rfl⟩; exact mk_set_le D⟩
  exact le_aleph0_iff_set_countable.mp ((le_csSup hb ⟨D, hd, rfl⟩).trans hs)

/-- A family of functions separated by open sets has a countable index set. -/
private theorem countable_index (hs : topSpread (CpSpace X) ≤ ℵ₀) {F : Set OmegaOne}
    (g : OmegaOne → CpSpace X) (W : OmegaOne → Set (CpSpace X)) (hW : ∀ i, IsOpen (W i))
    (h1 : ∀ i ∈ F, g i ∈ W i) (h2 : ∀ i ∈ F, ∀ j ∈ F, g j ∈ W i → j = i) : F.Countable := by
  have hinj : InjOn g F := fun i hi j hj h ↦ h2 j hj i hi (h ▸ h1 j hj)
  refine countable_of_injective_of_countable_image hinj (countable_of_isDiscrete hs ?_)
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨i, hi, rfl⟩
  refine ⟨W i, hW i, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨h, j, hj, rfl⟩
    rw [h2 i hi j hj h]
    rfl
  · rintro _ rfl
    exact ⟨h1 i hi, i, hi, rfl⟩

/-- The sum of the values at a finite block of points. -/
private noncomputable def total (x : OmegaOne → X) (b : Finset OmegaOne) (g : CpSpace X) : ℝ :=
  ∑ a ∈ b, g.val (x a)

private theorem continuous_total (x : OmegaOne → X) (b : Finset OmegaOne) :
    Continuous (total x b) :=
  continuous_finsetSum _ fun a _ ↦ (continuous_apply (x a)).comp continuous_subtypeVal

/-- A left-separated sequence of length `ω₁` gives an uncountable discrete set of functions. -/
private theorem no_sequence [CompletelyRegularSpace X] (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (hs : topSpread (CpSpace X) ≤ ℵ₀) (x : OmegaOne → X)
    (hx : ∀ α, x α ∉ closure (x '' Iio α)) : False := by
  classical
  have hf (α : OmegaOne) : ∃ f : X → ℝ, Continuous f ∧ (∀ y, 0 ≤ f y) ∧ f (x α) = 1 ∧
      ∀ β < α, f (x β) = 0 := by
    obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular (x α) _
      isClosed_closure (hx α)
    refine ⟨fun y ↦ 1 - (f y : ℝ), by fun_prop, fun y ↦ sub_nonneg.mpr (f y).property.2,
      by simp [h0], fun β hβ ↦ ?_⟩
    have := h1 (subset_closure ⟨β, hβ, rfl⟩)
    simp only [Pi.one_apply] at this
    simp [this]
  choose f hfc hf0 hf1 hf2 using hf
  let V : OmegaOne → Set X := fun α ↦ {y | 1 / 2 ≤ f α y}
  by_cases hccc : SetTheory.CCC (Cond x V)
  · obtain ⟨F, hF, hcent⟩ := SetTheory.exists_uncountable_centred_of_martinsAxiom hMA hccc
      fun α ↦ (⟨{α}, by simp⟩ : Cond x V)
    refine hF (countable_index hs (fun α ↦ ⟨f α, hfc α⟩) (fun α ↦ {g | 1 / 2 < g.val (x α)})
      (fun α ↦ ?_) (fun α _ ↦ ?_) fun α hα β hβ h ↦ ?_)
    · exact isOpen_lt continuous_const ((continuous_apply (x α)).comp continuous_subtypeVal)
    · change 1 / 2 < f α (x α)
      rw [hf1]
      norm_num
    · change 1 / 2 < f β (x α) at h
      rcases lt_trichotomy β α with hlt | heq | hlt
      · obtain ⟨r, hr⟩ := hcent {α, β} (by simp [hα, hβ, Set.insert_subset_iff])
        have hαr : α ∈ r.val := hr α (by simp) (by simp)
        have hβr : β ∈ r.val := hr β (by simp) (by simp)
        exact (r.property β hβr α hαr hlt h.le).elim
      · exact heq
      · rw [hf2 β α hlt] at h
        norm_num at h
  · unfold SetTheory.CCC at hccc
    push Not at hccc
    obtain ⟨A, hA, hAc⟩ := hccc
    have hA' : ¬ (Subtype.val '' A).Countable := fun h ↦
      hAc (countable_of_injective_of_countable_image Subtype.val_injective.injOn h)
    obtain ⟨Δ, n, p, hpinj, hpA, hΔ, -, hblock⟩ := exists_delta_block_sequence _ hA'
    let B : OmegaOne → Finset OmegaOne := fun ξ ↦ p ξ \ Δ
    have hviol (i j : OmegaOne) (hij : i < j) : ∃ a ∈ B i, ∃ b ∈ B j, 1 / 2 ≤ f a (x b) := by
      by_contra! hc
      obtain ⟨ci, hciA, hci⟩ := hpA i
      obtain ⟨cj, hcjA, hcj⟩ := hpA j
      have hne : ci ≠ cj := fun h ↦ hij.ne (hpinj (hci.symm.trans ((congrArg _ h).trans hcj)))
      refine hA ci hciA cj hcjA hne ⟨⟨p i ∪ p j, ?_⟩, ?_, ?_⟩
      · intro α hα β hβ hαβ
        have hi' := ci.property
        have hj' := cj.property
        rw [hci] at hi'
        rw [hcj] at hj'
        rcases Finset.mem_union.1 hα with hαi | hαj <;>
          rcases Finset.mem_union.1 hβ with hβi | hβj
        · exact hi' α hαi β hβi hαβ
        · by_cases hαΔ : α ∈ Δ
          · exact hj' α (hΔ j hαΔ) β hβj hαβ
          by_cases hβΔ : β ∈ Δ
          · exact hi' α hαi β (hΔ i hβΔ) hαβ
          exact not_le.mpr (hc α (Finset.mem_sdiff.2 ⟨hαi, hαΔ⟩) β
            (Finset.mem_sdiff.2 ⟨hβj, hβΔ⟩))
        · by_cases hαΔ : α ∈ Δ
          · exact hi' α (hΔ i hαΔ) β hβi hαβ
          by_cases hβΔ : β ∈ Δ
          · exact hj' α hαj β (hΔ j hβΔ) hαβ
          exact absurd hαβ (not_lt.2 (hblock i j hij β (Finset.mem_sdiff.2 ⟨hβi, hβΔ⟩) α
            (Finset.mem_sdiff.2 ⟨hαj, hαΔ⟩)).le)
        · exact hj' α hαj β hβj hαβ
      · change ci.val ⊆ p i ∪ p j
        rw [hci]
        exact Finset.subset_union_left
      · change cj.val ⊆ p i ∪ p j
        rw [hcj]
        exact Finset.subset_union_right
    let g : OmegaOne → CpSpace X := fun i ↦
      ⟨fun y ↦ ∑ a ∈ B i, f a y, continuous_finsetSum _ fun a _ ↦ hfc a⟩
    have hnn (i j : OmegaOne) (b : OmegaOne) : 0 ≤ (g i).val (x b) :=
      Finset.sum_nonneg fun a _ ↦ hf0 a _
    have hbig {i j a b : OmegaOne} (ha : a ∈ B i) (hb : b ∈ B j) (h : 1 / 2 ≤ f a (x b)) :
        1 / 2 ≤ total x (B j) (g i) := by
      refine h.trans ((Finset.single_le_sum (f := fun a ↦ f a (x b)) (fun a _ ↦ hf0 a _) ha).trans
        ?_)
      exact Finset.single_le_sum (f := fun b ↦ (g i).val (x b)) (fun b _ ↦ hnn i j b) hb
    have hlt {i j : OmegaOne} (h : i < j) : 1 / 2 ≤ total x (B j) (g i) := by
      obtain ⟨a, ha, b, hb, hab⟩ := hviol i j h
      exact hbig ha hb hab
    have heq (i : OmegaOne) : 1 / 2 ≤ total x (B i) (g i) := by
      obtain ⟨a, ha, -⟩ := hviol i _ (Order.lt_succ i)
      exact hbig ha ha (by rw [hf1]; norm_num)
    have hgt {i j : OmegaOne} (h : j < i) : total x (B j) (g i) = 0 :=
      Finset.sum_eq_zero fun b hb ↦ Finset.sum_eq_zero fun a ha ↦ hf2 a b (hblock j i h b hb a ha)
    refine not_countable_univ (countable_index hs (F := univ) (fun i ↦ g (Order.succ i))
      (fun i ↦ {h | 1 / 4 < total x (B (Order.succ i)) h ∧ total x (B i) h < 1 / 4})
      (fun i ↦ ?_) (fun i _ ↦ ?_) fun i _ j _ h ↦ ?_)
    · exact (isOpen_lt continuous_const (continuous_total _ _)).inter
        (isOpen_lt (continuous_total _ _) continuous_const)
    · refine ⟨lt_of_lt_of_le (by norm_num) (heq _), ?_⟩
      rw [hgt (Order.lt_succ i)]
      norm_num
    · obtain ⟨h1, h2⟩ := h
      rcases lt_trichotomy j i with hji | hji | hji
      · have h3 : 1 / 2 ≤ total x (B i) (g (Order.succ j)) := by
          rcases (Order.succ_le_of_lt hji).lt_or_eq with h | h
          · exact hlt h
          · rw [h]
            exact heq i
        linarith
      · exact hji
      · rw [hgt (Order.succ_lt_succ hji)] at h1
        norm_num at h1

/-- Under `MA(ℵ₁)`, every subspace of a completely regular space with a function space of
countable spread is separable. -/
private theorem separable_subspace [CompletelyRegularSpace X]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hs : topSpread (CpSpace X) ≤ ℵ₀) (A : Set X) :
    SeparableSpace A := by
  by_contra hn
  obtain ⟨x, hx⟩ := exists_leftSeparated hn
  refine no_sequence hMA hs (fun α ↦ (x α).val) fun α h ↦ hx α ?_
  rw [closure_subtype, ← image_comp]
  exact h

private theorem kappa (h : SetTheory.MartinsAxiom) (hc : Cardinal.continuum.{0} ≠ ℵ_ 1) :
    SetTheory.MartinsAxiomKappa ℵ₁ :=
  h _ (lt_of_le_of_ne aleph_one_le_continuum hc.symm)

/-- TBE-OP-11169: under Martin's axiom and the failure of the continuum hypothesis, a Tychonoff
space whose function space has countable spread is countably tight. -/
public theorem op11169 :
    TkachukCpOpenProblems.MaNotChCpCountableSpreadImpliesCountablyTightConditional := by
  intro h hc X _ _ hs
  refine ⟨fun A y hy ↦ ?_⟩
  obtain ⟨D, hD, hd⟩ := (separable_subspace (kappa h hc) hs A).exists_countable_dense
  refine ⟨Subtype.val '' D, Subtype.coe_image_subset _ _, hD.image _, ?_⟩
  have h1 : A ⊆ closure (Subtype.val '' D) := fun a ha ↦ by
    have := hd ⟨a, ha⟩
    rwa [closure_subtype] at this
  exact closure_minimal h1 isClosed_closure hy

/-- TBE-OP-11170: under Martin's axiom and the failure of the continuum hypothesis, a Tychonoff
space whose function space has countable spread is separable. -/
public theorem op11170 :
    TkachukCpOpenProblems.MaNotChCpCountableSpreadImpliesSeparableConditional := by
  intro h hc X _ _ hs
  have := separable_subspace (kappa h hc) hs univ
  exact (Homeomorph.Set.univ X).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ X).continuous

end TopologyByExample.OpenProblems.Resolved.MartinSpread
