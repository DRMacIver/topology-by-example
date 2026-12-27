/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MayerVietorisNaturality
public import TopologyByExample.Theorems.ManifoldTopDetection
import all TopologyByExample.Theorems.ManifoldTopDetection
import all TopologyByExample.Theorems.CwManifoldCycles
import all TopologyByExample.Theorems.CwManifoldConvex
import all TopologyByExample.Theorems.CwManifoldKernel

/-!
# Avoiding a point in top homology

A top class which comes from a punctured manifold can also avoid a
compact chart ball containing the puncture. Indeed, the Mayer–Vietoris
boundaries for the two punctures are related by an isomorphism on the
overlaps. Thus the set of points which the class can avoid is clopen.
On a connected manifold a nonzero class must meet every point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.LocalModels.Fundamental

noncomputable section

universe u

variable {F : Type} [Field F] {X : Type u} [TopologicalSpace X]
  {n : ℕ} {f : E.{u} n → X} {K L : Set (E.{u} n)}

private theorem chart_restriction (hf : IsOpenEmbedding f) (i : L ⊆ K)
    (h : Function.Injective (res (F := F) i n)) :
    Function.Injective (push (F := F) (inter_subset_inter (Subset.refl (range f))
      (compl_subset_compl.mpr (image_mono (f := f) i))) n) := by
  let e (A : Set (E.{u} n)) :=
    homotopyEquivSingularHomologyEquiv F (inside hf A).toHomotopyEquiv n
  let s := inter_subset_inter (Subset.refl (range f))
    (compl_subset_compl.mpr (image_mono (f := f) i))
  have eq : (incl s).comp (inside hf K).toContinuousMap =
      (inside hf L).toContinuousMap.comp (incl (compl_subset_compl.mpr i)) :=
    ContinuousMap.ext fun _ ↦ Subtype.ext rfl
  have he := congrArg (fun g ↦ singularHomologyMap F g n) eq
  rw [singularHomologyMap_comp, singularHomologyMap_comp] at he
  have aux (w : G F K n) : push s n (e K w) = e L (res i n w) :=
    congrArg (fun m ↦ m.hom w) he
  intro a b hab
  obtain ⟨x, rfl⟩ := (e K).surjective a
  obtain ⟨y, rfl⟩ := (e K).surjective b
  rw [aux, aux] at hab
  exact congrArg (e K) (h ((e L).injective hab))

variable [T2Space X] {z : SingularHomology F X (n + 1)}

private theorem enlarge (hf : IsOpenEmbedding f) (hk : IsCompact K) (hc : Convex ℝ K)
    {p : E.{u} n} (hp : p ∈ K) (h : Carried z ({f p}ᶜ : Set X)) :
    Carried z (f '' K)ᶜ := by
  have : ContractibleSpace (range f) := hf.isEmbedding.toHomeomorph.symm.contractibleSpace
  have : Subsingleton (H F (range f) (n + 1)) :=
    contractible_singularHomology_subsingleton F (by omega)
  have cover (A : Set (E.{u} n)) : range f ∪ (f '' A)ᶜ = univ :=
    eq_univ_of_forall fun x ↦ or_iff_not_imp_right.mpr fun hx ↦
      image_subset_range f A (not_not.mp hx)
  have op (A : Set (E.{u} n)) (ha : IsCompact A) : IsOpen (f '' A)ᶜ :=
    (ha.image hf.continuous).isClosed.isOpen_compl
  let i := singleton_subset_iff.mpr hp
  let a : MapsTo (ContinuousMap.id X) (range f) (range f) := mapsTo_id _
  let b : MapsTo (ContinuousMap.id X) (f '' K)ᶜ (f '' {p})ᶜ :=
    compl_subset_compl.mpr (image_mono i)
  have eq := mayerVietorisBoundary_naturality F hf.isOpen_range (op K hk) (cover K)
    hf.isOpen_range (op _ isCompact_singleton) (cover {p}) (ContinuousMap.id X) a b n z
  have hp' : Carried z (f '' {p})ᶜ := by rw [image_singleton]; exact h
  rw [singularHomologyMap_id] at eq
  have zero := (mayerVietorisBoundary_eq_zero_iff F hf.isOpen_range
    (op _ isCompact_singleton) (cover {p}) n z).mpr hp'
  apply (mayerVietorisBoundary_eq_zero_iff F hf.isOpen_range (op K hk) (cover K) n z).mp
  apply chart_restriction hf i (convexPoint F hk hc hp i).injective
  rw [map_zero]
  exact eq.trans zero

private theorem clopen (h : ∀ x : X, At x (Fin (n + 1) → ℝ))
    (z : SingularHomology F X (n + 1)) : IsClopen {x : X | Carried z ({x}ᶜ : Set X)} := by
  have locally (x : X) : ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U,
      Carried z ({x}ᶜ : Set X) ↔ Carried z ({y}ᶜ : Set X) := by
    obtain ⟨g, hg, rfl⟩ := chart_through (h x)
    let K := closedBall (0 : E.{u} n) 1
    have eq (y : X) (hy : y ∈ g '' K) :
        Carried z ({y}ᶜ : Set X) ↔ Carried z (g '' K)ᶜ := by
      refine ⟨?_, fun a ↦ a.mono (compl_subset_compl.mpr (singleton_subset_iff.mpr hy))⟩
      obtain ⟨p, hp, rfl⟩ := hy
      exact enlarge hg (isCompact_closedBall _ _) (convex_closedBall _ _) hp
    refine ⟨g '' ball 0 1, hg.isOpenMap _ isOpen_ball,
      mem_image_of_mem g (mem_ball_self zero_lt_one), fun y hy ↦ ?_⟩
    exact (eq _ (mem_image_of_mem g (mem_closedBall_self zero_le_one))).trans
      (eq y (image_mono ball_subset_closedBall hy)).symm
  constructor
  · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨U, hu, hxU, he⟩ := locally x
    exact ⟨U, fun y hy h' ↦ hx ((he y hy).mpr h'), hu, hxU⟩
  · rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨U, hu, hxU, he⟩ := locally x
    exact ⟨U, fun y hy ↦ (he y hy).mp hx, hu, hxU⟩

variable [PreconnectedSpace X]

/-- On a connected Hausdorff manifold of dimension at least two, every
nonzero top class must meet every point. -/
public theorem top_detected_at (F : Type) [Field F] (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) (x : X) (z : SingularHomology F X (n + 1))
    (hz : ∃ w, singularHomologyMap F (mvInclUToX ({x}ᶜ : Set X)) (n + 1) w = z) : z = 0 := by
  have hall := (clopen h z).eq_univ ⟨x, hz⟩
  apply top_detected F hn (Nat.lt_succ_self n) h z
  intro y
  change y ∈ {x : X | Carried z ({x}ᶜ : Set X)}
  rw [hall]
  exact mem_univ y

/-- Removing a point kills top homology. -/
public theorem punctured_top (F : Type) [Field F] (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) (x : X) :
    Subsingleton (SingularHomology F ({x}ᶜ : Set X) (n + 1)) := by
  obtain ⟨g, hg, hx⟩ := chart_through (h x)
  have hi := complement_injective F hn (Nat.lt_succ_self n) hg isCompact_singleton
    (singleton_subset_iff.mpr (show x ∈ range g from ⟨0, hx⟩))
  refine subsingleton_of_forall_eq 0 fun w ↦ hi ?_
  rw [map_zero]
  exact top_detected_at F hn h x _ ⟨w, rfl⟩

/-- A connected noncompact Hausdorff manifold of dimension at least two
has no top homology. -/
public theorem noncompact_top (F : Type) [Field F] [NoncompactSpace X] (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) :
    Subsingleton (SingularHomology F X (n + 1)) := by
  refine subsingleton_of_forall_eq 0 fun z ↦ ?_
  obtain ⟨K, hk, hz⟩ := compact_carrier z
  have hne : K ≠ univ := fun e ↦ NoncompactSpace.noncompact_univ (e ▸ hk)
  obtain ⟨x, hx⟩ := not_forall.mp (fun (a : ∀ x, x ∈ K) ↦ hne (eq_univ_of_forall a))
  exact top_detected_at F hn h x z (hz.mono (by grind))

end
end TopologyByExample.LocalModels.Fundamental
