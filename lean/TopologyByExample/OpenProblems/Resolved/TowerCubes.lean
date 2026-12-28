/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.BlockCodes
import TopologyByExample.OpenProblems.Resolved.BlockReals
import TopologyByExample.Theorems.GammaSelection

/-!
# Cubes of towers

Let `S` be a family of sets of natural numbers that is a chain modulo finite sets, is closed under
finite changes and has no infinite pseudointersection. The sets of all triples `(r, s, t)` with
`n ∈ r` and `n ∈ s → n ∈ t` form an open ω-cover of `S ^ 3` without a τ-subcover. Under the
continuum hypothesis there is such a family in which every open ω-cover contains two disjoint
τ-covers, so the properties `S_fin(Ω, Τ)` and `Split(Ω, Τ)` are not preserved by finite powers of
sets of reals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BlockSequences

open SelectionPrinciples TauSelections

variable {X : Type} {r : X → ℕ → Bool} {S : Set (Set ℕ)}

/-- The triples of points for which `n` lies in the first set, and in the third one if it lies in
the second one. -/
def tripleSet (r : X → ℕ → Bool) (n : ℕ) : Set (Fin 3 → X) :=
  {p | r (p 0) n = true ∧ (r (p 1) n = true → r (p 2) n = true)}

theorem isOpen_tripleSet [TopologicalSpace X] (hr : Continuous r) (n : ℕ) :
    IsOpen (tripleSet r n) := by
  have h (i : Fin 3) : Continuous fun p : Fin 3 → X ↦ r (p i) n :=
    (continuous_apply n).comp (hr.comp (continuous_apply i))
  have hT : IsClopen ({true} : Set Bool) := isClopen_discrete _
  have : tripleSet r n = (fun p : Fin 3 → X ↦ r (p 0) n) ⁻¹' {true} ∩
      (((fun p : Fin 3 → X ↦ r (p 1) n) ⁻¹' {true})ᶜ ∪
        (fun p : Fin 3 → X ↦ r (p 2) n) ⁻¹' {true}) := by
    ext p
    simp only [tripleSet, mem_ofPred_eq, mem_inter_iff, mem_union, mem_compl_iff, mem_preimage,
      mem_singleton_iff, imp_iff_not_or]
  rw [this]
  exact ((hT.preimage (h 0)).inter
    ((hT.preimage (h 1)).compl.union (hT.preimage (h 2)))).isOpen

/-- Finitely many members of a tower almost contain a member. -/
theorem IsTower.exists_almost_le (hS : IsTower S) (F : Finset (Set ℕ)) (hF : ∀ t ∈ F, t ∈ S) :
    ∃ m ∈ S, ∀ t ∈ F, Almost m t := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    obtain ⟨t, ht⟩ := hS.nonempty
    exact ⟨t, ht, by simp⟩
  | insert a F _ ih =>
    obtain ⟨m, hm, hmF⟩ := ih fun t ht ↦ hF t (Finset.mem_insert_of_mem ht)
    have ha := hF a (Finset.mem_insert_self a F)
    rcases hS.chain m hm a ha with h | h
    · refine ⟨m, hm, fun t ht ↦ ?_⟩
      rcases Finset.mem_insert.mp ht with rfl | ht
      exacts [h, hmF t ht]
    · refine ⟨a, ha, fun t ht ↦ ?_⟩
      rcases Finset.mem_insert.mp ht with rfl | ht
      exacts [.of_forall fun _ ↦ id, h.trans (hmF t ht)]

/-- The cube of a tower has an open ω-cover without a τ-subcover. -/
theorem exists_omegaCover_cube [TopologicalSpace X] (hr : Continuous r) (hS : IsTower S)
    (hrS : ∀ x, supp (r x) ∈ S) (hrs : ∀ t ∈ S, ∃ x, supp (r x) = t) :
    ∃ 𝒰 ∈ omegaCovers (Fin 3 → X), ∀ 𝒱 ⊆ 𝒰, 𝒱 ∉ tauCovers (Fin 3 → X) := by
  classical
  have hdiag (x : X) (n : ℕ) : (fun _ ↦ x) ∈ tripleSet r n ↔ n ∈ supp (r x) :=
    ⟨fun h ↦ h.1, fun h ↦ ⟨h, id⟩⟩
  have hinj : Function.Injective (tripleSet r) := by
    intro n n' h
    by_contra hne
    obtain ⟨t, ht, htn⟩ := hS.exists_prefix (max n n' + 1) {n}
    obtain ⟨x, rfl⟩ := hrs t ht
    have h1 := (hdiag x n).mpr ((htn n (by lia)).mpr rfl)
    exact hne ((htn n' (by lia)).mp ((hdiag x n').mp (h ▸ h1))).symm
  refine ⟨range (tripleSet r), mem_omegaCovers_of_forall_finset_subset
    (forall_mem_range.mpr (isOpen_tripleSet hr)) ?_ fun F ↦ ?_, fun 𝒱 h𝒱 hτ ↦ ?_⟩
  · rintro ⟨n, hn⟩
    obtain ⟨t, ht, htn⟩ := hS.exists_prefix (n + 1) ∅
    obtain ⟨x, rfl⟩ := hrs t ht
    exact (htn n n.lt_succ_self).mp ((hdiag x n).mp (hn ▸ mem_univ _))
  · obtain ⟨m, hm, hmF⟩ := hS.exists_almost_le
      ((F ×ˢ (Finset.univ : Finset (Fin 3))).image fun q ↦ supp (r (q.1 q.2))) fun t ht ↦ by
        obtain ⟨q, -, rfl⟩ := Finset.mem_image.mp ht
        exact hrS _
    have hev : ∀ᶠ n in atTop, ∀ q ∈ F ×ˢ (Finset.univ : Finset (Fin 3)),
        n ∈ m → n ∈ supp (r (q.1 q.2)) :=
      (Finset.eventually_all _).mpr fun q hq ↦ hmF _ (Finset.mem_image_of_mem _ hq)
    have hfr := Nat.frequently_atTop_iff_infinite.mpr (hS.infinite m hm)
    obtain ⟨n, hn, hnF⟩ := (hfr.and_eventually hev).exists
    have h (p) (hp : p ∈ F) (i : Fin 3) : r (p i) n = true :=
      hnF (p, i) (Finset.mem_product.mpr ⟨hp, Finset.mem_univ i⟩) hn
    exact ⟨_, mem_range_self n, fun p hp ↦ ⟨h p hp 0, fun _ ↦ h p hp 2⟩⟩
  · set P : Set ℕ := {n | tripleSet r n ∈ 𝒱}
    have hP (t) (ht : t ∈ S) : (P ∩ t).Infinite := by
      obtain ⟨x, rfl⟩ := hrs t ht
      refine Infinite.of_image (tripleSet r) ((hτ.2.1 fun _ ↦ x).mono ?_)
      rintro u ⟨hu, hxu⟩
      obtain ⟨n, rfl⟩ := h𝒱 hu
      exact ⟨n, ⟨hu, (hdiag x n).mp hxu⟩, rfl⟩
    have hstep (t) (ht : t ∈ S) :
        ∃ t' ∈ S, ∃ᶠ n in atTop, n ∈ P ∧ n ∈ t ∧ n ∉ t' := by
      obtain ⟨t', ht', h⟩ := hS.unbounded _ (hP t ht)
      refine ⟨t', ht', (not_eventually.mp h).mono fun n hn ↦ ?_⟩
      obtain ⟨h1, h2⟩ := Classical.not_imp.mp hn
      exact ⟨h1.1, h1.2, h2⟩
    obtain ⟨t₀, ht₀⟩ := hS.nonempty
    obtain ⟨t₁, ht₁, h01⟩ := hstep t₀ ht₀
    obtain ⟨t₂, ht₂, h12⟩ := hstep t₁ ht₁
    have h10 : Almost t₁ t₀ := (hS.chain t₁ ht₁ t₀ ht₀).resolve_right fun h ↦ by
      obtain ⟨n, hn, hn'⟩ := (h01.and_eventually h).exists
      exact hn.2.2 (hn' hn.2.1)
    obtain ⟨x₀, rfl⟩ := hrs t₀ ht₀
    obtain ⟨x₁, rfl⟩ := hrs t₁ ht₁
    obtain ⟨x₂, rfl⟩ := hrs t₂ ht₂
    have hinf {q : Set (Fin 3 → X) → Prop} (h : ∃ᶠ n in atTop, n ∈ P ∧ q (tripleSet r n)) :
        {u ∈ 𝒱 | q u}.Infinite := by
      refine ((Nat.frequently_atTop_iff_infinite.mp h).image hinj.injOn).mono ?_
      rintro _ ⟨n, hn, rfl⟩
      exact hn
    rcases hτ.2.2 ![x₀, x₀, x₁] ![x₀, x₁, x₂] with h | h
    · refine hinf (q := fun u ↦ ![x₀, x₀, x₁] ∈ u ∧ ![x₀, x₁, x₂] ∉ u) ?_ h
      refine (h12.and_eventually h10).mono fun n hn ↦ ⟨hn.1.1, ⟨hn.2 hn.1.2.1, fun _ ↦ hn.1.2.1⟩,
        fun hu ↦ hn.1.2.2 (hu.2 hn.1.2.1)⟩
    · refine hinf (q := fun u ↦ ![x₀, x₁, x₂] ∈ u ∧ ![x₀, x₀, x₁] ∉ u) ?_ h
      exact h01.mono fun n hn ↦ ⟨hn.1, ⟨hn.2.1, fun h ↦ (hn.2.2 h).elim⟩,
        fun hu ↦ hn.2.2 (hu.2 hn.2.1)⟩

/-- Under the continuum hypothesis there is a set of reals in which every open ω-cover contains two
disjoint τ-covers, and the cube of which has an open ω-cover without a τ-subcover. -/
theorem exists_real_cube (hCH : continuum.{0} = aleph 1) :
    ∃ X : Set ℝ,
      (∀ 𝒰 ∈ omegaCovers X, ∃ 𝒰₁ 𝒰₂ : Set (Set X), Disjoint 𝒰₁ 𝒰₂ ∧ 𝒰₁ ∪ 𝒰₂ = 𝒰 ∧
        (∃ 𝒱₁ ⊆ 𝒰₁, 𝒱₁ ∈ tauCovers X) ∧ ∃ 𝒱₂ ⊆ 𝒰₂, 𝒱₂ ∈ tauCovers X) ∧
      ∃ 𝒰 ∈ omegaCovers (Fin 3 → X), ∀ 𝒱 ⊆ 𝒰, 𝒱 ∉ tauCovers (Fin 3 → X) := by
  obtain ⟨T, hT, -⟩ := exists_towers hCH
  obtain ⟨e, -, hec, hei⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    Cardinal.not_countable_real
  obtain ⟨r, hr, hrB, hrs⟩ := exists_code (hec.isClosedEmbedding hei).isEmbedding (char '' T true)
  have hrS (z) : supp (r z) ∈ T true := by
    obtain ⟨t, ht, h⟩ := hrB z
    exact h ▸ (supp_char t).symm ▸ ht
  have hrs' (t) (ht : t ∈ T true) : ∃ z, supp (r z) = t := by
    obtain ⟨z, hz⟩ := hrs _ (mem_image_of_mem char ht)
    exact ⟨z, hz ▸ supp_char t⟩
  exact ⟨e '' (char '' T true), fun 𝒰 h𝒰 ↦ split_omega_tau hr (hT true) hrS hrs' h𝒰,
    exists_omegaCover_cube hr.continuous (hT true) hrS hrs'⟩

/-- TBE-OP-3756. Under the continuum hypothesis `S_fin(Ω, Τ)` is not preserved by finite powers of
sets of reals. -/
theorem op3756 (hCH : continuum.{0} = aleph 1) :
    ¬SpmAndArxivSurveys.TsabanFinitePowersSfinOmegaTau := by
  intro h
  obtain ⟨X, hX, 𝒰, h𝒰, hn⟩ := exists_real_cube hCH
  obtain ⟨ℱ, hℱ, hτ⟩ := h X (sfin_of_split hX) 3 (fun _ ↦ 𝒰) fun _ ↦ h𝒰
  exact hn _ (iUnion_subset fun n ↦ (hℱ n).2) hτ

/-- TBE-OP-4290. Under the continuum hypothesis `Split(Ω, Τ)` is not preserved by finite powers of
sets of reals. -/
theorem op4290 (hCH : continuum.{0} = aleph 1) :
    ¬SpmAndArxivSurveys.TsabanFinitePowersSplitOmegaTau := by
  intro h
  obtain ⟨X, hX, 𝒰, h𝒰, hn⟩ := exists_real_cube hCH
  obtain ⟨𝒰₁, 𝒰₂, -, hu, ⟨𝒱, h𝒱, hτ⟩, -⟩ := h X hX 3 𝒰 h𝒰
  exact hn 𝒱 (h𝒱.trans (hu ▸ subset_union_left)) hτ

end TopologyByExample.OpenProblems.Resolved.BlockSequences
