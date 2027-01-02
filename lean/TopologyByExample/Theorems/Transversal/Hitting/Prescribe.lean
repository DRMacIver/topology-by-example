/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Extension
import TopologyByExample.Theorems.UniverseProperties.AlphaHittingFamilies
import TopologyByExample.Theorems.TinyBundle047

/-!
# Prescribing simultaneous successes and failures of cofinite capture

The question about all possible cofinite ideals has set-theoretic content.
For a list of at most 𝔟 requirements there is an exact answer in ZFC.
At a negative request we transfer a member of an unbounded family to
a support almost disjoint from every earlier positive request.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Filter

namespace TopologyByExample.Alpha.RowGraphs

open CardinalCharacteristics Triple

variable {I N : Set (Set ℕ)}

/-- Move the value of a monotone function to the preceding point of an infinite set.
An eventual bound on the new support yields a bound on the whole domain. -/
private theorem shift {Z : Set ℕ} (hz : Z.Infinite) (f : ℕ → ℕ) (hf : Monotone f) :
    ∃ u : ℕ → ℕ, (∀ n ∉ Z, u n = 0) ∧
      ∀ g : ℕ → ℕ, {n ∈ Z | g n < u n}.Finite →
        f ≤ᶠ[atTop] fun n ↦ (Finset.range (n + 1)).sup g := by
  classical
  choose t ht hlt using fun n ↦ hz.exists_gt n
  refine ⟨Z.indicator (fun n ↦ f (t n)), fun n hn ↦ indicator_of_notMem hn _, ?_⟩
  intro g hg
  obtain ⟨M, hM⟩ := hg.bddAbove
  obtain ⟨k, hk, hmk⟩ := hz.exists_gt M
  refine eventually_atTop.mpr ⟨k, fun n hn ↦ ?_⟩
  let j := Nat.findGreatest (· ∈ Z) n
  have hj : j ∈ Z := Nat.findGreatest_spec hn hk
  have hkj : k ≤ j := Nat.le_findGreatest hn hk
  have hnj : n ≤ t j := le_of_not_gt fun h ↦
    (hlt j).not_ge (show t j ≤ j from Nat.le_findGreatest h.le (ht j))
  have hfg : f (t j) ≤ g j := by
    by_contra! h
    exact (hmk.trans_le hkj).not_ge (hM
      ⟨hj, h.trans_eq (indicator_of_mem hj (fun n ↦ f (t n))).symm⟩)
  exact ((hf hnj).trans hfg).trans
    (Finset.le_sup (f := g) (Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.findGreatest_le n))))

/-- Fewer than 𝔟 early exceptions can be bounded simultaneously.
The later functions have support almost disjoint from the positive request. -/
private theorem accepts {L : Type} (e : L ↪ BoundingIndex) (u : L → ℕ → ℕ)
    (a : BoundingIndex) (E : Set ℕ)
    (hl : ∀ i, a < e i → {n ∈ E | u i n ≠ 0}.Finite) : E ∈ bounded (range u) := by
  have hc : #(e ⁻¹' Iic a) < boundingNumber := by
    rw [← mk_image_eq (s := e ⁻¹' Iic a) e.injective]
    exact (mk_le_mk_of_subset (image_preimage_subset e _)).trans_lt (mk_Iic_boundingIndex_lt a)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := u '' (e ⁻¹' Iic a))
    (mk_image_le.trans_lt hc)
  refine ⟨g, ?_⟩
  rintro _ ⟨i, rfl⟩
  rcases le_or_gt (e i) a with hi | hi
  · obtain ⟨m, hm⟩ := eventually_atTop.mp (hg (u i) (mem_image_of_mem u hi))
    exact (finite_Iio m).subset fun n hn ↦ lt_of_not_ge fun h ↦ hn.2.not_ge (hm n h)
  exact (hl i hi).subset fun n hn ↦ ⟨hn.1, (Nat.zero_le _ |>.trans_lt hn.2).ne'⟩

/-- Simultaneously impose up to 𝔟 positive and 𝔟 negative requirements on bounded
restrictions, assuming each negative requirement passes the small closure test. -/
theorem prescribe_bounds (hi : #I ≤ boundingNumber) (hn : #N ≤ boundingNumber)
    (h : Disjoint N (rowHull I)) :
    ∃ F, I ⊆ bounded F ∧ Disjoint N (bounded F) := by
  obtain ⟨a⟩ : Nonempty (I ↪ BoundingIndex) := hi.trans_eq cardinal_boundingIndex.symm
  have hc : #(N × BoundingIndex) ≤ #BoundingIndex := by
    simp only [mk_prod, lift_id, cardinal_boundingIndex]
    exact (mul_le_mul' hn le_rfl).trans_eq (mul_eq_self aleph0_lt_boundingNumber.le)
  obtain ⟨e⟩ : Nonempty ((N × BoundingIndex) ↪ BoundingIndex) := hc
  let G (p : N × BoundingIndex) := Subtype.val '' (a ⁻¹' Iio (e p))
  have early (p : N × BoundingIndex) : #(G p) < boundingNumber := by
    refine mk_image_le.trans_lt ?_
    rw [← mk_image_eq (s := a ⁻¹' Iio (e p)) a.injective]
    exact (mk_le_mk_of_subset (image_preimage_subset a _)).trans_lt
      (cardinal_initial_boundingIndex _)
  have sub (p) : G p ⊆ rowHull I :=
    image_subset_iff.mpr fun i _ ↦ subset_rowHull I i.property
  choose Z hZ hiZ ho using fun p : N × BoundingIndex ↦
    (rowHull.closed I).escape (Set.disjoint_left.mp h p.1.property) (sub p) (early p)
  obtain ⟨f, hm, -, hu⟩ := exists_bounding_scale
  choose u hs hb using fun p : N × BoundingIndex ↦
    shift (hiZ p) (f p.2) (hm _).monotone
  refine ⟨range u, ?_, Set.disjoint_left.mpr ?_⟩
  · intro E hE
    refine accepts e u (a ⟨E, hE⟩) E fun p hp ↦ ?_
    refine (ho p E ⟨⟨E, hE⟩, hp, rfl⟩).subset ?_
    exact fun n hn ↦ ⟨by_contra fun hz ↦ hn.2 (hs p n hz), hn.1⟩
  rintro D hD ⟨g, hg⟩
  refine hu ⟨fun n ↦ (Finset.range (n + 1)).sup g, ?_⟩
  rintro _ ⟨ξ, rfl⟩
  let p : N × BoundingIndex := (⟨D, hD⟩, ξ)
  exact hb p g ((hg (u p) (mem_range_self p)).subset fun n hn ↦ ⟨hZ p hn.1, hn.2⟩)

/-- Exactly which simultaneous specifications of size at most 𝔟 can hold on a single
array? Negative requests must avoid the hull of the positive ones. The other two
ideals can both be full in a countable Hausdorff Fréchet–Urysohn realisation. -/
theorem prescribe_iff (hi : #I ≤ boundingNumber) (hn : #N ≤ boundingNumber) :
    (∃ B, I ⊆ B ∧ Disjoint N B ∧ ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Ground x ∧ Displays x B univ univ) ↔ Disjoint N (rowHull I) := by
  constructor
  · rintro ⟨B, hI, hd, _, _, _, -, hx⟩
    exact hd.mono_right (hx.closed.least hI)
  intro h
  obtain ⟨F, hF, he⟩ := prescribe_bounds hi hn h
  have hu : ∃ G, (univ : Set (Set ℕ)) = bounded G :=
    ⟨∅, Subset.antisymm (fun _ _ ↦ ⟨fun _ ↦ 0, fun _ hf ↦ hf.elim⟩) (subset_univ _)⟩
  obtain ⟨_, _, _, -, hx⟩ := restriction_iff.mp hu
  exact ⟨_, hF, he, adjust hx (subset_univ _) ⟨F, rfl⟩ full Subset.rfl⟩

/-- For up to 𝔟 positive requests the whole array follows exactly when they include
a hitting family of size strictly below 𝔟. The weaker two demands may already be met. -/
theorem forces_all (hi : #I ≤ boundingNumber) :
    (∀ B, I ⊆ B → ∀ (X : Type) [TopologicalSpace X] (x : X),
      Ground x → Displays x B univ univ → B = Set.univ) ↔
        ∃ G ⊆ I, #G < boundingNumber ∧ Hitting G := by
  rw [← rowHull.full_iff]
  constructor
  · intro h
    by_contra he
    have hd : Disjoint {(Set.univ : Set ℕ)} (rowHull I) := by
      rw [disjoint_singleton_left]
      exact fun hu ↦ he (eq_univ_of_forall fun _ ↦ (rowHull.closed I).weakLaw.lower
        (subset_univ _) hu)
    obtain ⟨B, hB, hn, X, _, x, hx, hy⟩ := (prescribe_iff hi
      ((finite_singleton _).lt_aleph0.trans aleph0_lt_boundingNumber).le).mpr hd
    exact disjoint_singleton_left.mp hn ((h B hB X x hx hy).symm ▸ mem_univ _)
  intro he B hB X _ x _ hy
  exact eq_univ_of_univ_subset (he ▸ hy.closed.least hB)

end TopologyByExample.Alpha.RowGraphs
