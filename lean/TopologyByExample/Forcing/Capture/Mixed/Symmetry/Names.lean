/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.BookName
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.IterFormula
import TopologyByExample.Forcing.Capture.Mixed.Targets.Check

/-!
# Canonical forcing names and parameter-free table characterizations

Helpers for obtaining single `R`-names via `maximal_principle` over
`R = symPrep M.carrier κ hκ`:

1. `canonicalName P`: an `R`-name evaluating to `genericSet P G`.
2. `oddBijGraph κ`: the graph of `α ↦ oddIdx α` on `κ`, complementing `evenBijGraph κ`.
3. `PureDelta0`/`PureFormula` characterizations (with ground checked constants `κ`, `eBG`,
   `oBG`, and `G_name`) for:
   - the pulled-back anchor family `B_even`,
   - the horizontal order table `E_table`, and
   - the pattern order table `T_table`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel PureDelta0 CapturePatterns CaptureHorizontal
open CaptureStages CaptureIteration CaptureIteration.Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}

/-! ### Canonical name for the generic filter -/

/-- Canonical `P`-name whose interpretation under any filter `G ⊆ P.P` is `genericSet P G`. -/
def canonicalName (P : ForcingPoset V) : ZFSet.{u} :=
  ZFSet.pairSep (fun c p ↦ c = check P.one p) (ZFSet.range fun p : P.P ↦ check P.one p.val) P.P

/-- `canonicalName P` belongs to `V`. -/
theorem canonicalName_mem (P : ForcingPoset V) : canonicalName P ∈ V := by
  have hck : Definable2 V (fun p c ↦ c = check P.one p) := by
    obtain ⟨φ, hφ⟩ := CaptureMarks.checked_any.{u}
    have h1m : P.one ∈ V := P.one_mem
    refine ⟨φ.reindex (fun | 0 => 2 | 1 => 1 | _ => 0),
      fun _ ↦ P.one, fun _ ↦ h1m, fun ρ hρ ↦ ?_⟩
    rw [realize_reindex]
    let η : ℕ → ZFSet.{u} := fun | 0 => ρ 1 | 1 => P.one | _ => ρ 0
    have hcomp : interleave ρ (fun _ ↦ P.one) ∘ (fun | 0 => 2 | 1 => 1 | _ => 0) = η := by
      funext i; rcases i with _ | _ | _ | i <;> simp [interleave, η]
    rw [hcomp]
    exact (hφ V η (fun i ↦ by rcases i with _ | _ | i <;> [exact hρ 1; exact h1m; exact hρ 0])).symm
  obtain ⟨R, hRm, hRiff⟩ := replacement_of_definable hck P.P_mem fun p hp ↦
    ⟨check P.one p, ⟨check_mem P.one_mem (TransitiveModel.trans P.P_mem hp), rfl⟩, fun _ h ↦ h.2⟩
  have hReq : ZFSet.range (fun p : P.P ↦ check P.one p.val) = R := by
    ext c; rw [ZFSet.mem_range, hRiff]
    exact ⟨fun ⟨⟨p, hp⟩, he⟩ ↦ ⟨he ▸ check_mem P.one_mem (TransitiveModel.trans P.P_mem hp),
        p, hp, he.symm⟩,
      fun ⟨_, p, hp, he⟩ ↦ ⟨⟨p, hp⟩, he.symm⟩⟩
  unfold canonicalName
  rw [hReq]
  exact pairSep_mem
    ((hck.reindex (fun | 0 => 1 | 1 => 0 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl) hRm P.P_mem

/-- `canonicalName P` is a `P`-name. -/
theorem canonicalName_isName (P : ForcingPoset V) : IsName P.P (canonicalName P) :=
  isName_iff.mpr fun _ hz ↦ by
    obtain ⟨c, -, p, hp, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨check P.one p, p, rfl, hp, isName_check P.one_mem_P p⟩

/-- `canonicalName P` evaluates to `genericSet P G`. -/
theorem val_canonicalName {P : ForcingPoset V} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) : val G (canonicalName P) = genericSet P G := by
  ext x
  rw [mem_val, mem_genericSet hG.subset]
  constructor
  · rintro ⟨c, p, hcp, hpG, rfl⟩
    obtain ⟨-, -, rfl⟩ := Filling.pair_mem_pairSep.mp hcp
    rwa [val_check hG.one_mem p]
  · intro hxG
    have hxP := hG.subset hxG
    exact ⟨check P.one x, x, Filling.pair_mem_pairSep.mpr
      ⟨ZFSet.mem_range.mpr ⟨⟨x, hxP⟩, rfl⟩, hxP, rfl⟩, hxG, val_check hG.one_mem x⟩

/-! ### Odd index bijection graph -/

/-- The graph of `α ↦ oddIdx α` on `κ`. -/
def oddBijGraph (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun α y ↦ y = oddIdx α) κ (oddSet κ)

/-- `oddBijGraph κ` belongs to `V` whenever `κ ∈ V`. -/
theorem oddBijGraph_mem {κ : ZFSet.{u}} (hκ : κ ∈ V) : oddBijGraph κ ∈ V :=
  pairSep_mem definable_oddIdx hκ (oddSet_mem hκ)

/-- Membership in `oddBijGraph κ`. -/
theorem pair_mem_oddBijGraph {κ α y : ZFSet.{u}} :
    ZFSet.pair α y ∈ oddBijGraph κ ↔ α ∈ κ ∧ y = oddIdx α := by
  rw [oddBijGraph, Filling.pair_mem_pairSep, mem_oddSet]
  exact ⟨fun ⟨h1, _, h3⟩ ↦ ⟨h1, h3⟩, fun ⟨h1, h3⟩ ↦ ⟨h1, ⟨α, h1, h3.symm⟩, h3⟩⟩

/-- Membership in `evenBijGraph κ`. -/
theorem pair_mem_evenBijGraph {κ α y : ZFSet.{u}} :
    ZFSet.pair α y ∈ evenBijGraph κ ↔ α ∈ κ ∧ y = evenIdx α := by
  rw [evenBijGraph, Filling.pair_mem_pairSep, mem_evenSet]
  exact ⟨fun ⟨h1, _, h3⟩ ↦ ⟨h1, h3⟩, fun ⟨h1, h3⟩ ↦ ⟨h1, ⟨α, h1, h3.symm⟩, h3⟩⟩

/-- `evenSet i` is recovered from `evenBijGraph κ` for `i ⊆ κ`. -/
theorem mem_evenSet_iff_evenBijGraph {κ i α : ZFSet.{u}} (hi : i ⊆ κ) :
    α ∈ evenSet i ↔ ∃ β ∈ i, ZFSet.pair β α ∈ evenBijGraph κ := by
  rw [mem_evenSet]
  exact exists_congr fun β ↦ and_congr_right fun hβ ↦ by
    rw [pair_mem_evenBijGraph]
    exact ⟨fun he ↦ ⟨hi hβ, he.symm⟩, fun ⟨_, he⟩ ↦ he.symm⟩

/-- `oddSet i` is recovered from `oddBijGraph κ` for `i ⊆ κ`. -/
theorem mem_oddSet_iff_oddBijGraph {κ i α : ZFSet.{u}} (hi : i ⊆ κ) :
    α ∈ oddSet i ↔ ∃ β ∈ i, ZFSet.pair β α ∈ oddBijGraph κ := by
  rw [mem_oddSet]
  exact exists_congr fun β ↦ and_congr_right fun hβ ↦ by
    rw [pair_mem_oddBijGraph]
    exact ⟨fun he ↦ ⟨hi hβ, he.symm⟩, fun ⟨_, he⟩ ↦ he.symm⟩

/-! ### `PureFormula` characterizations of `B_even`, `E_table`, and `T_table` -/

/-- Pure `Δ₀` characterization of `t = relabel (inv eBG) (restrict s (evenSet κ))`,
assuming `s ⊆ κ × ω` and `eBG` is the graph of `evenIdx` on `κ` (a limit ordinal). -/
theorem pf_isEvenPullback :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ 0 ⊆ ZFSet.prod (ρ 2) (ρ 4) ∧
      (∀ z ∈ ρ 0, ∃ α ∈ ρ 2, ∃ y ∈ ρ 4, z = ZFSet.pair α y ∧
        ∃ β ∈ ρ 2, ZFSet.pair α β ∈ ρ 3 ∧ ZFSet.pair β y ∈ ρ 1) ∧
      (∀ α ∈ ρ 2, ∀ β ∈ ρ 2, ∀ y ∈ ρ 4,
        ZFSet.pair α β ∈ ρ 3 → ZFSet.pair β y ∈ ρ 1 → ZFSet.pair α y ∈ ρ 0) := by
  -- 0=t, 1=s, 2=κ, 3=eBG, 4=ω
  have h1 := pf_subProd 0 2 4
  have h2 := ball 0 (bex 3 (bex 6 ((isPair 1 0 2).and
    (bex 5 ((pair_mem 2 0 7).and (pair_mem 0 1 5))))))
  have h3 := ball 2 (ball 3 (ball 6
    (((pair_mem 2 1 6).and (pair_mem 1 0 4)).imp (pair_mem 2 0 3))))
  exact (h1.and (h2.and h3)).of_iff fun _ ↦ by
    simp only [envCons_zero, envCons_succ, and_imp]

/-- Semantic equivalence for `pf_isEvenPullback` when `κ` is a limit ordinal and `s ⊆ κ × ω`. -/
theorem isEvenPullback_iff {κ s t : ZFSet.{u}} (hκ_lim : IsLimitOrdinal κ)
    (hs : s ⊆ ZFSet.prod κ ZFSet.omega) :
    (t ⊆ ZFSet.prod κ ZFSet.omega ∧
      (∀ z ∈ t, ∃ α ∈ κ, ∃ y ∈ ZFSet.omega, z = ZFSet.pair α y ∧
        ∃ β ∈ κ, ZFSet.pair α β ∈ evenBijGraph κ ∧ ZFSet.pair β y ∈ s) ∧
      (∀ α ∈ κ, ∀ β ∈ κ, ∀ y ∈ ZFSet.omega,
        ZFSet.pair α β ∈ evenBijGraph κ → ZFSet.pair β y ∈ s → ZFSet.pair α y ∈ t)) ↔
      t = Bij.relabel (Bij.inv (evenBijGraph κ)) (restrict s (evenSet κ)) := by
  have hmem_inv {α β : ZFSet.{u}} :
      ZFSet.pair β α ∈ Bij.inv (evenBijGraph κ) ↔ ZFSet.pair α β ∈ evenBijGraph κ := by
    change ZFSet.pair β α ∈ ZFSet.pairSep (fun y x ↦ ZFSet.pair x y ∈ evenBijGraph κ) _ _ ↔ _
    rw [Filling.pair_mem_pairSep]
    constructor
    · exact fun h ↦ h.2.2
    · intro h
      obtain ⟨hα, rfl⟩ := pair_mem_evenBijGraph.mp h
      exact ⟨mem_ran.mpr ⟨α, h⟩, mem_dom.mpr ⟨evenIdx α, h⟩, h⟩
  have hmem_rel {z : ZFSet.{u}} :
      z ∈ Bij.relabel (Bij.inv (evenBijGraph κ)) (restrict s (evenSet κ)) ↔
        ∃ α β y, ZFSet.pair α β ∈ evenBijGraph κ ∧ ZFSet.pair β y ∈ restrict s (evenSet κ) ∧
          z = ZFSet.pair α y := by
    unfold Bij.relabel
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨α, -, y, -, rfl, β, -, hinv, hβy⟩
      exact ⟨α, β, y, hmem_inv.mp hinv, hβy, rfl⟩
    · rintro ⟨α, β, y, hαβ, hβy, rfl⟩
      have hinv := hmem_inv.mpr hαβ
      exact ⟨α, mem_ran.mpr ⟨β, hinv⟩, y, mem_ran.mpr ⟨β, hβy⟩, rfl,
        β, mem_dom.mpr ⟨y, hβy⟩, hinv, hβy⟩
  constructor
  · rintro ⟨hsub, hfwd, hbwd⟩
    ext z; constructor
    · intro hz
      obtain ⟨α, hα, y, hy, rfl, β, hβ, hαβ, hβy⟩ := hfwd z hz
      have hβev : β ∈ evenSet κ := by
        obtain ⟨-, rfl⟩ := pair_mem_evenBijGraph.mp hαβ
        exact mem_evenSet.mpr ⟨α, hα, rfl⟩
      exact hmem_rel.mpr ⟨α, β, y, hαβ, mem_restrict.mpr ⟨hβy, β, hβev, y, rfl⟩, rfl⟩
    · intro hz
      obtain ⟨α, β, y, hαβ, hres, rfl⟩ := hmem_rel.mp hz
      obtain ⟨hα, hβeq⟩ := pair_mem_evenBijGraph.mp hαβ
      have hβ := evenIdx_mem_limit hκ_lim hα |> (hβeq ▸ ·)
      have hβy := (mem_restrict.mp hres).1
      have hy := (ZFSet.pair_mem_prod.mp (hs hβy)).2
      exact hbwd α hα β hβ y hy hαβ hβy
  · rintro rfl
    refine ⟨fun z hz ↦ ?_, fun z hz ↦ ?_, fun α hα β hβ y hy hαβ hβy ↦ ?_⟩
    · obtain ⟨α, β, y, hαβ, hres, rfl⟩ := hmem_rel.mp hz
      have hα := (pair_mem_evenBijGraph.mp hαβ).1
      have hy := (ZFSet.pair_mem_prod.mp (hs (mem_restrict.mp hres).1)).2
      exact ZFSet.pair_mem_prod.mpr ⟨hα, hy⟩
    · obtain ⟨α, β, y, hαβ, hres, rfl⟩ := hmem_rel.mp hz
      obtain ⟨hα, hβeq⟩ := pair_mem_evenBijGraph.mp hαβ
      have hβ := evenIdx_mem_limit hκ_lim hα |> (hβeq ▸ ·)
      have hβy := (mem_restrict.mp hres).1
      have hy := (ZFSet.pair_mem_prod.mp (hs hβy)).2
      exact ⟨α, hα, y, hy, rfl, β, hβ, hαβ, hβy⟩
    · have hβev : β ∈ evenSet κ := by
        obtain ⟨-, rfl⟩ := pair_mem_evenBijGraph.mp hαβ
        exact mem_evenSet.mpr ⟨α, hα, rfl⟩
      exact hmem_rel.mpr ⟨α, β, y, hαβ, mem_restrict.mpr ⟨hβy, β, hβev, y, rfl⟩, rfl⟩

/-! ### Additional `PureDelta0`/`PureFormula` building blocks -/

/-- Pure `Δ₀` predicate expressing `s` is an element of `fst p` for some `p ∈ G`. -/
theorem pf_isAnchorOf (s g : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∃ p ∈ ρ g, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ q ∈ v, p = ZFSet.pair a q ∧ ρ s ∈ a := by
  exact (bex g (bex 0 (bex 0 (bex 2 (bex 0
    ((isPair 2 0 4).and (PureDelta0.mem (s + 5) 2))))))).of_iff fun _ ↦ by
    simp only [envCons_zero, envCons_succ]

/-- Semantic equivalence for `pf_isAnchorOf`. -/
theorem isAnchorOf_iff {s g : ZFSet.{u}} :
    (∃ p ∈ g, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ q ∈ v, p = ZFSet.pair a q ∧ s ∈ a) ↔
      ∃ a q, ZFSet.pair a q ∈ g ∧ s ∈ a := by
  constructor
  · rintro ⟨p, hp, _, -, a, -, _, -, q, -, rfl, hs⟩; exact ⟨a, q, hp, hs⟩
  · rintro ⟨a, q, hp, hs⟩
    exact ⟨ZFSet.pair a q, hp, {a}, ZFSet.mem_insert _ _, a, ZFSet.mem_singleton.mpr rfl,
      {a, q}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
      q, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, hs⟩

/-- Pure `Δ₀` predicate expressing `∃ p ∈ G, p = pair a q ∧ pair (pair α γ) one ∈ q`. -/
theorem pf_hasTokenBit (g α γ one : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∃ p ∈ ρ g, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ q ∈ v, p = ZFSet.pair a q ∧
        ∃ w ∈ q, ∃ u' ∈ w, ∃ c ∈ u', ∃ v' ∈ w, ∃ d ∈ v',
          w = ZFSet.pair c d ∧ c = ZFSet.pair (ρ α) (ρ γ) ∧ d = ρ one := by
  exact (bex g (bex 0 (bex 0 (bex 2 (bex 0
    ((isPair 2 0 4).and
      (bex 0 (bex 0 (bex 0 (bex 2 (bex 0
        ((isPair 2 0 4).and
          ((isPair (α + 10) (γ + 10) 2).and
            (PureDelta0.eq 0 (one + 10))))))))))))))).of_iff
    fun _ ↦ by simp only [envCons_zero, envCons_succ]

/-- Semantic equivalence for `pf_hasTokenBit`. -/
theorem hasTokenBit_iff {g α γ one : ZFSet.{u}} :
    (∃ p ∈ g, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ q ∈ v, p = ZFSet.pair a q ∧
      ∃ w ∈ q, ∃ u' ∈ w, ∃ c ∈ u', ∃ v' ∈ w, ∃ d ∈ v',
        w = ZFSet.pair c d ∧ c = ZFSet.pair α γ ∧ d = one) ↔
      ∃ a q, ZFSet.pair a q ∈ g ∧ ZFSet.pair (ZFSet.pair α γ) one ∈ q := by
  constructor
  · rintro ⟨p, hp, _, -, a, -, _, -, q, -, rfl, w, hw, _, -, c, -, _, -, d, -, rfl, rfl, rfl⟩
    exact ⟨a, q, hp, hw⟩
  · rintro ⟨a, q, hp, hw⟩
    exact ⟨ZFSet.pair a q, hp, {a}, ZFSet.mem_insert _ _, a, ZFSet.mem_singleton.mpr rfl,
      {a, q}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
      q, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl,
      ZFSet.pair (ZFSet.pair α γ) one, hw,
      {ZFSet.pair α γ}, ZFSet.mem_insert _ _,
      ZFSet.pair α γ, ZFSet.mem_singleton.mpr rfl,
      {ZFSet.pair α γ, one}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
      one, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, rfl, rfl⟩

/-- Pure `Δ₀` characterization of `x = CaptureJoint.pack p q` given `ρ e = ∅`. -/
theorem pf_pack_eq (x p q e : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (ρ p = ρ e ∧ ρ q = ρ e ∧ ρ x = ρ e) ∨
        (¬(ρ p = ρ e ∧ ρ q = ρ e) ∧ ρ x = ZFSet.pair (ρ p) (ρ q)) :=
  (((PureDelta0.eq p e).and ((PureDelta0.eq q e).and (PureDelta0.eq x e))).or
    ((((PureDelta0.eq p e).and (PureDelta0.eq q e)).not).and (isPair p q x))).of_iff fun _ ↦ Iff.rfl

/-- Semantic equivalence for `pf_pack_eq` when `e = ∅`. -/
theorem pack_eq_iff {x p q : ZFSet.{u}} :
    ((p = ∅ ∧ q = ∅ ∧ x = ∅) ∨ (¬(p = ∅ ∧ q = ∅) ∧ x = ZFSet.pair p q)) ↔
      x = CaptureJoint.pack p q := by
  unfold CaptureJoint.pack; split <;> grind

/-- Pure `Δ₀` characterization of `t = Bij.relabel tok s` when `s ⊆ κ × ω`
and `tok ⊆ κ × tokSet`. -/
theorem pf_isRelabel (t s tok κ tokSet ω : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ t ⊆ ZFSet.prod (ρ tokSet) (ρ ω) ∧
      (∀ z ∈ ρ t, ∃ y ∈ ρ tokSet, ∃ n ∈ ρ ω, z = ZFSet.pair y n ∧
        ∃ α ∈ ρ κ, ZFSet.pair α y ∈ ρ tok ∧ ZFSet.pair α n ∈ ρ s) ∧
      (∀ α ∈ ρ κ, ∀ y ∈ ρ tokSet, ∀ n ∈ ρ ω,
        ZFSet.pair α y ∈ ρ tok → ZFSet.pair α n ∈ ρ s → ZFSet.pair y n ∈ ρ t) := by
  have h1 := pf_subProd t tokSet ω
  have h2 := ball t (bex (tokSet + 1) (bex (ω + 2) ((isPair 1 0 2).and
    (bex (κ + 3) ((pair_mem 0 2 (tok + 4)).and (pair_mem 0 1 (s + 4)))))))
  have h3 := ball κ (ball (tokSet + 1) (ball (ω + 2)
    (((pair_mem 2 1 (tok + 3)).and (pair_mem 2 0 (s + 3))).imp (pair_mem 1 0 (t + 3)))))
  exact (h1.and (h2.and h3)).of_iff fun _ ↦ by
    simp only [envCons_zero, envCons_succ, and_imp]

/-- Semantic equivalence for `pf_isRelabel`. -/
theorem isRelabel_iff {V : Set ZFSet.{u}} [TransitiveModel V] {t s tok κ tokSet : ZFSet.{u}}
    (htok : Bij V κ tokSet tok) (hs : s ⊆ ZFSet.prod κ ZFSet.omega) :
    (t ⊆ ZFSet.prod tokSet ZFSet.omega ∧
      (∀ z ∈ t, ∃ y ∈ tokSet, ∃ n ∈ ZFSet.omega, z = ZFSet.pair y n ∧
        ∃ α ∈ κ, ZFSet.pair α y ∈ tok ∧ ZFSet.pair α n ∈ s) ∧
      (∀ α ∈ κ, ∀ y ∈ tokSet, ∀ n ∈ ZFSet.omega,
        ZFSet.pair α y ∈ tok → ZFSet.pair α n ∈ s → ZFSet.pair y n ∈ t)) ↔
      t = Bij.relabel tok s := by
  constructor
  · rintro ⟨hsub, hfwd, hbwd⟩
    ext z; constructor
    · intro hz
      obtain ⟨y, _, n, _, rfl, α, _, hαy, hαn⟩ := hfwd z hz
      exact htok.pair_mem_relabel.mpr ⟨α, hαy, hαn⟩
    · intro hz
      obtain ⟨_, y, n, -, -, rfl⟩ := htok.mem_relabel.mp hz
      obtain ⟨α, hαy, hαn⟩ := htok.pair_mem_relabel.mp hz
      have ⟨hα, hy⟩ := ZFSet.pair_mem_prod.mp (htok.inj.1.1 hαy)
      have hn := (ZFSet.pair_mem_prod.mp (hs hαn)).2
      exact hbwd α hα y hy n hn hαy hαn
  · rintro rfl
    refine ⟨fun z hz ↦ ?_, fun z hz ↦ ?_, fun α _ y _ n _ hαy hαn ↦
      htok.pair_mem_relabel.mpr ⟨α, hαy, hαn⟩⟩
    · obtain ⟨_, y, n, -, -, rfl⟩ := htok.mem_relabel.mp hz
      obtain ⟨α, hαy, hαn⟩ := htok.pair_mem_relabel.mp hz
      exact ZFSet.pair_mem_prod.mpr
        ⟨(ZFSet.pair_mem_prod.mp (htok.inj.1.1 hαy)).2, (ZFSet.pair_mem_prod.mp (hs hαn)).2⟩
    · obtain ⟨_, y, n, -, -, rfl⟩ := htok.mem_relabel.mp hz
      obtain ⟨α, hαy, hαn⟩ := htok.pair_mem_relabel.mp hz
      have ⟨hα, hy⟩ := ZFSet.pair_mem_prod.mp (htok.inj.1.1 hαy)
      have hn := (ZFSet.pair_mem_prod.mp (hs hαn)).2
      exact ⟨y, hy, n, hn, rfl, α, hα, hαy, hαn⟩

/-- A set in a transitive model is finite iff it injects into some `n ∈ ω` inside the model. -/
theorem isFinite_iff_hasInj_omega {V : Set ZFSet.{u}} [TransitiveModel V] {F : ZFSet.{u}}
    (hFm : F ∈ V) :
    Set.Finite {x : ZFSet.{u} | x ∈ F} ↔ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn V F n := by
  constructor
  · intro hfin
    have : Fintype {x : ZFSet.{u} | x ∈ F} := hfin.fintype
    let e := Fintype.equivFin {x : ZFSet.{u} | x ∈ F}
    let k := Fintype.card {x : ZFSet.{u} | x ∈ F}
    have hmem_zf {m j : ℕ} (h : j < m) : zfNat.{u} j ∈ zfNat.{u} m := by
      induction m with
      | zero => omega
      | succ m ih =>
        rcases Nat.lt_succ_iff_lt_or_eq.mp h with hlt | rfl
        · exact ZFSet.mem_insert_of_mem _ (ih hlt)
        · exact ZFSet.mem_insert _ _
    have hzf_inj {a b : ℕ} (h : zfNat.{u} a = zfNat.{u} b) : a = b := by
      have hr : (zfNat.{u} a).rank = (zfNat.{u} b).rank := congrArg ZFSet.rank h
      have hrank : ∀ n : ℕ, (zfNat.{u} n).rank = (n : Ordinal.{u}) := fun n ↦ by
        induction n with
        | zero => simp [zfNat]
        | succ n ih =>
          change (insert (zfNat n) (zfNat n)).rank = ((n + 1 : ℕ) : Ordinal.{u})
          rw [ZFSet.rank_insert, ih]; simp [Order.succ_eq_add_one]
      rw [hrank, hrank] at hr; exact_mod_cast hr
    have hbuild : ∀ (m : ℕ) (hm : m ≤ k),
        ∃ g ∈ V, ∀ z, z ∈ g ↔ ∃ i : Fin m,
          z = ZFSet.pair (e.symm ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val
            (zfNat i.val) := by
      intro m hm
      induction m with
      | zero => exact ⟨∅, empty_mem V, fun z ↦ by simp⟩
      | succ m ih =>
        obtain ⟨g, hgm, hgiff⟩ := ih (Nat.le_of_succ_le hm)
        let a := (e.symm ⟨m, hm⟩).val
        have haV : a ∈ V := TransitiveModel.trans hFm (e.symm ⟨m, hm⟩).property
        let p := ZFSet.pair a (zfNat m)
        have hpV : p ∈ V := pair_mem haV (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
        refine ⟨insert p g, insert_mem hpV hgm, fun z ↦ ?_⟩
        rw [ZFSet.mem_insert_iff, hgiff]
        constructor
        · rintro (rfl | ⟨i, rfl⟩)
          · exact ⟨⟨m, Nat.lt_succ_self m⟩, rfl⟩
          · exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, rfl⟩
        · rintro ⟨⟨j, hj⟩, rfl⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
          · exact .inr ⟨⟨j, hlt⟩, rfl⟩
          · exact .inl rfl
    obtain ⟨g, hgm, hgiff⟩ := hbuild k le_rfl
    refine ⟨zfNat k, zfNat_mem_omega k, g, hgm, ?_, ?_⟩
    · refine ⟨fun z hz ↦ by
        obtain ⟨i, rfl⟩ := (hgiff z).mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨(e.symm i).property, hmem_zf i.isLt⟩, fun x hx ↦ ?_⟩
      refine ⟨zfNat (e ⟨x, hx⟩).val, (hgiff _).mpr ⟨e ⟨x, hx⟩, by simp⟩, fun y hy ↦ ?_⟩
      obtain ⟨i, he⟩ := (hgiff _).mp hy
      obtain ⟨hx_eq, rfl⟩ := ZFSet.pair_inj.mp he
      have hi : e ⟨x, hx⟩ = i := by
        have := congrArg e (Subtype.ext hx_eq : (⟨x, hx⟩ : {x : ZFSet.{u} | x ∈ F}) = e.symm i)
        simpa using this
      exact congrArg (fun j : Fin k ↦ zfNat j.val) hi.symm
    · intro x₁ hx₁ x₂ hx₂ y _ h₁ h₂
      obtain ⟨i₁, he₁⟩ := (hgiff _).mp h₁
      obtain ⟨i₂, he₂⟩ := (hgiff _).mp h₂
      obtain ⟨hx₁_eq, hy₁⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨hx₂_eq, hy₂⟩ := ZFSet.pair_inj.mp he₂
      have hi : i₁ = i₂ := Fin.ext (hzf_inj (hy₁.symm.trans hy₂))
      rw [hx₁_eq, hx₂_eq, hi]
  · rintro ⟨n, hn, g, -, hgfunc, hginj⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    have hfin_zf : ∀ j : ℕ, Set.Finite {y : ZFSet.{u} | y ∈ zfNat.{u} j} := fun j ↦ by
      induction j with
      | zero => exact Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      | succ j ih =>
        exact (ih.insert (zfNat j)).subset fun y hy ↦ ZFSet.mem_insert_iff.mp hy
    let φ : {x : ZFSet.{u} | x ∈ F} → {y : ZFSet.{u} | y ∈ zfNat.{u} m} := fun x ↦
      let h := hgfunc.2 x.val x.property
      ⟨h.choose, (ZFSet.pair_mem_prod.mp (hgfunc.1 h.choose_spec.1)).2⟩
    have hφ_inj : Function.Injective φ := fun x₁ x₂ he ↦ Subtype.ext <|
      hginj x₁.val x₁.property x₂.val x₂.property (φ x₁).val (φ x₁).property
        (hgfunc.2 x₁.val x₁.property).choose_spec.1
        (by
          have h := (hgfunc.2 x₂.val x₂.property).choose_spec.1
          have he' : (φ x₁).val = (φ x₂).val := congrArg Subtype.val he
          exact he' ▸ h)
    have : Finite {y : ZFSet.{u} | y ∈ zfNat.{u} m} := (hfin_zf m).to_subtype
    have : Finite {x : ZFSet.{u} | x ∈ F} := Finite.of_injective φ hφ_inj
    exact Set.toFinite _

/-- Pure formula characterizing `s ∈ patterns V D B false`. -/
theorem pf_inPatterns (s D B ω : ℕ) :
    PureFormula fun (V : Set ZFSet.{u}) ρ ↦
      ρ s ⊆ ZFSet.prod (ρ D) (ρ ω) ∧
      IsFunction (ρ s) ∧
      (∃ d ∈ V, d = dom (ρ s) ∧ HasInjectionIn V d (ρ ω)) ∧
      (∀ t ∈ ρ B, ∃ F ∈ V, F ⊆ ρ D ∧
        (∃ n ∈ ρ ω, HasInjectionIn V F n) ∧
        ∀ α ∈ ρ D, ∀ y ∈ ρ ω, ∀ z ∈ ρ ω, α ∉ F →
          ZFSet.pair α y ∈ ρ s → ZFSet.pair α z ∈ t → y = z) := by
  have h1 := (pf_subProd s D ω).toPureFormula
  have h2 := (pf_isFunction s).toPureFormula
  have h3 := PureFormula.ex ((pf_isDom 0 (s + 1)).toPureFormula.and
    (pf_hasInj 0 (ω + 1)))
  have h4 := PureFormula.ball B (PureFormula.ex
    ((PureDelta0.subset 0 (D + 2)).toPureFormula.and
      ((PureFormula.bex (ω + 2) (pf_hasInj 1 0)).and
      (PureFormula.ball (D + 2) (PureFormula.ball (ω + 3) (PureFormula.ball (ω + 4)
        (((PureDelta0.mem 2 3).not.imp
          (((pair_mem 2 1 (s + 5)).and (pair_mem 2 0 4)).imp
            (PureDelta0.eq 1 0))).toPureFormula)))))))
  exact (h1.and (h2.and (h3.and h4))).of_iff fun _ _ _ _ ↦ by
    simp only [envCons_zero, envCons_succ, and_imp]

/-- Semantic equivalence for `pf_inPatterns` given a valid `CapturePatterns.System`. -/
theorem inPatterns_iff {V : Set ZFSet.{u}} [TransitiveModel V]
    {D B s : ZFSet.{u}} (H : System V D B false) (hs : s ∈ V) :
    (s ⊆ ZFSet.prod D ZFSet.omega ∧
      IsFunction s ∧
      (∃ d ∈ V, d = dom s ∧ HasInjectionIn V d ZFSet.omega) ∧
      (∀ t ∈ B, ∃ F ∈ V, F ⊆ D ∧
        (∃ n ∈ ZFSet.omega, HasInjectionIn V F n) ∧
        ∀ α ∈ D, ∀ y ∈ ZFSet.omega, ∀ z ∈ ZFSet.omega, α ∉ F →
          ZFSet.pair α y ∈ s → ZFSet.pair α z ∈ t → y = z)) ↔
      s ∈ patterns V D B false := by
  rw [H.mem_patterns, mem_assignments H.coords]
  constructor
  · rintro ⟨hsub, hfn, ⟨d, -, rfl, hcnt⟩, hcoh⟩
    refine ⟨⟨hs, hsub, hfn, hcnt⟩, fun t ht ↦ ?_⟩
    obtain ⟨F, hFm, -, hfin, hcl⟩ := hcoh t ht
    refine ((isFinite_iff_hasInj_omega hFm).mpr hfin).subset fun α hα ↦ ?_
    obtain ⟨y, z, hαy, hαz, hne⟩ := hα
    by_contra hnF
    have ⟨hαD, hyω⟩ := ZFSet.pair_mem_prod.mp (hsub hαy)
    have hzω := (ZFSet.pair_mem_prod.mp (((mem_assignments H.coords).mp (H.sub ht)).2.1 hαz)).2
    exact hne (hcl α hαD y hyω z hzω hnF hαy hαz)
  · rintro ⟨⟨-, hsub, hfn, hcnt⟩, hcoh⟩
    refine ⟨hsub, hfn, ⟨dom s, dom_mem hs, rfl, hcnt⟩, fun t ht ↦ ?_⟩
    have hcl_fin := hcoh t ht
    have ht_sub := ((mem_assignments H.coords).mp (H.sub ht)).2.1
    let F := ZFSet.sep (fun α ↦ ∃ y ∈ ZFSet.omega, ∃ z ∈ ZFSet.omega,
      ZFSet.pair α y ∈ s ∧ ZFSet.pair α z ∈ t ∧ y ≠ z) D
    have hFm : F ∈ V := by
      have hp : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
          ∃ y ∈ ρ 1, ∃ z ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2 ∧ ZFSet.pair (ρ 0) z ∈ ρ 3 ∧ y ≠ z :=
        (bex 1 (bex 2 ((pair_mem 2 1 4).and ((pair_mem 2 0 5).and (PureDelta0.eq 1 0).not)))).of_iff
          fun _ ↦ by simp only [envCons_zero, envCons_succ]
      have htV : t ∈ V := TransitiveModel.trans H.mem ht
      have hdef := hp.toDefinable1 (M := V) [ZFSet.omega, s, t] (fun z hz ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        exacts [omega_mem, hs, htV])
      exact sep_mem_of_definable (hdef.of_iff fun _ _ ↦ by simp) H.coords
    have hF_eq : ∀ α, α ∈ F ↔ α ∈ clashes s t := fun α ↦ by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, y, -, z, -, h₁, h₂, hne⟩; exact ⟨y, z, h₁, h₂, hne⟩
      · rintro ⟨y, z, h₁, h₂, hne⟩
        have ⟨hαD, hyω⟩ := ZFSet.pair_mem_prod.mp (hsub h₁)
        have hzω := (ZFSet.pair_mem_prod.mp (ht_sub h₂)).2
        exact ⟨hαD, y, hyω, z, hzω, h₁, h₂, hne⟩
    refine ⟨F, hFm, ZFSet.sep_subset,
      (isFinite_iff_hasInj_omega hFm).mp (hcl_fin.subset fun α hα ↦ (hF_eq α).mp hα),
      fun α hα y hy z hz hnF h₁ h₂ ↦ ?_⟩
    by_contra hne
    exact hnF ((hF_eq α).mpr ⟨y, z, h₁, h₂, hne⟩)

/-- Canonical `R`-name for `B_all = anchors hGp`. -/
theorem exists_bAll_name {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) :
    let R := symPrep M.carrier κ hκ
    ∃ τ ∈ M.carrier, IsName R.P τ ∧
      ∀ G (_hG : IsGeneric R G),
        ∀ s, s ∈ val G τ ↔ ∃ a q, ZFSet.pair a q ∈ G ∧ s ∈ a := by
  let R := symPrep M.carrier κ hκ
  let G_name := canonicalName R
  have hGm := canonicalName_mem R
  have hGn := canonicalName_isName R
  obtain ⟨φ, hφ⟩ := PureFormula.all
    ((PureDelta0.mem 0 1).toPureFormula.iff (pf_isAnchorOf 0 2).toPureFormula)
  obtain ⟨τ, hτm, hτn, hval⟩ := maximal_principle R φ (ρ := fun _ ↦ G_name)
    (fun _ ↦ hGm) (fun _ ↦ hGn) fun G hG ↦ by
      let W := (M.extend R hG).carrier
      let : TransitiveModel W := (M.extend R hG).model
      have hGset := genericSet_mem_genericExtension R hG.toIsFilter
      have hBM : ZFSet.sep (fun s ↦ ∃ a q, ZFSet.pair a q ∈ G ∧ s ∈ a)
          (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (genericSet R G)))) ∈ W := by
        have hd : Definable1 W (fun s ↦
            ∃ p ∈ genericSet R G, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ q ∈ v,
              p = ZFSet.pair a q ∧ s ∈ a) := by
          have := (pf_isAnchorOf 0 1).toDefinable1 (M := W) [genericSet R G]
            (fun _ hz ↦ by
              simp only [List.mem_singleton] at hz; subst hz; exact hGset)
          exact this.of_iff fun _ _ ↦ Iff.rfl
        have hsep : ZFSet.sep (fun s ↦ ∃ a q, ZFSet.pair a q ∈ G ∧ s ∈ a)
            (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (genericSet R G)))) =
            ZFSet.sep (fun s ↦ ∃ p ∈ genericSet R G, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ q ∈ v,
              p = ZFSet.pair a q ∧ s ∈ a)
            (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (genericSet R G)))) := by
          ext s; rw [ZFSet.mem_sep, ZFSet.mem_sep]
          refine and_congr_right fun _ ↦ (isAnchorOf_iff.trans ?_).symm
          exact exists_congr fun a ↦ exists_congr fun q ↦
            and_congr_left fun _ ↦ mem_genericSet hG.subset
        rw [hsep]
        exact sep_mem_of_definable hd (sUnion_mem (sUnion_mem (sUnion_mem hGset)))
      let B := ZFSet.sep (fun s ↦ ∃ a q, ZFSet.pair a q ∈ G ∧ s ∈ a)
          (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (genericSet R G))))
      refine ⟨B, hBM, ?_⟩
      have harg : ∀ i, envCons B (val G ∘ fun _ ↦ G_name) i ∈ W := fun i ↦ by
        cases i
        · exact hBM
        · change val G (canonicalName R) ∈ W; rw [val_canonicalName hG]; exact hGset
      rw [hφ W trans _ harg]
      intro s hs
      simp only [envCons_zero, envCons_succ, Function.comp_apply, isAnchorOf_iff]
      rw [show val G G_name = genericSet R G from val_canonicalName hG]
      simp only [B, ZFSet.mem_sep, mem_genericSet hG.subset]
      constructor
      · exact And.right
      · rintro ⟨a, q, hG', hsa⟩
        refine ⟨?_, a, q, hG', hsa⟩
        exact ZFSet.mem_sUnion.mpr ⟨a, ZFSet.mem_sUnion.mpr ⟨{a},
          ZFSet.mem_sUnion.mpr ⟨ZFSet.pair a q, (mem_genericSet hG.subset).mpr hG',
            ZFSet.mem_insert _ _⟩,
          ZFSet.mem_singleton.mpr rfl⟩, hsa⟩
  refine ⟨τ, hτm, hτn, fun G hG s ↦ ?_⟩
  let W := (M.extend R hG).carrier
  let : TransitiveModel W := (M.extend R hG).model
  have hGset := genericSet_mem_genericExtension R hG.toIsFilter
  have hvτ : val G τ ∈ W := ⟨τ, hτm, hτn, rfl⟩
  have harg : ∀ i, envCons (val G τ) (val G ∘ fun _ ↦ G_name) i ∈ W := fun i ↦ by
    cases i
    · exact hvτ
    · change val G (canonicalName R) ∈ W; rw [val_canonicalName hG]; exact hGset
  have hreal := (hφ W trans _ harg).mp (hval G hG)
  constructor
  · intro hs
    have h1 := (hreal s (TransitiveModel.trans hvτ hs)).mp hs
    simp only [envCons_zero, envCons_succ, Function.comp_apply, isAnchorOf_iff] at h1
    rw [show val G G_name = genericSet R G from val_canonicalName hG] at h1
    obtain ⟨a, q, hq, hsa⟩ := h1
    exact ⟨a, q, (mem_genericSet hG.subset).mp hq, hsa⟩
  · rintro ⟨a, q, hpG, hsa⟩
    have hGsetW : genericSet R G ∈ W := hGset
    have h1 : ZFSet.pair a q ∈ W :=
      TransitiveModel.trans hGsetW ((mem_genericSet hG.subset).mpr hpG)
    have h2 : ({a} : ZFSet.{u}) ∈ W := TransitiveModel.trans h1 (ZFSet.mem_insert _ _)
    have h3 : a ∈ W := TransitiveModel.trans h2 (ZFSet.mem_singleton.mpr rfl)
    have hsW : s ∈ W := TransitiveModel.trans h3 hsa
    refine (hreal s hsW).mpr ?_
    simp only [envCons_zero, envCons_succ, Function.comp_apply, isAnchorOf_iff]
    rw [show val G G_name = genericSet R G from val_canonicalName hG]
    exact ⟨a, q, (mem_genericSet hG.subset).mpr hpG, hsa⟩

end TopologyByExample.Forcing.CaptureSymmetry
