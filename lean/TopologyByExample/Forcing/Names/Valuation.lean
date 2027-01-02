/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Rank
public import TopologyByExample.Forcing.Names.Check
public import TopologyByExample.Forcing.Poset.Generic

/-!
# The generic extension

The value of a name under a filter `G` and the generic extension `M[G]`, the class of all values of
names in `M`. It is transitive, contains `M` and `G`, and is countable if `M` is. The file also
gives names for unordered and ordered pairs and for unions.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The union name entry lemma was written by Codex (OpenAI's AI model) working under his direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Auxiliary `Small` instance for the filtered set of pairs active under `G`. -/
instance small_val_sub (G : Set ZFSet.{u}) (τ : ZFSet.{u}) :
    Small.{u} { z : ZFSet.{u} // z ∈ τ ∧ ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ G } :=
  small_of_injective
    (f := fun z : { z : ZFSet.{u} // z ∈ τ ∧ ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ G } =>
      (⟨z.val, z.property.1⟩ : τ))
    (fun _ _ h => Subtype.ext (Subtype.mk.inj h))

/-- Valuation `τ^G` of a `P`-name `τ` under a filter `G`. -/
def val (G : Set ZFSet.{u}) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun z : { z : ZFSet.{u} // z ∈ τ ∧ ∃ σ p, z = ZFSet.pair σ p ∧ p ∈ G } =>
    val G (Classical.choose z.property.2))
termination_by τ.rank
decreasing_by
  obtain ⟨p, hpair, _⟩ := Classical.choose_spec z.property.2
  exact rank_lt_of_pair_mem_left (hpair ▸ z.property.1)

theorem mem_val {G : Set ZFSet.{u}} {τ x : ZFSet.{u}} :
    x ∈ val G τ ↔ ∃ σ p, ZFSet.pair σ p ∈ τ ∧ p ∈ G ∧ val G σ = x := by
  rw [val, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨z, hzτ, hex⟩, rfl⟩
    obtain ⟨p, hpair, hpG⟩ := Classical.choose_spec hex
    exact ⟨Classical.choose hex, p, hpair ▸ hzτ, hpG, rfl⟩
  · rintro ⟨σ, p, hmem, hpG, rfl⟩
    have hex : ∃ σ' p', ZFSet.pair σ p = ZFSet.pair σ' p' ∧ p' ∈ G := ⟨σ, p, rfl, hpG⟩
    refine ⟨⟨ZFSet.pair σ p, hmem, hex⟩, ?_⟩
    obtain ⟨p', hpair, _⟩ := Classical.choose_spec hex
    obtain ⟨hσeq, _⟩ := ZFSet.pair_inj.mp hpair
    exact congrArg (val G) hσeq.symm

theorem val_empty (G : Set ZFSet.{u}) : val G ∅ = ∅ := by
  ext x
  simp only [mem_val, ZFSet.notMem_empty, false_and, exists_const]

theorem val_check {G : Set ZFSet.{u}} {one : ZFSet.{u}} (hone : one ∈ G) (x : ZFSet.{u}) :
    val G (check one x) = x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    ext z
    rw [mem_val]
    constructor
    · rintro ⟨σ, p, hmem, _, rfl⟩
      obtain ⟨y, hyx, hpair⟩ := mem_check.mp hmem
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair
      rwa [ih y hyx]
    · intro hzx
      exact ⟨check one z, one, mem_check.mpr ⟨z, hzx, rfl⟩, hone, ih z hzx⟩

theorem val_gDot {M : Set ZFSet.{u}} [TransitiveZF M] {poset : ForcingPoset M}
    {G : Set ZFSet.{u}} (hG : IsFilter poset G) :
    val G (gDot poset.P poset.one) = genericSet poset G := by
  ext x
  rw [mem_val, mem_genericSet hG.subset]
  constructor
  · rintro ⟨σ, p, hmem, hpG, rfl⟩
    obtain ⟨p', _, hpair⟩ := mem_gDot.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rwa [val_check hG.one_mem]
  · intro hxG
    exact ⟨check poset.one x, x, mem_gDot.mpr ⟨x, hG.subset hxG, rfl⟩, hxG,
      val_check hG.one_mem x⟩

/-- Rank never increases under valuation: `(val G τ).rank ≤ τ.rank`. -/
theorem rank_val_le (G : Set ZFSet.{u}) (τ : ZFSet.{u}) : (val G τ).rank ≤ τ.rank := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    rw [ZFSet.rank_le_iff]
    intro x hx
    obtain ⟨σ, p, hmem, _, rfl⟩ := mem_val.mp hx
    have hlt : σ.rank < τ.rank := rank_lt_of_pair_mem_left hmem
    exact (ih σ.rank (hr ▸ hlt) σ rfl).trans_lt (hr ▸ hlt)

/-- The generic extension `M[G] = { τ^G | τ ∈ M, IsName P τ }`. -/
def genericExtension (M : Set ZFSet.{u}) (P : ZFSet.{u}) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { x : ZFSet.{u} | ∃ τ ∈ M, IsName P τ ∧ val G τ = x }

/-- `M[G]` is a transitive class whenever `M` is transitive. -/
theorem isTransitiveClass_genericExtension {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    (P : ZFSet.{u}) (G : Set ZFSet.{u}) :
    IsTransitiveClass (genericExtension M P G) := by
  rintro x y ⟨τ, hτM, hτName, rfl⟩ hyx
  obtain ⟨σ, p, hmem, _, rfl⟩ := mem_val.mp hyx
  have hσM : σ ∈ M :=
    hM (hM (hM hτM hmem) (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  exact ⟨σ, hσM, (hτName.of_pair_mem hmem).1, rfl⟩

/-- The ground model `M` is a subset of `M[G]`. -/
theorem subset_genericExtension {M : Set ZFSet.{u}} [TransitiveZF M] (poset : ForcingPoset M)
    {G : Set ZFSet.{u}} (hone : poset.one ∈ G) :
    M ⊆ genericExtension M poset.P G :=
  fun x hxM => ⟨check poset.one x, check_mem poset.one_mem hxM,
    isName_check poset.one_mem_P x, val_check hone x⟩

/-- The generic filter (as a `ZFSet`) belongs to `M[G]`. -/
theorem genericSet_mem_genericExtension {M : Set ZFSet.{u}} [TransitiveZF M]
    (poset : ForcingPoset M) {G : Set ZFSet.{u}} (hG : IsFilter poset G) :
    genericSet poset G ∈ genericExtension M poset.P G :=
  ⟨gDot poset.P poset.one, gDot_mem poset, isName_gDot poset.one_mem_P, val_gDot hG⟩

/-- If `M` is countable, then `M[G]` is countable. -/
theorem countable_genericExtension {M : Set ZFSet.{u}} (hM : M.Countable)
    (P : ZFSet.{u}) (G : Set ZFSet.{u}) :
    (genericExtension M P G).Countable := by
  have hsub : genericExtension M P G ⊆ val G '' M := by
    rintro x ⟨τ, hτM, _, rfl⟩
    exact ⟨τ, hτM, rfl⟩
  exact (hM.image (val G)).mono hsub

/-- Simple name constructors used for Pairing and Union in `M[G]`. -/
def upairName (one σ τ : ZFSet.{u}) : ZFSet.{u} :=
  {ZFSet.pair σ one, ZFSet.pair τ one}

theorem isName_upairName {P one σ τ : ZFSet.{u}} (hone : one ∈ P)
    (hσ : IsName P σ) (hτ : IsName P τ) : IsName P (upairName one σ τ) := by
  rw [isName_iff]
  intro z hz
  rcases ZFSet.mem_pair.mp hz with rfl | rfl
  · exact ⟨σ, one, rfl, hone, hσ⟩
  · exact ⟨τ, one, rfl, hone, hτ⟩

theorem val_upairName {G : Set ZFSet.{u}} {one σ τ : ZFSet.{u}} (hone : one ∈ G) :
    val G (upairName one σ τ) = {val G σ, val G τ} := by
  ext x
  rw [mem_val, ZFSet.mem_pair]
  constructor
  · rintro ⟨η, p, hmem, _, rfl⟩
    rcases ZFSet.mem_pair.mp hmem with h | h <;>
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h
      simp
  · rintro (rfl | rfl)
    · exact ⟨σ, one, ZFSet.mem_pair.mpr (Or.inl rfl), hone, rfl⟩
    · exact ⟨τ, one, ZFSet.mem_pair.mpr (Or.inr rfl), hone, rfl⟩

/-- Union name `⋃̃ τ = { ⟨π, r⟩ | ∃ σ p q, ⟨σ, p⟩ ∈ τ ∧ ⟨π, q⟩ ∈ σ ∧ r ≤ p ∧ r ≤ q }`. -/
def unionName {M : Set ZFSet.{u}} [TransitiveZF M] (poset : ForcingPoset M)
    (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep
    (fun π r => ∃ σ ∈ dom τ, ∃ p ∈ poset.P, ∃ q ∈ poset.P,
      ZFSet.pair σ p ∈ τ ∧ ZFSet.pair π q ∈ σ ∧ poset.Le r p ∧ poset.Le r q)
    (tc τ) poset.P

theorem unionName_mem {M : Set ZFSet.{u}} [TransitiveZF M] (poset : ForcingPoset M)
    {τ : ZFSet.{u}} (hτM : τ ∈ M) : unionName poset τ ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDef : Definable2 M (fun π r =>
      ∃ σ ∈ dom τ, ∃ p ∈ poset.P, ∃ q ∈ poset.P,
        ZFSet.pair σ p ∈ τ ∧ ZFSet.pair π q ∈ σ ∧ poset.Le r p ∧ poset.Le r q) :=
    (Delta0Pred.bex_const hTrans (dom_mem hτM)
      (Delta0Pred.bex_const hTrans poset.P_mem
        (Delta0Pred.bex_const hTrans poset.P_mem
          ((Delta0Pred.pair_mem_const hTrans hNe hτM 2 1).and
            ((Delta0Pred.pair_mem hTrans hNe 3 0 2).and
              ((poset.delta0_le 4 1).and (poset.delta0_le 4 0))))))).toDefinable
  exact TransitiveModel.pairSep_mem hDef (tc_mem hτM) poset.P_mem

theorem isName_unionName {M : Set ZFSet.{u}} [TransitiveZF M] (poset : ForcingPoset M)
    {τ : ZFSet.{u}} (hτ : IsName poset.P τ) : IsName poset.P (unionName poset τ) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨π, _, r, hrP, rfl, σ, _, p, _, q, _, hστ, hπσ, _, _⟩ := ZFSet.mem_pairSep.mp hz
  have hσ := (hτ.of_pair_mem hστ).1
  exact ⟨π, r, rfl, hrP, (hσ.of_pair_mem hπσ).1⟩

/-- Entry criterion for a union name, independent of its transitive-closure bound. -/
theorem entry_unionName {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
    {π r τ : ZFSet.{u}} :
    ZFSet.pair π r ∈ unionName P τ ↔
      ∃ σ p q, ZFSet.pair σ p ∈ τ ∧ ZFSet.pair π q ∈ σ ∧ P.Le r p ∧ P.Le r q := by
  constructor
  · intro h
    obtain ⟨_, _, _, _, he, σ, _, p, _, q, _, hστ, hπσ, hrp, hrq⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨σ, p, q, hστ, hπσ, hrp, hrq⟩
  · rintro ⟨σ, p, q, hστ, hπσ, hrp, hrq⟩
    have hπU : π ∈ tc τ := by
      have htc := isTransitive_tc τ
      have h1 : ZFSet.pair σ p ∈ tc τ := subset_tc τ hστ
      have h2 : ({σ} : ZFSet.{u}) ∈ tc τ := htc.mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl)) h1
      have h3 : σ ∈ tc τ := htc.mem_trans (ZFSet.mem_singleton.mpr rfl) h2
      have h4 : ZFSet.pair π q ∈ tc τ := htc.mem_trans hπσ h3
      have h5 : ({π} : ZFSet.{u}) ∈ tc τ := htc.mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl)) h4
      exact htc.mem_trans (ZFSet.mem_singleton.mpr rfl) h5
    exact pair_mem_pairSep.mpr ⟨hπU, hrp.mem_left, σ, mem_dom.mpr ⟨p, hστ⟩, p,
      hrp.mem_right, q, hrq.mem_right, hστ, hπσ, hrp, hrq⟩

theorem val_unionName {M : Set ZFSet.{u}} [TransitiveZF M] {poset : ForcingPoset M}
    {G : Set ZFSet.{u}} (hG : IsFilter poset G) {τ : ZFSet.{u}} :
    val G (unionName poset τ) = ZFSet.sUnion (val G τ) := by
  ext x
  rw [mem_val, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨π, r, hmem, hrG, rfl⟩
    obtain ⟨σ, p, q, hστ, hπσ, hrp, hrq⟩ := entry_unionName.mp hmem
    refine ⟨val G σ, mem_val.mpr ⟨σ, p, hστ, hG.upward hrG hrp.mem_right hrp, rfl⟩,
      mem_val.mpr ⟨π, q, hπσ, hG.upward hrG hrq.mem_right hrq, rfl⟩⟩
  · rintro ⟨y, hy, hxy⟩
    obtain ⟨σ, p, hστ, hpG, rfl⟩ := mem_val.mp hy
    obtain ⟨π, q, hπσ, hqG, rfl⟩ := mem_val.mp hxy
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    exact ⟨π, r, entry_unionName.mpr ⟨σ, p, q, hστ, hπσ, hrp, hrq⟩, hrG, rfl⟩

/-- If `K' ∩ P_β = K` and `τ` is a `P_β`-name, then `val K' τ = val K τ`. -/
theorem val_eq_of_inter_eq {Pβ : ZFSet.{u}} {K K' : Set ZFSet.{u}}
    (hInter : { p | p ∈ K' ∧ p ∈ Pβ } = K) {τ : ZFSet.{u}} (hτ : IsName Pβ τ) :
    val K' τ = val K τ := by
  have hAux : ∀ (o : Ordinal.{u}) (τ : ZFSet.{u}), τ.rank = o → IsName Pβ τ →
      val K' τ = val K τ := fun o =>
    WellFounded.induction (C := fun o => ∀ τ : ZFSet.{u}, τ.rank = o → IsName Pβ τ →
        val K' τ = val K τ) (wellFounded_lt (α := Ordinal.{u})) o (fun o ih τ hr hτ => by
      ext x; rw [mem_val, mem_val]
      refine exists_congr fun σ => exists_congr fun p => and_congr_right fun hσp => ?_
      obtain ⟨σ', p', hpq, hpPβ, hσName⟩ := (isName_iff.mp hτ) _ hσp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hpIff : p ∈ K' ↔ p ∈ K := by
        constructor
        · intro hp; rw [← hInter]; exact ⟨hp, hpPβ⟩
        · intro hp; rw [← hInter] at hp; exact hp.1
      have hσLt : σ.rank < o := by
        rw [← hr]
        have h1 : σ ∈ ({σ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        have h2 : ({σ} : ZFSet.{u}) ∈ ZFSet.pair σ p := by unfold ZFSet.pair; simp
        exact lt_trans (lt_trans (ZFSet.rank_lt_of_mem h1) (ZFSet.rank_lt_of_mem h2))
          (ZFSet.rank_lt_of_mem hσp)
      rw [ih σ.rank hσLt σ rfl hσName]
      exact and_congr_left fun _ => hpIff)
  exact hAux τ.rank τ rfl hτ

/-! ### Ordered pairs -/

/-- Ordered pair name `opairName one σ τ` evaluating to `ZFSet.pair (val G σ) (val G τ)`. -/
def opairName (one σ τ : ZFSet.{u}) : ZFSet.{u} :=
  upairName one (upairName one σ σ) (upairName one σ τ)

theorem isName_opairName {P one σ τ : ZFSet.{u}} (hone : one ∈ P)
    (hσ : IsName P σ) (hτ : IsName P τ) : IsName P (opairName one σ τ) :=
  isName_upairName hone (isName_upairName hone hσ hσ) (isName_upairName hone hσ hτ)

theorem opairName_mem {M : Set ZFSet.{u}} [TransitiveZF M] {one σ τ : ZFSet.{u}}
    (hone : one ∈ M) (hσ : σ ∈ M) (hτ : τ ∈ M) :
    opairName one σ τ ∈ M :=
  TransitiveModel.upair_mem
    (TransitiveModel.pair_mem
      (TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ hone)
        (TransitiveModel.pair_mem hσ hone)) hone)
    (TransitiveModel.pair_mem
      (TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ hone)
        (TransitiveModel.pair_mem hτ hone)) hone)

theorem val_opairName {G : Set ZFSet.{u}} {one σ τ : ZFSet.{u}} (hone : one ∈ G) :
    val G (opairName one σ τ) = ZFSet.pair (val G σ) (val G τ) := by
  unfold opairName
  rw [val_upairName hone, val_upairName hone, val_upairName hone, ZFSet.pair_eq_singleton]
  rfl

end TopologyByExample.Forcing
