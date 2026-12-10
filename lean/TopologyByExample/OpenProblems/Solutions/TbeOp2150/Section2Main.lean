/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Section2P1
public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Section2P2

/-!
# A separable closed subspace of `ω*` that is not a retract of `βℕ`

Given a Simon system, the closure of its countable set of points is a nonempty, closed,
separable subspace of `βℕ \ ℕ` that is not a retract of `βℕ` (P. Simon, Trans. AMS 299 (1987),
§2). A retraction would give a map `n ↦ r n` from `ℕ` into this closure; the countably many
values that are not points form a nowhere dense family, and so do the values that are points by
property `kill5`, which contradicts continuity of the retraction (an argument of Szymański).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- Closure in the space of ultrafilters: every set of the point lies in a member. -/
theorem mem_closure_iff_ultrafilter {s : Set (Ultrafilter ℕ)} {u : Ultrafilter ℕ} :
    u ∈ closure s ↔ ∀ Q ∈ u, ∃ v ∈ s, Q ∈ v := by
  rw [ultrafilterBasis_is_basis.mem_closure_iff]
  constructor
  · intro h Q hQ
    obtain ⟨v, hv1, hv2⟩ := h _ ⟨Q, rfl⟩ hQ
    exact ⟨v, hv2, hv1⟩
  · rintro h _ ⟨Q, rfl⟩ hQ
    obtain ⟨v, hv1, hv2⟩ := h Q hQ
    exact ⟨v, hv2, hv1⟩

namespace SimonSystem

variable (S : SimonSystem)

/-- The set `Y` is the closure of the points. -/
theorem Y_eq : S.Y = closure (range S.x) := by
  ext u
  rw [mem_closure_iff_ultrafilter]
  simp only [Y, mem_ofPred_eq, exists_range_iff]

/-- The set `Y` is closed. -/
theorem isClosed_Y : IsClosed S.Y := S.Y_eq ▸ isClosed_closure

/-- Each point lies in `Y`. -/
theorem x_mem_Y (φ : List ℕ) : S.x φ ∈ S.Y := fun _ hQ ↦ ⟨φ, hQ⟩

/-- The closure of the points, as a subset of `βℕ \ ℕ`. -/
def F : Set BetaNatRemainder := {u | u.val ∈ S.Y}

/-- The points, as elements of `F`. -/
def xF (φ : List ℕ) : S.F := ⟨⟨S.x φ, S.x_free φ⟩, S.x_mem_Y φ⟩

/-- (Szymański) A map from `ℕ` into the ultrafilters which is continuous at the points in the
sense of `hR` cannot send a set of a point onto a nowhere dense family. -/
theorem szymanski (f : ℕ → Ultrafilter ℕ) (hR : ∀ φ, ∀ Q ∈ S.x φ, {n | Q ∈ f n} ∈ S.x φ)
    {T : Set ℕ} {ψ : List ℕ} (hT : T ∈ S.x ψ) (hND : S.ND (f '' T)) : False := by
  obtain ⟨ψ', Q', hQ'T, hQ', hv⟩ := hND ψ T hT
  obtain ⟨n, hn1, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hR ψ' Q' hQ') hQ')
  exact hv (f n) ⟨n, hQ'T hn2, rfl⟩ hn1

/-- A retraction onto `F` is, at each point, the limit of its values at the principal
ultrafilters. -/
theorem retract_lim (r : Ultrafilter ℕ → S.F) (hr : Continuous r)
    (hfix : ∀ x : S.F, r x.val.val = x) (φ : List ℕ) (Q : Set ℕ) (hQ : Q ∈ S.x φ) :
    {n | Q ∈ (r (pure n)).val.val} ∈ S.x φ := by
  have hO : IsOpen {w : S.F | Q ∈ w.val.val} :=
    (ultrafilter_isOpen_basic Q).preimage (continuous_subtypeVal.comp continuous_subtypeVal)
  have hmem : S.x φ ∈ r ⁻¹' {w : S.F | Q ∈ w.val.val} := by
    simp only [mem_preimage, mem_ofPred_eq]
    rw [show S.x φ = (S.xF φ).val.val from rfl, hfix]
    exact hQ
  obtain ⟨_, ⟨P, rfl⟩, hP, hPsub⟩ :=
    ultrafilterBasis_is_basis.mem_nhds_iff.mp ((hO.preimage hr).mem_nhds hmem)
  refine mem_of_superset hP fun n hn ↦ ?_
  exact hPsub (show P ∈ (pure n : Ultrafilter ℕ) from Ultrafilter.mem_pure.mpr hn)

/-- There is no retraction of `βℕ` onto `F`. -/
theorem no_retraction (r : Ultrafilter ℕ → S.F) (hr : Continuous r)
    (hfix : ∀ x : S.F, r x.val.val = x) : False := by
  classical
  let f : ℕ → Ultrafilter ℕ := fun n ↦ (r (pure n)).val.val
  have hR : ∀ φ, ∀ Q ∈ S.x φ, {n | Q ∈ f n} ∈ S.x φ := S.retract_lim r hr hfix
  let B : Set ℕ := {n | f n ∉ range S.x}
  by_cases hB : ∃ φ, B ∈ S.x φ
  · obtain ⟨φ, hφ⟩ := hB
    refine S.szymanski f hR hφ (S.nd_of_countable _
      ((countable_range f).mono (image_subset_range _ _)) ?_ ?_)
    · rintro _ ⟨n, hn, rfl⟩
      exact hn
    · rintro _ ⟨n, -, rfl⟩
      exact (r (pure n)).val.property
  · push Not at hB
    let g : ℕ → List ℕ := fun n ↦ if h : f n ∈ range S.x then h.choose else []
    have hg : ∀ n, n ∉ B → S.x (g n) = f n := fun n hn ↦ by
      have h : f n ∈ range S.x := not_not.mp hn
      simp only [g, h, ↓reduceDIte]
      exact h.choose_spec
    obtain ⟨T, n1, ⟨ψ, hT⟩, hk⟩ := S.kill5 g
    have hND := S.nd_of_sparse (S.x '' (g '' T)) (image_subset_range _ _) n1
      (fun φ hφ hy ↦ by
        obtain ⟨j, hj1, hj2⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hk φ hφ) hy)
        obtain ⟨χ, hχ, hχeq⟩ := hj2
        exact hj1 (S.x_injective hχeq ▸ hχ))
    refine S.szymanski f hR (T := T ∩ Bᶜ)
      (inter_mem hT (Ultrafilter.compl_mem_iff_notMem.mpr (hB ψ))) (hND.mono ?_)
    rintro _ ⟨n, ⟨hnT, hnB⟩, rfl⟩
    exact ⟨g n, ⟨n, hnT, rfl⟩, hg n hnB⟩

/-- A Simon system yields a nonempty closed separable subspace of `βℕ \ ℕ` which is not a
retract of `βℕ`. -/
theorem not_retract (S : SimonSystem) :
    EncyclopediaAndHandbook.ZfcSeparableClosedSubspaceOmegaStarNotRetract := by
  refine ⟨S.F, ⟨_, (S.xF []).property⟩, S.isClosed_Y.preimage continuous_subtypeVal, ?_,
    fun ⟨r, hr, hfix⟩ ↦ S.no_retraction r hr hfix⟩
  refine ⟨⟨range S.xF, countable_range _, fun p ↦ ?_⟩⟩
  have hind : IsInducing (Subtype.val ∘ Subtype.val : S.F → Ultrafilter ℕ) :=
    (⟨rfl⟩ : IsInducing (Subtype.val : BetaNatRemainder → Ultrafilter ℕ)).comp
      IsInducing.subtypeVal
  rw [hind.closure_eq_preimage_closure_image, mem_preimage, ← range_comp]
  exact S.Y_eq ▸ p.property

end SimonSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
