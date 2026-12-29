/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitList.Schedule
import TopologyByExample.Forcing.OrbitDow.Schedule
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Elements

/-!
# Scheduling the tower after the tree

The tower starts at stage one and includes every nonzero limit, so each
later free stage has a last tower stage before it. Use the product requests
at the successors reserved for them, except at stage one itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel

variable {M : CTM.{u}} {T F U k c : ZFSet.{u}}

local notation "κ" => aleph2In M.carrier

private theorem previous (h₁ : zfNat 1 ∈ T)
    (hs : ∀ δ ∈ κ, δ ∉ T → δ ≠ ∅ → ∃ γ ∈ δ, δ = insert γ γ)
    (δ) (hδ : δ ∈ κ) (ht : δ ∉ T) (hne : δ ≠ ∅) :
    ∃ θ ∈ T, θ ∈ δ ∧ ∀ ζ ∈ T, ζ ∈ δ → ζ ∈ θ ∨ ζ = θ := by
  induction δ using ZFSet.inductionOn with
  | _ δ ih =>
  obtain ⟨γ, hγ, rfl⟩ := hs δ hδ ht hne
  by_cases h : γ ∈ T
  · exact ⟨γ, h, hγ, fun _ _ hx ↦ (ZFSet.mem_insert_iff.mp hx).symm⟩
  have h₀ : γ ≠ ∅ := by
    rintro rfl
    exact ht h₁
  obtain ⟨θ, hθ, hm, he⟩ := ih γ hγ (isOrdinal_aleph2In.isTransitive _ hδ hγ) h h₀
  refine ⟨θ, hθ, ZFSet.mem_insert_of_mem _ hm, fun ζ hζ hζ' ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hζ' with rfl | h'
  exacts [(h hζ).elim, he _ hζ h']

private theorem reserve_one (h : OrbitList.Lists M F U k c) :
    ∃ k', OrbitList.Lists M F U k' c ∧ ∀ δ ∈ κ,
      apply k' δ ∉ zfNat 4 ↔ δ = zfNat 1 ∨ apply k δ ∉ zfNat 4 := by
  have h₁ := zfNat_mem (M := M.carrier) 1
  have h₄ := zfNat_mem (M := M.carrier) 4
  have hk := h.tag_mem
  obtain ⟨k', hk', hf, he⟩ := exists_selector_of_definable
    (aleph2In_mem (M := M.carrier)) (zfNat_mem 5)
    (P := fun d i ↦ (d = zfNat 1 → i = zfNat 4) ∧ (d ≠ zfNat 1 → i = apply k d))
    (by zfdef) fun d hd ↦ by
      by_cases h₁ : d = zfNat 1
      · exact ⟨_, zfNat_mem_iff.mpr (by decide : 4 < 5), fun _ ↦ rfl, fun hn ↦ (hn h₁).elim⟩
      exact ⟨_, apply_mem_codomain h.tag hd, fun h ↦ (h₁ h).elim, fun _ ↦ rfl⟩
  refine ⟨k', ⟨h.mem, h.upper_mem, hk', h.code_mem, h.func, h.upper, hf, h.code, ?_⟩, ?_⟩
  · intro f hF u hu j hj γ hγ
    obtain ⟨δ, hδ, hd, h₁, h₂, h₃⟩ :=
      h.late f hF u hu j hj _ (isLimitOrdinal_aleph2In.2.2 _ hγ)
    have hne : δ ≠ zfNat 1 := by
      rintro rfl
      rcases ZFSet.mem_insert_iff.mp hd with hh | hh
      · change insert γ γ = (∅ : ZFSet) at hh
        exact ZFSet.notMem_empty γ (hh ▸ ZFSet.mem_insert γ γ)
      exact ZFSet.notMem_empty _ hh
    exact ⟨δ, hδ, (isOrdinal_aleph2In.mem hδ).mem_trans (ZFSet.mem_insert _ _) hd,
      h₁, h₂, ((he _ hδ).2 hne).trans h₃⟩
  intro δ hδ
  by_cases h₀ : δ = zfNat 1
  · rw [(he _ hδ).1 h₀]
    exact ⟨fun _ ↦ .inl h₀, fun _ ↦ ZFSet.mem_irrefl _⟩
  rw [(he _ hδ).2 h₀, or_iff_right h₀]

/-- Reserve cofinally many stages for the tower and schedule every pair of
names cofinally often with each of the four product tags. -/
theorem exists_schedule (hg : GCHIn M.carrier) :
    ∃ F U k c T, OrbitList.Lists M F U k c ∧ T ∈ M.carrier ∧ T ⊆ κ ∧ ∅ ∉ T ∧
      (∀ β ∈ κ, ∃ γ ∈ T, β ∈ γ) ∧
      (∀ δ ∈ κ, δ ∉ T → δ ≠ ∅ → ∃ θ ∈ T, θ ∈ δ ∧ ∀ ζ ∈ T, ζ ∈ δ → ζ ∈ θ ∨ ζ = θ) ∧
      ∀ β ∈ κ, β ∈ T ↔ apply k β ∉ zfNat 4 := by
  obtain ⟨m, r, raw, s⟩ := OrbitDow.exists_slots hg
  have hm := s.tag_mem
  have hκ := aleph2In_mem (M := M.carrier)
  have h₀ := omega_subset_alephNatIn (M := M.carrier) 2 ZFSet.omega_zero
  have h₁ := omega_subset_alephNatIn (M := M.carrier) 2 (zfNat_mem_omega 1)
  let A := ZFSet.sep (fun d ↦ (d = ∅ ∨ ∃ γ ∈ d, d = insert γ γ) ∧ apply m d = ∅) κ
  have ha : A ∈ M.carrier := sep_mem_of_definable (by zfdef) hκ
  have hs (d) (hd : d ∈ κ) (hl : ¬ IsLimitOrdinal d) (he : apply m d = ∅) : d ∈ A := by
    refine ZFSet.mem_sep.mpr ⟨hd, ?_, he⟩
    by_contra! hn
    exact hl ⟨isOrdinal_aleph2In.mem hd, hn.1,
      fun γ hγ ↦ by_contra fun h ↦ hn.2 γ hγ (eq_succ_of_notMem
        (isOrdinal_aleph2In.mem hd) hγ h).symm⟩
  obtain ⟨F, U, k, c, h, ht⟩ := s.lists hg ha hs
  obtain ⟨k', h', he⟩ := reserve_one h
  let T := insert (zfNat 1) (κ \ A)
  refine ⟨F, U, k', c, T, h', insert_mem (trans hκ h₁) (sdiff_mem hκ ha),
    fun β hb ↦ ?_, ?_, fun β hβ ↦ ?_, previous (ZFSet.mem_insert _ _) ?_, fun β hb ↦ ?_⟩
  · exact (ZFSet.mem_insert_iff.mp hb).elim (fun h ↦ h ▸ h₁) fun h ↦ (ZFSet.mem_sdiff.mp h).1
  · intro hz
    exact (ZFSet.mem_sdiff.mp ((ZFSet.mem_insert_iff.mp hz).resolve_left
      zfNat_one_ne_empty.symm)).2 (ZFSet.mem_sep.mpr ⟨h₀, .inl rfl, s.zero⟩)
  · obtain ⟨γ, hγ, hβγ, -, -, hg, -⟩ := s.late _ (empty_mem M.carrier)
      (ZFSet.empty_subset _) _ h₀ _ h₁ _ hβ
    exact ⟨γ, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sdiff.mpr ⟨hγ, fun hh ↦
      zfNat_one_ne_empty (hg.symm.trans (ZFSet.mem_sep.mp hh).2.2)⟩), hβγ⟩
  · intro δ hδ hn hne
    have hd : δ ∈ A := by_contra fun h ↦
      hn (ZFSet.mem_insert_of_mem _ (ZFSet.mem_sdiff.mpr ⟨hδ, h⟩))
    exact (ZFSet.mem_sep.mp hd).2.1.resolve_left hne
  · rw [he β hb, ← ht β hb, ZFSet.mem_insert_iff, ZFSet.mem_sdiff, and_iff_right hb]

end TopologyByExample.Forcing.OrbitTower
