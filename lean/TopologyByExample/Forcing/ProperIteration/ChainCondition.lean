/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Master

/-!
# The `ℵ₂`-chain condition from the isomorphism condition

Over a model of the continuum hypothesis, a countable support iteration of length `ω₂` whose
iterands satisfy the isomorphism condition has the `ℵ₂`-chain condition.

The construction of the submodels adapts the proof of the chain condition for iterands with few
conditions written by Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}}

/-- Under the continuum hypothesis there are isomorphic submodels containing a given iteration
of length `ω₂` and a given parameter. -/
theorem exists_frame (hCH : CHIn M.carrier) (spec : CSIterSpec M (aleph2In M.carrier))
    {x : ZFSet.{u}} (hx : x ∈ M.carrier) :
    ∃ θ N₁ N₂ h i j, Frame spec θ N₁ N₂ h i j ∧ x ∈ N₁ ∧ x ∈ N₂ ∧
      ∀ γ ∈ N₁, γ ∈ aleph2In M.carrier → γ ∈ j := by
  have := M.model
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  let P2 := csIterPoset M spec (ZFSet.mem_insert _ _)
  let Pow := powersetIn M.carrier P2.P
  let S : ZFSet.{u} := {Pow, aleph2In M.carrier, P2.P, P2.le, x}
  let S₀ : ZFSet.{u} := {P2.P, P2.le, x}
  have h₁ := upair_mem P2.le_mem hx
  have hS₀M : S₀ ∈ M.carrier := insert_mem P2.P_mem h₁
  have hSM : S ∈ M.carrier := insert_mem (powersetIn_mem P2.P_mem) (insert_mem h2M hS₀M)
  obtain ⟨θ, hθM, hθ, h1θ, hSH⟩ := exists_regular_uncountable_cardinal_with hSM
  have ht := heredCardLtIn_isTransitive hθM hθ.1
  have hS {y} (hy : y ∈ S) : y ∈ heredCardLtIn M.carrier θ := ht _ hSH hy
  have h0S : S₀ ⊆ S := fun _ hy ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hy)
  have hc : IsCountableIn M.carrier S₀ :=
    isCountableIn_insert P2.P_mem h₁ (isCountableIn_upair P2.le_mem hx)
  obtain ⟨i, hi, j, hj, hij, N₁, -, N₂, -, h, hhM, hN₁, hN₂, hs₁, hs₂, hiN, hjN, hiso, hhi, hfix,
    hinit, hsub⟩ := exists_isomorphic_submodels_of_ch hCH hθM hS₀M (fun _ hy ↦ hS (h0S hy)) hc
      ⟨P2.P, ZFSet.mem_insert _ _⟩ (fun _ hy ↦ ht _ (hS (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert _ _))) hy)
  have e1 : P2.P ∈ S₀ := ZFSet.mem_insert _ _
  have e2 : P2.le ∈ S₀ := ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
  have e3 : x ∈ S₀ := ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_singleton.mpr rfl))
  exact ⟨θ, N₁, N₂, h, i, j, ⟨⟨hθM, hθ, h1θ, hN₁, hN₂, hhM, hiso⟩, hS (ZFSet.mem_insert _ _),
    hs₁ e1, hs₁ e2, hs₂ e1, hs₂ e2, hfix, hinit, hi, hj, hij, hiN, hjN, hhi⟩, hs₁ e3, hs₂ e3,
    hsub⟩

/-- In a frame, the isomorphism maps the value at `i` of a common function on `ω₂` to its value
at `j`. -/
theorem Frame.map_apply {spec : CSIterSpec M (aleph2In M.carrier)} {θ N₁ N₂ h i j : ZFSet.{u}}
    (F : Frame spec θ N₁ N₂ h i j) {e : ZFSet.{u}} (he : IsFunction e)
    (hd : dom e = aleph2In M.carrier) (h₁ : e ∈ N₁) (h₂ : e ∈ N₂) :
    apply e i ∈ N₁ ∧ apply h (apply e i) = apply e j := by
  have := M.model
  have hi : i ∈ dom e := hd ▸ F.left
  have hv := elemSubmodel_apply_mem F.iso.mem F.iso.regular F.iso.left.2.2 h₁ F.left_mem he hi
  have hp := (F.iso.transfer (PureDelta0.pair_mem 0 1 2)
    (ρ := fun | 0 => i | 1 => apply e i | _ => e) (by
      rintro (_ | _ | _)
      exacts [F.left_mem, hv, h₁])).mp (pair_apply_mem he hi)
  simp only [F.map, F.fix e h₁ h₂] at hp
  exact ⟨hv, (apply_eq_of_mem he hp).symm⟩

/-- Every element of the ground model belongs to both submodels of some frame in which the iterands
satisfy the isomorphism condition for the lifted isomorphisms. -/
def HasFrames (spec : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ x ∈ M.carrier, ∃ θ N₁ N₂ h i j, Frame spec θ N₁ N₂ h i j ∧ LiftsPic spec θ N₁ N₂ h i ∧
    x ∈ N₁ ∧ x ∈ N₂ ∧ ∀ γ ∈ N₁, γ ∈ aleph2In M.carrier → γ ∈ j

/-- Under the continuum hypothesis there are frames for all iterations whose iterands satisfy the
isomorphism condition. -/
theorem AllPic.hasFrames {spec : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic spec)
    (hCH : CHIn M.carrier) : HasFrames spec := fun _ hx ↦
  let ⟨θ, N₁, N₂, h, i, j, F, hF⟩ := exists_frame hCH spec hx
  ⟨θ, N₁, N₂, h, i, j, F, hAll.lifts, hF⟩

/-- Availability of paired masters for this frame at every stage through `i`. -/
def MasterFor (spec : CSIterSpec M (aleph2In M.carrier)) (N h i : ZFSet.{u}) : Prop :=
  ∀ {α p}, α ∈ insert i i → α ∈ N → ∀ hα : α ∈ aleph2In M.carrier,
    p ∈ csIterP M spec α → p ∈ N →
      ∃ r, (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)).Le r p ∧
        IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) N r ∧
        MovesUpTo spec N h i α r

/-- Every parameter can be included in a frame admitting paired masters. -/
def HasMasters (spec : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ x ∈ M.carrier, ∃ θ N₁ N₂ h i j, Frame spec θ N₁ N₂ h i j ∧ MasterFor spec N₁ h i ∧
    x ∈ N₁ ∧ x ∈ N₂ ∧ ∀ γ ∈ N₁, γ ∈ aleph2In M.carrier → γ ∈ j

theorem HasFrames.hasMasters {spec : CSIterSpec M (aleph2In M.carrier)} (hS : HasFrames spec)
    (hprop : CSIterAllProper M spec) : HasMasters spec := by
  intro x hx
  obtain ⟨θ, N₁, N₂, h, i, j, F, hL, h⟩ := hS x hx
  exact ⟨θ, N₁, N₂, _, i, j, F, fun {_ _} ↦ F.exists_master hprop hL, h⟩

/-- Paired masters at the common cut suffice for the chain condition. -/
theorem HasMasters.hasAleph2CC {spec : CSIterSpec M (aleph2In M.carrier)}
    (hS : HasMasters spec) :
    HasKappaCC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)) (aleph2In M.carrier) := by
  have := M.model
  have hω := isOrdinal_aleph2In (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h2In := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  intro A hAM hA
  by_contra hNo
  obtain ⟨e, heM, he⟩ := hasInjectionIn_of_not_exists_lt_card h2M isCardinalIn_aleph2In hAM hNo
  obtain ⟨θ, N₁, N₂, h, i, j, F, hL, h₁, h₂, hsub⟩ := hS e heM
  have hf := isFunction_of_isFunc he.1
  have hd := dom_eq_of_isFunc he.1
  obtain ⟨hpN, hhp⟩ := F.map_apply hf hd h₁ h₂
  have hp₁A : apply e i ∈ A := apply_mem_codomain he.1 F.left
  have hp₂A : apply e j ∈ A := apply_mem_codomain he.1 F.right
  have hp₁ := hA.1 hp₁A
  have hp₂ := hA.1 hp₂A
  have hiM : i ∈ M.carrier := trans h2M F.left
  have hiIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) F.left
  have hRN := elemSubmodel_restrict_mem F.iso.mem F.iso.regular F.iso.left hpN F.left_mem
    (trans hAM hp₁A) hiM
  obtain ⟨r, hr, -, hm⟩ := hL (ZFSet.mem_insert i i) F.left_mem F.left
    (csIterP_restrict_mem spec F.ord_i hiM h2M hp₁) hRN
  have hr₂ := F.le_image hpN hp₁ hm hr
  rw [hhp] at hr₂
  have hdisj (γ) (hγ₁ : γ ∈ dom (apply e i)) (hγ₂ : γ ∈ dom (apply e j)) : γ ∈ i := by
    have hS := (mem_csIterP spec h2In).mp hp₁
    have hγN := elemSubmodel_dom_subset F.iso.mem F.iso.regular F.iso.omega F.iso.left hpN hS.1
      hS.2.2.2.1 hγ₁
    exact (F.dom_image hpN hp₁ (hhp.symm ▸ hγ₂) (hsub γ hγN (hS.2.2.1 hγ₁))).2.1
  obtain ⟨u, hu, hu₁, hu₂⟩ := csIter_disjoint_merge spec hiIn hp₁ hp₂ hr.mem_left hr hr₂ hdisj
  refine hA.2 _ hp₁A _ hp₂A (fun hEq ↦ ZFSet.mem_irrefl j ?_) ⟨u, hu, hu₁, hu₂⟩
  have hij : i = j := he.2 i F.left j F.right _ hp₂A
    (hEq ▸ pair_apply_mem hf (hd ▸ F.left)) (pair_apply_mem hf (hd ▸ F.right))
  exact hij ▸ F.lt

/-- **The `ℵ₂`-chain condition.** A countable support iteration of length `ω₂` whose iterands are
proper and satisfy the isomorphism condition in enough frames has the `ℵ₂`-chain condition. -/
theorem HasFrames.hasAleph2CC {spec : CSIterSpec M (aleph2In M.carrier)} (hS : HasFrames spec)
    (hprop : CSIterAllProper M spec) :
    HasKappaCC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)) (aleph2In M.carrier) :=
  (hS.hasMasters hprop).hasAleph2CC

/-- **The `ℵ₂`-chain condition from Shelah's isomorphism condition.** Over a model of the
continuum hypothesis, a countable support iteration of length `ω₂` whose iterands satisfy the
isomorphism condition has the `ℵ₂`-chain condition. -/
theorem csIter_hasAleph2CC (spec : CSIterSpec M (aleph2In M.carrier)) (hCH : CHIn M.carrier)
    (hAll : AllPic spec) :
    HasKappaCC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)) (aleph2In M.carrier) :=
  (hAll.hasFrames hCH).hasAleph2CC hAll.proper

end TopologyByExample.Forcing.ProperIteration
