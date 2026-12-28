/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessModels.UniformisingTower
public import TopologyByExample.Theorems.CompletelyNormalTightness
import all TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV

/-!
# Uniformising towers and tightness

Let `A` be an increasing tower of length `ω₁` whose differences along clubs can be uniformised.
Then the space `γ(A)` is completely normal, so some separable completely normal compact Hausdorff
space is not countably tight.

Let `E` and `F` be separated sets. If the ordinals in one of them are bounded, then they have
disjoint neighbourhoods. Otherwise the ordinals which belong to both closures form a club, which is
disjoint from `E` and `F`. The part of the space between two consecutive points of the club is
countable, so there `E` and `F` have disjoint open neighbourhoods. A uniformising set makes these
neighbourhoods disjoint for different parts.

The treatment of the first cases follows the proof of
`completelyNormalSpace_gammaN_of_maSigmaCentred_alephOne`, which was written by Gemini (Google's AI
model).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.GammaNSpace

open OrdinalCombinatorics

variable {A : OmegaOne → Set ℕ}

/-- The points of a closed unbounded set which are not successors form a closed unbounded set. -/
private theorem closed_unbounded_limits {C : Set OmegaOne} (hC : IsClosed C)
    (hc : ∀ α, ∃ β ∈ C, α < β) : IsClosed {α ∈ C | ∀ β < α, ∃ ξ, β < ξ ∧ ξ < α} ∧
      ∀ α, ∃ β ∈ {α ∈ C | ∀ β < α, ∃ ξ, β < ξ ∧ ξ < α}, α < β := by
  constructor
  · change IsClosed (C ∩ {α | ∀ β < α, ∃ ξ, β < ξ ∧ ξ < α})
    refine hC.inter (isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun α hα ↦ ?_))
    have hα : ¬∀ β < α, ∃ ξ, β < ξ ∧ ξ < α := hα
    push Not at hα
    obtain ⟨β, hβ, h⟩ := hα
    refine ⟨Ioi β ∩ Iic α, fun x hx hx' ↦ ?_, isOpen_Ioi.inter (OmegaOne.isOpen_Iic α), hβ,
      mem_Iic.2 le_rfl⟩
    obtain ⟨ξ, h₁, h₂⟩ := (show ∀ β < x, ∃ ξ, β < ξ ∧ ξ < x from hx') β hx.1
    exact (h ξ h₁).not_gt (h₂.trans_le hx.2)
  · intro α₀
    choose f hf hlt using hc
    let s : ℕ → OmegaOne := fun n ↦ f^[n+1] α₀
    have hs (n) : s (n+1) = f (s n) := Function.iterate_succ_apply' f (n+1) α₀
    have hmono : StrictMono s := strictMono_nat_of_lt_succ fun n ↦ hs n ▸ hlt _
    have hbdd : BddAbove (range s) := OmegaOne.bddAbove_of_countable (countable_range s)
    have hsC (n) : s n ∈ C := by
      change f^[n+1] α₀ ∈ C
      rw [Function.iterate_succ_apply']
      exact hf _
    refine ⟨⨆ n, s n, ⟨hC.mem_of_tendsto (tendsto_atTop_ciSup hmono.monotone hbdd)
      (.of_forall hsC), fun β hβ ↦ ?_⟩, (hlt α₀).trans_le (le_ciSup hbdd 0)⟩
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hβ
    exact ⟨s n, hn, (hmono n.lt_succ_self).trans_le (le_ciSup hbdd (n+1))⟩

/-- Outside a clopen set `downSet A α` two separated sets may be treated separately. -/
private theorem sep_of_outside (hA : IsIncreasingOmega1Tower A) (α : OmegaOne)
    {E F : Set (GammaN A)} (hEF : Disjoint (closure E) F) (hFE : Disjoint E (closure F))
    (h : ∃ U V : Set (GammaN A), IsOpen U ∧ IsOpen V ∧ E ∩ (downSet A α)ᶜ ⊆ U ∧
      F ∩ (downSet A α)ᶜ ⊆ V ∧ Disjoint U V) :
    ∃ U V : Set (GammaN A), IsOpen U ∧ IsOpen V ∧ E ⊆ U ∧ F ⊆ V ∧ Disjoint U V := by
  let W₀ : Set (GammaN A) := downSet A α
  have : T2Space (GammaN A) := t2Space hA
  have hW₀o : IsOpen W₀ := isOpen_downSet hA α
  have hW₀c : IsClosed W₀ := isClosed_basic hA ⊥ α ∅
  obtain ⟨U₀, V₀, hU₀o, hV₀o, hEU₀, hFV₀, hUV₀⟩ :=
    sep_in_downSet' hA α inter_subset_right inter_subset_right
      (hEF.mono (closure_mono inter_subset_left) inter_subset_left)
      (hFE.mono inter_subset_left (closure_mono inter_subset_left))
  obtain ⟨U₁, V₁, hU₁o, hV₁o, hEU₁, hFV₁, hUV₁⟩ := h
  refine ⟨(U₀ ∩ W₀) ∪ (U₁ ∩ W₀ᶜ), (V₀ ∩ W₀) ∪ (V₁ ∩ W₀ᶜ),
    (hU₀o.inter hW₀o).union (hU₁o.inter hW₀c.isOpen_compl),
    (hV₀o.inter hW₀o).union (hV₁o.inter hW₀c.isOpen_compl), ?_, ?_, ?_⟩
  · intro x hx
    by_cases hxW : x ∈ W₀
    · exact Or.inl ⟨hEU₀ ⟨hx, hxW⟩, hxW⟩
    · exact Or.inr ⟨hEU₁ ⟨hx, hxW⟩, hxW⟩
  · intro x hx
    by_cases hxW : x ∈ W₀
    · exact Or.inl ⟨hFV₀ ⟨hx, hxW⟩, hxW⟩
    · exact Or.inr ⟨hFV₁ ⟨hx, hxW⟩, hxW⟩
  · rw [disjoint_left]
    rintro x (⟨hxU, hxW⟩ | ⟨hxU, hxW⟩) (⟨hxV, hxW'⟩ | ⟨hxV, hxW'⟩)
    · exact disjoint_left.1 hUV₀ hxU hxV
    · exact hxW' hxW
    · exact hxW hxW'
    · exact disjoint_left.1 hUV₁ hxU hxV

/-- A neighbourhood of an ordinal which is open in the part between two points of the club and
whose natural numbers satisfy an almost true condition. -/
private theorem exists_nhds (hA : IsIncreasingOmega1Tower A) {γ δ α : OmegaOne} (hγ : γ < α)
    (hδ : α ≤ δ) {O : Set (GammaN A)} (hO : IsOpen O) (hα : idx α ∈ O) {P : ℕ → Prop}
    (hP : ∀ᶠ n in atTop, n ∈ A δ → n ∉ A γ → P n) :
    ∃ N : Set (GammaN A), IsOpen N ∧ idx α ∈ N ∧ N ⊆ O ∧ (∀ ξ, idx ξ ∈ N → γ < ξ ∧ ξ ≤ δ) ∧
      ∀ n, nat n ∈ N → P n ∧ n ∈ A δ ∧ n ∉ A γ := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp hP
  have hmem : idx α ∈ basic A γ δ (Finset.range m) :=
    idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hγ, hδ⟩
  refine ⟨O ∩ basic A γ δ (Finset.range m), hO.inter (isOpen_basic hA _ _ _), ⟨hα, hmem⟩,
    inter_subset_left, fun ξ hξ ↦ ?_, fun n hn ↦ ?_⟩
  · have := idx_mem_basic.1 hξ.2
    exact ⟨WithBot.coe_lt_coe.1 this.1, this.2⟩
  · obtain ⟨h₁, h₂, h₃⟩ := nat_mem_basic.1 hn.2
    exact ⟨hm n (by simpa using h₃) h₁ h₂, h₁, h₂⟩

/-- **If the differences of an increasing `ω₁`-tower `A` along clubs can be uniformised, then `γ(A)`
is completely normal.** -/
theorem completelyNormalSpace_gammaN_of_uniformises (hA : IsIncreasingOmega1Tower A)
    (hU : ∀ C : Set OmegaOne, IsClub C → (∀ γ ∈ C, ∀ δ ∈ C, γ < δ → ∃ ξ, γ < ξ ∧ ξ < δ) →
      ∀ h : OmegaOne → Set ℕ, ∃ W, UniformisesTower A C h W) :
    CompletelyNormalSpace (GammaN A) := by
  classical
  have : T2Space (GammaN A) := t2Space hA
  refine ⟨fun E F hEF hFE ↦ separatedNhds_iff_disjoint.1 ?_⟩
  by_cases hE : BddAbove {α : OmegaOne | idx α ∈ E}
  · obtain ⟨β₀, hβ₀⟩ := hE
    exact sep_of_bddAbove_ord' hA hEF hFE hβ₀
  by_cases hF : BddAbove {α : OmegaOne | idx α ∈ F}
  · obtain ⟨β₀, hβ₀⟩ := hF
    obtain ⟨V, U, hVo, hUo, hFV, hEU, hVU⟩ := sep_of_bddAbove_ord' hA hFE.symm hEF.symm hβ₀
    exact ⟨U, V, hUo, hVo, hEU, hFV, hVU.symm⟩
  have hC₀ := closed_unbounded_limits ((isClosed_closure.preimage (continuous_idx hA)).inter
    (isClosed_closure.preimage (continuous_idx hA))) fun α ↦ by
      obtain ⟨β, hβ⟩ := exists_gt α
      obtain ⟨x, hx, hβx⟩ := (isClub_common_closure' hA hE hF).isCofinal β
      exact ⟨x, hx, hβ.trans_le hβx⟩
  set C : Set OmegaOne := {α ∈ {α : OmegaOne | idx α ∈ closure E ∧ idx α ∈ closure F} |
    ∀ β < α, ∃ ξ, β < ξ ∧ ξ < α}
  have hEC {α} (h : idx α ∈ E) : α ∉ C := fun hC ↦ disjoint_left.1 hFE h hC.1.2
  have hFC {α} (h : idx α ∈ F) : α ∉ C := fun hC ↦ disjoint_right.1 hEF h hC.1.1
  obtain ⟨c₀, hc₀⟩ : ∃ c₀, c₀ ∈ C := (hC₀.2 ⊥).imp fun _ h ↦ h.1
  refine sep_of_outside hA c₀ hEF hFE ?_
  -- The consecutive points of the club around an ordinal.
  have hint : ∀ α, c₀ < α → α ∉ C → ∃ γ ∈ C, ∃ δ ∈ C, γ < α ∧ α < δ ∧
      ∀ ξ ∈ C, γ < ξ → ¬ξ < δ := by
    intro α hα hαC
    obtain ⟨x, hx, hαx⟩ := hC₀.2 α
    have hne : {x | x ∈ C ∧ α < x}.Nonempty := ⟨x, hx, hαx⟩
    let δ := WellFounded.min wellFounded_lt _ hne
    have hδ : δ ∈ C ∧ α < δ := WellFounded.min_mem wellFounded_lt _ hne
    have hbdd : BddAbove (C ∩ Iio α) := ⟨α, fun _ h ↦ h.2.le⟩
    have hγ : sSup (C ∩ Iio α) ∈ C :=
      hC₀.1.closure_subset_iff.2 inter_subset_left (csSup_mem_closure ⟨c₀, hc₀, hα⟩ hbdd)
    have hγα : sSup (C ∩ Iio α) < α := lt_of_le_of_ne
      (csSup_le ⟨c₀, hc₀, hα⟩ fun _ h ↦ h.2.le) fun h ↦ hαC (h ▸ hγ)
    refine ⟨_, hγ, δ, hδ.1, hγα, hδ.2, fun ξ hξ h₁ h₂ ↦ ?_⟩
    rcases lt_trichotomy ξ α with h | rfl | h
    · exact h₁.not_ge (le_csSup hbdd ⟨hξ, h⟩)
    · exact hαC hξ
    · exact WellFounded.not_lt_min wellFounded_lt _ (show ξ ∈ {x | x ∈ C ∧ α < x} from ⟨hξ, h⟩) h₂
  -- Neighbourhoods in the part of the space between consecutive points.
  have hnext : ∀ γ ∈ C, ∃ δ ∈ C, γ < δ ∧ ∀ ξ ∈ C, γ < ξ → ¬ξ < δ := by
    intro γ _
    obtain ⟨x, hx, hγx⟩ := hC₀.2 γ
    have hne : {x | x ∈ C ∧ γ < x}.Nonempty := ⟨x, hx, hγx⟩
    have hδ := WellFounded.min_mem wellFounded_lt _ hne
    exact ⟨_, hδ.1, hδ.2, fun ξ hξ h₁ ↦ WellFounded.not_lt_min wellFounded_lt _
      (show ξ ∈ {x | x ∈ C ∧ γ < x} from ⟨hξ, h₁⟩)⟩
  choose! nx hnxC hnx hnx' using hnext
  have huniq {γ δ} (hγ : γ ∈ C) (hδ : δ ∈ C) (h : γ < δ) (h' : ∀ ξ ∈ C, γ < ξ → ¬ξ < δ) :
      δ = nx γ := le_antisymm (not_lt.1 (h' _ (hnxC γ hγ) (hnx γ hγ))) (not_lt.1 (hnx' γ hγ δ hδ h))
  have hsep : ∀ γ : OmegaOne, ∃ U V : Set (GammaN A), IsOpen U ∧ IsOpen V ∧
      E ∩ basic A γ (nx γ) ∅ ⊆ U ∧ F ∩ basic A γ (nx γ) ∅ ⊆ V ∧ Disjoint U V := fun γ ↦ by
    have hsub : basic A γ (nx γ) ∅ ⊆ downSet A (nx γ) := by
      rintro (n | ξ) h
      · exact nat_mem_basic.2 ⟨(nat_mem_basic.1 h).1, by simp, by simp⟩
      · exact idx_mem_basic.2 ⟨WithBot.bot_lt_coe _, (idx_mem_basic.1 h).2⟩
    exact sep_in_downSet' hA (nx γ) (inter_subset_right.trans hsub) (inter_subset_right.trans hsub)
      (hEF.mono (closure_mono inter_subset_left) inter_subset_left)
      (hFE.mono inter_subset_left (closure_mono inter_subset_left))
  choose U V hUo hVo hEU hFV hUV using hsep
  obtain ⟨W, hW⟩ := hU C ⟨fun s hs hne _ α hα ↦
    hC₀.1.closure_subset (closure_mono hs (hα.mem_closure hne)),
    fun α ↦ (hC₀.2 α).imp fun _ h ↦ ⟨h.1, h.2.le⟩⟩ (fun γ _ δ hδ h ↦ hδ.2 γ h)
    fun γ ↦ {n | nat n ∈ U γ}
  -- The two open sets.
  let S : Set (GammaN A) := {x | (∀ n, x = nat n → nat n ∈ E ∨ (n ∈ W ∧ nat n ∉ F)) ∧
    ∀ ξ, x = idx ξ → ∃ γ ∈ C, γ < ξ ∧ ξ ≤ nx γ ∧ idx ξ ∈ U γ}
  let T : Set (GammaN A) := {x | (∀ n, x = nat n → nat n ∈ F ∨ (n ∉ W ∧ nat n ∉ E)) ∧
    ∀ ξ, x = idx ξ → ∃ γ ∈ C, γ < ξ ∧ ξ ≤ nx γ ∧ idx ξ ∈ V γ}
  have hnotEF {x} (h₁ : x ∈ E) (h₂ : x ∈ F) : False :=
    disjoint_left.1 hEF (subset_closure h₁) h₂
  have hbas {γ n} (h₁ : n ∈ A (nx γ)) (h₂ : n ∉ A γ) : nat n ∈ basic A γ (nx γ) ∅ :=
    nat_mem_basic.2 ⟨h₁, h₂, by simp⟩
  refine ⟨interior S, interior T, isOpen_interior, isOpen_interior, ?_, ?_, ?_⟩
  · rintro (n | α) ⟨hx, hxc⟩
    · refine mem_interior.2 ⟨{nat n}, ?_, isOpen_singleton_nat hA n, rfl⟩
      rintro _ rfl
      exact ⟨fun m hm ↦ .inl (hm ▸ hx), fun _ h ↦ (nat_ne_idx _ _ h).elim⟩
    · have hx : idx α ∈ E := hx
      have hα : c₀ < α := not_le.1 fun h ↦ hxc (idx_mem_basic.2 ⟨WithBot.bot_lt_coe _, h⟩)
      obtain ⟨γ, hγ, δ, hδ, hγα, hαδ, h⟩ := hint α hα (hEC hx)
      obtain rfl := huniq hγ hδ (hγα.trans hαδ) h
      obtain ⟨N, hNo, hαN, hNO, hN, hN'⟩ := exists_nhds hA hγα hαδ.le (hUo γ)
        (hEU γ ⟨hx, idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hγα, hαδ.le⟩⟩) (hW γ hγ _ hδ
          (hγα.trans hαδ) h)
      refine mem_interior.2 ⟨N, fun y hy ↦ ⟨?_, ?_⟩, hNo, hαN⟩
      · rintro n rfl
        obtain ⟨h₁, h₂, h₃⟩ := hN' n hy
        exact .inr ⟨h₁.2 (hNO hy), fun hF ↦ disjoint_left.1 (hUV γ) (hNO hy)
          (hFV γ ⟨hF, hbas h₂ h₃⟩)⟩
      · rintro ξ rfl
        exact ⟨γ, hγ, (hN ξ hy).1, (hN ξ hy).2, hNO hy⟩
  · rintro (n | α) ⟨hx, hxc⟩
    · refine mem_interior.2 ⟨{nat n}, ?_, isOpen_singleton_nat hA n, rfl⟩
      rintro _ rfl
      exact ⟨fun m hm ↦ .inl (hm ▸ hx), fun _ h ↦ (nat_ne_idx _ _ h).elim⟩
    · have hx : idx α ∈ F := hx
      have hα : c₀ < α := not_le.1 fun h ↦ hxc (idx_mem_basic.2 ⟨WithBot.bot_lt_coe _, h⟩)
      obtain ⟨γ, hγ, δ, hδ, hγα, hαδ, h⟩ := hint α hα (hFC hx)
      obtain rfl := huniq hγ hδ (hγα.trans hαδ) h
      obtain ⟨N, hNo, hαN, hNO, hN, hN'⟩ := exists_nhds hA hγα hαδ.le (hVo γ)
        (hFV γ ⟨hx, idx_mem_basic.2 ⟨WithBot.coe_lt_coe.2 hγα, hαδ.le⟩⟩) (hW γ hγ _ hδ
          (hγα.trans hαδ) h)
      refine mem_interior.2 ⟨N, fun y hy ↦ ⟨?_, ?_⟩, hNo, hαN⟩
      · rintro n rfl
        obtain ⟨h₁, h₂, h₃⟩ := hN' n hy
        exact .inr ⟨fun hn ↦ disjoint_right.1 (hUV γ) (hNO hy) (h₁.1 hn),
          fun hE ↦ disjoint_right.1 (hUV γ) (hNO hy) (hEU γ ⟨hE, hbas h₂ h₃⟩)⟩
      · rintro ξ rfl
        exact ⟨γ, hγ, (hN ξ hy).1, (hN ξ hy).2, hNO hy⟩
  · refine disjoint_left.2 fun x hS hT ↦ ?_
    obtain ⟨hS, hS'⟩ := interior_subset hS
    obtain ⟨hT, hT'⟩ := interior_subset hT
    rcases x with n | ξ
    · rcases hS n rfl with h | h <;> rcases hT n rfl with h' | h'
      exacts [hnotEF h h', h'.2 h, h.2 h', h'.1 h.1]
    · obtain ⟨γ, hγ, h₁, h₂, h₃⟩ := hS' ξ rfl
      obtain ⟨γ', hγ', h₁', h₂', h₃'⟩ := hT' ξ rfl
      obtain rfl : γ = γ' := by
        rcases lt_trichotomy γ γ' with h | h | h
        · exact (hnx' γ hγ γ' hγ' h (h₁'.trans_le h₂)).elim
        · exact h
        · exact (hnx' γ' hγ' γ hγ h (h₁.trans_le h₂')).elim
      exact disjoint_left.1 (hUV γ) h₃ h₃'

end TopologyByExample.GammaNSpace

namespace TopologyByExample.OrdinalCombinatorics

/-- **A uniformising tower gives a separable completely normal compact Hausdorff space which is not
countably tight.** -/
theorem ExistsUniformisingTower.not_separableCompletelyNormalTightness
    (h : ExistsUniformisingTower) : ¬SeparableCompletelyNormalTightness := by
  obtain ⟨A, hA, h⟩ := h
  exact not_separableCompletelyNormalTightness_iff.mpr ⟨A, hA,
    GammaNSpace.completelyNormalSpace_gammaN_of_uniformises hA h⟩

end TopologyByExample.OrdinalCombinatorics
