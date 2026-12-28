/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.SuccBasic
public import TopologyByExample.Forcing.PPoint.Limit
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.Iteration.SuccRecover

/-!
# The extensions at the stages of a countable support iteration

The extension at a successor stage is a generic extension, by the iterand, of the extension at the
previous stage, and the extension at stage zero is the ground model. By induction, a reflexive and
transitive relation between models which holds at every step, and passes to limits, holds between
the extension at a stage and that at every later stage.

## Main results

* `PartitionForcing.stage_induction`: induction along the stages of an iteration.
* `extension_induction`: induction along the extensions at the stages of an iteration.
* `ProperPreservation.exists_split_restrict`: the extension at a successor stage.
* `ProperPreservation.holdsBetween_of_steps`: relations between the extensions at two stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open TopologyByExample.Forcing.TransitiveModel TopologyByExample.Forcing.PPointLimit

namespace TopologyByExample.Forcing.PartitionForcing

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}

/-- The extension after a stage is a generic extension of the one before it, by a filter consisting
of the values of the conditions at this stage. -/
theorem split_full (s : CSIterSucc.Stage.{u}) {K : Set ZFSet.{u}}
    (hK : IsGeneric s.pre K) (he : s.K = K)
    {Q : ForcingPoset (s.M.extend s.pre hK).carrier} (hQ : s.Q.eval hK = Q) :
    ∃ H, ∃ hH : IsGeneric Q H,
      s.after.carrier = ((s.M.extend s.pre hK).extend Q hH).carrier ∧
      (∀ T ∈ H, ∃ p ∈ s.J, s.α ∈ dom p ∧ val K (apply p s.α) = T) ∧
      ∀ p ∈ s.J, s.α ∈ dom p → val K (apply p s.α) ∈ H := by
  subst K Q
  exact ⟨s.H, s.hH, s.after_eq_step, fun _ hT ↦ hT, fun _ hp ↦ s.coord_mem hp⟩

/-- The extension at a successor stage is a generic extension, by the iterand, of the extension
at the previous stage. -/
theorem exists_split {γ : ZFSet.{u}} (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    {J : Set ZFSet.{u}} (hJ : IsGeneric (P S hs) J) :
    ∃ K, ∃ hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K,
      ∃ H, ∃ hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H,
        (M.extend _ hJ).carrier = ((M.extend _ hK).extend _ hH).carrier := by
  let s : CSIterSucc.Stage := ⟨M, _, S, γ, hγ, hs, _, hJ⟩
  have hK : IsGeneric s.pre s.K :=
    csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hγ) hs s.lo_subset hJ
  obtain ⟨H, hH, h, -⟩ := split_full s hK rfl rfl
  exact ⟨s.K, hK, H, hH, h⟩

/-- An ordinal which is not a limit is the successor of one of its members. -/
theorem eq_succ_of_not_limit {α : ZFSet.{u}} (ha : ZFSet.IsOrdinal α)
    (h : ¬ ∀ γ ∈ α, insert γ γ ∈ α) : ∃ γ ∈ α, α = insert γ γ := by
  push Not at h
  obtain ⟨γ, hg, hnot⟩ := h
  refine ⟨γ, hg, ?_⟩
  rcases (ZFSet.isOrdinal_succ (ha.mem hg)).mem_trichotomous ha with h | h | h
  · exact (hnot h).elim
  · exact h.symm
  · rcases ZFSet.mem_insert_iff.mp h with hEq | hlt
    · exact (ZFSet.mem_irrefl α (hEq ▸ hg)).elim
    · exact (ZFSet.mem_irrefl α (ha.isTransitive.mem_trans hlt hg)).elim

/-- Induction along the stages of an iteration. -/
theorem stage_induction {C : ∀ β : ZFSet.{u}, β ∈ insert κ κ → Prop}
    (h0 : ∀ h : ∅ ∈ insert κ κ, C ∅ h)
    (hs : ∀ γ (hγ : γ ∈ κ) (h : insert γ γ ∈ insert κ κ),
      C γ (ZFSet.mem_insert_of_mem κ hγ) → C (insert γ γ) h)
    (hl : ∀ β (hβ : β ∈ insert κ κ), β ≠ ∅ → (∀ k ∈ β, insert k k ∈ β) →
      (∀ k ∈ β, ∀ hk, C k hk) → C β hβ) (S : CSIterSpec M κ) :
    ∀ β (hβ : β ∈ insert κ κ), C β hβ := by
  intro β
  induction hrk : β.rank using WellFoundedLT.induction generalizing β with
  | ind rk ih =>
    intro hβ
    by_cases hne : β = ∅
    · subst hne; exact h0 hβ
    · by_cases h : ∀ γ ∈ β, insert γ γ ∈ β
      · exact hl β hβ hne h fun k hk hk' ↦ ih k.rank (hrk ▸ ZFSet.rank_lt_of_mem hk) k rfl hk'
      · obtain ⟨γ, hg, rfl⟩ := eq_succ_of_not_limit (csIter_isOrdinal S hβ) h
        exact hs γ (csIter_subset_kappa S hβ hg) hβ
          (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hg) γ rfl _)

/-- Induction along the stages of an iteration, when the limit step includes the empty stage. -/
theorem stage_induction_of_limit {C : ∀ β : ZFSet.{u}, β ∈ insert κ κ → Prop}
    (hs : ∀ γ (hγ : γ ∈ κ) (h : insert γ γ ∈ insert κ κ),
      C γ (ZFSet.mem_insert_of_mem κ hγ) → C (insert γ γ) h)
    (hl : ∀ β (hβ : β ∈ insert κ κ), (∀ k ∈ β, insert k k ∈ β) →
      (∀ k ∈ β, ∀ hk, C k hk) → C β hβ) (S : CSIterSpec M κ) :
    ∀ β (hβ : β ∈ insert κ κ), C β hβ :=
  stage_induction (fun h ↦ hl _ h (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim) hs (fun β hβ _ ↦ hl β hβ) S

/-- The only condition at stage zero is empty. -/
theorem stage_zero {h : ∅ ∈ insert κ κ} {p : ZFSet.{u}} (hp : p ∈ (P S h).P) : p = ∅ := by
  have hs := (mem_csIterP S h).mp hp
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
  obtain ⟨δ, v, rfl⟩ := hs.2.1.1 z hz
  exact (ZFSet.notMem_empty δ (hs.2.2.1 (mem_dom.mpr ⟨v, hz⟩))).elim

/-- Stage zero has only one generic filter. -/
theorem generic_stage_zero {h : ∅ ∈ insert κ κ} {K : Set ZFSet.{u}} (hK : IsGeneric (P S h) K) :
    K = {∅} := by
  ext p
  refine ⟨fun hp ↦ stage_zero (hK.subset hp), ?_⟩
  rintro rfl
  exact hK.one_mem

end TopologyByExample.Forcing.PartitionForcing

namespace TopologyByExample.Forcing.ProperPreservation

open PartitionForcing

variable {M : CTM.{u}} {κ d k : ZFSet.{u}} {S : CSIterSpec M κ} {hd : d ∈ insert κ κ}
  {hk : k ∈ insert κ κ} {G : Set ZFSet.{u}}

/-- The extension at a successor stage is a generic extension by the iterand, with the previous
extension given by the restricted filter. -/
theorem exists_split_restrict {γ : ZFSet.{u}} (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    {J : Set ZFSet.{u}} (hJ : IsGeneric (P S hs) J) :
    ∃ hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ))
        {p | p ∈ (P S (ZFSet.mem_insert_of_mem κ hγ)).P ∧ p ∈ J},
      ∃ H, ∃ hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H,
        (M.extend _ hJ).carrier = ((M.extend _ hK).extend _ hH).carrier := by
  let s : CSIterSucc.Stage := ⟨M, _, S, γ, hγ, hs, _, hJ⟩
  have hK : IsGeneric s.pre s.K :=
    csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hγ) hs s.lo_subset hJ
  obtain ⟨H, hH, h, -⟩ := split_full s hK rfl rfl
  exact ⟨hK, H, hH, h⟩

/-- Equal generic filters have the same extension. -/
theorem extend_congr {R : ForcingPoset M.carrier} {G G' : Set ZFSet.{u}}
    (hG : IsGeneric R G) (hG' : IsGeneric R G') (h : G = G') :
    (M.extend _ hG).carrier = (M.extend _ hG').carrier := by
  subst h; rfl

/-- Restricting a filter to an earlier stage can be done in two steps. -/
theorem restrict_restrict_filter (hdk : d ⊆ k) (G : Set ZFSet.{u}) :
    {p | p ∈ (P S hd).P ∧ p ∈ G} =
      {p | p ∈ (P S hd).P ∧ p ∈ {p | p ∈ (P S hk).P ∧ p ∈ G}} :=
  Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, (lift_le hk hdk (.refl h.1)).mem_left, h.2⟩,
    fun h ↦ ⟨h.1, h.2.2⟩⟩

/-- The extension at an earlier stage is contained in that at a later stage. -/
theorem restrict_extension_subset (hdk : d ⊆ k) (hG : IsGeneric (P S hk) G) :
    (M.extend _ (csIter_generic_restrict S hd hk hdk hG)).carrier ⊆ (M.extend _ hG).carrier := by
  have h := (csIterInclEmbedding M S hd hk hdk).genericExtension_subset G
  rw [csIterInclEmbedding_preimage] at h
  exact h

/-- Every iteration has a stage zero. -/
theorem zero_stage (S : CSIterSpec M κ) : ∅ ∈ insert κ κ := by
  rcases ZFSet.isOrdinal_empty.mem_trichotomous (csIter_isOrdinal S (ZFSet.mem_insert κ κ)) with
    h | h | h
  · exact ZFSet.mem_insert_of_mem κ h
  · exact h ▸ ZFSet.mem_insert _ _
  · exact (ZFSet.notMem_empty _ h).elim

/-- Stage zero of an iteration adds nothing. -/
theorem extend_zero (h : ∅ ∈ insert κ κ) (hG : IsGeneric (P S h) G) :
    (M.extend _ hG).carrier = M.carrier := by
  refine (genericExtension_subset_of_mem _ hG.subset (fun _ h ↦ h) ?_).antisymm
    (subset_genericExtension _ hG.one_mem)
  have he : genericSet (P S h) G = (P S h).P := ZFSet.ext fun p ↦ by
    rw [mem_genericSet hG.subset]
    exact ⟨fun hp ↦ hG.subset hp, fun hp ↦
      ((stage_zero hp).trans (stage_zero (P S h).one_mem_P).symm) ▸ hG.one_mem⟩
  exact he ▸ (P S h).P_mem

/-- **Induction along the extensions of an iteration.** A property of the ground model which passes
from the extension at each stage to its extension by the iterand, and to the extensions at limit
stages, holds for the extensions at all stages. -/
theorem extension_induction {C : CTM.{u} → Prop} (h0 : C M)
    (hs : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      C (M.extend _ hK) → ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        C ((M.extend _ hK).extend _ hH))
    (hl : ∀ β (hβ : β ∈ insert κ κ), β ≠ ∅ → (∀ k ∈ β, insert k k ∈ β) →
      (∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K), C (M.extend _ hK)) →
        ∀ G (hG : IsGeneric (P S hβ) G), C (M.extend _ hG)) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G), C (M.extend _ hG) := by
  have congr {N N' : CTM.{u}} (he : N.carrier = N'.carrier) (h : C N') : C N := by
    obtain ⟨A, hA⟩ := N
    obtain ⟨B, hB⟩ := N'
    obtain rfl : A = B := he
    exact h
  refine stage_induction (fun h G hG ↦ congr (extend_zero h hG) h0) (fun γ hγ h ih J hJ ↦ ?_) hl S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  exact congr he (hs γ hγ K hK (ih K hK) H hH)

/-- The relation `R`, which may depend on the generic filter at stage `d`, holds between the
extensions at the stages `d` and `k`. -/
def HoldsBetween (S : CSIterSpec M κ) (R : Set ZFSet.{u} → Set ZFSet.{u} → Set ZFSet.{u} → Prop)
    {d k : ZFSet.{u}} (hd : d ∈ insert κ κ) (hk : k ∈ insert κ κ) (hdk : d ⊆ k) : Prop :=
  ∀ G (hG : IsGeneric (P S hk) G), R {p | p ∈ (P S hd).P ∧ p ∈ G}
    (M.extend _ (csIter_generic_restrict S hd hk hdk hG)).carrier (M.extend _ hG).carrier

/-- **Induction from a stage on.** A reflexive and transitive relation between transitive models
which holds between each extension from stage `d` on and the next, and passes to limit stages,
holds between the extension at stage `d` and that at each later stage. -/
theorem holdsBetween_of_steps {R : Set ZFSet.{u} → Set ZFSet.{u} → Set ZFSet.{u} → Prop}
    {d : ZFSet.{u}} (hd : d ∈ insert κ κ) (hrefl : ∀ H V, R H V V)
    (htrans : ∀ {H V W W'} [TransitiveModel V] [TransitiveModel W], M.carrier ⊆ V → V ⊆ W →
      R H V W → R H W W' → R H V W')
    (hstep : ∀ γ (hγ : γ ∈ κ), d ⊆ γ → ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H), R {p | p ∈ (P S hd).P ∧ p ∈ K}
        (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier)
    (hlim : ∀ β (hβ : β ∈ insert κ κ), d ∈ β → (∀ k ∈ β, insert k k ∈ β) → ∀ hdb : d ⊆ β,
      (∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) (hdk : d ⊆ k), HoldsBetween S R hd hk hdk) →
        HoldsBetween S R hd hβ hdb) :
    ∀ β (hβ : β ∈ insert κ κ) (hdb : d ⊆ β), HoldsBetween S R hd hβ hdb := by
  have key (β) (hβ : β ∈ insert κ κ) (h : d = β) (hdb : d ⊆ β) : HoldsBetween S R hd hβ hdb := by
    subst h
    intro G hG
    rw [extend_congr (csIter_generic_restrict S hd hβ hdb hG) hG
      (Set.ext fun p ↦ ⟨fun hp ↦ hp.2, fun hp ↦ ⟨hG.subset hp, hp⟩⟩)]
    exact hrefl _ _
  refine stage_induction (fun h hdb ↦ key _ h (ZFSet.ext fun z ↦ ⟨fun hz ↦ hdb hz, fun hz ↦
    (ZFSet.notMem_empty z hz).elim⟩) hdb) (fun γ hγ h ih hdb ↦ ?_)
    (fun β hβ hne hl ih hdb ↦ ?_) S
  · have hγ' := ZFSet.mem_insert_of_mem κ hγ
    rcases (csIter_isOrdinal S hd).mem_trichotomous (csIter_isOrdinal S h) with h' | h' | h'
    · have hdγ : d ⊆ γ := by
        rcases ZFSet.mem_insert_iff.mp h' with rfl | h'
        · exact fun _ h ↦ h
        · exact (csIter_isOrdinal S hγ').isTransitive _ h'
      intro J hJ
      obtain ⟨hK, H, hH, he⟩ := exists_split_restrict hγ h hJ
      rw [he, extend_congr _ (csIter_generic_restrict S hd hγ' hdγ hK)
        (restrict_restrict_filter hdγ J), restrict_restrict_filter (hd := hd) (hk := hγ') hdγ J]
      have := (M.extend _ (csIter_generic_restrict S hd hγ' hdγ hK)).model
      have := (M.extend _ hK).model
      exact htrans (V := (M.extend _ (csIter_generic_restrict S hd hγ' hdγ hK)).carrier)
        (W := (M.extend _ hK).carrier) (subset_genericExtension _
          (csIter_generic_restrict S hd hγ' hdγ hK).one_mem) (restrict_extension_subset hdγ hK)
        (ih hdγ _ hK) (hstep γ hγ hdγ _ hK H hH)
    · exact key _ _ h' hdb
    · exact (ZFSet.mem_irrefl _ (hdb h')).elim
  · rcases (csIter_isOrdinal S hd).mem_trichotomous (csIter_isOrdinal S hβ) with h' | h' | h'
    · exact hlim β hβ h' hl hdb ih
    · exact key _ _ h' hdb
    · exact (ZFSet.mem_irrefl _ (hdb h')).elim

end TopologyByExample.Forcing.ProperPreservation
