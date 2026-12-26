/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConeExtensor
import Mathlib.Tactic

/-!
# The cone over the edges of a two-dimensional complex

To a complex `K` whose simplices have at most three vertices a new vertex is added, together with
the triangles spanned by the new vertex and the edges of `K`. The realization of the resulting
complex is an absolute extensor for the compact metrizable spaces of dimension at most two.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.EdgeCone

open QagtPartQ1 ClosedUnions NbhdExtensor JoinRaise Cocycle Polyhedron Modification ConeExtensor

variable {m : ℕ} {K : Set (Finset (Fin m))}

/-- The old vertices of a simplex. -/
@[expose] public def low (t : Finset (Fin (m + 1))) : Finset (Fin m) :=
  Finset.univ.filter fun i ↦ i.castSucc ∈ t

theorem mem_low {t : Finset (Fin (m + 1))} {i : Fin m} : i ∈ low t ↔ i.castSucc ∈ t := by
  simp [low]

/-- The cone over the edges of the complex. -/
@[expose] public def edgeCone (K : Set (Finset (Fin m))) : Set (Finset (Fin (m + 1))) :=
  {t | low t ∈ K ∧ (low t).card ≤ 2}

open Classical in
/-- The triangles of the complex. -/
@[expose] public noncomputable def triangles (K : Set (Finset (Fin m))) :
    Finset (Finset (Fin (m + 1))) :=
  Finset.univ.filter fun t ↦ t.card = 3 ∧ low t ∈ K ∧ Fin.last m ∉ t

/-- The complex with the additional cone. -/
@[expose] public noncomputable def coned (K : Set (Finset (Fin m))) : Set (Finset (Fin (m + 1))) :=
  attach (edgeCone K) (triangles K)

theorem mem_triangles {t : Finset (Fin (m + 1))} :
    t ∈ triangles K ↔ t.card = 3 ∧ low t ∈ K ∧ Fin.last m ∉ t := by
  classical
  simp [triangles]

theorem low_mono {s t : Finset (Fin (m + 1))} (h : s ⊆ t) : low s ⊆ low t :=
  fun _ hi ↦ mem_low.2 (h (mem_low.1 hi))

theorem card_low_le (t : Finset (Fin (m + 1))) : (low t).card ≤ t.card := by
  refine Finset.card_le_card_of_injOn Fin.castSucc (fun i hi ↦ mem_low.1 hi) fun i _ j _ h ↦ ?_
  exact Fin.castSucc_injective m h

theorem card_low {t : Finset (Fin (m + 1))} (h : Fin.last m ∉ t) : (low t).card = t.card := by
  refine le_antisymm (card_low_le t) ?_
  have : t ⊆ (low t).map Fin.castSuccEmb := fun k hk ↦ by
    refine Fin.lastCases (fun hk ↦ (h hk).elim) (fun i hk ↦ ?_) k hk
    exact Finset.mem_map.2 ⟨i, mem_low.2 hk, rfl⟩
  exact (Finset.card_le_card this).trans (Finset.card_map _).le

theorem empty_mem (hK : IsSimplicialComplex m K) : ∅ ∈ K :=
  hK.2.2 _ (hK.2.1 ⟨0, hK.1⟩) _ (Finset.empty_subset _)

theorem isSimplicialComplex_edgeCone (hK : IsSimplicialComplex m K) :
    IsSimplicialComplex (m + 1) (edgeCone K) := by
  refine ⟨m.succ_pos, fun k ↦ ⟨?_, (card_low_le _).trans (by simp)⟩, fun s hs t hts ↦
    ⟨hK.2.2 _ hs.1 _ (low_mono hts), (Finset.card_le_card (low_mono hts)).trans hs.2⟩⟩
  refine Fin.lastCases ?_ (fun i ↦ ?_) k
  · convert empty_mem hK
    ext i
    simp [mem_low, (Fin.castSucc_lt_last i).ne]
  · convert hK.2.1 i
    ext j
    simp [mem_low]

theorem isApex_edgeCone : IsApex (edgeCone K) (Fin.last m) := by
  intro s hs
  have : low (insert (Fin.last m) s) = low s := by
    ext i
    simp [mem_low, (Fin.castSucc_lt_last i).ne]
  exact ⟨this ▸ hs.1, this ▸ hs.2⟩

/-- The new complex is an absolute extensor in dimension two. -/
public theorem ext_coned (hK : IsSimplicialComplex m K) : Ext 3 (GeomRealization (coned K)) := by
  refine ext_attach (isSimplicialComplex_edgeCone hK) isApex_edgeCone _ fun t ht ↦ ?_
  obtain ⟨h3, htK, hl⟩ := mem_triangles.1 ht
  refine ⟨h3, fun s hs ↦ ⟨hK.2.2 _ htK _ (low_mono hs.1), ?_⟩, fun h ↦ ?_⟩
  · have := Finset.card_lt_card hs
    have := card_low_le s
    omega
  · have := h.2
    rw [card_low hl] at this
    omega

public theorem isSimplicialComplex_coned (hK : IsSimplicialComplex m K) :
    IsSimplicialComplex (m + 1) (coned K) := by
  have h := isSimplicialComplex_edgeCone hK
  refine ⟨h.1, fun i ↦ Or.inl (h.2.1 i), fun s hs t hts ↦ ?_⟩
  exact hs.imp (fun hs ↦ h.2.2 s hs t hts) fun ⟨t', ht', hst⟩ ↦ ⟨t', ht', hts.trans hst⟩

theorem sum_eq (x : Fin (m + 1) → ℝ) : ∑ k, x k = ∑ i : Fin m, x i.castSucc + x (Fin.last m) :=
  Fin.sum_univ_castSucc x

/-- The inclusion of the old complex. -/
public theorem exists_inclusion (hc : ∀ s ∈ K, s.card ≤ 3) :
    ∃ e : GeomRealization K → GeomRealization (coned K), Continuous e ∧
      ∀ x, (∀ i : Fin m, (e x).val i.castSucc = x.val i) ∧ (e x).val (Fin.last m) = 0 := by
  let p : (Fin m → ℝ) → Fin (m + 1) → ℝ := fun x ↦ Fin.snoc (α := fun _ ↦ ℝ) x 0
  have h1 : ∀ x (i : Fin m), p x i.castSucc = x i := fun x i ↦ Fin.snoc_castSucc _ _ _
  have h2 : ∀ x, p x (Fin.last m) = 0 := fun x ↦ Fin.snoc_last _ _
  have hp : ∀ x ∈ GeomRealization K, p x ∈ GeomRealization (coned K) := by
    rintro x ⟨h0, hs, s, hsK, hx⟩
    refine ⟨fun k ↦ Fin.lastCases (h2 x).ge (fun i ↦ (h1 x i).symm ▸ h0 i) k, ?_,
      s.map Fin.castSuccEmb, ?_, fun k ↦ ?_⟩
    · rw [sum_eq, h2, add_zero]
      simpa only [h1] using hs
    · have hl : low (s.map Fin.castSuccEmb) = s := by
        ext i
        simp [mem_low]
      by_cases h : s.card ≤ 2
      · exact Or.inl ⟨hl.symm ▸ hsK, hl.symm ▸ h⟩
      · refine Or.inr ⟨_, mem_triangles.2 ⟨?_, hl.symm ▸ hsK, ?_⟩, Subset.rfl⟩
        · rw [Finset.card_map]
          exact le_antisymm (hc s hsK) (by omega)
        · simp [Fin.ext_iff, (Fin.is_lt _).ne]
    · refine Fin.lastCases (fun h ↦ (h (h2 x)).elim) (fun i h ↦ ?_) k
      rw [h1] at h
      exact Finset.mem_map.2 ⟨i, hx i h, rfl⟩
  refine ⟨fun x ↦ ⟨p x.val, hp _ x.property⟩, (continuous_pi fun k ↦ ?_).subtype_mk _,
    fun x ↦ ⟨h1 x.val, h2 x.val⟩⟩
  refine Fin.lastCases ?_ (fun i ↦ ?_) k
  · simp only [h2]
    exact continuous_const
  · simp only [h1]
    exact (continuous_apply i).comp continuous_subtypeVal

/-- A point of the new realization is a point of the old one, or a point over an edge. -/
public theorem cases (hK : IsSimplicialComplex m K) {x : Fin (m + 1) → ℝ}
    (hx : x ∈ GeomRealization (coned K)) :
    (x (Fin.last m) = 0 ∧ (fun i : Fin m ↦ x i.castSucc) ∈ GeomRealization K) ∨
      ∃ i j, {i, j} ∈ K ∧ i ≤ j ∧ ∀ k : Fin m, k ≠ i → k ≠ j → x k.castSucc = 0 := by
  obtain ⟨h0, h1, s, hs | ⟨t, ht, hst⟩, h⟩ := hx
  · refine Or.inr ?_
    have key : ∃ i j, {i, j} ∈ K ∧ i ≤ j ∧ low s ⊆ {i, j} := by
      have h2 := hs.2
      interval_cases hc : (low s).card
      · rw [Finset.card_eq_zero.1 hc]
        exact ⟨⟨0, hK.1⟩, ⟨0, hK.1⟩, by simpa using hK.2.1 _, le_rfl, Finset.empty_subset _⟩
      · obtain ⟨i, hi⟩ := Finset.card_eq_one.1 hc
        exact ⟨i, i, by simpa using hK.2.1 _, le_rfl, by simp [hi]⟩
      · obtain ⟨i, j, -, hij⟩ := Finset.card_eq_two.1 hc
        have h3 := hs.1
        rw [hij] at h3 ⊢
        rcases le_total i j with h4 | h4
        · exact ⟨i, j, h3, h4, Subset.rfl⟩
        · exact ⟨j, i, Finset.pair_comm i j ▸ h3, h4, (Finset.pair_comm i j).subset⟩
    obtain ⟨i, j, hij, hle, hs'⟩ := key
    refine ⟨i, j, hij, hle, fun k hki hkj ↦ not_not.1 fun hk ↦ ?_⟩
    have := hs' (mem_low.2 (h _ hk))
    simp [hki, hkj] at this
  · obtain ⟨-, htK, hl⟩ := mem_triangles.1 ht
    have h2 : x (Fin.last m) = 0 := not_not.1 fun h' ↦ hl (hst (h _ h'))
    refine Or.inl ⟨h2, fun i ↦ h0 _, ?_, low t, htK, fun i hi ↦ mem_low.2 (hst (h _ hi))⟩
    rwa [sum_eq, h2, add_zero] at h1

end TopologyByExample.OpenProblems.Resolved.EdgeCone
