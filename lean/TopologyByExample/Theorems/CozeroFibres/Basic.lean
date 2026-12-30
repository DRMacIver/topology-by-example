/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Zero sets under quotients with strongly connected fibres

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CozeroFibres

open ZeroSets

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {q : X → Y}

/-- The real functions on the source are constant on the fibres of this
quotient map. -/
structure RealQuotient (q : X → Y) : Prop extends IsQuotientMap q where
  /-- Equal labels imply equality under continuous real functions. -/
  eq : ∀ f : C(X, ℝ), ∀ x z, q x = q z → f x = f z

/-- Strong connectedness of every fibre suffices. -/
theorem of_stronglyConnected (hq : IsQuotientMap q)
    (h : ∀ y, StronglyConnectedSpace (q ⁻¹' {y})) : RealQuotient q := by
  refine ⟨hq, fun f x z he ↦ ?_⟩
  have := h (q z)
  let g : C((q ⁻¹' {q z} : Set X), ℝ) := ⟨_, f.continuous.comp continuous_subtypeVal⟩
  exact StronglyConnectedSpace.apply_eq_apply g ⟨x, he⟩ ⟨z, rfl⟩

namespace RealQuotient

/-- Every real function descends. -/
theorem factor (h : RealQuotient q) (f : C(X, ℝ)) :
    ∃ g : C(Y, ℝ), ∀ x, g (q x) = f x := by
  obtain ⟨s, hs⟩ := h.surjective.hasRightInverse
  have he : (f ∘ s) ∘ q = f := funext fun x ↦ h.eq f _ x (hs (q x))
  have hc : Continuous (f ∘ s) := h.toIsQuotientMap.continuous_iff.mpr (he.symm ▸ f.continuous)
  exact ⟨⟨_, hc⟩, fun x ↦ congrFun he x⟩

/-- Every zero set is the preimage of a zero set. -/
theorem zero (h : RealQuotient q) {A : Set X} (ha : IsZeroSet A) :
    ∃ B : Set Y, IsZeroSet B ∧ q ⁻¹' B = A := by
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg⟩ := h.factor ⟨f, hf⟩
  refine ⟨g ⁻¹' {0}, ⟨_, g.continuous, rfl⟩, ?_⟩
  ext x
  simp only [mem_preimage, hg]
  rfl

/-- Every cozero set is the preimage of a cozero set. -/
theorem cozero (h : RealQuotient q) {A : Set X} (ha : IsCozero A) :
    ∃ B : Set Y, IsCozero B ∧ q ⁻¹' B = A := by
  obtain ⟨B, hb, he⟩ := h.zero ha
  exact ⟨Bᶜ, by simpa only [IsCozero, compl_compl] using hb,
    by rw [preimage_compl, he, compl_compl]⟩

/-- Every clopen set descends to a clopen set. -/
theorem clopen (h : RealQuotient q) {A : Set X} (ha : IsClopen A) :
    ∃ B : Set Y, IsClopen B ∧ q ⁻¹' B = A := by
  have hz : IsZeroSet A := by
    classical
    refine ⟨Aᶜ.indicator (fun _ ↦ 1), ha.compl.continuous_indicator continuous_const, ?_⟩
    ext x
    by_cases hx : x ∈ A <;> simp [hx]
  obtain ⟨B, hb, he⟩ := h.zero hz
  refine ⟨B, ⟨hb.isClosed, h.toIsQuotientMap.isOpen_preimage.mp ?_⟩, he⟩
  rw [he]
  exact ha.isOpen

/-- Zero-set separation of cozero sets is unchanged by the quotient. -/
theorem zeroSetF_iff (h : RealQuotient q) : ZeroSetFSpace X ↔ ZeroSetFSpace Y := by
  constructor
  · intro hx
    constructor
    intro U V hu hv hd
    obtain ⟨A, B, ha, hb, hu', hv', hd'⟩ :=
      hx.out _ _ (hu.preimage h.continuous) (hv.preimage h.continuous) (hd.preimage q)
    obtain ⟨M, hm, rfl⟩ := h.zero ha
    obtain ⟨N, hn, rfl⟩ := h.zero hb
    exact ⟨M, N, hm, hn, h.surjective.preimage_subset_preimage_iff.mp hu',
      h.surjective.preimage_subset_preimage_iff.mp hv', Disjoint.of_preimage h.surjective hd'⟩
  · intro hy
    constructor
    intro U V hu hv hd
    obtain ⟨M, hm, rfl⟩ := h.cozero hu
    obtain ⟨N, hn, rfl⟩ := h.cozero hv
    obtain ⟨A, B, ha, hb, hm', hn', hd'⟩ :=
      hy.out M N hm hn (Disjoint.of_preimage h.surjective hd)
    exact ⟨_, _, ha.preimage h.continuous, hb.preimage h.continuous, preimage_mono hm',
      preimage_mono hn', hd'.preimage q⟩

/-- Separation of disjoint zero sets by clopen sets is unchanged as well. -/
theorem stronglyZero_iff (h : RealQuotient q) :
    StronglyZeroDimensionalSpace X ↔ StronglyZeroDimensionalSpace Y := by
  constructor
  · intro hx
    constructor
    intro A B ha hb hd
    obtain ⟨U, hu, ha', hb'⟩ :=
      hx.out _ _ (ha.preimage h.continuous) (hb.preimage h.continuous) (hd.preimage q)
    obtain ⟨V, hv, rfl⟩ := h.clopen hu
    exact ⟨V, hv, h.surjective.preimage_subset_preimage_iff.mp ha',
      h.surjective.preimage_subset_preimage_iff.mp hb'⟩
  · intro hy
    constructor
    intro A B ha hb hd
    obtain ⟨M, hm, rfl⟩ := h.zero ha
    obtain ⟨N, hn, rfl⟩ := h.zero hb
    obtain ⟨U, hu, hm', hn'⟩ := hy.out M N hm hn (Disjoint.of_preimage h.surjective hd)
    exact ⟨_, hu.preimage h.continuous, preimage_mono hm', preimage_mono hn'⟩

end RealQuotient

/-- A quotient map on whose fibres all continuous real functions are constant
preserves and reflects both zero-set separation properties. Strongly connected
fibres satisfy the condition. -/
theorem zero_separation (hq : IsQuotientMap q) :
    ((∀ f : C(X, ℝ), ∀ x z, q x = q z → f x = f z) →
      (ZeroSetFSpace X ↔ ZeroSetFSpace Y) ∧
      (StronglyZeroDimensionalSpace X ↔ StronglyZeroDimensionalSpace Y)) ∧
    ((∀ y, StronglyConnectedSpace (q ⁻¹' {y})) →
      ∀ f : C(X, ℝ), ∀ x z, q x = q z → f x = f z) := by
  refine ⟨fun h ↦ ?_, fun h ↦ (of_stronglyConnected hq h).eq⟩
  have hr : RealQuotient q := ⟨hq, h⟩
  exact ⟨hr.zeroSetF_iff, hr.stronglyZero_iff⟩

end TopologyByExample.CozeroFibres
