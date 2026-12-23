/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Fusion
public import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
import TopologyByExample.Forcing.FilterMiller.Param
import Mathlib.Data.Set.Card

/-!
# Properness and slaloms for the coding forcing

The coding forcing is proper, and every function on the natural numbers in its generic extensions
is captured by slaloms of the ground model of any width tending to infinity.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p F D E l θ N R I : ZFSet.{u}}

/-- The order of the coding forcing. -/
theorem codePoset_le {hI : I ∈ V} {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V}
    {s t : ZFSet.{u}} : (codePoset V hI hB hA he hY).Le s t ↔
      s ∈ codeP V I B A e Y ∧ t ∈ codeP V I B A e Y ∧ s ⊆ t := pair_mem_codeLe

/-- A forcing with a single condition is finitely decisive. -/
theorem finitelyDecisive_of_single {Q : ForcingPoset V} (h : ∀ p ∈ Q.P, p = Q.one) :
    FinitelyDecisive V Q := by
  intro θ N _ _ _ D hD _ hdense p hpN hp
  have hP := Q.P_mem
  refine ⟨p, .refl hp, ZFSet.pairSep (fun n a ↦ ZFSet.pair n a ∈ D) ZFSet.omega Q.P,
    pairSep_mem (by zfdef) omega_mem hP, fun z hz ↦ ?_, fun n ↦ ⟨?_, fun r hr ↦ ?_⟩⟩
  · obtain ⟨n, _, a, _, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
    exact h
  · refine (Set.encard_le_one_iff.mpr fun a b ha hb ↦ ?_).trans ?_
    · obtain ⟨_, _, _, h₁, he, -⟩ := ZFSet.mem_pairSep.mp ha
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨_, _, _, h₂, he, -⟩ := ZFSet.mem_pairSep.mp hb
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
      exact (h _ h₁).trans (h _ h₂).symm
    · exact_mod_cast Nat.one_le_two_pow
  · obtain ⟨a, ha, hap⟩ := hdense _ (zfNat_mem_omega n) p hpN hp
    refine ⟨a, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, hap.mem_left, rfl, ha⟩,
      r, hr.mem_left, .refl hr.mem_left, ?_⟩
    rw [h a hap.mem_left, ← h r hr.mem_left]
    exact .refl hr.mem_left

/-- If the data do not form a tower, then the forcing is trivial. -/
theorem codePoset_single {hI : I ∈ V} {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V}
    (h : ¬(IsCode e ∧ IsTower V I B A)) :
    FinitelyDecisive V (codePoset V hI hB hA he hY) :=
  finitelyDecisive_of_single fun _ hp ↦ (mem_codeP.mp hp).2.resolve_right fun h' ↦ h h'.1

/-- A set of conditions that is dense below `p` and open. -/
structure Open (C p E : ZFSet.{u}) : Prop where
  sub : E ⊆ C
  down : ∀ r ∈ E, ∀ s ∈ C, s ⊆ r → s ∈ E
  dense : ∀ r ∈ C, r ⊆ p → ∃ s ∈ E, s ⊆ r

/-- The weakest extension of `r` with values on `F` given by `v`. -/
def Corner (C e r F v q : ZFSet.{u}) : Prop :=
  q ⊆ r ∧ (∀ k ∈ F, ¬Free e q k) ∧
    ∀ s ∈ C, s ⊆ r → (∀ k ∈ F, ¬Free e s k ∧ (k ∈ v ↔ Has e s k (zfNat 1))) → s ⊆ q

namespace Setting

variable (S : Setting V B A e Y)

include S

/-- Requirements given by dense open sets of the submodel can be met. -/
theorem meets {r n : ZFSet.{u}} (hE : Open (Cnd V B A e Y) p E) (hEN : E ∈ N)
    (hR : ∀ s ∈ E, ZFSet.pair n s ∈ R) (hr : r ∈ Cnd V B A e Y) (hrp : r ⊆ p) (hF : F ∈ V) {m₀ : ℕ}
    (hFm : F ⊆ zfNat m₀) (hf : ∀ k ∈ F, Free e r k) :
    Meets V N (Cnd V B A e Y) e R n r F := by
  refine ⟨E, hEN, hE.sub, hR, fun m w hw hwm ↦ ?_⟩
  obtain ⟨q, hq, hqr, hqF, hqw⟩ := S.exists_fill hr hF ((mem_powersetIn omega_mem).mp hw).1 m
  have hFω {k} (hk : k ∈ F) : k ∈ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega m₀) (hFm hk)
  obtain ⟨-, -, t, ht, htq, htF, hdec⟩ := S.exists_decided (σ := Unit) (p := r)
    (Γ := fun _ s ↦ s ∈ E) (fun _ s hs hsr ↦ by
      obtain ⟨s', hs', h⟩ := hE.dense s hs fun _ h ↦ hrp (hsr h)
      exact ⟨(), le_rfl, s', hE.sub hs', h, hs'⟩)
    (fun _ _ s s' h _ hs' hss ↦ hE.down s h s' hs' hss) hq hqr hF hFm
    (fun k hk ↦ hqF k (.inl hk) (hf k hk) (hFω hk)) ()
  exact ⟨t, ht, fun _ h ↦ hqr (htq h), htF, hdec, fun k hk hkF hkr ↦
    ⟨fun h ↦ ((hqw k hk hkF hkr).1 h).mono htq, fun h ↦ ((hqw k hk hkF hkr).2 h).mono htq⟩⟩

/-- Every condition can be extended to be defined on a finite set. -/
theorem exists_total {s : ZFSet.{u}} (hs : s ∈ Cnd V B A e Y) (m : ℕ) :
    ∃ t ∈ Cnd V B A e Y, t ⊆ s ∧ ∀ k ∈ zfNat.{u} m, ¬Free e t k := by
  have hE : (∅ : ZFSet.{u}) ∈ V := TransitiveModel.empty_mem _
  obtain ⟨t, ht, hts, -, h⟩ := S.exists_fill hs hE hE m
  refine ⟨t, ht, hts, fun k hk ↦ ?_⟩
  by_cases hf : Free e s k
  · exact not_free.mpr (.inl ((h k hk (ZFSet.notMem_empty k) hf).2 (ZFSet.notMem_empty k)))
  · exact fun h ↦ hf fun b hb hh ↦ h b hb (hh.mono hts)

/-- The values of a condition on a finite set. -/
theorem values_mem {s : ZFSet.{u}} (hs : s ∈ Cnd V B A e Y) (hF : F ∈ V) :
    ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) F ∈ V := by
  have hsV := trans S.memC hs
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hhas := definable_has S.meme
  exact sep_mem_of_definable (by zfdef [hhas]) hF

/-- If all extensions of `r` defined on the finite set `F` belong to a dense open set of a
submodel, then each of them extends a member of the submodel in the dense set. -/
theorem exists_corner_mem (hm : Model V θ N)
    (hcl : ClosedSections N (Cnd V B A e Y) [Cnd V B A e Y, powersetIn V ZFSet.omega,
      powersetIn V ZFSet.omega] fun ν ↦ Corner (Cnd V B A e Y) e (ν 1) (ν 2) (ν 3) (ν 0))
    {r s : ZFSet.{u}} (hr : r ∈ Cnd V B A e Y) (hrN : r ∈ N) (hF : F ∈ V) {m : ℕ}
    (hFm : F ⊆ zfNat m) (hf : ∀ k ∈ F, Free e r k) (hs : s ∈ Cnd V B A e Y) (hsr : s ⊆ r)
    (hsF : ∀ k ∈ F, ¬Free e s k) :
    ∃ q ∈ N, q ∈ Cnd V B A e Y ∧ s ⊆ q ∧ q ⊆ r ∧ ∀ k ∈ F, ¬Free e q k := by
  have hω := omega_mem (M := V)
  have hfin {w : ZFSet.{u}} (hw : w ⊆ zfNat m) : w ∈ N := by
    refine hm.finite_mem hrN (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top ?_ (size_mono hw)))
      fun z hz ↦ elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨r, hrN⟩
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hw hz))
    rw [size_zfNat]; exact ENat.natCast_ne_top m
  have hsub {w : ZFSet.{u}} (hwV : w ∈ V) (hw : w ⊆ zfNat m) : w ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hwV, fun k hk ↦
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hw hk)⟩
  have hv := S.values_mem hs hF
  have hvF : ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) F ⊆ zfNat m := fun k hk ↦
    hFm (ZFSet.mem_sep.mp hk).1
  obtain ⟨q, hqN, hq⟩ := hm.pick (hcl [r, F, _] (.cons ⟨hrN, hr⟩ (.cons ⟨hfin hFm, hsub hF hFm⟩
    (.cons ⟨hfin hvF, hsub hv hvF⟩ .nil)))) (by
      obtain ⟨q, hq, h⟩ := S.exists_corner hr hF hv hFm hf
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩⟩)
  obtain ⟨hq, hqr, hqF, hmin⟩ := ZFSet.mem_sep.mp hq
  have hiff {k} (hk : k ∈ F) : k ∈ ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) F ↔
      Has e s k (zfNat 1) := ZFSet.mem_sep.trans (and_iff_right hk)
  exact ⟨q, hqN, hq, hmin s hs hsr fun k hk ↦ ⟨hsF k hk, hiff hk⟩, hqr, hqF⟩

/-- For all submodels containing a certain parameter there are generic conditions. -/
private theorem exists_parameter : ∃ c ∈ V, ∀ θ N, Model V θ N → c ∈ N → Cnd V B A e Y ∈ N →
    ∀ p ∈ Cnd V B A e Y, p ∈ N → ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧
      ∀ D ∈ N, D ⊆ Cnd V B A e Y → (∀ r ∈ Cnd V B A e Y, ∃ d ∈ D, d ⊆ r) →
        ∀ v ∈ Cnd V B A e Y, v ⊆ q → ∃ d ∈ D, d ∈ N ∧ ∃ s ∈ Cnd V B A e Y, s ⊆ v ∧ s ⊆ d := by
  have hC := S.memC
  have hω := omega_mem (M := V)
  have hPω := powersetIn_mem hω
  have hPC := powersetIn_mem hC
  have hh := definable_has S.meme
  have hf := definable_free S.meme
  have hn1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  obtain ⟨c₀, hc₀, hstep⟩ := exists_stepCode hC S.memA S.memB S.meme
  obtain ⟨c₁, hc₁, hcorner⟩ := code_sections (V := V) (domains := [Cnd V B A e Y,
    powersetIn V ZFSet.omega, powersetIn V ZFSet.omega]) hC (by simp [hC, hPω])
    (R := fun ν ↦ Corner (Cnd V B A e Y) e (ν 1) (ν 2) (ν 3) (ν 0))
    (by unfold Corner; zfdef [hh, hf])
  obtain ⟨c₂, hc₂, hdown⟩ := code_sections (V := V) (domains := [powersetIn V (Cnd V B A e Y)]) hC
    (by simp [hPC]) (R := fun ν ↦ ∃ d ∈ ν 1, ν 0 ⊆ d) (by zfdef)
  obtain ⟨c₃, hc₃, hup⟩ := code_sections (V := V) (domains := [powersetIn V (Cnd V B A e Y),
    Cnd V B A e Y]) hC (by simp [hC, hPC]) (R := fun ν ↦ ν 0 ∈ ν 1 ∧ ν 2 ⊆ ν 0) (by zfdef)
  refine ⟨_, pair_mem hc₀ (pair_mem hc₁ (pair_mem hc₂ hc₃)), fun θ N hm hN hCN p hp hpN ↦ ?_⟩
  obtain ⟨n₀, hN⟩ := hm.unpair hN
  obtain ⟨n₁, hN⟩ := hm.unpair hN
  obtain ⟨n₂, n₃⟩ := hm.unpair hN
  replace hcorner := hcorner θ N hm n₁
  replace hdown := hdown θ N hm n₂
  replace hup := hup θ N hm n₃
  have hNV := hm.elem.1
  obtain ⟨ν, hνV, hν⟩ := ((isCountableIn_iff_empty_or_surj hm.elem.1).mp hm.elem.2.1).resolve_left
    fun h ↦ ZFSet.notMem_empty p (h ▸ hpN)
  let G D := D ⊆ Cnd V B A e Y ∧ ∀ r ∈ Cnd V B A e Y, ∃ d ∈ D, d ⊆ r
  let R := ZFSet.pairSep (fun n s ↦ ∀ D ∈ N, ZFSet.pair n D ∈ ν → G D → ∃ d ∈ D, s ⊆ d)
    ZFSet.omega (Cnd V B A e Y)
  have hR : R ∈ V := pairSep_mem (by unfold G; zfdef) hω hC
  have hRi {n s} : ZFSet.pair n s ∈ R ↔ n ∈ ZFSet.omega ∧ s ∈ Cnd V B A e Y ∧
      ∀ D ∈ N, ZFSet.pair n D ∈ ν → G D → ∃ d ∈ D, s ⊆ d := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have huniq {n D D'} (h : ZFSet.pair n D ∈ ν) (h' : ZFSet.pair n D' ∈ ν) : D = D' :=
    (isFunction_of_isFunc hν.1).2 _ _ _ h h'
  obtain ⟨q, hq, hqp, hfus⟩ := S.fusion hm (hstep θ N hm n₀) hR hp hpN
    fun n r hrN hr hrp F hF m hFm hf ↦ by
      by_cases hex : ∃ D ∈ N, ZFSet.pair (zfNat n) D ∈ ν ∧ G D
      · obtain ⟨D, hDN, hD, hG⟩ := hex
        refine S.meets (p := p) (E := ZFSet.sep (fun s ↦ ∃ d ∈ D, s ⊆ d) (Cnd V B A e Y))
          ⟨ZFSet.sep_subset, fun r hr s hs hsr ↦ ?_, fun r hr _ ↦ ?_⟩
          (hdown [D] (.cons ⟨hDN, (mem_powersetIn hC).mpr ⟨hm.trans hDN, hG.1⟩⟩ .nil))
          (fun s hs ↦ ?_) hr hrp hF hFm hf
        · obtain ⟨-, d, hd, hrd⟩ := ZFSet.mem_sep.mp hr
          exact ZFSet.mem_sep.mpr ⟨hs, d, hd, fun _ h ↦ hrd (hsr h)⟩
        · obtain ⟨d, hd, hdr⟩ := hG.2 r hr
          exact ⟨d, ZFSet.mem_sep.mpr ⟨hG.1 hd, d, hd, fun _ h ↦ h⟩, hdr⟩
        · obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
          exact hRi.mpr ⟨zfNat_mem_omega n, hs, fun D' _ hD' _ ↦ huniq hD hD' ▸ h⟩
      · exact S.meets (p := p) (E := Cnd V B A e Y) ⟨fun _ h ↦ h, fun _ _ s hs _ ↦ hs,
          fun r hr _ ↦ ⟨r, hr, fun _ h ↦ h⟩⟩ hCN (fun s hs ↦ hRi.mpr ⟨zfNat_mem_omega n, hs,
            fun D hDN hD hG ↦ (hex ⟨D, hDN, hD, hG⟩).elim⟩) hr hrp hF hFm hf
  refine ⟨q, hq, hqp, fun D hDN hDC hDd v hv hvq ↦ ?_⟩
  obtain ⟨n, hn, hnD⟩ := hν.2 D hDN
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨F, hF, m, hFm, -, r, hrN, hr, hqr, hrF, hdec⟩ := hfus n
  obtain ⟨s, hs, hsv, hst⟩ := S.exists_total hv m
  obtain ⟨x, hxN, hx, hsx, hxr, hxF⟩ := S.exists_corner_mem hm hcorner hr hrN hF hFm hrF hs
    (fun _ h ↦ hqr (hvq (hsv h))) fun k hk ↦ hst k (hFm hk)
  obtain ⟨d, hd, hxd⟩ := (hRi.mp (hdec x hx hxr hxF)).2.2 D hDN hnD ⟨hDC, hDd⟩
  obtain ⟨d, hdN, hd⟩ := hm.pick (hup [D, x] (.cons ⟨hDN, (mem_powersetIn hC).mpr
    ⟨hm.trans hDN, hDC⟩⟩ (.cons ⟨hxN, hx⟩ .nil))) ⟨d, ZFSet.mem_sep.mpr ⟨hDC hd, hd, hxd⟩⟩
  obtain ⟨-, hd, hxd⟩ := ZFSet.mem_sep.mp hd
  exact ⟨d, hd, hdN, s, hs, hsv, fun _ h ↦ hxd (hsx h)⟩

end Setting

/-- **The coding forcing is proper.** -/
theorem codePoset_isProper {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V} :
    IsProperIn V (codePoset V aleph1In_mem hB hA he hY) := by
  by_cases h : IsCode e ∧ IsTower V (aleph1In V) B A
  · have S : Setting V B A e Y := ⟨hB, hA, he, hY, h.1, h.2⟩
    obtain ⟨c, hc, h⟩ := S.exists_parameter
    refine FilterMiller.isProperIn_of_param hc fun θ N hm hP _ hcN p hp hpN ↦ ?_
    obtain ⟨q, hq, hqp, h⟩ := h θ N hm hcN hP p hp hpN
    refine ⟨q, hq, codePoset_le.mpr ⟨hq, hp, hqp⟩, hq, fun D hDN hDP hD v hv ↦ ?_⟩
    obtain ⟨hvP, -, hvq⟩ := codePoset_le.mp hv
    obtain ⟨d, hd, hdN, s, hs, hsv, hsd⟩ := h D hDN hDP (fun r hr ↦ by
      obtain ⟨d, hd, hdr⟩ := hD r hr
      exact ⟨d, hd, (codePoset_le.mp hdr).2.2⟩) v hvP hvq
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, s, hs, codePoset_le.mpr ⟨hs, hvP, hsv⟩,
      codePoset_le.mpr ⟨hs, hDP hd, hsd⟩⟩
  · exact (codePoset_single h).isProper

end TopologyByExample.Forcing.BoundedQSet
