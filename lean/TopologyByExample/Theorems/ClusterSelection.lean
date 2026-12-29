/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.Compactness.Compact
import Mathlib.Data.Fintype.Basic

/-!
# Selecting from families of sets without convergent sequences

In a compact Hausdorff completely normal space, consider countably many
infinite sets, none containing a convergent sequence of distinct points.
One can take an infinite part of each of infinitely many sets so that
every open neighbourhood of their joint accumulation sets contains
all but finitely many selected points. In particular, a clopen set
containing almost all of each input set contains almost all of the
selection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.ClusterSelection

variable {X : Type*} [TopologicalSpace X]

/-- A point where every neighbourhood meets the set infinitely often. -/
private def Contact (s : Set X) (p : X) : Prop :=
  ∀ U ∈ 𝓝 p, (s ∩ U).Infinite

private theorem exists_contact {s K : Set X} (hc : IsCompact K) (hi : (s ∩ K).Infinite) :
    ∃ p ∈ K, Contact s p := by
  classical
  by_contra! h
  unfold Contact at h
  push Not at h
  choose! U hu hf using h
  obtain ⟨t, ht, hcov⟩ := hc.elim_nhds_subcover U hu
  apply hi
  refine (t.finite_toSet.biUnion (t := fun p ↦ s ∩ U p) fun p hp ↦ hf p (ht p hp)).subset ?_
  rintro x ⟨hx, hxK⟩
  obtain ⟨p, hp, hpx⟩ := mem_iUnion₂.mp (hcov hxK)
  exact mem_iUnion₂.mpr ⟨p, hp, hx, hpx⟩

variable [CompactSpace X] [T2Space X]

private theorem contact_outside {s : Set X} (hs : s.Infinite)
    (hn : ∀ u : ℕ → X, Injective u → (∀ n, u n ∈ s) → ∀ p, ¬ Tendsto u atTop (𝓝 p))
    {F : Set X} (hf : F.Finite) : ∃ p ∉ F, Contact s p := by
  obtain ⟨p, -, hp⟩ := exists_contact isCompact_univ (s := s) (by simpa)
  obtain ⟨W, hw, hc, hwF⟩ := exists_mem_nhds_isClosed_subset
    ((hf.sdiff (t := {p})).isClosed.isOpen_compl.mem_nhds
      (show p ∈ (F \ {p})ᶜ from fun hp ↦ hp.2 rfl))
  let e := (hp W hw).natEmbedding _
  let u := Subtype.val ∘ e
  have hu : Injective u := Subtype.val_injective.comp e.injective
  obtain ⟨U, hU, hfreq⟩ := not_tendsto_iff_exists_frequently_notMem.mp
    (hn u hu (fun n ↦ (e n).property.1) p)
  have hi : (s ∩ (W \ interior U)).Infinite := by
    refine ((Nat.frequently_atTop_iff_infinite.mp hfreq).image hu.injOn).mono ?_
    rintro _ ⟨n, h, rfl⟩
    exact ⟨(e n).property.1, (e n).property.2, fun he ↦ h (interior_subset he)⟩
  obtain ⟨q, hq, hqs⟩ := exists_contact (hc.sdiff isOpen_interior).isCompact hi
  refine ⟨q, fun h ↦ hwF hq.1 ⟨h, ?_⟩, hqs⟩
  rintro rfl
  exact hq.2 (mem_interior_iff_mem_nhds.mpr hU)

/-- Pick distinct accumulation points on distinct rows. -/
private theorem contacts {s : ℕ → Set X} (hs : ∀ n, (s n).Infinite)
    (hn : ∀ n, ∀ u : ℕ → X, Injective u → (∀ j, u j ∈ s n) → ∀ p, ¬ Tendsto u atTop (𝓝 p)) :
    ∃ (k : ℕ → ℕ) (p : ℕ → X), Injective k ∧ Injective p ∧ ∀ i, Contact (s (k i)) (p i) := by
  let R (a b : ℕ × X) := a.1 < b.1 ∧ a.2 ≠ b.2
  have step (t : Finset (ℕ × X)) : ∃ b, Contact (s b.1) b.2 ∧ ∀ a ∈ t, R a b := by
    obtain ⟨m, hm⟩ := (t.finite_toSet.image Prod.fst).bddAbove
    obtain ⟨x, hx, hc⟩ := contact_outside (hs (m + 1)) (hn _) (t.finite_toSet.image Prod.snd)
    exact ⟨⟨m + 1, x⟩, hc, fun a ha ↦
      ⟨Nat.lt_succ_of_le (hm (mem_image_of_mem _ ha)), fun h ↦ hx ⟨a, ha, h⟩⟩⟩
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists
    (fun a ↦ Contact (s a.1) a.2) R (fun t _ ↦ step t)
  refine ⟨fun i ↦ (f i).1, fun i ↦ (f i).2, StrictMono.injective
    (fun _ _ hij ↦ (hr _ _ hij).1), ?_, hf⟩
  intro i j h
  rcases lt_trichotomy i j with hij | hij | hji
  · exact ((hr _ _ hij).2 h).elim
  · exact hij
  · exact ((hr _ _ hji).2 h.symm).elim

/-- Pass to a subsequence with disjoint open neighbourhoods. -/
private theorem disjoint_neighbourhoods {p : ℕ → X} (hp : Injective p) :
    ∃ (j : ℕ → ℕ) (V : ℕ → Set X), Injective j ∧ (∀ i, IsOpen (V i)) ∧
      Pairwise (Disjoint on V) ∧ ∀ i, p (j i) ∈ V i := by
  classical
  obtain ⟨q, -, hq⟩ := exists_contact (s := range p) isCompact_univ
    (by simpa using infinite_range_of_injective hp)
  let good (U : Set X) := IsOpen U ∧ Uᶜ ∈ 𝓝 q ∧ ∃ k, p k ∈ U
  have step (t : Finset (Set X)) (ht : ∀ U ∈ t, good U) :
      ∃ W, good W ∧ ∀ U ∈ t, Disjoint U W := by
    have he : interior (⋂ U ∈ t, Uᶜ) ∈ 𝓝 q := interior_mem_nhds.mpr
      ((biInter_finset_mem _).mpr fun U hu ↦ (ht U hu).2.1)
    obtain ⟨_, ⟨⟨k, rfl⟩, hk⟩, hkq⟩ := ((hq _ he).sdiff (finite_singleton q)).nonempty
    obtain ⟨W, V, hw, hv, hkW, hqV, hd⟩ := t2_separation (show p k ≠ q from hkq)
    refine ⟨W ∩ interior (⋂ U ∈ t, Uᶜ), ⟨hw.inter isOpen_interior,
      mem_of_superset (hv.mem_nhds hqV) (fun x hx h ↦ disjoint_left.mp hd h.1 hx), ?_⟩, ?_⟩
    · exact ⟨k, hkW, hk⟩
    · exact fun U hu ↦ disjoint_left.mpr fun _ hx h ↦
        (mem_iInter₂.mp (interior_subset h.2) U hu) hx
  have : Std.Symm (α := Set X) Disjoint := ⟨fun _ _ h ↦ h.symm⟩
  obtain ⟨V, hv, hd⟩ := exists_seq_of_forall_finset_exists' good Disjoint step
  choose j hj using fun i ↦ (hv i).2.2
  refine ⟨j, V, ?_, fun i ↦ (hv i).1, hd, hj⟩
  intro i k h
  exact hd.eq (not_disjoint_iff.mpr ⟨_, hj i, h.symm ▸ hj k⟩)

/-- A common selection from infinitely many rows. A closed set containing almost
all of each row has every open neighbourhood containing almost all of the
selection. The nonconvergence assumption only concerns the rows. -/
theorem exists_selection [CompletelyNormalSpace X] {s : ℕ → Set X} (hs : ∀ n, (s n).Infinite)
    (hn : ∀ n, ∀ u : ℕ → X, Injective u → (∀ j, u j ∈ s n) → ∀ p, ¬ Tendsto u atTop (𝓝 p)) :
    ∃ t ⊆ ⋃ n, s n, {n | (s n ∩ t).Infinite}.Infinite ∧
      ∀ F U : Set X, IsClosed F → IsOpen U → F ⊆ U →
        (∀ n, (s n \ F).Finite) → (t \ U).Finite := by
  obtain ⟨k, p, hk, hp, hc⟩ := contacts hs hn
  obtain ⟨j, V, hj, hv, hd, hm⟩ := disjoint_neighbourhoods hp
  let P := range (p ∘ j)
  let Z := (⋃ i, V i)ᶜ
  have hZ : IsClosed Z := (isOpen_iUnion hv).isClosed_compl
  have hPZ : Disjoint P Z := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ h
    exact h (mem_iUnion.mpr ⟨i, hm i⟩)
  obtain ⟨O, W, ho, hw, hO, hW, how⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal
      (show Disjoint (closure P) (Z \ closure P) from disjoint_left.mpr fun _ h h' ↦ h'.2 h)
      (hPZ.mono_right (closure_minimal sdiff_subset hZ)))
  let d (i : ℕ) := s (k (j i)) ∩ (O ∩ V i)
  have inf (i) : (d i).Infinite :=
    hc _ _ ((ho.inter (hv i)).mem_nhds ⟨hO (mem_range_self i), hm i⟩)
  refine ⟨⋃ i, d i, iUnion_subset fun i ↦ inter_subset_left.trans (subset_iUnion s _), ?_, ?_⟩
  · refine (infinite_range_of_injective (hk.comp hj)).mono ?_
    rintro _ ⟨i, rfl⟩
    exact (inf i).mono (subset_inter inter_subset_left (subset_iUnion d i))
  intro F U hF hU hFU hrow
  have hPF : closure P ⊆ F := by
    refine closure_minimal ?_ hF
    rintro _ ⟨i, rfl⟩
    by_contra h
    exact hc (j i) _ (hF.isOpen_compl.mem_nhds h) (hrow _)
  have hcov : closure O \ U ⊆ ⋃ i, V i := by
    rintro x ⟨hx, hxU⟩
    by_contra hz
    exact disjoint_left.mp (how.closure_left hw) hx (hW ⟨hz, fun h ↦ hxU (hFU (hPF h))⟩)
  obtain ⟨t, ht⟩ := (isClosed_closure.sdiff hU).isCompact.elim_finite_subcover V hv hcov
  refine (t.finite_toSet.biUnion (t := fun i ↦ s (k (j i)) \ F) fun _ _ ↦ hrow _).subset ?_
  rintro x ⟨hx, hxU⟩
  obtain ⟨i, hsx, hxO, hxV⟩ := mem_iUnion.mp hx
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp (ht ⟨subset_closure hxO, hxU⟩)
  have e : a = i := hd.eq (not_disjoint_iff.mpr ⟨x, hxa, hxV⟩)
  exact mem_iUnion₂.mpr ⟨i, e ▸ ha, hsx, fun h ↦ hxU (hFU h)⟩

/-- If each row meets a clopen set finitely, the selection can be made to meet
that clopen set finitely, simultaneously for all such clopen sets. -/
theorem exists_selection_clopen [CompletelyNormalSpace X] {s : ℕ → Set X}
    (hs : ∀ n, (s n).Infinite)
    (hn : ∀ n, ∀ u : ℕ → X, Injective u → (∀ j, u j ∈ s n) → ∀ p, ¬ Tendsto u atTop (𝓝 p)) :
    ∃ t ⊆ ⋃ n, s n, {n | (s n ∩ t).Infinite}.Infinite ∧
      ∀ U : Set X, IsClopen U → (∀ n, (s n ∩ U).Finite) → (t ∩ U).Finite := by
  obtain ⟨t, ht, hi, hc⟩ := exists_selection hs hn
  refine ⟨t, ht, hi, fun U hu h ↦ ?_⟩
  simpa only [sdiff_compl] using hc Uᶜ Uᶜ hu.isOpen.isClosed_compl hu.isClosed.isOpen_compl
    Subset.rfl (fun n ↦ by simpa only [sdiff_compl] using h n)

end TopologyByExample.ClusterSelection
