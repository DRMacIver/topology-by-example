/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
public import TopologyByExample.Forcing.OneSidedCoding.Copies
public import TopologyByExample.Forcing.UnseparatedSteps.StepFamily
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.OneSidedCoding.WideGood

/-!
# Wide trees preserve rows with at most two elements

Let `e` be a relation on the natural numbers each row of which has one or two elements. Let `N` be a
countable elementary submodel and let `H` be a set which meets every member of `N` that meets all
rows of `e`. Then below each wide tree in `N` there is a wide tree which is generic over `N` and
forces that `H` meets every set in the extension of `N` that meets all rows
(`widePoset_rowPreservingFor`). Indeed, let a tree `T` in `N` and a name in `N` for such a set be
given. For each node of a level, the numbers `i` such that the node is good for the trees which put
`i` into the named set form a set in `N`. It meets all rows, by the result on two open sets, so it
contains an element of `H`. A finite union of trees and a fusion finish the proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel ProperIteration NamedOrder PPointLimit RowHitting FarRelationRows
open PartitionForcing PartitionForcing.Different
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e F H N T U X n s x θ : ZFSet.{u}} {k m : ℕ}

/-- Each row of the relation has one or two elements. -/
def RowsOfTwo (e : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair m i ∈ e ∧
    ZFSet.pair m j ∈ e ∧ ∀ l ∈ ZFSet.omega.{u}, ZFSet.pair m l ∈ e → l = i ∨ l = j

/-- The rows of such a relation are not empty. -/
theorem RowsOfTwo.meetsSet (h : RowsOfTwo e) : MeetsSet e ZFSet.omega :=
  ⟨fun _ h ↦ h, fun m hm ↦ let ⟨i, hi, _, _, hie, _⟩ := h m hm; ⟨i, hi, hie⟩⟩

/-- The number codes of pairs form a relation whose rows have two elements. -/
theorem rowsOfTwo_pairRows {p : ZFSet.{u}} (hp : FarQSetRows.IsCoding p) :
    RowsOfTwo (FarQSetRows.pairRows p) := by
  intro m hm
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat 2 := zfNat_mem_iff (m := 0).mpr (by omega)
  have h1 : zfNat.{u} 1 ∈ zfNat 2 := zfNat_mem_iff.mpr (by omega)
  obtain ⟨i, hi, hpi⟩ := hp.exists_code hm h0
  obtain ⟨j, hj, hpj⟩ := hp.exists_code hm h1
  refine ⟨i, hi, j, hj, Filling.pair_mem_pairSep.mpr ⟨hm, hi, _, h0, hpi⟩,
    Filling.pair_mem_pairSep.mpr ⟨hm, hj, _, h1, hpj⟩, fun l hl h ↦ ?_⟩
  obtain ⟨-, -, c, hc, hpl⟩ := Filling.pair_mem_pairSep.mp h
  have hf := isFunction_of_isFunc hp.1
  rcases mem_zfNat_two_iff.mp hc with rfl | rfl
  exacts [.inl (hf.2 _ _ _ hpl hpi), .inr (hf.2 _ _ _ hpl hpj)]

/-- The wide trees which put an element of `F` into the set named by `X`. -/
private noncomputable def into (V : Set ZFSet.{u}) [TransitiveModel V] (X F : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ∃ c ∈ wideP V, a ⊆ c ∧ ∃ i ∈ F, ZFSet.pair c i ∈ X) (wideP V)

private theorem into_mem (hX : X ∈ V) (hF : F ∈ V) : into V X F ∈ V :=
  have hP := wideP_mem (V := V)
  sep_mem_of_definable (by zfdef) hP

/-- The good nodes for the trees which put `i` into the set named by `X`. -/
private def GoodFor (V : Set ZFSet.{u}) [TransitiveModel V] (X i T k s : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, IsWide V U ∧ U ⊆ T ∧ s ∈ U ∧ (∀ t ∈ U, t ⊆ s ∨ s ⊆ t) ∧
    (∀ t ∈ U, s ⊆ t → HasInjectionIn V k (succs U t)) ∧
    ∃ h ∈ ZFSet.omega.{u}, ∀ t ∈ U, h ⊆ dom t →
      ∃ c ∈ wideP V, cone U t ⊆ c ∧ ZFSet.pair c i ∈ X

private theorem goodFor_iff : GoodFor V X x T (zfNat k) s ↔ Good V (into V X {x}) T k s := by
  have hkV : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  constructor
  · rintro ⟨U, -, hU, h₁, h₂, h₃, h₄, h, hh, h₅⟩
    obtain ⟨h, rfl⟩ := mem_omega_iff.mp hh
    refine ⟨U, h, hU, h₁, h₂, h₃, fun t ht hst ↦ (inj_succs_iff hkV (size_zfNat k) hU ht).mp
      (h₄ t ht hst), fun t ht hl ↦ ?_⟩
    obtain ⟨c, hc, htc, hx⟩ := h₅ t ht ((le_lh (hU.seq ht)).mpr hl)
    exact ZFSet.mem_sep.mpr ⟨mem_wideP.mpr (hU.cone ht), c, hc, htc, x,
      ZFSet.mem_singleton.mpr rfl, hx⟩
  · rintro ⟨U, h, hU, h₁, h₂, h₃, h₄, h₅⟩
    refine ⟨U, hU.mem, hU, h₁, h₂, h₃, fun t ht hst ↦ (inj_succs_iff hkV (size_zfNat k) hU ht).mpr
      (h₄ t ht hst), _, zfNat_mem_omega h, fun t ht hl ↦ ?_⟩
    obtain ⟨-, c, hc, htc, i, hi, hx⟩ := ZFSet.mem_sep.mp (h₅ t ht ((le_lh (hU.seq ht)).mp hl))
    exact ⟨c, hc, htc, ZFSet.mem_singleton.mp hi ▸ hx⟩

omit [TransitiveModel V] in
/-- A larger set of trees has more good nodes. -/
private theorem good_mono {D E : ZFSet.{u}} (h : Good V D T k s) (hDE : D ⊆ E) :
    Good V E T k s := by
  obtain ⟨U, h, hU⟩ := h
  exact ⟨U, h, { hU with hit := fun t ht hl ↦ hDE (hU.hit t ht hl) }⟩

/-- Every node is good for some element of each row with at most two elements. -/
private theorem exists_good (he : RowsOfTwo e) (hX : X ∈ V) (hXt : SetTable (widePoset V) e X)
    (hT : IsWide V T) (hs : s ∈ T) (hk : 1 ≤ k) (hth : ∀ t ∈ T, s ⊆ t → Splits (2 * k) T t)
    (hn : n ∈ ZFSet.omega.{u}) :
    ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair n i ∈ e ∧ Good V (into V X {i}) T k s := by
  obtain ⟨i, hi, j, hj, hie, hje, hij⟩ := he n hn
  have hm {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u}) : into V X {i} ∈ V :=
    into_mem hX (singleton_mem (trans omega_mem hi))
  refine (good_or_good (hm hi) (hm hj) hT hs hk hth fun S hS hST l ↦ ?_).elim
    (⟨i, hi, hie, ·⟩) (⟨j, hj, hje, ·⟩)
  obtain ⟨r, hr, hre, a, -, ha, har⟩ := hXt S (widePoset_mem.mpr hS) n hn
  obtain ⟨haw, -, haS⟩ := widePoset_le.mp ha
  obtain ⟨t, ht, hl, hg⟩ := good_of_mem (D := into V X {r}) haw (fun _ h ↦ hST (haS h))
    (fun b hb hba ↦ ZFSet.mem_sep.mpr ⟨mem_wideP.mpr hb, a, mem_wideP.mpr haw, hba, r,
      ZFSet.mem_singleton.mpr rfl, har⟩) k l
  refine ⟨t, haS ht, hl, ?_⟩
  rcases hij r hr hre with rfl | rfl
  exacts [.inl hg, .inr hg]

/-- For all submodels containing a certain parameter the trees in the submodel can be reduced so
that they put elements of `H` into the named set at a finite level. -/
private theorem exists_reduceCode : ∃ c ∈ V, ∀ θ N, Model V θ N → c ∈ N → wideP V ∈ N →
    ∀ e H, RowsOfTwo e → (∀ W ∈ N, MeetsSet e W → ∃ i ∈ W, i ∈ H) →
    ∀ X ∈ N, X ⊆ ZFSet.prod (wideP V) ZFSet.omega → SetTable (widePoset V) e X →
    ∀ T ∈ N, IsWide V T → ∀ m k, 1 ≤ k → (∀ t ∈ T, m ≤ lh t → Splits (2 * k) T t) →
      ∃ U ∈ N, ∃ h, Reduced V (into V X H) T m k U h := by
  have hω := omega_mem (M := V)
  have hP := wideP_mem (V := V)
  have hprod := powersetIn_mem (prod_mem hP hω)
  obtain ⟨c₀, hc₀, hgood⟩ := code_sections (V := V) (domains := [powersetIn V (ZFSet.prod (wideP V)
    ZFSet.omega), wideP V, ZFSet.omega, full]) hω (by simp [hP, hω, hprod, full_mem])
    (R := fun ν ↦ GoodFor V (ν 1) (ν 0) (ν 2) (ν 3) (ν 4)) (by
      have hw := definable_isWide (V := V)
      have hi := definable_hasInjectionIn (V := V)
      unfold GoodFor
      zfdef [hw, hi, DefTerm.succs (.var _) (.var _), DefTerm.cone (.var _) (.var _)])
  obtain ⟨c₁, hc₁, hinto⟩ := code_sections (V := V) (domains := [powersetIn V (ZFSet.prod (wideP V)
    ZFSet.omega), powersetIn V ZFSet.omega]) hP (by simp [hprod, powersetIn_mem hω])
    (R := fun ν ↦ ∃ c ∈ wideP V, ν 0 ⊆ c ∧ ∃ i ∈ ν 2, ZFSet.pair c i ∈ ν 1) (by zfdef)
  refine ⟨_, pair_mem hc₀ hc₁, fun θ N hm hN hPN e H he hit X hXN hXs hX T hTN hT m k hk hth ↦ ?_⟩
  obtain ⟨n₀, n₁⟩ := hm.unpair hN
  replace hgood := hgood θ N hm n₀
  replace hinto := hinto θ N hm n₁
  have hωN {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega) : i ∈ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩ hi
  have hXV := hm.trans hXN
  have hXp : X ∈ powersetIn V (ZFSet.prod (wideP V) ZFSet.omega) :=
    (mem_powersetIn (prod_mem hP hω)).mpr ⟨hXV, hXs⟩
  -- each node of length `m` is good for an element of `H`
  have hi s (hs : s ∈ T ∧ lh s = m) :
      ∃ i, i ∈ ZFSet.omega.{u} ∧ i ∈ H ∧ Good V (into V X {i}) T k s := by
    obtain ⟨hs, rfl⟩ := hs
    have hW := hgood [X, T, zfNat k, s] (.cons ⟨hXN, hXp⟩ (.cons ⟨hTN, mem_wideP.mpr hT⟩
      (.cons ⟨hωN (zfNat_mem_omega k), zfNat_mem_omega k⟩
        (.cons ⟨node_mem hm hT hTN hs, hT.sub hs⟩ .nil))))
    obtain ⟨i, hi, hiH⟩ := hit _ hW ⟨ZFSet.sep_subset, fun n hn ↦ by
      obtain ⟨i, hi, hie, hg⟩ := exists_good he hXV hX hT hs hk (fun t ht hst ↦
        hth t ht (lh_mono (hT.seq hs) (hT.seq ht) hst)) hn
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, goodFor_iff.mpr hg⟩, hie⟩⟩
    obtain ⟨hi, hg⟩ := ZFSet.mem_sep.mp hi
    exact ⟨i, hi, hiH, goodFor_iff.mp hg⟩
  choose! i hiω hiH hig using hi
  have hfin : {s | s ∈ T ∧ lh s = m}.Finite :=
    (finite_level m).subset fun s hs ↦ ⟨hT.sub hs.1, hs.2⟩
  obtain ⟨F, hF, hFi⟩ := finite_mem (V := V) (hfin.image i) (by
    rintro _ ⟨s, hs, rfl⟩
    exact trans hω (hiω s hs))
  have hFω : F ⊆ ZFSet.omega := fun x hx ↦ by
    obtain ⟨s, hs, rfl⟩ := (hFi x).mp hx
    exact hiω s hs
  have hFN : F ∈ N := hm.finite_mem hPN ((hfin.image i).subset fun x hx ↦ (hFi x).mp hx)
    fun x hx ↦ hωN (hFω hx)
  have hD : into V X F ∈ N := hinto [X, F] (.cons ⟨hXN, hXp⟩
    (.cons ⟨hFN, (mem_powersetIn hω).mpr ⟨hF, hFω⟩⟩ .nil))
  obtain ⟨U, hUN, h, hU⟩ := exists_reduced_model hm hPN hD hTN hT
    (reduced_of_good (m := m) (k := k) (D := into V X F) hT fun s hs hl ↦
      good_mono (hig s ⟨hs, hl⟩) fun a ha ↦ by
        obtain ⟨haP, c, hc, hac, j, hj, hcj⟩ := ZFSet.mem_sep.mp ha
        obtain rfl := ZFSet.mem_singleton.mp hj
        exact ZFSet.mem_sep.mpr ⟨haP, c, hc, hac, _, (hFi _).mpr ⟨s, ⟨hs, hl⟩, rfl⟩, hcj⟩)
  refine ⟨U, hUN, h, { hU with hit := fun t ht hl ↦ ?_ }⟩
  obtain ⟨haP, c, hc, hac, j, hj, hcj⟩ := ZFSet.mem_sep.mp (hU.hit t ht hl)
  obtain ⟨s, hs, rfl⟩ := (hFi j).mp hj
  exact ZFSet.mem_sep.mpr ⟨haP, c, hc, hac, _, hiH s hs, hcj⟩

/-- **Wide trees preserve rows with at most two elements.** -/
theorem widePoset_rowPreservingFor (he : RowsOfTwo e) : RowPreservingFor V (widePoset V) e := by
  by_cases hc : IsCountableIn V (widePoset V).P
  · exact rowPreserving_of_countable hc e
  have hinj := CoherentTree.hasInjectionIn_omega_of_not_finite (widePoset V).P_mem fun hf ↦
    hc (CccPrecaliber.isCountableIn_of_finite (widePoset V).P_mem hf)
  have hP := wideP_mem (V := V)
  have hω := omega_mem (M := V)
  obtain ⟨c₀, hc₀, hred⟩ := exists_reduceCode (V := V)
  obtain ⟨c₁, hc₁, hup⟩ := code_sections (V := V) (domains := [powersetIn V (wideP V),
    wideP V]) hP (by simp [hP, powersetIn_mem hP]) (R := fun ν ↦ ν 0 ∈ ν 1 ∧ ν 2 ⊆ ν 0) (by zfdef)
  refine (rowPreservingOn_of_param hinj (pair_mem hc₀ hc₁)
    fun θ N hm hcN hPN _ heN _ H hH _ hit p hpN hp ↦ ?_).rowPreservingFor
  obtain ⟨n₀, n₁⟩ := hm.unpair hcN
  replace hred := hred θ N hm n₀ hPN e H he hit
  replace hup := hup θ N hm n₁
  have hNV := hm.elem.1
  have hωN := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
  have hprodN := prod_mem_submodel hm hPN hωN
  obtain ⟨ν, hνV, hν⟩ := ((isCountableIn_iff_empty_or_surj hm.elem.1).mp hm.elem.2.1).resolve_left
    fun h ↦ ZFSet.notMem_empty p (h ▸ hpN)
  let G X := X ⊆ ZFSet.prod (wideP V) ZFSet.omega ∧ ∀ r ∈ wideP V, ∀ m ∈ ZFSet.omega.{u},
    ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair m i ∈ e ∧ ∃ a ∈ wideP V, a ⊆ r ∧ ZFSet.pair a i ∈ X
  have hG {X} (h : G X) : SetTable (widePoset V) e X := fun r hr m hm ↦ by
    obtain ⟨i, hi, hie, a, ha, har, hai⟩ := h.2 r hr m hm
    exact ⟨i, hi, hie, a, ha, widePoset_le.mpr ⟨mem_wideP.mp ha, mem_wideP.mp hr, har⟩, hai⟩
  let R := ZFSet.pairSep (fun n a ↦ ∀ X ∈ N, ZFSet.pair n X ∈ ν → G X →
    ∃ c ∈ wideP V, a ⊆ c ∧ ∃ i ∈ H, ZFSet.pair c i ∈ X) ZFSet.omega (wideP V)
  have heV : e ∈ V := hm.trans heN
  have hprod := prod_mem hP hω
  have hR : R ∈ V := pairSep_mem (by unfold G; zfdef) hω hP
  have hRi {n a} : ZFSet.pair n a ∈ R ↔ n ∈ ZFSet.omega ∧ a ∈ wideP V ∧ ∀ X ∈ N,
      ZFSet.pair n X ∈ ν → G X → ∃ c ∈ wideP V, a ⊆ c ∧ ∃ i ∈ H, ZFSet.pair c i ∈ X :=
    Filling.pair_mem_pairSep
  obtain ⟨q, hqp, A, -, hAR, hAN, hA⟩ := exists_model_fusion hm hpN (widePoset_mem.mp hp) hR
    fun n T hTN hT _ m k hk hth ↦ by
      by_cases hex : ∃ X ∈ N, ZFSet.pair (zfNat n) X ∈ ν ∧ G X
      · obtain ⟨X, hXN, hX, hXG⟩ := hex
        obtain ⟨U, hUN, h, hU⟩ := hred X hXN hXG.1 (hG hXG) T hTN hT m k hk hth
        refine ⟨U, hUN, h, { hU with hit := fun t ht hl ↦ mem_sec.mpr (hRi.mpr ?_) }⟩
        obtain ⟨ha, h⟩ := ZFSet.mem_sep.mp (hU.hit t ht hl)
        refine ⟨zfNat_mem_omega n, ha, fun X' _ hX' _ ↦ ?_⟩
        obtain rfl := (isFunction_of_isFunc hν.1).2 _ _ _ hX hX'
        exact h
      · exact ⟨T, hTN, 0, hT, fun _ h ↦ h, fun _ h _ ↦ h, fun t ht h ↦ (hth t ht h).mono (by omega),
          fun t ht _ ↦ mem_sec.mpr (hRi.mpr ⟨zfNat_mem_omega n, mem_wideP.mpr (hT.cone ht),
            fun X hXN hX hXG ↦ (hex ⟨X, hXN, hX, hXG⟩).elim⟩)⟩
  have key {X} (hXN : X ∈ N) (hX : G X) {v} (hv : (widePoset V).Le v q) : ∃ a ∈ N, a ∈ wideP V ∧
      (∃ c ∈ wideP V, a ⊆ c ∧ ∃ i ∈ H, ZFSet.pair c i ∈ X) ∧ (widePoset V).Compat v a := by
    obtain ⟨n, hn, hnX⟩ := hν.2 X hXN
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, ha, hva⟩ := (hA n).2 v hv
    obtain ⟨-, haP, h⟩ := hRi.mp (hAR ha)
    exact ⟨a, hAN _ _ ha, haP, h X hXN hnX hX, hva⟩
  refine ⟨q, hqp, ⟨hqp.mem_left, fun D hDN hDP hD v hv ↦ ?_⟩, fun D hDN hD v hv ↦ ?_⟩
  · obtain ⟨a, haN, ha, ⟨c, -, hac, i, -, hci⟩, w, hw, hwv, hwa⟩ := key
      (prod_mem_submodel hm hDN hωN) ⟨fun z hz ↦ by
        obtain ⟨a, ha, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hDP ha, hi⟩, fun r hr m hm ↦ by
          obtain ⟨i, hi, hie⟩ := he.meetsSet.2 m hm
          obtain ⟨d, hd, hdr⟩ := hD r hr
          exact ⟨i, hi, hie, d, hDP hd, (widePoset_le.mp hdr).2.2,
            ZFSet.pair_mem_prod.mpr ⟨hd, hi⟩⟩⟩ hv
    obtain ⟨d, hdN, hd⟩ := hm.pick (hup [D, a] (.cons ⟨hDN, (mem_powersetIn hP).mpr
      ⟨hm.trans hDN, hDP⟩⟩ (.cons ⟨haN, ha⟩ .nil)))
        ⟨c, ZFSet.mem_sep.mpr ⟨hDP (ZFSet.pair_mem_prod.mp hci).1, (ZFSet.pair_mem_prod.mp hci).1,
          hac⟩⟩
    obtain ⟨hdP, hd, had⟩ := ZFSet.mem_sep.mp hd
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, w, hw, hwv, hwa.trans
      (widePoset_le.mpr ⟨mem_wideP.mp ha, mem_wideP.mp hdP, had⟩)⟩
  · have hD' : ZFSet.sep (· ∈ ZFSet.prod (wideP V) ZFSet.omega) D ∈ N :=
      elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hDN (PureDelta0.mem 0 1)
        [ZFSet.prod (wideP V) ZFSet.omega]
        (by simpa using (show ZFSet.prod (wideP V) _ ∈ N from hprodN)) fun _ _ ↦ Iff.rfl
    obtain ⟨a, -, ha, ⟨c, hc, hac, i, hi, hci⟩, w, hw, hwv, hwa⟩ := key hD'
      ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).2, fun r hr μ hμ ↦ by
        obtain ⟨i, hi, hie, a, ha, har, hai⟩ := hD r hr μ hμ
        exact ⟨i, hi, hie, a, ha, (widePoset_le.mp har).2.2, ZFSet.mem_sep.mpr
          ⟨hai, ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩⟩⟩ hv
    exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, i, hi, (ZFSet.mem_sep.mp hci).1⟩, w, hw, hwv, hwa.trans
      (widePoset_le.mpr ⟨mem_wideP.mp ha, mem_wideP.mp hc, hac⟩)⟩

/-- An isomorphism of the model is a copy map. -/
theorem isCopy_of_copy {R Q : ForcingPoset V} {π : ZFSet.{u}} (h : Copy R Q π) : IsCopy R Q π where
  mem := h.mem
  func := h.func
  onto q hq := by
    obtain ⟨a, ha⟩ := h.surj q hq
    exact ⟨a, (h.mem_P ha).1, apply_eq_of_mem (isFunction_of_isFunc h.func) ha⟩
  le_iff _ ha _ hb := h.le _ _ _ _ (h.pair_apply ha) (h.pair_apply hb)

section Spec

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- The iterands with wide trees preserve rows with at most two elements. -/
theorem supplies_wide_rowPreservingFor (he : RowsOfTwo e) :
    Supplies (wideSpec M hκ ho) fun N Q ↦ RowPreservingFor N.carrier Q e :=
  supplies_niceSpec _ hκ ho fun _ hN ↦ by
    obtain ⟨π, h⟩ := exists_copy (isInjection_nodeCode M) (nodeCode_mem M) hN
    exact (isCopy_of_copy h.symm).rowPreservingFor (widePoset_rowPreservingFor he)

/-- The iterands with wide trees have small conditions. -/
theorem supplies_wide_small :
    Supplies (wideSpec M hκ ho) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
  supplies_niceSpec _ hκ ho fun _ hN x hx ↦ by
    obtain ⟨hxN, h, -⟩ := (mem_code_iff (isInjection_nodeCode M) (nodeCode_mem M) hN).mp hx
    refine subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In hxN omega_small
      fun i hi ↦ ?_
    obtain ⟨s, -, hs⟩ := h i hi
    exact (ZFSet.pair_mem_prod.mp ((isInjection_nodeCode M).1.1 hs)).2

end Spec

/-- The property of making the reals of the ground model meagre passes to copies. -/
theorem passesToCopies_makesMeagre : PassesToCopies.{u} MakesMeagre := by
  intro N R Q π C h H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  have h := h H' hH'
  rw [he] at h
  exact h

end TopologyByExample.Forcing.OneSidedCoding
