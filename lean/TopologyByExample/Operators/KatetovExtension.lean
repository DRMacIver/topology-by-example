/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiHClosedProducts
public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Tactic.TypeStar

/-!
# The Katětov extension

Adjoin a point for each free maximal family of open sets with the finite
intersection property. We represent these families by the open traces of
ultrafilters containing every dense open set. The original space is open
and dense in a quasi-H-closed extension, Hausdorff when the original
space is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- A free maximal family of open sets with the finite intersection property.
Only its open members distinguish the point, regardless of the representative
ultrafilter. -/
@[ext] structure KatetovTrace (X : Type*) [TopologicalSpace X] where
  /-- The open sets of the trace. -/
  sets : Set (Set X)
  /-- A representative containing all dense open sets. -/
  supported : ∃ p : Ultrafilter X, (∀ U : Set X, IsOpen U → Dense U → U ∈ p) ∧
    ∀ U : Set X, U ∈ sets ↔ IsOpen U ∧ U ∈ p
  /-- At every point some open neighbourhood is missing from the trace. -/
  free : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ∉ sets

namespace KatetovTrace

variable {X : Type*} [TopologicalSpace X] (p : KatetovTrace X)

/-- An ultrafilter representing the trace. -/
def representative : Ultrafilter X := p.supported.choose

/-- Membership in the trace is membership in the representative plus openness. -/
theorem mem_iff {U : Set X} : U ∈ p.sets ↔ IsOpen U ∧ U ∈ p.representative :=
  p.supported.choose_spec.2 U

/-- If an open set is missing, its exterior belongs to the trace. -/
theorem exterior {U : Set X} (hu : IsOpen U) (hn : U ∉ p.sets) :
    (closure U)ᶜ ∈ p.sets := by
  have hd : Dense (frontier U)ᶜ := interior_eq_empty_iff_dense_compl.mp (by
    rw [← frontier_compl]
    exact interior_frontier hu.isClosed_compl)
  have hh : (frontier U)ᶜ ∈ p.representative :=
    p.supported.choose_spec.1 _ isClosed_frontier.isOpen_compl hd
  have hc : Uᶜ ∈ p.representative :=
    Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ hn (p.mem_iff.mpr ⟨hu, h⟩)
  exact p.mem_iff.mpr ⟨isClosed_closure.isOpen_compl,
    mem_of_superset (inter_mem hh hc) fun x hx h ↦ hx.1 ⟨h, fun hi ↦ hx.2 (interior_subset hi)⟩⟩

end KatetovTrace

/-- The Katětov extension, with the added points indexed by free open traces. -/
inductive KatetovExtension (X : Type*) [TopologicalSpace X]
  /-- A point of the original space. -/
  | base (x : X)
  /-- An added point. -/
  | added (p : KatetovTrace X)

namespace KatetovExtension

variable {X : Type*} [TopologicalSpace X]

instance : TopologicalSpace (KatetovExtension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ p, added p ∈ U → base ⁻¹' U ∈ p.sets
  isOpen_univ := ⟨isOpen_univ, fun p _ ↦ p.mem_iff.mpr ⟨isOpen_univ, univ_mem⟩⟩
  isOpen_inter U V hu hv := ⟨hu.1.inter hv.1, fun p h ↦
    p.mem_iff.mpr ⟨hu.1.inter hv.1, inter_mem (p.mem_iff.mp (hu.2 p h.1)).2
      (p.mem_iff.mp (hv.2 p h.2)).2⟩⟩
  isOpen_sUnion S h := by
    have ho : IsOpen (base ⁻¹' ⋃₀ S) := by
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    refine ⟨ho, fun p hp ↦ ?_⟩
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hp
    exact p.mem_iff.mpr ⟨ho, mem_of_superset (p.mem_iff.mp ((h U hu).2 p hx)).2
      (preimage_mono (subset_sUnion_of_mem hu))⟩

/-- The original space is an open subspace. -/
theorem embedding : IsOpenEmbedding (base : X → KatetovExtension X) := by
  have hi : Function.Injective (base : X → KatetovExtension X) := fun _ _ h ↦ base.inj h
  refine .of_continuous_injective_isOpenMap ⟨fun _ h ↦ h.1⟩ hi fun U hu ↦ ⟨?_, ?_⟩
  · rwa [hi.preimage_image]
  rintro p ⟨x, _, he⟩
  cases he

/-- Every nonempty open set meets the original space. -/
theorem trace_nonempty {U : Set (KatetovExtension X)} (hu : IsOpen U) (hn : U.Nonempty) :
    (base ⁻¹' U).Nonempty := by
  obtain ⟨x | p, hx⟩ := hn
  · exact ⟨x, hx⟩
  exact Filter.nonempty_of_mem (p.mem_iff.mp (hu.2 p hx)).2

/-- The original space is dense in the extension. -/
theorem dense : DenseRange (base : X → KatetovExtension X) := by
  intro y
  refine mem_closure_iff.mpr fun U hu hy ↦ ?_
  obtain ⟨x, hx⟩ := trace_nonempty hu ⟨y, hy⟩
  exact ⟨base x, hx, mem_range_self _⟩

/-- A neighbourhood of the added point containing no other added point. -/
theorem open_insert {p : KatetovTrace X} {U : Set X} (h : U ∈ p.sets) :
    IsOpen (insert (added p) (base '' U)) := by
  have he : base ⁻¹' insert (added p) (base '' U) = U := by ext; simp
  refine ⟨he.symm ▸ (p.mem_iff.mp h).1, fun q hq ↦ ?_⟩
  have : q = p := by simpa using hq
  rwa [this, he]

private theorem separate_base (x : X) (p : KatetovTrace X) :
    Disjoint (𝓝 (base x)) (𝓝 (added p)) := by
  obtain ⟨U, hu, hx, hn⟩ := p.free x
  refine Filter.disjoint_iff.mpr ⟨_, (embedding.isOpenMap _ hu).mem_nhds
    (mem_image_of_mem _ hx), _, (open_insert (p.exterior hu hn)).mem_nhds (mem_insert _ _), ?_⟩
  rw [Set.disjoint_left]
  rintro _ ⟨y, hy, rfl⟩ hp
  exact (show y ∉ closure U by simpa using hp) (subset_closure hy)

private theorem separate_added {p q : KatetovTrace X} (h : ¬ p.sets ⊆ q.sets) :
    Disjoint (𝓝 (added p)) (𝓝 (added q)) := by
  obtain ⟨U, hu, hn⟩ := not_subset.mp h
  have hv := q.exterior (p.mem_iff.mp hu).1 hn
  refine Filter.disjoint_iff.mpr ⟨_, (open_insert hu).mem_nhds (mem_insert _ _), _,
    (open_insert hv).mem_nhds (mem_insert _ _), ?_⟩
  rw [Set.disjoint_left]
  rintro (x | r) hx hy
  · exact (show x ∉ closure U by simpa using hy) (subset_closure (by simpa using hx))
  have hrp : r = p := by simpa using hx
  have hrq : r = q := by simpa using hy
  exact hn ((hrp.symm.trans hrq) ▸ hu)

instance [T2Space X] : T2Space (KatetovExtension X) := by
  refine t2Space_iff_disjoint_nhds.mpr ?_
  rintro (x | p) (y | q) h
  · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (show x ≠ y from
      fun he ↦ h (congrArg base he))
    exact Filter.disjoint_iff.mpr ⟨_, (embedding.isOpenMap _ hu).mem_nhds (mem_image_of_mem _ hx),
      _, (embedding.isOpenMap _ hv).mem_nhds (mem_image_of_mem _ hy),
      disjoint_image_of_injective embedding.injective hd⟩
  · exact separate_base x q
  · exact (separate_base y p).symm
  by_cases hs : p.sets ⊆ q.sets
  · exact (separate_added (p := q) (q := p) fun ht ↦
      h (congrArg added (KatetovTrace.ext (Subset.antisymm hs ht)))).symm
  exact separate_added hs

private theorem trace_ultrafilter (F : Ultrafilter (KatetovExtension X)) :
    ∃ G : Ultrafilter X, (∀ D : Set X, IsOpen D → Dense D → D ∈ G) ∧
      ∀ U : Set (KatetovExtension X), IsOpen U → U ∈ F → base ⁻¹' U ∈ G := by
  let L : Filter X := {
    sets := {A | ∃ U : Set (KatetovExtension X), IsOpen U ∧ U ∈ F ∧
      ∃ D : Set X, IsOpen D ∧ Dense D ∧ base ⁻¹' U ∩ D ⊆ A}
    univ_sets := ⟨univ, isOpen_univ, univ_mem, univ, isOpen_univ, dense_univ, subset_univ _⟩
    sets_of_superset := by
      rintro A B ⟨U, hu, hU, D, hd, hD, hs⟩ h
      exact ⟨U, hu, hU, D, hd, hD, hs.trans h⟩
    inter_sets := by
      rintro A B ⟨U, hu, hU, D, hd, hD, hs⟩ ⟨V, hv, hV, E, he, hE, ht⟩
      exact ⟨U ∩ V, hu.inter hv, inter_mem hU hV, D ∩ E, hd.inter he,
        hD.inter_of_isOpen_left hE hd, fun _ h ↦
          ⟨hs ⟨h.1.1, h.2.1⟩, ht ⟨h.1.2, h.2.2⟩⟩⟩ }
  have : NeBot L := by
    apply forall_mem_nonempty_iff_neBot.mp
    rintro A ⟨U, hu, hU, D, _, hD, hs⟩
    exact (hD.inter_open_nonempty _ hu.1
      (trace_nonempty hu (Filter.nonempty_of_mem hU))).mono hs
  refine ⟨Ultrafilter.of L, fun D hd hD ↦ Ultrafilter.of_le L ?_,
    fun U hu hU ↦ Ultrafilter.of_le L ?_⟩
  · exact ⟨univ, isOpen_univ, univ_mem, D, hd, hD, inter_subset_right⟩
  exact ⟨U, hu, hU, univ, isOpen_univ, dense_univ, inter_subset_left⟩

/-- Every ultrafilter on the extension has a point whose open
neighbourhoods have their closures in the ultrafilter. -/
theorem quasiHClosed : QuasiHClosedSpace (KatetovExtension X) := by
  refine QuasiHClosedSpace.iff_ultrafilter.mpr fun F ↦ ?_
  obtain ⟨G, hd, ht⟩ := trace_ultrafilter F
  have hp : ∃ y : KatetovExtension X, ∀ U : Set (KatetovExtension X),
      IsOpen U → y ∈ U → base ⁻¹' U ∈ G := by
    by_cases h : ∃ x : X, ∀ V : Set X, IsOpen V → x ∈ V → V ∈ G
    · obtain ⟨x, hx⟩ := h
      exact ⟨base x, fun _ hu hy ↦ hx _ hu.1 hy⟩
    push Not at h
    let p : KatetovTrace X := {
      sets := {V | IsOpen V ∧ V ∈ G}
      supported := ⟨G, hd, fun _ ↦ Iff.rfl⟩
      free := fun x ↦ by
        obtain ⟨V, hv, hx, hn⟩ := h x
        exact ⟨V, hv, hx, fun hh ↦ hn hh.2⟩ }
    exact ⟨added p, fun U hu hy ↦ ((hu.2 p hy) : IsOpen (base ⁻¹' U) ∧ base ⁻¹' U ∈ G).2⟩
  obtain ⟨y, hy⟩ := hp
  refine ⟨y, fun U hu hU ↦ ?_⟩
  by_contra hn
  have hm := ht _ isClosed_closure.isOpen_compl (Ultrafilter.compl_mem_iff_notMem.mpr hn)
  obtain ⟨x, hx, hc⟩ := Filter.nonempty_of_mem (inter_mem (hy U hu hU) hm)
  exact hc (subset_closure hx)

/-- The Katětov extension of a Hausdorff space is H-closed. -/
theorem hClosed [T2Space X] : HClosedSpace (KatetovExtension X) :=
  ⟨inferInstance, quasiHClosed⟩

/-- The extension is Hausdorff precisely when the original space is. -/
theorem t2_iff : T2Space (KatetovExtension X) ↔ T2Space X :=
  ⟨fun _ ↦ embedding.isEmbedding.t2Space, fun _ ↦ inferInstance⟩

/-- Every point has an open neighbourhood meeting the added set in at
most that point. -/
theorem open_insert_range (y : KatetovExtension X) : IsOpen (insert y (range base)) := by
  cases y with
  | base x =>
    rw [insert_eq_of_mem (mem_range_self x)]
    exact embedding.isOpen_range
  | added p =>
    rw [← image_univ]
    exact open_insert (p.mem_iff.mpr ⟨isOpen_univ, univ_mem⟩)

/-- The remainder is discrete. -/
theorem discrete_remainder : IsDiscrete (range (base : X → KatetovExtension X))ᶜ := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
    ⟨_, open_insert_range y, ?_⟩
  ext z
  simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff] at *
  grind

/-- The remainder is closed and discrete. -/
theorem closed_discrete_remainder :
    IsClosed (range (base : X → KatetovExtension X))ᶜ ∧
      IsDiscrete (range (base : X → KatetovExtension X))ᶜ :=
  ⟨embedding.isOpen_range.isClosed_compl, discrete_remainder⟩

/-- No points are added to the empty space. -/
theorem empty_iff : IsEmpty (KatetovExtension X) ↔ IsEmpty X := by
  refine ⟨fun h ↦ ⟨fun x ↦ h.false (base x)⟩, fun h ↦ ⟨fun y ↦ ?_⟩⟩
  obtain ⟨x, _⟩ := trace_nonempty isOpen_univ ⟨y, trivial⟩
  exact h.false x

/-- Nondegeneracy is preserved and reflected by the extension. -/
theorem nontrivial_iff : Nontrivial (KatetovExtension X) ↔ Nontrivial X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ embedding.injective.nontrivial⟩
  by_contra! hs
  have ht : T2Space X := ⟨fun x y h ↦ (h (Subsingleton.elim x y)).elim⟩
  have hr : (range (base : X → KatetovExtension X)).Subsingleton := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
    exact congrArg base (Subsingleton.elim x y)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (KatetovExtension X)
  exact hxy (hr (hr.isClosed.closure_eq ▸ dense x) (hr.isClosed.closure_eq ▸ dense y))

/-- A common closure point of the original open traces remains a common
closure point in the extension. -/
theorem superconnected [SuperconnectedSpace X] : SuperconnectedSpace (KatetovExtension X) := by
  constructor
  intro S hfin hn ho
  have := hfin.to_subtype
  have := hn.to_subtype
  obtain ⟨x, hx⟩ := SuperconnectedSpace.elim (fun i : S ↦ base ⁻¹' i.val)
    (fun i ↦ (ho i.val i.property).1.1)
    (fun i ↦ trace_nonempty (ho i.val i.property).1 (ho i.val i.property).2)
  exact ⟨base x, fun s h ↦ closure_minimal (preimage_mono subset_closure)
    (isClosed_closure.preimage embedding.continuous) (hx ⟨s, h⟩)⟩

/-- The two-set closure intersection condition passes to the extension. -/
theorem antiUrysohn [AntiUrysohnSpace X] : AntiUrysohnSpace (KatetovExtension X) := by
  constructor
  intro U V hu hn hv hm
  obtain ⟨x, hx, hy⟩ := AntiUrysohnSpace.meet _ _ hu.1 (trace_nonempty hu hn)
    hv.1 (trace_nonempty hv hm)
  exact ⟨base x, closure_minimal (preimage_mono subset_closure)
    (isClosed_closure.preimage embedding.continuous) hx, closure_minimal
    (preimage_mono subset_closure) (isClosed_closure.preimage embedding.continuous) hy⟩

end KatetovExtension

end TopologyByExample
