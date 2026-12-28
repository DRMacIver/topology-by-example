/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.Poset.Inclusion
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# The poset of a Souslin tree

A normal binary Souslin tree, ordered by reverse inclusion, is a forcing poset with the countable
chain condition (`souslinTreePoset`, `souslinTreePoset_hasCCC`). Its top element is the empty
function, and two nodes are compatible only if one of them extends the other
(`souslin_compat_comparable`).

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A normal binary Souslin tree contains the empty function. -/
theorem empty_mem_souslinTree {T : ZFSet.{u}} (hT : IsBinarySouslinTreeIn M T) :
    (∅ : ZFSet.{u}) ∈ T := by
  have hex : ∃ t, t ∈ T := by
    by_contra hno; push Not at hno
    apply hT.2.1; ext z; simp only [hno z, ZFSet.notMem_empty]
  obtain ⟨t, htT⟩ := hex
  obtain ⟨α, hα1, htF⟩ := hT.1 t htT
  by_cases hα0 : α = ∅
  · subst hα0
    have ht0 : t = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hz
      obtain ⟨γ, hγ, _, _, _⟩ := ZFSet.mem_prod.mp (htF.1 hz)
      exact ZFSet.notMem_empty γ hγ
    exact ht0 ▸ htT
  · have h0α : (∅ : ZFSet.{u}) ∈ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
        (isOrdinal_aleph1In.mem hα1) with h | h | h
      · exact h
      · exact (hα0 h.symm).elim
      · exact (ZFSet.notMem_empty _ h).elim
    have h0Dom : (∅ : ZFSet.{u}) ∈ dom t := by rw [dom_eq_of_isFunc htF]; exact h0α
    have hInit := hT.2.2.1 t htT ∅ h0Dom
    have hEq0 : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
        p = ZFSet.pair γ b) t = ∅ := by
      ext z; simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
      rintro ⟨_, _, hγ, _⟩; exact hγ
    exact hEq0 ▸ hInit

/-- The poset of a normal binary Souslin tree `T`: its nodes, where `s ≤ t` if `s` extends `t`. -/
def souslinTreePoset (T : ZFSet.{u}) (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) :
    ForcingPoset M :=
  .ofExtension hTM (empty_mem_souslinTree hST)

/-- The order of the poset of a tree is reverse inclusion. -/
theorem souslinTreePoset_le_iff {T : ZFSet.{u}} (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T)
    {s t : ZFSet.{u}} : (souslinTreePoset T hTM hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s :=
  ForcingPoset.ofExtension_le

/-- Two nodes of a binary tree `T` that have a common extension in `T` are comparable. -/
theorem souslin_compat_comparable {T : ZFSet.{u}} (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T)
    {s t : ZFSet.{u}} (hComp : (souslinTreePoset T hTM hST).Compat s t) : s ⊆ t ∨ t ⊆ s := by
  obtain ⟨u, huT, hus, hut⟩ := hComp
  obtain ⟨-, hsT, hsu⟩ := (souslinTreePoset_le_iff hTM hST).mp hus
  obtain ⟨-, htT, htu⟩ := (souslinTreePoset_le_iff hTM hST).mp hut
  obtain ⟨α, hα, hs⟩ := hST.1 s hsT
  obtain ⟨β, hβ, ht⟩ := hST.1 t htT
  obtain ⟨γ, -, hu⟩ := hST.1 u huT
  have key {s t α β : ZFSet.{u}} (hs : ZFSet.IsFunc α (zfNat 2) s)
      (ht : ZFSet.IsFunc β (zfNat 2) t) (h : α ⊆ β) (hsu : s ⊆ u) (htu : t ⊆ u) : s ⊆ t := by
    intro z hz
    obtain ⟨ξ, hξ, b, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
    obtain ⟨b', hb', -⟩ := ht.2 ξ (h hξ)
    exact (isFunction_of_isFunc hu).2 ξ b b' (hsu hz) (htu hb') ▸ hb'
  have hβo := isOrdinal_aleph1In.mem hβ
  have hαo := isOrdinal_aleph1In.mem hα
  rcases ZFSet.IsOrdinal.mem_trichotomous hαo hβo with h | h | h
  · exact .inl (key hs ht (hβo.isTransitive _ h) hsu htu)
  · exact .inl (key hs ht (h ▸ fun _ h ↦ h) hsu htu)
  · exact .inr (key ht hs (hαo.isTransitive _ h) htu hsu)

/-- Two nodes are compatible if and only if one of them extends the other. -/
theorem souslinTreePoset_compat_iff {T : ZFSet.{u}} (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T)
    {s t : ZFSet.{u}} (hs : s ∈ T) (ht : t ∈ T) :
    (souslinTreePoset T hTM hT).Compat s t ↔ s ⊆ t ∨ t ⊆ s := by
  refine ⟨souslin_compat_comparable hTM hT, ?_⟩
  rintro (h | h)
  · exact ⟨t, ht, (souslinTreePoset_le_iff hTM hT).mpr ⟨ht, hs, h⟩, ForcingPoset.le_refl _ t ht⟩
  · exact ⟨s, hs, ForcingPoset.le_refl _ s hs, (souslinTreePoset_le_iff hTM hT).mpr ⟨hs, ht, h⟩⟩

/-- Every normal binary Souslin tree `T` is a ccc forcing poset in `M`. -/
theorem souslinTreePoset_hasCCC (T : ZFSet.{u}) (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) :
    HasCCC M (souslinTreePoset T hTM hST) := by
  intro A hAM hAnti
  refine hST.2.2.2.2.2 A hAM hAnti.1 fun s hs t ht hne hst => ?_
  exact hAnti.2 s hs t ht hne ⟨t, hAnti.1 ht,
    (souslinTreePoset_le_iff hTM hST).mpr ⟨hAnti.1 ht, hAnti.1 hs, hst⟩,
    (souslinTreePoset_le_iff hTM hST).mpr ⟨hAnti.1 ht, hAnti.1 ht, fun _ h => h⟩⟩

/-- A Souslin tree of `M` whose poset is ccc in a larger model with the same `ω₁` is a Souslin tree
of the larger model. -/
theorem isBinarySouslinTreeIn_of_hasCCC {N : Set ZFSet.{u}} [TransitiveModel N] (hMN : M ⊆ N)
    (h1 : aleph1In N = aleph1In M) {T : ZFSet.{u}} (hT : T ∈ M) (hST : IsBinarySouslinTreeIn M T)
    (hc : HasCCC N ((souslinTreePoset T hT hST).lift hMN)) : IsBinarySouslinTreeIn N T := by
  have ⟨hl, h0, hi, hs, hn, _⟩ := hST
  refine ⟨h1 ▸ hl, h0, hi, hs, h1 ▸ hn, fun A hA hAT h ↦ hc A hA ⟨hAT, fun s hs t ht hne hst ↦ ?_⟩⟩
  exact (souslin_compat_comparable hT hST hst).elim (h s hs t ht hne) (h t ht s hs hne.symm)

end TopologyByExample.Forcing
