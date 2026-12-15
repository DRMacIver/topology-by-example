/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# The countable-complement extension of the Cantor set

The space `TopologyByExample.CantorCocountableExtension`.

Refine the Cantor space `ℕ → Bool` by declaring a set open when each of its points has a Cantor
neighbourhood that it contains up to countably many points (the countable-complement extension).
Clopen cylinders stay clopen, so the space is totally separated. For a cover of a subset by open
sets, the corresponding Cantor neighbourhoods have a countable subcover, which covers by the
original sets up to a countable remainder, so the space is hereditarily Lindelöf. Every countable
set is closed, while every Cantor neighbourhood is uncountable; so a point lies in the closure of
its complement but not in the closure of any countable part of it, and tightness is not countable.

This witness differs from the one proposed with the claim (copies of Moore's L-space with an
added point); no regularity is required by the statement.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The Cantor set `ℕ → Bool` with the countable-complement extension of its topology. -/
def CantorCocountableExtension : Type := ℕ → Bool

namespace CantorCocountableExtension

/-- The identification of `CantorCocountableExtension` with the Cantor set. -/
def toCantor : CantorCocountableExtension ≃ (ℕ → Bool) := Equiv.refl _

/-- A set is open when each of its points has a Cantor neighbourhood contained in it up to
countably many points. -/
instance : TopologicalSpace CantorCocountableExtension where
  IsOpen s := ∀ x ∈ s, ∃ U : Set (ℕ → Bool), IsOpen U ∧ toCantor x ∈ U ∧
    (toCantor ⁻¹' U \ s).Countable
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, by simp⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨U, hU, hxU, hUs⟩ := hs x hx.1
    obtain ⟨V, hV, hxV, hVt⟩ := ht x hx.2
    refine ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, (hUs.union hVt).mono ?_⟩
    rintro y ⟨⟨hyU, hyV⟩, hy⟩
    by_cases hys : y ∈ s
    · exact Or.inr ⟨hyV, fun hyt => hy ⟨hys, hyt⟩⟩
    · exact Or.inl ⟨hyU, hys⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 hx
    obtain ⟨U, hU, hxU, hUs⟩ := hS s hsS x hxs
    exact ⟨U, hU, hxU, hUs.mono (sdiff_subset_sdiff_right (subset_sUnion_of_mem hsS))⟩

/-- The open sets of `CantorCocountableExtension`. -/
theorem isOpen_iff (s : Set CantorCocountableExtension) :
    IsOpen s ↔ ∀ x ∈ s, ∃ U : Set (ℕ → Bool), IsOpen U ∧ toCantor x ∈ U ∧
      (toCantor ⁻¹' U \ s).Countable :=
  Iff.rfl

/-- Preimages of open subsets of the Cantor set are open. -/
theorem isOpen_preimage {s : Set (ℕ → Bool)} (hs : IsOpen s) : IsOpen (toCantor ⁻¹' s) :=
  (isOpen_iff _).2 fun x hx => ⟨s, hs, hx, by simp⟩

/-- Countable sets are closed. -/
theorem isClosed_of_countable {C : Set CantorCocountableExtension} (hC : C.Countable) :
    IsClosed C :=
  ⟨(isOpen_iff _).2 fun x _ => ⟨univ, isOpen_univ, mem_univ _, by simpa using hC⟩⟩

/-- The space is totally separated. -/
instance : TotallySeparatedSpace CantorCocountableExtension := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy => ?_
  have hxy' : toCantor x ≠ toCantor y := toCantor.injective.ne hxy
  obtain ⟨n, hn⟩ := Function.ne_iff.1 hxy'
  let K : Set (ℕ → Bool) := {z | z n = toCantor x n}
  have hK : IsClopen K := (isClopen_discrete {toCantor x n}).preimage (continuous_apply n)
  refine ⟨toCantor ⁻¹' K, ⟨⟨?_⟩, isOpen_preimage hK.isOpen⟩, rfl, fun h => hn h.symm⟩
  rw [← preimage_compl]
  exact isOpen_preimage hK.isClosed.isOpen_compl

/-- Every subset is Lindelöf. -/
theorem isLindelof (t : Set CantorCocountableExtension) : IsLindelof t := by
  refine isLindelof_of_countable_subcover fun {ι} U hU htU => ?_
  have h : ∀ x : t, ∃ i, ∃ V : Set (ℕ → Bool), IsOpen V ∧ (x : CantorCocountableExtension) ∈ U i ∧
      toCantor x ∈ V ∧ (toCantor ⁻¹' V \ U i).Countable := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.1 (htU x.property)
    obtain ⟨V, hV, hxV, hVc⟩ := (isOpen_iff _).1 (hU i) x hi
    exact ⟨i, V, hV, hi, hxV, hVc⟩
  choose i V hVo hxU hxV hVc using h
  have hL : IsLindelof (toCantor '' t) := HereditarilyLindelofSpace.isLindelof _
  obtain ⟨r, hrc, hr⟩ := hL.elim_countable_subcover V hVo
    (by rintro _ ⟨x, hx, rfl⟩; exact mem_iUnion.2 ⟨⟨x, hx⟩, hxV _⟩)
  let R : Set t := {y | (y : CantorCocountableExtension) ∉ ⋃ x ∈ r, U (i x)}
  have hRc : R.Countable := by
    refine ((hrc.biUnion fun x _ => hVc x).preimage Subtype.val_injective).mono ?_
    intro y hy
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (hr ⟨y, y.property, rfl⟩)
    exact mem_iUnion₂.2 ⟨x, hx, hyx, fun h => hy (mem_iUnion₂.2 ⟨x, hx, h⟩)⟩
  refine ⟨i '' (r ∪ R), (hrc.union hRc).image i, fun y hy => ?_⟩
  by_cases h : y ∈ ⋃ x ∈ r, U (i x)
  · obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 h
    exact mem_iUnion₂.2 ⟨i x, ⟨x, Or.inl hx, rfl⟩, hyx⟩
  · exact mem_iUnion₂.2 ⟨i ⟨y, hy⟩, ⟨⟨y, hy⟩, Or.inr h, rfl⟩, hxU _⟩

/-- The space is hereditarily Lindelöf. -/
instance : HereditarilyLindelofSpace CantorCocountableExtension := ⟨fun t _ => isLindelof t⟩

/-- Every Cantor neighbourhood of a point is uncountable. -/
theorem not_countable_of_mem_nhds {p : ℕ → Bool} {V : Set (ℕ → Bool)} (hV : V ∈ 𝓝 p) :
    ¬ V.Countable := by
  have h2 : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by simp
  intro hVc
  obtain ⟨t, ⟨x, n, rfl⟩, hpt, htV⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ : ℕ => Bool).mem_nhds_iff.1 hV
  let ψ : (ℕ → Bool) → (ℕ → Bool) := fun w k => if k < n then p k else w (k - n)
  have hψ : Function.Injective ψ := by
    intro w w' h
    funext m
    have := congrFun h (m + n)
    simpa [ψ] using this
  have hψV : range ψ ⊆ V := by
    rintro _ ⟨w, rfl⟩
    refine htV fun i hi => ?_
    simp only [ψ, hi, ite_true]
    exact hpt i hi
  have hcount : Countable (ℕ → Bool) := by
    have := ((hVc.mono hψV).preimage hψ)
    rw [preimage_range] at this
    exact countable_univ_iff.1 this
  exact absurd (h2 ▸ Cardinal.mk_le_aleph0_iff.2 hcount)
    (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The space does not have countable tightness. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace CantorCocountableExtension := by
  intro h
  let p : CantorCocountableExtension := fun _ => false
  have hp : p ∈ closure ({p}ᶜ : Set CantorCocountableExtension) := by
    refine mem_closure_iff.2 fun o ho hpo => ?_
    obtain ⟨V, hV, hpV, hVc⟩ := (isOpen_iff _).1 ho p hpo
    by_contra hne
    refine not_countable_of_mem_nhds (hV.mem_nhds hpV) ?_
    rw [← toCantor.image_preimage V]
    refine Countable.image (((hVc.union (countable_singleton p))).mono ?_) _
    intro y hy
    by_cases hyo : y ∈ o
    · exact Or.inr (by_contra fun hyp => hne ⟨y, hyo, hyp⟩)
    · exact Or.inl ⟨hy, hyo⟩
  obtain ⟨C, hCA, hCc, hpC⟩ := h.out _ p hp
  rw [(isClosed_of_countable hCc).closure_eq] at hpC
  exact hCA hpC rfl

end CantorCocountableExtension

end TopologyByExample
