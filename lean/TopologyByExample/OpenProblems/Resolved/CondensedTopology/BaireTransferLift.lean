/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferExtension
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferQuotient
import TopologyByExample.Forcing.Boolean.Elementary.ForcingModel
import TopologyByExample.Forcing.Boolean.Elementary.GenericLift
import TopologyByExample.Forcing.Proper.HThetaExtension
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lifting submodels to the final model

Every condition of the inner layered order is true for some generic filter of the iteration.
Hence, by the comparison theorem, every condition of the inner order is generic over all suitable
submodels `N`, and `N` lifts to an elementary submodel of the final model. The true conditions of
the layered order over `Q` meet the dense sets of the quotient in the lifted submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book Elementary UniversalBaire

variable {V W : CTM.{u}} {B : Book V} {C α γ e : ZFSet.{u}} {F G : Set ZFSet.{u}}
  {Q : ForcingPoset W.carrier} {δ : ZFSet.{u}} {L L₁ : ZFSet.{u} → ForcingPoset W.carrier}
  {k k₀ k₁ r x θ N c : ZFSet.{u}}

private theorem aleph1_congr {S T : Set ZFSet.{u}} [TransitiveModel S] [TransitiveModel T]
    (h : S = T) : aleph1In S = aleph1In T := by
  subst h
  rfl

namespace Frame

variable (h : Frame B C α γ e W.carrier F δ) (hL : Layers Q δ L)
  (hL₁ : Layers (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁)

include h hL₁ in
/-- Every condition of the inner order is true for some generic filter of the iteration. -/
theorem exists_inner_realization (hr : r ∈ (L₁ δ).P) :
    ∃ G, IsGeneric (B.poset h.last) G ∧ B.res G γ = F ∧ ∃ k, InnerTrue B C α e δ Q L₁ G k ∧
      r ∈ k := by
  have ho := h.ordinal
  have hδ := ZFSet.mem_insert δ δ
  have hb : base Q.one ∈ (L₁ ∅).P :=
    hL₁.base_mem (zero_stage ho) (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨θ, H, hH, -, -, -, n, k₀, -, hs, G, hG, hF, k, hk, -, hrk⟩ :=
    h.exists_realization hL₁ hδ hr hb (fun c hc _ ↦ by
      obtain ⟨q, hq, rfl⟩ := hL₁.of_zero ho hc
      rw [ZFSet.mem_singleton.mp hq]
      refine ⟨r, hr, ?_, (L₁ δ).le_refl r hr⟩
      have := (L₁ δ).le_one r hr
      rwa [hL₁.one δ hδ] at this) [] (by simp)
  obtain ⟨k₁, -, hk₁⟩ := h.exists_innerTrue hL₁ hG hF
  refine ⟨G, hG, hF, k₁, hk₁, hk.mono hk₁ (fun y _ hy ↦ ((hs.begin.mem_iff y).mp hy).1)
    (fun y hy ↦ ?_) (fun _ h ↦ h) hrk⟩
  obtain ⟨q, hq, rfl⟩ := hL₁.of_zero ho (hs.begin.generic.sub y hy).1
  rw [ZFSet.mem_singleton.mp hq]
  exact ZFSet.mem_singleton.mpr rfl

include h hL₁ in
/-- The final model has the same first uncountable ordinal as the intermediate one. -/
theorem aleph1_eq (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F)
    (hk₁ : InnerTrue B C α e δ Q L₁ G k₁) (hg : IsGeneric (L₁ δ) {x | x ∈ k₁}) :
    aleph1In (W.extend (L₁ δ) hg).carrier = aleph1In W.carrier := by
  have := ext_model h.last hG
  have := ext_model h.start h.generic
  have h1 : aleph1In (B.ext α G) = aleph1In V.carrier := ccc_aleph1In_eq V _ (B.hasCCC h.last) hG
  have h2 : aleph1In (B.ext γ F) = aleph1In V.carrier :=
    ccc_aleph1In_eq V _ (B.hasCCC h.start) h.generic
  rw [aleph1_congr (h.extend_innerTrue hL₁ hG hF hk₁ hg), h1, ← h2, aleph1_congr h.model]

/-- A countable elementary submodel containing the parameters of the two layered orders. -/
structure Suits (θ N : ZFSet.{u}) : Prop where
  model : CountableElemModel W.carrier θ N
  adequate : Adequate L δ {y | y ∈ N}
  adequate' : Adequate L₁ δ {y | y ∈ N}
  embedding : HasEmbedding (h.embedding hL hL₁) N
  power : powersetIn W.carrier (L₁ δ).P ∈ N
  length : δ ∈ N
  one : base Q.one ∈ N

/-- One parameter ensures that a submodel is suitable. -/
theorem exists_suits : ∃ z ∈ W.carrier, ∀ θ N, CountableElemModel W.carrier θ N → z ∈ N →
    h.Suits hL hL₁ θ N := by
  obtain ⟨z, hz, h1⟩ := exists_adequate hL h.length h.ordinal
  obtain ⟨z', hz', h2⟩ := exists_adequate hL₁ h.length h.ordinal
  let i := h.embedding hL hL₁
  have hP := (L₁ δ).P_mem
  have hP' := (L δ).P_mem
  let q := ZFSet.pair z <| ZFSet.pair z' <| ZFSet.pair (L₁ δ).P <| ZFSet.pair (L₁ δ).le <|
    ZFSet.pair (L δ).P <| ZFSet.pair (L δ).le <| ZFSet.pair i.fn <| ZFSet.pair i.reductions <|
      ZFSet.pair (powersetIn W.carrier (ZFSet.prod (L₁ δ).P (L δ).P)) <|
        ZFSet.pair (gDot (L₁ δ).P (L₁ δ).one) <| ZFSet.pair (powersetIn W.carrier (L₁ δ).P) <|
          ZFSet.pair δ (base Q.one)
  refine ⟨q, pair_mem hz <| pair_mem hz' <| pair_mem hP <| pair_mem (L₁ δ).le_mem <|
    pair_mem hP' <| pair_mem (L δ).le_mem <| pair_mem i.fn_mem <| pair_mem i.reductions_mem <|
      pair_mem (powersetIn_mem (prod_mem hP hP')) <| pair_mem (gDot_mem _) <|
        pair_mem (powersetIn_mem hP) <| pair_mem h.length (pair_mem Q.one_mem (empty_mem _)),
    fun θ N hN hq ↦ ?_⟩
  obtain ⟨ha, hq⟩ := hN.unpair hq
  obtain ⟨hb, hq⟩ := hN.unpair hq
  obtain ⟨h3, hq⟩ := hN.unpair hq
  obtain ⟨h4, hq⟩ := hN.unpair hq
  obtain ⟨h5, hq⟩ := hN.unpair hq
  obtain ⟨h6, hq⟩ := hN.unpair hq
  obtain ⟨h7, hq⟩ := hN.unpair hq
  obtain ⟨h8, hq⟩ := hN.unpair hq
  obtain ⟨h9, hq⟩ := hN.unpair hq
  obtain ⟨h10, hq⟩ := hN.unpair hq
  obtain ⟨h11, hq⟩ := hN.unpair hq
  obtain ⟨h12, h13⟩ := hN.unpair hq
  exact ⟨hN, h1 _ (fun _ ↦ hN.inside) (.elem hN.toElemModel) ha,
    h2 _ (fun _ ↦ hN.inside) (.elem hN.toElemModel) hb, ⟨h3, h4, h5, h6, h7, h8, h9, h10⟩, h11,
    h12, h13⟩

end Frame

namespace Frame.Suits

variable {h : Frame B C α γ e W.carrier F δ} {hL : Layers Q δ L}
  {hL₁ : Layers (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁} (hN : h.Suits hL hL₁ θ N)
include hN

/-- The setting for the inner order. -/
theorem inner : Setting B C α γ e W.carrier F (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁
    {y | y ∈ N} ((L₁ δ).P ∩ N) {base Q.one} :=
  h.setting hL₁ hN.adequate' ⟨fun _ ↦ ZFSet.mem_inter, genericIn_point h.ordinal hL₁ hN.one⟩
    (inter_mem (L₁ δ).P_mem hN.model.internal) (singleton_mem (pair_mem Q.one_mem (empty_mem _)))

/-- The setting for the layered order over `Q`. -/
theorem outer (hk₀ : k₀ ∈ W.carrier) (hg : GenericIn (L ∅) {y | y ∈ N} k₀) :
    Setting B C α γ e W.carrier F Q δ L {y | y ∈ N} ((L δ).P ∩ N) k₀ :=
  h.setting hL hN.adequate ⟨fun _ ↦ ZFSet.mem_inter, hg⟩
    (inter_mem (L δ).P_mem hN.model.internal) hk₀

/-- The largest condition of the inner order is generic over the submodel. -/
theorem master : IsNGenericIn W.carrier (L₁ δ) N (L₁ δ).one := by
  have hδ := ZFSet.mem_insert δ δ
  refine ⟨(L₁ δ).one_mem_P, fun D hD hs hd p hp ↦ ?_⟩
  obtain ⟨G, hG, hF, k, hk, hpk⟩ := h.exists_inner_realization hL₁ hp.mem_left
  obtain ⟨k', -, hk'⟩ := hN.inner.exists_true_top hG hF hδ
  obtain ⟨a, ha, haD⟩ := (hN.inner.generic_true δ hδ hN.length G hG hF k' hk').meets D hD ⟨hs, hd⟩
  have hak : a ∈ k := hk'.mono hk (fun y _ hy ↦ (ZFSet.mem_inter.mp hy).1) (fun _ h ↦ h)
    (fun _ h ↦ h) ha
  have haN := (hk'.sub hL₁ h.ordinal hN.inner.begin hδ ha).2
  exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haN⟩,
    (h.innerTrue_generic hL₁ hG hF hk).toIsFilter.compat hpk hak⟩

variable (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F)
  (hk₁ : InnerTrue B C α e δ Q L₁ G k₁) (hg : IsGeneric (L₁ δ) {x | x ∈ k₁})

include hG hF hk₁ in
/-- The lifted submodel is elementary. -/
theorem lift : ElemModel (W.extend (L₁ δ) hg).carrier θ
    (genericSubmodel (L₁ δ) N {x | x ∈ k₁}) := by
  have hm := hN.model.toElemModel
  have ht : HThetaSize (W.extend (L₁ δ) hg).carrier θ :=
    ⟨subset_genericExtension _ hg.one_mem hm.mem,
      isRegularCardinalIn_of_mem_heredCardLtIn W (L₁ δ) hm.mem hm.regular hm.omega
        (hm.member hN.embedding.points) hg, (h.aleph1_eq hL₁ hG hF hk₁ hg).symm ▸ hm.large⟩
  exact genericSubmodel_elem W (L₁ δ) hm (hm.member hN.power) hN.embedding.points
    hN.embedding.order hN.master hg hg.one_mem ht

/-- The largest condition of the inner order belongs to the submodel. -/
theorem inner_one : (L₁ δ).one ∈ N := by
  rw [hL₁.one δ (ZFSet.mem_insert _ _)]
  exact hN.one

include hg in
/-- The trace of the generic filter is generic over the submodel. -/
theorem trace : IsElemGeneric (L₁ δ) N {p | p ∈ {x | x ∈ k₁} ∧ p ∈ N} :=
  isElemGeneric_of_isNGenericIn hN.model.toElemModel hN.embedding.points hN.embedding.order
    hN.inner_one hN.master hg hg.one_mem

include hg in
/-- The lifted submodel contains the submodel and has no other sets of the intermediate model. -/
theorem ground_iff : x ∈ genericSubmodel (L₁ δ) N {x | x ∈ k₁} ∧ x ∈ W.carrier ↔ x ∈ N :=
  genericSubmodel_inter_ground W (L₁ δ) hN.model.toElemModel
    (hN.model.member hN.power) hN.embedding.points hN.embedding.order hN.inner_one hg
    (hN.trace hg)

/-- **Transfer.** Let `k₀` be a filter of the intermediate model on the first order that is
generic over a suitable submodel `N`, and let `c ∈ k₀` be a reduction of `x`. For some generic
filter of the iteration, the true conditions of the layered order contain `x`, and they meet all
dense sets of the quotient in the lifted submodel. -/
theorem transfer (hk₀ : k₀ ∈ W.carrier) (hg₀ : GenericIn (L ∅) {y | y ∈ N} k₀) (hc : c ∈ k₀)
    (hx : x ∈ (L δ).P) (hxN : x ∈ N) (hr : Reduces L ∅ δ c x) :
    ∃ G, IsGeneric (B.poset h.last) G ∧ B.res G γ = F ∧ ∃ k₁, InnerTrue B C α e δ Q L₁ G k₁ ∧
      ∃ hg : IsGeneric (L₁ δ) {x | x ∈ k₁}, ∃ k ∈ (W.extend (L₁ δ) hg).carrier, x ∈ k ∧ k₀ ⊆ k ∧
        (∀ q, base q ∈ k → base q ∈ k₀) ∧
        (∀ r ∈ (L₁ δ).P, r ∈ k → r ∈ k₁) ∧ GenericIn (L δ) {y | y ∈ N} k ∧
          ElemModel (W.extend (L₁ δ) hg).carrier θ (genericSubmodel (L₁ δ) N {x | x ∈ k₁}) ∧
          MeetsBelow ((h.embedding hL hL₁).quotient hg)
            {x | x ∈ genericSubmodel (L₁ δ) N {x | x ∈ k₁}} {x | x ∈ k} := by
  have ho := h.ordinal
  have hδ := ZFSet.mem_insert δ δ
  have hs := hN.outer hk₀ hg₀
  obtain ⟨G₀, hG₀, hF₀⟩ := h.exists_generic
  obtain ⟨G, hG, hF, k, hk, hkg, hxk⟩ := hs.exists_realization hδ hN.length hG₀ hF₀ hc hx hxN hr
  obtain ⟨k₁, -, hk₁⟩ := h.exists_innerTrue hL₁ hG hF
  have hg := h.innerTrue_generic hL₁ hG hF hk₁
  obtain ⟨k', -, hk'⟩ := hN.inner.exists_true_top hG hF hδ
  have hkg' := hN.inner.generic_true δ hδ hN.length G hG hF k' hk'
  have hzero (y) (hy : y ∈ k₀) (hyP : y ∈ (L₁ δ).P) : y ∈ ({base Q.one} : ZFSet.{u}) := by
    obtain ⟨q, -, rfl⟩ := hL.of_zero ho (hg₀.sub y hy).1
    rw [hL₁.eq_base hδ hyP]
    exact ZFSet.mem_singleton.mpr rfl
  have hmono (j) (hj : j ∈ δ) := hL₁.sub_last ho (ZFSet.mem_insert_of_mem _ hj)
  have h1 (r) (hrP : r ∈ (L₁ δ).P) (hrk : r ∈ k) : r ∈ k₁ :=
    hk.inner (N := W.carrier) hL₁ hk₁
      (fun x hx ↦ hN.model.inside (ZFSet.mem_inter.mp hx).2)
      (fun x ↦ ⟨fun hx ↦ ⟨hx, trans (L₁ δ).P_mem hx⟩, And.left⟩) hzero hmono r hrk hrP
  -- true conditions of the inner order in the submodel are true for the outer order
  have h2 (r) (hrk : r ∈ k') : r ∈ k := hk'.mono hk (fun y _ hy ↦ by
    obtain ⟨hy, hyN⟩ := ZFSet.mem_inter.mp hy
    exact ZFSet.mem_inter.mpr ⟨(h.subOrder hL hL₁ δ hδ).sub hy, hyN⟩) (fun y hy ↦ by
      rw [ZFSet.mem_singleton.mp hy, ← hL.one ∅ (zero_stage ho)]
      exact hg₀.one) (fun _ h ↦ h) hrk
  have h3 (r) (hrk : r ∈ k') : r ∈ k₁ := hk'.mono hk₁ (fun y _ hy ↦ (ZFSet.mem_inter.mp hy).1)
    (fun _ h ↦ h) (fun _ h ↦ h) hrk
  have h4 (r) (hrP : r ∈ (L₁ δ).P) (hrN : r ∈ N) (hrk : r ∈ k₁) : r ∈ k' := by
    obtain ⟨D, hD, hDr⟩ := hN.adequate'.cone δ hδ hN.length r hrP hrN
    obtain ⟨q, hq, hqD⟩ := hkg'.meets D hD ⟨fun q hq ↦ ((hDr q).mp hq).1, fun p hp ↦ by
      by_cases hc : ∃ s ∈ (L₁ δ).P, (L₁ δ).Le s p ∧ (L₁ δ).Le s r
      · obtain ⟨s, hs, h5, h6⟩ := hc
        exact ⟨s, (hDr s).mpr ⟨hs, .inl h6⟩, h5⟩
      push Not at hc
      exact ⟨p, (hDr p).mpr ⟨hp, .inr hc⟩, (L₁ δ).le_refl p hp⟩⟩
    rcases ((hDr q).mp hqD).2 with hle | hno
    · exact hkg'.upward q hq r hrN hle
    obtain ⟨s, hs, h5, h6⟩ := hg.directed (h3 q hq) hrk
    exact (hno s (hg.subset hs) h5 h6).elim
  have hkm : k ∈ (W.extend (L₁ δ) hg).carrier := by
    obtain ⟨k'', hk'', hkt⟩ := hs.exists_true_top hG hF hδ
    rw [h.extend_innerTrue hL₁ hG hF hk₁ hg, hk.unique hL ho hs.begin hkt hδ fun _ _ _ _ ↦ Iff.rfl]
    exact hk''
  refine ⟨G, hG, hF, k₁, hk₁, hg, k, hkm, hxk, fun y hy ↦ (hk y).mpr (.inl hy), fun q hq ↦ ?_,
    h1, hkg, hN.lift hG hF hk₁ hg, ?_⟩
  · rcases (hk _).mp hq with hq | ⟨-, _, -, _, -, _, -, _, he, -⟩
    · exact hq
    exact (base_ne_top he).elim
  refine meetsBelow_quotient hg hN.model.toElemModel (hN.lift hG hF hk₁ hg) hN.embedding
    (fun y hy ↦ ((hN.ground_iff hg).mpr hy).1) (fun y hy hyW ↦ (hN.ground_iff hg).mp ⟨hy, hyW⟩)
    (hN.trace hg) hkg fun r hrP hrN ↦ ?_
  rw [h.embedding_apply hL hL₁ hrP]
  exact ⟨h1 r hrP, fun hr ↦ h2 r (h4 r hrP hrN hr)⟩

assert_standard_axioms transfer

end Frame.Suits

end TopologyByExample.Forcing.Hechler
