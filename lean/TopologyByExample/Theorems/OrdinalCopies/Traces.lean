/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Dimension

/-!
# Tests with their distinguished point in a prescribed preimage

A countable family of countable sets can be approximated simultaneously
with the small family of neighbourhood tests. A pseudointersection gives
a sequence whose cluster points have topologically indistinguishable
images. Sequential closedness puts the distinguished image back in the
prescribed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

open Cardinal hiding univ
open CardinalCharacteristics

universe u

variable {K X : Type u} [TopologicalSpace K] [TopologicalSpace X]

/-- A countable family as in the trace requirement, supported in `H`. -/
structure Family (H : Set K) (L : Set (Set K)) : Prop where
  count : L.Countable
  nonempty : L.Nonempty
  small : ∀ A ∈ L, A.Countable ∧ A.Nonempty
  directed : DirectedOn (· ⊇ ·) L
  sub : ∀ A ∈ L, A ⊆ H

/-- The trace in the ambient space. -/
def trace (L : Set (Set K)) := ⋂ A ∈ L, closure A

/-- Small tests on this trace with distinguished point `a`. -/
def Selects (R : K → K → Prop) (L : Set (Set K)) (a : K) : Prop :=
  a ∈ trace L ∧ ∃ U : OmegaOne → Set K, (∀ i, IsOpen (U i) ∧ a ∈ U i) ∧
    ∀ z ∈ trace L, (∀ i, z ∈ closure (U i)) → R a z

variable {L : Set (Set K)} {H : Set K}

theorem Family.trace_nonempty [CompactSpace K] (h : Family H L) : (trace L).Nonempty := by
  have := h.nonempty.to_subtype
  have hd : Directed (· ⊇ ·) (fun i : L ↦ closure i.val) := by
    intro i j
    obtain ⟨C, hc, hi, hj⟩ := h.directed _ i.property _ j.property
    exact ⟨⟨C, hc⟩, closure_mono hi, closure_mono hj⟩
  obtain ⟨a, ha⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ hd
    (fun i ↦ (h.small _ i.property).2.mono subset_closure)
    (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  exact ⟨a, mem_iInter₂.mpr fun A hA ↦ mem_iInter.mp ha ⟨A, hA⟩⟩

private theorem small_sequence [T1Space K] (hp : PFA) (h : Family H L)
    {a : K} (ha : a ∈ trace L) (haH : a ∉ H)
    {U : OmegaOne → Set K} (hu : ∀ i, IsOpen (U i) ∧ a ∈ U i) :
    ∃ f : ℕ → K, (∀ i, f i ∈ H) ∧ (∀ A ∈ L, ∀ᶠ n in atTop, f n ∈ A) ∧
      ∀ i, ∀ᶠ n in atTop, f n ∈ U i := by
  classical
  obtain ⟨B, hb⟩ := h.nonempty
  obtain ⟨s, hs⟩ := (h.count.sUnion fun A hA ↦ (h.small A hA).1).exists_eq_range
    ((h.small B hb).2.mono (subset_sUnion_of_mem hb))
  have hsH : range s ⊆ H := hs ▸ sUnion_subset h.sub
  let M := (fun A ↦ s ⁻¹' A) '' L ∪ range fun i ↦ s ⁻¹' U i
  have hbnd : #M ≤ ℵ₁ := by
    refine (mk_union_le _ _).trans (add_le_of_le aleph0_lt_aleph_one.le ?_ ?_)
    · exact (le_aleph0_iff_set_countable.mpr (h.count.image _)).trans aleph0_lt_aleph_one.le
    · exact mk_range_le.trans_eq OrdinalCardinalities.omegaOne
  have common (G : Finset (Set ℕ)) (hsG : (G : Set (Set ℕ)) ⊆ M) :
      ∃ A ∈ L, ∃ V, IsOpen V ∧ a ∈ V ∧ s ⁻¹' (A ∩ V) ⊆ ⋂ x ∈ G, x := by
    induction G using Finset.induction_on with
    | empty => exact ⟨B, hb, univ, isOpen_univ, mem_univ a, by simp⟩
    | @insert t G _ ih =>
      obtain ⟨A, hA, V, hv, hav, he⟩ := ih
        (fun x hx ↦ hsG (Finset.mem_insert_of_mem (show x ∈ G from hx)))
      rcases hsG (Finset.mem_insert_self t G) with ⟨D, hd, rfl⟩ | ⟨i, rfl⟩
      · obtain ⟨C, hc, hca, hcd⟩ := h.directed _ hA _ hd
        refine ⟨C, hc, V, hv, hav, fun n hn ↦ mem_iInter₂.mpr fun t ht ↦ ?_⟩
        rcases Finset.mem_insert.mp ht with rfl | ht
        · exact hcd hn.1
        · exact mem_iInter₂.mp (he ⟨hca hn.1, hn.2⟩) t ht
      · refine ⟨A, hA, V ∩ U i, hv.inter (hu i).1, ⟨hav, (hu i).2⟩,
          fun n hn ↦ mem_iInter₂.mpr fun t ht ↦ ?_⟩
        rcases Finset.mem_insert.mp ht with rfl | ht
        · exact hn.2.2
        · exact mem_iInter₂.mp (he ⟨hn.1, hn.2.1⟩) t ht
  have hfip : HasSFIP M := by
    intro G hg hfin
    obtain ⟨A, hA, V, hv, hav, he⟩ := common G hg
    apply haH
    refine hsH (image_subset_range s _ (closure_minimal (s := A ∩ V) ?_
      (hfin.image s).isClosed ?_))
    · intro x hx
      obtain ⟨n, rfl⟩ := show x ∈ range s from hs ▸ mem_sUnion.mpr ⟨A, hA, hx.1⟩
      exact mem_image_of_mem _ (he hx)
    · refine mem_closure_iff.mpr fun W hw haw ↦ ?_
      obtain ⟨x, ⟨hxw, hxv⟩, hxa⟩ := mem_closure_iff.mp
        (mem_iInter₂.mp ha A hA) _ (hw.inter hv) ⟨haw, hav⟩
      exact ⟨x, hxw, hxa, hxv⟩
  obtain ⟨D, hd, hdf⟩ := hasPseudoIntersection_of_maAlephOne
    (martinsAxiomKappa_alephOne_of_pfa hp) hfip hbnd
  have ev (m : Set ℕ) (hm : m ∈ M) : ∀ᶠ n in atTop, Nat.nth (· ∈ D) n ∈ m := by
    obtain ⟨N, hn⟩ := (hdf m hm).bddAbove
    filter_upwards [(Nat.nth_strictMono hd).tendsto_atTop.eventually (eventually_gt_atTop N)]
      with n hgt
    exact not_not.mp fun hh ↦ (hn ⟨Nat.nth_mem_of_infinite hd n, hh⟩).not_gt hgt
  exact ⟨s ∘ Nat.nth (· ∈ D), fun _ ↦ hsH (mem_range_self _),
    fun A hA ↦ ev _ (Or.inl (mem_image_of_mem _ hA)), fun i ↦ ev _ (Or.inr (mem_range_self i))⟩

/-- A trace selector can be taken in the preimage of any sequentially
closed set containing the images of the given samples. -/
theorem selector [CompactSpace K] [T2Space K] [CountablyTightSpace X] [R0Space X]
    (hd : DimensionBound X) (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    {g : K → X} (hg : Continuous g) {A : Set X} (ha : IsSeqClosed A)
    (h : Family (g ⁻¹' A) L) :
    ∃ y ∈ g ⁻¹' A, Selects (fun y z ↦ Inseparable (g y) (g z)) L y := by
  obtain ⟨y, hy, U, hu, he⟩ := tests hd hp hc hg
    (show IsClosed (trace L) from isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure)
    h.trace_nonempty
  refine ⟨y, ?_, hy, U, hu, he⟩
  by_contra hn
  obtain ⟨f, hf, hL, hU⟩ := small_sequence hp h hy hn hu
  apply hn
  refine ha (x := g ∘ f) hf (tendsto_nhds.mpr fun V hv hyV ↦ ?_)
  by_contra hnot
  obtain ⟨z, hz, hcl⟩ := (hv.isClosed_compl.preimage hg).isCompact.exists_mapClusterPt_of_frequently
    (l := atTop) (f := f) (by
      change ∃ᶠ n in atTop, (g ∘ f) n ∉ V
      exact not_eventually.mp hnot)
  have hm : z ∈ trace L := mem_iInter₂.mpr fun B hb ↦
    isClosed_closure.mem_of_mapClusterPt hcl ((hL B hb).mono fun _ h ↦ subset_closure h)
  have hi := he z hm fun i ↦
    isClosed_closure.mem_of_mapClusterPt hcl ((hU i).mono fun _ h ↦ subset_closure h)
  exact hz ((hi.mem_open_iff hv).mp hyV)

end TopologyByExample.OrdinalCopies
