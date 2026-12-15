/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient

/-!
# Intermediate coverings

If a regular covering has group $G$, the orbit space for any subgroup $H$ of $G$
is an intermediate cover, even if $H$ is not normal. Its sheets are the images
of the original sheets, with equal images counted only once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.CWComplexes

universe u

variable {E X B G : Type u} [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace B]
    [Group G] [MulAction G E] {p : E → X} {q : E → B} {r : B → X}

private lemma covering_sheets (ho : IsOpenMap r) (hc : Continuous r) {V : Set X} (hv : IsOpen V)
    {x : X} (hx : x ∈ V) (S : G → Set B) (hs : ∀ g, IsOpen (S g))
    (hi : ∀ g, InjOn r (S g)) (hu : ∀ g, SurjOn r (S g) V)
    (hd : ∀ g h, (S g ∩ S h).Nonempty → S g = S h)
    (he : r ⁻¹' V ⊆ ⋃ g, S g) : IsEvenlyCovered r x (r ⁻¹' {x}) := by
  have : Nonempty (X → B) := by
    obtain ⟨b, _, _⟩ := hu 1 hx
    exact ⟨fun _ ↦ b⟩
  let ι := ↥(range S)
  let : TopologicalSpace ι := ⊥
  have : DiscreteTopology ι := ⟨rfl⟩
  have : Nonempty ι := ⟨⟨_, 1, rfl⟩⟩
  let U : ι → Set B := fun i ↦ i.val
  have hti (i : ι) : InjOn r (U i) := by
    obtain ⟨s, g, rfl⟩ := i
    exact hi g
  have htu (i : ι) : SurjOn r (U i) V := by
    obtain ⟨s, g, rfl⟩ := i
    exact hu g
  have hw (i : ι) {W : Set X} (hW : W ⊆ V) : IsOpen W ↔ IsOpen (r ⁻¹' W ∩ U i) := by
    constructor
    · obtain ⟨s, g, rfl⟩ := i
      exact fun h ↦ (h.preimage hc).inter (hs g)
    · intro h
      have e : r '' (r ⁻¹' W ∩ U i) = W := by
        refine Subset.antisymm ?_ ?_
        · rintro _ ⟨b, ⟨hb, _⟩, rfl⟩
          exact hb
        · intro y hy
          obtain ⟨b, hb, rfl⟩ := htu i (hW hy)
          exact ⟨b, ⟨hy, hb⟩, rfl⟩
      exact e ▸ ho _ h
  have hdis : Pairwise (onFun Disjoint U) := by
    rintro ⟨_, g, rfl⟩ ⟨_, h, rfl⟩ hne
    exact disjoint_left.mpr fun x hx hy ↦ hne (Subtype.ext (hd g h ⟨x, hx, hy⟩))
  have hex : r ⁻¹' V ⊆ ⋃ i, U i := by
    intro b hb
    obtain ⟨g, hg⟩ := mem_iUnion.mp (he hb)
    exact mem_iUnion.mpr ⟨⟨S g, g, rfl⟩, hg⟩
  let t := IsOpen.trivializationDiscrete (f := r) U V hv hw hti htu hdis hex
  exact (IsEvenlyCovered.of_trivialization (t := t) hx).to_isEvenlyCovered_preimage

/-- A factor of a regular cover by a subgroup of its group is again a cover. -/
theorem covering_factor (H : Subgroup G) (hp : IsQuotientCoveringMap p G)
    (hq : IsQuotientCoveringMap q H) (hr : ∀ e, r (q e) = p e) : IsCoveringMap r := by
  have := hp.toContinuousConstSMul
  have := hp.isCancelSMul
  have hc : Continuous r := hq.toIsQuotientMap.continuous_iff.mpr
    ((show r ∘ q = p from funext hr).symm ▸ hp.continuous)
  have ho : IsOpenMap r := by
    intro W hw
    have e : r '' W = p '' (q ⁻¹' W) := by
      rw [← show r ∘ q = p from funext hr, image_comp, image_preimage_eq _ hq.surjective]
    rw [e]
    exact hp.isCoveringMap.isOpenMap _ (hw.preimage hq.continuous)
  intro x
  obtain ⟨a, rfl⟩ := hp.surjective x
  obtain ⟨D, ha, hd⟩ := hp.disjoint a
  let U := interior D
  have hinj : InjOn p U := by
    intro b hb c hc he
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp he
    have hg1 := hd g ⟨b, ⟨c, interior_subset hc, hg⟩, interior_subset hb⟩
    rw [hg1] at hg
    exact hg.symm.trans (one_smul G _)
  let S : G → Set B := fun g ↦ (fun b ↦ q (g • b)) '' U
  have hS (g : G) (b : E) : r (q (g • b)) = p b := (hr _).trans (hp.map_smul g)
  refine covering_sheets ho hc (hp.isCoveringMap.isOpenMap U isOpen_interior)
    ⟨a, mem_interior_iff_mem_nhds.mpr ha, rfl⟩ S ?_ ?_ ?_ ?_ ?_
  · intro g
    exact (hq.isCoveringMap.isOpenMap.comp (Homeomorph.smul g).isOpenMap) U isOpen_interior
  · rintro g _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩ he
    exact congrArg (fun b ↦ q (g • b)) (hinj hb hc ((hS _ _).symm.trans (he.trans (hS _ _))))
  · rintro g _ ⟨b, hb, rfl⟩
    exact ⟨_, ⟨b, hb, rfl⟩, hS g b⟩
  · rintro g k ⟨_, ⟨b, hb, rfl⟩, ⟨c, hc, he⟩⟩
    have hcb := hinj hc hb ((hS k c).symm.trans ((congrArg r he).trans (hS g b)))
    subst c
    obtain ⟨h, hh⟩ := hq.apply_eq_iff_mem_orbit.mp he
    have hk : h.val * g = k := IsCancelSMul.right_cancel _ _ b ((mul_smul _ _ _).trans hh)
    have heq : (fun b ↦ q (k • b)) = fun b ↦ q (g • b) := by
      funext b
      rw [← hk, mul_smul]
      exact hq.map_smul h
    exact congrArg (fun f ↦ f '' U) heq.symm
  · intro b hb
    obtain ⟨c, rfl⟩ := hq.surjective b
    obtain ⟨d, hd, he⟩ := hb
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp ((hr c).symm.trans he.symm)
    exact mem_iUnion.mpr ⟨g, d, hd, congrArg q hg⟩

/-- The intermediate quotient exists for every subgroup, including infinite ones. -/
theorem intermediate_cover (H : Subgroup G) (hp : IsQuotientCoveringMap p G) :
    ∃ (B : Type u) (_ : TopologicalSpace B) (q : E → B) (r : B → X),
      IsQuotientCoveringMap q H ∧ IsCoveringMap r ∧ r ∘ q = p := by
  have := hp.toContinuousConstSMul
  let B := Quotient (MulAction.orbitRel H E)
  let q : E → B := Quotient.mk _
  have hq : IsQuotientCoveringMap q H := by
    refine { toIsQuotientMap := isQuotientMap_quotient_mk'
             apply_eq_iff_mem_orbit := Quotient.eq''
             continuous_const_smul := fun g ↦ continuous_const_smul g.val
             disjoint := ?_ }
    intro e
    obtain ⟨U, hu, hd⟩ := hp.disjoint e
    exact ⟨U, hu, fun g hg ↦ Subtype.ext (hd g.val hg)⟩
  let r : B → X := Quotient.lift p (by
    rintro a b ⟨g, hg⟩
    exact (congrArg p hg).symm.trans (hp.map_smul g.val))
  exact ⟨B, inferInstance, q, r, hq, covering_factor H hp hq (r := r) (fun _ ↦ rfl), rfl⟩

end TopologyByExample.CWComplexes
