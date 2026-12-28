/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LaverHurewicz
import TopologyByExample.OpenProblems.Resolved.TauPuncture
import all TopologyByExample.Theorems.HurewiczGroupable
import Mathlib.Data.Fintype.Basic

/-!
# τ-groupable selections from ω-covers

A Hurewicz space has the selection property `S_fin(Ω, 𝒪_{τ-gp})`: from a sequence of open
ω-covers one can choose finite subfamilies whose union is the union of a disjoint sequence of finite
families that either all cover the space, or have unions that form a τ-cover. Under the Laver
principles the converse holds.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.LaverChains

open Alpha SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

/-- The open covers that are unions of a disjoint sequence of finite families, which all cover the
space or have unions that form a τ-cover. -/
def tauGroupable (X : Type) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsOpenCover 𝒰 ∧ ∃ F : ℕ → Finset (Set X),
    (∀ n, ∀ U ∈ F n, U ∈ 𝒰) ∧ Pairwise (fun m n ↦ Disjoint (F m) (F n)) ∧
    (⋃ n, (F n : Set (Set X))) = 𝒰 ∧
    ((∀ n, (⋃ U ∈ F n, U) = univ) ∨ range (fun n ↦ ⋃ U ∈ F n, U) ∈ tauCovers X)}

/-- A Hurewicz space satisfies `S_fin(Ω, 𝒪_{τ-gp})`. -/
theorem sfin_tauGroupable_of_hurewicz [SecondCountableTopology X] (h : Hurewicz X) :
    SelectionSfin (omegaCovers X) (tauGroupable X) := by
  classical
  intro 𝒰 h𝒰
  choose 𝒱 h𝒱 h𝒱' h𝒱c using fun n ↦ TauSelections.omegaCovers_countable (h𝒰 n)
  obtain ⟨E, hE, hE'⟩ := trim_countable h𝒱c
  let 𝒲 (n : ℕ) : Set (Set X) := 𝒱 n \ E n
  have h𝒲 (n) : 𝒲 n ∈ omegaCovers X := TauSelections.omegaCovers_sdiff (h𝒱' n) (hE n)
  obtain ⟨F, hF⟩ := h.select (fun n (j : 𝒲 n) ↦ j.val) (fun n j ↦ (h𝒲 n).1.isOpen _ j.property)
    fun n x ↦ by
      obtain ⟨A, hA, hx⟩ := (h𝒲 n).1.covers x
      exact ⟨⟨A, hA⟩, hx⟩
  let G (n : ℕ) : Finset (Set X) := (F n).image Subtype.val
  have hG (n) (U) (hU : U ∈ G n) : U ∈ 𝒲 n := by
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hU
    exact j.property
  have hGx (x) : ∀ᶠ n in atTop, ∃ U ∈ G n, x ∈ U := (hF x).mono fun n ⟨j, hj, hx⟩ ↦
    ⟨j.val, Finset.mem_image_of_mem _ hj, hx⟩
  obtain ⟨e, -, he⟩ := exists_seq_of_forall_finset_exists (fun _ : ℕ ↦ True)
    (fun m n ↦ m < n ∧ Disjoint (G m) (G n)) fun s _ ↦ by
      have h1 : ∀ᶠ n in atTop, ∀ m ∈ s, m < n ∧ Disjoint (G m) (G n) := by
        refine (eventually_all_finset s).mpr fun m _ ↦ (eventually_gt_atTop m).and ?_
        have h2 : ∀ᶠ n in atTop, ∀ U ∈ G m, U ∉ 𝒲 n :=
          (eventually_all_finset _).mpr fun U _ ↦ hE' U
        filter_upwards [h2] with n hn
        exact Finset.disjoint_left.mpr fun U hU hU' ↦ hn U hU (hG n U hU')
      obtain ⟨n, hn⟩ := h1.exists
      exact ⟨n, trivial, hn⟩
  have hem : StrictMono e := fun m n hmn ↦ (he m n hmn).1
  -- it suffices to choose a sequence of stages with the alternative
  suffices hs : ∃ σ : ℕ → ℕ, StrictMono σ ∧ ((∀ n, (⋃ U ∈ G (e (σ n)), U) = univ) ∨
      range (fun n ↦ ⋃ U ∈ G (e (σ n)), U) ∈ tauCovers X) by
    obtain ⟨σ, hσ, halt⟩ := hs
    let P (j : ℕ) := G (e (σ j))
    have hU : (⋃ n, (if n ∈ range (e ∘ σ) then (G n : Set (Set X)) else ∅)) =
        ⋃ j, (P j : Set (Set X)) := by
      ext U
      simp only [mem_iUnion]
      constructor
      · rintro ⟨n, hn⟩
        split at hn
        · next hr =>
          obtain ⟨j, rfl⟩ := hr
          exact ⟨j, hn⟩
        · exact hn.elim
      · rintro ⟨j, hj⟩
        have hr : e (σ j) ∈ range (e ∘ σ) := ⟨j, rfl⟩
        exact ⟨e (σ j), by rw [ite_eq_left hr]; exact hj⟩
    refine ⟨fun n ↦ if n ∈ range (e ∘ σ) then (G n : Set (Set X)) else ∅, fun n ↦ ?_, ?_⟩
    · dsimp only
      split
      · exact ⟨(G n).finite_toSet, fun U hU ↦ h𝒱 n (hG n U hU).1⟩
      · exact ⟨finite_empty, empty_subset _⟩
    · rw [hU]
      have hPx (x : X) : ∃ U ∈ ⋃ j, (P j : Set (Set X)), x ∈ U := by
        obtain ⟨j, U, hU, hx⟩ := ((hem.comp hσ).tendsto_atTop.eventually (hGx x)).exists
        exact ⟨U, mem_iUnion.mpr ⟨j, hU⟩, hx⟩
      have hPW (U) (hU : U ∈ ⋃ j, (P j : Set (Set X))) : ∃ n, U ∈ 𝒲 n := by
        obtain ⟨j, hj⟩ := mem_iUnion.mp hU
        exact ⟨_, hG _ U hj⟩
      have hne : Nonempty X := by
        by_contra hc
        rw [not_nonempty_iff] at hc
        obtain ⟨U, hU⟩ := (h𝒲 0).1.nonempty
        exact (h𝒲 0).1.not_univ (eq_univ_of_forall (s := U) (fun x ↦ isEmptyElim x) ▸ hU)
      refine ⟨⟨⟨?_, hPx, fun hu ↦ ?_⟩, fun U hU ↦ ?_⟩, P, fun n U hU ↦ mem_iUnion.mpr ⟨n, hU⟩,
        fun m n hmn ↦ ?_, rfl, halt⟩
      · obtain ⟨U, hU, -⟩ := hPx hne.some
        exact ⟨U, hU⟩
      · obtain ⟨n, hn⟩ := hPW _ hu
        exact (h𝒲 n).1.not_univ hn
      · obtain ⟨n, hn⟩ := hPW _ hU
        exact (h𝒲 n).1.isOpen _ hn
      · rcases lt_or_gt_of_ne hmn with hl | hl
        · exact (he _ _ (hσ hl)).2
        · exact (he _ _ (hσ hl)).2.symm
  let V (n : ℕ) : Set X := ⋃ U ∈ G (e n), U
  have hV (x) : ∀ᶠ n in atTop, x ∈ V n := (hem.tendsto_atTop.eventually (hGx x)).mono
    fun n ⟨U, hU, hx⟩ ↦ mem_iUnion₂.mpr ⟨U, hU, hx⟩
  by_cases hinf : {n | V n = univ}.Infinite
  · exact ⟨Nat.nth (· ∈ {n | V n = univ}), Nat.nth_strictMono hinf,
      Or.inl fun n ↦ Nat.nth_mem_of_infinite hinf n⟩
  · obtain ⟨N, hN⟩ := (not_infinite.mp hinf).bddAbove
    refine ⟨fun n ↦ N + 1 + n, fun m n hmn ↦ Nat.add_lt_add_left hmn _, Or.inr ?_⟩
    refine gammaCovers_subset_tauCovers (range_mem_gammaCovers_of_eventually
      (fun n ↦ V (N + 1 + n)) (fun n ↦ ?_) (fun n hn ↦ ?_) fun x ↦ ?_)
    · exact isOpen_biUnion fun U hU ↦ (h𝒲 _).1.isOpen U (hG _ U hU)
    · have : N + 1 + n ≤ N := hN hn
      omega
    · exact (tendsto_atTop_mono (fun n ↦ Nat.le_add_left n (N + 1)) tendsto_id).eventually (hV x)

/-- Under the Laver principles, `S_fin(Ω, 𝒪_{τ-gp})` yields bounds for countable open covers. -/
theorem boundedCovers_of_sfin_tauGroupable (hp : LaverPrinciples)
    (h : SelectionSfin (omegaCovers X) (tauGroupable X)) : BoundedCovers X := by
  classical
  refine boundedCovers_of_descending fun W hW ↦ ?_
  obtain ⟨ℱ, hℱ, -, P, hP, hd, -, halt⟩ := h (fun n ↦ range (W n)) fun n ↦ by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ ?_
    · rintro _ ⟨k, rfl⟩
      exact hW.isOpen n k
    · rintro ⟨k, hk⟩
      exact hW.proper n k hk
    · choose k hk using hW.covers n
      exact ⟨_, mem_range_self (s.sup k), fun x hx ↦ hW.mono n (Finset.le_sup (f := k) hx) (hk x)⟩
  let V (j : ℕ) : Set X := ⋃ U ∈ P j, U
  obtain ⟨D, hD⟩ : ∃ D : Set ℕ, IsChainFamily fun x ↦ {n ∈ D | x ∈ V n} := by
    rcases halt with hall | hτ
    · refine ⟨univ, ?_⟩
      have : (fun x ↦ {n ∈ (univ : Set ℕ) | x ∈ V n}) = fun _ ↦ univ := by
        funext x
        refine eq_univ_of_forall fun n ↦ ⟨trivial, ?_⟩
        rw [show V n = univ from hall n]
        trivial
      rw [this]
      exact ⟨fun _ ↦ infinite_univ, fun _ _ ↦ Or.inl (by simp)⟩
    · exact exists_chainFamily hτ
  obtain ⟨g, hg⟩ := hD.exists_meeting hp
  -- late groups contain no sets from early rounds
  have hlate (M : ℕ) : ∃ c, M ≤ c ∧ ∀ j ≥ c, ∀ U ∈ P j, ∀ n < M, U ∉ ℱ n := by
    have hfin : (⋃ n ∈ Iio M, ℱ n).Finite := (finite_Iio M).biUnion fun n _ ↦ (hℱ n).1
    have h1 : ∀ᶠ j in atTop, ∀ U ∈ ⋃ n ∈ Iio M, ℱ n, U ∉ P j := by
      refine (eventually_all_finite hfin).mpr fun U _ ↦ ?_
      have h2 : {j | U ∈ P j}.Subsingleton := fun i hi j hj ↦ by_contra fun hij ↦
        Finset.disjoint_left.mp (hd hij) hi hj
      have h3 := h2.finite.eventually_cofinite_notMem
      rwa [Nat.cofinite_eq_atTop] at h3
    obtain ⟨c, hc⟩ := eventually_atTop.mp (h1.and (eventually_ge_atTop M))
    exact ⟨max c M, le_max_right _ _, fun j hj U hU n hn hUn ↦
      (hc j (le_of_max_le_left hj)).1 U (mem_iUnion₂.mpr ⟨n, hn, hUn⟩) hU⟩
  choose c hcM hc using hlate
  have hbound (M : ℕ) : ∃ k, ⋃₀ {U | ∃ j, c M ≤ j ∧ j < g (c M) ∧ U ∈ P j} ⊆ W M k := by
    refine hW.sUnion_subset M ?_ ?_
    · refine ((finite_Iio (g (c M))).biUnion fun j _ ↦ (P j).finite_toSet).subset ?_
      rintro U ⟨j, -, hj, hU⟩
      exact mem_iUnion₂.mpr ⟨j, hj, hU⟩
    · rintro U ⟨j, hj, -, hU⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hP j U hU)
      obtain ⟨k, rfl⟩ := (hℱ n).2 hn
      exact ⟨k, hW.anti k (not_lt.mp fun hnM ↦ hc M j hj _ hU n hnM hn)⟩
  choose b hb using hbound
  refine ⟨b, fun x ↦ ?_⟩
  filter_upwards [(tendsto_atTop_mono hcM tendsto_id).eventually (hg x)] with M hM
  obtain ⟨j, ⟨-, hx⟩, hj, hj'⟩ := hM
  obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp hx
  exact hb M ⟨U, ⟨j, hj, hj', hU⟩, hxU⟩

end TopologyByExample.OpenProblems.Resolved.LaverChains
