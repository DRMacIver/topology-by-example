/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactRigid

/-!
# A hyperconnected coarsening that remembers the original topology

Keep only the empty set and the open sets belonging to a proper filter.
Suppose every point has an old neighbourhood disjoint from some retained
nonempty open. Then the original topology can be recovered by restricting to
proper closed sets of the coarsening. Its homeomorphisms preserve the old
topology. If all dense opens are retained, the coarsening also preserves the
condition that every compact set is finite.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {X : Type} [t : TopologicalSpace X] (p : Filter X)

/-- Keep nonempty opens exactly when they are filter-large. -/
@[instance_reducible] public def trim : TopologicalSpace X where
  IsOpen U := IsOpen U ∧ (U.Nonempty → U ∈ p)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter U V h k := ⟨h.1.inter k.1,
    fun ⟨x, hx⟩ ↦ inter_mem (h.2 ⟨x, hx.1⟩) (k.2 ⟨x, hx.2⟩)⟩
  isOpen_sUnion s h := by
    refine ⟨isOpen_sUnion fun U hu ↦ (h U hu).1, ?_⟩
    rintro ⟨x, hx⟩
    obtain ⟨U, hu, hy⟩ := mem_sUnion.mp hx
    exact mem_of_superset ((h U hu).2 ⟨x, hy⟩) (subset_sUnion_of_mem hu)

public theorem open_trim {U : Set X} :
    @IsOpen X (trim p) U ↔ IsOpen U ∧ (U.Nonempty → U ∈ p) := Iff.rfl

public theorem to_trim : @Continuous X X t (trim p) id := by
  rw [continuous_def]
  exact fun _ hu ↦ ((open_trim p).mp hu).1

/-- Every point lies inside a proper closed set of the coarsening. -/
@[expose] public def Shield : Prop :=
  ∀ x : X, ∃ V W : Set X, IsOpen V ∧ x ∈ V ∧ IsOpen W ∧ W ∈ p ∧ Disjoint V W

variable {p}

private theorem old_continuous [p.NeBot] (sh : Shield p)
    (e : @Homeomorph X X (trim p) (trim p)) : Continuous (e : X → X) := by
  rw [continuous_def]
  intro U hu
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, W, hv, hy, hw, hp, hd⟩ := sh x
  have hwo := (open_trim p).mpr ⟨hw, fun _ ↦ hp⟩
  have hwe : @IsOpen X (trim p) (e '' W) := by
    let := trim p
    exact e.isOpenMap W hwo
  obtain ⟨ho, hm⟩ := (open_trim p).mp hwe
  have h' : @IsOpen X (trim p) (U ∪ e '' W) :=
    (open_trim p).mpr ⟨hu.union ho, fun _ ↦
      mem_of_superset (hm ((Filter.nonempty_of_mem hp).image e)) subset_union_right⟩
  have he := ((open_trim p (U := e ⁻¹' (U ∪ e '' W))).mp (by
    let := trim p
    exact h'.preimage e.continuous)).1
  refine ⟨V ∩ (e ⁻¹' (U ∪ e '' W)), ?_, hv.inter he, hy, .inl hx⟩
  rintro z ⟨hz, hz'⟩
  rcases hz' with h | ⟨w, hw', hwz⟩
  · exact h
  exact (Set.disjoint_left.mp hd hz
    ((@Homeomorph.toEquiv X X (trim p) (trim p) e).injective hwz ▸ hw')).elim

public theorem lift_trim [p.NeBot] (sh : Shield p)
    (e : @Homeomorph X X (trim p) (trim p)) :
    ∃ h : X ≃ₜ X, ∀ x, e x = h x :=
  ⟨⟨@Homeomorph.toEquiv X X (trim p) (trim p) e, old_continuous sh e,
    old_continuous sh (@Homeomorph.symm X X (trim p) (trim p) e)⟩, fun _ ↦ rfl⟩

private theorem old_compact {K W : Set X} (hk : @IsCompact X (trim p) K)
    (hw : IsOpen W) (hp : W ∈ p) (hd : Disjoint K W) : IsCompact K := by
  refine isCompact_of_finite_subcover fun U hu h ↦ ?_
  have ho (i) : @IsOpen X (trim p) (U i ∪ W) :=
    (open_trim p).mpr ⟨(hu i).union hw, fun _ ↦ mem_of_superset hp subset_union_right⟩
  let := trim p
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ ho (h.trans (iUnion_mono fun _ ↦
    subset_union_left))
  refine ⟨s, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hs hx)
  exact mem_iUnion₂.mpr ⟨i, hi, he.resolve_right (Set.disjoint_left.mp hd hx)⟩

private theorem piece {K W : Set X} (hk : @IsCompact X (trim p) K)
    (hw : IsOpen W) (hp : W ∈ p) : IsCompact (K ∩ Wᶜ) := by
  have ho := (open_trim p).mpr ⟨hw, fun _ ↦ hp⟩
  refine old_compact ?_ hw hp (Set.disjoint_left.mpr fun _ h ↦ h.2)
  let := trim p
  exact hk.inter_right ho.isClosed_compl

public theorem trim_noncompact [p.NeBot] [T2Space X] [Nonempty X] (sh : Shield p)
    {D : Set X} (h : Contact X D) : ¬ @CompactSpace X (trim p) := by
  intro hc
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨V, W, hv, hy, hw, hp, hd⟩ := sh x
  obtain ⟨z, hz⟩ := Filter.nonempty_of_mem hp
  have hk : IsCompact Wᶜ := by
    simpa only [univ_inter] using piece (@isCompact_univ X (trim p) hc) hw hp
  obtain ⟨A, B, ha, hb, hA, hB, hd'⟩ := hk.separation_of_notMem (not_not.mpr hz)
  obtain ⟨y, _, h1, h2⟩ := (h V B hv hb ⟨x, hy⟩ ⟨z, hB⟩).nonempty
  have hvw : V ⊆ Wᶜ := fun _ h ↦ Set.disjoint_left.mp hd h
  have hy' := hA (closure_minimal hvw hw.isClosed_compl h1)
  obtain ⟨a, h3, h4⟩ := mem_closure_iff.mp h2 _ ha hy'
  exact Set.disjoint_left.mp hd' h3 h4

public theorem large_open [Infinite X] [T1Space X] [PreconnectedSpace X] {U : Set X}
    (hu : IsOpen U) (hne : U.Nonempty) : U.Infinite := by
  intro hf
  have he := IsClopen.eq_univ ⟨hf.isClosed, hu⟩ hne
  exact infinite_univ (he ▸ hf)

/-- A compact set is locally finite in the old topology. Its complement is
dense open, so the entire set lies on a piece where compactness is preserved. -/
public theorem trim_finite [Infinite X] [T1Space X] [PreconnectedSpace X] (sh : Shield p)
    (dense : ∀ U : Set X, IsOpen U → Dense U → U ∈ p)
    (fin : ∀ K : Set X, IsCompact K → K.Finite) {K : Set X}
    (hk : @IsCompact X (trim p) K) : K.Finite := by
  have loc (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (K ∩ V).Finite := by
    obtain ⟨V, W, hv, hy, hw, hp, hd⟩ := sh x
    exact ⟨V, hv, hy, (fin _ (piece hk hw hp)).subset
      fun _ h ↦ ⟨h.1, Set.disjoint_left.mp hd h.2⟩⟩
  have ho : IsOpen Kᶜ := by
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    obtain ⟨V, hv, hy, hf⟩ := loc x
    exact ⟨V ∩ (K ∩ V)ᶜ, fun _ h h' ↦ h.2 ⟨h', h.1⟩,
      hv.inter hf.isClosed.isOpen_compl, hy, fun h ↦ hx h.1⟩
  have hd : Dense Kᶜ := by
    intro x
    rw [mem_closure_iff]
    intro U hu hx
    obtain ⟨V, hv, hy, hf⟩ := loc x
    obtain ⟨y, ⟨h1, h2⟩, h3⟩ :=
      (large_open (hu.inter hv) ⟨x, hx, hy⟩).exists_notMem_finite hf
    exact ⟨y, h1, fun h ↦ h3 ⟨h, h2⟩⟩
  exact fin K (old_compact hk ho (dense _ ho hd) disjoint_compl_right)

end TopologyByExample.OpenProblems.Resolved.ContactRigid
