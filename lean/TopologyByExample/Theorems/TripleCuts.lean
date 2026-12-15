/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.ForbiddenTriples.SeparationTransitive

/-!
# Compact homogeneous spaces have no cut points

Root the space at one point. For every other point choose a separation of its
complement and consider the closed side away from the root. Compactness gives
a minimal such side by Zorn's lemma, but cutting at a different point on that
side gives a smaller one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.ForbiddenTriples

variable {X : Type*} [TopologicalSpace X]

/-- A pair of indistinguishable points cannot occur in a cut-point space. -/
theorem t0Space_of_cutPointSpace [CutPointSpace X] : T0Space X := by
  refine (t0Space_iff_inseparable X).mpr fun x y h ↦ ?_
  by_contra hne
  apply CutPointSpace.cut x
  intro U V hU hV hc hu hv
  have ho := inseparable_iff_forall_isOpen.mp h
  have he : univ ⊆ U ∪ V := by
    intro z _
    by_cases hzx : z = x
    · subst z
      exact (ho _ (hU.union hV)).mpr (hc (show y ≠ x from Ne.symm hne))
    · exact hc hzx
  obtain ⟨z, -, hz⟩ := isPreconnected_univ U V hU hV he
    (hu.mono (inter_subset_inter (subset_univ _) (Subset.refl _)))
    (hv.mono (inter_subset_inter (subset_univ _) (Subset.refl _)))
  by_cases hzx : z = x
  · subst z
    exact ⟨y, Ne.symm hne, (ho _ (hU.inter hV)).mp hz⟩
  · exact ⟨z, hzx, hz⟩

private structure Split (r p : X) where
  near : Set X
  far : Set X
  near_open : IsOpen near
  far_open : IsOpen far
  disjoint : Disjoint near far
  cover : {p}ᶜ ⊆ near ∪ far
  near_omit : p ∉ near
  far_omit : p ∉ far
  root : r ∈ near
  other : far.Nonempty

private theorem split_exists [CutPointSpace X] [T1Space X] {r p : X} (h : p ≠ r) :
    Nonempty (Split r p) := by
  have cut := CutPointSpace.cut p
  unfold IsPreconnected at cut
  push Not at cut
  obtain ⟨U, V, hU, hV, hc, hu, hv, hd⟩ := cut
  let S := ({p}ᶜ : Set X)
  have hs : IsOpen S := isClosed_singleton.isOpen_compl
  have cov : S ⊆ (S ∩ U) ∪ (S ∩ V) := by
    intro x hx
    exact (hc hx).imp (fun h ↦ ⟨hx, h⟩) fun h ↦ ⟨hx, h⟩
  have dis : Disjoint (S ∩ U) (S ∩ V) :=
    disjoint_left.mpr fun {x} hx hy ↦
      (not_nonempty_iff_eq_empty.mpr hd) ⟨x, hx.1, hx.2, hy.2⟩
  have om : ∀ W : Set X, p ∉ S ∩ W := fun _ hp ↦ hp.1 rfl
  rcases cov h.symm with hru | hrv
  · exact ⟨⟨_, _, hs.inter hU, hs.inter hV, dis, cov, om _, om _, hru, hv⟩⟩
  · exact ⟨⟨_, _, hs.inter hV, hs.inter hU, dis.symm, union_comm _ _ ▸ cov,
      om _, om _, hrv, hu⟩⟩

variable {r p q : X}

private theorem Split.only (a : Split r p) {x : X} (hn : x ∉ a.near) (hf : x ∉ a.far) :
    x = p :=
  Classical.byContradiction fun h ↦ hf ((a.cover h).resolve_left hn)

private theorem Split.near_connected [PreconnectedSpace X] (a : Split r p) :
    IsPreconnected a.farᶜ := by
  apply isPreconnected_closed_iff.mpr
  intro F G hF hG hc hf hg
  have aux (U V : Set X) (hU : IsClosed U) (hV : IsClosed V)
      (cov : a.farᶜ ⊆ U ∪ V) (hp : p ∈ U) (hv : (a.farᶜ ∩ V).Nonempty) :
      (a.farᶜ ∩ (U ∩ V)).Nonempty := by
    have cover : univ ⊆ (U ∪ a.nearᶜ) ∪ (a.farᶜ ∩ V) := by
      intro x _
      by_cases hx : x ∈ a.near
      · have hxf : x ∉ a.far := disjoint_left.mp a.disjoint hx
        exact (cov hxf).imp (fun h ↦ Or.inl h) fun h ↦ ⟨hxf, h⟩
      · exact Or.inl (Or.inr hx)
    obtain ⟨x, -, hxn, hxf, hxv⟩ := isPreconnected_closed_iff.mp isPreconnected_univ _ _
      (hU.union a.near_open.isClosed_compl) (a.far_open.isClosed_compl.inter hV) cover
      ⟨p, trivial, Or.inl hp⟩ (hv.mono (subset_inter (subset_univ _) (Subset.refl _)))
    exact ⟨x, hxf, hxn.elim id (fun hx ↦ (a.only hx hxf).symm ▸ hp), hxv⟩
  rcases hc a.far_omit with hp | hp
  · exact aux _ _ hF hG hc hp hg
  · rw [inter_comm F G]
    exact aux _ _ hG hF (union_comm _ _ ▸ hc) hp hf

private theorem Split.nested [PreconnectedSpace X] (a : Split r p) (b : Split r q)
    (h : q ∈ a.far) : b.nearᶜ ⊆ a.nearᶜ ∧ p ∉ b.nearᶜ := by
  have hs : a.farᶜ ⊆ b.near ∪ b.far := fun x hx ↦ b.cover (fun hq ↦ hx (hq.symm ▸ h))
  have hr : r ∉ a.far := disjoint_left.mp a.disjoint a.root
  have sub := a.near_connected.subset_left_of_subset_union b.near_open b.far_open b.disjoint
    hs ⟨r, hr, b.root⟩
  exact ⟨fun _ hn hx ↦ hn (sub (disjoint_left.mp a.disjoint hx)),
    fun hn ↦ hn (sub a.far_omit)⟩

/-- No compact T₁ space is a cut-point space. -/
theorem not_cutPointSpace_of_compact_t1 [CompactSpace X] [T1Space X] : ¬CutPointSpace X := by
  classical
  intro h
  obtain ⟨r⟩ := ‹CutPointSpace X›.toConnectedSpace.toNonempty
  have hne : ({r}ᶜ : Set X).Nonempty := by
    by_contra h
    apply CutPointSpace.cut r
    rw [not_nonempty_iff_eq_empty.mp h]
    exact isPreconnected_empty
  let I := {p : X // p ≠ r}
  let a (p : I) : Split r p.val := Classical.choice (split_exists p.property)
  let B (p : I) := (a p).nearᶜ
  have closed (p : I) : IsClosed (B p) := (a p).near_open.isClosed_compl
  have mem (p : I) : p.val ∈ B p := (a p).near_omit
  have nested (q p : I) (h : q.val ∈ B p) : B q ⊆ B p := by
    by_cases he : q.val ∈ (a p).far
    · exact ((a p).nested (a q) he).1
    · rw [show q = p from Subtype.ext ((a p).only h he)]
  have lb : ∀ c ⊆ range B, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ F ∈ range B, ∀ G ∈ c, F ⊆ G := by
    intro c hsub hch hn
    have hc : ∀ F ∈ c, IsClosed F := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact closed p
    have hdir : DirectedOn (· ⊇ ·) c := fun U hu V hv ↦ by
      rcases hch.total hu hv with h | h
      · exact ⟨U, hu, Subset.rfl, h⟩
      · exact ⟨V, hv, h, Subset.rfl⟩
    have hne' : ∀ F ∈ c, F.Nonempty := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact ⟨_, mem p⟩
    have : Nonempty c := hn.to_subtype
    obtain ⟨z, hz⟩ := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      hdir hne' (fun F hF ↦ (hc F hF).isCompact) hc
    have hzr : z ≠ r := by
      obtain ⟨F, hf⟩ := hn
      obtain ⟨p, rfl⟩ := hsub hf
      exact fun he ↦ mem_sInter.mp hz _ hf (he.symm ▸ (a p).root)
    refine ⟨_, mem_range_self (f := B) ⟨z, hzr⟩, ?_⟩
    intro F hF
    obtain ⟨p, rfl⟩ := hsub hF
    exact nested _ _ (mem_sInter.mp hz _ hF)
  obtain ⟨w, hw⟩ := hne
  obtain ⟨M, -, ⟨p, rfl⟩, hmin⟩ :=
    zorn_superset_nonempty (range B) lb _ (mem_range_self ⟨w, hw⟩)
  obtain ⟨y, hy⟩ := (a p).other
  have hyr : y ≠ r := fun he ↦ disjoint_left.mp (a p).disjoint (he.symm ▸ (a p).root) hy
  obtain ⟨hs, hout⟩ := (a p).nested (a ⟨y, hyr⟩) hy
  exact hout (hmin (mem_range_self ⟨y, hyr⟩) hs (mem p))

/-- A compact homogeneous space has no cut point, without a separation hypothesis. -/
theorem noCutPoint_of_compact_homogeneous [CompactSpace X] [HomogeneousSpace X] :
    ¬HasCutPoint X := by
  intro h
  have : CutPointSpace X := HasCutPoint.cutPointSpace
  have : T0Space X := t0Space_of_cutPointSpace
  have : T1Space X := Classical.byContradiction
    (s7_1 X inferInstance hasClosedPoint_of_compactSpace_t0Space)
  exact not_cutPointSpace_of_compact_t1 (X := X) inferInstance

end TopologyByExample.ForbiddenTriples
