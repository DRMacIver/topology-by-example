/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Step
public import TopologyByExample.Forcing.TestSystems.Stages
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Good conditions along an iteration

A condition is good if all generic sets which contain it work for the submodel and the guide. We
describe good conditions by a formula without mention of generic sets, so that we may speak about
good conditions at a variable stage of an iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PPointLimit.Setup PartitionTight
open RandomGuess (Table Proj Has TableR tableR_iff AtS atS_stage)
open PartitionPromise (Widths Guide)

variable {b v : ℕ → ZFSet.{u}} {A B Bd D E K N O J W Y q s t w x θ : ZFSet.{u}}

/-- The condition `q` is good: each generic set which contains it works for the submodel. -/
def GoodAt {M : CTM.{u}} (P : ForcingPoset M.carrier) (A B W N : ZFSet.{u}) (b v : ℕ → ZFSet.{u})
    (q : ZFSet.{u}) : Prop := ∀ G, IsGeneric P G → q ∈ G → Works P A B W N b v G

/-- Sets which code the guide and the widths in the model: `O` is the set of widths, `Y` is the
path and `Bd` is the set of pairs which are not covered. -/
structure Codes (V : Set ZFSet.{u}) (A B W : ZFSet.{u}) (b v : ℕ → ZFSet.{u}) (O Y Bd : ZFSet.{u}) :
    Prop where
  widths_mem : O ∈ V
  path_mem : Y ∈ V
  bad_mem : Bd ∈ V
  widths : ∀ J, J ∈ O ↔ ∃ m : ℕ, J = slice A B W (zfNat m)
  path : ∀ t, t ∈ Y ↔ ∃ n, t = b n
  bad : ∀ t X, ZFSet.pair t X ∈ Bd ↔ X ∈ B ∧ ∃ n, t = b n ∧ ¬ X ⊆ v n

section Codes

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- These sets exist. -/
theorem exists_codes (hW : Widths V A B K W) (g : Guide V N A W b v) :
    ∃ O Y Bd, Codes V A B W b v O Y Bd := by
  have hS := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  have hWM := hW.mem
  have hSB := prod_mem hS hB
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨Bd, hBd, hb⟩ := exists_bad g hB
  obtain ⟨β, hβ, h1⟩ := g.path
  refine ⟨ZFSet.sep (fun J ↦ ∃ j ∈ ZFSet.omega, ∀ x ∈ ZFSet.prod (finSeqs A) B,
      (x ∈ J ↔ ZFSet.pair j x ∈ W)) (powersetIn V (ZFSet.prod (finSeqs A) B)),
    ZFSet.sep (fun t ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair n t ∈ β) (finSeqs A), Bd,
    sep_mem_of_definable (by zfdef) (powersetIn_mem hSB), sep_mem_of_definable (by zfdef) hS, hBd,
    fun J ↦ ⟨fun h ↦ ?_, ?_⟩, fun t ↦ ⟨fun h ↦ ?_, ?_⟩, hb⟩
  · obtain ⟨h1, j, hj, h2⟩ := ZFSet.mem_sep.mp h
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
    refine ⟨m, ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
    · have h3 := ((mem_powersetIn hSB).mp h1).2 hx
      exact ZFSet.mem_sep.mpr ⟨h3, (h2 x h3).mp hx⟩
    · obtain ⟨h3, h4⟩ := ZFSet.mem_sep.mp hx
      exact (h2 x h3).mpr h4
  · rintro ⟨m, rfl⟩
    have hm := zfNat_mem_omega.{u} m
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hSB).mpr ⟨slice_mem hW (trans hω hm),
      ZFSet.sep_subset⟩, _, hm, fun x hx ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2,
        fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩⟩
  · obtain ⟨-, n, -, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨m, -, rfl⟩ := (h1 _ _).mp h
    exact ⟨m, rfl⟩
  · rintro ⟨n, rfl⟩
    exact ZFSet.mem_sep.mpr ⟨g.seq n, _, zfNat_mem_omega n, (h1 _ _).mpr ⟨n, rfl, rfl⟩⟩

/-- Dense sets of pairs, for a poset given by its carrier and its order. -/
def DenseR (S PP L D : ZFSet.{u}) : Prop := ∀ r ∈ PP, ∀ t ∈ S, ∃ r' ∈ PP, ∃ t' ∈ S,
  ZFSet.pair r' r ∈ L ∧ t ⊆ t' ∧ ZFSet.pair r' t' ∈ D

/-- Being good, for a poset given by its carrier and its order. -/
def GoodR (S B O Y Bd N PP L q : ZFSet.{u}) : Prop :=
  (∀ D ∈ N, DenseR S PP L D → ∀ u ∈ PP, ZFSet.pair u q ∈ L → ∃ u' ∈ PP, ZFSet.pair u' u ∈ L ∧
    ∃ d ∈ N, ZFSet.pair u' d ∈ L ∧ ∃ t ∈ Y, ZFSet.pair d t ∈ D) ∧
  ∀ J ∈ O, ∀ Z ∈ N, TableR PP L S B J Z → ∀ u ∈ PP, ZFSet.pair u q ∈ L →
    ∃ u' ∈ PP, ZFSet.pair u' u ∈ L ∧ ∃ m ∈ ZFSet.omega, ∀ w ∈ PP, ZFSet.pair w u' ∈ L →
      ∀ t ∈ S, ∀ X ∈ B, m ⊆ dom t → ZFSet.pair t X ∈ Bd → ZFSet.pair w (ZFSet.pair t X) ∉ Z

end Codes

/-- **The formula describes good conditions.** -/
theorem goodR_iff {M : CTM.{u}} {P : ForcingPoset M.carrier} (hW : Widths M.carrier A B K W)
    (hN : N ∈ M.carrier) (g : Guide M.carrier N A W b v) (hC : Codes M.carrier A B W b v O Y Bd)
    (hq : q ∈ P.P) : GoodR (finSeqs A) B O Y Bd N P.P P.le q ↔ GoodAt P A B W N b v q := by
  have hle := definable_le P
  have hPM := P.P_mem
  have hY := hC.path_mem
  have hBd := hC.bad_mem
  have hS := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  constructor
  · rintro ⟨h1, h2⟩ G hG hqG
    constructor
    · intro D hD hd
      have hDM := trans hN hD
      obtain ⟨u, hu, ⟨d, hdN, h3, t, ht, h4⟩, -⟩ := hG.meets_definable_denseBelow hqG
        (Q := fun u ↦ ∃ d ∈ N, P.Le u d ∧ ∃ t ∈ Y, ZFSet.pair d t ∈ D) (by zfdef [hle])
          (h1 D hD hd)
      obtain ⟨n, rfl⟩ := (hC.path t).mp ht
      exact ⟨n, d, hG.upward hu h3.mem_right h3, hdN, h4⟩
    · intro Z hZ j hj hZt
      have hZM := trans hN hZ
      have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨u, hu, ⟨m, hm, h3⟩, -⟩ := hG.meets_definable_denseBelow hqG
        (Q := fun u ↦ ∃ m ∈ ZFSet.omega, ∀ w ∈ P.P, P.Le w u →
          ∀ t ∈ finSeqs A, ∀ X ∈ B, m ⊆ dom t → ZFSet.pair t X ∈ Bd →
            ZFSet.pair w (ZFSet.pair t X) ∉ Z) (by zfdef [hle])
          (h2 _ ((hC.widths _).mpr ⟨j, rfl⟩) Z hZ (tableR_iff.mpr hZt))
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      refine ⟨m, fun n hn w hw X hX ↦ ?_⟩
      by_contra hc
      obtain ⟨w', hw', h4, h5⟩ := hG.directed hw hu
      have hXB := (hZt.mem hX).2.2
      exact h3 w' (hG.subset hw') h5 _ (g.seq n) X hXB
        (by rw [g.length]; exact zfNat_subset_iff.mpr hn) ((hC.bad _ _).mpr ⟨hXB, n, rfl, hc⟩)
          (hZt.down h4 hX)
  · intro h
    constructor
    · intro D hD hd u hu huq
      obtain ⟨G, hG, huG⟩ := exists_generic M P hu
      obtain ⟨n, r, hr, hrN, hn⟩ := (h G hG (hG.upward huG hq huq)).meets D hD hd
      obtain ⟨u', hu', h1, h2⟩ := hG.directed huG hr
      exact ⟨u', hG.subset hu', h1, r, hrN, h2, _, (hC.path _).mpr ⟨n, rfl⟩, hn⟩
    · intro J hJ Z hZ hZt u hu huq
      obtain ⟨j, rfl⟩ := (hC.widths J).mp hJ
      have hZt := tableR_iff.mp hZt
      have hZM := trans hN hZ
      obtain ⟨G, hG, huG⟩ := exists_generic M P hu
      obtain ⟨m, hm⟩ := (h G hG (hG.upward huG hq huq)).covers Z hZ _ (zfNat_mem_omega j) hZt
      have hmM : zfNat.{u} m ∈ M.carrier := trans (omega_mem (M := M.carrier)) (zfNat_mem_omega m)
      obtain ⟨u₁, hu₁, h1, -⟩ := hG.meets_definable_denseBelow hG.one_mem
        (Q := fun u ↦ (∃ t ∈ finSeqs A, ∃ X ∈ B, zfNat m ⊆ dom t ∧ ZFSet.pair t X ∈ Bd ∧
          ZFSet.pair u (ZFSet.pair t X) ∈ Z) ∨ ∀ w ∈ P.P, P.Le w u → ∀ t ∈ finSeqs A, ∀ X ∈ B,
            zfNat m ⊆ dom t → ZFSet.pair t X ∈ Bd → ZFSet.pair w (ZFSet.pair t X) ∉ Z)
        (by zfdef [hle]) fun r hr _ ↦ by
          by_cases h : ∃ w ∈ P.P, P.Le w r ∧ ∃ t ∈ finSeqs A, ∃ X ∈ B, zfNat m ⊆ dom t ∧
              ZFSet.pair t X ∈ Bd ∧ ZFSet.pair w (ZFSet.pair t X) ∈ Z
          · obtain ⟨w, hw, h1, h2⟩ := h
            exact ⟨w, hw, h1, .inl h2⟩
          · exact ⟨r, hr, P.le_refl r hr, .inr fun w hw h1 t ht X hX h2 h3 h4 ↦
              h ⟨w, hw, h1, t, ht, X, hX, h2, h3, h4⟩⟩
      rcases h1 with ⟨t, -, X, -, h1, h2, h3⟩ | h1
      · obtain ⟨-, n, rfl, h4⟩ := (hC.bad _ _).mp h2
        rw [g.length] at h1
        exact (h4 (hm n (zfNat_subset_iff.mp h1) u₁ hu₁ X h3)).elim
      · obtain ⟨u', hu', h2, h3⟩ := hG.directed huG hu₁
        exact ⟨u', hG.subset hu', h2, _, zfNat_mem_omega m,
          fun w hw hwu ↦ h1 w hw (ForcingPoset.Le.trans hwu h3)⟩

/-- A condition is good if good conditions are dense below it. -/
theorem GoodAt.of_dense {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hW : Widths M.carrier A B K W) (hN : N ∈ M.carrier) (g : Guide M.carrier N A W b v)
    (hq : q ∈ P.P)
    (h : ∀ u, P.Le u q → ∃ u' e, P.Le u' u ∧ P.Le u' e ∧ GoodAt P A B W N b v e) :
    GoodAt P A B W N b v q := by
  obtain ⟨O, Y, Bd, hC⟩ := exists_codes hW g
  refine (goodR_iff hW hN g hC hq).mp ⟨fun D hD hd u hu huq ↦ ?_, fun J hJ Z hZ hZt u hu huq ↦ ?_⟩
  · obtain ⟨u', e, h1, h2, h3⟩ := h u huq
    obtain ⟨u'', h4, h5, h6⟩ := ((goodR_iff hW hN g hC h2.mem_right).mpr h3).1 D hD hd u'
      h1.mem_left h2
    exact ⟨u'', h4, ForcingPoset.Le.trans h5 h1, h6⟩
  · obtain ⟨u', e, h1, h2, h3⟩ := h u huq
    obtain ⟨u'', h4, h5, h6⟩ := ((goodR_iff hW hN g hC h2.mem_right).mpr h3).2 J hJ Z hZ hZt u'
      h1.mem_left h2
    exact ⟨u'', h4, ForcingPoset.Le.trans h5 h1, h6⟩

/-! ### The extension property -/

section Stage

variable {M : CTM.{u}} {κ α β k : ZFSet.{u}} {S : CSIterSpec M κ}

/-- The parameters of the preservation theorem and the submodel with its guide. -/
structure Ctx {M : CTM.{u}} {κ α : ZFSet.{u}} (S : CSIterSpec M κ) (hα : α ∈ insert κ κ)
    (A B K W θ N : ZFSet.{u}) (b v : ℕ → ZFSet.{u}) : Prop where
  model : Model M.carrier θ N
  power : powersetIn M.carrier (P S hα).P ∈ heredCardLtIn M.carrier θ
  has : Has N (P S hα)
  widths : Widths M.carrier A B K W
  start : ∀ t ∈ finSeqs A, ZFSet.pair (zfNat 0) (ZFSet.pair t ∅) ∈ W
  params : InN N A B K W
  guide : Guide M.carrier N A W b v

/-- The parameters are also in order at earlier stages. -/
theorem Ctx.stage {hβ : β ∈ insert κ κ} (h : Ctx S hβ A B K W θ N b v) (hk : k ∈ insert κ κ)
    (hkβ : k ⊆ β) (hkN : k ∈ N) : Ctx S hk A B K W θ N b v := by
  obtain ⟨h1, h2, h3⟩ := csIter_reflect_stage S h.model.mem h.model.regular hβ h.power h.model.elem
    h.has.carrier h.has.order hk hkβ hkN
  exact { h with power := h3, has := ⟨h1, h2⟩ }

/-- A table `E` for `P` interprets the table `D` for `Q` below the condition `p` in the
submodel. -/
structure Problem {V : Set ZFSet.{u}} [TransitiveModel V] (A B W N : ZFSet.{u})
    (P Q : ForcingPoset V) (k p J D E : ZFSet.{u}) : Prop where
  cond : p ∈ Q.P
  cond_mem : p ∈ N
  width : ∃ m : ℕ, J = slice A B W (zfNat m)
  table : Table Q (finSeqs A) B J D
  table_mem : D ∈ N
  values : Table P (finSeqs A) B J E
  values_mem : E ∈ N
  reads : Reads A B P Q k E D (restrict p k) p

/-- **Extension of good conditions** from earlier stages to `α` for a fixed submodel. -/
def ExtendsAt {M : CTM.{u}} {κ α : ZFSet.{u}} (S : CSIterSpec M κ) (A B K W N : ZFSet.{u})
    (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ β q p J D E : ZFSet.{u}} {b v : ℕ → ZFSet.{u}}, Ctx S hα A B K W θ N b v →
    ∀ hβ : β ∈ insert κ κ, β ⊆ α → β ∈ N → IsNGenericIn M.carrier (P S hβ) N q →
    GoodAt (P S hβ) A B W N b v q → Problem A B W N (P S hβ) (P S hα) β p J D E →
    ∃ r, Master (P S hα) N β q p r ∧ GoodAt (P S hα) A B W N b v r ∧ ∀ u, (P S hα).Le u r →
      (P S hβ).Le (restrict u β) (restrict p β) → Free (P S hβ) b v E (restrict u β) →
        Free (P S hα) b v D u

/-- Freeness for tables at an earlier stage does not depend on the stage. -/
theorem free_iff {hβ : β ∈ insert κ κ} (hk : k ∈ insert κ κ) (hkβ : k ⊆ β)
    (hE : Table (P S hk) (finSeqs A) B J E) (ht : t ∈ (P S hk).P) :
    Free (P S hβ) b v E t ↔ Free (P S hk) b v E t := by
  refine ⟨fun h w hw ↦ h w (lift_le hβ hkβ hw), fun h w hw n X hX ↦ h w ?_ n X hX⟩
  exact (csIter_le_iff_of_mem S hk hβ hkβ (hE.mem hX).1 ht).mp hw

/-- The condition `q` is good at the stage with number `i`. -/
def GoodS (S : CSIterSpec M κ) (F B O Y Bd N w i q : ZFSet.{u}) : Prop :=
  ∃ k ∈ M.carrier, ∃ PP ∈ M.carrier, ∃ L ∈ M.carrier, AtS S w i k PP L ∧ GoodR F B O Y Bd N PP L q

theorem goodS_iff (hW : Widths M.carrier A B K W) (hN : N ∈ M.carrier)
    (g : Guide M.carrier N A W b v) (hC : Codes M.carrier A B W b v O Y Bd)
    (hw : ZFSet.IsFunc ZFSet.omega β w) {i : ℕ} (hi : Setup.stage w i ∈ insert κ κ)
    (hq : q ∈ (P S hi).P) : GoodS S (finSeqs A) B O Y Bd N w (zfNat i) q ↔
      GoodAt (P S hi) A B W N b v q := by
  rw [← goodR_iff hW hN g hC hq]
  constructor
  · rintro ⟨k, -, PP, -, L, -, h, h'⟩
    obtain ⟨-, rfl, rfl⟩ := h.eq hw hi
    exact h'
  · exact fun h ↦ ⟨_, csIter_mem_M S hi, _, (P S hi).P_mem, _, (P S hi).le_mem,
      atS_stage hw hi, h⟩

theorem definable_goodS (hW : Widths M.carrier A B K W) (hN : N ∈ M.carrier)
    (hC : Codes M.carrier A B W b v O Y Bd) (hw : w ∈ M.carrier) :
    Definable2 M.carrier (GoodS S (finSeqs A) B O Y Bd N w) := by
  have hS := finSeqs_mem_of_mem hW.base
  have hB := hW.values
  have hG := csIterGraph_mem S
  obtain ⟨hO, hY, hBd, -⟩ := hC
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  unfold GoodS AtS GoodR DenseR TableR
  zfdef

end Stage

end TopologyByExample.Forcing.FanIteration
