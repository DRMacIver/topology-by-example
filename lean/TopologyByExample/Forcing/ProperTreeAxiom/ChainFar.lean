/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Settle
public import TopologyByExample.Forcing.ProperTreeAxiom.ChainLevels
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# The data of a relation of being far

Let `U` be a generic filter for the poset of infinite sets modulo finite sets over a model in which
no tower has length `ω₁`, and suppose that the extension has no free sequence for the relation.
Then the ultrafilters of the ground model and the filter `U` give data for the forcing with finite
chains of models. A point meets the requirement `b ∈ U` if it contains `b`.

* `FarPoints.exists_nbhds`: neighbourhoods which are far from members of `U`.
* `FarPoints.exists_chainData`: the data.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel IndependentSplitting SymmetricSystems

namespace FarPoints

variable {M : CTM.{u}} (Q : FarPoints M.carrier) {T : ZFSet.{u}} {U : Set ZFSet.{u}}
  (hU : IsGeneric (infPoset M.carrier) U)

/-- **Neighbourhoods.** In the extension there are functions `X` and `B` such that the point `j` is
off the set `X j`, whose complement is far from the member `B j` of the generic filter. -/
theorem exists_nbhds : ∃ X ∈ (M.extend _ hU).carrier, ∃ B ∈ (M.extend _ hU).carrier,
    ZFSet.IsFunc (Q.Pt) (powersetIn M.carrier ZFSet.omega) X ∧
      ZFSet.IsFunc (Q.Pt) (infs M.carrier) B ∧
        ∀ j ∈ Q.Pt, Q.Off (apply X j) j ∧ apply B j ∈ U ∧
          ZFSet.pair (ZFSet.omega \ apply X j) (apply B j) ∈ Q.R := by
  let N := (M.extend _ hU).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hU.one_mem
  have h1 := Q.Pt_mem
  have hω := omega_mem (M := M.carrier)
  have hi := infs_mem (V := M.carrier)
  have hP := powersetIn_mem hω
  have hR := Q.R_mem
  have hW := Q.offTab_mem
  obtain ⟨H, hHN, hH⟩ : ∃ H ∈ N, ∀ t, t ∈ H ↔ t ∈ U :=
    ⟨_, genericSet_mem_genericExtension _ hU.toIsFilter, fun t ↦ mem_genericSet hU.subset⟩
  let P (j b X : ZFSet.{u}) := ZFSet.pair X j ∈ Q.offTab ∧ ∃ W ∈ powersetIn M.carrier ZFSet.omega,
    (∀ n ∈ ZFSet.omega, n ∈ W ↔ n ∉ X) ∧ ZFSet.pair W b ∈ Q.R
  have hgen (j) (hj : j ∈ Q.Pt) : ∃ b ∈ infs M.carrier, b ∈ H ∧
      ∃ X ∈ powersetIn M.carrier ZFSet.omega, P j b X := by
    have hjM := trans h1 hj
    obtain ⟨b, hb, hbD⟩ := hU.meets_dense
      (ZFSet.sep (fun b ↦ ∃ X ∈ powersetIn M.carrier ZFSet.omega, P j b X) (infs M.carrier))
      (sep_mem_of_definable (by dsimp only [P]; zfdef) hi) fun b₀ hb₀ ↦ by
        obtain ⟨W, hW, a, ha, hab, h, ho⟩ := Q.exists_nbhd hj hb₀
        refine ⟨a, ZFSet.mem_sep.mpr ⟨ha, _, compl_pow hW, Q.mem_offTab.mpr
          ⟨compl_pow hW, hj, ho⟩, W, hW, fun n hn ↦ ?_, h⟩, infPoset_le.mpr
            ⟨ha, hb₀, .of_subset hab⟩⟩
        rw [ZFSet.mem_sdiff, not_and_not_right]
        exact ⟨fun h _ ↦ h, fun h ↦ h hn⟩
    obtain ⟨hbi, h⟩ := ZFSet.mem_sep.mp hbD
    exact ⟨b, hbi, (hH b).mpr hb, h⟩
  replace h1 := hsub h1
  replace hω := hsub hω
  replace hi := hsub hi
  replace hP := hsub hP
  replace hR := hsub hR
  replace hW := hsub hW
  have hPd : Definable3 N P := by zfdef
  obtain ⟨B, hB, hBf, hBs⟩ := exists_selector_of_definable (M := N) h1 hi
    (P := fun j b ↦ b ∈ H ∧ ∃ X ∈ powersetIn M.carrier ZFSet.omega, P j b X) (by zfdef [hPd]) hgen
  have hBp {j : ZFSet.{u}} (hj : j ∈ Q.Pt) : ZFSet.pair j (apply B j) ∈ B :=
    pair_apply_mem (isFunction_of_isFunc hBf) ((dom_eq_of_isFunc hBf).symm ▸ hj)
  obtain ⟨X, hX, hXf, hXs⟩ := exists_selector_of_definable (M := N) h1 hP
    (P := fun j X ↦ ∃ b ∈ infs M.carrier, ZFSet.pair j b ∈ B ∧ P j b X) (by zfdef [hPd])
    fun j hj ↦ by
      obtain ⟨X, hX, h⟩ := (hBs j hj).2
      exact ⟨X, hX, _, apply_mem_codomain hBf hj, hBp hj, h⟩
  refine ⟨X, hX, B, hB, hXf, hBf, fun j hj ↦ ?_⟩
  obtain ⟨b, -, hjb, h, W, hW, hWX, hWR⟩ := hXs j hj
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hBf) hjb
  refine ⟨(Q.mem_offTab.mp h).2.2, (hH _).mp (hBs j hj).1, ?_⟩
  convert hWR
  ext n
  rw [ZFSet.mem_sdiff]
  exact ⟨fun h ↦ (hWX n h.1).mpr h.2, fun h ↦
    have hn := ((mem_powersetIn omega_mem).mp hW).2 h
    ⟨hn, (hWX n hn).mp h⟩⟩

/-- **The data of a relation of being far.** The point `i` is in the interior of the neighbourhood
of `j` only if it is off the set `X j`, whose complement is far from the requirement of `j`. A point
which meets the requirement `b` contains `b`. -/
theorem exists_chainData (ht : ¬ TowerNumberEqAleph1In M.carrier)
    (hno : ¬ HasFreeSequenceOver M.carrier (M.extend _ hU).carrier Q.R) (hTM : T ∈ M.carrier)
    (hT1 : HasInjectionIn M.carrier T (aleph1In M.carrier))
    (hTN : T ∈ (M.extend _ hU).carrier)
    (hT' : IsBinarySouslinTreeIn (M.extend _ hU).carrier T) :
    ∃ D : ChainData (M.extend _ hU).carrier, D.S = b3SouslinTreePoset T hTN hT' ∧ D.Pt = Q.Pt ∧
      ∃ X ∈ (M.extend _ hU).carrier, ZFSet.IsFunc Q.Pt (powersetIn M.carrier ZFSet.omega) X ∧
        ZFSet.IsFunc Q.Pt (infs M.carrier) D.nb ∧
          (∀ j ∈ Q.Pt, ZFSet.pair (ZFSet.omega \ apply X j) (apply D.nb j) ∈ Q.R) ∧
            (∀ i j, ZFSet.pair i j ∈ D.inn → Q.Off (apply X j) i) ∧
              ∀ b i, ZFSet.pair b i ∈ D.ok → b ∈ i := by
  let N := (M.extend _ hU).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hU.one_mem
  have he1 : aleph1In N = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M _ infPoset_isCountablyClosed hU
  have hPt := hsub Q.Pt_mem
  have hi := hsub (infs_mem (V := M.carrier))
  have hP := hsub (powersetIn_mem (omega_mem (M := M.carrier)))
  have hR := hsub Q.R_mem
  have hO := hsub Q.offTab_mem
  have hle := @souslinTreePoset_le_iff (M.extend _ hU) T hTN hT'
  obtain ⟨H, hHN, hH⟩ : ∃ H ∈ N, ∀ t, t ∈ H ↔ t ∈ U :=
    ⟨_, genericSet_mem_genericExtension _ hU.toIsFilter, fun t ↦ mem_genericSet hU.subset⟩
  have hHi : H ⊆ infs M.carrier := fun b hb ↦ hU.subset ((hH b).mp hb)
  obtain ⟨X, hX, B, hB, hXf, hBf, hXB⟩ := Q.exists_nbhds hU
  have hiff {β B f ξ y : ZFSet.{u}} (hf : ZFSet.IsFunc β B f) (hξ : ξ ∈ β) :
      ZFSet.pair ξ y ∈ f ↔ y = apply f ξ :=
    ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hf) h).symm, fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hξ)⟩
  have hBH : ZFSet.IsFunc Q.Pt H B := by
    refine ⟨fun z hz ↦ ?_, hBf.2⟩
    obtain ⟨j, hj, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hBf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (hH b).mpr ((hiff hBf hj).mp hz ▸ (hXB j hj).2.1)⟩
  let inn := ZFSet.sep (fun z ↦ ∃ i ∈ Q.Pt, ∃ j ∈ Q.Pt,
    z = ZFSet.pair i j ∧ ∃ Y ∈ powersetIn M.carrier ZFSet.omega, ZFSet.pair j Y ∈ X ∧
      ZFSet.pair Y i ∈ Q.offTab) (ZFSet.prod Q.Pt Q.Pt)
  let ok := ZFSet.sep (fun z ↦ ∃ b ∈ H, ∃ i ∈ Q.Pt, z = ZFSet.pair b i ∧ b ∈ i) (ZFSet.prod H Q.Pt)
  have hinn : inn ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hPt hPt)
  have hok : ok ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hHN hPt)
  have hmi {i j : ZFSet.{u}} : ZFSet.pair i j ∈ inn ↔
      i ∈ Q.Pt ∧ j ∈ Q.Pt ∧ Q.Off (apply X j) i := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hi, hj, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, i, hi,
      j, hj, rfl, _, apply_mem_codomain hXf hj, (hiff hXf hj).mpr rfl,
      Q.mem_offTab.mpr ⟨apply_mem_codomain hXf hj, hi, h⟩⟩⟩
    rintro ⟨-, i, hi, j, hj, h, Y, -, hY, ho⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain rfl := (hiff hXf hj).mp hY
    exact ⟨hi, hj, (Q.mem_offTab.mp ho).2.2⟩
  have hmo {b i : ZFSet.{u}} : ZFSet.pair b i ∈ ok ↔ b ∈ H ∧ i ∈ Q.Pt ∧ b ∈ i := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hb, hi, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hi⟩, b, hb, i, hi, rfl, h⟩⟩
    rintro ⟨-, b, hb, i, hi, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨hb, hi, h'⟩
  have hfin : b3FinSubsetsIn N Q.Pt ∈ N := b3FinSubsetsIn_mem hPt
  obtain ⟨θ, hθ, hθr, hθ1, hs⟩ := exists_regular_uncountable_cardinal_with
    (pair_mem (pair_mem hPt hfin) (pair_mem hTN hHN))
  have htr {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ heredCardLtIn N θ) :
      x ∈ heredCardLtIn N θ ∧ y ∈ heredCardLtIn N θ := by
    have ht := heredCardLtIn_isTransitive hθ hθr.1
    have h' : ({x, y} : ZFSet.{u}) ∈ heredCardLtIn N θ := ht _ h (by simp [ZFSet.pair])
    exact ⟨ht _ h' (by simp), ht _ h' (by simp)⟩
  refine ⟨{
    θ := θ
    θ_mem := hθ
    θ_reg := hθr
    θ_large := hθ1
    S := b3SouslinTreePoset T hTN hT'
    small := (htr (htr hs).2).1
    ccc := b3SouslinTreePoset_hasCCC T hTN hT'
    Pt := Q.Pt
    Pt_small := (htr (htr hs).1).1
    fins_small := (htr (htr hs).1).2
    B := H
    B_small := (htr (htr hs).2).2
    inn := inn
    inn_mem := hinn
    inn_refl := fun x hx ↦ hmi.mpr ⟨hx, hx, (hXB x hx).1⟩
    ok := ok
    ok_mem := hok
    ok_ex := fun c hc hcH hcc ↦ ?_
    nb := B
    nb_mem := hB
    nb_func := hBH
    key := fun Y hY ↦ ?_ }, rfl, rfl, X, hX, hXf, hBf, fun j hj ↦ (hXB j hj).2.2,
    fun i j h ↦ (hmi.mp h).2.2, fun b i h ↦ (hmo.mp h).2.2⟩
  -- countably many requirements
  · by_cases hne : ∃ b, b ∈ c
    swap
    · obtain ⟨x, hx, -⟩ := Q.cover _ omega_mem_infs
      exact ⟨x, hx, fun b hb ↦ (hne ⟨b, hb⟩).elim⟩
    obtain ⟨b₀, hb₀⟩ := hne
    obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hc omega_mem hb₀ hcc
    have hff' : ZFSet.IsFunc ZFSet.omega (infs M.carrier) f := ⟨fun z hz ↦ by
      obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hHi (hcH hb)⟩, hff.2⟩
    obtain ⟨q, hq, hqf⟩ := exists_lower_generic M hU omega_mem_aleph1In hf hff' fun n hn ↦
      (hH _).mp (hcH (apply_mem_codomain hff hn))
    have hqi := hU.subset hq
    obtain ⟨x, hx, hqx⟩ := Q.cover q hqi
    refine ⟨x, hx, fun b hb ↦ hmo.mpr ⟨hcH hb, hx, ?_⟩⟩
    obtain ⟨n, hn, hnb⟩ := hfs b hb
    obtain rfl := (hiff hff hn).mp hnb
    exact Q.mem_of_almost hx hqx (infs_sub (hHi (hcH hb))) (hqf n hn)
  -- positive sets
  let L (t b : ZFSet.{u}) := b ∈ H ∧
    ((∀ y ∈ Q.Pt, ∀ s ∈ T, s ⊆ t → ZFSet.pair y s ∈ Y → b ∉ y) ∨
      ∃ c ∈ powersetIn N Q.Pt, IsCountableIn N c ∧
        (∀ y ∈ c, ∃ s ∈ T, s ⊆ t ∧ ZFSet.pair y s ∈ Y) ∧
          ¬ ∃ a ∈ infs M.carrier, a ⊆ b ∧ ∃ A ∈ powersetIn M.carrier ZFSet.omega,
            ZFSet.pair A a ∈ Q.R ∧ ∀ y ∈ c, A ∈ y)
  have hcnt := definable1_isCountableIn (M := N)
  have hpP := powersetIn_mem hPt
  have hL : Definable2 N L := by zfdef [hcnt]
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hTN hi hL fun t ht ↦ by
    have htN := TransitiveModel.trans hTN ht
    obtain ⟨b, hb, h⟩ := Q.exists_settled hU hno (Y := ZFSet.sep (fun y ↦ ∃ s ∈ T, s ⊆ t ∧
      ZFSet.pair y s ∈ Y) Q.Pt) (sep_mem_of_definable (by zfdef) hPt) ZFSet.sep_subset
    refine ⟨b, hU.subset hb, (hH b).mpr hb, h.imp (fun h y hy s hs hst hY ↦
      h y (ZFSet.mem_sep.mpr ⟨hy, s, hs, hst, hY⟩)) ?_⟩
    rintro ⟨c, hc, hcc, hcY, h⟩
    exact ⟨c, (mem_powersetIn hPt).mpr ⟨hc, hcY.trans ZFSet.sep_subset⟩, hcc,
      fun y hy ↦ (ZFSet.mem_sep.mp (hcY hy)).2, h⟩
  obtain ⟨b, hb, hbf⟩ := exists_lower_family hU ht hTM hT1 hf hff fun t ht ↦
    (hH _).mp (hfs t ht).1
  refine ⟨b, (hH b).mpr hb, fun t htT x _ hbx hxt ↦ ?_⟩
  obtain ⟨-, hx, hbx⟩ := hmo.mp hbx
  have htT : t ∈ T := htT
  have hftx := Q.mem_of_almost hx hbx (infs_sub (apply_mem_codomain hff htT)) (hbf t htT)
  obtain ⟨hfH, h | ⟨c, hc, hcc, hcY, hcl⟩⟩ := hfs t htT
  · exact (h x hx t htT (fun _ h ↦ h) hxt hftx).elim
  obtain ⟨hc, hc1⟩ := (mem_powersetIn hPt).mp hc
  refine ⟨t, htT, hle.mpr ⟨htT, htT, fun _ h ↦ h⟩, c, hc, _, hfH, hcc, hc1, fun y hy ↦ ?_,
    fun x hx hxi J hJ hJx ↦ ?_⟩
  · obtain ⟨s, hs, hst, h⟩ := hcY y hy
    exact ⟨s, hs, hle.mpr ⟨htT, hs, hst⟩, h⟩
  obtain ⟨-, -, hxi⟩ := hmo.mp hxi
  have hJf := ((mem_finSubsetsIn_iff hPt).mp hJ).2
  obtain ⟨W, hW, hWx, hWJ⟩ := Q.exists_off_finite hx (hJf.insert x) ⟨x, .inl rfl⟩
    (F := apply X) (fun j hj ↦ by
      rcases hj with rfl | hj
      exacts [apply_mem_codomain hXf hx, apply_mem_codomain hXf (hmi.mp (hJx j hj)).2.1])
    fun j hj ↦ by
      rcases hj with rfl | hj
      exacts [(hXB _ hx).1, (hmi.mp (hJx j hj)).2.2]
  obtain ⟨y, hy, hWy⟩ := Q.exists_mem_of_inCl hc1 hcl hx hxi hW hWx
  refine ⟨y, hy, fun j hj ↦ ?_⟩
  have hj1 := (hmi.mp (hJx j hj)).2.1
  exact hmi.mpr ⟨hc1 hy, hj1, hWy.mono Q (hc1 hy) hW (apply_mem_codomain hXf hj1)
    (hWJ j (.inr hj))⟩

end FarPoints

end TopologyByExample.FiniteChains
