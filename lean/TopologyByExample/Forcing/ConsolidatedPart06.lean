/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.Forcing.ConsolidatedPart01
public import TopologyByExample.Forcing.ConsolidatedPart02
public import TopologyByExample.Forcing.ConsolidatedPart04
public import TopologyByExample.Forcing.ConsolidatedPart05

/-!
# `TopologyByExample.Forcing.ConsolidatedPart06`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Forcing.ExtensionZFC
section _Consolidated_001

/-!
# Verification of ZFC in Generic Extensions `M[G]`

This file proves the main theorem of Milestone 2: for any transitive model `M` of ZFC, forcing
poset `poset : ForcingPoset M`, and `M`-generic filter `G`, the generic extension
`M[G] = genericExtension M poset.P G` is a transitive model of all of ZFC containing `M` and `G`,
with the same ordinals as `M`. When `M` is a `CTM`, `M[G]` is bundled as a `CTM` via
`CTM.extend`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Helper Name Constructors -/

/-- Ordered pair name `opairName one σ τ` evaluating to `ZFSet.pair (val G σ) (val G τ)`. -/
def opairName (one σ τ : ZFSet.{u}) : ZFSet.{u} :=
  upairName one (upairName one σ σ) (upairName one σ τ)

theorem isName_opairName {P one σ τ : ZFSet.{u}} (hone : one ∈ P)
    (hσ : IsName P σ) (hτ : IsName P τ) : IsName P (opairName one σ τ) :=
  isName_upairName hone (isName_upairName hone hσ hσ) (isName_upairName hone hσ hτ)

theorem opairName_mem {one σ τ : ZFSet.{u}} (hone : one ∈ M) (hσ : σ ∈ M) (hτ : τ ∈ M) :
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

/-! ### Individual ZFC Axioms in `M[G]` -/

/-- Separation holds in `M[G]`. -/
theorem genericExtension_separation {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ genericExtension M poset.P G) (a : ZFSet.{u})
    (ha : a ∈ genericExtension M poset.P G) :
    ∃ b ∈ genericExtension M poset.P G,
      ∀ x : ZFSet.{u}, x ∈ b ↔
        x ∈ a ∧ Realize (genericExtension M poset.P G) φ (envCons x ρ) := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨τ, hτM, hτName, rfl⟩ := ha
  let ρ' : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
  have hρ'M : ∀ i, ρ' i ∈ M := fun i => (Classical.choose_spec (hρ i)).1
  have hρ'Name : ∀ i, IsName poset.P (ρ' i) := fun i => (Classical.choose_spec (hρ i)).2.1
  have hρ'Val : val G ∘ ρ' = ρ := funext fun i => (Classical.choose_spec (hρ i)).2.2
  -- Build the separation name `{ ⟨σ, p⟩ ∈ dom τ × P | p ⊩* σ ∈ τ ∧ p ⊩* φ(σ, ρ') }`.
  let Psep : ZFSet.{u} → ZFSet.{u} → Prop := fun σ p =>
    ForcesMem poset p σ τ ∧ Forces poset φ p (envCons σ ρ')
  have hPsepDef : Definable2 M Psep := by
    have hMemDef : Definable2 M (fun σ p => ForcesMem poset p σ τ) := by
      have h := (definable3_forcesMem poset).reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)
      exact h.spec hτM
    have hForDef : Definable2 M (fun σ p => Forces poset φ p (envCons σ ρ')) := by
      obtain ⟨ψ, η, hη, hψ⟩ := definable_forces poset φ
      refine ⟨ψ.reindex (fun n =>
        if n = 0 then 2
        else if n = 2 then 0
        else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
        else 2 * (2 * (n / 2) + 1) + 1), interleave ρ' η, interleave_mem hρ'M hη,
        fun ξ hξ => ?_⟩
      rw [realize_reindex]
      have hcomp : interleave ξ (interleave ρ' η) ∘
          (fun n =>
            if n = 0 then 2
            else if n = 2 then 0
            else if n % 2 = 0 then 2 * (2 * (n / 2 - 2)) + 1
            else 2 * (2 * (n / 2) + 1) + 1) =
          interleave (envCons (ξ 1) (envCons (ξ 0) ρ')) η := by
        funext n
        rcases n with _ | _ | _ | m
        · simp [interleave]
        · simp [interleave]
        · simp [interleave]
        · simp only [Function.comp_apply, Nat.add_eq_zero_iff, one_ne_zero, and_false,
            ↓reduceIte, show m + 3 ≠ 2 by omega]
          by_cases hpar : (m + 3) % 2 = 0
          · have hk : (m + 3) / 2 = ((m + 3) / 2 - 2) + 2 := by omega
            simp only [hpar, ↓reduceIte, interleave_odd, interleave_even]
            unfold interleave
            simp only [hpar, ↓reduceIte]
            conv_rhs => rw [hk]
            rfl
          · simp only [hpar, ↓reduceIte, interleave_odd]
            unfold interleave
            simp [hpar]
      rw [hcomp]
      have harg : ∀ i, envCons (ξ 1) (envCons (ξ 0) ρ') i ∈ M := fun i => by
        rcases i with _ | _ | i
        · exact hξ 1
        · exact hξ 0
        · exact hρ'M i
      simpa using hψ (envCons (ξ 1) (envCons (ξ 0) ρ')) harg
    exact hMemDef.and hForDef
  let bName := ZFSet.pairSep Psep (dom τ) poset.P
  have hbNameM : bName ∈ M := TransitiveModel.pairSep_mem hPsepDef (dom_mem hτM) poset.P_mem
  have hbName : IsName poset.P bName := by
    rw [isName_iff]
    intro z hz
    obtain ⟨σ, hσdom, p, hpP, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨q, hσq⟩ := mem_dom.mp hσdom
    exact ⟨σ, p, rfl, hpP, (hτName.of_pair_mem hσq).1⟩
  refine ⟨val G bName, ⟨bName, hbNameM, hbName, rfl⟩, fun x => ?_⟩
  rw [mem_val]
  constructor
  · rintro ⟨σ, p, hmem, hpG, rfl⟩
    obtain ⟨σ', hσdom, p', _, hpair, hFmem, hFφ⟩ := ZFSet.mem_pairSep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨q, hσq⟩ := mem_dom.mp hσdom
    have hσM : σ ∈ M := hTrans (dom_mem hτM) hσdom
    have hσName : IsName poset.P σ := (hτName.of_pair_mem hσq).1
    have hxτ : val G σ ∈ val G τ := (truth_mem hG hσM hτM hσName hτName).mpr ⟨p, hpG, hFmem⟩
    have hM' : ∀ i, envCons σ ρ' i ∈ M := fun i => by
      cases i with | zero => exact hσM | succ i => exact hρ'M i
    have hN' : ∀ i, IsName poset.P (envCons σ ρ' i) := fun i => by
      cases i with | zero => exact hσName | succ i => exact hρ'Name i
    have hφ : Realize (genericExtension M poset.P G) φ (val G ∘ envCons σ ρ') :=
      (truth_lemma hG φ hM' hN').mpr ⟨p, hpG, hFφ⟩
    have hcomp : val G ∘ envCons σ ρ' = envCons (val G σ) ρ := by
      funext i
      cases i with
      | zero => rfl
      | succ i => exact congrFun hρ'Val i
    exact ⟨hxτ, hcomp ▸ hφ⟩
  · rintro ⟨hxτ, hφ⟩
    obtain ⟨σ, q, hσq, hqG, rfl⟩ := mem_val.mp hxτ
    have hσdom : σ ∈ dom τ := mem_dom.mpr ⟨q, hσq⟩
    have hσM : σ ∈ M := hTrans (dom_mem hτM) hσdom
    have hσName : IsName poset.P σ := (hτName.of_pair_mem hσq).1
    obtain ⟨p₁, hp₁G, hp₁⟩ := (truth_mem hG hσM hτM hσName hτName).mp hxτ
    have hcomp : envCons (val G σ) ρ = val G ∘ envCons σ ρ' := by
      funext i
      cases i with
      | zero => rfl
      | succ i => exact (congrFun hρ'Val i).symm
    rw [hcomp] at hφ
    have hM' : ∀ i, envCons σ ρ' i ∈ M := fun i => by
      cases i with | zero => exact hσM | succ i => exact hρ'M i
    have hN' : ∀ i, IsName poset.P (envCons σ ρ' i) := fun i => by
      cases i with | zero => exact hσName | succ i => exact hρ'Name i
    obtain ⟨p₂, hp₂G, hp₂⟩ := (truth_lemma hG φ hM' hN').mp hφ
    obtain ⟨p, hpG, hp₁', hp₂'⟩ := hG.directed hp₁G hp₂G
    refine ⟨σ, p, ZFSet.mem_pairSep.mpr ⟨σ, hσdom, p, hG.subset hpG, rfl,
      hp₁.mono hp₁', hp₂.mono hp₂'⟩, hpG, rfl⟩

/-- Powerset holds in `M[G]` (via nice names + Separation in `M[G]`). -/
theorem genericExtension_powerset {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {a : ZFSet.{u}} (ha : a ∈ genericExtension M poset.P G) :
    ∃ p ∈ genericExtension M poset.P G,
      ∀ y : ZFSet.{u}, y ∈ p ↔ y ∈ genericExtension M poset.P G ∧ y ⊆ a := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨τ, hτM, hτName, rfl⟩ := ha
  -- Superset name: all `M`-subsets of `dom τ × P`, tagged with `poset.one`.
  let U := TransitiveModel.powersetIn M (ZFSet.prod (dom τ) poset.P)
  have hUM : U ∈ M := TransitiveModel.powersetIn_mem
    (TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem)
  let bigName := ZFSet.prod U {poset.one}
  have hbigM : bigName ∈ M :=
    TransitiveModel.prod_mem hUM (TransitiveModel.singleton_mem poset.one_mem)
  have hbigName : IsName poset.P bigName := by
    rw [isName_iff]
    intro z hz
    obtain ⟨ν, hνU, o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton] at ho
    have hνsub : ν ⊆ ZFSet.prod (dom τ) poset.P :=
      ((TransitiveModel.mem_powersetIn
        (TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem)).mp hνU).2
    have hνName : IsName poset.P ν := by
      rw [isName_iff]
      intro w hw
      obtain ⟨σ, hσdom, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (hνsub hw)
      obtain ⟨s, hσs⟩ := mem_dom.mp hσdom
      exact ⟨σ, q, rfl, hqP, (hτName.of_pair_mem hσs).1⟩
    exact ⟨ν, o, rfl, ho ▸ poset.one_mem_P, hνName⟩
  -- Every `y ∈ M[G]` with `y ⊆ val G τ` belongs to `val G bigName`.
  have hcover : ∀ y ∈ genericExtension M poset.P G, y ⊆ val G τ → y ∈ val G bigName := by
    rintro y ⟨η, hηM, hηName, rfl⟩ hsub
    have hFmemDef : Definable2 M (fun σ p => ForcesMem poset p σ η) := by
      have h := (definable3_forcesMem poset).reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)
      exact h.spec hηM
    let ν := ZFSet.pairSep (fun σ p => ForcesMem poset p σ η) (dom τ) poset.P
    have hνM : ν ∈ M := TransitiveModel.pairSep_mem hFmemDef (dom_mem hτM) poset.P_mem
    have hνU : ν ∈ U := (TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem)).mpr ⟨hνM, fun z hz => by
        obtain ⟨σ, hσ, p, hp, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hσ, hp⟩⟩
    have hval_eq : val G ν = val G η := by
      ext z
      rw [mem_val]
      constructor
      · rintro ⟨σ, p, hmem, hpG, rfl⟩
        obtain ⟨σ', hσdom, p', _, hpair, hFmem⟩ := ZFSet.mem_pairSep.mp hmem
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        obtain ⟨q, hσq⟩ := mem_dom.mp hσdom
        exact (truth_mem hG (hTrans (dom_mem hτM) hσdom) hηM
          (hτName.of_pair_mem hσq).1 hηName).mpr ⟨p, hpG, hFmem⟩
      · intro hzη
        obtain ⟨σ, q, hσq, _, rfl⟩ := mem_val.mp (hsub hzη)
        have hσdom : σ ∈ dom τ := mem_dom.mpr ⟨q, hσq⟩
        obtain ⟨p, hpG, hFmem⟩ := (truth_mem hG (hTrans (dom_mem hτM) hσdom) hηM
          (hτName.of_pair_mem hσq).1 hηName).mp hzη
        exact ⟨σ, p, ZFSet.mem_pairSep.mpr ⟨σ, hσdom, p, hG.subset hpG, rfl, hFmem⟩, hpG, rfl⟩
    exact mem_val.mpr ⟨ν, poset.one,
      ZFSet.pair_mem_prod.mpr ⟨hνU, ZFSet.mem_singleton.mpr rfl⟩, hG.one_mem, hval_eq⟩
  -- Separate `{ y ∈ val G bigName | y ⊆ val G τ }` inside `M[G]`.
  let ρ0 : ℕ → ZFSet.{u} := fun _ => val G τ
  have hρ0 : ∀ i, ρ0 i ∈ genericExtension M poset.P G := fun _ => ⟨τ, hτM, hτName, rfl⟩
  obtain ⟨p, hpMG, hp⟩ := genericExtension_separation hG (ZFFormula.subset 0 1) ρ0 hρ0
    (val G bigName) ⟨bigName, hbigM, hbigName, rfl⟩
  have hTransMG := isTransitiveClass_genericExtension hTrans poset.P G
  refine ⟨p, hpMG, fun y => ?_⟩
  rw [hp]
  constructor
  · rintro ⟨hybig, hsub⟩
    have hyMG : y ∈ genericExtension M poset.P G :=
      hTransMG ⟨bigName, hbigM, hbigName, rfl⟩ hybig
    rw [ZFFormula.realize_subset hTransMG hyMG] at hsub
    exact ⟨hyMG, hsub⟩
  · rintro ⟨hyMG, hsub⟩
    refine ⟨hcover y hyMG hsub, ?_⟩
    rw [ZFFormula.realize_subset hTransMG hyMG]
    exact hsub

/-- Collection holds in `M[G]`. -/
theorem genericExtension_collection {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ genericExtension M poset.P G) (a : ZFSet.{u})
    (ha : a ∈ genericExtension M poset.P G)
    (hex : ∀ x ∈ a, ∃ y ∈ genericExtension M poset.P G,
      Realize (genericExtension M poset.P G) φ (envCons x (envCons y ρ))) :
    ∃ b ∈ genericExtension M poset.P G,
      ∀ x ∈ a, ∃ y ∈ b,
        Realize (genericExtension M poset.P G) φ (envCons x (envCons y ρ)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨τ, hτM, hτName, rfl⟩ := ha
  let ρ' : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
  have hρ'M : ∀ i, ρ' i ∈ M := fun i => (Classical.choose_spec (hρ i)).1
  have hρ'Name : ∀ i, IsName poset.P (ρ' i) := fun i => (Classical.choose_spec (hρ i)).2.1
  have hρ'Val : val G ∘ ρ' = ρ := funext fun i => (Classical.choose_spec (hρ i)).2.2
  -- Definable 3-ary relation: `Forces poset φ p (envCons σ (envCons η ρ'))`.
  have hF3 : Definable3 M (fun p σ η =>
      Forces poset φ p (envCons σ (envCons η ρ'))) := by
    obtain ⟨ψ, ξ, hξ, hψ⟩ := definable_forces poset φ
    refine ⟨ψ.reindex (fun n =>
      if n = 0 then 0
      else if n = 2 then 2
      else if n = 4 then 4
      else if n % 2 = 0 then 2 * (2 * (n / 2 - 3)) + 1
      else 2 * (2 * (n / 2) + 1) + 1), interleave ρ' ξ, interleave_mem hρ'M hξ,
      fun ζ hζ => ?_⟩
    rw [realize_reindex]
    have hcomp : interleave ζ (interleave ρ' ξ) ∘
        (fun n =>
          if n = 0 then 0
          else if n = 2 then 2
          else if n = 4 then 4
          else if n % 2 = 0 then 2 * (2 * (n / 2 - 3)) + 1
          else 2 * (2 * (n / 2) + 1) + 1) =
        interleave (envCons (ζ 0) (envCons (ζ 1) (envCons (ζ 2) ρ'))) ξ := by
      funext n
      rcases n with _ | _ | _ | _ | _ | m
      · simp [interleave]
      · simp [interleave]
      · simp [interleave]
      · simp [interleave]
      · simp [interleave]
      · simp only [Function.comp_apply, Nat.add_eq_zero_iff, one_ne_zero, and_false,
          ↓reduceIte, show m + 5 ≠ 2 by omega, show m + 5 ≠ 4 by omega]
        by_cases hpar : (m + 5) % 2 = 0
        · have hk : (m + 5) / 2 = ((m + 5) / 2 - 3) + 3 := by omega
          simp only [hpar, ↓reduceIte, interleave_odd, interleave_even]
          unfold interleave
          simp only [hpar, ↓reduceIte]
          conv_rhs => rw [hk]
          rfl
        · simp only [hpar, ↓reduceIte, interleave_odd]
          unfold interleave
          simp [hpar]
    rw [hcomp]
    have harg : ∀ i, envCons (ζ 0) (envCons (ζ 1) (envCons (ζ 2) ρ')) i ∈ M := fun i => by
      rcases i with _ | _ | _ | i
      · exact hζ 0
      · exact hζ 1
      · exact hζ 2
      · exact hρ'M i
    simpa using hψ (envCons (ζ 0) (envCons (ζ 1) (envCons (ζ 2) ρ'))) harg
  -- Total definable relation `R z η` on `z ∈ dom τ × P`:
  -- if `z = pair σ p` and some name `η₀ ∈ M` satisfies `p ⊩* φ(σ, η₀, ρ')`, then `η` does too.
  let R : ZFSet.{u} → ZFSet.{u} → Prop := fun z η =>
    ∀ σ ∈ dom τ, ∀ p ∈ poset.P, z = ZFSet.pair σ p →
      (∃ η₀ ∈ M, IsName poset.P η₀ ∧ Forces poset φ p (envCons σ (envCons η₀ ρ'))) →
      (IsName poset.P η ∧ Forces poset φ p (envCons σ (envCons η ρ')))
  have hRDef : Definable2 M R := by
    have hNameDef := definable1_isName poset.P_mem
    have hEx0 : DefinablePred M (fun ζ =>
        ∃ η₀ ∈ M, IsName poset.P η₀ ∧
          Forces poset φ (ζ 0) (envCons (ζ 1) (envCons η₀ ρ'))) :=
      DefinablePred.ex (hNameDef.and
        (hF3.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)))
    have hConc : DefinablePred M (fun ζ =>
        IsName poset.P (ζ 3) ∧
          Forces poset φ (ζ 0) (envCons (ζ 1) (envCons (ζ 3) ρ'))) :=
      (hNameDef.reindex (fun | 0 => 3 | n => n)).and
        (hF3.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | n => n))
    exact DefinablePred.ball_const hTrans (dom_mem hτM)
      (DefinablePred.ball_const hTrans poset.P_mem
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.imp (hEx0.imp hConc)))
  let D := ZFSet.prod (dom τ) poset.P
  have hDM : D ∈ M := TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem
  have hRtot : ∀ z ∈ D, ∃ η ∈ M, R z η := by
    intro z hz
    obtain ⟨σ, hσdom, p, hpP, rfl⟩ := ZFSet.mem_prod.mp hz
    by_cases h : ∃ η₀ ∈ M, IsName poset.P η₀ ∧ Forces poset φ p (envCons σ (envCons η₀ ρ'))
    · obtain ⟨η₀, hη₀M, hη₀Name, hη₀F⟩ := h
      refine ⟨η₀, hη₀M, fun σ' _ p' _ hpair _ => ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨hη₀Name, hη₀F⟩
    · refine ⟨∅, TransitiveModel.empty_mem M, fun σ' _ p' _ hpair h' => ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact (h h').elim
  obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hRDef hDM hRtot
  let B' := ZFSet.sep (IsName poset.P) B
  have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable (definable1_isName poset.P_mem) hBM
  let bName := ZFSet.prod B' {poset.one}
  have hbNameM : bName ∈ M :=
    TransitiveModel.prod_mem hB'M (TransitiveModel.singleton_mem poset.one_mem)
  have hbName : IsName poset.P bName := by
    rw [isName_iff]
    intro z hz
    obtain ⟨η, hηB', o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton] at ho
    exact ⟨η, o, rfl, ho ▸ poset.one_mem_P, (ZFSet.mem_sep.mp hηB').2⟩
  refine ⟨val G bName, ⟨bName, hbNameM, hbName, rfl⟩, fun x hx => ?_⟩
  obtain ⟨σ, q, hσq, _, rfl⟩ := mem_val.mp hx
  have hσdom : σ ∈ dom τ := mem_dom.mpr ⟨q, hσq⟩
  have hσM : σ ∈ M := hTrans (dom_mem hτM) hσdom
  have hσName : IsName poset.P σ := (hτName.of_pair_mem hσq).1
  obtain ⟨y, ⟨η₀, hη₀M, hη₀Name, rfl⟩, hy⟩ := hex (val G σ) hx
  have hcomp₀ : envCons (val G σ) (envCons (val G η₀) ρ) =
      val G ∘ envCons σ (envCons η₀ ρ') := by
    funext i
    rcases i with _ | _ | i
    · rfl
    · rfl
    · exact (congrFun hρ'Val i).symm
  rw [hcomp₀] at hy
  have hM₀ : ∀ i, envCons σ (envCons η₀ ρ') i ∈ M := fun
    | 0 => hσM
    | 1 => hη₀M
    | i + 2 => hρ'M i
  have hN₀ : ∀ i, IsName poset.P (envCons σ (envCons η₀ ρ') i) := fun
    | 0 => hσName
    | 1 => hη₀Name
    | i + 2 => hρ'Name i
  obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG φ hM₀ hN₀).mp hy
  obtain ⟨η, hηB, hRη⟩ := hB (ZFSet.pair σ p) (ZFSet.pair_mem_prod.mpr ⟨hσdom, hG.subset hpG⟩)
  have hηM : η ∈ M := hTrans hBM hηB
  obtain ⟨hηName, hηF⟩ := hRη σ hσdom p (hG.subset hpG) rfl ⟨η₀, hη₀M, hη₀Name, hpF⟩
  have hηB' : η ∈ B' := ZFSet.mem_sep.mpr ⟨hηB, hηName⟩
  have hvalMem : val G η ∈ val G bName :=
    mem_val.mpr ⟨η, poset.one, ZFSet.pair_mem_prod.mpr ⟨hηB', ZFSet.mem_singleton.mpr rfl⟩,
      hG.one_mem, rfl⟩
  have hM₁ : ∀ i, envCons σ (envCons η ρ') i ∈ M := fun
    | 0 => hσM
    | 1 => hηM
    | i + 2 => hρ'M i
  have hN₁ : ∀ i, IsName poset.P (envCons σ (envCons η ρ') i) := fun
    | 0 => hσName
    | 1 => hηName
    | i + 2 => hρ'Name i
  have hy₁ := (truth_lemma hG φ hM₁ hN₁).mpr ⟨p, hpG, hηF⟩
  have hcomp₁ : val G ∘ envCons σ (envCons η ρ') =
      envCons (val G σ) (envCons (val G η) ρ) := by
    funext i
    rcases i with _ | _ | i
    · rfl
    · rfl
    · exact congrFun hρ'Val i
  exact ⟨val G η, hvalMem, hcomp₁ ▸ hy₁⟩

/-- `z = upairName one a b` is definable in `M`. -/
theorem definable3_upairName {one : ZFSet.{u}} (hone : one ∈ M) :
    Definable3 M (fun a b z => z = upairName one a b) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  refine (DefinablePred.ex
    (((Delta0Pred.isPair hTrans hNe 2 0 1).spec hone).toDefinable.and
      (DefinablePred.ex
        (((Delta0Pred.isPair hTrans hNe 4 0 1).spec hone).toDefinable.and
          (Delta0Pred.isUPair hTrans hNe 1 0 4).toDefinable)))).of_iff fun ρ hρ => ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨s₁, _, rfl, s₂, _, rfl, hz⟩
    exact hz
  · intro hz
    exact ⟨_, TransitiveModel.pair_mem (hρ 0) hone, rfl,
      _, TransitiveModel.pair_mem (hρ 1) hone, rfl, hz⟩

/-- `z = opairName one a b` is definable in `M`. -/
theorem definable3_opairName {one : ZFSet.{u}} (hone : one ∈ M) :
    Definable3 M (fun a b z => z = opairName one a b) := by
  have hUp := definable3_upairName (M := M) hone
  refine (DefinablePred.ex
    ((hUp.reindex (fun | 0 => 1 | 1 => 1 | 2 => 0 | n => n)).and
      (DefinablePred.ex
        ((hUp.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | n => n)).and
          (hUp.reindex (fun | 0 => 1 | 1 => 0 | 2 => 4 | n => n)))))).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨u₁, _, rfl, u₂, _, rfl, hz⟩
    exact hz
  · intro hz
    have hu₁M := TransitiveModel.upair_mem (TransitiveModel.pair_mem (hρ 0) hone)
      (TransitiveModel.pair_mem (hρ 0) hone)
    have hu₂M := TransitiveModel.upair_mem (TransitiveModel.pair_mem (hρ 0) hone)
      (TransitiveModel.pair_mem (hρ 1) hone)
    exact ⟨_, hu₁M, rfl, _, hu₂M, rfl, hz⟩

private theorem genericExtension_choice_graph {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {τ α g : ZFSet.{u}}
    (hτM : τ ∈ M) (hτName : IsName poset.P τ) (hαM : α ∈ M)
    (hgM : g ∈ M) (hgFunc : ZFSet.IsFunc α (dom τ) g) :
    ∃ h ∈ genericExtension M poset.P G,
      ∀ z, z ∈ h ↔ ∃ ξ σ, ZFSet.pair ξ σ ∈ g ∧ z = ZFSet.pair ξ (val G σ) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDef : Definable2 M (fun p z =>
      ∃ ξ ∈ α, ∃ σ ∈ dom τ, p = ZFSet.pair ξ σ ∧
        z = ZFSet.pair (opairName poset.one (check poset.one ξ) σ) poset.one) := by
    have hCk := definable2_check (M := M) poset.one_mem
    have hOp := definable3_opairName (M := M) poset.one_mem
    have hInner : DefinablePred M (fun ρ =>
        ∃ c ∈ M, c = check poset.one (ρ 1) ∧
        ∃ op ∈ M, op = opairName poset.one c (ρ 0) ∧
        ρ 3 = ZFSet.pair op poset.one) :=
      DefinablePred.ex
        ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
          (DefinablePred.ex
            ((hOp.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
              ((Delta0Pred.isPair hTrans hNe 1 0 6).spec poset.one_mem).toDefinable)))
    refine (DefinablePred.bex_const hTrans hαM
      (DefinablePred.bex_const hTrans (dom_mem hτM)
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and hInner))).of_iff fun ρ _ => ?_
    refine exists_congr fun ξ => and_congr_right fun hξα =>
      exists_congr fun σ => and_congr_right fun hσdom =>
      and_congr_right fun _ => ?_
    have hξM := hTrans hαM hξα
    have hσM := hTrans (dom_mem hτM) hσdom
    constructor
    · rintro ⟨c, _, rfl, op, _, rfl, hz⟩
      exact hz
    · intro hz
      have hcM := check_mem poset.one_mem hξM
      have hopM := opairName_mem poset.one_mem hcM hσM
      exact ⟨_, hcM, rfl, _, hopM, rfl, hz⟩
  have hfun : ∀ p ∈ g, ∃! z, z ∈ M ∧
      ∃ ξ ∈ α, ∃ σ ∈ dom τ, p = ZFSet.pair ξ σ ∧
        z = ZFSet.pair (opairName poset.one (check poset.one ξ) σ) poset.one := by
    intro p hp
    obtain ⟨ξ, hξα, σ, hσdom, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hp)
    have hξM := hTrans hαM hξα
    have hσM := hTrans (dom_mem hτM) hσdom
    refine ⟨ZFSet.pair (opairName poset.one (check poset.one ξ) σ) poset.one,
      ⟨TransitiveModel.pair_mem (opairName_mem poset.one_mem (check_mem poset.one_mem hξM) hσM)
        poset.one_mem, ξ, hξα, σ, hσdom, rfl, rfl⟩, ?_⟩
    rintro z ⟨_, ξ', _, σ', _, hpair, rfl⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rfl
  obtain ⟨hName, hhNameM, hhName⟩ := TransitiveModel.replacement_of_definable hDef hgM hfun
  have hhIsName : IsName poset.P hName := by
    rw [isName_iff]
    intro z hz
    obtain ⟨_, p, hpg, ξ, _, σ, hσdom, rfl, rfl⟩ := (hhName z).mp hz
    obtain ⟨q, hσq⟩ := mem_dom.mp hσdom
    exact ⟨opairName poset.one (check poset.one ξ) σ, poset.one, rfl, poset.one_mem_P,
      isName_opairName poset.one_mem_P (isName_check poset.one_mem_P ξ)
        (hτName.of_pair_mem hσq).1⟩
  refine ⟨val G hName, ⟨hName, hhNameM, hhIsName, rfl⟩, fun z => ?_⟩
  rw [mem_val]
  constructor
  · rintro ⟨η, o, hηo, _, rfl⟩
    obtain ⟨_, p, hpg, ξ, _, σ, _, rfl, hpair⟩ := (hhName _).mp hηo
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair
    rw [val_opairName hG.one_mem, val_check hG.one_mem]
    exact ⟨ξ, σ, hpg, rfl⟩
  · rintro ⟨ξ, σ, hξσ, rfl⟩
    have hξα := (ZFSet.pair_mem_prod.mp (hgFunc.1 hξσ)).1
    have hσdom := (ZFSet.pair_mem_prod.mp (hgFunc.1 hξσ)).2
    have hξM := hTrans hαM hξα
    have hσM := hTrans (dom_mem hτM) hσdom
    refine ⟨opairName poset.one (check poset.one ξ) σ, poset.one,
      (hhName _).mpr ⟨TransitiveModel.pair_mem
        (opairName_mem poset.one_mem (check_mem poset.one_mem hξM) hσM) poset.one_mem,
        ZFSet.pair ξ σ, hξσ, ξ, hξα, σ, hσdom, rfl, rfl⟩,
      hG.one_mem, ?_⟩
    rw [val_opairName hG.one_mem, val_check hG.one_mem]

/-- Choice holds in `M[G]`. -/
theorem genericExtension_choice {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {a : ZFSet.{u}} (ha : a ∈ genericExtension M poset.P G) :
    ∃ α ∈ genericExtension M poset.P G, ZFSet.IsOrdinal α ∧
      ∃ f ∈ genericExtension M poset.P G, ZFSet.IsFunc α a f ∧
        ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f := by
  have hTransMG := isTransitiveClass_genericExtension (TransitiveModel.trans (M := M)) poset.P G
  rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨y₀, hy₀a⟩
  · exact ⟨∅, subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M),
      ZFSet.isOrdinal_empty, ∅,
      subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M),
      ⟨ZFSet.empty_subset _, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  · obtain ⟨τ, hτM, hτName, rfl⟩ := ha
    obtain ⟨α, hαM, hαOrd, g, hgM, hgFunc, hgSurj⟩ := TransitiveModel.choice (dom_mem hτM)
    have hαMG : α ∈ genericExtension M poset.P G :=
      subset_genericExtension poset hG.one_mem hαM
    have hy₀MG : y₀ ∈ genericExtension M poset.P G := hTransMG ⟨τ, hτM, hτName, rfl⟩ hy₀a
    obtain ⟨h, hhMG, hmem_h⟩ := genericExtension_choice_graph hG hτM hτName hαM hgM hgFunc
    -- Build `f = { pair ξ y ∈ h | y ∈ val G τ } ∪ { pair ξ y₀ | ξ ∈ α ∧ ... }`
    -- inside `M[G]` using Separation, Pairing, Union, and Powerset in `M[G]`.
    have hUpairMG : ∀ ⦃x y⦄, x ∈ genericExtension M poset.P G →
        y ∈ genericExtension M poset.P G → ({x, y} : ZFSet.{u}) ∈ genericExtension M poset.P G := by
      rintro x y ⟨σ₁, hσ₁M, hσ₁N, rfl⟩ ⟨σ₂, hσ₂M, hσ₂N, rfl⟩
      exact ⟨upairName poset.one σ₁ σ₂,
        TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ₁M poset.one_mem)
          (TransitiveModel.pair_mem hσ₂M poset.one_mem),
        isName_upairName poset.one_mem_P hσ₁N hσ₂N, val_upairName hG.one_mem⟩
    have hUnionMG : ∀ ⦃x⦄, x ∈ genericExtension M poset.P G →
        ZFSet.sUnion x ∈ genericExtension M poset.P G := by
      rintro x ⟨σ, hσM, hσN, rfl⟩
      exact ⟨unionName poset σ, unionName_mem poset hσM, isName_unionName poset hσN,
        val_unionName hG.toIsFilter⟩
    -- Build `f₁ = { p ∈ h | ∃ ξ ∈ α, ∃ y ∈ val G τ, p = pair ξ y } ∈ M[G]`.
    let φ₁ : ZFFormula := ZFFormula.bex 1 (ZFFormula.bex 3 (ZFFormula.isPair 1 0 2))
    let ρ₁ : ℕ → ZFSet.{u} := envCons α (envCons (val G τ) (fun _ => ∅))
    have hρ₁ : ∀ i, ρ₁ i ∈ genericExtension M poset.P G := fun i => by
      rcases i with _ | _ | i
      · exact hαMG
      · exact ⟨τ, hτM, hτName, rfl⟩
      · exact subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M)
    obtain ⟨f₁, hf₁MG, hf₁⟩ := genericExtension_separation hG φ₁ ρ₁ hρ₁ h hhMG
    have hmem_f₁ : ∀ p, p ∈ f₁ ↔ p ∈ h ∧ ∃ ξ ∈ α, ∃ y ∈ val G τ, p = ZFSet.pair ξ y := by
      intro p
      rw [hf₁]
      refine and_congr_right fun hph => ?_
      have hpMG := hTransMG hhMG hph
      rw [realize_bex_of_transitive hTransMG hαMG]
      refine exists_congr fun ξ => and_congr_right fun _ => ?_
      rw [realize_bex_of_transitive hTransMG ⟨τ, hτM, hτName, rfl⟩]
      refine exists_congr fun y => and_congr_right fun _ => ?_
      exact ZFFormula.realize_isPair hTransMG hpMG
    -- Build `f₂ = { pair ξ y₀ | ξ ∈ α ∧ ∀ y ∈ val G τ, pair ξ y ∉ h }` via two powersets
    -- and Separation in `M[G]`.
    have hSingMG : ∀ ⦃x⦄, x ∈ genericExtension M poset.P G →
        ({x} : ZFSet.{u}) ∈ genericExtension M poset.P G := fun x hx => by
      simpa using hUpairMG hx hx
    have hSinY₀ : ({y₀} : ZFSet.{u}) ∈ genericExtension M poset.P G := hSingMG hy₀MG
    have hUn : α ∪ {y₀} ∈ genericExtension M poset.P G := hUnionMG (hUpairMG hαMG hSinY₀)
    obtain ⟨P₁, hP₁MG, hP₁⟩ := genericExtension_powerset hG hUn
    obtain ⟨P₂, hP₂MG, hP₂⟩ := genericExtension_powerset hG hP₁MG
    -- Separate `f₂` directly out of `P₂`!
    -- Formula for `p ∈ f₂`: `∃ ξ ∈ α, p = pair ξ y₀ ∧ ∀ y ∈ val G τ, ∀ z ∈ h, z ≠ pair ξ y`
    -- Params `ρ₂`: 0=α, 1=y₀, 2=val G τ, 3=h.
    -- Under `envCons p ρ₂`: 0=p, 1=α, 2=y₀, 3=val G τ, 4=h.
    -- Under `bex 1` (0=ξ, 1=p, 2=α, 3=y₀, 4=val G τ, 5=h):
    --   `isPair 0 3 1 ∧ ball 4 (ball 6 (.not (isPair 2 1 0)))`
    let φ₂ : ZFFormula :=
      ZFFormula.bex 1
        (.and (ZFFormula.isPair 0 3 1)
          (ZFFormula.ball 4 (ZFFormula.ball 6 (.not (ZFFormula.isPair 2 1 0)))))
    let ρ₂ : ℕ → ZFSet.{u} := envCons α (envCons y₀ (envCons (val G τ) (envCons h (fun _ => ∅))))
    have hρ₂ : ∀ i, ρ₂ i ∈ genericExtension M poset.P G := fun i => by
      rcases i with _ | _ | _ | _ | i
      · exact hαMG
      · exact hy₀MG
      · exact ⟨τ, hτM, hτName, rfl⟩
      · exact hhMG
      · exact subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M)
    obtain ⟨f₂, hf₂MG, hf₂⟩ := genericExtension_separation hG φ₂ ρ₂ hρ₂ P₂ hP₂MG
    have hmem_f₂ : ∀ p, p ∈ f₂ ↔
        ∃ ξ ∈ α, p = ZFSet.pair ξ y₀ ∧ ∀ y ∈ val G τ, ZFSet.pair ξ y ∉ h := by
      intro p
      rw [hf₂]
      constructor
      · rintro ⟨hpP₂, hφ₂⟩
        have hpMG := hTransMG hP₂MG hpP₂
        rw [realize_bex_of_transitive hTransMG hαMG] at hφ₂
        obtain ⟨ξ, hξα, hpair, hball⟩ := hφ₂
        rw [ZFFormula.realize_isPair hTransMG hpMG] at hpair
        simp only [envCons_zero, envCons_succ, ρ₂] at hpair
        rw [realize_ball_of_transitive hTransMG ⟨τ, hτM, hτName, rfl⟩] at hball
        refine ⟨ξ, hξα, hpair, fun y hy hξyh => ?_⟩
        have hy' := hball y hy
        rw [realize_ball_of_transitive hTransMG hhMG] at hy'
        have hz := hy' (ZFSet.pair ξ y) hξyh
        rw [realize_not, ZFFormula.realize_isPair hTransMG (hTransMG hhMG hξyh)] at hz
        exact hz rfl
      · rintro ⟨ξ, hξα, rfl, hno⟩
        have hξMG := hTransMG hαMG hξα
        have hpairMG : ZFSet.pair ξ y₀ ∈ genericExtension M poset.P G :=
          hUpairMG (hSingMG hξMG) (hUpairMG hξMG hy₀MG)
        have hpairP₂ : ZFSet.pair ξ y₀ ∈ P₂ := by
          rw [hP₂]
          refine ⟨hpairMG, fun w hw => ?_⟩
          rw [hP₁]
          rcases ZFSet.mem_pair.mp hw with rfl | rfl
          · refine ⟨hSingMG hξMG, fun t ht => ?_⟩
            rw [ZFSet.mem_singleton] at ht
            exact ZFSet.mem_union.mpr (Or.inl (ht ▸ hξα))
          · refine ⟨hUpairMG hξMG hy₀MG, fun t ht => ?_⟩
            rcases ZFSet.mem_pair.mp ht with rfl | rfl
            · exact ZFSet.mem_union.mpr (Or.inl hξα)
            · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr rfl))
        refine ⟨hpairP₂, ?_⟩
        rw [realize_bex_of_transitive hTransMG hαMG]
        refine ⟨ξ, hξα, ?_, ?_⟩
        · rw [ZFFormula.realize_isPair hTransMG hpairMG]
          rfl
        · rw [realize_ball_of_transitive hTransMG ⟨τ, hτM, hτName, rfl⟩]
          intro y hy
          rw [realize_ball_of_transitive hTransMG hhMG]
          intro z hzh
          rw [realize_not, ZFFormula.realize_isPair hTransMG (hTransMG hhMG hzh)]
          intro hzeq
          exact hno y hy (hzeq ▸ hzh)
    let f := f₁ ∪ f₂
    have hfMG : f ∈ genericExtension M poset.P G := hUnionMG (hUpairMG hf₁MG hf₂MG)
    refine ⟨α, hαMG, hαOrd, f, hfMG, ⟨?_, ?_⟩, ?_⟩
    · intro p hp
      rcases ZFSet.mem_union.mp hp with hp₁ | hp₂
      · obtain ⟨_, ξ, hξα, y, hy, rfl⟩ := (hmem_f₁ p).mp hp₁
        exact ZFSet.pair_mem_prod.mpr ⟨hξα, hy⟩
      · obtain ⟨ξ, hξα, rfl, _⟩ := (hmem_f₂ p).mp hp₂
        exact ZFSet.pair_mem_prod.mpr ⟨hξα, hy₀a⟩
    · intro ξ hξα
      obtain ⟨σ, hξσ, hσuniq⟩ := hgFunc.2 ξ hξα
      by_cases hval : val G σ ∈ val G τ
      · refine ⟨val G σ, ZFSet.mem_union.mpr (Or.inl ((hmem_f₁ _).mpr
          ⟨(hmem_h _).mpr ⟨ξ, σ, hξσ, rfl⟩, ξ, hξα, val G σ, hval, rfl⟩)), fun w hw => ?_⟩
        rcases ZFSet.mem_union.mp hw with hw₁ | hw₂
        · obtain ⟨hwh, _⟩ := (hmem_f₁ _).mp hw₁
          obtain ⟨ξ', σ', hξ'σ', hpair⟩ := (hmem_h _).mp hwh
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          rw [hσuniq σ' hξ'σ']
        · obtain ⟨ξ', _, hpair, hno⟩ := (hmem_f₂ _).mp hw₂
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair
          exact (hno (val G σ) hval ((hmem_h _).mpr ⟨ξ, σ, hξσ, rfl⟩)).elim
      · refine ⟨y₀, ZFSet.mem_union.mpr (Or.inr
          ((hmem_f₂ _).mpr ⟨ξ, hξα, rfl, fun y hy hξyh => ?_⟩)), fun w hw => ?_⟩
        · obtain ⟨ξ', σ', hξ'σ', hpair⟩ := (hmem_h _).mp hξyh
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          rw [hσuniq σ' hξ'σ'] at hy
          exact hval hy
        · rcases ZFSet.mem_union.mp hw with hw₁ | hw₂
          · obtain ⟨hwh, _, _, y, hy, hpair⟩ := (hmem_f₁ _).mp hw₁
            obtain ⟨ξ', σ', hξ'σ', hpair'⟩ := (hmem_h _).mp hwh
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair'
            rw [hσuniq σ' hξ'σ'] at hy
            exact (hval hy).elim
          · obtain ⟨_, _, hpair, _⟩ := (hmem_f₂ _).mp hw₂
            exact (ZFSet.pair_inj.mp hpair).2
    · intro y hy
      obtain ⟨σ, q, hσq, _, rfl⟩ := mem_val.mp hy
      obtain ⟨ξ, hξα, hξσ⟩ := hgSurj σ (mem_dom.mpr ⟨q, hσq⟩)
      exact ⟨ξ, hξα, ZFSet.mem_union.mpr (Or.inl ((hmem_f₁ _).mpr
        ⟨(hmem_h _).mpr ⟨ξ, σ, hξσ, rfl⟩, ξ, hξα, val G σ, hy, rfl⟩))⟩

/-! ### Main Theorem: `M[G]` is a `TransitiveModel` Extending `M` -/

/-- For any transitive model `M` of ZFC, forcing poset `poset` in `M`, and `M`-generic filter `G`,
the generic extension `M[G]` is a transitive model of all of ZFC. -/
theorem transitiveModel_genericExtension {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) :
    TransitiveModel (genericExtension M poset.P G) where
  trans := isTransitiveClass_genericExtension TransitiveModel.trans poset.P G
  nonempty := ⟨∅, subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M)⟩
  upair_mem := by
    rintro x y ⟨σ₁, hσ₁M, hσ₁N, rfl⟩ ⟨σ₂, hσ₂M, hσ₂N, rfl⟩
    exact ⟨upairName poset.one σ₁ σ₂,
      TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ₁M poset.one_mem)
        (TransitiveModel.pair_mem hσ₂M poset.one_mem),
      isName_upairName poset.one_mem_P hσ₁N hσ₂N, val_upairName hG.one_mem⟩
  sUnion_mem := by
    rintro x ⟨τ, hτM, hτN, rfl⟩
    exact ⟨unionName poset τ, unionName_mem poset hτM, isName_unionName poset hτN,
      val_unionName hG.toIsFilter⟩
  omega_mem := subset_genericExtension poset hG.one_mem TransitiveModel.omega_mem
  powerset := fun _ ha => genericExtension_powerset hG ha
  separation := genericExtension_separation hG
  collection := genericExtension_collection hG
  choice := fun _ ha => genericExtension_choice hG ha

/-- `M` is a transitive submodel of `M[G]`. -/
theorem transitiveSubmodel_genericExtension {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) :
    @TransitiveSubmodel M (genericExtension M poset.P G) _ (transitiveModel_genericExtension hG) :=
  @TransitiveSubmodel.mk M (genericExtension M poset.P G) _ (transitiveModel_genericExtension hG)
    (subset_genericExtension poset hG.one_mem)

/-- `M` and `M[G]` have the exact same ordinals. -/
theorem isOrdinal_mem_genericExtension_iff {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) :
    α ∈ genericExtension M poset.P G ↔ α ∈ M := by
  constructor
  · rintro ⟨τ, hτM, _, rfl⟩
    have hle : (val G τ).rank ≤ τ.rank := rank_val_le G τ
    have hrankM : τ.rank.toZFSet ∈ M := rank_toZFSet_mem hτM
    rcases hle.eq_or_lt with heq | hlt
    · rw [← hα.toZFSet_rank_eq, heq]
      exact hrankM
    · rw [← hα.toZFSet_rank_eq]
      exact TransitiveModel.trans hrankM (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
  · exact fun h => subset_genericExtension poset hG.one_mem h

/-- Extend a countable transitive model `M : CTM` by an `M`-generic filter `G` to obtain a new
countable transitive model `M.extend poset hG : CTM`. -/
def CTM.extend (M : CTM.{u}) (poset : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) : CTM.{u} where
  carrier := genericExtension M.carrier poset.P G
  model := transitiveModel_genericExtension hG
  countable := countable_genericExtension M.countable poset.P G

end TopologyByExample.Forcing

end

end _Consolidated_001

-- Source: TopologyByExample.Forcing.Embeddings
section _Consolidated_002

/-!
# Complete Embeddings, Product Forcing, and Poset Automorphisms

This file provides the structural Tier 0/1 forcing seam inside any `[TransitiveModel M]`:

* **`CompleteEmbedding Q P`**: an order- and incompatibility-preserving map `i ∈ M` from `Q` to
  `P` with the reduction property. Proves:
  - `CompleteEmbedding.preimage_isGeneric`: pulling back an `M`-generic filter on `P` along `i`
    yields an `M`-generic filter on `Q`.
  - `CompleteEmbedding.mapName`: pushing `Q`-names forward to `P`-names gives `M[i⁻¹(G)] ⊆ M[G]`
    (`CompleteEmbedding.genericExtension_subset`).
* **`prodPoset P Q`**: the product forcing poset `(P × Q, ≤_P × ≤_Q, (1_P, 1_Q))` in `M`, with
  canonical complete embeddings `prodInl` and `prodInr` and generic filter splitting
  (`prod_generic_split`).
* **`PosetAutomorphism poset`**: an order-automorphism `π ∈ M` of `poset`, its induced name
  automorphism `autName π`, and the **Symmetry Lemma** (`forces_autName_iff`):
  `Forces poset φ p ρ ↔ Forces poset φ (apply π p) (autName π ∘ ρ)`, together with the
  weak-homogeneity corollary (`homogeneity_decides_check`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Complete Embeddings -/

/-- A complete embedding `i : Q → P` between two forcing posets in `M`, formulated via the
standard reduction property (Kunen VII.7.1). -/
structure CompleteEmbedding (Q P : ForcingPoset M) : Type (u + 1) where
  /-- The underlying function `i : Q.P → P.P`. -/
  fn : ZFSet.{u}
  /-- `i ∈ M`. -/
  fn_mem : fn ∈ M
  /-- `i` is a function from `Q.P` to `P.P`. -/
  isFunc : ZFSet.IsFunc Q.P P.P fn
  /-- `i(1_Q) = 1_P`. -/
  map_one : apply fn Q.one = P.one
  /-- Order preservation: `q₁ ≤_Q q₂ → i(q₁) ≤_P i(q₂)`. -/
  mono : ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Le q₁ q₂ → P.Le (apply fn q₁) (apply fn q₂)
  /-- Incompatibility preservation: `q₁ ⊥_Q q₂ → i(q₁) ⊥_P i(q₂)`. -/
  incompat : ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Incompat q₁ q₂ → P.Incompat (apply fn q₁) (apply fn q₂)
  /-- Reduction property: every `p ∈ P.P` has a reduction `q ∈ Q.P` such that every `q' ≤_Q q`
  maps to a condition compatible with `p`. -/
  reduction : ∀ p ∈ P.P, ∃ q ∈ Q.P, ∀ q' ∈ Q.P, Q.Le q' q → P.Compat (apply fn q') p

namespace CompleteEmbedding

variable {Q P : ForcingPoset M}

theorem apply_mem_P (i : CompleteEmbedding Q P) {q : ZFSet.{u}} (hq : q ∈ Q.P) :
    apply i.fn q ∈ P.P :=
  apply_mem_codomain i.isFunc hq

/-- Pullback of a filter `G ⊆ P.P` along a complete embedding `i : Q → P`. -/
def preimage (i : CompleteEmbedding Q P) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { q | q ∈ Q.P ∧ apply i.fn q ∈ G }

/-- Pulling back an `M`-generic filter on `P` along a complete embedding `i : Q → P` yields an
`M`-generic filter on `Q`. -/
theorem preimage_isGeneric (i : CompleteEmbedding Q P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsGeneric Q (i.preimage G) where
  subset := fun _ h => h.1
  one_mem := ⟨Q.one_mem_P, i.map_one.symm ▸ hG.one_mem⟩
  upward := fun q₁ q₂ hq₁ hq₂ hle =>
    ⟨hq₂, hG.upward hq₁.2 (i.apply_mem_P hq₂) (i.mono q₁ hq₁.1 q₂ hq₂ hle)⟩
  directed := fun q₁ q₂ hq₁ hq₂ => by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hq₁M : q₁ ∈ M := hTrans Q.P_mem hq₁.1
    have hq₂M : q₂ ∈ M := hTrans Q.P_mem hq₂.1
    obtain ⟨p₀, hp₀G, hp₀1, hp₀2⟩ := hG.directed hq₁.2 hq₂.2
    -- `D = { p ∈ P.P | ∃ q ∈ Q.P, q ≤ q₁ ∧ q ≤ q₂ ∧ p ≤ i(q) }` is dense below `p₀`!
    let D := ZFSet.sep (fun p => ∃ q ∈ Q.P, Q.Le q q₁ ∧ Q.Le q q₂ ∧
      ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ P.Le p r) P.P
    have hDM : D ∈ M := by
      have hP : Definable1 M (fun p => ∃ q ∈ Q.P, Q.Le q q₁ ∧ Q.Le q q₂ ∧
          ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ P.Le p r) :=
        ((Delta0Pred.bex_const hTrans Q.P_mem
          (((Q.delta0_le 1 0).spec hq₁M).and
            (((Q.delta0_le 1 0).spec hq₂M).and
              (Delta0Pred.bex_const hTrans P.P_mem
                ((Delta0Pred.pair_mem_const hTrans hNe i.fn_mem 1 0).and
                  (P.delta0_le 2 0)))))).toDefinable).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP P.P_mem
    have hDdense : P.IsDenseBelow p₀ D := by
      intro p hpP hpp₀
      obtain ⟨q, hqQ, hred⟩ := i.reduction p hpP
      have hcomp1 : Q.Compat q q₁ := by
        by_contra hinc
        exact i.incompat q hqQ q₁ hq₁.1 hinc
          (let ⟨s, hs, hsq, hsp⟩ := hred q hqQ (Q.le_refl q hqQ)
           ⟨s, hs, hsq, hsp.trans (hpp₀.trans hp₀1)⟩)
      obtain ⟨r₁, hr₁Q, hr₁q, hr₁1⟩ := hcomp1
      have hcomp2 : Q.Compat r₁ q₂ := by
        by_contra hinc
        exact i.incompat r₁ hr₁Q q₂ hq₂.1 hinc
          (let ⟨s, hs, hsr, hsp⟩ := hred r₁ hr₁Q hr₁q
           ⟨s, hs, hsr, hsp.trans (hpp₀.trans hp₀2)⟩)
      obtain ⟨r, hrQ, hrr₁, hr2⟩ := hcomp2
      have hrq : Q.Le r q := hrr₁.trans hr₁q
      have hr1 : Q.Le r q₁ := hrr₁.trans hr₁1
      obtain ⟨s, hsP, hsi, hsp⟩ := hred r hrQ hrq
      have hfn := isFunction_of_isFunc i.isFunc
      have hpair : ZFSet.pair r (apply i.fn r) ∈ i.fn :=
        pair_apply_mem hfn ((dom_eq_of_isFunc i.isFunc).symm ▸ hrQ)
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, r, hrQ, hr1, hr2, apply i.fn r, i.apply_mem_P hrQ,
        hpair, hsi⟩, hsp⟩
    obtain ⟨p, hpG, hpD, _⟩ := hG.meets_denseBelow hp₀G hDM hDdense
    obtain ⟨_, q, hqQ, hqq₁, hqq₂, r, hrP, hqr, hpr⟩ := ZFSet.mem_sep.mp hpD
    have hreq : r = apply i.fn q := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqr).symm
    exact ⟨q, ⟨hqQ, hG.upward hpG (hreq ▸ hrP) (hreq ▸ hpr)⟩, hqq₁, hqq₂⟩
  meets_dense := fun D hDM hDdense => by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    -- `E = { p ∈ P.P | ∃ q ∈ D, q ∈ Q.P ∧ P.Le p (apply i.fn q) }` is dense in `P`!
    let E := ZFSet.sep (fun p => ∃ q ∈ D, q ∈ Q.P ∧
      ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ P.Le p r) P.P
    have hEM : E ∈ M := by
      have hP : Definable1 M (fun p => ∃ q ∈ D, q ∈ Q.P ∧
          ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ P.Le p r) :=
        (Delta0Pred.bex_const hTrans hDM
          ((Delta0Pred.mem_const Q.P_mem 0).and
            (Delta0Pred.bex_const hTrans P.P_mem
              ((Delta0Pred.pair_mem_const hTrans hNe i.fn_mem 1 0).and
                (P.delta0_le 2 0))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hP P.P_mem
    have hEdense : P.IsDense E := by
      intro p hpP
      obtain ⟨q, hqQ, hred⟩ := i.reduction p hpP
      obtain ⟨q', hq'D, hq'q⟩ := hDdense q hqQ
      have hq'Q : q' ∈ Q.P := hq'q.mem_left
      obtain ⟨s, hsP, hsi, hsp⟩ := hred q' hq'Q hq'q
      have hpair : ZFSet.pair q' (apply i.fn q') ∈ i.fn :=
        pair_apply_mem (isFunction_of_isFunc i.isFunc) ((dom_eq_of_isFunc i.isFunc).symm ▸ hq'Q)
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, q', hq'D, hq'Q, apply i.fn q', i.apply_mem_P hq'Q,
        hpair, hsi⟩, hsp⟩
    obtain ⟨p, hpG, hpE⟩ := hG.meets_dense E hEM hEdense
    obtain ⟨_, q, hqD, hqQ, r, hrP, hqr, hpr⟩ := ZFSet.mem_sep.mp hpE
    have hreq : r = apply i.fn q := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqr).symm
    exact ⟨q, ⟨hqQ, hG.upward hpG (hreq ▸ hrP) (hreq ▸ hpr)⟩, hqD⟩

/-- Push a `Q`-name `τ` forward to a `P`-name `i.mapName τ` by recursion on `τ`:
`i.mapName τ = { (i.mapName σ, i(q)) | (σ, q) ∈ τ, q ∈ Q.P }`. -/
def mapName (i : CompleteEmbedding Q P) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun p : ZFSet.sep (fun z => ∃ σ ∈ dom τ, ∃ q ∈ Q.P, z = ZFSet.pair σ q) τ =>
    ZFSet.pair (i.mapName (ZFSet.sUnion (ZFSet.sep (fun σ => ∃ q ∈ Q.P, p.val = ZFSet.pair σ q)
      (dom τ)))) (apply i.fn (ZFSet.sUnion (ZFSet.sep (fun q => ∃ σ ∈ dom τ, p.val = ZFSet.pair σ q)
      Q.P))))
termination_by τ.rank
decreasing_by
  have hp := p.property
  obtain ⟨_, σ, hσdom, q, hqQ, hpeq⟩ := ZFSet.mem_sep.mp hp
  have heq : ZFSet.sUnion
      (ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, p.val = ZFSet.pair σ' q') (dom τ)) = σ := by
    have hsep : ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, p.val = ZFSet.pair σ' q') (dom τ) = {σ} := by
      ext σ'
      rw [ZFSet.mem_sep, ZFSet.mem_singleton]
      exact ⟨fun ⟨_, q', _, hp'⟩ => (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).1,
        fun h => h ▸ ⟨hσdom, q, hqQ, hpeq⟩⟩
    rw [hsep, ZFSet.sUnion_singleton]
  rw [heq]
  exact rank_lt_of_mem_dom hσdom

theorem mem_mapName (i : CompleteEmbedding Q P) {τ z : ZFSet.{u}} :
    z ∈ i.mapName τ ↔ ∃ σ q, ZFSet.pair σ q ∈ τ ∧ q ∈ Q.P ∧
      z = ZFSet.pair (i.mapName σ) (apply i.fn q) := by
  rw [mapName, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨p, hp⟩, rfl⟩
    obtain ⟨hpτ, σ, hσdom, q, hqQ, hpeq⟩ := ZFSet.mem_sep.mp hp
    have hσeq : ZFSet.sUnion
        (ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, p = ZFSet.pair σ' q') (dom τ)) = σ := by
      have hsep : ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, p = ZFSet.pair σ' q') (dom τ) = {σ} := by
        ext σ'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, q', _, hp'⟩ => (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).1,
          fun h => h ▸ ⟨hσdom, q, hqQ, hpeq⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    have hqeq : ZFSet.sUnion
        (ZFSet.sep (fun q' => ∃ σ' ∈ dom τ, p = ZFSet.pair σ' q') Q.P) = q := by
      have hsep : ZFSet.sep (fun q' => ∃ σ' ∈ dom τ, p = ZFSet.pair σ' q') Q.P = {q} := by
        ext q'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, σ', _, hp'⟩ => (ZFSet.pair_inj.mp (hp'.symm.trans hpeq)).2,
          fun h => h ▸ ⟨hqQ, σ, hσdom, hpeq⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    rw [hσeq, hqeq]
    exact ⟨σ, q, hpeq ▸ hpτ, hqQ, rfl⟩
  · rintro ⟨σ, q, hσq, hqQ, rfl⟩
    have hσdom : σ ∈ dom τ := mem_dom.mpr ⟨q, hσq⟩
    have hmem : ZFSet.pair σ q ∈
        ZFSet.sep (fun z => ∃ σ' ∈ dom τ, ∃ q' ∈ Q.P, z = ZFSet.pair σ' q') τ :=
      ZFSet.mem_sep.mpr ⟨hσq, σ, hσdom, q, hqQ, rfl⟩
    refine ⟨⟨ZFSet.pair σ q, hmem⟩, ?_⟩
    have hσeq : ZFSet.sUnion
        (ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, ZFSet.pair σ q = ZFSet.pair σ' q') (dom τ)) = σ := by
      have hsep : ZFSet.sep (fun σ' => ∃ q' ∈ Q.P, ZFSet.pair σ q = ZFSet.pair σ' q')
          (dom τ) = {σ} := by
        ext σ'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, q', _, hp'⟩ => (ZFSet.pair_inj.mp hp'.symm).1,
          fun h => by subst h; exact ⟨hσdom, q, hqQ, rfl⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    have hqeq : ZFSet.sUnion
        (ZFSet.sep (fun q' => ∃ σ' ∈ dom τ, ZFSet.pair σ q = ZFSet.pair σ' q') Q.P) = q := by
      have hsep : ZFSet.sep (fun q' => ∃ σ' ∈ dom τ, ZFSet.pair σ q = ZFSet.pair σ' q')
          Q.P = {q} := by
        ext q'; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun ⟨_, σ', _, hp'⟩ => (ZFSet.pair_inj.mp hp'.symm).2,
          fun h => by subst h; exact ⟨hqQ, σ, hσdom, rfl⟩⟩
      rw [hsep, ZFSet.sUnion_singleton]
    rw [hσeq, hqeq]

theorem isName_mapName (i : CompleteEmbedding Q P) {τ : ZFSet.{u}} (hτ : IsName Q.P τ) :
    IsName P.P (i.mapName τ) := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    rw [isName_iff]
    intro z hz
    obtain ⟨σ, q, hσq, hqQ, rfl⟩ := i.mem_mapName.mp hz
    exact ⟨i.mapName σ, apply i.fn q, rfl, i.apply_mem_P hqQ,
      ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨q, hσq⟩)) (hτ.of_pair_mem hσq).1 rfl⟩

/-- Pushing a `Q`-name forward via `i.mapName` and evaluating at `G` agrees with evaluating at
the pulled-back filter `i.preimage G`. -/
theorem val_mapName (i : CompleteEmbedding Q P) {G : Set ZFSet.{u}}
    {τ : ZFSet.{u}} (hτ : IsName Q.P τ) :
    val G (i.mapName τ) = val (i.preimage G) τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext z
    rw [mem_val, mem_val]
    constructor
    · rintro ⟨σ', p, hσ'p, hpG, rfl⟩
      obtain ⟨σ, q, hσq, hqQ, hpair⟩ := i.mem_mapName.mp hσ'p
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨q, hσq⟩))
        (hτ.of_pair_mem hσq).1 rfl
      exact ⟨σ, q, hσq, ⟨hqQ, hpG⟩, hih.symm⟩
    · rintro ⟨σ, q, hσq, ⟨hqQ, hiqG⟩, rfl⟩
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨q, hσq⟩))
        (hτ.of_pair_mem hσq).1 rfl
      exact ⟨i.mapName σ, apply i.fn q, i.mem_mapName.mpr ⟨σ, q, hσq, hqQ, rfl⟩, hiqG, hih⟩

private def IsMapNameApprox (i : CompleteEmbedding Q P) (F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ x ∈ dom F, dom x ⊆ dom F) ∧
  (∀ x ∈ dom F, ∀ z, z ∈ apply F x ↔
    ∃ σ ∈ dom x, ∃ q ∈ Q.P, ZFSet.pair σ q ∈ x ∧
      z = ZFSet.pair (apply F σ) (apply i.fn q))

private theorem definable1_isMapNameApprox (i : CompleteEmbedding Q P) :
    Definable1 M (IsMapNameApprox i) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hCl : Delta0Pred M (fun ρ =>
      ∀ x ∈ ρ 0, ∀ p ∈ x, ∀ u ∈ p, ∀ σ ∈ u, ∀ v ∈ p, ∀ q ∈ v, p = ZFSet.pair σ q → σ ∈ ρ 0) :=
    Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0
      (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 2 (Delta0Pred.ball hTrans 0
        ((Delta0Pred.isPair hTrans hNe 2 0 4).imp (Delta0Pred.mem hNe 2 6)))))))
  have hEq1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 0, ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ σ ∈ u, ∃ v ∈ p, ∃ q ∈ v,
        p = ZFSet.pair σ q ∧ q ∈ Q.P ∧
        ∃ y ∈ M, ZFSet.pair σ y ∈ ρ 3 ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧
          z = ZFSet.pair y r) :=
    (DefinablePred.ball hTrans 0 (DefinablePred.bex hTrans 2 (DefinablePred.bex hTrans 0
      (DefinablePred.bex hTrans 0 (DefinablePred.bex hTrans 2 (DefinablePred.bex hTrans 0
        ((Delta0Pred.isPair hTrans hNe 2 0 4).toDefinable.and
          ((Delta0Pred.mem_const Q.P_mem 0).toDefinable.and
            (DefinablePred.ex ((Delta0Pred.pair_mem hTrans hNe 3 0 10).toDefinable.and
              (DefinablePred.bex_const hTrans P.P_mem
                ((Delta0Pred.pair_mem_const hTrans hNe i.fn_mem 2 0).toDefinable.and
                  (Delta0Pred.isPair hTrans hNe 1 0 7).toDefinable)))))))))))).of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hEq2 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ σ ∈ u, ∀ v ∈ p, ∀ q ∈ v,
        p = ZFSet.pair σ q → q ∈ Q.P →
        ∀ y ∈ M, ZFSet.pair σ y ∈ ρ 3 → ∀ r ∈ P.P, ZFSet.pair q r ∈ i.fn →
          ZFSet.pair y r ∈ ρ 0) :=
    (DefinablePred.ball hTrans 1 (DefinablePred.ball hTrans 0 (DefinablePred.ball hTrans 0
      (DefinablePred.ball hTrans 2 (DefinablePred.ball hTrans 0
        ((Delta0Pred.isPair hTrans hNe 2 0 4).toDefinable.imp
          ((Delta0Pred.mem_const Q.P_mem 0).toDefinable.imp
            (DefinablePred.all ((Delta0Pred.pair_mem hTrans hNe 3 0 9).toDefinable.imp
              (DefinablePred.ball_const hTrans P.P_mem
                ((Delta0Pred.pair_mem_const hTrans hNe i.fn_mem 2 0).toDefinable.imp
                  (Delta0Pred.pair_mem hTrans hNe 1 0 7).toDefinable))))))))))).of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hFull : DefinablePred M (fun ρ =>
      IsFunction (ρ 0) ∧ ∃ D ∈ M, D = dom (ρ 0) ∧
        (∀ x ∈ D, ∀ p ∈ x, ∀ u ∈ p, ∀ σ ∈ u, ∀ v ∈ p, ∀ q ∈ v, p = ZFSet.pair σ q → σ ∈ D) ∧
        ∀ x ∈ D, ∃ w ∈ M, ZFSet.pair x w ∈ ρ 0 ∧
          (∀ z ∈ w, ∃ p ∈ x, ∃ u ∈ p, ∃ σ ∈ u, ∃ v ∈ p, ∃ q ∈ v,
            p = ZFSet.pair σ q ∧ q ∈ Q.P ∧
            ∃ y ∈ M, ZFSet.pair σ y ∈ ρ 0 ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧
              z = ZFSet.pair y r) ∧
          (∀ p ∈ x, ∀ u ∈ p, ∀ σ ∈ u, ∀ v ∈ p, ∀ q ∈ v,
            p = ZFSet.pair σ q → q ∈ Q.P →
            ∀ y ∈ M, ZFSet.pair σ y ∈ ρ 0 → ∀ r ∈ P.P, ZFSet.pair q r ∈ i.fn →
              ZFSet.pair y r ∈ w)) :=
    ((Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (hCl.toDefinable.and (DefinablePred.ball hTrans 0 (DefinablePred.ex
          ((Delta0Pred.pair_mem hTrans hNe 1 0 3).toDefinable.and (hEq1.and hEq2)))))))).of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  refine hFull.of_iff fun ρ hρ => and_congr_right fun hfn => ?_
  have hfnI := isFunction_of_isFunc i.isFunc
  have hdomI := dom_eq_of_isFunc i.isFunc
  constructor
  · rintro ⟨D, _, rfl, hcl, hball⟩
    have hcl' : ∀ x ∈ dom (ρ 0), dom x ⊆ dom (ρ 0) := by
      intro x hx σ hσ
      obtain ⟨q, hσq⟩ := mem_dom.mp hσ
      exact hcl x hx (ZFSet.pair σ q) hσq {σ} (ZFSet.mem_pair.mpr (Or.inl rfl)) σ
        (ZFSet.mem_singleton.mpr rfl) {σ, q} (ZFSet.mem_pair.mpr (Or.inr rfl)) q
        (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
    refine ⟨hcl', fun x hx z => ?_⟩
    obtain ⟨w, _, hxw, hf, hb⟩ := hball x hx
    rw [apply_eq_of_mem hfn hxw]
    constructor
    · intro hzw
      obtain ⟨p, hpx, _, _, σ, _, _, _, q, _, hpeq, hqQ, y, _, hσy, r, _, hqr, rfl⟩ := hf z hzw
      rw [← apply_eq_of_mem hfn hσy, ← apply_eq_of_mem hfnI hqr]
      exact ⟨σ, mem_dom.mpr ⟨q, hpeq ▸ hpx⟩, q, hqQ, hpeq ▸ hpx, rfl⟩
    · rintro ⟨σ, hσdom, q, hqQ, hσq, rfl⟩
      have hσF : σ ∈ dom (ρ 0) := hcl' x hx hσdom
      have hyM : apply (ρ 0) σ ∈ M := apply_mem (hρ 0) (hTrans (dom_mem (hρ 0)) hσF)
      exact hb (ZFSet.pair σ q) hσq {σ} (ZFSet.mem_pair.mpr (Or.inl rfl)) σ
        (ZFSet.mem_singleton.mpr rfl) {σ, q} (ZFSet.mem_pair.mpr (Or.inr rfl)) q
        (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl hqQ _ hyM (pair_apply_mem hfn hσF)
        (apply i.fn q) (i.apply_mem_P hqQ) (pair_apply_mem hfnI (hdomI ▸ hqQ))
  · rintro ⟨hcl, hiff⟩
    refine ⟨dom (ρ 0), dom_mem (hρ 0), rfl,
      fun x hx p hp _ _ σ _ _ _ q _ hpeq => hcl x hx (mem_dom.mpr ⟨q, hpeq ▸ hp⟩),
      fun x hx => ?_⟩
    have hxM := hTrans (dom_mem (hρ 0)) hx
    refine ⟨apply (ρ 0) x, apply_mem (hρ 0) hxM, pair_apply_mem hfn hx, fun z hz => ?_,
      fun p hp _ _ σ _ _ _ q _ hpeq hqQ y _ hσy r _ hqr => ?_⟩
    · obtain ⟨σ, hσdom, q, hqQ, hσq, rfl⟩ := (hiff x hx z).mp hz
      have hσF : σ ∈ dom (ρ 0) := hcl x hx hσdom
      exact ⟨ZFSet.pair σ q, hσq, {σ}, ZFSet.mem_pair.mpr (Or.inl rfl), σ,
        ZFSet.mem_singleton.mpr rfl, {σ, q}, ZFSet.mem_pair.mpr (Or.inr rfl), q,
        ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hqQ, apply (ρ 0) σ,
        apply_mem (hρ 0) (hTrans (dom_mem (hρ 0)) hσF), pair_apply_mem hfn hσF,
        apply i.fn q, i.apply_mem_P hqQ, pair_apply_mem hfnI (hdomI ▸ hqQ), rfl⟩
    · rw [hiff x hx, ← apply_eq_of_mem hfn hσy, ← apply_eq_of_mem hfnI hqr]
      exact ⟨σ, mem_dom.mpr ⟨q, hpeq ▸ hp⟩, q, hqQ, hpeq ▸ hp, rfl⟩

/-- `i.mapName τ` belongs to `M` whenever `τ ∈ M`. -/
theorem mapName_mem (i : CompleteEmbedding Q P) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    i.mapName τ ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hAgree : ∀ F, IsMapNameApprox i F → ∀ x ∈ dom F, apply F x = i.mapName x := by
    intro F hF x hx
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      ext z
      rw [hF.2.2 x hx, i.mem_mapName]
      constructor
      · rintro ⟨σ, hσdom, q, hqQ, hσq, rfl⟩
        rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσdom) σ (hF.2.1 x hx hσdom) rfl]
        exact ⟨σ, q, hσq, hqQ, rfl⟩
      · rintro ⟨σ, q, hσq, hqQ, rfl⟩
        have hσdom : σ ∈ dom x := mem_dom.mpr ⟨q, hσq⟩
        rw [← ih σ.rank (hr ▸ rank_lt_of_mem_dom hσdom) σ (hF.2.1 x hx hσdom) rfl]
        exact ⟨σ, hσdom, q, hqQ, hσq, rfl⟩
  have hApproxDef : Definable1 M (IsMapNameApprox i) := definable1_isMapNameApprox i
  suffices hEx : ∀ x ∈ M, ∃ F ∈ M, IsMapNameApprox i F ∧ x ∈ dom F by
    obtain ⟨F, hFM, hF, hdom⟩ := hEx τ hτM
    rw [← hAgree F hF τ hdom]
    exact apply_mem hFM hτM
  intro x hxM
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    have hPDef : Definable2 M (fun σ F => IsMapNameApprox i F ∧ σ ∈ dom F) :=
      (hApproxDef.reindex (fun | 0 => 1 | n => n)).and
        (Delta0Pred.mem_dom hTrans hNe 0 1).toDefinable
    have hex : ∀ σ ∈ dom x, ∃ F ∈ M, IsMapNameApprox i F ∧ σ ∈ dom F := fun σ hσ =>
      ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) σ (hTrans (dom_mem hxM) hσ) rfl
    obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hPDef (dom_mem hxM) hex
    let B' := ZFSet.sep (IsMapNameApprox i) B
    have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable hApproxDef hBM
    let F₀ := ZFSet.sUnion B'
    have hF₀M : F₀ ∈ M := TransitiveModel.sUnion_mem hB'M
    have hF₀fn : IsFunction F₀ := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨F, hFB', hpF⟩ := ZFSet.mem_sUnion.mp hp
        exact (ZFSet.mem_sep.mp hFB').2.1.1 p hpF
      · obtain ⟨F₁, hF₁, hp₁⟩ := ZFSet.mem_sUnion.mp h₁
        obtain ⟨F₂, hF₂, hp₂⟩ := ZFSet.mem_sUnion.mp h₂
        have ha₁ := (ZFSet.mem_sep.mp hF₁).2
        have ha₂ := (ZFSet.mem_sep.mp hF₂).2
        rw [← apply_eq_of_mem ha₁.1 hp₁, ← apply_eq_of_mem ha₂.1 hp₂,
          hAgree F₁ ha₁ a (mem_dom.mpr ⟨b₁, hp₁⟩), hAgree F₂ ha₂ a (mem_dom.mpr ⟨b₂, hp₂⟩)]
    have hdomF₀ : ∀ z, z ∈ dom F₀ ↔ ∃ F ∈ B', z ∈ dom F := by
      intro z; simp only [mem_dom, F₀, ZFSet.mem_sUnion]
      exact ⟨fun ⟨w, F, hF, h⟩ => ⟨F, hF, w, h⟩, fun ⟨F, hF, w, h⟩ => ⟨w, F, hF, h⟩⟩
    have hF₀app : IsMapNameApprox i F₀ := by
      refine ⟨hF₀fn, fun y hy σ hσ => ?_, fun y hy z => ?_⟩
      · obtain ⟨F, hF, hyF⟩ := (hdomF₀ y).mp hy
        exact (hdomF₀ σ).mpr ⟨F, hF, (ZFSet.mem_sep.mp hF).2.2.1 y hyF hσ⟩
      · obtain ⟨F, hF, hyF⟩ := (hdomF₀ y).mp hy
        have haF := (ZFSet.mem_sep.mp hF).2
        have hsub : F ⊆ F₀ := fun p hp => ZFSet.mem_sUnion.mpr ⟨F, hF, hp⟩
        rw [apply_eq_of_mem hF₀fn (hsub (pair_apply_mem haF.1 hyF)), haF.2.2 y hyF]
        refine exists_congr fun σ => and_congr_right fun hσ =>
          exists_congr fun q => and_congr_right fun _ => and_congr_right fun _ => ?_
        rw [apply_eq_of_mem hF₀fn (hsub (pair_apply_mem haF.1 (haF.2.1 y hyF hσ)))]
    by_cases hxdom : x ∈ dom F₀
    · exact ⟨F₀, hF₀M, hF₀app, hxdom⟩
    · have hdxsub : dom x ⊆ dom F₀ := fun σ hσ => by
        obtain ⟨F, hFB, hFa, hσF⟩ := hB σ hσ
        exact (hdomF₀ σ).mpr ⟨F, ZFSet.mem_sep.mpr ⟨hFB, hFa⟩, hσF⟩
      let valx := ZFSet.sep (fun pr => ∃ σ ∈ dom x, ∃ q ∈ Q.P, ZFSet.pair σ q ∈ x ∧
          ∃ y ∈ ran F₀, ZFSet.pair σ y ∈ F₀ ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧
            pr = ZFSet.pair y r) (ZFSet.prod (ran F₀) P.P)
      have hvalxM : valx ∈ M := by
        have hP : Definable1 M (fun pr => ∃ σ ∈ dom x, ∃ q ∈ Q.P, ZFSet.pair σ q ∈ x ∧
            ∃ y ∈ ran F₀, ZFSet.pair σ y ∈ F₀ ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧
              pr = ZFSet.pair y r) :=
          (Delta0Pred.bex_const hTrans (dom_mem hxM) (Delta0Pred.bex_const hTrans Q.P_mem
            ((Delta0Pred.pair_mem_const hTrans hNe hxM 1 0).and
              (Delta0Pred.bex_const hTrans (ran_mem hF₀M)
                ((Delta0Pred.pair_mem_const hTrans hNe hF₀M 2 0).and
                  (Delta0Pred.bex_const hTrans P.P_mem
                    ((Delta0Pred.pair_mem_const hTrans hNe i.fn_mem 2 0).and
                      (Delta0Pred.isPair hTrans hNe 1 0 4)))))))).toDefinable
        exact TransitiveModel.sep_mem_of_definable hP
          (TransitiveModel.prod_mem (ran_mem hF₀M) P.P_mem)
      let F₁ := insert (ZFSet.pair x valx) F₀
      have hF₁M : F₁ ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hxM hvalxM) hF₀M
      have hF₁fn : IsFunction F₁ := by
        refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hp with rfl | h0
          · exact ⟨x, valx, rfl⟩
          · exact hF₀fn.1 p h0
        · rcases ZFSet.mem_insert_iff.mp h₁ with h1 | h1 <;>
            rcases ZFSet.mem_insert_iff.mp h₂ with h2 | h2
          · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1; exact (hxdom (mem_dom.mpr ⟨b₂, h2⟩)).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2; exact (hxdom (mem_dom.mpr ⟨b₁, h1⟩)).elim
          · exact hF₀fn.2 a b₁ b₂ h1 h2
      have hdomF₁ : dom F₁ = insert x (dom F₀) := by
        ext z; simp only [mem_dom, F₁, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        exact ⟨fun ⟨w, h⟩ => h.elim (fun ⟨h1, _⟩ => Or.inl h1) (fun hw => Or.inr ⟨w, hw⟩),
          fun h => h.elim (fun h1 => ⟨valx, Or.inl ⟨h1, rfl⟩⟩) (fun ⟨w, hw⟩ => ⟨w, Or.inr hw⟩)⟩
      have happOld : ∀ y ∈ dom F₀, apply F₁ y = apply F₀ y := fun y hy =>
        apply_eq_of_mem hF₁fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hF₀fn hy))
      refine ⟨F₁, hF₁M, ⟨hF₁fn, fun y hy σ hσ => ?_, fun y hy z => ?_⟩,
        hdomF₁ ▸ ZFSet.mem_insert _ _⟩
      · rw [hdomF₁] at hy ⊢
        rcases ZFSet.mem_insert_iff.mp hy with rfl | hy₀
        · exact ZFSet.mem_insert_of_mem _ (hdxsub hσ)
        · exact ZFSet.mem_insert_of_mem _ (hF₀app.2.1 y hy₀ hσ)
      · rw [hdomF₁] at hy
        rcases ZFSet.mem_insert_iff.mp hy with rfl | hy₀
        · rw [apply_eq_of_mem hF₁fn (ZFSet.mem_insert _ _)]
          simp only [valx, ZFSet.mem_sep]
          have hfnI := isFunction_of_isFunc i.isFunc
          have hdomI := dom_eq_of_isFunc i.isFunc
          constructor
          · rintro ⟨_, σ, hσdom, q, hqQ, hσq, y, _, hσy, r, _, hqr, rfl⟩
            refine ⟨σ, hσdom, q, hqQ, hσq, ?_⟩
            rw [happOld σ (hdxsub hσdom), apply_eq_of_mem hF₀fn hσy, apply_eq_of_mem hfnI hqr]
          · rintro ⟨σ, hσdom, q, hqQ, hσq, rfl⟩
            have hσF : σ ∈ dom F₀ := hdxsub hσdom
            rw [happOld σ hσF]
            have hp0 := pair_apply_mem hF₀fn hσF
            have hpI := pair_apply_mem hfnI (hdomI ▸ hqQ)
            exact ⟨ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨σ, hp0⟩, i.apply_mem_P hqQ⟩,
              σ, hσdom, q, hqQ, hσq, apply F₀ σ, mem_ran.mpr ⟨σ, hp0⟩, hp0,
              apply i.fn q, i.apply_mem_P hqQ, hpI, rfl⟩
        · rw [happOld y hy₀, hF₀app.2.2 y hy₀]
          refine exists_congr fun σ => and_congr_right fun hσ =>
            exists_congr fun q => and_congr_right fun _ => and_congr_right fun _ => ?_
          rw [happOld σ (hF₀app.2.1 y hy₀ hσ)]

/-- For a complete embedding `i : Q → P` and `M`-generic `G` on `P`, `M[i⁻¹(G)] ⊆ M[G]`. -/
theorem genericExtension_subset (i : CompleteEmbedding Q P) (G : Set ZFSet.{u}) :
    genericExtension M Q.P (i.preimage G) ⊆ genericExtension M P.P G := by
  rintro x ⟨τ, hτM, hτName, rfl⟩
  exact ⟨i.mapName τ, i.mapName_mem hτM, i.isName_mapName hτName, i.val_mapName hτName⟩

end CompleteEmbedding

/-! ### Product Forcing -/

/-- The product forcing poset `P × Q` inside `M`, with coordinatewise order and top `(1_P, 1_Q)`. -/
def prodPoset (P Q : ForcingPoset M) : ForcingPoset M where
  P := ZFSet.prod P.P Q.P
  le := ZFSet.sep (fun pr => ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
      pr = ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂)
    (ZFSet.prod (ZFSet.prod P.P Q.P) (ZFSet.prod P.P Q.P))
  one := ZFSet.pair P.one Q.one
  P_mem := TransitiveModel.prod_mem P.P_mem Q.P_mem
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
        (∃ u ∈ M, u = ZFSet.pair p₁ q₁ ∧ ∃ v ∈ M, v = ZFSet.pair p₂ q₂ ∧ pr = ZFSet.pair u v) ∧
        P.Le p₁ p₂ ∧ Q.Le q₁ q₂) :=
      DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.P_mem
        (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.P_mem
          ((DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
            (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable.and
              (Delta0Pred.isPair hTrans hNe 1 0 6).toDefinable)))).and
            ((P.delta0_le 3 1).toDefinable.and (Q.delta0_le 2 0).toDefinable)))))
    have hP' : Definable1 M (fun pr => ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
        pr = ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂) := by
      refine hP.of_iff fun ρ _ => exists_congr fun p₁ => and_congr_right fun hp₁ =>
        exists_congr fun q₁ => and_congr_right fun hq₁ =>
        exists_congr fun p₂ => and_congr_right fun hp₂ =>
        exists_congr fun q₂ => and_congr_right fun hq₂ => and_congr_left fun _ => ?_
      exact ⟨fun ⟨u, _, hu, v, _, hv, hpr⟩ => hu ▸ hv ▸ hpr, fun hpr =>
        ⟨_, TransitiveModel.pair_mem (hTrans P.P_mem hp₁) (hTrans Q.P_mem hq₁), rfl,
         _, TransitiveModel.pair_mem (hTrans P.P_mem hp₂) (hTrans Q.P_mem hq₂), rfl, hpr⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem P.P_mem Q.P_mem)
        (TransitiveModel.prod_mem P.P_mem Q.P_mem))
  one_mem := TransitiveModel.pair_mem P.one_mem Q.one_mem
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩,
      p, hp, q, hq, p, hp, q, hq, rfl, P.le_refl p hp, Q.le_refl q hq⟩
  le_trans := fun x y z hxy hyz => by
    obtain ⟨_, p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, hp1, hP1, hQ1⟩ := ZFSet.mem_sep.mp hxy
    obtain ⟨_, p₂', _, q₂', _, p₃, hp₃, q₃, hq₃, hp2, hP2, hQ2⟩ := ZFSet.mem_sep.mp hyz
    obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨hy2, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hy1.symm.trans hy2)
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hp₁, hq₁⟩, ZFSet.pair_mem_prod.mpr ⟨hp₃, hq₃⟩⟩,
      p₁, hp₁, q₁, hq₁, p₃, hp₃, q₃, hq₃, rfl, hP1.trans hP2, hQ1.trans hQ2⟩
  le_one := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩,
      p, hp, q, hq, P.one, P.one_mem_P, Q.one, Q.one_mem_P, rfl, P.le_one p hp, Q.le_one q hq⟩

theorem prodPoset_le_iff {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (prodPoset P Q).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔ P.Le p₁ p₂ ∧ Q.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈ (prodPoset P Q).le ↔ _
  simp only [prodPoset, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, a₁, _, b₁, _, a₂, _, b₂, _, hp, hP, hQ⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hP, hQ⟩
  · rintro ⟨hP, hQ⟩
    exact ⟨⟨⟨hP.mem_left, hQ.mem_left⟩, hP.mem_right, hQ.mem_right⟩,
      p₁, hP.mem_left, q₁, hQ.mem_left, p₂, hP.mem_right, q₂, hQ.mem_right, rfl, hP, hQ⟩

/-- Left canonical complete embedding `p ↦ (p, 1_Q)` from `P` into `P × Q`. -/
def prodInl (P Q : ForcingPoset M) : CompleteEmbedding P (prodPoset P Q) where
  fn := ZFSet.sep (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.one))
    (ZFSet.prod P.P (prodPoset P Q).P)
  fn_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ p ∈ P.P, ∃ u ∈ M, u = ZFSet.pair p Q.one ∧
        pr = ZFSet.pair p u) :=
      (DefinablePred.bex_const hTrans P.P_mem
        (DefinablePred.ex (((Delta0Pred.isPair hTrans hNe 2 0 1).spec Q.one_mem).toDefinable.and
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.one)) := by
      refine hP.of_iff fun ρ _ => exists_congr fun p => and_congr_right fun hp => ?_
      exact ⟨fun ⟨u, _, hu, hpr⟩ => hu ▸ hpr, fun hpr =>
        ⟨_, TransitiveModel.pair_mem (hTrans P.P_mem hp) Q.one_mem, rfl, hpr⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem P.P_mem (prodPoset P Q).P_mem)
  isFunc := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    refine ⟨ZFSet.pair p Q.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩, fun y hy => ?_⟩
    obtain ⟨_, p', _, hpair⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rfl
  map_one := by
    have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.one))
        (ZFSet.prod P.P (prodPoset P Q).P)) := by
      refine ⟨fun x hx => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨_, p, _, rfl⟩ := ZFSet.mem_sep.mp hx; exact ⟨p, ZFSet.pair p Q.one, rfl⟩
      · obtain ⟨_, p₁, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
        obtain ⟨_, p₂, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl
    exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨P.one_mem_P, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩, P.one, P.one_mem_P, rfl⟩)
  mono := fun p₁ hp₁ p₂ hp₂ hle => by
    have happ : ∀ p ∈ P.P, apply (ZFSet.sep (fun pr => ∃ p ∈ P.P,
        pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) p =
        ZFSet.pair p Q.one := fun p hp => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P,
          pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair a Q.one, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩)
    rw [happ p₁ hp₁, happ p₂ hp₂, prodPoset_le_iff]
    exact ⟨hle, Q.le_refl Q.one Q.one_mem_P⟩
  incompat := fun p₁ hp₁ p₂ hp₂ hinc ⟨r, hr, hr1, hr2⟩ => by
    have happ : ∀ p ∈ P.P, apply (ZFSet.sep (fun pr => ∃ p ∈ P.P,
        pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) p =
        ZFSet.pair p Q.one := fun p hp => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P,
          pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair a Q.one, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩)
    obtain ⟨rp, hrp, rq, _, rfl⟩ := ZFSet.mem_prod.mp hr
    rw [happ p₁ hp₁, prodPoset_le_iff] at hr1
    rw [happ p₂ hp₂, prodPoset_le_iff] at hr2
    exact hinc ⟨rp, hrp, hr1.1, hr2.1⟩
  reduction := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨p, hp, fun p' hp' hp'p => ?_⟩
    have happ : apply (ZFSet.sep (fun pr => ∃ p ∈ P.P,
        pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) p' =
        ZFSet.pair p' Q.one := by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P,
          pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair a Q.one, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hp', ZFSet.pair_mem_prod.mpr ⟨hp', Q.one_mem_P⟩⟩, p', hp', rfl⟩)
    rw [happ]
    exact ⟨ZFSet.pair p' q, ZFSet.pair_mem_prod.mpr ⟨hp', hq⟩,
      prodPoset_le_iff.mpr ⟨P.le_refl p' hp', Q.le_one q hq⟩,
      prodPoset_le_iff.mpr ⟨hp'p, Q.le_refl q hq⟩⟩

/-- Right canonical complete embedding `q ↦ (1_P, q)` from `Q` into `P × Q`. -/
def prodInr (P Q : ForcingPoset M) : CompleteEmbedding Q (prodPoset P Q) where
  fn := ZFSet.sep (fun pr => ∃ q ∈ Q.P, pr = ZFSet.pair q (ZFSet.pair P.one q))
    (ZFSet.prod Q.P (prodPoset P Q).P)
  fn_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ q ∈ Q.P, ∃ u ∈ M, u = ZFSet.pair P.one q ∧
        pr = ZFSet.pair q u) :=
      (DefinablePred.bex_const hTrans Q.P_mem
        (DefinablePred.ex (((Delta0Pred.isPair hTrans hNe 0 2 1).spec P.one_mem).toDefinable.and
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun pr => ∃ q ∈ Q.P, pr = ZFSet.pair q (ZFSet.pair P.one q)) := by
      refine hP.of_iff fun ρ _ => exists_congr fun q => and_congr_right fun hq => ?_
      exact ⟨fun ⟨u, _, hu, hpr⟩ => hu ▸ hpr, fun hpr =>
        ⟨_, TransitiveModel.pair_mem P.one_mem (hTrans Q.P_mem hq), rfl, hpr⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem Q.P_mem (prodPoset P Q).P_mem)
  isFunc := by
    refine ⟨ZFSet.sep_subset, fun q hq => ?_⟩
    refine ⟨ZFSet.pair P.one q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩, fun y hy => ?_⟩
    obtain ⟨_, q', _, hpair⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair; rfl
  map_one := by
    have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P, pr = ZFSet.pair q (ZFSet.pair P.one q))
        (ZFSet.prod Q.P (prodPoset P Q).P)) :=
      ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
       fun _ _ _ h₁ h₂ => by
         obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
         obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
    exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨Q.one_mem_P, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩, Q.one, Q.one_mem_P, rfl⟩)
  mono := fun q₁ hq₁ q₂ hq₂ hle => by
    have happ : ∀ q ∈ Q.P, apply (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
        pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) q =
        ZFSet.pair P.one q := fun q hq => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
          pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩)
    rw [happ q₁ hq₁, happ q₂ hq₂, prodPoset_le_iff]
    exact ⟨P.le_refl P.one P.one_mem_P, hle⟩
  incompat := fun q₁ hq₁ q₂ hq₂ hinc ⟨r, hr, hr1, hr2⟩ => by
    have happ : ∀ q ∈ Q.P, apply (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
        pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) q =
        ZFSet.pair P.one q := fun q hq => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
          pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩)
    obtain ⟨rp, _, rq, hrq, rfl⟩ := ZFSet.mem_prod.mp hr
    rw [happ q₁ hq₁, prodPoset_le_iff] at hr1
    rw [happ q₂ hq₂, prodPoset_le_iff] at hr2
    exact hinc ⟨rq, hrq, hr1.2, hr2.2⟩
  reduction := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨q, hq, fun q' hq' hq'q => ?_⟩
    have happ : apply (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
        pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) q' =
        ZFSet.pair P.one q' := by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
          pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hq', ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq'⟩⟩, q', hq', rfl⟩)
    rw [happ]
    exact ⟨ZFSet.pair p q', ZFSet.pair_mem_prod.mpr ⟨hp, hq'⟩,
      prodPoset_le_iff.mpr ⟨P.le_one p hp, Q.le_refl q' hq'⟩,
      prodPoset_le_iff.mpr ⟨P.le_refl p hp, hq'q⟩⟩

/-- Every `M`-generic filter `G` on `P × Q` splits into `M`-generic filters `G₁` on `P` and `G₂`
on `Q` with `(p, q) ∈ G ↔ p ∈ G₁ ∧ q ∈ G₂`. -/
theorem prod_generic_split {P Q : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric (prodPoset P Q) G) :
    IsGeneric P ((prodInl P Q).preimage G) ∧ IsGeneric Q ((prodInr P Q).preimage G) ∧
      ∀ p q, ZFSet.pair p q ∈ G ↔
        p ∈ (prodInl P Q).preimage G ∧ q ∈ (prodInr P Q).preimage G := by
  have h1 := (prodInl P Q).preimage_isGeneric hG
  have h2 := (prodInr P Q).preimage_isGeneric hG
  have happL : ∀ p ∈ P.P, apply (prodInl P Q).fn p = ZFSet.pair p Q.one := fun p hp => by
    refine apply_eq_of_mem (isFunction_of_isFunc (prodInl P Q).isFunc) ?_
    dsimp only [prodInl]
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩
  have happR : ∀ q ∈ Q.P, apply (prodInr P Q).fn q = ZFSet.pair P.one q := fun q hq => by
    refine apply_eq_of_mem (isFunction_of_isFunc (prodInr P Q).isFunc) ?_
    dsimp only [prodInr]
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩
  refine ⟨h1, h2, fun p q => ?_⟩
  constructor
  · intro hpq
    obtain ⟨hp, hq⟩ := ZFSet.pair_mem_prod.mp (hG.subset hpq)
    refine ⟨⟨hp, ?_⟩, ⟨hq, ?_⟩⟩
    · rw [happL p hp]
      exact hG.upward hpq (ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩)
        (prodPoset_le_iff.mpr ⟨P.le_refl p hp, Q.le_one q hq⟩)
    · rw [happR q hq]
      exact hG.upward hpq (ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩)
        (prodPoset_le_iff.mpr ⟨P.le_one p hp, Q.le_refl q hq⟩)
  · rintro ⟨⟨hp, hpG⟩, ⟨hq, hqG⟩⟩
    rw [happL p hp] at hpG
    rw [happR q hq] at hqG
    obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hpG hqG
    obtain ⟨rp, hrp, rq, hrq, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hrG)
    rw [prodPoset_le_iff] at hr1 hr2
    exact hG.upward hrG (ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩)
      (prodPoset_le_iff.mpr ⟨hr1.1, hr2.2⟩)

/-! ### Poset Automorphisms and the Symmetry Lemma -/

/-- An order-automorphism of a forcing poset `poset` inside `M`. -/
structure PosetAutomorphism (poset : ForcingPoset M) : Type (u + 1) where
  /-- The underlying bijection `π : P → P`. -/
  fn : ZFSet.{u}
  /-- `π ∈ M`. -/
  fn_mem : fn ∈ M
  /-- `π` is a bijection on `poset.P`. -/
  isBij : IsBijection poset.P poset.P fn
  /-- `π(1) = 1`. -/
  map_one : apply fn poset.one = poset.one
  /-- Order isomorphism: `p ≤ q ↔ π(p) ≤ π(q)`. -/
  le_iff : ∀ p ∈ poset.P, ∀ q ∈ poset.P,
    poset.Le p q ↔ poset.Le (apply fn p) (apply fn q)

namespace PosetAutomorphism

variable {poset : ForcingPoset M}

theorem apply_mem_P (π : PosetAutomorphism poset) {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    apply π.fn p ∈ poset.P :=
  apply_mem_codomain π.isBij.1.1 hp

/-- Every poset automorphism is a complete embedding `poset → poset`. -/
def toCompleteEmbedding (π : PosetAutomorphism poset) : CompleteEmbedding poset poset where
  fn := π.fn
  fn_mem := π.fn_mem
  isFunc := π.isBij.1.1
  map_one := π.map_one
  mono := fun p hp q hq h => (π.le_iff p hp q hq).mp h
  incompat := fun p hp q hq hinc ⟨r, hr, hr1, hr2⟩ => by
    obtain ⟨r₀, hr₀P, hr₀r⟩ := π.isBij.2.2 r hr
    have hr₀eq : apply π.fn r₀ = r := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hr₀r
    exact hinc ⟨r₀, hr₀P, (π.le_iff r₀ hr₀P p hp).mpr (hr₀eq.symm ▸ hr1),
      (π.le_iff r₀ hr₀P q hq).mpr (hr₀eq.symm ▸ hr2)⟩
  reduction := fun p hp => by
    obtain ⟨q, hqP, hqp⟩ := π.isBij.2.2 p hp
    have hqeq : apply π.fn q = p := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hqp
    exact ⟨q, hqP, fun q' hq' hq'q =>
      ⟨apply π.fn q', π.apply_mem_P hq', poset.le_refl _ (π.apply_mem_P hq'),
        hqeq ▸ (π.le_iff q' hq' q hqP).mp hq'q⟩⟩

/-- Inverse automorphism `π⁻¹`. -/
def symm (π : PosetAutomorphism poset) : PosetAutomorphism poset where
  fn := invFunc poset.P poset.P π.fn
  fn_mem := invFunc_mem poset.P_mem poset.P_mem π.fn_mem
  isBij := by
    have hfunc : ZFSet.IsFunc poset.P poset.P (invFunc poset.P poset.P π.fn) := by
      refine ⟨ZFSet.sep_subset, fun y hy => ?_⟩
      obtain ⟨x, hx, hxy⟩ := π.isBij.2.2 y hy
      refine ⟨x, pair_mem_invFunc.mpr ⟨hx, hy, hxy⟩, fun x' hx' => ?_⟩
      obtain ⟨hx', _, hx'y⟩ := pair_mem_invFunc.mp hx'
      exact π.isBij.1.2 x' hx' x hx y hy hx'y hxy
    refine ⟨⟨hfunc, fun y₁ _ y₂ _ x _ h₁ h₂ =>
        (isFunction_of_isFunc π.isBij.1.1).2 x y₁ y₂
          (pair_mem_invFunc.mp h₁).2.2 (pair_mem_invFunc.mp h₂).2.2⟩,
      hfunc, fun x hx => ?_⟩
    obtain ⟨y, hxy, _⟩ := π.isBij.1.1.2 x hx
    have hyP := (ZFSet.pair_mem_prod.mp (π.isBij.1.1.1 hxy)).2
    exact ⟨y, hyP, pair_mem_invFunc.mpr ⟨hx, hyP, hxy⟩⟩
  map_one := by
    have h1 : ZFSet.pair poset.one poset.one ∈ π.fn := by
      have hp := pair_apply_mem (isFunction_of_isFunc π.isBij.1.1)
        ((dom_eq_of_isFunc π.isBij.1.1).symm ▸ poset.one_mem_P)
      rwa [π.map_one] at hp
    have hfn : IsFunction (invFunc poset.P poset.P π.fn) := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨y, _, x, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp); exact ⟨y, x, rfl⟩
      · obtain ⟨hb₁, ha, h1⟩ := pair_mem_invFunc.mp h₁
        obtain ⟨hb₂, _, h2⟩ := pair_mem_invFunc.mp h₂
        exact π.isBij.1.2 b₁ hb₁ b₂ hb₂ a ha h1 h2
    exact apply_eq_of_mem hfn (pair_mem_invFunc.mpr ⟨poset.one_mem_P, poset.one_mem_P, h1⟩)
  le_iff := fun p hp q hq => by
    obtain ⟨p₀, hp₀, hp₀p⟩ := π.isBij.2.2 p hp
    obtain ⟨q₀, hq₀, hq₀q⟩ := π.isBij.2.2 q hq
    have hfn : IsFunction (invFunc poset.P poset.P π.fn) := by
      refine ⟨fun z hz => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨y, _, x, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz); exact ⟨y, x, rfl⟩
      · obtain ⟨hb₁, ha, h1⟩ := pair_mem_invFunc.mp h₁
        obtain ⟨hb₂, _, h2⟩ := pair_mem_invFunc.mp h₂
        exact π.isBij.1.2 b₁ hb₁ b₂ hb₂ a ha h1 h2
    have h1 : apply (invFunc poset.P poset.P π.fn) p = p₀ :=
      apply_eq_of_mem hfn (pair_mem_invFunc.mpr ⟨hp₀, hp, hp₀p⟩)
    have h2 : apply (invFunc poset.P poset.P π.fn) q = q₀ :=
      apply_eq_of_mem hfn (pair_mem_invFunc.mpr ⟨hq₀, hq, hq₀q⟩)
    have h1' : apply π.fn p₀ = p := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hp₀p
    have h2' : apply π.fn q₀ = q := apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hq₀q
    rw [h1, h2]
    exact (h1' ▸ h2' ▸ π.le_iff p₀ hp₀ q₀ hq₀).symm

theorem apply_symm_apply (π : PosetAutomorphism poset) {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    apply π.symm.fn (apply π.fn p) = p := by
  have hpair : ZFSet.pair p (apply π.fn p) ∈ π.fn :=
    pair_apply_mem (isFunction_of_isFunc π.isBij.1.1) ((dom_eq_of_isFunc π.isBij.1.1).symm ▸ hp)
  exact apply_eq_of_mem (isFunction_of_isFunc π.symm.isBij.1.1)
    (pair_mem_invFunc.mpr ⟨hp, π.apply_mem_P hp, hpair⟩)

theorem apply_apply_symm (π : PosetAutomorphism poset) {p : ZFSet.{u}} (hp : p ∈ poset.P) :
    apply π.fn (apply π.symm.fn p) = p := by
  have hpair : ZFSet.pair p (apply π.symm.fn p) ∈ π.symm.fn :=
    pair_apply_mem (isFunction_of_isFunc π.symm.isBij.1.1)
      ((dom_eq_of_isFunc π.symm.isBij.1.1).symm ▸ hp)
  exact apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) (pair_mem_invFunc.mp hpair).2.2

/-- The induced name automorphism `autName π τ := π.toCompleteEmbedding.mapName τ`. -/
def autName (π : PosetAutomorphism poset) (τ : ZFSet.{u}) : ZFSet.{u} :=
  π.toCompleteEmbedding.mapName τ

theorem autName_mem (π : PosetAutomorphism poset) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    π.autName τ ∈ M :=
  π.toCompleteEmbedding.mapName_mem hτM

theorem isName_autName (π : PosetAutomorphism poset) {τ : ZFSet.{u}} (hτ : IsName poset.P τ) :
    IsName poset.P (π.autName τ) :=
  π.toCompleteEmbedding.isName_mapName hτ

/-- Name automorphisms fix every check name `check poset.one x`. -/
theorem autName_check (π : PosetAutomorphism poset) (x : ZFSet.{u}) :
    π.autName (check poset.one x) = check poset.one x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    ext z
    rw [autName, CompleteEmbedding.mem_mapName, mem_check]
    constructor
    · rintro ⟨σ, q, hσq, _, rfl⟩
      obtain ⟨y, hyx, hpair⟩ := mem_check.mp hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨y, hyx, by
        change ZFSet.pair (π.autName (check poset.one y)) (apply π.fn poset.one) = _
        rw [ih y hyx, π.map_one]⟩
    · rintro ⟨y, hyx, rfl⟩
      exact ⟨check poset.one y, poset.one, mem_check.mpr ⟨y, hyx, rfl⟩, poset.one_mem_P, by
        change _ = ZFSet.pair (π.autName (check poset.one y)) (apply π.fn poset.one)
        rw [ih y hyx, π.map_one]⟩

theorem autName_symm_autName (π : PosetAutomorphism poset) {τ : ZFSet.{u}}
    (hτ : IsName poset.P τ) : π.symm.autName (π.autName τ) = τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext z
    rw [autName, CompleteEmbedding.mem_mapName]
    constructor
    · rintro ⟨σ', p', hσ'p', _, rfl⟩
      obtain ⟨σ, p, hσp, hpP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hσ'p'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hσp⟩))
        (hτ.of_pair_mem hσp).1 rfl
      change ZFSet.pair (π.symm.autName (π.autName σ)) (apply π.symm.fn (apply π.fn p)) ∈ τ
      rwa [hih, π.apply_symm_apply hpP]
    · intro hz
      obtain ⟨σ, p, rfl, hpP, hσN⟩ := (isName_iff.mp hτ) z hz
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hz⟩)) hσN rfl
      refine ⟨π.autName σ, apply π.fn p,
        π.toCompleteEmbedding.mem_mapName.mpr ⟨σ, p, hz, hpP, rfl⟩, π.apply_mem_P hpP, ?_⟩
      change ZFSet.pair σ p =
        ZFSet.pair (π.symm.autName (π.autName σ)) (apply π.symm.fn (apply π.fn p))
      rw [hih, π.apply_symm_apply hpP]

theorem autName_autName_symm (π : PosetAutomorphism poset) {τ : ZFSet.{u}}
    (hτ : IsName poset.P τ) : π.autName (π.symm.autName τ) = τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext z
    rw [autName, CompleteEmbedding.mem_mapName]
    constructor
    · rintro ⟨σ', p', hσ'p', _, rfl⟩
      obtain ⟨σ, p, hσp, hpP, hpair⟩ := π.symm.toCompleteEmbedding.mem_mapName.mp hσ'p'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hσp⟩))
        (hτ.of_pair_mem hσp).1 rfl
      change ZFSet.pair (π.autName (π.symm.autName σ)) (apply π.fn (apply π.symm.fn p)) ∈ τ
      rwa [hih, π.apply_apply_symm hpP]
    · intro hz
      obtain ⟨σ, p, rfl, hpP, hσN⟩ := (isName_iff.mp hτ) z hz
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hz⟩)) hσN rfl
      refine ⟨π.symm.autName σ, apply π.symm.fn p,
        π.symm.toCompleteEmbedding.mem_mapName.mpr ⟨σ, p, hz, hpP, rfl⟩, π.symm.apply_mem_P hpP, ?_⟩
      change ZFSet.pair σ p =
        ZFSet.pair (π.autName (π.symm.autName σ)) (apply π.fn (apply π.symm.fn p))
      rw [hih, π.apply_apply_symm hpP]

private theorem forcesEq_autName_mp (π : PosetAutomorphism poset) {p σ τ : ZFSet.{u}}
    (hσ : IsName poset.P σ) (hτ : IsName poset.P τ)
    (hF : ForcesEq poset p σ τ) :
    ForcesEq poset (apply π.fn p) (π.autName σ) (π.autName τ) := by
  induction hr : σ.rank using WellFoundedLT.induction generalizing p σ τ with
  | ind α ih =>
    rw [forcesEq_iff] at hF ⊢
    obtain ⟨hpP, h1, h2⟩ := hF
    refine ⟨π.apply_mem_P hpP, fun π' s' hπ's' hs'P q' hq'P hq'p hq's => ?_,
      fun ρ' t' hρ't' ht'P q' hq'P hq'p hq't => ?_⟩
    · obtain ⟨σ₁, s, hσ₁s, hsP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hπ's'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      have hqs : poset.Le q s :=
        (π.le_iff q hqP s hsP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq's)
      obtain ⟨r, hrP, hrq, ρ₁, t, hρ₁t, htP, hrt, hFr⟩ := h1 σ₁ s hσ₁s hsP q hqP hqp hqs
      refine ⟨apply π.fn r, π.apply_mem_P hrP,
        (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
        π.autName ρ₁, apply π.fn t,
        π.toCompleteEmbedding.mem_mapName.mpr ⟨ρ₁, t, hρ₁t, htP, rfl⟩,
        π.apply_mem_P htP, (π.le_iff r hrP t htP).mp hrt,
        ih σ₁.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hσ₁s⟩))
          (hσ.of_pair_mem hσ₁s).1 (hτ.of_pair_mem hρ₁t).1 hFr rfl⟩
    · obtain ⟨ρ₁, t, hρ₁t, htP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hρ't'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      have hqt : poset.Le q t :=
        (π.le_iff q hqP t htP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq't)
      obtain ⟨r, hrP, hrq, σ₁, s, hσ₁s, hsP, hrs, hFr⟩ := h2 ρ₁ t hρ₁t htP q hqP hqp hqt
      refine ⟨apply π.fn r, π.apply_mem_P hrP,
        (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
        π.autName σ₁, apply π.fn s,
        π.toCompleteEmbedding.mem_mapName.mpr ⟨σ₁, s, hσ₁s, hsP, rfl⟩,
        π.apply_mem_P hsP, (π.le_iff r hrP s hsP).mp hrs,
        ih σ₁.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hσ₁s⟩))
          (hσ.of_pair_mem hσ₁s).1 (hτ.of_pair_mem hρ₁t).1 hFr rfl⟩

/-- Atomic equality forcing is preserved and reflected by poset automorphisms. -/
theorem forcesEq_autName_iff (π : PosetAutomorphism poset) {p σ τ : ZFSet.{u}}
    (hp : p ∈ poset.P) (hσ : IsName poset.P σ) (hτ : IsName poset.P τ) :
    ForcesEq poset p σ τ ↔ ForcesEq poset (apply π.fn p) (π.autName σ) (π.autName τ) := by
  refine ⟨π.forcesEq_autName_mp hσ hτ, fun h => ?_⟩
  have h' := π.symm.forcesEq_autName_mp (π.isName_autName hσ) (π.isName_autName hτ) h
  rwa [π.apply_symm_apply hp, π.autName_symm_autName hσ, π.autName_symm_autName hτ] at h'

/-- Atomic membership forcing is preserved and reflected by poset automorphisms. -/
theorem forcesMem_autName_iff (π : PosetAutomorphism poset) {p σ τ : ZFSet.{u}}
    (hp : p ∈ poset.P) (hσ : IsName poset.P σ) (hτ : IsName poset.P τ) :
    ForcesMem poset p σ τ ↔ ForcesMem poset (apply π.fn p) (π.autName σ) (π.autName τ) := by
  constructor
  · rintro ⟨hpP, h⟩
    refine ⟨π.apply_mem_P hpP, fun q' hq'P hq'p => ?_⟩
    let q := apply π.symm.fn q'
    have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
    have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
    obtain ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, hFr⟩ := h q hqP hqp
    exact ⟨apply π.fn r, π.apply_mem_P hrP,
      (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
      π.autName ρ, apply π.fn t,
      π.toCompleteEmbedding.mem_mapName.mpr ⟨ρ, t, hρt, htP, rfl⟩,
      π.apply_mem_P htP, (π.le_iff r hrP t htP).mp hrt,
      (π.forcesEq_autName_iff hrP hσ (hτ.of_pair_mem hρt).1).mp hFr⟩
  · rintro ⟨_, h⟩
    refine ⟨hp, fun q hqP hqp => ?_⟩
    obtain ⟨r', hr'P, hr'q, ρ', t', hρ't', ht'P, hr't, hFr'⟩ :=
      h (apply π.fn q) (π.apply_mem_P hqP) ((π.le_iff q hqP p hp).mp hqp)
    obtain ⟨ρ, t, hρt, htP, hpair⟩ := π.toCompleteEmbedding.mem_mapName.mp hρ't'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    let r := apply π.symm.fn r'
    have hrP : r ∈ poset.P := π.symm.apply_mem_P hr'P
    have hrq : poset.Le r q :=
      (π.le_iff r hrP q hqP).mpr (by rw [π.apply_apply_symm hr'P]; exact hr'q)
    have hrt : poset.Le r t :=
      (π.le_iff r hrP t htP).mpr (by rw [π.apply_apply_symm hr'P]; exact hr't)
    refine ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, ?_⟩
    rw [π.forcesEq_autName_iff hrP hσ (hτ.of_pair_mem hρt).1, π.apply_apply_symm hr'P]
    exact hFr'

/-- **Symmetry Lemma:** for any poset automorphism `π ∈ M`, any formula `φ`, any condition `p ∈ P`,
and any `P`-name assignment `ρ` in `M`,
`p ⊩* φ(ρ) ↔ π(p) ⊩* φ(π̃ ∘ ρ)`. -/
theorem forces_autName_iff (π : PosetAutomorphism poset) (φ : ZFFormula) {p : ZFSet.{u}}
    (hp : p ∈ poset.P) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M) (hρN : ∀ i, IsName poset.P (ρ i)) :
    Forces poset φ p ρ ↔ Forces poset φ (apply π.fn p) (π.autName ∘ ρ) := by
  induction φ generalizing p ρ with
  | mem i j => exact π.forcesMem_autName_iff hp (hρN i) (hρN j)
  | eq i j => exact π.forcesEq_autName_iff hp (hρN i) (hρN j)
  | not φ ih =>
    constructor
    · rintro ⟨hpP, h⟩
      refine ⟨π.apply_mem_P hpP, fun q' hq'P hq'p hq'F => ?_⟩
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      have hqF : Forces poset φ q ρ :=
        (ih hqP hρM hρN).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'F)
      exact h q hqP hqp hqF
    · rintro ⟨_, h⟩
      refine ⟨hp, fun q hqP hqp hqF => ?_⟩
      exact h (apply π.fn q) (π.apply_mem_P hqP) ((π.le_iff q hqP p hp).mp hqp)
        ((ih hqP hρM hρN).mp hqF)
  | and φ ψ ih₁ ih₂ =>
    exact and_congr (ih₁ hp hρM hρN) (ih₂ hp hρM hρN)
  | ex φ ih =>
    constructor
    · rintro ⟨hpP, h⟩
      refine ⟨π.apply_mem_P hpP, fun q' hq'P hq'p => ?_⟩
      let q := apply π.symm.fn q'
      have hqP : q ∈ poset.P := π.symm.apply_mem_P hq'P
      have hqp : poset.Le q p :=
      (π.le_iff q hqP p hpP).mpr (by rw [π.apply_apply_symm hq'P]; exact hq'p)
      obtain ⟨r, hrP, hrq, τ, hτM, hτN, hFr⟩ := h q hqP hqp
      have hM' : ∀ i, envCons τ ρ i ∈ M := fun | 0 => hτM | i + 1 => hρM i
      have hN' : ∀ i, IsName poset.P (envCons τ ρ i) := fun | 0 => hτN | i + 1 => hρN i
      have hcomp : π.autName ∘ envCons τ ρ = envCons (π.autName τ) (π.autName ∘ ρ) := by
        funext i; cases i <;> rfl
      refine ⟨apply π.fn r, π.apply_mem_P hrP,
        (by rw [← π.apply_apply_symm hq'P]; exact (π.le_iff r hrP q hqP).mp hrq),
        π.autName τ, π.autName_mem hτM, π.isName_autName hτN, ?_⟩
      rw [← hcomp]
      exact (ih hrP hM' hN').mp hFr
    · rintro ⟨_, h⟩
      refine ⟨hp, fun q hqP hqp => ?_⟩
      obtain ⟨r', hr'P, hr'q, τ', hτ'M, hτ'N, hFr'⟩ :=
        h (apply π.fn q) (π.apply_mem_P hqP) ((π.le_iff q hqP p hp).mp hqp)
      let r := apply π.symm.fn r'
      have hrP : r ∈ poset.P := π.symm.apply_mem_P hr'P
      have hrq : poset.Le r q :=
      (π.le_iff r hrP q hqP).mpr (by rw [π.apply_apply_symm hr'P]; exact hr'q)
      let τ := π.symm.autName τ'
      have hτM : τ ∈ M := π.symm.autName_mem hτ'M
      have hτN : IsName poset.P τ := π.symm.isName_autName hτ'N
      have hM' : ∀ i, envCons τ ρ i ∈ M := fun | 0 => hτM | i + 1 => hρM i
      have hN' : ∀ i, IsName poset.P (envCons τ ρ i) := fun | 0 => hτN | i + 1 => hρN i
      have hcomp : π.autName ∘ envCons τ ρ = envCons τ' (π.autName ∘ ρ) := by
        funext i; cases i with
        | zero => exact π.autName_autName_symm hτ'N
        | succ i => rfl
      refine ⟨r, hrP, hrq, τ, hτM, hτN, ?_⟩
      rw [ih hrP hM' hN', π.apply_apply_symm hr'P, hcomp]
      exact hFr'

/-- A forcing poset is **(weakly) homogeneous** if for any two conditions `p, q ∈ P` there is an
automorphism `π ∈ M` with `π(p)` compatible with `q`. -/
def IsHomogeneous (poset : ForcingPoset M) : Prop :=
  ∀ p ∈ poset.P, ∀ q ∈ poset.P, ∃ π : PosetAutomorphism poset, poset.Compat (apply π.fn p) q

/-- **Weak Homogeneity Theorem:** in a homogeneous forcing poset, the top condition `1` decides
every formula whose parameters are all check names `check poset.one (ρ i)`. -/
theorem homogeneity_decides_check {poset : ForcingPoset M} (hhom : IsHomogeneous poset)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}} (hρM : ∀ i, ρ i ∈ M) :
    Forces poset φ poset.one (check poset.one ∘ ρ) ∨
      Forces poset (.not φ) poset.one (check poset.one ∘ ρ) := by
  have hckM : ∀ i, (check poset.one ∘ ρ) i ∈ M := fun i => check_mem poset.one_mem (hρM i)
  have hckN : ∀ i, IsName poset.P ((check poset.one ∘ ρ) i) := fun i =>
    isName_check poset.one_mem_P (ρ i)
  by_cases hex : ∃ p ∈ poset.P, Forces poset φ p (check poset.one ∘ ρ)
  · left
    obtain ⟨p, hpP, hpF⟩ := hex
    refine Forces.of_dense poset.one_mem_P fun q hqP _ => ?_
    obtain ⟨π, r, hrP, hrπp, hrq⟩ := hhom p hpP q hqP
    have hcomp : π.autName ∘ (check poset.one ∘ ρ) = check poset.one ∘ ρ := by
      funext i; exact π.autName_check (ρ i)
    have hπF : Forces poset φ (apply π.fn p) (check poset.one ∘ ρ) :=
      hcomp ▸ (π.forces_autName_iff φ hpP hckM hckN).mp hpF
    exact ⟨r, hrP, hrq, hπF.mono hrπp⟩
  · right
    push Not at hex
    exact ⟨poset.one_mem_P, fun q hqP _ hqF => hex q hqP hqF⟩

end PosetAutomorphism

end TopologyByExample.Forcing

end

end _Consolidated_002

-- Source: TopologyByExample.Forcing.Preservation
section _Consolidated_003

/-!
# Preservation Theorems for CCC and `σ`-Closed Forcing

This file proves the core preservation theorems for countable transitive models `M : CTM`:

* Semantic characterizations of forcing over a `CTM` via Rasiowa–Sikorski
  (`forces_iff_forall_generic`, `forcesEq_iff_forall_generic`, `forcesMem_iff_forall_generic`).
* **Countable Chain Condition (`HasCCC`)**:
  - `ccc_countable_approx`: every function `f : a → b` in `M[G]` (`a, b ∈ M`) is covered by a
    function `F ∈ M` on `a` whose values are countable subsets of `b` in `M`.
  - `ccc_preserves_cardinals`: ccc forcing preserves all cardinals `κ ∈ M`.
  - `ccc_aleph1In_eq` and `ccc_aleph2In_eq`: ccc forcing preserves `ω₁^M` and `ω₂^M`.
* **`σ`-Closed Forcing (`IsSigmaClosed`)**:
  - `sigmaClosed_no_new_omega_seq`: `σ`-closed forcing adds no new functions `ω → x` for `x ∈ M`.
  - `sigmaClosed_powersetIn_omega_eq`: `σ`-closed forcing adds no new subsets of `ω`.
  - `sigmaClosed_aleph1In_eq`: `σ`-closed forcing preserves `ω₁^M`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Semantic Characterization of Forcing over a `CTM` -/

/-- Over a countable transitive model `M : CTM`, `p ⊩* φ(ρ)` iff `φ(ρ^H)` holds in every generic
extension `M[H]` with `p ∈ H`. -/
theorem forces_iff_forall_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (φ : ZFFormula) {p : ZFSet.{u}} (hp : p ∈ poset.P) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M.carrier) (hρN : ∀ i, IsName poset.P (ρ i)) :
    Forces poset φ p ρ ↔
      ∀ G : Set ZFSet.{u}, IsGeneric poset G → p ∈ G →
        Realize (genericExtension M.carrier poset.P G) φ (val G ∘ ρ) := by
  constructor
  · intro hF G hG hpG
    exact (truth_lemma hG φ hρM hρN).mpr ⟨p, hpG, hF⟩
  · intro hall
    refine Forces.of_dense hp fun q hq hqp => ?_
    obtain ⟨H, hH, hqH⟩ := exists_generic M poset hq
    have hpH : p ∈ H := hH.upward hqH hp hqp
    obtain ⟨t, htH, htF⟩ := (truth_lemma hH φ hρM hρN).mp (hall H hH hpH)
    obtain ⟨r, hrH, hrq, hrt⟩ := hH.directed hqH htH
    exact ⟨r, hH.subset hrH, hrq, htF.mono hrt⟩

/-- Over a `CTM`, `ForcesEq poset p σ τ` iff `σ^H = τ^H` for every `M`-generic `H` with `p ∈ H`. -/
theorem forcesEq_iff_forall_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {p σ τ : ZFSet.{u}} (hp : p ∈ poset.P)
    (hσM : σ ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hσN : IsName poset.P σ) (hτN : IsName poset.P τ) :
    ForcesEq poset p σ τ ↔
      ∀ G : Set ZFSet.{u}, IsGeneric poset G → p ∈ G → val G σ = val G τ := by
  constructor
  · intro hF G hG hpG
    exact (truth_eq hG hσM hτM hσN hτN).mpr ⟨p, hpG, hF⟩
  · intro hall
    refine ForcesEq.of_dense hp fun q hq hqp => ?_
    obtain ⟨H, hH, hqH⟩ := exists_generic M poset hq
    have hpH : p ∈ H := hH.upward hqH hp hqp
    obtain ⟨t, htH, htF⟩ := (truth_eq hH hσM hτM hσN hτN).mp (hall H hH hpH)
    obtain ⟨r, hrH, hrq, hrt⟩ := hH.directed hqH htH
    exact ⟨r, hH.subset hrH, hrq, ForcesEq.mono htF hrt⟩

/-- Over a `CTM`, `ForcesMem poset p σ τ` iff `σ^H ∈ τ^H` for every `M`-generic `H` with `p ∈ H`. -/
theorem forcesMem_iff_forall_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {p σ τ : ZFSet.{u}} (hp : p ∈ poset.P)
    (hσM : σ ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hσN : IsName poset.P σ) (hτN : IsName poset.P τ) :
    ForcesMem poset p σ τ ↔
      ∀ G : Set ZFSet.{u}, IsGeneric poset G → p ∈ G → val G σ ∈ val G τ := by
  constructor
  · intro hF G hG hpG
    exact (truth_mem hG hσM hτM hσN hτN).mpr ⟨p, hpG, hF⟩
  · intro hall
    refine ForcesMem.of_dense hp fun q hq hqp => ?_
    obtain ⟨H, hH, hqH⟩ := exists_generic M poset hq
    have hpH : p ∈ H := hH.upward hqH hp hqp
    obtain ⟨t, htH, htF⟩ := (truth_mem hH hσM hτM hσN hτN).mp (hall H hH hpH)
    obtain ⟨r, hrH, hrq, hrt⟩ := hH.directed hqH htH
    exact ⟨r, hH.subset hrH, hrq, ForcesMem.mono htF hrt⟩

/-! ### Definability Helper for `q ⊩* (check x, check y) ∈ τ` -/

private theorem definable3_forcesPairMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun q x y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) := by
  have hCk := definable2_check (M := M) poset.one_mem
  have hOp := definable3_opairName (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  -- `∃ cx ∈ M, cx = check one x ∧ ∃ cy ∈ M, cy = check one y ∧ ∃ op ∈ M, op = opairName one cx cy ∧
  --   ForcesMem poset q op τ`
  -- Wait: use `hFM.spec` for `τ` by reindexing first!
  have hFMτ : Definable2 M (fun q op => ForcesMem poset q op τ) := by
    have h := (hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM
    exact h.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ cx ∈ M, cx = check poset.one (ρ 1) ∧
      ∃ cy ∈ M, cy = check poset.one (ρ 2) ∧
      ∃ op ∈ M, op = opairName poset.one cx cy ∧
      ForcesMem poset (ρ 0) op τ) :=
    (DefinablePred.ex
      ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((hCk.reindex (fun | 0 => 4 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hOp.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
                (hFMτ.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨cx, _, rfl, cy, _, rfl, op, _, rfl, hF⟩; exact hF
  · intro hF
    have hcxM := check_mem poset.one_mem (hρ 1)
    have hcyM := check_mem poset.one_mem (hρ 2)
    have hopM := opairName_mem poset.one_mem hcxM hcyM
    exact ⟨_, hcxM, rfl, _, hcyM, rfl, _, hopM, rfl, hF⟩

/-! ### Countable Chain Condition (CCC) and Cardinal Preservation -/

/-- A forcing poset `poset` in `M` has the **countable chain condition (ccc)** if every
antichain `A ∈ M` of `poset` is countable in `M`. -/
def HasCCC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → IsCountableIn M A

private theorem ccc_approx_countable (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset)
    {a b τ p₀ x : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hp₀P : p₀ ∈ poset.P) (hx : x ∈ a)
    (hp₀F : Forces poset (ZFFormula.isFunc 0 1 2) p₀
      (envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅))))) :
    IsCountableIn M.carrier (ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hxM : x ∈ M.carrier := hTrans ha hx
  have hp₀M : p₀ ∈ M.carrier := hTrans poset.P_mem hp₀P
  have hFPM := definable3_forcesPairMem poset hτM
  let Ax := ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b
  have hFMx : Definable2 M.carrier (fun q y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
    ((hFPM.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hxM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hAxM : Ax ∈ M.carrier := by
    have hP : Definable1 M.carrier (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
      (DefinablePred.bex_const hTrans poset.P_mem
        (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFMx)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP hb
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  let g := ZFSet.sep (fun p => ∃ y ∈ Ax, ∃ q ∈ poset.P, p = ZFSet.pair y q ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
        ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ)
    (ZFSet.prod Ax poset.P)
  have hgM : g ∈ M.carrier := by
    have hMin : DefinablePred M.carrier (fun ρ =>
        ∀ η ∈ ρ 0, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q'
              (opairName poset.one (check poset.one x) (check poset.one (ρ 2))) τ) :=
      (DefinablePred.ball hTrans 0
        (DefinablePred.ball_const hTrans poset.P_mem
          ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
            (((poset.delta0_le 1 0).spec hp₀M).toDefinable.imp
              (hFMx.reindex (fun | 0 => 0 | 1 => 4 | n => n)).not)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP : Definable1 M.carrier (fun p => ∃ y ∈ Ax, ∃ q ∈ poset.P, p = ZFSet.pair y q ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
            ¬ ForcesMem poset q'
                (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
      (DefinablePred.bex_const hTrans hAxM
        (DefinablePred.bex_const hTrans poset.P_mem
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hTrans hγM
              ((Delta0Pred.pair_mem_const hTrans hNe heM 0 1).toDefinable.and
                (((poset.delta0_le 2 0).spec hp₀M).toDefinable.and
                  ((hFMx.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and hMin))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hAxM poset.P_mem)
  have hgmem : ∀ y q, ZFSet.pair y q ∈ g ↔ y ∈ Ax ∧ q ∈ poset.P ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
        ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ := by
    intro y q
    simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact ⟨fun ⟨⟨hy, hq⟩, y', _, q', _, hp, hr⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hy, hq, hr⟩,
      fun ⟨hy, hq, hr⟩ => ⟨⟨hy, hq⟩, y, hy, q, hq, rfl, hr⟩⟩
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
    | 2 => hτName | _ + 3 => isName_empty poset.P
  have hCompatEq : ∀ y₁ ∈ b, ∀ y₂ ∈ b, ∀ q₁ q₂,
      poset.Le q₁ p₀ → poset.Le q₂ p₀ →
      ForcesMem poset q₁ (opairName poset.one (check poset.one x) (check poset.one y₁)) τ →
      ForcesMem poset q₂ (opairName poset.one (check poset.one x) (check poset.one y₂)) τ →
      poset.Compat q₁ q₂ → y₁ = y₂ := by
    intro y₁ hy₁ y₂ hy₂ q₁ q₂ hq₁p hq₂p hF₁ hF₂ ⟨r, hrP, hrq₁, hrq₂⟩
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H : p₀ ∈ H := hH.upward hrH hp₀P (hrq₁.trans hq₁p)
    have hq₁H : q₁ ∈ H := hH.upward hrH hq₁p.mem_left hrq₁
    have hq₂H : q₂ ∈ H := hH.upward hrH hq₂p.mem_left hrq₂
    have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
    have hTransMH := isTransitiveClass_genericExtension hTrans poset.P H
    rw [ZFFormula.realize_isFunc hTransMH
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ,
      val_check hH.one_mem] at hRealH
    have hm₁ : ZFSet.pair x y₁ ∈ val H τ := by
      have h := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
          (check_mem poset.one_mem (hTrans hb hy₁))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₁)) hτName).mpr ⟨q₁, hq₁H, hF₁⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at h
    have hm₂ : ZFSet.pair x y₂ ∈ val H τ := by
      have h := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
          (check_mem poset.one_mem (hTrans hb hy₂))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₂)) hτName).mpr ⟨q₂, hq₂H, hF₂⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at h
    exact (isFunction_of_isFunc hRealH).2 x y₁ y₂ hm₁ hm₂
  have hgFunc : ZFSet.IsFunc Ax (ran g) g := by
    refine ⟨fun p hp => ?_, fun y hy => ?_⟩
    · obtain ⟨y, hy, q, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hy, mem_ran.mpr ⟨y, hp⟩⟩
    · obtain ⟨hyb, q', hq'P, hq'p, hq'F⟩ := ZFSet.mem_sep.mp hy
      let S : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ }
      have hSne : S.Nonempty := by
        obtain ⟨ξ, hξγ, hξq⟩ := heSurj q' hq'P
        exact ⟨ξ.rank, ξ, hξγ, rfl, q', hq'P, hξq, hq'p, hq'F⟩
      obtain ⟨ξ₀, hξ₀γ, hξ₀r, q₀, hq₀P, hξ₀q₀, hq₀p, hq₀F⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hmin : ∀ η ∈ ξ₀, ∀ q₁ ∈ poset.P, ZFSet.pair η q₁ ∈ e → poset.Le q₁ p₀ →
          ¬ ForcesMem poset q₁ (opairName poset.one (check poset.one x) (check poset.one y)) τ := by
        intro η hη q₁ hq₁P hηq₁ hq₁p hq₁F
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η, hγOrd.isTransitive.mem_trans hη hξ₀γ, rfl, q₁, hq₁P, hηq₁, hq₁p, hq₁F⟩
          (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
      refine ⟨q₀, (hgmem y q₀).mpr ⟨hy, hq₀P, ξ₀, hξ₀γ, hξ₀q₀, hq₀p, hq₀F, hmin⟩, fun q₁ hq₁ => ?_⟩
      obtain ⟨_, hq₁P, ξ₁, hξ₁γ, hξ₁q₁, hq₁p, hq₁F, hmin₁⟩ := (hgmem y q₁).mp hq₁
      have hξeq : ξ₁ = ξ₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₀γ) with
          hlt | heq | hgt
        · exact (hmin ξ₁ hlt q₁ hq₁P hξ₁q₁ hq₁p hq₁F).elim
        · exact heq
        · exact (hmin₁ ξ₀ hgt q₀ hq₀P hξ₀q₀ hq₀p hq₀F).elim
      exact (isFunction_of_isFunc heFunc).2 ξ₀ q₁ q₀ (hξeq ▸ hξ₁q₁) hξ₀q₀
  have hgInj : IsInjection Ax (ran g) g := by
    refine ⟨hgFunc, fun y₁ hy₁ y₂ hy₂ q _ h₁ h₂ => ?_⟩
    obtain ⟨_, hqP, _, _, _, hqp₁, hF₁, _⟩ := (hgmem y₁ q).mp h₁
    obtain ⟨_, _, _, _, _, hqp₂, hF₂, _⟩ := (hgmem y₂ q).mp h₂
    exact hCompatEq y₁ (ZFSet.mem_sep.mp hy₁).1 y₂ (ZFSet.mem_sep.mp hy₂).1 q q
      hqp₁ hqp₂ hF₁ hF₂ (ForcingPoset.Compat.refl hqP)
  have hAnti : poset.IsAntichain (ran g) := by
    refine ⟨fun q hq => ?_, fun q₁ hq₁ q₂ hq₂ hne hcomp => ?_⟩
    · obtain ⟨y, hyq⟩ := mem_ran.mp hq
      exact (hgmem y q).mp hyq |>.2.1
    · obtain ⟨y₁, hy₁q⟩ := mem_ran.mp hq₁
      obtain ⟨y₂, hy₂q⟩ := mem_ran.mp hq₂
      obtain ⟨hy₁A, _, _, _, _, hqp₁, hF₁, _⟩ := (hgmem y₁ q₁).mp hy₁q
      obtain ⟨hy₂A, _, _, _, _, hqp₂, hF₂, _⟩ := (hgmem y₂ q₂).mp hy₂q
      have hyeq := hCompatEq y₁ (ZFSet.mem_sep.mp hy₁A).1 y₂ (ZFSet.mem_sep.mp hy₂A).1
        q₁ q₂ hqp₁ hqp₂ hF₁ hF₂ hcomp
      subst hyeq
      exact hne ((isFunction_of_isFunc hgFunc).2 y₁ q₁ q₂ hy₁q hy₂q)
  exact isCountableIn_of_hasInjectionIn hAxM (ran_mem hgM) ⟨g, hgM, hgInj⟩
    (hccc (ran g) (ran_mem hgM) hAnti)

/-- **CCC Countable Approximation Lemma:** if `poset` has the ccc in `M : CTM`, `G` is
`M`-generic, `a, b ∈ M`, and `f ∈ M[G]` is a function `a → b`, then there exists `F ∈ M`
with `dom F = a` assigning to each `x ∈ a` a set `apply F x ⊆ b` countable in `M` with
`apply f x ∈ apply F x`. -/
theorem ccc_countable_approx (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a b f : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hfMG : f ∈ genericExtension M.carrier poset.P G) (hfFunc : ZFSet.IsFunc a b f) :
    ∃ F ∈ M.carrier, IsFunction F ∧ dom F = a ∧
      (∀ x ∈ a, apply F x ⊆ b ∧ IsCountableIn M.carrier (apply F x)) ∧
      (∀ x ∈ a, apply f x ∈ apply F x) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  obtain ⟨τ, hτM, hτName, rfl⟩ := hfMG
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem ha
    | 1 => check_mem poset.one_mem hb
    | 2 => hτM
    | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P a
    | 1 => isName_check poset.one_mem_P b
    | 2 => hτName
    | _ + 3 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G)
      (ZFFormula.isFunc 0 1 2) (val G ∘ ρFunc) := by
    have hTransMG := isTransitiveClass_genericExtension hTrans poset.P G
    rw [ZFFormula.realize_isFunc hTransMG
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hG.one_mem]
    exact hfFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isFunc 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hTrans poset.P_mem hp₀P
  let R : ZFSet.{u} → ZFSet.{u} → Prop := fun x y =>
    ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hFPM := definable3_forcesPairMem poset hτM
  have hRDef : Definable2 M.carrier R :=
    (DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFPM)).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]; exact Iff.rfl
  let Approx : ZFSet.{u} → ZFSet.{u} := fun x => ZFSet.sep (R x) b
  have hApproxMem : ∀ x ∈ a, Approx x ∈ M.carrier := fun x hx =>
    TransitiveModel.sep_mem_of_definable
      ((hRDef.spec (hTrans ha hx)).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hb
  have hApproxDef : Definable2 M.carrier (fun x S => S = Approx x) := by
    have h1 : DefinablePred M.carrier (fun ρ =>
        (∀ y ∈ ρ 1, y ∈ b ∧ R (ρ 0) y) ∧ (∀ y ∈ b, R (ρ 0) y → y ∈ ρ 1)) :=
      (DefinablePred.ball hTrans 1
        ((Delta0Pred.mem_const hb 0).toDefinable.and
          (hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).and
        (DefinablePred.ball_const hTrans hb
          ((hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
            (Delta0Pred.mem hNe 0 2).toDefinable))
    refine h1.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb'⟩; ext y; rw [ZFSet.mem_sep]
      exact ⟨hf y, fun ⟨hyb, hR⟩ => hb' y hyb hR⟩
    · intro heq; rw [heq]
      exact ⟨fun y hy => ZFSet.mem_sep.mp hy, fun y hyb hR => ZFSet.mem_sep.mpr ⟨hyb, hR⟩⟩
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem ha hApproxMem hApproxDef
  refine ⟨F, hFM, hFFn, hFdom, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hFapp x hx]
    exact ⟨ZFSet.sep_subset, ccc_approx_countable M poset hccc ha hb hτM hτName hp₀P hx hp₀F⟩
  · rw [hFapp x hx]
    have hyb : apply (val G τ) x ∈ b := apply_mem_codomain hfFunc hx
    have hpair : ZFSet.pair x (apply (val G τ) x) ∈ val G τ :=
      pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hx)
    have hval : val G (opairName poset.one (check poset.one x)
        (check poset.one (apply (val G τ) x))) ∈ val G τ := by
      rwa [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem]
    have hxM := hTrans ha hx
    have hyM := hTrans hb hyb
    obtain ⟨q₁, hq₁G, hq₁F⟩ := (truth_mem hG
      (opairName_mem poset.one_mem (check_mem poset.one_mem hxM) (check_mem poset.one_mem hyM)) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
        (isName_check poset.one_mem_P (apply (val G τ) x))) hτName).mp hval
    obtain ⟨q, hqG, hqp₀, hqq₁⟩ := hG.directed hp₀G hq₁G
    exact ZFSet.mem_sep.mpr ⟨hyb, q, hG.subset hqG, hqp₀, ForcesMem.mono hq₁F hqq₁⟩

/-- Finite pigeonhole principle: for `k : ℕ`, there is no injection `zfNat (k + 1) ↪ zfNat k`. -/
private theorem not_isInjection_zfNat_succ (k : ℕ) (f : ZFSet.{u}) :
    ¬ IsInjection (zfNat.{u} (k + 1)) (zfNat.{u} k) f := by
  intro hInj
  -- Map `Fin (k + 1) → Fin k` using `apply f (zfNat i)`!
  have hmap : ∀ i : Fin (k + 1), ∃ j : Fin k, apply f (zfNat.{u} i.val) = zfNat.{u} j.val := by
    intro i
    have hi : zfNat.{u} i.val ∈ zfNat.{u} (k + 1) := zfNat_mem_iff.mpr i.isLt
    have hmem : apply f (zfNat.{u} i.val) ∈ zfNat.{u} k := apply_mem_codomain hInj.1 hi
    have hw : apply f (zfNat.{u} i.val) ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive.mem_trans hmem (zfNat_mem_omega k)
    obtain ⟨m, hm⟩ := mem_omega_iff.mp hw
    have hmk : m < k := zfNat_mem_iff.mp (hm ▸ hmem)
    exact ⟨⟨m, hmk⟩, hm⟩
  let φ : Fin (k + 1) → Fin k := fun i => Classical.choose (hmap i)
  have hφ : Function.Injective φ := by
    intro i₁ i₂ heq
    have h1 := Classical.choose_spec (hmap i₁)
    have h2 := Classical.choose_spec (hmap i₂)
    have happ : apply f (zfNat.{u} i₁.val) = apply f (zfNat.{u} i₂.val) := by
      rw [h1, h2]
      change zfNat.{u} (φ i₁).val = zfNat.{u} (φ i₂).val
      rw [heq]
    have hz := hInj.apply_inj (zfNat_mem_iff.mpr i₁.isLt) (zfNat_mem_iff.mpr i₂.isLt) happ
    exact Fin.ext (zfNat_injective hz)
  have hcard := Fintype.card_le_of_injective φ hφ
  simp only [Fintype.card_fin] at hcard
  omega

/-- **CCC Preserves All Cardinals:** if `poset` has the ccc in `M : CTM` and `G` is `M`-generic,
then every cardinal `κ ∈ M` remains a cardinal in `M[G]`. -/
theorem ccc_preserves_cardinals (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκ : IsCardinalIn M.carrier κ) :
    IsCardinalIn (M.extend poset hG).carrier κ := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  refine ⟨hκ.1, fun α hα hinj => ?_⟩
  have hαM : α ∈ M.carrier := TransitiveModel.trans hκM hα
  have hαOrd : α.IsOrdinal := hκ.1.mem hα
  by_cases hαw : α ∈ ZFSet.omega
  · -- Finite case: `α = zfNat k` for some `k`, and `zfNat (k + 1) ⊆ κ` injects into `zfNat k`!
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hαw
    have hsub : zfNat.{u} (k + 1) ⊆ κ := by
      intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzk
      · exact hα
      · exact hκ.1.isTransitive.mem_trans hzk hα
    have hk1MG : zfNat.{u} (k + 1) ∈ (M.extend poset hG).carrier :=
      subset_genericExtension poset hG.one_mem
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega (k + 1)))
    have hκMG : κ ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem hκM
    have hkMG : zfNat.{u} k ∈ (M.extend poset hG).carrier :=
      subset_genericExtension poset hG.one_mem hαM
    obtain ⟨f, _, hfinj⟩ :=
      hasInjectionIn_trans hk1MG hκMG hkMG (hasInjectionIn_of_subset hk1MG hsub) hinj
    exact not_isInjection_zfNat_succ k f hfinj
  · -- Infinite case: `ω ⊆ α`, get surjection `g : α ↠ κ` in `M[G]`, apply `ccc_countable_approx`!
    have hWsub : ZFSet.omega ⊆ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hαOrd with hlt | rfl | hgt
      · exact hαOrd.isTransitive _ hlt
      · exact fun _ h => h
      · exact (hαw hgt).elim
    have hκMG : κ ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem hκM
    have hαMG : α ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem hαM
    obtain ⟨g, hgMG, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hκMG hαMG hα hinj
    obtain ⟨F, hFM, hFFn, hFdom, hFcnt, hFcov⟩ :=
      ccc_countable_approx M poset hccc hG hαM hκM hgMG hgFunc
    have hκsub : κ ⊆ ZFSet.sUnion (ran F) := by
      intro β hβ
      obtain ⟨ξ, hξα, hξβ⟩ := hgSurj β hβ
      have hβeq : β = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξβ).symm
      refine ZFSet.mem_sUnion.mpr ⟨apply F ξ,
        mem_ran.mpr ⟨ξ, pair_apply_mem hFFn (hFdom ▸ hξα)⟩, hβeq ▸ hFcov ξ hξα⟩
    have hUinj : HasInjectionIn M.carrier (ZFSet.sUnion (ran F)) α :=
      hasInjectionIn_sUnion_of_indexed_countable hαM
        (hasInjectionIn_infinite_ord_prod_omega hαM hαOrd hWsub) hFM hFFn hFdom
        fun ξ hξ => (hFcnt ξ hξ).2
    exact hκ.2 α hα (hasInjectionIn_trans hκM (TransitiveModel.sUnion_mem (ran_mem hFM)) hαM
      (hasInjectionIn_of_subset hκM hκsub) hUinj)

/-- CCC forcing preserves `ω₁^M`. -/
theorem ccc_aleph1In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have h1Card := ccc_preserves_cardinals M poset hccc hG aleph1In_mem isCardinalIn_aleph1In
  refine (eq_aleph1In_of_char (M := (M.extend poset hG).carrier)
    (subset_genericExtension poset hG.one_mem aleph1In_mem) isOrdinal_aleph1In
    (h1Card.2 ZFSet.omega omega_mem_aleph1In) fun α hα => ?_).symm
  obtain ⟨f, hfM, hfinj⟩ := isCountableIn_of_mem_aleph1In (M := M.carrier) hα
  exact ⟨f, subset_genericExtension poset hG.one_mem hfM, hfinj⟩

/-- CCC forcing preserves `ω₂^M`. -/
theorem ccc_aleph2In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph2In (M.extend poset hG).carrier = aleph2In M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have h2Card := ccc_preserves_cardinals M poset hccc hG aleph2In_mem isCardinalIn_aleph2In
  have h1eq := ccc_aleph1In_eq M poset hccc hG
  have h2Ord := isOrdinal_aleph2In (M := (M.extend poset hG).carrier)
  rcases ZFSet.IsOrdinal.mem_trichotomous h2Ord (isOrdinal_aleph2In (M := M.carrier)) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfinj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hlt
    have hno := not_hasInjectionIn_aleph2In_aleph1In (M := (M.extend poset hG).carrier)
    rw [h1eq] at hno
    exact hno ⟨f, subset_genericExtension poset hG.one_mem hfM, hfinj⟩
  · exact heq
  · exfalso
    have hinj := hasInjectionIn_of_mem_cardSuccIn (M := (M.extend poset hG).carrier)
      (aleph1In_mem (M := (M.extend poset hG).carrier)) hgt
    rw [h1eq] at hinj
    exact h2Card.2 (aleph1In M.carrier) aleph1In_mem_aleph2In hinj

/-! ### `σ`-Closed Forcing and No New `ω`-Sequences -/

/-- A forcing poset `poset` in `M` is **`σ`-closed** (countably closed) if every descending
`ω`-sequence in `M` has a lower bound in `poset.P`. -/
def IsSigmaClosed (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ s ∈ M, ZFSet.IsFunc ZFSet.omega poset.P s →
    (∀ n : ℕ, poset.Le (apply s (zfNat.{u} (n + 1))) (apply s (zfNat.{u} n))) →
    ∃ q ∈ poset.P, ∀ n : ℕ, poset.Le q (apply s (zfNat.{u} n))

/-- Extract the previous condition from `r` at stage `n` (`p` if `n = ∅`, otherwise the first
component of `r(k)` for `n = insert k k`). -/
private def prevCond {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (p x n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then p
  else ZFSet.sUnion (ZFSet.sep (fun q => ∃ k ∈ n, n = insert k k ∧
    ∃ y ∈ x, ZFSet.pair k (ZFSet.pair q y) ∈ r) poset.P)

private theorem prevCond_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {p x n r : ZFSet.{u}} (hpM : p ∈ M) (hxM : x ∈ M) (hn : n ∈ M) (hr : r ∈ M) :
    prevCond poset p x n r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  unfold prevCond
  split_ifs
  · exact hpM
  · have hP : Definable1 M (fun q => ∃ k ∈ n, n = insert k k ∧
        ∃ y ∈ x, ∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair k u ∈ r) :=
      (DefinablePred.bex_const hTrans hn
        (((Delta0Pred.isSucc hTrans hNe 1 0).spec hn).toDefinable.and
          (DefinablePred.bex_const hTrans hxM
            (DefinablePred.ex
              ((Delta0Pred.isPair hTrans hNe 3 1 0).toDefinable.and
                (Delta0Pred.pair_mem_const hTrans hNe hr 2 0).toDefinable))))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun q => ∃ k ∈ n, n = insert k k ∧
        ∃ y ∈ x, ZFSet.pair k (ZFSet.pair q y) ∈ r) := by
      refine hP.of_iff fun ρ hρ => exists_congr fun k => and_congr_right fun _ =>
        and_congr_right fun _ => exists_congr fun y => and_congr_right fun hy => ?_
      exact ⟨fun ⟨u, _, hu, hku⟩ => hu ▸ hku, fun hku =>
        ⟨_, TransitiveModel.pair_mem (hρ 0) (hTrans hxM hy), rfl, hku⟩⟩
    exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable hP' poset.P_mem)

private theorem prevCond_definable {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {p x : ZFSet.{u}} (hpM : p ∈ M) (hxM : x ∈ M) :
    Definable3 M (fun n r pv => pv = prevCond poset p x n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hCond : DefinablePred M (fun ρ =>
      ∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ y ∈ x, ∃ u ∈ M, u = ZFSet.pair (ρ 0) y ∧
        ZFSet.pair k u ∈ ρ 2) :=
    (DefinablePred.bex hTrans 1
      ((Delta0Pred.isSucc hTrans hNe 0 2).toDefinable.and
        (DefinablePred.bex_const hTrans hxM
          (DefinablePred.ex
            ((Delta0Pred.isPair hTrans hNe 3 1 0).toDefinable.and
              (Delta0Pred.pair_mem hTrans hNe 2 0 5).toDefinable))))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hCase0 : DefinablePred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = p) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).and ((Delta0Pred.eq hNe 3 0).spec hpM)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hFwd : DefinablePred M (fun ρ =>
      ∀ w ∈ ρ 2, ∃ q ∈ poset.P,
        (∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ y ∈ x, ∃ u ∈ M, u = ZFSet.pair q y ∧
          ZFSet.pair k u ∈ ρ 1) ∧ w ∈ q) :=
    (DefinablePred.ball hTrans 2
      (DefinablePred.bex_const hTrans poset.P_mem
        ((hCond.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | n => n)).and
          (Delta0Pred.mem hNe 1 0).toDefinable))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hBwd : DefinablePred M (fun ρ =>
      ∀ q ∈ poset.P,
        (∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ y ∈ x, ∃ u ∈ M, u = ZFSet.pair q y ∧
          ZFSet.pair k u ∈ ρ 1) → q ⊆ ρ 2) :=
    (DefinablePred.ball_const hTrans poset.P_mem
      ((hCond.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).imp
        (Delta0Pred.subset hTrans hNe 0 3).toDefinable)).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine (hCase0.or ((Delta0Pred.isEmpty hTrans hNe 0).not.toDefinable.and
    (hFwd.and hBwd))).of_iff fun ρ _ => ?_
  dsimp only
  unfold prevCond
  have haux : ∀ q, q ∈ poset.P →
      ((∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ y ∈ x, ∃ u ∈ M, u = ZFSet.pair q y ∧
          ZFSet.pair k u ∈ ρ 1) ↔
        ∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ y ∈ x, ZFSet.pair k (ZFSet.pair q y) ∈ ρ 1) := by
    intro q hq
    refine exists_congr fun k => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun y => and_congr_right fun hy => ?_
    exact ⟨fun ⟨u, _, hu, hku⟩ => hu ▸ hku, fun hku =>
      ⟨_, TransitiveModel.pair_mem (hTrans poset.P_mem hq) (hTrans hxM hy), rfl, hku⟩⟩
  split_ifs with h0
  · exact ⟨fun h => h.elim And.right (fun ⟨hne, _⟩ => (hne h0).elim), fun heq => Or.inl ⟨h0, heq⟩⟩
  · constructor
    · rintro (⟨h0', _⟩ | ⟨_, hf, hb⟩)
      · exact (h0 h0').elim
      · ext w
        rw [ZFSet.mem_sUnion]
        constructor
        · intro hw
          obtain ⟨q, hqP, hc, hwq⟩ := hf w hw
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, (haux q hqP).mp hc⟩, hwq⟩
        · rintro ⟨q, hq, hwq⟩
          obtain ⟨hqP, hc⟩ := ZFSet.mem_sep.mp hq
          exact hb q hqP ((haux q hqP).mpr hc) hwq
    · intro heq
      right
      refine ⟨h0, fun w hw => ?_, fun q hqP hc w hwq => ?_⟩
      · rw [heq, ZFSet.mem_sUnion] at hw
        obtain ⟨q, hq, hwq⟩ := hw
        obtain ⟨hqP, hc⟩ := ZFSet.mem_sep.mp hq
        exact ⟨q, hqP, (haux q hqP).mpr hc, hwq⟩
      · rw [heq, ZFSet.mem_sUnion]
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, (haux q hqP).mp hc⟩, hwq⟩

/-- Step function for constructing a descending `ω`-chain of conditions and values
`(p_n, y_n) ∈ P × x` deciding `τ(n) = y_n` inside `M`. -/
private def decideSeqStep {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    (p x τ γ e : ZFSet.{u}) (n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let pv := prevCond poset p x n r
  if h : ∃ ξ ∈ γ, ∃ q ∈ poset.P, ∃ y ∈ x,
      ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
      ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ then
    let S : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ∃ y ∈ x,
          ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
          ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, q, hq, y, hy, he, hle, hF⟩ := h
      exact ⟨ξ.rank, ξ, hξ, rfl, q, hq, y, hy, he, hle, hF⟩
    apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet
  else ZFSet.pair p ∅

private theorem decideSeqStep_pos {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {p x τ γ e n r pv : ZFSet.{u}} (hγOrd : ZFSet.IsOrdinal γ)
    (heFunc : ZFSet.IsFunc γ (ZFSet.prod poset.P x) e)
    (hpv : prevCond poset p x n r = pv)
    (hex : ∃ ξ ∈ γ, ∃ q ∈ poset.P, ∃ y ∈ x,
      ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
      ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ) :
    ∃ q ∈ poset.P, ∃ y ∈ x,
      decideSeqStep poset p x τ γ e n r = ZFSet.pair q y ∧ poset.Le q pv ∧
      ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ := by
  unfold decideSeqStep
  dsimp only
  have hex' : ∃ ξ ∈ γ, ∃ q ∈ poset.P, ∃ y ∈ x,
      ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q (prevCond poset p x n r) ∧
      ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ :=
    hpv.symm ▸ hex
  split_ifs
  let S : Set Ordinal.{u} :=
    { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ∃ y ∈ x,
        ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q (prevCond poset p x n r) ∧
        ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ }
  have hSne : S.Nonempty := by
    obtain ⟨ξ, hξ, q, hq, y, hy, he, hle, hF⟩ := hex'
    exact ⟨ξ.rank, ξ, hξ, rfl, q, hq, y, hy, he, hle, hF⟩
  obtain ⟨ξ₀, hξ₀γ, hξ₀r, q₀, hq₀P, y₀, hy₀x, hξ₀e, hq₀le, hq₀F⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
  refine ⟨q₀, hq₀P, y₀, hy₀x, ?_, hpv ▸ hq₀le, hq₀F⟩
  rw [hξ₀r, (hγOrd.mem hξ₀γ).toZFSet_rank_eq,
    apply_eq_of_mem (isFunction_of_isFunc heFunc) hξ₀e]

private theorem decideSeqStep_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p x τ γ e : ZFSet.{u}}
    (hpM : p ∈ M) (hxM : x ∈ M) (hτM : τ ∈ M)
    (hγM : γ ∈ M) (hγOrd : ZFSet.IsOrdinal γ)
    (heM : e ∈ M) (heFunc : ZFSet.IsFunc γ (ZFSet.prod poset.P x) e) :
    Definable3 M (fun n r z => z = decideSeqStep poset p x τ γ e n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hFPM := definable3_forcesPairMem poset hτM
  have hPrevDef := prevCond_definable poset hpM hxM
  have hGood : DefinablePred M (fun ρ =>
      ∃ u ∈ M, u = ZFSet.pair (ρ 1) (ρ 0) ∧ ZFSet.pair (ρ 2) u ∈ e ∧
      poset.Le (ρ 1) (ρ 3) ∧
      ForcesMem poset (ρ 1)
        (opairName poset.one (check poset.one (ρ 4)) (check poset.one (ρ 0))) τ) :=
    (DefinablePred.ex
      ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
        ((Delta0Pred.pair_mem_const hTrans hNe heM 3 0).toDefinable.and
          ((poset.delta0_le 2 4).toDefinable.and
            (hFPM.reindex (fun | 0 => 2 | 1 => 5 | 2 => 1 | n => n)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hExistsGood : DefinablePred M (fun ρ =>
      ∃ ξ ∈ γ, ∃ q ∈ poset.P, ∃ y ∈ x,
        (∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair ξ u ∈ e ∧ poset.Le q (ρ 0) ∧
          ForcesMem poset q (opairName poset.one (check poset.one (ρ 1)) (check poset.one y)) τ) ∧
        ρ 3 = ZFSet.pair q y ∧
        ∀ η ∈ ξ, ∀ q' ∈ poset.P, ∀ y' ∈ x,
          ¬ (∃ u ∈ M, u = ZFSet.pair q' y' ∧ ZFSet.pair η u ∈ e ∧ poset.Le q' (ρ 0) ∧
            ForcesMem poset q'
              (opairName poset.one (check poset.one (ρ 1)) (check poset.one y')) τ)) :=
    (DefinablePred.bex_const hTrans hγM
      (DefinablePred.bex_const hTrans poset.P_mem
        (DefinablePred.bex_const hTrans hxM
          ((hGood.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | n => n)).and
            ((Delta0Pred.isPair hTrans hNe 1 0 6).toDefinable.and
              (DefinablePred.ball hTrans 2
                (DefinablePred.ball_const hTrans poset.P_mem
                  (DefinablePred.ball_const hTrans hxM
                    (hGood.reindex
                      (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 6 | 4 => 7 | n => n)).not)))))))
        ).of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hNoneGood : DefinablePred M (fun ρ =>
      (∀ ξ ∈ γ, ∀ q ∈ poset.P, ∀ y ∈ x,
        ¬ (∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair ξ u ∈ e ∧ poset.Le q (ρ 0) ∧
          ForcesMem poset q (opairName poset.one (check poset.one (ρ 1)) (check poset.one y)) τ)) ∧
      ρ 3 = ZFSet.pair p ∅) :=
    ((DefinablePred.ball_const hTrans hγM
      (DefinablePred.ball_const hTrans poset.P_mem
        (DefinablePred.ball_const hTrans hxM
          (hGood.reindex
            (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | n => n)).not))).and
      (((Delta0Pred.isPair hTrans hNe 1 0 5).spec (TransitiveModel.empty_mem M)).spec
        hpM).toDefinable).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFull : DefinablePred M (fun ρ =>
      ∃ pv ∈ M, pv = prevCond poset p x (ρ 0) (ρ 1) ∧
        ((∃ ξ ∈ γ, ∃ q ∈ poset.P, ∃ y ∈ x,
          (∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair ξ u ∈ e ∧ poset.Le q pv ∧
            ForcesMem poset q (opairName poset.one (check poset.one (ρ 0)) (check poset.one y)) τ) ∧
          ρ 2 = ZFSet.pair q y ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ∀ y' ∈ x,
            ¬ (∃ u ∈ M, u = ZFSet.pair q' y' ∧ ZFSet.pair η u ∈ e ∧ poset.Le q' pv ∧
              ForcesMem poset q'
                (opairName poset.one (check poset.one (ρ 0)) (check poset.one y')) τ)) ∨
        ((∀ ξ ∈ γ, ∀ q ∈ poset.P, ∀ y ∈ x,
          ¬ (∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair ξ u ∈ e ∧ poset.Le q pv ∧
            ForcesMem poset q
              (opairName poset.one (check poset.one (ρ 0)) (check poset.one y)) τ)) ∧
          ρ 2 = ZFSet.pair p ∅))) :=
    (DefinablePred.ex
      ((hPrevDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
        (hExistsGood.or hNoneGood))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hFull.of_iff fun ρ hρ => ?_
  have hGoodIff : ∀ pv ξ q y, q ∈ poset.P → y ∈ x →
      ((∃ u ∈ M, u = ZFSet.pair q y ∧ ZFSet.pair ξ u ∈ e ∧ poset.Le q pv ∧
        ForcesMem poset q (opairName poset.one (check poset.one (ρ 0)) (check poset.one y)) τ) ↔
      (ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
        ForcesMem poset q (opairName poset.one (check poset.one (ρ 0)) (check poset.one y)) τ)) :=
    fun _ _ q y hq hy =>
      ⟨fun ⟨u, _, hu, h1, h2, h3⟩ => ⟨hu ▸ h1, h2, h3⟩,
       fun ⟨h1, h2, h3⟩ =>
        ⟨_, TransitiveModel.pair_mem (hTrans poset.P_mem hq) (hTrans hxM hy), rfl, h1, h2, h3⟩⟩
  have hfnE := isFunction_of_isFunc heFunc
  dsimp only
  unfold decideSeqStep
  dsimp only
  split_ifs with hex
  · let pv := prevCond poset p x (ρ 0) (ρ 1)
    let S : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ∃ y ∈ x,
          ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
          ForcesMem poset q (opairName poset.one (check poset.one (ρ 0)) (check poset.one y)) τ }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, q, hq, y, hy, he, hle, hF⟩ := hex
      exact ⟨ξ.rank, ξ, hξ, rfl, q, hq, y, hy, he, hle, hF⟩
    obtain ⟨ξ₀, hξ₀γ, hξ₀r, q₀, hq₀P, y₀, hy₀x, hξ₀e, hq₀pv, hq₀F⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hα₀eq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = ξ₀ := by
      rw [hξ₀r, (hγOrd.mem hξ₀γ).toZFSet_rank_eq]
    have hmin : ∀ η ∈ ξ₀, ∀ q' ∈ poset.P, ∀ y' ∈ x,
        ¬ (ZFSet.pair η (ZFSet.pair q' y') ∈ e ∧ poset.Le q' pv ∧
          ForcesMem poset q'
            (opairName poset.one (check poset.one (ρ 0)) (check poset.one y')) τ) := by
      intro η hη q' hq' y' hy' ⟨he', hle', hF'⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hγOrd.isTransitive.mem_trans hη hξ₀γ, rfl, q', hq', y', hy', he', hle', hF'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    constructor
    · rintro ⟨pv', _, rfl, ⟨ξ, hξγ, q, hqP, y, hyx, hg, hz, hmin'⟩ | ⟨hnone, _⟩⟩
      · obtain ⟨he', hle', hF'⟩ := (hGoodIff pv ξ q y hqP hyx).mp hg
        have hξeq : ξ = ξ₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξγ) (hγOrd.mem hξ₀γ) with
            hlt | heq | hgt
          · exact (hmin ξ hlt q hqP y hyx ⟨he', hle', hF'⟩).elim
          · exact heq
          · exact (hmin' ξ₀ hgt q₀ hq₀P y₀ hy₀x
              ((hGoodIff pv ξ₀ q₀ y₀ hq₀P hy₀x).mpr ⟨hξ₀e, hq₀pv, hq₀F⟩)).elim
        rw [hα₀eq, ← hξeq, hz, apply_eq_of_mem hfnE he']
      · exact (hnone ξ₀ hξ₀γ q₀ hq₀P y₀ hy₀x
          ((hGoodIff pv ξ₀ q₀ y₀ hq₀P hy₀x).mpr ⟨hξ₀e, hq₀pv, hq₀F⟩)).elim
    · intro hz
      refine ⟨pv, prevCond_mem poset hpM hxM (hρ 0) (hρ 1), rfl,
        Or.inl ⟨ξ₀, hξ₀γ, q₀, hq₀P, y₀, hy₀x,
          (hGoodIff pv ξ₀ q₀ y₀ hq₀P hy₀x).mpr ⟨hξ₀e, hq₀pv, hq₀F⟩, ?_,
          fun η hη q' hq' y' hy' hg' =>
            hmin η hη q' hq' y' hy' ((hGoodIff pv η q' y' hq' hy').mp hg')⟩⟩
      rw [hz, hα₀eq, apply_eq_of_mem hfnE hξ₀e]
  · constructor
    · rintro ⟨pv', _, rfl, ⟨ξ, hξγ, q, hqP, y, hyx, hg, _, _⟩ | ⟨_, hz⟩⟩
      · obtain ⟨he', hle', hF'⟩ := (hGoodIff _ ξ q y hqP hyx).mp hg
        exact (hex ⟨ξ, hξγ, q, hqP, y, hyx, he', hle', hF'⟩).elim
      · exact hz
    · intro hz
      refine ⟨prevCond poset p x (ρ 0) (ρ 1), prevCond_mem poset hpM hxM (hρ 0) (hρ 1), rfl,
        Or.inr ⟨fun ξ hξγ q hqP y hyx hg => ?_, hz⟩⟩
      obtain ⟨he', hle', hF'⟩ := (hGoodIff _ ξ q y hqP hyx).mp hg
      exact hex ⟨ξ, hξγ, q, hqP, y, hyx, he', hle', hF'⟩

/-- Split a function `F ∈ M` on `ω` with values in `A × B` into its two coordinate projections
`s : ω → A` and `g : ω → B` in `M`. -/
private theorem split_pair_func {M : Set ZFSet.{u}} [TransitiveModel M]
    {A B F : ZFSet.{u}} (hAM : A ∈ M) (hBM : B ∈ M) (hFM : F ∈ M)
    (hFFn : IsFunction F) (hFdom : dom F = ZFSet.omega)
    (hFval : ∀ n : ℕ, ∃ a ∈ A, ∃ b ∈ B, apply F (zfNat.{u} n) = ZFSet.pair a b) :
    ∃ s ∈ M, ZFSet.IsFunc ZFSet.omega A s ∧ ∃ g ∈ M, ZFSet.IsFunc ZFSet.omega B g ∧
      ∀ n : ℕ, ∀ a b, a ∈ A → b ∈ B → apply F (zfNat.{u} n) = ZFSet.pair a b →
        apply s (zfNat.{u} n) = a ∧ apply g (zfNat.{u} n) = b := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let s := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ a ∈ A, pr = ZFSet.pair n a ∧
      ∃ b ∈ B, ZFSet.pair n (ZFSet.pair a b) ∈ F) (ZFSet.prod ZFSet.omega A)
  let g := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ b ∈ B, pr = ZFSet.pair n b ∧
      ∃ a ∈ A, ZFSet.pair n (ZFSet.pair a b) ∈ F) (ZFSet.prod ZFSet.omega B)
  have hsM : s ∈ M := by
    have hP : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ a ∈ A, pr = ZFSet.pair n a ∧
        ∃ b ∈ B, ∃ u ∈ M, u = ZFSet.pair a b ∧ ZFSet.pair n u ∈ F) :=
      DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hAM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans hBM (DefinablePred.ex
            ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
              (Delta0Pred.pair_mem_const hTrans hNe hFM 3 0).toDefinable)))))
    have hP' : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ a ∈ A, pr = ZFSet.pair n a ∧
        ∃ b ∈ B, ZFSet.pair n (ZFSet.pair a b) ∈ F) := by
      refine hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun a => and_congr_right fun ha => and_congr_right fun _ =>
        exists_congr fun b => and_congr_right fun hb => ?_
      exact ⟨fun ⟨u, _, hu, h⟩ => hu ▸ h, fun h =>
        ⟨_, TransitiveModel.pair_mem (hTrans hAM ha) (hTrans hBM hb), rfl, h⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hW hAM)
  have hgM : g ∈ M := by
    have hP : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ b ∈ B, pr = ZFSet.pair n b ∧
        ∃ a ∈ A, ∃ u ∈ M, u = ZFSet.pair a b ∧ ZFSet.pair n u ∈ F) :=
      DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hBM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans hAM (DefinablePred.ex
            ((Delta0Pred.isPair hTrans hNe 1 2 0).toDefinable.and
              (Delta0Pred.pair_mem_const hTrans hNe hFM 3 0).toDefinable)))))
    have hP' : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ b ∈ B, pr = ZFSet.pair n b ∧
        ∃ a ∈ A, ZFSet.pair n (ZFSet.pair a b) ∈ F) := by
      refine hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun b => and_congr_right fun hb => and_congr_right fun _ =>
        exists_congr fun a => and_congr_right fun ha => ?_
      exact ⟨fun ⟨u, _, hu, h⟩ => hu ▸ h, fun h =>
        ⟨_, TransitiveModel.pair_mem (hTrans hAM ha) (hTrans hBM hb), rfl, h⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hW hBM)
  have hsmem : ∀ n a, ZFSet.pair n a ∈ s ↔ n ∈ ZFSet.omega ∧ a ∈ A ∧
      ∃ b ∈ B, ZFSet.pair n (ZFSet.pair a b) ∈ F := by
    intro n a; simp only [s, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact ⟨fun ⟨⟨hn, ha⟩, n', _, a', _, hp, h⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hn, ha, h⟩,
      fun ⟨hn, ha, h⟩ => ⟨⟨hn, ha⟩, n, hn, a, ha, rfl, h⟩⟩
  have hgmem : ∀ n b, ZFSet.pair n b ∈ g ↔ n ∈ ZFSet.omega ∧ b ∈ B ∧
      ∃ a ∈ A, ZFSet.pair n (ZFSet.pair a b) ∈ F := by
    intro n b; simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact ⟨fun ⟨⟨hn, hb⟩, n', _, b', _, hp, h⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hn, hb, h⟩,
      fun ⟨hn, hb, h⟩ => ⟨⟨hn, hb⟩, n, hn, b, hb, rfl, h⟩⟩
  have hsFunc : ZFSet.IsFunc ZFSet.omega A s := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, ha, b, hb, hFk⟩ := hFval k
    have hpairF := hFk ▸ pair_apply_mem hFFn (hFdom ▸ hn)
    refine ⟨a, (hsmem _ _).mpr ⟨hn, ha, b, hb, hpairF⟩, fun a' ha' => ?_⟩
    obtain ⟨_, _, b', _, hpairF'⟩ := (hsmem _ _).mp ha'
    exact (ZFSet.pair_inj.mp (hFFn.2 _ _ _ hpairF' hpairF)).1
  have hgFunc : ZFSet.IsFunc ZFSet.omega B g := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, ha, b, hb, hFk⟩ := hFval k
    have hpairF := hFk ▸ pair_apply_mem hFFn (hFdom ▸ hn)
    refine ⟨b, (hgmem _ _).mpr ⟨hn, hb, a, ha, hpairF⟩, fun b' hb' => ?_⟩
    obtain ⟨_, _, a', _, hpairF'⟩ := (hgmem _ _).mp hb'
    exact (ZFSet.pair_inj.mp (hFFn.2 _ _ _ hpairF' hpairF)).2
  refine ⟨s, hsM, hsFunc, g, hgM, hgFunc, fun n a b ha hb hFn => ?_⟩
  have hpF := hFn ▸ pair_apply_mem hFFn (hFdom ▸ zfNat_mem_omega n)
  exact ⟨apply_eq_of_mem (isFunction_of_isFunc hsFunc)
      ((hsmem _ _).mpr ⟨zfNat_mem_omega n, ha, b, hb, hpF⟩),
    apply_eq_of_mem (isFunction_of_isFunc hgFunc)
      ((hgmem _ _).mpr ⟨zfNat_mem_omega n, hb, a, ha, hpF⟩)⟩

/-- Helper for `sigmaClosed_no_new_omega_seq`: builds the descending chain `s : ω → P` and the
decided function `g : ω → x` in `M` below any `p ≤ p₀`. -/
private theorem sigmaClosed_build_chain (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {x τ p₀ p : ZFSet.{u}} (hxM : x ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hτName : IsName poset.P τ) (hp₀P : p₀ ∈ poset.P) (hpP : p ∈ poset.P) (hpp₀ : poset.Le p p₀)
    (hp₀F : Forces poset (ZFFormula.isFunc 0 1 2) p₀
      (envCons (check poset.one ZFSet.omega)
        (envCons (check poset.one x) (envCons τ (fun _ => ∅))))) :
    ∃ s ∈ M.carrier, ZFSet.IsFunc ZFSet.omega poset.P s ∧
      poset.Le (apply s (zfNat.{u} 0)) p ∧
      (∀ n : ℕ, poset.Le (apply s (zfNat.{u} (n + 1))) (apply s (zfNat.{u} n))) ∧
      ∃ g ∈ M.carrier, ZFSet.IsFunc ZFSet.omega x g ∧
        ∀ n : ℕ, ForcesMem poset (apply s (zfNat.{u} n))
          (opairName poset.one (check poset.one (zfNat.{u} n))
            (check poset.one (apply g (zfNat.{u} n)))) τ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hpM : p ∈ M.carrier := hTrans poset.P_mem hpP
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one ZFSet.omega) (envCons (check poset.one x) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem hW | 1 => check_mem poset.one_mem hxM
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P ZFSet.omega | 1 => isName_check poset.one_mem_P x
    | 2 => hτName | _ + 3 => isName_empty poset.P
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ :=
    TransitiveModel.choice (TransitiveModel.prod_mem poset.P_mem hxM)
  have hStepDef := decideSeqStep_definable poset hpM hxM hτM hγM hγOrd heM heFunc
  have hStepMem : ∀ n ∈ M.carrier, ∀ r ∈ M.carrier,
      decideSeqStep poset p x τ γ e n r ∈ M.carrier := by
    intro n _ r _
    unfold decideSeqStep
    dsimp only
    split_ifs with h
    · let pv := prevCond poset p x n r
      let S : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ∃ y ∈ x,
            ZFSet.pair ξ (ZFSet.pair q y) ∈ e ∧ poset.Le q pv ∧
            ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ }
      have hSne : S.Nonempty := by
        obtain ⟨ξ, hξ, q, hq, y, hy, he, hle, hF⟩ := h
        exact ⟨ξ.rank, ξ, hξ, rfl, q, hq, y, hy, he, hle, hF⟩
      obtain ⟨ξ₀, hξ₀γ, hξ₀r, _⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      exact apply_mem heM (hTrans hγM (by rwa [hξ₀r, (hγOrd.mem hξ₀γ).toZFSet_rank_eq]))
    · exact TransitiveModel.pair_mem hpM (TransitiveModel.empty_mem M.carrier)
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ :=
    mkFuncIn_mem hW
      (fun n hn => wfRec_mem hStepMem hStepDef (hTrans hW hn))
      (wfRec_definable hStepMem hStepDef)
  have hCanDecide : ∀ n ∈ ZFSet.omega, ∀ r ∈ poset.P, poset.Le r p₀ →
      ∃ q ∈ poset.P, ∃ y ∈ x, poset.Le q r ∧
        ForcesMem poset q (opairName poset.one (check poset.one n) (check poset.one y)) τ := by
    intro n hn r hrP hrp₀
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H : p₀ ∈ H := hH.upward hrH hp₀P hrp₀
    have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
    have hTransMH := isTransitiveClass_genericExtension hTrans poset.P H
    rw [ZFFormula.realize_isFunc hTransMH
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ,
      val_check hH.one_mem] at hRealH
    obtain ⟨y, hny, _⟩ := hRealH.2 n hn
    have hyx : y ∈ x := (ZFSet.pair_mem_prod.mp (hRealH.1 hny)).2
    have hval : val H (opairName poset.one (check poset.one n) (check poset.one y)) ∈ val H τ := by
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem]
    obtain ⟨t, htH, htF⟩ := (truth_mem hH
      (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans hW hn))
        (check_mem poset.one_mem (hTrans hxM hyx))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P n)
        (isName_check poset.one_mem_P y)) hτName).mp hval
    obtain ⟨q, hqH, hqr, hqt⟩ := hH.directed hrH htH
    exact ⟨q, hH.subset hqH, y, hyx, hqr, ForcesMem.mono htF hqt⟩
  have hChain : ∀ n : ℕ, ∃ q ∈ poset.P, ∃ y ∈ x,
      apply F (zfNat.{u} n) = ZFSet.pair q y ∧ poset.Le q p ∧
      ForcesMem poset q
        (opairName poset.one (check poset.one (zfNat.{u} n)) (check poset.one y)) τ ∧
      (∀ m : ℕ, n = m + 1 → ∀ q' y',
        apply F (zfNat.{u} m) = ZFSet.pair q' y' → poset.Le q q') := by
    intro n
    induction n with
    | zero =>
      have h0eq : apply F (zfNat.{u} 0) =
          decideSeqStep poset p x τ γ e ∅ (wfRecGraph (decideSeqStep poset p x τ γ e) ∅) := by
        rw [hFapp (zfNat.{u} 0) (zfNat_mem_omega 0), wfRec_eq]; rfl
      have hpv0 : prevCond poset p x ∅ (wfRecGraph (decideSeqStep poset p x τ γ e) ∅) = p := by
        unfold prevCond; simp
      obtain ⟨q₁, hq₁P, y₁, hy₁x, hq₁p, hq₁F⟩ := hCanDecide ∅ ZFSet.omega_zero p hpP hpp₀
      obtain ⟨ξ₁, hξ₁γ, hξ₁e⟩ := heSurj (ZFSet.pair q₁ y₁) (ZFSet.pair_mem_prod.mpr ⟨hq₁P, hy₁x⟩)
      obtain ⟨q₀, hq₀P, y₀, hy₀x, hstep, hq₀p, hq₀F⟩ :=
        decideSeqStep_pos poset hγOrd heFunc hpv0
          ⟨ξ₁, hξ₁γ, q₁, hq₁P, y₁, hy₁x, hξ₁e, hq₁p, hq₁F⟩
      exact ⟨q₀, hq₀P, y₀, hy₀x, h0eq.trans hstep, hq₀p, hq₀F, fun _ h => by omega⟩
    | succ n ih =>
      obtain ⟨qPrev, hqPrevP, yPrev, hyPrevx, hFprev, hqPrev_le, _, _⟩ := ih
      have hne0 : zfNat.{u} (n + 1) ≠ ∅ := fun h => by
        have hmem : zfNat.{u} n ∈ zfNat.{u} (n + 1) := ZFSet.mem_insert _ _
        exact ZFSet.notMem_empty _ (h ▸ hmem)
      have hprev_eq : prevCond poset p x (zfNat.{u} (n + 1))
          (wfRecGraph (decideSeqStep poset p x τ γ e) (zfNat.{u} (n + 1))) = qPrev := by
        unfold prevCond
        simp only [hne0, ↓reduceIte]
        have hsep : ZFSet.sep (fun q => ∃ k ∈ zfNat.{u} (n + 1),
            zfNat.{u} (n + 1) = insert k k ∧ ∃ y ∈ x,
              ZFSet.pair k (ZFSet.pair q y) ∈
                wfRecGraph (decideSeqStep poset p x τ γ e) (zfNat.{u} (n + 1)))
            poset.P = {qPrev} := by
          ext q
          rw [ZFSet.mem_sep, ZFSet.mem_singleton]
          constructor
          · rintro ⟨_, k, hk, hks, y, _, hpair⟩
            have hkn : k = zfNat.{u} n := by
              have hkw := isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (n + 1))
              obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkw
              exact congrArg zfNat (Nat.succ.inj (zfNat_injective hks.symm))
            subst hkn
            obtain ⟨k', _, hp'⟩ := mem_wfRecGraph.mp hpair
            obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp hp'
            have hFeq : wfRec (decideSeqStep poset p x τ γ e) (zfNat.{u} n) =
                apply F (zfNat.{u} n) := (hFapp (zfNat.{u} n) (zfNat_mem_omega n)).symm
            rw [hFeq, hFprev] at hval
            exact (ZFSet.pair_inj.mp hval).1
          · intro hqeq
            rw [hqeq]
            refine ⟨hqPrevP, zfNat.{u} n, ZFSet.mem_insert _ _, rfl, yPrev, hyPrevx, ?_⟩
            have hFeq : wfRec (decideSeqStep poset p x τ γ e) (zfNat.{u} n) =
                ZFSet.pair qPrev yPrev := by
              rw [← hFapp (zfNat.{u} n) (zfNat_mem_omega n), hFprev]
            exact mem_wfRecGraph.mpr ⟨zfNat.{u} n, ZFSet.mem_insert _ _, hFeq ▸ rfl⟩
        rw [hsep, ZFSet.sUnion_singleton]
      have hseq : apply F (zfNat.{u} (n + 1)) =
          decideSeqStep poset p x τ γ e (zfNat.{u} (n + 1))
            (wfRecGraph (decideSeqStep poset p x τ γ e) (zfNat.{u} (n + 1))) := by
        rw [hFapp (zfNat.{u} (n + 1)) (zfNat_mem_omega (n + 1)), wfRec_eq]
      obtain ⟨q₁, hq₁P, y₁, hy₁x, hq₁le, hq₁F⟩ :=
        hCanDecide (zfNat.{u} (n + 1)) (zfNat_mem_omega (n + 1)) qPrev hqPrevP
          (hqPrev_le.trans hpp₀)
      obtain ⟨ξ₁, hξ₁γ, hξ₁e⟩ := heSurj (ZFSet.pair q₁ y₁) (ZFSet.pair_mem_prod.mpr ⟨hq₁P, hy₁x⟩)
      obtain ⟨q₀, hq₀P, y₀, hy₀x, hstep, hq₀le, hq₀F⟩ :=
        decideSeqStep_pos poset hγOrd heFunc hprev_eq
          ⟨ξ₁, hξ₁γ, q₁, hq₁P, y₁, hy₁x, hξ₁e, hq₁le, hq₁F⟩
      refine ⟨q₀, hq₀P, y₀, hy₀x, hseq.trans hstep, hq₀le.trans hqPrev_le, hq₀F,
        fun m hm q' y' hFm => ?_⟩
      have hmn : m = n := Nat.succ.inj hm.symm
      subst hmn
      rw [hFprev] at hFm
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hFm
      exact hq₀le
  obtain ⟨s, hsM, hsFunc, g, hgM, hgFunc, hs_app⟩ :=
    split_pair_func poset.P_mem hxM hFM hFFn hFdom fun n => by
      obtain ⟨q, hq, y, hy, hFn, _, _, _⟩ := hChain n
      exact ⟨q, hq, y, hy, hFn⟩
  refine ⟨s, hsM, hsFunc, ?_, ?_, g, hgM, hgFunc, ?_⟩
  · obtain ⟨q₀, hq₀P, y₀, hy₀x, hF0, hq₀p, _, _⟩ := hChain 0
    rw [(hs_app 0 q₀ y₀ hq₀P hy₀x hF0).1]; exact hq₀p
  · intro n
    obtain ⟨q₀, hq₀P, y₀, hy₀x, hF0, _, _, _⟩ := hChain n
    obtain ⟨q₁, hq₁P, y₁, hy₁x, hF1, _, _, hdesc⟩ := hChain (n + 1)
    rw [(hs_app n q₀ y₀ hq₀P hy₀x hF0).1, (hs_app (n + 1) q₁ y₁ hq₁P hy₁x hF1).1]
    exact hdesc n rfl q₀ y₀ hF0
  · intro n
    obtain ⟨qn, hqnP, yn, hynx, hFn, _, hqnF, _⟩ := hChain n
    rw [(hs_app n qn yn hqnP hynx hFn).1, (hs_app n qn yn hqnP hynx hFn).2]
    exact hqnF

/-- **`σ`-Closed Forcing Adds No New `ω`-Sequences:** if `poset` is `σ`-closed in `M : CTM`,
`G` is `M`-generic, `x ∈ M`, and `f ∈ M[G]` is a function `ω → x`, then `f ∈ M`. -/
theorem sigmaClosed_no_new_omega_seq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hclosed : IsSigmaClosed M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {x f : ZFSet.{u}} (hxM : x ∈ M.carrier)
    (hfMG : f ∈ genericExtension M.carrier poset.P G) (hfFunc : ZFSet.IsFunc ZFSet.omega x f) :
    f ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  obtain ⟨τ, hτM, hτName, rfl⟩ := hfMG
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one ZFSet.omega) (envCons (check poset.one x) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem hW | 1 => check_mem poset.one_mem hxM
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P ZFSet.omega | 1 => isName_check poset.one_mem_P x
    | 2 => hτName | _ + 3 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G)
      (ZFFormula.isFunc 0 1 2) (val G ∘ ρFunc) := by
    have hTransMG := isTransitiveClass_genericExtension hTrans poset.P G
    rw [ZFFormula.realize_isFunc hTransMG
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hG.one_mem]
    exact hfFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isFunc 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  let Q : ZFSet.{u} → Prop := fun q =>
    ∃ g ∈ M.carrier, ZFSet.IsFunc ZFSet.omega x g ∧ ForcesEq poset q (check poset.one g) τ
  have hQDef : Definable1 M.carrier Q := by
    have hCk := definable2_check (M := M.carrier) poset.one_mem
    have hFEq := definable3_forcesEq poset
    have hFEqτ : Definable2 M.carrier (fun q c => ForcesEq poset q c τ) :=
      ((hFEq.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD : DefinablePred M.carrier (fun ρ =>
        ∃ g ∈ M.carrier, ZFSet.IsFunc ZFSet.omega x g ∧
          ∃ c ∈ M.carrier, c = check poset.one g ∧ ForcesEq poset (ρ 0) c τ) :=
      (DefinablePred.ex
        ((((Delta0Pred.isFunc hTrans hNe 1 0 2).spec hxM).spec hW).toDefinable.and
          (DefinablePred.ex
            ((hCk.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (hFEqτ.reindex (fun | 0 => 2 | 1 => 0 | n => n)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine hD.of_iff fun ρ _ => exists_congr fun g => and_congr_right fun hgM =>
      and_congr_right fun _ => ?_
    exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF, fun hF => ⟨_, check_mem poset.one_mem hgM, rfl, hF⟩⟩
  have hQdense : ∀ p ∈ poset.P, poset.Le p p₀ → ∃ q ∈ poset.P, poset.Le q p ∧ Q q := by
    intro p hpP hpp₀
    obtain ⟨s, hsM, hsFunc, hs0, hsDesc, g, hgM, hgFunc, hDec⟩ :=
      sigmaClosed_build_chain M poset hxM hτM hτName hp₀P hpP hpp₀ hp₀F
    obtain ⟨q, hqP, hqle⟩ := hclosed s hsM hsFunc hsDesc
    have hqp : poset.Le q p := (hqle 0).trans hs0
    have hqEq : ForcesEq poset q (check poset.one g) τ := by
      rw [forcesEq_iff_forall_generic M poset hqP (check_mem poset.one_mem hgM) hτM
        (isName_check poset.one_mem_P g) hτName]
      intro H hH hqH
      rw [val_check hH.one_mem]
      have hp₀H : p₀ ∈ H := hH.upward hqH hp₀P (hqp.trans hpp₀)
      have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
      have hTransMH := isTransitiveClass_genericExtension hTrans poset.P H
      rw [ZFFormula.realize_isFunc hTransMH
        ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
      simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ,
      val_check hH.one_mem] at hRealH
      have hsub : g ⊆ val H τ := by
        intro pr hpr
        obtain ⟨n, hn, y, hyx, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        have hyeq : y = apply g (zfNat.{u} k) :=
          (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hpr).symm
        subst hyeq
        have hskP : apply s (zfNat.{u} k) ∈ poset.P := apply_mem_codomain hsFunc hn
        have hskH : apply s (zfNat.{u} k) ∈ H := hH.upward hqH hskP (hqle k)
        have hm := (truth_mem hH
          (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans hW hn))
            (check_mem poset.one_mem (hTrans hxM hyx))) hτM
          (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P (zfNat.{u} k))
            (isName_check poset.one_mem_P (apply g (zfNat.{u} k)))) hτName).mpr
          ⟨apply s (zfNat.{u} k), hskH, hDec k⟩
        rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hm
      ext pr
      refine ⟨fun h => hsub h, fun h => ?_⟩
      obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hRealH.1 h)
      obtain ⟨y', hny', _⟩ := hgFunc.2 n hn
      have hy'eq : y = y' := (isFunction_of_isFunc hRealH).2 n y y' h (hsub hny')
      exact hy'eq ▸ hny'
    exact ⟨q, hqP, hqp, g, hgM, hgFunc, hqEq⟩
  obtain ⟨q, hqG, ⟨g, hgM, _, hqEq⟩, _⟩ := hG.meets_definable_denseBelow hp₀G hQDef hQdense
  have heq : val G (check poset.one g) = val G τ :=
    (truth_eq hG (check_mem poset.one_mem hgM) hτM (isName_check poset.one_mem_P g) hτName).mpr
      ⟨q, hqG, hqEq⟩
  rw [val_check hG.one_mem] at heq
  exact heq ▸ hgM

/-- **`σ`-Closed Forcing Adds No New Subsets of `ω`**: `𝒫^{M[G]}(ω) = 𝒫^M(ω)`. -/
theorem sigmaClosed_powersetIn_omega_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hclosed : IsSigmaClosed M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    TransitiveModel.powersetIn (M.extend poset hG).carrier ZFSet.omega =
      TransitiveModel.powersetIn M.carrier ZFSet.omega := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWMG : ZFSet.omega.{u} ∈ (M.extend poset hG).carrier := TransitiveModel.omega_mem
  ext a
  rw [TransitiveModel.mem_powersetIn hWMG, TransitiveModel.mem_powersetIn hW]
  refine ⟨fun ⟨haMG, hasub⟩ => ⟨?_, hasub⟩,
    fun ⟨haM, hasub⟩ => ⟨subset_genericExtension poset hG.one_mem haM, hasub⟩⟩
  -- Build indicator function `f : ω → zfNat 2` in `M[G]`, pull it into `M`, recover `a ∈ M`!
  let two := zfNat.{u} 2
  have h2M : two ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h2MG : two ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem h2M
  have h02 : zfNat.{u} 0 ∈ two := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ two := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by have := zfNat_injective h; omega
  have hTransMG := TransitiveModel.trans (M := (M.extend poset hG).carrier)
  have hNeMG := TransitiveModel.nonempty (M := (M.extend poset hG).carrier)
  let f := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega, ∃ b ∈ two, p = ZFSet.pair n b ∧
      ((n ∈ a ∧ b = zfNat.{u} 1) ∨ (n ∉ a ∧ b = zfNat.{u} 0))) (ZFSet.prod ZFSet.omega two)
  have hfMG : f ∈ (M.extend poset hG).carrier := by
    have h0MG : zfNat.{u} 0 ∈ (M.extend poset hG).carrier := hTransMG h2MG h02
    have h1MG : zfNat.{u} 1 ∈ (M.extend poset hG).carrier := hTransMG h2MG h12
    have hP : Definable1 (M.extend poset hG).carrier (fun p =>
        ∃ n ∈ ZFSet.omega, ∃ b ∈ two, p = ZFSet.pair n b ∧
          ((n ∈ a ∧ b = zfNat.{u} 1) ∨ (n ∉ a ∧ b = zfNat.{u} 0))) :=
      ((Delta0Pred.bex_const hTransMG hWMG
        (Delta0Pred.bex_const hTransMG h2MG
          ((Delta0Pred.isPair hTransMG hNeMG 1 0 2).and
            (((Delta0Pred.mem_const haMG 1).and ((Delta0Pred.eq hNeMG 1 0).spec h1MG)).or
              (((Delta0Pred.mem_const haMG 1).not).and
                ((Delta0Pred.eq hNeMG 1 0).spec h0MG)))))).toDefinable).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hWMG h2MG)
  have hfmem : ∀ n b, ZFSet.pair n b ∈ f ↔ n ∈ ZFSet.omega ∧ b ∈ two ∧
      ((n ∈ a ∧ b = zfNat.{u} 1) ∨ (n ∉ a ∧ b = zfNat.{u} 0)) := by
    intro n b; simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact ⟨fun ⟨⟨hn, hb⟩, n', _, b', _, hp, h⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hn, hb, h⟩,
      fun ⟨hn, hb, h⟩ => ⟨⟨hn, hb⟩, n, hn, b, hb, rfl, h⟩⟩
  have hfFunc : ZFSet.IsFunc ZFSet.omega two f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    by_cases hna : n ∈ a
    · refine ⟨zfNat.{u} 1, (hfmem _ _).mpr ⟨hn, h12, Or.inl ⟨hna, rfl⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := (hfmem _ _).mp hb
      · rfl
      · exact (hno hna).elim
    · refine ⟨zfNat.{u} 0, (hfmem _ _).mpr ⟨hn, h02, Or.inr ⟨hna, rfl⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := (hfmem _ _).mp hb
      · exact (hna hyes).elim
      · rfl
  have hfM : f ∈ M.carrier := sigmaClosed_no_new_omega_seq M poset hclosed hG h2M hfMG hfFunc
  have haeq : a = ZFSet.sep (fun n => ZFSet.pair n (zfNat.{u} 1) ∈ f) ZFSet.omega := by
    ext n
    rw [ZFSet.mem_sep, hfmem]
    constructor
    · intro hna; exact ⟨hasub hna, hasub hna, h12, Or.inl ⟨hna, rfl⟩⟩
    · rintro ⟨_, _, _, ⟨hna, _⟩ | ⟨_, heq⟩⟩
      · exact hna
      · exact (h01 heq.symm).elim
  rw [haeq]
  have h1M : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans h2M h12
  have hP : Definable1 M.carrier (fun n => ZFSet.pair n (zfNat.{u} 1) ∈ f) :=
    (((Delta0Pred.pair_mem_const (TransitiveModel.trans (M := M.carrier))
      (TransitiveModel.nonempty (M := M.carrier)) hfM 1 0).spec h1M).toDefinable).of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP hW

/-- **`σ`-Closed Forcing Preserves `ω₁^M`**. -/
theorem sigmaClosed_aleph1In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hclosed : IsSigmaClosed M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have h1MG : aleph1In M.carrier ∈ (M.extend poset hG).carrier :=
    subset_genericExtension poset hG.one_mem aleph1In_mem
  refine (eq_aleph1In_of_char (M := (M.extend poset hG).carrier) h1MG isOrdinal_aleph1In ?_
    fun α hα => ?_).symm
  · -- `aleph1In M` remains uncountable in `M[G]` because any surjection `ω ↠ ω₁^M` in `M[G]`
    -- is already in `M`!
    intro hcnt
    have h0mem : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    obtain ⟨f, hfMG, hfFunc, hfSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h1MG TransitiveModel.omega_mem h0mem hcnt
    have hfM : f ∈ M.carrier :=
      sigmaClosed_no_new_omega_seq M poset hclosed hG aleph1In_mem hfMG hfFunc
    exact not_isCountableIn_aleph1In (M := M.carrier)
      (hasInjectionIn_of_hasSurjectionIn aleph1In_mem TransitiveModel.omega_mem
        ⟨f, hfM, hfFunc, hfSurj⟩)
  · obtain ⟨f, hfM, hfinj⟩ := isCountableIn_of_mem_aleph1In (M := M.carrier) hα
    exact ⟨f, subset_genericExtension poset hG.one_mem hfM, hfinj⟩

end TopologyByExample.Forcing

end

end _Consolidated_003

-- Source: TopologyByExample.Forcing.Bridge.Poset
section _Consolidated_004

/-!
# Forcing posets in the universe and Lean preorders

The forcing library's posets are `ForcingPoset M`: a `ZFSet` of conditions with a `ZFSet`
relation, a greatest (weakest) condition, and the convention that `p ≤ q` means `p` is stronger.
Lean preorders used elsewhere (`TopologyByExample.SetTheory.MartinsAxiomKappa`) follow the
opposite convention, larger is stronger, and are types rather than sets. This file translates
between the two in the universe `Set.univ : Set ZFSet.{u}`.

* From a Lean preorder `P : Type u` with a least element, `univPosetOfPreorder P` is the forcing
  poset whose conditions are injective codes `preorderCode a` of the elements of `P`, with
  `preorderCode a` stronger than `preorderCode b` iff `b ≤ a`, and whose weakest condition is
  the code of `⊥`. It has the cardinality of `P`, is ccc in the universe when `P` has only
  countable antichains, and sends cofinal sets to dense sets (`codeSet`).
* From a forcing poset `poset`, `poset.Conditions` is the type of its conditions with the
  reversed relation, a Lean preorder in which larger is stronger. Antichains of `poset` that are
  countable in the universe give countable antichains of `poset.Conditions`.

## Main definitions

* `preorderCode`, `univPosetOfPreorder`, `codeSet`, `codeFamily`.
* `ForcingPoset.Conditions` with its `Preorder` and `Small` instances.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal

namespace TopologyByExample.Forcing

/-! ### Cardinality of a `ZFSet` given as an injective image -/

/-- A `ZFSet` whose elements are the injective images of the elements of `S` has cardinality
`#S`. -/
theorem card_eq_of_mem_iff_image {α : Type u} {f : α → ZFSet.{u}} (hf : Function.Injective f)
    {S : Set α} {A : ZFSet.{u}} (h : ∀ x, x ∈ A ↔ ∃ a ∈ S, f a = x) : ZFSet.card A = #S := by
  have hA : ((A : Set ZFSet.{u})) = f '' S := Set.ext fun x => (h x).trans Iff.rfl
  have h1 := Cardinal.mk_image_eq_lift f S hf
  rw [← hA] at h1
  have h2 : #((A : Set ZFSet.{u})) = Cardinal.lift.{u + 1, u} (ZFSet.card A) :=
    ZFSet.cardinalMk_coe_sort
  rw [h2, Cardinal.lift_lift] at h1
  exact Cardinal.lift_inj.mp h1

/-! ### Lean preorders as forcing posets -/

section OfPreorder

variable {P : Type u}

/-- An injective code of the elements of a type as `ZFSet`s: the von Neumann ordinal of the
position of the element in a fixed well-ordering. -/
def preorderCode (a : P) : ZFSet.{u} :=
  (Ordinal.typein (WellOrderingRel : P → P → Prop) a).toZFSet

/-- `preorderCode` is injective. -/
theorem preorderCode_injective : Function.Injective (preorderCode (P := P)) :=
  Ordinal.toZFSet_injective.comp (Ordinal.typein_injective _)

/-- Two codes agree iff the coded elements do. -/
theorem preorderCode_inj {a b : P} : preorderCode a = preorderCode b ↔ a = b :=
  preorderCode_injective.eq_iff

variable (P) in
/-- The conditions of `univPosetOfPreorder P`: the codes of the elements of `P`. -/
def preorderConditions : ZFSet.{u} :=
  ZFSet.range (preorderCode (P := P))

/-- The conditions are exactly the codes. -/
theorem mem_preorderConditions {x : ZFSet.{u}} :
    x ∈ preorderConditions P ↔ ∃ a : P, preorderCode a = x :=
  ZFSet.mem_range

/-- Every code is a condition. -/
theorem preorderCode_mem_preorderConditions (a : P) : preorderCode a ∈ preorderConditions P :=
  ZFSet.mem_range_self a

/-- The set of codes has the cardinality of `P`. -/
theorem card_preorderConditions : ZFSet.card (preorderConditions P) = #P := by
  rw [← Cardinal.mk_univ]
  exact card_eq_of_mem_iff_image preorderCode_injective fun x => by
    rw [mem_preorderConditions]
    simp

/-- The `ZFSet` of codes of the elements of a subset of `P`. -/
def codeSet (d : Set P) : ZFSet.{u} :=
  ZFSet.range fun x : d => preorderCode x.val

/-- The elements of `codeSet d` are the codes of the elements of `d`. -/
theorem mem_codeSet {d : Set P} {x : ZFSet.{u}} :
    x ∈ codeSet d ↔ ∃ a ∈ d, preorderCode a = x := by
  rw [codeSet, ZFSet.mem_range]
  exact ⟨fun ⟨a, h⟩ => ⟨a.val, a.property, h⟩, fun ⟨a, ha, h⟩ => ⟨⟨a, ha⟩, h⟩⟩

/-- The code of `a` lies in `codeSet d` iff `a ∈ d`. -/
theorem preorderCode_mem_codeSet_iff {d : Set P} {a : P} : preorderCode a ∈ codeSet d ↔ a ∈ d :=
  mem_codeSet.trans ⟨fun ⟨_, hb, he⟩ => preorderCode_injective he ▸ hb, fun h => ⟨a, h, rfl⟩⟩

/-- The `ZFSet` of the code sets of the members of a family of subsets of `P`. -/
def codeFamily (D : Set (Set P)) : ZFSet.{u} :=
  ZFSet.range fun d : D => codeSet d.val

/-- The elements of `codeFamily D` are the code sets of the members of `D`. -/
theorem mem_codeFamily {D : Set (Set P)} {x : ZFSet.{u}} :
    x ∈ codeFamily D ↔ ∃ d ∈ D, codeSet d = x := by
  rw [codeFamily, ZFSet.mem_range]
  exact ⟨fun ⟨d, h⟩ => ⟨d.val, d.property, h⟩, fun ⟨d, hd, h⟩ => ⟨⟨d, hd⟩, h⟩⟩

/-- `codeFamily D` has cardinality at most `#D`. -/
theorem card_codeFamily_le (D : Set (Set P)) : ZFSet.card (codeFamily D) ≤ #D := by
  have := ZFSet.lift_card_range_le.{u, u} (f := fun d : D => codeSet d.val)
  rwa [Cardinal.lift_id, Cardinal.lift_id] at this

variable [Preorder P]

variable (P) in
/-- The relation of `univPosetOfPreorder P`: `preorderCode a` lies below (is stronger than)
`preorderCode b` iff `b ≤ a` in `P`. -/
def preorderRel : ZFSet.{u} :=
  ZFSet.range fun ab : {ab : P × P // ab.2 ≤ ab.1} =>
    ZFSet.pair (preorderCode ab.val.1) (preorderCode ab.val.2)

/-- The elements of `preorderRel P` are the pairs of codes `(a, b)` with `b ≤ a`. -/
theorem mem_preorderRel {z : ZFSet.{u}} :
    z ∈ preorderRel P ↔ ∃ a b : P, b ≤ a ∧ ZFSet.pair (preorderCode a) (preorderCode b) = z := by
  rw [preorderRel, ZFSet.mem_range]
  exact ⟨fun ⟨ab, h⟩ => ⟨ab.val.1, ab.val.2, ab.property, h⟩,
    fun ⟨a, b, hba, h⟩ => ⟨⟨(a, b), hba⟩, h⟩⟩

/-- The pair of codes of `a` and `b` lies in `preorderRel P` iff `b ≤ a`. -/
theorem pair_mem_preorderRel_iff {a b : P} :
    ZFSet.pair (preorderCode a) (preorderCode b) ∈ preorderRel P ↔ b ≤ a := by
  rw [mem_preorderRel]
  refine ⟨fun ⟨a', b', hba, h⟩ => ?_, fun h => ⟨a, b, h, rfl⟩⟩
  obtain ⟨ha, hb⟩ := ZFSet.pair_inj.mp h
  rw [preorderCode_inj] at ha hb
  exact ha ▸ hb ▸ hba

/-- A pair in `preorderRel P` is a pair of codes `(a, b)` with `b ≤ a`. -/
theorem exists_of_pair_mem_preorderRel {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ preorderRel P) :
    ∃ a b : P, b ≤ a ∧ preorderCode a = x ∧ preorderCode b = y := by
  obtain ⟨a, b, hba, he⟩ := mem_preorderRel.mp h
  obtain ⟨ha, hb⟩ := ZFSet.pair_inj.mp he
  exact ⟨a, b, hba, ha, hb⟩

variable [OrderBot P]

variable (P) in
/-- The forcing poset in the universe given by a Lean preorder `P` with a least element: the
conditions are the codes of the elements of `P`, `preorderCode a` is stronger than
`preorderCode b` iff `b ≤ a`, and the weakest condition is the code of `⊥`. -/
def univPosetOfPreorder : ForcingPoset (Set.univ : Set ZFSet.{u}) where
  P := preorderConditions P
  le := preorderRel P
  one := preorderCode (⊥ : P)
  P_mem := Set.mem_univ _
  le_mem := Set.mem_univ _
  one_mem := Set.mem_univ _
  one_mem_P := preorderCode_mem_preorderConditions _
  le_subset z hz := by
    obtain ⟨a, b, -, rfl⟩ := mem_preorderRel.mp hz
    exact ZFSet.pair_mem_prod.mpr
      ⟨preorderCode_mem_preorderConditions a, preorderCode_mem_preorderConditions b⟩
  le_refl p hp := by
    obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hp
    exact pair_mem_preorderRel_iff.mpr le_rfl
  le_trans p q r h₁ h₂ := by
    obtain ⟨a, b, hba, rfl, rfl⟩ := exists_of_pair_mem_preorderRel h₁
    obtain ⟨b', c, hcb, hb, rfl⟩ := exists_of_pair_mem_preorderRel h₂
    rw [preorderCode_inj] at hb
    subst hb
    exact pair_mem_preorderRel_iff.mpr (hcb.trans hba)
  le_one p hp := by
    obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hp
    exact pair_mem_preorderRel_iff.mpr bot_le

/-- The conditions of `univPosetOfPreorder P` are the codes. -/
@[simp]
theorem univPosetOfPreorder_P : (univPosetOfPreorder P).P = preorderConditions P :=
  rfl

/-- The weakest condition of `univPosetOfPreorder P` is the code of `⊥`. -/
@[simp]
theorem univPosetOfPreorder_one : (univPosetOfPreorder P).one = preorderCode (⊥ : P) :=
  rfl

/-- The code of `a` is stronger than the code of `b` iff `b ≤ a`. -/
theorem univPosetOfPreorder_le_iff {a b : P} :
    (univPosetOfPreorder P).Le (preorderCode a) (preorderCode b) ↔ b ≤ a :=
  pair_mem_preorderRel_iff

/-- A condition below the code of an element is itself a code. -/
theorem exists_of_univPosetOfPreorder_le {x y : ZFSet.{u}} (h : (univPosetOfPreorder P).Le x y) :
    ∃ a b : P, b ≤ a ∧ preorderCode a = x ∧ preorderCode b = y :=
  exists_of_pair_mem_preorderRel h

/-- The codes of `a` and `b` are compatible iff `a` and `b` have a common upper bound. -/
theorem univPosetOfPreorder_compat_iff {a b : P} :
    (univPosetOfPreorder P).Compat (preorderCode a) (preorderCode b) ↔
      ∃ r : P, a ≤ r ∧ b ≤ r := by
  constructor
  · rintro ⟨x, hx, h₁, h₂⟩
    obtain ⟨r, rfl⟩ := mem_preorderConditions.mp hx
    exact ⟨r, univPosetOfPreorder_le_iff.mp h₁, univPosetOfPreorder_le_iff.mp h₂⟩
  · rintro ⟨r, h₁, h₂⟩
    exact ⟨preorderCode r, preorderCode_mem_preorderConditions r,
      univPosetOfPreorder_le_iff.mpr h₁, univPosetOfPreorder_le_iff.mpr h₂⟩

/-- If every set of pairwise incompatible elements of `P` is countable, then
`univPosetOfPreorder P` is ccc in the universe. -/
theorem hasCCC_univPosetOfPreorder
    (h : ∀ A : Set P, (∀ a ∈ A, ∀ b ∈ A, a ≠ b → ¬ ∃ r : P, a ≤ r ∧ b ≤ r) → A.Countable) :
    HasCCC (Set.univ : Set ZFSet.{u}) (univPosetOfPreorder P) := by
  intro A _ hA
  let A' : Set P := {a | preorderCode a ∈ A}
  have hA' : A'.Countable := by
    refine h A' fun a ha b hb hne hc => ?_
    exact hA.2 _ ha _ hb (fun he => hne (preorderCode_injective he))
      (univPosetOfPreorder_compat_iff.mpr hc)
  rw [isCountableIn_univ_iff, card_eq_of_mem_iff_image preorderCode_injective (S := A')]
  · exact Cardinal.le_aleph0_iff_set_countable.mpr hA'
  · intro x
    refine ⟨fun hx => ?_, fun ⟨a, ha, he⟩ => he ▸ ha⟩
    obtain ⟨a, rfl⟩ := mem_preorderConditions.mp (hA.1 hx)
    exact ⟨a, hx, rfl⟩

/-- The codes of a cofinal set form a dense set of `univPosetOfPreorder P`. -/
theorem isDense_codeSet {d : Set P} (hd : IsCofinal d) :
    (univPosetOfPreorder P).IsDense (codeSet d) := by
  intro x hx
  obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hx
  obtain ⟨b, hb, hab⟩ := hd a
  exact ⟨preorderCode b, preorderCode_mem_codeSet_iff.mpr hb, univPosetOfPreorder_le_iff.mpr hab⟩

end OfPreorder

/-! ### Forcing posets as Lean preorders -/

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The conditions of a forcing poset, as a type. Its `Preorder` instance reverses the forcing
order, so that larger is stronger: `a ≤ b` iff `poset.Le b a`. -/
def Conditions (poset : ForcingPoset M) : Type (u + 1) :=
  {x : ZFSet.{u} // x ∈ poset.P}

variable (poset : ForcingPoset M)

/-- The reversed forcing order: `a ≤ b` iff `b` is stronger than `a`. -/
instance : Preorder poset.Conditions where
  le a b := poset.Le b.val a.val
  le_refl a := poset.le_refl a.val a.property
  le_trans _ _ _ h₁ h₂ := poset.le_trans h₂ h₁

/-- The conditions of a forcing poset form a small type. -/
instance : Small.{u} poset.Conditions :=
  ZFSet.small_coe poset.P

/-- `a ≤ b` in `poset.Conditions` iff `b` is stronger than `a` in `poset`. -/
theorem conditions_le_iff {a b : poset.Conditions} : a ≤ b ↔ poset.Le b.val a.val :=
  Iff.rfl

/-- Compatibility in `poset.Conditions` is compatibility in `poset`. -/
theorem conditions_compat_iff {a b : poset.Conditions} :
    (∃ r : poset.Conditions, a ≤ r ∧ b ≤ r) ↔ poset.Compat a.val b.val := by
  constructor
  · rintro ⟨r, h₁, h₂⟩
    exact ⟨r.val, r.property, h₁, h₂⟩
  · rintro ⟨r, hr, h₁, h₂⟩
    exact ⟨⟨r, hr⟩, h₁, h₂⟩

/-- In a forcing poset that is ccc in the universe, every set of pairwise incompatible elements
of `poset.Conditions` is countable. -/
theorem countable_of_hasCCC_univ {poset : ForcingPoset (Set.univ : Set ZFSet.{u})}
    (h : HasCCC (Set.univ : Set ZFSet.{u}) poset) (A : Set poset.Conditions)
    (hA : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → ¬ ∃ r : poset.Conditions, a ≤ r ∧ b ≤ r) :
    A.Countable := by
  let B : ZFSet.{u} :=
    ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, (⟨x, hx⟩ : poset.Conditions) ∈ A) poset.P
  have hmem : ∀ x, x ∈ B ↔ ∃ a ∈ A, Subtype.val a = x := by
    intro x
    rw [ZFSet.mem_sep]
    exact ⟨fun ⟨_, hx, h⟩ => ⟨⟨x, hx⟩, h, rfl⟩,
      fun ⟨a, ha, he⟩ => he ▸ ⟨a.property, a.property, ha⟩⟩
  have hB : poset.IsAntichain B := by
    refine ⟨fun x hx => ?_, fun x hx y hy hne hc => ?_⟩
    · obtain ⟨a, -, rfl⟩ := (hmem x).mp hx
      exact a.property
    · obtain ⟨a, ha, rfl⟩ := (hmem x).mp hx
      obtain ⟨b, hb, rfl⟩ := (hmem y).mp hy
      exact hA a ha b hb (fun he => hne (he ▸ rfl)) ((conditions_compat_iff poset).mpr hc)
  have hc := isCountableIn_univ_iff.mp (h B (Set.mem_univ B) hB)
  have hB' : (B : Set ZFSet.{u}) = Subtype.val '' A := Set.ext fun x => (hmem x).trans Iff.rfl
  have h1 : #(Subtype.val '' A) = #A :=
    Cardinal.mk_image_eq (Subtype.val_injective (p := (· ∈ poset.P)))
  have h2 : #((B : Set ZFSet.{u})) = Cardinal.lift.{u + 1, u} (ZFSet.card B) :=
    ZFSet.cardinalMk_coe_sort
  rw [← Cardinal.le_aleph0_iff_set_countable, ← h1, ← hB', h2]
  simpa using Cardinal.lift_le.{u + 1}.mpr hc

end ForcingPoset

end TopologyByExample.Forcing

end

end _Consolidated_004

-- Source: TopologyByExample.Forcing.Bridge.ConditionSets
section _Consolidated_005

/-!
# Sets of conditions of a forcing poset as `ZFSet`s

Additions to `TopologyByExample.Forcing.Bridge.Poset`, for moving sets of conditions between
Lean and the universe of `ZFSet`s:

* `card_eq_mk_preorderCode_preimage`: a set of codes of elements of a preorder has the
  cardinality of the set of elements it codes;
* `ForcingPoset.valSet`: the `ZFSet` of the conditions belonging to a Lean set of conditions,
  with its membership lemmas and `ForcingPoset.card_valSet_le_aleph0_iff`.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal

namespace TopologyByExample.Forcing

/-- A subset of the set of codes of a preorder has the cardinality of the set of elements whose
codes it contains. -/
theorem card_eq_mk_preorderCode_preimage {P : Type u} {Z : ZFSet.{u}}
    (hZ : Z ⊆ preorderConditions P) : ZFSet.card Z = #{a : P | preorderCode a ∈ Z} :=
  card_eq_of_mem_iff_image preorderCode_injective fun x =>
    ⟨fun hx => by
      obtain ⟨a, rfl⟩ := mem_preorderConditions.mp (hZ hx)
      exact ⟨a, hx, rfl⟩, fun ⟨_, ha, he⟩ => he ▸ ha⟩

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)

/-- The `ZFSet` of the conditions belonging to a set of elements of `poset.Conditions`. -/
def valSet (S : Set poset.Conditions) : ZFSet.{u} :=
  ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, (⟨x, hx⟩ : poset.Conditions) ∈ S) poset.P

variable {poset}

theorem mem_valSet {S : Set poset.Conditions} {x : ZFSet.{u}} :
    x ∈ poset.valSet S ↔ ∃ a ∈ S, Subtype.val a = x := by
  rw [valSet, ZFSet.mem_sep]
  exact ⟨fun ⟨_, hx, h⟩ => ⟨⟨x, hx⟩, h, rfl⟩, fun ⟨a, ha, he⟩ => he ▸ ⟨a.property, a.property, ha⟩⟩

theorem val_mem_valSet_iff {S : Set poset.Conditions} {a : poset.Conditions} :
    a.val ∈ poset.valSet S ↔ a ∈ S :=
  mem_valSet.trans ⟨fun ⟨_, hb, he⟩ => Subtype.ext he ▸ hb, fun h => ⟨a, h, rfl⟩⟩

theorem valSet_subset (S : Set poset.Conditions) : poset.valSet S ⊆ poset.P :=
  ZFSet.sep_subset

/-- `valSet S` has countable cardinality iff `S` is countable. -/
theorem card_valSet_le_aleph0_iff {S : Set poset.Conditions} :
    ZFSet.card (poset.valSet S) ≤ ℵ₀ ↔ S.Countable := by
  have hS : ((poset.valSet S : ZFSet.{u}) : Set ZFSet.{u}) = Subtype.val '' S :=
    Set.ext fun x => mem_valSet.trans Iff.rfl
  have h1 : #(Subtype.val '' S) = #S :=
    Cardinal.mk_image_eq (Subtype.val_injective (p := (· ∈ poset.P)))
  have h2 : #((poset.valSet S : ZFSet.{u}) : Set ZFSet.{u}) =
      Cardinal.lift.{u + 1, u} (ZFSet.card (poset.valSet S)) := ZFSet.cardinalMk_coe_sort
  rw [← Cardinal.le_aleph0_iff_set_countable, ← h1, ← hS, h2, Cardinal.lift_le_aleph0]

end ForcingPoset

end TopologyByExample.Forcing

end

end _Consolidated_005

-- Source: TopologyByExample.Forcing.Examples.Cohen
section _Consolidated_006

/-!
# Cohen Forcing and the Consistency of `¬ CH`

This file formalizes Cohen forcing `Add(ω, κ)` inside any transitive model `M` of ZFC as the
forcing poset of finite partial functions `κ × ω ⇀ 2` ordered by reverse inclusion
(`p ≤ q ↔ q ⊆ p`):

* `cohenPoset M κ hκM`: the Cohen forcing poset `Add(ω, κ)` in `M`.
* `cohenPoset_hasCCC`: `cohenPoset M κ hκM` has the countable chain condition in `M`, proved via
  the internal `Δ`-System Lemma (`delta_system_lemma`).
* `cohenPoset_not_CH`: for any countable transitive model `M` and `M`-generic filter `G` on
  `cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem`, `¬ CHIn (M.extend poset hG).carrier`.
* `exists_extension_not_CH`: every CTM has a generic extension satisfying `¬ CH`.
* `exists_ctm_not_CH`: there exists a countable transitive model of ZFC satisfying `¬ CH`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### The Cohen Forcing Poset -/

private theorem zfNat_two_mem : zfNat.{u} 2 ∈ M :=
  TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)

private theorem zfNat_zero_mem_two : zfNat.{u} 0 ∈ zfNat.{u} 2 :=
  zfNat_mem_iff.mpr (by omega)

private theorem zfNat_one_mem_two : zfNat.{u} 1 ∈ zfNat.{u} 2 :=
  zfNat_mem_iff.mpr (by omega)

private theorem zfNat_zero_ne_one : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by
  have := zfNat_injective h; omega

/-- The Cohen forcing poset `Add(ω, κ)` in `M`: finite partial functions `κ × ω ⇀ 2`, ordered
by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def cohenPoset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
    ForcingPoset M where
  P := finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
      ∃ q ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2))
      (finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2)))
  one := ∅
  P_mem := finPartialFunsIn_mem (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM : finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2) ∈ M :=
      finPartialFunsIn_mem (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem) zfNat_two_mem
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
        ∃ q ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM
        (Delta0Pred.bex_const hTrans hPM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_finPartialFunsIn (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem)
      zfNat_two_mem]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by
      ext z; simp [mem_dom]
    rw [hdom0]
    exact isFiniteIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, q'', _, r', hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2) := by
      rw [mem_finPartialFunsIn (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem)
        zfNat_two_mem]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact isFiniteIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_cohenPoset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (cohenPoset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2) ∧
        IsFunction p ∧ IsFiniteIn M (dom p) :=
  mem_finPartialFunsIn (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem) zfNat_two_mem

theorem cohenPoset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (cohenPoset M κ hκM).Le p q ↔
      p ∈ (cohenPoset M κ hκM).P ∧ q ∈ (cohenPoset M κ hκM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (cohenPoset M κ hκM).le ↔ _
  dsimp only [cohenPoset]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, p', _, q', _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩
    exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-! ### Total `2`-Valued Functions on a Finite Set are Countable -/

/-- The set of total functions `d → zfNat 2` in `M`. -/
private def twoFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (d : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => ZFSet.IsFunc d (zfNat.{u} 2) f)
    (TransitiveModel.powersetIn M (ZFSet.prod d (zfNat.{u} 2)))

private theorem mem_twoFunsIn {d f : ZFSet.{u}} (hd : d ∈ M) :
    f ∈ twoFunsIn M d ↔ f ∈ M ∧ ZFSet.IsFunc d (zfNat.{u} 2) f := by
  unfold twoFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hd zfNat_two_mem)]
  exact ⟨fun ⟨⟨hfM, _⟩, hfunc⟩ => ⟨hfM, hfunc⟩, fun ⟨hfM, hfunc⟩ => ⟨⟨hfM, hfunc.1⟩, hfunc⟩⟩

private theorem twoFunsIn_mem {d : ZFSet.{u}} (hd : d ∈ M) : twoFunsIn M d ∈ M := by
  unfold twoFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => ZFSet.IsFunc d (zfNat.{u} 2) f) :=
    (((Delta0Pred.isFunc hTrans hNe 1 0 2).spec zfNat_two_mem).spec hd).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hd zfNat_two_mem))

/-- Restriction to `d \ {x}` gives an injection from `{ f ∈ twoFunsIn M d | (x, b) ∈ f }`
into `twoFunsIn M (d \ {x})` in `M`. -/
private theorem isCountableIn_twoFunsIn_fiber {d x b : ZFSet.{u}}
    (hd : d ∈ M) (hxd : x ∈ d) (hb : b ∈ zfNat.{u} 2)
    (hcnt : IsCountableIn M (twoFunsIn M (d \ {x}))) :
    IsCountableIn M (ZFSet.sep (fun f => ZFSet.pair x b ∈ f) (twoFunsIn M d)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hxM : x ∈ M := hTrans hd hxd
  have hbM : b ∈ M := hTrans zfNat_two_mem hb
  have hd'M : d \ {x} ∈ M := TransitiveModel.sdiff_mem hd (TransitiveModel.singleton_mem hxM)
  have hpxbM : ZFSet.pair x b ∈ M := TransitiveModel.pair_mem hxM hbM
  let F := ZFSet.sep (fun f => ZFSet.pair x b ∈ f) (twoFunsIn M d)
  have hFM : F ∈ M := by
    have hP : Definable1 M (fun f => ZFSet.pair x b ∈ f) :=
      ((Delta0Pred.mem hNe 0 1).spec hpxbM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (twoFunsIn_mem hd)
  let Q : ZFSet.{u} → ZFSet.{u} → Prop := fun f g => g = f \ {ZFSet.pair x b}
  have hQDef : Definable2 M Q := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ z ≠ ZFSet.pair x b) ∧
        (∀ z ∈ ρ 0, z ≠ ZFSet.pair x b → z ∈ ρ 1)) :=
      ((Delta0Pred.ball hTrans 2
          ((Delta0Pred.mem hNe 0 2).and (Delta0Pred.eq hNe 0 1).not)).and
        (Delta0Pred.ball hTrans 1
          ((Delta0Pred.eq hNe 0 1).not.imp (Delta0Pred.mem hNe 0 3)))).spec hpxbM
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    simp only [Q]
    constructor
    · rintro ⟨hf, hb'⟩; ext z
      rw [ZFSet.mem_sdiff, ZFSet.mem_singleton]
      exact ⟨hf z, fun ⟨h1, h2⟩ => hb' z h1 h2⟩
    · intro heq; rw [heq]
      exact ⟨fun z hz => by simpa [ZFSet.mem_sdiff, ZFSet.mem_singleton] using hz,
        fun z h1 h2 => ZFSet.mem_sdiff.mpr ⟨h1, by simpa [ZFSet.mem_singleton] using h2⟩⟩
  have hQmem : ∀ f ∈ F, f \ {ZFSet.pair x b} ∈ M := fun f hf =>
    TransitiveModel.sdiff_mem (hTrans hFM hf) (TransitiveModel.singleton_mem hpxbM)
  obtain ⟨h, hhM, hhFn, hhdom, hhapp⟩ := mkFuncIn_mem hFM hQmem hQDef
  have hinj : HasInjectionIn M F (twoFunsIn M (d \ {x})) := by
    refine ⟨h, hhM, ⟨fun p hp => ?_, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
    · obtain ⟨f, g, rfl⟩ := hhFn.1 p hp
      have hfF : f ∈ F := hhdom ▸ mem_dom.mpr ⟨g, hp⟩
      have hg : g = f \ {ZFSet.pair x b} := (apply_eq_of_mem hhFn hp).symm.trans (hhapp f hfF)
      obtain ⟨hfT, hxb⟩ := ZFSet.mem_sep.mp hfF
      obtain ⟨hfM, hfFunc⟩ := (mem_twoFunsIn hd).mp hfT
      refine ZFSet.pair_mem_prod.mpr ⟨hfF, (mem_twoFunsIn hd'M).mpr ⟨hg ▸ hQmem f hfF, ?_, ?_⟩⟩
      · intro z hz
        rw [hg, ZFSet.mem_sdiff, ZFSet.mem_singleton] at hz
        obtain ⟨u, hud, v, hv2, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz.1)
        refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sdiff.mpr ⟨hud, fun hux => ?_⟩, hv2⟩
        rw [ZFSet.mem_singleton] at hux
        subst hux
        have hvb : v = b := (isFunction_of_isFunc hfFunc).2 u v b hz.1 hxb
        exact hz.2 (hvb ▸ rfl)
      · intro u hu
        obtain ⟨hud, hux⟩ := ZFSet.mem_sdiff.mp hu
        rw [ZFSet.mem_singleton] at hux
        obtain ⟨v, huv, huniq⟩ := hfFunc.2 u hud
        refine ⟨v, hg ▸ ZFSet.mem_sdiff.mpr ⟨huv, fun heq => ?_⟩, fun v' hv' => ?_⟩
        · rw [ZFSet.mem_singleton] at heq
          exact hux (ZFSet.pair_inj.mp heq).1
        · exact huniq v' (ZFSet.mem_sdiff.mp (hg ▸ hv')).1
    · obtain ⟨g, hg⟩ := mem_dom.mp (hhdom.symm ▸ hf)
      exact ⟨g, hg, fun g' hg' => hhFn.2 f g' g hg' hg⟩
    · have h1' : g = f₁ \ {ZFSet.pair x b} := (apply_eq_of_mem hhFn h1).symm.trans (hhapp f₁ hf₁)
      have h2' : g = f₂ \ {ZFSet.pair x b} := (apply_eq_of_mem hhFn h2).symm.trans (hhapp f₂ hf₂)
      have hxb₁ : ZFSet.pair x b ∈ f₁ := (ZFSet.mem_sep.mp hf₁).2
      have hxb₂ : ZFSet.pair x b ∈ f₂ := (ZFSet.mem_sep.mp hf₂).2
      ext z
      by_cases hz : z = ZFSet.pair x b
      · subst hz; exact ⟨fun _ => hxb₂, fun _ => hxb₁⟩
      · have hm₁ : z ∈ f₁ \ {ZFSet.pair x b} ↔ z ∈ f₁ := by
          simp [ZFSet.mem_sdiff, ZFSet.mem_singleton, hz]
        have hm₂ : z ∈ f₂ \ {ZFSet.pair x b} ↔ z ∈ f₂ := by
          simp [ZFSet.mem_sdiff, ZFSet.mem_singleton, hz]
        rw [← hm₁, ← hm₂, ← h1', ← h2']
  exact isCountableIn_of_hasInjectionIn hFM (twoFunsIn_mem hd'M) hinj hcnt

/-- For any finite set `d ∈ M`, the set `twoFunsIn M d` of total functions `d → 2` is countable
in `M`. -/
private theorem isCountableIn_twoFunsIn {d : ZFSet.{u}} (hd : d ∈ M) (hfin : IsFiniteIn M d) :
    IsCountableIn M (twoFunsIn M d) := by
  obtain ⟨k, hbij⟩ := hfin
  induction k generalizing d with
  | zero =>
    have hd0 : d = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      intro hy; obtain ⟨_, _, _, hfS⟩ := hbij
      obtain ⟨x, hx, _⟩ := hfS.2 y hy; exact ZFSet.notMem_empty _ hx
    have heq : twoFunsIn M d = {∅} := by
      ext f
      rw [mem_twoFunsIn hd, ZFSet.mem_singleton]
      constructor
      · rintro ⟨_, hfunc⟩
        ext z; simp only [ZFSet.notMem_empty, iff_false]
        intro hz
        obtain ⟨u, hu, _, _, _⟩ := ZFSet.mem_prod.mp (hfunc.1 hz)
        exact ZFSet.notMem_empty _ (hd0 ▸ hu)
      · rintro rfl
        exact ⟨TransitiveModel.empty_mem M,
          fun _ h => (ZFSet.notMem_empty _ h).elim,
          fun x hx => (ZFSet.notMem_empty _ (hd0 ▸ hx)).elim⟩
    rw [heq]
    exact isCountableIn_singleton (TransitiveModel.empty_mem M)
  | succ k ih =>
    obtain ⟨f, hfM, hfI, hfS⟩ := hbij
    obtain ⟨x, hkx, _⟩ := hfS.1.2 (zfNat.{u} k) (ZFSet.mem_insert _ _)
    have hxd : x ∈ d := (ZFSet.pair_mem_prod.mp (hfS.1.1 hkx)).2
    have hxM : x ∈ M := TransitiveModel.trans hd hxd
    have hd'M : d \ {x} ∈ M := TransitiveModel.sdiff_mem hd (TransitiveModel.singleton_mem hxM)
    have hcnt' := ih hd'M (hasBijectionIn_sdiff_singleton hd hxd ⟨f, hfM, hfI, hfS⟩)
    have hcnt0 := isCountableIn_twoFunsIn_fiber hd hxd zfNat_zero_mem_two hcnt'
    have hcnt1 := isCountableIn_twoFunsIn_fiber hd hxd zfNat_one_mem_two hcnt'
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hF0M : ZFSet.sep (fun f => ZFSet.pair x (zfNat.{u} 0) ∈ f) (twoFunsIn M d) ∈ M := by
      have hp0M := TransitiveModel.pair_mem hxM (hTrans zfNat_two_mem zfNat_zero_mem_two)
      have hP : Definable1 M (fun f => ZFSet.pair x (zfNat.{u} 0) ∈ f) :=
        ((Delta0Pred.mem hNe 0 1).spec hp0M).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP (twoFunsIn_mem hd)
    have hF1M : ZFSet.sep (fun f => ZFSet.pair x (zfNat.{u} 1) ∈ f) (twoFunsIn M d) ∈ M := by
      have hp1M := TransitiveModel.pair_mem hxM (hTrans zfNat_two_mem zfNat_one_mem_two)
      have hP : Definable1 M (fun f => ZFSet.pair x (zfNat.{u} 1) ∈ f) :=
        ((Delta0Pred.mem hNe 0 1).spec hp1M).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP (twoFunsIn_mem hd)
    have hunion : twoFunsIn M d =
        ZFSet.sep (fun f => ZFSet.pair x (zfNat.{u} 0) ∈ f) (twoFunsIn M d) ∪
        ZFSet.sep (fun f => ZFSet.pair x (zfNat.{u} 1) ∈ f) (twoFunsIn M d) := by
      ext g
      rw [ZFSet.mem_union, ZFSet.mem_sep, ZFSet.mem_sep]
      constructor
      · intro hg
        obtain ⟨_, hgFunc⟩ := (mem_twoFunsIn hd).mp hg
        obtain ⟨b, hxb, _⟩ := hgFunc.2 x hxd
        have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hgFunc.1 hxb)).2
        have hbw : b ∈ ZFSet.omega :=
          isOrdinal_omega.isTransitive.mem_trans hb2 (zfNat_mem_omega 2)
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hbw
        have hm2 : m < 2 := zfNat_mem_iff.mp hb2
        rcases (by omega : m = 0 ∨ m = 1) with rfl | rfl
        · exact Or.inl ⟨hg, hxb⟩
        · exact Or.inr ⟨hg, hxb⟩
      · rintro (⟨hg, _⟩ | ⟨hg, _⟩) <;> exact hg
    rw [hunion]
    exact isCountableIn_union hF0M hF1M hcnt0 hcnt1

/-! ### Cohen Forcing Has the Countable Chain Condition -/

/-- If `A ∈ M` is an uncountable subset of `(cohenPoset M κ hκM).P`, then the set
`D = { dom p | p ∈ A }` of domains of conditions in `A` belongs to `M` and is uncountable in `M`. -/
private theorem cohenPoset_doms_uncountable {κ A : ZFSet.{u}} (hκM : κ ∈ M)
    (hAM : A ∈ M) (hAsub : A ⊆ (cohenPoset M κ hκM).P) (hAUnc : ¬ IsCountableIn M A) :
    ∃ D ∈ M, (∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p) ∧ ¬ IsCountableIn M D := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDomDef : Definable2 M (fun p d => d = dom p) :=
    (Delta0Pred.isDom hTrans hNe 0 1).toDefinable
  have hfun : ∀ p ∈ A, ∃! d, d ∈ M ∧ d = dom p := fun p hp =>
    ⟨dom p, ⟨dom_mem (hTrans hAM hp), rfl⟩, fun _ ⟨_, h⟩ => h⟩
  obtain ⟨D, hDM, hD⟩ := TransitiveModel.replacement_of_definable hDomDef hAM hfun
  have hD_iff : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p := fun d => by
    rw [hD]
    exact ⟨fun ⟨_, h⟩ => h, fun ⟨p, hp, heq⟩ => ⟨heq ▸ dom_mem (hTrans hAM hp), p, hp, heq⟩⟩
  refine ⟨D, hDM, hD_iff, fun hDcnt => hAUnc ?_⟩
  -- `A = ⋃_{d ∈ D} { p ∈ A | dom p = d }`, where each fiber embeds into `twoFunsIn M d`.
  have hFibMem : ∀ d ∈ D, ZFSet.sep (fun p => dom p = d) A ∈ M := by
    intro d hd
    have hdM := hTrans hDM hd
    have hP : Definable1 M (fun p => d = dom p) :=
      ((Delta0Pred.isDom hTrans hNe 1 0).spec hdM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun p => dom p = d) := hP.of_iff fun _ _ => eq_comm
    exact TransitiveModel.sep_mem_of_definable hP' hAM
  have hQDef : Definable2 M (fun d B => B = ZFSet.sep (fun p => dom p = d) A) := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ p ∈ ρ 1, p ∈ A ∧ ρ 0 = dom p) ∧ (∀ p ∈ A, ρ 0 = dom p → p ∈ ρ 1)) :=
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.mem_const hAM 0).and (Delta0Pred.isDom hTrans hNe 0 1))).and
      (Delta0Pred.ball_const hTrans hAM
        ((Delta0Pred.isDom hTrans hNe 0 1).imp (Delta0Pred.mem hNe 0 2)))
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext p; rw [ZFSet.mem_sep]
      exact ⟨fun hp => ⟨(hf p hp).1, (hf p hp).2.symm⟩, fun ⟨h1, h2⟩ => hb p h1 h2.symm⟩
    · intro heq; rw [heq]
      exact ⟨fun p hp => ⟨(ZFSet.mem_sep.mp hp).1, (ZFSet.mem_sep.mp hp).2.symm⟩,
        fun p h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2.symm⟩⟩
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hDM hFibMem hQDef
  have hAeq : A = ZFSet.sUnion (ran F) := by
    ext p
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hpA
      have hdD : dom p ∈ D := (hD_iff (dom p)).mpr ⟨p, hpA, rfl⟩
      refine ⟨apply F (dom p), mem_ran.mpr ⟨dom p, pair_apply_mem hFFn (hFdom ▸ hdD)⟩, ?_⟩
      rw [hFapp (dom p) hdD]
      exact ZFSet.mem_sep.mpr ⟨hpA, rfl⟩
    · rintro ⟨B, hBran, hpB⟩
      obtain ⟨d, hdB⟩ := mem_ran.mp hBran
      have hdD : d ∈ D := hFdom ▸ mem_dom.mpr ⟨B, hdB⟩
      have hBeq : B = ZFSet.sep (fun p => dom p = d) A :=
        (apply_eq_of_mem hFFn hdB).symm.trans (hFapp d hdD)
      exact (ZFSet.mem_sep.mp (hBeq ▸ hpB)).1
  have hFiberCnt : ∀ d ∈ D, IsCountableIn M (apply F d) := by
    intro d hdD
    rw [hFapp d hdD]
    have hdM := hTrans hDM hdD
    obtain ⟨p₀, hp₀A, rfl⟩ := (hD_iff d).mp hdD
    have hfin : IsFiniteIn M (dom p₀) := ((mem_cohenPoset_P hκM).mp (hAsub hp₀A)).2.2.2
    have hsub : ZFSet.sep (fun p => dom p = dom p₀) A ⊆ twoFunsIn M (dom p₀) := by
      intro p hp
      obtain ⟨hpA, hdp⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨hpM, hpsub, hpFn, _⟩ := (mem_cohenPoset_P hκM).mp (hAsub hpA)
      refine (mem_twoFunsIn hdM).mpr ⟨hpM, fun z hz => ?_, fun x hx => ?_⟩
      · obtain ⟨u, v, rfl⟩ := hpFn.1 z hz
        have huv := ZFSet.pair_mem_prod.mp (hpsub hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hdp ▸ mem_dom.mpr ⟨v, hz⟩, huv.2⟩
      · obtain ⟨v, hv⟩ := mem_dom.mp (hdp.symm ▸ hx)
        exact ⟨v, hv, fun v' hv' => hpFn.2 x v' v hv' hv⟩
    exact isCountableIn_of_hasInjectionIn (hFibMem (dom p₀) hdD) (twoFunsIn_mem hdM)
      (hasInjectionIn_of_subset (hFibMem (dom p₀) hdD) hsub) (isCountableIn_twoFunsIn hdM hfin)
  have hRanSurj : HasSurjectionIn M D (ran F) := by
    refine ⟨F, hFM, ⟨fun p hp => ?_, fun d hd => ?_⟩, fun B hB => ?_⟩
    · obtain ⟨d, B, rfl⟩ := hFFn.1 p hp
      exact ZFSet.pair_mem_prod.mpr ⟨hFdom ▸ mem_dom.mpr ⟨B, hp⟩, mem_ran.mpr ⟨d, hp⟩⟩
    · obtain ⟨B, hB⟩ := mem_dom.mp (hFdom.symm ▸ hd)
      exact ⟨B, hB, fun B' hB' => hFFn.2 d B' B hB' hB⟩
    · obtain ⟨d, hdB⟩ := mem_ran.mp hB
      exact ⟨d, hFdom ▸ mem_dom.mpr ⟨B, hdB⟩, hdB⟩
  have hRanCnt : IsCountableIn M (ran F) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hFM) hDM hRanSurj hDcnt
  rw [hAeq]
  exact isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) hRanCnt
    fun B hB => by
      obtain ⟨d, hdB⟩ := mem_ran.mp hB
      have hdD : d ∈ D := hFdom ▸ mem_dom.mpr ⟨B, hdB⟩
      rw [← apply_eq_of_mem hFFn hdB]
      exact hFiberCnt d hdD

/-- For `e : γ ↠ A`, build the map `g : B → twoFunsIn M r` in `M` sending each `d ∈ B` to
`restrict (e ξ) r` for the least `ξ ∈ γ` with `dom (e ξ) = d`. -/
private theorem cohenPoset_restrict_map {κ A B r γ e : ZFSet.{u}} (hκM : κ ∈ M)
    (hAM : A ∈ M) (hAsub : A ⊆ (cohenPoset M κ hκM).P)
    (hBM : B ∈ M) (hrM : r ∈ M)
    (hrsub : ∀ d ∈ B, r ⊆ d)
    (hBdom : ∀ d ∈ B, ∃ p ∈ A, dom p = d)
    (hγM : γ ∈ M) (hγOrd : ZFSet.IsOrdinal γ)
    (heM : e ∈ M) (heSurj : IsSurjection γ A e) :
    ∃ g ∈ M, ZFSet.IsFunc B (twoFunsIn M r) g ∧
      ∀ d ∈ B, ∃ p ∈ A, dom p = d ∧
        apply g d = ZFSet.sep (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) p := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have heFn := isFunction_of_isFunc heSurj.1
  have heDom := dom_eq_of_isFunc heSurj.1
  let restr : ZFSet.{u} → ZFSet.{u} := fun p =>
    ZFSet.sep (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) p
  have hRestrMem : ∀ p ∈ M, restr p ∈ M := fun p hp => by
    have hP : Definable1 M (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) :=
      (Delta0Pred.bex_const hTrans hrM
        (Delta0Pred.bex_const hTrans zfNat_two_mem
          (Delta0Pred.isPair hTrans hNe 1 0 2))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hp
  -- `Q d f ↔ ∃ ξ ∈ γ, ∃ p ∈ A, (ξ, p) ∈ e ∧ dom p = d ∧`
  -- `(∀ η ∈ ξ, ∀ q ∈ A, (η, q) ∈ e → dom q ≠ d) ∧ f = restr p`.
  let Q : ZFSet.{u} → ZFSet.{u} → Prop := fun d f =>
    ∃ ξ ∈ γ, ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ dom p = d ∧
      (∀ η ∈ ξ, ∀ q ∈ A, ZFSet.pair η q ∈ e → dom q ≠ d) ∧ f = restr p
  have hQDef : Definable2 M Q := by
    have hEqRestr : Delta0Pred M (fun ρ =>
        -- `0 = p, 1 = ξ, 2 = d, 3 = f`
        (∀ z ∈ ρ 3, z ∈ ρ 0 ∧ ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) ∧
        (∀ x ∈ r, ∀ y ∈ zfNat.{u} 2, ZFSet.pair x y ∈ ρ 0 → ZFSet.pair x y ∈ ρ 3)) :=
      (Delta0Pred.ball hTrans 3
        ((Delta0Pred.mem hNe 0 1).and
          (Delta0Pred.bex_const hTrans hrM
            (Delta0Pred.bex_const hTrans zfNat_two_mem
              (Delta0Pred.isPair hTrans hNe 1 0 2))))).and
      (Delta0Pred.ball_const hTrans hrM
        (Delta0Pred.ball_const hTrans zfNat_two_mem
          ((Delta0Pred.pair_mem hTrans hNe 1 0 2).imp
            (Delta0Pred.pair_mem hTrans hNe 1 0 5))))
    have hFull : Delta0Pred M (fun ρ =>
        ∃ ξ ∈ γ, ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ ρ 0 = dom p ∧
          (∀ η ∈ ξ, ∀ q ∈ A, ZFSet.pair η q ∈ e → ρ 0 ≠ dom q) ∧
          (∀ z ∈ ρ 1, z ∈ p ∧ ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) ∧
          (∀ x ∈ r, ∀ y ∈ zfNat.{u} 2, ZFSet.pair x y ∈ p → ZFSet.pair x y ∈ ρ 1)) :=
      Delta0Pred.bex_const hTrans hγM
        (Delta0Pred.bex_const hTrans hAM
          ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).and
            ((Delta0Pred.isDom hTrans hNe 0 2).and
              ((Delta0Pred.ball hTrans 1
                (Delta0Pred.ball_const hTrans hAM
                  ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
                    (Delta0Pred.isDom hTrans hNe 0 4).not))).and hEqRestr))))
    refine hFull.toDefinable.of_iff fun ρ _ => ?_
    refine exists_congr fun ξ => and_congr_right fun _ =>
      exists_congr fun p => and_congr_right fun _ => and_congr_right fun _ => ?_
    refine and_congr eq_comm (and_congr (forall_congr' fun η => imp_congr_right fun _ =>
      forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ => ne_comm) ?_)
    constructor
    · rintro ⟨hf, hb⟩; ext z; rw [ZFSet.mem_sep]
      exact ⟨hf z, fun ⟨hzp, x, hxr, y, hy2, hz⟩ => hz ▸ hb x hxr y hy2 (hz ▸ hzp)⟩
    · intro heq; rw [heq]
      exact ⟨fun z hz => ZFSet.mem_sep.mp hz,
        fun x hxr y hy2 hxy => ZFSet.mem_sep.mpr ⟨hxy, x, hxr, y, hy2, rfl⟩⟩
  have hExUniq : ∀ d ∈ B, ∃! f, f ∈ M ∧ Q d f := by
    intro d hdB
    obtain ⟨p₀, hp₀A, hp₀d⟩ := hBdom d hdB
    obtain ⟨ξ₀, hξ₀γ, hξ₀p⟩ := heSurj.2 p₀ hp₀A
    let S : Set Ordinal.{u} := { α | ∃ ξ ∈ γ, α = ξ.rank ∧ dom (apply e ξ) = d }
    have hSne : S.Nonempty :=
      ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, by rw [apply_eq_of_mem heFn hξ₀p, hp₀d]⟩
    obtain ⟨ξ, hξγ, hξr, hξd⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hpA : apply e ξ ∈ A := apply_mem_codomain heSurj.1 hξγ
    have hξpair : ZFSet.pair ξ (apply e ξ) ∈ e := pair_apply_mem heFn (heDom ▸ hξγ)
    have hmin : ∀ η ∈ ξ, ∀ q ∈ A, ZFSet.pair η q ∈ e → dom q ≠ d := by
      intro η hη q _ hηq hqd
      have hηγ : η ∈ γ := hγOrd.isTransitive.mem_trans hη hξγ
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hηγ, rfl, by rw [apply_eq_of_mem heFn hηq, hqd]⟩
        (hξr ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨restr (apply e ξ),
      ⟨hRestrMem _ (hTrans hAM hpA), ξ, hξγ, apply e ξ, hpA, hξpair, hξd, hmin, rfl⟩,
      fun f' ⟨_, ξ', hξ'γ, p', hp'A, hξ'p, hp'd, hmin', hf'⟩ => ?_⟩
    have hξeq : ξ' = ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with
        hlt | heq | hgt
      · exact (hmin ξ' hlt p' hp'A hξ'p hp'd).elim
      · exact heq
      · exact (hmin' ξ hgt (apply e ξ) hpA hξpair hξd).elim
    subst hξeq
    have hpeq : p' = apply e ξ' := (apply_eq_of_mem heFn hξ'p).symm
    rw [hf', hpeq]
  -- Build `g` via `mkFuncIn_mem`.
  let Fval : ZFSet.{u} → ZFSet.{u} := fun d =>
    open Classical in if h : d ∈ B then Classical.choose (hExUniq d h) else ∅
  have hQeq : Definable2 M (fun d f => f = Fval d) := by
    have hB2 : Definable2 M (fun d f => (d ∈ B ∧ Q d f) ∨ (d ∉ B ∧ f = ∅)) :=
      (((Delta0Pred.mem_const hBM 0).toDefinable.and hQDef).or
        (((Delta0Pred.mem_const hBM 0).not.and (Delta0Pred.isEmpty hTrans hNe 1)).toDefinable))
    refine hB2.of_iff fun ρ hρ => ?_
    dsimp only [Fval]
    split_ifs with hd
    · simp only [hd, true_and, not_true_eq_false, false_and, or_false]
      have hspec := Classical.choose_spec (hExUniq (ρ 0) hd)
      exact ⟨fun hQ => hspec.2 (ρ 1) ⟨hρ 1, hQ⟩, fun heq => heq ▸ hspec.1.2⟩
    · simp [hd]
  have hFvalMem : ∀ d ∈ B, Fval d ∈ M := fun d hd => by
    dsimp only [Fval]; split_ifs
    exact (Classical.choose_spec (hExUniq d hd)).1.1
  obtain ⟨g, hgM, hgFn, hgdom, hgapp⟩ := mkFuncIn_mem hBM hFvalMem hQeq
  have hgSpec : ∀ d ∈ B, Q d (apply g d) := fun d hd => by
    rw [hgapp d hd]; dsimp only [Fval]; split_ifs
    exact (Classical.choose_spec (hExUniq d hd)).1.2
  have hgFunc : ZFSet.IsFunc B (twoFunsIn M r) g := by
    refine ⟨fun z hz => ?_, fun d hd => ?_⟩
    · obtain ⟨d, f, rfl⟩ := hgFn.1 z hz
      have hdB : d ∈ B := hgdom ▸ mem_dom.mpr ⟨f, hz⟩
      have hfeq : f = apply g d := (apply_eq_of_mem hgFn hz).symm
      obtain ⟨_, _, p, hpA, _, hpd, _, hfr⟩ := hgSpec d hdB
      obtain ⟨hpM, hpsub, hpFn, _⟩ := (mem_cohenPoset_P hκM).mp (hAsub hpA)
      refine ZFSet.pair_mem_prod.mpr ⟨hdB, (mem_twoFunsIn hrM).mpr ⟨hfeq ▸ hfr ▸ hRestrMem p hpM,
        ?_, ?_⟩⟩
      · intro w hw
        rw [hfeq, hfr] at hw
        obtain ⟨_, x, hxr, y, hy2, rfl⟩ := ZFSet.mem_sep.mp hw
        exact ZFSet.pair_mem_prod.mpr ⟨hxr, hy2⟩
      · intro x hxr
        have hxd : x ∈ dom p := hpd.symm ▸ hrsub d hdB hxr
        obtain ⟨y, hxy⟩ := mem_dom.mp hxd
        have hy2 : y ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hpsub hxy)).2
        refine ⟨y, hfeq ▸ hfr ▸ ZFSet.mem_sep.mpr ⟨hxy, x, hxr, y, hy2, rfl⟩, fun y' hy' => ?_⟩
        rw [hfeq, hfr] at hy'
        exact hpFn.2 x y' y (ZFSet.mem_sep.mp hy').1 hxy
    · obtain ⟨f, hf⟩ := mem_dom.mp (hgdom.symm ▸ hd)
      exact ⟨f, hf, fun f' hf' => hgFn.2 d f' f hf' hf⟩
  refine ⟨g, hgM, hgFunc, fun d hd => ?_⟩
  obtain ⟨_, _, p, hpA, _, hpd, _, hfr⟩ := hgSpec d hd
  exact ⟨p, hpA, hpd, hfr⟩

/-- **Cohen forcing has the countable chain condition (ccc) inside `M`.** -/
theorem cohenPoset_hasCCC {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasCCC M (cohenPoset M κ hκM) := by
  intro A hAM hAnti
  by_contra hAUnc
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨D, hDM, hD_iff, hDUnc⟩ := cohenPoset_doms_uncountable hκM hAM hAnti.1 hAUnc
  have hDFin : ∀ d ∈ D, IsFiniteIn M d := by
    intro d hd
    obtain ⟨p, hpA, rfl⟩ := (hD_iff d).mp hd
    exact ((mem_cohenPoset_P hκM).mp (hAnti.1 hpA)).2.2.2
  obtain ⟨B, hBM, hBsub, hBUnc, r, hrM, hBroot⟩ := delta_system_lemma hDM hDUnc hDFin
  have hBtwo : ∀ d ∈ B, ∃ d' ∈ B, d' ≠ d := by
    intro d hd
    by_contra hno
    push Not at hno
    have hBeq : B = {d} := by
      ext x; rw [ZFSet.mem_singleton]
      exact ⟨fun hx => hno x hx, fun h => h ▸ hd⟩
    exact hBUnc (hBeq ▸ isCountableIn_singleton (hTrans hBM hd))
  have hrsub : ∀ d ∈ B, r ⊆ d := by
    intro d hd
    obtain ⟨d', hd', hne⟩ := hBtwo d hd
    rw [← hBroot d hd d' hd' hne.symm]
    exact fun x hx => (ZFSet.mem_inter.mp hx).1
  have hrFin : IsFiniteIn M r := by
    rcases ZFSet.eq_empty_or_nonempty B with rfl | ⟨d, hd⟩
    · exact (hBUnc isCountableIn_empty).elim
    · exact isFiniteIn_of_subset hrM (hTrans hBM hd) (hrsub d hd) (hDFin d (hBsub hd))
  obtain ⟨γ, hγM, hγOrd, e, heM, heSurj⟩ := TransitiveModel.choice hAM
  obtain ⟨g, hgM, hgFunc, hgSpec⟩ := cohenPoset_restrict_map hκM hAM hAnti.1 hBM hrM hrsub
    (fun d hd => let ⟨p, hp, hpd⟩ := (hD_iff d).mp (hBsub hd); ⟨p, hp, hpd.symm⟩)
    hγM hγOrd heM heSurj
  -- `g : B → twoFunsIn M r` cannot be injective since `B` is uncountable and `twoFunsIn M r` is
  -- countable.
  have hnotInj : ¬ IsInjection B (twoFunsIn M r) g := fun hInj =>
    hBUnc (isCountableIn_of_hasInjectionIn hBM (twoFunsIn_mem hrM) ⟨g, hgM, hInj⟩
      (isCountableIn_twoFunsIn hrM hrFin))
  have hcoll : ∃ d₁ ∈ B, ∃ d₂ ∈ B, d₁ ≠ d₂ ∧ apply g d₁ = apply g d₂ := by
    by_contra hno
    push Not at hno
    apply hnotInj
    refine ⟨hgFunc, fun d₁ hd₁ d₂ hd₂ y _ h1 h2 => ?_⟩
    by_contra hne
    exact hno d₁ hd₁ d₂ hd₂ hne
      ((apply_eq_of_mem (isFunction_of_isFunc hgFunc) h1).trans
        (apply_eq_of_mem (isFunction_of_isFunc hgFunc) h2).symm)
  obtain ⟨d₁, hd₁B, d₂, hd₂B, hdne, hgeq⟩ := hcoll
  obtain ⟨p₁, hp₁A, hp₁d, hgp₁⟩ := hgSpec d₁ hd₁B
  obtain ⟨p₂, hp₂A, hp₂d, hgp₂⟩ := hgSpec d₂ hd₂B
  have hrestrEq :
      ZFSet.sep (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) p₁ =
      ZFSet.sep (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) p₂ := by
    rw [← hgp₁, ← hgp₂, hgeq]
  -- `p₁ ∪ p₂` is a common extension of `p₁` and `p₂` in `cohenPoset M κ hκM`!
  obtain ⟨hp₁M, hp₁sub, hp₁Fn, hp₁Fin⟩ := (mem_cohenPoset_P hκM).mp (hAnti.1 hp₁A)
  obtain ⟨hp₂M, hp₂sub, hp₂Fn, hp₂Fin⟩ := (mem_cohenPoset_P hκM).mp (hAnti.1 hp₂A)
  have hpne : p₁ ≠ p₂ := fun h => hdne (hp₁d.symm.trans ((h ▸ hp₂d)))
  have hqFn : IsFunction (p₁ ∪ p₂) := by
    refine ⟨fun z hz => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_union.mp hz with h | h
      · exact hp₁Fn.1 z h
      · exact hp₂Fn.1 z h
    · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_union.mp h2 with h2 | h2
      · exact hp₁Fn.2 x y₁ y₂ h1 h2
      · have hxr : x ∈ r := by
          rw [← hBroot d₁ hd₁B d₂ hd₂B hdne, ZFSet.mem_inter, ← hp₁d, ← hp₂d]
          exact ⟨mem_dom.mpr ⟨y₁, h1⟩, mem_dom.mpr ⟨y₂, h2⟩⟩
        have hy₁2 : y₁ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hp₁sub h1)).2
        have hm : ZFSet.pair x y₁ ∈
            ZFSet.sep (fun z => ∃ u ∈ r, ∃ v ∈ zfNat.{u} 2, z = ZFSet.pair u v) p₁ :=
          ZFSet.mem_sep.mpr ⟨h1, x, hxr, y₁, hy₁2, rfl⟩
        rw [hrestrEq, ZFSet.mem_sep] at hm
        exact hp₂Fn.2 x y₁ y₂ hm.1 h2
      · have hxr : x ∈ r := by
          rw [← hBroot d₁ hd₁B d₂ hd₂B hdne, ZFSet.mem_inter, ← hp₁d, ← hp₂d]
          exact ⟨mem_dom.mpr ⟨y₂, h2⟩, mem_dom.mpr ⟨y₁, h1⟩⟩
        have hy₁2 : y₁ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hp₂sub h1)).2
        have hm : ZFSet.pair x y₁ ∈
            ZFSet.sep (fun z => ∃ u ∈ r, ∃ v ∈ zfNat.{u} 2, z = ZFSet.pair u v) p₂ :=
          ZFSet.mem_sep.mpr ⟨h1, x, hxr, y₁, hy₁2, rfl⟩
        rw [← hrestrEq, ZFSet.mem_sep] at hm
        exact hp₁Fn.2 x y₁ y₂ hm.1 h2
      · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hdomU : dom (p₁ ∪ p₂) = dom p₁ ∪ dom p₂ := by
    ext x; simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun h1 => Or.inl ⟨y, h1⟩) (fun h2 => Or.inr ⟨y, h2⟩),
      fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
  have hqP : p₁ ∪ p₂ ∈ (cohenPoset M κ hκM).P := by
    rw [mem_cohenPoset_P hκM]
    exact ⟨TransitiveModel.union_mem hp₁M hp₂M,
      fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hp₁sub h) (fun h => hp₂sub h),
      hqFn, hdomU ▸ isFiniteIn_union (dom_mem hp₁M) (dom_mem hp₂M) hp₁Fin hp₂Fin⟩
  exact hAnti.2 p₁ hp₁A p₂ hp₂A hpne
    ⟨p₁ ∪ p₂, hqP,
      (cohenPoset_le_iff hκM).mpr ⟨hqP, hAnti.1 hp₁A, fun z hz => ZFSet.mem_union.mpr (Or.inl hz)⟩,
      (cohenPoset_le_iff hκM).mpr ⟨hqP, hAnti.1 hp₂A, fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩

/-! ### Cohen Reals and Failure of CH -/

omit [TransitiveModel M] in
/-- Given a finite set `d` in `M` and two indices `α, β`, there exists `n : ℕ` such that neither
`(α, n)` nor `(β, n)` lies in `d`. -/
private theorem exists_nat_notMem_pair_dom {d : ZFSet.{u}} (hfin : IsFiniteIn M d)
    (α β : ZFSet.{u}) :
    ∃ n : ℕ, ZFSet.pair α (zfNat.{u} n) ∉ d ∧ ZFSet.pair β (zfNat.{u} n) ∉ d := by
  obtain ⟨k, f, _, hfI, hfS⟩ := hfin
  open Classical in
  let bound : Fin k → ℕ := fun i =>
    if h : ∃ n : ℕ, apply f (zfNat.{u} i.val) = ZFSet.pair α (zfNat.{u} n) ∨
        apply f (zfNat.{u} i.val) = ZFSet.pair β (zfNat.{u} n) then
      Classical.choose h
    else 0
  let N := (Finset.univ.sup bound) + 1
  have hle : ∀ i : Fin k, bound i < N := fun i =>
    Nat.lt_succ_of_le (Finset.le_sup (f := bound) (Finset.mem_univ i))
  refine ⟨N, fun hα => ?_, fun hβ => ?_⟩
  · obtain ⟨x, hxk, hxp⟩ := hfS.2 _ hα
    have hxw : x ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive.mem_trans hxk (zfNat_mem_omega k)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxw
    have hik : i < k := zfNat_mem_iff.mp hxk
    have happ : apply f (zfNat.{u} i) = ZFSet.pair α (zfNat.{u} N) :=
      apply_eq_of_mem (isFunction_of_isFunc hfS.1) hxp
    have hex : ∃ n : ℕ, apply f (zfNat.{u} i) = ZFSet.pair α (zfNat.{u} n) ∨
        apply f (zfNat.{u} i) = ZFSet.pair β (zfNat.{u} n) := ⟨N, Or.inl happ⟩
    have hbd : bound ⟨i, hik⟩ = Classical.choose hex := by simp [bound, hex]
    rcases Classical.choose_spec hex with h1 | h2
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h1)).2
      have := hle ⟨i, hik⟩; omega
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h2)).2
      have := hle ⟨i, hik⟩; omega
  · obtain ⟨x, hxk, hxp⟩ := hfS.2 _ hβ
    have hxw : x ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive.mem_trans hxk (zfNat_mem_omega k)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxw
    have hik : i < k := zfNat_mem_iff.mp hxk
    have happ : apply f (zfNat.{u} i) = ZFSet.pair β (zfNat.{u} N) :=
      apply_eq_of_mem (isFunction_of_isFunc hfS.1) hxp
    have hex : ∃ n : ℕ, apply f (zfNat.{u} i) = ZFSet.pair α (zfNat.{u} n) ∨
        apply f (zfNat.{u} i) = ZFSet.pair β (zfNat.{u} n) := ⟨N, Or.inr happ⟩
    have hbd : bound ⟨i, hik⟩ = Classical.choose hex := by simp [bound, hex]
    rcases Classical.choose_spec hex with h1 | h2
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h1)).2
      have := hle ⟨i, hik⟩; omega
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h2)).2
      have := hle ⟨i, hik⟩; omega

/-- For distinct `α ≠ β ∈ κ`, the set of Cohen conditions distinguishing the `α`-th and `β`-th
Cohen reals is in `M` and dense in `cohenPoset M κ hκM`. -/
theorem cohenPoset_dense_diff {κ α β : ZFSet.{u}} (hκM : κ ∈ M)
    (hα : α ∈ κ) (hβ : β ∈ κ) (hne : α ≠ β) :
    let D := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ p) (cohenPoset M κ hκM).P
    D ∈ M ∧ (cohenPoset M κ hκM).IsDense D := by
  intro D
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hαM : α ∈ M := hTrans hκM hα
  have hβM : β ∈ M := hTrans hκM hβ
  have h0M : zfNat.{u} 0 ∈ M := hTrans zfNat_two_mem zfNat_zero_mem_two
  have h1M : zfNat.{u} 1 ∈ M := hTrans zfNat_two_mem zfNat_one_mem_two
  have hDM : D ∈ M := by
    have hP : Definable1 M (fun p => ∃ n ∈ ZFSet.omega,
        (∃ u ∈ M, u = ZFSet.pair α n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ p) ∧
        (∃ v ∈ M, v = ZFSet.pair β n ∧ ZFSet.pair v (zfNat.{u} 0) ∈ p)) :=
      (DefinablePred.bex_const hTrans TransitiveModel.omega_mem
        ((DefinablePred.ex
          (((Delta0Pred.isPair hTrans hNe 0 2 1).spec hαM).toDefinable.and
            ((Delta0Pred.pair_mem hTrans hNe 1 0 3).spec h1M).toDefinable)).and
          (DefinablePred.ex
            (((Delta0Pred.isPair hTrans hNe 0 2 1).spec hβM).toDefinable.and
              ((Delta0Pred.pair_mem hTrans hNe 1 0 3).spec h0M).toDefinable)))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun p => ∃ n ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ p ∧
        ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ p) := by
      refine hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun hn => ?_
      have hnM := hTrans TransitiveModel.omega_mem hn
      exact and_congr
        ⟨fun ⟨u, _, hu, hmem⟩ => hu ▸ hmem,
          fun hmem => ⟨_, TransitiveModel.pair_mem hαM hnM, rfl, hmem⟩⟩
        ⟨fun ⟨v, _, hv, hmem⟩ => hv ▸ hmem,
          fun hmem => ⟨_, TransitiveModel.pair_mem hβM hnM, rfl, hmem⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (cohenPoset M κ hκM).P_mem
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpsub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
  obtain ⟨n, hαn, hβn⟩ := exists_nat_notMem_pair_dom hpFin α β
  have hnw : zfNat.{u} n ∈ ZFSet.omega := zfNat_mem_omega n
  have hnM : zfNat.{u} n ∈ M := hTrans TransitiveModel.omega_mem hnw
  let u := ZFSet.pair α (zfNat.{u} n)
  let v := ZFSet.pair β (zfNat.{u} n)
  have huv : u ≠ v := fun h => hne (ZFSet.pair_inj.mp h).1
  have huM : u ∈ M := TransitiveModel.pair_mem hαM hnM
  have hvM : v ∈ M := TransitiveModel.pair_mem hβM hnM
  let q := insert (ZFSet.pair u (zfNat.{u} 1)) (insert (ZFSet.pair v (zfNat.{u} 0)) p)
  have hqM : q ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem huM h1M)
    (TransitiveModel.insert_mem (TransitiveModel.pair_mem hvM h0M) hpM)
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
      · exact ⟨u, zfNat.{u} 1, rfl⟩
      · rcases ZFSet.mem_insert_iff.mp h' with rfl | h''
        · exact ⟨v, zfNat.{u} 0, rfl⟩
        · exact hpFn.1 z h''
    · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
        · exact (ZFSet.pair_inj.mp h2).2.symm
        · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · exact (huv (ZFSet.pair_inj.mp h2).1).elim
          · exact (hαn (mem_dom.mpr ⟨b₂, h2⟩)).elim
      · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
          rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · exact (huv (ZFSet.pair_inj.mp h2).1.symm).elim
          · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
            · exact (ZFSet.pair_inj.mp h2).2.symm
            · exact (hβn (mem_dom.mpr ⟨b₂, h2⟩)).elim
        · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
            exact (hαn (mem_dom.mpr ⟨b₁, h1⟩)).elim
          · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
              exact (hβn (mem_dom.mpr ⟨b₁, h1⟩)).elim
            · exact hpFn.2 a b₁ b₂ h1 h2
  have hdomq : dom q = insert u (insert v (dom p)) := by
    ext x; simp only [mem_dom, q, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    constructor
    · rintro ⟨y, ⟨rfl, _⟩ | ⟨rfl, _⟩ | hp⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr ⟨y, hp⟩)
    · rintro (rfl | rfl | ⟨y, hp⟩)
      · exact ⟨zfNat.{u} 1, Or.inl ⟨rfl, rfl⟩⟩
      · exact ⟨zfNat.{u} 0, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩
      · exact ⟨y, Or.inr (Or.inr hp)⟩
  have hqP : q ∈ (cohenPoset M κ hκM).P := by
    rw [mem_cohenPoset_P hκM]
    refine ⟨hqM, fun z hz => ?_, hqFn, hdomq ▸ isFiniteIn_insert huM
      (TransitiveModel.insert_mem hvM (dom_mem hpM)) (isFiniteIn_insert hvM (dom_mem hpM) hpFin)⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hnw⟩, zfNat_one_mem_two⟩
    · rcases ZFSet.mem_insert_iff.mp h' with rfl | h''
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hnw⟩, zfNat_zero_mem_two⟩
      · exact hpsub h''
  have hqD : q ∈ D := ZFSet.mem_sep.mpr ⟨hqP, zfNat.{u} n, hnw, ZFSet.mem_insert _ _,
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩
  have hpq : p ⊆ q := fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)
  exact ⟨q, hqD, (cohenPoset_le_iff hκM).mpr ⟨hqP, hpP, hpq⟩⟩

/-- **Cohen's Theorem (`¬ CH` in a generic extension):** forcing with `Add(ω, ω₂^M)` over a
countable transitive model `M` produces a generic extension `M[G]` in which `CH` fails. -/
theorem cohenPoset_not_CH (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    ¬ CHIn (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let κ := aleph2In M.carrier
  let poset := cohenPoset M.carrier κ aleph2In_mem
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem aleph2In_mem
  have h1MG : zfNat.{u} 1 ∈ MG := hTransMG hWMG (zfNat_mem_omega 1)
  -- `F = ⋃₀ G ∈ MG` is a partial function `(κ × ω) ⇀ 2`.
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      rw [mem_genericSet hG.subset] at hpG
      exact ((mem_cohenPoset_P aleph2In_mem).mp (hG.subset hpG)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2'⟩ := ZFSet.mem_sUnion.mp h2
      rw [mem_genericSet hG.subset] at hp₁G hp₂G
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁G hp₂G
      have hrsub1 := ((cohenPoset_le_iff aleph2In_mem).mp hr1).2.2
      have hrsub2 := ((cohenPoset_le_iff aleph2In_mem).mp hr2).2.2
      have hrFn := ((mem_cohenPoset_P aleph2In_mem).mp (hG.subset hrG)).2.2.1
      exact hrFn.2 a b₁ b₂ (hrsub1 h1') (hrsub2 h2')
  -- Build the map `α ↦ { n ∈ ω | ((α, n), 1) ∈ F }` from `κ` into `powersetIn MG ω`.
  let realOf : ZFSet.{u} → ZFSet.{u} := fun α =>
    ZFSet.sep (fun n => ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F) ZFSet.omega
  have hRealMem : ∀ α ∈ κ, realOf α ∈ MG := by
    intro α hα
    have hαMG := hTransMG hκMG hα
    have hP : Definable1 MG (fun n => ∃ u ∈ MG, u = ZFSet.pair α n ∧
        ZFSet.pair u (zfNat.{u} 1) ∈ F) :=
      (DefinablePred.ex
        (((Delta0Pred.isPair hTransMG hNeMG 0 2 1).spec hαMG).toDefinable.and
          ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 MG (fun n => ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F) := by
      refine hP.of_iff fun ρ hρ => ?_
      exact ⟨fun ⟨u, _, hu, hm⟩ => by simpa [hu] using hm,
        fun hm => ⟨_, TransitiveModel.pair_mem hαMG (hρ 0), rfl, hm⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hWMG
  have hRealDef : Definable2 MG (fun α a => a = realOf α) := by
    have h1 : DefinablePred MG (fun ρ =>
        (∀ n ∈ ρ 1, n ∈ ZFSet.omega ∧
          ∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) ∧
        (∀ n ∈ ZFSet.omega,
          (∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) → n ∈ ρ 1)) :=
      ((DefinablePred.ball hTransMG 1
        ((Delta0Pred.mem_const hWMG 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.isPair hTransMG hNeMG 2 1 0).toDefinable.and
              ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)))).and
      (DefinablePred.ball_const hTransMG hWMG
        ((DefinablePred.ex
          ((Delta0Pred.isPair hTransMG hNeMG 2 1 0).toDefinable.and
            ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)).imp
          (Delta0Pred.mem hNeMG 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine h1.of_iff fun ρ hρ => ?_
    have hex_iff : ∀ n ∈ ZFSet.omega,
        (∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) ↔
        ZFSet.pair (ZFSet.pair (ρ 0) n) (zfNat.{u} 1) ∈ F := fun n hn =>
      ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
        fun hm => ⟨_, TransitiveModel.pair_mem (hρ 0) (hTransMG hWMG hn), rfl, hm⟩⟩
    constructor
    · rintro ⟨hf, hb⟩; ext n; rw [ZFSet.mem_sep]
      exact ⟨fun hn => let ⟨hw, hu⟩ := hf n hn; ⟨hw, (hex_iff n hw).mp hu⟩,
        fun ⟨hw, hm⟩ => hb n hw ((hex_iff n hw).mpr hm)⟩
    · intro heq; rw [heq]
      exact ⟨fun n hn => let ⟨hw, hm⟩ := ZFSet.mem_sep.mp hn; ⟨hw, (hex_iff n hw).mpr hm⟩,
        fun n hw hu => ZFSet.mem_sep.mpr ⟨hw, (hex_iff n hw).mp hu⟩⟩
  obtain ⟨h, hhMG, hhFn, hhdom, hhapp⟩ := mkFuncIn_mem hκMG hRealMem hRealDef
  -- Show `h : κ ↪ powersetIn MG ω` is injective using `cohenPoset_dense_diff`.
  have hinj : HasInjectionIn MG κ (TransitiveModel.powersetIn MG ZFSet.omega) := by
    refine ⟨h, hhMG, ⟨fun z hz => ?_, fun α hα => ?_⟩, fun α hα β hβ a _ h1 h2 => ?_⟩
    · obtain ⟨α, a, rfl⟩ := hhFn.1 z hz
      have hακ : α ∈ κ := hhdom ▸ mem_dom.mpr ⟨a, hz⟩
      have ha : a = realOf α := (apply_eq_of_mem hhFn hz).symm.trans (hhapp α hακ)
      exact ZFSet.pair_mem_prod.mpr ⟨hακ,
        (TransitiveModel.mem_powersetIn hWMG).mpr ⟨ha ▸ hRealMem α hακ, ha ▸ ZFSet.sep_subset⟩⟩
    · obtain ⟨a, ha⟩ := mem_dom.mp (hhdom.symm ▸ hα)
      exact ⟨a, ha, fun a' ha' => hhFn.2 α a' a ha' ha⟩
    · by_contra hne
      have ha1 : a = realOf α := (apply_eq_of_mem hhFn h1).symm.trans (hhapp α hα)
      have ha2 : a = realOf β := (apply_eq_of_mem hhFn h2).symm.trans (hhapp β hβ)
      have hrealEq : realOf α = realOf β := ha1.symm.trans ha2
      obtain ⟨hDM, hDdense⟩ := cohenPoset_dense_diff (M := M.carrier) aleph2In_mem hα hβ hne
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDdense
      obtain ⟨_, n, hnw, h1p, h0p⟩ := ZFSet.mem_sep.mp hpD
      have h1F : ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h1p⟩
      have h0F : ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h0p⟩
      have hnα : n ∈ realOf α := ZFSet.mem_sep.mpr ⟨hnw, h1F⟩
      rw [hrealEq] at hnα
      have h1Fβ : ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 1) ∈ F := (ZFSet.mem_sep.mp hnα).2
      exact zfNat_zero_ne_one (hFFn.2 (ZFSet.pair β n) (zfNat.{u} 0) (zfNat.{u} 1) h0F h1Fβ)
  -- CCC preserves `ω₁` and `ω₂`, so `CHIn MG` would give `ω₂^{M[G]} ↪ ω₁^{M[G]}`, contradiction!
  intro hCH
  have hccc := cohenPoset_hasCCC (M := M.carrier) (aleph2In_mem (M := M.carrier))
  have h1eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have h2eq : aleph2In MG = κ := ccc_aleph2In_eq M poset hccc hG
  have hinj2 : HasInjectionIn MG (aleph2In MG) (aleph1In MG) :=
    hasInjectionIn_trans (aleph2In_mem (M := MG))
      (TransitiveModel.powersetIn_mem hWMG) (aleph1In_mem (M := MG)) (h2eq ▸ hinj) hCH
  exact not_hasInjectionIn_aleph2In_aleph1In (M := MG) hinj2

/-- Every countable transitive model of ZFC has a generic extension in which `CH` fails. -/
theorem exists_extension_not_CH (M : CTM.{u}) :
    ∃ (poset : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric poset G),
      ¬ CHIn (M.extend poset hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, _⟩ := exists_generic M poset poset.one_mem_P
  exact ⟨poset, G, hG, cohenPoset_not_CH M hG⟩

/-- There exists a countable transitive model of ZFC in which the Continuum Hypothesis fails. -/
theorem exists_ctm_not_CH : ∃ M : CTM.{u}, ¬ CHIn M.carrier := by
  obtain ⟨M₀⟩ := exists_ctm.{u}
  obtain ⟨poset, G, hG, hnotCH⟩ := exists_extension_not_CH M₀
  exact ⟨M₀.extend poset hG, hnotCH⟩

end TopologyByExample.Forcing

end

end _Consolidated_006

-- Source: TopologyByExample.Forcing.Examples.Collapse
section _Consolidated_007

/-!
# Collapse Forcing and the Consistency of `CH`

This file formalizes the `σ`-closed forcing poset `Col(ω₁, P(ω))` inside any transitive model `M`
of ZFC as the forcing poset of countable partial functions `ω₁^M ⇀ P^M(ω)` ordered by reverse
inclusion (`p ≤ q ↔ q ⊆ p`):

* `collapsePoset M`: the collapse forcing poset in `M`.
* `collapsePoset_isSigmaClosed`: `collapsePoset M` is `σ`-closed in `M`.
* `collapsePoset_CH`: for any countable transitive model `M` and `M`-generic filter `G` on
  `collapsePoset M.carrier`, `CHIn (M.extend (collapsePoset M.carrier) hG).carrier`.
* `exists_extension_CH`: every CTM has a generic extension satisfying `CH`.
* `exists_ctm_CH`: there exists a countable transitive model of ZFC satisfying `CH`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### The Collapse Forcing Poset -/

/-- The `σ`-closed forcing poset of countable partial functions `ω₁^M ⇀ P^M(ω)`, ordered by
reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def collapsePoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
      ∃ q ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega))
      (cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega)))
  one := ∅
  P_mem := cntPartialFunsIn_mem aleph1In_mem
    (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM : cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) ∈ M :=
      cntPartialFunsIn_mem aleph1In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
        ∃ q ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM
        (Delta0Pred.bex_const hTrans hPM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_cntPartialFunsIn aleph1In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
    rw [hdom0]
    exact isCountableIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, q'', _, r', hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈
        cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
      rw [mem_cntPartialFunsIn aleph1In_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact isCountableIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_collapsePoset_P {p : ZFSet.{u}} :
    p ∈ (collapsePoset M).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) ∧
        IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn aleph1In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)

theorem collapsePoset_le_iff {p q : ZFSet.{u}} :
    (collapsePoset M).Le p q ↔
      p ∈ (collapsePoset M).P ∧ q ∈ (collapsePoset M).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (collapsePoset M).le ↔ _
  dsimp only [collapsePoset]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, p', _, q', _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩
    exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-! ### `collapsePoset M` is `σ`-Closed -/

/-- `collapsePoset M` is `σ`-closed in `M`: the union of any descending `ω`-sequence of countable
partial functions is a countable partial function extending all of them. -/
theorem collapsePoset_isSigmaClosed : IsSigmaClosed M (collapsePoset M) := by
  intro s hsM hsFunc hdesc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsFn := isFunction_of_isFunc hsFunc
  have hsDom := dom_eq_of_isFunc hsFunc
  have hmono : ∀ m n : ℕ, n ≤ m → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m
    induction m with
    | zero =>
      intro n hn
      have : n = 0 := by omega
      subst this; exact fun _ h => h
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · have hstep := (collapsePoset_le_iff.mp (hdesc m)).2.2
        exact fun x hx => hstep (ih n (Nat.lt_succ_iff.mp hlt) hx)
  let q := ZFSet.sUnion (ran s)
  have hqM : q ∈ M := TransitiveModel.sUnion_mem (ran_mem hsM)
  have hranP : ∀ p ∈ ran s, p ∈ (collapsePoset M).P := by
    intro p hp
    obtain ⟨w, hwp⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hsFunc.1 hwp)).2
  have hqsub : q ⊆ ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
    intro z hz
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact (mem_collapsePoset_P.mp (hranP p hp)).2.1 hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
      exact (mem_collapsePoset_P.mp (hranP p hp)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨w₁, hw₁⟩ := mem_ran.mp hp₁
      obtain ⟨w₂, hw₂⟩ := mem_ran.mp hp₂
      have hw₁w : w₁ ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p₁, hw₁⟩
      have hw₂w : w₂ ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p₂, hw₂⟩
      obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hw₁w
      obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hw₂w
      have hp₁eq : p₁ = apply s (zfNat.{u} n₁) := (apply_eq_of_mem hsFn hw₁).symm
      have hp₂eq : p₂ = apply s (zfNat.{u} n₂) := (apply_eq_of_mem hsFn hw₂).symm
      let m := max n₁ n₂
      have h1m : ZFSet.pair a b₁ ∈ apply s (zfNat.{u} m) :=
        hmono m n₁ (Nat.le_max_left n₁ n₂) (hp₁eq ▸ h1')
      have h2m : ZFSet.pair a b₂ ∈ apply s (zfNat.{u} m) :=
        hmono m n₂ (Nat.le_max_right n₁ n₂) (hp₂eq ▸ h2')
      have hmP : apply s (zfNat.{u} m) ∈ (collapsePoset M).P :=
        apply_mem_codomain hsFunc (zfNat_mem_omega m)
      exact (mem_collapsePoset_P.mp hmP).2.2.1.2 a b₁ b₂ h1m h2m
  -- `dom q = ⋃_{n ∈ ω} dom (s(n))` is a countable union of countable sets in `M`!
  have hDomStepDef : Definable2 M (fun n d =>
      ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) :=
    (Delta0Pred.bex_const hTrans (ran_mem hsM)
      ((Delta0Pred.pair_mem_const hTrans hNe hsM 1 0).and
        (Delta0Pred.isDom hTrans hNe 0 2))).toDefinable
  have hDomFuncDef : Definable2 M (fun n d =>
      (n ∈ ZFSet.omega ∧ d = dom (apply s n)) ∨ (n ∉ ZFSet.omega ∧ d = ∅)) := by
    have hD : Definable2 M (fun n d =>
        (n ∈ ZFSet.omega ∧ ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) ∨
        (n ∉ ZFSet.omega ∧ d = ∅)) :=
      ((Delta0Pred.mem_const hW 0).toDefinable.and hDomStepDef).or
        (((Delta0Pred.mem_const hW 0).not.and (Delta0Pred.isEmpty hTrans hNe 1)).toDefinable)
    refine hD.of_iff fun ρ _ => or_congr (and_congr_right fun hn => ?_) Iff.rfl
    constructor
    · rintro ⟨p, _, hnp, hdeq⟩; rw [hdeq, apply_eq_of_mem hsFn hnp]
    · intro hd
      have hpair := pair_apply_mem hsFn (hsDom ▸ hn)
      exact ⟨apply s (ρ 0), mem_ran.mpr ⟨ρ 0, hpair⟩, hpair, hd⟩
  let domAt : ZFSet.{u} → ZFSet.{u} := fun n =>
    open Classical in if n ∈ ZFSet.omega then dom (apply s n) else ∅
  have hDomAtDef : Definable2 M (fun n d => d = domAt n) := by
    refine hDomFuncDef.of_iff fun ρ _ => ?_
    dsimp only [domAt]
    split_ifs with hn
    · simp [hn]
    · simp [hn]
  have hDomAtMem : ∀ n ∈ ZFSet.omega, domAt n ∈ M := fun n hn => by
    dsimp only [domAt]; split_ifs
    exact dom_mem (apply_mem hsM (hTrans hW hn))
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hW hDomAtMem hDomAtDef
  have hdomq : dom q = ZFSet.sUnion (ran F) := by
    ext x
    rw [mem_dom, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hxy⟩
      obtain ⟨p, hp, hxyp⟩ := ZFSet.mem_sUnion.mp hxy
      obtain ⟨n, hnp⟩ := mem_ran.mp hp
      have hnw : n ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p, hnp⟩
      have hpeq : p = apply s n := (apply_eq_of_mem hsFn hnp).symm
      refine ⟨apply F n, mem_ran.mpr ⟨n, pair_apply_mem hFFn (hFdom ▸ hnw)⟩, ?_⟩
      rw [hFapp n hnw]
      dsimp only [domAt]; split_ifs
      exact mem_dom.mpr ⟨y, hpeq ▸ hxyp⟩
    · rintro ⟨d, hdran, hxd⟩
      obtain ⟨n, hnd⟩ := mem_ran.mp hdran
      have hnw : n ∈ ZFSet.omega := hFdom ▸ mem_dom.mpr ⟨d, hnd⟩
      have hdeq : d = dom (apply s n) := by
        have := (apply_eq_of_mem hFFn hnd).symm.trans (hFapp n hnw)
        dsimp only [domAt] at this; split_ifs at this
        exact this
      obtain ⟨y, hxy⟩ := mem_dom.mp (hdeq ▸ hxd)
      exact ⟨y, ZFSet.mem_sUnion.mpr ⟨apply s n,
        mem_ran.mpr ⟨n, pair_apply_mem hsFn (hsDom ▸ hnw)⟩, hxy⟩⟩
  have hdomCnt : IsCountableIn M (dom q) := by
    rw [hdomq]
    refine hasInjectionIn_sUnion_of_indexed_countable hW hasInjectionIn_omega_prod_omega
      hFM hFFn hFdom fun n hn => ?_
    rw [hFapp n hn]
    dsimp only [domAt]; split_ifs
    exact (mem_collapsePoset_P.mp (apply_mem_codomain hsFunc hn)).2.2.2
  have hqP : q ∈ (collapsePoset M).P := mem_collapsePoset_P.mpr ⟨hqM, hqsub, hqFn, hdomCnt⟩
  refine ⟨q, hqP, fun n => collapsePoset_le_iff.mpr
    ⟨hqP, apply_mem_codomain hsFunc (zfNat_mem_omega n), fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨apply s (zfNat.{u} n),
        mem_ran.mpr ⟨zfNat.{u} n, pair_apply_mem hsFn (hsDom ▸ zfNat_mem_omega n)⟩, hz⟩⟩⟩

/-! ### Density and `CH` in the Generic Extension -/

/-- For every `x ∈ P^M(ω)`, the set of conditions in `collapsePoset M` having `x` in their range
is in `M` and dense in `collapsePoset M`. -/
private theorem collapsePoset_dense_surj {x : ZFSet.{u}}
    (hx : x ∈ TransitiveModel.powersetIn M ZFSet.omega) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α x ∈ p) (collapsePoset M).P
    D ∈ M ∧ (collapsePoset M).IsDense D := by
  intro D
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPowM := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have hxM : x ∈ M := hTrans hPowM hx
  have hDM : D ∈ M := by
    have hP : Definable1 M (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α x ∈ p) :=
      (Delta0Pred.bex_const hTrans aleph1In_mem
        ((Delta0Pred.pair_mem hTrans hNe 1 0 2).spec hxM)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (collapsePoset M).P_mem
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpsub, hpFn, hpCnt⟩ := mem_collapsePoset_P.mp hpP
  -- Since `dom p` is countable and `ω₁^M` is uncountable, pick `α ∈ ω₁^M \ dom p`.
  have hex : ∃ α ∈ aleph1In M, α ∉ dom p := by
    by_contra hno
    push Not at hno
    exact not_isCountableIn_aleph1In
      (isCountableIn_of_hasInjectionIn aleph1In_mem (dom_mem hpM)
        (hasInjectionIn_of_subset aleph1In_mem hno) hpCnt)
  obtain ⟨α, hα1, hαdom⟩ := hex
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let q := insert (ZFSet.pair α x) p
  have hqM : q ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hαM hxM) hpM
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
      · exact ⟨α, x, rfl⟩
      · exact hpFn.1 z h'
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
        exact (hαdom (mem_dom.mpr ⟨b₂, h2'⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
        exact (hαdom (mem_dom.mpr ⟨b₁, h1'⟩)).elim
      · exact hpFn.2 a b₁ b₂ h1' h2'
  have hdomq : dom q = insert α (dom p) := by
    ext z; simp only [mem_dom, q, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun ⟨h1, _⟩ => Or.inl h1) (fun hp => Or.inr ⟨y, hp⟩),
      fun h => h.elim (fun h1 => ⟨x, Or.inl ⟨h1, rfl⟩⟩) (fun ⟨y, hp⟩ => ⟨y, Or.inr hp⟩)⟩
  have hqP : q ∈ (collapsePoset M).P := by
    rw [mem_collapsePoset_P]
    refine ⟨hqM, fun z hz => ?_, hqFn, hdomq ▸ isCountableIn_insert hαM (dom_mem hpM) hpCnt⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨hα1, hx⟩
    · exact hpsub h'
  have hqD : q ∈ D := ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _⟩
  exact ⟨q, hqD, collapsePoset_le_iff.mpr ⟨hqP, hpP, fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩

/-- **Consistency of `CH` via `σ`-closed collapse forcing:** forcing with `collapsePoset M.carrier`
over any countable transitive model `M` produces a generic extension `M[G]` satisfying `CH`. -/
theorem collapsePoset_CH (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (collapsePoset M.carrier) G) :
    CHIn (M.extend (collapsePoset M.carrier) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := collapsePoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hclosed : IsSigmaClosed M.carrier poset := collapsePoset_isSigmaClosed
  have hPowEq : TransitiveModel.powersetIn MG ZFSet.omega =
      TransitiveModel.powersetIn M.carrier ZFSet.omega :=
    sigmaClosed_powersetIn_omega_eq M poset hclosed hG
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    sigmaClosed_aleph1In_eq M poset hclosed hG
  -- `F = ⋃₀ G ∈ MG` is a partial function `ω₁^{M[G]} ⇀ P^{M[G]}(ω)` surjective onto `P^{M[G]}(ω)`.
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFsub : F ⊆ ZFSet.prod (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) := by
    rw [h1Eq, hPowEq]
    intro z hz
    obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
    rw [mem_genericSet hG.subset] at hpG
    exact (mem_collapsePoset_P.mp (hG.subset hpG)).2.1 hzp
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      rw [mem_genericSet hG.subset] at hpG
      exact (mem_collapsePoset_P.mp (hG.subset hpG)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2'⟩ := ZFSet.mem_sUnion.mp h2
      rw [mem_genericSet hG.subset] at hp₁G hp₂G
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁G hp₂G
      have hrsub1 := (collapsePoset_le_iff.mp hr1).2.2
      have hrsub2 := (collapsePoset_le_iff.mp hr2).2.2
      have hrFn := (mem_collapsePoset_P.mp (hG.subset hrG)).2.2.1
      exact hrFn.2 a b₁ b₂ (hrsub1 h1') (hrsub2 h2')
  -- Extend `F` by mapping every `α ∈ ω₁^{M[G]} \ dom F` to `∅ ∈ P^{M[G]}(ω)`.
  have h0MG : (∅ : ZFSet.{u}) ∈ MG := TransitiveModel.empty_mem MG
  have h0Pow : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn MG ZFSet.omega :=
    (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
      ⟨h0MG, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  let domF := dom F
  have hdomFMG : domF ∈ MG := dom_mem hFMG
  let pad := ZFSet.sep (fun pr => ∃ α ∈ aleph1In MG, α ∉ domF ∧ pr = ZFSet.pair α ∅)
    (ZFSet.prod (aleph1In MG) {∅})
  have hpadMG : pad ∈ MG := by
    have hP : Definable1 MG (fun pr => ∃ α ∈ aleph1In MG, α ∉ domF ∧ pr = ZFSet.pair α ∅) :=
      (Delta0Pred.bex_const hTransMG (aleph1In_mem (M := MG))
        ((Delta0Pred.mem_const hdomFMG 0).not.and
          ((Delta0Pred.isPair hTransMG hNeMG 1 0 2).spec h0MG))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP
      (TransitiveModel.prod_mem (aleph1In_mem (M := MG)) (TransitiveModel.singleton_mem h0MG))
  let g := F ∪ pad
  have hgMG : g ∈ MG := TransitiveModel.union_mem hFMG hpadMG
  have hgFunc : ZFSet.IsFunc (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) g := by
    refine ⟨fun z hz => ?_, fun α hα => ?_⟩
    · rcases ZFSet.mem_union.mp hz with hF | hpad
      · exact hFsub hF
      · obtain ⟨_, α, hα1, _, rfl⟩ := ZFSet.mem_sep.mp hpad
        exact ZFSet.pair_mem_prod.mpr ⟨hα1, h0Pow⟩
    · by_cases hαF : α ∈ domF
      · obtain ⟨y, hαy⟩ := mem_dom.mp hαF
        refine ⟨y, ZFSet.mem_union.mpr (Or.inl hαy), fun y' hy' => ?_⟩
        rcases ZFSet.mem_union.mp hy' with h1 | h2
        · exact hFFn.2 α y' y h1 hαy
        · obtain ⟨_, α', _, hα'n, heq⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp heq
          exact (hα'n hαF).elim
      · refine ⟨∅, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.mem_singleton.mpr rfl⟩, α, hα, hαF, rfl⟩)),
          fun y' hy' => ?_⟩
        rcases ZFSet.mem_union.mp hy' with h1 | h2
        · exact (hαF (mem_dom.mpr ⟨y', h1⟩)).elim
        · obtain ⟨_, α', _, _, heq⟩ := ZFSet.mem_sep.mp h2
          exact (ZFSet.pair_inj.mp heq).2
  have hgSurj : HasSurjectionIn MG (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) := by
    refine ⟨g, hgMG, hgFunc, fun x hx => ?_⟩
    have hxM : x ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega := hPowEq ▸ hx
    obtain ⟨hDM, hDdense⟩ := collapsePoset_dense_surj (M := M.carrier) hxM
    obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDdense
    obtain ⟨_, α, hα1, hαxp⟩ := ZFSet.mem_sep.mp hpD
    have hαxF : ZFSet.pair α x ∈ F :=
      ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, hαxp⟩
    exact ⟨α, h1Eq ▸ hα1, ZFSet.mem_union.mpr (Or.inl hαxF)⟩
  exact (chIn_iff_hasSurjectionIn (M := MG)).mpr hgSurj

/-- Every countable transitive model of ZFC has a generic extension in which `CH` holds. -/
theorem exists_extension_CH (M : CTM.{u}) :
    ∃ (poset : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric poset G),
      CHIn (M.extend poset hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := collapsePoset M.carrier
  obtain ⟨G, hG, _⟩ := exists_generic M poset poset.one_mem_P
  exact ⟨poset, G, hG, collapsePoset_CH M hG⟩

/-- There exists a countable transitive model of ZFC in which the Continuum Hypothesis holds. -/
theorem exists_ctm_CH : ∃ M : CTM.{u}, CHIn M.carrier := by
  obtain ⟨M₀⟩ := exists_ctm.{u}
  obtain ⟨poset, G, hG, hCH⟩ := exists_extension_CH M₀
  exact ⟨M₀.extend poset hG, hCH⟩

end TopologyByExample.Forcing

end

end _Consolidated_007
