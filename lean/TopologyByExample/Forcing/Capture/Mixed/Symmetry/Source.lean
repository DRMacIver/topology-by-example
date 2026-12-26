/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.TableDefs
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Invariance

/-!
# The iterations as names over the preparation

Let `M` satisfy the hypotheses `PowerBase M`, and let `R = fullPrep M` be the preparation of
length `ω₂`. In the extension by an `R`-generic filter there are a book for the iteration of the
reals and a table of tokens. We collect the names which determine them.

* `ChainAt`: the iterations over the extension by one generic filter.
* `SourceData`, `exists_sourceData`: names in `M` for the system of assignments and for the
  tables of horizontal and pattern orders, valid for every generic filter.
* `SourceData.toSource`: the resulting `Source`, with `SourceData.guided` and
  `SourceData.recipe_eq`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal
open CaptureStages CaptureIteration CaptureIteration.Plan CaptureMixed CaptureJoint

variable {M : CTM.{u}}

/-- Build a `ChainData` from a `GoodBookIn` witness and a `symPrep` generic. -/
theorem chainDataOfGoodBook (hP : PowerBase M)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fullPrep M) G)
    {f B_e : ZFSet.{u}}
    (hgb : GoodBookIn (M.extend (fullPrep M) hG).carrier
      f B_e (aleph2In M.carrier))
    (hBe_eq : ∀ {hκt : aleph2In M.carrier ∈
        (M.extend (tokPoset M.carrier (aleph2In M.carrier) aleph2In_mem)
          (split_symPrep_generic hG).2.1).carrier}
        (hGp : IsGeneric (prep hκt false)
          ((prodInl (prep (aleph2In_mem (M := M.carrier)) false)
            (tokPoset M.carrier (aleph2In M.carrier) aleph2In_mem)).preimage G)),
      B_e = Bij.relabelSet (Bij.inv (evenBijGraph (aleph2In M.carrier)))
        (restrictFamily (anchors hGp) (evenSet (aleph2In M.carrier)))) :
    let κ := aleph2In M.carrier
    let G_tok := (prodInr (prep (aleph2In_mem (M := M.carrier)) false)
      (tokPoset M.carrier κ aleph2In_mem)).preimage G
    let G_prep := (prodInl (prep (aleph2In_mem (M := M.carrier)) false)
      (tokPoset M.carrier κ aleph2In_mem)).preimage G
    ∃ (hGt : IsGeneric (tokPoset M.carrier κ aleph2In_mem) G_tok)
      (hGp : IsGeneric (prep (V := (M.extend _ hGt).carrier)
        (subset_genericExtension _ hGt.one_mem aleph2In_mem) false) G_prep)
      (d : ChainData (M.extend _ hG)),
      d.κ = κ ∧ d.B = anchors hGp ∧ d.f = f ∧ d.C.B = B_e ∧
      d.tokSet = tokSetOf M.carrier κ G_tok ∧ d.tok = tokGraph M.carrier κ G_tok ∧
      d.tokSet ⊆ powersetIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier) ∧
      ∀ H_real, ∀ hHr : IsGeneric (d.realIter (ZFSet.mem_insert d.κ d.κ)).poset H_real,
        HorProfile ((M.extend _ hG).extend _ hHr).carrier := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hκ_lim : IsLimitOrdinal κ := isLimitOrdinal_aleph2In
  let R := symPrep M.carrier κ hκ
  let W := (M.extend R hG).carrier
  let : TransitiveModel W := (M.extend R hG).model
  obtain ⟨hGt, hGp, hcarrier, -, hS_ccc⟩ := factor_symPrep_tok_first hP hG
  have hgb' := hgb
  obtain ⟨-, -, -, S_e, ho_e, I_e, -⟩ := hgb'
  let C_e : Plan W false := ⟨κ, B_e, S_e, ho_e⟩
  have hBe_val : C_e.B = Bij.relabelSet (Bij.inv (evenBijGraph κ))
      (restrictFamily (anchors hGp) (evenSet κ)) := hBe_eq hGp
  let d := chainDataOfBook hκ hκ_lim hG hGt hGp hcarrier hS_ccc C_e rfl hBe_val I_e
  have hκδ : d.κ ∈ d.δ := ZFSet.mem_insert d.κ d.κ
  have hI_ccc : HasCCC W I_e.poset := by
    have h1 := hor_left_ccc (d.hor_ccc hκδ)
    have h2 : (d.realIter hκδ).poset = I_e.poset := by congr 1
    rwa [← h2]
  have h1_p : aleph1In W = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M R (symPrep_closed hκ) hG
  have hsub_t : M.carrier ⊆ (M.extend _ hGt).carrier := subset_genericExtension _ hGt.one_mem
  have hsub_p : (M.extend _ hGt).carrier ⊆ ((M.extend _ hGt).extend _ hGp).carrier :=
    subset_genericExtension _ hGp.one_mem
  have htok_sub : d.tokSet ⊆ powersetIn W (aleph1In W) := fun t ht ↦ by
    have h1 := tokSetOf_subset_powerset hκ hGt ht
    obtain ⟨htm, hts⟩ := (mem_powersetIn aleph1In_mem).mp h1
    have htW : t ∈ W := by
      change t ∈ (M.extend (symPrep M.carrier κ hκ) hG).carrier
      rw [← hcarrier]; exact hsub_p htm
    have h1_t : aleph1In (M.extend _ hGt).carrier = aleph1In M.carrier :=
      countablyClosed_aleph1In_eq M _ (addOmega1Poset_isCountablyClosed hκ) hGt
    rw [h1_p]
    exact (mem_powersetIn (M := W) (subset_genericExtension R hG.one_mem aleph1In_mem)).mpr
      ⟨htW, h1_t ▸ hts⟩
  refine ⟨hGt, hGp, d, rfl, rfl, rfl, rfl, rfl, rfl, htok_sub, fun H hH ↦ ?_⟩
  have key : ∀ P, P = I_e.poset → ∀ hH : IsGeneric P H,
      HorProfile ((M.extend R hG).extend P hH).carrier := by
    rintro _ rfl hH
    exact horProfile_of_goodBookIn hgb I_e hI_ccc hH
  exact key _ (by congr 1) hH

/-- The iterations below a generic filter `G` for the preparation, together with the values of
the names `B`, `E` and `T` from which they are read off. -/
structure ChainAt {G : Set ZFSet.{u}} (hG : IsGeneric (fullPrep M) G) (B E T : ZFSet.{u}) where
  /-- The iterations and the tokens. -/
  data : ChainData (M.extend _ hG)
  /-- The length is `ω₂`. -/
  length : data.κ = aleph2In M.carrier
  /-- The generic system of assignments. -/
  base : data.B = val G B
  /-- The table of horizontal orders. -/
  horizontal : data.E_table = val G E
  /-- The table of pattern orders. -/
  patterns : data.T_table = val G T
  /-- The enumeration of the tokens is given by the second coordinate of `G`. -/
  tok : data.tok = tokGraph M.carrier (aleph2In M.carrier)
    ((prodInr (prep aleph2In_mem false) (tokPoset M.carrier _ aleph2In_mem)).preimage G)
  /-- The set of tokens. -/
  tokSet : data.tokSet = tokSetOf M.carrier (aleph2In M.carrier)
    ((prodInr (prep aleph2In_mem false) (tokPoset M.carrier _ aleph2In_mem)).preimage G)
  /-- The tokens are subsets of `ω₁`. -/
  tokens : data.tokSet ⊆ powersetIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier)
  /-- The extension by the iteration of the reals has the horizontal profile. -/
  profile : ∀ H, ∀ hH : IsGeneric (data.realIter (ZFSet.mem_insert data.κ data.κ)).poset H,
    HorProfile ((M.extend _ hG).extend _ hH).carrier

/-- Names in the ground model which determine the iterations over every extension by the
preparation. -/
structure SourceData (hP : PowerBase M) where
  /-- The name for the generic system of assignments. -/
  B_all : ZFSet.{u}
  /-- The name for the table of horizontal orders. -/
  E_name : ZFSet.{u}
  /-- The name for the table of pattern orders. -/
  T_name : ZFSet.{u}
  /-- `E_name` is internal. -/
  E_mem : E_name ∈ M.carrier
  /-- `E_name` is a name. -/
  E_isName : IsName (fullPrep M).P E_name
  /-- `T_name` is internal. -/
  T_mem : T_name ∈ M.carrier
  /-- `T_name` is a name. -/
  T_isName : IsName (fullPrep M).P T_name
  /-- `B_all` names the union of the first coordinates of the generic filter. -/
  B_all_iff : ∀ {G} (_hG : IsGeneric (fullPrep M) G)
    (s : ZFSet.{u}), s ∈ val G B_all ↔ ∃ a q, ZFSet.pair a q ∈ G ∧ s ∈ a
  /-- The iterations over the extension by `G`. -/
  chain : ∀ {G} (hG : IsGeneric (fullPrep M) G), ChainAt hG B_all E_name T_name

attribute [nolint defsWithUnderscore] SourceData.B_all SourceData.E_name SourceData.T_name

/-- Existence of a `SourceData` bundle over any `PowerBase M`. -/
theorem exists_sourceData (hP : PowerBase M) : Nonempty (SourceData hP) := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hκ_lim : IsLimitOrdinal κ := isLimitOrdinal_aleph2In
  let R := symPrep M.carrier κ hκ
  obtain ⟨B_all, hBam, hBan, hBa⟩ := exists_bAll_name hκ
  obtain ⟨B_e, hBem, hBen, hBe⟩ := exists_bEven_name hκ hκ_lim
  obtain ⟨f_name, hfm, hfn, hgb⟩ := exists_goodBook_name hP hBem hBen hBe
  obtain ⟨PI, hPIm, hPIn, LI, hLIm, hLIn, hPIL⟩ := exists_iterPoset_names hP hBem hBen hfm hfn hgb
  obtain ⟨tok, htnm, htnn, htok⟩ := exists_tok_name hκ
  obtain ⟨tokSet, htsm, htsn, hts⟩ := exists_tokSet_name hκ htnm htnn htok
  obtain ⟨tokB, htbnm, htbnn, htb⟩ := exists_tokB_name hκ htnm htnn htsm htsn htok hts
  have hbuild (G : Set ZFSet.{u}) (hG : IsGeneric R G) :
      ∃ d : ChainData (M.extend R hG),
        d.κ = κ ∧ d.B = val G B_all ∧ d.C.B = val G B_e ∧ d.f = val G f_name ∧
        d.I.poset.P = val G PI ∧ d.I.poset.le = val G LI ∧
        d.tok = val G tok ∧ d.tokSet = val G tokSet ∧
        Bij.relabelSet d.tok d.B = val G tokB ∧
        d.tok = tokGraph M.carrier κ
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) ∧
        d.tokSet = tokSetOf M.carrier κ
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) ∧
        d.tokSet ⊆ powersetIn (M.extend R hG).carrier (aleph1In (M.extend R hG).carrier) ∧
        ∀ H_real, ∀ hHr : IsGeneric (d.realIter (ZFSet.mem_insert d.κ d.κ)).poset H_real,
          HorProfile ((M.extend R hG).extend _ hHr).carrier := by
    obtain ⟨hGt, hGp, d, hdκ, hdB, hdf, hdCB, hdts, hdt, htsub, hprof⟩ :=
      chainDataOfGoodBook hP hG (hgb G hG) (fun hGp ↦ hBe G hG hGp)
    have hBa_eq : d.B = val G B_all := by
      ext s; rw [hdB, hBa G hG s]
      change s ∈ (genericSet _ _).sUnion ↔ _
      rw [ZFSet.mem_sUnion]
      obtain ⟨-, -, hsp⟩ := split_symPrep_generic hG
      constructor
      · rintro ⟨a, ha, hsa⟩
        exact ⟨a, (tokPoset M.carrier κ hκ).one,
          (hsp a _).mpr ⟨(mem_genericSet hGp.subset).mp ha, hGt.one_mem⟩, hsa⟩
      · rintro ⟨a, q, hpG, hsa⟩
        exact ⟨a, (mem_genericSet hGp.subset).mpr ((hsp a q).mp hpG).1, hsa⟩
    have hBsep_eq : d.B = ZFSet.sep (fun s ↦ ∃ a q, ZFSet.pair a q ∈ G ∧ s ∈ a)
        (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (genericSet R G)))) := by
      rw [hBa_eq]; ext s; rw [hBa G hG s, ZFSet.mem_sep]
      refine ⟨fun ⟨a, q, hpG, hsa⟩ ↦ ⟨?_, a, q, hpG, hsa⟩, And.right⟩
      exact ZFSet.mem_sUnion.mpr ⟨a, ZFSet.mem_sUnion.mpr ⟨{a},
        ZFSet.mem_sUnion.mpr ⟨ZFSet.pair a q, (mem_genericSet hG.subset).mpr hpG,
          ZFSet.mem_insert _ _⟩, ZFSet.mem_singleton.mpr rfl⟩, hsa⟩
    have hPIL_d : d.I.poset.P = val G PI ∧ d.I.poset.le = val G LI := by
      have hh : ∀ (C : Plan (M.extend R hG).carrier false) {κ' Be' f' : ZFSet.{u}}
          (h1 : C.κ = κ') (h2 : C.B = Be') (I : C.Iter f' κ')
          (h1k : κ' = κ) (hf' : f' = val G f_name) (hBe' : Be' = val G B_e),
          I.poset.P = val G PI ∧ I.poset.le = val G LI := by
        intro C κ' Be' f' h1 h2 I h1k hf' hBe'
        cases C with | mk cκ cB cS cho =>
        subst h1; subst h2; subst h1k; subst hf'; subst hBe'
        exact ⟨(hPIL G hG I).1.symm, (hPIL G hG I).2.symm⟩
      exact hh d.C d.C_len rfl d.I hdκ hdf hdCB
    exact ⟨d, hdκ, hBa_eq, hdCB, hdf, hPIL_d.1, hPIL_d.2,
      hdt.trans (htok G hG).symm, hdts.trans (hts G hG).symm,
      by rw [hdt, hBsep_eq, ← htb G hG], hdt, hdts, htsub, hprof⟩
  obtain ⟨E_name, hEm, hEn, hE⟩ := exists_E_table_name hκ hκ_lim hPIm hPIn hLIm hLIn hBam hBan
    (fun G hG ↦ let ⟨d, hdκ, hdB, _, _, hdP, hdL, _⟩ := hbuild G hG
      ⟨d, hdκ, hdB, hdP, hdL⟩)
  obtain ⟨T_name, hTm, hTn, hT⟩ := exists_T_table_name hκ hκ_lim htnm htnn htsm htsn htbnm htbnn
    (fun G hG ↦ let ⟨d, hdκ, _, _, _, _, _, hdt, hdts, hdtb, _⟩ := hbuild G hG
      ⟨d, hdκ, hdt, hdts, hdtb⟩)
  refine ⟨⟨B_all, E_name, T_name, hEm, hEn, hTm, hTn, fun hG s ↦ hBa _ hG s,
    fun {G} hG ↦ Classical.choice ?_⟩⟩
  obtain ⟨d, hdκ, hdB, -, -, hdP, hdL, hdt, hdts, hdtb, hdt', hdts', htsub, hprof⟩ := hbuild G hG
  exact ⟨⟨d, hdκ, hdB, (hE G hG d hdκ hdB hdP hdL).symm,
    (hT G hG d hdκ hdt hdts hdtb).symm, hdt', hdts', htsub, hprof⟩⟩

/-- The canonical `ChainData` chosen from `sd` at generic `G`. -/
def SourceData.chainAt {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}} (hg : IsGeneric (fullPrep M) G) :
    ChainData (M.extend _ hg) :=
  (sd.chain hg).data

/-- The `CaptureSymmetry.Source` built from a `SourceData` bundle. -/
def SourceData.toSource {hP : PowerBase M} (sd : SourceData hP) :
    Source M (fullPrep M) where
  cc := symPrep_cc hP.ch aleph2In_mem
  first hg := countablyClosed_aleph1In_eq M _ (symPrep_closed aleph2In_mem) hg
  second hg := aleph2CC_and_countablyClosed_preserves_alephNat M _
    (symPrep_closed aleph2In_mem) (symPrep_cc hP.ch aleph2In_mem) hg 2
  layout hg := (sd.chainAt hg).toLayout
  last hg := by
    change aleph2In M.carrier ∈ insert (sd.chain hg).data.κ (sd.chain hg).data.κ
    rw [(sd.chain hg).length]; exact ZFSet.mem_insert _ _
  horizontal := ⟨sd.E_name, ⟨sd.E_mem, sd.E_isName⟩, fun _ hg ↦
    (sd.chain hg).horizontal.symm⟩
  patterns := ⟨sd.T_name, ⟨sd.T_mem, sd.T_isName⟩, fun _ hg ↦
    (sd.chain hg).patterns.symm⟩
  real hg i hi hiδ p hp :=
    simple_hor_cond (sd.chainAt hg)
      (by
        change i ∈ alephNatIn (M.extend _ hg).carrier 2
        rwa [aleph2CC_and_countablyClosed_preserves_alephNat M _
          (symPrep_closed aleph2In_mem) (symPrep_cc hP.ch aleph2In_mem) hg 2]) hiδ hp
  pattern hg i _ hiδ p hp :=
    simple_pat_cond_of_tok (sd.chainAt hg) (sd.chain hg).tokens hiδ hp

/-- Every cut layout of `sd.toSource` is `Guided`. -/
theorem SourceData.guided {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}} (hg : IsGeneric (fullPrep M) G) :
    ∃ X, (sd.toSource.layout hg).Guided X :=
  (sd.chainAt hg).guided

/-- Every cut layout of `sd.toSource` uses the simultaneous marking recipe `markAll`. -/
theorem SourceData.recipe_eq {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}} (hg : IsGeneric (fullPrep M) G) :
    (sd.toSource.layout hg).recipe = markAll := rfl

end TopologyByExample.Forcing.CaptureSymmetry
