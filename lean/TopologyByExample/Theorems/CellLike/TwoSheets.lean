/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PrincipalCharts

/-!
# Two sheets over every simplex

For a single primitive in degree zero the value on the final vertex
specifies a lift of any simplex uniquely. The difference of two choices
is a closed cochain in degree zero, hence constant by contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {n : ℕ} {f : E ⟶ B}

/-- Value of a degree-zero cochain on the final vertex. -/
def lastValue (b : Co X) (x : X _⦋n⦌) : F := b (.mk (slice x n 0 (le_refl _)))

theorem lastValue_cup {b : Co X} (hb : Pure 0 b) (a : Co X) (x : X _⦋n⦌) :
    cup a b (.mk x) = a (.mk x) * lastValue b x := by
  rw [Pure.cup_mk_right a hb x (Nat.add_zero _), slice_self, lastValue]

theorem lastValue_simplex (b : Co X) (x : X _⦋n⦌) :
    lastValue (pull (SSet.yonedaEquiv.symm x) b) (Op.top n).simplex = lastValue b x := by
  rw [lastValue, pull_mk, ← slice_map]
  have he : (SSet.yonedaEquiv.symm x).app _ (Op.top n).simplex = x :=
    SSet.yonedaEquiv_symm_app_id x
  rw [he]
  rfl

theorem Simplex.closed_zero {a : Co (Simplex n)} (ha : Pure 0 a) (hd : d a = 0)
    (hz : lastValue a (Op.top n).simplex = 0) : a = 0 := by
  have hh : hom a = 0 := by
    funext z
    exact ha _ (Nat.succ_ne_zero _)
  have he := contraction a
  rw [hd, hh, map_zero, map_zero, add_zero] at he
  have hr := eq_of_sum_zero he.symm
  rw [hr] at hz
  have hv : a (.mk (origin n)) = 0 := hz
  rw [hr]
  funext z
  simp [retract, hv]

/-- A two-sheeted map split on simplices by the terminal value of b. -/
structure TwoSheets (f : E ⟶ B) (b : Co E) : Prop where
  pure : Pure 0 b
  unique : ∀ {n} (x : B _⦋n⦌) (r : F),
    ∃! y : E _⦋n⦌, f.app _ y = x ∧ lastValue b y = r

namespace Principal

variable (P : Principal f (fun _ : Unit ↦ 0))

theorem last_unique (x y : E _⦋n⦌) (he : f.app _ x = f.app _ y)
    (hv : lastValue (P.b ()) x = lastValue (P.b ()) y) : x = y := by
  apply P.simplex_ext he
  rintro ⟨⟩
  apply eq_of_sum_zero
  apply Simplex.closed_zero (((P.normal ()).pure.pull _).add ((P.normal ()).pure.pull _))
  · rw [map_add, d_pull, d_pull, P.boundary, ← pull_comp, ← pull_comp,
      SSet.yonedaEquiv_symm_comp, SSet.yonedaEquiv_symm_comp, he, twice_zero]
  · change lastValue _ _ + lastValue _ _ = 0
    rw [lastValue_simplex, lastValue_simplex, hv, twice_zero]

theorem last_exists (x : B _⦋n⦌) (r : F) :
    ∃ y : E _⦋n⦌, f.app _ y = x ∧ lastValue (P.b ()) y = r := by
  obtain ⟨c, hn, hd⟩ := P.exists_primitive (SSet.yonedaEquiv.symm x)
  let w := lastValue (c ()) (Op.top n).simplex + r
  let z : Unit → Co (Simplex n) := fun k ↦ c k + w • unitCo _
  have hn' (k) : Normal 0 (z k) := (hn k).add ((Normal.one _).smul w)
  have hd' (k) : d (z k) = pull (SSet.yonedaEquiv.symm x) (P.a k) := by
    unfold z
    rw [map_add, map_smul, d_unitCo, smul_zero, add_zero, hd]
  obtain ⟨v, ⟨hv, h⟩, _⟩ := P.property _ _ hn' hd'
  refine ⟨SSet.yonedaEquiv v, ?_, ?_⟩
  · rw [← SSet.yonedaEquiv_comp, hv, Equiv.apply_symm_apply]
  · rw [← lastValue_simplex, Equiv.symm_apply_apply, h]
    change lastValue (c ()) (Op.top n).simplex + w * 1 = r
    rw [mul_one]
    exact cancel_left _ _

theorem two_sheets : TwoSheets f (P.b ()) := by
  refine ⟨(P.normal ()).pure, ?_⟩
  intro n x r
  obtain ⟨y, hy, hr⟩ := P.last_exists x r
  exact ⟨y, ⟨hy, hr⟩, fun z hz ↦
    P.last_unique z y (hz.1.trans hy.symm) (hz.2.trans hr.symm)⟩

end Principal

end TopologyByExample.CellLike
