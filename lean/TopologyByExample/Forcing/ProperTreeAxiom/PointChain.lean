/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.ProperTreeAxiom.ChainData
public import TopologyByExample.Forcing.ProperTreeAxiom.GenericPoints
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# The data of a countably compact family of points

Let `G` be a generic filter for the poset of countable sets of points with `z` in their closures,
where no point has the same place as `z`, and let `W` be a Souslin tree. Then the points give data
for the forcing with finite chains of models in the extension by `G`. The requirements are the
members of `G` and the sets of pairs of a point and a node.

* `TreeGround.exists_off_finite`: finitely many neighbourhoods contain a common point of a set.
* `TreeGround.exists_chainData`: the data.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel CompactPoints TreePoset FarRelationRows

namespace TreeGround

variable {M : CTM.{u}} {I R k z W : ZFSet.{u}} (S : TreeGround M.carrier I R k z W)
  {G : Set ZFSet.{u}} (hG : IsGeneric (descend S.fam S.mem S.ultra) G)

/-- If `x` is in the closure of `c` and off finitely many sets, then some point in `c` is off these
sets. -/
theorem exists_off_finite {V : Set ZFSet.{u}} [TransitiveModel V] (S : TreeGround V I R k z W)
    {c x : ZFSet.{u}} (hc : c ⊆ I) (hx : x ∈ I) (hcx : Adh V R k c (In k x)) {J : Set ZFSet.{u}}
    (hJ : J.Finite) {F : ZFSet.{u} → ZFSet.{u}}
    (h : ∀ j ∈ J, F j ∈ realsIn V ∧ OffPt V R k (F j) x) :
    ∃ y ∈ c, ∀ j ∈ J, OffPt V R k (F j) y := by
  have hxU := S.fam.isUltra hx
  obtain ⟨D, hD, E, hE, hxE, hfar, hDJ⟩ : ∃ D ∈ realsIn V, ∃ E ∈ realsIn V, In k x E ∧
      Far R (co D) E ∧ ∀ j ∈ J, ∃ D' ∈ realsIn V, D ⊆ D' ∧ Far R (F j) D' := by
    induction J, hJ using Set.Finite.induction_on with
    | empty =>
      have hco : co ZFSet.omega = (∅ : ZFSet.{u}) := (ZFSet.eq_empty _).mpr fun n h ↦
        (mem_co.mp h).2 (mem_co.mp h).1
      refine ⟨_, omega_reals, _, omega_reals, (hxU.ultra omega_reals).resolve_right fun h ↦ ?_,
        hco ▸ S.fam.far_empty, fun _ h ↦ h.elim⟩
      obtain ⟨n, hn⟩ := hxU.nonempty h
      exact ZFSet.notMem_empty _ (hco ▸ hn)
    | @insert a J _ _ ih =>
      obtain ⟨D, hD, E, hE, hxE, hfar, hDJ⟩ := ih fun j hj ↦ h j (.inr hj)
      obtain ⟨ha, E', hE', hfar', hxE'⟩ := h a (.inl rfl)
      obtain ⟨D', hD', h1, h2⟩ := S.fam.between ha hE' hfar'
      have hi := inter_reals hE hE'
      refine ⟨D ∩ D', inter_reals hD hD', E ∩ E', hi, hxU.inter hxE hxE', S.fam.co_inter hD hD' hi
        (S.fam.mono_right (co_mem hD) hi hE (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hfar)
        (S.fam.mono_right (co_mem hD') hi hE' (fun _ h ↦ (ZFSet.mem_inter.mp h).2) h2),
        fun j hj ↦ ?_⟩
      rcases hj with rfl | hj
      · exact ⟨D', hD', fun _ h ↦ (ZFSet.mem_inter.mp h).2, h1⟩
      · obtain ⟨D₁, hD₁, hs, h'⟩ := hDJ j hj
        exact ⟨D₁, hD₁, fun _ h ↦ hs (ZFSet.mem_inter.mp h).1, h'⟩
  by_contra! hno
  refine hcx (co D) (co_mem hD) (fun y hy ↦ ?_) E hE hxE hfar
  refine ((S.fam.isUltra (hc hy)).ultra hD).resolve_left fun hyD ↦ ?_
  obtain ⟨j, hj, h'⟩ := hno y hy
  obtain ⟨D', hD', hDD, hf⟩ := hDJ j hj
  exact h' ⟨D', hD', hf, (S.fam.isUltra (hc hy)).up hyD hD' hDD⟩

include S

/-- **The data of a countably compact family of points.** The point `i` is in the interior of the
neighbourhood of `j` only if it is off the set `X j`, whose complement is far from `C j`. A point
which meets the requirement of `j` contains `C j`. -/
theorem exists_chainData (hz : ∀ j ∈ I, ∃ A ∈ realsIn M.carrier, ∃ a ∈ realsIn M.carrier,
      Far R A a ∧ In k j A ∧ a ∈ z) (hWN : W ∈ (M.extend _ hG).carrier)
    (hW' : IsBinarySouslinTreeIn (M.extend _ hG).carrier W) :
    ∃ D : ChainData (M.extend _ hG).carrier, D.S = souslinTreePoset W hWN hW' ∧ D.Pt = I ∧
      ∃ X ∈ (M.extend _ hG).carrier, ∃ C ∈ (M.extend _ hG).carrier,
        ZFSet.IsFunc I (realsIn M.carrier) X ∧ ZFSet.IsFunc I (realsIn M.carrier) C ∧
          (∀ j ∈ I, Far R (co (apply X j)) (apply C j)) ∧
            (∀ i j, ZFSet.pair i j ∈ D.inn → OffPt M.carrier R k (apply X j) i) ∧
              ∀ j ∈ I, ∀ i, ZFSet.pair (apply D.nb j) i ∈ D.ok → In k i (apply C j) := by
  let N := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hI := S.fam.idx_mem
  have hIN : I ∈ N := hsub hI
  have hrN : realsIn M.carrier ∈ N := hsub realsIn_mem
  have hRN : R ∈ N := hsub S.fam.rel_mem
  have hkN : k ∈ N := hsub S.fam.filt_mem
  have hle := @souslinTreePoset_le_iff _ _ W hWN hW'
  have had : Definable2 N _ := definable_adh_of_subset hsub S.fam.rel_mem S.fam.filt_mem
  obtain ⟨H, hHN, hH⟩ : ∃ H ∈ N, ∀ q, q ∈ H ↔ q ∈ G :=
    ⟨_, genericSet_mem_genericExtension _ hG.toIsFilter, fun q ↦ mem_genericSet hG.subset⟩
  have hHX {q : ZFSet.{u}} (hq : q ∈ H) : q ∈ closers M.carrier I R k z :=
    hG.subset ((hH q).mp hq)
  have hmt : Definable2 N _ := S.definable_meets hsub hHN
  obtain ⟨X, hX, B, hB, C, hC, hXf, hBf, hCf, hXB⟩ := S.exists_nbhds hG hz hH hHN
  let 𝒬 := powersetIn N (ZFSet.prod I W)
  have h𝒬 : 𝒬 ∈ N := powersetIn_mem (prod_mem hIN hWN)
  let 𝒴 := H ∪ 𝒬
  have h𝒴 : 𝒴 ∈ N := union_mem hHN h𝒬
  let inn := ZFSet.pairSep (fun i j ↦ OffPt M.carrier R k (apply X j) i) I I
  have hinnd : Definable2 N fun i j ↦ OffPt M.carrier R k (apply X j) i := by
    refine .bex' (.const hrN) (.and (.mem' (.pair (.apply (.const hX) (.var 2)) (.var 0)) ?_) ?_)
    · exact .const hRN
    · exact .mem' (.pair (.var 1) (.var 0)) (.const hkN)
  have hinn : inn ∈ N := pairSep_mem hinnd hIN hIN
  have hmi {i j : ZFSet.{u}} : ZFSet.pair i j ∈ inn ↔
      i ∈ I ∧ j ∈ I ∧ OffPt M.carrier R k (apply X j) i := pair_mem_pairSep
  let Ok (b i : ZFSet.{u}) := (b ∈ H → Adh M.carrier R k b (In k i)) ∧
    (b ∈ 𝒬 → Meets M.carrier I R k z W H b i)
  have hOk : Definable2 N Ok := .and (.imp (.mem' (.var 0) (.const hHN)) had)
    (.imp (.mem' (.var 0) (.const h𝒬)) hmt)
  let ok := ZFSet.pairSep Ok 𝒴 I
  have hok : ok ∈ N := pairSep_mem hOk h𝒴 hIN
  have hmo {b i : ZFSet.{u}} : ZFSet.pair b i ∈ ok ↔ b ∈ 𝒴 ∧ i ∈ I ∧ Ok b i := pair_mem_pairSep
  have hfin : finSubsetsIn N I ∈ N := finSubsetsIn_mem hIN
  obtain ⟨θ, hθ, hθr, hθ1, hs⟩ := exists_regular_uncountable_cardinal_with
    (pair_mem (pair_mem hIN hfin) (pair_mem hWN h𝒴))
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
    S := souslinTreePoset W hWN hW'
    small := (htr (htr hs).2).1
    ccc := souslinTreePoset_hasCCC W hWN hW'
    Pt := I
    Pt_small := (htr (htr hs).1).1
    fins_small := (htr (htr hs).1).2
    B := 𝒴
    B_small := (htr (htr hs).2).2
    inn := inn
    inn_mem := hinn
    inn_refl := fun x hx ↦ hmi.mpr ⟨hx, hx, (hXB x hx).1⟩
    ok := ok
    ok_mem := hok
    ok_ex := fun c hc hcs hcc ↦ ?_
    nb := B
    nb_mem := hB
    nb_func := ⟨fun x hx ↦ ?_, hBf.2⟩
    key := fun Y hY ↦ ?_ }, rfl, rfl, X, hX, C, hC, hXf, hCf, fun j hj ↦ (hXB j hj).2.1,
    fun i j h ↦ (hmi.mp h).2.2, fun j hj i h ↦ ?_⟩
  · -- countably many requirements
    have hc₁ : ZFSet.sep (· ∈ H) c ∈ N := sep_mem_of_definable (by zfdef) hc
    have hc₂ : ZFSet.sep (· ∈ 𝒬) c ∈ N := sep_mem_of_definable (by zfdef) hc
    obtain ⟨i, hi, h1, h2⟩ := S.exists_common_point hG hH hHN hc₁
      (fun b hb ↦ (ZFSet.mem_sep.mp hb).2)
      (isCountableIn_of_subset hc₁ hc ZFSet.sep_subset hcc) hc₂
      (isCountableIn_of_subset hc₂ hc ZFSet.sep_subset hcc)
    exact ⟨i, hi, fun b hb ↦ hmo.mpr ⟨hcs hb, hi, fun h ↦ h1 b (ZFSet.mem_sep.mpr ⟨hb, h⟩),
      fun h ↦ h2 b (ZFSet.mem_sep.mpr ⟨hb, h⟩)⟩⟩
  · obtain ⟨j, hj, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hBf.1 hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hj, ZFSet.mem_union.mpr (.inl hb)⟩
  · -- sets of pairs
    let Y' := ZFSet.sep (· ∈ Y) (ZFSet.prod I W)
    have hY' : Y' ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hIN hWN)
    have hY'𝒬 : Y' ∈ 𝒬 := (mem_powersetIn (prod_mem hIN hWN)).mpr ⟨hY', ZFSet.sep_subset⟩
    refine ⟨Y', ZFSet.mem_union.mpr (.inr hY'𝒬), fun t ht i hi hbi hit ↦ ?_⟩
    have ht : t ∈ W := ht
    obtain ⟨t', ht', htt, c, hc, q, hq, hqc, hcY⟩ := (hmo.mp hbi).2.2.2 hY'𝒬 t ht
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩, hit⟩)
    have hcc := (mem_closers hI).mp hc
    refine ⟨t', ht', hle.mpr ⟨ht', ht, htt⟩, c, hsub hcc.1, q, ZFSet.mem_union.mpr (.inl hq),
      let ⟨f, hf, h⟩ := hcc.2.2.1; ⟨f, hsub hf, h⟩, hcc.2.1, fun y hy ↦ ?_,
      fun x hx hxq J hJ hJx ↦ ?_⟩
    · obtain ⟨s, hs, hst, h⟩ := hcY y hy
      exact ⟨s, hs, hle.mpr ⟨ht', hs, hst⟩, (ZFSet.mem_sep.mp h).2⟩
    · have hJf := ((mem_finSubsetsIn_iff hIN).mp hJ).2
      have hxc := S.fam.adh_trans (S.sub (hHX hq)) hqc ((hmo.mp hxq).2.2.1 hq)
      obtain ⟨y, hy, h⟩ := S.exists_off_finite hcc.2.1 hx hxc hJf (F := apply X) fun j hj ↦
        have h := hmi.mp (hJx j hj)
        ⟨apply_mem_codomain hXf h.2.1, h.2.2⟩
      exact ⟨y, hy, fun j hj ↦ hmi.mpr ⟨hcc.2.1 hy, (hmi.mp (hJx j hj)).2.1, h j hj⟩⟩
  · obtain ⟨-, hi, h, -⟩ := hmo.mp h
    exact (hXB j hj).2.2 i hi (h (apply_mem_codomain hBf hj))

end TreeGround

end TopologyByExample.FiniteChains
