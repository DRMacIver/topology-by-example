/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OneSidedCoding.Reading
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# The one-sided coding is row preserving and bounding

Let `N` be a countable elementary submodel and let `H` be a set which meets every member of `N`
that meets all rows of a relation `w` on the natural numbers. Then below each condition in `N` there
is a condition which is generic over `N` and forces that `H` meets every set in the extension of `N`
that meets all rows. In particular the one-sided coding is proper, and the ground model reals remain
nonmeagre. The one-sided coding also adds no unbounded functions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PPointLimit RowHitting
open BoundedQSet (Ev ev_iff Has Free IsCode IsTower Has.mono Free.mono definable_has definable_free
  empty_mem_two one_mem_two one_ne_empty mem_two not_free Open Corner uniform_nat mem_subsets
  finitelyDecisive_of_single)
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p q r s w D E F H θ N X : ZFSet.{u}}

/-- If the data do not form a tower, then the forcing is trivial. -/
theorem codePoset_single {I : ZFSet.{u}} {hI : I ∈ V} {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V}
    {hY : Y ∈ V} (h : ¬(IsCode e ∧ IsTower V I B A)) :
    FinitelyDecisive V (codePoset V hI hB hA he hY) :=
  finitelyDecisive_of_single fun _ hp ↦ (mem_codeP.mp hp).2.resolve_right fun h' ↦ h h'.1

namespace Setting

variable (S : Setting V B A e Y)

include S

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

omit S in
/-- A condition is not a pair of a condition and another set. -/
private theorem pair_notMem {a i : ZFSet.{u}} (ha : a ∈ Cnd V B A e Y) :
    ZFSet.pair a i ∉ Cnd V B A e Y := by
  have key {x T : ZFSet.{u}} (hT : T ∈ Cnd V B A e Y) (hx : {x} ∈ T) :
      ∃ k ∈ ZFSet.omega.{u}, ∃ b, x = ZFSet.pair k b := by
    obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp (rndBinSeqs_subset_finSeqs (codeP_subset hT hx))
    obtain ⟨k, hk, b, -, h⟩ := ZFSet.mem_prod.mp (hf.1 (ZFSet.mem_singleton.mpr rfl))
    exact ⟨k, isOrdinal_omega.isTransitive _ hn hk, b, h⟩
  intro h
  obtain ⟨k, hk, b, rfl⟩ := key h (ZFSet.mem_pair.mpr (.inl rfl))
  obtain ⟨c, -, d, rfl⟩ := key ha (ZFSet.mem_pair.mpr (.inl rfl))
  obtain ⟨k, hk'⟩ := mem_omega_iff.mp hk
  cases k with
  | zero =>
    have h : ({c} : ZFSet.{u}) ∈ ZFSet.pair c d := ZFSet.mem_pair.mpr (.inl rfl)
    rw [hk'] at h
    exact ZFSet.notMem_empty _ h
  | succ k =>
    have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.pair c d :=
      hk' ▸ (zfNat_mem_iff (m := 0)).mpr (Nat.succ_pos k)
    rcases ZFSet.mem_pair.mp h0 with h | h
    · exact ZFSet.notMem_empty c (h ▸ ZFSet.mem_singleton.mpr rfl)
    · exact ZFSet.notMem_empty c (h ▸ ZFSet.mem_pair.mpr (.inl rfl))

/-- For all submodels containing a certain parameter there are generic conditions which preserve the
sets meeting all rows. -/
private theorem exists_parameter (hw : w ∈ V) : ∃ c ∈ V, ∀ θ N, Model V θ N → c ∈ N →
    Cnd V B A e Y ∈ N → ∀ H ∈ V, (∀ W ∈ N, MeetsSet w W → ∃ i ∈ W, i ∈ H) →
    ∀ p ∈ Cnd V B A e Y, p ∈ N → ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧
      (∀ D ∈ N, D ⊆ Cnd V B A e Y → (∀ r ∈ Cnd V B A e Y, ∃ d ∈ D, d ⊆ r) →
        ∀ v ∈ Cnd V B A e Y, v ⊆ q → ∃ d ∈ D, d ∈ N ∧ ∃ s ∈ Cnd V B A e Y, s ⊆ v ∧ s ⊆ d) ∧
      ∀ D ∈ N, Names (Cnd V B A e Y) w D → ∀ v ∈ Cnd V B A e Y, v ⊆ q →
        ∃ a ∈ Cnd V B A e Y, (∃ i ∈ H, ZFSet.pair a i ∈ D) ∧
          ∃ s ∈ Cnd V B A e Y, s ⊆ v ∧ s ⊆ a := by
  have hC := S.memC
  have hω := omega_mem (M := V)
  have hPω := powersetIn_mem hω
  have hPC := powersetIn_mem hC
  have hprod := prod_mem hC hω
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
  obtain ⟨c₄, hc₄, hdec⟩ := exists_decideCode hC S.meme
  obtain ⟨c₅, hc₅, hread⟩ := exists_readCode hC S.meme hw
  refine ⟨_, pair_mem hc₀ (pair_mem hc₁ (pair_mem hc₂ (pair_mem hc₃ (pair_mem hc₄
    (pair_mem hc₅ hprod))))), fun θ N hm hN hCN H hH hit p hp hpN ↦ ?_⟩
  obtain ⟨n₀, hN⟩ := hm.unpair hN
  obtain ⟨n₁, hN⟩ := hm.unpair hN
  obtain ⟨n₂, hN⟩ := hm.unpair hN
  obtain ⟨n₃, hN⟩ := hm.unpair hN
  obtain ⟨n₄, hN⟩ := hm.unpair hN
  obtain ⟨n₅, hprodN⟩ := hm.unpair hN
  replace hcorner := hcorner θ N hm n₁
  replace hdown := hdown θ N hm n₂
  replace hup := hup θ N hm n₃
  replace hdec := hdec θ N hm n₄
  replace hread := hread θ N hm n₅
  have hNV := hm.elem.1
  obtain ⟨ν, hνV, hν⟩ := ((isCountableIn_iff_empty_or_surj hm.elem.1).mp hm.elem.2.1).resolve_left
    fun h ↦ ZFSet.notMem_empty p (h ▸ hpN)
  let G D := D ⊆ Cnd V B A e Y ∧ ∀ r ∈ Cnd V B A e Y, ∃ d ∈ D, d ⊆ r
  let T D := D ⊆ ZFSet.prod (Cnd V B A e Y) ZFSet.omega ∧ Names (Cnd V B A e Y) w D
  let R := ZFSet.pairSep (fun n s ↦ ∀ D ∈ N, ZFSet.pair n D ∈ ν → (G D → ∃ d ∈ D, s ⊆ d) ∧
    (T D → ∃ a ∈ Cnd V B A e Y, s ⊆ a ∧ ∃ i ∈ H, ZFSet.pair a i ∈ D))
    ZFSet.omega (Cnd V B A e Y)
  have hR : R ∈ V := pairSep_mem (by unfold G T Names; zfdef) hω hC
  have hRi {n s} : ZFSet.pair n s ∈ R ↔ n ∈ ZFSet.omega ∧ s ∈ Cnd V B A e Y ∧
      ∀ D ∈ N, ZFSet.pair n D ∈ ν → (G D → ∃ d ∈ D, s ⊆ d) ∧
        (T D → ∃ a ∈ Cnd V B A e Y, s ⊆ a ∧ ∃ i ∈ H, ZFSet.pair a i ∈ D) := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have huniq {n D D'} (h : ZFSet.pair n D ∈ ν) (h' : ZFSet.pair n D' ∈ ν) : D = D' :=
    (isFunction_of_isFunc hν.1).2 _ _ _ h h'
  -- A dense set of conditions is not a set of pairs of a condition and a number.
  have hGT {D} (hG : G D) : ¬T D := by
    intro hT
    obtain ⟨d, hd, -⟩ := hG.2 p hp
    obtain ⟨a, ha, i, -, rfl⟩ := ZFSet.mem_prod.mp (hT.1 hd)
    exact pair_notMem ha (hG.1 hd)
  obtain ⟨q, hq, hqp, -, hfus⟩ := S.fusion hm (hstep θ N hm n₀) hR hp hpN
    (fun n r hrN hr hrp ↦ by
      by_cases hex : ∃ D ∈ N, ZFSet.pair (zfNat n) D ∈ ν ∧ (G D ∨ T D)
      · obtain ⟨D, hDN, hD, hG | hT⟩ := hex
        · have hEN := hdown [D] (.cons ⟨hDN, (mem_powersetIn hC).mpr ⟨hm.trans hDN, hG.1⟩⟩ .nil)
          refine S.meets_open hdec (p := p)
            (E := ZFSet.sep (fun s ↦ ∃ d ∈ D, s ⊆ d) (Cnd V B A e Y))
            ⟨ZFSet.sep_subset, fun r hr s hs hsr ↦ ?_, fun r hr _ ↦ ?_⟩ (hm.trans hEN) hEN
            (fun s hs ↦ ?_) hr hrp
          · obtain ⟨-, d, hd, hrd⟩ := ZFSet.mem_sep.mp hr
            exact ZFSet.mem_sep.mpr ⟨hs, d, hd, fun _ h ↦ hrd (hsr h)⟩
          · obtain ⟨d, hd, hdr⟩ := hG.2 r hr
            exact ⟨d, ZFSet.mem_sep.mpr ⟨hG.1 hd, d, hd, fun _ h ↦ h⟩, hdr⟩
          · obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
            refine hRi.mpr ⟨zfNat_mem_omega n, hs, fun D' _ hD' ↦ ?_⟩
            obtain rfl := huniq hD hD'
            exact ⟨fun _ ↦ h, fun hT ↦ (hGT hG hT).elim⟩
        · refine S.meets_table hm hread hw ((mem_powersetIn hprod).mpr ⟨hm.trans hDN, hT.1⟩) hDN
            hT.2 hit (fun s hs h ↦ hRi.mpr ⟨zfNat_mem_omega n, hs, fun D' _ hD' ↦ ?_⟩) hr
          obtain rfl := huniq hD hD'
          exact ⟨fun hG ↦ (hGT hG hT).elim, fun _ ↦ h⟩
      · exact S.meets_open hdec (p := p) (E := Cnd V B A e Y) ⟨fun _ h ↦ h, fun _ _ s hs _ ↦ hs,
          fun r hr _ ↦ ⟨r, hr, fun _ h ↦ h⟩⟩ hC hCN (fun s hs ↦ hRi.mpr ⟨zfNat_mem_omega n, hs,
            fun D hDN hD ↦ ⟨fun h ↦ (hex ⟨D, hDN, hD, .inl h⟩).elim,
              fun h ↦ (hex ⟨D, hDN, hD, .inr h⟩).elim⟩⟩) hr hrp) 0
  refine ⟨q, hq, hqp, fun D hDN hDC hDd v hv hvq ↦ ?_, fun D hDN hT v hv hvq ↦ ?_⟩
  · obtain ⟨n, hn, hnD⟩ := hν.2 D hDN
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, r, hrN, hr, hqr, -, hdec⟩ := hfus n
    obtain ⟨s, hs, hsv, hst⟩ := S.exists_total_le hv m
    obtain ⟨x, hxN, hx, hsx, hxr, hxF⟩ := S.exists_corner_mem hm hcorner hr hrN
      (front_mem S.meme (trans hC hr) m) front_subset (fun k hk ↦ (ZFSet.mem_sep.mp hk).2) hs
      (fun _ h ↦ hqr (hvq (hsv h))) hst.front
    obtain ⟨d, hd, hxd⟩ := ((hRi.mp (hdec x hx hxr (total_of_front hxr hxF))).2.2 D hDN hnD).1
      ⟨hDC, hDd⟩
    obtain ⟨d, hdN, hd⟩ := hm.pick (hup [D, x] (.cons ⟨hDN, (mem_powersetIn hC).mpr
      ⟨hm.trans hDN, hDC⟩⟩ (.cons ⟨hxN, hx⟩ .nil))) ⟨d, ZFSet.mem_sep.mpr ⟨hDC hd, hd, hxd⟩⟩
    obtain ⟨-, hd, hxd⟩ := ZFSet.mem_sep.mp hd
    exact ⟨d, hd, hdN, s, hs, hsv, fun _ h ↦ hxd (hsx h)⟩
  -- Only the pairs of a condition and a number matter.
  · have hD' : ZFSet.sep (· ∈ ZFSet.prod (Cnd V B A e Y) ZFSet.omega) D ∈ N :=
      elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hDN (PureDelta0.mem 0 1)
        [ZFSet.prod (Cnd V B A e Y) ZFSet.omega] (by simpa using hprodN) fun _ _ ↦ Iff.rfl
    obtain ⟨n, hn, hnD⟩ := hν.2 _ hD'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, r, -, -, hqr, -, hdec⟩ := hfus n
    obtain ⟨s, hs, hsv, hst⟩ := S.exists_total_le hv m
    obtain ⟨a, ha, hsa, i, hi, haD⟩ := ((hRi.mp (hdec s hs (fun _ h ↦ hqr (hvq (hsv h))) hst)).2.2
      _ hD' hnD).2 ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).2, fun r hr μ hμ ↦ by
        obtain ⟨i, hi, hiw, a, ha, har, haD⟩ := hT r hr μ hμ
        exact ⟨i, hi, hiw, a, ha, har, ZFSet.mem_sep.mpr
          ⟨haD, ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩⟩⟩
    exact ⟨a, ha, ⟨i, hi, (ZFSet.mem_sep.mp haD).1⟩, s, hs, hsv, hsa⟩

end Setting

/-- **The one-sided coding is row preserving.** -/
theorem codePoset_rowPreserving {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V} :
    RowPreserving V (codePoset V aleph1In_mem hB hA he hY) := by
  by_cases h : IsCode e ∧ IsTower V (aleph1In V) B A
  swap
  · exact PartitionPromise.rowPreserving_of_finitelyDecisive (codePoset_single h)
  have S : Setting V B A e Y := ⟨⟨hB, hA, he, hY, h.1, h.2⟩⟩
  by_cases hc : IsCountableIn V (codePoset V aleph1In_mem hB hA he hY).P
  · exact rowPreserving_of_countable hc
  intro w
  by_cases hw : w ∈ V
  swap
  · intro h1 h2 h3 h4 h5 _ _ hwN
    exact (hw (TransitiveModel.trans h5.1 hwN)).elim
  obtain ⟨c, hcV, h⟩ := S.exists_parameter hw
  have hinj := CoherentTree.hasInjectionIn_omega_of_not_finite (ForcingPoset.P_mem _) fun hf ↦
    hc (CccPrecaliber.isCountableIn_of_finite (ForcingPoset.P_mem _) hf)
  refine (ProperIteration.rowPreservingOn_of_param hinj hcV
    fun θ N hm hcN hP _ _ _ H hH _ hit p hpN hp ↦ ?_).rowPreservingFor
  obtain ⟨q, hq, hqp, hgen, htab⟩ := h θ N hm hcN hP H hH hit p hp hpN
  refine ⟨q, codePoset_le.mpr ⟨hq, hp, hqp⟩, ⟨hq, fun D hDN hDP hD v hv ↦ ?_⟩,
    fun D hDN hD v hv ↦ ?_⟩
  · obtain ⟨hvP, -, hvq⟩ := codePoset_le.mp hv
    obtain ⟨d, hd, hdN, s, hs, hsv, hsd⟩ := hgen D hDN hDP (fun r hr ↦ by
      obtain ⟨d, hd, hdr⟩ := hD r hr
      exact ⟨d, hd, (codePoset_le.mp hdr).2.2⟩) v hvP hvq
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, s, hs, codePoset_le.mpr ⟨hs, hvP, hsv⟩,
      codePoset_le.mpr ⟨hs, hDP hd, hsd⟩⟩
  · obtain ⟨hvP, -, hvq⟩ := codePoset_le.mp hv
    obtain ⟨a, ha, hi, s, hs, hsv, hsa⟩ := htab D hDN (fun r hr μ hμ ↦ by
      obtain ⟨i, hi, hiw, a, ha, har, haD⟩ := hD r hr μ hμ
      exact ⟨i, hi, hiw, a, ha, (codePoset_le.mp har).2.2, haD⟩) v hvP hvq
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, hi⟩, s, hs, codePoset_le.mpr ⟨hs, hvP, hsv⟩,
      codePoset_le.mpr ⟨hs, ha, hsa⟩⟩

/-- **The one-sided coding is proper.** -/
theorem codePoset_isProper {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V} :
    IsProperIn V (codePoset V aleph1In_mem hB hA he hY) :=
  codePoset_rowPreserving.isProperIn

namespace Setting

variable (S : Setting V B A e Y)

include S

/-- Tables for the one-sided coding hit sequences of finite sets. -/
private theorem exists_hit {Q : ForcingPoset V}
    (hle : ∀ s t, Q.Le s t ↔ s ∈ Cnd V B A e Y ∧ t ∈ Cnd V B A e Y ∧ s ⊆ t)
    (hD : Table Q p X D) (hp : p ∈ Cnd V B A e Y) :
    ∃ q, Q.Le q p ∧ ∃ Z, Different.Fat V X Z ∧ ∀ n ∈ ZFSet.omega, Hit Q D q Z n := by
  have hDm := hD.mem
  have hX := hD.set
  have hC := S.memC
  have hω := omega_mem (M := V)
  let E := ZFSet.pairSep (fun n s ↦ ∃ x ∈ X, ZFSet.pair s (ZFSet.pair n x) ∈ D) ZFSet.omega
    (Cnd V B A e Y)
  have hE : E ∈ V := pairSep_mem (by zfdef) hω hC
  have hEi {n s} : ZFSet.pair n s ∈ E ↔ n ∈ ZFSet.omega ∧ s ∈ Cnd V B A e Y ∧
      ∃ x ∈ X, ZFSet.pair s (ZFSet.pair n x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have hdown {s t n x} (hs : s ∈ Cnd V B A e Y) (ht : t ∈ Cnd V B A e Y) (hts : t ⊆ s)
      (h : ZFSet.pair s (ZFSet.pair n x) ∈ D) : ZFSet.pair t (ZFSet.pair n x) ∈ D :=
    hD.down _ _ _ _ h ((hle _ _).mpr ⟨ht, hs, hts⟩)
  obtain ⟨q, hq, hqp, -, hread⟩ := S.exists_read hE hp
    (fun n r hr s hs h hsr ↦ by
      obtain ⟨hn, -, x, hx, hxD⟩ := hEi.mp h
      exact hEi.mpr ⟨hn, hs, x, hx, hdown hr hs hsr hxD⟩)
    (fun n r hr hrp ↦ by
      obtain ⟨t, htr, x, hx⟩ := hD.dense _ (zfNat_mem_omega n) r ((hle _ _).mpr ⟨hr, hp, hrp⟩)
      obtain ⟨ht, -, htr⟩ := (hle _ _).mp htr
      exact ⟨t, ht, htr, hEi.mpr ⟨zfNat_mem_omega n, ht, x, (hD.sub _ _ _ hx).2.2, hx⟩⟩) 0
  have hqV := trans hC hq
  let P i x := ∃ s ∈ Cnd V B A e Y, s ⊆ q ∧ ZFSet.pair s (ZFSet.pair i x) ∈ D
  let Z := ZFSet.pairSep P ZFSet.omega X
  have hZ : Z ∈ V := pairSep_mem (by unfold P; zfdef) hω hX
  have hZi {i x} : ZFSet.pair i x ∈ Z ↔ i ∈ ZFSet.omega ∧ x ∈ X ∧ P i x := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · exact fun ⟨hj, hs, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  refine ⟨q, (hle _ _).mpr ⟨hq, hp, hqp⟩, Z, ⟨hZ, fun z hz ↦ ?_, fun n ↦ ?_⟩, fun i hi s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · obtain ⟨m, hm⟩ := hread n
    have hF := front_mem S.meme hqV m
    have hFq : ∀ k ∈ front e q m, Free e q k := fun k hk ↦ (ZFSet.mem_sep.mp hk).2
    -- Each value is decided by a condition defined up to `m`.
    have key : ∀ x, ZFSet.pair (zfNat n) x ∈ Z → ∃ s ∈ Cnd V B A e Y, s ⊆ q ∧
        Total e s (zfNat m) ∧ ZFSet.pair s (ZFSet.pair (zfNat n) x) ∈ D := by
      intro x hx
      obtain ⟨-, -, s, hs, hsq, h⟩ := hZi.mp hx
      obtain ⟨t, ht, hts, htm⟩ := S.exists_total_le hs m
      exact ⟨t, ht, fun _ h ↦ hsq (hts h), htm, hdown hs ht hts h⟩
    choose! s hs hsq hsm hsD using key
    have hfin : {k | k ∈ front e q m}.Finite := Set.encard_ne_top_iff.mp
      (ne_top_of_le_ne_top (by rw [size_zfNat]; exact ENat.natCast_ne_top _)
        (size_mono front_subset))
    refine Set.Finite.of_injOn (t := 𝒫 {k | k ∈ front e q m})
      (f := fun x ↦ {k | k ∈ front e q m ∧ Has e (s x) k (zfNat 1)}) (fun x _ k hk ↦ hk.1) ?_
      hfin.powerset
    intro x hx y hy hxy
    obtain ⟨c, hc, hcq, hcF, hmin⟩ := S.exists_corner hq hF (S.values_mem (hs x hx) hF)
      front_subset hFq
    obtain ⟨-, -, z, -, hz⟩ := hEi.mp (hm c hc hcq (total_of_front hcq hcF))
    have hsx : s x ⊆ c := hmin _ (hs x hx) (hsq x hx) fun k hk ↦
      ⟨(hsm x hx).front k hk, ZFSet.mem_sep.trans (and_iff_right hk)⟩
    have hsy : s y ⊆ c := hmin _ (hs y hy) (hsq y hy) fun k hk ↦
      ⟨(hsm y hy).front k hk, ZFSet.mem_sep.trans ((and_iff_right hk).trans
        ⟨fun h ↦ (hxy.le ⟨hk, h⟩ : _ ∧ _).2, fun h ↦ (hxy.ge ⟨hk, h⟩ : _ ∧ _).2⟩)⟩
    exact (hD.uniq _ _ _ _ (hsD x hx) (hdown hc (hs x hx) hsx hz)).trans
      (hD.uniq _ _ _ _ (hsD y hy) (hdown hc (hs y hy) hsy hz)).symm
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m, hm⟩ := hread n
    obtain ⟨hs, -, hsq⟩ := (hle _ _).mp hs
    obtain ⟨t, ht, hts, htm⟩ := S.exists_total_le hs m
    have htq : t ⊆ q := fun _ h ↦ hsq (hts h)
    obtain ⟨-, -, x, hx, hxD⟩ := hEi.mp (hm t ht htq htm)
    exact ⟨t, (hle _ _).mpr ⟨ht, hs, hts⟩, x, hxD, hZi.mpr ⟨hi, hx, t, ht, htq, hxD⟩⟩

end Setting

/-- **The one-sided coding is bounding.** -/
theorem codePoset_bounding {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V}
    {G : Set ZFSet.{u}} (hG : IsGeneric (codePoset V aleph1In_mem hB hA he hY) G) :
    Different.Bounding V
      (genericExtension V (codePoset V aleph1In_mem hB hA he hY).P G) := by
  by_cases h : IsCode e ∧ IsTower V (aleph1In V) B A
  · have S : Setting V B A e Y := ⟨⟨hB, hA, he, hY, h.1, h.2⟩⟩
    exact Different.bounding_of_hit hG fun _ _ _ hD hp ↦
      S.exists_hit (fun _ _ ↦ codePoset_le) hD hp
  · exact ((codePoset_single h).slalom hG).bounding

/-- The one-sided coding gives bounding extensions. -/
theorem codePoset_givesBounding (M : CTM.{u}) {hB : B ∈ M.carrier} {hA : A ∈ M.carrier}
    {he : e ∈ M.carrier} {hY : Y ∈ M.carrier} :
    Different.GivesBounding M (codePoset M.carrier aleph1In_mem hB hA he hY) :=
  fun _ hH ↦ codePoset_bounding hH

end TopologyByExample.Forcing.OneSidedCoding
