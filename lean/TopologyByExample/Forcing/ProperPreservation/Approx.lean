/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.HitName
public import TopologyByExample.Forcing.PartitionForcing.Approx
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.Iteration.Splice
import all TopologyByExample.Forcing.PartitionForcing.Approx

/-!
# Named approximations to a function at a stage of an iteration

Fix a stage `δ` of an iteration. A name for a slalom of the extension at stage `δ` approximates a
function given by a table, relative to a later stage `k`, when in the extension at stage `k` any
finite number of values of the function can be put into the slalom by extending the given
condition inside the quotient. If the extension at stage `k` has the Laver property over that at
stage `δ` then such approximations of any width exist for functions with values in finite sets
from stage `δ`.

The arguments adapt those for slaloms in the ground model in
`TopologyByExample.Forcing.PartitionForcing.Approx`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

/-- Any finite number of values can be put into the named slalom below `s`, with the projection to
`k` of the witnessing condition arbitrarily refined. -/
@[expose] def AppName {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (X D k s Z : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ t ∈ Q.P, Q.Le t s →
    ∃ q ∈ Q.P, Q.Le q s ∧ Q.Le q (restrict t k) ∧ ∀ n ∈ m, HitName Q X D q Z n

theorem definable_appName {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {X D : ZFSet.{u}} (hX : X ∈ V) (hD : D ∈ V) : Definable3 V (AppName Q X D) := by
  have hP := Q.P_mem
  have hh := definable_hitName (Q := Q) hX hD
  have hle := definable_le Q
  unfold AppName
  zfdef [hh, hle]

/-- The Laver property of the extension at stage `k` over the extension at the earlier
stage `d`. -/
@[expose] def LaverBetween {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ) {d k : ZFSet.{u}}
    (hd : d ∈ insert κ κ) (hk : k ∈ insert κ κ) (hdk : d ⊆ k) : Prop :=
  ∀ K (hK : IsGeneric (P S hk) K), Localizes M.carrier
    (M.extend _ (csIter_generic_restrict S hd hk hdk hK)).carrier (M.extend _ hK).carrier

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β d k l s p q v X D B Z T ρ : ZFSet.{u}} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {hd : d ∈ insert κ κ} {G : Set ZFSet.{u}}

/-- Reading a name of the earlier stage only uses the restriction of the filter. -/
theorem reads_restrict (hZ : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X))
    {n x : ZFSet.{u}} : Reads {p | p ∈ (P S hd).P ∧ p ∈ G} Z n x ↔ Reads G Z n x :=
  ⟨fun ⟨u, hu, h⟩ ↦ ⟨u, hu.2, h⟩, fun ⟨u, hu, h⟩ ↦
    ⟨u, ⟨(ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hZ h)).2).1, hu⟩, h⟩⟩

/-- An approximation is realised in the generic extension. -/
theorem AppName.generic (hb : k ⊆ β) (hX : X ∈ M.carrier) (hD : D ∈ M.carrier)
    (hZ : Z ∈ M.carrier) (h : AppName (P S hβ) X D k s Z) (hs : s ∈ (P S hβ).P)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ q, (P S hβ).Le q s ∧ restrict q k ∈ G ∧ ∀ n ∈ m, HitName (P S hβ) X D q Z n := by
  have hP := (P S hβ).P_mem
  have hh := definable_hitName (Q := P S hβ) hX hD
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hsV : s ∈ M.carrier := trans hP hs
  have hkV := csIter_mem_M S hk
  have hmV : m ∈ M.carrier := trans omega_mem hm
  obtain ⟨t, ht, ⟨q, -, hqs, htq, hq⟩, -⟩ := hG.meets_definable_denseBelow hg
    (Q := fun t ↦ ∃ q ∈ (P S hβ).P, (P S hβ).Le q s ∧ (P S hk).Le t (restrict q k) ∧
      ∀ n ∈ m, HitName (P S hβ) X D q Z n) (by zfdef [hh, hle, hle']) (fun v hv hvs ↦ by
      obtain ⟨hc, he, hcs, -⟩ := csIterConcat_props S hk hβ hb hv hs hvs
      obtain ⟨q, -, hqs, hqt, hq⟩ := h m hm _ hcs.mem_left hcs
      rw [he] at hqt
      have hqv := proj_le hk hqt hv
      exact ⟨_, hqv.mem_left, hqv, q, hqs.mem_left, hqs, .refl hqv.mem_left, hq⟩)
  exact ⟨q, hqs, hG.upward ht htq.mem_right htq, hq⟩

/-- Refining the projection to an earlier stage keeps an approximation. -/
theorem AppName.refine (hkl : k ⊆ l) (hlb : l ⊆ β)
    (h : AppName (P S hβ) X D l q Z)
    (hq : q ∈ (P S hβ).P) (hv : (P S hk).Le v (restrict q k)) :
    AppName (P S hβ) X D l (csIterConcat v k q) Z := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  obtain ⟨-, he, hcq, hcv⟩ := csIterConcat_props S hk hβ hkb hv.mem_left hq hv
  intro m hm t _ htc
  obtain ⟨r, hr, hrq, hrt, hh⟩ := h m hm t htc.mem_left (htc.trans hcq)
  refine ⟨r, hr, CSIter.le_concat S hk hβ hkb hv hrq ?_, hrt, hh⟩
  have h₁ := csIter_le_restrict S hk hβ hrt
  rw [restrict_restrict_of_subset hkl] at h₁
  have h₂ := csIter_le_restrict S hk hβ htc
  rw [he] at h₂
  exact h₁.trans h₂

/-- Finite approximations in the generic extension come from a single condition. -/
theorem exists_appName_of_generic (hb : k ⊆ β) (hX : X ∈ M.carrier) (hD : D ∈ M.carrier)
    (hZ : Z ∈ M.carrier)
    (hs : s ∈ (P S hβ).P) (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G)
    (ha : ∀ m ∈ ZFSet.omega, ∃ q, (P S hβ).Le q s ∧ restrict q k ∈ G ∧
      ∀ n ∈ m, HitName (P S hβ) X D q Z n) :
    ∃ r, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ AppName (P S hβ) X D k r Z := by
  have hP := (P S hβ).P_mem
  have hh := definable_hitName (Q := P S hβ) hX hD
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hsV : s ∈ M.carrier := trans hP hs
  have hkV := csIter_mem_M S hk
  obtain ⟨u, hu, hus, hd⟩ := simultaneous_dense hG hg omega_mem
    (R := fun m t ↦ ∃ q ∈ (P S hβ).P, (P S hβ).Le q s ∧ (P S hk).Le t (restrict q k) ∧
      ∀ n ∈ m, HitName (P S hβ) X D q Z n) (by zfdef [hh, hle, hle'])
    (fun _ _ _ ⟨q, hq, hqs, htq, h⟩ _ hv ↦ ⟨q, hq, hqs, hv.trans htq, h⟩) (fun m hm ↦ by
      obtain ⟨q, hqs, hq, h⟩ := ha m hm
      exact ⟨_, hq, q, hqs.mem_left, hqs, .refl (hG.subset hq), h⟩)
  obtain ⟨-, he, hrs, hru⟩ := csIterConcat_props S hk hβ hb hus.mem_left hs hus
  refine ⟨_, hrs, he.symm ▸ hu, fun m hm t _ ht ↦ ?_⟩
  have htu := csIter_le_restrict S hk hβ ht
  rw [he] at htu
  obtain ⟨v, hv, q, hq, hqs, hvq, h⟩ := hd m hm _ htu
  obtain ⟨-, he', hwq, hwv⟩ := csIterConcat_props S hk hβ hb hvq.mem_left hq hvq
  refine ⟨_, hwq.mem_left, ?_, hwv.trans (lift_le hβ hb hv), fun n hn ↦ (h n hn).below hwq⟩
  refine CSIter.le_concat S hk hβ hb hus (hwq.trans hqs) ?_
  rw [he']
  exact hv.trans htu

private theorem exists_common {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (hG : IsGeneric Q G) {R : ℕ → ZFSet.{u} → Prop} {g : ZFSet.{u}} (hg : g ∈ G) (m : ℕ)
    (h : ∀ n < m, ∃ v ∈ G, R n v) :
    ∃ w ∈ G, Q.Le w g ∧ ∀ n < m, ∃ v ∈ G, R n v ∧ Q.Le w v := by
  induction m with
  | zero => exact ⟨g, hg, .refl (hG.subset hg), fun _ h ↦ by omega⟩
  | succ m ih =>
    obtain ⟨w, hw, hwg, hh⟩ := ih fun n hn ↦ h n (by omega)
    obtain ⟨v, hv, hR⟩ := h m (by omega)
    obtain ⟨u, hu, huw, huv⟩ := hG.directed hw hv
    refine ⟨u, hu, huw.trans hwg, fun n hn ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hn | rfl
    · obtain ⟨v, hv, hR, hwv⟩ := hh n hn
      exact ⟨v, hv, hR, huw.trans hwv⟩
    · exact ⟨v, hv, hR, huv⟩

/-- If the extension at stage `k` has the Laver property over that at stage `d`, there are named
approximations of any width. -/
theorem LaverBetween.exists_app (hdk : d ⊆ k) (hb : k ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : Small (P S hd) X (FinIn M.carrier) B) (hDB : Bounded (P S hβ) D B)
    (hs : (P S hβ).Le s p) (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G)
    (hL : LaverBetween S hd hk hdk) {c : ℕ → ℕ} (hc : Width M.carrier c ρ) (hcg : Grows c)
    (h1 : ∀ n, 1 ≤ c n) :
    ∃ r, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ ∃ Z, Named (P S hd) X ρ B Z ∧
      AppName (P S hβ) X D k r Z := by
  have hX := hD.set
  let H := {p | p ∈ (P S hd).P ∧ p ∈ G}
  have hH : IsGeneric (P S hd) H := csIter_generic_restrict S hd hk hdk hG
  have hBH {n x} : Reads H B n x ↔ Reads G B n x := reads_restrict hB.sub
  obtain ⟨f, hf, hfun, h⟩ := exists_run hb hD hs hG hg
  have hent {m n : ℕ} {q x} (hqG : restrict q k ∈ G)
      (hx : ZFSet.pair q (ZFSet.pair (zfNat n) x) ∈ D) : Reads G B (zfNat n) x := by
    obtain ⟨v, -, hvB, hqv⟩ := hDB _ _ _ hx
    have hvd := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hB.sub hvB)).2).1
    have hvk := (lift_le hk hdk (.refl hvd)).mem_left
    exact ⟨v, hG.upward hqG hvk (proj_le hk hqv hvk), hvB⟩
  have hfB : f ⊆ read H X B := fun z hz ↦ by
    obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨q, -, hqG, hh⟩ := h (n+1)
    obtain ⟨x', hx', hq⟩ := hh n (by omega)
    obtain rfl := (isFunction_of_isFunc hfun).2 _ _ _ hz hx'
    exact (mem_read hB.sub).mpr (hBH.mpr (hent (m := n) hqG hq))
  obtain ⟨T, hT, hfT⟩ := hL G hG c ρ hc hcg h1 X hX _ (read_mem hH hX hB.mem) read_sub
    (hB.finite hX hH) f hf hfun hfB
  obtain ⟨Z₀, hZ₀, hZT⟩ := exists_slim hc hX hH hT
  obtain ⟨Z, hZ, hZZ⟩ := exists_named hZ₀ hX hB.mem hH
  have hread {n x} (hx : ZFSet.pair n x ∈ f) : Reads G Z n x :=
    (reads_restrict hZ.1.sub).mp (hZZ n x ((hZT n x).mpr (hfT hx))
      ((mem_read hB.sub).mp (hfB hx)))
  obtain ⟨r, hr, hrG, ha⟩ := exists_appName_of_generic hb hX hD.mem hZ.1.mem hs.mem_left hG hg
    (fun m hm ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨q, hqs, hq, h⟩ := h m
      obtain ⟨w, hw, hwq, hh⟩ := exists_common hG (R := fun n v ↦ ∃ x, ZFSet.pair q
        (ZFSet.pair (zfNat n) x) ∈ D ∧ ZFSet.pair (zfNat n) (ZFSet.pair v x) ∈ Z) hq m
        (fun n hn ↦ by
          obtain ⟨x, hxf, hx⟩ := h n hn
          obtain ⟨v, hv, hvZ⟩ := hread hxf
          exact ⟨v, hv, x, hx, hvZ⟩)
      obtain ⟨-, he, hcq, hcw⟩ := csIterConcat_props S hk hβ hb hwq.mem_left hqs.mem_left hwq
      refine ⟨_, hcq.trans hqs, he.symm ▸ hw, fun n hn t ht htc ↦ ?_⟩
      obtain ⟨n, hnm, rfl⟩ := mem_zfNat_nat_iff.mp hn
      obtain ⟨v, hv, ⟨x, hx, hvZ⟩, hwv⟩ := hh n hnm
      have hwv' := lift_le hβ hb hwv
      exact ⟨t, ht, .refl ht, x, (hD.sub _ _ _ hx).2.2, hD.down _ _ _ _ hx (htc.trans hcq), v,
        hwv'.mem_right, hvZ, htc.trans (hcw.trans hwv')⟩)
  exact ⟨r, hr, hrG, Z, hZ, ha⟩

/-- A covering relation forced at stage `k` is forced in the whole iteration. -/
theorem Covers.lift (hkb : k ⊆ β) (hdk : d ⊆ k)
    (hZ : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X)) {n w r : ZFSet.{u}}
    (h : Covers (P S hk) X w Z T n) (hw : w ∈ (P S hk).P) (hr : (P S hβ).Le r w) :
    Covers (P S hβ) X r Z T n := by
  intro s hs hsr x hx v _ hvZ hsv
  have hvd := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hZ hvZ)).2).1
  have hvk := (lift_le hk hdk (.refl hvd)).mem_left
  obtain ⟨t, ht, hts, y, hy, hyT, hty⟩ := h _ (res_mem hk hs) (proj_le hk (hsr.trans hr) hw) x hx
    v hvk hvZ (proj_le hk hsv hvk)
  obtain ⟨hc, -, hcs, hct⟩ := csIterConcat_props S hk hβ hkb ht hs hts
  have hty' := lift_le hβ hkb hty
  exact ⟨_, hc, hcs, y, hty'.mem_right, hyT, hct.trans hty'⟩

end TopologyByExample.Forcing.ProperPreservation
