/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.OCAZFC.Iteration
public import TopologyByExample.Forcing.OCAZFC.TreeCode
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Names.Relation

/-!
# A bound in the ground model for the failure of tree codes

Suppose that a set of at most `ℵ₂` reals in a ccc extension is not `σ`-`K₁`-homogeneous, and list
it as `x i` for `i < ω₂`. Each name `r` of the ground model for a tree code then fails to cover
some `x i`. By the countable chain condition the ground model has a function `b` such that the
least such `i` lies below `b r` for every `r`, and one condition in the generic filter forces
this property of `b`.

* `OCABounded`: the property of `b` forced by the condition.
* `exists_bounding_condition`: the names, the function `b` and the condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OCAZFC

open TransitiveModel MillerReflect PartitionForcing

/-- The index set of tree codes. -/
def codeIndex : ZFSet.{u} := ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})

/-- Nice names for tree codes. -/
def ocaNamesT (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} := ocaNames M codeIndex

theorem codeIndex_mem {M : Set ZFSet.{u}} [TransitiveModel M] : codeIndex.{u} ∈ M :=
  prod_mem omega_mem (finSeqs_mem_of_mem omega_mem)

theorem ocaNamesT_mem {M : Set ZFSet.{u}} [TransitiveModel M] : ocaNamesT M ∈ M :=
  ocaNames_mem codeIndex_mem

/-- The `i`-th real of the sequence coded by `EX` is covered by the code `T`. -/
def OCACovAt (EX T i : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs ZFSet.omega.{u}, (∀ p ∈ s, ZFSet.pair i p ∈ EX) →
    ZFSet.pair n s ∈ T

/-- `EX` codes a sequence of `ω₂` reals, `B` is symmetric, and each code named by some `r` which is
homogeneous for `B` fails to cover a real of the sequence with index below `b r`. -/
def OCABounded (M : Set ZFSet.{u}) [TransitiveModel M] (EX B g b : ZFSet.{u}) : Prop :=
  (∀ i ∈ aleph2In M, ∀ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
    ZFSet.pair i (ZFSet.pair n m) ∈ EX ∧
      ∀ m' ∈ ZFSet.omega.{u}, ZFSet.pair i (ZFSet.pair n m') ∈ EX → m' = m) ∧
  (∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ t ∈ finSeqs ZFSet.omega.{u},
    ZFSet.pair s t ∈ B → ZFSet.pair t s ∈ B) ∧
  ∀ r ∈ ocaNamesT M, OCATreeK1 (nameValue codeIndex r g) B →
    ∃ i ∈ aleph2In M, i ∈ apply b r ∧ ¬ OCACovAt EX (nameValue codeIndex r g) i

/-- `OCATreeK1` for the slice of `TT` at `r`, with the parameters displayed. -/
private def K1Raw (w fs TT B r : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∀ s ∈ fs, ∀ t ∈ fs, ZFSet.pair r (ZFSet.pair n s) ∈ TT →
    ZFSet.pair r (ZFSet.pair n t) ∈ TT → ¬ s ⊆ t → ¬ t ⊆ s →
      ¬ ∃ s' ∈ fs, ∃ t' ∈ fs, ZFSet.pair s' t' ∈ B ∧ s' ⊆ s ∧ t' ⊆ t

/-- `OCACovAt` for the slice of `TT` at `r`, with the parameters displayed. -/
private def CovRaw (w fs EX TT r i : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, ∀ s ∈ fs, (∀ p ∈ s, ZFSet.pair i p ∈ EX) → ZFSet.pair r (ZFSet.pair n s) ∈ TT

/-- `OCABounded` as a bounded property of its parameters. -/
private def BoundedRaw (EX B TT κ w fs R b : ZFSet.{u}) : Prop :=
  (∀ i ∈ κ, ∀ n ∈ w, ∃ m ∈ w, ZFSet.pair i (ZFSet.pair n m) ∈ EX ∧
      ∀ m' ∈ w, ZFSet.pair i (ZFSet.pair n m') ∈ EX → m' = m) ∧
  (∀ s ∈ fs, ∀ t ∈ fs, ZFSet.pair s t ∈ B → ZFSet.pair t s ∈ B) ∧
  ∀ r ∈ R, K1Raw w fs TT B r → ∃ i ∈ κ, (∃ y ∈ κ, ZFSet.pair r y ∈ b ∧ i ∈ y) ∧
    ¬ CovRaw w fs EX TT r i

private theorem pd_boundedRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    BoundedRaw (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7)) :=
  -- `0=EX, 1=B, 2=TT, 3=κ, 4=w, 5=fs, 6=R, 7=b`
  ((PureDelta0.ball 3 (PureDelta0.ball 5 (PureDelta0.bex 6 ((pair_pair_mem 2 1 0 3).and
      (PureDelta0.ball 7 ((pair_pair_mem 3 2 0 4).imp (PureDelta0.eq 0 1))))))).and
    ((PureDelta0.ball 5 (PureDelta0.ball 6
      ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 0 1 3)))).and
    (PureDelta0.ball 6 ((PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 8
      ((pair_pair_mem 3 2 1 6).imp ((pair_pair_mem 3 2 0 6).imp
        ((PureDelta0.subset 1 0).not.imp ((PureDelta0.subset 0 1).not.imp
          (PureDelta0.bex 9 (PureDelta0.bex 10 ((PureDelta0.pair_mem 1 0 7).and
            ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2))))).not))))))).imp
      (PureDelta0.bex 4 ((PureDelta0.bex 5
        ((PureDelta0.pair_mem 2 0 10).and (PureDelta0.mem 1 0))).and
        (PureDelta0.bex 6 (PureDelta0.ball 8
          ((PureDelta0.ball 0 (PureDelta0.pair_mem 3 0 5)).imp (pair_pair_mem 3 1 0 6)))).not)))))
  ).of_iff fun _ ↦ Iff.rfl

private theorem k1Raw_iff {TT B r T : ZFSet.{u}} (h : ∀ k, ZFSet.pair r k ∈ TT ↔ k ∈ T) :
    K1Raw ZFSet.omega (finSeqs ZFSet.omega) TT B r ↔ OCATreeK1 T B := by
  simp only [K1Raw, OCATreeK1, h, OCAOpenPair]

private theorem covRaw_iff {EX TT r T i : ZFSet.{u}} (h : ∀ k, ZFSet.pair r k ∈ TT ↔ k ∈ T) :
    CovRaw ZFSet.omega (finSeqs ZFSet.omega) EX TT r i ↔ OCACovAt EX T i := by
  simp only [CovRaw, OCACovAt, h]

private theorem boundedRaw_iff {M : Set ZFSet.{u}} [TransitiveModel M] {EX B TT g b : ZFSet.{u}}
    (h : ∀ r ∈ ocaNamesT M, ∀ k, ZFSet.pair r k ∈ TT ↔ k ∈ nameValue codeIndex r g)
    (hb : ZFSet.IsFunc (ocaNamesT M) (aleph2In M) b) :
    BoundedRaw EX B TT (aleph2In M) ZFSet.omega (finSeqs ZFSet.omega) (ocaNamesT M) b ↔
      OCABounded M EX B g b := by
  refine and_congr Iff.rfl (and_congr Iff.rfl (forall₂_congr fun r hr ↦ ?_))
  refine imp_congr (k1Raw_iff (h r hr)) (exists_congr fun i ↦ and_congr Iff.rfl
    (and_congr ⟨fun ⟨y, _, hy, hi⟩ ↦ ?_, fun hi ↦ ?_⟩ (covRaw_iff (h r hr)).not))
  · exact (pair_mem_iff_eq_apply hb hr).mp hy ▸ hi
  · exact ⟨_, apply_mem_codomain hb hr, (pair_mem_iff_eq_apply hb hr).mpr rfl, hi⟩

section Extension

variable (M : CTM.{u}) {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
  (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- The iteration of length `ω₂` given by `book`. -/
abbrev iter₂ : ForcingPoset M.carrier :=
  fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)

variable {M hBookM hBookFunc} {G : Set ZFSet.{u}}

theorem ocaVal_mem_extend {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {D τ : ZFSet.{u}} (hD : D ∈ M.carrier) (hτ : τ ∈ M.carrier) :
    nameValue D τ (genericSet P G) ∈ (M.extend P hG).carrier :=
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  ocaVal_mem (hs hD) (hs hτ) (genericSet_mem_genericExtension P hG.toIsFilter)

/-- Each subset of `D` in the extension by a stage has a nice name over that stage. -/
theorem exists_ocaNames_stage {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (hαs : α ⊆ aleph2In M.carrier)
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) G) {D Y : ZFSet.{u}}
    (hD : D ∈ M.carrier)
    (hY : Y ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α hα) hG).carrier)
    (hYD : Y ⊆ D) :
    ∃ τ ∈ ocaNames M.carrier D, (∀ k ∈ D, ∀ t ∈ apply τ k, t ∈ fsDomain M.carrier α) ∧
      nameValue D τ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) G) = Y := by
  obtain ⟨τ₀, hτ₀, hN, rfl⟩ := hY
  obtain ⟨τ, hτ, -, hev⟩ := ccc_nice_antichain_map M
    (fsIterPoset M.carrier book hBookM hBookFunc α hα) hD hτ₀ hN
  obtain ⟨hτM, hτf⟩ := (mem_funsIn hD (antichainsIn_mem _)).mp hτ
  have hαM : α ∈ M.carrier := TransitiveModel.trans
    (TransitiveModel.insert_mem aleph2In_mem aleph2In_mem) hα
  have hs : fsDomain M.carrier α ⊆ fsDomain M.carrier (aleph2In M.carrier) := fun _ h ↦
    ((mem_fsDomain_iff_dom_subset hαM aleph2In_mem hαs).mp h).1
  refine ⟨τ, (mem_ocaNames hD).mpr ⟨hτM, fun p hp ↦ ?_, hτf.2⟩, fun k hk t ht ↦ ?_,
    ZFSet.ext fun k ↦ ?_⟩
  · obtain ⟨a, ha, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hτf.1 hp)
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn _).mp hA
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (mem_cntSubsetsIn (fsDomain_mem aleph2In_mem)).mpr
      ⟨hAM, fun _ h ↦ hs (hAnti.1 h), fsIter_hasCCC M hBookM hBookFunc _ hα A hAM hAnti⟩⟩
  · exact ((mem_antichainsIn _).mp (apply_mem_codomain hτf hk)).2.1 ht
  · rw [mem_ocaVal]
    constructor
    · rintro ⟨hk, t, ht, htG⟩
      exact (hev k hk G hG).mpr ⟨t, ht, (mem_genericSet hG.subset).mp htG⟩
    · intro hk
      obtain ⟨t, ht, htG⟩ := (hev k (hYD hk) G hG).mp hk
      exact ⟨hYD hk, t, ht, (mem_genericSet hG.subset).mpr htG⟩

/-- Each subset of `D` in the extension has a nice name. -/
theorem exists_ocaNames (hG : IsGeneric (iter₂ M hBookM hBookFunc) G) {D Y : ZFSet.{u}}
    (hD : D ∈ M.carrier) (hY : Y ∈ (M.extend (iter₂ M hBookM hBookFunc) hG).carrier)
    (hYD : Y ⊆ D) :
    ∃ τ ∈ ocaNames M.carrier D,
      nameValue D τ (genericSet (iter₂ M hBookM hBookFunc) G) = Y :=
  let ⟨τ, hτ, _, h⟩ := exists_ocaNames_stage _ (fun _ h ↦ h) hG hD hY hYD
  ⟨τ, hτ, h⟩

/-- One nice name for the sequence of all sets named by members of `ocaNamesT`. -/
private theorem exists_universalCode (N : Set ZFSet.{u}) [TransitiveModel N] :
    ∃ τ ∈ ocaNames N (ZFSet.prod (ocaNamesT N) codeIndex), ∀ g, ∀ r ∈ ocaNamesT N, ∀ k,
      ZFSet.pair r k ∈ nameValue (ZFSet.prod (ocaNamesT N) codeIndex) τ g ↔
        k ∈ nameValue codeIndex r g := by
  have hR := ocaNamesT_mem (M := N)
  have hc := codeIndex_mem (M := N)
  have hD := prod_mem hR hc
  have hK := cntSubsetsIn_mem (fsDomain_mem (aleph2In_mem (M := N)))
  have hd : Definable2 N (fun x v ↦ ∀ r ∈ ocaNamesT N, ∀ k ∈ codeIndex.{u},
      x = ZFSet.pair r k → ZFSet.pair k v ∈ r) := by zfdef
  obtain ⟨τ, hτ, hτf, hs⟩ := exists_selector_of_definable hD hK hd fun x hx ↦ by
    obtain ⟨r, hr, k, hk, rfl⟩ := ZFSet.mem_prod.mp hx
    have hrf := ((mem_ocaNames hc).mp hr).2
    refine ⟨_, apply_mem_codomain hrf hk, fun r' _ k' _ he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (pair_mem_iff_eq_apply hrf hk).mpr rfl
  refine ⟨τ, (mem_ocaNames hD).mpr ⟨hτ, hτf⟩, fun g r hr k ↦ ?_⟩
  rw [mem_ocaVal, mem_ocaVal, ZFSet.pair_mem_prod, and_iff_right hr]
  refine and_congr_right fun hk ↦ ?_
  rw [(pair_mem_iff_eq_apply ((mem_ocaNames hc).mp hr).2 hk).mp
    (hs _ (ZFSet.pair_mem_prod.mpr ⟨hr, hk⟩) r hr k hk rfl)]

/-- **Names, a ground model bound and a condition forcing it.** -/
theorem exists_bounding_condition (hG : IsGeneric (iter₂ M hBookM hBookFunc) G)
    {xE B : ZFSet.{u}} (hx : xE ∈ (M.extend (iter₂ M hBookM hBookFunc) hG).carrier)
    (hxf : ZFSet.IsFunc (aleph2In M.carrier)
      (omegaFunsIn (M.extend (iter₂ M hBookM hBookFunc) hG).carrier) xE)
    (hB : B ∈ (M.extend (iter₂ M hBookM hBookFunc) hG).carrier)
    (hBs : B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
    (hsymm : OCABasisSymm B)
    (hnot : ¬ OCASigmaK1HomIn (M.extend (iter₂ M hBookM hBookFunc) hG).carrier (ran xE) B) :
    ∃ τ ∈ ocaNamesSeq M.carrier, ∃ τB ∈ ocaNamesB M.carrier, ∃ b ∈ M.carrier,
      ZFSet.IsFunc (ocaNamesT M.carrier) (aleph2In M.carrier) b ∧
      (∀ i ∈ aleph2In M.carrier, ∀ p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
        ZFSet.pair i p ∈ nameValue (ZFSet.prod (aleph2In M.carrier)
          (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τ
          (genericSet (iter₂ M hBookM hBookFunc) G) ↔ p ∈ apply xE i) ∧
      nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τB
        (genericSet (iter₂ M hBookM hBookFunc) G) = B ∧
      ∃ p₁ ∈ G, ∀ K, IsGeneric (iter₂ M hBookM hBookFunc) K → p₁ ∈ K →
        OCABounded M.carrier
          (nameValue (ZFSet.prod (aleph2In M.carrier)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τ
            (genericSet (iter₂ M hBookM hBookFunc) K))
          (nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τB
            (genericSet (iter₂ M hBookM hBookFunc) K))
          (genericSet (iter₂ M hBookM hBookFunc) K) b := by
  let P₂ := iter₂ M hBookM hBookFunc
  let MG := (M.extend P₂ hG).carrier
  let g := genericSet P₂ G
  have hccc : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc _ (ZFSet.mem_insert _ _)
  have hSub : M.carrier ⊆ MG := subset_genericExtension P₂ hG.one_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier := prod_mem hW hW
  have hFS := finSeqs_mem_of_mem hW
  have hR := ocaNamesT_mem (M := M.carrier)
  have hc := codeIndex_mem (M := M.carrier)
  have h2G := hSub h2
  have hRG := hSub hR
  have hWG := hSub hW
  have hWWG := hSub hWW
  have hFSG := hSub hFS
  have hxfun := isFunction_of_isFunc hxf
  have hxreal {i} (hi : i ∈ aleph2In M.carrier) :
      ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} (apply xE i) :=
    (mem_omegaFunsIn.mp (apply_mem_codomain hxf hi)).2
  -- the code of the sequence
  let D₂ := ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hD₂ : D₂ ∈ M.carrier := prod_mem h2 hWW
  have hdE : Definable1 MG (fun z ↦ ∀ i ∈ aleph2In M.carrier,
      ∀ p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, z = ZFSet.pair i p →
        ∃ y ∈ MG, ZFSet.pair i y ∈ xE ∧ p ∈ y) := by zfdef
  let EX := ZFSet.sep (fun z ↦ ∀ i ∈ aleph2In M.carrier,
      ∀ p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, z = ZFSet.pair i p →
        ∃ y ∈ MG, ZFSet.pair i y ∈ xE ∧ p ∈ y) D₂
  have hEX : EX ∈ MG := sep_mem_of_definable hdE (hSub hD₂)
  have hEXiff (i) (hi : i ∈ aleph2In M.carrier) (p)
      (hp : p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :
      ZFSet.pair i p ∈ EX ↔ p ∈ apply xE i := by
    rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hi, hp⟩)]
    constructor
    · intro h
      obtain ⟨y, -, hy, hpy⟩ := h i hi p hp rfl
      exact (pair_mem_iff_eq_apply hxf hi).mp hy ▸ hpy
    · intro h i' _ p' _ he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hy := (pair_mem_iff_eq_apply hxf hi).mpr rfl
      exact ⟨_, oca_snd_mem_of_pair_mem (TransitiveModel.trans hx hy), hy, h⟩
  obtain ⟨τ, hτ, hτv⟩ := exists_ocaNames hG hD₂ hEX ZFSet.sep_subset
  obtain ⟨τB, hτB, hτBv⟩ := exists_ocaNames hG (prod_mem hFS hFS) hB hBs
  obtain ⟨τT, hτT, hTT⟩ := exists_universalCode M.carrier
  have hDT := prod_mem hR hc
  let TT := nameValue (ZFSet.prod (ocaNamesT M.carrier) codeIndex) τT g
  have hTTM : TT ∈ MG := ocaVal_mem_extend hG hDT ((mem_ocaNames hDT).mp hτT).1
  -- the witnesses in the extension and their bound
  have hdw : Definable2 MG (fun r i ↦ K1Raw ZFSet.omega (finSeqs ZFSet.omega) TT B r →
      ¬ CovRaw ZFSet.omega (finSeqs ZFSet.omega) EX TT r i) := by
    unfold K1Raw CovRaw
    zfdef
  obtain ⟨w, hw, hwf, hws⟩ := exists_selector_of_definable hRG h2G hdw fun r hr ↦ by
    by_contra hno
    push Not at hno
    have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier :=
      isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
        (omega_subset_aleph1In (zfNat_mem_omega 0))
    refine hnot (sigmaK1HomIn_of_treeCode (T := nameValue codeIndex r g) (ran_mem hx)
      (fun x hxr ↦ (ZFSet.pair_mem_prod.mp (hxf.1 (mem_ran.mp hxr).choose_spec)).2)
      (ocaVal_mem_extend hG hc ((mem_ocaNames hc).mp hr).1)
      ((k1Raw_iff (hTT g r hr)).mp (hno ∅ h0).1) fun x hxr ↦ ?_)
    obtain ⟨i, hix⟩ := mem_ran.mp hxr
    have hi : i ∈ aleph2In M.carrier := (ZFSet.pair_mem_prod.mp (hxf.1 hix)).1
    obtain rfl := (pair_mem_iff_eq_apply hxf hi).mp hix
    obtain ⟨n, hn, h⟩ := (covRaw_iff (hTT g r hr)).mp (hno i hi).2
    exact ⟨n, hn, fun s hs hsx ↦ h s hs fun p hp ↦
      (hEXiff i hi p ((hxreal hi).1 (hsx hp))).mpr (hsx hp)⟩
  obtain ⟨F, hF, hFf, hFd, hFc, hFw⟩ := ccc_countable_approx M P₂ hccc hG hR h2 hw hwf
  have hdb : Definable2 M.carrier (fun r y ↦ ∀ v ∈ M.carrier, ZFSet.pair r v ∈ F → v ⊆ y) := by
    zfdef
  obtain ⟨b, hb, hbf, hbs⟩ := exists_selector_of_definable hR h2 hdb fun r hr ↦ by
    have hp := pair_apply_mem hFf (hFd.symm ▸ hr)
    obtain ⟨β, hβ, hs⟩ := countablyBounded_of_regular h2 aleph2_regular omega_mem_aleph2 _
      (oca_snd_mem_of_pair_mem (TransitiveModel.trans hF hp)) (hFc r hr).1 (hFc r hr).2
    exact ⟨β, hβ, fun v _ hv ↦ hFf.2 _ _ _ hp hv ▸ hs⟩
  have hbounded : BoundedRaw EX B TT (aleph2In M.carrier) ZFSet.omega (finSeqs ZFSet.omega)
      (ocaNamesT M.carrier) b := by
    refine (boundedRaw_iff (hTT g) hbf).mpr ⟨fun i hi n hn ↦ ?_, fun s _ t _ h ↦ hsymm s t h,
      fun r hr hk ↦ ?_⟩
    · obtain ⟨m, hm, hu⟩ := (hxreal hi).2 n hn
      have hmW := (ZFSet.pair_mem_prod.mp ((hxreal hi).1 hm)).2
      exact ⟨m, hmW, (hEXiff i hi _ (ZFSet.pair_mem_prod.mpr ⟨hn, hmW⟩)).mpr hm,
        fun m' hm' h ↦ hu m' ((hEXiff i hi _ (ZFSet.pair_mem_prod.mpr ⟨hn, hm'⟩)).mp h)⟩
    · have hp := pair_apply_mem hFf (hFd.symm ▸ hr)
      exact ⟨apply w r, apply_mem_codomain hwf hr,
        hbs r hr _ (oca_snd_mem_of_pair_mem (TransitiveModel.trans hF hp)) hp (hFw r hr),
        (covRaw_iff (hTT g r hr)).not.mp (hws r hr ((k1Raw_iff (hTT g r hr)).mpr hk))⟩
  -- a condition forcing it
  have hname {D σ : ZFSet.{u}} (hD : D ∈ M.carrier) (hσ : σ ∈ ocaNames M.carrier D) :
      ∃ ν ∈ M.carrier, IsName P₂.P ν ∧ ∀ K, IsGeneric P₂ K →
        val K ν = nameValue D σ (genericSet P₂ K) := by
    have hσM := ((mem_ocaNames hD).mp hσ).1
    obtain ⟨ν, hν, hn, h⟩ := exists_name_of_relation (Q := P₂) (R := fun k t ↦ t ∈ apply σ k) hD
      (by zfdef)
    refine ⟨ν, hν, hn, fun K hK ↦ ZFSet.ext fun k ↦ (h K hK k).trans ?_⟩
    simp only [mem_ocaVal, mem_genericSet hK.subset, and_comm]
  obtain ⟨σX, hσX, hσXN, hσXv⟩ := hname hD₂ hτ
  obtain ⟨σB, hσB, hσBN, hσBv⟩ := hname (prod_mem hFS hFS) hτB
  obtain ⟨σT, hσT, hσTN, hσTv⟩ := hname hDT hτT
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  let ρ : ℕ → ZFSet.{u} := envOfList [σX, σB, σT, check ∅ (aleph2In M.carrier),
    check ∅ ZFSet.omega.{u}, check ∅ (finSeqs ZFSet.omega.{u}), check ∅ (ocaNamesT M.carrier),
    check ∅ b]
  have hρM : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
    match i with
    | 0 => exact hσX | 1 => exact hσB | 2 => exact hσT | 3 => exact check_mem h0M h2
    | 4 => exact check_mem h0M hW | 5 => exact check_mem h0M hFS | 6 => exact check_mem h0M hR
    | 7 => exact check_mem h0M hb | _ + 8 => exact h0M
  have hρN : ∀ i, IsName P₂.P (ρ i) := fun i ↦ by
    match i with
    | 0 => exact hσXN | 1 => exact hσBN | 2 => exact hσTN
    | 3 => exact isName_check P₂.one_mem_P _ | 4 => exact isName_check P₂.one_mem_P _
    | 5 => exact isName_check P₂.one_mem_P _ | 6 => exact isName_check P₂.one_mem_P _
    | 7 => exact isName_check P₂.one_mem_P _ | _ + 8 => exact isName_empty P₂.P
  have hval (K) (hK : IsGeneric P₂ K) :
      BoundedRaw ((val K ∘ ρ) 0) ((val K ∘ ρ) 1) ((val K ∘ ρ) 2) ((val K ∘ ρ) 3)
        ((val K ∘ ρ) 4) ((val K ∘ ρ) 5) ((val K ∘ ρ) 6) ((val K ∘ ρ) 7) ↔
      BoundedRaw (nameValue D₂ τ (genericSet P₂ K)) (nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u})
        (finSeqs ZFSet.omega.{u})) τB (genericSet P₂ K))
        (nameValue (ZFSet.prod (ocaNamesT M.carrier) codeIndex) τT (genericSet P₂ K))
        (aleph2In M.carrier) ZFSet.omega (finSeqs ZFSet.omega) (ocaNamesT M.carrier) b := by
    have h0K : (∅ : ZFSet.{u}) ∈ K := hK.one_mem
    have e0 : (val K ∘ ρ) 0 = nameValue D₂ τ (genericSet P₂ K) := hσXv K hK
    have e1 : (val K ∘ ρ) 1 = nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u})
        (finSeqs ZFSet.omega.{u})) τB (genericSet P₂ K) := hσBv K hK
    have e2 : (val K ∘ ρ) 2 = nameValue (ZFSet.prod (ocaNamesT M.carrier) codeIndex) τT
        (genericSet P₂ K) := hσTv K hK
    have e3 : (val K ∘ ρ) 3 = aleph2In M.carrier := val_check h0K _
    have e4 : (val K ∘ ρ) 4 = ZFSet.omega.{u} := val_check h0K _
    have e5 : (val K ∘ ρ) 5 = finSeqs ZFSet.omega.{u} := val_check h0K _
    have e6 : (val K ∘ ρ) 6 = ocaNamesT M.carrier := val_check h0K _
    have e7 : (val K ∘ ρ) 7 = b := val_check h0K _
    rw [e0, e1, e2, e3, e4, e5, e6, e7]
  obtain ⟨p₁, hp₁, hforce⟩ := PureFormula.exists_forcing pd_boundedRaw.toPureFormula M P₂ hG hρM
    hρN ((hval G hG).mpr (by rw [hτv, hτBv]; exact hbounded))
  refine ⟨τ, hτ, τB, hτB, b, hb, hbf, fun i hi p hp ↦ ?_, hτBv, p₁, hp₁, fun K hK hpK ↦ ?_⟩
  · change _ ∈ nameValue D₂ τ _ ↔ _
    rw [hτv]; exact hEXiff i hi p hp
  · exact (boundedRaw_iff (hTT _) hbf).mp ((hval K hK).mp (hforce K hK hpK))

end Extension

end TopologyByExample.Forcing.OCAZFC
