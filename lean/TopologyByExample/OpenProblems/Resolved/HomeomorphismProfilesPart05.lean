/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Data.Set.Card
import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.RingTheory.Adjoin.FG
import Mathlib.RingTheory.Finiteness.Cardinality
public import TopologyByExample.OpenProblems.HomeomorphismProfiles

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart05`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyHomeoBlockActions.lean
section _Consolidated_001

/-!
# Generalized block-incidence topologies for countable transitive group actions

Given any countable group `G` acting faithfully and transitively on a countably infinite set `X`
whose finite unions of nontrivial fixed-point sets leave infinite complements and whose
non-involutions cannot be inverted while preserving unordered differences, we inductively construct
an infinite almost-disjoint seed `S ⊆ X` whose translates `{g • S | g ∈ G}` have strictly
increasing pairwise intersection sizes `|(g • S) ∩ S|` and separate points of `X`.

Two `T₁` non-Hausdorff connected noncompact topologies on `X` realize `Homeo(X) = G`:

* `BlockNoncompact`: open sets have cofinite trace on every block they meet. Blocks are recovered as
  the maximal infinite compact irreducible subsets, and a closed discrete transversal isolates the
  identity in the compact-open topology (`CompactOpenHomeoGroup`).
* `BlockUltrafilter`: open sets meet cofinitely many blocks and every touched block in a fixed free
  ultrafilter on `S`. Compact subsets are finite, blocks are recovered as the infinite closed
  preirreducible subsets, and any nontrivial abelian subgroup with a single cofinite orbit obstructs
  `CompactOpenHomeoGroup`.

Applying this engine to `D_∞ ↷ ℤ`, `Aff(𝔽̄₂) ↷ 𝔽̄₂`, `PGL₂(𝔽̄₂) ↷ ℙ¹(𝔽̄₂)`, `PGL₂(K)² ↷ ℙ¹(K)²`,
and `PGL₃(K) ↷ Fl(K)` (`K = ℚ̄, 𝔽̄₂`) resolves 10 open `HomeomorphismProfiles` problems.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Pointwise Matrix

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeoBlockActions

/-! ### Part 1: Pair-size rigidity and inductive seed construction -/

/-- A group satisfies `NoInvolutionAut` if no element with `g ≠ g⁻¹` can be inverted by a map
preserving unordered differences `{a⁻¹ * b, b⁻¹ * a}`. -/
private def NoInvolutionAut (G : Type*) [Group G] : Prop :=
  ∀ g : G, g ≠ g⁻¹ → ∃ h : G, g * h⁻¹ ≠ h * g ∧ h * h ≠ g * g ∧ h * g ≠ g * h

private theorem left_mul_of_pair_size {G : Type*} [Group G] (hnoinv : NoInvolutionAut G)
    {σ : G → G}
    (hσ : ∀ a b : G, (σ a)⁻¹ * σ b = a⁻¹ * b ∨ (σ a)⁻¹ * σ b = (a⁻¹ * b)⁻¹) :
    ∀ g : G, σ g = σ 1 * g := by
  let τ : G → G := fun g ↦ (σ 1)⁻¹ * σ g
  have hτ1 : τ 1 = 1 := inv_mul_cancel (σ 1)
  have hτdiff : ∀ a b : G, (τ a)⁻¹ * τ b = a⁻¹ * b ∨ (τ a)⁻¹ * τ b = b⁻¹ * a := by
    intro a b
    have heq : (τ a)⁻¹ * τ b = (σ a)⁻¹ * σ b := by
      simp only [mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel_left, τ]
    rw [heq]
    simpa only [mul_inv_rev, inv_inv] using hσ a b
  have hτself : ∀ x : G, τ x = x ∨ τ x = x⁻¹ := by
    intro x
    have h := hτdiff 1 x
    simpa only [hτ1, inv_one, one_mul, mul_one] using h
  have hτid : ∀ g : G, τ g = g := by
    intro g
    by_contra hne
    have hginv : τ g = g⁻¹ := (hτself g).resolve_left hne
    have hgne : g ≠ g⁻¹ := fun heq ↦ hne (hginv.trans heq.symm)
    obtain ⟨h, h1, h2, h3⟩ := hnoinv g hgne
    rcases hτself h with hh | hh
    · rcases hτdiff h g with heq | heq
      · rw [hh, hginv] at heq
        exact hgne (mul_left_cancel heq).symm
      · rw [hh, hginv] at heq
        apply h1
        calc g * h⁻¹ = g * (h⁻¹ * g⁻¹) * g := by simp only [mul_assoc, inv_mul_cancel, mul_one]
          _ = g * (g⁻¹ * h) * g := by rw [heq]
          _ = h * g := by simp only [mul_inv_cancel_left]
    · rcases hτdiff h g with heq | heq
      · rw [hh, hginv, inv_inv] at heq
        apply h2
        calc h * h = h * (h * g⁻¹) * g := by simp only [mul_assoc, inv_mul_cancel, mul_one]
          _ = h * (h⁻¹ * g) * g := by rw [heq]
          _ = g * g := by simp only [mul_inv_cancel_left]
      · rw [hh, hginv, inv_inv] at heq
        apply h3
        calc h * g = g * (g⁻¹ * h) * g := by simp only [mul_inv_cancel_left]
          _ = g * (h * g⁻¹) * g := by rw [← heq]
          _ = g * h := by simp only [mul_assoc, inv_mul_cancel, mul_one]
  intro g
  have hg := hτid g
  dsimp only [τ] at hg
  exact (eq_inv_mul_iff_mul_eq.mp hg.symm).symm

/-- Input data for our generalized block-incidence engine: a countable group `G` acting faithfully
and transitively on a countably infinite set `X` with `Noncover` and `NoInvolutionAut`. -/
private structure ActionData where
  G : Type
  X : Type
  instGroup : Group G
  instCountG : Countable G
  instMulAction : MulAction G X
  instCountX : Countable X
  instInfX : Infinite X
  faithful : ∀ g : G, (∀ x : X, g • x = x) → g = 1
  transitive : ∀ x y : X, ∃ g : G, g • x = y
  noncover : ∀ F : Finset G, (∀ g ∈ F, g ≠ 1) →
    (⋃ g ∈ F, {x : X | g • x = x})ᶜ.Infinite
  noInvAut : @NoInvolutionAut G instGroup

attribute [instance] ActionData.instGroup ActionData.instCountG ActionData.instMulAction
  ActionData.instCountX ActionData.instInfX

namespace ActionData

variable {D : ActionData}

private theorem infinite_G (D : ActionData) : Infinite D.G := by
  have ⟨x₀⟩ : Nonempty D.X := inferInstance
  choose f hf using D.transitive x₀
  exact Infinite.of_injective f fun y₁ y₂ h ↦ by
    have := congrArg (fun g : D.G ↦ g • x₀) h
    rwa [hf y₁, hf y₂] at this

private theorem exists_avoiding_fin (D : ActionData) (F : Finset D.G) (hF : ∀ g ∈ F, g ≠ 1)
    (B : Finset D.X) : ∃ x : D.X, x ∉ B ∧ ∀ g ∈ F, g • x ≠ x := by
  have hinf : ((⋃ g ∈ F, {x : D.X | g • x = x})ᶜ \ (B : Set D.X)).Infinite :=
    (D.noncover F hF).sdiff B.finite_toSet
  obtain ⟨x, hx1, hx2⟩ := hinf.nonempty
  refine ⟨x, hx2, fun g hg heq ↦ hx1 ?_⟩
  exact mem_iUnion₂.mpr ⟨g, hg, heq⟩

/-- State of the inductive construction of a rigid almost-disjoint seed `S ⊆ D.X`. -/
private structure SeedState (D : ActionData) where
  S : Finset D.X
  F : Finset D.X
  A : Finset D.G
  disj : Disjoint S F
  ne_one : ∀ a ∈ A, a ≠ 1
  symm : ∀ a ∈ A, a⁻¹ ∈ A

/-- Valid extension of a `SeedState` preserving `S ∩ (a • S)` for every frozen `a ∈ A`. -/
private def SeedState.Extends (st₁ st₂ : D.SeedState) : Prop :=
  st₁.S ⊆ st₂.S ∧ st₁.F ⊆ st₂.F ∧ st₁.A ⊆ st₂.A ∧
  ∀ a ∈ st₁.A, ∀ x ∈ st₂.S, a • x ∈ st₂.S → x ∈ st₁.S ∧ a • x ∈ st₁.S

private theorem SeedState.extends_refl (st : D.SeedState) : st.Extends st :=
  ⟨Subset.rfl, Subset.rfl, Subset.rfl, fun _ _ _ hx hax ↦ ⟨hx, hax⟩⟩

private theorem SeedState.extends_trans {st₁ st₂ st₃ : D.SeedState}
    (h12 : st₁.Extends st₂) (h23 : st₂.Extends st₃) : st₁.Extends st₃ :=
  ⟨h12.1.trans h23.1, h12.2.1.trans h23.2.1, h12.2.2.1.trans h23.2.2.1,
    fun a ha x hx hax ↦
      let ⟨hx2, hax2⟩ := h23.2.2.2 a (h12.2.2.1 ha) x hx hax
      h12.2.2.2 a ha x hx2 hax2⟩

private theorem add_singleton_step (D : ActionData) (st : D.SeedState) (B : Finset D.X) :
    ∃ x : D.X, x ∉ B ∧ x ∉ st.S ∧ x ∉ st.F ∧
      ∀ a ∈ st.A, a • x ∉ st.S ∧ a⁻¹ • x ∉ st.S ∧ a • x ≠ x := by
  classical
  let bad : Finset D.X :=
    B ∪ st.S ∪ st.F ∪ st.A.biUnion (fun a ↦ st.S.image (fun y ↦ a⁻¹ • y)) ∪
      st.A.biUnion (fun a ↦ st.S.image (fun y ↦ a • y))
  obtain ⟨x, hxbad, hxfix⟩ := D.exists_avoiding_fin st.A st.ne_one bad
  refine ⟨x, fun h ↦ hxbad (by simp [bad, h]), fun h ↦ hxbad (by simp [bad, h]),
    fun h ↦ hxbad (by simp [bad, h]), fun a ha ↦ ⟨?_, ?_, hxfix a ha⟩⟩
  · intro hmem
    apply hxbad
    simp only [bad, Finset.mem_union, Finset.mem_biUnion, Finset.mem_image]
    left; right
    exact ⟨a, ha, a • x, hmem, inv_smul_smul a x⟩
  · intro hmem
    apply hxbad
    simp only [bad, Finset.mem_union, Finset.mem_biUnion, Finset.mem_image]
    right
    exact ⟨a, ha, a⁻¹ • x, hmem, smul_inv_smul a x⟩

private theorem add_pair_step (D : ActionData) (st : D.SeedState) {g : D.G}
    (hg1 : g ≠ 1) (hgA : g ∉ st.A) :
    ∃ x : D.X, x ∉ st.S ∧ x ∉ st.F ∧ g • x ∉ st.S ∧ g • x ∉ st.F ∧ g • x ≠ x ∧
      (∀ a ∈ st.A, a • x ∉ st.S ∧ a⁻¹ • x ∉ st.S ∧ a • (g • x) ∉ st.S ∧ a⁻¹ • (g • x) ∉ st.S ∧
        a • x ≠ x ∧ a • (g • x) ≠ g • x ∧ a • x ≠ g • x ∧ a • (g • x) ≠ x) := by
  classical
  let bad : Finset D.X :=
    st.S ∪ st.F ∪ st.S.image (fun y ↦ g⁻¹ • y) ∪ st.F.image (fun y ↦ g⁻¹ • y) ∪
    st.A.biUnion (fun a ↦ st.S.image (fun y ↦ a⁻¹ • y)) ∪
    st.A.biUnion (fun a ↦ st.S.image (fun y ↦ a • y)) ∪
    st.A.biUnion (fun a ↦ st.S.image (fun y ↦ (a * g)⁻¹ • y)) ∪
    st.A.biUnion (fun a ↦ st.S.image (fun y ↦ (a⁻¹ * g)⁻¹ • y))
  let Fg : Finset D.G :=
    insert g (st.A ∪ st.A.image (fun a ↦ g⁻¹ * a * g) ∪
      st.A.image (fun a ↦ g⁻¹ * a) ∪ st.A.image (fun a ↦ a * g))
  have hFg : ∀ c ∈ Fg, c ≠ 1 := by
    intro c hc
    simp only [Fg, Finset.mem_insert, Finset.mem_union, Finset.mem_image] at hc
    rcases hc with rfl | (((ha | ⟨a, ha, rfl⟩) | ⟨a, ha, rfl⟩) | ⟨a, ha, rfl⟩)
    · exact hg1
    · exact st.ne_one c ha
    · intro h
      apply st.ne_one a ha
      calc a = g * (g⁻¹ * a * g) * g⁻¹ := by simp only [mul_assoc, mul_inv_cancel_left,
          mul_inv_cancel, mul_one]
        _ = g * 1 * g⁻¹ := by rw [h]
        _ = 1 := by simp only [mul_one, mul_inv_cancel]
    · intro h
      have heq : a = g := by
        calc a = g * (g⁻¹ * a) := by simp only [mul_inv_cancel_left]
          _ = g * 1 := by rw [h]
          _ = g := mul_one g
      exact hgA (heq ▸ ha)
    · intro h
      have heq : g = a⁻¹ := eq_inv_of_mul_eq_one_right h
      exact hgA (heq ▸ st.symm a ha)
  obtain ⟨x, hxbad, hxfix⟩ := D.exists_avoiding_fin Fg hFg bad
  refine ⟨x, ?_, ?_, ?_, ?_, hxfix g (by simp [Fg]), fun a ha ↦ ?_⟩
  · exact fun h ↦ hxbad (by simp [bad, h])
  · exact fun h ↦ hxbad (by simp [bad, h])
  · intro h; apply hxbad
    simp only [bad, Finset.mem_union, Finset.mem_image]
    left; left; left; left; left; right
    exact ⟨g • x, h, inv_smul_smul g x⟩
  · intro h; apply hxbad
    simp only [bad, Finset.mem_union, Finset.mem_image]
    left; left; left; left; right
    exact ⟨g • x, h, inv_smul_smul g x⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h; apply hxbad
    simp only [bad, Finset.mem_union, Finset.mem_biUnion, Finset.mem_image]
    left; left; left; right; exact ⟨a, ha, a • x, h, inv_smul_smul a x⟩
  · intro h; apply hxbad
    simp only [bad, Finset.mem_union, Finset.mem_biUnion, Finset.mem_image]
    left; left; right; exact ⟨a, ha, a⁻¹ • x, h, smul_inv_smul a x⟩
  · intro h; apply hxbad
    simp only [bad, Finset.mem_union, Finset.mem_biUnion, Finset.mem_image]
    left; right
    exact ⟨a, ha, a • (g • x), h, by rw [← mul_smul, ← mul_smul]; simp⟩
  · intro h; apply hxbad
    simp only [bad, Finset.mem_union, Finset.mem_biUnion, Finset.mem_image]
    right
    exact ⟨a, ha, a⁻¹ • (g • x), h, by rw [← mul_smul, ← mul_smul]; simp⟩
  · exact hxfix a (by simp [Fg, ha])
  · intro h
    have hmem : g⁻¹ * a * g ∈ Fg := by
      simp only [Fg, Finset.mem_insert, Finset.mem_union, Finset.mem_image]
      right; left; left; right; exact ⟨a, ha, rfl⟩
    apply hxfix (g⁻¹ * a * g) hmem
    rw [mul_smul, mul_smul, h, inv_smul_smul]
  · intro h
    have hmem : g⁻¹ * a ∈ Fg := by
      simp only [Fg, Finset.mem_insert, Finset.mem_union, Finset.mem_image]
      right; left; right; exact ⟨a, ha, rfl⟩
    apply hxfix (g⁻¹ * a) hmem
    rw [mul_smul, h, inv_smul_smul]
  · intro h
    have hmem : a * g ∈ Fg := by
      simp only [Fg, Finset.mem_insert, Finset.mem_union, Finset.mem_image]
      right; right; exact ⟨a, ha, rfl⟩
    apply hxfix (a * g) hmem
    rwa [mul_smul]

open Classical in
private theorem seedState_add_pair (D : ActionData) (st : D.SeedState) {g : D.G}
    (hg1 : g ≠ 1) (hgA : g ∉ st.A) :
    ∃ st' : D.SeedState, st.Extends st' ∧ st'.A = st.A ∧
      (st.S.filter fun y ↦ g⁻¹ • y ∈ st.S).card <
        (st'.S.filter fun y ↦ g⁻¹ • y ∈ st'.S).card := by
  obtain ⟨x, hxS, hxF, hgxS, hgxF, hgxne, hA⟩ := D.add_pair_step st hg1 hgA
  let S' : Finset D.X := insert x (insert (g • x) st.S)
  have hdisj : Disjoint S' st.F := by
    rw [Finset.disjoint_left]
    intro y hy hyF
    simp only [S', Finset.mem_insert] at hy
    rcases hy with rfl | rfl | hyS
    · exact hxF hyF
    · exact hgxF hyF
    · exact Finset.disjoint_left.mp st.disj hyS hyF
  let st' : D.SeedState := ⟨S', st.F, st.A, hdisj, st.ne_one, st.symm⟩
  have hext : st.Extends st' := by
    refine ⟨fun y hy ↦ by simp [st', S', hy], Subset.rfl, Subset.rfl, fun a ha y hy hay ↦ ?_⟩
    have hax := hA a ha
    simp only [st', S', Finset.mem_insert] at hy hay
    rcases hy with rfl | rfl | hyS
    · rcases hay with h | h | h
      · exact (hax.2.2.2.2.1 h).elim
      · exact (hax.2.2.2.2.2.2.1 h).elim
      · exact (hax.1 h).elim
    · rcases hay with h | h | h
      · exact (hax.2.2.2.2.2.2.2 h).elim
      · exact (hax.2.2.2.2.2.1 h).elim
      · exact (hax.2.2.1 h).elim
    · rcases hay with h | h | h
      · exact (hax.2.1 (by rw [← h, inv_smul_smul]; exact hyS)).elim
      · exact (hax.2.2.2.1 (by rw [← h, inv_smul_smul]; exact hyS)).elim
      · exact ⟨hyS, h⟩
  refine ⟨st', hext, rfl, ?_⟩
  apply Finset.card_lt_card
  rw [Finset.ssubset_iff_of_subset]
  · refine ⟨g • x, ?_, ?_⟩
    · simp only [Finset.mem_filter, st', S', Finset.mem_insert, inv_smul_smul, true_or, or_true,
        and_self]
    · simp only [Finset.mem_filter, hgxS, inv_smul_smul, false_and, not_false_eq_true]
  · intro y hy
    simp only [Finset.mem_filter] at hy ⊢
    exact ⟨hext.1 hy.1, hext.1 hy.2⟩

open Classical in
private theorem seedState_freeze_element (D : ActionData) (st : D.SeedState) {g : D.G}
    (hg1 : g ≠ 1) (hgA : g ∉ st.A) (M : ℕ) :
    ∃ st' : D.SeedState, st.Extends st' ∧ st'.A = insert g (insert g⁻¹ st.A) ∧
      M < (st'.S.filter fun y ↦ g⁻¹ • y ∈ st'.S).card := by
  have hiter : ∀ k : ℕ, ∃ st₁ : D.SeedState, st.Extends st₁ ∧ st₁.A = st.A ∧
      (st.S.filter fun y ↦ g⁻¹ • y ∈ st.S).card + k ≤
        (st₁.S.filter fun y ↦ g⁻¹ • y ∈ st₁.S).card := by
    intro k
    induction k with
    | zero => exact ⟨st, st.extends_refl, rfl, le_rfl⟩
    | succ k ih =>
      obtain ⟨st₁, h1, hA1, hcard1⟩ := ih
      have hgA1 : g ∉ st₁.A := hA1.symm ▸ hgA
      obtain ⟨st₂, h2, hA2, hlt⟩ := D.seedState_add_pair st₁ hg1 hgA1
      exact ⟨st₂, SeedState.extends_trans h1 h2, hA2.trans hA1, by omega⟩
  obtain ⟨st₁, h1, hA1, hcard1⟩ := hiter (M + 1)
  let A' : Finset D.G := insert g (insert g⁻¹ st.A)
  have hne' : ∀ a ∈ A', a ≠ 1 := by
    intro a ha
    simp only [A', Finset.mem_insert] at ha
    rcases ha with rfl | rfl | haA
    · exact hg1
    · exact inv_ne_one.mpr hg1
    · exact st.ne_one a haA
  have hsymm' : ∀ a ∈ A', a⁻¹ ∈ A' := by
    intro a ha
    simp only [A', Finset.mem_insert] at ha ⊢
    rcases ha with rfl | rfl | haA
    · exact Or.inr (Or.inl rfl)
    · rw [inv_inv]; exact Or.inl rfl
    · exact Or.inr (Or.inr (st.symm a haA))
  let st' : D.SeedState := ⟨st₁.S, st₁.F, A', st₁.disj, hne', hsymm'⟩
  have hext : st.Extends st' :=
    ⟨h1.1, h1.2.1, fun a ha ↦ by simp only [Finset.mem_insert, ha, or_true, A', st'], h1.2.2.2⟩
  refine ⟨st', hext, rfl, ?_⟩
  change M < (st₁.S.filter fun y ↦ g⁻¹ • y ∈ st₁.S).card
  omega

private theorem seedState_separate_pair (D : ActionData) (st : D.SeedState) {u v : D.X}
    (huv : u ≠ v) :
    ∃ st' : D.SeedState, st.Extends st' ∧ st'.A = st.A ∧
      ∃ g : D.G, (g • u ∈ st'.S ∧ g • v ∈ st'.F) ∨ (g • v ∈ st'.S ∧ g • u ∈ st'.F) := by
  classical
  by_cases hcase : ∃ g : D.G, g • v ∈ st.S ∧ g • u ∉ st.S
  · obtain ⟨g, hgv, hgu⟩ := hcase
    let F' : Finset D.X := insert (g • u) st.F
    have hdisj : Disjoint st.S F' := by
      rw [Finset.disjoint_right]
      intro y hy
      simp only [F', Finset.mem_insert] at hy
      rcases hy with rfl | hyF
      · exact hgu
      · exact Finset.disjoint_right.mp st.disj hyF
    let st' : D.SeedState := ⟨st.S, F', st.A, hdisj, st.ne_one, st.symm⟩
    refine ⟨st', ⟨Subset.rfl, Finset.subset_insert _ _, Subset.rfl, fun _ _ _ hx hax ↦ ⟨hx, hax⟩⟩,
      rfl, g, Or.inr ⟨hgv, Finset.mem_insert_self _ _⟩⟩
  · push Not at hcase
    obtain ⟨w, _, hwS, hwF, hA⟩ := D.add_singleton_step st ∅
    obtain ⟨g, hgu⟩ := D.transitive u w
    have hgvS : g • v ∉ st.S := by
      intro hmem
      exact hwS (hgu ▸ hcase g hmem)
    have hne : g • v ≠ w := by
      intro heq
      exact huv (MulAction.injective g (hgu.trans heq.symm))
    let S' : Finset D.X := insert w st.S
    let F' : Finset D.X := insert (g • v) st.F
    have hdisj : Disjoint S' F' := by
      rw [Finset.disjoint_left]
      intro y hyS hyF
      simp only [S', F', Finset.mem_insert] at hyS hyF
      rcases hyS with rfl | hyS
      · rcases hyF with h | h
        · exact hne h.symm
        · exact hwF h
      · rcases hyF with rfl | h
        · exact hgvS hyS
        · exact Finset.disjoint_left.mp st.disj hyS h
    let st' : D.SeedState := ⟨S', F', st.A, hdisj, st.ne_one, st.symm⟩
    have hext : st.Extends st' := by
      refine ⟨Finset.subset_insert _ _, Finset.subset_insert _ _, Subset.rfl,
        fun a ha y hy hay ↦ ?_⟩
      simp only [st', S', Finset.mem_insert] at hy hay
      rcases hy with rfl | hyS
      · rcases hay with h | h
        · exact ((hA a ha).2.2 h).elim
        · exact ((hA a ha).1 h).elim
      · rcases hay with h | h
        · exact ((hA a ha).2.1 (by rw [← h, inv_smul_smul]; exact hyS)).elim
        · exact ⟨hyS, h⟩
    exact ⟨st', hext, rfl, g,
      Or.inl ⟨hgu.symm ▸ Finset.mem_insert_self w st.S, Finset.mem_insert_self _ _⟩⟩

private theorem seedState_add_fresh (D : ActionData) (st : D.SeedState) :
    ∃ st' : D.SeedState, st.Extends st' ∧ st'.A = st.A ∧ st.S.card < st'.S.card := by
  classical
  obtain ⟨x, _, hxS, hxF, hA⟩ := D.add_singleton_step st ∅
  let S' : Finset D.X := insert x st.S
  have hdisj : Disjoint S' st.F := by
    rw [Finset.disjoint_left]
    intro y hy hyF
    simp only [S', Finset.mem_insert] at hy
    rcases hy with rfl | hyS
    · exact hxF hyF
    · exact Finset.disjoint_left.mp st.disj hyS hyF
  let st' : D.SeedState := ⟨S', st.F, st.A, hdisj, st.ne_one, st.symm⟩
  have hext : st.Extends st' := by
    refine ⟨Finset.subset_insert _ _, Subset.rfl, Subset.rfl, fun a ha y hy hay ↦ ?_⟩
    simp only [st', S', Finset.mem_insert] at hy hay
    rcases hy with rfl | hyS
    · rcases hay with h | h
      · exact ((hA a ha).2.2 h).elim
      · exact ((hA a ha).1 h).elim
    · rcases hay with h | h
      · exact ((hA a ha).2.1 (by rw [← h, inv_smul_smul]; exact hyS)).elim
      · exact ⟨hyS, h⟩
  exact ⟨st', hext, rfl, by simp [st', S', hxS]⟩

/-- A rigid almost-disjoint seed `S ⊆ D.X` for the action `D`. -/
private structure RigidSeed (D : ActionData) where
  S : Set D.X
  infinite : S.Infinite
  almost_disj : ∀ g : D.G, g ≠ 1 → ((g • S) ∩ S).Finite
  inter_nonempty : ∀ g : D.G, g ≠ 1 → ((g • S) ∩ S).Nonempty
  pair_inj : ∀ a b : D.G, a ≠ 1 → b ≠ 1 →
    ((a • S) ∩ S).ncard = ((b • S) ∩ S).ncard → b = a ∨ b = a⁻¹
  sep : ∀ x y : D.X, (∀ g : D.G, x ∈ g • S ↔ y ∈ g • S) → x = y

open Classical in
private theorem seedState_one_step (D : ActionData) (st : D.SeedState) (g₀ : D.G) (p₀ : D.X × D.X) :
    ∃ st' : D.SeedState, st.Extends st' ∧
      st.S.card < st'.S.card ∧
      (∀ x ∈ st'.A, x ∈ st.A ∨ x = g₀ ∨ x = g₀⁻¹) ∧
      (g₀ ≠ 1 → g₀ ∈ st'.A ∧
        (g₀ ∉ st.A →
          (∀ a ∈ st.A,
            (st.S.filter fun y ↦ a⁻¹ • y ∈ st.S).card <
              (st'.S.filter fun y ↦ g₀⁻¹ • y ∈ st'.S).card) ∧
          0 < (st'.S.filter fun y ↦ g₀⁻¹ • y ∈ st'.S).card)) ∧
      (p₀.1 ≠ p₀.2 →
        ∃ g : D.G,
          (g • p₀.1 ∈ st'.S ∧ g • p₀.2 ∈ st'.F) ∨
          (g • p₀.2 ∈ st'.S ∧ g • p₀.1 ∈ st'.F)) := by
  obtain ⟨st1, h01, hA1, hcard1⟩ := D.seedState_add_fresh st
  obtain ⟨st2, h12, hA2, hsep2⟩ :
      ∃ st2 : D.SeedState, st1.Extends st2 ∧ st2.A = st1.A ∧
        (p₀.1 ≠ p₀.2 →
          ∃ g : D.G,
            (g • p₀.1 ∈ st2.S ∧ g • p₀.2 ∈ st2.F) ∨
            (g • p₀.2 ∈ st2.S ∧ g • p₀.1 ∈ st2.F)) := by
    by_cases hne : p₀.1 ≠ p₀.2
    · obtain ⟨st2, h12, hA2, hg⟩ := D.seedState_separate_pair st1 hne
      exact ⟨st2, h12, hA2, fun _ ↦ hg⟩
    · exact ⟨st1, st1.extends_refl, rfl, fun h ↦ (hne h).elim⟩
  have h02 : st.Extends st2 := SeedState.extends_trans h01 h12
  have hA02 : st2.A = st.A := hA2.trans hA1
  by_cases hg1 : g₀ = 1
  · refine ⟨st2, h02, lt_of_lt_of_le hcard1 (Finset.card_le_card h12.1),
      fun x hx ↦ Or.inl (hA02 ▸ hx), fun h ↦ (h hg1).elim, hsep2⟩
  · by_cases hgA : g₀ ∈ st.A
    · refine ⟨st2, h02, lt_of_lt_of_le hcard1 (Finset.card_le_card h12.1),
        fun x hx ↦ Or.inl (hA02 ▸ hx),
        fun _ ↦ ⟨hA02.symm ▸ hgA, fun h ↦ (h hgA).elim⟩, hsep2⟩
    · let M : ℕ := st.S.card
      have hgA2 : g₀ ∉ st2.A := hA02.symm ▸ hgA
      obtain ⟨st3, h23, hA3, hM⟩ := D.seedState_freeze_element st2 hg1 hgA2 M
      have h03 : st.Extends st3 := SeedState.extends_trans h02 h23
      refine ⟨st3, h03, lt_of_lt_of_le hcard1 (Finset.card_le_card (h12.1.trans h23.1)),
        fun x hx ↦ ?_,
        fun _ ↦ ⟨by rw [hA3]; exact Finset.mem_insert_self _ _,
          fun _ ↦ ⟨fun a ha ↦ ?_, by omega⟩⟩,
        fun hne ↦ ?_⟩
      · rw [hA3, Finset.mem_insert, Finset.mem_insert, hA02] at hx
        rcases hx with rfl | rfl | hx
        · exact Or.inr (Or.inl rfl)
        · exact Or.inr (Or.inr rfl)
        · exact Or.inl hx
      · have hle : (st.S.filter fun y ↦ a⁻¹ • y ∈ st.S).card ≤ M :=
          Finset.card_filter_le _ _
        omega
      · obtain ⟨g, hg | hg⟩ := hsep2 hne
        · exact ⟨g, Or.inl ⟨h23.1 hg.1, h23.2.1 hg.2⟩⟩
        · exact ⟨g, Or.inr ⟨h23.1 hg.1, h23.2.1 hg.2⟩⟩

private theorem exists_rigidSeed (D : ActionData) : Nonempty D.RigidSeed := by
  classical
  have : Nonempty D.G := ⟨1⟩
  have : Nonempty (D.X × D.X) := inferInstance
  obtain ⟨eG, heG⟩ := exists_surjective_nat D.G
  obtain ⟨eP, heP⟩ := exists_surjective_nat (D.X × D.X)
  let init : D.SeedState := ⟨∅, ∅, ∅, Finset.disjoint_empty_left _, by simp, by simp⟩
  choose nxt hnxt_ext hnxt_card hnxt_Asub hnxt_g hnxt_sep using
    fun (n : ℕ) (st : D.SeedState) ↦ D.seedState_one_step st (eG n) (eP n)
  let seq : ℕ → D.SeedState := Nat.rec init nxt
  have hmono : ∀ m n, m ≤ n → (seq m).Extends (seq n) := by
    intro m n hmn
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hmn
    induction d with
    | zero => exact (seq m).extends_refl
    | succ d ih =>
      exact SeedState.extends_trans (ih (Nat.le_add_right m d)) (hnxt_ext (m + d) (seq (m + d)))
  have hcard_ge : ∀ n, n ≤ (seq n).S.card := by
    intro n
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih =>
      have h1 := hnxt_card n (seq n)
      change (seq n).S.card < (seq (n + 1)).S.card at h1
      omega
  let S : Set D.X := ⋃ n : ℕ, ((seq n).S : Set D.X)
  have hS_inf : S.Infinite := by
    intro hfin
    let n : ℕ := hfin.toFinset.card + 1
    have hsub : (seq n).S ⊆ hfin.toFinset := by
      intro x hx
      rw [Set.Finite.mem_toFinset]
      exact mem_iUnion.mpr ⟨n, hx⟩
    have hle := Finset.card_le_card hsub
    have := hcard_ge n
    omega
  have hS_disj_F : ∀ n, ∀ x ∈ (seq n).F, x ∉ S := by
    intro n x hxF hxS
    obtain ⟨m, hxm⟩ := mem_iUnion.mp hxS
    let k := max n m
    have hxkS : x ∈ (seq k).S := (hmono m k (le_max_right n m)).1 hxm
    have hxkF : x ∈ (seq k).F := (hmono n k (le_max_left n m)).2.1 hxF
    exact Finset.disjoint_left.mp (seq k).disj hxkS hxkF
  have hfreeze : ∀ n, ∀ a ∈ (seq n).A,
      (a • S) ∩ S = ((seq n).S.filter fun y ↦ a⁻¹ • y ∈ (seq n).S : Set D.X) := by
    intro n a ha
    ext y
    constructor
    · rintro ⟨⟨x, hxS, rfl⟩, haxS⟩
      obtain ⟨m₁, hx₁⟩ := mem_iUnion.mp hxS
      obtain ⟨m₂, hx₂⟩ := mem_iUnion.mp haxS
      let k := max n (max m₁ m₂)
      have h1 : x ∈ (seq k).S := (hmono m₁ k (le_trans (le_max_left _ _) (le_max_right _ _))).1 hx₁
      have h2 : a • x ∈ (seq k).S :=
        (hmono m₂ k (le_trans (le_max_right _ _) (le_max_right _ _))).1 hx₂
      have hnk := (hmono n k (le_max_left _ _)).2.2.2 a ha x h1 h2
      simp only [Finset.mem_coe, Finset.mem_filter, inv_smul_smul]
      exact ⟨hnk.2, hnk.1⟩
    · intro hy
      simp only [Finset.mem_coe, Finset.mem_filter] at hy
      exact ⟨⟨a⁻¹ • y, mem_iUnion.mpr ⟨n, hy.2⟩, smul_inv_smul a y⟩, mem_iUnion.mpr ⟨n, hy.1⟩⟩
  have hA_cov : ∀ g : D.G, g ≠ 1 → ∃ n, g ∈ (seq n).A := by
    intro g hg1
    obtain ⟨n, rfl⟩ := heG g
    exact ⟨n + 1, (hnxt_g n (seq n) hg1).1⟩
  have halmost : ∀ g : D.G, g ≠ 1 → ((g • S) ∩ S).Finite := by
    intro g hg1
    obtain ⟨n, hn⟩ := hA_cov g hg1
    rw [hfreeze n g hn]
    exact Finset.finite_toSet _
  have hinv_ncard : ∀ g : D.G, ((g⁻¹ • S) ∩ S).ncard = ((g • S) ∩ S).ncard := by
    intro g
    have himg : (fun x : D.X ↦ g • x) '' ((g⁻¹ • S) ∩ S) = (g • S) ∩ S := by
      ext y
      constructor
      · rintro ⟨x, ⟨⟨z, hzS, hzx⟩, hxS⟩, rfl⟩
        refine ⟨⟨x, hxS, rfl⟩, ?_⟩
        dsimp only at hzx ⊢
        rw [← hzx, smul_inv_smul]
        exact hzS
      · rintro ⟨⟨x, hxS, rfl⟩, hgxS⟩
        exact ⟨x, ⟨⟨g • x, hgxS, inv_smul_smul g x⟩, hxS⟩, rfl⟩
    rw [← himg, Set.ncard_image_of_injective _ (MulAction.injective g)]
  have hfirst : ∀ g : D.G, g ≠ 1 →
      ∃ n, g ∉ (seq n).A ∧ g ∈ (seq (n + 1)).A ∧ (g = eG n ∨ g = (eG n)⁻¹) := by
    intro g hg1
    let P : ℕ → Prop := fun n ↦ g ∈ (seq n).A
    have hex : ∃ n, P n := hA_cov g hg1
    let m := Nat.find hex
    have hm : g ∈ (seq m).A := Nat.find_spec hex
    cases hm0 : m with
    | zero =>
      rw [hm0] at hm
      simp only [Nat.rec_zero, Finset.notMem_empty, seq, init] at hm
    | succ k =>
      have hnot : g ∉ (seq k).A := Nat.find_min hex (by omega)
      have hin : g ∈ (seq (k + 1)).A := hm0 ▸ hm
      have hor := (hnxt_Asub k (seq k) g hin).resolve_left hnot
      exact ⟨k, hnot, hin, hor⟩
  have hncard_eq_card : ∀ n, ∀ a ∈ (seq n).A,
      ((a • S) ∩ S).ncard = ((seq n).S.filter fun y ↦ a⁻¹ • y ∈ (seq n).S).card := by
    intro n a ha
    rw [hfreeze n a ha, Set.ncard_coe_finset]
  have hinter_pos : ∀ g : D.G, g ≠ 1 → ((g • S) ∩ S).Nonempty := by
    intro g hg1
    obtain ⟨n, hnot, hin, hor⟩ := hfirst g hg1
    have hgn1 : eG n ≠ 1 := by
      rcases hor with rfl | rfl
      · exact hg1
      · exact inv_ne_one.mp hg1
    have hgnnot : eG n ∉ (seq n).A := by
      rcases hor with rfl | rfl
      · exact hnot
      · intro h; exact hnot ((seq n).symm _ h)
    have hpos := ((hnxt_g n (seq n) hgn1).2 hgnnot).2
    have hcard : 0 < ((g • S) ∩ S).ncard := by
      rcases hor with rfl | rfl
      · rw [hncard_eq_card (n + 1) _ hin]; exact hpos
      · rw [hinv_ncard (eG n),
          hncard_eq_card (n + 1) (eG n) (by simpa only [inv_inv] using (seq (n + 1)).symm _ hin)]
        exact hpos
    exact Set.nonempty_of_ncard_ne_zero (by omega)
  have hpair_inj : ∀ a b : D.G, a ≠ 1 → b ≠ 1 →
      ((a • S) ∩ S).ncard = ((b • S) ∩ S).ncard → b = a ∨ b = a⁻¹ := by
    intro a b ha1 hb1 heq
    obtain ⟨na, hna_not, hna_in, haor⟩ := hfirst a ha1
    obtain ⟨nb, hnb_not, hnb_in, hbor⟩ := hfirst b hb1
    by_cases hnab : na = nb
    · subst hnab
      rcases haor with rfl | rfl <;> rcases hbor with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exact Or.inr (inv_inv _).symm
      · exact Or.inl rfl
    · exfalso
      rcases lt_or_gt_of_ne hnab with hlt | hlt
      · have hain : a ∈ (seq nb).A := (hmono (na + 1) nb hlt).2.2.1 hna_in
        have hgn1 : eG nb ≠ 1 := by
          rcases hbor with rfl | rfl
          · exact hb1
          · exact inv_ne_one.mp hb1
        have hgnnot : eG nb ∉ (seq nb).A := by
          rcases hbor with rfl | rfl
          · exact hnb_not
          · intro h; exact hnb_not ((seq nb).symm _ h)
        have hlt_card := ((hnxt_g nb (seq nb) hgn1).2 hgnnot).1 a hain
        have hca := hncard_eq_card nb a hain
        have hcb : ((b • S) ∩ S).ncard =
            ((nxt nb (seq nb)).S.filter fun y ↦ (eG nb)⁻¹ • y ∈ (nxt nb (seq nb)).S).card := by
          rcases hbor with rfl | rfl
          · exact hncard_eq_card (nb + 1) _ hnb_in
          · rw [hinv_ncard (eG nb),
              hncard_eq_card (nb + 1) (eG nb)
                (by simpa only [inv_inv] using (seq (nb + 1)).symm _ hnb_in)]
        omega
      · have hbin : b ∈ (seq na).A := (hmono (nb + 1) na hlt).2.2.1 hnb_in
        have hgn1 : eG na ≠ 1 := by
          rcases haor with rfl | rfl
          · exact ha1
          · exact inv_ne_one.mp ha1
        have hgnnot : eG na ∉ (seq na).A := by
          rcases haor with rfl | rfl
          · exact hna_not
          · intro h; exact hna_not ((seq na).symm _ h)
        have hlt_card := ((hnxt_g na (seq na) hgn1).2 hgnnot).1 b hbin
        have hcb := hncard_eq_card na b hbin
        have hca : ((a • S) ∩ S).ncard =
            ((nxt na (seq na)).S.filter fun y ↦ (eG na)⁻¹ • y ∈ (nxt na (seq na)).S).card := by
          rcases haor with rfl | rfl
          · exact hncard_eq_card (na + 1) _ hna_in
          · rw [hinv_ncard (eG na),
              hncard_eq_card (na + 1) (eG na)
                (by simpa only [inv_inv] using (seq (na + 1)).symm _ hna_in)]
        omega
  have hsep : ∀ x y : D.X, (∀ g : D.G, x ∈ g • S ↔ y ∈ g • S) → x = y := by
    intro x y hxy
    by_contra hne
    obtain ⟨n, hn⟩ := heP (x, y)
    have hne' : (eP n).1 ≠ (eP n).2 := by rw [hn]; exact hne
    obtain ⟨g, ⟨hg1, hg2⟩ | ⟨hg1, hg2⟩⟩ := hnxt_sep n (seq n) hne'
    · rw [hn] at hg1 hg2
      have hx : x ∈ g⁻¹ • S := ⟨g • x, mem_iUnion.mpr ⟨n + 1, hg1⟩, inv_smul_smul g x⟩
      have hy : y ∈ g⁻¹ • S := (hxy g⁻¹).mp hx
      obtain ⟨s, hsS, hsy⟩ := hy
      have hgy : g • y = s := by rw [← hsy, smul_inv_smul]
      exact hS_disj_F (n + 1) (g • y) hg2 (hgy ▸ hsS)
    · rw [hn] at hg1 hg2
      have hy : y ∈ g⁻¹ • S := ⟨g • y, mem_iUnion.mpr ⟨n + 1, hg1⟩, inv_smul_smul g y⟩
      have hx : x ∈ g⁻¹ • S := (hxy g⁻¹).mpr hy
      obtain ⟨s, hsS, hsx⟩ := hx
      have hgx : g • x = s := by rw [← hsx, smul_inv_smul]
      exact hS_disj_F (n + 1) (g • x) hg2 (hgx ▸ hsS)
  exact ⟨⟨S, hS_inf, halmost, hinter_pos, hpair_inj, hsep⟩⟩

/-- Rigidity from block permutation: any bijection `f : D.X ≃ D.X` permuting `{g • R.S | g ∈ D.G}`
coincides with the action of a unique group element `g ∈ D.G`. -/
private theorem rigid_of_block_perm (D : ActionData) (R : D.RigidSeed) (f : D.X ≃ D.X)
    (hperm : ∀ g : D.G, ∃ h : D.G, f '' (g • R.S) = h • R.S) :
    ∃ c : D.G, ∀ x : D.X, f x = c • x := by
  choose σ hσ using hperm
  have hblock_inj : ∀ a b : D.G, a • R.S = b • R.S → a = b := by
    intro a b hab
    by_contra hne
    have hd : b⁻¹ * a ≠ 1 := by
      intro h
      exact hne (eq_of_inv_mul_eq_one h).symm
    have hfin : ((b⁻¹ * a) • R.S ∩ R.S).Finite := R.almost_disj _ hd
    have heq : (b⁻¹ * a) • R.S = R.S := by
      rw [mul_smul, hab, inv_smul_smul]
    rw [heq, inter_self] at hfin
    exact R.infinite hfin
  have hσ_diff : ∀ a b : D.G, (σ a)⁻¹ * σ b = a⁻¹ * b ∨ (σ a)⁻¹ * σ b = (a⁻¹ * b)⁻¹ := by
    intro a b
    by_cases hab : a = b
    · subst hab; left; simp only [inv_mul_cancel]
    · have hab1 : a⁻¹ * b ≠ 1 := by
        intro h; exact hab (eq_of_inv_mul_eq_one h)
      have hσab : σ a ≠ σ b := by
        intro h
        have h1 : f '' (a • R.S) = f '' (b • R.S) := by rw [hσ a, hσ b, h]
        exact hab (hblock_inj a b ((Set.image_eq_image f.injective).mp h1))
      have hσ1 : (σ a)⁻¹ * σ b ≠ 1 := by
        intro h; exact hσab (eq_of_inv_mul_eq_one h)
      have hcard_eq : (((σ a)⁻¹ * σ b) • R.S ∩ R.S).ncard = ((a⁻¹ * b) • R.S ∩ R.S).ncard := by
        have h1 : (σ a) • (((σ a)⁻¹ * σ b) • R.S ∩ R.S) = (σ b • R.S) ∩ (σ a • R.S) := by
          ext y
          simp only [mem_smul_set, mem_inter_iff]
          constructor
          · rintro ⟨x, ⟨hx1, hx2⟩, rfl⟩
            refine ⟨?_, ⟨x, hx2, rfl⟩⟩
            obtain ⟨z, hz, rfl⟩ := hx1
            rw [← mul_smul, mul_inv_cancel_left]
            exact ⟨z, hz, rfl⟩
          · rintro ⟨⟨z, hz, rfl⟩, ⟨x, hx, hxz⟩⟩
            refine ⟨x, ⟨⟨z, hz, ?_⟩, hx⟩, hxz⟩
            rw [mul_smul, ← hxz, inv_smul_smul]
        have h2 : a • ((a⁻¹ * b) • R.S ∩ R.S) = (b • R.S) ∩ (a • R.S) := by
          ext y
          simp only [mem_smul_set, mem_inter_iff]
          constructor
          · rintro ⟨x, ⟨hx1, hx2⟩, rfl⟩
            refine ⟨?_, ⟨x, hx2, rfl⟩⟩
            obtain ⟨z, hz, rfl⟩ := hx1
            rw [← mul_smul, mul_inv_cancel_left]
            exact ⟨z, hz, rfl⟩
          · rintro ⟨⟨z, hz, rfl⟩, ⟨x, hx, hxz⟩⟩
            refine ⟨x, ⟨⟨z, hz, ?_⟩, hx⟩, hxz⟩
            rw [mul_smul, ← hxz, inv_smul_smul]
        have h3 : f '' ((b • R.S) ∩ (a • R.S)) = (σ b • R.S) ∩ (σ a • R.S) := by
          rw [Set.image_inter f.injective, hσ b, hσ a]
        calc (((σ a)⁻¹ * σ b) • R.S ∩ R.S).ncard
            = ((σ a) • (((σ a)⁻¹ * σ b) • R.S ∩ R.S)).ncard :=
              (Set.ncard_image_of_injective _ (MulAction.injective (σ a))).symm
          _ = ((σ b • R.S) ∩ (σ a • R.S)).ncard := by rw [h1]
          _ = (f '' ((b • R.S) ∩ (a • R.S))).ncard := by rw [h3]
          _ = ((b • R.S) ∩ (a • R.S)).ncard := Set.ncard_image_of_injective _ f.injective
          _ = (a • ((a⁻¹ * b) • R.S ∩ R.S)).ncard := by rw [h2]
          _ = ((a⁻¹ * b) • R.S ∩ R.S).ncard :=
              Set.ncard_image_of_injective _ (MulAction.injective a)
      exact R.pair_inj (a⁻¹ * b) ((σ a)⁻¹ * σ b) hab1 hσ1 hcard_eq.symm
  have hσ_mul : ∀ g : D.G, σ g = σ 1 * g := left_mul_of_pair_size D.noInvAut hσ_diff
  refine ⟨σ 1, fun x ↦ R.sep (f x) (σ 1 • x) fun g ↦ ?_⟩
  have h1 : f x ∈ g • R.S ↔ x ∈ ((σ 1)⁻¹ * g) • R.S := by
    have h2 : f '' (((σ 1)⁻¹ * g) • R.S) = g • R.S := by
      rw [hσ ((σ 1)⁻¹ * g), hσ_mul, mul_inv_cancel_left]
    rw [← h2, f.injective.mem_set_image]
  have h3 : σ 1 • x ∈ g • R.S ↔ x ∈ ((σ 1)⁻¹ * g) • R.S := by
    constructor
    · rintro ⟨s, hs, h⟩
      refine ⟨s, hs, ?_⟩
      dsimp only at h ⊢
      rw [mul_smul, h, inv_smul_smul]
    · rintro ⟨s, hs, h⟩
      refine ⟨s, hs, ?_⟩
      dsimp only at h ⊢
      rw [← h, ← mul_smul, mul_inv_cancel_left]
  exact h1.trans h3.symm

/-! ### Part 2: `BlockNoncompact` (`COHG = 1`) -/

private structure BN (D : ActionData) (R : D.RigidSeed) where
  val : D.X

private theorem BN.ext' {R : D.RigidSeed} {x y : D.BN R} (h : x.val = y.val) : x = y := by
  cases x; cases y; simp_all only

private def BN.block (D : ActionData) {R : D.RigidSeed} (g : D.G) : Set (D.BN R) :=
  {x | x.val ∈ g • R.S}

private instance bnCountable (R : D.RigidSeed) : Countable (D.BN R) :=
  Function.Injective.countable (f := BN.val) fun _ _ h ↦ BN.ext' h

private instance bnInfinite (R : D.RigidSeed) : Infinite (D.BN R) :=
  Infinite.of_injective (fun x : D.X ↦ (⟨x⟩ : D.BN R)) fun _ _ h ↦ congrArg BN.val h

private instance bnTopology (R : D.RigidSeed) : TopologicalSpace (D.BN R) where
  IsOpen U := ∀ g : D.G, ∀ x ∈ U, x ∈ BN.block D (R := R) g → (BN.block D (R := R) g \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    rintro g x ⟨hx, hy⟩ hb
    rw [sdiff_inter]
    exact (hu g x hx hb).union (hv g x hy hb)
  isOpen_sUnion s hs := by
    rintro g x ⟨U, hU, hx⟩ hb
    exact (hs U hU g x hx hb).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hU))

private theorem bn_open_iff {R : D.RigidSeed} {U : Set (D.BN R)} :
    IsOpen U ↔ ∀ g : D.G, ∀ x ∈ U, x ∈ BN.block D (R := R) g →
      (BN.block D (R := R) g \ U).Finite := Iff.rfl

private theorem bn_block_inf (D : ActionData) (R : D.RigidSeed) (g : D.G) :
    (BN.block D (R := R) g).Infinite := by
  have himg : (fun x : D.X ↦ (⟨g • x⟩ : D.BN R)) '' R.S = BN.block D (R := R) g := by
    ext ⟨y⟩
    simp only [mem_image, BN.block, mem_ofPred_eq, mem_smul_set]
    constructor
    · rintro ⟨s, hs, h⟩; exact ⟨s, hs, congrArg BN.val h⟩
    · rintro ⟨s, hs, rfl⟩; exact ⟨s, hs, rfl⟩
  rw [← himg]
  exact R.infinite.image (Function.Injective.injOn fun a b h ↦
    MulAction.injective g (congrArg BN.val h))

private theorem bn_block_inter (D : ActionData) (R : D.RigidSeed) {g h : D.G} (hne : g ≠ h) :
    (BN.block D (R := R) g ∩ BN.block D (R := R) h).Finite := by
  have hd : h⁻¹ * g ≠ 1 := fun h1 ↦ hne (eq_of_inv_mul_eq_one h1).symm
  have hfin : ((h⁻¹ * g) • R.S ∩ R.S).Finite := R.almost_disj _ hd
  refine (hfin.image (fun x : D.X ↦ (⟨h • x⟩ : D.BN R))).subset ?_
  rintro ⟨y⟩ ⟨⟨s, hs, hgs⟩, ⟨t, ht, hht⟩⟩
  refine ⟨t, ⟨⟨s, hs, ?_⟩, ht⟩, BN.ext' hht⟩
  dsimp only at hgs hht ⊢
  rw [mul_smul, hgs, ← hht, inv_smul_smul]

private theorem bn_t1 (D : ActionData) (R : D.RigidSeed) : T1Space (D.BN R) where
  t1 x := by
    rw [← isOpen_compl_iff, bn_open_iff]
    intro g _ _ _
    rw [sdiff_compl]
    exact (finite_singleton x).subset inter_subset_right

private theorem bn_not_t2 (D : ActionData) (R : D.RigidSeed) : ¬ T2Space (D.BN R) := by
  intro h
  obtain ⟨a, ha, b, hb, hab⟩ := (D.bn_block_inf R 1).nontrivial
  obtain ⟨U, V, hu, hv, hau, hbv, hdisj⟩ := t2_separation hab
  apply D.bn_block_inf R 1
  refine ((hu 1 a hau ha).union (hv 1 b hbv hb)).subset fun x hx ↦ ?_
  by_cases hU : x ∈ U
  · exact Or.inr ⟨hx, fun hV ↦ disjoint_left.mp hdisj hU hV⟩
  · exact Or.inl ⟨hx, hU⟩

private theorem bn_connected (D : ActionData) (R : D.RigidSeed) : ConnectedSpace (D.BN R) := by
  have hpre : PreconnectedSpace (D.BN R) :=
    ⟨isPreconnected_iff_subset_of_disjoint_closed.mpr fun U V hUc hVc hcov hdisj ↦ by
      have hblock_sub : ∀ g : D.G, BN.block D (R := R) g ⊆ U ∨ BN.block D (R := R) g ⊆ V := by
        intro g
        by_contra h
        rw [not_or, not_subset, not_subset] at h
        obtain ⟨⟨x, hxg, hxU⟩, ⟨y, hyg, hyV⟩⟩ := h
        have hxVc : x ∈ Uᶜ := hxU
        have hyUc : y ∈ Vᶜ := hyV
        have hfin1 : (BN.block D (R := R) g \ Uᶜ).Finite := hUc.isOpen_compl g x hxVc hxg
        have hfin2 : (BN.block D (R := R) g \ Vᶜ).Finite := hVc.isOpen_compl g y hyUc hyg
        apply D.bn_block_inf R g
        refine (hfin1.union hfin2).subset fun z hz ↦ ?_
        rcases hcov (mem_univ z) with hzU | hzV
        · exact Or.inl ⟨hz, fun h' ↦ h' hzU⟩
        · exact Or.inr ⟨hz, fun h' ↦ h' hzV⟩
      have hcover : ∀ z : D.BN R, ∃ g : D.G, z ∈ BN.block D (R := R) g := by
        intro z
        obtain ⟨s, hs⟩ := R.infinite.nonempty
        obtain ⟨g, hg⟩ := D.transitive s z.val
        exact ⟨g, ⟨s, hs, hg⟩⟩
      rcases hblock_sub 1 with h1U | h1V
      · left
        intro z _
        obtain ⟨g, hzg⟩ := hcover z
        rcases hblock_sub g with hgU | hgV
        · exact hgU hzg
        · by_cases hg1 : g = 1
          · subst hg1; exact h1U hzg
          · obtain ⟨w, hw1, hwg⟩ := R.inter_nonempty g hg1
            have hwU : (⟨w⟩ : D.BN R) ∈ U := h1U (by simpa [BN.block] using hwg)
            have hwV : (⟨w⟩ : D.BN R) ∈ V := hgV hw1
            exact (hdisj.subset ⟨trivial, hwU, hwV⟩).elim
      · right
        intro z _
        obtain ⟨g, hzg⟩ := hcover z
        rcases hblock_sub g with hgU | hgV
        · by_cases hg1 : g = 1
          · subst hg1; exact h1V hzg
          · obtain ⟨w, hw1, hwg⟩ := R.inter_nonempty g hg1
            have hwV : (⟨w⟩ : D.BN R) ∈ V := h1V (by simpa [BN.block] using hwg)
            have hwU : (⟨w⟩ : D.BN R) ∈ U := hgU hw1
            exact (hdisj.subset ⟨trivial, hwU, hwV⟩).elim
        · exact hgV hzg⟩
  exact @ConnectedSpace.mk _ _ hpre inferInstance

private def bnAct (D : ActionData) (R : D.RigidSeed) (g : D.G) : D.BN R ≃ₜ D.BN R where
  toFun x := ⟨g • x.val⟩
  invFun x := ⟨g⁻¹ • x.val⟩
  left_inv x := BN.ext' (inv_smul_smul g x.val)
  right_inv x := BN.ext' (smul_inv_smul g x.val)
  continuous_toFun := by
    rw [continuous_def]
    intro U hU a x hx ha
    have hinj : Injective (fun z : D.BN R ↦ (⟨g • z.val⟩ : D.BN R)) :=
      fun _ _ h ↦ BN.ext' (MulAction.injective g (congrArg BN.val h))
    have hmaps : MapsTo (fun z : D.BN R ↦ (⟨g • z.val⟩ : D.BN R))
        (BN.block D (R := R) a) (BN.block D (R := R) (g * a)) := by
      rintro z ⟨s, hs, h⟩
      refine ⟨s, hs, ?_⟩
      dsimp only at h ⊢
      rw [mul_smul, h]
    exact ((hU (g * a) ⟨g • x.val⟩ hx (hmaps ha)).preimage hinj.injOn).subset
      fun y hy ↦ ⟨hmaps hy.1, hy.2⟩
  continuous_invFun := by
    rw [continuous_def]
    intro U hU a x hx ha
    have hinj : Injective (fun z : D.BN R ↦ (⟨g⁻¹ • z.val⟩ : D.BN R)) :=
      fun _ _ h ↦ BN.ext' (MulAction.injective g⁻¹ (congrArg BN.val h))
    have hmaps : MapsTo (fun z : D.BN R ↦ (⟨g⁻¹ • z.val⟩ : D.BN R))
        (BN.block D (R := R) a) (BN.block D (R := R) (g⁻¹ * a)) := by
      rintro z ⟨s, hs, h⟩
      refine ⟨s, hs, ?_⟩
      dsimp only at h ⊢
      rw [mul_smul, h]
    exact ((hU (g⁻¹ * a) ⟨g⁻¹ • x.val⟩ hx (hmaps ha)).preimage hinj.injOn).subset
      fun y hy ↦ ⟨hmaps hy.1, hy.2⟩

private theorem bn_closed_of_fin_trace (D : ActionData) {R : D.RigidSeed} {T : Set (D.BN R)}
    (ht : ∀ g : D.G, (BN.block D (R := R) g ∩ T).Finite) : IsClosed T := by
  rw [← isOpen_compl_iff, bn_open_iff]
  intro g _ _ _
  rw [sdiff_compl]
  exact ht g

private theorem bn_finite_trace (D : ActionData) {R : D.RigidSeed} {A T : Set (D.BN R)}
    (hA : IsCompact A) (ht : ∀ g : D.G, (BN.block D (R := R) g ∩ T).Finite) : (A ∩ T).Finite := by
  apply (hA.inter_right (D.bn_closed_of_fin_trace ht)).finite
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro y hy
  refine ⟨(T \ {y})ᶜ, (D.bn_closed_of_fin_trace fun g ↦
    (ht g).subset (inter_subset_inter_right _ sdiff_subset)).isOpen_compl, ?_⟩
  ext x
  exact ⟨fun hx ↦ by_contra fun hn ↦ hx.1 ⟨hx.2.2, hn⟩, by
    rintro rfl; exact ⟨fun h ↦ h.2 rfl, hy⟩⟩

private theorem bn_block_closed (D : ActionData) (R : D.RigidSeed) (g : D.G) :
    IsClosed (BN.block D (R := R) g) := by
  rw [← isOpen_compl_iff, bn_open_iff]
  intro h x hx hxh
  have hne : h ≠ g := fun heq ↦ hx (heq ▸ hxh)
  rw [sdiff_compl]
  exact D.bn_block_inter R hne

private theorem bn_block_irred (D : ActionData) (R : D.RigidSeed) (g : D.G) :
    IsPreirreducible (BN.block D (R := R) g) := by
  rintro U V hu hv ⟨x, hxg, hxU⟩ ⟨y, hyg, hyV⟩
  have hfin1 := hu g x hxU hxg
  have hfin2 := hv g y hyV hyg
  have hinf : (BN.block D (R := R) g \ ((BN.block D (R := R) g \ U) ∪
      (BN.block D (R := R) g \ V))).Infinite :=
    (D.bn_block_inf R g).sdiff (hfin1.union hfin2)
  obtain ⟨z, hzg, hznot⟩ := hinf.nonempty
  rw [mem_union, not_or] at hznot
  have hzU : z ∈ U := by by_contra h; exact hznot.1 ⟨hzg, h⟩
  have hzV : z ∈ V := by by_contra h; exact hznot.2 ⟨hzg, h⟩
  exact ⟨z, hzg, hzU, hzV⟩

private theorem bn_block_compact (D : ActionData) (R : D.RigidSeed) (g : D.G) :
    IsCompact (BN.block D (R := R) g) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U hUo hcov
  obtain ⟨x, hxg⟩ := (D.bn_block_inf R g).nonempty
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hxg)
  have hfin : (BN.block D (R := R) g \ U i₀).Finite := hUo i₀ g x hi₀ hxg
  have hsub : BN.block D (R := R) g \ U i₀ ⊆ ⋃ i, U i := sdiff_subset.trans hcov
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo hsub
  refine ⟨insert i₀ t, fun y hy ↦ ?_⟩
  by_cases hy0 : y ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hy0⟩
  · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨hy, hy0⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

private theorem bn_compact_small (D : ActionData) (R : D.RigidSeed) {A : Set (D.BN R)}
    (hA : IsCompact A) : ∃ I : Finset D.G, (A \ ⋃ g ∈ I, BN.block D (R := R) g).Finite := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D.G
  by_contra! h
  have step (n : ℕ) : ∃ x ∈ A, ∀ g : D.G, e g ≤ n → x ∉ BN.block D (R := R) g := by
    let I : Finset D.G := ((finite_Iic n).preimage he.injOn).toFinset
    have hinf : (A \ ⋃ g ∈ I, BN.block D (R := R) g).Infinite := h I
    obtain ⟨x, hxA, hxnot⟩ := hinf.nonempty
    refine ⟨x, hxA, fun g hg hxb ↦ hxnot ?_⟩
    exact mem_iUnion₂.mpr ⟨g, (Set.Finite.mem_toFinset _).mpr hg, hxb⟩
  choose p hp havoid using step
  have ht : ∀ g : D.G, (BN.block D (R := R) g ∩ range p).Finite := by
    intro g
    refine ((finite_Iio (e g)).image p).subset ?_
    rintro _ ⟨hxb, n, rfl⟩
    exact ⟨n, lt_of_not_ge fun hn ↦ havoid n g hn hxb, rfl⟩
  have hfin : (range p).Finite := (D.bn_finite_trace hA ht).subset
    (by rintro _ ⟨n, rfl⟩; exact ⟨hp n, mem_range_self n⟩)
  obtain ⟨s, hs⟩ := R.infinite.nonempty
  choose pickG hpickG using fun x : D.X ↦ D.transitive s x
  let j : D.BN R → D.G := fun z ↦ pickG z.val
  obtain ⟨n, hn⟩ := (hfin.image (e ∘ j)).bddAbove
  have hle : e (j (p n)) ≤ n := hn (mem_image_of_mem (e ∘ j) (mem_range_self n))
  exact havoid n (j (p n)) hle ⟨s, hs, hpickG (p n).val⟩

private theorem bn_homeo_eq_action (D : ActionData) (R : D.RigidSeed) (e : D.BN R ≃ₜ D.BN R) :
    ∃ c : D.G, ∀ x : D.BN R, e x = ⟨c • x.val⟩ := by
  have hmap_sub : ∀ (f : D.BN R ≃ₜ D.BN R) (g : D.G),
      ∃ h : D.G, f '' BN.block D (R := R) g ⊆ BN.block D (R := R) h := by
    intro f g
    have hcomp : IsCompact (f '' BN.block D (R := R) g) :=
      (D.bn_block_compact R g).image f.continuous
    have hirred : IsPreirreducible (f '' BN.block D (R := R) g) :=
      (D.bn_block_irred R g).image f f.continuous.continuousOn
    have hinf : (f '' BN.block D (R := R) g).Infinite :=
      (D.bn_block_inf R g).image f.injective.injOn
    obtain ⟨I, hI⟩ := D.bn_compact_small R hcomp
    let F : Set (D.BN R) := f '' BN.block D (R := R) g \ ⋃ h ∈ I, BN.block D (R := R) h
    have hcov : f '' BN.block D (R := R) g ⊆ F ∪ ⋃ h ∈ I, BN.block D (R := R) h := by
      intro y hy
      by_cases hm : y ∈ ⋃ h ∈ I, BN.block D (R := R) h
      · exact Or.inr hm
      · exact Or.inl ⟨hy, hm⟩
    have := D.bn_t1 R
    have hFc : IsClosed F := hI.isClosed
    have hUc : IsClosed (⋃ h ∈ I, BN.block D (R := R) h) :=
      I.finite_toSet.isClosed_biUnion fun h _ ↦ D.bn_block_closed R h
    have hirred_union : ∀ {C₁ C₂ : Set (D.BN R)}, IsClosed C₁ → IsClosed C₂ →
        f '' BN.block D (R := R) g ⊆ C₁ ∪ C₂ →
        f '' BN.block D (R := R) g ⊆ C₁ ∨ f '' BN.block D (R := R) g ⊆ C₂ := by
      intro C₁ C₂ h1 h2 hcov'
      by_contra hnot
      rw [not_or, not_subset, not_subset] at hnot
      obtain ⟨⟨x, hx, hx1⟩, ⟨y, hy, hy2⟩⟩ := hnot
      obtain ⟨z, hz, hz1, hz2⟩ := hirred C₁ᶜ C₂ᶜ h1.isOpen_compl h2.isOpen_compl
        ⟨x, hx, hx1⟩ ⟨y, hy, hy2⟩
      exact (hcov' hz).elim hz1 hz2
    rcases hirred_union hFc hUc hcov with hsubF | hsubU
    · exact (hinf (hI.subset hsubF)).elim
    · have hrec : ∀ J : Finset D.G,
          f '' BN.block D (R := R) g ⊆ ⋃ h ∈ J, BN.block D (R := R) h →
          ∃ h ∈ J, f '' BN.block D (R := R) g ⊆ BN.block D (R := R) h := by
        intro J
        classical
        induction J using Finset.induction_on with
        | empty =>
          intro hem
          simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, subset_empty_iff] at hem
          exact (hinf (by rw [hem]; exact finite_empty)).elim
        | insert a s ha ih =>
          intro hcovJ
          have heq : (⋃ h ∈ insert a s, BN.block D (R := R) h) =
              BN.block D (R := R) a ∪ ⋃ h ∈ s, BN.block D (R := R) h := by
            ext z; simp only [Finset.mem_insert, iUnion_iUnion_eq_or_left, mem_union, mem_iUnion,
                exists_prop]
          rw [heq] at hcovJ
          have hc1 : IsClosed (BN.block D (R := R) a) := D.bn_block_closed R a
          have hc2 : IsClosed (⋃ h ∈ s, BN.block D (R := R) h) :=
            s.finite_toSet.isClosed_biUnion fun h _ ↦ D.bn_block_closed R h
          rcases hirred_union hc1 hc2 hcovJ with h1 | h2
          · exact ⟨a, Finset.mem_insert_self _ _, h1⟩
          · obtain ⟨h, hh, hsub⟩ := ih h2
            exact ⟨h, Finset.mem_insert_of_mem hh, hsub⟩
      obtain ⟨h, _, hsub⟩ := hrec I hsubU
      exact ⟨h, hsub⟩
  have hperm : ∀ g : D.G, ∃ h : D.G,
      (fun x : D.X ↦ (e ⟨x⟩).val) '' (g • R.S) = h • R.S := by
    intro g
    obtain ⟨h, h1⟩ := hmap_sub e g
    obtain ⟨k, h2⟩ := hmap_sub e.symm h
    have hgk : BN.block D (R := R) g ⊆ BN.block D (R := R) k := by
      intro z hz
      have hz' : e.symm (e z) ∈ BN.block D (R := R) k := h2 ⟨e z, h1 ⟨z, hz, rfl⟩, rfl⟩
      rwa [e.symm_apply_apply] at hz'
    have heqgk : g = k := by
      by_contra hne
      have hfin := D.bn_block_inter R hne
      exact D.bn_block_inf R g (hfin.subset fun z hz ↦ ⟨hz, hgk hz⟩)
    subst heqgk
    have hblock_eq : e '' BN.block D (R := R) g = BN.block D (R := R) h := by
      apply Subset.antisymm h1
      intro y hy
      refine ⟨e.symm y, h2 ⟨y, hy, rfl⟩, e.apply_symm_apply y⟩
    refine ⟨h, ?_⟩
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact hblock_eq.subset ⟨⟨x⟩, hx, rfl⟩
    · intro hy
      obtain ⟨⟨x⟩, hx, hxy⟩ := hblock_eq.symm.subset hy
      exact ⟨x, hx, congrArg BN.val hxy⟩
  let feq : D.X ≃ D.X :=
    { toFun := fun x ↦ (e ⟨x⟩).val
      invFun := fun x ↦ (e.symm ⟨x⟩).val
      left_inv := fun x ↦ congrArg BN.val (e.symm_apply_apply ⟨x⟩)
      right_inv := fun x ↦ congrArg BN.val (e.apply_symm_apply ⟨x⟩) }
  obtain ⟨c, hc⟩ := D.rigid_of_block_perm R feq hperm
  exact ⟨c, fun ⟨x⟩ ↦ BN.ext' (hc x)⟩

private theorem bn_exists_transversal (D : ActionData) (R : D.RigidSeed) (avoid : Finset (D.BN R)) :
    ∃ T : Set (D.BN R), T.Infinite ∧ (∀ x ∈ avoid, x ∉ T) ∧
      (BN.block D (R := R) 1 ∩ T = ∅) ∧
      (∀ g : D.G, (BN.block D (R := R) g ∩ T).Finite) ∧
      (∀ g : D.G, g ≠ 1 → (BN.block D (R := R) g ∩ T).Nonempty) ∧
      (∀ g : D.G, g ≠ 1 → ∃ t ∈ T, g • t.val ≠ t.val) := by
  classical
  have : Infinite D.G := D.infinite_G
  have : Infinite {g : D.G // g ≠ 1} :=
    Set.infinite_coe_iff.mpr (by
      simpa [Set.sdiff_eq, Set.compl_singleton_eq] using
        (infinite_univ (α := D.G)).sdiff (finite_singleton (1 : D.G)))
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := {g : D.G // g ≠ 1})
  have step (n : ℕ) : ∃ t : D.BN R,
      t ∈ BN.block D (R := R) (e n).val ∧
      t ∉ avoid ∧
      t ∉ BN.block D (R := R) 1 ∧
      (∀ k < n, t ∉ BN.block D (R := R) (e k).val) ∧
      (e n).val • t.val ≠ t.val := by
    let g := (e n).val
    have hg1 : g ≠ 1 := (e n).property
    have hfix : (BN.block D (R := R) g ∩ {t : D.BN R | g • t.val = t.val}).Finite := by
      have hsub : (BN.block D (R := R) g ∩ {t : D.BN R | g • t.val = t.val}) ⊆
          (fun x : D.X ↦ (⟨x⟩ : D.BN R)) '' ((g • R.S) ∩ R.S) := by
        rintro ⟨x⟩ ⟨hxg, hfx⟩
        refine ⟨x, ⟨hxg, ?_⟩, rfl⟩
        obtain ⟨s, hs, hgs⟩ := hxg
        have : s = x := MulAction.injective g (hgs.trans hfx.symm)
        exact this ▸ hs
      exact ((R.almost_disj g hg1).image _).subset hsub
    have h1 : (BN.block D (R := R) g ∩ (avoid : Set (D.BN R))).Finite :=
      avoid.finite_toSet.subset inter_subset_right
    have h2 : (BN.block D (R := R) g ∩ BN.block D (R := R) 1).Finite :=
      D.bn_block_inter R hg1
    have h3 : (BN.block D (R := R) g ∩
        ⋃ k ∈ Finset.range n, BN.block D (R := R) (e k).val).Finite := by
      rw [inter_iUnion₂]
      exact (Finset.finite_toSet _).biUnion fun k hk ↦
        D.bn_block_inter R fun heq ↦
          (Finset.mem_range.mp hk).ne (e.injective (Subtype.ext heq.symm))
    have hbad : (BN.block D (R := R) g ∩
        ((avoid : Set (D.BN R)) ∪ BN.block D (R := R) 1 ∪
          (⋃ k ∈ Finset.range n, BN.block D (R := R) (e k).val) ∪
          {t : D.BN R | g • t.val = t.val})).Finite := by
      refine (((h1.union h2).union h3).union hfix).subset fun z hz ↦ ?_
      rcases hz.2 with ((h | h) | h) | h
      · exact Or.inl (Or.inl (Or.inl ⟨hz.1, h⟩))
      · exact Or.inl (Or.inl (Or.inr ⟨hz.1, h⟩))
      · exact Or.inl (Or.inr ⟨hz.1, h⟩)
      · exact Or.inr ⟨hz.1, h⟩
    have hinf := (D.bn_block_inf R g).sdiff hbad
    obtain ⟨t, htg, htnot⟩ := hinf.nonempty
    refine ⟨t, htg,
      fun h ↦ htnot ⟨htg, Or.inl (Or.inl (Or.inl h))⟩,
      fun h ↦ htnot ⟨htg, Or.inl (Or.inl (Or.inr h))⟩,
      fun k hk h ↦ htnot ⟨htg, Or.inl (Or.inr (mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr hk, h⟩))⟩,
      fun h ↦ htnot ⟨htg, Or.inr h⟩⟩
  choose t ht_mem ht_av ht_not1 ht_prev ht_move using step
  have htinj : Injective t := by
    intro i j hij
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact ht_prev j i h (hij ▸ ht_mem i)
    · exact ht_prev i j h (hij.symm ▸ ht_mem j)
  refine ⟨range t, infinite_range_of_injective htinj,
    fun x hx ⟨n, hn⟩ ↦ ht_av n (hn.symm ▸ hx),
    eq_empty_iff_forall_notMem.mpr (by rintro _ ⟨h1, n, rfl⟩; exact ht_not1 n h1),
    fun g ↦ ?_,
    fun g hg1 ↦ ?_,
    fun g hg1 ↦ ?_⟩
  · by_cases hg1 : g = 1
    · subst hg1
      have : BN.block D (R := R) 1 ∩ range t = ∅ :=
        eq_empty_iff_forall_notMem.mpr (by rintro _ ⟨h1, n, rfl⟩; exact ht_not1 n h1)
      rw [this]; exact finite_empty
    · obtain ⟨m, hm⟩ := e.surjective ⟨g, hg1⟩
      refine ((finite_Iic m).image t).subset ?_
      rintro _ ⟨hgb, n, rfl⟩
      refine ⟨n, ?_, rfl⟩
      by_contra hgt
      have hlt : m < n := lt_of_not_ge hgt
      exact ht_prev n m hlt (by simpa only [ne_eq, hm] using hgb)
  · obtain ⟨m, hm⟩ := e.surjective ⟨g, hg1⟩
    exact ⟨t m, by simpa only [ne_eq, hm] using ht_mem m, mem_range_self m⟩
  · obtain ⟨m, hm⟩ := e.surjective ⟨g, hg1⟩
    exact ⟨t m, mem_range_self m, by simpa only [ne_eq, hm] using ht_move m⟩

private theorem bn_not_compact (D : ActionData) (R : D.RigidSeed) : ¬ CompactSpace (D.BN R) := by
  intro hc
  obtain ⟨T, hTinf, _, _, hTfin, _, _⟩ := D.bn_exists_transversal R ∅
  have hfin := D.bn_finite_trace isCompact_univ hTfin
  exact hTinf (hfin.subset fun _ h ↦ ⟨trivial, h⟩)

private theorem bn_compactOpenHomeoGroup (D : ActionData) (R : D.RigidSeed) :
    CompactOpenHomeoGroup (D.BN R) := by
  let : TopologicalSpace (D.BN R ≃ₜ D.BN R) := compactOpenHomeoTopology (D.BN R)
  have hdisc : DiscreteTopology (D.BN R ≃ₜ D.BN R) := by
    rw [discreteTopology_iff_isOpen_singleton]
    obtain ⟨T, _, _, hT1, hTfin, hTmeet, _⟩ := D.bn_exists_transversal R ∅
    have hTc : IsOpen Tᶜ := (D.bn_closed_of_fin_trace hTfin).isOpen_compl
    have hK : IsCompact (BN.block D (R := R) 1) := D.bn_block_compact R 1
    have hopen1 : IsOpen ({Homeomorph.refl (D.BN R)} : Set (D.BN R ≃ₜ D.BN R)) := by
      let W : Set C(D.BN R, D.BN R) := {f | MapsTo f (BN.block D (R := R) 1) Tᶜ}
      have hWo : IsOpen W := ContinuousMap.isOpen_setOfPred_mapsTo hK hTc
      have heq : (Homeomorph.toContinuousMap ⁻¹' W : Set (D.BN R ≃ₜ D.BN R)) =
          {Homeomorph.refl (D.BN R)} := by
        ext e
        simp only [mem_preimage, W, mem_ofPred_eq, mem_singleton_iff]
        constructor
        · intro hmap
          obtain ⟨g, hg⟩ := D.bn_homeo_eq_action R e
          by_cases hg1 : g = 1
          · subst hg1
            exact Homeomorph.ext fun x ↦ (hg x).trans (BN.ext' (one_smul D.G x.val))
          · exfalso
            obtain ⟨y, hyb, hyT⟩ := hTmeet g hg1
            obtain ⟨s, hs, hgs⟩ := hyb
            have hx1 : (⟨s⟩ : D.BN R) ∈ BN.block D (R := R) 1 := by
              change s ∈ (1 : D.G) • R.S; simpa only [one_smul] using hs
            have hey : e ⟨s⟩ = y := (hg ⟨s⟩).trans (BN.ext' hgs)
            exact (hmap hx1) (hey.symm ▸ hyT)
        · rintro rfl y hy hyT
          exact (hT1.subset ⟨hy, hyT⟩).elim
      rw [← heq]
      exact hWo.preimage continuous_induced_dom
    intro f
    have hcont : Continuous (fun e : D.BN R ≃ₜ D.BN R ↦ e.trans f.symm) := by
      rw [continuous_induced_rng]
      change Continuous (fun e : D.BN R ≃ₜ D.BN R ↦
        f.symm.toContinuousMap.comp e.toContinuousMap)
      exact (ContinuousMap.continuous_postcomp f.symm.toContinuousMap).comp continuous_induced_dom
    have heq : ({f} : Set (D.BN R ≃ₜ D.BN R)) =
        (fun e : D.BN R ≃ₜ D.BN R ↦ e.trans f.symm) ⁻¹' {Homeomorph.refl (D.BN R)} := by
      ext e
      simp only [mem_singleton_iff, mem_preimage]
      constructor
      · rintro rfl; exact Homeomorph.ext fun x ↦ Homeomorph.symm_apply_apply e x
      · intro h
        exact Homeomorph.ext fun x ↦ f.symm.injective
          ((congrArg (fun k : D.BN R ≃ₜ D.BN R ↦ k x) h).trans
            (Homeomorph.symm_apply_apply f x).symm)
    rw [heq]
    exact hopen1.preimage hcont
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

private theorem bn_not_slh (D : ActionData) (R : D.RigidSeed) :
    ¬ StronglyLocallyHomogeneousSpace (D.BN R) := by
  intro hslh
  have ⟨x₀⟩ : Nonempty (D.BN R) := inferInstance
  obtain ⟨T, _, hTav, _, hTfin, _, hTmove⟩ := D.bn_exists_transversal R {x₀}
  have hTc : IsOpen Tᶜ := (D.bn_closed_of_fin_trace hTfin).isOpen_compl
  have hx0 : x₀ ∈ Tᶜ := hTav x₀ (Finset.mem_singleton_self x₀)
  obtain ⟨U, hUo, hx0U, hUsub, hmove⟩ := hslh.out x₀ Tᶜ hTc hx0
  obtain ⟨s, hs⟩ := R.infinite.nonempty
  obtain ⟨g₀, hg₀⟩ := D.transitive s x₀.val
  have hx0b : x₀ ∈ BN.block D (R := R) g₀ := ⟨s, hs, hg₀⟩
  have hUinf : U.Infinite := by
    have hfin := hUo g₀ x₀ hx0U hx0b
    have hinf := (D.bn_block_inf R g₀).sdiff hfin
    exact hinf.mono fun z hz ↦ by by_contra hn; exact hz.2 ⟨hz.1, hn⟩
  obtain ⟨y, hyU, hyne⟩ := (hUinf.sdiff (finite_singleton x₀)).nonempty
  obtain ⟨e, hex, hfix⟩ := hmove x₀ hx0U y hyU
  obtain ⟨g, hg⟩ := D.bn_homeo_eq_action R e
  have hg1 : g = 1 := by
    by_contra hne
    obtain ⟨t, htT, hgt⟩ := hTmove g hne
    have htnotU : t ∉ U := fun h ↦ hUsub h htT
    have hft : e t = t := hfix t htnotU
    exact hgt (congrArg BN.val ((hg t).symm.trans hft))
  subst hg1
  have : y = x₀ := hex.symm.trans ((hg x₀).trans (BN.ext' (one_smul D.G x₀.val)))
  exact hyne this

private theorem bn_not_cdh (D : ActionData) (R : D.RigidSeed) :
    ¬ CountableDenseHomogeneousSpace (D.BN R) := by
  classical
  intro hcdh
  have := D.bn_t1 R
  have ⟨x₀⟩ : Nonempty (D.BN R) := inferInstance
  have hnoiso : ∀ x : D.BN R, ¬ IsOpen ({x} : Set (D.BN R)) := by
    intro x ho
    obtain ⟨s, hs⟩ := R.infinite.nonempty
    obtain ⟨g, hg⟩ := D.transitive s x.val
    have hfin := ho g x rfl ⟨s, hs, hg⟩
    exact D.bn_block_inf R g ((hfin.union (finite_singleton x)).subset fun z hz ↦
      if hzx : z = x then Or.inr hzx else Or.inl ⟨hz, hzx⟩)
  have hdense : Dense ({x₀}ᶜ : Set (D.BN R)) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨y, hyU⟩
    by_cases hsub : U ⊆ {x₀}
    · have heq : U = {x₀} := Subset.antisymm hsub (singleton_subset_iff.mpr (hsub hyU ▸ hyU))
      exact (hnoiso x₀ (heq ▸ hUo)).elim
    · obtain ⟨z, hzU, hzne⟩ := not_subset.mp hsub
      exact ⟨z, hzU, hzne⟩
  obtain ⟨e, he⟩ := hcdh.out univ {x₀}ᶜ (to_countable _) dense_univ (to_countable _) hdense
  rw [image_univ, e.surjective.range_eq] at he
  have : x₀ ∈ ({x₀}ᶜ : Set (D.BN R)) := he ▸ trivial
  exact this rfl

/-! ### Part 3: `BlockUltrafilter` (`COHG = 0`) -/

private structure BU (D : ActionData) (R : D.RigidSeed) where
  val : D.X

private theorem BU.ext' {R : D.RigidSeed} {x y : D.BU R} (h : x.val = y.val) : x = y := by
  cases x; cases y; simp_all only

private def BU.block (D : ActionData) {R : D.RigidSeed} (g : D.G) : Set (D.BU R) :=
  {x | x.val ∈ g • R.S}

private def BU.freeU (D : ActionData) (R : D.RigidSeed) : Ultrafilter R.S :=
  have : Infinite R.S := R.infinite.to_subtype
  Ultrafilter.of cofinite

private def BU.trace (D : ActionData) {R : D.RigidSeed} (g : D.G) (U : Set (D.BU R)) : Set R.S :=
  {s | (⟨g • s.val⟩ : D.BU R) ∈ U}

private instance buCountable (R : D.RigidSeed) : Countable (D.BU R) :=
  Function.Injective.countable (f := BU.val) fun _ _ h ↦ BU.ext' h

private instance buInfinite (R : D.RigidSeed) : Infinite (D.BU R) :=
  Infinite.of_injective (fun x : D.X ↦ (⟨x⟩ : D.BU R)) fun _ _ h ↦ congrArg BU.val h

private instance buTopology (R : D.RigidSeed) : TopologicalSpace (D.BU R) where
  IsOpen U :=
    (U.Nonempty → ∀ᶠ g in cofinite, BU.trace D (R := R) g U ∈ BU.freeU D R) ∧
    ∀ g : D.G, ∀ x ∈ U, x ∈ BU.block D (R := R) g → BU.trace D (R := R) g U ∈ BU.freeU D R
  isOpen_univ := ⟨fun _ ↦ Eventually.of_forall fun _ ↦ univ_mem, fun _ _ _ _ ↦ univ_mem⟩
  isOpen_inter U V hu hv := by
    refine ⟨?_, fun g x ⟨hx, hy⟩ hb ↦ inter_mem (hu.2 g x hx hb) (hv.2 g x hy hb)⟩
    rintro ⟨x, hx, hy⟩
    filter_upwards [hu.1 ⟨x, hx⟩, hv.1 ⟨x, hy⟩] with g hg1 hg2
    exact inter_mem hg1 hg2
  isOpen_sUnion s hs := by
    refine ⟨?_, fun g x ⟨U, hU, hx⟩ hb ↦
      mem_of_superset ((hs U hU).2 g x hx hb) fun _ hy ↦ subset_sUnion_of_mem hU hy⟩
    rintro ⟨x, U, hU, hx⟩
    filter_upwards [(hs U hU).1 ⟨x, hx⟩] with g hg
    exact mem_of_superset hg fun _ hy ↦ subset_sUnion_of_mem hU hy

private theorem bu_open_iff {R : D.RigidSeed} {U : Set (D.BU R)} :
    IsOpen U ↔
      (U.Nonempty → ∀ᶠ g in cofinite, BU.trace D (R := R) g U ∈ BU.freeU D R) ∧
      ∀ g : D.G, ∀ x ∈ U, x ∈ BU.block D (R := R) g → BU.trace D (R := R) g U ∈ BU.freeU D R :=
  Iff.rfl

private theorem bu_avoid_finite (D : ActionData) (R : D.RigidSeed) (g : D.G) {A : Set (D.BU R)}
    (hfin : (BU.trace D (R := R) g A).Finite) : BU.trace D (R := R) g Aᶜ ∈ BU.freeU D R := by
  have : Infinite R.S := R.infinite.to_subtype
  exact Ultrafilter.of_le cofinite (show (BU.trace D (R := R) g A)ᶜ ∈ cofinite by simpa)

private theorem bu_sparse (D : ActionData) (R : D.RigidSeed) {A : Set (D.BU R)}
    (h : ∀ g : D.G, BU.trace D (R := R) g Aᶜ ∈ BU.freeU D R) : IsClosed A ∧ IsDiscrete A := by
  have ho : ∀ {B : Set (D.BU R)}, B ⊆ A → IsOpen Bᶜ := by
    intro B hBA
    have hal : ∀ g : D.G, BU.trace D (R := R) g Bᶜ ∈ BU.freeU D R := fun g ↦
      mem_of_superset (h g) fun _ hs ↦ compl_subset_compl.mpr hBA hs
    exact ⟨fun _ ↦ Eventually.of_forall hal, fun g _ _ _ ↦ hal g⟩
  refine ⟨isOpen_compl_iff.mp (ho Subset.rfl), isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  intro x hx
  refine ⟨(A \ {x})ᶜ, ho sdiff_subset, ?_⟩
  ext y
  exact ⟨fun hy ↦ by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩, by
    rintro rfl; exact ⟨fun h ↦ h.2 rfl, hx⟩⟩

private theorem bu_t1 (D : ActionData) (R : D.RigidSeed) : T1Space (D.BU R) where
  t1 x := by
    refine (D.bu_sparse R (A := {x}) fun g ↦ D.bu_avoid_finite R g ?_).1
    have hinj : Injective (fun s : R.S ↦ (⟨g • s.val⟩ : D.BU R)) :=
      fun _ _ h ↦ Subtype.ext (MulAction.injective g (congrArg BU.val h))
    exact (finite_singleton x).preimage hinj.injOn

private theorem bu_irreducible (D : ActionData) (R : D.RigidSeed) : IrreducibleSpace (D.BU R) where
  isPreirreducible_univ := fun U V hU hV ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ by
    have : Infinite D.G := D.infinite_G
    have h1 := (bu_open_iff.mp hU).1 ⟨x, hxU⟩
    have h2 := (bu_open_iff.mp hV).1 ⟨y, hyV⟩
    obtain ⟨g, hg1, hg2⟩ := (h1.and h2).exists
    obtain ⟨s, hsU, hsV⟩ := Filter.nonempty_of_mem (f := (BU.freeU D R : Filter R.S))
      (inter_mem hg1 hg2)
    exact ⟨⟨g • s.val⟩, trivial, hsU, hsV⟩
  toNonempty := inferInstance

private theorem bu_connected (D : ActionData) (R : D.RigidSeed) : ConnectedSpace (D.BU R) := by
  have := D.bu_irreducible R
  infer_instance

private theorem bu_not_t2 (D : ActionData) (R : D.RigidSeed) : ¬ T2Space (D.BU R) := by
  intro ht2
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (D.BU R)
  obtain ⟨U, V, hU, hV, hxU, hyV, hdisj⟩ := t2_separation hxy
  obtain ⟨z, _, hzU, hzV⟩ := (D.bu_irreducible R).isPreirreducible_univ U V hU hV
    ⟨x, trivial, hxU⟩ ⟨y, trivial, hyV⟩
  exact disjoint_left.mp hdisj hzU hzV

private theorem bu_outside (D : ActionData) (R : D.RigidSeed) {g h : D.G} (hne : g ≠ h) :
    BU.trace D (R := R) g (BU.block D (R := R) h)ᶜ ∈ BU.freeU D R := by
  apply D.bu_avoid_finite
  have hd : h⁻¹ * g ≠ 1 := fun h1 ↦ hne (eq_of_inv_mul_eq_one h1).symm
  have hfin : ((h⁻¹ * g) • R.S ∩ R.S).Finite := R.almost_disj _ hd
  have hinj : Injective (fun s : R.S ↦ (h⁻¹ * g) • s.val) :=
    fun _ _ heq ↦ Subtype.ext (MulAction.injective (h⁻¹ * g) heq)
  refine (hfin.preimage hinj.injOn).subset fun s hs ↦ ?_
  obtain ⟨t, ht, hgt⟩ := hs
  refine ⟨⟨s.val, s.property, rfl⟩, ?_⟩
  dsimp only at hgt ⊢
  rw [mul_smul, ← hgt, inv_smul_smul]
  exact ht

private theorem bu_block_closed (D : ActionData) (R : D.RigidSeed) (g : D.G) :
    IsClosed (BU.block D (R := R) g) := by
  rw [← isOpen_compl_iff, bu_open_iff]
  refine ⟨fun _ ↦ ?_, fun h x hx hxh ↦ D.bu_outside R fun heq ↦ hx (heq ▸ hxh)⟩
  have hne : ∀ᶠ h : D.G in cofinite, h ≠ g := by
    rw [Filter.eventually_cofinite]
    exact (finite_singleton g).subset fun _ h ↦ not_not.mp h
  filter_upwards [hne] with h hh
  exact D.bu_outside R hh

private theorem bu_block_inf (D : ActionData) (R : D.RigidSeed) (g : D.G) :
    (BU.block D (R := R) g).Infinite := by
  have himg : (fun x : D.X ↦ (⟨g • x⟩ : D.BU R)) '' R.S = BU.block D (R := R) g := by
    ext ⟨y⟩
    simp only [mem_image, BU.block, mem_ofPred_eq, mem_smul_set]
    constructor
    · rintro ⟨s, hs, h⟩; exact ⟨s, hs, congrArg BU.val h⟩
    · rintro ⟨s, hs, rfl⟩; exact ⟨s, hs, rfl⟩
  rw [← himg]
  exact R.infinite.image (Function.Injective.injOn fun a b h ↦
    MulAction.injective g (congrArg BU.val h))

private theorem bu_block_irred (D : ActionData) (R : D.RigidSeed) (g : D.G) :
    IsPreirreducible (BU.block D (R := R) g) := by
  rintro U V hu hv ⟨x, hxg, hxU⟩ ⟨y, hyg, hyV⟩
  obtain ⟨s, hsU, hsV⟩ := Filter.nonempty_of_mem (f := (BU.freeU D R : Filter R.S))
    (inter_mem (hu.2 g x hxU hxg) (hv.2 g y hyV hyg))
  exact ⟨⟨g • s.val⟩, ⟨s.val, s.property, rfl⟩, hsU, hsV⟩

private theorem bu_block_antichain (D : ActionData) (R : D.RigidSeed) {g h : D.G}
    (hsub : BU.block D (R := R) g ⊆ BU.block D (R := R) h) : g = h := by
  by_contra hne
  obtain ⟨s, hs⟩ := Filter.nonempty_of_mem (f := (BU.freeU D R : Filter R.S)) (D.bu_outside R hne)
  exact hs (hsub ⟨s.val, s.property, rfl⟩)

private theorem bu_contains_block (D : ActionData) (R : D.RigidSeed) {A : Set (D.BU R)}
    (hinf : A.Infinite) (hcl : IsClosed A) (hirred : IsPreirreducible A) :
    ∃ g : D.G, BU.block D (R := R) g ⊆ A := by
  by_contra! h
  have ht : ∀ g : D.G, BU.trace D (R := R) g Aᶜ ∈ BU.freeU D R := by
    intro g
    obtain ⟨x, hxg, hxA⟩ := not_subset.mp (h g)
    exact hcl.isOpen_compl.2 g x hxA hxg
  obtain ⟨x, hxA, y, hyA, hxy⟩ := hinf.nontrivial
  have hdisc := (D.bu_sparse R ht).2
  obtain ⟨U, hUo, hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hdisc x hxA
  obtain ⟨V, hVo, hV⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hdisc y hyA
  have hxU : x ∈ U := (hU.symm.subset (mem_singleton x)).1
  have hyV : y ∈ V := (hV.symm.subset (mem_singleton y)).1
  obtain ⟨z, hzA, hzU, hzV⟩ := hirred U V hUo hVo ⟨x, hxA, hxU⟩ ⟨y, hyA, hyV⟩
  have hzx : z = x := by
    have : z ∈ U ∩ A := ⟨hzU, hzA⟩
    rwa [hU] at this
  have hzy : z = y := by
    have : z ∈ V ∩ A := ⟨hzV, hzA⟩
    rwa [hV] at this
  exact hxy (hzx.symm.trans hzy)

private theorem bu_compact_finite (D : ActionData) (R : D.RigidSeed) {A : Set (D.BU R)}
    (hA : IsCompact A) : A.Finite := by
  by_contra hinf
  have hex : ∃ B ⊆ A, B.Infinite ∧ ∀ g : D.G, BU.trace D (R := R) g Bᶜ ∈ BU.freeU D R := by
    by_cases hall : ∀ g : D.G, BU.trace D (R := R) g Aᶜ ∈ BU.freeU D R
    · exact ⟨A, Subset.rfl, hinf, hall⟩
    · push Not at hall
      obtain ⟨g, hg⟩ := hall
      have hmem : BU.trace D (R := R) g A ∈ BU.freeU D R :=
        (Ultrafilter.mem_or_compl_mem (BU.freeU D R) (BU.trace D (R := R) g A)).resolve_right hg
      have htinf : (BU.trace D (R := R) g A).Infinite := by
        intro hfin
        exact hg (D.bu_avoid_finite R g hfin)
      let e : ℕ ↪ BU.trace D (R := R) g A := htinf.to_subtype.natEmbedding _
      let C₁ : Set R.S := range fun n : ℕ ↦ (e (2 * n)).val
      let C₂ : Set R.S := range fun n : ℕ ↦ (e (2 * n + 1)).val
      have hdisj : Disjoint C₁ C₂ := by
        rw [disjoint_left]
        rintro _ ⟨n, rfl⟩ ⟨m, hm⟩
        have h1 : 2 * n = 2 * m + 1 := e.injective (Subtype.ext hm.symm)
        omega
      have hC₁_inf : C₁.Infinite :=
        infinite_range_of_injective fun a b h ↦ by
          have := e.injective (Subtype.ext h); omega
      have hC₂_inf : C₂.Infinite :=
        infinite_range_of_injective fun a b h ↦ by
          have := e.injective (Subtype.ext h); omega
      have hC : ∃ C ⊆ BU.trace D (R := R) g A, C.Infinite ∧ Cᶜ ∈ BU.freeU D R := by
        by_cases h1 : C₁ ∈ BU.freeU D R
        · refine ⟨C₂, ?_, hC₂_inf, mem_of_superset h1 fun s hs1 hs2 ↦
            disjoint_left.mp hdisj hs1 hs2⟩
          rintro _ ⟨n, rfl⟩; exact (e (2 * n + 1)).property
        · refine ⟨C₁, ?_, hC₁_inf, Ultrafilter.compl_mem_iff_notMem.mpr h1⟩
          rintro _ ⟨n, rfl⟩; exact (e (2 * n)).property
      obtain ⟨C, hCsub, hCinf, hCc⟩ := hC
      let B : Set (D.BU R) := (fun s : R.S ↦ (⟨g • s.val⟩ : D.BU R)) '' C
      have hinj : Injective (fun s : R.S ↦ (⟨g • s.val⟩ : D.BU R)) :=
        fun _ _ h ↦ Subtype.ext (MulAction.injective g (congrArg BU.val h))
      refine ⟨B, ?_, hCinf.image hinj.injOn, fun h ↦ ?_⟩
      · rintro _ ⟨s, hsC, rfl⟩; exact hCsub hsC
      · by_cases hhg : h = g
        · subst hhg
          refine mem_of_superset hCc fun s hs hmemB ↦ hs ?_
          obtain ⟨t, htC, hteq⟩ := hmemB
          exact hinj hteq ▸ htC
        · refine mem_of_superset (D.bu_outside R hhg) fun s hs hmemB ↦ hs ?_
          obtain ⟨t, _, hteq⟩ := hmemB
          rw [← hteq]
          exact ⟨t.val, t.property, rfl⟩
  obtain ⟨B, hBA, hBinf, hBsp⟩ := hex
  have ⟨hBcl, hBdisc⟩ := D.bu_sparse R hBsp
  exact hBinf ((hA.of_isClosed_subset hBcl hBA).finite hBdisc)

private theorem bu_not_compact (D : ActionData) (R : D.RigidSeed) :
    ¬ CompactSpace (D.BU R) := fun _ ↦
  (infinite_univ (α := D.BU R)) (D.bu_compact_finite R isCompact_univ)

private def buAct (D : ActionData) (R : D.RigidSeed) (g : D.G) : D.BU R ≃ₜ D.BU R where
  toFun x := ⟨g • x.val⟩
  invFun x := ⟨g⁻¹ • x.val⟩
  left_inv x := BU.ext' (inv_smul_smul g x.val)
  right_inv x := BU.ext' (smul_inv_smul g x.val)
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    have htr : ∀ a : D.G, BU.trace D (R := R) a ((fun x : D.BU R ↦ (⟨g • x.val⟩ : D.BU R)) ⁻¹' U) =
        BU.trace D (R := R) (g * a) U := by
      intro a; ext s; simp only [BU.trace, mem_preimage, mem_ofPred_eq, mul_smul]
    refine ⟨?_, fun a x hx ha ↦ ?_⟩
    · rintro ⟨x, hx⟩
      have hinj : Injective (fun a : D.G ↦ g * a) := fun _ _ h ↦ mul_left_cancel h
      filter_upwards [hinj.tendsto_cofinite.eventually (hU.1 ⟨⟨g • x.val⟩, hx⟩)] with a ha
      rwa [htr]
    · rw [htr]
      obtain ⟨s, hs, hax⟩ := ha
      refine hU.2 (g * a) ⟨g • x.val⟩ hx ⟨s, hs, ?_⟩
      dsimp only at hax ⊢
      rw [mul_smul, hax]
  continuous_invFun := by
    rw [continuous_def]
    intro U hU
    have htr : ∀ a : D.G,
        BU.trace D (R := R) a ((fun x : D.BU R ↦ (⟨g⁻¹ • x.val⟩ : D.BU R)) ⁻¹' U) =
        BU.trace D (R := R) (g⁻¹ * a) U := by
      intro a; ext s; simp only [BU.trace, mem_preimage, mem_ofPred_eq, mul_smul]
    refine ⟨?_, fun a x hx ha ↦ ?_⟩
    · rintro ⟨x, hx⟩
      have hinj : Injective (fun a : D.G ↦ g⁻¹ * a) := fun _ _ h ↦ mul_left_cancel h
      filter_upwards [hinj.tendsto_cofinite.eventually (hU.1 ⟨⟨g⁻¹ • x.val⟩, hx⟩)] with a ha
      rwa [htr]
    · rw [htr]
      obtain ⟨s, hs, hax⟩ := ha
      refine hU.2 (g⁻¹ * a) ⟨g⁻¹ • x.val⟩ hx ⟨s, hs, ?_⟩
      dsimp only at hax ⊢
      rw [mul_smul, hax]

private theorem bu_homeo_eq_action (D : ActionData) (R : D.RigidSeed) (e : D.BU R ≃ₜ D.BU R) :
    ∃ c : D.G, ∀ x : D.BU R, e x = ⟨c • x.val⟩ := by
  have hstep : ∀ (f : D.BU R ≃ₜ D.BU R) (g : D.G),
      ∃ h : D.G, BU.block D (R := R) h ⊆ f '' BU.block D (R := R) g := by
    intro f g
    exact D.bu_contains_block R ((D.bu_block_inf R g).image f.injective.injOn)
      (f.isClosedMap _ (D.bu_block_closed R g))
      ((D.bu_block_irred R g).image f f.continuous.continuousOn)
  have hperm : ∀ g : D.G, ∃ h : D.G,
      (fun x : D.X ↦ (e ⟨x⟩).val) '' (g • R.S) = h • R.S := by
    intro g
    obtain ⟨h, hb⟩ := hstep e g
    obtain ⟨k, hc⟩ := hstep e.symm h
    have hkg : BU.block D (R := R) k ⊆ BU.block D (R := R) g := by
      intro z hz
      obtain ⟨w, hw, hwz⟩ := hc hz
      obtain ⟨u, hu, huw⟩ := hb hw
      have : z = u := by rw [← hwz, ← huw, e.symm_apply_apply]
      exact this ▸ hu
    have heq := D.bu_block_antichain R hkg
    subst heq
    have hblock_eq : e '' BU.block D (R := R) k = BU.block D (R := R) h := by
      apply Subset.antisymm _ hb
      rintro y ⟨z, hz, rfl⟩
      by_contra hnot
      -- Since `e.symm '' block h ⊇ block k`, wait: `hc : block k ⊆ e.symm '' block h`!
      obtain ⟨w, hw, hwz⟩ := hc hz
      have : e z = w := by rw [← hwz, e.apply_symm_apply]
      exact hnot (this ▸ hw)
    refine ⟨h, ?_⟩
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact hblock_eq.subset ⟨⟨x⟩, hx, rfl⟩
    · intro hy
      obtain ⟨⟨x⟩, hx, hxy⟩ := hblock_eq.symm.subset hy
      exact ⟨x, hx, congrArg BU.val hxy⟩
  let feq : D.X ≃ D.X :=
    { toFun := fun x ↦ (e ⟨x⟩).val
      invFun := fun x ↦ (e.symm ⟨x⟩).val
      left_inv := fun x ↦ congrArg BU.val (e.symm_apply_apply ⟨x⟩)
      right_inv := fun x ↦ congrArg BU.val (e.apply_symm_apply ⟨x⟩) }
  obtain ⟨c, hc⟩ := D.rigid_of_block_perm R feq hperm
  exact ⟨c, fun ⟨x⟩ ↦ BU.ext' (hc x)⟩

/-- Any nontrivial abelian subgroup `N ≤ D.G` with a finite fixed-point set `E` and transitive
action on `Eᶜ` obstructs `CompactOpenHomeoGroup (D.BU R)`. -/
private theorem bu_not_cog_of_abelian_cofinite_orbit (D : ActionData) (R : D.RigidSeed)
    (N : Subgroup D.G) (hNab : ∀ a b : N, a * b = b * a)
    (b₀ : N) (hb₀ : b₀.val ≠ 1) (E : Finset D.X)
    (hEfix : ∀ a : N, ∀ x ∈ E, a.val • x = x)
    (hOtrans : ∀ x y : D.X, x ∉ E → y ∉ E → ∃ a : N, a.val • x = y) :
    ¬ CompactOpenHomeoGroup (D.BU R) := by
  intro hcog
  have : Infinite D.X := inferInstance
  obtain ⟨x₀, hx₀E⟩ := ((infinite_univ (α := D.X)).sdiff E.finite_toSet).nonempty
  have hOmeet : ∀ U : Set (D.BU R), IsOpen U → U.Nonempty →
      ∃ x : D.X, x ∉ E ∧ (⟨x⟩ : D.BU R) ∈ U := by
    intro U hUo hne
    have : Infinite D.G := D.infinite_G
    obtain ⟨g, hg⟩ := (hUo.1 hne).exists
    have hinf : (BU.trace D (R := R) g U).Infinite := by
      intro hfin
      have hc := D.bu_avoid_finite R g hfin
      obtain ⟨s, hs1, hs2⟩ := Filter.nonempty_of_mem (f := (BU.freeU D R : Filter R.S))
        (inter_mem hg hc)
      exact hs2 hs1
    let img : Set D.X := (fun s : R.S ↦ g • s.val) '' BU.trace D (R := R) g U
    have himg_inf : img.Infinite :=
      hinf.image (Function.Injective.injOn fun _ _ h ↦ Subtype.ext (MulAction.injective g h))
    obtain ⟨x, ⟨s, hsU, rfl⟩, hxE⟩ := (himg_inf.sdiff E.finite_toSet).nonempty
    exact ⟨g • s.val, hxE, hsU⟩
  let ℒ : Filter N :=
    { sets := {s | ∃ U : Set (D.BU R), IsOpen U ∧ U.Nonempty ∧
        {a : N | (⟨a.val • x₀⟩ : D.BU R) ∈ U} ⊆ s}
      univ_sets := ⟨univ, isOpen_univ, ⟨⟨x₀⟩, trivial⟩, subset_univ _⟩
      sets_of_superset := by
        rintro _ _ ⟨U, hU, hne, hs⟩ hst
        exact ⟨U, hU, hne, hs.trans hst⟩
      inter_sets := by
        rintro _ _ ⟨U, hU, ⟨u, hu⟩, hs⟩ ⟨V, hV, ⟨v, hv⟩, ht⟩
        obtain ⟨z, _, hz⟩ := (D.bu_irreducible R).isPreirreducible_univ U V hU hV
          ⟨u, trivial, hu⟩ ⟨v, trivial, hv⟩
        exact ⟨U ∩ V, hU.inter hV, ⟨z, hz⟩, inter_subset_inter hs ht⟩ }
  have hℒne : ℒ.NeBot := by
    rw [neBot_iff, Ne, ← empty_mem_iff_bot]
    rintro ⟨U, hU, hne, hs⟩
    obtain ⟨x, hxE, hxU⟩ := hOmeet U hU hne
    obtain ⟨a, ha⟩ := hOtrans x₀ x hx₀E.2 hxE
    exact hs (a := a) (by simpa only [mem_ofPred_eq, ha] using hxU)
  let : TopologicalSpace (D.BU R ≃ₜ D.BU R) := compactOpenHomeoTopology (D.BU R)
  have htend : ∀ b : N, Tendsto (fun a : N ↦ D.buAct R a.val) ℒ (𝓝 (D.buAct R b.val)) := by
    intro b
    rw [nhds_induced, tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hUo hmap
    change ∀ᶠ a in ℒ, ∀ z ∈ K, D.buAct R a.val z ∈ U
    apply (eventually_all_finite (D.bu_compact_finite R hK)).mpr
    intro ⟨x⟩ hxK
    have hbx : (⟨b.val • x⟩ : D.BU R) ∈ U := hmap hxK
    by_cases hxE : x ∈ E
    · exact Eventually.of_forall fun a ↦ by
        change (⟨a.val • x⟩ : D.BU R) ∈ U
        rwa [hEfix a x hxE, ← hEfix b x hxE]
    · obtain ⟨c, hc⟩ := hOtrans x₀ x hx₀E.2 hxE
      refine ⟨(D.buAct R c.val) ⁻¹' U, hUo.preimage (D.buAct R c.val).continuous,
        ⟨(D.buAct R c.val).symm ⟨b.val • x⟩, by simpa using hbx⟩, fun a ha ↦ ?_⟩
      change (⟨a.val • x⟩ : D.BU R) ∈ U
      have hcomm : a.val • x = c.val • (a.val • x₀) := by
        rw [← hc, ← mul_smul, ← mul_smul]
        have heq : a.val * c.val = c.val * a.val := congrArg Subtype.val (hNab a c)
        rw [heq]
      rw [hcomm]
      exact ha
  have := D.bu_t1 R
  have : T1Space (D.BU R ≃ₜ D.BU R) := t1Space_of_injective_of_continuous
    (f := Homeomorph.toContinuousMap)
    (fun _ _ h ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun h x) continuous_induced_dom
  have ht := (hcog.continuous_comp.tendsto _).comp
    ((htend b₀).prodMk_nhds ((hcog.continuous_symm.tendsto _).comp (htend 1)))
  have he : Homeomorph.refl (D.BU R) = (D.buAct R b₀.val).trans (D.buAct R (1 : D.G)).symm := by
    apply (tendsto_const_nhds_iff (l := ℒ)).mp
    have hconst : (fun a : N ↦ (D.buAct R a.val).trans (D.buAct R a.val).symm) =
        fun _ ↦ Homeomorph.refl (D.BU R) :=
      funext fun a ↦ Homeomorph.ext fun x ↦ (D.buAct R a.val).symm_apply_apply x
    simpa only [tendsto_const_nhds_iff, comp_apply, comp_def, Homeomorph.self_trans_symm,
        OneMemClass.coe_one] using ht
  apply hb₀
  apply D.faithful b₀.val
  intro x
  have h1 := congrArg (fun e : D.BU R ≃ₜ D.BU R ↦ (e ⟨x⟩).val) he
  simpa only [buAct, one_smul, inv_one, Homeomorph.trans_apply, Homeomorph.homeomorph_mk_coe,
      Equiv.coe_fn_mk, Homeomorph.homeomorph_mk_coe_symm, Equiv.symm_mk, Homeomorph.refl_apply,
      id_eq] using h1.symm

private theorem bu_not_slh (D : ActionData) (R : D.RigidSeed) :
    ¬ StronglyLocallyHomogeneousSpace (D.BU R) := by
  intro hslh
  have := D.bu_t1 R
  have : Infinite D.G := D.infinite_G
  have ⟨x₀⟩ : Nonempty (D.BU R) := inferInstance
  obtain ⟨T₀, _, hTav, _, hTfin, _, hTmove⟩ := D.bn_exists_transversal R {⟨x₀.val⟩}
  let T : Set (D.BU R) := (fun z : D.BN R ↦ (⟨z.val⟩ : D.BU R)) '' T₀
  have hTsp : ∀ g : D.G, BU.trace D (R := R) g Tᶜ ∈ BU.freeU D R := by
    intro g
    apply D.bu_avoid_finite
    have hhinj : Injective (fun s : R.S ↦ (⟨g • s.val⟩ : D.BN R)) :=
      fun _ _ h ↦ Subtype.ext (MulAction.injective g (congrArg BN.val h))
    refine ((hTfin g).preimage hhinj.injOn).subset fun s hs ↦ ?_
    obtain ⟨z, hzT, hzeq⟩ := hs
    have hzx : z = ⟨g • s.val⟩ := BN.ext' (congrArg BU.val hzeq)
    refine ⟨⟨s.val, s.property, rfl⟩, ?_⟩
    dsimp only
    rw [← hzx]
    exact hzT
  have hTc : IsOpen Tᶜ := (D.bu_sparse R hTsp).1.isOpen_compl
  have hx0T : x₀ ∈ Tᶜ := by
    rintro ⟨z, hzT, hzeq⟩
    have : z = ⟨x₀.val⟩ := BN.ext' (congrArg BU.val hzeq)
    exact hTav ⟨x₀.val⟩ (Finset.mem_singleton_self _) (this ▸ hzT)
  obtain ⟨W, hWo, hx0W, hWsub, hmoveW⟩ := hslh.out x₀ Tᶜ hTc hx0T
  have hWinf : W.Infinite := by
    obtain ⟨g, hg⟩ := ((bu_open_iff.mp hWo).1 ⟨x₀, hx0W⟩).exists
    have htr : (BU.trace D (R := R) g W).Infinite := by
      intro hfin
      have hc := D.bu_avoid_finite R g hfin
      obtain ⟨s, hs1, hs2⟩ := Filter.nonempty_of_mem (f := (BU.freeU D R : Filter R.S))
        (inter_mem hg hc)
      exact hs2 hs1
    have hinj : Injective (fun s : R.S ↦ (⟨g • s.val⟩ : D.BU R)) :=
      fun _ _ h ↦ Subtype.ext (MulAction.injective g (congrArg BU.val h))
    exact (htr.image hinj.injOn).mono (by rintro _ ⟨s, hs, rfl⟩; exact hs)
  obtain ⟨y, hyW, hyne⟩ := (hWinf.sdiff (finite_singleton x₀)).nonempty
  obtain ⟨f, hfx, hffix⟩ := hmoveW x₀ hx0W y hyW
  obtain ⟨g, hg⟩ := D.bu_homeo_eq_action R f
  have hg1 : g = 1 := by
    by_contra hne
    obtain ⟨t, htT, hgt⟩ := hTmove g hne
    have htnotW : (⟨t.val⟩ : D.BU R) ∉ W := fun h ↦ hWsub h ⟨t, htT, rfl⟩
    have hft : f ⟨t.val⟩ = ⟨t.val⟩ := hffix ⟨t.val⟩ htnotW
    exact hgt (congrArg BU.val ((hg ⟨t.val⟩).symm.trans hft))
  subst hg1
  exact hyne (hfx.symm.trans ((hg x₀).trans (BU.ext' (one_smul D.G x₀.val))))

private theorem bu_not_cdh (D : ActionData) (R : D.RigidSeed) :
    ¬ CountableDenseHomogeneousSpace (D.BU R) := by
  intro hcdh
  have := D.bu_t1 R
  have : Infinite D.G := D.infinite_G
  have ⟨x₀⟩ : Nonempty (D.BU R) := inferInstance
  have hnoiso : ∀ x : D.BU R, ¬ IsOpen ({x} : Set (D.BU R)) := by
    intro x ho
    obtain ⟨g, hg⟩ := ((bu_open_iff.mp ho).1 ⟨x, rfl⟩).exists
    have hfin : (BU.trace D (R := R) g {x}).Finite :=
      (finite_singleton x).preimage
        (Function.Injective.injOn fun _ _ h ↦
          Subtype.ext (MulAction.injective g (congrArg BU.val h)))
    obtain ⟨s, hs1, hs2⟩ := Filter.nonempty_of_mem (f := (BU.freeU D R : Filter R.S))
      (inter_mem hg (D.bu_avoid_finite R g hfin))
    exact hs2 hs1
  have hdense : Dense ({x₀}ᶜ : Set (D.BU R)) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨y, hyU⟩
    by_cases hsub : U ⊆ {x₀}
    · have heq : U = {x₀} := Subset.antisymm hsub (singleton_subset_iff.mpr (hsub hyU ▸ hyU))
      exact (hnoiso x₀ (heq ▸ hUo)).elim
    · obtain ⟨z, hzU, hzne⟩ := not_subset.mp hsub
      exact ⟨z, hzU, hzne⟩
  obtain ⟨e, he⟩ := hcdh.out univ {x₀}ᶜ (to_countable _) dense_univ (to_countable _) hdense
  rw [image_univ, e.surjective.range_eq] at he
  have : x₀ ∈ ({x₀}ᶜ : Set (D.BU R)) := he ▸ trivial
  exact this rfl

/-! ### Part 4: Profile-transfer lemmas for `BN` and `BU` -/

private theorem bn_countableHomeo (D : ActionData) (R : D.RigidSeed) :
    CountableHomeomorphismGroup (D.BN R) where
  out := by
    have hsurj : Surjective (D.bnAct R) := by
      intro e
      obtain ⟨g, hg⟩ := D.bn_homeo_eq_action R e
      exact ⟨g, Homeomorph.ext fun x ↦ (hg x).symm⟩
    exact hsurj.countable

private theorem bn_homogeneous (D : ActionData) (R : D.RigidSeed) :
    HomogeneousSpace (D.BN R) where
  out x y := by
    obtain ⟨g, hg⟩ := D.transitive x.val y.val
    exact ⟨D.bnAct R g, BN.ext' hg⟩

private theorem bn_finitelyManyOrbits (D : ActionData) (R : D.RigidSeed) :
    FinitelyManyOrbitsSpace (D.BN R) where
  out := by
    have : Subsingleton (Quotient (homeoOrbitSetoid (D.BN R))) :=
      ⟨fun a b ↦ Quotient.inductionOn₂ a b fun x y ↦ Quotient.sound ((D.bn_homogeneous R).out x y)⟩
    infer_instance

private theorem bn_not_abelian (D : ActionData) (R : D.RigidSeed)
    (h : ∃ a b : D.G, a * b ≠ b * a) : ¬ AbelianHomeomorphismGroup (D.BN R) := by
  intro hab
  obtain ⟨a, b, hne⟩ := h
  have heq := hab.out (D.bnAct R b) (D.bnAct R a)
  apply hne
  have hall : ∀ x : D.X, (a * b) • x = (b * a) • x := by
    intro x
    have hx := congrArg (fun e : D.BN R ≃ₜ D.BN R ↦ (e ⟨x⟩).val) heq
    simpa only [mul_smul, bnAct, Homeomorph.trans_apply, Homeomorph.homeomorph_mk_coe,
        Equiv.coe_fn_mk] using hx
  have h1 : (a * b) * (b * a)⁻¹ = 1 := D.faithful _ fun x ↦ by
    rw [mul_smul, hall ((b * a)⁻¹ • x), smul_inv_smul]
  exact eq_of_mul_inv_eq_one h1

private theorem bnAct_iterate (D : ActionData) (R : D.RigidSeed) (g : D.G) (n : ℕ) (x : D.BN R) :
    ((D.bnAct R g : D.BN R → D.BN R)^[n]) x = ⟨(g ^ n) • x.val⟩ := by
  induction n with
  | zero => simp only [iterate_zero, id_eq, pow_zero, one_smul]
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, pow_succ', mul_smul]
    rfl

private theorem bn_torsion (D : ActionData) (R : D.RigidSeed)
    (ht : ∀ g : D.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) : TorsionHomeomorphismGroup (D.BN R) where
  out e := by
    obtain ⟨g, hg⟩ := D.bn_homeo_eq_action R e
    obtain ⟨n, hn, hgn⟩ := ht g
    have heq : (e : D.BN R → D.BN R) = (D.bnAct R g : D.BN R → D.BN R) :=
      funext fun x ↦ hg x
    refine ⟨n, hn, ?_⟩
    rw [heq]
    funext x
    rw [D.bnAct_iterate R g n x]
    exact BN.ext' (by simp only [hgn, one_smul, id_eq])

private theorem bn_not_torsion (D : ActionData) (R : D.RigidSeed)
    (h : ∃ g : D.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) : ¬ TorsionHomeomorphismGroup (D.BN R) := by
  intro ht
  obtain ⟨g, hg⟩ := h
  obtain ⟨n, hn, hiter⟩ := ht.out (D.bnAct R g)
  apply hg n hn
  apply D.faithful
  intro x
  have hx := congrArg (fun f : D.BN R → D.BN R ↦ (f ⟨x⟩).val) hiter
  simpa only [D.bnAct_iterate R g n ⟨x⟩, id_eq] using hx

private theorem bn_bihomogeneous (D : ActionData) (R : D.RigidSeed)
    (h : ∀ x y : D.X, ∃ g : D.G, g • x = y ∧ g • y = x) : BihomogeneousSpace (D.BN R) where
  out x y := by
    obtain ⟨g, h1, h2⟩ := h x.val y.val
    exact ⟨D.bnAct R g, BN.ext' h1, BN.ext' h2⟩

private theorem bn_not_bihomogeneous (D : ActionData) (R : D.RigidSeed)
    (h : ∃ x y : D.X, ∀ g : D.G, g • x = y → g • y ≠ x) : ¬ BihomogeneousSpace (D.BN R) := by
  intro hbi
  obtain ⟨x, y, hxy⟩ := h
  obtain ⟨e, h1, h2⟩ := hbi.out ⟨x⟩ ⟨y⟩
  obtain ⟨g, hg⟩ := D.bn_homeo_eq_action R e
  exact hxy g (congrArg BN.val ((hg ⟨x⟩).symm.trans h1))
    (congrArg BN.val ((hg ⟨y⟩).symm.trans h2))

private theorem bn_stronglyTwoHomogeneous (D : ActionData) (R : D.RigidSeed)
    (h : ∀ x₁ x₂ y₁ y₂ : D.X, x₁ ≠ x₂ → y₁ ≠ y₂ → ∃ g : D.G, g • x₁ = y₁ ∧ g • x₂ = y₂) :
    StronglyTwoHomogeneousSpace (D.BN R) where
  out x₁ x₂ y₁ y₂ hx hy := by
    obtain ⟨g, h1, h2⟩ := h x₁.val x₂.val y₁.val y₂.val
      (fun heq ↦ hx (BN.ext' heq)) (fun heq ↦ hy (BN.ext' heq))
    exact ⟨D.bnAct R g, BN.ext' h1, BN.ext' h2⟩

private theorem bn_not_stronglyTwoHomogeneous (D : ActionData) (R : D.RigidSeed)
    (h : ∃ x₁ x₂ y₁ y₂ : D.X, x₁ ≠ x₂ ∧ y₁ ≠ y₂ ∧ ∀ g : D.G, g • x₁ = y₁ → g • x₂ ≠ y₂) :
    ¬ StronglyTwoHomogeneousSpace (D.BN R) := by
  intro hs2
  obtain ⟨x₁, x₂, y₁, y₂, hx, hy, hall⟩ := h
  obtain ⟨e, h1, h2⟩ := hs2.out ⟨x₁⟩ ⟨x₂⟩ ⟨y₁⟩ ⟨y₂⟩
    (fun heq ↦ hx (congrArg BN.val heq)) (fun heq ↦ hy (congrArg BN.val heq))
  obtain ⟨g, hg⟩ := D.bn_homeo_eq_action R e
  exact hall g (congrArg BN.val ((hg ⟨x₁⟩).symm.trans h1))
    (congrArg BN.val ((hg ⟨x₂⟩).symm.trans h2))

private theorem bn_hfpp (D : ActionData) (R : D.RigidSeed)
    (h : ∀ g : D.G, ∃ x : D.X, g • x = x) : HomeomorphismFixedPointProperty (D.BN R) where
  out e := by
    obtain ⟨g, hg⟩ := D.bn_homeo_eq_action R e
    obtain ⟨x, hx⟩ := h g
    exact ⟨⟨x⟩, (hg ⟨x⟩).trans (BN.ext' hx)⟩

private theorem bn_not_hfpp (D : ActionData) (R : D.RigidSeed)
    (h : ∃ g : D.G, ∀ x : D.X, g • x ≠ x) : ¬ HomeomorphismFixedPointProperty (D.BN R) := by
  intro hfpp
  obtain ⟨g, hg⟩ := h
  obtain ⟨x, hx⟩ := hfpp.out (D.bnAct R g)
  exact hg x.val (congrArg BN.val hx)

private theorem bu_countableHomeo (D : ActionData) (R : D.RigidSeed) :
    CountableHomeomorphismGroup (D.BU R) where
  out := by
    have hsurj : Surjective (D.buAct R) := by
      intro e
      obtain ⟨g, hg⟩ := D.bu_homeo_eq_action R e
      exact ⟨g, Homeomorph.ext fun x ↦ (hg x).symm⟩
    exact hsurj.countable

private theorem bu_homogeneous (D : ActionData) (R : D.RigidSeed) :
    HomogeneousSpace (D.BU R) where
  out x y := by
    obtain ⟨g, hg⟩ := D.transitive x.val y.val
    exact ⟨D.buAct R g, BU.ext' hg⟩

private theorem bu_finitelyManyOrbits (D : ActionData) (R : D.RigidSeed) :
    FinitelyManyOrbitsSpace (D.BU R) where
  out := by
    have : Subsingleton (Quotient (homeoOrbitSetoid (D.BU R))) :=
      ⟨fun a b ↦ Quotient.inductionOn₂ a b fun x y ↦ Quotient.sound ((D.bu_homogeneous R).out x y)⟩
    infer_instance

private theorem bu_not_abelian (D : ActionData) (R : D.RigidSeed)
    (h : ∃ a b : D.G, a * b ≠ b * a) : ¬ AbelianHomeomorphismGroup (D.BU R) := by
  intro hab
  obtain ⟨a, b, hne⟩ := h
  have heq := hab.out (D.buAct R b) (D.buAct R a)
  apply hne
  have hall : ∀ x : D.X, (a * b) • x = (b * a) • x := by
    intro x
    have hx := congrArg (fun e : D.BU R ≃ₜ D.BU R ↦ (e ⟨x⟩).val) heq
    simpa only [mul_smul, buAct, Homeomorph.trans_apply, Homeomorph.homeomorph_mk_coe,
        Equiv.coe_fn_mk] using hx
  have h1 : (a * b) * (b * a)⁻¹ = 1 := D.faithful _ fun x ↦ by
    rw [mul_smul, hall ((b * a)⁻¹ • x), smul_inv_smul]
  exact eq_of_mul_inv_eq_one h1

private theorem buAct_iterate (D : ActionData) (R : D.RigidSeed) (g : D.G) (n : ℕ) (x : D.BU R) :
    ((D.buAct R g : D.BU R → D.BU R)^[n]) x = ⟨(g ^ n) • x.val⟩ := by
  induction n with
  | zero => simp only [iterate_zero, id_eq, pow_zero, one_smul]
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, pow_succ', mul_smul]
    rfl

private theorem bu_torsion (D : ActionData) (R : D.RigidSeed)
    (ht : ∀ g : D.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) : TorsionHomeomorphismGroup (D.BU R) where
  out e := by
    obtain ⟨g, hg⟩ := D.bu_homeo_eq_action R e
    obtain ⟨n, hn, hgn⟩ := ht g
    have heq : (e : D.BU R → D.BU R) = (D.buAct R g : D.BU R → D.BU R) :=
      funext fun x ↦ hg x
    refine ⟨n, hn, ?_⟩
    rw [heq]
    funext x
    rw [D.buAct_iterate R g n x]
    exact BU.ext' (by simp only [hgn, one_smul, id_eq])

private theorem bu_not_torsion (D : ActionData) (R : D.RigidSeed)
    (h : ∃ g : D.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) : ¬ TorsionHomeomorphismGroup (D.BU R) := by
  intro ht
  obtain ⟨g, hg⟩ := h
  obtain ⟨n, hn, hiter⟩ := ht.out (D.buAct R g)
  apply hg n hn
  apply D.faithful
  intro x
  have hx := congrArg (fun f : D.BU R → D.BU R ↦ (f ⟨x⟩).val) hiter
  simpa only [D.buAct_iterate R g n ⟨x⟩, id_eq] using hx

private theorem bu_bihomogeneous (D : ActionData) (R : D.RigidSeed)
    (h : ∀ x y : D.X, ∃ g : D.G, g • x = y ∧ g • y = x) : BihomogeneousSpace (D.BU R) where
  out x y := by
    obtain ⟨g, h1, h2⟩ := h x.val y.val
    exact ⟨D.buAct R g, BU.ext' h1, BU.ext' h2⟩

private theorem bu_stronglyTwoHomogeneous (D : ActionData) (R : D.RigidSeed)
    (h : ∀ x₁ x₂ y₁ y₂ : D.X, x₁ ≠ x₂ → y₁ ≠ y₂ → ∃ g : D.G, g • x₁ = y₁ ∧ g • x₂ = y₂) :
    StronglyTwoHomogeneousSpace (D.BU R) where
  out x₁ x₂ y₁ y₂ hx hy := by
    obtain ⟨g, h1, h2⟩ := h x₁.val x₂.val y₁.val y₂.val
      (fun heq ↦ hx (BU.ext' heq)) (fun heq ↦ hy (BU.ext' heq))
    exact ⟨D.buAct R g, BU.ext' h1, BU.ext' h2⟩

private theorem bu_not_stronglyTwoHomogeneous (D : ActionData) (R : D.RigidSeed)
    (h : ∃ x₁ x₂ y₁ y₂ : D.X, x₁ ≠ x₂ ∧ y₁ ≠ y₂ ∧ ∀ g : D.G, g • x₁ = y₁ → g • x₂ ≠ y₂) :
    ¬ StronglyTwoHomogeneousSpace (D.BU R) := by
  intro hs2
  obtain ⟨x₁, x₂, y₁, y₂, hx, hy, hall⟩ := h
  obtain ⟨e, h1, h2⟩ := hs2.out ⟨x₁⟩ ⟨x₂⟩ ⟨y₁⟩ ⟨y₂⟩
    (fun heq ↦ hx (congrArg BU.val heq)) (fun heq ↦ hy (congrArg BU.val heq))
  obtain ⟨g, hg⟩ := D.bu_homeo_eq_action R e
  exact hall g (congrArg BU.val ((hg ⟨x₁⟩).symm.trans h1))
    (congrArg BU.val ((hg ⟨x₂⟩).symm.trans h2))

private theorem bu_hfpp (D : ActionData) (R : D.RigidSeed)
    (h : ∀ g : D.G, ∃ x : D.X, g • x = x) : HomeomorphismFixedPointProperty (D.BU R) where
  out e := by
    obtain ⟨g, hg⟩ := D.bu_homeo_eq_action R e
    obtain ⟨x, hx⟩ := h g
    exact ⟨⟨x⟩, (hg ⟨x⟩).trans (BU.ext' hx)⟩

private theorem bu_not_hfpp (D : ActionData) (R : D.RigidSeed)
    (h : ∃ g : D.G, ∀ x : D.X, g • x ≠ x) : ¬ HomeomorphismFixedPointProperty (D.BU R) := by
  intro hfpp
  obtain ⟨g, hg⟩ := h
  obtain ⟨x, hx⟩ := hfpp.out (D.buAct R g)
  exact hg x.val (congrArg BU.val hx)

end ActionData

/-! ### Part 5: Algebraic helpers and concrete group actions -/

private theorem noInvolutionAut_of_noncomm_involution {G : Type*} [Group G]
    (h : ∀ g : G, g ≠ g⁻¹ → ∃ a : G, a * a = 1 ∧ a * g ≠ g * a) : NoInvolutionAut G := by
  intro g hne
  obtain ⟨a, ha2, hcomm⟩ := h g hne
  have hainv : a⁻¹ = a := inv_eq_of_mul_eq_one_right ha2
  refine ⟨a, ?_, ?_, hcomm⟩
  · rw [hainv]; exact hcomm.symm
  · rw [ha2]
    intro hg2
    exact hne (eq_inv_of_mul_eq_one_left hg2.symm)

private theorem countable_algClosure (k : Type*) [Field k] [Countable k] :
    Countable (AlgebraicClosure k) := by
  classical
  have : Countable (Polynomial k) :=
    Function.Injective.countable
      (f := fun p : Polynomial k ↦ List.ofFn fun i : Fin (p.natDegree + 1) ↦ p.coeff i.val)
      fun p q h ↦ by
        have hlen : p.natDegree + 1 = q.natDegree + 1 := by
          have := congrArg List.length h
          simpa only [Nat.add_right_cancel_iff, List.ofFn_succ, Fin.coe_ofNat_eq_mod, Nat.zero_mod,
              Fin.val_succ, List.length_cons, List.length_ofFn] using this
        ext n
        by_cases hn : n < p.natDegree + 1
        · have hget := congrArg (fun l : List k ↦ l[n]?) h
          have hn' : n < q.natDegree + 1 := by omega
          rw [List.getElem?_ofFn, List.getElem?_ofFn] at hget
          simpa only [hn, ↓reduceDIte, hn', Option.some.injEq] using hget
        · have h1 : p.natDegree < n := by omega
          have h2 : q.natDegree < n := by omega
          rw [Polynomial.coeff_eq_zero_of_natDegree_lt h1,
            Polynomial.coeff_eq_zero_of_natDegree_lt h2]
  have hcov : (univ : Set (AlgebraicClosure k)) ⊆
      ⋃ p : {p : Polynomial k // p ≠ 0},
        {x : AlgebraicClosure k | Polynomial.aeval x p.val = 0} := by
    intro x _
    obtain ⟨p, hp0, hpx⟩ := Algebra.IsAlgebraic.isAlgebraic (R := k) x
    exact mem_iUnion.mpr ⟨⟨p, hp0⟩, hpx⟩
  have hcnt : (⋃ p : {p : Polynomial k // p ≠ 0},
      {x : AlgebraicClosure k | Polynomial.aeval x p.val = 0}).Countable := by
    refine countable_iUnion fun ⟨p, hp0⟩ ↦ ?_
    let q : Polynomial (AlgebraicClosure k) := p.map (algebraMap k (AlgebraicClosure k))
    have hq0 : q ≠ 0 := Polynomial.map_ne_zero hp0
    have hsub : {x : AlgebraicClosure k | Polynomial.aeval x p = 0} ⊆
        (q.roots.toFinset : Set (AlgebraicClosure k)) := by
      intro x hx
      rw [Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_roots hq0, Polynomial.IsRoot.def]
      change Polynomial.aeval x p = 0 at hx
      rw [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map] at hx
      exact hx
    exact (q.roots.toFinset.finite_toSet.subset hsub).countable
  exact countable_univ_iff.mp (hcnt.mono hcov)

private theorem infinite_of_isAlgClosed (K : Type*) [Field K] [IsAlgClosed K] : Infinite K := by
  by_contra hfin
  rw [not_infinite_iff_finite] at hfin
  let : Fintype K := Fintype.ofFinite K
  let p : Polynomial K := 1 + ∏ a : K, (Polynomial.X - Polynomial.C a)
  have hprod_monic : (∏ a : K, (Polynomial.X - Polynomial.C a)).Monic :=
    Polynomial.monic_prod_of_monic _ _ fun a _ ↦ Polynomial.monic_X_sub_C a
  have hprod_deg : (∏ a : K, (Polynomial.X - Polynomial.C a)).natDegree = Fintype.card K := by
    rw [Polynomial.natDegree_prod_of_monic _ _ (fun a _ ↦ Polynomial.monic_X_sub_C a)]
    simp only [Polynomial.natDegree_sub_C, Polynomial.natDegree_X, Finset.sum_const,
        Finset.card_univ, Nat.nsmul_eq_mul, mul_one]
  have hcard : 2 ≤ Fintype.card K := Fintype.one_lt_card
  have hdeg : p.degree ≠ 0 := by
    have hlt : (1 : Polynomial K).degree <
        (∏ a : K, (Polynomial.X - Polynomial.C a)).degree := by
      rw [Polynomial.degree_one, Polynomial.degree_eq_natDegree hprod_monic.ne_zero, hprod_deg]
      exact_mod_cast (by omega : 0 < Fintype.card K)
    rw [Polynomial.degree_add_eq_right_of_degree_lt hlt,
      Polynomial.degree_eq_natDegree hprod_monic.ne_zero, hprod_deg]
    exact_mod_cast (by omega : Fintype.card K ≠ 0)
  obtain ⟨r, hr⟩ := IsAlgClosed.exists_root p hdeg
  have hprod_eval : Polynomial.eval r (∏ a : K, (Polynomial.X - Polynomial.C a)) = 0 := by
    rw [Polynomial.eval_prod]
    exact Finset.prod_eq_zero (Finset.mem_univ r) (by simp)
  have h10 : (1 : K) = 0 := by
    have := hr
    rw [Polynomial.IsRoot.def, Polynomial.eval_add, Polynomial.eval_one, hprod_eval, add_zero]
      at this
    exact this
  exact one_ne_zero h10

private abbrev QBar : Type := AlgebraicClosure ℚ

private local instance : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩

private abbrev F2Bar : Type := AlgebraicClosure (ZMod 2)

private theorem f2Bar_char_two (x : F2Bar) : x + x = 0 := by
  have h2 : (2 : F2Bar) = 0 := by
    have h0 : (2 : ZMod 2) = 0 := rfl
    have hmap := congrArg (algebraMap (ZMod 2) F2Bar) h0
    rwa [map_ofNat, map_zero] at hmap
  calc x + x = (2 : F2Bar) * x := by ring
    _ = 0 * x := by rw [h2]
    _ = 0 := zero_mul x

private theorem gl_torsion_f2Bar (n : ℕ) (A : GL (Fin n) F2Bar) :
    ∃ m : ℕ, 0 < m ∧ A ^ m = 1 := by
  classical
  let s : Finset F2Bar := Finset.univ.image fun p : Fin n × Fin n ↦ A.val p.1 p.2
  let R : Subalgebra (ZMod 2) F2Bar := Algebra.adjoin (ZMod 2) (s : Set F2Bar)
  have : Module.Finite (ZMod 2) R := by
    have hint : ∀ x ∈ s, IsIntegral (ZMod 2) x := fun x _ ↦
      (Algebra.IsAlgebraic.isAlgebraic (R := ZMod 2) x).isIntegral
    have : IsNoetherian (ZMod 2) R := isNoetherian_adjoin_finset s hint
    exact Module.IsNoetherian.finite (ZMod 2) R
  have : Finite R := Module.finite_of_finite (ZMod 2)
  have hmem : ∀ m : ℕ, ∀ i j : Fin n, (A ^ m).val i j ∈ R := by
    intro m
    induction m with
    | zero =>
      intro i j
      change (1 : Matrix (Fin n) (Fin n) F2Bar) i j ∈ R
      by_cases hij : i = j
      · subst hij; simp only [Matrix.one_apply_eq, one_mem]
      · simp only [ne_eq, hij, not_false_eq_true, Matrix.one_apply_ne, zero_mem]
    | succ m ih =>
      intro i j
      have hmul : (A ^ (m + 1)).val i j = ∑ k : Fin n, (A ^ m).val i k * A.val k j := by
        rw [pow_succ]
        rfl
      rw [hmul]
      refine R.sum_mem fun k _ ↦ R.mul_mem (ih i k) ?_
      exact Algebra.subset_adjoin (Finset.mem_image.mpr ⟨(k, j), Finset.mem_univ _, rfl⟩)
  let f : ℕ → Matrix (Fin n) (Fin n) R := fun m i j ↦ ⟨(A ^ m).val i j, hmem m i j⟩
  obtain ⟨a, b, hne, hab⟩ := Finite.exists_ne_map_eq_of_infinite f
  have hpow : A ^ a = A ^ b := by
    apply Units.ext
    ext i j
    exact congrArg Subtype.val (congrFun (congrFun hab i) j)
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · refine ⟨b - a, by omega, ?_⟩
    have h1 : A ^ a * A ^ (b - a) = A ^ a * 1 := by
      rw [← pow_add, Nat.add_sub_of_le (le_of_lt hlt), mul_one, hpow]
    exact mul_left_cancel h1
  · refine ⟨a - b, by omega, ?_⟩
    have h1 : A ^ b * A ^ (a - b) = A ^ b * 1 := by
      rw [← pow_add, Nat.add_sub_of_le (le_of_lt hlt), mul_one, hpow]
    exact mul_left_cancel h1

/-! #### Family 1: Infinite dihedral group `D_∞ ↷ ℤ` (`TBE-OP-6397`, `TBE-OP-6379`) -/

private structure DInf where
  shift : ℤ
  flip : Bool
  deriving DecidableEq

private def DInf.mul (a b : DInf) : DInf :=
  ⟨a.shift + if a.flip then -b.shift else b.shift, xor a.flip b.flip⟩

private instance : Group DInf where
  mul := DInf.mul
  one := ⟨0, false⟩
  inv a := ⟨if a.flip then a.shift else -a.shift, a.flip⟩
  mul_assoc a b c := by
    cases a with | mk sa fa =>
    cases b with | mk sb fb =>
    cases c with | mk sc fc =>
    cases fa <;> cases fb <;> cases fc <;>
      exact congrArg₂ DInf.mk (by dsimp [HMul.hMul, Mul.mul, DInf.mul]; omega) rfl
  one_mul a := by
    cases a with | mk sa fa =>
    exact congrArg₂ DInf.mk (by change 0 + sa = sa; omega) (Bool.false_xor fa)
  mul_one a := by
    cases a with | mk sa fa =>
    cases fa
    · exact congrArg₂ DInf.mk (by change sa + 0 = sa; omega) rfl
    · exact congrArg₂ DInf.mk (by change sa + -0 = sa; omega) rfl
  inv_mul_cancel a := by
    cases a with | mk sa fa =>
    cases fa
    · exact congrArg₂ DInf.mk (by change -sa + sa = 0; omega) rfl
    · exact congrArg₂ DInf.mk (by change sa + -sa = 0; omega) rfl

private instance : MulAction DInf ℤ where
  smul a x := (if a.flip then -x else x) + a.shift
  one_smul x := by change (if false then -x else x) + 0 = x; simp only [Bool.false_eq_true,
      ↓reduceIte, add_zero]
  mul_smul a b x := by
    cases a with | mk sa fa =>
    cases b with | mk sb fb =>
    cases fa <;> cases fb <;>
      · dsimp [HSMul.hSMul, SMul.smul, HMul.hMul, Mul.mul, DInf.mul]; omega

private instance : Countable DInf :=
  Function.Injective.countable (f := fun a : DInf ↦ (a.shift, a.flip))
    fun ⟨_, _⟩ ⟨_, _⟩ h ↦ by cases h; rfl

private abbrev dInfData : ActionData where
  G := DInf
  X := ℤ
  instGroup := inferInstance
  instCountG := inferInstance
  instMulAction := inferInstance
  instCountX := inferInstance
  instInfX := inferInstance
  faithful a ha := by
    cases a with | mk s f =>
    cases f
    · have h0 := ha 0
      change 0 + s = 0 at h0
      have hs : s = 0 := by omega
      subst hs; rfl
    · have h0 := ha 0
      have h1 := ha 1
      change -0 + s = 0 at h0
      change -1 + s = 1 at h1
      omega
  transitive x y := ⟨⟨y - x, false⟩, by change x + (y - x) = y; omega⟩
  noncover F hF := by
    classical
    have hfin : ∀ a ∈ F, {x : ℤ | a • x = x}.Finite := by
      intro a ha
      have ha1 : a ≠ 1 := hF a ha
      cases a with | mk s f =>
      cases f
      · have hs : s ≠ 0 := fun h ↦ ha1 (by subst h; rfl)
        have hem : {x : ℤ | (⟨s, false⟩ : DInf) • x = x} = ∅ := by
          ext x; change x + s = x ↔ False; exact ⟨fun h ↦ by omega, False.elim⟩
        rw [hem]; exact finite_empty
      · refine (finite_singleton (s / 2)).subset fun x hx ↦ ?_
        change -x + s = x at hx
        have h2 : s = 2 * x := by omega
        change x = s / 2
        rw [h2]
        exact (Int.mul_ediv_cancel_left x (by decide)).symm
    simpa [compl_eq_univ_sdiff] using
      (infinite_univ (α := ℤ)).sdiff (F.finite_toSet.biUnion hfin)
  noInvAut := noInvolutionAut_of_noncomm_involution fun g hne ↦ by
    cases g with | mk s f =>
    cases f
    · have hs : s ≠ 0 := by
        intro h; subst h; exact hne rfl
      refine ⟨⟨0, true⟩, rfl, fun h ↦ ?_⟩
      have hsh := congrArg DInf.shift h
      change 0 + -s = s + 0 at hsh
      omega
    · exfalso; exact hne rfl

private theorem dInf_not_abelian : ∃ a b : DInf, a * b ≠ b * a :=
  ⟨⟨1, false⟩, ⟨0, true⟩, fun h ↦ by
    have := congrArg DInf.shift h
    change (1 : ℤ) + 0 = 0 + -1 at this
    omega⟩

private theorem dInf_not_torsion : ∃ g : DInf, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := by
  refine ⟨⟨1, false⟩, fun n hn heq ↦ ?_⟩
  have hpow : ∀ k : ℕ, (⟨1, false⟩ : DInf) ^ k = ⟨k, false⟩ := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [pow_succ, ih]
      exact congrArg₂ DInf.mk (by change (k : ℤ) + 1 = ((k + 1 : ℕ) : ℤ); omega) rfl
  have heq' : (⟨n, false⟩ : DInf) = 1 := (hpow n).symm.trans heq
  have hsh := congrArg DInf.shift heq'
  change (n : ℤ) = 0 at hsh
  omega

private theorem dInf_bihomogeneous : ∀ x y : ℤ, ∃ g : DInf, g • x = y ∧ g • y = x :=
  fun x y ↦ ⟨⟨x + y, true⟩, by change -x + (x + y) = y; omega,
    by change -y + (x + y) = x; omega⟩

private theorem dInf_not_s2h :
    ∃ x₁ x₂ y₁ y₂ : ℤ, x₁ ≠ x₂ ∧ y₁ ≠ y₂ ∧ ∀ g : DInf, g • x₁ = y₁ → g • x₂ ≠ y₂ := by
  refine ⟨0, 1, 0, 2, by omega, by omega, fun g h1 h2 ↦ ?_⟩
  cases g with | mk s f =>
  cases f
  · change 0 + s = 0 at h1; change 1 + s = 2 at h2; omega
  · change -0 + s = 0 at h1; change -1 + s = 2 at h2; omega

private theorem dInf_not_hfpp : ∃ g : DInf, ∀ x : ℤ, g • x ≠ x :=
  ⟨⟨1, false⟩, fun x h ↦ by change x + 1 = x at h; omega⟩

private def dInfTransSubgroup : Subgroup dInfData.G where
  carrier := {g | g.flip = false}
  mul_mem' {a b} ha hb := by
    change xor a.flip b.flip = false; rw [ha, hb]; rfl
  one_mem' := rfl
  inv_mem' {a} ha := ha

/-! #### Family 2: Affine group `Aff(𝔽̄₂) ↷ 𝔽̄₂` (`TBE-OP-6361`, `TBE-OP-6355`) -/

private structure AffF2 where
  lin : F2Barˣ
  trans : F2Bar

private theorem AffF2.ext' {a b : AffF2} (h1 : a.lin = b.lin) (h2 : a.trans = b.trans) :
    a = b := by
  cases a; cases b; simp_all only

private instance : Group AffF2 where
  mul a b := ⟨a.lin * b.lin, (a.lin : F2Bar) * b.trans + a.trans⟩
  one := ⟨1, 0⟩
  inv a := ⟨a.lin⁻¹, -((a.lin⁻¹ : F2Barˣ) : F2Bar) * a.trans⟩
  mul_assoc a b c := AffF2.ext' (mul_assoc _ _ _) (by
    change ((a.lin * b.lin : F2Barˣ) : F2Bar) * c.trans +
      ((a.lin : F2Bar) * b.trans + a.trans) =
      (a.lin : F2Bar) * ((b.lin : F2Bar) * c.trans + b.trans) + a.trans
    rw [Units.val_mul]; ring)
  one_mul a := AffF2.ext' (one_mul _) (by
    change (1 : F2Bar) * a.trans + 0 = a.trans; ring)
  mul_one a := AffF2.ext' (mul_one _) (by
    change (a.lin : F2Bar) * 0 + a.trans = a.trans; ring)
  inv_mul_cancel a := AffF2.ext' (inv_mul_cancel _) (by
    change ((a.lin⁻¹ : F2Barˣ) : F2Bar) * a.trans + -((a.lin⁻¹ : F2Barˣ) : F2Bar) * a.trans = 0
    ring)

private instance : MulAction AffF2 F2Bar where
  smul a x := (a.lin : F2Bar) * x + a.trans
  one_smul x := by change (1 : F2Bar) * x + 0 = x; simp only [one_mul, add_zero]
  mul_smul a b x := by
    change ((a.lin * b.lin : F2Barˣ) : F2Bar) * x +
      ((a.lin : F2Bar) * b.trans + a.trans) =
      (a.lin : F2Bar) * ((b.lin : F2Bar) * x + b.trans) + a.trans
    rw [Units.val_mul]; ring

private instance : Countable F2Bar := countable_algClosure (ZMod 2)
private instance : Infinite F2Bar := infinite_of_isAlgClosed F2Bar
private instance : Countable QBar := countable_algClosure ℚ
private instance : Infinite QBar := infinite_of_isAlgClosed QBar

private instance : Countable AffF2 :=
  have : Countable F2Barˣ :=
    Function.Injective.countable (f := fun u : F2Barˣ ↦ (u : F2Bar)) Units.val_injective
  Function.Injective.countable (f := fun a : AffF2 ↦ (a.lin, a.trans))
    fun _ _ h ↦ AffF2.ext' (congrArg Prod.fst h) (congrArg Prod.snd h)

private abbrev affF2Data : ActionData where
  G := AffF2
  X := F2Bar
  instGroup := inferInstance
  instCountG := inferInstance
  instMulAction := inferInstance
  instCountX := inferInstance
  instInfX := inferInstance
  faithful a ha := by
    have h0 : a.trans = 0 := by
      have := ha 0
      change (a.lin : F2Bar) * 0 + a.trans = 0 at this
      simpa only [mul_zero, zero_add] using this
    have h1 : (a.lin : F2Bar) = 1 := by
      have := ha 1
      change (a.lin : F2Bar) * 1 + a.trans = 1 at this
      rwa [mul_one, h0, add_zero] at this
    exact AffF2.ext' (Units.ext h1) h0
  transitive x y := ⟨⟨1, y - x⟩, by change 1 * x + (y - x) = y; ring⟩
  noncover F hF := by
    classical
    have hfin : ∀ a ∈ F, {x : F2Bar | a • x = x}.Finite := by
      intro a ha
      have ha1 : a ≠ 1 := hF a ha
      by_cases hlin : (a.lin : F2Bar) = 1
      · have htr : a.trans ≠ 0 := fun h ↦ ha1 (AffF2.ext' (Units.ext hlin) h)
        have hem : {x : F2Bar | a • x = x} = ∅ := by
          ext x
          change (a.lin : F2Bar) * x + a.trans = x ↔ False
          rw [hlin, one_mul]
          constructor
          · intro hx; exact htr (by linear_combination hx)
          · exact False.elim
        rw [hem]; exact finite_empty
      · have hsub : (a.lin : F2Bar) - 1 ≠ 0 := sub_ne_zero.mpr hlin
        refine (finite_singleton (-a.trans / ((a.lin : F2Bar) - 1))).subset fun x hx ↦ ?_
        change (a.lin : F2Bar) * x + a.trans = x at hx
        change x = -a.trans / ((a.lin : F2Bar) - 1)
        rw [eq_div_iff hsub]
        linear_combination hx
    simpa [compl_eq_univ_sdiff] using
      (infinite_univ (α := F2Bar)).sdiff (F.finite_toSet.biUnion hfin)
  noInvAut := noInvolutionAut_of_noncomm_involution fun g hne ↦ by
    have hlin : (g.lin : F2Bar) ≠ 1 := by
      intro hl
      have hlin1 : g.lin = 1 := Units.ext hl
      apply hne
      apply AffF2.ext'
      · change g.lin = g.lin⁻¹; rw [hlin1, inv_one]
      · change g.trans = -((g.lin⁻¹ : F2Barˣ) : F2Bar) * g.trans
        rw [hlin1, inv_one, Units.val_one, neg_mul, one_mul]
        have := f2Bar_char_two g.trans
        linear_combination this
    refine ⟨⟨1, 1⟩, ?_, ?_⟩
    · exact AffF2.ext' (mul_one 1) (by
        change (1 : F2Bar) * 1 + 1 = 0
        simpa only [mul_one] using f2Bar_char_two 1)
    · intro hcomm
      have htr := congrArg AffF2.trans hcomm
      change (1 : F2Bar) * g.trans + 1 = (g.lin : F2Bar) * 1 + g.trans at htr
      apply hlin
      linear_combination -htr

private theorem affF2_torsion : ∀ g : affF2Data.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  intro g
  let M : Matrix (Fin 2) (Fin 2) F2Bar := ![![(g.lin : F2Bar), g.trans], ![0, 1]]
  let Minv : Matrix (Fin 2) (Fin 2) F2Bar :=
    ![![((g.lin⁻¹ : F2Barˣ) : F2Bar), -((g.lin⁻¹ : F2Barˣ) : F2Bar) * g.trans], ![0, 1]]
  have h1 : M * Minv = 1 := by
    ext i j
    rw [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [M, Minv]
  have h2 : Minv * M = 1 := by
    ext i j
    rw [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [M, Minv]
  let A : GL (Fin 2) F2Bar := ⟨M, Minv, h1, h2⟩
  obtain ⟨m, hm, hAm⟩ := gl_torsion_f2Bar 2 A
  have hpow : ∀ k : ℕ, (A ^ k).val 0 0 = ((g ^ k).lin : F2Bar) ∧
      (A ^ k).val 0 1 = (g ^ k).trans ∧ (A ^ k).val 1 0 = 0 ∧ (A ^ k).val 1 1 = 1 := by
    intro k
    induction k with
    | zero => exact ⟨rfl, rfl, rfl, rfl⟩
    | succ k ih =>
      obtain ⟨h00, h01, h10, h11⟩ := ih
      have hmul : ∀ i j : Fin 2, (A ^ (k + 1)).val i j =
          (A ^ k).val i 0 * M 0 j + (A ^ k).val i 1 * M 1 j := fun i j ↦ by
        rw [pow_succ]
        change ((A ^ k).val * M) i j = _
        rw [Matrix.mul_apply, Fin.sum_univ_two]
      have hgmul_lin : ((g ^ (k + 1)).lin : F2Bar) = ((g ^ k).lin : F2Bar) * (g.lin : F2Bar) := by
        rw [pow_succ]; rfl
      have hgmul_tr : (g ^ (k + 1)).trans = ((g ^ k).lin : F2Bar) * g.trans + (g ^ k).trans := by
        rw [pow_succ]; rfl
      refine ⟨?_, ?_, ?_, ?_⟩
      · rw [hmul, hgmul_lin, h00, h01]; simp only [Fin.isValue, Matrix.cons_val',
          Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, mul_zero, add_zero, M]
      · rw [hmul, hgmul_tr, h00, h01]; simp only [Fin.isValue, Matrix.cons_val',
          Matrix.cons_val_one, Matrix.cons_val_fin_one, Matrix.cons_val_zero, mul_one, M]
      · rw [hmul, h10, h11]; simp only [Fin.isValue, Matrix.cons_val', Matrix.cons_val_zero,
          Matrix.cons_val_fin_one, zero_mul, Matrix.cons_val_one, mul_zero, add_zero, M]
      · rw [hmul, h10, h11]; simp only [Fin.isValue, Matrix.cons_val', Matrix.cons_val_one,
          Matrix.cons_val_fin_one, Matrix.cons_val_zero, zero_mul, mul_one, zero_add, M]
  refine ⟨m, hm, ?_⟩
  obtain ⟨h00, h01, _, _⟩ := hpow m
  rw [hAm] at h00 h01
  exact AffF2.ext' (Units.ext (by change ((g ^ m).lin : F2Bar) = 1; exact h00.symm))
    (by change (g ^ m).trans = 0; exact h01.symm)

private theorem affF2_s2h :
    ∀ x₁ x₂ y₁ y₂ : affF2Data.X, x₁ ≠ x₂ → y₁ ≠ y₂ →
      ∃ g : affF2Data.G, g • x₁ = y₁ ∧ g • x₂ = y₂ := by
  intro x₁ x₂ y₁ y₂ hx hy
  have hdx : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr hx.symm
  have hdy : y₂ - y₁ ≠ 0 := sub_ne_zero.mpr hy.symm
  let a : F2Barˣ := Units.mk0 ((y₂ - y₁) / (x₂ - x₁)) (div_ne_zero hdy hdx)
  refine ⟨⟨a, y₁ - (a : F2Bar) * x₁⟩, ?_, ?_⟩
  · change (a : F2Bar) * x₁ + (y₁ - (a : F2Bar) * x₁) = y₁; ring
  · change (a : F2Bar) * x₂ + (y₁ - (a : F2Bar) * x₁) = y₂
    have ha : (a : F2Bar) * (x₂ - x₁) = y₂ - y₁ := by
      change ((y₂ - y₁) / (x₂ - x₁)) * (x₂ - x₁) = y₂ - y₁
      exact div_mul_cancel₀ _ hdx
    linear_combination ha

private theorem affF2_not_hfpp : ∃ g : affF2Data.G, ∀ x : affF2Data.X, g • x ≠ x :=
  ⟨⟨1, 1⟩, fun x h ↦ by
    change (1 : F2Bar) * x + 1 = x at h
    exact one_ne_zero (by linear_combination h)⟩

private def affF2TransSubgroup : Subgroup affF2Data.G where
  carrier := {g | g.lin = 1}
  mul_mem' {a b} ha hb := by change a.lin * b.lin = 1; rw [ha, hb, mul_one]
  one_mem' := rfl
  inv_mem' {a} ha := by change a.lin⁻¹ = 1; rw [ha, inv_one]

/-! #### Family 3: `PGL₂(K) ↷ Option K` (`TBE-OP-6364`, `TBE-OP-6358`) -/

open Classical in
private noncomputable def mobiusFun {K : Type*} [Field K] (A : Matrix (Fin 2) (Fin 2) K) :
    Option K → Option K
  | none => if A 1 0 = 0 then none else some (A 0 0 / A 1 0)
  | some x =>
      let den := A 1 0 * x + A 1 1
      if den = 0 then none else some ((A 0 0 * x + A 0 1) / den)

private theorem mobiusFun_mul {K : Type*} [Field K] (A B : GL (Fin 2) K) (p : Option K) :
    mobiusFun (A.val * B.val) p = mobiusFun A.val (mobiusFun B.val p) := by
  have hdetA : A.val 0 0 * A.val 1 1 - A.val 0 1 * A.val 1 0 ≠ 0 := by
    have := Matrix.isUnit_det_of_invertible A.val
    rw [Matrix.det_fin_two] at this
    exact this.ne_zero
  have hdetB : B.val 0 0 * B.val 1 1 - B.val 0 1 * B.val 1 0 ≠ 0 := by
    have := Matrix.isUnit_det_of_invertible B.val
    rw [Matrix.det_fin_two] at this
    exact this.ne_zero
  have h00 : (A.val * B.val) 0 0 = A.val 0 0 * B.val 0 0 + A.val 0 1 * B.val 1 0 := by
    rw [Matrix.mul_apply, Fin.sum_univ_two]
  have h01 : (A.val * B.val) 0 1 = A.val 0 0 * B.val 0 1 + A.val 0 1 * B.val 1 1 := by
    rw [Matrix.mul_apply, Fin.sum_univ_two]
  have h10 : (A.val * B.val) 1 0 = A.val 1 0 * B.val 0 0 + A.val 1 1 * B.val 1 0 := by
    rw [Matrix.mul_apply, Fin.sum_univ_two]
  have h11 : (A.val * B.val) 1 1 = A.val 1 0 * B.val 0 1 + A.val 1 1 * B.val 1 1 := by
    rw [Matrix.mul_apply, Fin.sum_univ_two]
  cases p with
  | none =>
    simp only [mobiusFun]
    rw [h00, h10]
    by_cases hB10 : B.val 1 0 = 0
    · have hB00 : B.val 0 0 ≠ 0 := by intro h; simp only [Fin.isValue, h, zero_mul, hB10, mul_zero,
        sub_self, ne_eq, not_true_eq_false] at hdetB
      simp only [hB10, mul_zero, add_zero, ↓reduceIte]
      by_cases hA10 : A.val 1 0 = 0
      · simp only [Fin.isValue, hA10, zero_mul, hB10, mul_zero, add_zero, ↓reduceIte]
      · have hprod : A.val 1 0 * B.val 0 0 ≠ 0 := mul_ne_zero hA10 hB00
        simp only [hB10, mul_zero, add_zero, hprod, hA10, ↓reduceIte, Option.some.injEq]
        field_simp
    · simp only [hB10, ↓reduceIte]
      set den := A.val 1 0 * (B.val 0 0 / B.val 1 0) + A.val 1 1
      have hden_eq : A.val 1 0 * B.val 0 0 + A.val 1 1 * B.val 1 0 = den * B.val 1 0 := by
        dsimp only [Fin.isValue, den]; rw [add_mul, mul_assoc, div_mul_cancel₀ _ hB10]
      by_cases hden0 : den = 0
      · simp only [Fin.isValue, hden_eq, hden0, zero_mul, ↓reduceIte]
      · have hne : A.val 1 0 * B.val 0 0 + A.val 1 1 * B.val 1 0 ≠ 0 := by
          rw [hden_eq]; exact mul_ne_zero hden0 hB10
        simp only [hne, hden0, ↓reduceIte, Option.some.injEq]
        dsimp only [Fin.isValue, den]; field_simp
  | some x =>
    simp only [mobiusFun]
    rw [h00, h01, h10, h11]
    set denB := B.val 1 0 * x + B.val 1 1
    set numB := B.val 0 0 * x + B.val 0 1
    by_cases hdenB : denB = 0
    · have hnumB : numB ≠ 0 := by
        intro hnum
        have h1 : B.val 0 0 * x + B.val 0 1 = 0 := hnum
        have h2 : B.val 1 0 * x + B.val 1 1 = 0 := hdenB
        apply hdetB
        by_cases hx : x = 0
        · simp [hx] at h1 h2; simp [h1, h2]
        · have : (B.val 0 0 * B.val 1 1 - B.val 0 1 * B.val 1 0) * x = 0 := by
            linear_combination B.val 1 1 * h1 - B.val 0 1 * h2
          exact (mul_eq_zero.mp this).resolve_right hx
      have hdenAB : (A.val 1 0 * B.val 0 0 + A.val 1 1 * B.val 1 0) * x +
          (A.val 1 0 * B.val 0 1 + A.val 1 1 * B.val 1 1) = A.val 1 0 * numB := by
        linear_combination A.val 1 1 * hdenB
      have hnumAB : (A.val 0 0 * B.val 0 0 + A.val 0 1 * B.val 1 0) * x +
          (A.val 0 0 * B.val 0 1 + A.val 0 1 * B.val 1 1) = A.val 0 0 * numB := by
        linear_combination A.val 0 1 * hdenB
      simp only [hdenB, ↓reduceIte]
      rw [hdenAB, hnumAB]
      by_cases hA10 : A.val 1 0 = 0
      · simp only [Fin.isValue, hA10, zero_mul, ↓reduceIte]
      · simp only [mul_ne_zero hA10 hnumB, hA10, ↓reduceIte, Option.some.injEq]
        field_simp
    · simp only [hdenB, ↓reduceIte]
      set denA := A.val 1 0 * (numB / denB) + A.val 1 1
      have hden_eq : (A.val 1 0 * B.val 0 0 + A.val 1 1 * B.val 1 0) * x +
          (A.val 1 0 * B.val 0 1 + A.val 1 1 * B.val 1 1) = denA * denB := by
        have hstep : denA * denB = A.val 1 0 * numB + A.val 1 1 * denB := by
          dsimp only [Fin.isValue, denA]; rw [add_mul, mul_assoc, div_mul_cancel₀ _ hdenB]
        rw [hstep]; dsimp only [Fin.isValue, numB, denB]; ring
      have hnum_eq : (A.val 0 0 * B.val 0 0 + A.val 0 1 * B.val 1 0) * x +
          (A.val 0 0 * B.val 0 1 + A.val 0 1 * B.val 1 1) =
          (A.val 0 0 * (numB / denB) + A.val 0 1) * denB := by
        have hstep : (A.val 0 0 * (numB / denB) + A.val 0 1) * denB =
            A.val 0 0 * numB + A.val 0 1 * denB := by
          rw [add_mul, mul_assoc, div_mul_cancel₀ _ hdenB]
        rw [hstep]; dsimp only [Fin.isValue, numB, denB]; ring
      by_cases hdenA : denA = 0
      · simp only [Fin.isValue, hden_eq, hdenA, zero_mul, ↓reduceIte]
      · have hne : (A.val 1 0 * B.val 0 0 + A.val 1 1 * B.val 1 0) * x +
            (A.val 1 0 * B.val 0 1 + A.val 1 1 * B.val 1 1) ≠ 0 := by
          rw [hden_eq]; exact mul_ne_zero hdenA hdenB
        simp only [hne, hdenA, ↓reduceIte, Option.some.injEq]
        rw [hnum_eq, hden_eq, mul_div_mul_right _ _ hdenB]

private theorem mobiusFun_one {K : Type*} [Field K] (p : Option K) :
    mobiusFun (1 : Matrix (Fin 2) (Fin 2) K) p = p := by
  cases p <;> simp [mobiusFun]

private noncomputable def mobiusHom (K : Type*) [Field K] :
    GL (Fin 2) K →* Equiv.Perm (Option K) where
  toFun A :=
    { toFun := mobiusFun A.val
      invFun := mobiusFun (A⁻¹).val
      left_inv := fun p ↦ by
        rw [← mobiusFun_mul A⁻¹ A p,
          show (A⁻¹).val * A.val = 1 from congrArg Units.val (inv_mul_cancel A)]
        exact mobiusFun_one p
      right_inv := fun p ↦ by
        rw [← mobiusFun_mul A A⁻¹ p,
          show A.val * (A⁻¹).val = 1 from congrArg Units.val (mul_inv_cancel A)]
        exact mobiusFun_one p }
  map_one' := Equiv.ext mobiusFun_one
  map_mul' A B := Equiv.ext fun p ↦ mobiusFun_mul A B p

private abbrev PGL2 (K : Type*) [Field K] : Type _ := (mobiusHom K).range

private noncomputable def mkGL2 {K : Type*} [Field K] (a b c d : K) (h : a * d - b * c ≠ 0) :
    GL (Fin 2) K :=
  let Δ := a * d - b * c
  let M : Matrix (Fin 2) (Fin 2) K := ![![a, b], ![c, d]]
  let Minv : Matrix (Fin 2) (Fin 2) K := ![![d / Δ, -b / Δ], ![-c / Δ, a / Δ]]
  ⟨M, Minv,
    by
      have hΔ : Δ ≠ 0 := h
      ext i j; rw [Matrix.mul_apply, Fin.sum_univ_two]
      fin_cases i <;> fin_cases j
      · change a * (d / Δ) + b * (-c / Δ) = 1; field_simp [hΔ]; dsimp only [Δ]; ring
      · change a * (-b / Δ) + b * (a / Δ) = 0; field_simp [hΔ]; ring
      · change c * (d / Δ) + d * (-c / Δ) = 0; field_simp [hΔ]; ring
      · change c * (-b / Δ) + d * (a / Δ) = 1; field_simp [hΔ]; dsimp only [Δ]; ring,
    by
      have hΔ : Δ ≠ 0 := h
      ext i j; rw [Matrix.mul_apply, Fin.sum_univ_two]
      fin_cases i <;> fin_cases j
      · change (d / Δ) * a + (-b / Δ) * c = 1; field_simp [hΔ]; dsimp only [Δ]; ring
      · change (d / Δ) * b + (-b / Δ) * d = 0; field_simp [hΔ]; ring
      · change (-c / Δ) * a + (a / Δ) * c = 0; field_simp [hΔ]; ring
      · change (-c / Δ) * b + (a / Δ) * d = 1; field_simp [hΔ]; dsimp only [Δ]; ring⟩

private theorem pgl2_fix_finite {K : Type*} [Field K] (g : PGL2 K) (hg : g ≠ 1) :
    {p : Option K | g.val p = p}.Finite := by
  classical
  obtain ⟨A, hA⟩ := g.property
  have hne : mobiusHom K A ≠ 1 := fun h1 ↦ hg (Subtype.ext (hA.symm.trans h1))
  have hnotscalar : A.val 1 0 ≠ 0 ∨ A.val 0 1 ≠ 0 ∨ A.val 0 0 ≠ A.val 1 1 := by
    by_contra h
    push Not at h
    obtain ⟨h10, h01, h00⟩ := h
    have h11 : A.val 1 1 ≠ 0 := by
      have hd := (Matrix.isUnit_det_of_invertible A.val).ne_zero
      rw [Matrix.det_fin_two] at hd
      intro h0; simp only [Fin.isValue, h00, h0, mul_zero, h10, sub_self, ne_eq,
          not_true_eq_false] at hd
    apply hne
    apply Equiv.ext
    intro p
    cases p with
    | none => simp only [mobiusHom, Matrix.coe_units_inv, MonoidHom.coe_mk, OneHom.coe_mk,
        Equiv.coe_fn_mk, mobiusFun, Fin.isValue, h10, ↓reduceIte, Equiv.Perm.coe_one, id_eq]
    | some x =>
      simp only [mobiusHom, mobiusFun, MonoidHom.coe_mk, OneHom.coe_mk, Equiv.coe_fn_mk,
        Equiv.Perm.one_apply, h10, h01, h00, zero_mul, zero_add, add_zero, h11, ↓reduceIte,
        Option.some.injEq]
      exact mul_div_cancel_left₀ x h11
  let poly : Polynomial K :=
    Polynomial.C (A.val 1 0) * Polynomial.X ^ 2 +
    Polynomial.C (A.val 1 1 - A.val 0 0) * Polynomial.X - Polynomial.C (A.val 0 1)
  have hpoly0 : poly ≠ 0 := by
    intro hp0
    have hc2 : A.val 1 0 = 0 := by
      have : poly.coeff 2 = 0 := by rw [hp0, Polynomial.coeff_zero]
      simpa [poly] using this
    have hc1 : A.val 1 1 - A.val 0 0 = 0 := by
      have : poly.coeff 1 = 0 := by rw [hp0, Polynomial.coeff_zero]
      simpa [poly] using this
    have hc0 : A.val 0 1 = 0 := by
      have : poly.coeff 0 = 0 := by rw [hp0, Polynomial.coeff_zero]
      simpa [poly] using this
    rcases hnotscalar with h | h | h
    · exact h hc2
    · exact h hc0
    · exact h (sub_eq_zero.mp hc1).symm
  let S : Set (Option K) := {none} ∪ (Option.some '' (poly.roots.toFinset : Set K))
  refine ((finite_singleton none).union (poly.roots.toFinset.finite_toSet.image Option.some)).subset
    ?_
  intro p hp
  have hp' : mobiusFun A.val p = p := by
    have : (mobiusHom K A) p = p := by rwa [hA]
    exact this
  cases p with
  | none => exact Or.inl rfl
  | some x =>
    right
    refine ⟨x, ?_, rfl⟩
    rw [Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_roots hpoly0, Polynomial.IsRoot.def]
    simp only [mobiusFun] at hp'
    by_cases hden : A.val 1 0 * x + A.val 1 1 = 0
    · simp only [Fin.isValue, hden, ↓reduceIte, reduceCtorEq] at hp'
    · simp only [hden, ↓reduceIte, Option.some.injEq] at hp'
      have hmul : (A.val 0 0 * x + A.val 0 1) = x * (A.val 1 0 * x + A.val 1 1) :=
        (div_eq_iff hden).mp hp'
      simp only [poly, Polynomial.eval_sub, Polynomial.eval_add, Polynomial.eval_mul,
        Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X]
      linear_combination -hmul

private theorem pgl2_noInvAut {K : Type*} [Field K] [Infinite K] : NoInvolutionAut (PGL2 K) := by
  apply noInvolutionAut_of_noncomm_involution
  obtain ⟨lam, hlam0, hlam1⟩ : ∃ lam : K, lam ≠ 0 ∧ lam ≠ 1 := by
    obtain ⟨lam, hlam⟩ := ((infinite_univ (α := K)).sdiff ({0, 1} : Set K).toFinite).nonempty
    exact ⟨lam, fun h ↦ hlam.2 (Or.inl h), fun h ↦ hlam.2 (Or.inr h)⟩
  let A1 : GL (Fin 2) K := mkGL2 0 1 1 0 (by simp)
  let Al : GL (Fin 2) K := mkGL2 0 lam 1 0 (by simpa using hlam0)
  let h1 : PGL2 K := ⟨mobiusHom K A1, ⟨A1, rfl⟩⟩
  let hl : PGL2 K := ⟨mobiusHom K Al, ⟨Al, rfl⟩⟩
  have hh1_sq : h1 * h1 = 1 := by
    apply Subtype.ext; apply Equiv.ext; intro p
    change mobiusFun A1.val (mobiusFun A1.val p) = p
    cases p with
    | none => simp only [mobiusFun, mkGL2, mul_zero, mul_one, zero_sub, zero_div, ne_eq,
        neg_eq_zero, one_ne_zero, not_false_eq_true, div_self, Fin.isValue, Matrix.cons_val',
        Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, ↓reduceIte, div_one,
        add_zero, A1]
    | some x =>
      by_cases hx : x = 0 <;> simp [A1, mkGL2, mobiusFun, hx]
  have hhl_sq : hl * hl = 1 := by
    apply Subtype.ext; apply Equiv.ext; intro p
    change mobiusFun Al.val (mobiusFun Al.val p) = p
    cases p with
    | none => simp only [mobiusFun, mkGL2, mul_zero, mul_one, zero_sub, zero_div, ne_eq,
        neg_eq_zero, hlam0, not_false_eq_true, div_self, neg_div_neg_eq, one_div, Fin.isValue,
        Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one,
        one_ne_zero, ↓reduceIte, div_one, add_zero, Al]
    | some x =>
      by_cases hx : x = 0
      · simp only [mobiusFun, mkGL2, mul_zero, mul_one, zero_sub, zero_div, neg_div_neg_eq,
          one_div, Fin.isValue, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one,
          Matrix.cons_val_one, hx, add_zero, ↓reduceIte, one_ne_zero, div_one, Al]
      · have hdiv : lam / x ≠ 0 := div_ne_zero hlam0 hx
        simp only [mobiusFun, mkGL2, mul_zero, mul_one, zero_sub, zero_div, neg_div_neg_eq,
            one_div, Fin.isValue, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one,
            Matrix.cons_val_one, one_mul, add_zero, hx, ↓reduceIte, zero_mul, zero_add, hdiv,
            div_div_cancel₀ hlam0, Al]
  intro g hne
  by_cases hc1 : h1 * g ≠ g * h1
  · exact ⟨h1, hh1_sq, hc1⟩
  · by_cases hcl : hl * g ≠ g * hl
    · exact ⟨hl, hhl_sq, hcl⟩
    · exfalso
      push Not at hc1 hcl
      obtain ⟨A, hA⟩ := g.property
      have hcomm_s : (hl * h1) * g = g * (hl * h1) := by
        calc (hl * h1) * g = hl * (h1 * g) := mul_assoc _ _ _
          _ = hl * (g * h1) := by rw [hc1]
          _ = (hl * g) * h1 := (mul_assoc _ _ _).symm
          _ = (g * hl) * h1 := by rw [hcl]
          _ = g * (hl * h1) := mul_assoc _ _ _
      have hs_app : ∀ p : Option K, (hl * h1).val p =
          match p with | none => none | some x => some (lam * x) := by
        intro p
        change mobiusFun Al.val (mobiusFun A1.val p) = _
        cases p with
        | none => simp [Al, A1, mkGL2, mobiusFun]
        | some x =>
          by_cases hx : x = 0
          · simp [Al, A1, mkGL2, mobiusFun, hx]
          · simp [Al, A1, mkGL2, mobiusFun, hx, div_eq_mul_inv]
      have hfix_s : ∀ p : Option K, (hl * h1).val p = p ↔ p = none ∨ p = some 0 := by
        intro p
        rw [hs_app]
        cases p with
        | none => simp only [reduceCtorEq, or_false]
        | some x =>
          simp only [Option.some.injEq, reduceCtorEq, false_or]
          constructor
          · intro hx
            have : (lam - 1) * x = 0 := by linear_combination hx
            exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hlam1)
          · rintro rfl; simp only [mul_zero]
      have hmap0inf : ∀ p : Option K, (p = none ∨ p = some 0) →
          g.val p = none ∨ g.val p = some 0 := by
        intro p hp
        rw [← hfix_s]
        have h1' := congrArg (fun k : PGL2 K ↦ k.val p) hcomm_s
        change (hl * h1).val (g.val p) = g.val ((hl * h1).val p) at h1'
        rwa [(hfix_s p).mpr hp] at h1'
      have hinf_or := hmap0inf none (Or.inl rfl)
      have h0_or := hmap0inf (some 0) (Or.inr rfl)
      have hdet : A.val 0 0 * A.val 1 1 - A.val 0 1 * A.val 1 0 ≠ 0 := by
        have := (Matrix.isUnit_det_of_invertible A.val).ne_zero
        rwa [Matrix.det_fin_two] at this
      have hmob : ∀ p, g.val p = mobiusFun A.val p := fun p ↦ by
        change g.val p = (mobiusHom K A) p; rw [hA]
      rcases hinf_or with hinf_inf | hinf_0
      · have h0_0 : g.val (some 0) = some 0 :=
          h0_or.resolve_left fun h ↦ by
            have := g.val.injective (h.trans hinf_inf.symm); simp only [reduceCtorEq] at this
        rw [hmob] at hinf_inf h0_0
        have h10 : A.val 1 0 = 0 := by
          by_contra h10; simp only [mobiusFun, Fin.isValue, h10, ↓reduceIte,
              reduceCtorEq] at hinf_inf
        have h11 : A.val 1 1 ≠ 0 := by
          intro h0; simp only [Fin.isValue, h0, mul_zero, h10, sub_self, ne_eq,
              not_true_eq_false] at hdet
        have h01 : A.val 0 1 = 0 := by
          have : A.val 0 1 / A.val 1 1 = 0 := by simpa only [Fin.isValue, div_eq_zero_iff, h11,
              or_false, mobiusFun, h10, mul_zero, zero_add, ↓reduceIte,
              Option.some.injEq] using h0_0
          exact (div_eq_zero_iff.mp this).resolve_right h11
        have h00 : A.val 0 0 ≠ 0 := by
          intro h0; simp only [Fin.isValue, h0, zero_mul, h10, mul_zero, sub_self, ne_eq,
              not_true_eq_false] at hdet
        have hcomm1 := congrArg (fun k : PGL2 K ↦ k.val (some 1)) hc1
        change h1.val (g.val (some 1)) = g.val (h1.val (some 1)) at hcomm1
        have hg1 : g.val (some 1) = some (A.val 0 0 / A.val 1 1) := by
          rw [hmob]; simp only [mobiusFun, Fin.isValue, h10, mul_one, zero_add, h11, ↓reduceIte,
              h01, add_zero]
        have hh11 : h1.val (some 1) = some 1 := by
          simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_zero, mul_one, zero_sub, zero_div,
              ne_eq, neg_eq_zero, one_ne_zero, not_false_eq_true, div_self, MonoidHom.coe_mk,
              OneHom.coe_mk, Equiv.coe_fn_mk, mobiusFun, Fin.isValue, Matrix.cons_val',
              Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, add_zero,
              ↓reduceIte, zero_add, A1, h1]
        rw [hg1, hh11, hg1] at hcomm1
        have hdiv_ne : A.val 0 0 / A.val 1 1 ≠ 0 := div_ne_zero h00 h11
        simp only [h1, A1, mkGL2, mobiusHom, mobiusFun, MonoidHom.coe_mk, OneHom.coe_mk,
          Equiv.coe_fn_mk, Matrix.cons_val_zero, Matrix.cons_val_one,
          one_mul, add_zero, zero_mul, zero_add, hdiv_ne, ↓reduceIte, Option.some.injEq] at hcomm1
        have hsq : (A.val 0 0 / A.val 1 1) ^ 2 = 1 := by
          field_simp [h00, h11] at hcomm1 ⊢
          linear_combination -hcomm1
        have hg2 : g * g = 1 := by
          apply Subtype.ext; apply Equiv.ext; intro p
          change g.val (g.val p) = p
          cases p with
          | none => simp only [hmob, mobiusFun, Fin.isValue, h10, ↓reduceIte]
          | some x =>
            simp only [hmob, mobiusFun, h10, h11, h01, zero_mul, zero_add, add_zero, ↓reduceIte,
              Option.some.injEq]
            have : A.val 0 0 * (A.val 0 0 * x / A.val 1 1) / A.val 1 1 =
                (A.val 0 0 / A.val 1 1) ^ 2 * x := by ring
            rw [this, hsq, one_mul]
        exact hne (eq_inv_of_mul_eq_one_left hg2)
      · have h0_inf : g.val (some 0) = none :=
          h0_or.resolve_right fun h ↦ by
            have := g.val.injective (h.trans hinf_0.symm); simp only [reduceCtorEq] at this
        rw [hmob] at hinf_0 h0_inf
        have h10 : A.val 1 0 ≠ 0 := by intro h; simp only [mobiusFun, Fin.isValue, h, ↓reduceIte,
            reduceCtorEq] at hinf_0
        have h00 : A.val 0 0 = 0 := by
          have : A.val 0 0 / A.val 1 0 = 0 := by simpa only [Fin.isValue, div_eq_zero_iff, h10,
              or_false, mobiusFun, ↓reduceIte, Option.some.injEq] using hinf_0
          exact (div_eq_zero_iff.mp this).resolve_right h10
        have h11 : A.val 1 1 = 0 := by
          by_contra h11; simp only [mobiusFun, Fin.isValue, mul_zero, zero_add, h11, ↓reduceIte,
              reduceCtorEq] at h0_inf
        have h01 : A.val 0 1 ≠ 0 := by intro h; simp only [Fin.isValue, h00, zero_mul, h, sub_self,
            ne_eq, not_true_eq_false] at hdet
        have hg2 : g * g = 1 := by
          apply Subtype.ext; apply Equiv.ext; intro p
          change g.val (g.val p) = p
          cases p with
          | none => simp only [hmob, mobiusFun, Fin.isValue, h10, ↓reduceIte, h00, zero_div,
              mul_zero, h11, add_zero]
          | some x =>
            by_cases hx : x = 0
            · simp only [hx, hmob, mobiusFun, Fin.isValue, mul_zero, h11, add_zero, ↓reduceIte,
                h10, h00, zero_div]
            · have hmul : A.val 1 0 * x ≠ 0 := mul_ne_zero h10 hx
              have hval : A.val 1 0 * (A.val 0 1 / (A.val 1 0 * x)) ≠ 0 :=
                mul_ne_zero h10 (div_ne_zero h01 hmul)
              simp only [hmob, mobiusFun, h00, h11, zero_mul, zero_add, add_zero, hmul, hval,
                ↓reduceIte, Option.some.injEq]
              field_simp
        exact hne (eq_inv_of_mul_eq_one_left hg2)

private theorem pgl2_s2h {K : Type*} [Field K] :
    ∀ x₁ x₂ y₁ y₂ : Option K, x₁ ≠ x₂ → y₁ ≠ y₂ →
      ∃ g : PGL2 K, g.val x₁ = y₁ ∧ g.val x₂ = y₂ := by
  have hto0 : ∀ u v : Option K, u ≠ v →
      ∃ g : PGL2 K, g.val u = some 0 ∧ g.val v = none := by
    intro u v huv
    cases u with
    | none =>
      cases v with
      | none => exact (huv rfl).elim
      | some b =>
        let A := mkGL2 0 1 1 (-b) (by simp)
        refine ⟨⟨mobiusHom K A, ⟨A, rfl⟩⟩, ?_, ?_⟩
        · simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_neg, zero_mul, neg_zero, mul_one,
            zero_sub, neg_div_neg_eq, div_one, ne_eq, neg_eq_zero, one_ne_zero, not_false_eq_true,
            div_self, zero_div, MonoidHom.coe_mk, OneHom.coe_mk, Equiv.coe_fn_mk, mobiusFun,
            Fin.isValue, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one,
            Matrix.cons_val_one, ↓reduceIte, A]
        · simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_neg, zero_mul, neg_zero, mul_one,
            zero_sub, neg_div_neg_eq, div_one, ne_eq, neg_eq_zero, one_ne_zero, not_false_eq_true,
            div_self, zero_div, MonoidHom.coe_mk, OneHom.coe_mk, Equiv.coe_fn_mk, mobiusFun,
            Fin.isValue, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one,
            Matrix.cons_val_one, one_mul, add_neg_cancel, ↓reduceIte, A]
    | some a =>
      cases v with
      | none =>
        let A := mkGL2 1 (-a) 0 1 (by simp)
        refine ⟨⟨mobiusHom K A, ⟨A, rfl⟩⟩, ?_, ?_⟩
        · simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_one, mul_zero, sub_zero, ne_eq,
            one_ne_zero, not_false_eq_true, div_self, neg_neg, div_one, neg_zero, MonoidHom.coe_mk,
            OneHom.coe_mk, Equiv.coe_fn_mk, mobiusFun, Fin.isValue, Matrix.cons_val',
            Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, zero_mul, zero_add,
            ↓reduceIte, one_mul, add_neg_cancel, A]
        · simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_one, mul_zero, sub_zero, ne_eq,
            one_ne_zero, not_false_eq_true, div_self, neg_neg, div_one, neg_zero, MonoidHom.coe_mk,
            OneHom.coe_mk, Equiv.coe_fn_mk, mobiusFun, Fin.isValue, Matrix.cons_val',
            Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, ↓reduceIte, A]
      | some b =>
        have hab : a ≠ b := fun h ↦ huv (congrArg Option.some h)
        let A := mkGL2 1 (-a) 1 (-b) (by
          intro h; apply hab; linear_combination h)
        refine ⟨⟨mobiusHom K A, ⟨A, rfl⟩⟩, ?_, ?_⟩
        · have hne : a + -b ≠ 0 := fun h ↦ hab (by linear_combination h)
          simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_neg, one_mul, mul_one,
              sub_neg_eq_add, neg_neg, one_div, MonoidHom.coe_mk, OneHom.coe_mk, Equiv.coe_fn_mk,
              mobiusFun, Fin.isValue, Matrix.cons_val', Matrix.cons_val_zero,
              Matrix.cons_val_fin_one, Matrix.cons_val_one, hne, ↓reduceIte, add_neg_cancel,
              zero_div, A]
        · simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_neg, one_mul, mul_one,
            sub_neg_eq_add, neg_neg, one_div, MonoidHom.coe_mk, OneHom.coe_mk, Equiv.coe_fn_mk,
            mobiusFun, Fin.isValue, Matrix.cons_val', Matrix.cons_val_zero,
            Matrix.cons_val_fin_one, Matrix.cons_val_one, add_neg_cancel, ↓reduceIte, A]
  intro x₁ x₂ y₁ y₂ hx hy
  obtain ⟨g₁, hg₁1, hg₁2⟩ := hto0 x₁ x₂ hx
  obtain ⟨g₂, hg₂1, hg₂2⟩ := hto0 y₁ y₂ hy
  refine ⟨g₂⁻¹ * g₁, ?_, ?_⟩
  · change g₂.val.symm (g₁.val x₁) = y₁
    rw [hg₁1, ← hg₂1, Equiv.symm_apply_apply]
  · change g₂.val.symm (g₁.val x₂) = y₂
    rw [hg₁2, ← hg₂2, Equiv.symm_apply_apply]

private theorem pgl2_hfpp {K : Type*} [Field K] [IsAlgClosed K] (g : PGL2 K) :
    ∃ p : Option K, g.val p = p := by
  obtain ⟨A, hA⟩ := g.property
  let f : Module.End K (Fin 2 → K) := Matrix.toLin' A.val
  obtain ⟨c, hc⟩ := Module.End.exists_eigenvalue f
  obtain ⟨v, hv⟩ := hc.exists_hasEigenvector
  have hv0 : v ≠ 0 := hv.2
  have hAv : A.val.mulVec v = c • v := by
    have := hv.apply_eq_smul
    simpa [f] using this
  have h0 : A.val 0 0 * v 0 + A.val 0 1 * v 1 = c * v 0 := by
    simpa only [Fin.isValue, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Pi.smul_apply,
        smul_eq_mul] using congrFun hAv 0
  have h1 : A.val 1 0 * v 0 + A.val 1 1 * v 1 = c * v 1 := by
    simpa only [Fin.isValue, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Pi.smul_apply,
        smul_eq_mul] using congrFun hAv 1
  have hc0 : c ≠ 0 := by
    intro hc0
    rw [hc0, zero_smul] at hAv
    have := congrArg (fun w ↦ (A⁻¹).val.mulVec w) hAv
    rw [Matrix.mulVec_mulVec,
      show (A⁻¹).val * A.val = 1 from congrArg Units.val (inv_mul_cancel A),
      Matrix.one_mulVec, Matrix.mulVec_zero] at this
    exact hv0 this
  by_cases hv1 : v 1 = 0
  · have hv0' : v 0 ≠ 0 := fun h ↦ hv0 (by ext i; fin_cases i <;> assumption)
    have h10 : A.val 1 0 = 0 := by
      simp only [Fin.isValue, hv1, mul_zero, add_zero, mul_eq_zero] at h1
      exact h1.resolve_right hv0'
    refine ⟨none, ?_⟩
    rw [← hA]
    simp only [mobiusHom, Matrix.coe_units_inv, MonoidHom.coe_mk, OneHom.coe_mk, Equiv.coe_fn_mk,
        mobiusFun, Fin.isValue, h10, ↓reduceIte]
  · refine ⟨some (v 0 / v 1), ?_⟩
    rw [← hA]
    have hden : A.val 1 0 * (v 0 / v 1) + A.val 1 1 = c := by
      field_simp [hv1]
      linear_combination h1
    have hnum : A.val 0 0 * (v 0 / v 1) + A.val 0 1 = c * (v 0 / v 1) := by
      field_simp [hv1]
      linear_combination h0
    simp only [mobiusHom, mobiusFun, MonoidHom.coe_mk, OneHom.coe_mk, Equiv.coe_fn_mk, hden, hc0,
      ↓reduceIte, hnum, Option.some.injEq]
    exact mul_div_cancel_left₀ _ hc0

private theorem pgl2_not_abelian {K : Type*} [Field K] :
    ∃ a b : PGL2 K, a * b ≠ b * a := by
  let A : GL (Fin 2) K := mkGL2 1 1 0 1 (by simp)
  let B : GL (Fin 2) K := mkGL2 0 1 1 0 (by simp)
  refine ⟨⟨mobiusHom K A, ⟨A, rfl⟩⟩, ⟨mobiusHom K B, ⟨B, rfl⟩⟩, fun h ↦ ?_⟩
  have hnone := congrArg (fun k : PGL2 K ↦ k.val none) h
  change mobiusFun A.val (mobiusFun B.val none) = mobiusFun B.val (mobiusFun A.val none) at hnone
  simp only [mobiusFun, mkGL2, mul_zero, mul_one, zero_sub, zero_div, ne_eq, neg_eq_zero,
      one_ne_zero, not_false_eq_true, div_self, Fin.isValue, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, ↓reduceIte, div_one,
      sub_zero, neg_zero, zero_add, Option.some.injEq, B, A] at hnone

private noncomputable abbrev pgl2Data (K : Type) [Field K] [Countable K] [Infinite K] :
    ActionData where
  G := PGL2 K
  X := Option K
  instGroup := inferInstance
  instCountG := by
    have : Countable (Matrix (Fin 2) (Fin 2) K) :=
      Function.Injective.countable
        (f := fun M : Matrix (Fin 2) (Fin 2) K ↦ fun p : Fin 2 × Fin 2 ↦ M p.1 p.2)
        fun _ _ h ↦ by ext i j; exact congrFun h (i, j)
    have : Countable (GL (Fin 2) K) :=
      Function.Injective.countable (f := Units.val) Units.val_injective
    exact (Set.rangeFactorization_surjective (f := mobiusHom K)).countable
  instMulAction := inferInstance
  instCountX := inferInstance
  instInfX := inferInstance
  faithful g hg := by
    apply Subtype.ext; apply Equiv.ext; intro p; exact hg p
  transitive x y := by
    obtain ⟨z, hz⟩ := exists_ne x
    obtain ⟨w, hw⟩ := exists_ne y
    obtain ⟨g, h1, _⟩ := pgl2_s2h x z y w hz.symm hw.symm
    exact ⟨g, h1⟩
  noncover F hF := by
    rw [compl_eq_univ_sdiff]
    exact (infinite_univ (α := Option K)).sdiff
      (F.finite_toSet.biUnion fun g hg ↦ pgl2_fix_finite g (hF g hg))
  noInvAut := pgl2_noInvAut

private noncomputable def pgl2TransSubgroup (K : Type) [Field K] [Countable K] [Infinite K] :
    Subgroup (pgl2Data K).G where
  carrier := {g | ∃ t : K, g.val = mobiusHom K (mkGL2 1 t 0 1 (by simp))}
  mul_mem' {a b} := by
    rintro ⟨s, hs⟩ ⟨t, ht⟩
    refine ⟨s + t, ?_⟩
    apply Equiv.ext; intro p
    change a.val (b.val p) = _
    rw [hs, ht]
    cases p with
    | none => simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_one, mul_zero, sub_zero,
        ne_eq, one_ne_zero, not_false_eq_true, div_self, div_one, neg_zero, MonoidHom.coe_mk,
        OneHom.coe_mk, Equiv.coe_fn_mk, mobiusFun, Fin.isValue, Matrix.cons_val',
        Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, ↓reduceIte, neg_add_rev]
    | some x => simp [mkGL2, mobiusHom, mobiusFun]; ring
  one_mem' := ⟨0, by apply Equiv.ext; intro p; cases p <;> simp [mkGL2, mobiusHom, mobiusFun]⟩
  inv_mem' {a} := by
    rintro ⟨t, ht⟩
    refine ⟨-t, ?_⟩
    apply Equiv.ext; intro p
    have hinv : a⁻¹.val = a.val.symm := rfl
    rw [hinv]
    apply a.val.injective
    rw [Equiv.apply_symm_apply, ht]
    cases p <;> simp [mkGL2, mobiusHom, mobiusFun]

private theorem pgl2_f2Bar_torsion :
    ∀ g : (pgl2Data F2Bar).G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  intro g
  obtain ⟨A, hA⟩ := g.property
  obtain ⟨n, hn, hAn⟩ := gl_torsion_f2Bar 2 A
  refine ⟨n, hn, Subtype.ext ?_⟩
  change g.val ^ n = 1
  rw [← hA, ← map_pow, hAn, map_one]

private theorem pgl2_qBar_not_torsion :
    ∃ g : (pgl2Data QBar).G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := by
  let A : GL (Fin 2) QBar := mkGL2 1 1 0 1 (by simp)
  let g : (pgl2Data QBar).G := ⟨mobiusHom QBar A, ⟨A, rfl⟩⟩
  have hpow : ∀ n : ℕ, (g ^ n).val (some 0) = some (n : QBar) := by
    intro n
    induction n with
    | zero => simp only [pow_zero, OneMemClass.coe_one, Equiv.Perm.coe_one, id_eq,
        CharP.cast_eq_zero]
    | succ n ih =>
      rw [pow_succ']
      change g.val ((g ^ n).val (some 0)) = some ((n + 1 : ℕ) : QBar)
      rw [ih]
      simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_one, mul_zero, sub_zero, ne_eq,
          one_ne_zero, not_false_eq_true, div_self, div_one, neg_zero, MonoidHom.coe_mk,
          OneHom.coe_mk, Equiv.coe_fn_mk, mobiusFun, Fin.isValue, Matrix.cons_val',
          Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, zero_mul, zero_add,
          ↓reduceIte, one_mul, Nat.cast_add, Nat.cast_one, A, g]
  refine ⟨g, fun n hn heq ↦ ?_⟩
  have h0 := congrArg (fun k : (pgl2Data QBar).G ↦ k.val (some 0)) heq
  rw [hpow n] at h0
  have hnat : (n : QBar) = 0 := Option.some.inj h0
  have : n = 0 := Nat.cast_eq_zero.mp hnat
  omega

/-! #### Family 4: `PGL₂(K)² ↷ Option K × Option K` (`TBE-OP-6399`, `TBE-OP-6433`) -/

private instance pgl2ProdAction (K : Type*) [Field K] :
    MulAction (PGL2 K × PGL2 K) (Option K × Option K) where
  smul g p := (g.1.val p.1, g.2.val p.2)
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

private noncomputable abbrev pgl2ProdData (K : Type) [Field K] [Countable K] [Infinite K] :
    ActionData where
  G := PGL2 K × PGL2 K
  X := Option K × Option K
  instGroup := inferInstance
  instCountG := by
    have : Countable (PGL2 K) := (pgl2Data K).instCountG
    infer_instance
  instMulAction := inferInstance
  instCountX := inferInstance
  instInfX := inferInstance
  faithful g hg := by
    apply Prod.ext
    · apply Subtype.ext; apply Equiv.ext; intro p
      exact congrArg Prod.fst (hg (p, none))
    · apply Subtype.ext; apply Equiv.ext; intro p
      exact congrArg Prod.snd (hg (none, p))
  transitive x y := by
    obtain ⟨g₁, hg₁⟩ := (pgl2Data K).transitive x.1 y.1
    obtain ⟨g₂, hg₂⟩ := (pgl2Data K).transitive x.2 y.2
    exact ⟨(g₁, g₂), Prod.ext hg₁ hg₂⟩
  noncover F hF := by
    classical
    have hfin : ∀ g ∈ F, ({p : Option K | g.1.val p = p ∧ g.2.val p = p}).Finite := by
      intro g hg
      have hg1 : g ≠ 1 := hF g hg
      by_cases h1 : g.1 ≠ 1
      · exact (pgl2_fix_finite g.1 h1).subset fun _ hp ↦ hp.1
      · push Not at h1
        have h2 : g.2 ≠ 1 := fun h2 ↦ hg1 (Prod.ext h1 h2)
        exact (pgl2_fix_finite g.2 h2).subset fun _ hp ↦ hp.2
    let bad : Set (Option K) := ⋃ g ∈ F, {p : Option K | g.1.val p = p ∧ g.2.val p = p}
    have hbad : bad.Finite := F.finite_toSet.biUnion hfin
    have hgood : badᶜ.Infinite := by
      simpa only [compl_eq_univ_sdiff] using (infinite_univ (α := Option K)).sdiff hbad
    have hinj : Injective (fun p : Option K ↦ (p, p)) := fun _ _ h ↦ congrArg Prod.fst h
    refine (hgood.image hinj.injOn).mono ?_
    rintro _ ⟨p, hp, rfl⟩ hmem
    obtain ⟨g, hgF, hfix⟩ := mem_iUnion₂.mp hmem
    exact hp (mem_iUnion₂.mpr ⟨g, hgF, congrArg Prod.fst hfix, congrArg Prod.snd hfix⟩)
  noInvAut := by
    intro g hne
    by_cases h1 : g.1 ≠ g.1⁻¹
    · obtain ⟨a, ha1, ha2, ha3⟩ := pgl2_noInvAut g.1 h1
      exact ⟨(a, 1), fun h ↦ ha1 (congrArg Prod.fst h), fun h ↦ ha2 (congrArg Prod.fst h),
        fun h ↦ ha3 (congrArg Prod.fst h)⟩
    · push Not at h1
      have h2 : g.2 ≠ g.2⁻¹ := fun h2 ↦ hne (Prod.ext h1 h2)
      obtain ⟨a, ha1, ha2, ha3⟩ := pgl2_noInvAut g.2 h2
      exact ⟨(1, a), fun h ↦ ha1 (congrArg Prod.snd h), fun h ↦ ha2 (congrArg Prod.snd h),
        fun h ↦ ha3 (congrArg Prod.snd h)⟩

private theorem pgl2Prod_bihomogeneous {K : Type} [Field K] [Countable K] [Infinite K] :
    ∀ x y : (pgl2ProdData K).X, ∃ g : (pgl2ProdData K).G, g • x = y ∧ g • y = x := by
  have hswap : ∀ u v : Option K, ∃ g : PGL2 K, g.val u = v ∧ g.val v = u := by
    intro u v
    by_cases huv : u = v
    · subst huv; exact ⟨1, rfl, rfl⟩
    · exact pgl2_s2h u v v u huv (Ne.symm huv)
  intro x y
  obtain ⟨g₁, h1a, h1b⟩ := hswap x.1 y.1
  obtain ⟨g₂, h2a, h2b⟩ := hswap x.2 y.2
  exact ⟨(g₁, g₂), Prod.ext h1a h2a, Prod.ext h1b h2b⟩

private theorem pgl2Prod_not_s2h {K : Type} [Field K] [Countable K] [Infinite K] :
    ∃ x₁ x₂ y₁ y₂ : (pgl2ProdData K).X,
      x₁ ≠ x₂ ∧ y₁ ≠ y₂ ∧ ∀ g : (pgl2ProdData K).G, g • x₁ = y₁ → g • x₂ ≠ y₂ := by
  refine ⟨(none, none), (none, some 0), (none, none), (some 0, some 0),
    by simp, by simp, fun g h1 h2 ↦ ?_⟩
  have hf1 : g.1.val none = none := congrArg Prod.fst h1
  have hf2 : g.1.val none = some 0 := congrArg Prod.fst h2
  have := hf1.symm.trans hf2
  simp only [reduceCtorEq] at this

/-! #### Family 5: `PGL₃(K) ↷ Fl(K)` (`TBE-OP-6395`, `TBE-OP-6429`) -/

private structure P2 (K : Type) [Field K] where
  val : Fin 3 → K
  norm : val 0 = 1 ∨ (val 0 = 0 ∧ val 1 = 1) ∨ (val 0 = 0 ∧ val 1 = 0 ∧ val 2 = 1)

private theorem P2.ext' {K : Type} [Field K] {p q : P2 K} (h : p.val = q.val) : p = q := by
  cases p; cases q; simp_all only

private theorem P2.ne_zero {K : Type} [Field K] (p : P2 K) : p.val ≠ 0 := by
  intro h
  rcases p.norm with h0 | ⟨_, h1⟩ | ⟨_, _, h2⟩
  · exact one_ne_zero (h0.symm.trans (congrFun h 0))
  · exact one_ne_zero (h1.symm.trans (congrFun h 1))
  · exact one_ne_zero (h2.symm.trans (congrFun h 2))

open Classical in
private noncomputable def normVec {K : Type} [Field K] (v : Fin 3 → K) : Fin 3 → K :=
  if v 0 ≠ 0 then (v 0)⁻¹ • v
  else if v 1 ≠ 0 then (v 1)⁻¹ • v
  else (v 2)⁻¹ • v

private theorem normVec_norm {K : Type} [Field K] {v : Fin 3 → K} (hv : v ≠ 0) :
    normVec v 0 = 1 ∨ (normVec v 0 = 0 ∧ normVec v 1 = 1) ∨
      (normVec v 0 = 0 ∧ normVec v 1 = 0 ∧ normVec v 2 = 1) := by
  by_cases h0 : v 0 ≠ 0
  · left; simp only [normVec, Fin.isValue, ne_eq, h0, not_false_eq_true, ↓reduceIte, Pi.smul_apply,
      smul_eq_mul, inv_mul_cancel₀]
  · push Not at h0
    by_cases h1 : v 1 ≠ 0
    · right; left; simp only [normVec, Fin.isValue, h0, ne_eq, not_true_eq_false, ↓reduceIte, h1,
        not_false_eq_true, Pi.smul_apply, smul_eq_mul, mul_zero, inv_mul_cancel₀, and_self]
    · push Not at h1
      have h2 : v 2 ≠ 0 := fun h2 ↦ hv (by ext i; fin_cases i <;> assumption)
      right; right; simp only [normVec, Fin.isValue, h0, ne_eq, not_true_eq_false, ↓reduceIte, h1,
          Pi.smul_apply, smul_eq_mul, mul_zero, h2, not_false_eq_true, inv_mul_cancel₀, and_self]

private theorem normVec_prop {K : Type} [Field K] {v : Fin 3 → K} (hv : v ≠ 0) :
    ∃ c : K, c ≠ 0 ∧ normVec v = c • v := by
  by_cases h0 : v 0 ≠ 0
  · exact ⟨(v 0)⁻¹, inv_ne_zero h0, by simp [normVec, h0]⟩
  · push Not at h0
    by_cases h1 : v 1 ≠ 0
    · exact ⟨(v 1)⁻¹, inv_ne_zero h1, by simp [normVec, h0, h1]⟩
    · push Not at h1
      have h2 : v 2 ≠ 0 := fun h2 ↦ hv (by ext i; fin_cases i <;> assumption)
      exact ⟨(v 2)⁻¹, inv_ne_zero h2, by simp [normVec, h0, h1]⟩

private theorem normVec_smul {K : Type} [Field K] {c : K} (hc : c ≠ 0) (v : Fin 3 → K) :
    normVec (c • v) = normVec v := by
  by_cases h0 : v 0 ≠ 0
  · have hc0 : (c • v) 0 ≠ 0 := mul_ne_zero hc h0
    rw [normVec, normVec, ite_eq_left hc0, ite_eq_left h0, Pi.smul_apply, smul_eq_mul, smul_smul]
    congr 1; rw [mul_inv_rev, mul_assoc, inv_mul_cancel₀ hc, mul_one]
  · push Not at h0
    have hc0 : ¬ (c • v) 0 ≠ 0 := not_not.mpr (by simp [h0])
    by_cases h1 : v 1 ≠ 0
    · have hc1 : (c • v) 1 ≠ 0 := mul_ne_zero hc h1
      rw [normVec, normVec, ite_eq_right hc0, ite_eq_right (not_not.mpr h0), ite_eq_left hc1,
        ite_eq_left h1, Pi.smul_apply, smul_eq_mul, smul_smul]
      congr 1; rw [mul_inv_rev, mul_assoc, inv_mul_cancel₀ hc, mul_one]
    · push Not at h1
      have hc1 : ¬ (c • v) 1 ≠ 0 := not_not.mpr (by simp [h1])
      by_cases h2 : v 2 ≠ 0
      · rw [normVec, normVec, ite_eq_right hc0, ite_eq_right (not_not.mpr h0), ite_eq_right hc1,
          ite_eq_right (not_not.mpr h1), Pi.smul_apply, smul_eq_mul, smul_smul]
        congr 1; rw [mul_inv_rev, mul_assoc, inv_mul_cancel₀ hc, mul_one]
      · push Not at h2
        have hv0 : v = 0 := by ext i; fin_cases i <;> assumption
        simp only [normVec, hv0, Fin.isValue, Pi.smul_apply, Pi.zero_apply, smul_eq_mul, mul_zero,
            ne_eq, not_true_eq_false, ↓reduceIte, inv_zero, smul_zero]

private theorem normVec_eq_self {K : Type} [Field K] (p : P2 K) : normVec p.val = p.val := by
  rcases p.norm with h0 | ⟨h0, h1⟩ | ⟨h0, h1, h2⟩
  · simp only [normVec, Fin.isValue, h0, ne_eq, one_ne_zero, not_false_eq_true, ↓reduceIte,
      inv_one, one_smul]
  · simp only [normVec, Fin.isValue, h0, ne_eq, not_true_eq_false, ↓reduceIte, h1, one_ne_zero,
      not_false_eq_true, inv_one, one_smul]
  · simp only [normVec, Fin.isValue, h0, ne_eq, not_true_eq_false, ↓reduceIte, h1, h2, inv_one,
      one_smul]

private noncomputable def mkP2 {K : Type} [Field K] {v : Fin 3 → K} (hv : v ≠ 0) : P2 K :=
  ⟨normVec v, normVec_norm hv⟩

private theorem mkP2_eq_iff {K : Type} [Field K] {v w : Fin 3 → K} (hv : v ≠ 0) (hw : w ≠ 0) :
    mkP2 hv = mkP2 hw ↔ ∃ c : K, c ≠ 0 ∧ v = c • w := by
  constructor
  · intro heq
    have hval : normVec v = normVec w := congrArg P2.val heq
    obtain ⟨a, ha, hva⟩ := normVec_prop hv
    obtain ⟨b, hb, hwb⟩ := normVec_prop hw
    refine ⟨a⁻¹ * b, mul_ne_zero (inv_ne_zero ha) hb, ?_⟩
    calc v = a⁻¹ • (a • v) := by rw [smul_smul, inv_mul_cancel₀ ha, one_smul]
      _ = a⁻¹ • (b • w) := by rw [← hva, hval, hwb]
      _ = (a⁻¹ * b) • w := by rw [smul_smul]
  · rintro ⟨c, hc, rfl⟩
    exact P2.ext' (normVec_smul hc w)

private theorem mulVec_ne_zero3 {K : Type} [Field K] (A : GL (Fin 3) K) {v : Fin 3 → K}
    (hv : v ≠ 0) : A.val.mulVec v ≠ 0 := by
  intro h0
  apply hv
  have h1 := congrArg (fun w ↦ (A⁻¹).val.mulVec w) h0
  rw [Matrix.mulVec_mulVec,
    show (A⁻¹).val * A.val = 1 from congrArg Units.val (inv_mul_cancel A),
    Matrix.one_mulVec, Matrix.mulVec_zero] at h1
  exact h1

private noncomputable def actP2 {K : Type} [Field K] (A : GL (Fin 3) K) (p : P2 K) : P2 K :=
  mkP2 (mulVec_ne_zero3 A p.ne_zero)

private theorem actP2_one {K : Type} [Field K] (p : P2 K) : actP2 (1 : GL (Fin 3) K) p = p :=
  P2.ext' (by simp only [actP2, mkP2, Units.val_one, Matrix.one_mulVec, normVec_eq_self])

private theorem actP2_mul {K : Type} [Field K] (A B : GL (Fin 3) K) (p : P2 K) :
    actP2 (A * B) p = actP2 A (actP2 B p) := by
  obtain ⟨c, hc, hB⟩ := normVec_prop (mulVec_ne_zero3 B p.ne_zero)
  apply P2.ext'
  change normVec ((A.val * B.val).mulVec p.val) =
    normVec (A.val.mulVec (normVec (B.val.mulVec p.val)))
  rw [hB, Matrix.mulVec_smul, normVec_smul hc, Matrix.mulVec_mulVec]

private def glInvT {K : Type} [Field K] (A : GL (Fin 3) K) : GL (Fin 3) K :=
  ⟨(A⁻¹).valᵀ, A.valᵀ,
    by
      rw [← Matrix.transpose_mul,
        show A.val * (A⁻¹).val = 1 from congrArg Units.val (mul_inv_cancel A),
        Matrix.transpose_one],
    by
      rw [← Matrix.transpose_mul,
        show (A⁻¹).val * A.val = 1 from congrArg Units.val (inv_mul_cancel A),
        Matrix.transpose_one]⟩

private theorem glInvT_one {K : Type} [Field K] : glInvT (1 : GL (Fin 3) K) = 1 :=
  Units.ext (by simp only [glInvT, inv_one, Units.val_one, Matrix.transpose_one])

private theorem glInvT_mul {K : Type} [Field K] (A B : GL (Fin 3) K) :
    glInvT (A * B) = glInvT A * glInvT B :=
  Units.ext (by
    change ((A * B)⁻¹).valᵀ = (A⁻¹).valᵀ * (B⁻¹).valᵀ
    rw [mul_inv_rev, Units.val_mul, Matrix.transpose_mul])

private theorem dotProduct_mulVec_invT {K : Type} [Field K] (A : GL (Fin 3) K) (v w : Fin 3 → K) :
    dotProduct (A.val.mulVec v) ((glInvT A).val.mulVec w) = dotProduct v w := by
  change dotProduct (A.val.mulVec v) ((A⁻¹).valᵀ.mulVec w) = dotProduct v w
  rw [Matrix.dotProduct_mulVec, Matrix.vecMul_transpose, Matrix.mulVec_mulVec,
    show (A⁻¹).val * A.val = 1 from congrArg Units.val (inv_mul_cancel A), Matrix.one_mulVec]

private structure Fl (K : Type) [Field K] where
  pt : P2 K
  ln : P2 K
  inc : dotProduct pt.val ln.val = 0

private theorem Fl.ext' {K : Type} [Field K] {f g : Fl K} (h1 : f.pt = g.pt) (h2 : f.ln = g.ln) :
    f = g := by
  cases f; cases g; simp_all only

private instance p2Countable {K : Type} [Field K] [Countable K] : Countable (P2 K) :=
  Function.Injective.countable (f := P2.val) fun _ _ h ↦ P2.ext' h

private instance flCountable {K : Type} [Field K] [Countable K] : Countable (Fl K) :=
  Function.Injective.countable (f := fun f : Fl K ↦ (f.pt, f.ln))
    fun _ _ h ↦ Fl.ext' (congrArg Prod.fst h) (congrArg Prod.snd h)

private noncomputable def flCurve {K : Type} [Field K] (x : K) : Fl K :=
  ⟨⟨![1, x, -1 - x ^ 2], Or.inl rfl⟩,
    ⟨![1, x, 1], Or.inl rfl⟩,
    by simp [dotProduct, Fin.sum_univ_three]; ring⟩

private instance flInfinite {K : Type} [Field K] [Infinite K] : Infinite (Fl K) :=
  Infinite.of_injective flCurve fun x y h ↦ by
    have hpt := congrFun (congrArg (fun f : Fl K ↦ f.pt.val) h) 1
    simpa only [flCurve, Fin.isValue, Matrix.cons_val_one, Matrix.cons_val_zero] using hpt

private noncomputable def flagFun {K : Type} [Field K] (A : GL (Fin 3) K) (f : Fl K) : Fl K :=
  ⟨actP2 A f.pt, actP2 (glInvT A) f.ln, by
    obtain ⟨c₁, _, hc₁⟩ := normVec_prop (mulVec_ne_zero3 A f.pt.ne_zero)
    obtain ⟨c₂, _, hc₂⟩ := normVec_prop (mulVec_ne_zero3 (glInvT A) f.ln.ne_zero)
    change dotProduct (normVec (A.val.mulVec f.pt.val))
      (normVec ((glInvT A).val.mulVec f.ln.val)) = 0
    rw [hc₁, hc₂, smul_dotProduct, dotProduct_smul, dotProduct_mulVec_invT, f.inc]
    simp only [smul_eq_mul, mul_zero]⟩

private noncomputable def flagHom (K : Type) [Field K] : GL (Fin 3) K →* Equiv.Perm (Fl K) where
  toFun A :=
    { toFun := flagFun A
      invFun := flagFun A⁻¹
      left_inv := fun f ↦ Fl.ext'
        (by simp only [flagFun, ← actP2_mul, inv_mul_cancel, actP2_one])
        (by simp only [flagFun, ← actP2_mul, ← glInvT_mul, inv_mul_cancel, glInvT_one, actP2_one])
      right_inv := fun f ↦ Fl.ext'
        (by simp only [flagFun, ← actP2_mul, mul_inv_cancel, actP2_one])
        (by simp only [flagFun, ← actP2_mul, ← glInvT_mul, mul_inv_cancel, glInvT_one, actP2_one]) }
  map_one' := Equiv.ext fun f ↦ Fl.ext' (actP2_one f.pt) (by
    change actP2 (glInvT 1) f.ln = f.ln; rw [glInvT_one, actP2_one])
  map_mul' A B := Equiv.ext fun f ↦ Fl.ext' (actP2_mul A B f.pt) (by
    change actP2 (glInvT (A * B)) f.ln = actP2 (glInvT A) (actP2 (glInvT B) f.ln)
    rw [glInvT_mul, actP2_mul])

private abbrev PGL3 (K : Type) [Field K] : Type := (flagHom K).range

private theorem flagHom_eq_one_imp_scalar {K : Type} [Field K] (A : GL (Fin 3) K)
    (h1 : flagHom K A = 1) : ∃ c : K, c ≠ 0 ∧ A.val = c • 1 := by
  have hfix : ∀ v : Fin 3 → K, (hv : v ≠ 0) →
      (∃ w : Fin 3 → K, w ≠ 0 ∧ dotProduct v w = 0) →
      ∃ c : K, c ≠ 0 ∧ A.val.mulVec v = c • v := by
    intro v hv ⟨w, hw, hvw⟩
    let f : Fl K := ⟨mkP2 hv, mkP2 hw, by
      obtain ⟨c₁, _, hc₁⟩ := normVec_prop hv
      obtain ⟨c₂, _, hc₂⟩ := normVec_prop hw
      change dotProduct (normVec v) (normVec w) = 0
      rw [hc₁, hc₂, smul_dotProduct, dotProduct_smul, hvw]; simp only [smul_eq_mul, mul_zero]⟩
    have hf : flagFun A f = f := by
      have := congrArg (fun e : Equiv.Perm (Fl K) ↦ e f) h1
      exact this
    have hpt : actP2 A (mkP2 hv) = mkP2 hv := congrArg Fl.pt hf
    obtain ⟨a, ha, hva⟩ := normVec_prop hv
    have hmk : mkP2 (mulVec_ne_zero3 A hv) = mkP2 hv := by
      have : actP2 A (mkP2 hv) = mkP2 (mulVec_ne_zero3 A hv) := by
        apply P2.ext'
        change normVec (A.val.mulVec (normVec v)) = normVec (A.val.mulVec v)
        rw [hva, Matrix.mulVec_smul, normVec_smul ha]
      rwa [← this]
    exact (mkP2_eq_iff (mulVec_ne_zero3 A hv) hv).mp hmk
  obtain ⟨d0, hd0, he0⟩ := hfix ![1, 0, 0] (by intro h; exact one_ne_zero (congrFun h 0))
    ⟨![0, 1, 0], by intro h; exact one_ne_zero (congrFun h 1),
      by simp [dotProduct, Fin.sum_univ_three]⟩
  obtain ⟨d1, hd1, he1⟩ := hfix ![0, 1, 0] (by intro h; exact one_ne_zero (congrFun h 1))
    ⟨![1, 0, 0], by intro h; exact one_ne_zero (congrFun h 0),
      by simp [dotProduct, Fin.sum_univ_three]⟩
  obtain ⟨d2, hd2, he2⟩ := hfix ![0, 0, 1] (by intro h; exact one_ne_zero (congrFun h 2))
    ⟨![1, 0, 0], by intro h; exact one_ne_zero (congrFun h 0),
      by simp [dotProduct, Fin.sum_univ_three]⟩
  obtain ⟨c01, _, h01⟩ := hfix ![1, 1, 0] (by intro h; exact one_ne_zero (congrFun h 0))
    ⟨![0, 0, 1], by intro h; exact one_ne_zero (congrFun h 2),
      by simp [dotProduct, Fin.sum_univ_three]⟩
  obtain ⟨c02, _, h02⟩ := hfix ![1, 0, 1] (by intro h; exact one_ne_zero (congrFun h 0))
    ⟨![0, 1, 0], by intro h; exact one_ne_zero (congrFun h 1),
      by simp [dotProduct, Fin.sum_univ_three]⟩
  have hcol0 : ∀ i : Fin 3, A.val i 0 = d0 * (![1, 0, 0] : Fin 3 → K) i := fun i ↦ by
    have := congrFun he0 i; simpa only [Fin.isValue, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Matrix.cons_val_zero, mul_one, Matrix.cons_val_one, mul_zero, add_zero, Matrix.cons_val,
        Pi.smul_apply, smul_eq_mul] using this
  have hcol1 : ∀ i : Fin 3, A.val i 1 = d1 * (![0, 1, 0] : Fin 3 → K) i := fun i ↦ by
    have := congrFun he1 i; simpa only [Fin.isValue, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Matrix.cons_val_zero, mul_zero, Matrix.cons_val_one, mul_one, zero_add, Matrix.cons_val,
        add_zero, Pi.smul_apply, smul_eq_mul] using this
  have hcol2 : ∀ i : Fin 3, A.val i 2 = d2 * (![0, 0, 1] : Fin 3 → K) i := fun i ↦ by
    have := congrFun he2 i; simpa only [Fin.isValue, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Matrix.cons_val_zero, mul_zero, Matrix.cons_val_one, add_zero, Matrix.cons_val, mul_one,
        zero_add, Pi.smul_apply, smul_eq_mul] using this
  have hd01 : d0 = d1 := by
    have r0 := congrFun h01 0
    have r1 := congrFun h01 1
    simp only [Matrix.mulVec, dotProduct, Fin.isValue, Fin.sum_univ_three, hcol0,
        Matrix.cons_val_zero, mul_one, hcol1, mul_zero, Matrix.cons_val_one, add_zero,
        Matrix.cons_val, Pi.smul_apply, smul_eq_mul, zero_add] at r0 r1
    exact r0.trans r1.symm
  have hd02 : d0 = d2 := by
    have r0 := congrFun h02 0
    have r2 := congrFun h02 2
    simp only [Matrix.mulVec, dotProduct, Fin.isValue, Fin.sum_univ_three, hcol0,
        Matrix.cons_val_zero, mul_one, Matrix.cons_val_one, mul_zero, add_zero, hcol2,
        Matrix.cons_val, Pi.smul_apply, smul_eq_mul, zero_add] at r0 r2
    exact r0.trans r2.symm
  refine ⟨d0, hd0, ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [hcol0, hcol1, hcol2, ← hd01, ← hd02]

private theorem flagHom_scalar {K : Type} [Field K] (A : GL (Fin 3) K) {c : K} (hc : c ≠ 0)
    (hA : A.val = c • 1) : flagHom K A = 1 := by
  have hAinv : (A⁻¹).val = c⁻¹ • 1 := by
    have hmul : (A⁻¹).val * A.val = 1 := congrArg Units.val (inv_mul_cancel A)
    rw [hA, mul_smul_comm, mul_one] at hmul
    calc (A⁻¹).val = c⁻¹ • (c • (A⁻¹).val) := by rw [smul_smul, inv_mul_cancel₀ hc, one_smul]
      _ = c⁻¹ • 1 := by rw [hmul]
  apply Equiv.ext; intro f
  apply Fl.ext'
  · apply P2.ext'
    change normVec (A.val.mulVec f.pt.val) = f.pt.val
    rw [hA, Matrix.smul_mulVec, Matrix.one_mulVec, normVec_smul hc, normVec_eq_self]
  · apply P2.ext'
    change normVec ((A⁻¹).valᵀ.mulVec f.ln.val) = f.ln.val
    rw [hAinv, Matrix.transpose_smul, Matrix.transpose_one, Matrix.smul_mulVec, Matrix.one_mulVec,
      normVec_smul (inv_ne_zero hc), normVec_eq_self]

private theorem pgl3_fix_curve_finite {K : Type} [Field K] (g : PGL3 K) (hg : g ≠ 1) :
    {x : K | g.val (flCurve x) = flCurve x}.Finite := by
  obtain ⟨A, hA⟩ := g.property
  have hne : flagHom K A ≠ 1 := fun h1 ↦ hg (Subtype.ext (hA.symm.trans h1))
  by_contra hinf
  have hinf' : {x : K | g.val (flCurve x) = flCurve x}.Infinite := hinf
  obtain ⟨x1, hx1⟩ := hinf'.nonempty
  obtain ⟨x2, hx2, h21⟩ := (hinf'.sdiff (finite_singleton x1)).nonempty
  obtain ⟨x3, hx3, h312⟩ := (hinf'.sdiff ({x1, x2} : Set K).toFinite).nonempty
  obtain ⟨x4, hx4, h4123⟩ := (hinf'.sdiff ({x1, x2, x3} : Set K).toFinite).nonempty
  have hne12 : x1 ≠ x2 := fun h ↦ h21 h.symm
  have hne13 : x1 ≠ x3 := fun h ↦ h312 (Or.inl h.symm)
  have hne23 : x2 ≠ x3 := fun h ↦ h312 (Or.inr h.symm)
  have hne14 : x1 ≠ x4 := fun h ↦ h4123 (Or.inl h.symm)
  have hne24 : x2 ≠ x4 := fun h ↦ h4123 (Or.inr (Or.inl h.symm))
  have hne34 : x3 ≠ x4 := fun h ↦ h4123 (Or.inr (Or.inr h.symm))
  have heig : ∀ x : K, g.val (flCurve x) = flCurve x →
      ∃ c : K, c ≠ 0 ∧ A.val.mulVec ![1, x, -1 - x ^ 2] = c • ![1, x, -1 - x ^ 2] := by
    intro x hx
    have hfx : flagFun A (flCurve x) = flCurve x := by
      have : (flagHom K A) (flCurve x) = flCurve x := by rwa [hA]
      exact this
    have hpt := congrArg Fl.pt hfx
    have hv0 : (![1, x, -1 - x ^ 2] : Fin 3 → K) ≠ 0 :=
      fun h ↦ one_ne_zero (congrFun h 0)
    have hmk : mkP2 (mulVec_ne_zero3 A hv0) = mkP2 hv0 := by
      apply P2.ext'
      have hval : normVec (A.val.mulVec ![1, x, -1 - x ^ 2]) = ![1, x, -1 - x ^ 2] :=
        congrArg P2.val hpt
      have hself : normVec (![1, x, -1 - x ^ 2] : Fin 3 → K) = ![1, x, -1 - x ^ 2] :=
        normVec_eq_self (flCurve x).pt
      exact hval.trans hself.symm
    exact (mkP2_eq_iff (mulVec_ne_zero3 A hv0) hv0).mp hmk
  obtain ⟨l1, hl1, hv1⟩ := heig x1 hx1
  obtain ⟨l2, hl2, hv2⟩ := heig x2 hx2
  obtain ⟨l3, hl3, hv3⟩ := heig x3 hx3
  obtain ⟨l4, hl4, hv4⟩ := heig x4 hx4
  let p : K → (Fin 3 → K) := fun x ↦ ![1, x, -1 - x ^ 2]
  let c1 : K := (x4 - x2) * (x4 - x3) / ((x1 - x2) * (x1 - x3))
  let c2 : K := (x4 - x1) * (x4 - x3) / ((x2 - x1) * (x2 - x3))
  let c3 : K := (x4 - x1) * (x4 - x2) / ((x3 - x1) * (x3 - x2))
  have hd1 : (x1 - x2) * (x1 - x3) ≠ 0 :=
    mul_ne_zero (sub_ne_zero.mpr hne12) (sub_ne_zero.mpr hne13)
  have hd2 : (x2 - x1) * (x2 - x3) ≠ 0 :=
    mul_ne_zero (sub_ne_zero.mpr hne12.symm) (sub_ne_zero.mpr hne23)
  have hd3 : (x3 - x1) * (x3 - x2) ≠ 0 :=
    mul_ne_zero (sub_ne_zero.mpr hne13.symm) (sub_ne_zero.mpr hne23.symm)
  have hc1 : c1 ≠ 0 := div_ne_zero
    (mul_ne_zero (sub_ne_zero.mpr hne24.symm) (sub_ne_zero.mpr hne34.symm)) hd1
  have hc2 : c2 ≠ 0 := div_ne_zero
    (mul_ne_zero (sub_ne_zero.mpr hne14.symm) (sub_ne_zero.mpr hne34.symm)) hd2
  have hc3 : c3 ≠ 0 := div_ne_zero
    (mul_ne_zero (sub_ne_zero.mpr hne14.symm) (sub_ne_zero.mpr hne24.symm)) hd3
  have hlag : p x4 = c1 • p x1 + c2 • p x2 + c3 • p x3 := by
    ext i
    fin_cases i
    · dsimp [p, c1, c2, c3]; field_simp [hd1, hd2, hd3]; ring
    · dsimp [p, c1, c2, c3]; field_simp [hd1, hd2, hd3]; ring
    · dsimp [p, c1, c2, c3]; field_simp [hd1, hd2, hd3]; ring
  have hdep : ∀ a b c : K, a • p x1 + b • p x2 + c • p x3 = 0 → a = 0 ∧ b = 0 ∧ c = 0 := by
    intro a b c h0
    have e0 : a + b + c = 0 := by simpa [p] using congrFun h0 0
    have e1 : a * x1 + b * x2 + c * x3 = 0 := by simpa [p] using congrFun h0 1
    have e2 : a * (-1 - x1 ^ 2) + b * (-1 - x2 ^ 2) + c * (-1 - x3 ^ 2) = 0 := by
      simpa [p] using congrFun h0 2
    have ha : a = 0 := by
      have hmul : a * ((x1 - x2) * (x1 - x3)) = 0 := by
        linear_combination (x2 * x3 - 1) * e0 - (x2 + x3) * e1 - e2
      exact (mul_eq_zero.mp hmul).resolve_right hd1
    have hb : b = 0 := by
      have hmul : b * ((x2 - x1) * (x2 - x3)) = 0 := by
        linear_combination (x1 * x3 - 1) * e0 - (x1 + x3) * e1 - e2
      exact (mul_eq_zero.mp hmul).resolve_right hd2
    exact ⟨ha, hb, by linear_combination e0 - ha - hb⟩
  have hcomb : (c1 * (l1 - l4)) • p x1 + (c2 * (l2 - l4)) • p x2 + (c3 * (l3 - l4)) • p x3 = 0 := by
    have hA4 : A.val.mulVec (p x4) = l4 • p x4 := hv4
    have hA4' : A.val.mulVec (p x4) =
        (c1 * l1) • p x1 + (c2 * l2) • p x2 + (c3 * l3) • p x3 := by
      rw [hlag, Matrix.mulVec_add, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
        Matrix.mulVec_smul, hv1, hv2, hv3, smul_smul, smul_smul, smul_smul]
    have heq := hA4'.symm.trans (hA4.trans (by rw [hlag, smul_add, smul_add, smul_smul, smul_smul,
      smul_smul]))
    ext i
    have hi := congrFun heq i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hi ⊢
    linear_combination hi
  obtain ⟨h10, h20, h30⟩ := hdep _ _ _ hcomb
  have hl14 : l1 = l4 := sub_eq_zero.mp ((mul_eq_zero.mp h10).resolve_left hc1)
  have hl24 : l2 = l4 := sub_eq_zero.mp ((mul_eq_zero.mp h20).resolve_left hc2)
  have hl34 : l3 = l4 := sub_eq_zero.mp ((mul_eq_zero.mp h30).resolve_left hc3)
  let V : Matrix (Fin 3) (Fin 3) K := Matrix.of ![p x1, p x2, p x3]
  have hAV : A.val * Vᵀ = (l4 • (1 : Matrix (Fin 3) (Fin 3) K)) * Vᵀ := by
    ext i j
    have hj : (A.val * Vᵀ) i j = A.val.mulVec (V j) i := by
      simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.mulVec, dotProduct]
    have hj2 : ((l4 • (1 : Matrix (Fin 3) (Fin 3) K)) * Vᵀ) i j = l4 * V j i := by
      simp only [Algebra.smul_mul_assoc, one_mul, Matrix.smul_apply, Matrix.transpose_apply,
          smul_eq_mul]
    rw [hj, hj2]
    fin_cases j
    · change A.val.mulVec (p x1) i = l4 * p x1 i
      rw [hv1, hl14]; rfl
    · change A.val.mulVec (p x2) i = l4 * p x2 i
      rw [hv2, hl24]; rfl
    · change A.val.mulVec (p x3) i = l4 * p x3 i
      rw [hv3, hl34]; rfl
  have hdetV : Vᵀ.det ≠ 0 := by
    rw [Matrix.det_transpose, Matrix.det_fin_three]
    have hval : V 0 0 * V 1 1 * V 2 2 - V 0 0 * V 1 2 * V 2 1 - V 0 1 * V 1 0 * V 2 2 +
        V 0 1 * V 1 2 * V 2 0 + V 0 2 * V 1 0 * V 2 1 - V 0 2 * V 1 1 * V 2 0 =
        (x1 - x2) * (x1 - x3) * (x2 - x3) := by
      simp [V, p]; ring
    rw [hval]
    exact mul_ne_zero hd1 (sub_ne_zero.mpr hne23)
  let Vu : GL (Fin 3) K := Matrix.nonsingInvUnit Vᵀ (isUnit_iff_ne_zero.mpr hdetV)
  have hAeq : A.val = l4 • 1 := by
    have := congrArg (fun M ↦ M * (Vu⁻¹).val) hAV
    rw [Matrix.mul_assoc, Matrix.mul_assoc,
      show Vᵀ * (Vu⁻¹).val = 1 from congrArg Units.val (mul_inv_cancel Vu),
      Matrix.mul_one, Matrix.mul_one] at this
    exact this
  exact hne (flagHom_scalar A hl4 hAeq)

private noncomputable def swap01 {K : Type} [Field K] {lam : K} (hlam : lam ≠ 0) : GL (Fin 3) K :=
  let M : Matrix (Fin 3) (Fin 3) K := ![![0, lam, 0], ![lam⁻¹, 0, 0], ![0, 0, 1]]
  ⟨M, M,
    by
      ext i j; rw [Matrix.mul_apply, Fin.sum_univ_three]
      fin_cases i <;> fin_cases j <;> simp [M, hlam],
    by
      ext i j; rw [Matrix.mul_apply, Fin.sum_univ_three]
      fin_cases i <;> fin_cases j <;> simp [M, hlam]⟩

private noncomputable def swap12 (K : Type) [Field K] : GL (Fin 3) K :=
  let M : Matrix (Fin 3) (Fin 3) K := ![![1, 0, 0], ![0, 0, 1], ![0, 1, 0]]
  ⟨M, M,
    by
      ext i j; rw [Matrix.mul_apply, Fin.sum_univ_three]
      fin_cases i <;> fin_cases j <;> simp [M],
    by
      ext i j; rw [Matrix.mul_apply, Fin.sum_univ_three]
      fin_cases i <;> fin_cases j <;> simp [M]⟩

private theorem pgl3_comm_matrix {K : Type} [Field K] (S A : GL (Fin 3) K)
    (hS : flagHom K S * flagHom K A = flagHom K A * flagHom K S) :
    ∃ u : K, u ≠ 0 ∧ S.val * A.val = u • (A.val * S.val) := by
  have hS1 : flagHom K (S * A * S⁻¹ * A⁻¹) = 1 := by
    simp only [map_mul, map_inv, hS]; group
  obtain ⟨u, hu, hu_eq⟩ := flagHom_eq_one_imp_scalar (S * A * S⁻¹ * A⁻¹) hS1
  refine ⟨u, hu, ?_⟩
  have h1' : S.val * A.val * (S⁻¹).val * (A⁻¹).val = u • 1 := hu_eq
  have := congrArg (fun M ↦ M * A.val * S.val) h1'
  rw [Matrix.smul_mul, Matrix.one_mul, Matrix.smul_mul] at this
  have hlhs : S.val * A.val * (S⁻¹).val * (A⁻¹).val * A.val * S.val = S.val * A.val := by
    calc S.val * A.val * (S⁻¹).val * (A⁻¹).val * A.val * S.val
        = S.val * A.val * (S⁻¹).val * ((A⁻¹).val * A.val) * S.val := by
            simp only [Matrix.mul_assoc]
      _ = S.val * A.val * ((S⁻¹).val * S.val) := by
            rw [show (A⁻¹).val * A.val = 1 from congrArg Units.val (inv_mul_cancel A),
              Matrix.mul_one, Matrix.mul_assoc]
      _ = S.val * A.val := by
            rw [show (S⁻¹).val * S.val = 1 from congrArg Units.val (inv_mul_cancel S),
              Matrix.mul_one]
  rwa [hlhs] at this

private theorem pgl3_noInvAut {K : Type} [Field K] [Infinite K] : NoInvolutionAut (PGL3 K) := by
  classical
  apply noInvolutionAut_of_noncomm_involution
  let poly : Polynomial K :=
    Polynomial.X * (Polynomial.X ^ 2 - 1) * (Polynomial.X ^ 3 - 1)
  have hpoly0 : poly ≠ 0 := by
    have hm2 : (Polynomial.X ^ 2 - Polynomial.C (1 : K)).Monic :=
      Polynomial.monic_X_pow_sub_C 1 (by decide)
    have hm3 : (Polynomial.X ^ 3 - Polynomial.C (1 : K)).Monic :=
      Polynomial.monic_X_pow_sub_C 1 (by decide)
    have hm : poly.Monic := by
      simpa only [map_one] using (Polynomial.monic_X.mul hm2).mul hm3
    exact hm.ne_zero
  obtain ⟨lam, hlam_not⟩ :=
    ((infinite_univ (α := K)).sdiff poly.roots.toFinset.finite_toSet).nonempty
  have hlam_eval : Polynomial.eval lam poly ≠ 0 := by
    intro hev
    apply hlam_not.2
    rw [Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_roots hpoly0, Polynomial.IsRoot.def]
    exact hev
  have hlam0 : lam ≠ 0 := fun h ↦ hlam_eval (by simp [poly, h])
  have hlam2 : lam ^ 2 ≠ 1 := fun h ↦ hlam_eval (by simp [poly, h])
  have hlam3 : lam ^ 3 ≠ 1 := fun h ↦ hlam_eval (by simp [poly, h])
  have hlam1 : lam ≠ 1 := fun h ↦ hlam2 (by simp only [h, one_pow])
  let S01 : GL (Fin 3) K := swap01 (lam := 1) one_ne_zero
  let S01l : GL (Fin 3) K := swap01 hlam0
  let S12 : GL (Fin 3) K := swap12 K
  let h1 : PGL3 K := ⟨flagHom K S01, ⟨S01, rfl⟩⟩
  let hl : PGL3 K := ⟨flagHom K S01l, ⟨S01l, rfl⟩⟩
  let h2 : PGL3 K := ⟨flagHom K S12, ⟨S12, rfl⟩⟩
  have hsq : ∀ (M : GL (Fin 3) K), M * M = 1 →
      (⟨flagHom K M, ⟨M, rfl⟩⟩ : PGL3 K) * ⟨flagHom K M, ⟨M, rfl⟩⟩ = 1 := by
    intro M hM; apply Subtype.ext; change flagHom K M * flagHom K M = 1
    rw [← map_mul, hM, map_one]
  intro g hne
  by_cases hc1 : h1 * g ≠ g * h1
  · exact ⟨h1, hsq S01 (Units.ext S01.val_inv), hc1⟩
  · by_cases hcl : hl * g ≠ g * hl
    · exact ⟨hl, hsq S01l (Units.ext S01l.val_inv), hcl⟩
    · by_cases hc2 : h2 * g ≠ g * h2
      · exact ⟨h2, hsq S12 (Units.ext S12.val_inv), hc2⟩
      · exfalso
        push Not at hc1 hcl hc2
        obtain ⟨A, hA⟩ := g.property
        have hcomm_D : (hl * h1) * g = g * (hl * h1) := by
          calc (hl * h1) * g = hl * (h1 * g) := mul_assoc _ _ _
            _ = hl * (g * h1) := by rw [hc1]
            _ = (hl * g) * h1 := (mul_assoc _ _ _).symm
            _ = (g * hl) * h1 := by rw [hcl]
            _ = g * (hl * h1) := mul_assoc _ _ _
        let D : GL (Fin 3) K := S01l * S01
        have hDval : D.val = Matrix.diagonal ![lam, lam⁻¹, 1] := by
          ext i j; change (S01l.val * S01.val) i j = _
          rw [Matrix.mul_apply, Fin.sum_univ_three]
          fin_cases i <;> fin_cases j <;> simp [S01l, S01, swap01]
        have hDcomm : flagHom K D * flagHom K A = flagHom K A * flagHom K D := by
          rw [map_mul, hA]; exact congrArg Subtype.val hcomm_D
        obtain ⟨c, _, hDA⟩ := pgl3_comm_matrix D A hDcomm
        have hc3 : c ^ 3 = 1 := by
          have hdet := congrArg Matrix.det hDA
          rw [Matrix.det_mul, Matrix.det_smul, Fintype.card_fin, Matrix.det_mul] at hdet
          have hdetA : A.val.det ≠ 0 := (Matrix.isUnit_det_of_invertible A.val).ne_zero
          have hdetD : D.val.det ≠ 0 := (Matrix.isUnit_det_of_invertible D.val).ne_zero
          have hmul : (c ^ 3 - 1) * (A.val.det * D.val.det) = 0 := by linear_combination -hdet
          exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_right (mul_ne_zero hdetA hdetD))
        let d : Fin 3 → K := ![lam, lam⁻¹, 1]
        have hent : ∀ i j : Fin 3, d i * A.val i j = c * (A.val i j * d j) := fun i j ↦ by
          have := congrFun (congrFun hDA i) j
          simpa only [hDval, Nat.succ_eq_add_one, Nat.reduceAdd, Matrix.diagonal_mul,
              Matrix.smul_apply, Matrix.mul_diagonal, smul_eq_mul] using this
        have hrow2 : ∃ j : Fin 3, A.val 2 j ≠ 0 := by
          by_contra hall; push Not at hall
          have hdet0 : A.val.det = 0 := by
            rw [Matrix.det_fin_three]; simp only [Fin.isValue, hall 2, mul_zero, hall 1, sub_self,
                hall 0, add_zero]
          exact (Matrix.isUnit_det_of_invertible A.val).ne_zero hdet0
        obtain ⟨j0, hj0⟩ := hrow2
        have hc1' : c = 1 := by
          have h2j := hent 2 j0
          have hd2 : d 2 = 1 := rfl
          rw [hd2, one_mul] at h2j
          have hcd : c * d j0 = 1 := by
            have : (c * d j0 - 1) * A.val 2 j0 = 0 := by linear_combination -h2j
            exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hj0)
          fin_cases j0
          · exfalso
            have : c * lam = 1 := hcd
            have hl3 : lam ^ 3 = 1 := by
              have h1' : (c * lam) ^ 3 = 1 := by rw [this]; ring
              rw [mul_pow, hc3, one_mul] at h1'; exact h1'
            exact hlam3 hl3
          · exfalso
            have : c * lam⁻¹ = 1 := hcd
            have : c = lam := by
              calc c = c * lam⁻¹ * lam := by rw [mul_assoc, inv_mul_cancel₀ hlam0, mul_one]
                _ = lam := by rw [this, one_mul]
            exact hlam3 (this ▸ hc3)
          · simpa [d] using hcd
        have hdiag : ∀ i j : Fin 3, i ≠ j → A.val i j = 0 := by
          intro i j hij
          have h := hent i j
          rw [hc1', one_mul] at h
          have hdne : d i ≠ d j := by
            fin_cases i <;> fin_cases j
            · exact (hij rfl).elim
            · intro heq; apply hlam2; change lam = lam⁻¹ at heq
              field_simp [hlam0] at heq; linear_combination heq
            · exact hlam1
            · intro heq; apply hlam2; change lam⁻¹ = lam at heq
              field_simp [hlam0] at heq; linear_combination -heq
            · exact (hij rfl).elim
            · intro heq; exact hlam1 (inv_eq_one.mp heq)
            · exact hlam1.symm
            · intro heq; exact hlam1 (inv_eq_one.mp heq.symm)
            · exact (hij rfl).elim
          have : (d i - d j) * A.val i j = 0 := by linear_combination h
          exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hdne)
        have hdiag_ne : ∀ i : Fin 3, A.val i i ≠ 0 := by
          intro i h0
          have h01 := hdiag 0 1 (by decide)
          have h02 := hdiag 0 2 (by decide)
          have h10 := hdiag 1 0 (by decide)
          have h12 := hdiag 1 2 (by decide)
          have h20 := hdiag 2 0 (by decide)
          have h21 := hdiag 2 1 (by decide)
          have hdet0 : A.val.det = 0 := by
            rw [Matrix.det_fin_three]
            fin_cases i <;> simp_all
          exact (Matrix.isUnit_det_of_invertible A.val).ne_zero hdet0
        obtain ⟨u1, _, hu1⟩ := pgl3_comm_matrix S01 A (by rw [hA]; exact congrArg Subtype.val hc1)
        obtain ⟨u2, _, hu2⟩ := pgl3_comm_matrix S12 A (by rw [hA]; exact congrArg Subtype.val hc2)
        have hu1_eq : u1 = 1 := by
          have h22 := congrFun (congrFun hu1 2) 2
          rw [Matrix.smul_apply, Matrix.mul_apply, Matrix.mul_apply,
            Fin.sum_univ_three, Fin.sum_univ_three] at h22
          simp only [S01, swap01, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons, zero_mul, one_mul, mul_zero,
            mul_one, zero_add, add_zero] at h22
          have : (u1 - 1) * A.val 2 2 = 0 := by linear_combination -h22
          exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right (hdiag_ne 2))
        have hA01 : A.val 1 1 = A.val 0 0 := by
          have h01 := congrFun (congrFun hu1 0) 1
          rw [Matrix.smul_apply, Matrix.mul_apply, Matrix.mul_apply,
            Fin.sum_univ_three, Fin.sum_univ_three, hu1_eq, one_smul] at h01
          simp only [S01, swap01, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.tail_cons, Matrix.head_cons, inv_one, zero_mul, one_mul, mul_zero, mul_one,
            zero_add, add_zero] at h01
          exact h01
        have hu2_eq : u2 = 1 := by
          have h00 := congrFun (congrFun hu2 0) 0
          rw [Matrix.smul_apply, Matrix.mul_apply, Matrix.mul_apply,
            Fin.sum_univ_three, Fin.sum_univ_three] at h00
          simp only [S12, swap12, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons, zero_mul, one_mul, mul_zero,
            mul_one, add_zero] at h00
          have : (u2 - 1) * A.val 0 0 = 0 := by linear_combination -h00
          exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right (hdiag_ne 0))
        have hA12 : A.val 2 2 = A.val 1 1 := by
          have h12 := congrFun (congrFun hu2 1) 2
          rw [Matrix.smul_apply, Matrix.mul_apply, Matrix.mul_apply,
            Fin.sum_univ_three, Fin.sum_univ_three, hu2_eq, one_smul] at h12
          simp only [S12, swap12, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.tail_cons, Matrix.head_cons, zero_mul, one_mul, mul_zero, mul_one,
            zero_add, add_zero] at h12
          exact h12
        have hAsc : A.val = A.val 0 0 • 1 := by
          ext i j
          fin_cases i <;> fin_cases j <;>
            simp [hA01, hA12, hdiag 0 1 (by decide), hdiag 0 2 (by decide),
              hdiag 1 0 (by decide), hdiag 1 2 (by decide), hdiag 2 0 (by decide),
              hdiag 2 1 (by decide)]
        have hg1 : g = 1 := Subtype.ext (hA.symm.trans (flagHom_scalar A (hdiag_ne 0) hAsc))
        exact hne (by rw [hg1, inv_one])

private theorem pgl3_transitive {K : Type} [Field K] :
    ∀ f₁ f₂ : Fl K, ∃ g : PGL3 K, g.val f₁ = f₂ := by
  let f0 : Fl K :=
    ⟨⟨![1, 0, 0], Or.inl rfl⟩, ⟨![0, 0, 1], Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩,
      by simp [dotProduct, Fin.sum_univ_three]⟩
  have hfrom0 : ∀ f : Fl K, ∃ g : PGL3 K, g.val f0 = f := by
    intro f
    have hbasis : ∃ v1 v2 : Fin 3 → K,
        dotProduct f.ln.val v1 = 0 ∧ dotProduct f.ln.val v2 ≠ 0 ∧
        (Matrix.of ![f.pt.val, v1, v2]).det ≠ 0 := by
      have hinc :
          f.pt.val 0 * f.ln.val 0 + f.pt.val 1 * f.ln.val 1 + f.pt.val 2 * f.ln.val 2 = 0 := by
        simpa only [Fin.isValue, dotProduct, Fin.sum_univ_three] using f.inc
      rcases f.ln.norm with hl0 | ⟨hl0, hl1⟩ | ⟨hl0, hl1, hl2⟩
      · by_cases hp2 : f.pt.val 2 ≠ 0
        · refine ⟨![-f.ln.val 1, 1, 0], ![1, 0, 0],
            by simp [dotProduct, Fin.sum_univ_three, hl0],
            by simp [dotProduct, Fin.sum_univ_three, hl0], ?_⟩
          rw [Matrix.det_fin_three]
          simpa only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue, Matrix.of_apply,
              Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one,
              mul_one, Matrix.cons_val, mul_zero, sub_self, mul_neg, add_zero, zero_sub, ne_eq,
              neg_eq_zero] using hp2
        · push Not at hp2
          have hp1 : f.pt.val 1 ≠ 0 := by
            intro hp1
            have hp0 : f.pt.val 0 = 0 := by
              rw [hl0, hp1, hp2] at hinc; linear_combination hinc
            exact f.pt.ne_zero (by ext i; fin_cases i <;> assumption)
          refine ⟨![-f.ln.val 2, 0, 1], ![1, 0, 0],
            by simp [dotProduct, Fin.sum_univ_three, hl0],
            by simp [dotProduct, Fin.sum_univ_three, hl0], ?_⟩
          rw [Matrix.det_fin_three]
          simpa only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue, Matrix.of_apply,
              Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one,
              mul_zero, Matrix.cons_val, mul_one, sub_self, mul_neg, zero_add, add_zero, sub_zero,
              ne_eq, neg_eq_zero] using neg_ne_zero.mpr hp1
      · by_cases hp2 : f.pt.val 2 ≠ 0
        · refine ⟨![1, 0, 0], ![0, 1, 0],
            by simp [dotProduct, Fin.sum_univ_three, hl0],
            by simp [dotProduct, Fin.sum_univ_three, hl1], ?_⟩
          rw [Matrix.det_fin_three]
          simpa only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue, Matrix.of_apply,
              Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one,
              mul_zero, Matrix.cons_val, mul_one, sub_self, add_zero, zero_add, sub_zero,
              ne_eq] using hp2
        · push Not at hp2
          have hp0 : f.pt.val 0 ≠ 0 := by
            intro hp0
            have hp1 : f.pt.val 1 = 0 := by
              rw [hl0, hl1, hp0, hp2] at hinc; linear_combination hinc
            exact f.pt.ne_zero (by ext i; fin_cases i <;> assumption)
          refine ⟨![0, -f.ln.val 2, 1], ![0, 1, 0],
            by simp [dotProduct, Fin.sum_univ_three, hl0, hl1],
            by simp [dotProduct, Fin.sum_univ_three, hl1], ?_⟩
          rw [Matrix.det_fin_three]
          simpa only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue, Matrix.of_apply,
              Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one,
              mul_neg, Matrix.cons_val, mul_zero, mul_one, zero_sub, sub_zero, add_zero, ne_eq,
              neg_eq_zero] using neg_ne_zero.mpr hp0
      · have hp2 : f.pt.val 2 = 0 := by
          rw [hl0, hl1, hl2] at hinc; linear_combination hinc
        by_cases hp1 : f.pt.val 1 ≠ 0
        · refine ⟨![1, 0, 0], ![0, 0, 1],
            by simp [dotProduct, Fin.sum_univ_three, hl0],
            by simp [dotProduct, Fin.sum_univ_three, hl2], ?_⟩
          rw [Matrix.det_fin_three]
          simpa only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue, Matrix.of_apply,
              Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one,
              mul_zero, hp2, Matrix.cons_val, mul_one, sub_self, zero_sub, add_zero, sub_zero,
              ne_eq, neg_eq_zero] using neg_ne_zero.mpr hp1
        · push Not at hp1
          have hp0 : f.pt.val 0 ≠ 0 := fun hp0 ↦
            f.pt.ne_zero (by ext i; fin_cases i <;> assumption)
          refine ⟨![0, 1, 0], ![0, 0, 1],
            by simp [dotProduct, Fin.sum_univ_three, hl1],
            by simp [dotProduct, Fin.sum_univ_three, hl2], ?_⟩
          rw [Matrix.det_fin_three]
          simpa only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue, Matrix.of_apply,
              Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one,
              mul_one, hp2, Matrix.cons_val, mul_zero, sub_zero, add_zero, ne_eq] using hp0
    obtain ⟨v1, v2, hv1, hv2, hdet⟩ := hbasis
    let M : Matrix (Fin 3) (Fin 3) K := (Matrix.of ![f.pt.val, v1, v2])ᵀ
    have hdetM : M.det ≠ 0 := by rw [Matrix.det_transpose]; exact hdet
    let A : GL (Fin 3) K := Matrix.nonsingInvUnit M (isUnit_iff_ne_zero.mpr hdetM)
    refine ⟨⟨flagHom K A, ⟨A, rfl⟩⟩, Fl.ext' ?_ ?_⟩
    · apply P2.ext'
      change normVec (M.mulVec ![1, 0, 0]) = f.pt.val
      have hMe0 : M.mulVec ![1, 0, 0] = f.pt.val := by
        ext i; simp only [Matrix.mulVec, dotProduct, Matrix.transpose_of, Matrix.of_apply,
            Matrix.cons_val', Matrix.cons_val_fin_one, Fin.sum_univ_three, Fin.isValue,
            Matrix.cons_val_zero, mul_one, Matrix.cons_val_one, mul_zero, add_zero,
            Matrix.cons_val, M]
      rw [hMe0, normVec_eq_self]
    · apply P2.ext'
      change normVec ((A⁻¹).valᵀ.mulVec ![0, 0, 1]) = f.ln.val
      have hAT : Mᵀ.mulVec f.ln.val = (dotProduct f.ln.val v2) • ![0, 0, 1] := by
        ext i
        fin_cases i
        · have : dotProduct f.pt.val f.ln.val = 0 := f.inc
          simpa [M, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
        · have : dotProduct v1 f.ln.val = 0 := by rwa [dotProduct_comm]
          simpa [M, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
        · have : dotProduct v2 f.ln.val = dotProduct f.ln.val v2 := dotProduct_comm _ _
          simpa [M, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
      have hinvT : (A⁻¹).valᵀ.mulVec ![0, 0, 1] = (dotProduct f.ln.val v2)⁻¹ • f.ln.val := by
        have h1 := congrArg (fun w ↦ (A⁻¹).valᵀ.mulVec w) hAT
        rw [Matrix.mulVec_mulVec, ← Matrix.transpose_mul,
          show M * (A⁻¹).val = 1 from congrArg Units.val (mul_inv_cancel A),
          Matrix.transpose_one, Matrix.one_mulVec, Matrix.mulVec_smul] at h1
        calc (A⁻¹).valᵀ.mulVec ![0, 0, 1]
            = (dotProduct f.ln.val v2)⁻¹ •
                ((dotProduct f.ln.val v2) • (A⁻¹).valᵀ.mulVec ![0, 0, 1]) := by
                rw [smul_smul, inv_mul_cancel₀ hv2, one_smul]
          _ = (dotProduct f.ln.val v2)⁻¹ • f.ln.val := by rw [← h1]
      rw [hinvT, normVec_smul (inv_ne_zero hv2), normVec_eq_self]
  intro f₁ f₂
  obtain ⟨g₁, hg₁⟩ := hfrom0 f₁
  obtain ⟨g₂, hg₂⟩ := hfrom0 f₂
  refine ⟨g₂ * g₁⁻¹, ?_⟩
  change g₂.val (g₁.val.symm f₁) = f₂
  rw [← hg₁, Equiv.symm_apply_apply, hg₂]

private theorem pgl3_not_bihomogeneous {K : Type} [Field K] :
    ∃ f₁ f₂ : Fl K, ∀ g : PGL3 K, g.val f₁ = f₂ → g.val f₂ ≠ f₁ := by
  let f₁ : Fl K :=
    ⟨⟨![1, 0, 0], Or.inl rfl⟩, ⟨![0, 0, 1], Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩,
      by simp [dotProduct, Fin.sum_univ_three]⟩
  let f₂ : Fl K :=
    ⟨⟨![0, 1, 0], Or.inr (Or.inl ⟨rfl, rfl⟩)⟩, ⟨![1, 0, 0], Or.inl rfl⟩,
      by simp [dotProduct, Fin.sum_univ_three]⟩
  refine ⟨f₁, f₂, fun g h1 h2 ↦ ?_⟩
  obtain ⟨A, hA⟩ := g.property
  have hf1 : flagFun A f₁ = f₂ := by
    have : (flagHom K A) f₁ = f₂ := by rwa [hA]
    exact this
  have hf2 : flagFun A f₂ = f₁ := by
    have : (flagHom K A) f₂ = f₁ := by rwa [hA]
    exact this
  have hpt1 : actP2 A f₁.pt = f₂.pt := congrArg Fl.pt hf1
  have hln2 : actP2 (glInvT A) f₂.ln = f₁.ln := congrArg Fl.ln hf2
  obtain ⟨c₁, hc₁, h1v⟩ := normVec_prop (mulVec_ne_zero3 A f₁.pt.ne_zero)
  obtain ⟨c₂, hc₂, h2v⟩ := normVec_prop (mulVec_ne_zero3 (glInvT A) f₂.ln.ne_zero)
  have hdot : dotProduct f₂.pt.val f₁.ln.val =
      c₁ * c₂ * dotProduct f₁.pt.val f₂.ln.val := by
    rw [← congrArg P2.val hpt1, ← congrArg P2.val hln2]
    change dotProduct (normVec (A.val.mulVec f₁.pt.val))
      (normVec ((glInvT A).val.mulVec f₂.ln.val)) = _
    rw [h1v, h2v, smul_dotProduct, dotProduct_smul, dotProduct_mulVec_invT]
    simp only [smul_eq_mul, mul_assoc]
  have hlhs : dotProduct f₂.pt.val f₁.ln.val = 0 := by simp only [dotProduct, Fin.sum_univ_three,
      Fin.isValue, Matrix.cons_val_zero, mul_zero, Matrix.cons_val_one, add_zero, Matrix.cons_val,
      mul_one, f₁, f₂]
  have hrhs : dotProduct f₁.pt.val f₂.ln.val = 1 := by simp only [dotProduct, Fin.sum_univ_three,
      Fin.isValue, Matrix.cons_val_zero, mul_one, Matrix.cons_val_one, mul_zero, add_zero,
      Matrix.cons_val, f₁, f₂]
  rw [hlhs, hrhs, mul_one] at hdot
  exact mul_ne_zero hc₁ hc₂ hdot.symm

private theorem pgl3_hfpp {K : Type} [Field K] [IsAlgClosed K] (g : PGL3 K) :
    ∃ f : Fl K, g.val f = f := by
  obtain ⟨A, hA⟩ := g.property
  let endA : Module.End K (Fin 3 → K) := Matrix.toLin' A.val
  obtain ⟨c, hc⟩ := Module.End.exists_eigenvalue endA
  obtain ⟨v, hv⟩ := hc.exists_hasEigenvector
  have hv0 : v ≠ 0 := hv.2
  have hAv : A.val.mulVec v = c • v := by simpa [endA] using hv.apply_eq_smul
  have hc0 : c ≠ 0 := by
    intro hc0
    rw [hc0, zero_smul] at hAv
    exact mulVec_ne_zero3 A hv0 hAv
  have hAinv_v : (A⁻¹).val.mulVec v = c⁻¹ • v := by
    have := congrArg (fun w ↦ (A⁻¹).val.mulVec w) hAv
    rw [Matrix.mulVec_mulVec,
      show (A⁻¹).val * A.val = 1 from congrArg Units.val (inv_mul_cancel A),
      Matrix.one_mulVec, Matrix.mulVec_smul] at this
    calc (A⁻¹).val.mulVec v = c⁻¹ • (c • (A⁻¹).val.mulVec v) := by
            rw [smul_smul, inv_mul_cancel₀ hc0, one_smul]
      _ = c⁻¹ • v := by rw [← this]
  let W : Submodule K (Fin 3 → K) :=
    { carrier := {w | dotProduct v w = 0}
      add_mem' := fun {x y} hx hy ↦ by
        change dotProduct v (x + y) = 0; rw [dotProduct_add, hx, hy, add_zero]
      zero_mem' := by change dotProduct v 0 = 0; simp only [dotProduct_zero]
      smul_mem' := fun a {x} hx ↦ by
        change dotProduct v (a • x) = 0; rw [dotProduct_smul, hx, smul_zero] }
  have hWnt : Nontrivial W := by
    refine ⟨⟨0, W.zero_mem⟩, ?_⟩
    by_cases h01 : v 0 ≠ 0 ∨ v 1 ≠ 0
    · refine ⟨⟨![-v 1, v 0, 0], by
        change dotProduct v ![-v 1, v 0, 0] = 0
        simp [dotProduct, Fin.sum_univ_three]; ring⟩, fun h ↦ ?_⟩
      have hv01 : (![-v 1, v 0, 0] : Fin 3 → K) = 0 := congrArg Subtype.val h.symm
      rcases h01 with h0 | h1
      · exact h0 (congrFun hv01 1)
      · exact h1 (neg_eq_zero.mp (congrFun hv01 0))
    · push Not at h01
      refine ⟨⟨![1, 0, 0], by
        change dotProduct v ![1, 0, 0] = 0
        simp [dotProduct, Fin.sum_univ_three, h01.1]⟩, fun h ↦ ?_⟩
      exact one_ne_zero (congrFun (congrArg Subtype.val h.symm) 0)
  have hWinv : ∀ w ∈ W, (glInvT A).val.mulVec w ∈ W := by
    intro w hw
    change dotProduct v ((A⁻¹).valᵀ.mulVec w) = 0
    rw [Matrix.dotProduct_mulVec, Matrix.vecMul_transpose, hAinv_v, smul_dotProduct]
    change c⁻¹ * dotProduct v w = 0
    rw [hw, mul_zero]
  let T : Module.End K W :=
    { toFun := fun w ↦ ⟨(glInvT A).val.mulVec w.val, hWinv w.val w.property⟩
      map_add' := fun x y ↦ Subtype.ext (Matrix.mulVec_add (glInvT A).val x.val y.val)
      map_smul' := fun a x ↦ Subtype.ext (by
        simpa using Matrix.mulVec_smul (glInvT A).val a x.val) }
  obtain ⟨d, hd⟩ := Module.End.exists_eigenvalue T
  obtain ⟨⟨w, hwW⟩, hw⟩ := hd.exists_hasEigenvector
  have hw0 : w ≠ 0 := fun h ↦ hw.2 (Subtype.ext h)
  have hTw : (glInvT A).val.mulVec w = d • w := congrArg Subtype.val hw.apply_eq_smul
  have hd0 : d ≠ 0 := by
    intro hd0
    rw [hd0, zero_smul] at hTw
    exact mulVec_ne_zero3 (glInvT A) hw0 hTw
  let f : Fl K := ⟨mkP2 hv0, mkP2 hw0, by
    obtain ⟨a, _, ha⟩ := normVec_prop hv0
    obtain ⟨b, _, hb⟩ := normVec_prop hw0
    change dotProduct (normVec v) (normVec w) = 0
    rw [ha, hb, smul_dotProduct, dotProduct_smul]
    change a * (b * dotProduct v w) = 0
    rw [hwW, mul_zero, mul_zero]⟩
  refine ⟨f, ?_⟩
  rw [← hA]
  apply Fl.ext'
  · apply P2.ext'
    obtain ⟨a, ha, hva⟩ := normVec_prop hv0
    change normVec (A.val.mulVec (normVec v)) = normVec v
    rw [hva, Matrix.mulVec_smul, hAv, smul_smul, normVec_smul (mul_ne_zero ha hc0), hva]
  · apply P2.ext'
    obtain ⟨b, hb, hwb⟩ := normVec_prop hw0
    change normVec ((glInvT A).val.mulVec (normVec w)) = normVec w
    rw [hwb, Matrix.mulVec_smul, hTw, smul_smul, normVec_smul (mul_ne_zero hb hd0), hwb]

private theorem pgl3_not_abelian {K : Type} [Field K] :
    ∃ a b : PGL3 K, a * b ≠ b * a := by
  let S01 : GL (Fin 3) K := swap01 (lam := 1) one_ne_zero
  let S12 : GL (Fin 3) K := swap12 K
  refine ⟨⟨flagHom K S01, ⟨S01, rfl⟩⟩, ⟨flagHom K S12, ⟨S12, rfl⟩⟩, fun h ↦ ?_⟩
  let f0 : Fl K :=
    ⟨⟨![1, 0, 0], Or.inl rfl⟩, ⟨![0, 0, 1], Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩,
      by simp [dotProduct, Fin.sum_univ_three]⟩
  have hf := congrArg (fun k : PGL3 K ↦ (k.val f0).pt.val 1) h
  change normVec (S01.val.mulVec (normVec (S12.val.mulVec ![1, 0, 0]))) 1 =
    normVec (S12.val.mulVec (normVec (S01.val.mulVec ![1, 0, 0]))) 1 at hf
  have h12e0 : S12.val.mulVec ![1, 0, 0] = ![1, 0, 0] := by
    ext i; fin_cases i <;> simp [S12, swap12, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  have h01e0 : S01.val.mulVec ![1, 0, 0] = ![0, 1, 0] := by
    ext i; fin_cases i <;> simp [S01, swap01, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  have h12e1 : S12.val.mulVec ![0, 1, 0] = ![0, 0, 1] := by
    ext i; fin_cases i <;> simp [S12, swap12, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
  have hn0 : normVec (![1, 0, 0] : Fin 3 → K) = ![1, 0, 0] := by
    ext i; fin_cases i <;> simp [normVec]
  have hn1 : normVec (![0, 1, 0] : Fin 3 → K) = ![0, 1, 0] := by
    ext i; fin_cases i <;> simp [normVec]
  have hn2 : normVec (![0, 0, 1] : Fin 3 → K) = ![0, 0, 1] := by
    ext i; fin_cases i <;> simp [normVec]
  rw [h12e0, hn0, h01e0, hn1, h12e1, hn2] at hf
  exact one_ne_zero hf

private noncomputable abbrev pgl3Data (K : Type) [Field K] [Countable K] [Infinite K] :
    ActionData where
  G := PGL3 K
  X := Fl K
  instGroup := inferInstance
  instCountG := by
    have : Countable (Matrix (Fin 3) (Fin 3) K) :=
      Function.Injective.countable
        (f := fun M : Matrix (Fin 3) (Fin 3) K ↦ fun p : Fin 3 × Fin 3 ↦ M p.1 p.2)
        fun _ _ h ↦ by ext i j; exact congrFun h (i, j)
    have : Countable (GL (Fin 3) K) :=
      Function.Injective.countable (f := Units.val) Units.val_injective
    exact (Set.rangeFactorization_surjective (f := flagHom K)).countable
  instMulAction := inferInstance
  instCountX := inferInstance
  instInfX := inferInstance
  faithful g hg := by
    apply Subtype.ext; apply Equiv.ext; intro f; exact hg f
  transitive := pgl3_transitive
  noncover F hF := by
    classical
    let bad : Set K := ⋃ g ∈ F, {x : K | g.val (flCurve x) = flCurve x}
    have hbad : bad.Finite :=
      F.finite_toSet.biUnion fun g hg ↦ pgl3_fix_curve_finite g (hF g hg)
    have hgood : badᶜ.Infinite := by
      simpa only [compl_eq_univ_sdiff] using (infinite_univ (α := K)).sdiff hbad
    have hinj : Injective (flCurve (K := K)) := fun x y h ↦ by
      have hpt := congrFun (congrArg (fun f : Fl K ↦ f.pt.val) h) 1
      simpa only [flCurve, Fin.isValue, Matrix.cons_val_one, Matrix.cons_val_zero] using hpt
    refine (hgood.image hinj.injOn).mono ?_
    rintro _ ⟨x, hx, rfl⟩ hmem
    obtain ⟨g, hgF, hfix⟩ := mem_iUnion₂.mp hmem
    exact hx (mem_iUnion₂.mpr ⟨g, hgF, hfix⟩)
  noInvAut := pgl3_noInvAut

private theorem pgl3_f2Bar_torsion :
    ∀ g : (pgl3Data F2Bar).G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  intro g
  obtain ⟨A, hA⟩ := g.property
  obtain ⟨n, hn, hAn⟩ := gl_torsion_f2Bar 3 A
  refine ⟨n, hn, Subtype.ext ?_⟩
  change g.val ^ n = 1
  rw [← hA, ← map_pow, hAn, map_one]

private theorem pgl3_qBar_not_torsion :
    ∃ g : (pgl3Data QBar).G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := by
  let M : Matrix (Fin 3) (Fin 3) QBar := ![![1, 1, 0], ![0, 1, 0], ![0, 0, 1]]
  let Minv : Matrix (Fin 3) (Fin 3) QBar := ![![1, -1, 0], ![0, 1, 0], ![0, 0, 1]]
  have h1 : M * Minv = 1 := by
    ext i j; rw [Matrix.mul_apply, Fin.sum_univ_three]
    fin_cases i <;> fin_cases j <;> simp [M, Minv]
  have h2 : Minv * M = 1 := by
    ext i j; rw [Matrix.mul_apply, Fin.sum_univ_three]
    fin_cases i <;> fin_cases j <;> simp [M, Minv]
  let A : GL (Fin 3) QBar := ⟨M, Minv, h1, h2⟩
  have hpow : ∀ n : ℕ, (A ^ n).val = ![![1, (n : QBar), 0], ![0, 1, 0], ![0, 0, 1]] := by
    intro n
    induction n with
    | zero => ext i j; fin_cases i <;> fin_cases j <;> simp
    | succ n ih =>
      rw [pow_succ]
      ext i j
      change ((A ^ n).val * M) i j = _
      rw [Matrix.mul_apply, Fin.sum_univ_three, ih]
      fin_cases i <;> fin_cases j <;> simp [M, add_comm]
  refine ⟨⟨flagHom QBar A, ⟨A, rfl⟩⟩, fun n hn heq ↦ ?_⟩
  have h1' : flagHom QBar (A ^ n) = 1 := by
    rw [map_pow]
    exact congrArg Subtype.val heq
  obtain ⟨c, _, hc⟩ := flagHom_eq_one_imp_scalar (A ^ n) h1'
  have h01 := congrFun (congrFun hc 0) 1
  rw [hpow n] at h01
  have hnat : (n : QBar) = 0 := by simpa only [Nat.cast_eq_zero, Nat.succ_eq_add_one,
      Nat.reduceAdd, Fin.isValue, Matrix.cons_val', Matrix.cons_val_one, Matrix.cons_val_zero,
      Matrix.cons_val_fin_one, Matrix.smul_apply, ne_eq, zero_ne_one, not_false_eq_true,
      Matrix.one_apply_ne, smul_eq_mul, mul_zero] using h01
  have : n = 0 := Nat.cast_eq_zero.mp hnat
  omega

/-! ### Part 6: Public solutions to the 10 open `HomeomorphismProfiles` problems -/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

public theorem op6361 : HomeomorphismProfile00101111101100001001000 := by
  obtain ⟨R⟩ := affF2Data.exists_rigidSeed
  refine ⟨affF2Data.BN R, inferInstance,
    affF2Data.bn_stronglyTwoHomogeneous R affF2_s2h,
    affF2Data.bn_torsion R affF2_torsion,
    affF2Data.bn_not_compact R,
    affF2Data.bn_not_t2 R,
    affF2Data.bn_t1 R,
    affF2Data.bn_countableHomeo R,
    affF2Data.bn_compactOpenHomeoGroup R,
    affF2Data.bn_not_hfpp R affF2_not_hfpp,
    affF2Data.bn_not_slh R,
    affF2Data.bn_not_cdh R⟩

public theorem op6355 : HomeomorphismProfile00101011101100001001000 := by
  obtain ⟨R⟩ := affF2Data.exists_rigidSeed
  have hncog : ¬ CompactOpenHomeoGroup (affF2Data.BU R) :=
    affF2Data.bu_not_cog_of_abelian_cofinite_orbit R affF2TransSubgroup
      (fun a b ↦ Subtype.ext (AffF2.ext'
        (by
          change a.val.lin * b.val.lin = b.val.lin * a.val.lin
          rw [a.property, b.property])
        (by
          change (a.val.lin : F2Bar) * b.val.trans + a.val.trans =
            (b.val.lin : F2Bar) * a.val.trans + b.val.trans
          rw [a.property, b.property]; simp only [Units.val_one, one_mul]; ring)))
      ⟨⟨1, 1⟩, rfl⟩ (fun h ↦ one_ne_zero (congrArg AffF2.trans h)) ∅
      (fun _ _ h ↦ (Finset.notMem_empty _ h).elim)
      (fun x y _ _ ↦ ⟨⟨⟨1, y - x⟩, rfl⟩, by change 1 * x + (y - x) = y; ring⟩)
  refine ⟨affF2Data.BU R, inferInstance,
    affF2Data.bu_stronglyTwoHomogeneous R affF2_s2h,
    affF2Data.bu_torsion R affF2_torsion,
    affF2Data.bu_not_compact R,
    affF2Data.bu_not_t2 R,
    affF2Data.bu_t1 R,
    affF2Data.bu_countableHomeo R,
    hncog,
    affF2Data.bu_not_hfpp R affF2_not_hfpp,
    affF2Data.bu_not_slh R,
    affF2Data.bu_not_cdh R⟩

public theorem op6364 : HomeomorphismProfile00101111101110001001000 := by
  obtain ⟨R⟩ := (pgl2Data F2Bar).exists_rigidSeed
  refine ⟨(pgl2Data F2Bar).BN R, inferInstance,
    (pgl2Data F2Bar).bn_stronglyTwoHomogeneous R pgl2_s2h,
    (pgl2Data F2Bar).bn_torsion R pgl2_f2Bar_torsion,
    (pgl2Data F2Bar).bn_not_compact R,
    (pgl2Data F2Bar).bn_not_t2 R,
    (pgl2Data F2Bar).bn_t1 R,
    (pgl2Data F2Bar).bn_countableHomeo R,
    (pgl2Data F2Bar).bn_compactOpenHomeoGroup R,
    (pgl2Data F2Bar).bn_hfpp R pgl2_hfpp,
    (pgl2Data F2Bar).bn_not_slh R,
    (pgl2Data F2Bar).bn_not_cdh R⟩

public theorem op6358 : HomeomorphismProfile00101011101110001001000 := by
  obtain ⟨R⟩ := (pgl2Data F2Bar).exists_rigidSeed
  let b0A : GL (Fin 2) F2Bar := mkGL2 1 1 0 1 (by simp)
  let b0 : pgl2TransSubgroup F2Bar := ⟨⟨mobiusHom F2Bar b0A, ⟨b0A, rfl⟩⟩, ⟨1, rfl⟩⟩
  have hb0 : b0.val ≠ 1 := fun h ↦ by
    have := congrArg (fun k : PGL2 F2Bar ↦ k.val (some 0)) h
    simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_one, mul_zero, sub_zero, ne_eq,
        one_ne_zero, not_false_eq_true, div_self, div_one, neg_zero, MonoidHom.coe_mk,
        OneHom.coe_mk, Equiv.coe_fn_mk, mobiusFun, Fin.isValue, Matrix.cons_val',
        Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, zero_add, ↓reduceIte,
        OneMemClass.coe_one, Equiv.Perm.coe_one, id_eq, Option.some.injEq, b0A, b0] at this
  have hncog : ¬ CompactOpenHomeoGroup ((pgl2Data F2Bar).BU R) :=
    (pgl2Data F2Bar).bu_not_cog_of_abelian_cofinite_orbit R (pgl2TransSubgroup F2Bar)
      (fun a b ↦ by
        obtain ⟨s, hs⟩ := a.property
        obtain ⟨t, ht⟩ := b.property
        apply Subtype.ext; apply Subtype.ext; apply Equiv.ext; intro p
        change a.val.val (b.val.val p) = b.val.val (a.val.val p)
        rw [hs, ht]
        cases p with
        | none => simp only [mobiusHom, Matrix.coe_units_inv, mkGL2, mul_one, mul_zero, sub_zero,
            ne_eq, one_ne_zero, not_false_eq_true, div_self, div_one, neg_zero, MonoidHom.coe_mk,
            OneHom.coe_mk, Equiv.coe_fn_mk, mobiusFun, Fin.isValue, Matrix.cons_val',
            Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one, ↓reduceIte]
        | some x => simp [mkGL2, mobiusHom, mobiusFun]; ring)
      b0 hb0 {none}
      (fun a x hx ↦ by
        rw [Finset.mem_singleton] at hx; subst hx
        obtain ⟨t, ht⟩ := a.property
        change a.val.val none = none
        rw [ht]; simp [mkGL2, mobiusHom, mobiusFun])
      (fun x y hx hy ↦ by
        cases x with
        | none => exact (hx (Finset.mem_singleton_self none)).elim
        | some a =>
          cases y with
          | none => exact (hy (Finset.mem_singleton_self none)).elim
          | some b =>
            let A : GL (Fin 2) F2Bar := mkGL2 1 (b - a) 0 1 (by simp)
            refine ⟨⟨⟨mobiusHom F2Bar A, ⟨A, rfl⟩⟩, ⟨b - a, rfl⟩⟩, ?_⟩
            change mobiusFun A.val (some a) = some b
            simp [A, mkGL2, mobiusFun])
  refine ⟨(pgl2Data F2Bar).BU R, inferInstance,
    (pgl2Data F2Bar).bu_stronglyTwoHomogeneous R pgl2_s2h,
    (pgl2Data F2Bar).bu_torsion R pgl2_f2Bar_torsion,
    (pgl2Data F2Bar).bu_not_compact R,
    (pgl2Data F2Bar).bu_not_t2 R,
    (pgl2Data F2Bar).bu_t1 R,
    (pgl2Data F2Bar).bu_countableHomeo R,
    hncog,
    (pgl2Data F2Bar).bu_hfpp R pgl2_hfpp,
    (pgl2Data F2Bar).bu_not_slh R,
    (pgl2Data F2Bar).bu_not_cdh R⟩

public theorem op6397 : HomeomorphismProfile00100111001100001001000 := by
  obtain ⟨R⟩ := dInfData.exists_rigidSeed
  refine ⟨dInfData.BN R, inferInstance,
    dInfData.bn_countableHomeo R,
    dInfData.bn_finitelyManyOrbits R,
    dInfData.bn_not_abelian R dInf_not_abelian,
    dInfData.bn_not_torsion R dInf_not_torsion,
    dInfData.bn_compactOpenHomeoGroup R,
    dInfData.bn_not_hfpp R dInf_not_hfpp,
    dInfData.bn_not_t2 R,
    (dInfData.bn_connected R).toPreconnectedSpace,
    dInfData.bn_t1 R,
    dInfData.bn_not_compact R,
    dInfData.bn_bihomogeneous R dInf_bihomogeneous,
    dInfData.bn_not_stronglyTwoHomogeneous R dInf_not_s2h,
    dInfData.bn_not_slh R⟩

public theorem op6379 : HomeomorphismProfile00100011001100001001000 := by
  obtain ⟨R⟩ := dInfData.exists_rigidSeed
  have hncog : ¬ CompactOpenHomeoGroup (dInfData.BU R) :=
    dInfData.bu_not_cog_of_abelian_cofinite_orbit R dInfTransSubgroup
      (fun a b ↦ Subtype.ext (congrArg₂ DInf.mk
        (by
          change a.val.shift + (if a.val.flip then -b.val.shift else b.val.shift) =
            b.val.shift + (if b.val.flip then -a.val.shift else a.val.shift)
          rw [a.property, b.property]; simp only [Bool.false_eq_true, ↓reduceIte]; omega)
        (by
          change xor a.val.flip b.val.flip = xor b.val.flip a.val.flip
          rw [a.property, b.property])))
      ⟨⟨1, false⟩, rfl⟩ (fun h ↦ by
        have := congrArg DInf.shift h; change (1 : ℤ) = 0 at this; omega) ∅
      (fun _ _ h ↦ (Finset.notMem_empty _ h).elim)
      (fun (x y : ℤ) _ _ ↦ ⟨⟨⟨y - x, false⟩, rfl⟩, by change x + (y - x) = y; omega⟩)
  refine ⟨dInfData.BU R, inferInstance,
    dInfData.bu_countableHomeo R,
    dInfData.bu_finitelyManyOrbits R,
    dInfData.bu_not_abelian R dInf_not_abelian,
    dInfData.bu_not_torsion R dInf_not_torsion,
    hncog,
    dInfData.bu_not_hfpp R dInf_not_hfpp,
    dInfData.bu_not_t2 R,
    (dInfData.bu_connected R).toPreconnectedSpace,
    dInfData.bu_t1 R,
    dInfData.bu_not_compact R,
    dInfData.bu_bihomogeneous R dInf_bihomogeneous,
    dInfData.bu_not_stronglyTwoHomogeneous R dInf_not_s2h,
    dInfData.bu_not_slh R⟩

public theorem op6399 : HomeomorphismProfile00100111001110001001000 := by
  obtain ⟨R⟩ := (pgl2ProdData QBar).exists_rigidSeed
  have hnab : ∃ a b : (pgl2ProdData QBar).G, a * b ≠ b * a := by
    obtain ⟨a, b, hne⟩ := pgl2_not_abelian (K := QBar)
    exact ⟨(a, 1), (b, 1), fun h ↦ hne (congrArg Prod.fst h)⟩
  have hntor : ∃ g : (pgl2ProdData QBar).G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := by
    obtain ⟨g, hg⟩ := pgl2_qBar_not_torsion
    exact ⟨(g, 1), fun n hn h ↦ hg n hn (congrArg Prod.fst h)⟩
  have hhfpp : ∀ g : (pgl2ProdData QBar).G, ∃ x : (pgl2ProdData QBar).X, g • x = x := by
    intro g
    obtain ⟨x1, hx1⟩ := pgl2_hfpp g.1
    obtain ⟨x2, hx2⟩ := pgl2_hfpp g.2
    exact ⟨(x1, x2), Prod.ext hx1 hx2⟩
  refine ⟨(pgl2ProdData QBar).BN R, inferInstance,
    (pgl2ProdData QBar).bn_countableHomeo R,
    (pgl2ProdData QBar).bn_finitelyManyOrbits R,
    (pgl2ProdData QBar).bn_not_abelian R hnab,
    (pgl2ProdData QBar).bn_not_torsion R hntor,
    (pgl2ProdData QBar).bn_compactOpenHomeoGroup R,
    (pgl2ProdData QBar).bn_hfpp R hhfpp,
    (pgl2ProdData QBar).bn_not_t2 R,
    ((pgl2ProdData QBar).bn_connected R).toPreconnectedSpace,
    (pgl2ProdData QBar).bn_t1 R,
    (pgl2ProdData QBar).bn_not_compact R,
    (pgl2ProdData QBar).bn_bihomogeneous R pgl2Prod_bihomogeneous,
    (pgl2ProdData QBar).bn_not_stronglyTwoHomogeneous R pgl2Prod_not_s2h,
    (pgl2ProdData QBar).bn_not_slh R⟩

public theorem op6433 : HomeomorphismProfile00101111001110001001000 := by
  obtain ⟨R⟩ := (pgl2ProdData F2Bar).exists_rigidSeed
  have hnab : ∃ a b : (pgl2ProdData F2Bar).G, a * b ≠ b * a := by
    obtain ⟨a, b, hne⟩ := pgl2_not_abelian (K := F2Bar)
    exact ⟨(a, 1), (b, 1), fun h ↦ hne (congrArg Prod.fst h)⟩
  have htor : ∀ g : (pgl2ProdData F2Bar).G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
    intro g
    obtain ⟨n1, hn1, h1⟩ := pgl2_f2Bar_torsion g.1
    obtain ⟨n2, hn2, h2⟩ := pgl2_f2Bar_torsion g.2
    refine ⟨n1 * n2, Nat.mul_pos hn1 hn2, Prod.ext ?_ ?_⟩
    · change g.1 ^ (n1 * n2) = 1; rw [pow_mul, h1, one_pow]
    · change g.2 ^ (n1 * n2) = 1; rw [mul_comm, pow_mul, h2, one_pow]
  have hhfpp : ∀ g : (pgl2ProdData F2Bar).G, ∃ x : (pgl2ProdData F2Bar).X, g • x = x := by
    intro g
    obtain ⟨x1, hx1⟩ := pgl2_hfpp g.1
    obtain ⟨x2, hx2⟩ := pgl2_hfpp g.2
    exact ⟨(x1, x2), Prod.ext hx1 hx2⟩
  refine ⟨(pgl2ProdData F2Bar).BN R, inferInstance,
    (pgl2ProdData F2Bar).bn_countableHomeo R,
    (pgl2ProdData F2Bar).bn_finitelyManyOrbits R,
    (pgl2ProdData F2Bar).bn_not_abelian R hnab,
    (pgl2ProdData F2Bar).bn_torsion R htor,
    (pgl2ProdData F2Bar).bn_compactOpenHomeoGroup R,
    (pgl2ProdData F2Bar).bn_hfpp R hhfpp,
    (pgl2ProdData F2Bar).bn_not_t2 R,
    ((pgl2ProdData F2Bar).bn_connected R).toPreconnectedSpace,
    (pgl2ProdData F2Bar).bn_t1 R,
    (pgl2ProdData F2Bar).bn_not_compact R,
    (pgl2ProdData F2Bar).bn_bihomogeneous R pgl2Prod_bihomogeneous,
    (pgl2ProdData F2Bar).bn_not_stronglyTwoHomogeneous R pgl2Prod_not_s2h,
    (pgl2ProdData F2Bar).bn_not_slh R⟩

public theorem op6395 : HomeomorphismProfile00100110001110001001000 := by
  obtain ⟨R⟩ := (pgl3Data QBar).exists_rigidSeed
  refine ⟨(pgl3Data QBar).BN R, inferInstance,
    (pgl3Data QBar).bn_countableHomeo R,
    (pgl3Data QBar).bn_finitelyManyOrbits R,
    (pgl3Data QBar).bn_not_abelian R pgl3_not_abelian,
    (pgl3Data QBar).bn_not_torsion R pgl3_qBar_not_torsion,
    (pgl3Data QBar).bn_compactOpenHomeoGroup R,
    (pgl3Data QBar).bn_hfpp R pgl3_hfpp,
    (pgl3Data QBar).bn_not_t2 R,
    ((pgl3Data QBar).bn_connected R).toPreconnectedSpace,
    (pgl3Data QBar).bn_t1 R,
    (pgl3Data QBar).bn_not_compact R,
    (pgl3Data QBar).bn_homogeneous R,
    (pgl3Data QBar).bn_not_bihomogeneous R pgl3_not_bihomogeneous,
    (pgl3Data QBar).bn_not_slh R⟩

public theorem op6429 : HomeomorphismProfile00101110001110001001000 := by
  obtain ⟨R⟩ := (pgl3Data F2Bar).exists_rigidSeed
  refine ⟨(pgl3Data F2Bar).BN R, inferInstance,
    (pgl3Data F2Bar).bn_countableHomeo R,
    (pgl3Data F2Bar).bn_finitelyManyOrbits R,
    (pgl3Data F2Bar).bn_not_abelian R pgl3_not_abelian,
    (pgl3Data F2Bar).bn_torsion R pgl3_f2Bar_torsion,
    (pgl3Data F2Bar).bn_compactOpenHomeoGroup R,
    (pgl3Data F2Bar).bn_hfpp R pgl3_hfpp,
    (pgl3Data F2Bar).bn_not_t2 R,
    ((pgl3Data F2Bar).bn_connected R).toPreconnectedSpace,
    (pgl3Data F2Bar).bn_t1 R,
    (pgl3Data F2Bar).bn_not_compact R,
    (pgl3Data F2Bar).bn_homogeneous R,
    (pgl3Data F2Bar).bn_not_bihomogeneous R pgl3_not_bihomogeneous,
    (pgl3Data F2Bar).bn_not_slh R⟩

end TopologyByExample.OpenProblems.Solutions.AgyHomeoBlockActions

end
end _Consolidated_001
