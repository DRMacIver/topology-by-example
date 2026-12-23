/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.BoundName
public import TopologyByExample.Forcing.ProperPreservation.Limit
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.Iteration.Splice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import all TopologyByExample.Forcing.Iteration.CountableSupport
import all TopologyByExample.Forcing.PartitionForcing.Approx

/-!
# Localization for a class of widths at limits of iterations

If all stages from `d` up to a limit stage of a proper countable support iteration localize
functions over the extension at stage `d`, for the bounds and widths of a class, then so does the
limit stage. The proof is the one for the Laver property in
`TopologyByExample.Forcing.ProperPreservation.Limit`: it uses the localization only for one width
of the class and for the numbers of subsets of the given bounded sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing ProperPreservation

/-- The extension at stage `k` localizes functions over that at the earlier stage `d`, for the
bounds and widths in the classes. -/
@[expose] def Between {M : CTM.{u}} {κ : ZFSet.{u}} (𝒲 : WidthClass M.carrier) (S : CSIterSpec M κ)
    {d k : ZFSet.{u}} (hd : d ∈ insert κ κ) (𝓑 : BoundName (P S hd)) (hk : k ∈ insert κ κ)
    (hdk : d ⊆ k) : Prop :=
  ∀ K (hK : IsGeneric (P S hk) K), LocalizesIn 𝒲 (𝓑.Bound {p | p ∈ (P S hd).P ∧ p ∈ K})
    (M.extend _ (csIter_generic_restrict S hd hk hdk hK)).carrier (M.extend _ hK).carrier

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {𝒲 : WidthClass M.carrier}
  {β d k l s p q X D B Z ρ σ θ N g w : ZFSet.{u}} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {hl : l ∈ insert κ κ} {hd : d ∈ insert κ κ} {G : Set ZFSet.{u}} {c : ℕ → ℕ}
  {𝓑 : BoundName (P S hd)}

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

/-- If the extension at stage `k` localizes functions over that at stage `d`,
there are named approximations of the widths in the class. -/
theorem Between.exists_app (hdk : d ⊆ k) (hb : k ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : SmallIn 𝓑 X B) (hDB : Bounded (P S hβ) D B)
    (hs : (P S hβ).Le s p) (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G)
    (hL : Between 𝒲 S hd 𝓑 hk hdk) {c : ℕ → ℕ} (hc : Width M.carrier c ρ) (hcg : Grows c)
    (h1 : ∀ n, 1 ≤ c n) (hcw : 𝒲.Wide c) :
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
  obtain ⟨T, hT, hfT⟩ := hL G hG c ρ hc hcg h1 hcw X hX _ (read_mem hH hX hB.mem) read_sub
    (hB.bounds hH) f hf hfun hfB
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

/-- Use one name where the width is above `j` and the other elsewhere. -/
private theorem exists_mixture {V : Set ZFSet.{u}} [TransitiveModel V]
    {R : ForcingPoset V} {X B ρ j Z₁ Z₂ : ZFSet.{u}} (hX : X ∈ V) (hρ : ρ ∈ V) (hj : j ∈ V)
    (h₁ : Named R X ρ B Z₁) (h₂ : Named R X ρ B Z₂) :
    ∃ Z, Named R X ρ B Z ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ a,
      (Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₁)) ∧
      (¬ Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₂)) := by
  have hm₁ := h₁.1.mem
  have hm₂ := h₂.1.mem
  have ht := definable_thr hρ
  let E n a := (Thr ρ j n ∧ ZFSet.pair n a ∈ Z₁) ∨ (¬ Thr ρ j n ∧ ZFSet.pair n a ∈ Z₂)
  let Z := ZFSet.pairSep E ZFSet.omega (ZFSet.prod R.P X)
  have hZ : Z ∈ V := pairSep_mem (by unfold E; zfdef [ht]) omega_mem (prod_mem R.P_mem hX)
  have hi {n a} : ZFSet.pair n a ∈ Z ↔ E n a := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      have := ZFSet.pair_mem_prod.mp (h.elim (fun h ↦ h₁.1.sub h.2) fun h ↦ h₂.1.sub h.2)
      exact ZFSet.mem_pairSep.mpr ⟨_, this.1, _, this.2, rfl, h⟩
  have key : ∀ n ∈ ZFSet.omega.{u}, ∀ a,
      (Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₁)) ∧
      (¬ Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₂)) := fun n _ x ↦
    ⟨fun h ↦ hi.trans ⟨fun h' ↦ h'.elim (·.2) fun h' ↦ (h'.1 h).elim, fun h' ↦ .inl ⟨h, h'⟩⟩,
      fun h ↦ hi.trans ⟨fun h' ↦ h'.elim (fun h' ↦ (h h'.1).elim) (·.2), fun h' ↦ .inr ⟨h, h'⟩⟩⟩
  refine ⟨Z, ⟨⟨hZ, fun z hz ↦ ?_, fun n hn v hv ↦ ?_⟩, fun n hn w hw x hx h ↦ ?_⟩, key⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · by_cases h : Thr ρ j n
    · obtain ⟨w, hw, hwv, y, hy, hA, hr⟩ := h₁.1.dec n hn v hv
      exact ⟨w, hw, hwv, y, hy, hA, fun r hr' hrw u hu x hx hZ ↦
        hr r hr' hrw u hu x hx (((key n hn _).1 h).mp hZ)⟩
    · obtain ⟨w, hw, hwv, y, hy, hA, hr⟩ := h₂.1.dec n hn v hv
      exact ⟨w, hw, hwv, y, hy, hA, fun r hr' hrw u hu x hx hZ ↦
        hr r hr' hrw u hu x hx (((key n hn _).2 h).mp hZ)⟩
  · exact (hi.mp h).elim (fun h ↦ h₁.2 n hn w hw x hx h.2) fun h ↦ h₂.2 n hn w hw x hx h.2

/-- Candidates of every index occur in the generic extension. -/
theorem exists_ncand (hdk : d ⊆ k) (hkl : k ⊆ l) (hlb : l ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : SmallIn 𝓑 X B) (hDB : Bounded (P S hβ) D B)
    (hc : Width M.carrier c ρ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hcw : 𝒲.Wide c)
    (hL : Between 𝒲 S hd 𝓑 hl fun _ hx ↦ hkl (hdk hx))
    (hs : (P S hβ).Le s p) (hZ : Named (P S hd) X ρ B Z) (ha : AppName (P S hβ) X D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) (j : ℕ) :
    ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ ∃ Z',
      NCand (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q Z' := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  have hZm := hZ.1.mem
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hRP := (P S hd).P_mem
  have hkV := csIter_mem_M S hk
  have hlV := csIter_mem_M S hl
  have hsV : s ∈ M.carrier := trans hP hs.mem_left
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hjV : zfNat.{u} j ∈ M.carrier := trans omega_mem (zfNat_mem_omega j)
  obtain ⟨m, hm⟩ := hcg (j+1)
  have hthr (n) (hn : n ∈ ZFSet.omega.{u}) (h : ¬ Thr ρ (zfNat j) n) : n ∈ zfNat m := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine mem_zfNat_nat_iff.mpr ⟨n, not_le.mp fun hmn ↦ h ?_, rfl⟩
    exact (hc.thr_iff j n).mpr fun i hi ↦ hm i (hmn.trans hi)
  obtain ⟨q₁, hq₁, hqG, hhit⟩ := ha.generic hkb hX hD.mem hZm hs.mem_left hG hg (zfNat_mem_omega m)
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hap := definable_appName (Q := P S hβ) hX hD.mem
  have ht := definable_thr hc.mem
  have hsd := definable_named (R := P S hd) hX hc.mem hB.mem
  obtain ⟨t, ht, ⟨q, hq, Z', -, htq, h⟩, -⟩ := hG.meets_definable_denseBelow hqG
    (Q := fun t ↦ ∃ q ∈ (P S hβ).P, ∃ Z' ∈ names (P S hd) X, (P S hk).Le t (restrict q k) ∧
      NCand (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q Z')
    (by unfold NCand; zfdef [hle, hle', hh, hap, ht, hsd]) (fun v hv hvs ↦ by
      obtain ⟨hw, he, hwq, -⟩ := csIterConcat_props S hk hβ hkb hv hq₁.mem_left hvs
      obtain ⟨K, hK, hwK⟩ := exists_generic M (P S hl) (res_mem hl hw)
      obtain ⟨r, hr, -, Z₁, hZ₁, hrZ⟩ := hL.exists_app _ hlb hD hB hDB
        (hwq.trans (hq₁.trans hs)) hK hwK hc hcg h1 hcw
      obtain ⟨Z', hZ', hmix⟩ := exists_mixture hX hc.mem hjV hZ₁ hZ
      have hrv := csIter_le_restrict S hk hβ hr
      rw [he] at hrv
      have hold (n) (hn : n ∈ ZFSet.omega.{u}) (h : ¬ Thr ρ (zfNat j) n) :
          HitName (P S hβ) X D r Z n := (hhit n (hthr n hn h)).below (hr.trans hwq)
      refine ⟨_, hrv.mem_left, hrv, r, hr.mem_left, Z', hZ'.1.mem_names hX, .refl hrv.mem_left,
        hr.trans (hwq.trans hq₁), hZ', fun i hi t htP ht ↦ ?_, fun n hn h ↦
          ⟨hold n hn h, fun v _ x _ ↦ ((hmix n hn _).2 h).mp⟩⟩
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

/-- In the extension at stage `k` the slaloms of a sequence of names are covered by a single
slalom from stage `d`, where the width is above the index. -/
private theorem exists_cover (hdk : d ⊆ k) (hX : X ∈ M.carrier)
    (hB : SmallIn 𝓑 X B) (hc : Width M.carrier c ρ)
    (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hcw : 𝒲.Wide c)
    (hL : Between 𝒲 S hd 𝓑 hk hdk) (hG : IsGeneric (P S hk) G) {e : ZFSet.{u}}
    (he : e ∈ (M.extend _ hG).carrier) {a : ℕ → ZFSet.{u}}
    (ha : ∀ j, Named (P S hd) X ρ B (a j))
    (hea : ∀ (j : ℕ) y, ZFSet.pair (zfNat j) y ∈ e ↔ y = a j) :
    ∃ T, Small (P S hd) X (Narrow M.carrier σ) T ∧ ∀ (j n : ℕ) x, Thr ρ (zfNat j) (zfNat n) →
      Reads G (a j) (zfNat n) x → Reads G T (zfNat n) x := by
  let W := (M.extend _ hG).carrier
  let H := {p | p ∈ (P S hd).P ∧ p ∈ G}
  have hH : IsGeneric (P S hd) H := csIter_generic_restrict S hd hk hdk hG
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hXW := hVW hX
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hYW := hVW hY
  have hGW : genericSet (P S hk) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  have htW := definable_thr (hVW hc.mem)
  let U := ZFSet.pairSep (fun n x ↦ ∃ j ∈ ZFSet.omega.{u}, Thr ρ j n ∧ ∃ Z' ∈
    names (P S hd) X, ZFSet.pair j Z' ∈ e ∧ ∃ v ∈ genericSet (P S hk) G,
      ZFSet.pair n (ZFSet.pair v x) ∈ Z') ZFSet.omega X
  have hU : U ∈ W := pairSep_mem (by zfdef [htW]) omega_mem hXW
  have hUi {n : ℕ} {x} : ZFSet.pair (zfNat n) x ∈ U ↔
      ∃ j : ℕ, Thr ρ (zfNat j) (zfNat n) ∧ Reads G (a j) (zfNat n) x := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, j, hj, hthr, Z', -, hjZ, v, hv, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain rfl := (hea j Z').mp hjZ
      exact ⟨j, hthr, v, hgs.mp hv, h⟩
    · rintro ⟨j, hthr, v, hv, h⟩
      have hs := (ha j).1.sub h
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _,
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hs).2).2, rfl,
        _, zfNat_mem_omega j, hthr, _, (ha j).1.mem_names hX, (hea j _).mpr rfl, v, hgs.mpr hv, h⟩
  have hUs : Slim W X (fun n ↦ c n * c n) U := by
    refine ⟨hU, fun z hz ↦ ?_, fun n ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · have hsub : slice U n ⊆ ⋃ j ∈ Finset.range (c n), slice (read H X (a j)) n := fun x hx ↦ by
        obtain ⟨j, hj, h⟩ := hUi.mp hx
        exact Set.mem_biUnion (x := j)
          (Finset.mem_range.mpr ((hc.thr_iff j n).mp hj n le_rfl))
          ((mem_read (ha j).1.sub).mpr ((reads_restrict (ha j).1.sub).mpr h))
      refine (Set.encard_le_encard hsub).trans ((encard_biUnion_le _ _ (d := c n)
        fun j _ ↦ ((ha j).1.slim hc hX hH).bound n).trans ?_)
      rw [Finset.card_range]
      norm_cast
  have hUB : U ⊆ read H X B := fun z hz ↦ by
    obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hUs.sub hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, -, h⟩ := hUi.mp hz
    exact (mem_read hB.sub).mpr
      ((ha j).2.reads (ha j).1.sub hH ((reads_restrict (ha j).1.sub).mpr h))
  have := (M.extend _ hG).model
  have := (M.extend _ hH).model
  obtain ⟨δ, hδ⟩ := hc.mul hc
  obtain ⟨T₀, hT₀, hUT⟩ := LocalizesIn.cover (V := (M.extend _ hH).carrier)
    (W := (M.extend _ hG).carrier) (subset_genericExtension _ hH.one_mem)
    (restrict_extension_subset hdk hG) (hL G hG) hδ hc hcg h1 (fun _ ↦ 𝓑.pow)
    hcw hX (read_mem hH hX hB.mem) (hB.bounds hH) hUs hUB
  obtain ⟨T, hT, hTT⟩ := exists_slim hσ hX hH hT₀
  exact ⟨T, hT, fun j n x ht h ↦ (reads_restrict hT.sub).mp
    ((hTT _ x).mpr (hUT (hUi.mpr ⟨j, ht, h⟩)))⟩

/-- Some name covers candidates of all indices. -/
theorem exists_nfound (hdk : d ⊆ k) (hkl : k ⊆ l) (hlb : l ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : SmallIn 𝓑 X B) (hc : Width M.carrier c ρ)
    (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hcw : 𝒲.Wide c)
    (hL : Between 𝒲 S hd 𝓑 hk hdk)
    (hs : s ∈ (P S hβ).P) (hl : l ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hG : IsGeneric (P S hk) G)
    (h : ∀ j : ℕ, ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ ∃ Z',
      NCand (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q Z') :
    ∃ u ∈ G, NFound (P S hd) (P S hβ) D ρ σ X B k l s Z u := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hRP := (P S hd).P_mem
  have hkV := csIter_mem_M S hk
  have hsV : s ∈ M.carrier := trans hP hs
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hle := definable_le (P S hβ)
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hap := definable_appName (Q := P S hβ) hX hD.mem
  have ht := definable_thr hc.mem
  have hsd := definable_named (R := P S hd) hX hc.mem hB.mem
  let C := ZFSet.pairSep (fun j z ↦ ∃ q ∈ (P S hβ).P, ∃ Z' ∈ names (P S hd) X,
    z = ZFSet.pair q Z' ∧ NCand (P S hd) (P S hβ) D ρ X B l s Z j q Z')
    ZFSet.omega (ZFSet.prod (P S hβ).P (names (P S hd) X))
  have hC : C ∈ M.carrier := pairSep_mem (by unfold NCand; zfdef [hle, hh, hap, ht, hsd])
    omega_mem (prod_mem hP hY)
  have hCi {j q Z'} : ZFSet.pair j (ZFSet.pair q Z') ∈ C ↔ j ∈ ZFSet.omega ∧ q ∈ (P S hβ).P ∧
      NCand (P S hd) (P S hβ) D ρ X B l s Z j q Z' := by
    constructor
    · intro h
      obtain ⟨_, hj, _, -, heq, q', hq, Z'', -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      exact ⟨hj, hq, h⟩
    · rintro ⟨hj, hq, h⟩
      have hZ' := h.2.1.1.mem_names hX
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, ZFSet.pair_mem_prod.mpr ⟨hq, hZ'⟩, rfl, _, hq, _, hZ',
        rfl, h⟩
  let W := (M.extend _ hG).carrier
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hPW := hVW hP
  have hCW := hVW hC
  have hYW := hVW hY
  have hkW := hVW hkV
  have hGW : genericSet (P S hk) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  let F := ZFSet.pairSep (fun j Z' ↦ ∃ q ∈ (P S hβ).P, restrict q k ∈ genericSet (P S hk) G ∧
    ZFSet.pair j (ZFSet.pair q Z') ∈ C) ZFSet.omega (names (P S hd) X)
  have hF : F ∈ W := pairSep_mem (by zfdef) omega_mem hYW
  obtain ⟨e, he, a, ha, hea⟩ := exists_selection hYW hF fun j ↦ by
    obtain ⟨q, hq, hqG, Z', h⟩ := h j
    exact ⟨Z', h.2.1.1.mem_names hX, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, _,
      h.2.1.1.mem_names hX, rfl, q, hq, hgs.mpr hqG, hCi.mpr ⟨zfNat_mem_omega j, hq, h⟩⟩⟩
  have haF (j : ℕ) : ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧
      NCand (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q (a j) := by
    obtain ⟨_, -, _, -, heq, q, hq, hqG, h⟩ := ZFSet.mem_pairSep.mp (ha j).2
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp heq
    rw [← h₁, ← h₂] at h
    exact ⟨q, hq, hgs.mp hqG, (hCi.mp h).2.2⟩
  obtain ⟨T, hT, hTr⟩ := exists_cover hdk hX hB hc hσ hcg h1 hcw hL hG he (fun j ↦ by
    obtain ⟨_, _, _, h⟩ := haF j
    exact h.2.1) hea
  have hTm := hT.mem
  have hmeet := simultaneous_dense hG hG.one_mem omega_mem
    (R := NMeet (P S hd) (P S hβ) D ρ X B k l s Z T)
    (by unfold NMeet NCand NBig ProperPreservation.Covers; zfdef [hle, hh, hap, ht, hsd])
    (fun j _ t h v hv ↦ h.below hkl hlb hv) (fun j hj ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨q, hq, hqG, h⟩ := haF j
      have hjV : zfNat.{u} j ∈ M.carrier := trans omega_mem hj
      have hZm := h.2.1.1.mem
      obtain ⟨w, hw, hcov⟩ := exists_covers (Q := P S hk) hG hX hZm hTm (A := Thr ρ (zfNat j))
        (by zfdef [ht]) (fun n hn hthr x hx ↦ by
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
          exact hTr j n x hthr hx)
      obtain ⟨v, hv, hvq, hvw⟩ := hG.directed hqG hw
      obtain ⟨hcm, hce, -, hcv⟩ := csIterConcat_props S hk hβ hkb hvq.mem_left hq hvq
      have hvv := lift_le hβ hkb (.refl hvq.mem_left)
      exact ⟨v, hv, _, hcm, _, h.2.1.1.mem_names hX, ⟨hce.symm ▸ hvv, hcv⟩,
        h.refine hkl hlb hvq, fun n hn hthr ↦
          (hcov n hn hthr).lift hkb hdk h.2.1.1.sub hvw.mem_right (lift_le hβ hkb hvw)⟩)
  obtain ⟨u, hu, -, hd'⟩ := hmeet
  refine ⟨u, hu, T, hT.mem_names hX, hT, fun j hj v hv hvk hvu ↦ ?_⟩
  have hvk' := (prefix_iff (S := S) (hβ := hβ) hk hkb).mpr ⟨hv, hvk⟩
  obtain ⟨t, ht, h⟩ := hd' j hj v
    ((csIter_le_iff_of_mem S hk hβ hkb hvk' (hG.subset hu)).mp hvu)
  have := (prefix_iff (S := S) (hβ := hβ) hk hkb).mp ht.mem_left
  exact ⟨t, this.1, this.2, lift_le hβ hkb ht, h⟩

/-- An approximation in `N` at stage `k` by a name covered by `g` extends to one at stage `l`
which puts the values below `i` into `g`. -/
theorem next_named (hdk : d ⊆ k) (hkl : k ⊆ l) (hD : Table (P S hβ) p X D)
    (hB : SmallIn 𝓑 X B) (hDB : Bounded (P S hβ) D B)
    (hc : Width M.carrier c ρ) (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ)
    (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n) (hcw : 𝒲.Wide c) (hLk : Between 𝒲 S hd 𝓑 hk hdk)
    (hLl : Between 𝒲 S hd 𝓑 hl fun _ hx ↦ hkl (hdk hx))
    (hm : Model M.carrier θ N) (hcl : NClosed N (P S hd) (P S hβ) β D ρ σ X B)
    (hgc : NCaptures (P S hd) N X σ g)
    (hkN : k ∈ N) (hkβ : k ∈ β) (hlN : l ∈ N) (hlβ : l ∈ β) (hsN : s ∈ N) (hs : (P S hβ).Le s p)
    (hZN : Z ∈ N) (hZ : Named (P S hd) X ρ B Z)
    (hZg : ∀ n ∈ ZFSet.omega, ProperPreservation.Covers (P S hβ) X s Z g n)
    (ha : AppName (P S hβ) X D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) (hqG : q ∈ G)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (i : ℕ) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ (∃ Z' ∈ N, Named (P S hd) X ρ B Z' ∧
      (∀ n ∈ ZFSet.omega, ProperPreservation.Covers (P S hβ) X r Z' g n) ∧
        AppName (P S hβ) X D l r Z') ∧
        ∀ n ∈ zfNat i, HitName (P S hβ) X D r g n := by
  have ho := csIter_isOrdinal S hβ
  have hkb : k ⊆ β := ho.isTransitive _ hkβ
  have hlb : l ⊆ β := ho.isTransitive _ hlβ
  have hX := hD.set
  have hpre {t} := prefix_iff (S := S) (hβ := hβ) (t := t) hk hkb
  have hZY := hZ.1.mem_names hX
  -- a good condition in the submodel
  have hF := hcl.first [k, l, s, Z] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hlN, hlβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hZY⟩ .nil))))
  obtain ⟨u, huG, hu⟩ := exists_nfound hdk hkl hlb hD hB hc hσ hcg h1 hcw hLk hs.mem_left
    (csIter_mem_M S hl) hZ.1.mem hG
    (exists_ncand hdk hkl hlb hD hB hDB hc hcg h1 hcw hLl hs hZ ha hG hg)
  have hdown {t v} (h : NFound (P S hd) (P S hβ) D ρ σ X B k l s Z t)
      (hv : (P S hβ).Le v t) : NFound (P S hd) (P S hβ) D ρ σ X B k l s Z v := by
    obtain ⟨T, hT, hTs, h⟩ := h
    exact ⟨T, hT, hTs, fun j hj x hx hxk hxv ↦ h j hj x hx hxk (hxv.trans hv)⟩
  obtain ⟨t, htG, ht⟩ := generic_meets_dense_inter_submodel _ hm.elem.1 (hm.trans hF) hF
    (fun t ht ↦ hpre.mpr ⟨(ZFSet.mem_sep.mp ht).1, (ZFSet.mem_sep.mp ht).2.1⟩) (fun v hv ↦ by
      by_cases h : ∃ t, (P S hk).Le t v ∧ NFound (P S hd) (P S hβ) D ρ σ X B k l s Z t
      · obtain ⟨t, ht, h⟩ := h
        have h' := hpre.mp ht.mem_left
        exact ⟨t, ZFSet.mem_sep.mpr ⟨h'.1, h'.2, .inl h⟩, ht⟩
      · have h' := hpre.mp hv
        refine ⟨v, ZFSet.mem_sep.mpr ⟨h'.1, h'.2, .inr fun t ht htk htv hf ↦ h ⟨t, ?_, hf⟩⟩,
          .refl hv⟩
        exact (csIter_le_iff_of_mem S hk hβ hkb (hpre.mpr ⟨ht, htk⟩) hv).mp htv) hq hG hqG
  obtain ⟨ht, htN⟩ := ZFSet.mem_inter.mp ht
  obtain ⟨htP, htk, ht⟩ := ZFSet.mem_sep.mp ht
  have htf : NFound (P S hd) (P S hβ) D ρ σ X B k l s Z t := by
    refine ht.resolve_right fun h ↦ ?_
    obtain ⟨v, hv, hvt, hvu⟩ := hG.directed htG huG
    have h' := hpre.mp (hG.subset hv)
    exact h v h'.1 h'.2 (lift_le hβ hkb hvt)
      (hdown hu (lift_le hβ hkb hvu))
  -- the slalom
  obtain ⟨T, hTN, hT⟩ := hm.pick (hcl.slalom [k, l, s, Z, t] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hlN, hlβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hZY⟩ (.cons ⟨htN, htP⟩ .nil)))))) (by
      obtain ⟨T, hT, h⟩ := htf
      exact ⟨T, ZFSet.mem_sep.mpr ⟨hT, h⟩⟩)
  obtain ⟨hTY, hTs, hTg⟩ := ZFSet.mem_sep.mp hT
  replace hTg : NGood (P S hd) (P S hβ) D ρ X B k l s Z T t := hTg
  -- the index
  obtain ⟨n₀, hn₀⟩ := hgc T hTN hTs
  let j := (Finset.range (max n₀ i)).sup c
  have hj (n : ℕ) (h : Thr ρ (zfNat j) (zfNat n)) : max n₀ i ≤ n := by
    by_contra hlt
    exact absurd ((hc.thr_iff j n).mp h n le_rfl)
      (not_lt.mpr (Finset.le_sup (f := c) (Finset.mem_range.mpr (not_le.mp hlt))))
  have hjN : zfNat.{u} j ∈ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hkN⟩ (zfNat_mem_omega j)
  -- a condition below a candidate of that index
  have hF₂ := hcl.second [k, l, s, Z, T, zfNat j, t] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hlN, hlβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hZY⟩ (.cons ⟨hTN, hTY⟩
      (.cons ⟨hjN, zfNat_mem_omega j⟩ (.cons ⟨htN, htP⟩ .nil)))))))
  obtain ⟨v, hvG, hv⟩ := generic_meets_dense_inter_submodel _ hm.elem.1 (hm.trans hF₂) hF₂
    (fun t ht ↦ hpre.mpr ⟨(ZFSet.mem_sep.mp ht).1, (ZFSet.mem_sep.mp ht).2.1⟩) (fun v hv ↦ by
      by_cases h : ∃ x ∈ (P S hβ).P, (P S hβ).Le x v ∧ (P S hβ).Le x t
      · obtain ⟨x, -, hxv, hxt⟩ := h
        have h₁ := csIter_le_restrict S hk hβ hxv
        have h₂ := csIter_le_restrict S hk hβ hxt
        rw [res_self hv] at h₁
        rw [res_self (hG.subset htG)] at h₂
        have hx := hpre.mp h₁.mem_left
        obtain ⟨y, hy, hyk, hyx, h⟩ := hTg _ (zfNat_mem_omega j) _ hx.1 hx.2 (lift_le hβ hkb h₂)
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, hyk, .inr h⟩,
          ((csIter_le_iff_of_mem S hk hβ hkb (hpre.mpr ⟨hy, hyk⟩) h₁.mem_left).mp hyx).trans h₁⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨(hpre.mp hv).1, (hpre.mp hv).2, .inl h⟩, .refl hv⟩) hq hG hqG
  obtain ⟨hv, hvN⟩ := ZFSet.mem_inter.mp hv
  obtain ⟨hvP, hvk, hv⟩ := ZFSet.mem_sep.mp hv
  have hvm : NMeet (P S hd) (P S hβ) D ρ X B k l s Z T (zfNat j) v := by
    refine hv.resolve_left fun h ↦ h ?_
    obtain ⟨x, hx, hxv, hxt⟩ := hG.directed hvG htG
    exact ⟨x, (hpre.mp (hG.subset hx)).1, lift_le hβ hkb hxv, lift_le hβ hkb hxt⟩
  -- the candidate
  obtain ⟨z, hzN, hz⟩ := hm.pick (hcl.pair [k, l, s, Z, T, zfNat j, v] (.cons ⟨hkN, hkβ⟩
    (.cons ⟨hlN, hlβ⟩ (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hZY⟩ (.cons ⟨hTN, hTY⟩
      (.cons ⟨hjN, zfNat_mem_omega j⟩ (.cons ⟨hvN, hvP⟩ .nil)))))))) (by
      obtain ⟨r, hr, Z', hZ', h⟩ := hvm
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hZ'⟩, r, hr, Z', hZ', rfl, h⟩⟩)
  obtain ⟨-, r, hr, Z', hZ', rfl, ⟨hvr, hrv⟩, ⟨hrs, hZs, hra, hold⟩, hbig⟩ := ZFSet.mem_sep.mp hz
  replace hvr : (P S hβ).Le v (restrict r k) := hvr
  replace hrv : (P S hβ).Le r v := hrv
  replace hrs : (P S hβ).Le r s := hrs
  replace hra : AppName (P S hβ) X D l r Z' := hra
  obtain ⟨hrN, hZN'⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hzN
  refine ⟨r, hrN, hrs, hG.upward hvG (res_mem hk hr) ((csIter_le_iff_of_mem S hk hβ hkb
    (hG.subset hvG) (res_mem hk hr)).mp hvr), ⟨Z', hZN', hZs, fun n hn ↦ ?_, hra⟩, fun n hn ↦ ?_⟩
  · by_cases h : Thr ρ (zfNat j) n
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hcov : ProperPreservation.Covers (P S hβ) X v Z' T (zfNat n) := hbig _ hn h
      exact (hcov.below hrv).enlarge (hn₀ n ((le_max_left _ _).trans (hj n h)))
    · intro s' hs' hsr x hx v' hv' hvZ hsv
      have hvR := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hZs.1.sub hvZ)).2).1
      exact hZg n hn s' hs' (hsr.trans hrs) x hx v' hv' ((hold n hn h).2 v' hvR x hx hvZ) hsv
  · obtain ⟨n, hni, rfl⟩ := mem_zfNat_nat_iff.mp hn
    refine (hold _ (zfNat_mem_omega n) fun h ↦ ?_).1.covers hD
      ((hZg _ (zfNat_mem_omega n)).below hrs)
    exact absurd ((le_max_right _ _).trans (hj n h)) (not_le.mpr hni)

/-- Below every condition some name for a slalom is hit by a bounded table. -/
theorem exists_hitName (hprop : CSIterAllProper M S) (hdβ : d ∈ β)
    (hlim : ∀ k ∈ β, insert k k ∈ β)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) (hdk : d ⊆ k), Between 𝒲 S hd 𝓑 hk hdk)
    (hD : Table (P S hβ) p X D) (hB : SmallIn 𝓑 X B)
    (hDB : Bounded (P S hβ) D B) (hp : p ∈ (P S hβ).P) {ζ : ZFSet.{u}}
    (hc : Width M.carrier c ρ) (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ)
    (hζ : Width M.carrier (fun n ↦ c n * c n * c n * c n) ζ)
    (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n) (hcw : 𝒲.Wide c) :
    ∃ q, (P S hβ).Le q p ∧ ∃ g, Small (P S hd) X (Narrow M.carrier ζ) g ∧
      ∀ n ∈ ZFSet.omega, HitName (P S hβ) X D q g n := by
  have hX := hD.set
  have hDm := hD.mem
  have hP := (P S hβ).P_mem
  have hβV := csIter_mem_M S hβ
  have hdV := csIter_mem_M S hd
  have hpV : p ∈ M.carrier := trans hP hp
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hle := definable_le (P S hβ)
  have hh := definable_hitName (Q := P S hβ) hX hDm
  have ha := definable_appName (Q := P S hβ) hX hDm
  have hs := definable_named (R := P S hd) hX hc.mem hB.mem
  obtain ⟨T, hT, hcl⟩ := exists_nclosed (R := P S hd) (Q := P S hβ) hβV hX hDm hB.mem hc.mem hσ.mem
  obtain ⟨T', hT', hcl'⟩ := code_sections (V := M.carrier) (domains := [β]) (prod_mem hP hY)
    (by simp [hβV]) (R := fun ν ↦ ∃ s ∈ (P S hβ).P, ∃ Z ∈ names (P S hd) X,
      ν 0 = ZFSet.pair s Z ∧ (P S hβ).Le s p ∧ Named (P S hd) X ρ B Z ∧
        AppName (P S hβ) X D (ν 1) s Z) (by zfdef [hle, ha, hs])
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [(P S hβ).P, (P S hβ).le,
    TransitiveModel.powersetIn M.carrier (P S hβ).P, T, T', d]) (by
      simp [hP, hT, hT', hdV, (P S hβ).le_mem, powersetIn_mem hP])
  have hPN := hN (P S hβ).P (by simp)
  obtain ⟨w, H, hw0⟩ := exists_route_from hprop hdβ hlim hm (hN d (by simp))
    (hm.elem.2.2.1 (hN _ (by simp))) hPN (hN (P S hβ).le (by simp))
  have hdw (i : ℕ) : d ⊆ stage w i := by
    rw [← hw0]
    exact H.sequence.mono (Nat.zero_le i)
  replace hcl := hcl θ N hm (hN T (by simp))
  replace hcl' := hcl' θ N hm (hN T' (by simp))
  -- the first approximation
  obtain ⟨z, hzN, hz⟩ := hm.pick (hcl' [stage w 0] (.cons (H.info 0) .nil)) (by
    obtain ⟨K, hK, hpK⟩ := exists_generic M (P S (H.index 0)) (res_mem (H.index 0) hp)
    obtain ⟨s, hsp, -, Z, hZ, ha⟩ := (h _ (H.info 0).2 (H.index 0) (hdw 0)).exists_app _ (H.sub 0)
      hD hB hDB (.refl hp) hK hpK hc hcg h1 hcw
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsp.mem_left, hZ.1.mem_names hX⟩,
      s, hsp.mem_left, Z, hZ.1.mem_names hX, rfl, hsp, hZ, ha⟩⟩)
  obtain ⟨-, s, -, Z, -, rfl, hsp, hZ, hsZ⟩ := ZFSet.mem_sep.mp hz
  replace hsZ : AppName (P S hβ) X D (stage w 0) s Z := hsZ
  obtain ⟨hsN, hZN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hzN
  obtain ⟨g, hg, hZg, hgc⟩ := exists_ncaptures hX hc hσ hζ hcg h1 hm hZN hZ.1
  -- the requirements
  let J i s := (P S hβ).Le s p ∧ (∃ k ∈ β, ZFSet.pair i k ∈ w ∧ ∃ Z ∈ N, Named (P S hd) X ρ B Z ∧
    (∀ n ∈ ZFSet.omega.{u}, ProperPreservation.Covers (P S hβ) X s Z g n) ∧
      AppName (P S hβ) X D k s Z) ∧
      ∀ n ∈ i, HitName (P S hβ) X D s g n
  have hNm := hm.elem.1
  have hgm := hg.mem
  have hw := H.mem
  have hcv := definable_covers (Q := P S hβ) hX hgm
  have hJ : Definable2 M.carrier J := by unfold J; zfdef [hle, hh, ha, hs, hcv]
  have hwk {i : ℕ} {k} (hk : ZFSet.pair (zfNat i) k ∈ w) : k = stage w i :=
    (apply_eq_of_mem (isFunction_of_isFunc H.func) hk).symm
  obtain ⟨q, hqs, hq⟩ := LabelFusion.exists_fusion H hJ (fun i K hK q hqK hq s hsN hsP hsK hJs ↦ by
    obtain ⟨hsp, ⟨k, -, hk, Z, hZN, hZ, hZg, ha⟩, -⟩ := hJs
    obtain rfl := hwk hk
    obtain ⟨r, hrN, hrs, hrK, ⟨Z', hZN', hZ', hZg', ha'⟩, hh⟩ := next_named (hl := H.index (i+1))
      (hdw i) (H.grow i) hD hB hDB hc hσ hcg h1 hcw (h _ (H.info i).2 _ _)
      (h _ (H.info (i+1)).2 _ _) hm hcl hgc (H.info i).1 (H.info i).2
      (H.info (i+1)).1 (H.info (i+1)).2 hsN hsp hZN hZ hZg ha hK hsK hqK hq (i+1)
    exact ⟨r, hrN, hrs, hrK, hrs.trans hsp, ⟨_, (H.info (i+1)).2, H.entry (i+1), Z', hZN', hZ',
      hZg', ha'⟩, hh⟩) hsp.mem_left hsN ⟨hsp, ⟨_, (H.info 0).2, H.entry 0, Z, hZN, hZ,
        fun n _ ↦ .of_subset fun _ h ↦ hZg h, hsZ⟩,
        fun n hn ↦ (ZFSet.notMem_empty n hn).elim⟩
  refine ⟨q, hqs.trans hsp, g, hg, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine .of_dense fun v _ hv ↦ ?_
  obtain ⟨u, huv, r, -, hur, hJr⟩ := hq (n+1) v hv
  exact ⟨u, huv, (hJr.2.2 _ (mem_zfNat_nat_iff.mpr ⟨n, by omega, rfl⟩)).below hur⟩

/-- **Localization at limits.** If in a proper countable support iteration all stages between `d`
and a limit stage localize functions over stage `d`, for the bounds and widths of a class, then so
does the limit stage. -/
theorem between_limit (hprop : CSIterAllProper M S) (hdβ : d ∈ β) (hdb : d ⊆ β)
    (hlim : ∀ k ∈ β, insert k k ∈ β)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) (hdk : d ⊆ k), Between 𝒲 S hd 𝓑 hk hdk) :
    Between 𝒲 S hd 𝓑 hβ hdb := by
  intro G hG e γ he heg he1 hew X hX F hF hFX hFin f hf hfun hfF
  let H := {p | p ∈ (P S hd).P ∧ p ∈ G}
  have hH : IsGeneric (P S hd) H := csIter_generic_restrict S hd hβ hdb hG
  obtain ⟨c, ρ, hc, hcg, h1, hcw, hce⟩ := 𝒲.root he heg he1 hew
  obtain ⟨δ, hδ⟩ := hc.mul hc
  obtain ⟨σ, hσ⟩ := hδ.mul hc
  obtain ⟨ζ, hζ⟩ := hσ.mul hc
  obtain ⟨B, hB, hBF⟩ := exists_smallIn hX hH hF hFX hFin
  obtain ⟨p, hp, D, hD, hDB, hs⟩ := exists_boundedTable hG hX hB.mem hf hfun
    fun n x hx ↦ (reads_restrict hB.sub).mp ((hBF n x).mpr (hfF hx))
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hsl := definable_small (Q := P S hd) hX (definable_narrow hζ.mem)
  obtain ⟨q, hq, ⟨g, -, hg, hhit⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ g ∈ names (P S hd) X, Small (P S hd) X (Narrow M.carrier ζ) g ∧
      ∀ n ∈ ZFSet.omega, HitName (P S hβ) X D q g n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      obtain ⟨q, hq, g, hg, h⟩ := exists_hitName hprop hdβ hlim h (hD.below hvp) hB hDB hv hc hσ
        hζ hcg h1 hcw
      exact ⟨q, hq.mem_left, hq, g, hg.mem_names hX, hg, h⟩)
  refine ⟨read H X g, (hg.slim hζ hX hH).mono fun n ↦ (le_of_eq ?_).trans (hce n), fun z hz ↦ ?_⟩
  · ring
  · obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    exact (mem_read hg.sub).mpr ((reads_restrict hg.sub).mpr
      ((hhit n hn).captured hD hg.mem hG hfun hs hq hz))

end TopologyByExample.Forcing.CreatureQSet
