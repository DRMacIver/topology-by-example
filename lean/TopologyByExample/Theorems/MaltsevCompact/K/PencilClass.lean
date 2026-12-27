/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Roots
public import TopologyByExample.Theorems.MaltsevCompact.K.Bott

/-!
# The Bott class of a matrix pencil

On the positive part only the linear term remains after contraction.
On the complementary part only the constant term remains. Relative to
fixed changes of chart this gives precisely the coordinate clutch on
the positive part together with an identity transition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Pencil

variable (L : Pencil χ E F)

open scoped unitInterval

/-- The isomorphism of the split, twisted source with the target. -/
def splitTarget : Bridge ((L.positive.twist χ).add L.negative) F := by
  let f : ((L.positive.twist χ).add L.negative).Arrow F := {
    a := fun x ↦ (L.B.a x).coprod (L.A.a x)
    cont := continuous_clm_apply.mpr fun _ ↦ (L.B.cont.clm_apply continuous_const).add
      (L.A.cont.clm_apply continuous_const)
    maps := by
      rintro x ⟨v, w⟩ h
      have hv : L.positive.p x v = v := Bundle.left h
      have hw : L.negative.p x w = w := Bundle.right h
      exact (map_add (F.p x) _ _).trans (congrArg₂ (· + ·) (L.B.maps x v (L.pos_source hv))
        (L.A.maps x w (L.neg_source hw)))
    equiv := by
      rintro g x ⟨v, w⟩ h
      have hv : L.positive.p x v = v := Bundle.left h
      have hw : L.negative.p x w = w := Bundle.right h
      exact (congrArg₂ (· + ·) (L.B.equiv g x v (L.pos_source hv))
        (L.A.equiv g x w (L.neg_source hw))).trans (map_add _ _ _).symm }
  refine Bridge.ofMono f ?_ (fun x ↦ (L.split.rank x).trans (L.rank x))
  rintro x ⟨v, w⟩ h he
  have e : L.B.a x v + L.A.a x w = 0 := he
  have q := L.regular_split x 1 0 (by simp) v w (Bundle.left h) (Bundle.right h) (by simpa)
  exact Prod.ext q.1 q.2

/-- Matrix varying continuously over the cylinder and the equator. -/
def matrix (t : ℂ) (x : X) (z : ℂ) : E.V × E.V →L[ℂ] F.V :=
  (t • L.A.a x + z • L.B.a x).coprod (L.A.a x + t • z • L.B.a x)

theorem matrix_apply (t : ℂ) (x : X) (z : ℂ) (v w : E.V) :
    L.matrix t x z (v, w) = t • L.A.a x v + z • L.B.a x v +
      (L.A.a x w + t • z • L.B.a x w) := rfl

theorem matrix_maps (t : ℂ) (x : X) (z : ℂ) (v w : E.V) (hv : E.p x v = v)
    (hw : E.p x w = w) : F.p x (L.matrix t x z (v, w)) = L.matrix t x z (v, w) := by
  simp only [matrix_apply, map_add, map_smul, L.A.maps x v hv, L.A.maps x w hw,
    L.B.maps x v hv, L.B.maps x w hw]

theorem matrix_equiv (g : G) (t : ℂ) (x : X) (z : ℂ) (v w : E.V) (hv : E.p x v = v)
    (hw : E.p x w = w) :
    L.matrix t (X.act g x) ((χ g : ℂ) * z) (E.V.act g v, E.V.act g w) =
      F.V.act g (L.matrix t x z (v, w)) := by
  rw [mul_comm (χ g : ℂ) z]
  simp only [matrix_apply, map_add, map_smul, mul_smul, L.A.equiv g x v hv, L.A.equiv g x w hw,
    L.B_equiv g x v hv, L.B_equiv g x w hw]

/-- Deform a linear pencil through isomorphisms to its two main blocks. -/
def deformation : Clutch χ (L.positive.add L.negative).cyl F.cyl := by
  let f : RimMap χ (L.positive.add L.negative).cyl F.cyl := {
    a := fun p ↦ L.matrix (p.1.1 : ℝ) p.1.2 p.2
    cont := by
      apply continuous_clm_apply.mpr
      rintro ⟨v,w⟩
      let Y := X.cylinder.prod (equator χ)
      have ht : Continuous (fun p : Y ↦ ((p.1.1 : ℝ) : ℂ)) :=
        Complex.continuous_ofReal.comp continuous_fst.fst.subtypeVal
      have hz : Continuous (fun p : Y ↦ (p.2 : ℂ)) := continuous_snd.subtypeVal
      have a (u : E.V) : Continuous (fun p : Y ↦ L.A.a p.1.2 u) :=
        (L.A.cont.comp continuous_fst.snd).clm_apply continuous_const
      have b (u : E.V) : Continuous (fun p : Y ↦ L.B.a p.1.2 u) :=
        (L.B.cont.comp continuous_fst.snd).clm_apply continuous_const
      exact ((ht.smul (a v)).add (hz.smul (b v))).add ((a w).add (ht.smul (hz.smul (b w))))
    maps := by
      rintro ⟨⟨t,x⟩,z⟩ ⟨v,w⟩ h
      have hv : L.positive.p x v = v := Bundle.left h
      have hw : L.negative.p x w = w := Bundle.right h
      exact L.matrix_maps _ _ _ _ _ (L.pos_source hv) (L.neg_source hw)
    equiv := by
      rintro g ⟨⟨t,x⟩,z⟩ ⟨v,w⟩ h
      have hv : L.positive.p x v = v := Bundle.left h
      have hw : L.negative.p x w = w := Bundle.right h
      exact L.matrix_equiv g _ _ _ _ _ (L.pos_source hv) (L.neg_source hw) }
  refine Bridge.ofMono f ?_ (fun p ↦ (L.split.rank p.1.2).trans (L.rank _))
  rintro ⟨⟨t,x⟩,z⟩ ⟨v,w⟩ h e
  have ht : ‖((t : ℝ) : ℂ)‖ ≤ 1 := by
    rw [Complex.norm_real, Real.norm_of_nonneg t.property.1]
    exact t.property.2
  have hv : L.positive.p x v = v := Bundle.left h
  have hw : L.negative.p x w = w := Bundle.right h
  have q := L.regular_split x z _ ht v w hv hw e
  exact Prod.ext q.1 q.2

/-- The symbol of a linear pencil is the Bott class of its positive bundle. -/
theorem symbol_pencil (a : Clutch χ E F)
    (ha : ∀ x z v, E.p x v = v → a.f.a (x, z) v = L.A.a x v + (z : ℂ) • L.B.a x v) :
    symbol a = bott χ (k L.positive) := by
  let P := L.positive.add L.negative
  let I₀ : Clutch χ L.negative L.negative := .ident _
  let C : Clutch χ P ((L.positive.twist χ).add L.negative) := (coordinate χ L.positive).add I₀
  let b : Clutch χ P F := C.trans (L.splitTarget.pull (X.fst _))
  let c : Clutch χ P F := (L.split.pull (X.fst _)).trans a
  have hc : symbol c = symbol a := symbol_congr L.split (.ident _) (fun _ _ _ _ ↦ rfl)
  have hb : symbol C = symbol b := symbol_congr (.ident _) L.splitTarget (fun _ _ _ _ ↦ rfl)
  have he : symbol b = symbol c := by
    apply symbol_homotopy L.deformation
    · rintro x z ⟨v,w⟩ -
      change L.matrix ((0 : ℝ) : ℂ) x z (v, w) = L.B.a x ((z : ℂ) • v) + L.A.a x w
      rw [matrix_apply, Complex.ofReal_zero, zero_smul, zero_add, zero_smul, add_zero, map_smul]
    · rintro x z ⟨v,w⟩ h
      change L.matrix ((1 : ℝ) : ℂ) x z (v, w) = a.f.a (x, z) (v + w)
      rw [matrix_apply, Complex.ofReal_one, one_smul, one_smul,
        ha x z (v + w) (L.split.f.maps x (v,w) h), map_add, map_add, smul_add, add_add_add_comm]
  rw [← hc, ← he, ← hb, bott_k]
  exact (symbol_add _ I₀).trans (by rw [show symbol I₀ = 0 from symbol_ident _ _, add_zero])

end Pencil

end TopologyByExample.MaltsevCompact.K
