/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Corner
public import TopologyByExample.Theorems.CutPoints

/-!
# Embedded arcs in the three corner cubes

As for `CornerCube`, paths obtained by finitely many axis moves can be simplified
to embedded arcs without enlarging their traces. The stronger finite line bound
still allows all such traces. In the restricted cube the final approach to the
opposite corner prevents a global embedded arc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.PilotCorner

/-- No embedded arc in the restricted cube joins the opposite corners. -/
theorem not_arcConnectedSpace : ¬ArcConnectedSpace (Space .restricted) := by
  intro h
  have h01 : up .restricted 0 ≠ up .restricted 1 :=
    (WithTopology.toTopology_injective _).ne zero_ne_one
  obtain ⟨p, hp⟩ := h.exists_arc _ _ h01
  obtain ⟨U, V, hu, hv, h0, h1, hd⟩ := t2_separation (zero_ne_one : (0 : I) ≠ 1)
  obtain ⟨W, hw, rfl⟩ := hp.isInducing.isOpen_iff.mp hu
  have h0' : up .restricted 0 ∈ W := p.source ▸ h0
  obtain ⟨A, ha, h1a, hc⟩ := ((isOpen_iff.mp hw).2 0 (Or.inl rfl) h0').2 rfl
  let q := down ∘ p
  have hq : Continuous q := continuous_of_sequential p.continuous
  have hq1 : q 1 ∈ A := by simpa only [q, Function.comp_apply, p.target] using h1a
  have hi : Function.Injective q := (WithTopology.ofTopology_injective _).comp hp.injective
  apply open_uncountable (hv.inter (ha.preimage hq)) ⟨1, h1, hq1⟩
  refine (hc.preimage hi).mono ?_
  exact fun t ht ↦ ⟨fun hu ↦ disjoint_left.mp hd hu ht.1, ht.2⟩

open Function

private def Reach (U : Set Cube) (x y : Cube) : Prop :=
  ∃ s : Set Cube, Thin s ∧ s ⊆ U ∧ JoinedIn s x y

variable {U : Set Cube} {x y z : Cube} {D : Set I}

private theorem Reach.target (h : Reach U x y) : y ∈ U := by
  obtain ⟨_, _, hs, hj⟩ := h
  exact hs hj.target_mem

private theorem Reach.symm (h : Reach U x y) : Reach U y x := by
  obtain ⟨s, ht, hs, hj⟩ := h
  exact ⟨s, ht, hs, hj.symm⟩

private theorem Reach.trans (h : Reach U x y) (g : Reach U y z) : Reach U x z := by
  obtain ⟨s, ht, hs, hj⟩ := h
  obtain ⟨t, ht', hs', hj'⟩ := g
  exact ⟨s ∪ t, ht.union ht', union_subset hs hs',
    (hj.mono subset_union_left).trans (hj'.mono subset_union_right)⟩

private theorem reach_axis (i : Fin 3) (a : I)
    (h : JoinedIn (update x i ⁻¹' U) (x i) a) : Reach U x (update x i a) := by
  have hu : Continuous (update x i) :=
    (continuous_const (y := x)).update i (continuous_id (X := I))
  have hj := h.map hu.continuousOn
  rw [update_eq_self] at hj
  refine ⟨_, ?_, image_preimage_subset _ _, hj⟩
  refine ⟨range x, finite_range _, ∅, countable_empty, ?_⟩
  rintro _ ⟨v, -, rfl⟩ - j k hjk
  by_cases hji : j = i
  · right
    rw [update_of_ne (hji ▸ hjk.symm : k ≠ i)]
    exact mem_range_self _
  · left
    rw [update_of_ne hji]
    exact mem_range_self _

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
local instance : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace

private theorem reach_fresh (hU : IsOpen U) (hx : x ∈ U) (hD : D.Countable) (i : Fin 3) :
    ∃ a ∉ D, Reach U x (update x i a) := by
  have hu : Continuous (update x i) :=
    (continuous_const (y := x)).update i (continuous_id (X := I))
  have hs := (hU.preimage hu).pathComponentIn (x i)
  have hz : x i ∈ update x i ⁻¹' U := by rwa [mem_preimage, update_eq_self]
  have hns := open_uncountable hs ⟨_, mem_pathComponentIn_self hz⟩
  obtain ⟨a, ha, had⟩ := not_subset.mp (fun h ↦ hns (hD.mono h))
  exact ⟨a, had, reach_axis i a ha⟩

private theorem reach_free_axis (hd : ∀ w ∈ Uᶜ, ∀ i j : Fin 3, i ≠ j → w i ∈ D ∨ w j ∈ D)
    (i j k : Fin 3) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hj : x j ∉ D) (hk : x k ∉ D) (a : I) : Reach U x (update x i a) := by
  apply reach_axis
  apply (isPathConnected_univ.joinedIn (x i) (mem_univ _) a (mem_univ _)).mono
  intro t _
  by_contra h
  have h' := hd (update x i t) h j k hjk
  rw [update_of_ne hij.symm, update_of_ne hik.symm] at h'
  exact h'.elim hj hk

private theorem reach_pair (hU : IsOpen U) (h : Thin Uᶜ) (hx : x ∈ U) (hy : y ∈ U) :
    Reach U x y := by
  obtain ⟨D, hD, hd⟩ := h.countable_axes
  obtain ⟨c, _, hc⟩ := not_subset.mp
    (fun h ↦ open_uncountable isOpen_univ univ_nonempty (hD.mono h))
  suffices H : ∀ z ∈ U, Reach U z (fun _ ↦ c) from (H x hx).trans (H y hy).symm
  intro z hz
  obtain ⟨a, ha, h₁⟩ := reach_fresh hU hz hD 0
  obtain ⟨b, hb, h₂⟩ := reach_fresh hU h₁.target hD 1
  have h₃ := reach_free_axis (x := update (update z 0 a) 1 b) hd 2 0 1
    (by decide) (by decide) (by decide) (by simpa using ha) (by simpa using hb) c
  have h₄ := reach_free_axis (x := update (update (update z 0 a) 1 b) 2 c) hd 1 0 2
    (by decide) (by decide) (by decide) (by simpa using ha) (by simpa using hc) c
  have h₅ := reach_free_axis (x := update (update (update (update z 0 a) 1 b) 2 c) 1 c)
    hd 0 1 2 (by decide) (by decide) (by decide) (by simpa using hc) (by simpa using hc) c
  convert h₁.trans (h₂.trans (h₃.trans (h₄.trans h₅))) using 1
  funext i
  fin_cases i <;> simp

variable {r : Rule}

private theorem embed_up {p : I → Cube} (hp : Continuous p) (hi : Injective p)
    (hs : Disjoint (range p) (exceptions r) ∨ Small r (range p)) :
    IsEmbedding (up r ∘ p) := by
  refine ⟨⟨TopologicalSpace.ext_iff.mpr fun V ↦ ?_⟩,
    (WithTopology.toTopology_injective _).comp hi⟩
  change IsOpen V ↔ ∃ T : Set (Space r), IsOpen T ∧ (up r ∘ p) ⁻¹' T = V
  refine ⟨fun hv ↦ ?_, ?_⟩
  · have hc := (hv.isClosed_compl.isCompact.image hp).isClosed
    rcases hs with h | h
    · have he : (exceptions r).Finite :=
        (finite_singleton (0 : Cube) |>.insert (1 : Cube)).subset (by
          rintro _ (h0 | ⟨_, h1⟩)
          · exact Or.inr h0
          · exact Or.inl h1)
      refine ⟨down ⁻¹' (exceptions r ∪ (p '' Vᶜ))ᶜ,
        ⟨(he.isClosed.union hc).isOpen_compl, fun _ hx ha ↦ (ha (Or.inl hx)).elim⟩, ?_⟩
      change p ⁻¹' (exceptions r ∪ (p '' Vᶜ))ᶜ = V
      ext t
      have ht : p t ∉ exceptions r := disjoint_left.mp h (mem_range_self _)
      have heq : p t ∈ p '' Vᶜ ↔ t ∈ Vᶜ := by
        change t ∈ p ⁻¹' (p '' Vᶜ) ↔ _
        rw [preimage_image_eq _ hi]
      simp [ht, heq]
    · refine ⟨(down ⁻¹' (p '' Vᶜ))ᶜ,
        (closed_down hc (h.mono (image_subset_range _ _))).isOpen_compl, ?_⟩
      change p ⁻¹' (p '' Vᶜ)ᶜ = V
      rw [preimage_compl, preimage_image_eq _ hi, compl_compl]
  · rintro ⟨W, hw, rfl⟩
    exact hw.preimage (continuous_up.comp hp)

private theorem arc_of_paths (h : ∀ x ∈ U, ∀ y ∈ U, ∃ s : Set Cube,
    s ⊆ U ∧ JoinedIn s x y ∧
      (Disjoint s (exceptions r) ∨ Thin s ∧ (r = .restricted → 1 ∉ s))) :
    ArcConnectedSpace (down (r := r) ⁻¹' U) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : down x.val ≠ down y.val :=
    (WithTopology.ofTopology_injective _).ne (Subtype.val_injective.ne hxy)
  obtain ⟨s, hs, ⟨p, hp⟩, hgood⟩ := h (down x.val) x.property (down y.val) y.property
  obtain ⟨a, ha, hsub⟩ := PathLoopErasure.path_contains_injective p hne
  have hrs : range a ⊆ s := hsub.trans (range_subset_iff.mpr hp)
  have hmem (t : I) : up r (a t) ∈ down ⁻¹' U := hs (hrs (mem_range_self t))
  let q : Path x y := {
    toFun := fun t ↦ ⟨up r (a t), hmem t⟩
    continuous_toFun := (continuous_up.comp a.continuous).subtype_mk hmem
    source' := Subtype.ext (congrArg (up r) a.source)
    target' := Subtype.ext (congrArg (up r) a.target) }
  refine ⟨q, IsEmbedding.subtypeVal.of_comp_iff.mp ?_⟩
  apply embed_up a.continuous ha
  rcases hgood with h0 | ⟨ht, h1⟩
  · exact Or.inl (h0.mono_left hrs)
  · exact Or.inr ⟨ht.mono hrs, fun hr ↦ ⟨(range a)ᶜ,
      (isCompact_range a.continuous).isClosed.isOpen_compl, fun he ↦ h1 hr (hrs he), by simp⟩⟩

/-- An open set with thin complement is arc connected, provided that in the restricted
case the opposite corner is omitted. -/
theorem arcConnected_of_thin (hU : IsOpen U) (h : Thin Uᶜ) (hd : r = .restricted → 1 ∉ U) :
    ArcConnectedSpace (down (r := r) ⁻¹' U) := by
  apply arc_of_paths
  intro u hu v hv
  obtain ⟨s, ht, hsub, hj⟩ := reach_pair hU h hu hv
  exact ⟨s, hsub, hj, Or.inr ⟨ht, fun hr he ↦ hd hr (hsub he)⟩⟩

/-- Both unrestricted variants have global arcs. -/
theorem arcConnectedSpace (hr : r ≠ .restricted) : ArcConnectedSpace (Space r) := by
  have h0 : Thin (∅ : Set Cube) := (small_of_countable (r := r) countable_empty).1
  have h := arcConnected_of_thin (r := r) isOpen_univ (by simpa using h0) (fun h ↦ (hr h).elim)
  rw [preimage_univ] at h
  exact (Homeomorph.arcConnectedSpace_iff (Homeomorph.Set.univ _)).mp h

/-- All three corner rules preserve local arc connectedness. -/
theorem locallyArcConnectedSpace (r : Rule) : LocallyArcConnectedSpace (Space r) := by
  refine ⟨fun x W hw hx ↦ ?_⟩
  let V := up r ⁻¹' W
  have hv : IsOpen V := hw.preimage continuous_up
  have hxv : down x ∈ V := hx
  by_cases h : down x ∈ exceptions r
  · have hs : Small r Vᶜ := (isOpen_iff.mp hw).2 _ h hx
    by_cases hr : r = .restricted
    · subst r
      have hn : down x ≠ 1 := by
        rcases h with h | ⟨h, _⟩
        · rw [h]
          exact zero_ne_one
        · contradiction
      have ht : Small .restricted (V ∩ {(1 : Cube)}ᶜ)ᶜ := by
        rw [compl_inter, compl_compl]
        exact hs.union (small_of_countable (countable_singleton _))
      have ho := hv.inter (isClosed_singleton (X := Cube) (x := 1)).isOpen_compl
      exact ⟨down ⁻¹' (V ∩ {(1 : Cube)}ᶜ), ⟨ho, fun _ _ _ ↦ ht⟩, ⟨hxv, hn⟩,
        fun _ hz ↦ hz.1, arcConnected_of_thin ho ht.1 (fun _ he ↦ he.2 rfl)⟩
    · exact ⟨W, hw, hx, Subset.rfl, arcConnected_of_thin hv hs.1 (fun h ↦ (hr h).elim)⟩
  · have he : (exceptions r).Finite :=
      (finite_singleton (0 : Cube) |>.insert (1 : Cube)).subset (by
        rintro _ (h0 | ⟨_, h1⟩)
        · exact Or.inr h0
        · exact Or.inl h1)
    let A := V ∩ (exceptions r)ᶜ
    have hA : IsOpen A := hv.inter he.isClosed.isOpen_compl
    have hz : down x ∈ A := ⟨hxv, h⟩
    let B := pathComponentIn A (down x)
    have hn : Disjoint B (exceptions r) :=
      disjoint_left.mpr fun _ hb he ↦ (pathComponentIn_subset hb).2 he
    refine ⟨down ⁻¹' B, ⟨hA.pathComponentIn _, fun _ hx hb ↦
      (disjoint_left.mp hn hb hx).elim⟩, mem_pathComponentIn_self hz,
      fun _ hb ↦ (pathComponentIn_subset hb).1, arc_of_paths ?_⟩
    intro u hu v hv'
    exact ⟨_, Subset.rfl, (isPathConnected_pathComponentIn hz).joinedIn u hu v hv', Or.inl hn⟩

/-- Puncturing at any point preserves preconnectedness, also for the restricted rule. -/
theorem isPreconnected_puncture (p : Space r) : IsPreconnected ({p}ᶜ : Set (Space r)) := by
  let U := up r ⁻¹' ({p}ᶜ : Set (Space r))
  have hu : IsOpen U := isClosed_singleton.isOpen_compl.preimage continuous_up
  have ht : Thin Uᶜ := by
    have h : Uᶜ = {down p} := by
      ext x
      simp only [U, mem_compl_iff, mem_preimage, mem_singleton_iff, not_not]
      exact (WithTopology.toTopology_injective _).eq_iff (b := down p)
    rw [h]
    exact (small_of_countable (r := r) (countable_singleton _)).1
  refine isPreconnected_of_forall_pair fun x hx y hy ↦ ?_
  obtain ⟨s, _, hs, h⟩ := reach_pair (x := down x) (y := down y) hu ht hx hy
  have hj : JoinedIn ({p}ᶜ : Set (Space r)) x y :=
    (h.map continuous_up.continuousOn).mono (image_subset_iff.mpr hs)
  exact ⟨pathComponentIn _ x, pathComponentIn_subset, mem_pathComponentIn_self hx,
    hj, (isPathConnected_pathComponentIn hx).isConnected.isPreconnected⟩

/-- None of the three cubes has a cut point. -/
theorem not_hasCutPoint (r : Rule) : ¬HasCutPoint (Space r) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (isPreconnected_puncture p)

end TopologyByExample.PilotCorner
