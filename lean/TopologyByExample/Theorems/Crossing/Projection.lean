/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Crossing.Coordinates
public import TopologyByExample.Theorems.Separation
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Countable monotone projections

Close a countable list of open sets under connected refinements, real coordinates and
a prescribed family of additional tests on triples. The last operation allows the
quotient to retain the witnesses to second-countable crossings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Crossing

variable {X : Type} [TopologicalSpace X]

private theorem close_triples (A : Set (Set X)) (hc : A.Countable)
    (ho : ∀ U ∈ A, IsOpen U) (G : Set X → Set X → Set X → Set (Set X))
    (cg : ∀ U V W, (G U V W).Countable)
    (og : ∀ U V W, ∀ Z ∈ G U V W, IsOpen Z) :
    ∃ B : Set (Set X), B.Countable ∧ A ⊆ B ∧ (∀ U ∈ B, IsOpen U) ∧
      ∀ U ∈ B, ∀ V ∈ B, ∀ W ∈ B, G U V W ⊆ B := by
  let b : ℕ → Set (Set X) := Nat.rec A (fun _ B ↦
    B ∪ ⋃ U ∈ B, ⋃ V ∈ B, ⋃ W ∈ B, G U V W)
  have mono : Monotone b := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hb (n : ℕ) : (b n).Countable ∧ ∀ U ∈ b n, IsOpen U := by
    induction n with
    | zero => exact ⟨hc, ho⟩
    | succ n ih =>
      refine ⟨ih.1.union (ih.1.biUnion fun U _ ↦ ih.1.biUnion fun V _ ↦
        ih.1.biUnion fun W _ ↦ cg U V W), ?_⟩
      rintro Z (h | h)
      · exact ih.2 _ h
      obtain ⟨U, -, h⟩ := mem_iUnion₂.mp h
      obtain ⟨V, -, h⟩ := mem_iUnion₂.mp h
      obtain ⟨W, -, h⟩ := mem_iUnion₂.mp h
      exact og U V W Z h
  refine ⟨⋃ n, b n, countable_iUnion fun n ↦ (hb n).1, subset_iUnion b 0, ?_, ?_⟩
  · intro U hU
    obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    exact (hb n).2 _ hn
  intro U hu V hv W hw Z hz
  obtain ⟨i, hi⟩ := mem_iUnion.mp hu
  obtain ⟨j, hj⟩ := mem_iUnion.mp hv
  obtain ⟨k, hk⟩ := mem_iUnion.mp hw
  refine mem_iUnion.mpr ⟨i + j + k + 1, Or.inr ?_⟩
  exact mem_iUnion₂.mpr ⟨U, mono (by omega : i ≤ i + j + k) hi, mem_iUnion₂.mpr
    ⟨V, mono (by omega : j ≤ i + j + k) hj, mem_iUnion₂.mpr
      ⟨W, mono (by omega : k ≤ i + j + k) hk, hz⟩⟩⟩

variable [CompactSpace X] [PerfectlyNormalSpace X] [LocallyConnectedSpace X]

private theorem small_cover (U : Set X) :
    ∃ B : Set (Set X), B.Countable ∧ (∀ V ∈ B, IsOpen V ∧ IsConnected V ∧ V ⊆ U) ∧
      ∀ x ∈ interior U, ∃ V ∈ B, x ∈ V := by
  let : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  let I := {V : Set X // IsOpen V ∧ IsConnected V ∧ V ⊆ U}
  have hcov : interior U ⊆ ⋃ i : I, i.val := by
    intro x hx
    obtain ⟨V, hs, ho, hv, hc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (inferInstance : LocallyConnectedSpace X) x U (mem_interior_iff_mem_nhds.mp hx)
    exact mem_iUnion.mpr ⟨⟨V, ho, hc, hs⟩, hv⟩
  obtain ⟨s, hs, h⟩ := (HereditarilyLindelofSpace.isLindelof _).elim_countable_subcover
    (fun i : I ↦ i.val) (fun i ↦ i.property.1) hcov
  refine ⟨Subtype.val '' s, hs.image _, ?_, ?_⟩
  · rintro _ ⟨i, -, rfl⟩
    exact i.property
  intro x hx
  obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp (h hx)
  exact ⟨_, mem_image_of_mem _ hi, hx'⟩

/-- Every fibre has arbitrarily small connected saturated neighbourhoods from a
countable family of open sets, closed under prescribed countable tests on triples. -/
theorem projection_basis (A : Set (Set X)) (hc : A.Countable) (ho : ∀ U ∈ A, IsOpen U)
    (G : Set X → Set X → Set X → Set (Set X)) (cg : ∀ U V W, (G U V W).Countable)
    (og : ∀ U V W, ∀ Z ∈ G U V W, IsOpen Z) :
    ∃ (f : X → ℕ → ℝ) (B : Set (Set X)), Continuous f ∧ A ⊆ B ∧
      (∀ U ∈ B, IsOpen U) ∧ (∀ U ∈ B, ∀ x z, f x = f z → x ∈ U → z ∈ U) ∧
      (∀ U ∈ B, ∀ V ∈ B, ∀ W ∈ B, G U V W ⊆ B) ∧
      ∀ x : X, ∀ O : Set X, IsOpen O → f ⁻¹' {f x} ⊆ O →
        ∃ U ∈ B, x ∈ U ∧ U ⊆ O ∧ IsConnected U := by
  choose C cc oc cv using small_cover (X := X)
  choose g hg _ using fun U : Set X ↦ perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    (inferInstance : PerfectlyNormalSpace X) _ (isOpen_interior (s := U)).isClosed_compl
  obtain ⟨R, cr, -, br⟩ := exists_countable_basis ℝ
  let H (U V W : Set X) := G U V W ∪ C (U ∩ V) ∪ (fun J ↦ g U ⁻¹' J) '' R
  obtain ⟨B, cb, ab, ob, hb⟩ := close_triples (insert univ A) (hc.insert _)
    (by rintro U (rfl | h) <;> [exact isOpen_univ; exact ho _ h])
    H (fun U V W ↦ ((cg U V W).union (cc _)).union (cr.image _)) (by
      rintro U V W Z ((h | h) | ⟨J, hJ, rfl⟩)
      · exact og U V W Z h
      · exact (oc _ Z h).1
      · exact (br.isOpen hJ).preimage (g U).continuous)
  have hu : univ ∈ B := ab (mem_insert _ _)
  obtain ⟨s, hs⟩ := cb.exists_eq_range ⟨_, hu⟩
  let f (x : X) (n : ℕ) := g (s n) x
  have sat : ∀ U ∈ B, ∀ x z, f x = f z → x ∈ U → z ∈ U := by
    intro U hU x z he hx
    have hzero : Uᶜ = g U ⁻¹' {0} := by simpa only [(ob _ hU).interior_eq] using hg U
    obtain ⟨n, rfl⟩ := show U ∈ range s by rw [← hs]; exact hU
    by_contra hz
    have hx' : x ∈ (s n)ᶜ := by
      have hz' : z ∈ (s n)ᶜ := hz
      rw [hzero] at hz' ⊢
      exact (congrFun he n).trans hz'
    exact hx' hx
  refine ⟨f, B, continuous_pi fun n ↦ (g (s n)).continuous,
    (subset_insert _ _).trans ab, ob, sat,
    fun U hU V hV W hW Z hZ ↦ hb U hU V hV W hW (Or.inl (Or.inl hZ)), ?_⟩
  intro x O hO hsO
  have refinePair (U : Set X) (hU : U ∈ B) (xu : x ∈ U)
      (V : Set X) (hV : V ∈ B) (xv : x ∈ V) :
      ∃ W ∈ B, x ∈ W ∧ W ⊆ U ∩ V ∧ IsConnected W := by
    obtain ⟨W, hw, xw⟩ := cv (U ∩ V) x
      (mem_interior_iff_mem_nhds.mpr (((ob _ hU).inter (ob _ hV)).mem_nhds ⟨xu, xv⟩))
    exact ⟨W, hb U hU V hV V hV (Or.inl (Or.inr hw)), xw, (oc _ _ hw).2.2, (oc _ _ hw).2.1⟩
  let I := {U : Set X // U ∈ B ∧ x ∈ U}
  let : Nonempty I := ⟨⟨univ, hu, mem_univ _⟩⟩
  let T (i : I) := (closure i.val)ᶜ
  have dir : Directed (· ⊆ ·) T := by
    intro i j
    obtain ⟨W, hw, xw, sw, -⟩ :=
      refinePair _ i.property.1 i.property.2 _ j.property.1 j.property.2
    exact ⟨⟨W, hw, xw⟩, compl_subset_compl.mpr (closure_mono (sw.trans inter_subset_left)),
      compl_subset_compl.mpr (closure_mono (sw.trans inter_subset_right))⟩
  have cover : Oᶜ ⊆ ⋃ i, T i := by
    intro z hz
    have hn : f x ≠ f z := fun he ↦ hz (hsO he.symm)
    obtain ⟨n, hne⟩ := Function.ne_iff.mp hn
    obtain ⟨U, V, hU, hV, xu, zv, hd⟩ := t2_separation hne
    obtain ⟨J, hj, xj, sj⟩ := br.exists_subset_of_mem_open xu hU
    have sn : s n ∈ B := hs.symm ▸ mem_range_self n
    have hjB := hb _ sn _ hu _ hu (Or.inr (mem_image_of_mem (fun K ↦ g (s n) ⁻¹' K) hj))
    refine mem_iUnion.mpr ⟨⟨_, hjB, xj⟩, ?_⟩
    have hsub : g (s n) ⁻¹' J ⊆ (g (s n) ⁻¹' V)ᶜ :=
      fun _ hxj hv ↦ disjoint_left.mp hd (sj hxj) hv
    exact fun hz' ↦ closure_minimal hsub (hV.preimage (g (s n)).continuous).isClosed_compl hz' zv
  obtain ⟨i, hi⟩ := hO.isClosed_compl.isCompact.elim_directed_cover T
    (fun _ ↦ isClosed_closure.isOpen_compl) cover dir
  obtain ⟨W, hw, xw, sw, hwc⟩ := refinePair _ i.property.1 i.property.2 _ hu (mem_univ _)
  exact ⟨W, hw, xw, sw.trans (inter_subset_left.trans
    (subset_closure.trans (compl_subset_compl.mp hi))), hwc⟩

omit [LocallyConnectedSpace X] [CompactSpace X] in
/-- Connected saturated neighbourhoods force each fibre to be preconnected. -/
theorem preconnected_fibres_of_basis {f : X → ℕ → ℝ} {B : Set (Set X)} (hf : Continuous f)
    (hsat : ∀ U ∈ B, ∀ x z, f x = f z → x ∈ U → z ∈ U)
    (hb : ∀ x : X, ∀ O : Set X, IsOpen O → f ⁻¹' {f x} ⊆ O →
      ∃ U ∈ B, x ∈ U ∧ U ⊆ O ∧ IsConnected U) :
    ∀ y, IsPreconnected (f ⁻¹' {y}) := by
  intro y
  rcases (f ⁻¹' {y}).eq_empty_or_nonempty with he | ⟨x, hx⟩
  · rw [he]
    exact isPreconnected_empty
  change f x = y at hx
  subst y
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_singleton.preimage hf)]
  intro u v hu hv hc hd
  obtain ⟨U, V, hU, hV, su, sv, hd'⟩ := normal_separation hu hv hd
  obtain ⟨W, hw, xw, sw, hcw⟩ := hb x _ (hU.union hV) (hc.trans (union_subset_union su sv))
  have hF : f ⁻¹' {f x} ⊆ W := fun z hz ↦ hsat _ hw x z (Eq.symm hz) xw
  rcases hcw.isPreconnected.subset_or_subset hU hV hd' sw with h | h
  · exact Or.inl fun z hz ↦ (hc hz).resolve_right fun hv' ↦
      disjoint_left.mp hd' (h (hF hz)) (sv hv')
  · exact Or.inr fun z hz ↦ (hc hz).resolve_left fun hu' ↦
      disjoint_left.mp hd' (su hu') (h (hF hz))

/-- Arbitrarily fine projections with connected fibres, preserving a countable
family of open sets as unions of whole fibres. -/
theorem monotone_projection (A : Set (Set X)) (hc : A.Countable) (ho : ∀ U ∈ A, IsOpen U) :
    ∃ f : X → (ℕ → ℝ), Continuous f ∧ (∀ y, IsPreconnected (f ⁻¹' {y})) ∧
      ∀ U ∈ A, ∀ x z, f x = f z → x ∈ U → z ∈ U := by
  obtain ⟨f, B, hf, hab, -, hsat, -, hb⟩ := projection_basis A hc ho (fun _ _ _ ↦ ∅)
    (fun _ _ _ ↦ countable_empty) (by simp)
  exact ⟨f, hf, preconnected_fibres_of_basis hf hsat hb, fun U hU ↦ hsat _ (hab hU)⟩

end TopologyByExample.Crossing
