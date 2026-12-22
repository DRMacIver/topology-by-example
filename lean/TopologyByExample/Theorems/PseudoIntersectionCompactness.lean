/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionAlephOne
public import TopologyByExample.Axioms.RothbergerTower
public import TopologyByExample.Spaces.FranklinRajagopalanInitial

/-!
# Compactness in small separable spaces

Below the pseudointersection number a countable set of candidates can meet fewer than 𝔭
finitely satisfiable requirements eventually, one requirement at a time. Applied to a dense
sequence, this converts countable compactness into compactness. At ℵ₁ the converse is
witnessed by the initial Franklin–Rajagopalan space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample

open CardinalCharacteristics

/-- Finitely satisfiable requirements on countably many candidates admit a sequence
eventually satisfying each requirement if there are fewer than 𝔭 requirements. -/
theorem exists_eventually_of_lt_pseudoIntersectionNumber {ι D : Type} [Countable D]
    (hc : #ι < pseudoIntersectionNumber) (P : ι → D → Prop)
    (h : ∀ J : Finset ι, ∃ x, ∀ i ∈ J, P i x) :
    ∃ u : ℕ → D, ∀ i, ∀ᶠ n in atTop, P i (u n) := by
  classical
  have : Nonempty D := ⟨(h ∅).choose⟩
  obtain ⟨e, he⟩ := exists_surjective_nat D
  let d (n : ℕ) := e (Nat.unpair n).2
  let A (i : ι) := {n | P i (d n)}
  have hs : HasSFIP (range A) := by
    intro G hG
    choose j hj using fun a : G ↦ (show ∃ i, A i = a.val from hG a.property)
    obtain ⟨x, hx⟩ := h (G.attach.image j)
    obtain ⟨k, rfl⟩ := he x
    apply infinite_of_forall_exists_gt
    intro m
    refine ⟨Nat.pair (m + 1) k, mem_iInter₂.mpr fun a ha ↦ ?_,
      (Nat.lt_succ_self m).trans_le (Nat.left_le_pair _ _)⟩
    change Nat.pair (m + 1) k ∈ (⟨a, ha⟩ : G).val
    rw [← hj]
    simpa only [A, mem_ofPred_eq, d, Nat.unpair_pair] using
      hx (j ⟨a, ha⟩) (Finset.mem_image_of_mem _ (Finset.mem_attach _ _))
  obtain ⟨B, hb, hB⟩ := hasPseudoIntersection_of_mk_lt hs (mk_range_le.trans_lt hc)
  let φ := Nat.nth (· ∈ B)
  have hm : StrictMono φ := Nat.nth_strictMono hb
  refine ⟨d ∘ φ, fun i ↦ ?_⟩
  have hv := almostSubset_iff_eventuallyLE.mp (hB (A i) (mem_range_self i))
  rw [Nat.cofinite_eq_atTop] at hv
  exact (hm.tendsto_atTop.eventually hv).mono fun n hn ↦ hn (Nat.nth_mem_of_infinite hb n)

/-- Every separable regular countably compact space of size less than 𝔭 is compact. -/
theorem compactSpace_of_separable_of_lt_pseudoIntersectionNumber {X : Type} [TopologicalSpace X]
    [SeparableSpace X] [RegularSpace X] [CountablyCompactSpace X]
    (hc : #X < pseudoIntersectionNumber) : CompactSpace X := by
  classical
  rcases isEmpty_or_nonempty X with h | h
  · exact ⟨by simp⟩
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_⟩
  choose i hi using fun x : X ↦ mem_iUnion.mp (hcov (mem_univ x))
  choose V hv hclosed hsub using fun x ↦ exists_mem_nhds_isClosed_subset
    ((hu (i x)).mem_nhds (hi x))
  by_contra hno
  obtain ⟨d, hd⟩ := exists_dense_seq X
  have hfin (J : Finset X) : ∃ n, ∀ x ∈ J, d n ∉ V x := by
    have hopen := (isClosed_biUnion_finset (s := J) (fun x _ ↦ hclosed x)).isOpen_compl
    have hne : (⋃ x ∈ J, V x)ᶜ.Nonempty := by
      by_contra! he
      refine hno ⟨J.image i, fun y _ ↦ ?_⟩
      have hy : y ∈ ⋃ x ∈ J, V x := by
        by_contra hy
        exact notMem_empty y (he ▸ (show y ∈ (⋃ x ∈ J, V x)ᶜ from hy))
      obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp hy
      exact mem_iUnion₂.mpr ⟨i x, Finset.mem_image_of_mem _ hx, hsub x hy⟩
    obtain ⟨n, hn⟩ := hd.exists_mem_open hopen hne
    exact ⟨n, fun x hx hmem ↦ hn (mem_iUnion₂.mpr ⟨x, hx, hmem⟩)⟩
  obtain ⟨v, he⟩ := exists_eventually_of_lt_pseudoIntersectionNumber hc
    (fun x n ↦ d n ∉ V x) hfin
  obtain ⟨x, -, hx⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt
    (d ∘ v) (Eventually.of_forall fun _ ↦ mem_univ _)
  exact hx.frequently (hv x) (he x)

/-- The first ω₁ levels of the Franklin–Rajagopalan space have size at most ℵ₁. -/
theorem FranklinRajagopalanInitial.mk_le_aleph_one : #FranklinRajagopalanInitial ≤ aleph 1 := by
  let f : ℕ ⊕ OmegaOne → FranklinRajagopalanInitial := Sum.elim natPoint indexPoint
  have hs : Function.Surjective f := by
    intro y
    rcases natPoint_or_indexPoint y with ⟨n, rfl⟩ | ⟨i, rfl⟩
    · exact ⟨.inl n, rfl⟩
    · exact ⟨.inr i, rfl⟩
  have hω : #OmegaOne = aleph 1 := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  refine (mk_le_of_surjective hs).trans ?_
  rw [mk_sum, lift_id, lift_id, mk_nat, hω]
  exact add_le_of_le aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le le_rfl

/-- The compactness law for separable, first countable, locally compact normal Hausdorff
spaces of size at most ℵ₁. -/
def SmallNormalCompactness : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X] [NormalSpace X] [SeparableSpace X]
    [FirstCountableTopology X] [LocallyCompactSpace X],
    #X ≤ aleph 1 → CountablyCompactSpace X → CompactSpace X

/-- The small-space compactness law is equivalent to the tower number exceeding ℵ₁. -/
theorem smallNormalCompactness_iff :
    SmallNormalCompactness ↔ aleph 1 < towerNumber := by
  constructor
  · intro h
    by_contra! ht
    exact FranklinRajagopalanInitial.not_compactSpace
      (h _ FranklinRajagopalanInitial.mk_le_aleph_one
        (FranklinRajagopalanInitial.countablyCompactSpace_of_towerNumber_eq
          (ht.antisymm aleph_one_le_towerNumber)))
  · intro ht X _ _ _ _ _ _ hc hcc
    have hp : aleph 1 < pseudoIntersectionNumber :=
      aleph_one_le_pseudoIntersectionNumber.lt_of_ne fun he ↦ ht.ne'
        (pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mp he.symm)
    exact compactSpace_of_separable_of_lt_pseudoIntersectionNumber (hc.trans_lt hp)

end TopologyByExample
