/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Rows
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.TestSystems.TotallyProper
import TopologyByExample.Forcing.Examples.PFADefs

/-!
# The splitting posets preserve covering by narrow tests

The posets of trees with thin creatures have the one-step property for all points and all sequences
of lengths. The parameter is a pair of a set in the ground model and a set `H(κ)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

section Sets

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}} {l : ℕ → ℕ}

/-- The relation between finite sequences and their lengths belongs to every model. -/
theorem lengths_mem : lengths.{u} ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  exact pairSep_mem (by zfdef) (finSeqs_mem_of_mem hω) hω

/-- The relation between finite sequences and their extensions belongs to every model. -/
theorem extensions_mem : extensions.{u} ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : Seqs.{u} ∈ V := finSeqs_mem_of_mem hω
  exact pairSep_mem (by zfdef; exact .snoc (.var _) (.var _)) hF (prod_mem hω hF)

/-- The members of a list, packed into one set. -/
noncomputable def pack (xs : List ZFSet.{u}) : ZFSet.{u} := xs.foldr ZFSet.pair ∅

/-- The pack belongs to the model. -/
theorem pack_mem {xs : List ZFSet.{u}} (h : ∀ x ∈ xs, x ∈ V) : pack xs ∈ V := by
  induction xs with
  | nil => exact empty_mem V
  | cons y ys ih => exact pair_mem (h y (.head _)) (ih fun x hx ↦ h x (.tail _ hx))

/-- A submodel which contains the pack contains the members of the list. -/
theorem mem_of_pack_mem (hm : PPointLimit.Model V θ N) {xs : List ZFSet.{u}} (h : pack xs ∈ N) :
    ∀ x ∈ xs, x ∈ N := by
  induction xs with
  | nil => exact fun x hx ↦ (List.not_mem_nil hx).elim
  | cons y ys ih =>
    obtain ⟨h1, h2⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [h1, ih h2 x hx]

/-- **The lengths can be recovered from the set of rates.** -/
theorem ar_of_rates (hN : ArithModel V θ N) (hR : rates.{u} l ∈ N) :
    Ar (reals N) fun p : ℕ × ℕ ↦ l p.1 = p.2 := by
  have h𝒩 := hN.arithClosed
  have hne := hN.nonempty
  have hω := hN.omega
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun n m a ↦ ∃ (L : ℕ) (t : List Str) (s : Str),
    encode (m, L) = n ∧ encode t = a ∧ t.length = 1 ∧ t[0]? = some s ∧ s.length = L)
    (by arith h𝒩)
  have h1 := MeasuredQSet.ar_mem (hN.real (R := fun n ↦ ∃ m ∈ ZFSet.omega.{u},
    ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n (ZFSet.pair m a) ∈ φ ∧ ∃ ρ ∈ rates.{u} l,
      ZFSet.pair m a ∈ ρ) (by bdef hne))
  refine (h1.comp h𝒩 Primrec.encode).of_iff fun ⟨m, L⟩ ↦ ?_
  constructor
  · rintro ⟨m', hm, a, ha, h2, ρ, hρ, h3⟩
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨L', t, s, h4, rfl, -, h5, h6⟩ := (hφi _ _ _).mp h2
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective h4)
    obtain ⟨e, rfl⟩ := mem_rates.mp hρ
    obtain ⟨t', h7, -, h8, -⟩ := mem_rate.mp h3
    obtain rfl := encode_injective h7
    exact (h8 s (List.mem_of_getElem? h5)).symm.trans h6
  · intro (h2 : l m = L)
    refine ⟨_, zfNat_mem_omega m, _, zfNat_mem_omega (encode [List.replicate L true]),
      (hφi _ _ _).mpr ⟨L, _, _, rfl, rfl, rfl, rfl, List.length_replicate⟩, _,
      mem_rates.mpr ⟨0, rfl⟩, mem_rate.mpr ⟨_, rfl, List.nodup_singleton _, fun s hs ↦ ?_, 0,
        by simp, by simp⟩⟩
    rw [List.mem_singleton.mp hs, List.length_replicate, h2]

end Sets

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y Y' H θ N : ZFSet.{u}} {l : ℕ → ℕ}

/-- The environment with another set of indices. -/
def Env.withY (K : Env.{u}) (Z : ZFSet.{u}) : Env.{u} := { K with Y := Z }

/-- **The set of conditions is given by a set of indices in the submodel.** -/
theorem exists_target_mem (hN : ArithModel V θ N) (hMV : M ⊆ V) (hv : D.Valid V)
    (hL : Large V (D.conds V ZFSet.omega Y) H) (hY : Y ∈ V)
    (hC : D.conds V ZFSet.omega Y ∈ N) (hH : H ∈ N) (hfull : D.full ∈ N) (hβ : D.β ∈ N)
    (hE : D.E ∈ N) (hΩ : aleph1In M ∈ N) (hlen : lengths.{u} ∈ N) (hext : extensions.{u} ∈ N) :
    ∃ Y' ∈ N, D.conds V ZFSet.omega Y' = D.conds V ZFSet.omega Y := by
  have hne := hN.nonempty
  have hω := hN.omega
  have h0 : (∅ : ZFSet.{u}) ∈ N := hN.nat 0
  have hΩω := prod_mem_submodel hN.model hΩ hω
  have hnats : ∀ O ∈ V, O ⊆ ZFSet.omega → O ∈ H := fun _ hO hs ↦ hL.sub hO hL.omega hs
  have hsubH {p : ZFSet.{u}} (hp : p ∈ D.conds V ZFSet.omega Y) : p ∈ H :=
    hL.trans.mem_trans hp hL.poset
  -- The conditions depend only on the countable ordinals in the set of indices.
  have hinter {p : ZFSet.{u}} : D.IsCond ZFSet.omega (Y ∩ aleph1In M) p ↔
      D.IsCond ZFSet.omega Y p := by
    have h1 {α : ZFSet.{u}} (hα : α ∈ aleph1In M) (j d : ℕ) :
        D.Right (Y ∩ aleph1In M) α j d ↔ D.Right Y α j d := by
      unfold Params.Right
      rw [ZFSet.mem_inter, and_iff_left hα]
    constructor
    · exact fun h ↦ ⟨h.sub, h.ne, h.down, h.next, h.big, fun α hα ↦ (h.right α hα).imp
        fun k hk t ht hl hT ↦ (hk t ht hl hT).imp fun d hd ↦ ⟨hd.1, (h1 hα _ _).mp hd.2⟩⟩
    · exact fun h ↦ ⟨h.sub, h.ne, h.down, h.next, h.big, fun α hα ↦ (h.right α hα).imp
        fun k hk t ht hl hT ↦ (hk t ht hl hT).imp fun d hd ↦ ⟨hd.1, (h1 hα _ _).mpr hd.2⟩⟩
  have hbd : BDef N fun ρ ↦ (∀ p ∈ D.conds V ZFSet.omega Y,
      (env D V ZFSet.omega Y H |>.withY (ρ 0)).Cond p) ∧ ∀ p ∈ H,
        (env D V ZFSet.omega Y H |>.withY (ρ 0)).Cond p → p ∈ D.conds V ZFSet.omega Y := by
    unfold Env.Cond Env.BigFrom Env.Snoc Env.Right Env.withY
    dsimp only [PointKept.env]
    bdef hne
  have hcond {Z p : ZFSet.{u}} (hp : p ∈ V) :
      (env D V ZFSet.omega Y H |>.withY Z).Cond p ↔ D.IsCond ZFSet.omega Z p :=
    cond_iff (D := D) (T := ZFSet.omega) (Y := Z) (H := H) hp hnats
  have hYV : Y ∩ aleph1In M ∈ V := inter_mem hY (hN.model.trans hΩ)
  obtain ⟨Y', hY'N, h1, h2⟩ := exists_mem_model hN.model hΩ (R := fun Z ↦
    (∀ p ∈ D.conds V ZFSet.omega Y, (env D V ZFSet.omega Y H |>.withY Z).Cond p) ∧
      ∀ p ∈ H, (env D V ZFSet.omega Y H |>.withY Z).Cond p → p ∈ D.conds V ZFSet.omega Y) hbd hYV
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2) ⟨fun p hp ↦ by
      obtain ⟨hpV, hp⟩ := (mem_conds_of_valid hMV hv).mp hp
      exact (hcond hpV).mpr (hinter.mpr hp), fun p hp hc ↦ by
      have hpV := trans hL.mem hp
      exact (mem_conds_of_valid hMV hv).mpr ⟨hpV, hinter.mp ((hcond hpV).mp hc)⟩⟩
  refine ⟨Y', hY'N, ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩⟩
  · obtain ⟨hpV, hp⟩ := (mem_conds_of_valid hMV hv).mp hp
    have hfullH : D.full ∈ H := hsubH ((mem_conds hMV).mpr ⟨hMV Params.full_mem, .inl rfl⟩)
    exact h2 p (hL.sub hpV hfullH hp.sub) ((hcond hpV).mpr hp)
  · have hpV := ((mem_conds_of_valid hMV hv).mp hp).1
    exact (mem_conds_of_valid hMV hv).mpr ⟨hpV, (hcond hpV).mp (h1 p hp)⟩

/-- Posets with the same conditions are equal. -/
theorem poset_congr (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) (hY' : Y' ∈ V)
    (h : D.conds V T Y' = D.conds V T Y) : D.poset hMV hT hY' = D.poset hMV hT hY := by
  unfold Params.poset
  congr 1
  rw [h]

section Settings

variable {W : CTM.{u}} {Q : ForcingPoset W.carrier} {z : ZFSet.{u}} {x : ℕ → Bool}

/-- **Points.** The poset has the one-step property for points if in each submodel there are
parameters which give it. -/
theorem oneStepR_points_of_settings (hx : {i | x i = true} ∈ reals W.carrier)
    (hz : ∀ θ N, PPointLimit.Model W.carrier θ N → z ∈ N → primSet ∈ N)
    (h : ∀ θ N, ArithModel W.carrier θ N → Q.P ∈ N → z ∈ N → rates.{u} l ∈ N →
      ∃ (V : Set ZFSet.{u}) (_ : TransitiveModel V) (D : Params V) (Y H : ZFSet.{u})
        (hS : Setting D W.carrier ZFSet.omega Y H θ N l),
          D.poset hS.sub hS.T_mem hS.Y_mem = Q) :
    OneStepR W (pointSystem x) (rates l) Q z := by
  intro θ N 𝒲 𝒟 r g c n hθ hreg h1 hpowθ hN hPc hPo hzN hTN hRN hg hDN _ hD hWR hrN _ hi hf
  have hm : PPointLimit.Model W.carrier θ N := ⟨hθ, hreg, h1, hN⟩
  obtain ⟨V, _, D, Y, H, hS, rfl⟩ := h θ N ⟨hm, hz θ N hm hzN⟩ hPc hzN hRN
  exact hS.exists_kept hpowθ ⟨hPc, hPo⟩ hTN hx hRN hg hDN hD hWR hrN hi hf

end Settings

/-- The set of the parameters of the splitting posets, for submodels. -/
noncomputable def params (D : Params M) : ZFSet.{u} :=
  pack [primSet, D.full, D.β, D.E, D.x, aleph1In M, lengths, extensions, codeSet]

/-- The set of the parameters belongs to the ground model. -/
theorem params_mem (D : Params M) : params D ∈ M :=
  pack_mem (by simp [primSet_mem, Params.full_mem, D.β_mem, D.E_mem, D.family.mem,
    aleph1In_mem, lengths_mem, extensions_mem, codeSet_mem])

/-- **A submodel which contains the parameters and the set of conditions gives a setting.** -/
theorem exists_setting (hl : D.N = MeasuredQSet.labels) (hthin : D.sys.Thins)
    (hnar : Narrow D.sys.fix) {W : CTM.{u}} (hMW : M ⊆ W.carrier) (hv : D.Valid W.carrier)
    {κ : ZFSet.{u}} (hκ : κ ∈ W.carrier) (hκr : IsRegularCardinalIn W.carrier κ)
    (hκ1 : aleph1In W.carrier ∈ κ) (hY : Y ∈ W.carrier)
    (hpow : powersetIn W.carrier (powersetIn W.carrier (D.poset hMW omega_mem hY).P) ∈
      heredCardLtIn W.carrier κ) (hm : PPointLimit.Model W.carrier θ N)
    (hPc : (D.poset hMW omega_mem hY).P ∈ N) (hHN : heredCardLtIn W.carrier κ ∈ N)
    (hz : params D ∈ N) (hlN : Ar (reals N) fun p : ℕ × ℕ ↦ l p.1 = p.2) :
    ∃ (Y' : ZFSet.{u}) (hS : Setting D W.carrier ZFSet.omega Y' (heredCardLtIn W.carrier κ) θ N l),
      D.poset hS.sub hS.T_mem hS.Y_mem = D.poset hMW omega_mem hY := by
  have hpk := mem_of_pack_mem hm hz
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hpk
  obtain ⟨hprim, hfull, hβ, hE, hxN, hΩ, hlen, hext, hcode⟩ := hpk
  have hA : ArithModel W.carrier θ N := ⟨hm, hprim⟩
  have hCW : D.conds W.carrier ZFSet.omega Y ∈ W.carrier := conds_mem hMW omega_mem hY
  have hpC := powersetIn_mem hCW
  have htr := heredCardLtIn_isTransitive hκ hκr.1
  have hCH : D.conds W.carrier ZFSet.omega Y ∈ heredCardLtIn W.carrier κ :=
    htr.mem_trans ((mem_powersetIn hCW).mpr ⟨hCW, fun _ h ↦ h⟩)
      (htr.mem_trans ((mem_powersetIn hpC).mpr ⟨hpC, fun _ h ↦ h⟩) hpow)
  have hL := large_heredCardLtIn hκr hκ
    (hκr.1.1.isTransitive.mem_trans omega_mem_aleph1In hκ1) hCH
  obtain ⟨Y', hY', he⟩ := exists_target_mem hA hMW hv hL hY hPc hHN hfull hβ hE hΩ hlen hext
  have hY'W := hm.trans hY'
  have hωN := hA.omega
  have hS : Setting D W.carrier ZFSet.omega Y' (heredCardLtIn W.carrier κ) θ N l := by
    refine ⟨hMW, omega_mem, hY'W, hA, hv, he.symm ▸ hL, ⟨?_, hHN, hfull, hβ, hE, hΩ, hωN, hY', hωN,
      hA.nat 0, hlen, hext, hcode, prod_mem_submodel hm hωN hωN, prod_mem_submodel hm hΩ hωN,
      prod_mem_submodel hm ?_ hHN⟩, hxN, hlN, hl, hthin, hnar⟩
    · exact (congrArg (· ∈ N) he).mpr hPc
    · exact (congrArg (· ∈ N) he).mpr hPc
  exact ⟨Y', hS, poset_congr hMW (omega_mem (M := W.carrier)) hY hY'W he⟩

/-- **The splitting posets have the one-step property for all points and all sequences of
lengths.** -/
theorem exists_oneStepR (hl : D.N = MeasuredQSet.labels) (hthin : D.sys.Thins)
    (hnar : Narrow D.sys.fix) : ∃ z₀ ∈ M, ∀ (W : CTM.{u}) (hMW : M ⊆ W.carrier),
      aleph1In W.carrier = aleph1In M → ∀ κ ∈ W.carrier, IsRegularCardinalIn W.carrier κ →
        aleph1In W.carrier ∈ κ → ∀ {Y : ZFSet.{u}} (hY : Y ∈ W.carrier),
          powersetIn W.carrier (powersetIn W.carrier (D.poset hMW omega_mem hY).P) ∈
            heredCardLtIn W.carrier κ → ∀ (l : ℕ → ℕ) (x : ℕ → Bool),
              {i | x i = true} ∈ reals W.carrier →
                OneStepR W (pointSystem x) (rates l) (D.poset hMW omega_mem hY)
                  (ZFSet.pair z₀ (heredCardLtIn W.carrier κ)) := by
  refine ⟨params D, params_mem D, ?_⟩
  intro W hMW ha κ hκ hκr hκ1 Y hY hpow l x hx
  by_cases hv : D.Valid W.carrier
  swap
  · exact oneStepR_of_trivial (fun p hp ↦ eq_full_of_not_valid hMW hv hp)
      (isIn_pointSystem hx) _
  refine oneStepR_points_of_settings hx (fun θ N hm hz ↦ mem_of_pack_mem hm
    (elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hz).1 _ (.head _))
    fun θ N hA hPc hz hRN ↦ ?_
  have hm := hA.model
  obtain ⟨hz0, hHN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hz
  obtain ⟨Y', hS, he⟩ := exists_setting hl hthin hnar hMW hv hκ hκr hκ1 hY hpow hm hPc hHN hz0
    (ar_of_rates hA hRN)
  exact ⟨_, _, D, Y', _, hS, he⟩

end TopologyByExample.Forcing.PointKept
