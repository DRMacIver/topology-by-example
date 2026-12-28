/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
import TopologyByExample.Forcing.LadderRows.OffIteration
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.SouslinFree.Countable.Preserved

/-!
# Proper forcing preserves stationary sets

Let `S` be a stationary subset of `ω₁` in the ground model. In every extension by a proper poset the
set `S` is stationary: given a name for a closed unbounded set, take a submodel which contains the
name and has height in `S`, and a generic condition for it. This condition forces that the height
belongs to the closed unbounded set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {S : ZFSet.{u}}

/-- The set `C` is closed and unbounded in `w` and disjoint from `S`. -/
private def ClubOff (w C S : ZFSet.{u}) : Prop :=
  (∀ x ∈ C, x ∈ w) ∧ (∀ α ∈ w, ∃ β ∈ C, α ∈ β) ∧
    (∀ α ∈ w, (∃ x ∈ α, x ∈ w) → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C) ∧ ∀ x ∈ C, x ∉ S

private theorem pure_clubOff : PureFormula fun (_ : Set ZFSet.{u}) ρ ↦
    ClubOff (ρ 0) (ρ 1) (ρ 2) := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ClubOff (ρ 0) (ρ 1) (ρ 2) :=
    (PureDelta0.ball 1 (.mem 0 1)).and <| (PureDelta0.ball 0 (.bex 2 (.mem 1 0))).and <|
      (PureDelta0.ball 0 ((PureDelta0.bex 0 (.mem 0 2)).imp ((PureDelta0.ball 0
        (.bex 3 ((PureDelta0.mem 1 0).and (.mem 0 2)))).imp (.mem 0 2)))).and
        (PureDelta0.ball 1 (PureDelta0.mem 0 3).not)
  exact h.toPureFormula

/-- **Proper forcing preserves stationary sets.** -/
theorem IsStationaryIn.extend (hS : IsStationaryIn M.carrier S) (hSM : S ∈ M.carrier)
    (hP : IsProperIn M.carrier P) (hG : IsGeneric P G) :
    IsStationaryIn (M.extend P hG).carrier S := by
  have h1 {K} (hK : IsGeneric P K) : aleph1In (M.extend P hK).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M P hP hK
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  refine ⟨h1 hG ▸ hS.1, fun C hC hCc ↦ ?_⟩
  by_contra! hno
  obtain ⟨σ, hσ, hσn, rfl⟩ := hC
  have hch (x) : IsName P.P (check P.one x) := isName_check P.one_mem_P x
  have hcm {x} (hx : x ∈ M.carrier) : check P.one x ∈ M.carrier := check_mem P.one_mem hx
  obtain ⟨p, hp, hf⟩ := RowHitting.exists_forces hG pure_clubOff
    (ρ := fun | 0 => check P.one (aleph1In M.carrier) | 1 => σ | _ => check P.one S)
    (fun | 0 => hcm hw | 1 => hσ | _ + 2 => hcm hSM) (fun | 0 => hch _ | 1 => hσn | _ + 2 => hch _)
    (by
      simp only [Function.comp_apply, val_check hG.one_mem]
      obtain ⟨h2, h3, h4⟩ := hCc
      rw [h1 hG] at h2 h3 h4
      exact ⟨h2, h3, fun α hα ⟨x, hx, _⟩ ↦ h4 α hα fun h ↦ ZFSet.notMem_empty _ (h ▸ hx),
        fun x hx h ↦ hno x h hx⟩)
  have hpP := hG.subset hp
  have hpM := trans P.P_mem hpP
  let S₁ : ZFSet.{u} := {P.one, σ}
  let S₀ : ZFSet.{u} := insert P.P (insert P.le (insert p S₁))
  have hS₁ : S₁ ∈ M.carrier := upair_mem P.one_mem hσ
  have hS₂ := insert_mem hpM hS₁
  have hS₃ := insert_mem P.le_mem hS₂
  have hS₀ : S₀ ∈ M.carrier := insert_mem P.P_mem hS₃
  obtain ⟨θ, hθ, hr, hθ1, hH⟩ := exists_regular_uncountable_cardinal_with
    (upair_mem (powersetIn_mem P.P_mem) hS₀)
  have ht := heredCardLtIn_isTransitive hθ hr.1
  have hc : IsCountableIn M.carrier S₀ := isCountableIn_insert P.P_mem hS₃
    (isCountableIn_insert P.le_mem hS₂ (isCountableIn_insert hpM hS₁
      (isCountableIn_upair P.one_mem hσ)))
  obtain ⟨K, hK, hSK, hKS⟩ := exists_model_height hθ hr hθ1 hS₀
    (ht _ (ht _ hH (by simp))) hc hS
  have hin {x} (hx : x ∈ S₀) : x ∈ K := hSK hx
  have hPK : P.P ∈ K := hin (by simp [S₀])
  have hLK : P.le ∈ K := hin (by simp [S₀])
  have hpow := ht _ hH (show powersetIn M.carrier P.P ∈ _ by simp)
  obtain ⟨q, hq, hqp, hqK⟩ := hP θ hθ hr hθ1 hpow K hK.elem hPK hLK p hpP (hin (by simp [S₀]))
  obtain ⟨H, hH', hqH⟩ := exists_generic M P hq
  have hpH : p ∈ H := hH'.upward hqH hpP hqp
  have hm := NoNewReals.model_extend hH' (h1 hH') hK hPK hLK hpow hqK hqH
  have hh := ProperIteration.height_genericSubmodel hK hpow hPK hLK (hin (by simp [S₀, S₁]))
    hqK hH' hqH (h1 hH')
  have hC := hf H hH' hpH
  simp only [Function.comp_apply, val_check hH'.one_mem] at hC
  obtain ⟨h2, h3, h4, h5⟩ := hC
  have : TransitiveModel (M.extend P hH').carrier := (M.extend P hH').model
  have hσK : val H σ ∈ genericSubmodel P K H :=
    (mem_genericSubmodel_iff P hH'.one_mem).mpr ⟨σ, hin (by simp [S₀, S₁]), hσn, rfl⟩
  have hδ : Model.height M.carrier K ∈ aleph1In M.carrier := hS.1 hKS
  refine h5 _ (h4 _ hδ ⟨∅, ?_, zero_mem_aleph1⟩ fun β hβ ↦ ?_) hKS
  · exact ZFSet.mem_inter.mpr ⟨hK.countable_subset (hK.omega_mem hPK)
      (hasInjectionIn_refl omega_mem) ZFSet.omega_zero,
      zero_mem_aleph1⟩
  · rw [← hh] at hβ ⊢
    obtain ⟨hβK, hβ1⟩ := ZFSet.mem_inter.mp hβ
    obtain ⟨γ, hγ, hβγ⟩ := h3 β (h1 hH' ▸ hβ1)
    have hh' := heredCardLtIn_isTransitive hm.mem hm.regular.1
    obtain ⟨γ, hγK, hγ, hβγ⟩ := elemSubmodel_witness hm.elem.2.2 (φ := .and (.mem 0 1) (.mem 2 0))
      (ρ := fun | 0 => val H σ | _ => β) (fun | 0 => hσK | _ + 1 => hβK)
      ⟨γ, hh' _ (hm.elem.2.2.1 hσK) hγ, hγ, hβγ⟩
    exact ⟨γ, hγ, hβγ, ZFSet.mem_inter.mpr ⟨hγK, (h1 hH').symm ▸ h2 γ hγ⟩⟩

end TopologyByExample.Forcing
