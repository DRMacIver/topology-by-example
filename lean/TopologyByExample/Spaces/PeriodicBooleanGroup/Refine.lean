/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.TotallySeparatedInversion

/-!
# Refinement by deletion of sets with finite projection

Let a zero-dimensional space carry a map to an abelian group such that the
displacements of each homeomorphism project to a finite set. Allow deletion of
sets with finite projection from open sets. If a fibre of the projection is
dense but no nonempty open set has finite projection, the refinement is
nonregular and has exactly the same homeomorphisms as before.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
namespace TopologyByExample.PeriodicBooleanRefine

open HomeoGroups

variable {G D : Type} [TopologicalSpace G] [AddCommGroup D]

/-- A projection with a dense fibre and a dense set remaining after finite
deletions of fibres. -/
public structure Frame (G D : Type) [TopologicalSpace G] [AddCommGroup D] where
  /-- The projection. -/
  π : G → D
  /-- A dense set in the refined topology. -/
  core : Set G
  /-- The core meets every open set outside any finitely many fibres. -/
  avoid : ∀ U : Set G, IsOpen U → U.Nonempty → ∀ E : Set D, E.Finite →
    ∃ x ∈ U, x ∈ core ∧ π x ∉ E
  /-- A dense fibre. -/
  fibre : Dense {x | π x = 0}
  /-- Every homeomorphism has finite displacement range after projection. -/
  disp : ∀ f : G ≃ₜ G, (range fun x ↦ π (f x) - π x).Finite

private def Small (b : Frame G D) (P : Set G) : Prop := (b.π '' P).Finite

variable {b : Frame G D} {P Q : Set G}

private theorem Small.mono (hp : Small b P) (hs : Q ⊆ P) : Small b Q :=
  Set.Finite.subset hp (image_mono hs)

private theorem Small.union (hp : Small b P) (hq : Small b Q) : Small b (P ∪ Q) := by
  unfold Small at *
  rw [image_union]
  exact hp.union hq

private theorem small_empty : Small b ∅ := by simp [Small]

private theorem Small.image (hp : Small b P) (e : G ≃ₜ G) : Small b (e '' P) := by
  unfold Small at *
  refine ((hp.prod (b.disp e)).image (fun z ↦ z.1 + z.2)).subset ?_
  rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
  exact ⟨(b.π x, b.π (e x) - b.π x), ⟨mem_image_of_mem _ hx, mem_range_self _⟩,
    add_sub_cancel _ _⟩

private theorem Small.not_open (hp : Small b P) (ho : IsOpen P) (hn : P.Nonempty) : False := by
  obtain ⟨x, hx, _, h⟩ := b.avoid P ho hn _ hp
  exact h (mem_image_of_mem _ hx)

private structure X (b : Frame G D) where
  val : G

private abbrev up (b : Frame G D) : G → X b := X.mk

private theorem val_inj : Injective (X.val (b := b)) := by
  rintro ⟨x⟩ ⟨y⟩ h
  exact congrArg (up b) h

private instance : TopologicalSpace (X b) where
  IsOpen U := ∀ x : X b, x ∈ U → ∃ V : Set G, IsOpen V ∧ x.val ∈ V ∧
    Small b (V \ (up b ⁻¹' U))
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, by simpa using (small_empty (b := b))⟩
  isOpen_inter U W hU hW x hx := by
    obtain ⟨V, hv, hxv, hs⟩ := hU x hx.1
    obtain ⟨Y, hy, hxy, ht⟩ := hW x hx.2
    refine ⟨V ∩ Y, hv.inter hy, ⟨hxv, hxy⟩, (hs.union ht).mono ?_⟩
    intro y h
    by_cases he : up b y ∈ U
    · exact .inr ⟨h.1.2, fun h' ↦ h.2 ⟨he, h'⟩⟩
    exact .inl ⟨h.1.1, he⟩
  isOpen_sUnion T hT x hx := by
    obtain ⟨U, hu, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hxv, hs⟩ := hT U hu x hxU
    exact ⟨V, hv, hxv, hs.mono (sdiff_subset_sdiff_right
      (preimage_mono (subset_sUnion_of_mem hu)))⟩

private theorem local_open {U : Set (X b)} (hu : IsOpen U) (x : X b) (hx : x ∈ U) :
    ∃ V : Set G, IsOpen V ∧ x.val ∈ V ∧ Small b (V \ (up b ⁻¹' U)) := hu x hx

private theorem cont : Continuous (X.val (b := b)) := by
  refine continuous_def.mpr fun V hv x hx ↦ ⟨V, hv, hx, ?_⟩
  exact small_empty.mono (fun _ h ↦ h.2 h.1)

private instance [T2Space G] : T2Space (X b) := T2Space.of_injective_continuous val_inj cont

private instance [TotallySeparatedSpace G] : TotallySeparatedSpace (X b) := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hne
  obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated (val_inj.ne hne)
  exact ⟨X.val ⁻¹' U, hu.preimage cont, hx, hy⟩

private theorem Small.closed (hp : Small b P) : IsClosed (X.val ⁻¹' P : Set (X b)) := by
  refine isOpen_compl_iff.mp fun x _ ↦ ⟨univ, isOpen_univ, trivial, hp.mono ?_⟩
  exact fun _ h ↦ not_not.mp h.2

private theorem local_dense {U : Set (X b)} (hu : IsOpen U) (x : X b) (hx : x ∈ U) :
    ∃ V : Set G, IsOpen V ∧ x.val ∈ V ∧ X.val ⁻¹' V ⊆ closure U := by
  obtain ⟨V, hv, hxv, hs⟩ := local_open hu x hx
  refine ⟨V, hv, hxv, fun y hy ↦ mem_closure_iff.mpr fun W hw hyw ↦ ?_⟩
  obtain ⟨Y, hY, hyY, ht⟩ := local_open hw y hyw
  by_contra h
  refine (hs.union ht).mono (Q := V ∩ Y) ?_ |>.not_open (hv.inter hY) ⟨y.val, hy, hyY⟩
  intro z hz
  by_cases he : up b z ∈ U
  · exact .inr ⟨hz.2, fun hh ↦ h ⟨up b z, hh, he⟩⟩
  exact .inl ⟨hz.1, he⟩

private theorem base_cont [ZeroDimensionalSpace G] (e : X b ≃ₜ X b) :
    Continuous (X.val ∘ e ∘ up b) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨C, hc, hxc, hsub⟩ := exists_isClopen_mem_of_isOpen hu hx
  have hk : IsClopen ((X.val ∘ e) ⁻¹' C) := hc.preimage (cont.comp e.continuous)
  obtain ⟨V, hv, hxv, hs⟩ := local_dense hk.2 (up b x) hxc
  rw [hk.1.closure_eq] at hs
  exact mem_of_superset (hv.mem_nhds hxv) fun y hy ↦ hsub (@hs (up b y) hy)

private def base [ZeroDimensionalSpace G] (e : X b ≃ₜ X b) : G ≃ₜ G where
  toFun := X.val ∘ e ∘ up b
  invFun := X.val ∘ e.symm ∘ up b
  left_inv x := congrArg X.val (e.symm_apply_apply (up b x))
  right_inv x := congrArg X.val (e.apply_symm_apply (up b x))
  continuous_toFun := base_cont e
  continuous_invFun := base_cont e.symm

private theorem refine_cont (b : Frame G D) (e : G ≃ₜ G) :
    Continuous (up b ∘ e ∘ X.val (b := b)) := by
  refine continuous_def.mpr fun U hu x hx ↦ ?_
  obtain ⟨V, hv, hxv, hs⟩ := local_open hu _ hx
  refine ⟨e ⁻¹' V, hv.preimage e.continuous, hxv, (hs.image e.symm).mono ?_⟩
  exact fun y hy ↦ ⟨e y, ⟨hy.1, hy.2⟩, e.symm_apply_apply _⟩

private def refineHomeo (b : Frame G D) (e : G ≃ₜ G) : X b ≃ₜ X b where
  toFun := up b ∘ e ∘ X.val
  invFun := up b ∘ e.symm ∘ X.val
  left_inv x := congrArg (up b) (e.symm_apply_apply x.val)
  right_inv x := congrArg (up b) (e.apply_symm_apply x.val)
  continuous_toFun := refine_cont b e
  continuous_invFun := refine_cont b e.symm

private instance [Uncountable G] : Uncountable (X b) :=
  Injective.uncountable (f := up b) fun _ _ h ↦ congrArg X.val h

private instance [HomogeneousSpace G] : HomogeneousSpace (X b) where
  out x y := by
    obtain ⟨e, he⟩ := HomogeneousSpace.out x.val y.val
    exact ⟨refineHomeo b e, congrArg (up b) he⟩

private theorem not_regular [Nonempty G] : ¬ RegularSpace (X b) := by
  intro _
  have hc : Continuous (up b) := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨C, hc, hC, hs⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
    obtain ⟨V, hv, hxv, ht⟩ := local_dense isOpen_interior (up b x)
      (mem_interior_iff_mem_nhds.mpr hc)
    exact mem_of_superset (hv.mem_nhds hxv) fun y hy ↦ hs
      (closure_minimal interior_subset hC (@ht (up b y) hy))
  have sm : Small b {x | b.π x = 0} :=
    (finite_singleton 0).subset (image_subset_iff.mpr fun _ h ↦ h)
  have hh : IsClosed {x | b.π x = 0} := sm.closed.preimage hc
  rw [← hh.closure_eq, b.fibre.closure_eq] at sm
  exact sm.not_open isOpen_univ univ_nonempty

private theorem dense_core (b : Frame G D) : Dense (up b '' b.core) := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨V, hv, hxv, hs⟩ := local_open hu _ hx
  obtain ⟨y, hy, hyc, hn⟩ := b.avoid V hv ⟨_, hxv⟩ _ hs
  exact ⟨up b y, by_contra (fun hh ↦ hn (mem_image_of_mem _ ⟨hy, hh⟩)), mem_image_of_mem _ hyc⟩

variable [T2Space G] [ZeroDimensionalSpace G] [TorsionHomeomorphismGroup G]
  [Uncountable G] [HomogeneousSpace G]

private instance : TorsionHomeomorphismGroup (X b) where
  out e := by
    obtain ⟨n, hn, hp⟩ := TorsionHomeomorphismGroup.out (base e)
    refine ⟨n, hn, funext fun x ↦ val_inj ?_⟩
    have he (k : ℕ) : (e^[k] x).val = (base e)^[k] x.val := by
      induction k with
      | zero => rfl
      | succ k ih => rw [iterate_succ_apply', iterate_succ_apply', ← ih]; rfl
    rw [he, hp]
    rfl

omit [T2Space G] [TorsionHomeomorphismGroup G] [Uncountable G] [HomogeneousSpace G] in
private theorem hfpp : HomeomorphismFixedPointProperty (X b) ↔
    HomeomorphismFixedPointProperty G := by
  constructor
  · intro h
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨x, hx⟩ := h.out (refineHomeo b e)
    exact ⟨x.val, congrArg X.val hx⟩
  · intro h
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨x, hx⟩ := h.out (base e)
    exact ⟨up b x, val_inj hx⟩

/-- A finite-projection refinement admits the same homeomorphisms but loses
regularity, and hence also strong local homogeneity. -/
public theorem profile (b : Frame G D) :
    ∃ (R : Type) (_ : TopologicalSpace R), StronglyTwoHomogeneousSpace R ∧
      TorsionHomeomorphismGroup R ∧ ¬CompactSpace R ∧ T2Space R ∧ ¬PreconnectedSpace R ∧
      ¬MetrizableSpace R ∧ ¬CountableHomeomorphismGroup R ∧ ¬CompactOpenHomeoGroup R ∧
      (HomeomorphismFixedPointProperty R ↔ HomeomorphismFixedPointProperty G) ∧
      ¬StronglyLocallyHomogeneousSpace R ∧
      (b.core.Countable → ¬CountableDenseHomogeneousSpace R) ∧
      (¬SeparableSpace G → CountableDenseHomogeneousSpace R) ∧
      ¬AdmitsTopologicalGroupStructure R := by
  have hs : ¬StronglyLocallyHomogeneousSpace (X b) := by
    intro _
    have : ZeroDimensionalSpace (X b) := slh_totallySeparated_zeroDimensional
    exact not_regular (b := b) inferInstance
  have nn : ¬PreconnectedSpace (X b) := by
    intro _
    have : Subsingleton (X b) := subsingleton_of_preconnected_totallyDisconnected
    exact _root_.not_countable (α := X b) inferInstance
  have : StronglyTwoHomogeneousSpace (X b) := stronglyTwoHomogeneous_of_totallySeparated
  refine ⟨X b, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_regular (b := b) inferInstance,
    inferInstance, nn, fun _ ↦ not_regular (b := b) inferInstance,
    fun _ ↦ _root_.not_countable (α := X b) homogeneous_countableHomeo_countable,
    fun _ ↦ hs (slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected nn),
    hfpp, hs, ?_, ?_, ?_⟩
  · intro hc _
    have : SeparableSpace (X b) := ⟨_, hc.image _, dense_core b⟩
    have : DiscreteTopology (X b) := separable_t1_cdh_torsion_discrete
    exact not_regular (b := b) inferInstance
  · intro hn
    refine ⟨fun A _ hc hd _ _ ↦ ?_⟩
    have h : DenseRange (X.val (b := b)) :=
      (show Surjective (X.val (b := b)) from fun x ↦ ⟨up b x, rfl⟩).denseRange
    exact (hn ⟨_, hc.image _, h.dense_image cont hd⟩).elim
  · rintro ⟨_, _⟩
    exact not_regular (b := b) inferInstance

end TopologyByExample.PeriodicBooleanRefine
