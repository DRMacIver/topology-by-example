/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferCompat
public import TopologyByExample.Forcing.Boolean.Quotient.Density
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferRead
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The later part of an iteration as an extension by the inner layered order

The true conditions of the inner layered order form a filter that is generic over the intermediate
model `W`. The generic filter of the iteration can be read from it, so the extension of `W` by the
true conditions is the final model of the iteration. The layered order over `Q` has a quotient in
this extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book Elementary UniversalBaire

variable {V W : CTM.{u}} {B : Book V} {C α γ e : ZFSet.{u}} {F G : Set ZFSet.{u}}
  {Q : ForcingPoset W.carrier} {δ : ZFSet.{u}} {L L₁ : ZFSet.{u} → ForcingPoset W.carrier}
  {k r x : ZFSet.{u}}

/-- The set `k` consists of the conditions of the inner layered order that are true for the
generic filter `G` of the iteration. -/
@[expose] def InnerTrue (B : Book V)
    (C α e δ : ZFSet.{u}) (Q : ForcingPoset W.carrier) (L₁ : ZFSet.{u} → ForcingPoset W.carrier)
    (G : Set ZFSet.{u}) (k : ZFSet.{u}) : Prop :=
  TrueSet (L₁ δ).P {base Q.one} (stemsOf B C e α G) δ k

/-- The inclusion of the inner layered order. -/
private theorem exists_inclusion {P₁ P : ForcingPoset W.carrier} (h : SubOrder P₁ P) :
    ∃ f ∈ W.carrier, ZFSet.IsFunc P₁.P P.P f ∧ ∀ p ∈ P₁.P, apply f p = p :=
  exists_selector_of_definable P₁.P_mem P.P_mem (P := fun p y ↦ y = p) (by zfdef)
    fun p hp ↦ ⟨p, h.sub hp, rfl⟩

namespace Frame

variable (h : Frame B C α γ e W.carrier F δ) (hL : Layers Q δ L)
  (hL₁ : Layers (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁)

/-- The inner layered order is completely embedded in the layered order over `Q`. -/
noncomputable def embedding : CompleteEmbedding (L₁ δ) (L δ) :=
  have hs := h.subOrder hL hL₁ δ (ZFSet.mem_insert _ _)
  have hf := (exists_inclusion hs).choose_spec
  { fn := (exists_inclusion hs).choose
    fn_mem := hf.1
    isFunc := hf.2.1
    map_one := by
      rw [hf.2.2 _ (L₁ δ).one_mem_P, hL.one δ (ZFSet.mem_insert _ _),
        hL₁.one δ (ZFSet.mem_insert _ _)]
      rfl
    mono := fun p hp q hq hle ↦ by
      rw [hf.2.2 p hp, hf.2.2 q hq]
      exact (hs.le_iff p hp q hq).mpr hle
    incompat := fun p hp q hq hn hc ↦ by
      rw [hf.2.2 p hp, hf.2.2 q hq] at hc
      exact hn (h.compat_inner hL hL₁ hp hq hc)
    reduction := fun p hp ↦ by
      obtain ⟨r, hr, hc⟩ := hs.reduce p hp
      exact ⟨r, hr, fun q hq hle ↦ by
        rw [hf.2.2 q hq]
        exact hc q hq hle⟩ }

theorem embedding_apply (hr : r ∈ (L₁ δ).P) : apply (h.embedding hL hL₁).fn r = r :=
  (exists_inclusion (h.subOrder hL hL₁ δ (ZFSet.mem_insert _ _))).choose_spec.2.2 r hr

/-- The conditions of the quotient. -/
theorem mem_quotient {K : Set ZFSet.{u}} (hK : IsGeneric (L₁ δ) K) :
    x ∈ ((h.embedding hL hL₁).quotient hK).P ↔ x ∈ (L δ).P ∧ ∀ r ∈ K, (L δ).Compat r x := by
  rw [CompleteEmbedding.mem_quotient]
  refine and_congr_right fun _ ↦ forall₂_congr fun r hr ↦ ?_
  rw [h.embedding_apply hL hL₁ (hK.subset hr)]

/-- The conditions of `Q` belong to the quotient. -/
theorem base_mem_quotient {K : Set ZFSet.{u}} (hK : IsGeneric (L₁ δ) K) {s : ZFSet.{u}}
    (hs : s ∈ Q.P) : base s ∈ ((h.embedding hL hL₁).quotient hK).P :=
  (h.mem_quotient hL hL₁ hK).mpr ⟨hL.base_mem (ZFSet.mem_insert _ _) hs, fun _ hr ↦
    (h.compat_base hL hL₁ hs (hK.subset hr)).symm⟩

include h hL₁

/-- The setting for the inner order and the whole model. -/
theorem inner_setting : Setting B C α γ e W.carrier F
    (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁ W.carrier (L₁ δ).P {base Q.one} := by
  have h1 : base Q.one ∈ W.carrier := pair_mem Q.one_mem (empty_mem _)
  obtain ⟨z, hz, hz'⟩ := exists_adequate hL₁ h.length h.ordinal
  exact h.setting hL₁ (hz' _ (fun _ h ↦ h) (.model _) hz)
    ⟨fun x ↦ ⟨fun hx ↦ ⟨hx, trans (L₁ δ).P_mem hx⟩, And.left⟩, genericIn_point h.ordinal hL₁ h1⟩
    (L₁ δ).P_mem (singleton_mem h1)

/-- The true conditions of the inner order belong to the final model. -/
theorem exists_innerTrue (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) :
    ∃ k ∈ B.ext α G, InnerTrue B C α e δ Q L₁ G k :=
  (h.inner_setting hL₁).exists_true_top hG hF (ZFSet.mem_insert _ _)

/-- The true conditions of the inner order form a generic filter over the intermediate model. -/
theorem innerTrue_generic (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F)
    (hk : InnerTrue B C α e δ Q L₁ G k) : IsGeneric (L₁ δ) {x | x ∈ k} := by
  have hg := (h.inner_setting hL₁).generic_true δ (ZFSet.mem_insert _ _) h.length G hG hF k hk
  refine ⟨⟨fun p hp ↦ (hg.sub p hp).1, hg.one, fun p q hp hq hle ↦
    hg.upward p hp q (trans (L₁ δ).P_mem hq) hle, fun p q hp hq ↦ hg.dir p hp q hq⟩,
    fun D hD hd ↦ ?_⟩
  obtain ⟨q, hq, hqD⟩ := hg.meets (ZFSet.sep (· ∈ (L₁ δ).P) D)
    (sep_mem_of_definable (have := (L₁ δ).P_mem; by zfdef) hD)
    ⟨fun x hx ↦ (ZFSet.mem_sep.mp hx).2, fun p hp ↦ by
      obtain ⟨q, hq, hle⟩ := hd p hp
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, hle.mem_left⟩, hle⟩⟩
  exact ⟨q, hq, (ZFSet.mem_sep.mp hqD).1⟩

/-- The final model of the iteration is the extension of the intermediate model by the true
conditions of the inner order. -/
theorem extend_innerTrue (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F)
    (hk : InnerTrue B C α e δ Q L₁ G k) (hg : IsGeneric (L₁ δ) {x | x ∈ k}) :
    (W.extend (L₁ δ) hg).carrier = B.ext α G := by
  have hs := h.inner_setting hL₁
  have := ext_model h.last hG
  have hWG := h.model_subset_ext hG hF
  obtain ⟨k', hk', hkt⟩ := h.exists_innerTrue hL₁ hG hF
  obtain rfl := hk.unique hL₁ h.ordinal hs.begin hkt (ZFSet.mem_insert _ _) fun _ _ _ _ ↦ Iff.rfl
  have hkg : genericSet (L₁ δ) {x | x ∈ k} = k := ZFSet.ext fun x ↦ mem_genericSet hg.subset
  refine (genericExtension_subset_of_mem (L₁ δ) hg.subset hWG (by rwa [hkg])).antisymm ?_
  have hE : TransitiveModel (genericExtension W.carrier (L₁ δ).P {x | x ∈ k}) :=
    (W.extend (L₁ δ) hg).model
  have hkE : k ∈ (W.extend (L₁ δ) hg).carrier := by
    have := genericSet_mem_genericExtension (L₁ δ) hg.toIsFilter
    rwa [hkg] at this
  have hWE : W.carrier ⊆ (W.extend (L₁ δ) hg).carrier := subset_genericExtension (L₁ δ) hg.one_mem
  have hVW : V.carrier ⊆ W.carrier := h.model ▸ subset_ext h.start h.generic
  have hα := hWE (hVW (B.index_mem h.last))
  have heE := hWE (hVW h.e_mem)
  have hδE := hWE h.length
  have hFS : natSeqs.{u} ∈ (W.extend (L₁ δ) hg).carrier := natSeqs_mem
  have h1 : base Q.one ∈ W.carrier := pair_mem Q.one_mem (empty_mem _)
  let T := ZFSet.sep (fun z ↦ ∃ β ∈ α, ∃ s ∈ natSeqs.{u}, z = ZFSet.pair β s ∧
    ∃ j ∈ δ, apply e j = β ∧
    ∃ c ∈ k, ∃ τ ∈ (W.extend (L₁ δ) hg).carrier, top c j s τ ∈ k) (ZFSet.prod α natSeqs)
  have hT : T ∈ (W.extend (L₁ δ) hg).carrier :=
    sep_mem_of_definable (by unfold top; zfdef) (prod_mem hα hFS)
  refine ext_subset h.last hG (hVW.trans hWE) (gset_mem_of_stems h.coded h.last h.start h.sub hG
    (hVW.trans hWE) ?_ hT fun β hβ hγβ s hsF ↦ ?_)
  · rw [hF]
    exact hWE (h.model ▸ gset_mem_ext h.start h.generic)
  obtain ⟨j, hj, rfl⟩ := h.onto β hβ hγβ
  have hj' := ZFSet.mem_insert_of_mem δ hj
  rw [← stemsOf_iff h.last hG]
  constructor
  · intro hz
    obtain ⟨-, β', -, s', -, he, j', hj'δ, hjj, c, -, τ, -, ht⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨heq, rfl⟩ := ZFSet.pair_inj.mp he
    have he : apply e j = β' := heq
    obtain rfl : j' = j := by
      rcases (h.ordinal.mem hj'δ).mem_trichotomous (h.ordinal.mem hj) with hm | hm | hm
      · exact (ZFSet.mem_irrefl _ ((hjj.trans he.symm) ▸ h.mono j hj j' hm)).elim
      · exact hm
      · exact (ZFSet.mem_irrefl _ ((hjj.trans he.symm) ▸ h.mono j' hj'δ j hm)).elim
    exact ((hk.top_iff hL₁ h.ordinal hs.begin).mp ht).2.2.2.1
  · intro hst
    have hb : base Q.one ∈ (L₁ j).P := hL₁.base_mem hj' (ZFSet.mem_singleton.mpr rfl)
    have hbk : base Q.one ∈ k := (hk _).mpr (.inl (ZFSet.mem_singleton.mpr rfl))
    let τ := ZFSet.prod (ZFSet.prod natSeqs.{u} {∅}) {base Q.one}
    have hp {v} (hv : v ∈ natSeqs.{u}) : ZFSet.pair (ZFSet.pair v ∅) (base Q.one) ∈ τ :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, ZFSet.mem_singleton.mpr rfl⟩,
        ZFSet.mem_singleton.mpr rfl⟩
    have hτ : τ ∈ W.carrier := prod_mem (prod_mem natSeqs_mem (singleton_mem (empty_mem _)))
      (singleton_mem h1)
    have hn : TotalName (L₁ j) τ := by
      refine ⟨fun z hz ↦ ?_, fun v hv c hc ↦ ⟨c, hc, (L₁ j).le_refl c hc, _, hb, ?_, ∅,
        ZFSet.omega_zero, hp hv⟩⟩
      · obtain ⟨a, ha, b, hb', rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨v, hv, m, hm, rfl⟩ := ZFSet.mem_prod.mp ha
        rw [ZFSet.mem_singleton.mp hm, ZFSet.mem_singleton.mp hb']
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, ZFSet.omega_zero⟩, hb⟩
      · have := (L₁ j).le_one c hc
        rwa [hL₁.one j hj'] at this
    have ht : top (base Q.one) j s τ ∈ k := (hk.top_iff hL₁ h.ordinal hs.begin).mpr
      ⟨hL₁.top_mem (ZFSet.mem_insert _ _) hj hb hsF hτ hn, hj, hbk, hst, fun v hv a _ _ _ ↦
        ⟨∅, ZFSet.omega_zero, ZFSet.empty_subset _, _, hbk, hp hv⟩⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hsF⟩, _, hβ, s, hsF, rfl, j, hj, rfl, _,
      hbk, τ, hWE hτ, ht⟩

assert_standard_axioms embedding
assert_standard_axioms extend_innerTrue

end Frame

end TopologyByExample.Forcing.Hechler
