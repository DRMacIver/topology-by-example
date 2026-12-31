/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Labels
public import Mathlib.GroupTheory.GroupAction.Basic

/-!
# Counting orbits of a diagonal product

For a surjection onto a group acting freely on the first set,
choose a representative there. The residual ambiguity in the
second set is exactly the action of the kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Extension

variable {G T D : Type} [Group G] [Group T] [Group D]
  (p : T →* G) (q : T →* D) (K : Subgroup D)

/-- The kernel of the first projection acts through the specified subgroup. -/
structure Fibre : Prop where
  /-- All first coordinates are attained. -/
  onto : Function.Surjective p
  /-- A trivial first coordinate gives a second coordinate in the subgroup. -/
  mem : ∀ g, p g = 1 → q g ∈ K
  /-- Every element of the subgroup is attained in the kernel. -/
  lift : ∀ k : K, ∃ g, p g = 1 ∧ q g = k.val

variable {p q K} {S U : Type} [MulAction G S] [IsCancelSMul G S] [Finite (Orbits G S)]

/-- Label pairs by a first orbit and a second orbit under the kernel. -/
def pairLabels (F : Fibre p q K) (a : D → U → U)
    (a₁ : ∀ x, a 1 x = x) (a₂ : ∀ g h x, a (g * h) x = a g (a h x))
    (L : Labels (fun k : K ↦ a k.val)) :
    Labels (fun g ↦ Prod.map (fun s : S ↦ p g • s) (a (q g))) := by
  let I := Orbits G S × L.I
  let r (i : I) : S × U := (i.1.out, L.rep i.2)
  let m (g : T) := Prod.map (fun s : S ↦ p g • s) (a (q g))
  have hm (g h : T) (x) : m (g * h) x = m g (m h x) := by
    simp only [m, Prod.map, map_mul, mul_smul, a₂]
  have hi (g : T) (x) : m g (m g⁻¹ x) = x := by
    rw [← hm, mul_inv_cancel]
    simp [m, Prod.map, a₁]
  have onto (x : S × U) : ∃ i g, m g (r i) = x := by
    let i := orbitOf G x.1
    obtain ⟨w, hw⟩ := (orbitOf_eq G x.1 i.out).mp (Quotient.out_eq _).symm
    obtain ⟨g, rfl⟩ := F.onto w
    let y := (m g⁻¹ x).2
    obtain ⟨k, hk⟩ := (L.eq y (L.rep (L.π y))).mp (L.section_eq _).symm
    obtain ⟨u, hu, he⟩ := F.lift k
    refine ⟨(i, L.π y), g * u, ?_⟩
    rw [hm]
    exact Prod.ext (by
      change p g • p u • i.out = x.1
      rw [hu, one_smul, hw]) (by
      change a (q g) (a (q u) (L.rep (L.π y))) = _
      rw [he, hk]
      exact congrArg Prod.snd (hi g x))
  have unique (i j : I) (g) (h : m g (r j) = r i) : i = j := by
    have he : p g • j.1.out = i.1.out := congrArg Prod.fst h
    have hij : i.1 = j.1 := by
      have hs := (orbitOf_eq G _ _).mpr ⟨_, he⟩
      exact (Quotient.out_eq i.1).symm.trans (hs.trans (Quotient.out_eq j.1))
    rw [hij] at he
    have hg := F.mem g (isCancelSMul_iff_eq_one_of_smul_eq.mp inferInstance _ _ he)
    have hs : L.π (L.rep i.2) = L.π (L.rep j.2) :=
      (L.eq _ _).mpr ⟨⟨q g, hg⟩, congrArg Prod.snd h⟩
    exact Prod.ext hij ((L.section_eq _).symm.trans (hs.trans (L.section_eq _)))
  choose f w hw using onto
  have mem (x) : m (w x)⁻¹ x = r (f x) := by
    conv_lhs => arg 2; rw [← hw x]
    simpa only [inv_inv] using hi (w x)⁻¹ (r (f x))
  refine ⟨I, f, r, fun i ↦ (unique _ _ _ (hw (r i))).symm, fun x y ↦ ⟨?_, ?_⟩⟩
  · intro h
    refine ⟨w x * (w y)⁻¹, ?_⟩
    change m _ y = x
    rw [hm, mem, ← h, hw]
  rintro ⟨g, rfl⟩
  change f (m g y) = f y
  apply unique _ _ ((w (m g y))⁻¹ * (g * w y))
  rw [hm, hm, hw, mem]

end TopologyByExample.TriangleGroups.Dual.Extension
