/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferComparison
public import TopologyByExample.Forcing.Boolean.Elementary.Skolem
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferTail
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Countable submodels for layered orders

Countable elementary submodels have generic filters in the ground model. Hence every condition of
a layered order is true for some filter on the first order, some countable submodel and some
generic filter of the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book Elementary UniversalBaire

/-- A countable elementary submodel has a generic filter in the model through each of its
conditions. -/
theorem exists_genericIn {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
    {θ H p : ZFSet.{u}} (hH : CountableElemModel M θ H) (hl : P.le ∈ H) (h1 : P.one ∈ H)
    (hp : p ∈ P.P) (hpH : p ∈ H) :
    ∃ k ∈ M, p ∈ k ∧ GenericIn P {x | x ∈ H} k := by
  obtain ⟨i, hi, hif, hinj⟩ := hH.countable
  have hPM := P.P_mem
  have hlM := P.le_mem
  have hHM := hH.internal
  have hA := inter_mem hPM hHM
  let R (m x y : ZFSet.{u}) : Prop := ZFSet.pair y x ∈ P.le ∧
    ∀ D ∈ H, ZFSet.pair D m ∈ i → (∀ r ∈ P.P, ∃ q ∈ D, ZFSet.pair q r ∈ P.le) → y ∈ D
  have hR : Definable3 M R := by zfdef
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable hA (ZFSet.mem_inter.mpr ⟨hp, hpH⟩)
    hR fun m hm x hx ↦ by
      obtain ⟨hxP, hxH⟩ := ZFSet.mem_inter.mp hx
      by_cases hD : ∃ D ∈ H, ZFSet.pair D m ∈ i ∧ ∀ r ∈ P.P, ∃ q ∈ D, ZFSet.pair q r ∈ P.le
      · obtain ⟨D, hD, hDm, hd⟩ := hD
        obtain ⟨y, hy, hyD, hyx⟩ := hH.find (R := fun ρ ↦ ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 3)
          ((PureDelta0.mem 0 1).and (PureDelta0.pair_mem 0 2 3)) [D, x, P.le]
          (by simp [hD, hxH, hl]) (P := fun y ↦ y ∈ D ∧ ZFSet.pair y x ∈ P.le)
          (fun _ _ ↦ Iff.rfl) (by
            obtain ⟨y, hy, hyx⟩ := hd x hxP
            exact ⟨y, hH.down (hH.member hD) hy, hy, hyx⟩)
        refine ⟨y, ZFSet.mem_inter.mpr ⟨ForcingPoset.Le.mem_left hyx, hy⟩, hyx,
          fun D' hD' hDm' _ ↦ ?_⟩
        rwa [hinj _ hD' _ hD _ hm hDm' hDm]
      · exact ⟨x, hx, P.le_refl x hxP, fun D hD' hDm hd ↦ (hD ⟨D, hD', hDm, hd⟩).elim⟩
  have hmem {m} (hm : m ∈ ZFSet.omega) := ZFSet.mem_inter.mp (apply_mem_codomain hff hm)
  have hdec (a b : ℕ) (hab : a ≤ b) : P.Le (apply f (zfNat b)) (apply f (zfNat a)) := by
    induction b, hab using Nat.le_induction with
    | base => exact P.le_refl _ (hmem (zfNat_mem_omega a)).1
    | succ b _ ih => exact P.le_trans (hfs _ (zfNat_mem_omega b)).1 ih
  let k := ZFSet.sep (fun q ↦ q ∈ H ∧ ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (apply f m) q ∈ P.le) P.P
  have hk {q} : q ∈ k ↔ q ∈ P.P ∧ q ∈ H ∧ ∃ m ∈ ZFSet.omega.{u}, P.Le (apply f m) q :=
    ZFSet.mem_sep
  have hseq {m} (hm : m ∈ ZFSet.omega) : apply f m ∈ k :=
    hk.mpr ⟨(hmem hm).1, (hmem hm).2, m, hm, P.le_refl _ (hmem hm).1⟩
  refine ⟨k, sep_mem_of_definable (by zfdef) hPM, hf0 ▸ hseq ZFSet.omega_zero,
    fun q hq ↦ ⟨(hk.mp hq).1, (hk.mp hq).2.1⟩, hk.mpr ⟨P.one_mem_P, h1, _, ZFSet.omega_zero,
      P.le_one _ (hmem ZFSet.omega_zero).1⟩, fun q hq r hr hle ↦ ?_, fun q hq r hr ↦ ?_,
      fun D hD hd ↦ ?_⟩
  · obtain ⟨-, -, m, hm, hmq⟩ := hk.mp hq
    exact hk.mpr ⟨hle.mem_right, hr, m, hm, P.le_trans hmq hle⟩
  · obtain ⟨-, -, m, hm, hmq⟩ := hk.mp hq
    obtain ⟨-, -, m', hm', hmr⟩ := hk.mp hr
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hm'
    exact ⟨_, hseq (zfNat_mem_omega (max a b)), P.le_trans (hdec _ _ (le_max_left _ _)) hmq,
      P.le_trans (hdec _ _ (le_max_right _ _)) hmr⟩
  · obtain ⟨m, hDm, -⟩ := hif.2 D hD
    have hm := (ZFSet.pair_mem_prod.mp (hif.1 hDm)).2
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨_, hseq (zfNat_mem_omega (a + 1)), (hfs _ hm).2 D hD hDm hd.2⟩

assert_standard_axioms exists_genericIn

/-- Finitely many sets of the model belong to a common countable elementary submodel. -/
theorem exists_countable_model {M : Set ZFSet.{u}} [TransitiveModel M] (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ M) : ∃ θ H, CountableElemModel M θ H ∧ ∀ x ∈ l, x ∈ H := by
  have key : ∃ z ∈ M, ∀ θ H, ElemModel M θ H → z ∈ H → ∀ x ∈ l, x ∈ H := by
    induction l with
    | nil => exact ⟨∅, empty_mem M, by simp⟩
    | cons a l ih =>
      obtain ⟨z, hz, h⟩ := ih fun x hx ↦ hl x (.tail _ hx)
      refine ⟨ZFSet.pair a z, pair_mem (hl a (.head _)) hz, fun θ H hH hp x hx ↦ ?_⟩
      rcases List.mem_cons.mp hx with rfl | hx
      exacts [(hH.unpair hp).1, h θ H hH (hH.unpair hp).2 x hx]
  obtain ⟨z, hz, h⟩ := key
  obtain ⟨θ, hθ, hr, h1, hzθ⟩ := exists_regular_uncountable_cardinal_with hz
  have hs : HThetaSize M θ := ⟨hθ, hr, h1⟩
  obtain ⟨H, hzH, hH⟩ := exists_countableElemModel hs (singleton_mem hz)
    (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hzθ) (isCountableIn_insert hz
      (empty_mem M) isCountableIn_empty)
  exact ⟨θ, H, hH, h θ H hH.toElemModel (hzH (ZFSet.mem_singleton.mpr rfl))⟩

variable {M : CTM.{u}} {B : Book M} {C α γ e δ i j n k k₀ x q z : ZFSet.{u}}
  {W F G N : Set ZFSet.{u}} [TransitiveModel W] {Q : ForcingPoset W}
  {L : ZFSet.{u} → ForcingPoset W}

/-- An intermediate model `W` of an iteration of coded copies of Hechler forcing, and an increasing
enumeration `e` of the later stages of the iteration by the elements of `δ`. -/
structure Frame (B : Book M) (C α γ e : ZFSet.{u}) (W F : Set ZFSet.{u}) [TransitiveModel W]
    (δ : ZFSet.{u}) : Prop where
  coded : B.IsCoded C
  last : B.Index α
  start : B.Index γ
  sub : γ ⊆ α
  generic : IsGeneric (B.poset start) F
  model : B.ext γ F = W
  e_mem : e ∈ M.carrier
  maps : ∀ j ∈ δ, apply e j ∈ α ∧ γ ⊆ apply e j
  mono : ∀ j ∈ δ, ∀ l ∈ j, apply e l ∈ apply e j
  onto : ∀ β ∈ α, γ ⊆ β → ∃ j ∈ δ, apply e j = β
  length : δ ∈ W
  ordinal : ZFSet.IsOrdinal δ

namespace Frame

variable (h : Frame B C α γ e W F δ)
include h

/-- The comparison setting for a layered order and an adequate set. -/
theorem setting (hL : Layers Q δ L) (hN : Adequate L δ N) (hs : Start L δ N n k₀) (hn : n ∈ W)
    (hk : k₀ ∈ W) : Setting B C α γ e W F Q δ L N n k₀ :=
  ⟨h.coded, h.last, h.start, h.sub, h.generic, h.model, h.e_mem, h.maps, h.mono, hL, h.length,
    h.ordinal, hN, hs, hn, hk⟩

/-- The filter `F` extends to a generic filter of the whole iteration. -/
theorem exists_generic : ∃ G, IsGeneric (B.poset h.last) G ∧ B.res G γ = F := by
  obtain ⟨G, hG, -⟩ := Forcing.exists_generic (M.extend _ h.generic)
    (tail h.last h.start h.sub h.generic) (tail h.last h.start h.sub h.generic).one_mem_P
  exact ⟨G, (tail_generic_iff h.last h.start h.sub h.generic).mp hG⟩

/-- The intermediate model is contained in the final model. -/
theorem model_subset_ext (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) :
    W ⊆ B.ext α G := by
  rw [← h.model, ← hF]
  exact ext_res_subset h.last h.start h.sub hG

/-- Every condition is true for some countable submodel containing given sets, some filter on the
first order through a given reduction, and some generic filter of the iteration after `W`. -/
theorem exists_realization (hL : Layers Q δ L) (hi : i ∈ insert δ δ) (hx : x ∈ (L i).P)
    {c : ZFSet.{u}} (hc : c ∈ (L ∅).P) (hr : Reduces L ∅ i c x) (l : List ZFSet.{u})
    (hl : ∀ y ∈ l, y ∈ W) : ∃ θ H, CountableElemModel W θ H ∧ (∀ y ∈ l, y ∈ H) ∧ x ∈ H ∧ i ∈ H ∧
      ∃ n k₀, c ∈ k₀ ∧ Setting B C α γ e W F Q δ L {y | y ∈ H} n k₀ ∧
        ∃ G, IsGeneric (B.poset h.last) G ∧ B.res G γ = F ∧
          ∃ k, TrueSet n k₀ (stemsOf B C e α G) i k ∧ GenericIn (L i) {y | y ∈ H} k ∧ x ∈ k := by
  obtain ⟨z, hz, hz'⟩ := exists_adequate hL h.length h.ordinal
  have h0 := zero_stage h.ordinal
  obtain ⟨θ, H, hH, hHl⟩ := exists_countable_model (M := W)
    (z :: x :: i :: c :: (L ∅).le :: (L ∅).one :: l)
    (by
      simp only [List.mem_cons, forall_eq_or_imp]
      exact ⟨hz, trans (L i).P_mem hx, trans (insert_mem h.length h.length) hi,
        trans (L ∅).P_mem hc, (L ∅).le_mem, (L ∅).one_mem, hl⟩)
  simp only [List.mem_cons, forall_eq_or_imp] at hHl
  obtain ⟨hzH, hxH, hiH, hcH, hleH, h1H, hlH⟩ := hHl
  obtain ⟨k₀, hk₀, hck, hg⟩ := exists_genericIn hH hleH h1H hc hcH
  have hs : Setting B C α γ e W F Q δ L {y | y ∈ H} ((L δ).P ∩ H) k₀ := h.setting hL
    (hz' _ (fun _ ↦ hH.inside) (.elem hH.toElemModel) hzH) ⟨fun _ ↦ ZFSet.mem_inter, hg⟩
    (inter_mem (L δ).P_mem hH.internal) hk₀
  obtain ⟨G, hG, hF⟩ := h.exists_generic
  exact ⟨θ, H, hH, hlH, hxH, hiH, _, k₀, hck, hs, hs.exists_realization hi hiH hG hF hck hx hxH hr⟩

assert_standard_axioms exists_realization

end Frame

end TopologyByExample.Forcing.Hechler
