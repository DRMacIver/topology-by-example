/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Section2Basic

/-!
# Separating a level from the next level's new limit points

For a countable family `D` of ultrafilters which are limits of the points of level `m + 1`, are
not themselves points, and are not limits of the points of level `m`, there is one set lying in
every point of level at most `m` and in no member of `D` (Simon's Lemma 2.1). The proof uses
the OK property of the index ultrafilters.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters

namespace SimonSystem

variable (S : SimonSystem)

/-- A limit of level `m + 1` which is not a point misses every set whose level-`(m + 1)` points
are, up to finitely many, among those of a set it misses. -/
theorem not_mem_of_levelSet {m : ℕ} {d : Ultrafilter ℕ} (hd : S.InCl (m + 1) d)
    (hdx : d ∉ range S.x) {R W : Set ℕ} (hR : R ∉ d) {Fin : Set (List ℕ)} (hFin : Fin.Finite)
    (hFl : ∀ ψ ∈ Fin, ψ.length = m + 1)
    (hZ : ∀ ψ : List ℕ, ψ.length = m + 1 → W ∈ S.x ψ → R ∈ S.x ψ ∨ ψ ∈ Fin) : W ∉ d := by
  intro hW
  have hA : ∀ ψ ∈ Fin, (S.A ψ)ᶜ ∈ d := fun ψ hψ ↦ Ultrafilter.compl_mem_iff_notMem.mpr
    fun hA ↦ hdx ⟨ψ, (S.eq_of_inCl_of_A_mem hd (hFl ψ hψ) hA).symm⟩
  have hG : W ∩ Rᶜ ∩ ⋂ ψ ∈ Fin, (S.A ψ)ᶜ ∈ d :=
    inter_mem (inter_mem hW (Ultrafilter.compl_mem_iff_notMem.mpr hR)) ((biInter_mem hFin).mpr hA)
  obtain ⟨ψ', hψ', hmem⟩ := hd _ hG
  rcases hZ ψ' hψ' (mem_of_superset hmem (inter_subset_left.trans inter_subset_left)) with
    hR' | hF
  · exact (S.x ψ').compl_notMem_iff.mpr hR'
      (mem_of_superset hmem (inter_subset_left.trans inter_subset_right))
  · exact (S.x ψ').compl_notMem_iff.mpr (S.mem_A ψ')
      (mem_of_superset hmem (inter_subset_right.trans (biInter_subset_of_mem hF)))

/-- (WP) Simon's Lemma 2.1: a countable family of non-point limits of level `m + 1` that are not
limits of level `m` is avoided by a set lying in every point of level at most `m`. -/
theorem wp (m : ℕ) (D : Set (Ultrafilter ℕ)) (hD : D.Countable)
    (h1 : ∀ d ∈ D, S.InCl (m + 1) d) (h2 : ∀ d ∈ D, d ∉ range S.x)
    (h3 : ∀ d ∈ D, ¬ S.InCl m d) :
    ∃ W : Set ℕ, (∀ χ : List ℕ, χ.length ≤ m → W ∈ S.x χ) ∧ ∀ d ∈ D, W ∉ d := by
  obtain ⟨Sq, hSq1, hSq2⟩ := exists_seq_cover hD
    (fun _ Q ↦ ∀ χ : List ℕ, χ.length = m → Q ∉ S.x χ) ∅
    (fun _ _ _ ↦ Ultrafilter.empty_notMem) (fun d hd _ ↦ by
      have := h3 d hd
      unfold InCl at this
      push Not at this
      obtain ⟨Q, hQ, hQ'⟩ := this
      exact ⟨Q, hQ', hQ⟩)
  let R : ℕ → Set ℕ := decreasingSequence fun i ↦ (Sq i)ᶜ
  have hRmem : ∀ k (χ : List ℕ), χ.length = m → R k ∈ S.x χ := fun k χ hχ ↦
    decreasingSequence_mem (F := (S.x χ : Filter ℕ))
      (fun i ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hSq1 i χ hχ)) k
  have hRanti : Antitone R := decreasingSequence_antitone _
  have hRd : ∀ d ∈ D, ∃ k, R k ∉ d := by
    intro d hd
    obtain ⟨k, hk⟩ := hSq2 d hd
    exact ⟨k, fun hR ↦ Ultrafilter.compl_notMem_iff.mpr hk
      (mem_of_superset hR (decreasingSequence_subset _ k))⟩
  let Uφ : List ℕ → ℕ → Set ℕ := fun φ n ↦ {j | R n ∈ S.x (φ ++ [j])}
  have hV : ∀ φ : List ℕ, ∃ V : LinkedMatrix.Index → Set ℕ, φ.length = m →
      (∀ α, V α ∈ S.y φ) ∧ ∀ E : Finset LinkedMatrix.Index, E.Nonempty →
        (finiteIntersection V E \ Uφ φ E.card).Finite := by
    intro φ
    by_cases hφ : φ.length = m
    · obtain ⟨V, hV1, hV2⟩ := S.y_ok φ (Uφ φ) (fun n ↦ S.lim φ _ (hRmem n φ hφ))
      exact ⟨V, fun _ ↦ ⟨hV1, hV2⟩⟩
    · exact ⟨fun _ ↦ ∅, fun h ↦ absurd h hφ⟩
  choose V hV using hV
  let c : List ℕ → ℕ := Encodable.encode
  have hc : Function.Injective c := Encodable.encode_injective
  let W : LinkedMatrix.Index → Set ℕ := fun α ↦ {n | ∃ φ : List ℕ, φ.length = m ∧
    ∃ j, j ∈ V φ α ∧ j ∈ Uφ φ (c φ) ∧ n ∈ S.A (φ ++ [j])}
  have hWx : ∀ α (φ : List ℕ), φ.length = m → W α ∈ S.x φ := by
    intro α φ hφ
    rw [S.mem_x_iff]
    refine mem_of_superset (inter_mem ((hV φ hφ).1 α) (S.lim φ _ (hRmem (c φ) φ hφ)))
      fun j hj ↦ ?_
    exact mem_of_superset (S.mem_A (φ ++ [j])) fun n hn ↦ ⟨φ, hφ, j, hj.1, hj.2, hn⟩
  have hWinv : ∀ α (φ : List ℕ) j, φ.length = m → W α ∈ S.x (φ ++ [j]) →
      j ∈ V φ α ∧ j ∈ Uφ φ (c φ) := by
    intro α φ j hφ hW
    obtain ⟨n, ⟨φ', hφ', j', hV', hU', hn⟩, hnA⟩ :=
      Ultrafilter.nonempty_of_mem (inter_mem hW (S.mem_A (φ ++ [j])))
    have heq : φ' ++ [j'] = φ ++ [j] := by
      by_contra hne
      exact Set.disjoint_left.mp (S.A_disjoint _ _ (by simp [hφ, hφ']) hne) hn hnA
    obtain ⟨rfl, h2⟩ := List.append_inj' heq rfl
    obtain rfl : j' = j := by simpa using h2
    exact ⟨hV', hU'⟩
  obtain ⟨α, hα⟩ := exists_index_avoiding_of_bound (W := W) hD fun d hd ↦ by
    obtain ⟨k, hk⟩ := hRd d hd
    refine ⟨k + 1, fun E hE hEd ↦ ?_⟩
    have hne : E.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨α0, hα0⟩ := hne
    let Fin : Set (List ℕ) := ⋃ φ ∈ {φ : List ℕ | φ.length = m ∧ c φ < k},
      (fun j ↦ φ ++ [j]) '' (finiteIntersection (V φ) E \ Uφ φ E.card)
    have hFin : Fin.Finite := by
      refine Set.Finite.biUnion ?_ fun φ hφ ↦ ((hV φ hφ.1).2 E ⟨α0, hα0⟩).image _
      exact ((finite_Iio k).preimage hc.injOn).subset fun φ hφ ↦ hφ.2
    have hFl : ∀ ψ ∈ Fin, ψ.length = m + 1 := by
      intro ψ hψ
      simp only [Fin, mem_iUnion, mem_image] at hψ
      obtain ⟨φ, hφ, j, -, rfl⟩ := hψ
      simp [hφ.1]
    refine not_mem_of_levelSet S (h1 d hd) (h2 d hd) hk hFin hFl (W := finiteIntersection W E)
      (fun ψ hψ hWψ ↦ ?_) ((biInter_finset_mem E).mpr hEd)
    obtain ⟨φ, j, hφ, rfl⟩ := exists_eq_append_singleton hψ
    have hall : ∀ α ∈ E, j ∈ V φ α ∧ j ∈ Uφ φ (c φ) := fun α hα ↦
      hWinv α φ j hφ (mem_of_superset hWψ (biInter_subset_of_mem hα))
    rcases lt_or_ge (c φ) k with hck | hck
    · by_cases hj : j ∈ Uφ φ E.card
      · exact Or.inl (mem_of_superset hj (hRanti (by omega)))
      · refine Or.inr ?_
        simp only [Fin, mem_iUnion, mem_image]
        exact ⟨φ, ⟨hφ, hck⟩, j, ⟨mem_iInter₂.mpr fun α hα ↦ (hall α hα).1, hj⟩, rfl⟩
    · exact Or.inl (mem_of_superset (hall α0 hα0).2 (hRanti hck))
  exact ⟨W α, fun χ hχ ↦ S.mem_of_forall_level (hWx α) hχ, hα⟩

end SimonSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
