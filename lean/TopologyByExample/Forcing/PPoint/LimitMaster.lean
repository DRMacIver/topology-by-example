/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitOrder
public import TopologyByExample.Forcing.PPoint.LimitReflect
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# A master condition with a conditional comparison

Check names can have any condition as their tag. This makes it possible
to request comparison with a given continuation on just the branches
that require it, keeping the original prefix on every branch.

The elementary submodel argument for check names adapts the proof in
the countable support library written by Gemini (Google's AI model)
under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N a v : ZFSet.{u}}

theorem Model.restrict_mem (h : Model M.carrier θ N) (hs : s ∈ N) (hk : k ∈ N) :
    restrict s k ∈ N :=
  elemSubmodel_restrict_mem h.mem h.regular h.elem hs hk (h.trans hs) (h.trans hk)

theorem Model.check_mem (h : Model M.carrier θ N) (ha : a ∈ N) (hs : s ∈ N) :
    check a s ∈ N := by
  have he := h.elem.2.2
  have ht := heredCardLtIn_isTransitive h.mem h.regular.1
  have hc := check_mem_heredCardLtIn h.mem h.regular h.omega (he.1 ha) (he.1 hs)
  obtain ⟨φ, hφ⟩ := pureFormula_isCheck.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)
  let ρ := fun (i : ℕ) ↦ if i = 0 then a else s
  have hρ (i) : ρ i ∈ N := by unfold ρ; split <;> assumption
  refine elemSubmodel_mem_of_unique_def he (φ := φ) hρ hc fun c hc' ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn M.carrier θ} (fun _ _ hu hv ↦ ht _ hu hv) _
    (fun i ↦ by cases i with
      | zero => exact hc'
      | succ i => exact he.1 (hρ i))]
  simp only [Function.comp_apply, envCons_zero, envCons_succ, ρ, ↓reduceIte, Nat.one_ne_zero]
  constructor
  · rintro ⟨f, _, hf, hpd, hpc⟩
    exact (apply_eq_of_mem hf.1 hpc).symm.trans (hf.apply_eq hpd)
  rintro rfl
  exact exists_checkApprox_mem_heredCardLtIn h.mem h.regular h.omega (he.1 ha) (he.1 hs)

theorem val_check_absent {G : Set ZFSet.{u}} (ha : a ∉ G) (s : ZFSet.{u}) :
    val G (check a s) = ∅ := by
  ext x
  rw [iff_false_intro (ZFSet.notMem_empty x), iff_false]
  intro hx
  obtain ⟨σ, p, hp, hg, -⟩ := mem_val.mp hx
  obtain ⟨_, -, he⟩ := mem_check.mp hp
  exact ha ((ZFSet.pair_inj.mp he).2 ▸ hg)

/-- The tail rule for the conditional name applies to every extension
whose prefix lies below the tag of the name. -/
theorem conditional_le (hs : s ∈ (P S hβ).P)
    (hcoord : CSIterCoordLe M S hk hβ q (check (restrict s k) s))
    (hv : (P S hβ).Le v q) (hvs : (P S hk).Le (restrict v k) (restrict s k)) :
    (P S hβ).Le v s := by
  refine le_of_tail hv.mem_left hs hvs ?_
  intro γ hg hnk hd hi K hK hvK
  have hγ := ZFSet.mem_insert_of_mem κ hi
  have hkg : k ⊆ γ := by
    have ho := csIter_isOrdinal S hγ
    rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal S hk) ho with h | rfl | h
    · exact ho.isTransitive _ h
    · exact fun _ hx ↦ hx
    exact (hnk h).elim
  have hvk := csIter_le_restrict_self S hk hγ hkg (res_mem hγ hv.mem_left)
  rw [restrict_restrict_of_subset hkg] at hvk
  have he := hvk.trans (lift_le hγ hkg hvs)
  have hsK : restrict s k ∈ {p | p ∈ (csIterPoset M S hk).P ∧ p ∈ K} :=
    ⟨hvs.mem_right, hK.upward hvK he.mem_right he⟩
  have hle := csIter_le_restrict S hγ hβ hv
  have hh := hcoord γ hg hnk K hK (hK.upward hvK hle.mem_right hle)
  dsimp only at hh
  rw [val_check hsK] at hh
  obtain ⟨hdq, hq⟩ := hh hd
  obtain ⟨hdv, hve⟩ := eval_le hv hg hdq hK hvK
  exact ⟨hdv, hve.trans hq⟩

/-- A master condition that respects s over each prefix compatible
with the requirement s restricted to k. -/
def Master {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (N k q s e : ZFSet.{u}) : Prop :=
  restrict e k = q ∧ IsNGenericIn V Q N e ∧
    ∀ v ∈ Q.P, Q.Le v e → Q.Le v (restrict s k) → Q.Le v s

theorem exists_master (hproper : CSIterAllProper M S)
    (h : Model M.carrier θ N)
    (hp : TransitiveModel.powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hpn : (P S hβ).P ∈ N) (hln : (P S hβ).le ∈ N)
    (hkb : k ⊆ β) (hkn : k ∈ N) (hq : IsNGenericIn M.carrier (P S hk) N q)
    (hs : s ∈ (P S hβ).P) (hsn : s ∈ N) :
    ∃ e ∈ (P S hβ).P, Master (P S hβ) N k q s e := by
  have hcheck := h.check_mem (h.restrict_mem hsn hkn) hsn
  have hval : CSIterForcesMemP M S hk hβ q (check (restrict s k) s) := by
    intro G hG _
    by_cases hg : restrict s k ∈ G
    · rw [val_check hg]
      exact ⟨hs, hg⟩
    rw [val_check_absent hg]
    have heq : restrict ∅ k = ∅ := by
      ext z
      simp only [mem_restrict, ZFSet.notMem_empty, false_and]
    rw [heq]
    exact ⟨(P S hβ).one_mem_P, hG.one_mem⟩
  obtain ⟨e, he, heq, hgen, hc⟩ := csIter_shelah_extension S hproper hβ h.mem h.regular
    h.large hp h.elem hpn hln hk hkb hkn hq.1 hq hcheck (isName_check (res_mem hk hs) s) hval
  refine ⟨e, he, heq, hgen, fun v _ hv hvs ↦ ?_⟩
  exact conditional_le hs hc hv (proj_le hk hvs (res_mem hk hs))

end TopologyByExample.Forcing.PPointLimit
