/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OCAZFC.Books
public import TopologyByExample.Forcing.OCAZFC.CliqueRule
import TopologyByExample.Forcing.OpenColouring.CliqueOrder
import TopologyByExample.Forcing.QSetIteration.Hit

/-!
# The iteration for given lists of names

A finite support iteration of length `ω₂` uses, at a stage of tag `0`, a listed name for a preorder.
At a stage of tag `1` a condition `p₁`, a name for a sequence of `ω₁` reals and a name for a basis
are listed, and the iteration uses an order which answers their values. Suppose that in each
extension by a generic filter for the stage which contains `p₁` these reals are not a countable
union of sets without pairs of the first colour. Then there is an order which adds an uncountable
set of reals whose pairs all have the first colour, by `CH` in this extension. Hence the order used
by the iteration adds such a set as well.

* `exists_iteration`: the iteration, with these two properties.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OCAZFC

open TransitiveModel

/-- Restricting a generic filter to an initial segment does not affect names supported
on that segment. -/
theorem nameValue_res {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    {α D τ : ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    (hα : α ∈ aleph2In M.carrier) (h : ∀ k ∈ D, ∀ t ∈ apply τ k, t ∈ fsDomain M.carrier α) :
    nameValue D τ (genericSet (B.poset (B.index_lt hα)) (B.res G α)) =
      nameValue D τ (genericSet (B.poset B.index_top) G) := by
  have hK := B.res_generic B.index_top (B.index_lt hα) (B.subset_of_mem B.index_top hα) hG
  refine ZFSet.ext fun k ↦ mem_ocaVal.trans (Iff.trans ?_ mem_ocaVal.symm)
  refine and_congr_right fun hk ↦ exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
  rw [mem_genericSet hK.subset, mem_genericSet hG.subset]
  exact ⟨And.left, fun h' ↦ ⟨h', h k hk t ht⟩⟩

/-- The coloured pairs of indices are those of distinct reals which form a pair of the first
colour. -/
theorem sectionPair_iff {N : Set ZFSet.{u}} [TransitiveModel N]
    {EX EB x O W ξ η : ZFSet.{u}} (hW : ∀ y ∈ W, ZFSet.IsFunc ZFSet.omega ZFSet.omega y)
    (hEX : EX ⊆ ZFSet.prod O (ZFSet.prod ZFSet.omega ZFSet.omega))
    (hEB : EB ⊆ ZFSet.prod (finSeqs ZFSet.omega) (finSeqs ZFSet.omega)) (hx : ZFSet.IsFunc O W x)
    (h : ∀ a ∈ O, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply x a) (hξ : ξ ∈ O) (hη : η ∈ O) :
    SectionPair N EX EB ξ η ↔
      apply x ξ ≠ apply x η ∧ OCAOpenPair EB (apply x ξ) (apply x η) := by
  have hs {a p : ZFSet.{u}} (ha : a ∈ O) : ZFSet.pair a p ∈ EX ↔ p ∈ apply x a := by
    refine ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
    · obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hEX hp)).2
      exact (h a ha n hn m hm).mp hp
    · obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp ((hW _ (apply_mem_codomain hx ha)).1 hp)
      exact (h a ha n hn m hm).mpr hp
  have hF := finSeqs_mem_of_mem (omega_mem (M := N))
  simp only [SectionPair, hs hξ, hs hη]
  refine and_congr ⟨fun ⟨p, _, hp⟩ he ↦ hp (he ▸ Iff.rfl), fun hne ↦ ?_⟩
    ⟨fun ⟨s, _, t, _, hst, h1, h2⟩ ↦ ?_, fun ⟨s, hs, t, ht, h'⟩ ↦
      ⟨s, trans hF hs, t, trans hF ht, h'⟩⟩
  · by_contra! hno
    refine hne (ZFSet.ext fun p ↦ ?_)
    have hm {a : ZFSet.{u}} (ha : a ∈ O) (hp : p ∈ apply x a) : p ∈ N :=
      trans (prod_mem omega_mem omega_mem) ((hW _ (apply_mem_codomain hx ha)).1 hp)
    exact ⟨fun hp ↦ (hno p (hm hξ hp)).mp hp, fun hp ↦ (hno p (hm hη hp)).mpr hp⟩
  · obtain ⟨hs', ht'⟩ := ZFSet.pair_mem_prod.mp (hEB hst)
    exact ⟨s, hs', t, ht', hst, h1, h2⟩

/-- Represent a subfamily of the sections by distinct indices, retaining the edges. -/
theorem exists_section_codes {N : Set ZFSet.{u}} [TransitiveModel N]
    {EX EB x Y : ZFSet.{u}} (hY : Y ∈ N) (hs : Y ⊆ ran x)
    (hEX : EX ⊆ ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega))
    (hEB : EB ⊆ ZFSet.prod (finSeqs ZFSet.omega) (finSeqs ZFSet.omega)) (hx : x ∈ N)
    (hxf : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) x)
    (h : ∀ a ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply x a)
    : ∃ idx ∈ N, IsInjection Y (aleph1In N) idx ∧
      ∀ y ∈ Y, ∀ z ∈ Y, y ≠ z → OCAOpenPair EB y z →
        ZFSet.pair (apply idx y) (apply idx z) ∈ colouredPairs N (aleph1In N) EX EB := by
  have h1 := aleph1In_mem (M := N)
  have hxi := isFunction_of_isFunc hxf
  obtain ⟨idx, hi, hif, his⟩ := exists_selector_of_definable hY h1
    (P := fun y ξ ↦ ZFSet.pair ξ y ∈ x) (by zfdef) fun y hy ↦ by
      obtain ⟨ξ, hξ⟩ := mem_ran.mp (hs hy)
      exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hxf.1 hξ)).1, hξ⟩
  have hiv {y : ZFSet.{u}} (hy : y ∈ Y) : apply x (apply idx y) = y :=
    apply_eq_of_mem hxi (his y hy)
  have hii : IsInjection Y (aleph1In N) idx := by
    refine ⟨hif, fun y hy z hz ξ _ hyξ hzξ ↦ ?_⟩
    rw [← hiv hy, ← hiv hz, apply_eq_of_mem (isFunction_of_isFunc hif) hyξ,
      apply_eq_of_mem (isFunction_of_isFunc hif) hzξ]
  refine ⟨idx, hi, hii, fun y hy z hz hne hyz ↦ ?_⟩
  have h5 := apply_mem_codomain hif hy
  have h6 := apply_mem_codomain hif hz
  refine mem_colouredPairs.mpr ⟨h5, h6, (sectionPair_iff
    (fun y hy ↦ (mem_omegaFunsIn.mp hy).2) hEX hEB hxf h h5 h6).mpr ?_⟩
  rw [hiv hy, hiv hz]
  exact ⟨hne, hyz⟩

/-- Under `CH`, if the sections of `EX` are not a countable union of sets without pairs of the first
colour, then each order which answers `EX` and `EB` has a clique map. -/
private theorem IsAnswer.exists_cliqueMap_of_not {N : Set ZFSet.{u}} [TransitiveModel N]
    (hCH : CHIn N) {EX EB x R : ZFSet.{u}} (hR : IsAnswer N (aleph1In N) EX EB R)
    (hEX : EX ⊆ ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega))
    (hEB : EB ⊆ ZFSet.prod (finSeqs ZFSet.omega) (finSeqs ZFSet.omega)) (hB : EB ∈ N) (hx : x ∈ N)
    (hxf : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) x)
    (h : ∀ a ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply x a)
    (hsymm : OCABasisSymm EB) (hnot : ¬ OCASigmaK1HomIn N (ran x) EB) :
    ∃ e ∈ N, IsCliqueMap (aleph1In N) (colouredPairs N (aleph1In N) EX EB) R e := by
  have hX := ran_mem hx
  obtain ⟨idx, hi, hii, hc⟩ := exists_section_codes hX (fun _ hy ↦ hy) hEX hEB hx hxf h
  obtain ⟨R', hR', h2, h3, h4⟩ := exists_isCccOrder_cliqueMap hCH hX hB
    (A := colouredPairs N (aleph1In N) EX EB) (ran_subset_of_isFunc hxf) hi hii hsymm hnot hc
  exact hR.exists_cliqueMap ⟨R', hR', h2, h3, h4⟩

/-- An uncountable set of indices with coloured pairs gives an uncountable set of reals. -/
theorem exists_homogeneous {N : Set ZFSet.{u}} [TransitiveModel N]
    {O W B x J : ZFSet.{u}} (hx : x ∈ N) (hxf : ZFSet.IsFunc O W x) (hJ : J ∈ N) (hJO : J ⊆ O)
    (hJu : ¬ IsCountableIn N J) (hJB : ∀ ξ ∈ J, ∀ η ∈ J, ξ ≠ η →
      apply x ξ ≠ apply x η ∧ OCAOpenPair B (apply x ξ) (apply x η)) :
    ∃ H ∈ N, H ⊆ ran x ∧ ¬ IsCountableIn N H ∧
      ∀ y ∈ H, ∀ z ∈ H, y ≠ z → OCAOpenPair B y z := by
  have hxi := isFunction_of_isFunc hxf
  have hp {ξ : ZFSet.{u}} (hξ : ξ ∈ J) : ZFSet.pair ξ (apply x ξ) ∈ x :=
    pair_apply_mem hxi ((dom_eq_of_isFunc hxf).symm ▸ hJO hξ)
  have hH : ZFSet.sep (fun y ↦ ∃ ξ ∈ J, ZFSet.pair ξ y ∈ x) (ran x) ∈ N :=
    sep_mem_of_definable (by zfdef) (ran_mem hx)
  refine ⟨_, hH, ZFSet.sep_subset, fun hc ↦ hJu ?_, fun y hy z hz hne ↦ ?_⟩
  · refine SouslinPair.countable_of_relation hJ hH hc (R := fun ξ y ↦ ZFSet.pair ξ y ∈ x)
      (by zfdef) (fun ξ hξ ↦ ⟨_, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ξ, hp hξ⟩, ξ, hξ, hp hξ⟩, hp hξ⟩)
        fun ξ hξ η hη y _ h1 h2 ↦ ?_
    by_contra hne
    exact (hJB ξ hξ η hη hne).1 ((apply_eq_of_mem hxi h1).trans (apply_eq_of_mem hxi h2).symm)
  · obtain ⟨-, ξ, hξ, h1⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨-, η, hη, h2⟩ := ZFSet.mem_sep.mp hz
    obtain rfl := apply_eq_of_mem hxi h1
    obtain rfl := apply_eq_of_mem hxi h2
    exact (hJB ξ hξ η hη fun h ↦ hne (h ▸ rfl)).2

/-- **The iteration.** For given bookkeeping there is an iteration using the preorder names listed
at the stages of tag `0`, and adding an uncountable homogeneous subset at each stage of tag `1`
where the listed set of reals is certain not to be `σ`-`K₁`-homogeneous. -/
theorem exists_iteration (M : CTM.{u}) (hGCH : GCHIn M.carrier) {tag maBook ocaBook : ZFSet.{u}}
    (htag : tag ∈ M.carrier) (htagf : ZFSet.IsFunc (aleph2In M.carrier) (zfNat.{u} 2) tag)
    (hma : maBook ∈ M.carrier)
    (hmaf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) maBook)
    (hoca : ocaBook ∈ M.carrier)
    (hocaf : ZFSet.IsFunc (aleph2In M.carrier) (ocaInstances M.carrier) ocaBook) :
    ∃ (book : ZFSet.{u}) (hBookM : book ∈ M.carrier)
      (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ α ∈ aleph2In M.carrier, apply tag α = zfNat 0 → apply book α = apply maBook α) ∧
      ∀ (α : ZFSet.{u}) (hα2 : α ∈ aleph2In M.carrier), apply tag α = zfNat 1 →
        ∀ p₁ ∈ fsDomain M.carrier α, ∀ τX ∈ ocaNamesX M.carrier, ∀ τB ∈ ocaNamesB M.carrier,
        apply ocaBook α = ZFSet.pair p₁ (ZFSet.pair τX τB) →
        (∀ k ∈ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
          ∀ t ∈ apply τX k, t ∈ fsDomain M.carrier α) →
        (∀ k ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}),
          ∀ t ∈ apply τB k, t ∈ fsDomain M.carrier α) →
        (∀ K : Set ZFSet.{u},
          ∀ (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K), p₁ ∈ K →
          let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
          let MK := (M.extend Pα hK).carrier
          let EX := nameValue (ZFSet.prod (aleph1In M.carrier)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX (genericSet Pα K)
          let B := nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
            τB (genericSet Pα K)
          ∃ xEnum ∈ MK, ZFSet.IsFunc (aleph1In MK) (omegaFunsIn MK) xEnum ∧
            (∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
              ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a) ∧
            OCABasisSymm B ∧ ¬ OCASigmaK1HomIn MK (ran xEnum) B) →
        ∀ (G : Set ZFSet.{u})
          (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)) G), p₁ ∈ G →
          let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)
          let MG := (M.extend P₂ hG).carrier
          let EX := nameValue (ZFSet.prod (aleph1In M.carrier)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX (genericSet P₂ G)
          let B := nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))
            τB (genericSet P₂ G)
          ∀ xEnum ∈ MG, ZFSet.IsFunc (aleph1In M.carrier) (omegaFunsIn MG) xEnum →
            (∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
              ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply xEnum a) →
            ∃ H ∈ MG, H ⊆ ran xEnum ∧ ¬ IsCountableIn MG H ∧
              ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair B x y := by
  obtain ⟨B, hB0, hB1⟩ := exists_answering_book M htag htagf hma hmaf hoca hocaf
  refine ⟨B.f, B.mem, B.func, hB0,
    fun α hα ht p₁ hp₁ τX hτX τB hτB ho hXα hBα hall G hG hpG xEnum hx hxf hxE ↦ ?_⟩
  have hs : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα
  have hans := hB1 α hα ht p₁ τX τB ho
  have hK := B.res_generic B.index_top (B.index_lt hα) hs hG
  obtain ⟨x, hxK, hxKf, hxKE, hsymm, hnot⟩ := hall _ hK ⟨hpG, hp₁⟩
  have hccc := fsIter_hasCCC M B.mem B.func
  have hKG : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    B.extend_mono B.index_top (B.index_lt hα) hs hG hK
  have hKω := ccc_aleph1In_eq M _ (hccc α (B.index_lt hα)) hK
  have hKω' : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := hKω
  have hGω := ccc_aleph1In_eq M _ (hccc _ B.index_top) hG
  -- the names have the same values in both extensions
  have hval {D τ : ZFSet.{u}} (h : ∀ k ∈ D, ∀ t ∈ apply τ k, t ∈ fsDomain M.carrier α) :
      nameValue D τ (genericSet (B.poset (B.index_lt hα)) (B.res G α)) =
        nameValue D τ (genericSet
          (fsIterPoset M.carrier B.f B.mem B.func (aleph2In M.carrier) B.index_top) G) := by
    exact nameValue_res (B := B) hG hα h
  rw [← hval hBα]
  rw [← hval hXα] at hxE
  let EX := nameValue (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
    τX
    (genericSet (B.poset (B.index_lt hα)) (B.res G α))
  let EB := nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τB
    (genericSet (B.poset (B.index_lt hα)) (B.res G α))
  have hEB : EB ∈ (M.extend _ hK).carrier := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hF := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
    exact ocaVal_mem (hMK (prod_mem hF hF)) (hMK (trans ocaNamesB_mem hτB))
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hansK : IsAnswer (M.extend _ hK).carrier (aleph1In (M.extend _ hK).carrier) EX EB
    (B.rel hα (B.res G α)) := hKω.symm ▸ hans _ hK
  obtain ⟨e, he, hem⟩ := hansK.exists_cliqueMap_of_not
    (FSBook.stage_ch M B.mem B.func (gchIn_implies_chIn hGCH) hα hK).2
    (hKω.symm ▸ ZFSet.sep_subset) ZFSet.sep_subset hEB hxK hxKf (by rwa [hKω]) hsymm hnot
  obtain ⟨H, hH, hHs, -, -, hHd, hHm⟩ := fsIter_stage_generic_filter M B.mem B.func hα
    ((B.good_iff hα).mpr fun K hK ↦ (hans K hK).ccc) hG
  obtain ⟨J, hJ, hJs, hJu, hJA⟩ := hem.exists_clique hKG (hGω.trans hKω.symm) he hH
    (hKω.symm ▸ hHs) hHd (by rwa [hKω'])
  rw [hGω] at hJs
  exact exists_homogeneous hx hxf hJ hJs hJu fun ξ hξ η hη hne ↦
    (sectionPair_iff (fun y hy ↦ (mem_omegaFunsIn.mp hy).2) ZFSet.sep_subset ZFSet.sep_subset hxf
      hxE (hJs hξ) (hJs hη)).mp (mem_colouredPairs.mp (hJA ξ hξ η hη hne)).2.2

end TopologyByExample.Forcing.OCAZFC
