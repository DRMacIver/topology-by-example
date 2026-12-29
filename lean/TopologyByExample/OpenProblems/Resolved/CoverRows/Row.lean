/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Baire
public import TopologyByExample.OpenProblems.Resolved.CoverRows.Cuts
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Adding a row over a fixed prefix

Starting at a cut d of an old row, require that the new row hit each promise and
that every promise still be dense over its later prefixes. The requirements also
make every column of the new row nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A row meeting the promises, suitable for use at a new point. -/
def Fresh (M : Set ZFSet.{u}) [TransitiveModel M] (K A D r : ZFSet.{u}) : Prop :=
  (∀ j ∈ A, ∃ n ∈ omega, pair j n ∈ r) ∧ ∀ C ∈ D, Sound M A K r C

variable {K A C D r d b e v s y : ZFSet.{u}}

/-- A finite step gives a witness to density for C at b, or sets a bit in column b
when C is empty. -/
def Step (A d r b C e q : ZFSet.{u}) : Prop :=
  (C = ∅ → b ∈ A → ∃ n ∈ omega, pair b n ∈ left q ∧ pair b n ∈ right q) ∧
  (C ≠ ∅ → d ⊆ b → ∃ u ∈ C, ∀ t ∈ left u,
    (t ∈ bits d → (t ∈ r ↔ t ∈ right u)) ∧
    (t ∉ bits d → t ∈ bits b → t ∈ left q ∧ (t ∈ right q ↔ t ∈ right u)) ∧
    (t ∉ bits b → t ∈ left e → (t ∈ right e ↔ t ∈ right u)))

theorem step_empty (ha : A ∈ M) (hs : s ∈ tests M A) :
    ∃ q ∈ tests M A, Refines q s ∧ Step A d r b ∅ e q := by
  by_cases hb : b ∈ A
  case neg => exact ⟨_, hs, .refl _, fun _ h ↦ (hb h).elim, fun h ↦ (h rfl).elim⟩
  have hf := ((mem_finSubsetsIn (bits_mem ha)).mp (test_parts hs).1).2.2
  obtain ⟨n, hn, _⟩ := exists_nat_notMem_pair_dom hf b b
  let i := pair b (zfNat n)
  have hi : i ∈ bits A := pair_mem_bits.mpr ⟨hb, zfNat_mem_omega n⟩
  refine ⟨pair (insert i (left s)) (insert i (right s)), pair_mem_prod.mpr
    ⟨insert_mem_finSubsetsIn (bits_mem ha) hi (test_parts hs).1,
      insert_mem_finSubsetsIn (bits_mem ha) hi (test_parts hs).2⟩, ?_, ?_⟩
  · unfold Refines Hits EqOn
    rw [left_pair, right_pair]
    refine ⟨fun _ h ↦ mem_insert_iff.mpr (.inr h), fun j hj ↦ ?_⟩
    rw [mem_insert_iff]
    exact ⟨fun h ↦ h.elim (fun he ↦ (hn (show i ∈ left s from he ▸ hj)).elim) id, Or.inr⟩
  refine ⟨fun _ _ ↦ ⟨_, zfNat_mem_omega n, ?_⟩, fun h ↦ (h rfl).elim⟩
  rw [left_pair, right_pair]
  exact ⟨mem_insert _ _, mem_insert _ _⟩

theorem step_cover (ha : A ∈ M) (hs : s ∈ tests M A) (he : e ∈ tests M A)
    (hc : C ⊆ tests M A) (hne : C ≠ ∅)
    (h : ∀ p ∈ tests M A, ∃ u ∈ C, Fits d r p u) :
    ∃ q ∈ tests M A, Refines q s ∧ Step A d r b C e q := by
  by_cases hb : d ⊆ b
  case neg => exact ⟨_, hs, .refl _, fun h ↦ (hne h).elim, fun _ h ↦ (hb h).elim⟩
  obtain ⟨u, hu, hfit⟩ := h _ (patch_test (t := bits b) ha hs he)
  refine ⟨_, patch_test (t := left s) ha hs (hc hu), ?_, fun h ↦ (hne h).elim,
    fun _ _ ↦ ⟨u, hu, fun t ht ↦ ?_⟩⟩
  · unfold Refines Hits EqOn
    rw [left_pair, right_pair]
    exact ⟨fun _ hi ↦ mem_union.mpr (.inl hi), fun _ hi ↦ patch_in hi⟩
  have hv := hfit t ht
  rw [left_pair, right_pair] at hv
  rw [left_pair, right_pair]
  refine ⟨hv.1, fun hd hb' ↦ ⟨mem_union.mpr (.inr ht), ?_⟩, fun ht' hte ↦ ?_⟩
  · by_cases hi : t ∈ left s
    · exact (patch_in hi).trans ((patch_in hb').symm.trans
        (hv.2 hd (mem_union.mpr (.inl hi))))
    exact patch_out hi
  exact (patch_out ht').symm.trans
    (hv.2 (fun h ↦ ht' (bits_mono hb h)) (mem_union.mpr (.inr hte)))

theorem Step.fits {q} (h : Step A d r b C e q) (hne : C ≠ ∅) (hdb : d ⊆ b)
    (hv : Hits v q) : ∃ u ∈ C, Fits b (patch (bits d) r v) e u := by
  obtain ⟨u, hu, h⟩ := h.2 hne hdb
  refine ⟨u, hu, fun t ht ↦ ⟨fun hb ↦ ?_, (h _ ht).2.2⟩⟩
  by_cases hd : t ∈ bits d
  · exact (patch_in hd).trans ((h _ ht).1 hd)
  obtain ⟨hq, he⟩ := (h _ ht).2.1 hd hb
  exact (patch_out hd).trans ((hv _ hq).trans he)

theorem fresh (hk : K ∈ M) (ho : K.IsOrdinal) (ha : A ∈ M) (hA : IsCountableIn M A)
    (hs : A ⊆ K) (hD : D ∈ M) (hc : IsCountableIn M D)
    (ht : ∀ C ∈ D, C ⊆ tests M A) (hr : r ∈ M) (hy : y ∈ A)
    (h : ∀ C ∈ D, Sound M A y r C) (hd : d ∈ M) (hdo : d.IsOrdinal) (hdy : d ⊆ y)
    (hp : ∀ j ∈ A, j ∈ d → ∃ n ∈ omega, pair j n ∈ r) (he : e ∈ tests M A) :
    ∃ w ∈ M, Fresh M K A D w ∧ EqOn (bits d) w r ∧
      ∀ i ∈ left e, i ∉ bits d → (i ∈ w ↔ i ∈ right e) := by
  have hb := insert_mem hk ha
  have hz := insert_mem (empty_mem M) hD
  have hw := prod_mem hb (prod_mem hz (tests_mem ha))
  have hsmall := isCountableIn_prod hb (prod_mem hz (tests_mem ha))
    (isCountableIn_insert hk ha hA)
    (isCountableIn_prod hz (tests_mem ha) (isCountableIn_insert (empty_mem M) hD hc)
      (tests_count ha hA))
  have hne (C) (hh : C ∈ D) : C ≠ ∅ := by
    obtain ⟨u, hu, _⟩ := (h _ hh).1
    exact fun he ↦ notMem_empty u (he ▸ hu)
  obtain ⟨v, hv, hve, hstep⟩ := baire ha hw hsmall
    (P := fun z q ↦ Step A d r (left z) (left (right z)) (right (right z)) q)
    (by unfold Step bits left right; zfdef) (by
      intro z hz s hs'
      obtain ⟨b, _, w, hw, rfl⟩ := mem_prod.mp hz
      obtain ⟨C, hh, t, ht', rfl⟩ := mem_prod.mp hw
      simp only [left_pair, right_pair]
      rcases mem_insert_iff.mp hh with rfl | hh
      · exact step_empty ha hs'
      exact step_cover ha hs' ht' (ht _ hh) (hne _ hh) fun _ he ↦
        (h _ hh).at_cut ho ha hs (ht _ hh) hdo (ho.mem (hs hy)) (.inl hy) hdy he) he
  let w := patch (bits d) r v
  have eq : EqOn (bits d) w r := fun _ hi ↦ patch_in hi
  refine ⟨w, patch_mem (bits_mem hd) hr hv, ⟨?_, ?_⟩, eq, fun i hi ht ↦
    (patch_out ht).trans (hve _ hi)⟩
  · intro j hj
    by_cases hjd : j ∈ d
    · obtain ⟨n, hn, h⟩ := hp j hj hjd
      exact ⟨n, hn, (eq _ (pair_mem_bits.mpr ⟨hjd, hn⟩)).mpr h⟩
    obtain ⟨q, _, hq, ht⟩ := hstep _ (pair_mem_prod.mpr
      ⟨mem_insert_iff.mpr (.inr hj), pair_mem_prod.mpr ⟨mem_insert _ _, he⟩⟩)
    simp only [left_pair, right_pair] at ht
    obtain ⟨n, hn, hi, hr⟩ := ht.1 rfl hj
    exact ⟨n, hn, (patch_out (fun h ↦ hjd (pair_mem_bits.mp h).1)).mpr ((hq _ hi).mpr hr)⟩
  intro C hC
  have aux (b) (hb : b ∈ insert K A) (hdb : d ⊆ b) (t) (ht : t ∈ tests M A) :
      ∃ u ∈ C, Fits b w t u := by
    obtain ⟨q, _, hq, hx⟩ := hstep _ (pair_mem_prod.mpr
      ⟨hb, pair_mem_prod.mpr ⟨mem_insert_iff.mpr (.inr hC), ht⟩⟩)
    simp only [left_pair, right_pair] at hx
    exact hx.fits (hne _ hC) hdb hq
  constructor
  · obtain ⟨u, hu, h⟩ := aux K (mem_insert _ _) (hdy.trans (ho.subset_of_mem (hs hy))) e he
    exact ⟨u, hu, h.hits ((test_sub ha (ht _ hC hu)).trans (bits_mono hs))⟩
  intro b hb _ t htest
  rcases hdo.subset_total (ho.mem (hs hb)) with hdb | hbd
  · exact aux _ (mem_insert_iff.mpr (.inr hb)) hdb _ htest
  obtain ⟨u, hu, h⟩ := (h _ hC).2 _ hb (hbd.trans hdy) _ htest
  exact ⟨u, hu, h.prefix (eq.mono (bits_mono hbd))⟩

end TopologyByExample.Forcing.CoverRows
