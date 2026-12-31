/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AsphericalMaps.Lift
import all TopologyByExample.Theorems.CWTorus
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Uniqueness up to homotopy for equivariant lifts

Over a compact Hausdorff space, use successive contractions supported
in trivializing neighbourhoods to deform an equivariant lift to a
canonical endpoint. The same contraction works on all lifts with the
prescribed homomorphism, so their projections are homotopic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.CoverComparison

open Set Function Topology
open scoped unitInterval

variable {X Y E F G H : Type*} [TopologicalSpace E] [TopologicalSpace F]
  [TopologicalSpace X] [TopologicalSpace Y] [Group G] [Group H]
  [MulAction G E] [MulAction H F] {p : E → X} {q : F → Y}
  [CompactSpace X] [T2Space X] [ContractibleSpace F]

/-- Maps of the base spaces with lifts equivariant for the same group
homomorphism are homotopic when the source base is compact Hausdorff
and the target covering space is contractible. -/
theorem homotopic_of_lifts (hp : IsQuotientCoveringMap p G) (hq : IsQuotientCoveringMap q H)
    (φ : G →* H) (f g : C(X, Y)) (a b : C(E, F))
    (ha : ∀ (u : G) x, a (u • x) = φ u • a x)
    (hb : ∀ (u : G) x, b (u • x) = φ u • b x)
    (hf : ∀ x, q (a x) = f (p x)) (hg : ∀ x, q (b x) = g (p x)) :
    f.Homotopic g := by
  have := hq.toContinuousConstSMul
  obtain ⟨L, h₀, he, h₁⟩ := collapse (F := F) hp φ
  let P : C(I × E, I × X) := ⟨Prod.map id p, continuous_id.prodMap hp.continuous⟩
  have hP : IsQuotientMap P :=
    (IsOpenQuotientMap.id.prodMap hp.isOpenQuotientMap).isQuotientMap
  have deform (r : C(X, Y)) (v : C(E, F)) (hv : ∀ (u : G) x, v (u • x) = φ u • v x)
      (hr : ∀ x, q (v x) = r (p x)) :
      ∃ s : C(X, Y), r.Homotopic s ∧ ∀ x, s (p x) = q (L (1, x, a x)) := by
    let D : C(I × E, Y) := ⟨fun z ↦ q (L (z.1, z.2, v z.2)),
      hq.continuous.comp (L.continuous.comp
        (continuous_fst.prodMk (continuous_snd.prodMk (v.continuous.comp continuous_snd))))⟩
    have h : FactorsThrough D P := by
      rintro ⟨t, x⟩ ⟨s, y⟩ h
      change (t, p x) = (s, p y) at h
      obtain ⟨rfl, hxy⟩ := Prod.mk.inj h
      obtain ⟨u, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp hxy
      change q (L (t, u • y, v (u • y))) = q (L (t, y, v y))
      rw [hv, he, hq.map_smul]
    let T := hP.lift D h
    have ht (t : I) (x : E) : T (t, p x) = q (L (t, x, v x)) :=
      DFunLike.congr_fun (hP.lift_comp D h) (t, x)
    refine ⟨⟨fun x ↦ T (1, x), T.continuous.comp (continuous_const.prodMk continuous_id)⟩,
      ⟨{ toContinuousMap := T, map_zero_left := ?_, map_one_left := fun _ ↦ rfl }⟩,
      fun x ↦ (ht 1 x).trans (congrArg q (h₁ x (mem_univ _) _ _))⟩
    intro z
    obtain ⟨x, rfl⟩ := hp.surjective z
    exact (ht 0 x).trans ((congrArg q (h₀ x (v x))).trans (hr x))
  obtain ⟨s, hs, hs'⟩ := deform f a ha hf
  obtain ⟨t, ht, ht'⟩ := deform g b hb hg
  have heq : s = t := ContinuousMap.ext fun y ↦ by
    obtain ⟨x, rfl⟩ := hp.surjective y
    exact (hs' x).trans (ht' x).symm
  subst t
  exact hs.trans ht.symm

assert_standard_axioms homotopic_of_lifts

end TopologyByExample.CWComplexes.CoverComparison
