/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Resolved.RemainderStars
import TopologyByExample.OpenProblems.Resolved.OneCoordinate
import TopologyByExample.Theorems.SparseTwin010

/-!
# Maps on the square of `ℕ*`

TBE-OP-2962 and TBE-OP-2556: a continuous map `ℕ* × ℕ* → ℕ*` depends on at most one coordinate on
each product of two members of some finite partition of `ℕ*` into clopen sets, and an
autohomeomorphism of `ℕ* × ℕ*` is there a product of two maps, up to an exchange of the
coordinates. The local statement is due to Farah (*Dimension phenomena associated with
`βℕ`-spaces*, Topology Appl. 125 (2002)); the partition comes from compactness.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RemainderSquare

open Opit1SetTheoretic RemainderStars

private def OneCoord (φ : BetaNatRemainder × BetaNatRemainder → BetaNatRemainder)
    (U V : Set BetaNatRemainder) : Prop :=
  (∀ x ∈ U, ∀ y₁ ∈ V, ∀ y₂ ∈ V, φ (x, y₁) = φ (x, y₂)) ∨
    ∀ x₁ ∈ U, ∀ x₂ ∈ U, ∀ y ∈ V, φ (x₁, y) = φ (x₂, y)

private theorem OneCoord.mono {φ : BetaNatRemainder × BetaNatRemainder → BetaNatRemainder}
    {U V U' V' : Set BetaNatRemainder} (h : OneCoord φ U V) (hU : U' ⊆ U) (hV : V' ⊆ V) :
    OneCoord φ U' V' :=
  h.imp (fun h x hx y₁ h₁ y₂ h₂ => h x (hU hx) y₁ (hV h₁) y₂ (hV h₂))
    fun h x₁ h₁ x₂ h₂ y hy => h x₁ (hU h₁) x₂ (hU h₂) y (hV hy)

private theorem local_one {φ : BetaNatRemainder × BetaNatRemainder → BetaNatRemainder}
    (hφ : Continuous φ) (x y : BetaNatRemainder) : ∃ U ∈ 𝓝 x, ∃ V ∈ 𝓝 y, OneCoord φ U V :=
  OneCoordinate.exists_nhds (fun _ _ => disjoint_closure)
    (fun _ _ hG hz => exists_isClopen_subset hG hz) hφ x y

private theorem exists_partition {φ ψ : BetaNatRemainder × BetaNatRemainder → BetaNatRemainder}
    (hφ : Continuous φ) (hψ : Continuous ψ) :
    ∃ 𝒰 : Set (Set BetaNatRemainder),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ ⋃₀ 𝒰 = univ ∧
      ∀ U ∈ 𝒰, ∀ V ∈ 𝒰, OneCoord φ U V ∧ OneCoord ψ U V := by
  classical
  have hloc (q : BetaNatRemainder × BetaNatRemainder) : ∃ U V : Set BetaNatRemainder,
      IsClopen U ∧ IsClopen V ∧ q.1 ∈ U ∧ q.2 ∈ V ∧ OneCoord φ U V ∧ OneCoord ψ U V := by
    obtain ⟨U₁, hU₁, V₁, hV₁, h₁⟩ := local_one hφ q.1 q.2
    obtain ⟨U₂, hU₂, V₂, hV₂, h₂⟩ := local_one hψ q.1 q.2
    obtain ⟨U, hU, hqU, hUs⟩ := exists_isClopen_subset isOpen_interior
      (mem_interior_iff_mem_nhds.mpr (inter_mem hU₁ hU₂))
    obtain ⟨V, hV, hqV, hVs⟩ := exists_isClopen_subset isOpen_interior
      (mem_interior_iff_mem_nhds.mpr (inter_mem hV₁ hV₂))
    have hUs := hUs.trans interior_subset
    have hVs := hVs.trans interior_subset
    exact ⟨U, V, hU, hV, hqU, hqV,
      h₁.mono (hUs.trans inter_subset_left) (hVs.trans inter_subset_left),
      h₂.mono (hUs.trans inter_subset_right) (hVs.trans inter_subset_right)⟩
  choose U V hU hV hqU hqV h₁ h₂ using hloc
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun q => U q ×ˢ V q)
    (fun q => (hU q).isOpen.prod (hV q).isOpen)
    fun q _ => mem_iUnion.mpr ⟨q, hqU q, hqV q⟩
  let g (x : BetaNatRemainder) : t → Prop × Prop := fun q => (x ∈ U q, x ∈ V q)
  have hg (x : BetaNatRemainder) : IsOpen (g ⁻¹' {g x}) := by
    have : g ⁻¹' {g x} = ⋂ q : t, {y | (y ∈ U q ↔ x ∈ U q) ∧ (y ∈ V q ↔ x ∈ V q)} := by
      ext y
      simp only [mem_preimage, mem_singleton_iff, funext_iff, Prod.ext_iff, eq_iff_iff, mem_iInter,
        mem_ofPred_eq, g]
    rw [this]
    refine isOpen_iInter_of_finite fun q => ?_
    have key {S : Set BetaNatRemainder} (hS : IsClopen S) : IsOpen {y | y ∈ S ↔ x ∈ S} := by
      by_cases hx : x ∈ S
      · simpa [hx] using hS.isOpen
      · have h : {y | y ∈ S ↔ x ∈ S} = Sᶜ := by
          ext y
          simp [hx]
        rw [h]
        exact hS.compl.isOpen
    exact (key (hU q)).inter (key (hV q))
  refine ⟨range fun x => g ⁻¹' {g x}, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨hg x, x, rfl⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    refine disjoint_left.mpr fun z hz hz' => hne ?_
    have hz : g z = g x := hz
    have hz' : g z = g y := hz'
    simp only [← hz, ← hz']
  · exact eq_univ_of_forall fun x => ⟨_, ⟨x, rfl⟩, rfl⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
    obtain ⟨q, hq, hx, hy⟩ := mem_iUnion₂.mp (ht (mem_univ (x, y)))
    have hUs : g ⁻¹' {g x} ⊆ U q := fun z hz => by
      have := congrArg Prod.fst (congrFun (show g z = g x from hz) ⟨q, hq⟩)
      exact (iff_of_eq this).mpr hx
    have hVs : g ⁻¹' {g y} ⊆ V q := fun z hz => by
      have := congrArg Prod.snd (congrFun (show g z = g y from hz) ⟨q, hq⟩)
      exact (iff_of_eq this).mpr hy
    exact ⟨(h₁ q).mono hUs hVs, (h₂ q).mono hUs hVs⟩

/-- TBE-OP-2962: a continuous map `ℕ* × ℕ* → ℕ*` depends on at most one coordinate on the products
of members of an open partition. -/
theorem op2962 : HartVanMillBetaNatRemainderSquareMapOneCoord := by
  intro φ hφ
  obtain ⟨𝒰, h₁, h₂, h₃, h₄⟩ := exists_partition hφ hφ
  exact ⟨𝒰, fun U hU => (h₁ U hU).1, h₂, h₃, fun U hU V hV => (h₄ U hU V hV).1⟩

private theorem exists_pair {U : Set BetaNatRemainder} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ x ∈ U, ∃ y ∈ U, x ≠ y := by
  obtain ⟨u, hu⟩ := hne
  obtain ⟨A, hA, hAU⟩ := exists_star_subset hU hu
  obtain ⟨B, hB, hBi, hBd⟩ := exists_infinite_subset_infinite_sdiff (infinite_of_mem hA)
  obtain ⟨x, hx⟩ := star_nonempty hBi
  obtain ⟨y, hy⟩ := star_nonempty hBd
  refine ⟨x, hAU (mem_of_superset hx hB), y, hAU (mem_of_superset hy sdiff_subset), ?_⟩
  rintro rfl
  obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem hx hy)
  exact hn'.2 hn

/-- TBE-OP-2556: an autohomeomorphism of `ℕ* × ℕ*` is locally a product of two maps, up to an
exchange of the coordinates. -/
theorem op2556 : HartVanMillBetaNatRemainderSquareHomeoElementary := by
  intro h
  obtain ⟨𝒰, h₁, h₂, h₃, h₄⟩ := exists_partition (continuous_fst.comp h.continuous)
    (continuous_snd.comp h.continuous)
  refine ⟨𝒰, fun U hU => (h₁ U hU).1, h₂, h₃, fun U hU V hV => ?_⟩
  obtain ⟨x, hx, x', hx', hxx⟩ := exists_pair (h₁ U hU).1 (h₁ U hU).2
  obtain ⟨y, hy, y', hy', hyy⟩ := exists_pair (h₁ V hV).1 (h₁ V hV).2
  obtain ⟨hf, hg⟩ := h₄ U hU V hV
  rcases hf with hf | hf <;> rcases hg with hg | hg
  · refine (hyy ?_).elim
    exact congrArg Prod.snd (h.injective (Prod.ext (hf x hx y hy y' hy') (hg x hx y hy y' hy')))
  · exact Or.inl ⟨fun a => (h (a, y)).1, fun b => (h (x, b)).2, fun a ha b hb =>
      Prod.ext (hf a ha b hb y hy) (hg a ha x hx b hb)⟩
  · exact Or.inr ⟨fun b => (h (x, b)).1, fun a => (h (a, y)).2, fun a ha b hb =>
      Prod.ext (hf a ha x hx b hb) (hg a ha b hb y hy)⟩
  · refine (hxx ?_).elim
    exact congrArg Prod.fst (h.injective (Prod.ext (hf x hx x' hx' y hy) (hg x hx x' hx' y hy)))

end TopologyByExample.OpenProblems.Resolved.RemainderSquare
