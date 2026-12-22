/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PathlessStage

/-!
# Simultaneous resolutions with disjoint exceptional fibers

At each point one projection has singleton fiber. Thus the first
countability and local connectedness of the individual resolutions suffice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Filter Topology

namespace TopologyByExample.Pathless

variable {Y J : Type} [TopologicalSpace Y] {a : J → Y} (S : ∀ j, Split (a j))

/-- The simultaneous resolution. -/
abbrev Joint := ↥{p : Y × (J → ℝ) | ∀ j, (p.1, p.2 j) ∈ (S j).R}

namespace Joint

private theorem bound (j : J) (x : Y) (z : ℝ) (h : (x, z) ∈ (S j).R) :
    z ∈ Icc (-1 : ℝ) 1 := by
  by_cases e : x = a j
  · subst x; exact ((S j).full _).mp h
  obtain ⟨w, hw, he⟩ := (S j).single x e
  exact ((he _).mp h).symm ▸ hw

instance [CompactSpace Y] : CompactSpace (Joint S) := by
  refine (isCompact_iff_compactSpace (s := {p : Y × (J → ℝ) | ∀ j, (p.1, p.2 j) ∈ (S j).R})).mp ?_
  have hc : IsClosed {p : Y × (J → ℝ) | ∀ j, (p.1, p.2 j) ∈ (S j).R} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun j ↦ (S j).closed.preimage
      (continuous_fst.prodMk ((continuous_apply j).comp continuous_snd))
  exact (isCompact_univ.prod (isCompact_univ_pi fun _ : J ↦
    isCompact_Icc (a := (-1 : ℝ)) (b := 1))).of_isClosed_subset hc
      fun p h ↦ ⟨trivial, fun j _ ↦ bound S _ _ _ (h j)⟩

/-- Forget the new coordinates. -/
def base : C(Joint S, Y) := ⟨fun p ↦ p.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- Coordinate projection to an individual resolution. -/
def proj (j : J) : C(Joint S, (S j).R) :=
  ⟨fun p ↦ ⟨(p.val.1, p.val.2 j), p.property j⟩, Continuous.subtype_mk
    (((base S).continuous).prodMk ((continuous_apply j).comp
      (continuous_snd.comp continuous_subtypeVal))) _⟩

private theorem unique {j : J} {p q : Joint S} (e : base S p = base S q)
    (h : base S p ≠ a j) : p.val.2 j = q.val.2 j := by
  obtain ⟨_, _, hz⟩ := (S j).single _ h
  exact ((hz _).mp (p.property j)).trans ((hz _).mp (by rw [e]; exact q.property j)).symm

theorem onto (x : Y) : ∃ p, base S p = x := by
  have h (j : J) : ∃ z, (x, z) ∈ (S j).R := by
    by_cases e : x = a j
    · exact ⟨0, by rw [e, (S j).full]; norm_num⟩
    obtain ⟨z, _, hz⟩ := (S j).single x e
    exact ⟨z, (hz z).mpr rfl⟩
  choose z hz using h
  exact ⟨⟨(x, z), hz⟩, rfl⟩

private theorem proj_onto (j : J) : Function.Surjective (proj S j) := by
  classical
  intro x
  obtain ⟨p, hp⟩ := onto S x.val.1
  let z := Function.update p.val.2 j x.val.2
  have h (i : J) : (x.val.1, z i) ∈ (S i).R := by
    by_cases e : i = j
    · subst i; simp [z]
    rw [← hp, show z i = _ from Function.update_of_ne e _ _]
    exact p.property i
  exact ⟨⟨(x.val.1,z),h⟩, Subtype.ext (Prod.ext rfl (Function.update_self ..))⟩

private theorem conn_fiber (x : Y) {F : Set (Joint S)}
    (h : ∀ p ∈ F, base S p = x)
    (hall : (∀ p, base S p = x → p ∈ F) ∨ F.Subsingleton) : IsPreconnected F := by
  classical
  rcases hall with all | hs
  · by_cases e : ∃ j, x = a j
    · let B := fun j ↦ {z : ℝ | (x, z) ∈ (S j).R}
      have hc (j) : IsPreconnected (B j) := by
        by_cases hj : x = a j
        · rw [show B j = Icc (-1 : ℝ) 1 by ext z; simp [B, hj, (S j).full]]
          exact isPreconnected_Icc
        obtain ⟨z, _, hz⟩ := (S j).single x hj
        rw [show B j = {z} by ext u; exact hz u]
        exact isPreconnected_singleton
      apply IsInducing.subtypeVal.isPreconnected_image.mp
      have he : Subtype.val '' F = {x} ×ˢ pi univ B := by
        ext p
        constructor
        · rintro ⟨p, hp, rfl⟩
          exact ⟨h p hp, fun j _ ↦ by unfold B; rw [← h p hp]; exact p.property j⟩
        · rintro ⟨hx, hz⟩
          change p.1 = x at hx
          exact ⟨⟨p, fun j ↦ by rw [hx]; exact hz j trivial⟩, all _ hx, rfl⟩
      rw [he]
      exact isPreconnected_singleton.prod (isPreconnected_univ_pi hc)
    exact Set.Subsingleton.isPreconnected fun p hp q hq ↦ Subtype.ext
      (Prod.ext ((h p hp).trans (h q hq).symm)
        (funext fun j ↦ unique S ((h p hp).trans (h q hq).symm)
          fun he ↦ e ⟨j, (h p hp).symm.trans he⟩))
  exact hs.isPreconnected

theorem mono : HasConnectedFibers (base S) := fun x ↦
  conn_fiber S x (fun _ h ↦ h) (Or.inl fun _ h ↦ h)

variable (ha : Function.Injective a)
include ha

private theorem determined (j : J) {p q : Joint S} (h : base S p = a j)
    (e : proj S j p = proj S j q) : p = q := by
  have he := congrArg (fun z : (S j).R ↦ z.val) e
  have hb : base S p = base S q := congrArg (fun y : Y × ℝ ↦ y.1) he
  refine Subtype.ext (Prod.ext hb (funext fun k ↦ ?_))
  by_cases hk : k = j
  · subst k; exact congrArg Prod.snd he
  exact unique S hb fun he ↦ hk (ha (he.symm.trans h))

private theorem proj_mono (j : J) : HasConnectedFibers (proj S j) := by
  intro z
  have h (p : Joint S) (hp : proj S j p = z) : base S p = z.val.1 :=
    congrArg (fun y : (S j).R ↦ y.val.1) hp
  refine conn_fiber S z.val.1 (fun p hp ↦ h p hp) ?_
  by_cases hz : z.val.1 = a j
  · exact Or.inr fun p hp q hq ↦ determined S ha j ((h p hp).trans hz)
      ((show proj S j p = z from hp).trans (show proj S j q = z from hq).symm)
  left
  intro p hp
  obtain ⟨q, hq⟩ := proj_onto S j z
  have he := hp.trans (h q hq).symm
  have heq : proj S j p = proj S j q := by
    apply Subtype.ext
    exact Prod.ext he (unique S he (fun e ↦ hz (hp.symm.trans e)))
  exact heq.trans hq

omit ha in
private theorem localEq {A B : Type} [TopologicalSpace A] [CompactSpace A]
    [TopologicalSpace B] [T2Space B] (f : C(A, B)) (p : A)
    (h : ∀ q, f p = f q → p = q) : 𝓝 p = comap f (𝓝 (f p)) := by
  refine le_antisymm (f.continuous.tendsto p).le_comap ?_
  intro U hU
  have hc := f.continuous.isClosedMap _ (isOpen_interior (s := U)).isClosed_compl
  have hp : f p ∉ f '' (interior U)ᶜ := by
    rintro ⟨q,hq,he⟩
    exact hq ((h q he.symm) ▸ mem_interior_iff_mem_nhds.mpr hU)
  exact mem_comap.mpr ⟨_, hc.isOpen_compl.mem_nhds hp, fun q hq ↦ interior_subset
    (by_contra fun hn ↦ hq (mem_image_of_mem _ hn))⟩

variable [CompactSpace Y] [T2Space Y] [FirstCountableTopology Y] [LocallyConnectedSpace Y]

private theorem chart (p : Joint S) :
    ∃ (B : Type) (_ : TopologicalSpace B) (_ : T2Space B) (_ : FirstCountableTopology B)
      (_ : LocallyConnectedSpace B) (f : C(Joint S, B)),
      Function.Surjective f ∧ HasConnectedFibers f ∧ 𝓝 p = comap f (𝓝 (f p)) := by
  by_cases h : ∃ j, base S p = a j
  · obtain ⟨j,hj⟩ := h
    exact ⟨(S j).R, inferInstance, inferInstance, inferInstance, (S j).loc,
      proj S j, proj_onto S j, proj_mono S ha j,
      localEq _ p fun _ ↦ determined S ha j hj⟩
  exact ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance, base S,
    onto S, mono S, localEq _ p fun q he ↦ Subtype.ext (Prod.ext he
      (funext fun j ↦ unique S he fun hj ↦ h ⟨j,hj⟩))⟩

theorem first : FirstCountableTopology (Joint S) := by
  constructor
  intro p
  obtain ⟨B, top, t2, fc, lc, f, _, _, e⟩ := chart S ha p
  rw [e]
  infer_instance

theorem loc : LocallyConnectedSpace (Joint S) := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro p U hU
  obtain ⟨B, top, t2, fc, lc, f, onto', mono', e⟩ := chart S ha p
  rw [e] at hU
  obtain ⟨V,hV,hVU⟩ := mem_comap.mp hU
  obtain ⟨W,hWV,hW,hp,hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp lc _ _ hV
  exact ⟨f ⁻¹' W, (preimage_mono hWV).trans hVU, hW.preimage f.continuous, hp,
    ⟨⟨p,hp⟩, isPreconnected_preimage_of_connectedFibers f.continuous.isClosedMap mono'
      hc.isPreconnected (by simp [range_eq_univ.mpr onto'])⟩⟩

omit [FirstCountableTopology Y] [LocallyConnectedSpace Y] in
theorem separable [SeparableSpace Y]
    (hd : ∀ j, (S j).R ⊆ closure {p | p ∈ (S j).R ∧ p.1 ≠ a j}) :
    SeparableSpace (Joint S) := by
  choose g hg using onto S
  obtain ⟨D, hD, hdD⟩ := exists_countable_dense Y
  refine ⟨g '' D, hD.image _, ?_⟩
  let F := closure (g '' D)
  have hc : IsClosed F := isClosed_closure
  have ho : ∀ y, ∃ p ∈ F, base S p = y := by
    intro y
    exact closure_minimal (s := D) (t := base S '' F)
      (fun x hx ↦ ⟨g x, subset_closure (mem_image_of_mem _ hx), hg x⟩)
      ((base S).continuous.isClosedMap F hc) (hdD y)
  intro p
  by_cases h : ∃ j, base S p = a j
  · obtain ⟨j,hj⟩ := h
    let f : Joint S → Y × ℝ := fun q ↦ (proj S j q).val
    have cf : Continuous f := continuous_subtypeVal.comp (proj S j).continuous
    have hs : {z | z ∈ (S j).R ∧ z.1 ≠ a j} ⊆ f '' F := by
      rintro z ⟨hz, hne⟩
      obtain ⟨q,hq,he⟩ := ho z.1
      obtain ⟨u,_,hu⟩ := (S j).single _ hne
      have hq' : (z.1,q.val.2 j) ∈ (S j).R := by rw [← he]; exact q.property j
      exact ⟨q,hq,Prod.ext he (((hu _).mp hq').trans ((hu _).mp hz).symm)⟩
    obtain ⟨q,hq,he⟩ := closure_minimal hs (cf.isClosedMap F hc) (hd j (p.property j))
    exact (determined S ha j hj (Subtype.ext he.symm)).symm ▸ hq
  obtain ⟨q,hq,he⟩ := ho (base S p)
  have eq : q = p := Subtype.ext (Prod.ext he
    (funext fun j ↦ unique S he fun hj ↦ h ⟨j,he.symm.trans hj⟩))
  exact eq ▸ hq

end Joint
end TopologyByExample.Pathless
