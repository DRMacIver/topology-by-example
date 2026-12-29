/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCompactNetwork
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SparseTwin044
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Tactic.TypeStar

/-!
# Compact sets from open covers in core-compact spaces

Countable metacompactness converts a countable cover by open sets way
below the whole space into a countable compact cover. For an arbitrary
cover by such sets, the points belonging only to members of a specified
finite subfamily form a compact set. On a subspace of countable spread
only countably many distinct finite membership patterns can occur.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCompactSpace

variable {X : Type*} [TopologicalSpace X]

/-- A closed Lindelöf set has a countable compact cover in the presence of
core-compactness and countable metacompactness. -/
theorem isSigmaCompact_of_isClosed_isLindelof [CoreCompactSpace X]
    [CountablyMetacompactSpace X] {A : Set X} (ha : IsClosed A) (hl : IsLindelof A) :
    IsSigmaCompact A := by
  classical
  choose U ho hx hw using fun x : X ↦ exists_wayBelowOpen univ isOpen_univ x (mem_univ _)
  obtain ⟨s, hs, hcov⟩ := hl.elim_countable_subcover U ho
    fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩
  rcases s.eq_empty_or_nonempty with he | hne
  · have hA : A = ∅ := eq_empty_of_subset_empty (by simpa only [he, biUnion_empty] using hcov)
    exact hA.symm ▸ isSigmaCompact_empty
  obtain ⟨f, hf⟩ := hs.exists_eq_range hne
  let G (n : ℕ) := ⋃ i ∈ Finset.range n, U (f i)
  have hg (n : ℕ) : IsOpen (G n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho _
  have hm : Monotone G := by
    intro m n h x h'
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp h'
    exact mem_iUnion₂.mpr ⟨i, Finset.range_mono h hi, hx⟩
  have he : ⋂ n, A \ G n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x h
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (mem_iInter.mp h 0).1)
    obtain ⟨n, rfl⟩ := show y ∈ range f from hf ▸ hy
    exact (mem_iInter.mp h (n + 1)).2
      (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr (Nat.lt_succ_self _), hxy⟩)
  obtain ⟨W, hwo, hs, he⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (fun n ↦ A \ G n) (fun n ↦ ha.sdiff (hg n)) (fun _ _ h ↦ sdiff_subset_sdiff Subset.rfl (hm h))
    he
  refine ⟨fun n ↦ A \ W n, fun n ↦ ?_, subset_antisymm (iUnion_subset fun _ ↦ sdiff_subset) ?_⟩
  · apply SatQ.isCompact_of_wayBelowOpen
      (SatQ.wayBelowOpen_finset_iUnion (Finset.range n) (V := U ∘ f) fun _ _ ↦ hw _)
      _ (isOpen_univ.sdiff (ha.sdiff (hwo n)))
    exact fun _ h ↦ by_contra fun hn ↦ h.2 (hs n ⟨h.1, hn⟩)
  intro x h
  by_contra hn
  have hW : x ∈ ⋂ n, W n := mem_iInter.mpr fun n ↦ by_contra fun hy ↦
    hn (mem_iUnion.mpr ⟨n, h, hy⟩)
  exact notMem_empty x (he ▸ hW)

/-- A Lindelöf countably metacompact core-compact space is σ-compact. -/
theorem sigmaCompact_of_lindelof_countablyMetacompact [CoreCompactSpace X]
    [CountablyMetacompactSpace X] [LindelofSpace X] : SigmaCompactSpace X :=
  ⟨isSigmaCompact_of_isClosed_isLindelof isClosed_univ isLindelof_univ⟩

/-- Points whose memberships in an open cover are confined to a finite subfamily. -/
@[expose] def confined (U : Set (Set X)) (P : Finset (Set X)) : Set X :=
  {x | ∀ v ∈ U, x ∈ v → v ∈ P}

theorem isCompact_confined {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u)
    (hw : ∀ u ∈ U, WayBelowOpen u univ) (hc : ⋃₀ U = univ)
    {P : Finset (Set X)} (hp : ∀ u ∈ P, u ∈ U) : IsCompact (confined U P) := by
  have he : (confined U P)ᶜ = ⋃ u ∈ (U \ P), u := by
    ext x
    simp only [mem_compl_iff, confined, mem_ofPred_eq, mem_iUnion, Set.mem_sdiff, Finset.mem_coe]
    grind
  have hclosed : IsClosed (confined U P) := by
    rw [← isOpen_compl_iff, he]
    exact isOpen_biUnion fun v hv ↦ ho _ hv.1
  refine SatQ.isCompact_of_wayBelowOpen
    (SatQ.wayBelowOpen_finset_iUnion P (V := id) fun v hv ↦ hw v (hp v hv)) ?_
    (isOpen_univ.sdiff hclosed)
  intro x hx
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hc ▸ mem_univ x)
  exact mem_iUnion₂.mpr ⟨u, hx _ hu hxu, hxu⟩

/-- On a subspace of countable spread, the finite membership patterns
of any open family form a countable set. -/
theorem countable_patterns {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u)
    {A : Set X} [CountableSpread A] (k : ℕ) :
    {P : Finset (Set X) | P.card = k ∧ ∃ x ∈ A, ∀ v, v ∈ P ↔ v ∈ U ∧ x ∈ v}.Countable := by
  classical
  let I := {P : Finset (Set X) | P.card = k ∧ ∃ x ∈ A, ∀ v, v ∈ P ↔ v ∈ U ∧ x ∈ v}
  choose x hx he using fun i : I ↦ i.property.2
  apply countable_coe_iff.mp
  refine CountableSpread.countable_index (fun i : I ↦ (⟨x i, hx i⟩ : A))
    (fun i ↦ Subtype.val ⁻¹' (⋂ v ∈ i.val, v)) (fun i ↦ ?_) (fun i j ↦ ?_)
  · exact (isOpen_biInter_finset fun v hv ↦ ho v ((he i _).mp hv).1).preimage continuous_subtypeVal
  constructor
  · intro h
    have hs : i.val ⊆ j.val :=
      fun v hv ↦ (he j _).mpr ⟨((he i v).mp hv).1, mem_iInter₂.mp h _ hv⟩
    exact Subtype.ext (Finset.eq_of_subset_of_card_le hs (j.property.1.trans i.property.1.symm).le)
  rintro rfl
  exact mem_iInter₂.mpr fun v hv ↦ ((he i v).mp hv).2

/-- A standard sequence of covers by sets way below the space. -/
theorem exists_finite_order_covers [CoreCompactSpace X] [SubmetacompactSpace X] :
    ∃ V : ℕ → Set (Set X), (∀ n, (∀ v ∈ V n, IsOpen v) ∧ ⋃₀ V n = univ ∧
      ∀ v ∈ V n, WayBelowOpen v univ) ∧ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Finite := by
  let U := {u : Set X | IsOpen u ∧ WayBelowOpen u univ}
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hx, hw⟩ := exists_wayBelowOpen univ isOpen_univ x (mem_univ _)
    exact mem_sUnion.mpr ⟨u, ⟨hu, hw⟩, hx⟩
  obtain ⟨V, hv, hf⟩ := (‹SubmetacompactSpace X›).refineCover U (fun _ h ↦ h.1) hc
  refine ⟨V, fun n ↦ ⟨(hv n).isOpen, (hv n).cover, fun v h ↦ ?_⟩, hf⟩
  obtain ⟨u, hu, hsub⟩ := (hv n).refines v h
  exact hu.2.mono hsub subset_rfl

/-- Every subspace of countable spread is contained in a σ-compact set. -/
theorem exists_isSigmaCompact_of_countableSpread [CoreCompactSpace X]
    [SubmetacompactSpace X] {A : Set X} [CountableSpread A] :
    ∃ S : Set X, IsSigmaCompact S ∧ A ⊆ S := by
  classical
  obtain ⟨V, hv, hf⟩ := exists_finite_order_covers (X := X)
  let I (n k : ℕ) := {P : Finset (Set X) | P.card = k ∧
    ∃ x ∈ A, ∀ v, v ∈ P ↔ v ∈ V n ∧ x ∈ v}
  let S (n k : ℕ) := ⋃ P ∈ I n k, confined (V n) P
  have hs (n k : ℕ) : IsSigmaCompact (S n k) := by
    apply isSigmaCompact_biUnion (countable_patterns (A := A) (hv n).1 k)
    rintro P ⟨_, x, _, he⟩
    exact (isCompact_confined (hv n).1 (hv n).2.2 (hv n).2.1
      (fun v hp ↦ ((he v).mp hp).1)).isSigmaCompact
  refine ⟨_, isSigmaCompact_iUnion _ fun n ↦ isSigmaCompact_iUnion (S n) (hs n), fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := hf x
  exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hn.toFinset.card,
    mem_iUnion₂.mpr ⟨hn.toFinset, ⟨rfl, x, hx, fun _ ↦ hn.mem_toFinset⟩,
      fun _ h h' ↦ hn.mem_toFinset.mpr ⟨h, h'⟩⟩⟩⟩

/-- Restrict the network to an open set way below the space. -/
theorem locallyCountableNetwork_of_network [CoreCompactSpace X] [SigmaLocallyFiniteNetwork X] :
    LocallyCountableNetwork X :=
  ⟨exists_countableNetwork_nhds_of_coreCompact_network⟩

/-- A local countable network suffices for local σ-compactness. -/
theorem locallySigmaCompact_of_submeta_localNetwork [CoreCompactSpace X]
    [SubmetacompactSpace X] [LocallyCountableNetwork X] : LocallySigmaCompactSpace X := by
  constructor
  intro x
  obtain ⟨A, ha, hn⟩ := (‹LocallyCountableNetwork X›).out x
  have : HereditarilyLindelofSpace A := CountableNetwork.hereditarilyLindelof
  have : CountableSpread A := countableSpread_of_hereditarilyLindelof
  obtain ⟨S, hs, h⟩ := exists_isSigmaCompact_of_countableSpread (A := A)
  exact ⟨_, mem_of_superset ha h, hs⟩

end TopologyByExample.CoreCompactSpace
