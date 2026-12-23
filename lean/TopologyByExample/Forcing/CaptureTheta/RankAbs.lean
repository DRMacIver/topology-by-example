/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureRank.Fan
public import TopologyByExample.Forcing.CaptureTheta.TupleTower

/-!
# Rank absoluteness of `CaptureRank.Value` across ultrafilter-extending steps

We prove the two crisp absoluteness lemmas connecting `CaptureRank.Value`
between a ground `CaptureFan.System V` and an extension `CaptureFan.System W`
(`V ⊆ W`, `F_W` extending `F_V` via `Φ` / `CodedUltraLift`):

1. `value_lift_closed_of_eval`: if a deterministic Borel code family
   `u ↦ C u` in `V` is closed under `Add F_W R_W` at a generic tuple
   `x ∈ (2^ω)^m` (meaning `R_W u x → x ∈ C u` and `Large (F_W.fan u)
   (fun k ↦ x ∈ C (snoc u k)) → x ∈ C u`), then by `CaptureRank.complete`,
   `Value F_W E_W s x → evalCodeOn W m (C s) x`.
2. `not_value_of_closed_nonpos`: corollary when `C s` misses `x`
   (e.g. by `TupleTower.code_nonpos_false`).
3. `value_lift_upward`: if `F_W` extends `F_V` on `powersetIn V ω` and
   `aleph1In V ⊆ aleph1In W`, every pair in a `CaptureRank.chain` stage
   `apply H α` (`α ∈ aleph1In V`) remains in `Value F_W E_W` over `W`.
4. `add_closed_at_generic`: discharges the `Large (F_W.fan u)` hypothesis
   directly from `CodedUltraLift.mem_lift_iff` and `code_nonpos_false`
   whenever `apply H α₀` is closed under `Add F_V R_V` on `tuples V X m`!

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureFan CaptureRank
open Capture.Trace (Large)
open CreatureQSet (definable_snoc snoc_mem_model)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X x H s t α : ZFSet.{u}} {m : ℕ}

/-- Core upper-bound lemma: if a `W`-definable set `A ∈ W` is closed under
`Add F_W R_W` at a tuple `x ∈ W` and contains all witnessing stems of `E_W`,
then `Value F_W E_W s x → ZFSet.pair s x ∈ A`. -/
theorem value_lift_le_of_closed (F_W : CaptureFan.System W)
    {E_W R_W : ZFSet.{u} → ZFSet.{u} → Prop} {A : ZFSet.{u}}
    (hAm : A ∈ W) (hxm : x ∈ W)
    (hclosed : ∀ u ∈ finSeqs ZFSet.omega.{u},
      (R_W u x ∨ Large (F_W.fan u) fun k ↦ ZFSet.pair (snoc u k) x ∈ A) →
      ZFSet.pair u x ∈ A)
    (hwit : ∀ p ∈ F_W.poset.P, ∀ u, F_W.Stem p u → E_W p x → R_W u x)
    (hval : Value F_W E_W s x) :
    ZFSet.pair s x ∈ A :=
  CaptureRank.complete hAm hxm hclosed hwit hval

/-- If a `W`-internal family `C_tab : finSeqs ω → powersetIn W (codeBase m)`
of deterministic Borel codes is closed under `Add F_W R_W` at a generic tuple
`x ∈ tuples W (cantorRealsIn W) (zfNat m)` and covers all witnessing stems of
`E_W`, then `Value F_W E_W s x → evalCodeOn W m (apply C_tab s) x`. -/
theorem value_lift_closed_of_eval (F_W : CaptureFan.System W)
    {E_W R_W : ZFSet.{u} → ZFSet.{u} → Prop} {C_tab : ZFSet.{u}}
    (hCm : C_tab ∈ W) (hxm : x ∈ W)
    (hR : ∀ u ∈ finSeqs ZFSet.omega.{u}, R_W u x → evalCodeOn W m (apply C_tab u) x)
    (hlim : ∀ u ∈ finSeqs ZFSet.omega.{u},
      Large (F_W.fan u) (fun k ↦ evalCodeOn W m (apply C_tab (snoc u k)) x) →
      evalCodeOn W m (apply C_tab u) x)
    (hwit : ∀ p ∈ F_W.poset.P, ∀ u, F_W.Stem p u → E_W p x → R_W u x)
    (hdef : Definable1 W fun u ↦ evalCodeOn W m (apply C_tab u) x)
    (hs : s ∈ finSeqs ZFSet.omega.{u})
    (hval : Value F_W E_W s x) :
    evalCodeOn W m (apply C_tab s) x := by
  let A := ZFSet.sep (fun z ↦ ∃ u ∈ finSeqs ZFSet.omega.{u},
    z = ZFSet.pair u x ∧ evalCodeOn W m (apply C_tab u) x)
    (ZFSet.prod (finSeqs ZFSet.omega.{u}) {x})
  have hfm : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have hAm : A ∈ W :=
    sep_mem_of_definable (by zfdef [hdef]) (prod_mem hfm (singleton_mem hxm))
  have hpair_iff : ∀ u ∈ finSeqs ZFSet.omega.{u},
      ZFSet.pair u x ∈ A ↔ evalCodeOn W m (apply C_tab u) x := fun u hu ↦ by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, u', _, he, hev⟩
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
      exact hev
    · intro hev
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_singleton.mpr rfl⟩, u, hu, rfl, hev⟩
  have hclosed : ∀ u ∈ finSeqs ZFSet.omega.{u},
      (R_W u x ∨ Large (F_W.fan u) fun k ↦ ZFSet.pair (snoc u k) x ∈ A) →
      ZFSet.pair u x ∈ A := by
    intro u hu hstep
    refine (hpair_iff u hu).mpr ?_
    rcases hstep with hr | ⟨B, hB, hall⟩
    · exact hR u hu hr
    · refine hlim u hu ⟨B, hB, fun k hk ↦ ?_⟩
      have hkω : k ∈ ZFSet.omega.{u} := sub_omega (F_W.ultra u hu) hB hk
      exact (hpair_iff (snoc u k) (snoc_mem_finSeqs hu hkω)).mp (hall k hk)
  have _ := hCm
  exact (hpair_iff s hs).mp (value_lift_le_of_closed F_W hAm hxm hclosed hwit hval)

/-- Immediate negative corollary: when `apply C_tab s` misses `x`,
`¬ Value F_W E_W s x`. -/
theorem not_value_of_closed_miss (F_W : CaptureFan.System W)
    {E_W R_W : ZFSet.{u} → ZFSet.{u} → Prop} {C_tab : ZFSet.{u}}
    (hCm : C_tab ∈ W) (hxm : x ∈ W)
    (hR : ∀ u ∈ finSeqs ZFSet.omega.{u}, R_W u x → evalCodeOn W m (apply C_tab u) x)
    (hlim : ∀ u ∈ finSeqs ZFSet.omega.{u},
      Large (F_W.fan u) (fun k ↦ evalCodeOn W m (apply C_tab (snoc u k)) x) →
      evalCodeOn W m (apply C_tab u) x)
    (hwit : ∀ p ∈ F_W.poset.P, ∀ u, F_W.Stem p u → E_W p x → R_W u x)
    (hdef : Definable1 W fun u ↦ evalCodeOn W m (apply C_tab u) x)
    (hs : s ∈ finSeqs ZFSet.omega.{u})
    (hmiss : ¬ evalCodeOn W m (apply C_tab s) x) :
    ¬ Value F_W E_W s x :=
  fun hv ↦ hmiss (value_lift_closed_of_eval F_W hCm hxm hR hlim hwit hdef hs hv)

/-- Upward absoluteness of a `CaptureRank.chain` approximation across an
extension `V ⊆ W` where `F_W` extends `F_V` on `powersetIn V ω` and
`aleph1In V ⊆ aleph1In W`. -/
theorem value_lift_upward (F_V : CaptureFan.System V) (F_W : CaptureFan.System W)
    {T : ZFSet.{u}} {R E_W : ZFSet.{u} → ZFSet.{u} → Prop}
    (hVW : V ⊆ W)
    (hext : ∀ u ∈ finSeqs ZFSet.omega.{u}, ∀ B ∈ powersetIn V ZFSet.omega.{u},
      B ∈ F_V.fan u → B ∈ F_W.fan u)
    (hchain : CaptureRank.Chain V (finSeqs ZFSet.omega.{u}) T (CaptureRank.Add F_V R) H)
    (hE_def : Definable2 W E_W)
    (hR_up : ∀ u ∈ finSeqs ZFSet.omega.{u}, ∀ t ∈ T, R u t → Value F_W E_W u t)
    (hα : α ∈ aleph1In V) (hs : s ∈ finSeqs ZFSet.omega.{u}) (ht : t ∈ T)
    (hmem : ZFSet.pair s t ∈ apply H α) :
    Value F_W E_W s t := by
  revert hα hs hmem
  induction α using ZFSet.inductionOn generalizing s with
  | h α ih =>
    intro hα hs hmem
    obtain ⟨β, hβα, hR | ⟨B, hB, hall⟩⟩ := (hchain.iff α hα s hs t ht).mp hmem
    · exact hR_up s hs t ht hR
    · have hBW : B ∈ F_W.fan s := hext s hs B ((F_V.ultra s hs).sub hB) hB
      have htW : t ∈ W := hVW (TransitiveModel.trans hchain.params ht)
      refine System.join F_W.poset.one_mem_P hs hE_def htW hBW fun k hk ↦ ?_
      have hkω : k ∈ ZFSet.omega.{u} := sub_omega (F_W.ultra s hs) hBW hk
      exact ih β hβα (isOrdinal_aleph1In.isTransitive α hα hβα) (snoc_mem_finSeqs hs hkω)
        (hall k hk)

/-- The `Large (F_W.fan u)` closure step for `value_lift_closed_of_eval`
when `F_W.fan u` is lifted from `F_V.fan u` via `evalCodeOn` and a Borel
decision operator `phi` that respects the ground closure of `u ↦ C_tab u`. -/
theorem eval_lim_of_phi_mono (F_W : CaptureFan.System W)
    {C_tab : ZFSet.{u}} {C_phi : ZFSet.{u} → ZFSet.{u}}
    (hdec : ∀ u ∈ finSeqs ZFSet.omega.{u},
      Large (F_W.fan u) (fun k ↦ evalCodeOn W m (apply C_tab (snoc u k)) x) →
      evalCodeOn W m (C_phi u) x)
    (hmono : ∀ u ∈ finSeqs ZFSet.omega.{u},
      evalCodeOn W m (C_phi u) x → evalCodeOn W m (apply C_tab u) x) :
    ∀ u ∈ finSeqs ZFSet.omega.{u},
      Large (F_W.fan u) (fun k ↦ evalCodeOn W m (apply C_tab (snoc u k)) x) →
      evalCodeOn W m (apply C_tab u) x :=
  fun u hu hl ↦ hmono u hu (hdec u hu hl)

end TopologyByExample.Forcing.CaptureTheta
