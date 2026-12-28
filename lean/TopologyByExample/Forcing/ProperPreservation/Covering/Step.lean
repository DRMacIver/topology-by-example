/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Approx
public import TopologyByExample.Forcing.ProperPreservation.Approx
import TopologyByExample.Forcing.Iteration.Splice

/-!
# Schemes of names for covering functions, and one step of the construction

Fix a stage `d` of a countable support iteration. We cover functions from the natural numbers to a
set `X` which appear at later stages by relations with a name at stage `d`. A scheme consists of
three classes of names. Names in the first class approximate a function relative to a stage, names
in the second cover sequences of names of the first, and each countable set of names in the second
class is almost contained in one name of the third.

We show that an approximation at a stage `k` can be extended to one at a later stage `l`, with a
name which only changes at large numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation.Covering

open TransitiveModel PPointLimit PartitionForcing

/-- Three classes of names for relations between the natural numbers and `X`: names in `A`
approximate functions at the stages of an iteration, names in `C` cover sequences of names
in `A`, and every countable set of names in `C` is almost contained in one name in `E`. The width
`c`, coded by `ρ`, measures where a name is allowed to change. -/
structure Scheme {V : Set ZFSet.{u}} [TransitiveModel V] (R : ForcingPoset V) (X : ZFSet.{u})
    (c : ℕ → ℕ) (ρ : ZFSet.{u}) (A C E : ZFSet.{u} → Prop) : Prop where
  width : Width V c ρ
  grows : Grows c
  defA : Definable1 V A
  defC : Definable1 V C
  defE : Definable1 V E
  memA : ∀ {Z}, A Z → Z ∈ names R X
  memC : ∀ {Z}, C Z → Z ∈ names R X
  memE : ∀ {Z}, E Z → Z ∈ names R X
  mixture : ∀ (j : ℕ) {Z₁ Z₂}, A Z₁ → A Z₂ → ∃ Z, A Z ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ a,
    (Thr ρ (zfNat j) n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₁)) ∧
    (¬ Thr ρ (zfNat j) n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₂))
  capture : ∀ {θ N Z}, Model V θ N → Z ∈ N → A Z → ∃ g, E g ∧ Z ⊆ g ∧ ∀ T ∈ N, C T →
    ∃ m : ℕ, ∀ n, m ≤ n → ∀ a, ZFSet.pair (zfNat n) a ∈ T → ZFSet.pair (zfNat n) a ∈ g

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}

/-- Every function of the extension at stage `k` contained in the relation named by `B` is
contained in a relation with a name in `A`. -/
@[expose] def Captures (S : CSIterSpec M κ) {k : ZFSet.{u}} (hk : k ∈ insert κ κ) (X B : ZFSet.{u})
    (A : ZFSet.{u} → Prop) : Prop :=
  ∀ G (hG : IsGeneric (P S hk) G), ∀ f ∈ (M.extend _ hG).carrier, ZFSet.IsFunc ZFSet.omega X f →
    (∀ n x, ZFSet.pair n x ∈ f → Reads G B n x) →
    ∃ Z, A Z ∧ ∀ n x, ZFSet.pair n x ∈ f → Reads G Z n x

/-- For every sequence of names in `A` from the extension at stage `k` there is a name in `C` which
covers unboundedly many of them where the width is above the index. -/
@[expose] def CoversSequences (S : CSIterSpec M κ) {k : ZFSet.{u}} (hk : k ∈ insert κ κ)
    (ρ : ZFSet.{u}) (A C : ZFSet.{u} → Prop) : Prop :=
  ∀ G (hG : IsGeneric (P S hk) G), ∀ e ∈ (M.extend _ hG).carrier, ∀ a : ℕ → ZFSet.{u},
    (∀ j, A (a j)) → (∀ (j : ℕ) y, ZFSet.pair (zfNat j) y ∈ e ↔ y = a j) →
    ∃ T, C T ∧ ∀ i, ∃ j ≥ i, ∀ (n : ℕ) x, Thr ρ (zfNat j) (zfNat n) →
      Reads G (a j) (zfNat n) x → Reads G T (zfNat n) x

/-- Below `s`, the relation named by `Z'` approximates at stage `l`. Where the width is above `j`
it is covered by `T`, elsewhere it is covered by the old name `Z`, which contains the values. -/
@[expose] def Next {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (A : ZFSet.{u} → Prop) (D ρ X l s Z T j q Z' : ZFSet.{u}) : Prop :=
  Q.Le q s ∧ A Z' ∧ AppName Q X D l q Z' ∧ ∀ n ∈ ZFSet.omega.{u},
    (Thr ρ j n → Covers Q X q Z' T n) ∧
    (¬ Thr ρ j n → HitName Q X D q Z n ∧ Covers Q X q Z' Z n)

variable {A C E : ZFSet.{u} → Prop} {β d k l s p q X D B Z T ρ θ N g w : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ} {hd : d ∈ insert κ κ}
  {G : Set ZFSet.{u}} {c : ℕ → ℕ}

theorem Scheme.sub (H : Scheme (P S hd) X c ρ A C E) (hX : X ∈ M.carrier) (hZ : A Z) :
    Z ∈ M.carrier ∧ Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X) :=
  (mem_powersetIn (prod_mem omega_mem (prod_mem (P S hd).P_mem hX))).mp (H.memA hZ)

/-- If functions of the extension at stage `k` are captured, there are approximations. -/
theorem Captures.exists_app (hc : Captures S hk X B A) (H : Scheme (P S hd) X c ρ A C E)
    (hdk : d ⊆ k) (hb : k ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : B ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X)) (hDB : Bounded (P S hβ) D B)
    (hs : (P S hβ).Le s p) (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) :
    ∃ r, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ ∃ Z, A Z ∧ AppName (P S hβ) X D k r Z := by
  have hX := hD.set
  obtain ⟨f, hf, hfun, h⟩ := exists_run hb hD hs hG hg
  obtain ⟨Z, hZ, hfZ⟩ := hc G hG f hf hfun fun n x hx ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfun.1 hx)).1
    obtain ⟨q, -, hqG, hh⟩ := h (n+1)
    obtain ⟨x', hx', hq⟩ := hh n (by omega)
    obtain rfl := (isFunction_of_isFunc hfun).2 _ _ _ hx hx'
    obtain ⟨v, -, hvB, hqv⟩ := hDB _ _ _ hq
    have hvd := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hB hvB)).2).1
    have hvk := (lift_le hk hdk (.refl hvd)).mem_left
    exact ⟨v, hG.upward hqG hvk (proj_le hk hqv hvk), hvB⟩
  obtain ⟨r, hr, hrG, ha⟩ := exists_appName_of_generic hb hX hD.mem (H.sub hX hZ).1 hs.mem_left
    hG hg (fun m hm ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨q, hqs, hq, h⟩ := h m
      obtain ⟨w, hw, hwq, hh⟩ := exists_common hG (R := fun n v ↦ ∃ x, ZFSet.pair q
        (ZFSet.pair (zfNat n) x) ∈ D ∧ ZFSet.pair (zfNat n) (ZFSet.pair v x) ∈ Z) hq m
        (fun n hn ↦ by
          obtain ⟨x, hxf, hx⟩ := h n hn
          obtain ⟨v, hv, hvZ⟩ := hfZ _ _ hxf
          exact ⟨v, hv, x, hx, hvZ⟩)
      obtain ⟨-, he, hcq, hcw⟩ := csIterConcat_props S hk hβ hb hwq.mem_left hqs.mem_left hwq
      refine ⟨_, hcq.trans hqs, he.symm ▸ hw, fun n hn t ht htc ↦ ?_⟩
      obtain ⟨n, hnm, rfl⟩ := mem_zfNat_nat_iff.mp hn
      obtain ⟨v, hv, ⟨x, hx, hvZ⟩, hwv⟩ := hh n hnm
      have hwv' := lift_le hβ hb hwv
      exact ⟨t, ht, .refl ht, x, (hD.sub _ _ _ hx).2.2, hD.down _ _ _ _ hx (htc.trans hcq), v,
        hwv'.mem_right, hvZ, htc.trans (hcw.trans hwv')⟩)
  exact ⟨r, hr, hrG, Z, hZ, ha⟩

/-- An approximation at stage `k` has extensions at stage `l` which only change the name where the
width is above `j`. -/
theorem exists_change (H : Scheme (P S hd) X c ρ A C E) (hl' : Captures S hl X B A)
    (hdk : d ⊆ k) (hkl : k ⊆ l) (hlb : l ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : B ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X)) (hDB : Bounded (P S hβ) D B)
    (hs : (P S hβ).Le s p) (hZ : A Z) (ha : AppName (P S hβ) X D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) (j : ℕ) :
    ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ ∃ Z', (P S hβ).Le q s ∧ A Z' ∧
      AppName (P S hβ) X D l q Z' ∧ ∀ n ∈ ZFSet.omega.{u}, ¬ Thr ρ (zfNat j) n →
        HitName (P S hβ) X D q Z n ∧ Covers (P S hβ) X q Z' Z n := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hkV := csIter_mem_M S hk
  have hlV := csIter_mem_M S hl
  have hsV : s ∈ M.carrier := trans hP hs.mem_left
  have hZm := (H.sub hX hZ).1
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hjV : zfNat.{u} j ∈ M.carrier := trans omega_mem (zfNat_mem_omega j)
  obtain ⟨m, hm⟩ := H.grows (j+1)
  have hthr (n) (hn : n ∈ ZFSet.omega.{u}) (h : ¬ Thr ρ (zfNat j) n) : n ∈ zfNat m := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine mem_zfNat_nat_iff.mpr ⟨n, not_le.mp fun hmn ↦ h ?_, rfl⟩
    exact (H.width.thr_iff j n).mpr fun i hi ↦ hm i (hmn.trans hi)
  obtain ⟨q₁, hq₁, hqG, hhit⟩ := ha.generic hkb hX hD.mem hZm hs.mem_left hG hg (zfNat_mem_omega m)
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hap := definable_appName (Q := P S hβ) hX hD.mem
  have ht := definable_thr H.width.mem
  have hsd := H.defA
  have hcv := definable_covers (Q := P S hβ) hX hZm
  obtain ⟨t, ht, ⟨q, hq, Z', -, htq, h⟩, -⟩ := hG.meets_definable_denseBelow hqG
    (Q := fun t ↦ ∃ q ∈ (P S hβ).P, ∃ Z' ∈ names (P S hd) X, (P S hk).Le t (restrict q k) ∧
      (P S hβ).Le q s ∧ A Z' ∧ AppName (P S hβ) X D l q Z' ∧
      ∀ n ∈ ZFSet.omega.{u}, ¬ Thr ρ (zfNat j) n →
        HitName (P S hβ) X D q Z n ∧ Covers (P S hβ) X q Z' Z n)
    (by zfdef [hle, hle', hh, hap, ht, hsd, hcv]) (fun v hv hvs ↦ by
      obtain ⟨hw, he, hwq, -⟩ := csIterConcat_props S hk hβ hkb hv hq₁.mem_left hvs
      obtain ⟨K, hK, hwK⟩ := exists_generic M (P S hl) (res_mem hl hw)
      obtain ⟨r, hr, -, Z₁, hZ₁, hrZ⟩ := hl'.exists_app H (fun _ hx ↦ hkl (hdk hx)) hlb hD hB hDB
        (hwq.trans (hq₁.trans hs)) hK hwK
      obtain ⟨Z', hZ', hmix⟩ := H.mixture j hZ₁ hZ
      have hrv := csIter_le_restrict S hk hβ hr
      rw [he] at hrv
      have hold (n) (hn : n ∈ ZFSet.omega.{u}) (h : ¬ Thr ρ (zfNat j) n) :
          HitName (P S hβ) X D r Z n := (hhit n (hthr n hn h)).below (hr.trans hwq)
      refine ⟨_, hrv.mem_left, hrv, r, hr.mem_left, Z', H.memA hZ', .refl hrv.mem_left,
        hr.trans (hwq.trans hq₁), hZ', fun i hi t htP ht ↦ ?_, fun n hn h ↦
          ⟨hold n hn h, .of_subset fun a ↦ ((hmix n hn a).2 h).mp⟩⟩
      obtain ⟨q, hq, hqr, hqt, hh⟩ := hrZ i hi t htP ht
      refine ⟨q, hq, hqr, hqt, fun n hn ↦ ?_⟩
      have hnω : n ∈ ZFSet.omega := by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨n, -, rfl⟩ := mem_zfNat_nat_iff.mp hn
        exact zfNat_mem_omega n
      by_cases h : Thr ρ (zfNat j) n
      · exact (hh n hn).enlarge fun x ↦ ((hmix n hnω x).1 h).mpr
      · exact ((hold n hnω h).below hqr).enlarge fun x ↦ ((hmix n hnω x).2 h).mpr)
  exact ⟨q, hq, hG.upward ht htq.mem_right htq, Z', h⟩

end TopologyByExample.Forcing.ProperPreservation.Covering
