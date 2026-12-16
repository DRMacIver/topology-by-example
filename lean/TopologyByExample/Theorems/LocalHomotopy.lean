/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
import Mathlib.Topology.Subpath
public import Mathlib.Topology.Homotopy.LocallyContractible
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.General.Bundle14


/-!
# Local homotopy conditions

Separate bases of open neighbourhoods from the existence of a single neighbourhood.
The relative conditions concern the inclusion in a larger neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A neighbourhood at every point satisfying a given condition. -/
def Around (p : Set X → Prop) : Prop :=
  ∀ x : X, ∃ s ∈ 𝓝 x, p s

/-- A basis of open neighbourhoods satisfying a given condition. -/
def Basis (p : Set X → Prop) : Prop :=
  ∀ x : X, ∀ u ∈ 𝓝 x, ∃ s ∈ 𝓝 x, IsOpen s ∧ s ⊆ u ∧ p s

private theorem around_map {p : Set X → Prop} {q : Set Y → Prop} (e : X ≃ₜ Y)
    (he : ∀ s, p s → q (e '' s)) (h : Around p) : Around q := by
  intro y
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨s, hs, hp⟩ := h x
  exact ⟨_, e.isOpenMap.image_mem_nhds hs, he s hp⟩

private theorem basis_map {p : Set X → Prop} {q : Set Y → Prop} (e : X ≃ₜ Y)
    (he : ∀ s, p s → q (e '' s)) (h : Basis p) : Basis q := by
  intro y u hu
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨s, hs, ho, hsu, hp⟩ := h x _ (e.continuous.continuousAt.preimage_mem_nhds hu)
  exact ⟨_, e.isOpenMap.image_mem_nhds hs, e.isOpenMap _ ho, image_subset_iff.mpr hsu, he s hp⟩

private theorem Basis.around {p : Set X → Prop} (h : Basis p) : Around p := by
  intro x
  obtain ⟨s, hs, -, -, hp⟩ := h x univ Filter.univ_mem
  exact ⟨s, hs, hp⟩

variable (X) in
/-- A basis of open contractible sets. -/
def LocalContractible : Prop := Basis (fun s : Set X ↦ ContractibleSpace s)

variable (X) in
/-- One contractible neighbourhood at each point. -/
def WeakLocalContractible : Prop := Around (fun s : Set X ↦ ContractibleSpace s)

variable (X) in
/-- A basis of open simply connected sets. -/
def LocalSimple : Prop := Basis (fun s : Set X ↦ SimplyConnectedSpace s)

variable (X) in
/-- One simply connected neighbourhood at each point. -/
def WeakLocalSimple : Prop := Around (fun s : Set X ↦ SimplyConnectedSpace s)

variable (X) in
/-- Every point has a path connected neighbourhood. -/
def OpenPathComponents : Prop := Around (X := X) IsPathConnected

variable (X) in
/-- Every point has a connected neighbourhood. -/
def OpenComponents : Prop := Around (X := X) IsConnected

/-- Transport along homeomorphisms. -/
theorem LocalContractible.congr (e : X ≃ₜ Y) : LocalContractible X ↔ LocalContractible Y :=
  ⟨basis_map e (fun s h ↦ (e.image s).contractibleSpace_iff.mp h),
    basis_map e.symm (fun s h ↦ (e.symm.image s).contractibleSpace_iff.mp h)⟩

/-- Transport along homeomorphisms. -/
theorem WeakLocalContractible.congr (e : X ≃ₜ Y) :
    WeakLocalContractible X ↔ WeakLocalContractible Y :=
  ⟨around_map e (fun s h ↦ (e.image s).contractibleSpace_iff.mp h),
    around_map e.symm (fun s h ↦ (e.symm.image s).contractibleSpace_iff.mp h)⟩

/-- Transport along homeomorphisms. -/
theorem LocalSimple.congr (e : X ≃ₜ Y) : LocalSimple X ↔ LocalSimple Y :=
  ⟨basis_map e (fun s h ↦ (e.image s).toHomotopyEquiv.simplyConnectedSpace_iff.mp h),
    basis_map e.symm (fun s h ↦ (e.symm.image s).toHomotopyEquiv.simplyConnectedSpace_iff.mp h)⟩

/-- Transport along homeomorphisms. -/
theorem WeakLocalSimple.congr (e : X ≃ₜ Y) : WeakLocalSimple X ↔ WeakLocalSimple Y :=
  ⟨around_map e (fun s h ↦ (e.image s).toHomotopyEquiv.simplyConnectedSpace_iff.mp h),
    around_map e.symm (fun s h ↦ (e.symm.image s).toHomotopyEquiv.simplyConnectedSpace_iff.mp h)⟩

/-- Transport along homeomorphisms. -/
theorem OpenPathComponents.congr (e : X ≃ₜ Y) : OpenPathComponents X ↔ OpenPathComponents Y :=
  ⟨around_map e (fun _ h ↦ h.image e.continuous),
    around_map e.symm (fun _ h ↦ h.image e.symm.continuous)⟩

/-- Transport along homeomorphisms. -/
theorem OpenComponents.congr (e : X ≃ₜ Y) : OpenComponents X ↔ OpenComponents Y :=
  ⟨around_map e (fun _ h ↦ h.image _ e.continuous.continuousOn),
    around_map e.symm (fun _ h ↦ h.image _ e.symm.continuous.continuousOn)⟩

variable (X) in
/-- The inclusion of some neighbourhood contracts in the whole space. -/
def SemiContractible : Prop :=
  Around (fun s : Set X ↦ (⟨Subtype.val, continuous_subtypeVal⟩ : C(s, X)).Nullhomotopic)

private theorem semi_map (e : X ≃ₜ Y) (h : SemiContractible X) : SemiContractible Y := by
  refine around_map e (fun s hs ↦ ?_) h
  have hh := (hs.comp_right e.toContinuousMap).comp_left (e.image s).symm.toContinuousMap
  convert! hh using 1
  ext y
  exact (congrArg Subtype.val ((e.image s).apply_symm_apply y)).symm

/-- Semilocal contractibility is invariant. -/
theorem SemiContractible.congr (e : X ≃ₜ Y) : SemiContractible X ↔ SemiContractible Y :=
  ⟨semi_map e, semi_map e.symm⟩

private theorem lc_map (e : X ≃ₜ Y) (h : LocallyContractibleSpace X) :
    LocallyContractibleSpace Y := by
  intro y u hu
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨s, hs, hn, hc⟩ := h x _ (e.continuous.continuousAt.preimage_mem_nhds hu)
  refine ⟨_, image_subset_iff.mpr hs, e.isOpenMap.image_mem_nhds hn, ?_⟩
  let g : C(↥(e ⁻¹' u), u) := ⟨fun z ↦ ⟨e z, z.property⟩, by fun_prop⟩
  convert! (hc.comp_right g).comp_left (e.image s).symm.toContinuousMap using 1
  ext y
  exact (congrArg Subtype.val ((e.image s).apply_symm_apply y)).symm

/-- Transport the relative contraction condition. -/
theorem lc_iff (e : X ≃ₜ Y) : LocallyContractibleSpace X ↔ LocallyContractibleSpace Y :=
  ⟨lc_map e, lc_map e.symm⟩

/-- Contractibility supplies a neighbourhood at every point. -/
theorem weak_of_contractible [ContractibleSpace X] : WeakLocalContractible X :=
  fun _ ↦ ⟨univ, Filter.univ_mem, (Homeomorph.Set.univ X).contractibleSpace⟩

/-- A basis gives the weak condition. -/
theorem weak_of_local (h : LocalContractible X) : WeakLocalContractible X :=
  Basis.around h

/-- Contractible neighbourhoods give null-homotopic inclusions. -/
theorem lc_of_local (h : LocalContractible X) : LocallyContractibleSpace X := by
  intro x u hu
  obtain ⟨s, hs, -, hsu, hc⟩ := h x u hu
  exact ⟨s, hsu, hs, (id_nullhomotopic s).comp_right (ContinuousMap.inclusion hsu)⟩

/-- The whole space can serve as target neighbourhood. -/
theorem semi_of_lc (h : LocallyContractibleSpace X) : SemiContractible X := by
  intro x
  obtain ⟨s, _hsub, hn, hc⟩ := h x univ Filter.univ_mem
  exact ⟨s, hn, hc.comp_right (Homeomorph.Set.univ X).toContinuousMap⟩

/-- A neighbourhood can be contracted in itself. -/
theorem semi_of_weak (h : WeakLocalContractible X) : SemiContractible X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h x
  exact ⟨s, hs, (id_nullhomotopic s).comp_right ⟨Subtype.val, continuous_subtypeVal⟩⟩

/-- Contractible open sets are simply connected. -/
theorem simple_of_local (h : LocalContractible X) : LocalSimple X := by
  intro x u hu
  obtain ⟨s, hs, ho, hsu, hc⟩ := h x u hu
  exact ⟨s, hs, ho, hsu, inferInstanceAs (SimplyConnectedSpace s)⟩

/-- Contractible neighbourhoods are simply connected. -/
theorem simple_of_weak (h : WeakLocalContractible X) : WeakLocalSimple X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h x
  exact ⟨s, hs, inferInstanceAs (SimplyConnectedSpace s)⟩

/-- The whole space serves as a neighbourhood. -/
theorem weak_of_simple [SimplyConnectedSpace X] : WeakLocalSimple X :=
  fun _ ↦ ⟨univ, Filter.univ_mem,
    (Homeomorph.Set.univ X).toHomotopyEquiv.simplyConnectedSpace_iff.mpr ‹_›⟩

/-- A basis supplies the weak condition. -/
theorem weak_of_localSimple (h : LocalSimple X) : WeakLocalSimple X := Basis.around h

/-- A simply connected neighbourhood is path connected. -/
theorem paths_of_weak (h : WeakLocalSimple X) : OpenPathComponents X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h x
  exact ⟨s, hs, isPathConnected_iff_pathConnectedSpace.mpr inferInstance⟩

/-- Path connected neighbourhoods are connected. -/
theorem components_of_paths (h : OpenPathComponents X) : OpenComponents X := by
  intro x
  obtain ⟨s, hs, hp⟩ := h x
  exact ⟨s, hs, hp.isConnected⟩

/-- Local path connectedness supplies a path connected neighbourhood. -/
theorem paths_of_local [LocallyPathConnectedSpace X] : OpenPathComponents X :=
  fun x ↦ (path_connected_basis x).ex_mem

/-- Local connectedness supplies a connected neighbourhood. -/
theorem components_of_local [LocallyConnectedSpace X] : OpenComponents X :=
  fun x ↦ ⟨_, isOpen_connectedComponent.mem_nhds (mem_connectedComponent (x := x)),
    isConnected_connectedComponent⟩

/-- A connected space is a neighbourhood of each point. -/
theorem components_of_connected [PreconnectedSpace X] : OpenComponents X := by
  intro x
  let : Nonempty X := ⟨x⟩
  exact ⟨univ, Filter.univ_mem, ⟨⟨x, mem_univ _⟩, isPreconnected_univ⟩⟩

/-- A path connected space is a neighbourhood of each point. -/
theorem paths_of_connected [PathPreconnectedSpace X] : OpenPathComponents X := by
  intro x
  let : Nonempty X := ⟨x⟩
  exact ⟨univ, Filter.univ_mem,
    pathConnectedSpace_iff_univ.mp PathPreconnectedSpace.pathConnectedSpace⟩

variable (X) in
/-- Sufficiently small based loops contract in the ambient space. -/
def SemiSimple : Prop :=
  ∀ x : X, ∃ s ∈ 𝓝 x, ∀ p : Path x x, (∀ t, p t ∈ s) → p.Homotopic (Path.refl x)

private theorem loop_map {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {a : A} {b : B} (p : Path a a) (q : Path b b) (f : C(A, B)) (hf : b = f a)
    (hp : p.Homotopic (Path.refl a)) (he : ∀ t, q t = f (p t)) :
    q.Homotopic (Path.refl b) := by
  subst b
  have eq : q = p.map f.continuous := Path.ext (funext he)
  rw [eq]
  exact hp.map f

private theorem semiSimple_map (e : X ≃ₜ Y) (h : SemiSimple X) : SemiSimple Y := by
  intro y
  obtain ⟨s, hs, hc⟩ := h (e.symm y)
  refine ⟨_, e.symm.continuous.continuousAt.preimage_mem_nhds hs, fun p hp ↦ ?_⟩
  exact loop_map _ _ e.toContinuousMap (e.apply_symm_apply y).symm
    (hc (p.map e.symm.continuous) hp) (fun t ↦ (e.apply_symm_apply (p t)).symm)

/-- Transport the based-loop condition. -/
theorem SemiSimple.congr (e : X ≃ₜ Y) : SemiSimple X ↔ SemiSimple Y :=
  ⟨semiSimple_map e, semiSimple_map e.symm⟩

private def liftLoop {x : X} (p : Path x x) {s : Set X} (hx : x ∈ s) (hp : ∀ t, p t ∈ s) :
    Path (⟨x, hx⟩ : s) ⟨x, hx⟩ where
  toFun t := ⟨p t, hp t⟩
  continuous_toFun := p.continuous.subtype_mk _
  source' := Subtype.ext p.source
  target' := Subtype.ext p.target

/-- Loops contract inside a simply connected neighbourhood. -/
theorem semiSimple_of_weak (h : WeakLocalSimple X) : SemiSimple X := by
  intro x
  obtain ⟨s, hs, hc⟩ := h x
  refine ⟨s, hs, fun p hp ↦ ?_⟩
  let q := liftLoop p (mem_of_mem_nhds hs) hp
  exact loop_map q p ⟨Subtype.val, continuous_subtypeVal⟩ rfl
    (SimplyConnectedSpace.paths_homotopic _ _) (fun _ ↦ rfl)

/-- In a totally path disconnected space every loop is constant. -/
theorem semiSimple_of_disconnected [TotallyPathDisconnectedSpace X] : SemiSimple X := by
  intro x
  refine ⟨univ, Filter.univ_mem, fun p _ ↦ ?_⟩
  have he : p = Path.refl x := by
    apply Path.ext
    funext t
    exact TotallyPathDisconnectedSpace.eq_of_joined _ _
      (show Joined (p t) x by
        simpa using (show Joined (p t) (p 0) from ⟨p.subpath t 0⟩))
  rw [he]

variable (X) in
/-- Maps from every nonnegative-dimensional sphere contract, and a point exists. -/
def WeakContractible : Prop :=
  Nonempty X ∧ ∀ n : ℕ, ∀ f : C(Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1, X),
    f.Nullhomotopic

private theorem weak_map (e : X ≃ₜ Y) (h : WeakContractible X) : WeakContractible Y := by
  refine ⟨h.1.map e, fun n f ↦ ?_⟩
  convert! (h.2 n (e.symm.toContinuousMap.comp f)).comp_right e.toContinuousMap using 1
  ext x
  exact (e.apply_symm_apply _).symm

/-- Weak contractibility is invariant. -/
theorem WeakContractible.congr (e : X ≃ₜ Y) : WeakContractible X ↔ WeakContractible Y :=
  ⟨weak_map e, weak_map e.symm⟩

/-- Postcompose each sphere map with the contraction. -/
theorem weakContractible_of_contractible [ContractibleSpace X] : WeakContractible X :=
  ⟨inferInstance, fun _ f ↦ (id_nullhomotopic X).comp_left f⟩

/-- The map identifies the homotopy classes of all paths with common endpoints. -/
def KillsLoops (f : C(X, Y)) : Prop :=
  ∀ ⦃x y : X⦄ (p q : Path x y), (p.map f.continuous).Homotopic (q.map f.continuous)

private theorem KillsLoops.comp {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : C(X, Y)} (hf : KillsLoops f) (g : C(A, X)) (k : C(Y, B)) :
    KillsLoops (k.comp (f.comp g)) :=
  fun _ _ p q ↦ (hf (p.map g.continuous) (q.map g.continuous)).map k

variable (X) in
/-- Arbitrarily small path connected neighbourhoods with trivial maps on loops. -/
def LCOne : Prop :=
  ∀ x : X, ∀ u ∈ 𝓝 x, ∃ (s : Set X) (hsu : s ⊆ u), s ∈ 𝓝 x ∧ IsPathConnected s ∧
    KillsLoops (ContinuousMap.inclusion hsu)

private theorem lcOne_map (e : X ≃ₜ Y) (h : LCOne X) : LCOne Y := by
  intro y u hu
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨s, hsu, hn, hp, hc⟩ := h x _ (e.continuous.continuousAt.preimage_mem_nhds hu)
  refine ⟨_, image_subset_iff.mpr hsu, e.isOpenMap.image_mem_nhds hn, hp.image e.continuous, ?_⟩
  let g : C(↥(e ⁻¹' u), u) := ⟨fun z ↦ ⟨e z, z.property⟩, by fun_prop⟩
  convert! hc.comp (e.image s).symm.toContinuousMap g using 1
  ext y
  exact (congrArg Subtype.val ((e.image s).apply_symm_apply y)).symm

/-- Transport the relative loop condition. -/
theorem LCOne.congr (e : X ≃ₜ Y) : LCOne X ↔ LCOne Y :=
  ⟨lcOne_map e, lcOne_map e.symm⟩

/-- A simply connected open set supplies the required relative condition. -/
theorem one_of_simple (h : LocalSimple X) : LCOne X := by
  intro x u hu
  obtain ⟨s, hs, _, hsu, hc⟩ := h x u hu
  exact ⟨s, hsu, hs, isPathConnected_iff_pathConnectedSpace.mpr inferInstance,
    fun _ _ p q ↦ (SimplyConnectedSpace.paths_homotopic p q).map (ContinuousMap.inclusion hsu)⟩

/-- Forget the loop condition. -/
theorem local_of_one (h : LCOne X) : LocallyPathConnectedSpace X := by
  constructor
  intro x
  rw [Filter.hasBasis_self]
  intro u hu
  obtain ⟨s, hsu, hn, hp, _⟩ := h x u hu
  exact ⟨s, hn, hp, hsu⟩

/-- Use the ambient space as the larger neighbourhood. -/
theorem semiSimple_of_one (h : LCOne X) : SemiSimple X := by
  intro x
  obtain ⟨s, hsu, hn, _, hc⟩ := h x univ Filter.univ_mem
  refine ⟨s, hn, fun p hp ↦ ?_⟩
  let q := liftLoop p (mem_of_mem_nhds hn) hp
  exact loop_map _ p (Homeomorph.Set.univ X).toContinuousMap rfl
    (hc q (Path.refl _)) (fun _ ↦ rfl)

/-- Connected neighbourhoods at each point are equivalent to openness of components. -/
theorem components_iff : OpenComponents X ↔ ∀ x : X, IsOpen (connectedComponent x) := by
  constructor
  · intro h x
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    obtain ⟨s, hs, hc⟩ := h y
    rw [connectedComponent_eq hy]
    exact Filter.mem_of_superset hs (hc.subset_connectedComponent (mem_of_mem_nhds hs))
  · exact fun h x ↦ ⟨_, (h x).mem_nhds mem_connectedComponent, isConnected_connectedComponent⟩

/-- Path connected neighbourhoods at each point are equivalent to openness of path components. -/
theorem paths_iff : OpenPathComponents X ↔ ∀ x : X, IsOpen (pathComponent x) := by
  constructor
  · intro h x
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    obtain ⟨s, hs, hc⟩ := h y
    exact Filter.mem_of_superset hs fun _ hz ↦
      Joined.trans hy (hc.subset_pathComponent (mem_of_mem_nhds hs) hz)
  · exact fun h x ↦ ⟨_, (h x).mem_nhds (mem_pathComponent_self _),
      isPathConnected_pathComponent⟩

/-- Each nonconstant loop in an almost discrete space lies in the contractible
subspace of points specializing to the exceptional point. -/
theorem semiSimple_of_almost [h : AlmostDiscreteSpace X] : SemiSimple X := by
  obtain ⟨z, _, hz⟩ := h.exists_not_isOpen_singleton
  intro x
  refine ⟨univ, Filter.univ_mem, fun p _ ↦ ?_⟩
  by_cases he : p = Path.refl x
  · rw [he]
  let s := {a : X | a ⤳ z}
  have hp : ∀ t, p t ∈ s := by
    intro t
    by_contra hn
    have hne : p t ≠ z := fun htz ↦ hn (show p t ⤳ z by rw [htz])
    have hc : IsClosed {p t} := by
      refine isClosed_of_closure_subset fun y hy ↦ ?_
      by_cases hyz : y = z
      · subst y
        exact (hn (specializes_iff_mem_closure.mpr hy)).elim
      exact (mem_singleton_iff.mp
        ((specializes_iff_mem_closure.mpr hy).mem_open (hz y hyz) rfl)).symm
    have hi : IsClopen {p t} := ⟨hc, hz _ hne⟩
    have hr := (isPreconnected_range p.continuous).subset_isClopen hi
      ⟨p t, mem_range_self _, rfl⟩
    apply he
    apply Path.ext
    funext u
    exact (mem_singleton_iff.mp (hr (mem_range_self u))).trans
      ((mem_singleton_iff.mp (hr ⟨0, p.source⟩)).symm)
  have : HasFocalPoint s :=
    ⟨⟨⟨z, specializes_refl _⟩, fun a ↦ (subtype_specializes_iff _ _).mpr a.property⟩⟩
  have : ContractibleSpace s := HasFocalPoint.contractible
  have hx : x ∈ s := p.source ▸ hp 0
  exact loop_map (liftLoop p hx hp) p ⟨Subtype.val, continuous_subtypeVal⟩ rfl
    (SimplyConnectedSpace.paths_homotopic _ _) (fun _ ↦ rfl)

end TopologyByExample.LocalHomotopy
