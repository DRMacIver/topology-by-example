/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.RFactorizable.Reflection
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# `ℝ`-factorizable paratopological groups

A paratopological group `G` is *`ℝ`-factorizable* if every continuous `f : G → ℝ` factors as
`f = g ∘ π`, where `π` is a continuous homomorphism of `G` onto a second-countable
paratopological group `H` and `g : H → ℝ` is continuous. Requiring `H` to be `T₁`, Hausdorff, or
regular and `T₁` gives the notions of `ℝ₁`-, `ℝ₂`- and `ℝ₃`-factorizability of Sanchis and
Tkachenko (`IsROneFactorizableParatop`, `IsRTwoFactorizableParatop`,
`IsRThreeFactorizableParatop`).

We prove that all four notions coincide, a theorem of Xie, Lin and Tkachenko: a factorization
through any second-countable paratopological group `H` can be pushed on to the regular
reflection of `H` (`TopologyByExample.RegularReflection`), which is a regular `T₁`
second-countable paratopological group.

We then prove that `ℝ`-factorizability passes to quotients: if `q : G →* H` is a surjective
homomorphism and a quotient map (for instance a continuous open surjective homomorphism), and `G`
is `ℝ`-factorizable, then so is `H`. No separation axiom is needed on `G` or `H`. Given
`f : H → ℝ`, factor `f ∘ q = g ∘ π` through `π : G → K`; then `g` is constant on the cosets of
the normal subgroup `π (ker q)`, so `f` factors through `K ⧸ π (ker q)`, which is again a
second-countable paratopological group. With the coincidence theorem, the same holds for `ℝ₁`,
`ℝ₂` and `ℝ₃`. This is a theorem of Peng and Zhang (for continuous open homomorphisms).

## Main definitions

* `TopologyByExample.RFactorizable.IsRFactorizableParatop`: factorization through
  second-countable paratopological groups with no separation axiom.

## Main results

* `TopologyByExample.RFactorizable.IsRFactorizableParatop.isRThreeFactorizableParatop`:
  `ℝ`-factorizable implies `ℝ₃`-factorizable.
* `TopologyByExample.RFactorizable.isROneFactorizableParatop_iff`,
  `isRTwoFactorizableParatop_iff`, `isRThreeFactorizableParatop_iff`: the coincidence theorem.
* `TopologyByExample.RFactorizable.IsRFactorizableParatop.of_isQuotientMap` and its `ℝ₁`, `ℝ₂`,
  `ℝ₃` versions: quotients of factorizable groups are factorizable.

## References

* M. Sanchis, M. Tkachenko, *`ℝ`-factorizable paratopological groups*, Topology Appl. 157
  (2010), 800–808.
* L.-H. Xie, S. Lin, M. Tkachenko, *Factorization properties of paratopological groups*,
  Topology Appl. 160 (2013), 1902–1917, Theorem 3.8.
* L.-X. Peng, P. Zhang, *`ℝ`-factorizable, simply sm-factorizable paratopological groups and
  their quotients*, Topology Appl. 258 (2019), 378–391, Theorem 1.7.
* L.-H. Xie, P.-F. Yan, *The continuous d-open homomorphism images and subgroups of
  `ℝ`-factorizable paratopological groups*, arXiv:1905.09577 (2019), Theorem 1.2 and
  Corollary 2.8, which state the two theorems above.

The papers of Xie, Lin and Tkachenko and of Peng and Zhang were not obtained; the statements are
taken from Xie and Yan, and the proofs here were written directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.RFactorizable

/-- The library's `IsParatopologicalGroup` is Mathlib's `ContinuousMul`. -/
theorem isParatopologicalGroup_iff_continuousMul {G : Type*} [Group G] [TopologicalSpace G] :
    IsParatopologicalGroup G ↔ ContinuousMul G :=
  ⟨fun h => ⟨h⟩, fun h => h.continuous_mul⟩

/-- A paratopological group `G` is *`ℝ`-factorizable* if every continuous `f : G → ℝ` factors
through a continuous surjective homomorphism onto a second-countable paratopological group, with
no separation axiom imposed on that group. -/
def IsRFactorizableParatop (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : G → ℝ, Continuous f →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (g : H → ℝ),
      IsParatopologicalGroup H ∧ SecondCountableTopology H ∧
      Continuous π ∧ Function.Surjective π ∧ Continuous g ∧ ∀ x : G, f x = g (π x)

variable {G : Type} [Group G] [TopologicalSpace G]

/-- **Xie–Lin–Tkachenko**: an `ℝ`-factorizable paratopological group is `ℝ₃`-factorizable. A
factorization through `H` is pushed on to the regular reflection of `H`. -/
theorem IsRFactorizableParatop.isRThreeFactorizableParatop (hG : IsRFactorizableParatop G) :
    IsRThreeFactorizableParatop G := by
  intro f hf
  obtain ⟨H, _, _, π, g, hH, _, hπ, hπs, hg, hfg⟩ := hG f hf
  have : ContinuousMul H := ⟨hH⟩
  exact ⟨RegularReflection H, inferInstance, inferInstance, RegularReflection.mk.comp π,
    RegularReflection.lift g hg, continuous_mul, inferInstance, inferInstance, inferInstance,
    RegularReflection.continuous_mk.comp hπ, RegularReflection.surjective_mk.comp hπs,
    RegularReflection.continuous_lift hg, fun x => hfg x⟩

/-- An `ℝ₃`-factorizable paratopological group is `ℝ₂`-factorizable. -/
theorem IsRThreeFactorizableParatop.isRTwoFactorizableParatop
    (hG : IsRThreeFactorizableParatop G) : IsRTwoFactorizableParatop G := by
  intro f hf
  obtain ⟨H, _, _, π, g, hH, _, _, _, hπ, hπs, hg, hfg⟩ := hG f hf
  exact ⟨H, inferInstance, inferInstance, π, g, hH, inferInstance, inferInstance, hπ, hπs, hg,
    hfg⟩

/-- An `ℝ₂`-factorizable paratopological group is `ℝ₁`-factorizable. -/
theorem IsRTwoFactorizableParatop.isROneFactorizableParatop
    (hG : IsRTwoFactorizableParatop G) : IsROneFactorizableParatop G := by
  intro f hf
  obtain ⟨H, _, _, π, g, hH, _, _, hπ, hπs, hg, hfg⟩ := hG f hf
  exact ⟨H, inferInstance, inferInstance, π, g, hH, inferInstance, inferInstance, hπ, hπs, hg,
    hfg⟩

/-- An `ℝ₁`-factorizable paratopological group is `ℝ`-factorizable. -/
theorem IsROneFactorizableParatop.isRFactorizableParatop
    (hG : IsROneFactorizableParatop G) : IsRFactorizableParatop G := by
  intro f hf
  obtain ⟨H, _, _, π, g, hH, _, _, hπ, hπs, hg, hfg⟩ := hG f hf
  exact ⟨H, inferInstance, inferInstance, π, g, hH, inferInstance, hπ, hπs, hg, hfg⟩

/-- `ℝ₁`-factorizability is `ℝ`-factorizability. -/
theorem isROneFactorizableParatop_iff :
    IsROneFactorizableParatop G ↔ IsRFactorizableParatop G :=
  ⟨IsROneFactorizableParatop.isRFactorizableParatop, fun h =>
    IsRTwoFactorizableParatop.isROneFactorizableParatop
      (IsRThreeFactorizableParatop.isRTwoFactorizableParatop
        (IsRFactorizableParatop.isRThreeFactorizableParatop h))⟩

/-- `ℝ₂`-factorizability is `ℝ`-factorizability. -/
theorem isRTwoFactorizableParatop_iff :
    IsRTwoFactorizableParatop G ↔ IsRFactorizableParatop G :=
  ⟨fun h => IsROneFactorizableParatop.isRFactorizableParatop
      (IsRTwoFactorizableParatop.isROneFactorizableParatop h), fun h =>
    IsRThreeFactorizableParatop.isRTwoFactorizableParatop
      (IsRFactorizableParatop.isRThreeFactorizableParatop h)⟩

/-- `ℝ₃`-factorizability is `ℝ`-factorizability. -/
theorem isRThreeFactorizableParatop_iff :
    IsRThreeFactorizableParatop G ↔ IsRFactorizableParatop G :=
  ⟨fun h => IsROneFactorizableParatop.isRFactorizableParatop
      (IsRTwoFactorizableParatop.isROneFactorizableParatop
        (IsRThreeFactorizableParatop.isRTwoFactorizableParatop h)),
    IsRFactorizableParatop.isRThreeFactorizableParatop⟩

section Quotient

variable {H : Type} [Group H] [TopologicalSpace H]

/-- **Peng–Zhang**: the image of an `ℝ`-factorizable paratopological group under a surjective
homomorphism which is a quotient map is `ℝ`-factorizable. No separation axiom is assumed. -/
theorem IsRFactorizableParatop.of_isQuotientMap (hG : IsRFactorizableParatop G) (q : G →* H)
    (hq : IsQuotientMap q) : IsRFactorizableParatop H := by
  intro f hf
  obtain ⟨K, _, _, π, g, hK, _, hπ, hπs, hg, hfg⟩ := hG (f ∘ q) (hf.comp hq.continuous)
  have : ContinuousMul K := ⟨hK⟩
  set S : Subgroup K := q.ker.map π
  have : S.Normal := q.normal_ker.map π hπs
  -- `g` is constant on the cosets of `S`.
  have hgS : ∀ k s, s ∈ S → g (k * s) = g k := by
    rintro k _ ⟨n, hn, rfl⟩
    obtain ⟨x, rfl⟩ := hπs k
    rw [← map_mul, ← hfg, ← hfg]
    simp [(MonoidHom.mem_ker).1 hn]
  -- The induced continuous function on `K ⧸ S`.
  let g' : K ⧸ S → ℝ := Quotient.lift g fun a b hab => by
    have : a⁻¹ * b ∈ S := QuotientGroup.leftRel_apply.1 hab
    rw [← hgS a _ this, mul_inv_cancel_left]
  have hg' : Continuous g' := (QuotientGroup.isQuotientMap_mk S).continuous_iff.2 hg
  -- Points of `G` with the same image in `H` have the same image in `K ⧸ S`.
  have hwd : ∀ x y : G, q x = q y → (π x : K ⧸ S) = π y := by
    intro x y hxy
    refine QuotientGroup.eq.2 ⟨x⁻¹ * y, ?_, by simp⟩
    rw [SetLike.mem_coe, MonoidHom.mem_ker, map_mul, map_inv, hxy, inv_mul_cancel]
  have hqs := hq.surjective
  let φfun : H → K ⧸ S := fun h => (π (Function.surjInv hqs h) : K ⧸ S)
  have hφq : ∀ x, φfun (q x) = π x := fun x => hwd _ _ (Function.surjInv_eq hqs _)
  let φ : H →* K ⧸ S :=
    { toFun := φfun
      map_one' := by
        rw [← map_one q, hφq, map_one, QuotientGroup.mk_one]
      map_mul' := by
        intro a b
        obtain ⟨x, rfl⟩ := hqs a
        obtain ⟨y, rfl⟩ := hqs b
        rw [← map_mul, hφq, hφq, hφq, map_mul, QuotientGroup.mk_mul] }
  have hφ : Continuous φ := by
    refine hq.continuous_iff.2 ?_
    have : (φ ∘ q : G → K ⧸ S) = (fun x => (π x : K ⧸ S)) := funext hφq
    rw [this]
    exact QuotientGroup.continuous_mk.comp hπ
  have hφs : Function.Surjective φ := by
    intro z
    obtain ⟨k, rfl⟩ := QuotientGroup.mk_surjective z
    obtain ⟨x, rfl⟩ := hπs k
    exact ⟨q x, hφq x⟩
  refine ⟨K ⧸ S, inferInstance, inferInstance, φ, g', continuous_mul, inferInstance, hφ, hφs,
    hg', fun h => ?_⟩
  obtain ⟨x, rfl⟩ := hqs h
  change f (q x) = g' (φfun (q x))
  rw [hφq]
  exact hfg x

/-- The image of an `ℝ₁`-factorizable paratopological group under a surjective homomorphism which
is a quotient map is `ℝ₁`-factorizable. -/
theorem IsROneFactorizableParatop.of_isQuotientMap (hG : IsROneFactorizableParatop G)
    (q : G →* H) (hq : IsQuotientMap q) : IsROneFactorizableParatop H :=
  isROneFactorizableParatop_iff.2 <|
    (isROneFactorizableParatop_iff.1 hG).of_isQuotientMap q hq

/-- The image of an `ℝ₂`-factorizable paratopological group under a surjective homomorphism which
is a quotient map is `ℝ₂`-factorizable. -/
theorem IsRTwoFactorizableParatop.of_isQuotientMap (hG : IsRTwoFactorizableParatop G)
    (q : G →* H) (hq : IsQuotientMap q) : IsRTwoFactorizableParatop H :=
  isRTwoFactorizableParatop_iff.2 <|
    (isRTwoFactorizableParatop_iff.1 hG).of_isQuotientMap q hq

/-- The image of an `ℝ₃`-factorizable paratopological group under a surjective homomorphism which
is a quotient map is `ℝ₃`-factorizable. -/
theorem IsRThreeFactorizableParatop.of_isQuotientMap (hG : IsRThreeFactorizableParatop G)
    (q : G →* H) (hq : IsQuotientMap q) : IsRThreeFactorizableParatop H :=
  isRThreeFactorizableParatop_iff.2 <|
    (isRThreeFactorizableParatop_iff.1 hG).of_isQuotientMap q hq

end Quotient

end TopologyByExample.RFactorizable
