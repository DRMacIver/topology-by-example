/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp3236
public import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Liftings along a map that is given by open metric coordinates

Let `p : X → F` be a continuous surjection of a compact space and let `q i : X → M i` be maps to
completely metrizable spaces that separate the points of the fibres of `p`. Suppose that the
saturation of each open set with respect to `p` and any subfamily of the coordinates is open. Then
each map of a zero-dimensional compact space `Z` to `F` lifts to `X`, and the lifting may be
prescribed on a closed subset of `Z`.

We consider liftings of families of coordinates. By Zorn's lemma there is a maximal one. The
selection theorem of Michael for zero-dimensional spaces adds a coordinate, so the maximal family
contains all coordinates. The library uses the same argument to show that `X` is dyadic if `F` is a
point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OpenCoordinates

variable {X F Z I : Type} [TopologicalSpace X] [CompactSpace X] [TopologicalSpace F] [T2Space F]
  [TopologicalSpace Z] {M : I → Type} [∀ i, TopologicalSpace (M i)]
  {p : X → F} {q : ∀ i, X → M i} {h : Z → F} {C : Set Z} {f : C → X}

/-- The point is compatible with the given coordinates. -/
private def Comp (p : X → F) (q : ∀ i, X → M i) (h : Z → F) (S : Set (Σ i, C(Z, M i))) (z : Z)
    (x : X) : Prop := p x = h z ∧ ∀ e ∈ S, q e.1 x = e.2 z

/-- A family of coordinates that has a pointwise lifting. -/
private def Good (p : X → F) (q : ∀ i, X → M i) (h : Z → F) (f : C → X)
    (S : Set (Σ i, C(Z, M i))) : Prop :=
  (∀ z, ∃ x, Comp p q h S z x) ∧ ∀ c : C, ∀ e ∈ S, q e.1 (f c) = e.2 c

variable [∀ i, T2Space (M i)]

omit [CompactSpace X] in
private theorem isClosed_comp (hp : Continuous p) (hq : ∀ i, Continuous (q i)) (hh : Continuous h)
    (S : Set (Σ i, C(Z, M i))) : IsClosed {v : Z × X | Comp p q h S v.1 v.2} := by
  have h1 : {v : Z × X | Comp p q h S v.1 v.2} =
      {v | p v.2 = h v.1} ∩ ⋂ e ∈ S, {v | q e.1 v.2 = e.2 v.1} := by
    ext v
    simp [Comp]
  rw [h1]
  exact (isClosed_eq (hp.comp continuous_snd) (hh.comp continuous_fst)).inter
    (isClosed_biInter fun e _ ↦ isClosed_eq ((hq e.1).comp continuous_snd)
      (e.2.continuous.comp continuous_fst))

private theorem good_sUnion (hp : Continuous p) (hps : Surjective p) (hq : ∀ i, Continuous (q i))
    (hh : Continuous h) {c : Set (Set (Σ i, C(Z, M i)))} (hc : IsChain (· ⊆ ·) c)
    (hg : ∀ S ∈ c, Good p q h f S) : Good p q h f (⋃₀ c) := by
  refine ⟨fun z ↦ ?_, fun a e ⟨S, hS, he⟩ ↦ (hg S hS).2 a e he⟩
  rcases c.eq_empty_or_nonempty with rfl | hn
  · obtain ⟨x, hx⟩ := hps (h z)
    exact ⟨x, hx, by simp⟩
  have := hn.to_subtype
  let U (S : c) : Set X := {x | Comp p q h S.val z x}
  have hU (S : c) : IsClosed (U S) :=
    (isClosed_comp hp hq hh S.val).preimage (Continuous.prodMk_right z)
  have hdir : Directed (· ⊇ ·) U := by
    intro S T
    rcases hc.total S.property T.property with h | h
    · exact ⟨T, fun x hx ↦ ⟨hx.1, fun e he ↦ hx.2 e (h he)⟩, Subset.rfl⟩
    · exact ⟨S, Subset.rfl, fun x hx ↦ ⟨hx.1, fun e he ↦ hx.2 e (h he)⟩⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed U hdir
    (fun S ↦ (hg S.val S.property).1 z) (fun S ↦ (hU S).isCompact) hU
  rw [mem_iInter] at hx
  obtain ⟨S₀⟩ := this
  exact ⟨x, (hx S₀).1, fun e ⟨S, hS, he⟩ ↦ (hx ⟨S, hS⟩).2 e he⟩

variable [CompactSpace Z] [T2Space Z] [ZeroDimensionalSpace Z]
  [∀ i, IsCompletelyMetrizableSpace (M i)]

private theorem good_insert (hp : Continuous p) (hq : ∀ i, Continuous (q i))
    (hop : ∀ (s : Set I) (U : Set X), IsOpen U →
      IsOpen {x | ∃ y ∈ U, p x = p y ∧ ∀ i ∈ s, q i x = q i y})
    (hh : Continuous h) (hC : IsClosed C) (hf : Continuous f) (hfp : ∀ c, p (f c) = h c)
    {S : Set (Σ i, C(Z, M i))} (hS : Good p q h f S) (i : I) :
    ∃ u : C(Z, M i), Good p q h f (insert ⟨i, u⟩ S) := by
  classical
  let G (z : Z) : Set (M i) := q i '' {x | Comp p q h S z x}
  let R (z : Z) : Set (M i) := {y | y ∈ G z ∧ ∀ hz : z ∈ C, y = q i (f ⟨z, hz⟩)}
  have hfC (c : C) : Comp p q h S c (f c) := ⟨hfp c, hS.2 c⟩
  have hclosed := isClosed_comp hp hq hh S
  have hGc (z : Z) : IsClosed (G z) :=
    ((hclosed.preimage (Continuous.prodMk_right z)).isCompact.image (hq i)).isClosed
  have hRc (z : Z) : IsClosed (R z) := by
    have h1 : R z = G z ∩ ⋂ hz : z ∈ C, {y | y = q i (f ⟨z, hz⟩)} := by
      ext y
      simp [R]
    rw [h1]
    refine (hGc z).inter ?_
    exact isClosed_iInter fun hz ↦ isClosed_eq continuous_id continuous_const
  have hRn (z : Z) : (R z).Nonempty := by
    by_cases hz : z ∈ C
    · exact ⟨q i (f ⟨z, hz⟩), ⟨_, hfC ⟨z, hz⟩, rfl⟩, fun _ ↦ rfl⟩
    · obtain ⟨x, hx⟩ := hS.1 z
      exact ⟨q i x, ⟨x, hx, rfl⟩, fun hz' ↦ (hz hz').elim⟩
  have hGo (O : Set (M i)) (hO : IsOpen O) : IsOpen {z | (G z ∩ O).Nonempty} := by
    let W := {x | ∃ y ∈ q i ⁻¹' O, p x = p y ∧ ∀ j ∈ Sigma.fst '' S, q j x = q j y}
    have hW : IsOpen W := hop _ _ (hO.preimage (hq i))
    have h2 := ((hclosed.inter (hW.isClosed_compl.preimage
      (continuous_snd (X := Z)))).isCompact.image continuous_fst).isClosed.isOpen_compl
    convert h2 using 1
    ext z
    constructor
    · rintro ⟨_, ⟨y, hy, rfl⟩, hyO⟩ ⟨⟨t, x⟩, ⟨hm, hx⟩, he⟩
      change t = z at he
      subst t
      refine hx ⟨y, hyO, hm.1.trans hy.1.symm, ?_⟩
      rintro j ⟨e, he, rfl⟩
      exact (hm.2 e he).trans (hy.2 e he).symm
    · intro hz
      obtain ⟨x, hx⟩ := hS.1 z
      have hxW : x ∈ W := by
        by_contra hn
        exact hz ⟨(z, x), ⟨hx, hn⟩, rfl⟩
      obtain ⟨y, hy, hpy, he⟩ := hxW
      exact ⟨q i y, ⟨y, ⟨hpy.symm.trans hx.1,
        fun e eh ↦ (he e.1 ⟨e, eh, rfl⟩).symm.trans (hx.2 e eh)⟩, rfl⟩, hy⟩
  have hRo (O : Set (M i)) (hO : IsOpen O) : IsOpen {z | (R z ∩ O).Nonempty} := by
    have h1 : IsClosed (((↑) : C → Z) '' {c | q i (f c) ∉ O}) :=
      hC.isClosedEmbedding_subtypeVal.isClosedMap _
        (hO.isClosed_compl.preimage ((hq i).comp hf))
    convert (hGo O hO).inter h1.isOpen_compl using 1
    ext z
    constructor
    · rintro ⟨y, ⟨hy, hyC⟩, hyO⟩
      refine ⟨⟨y, hy, hyO⟩, ?_⟩
      rintro ⟨c, hc, rfl⟩
      exact hc (hyC c.property ▸ hyO)
    · rintro ⟨⟨y, hy, hyO⟩, hz⟩
      by_cases hzC : z ∈ C
      · refine ⟨q i (f ⟨z, hzC⟩), ⟨⟨_, hfC ⟨z, hzC⟩, rfl⟩, fun _ ↦ rfl⟩, ?_⟩
        by_contra hn
        exact hz ⟨⟨z, hzC⟩, hn, rfl⟩
      · exact ⟨y, ⟨hy, fun hz' ↦ (hzC hz').elim⟩, hyO⟩
  let _ := upgradeIsCompletelyMetrizable (M i)
  obtain ⟨u, hu⟩ := Solutions.TbeOp3236.clopen_selection R hRo hRn hRc
  refine ⟨u, fun z ↦ ?_, fun c e he ↦ ?_⟩
  · obtain ⟨x, hx, hxu⟩ := (hu z).1
    exact ⟨x, hx.1, fun e he ↦ he.elim (fun he ↦ he ▸ hxu) (hx.2 e)⟩
  · rcases he with rfl | he
    · exact ((hu c).2 c.property).symm
    · exact hS.2 c e he

/-- Liftings of maps of zero-dimensional compact spaces that extend a given lifting. -/
theorem exists_lift (hp : Continuous p) (hps : Surjective p)
    (hq : ∀ i, Continuous (q i)) (hsep : ∀ x y, p x = p y → (∀ i, q i x = q i y) → x = y)
    (hop : ∀ (s : Set I) (U : Set X), IsOpen U →
      IsOpen {x | ∃ y ∈ U, p x = p y ∧ ∀ i ∈ s, q i x = q i y})
    (hh : Continuous h) (hC : IsClosed C) (hf : Continuous f) (hfp : ∀ c, p (f c) = h c) :
    ∃ g : Z → X, Continuous g ∧ (∀ z, p (g z) = h z) ∧ ∀ c : C, g c = f c := by
  obtain ⟨S, hS, hmax⟩ := zorn_subset {S | Good p q h f S} fun c hc hh' ↦
    ⟨⋃₀ c, good_sUnion hp hps hq hh hh' hc, fun _ ↦ subset_sUnion_of_mem⟩
  have pick (i : I) : ∃ u : C(Z, M i), (⟨i, u⟩ : Σ i, C(Z, M i)) ∈ S := by
    obtain ⟨u, hu⟩ := good_insert hp hq hop hh hC hf hfp hS i
    exact ⟨u, hmax hu (subset_insert _ _) (mem_insert _ _)⟩
  choose u hu using pick
  choose g hg using hS.1
  have hgu (i : I) (z : Z) : q i (g z) = u i z := (hg z).2 _ (hu i)
  let E : X → F × ∀ i, M i := fun x ↦ (p x, fun i ↦ q i x)
  have hE : IsClosedEmbedding E := (hp.prodMk (continuous_pi hq)).isClosedEmbedding
    fun x y hxy ↦ hsep x y (congrArg Prod.fst hxy) fun i ↦ congrFun (congrArg Prod.snd hxy) i
  refine ⟨g, hE.isEmbedding.continuous_iff.2 ?_, fun z ↦ (hg z).1, fun c ↦ hsep _ _
    ((hg c).1.trans (hfp c).symm) fun i ↦ (hgu i c).trans (hS.2 c _ (hu i)).symm⟩
  exact (hh.congr fun z ↦ (hg z).1.symm).prodMk
    (continuous_pi fun i ↦ (u i).continuous.congr fun z ↦ (hgu i z).symm)

end TopologyByExample.OpenProblems.Resolved.OpenCoordinates
