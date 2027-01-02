/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Unions
public import TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Finite unions at a single point

At a common point of finitely many subspaces no closedness is needed to
combine their local α-properties. Isolate the other points and keep the
same neighbourhood filter at the common point. Then the closed cover
theorem applies. This will work both for lifts through finite fibres and
for injective pieces of a projection with bounded fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [t : TopologicalSpace X] {x : X} {k : Kind}
    {I : Type*} [Finite I] {E : I → Set X}

private theorem local_topology (x : X) :
    ∃ u : TopologicalSpace X, @nhds X u x = @nhds X t x ∧ ∀ S, x ∉ S → @IsOpen X u S := by
  let u : TopologicalSpace X := {
    IsOpen U := x ∈ U → U ∈ 𝓝 x
    isOpen_univ := fun _ ↦ univ_mem
    isOpen_inter := fun _ _ ha hb hm ↦ inter_mem (ha hm.1) (hb hm.2)
    isOpen_sUnion := by
      rintro S hs ⟨U, hu, hm⟩
      exact mem_of_superset (hs U hu hm) (subset_sUnion_of_mem hu) }
  refine ⟨u, ?_, fun _ hn hm ↦ (hn hm).elim⟩
  ext U
  constructor
  · intro hu
    obtain ⟨V, hv, ho, hx⟩ := (@mem_nhds_iff X u x U).mp hu
    exact mem_of_superset (ho hx) hv
  exact fun hu ↦ (@mem_nhds_iff X u x U).mpr
    ⟨_, Subset.rfl, fun _ ↦ hu, @mem_of_mem_nhds _ t _ _ hu⟩

private theorem local_cover (ho : ∀ S : Set X, x ∉ S → IsOpen S)
    (hm : ∀ i, x ∈ E i) (hu : (⋃ i, E i) ∈ 𝓝 x)
    (hs : ∀ i, Selects k (⟨x, hm i⟩ : E i)) : Selects k x := by
  classical
  let := Fintype.ofFinite I
  have hspace {D : Set X} (hd : x ∈ D) (h : Selects k (⟨x, hd⟩ : D)) : Space k D := by
    refine (space_iff_at ?_ k).mpr h
    intro z hz
    rw [show ({z} : Set D) = Subtype.val ⁻¹' ({z.val} : Set X) by
      ext w
      exact ⟨fun e ↦ congrArg Subtype.val e, fun e ↦ Subtype.ext e⟩]
    exact (ho _ (fun he ↦ hz (Subtype.ext (Eq.symm he)))).preimage continuous_subtypeVal
  have hc (D : Set X) (hd : x ∈ D) : IsClosed D :=
    isOpen_compl_iff.mp (ho _ (not_not.mpr hd))
  let U := ⋃ i, E i
  let V := insert x Uᶜ
  have hU : Space k U := by
    have h := finite_closed (k := k) Finset.univ (F := E)
      (fun i ↦ hc _ (hm i)) (fun i ↦ hspace _ (hs i))
    have he : (⋃ i ∈ (Finset.univ : Finset I), E i) = U := by simp [U]
    rwa [he] at h
  have hV : Space k V := by
    apply hspace (mem_insert _ _)
    intro s h _
    let z : V := ⟨x, mem_insert _ _⟩
    have hz : ({z} : Set V) ∈ 𝓝 z := by
      refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu) ?_
      intro y hy
      exact Subtype.ext (y.property.resolve_right (fun h' ↦ h' hy))
    exact ((h 0).2.1 (((h 0).2.2 _ hz).of_sdiff (finite_singleton z))).elim
  have hu' := (hc U (mem_of_mem_nhds hu)).isClosedEmbedding_subtypeVal
  have hv' := (hc V (mem_insert _ _)).isClosedEmbedding_subtypeVal
  have hcover : range (Subtype.val : U → X) ∪ range (Subtype.val : V → X) = univ := by
    rw [Subtype.range_val, Subtype.range_val]
    exact eq_univ_of_forall fun z ↦ (em (z ∈ U)).imp id (fun hn ↦ .inr hn)
  exact ((closed_cover_iff hu' hv' hcover).mpr ⟨hU, hV⟩).out x

/-- For all five properties, selection holds at a point if it holds in
each of finitely many subspaces containing that point whose union is a
neighbourhood. The subspaces need not be closed. -/
theorem Selects.of_finite_cover (hm : ∀ i, x ∈ E i) (hu : (⋃ i, E i) ∈ 𝓝 x)
    (hs : ∀ i, Selects k (⟨x, hm i⟩ : E i)) : Selects k x := by
  obtain ⟨u, he, ho⟩ := local_topology x
  have ht : @Selects X u k x := by
    let := u
    refine local_cover ho hm (by rwa [he]) fun i ↦ ?_
    have h := hs i
    unfold Selects Converges at h ⊢
    simp only [nhds_subtype_eq_comap, he] at h ⊢
    exact h
  unfold Selects Converges at ht ⊢
  rwa [he] at ht

/-- The corresponding one-piece statement. -/
theorem Selects.of_neighbourhood {D : Set X} (hd : D ∈ 𝓝 x)
    (h : Selects k (⟨x, mem_of_mem_nhds hd⟩ : D)) : Selects k x :=
  .of_finite_cover (E := fun _ : Unit ↦ D) (fun _ ↦ mem_of_mem_nhds hd)
    (by simpa only [iUnion_const] using hd) (fun _ ↦ h)

end TopologyByExample.Alpha
