/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Traces
public import TopologyByExample.Theorems.OrdinalCopies.Guide
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# A small subspace carrying the chosen tests

Close under the choice of a distinguished point for every countable
trace, and under finite intersection witnesses for the given family.
The choice for a countable family of countable sets is an operation
of countable arity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

open Cardinal hiding univ

universe u v

variable {K : Type u} [TopologicalSpace K] {H : Set K}
variable {R : K → K → Prop}

/-- Every countable trace supported in `H` admits a distinguished
point of `H` itself. -/
def Within (H : Set K) (R : K → K → Prop) : Prop :=
  ∀ L, Family H L → ∃ a ∈ H, Selects R L a

private def rows (s : ℕ → K) := range fun n ↦ range fun m ↦ s (Nat.pair n m)

omit [TopologicalSpace K] in
private theorem code {L : Set (Set K)} (h : Family H L) :
    ∃ s : ℕ → K, (∀ n, s n ∈ H) ∧ rows s = L := by
  obtain ⟨t, ht⟩ := h.count.exists_eq_range h.nonempty
  have hl (i : ℕ) : t i ∈ L := ht ▸ mem_range_self i
  choose f hf using fun i ↦ (h.small _ (hl i)).1.exists_eq_range (h.small _ (hl i)).2
  refine ⟨fun n ↦ f (Nat.unpair n).1 (Nat.unpair n).2,
    fun n ↦ h.sub _ (hl _) ((hf _).symm ▸ mem_range_self _), ?_⟩
  simp only [rows, Nat.unpair_pair, ← hf, ← ht]

/-- Restrict to a small subspace without losing tests or finite
intersection witnesses. -/
theorem close_off (ht : Within H R)
    (V : K → Set K) (hw : ∀ t : Finset K, ∃ z ∈ H, ∀ y ∈ t, y ∈ H → z ∈ V y) :
    ∃ S ⊆ H, Small.{0} S ∧ Within S R ∧
      ∀ t : Finset K, (t : Set K) ⊆ S → ∃ z ∈ S, ∀ y ∈ t, z ∈ V y := by
  classical
  choose w hwm hwv using hw
  let a := w ∅
  have pick (s : ℕ → K) : ∃ b, Family H (rows s) → b ∈ H ∧ Selects R (rows s) b := by
    by_cases h : Family H (rows s)
    · obtain ⟨b, hb⟩ := ht _ h
      exact ⟨b, fun _ ↦ hb⟩
    exact ⟨a, fun h' ↦ (h h').elim⟩
  choose c hc using pick
  let F (s : ℕ → K) := insert (c s) (w '' {t : Finset K | ↑t ⊆ range s})
  have hF (s) : #(F s) ≤ 𝔠 := by
    refine (le_aleph0_iff_set_countable.mpr ?_).trans aleph0_le_continuum
    have h : {t : Finset K | ↑t ⊆ range s}.Countable := by
      refine ((countable_ofPred_finite_subset (countable_range s)).preimage
        (show Function.Injective ((↑) : Finset K → Set K) from Finset.coe_injective)).mono ?_
      exact fun t ht ↦ ⟨t.finite_toSet, ht⟩
    exact (h.image w).insert _
  obtain ⟨B, hab, hsize, hclosed⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0 F hF a
  refine ⟨B ∩ H, inter_subset_right, ?_, ?_, ?_⟩
  · have hle : #(B ∩ H : Set K) ≤ #(ULift.{u, 0} (ℕ → Bool)) := by
      rw [Cardinal.mk_uLift, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
      exact (mk_le_mk_of_subset inter_subset_left).trans (by
        simpa [← Cardinal.two_power_aleph0] using hsize)
    obtain ⟨f, hf⟩ := (Cardinal.le_def _ _).mp hle
    exact small_of_injective hf
  · intro L hL
    obtain ⟨s, hs, he⟩ := code hL
    have hh : Family H (rows s) := by
      rw [he]
      exact { hL with sub := fun A h ↦ (hL.sub A h).trans inter_subset_right }
    exact ⟨c s, ⟨hclosed s (fun i ↦ (hs i).1) (mem_insert _ _), (hc s hh).1⟩,
      he ▸ (hc s hh).2⟩
  · intro t ht
    obtain ⟨s, hs⟩ := (t.countable_toSet.insert a).exists_eq_range (insert_nonempty _ _)
    have hsB : range s ⊆ B := hs ▸ insert_subset hab (ht.trans inter_subset_left)
    refine ⟨w t, ⟨hclosed s (fun n ↦ hsB (mem_range_self n))
      (mem_insert_of_mem _ (mem_image_of_mem w ?_)), hwm t⟩, fun y hy ↦ hwv t y hy (ht hy).2⟩
    rw [← hs]
    exact subset_insert _ _

theorem Within.transfer {Y : Type v} [TopologicalSpace Y] (ht : Within H R)
    {e : Y → K} (he : IsEmbedding e) (hr : range e = H) :
    TraceTests (fun x y ↦ R (e x) (e y)) := by
  intro L h₁ h₂ h₃ h₄
  let M := (fun A ↦ e '' A) '' L
  have hf : Family H M := by
    refine ⟨h₁.image _, h₂.image _, ?_, ?_, ?_⟩
    · rintro _ ⟨A, ha, rfl⟩
      exact ⟨(h₃ _ ha).1.image _, (h₃ _ ha).2.image _⟩
    · rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
      obtain ⟨C, hc, hca, hcb⟩ := h₄ _ ha _ hb
      exact ⟨_, mem_image_of_mem _ hc, image_mono hca, image_mono hcb⟩
    · rintro _ ⟨A, _, rfl⟩
      exact (image_subset_range e _).trans hr.subset
  obtain ⟨a, ha, hm, U, hu, hsep⟩ := ht M hf
  obtain ⟨x, rfl⟩ := hr.symm.subset ha
  refine ⟨x, mem_iInter₂.mpr fun A hA ↦ ?_, fun i ↦ e ⁻¹' U i,
    fun i ↦ ⟨(hu i).1.preimage he.continuous, (hu i).2⟩, fun y hy hh ↦ hsep (e y) ?_ ?_⟩
  · rw [he.closure_eq_preimage_closure_image]
    exact mem_iInter₂.mp hm _ (mem_image_of_mem _ hA)
  · refine mem_iInter₂.mpr ?_
    rintro _ ⟨A, hA, rfl⟩
    exact mem_closure_image he.continuous.continuousAt (mem_iInter₂.mp hy A hA)
  · exact fun i ↦ he.continuous.closure_preimage_subset _ (hh i)

theorem countablyCompact_of_tests {Y : Type v} [TopologicalSpace Y]
    {R : Y → Y → Prop} (ht : TraceTests R) : CountablyCompactSpace Y := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun s _ ↦ ?_⟩
  let f (i : ℕ) := s '' Ici i
  have hn (i) : (f i).Countable ∧ (f i).Nonempty :=
    ⟨(to_countable (Ici i)).image s,
      (nonempty_Ici).image s⟩
  have hd : DirectedOn (· ⊇ ·) (range f) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨_, mem_range_self (max i j), image_mono (Ici_subset_Ici.mpr (le_max_left i j)),
      image_mono (Ici_subset_Ici.mpr (le_max_right i j))⟩
  obtain ⟨a, ha, _⟩ := ht _ (countable_range f) (range_nonempty f) (forall_mem_range.mpr hn) hd
  exact ⟨a, mem_univ _, mapClusterPt_atTop_iff_forall_mem_closure.mpr
    fun i ↦ mem_iInter₂.mp ha _ (mem_range_self i)⟩

end TopologyByExample.OrdinalCopies
