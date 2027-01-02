/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductGround
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductLevels
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The model for the open splitting number

From a supercompact cardinal in a countable transitive model we obtain a countable transitive model
with a regular uncountable cardinal `ν`, a product of countably many smaller regular cardinals in
which families of size `ν` are bounded, a tower of length `ν` which decides all sets of natural
numbers and whose cuts are not separated, and a family of `ν` countable lists of open sets which
splits all convergent sequences of the Cantor space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel FSFrame OpenSplit

/-- Cofinally many sets of the tower below `δ` have infinite subsets which belong to levels below
`δ` and are contained in `E`. -/
def Often (δ s l E : ZFSet.{u}) : Prop :=
  ∀ i ∈ δ, ∃ j ∈ δ, i ∈ j ∧ ∃ k ∈ δ, ∃ a ∈ apply l k,
    IsInfiniteSubOmega a ∧ a ⊆ apply s j ∧ a ⊆ E

/-- The properties of the final model. -/
structure Final (V : Set ZFSet.{u}) [TransitiveModel V] (ν L s l U : ZFSet.{u}) : Prop where
  regular : IsRegularUncountableIn V ν
  func : ZFSet.IsFunc ZFSet.omega ν L
  factor : ∀ n ∈ ZFSet.omega, IsRegularUncountableIn V (apply L n)
  increasing : ∀ n ∈ ZFSet.omega, ∀ m ∈ n, apply L m ∈ apply L n
  bound : ProductBoundIn V ν L
  infinite : ∀ i ∈ ν, IsInfiniteSubOmega (apply s i)
  decides : ∀ E ∈ powersetIn V ZFSet.omega, ∃ b ∈ ν,
    (∀ j ∈ ν, b ∈ j → AlmostSubset (apply s j) E) ∨
      ∀ j ∈ ν, b ∈ j → AlmostSubset (apply s j) (ZFSet.omega \ E)
  mono : ∀ i ∈ ν, ∀ j ∈ i, apply l j ⊆ apply l i
  capture : ∀ E ∈ powersetIn V ZFSet.omega, ∃ i ∈ ν, E ∈ apply l i
  separation : ∀ δ ∈ ν, LongCut V δ → ∀ E ∈ powersetIn V ZFSet.omega, Often δ s l E →
    ¬ Often δ s l (ZFSet.omega \ E)
  split : CantorSplitIn V ν U

/-- The code of a sequence of points of the Cantor space. -/
private def code (f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ q ∈ apply f n, z = ZFSet.pair n q)
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (zfNat 2)))

private theorem code_mem {V : Set ZFSet.{u}} [TransitiveModel V] {f : ZFSet.{u}} (hf : f ∈ V) :
    code f ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h2 : zfNat.{u} 2 ∈ V := trans hw (zfNat_mem_omega 2)
  exact sep_mem_of_definable (by zfdef) (prod_mem hw (prod_mem hw h2))

private theorem mem_of_code {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {f : ZFSet.{u}} (hff : ZFSet.IsFunc ZFSet.omega (cantorRealsIn V) f) (hc : code f ∈ W) :
    f ∈ W := by
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have h2 : zfNat.{u} 2 ∈ W := trans hw (zfNat_mem_omega 2)
  have hP := prod_mem hw h2
  have hs (n) (hn : n ∈ ZFSet.omega) : apply f n ⊆ ZFSet.prod ZFSet.omega (zfNat 2) :=
    (mem_cantorRealsIn.1 (apply_mem_codomain hff hn)).2.1
  have hmem (n) (hn : n ∈ ZFSet.omega) (q) : ZFSet.pair n q ∈ code f ↔ q ∈ apply f n := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.2 ⟨hn, hs n hn h⟩, n, hn, q, h,
      rfl⟩⟩
    rintro ⟨-, n', -, q', h, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
    exact h
  obtain ⟨e, he, hef, heq⟩ := exists_selector_of_definable hw (powersetIn_mem hP)
    (P := fun n y ↦ ∀ q ∈ ZFSet.prod ZFSet.omega (zfNat 2), q ∈ y ↔ ZFSet.pair n q ∈ code f)
    (by zfdef) fun n hn ↦ by
      have hnm := trans hw hn
      refine ⟨ZFSet.sep (fun q ↦ ZFSet.pair n q ∈ code f) (ZFSet.prod ZFSet.omega (zfNat 2)),
        (mem_powersetIn hP).2 ⟨sep_mem_of_definable (by zfdef) hP, ZFSet.sep_subset⟩,
        fun q hq ↦ ZFSet.mem_sep.trans (and_iff_right hq)⟩
  have : f = e := isFunc_ext hff hef fun n hn ↦ ZFSet.ext fun q ↦ by
    have hes := ((mem_powersetIn hP).1 (apply_mem_codomain hef hn)).2
    exact ⟨fun h ↦ (heq n hn q (hs n hn h)).2 ((hmem n hn q).2 h),
      fun h ↦ (hmem n hn q).1 ((heq n hn q (hes h)).1 h)⟩
  exact this ▸ he

namespace Run

variable {M : CTM.{u}} {ν R δ β : ZFSet.{u}} (S : Run M ν R)

/-- Capture of a pair of sets at one stage. -/
theorem capture_two (hr : IsRegularUncountableIn M.carrier ν) {X Z A B : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXc : IsCountableIn M.carrier X) (hA : A ∈ S.F.carrier) (hAs : A ⊆ X)
    (hZ : Z ∈ M.carrier) (hZc : IsCountableIn M.carrier Z) (hB : B ∈ S.F.carrier) (hBs : B ⊆ Z) :
    ∃ β, ∃ hβ : β ∈ ν, A ∈ (S.N (ZFSet.mem_insert_of_mem _ hβ)).carrier ∧
      B ∈ (S.N (ZFSet.mem_insert_of_mem _ hβ)).carrier := by
  have hc := longCut_of_regular S.nmem hr
  obtain ⟨a, ha, hA⟩ := S.capture (ZFSet.mem_insert _ _) hc hX hXc hA hAs
  obtain ⟨b, hb, hB⟩ := S.capture (ZFSet.mem_insert _ _) hc hZ hZc hB hBs
  have up {a b : ZFSet.{u}} (ha : a ∈ ν) (hb : b ∈ ν) (hab : a ⊆ b) :=
    S.mono (ZFSet.mem_insert_of_mem ν hb) (ZFSet.mem_insert_of_mem ν ha) hab
  rcases (S.ord.mem ha).mem_trichotomous (S.ord.mem hb) with h | rfl | h
  · exact ⟨b, hb, up ha hb ((S.ord.mem hb).isTransitive _ h) hA, hB⟩
  · exact ⟨a, ha, hA, hB⟩
  · exact ⟨a, ha, hA, up hb ha ((S.ord.mem ha).isTransitive _ h) hB⟩

/-- **The final model has the required properties.** -/
theorem exists_final {L : ZFSet.{u}} (h : Ground M.carrier ν L) :
    ∃ s l U, s ∈ S.F.carrier ∧ l ∈ S.F.carrier ∧ U ∈ S.F.carrier ∧
      Final S.F.carrier ν L s l U := by
  have hν := ZFSet.mem_insert ν ν
  have hsub := S.base hν
  have hνm := hsub S.nmem
  have hw : ZFSet.omega.{u} ∈ S.F.carrier := omega_mem
  have hK := S.res_generic hν
  have hccc := S.ccc hν
  have hg : genericSet (S.P hν) (S.I.res S.G ν) ∈ S.F.carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  let g' := genericSet (S.P hν) (S.I.res S.G ν)
  have hWm := hsub S.I.W_mem
  have hB := rndBinSeqs_mem (M := S.F.carrier)
  have hwB := prod_mem hw hB
  have hP := powersetIn_mem hw
  have hPB := powersetIn_mem hwB
  -- regular cardinals are preserved
  have hpres {θ : ZFSet.{u}} (hθ : θ ∈ M.carrier) (hr : IsRegularUncountableIn M.carrier θ) :
      IsRegularUncountableIn S.F.carrier θ := by
    refine ⟨regular_of_chain aleph1In_mem
      ⟨isRegularCardinalIn_aleph1In (M := M.carrier), omega_mem_aleph1In⟩ hccc.hasKappaCC hK hθ
      hr.1 ?_, hr.2⟩
    rcases (isOrdinal_aleph1In (M := M.carrier)).mem_trichotomous hr.1.1.1 with h | h | h
    · exact hr.1.1.1.isTransitive _ h
    · exact h ▸ subset_rfl
    · exact (hr.1.1.2 _ hr.2 (isCountableIn_of_mem_aleph1In h)).elim
  have hLm (n) (hn : n ∈ ZFSet.omega) : apply L n ∈ ν := apply_mem_codomain h.func hn
  obtain ⟨s, hs, hsf, hse⟩ := exists_selector_of_definable hνm hP
    (P := fun i y ↦ y = row S.I.W g' i) (by unfold row pairFst; zfdef) fun i hi ↦
      ⟨_, (mem_powersetIn hw).2 ⟨row_mem hWm hg (trans hνm hi), ZFSet.sep_subset⟩, rfl⟩
  have hsY (i) (hi : i ∈ ν) : apply s i = S.Y i := (hse i hi).trans (S.row_eq hν hi)
  obtain ⟨U, hU, hUf, hUe⟩ := exists_selector_of_definable hνm hPB
    (P := fun i y ↦ y = opens S.I.W g' i) (by unfold opens pairFst pairSnd; zfdef) fun i hi ↦ by
      have him := trans hνm hi
      exact ⟨_, (mem_powersetIn hwB).2 ⟨sep_mem_of_definable
        (by unfold pairFst pairSnd; zfdef) hwB, ZFSet.sep_subset⟩, rfl⟩
  have hUO (i) (hi : i ∈ ν) : apply U i = S.O i := (hUe i hi).trans (S.opens_eq hν hi)
  obtain ⟨l, hl, hlf, hle⟩ := S.exists_levels
  have hνc := longCut_of_regular S.nmem h.regular
  have hYω {i : ZFSet.{u}} (hi : i ∈ ν) : S.Y i ⊆ ZFSet.omega := (S.stage hi).1.1
  refine ⟨s, l, U, hs, hl, hU, {
    regular := hpres S.nmem h.regular
    func := h.func
    factor := fun n hn ↦ hpres (trans S.nmem (hLm n hn)) (h.factor n hn)
    increasing := h.increasing
    bound := h.bound.ccc S.nmem h.lmem (fun n hn ↦ ⟨trans S.nmem (hLm n hn),
      S.ord.isTransitive _ (hLm n hn), h.factor n hn⟩) hccc hK
    infinite := fun i hi ↦ hsY i hi ▸ (S.stage hi).1
    decides := fun E hE ↦ ?_
    mono := fun i hi j hj x hx ↦ ?_
    capture := fun E hE ↦ ?_
    separation := fun δ hδ hc E hE h1 h2 ↦ ?_
    split := cantorSplitIn_of_capture fun f hf hi x hx ↦ ?_ }⟩
  · obtain ⟨hE, hEω⟩ := (mem_powersetIn hw).1 hE
    obtain ⟨b, hb, hEb⟩ := S.capture hν hνc omega_mem isCountableIn_omega hE hEω
    refine ⟨b, hb, ((S.stage hb).2.1 E hEb hEω).imp ?_ ?_⟩ <;>
    · intro h j hj hbj
      rw [hsY j hj]
      exact (S.tower hj hbj).trans h (hYω hj)
  · have hjν := S.ord.isTransitive _ hi hj
    obtain ⟨h1, h2⟩ := (hle j hjν x).1 hx
    exact (hle i hi x).2 ⟨S.mono (ZFSet.mem_insert_of_mem _ hi) (ZFSet.mem_insert_of_mem _ hjν)
      ((S.ord.mem hi).isTransitive _ hj) h1, h2⟩
  · obtain ⟨hE, hEω⟩ := (mem_powersetIn hw).1 hE
    obtain ⟨b, hb, hEb⟩ := S.capture hν hνc omega_mem isCountableIn_omega hE hEω
    exact ⟨b, hb, (hle b hb E).2 ⟨hEb, hEω⟩⟩
  · obtain ⟨hE, hEω⟩ := (mem_powersetIn hw).1 hE
    have hδ' := ZFSet.mem_insert_of_mem ν hδ
    have hδν := S.ord.isTransitive _ hδ
    have hδo := S.ord.mem hδ
    have hδm : δ ∈ (S.N hδ').carrier := S.base hδ' (trans S.nmem hδ)
    have hsubδ : (S.N hδ').carrier ⊆ S.F.carrier := S.mono hν hδ' hδν
    have hwδ : ZFSet.omega.{u} ∈ (S.N hδ').carrier := omega_mem
    have hPδ := powersetIn_mem hwδ
    have hgδ : genericSet (S.P hδ') (S.I.res S.G δ) ∈ (S.N hδ').carrier :=
      genericSet_mem_genericExtension _ (S.res_generic hδ').toIsFilter
    have hWδ := S.base hδ' S.I.W_mem
    let gδ := genericSet (S.P hδ') (S.I.res S.G δ)
    obtain ⟨T, hT, hTf, hTe⟩ := exists_selector_of_definable hδm hPδ
      (P := fun i y ↦ y = row S.I.W gδ i) (by unfold row pairFst; zfdef) fun i hi ↦
        ⟨_, (mem_powersetIn hwδ).2 ⟨row_mem hWδ hgδ (trans hδm hi), ZFSet.sep_subset⟩, rfl⟩
    have hTY (i) (hi : i ∈ δ) : apply T i = S.Y i := (hTe i hi).trans (S.row_eq hδ' hi)
    obtain ⟨C, hC⟩ := S.exists_colours
    -- translate the witnesses
    have key {A : ZFSet.{u}} (h : Often δ s l A) : CofinalOld (S.N hδ').carrier δ T A := by
      intro i hi
      obtain ⟨j, hj, hij, k, hk, a, ha, hai, has, haA⟩ := h i hi
      obtain ⟨ha', -⟩ := (hle k (hδν hk) a).1 ha
      refine ⟨j, hj, hij, a, S.mono hδ' (ZFSet.mem_insert_of_mem _ (hδν hk))
        (hδo.isTransitive _ hk) ha', hai, ?_, haA⟩
      rw [hTY j hj, ← hsY j (hδν hj)]
      exact has
    refine S.separation hC hδ' (hc.mono hsubδ) hT (fun A hA hAω ↦ ?_) hE (key h1) (key h2)
    obtain ⟨b, hb, hAb⟩ := S.capture hδ' (hc.mono hsub) omega_mem isCountableIn_omega hA hAω
    refine ⟨b, hb, ((S.stage (hδν hb)).2.1 A hAb hAω).imp ?_ ?_⟩ <;>
    · intro h j hj hbj
      rw [hTY j hj]
      exact (S.tower (hδν hj) hbj).trans h (hYω (hδν hj))
  · have hw' : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have h2' : zfNat.{u} 2 ∈ M.carrier := trans hw' (zfNat_mem_omega 2)
    have h2c : IsCountableIn M.carrier (zfNat.{u} 2) :=
      isCountableIn_of_mem_aleph1In (isOrdinal_aleph1In.mem_trans (zfNat_mem_omega 2)
        omega_mem_aleph1In)
    have hX2 := prod_mem hw' h2'
    have hX2c := isCountableIn_prod hw' h2' isCountableIn_omega h2c
    have hX := prod_mem hw' hX2
    have hXc := isCountableIn_prod hw' hX2 isCountableIn_omega hX2c
    obtain ⟨hxm, hxf⟩ := mem_cantorRealsIn.1 hx
    obtain ⟨b, hb, h1, h2⟩ := S.capture_two h.regular hX hXc (code_mem hf) ZFSet.sep_subset
      hX2 hX2c hxm hxf.1
    refine ⟨b, hb, _, inferInstance, mem_of_code hi.1 h1, h2, ?_⟩
    rw [hUO b hb]
    exact (S.stage hb).2.2.2

end Run

/-- **The model.** A supercompact cardinal gives a model with all the required properties. -/
theorem exists_model (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : IsSupercompactIn M.carrier κ) :
    ∃ N : CTM.{u}, ∃ ν ∈ N.carrier, ∃ L ∈ N.carrier, ∃ s ∈ N.carrier, ∃ l ∈ N.carrier,
      ∃ U ∈ N.carrier, Final N.carrier ν L s l U := by
  obtain ⟨N, -, ν, L, h⟩ := exists_ground M hκ
  obtain ⟨R, hR, hRc, hRω, hνR, hRR⟩ := exists_index h.nmem h.regular.1.1 h.regular.1.2.1
  obtain ⟨book, hb, hbf, hf⟩ := exists_book h.nmem h.regular.1.1.1 hR hRc hRω hνR hRR
  obtain ⟨G, hG, -⟩ := exists_generic N _ (((frame N h.nmem h.regular.1.1.1 hR).poset book hb hbf ν
    (ZFSet.mem_insert _ _)).one_mem_P)
  let S : Run N ν R := ⟨h.nmem, h.regular.1.1.1, hR, book, hb, hbf, hf, G, hG⟩
  obtain ⟨s, l, U, hs, hl, hU, hF⟩ := S.exists_final h
  have hsub := S.base (ZFSet.mem_insert ν ν)
  exact ⟨S.F, ν, hsub h.nmem, L, hsub h.lmem, s, hs, l, hl, U, hU, hF⟩

end TopologyByExample.Forcing.ProductModel
