/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Internal
public import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Model.Elements

/-!
# Systems of nodes with refinements in extensions without new sequences

An extension without new sequences of length `ω₁` has the same nodes, the same families of nodes and
the same stationary sets. So a system of nodes with refinements keeps its properties:

* `RefinedSplittingIn.of_noNewAleph1Sequences`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Runs EfimovTree

/-- The models `V` and `W` have the same subsets of the ordinal `o`. -/
private structure Same (V W : Set ZFSet.{u}) (o : ZFSet.{u}) : Prop where
  subset : V ⊆ W
  mem : o ∈ V
  trans : ∀ a ∈ o, ∀ b ∈ a, b ∈ o
  down : ∀ x ∈ W, x ⊆ o → x ∈ V

/-- The sets `Z` and `Z'` have the same pairs of members of `o`. -/
private def Agree (o Z Z' : ZFSet.{u}) : Prop :=
  ∀ x ∈ o, ∀ y ∈ o, ZFSet.pair x y ∈ Z ↔ ZFSet.pair x y ∈ Z'

variable {V W : Set ZFSet.{u}} {w o I R C L Z Z' Y Y' f f' τ 𝒦 A A₁ H : ZFSet.{u}}
  {a b c d i i' j n q s u v x δ γ : ZFSet.{u}}

private theorem Same.node (h : Same V W o) (ha : a ∈ o) (hs : s ∈ W) (hsa : s ⊆ a) : s ∈ V :=
  h.down s hs fun z hz ↦ h.trans a ha z (hsa hz)

private theorem Same.ex (h : Same V W o) (ha : a ∈ o) {P : ZFSet.{u} → Prop}
    (hP : ∀ s, P s → s ⊆ a) :
    (∃ s ∈ W, P s) ↔ ∃ s ∈ V, P s :=
  ⟨fun ⟨s, hs, h'⟩ ↦ ⟨s, h.node ha hs (hP s h'), h'⟩, fun ⟨s, hs, h'⟩ ↦ ⟨s, h.subset hs, h'⟩⟩

private theorem Same.leaves (h : Same V W o) (hb : b ∈ o) : Leaves W C s d b ↔ Leaves V C s d b :=
  or_congr_right (and_congr_right fun _ ↦ h.ex hb fun _ h ↦ h.1.1)

private theorem Same.isLevel (h : Same V W o) (ha : a ∈ o) :
    IsLevel W I C a s d n ↔ IsLevel V I C a s d n :=
  exists_congr fun _ ↦ and_congr_right fun hb ↦ and_congr_right fun _ ↦
    and_congr (h.leaves (h.trans a ha _ hb)) (forall₂_congr fun _ _ ↦ forall₂_congr fun _ hb' ↦
      imp_congr_right fun _ ↦ (h.leaves (h.trans a ha _ hb')).not)

private theorem Same.isSystem (h : Same V W o) (hS : IsSystem V w o I R C) : IsSystem W w o I R C :=
  ⟨hS.index, hS.injective, fun a ha s hs hsa d hd ↦
    let ⟨n, hn, h₁, h₂⟩ := hS.side a ha s (h.node ha hs hsa) hsa d hd
    ⟨n, hn, (h.isLevel ha).mpr h₁, h₂⟩⟩

private theorem Agree.sameAt (hZ : Agree o Z Z') (hY : Agree o Y Y') (hu : u ∈ o) (hv : v ∈ o)
    (hx : x ∈ o) : SameAt Z Y u v x ↔ SameAt Z' Y' u v x := iff_congr (hZ u hu x hx) (hY v hv x hx)

private theorem Agree.rowCut (hZ : Agree o Z Z') (h : Same V W o) (hu : u ∈ o) (ha : a ∈ o) :
    RowCut Z u a s ↔ RowCut Z' u a s :=
  and_congr_right fun _ ↦ forall₂_congr fun x hx ↦ iff_congr Iff.rfl (hZ u hu x (h.trans a ha x hx))

private theorem Same.keepsAt (h : Same V W o) (hZ : Agree o Z Z') (hY : Agree o Y Y') (hi : i ∈ o)
    (hj : j ∈ o) (ha : a ∈ o) : KeepsAt W C Z Y i j a ↔ KeepsAt V C Z' Y' i j a := by
  refine or_congr (and_congr (forall₂_congr fun x hx ↦ hZ.sameAt hY hi hj (h.trans a ha x hx))
    (hZ.sameAt hY hi hj ha)) (exists_congr fun d ↦ and_congr_right fun hd ↦ ?_)
  have hdo := h.trans a ha d hd
  refine and_congr (forall₂_congr fun x hx ↦ hZ.sameAt hY hi hj (h.trans d hdo x hx))
    (and_congr (hZ.sameAt hY hi hj hdo).not ((h.ex ha fun _ h ↦ h.1.1).trans
      (exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr (hZ.rowCut h hi ha)
        (iff_congr Iff.rfl (hZ i hi a ha)))))

private theorem Same.all (h : Same V W o) (ha : a ∈ o) {P Q : ZFSet.{u} → Prop}
    (hP : ∀ s, P s → s ⊆ a) : (∀ s ∈ W, P s → Q s) ↔ ∀ s ∈ V, P s → Q s :=
  ⟨fun H s hs ↦ H s (h.subset hs), fun H s hs h' ↦ H s (h.node ha hs (hP s h')) h'⟩

private theorem Same.avoidsAt (h : Same V W o) (hZ : Agree o Z Z') (hu : u ∈ o) (ha : a ∈ o)
    (hi : (∃ z ∈ i, z = ∅) ↔ ∃ z ∈ i', z = ∅) :
    AvoidsAt W w I C Z u a n i q ↔ AvoidsAt V w I C Z' u a n i' q := by
  refine (h.all ha fun _ h ↦ h.1).trans (forall₂_congr fun s _ ↦ imp_congr (hZ.rowCut h hu ha)
    (forall₂_congr fun m _ ↦ imp_congr (h.isLevel ha) (imp_congr_right fun _ ↦ ?_)))
  rw [hi]

private theorem bit_in [TransitiveModel V] (i : ZFSet.{u}) :
    ∃ i' ∈ V, (∃ z ∈ i, z = ∅) ↔ ∃ z ∈ i', z = ∅ := by
  by_cases h : ∃ z ∈ i, z = ∅
  · exact ⟨{∅}, singleton_mem (empty_mem V), iff_of_true h ⟨∅, ZFSet.mem_singleton.mpr rfl, rfl⟩⟩
  exact ⟨∅, empty_mem V, iff_of_false h fun ⟨z, hz, _⟩ ↦ ZFSet.notMem_empty z hz⟩

private theorem Same.splitsAt [TransitiveModel V] (h : Same V W o) (hZ : Agree o Z Z')
    (hu : u ∈ o) (hb : b ∈ o) (hH : H ∈ V) (hp : SplitsAt V w I C Z' H u b) :
    SplitsAt W w I C Z H u b := by
  intro s hs hcut hinf i _ k hk
  obtain ⟨j, hj, he⟩ := bit_in (V := V) i
  simp only [h.isLevel hb, he] at hinf ⊢
  refine (hp s (h.node hb hs hcut.1) ((hZ.rowCut h hu hb).mp hcut) ?_ j hj k hk).imp
    (fun _ ↦ And.imp_left fun hV ↦ h.subset hV)
  intro m hm
  obtain ⟨L, -, hL, hl⟩ := hinf m hm
  exact ⟨L, (of_pair_mem (TransitiveModel.trans hH hL)).2, hL, hl⟩

private theorem Same.earlierAt (h : Same V W o) (hZ : Agree o Z Z') (hu : u ∈ o)
    (hv : v ∈ o) (hb : b ∈ o) (hc : c ∈ o) (he : EarlierAt V L Z' u b v c) :
    EarlierAt W L Z u b v c := by
  obtain ⟨s, hs, t, ht, h₁, h₂, ρ, hρ, σ, hσ, h₃⟩ := he
  exact ⟨s, h.subset hs, t, h.subset ht, (hZ.rowCut h hu hb).mpr h₁, (hZ.rowCut h hv hc).mpr h₂,
    ρ, h.subset hρ, σ, h.subset hσ, h₃⟩

private theorem Same.statAt (h : Same V W o) : StatAt W o A ↔ StatAt V o A :=
  and_congr_right fun _ ↦ ⟨fun H C hC ↦ H C (h.subset hC), fun H C hC h' ↦
    H C (h.down C hC h'.1) h'⟩

private theorem Agree.testAt (hZ : Agree o Z Z') (h : Same V W o) (hu : u ∈ o) :
    TestAt τ A Z 𝒦 u L ↔ TestAt τ A Z' 𝒦 u L := by
  refine or_congr_left (exists_congr fun v ↦ and_congr_right fun _ ↦
    and_congr_right fun hvu ↦ exists_congr fun q ↦ and_congr_right fun hq ↦ ?_)
  have hv := h.trans u hu v hvu
  have hqo := h.trans v hv q hq
  exact and_congr_right fun _ ↦ and_congr (hZ.sameAt hZ hu hv hqo).not
    (and_congr_left fun _ ↦ (forall₂_congr fun x hx ↦ hZ.sameAt hZ hu hv (h.trans q hqo x hx)))

private theorem Agree.givesPlaces (hf : Agree o f f') (h : GivesPlaces o f) : GivesPlaces o f' :=
  fun u hu ↦
    let ⟨a, ha, h₁, h₂⟩ := h u hu
    ⟨a, ha, (hf u hu a ha).mp h₁, fun b hb h ↦ h₂ b hb ((hf u hu b hb).mpr h)⟩

private theorem Same.isFam (h : Same V W o) (hf : Agree o f f') (hZ : Agree o Z Z')
    (hF : IsFam W o δ γ A f τ Z) : IsFam V o δ γ A f' τ Z' := by
  refine ⟨h.statAt.mp hF.stationary, hf.givesPlaces hF.lengths, ?_,
    fun u hu a ha h ↦ hF.above u hu a ha ((hf u (hF.stationary.1 hu) a ha).mpr h),
      hF.bounded.imp_right fun H u hu a ha h ↦
        H u hu a ha ((hf u (hF.stationary.1 hu) a ha).mpr h)⟩
  intro B hB hBA hs
  obtain ⟨T, hT, hTB, hTs, hp⟩ := hF.prefixes B (h.subset hB) hBA (h.statAt.mpr hs)
  refine ⟨T, h.down T hT hTs.1, hTB, h.statAt.mp hTs, fun u hu q hq hqt ↦ ?_⟩
  obtain ⟨v, hv, hqv, hvu, h₁, h₂⟩ := hp u hu q hq hqt
  have huo := hTs.1 hu
  have hvo := h.trans u huo v hvu
  have hqo := h.trans u huo q hq
  exact ⟨v, hv, hqv, hvu, (hZ.sameAt hZ huo hvo hqo).mp h₁,
    fun x hx ↦ (hZ.sameAt hZ huo hvo (h.trans q hqo x hx)).mp (h₂ x hx)⟩

variable [TransitiveModel V] [TransitiveModel W]

private theorem Same.testDataAt (h : Same V W o) (hK : 𝒦 ∈ V) :
    TestDataAt W ZFSet.omega o δ τ 𝒦 ↔ TestDataAt V ZFSet.omega o δ τ 𝒦 := by
  simp only [testDataAt_iff]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ or_congr_right
    (and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦
      (forall₂_congr fun L hL ↦ and_congr_right fun _ ↦ ?_))
  have hl := TransitiveModel.trans hK hL
  rw [← isFiniteIn_iff_exists_hasInjectionIn_omega hl,
    ← isFiniteIn_iff_exists_hasInjectionIn_omega (h.subset hl)]
  exact ⟨fun h ↦ isFiniteIn_of_finite hl h.finite,
    fun hf ↦ isFiniteIn_of_finite (h.subset hl) hf.finite⟩

private theorem Same.refines (h : Same V W o) (hA : A ⊆ o) (hZ : Agree o Z Z')
    (hf : Agree o f f') (hK : 𝒦 ∈ V) (hH : H ∈ V) (hi : (∃ z ∈ i, z = ∅) ↔ ∃ z ∈ i', z = ∅)
    (hR : Refines V ZFSet.omega o I C L δ n i' A Z' f' τ A₁ 𝒦 H) :
    Refines W ZFSet.omega o I C L δ n i A Z f τ A₁ 𝒦 H := by
  have hAo {u : ZFSet.{u}} (hu : u ∈ A₁) : u ∈ o := hA (hR.subset hu)
  have hmem {u B : ZFSet.{u}} (h : ZFSet.pair u B ∈ H) :=
    (of_pair_mem (TransitiveModel.trans hH h)).2
  refine ⟨hR.subset, h.statAt.mpr hR.stationary, (h.testDataAt hK).mpr hR.data,
    fun u hu B _ h ↦ hR.below u hu B (hmem h) h, fun u hu a ha h' B _ hB ↦ ?_,
    fun u hu B hB ht ↦ ?_, fun u hu a ha h' b hb hba hub ↦ ?_⟩
  · obtain ⟨q, hq, h'⟩ := hR.avoids u hu a ha ((hf u (hAo hu) a ha).mp h') B (hmem hB) hB
    exact ⟨q, hq, (h.avoidsAt hZ (hAo hu) ha hi).mpr h'⟩
  · have ht' := (hZ.testAt h (hAo hu)).mp ht
    refine hR.tests u hu B ?_ ht'
    rcases ht with ⟨v, -, hvu, q, hqv, -, -, -, rfl⟩ | ⟨hL, -⟩
    · exact singleton_mem (TransitiveModel.trans h.mem (h.trans v (h.trans u (hAo hu) v hvu) q hqv))
    exact TransitiveModel.trans hK hL
  · refine (hR.good u hu a ha ((hf u (hAo hu) a ha).mp h') b hb hba hub).imp ?_
      (h.splitsAt hZ (hAo hu) hb hH)
    rintro ⟨v, hv, hvA, c, hc, hvc, he⟩
    have hvo := hA hvA
    exact ⟨v, hv, hvA, c, hc, (hf v hvo c hc).mpr hvc, h.earlierAt hZ (hAo hu) hvo hb hc he⟩

/-- A system of nodes with refinements keeps its properties in extensions without new sequences of
length `ω₁`. -/
theorem RefinedSplittingIn.of_noNewAleph1Sequences {V W : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel W] (hV : RefinedSplittingIn V) (h : NoNewAleph1Sequences V W) :
    RefinedSplittingIn W := by
  obtain ⟨I, hI, R, hR, C, hC, L, hL, hS, hr⟩ := hV
  have hO := aleph1In_mem (M := V)
  have h1 := h.aleph1In_eq
  have hsub := h.subset
  have hself : HasInjectionIn W (aleph1In V) (aleph1In W) := h1 ▸ hasInjectionIn_refl aleph1In_mem
  have hdown {X x : ZFSet.{u}} (hX : X ∈ V) (hXi : HasInjectionIn W X (aleph1In W)) (hx : x ∈ W)
      (hxX : x ⊆ X) : x ∈ V := by
    have h2 : x ∈ powersetIn W X := (mem_powersetIn (hsub hX)).mpr ⟨hx, hxX⟩
    rw [h.powersetIn_eq hX hXi] at h2
    exact ((mem_powersetIn hX).mp h2).1
  have hs : Same V W (aleph1In V) := ⟨hsub, hO, fun a ha b hb ↦ mem_aleph1_trans hb ha,
    fun x hx hxo ↦ hdown hO hself hx hxo⟩
  have hOO := prod_mem hO hO
  have hsq : HasInjectionIn W (ZFSet.prod (aleph1In V) (aleph1In V)) (aleph1In W) :=
    h1 ▸ hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In
  have hag (Z : ZFSet.{u}) (hZ : Z ∈ W) : ∃ Z' ∈ V, Agree (aleph1In V) Z Z' :=
    ⟨Z ∩ ZFSet.prod (aleph1In V) (aleph1In V), hdown hOO hsq (inter_mem hZ (hsub hOO))
      fun z hz ↦ (ZFSet.mem_inter.mp hz).2, fun x hx y hy ↦
        (ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩))).symm⟩
  refine ⟨I, hsub hI, R, hsub hR, C, hsub hC, L, hsub hL, ?_⟩
  rw [h1]
  refine ⟨hs.isSystem hS, fun s _ ρ _ σ _ hρ hσ ↦ ?_, fun Z hZ Y hY i hi hd ↦ ?_,
    fun δ _ hδ γ hγ n hn i _ A hA Z hZ f hf τ _ 𝒦 hK hF hd hbad ↦ ?_⟩
  · have hm {s ρ : ZFSet.{u}} (h : ZFSet.pair s ρ ∈ L) : s ∈ V ∧ ρ ∈ V :=
      of_pair_mem (trans hL h)
    exact hr.stage_unique s (hm hρ).1 ρ (hm hρ).2 σ (hm hσ).2 hρ hσ
  · obtain ⟨Z', hZ', hZZ⟩ := hag Z hZ
    obtain ⟨Y', hY', hYY⟩ := hag Y hY
    have hno {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : n ∈ aleph1In V := omega_subset_aleph1In hn
    obtain ⟨a, ha, h'⟩ := hr.separate Z' hZ' Y' hY' i hi fun n hn ↦
      let ⟨ξ, hξ, h⟩ := hd n hn
      ⟨ξ, hξ, (hZZ.sameAt hYY hi (hno hn) hξ).not.mp h⟩
    exact ⟨a, ha, fun m hm ↦
      let ⟨n, hn, hmn, h⟩ := h' m hm
      ⟨n, hn, hmn, (hs.keepsAt hZZ hYY hi (hno hn) ha).not.mpr h⟩⟩
  · obtain ⟨Z', hZ', hZZ⟩ := hag Z hZ
    obtain ⟨f', hf', hff⟩ := hag f hf
    have hAo := hF.stationary.1
    have hδV : δ ∈ V := hδ.elim (· ▸ hO) (trans hO)
    have ht : τ ∈ V := hd.cut.elim (· ▸ hO) (trans hO)
    have hKV : 𝒦 ∈ V := by
      refine hdown (finSubsetsIn_mem hO) ?_ hK ?_
      · rw [← finSubsetsIn_eq_of_subset hsub hO]
        exact hasInjectionIn_finSubsetsIn (hsub hO) aleph1In_mem isCardinalIn_aleph1In
          omega_subset_aleph1In hself
      · rw [← finSubsetsIn_eq_of_subset hsub hO]
        exact fun L hL ↦ (mem_finSubsetsIn (hsub hO)).mpr ⟨trans hK hL, hd.finite hK hL⟩
    obtain ⟨i', hi', hii⟩ := bit_in (V := V) i
    obtain ⟨A₁, hA₁, K, hK', H, hH, hR⟩ := hr.refine δ hδV hδ γ hγ n hn i' hi' A
      (hs.down A hA hAo) Z' hZ' f' hf' τ ht 𝒦 hKV (hs.isFam hff hZZ hF)
      ((hs.testDataAt hKV).mp hd) fun u hu B hB ht a ha hua ↦ by
        obtain ⟨q, hq, h'⟩ := hbad u hu B (hsub hB) ((hZZ.testAt hs (hAo hu)).mpr ht)
          a ha ((hff u (hAo hu) a ha).mpr hua)
        exact ⟨q, hq, (hs.avoidsAt hZZ (hAo hu) ha hii).mp h'⟩
    exact ⟨A₁, hsub hA₁, K, hsub hK', H, hsub hH, hs.refines hAo hZZ hff hK' hH hii hR⟩

end TopologyByExample.Forcing.EfimovSpace
