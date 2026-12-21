/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Conditional.EfimovSplittingTower
public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1

/-!
# Efimov spaces below `ℵ_ω`

Every countable subset of a set of size `ℵ_n` lies in one member of a family of `ℵ_n`
countable subsets. This is proved by induction on `n`: well-order a set of size `ℵ_{n+1}` so
that all initial segments have size at most `ℵ_n`. A countable subset is then bounded, because
countably many initial segments cannot cover the whole set.

With the splitting-tower criterion this shows that if `𝔰 < ℵ_ω` and `𝔰 < 𝔠`, an Efimov space
exists. So a positive answer to Efimov's problem forces `𝔰 = 𝔠` or `𝔰 ≥ ℵ_ω`. Independently,
a positive answer forces every infinite compact space without nontrivial convergent sequences to
have weight at least `𝔠`.

This file was written by Claude Opus (Anthropic's AI model; the session was configured as
Claude Opus 5.6 and later reported Claude Opus 5.5) working under the direction of Deklan
Webster.
-/

open Set Cardinal Function Order
open scoped Ordinal

namespace TopologyByExample.EfimovSplitting

/-- Every countable subset of `T` lies in a member of a family of at most `κ` countable sets. -/
def Cof (T : Type) (κ : Cardinal.{0}) : Prop :=
  ∃ 𝒞 : Set (Set T), (∀ C ∈ 𝒞, C.Countable) ∧ (∀ A : Set T, A.Countable → ∃ C ∈ 𝒞, A ⊆ C) ∧
    #𝒞 ≤ κ

theorem Cof.of_embedding {T T' : Type} {κ : Cardinal.{0}} (f : T ↪ T') (h : Cof T' κ) :
    Cof T κ := by
  obtain ⟨𝒞, hc, hcov, hk⟩ := h
  refine ⟨preimage f '' 𝒞, ?_, fun A hA ↦ ?_, mk_image_le.trans hk⟩
  · rintro _ ⟨C, hC, rfl⟩
    exact (hc C hC).preimage f.injective
  · obtain ⟨C, hC, hAC⟩ := hcov _ (hA.image f)
    exact ⟨f ⁻¹' C, mem_image_of_mem _ hC, fun a ha ↦ hAC (mem_image_of_mem f ha)⟩

theorem cof_of_countable {T : Type} (h : #T ≤ ℵ₀) : Cof T ℵ₀ := by
  refine ⟨{Set.univ}, fun C hC ↦ ?_, fun A _ ↦ ⟨Set.univ, rfl, subset_univ A⟩, ?_⟩
  · rw [mem_singleton_iff.1 hC]
    exact countable_univ_iff.2 (mk_le_aleph0_iff.1 h)
  · simp

theorem cof_succ {μ : Cardinal.{0}} (hμ : ℵ₀ ≤ μ) (ih : ∀ T : Type, #T ≤ μ → Cof T μ)
    {W : Type} (hW : #W = succ μ) : Cof W (succ μ) := by
  classical
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt W
  have hseg (w : W) : #(Iic w) ≤ μ := by
    have := mk_Iic_lt w hord (hW ▸ hμ.trans (le_succ μ))
    rwa [hW, lt_succ_iff] at this
  choose 𝒞 h𝒞c h𝒞cov h𝒞k using fun w ↦ ih (Iic w) (hseg w)
  have hbound (A : Set W) (hA : A.Countable) : ∃ w, A ⊆ Iic w := by
    by_contra! hn
    have hcov : (univ : Set W) ⊆ ⋃ a : A, Iic a.val := by
      intro w _
      obtain ⟨a, ha, hwa⟩ := not_subset.1 (hn w)
      exact mem_iUnion.2 ⟨⟨a, ha⟩, (lt_of_not_ge hwa).le⟩
    have hle : succ μ ≤ μ := by
      calc succ μ = #(univ : Set W) := by rw [mk_univ, hW]
        _ ≤ #(⋃ a : A, Iic a.val) := mk_le_mk_of_subset hcov
        _ ≤ #A * ⨆ a : A, #(Iic a.val) := mk_iUnion_le _
        _ ≤ ℵ₀ * μ := by
          gcongr
          · exact mk_le_aleph0_iff.2 hA.to_subtype
          · exact ciSup_le' fun a ↦ hseg a.val
        _ = μ := aleph0_mul_eq hμ
    exact (lt_succ_of_not_isMax (not_isMax μ)).not_ge hle
  refine ⟨range fun p : (Σ w : W, 𝒞 w) ↦ Subtype.val '' p.2.val, ?_, fun A hA ↦ ?_, ?_⟩
  · rintro _ ⟨⟨w, C, hC⟩, rfl⟩
    exact (h𝒞c w C hC).image _
  · obtain ⟨w, hw⟩ := hbound A hA
    obtain ⟨C, hC, hAC⟩ := h𝒞cov w (Subtype.val ⁻¹' A)
      (hA.preimage Subtype.val_injective)
    refine ⟨_, ⟨⟨w, C, hC⟩, rfl⟩, fun a ha ↦ ⟨⟨a, hw ha⟩, hAC ha, rfl⟩⟩
  · calc #(range fun p : (Σ w : W, 𝒞 w) ↦ Subtype.val '' p.2.val)
          ≤ #(Σ w : W, 𝒞 w) := mk_range_le
      _ = sum fun w ↦ #(𝒞 w) := mk_sigma _
      _ ≤ sum fun _ : W ↦ μ := sum_le_sum _ _ fun w ↦ h𝒞k w
      _ = #W * μ := by simp
      _ ≤ succ μ := by
          rw [hW]
          exact mul_le_of_le (hμ.trans (le_succ μ)) le_rfl (le_succ μ)

theorem cof_aleph (n : ℕ) : ∀ T : Type, #T ≤ ℵ_ n → Cof T (ℵ_ n) := by
  induction n with
  | zero =>
    intro T hT
    simp only [Nat.cast_zero, aleph_zero] at hT ⊢
    exact cof_of_countable hT
  | succ n ih =>
    intro T hT
    have he : ℵ_ (↑(n + 1) : Ordinal) = succ (ℵ_ (n : Ordinal)) := by
      rw [succ_aleph, Nat.cast_succ]
    rw [he] at hT ⊢
    obtain ⟨f⟩ : Nonempty (T ↪ (succ (ℵ_ (n : Ordinal))).out) :=
      (Cardinal.le_def _ _).1 (hT.trans (mk_out _).ge)
    exact (cof_succ (aleph0_le_aleph _) ih (mk_out _)).of_embedding f

theorem cofinalCountable_aleph (n : ℕ) : CofinalCountable (ℵ_ n) := by
  obtain ⟨𝒞, h⟩ := cof_aleph n _ (mk_out (ℵ_ (n : Ordinal))).le
  exact ⟨_, 𝒞, mk_out _, h⟩

/-- If `𝔰 ≤ ℵ_n < 𝔠`, there is an Efimov space. -/
public theorem not_efimovProblem_of_aleph (n : ℕ)
    (hs : CardinalCharacteristics.splittingNumber ≤ ℵ_ n)
    (hc : ℵ_ (n : Ordinal) < Cardinal.continuum.{0}) :
    ¬ OpenProblems.SetTheoreticFlagship.EfimovProblem :=
  not_efimovProblem hs (cofinalCountable_aleph n) hc

/-- **Corollary B.** A positive answer to Efimov's problem forces `𝔰 = 𝔠` or `𝔰 ≥ ℵ_ω`. -/
public theorem splittingNumber_of_efimovProblem
    (h : OpenProblems.SetTheoreticFlagship.EfimovProblem) :
    CardinalCharacteristics.splittingNumber = Cardinal.continuum.{0} ∨
      ℵ_ ω ≤ CardinalCharacteristics.splittingNumber := by
  by_contra! hn
  obtain ⟨hne, hlt⟩ := hn
  have h0 : ℵ₀ ≤ CardinalCharacteristics.splittingNumber :=
    CardinalCharacteristics.aleph0_lt_splittingNumber.le
  obtain ⟨o, ho⟩ := mem_range_aleph_iff.2 h0
  rw [← ho, aleph_lt_aleph] at hlt
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 hlt
  refine not_efimovProblem_of_aleph n ho.ge ?_ h
  rw [ho]
  exact lt_of_le_of_ne CardinalCharacteristics.splittingNumber_le_continuum hne

/-- In particular a positive answer implies that `𝔰 = ℵ₁` only under CH. -/
public theorem ch_of_efimovProblem (h : OpenProblems.SetTheoreticFlagship.EfimovProblem)
    (hs : CardinalCharacteristics.splittingNumber = ℵ₁) : Cardinal.continuum.{0} = ℵ₁ := by
  rcases splittingNumber_of_efimovProblem h with h' | h'
  · exact h'.symm.trans hs
  · rw [hs, aleph_le_aleph] at h'
    exact absurd h' (not_le.2 Ordinal.one_lt_omega0)

/-- The splitting number of the open-problems catalogue is the library's splitting number. -/
public theorem openProblems_splittingNumber_eq :
    OpenProblems.splittingNumber = CardinalCharacteristics.splittingNumber := by
  dsimp only [OpenProblems.splittingNumber]
  refine le_antisymm ?_ ?_
  · obtain ⟨S, hS, hcard⟩ := CardinalCharacteristics.splittingNumber_exists_witness
    have hmem : #S ∈ {κ : Cardinal.{0} | ∃ T : Set (Set ℕ),
        CardinalCharacteristics.IsSplittingFamily T ∧ #T = κ} := ⟨S, hS, rfl⟩
    exact (csInf_le' hmem).trans hcard.le
  · obtain ⟨S, hS, _⟩ := CardinalCharacteristics.splittingNumber_exists_witness
    have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ T : Set (Set ℕ),
        CardinalCharacteristics.IsSplittingFamily T ∧ #T = κ} :=
      ⟨#S, Set.mem_ofPred_eq.mpr ⟨S, hS, rfl⟩⟩
    refine le_csInf hne ?_
    rintro κ ⟨T, hT, rfl⟩
    exact CardinalCharacteristics.splittingNumber_le_of_witness hT

/-- Corollary B with the catalogue's splitting number. -/
public theorem openProblems_splittingNumber_of_efimovProblem
    (h : OpenProblems.SetTheoreticFlagship.EfimovProblem) :
    OpenProblems.splittingNumber = Cardinal.continuum.{0} ∨
      ℵ_ ω ≤ OpenProblems.splittingNumber := by
  rw [openProblems_splittingNumber_eq]
  exact splittingNumber_of_efimovProblem h

/-- A space containing `βℕ` has weight at least `𝔠`, through the π-character of a closed part
of `βℕ`. -/
public theorem continuum_le_of_containsBetaNat {X : Type} [TopologicalSpace X]
    (hb : ContainsBetaNat X) {B : Set (Set X)} (hB : TopologicalSpace.IsTopologicalBasis B) :
    Cardinal.continuum.{0} ≤ #B := by
  obtain ⟨e, he⟩ := hb.out
  obtain ⟨K, -, ⟨p, hp⟩, hK⟩ :=
    OpenProblems.Solutions.TbeOp0562.exists_isClosed_continuum_le_topPiCharacterAt
  have hg : Topology.IsEmbedding (e ∘ Subtype.val : K → X) :=
    he.comp Topology.IsEmbedding.subtypeVal
  let q : K := ⟨p, hp⟩
  let F : Set (Set K) := (preimage (e ∘ Subtype.val)) '' {U ∈ B | e p ∈ U}
  have hle : OpenProblems.topPiCharacterAt K q ≤ #F := by
    refine csInf_le' ⟨F, ?_, ?_, rfl⟩
    · rintro _ ⟨U, ⟨hUB, hpU⟩, rfl⟩
      exact ⟨(hB.isOpen hUB).preimage hg.continuous, q, hpU⟩
    · intro W hW hq
      obtain ⟨O, hO, rfl⟩ := hg.isInducing.isOpen_iff.1 hW
      obtain ⟨U, hUB, hpU, hUO⟩ := hB.exists_subset_of_mem_open hq hO
      exact ⟨_, ⟨U, ⟨hUB, hpU⟩, rfl⟩, preimage_mono hUO⟩
  exact (hK q).trans (hle.trans (mk_image_le.trans (mk_le_mk_of_subset fun U hU ↦ hU.1)))

/-- A positive answer to Efimov's problem forces every infinite compact Hausdorff space with no
nontrivial convergent sequence to have weight at least `𝔠` (that is, `𝔷 = 𝔠`). -/
public theorem continuum_le_of_efimovProblem
    (h : OpenProblems.SetTheoreticFlagship.EfimovProblem) {X : Type} [TopologicalSpace X]
    [Infinite X] [CompactSpace X] [T2Space X] (hs : ¬ HasNontrivialConvergentSequence X)
    {B : Set (Set X)} (hB : TopologicalSpace.IsTopologicalBasis B) :
    Cardinal.continuum.{0} ≤ #B :=
  continuum_le_of_containsBetaNat ((h X ‹_› ‹_› ‹_›).resolve_left hs) hB

end TopologyByExample.EfimovSplitting
