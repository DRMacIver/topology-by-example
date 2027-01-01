/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.TraceForest.NoTree
import TopologyByExample.Forcing.Sorted.Countable
public import TopologyByExample.Forcing.EfimovSpace.PairedBook
public import TopologyByExample.Forcing.IndependentSplitting.Rows
import TopologyByExample.Forcing.ProperModels.Offsets
import TopologyByExample.Forcing.EfimovSpace.Cohen
import TopologyByExample.Forcing.IndependentSplitting.GenericBook

/-!
# Interleaving the common forests with splitting stages

Use the second successor of each limit for the sorted colouring of the common
forest. The limit is reserved for a Cohen block. The other stages either add
ordinary Cohen reals, or use Laver–Prikry forcing at the first successor and
avoiding forcing for the empty relation at the remaining successors.
No enumeration of all names for orders on the first uncountable ordinal is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel IndependentSplitting EfimovSpace Sorted ProperIteration

section Strings

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R π : ZFSet.{u}}

local notation "W" => aleph1In V

/-- The finite strings, viewed as an order on the countable ordinals, admit a sorting. -/
theorem Strings.sorted (h : Strings W R π) (hπ : π ∈ V) :
    SomeSet WithSort V (FSBook.env R W ZFSet.omega) := by
  let Q := cohenOnePoset V
  have hc : IsCountableIn V Q.P := isCountableIn_rndBinSeqs
  have hcc : HasCCC V Q := fun _ ha h ↦ isCountableIn_of_subset ha Q.P_mem h.1 hc
  have ht : HasCountableTraces V Q := fun _ _ _ _ ↦
    ⟨Q.P, Q.P_mem, subset_rfl, hc, fun p hp ↦ ⟨p, hp, fun _ _ ↦ Iff.rfl⟩⟩
  obtain ⟨Y, hY, -, hs⟩ := withSort_of_poset hcc ht (exists_isSorted_of_countable Q hc)
    hπ h.func h.zero h.onto (l := R) fun a ha b hb ↦ (h.le a ha b hb).trans <| by
      rw [cohenOnePoset_le_iff]
      exact ⟨fun hs ↦ ⟨apply_mem_codomain h.func ha, apply_mem_codomain h.func hb, hs⟩,
        fun hs ↦ hs.2.2⟩
  exact ⟨Y, hY, hs⟩

end Strings

variable {M : CTM.{u}} {A α : ZFSet.{u}}

local notation "κ" => aleph2In M.carrier
local notation "W" => aleph1In M.carrier

private theorem reserve (h : Ground M A) {L : Book.Rule M} (hl : L.Followable) :
    ∃ B : Book M, CofinalSpecial B A ∧
      (∀ α, ∀ hα : α ∈ κ, α ∈ offsets M 2 → Sorts B hα) ∧
      ∀ α, ∀ hα : α ∈ κ, α ∉ offsets M 2 →
        ∃ F ∈ fsNicePreorders M.carrier, L B F (apply B.f α) α hα := by
  obtain ⟨B, hb⟩ := (h.followable_sorted.on_stages hl (offsets_mem M 2)).exists_book
  refine ⟨B, fun α hα ↦ ?_, fun α hα ha K hk ↦ ?_, fun α hα ha ↦ ?_⟩
  · obtain ⟨β, hβ, hs, ho, -⟩ := exists_offset (succ_mem_aleph2In hα) 2
    exact ⟨β, hβ, hs (ZFSet.mem_insert _ _), fun K hk ↦
      ((hb β hβ).choose_spec.2.1 ((ho 2).mpr rfl) K hk).1⟩
  · have hs := ((hb α hα).choose_spec.2.1 ha K hk).2
    rw [B.aleph1_stage (B.index_lt hα) hk] at hs
    exact hs
  obtain ⟨F, hf, -, hr⟩ := hb α hα
  exact ⟨F, hf, hr ha⟩

private theorem limit_slot (hα : α ∈ κ) (hl : IsLim α) :
    α ∈ offsets M 0 ∧ ∀ n, α ∉ offsets M (n + 1) := by
  constructor
  · rw [offsets]
    exact ZFSet.mem_sep.mpr ⟨hα, fun x hx ↦ ⟨_, hl x hx, ZFSet.mem_insert _ _⟩⟩
  intro n
  rw [offsets]
  intro h
  obtain ⟨y, -, hy, hm⟩ := (ZFSet.mem_sep.mp h).2
  rcases hm _ (hl _ hy) with he | he
  · exact ZFSet.mem_irrefl _ (he.subset (ZFSet.mem_insert y y))
  exact ZFSet.mem_asymm he (ZFSet.mem_insert _ _)

/-- The only relation needed for the avoiding steps is the empty relation. -/
theorem exists_setup_empty (M : CTM.{u}) :
    ∃ S : Setup M, ∀ a ∈ aleph2In M.carrier, ZFSet.pair a (bad M) ∈ S.raw := by
  have hm : bad M ∈ M.carrier := trans fsNicePreorders_mem bad_mem
  obtain ⟨raw, hr, hf, he⟩ := exists_selector_of_definable (M := M.carrier) aleph2In_mem
    fsNicePreorders_mem (P := fun _ F ↦ F = bad M) (by zfdef)
    (fun _ _ ↦ ⟨_, bad_mem, rfl⟩)
  obtain ⟨S, hs⟩ := exists_setup M hr hf
  refine ⟨S, fun a ha ↦ ?_⟩
  rw [hs, ← he a ha]
  exact pair_apply_mem_of_isFunc hf ha

/-- All factors have countable traces. At successor stages every factor admits a sorting. -/
theorem Ground.exists_strings_steps (h : Ground M A) (S : Setup M) :
    ∃ B : Book M, CofinalSpecial B A ∧ CofinalStrings B ∧
      SortedSteps S true B (avoiding S) (SomeSet WithSort) ZFSet.omega ∧
      ∀ β, ∀ hβ : β ∈ κ, ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K →
        CountableTraces W (B.rel hβ K) := by
  obtain ⟨R, hr, hR, hC⟩ := exists_cohenOrder S.code.mem
  obtain ⟨T, ht, π, hπ, hT, -⟩ := exists_strings M.carrier
  obtain ⟨B, hb, hs, hu⟩ := reserve h ((Book.followable_constant hr hR).on_stages
    (Book.followable_constant ht hT.sub) (offsets_mem M 0))
  have lim (β) (hβ : β ∈ κ) (hl : IsLim β) (K) (hk : IsGeneric (B.poset (B.index_lt hβ)) K) :
      IsCohenOrder M S.c (B.rel hβ K) := by
    obtain ⟨h₀, hn⟩ := limit_slot hβ hl
    have he : B.rel hβ K = R := (hu β hβ (hn 1)).choose_spec.2.1 h₀ K hk
    rwa [he]
  have sort (β) (hβ : β ∈ κ) (hl : ¬ IsLim β) : Sorts B hβ := by
    by_cases h₂ : β ∈ offsets M 2
    · exact hs β hβ h₂
    obtain ⟨a, -, rfl⟩ := (isLim_or_succ (isOrdinal_aleph2In.mem hβ)).resolve_left hl
    intro K hk
    have he : B.rel hβ K = T :=
      (hu _ hβ h₂).choose_spec.2.2 succ_notMem_offsets_zero K hk
    have hw := B.aleph1_stage (B.index_lt hβ) hk
    have hT' := hT
    rw [← hw] at hT'
    have hsort := hT'.sorted (subset_genericExtension _ hk.one_mem hπ)
    rw [hw, ← he] at hsort
    exact hsort
  refine ⟨B, hb, fun α hα ↦ ?_, ⟨lim, fun β hβ hl ↦ .inl ⟨rfl, sort β hβ hl⟩⟩,
    fun β hβ K hk ↦ ?_⟩
  · obtain ⟨β, hβ, hsβ, ho, -⟩ := exists_offset (succ_mem_aleph2In hα) 1
    have hn (n) (hn : 1 ≠ n) : β ∉ offsets M n := fun h ↦ hn ((ho n).mp h)
    refine ⟨β, hβ, hsβ (ZFSet.mem_insert _ _), fun K hk ↦ ?_⟩
    have he : B.rel hβ K = T :=
      (hu β hβ (hn 2 (by decide))).choose_spec.2.2 (hn 0 (by decide)) K hk
    exact ⟨π, hπ, he.symm ▸ hT⟩
  by_cases hl : IsLim β
  · exact countableTraces_cohen (lim β hβ hl K hk)
  obtain ⟨_, _, h⟩ := sort β hβ hl K hk
  exact h.1.traces

/-- The immediate successor of each limit now uses the Laver–Prikry order for
the preceding Cohen block. The third successor adds a dominating real. -/
theorem Ground.exists_paired_steps (h : Ground M A) (S : Setup M)
    (he : ∀ a ∈ κ, ZFSet.pair a (bad M) ∈ S.raw) :
    ∃ B : Book M, CofinalSpecial B A ∧
      PairedSteps S true B (SomeSet WithSort) ZFSet.omega ∧
      ∀ α ∈ κ, ∃ β, ∃ hβ : β ∈ κ, α ∈ β ∧
        Avoid.AlwaysCopy M B.mem B.func S.fam (bad M) (apply B.f β) hβ := by
  obtain ⟨B, hb, hs, hu⟩ := reserve h (followable_stageRule h.ch S)
  have st (β) (hβ : β ∈ κ) (hn : β ∉ offsets M 2) :
      stageRule S B ∅ (apply B.f β) β hβ :=
    (hu β hβ hn).choose_spec.2
  refine ⟨B, hb, ⟨⟨fun β hβ hl K hk ↦ ?_, fun β hβ _ ↦ ?_⟩, fun β hβ hl ↦ ?_⟩,
    fun α hα ↦ ?_⟩
  · exact (st β hβ ((limit_slot hβ hl).2 1) K hk).of_lim hl
  · by_cases h₂ : β ∈ offsets M 2
    · exact .inl ⟨rfl, hs β hβ h₂⟩
    exact .inr ⟨_, bad_mem, .inl (st β hβ h₂)⟩
  · exact st _ (succ_mem_aleph2In hβ) fun h₂ ↦
      (limit_slot hβ hl).2 0 ((succ_mem_offsets (succ_mem_aleph2In hβ) 1).mp h₂)
  let a := insert α α
  have ha := succ_mem_aleph2In hα
  have h₁ := succ_mem_aleph2In ha
  have h₂ := succ_mem_aleph2In h₁
  refine ⟨_, h₂, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)),
    fun K hk ↦ ?_⟩
  obtain ⟨F, -, hF, hf⟩ := (st _ h₂ (fun hx ↦ succ_notMem_offsets_zero
    ((succ_mem_offsets h₁ 0).mp ((succ_mem_offsets h₂ 1).mp hx))) K hk).of_succ_succ
  obtain rfl := (isFunction_of_isFunc S.raw_func).2 _ _ _ hF (he a ha)
  exact hf

end TopologyByExample.Forcing.TraceForest
