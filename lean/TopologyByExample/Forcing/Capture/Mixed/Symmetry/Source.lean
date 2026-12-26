/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.TableDefs
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.TableNames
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

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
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

/-- The names of a `SourceData` exist. -/
theorem exists_sourceData (hP : PowerBase M) : Nonempty (SourceData hP) := by
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  obtain ⟨B, hB⟩ := exists_bAll_name hκ
  have hB' {G} (hG : IsGeneric (fullPrep M) G) {V : Set ZFSet.{u}} [TransitiveModel V]
      {hκV : aleph2In M.carrier ∈ V} (hGp : IsGeneric (prep hκV false)
        ((prodInl (prep hκ false) (tokPoset M.carrier _ hκ)).preimage G)) :
      B.eval hG = anchors hGp :=
    ZFSet.ext fun s ↦ (hB G hG s).trans (mem_anchors_symPrep hκ hG hGp).symm
  obtain ⟨C, hC⟩ := exists_bEven_name hκ ho B
  obtain ⟨f, hf⟩ := exists_goodBook_name hP C fun G hG _ hGp ↦ by rw [hC, hB' hG hGp]
  obtain ⟨tok, ht⟩ := exists_tok_name hκ
  choose hGt hGp d hdκ hdB hdf hdC hdS hdt hsub hprof using fun G hG ↦
    chainDataOfGoodBook hP hG (hf G hG) fun hGp ↦ by rw [hC, hB' hG hGp]
  have hB₁ G hG : (d G hG).B = B.eval hG := (hdB G hG).trans (hB' hG (hGp G hG)).symm
  have ht₁ G hG : (d G hG).tok = tok.eval hG := (hdt G hG).trans (ht G hG).symm
  obtain ⟨tokB, htB⟩ := exists_relabelSet_name tok B fun G hG ↦
    ⟨_, _, ht₁ G hG ▸ (d G hG).tok_bij⟩
  obtain ⟨E, hE⟩ := exists_E_table_name hκ B C f d hdκ hB₁ hdC hdf
  obtain ⟨T, hT⟩ := exists_T_table_name hκ ho tok tokB d hdκ ht₁ fun G hG ↦ by
    rw [ht₁, hB₁, htB]
  exact ⟨⟨B.code, E.code, T.code, E.mem, E.isName, T.mem, T.isName, fun hG ↦ hB _ hG,
    fun {G} hG ↦ ⟨d G hG, hdκ G hG, hB₁ G hG, (hE G hG).symm, (hT G hG).symm, hdt G hG, hdS G hG,
      hsub G hG, hprof G hG⟩⟩⟩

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
