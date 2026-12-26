/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CalmSets
public import TopologyByExample.OpenProblems.Resolved.BlockCoarse
public import TopologyByExample.OpenProblems.Resolved.RemainderStars
public import TopologyByExample.Theorems.TowerUltrafilterPoints
public import TopologyByExample.Theorems.TinyBundle047

/-!
# The Higson corona of the block system

The calm sets of `CalmSets` are, modulo finite sets, the clopen subsets of the Higson corona
of the coarse structure `blockCoarse`. It follows that this corona is a compact zero-dimensional
space without isolated points, of weight at most the continuum, in which disjoint countable unions
of clopen sets are separated by clopen sets and nonempty `G_δ` sets have nonempty interior.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoronaCH

open BlockSystem HigsonImage TopologyByExample.OpenProblems

/-! ### Slowly oscillating functions and calm sets -/

/-- The indicator function of a calm set is slowly oscillating. -/
theorem Calm.isSlowlyOscillating {A : Set ℕ} (hA : Calm A) :
    QagtPartQ3.IsSlowlyOscillatingNat blockCoarse (A.indicator 1) := by
  classical
  refine ⟨⟨1, fun p ↦ ?_⟩, fun ε hε E ⟨m, hm⟩ ↦ ?_⟩
  · by_cases h : p ∈ A <;> simp [h]
  have hfin := (hm.image Prod.fst).union (finite_points (hA.finite_le m))
  refine ⟨hfin.toFinset, fun x hx y z hy hz ↦ ?_⟩
  rw [Finite.mem_toFinset, mem_union, not_or] at hx
  have key {y : ℕ} (hy : (x, y) ∈ E) : (y ∈ A ↔ x ∈ A) := by
    have h : (x, y) ∈ near m := by
      by_contra h
      exact hx.1 ⟨(x, y), ⟨hy, h⟩, rfl⟩
    rcases h with h | ⟨h, hs⟩
    · rw [show x = y from h]
    · have hsp : ¬ Splits A (blk x) := fun h' ↦ hx.2 ⟨hs, h'⟩
      constructor
      · intro hyA
        by_contra hxA
        exact hsp ⟨y, x, (show blk x = blk y from h).symm, rfl, hyA, hxA⟩
      · intro hxA
        by_contra hyA
        exact hsp ⟨x, y, rfl, (show blk x = blk y from h).symm, hxA, hyA⟩
  have hyz : y ∈ A ↔ z ∈ A := (key hy).trans (key hz).symm
  have : A.indicator (1 : ℕ → ℝ) y = A.indicator 1 z := by
    by_cases h : z ∈ A
    · simp [h, hyz.2 h]
    · have h' : y ∉ A := fun h' ↦ h (hyz.1 h')
      simp [h, h']
  rw [this, sub_self, abs_zero]
  exact hε

/-- Two ultrafilters separated by a slowly oscillating function are separated by a calm set. -/
theorem exists_calm {f : ℕ → ℝ} (hf : QagtPartQ3.IsSlowlyOscillatingNat blockCoarse f)
    {p₁ p₂ : BetaNatRemainder} {r₁ r₂ : ℝ} (h₁ : Tendsto f (p₁.val : Filter ℕ) (𝓝 r₁))
    (h₂ : Tendsto f (p₂.val : Filter ℕ) (𝓝 r₂)) (h : r₂ < r₁) :
    ∃ A, Calm A ∧ A ∈ p₁.val ∧ A ∉ p₂.val := by
  let c := (r₁ + r₂) / 2
  let δ := (r₁ - r₂) / 4
  have hδ : 0 < δ := by simp only [δ]; linarith
  let Good (i : Block) : Prop := ∀ x y, blk x = i → blk y = i → |f x - f y| < δ
  let A : Set ℕ := {x | c < f x ∨ (Good (blk x) ∧ ∃ y, blk y = blk x ∧ c < f y)}
  refine ⟨A, fun m ↦ ?_, ?_, ?_⟩
  · obtain ⟨B, hB⟩ := hf.2 δ hδ (near m) ⟨m, finite_empty.subset fun p hp ↦ hp.2 hp.1⟩
    refine (B.finite_toSet.image blk).subset ?_
    rintro _ ⟨hi, x, y, rfl, hy, hxA, hyA⟩
    by_contra hcon
    have hgood : Good (blk x) := by
      intro z w hz hw
      have hzB : z ∉ B := fun h ↦ hcon ⟨z, h, hz⟩
      exact hB z hzB z w (Or.inl rfl) (Or.inr ⟨hz.trans hw.symm, by rw [hz, hi]⟩)
    apply hyA
    refine Or.inr ⟨hy ▸ hgood, ?_⟩
    rcases hxA with h | ⟨-, z, hz, h⟩
    · exact ⟨x, hy.symm, h⟩
    · exact ⟨z, hz.trans hy.symm, h⟩
  · have : ∀ᶠ x in (p₁.val : Filter ℕ), c < f x :=
      h₁.eventually (lt_mem_nhds (by simp only [c]; linarith))
    exact mem_of_superset this fun x hx ↦ Or.inl hx
  · have : ∀ᶠ x in (p₂.val : Filter ℕ), f x < r₂ + δ :=
      h₂.eventually (gt_mem_nhds (by linarith))
    refine Ultrafilter.compl_mem_iff_notMem.1 (mem_of_superset this fun x hx hxA ↦ ?_)
    have hx' : f x < r₂ + δ := hx
    have hc : r₂ + δ + δ = c := by simp only [c, δ]; ring
    rcases hxA with h | ⟨hg, y, hy, h⟩
    · linarith
    · have := (abs_lt.1 (hg y x hy rfl)).2
      linarith

/-! ### Clopen sets of the corona -/

variable {K : Type} [TopologicalSpace K] {q : BetaNatRemainder → K}

/-- The set of images of the ultrafilters containing `A`. -/
def hat (q : BetaNatRemainder → K) (A : Set ℕ) : Set K := q '' TowerUltrafilter.basicClopen A

omit [TopologicalSpace K] in
/-- The set `hat q A` is increasing in `A` modulo finite sets. -/
theorem hat_mono {A B : Set ℕ} (h : (A \ B).Finite) : hat q A ⊆ hat q B := by
  refine image_mono fun p hp ↦ ?_
  have h' : (A \ B)ᶜ ∈ p.val := p.property h.compl_mem_cofinite
  change B ∈ p.val
  filter_upwards [show A ∈ p.val from hp, h'] with x hx hx'
  by_contra hxB
  exact hx' ⟨hx, hxB⟩

/-- An infinite set belongs to a free ultrafilter. -/
theorem exists_mem {A : Set ℕ} (hA : A.Infinite) : ∃ p : BetaNatRemainder, A ∈ p.val := by
  have : NeBot (cofinite ⊓ 𝓟 A) := by
    rw [inf_principal_neBot_iff]
    intro s hs
    by_contra h
    refine hA ((mem_cofinite.1 hs).subset fun x hx hxs ↦ h ⟨x, hxs, hx⟩)
  have h := Ultrafilter.of_le (cofinite ⊓ 𝓟 A)
  exact ⟨⟨_, h.trans inf_le_left⟩, h (mem_inf_of_right (mem_principal_self A))⟩

variable (hq : QagtPartQ3.IsHigsonCoronaMap blockCoarse K q)
include hq

theorem mem_hat {A : Set ℕ} (hA : Calm A) (p : BetaNatRemainder) : q p ∈ hat q A ↔ A ∈ p.val := by
  refine ⟨?_, fun h ↦ mem_image_of_mem q h⟩
  rintro ⟨p', hp', hpp⟩
  by_contra hp
  have h1 : Tendsto (A.indicator (1 : ℕ → ℝ)) (p'.val : Filter ℕ) (𝓝 1) :=
    tendsto_const_nhds.congr' (by
      filter_upwards [show A ∈ p'.val from hp'] with x hx
      simp [hx])
  have h0 : Tendsto (A.indicator (1 : ℕ → ℝ)) (p.val : Filter ℕ) (𝓝 0) :=
    tendsto_const_nhds.congr' (by
      filter_upwards [Ultrafilter.compl_mem_iff_notMem.2 hp] with x hx
      simp [show x ∉ A from hx])
  exact one_ne_zero ((hq.2.2.2.2 p' p).1 hpp _ hA.isSlowlyOscillating 1 0 h1 h0)

theorem hat_compl {A : Set ℕ} (hA : Calm A) : hat q Aᶜ = (hat q A)ᶜ := by
  ext y
  obtain ⟨p, rfl⟩ := hq.2.2.2.1 y
  rw [mem_hat hq hA.compl, mem_compl_iff, mem_hat hq hA]
  exact Ultrafilter.compl_mem_iff_notMem

theorem isClopen_hat {A : Set ℕ} (hA : Calm A) : IsClopen (hat q A) := by
  have := RemainderStars.compactSpace_remainder
  have := hq.2.1
  have hcl {B : Set ℕ} (hB : Calm B) : IsClosed (hat q B) := by
    have : IsClosed (TowerUltrafilter.basicClopen B) := by
      have h : (TowerUltrafilter.basicClopen B)ᶜ = TowerUltrafilter.basicClopen Bᶜ := by
        ext p
        exact Ultrafilter.compl_mem_iff_notMem.symm
      rw [← isOpen_compl_iff, h]
      exact TowerUltrafilter.isOpen_basicClopen _
    exact (this.isCompact.image hq.2.2.1).isClosed
  refine ⟨hcl hA, ?_⟩
  rw [← isClosed_compl_iff, ← hat_compl hq hA]
  exact hcl hA.compl

/-- The sets `hat q A` form a base. -/
theorem exists_hat_subset {O : Set K} (hO : IsOpen O) {p : BetaNatRemainder} (hp : q p ∈ O) :
    ∃ A, Calm A ∧ A ∈ p.val ∧ hat q A ⊆ O := by
  have := hq.1
  have key (y : ↥Oᶜ) : ∃ A, Calm A ∧ A ∈ p.val ∧ y.val ∉ hat q A := by
    obtain ⟨p', hp'⟩ := hq.2.2.2.1 y.val
    have hne : ¬ q p = q p' := fun h ↦ y.property (by rw [← hp', ← h]; exact hp)
    rw [hq.2.2.2.2] at hne
    push Not at hne
    obtain ⟨f, hf, r₁, r₂, h₁, h₂, hr⟩ := hne
    rw [← hp']
    rcases lt_or_gt_of_ne hr with h | h
    · obtain ⟨A, hA, hA2, hA1⟩ := exists_calm hf h₂ h₁ h
      refine ⟨Aᶜ, hA.compl, Ultrafilter.compl_mem_iff_notMem.2 hA1, ?_⟩
      rw [mem_hat hq hA.compl]
      exact Ultrafilter.compl_notMem_iff.2 hA2
    · obtain ⟨A, hA, hA1, hA2⟩ := exists_calm hf h₁ h₂ h
      exact ⟨A, hA, hA1, by rwa [mem_hat hq hA]⟩
  choose A hA hAp hAy using key
  obtain ⟨t, ht⟩ := hO.isClosed_compl.isCompact.elim_finite_subcover (fun y ↦ (hat q (A y))ᶜ)
    (fun y ↦ (isClopen_hat hq (hA y)).compl.isOpen) fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hAy ⟨y, hy⟩⟩
  refine ⟨⋂ y ∈ t, A y, Calm.biInter t fun y _ ↦ hA y,
    (biInter_mem t.finite_toSet).2 fun y _ ↦ hAp y, fun z hz ↦ ?_⟩
  by_contra hzO
  obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.1 (ht hzO)
  exact hzy (hat_mono (finite_empty.subset fun x hx ↦ hx.2 (mem_iInter₂.1 hx.1 y hy)) hz)

theorem isTopologicalBasis_hat : IsTopologicalBasis (hat q '' {A | Calm A}) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun y O hy hO ↦ ?_
  · rintro _ ⟨A, hA, rfl⟩
    exact (isClopen_hat hq hA).isOpen
  · obtain ⟨p, rfl⟩ := hq.2.2.2.1 y
    obtain ⟨A, hA, hAp, hAO⟩ := exists_hat_subset hq hO hy
    exact ⟨_, ⟨A, hA, rfl⟩, mem_image_of_mem q hAp, hAO⟩

/-- Every clopen set of the corona comes from a calm set. -/
theorem exists_eq_hat {C : Set K} (hC : IsClopen C) : ∃ A, Calm A ∧ hat q A = C := by
  have := hq.1
  choose A hA hAp hAC using fun p : {p // q p ∈ C} ↦ exists_hat_subset hq hC.isOpen p.property
  obtain ⟨t, ht⟩ := hC.isClosed.isCompact.elim_finite_subcover (fun p ↦ hat q (A p))
    (fun p ↦ (isClopen_hat hq (hA p)).isOpen) fun y hy ↦ by
      obtain ⟨p, rfl⟩ := hq.2.2.2.1 y
      exact mem_iUnion.2 ⟨⟨p, hy⟩, mem_image_of_mem q (hAp ⟨p, hy⟩)⟩
  have hcalm : Calm (⋂ p ∈ t, (A p)ᶜ) := Calm.biInter t fun p _ ↦ (hA p).compl
  refine ⟨(⋂ p ∈ t, (A p)ᶜ)ᶜ, hcalm.compl, ?_⟩
  ext y
  obtain ⟨p, rfl⟩ := hq.2.2.2.1 y
  rw [mem_hat hq hcalm.compl, Ultrafilter.compl_mem_iff_notMem]
  have hiff : ⋂ p ∈ t, (A p)ᶜ ∉ p.val ↔ ∃ p' ∈ t, A p' ∈ p.val := by
    rw [show (⋂ p ∈ t, (A p)ᶜ ∈ p.val) ↔ _ from biInter_mem t.finite_toSet]
    simp [Ultrafilter.compl_mem_iff_notMem]
  rw [hiff]
  constructor
  · rintro ⟨p', hp', h⟩
    exact hAC p' (mem_image_of_mem q h)
  · intro hy
    obtain ⟨p', hp', h⟩ := mem_iUnion₂.1 (ht hy)
    exact ⟨p', hp', (mem_hat hq (hA p') p).1 h⟩

omit [TopologicalSpace K] hq in
/-- The members of a free ultrafilter are infinite. -/
theorem infinite_of_mem {A : Set ℕ} {p : BetaNatRemainder} (h : A ∈ p.val) : A.Infinite :=
  fun hf ↦ Ultrafilter.compl_notMem_iff.2 h (p.property hf.compl_mem_cofinite)

end TopologyByExample.OpenProblems.Resolved.CoronaCH

end
