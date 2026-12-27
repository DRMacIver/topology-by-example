/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Sober

/-!
# Adjoining private leaves and a common isolated point

Add two leaves at each of a family of selected points and one isolated
point specializing to all old points. This gives connectedness, local
connectedness and a criterion for semiregularity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Private leaves over a distinguished subspace

Adjoin a pair of isolated points at each point of a distinguished
subspace and one isolated point seen by the whole original space. The
smallest enlargement of each nonempty open trace is open and connected.
-/

section

open Set Topology Filter Function

variable {Y : Type*}

/-- Extend a space by a hub and private leaves at selected points. -/
inductive Leaves (R : Set Y) where
  /-- The common isolated point. -/
  | hub
  /-- A point of the original space. -/
  | old (y : Y)
  /-- One of the two leaves at a selected point. -/
  | leaf (r : R) (i : Bool)

namespace Leaves

variable {R : Set Y}

/-- The hub together with all old points over the given set and their leaves. -/
def grow (U : Set Y) : Set (Leaves R) :=
  {x | match x with
  | hub => True
  | old y => y ∈ U
  | leaf r _ => r.val ∈ U}

/-- All added points. -/
def added (R : Set Y) : Set (Leaves R) :=
  {x | ∀ y, old y ≠ x}

variable [TopologicalSpace Y]

instance : TopologicalSpace (Leaves R) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (∀ y, old y ∈ U → hub ∈ U) ∧
    ∀ r : R, old r.val ∈ U → ∀ i, leaf r i ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun y h' ↦ ⟨h.2.1 y h'.1, k.2.1 y h'.2⟩,
    fun r h' i ↦ ⟨h.2.2 r h'.1 i, k.2.2 r h'.2 i⟩⟩
  isOpen_sUnion F h := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rintro y ⟨U, hu, hy⟩
      exact ⟨U, hu, (h U hu).2.1 y hy⟩
    rintro r ⟨U, hu, hy⟩ i
    exact ⟨U, hu, (h U hu).2.2 r hy i⟩

theorem isOpen_grow {U : Set Y} (hu : IsOpen U) : IsOpen (grow (R := R) U) :=
  ⟨hu, fun _ _ ↦ trivial, fun _ h _ ↦ h⟩

theorem grow_subset {U : Set (Leaves R)} (ho : IsOpen U) {x : Y} (hx : old x ∈ U)
    {V : Set Y} (hv : V ⊆ old ⁻¹' U) : grow V ⊆ U := by
  rintro (_ | y | ⟨r, i⟩) h
  · exact ho.2.1 _ hx
  · exact hv h
  exact ho.2.2 r (hv h) i

theorem open_of_added {U : Set (Leaves R)} (h : U ⊆ added R) : IsOpen U := by
  have hn (y : Y) (hy : old y ∈ U) : False := h hy y rfl
  refine ⟨?_, fun y hy ↦ (hn y hy).elim, fun r hr ↦ (hn _ hr).elim⟩
  convert isOpen_empty (X := Y) using 1
  exact eq_empty_iff_forall_notMem.mpr hn

theorem open_hub : IsOpen ({hub} : Set (Leaves R)) :=
  open_of_added (singleton_subset_iff.mpr fun _ ↦ by simp)

theorem open_leaf (r : R) (i : Bool) : IsOpen ({leaf r i} : Set (Leaves R)) :=
  open_of_added (singleton_subset_iff.mpr fun _ ↦ by simp)

theorem old_embedding : IsClosedEmbedding (old : Y → Leaves R) := by
  refine ⟨⟨⟨?_⟩, fun _ _ h ↦ old.inj h⟩, isOpen_compl_iff.mp (open_of_added ?_)⟩
  · refine TopologicalSpace.ext (funext fun U ↦ propext ?_)
    rw [isOpen_induced_iff]
    exact ⟨fun h ↦ ⟨grow U, isOpen_grow h, rfl⟩, by rintro ⟨V, h, rfl⟩; exact h.1⟩
  rintro _ h y rfl
  exact h (mem_range_self _)

theorem hub_old (y : Y) : hub (R := R) ⤳ old y :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.1 y

theorem leaf_old (r : R) (i : Bool) : leaf r i ⤳ old r.val :=
  specializes_iff_forall_open.mpr fun _ h hr ↦ h.2.2 _ hr _

theorem added_open {x : Leaves R} : x ∈ added R ↔ IsOpen {x} := by
  refine ⟨fun h ↦ open_of_added (singleton_subset_iff.mpr h), ?_⟩
  rintro ho y rfl
  have he : hub = (old y : Leaves R) := ho.2.1 y rfl
  cases he

theorem isolated_below (x : Leaves R) :
    ∃ z : Leaves R, z ∈ added R ∧ z ⤳ x := by
  cases x with
  | old y => exact ⟨hub, added_open.mpr open_hub, hub_old y⟩
  | leaf r i => exact ⟨_, added_open.mpr (open_leaf r i), specializes_refl _⟩
  | hub => exact ⟨_, added_open.mpr open_hub, specializes_refl _⟩

theorem dense_added : Dense (added R) := by
  intro x
  obtain ⟨z, hz, hs⟩ := isolated_below x
  exact closure_mono (singleton_subset_iff.mpr hz) (specializes_iff_mem_closure.mp hs)

theorem baire : BaireSpace (Leaves R) := by
  refine ⟨fun f _ hd ↦ dense_iff_inter_open.mpr fun U ho hn ↦ ?_⟩
  obtain ⟨x, hx, ha⟩ := dense_added.inter_open_nonempty U ho hn
  refine ⟨x, hx, mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨_, rfl, hm⟩ := (hd n).inter_open_nonempty _ (added_open.mp ha) (singleton_nonempty _)
  exact hm

theorem pi_character : CountablePiCharacter (Leaves R) := by
  constructor
  intro x
  obtain ⟨z, hz, hs⟩ := isolated_below x
  refine ⟨{{z}}, ⟨?_, fun U hu hx ↦ ⟨_, rfl, singleton_subset_iff.mpr (hs.mem_open hu hx)⟩⟩,
    countable_singleton _⟩
  rintro _ rfl
  exact ⟨added_open.mp hz, singleton_nonempty _⟩

private theorem meets (S : Set Y) {U V : Set (Leaves R)} (hU : IsOpen U) (hV : IsOpen V)
    (h : grow S ⊆ U ∪ V) (hn : (grow S ∩ U).Nonempty) (h' : hub ∉ U) :
    (grow S ∩ (U ∩ V)).Nonempty := by
  obtain ⟨x, hx, hxu⟩ := hn
  cases x with
  | hub => exact (h' hxu).elim
  | old y => exact (h' (hU.2.1 y hxu)).elim
  | leaf r i =>
    exact ⟨_, hx, hxu, hV.2.2 r ((h (a := old r.val) hx).resolve_left
      fun hr ↦ h' (hU.2.1 _ hr)) i⟩

theorem grow_connected (S : Set Y) : IsConnected (grow (R := R) S) := by
  refine ⟨⟨hub, trivial⟩, fun U V hU hV h hn hm ↦ ?_⟩
  by_cases hu : hub ∈ U
  · by_cases hv : hub ∈ V
    · exact ⟨hub, trivial, hu, hv⟩
    rw [inter_comm U V]
    rw [union_comm] at h
    exact meets S hV hU h hm hv
  exact meets S hU hV h hn hu

theorem locally_connected : LocallyConnectedSpace (Leaves R) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hU ↦ ?_
  obtain ⟨V, hVU, hv, hx⟩ := mem_nhds_iff.mp hU
  by_cases h : x ∈ added R
  · exact ⟨{x}, singleton_subset_iff.mpr (hVU hx), added_open.mp h, rfl, isConnected_singleton⟩
  obtain ⟨y, rfl⟩ := not_forall_not.mp h
  exact ⟨_, (grow_subset hv hx (Subset.refl _)).trans hVU, isOpen_grow hv.1, hx, grow_connected _⟩

theorem connected : ConnectedSpace (Leaves R) := by
  apply connectedSpace_iff_univ.mpr
  have he : (univ : Set (Leaves R)) = grow univ := by
    ext x
    cases x <;> simp [grow]
  rw [he]
  exact grow_connected _

end Leaves

end

/-! ## Semiregularity and quasi-sobriety after adjoining leaves

An open trace is recovered from the joints if every open set whose
joints belong to the trace already lies inside the trace. This criterion
makes its enlargement regular open. Irreducible closed sets either admit
an isolated generic point or are entirely in the original space.
-/

section

open Set Topology Filter

variable {Y : Type*} [TopologicalSpace Y]

/-- A set determined by which distinguished points its neighbourhoods meet. -/
def Recovered (R U : Set Y) : Prop :=
  ∀ V : Set Y, IsOpen V → V ∩ R ⊆ U → V ⊆ U

/-- Open sets recovered from the distinguished subspace form a basis. -/
def RecoveryBasis (R : Set Y) : Prop :=
  ∀ (x : Y) (U : Set Y), IsOpen U → x ∈ U →
    ∃ V ⊆ U, IsOpen V ∧ x ∈ V ∧ Recovered R V

namespace Leaves

variable {R : Set Y}

private theorem added_closure {z : Leaves R} {U : Set (Leaves R)} (hz : z ∈ added R)
    (hc : z ∈ closure U) : z ∈ U := by
  obtain ⟨_, rfl, h⟩ := mem_closure_iff.mp hc _ (added_open.mp hz) rfl
  exact h

theorem regular_grow {U : Set Y} (ho : IsOpen U) (hr : Recovered R U) :
    IsRegularOpen (grow (R := R) U) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_grow ho))
  intro x hx
  by_cases h : x ∈ added R
  · exact added_closure h (interior_subset hx)
  obtain ⟨y, rfl⟩ := not_forall_not.mp h
  have hi : IsOpen (interior (closure (grow (R := R) U))) := isOpen_interior
  apply hr _ hi.1 _ (show y ∈ old ⁻¹' interior (closure (grow (R := R) U)) from hx)
  rintro z ⟨hz, hzr⟩
  exact added_closure (added_open.mpr (open_leaf ⟨z, hzr⟩ true))
    (interior_subset (hi.2.2 ⟨z, hzr⟩ hz true))

theorem regular_leaf (r : R) (i : Bool) : IsRegularOpen {leaf r i} := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_leaf r i))
  intro x hx
  by_cases h : x ∈ added R
  · exact added_closure h (interior_subset hx)
  obtain ⟨y, rfl⟩ := not_forall_not.mp h
  have hi : IsOpen (interior (closure {leaf r i})) := isOpen_interior
  have he : hub = leaf r i :=
    added_closure (added_open.mpr open_hub) (interior_subset (hi.2.1 _ hx))
  cases he

theorem regular_hub (hd : Dense R) : IsRegularOpen ({hub} : Set (Leaves R)) := by
  have he : ({hub} : Set (Leaves R)) = grow ∅ := by
    ext x
    cases x <;> simp [grow]
  rw [he]
  refine regular_grow isOpen_empty fun V ho hv y hy ↦ ?_
  obtain ⟨z, hz⟩ := hd.inter_open_nonempty V ho ⟨y, hy⟩
  exact (hv hz).elim

theorem semiregular (hd : Dense R) (hr : RecoveryBasis R) : SemiregularSpace (Leaves R) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro (_ | y | ⟨r, i⟩) U hx hu
  · exact ⟨_, regular_hub hd, rfl, singleton_subset_iff.mpr hx⟩
  · obtain ⟨V, hv, ho, hy, hs⟩ := hr y _ hu.1 hx
    exact ⟨_, regular_grow ho hs, hy, grow_subset hu hx hv⟩
  exact ⟨_, regular_leaf r i, rfl, singleton_subset_iff.mpr hx⟩

theorem quasi_sober (hq : QuasiSober Y) : QuasiSober (Leaves R) := by
  constructor
  intro S hi hc
  by_cases h : (S ∩ added R).Nonempty
  · obtain ⟨x, hx, ha⟩ := h
    refine ⟨x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_⟩
    intro y hy
    refine mem_closure_iff.mpr fun U hu hyu ↦ ?_
    obtain ⟨z, _, hz, hz'⟩ :=
      hi.2 _ _ hu (added_open.mp ha) ⟨_, hy, hyu⟩ ⟨_, hx, rfl⟩
    exact ⟨z, hz, hz'⟩
  have hs : ∀ x ∈ S, ∃ y, old y = x := fun x hx ↦ not_forall_not.mp fun ha ↦ h ⟨x, hx, ha⟩
  have ho : IsIrreducible (old ⁻¹' S) := by
    obtain ⟨x, hx⟩ := hi.1
    obtain ⟨y, rfl⟩ := hs x hx
    refine ⟨⟨_, hx⟩, ?_⟩
    rintro U V hu hv ⟨u, hus, huu⟩ ⟨v, hvs, hvv⟩
    obtain ⟨x, hx, hxu, hxv⟩ := hi.2 _ _ (isOpen_grow hu) (isOpen_grow hv)
      ⟨old u, hus, huu⟩ ⟨old v, hvs, hvv⟩
    obtain ⟨y, rfl⟩ := hs _ hx
    exact ⟨y, hx, hxu, hxv⟩
  obtain ⟨x, hg⟩ := hq.sober ho (hc.preimage old_embedding.continuous)
  refine ⟨old x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hg.mem) hc) ?_⟩
  intro z hz
  obtain ⟨y, rfl⟩ := hs _ hz
  exact specializes_iff_mem_closure.mp
    ((hg.specializes_iff_mem.mpr hz).map old_embedding.continuous)

end Leaves

end

end TopologyByExample.CubeBeta.Layers
