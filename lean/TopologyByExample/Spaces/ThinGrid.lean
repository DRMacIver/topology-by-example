/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A `P`-space of cardinality `𝔠` that is not radial

Call a subset of `ω₁ × ω₁` *small* if all but countably many of its rows are countable; small sets
form a σ-ideal containing every set with countable rows and every set lying in countably many
rows. The space consists of the grid `ω₁ × ω₁`, an apex, and continuum many further points. Every
point but the apex is isolated, and the open neighbourhoods of the apex are the sets containing it
whose complement in the grid is small. It is a `P`-space of cardinality `𝔠`, and the apex lies in
the closure of the grid.

No well-ordered set `S` of grid points converges to the apex. For each `ξ < ω₁`, eventually the
rows of the points of `S` exceed `ξ`, say from `s(ξ)` on; the points `s(ξ)` have countable rows (a
point `s(ξ)` in row `α` has `ξ < α`), so eventually `S` avoids them, say from `s₁` on. Comparing
`s₁` with `s(α₁)`, where `α₁` is the row of `s₁`, gives a contradiction either way. Only the
linearity of the order of `S` is used.

The declarations are in the namespace `TopologyByExample.ThinGrid`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.ThinGrid

/-- A subset of `ω₁ × ω₁` is *small* if all but countably many of its rows are countable. -/
def Small (Z : Set (OmegaOne × OmegaOne)) : Prop :=
  {α | ¬ {β | (α, β) ∈ Z}.Countable}.Countable

/-- Subsets of small sets are small. -/
theorem smallMono {Z W : Set (OmegaOne × OmegaOne)} (h : Z ⊆ W) (hW : Small W) : Small Z := by
  refine Set.Countable.mono ?_ hW
  intro α hα hc
  exact hα (Set.Countable.mono (fun β (hβ : (α, β) ∈ Z) => h hβ) hc)

/-- Countable unions of small sets are small. -/
theorem smallIUnion {ι : Type*} [Countable ι] (Z : ι → Set (OmegaOne × OmegaOne))
    (h : ∀ i, Small (Z i)) : Small (⋃ i, Z i) := by
  refine (Set.countable_iUnion h).mono fun α hα => ?_
  by_contra hn
  simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_not] at hn
  exact hα ((countable_iUnion hn).mono fun β hβ => by simpa using hβ)

/-- A set with countable rows is small. -/
theorem smallOfRows {Z : Set (OmegaOne × OmegaOne)} (h : ∀ α, {β | (α, β) ∈ Z}.Countable) :
    Small Z :=
  Set.countable_empty.mono fun α hα => (hα (h α)).elim

/-- The points of `ω₁ × ω₁`, an apex, and continuum many further points. -/
def Space : Type := Option ((OmegaOne × OmegaOne) ⊕ ℝ)

/-- The apex. -/
def apex : Space := none

/-- The grid points. -/
def grid (z : OmegaOne × OmegaOne) : Space := some (Sum.inl z)

/-- The grid embedding is injective. -/
theorem gridInjective : Function.Injective grid := fun _ _ h =>
  Sum.inl_injective (Option.some_injective _ h)

/-- The topology: every point except the apex is isolated, and the neighbourhoods of the apex are
the sets containing it whose complement in the grid is small. -/
instance : TopologicalSpace Space where
  IsOpen U := apex ∈ U → Small {z | grid z ∉ U}
  isOpen_univ _ := smallOfRows fun _ => by simp
  isOpen_inter U V hU hV h := by
    refine smallMono (W := ⋃ b : Bool, if b then {z | grid z ∉ U} else {z | grid z ∉ V}) ?_
      (smallIUnion _ fun b => ?_)
    · intro z hz
      simp only [mem_ofPred_eq, mem_inter_iff, not_and_or] at hz
      rcases hz with hz | hz
      · exact mem_iUnion.2 ⟨true, hz⟩
      · exact mem_iUnion.2 ⟨false, hz⟩
    · cases b
      · exact hV h.2
      · exact hU h.1
  isOpen_sUnion S hS h := by
    obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
    refine smallMono ?_ (hS U hUS hU)
    intro z hz
    exact fun hzU => hz (mem_sUnion_of_mem hzU hUS)

/-- Open sets of the space. -/
theorem isOpenIff {U : Set Space} : IsOpen U ↔ (apex ∈ U → Small {z | grid z ∉ U}) := Iff.rfl

/-- The space is a `P`-space. -/
theorem pSpace : PSpace Space where
  isOpen_of_isGδ s hs := by
    obtain ⟨T, hTo, hTc, rfl⟩ := hs
    intro h
    have := hTc.to_subtype
    refine smallMono ?_ (smallIUnion (fun t : T => {z | grid z ∉ (t : Set Space)})
      fun t => hTo t t.property (h t t.property))
    intro z hz
    simp only [mem_ofPred_eq, mem_sInter, not_forall] at hz
    obtain ⟨t, ht, hzt⟩ := hz
    exact mem_iUnion.2 ⟨⟨t, ht⟩, hzt⟩

/-- There are at most continuum many countable ordinals. -/
theorem omegaOneLe : #OmegaOne ≤ 𝔠 := by
  unfold TopologyByExample.OmegaOne
  rw [Cardinal.mk_toType]
  simpa using aleph0_lt_continuum

/-- The space has the cardinality of the continuum. -/
theorem card : #Space = 𝔠 := by
  apply le_antisymm
  · change #(Option ((OmegaOne × OmegaOne) ⊕ ℝ)) ≤ 𝔠
    simp only [mk_option, mk_sum, mk_prod, lift_id, mk_real]
    have h1 : #OmegaOne * #OmegaOne ≤ 𝔠 := (mul_le_mul' omegaOneLe omegaOneLe).trans (by simp)
    exact add_le_of_le aleph0_le_continuum (add_le_of_le aleph0_le_continuum h1 le_rfl)
      (one_le_aleph0.trans aleph0_le_continuum)
  · rw [← mk_real]
    exact mk_le_of_injective (f := fun r : ℝ => (some (Sum.inr r) : Space))
      fun a b h => Sum.inr_injective (Option.some_injective _ h)

/-- The apex lies in the closure of the grid, which is not small. -/
theorem apexMemClosure : apex ∈ closure (range grid) := by
  refine mem_closure_iff.2 fun o ho hao => ?_
  by_contra hne
  rw [not_nonempty_iff_eq_empty] at hne
  have hall : {z | grid z ∉ o} = (Set.univ : Set (OmegaOne × OmegaOne)) :=
    Set.eq_univ_of_forall fun z hz => (hne.subset ⟨hz, z, rfl⟩ : grid z ∈ (∅ : Set Space)).elim
  have hsmall := ho hao
  rw [hall] at hsmall
  apply not_countable_univ (α := OmegaOne)
  refine Set.Countable.mono ?_ hsmall
  intro α _ hc
  exact not_countable_univ (α := OmegaOne) (by simpa using hc)

/-- The space is not radial: no well-ordered set of grid points converges to the apex. -/
theorem notRadial : ¬ RadialSpace Space := by
  intro hrad
  obtain ⟨S, hne, lo, -, hSA, hlim⟩ := hrad.out (range grid) apex apexMemClosure
  have hpt : ∀ s : S, ∃ z, grid z = s.val := fun s => hSA s.property
  choose pt hpt using hpt
  have avoid : ∀ Z, Small Z → ∃ s0 : S, ∀ s, s0 ≤ s → pt s ∉ Z := by
    intro Z hZ
    have hU : IsOpen (grid '' Z)ᶜ := by
      intro _
      refine smallMono ?_ hZ
      intro z hz
      by_contra hzZ
      apply hz
      rintro ⟨w, hw, hwz⟩
      exact hzZ (gridInjective hwz ▸ hw)
    have hmem : apex ∈ (grid '' Z)ᶜ := by
      rintro ⟨w, -, hw⟩
      exact Option.some_ne_none _ hw
    obtain ⟨s0, hs0⟩ := Filter.eventually_atTop.1 (hlim (hU.mem_nhds hmem))
    exact ⟨s0, fun s hs hsZ => hs0 s hs ⟨pt s, hsZ, hpt s⟩⟩
  have step : ∀ ξ : OmegaOne, ∃ s0 : S, ∀ s, s0 ≤ s → ξ < (pt s).1 := by
    intro ξ
    have hZ : Small {z : OmegaOne × OmegaOne | z.1 ≤ ξ} := by
      refine Set.Countable.mono ?_ (OmegaOne.countable_Iic ξ)
      intro α hα
      by_contra hle
      apply hα
      refine Set.countable_empty.mono ?_
      intro β hβ
      exact hle hβ
    obtain ⟨s0, hs0⟩ := avoid _ hZ
    exact ⟨s0, fun s hs => not_le.1 (hs0 s hs)⟩
  choose s0 hs0 using step
  have hW : Small (range fun ξ => pt (s0 ξ)) := by
    apply smallOfRows
    intro α
    refine ((OmegaOne.countable_Iio α).image fun ξ => (pt (s0 ξ)).2).mono ?_
    rintro β ⟨ξ, hξ⟩
    simp only at hξ
    refine ⟨ξ, ?_, ?_⟩
    · have := hs0 ξ (s0 ξ) le_rfl
      rw [hξ] at this
      exact this
    · simp only [hξ]
  obtain ⟨s1, hs1⟩ := avoid _ hW
  rcases le_total s1 (s0 (pt s1).1) with h | h
  · exact hs1 _ h ⟨_, rfl⟩
  · exact lt_irrefl _ (hs0 _ s1 h)

end TopologyByExample.ThinGrid
