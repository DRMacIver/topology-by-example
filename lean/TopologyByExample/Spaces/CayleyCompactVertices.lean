/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactCharts

/-!
# Recognising compact network vertices

Along a single edge, open connected neighbourhoods in a rigid square
allow one countable dense set to meet all local branches after removing
a point. At a vertex, each incident edge contributes a separate branch
in every sufficiently small neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


open Plan (inside)

/-- Near x, a countable set detects all connected pieces left after deleting x
from the component of x in an open neighbourhood. -/
def FewBranches {X : Type} [TopologicalSpace X] (x : X) : Prop :=
  ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ A : Set X, A.Countable ∧
    ∀ V : Set X, IsOpen V → V ⊆ U → x ∈ V →
    ∀ S : Set X, IsPreconnected S → S ⊆ V → x ∈ S →
    ∀ y ∈ S, y ≠ x → ∃ T : Set X, IsPreconnected T ∧ T ⊆ V ∧ x ∉ T ∧
      y ∈ T ∧ (T ∩ A).Nonempty

theorem FewBranches.map {X : Type} [TopologicalSpace X] {x : X} (hx : FewBranches x)
    (h : X ≃ₜ X) : FewBranches (h x) := by
  obtain ⟨U, hu, hx, A, ha, hc⟩ := hx
  refine ⟨h '' U, h.isOpenMap _ hu, mem_image_of_mem _ hx, _, ha.image h,
    fun V hv hsub hxv S hs hsv hxs y hy hn ↦ ?_⟩
  have h' : h ⁻¹' V ⊆ U := (preimage_mono hsub).trans (by
    rw [preimage_image_eq _ h.injective])
  have hs' : IsPreconnected (h ⁻¹' S) := by
    rw [← h.image_symm]
    exact hs.image _ h.symm.continuous.continuousOn
  obtain ⟨T, ht, htv, hxT, hyt, z, hz, hza⟩ := hc _ (hv.preimage h.continuous) h'
    hxv _ hs' (preimage_mono hsv) hxs (h.symm y) (by simpa using hy)
      (fun he ↦ hn (h.symm_apply_eq.mp he))
  refine ⟨_, ht.image h h.continuous.continuousOn, image_subset_iff.mpr htv, ?_,
    ⟨_, hyt, h.apply_symm_apply y⟩, _, mem_image_of_mem _ hz, mem_image_of_mem _ hza⟩
  exact fun he ↦ hxT ((h.injective.mem_set_image).mp he)

namespace Diagram

variable {B E : Type} [TopologicalSpace B] [TopologicalSpace E] (D : Diagram B E)

local instance : LocallyConnectedSpace RigidSquare := RigidSquare.locallyConnectedSpace
local instance : T2Space RigidSquare := RigidSquare.t2Space
local instance : SeparableSpace RigidSquare := RigidSquare.separableSpace

theorem edge_few [TotallySeparatedSpace E] {e : E} {x : D.Point} (hx : x ∈ D.strip e) :
    FewBranches x := by
  obtain ⟨A, ha, hd⟩ := exists_countable_dense RigidSquare
  refine ⟨_, D.open_zone _ isOpen_univ, D.strip_zone _ hx, _, ha.image (D.put e),
    fun V hv hsub hxv S hs hsv hxs y hy hn ↦ ?_⟩
  obtain ⟨f, hf⟩ := D.cover (hsub (hsv hy))
  have he := D.constant_edge hs (hsv.trans hsub) ⟨x, hxs, hx⟩ ⟨y, hy, hf⟩
  subst f
  rw [D.strip_inside] at hx hf
  obtain ⟨a, -, rfl⟩ := hx
  obtain ⟨b, -, rfl⟩ := hf
  have hm : D.put e ⁻¹' V ∩ {a}ᶜ ∈ 𝓝 b :=
    ((hv.preimage (D.continuous_put e)).inter isOpen_compl_singleton).mem_nhds
      ⟨hsv hy, fun h ↦ hn (congrArg _ h)⟩
  obtain ⟨W, ⟨ho, hb, hw⟩, hW⟩ := (LocallyConnectedSpace.open_connected_basis b).mem_iff.mp hm
  obtain ⟨z, hz, hza⟩ := hd.inter_open_nonempty W ho ⟨b, hb⟩
  refine ⟨_, hw.isPreconnected.image (D.put e) (D.continuous_put _).continuousOn,
    image_subset_iff.mpr (hW.trans inter_subset_left), ?_, mem_image_of_mem _ hb,
    _, mem_image_of_mem _ hz, mem_image_of_mem _ hza⟩
  rintro ⟨u, hu, heu⟩
  exact (hW hu).2 (D.put_injective e heu)

theorem vertex_not_few [TotallySeparatedSpace E] [TotallySeparatedSpace B]
    (i : Bool) (b : B) : ¬FewBranches (D.vertex i b) := by
  rintro ⟨U, hu, hv, A, ha, h⟩
  let V := U ∩ D.wing i univ
  have ho : IsOpen V := hu.inter (D.open_wing i _ isOpen_univ)
  have hx : D.vertex i b ∈ V := ⟨hv, rfl, trivial⟩
  let adj := {e | D.endpoint i e = b}
  have hit (e : adj) : (A ∩ D.strip e.val).Nonempty := by
    have hp : D.put e.val (D.pin i e.val) = D.vertex i b :=
      (D.put_pin _ _).trans (congrArg _ e.property)
    obtain ⟨W, ⟨hw, hm, hc⟩, hW⟩ := (LocallyConnectedSpace.open_connected_basis
      (D.pin i e.val)).mem_iff.mp ((ho.preimage (D.continuous_put e.val)).mem_nhds
      (show D.put e.val (D.pin i e.val) ∈ V from hp.symm ▸ hx))
    obtain ⟨w, hwW, hwI⟩ := (Plan.dense_inside (D.mark e.val)).inter_open_nonempty W hw
      ⟨_, hm⟩
    have hy : D.put e.val w ∈ D.strip e.val := by
      rw [D.strip_inside]
      exact mem_image_of_mem _ hwI
    have hn : D.put e.val w ≠ D.vertex i b := by
      rw [D.put_edge _ _ hwI, vertex]
      intro he
      contradiction
    let S := D.put e.val '' W
    have hs : IsPreconnected S := hc.isPreconnected.image _ (D.continuous_put _).continuousOn
    have hsub : S ⊆ V := image_subset_iff.mpr hW
    have hxs : D.vertex i b ∈ S := ⟨_, hm, hp⟩
    have hys : D.put e.val w ∈ S := mem_image_of_mem _ hwW
    obtain ⟨T, ht, htv, hxT, hyt, z, hz, hza⟩ := h V ho inter_subset_left hx S hs hsub hxs
      _ hys hn
    have hzone : T ⊆ D.zone univ := by
      rintro (⟨j, c⟩ | ⟨g, u, hu'⟩) hmem
      · have he := D.vertex_injective_chart i (hs.union _ hys hyt ht)
          ((union_subset hsub htv).trans inter_subset_right) (Or.inl hxs)
          (j := j) (b := c) (Or.inr hmem)
        exact (hxT (he ▸ (show D.vertex j c ∈ T from hmem))).elim
      trivial
    obtain ⟨f, hf⟩ := D.cover (hzone hz)
    have he := D.constant_edge ht hzone ⟨_, hyt, hy⟩ ⟨z, hz, hf⟩
    exact ⟨z, hza, he.symm ▸ hf⟩
  choose z hz using hit
  let f (e : adj) : A := ⟨z e, (hz e).1⟩
  have hf : Injective f := by
    intro e g he
    exact Subtype.ext (D.strip_unique _ _ (hz e).2
      ((show z e = z g from congrArg Subtype.val he).symm ▸ (hz g).2))
  have := ha.to_subtype
  exact D.many i b (countable_coe_iff.mp hf.countable)

theorem image_zone [TotallySeparatedSpace E] [TotallySeparatedSpace B]
    (h : D.Point ≃ₜ D.Point) : MapsTo h (D.zone univ) (D.zone univ) := by
  intro x hx
  obtain ⟨e, he⟩ := D.cover hx
  have hs := (D.edge_few he).map h
  revert hs
  cases h x with
  | node i b => exact fun hs ↦ (D.vertex_not_few i b hs).elim
  | edge => exact fun _ ↦ trivial

end Diagram

end TopologyByExample.Cayley.Compact
