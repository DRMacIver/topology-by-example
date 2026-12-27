/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5CompactCountableTransversal
public import TopologyByExample.Theorems.ConnectedCuts.Conj5CounterexampleObstruction
public import Mathlib.Topology.LocalAtTarget

/-!
# Closed maps with finitely many compact countable exceptional fibers

Collapsing finitely many compact countable sets cannot create a nondegenerate
connected space from a normal totally disconnected space. The corresponding
lifting statement preserves biconnectedness for metrizable domains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A connected set has connected preimage under a closed surjection when all
fibers over that set have at most one point. -/
theorem isPreconnected_preimage_of_closed_surjective_of_subsingleton_fibers
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedMap f) (hs : Function.Surjective f)
    {A : Set Y} (hA : IsPreconnected A)
    (hinj : ∀ y ∈ A, (f ⁻¹' {y}).Subsingleton) : IsPreconnected (f ⁻¹' A) := by
  let g : (f ⁻¹' A) → A := A.restrictPreimage f
  have hg : Function.Injective g := by
    intro x y hxy
    exact Subtype.ext (hinj (f x.val) x.property rfl (congrArg Subtype.val hxy).symm)
  let : PreconnectedSpace A := Subtype.preconnectedSpace hA
  have hp : IsPreconnected (univ : Set (f ⁻¹' A)) := by
    simpa using isPreconnected_univ.preimage_of_isClosedMap hg (hf.restrictPreimage A)
      (show (univ : Set A) ⊆ range g from fun y _ ↦ (hs.restrictPreimage A) y)
  exact isPreconnected_iff_preconnectedSpace.mpr ⟨hp⟩

private theorem isClopen_image_of_saturated_closed_map
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedMap f) (hs : Function.Surjective f)
    {U : Set X} (hU : IsClopen U)
    (hsat : ∀ x y, f x = f y → x ∈ U → y ∈ U) : IsClopen (f '' U) := by
  have heq : f '' Uᶜ = (f '' U)ᶜ := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩ ⟨z, hz, hzx⟩
      exact hx (hsat z x hzx hz)
    · intro hy
      obtain ⟨x, rfl⟩ := hs y
      exact ⟨x, fun hx ↦ hy ⟨x, hx, rfl⟩, rfl⟩
  have hopen := (hf Uᶜ hU.compl.isClosed).isOpen_compl
  rw [heq, compl_compl] at hopen
  exact ⟨hf U hU.isClosed, hopen⟩

/-- A closed surjection from a normal totally disconnected space cannot have a
nondegenerate connected T₁ target if only finitely many fibers are nonsingleton
and all fibers are compact and countable. -/
theorem subsingleton_of_closed_surjective_of_finite_compact_countable_fibers
    {X Y : Type*} [TopologicalSpace X] [NormalSpace X] [TotallyDisconnectedSpace X]
    [TopologicalSpace Y] [T1Space Y] [PreconnectedSpace Y]
    {f : X → Y} (hf : IsClosedMap f) (hs : Function.Surjective f)
    (hc : ∀ y, IsCompact (f ⁻¹' {y})) (hcount : ∀ y, (f ⁻¹' {y}).Countable)
    {D : Set Y} (hD : D.Finite)
    (hinj : ∀ y ∉ D, (f ⁻¹' {y}).Subsingleton) : Subsingleton Y := by
  classical
  by_contra hnon
  let : Nontrivial Y := not_subsingleton_iff_nontrivial.mp hnon
  obtain ⟨a⟩ := (inferInstance : Nonempty Y)
  let E : Set Y := insert a D
  let F : Set X := f ⁻¹' E
  have hE : E.Finite := hD.insert a
  have hF_eq : F = ⋃ y ∈ E, f ⁻¹' {y} := by ext x; simp [F]
  have hFc : IsCompact F := by
    rw [hF_eq]
    exact hE.isCompact_biUnion fun y _ ↦ hc y
  have hFcount : F.Countable := by
    rw [hF_eq]
    exact hE.countable.biUnion fun y _ ↦ hcount y
  have hFuniv : F = univ := eq_univ_of_compact_countable_hits_clopen hFc hFcount (by
    intro U hU hUne
    by_contra hmiss
    have hUF : Disjoint U F := disjoint_iff_inter_eq_empty.mpr
      (Set.not_nonempty_iff_eq_empty.mp hmiss)
    have hsat : ∀ x y, f x = f y → x ∈ U → y ∈ U := by
      intro x y hxy hx
      have hxE : f x ∉ E := fun hxF ↦ disjoint_left.mp hUF hx hxF
      have hsub := hinj (f x) (fun hxD ↦ hxE (mem_insert_of_mem a hxD))
      have he : x = y := hsub rfl hxy.symm
      exact he ▸ hx
    have himg : f '' U = univ :=
      IsClopen.eq_univ (isClopen_image_of_saturated_closed_map hf hs hU hsat)
        (hUne.image f)
    obtain ⟨x, hx, hxa⟩ := (show a ∈ f '' U by rw [himg]; trivial)
    exact disjoint_left.mp hUF hx (show x ∈ F by simp [F, E, hxa]))
  have hEu : E = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hs y
    exact show x ∈ F from hFuniv ▸ mem_univ x
  have hfin : (univ : Set Y).Finite := hEu ▸ hE
  have hsub : (univ : Set Y).Subsingleton :=
    isPreconnected_univ.isDiscrete_iff_subsingleton.mp hfin.isDiscrete
  exact hnon ⟨fun x y ↦ hsub (mem_univ x) (mem_univ y)⟩

/-- Under a closed surjection with finitely many compact countable exceptional
fibers, a nondegenerate connected set has a preimage which is not totally
disconnected, when the domain is metrizable. -/
theorem not_isTotallyDisconnected_preimage_of_finite_compact_countable_fibers
    {X Y : Type*} [MetricSpace X] [TopologicalSpace Y] [T1Space Y]
    {f : X → Y} (hf : IsClosedMap f) (hs : Function.Surjective f)
    (hc : ∀ y, IsCompact (f ⁻¹' {y})) (hcount : ∀ y, (f ⁻¹' {y}).Countable)
    {D : Set Y} (hD : D.Finite)
    (hinj : ∀ y ∉ D, (f ⁻¹' {y}).Subsingleton)
    {A : Set Y} (hA : IsPreconnected A) (hAns : ¬A.Subsingleton) :
    ¬IsTotallyDisconnected (f ⁻¹' A) := by
  intro htd
  let P : Set X := f ⁻¹' A
  let g : P → A := A.restrictPreimage f
  let : TotallyDisconnectedSpace P := totallyDisconnectedSpace_subtype_iff.mpr htd
  let : PreconnectedSpace A := Subtype.preconnectedSpace hA
  have hgc : ∀ y : A, IsCompact (g ⁻¹' {y}) := by
    intro y
    apply IsEmbedding.subtypeVal.isCompact_iff.mpr
    convert hc y.val using 1
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact congrArg Subtype.val hz
    · intro hx
      refine ⟨⟨x, ?_⟩, ?_, rfl⟩
      · change f x ∈ A
        exact hx ▸ y.property
      · exact Subtype.ext hx
  have hgcount : ∀ y : A, (g ⁻¹' {y}).Countable := by
    intro y
    apply (hcount y.val).preimage Subtype.val_injective |>.mono
    intro x hx
    exact congrArg Subtype.val hx
  have hgsub : ∀ y : A, y ∉ Subtype.val ⁻¹' D → (g ⁻¹' {y}).Subsingleton := by
    intro y hy x hx z hz
    exact Subtype.ext (hinj y.val hy (congrArg Subtype.val hx) (congrArg Subtype.val hz))
  have hsub : Subsingleton A :=
    subsingleton_of_closed_surjective_of_finite_compact_countable_fibers
      (f := g) (hf.restrictPreimage A) (hs.restrictPreimage A) hgc hgcount
      (hD.preimage Subtype.val_injective.injOn) hgsub
  exact hAns (fun x hx y hy ↦ congrArg Subtype.val
    (@Subsingleton.elim A hsub ⟨x, hx⟩ ⟨y, hy⟩))

/-- A continuous closed surjection with finitely many compact countable
exceptional fibers preserves biconnectedness from a metrizable domain. -/
theorem biconnectedSpace_of_closed_surjective_of_finite_compact_countable_fibers
    {X Y : Type*} [MetricSpace X] [BiconnectedSpace X]
    [TopologicalSpace Y] [T1Space Y]
    {f : X → Y} (hcont : Continuous f) (hf : IsClosedMap f)
    (hs : Function.Surjective f)
    (hc : ∀ y, IsCompact (f ⁻¹' {y})) (hcount : ∀ y, (f ⁻¹' {y}).Countable)
    {D : Set Y} (hD : D.Finite)
    (hinj : ∀ y ∉ D, (f ⁻¹' {y}).Subsingleton) : BiconnectedSpace Y := by
  let : PreconnectedSpace Y := preconnectedSpace_of_surjective hs hcont
  refine ⟨fun A B hA hB hAB _ ↦ ?_⟩
  by_contra h
  push Not at h
  have hA' := not_isTotallyDisconnected_preimage_of_finite_compact_countable_fibers
    hf hs hc hcount hD hinj hA h.1.not_subsingleton
  have hB' := not_isTotallyDisconnected_preimage_of_finite_compact_countable_fibers
    hf hs hc hcount hD hinj hB h.2.not_subsingleton
  rw [IsTotallyDisconnected] at hA' hB'
  push Not at hA' hB'
  obtain ⟨C, hCA, hCc, hCn⟩ := hA'
  obtain ⟨E, hEB, hEc, hEn⟩ := hB'
  have hCE : Disjoint C E := (hAB.preimage f).mono hCA hEB
  exact (BiconnectedSpace.subsingleton_or_subsingleton hCc hEc hCE).elim
    hCn.not_subsingleton hEn.not_subsingleton

/-- Total disconnectedness is equivalent upstairs and downstairs under a
continuous closed surjection with finitely many compact countable exceptional
fibers and a metrizable domain. -/
theorem isTotallyDisconnected_preimage_iff_of_finite_compact_countable_fibers
    {X Y : Type*} [MetricSpace X] [TopologicalSpace Y] [T1Space Y]
    {f : X → Y} (hcont : Continuous f) (hf : IsClosedMap f)
    (hs : Function.Surjective f)
    (hc : ∀ y, IsCompact (f ⁻¹' {y})) (hcount : ∀ y, (f ⁻¹' {y}).Countable)
    {D : Set Y} (hD : D.Finite)
    (hinj : ∀ y ∉ D, (f ⁻¹' {y}).Subsingleton) (A : Set Y) :
    IsTotallyDisconnected (f ⁻¹' A) ↔ IsTotallyDisconnected A := by
  constructor
  · intro htd C hCA hCc
    by_contra hns
    exact not_isTotallyDisconnected_preimage_of_finite_compact_countable_fibers
      hf hs hc hcount hD hinj hCc hns
      (fun E hE hEc ↦ htd E (hE.trans (preimage_mono hCA)) hEc)
  · intro htd C hCA hCc x hx y hy
    have himg : IsPreconnected (f '' C) := hCc.image f hcont.continuousOn
    have hsub : (f '' C).Subsingleton := htd _ (by
      rintro z ⟨w, hw, rfl⟩
      exact hCA hw) himg
    have hCfib : C ⊆ f ⁻¹' {f x} := by
      intro z hz
      exact hsub ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
    exact (hcount (f x)).isTotallyDisconnected C hCfib hCc hx hy

end TopologyByExample
