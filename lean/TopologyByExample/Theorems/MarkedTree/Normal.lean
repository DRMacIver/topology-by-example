/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedTree.Paths

/-!
# Complete normality of spaces of paths

For each forbidden node extending the path, forbid the first missing predecessor
instead. These neighborhoods have the following property. If one contains `y`
and misses `z`, yet every common node of its center `x` and `y` is on `z`, then
all of `x` is on `z` and the common nodes of `z` and `y` are on `x`. Comparing
initial segments in `y` now prevents two neighborhoods meeting at `y` if each
misses the other's center.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MarkedTree.Labels

open Set Topology TopologicalSpace

variable {T : Labels} {x y z : T.Path} {U V : Set T.Path}

private def Nodes (x : T.Path) : Set Height := {a | x ∈ T.cone a}

private def Good (x : T.Path) (U : Set T.Path) : Prop :=
  ∀ y ∈ U, ∀ z ∉ U, Nodes x ∩ Nodes y ⊆ Nodes z →
    Nodes x ⊆ Nodes z ∧ Nodes z ∩ Nodes y ⊆ Nodes x

private theorem Good.inter (hu : Good x U) (hv : Good x V) : Good x (U ∩ V) := by
  intro y hy z hz h
  by_cases hm : z ∈ U
  · exact hv y hy.2 z (fun h' ↦ hz ⟨hm, h'⟩) h
  · exact hu y hy.1 z hm h

private theorem good_cone {s : Height} (h : x ∈ T.cone s) : Good x (T.cone s) :=
  fun _ hy _ hz h' ↦ (hz (h' ⟨h, hy⟩)).elim

private theorem good_avoid {s : Height} (hs : x ∉ T.cone s) :
    ∃ V : Set T.Path, x ∈ V ∧ IsOpen V ∧ Good x V ∧ V ⊆ (T.cone s)ᶜ := by
  by_cases h : ∀ r, x ∈ T.cone r → T.Prefix r s
  · obtain ⟨q, ⟨hqs, hxq⟩, hm⟩ := wellFounded_lt.has_min
      {q | T.Prefix q s ∧ x ∉ T.cone q} ⟨s, T.prefix_refl s, hs⟩
    refine ⟨_, hxq, (T.clopen_cone q).compl.isOpen, ?_, compl_subset_compl.mpr hqs.cone_subset⟩
    intro y hy z hz _
    have hzq := not_not.mp hz
    constructor
    · intro r hr
      rcases (h r hr).total hqs with h' | h'
      · exact h'.cone_subset hzq
      · exact (hxq (h'.cone_subset hr)).elim
    · rintro r ⟨hzr, hyr⟩
      have hrq := (Path.total hzr hzq).resolve_right fun h' ↦ hy (h'.cone_subset hyr)
      have hlt := hrq.1.lt_of_ne (fun he ↦ hy (he ▸ hyr))
      exact of_not_not fun hr ↦ hm r ⟨hrq.trans hqs, hr⟩ hlt
  · push Not at h
    obtain ⟨r, hr, hno⟩ := h
    refine ⟨_, hr, (T.clopen_cone r).isOpen, good_cone hr, fun y hy hys ↦ ?_⟩
    exact hs (((Path.total hy hys).resolve_left hno).cone_subset hr)

private theorem good_basis (hu : IsOpen U) (hx : x ∈ U) :
    ∃ V, x ∈ V ∧ IsOpen V ∧ Good x V ∧ V ⊆ U := by
  classical
  have hfin (I : Finset Height) : ∃ V, x ∈ V ∧ IsOpen V ∧ Good x V ∧
      ∀ y ∈ V, ∀ s ∈ I, y.val s = x.val s := by
    induction I using Finset.induction_on with
    | empty =>
      exact ⟨_, mem_univ _, isOpen_univ, fun _ _ _ h ↦ (h (mem_univ _)).elim, by simp⟩
    | insert s I _ ih =>
      obtain ⟨V, hxv, hv, hg, he⟩ := ih
      obtain ⟨W, hxw, hw, hg', he'⟩ :
          ∃ W, x ∈ W ∧ IsOpen W ∧ Good x W ∧ ∀ y ∈ W, y.val s = x.val s := by
        by_cases hs : x ∈ T.cone s
        · exact ⟨_, hs, (T.clopen_cone s).isOpen, good_cone hs, fun _ hy ↦
            (show _ = true from hy).trans hs.symm⟩
        obtain ⟨W, hxw, hw, hg', hwc⟩ := good_avoid hs
        exact ⟨_, hxw, hw, hg', fun _ hy ↦ Bool.eq_iff_iff.mpr (iff_of_false (hwc hy) hs)⟩
      refine ⟨V ∩ W, ⟨hxv, hxw⟩, hv.inter hw, hg.inter hg', fun y hy i hi ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact he' y hy.2
      · exact he y hy.1 i hi
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨I, f, hf, hI⟩ := isOpen_pi_iff.mp hw x.val hx
  obtain ⟨V, hv, ho, hg, he⟩ := hfin I
  refine ⟨_, hv, ho, hg, fun y hy ↦ hI fun i hi ↦ ?_⟩
  rw [he y hy i hi]
  exact (hf i hi).2

private theorem intersections_total (x y z : T.Path) :
    Nodes x ∩ Nodes y ⊆ Nodes z ∨ Nodes z ∩ Nodes y ⊆ Nodes x := by
  by_cases h : Nodes x ∩ Nodes y ⊆ Nodes z
  · exact Or.inl h
  obtain ⟨a, ⟨ha, hay⟩, haz⟩ := not_subset.mp h
  right
  rintro b ⟨hb, hby⟩
  have hba := (Path.total hay hby).resolve_left fun h' ↦ haz (h'.cone_subset hb)
  exact hba.cone_subset ha

private theorem Good.disjoint (hu : Good x U) (hv : Good z V) (hz : z ∉ U) (hx : x ∉ V)
    (hzv : z ∈ V) : Disjoint U V := by
  refine disjoint_left.mpr fun y hy hy' ↦ ?_
  have h : Nodes x ∩ Nodes y ⊆ Nodes z :=
    (intersections_total x y z).elim id fun h ↦ (hv y hy' x hx h).2
  obtain ⟨hxz, hzy⟩ := hu y hy z hz h
  have he : x = z := path_ext fun _ ↦ ⟨fun h ↦ hxz h, fun h ↦ (hv y hy' x hx hzy).1 h⟩
  exact hx (he.symm ▸ hzv)

instance (T : Labels) : CompletelyNormalSpace T.Path where
  completely_normal H J hd hd' := by
    choose U hu ho hg hs using fun x (hx : x ∈ H) ↦
      good_basis isClosed_closure.isOpen_compl (disjoint_left.mp hd' hx)
    choose V hv ho' hg' hs' using fun z (hz : z ∈ J) ↦
      good_basis isClosed_closure.isOpen_compl (disjoint_left.mp hd.symm hz)
    refine separatedNhds_iff_disjoint.mp ⟨⋃ x, ⋃ h, U x h, ⋃ z, ⋃ h, V z h,
      isOpen_iUnion fun x ↦ isOpen_iUnion (ho x),
      isOpen_iUnion fun z ↦ isOpen_iUnion (ho' z), fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hu x hx⟩,
      fun z hz ↦ mem_iUnion₂.mpr ⟨z, hz, hv z hz⟩, disjoint_left.mpr fun y hy hy' ↦ ?_⟩
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp hy
    obtain ⟨z, hz, hzy⟩ := mem_iUnion₂.mp hy'
    exact disjoint_left.mp ((hg x hx).disjoint (hg' z hz)
      (fun h ↦ hs x hx h (subset_closure hz)) (fun h ↦ hs' z hz h (subset_closure hx))
      (hv z hz)) hxy hzy

end TopologyByExample.MarkedTree.Labels
