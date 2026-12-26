/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.ForcingModel
public import TopologyByExample.Forcing.Boolean.Elementary.GenericLift
public import TopologyByExample.Forcing.Boolean.Elementary.Relations
public import TopologyByExample.Forcing.NoNewReals.Eval
public import TopologyByExample.Forcing.Capture.Frame.Events.Boolean

/-!
# Codes for subsets in an elementary submodel

Let `S` be a set in an elementary submodel `K`. Every subset of `S` in the generic
submodel `K[G]` is given by an open code belonging to `K`. The code consists of the
pairs `(p, s)` such that `p` forces `s` into the given name.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel CaptureEvents

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K S τ x : ZFSet.{u}}

/-- The pairs of a condition and an element which it forces into the name `τ`. -/
def memberCode (P : ForcingPoset V) (S τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p s ↦ ForcesMem P p (check P.one s) τ) P.P S

theorem memberCode_code (P : ForcingPoset V) (hs : S ∈ V) (ht : τ ∈ V) :
    Code P S (memberCode P S τ) := by
  refine Code.of_pred hs ?_ fun p _ q _ h t _ he ↦ ForcesMem.mono he h
  have h : Definable2 V fun p t ↦ ∃ b ∈ V, b = check P.one t ∧ ForcesMem P p b τ := by
    zfdef [definable2_check P.one_mem, definable3_forcesMem P]
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, he, hh⟩ ↦ by rw [he] at hh; exact hh,
    fun h ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, h⟩⟩

/-- The code of a name in the submodel belongs to the submodel. -/
theorem ForcingModel.memberCode_mem {P : ForcingPoset V} (h : ForcingModel P θ K)
    (hk : IsCountableIn V K) (hs : S ∈ K) (ht : τ ∈ K) (hn : IsName P.P τ) :
    memberCode P S τ ∈ K := by
  have hm : PPointLimit.Model V θ K :=
    ⟨h.mem, h.regular, h.large, (h.toCountable hk).toIsCountableElemSubmodel⟩
  have hc : gDot S P.one ∈ K := NoNewReals.gDot_mem_model hm h.one hs
  obtain ⟨ψ, hψ⟩ := pureFormula_forcesInHTheta.{u} (.mem 0 1)
  have hd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ 3 = ZFSet.pair (ρ 2) (ρ 1) ∧ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 7 := by pure_delta0
  obtain ⟨χ, -, hχ⟩ := hd
  let sh : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 0 | _ => 6
  let l := [P.P, P.le, τ, gDot S P.one]
  have hl := h.listed (l := l) (by simp [l, h.points, h.order, ht, hc])
  have hA := h.prod_mem h.points hs
  have hD := (memberCode_code P (h.inside hs) (h.inside ht)).mem
  have hsub : memberCode P S τ ⊆ ZFSet.prod P.P S := Filling.pairSep_subset
  refine elemSubmodel_sep_mem h.elem (heredCardLtIn_isTransitive h.mem h.regular.1) hl hA
    (h.subset hD (h.member hA) hsub) hsub (φ := .ex (.ex (.ex (χ.and (ψ.reindex sh))))) ?_
  intro r hr
  obtain ⟨p, hp, s, hsS, rfl⟩ := ZFSet.mem_prod.mp hr
  have hpH := h.down (h.member h.points) hp
  have hsH := h.down (h.member hs) hsS
  have hcH : check P.one s ∈ HThetaSpace V θ := by
    have hg := h.down (h.member hc) (mem_gDot.mpr ⟨s, hsS, rfl⟩)
    exact h.down (h.down hg (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have env {a b d : ZFSet.{u}} (ha : a ∈ HThetaSpace V θ) (hb : b ∈ HThetaSpace V θ)
      (hd : d ∈ HThetaSpace V θ) (i : ℕ) :
      envCons a (envCons b (envCons d (envCons (ZFSet.pair p s) (envOfList l)))) i ∈
        HThetaSpace V θ := by
    rcases i with _ | _ | _ | _ | i
    · exact ha
    · exact hb
    · exact hd
    · exact h.down (h.member hA) hr
    exact h.member (hl i)
  have key : Realize (HThetaSpace V θ) (ψ.reindex sh) (envCons (check P.one s) (envCons s
      (envCons p (envCons (ZFSet.pair p s) (envOfList l))))) ↔
      ForcesMem P p (check P.one s) τ := by
    rw [realize_reindex]
    let ρ : ℕ → ZFSet.{u} := fun | 0 => check P.one s | _ => τ
    have := hψ h.toHThetaSize P h.power (h.member h.order) (p := p) (ρ := ρ) hpH
      (fun i ↦ by cases i <;> [exact hcH; exact h.member ht])
      (fun i ↦ by cases i <;> [exact isName_check P.one_mem_P s; exact hn])
    refine Iff.trans (iff_of_eq (congrArg _ (funext fun i ↦ ?_))) this
    rcases i with _ | _ | _ | _ | i <;> rfl
  simp only [realize_ex, realize_and]
  constructor
  · intro hm
    have hf := (Filling.pair_mem_pairSep.mp hm).2.2
    exact ⟨p, hpH, s, hsH, _, hcH, (hχ _ (fun _ _ ha hb ↦ h.down ha hb) _
      (env hcH hsH hpH)).mpr ⟨rfl, mem_gDot.mpr ⟨s, hsS, rfl⟩⟩, key.mpr hf⟩
  rintro ⟨a, ha, b, hb, d, hd, he, hf⟩
  obtain ⟨he, hg⟩ := (hχ _ (fun _ _ ha hb ↦ h.down ha hb) _ (env hd hb ha)).mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨t, -, ht⟩ := mem_gDot.mp hg
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp ht
  change d = check P.one t at h₁
  obtain rfl : s = t := h₂
  subst h₁
  exact Filling.pair_mem_pairSep.mpr ⟨hp, hsS, key.mp hf⟩

/-- Every subset of `S` in the generic submodel has an open code in the original submodel. -/
theorem ForcingModel.exists_code {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (h : ForcingModel P θ K) (hk : IsCountableIn M.carrier K) (hg : IsGeneric P G)
    (hs : S ∈ K) (hx : x ∈ genericSubmodel P K G) (hsub : x ⊆ S) :
    ∃ E ∈ K, Code P S E ∧ eval S E G = x := by
  obtain ⟨τ, ht, hn, rfl⟩ := (mem_genericSubmodel_iff P hg.one_mem).mp hx
  have hsM := h.inside hs
  have hc := memberCode_code P hsM (h.inside ht)
  refine ⟨_, h.memberCode_mem hk hs ht hn, hc, ZFSet.ext fun t ↦ ?_⟩
  have hv (hts : t ∈ S) : t ∈ val G τ ↔ Happens (memberCode P S τ) G t := by
    have := truth_mem hg (check_mem P.one_mem (trans hsM hts)) (h.inside ht)
      (isName_check P.one_mem_P t) hn
    rw [val_check hg.one_mem] at this
    refine this.trans (exists_congr fun p ↦ and_congr_right fun hp ↦ ?_)
    rw [At, memberCode, Filling.pair_mem_pairSep]
    exact ((and_iff_right (hg.subset hp)).trans (and_iff_right hts)).symm
  rw [eval, ZFSet.mem_sep]
  exact ⟨fun ⟨hts, h⟩ ↦ (hv hts).mpr h, fun h ↦ ⟨hsub h, (hv (hsub h)).mp h⟩⟩

end TopologyByExample.Forcing.Elementary
