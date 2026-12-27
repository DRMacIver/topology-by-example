/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedInitialSegments

/-!
# Approximating fibres by earlier fibres

For a map with compact fibres on a space with a countable k-network,
all but countably many fibres admit approximation from below in any
given linear order of the image. If proper closed subsets have closed
initial segments and the map is continuous, the earlier values tend
to every point of the target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y α : Type*} [TopologicalSpace Y] [LinearOrder α] {r : X → α} {p : Y → X}

/-- In a space with a countable k-network, all but countably many values
of a map with compact fibres admit a sequence of earlier values whose
entire fibres are eventually inside every open set containing the original fibre. -/
theorem CountableKNetwork.earlier_fibres [CountableKNetwork Y] (hi : Function.Injective r)
    (hk : ∀ x, IsCompact (p ⁻¹' {x})) :
    ∃ S : Set X, S.Countable ∧ ∀ x ∈ range p, x ∉ S → ∃ y : ℕ → X,
      (∀ n, y n ∈ range p ∧ r (y n) < r x) ∧
      ∀ V : Set Y, IsOpen V → p ⁻¹' {x} ⊆ V → ∀ᶠ n in atTop, p ⁻¹' {y n} ⊆ V := by
  obtain ⟨N, hc, hN⟩ := CountableKNetwork.out (X := Y)
  let M := sUnion '' {F | F.Finite ∧ F ⊆ N}
  have hm : M.Countable := (countable_ofPred_finite_subset hc).image _
  let test (F : Set (Set Y)) := {x : X | p ⁻¹' {x} ⊆ ⋂₀ F}
  let T := test '' {F | F.Finite ∧ F ⊆ M}
  have ht : T.Countable := (countable_ofPred_finite_subset hm).image _
  let S := {x ∈ range p | ∃ U ∈ T, x ∈ U ∧ ∀ y ∈ range p, r y < r x → y ∉ U}
  have hs : S.Countable := by
    apply HasClosedInitialSegments.countable_of_separates hi ht
    intro x hx
    obtain ⟨U, hu, hx, hy⟩ := hx.2
    exact ⟨U, hu, hx, fun y h ↦ hy y h.1⟩
  refine ⟨S, hs, fun x hx hn ↦ ?_⟩
  let A := {U ∈ M | p ⁻¹' {x} ⊆ U}
  have basis (V : Set Y) (ho : IsOpen V) (hs : p ⁻¹' {x} ⊆ V) : ∃ U ∈ A, U ⊆ V := by
    obtain ⟨F, hF, hf, hs, hu⟩ := hN _ (hk x) _ ho hs
    exact ⟨⋃₀ F, ⟨⟨F, ⟨hf, hF⟩, rfl⟩, hs⟩, hu⟩
  obtain ⟨U, hu⟩ := (hm.mono (show A ⊆ M from fun _ h ↦ h.1)).exists_surjective
    (by obtain ⟨V, hv, -⟩ := basis Set.univ isOpen_univ (subset_univ _); exact ⟨V, hv⟩)
  let F (n : ℕ) := (fun i ↦ (U i).val) '' Set.Iic n
  have step (n : ℕ) : ∃ y, (y ∈ range p ∧ r y < r x) ∧ y ∈ test (F n) := by
    by_contra he
    apply hn
    refine ⟨hx, test (F n), ⟨F n, ⟨(finite_Iic n).image _, ?_⟩, rfl⟩, ?_, ?_⟩
    · exact image_subset_iff.mpr fun i _ ↦ (U i).property.1
    · apply subset_sInter
      rintro _ ⟨i, -, rfl⟩
      exact (U i).property.2
    · exact fun y hy hlt h ↦ he ⟨y, ⟨hy, hlt⟩, h⟩
  choose y hy hsub using step
  refine ⟨y, hy, fun V ho hV ↦ ?_⟩
  obtain ⟨W, hw, hs⟩ := basis V ho hV
  obtain ⟨i, hi⟩ := hu ⟨W, hw⟩
  filter_upwards [eventually_ge_atTop i] with n hn
  exact (hsub n).trans ((sInter_subset_of_mem
    (show W ∈ F n from ⟨i, hn, congrArg Subtype.val hi⟩)).trans hs)

namespace HasClosedInitialSegments

variable [TopologicalSpace X]

/-- Approximation of a fibre by whole earlier fibres forces the
corresponding values to tend to every point of X. -/
theorem tendsto_of_earlier_fibres (hr : HasClosedInitialSegments r) (hp : Continuous p)
    {x : X} {y : ℕ → X} (hy : ∀ n, y n ∈ range p ∧ r (y n) < r x)
    (hs : ∀ V : Set Y, IsOpen V → p ⁻¹' {x} ⊆ V → ∀ᶠ n in atTop, p ⁻¹' {y n} ⊆ V)
    (z : X) : Tendsto y atTop (𝓝 z) := by
  refine (nhds_basis_opens z).tendsto_right_iff.mpr fun U hU ↦ ?_
  have hc := hr _ hU.2.isClosed_compl (compl_ne_univ.mpr ⟨z, hU.1⟩) (r x)
  have hm : p ⁻¹' {x} ⊆ p ⁻¹' (Uᶜ ∩ r ⁻¹' Iio (r x))ᶜ := by
    intro t ht h
    exact (lt_irrefl (r x)) (by simpa [show p t = x from ht] using
      (show r (p t) < r x from h.2))
  filter_upwards [hs _ (hc.isOpen_compl.preimage hp) hm] with n hn
  obtain ⟨t, ht⟩ := (hy n).1
  have h : y n ∉ Uᶜ ∩ r ⁻¹' Iio (r x) := ht ▸ (show p t ∉ Uᶜ ∩ r ⁻¹' Iio (r x)
    from hn ht)
  exact not_not.mp fun he ↦ h ⟨he, (hy n).2⟩

/-- An uncountable image of a compact space with a countable k-network
contains a sequence tending simultaneously to all points of the target. -/
theorem exists_sequence [T1Space X] [CompactSpace Y] [CountableKNetwork Y]
    (hr : HasClosedInitialSegments r) (hi : Function.Injective r) (hp : Continuous p)
    (hu : ¬(range p).Countable) :
    ∃ y : ℕ → X, (∀ n, y n ∈ range p) ∧ ∀ z, Tendsto y atTop (𝓝 z) := by
  obtain ⟨S, hs, hy⟩ := CountableKNetwork.earlier_fibres hi fun x ↦
    ((isClosed_singleton (X := X) (x := x)).preimage hp).isCompact
  obtain ⟨x, hx, hn⟩ := Set.not_subset.mp (show ¬range p ⊆ S from fun h ↦ hu (hs.mono h))
  obtain ⟨y, hm, ht⟩ := hy x hx hn
  exact ⟨y, fun n ↦ (hm n).1, hr.tendsto_of_earlier_fibres hp hm ht⟩

end HasClosedInitialSegments

end TopologyByExample
