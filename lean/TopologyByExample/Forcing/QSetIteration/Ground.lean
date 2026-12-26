/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.Forcing.QSetIteration.Preserve
public import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Layer023
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.QSetIteration.Truth
import Mathlib.Data.Set.Finite.Lattice
import all TopologyByExample.Forcing.Examples.CichonCohen

/-!
# The ground model of the iteration

Add `ω₁` Cohen reals to a model `M` of `GCH`. The extension satisfies `GCH`, and the sequence of
Cohen reals escapes all codes when the parameters are the subsets of `ω` in `M`. For each code `C`
there is a countable set of coordinates which determines it, and a Cohen real at another
coordinate is generic over the ground model with `C` added, so that it escapes `C` at all
parameters in `M` at once.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A ccc poset of size at most `ℵ₁` preserves `GCH`. -/
theorem ccc_small_preserves_gchIn (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) (hP : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    GCHIn (M.extend P hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  intro κ hκ hκc hωκ
  have hκM : κ ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG hκc.1).mp hκ
  have hκcM : IsCardinalIn M.carrier κ :=
    ⟨hκc.1, fun α hα ⟨f, hf, hfi⟩ ↦ hκc.2 α hα ⟨f, hsub hf, hfi⟩⟩
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 := aleph1In_mem (M := M.carrier)
  rw [ccc_cardSuccIn_eq M P hccc hG hκM hκcM]
  have hS := cardSuccIn_mem hκM
  by_cases hκω : κ ∈ aleph1In M.carrier
  · obtain rfl : κ = ZFSet.omega := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hκc.1 isOrdinal_omega with h | h | h
      · exact (ZFSet.mem_irrefl κ (hωκ h)).elim
      · exact h
      · exact (hκcM.2 _ h (isCountableIn_of_mem_aleph1In hκω)).elim
    have hA := antichainsIn_mem P
    have hA1 := hasInjectionIn_antichains_of_countable_power h1 isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)
      (hasInjectionIn_funsIn_omega_alephNat_of_ch (gchIn_implies_chIn hGCH) 0) P hccc hP
    have hFA := funsIn_mem hω hA
    have h := hasInjectionIn_trans hFA (funsIn_mem hω h1) h1
      (hasInjectionIn_funsIn_of_codomain hω hA h1 hA1)
      (hasInjectionIn_funsIn_omega_alephNat_of_ch (gchIn_implies_chIn hGCH) 0)
    exact hasInjectionIn_trans (powersetIn_mem hκ) (hsub hFA) (hsub h1)
      (ccc_powersetIn_injects_funsIn_antichains M P hG hω) (h.in_larger_model hsub)
  · have h1κ : aleph1In M.carrier ⊆ κ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hκc.1 (isOrdinal_aleph1In (M := M.carrier)) with
        h | h | h
      exacts [(hκω h).elim, h ▸ fun _ h ↦ h, hκc.1.isTransitive _ h]
    exact hasInjectionIn_trans (powersetIn_mem hκ) (hsub (powersetIn_mem hκM)) (hsub hS)
      (forcing_powersetIn_bound_of_small M P hG hκM hκcM hωκ
        (hasInjectionIn_trans P.P_mem h1 hκM hP (hasInjectionIn_of_subset h1 h1κ)))
      ((hGCH κ hκM hκcM hωκ).in_larger_model hsub)

section Cohen

variable {M : CTM.{u}}

variable (M) in
/-- The poset adding `ω₁` Cohen reals. -/
noncomputable abbrev addOne : ForcingPoset M.carrier :=
  cohenPoset M.carrier (aleph1In M.carrier) aleph1In_mem

/-- Conditions are finite partial functions. -/
private theorem mem_addOne {p : ZFSet.{u}} : p ∈ (addOne M).P ↔
    p ⊆ ZFSet.prod (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) (zfNat 2) ∧ IsFunction p ∧
      Set.Finite {x | x ∈ p} := by
  have hB : ZFSet.prod (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) (zfNat.{u} 2) ∈ M.carrier :=
    prod_mem (prod_mem aleph1In_mem omega_mem) (trans omega_mem (zfNat_mem_omega 2))
  rw [mem_cohenPoset_P aleph1In_mem]
  constructor
  · rintro ⟨-, hs, hf, hd⟩
    refine ⟨hs, hf, ((CohenSymmetry.finite_out hd).image fun x ↦ ZFSet.pair x (apply p x)).subset
      fun z hz ↦ ?_⟩
    obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact ⟨x, mem_dom.mpr ⟨y, hz⟩, by dsimp only; rw [apply_eq_of_mem hf hz]⟩
  · rintro ⟨hs, hf, hfin⟩
    obtain ⟨q, hq, -, hqp⟩ := CohenSymmetry.realise_finite hfin fun _ hx ↦ trans hB (hs hx)
    obtain rfl : q = p := ZFSet.ext hqp
    refine ⟨hq, hs, hf, CohenSymmetry.finite_in (dom_mem hq) ((finite_fst hfin).subset ?_)⟩
    exact fun x hx ↦ mem_dom.mp hx

/-- A finite partial function from `ω` to `2` extends to a finite binary sequence. -/
private theorem exists_binSeq_extending {a : ZFSet.{u}} (ha : a ⊆ ZFSet.prod ZFSet.omega (zfNat 2))
    (hf : IsFunction a) (hfin : Set.Finite {x | x ∈ a}) : ∃ s ∈ rndBinSeqs.{u}, a ⊆ s := by
  have hf' : Set.Finite {m : ℕ | ∃ b, ZFSet.pair (zfNat.{u} m) b ∈ a} :=
    (finite_fst hfin).preimage (f := zfNat) zfNat_injective.injOn
  obtain ⟨n, hn⟩ := hf'.bddAbove
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff (m := 0).mpr (by omega)
  let R (m b : ZFSet.{u}) := ZFSet.pair m b ∈ a ∨ ((∀ c, ZFSet.pair m c ∉ a) ∧ b = ∅)
  have hR (m b : ZFSet.{u}) : ZFSet.pair m b ∈ ZFSet.pairSep R (zfNat (n + 1)) (zfNat 2) ↔
      m ∈ zfNat.{u} (n + 1) ∧ b ∈ zfNat.{u} 2 ∧ R m b := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨x, hx, y, hy, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hx, hy, h⟩
    · exact fun ⟨h1, h2, h⟩ ↦ ⟨m, h1, b, h2, rfl, h⟩
  refine ⟨ZFSet.pairSep R (zfNat (n + 1)) (zfNat 2), mem_finSeqs.mpr ⟨_, zfNat_mem_omega (n + 1),
    fun z hz ↦ ?_, fun m hm ↦ ?_⟩, fun z hz ↦ ?_⟩
  · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  · by_cases h : ∃ c, ZFSet.pair m c ∈ a
    · obtain ⟨c, hc⟩ := h
      refine ⟨c, (hR m c).mpr ⟨hm, (ZFSet.pair_mem_prod.mp (ha hc)).2, .inl hc⟩, fun b hb ↦ ?_⟩
      rcases ((hR m b).mp hb).2.2 with h | h
      exacts [hf.2 _ _ _ h hc, (h.1 c hc).elim]
    · push Not at h
      refine ⟨∅, (hR m ∅).mpr ⟨hm, h0, .inr ⟨h, rfl⟩⟩, fun b hb ↦ ?_⟩
      rcases ((hR m b).mp hb).2.2 with h' | h'
      exacts [(h b h').elim, h'.2]
  · obtain ⟨m, hm, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ha hz)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    exact (hR _ b).mpr ⟨zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hn ⟨b, hz⟩)), hb, .inl hz⟩

variable {G : Set ZFSet.{u}}

/-- The sequence of Cohen reals. -/
private noncomputable def cohenSeq (hG : IsGeneric (addOne M) G) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ x ↦ ∀ m ∈ ZFSet.omega, ∀ b ∈ zfNat.{u} 2, ZFSet.pair m b ∈ x ↔
    ZFSet.pair (ZFSet.pair ξ m) b ∈ ZFSet.sUnion (genericSet (addOne M) G)) (aleph1In M.carrier)
      (cantorRealsIn (M.extend _ hG).carrier)

private theorem mem_cohenSeq (hG : IsGeneric (addOne M) G) {ξ x : ZFSet.{u}} :
    ZFSet.pair ξ x ∈ cohenSeq hG ↔
      ξ ∈ aleph1In M.carrier ∧ x = cohenReal M aleph1In_mem G ξ := by
  rw [cohenSeq, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨ξ', hξ, x', hx, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨hξ, ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩⟩
    · obtain ⟨m, hm, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((mem_cantorRealsIn.mp hx).2.1 hz)
      exact (mem_cohenReal M _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩, m, hm, b, hb, rfl,
        (h m hm b hb).mp hz⟩
    · obtain ⟨-, m, hm, b, hb, rfl, hF⟩ := (mem_cohenReal M _).mp hz
      exact (h m hm b hb).mpr hF
  · rintro ⟨hξ, rfl⟩
    refine ⟨ξ, hξ, _, (cohenReal_mem_cantorRealsIn M _ hξ hG).1, rfl, fun m hm b hb ↦ ?_⟩
    rw [mem_cohenReal]
    constructor
    · rintro ⟨-, m', -, b', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩, m, hm, b, hb, rfl, h⟩

/-- The data given by the Cohen reals, with the ground-model subsets of `ω` as parameters. -/
noncomputable def cohenData (hG : IsGeneric (addOne M) G) : EscapeData.{u} where
  W := aleph1In M.carrier
  l := cohenSeq hG
  L := cantorRealsIn (M.extend _ hG).carrier
  Z := powersetIn M.carrier ZFSet.omega
  F := b3FinSubsetsIn M.carrier ZFSet.omega

/-- The index set is `ω₁`. -/
theorem cohenData_W (hG : IsGeneric (addOne M) G) : (cohenData hG).W = aleph1In M.carrier := by
  rfl

/-- The points belong to the Cantor space of the extension. -/
theorem cohenData_L (hG : IsGeneric (addOne M) G) :
    (cohenData hG).L = cantorRealsIn (M.extend _ hG).carrier := by rfl

/-- The parameters are the ground-model subsets of `ω`. -/
theorem cohenData_Z (hG : IsGeneric (addOne M) G) :
    (cohenData hG).Z = powersetIn M.carrier ZFSet.omega := by rfl

/-- The neighbourhoods are given by the finite subsets of `ω`. -/
theorem cohenData_F (hG : IsGeneric (addOne M) G) :
    (cohenData hG).F = b3FinSubsetsIn M.carrier ZFSet.omega := by rfl

/-- The data belong to the extension. -/
theorem cohenData_in (hG : IsGeneric (addOne M) G) :
    (cohenData hG).In (M.extend _ hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hω : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  have hW := hsub (aleph1In_mem (M := M.carrier))
  have hU : ZFSet.sUnion (genericSet (addOne M) G) ∈ (M.extend _ hG).carrier :=
    sUnion_mem (genericSet_mem_genericExtension _ hG.toIsFilter)
  have hR : Definable2 (M.extend _ hG).carrier (fun ξ x ↦ ∀ m ∈ ZFSet.omega, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair m b ∈ x ↔
        ZFSet.pair (ZFSet.pair ξ m) b ∈ ZFSet.sUnion (genericSet (addOne M) G)) :=
    ((PureDelta0.ball 2 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).iff
      (rnd_pureDelta0_pairPairMem 2 1 0 6)))).toDefinable2 (M := (M.extend _ hG).carrier)
        [ZFSet.omega, zfNat 2, ZFSet.sUnion (genericSet (addOne M) G)]
          (by simp [hω, trans hω (zfNat_mem_omega 2), hU])).of_iff fun _ _ ↦ Iff.rfl
  refine ⟨hW, pairSep_mem hR hW cantorRealsIn_mem, cantorRealsIn_mem,
    hsub (powersetIn_mem omega_mem), hsub (b3FinSubsetsIn_mem omega_mem), fun z hz ↦ ?_,
    fun ξ hξ ↦ ⟨_, (mem_cohenSeq hG).mpr ⟨hξ, rfl⟩, fun x hx ↦ ((mem_cohenSeq hG).mp hx).2⟩⟩
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

/-- A countable subset of `ω₁` belongs to the support of the code; a Cohen real with another index
escapes the code. The hypotheses describe a name `τ` for the code by a map `Φ` to antichains. -/
private theorem not_misses {τ Φ ξ y : ZFSet.{u}} (hG : IsGeneric (addOne M) G) (hτ : τ ∈ M.carrier)
    (hτn : IsName (addOne M).P τ)
    (hΦ : Φ ∈ funsIn M.carrier (ZFSet.prod rndBinSeqs (b3FinSubsetsIn M.carrier ZFSet.omega))
      (antichainsIn M.carrier (addOne M)))
    (hΦτ : ∀ x ∈ ZFSet.prod rndBinSeqs (b3FinSubsetsIn M.carrier ZFSet.omega),
      ∀ H, IsGeneric (addOne M) H → (x ∈ val H τ ↔ ∃ q ∈ apply Φ x, q ∈ H))
    (hξ : ξ ∈ aleph1In M.carrier)
    (hfree : ∀ x ∈ ZFSet.prod rndBinSeqs (b3FinSubsetsIn M.carrier ZFSet.omega), ∀ r ∈ apply Φ x,
      ∀ m ∈ ZFSet.omega, ∀ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∉ r)
    (hy : y ∈ M.carrier) (hw : WideAt (b3FinSubsetsIn M.carrier ZFSet.omega) (val G τ) y) :
    ¬ Misses (b3FinSubsetsIn M.carrier ZFSet.omega) (val G τ) (cohenReal M aleph1In_mem G ξ) y := by
  intro hmiss
  have hW := aleph1In_mem (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : zfNat.{u} 2 ∈ M.carrier := trans hω (zfNat_mem_omega 2)
  have hS : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hF : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hω
  generalize b3FinSubsetsIn M.carrier ZFSet.omega = F at *
  have hA := antichainsIn_mem (addOne M)
  have hSF := prod_mem hS hF
  obtain ⟨hΦM, hΦf⟩ := (mem_funsIn hSF hA).mp hΦ
  have hΦff := isFunction_of_isFunc hΦf
  obtain ⟨E, -, hEf, hEt⟩ := exists_forcing_relation M (addOne M) (names := [τ])
    (consts := [rndBinSeqs, F, y]) (PureDelta0.wideAt 3 4 2 5).toPureFormula
    (insert_mem (empty_mem M.carrier) (empty_mem M.carrier)) (by simpa using ⟨hτ, hτn⟩)
    (by simp [hS, hF, hy])
  have h0 : (∅ : ZFSet.{u}) ∈ (insert ∅ ∅ : ZFSet.{u}) := ZFSet.mem_insert _ _
  obtain ⟨p, hpG, hpE⟩ := (hEt G hG ∅ h0).mp hw
  let Q (q : ZFSet.{u}) := ∃ t ∈ rndBinSeqs.{u}, ∃ O ∈ F, Avoids O y ∧ ∃ A ∈ antichainsIn M.carrier
    (addOne M), ZFSet.pair (ZFSet.pair t O) A ∈ Φ ∧ ∃ r ∈ A, r ⊆ q ∧ ∀ m ∈ ZFSet.omega,
      ∀ b ∈ zfNat.{u} 2, ZFSet.pair m b ∈ t → ZFSet.pair (ZFSet.pair ξ m) b ∈ q
  have hQ : Definable1 M.carrier Q := ((PureDelta0.bex 1 (PureDelta0.bex 3
    ((PureDelta0.avoids 0 5).and (PureDelta0.bex 6 ((rnd_pureDelta0_pairPairMem 2 1 0 8).and
      (PureDelta0.bex 0 ((PureDelta0.subset 0 4).and (PureDelta0.ball 10 (PureDelta0.ball 12
        ((PureDelta0.pair_mem 1 0 5).imp (rnd_pureDelta0_pairPairMem 14 1 0 6)
          )))))))))).toDefinable1 (M := M.carrier)
            [rndBinSeqs, F, y, antichainsIn M.carrier (addOne M), Φ, ZFSet.omega, zfNat 2, ξ]
              (by simp [hS, hF, hy, hA, hΦM, hω, h2, trans hW hξ])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨q, hqG, ⟨t, ht, O, hO, hOy, A, hA', hAΦ, r, hr, hrq, htq⟩, -⟩ :=
    hG.meets_definable_denseBelow hpG hQ fun q hq hqp ↦ by
      obtain ⟨hqs, hqf, hqfin⟩ := mem_addOne.mp hq
      obtain ⟨H, hH, hqH⟩ := exists_generic M (addOne M) hq
      have hwide : WideAt F (val H τ) y :=
        ((hEf p ∅).mp hpE).2.2 H hH (hH.upward hqH (hG.subset hpG) hqp)
      let a := ZFSet.sep (fun z ↦ ∃ m b, z = ZFSet.pair m b ∧ ZFSet.pair (ZFSet.pair ξ m) b ∈ q)
        (ZFSet.prod ZFSet.omega (zfNat.{u} 2))
      have ham {m b : ZFSet.{u}} : ZFSet.pair m b ∈ a ↔ ZFSet.pair (ZFSet.pair ξ m) b ∈ q := by
        rw [ZFSet.mem_sep]
        constructor
        · rintro ⟨-, m', b', he, h⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact h
        · intro h
          obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hqs h)
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp h1).2, h2⟩, m, b, rfl, h⟩
      have haf : IsFunction a := ⟨fun z hz ↦ by
          obtain ⟨m, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
          exact ⟨m, b, rfl⟩, fun m b b' h h' ↦ hqf.2 _ _ _ (ham.mp h) (ham.mp h')⟩
      have hafin : Set.Finite {x | x ∈ a} := by
        have hm : Set.Finite {m | ∃ b, ZFSet.pair m b ∈ a} :=
          ((finite_fst hqfin).preimage (f := ZFSet.pair ξ) fun _ _ _ _ h ↦
            (ZFSet.pair_inj.mp h).2).subset fun m ⟨b, hb⟩ ↦ ⟨b, ham.mp hb⟩
        refine (hm.image fun m ↦ ZFSet.pair m (apply a m)).subset fun z hz ↦ ?_
        obtain ⟨m, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
        exact ⟨m, ⟨b, hz⟩, by dsimp only; rw [apply_eq_of_mem haf hz]⟩
      obtain ⟨s, hs, has⟩ := exists_binSeq_extending ZFSet.sep_subset haf hafin
      obtain ⟨t, ht, hst, O, hO, hOy, htO⟩ := hwide s hs
      have hx : ZFSet.pair t O ∈ ZFSet.prod rndBinSeqs F := ZFSet.pair_mem_prod.mpr ⟨ht, hO⟩
      obtain ⟨r, hr, hrH⟩ := (hΦτ _ hx H hH).mp htO
      obtain ⟨hrs, hrf, hrfin⟩ := mem_addOne.mp (hH.subset hrH)
      obtain ⟨w, hwH, hwq, hwr⟩ := hH.directed hqH hrH
      have hwf := (mem_addOne.mp (hH.subset hwH)).2.1
      have hwq := ((cohenPoset_le_iff hW).mp hwq).2.2
      have hwr := ((cohenPoset_le_iff hW).mp hwr).2.2
      obtain ⟨n, hn, htf⟩ := mem_finSeqs.mp ht
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hts : t ⊆ ZFSet.prod ZFSet.omega (zfNat 2) := fun z hz ↦ by
        obtain ⟨m, hm, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hm, hb⟩
      have htff := isFunction_of_isFunc htf
      have htfin : Set.Finite {x | x ∈ t} := by
        refine ((Set.finite_lt_nat n).image fun k ↦
          ZFSet.pair (zfNat.{u} k) (apply t (zfNat k))).subset fun z hz ↦ ?_
        obtain ⟨m, hm, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hm)
        exact ⟨k, zfNat_mem_iff.mp hm, by dsimp only; rw [apply_eq_of_mem htff hz]⟩
      let c := ZFSet.sep (fun z ↦ ∃ m b, z = ZFSet.pair (ZFSet.pair ξ m) b ∧ ZFSet.pair m b ∈ t)
        (ZFSet.prod (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) (zfNat.{u} 2))
      have hcm {m b : ZFSet.{u}} (h : ZFSet.pair m b ∈ t) :
          ZFSet.pair (ZFSet.pair ξ m) b ∈ c := by
        obtain ⟨hm, hb⟩ := ZFSet.pair_mem_prod.mp (hts h)
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hm⟩, hb⟩,
          m, b, rfl, h⟩
      have hqc {x b b' : ZFSet.{u}} (h : ZFSet.pair x b ∈ q) (h' : ZFSet.pair x b' ∈ c) :
          b = b' := by
        obtain ⟨-, m, b₁, he, hmb⟩ := ZFSet.mem_sep.mp h'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact htff.2 m _ _ (hst (has (ham.mpr h))) hmb
      have hrc {x b b' : ZFSet.{u}} (h : ZFSet.pair x b ∈ r) (h' : ZFSet.pair x b' ∈ c) :
          b = b' := by
        obtain ⟨-, m, b₁, he, hmb⟩ := ZFSet.mem_sep.mp h'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact (hfree _ hx r hr m (ZFSet.pair_mem_prod.mp (hts hmb)).1 b
          (ZFSet.pair_mem_prod.mp (hrs h)).2 h).elim
      have hcc {x b b' : ZFSet.{u}} (h : ZFSet.pair x b ∈ c) (h' : ZFSet.pair x b' ∈ c) :
          b = b' := by
        obtain ⟨-, m, b₁, he, hmb⟩ := ZFSet.mem_sep.mp h'
        obtain ⟨-, m', b₂, he', hmb'⟩ := ZFSet.mem_sep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨he₁, rfl⟩ := ZFSet.pair_inj.mp he'
        obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he₁
        exact htff.2 m _ _ hmb' hmb
      have hu {z : ZFSet.{u}} : z ∈ (q ∪ r) ∪ c ↔ (z ∈ q ∨ z ∈ r) ∨ z ∈ c := by
        rw [ZFSet.mem_union, ZFSet.mem_union]
      have hP : (q ∪ r) ∪ c ∈ (addOne M).P := by
        refine mem_addOne.mpr ⟨fun z hz ↦ ?_, ⟨fun z hz ↦ ?_, fun x b b' h h' ↦ ?_⟩,
          finite_union (finite_union hqfin hrfin) (((finite_fst htfin).image fun m ↦
            ZFSet.pair (ZFSet.pair ξ m) (apply t m)).subset fun z hz ↦ ?_)⟩
        · rcases hu.mp hz with (h | h) | h
          exacts [hqs h, hrs h, (ZFSet.mem_sep.mp h).1]
        · rcases hu.mp hz with (h | h) | h
          · exact hqf.1 z h
          · exact hrf.1 z h
          · obtain ⟨-, m, b, rfl, -⟩ := ZFSet.mem_sep.mp h
            exact ⟨_, _, rfl⟩
        · rcases hu.mp h with (h | h) | h <;> rcases hu.mp h' with (h' | h') | h'
          exacts [hqf.2 _ _ _ h h', hwf.2 _ _ _ (hwq h) (hwr h'), hqc h h',
            hwf.2 _ _ _ (hwr h) (hwq h'), hrf.2 _ _ _ h h', hrc h h', (hqc h' h).symm,
            (hrc h' h).symm, hcc h h']
        · obtain ⟨-, m, b, rfl, h⟩ := ZFSet.mem_sep.mp hz
          exact ⟨m, ⟨b, h⟩, by dsimp only; rw [apply_eq_of_mem htff h]⟩
      exact ⟨_, hP, (cohenPoset_le_iff hW).mpr ⟨hP, hq, fun z hz ↦ hu.mpr (.inl (.inl hz))⟩,
        t, ht, O, hO, hOy, _, apply_mem_codomain hΦf hx, pair_apply_mem hΦff
          (dom_eq_of_isFunc hΦf ▸ hx), r, hr, fun z hz ↦ hu.mpr (.inl (.inr hz)),
          fun m _ b _ h ↦ hu.mpr (.inr (hcm h))⟩
  have hx : ZFSet.pair t O ∈ ZFSet.prod rndBinSeqs F := ZFSet.pair_mem_prod.mpr ⟨ht, hO⟩
  refine hmiss t ht O hO ((hΦτ _ hx G hG).mpr ⟨r, ?_, ?_⟩) (fun z hz ↦ ?_) hOy
  · rwa [apply_eq_of_mem hΦff hAΦ]
  · have hrP := ((mem_antichainsIn _).mp hA').2.1 hr
    exact hG.upward hqG hrP ((cohenPoset_le_iff hW).mpr ⟨hG.subset hqG, hrP, hrq⟩)
  · obtain ⟨n, hn, htf⟩ := mem_finSeqs.mp ht
    obtain ⟨m, hm, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
    have hm := isOrdinal_omega.isTransitive _ hn hm
    exact (cohenReal_mem_cantorRealsIn M hW hξ hG).2 q hqG m hm b hb (htq m hm b hb hz)

/-- The Cohen reals escape all codes in the extension. -/
theorem cohenData_escapes (hG : IsGeneric (addOne M) G) :
    (cohenData hG).Escapes (M.extend _ hG).carrier := by
  rintro C ⟨τ, hτ, hτn, rfl⟩
  have hW := aleph1In_mem (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hS : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hF : b3FinSubsetsIn M.carrier ZFSet.omega ∈ M.carrier := b3FinSubsetsIn_mem hω
  have hSF := prod_mem hS hF
  have hFc : IsCountableIn M.carrier (b3FinSubsetsIn M.carrier ZFSet.omega) :=
    b3_hasInjectionIn_finSubsetsIn hω hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega
  obtain ⟨Φ, hΦ, -, hΦτ⟩ := ccc_nice_antichain_map M (addOne M) hSF hτ hτn
  obtain ⟨hI, hIc⟩ := cohenPoset_support_card_le hW hSF hω isOrdinal_omega (fun _ h ↦ h)
    (isCountableIn_prod hS hF isCountableIn_rndBinSeqs hFc) hΦ
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hI ZFSet.sep_subset hIc
  refine ⟨β, hβ, fun ξ y ⟨hξ, hy, hw, x, hx, hξx, hmiss⟩ hβξ ↦ ?_⟩
  obtain ⟨-, rfl⟩ := (mem_cohenSeq hG).mp hξx
  refine not_misses hG hτ hτn hΦ hΦτ hξ (fun x hx r hr m hm b hb' h ↦ ZFSet.mem_irrefl β ?_)
    ((mem_powersetIn hω).mp hy).1 hw hmiss
  exact (isOrdinal_aleph1In.mem hβ).isTransitive _
    (hb ξ (ZFSet.mem_sep.mpr ⟨hξ, x, hx, r, hr, m, hm, b, hb', h⟩)) hβξ

/-- Two subsets of `ω` are coded by one. -/
theorem cohenData_exists_join (hG : IsGeneric (addOne M) G) :
    ∃ j ∈ M.carrier, IsJoin (cohenData hG) j := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hZ := powersetIn_mem hω
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  have hω2 := prod_mem hω hω
  have h1 : zfNat.{u} 1 ∈ M.carrier := trans hω (zfNat_mem_omega 1)
  have h0 := empty_mem M.carrier
  have h0ω : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have h1ω : zfNat.{u} 1 ∈ ZFSet.omega := zfNat_mem_omega 1
  -- The join of `y` and `z`.
  let R (y z k : ZFSet.{u}) := ∃ n ∈ ZFSet.omega,
    (n ∈ y ∧ ZFSet.pair (ZFSet.pair ∅ n) k ∈ i) ∨
      (n ∈ z ∧ ZFSet.pair (ZFSet.pair (zfNat 1) n) k ∈ i)
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ 3,
      (n ∈ ρ 1 ∧ ZFSet.pair (ZFSet.pair (ρ 4) n) (ρ 0) ∈ ρ 6) ∨
        (n ∈ ρ 2 ∧ ZFSet.pair (ZFSet.pair (ρ 5) n) (ρ 0) ∈ ρ 6)) :=
    PureDelta0.bex 3 (((PureDelta0.mem 0 2).and (rnd_pureDelta0_pairPairMem 5 0 1 7)).or
      ((PureDelta0.mem 0 3).and (rnd_pureDelta0_pairPairMem 6 0 1 7)))
  let j := ZFSet.pairSep (fun p w ↦ ∃ y ∈ powersetIn M.carrier ZFSet.omega,
    ∃ z ∈ powersetIn M.carrier ZFSet.omega, p = ZFSet.pair y z ∧ ∀ k ∈ ZFSet.omega,
      k ∈ w ↔ R y z k) (ZFSet.prod (powersetIn M.carrier ZFSet.omega)
        (powersetIn M.carrier ZFSet.omega)) (powersetIn M.carrier ZFSet.omega)
  have hj : j ∈ M.carrier := by
    refine pairSep_mem (((PureDelta0.bex 2 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 5 ((PureDelta0.mem 0 4).iff (PureDelta0.bex 6
        (((PureDelta0.mem 0 3).and (rnd_pureDelta0_pairPairMem 8 0 1 10)).or
          ((PureDelta0.mem 0 2).and (rnd_pureDelta0_pairPairMem 9 0 1 10)))))))))
            |>.toDefinable2 (M := M.carrier)
              [powersetIn M.carrier ZFSet.omega, ZFSet.omega, ∅, zfNat 1, i]
                (by simp [hZ, hω, h0, h1, hi])).of_iff fun _ _ ↦ Iff.rfl) (prod_mem hZ hZ) hZ
  have hjm {y z w : ZFSet.{u}} : ZFSet.pair (ZFSet.pair y z) w ∈ j ↔
      y ∈ powersetIn M.carrier ZFSet.omega ∧ z ∈ powersetIn M.carrier ZFSet.omega ∧
        w ∈ powersetIn M.carrier ZFSet.omega ∧ ∀ k ∈ ZFSet.omega, k ∈ w ↔ R y z k := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨p, hp, w', hw, he, y', hy, z', hz, rfl, h⟩
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨hy, hz, hw, h⟩
    · exact fun ⟨hy, hz, hw, h⟩ ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩, w, hw, rfl, y, hy, z, hz,
        rfl, h⟩
  have hiff := isFunction_of_isFunc hif
  have hia {a n : ZFSet.{u}} (ha : a ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair (ZFSet.pair a n) (apply i (ZFSet.pair a n)) ∈ i ∧
        apply i (ZFSet.pair a n) ∈ ZFSet.omega := by
    have h := pair_apply_mem hiff (dom_eq_of_isFunc hif ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩)
    exact ⟨h, (ZFSet.pair_mem_prod.mp (hif.1 h)).2⟩
  refine ⟨j, hj, ⟨fun z hz ↦ ?_, fun p hp ↦ ?_⟩, fun y z w hw O hO U hU hOy hUz ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨y, hy, z, hz, rfl⟩ := ZFSet.mem_prod.mp hp
    have hyM := trans hZ hy
    have hzM := trans hZ hz
    have hw : ZFSet.sep (R y z) ZFSet.omega ∈ powersetIn M.carrier ZFSet.omega :=
      (mem_powersetIn hω).mpr ⟨sep_mem_of_definable ((hR.toDefinable1 (M := M.carrier)
        [y, z, ZFSet.omega, ∅, zfNat 1, i] (by simp [hyM, hzM, hω, h0, h1, hi])).of_iff
          fun _ _ ↦ Iff.rfl) hω, ZFSet.sep_subset⟩
    refine ⟨_, hjm.mpr ⟨hy, hz, hw, fun k hk ↦ by rw [ZFSet.mem_sep, and_iff_right hk]⟩,
      fun w' hw' ↦ ZFSet.ext fun k ↦ ?_⟩
    obtain ⟨-, -, hw', h⟩ := hjm.mp hw'
    rw [ZFSet.mem_sep]
    exact ⟨fun hk ↦ have hkω := ((mem_powersetIn hω).mp hw').2 hk; ⟨hkω, (h k hkω).mp hk⟩,
      fun hk ↦ (h k hk.1).mpr hk.2⟩
  · obtain ⟨hO1, hO2⟩ := (mem_finSubsetsIn_iff hω).mp hO
    obtain ⟨hU1, hU2⟩ := (mem_finSubsetsIn_iff hω).mp hU
    let V := ZFSet.sep (R O U) ZFSet.omega
    have hV : V ∈ b3FinSubsetsIn M.carrier ZFSet.omega := by
      refine (mem_finSubsetsIn_iff hω).mpr ⟨ZFSet.sep_subset,
        ((hO2.image fun n ↦ apply i (ZFSet.pair ∅ n)).union
          (hU2.image fun n ↦ apply i (ZFSet.pair (zfNat 1) n))).subset fun k hk ↦ ?_⟩
      obtain ⟨-, n, -, ⟨hn, h⟩ | ⟨hn, h⟩⟩ := ZFSet.mem_sep.mp hk
      exacts [.inl ⟨n, hn, apply_eq_of_mem hiff h⟩, .inr ⟨n, hn, apply_eq_of_mem hiff h⟩]
    have key {y z w : ZFSet.{u}} (hw : ZFSet.pair (ZFSet.pair y z) w ∈ j) :
        Avoids V w ↔ Avoids O y ∧ Avoids U z := by
      obtain ⟨-, -, -, h⟩ := hjm.mp hw
      constructor
      · refine fun hav ↦ ⟨fun n hn hny ↦ ?_, fun n hn hnz ↦ ?_⟩
        · obtain ⟨h1, h2⟩ := hia h0ω (hO1 hn)
          exact hav _ (ZFSet.mem_sep.mpr ⟨h2, n, hO1 hn, .inl ⟨hn, h1⟩⟩)
            ((h _ h2).mpr ⟨n, hO1 hn, .inl ⟨hny, h1⟩⟩)
        · obtain ⟨h1, h2⟩ := hia h1ω (hU1 hn)
          exact hav _ (ZFSet.mem_sep.mpr ⟨h2, n, hU1 hn, .inr ⟨hn, h1⟩⟩)
            ((h _ h2).mpr ⟨n, hU1 hn, .inr ⟨hnz, h1⟩⟩)
      · rintro ⟨h1, h2⟩ k hk hkw
        have h01 : (∅ : ZFSet.{u}) ≠ zfNat 1 := zfNat_zero_ne_zfNat_one
        obtain ⟨hkω, n, hn, hnk⟩ := ZFSet.mem_sep.mp hk
        obtain ⟨m, hm, hmk⟩ := (h k hkω).mp hkw
        have hinj {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega) (hb : b ∈ ZFSet.omega)
            (h : ZFSet.pair (ZFSet.pair a n) k ∈ i) (h' : ZFSet.pair (ZFSet.pair b m) k ∈ i) :=
          ZFSet.pair_inj.mp (hii _ (ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩) _
            (ZFSet.pair_mem_prod.mpr ⟨hb, hm⟩) k hkω h h')
        rcases hnk with ⟨hnO, hnk⟩ | ⟨hnU, hnk⟩ <;> rcases hmk with ⟨hmy, hmk⟩ | ⟨hmz, hmk⟩
        · obtain ⟨-, rfl⟩ := hinj h0ω h0ω hnk hmk
          exact h1 n hnO hmy
        · exact h01 (hinj h0ω h1ω hnk hmk).1
        · exact h01 (hinj h1ω h0ω hnk hmk).1.symm
        · obtain ⟨-, rfl⟩ := hinj h1ω h1ω hnk hmk
          exact h2 n hnU hmz
    exact ⟨V, hV, (key hw).mpr ⟨hOy, hUz⟩, fun y' z' w' hw' ↦ (key hw').mp⟩

end Cohen

end TopologyByExample.Forcing
