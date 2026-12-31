/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Deletion
public import TopologyByExample.Theorems.PL.Matching.Parity

/-!
# Dual connectivity after deleting a vertex

A coloring of surviving triangles that agrees across each shared edge extends
to removed triangles by copying the color across the opposite edge. Every
edge separating colors would now have to pass through the deleted vertex.
Evenness of the boundary degree at its other endpoint excludes such an edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching Surface

variable {V : Type*} [Finite V] {K : PreAbstractSimplicialComplex V}
  {A B : Finset (Finset V)} {e t : Finset V} {v : V}

namespace Surface

/-- At least one exposed edge avoids any given vertex. -/
theorem exists_exposed_avoiding (hT : Triangles A) (hthin : Thin A)
    (hb : ∃ e, Exposed A e) (v : V) : ∃ e, Exposed A e ∧ v ∉ e := by
  classical
  obtain ⟨e, he⟩ := hb
  by_contra! hall
  have hve := hall e he
  obtain ⟨u, hue, huv⟩ := exists_mem_notMem_of_card_lt_card
    (show #({v} : Finset V) < #e by rw [card_singleton, he.1]; decide)
  have huv' : u ≠ v := fun h ↦ huv (mem_singleton.mpr h)
  have uniq (f : Finset V) (hf : Exposed A f) (huf : u ∈ f) : ({u, v} : Finset V) = f :=
    eq_of_subset_of_card_le (insert_subset huf (singleton_subset_iff.mpr (hall _ hf)))
      (by rw [hf.1, card_pair_eq_two_iff.mpr huv'])
  have heq : above (rim A) {u} = {e} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr
      (mem_above.mpr ⟨mem_rim.mpr he, singleton_subset_iff.mpr hue⟩))
    intro f hf
    obtain ⟨hfr, huf⟩ := mem_above.mp hf
    exact mem_singleton.mpr
      ((uniq f (mem_rim.mp hfr) (singleton_subset_iff.mp huf)).symm.trans (uniq e he hue))
  have hparity := Nat.even_iff.mp (even_rim_degree hT hthin u)
  rw [heq, card_singleton] at hparity
  contradiction

end Surface

namespace SphericalSurface

variable [DecidableEq V]

private def liftFamily (K : PreAbstractSimplicialComplex V) (v : V)
    (A : Finset (Finset V)) : Finset (Finset V) := by
  classical
  exact (cells K 3).filter fun t ↦ ∃ s ∈ A, t.erase v ⊆ s

private theorem mem_liftFamily :
    t ∈ liftFamily K v A ↔ t ∈ cells K 3 ∧ ∃ s ∈ A, t.erase v ⊆ s := by
  classical
  exact mem_filter

private theorem liftFamily_subset : liftFamily K v A ⊆ cells K 3 :=
  fun _ ht ↦ (mem_liftFamily.mp ht).1

private theorem subset_liftFamily (hA : A ⊆ cells (deletion K v) 3) :
    A ⊆ liftFamily K v A :=
  fun t ht ↦ mem_liftFamily.mpr ⟨cells_deletion_subset (hA ht), t, ht, erase_subset _ _⟩

private theorem full_of_liftFamily (hA : A ⊆ cells (deletion K v) 3)
    (heq : liftFamily K v A = cells K 3) : A = cells (deletion K v) 3 := by
  refine Subset.antisymm hA ?_
  intro t ht
  obtain ⟨ht', hvt⟩ := mem_cells_deletion.mp ht
  have hm : t ∈ liftFamily K v A := heq.symm ▸ ht'
  obtain ⟨_, s, hs, hts⟩ := mem_liftFamily.mp hm
  rw [erase_eq_of_notMem hvt] at hts
  rwa [eq_of_subset_of_card_le hts (by rw [(mem_cells.mp (hA hs)).2, (mem_cells.mp ht).2])]


private theorem transfer_across (hsat : Saturated A (cells (deletion K v) 3))
    (he : e.card = 2) (hve : v ∉ e) (ht : t ∈ liftFamily K v A) (het : e ⊆ t)
    {r : Finset V} (hr : r ∈ cells K 3) (her : e ⊆ r) : r ∈ liftFamily K v A := by
  obtain ⟨_, s, hs, hts⟩ := mem_liftFamily.mp ht
  have hes := Subset.trans (subset_erase.mpr ⟨het, hve⟩) hts
  refine mem_liftFamily.mpr ⟨hr, ?_⟩
  by_cases hvr : v ∈ r
  · exact ⟨s, hs, (opposite_eq (mem_cells.mp hr).2 he her hvr hve).symm ▸ hes⟩
  · exact ⟨r, hsat _ hs _ (mem_cells_deletion.mpr ⟨hr, hvr⟩) _ he hes her,
      erase_subset _ _⟩

omit [DecidableEq V] in
/-- The dual graph of the surviving triangles is connected. -/
theorem deletion_dualConnected (h : SphericalSurface K) (v : V) :
    DualConnected (cells (deletion K v) 3) := by
  classical
  intro A hA hne hsat
  apply full_of_liftFamily hA
  by_contra hproper
  have hsub : liftFamily K v A ⊆ cells K 3 := liftFamily_subset
  obtain ⟨f, hf, hc⟩ :=
    h.connected _ hsub (hne.mono (subset_liftFamily hA)) hproper
  obtain ⟨e, he, hve⟩ := exists_exposed_avoiding ((triangles K).mono hsub)
    (h.thin.mono hsub) ⟨f, (mem_cells.mp hf).2, hc⟩ v
  obtain ⟨t, ht, het⟩ := he.exists
  have heq : above (liftFamily K v A) e = above (cells K 3) e := by
    refine Subset.antisymm (above_mono hsub e) ?_
    intro r hr
    obtain ⟨hr', her⟩ := mem_above.mp hr
    exact mem_above.mpr ⟨transfer_across hsat he.1 hve ht het hr' her, her⟩
  have heK := face_of_subset (mem_cells.mp (hsub ht)).1 het
    (card_pos.mp (by rw [he.1]; decide))
  have h1 := he.2
  rw [heq, h.paired e (mem_cells.mpr ⟨heK, he.1⟩)] at h1
  contradiction

end SphericalSurface

end TopologyByExample.PL
