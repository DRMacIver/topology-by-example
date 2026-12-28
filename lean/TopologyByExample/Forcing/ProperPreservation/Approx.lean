/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.HitName
import TopologyByExample.Forcing.Iteration.Splice

/-!
# Named approximations to a function at a stage of an iteration

Fix a stage `δ` of an iteration. A name for a slalom of the extension at stage `δ` approximates a
function given by a table, relative to a later stage `k`, when in the extension at stage `k` any
finite number of values of the function can be put into the slalom by extending the given
condition inside the quotient.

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

theorem exists_common {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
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
