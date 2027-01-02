/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Plans
import all TopologyByExample.Theorems.AlphaProperties

/-!
# One ultrafilter for all divergent row bounds

Mark infinitely many cells in every standard row by each finite set
of labels. With bound g, the nth new row sees the cells in standard
rows 0 through n whose label contains n and has at most g(n) elements.

To meet m demands for cofinite capture on infinitely many new rows,
choose one index per demand with its bound at least m. The finite
set of these indices labels infinitely many cells in their common
intersection. The indices can be taken as large as desired.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix

private def code := (Countable.exists_injective_nat (Finset ℕ × ℕ)).choose

private theorem injective_code : Injective code :=
  (Countable.exists_injective_nat (Finset ℕ × ℕ)).choose_spec

private def marked (i : ℕ) (F : Finset ℕ) : Set D := range fun k ↦ (i, code (F, k))

private theorem marked_infinite (i F) : (marked i F).Infinite :=
  infinite_range_of_injective fun _ _ he ↦
    (Prod.mk.inj (injective_code (Prod.mk.inj he).2)).2

private theorem marked_subset (i F) : marked i F ⊆ row i := by
  rintro _ ⟨k, rfl⟩
  exact rfl

private def array (g : ℕ → ℕ) (n : ℕ) : Set D :=
  {z | ∃ F : Finset ℕ, n ∈ F ∧ F.card ≤ g n ∧ ∃ i ≤ n, z ∈ marked i F}

private theorem bounded (g) : RowBound g (array g) := by
  rintro n _ ⟨F, -, hf, i, -, k, rfl⟩ I hi
  refine (Finset.card_le_card (show I ⊆ F from ?_)).trans hf
  intro j hj
  obtain ⟨G, hg, -, l, -, m, he⟩ := hi j hj
  exact (Prod.mk.inj (injective_code (Prod.mk.inj he).2)).1 ▸ hg

private def large (A : Set D) : Prop :=
  ∀ m : ℕ, ∀ᶠ i in atTop, ∃ n, ∀ F : Finset ℕ, n ∈ F → F.card ≤ m → (marked i F \ A).Finite

private theorem large_capture {g : ℕ → ℕ} (hg : Tendsto g atTop atTop)
    {A : Set D} (ha : Captures (array g) A .half) : large A := by
  intro m
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg.eventually (eventually_ge_atTop m))
  refine Eventually.of_forall fun i ↦ ?_
  obtain ⟨n, hn, ht⟩ := ha.exists_gt (max i N)
  refine ⟨n, fun F hf he ↦ hn.subset (sdiff_subset_sdiff ?_ Subset.rfl)⟩
  exact fun z hz ↦ ⟨F, hf, he.trans (hN n ((le_max_right _ _).trans ht.le)),
    i, (le_max_left _ _).trans ht.le, hz⟩

private theorem extend : ∃ u : Ultrafilter D, ∀ A, large A → A ∈ u := by
  classical
  refine Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty {A | large A} ?_
  intro T ht
  obtain ⟨i, hi⟩ := ((Finset.eventually_all T).mpr (fun A ha ↦
    (show large A from ht ha) T.card)).exists
  choose n hn using hi
  let F := T.attach.image (fun A ↦ n A.val A.property)
  have hc : F.card ≤ T.card := Finset.card_image_le.trans_eq Finset.card_attach
  have hm : (⋃ A ∈ (T : Set (Set D)), marked i F \ A).Finite := by
    apply T.finite_toSet.biUnion
    intro A ha
    exact hn A ha F (Finset.mem_image.mpr ⟨⟨A, ha⟩, Finset.mem_attach _ _, rfl⟩) hc
  obtain ⟨z, hz, hw⟩ := ((marked_infinite i F).sdiff hm).nonempty
  exact ⟨z, mem_sInter.mpr fun A ha ↦ by_contra fun h ↦ hw (mem_iUnion₂.mpr ⟨A, ha, hz, h⟩)⟩

/-- A single ultrafilter forces failure of the cofinite selection
for every positive row bound tending to infinity. Each array used
against the ultrafilter only joins subsets of finitely many standard
rows at a time. -/
theorem exists_blocking :
    ∃ u : Ultrafilter D, Bound u ∧ ∀ g : ℕ → ℕ, (∀ n, 0 < g n) → Tendsto g atTop atTop →
      ∃ s : ℕ → Set D, RowBound g s ∧ (∀ n, (s n).Infinite) ∧
        (∀ n, s n ⊆ ⋃ i ∈ Iic n, row i) ∧ ∀ A, Captures s A .half → A ∈ u := by
  obtain ⟨u, hu⟩ := extend
  refine ⟨u, ⟨fun n ↦ Ultrafilter.compl_mem_iff_notMem.mp (hu _ ?_), fun A ha ↦ hu _ ?_⟩,
    fun g hp hg ↦ ⟨array g, bounded g, ?_, ?_, fun _ ha ↦ hu _ (large_capture hg ha)⟩⟩
  · intro m
    filter_upwards [eventually_gt_atTop n] with i hi
    refine ⟨0, fun F _ _ ↦ finite_empty.subset fun z hz ↦ ?_⟩
    have he : z.1 = i := marked_subset i F hz.1
    exact (hz.2 fun h ↦ hi.ne' (he.symm.trans h)).elim
  · exact fun _ ↦ Eventually.of_forall fun i ↦ ⟨0, fun F _ _ ↦
      (ha i).subset (sdiff_subset_sdiff (marked_subset i F) Subset.rfl)⟩
  · intro n
    exact (marked_infinite n {n}).mono fun _ hz ↦
      ⟨{n}, Finset.mem_singleton_self _, by simpa using Nat.succ_le_of_lt (hp n), n, le_rfl, hz⟩
  · rintro n z ⟨F, -, -, i, hi, hz⟩
    exact mem_iUnion₂.mpr ⟨i, hi, marked_subset i F hz⟩

end TopologyByExample.Alpha.Overlap
