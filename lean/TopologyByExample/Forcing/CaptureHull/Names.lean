/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureHull.Bridge

/-!
# Uniform formulas at the level of small names

The same formula is needed on the two sides of an elementary map.
Here we give the name and check-name tests over a transitive domain
and specialize them to each cardinal bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureHull

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J J' I₀ I₁ : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CaptureSymmetry ZFFormula

variable {M' : CTM.{u}} {Λ : Layout M} {κ : ZFSet.{u}}

/-- The assertion that a name belongs to some set of names in the domain. -/
def Named (U : Set ZFSet.{u}) (B σ : ZFSet.{u}) :=
  ∃ S ∈ U, σ ∈ S ∧ ∀ x ∈ S, ∀ z ∈ x,
    ∃ τ p, z = ZFSet.pair τ p ∧ τ ∈ S ∧ p ∈ B

/-- One name test for all domains. -/
theorem name_test : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦ Named U (ρ 0) (ρ 1) :=
  ((PureDelta0.mem 2 0).and
    (PureDelta0.ball 0 (PureDelta0.ball 0
      (PureDelta0.bex_pair 0 ((PureDelta0.mem 1 4).and (PureDelta0.mem 0 5)))))).toPureFormula.ex

/-- The name test agrees with the ambient one at every size bound. -/
theorem named_iff (h : Size V θ) (hb : B ∈ space V θ) (hx : x ∈ space V θ) :
    Named (space V θ) B x ↔ IsName B x := by
  constructor
  · rintro ⟨S, -, hx, hs⟩
    exact IsNameSet.isName (fun a ha z hz ↦ by
      obtain ⟨τ, p, he, ht, hp⟩ := hs _ ha _ hz
      exact ⟨τ, ht, p, hp, he⟩) hx
  intro hn
  obtain ⟨S, hs, hxs, hv⟩ := IsName.exists_nameSet_mem (h.sub hb) (h.sub hx) hn
  let D := insert x (tc x)
  have hd : D ∈ space V θ := insert_mem_heredCardLtIn h.mem h.regular h.omega hx
    (tc_mem_heredCardLtIn h.mem h.regular.1 hx)
  have ht := h.subset (inter_mem hs (h.sub hd)) hd (fun _ hu ↦ (ZFSet.mem_inter.mp hu).2)
  refine ⟨_, ht, ZFSet.mem_inter.mpr ⟨hxs, ZFSet.mem_insert _ _⟩, fun a ha z hz ↦ ?_⟩
  obtain ⟨ha, hd⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨τ, hτ, p, hp, rfl⟩ := hv _ ha _ hz
  have he : τ ∈ tc a := isTransitive_tc a _ (isTransitive_tc a _ (subset_tc a hz)
    (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  refine ⟨_, _, rfl, ZFSet.mem_inter.mpr ⟨hτ, ZFSet.mem_insert_of_mem _ ?_⟩, hp⟩
  rcases ZFSet.mem_insert_iff.mp hd with rfl | hax
  · exact he
  exact tc_subset_of_isTransitive (isTransitive_tc x a hax) (isTransitive_tc x) he

/-- Definable check names have the same interpretation at all size bounds. -/
theorem check_formula : ∃ φ : ZFFormula, ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    ∀ {θ}, Size V θ → ∀ ρ, (∀ i, ρ i ∈ space V θ) →
      (Realize (space V θ) φ ρ ↔ ρ 0 = check (ρ 1) (ρ 2)) := by
  obtain ⟨φ, hφ⟩ := pureFormula_isCheck.{u}.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)
  refine ⟨φ, fun V _ _ h ρ hρ ↦ ?_⟩
  rw [hφ _ (fun _ _ hy hx ↦ h.down hy hx) _ hρ]
  constructor
  · rintro ⟨f, _, hf, hv, hu⟩
    exact (apply_eq_of_mem hf.1 hu).symm.trans (hf.apply_eq hv)
  intro he
  have hw := exists_checkApprox_mem_heredCardLtIn h.mem h.regular h.omega (hρ 1) (hρ 2)
  simp only [Function.comp_apply, he]
  exact hw

/-- The model contains check names. -/
theorem Pane.check_mem (h : Pane V θ K) (ha : a ∈ K) (hx : x ∈ K) : check a x ∈ K := by
  have hc := check_mem_heredCardLtIn h.mem h.regular h.omega (h.member ha) (h.member hx)
  obtain ⟨φ, hφ⟩ := check_formula.{u}
  let ρ : ℕ → ZFSet.{u} := fun | 0 => a | _ => x
  have hρ (i) : ρ i ∈ K := by cases i <;> assumption
  exact elemSubmodel_mem_of_unique_def h.elem hρ hc (φ := φ)
    (fun _ hy ↦ hφ V h.toSize _ fun i ↦ by cases i <;> [exact hy; exact h.member (hρ _)])

namespace Bridge

variable (b₀ : Bridge V W θ K)
include b₀

/-- The external map respects check names. -/
theorem check_eq (ha : a ∈ K) (hx : x ∈ K) :
    b₀.map (check a x) = check (b₀.map a) (b₀.map x) := by
  obtain ⟨φ, hφ⟩ := check_formula.{u}
  let ρ := envOfList [check a x, a, x]
  have hρ (i) : ρ i ∈ K := b₀.source.listed
    (l := [check a x, a, x]) (by simp [ha, hx, b₀.source.check_mem ha hx]) i
  exact (hφ W b₀.target _ (fun i ↦ b₀.image (hρ i))).mp ((b₀.transfer φ ρ hρ).mp
    ((hφ V b₀.source.toSize _ fun i ↦ b₀.source.member (hρ i)).mpr rfl))

/-- The external map takes names to names. -/
theorem name (hb : B ∈ K) (hx : x ∈ K) (hn : IsName B x) :
    IsName (b₀.map B) (b₀.map x) := by
  obtain ⟨φ, hφ⟩ := name_test.{u}
  let ρ := envOfList [B, x]
  have hρ (i) : ρ i ∈ K := b₀.source.listed (l := [B, x]) (by simp [hb, hx]) i
  have he := (named_iff b₀.source.toSize (b₀.source.member hb) (b₀.source.member hx)).mpr hn
  have hr := (hφ _ (fun _ _ hu hv ↦ b₀.source.down hu hv) ρ
    (fun i ↦ b₀.source.member (hρ i))).mpr he
  exact (named_iff b₀.target (b₀.image hb) (b₀.image hx)).mp
    ((hφ _ (fun _ _ hu hv ↦ b₀.target.down hu hv) _ (fun i ↦ b₀.image (hρ i))).mp
      ((b₀.transfer φ ρ hρ).mp hr))

end Bridge

end TopologyByExample.Forcing.CaptureHull
