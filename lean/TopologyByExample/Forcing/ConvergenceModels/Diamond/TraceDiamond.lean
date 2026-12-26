/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceSplit
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.MeasuredModel.Elementary
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.DiamondModels.Flip
import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.Unpredictable.Limit

/-!
# The generic function takes every value at the chosen numbers

In the setting of `TraceSplit` the coordinate `γ` does not belong to the submodel, so we can choose
the condition there such that the function read takes each value at infinitely many of the numbers
which are chosen by conditions of the submodel. This gives the
demands which a condition of the whole iteration has to meet. A condition which meets them
contradicts the assumption that the splitting diamond fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel PPointLimit DiamondModels Unpredictable Runs RandomGuess
open LaverHitting.Successor (stage)

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {α x e O B Sh Φ : ZFSet.{u}}
  {θ N σA σC σE ν p₀ γ : ZFSet.{u}}

namespace Setting

variable {hx : x ∈ insert κ κ} (H : Setting S hx α e O B Sh Φ θ N σA σC σE ν p₀ γ)
  {K : Set ZFSet.{u}}

include H

/-- The number `n` is chosen at `δ` by a condition of the submodel below `a` whose restriction to
`c` belongs to the filter `K`. -/
def Chosen (S : CSIterSpec M κ) (Φ N σA σC a c : ZFSet.{u}) (K : Set ZFSet.{u}) (n : ZFSet.{u}) :
    Prop :=
  ∃ s ∈ Φ, s ⊆ N ∩ aleph1In M.carrier ∧ Tr (val K σC) (N ∩ aleph1In M.carrier) n s ∧
    ∃ t ∈ N, (top S).Le t a ∧ restrict t c ∈ K ∧ ∀ ξ ∈ s, PutsIn (top S) t ξ σA

theorem fins_mem : Φ ∈ M.carrier := H.fins ▸ b3FinSubsetsIn_mem aleph1In_mem

/-- Infinitely many numbers are chosen. -/
theorem exists_chosen (hK : IsGeneric (P S hx) K) {q a : ZFSet.{u}} (hqK : q ∈ K)
    (hq : IsNGenericIn M.carrier (P S hx) N q) (haN : a ∈ N) (haK : restrict a x ∈ K)
    (hap : (top S).Le a p₀) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ Chosen S Φ N σA σC a x K n := by
  have hκ := ZFSet.mem_insert κ κ
  have hB := H.base
  have hs := sub_top S hx
  obtain ⟨q', hq', h1, h2, h3⟩ := exists_master hB.proper hB.model hB.power hB.has.carrier
    hB.has.order (hβ := hκ) (hk := hx) hs H.xN hq hap.mem_left haN
  obtain ⟨G, hG, hqG, rfl⟩ := exists_generic_extending hs hK hq' (h1 ▸ hqK)
  have haG : a ∈ G := by
    have h4 : restrict a x ∈ G := haK.2
    obtain ⟨v, hv, hvq, hva⟩ := hG.directed hqG h4
    exact hG.upward hv hap.mem_left (h3 v (hG.subset hv) hvq hva)
  have hAN := meetsIn_of_isNGenericIn hB.model hG hqG h2
  obtain ⟨hAW, hE, hcon⟩ := H.fails G hG (hG.upward haG hap.mem_right hap)
  have hinf : ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧
      ChosenAt Φ (val G σC) (val G σA) (N ∩ aleph1In M.carrier) n := by
    by_contra h
    exact hcon _ (H.mem_club hG hAN hE) fun h' ↦ (h h').elim
  obtain ⟨n, hn, hmn, s, hs, hsC, hsA, hsδ⟩ := hinf m hm
  obtain ⟨t, ht, htN, hta, hts⟩ := H.exists_puts_model hG hAN haN haG hs
    (fun z hz ↦ (ZFSet.mem_inter.mp (hsδ hz)).1) hsA
  refine ⟨n, hn, hmn, s, hs, hsδ, ?_, t, htN, hta, restrict_mem_generic hx (sub_top S hx) hG ht,
    hts⟩
  have hαx : α ⊆ x := fun z hz ↦ (csIter_isOrdinal S hx).isTransitive _ H.cut.1 (H.cut.2.2.2.1 hz)
  rwa [← val_upTo (hc := H.coord_mem) _ H.nameC.2, upTo_upTo hαx, val_upTo _ H.nameC.2]

/-- The numbers chosen with the filter `K` are those chosen with its restriction to `γ`. -/
theorem chosen_iff {a n : ZFSet.{u}} :
    Chosen S Φ N σA σC a x K n ↔ Chosen S Φ N σA σC a γ
      (upTo S (ZFSet.mem_insert_of_mem κ H.cut.2.1) K) n := by
  obtain ⟨hγx, hγκ, hγO, hαγ, hcut⟩ := H.cut
  have hγi := ZFSet.mem_insert_of_mem κ hγκ
  have hCJ : val (upTo S hγi K) σC = val K σC := by
    rw [← val_upTo (hc := H.coord_mem) (upTo S hγi K) H.nameC.2, upTo_upTo hαγ,
      val_upTo _ H.nameC.2]
  unfold Chosen
  rw [hCJ]
  refine exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
      and_congr_right fun hta ↦ and_congr_left fun _ ↦ ?_
  rw [← hcut.restrict_eq H.base.model ht hta.mem_left]
  exact ⟨fun h ↦ ⟨res_mem hγi hta.mem_left, h⟩, fun h ↦ h.2⟩

/-- The chosen numbers form a set of the extension by the stage `γ`. -/
theorem chosen_mem {J : Set ZFSet.{u}} (hγi : γ ∈ insert κ κ) (hJ : IsGeneric (P S hγi) J) :
    ∃ Y ∈ (M.extend _ hJ).carrier, ∀ a n, ZFSet.pair a n ∈ Y ↔ a ∈ N ∧ n ∈ ZFSet.omega ∧
      Chosen S Φ N σA σC a γ J n := by
  have hαγ := H.cut.2.2.2.1
  have hmod := H.base.model
  have hPγ := (P S hγi).P_mem
  have hNM := hmod.elem.1
  have hΦ := H.fins_mem
  have hLM := (top S).le_mem
  have hput := definable_putsIn (top S)
  have hσA := hmod.trans H.nameA.1
  have hγM := csIter_mem_M S hγi
  have hδ := trans (aleph1In_mem (M := M.carrier)) H.isLimit.1
  let R := ZFSet.pairSep (fun t r ↦ r = restrict t γ) N (P S hγi).P
  let T := ZFSet.pairSep (fun s z ↦ s ⊆ N ∩ aleph1In M.carrier ∧ ∃ t ∈ N, ∃ a ∈ N,
    z = ZFSet.pair t a ∧ ZFSet.pair t a ∈ (top S).le ∧ ∀ ξ ∈ s, PutsIn (top S) t ξ σA) Φ
      (ZFSet.prod N N)
  have hR : R ∈ M.carrier := pairSep_mem (by zfdef) hNM hPγ
  have hT : T ∈ M.carrier := pairSep_mem
    (by generalize N ∩ aleph1In M.carrier = δ at hδ; zfdef [hput]) hΦ (prod_mem hNM hNM)
  have := transitiveModel_genericExtension hJ
  have hMW := subset_genericExtension (P S hγi) hJ.one_mem
  have hCM : val J σC ∈ genericExtension M.carrier (P S hγi).P J :=
    ⟨σC, H.nameC.1, isName_of_subset (fun _ h ↦ mem_mono hγi hαγ h) H.nameC.2, rfl⟩
  let g := genericSet (P S hγi) J
  have hg : g ∈ genericExtension M.carrier (P S hγi).P J :=
    genericSet_mem_genericExtension _ hJ.toIsFilter
  have mg {r : ZFSet.{u}} : r ∈ g ↔ r ∈ J := mem_genericSet hJ.subset
  have mT {s t a : ZFSet.{u}} : ZFSet.pair s (ZFSet.pair t a) ∈ T ↔ s ∈ Φ ∧ t ∈ N ∧ a ∈ N ∧
      s ⊆ N ∩ aleph1In M.carrier ∧ (top S).Le t a ∧ ∀ ξ ∈ s, PutsIn (top S) t ξ σA := by
    constructor
    · intro h
      obtain ⟨_, hs, _, -, he, h1, t', ht, a', ha, he', h2⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨hs, ht, ha, h1, h2⟩
    · exact fun ⟨hs, ht, ha, h1, h2⟩ ↦ ZFSet.mem_pairSep.mpr ⟨s, hs, _,
        ZFSet.pair_mem_prod.mpr ⟨ht, ha⟩, rfl, h1, t, ht, a, ha, rfl, h2⟩
  have mR {t r : ZFSet.{u}} (ht : t ∈ N) (htP : t ∈ (top S).P) : ZFSet.pair t r ∈ R ↔
      r = restrict t γ := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · rintro rfl
      exact ZFSet.mem_pairSep.mpr ⟨t, ht, _, res_mem hγi htP, rfl, rfl⟩
  refine ⟨ZFSet.pairSep (fun a n ↦ ∃ s ∈ Φ, ∃ t ∈ N, ∃ r ∈ g, ZFSet.pair s (ZFSet.pair t a) ∈ T ∧
    ZFSet.pair t r ∈ R ∧ ZFSet.pair (N ∩ aleph1In M.carrier) (ZFSet.pair n s) ∈ val J σC)
      N ZFSet.omega, ?_, fun a n ↦ ?_⟩
  · have h1 := hMW hΦ
    have h2 := hMW hNM
    have h3 := hMW hT
    have h4 := hMW hR
    have h5 := hMW hδ
    refine pairSep_mem (M := genericExtension M.carrier (P S hγi).P J) ?_ h2 omega_mem
    generalize N ∩ aleph1In M.carrier = δ at h5
    generalize val J σC = C at hCM
    zfdef
  · rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, ha, _, hn, he, s, hs, t, ht, r, hr, h1, h2, h3⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨-, -, -, h4, h5, h6⟩ := mT.mp h1
      obtain rfl := (mR ht h5.mem_left).mp h2
      exact ⟨ha, hn, s, hs, h4, h3, t, ht, h5, mg.mp hr, h6⟩
    · rintro ⟨ha, hn, s, hs, h1, h2, t, ht, h3, h4, h5⟩
      exact ⟨a, ha, n, hn, rfl, s, hs, t, ht, _, mg.mpr h4, mT.mpr ⟨hs, ht, ha, h1, h3, h5⟩,
        (mR ht h3.mem_left).mpr rfl, h2⟩

/-- The restriction to `γ` of a generic condition of the stage `x` is a generic condition of the
stage `x`, since the submodel has no elements between `γ` and `x`. -/
theorem isNGenericIn_restrict {q : ZFSet.{u}} (hq : IsNGenericIn M.carrier (P S hx) N q) :
    IsNGenericIn M.carrier (P S hx) N (restrict q γ) := by
  obtain ⟨hγx, hγκ, hγO, hαγ, hcut⟩ := H.cut
  have hγi := ZFSet.mem_insert_of_mem κ hγκ
  have hγsub := (csIter_isOrdinal S hx).isTransitive _ hγx
  have hqγ : restrict q γ ∈ (P S hγi).P := res_mem hγi (mem_mono (ZFSet.mem_insert κ κ)
    (sub_top S hx) hq.1)
  refine ⟨mem_mono hx hγsub hqγ, fun D hD hDP hDd v hv ↦ ?_⟩
  obtain ⟨K, hK, hvK⟩ := exists_generic M (P S hx) hv.mem_left
  have hqK := hK.upward hvK hv.mem_right hv
  obtain ⟨K₂, hK₂, hqK₂, he⟩ := exists_generic_extending hγsub (upTo_generic hγi hγsub hK) hq.1
    ⟨hqγ, hqK⟩
  obtain ⟨d, hd, hdN, hdD⟩ := meetsIn_of_isNGenericIn H.base.model hK₂ hqK₂ hq D hD hDP hDd
  have hdx := (mem_stage_iff hx).mp (hK₂.subset hd)
  have hdγ : restrict d γ = d := (hcut.restrict_eq H.base.model hdN hdx.1).trans hdx.2
  have hdK : d ∈ upTo S hγi K := he ▸ ⟨hdγ ▸ res_mem hγi hdx.1, hd⟩
  obtain ⟨w, hw, hwv, hwd⟩ := hK.directed hvK hdK.2
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, w, hK.subset hw, hwv, hwd⟩

/-- **Some generic filter gives all values.** The coordinate `γ` does not belong to the submodel, so
we may choose the condition there such that the function read there takes each value at infinitely
many of the numbers which are chosen below each `a` in the submodel. -/
theorem exists_values {q : ZFSet.{u}} (hq : IsNGenericIn M.carrier (P S hx) N q)
    (hqp : (P S hx).Le q (restrict p₀ x)) : ∃ q' K, IsNGenericIn M.carrier (P S hx) N q' ∧
      (P S hx).Le q' (restrict p₀ x) ∧ IsGeneric (P S hx) K ∧ q' ∈ K ∧
      ∀ a ∈ N, restrict a x ∈ K → (top S).Le a p₀ → ∀ l ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
        ∃ n ∈ ZFSet.omega, m ∈ n ∧ Chosen S Φ N σA σC a x K n ∧ Shows Sh (coord K γ) n l := by
  have hcut' := H.cut
  obtain ⟨hγx, hγκ, hγO, hαγ, hcut⟩ := hcut'
  have hκ := ZFSet.mem_insert κ κ
  have hγi := ZFSet.mem_insert_of_mem κ hγκ
  have hγsub := (csIter_isOrdinal S hx).isTransitive _ hγx
  have hsx : insert γ γ ⊆ x := fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hγx) (hγsub ·)
  have hsi : insert γ γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (H.succ γ hγκ)
  have hmod := H.base.model
  have hres {t : ZFSet.{u}} (htN : t ∈ N) (ht : t ∈ (top S).P) : restrict t γ = restrict t x :=
    hcut.restrict_eq hmod htN ht
  have hqt := (mem_stage_iff hx).mp hq.1
  have hqγ : restrict q γ ∈ (P S hγi).P := res_mem hγi hqt.1
  obtain ⟨K₂, hK₂, hqK₂⟩ := exists_generic M (P S hx) hq.1
  have hJ := upTo_generic hγi hγsub hK₂
  have hqJ : restrict q γ ∈ upTo S hγi K₂ := restrict_mem_generic hγi hγsub hK₂ hqK₂
  obtain ⟨Y, hY, mY⟩ := H.chosen_mem hγi hJ
  have := transitiveModel_genericExtension hJ
  have hMW := subset_genericExtension (P S hγi) hJ.one_mem
  -- The members of the submodel below `p₀` whose restriction belongs to the filter.
  let g := genericSet (P S hγi) (upTo S hγi K₂)
  have hg : g ∈ genericExtension M.carrier (P S hγi).P (upTo S hγi K₂) :=
    genericSet_mem_genericExtension _ hJ.toIsFilter
  have mg {r : ZFSet.{u}} : r ∈ g ↔ r ∈ upTo S hγi K₂ := mem_genericSet hJ.subset
  let I := ZFSet.sep (fun a ↦ ZFSet.pair a p₀ ∈ (top S).le ∧ ∃ r ∈ g, r = restrict a γ) N
  have hI : I ∈ (M.extend _ hJ).carrier := by
    have h1 := hMW hmod.elem.1
    have h2 := hMW (hmod.trans H.p₀N)
    have h3 := hMW (top S).le_mem
    have h4 := hMW (csIter_mem_M S hγi)
    exact sep_mem_of_definable (M := genericExtension M.carrier (P S hγi).P (upTo S hγi K₂))
      (by zfdef) h1
  have hIc : IsCountableIn (M.extend _ hJ).carrier I :=
    isCountableIn_of_subset (M := genericExtension M.carrier (P S hγi).P (upTo S hγi K₂)) hI
      (hMW hmod.elem.1) ZFSet.sep_subset
      (let ⟨f, hf, h⟩ := hmod.elem.2.1; ⟨f, hMW hf, h⟩)
  obtain ⟨T, F, hTF, hT⟩ := H.reading.hit γ hγκ hγO _ hJ I hI hIc Y hY fun a ha m hm ↦ by
    obtain ⟨haN, hap, r, hr, rfl⟩ := ZFSet.mem_sep.mp ha
    have hap : (top S).Le a p₀ := hap
    have haK : restrict a x ∈ K₂ := hres haN hap.mem_left ▸ (mg.mp hr).2
    obtain ⟨n, hn, hmn, h⟩ := H.exists_chosen hK₂ hqK₂ hq haN haK hap hm
    exact ⟨n, hn, hmn, (mY a n).mpr ⟨haN, hn, H.chosen_iff.mp h⟩⟩
  obtain ⟨r, hr, hγr, hrJ, -, hrv⟩ := exists_realize hsi hJ hqJ hTF
  obtain ⟨K, hK, hrK, hKJ⟩ := exists_generic_extending hγsub hJ (mem_mono hx hsx hr) hrJ
  have hrt := mem_mono hκ (sub_top S hsi) hr
  have hTK : ZFSet.pair T F ∈ coord K γ := by
    refine ⟨r, hrK, hγr, ?_⟩
    rw [← val_upTo (hc := hγi) K (coord_name hκ hγκ hrt hγr hγi).2, hKJ, hrv]
  have hqK : restrict q γ ∈ K := by
    rw [← hKJ] at hqJ
    exact hqJ.2
  refine ⟨_, K, H.isNGenericIn_restrict hq, ?_, hK, hqK, fun a haN haK hap l hl m hm ↦ ?_⟩
  · have h := csIter_le_restrict S hγi hx hqp
    rw [restrict_restrict_of_subset hγsub, hres H.p₀N H.p₀P] at h
    have h2 := (le_stage_iff hγi hqγ h.mem_right).mpr h
    exact (le_stage_iff hx (mem_mono hx hγsub hqγ) (res_mem hx H.p₀P)).mp h2
  · have haI : a ∈ I := by
      refine ZFSet.mem_sep.mpr ⟨haN, hap, _, mg.mpr ?_, rfl⟩
      rw [← hKJ]
      exact ⟨res_mem hγi hap.mem_left, hres haN hap.mem_left ▸ haK⟩
    obtain ⟨n, hn, hmn, hnY, h⟩ := hT a haI l hl m hm
    refine ⟨n, hn, hmn, H.chosen_iff.mpr ?_, T, F, hTK, h⟩
    rw [hKJ]
    exact ((mY a n).mp hnY).2.2

omit H in
/-- The demand given by the value `l` and the bound `m`: either `t` is incompatible with `p₀`, or
`t` and `v` force that the value `l` occurs at a chosen number above `m`. -/
def Demand (S : CSIterSpec M κ) (Φ N σA σC ν p₀ l m t v : ZFSet.{u}) : Prop :=
  (∀ w ∈ (top S).P, ZFSet.pair w t ∈ (top S).le → ZFSet.pair w p₀ ∉ (top S).le) ∨
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∃ s ∈ Φ, s ⊆ N ∩ aleph1In M.carrier ∧
      PutsIn (top S) v (ZFSet.pair (N ∩ aleph1In M.carrier) (ZFSet.pair n s)) σC ∧
      PutsIn (top S) v (ZFSet.pair (N ∩ aleph1In M.carrier) (ZFSet.pair n l)) ν ∧
      ∀ ξ ∈ s, PutsIn (top S) t ξ σA

/-- The demands are met by members of a generic filter which contains a generic condition. -/
theorem exists_demand (hK : IsGeneric (P S hx) K) {q a : ZFSet.{u}} (hqK : q ∈ K)
    (hq : IsNGenericIn M.carrier (P S hx) N q) (haN : a ∈ N) (haP : a ∈ (top S).P)
    (haK : restrict a x ∈ K)
    (hval : ∀ a ∈ N, restrict a x ∈ K → (top S).Le a p₀ → ∀ l ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      ∃ n ∈ ZFSet.omega, m ∈ n ∧ Chosen S Φ N σA σC a x K n ∧ Shows Sh (coord K γ) n l)
    {l m : ZFSet.{u}} (hl : l ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
    ∃ t ∈ N, t ∈ (top S).P ∧ ∃ v ∈ (top S).P, v = restrict v x ∧
      Demand S Φ N σA σC ν p₀ l m t v ∧ (top S).Le t a ∧ restrict t x ∈ K ∧ v ∈ K := by
  have hκ := ZFSet.mem_insert κ κ
  have hB := H.base
  have hmod := hB.model
  have hne : ∃ a, a ∈ N := ⟨_, haN⟩
  have hPN := hB.has.carrier
  have hLN := hB.has.order
  have hp₀N := H.p₀N
  obtain ⟨hPx, hLx, -⟩ := csIter_reflect_stage S hmod.mem hmod.regular hκ hB.power
    hmod.elem hB.has.carrier hB.has.order hx (sub_top S hx) H.xN
  let D := ZFSet.sep (fun t ↦ ZFSet.pair t a ∈ (top S).le ∧ (ZFSet.pair t p₀ ∈ (top S).le ∨
    ∀ w ∈ (top S).P, ZFSet.pair w t ∈ (top S).le → ZFSet.pair w p₀ ∉ (top S).le)) (top S).P
  have hD : D ∈ N := PartitionTight.sep_mem_model hmod hPN (by bdef hne)
  obtain ⟨t, htN, ht, htK⟩ := exists_mem_of_dense (hη := hκ) (hk := hx) hmod hB.has ⟨hPx, hLx⟩
    (sub_top S hx) H.xN hK hq hqK hD ZFSet.sep_subset haK fun v hv ↦ by
      obtain ⟨h2, h3, h4, -⟩ := csIterConcat_props S hx hκ (sub_top S hx) hv.mem_left haP hv
      by_cases h : ∃ w ∈ (top S).P, ZFSet.pair w (csIterConcat v x a) ∈ (top S).le ∧
          ZFSet.pair w p₀ ∈ (top S).le
      · obtain ⟨w, hw, hwv, hwp⟩ := h
        have h5 := csIter_le_restrict S hx hκ hwv
        rw [h3] at h5
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, ForcingPoset.Le.trans hwv h4, .inl hwp⟩, h5⟩
      · refine ⟨_, ZFSet.mem_sep.mpr ⟨h2, h4, .inr fun w hw hwv hwp ↦ h ⟨w, hw, hwv, hwp⟩⟩, ?_⟩
        rw [h3]
        exact .refl hv.mem_left
  obtain ⟨htP, hta, htp | htp⟩ := ZFSet.mem_sep.mp ht
  swap
  · have h1P : restrict (top S).one x = (top S).one :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1
    exact ⟨t, htN, htP, _, (top S).one_mem_P, h1P.symm, .inl htp, hta, htK, hK.one_mem⟩
  obtain ⟨n, hn, hmn, ⟨s, hs, hsδ, hsC, t', ht'N, ht't, ht'K, hts⟩, hread⟩ :=
    hval t htN htK htp l hl m hm
  obtain ⟨hγx, hγκ, hγO, hαγ, -⟩ := H.cut
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hδ := trans (aleph1In_mem (M := M.carrier)) H.isLimit.1
  have hσCn : IsName (top S).P σC :=
    isName_of_subset (fun _ h ↦ mem_mono hκ (sub_top S H.coord_mem) h) H.nameC.2
  have hαx : α ⊆ x := hαγ.trans ((csIter_isOrdinal S hx).isTransitive _ hγx)
  obtain ⟨u₁, hu₁, h1⟩ := exists_forces hK (pair_mem hδ (pair_mem (trans hw hn)
    (trans H.fins_mem hs))) H.nameC.1 hσCn fun A hA hAK ↦ by
      have : val A σC = val K σC := by
        rw [← val_upTo (hc := H.coord_mem) A H.nameC.2, ← upTo_upTo (hb := hx) hαx, hAK,
          val_upTo _ H.nameC.2]
      rw [this]
      exact hsC
  obtain ⟨u₂, hu₂, h2⟩ := exists_forces hK (pair_mem hδ (pair_mem (trans hw hn)
    (trans hw hl))) H.nameg.1 H.nameg.2 fun A hA hAK ↦
      (H.reads A hA _ γ H.coordinate hγO n hn l hl).mpr (by
        rwa [← coord_upTo (hc := hx) (sub_top S hx) hA hγx, hAK])
  obtain ⟨v, hv, hv1, hv2⟩ := hK.directed hu₁ hu₂
  have hvx := (mem_stage_iff hx).mp (hK.subset hv)
  have hup {w : ZFSet.{u}} (hw : w ∈ K) (h : (P S hx).Le v w) : (top S).Le v w :=
    (le_stage_iff hx (hK.subset hv) (hK.subset hw)).mpr h
  exact ⟨t', ht'N, ht't.mem_left, v, hvx.1, hvx.2.symm, .inr ⟨n, hn, hmn, s, hs, hsδ,
    h1.mono (hup hu₁ hv1), h2.mono (hup hu₂ hv2), hts⟩, ht't.trans hta, ht'K, hv⟩

/-- **The conclusion cannot be refuted.** If all iterands after `x` meet countably many traces,
then there is no setting. -/
theorem false (hTr : ∀ γ (hγ : γ ∈ κ), x ⊆ γ → ∀ K (hK : IsGeneric (stage S hγ) K),
    RowHitting.MeetsTraces (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK)) : False := by
  have hκ := ZFSet.mem_insert κ κ
  have hB := H.base
  have hm := hB.model
  have hNM := hm.elem.1
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hΦ := H.fins_mem
  have hP := (top S).P_mem
  have hput := definable_putsIn (top S)
  have hσA := hm.trans H.nameA.1
  have hσC := H.nameC.1
  have hν := H.nameg.1
  have hxM := csIter_mem_M S hx
  have hp₀M := hm.trans H.p₀N
  have hLM := (top S).le_mem
  have hδ := trans (aleph1In_mem (M := M.carrier)) H.isLimit.1
  have hαx : α ⊆ x := fun z hz ↦ (csIter_isOrdinal S hx).isTransitive _ H.cut.1 (H.cut.2.2.2.1 hz)
  have hσCn : IsName (top S).P σC :=
    isName_of_subset (fun _ h ↦ mem_mono hκ (sub_top S H.coord_mem) h) H.nameC.2
  let Z := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  have hZ : Z ∈ M.carrier := prod_mem hw hw
  let E := ZFSet.pairSep (fun z y ↦ ∃ l ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, z = ZFSet.pair l m ∧
    ∃ t ∈ N, ∃ v ∈ (top S).P, y = ZFSet.pair t v ∧ t ∈ (top S).P ∧ v = restrict v x ∧
      Demand S Φ N σA σC ν p₀ l m t v)
    Z (ZFSet.prod N (top S).P)
  have hE : E ∈ M.carrier := pairSep_mem (by
    unfold Demand
    generalize N ∩ aleph1In M.carrier = δ at hδ
    zfdef [hput]) hZ (prod_mem hNM hP)
  have mE {l m t v : ZFSet.{u}} : ZFSet.pair (ZFSet.pair l m) (ZFSet.pair t v) ∈ E ↔
      l ∈ ZFSet.omega ∧ m ∈ ZFSet.omega ∧ t ∈ N ∧ v ∈ (top S).P ∧ t ∈ (top S).P ∧
        v = restrict v x ∧ Demand S Φ N σA σC ν p₀ l m t v := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, l', hl, m', hm, e1, t', ht, v', hv, e2, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
      exact ⟨hl, hm, ht, hv, h⟩
    · rintro ⟨hl, hm, ht, hv, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hl, hm⟩, _,
        ZFSet.pair_mem_prod.mpr ⟨ht, hv⟩, rfl, l, hl, m, hm, rfl, t, ht, v, hv, rfl, h⟩
  have hwN : ZFSet.omega ∈ N := omega_in hm hB.has
  have hZN : Z ⊆ N := hm.countable_subset (prod_in hm hwN hwN)
    (isCountableIn_prod hw hw (isCountableIn_omega) (isCountableIn_omega))
  -- The generic condition of the stage `x`.
  obtain ⟨hPx, hLx, hpow⟩ := csIter_reflect_stage S hm.mem hm.regular hκ hB.power
    hm.elem hB.has.carrier hB.has.order hx (sub_top S hx) H.xN
  obtain ⟨q₀, -, hqp₀, hq₀⟩ := csIter_isProper_of_shelahIH S hx
    (csIter_shelah_extension S hB.proper hx) _ hm.mem hm.regular hm.large hpow _ hm.elem hPx hLx _
    (res_mem hx H.p₀P) (hm.restrict_mem H.p₀N H.xN)
  obtain ⟨q₁, K, hq₁, hqp₁, hK, hqK, hval⟩ := H.exists_values hq₀ hqp₀
  have hEe (z t v : ZFSet.{u}) (h : ZFSet.pair z (ZFSet.pair t v) ∈ E) : t ∈ N ∧
      t ∈ (top S).P ∧ v ∈ (top S).P ∧ restrict v x = v := by
    obtain ⟨_, -, _, -, he, l, -, m, -, -, t', ht, v', hv, e2, h1, h2, -⟩ :=
      ZFSet.mem_pairSep.mp h
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
    exact ⟨ht, h1, hv, h2.symm⟩
  obtain ⟨q, -, hqq, hhit⟩ := exists_forces_hits hx hNM hE hZ
    (fun z t v h ↦ ⟨(hEe z t v h).1, (hEe z t v h).2.2.1⟩) hK hqK fun z hz a haN haP haK ↦ by
      obtain ⟨l, hl, m, hmw, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨t, htN, htP, v, hv, hvx, h, hta, htK, hvK⟩ :=
        H.exists_demand hK hqK hq₁ haN haP haK hval hl hmw
      exact ⟨t, v, mE.mpr ⟨hl, hmw, htN, hv, htP, hvx, h⟩, hta, htK, hvK⟩
  have hqp := hqq.trans hqp₁
  obtain ⟨F, hF, hgood, hFE⟩ := exists_demands hB hx H.xN hE hZ hZN
    (MeasuredModel.isNGenericIn_mono hq₁ hqq) hEe hhit
  obtain ⟨r, hr, hrp, -⟩ := extendible hB hF H.xN hTr κ hκ H.indexN x hx H.xN (fun _ h ↦ h)
    (sub_top S hx) q p₀ hgood H.p₀N H.p₀P hqp
  have hself {p : ZFSet.{u}} (hp : p ∈ (top S).P) : restrict p κ = p := ((mem_stage_iff hκ).mp hp).2
  rw [hself H.p₀P] at hrp
  obtain ⟨L, hL, hrL⟩ := exists_generic M (top S) hrp.mem_left
  have hpL := hL.upward hrL H.p₀P hrp
  obtain ⟨-, hcl, hcon⟩ := H.fails L hL hpL
  have hAN := meetsIn_of_isNGenericIn hm hL hrL (hr.isNGeneric hκ hF hB H.indexN)
  refine hcon _ (H.mem_club hL hAN hcl) fun _ l hl m hmw ↦ ?_
  obtain ⟨i, hi, hiE⟩ := hFE _ (ZFSet.pair_mem_prod.mpr ⟨hl, hmw⟩)
  obtain ⟨t, ht, v, hv, htv, hta, htL, hvL⟩ := hr.exists_hit hκ hF.mem hL hrL hi H.p₀N H.p₀P
    ((hself H.p₀P).symm ▸ hpL)
  rw [hself ht] at htL
  rw [hself hv] at hvL
  obtain ⟨-, -, -, -, -, -, h | ⟨n, hn, hmn, s, hs, hsδ, h1, h2, h3⟩⟩ := mE.mp (hiE t v htv)
  · exact (h t ht (show (top S).Le t t from .refl ht) hta).elim
  · have hWM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    have hsM := trans hΦ hs
    exact ⟨n, hn, hmn, h2.mem_val hL hvL (pair_mem hδ (pair_mem (trans hw hn) (trans hw hl))) hν
      H.nameg.2, s, hs, h1.mem_val hL hvL (pair_mem hδ (pair_mem (trans hw hn) hsM)) hσC hσCn,
      fun ξ hξ ↦ (h3 ξ hξ).mem_val hL htL (trans hsM hξ) hσA H.nameA.2, hsδ⟩

end Setting

end TopologyByExample.Forcing.TraceIteration
