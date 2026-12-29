/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Carried
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Three prescribed samples of a finite orbit

Apply the first correction at the first visit. At each later visit
undo the preceding change before inserting the new one in the
initial coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X : Type} [MetricSpace X] {g : X ≃ₜ X} {V : Set X}
  {A B C F G H : Isotopy X} {i j k : ℕ}

private theorem jump {s n : ℕ} {x y : X} {J : X ≃ₜ X}
    (hs : s < n) (ha : (g.trans J ^ s) x = (g ^ s) y)
    (hf : ∀ m, s < m → m < n → J ((g ^ m) y) = (g ^ m) y) :
    (g.trans J ^ n) x = J ((g ^ n) y) := by
  induction n with
  | zero => omega
  | succ n ih =>
    have hb : (g.trans J ^ n) x = (g ^ n) y := by
      rcases (show s ≤ n by omega).eq_or_lt with h | h
      · exact h ▸ ha
      rw [ih h (fun m hm hn ↦ hf m hm (by omega)), hf n h (by omega)]
    rw [pow_succ', Homeomorph.mul_apply, hb, Homeomorph.trans_apply, pow_succ',
      Homeomorph.mul_apply]

/-- With three disjoint support regions the outcome of three corrections
can be read off in the initial coordinates at the three indicated times. -/
theorem deliver (ht : Tower g V k) (hi : 0 < i) (hj : i < j) (hk : j < k)
    (hA : A ∈ Isotopy.supportedIn V) (hB : B ∈ Isotopy.supportedIn V)
    (hF : F ∈ Isotopy.supportedIn ((g ^ i) '' V)) (hG : G ∈ Isotopy.supportedIn ((g ^ j) '' V))
    (hH : H ∈ Isotopy.supportedIn ((g ^ k) '' V))
    (eF : F = A.conjugate (g ^ i)) (eG : G = (A.inverse.trans B).conjugate (g ^ j))
    (eH : H = (B.inverse.trans C).conjugate (g ^ k))
    {x : X} (hx : x ∈ V) :
    let f := g.trans (((F.trans G).trans H).map 1)
    (f ^ i) x = (g ^ i) (A.map 1 x) ∧ (f ^ j) x = (g ^ j) (B.map 1 x) ∧
      (f ^ k) x = (g ^ k) (C.map 1 x) := by
  let J := ((F.trans G).trans H).map 1
  have e (z) : J z = H.map 1 (G.map 1 (F.map 1 z)) := rfl
  have hf (m : ℕ) (hm : m ≤ k) (hmi : i ≠ m) (hmj : j ≠ m) (hmk : k ≠ m)
      {z} (hz : z ∈ V) : J ((g ^ m) z) = (g ^ m) z := by
    rw [e, ht.other (by omega) hm hmi hF hz, ht.other hk.le hm hmj hG hz,
      ht.other le_rfl hm hmk hH hz]
  have ha := Isotopy.mapsTo_supportedIn hA 1 hx
  have hb := Isotopy.mapsTo_supportedIn hB 1 hx
  have hi' : (g.trans J ^ i) x = (g ^ i) (A.map 1 x) := by
    rw [jump (y := x) hi (by simp) (fun m _ h ↦ hf m (by omega) (by omega)
      (by omega) (by omega) hx), e, eF, conjugate_apply,
      ht.other hk.le (by omega) hj.ne' hG ha, ht.other (b := i) le_rfl (by omega) (by omega) hH ha]
  have hj' : (g.trans J ^ j) x = (g ^ j) (B.map 1 x) := by
    have he : (A.inverse.trans B).map 1 (A.map 1 x) = B.map 1 x :=
      congrArg (B.map 1) ((A.map 1).symm_apply_apply x)
    rw [jump hj hi' (fun m h h' ↦ hf m (by omega) h.ne (by omega)
      (by omega) ha), e, ht.other (by omega) hk.le hj.ne hF ha, eG,
      conjugate_apply, he, ht.other le_rfl hk.le hk.ne' hH hb]
  refine ⟨hi', hj', ?_⟩
  change (g.trans J ^ k) x = _
  have he : (B.inverse.trans C).map 1 (B.map 1 x) = C.map 1 x :=
    congrArg (C.map 1) ((B.map 1).symm_apply_apply x)
  rw [jump hk hj' (fun m h h' ↦ hf m h'.le (by omega) h.ne h'.ne' hb), e,
    ht.other (by omega) le_rfl (show i ≠ k by omega) hF hb, ht.other hk.le le_rfl hk.ne hG hb,
    eH, conjugate_apply, he]

end TopologyByExample.FixedPointIndex.PlaneReturns
