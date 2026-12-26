/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Force
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.LaverHitting.Read
import TopologyByExample.Forcing.PPoint.LimitGeneric
import TopologyByExample.Forcing.PPoint.LimitMixture
import all TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Names for master conditions which force that trees meet a line

If in each generic extension the second forcing of a two-step iteration has a condition with a
property given by a first-order formula, then there is a single name for such a condition. We apply
this to master conditions which force that trees meet a line.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable PartitionForcing

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- **Mixing.** Conditions in the second forcing with a first-order property can be chosen by a
single name. -/
theorem exists_mixed_condition (Q : ForcedPosetData M P)
    {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) {ν : ℕ → ZFSet.{u}}
    (hν : ∀ i, ν i ∈ M.carrier) (hνn : ∀ i, IsName P.P (ν i)) {q : ZFSet.{u}} (hq : q ∈ P.P)
    (h : ∀ G (hG : IsGeneric P G), q ∈ G → ∃ y ∈ (Q.eval hG).P,
      R (M.extend P hG).carrier (envCons y (val G ∘ ν))) :
    ∃ S ∈ Q.B, ForcesMem P q S Q.qP ∧ ∀ G (hG : IsGeneric P G), q ∈ G →
      R (M.extend P hG).carrier (envCons (val G S) (val G ∘ ν)) := by
  obtain ⟨φ, hφ⟩ := hR
  let Φ r S := ForcesMem P r S Q.qP ∧ Forces P φ r (envCons S ν)
  have hm {S} (hS : S ∈ Q.B) (i : ℕ) : envCons S ν i ∈ M.carrier := by
    cases i <;> [exact trans Q.B_mem hS; exact hν _]
  have hn {S} (hS : S ∈ Q.B) (i : ℕ) : IsName P.P (envCons S ν i) := by
    cases i <;> [exact Q.B_names _ hS; exact hνn _]
  have hval (G : Set ZFSet.{u}) (S : ZFSet.{u}) :
      val G ∘ envCons S ν = envCons (val G S) (val G ∘ ν) := by
    funext i
    cases i <;> rfl
  have hi {S G} (hS : S ∈ Q.B) (hG : IsGeneric P G) :
      R (M.extend P hG).carrier (envCons (val G S) (val G ∘ ν)) ↔
        ∃ r ∈ G, Forces P φ r (envCons S ν) := by
    rw [← truth_lemma hG φ (hm hS) (hn hS), ← hval]
    exact (hφ (genericExtension M.carrier P.P G) (M.extend P hG).model.trans
      (val G ∘ envCons S ν) fun i ↦ ⟨_, hm hS i, hn hS i, rfl⟩).symm
  have hΦ : Definable2 M.carrier Φ := by
    have h1 := definable3_forcesMem P
    have h2 := Q.Q_P_mem
    have h3 := definable_forces_cons M P φ hν
    zfdef [h1, h3]
  have hd (r) (hr : r ∈ P.P) (hrq : P.Le r q) : ∃ v ∈ P.P, P.Le v r ∧ ∃ S ∈ Q.B, Φ v S := by
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hr
    obtain ⟨y, hyQ, hy⟩ := h G hG (hG.upward hrG hq hrq)
    obtain ⟨σ, hσ, hσn, hv⟩ : y ∈ (M.extend P hG).carrier := trans (Q.eval hG).P_mem hyQ
    obtain ⟨a, ha, haf⟩ := (truth_mem hG hσ Q.Q_P_mem hσn Q.Q_P_name).mp
      (by rw [hv, ← Q.eval_P hG]; exact hyQ)
    obtain ⟨S, hS, hSe⟩ := Q.B_full a (hG.subset ha) σ hσ hσn haf
    have heq : val G S = y := ((truth_eq hG (trans Q.B_mem hS) hσ (Q.B_names _ hS) hσn).mpr
      ⟨a, ha, hSe⟩).trans hv
    obtain ⟨b, hb, hf⟩ := (hi hS hG).mp (heq.symm ▸ hy)
    obtain ⟨c, hc, hcm⟩ := (truth_mem hG (trans Q.B_mem hS) Q.Q_P_mem (Q.B_names _ hS)
      Q.Q_P_name).mp (by rw [heq, ← Q.eval_P hG]; exact hyQ)
    obtain ⟨v, hv, hvr, hvb⟩ := hG.directed hrG hb
    obtain ⟨v', hv', hv'v, hvc⟩ := hG.directed hv hc
    exact ⟨v', hG.subset hv', hv'v.trans hvr, S, hS, hcm.mono hvc, Forces.mono hf (hv'v.trans hvb)⟩
  obtain ⟨A, μ, ha, haa, hspec, hpred, hμ, hμn⟩ :=
    mixName_exists M P hq Q.B_mem Q.B_names hΦ hd
  have hall {G} (hG : IsGeneric P G) (hqG : q ∈ G) : val G μ ∈ (Q.eval hG).P ∧
      R (M.extend P hG).carrier (envCons (val G μ) (val G ∘ ν)) := by
    obtain ⟨a, haG, haA⟩ := LaverHitting.generic_meets hG hqG ha haa.1 hpred
    obtain ⟨-, S, hS, hf, heq⟩ := hspec a haA
    rw [(truth_eq hG hμ (trans Q.B_mem hS) hμn (Q.B_names _ hS)).mpr ⟨a, haG, heq⟩, Q.eval_P hG]
    exact ⟨(truth_mem hG (trans Q.B_mem hS) Q.Q_P_mem (Q.B_names _ hS) Q.Q_P_name).mpr
      ⟨a, haG, hf.1⟩, (hi hS hG).mpr ⟨a, haG, hf.2⟩⟩
  have hmem : ForcesMem P q μ Q.qP :=
    (forcesMem_iff_forall_generic M P hq hμ Q.Q_P_mem hμn Q.Q_P_name).mpr fun G hG hqG ↦ by
      rw [← Q.eval_P hG]
      exact (hall hG hqG).1
  obtain ⟨S, hS, heq⟩ := Q.B_full q hq μ hμ hμn hmem
  have he (G) (hG : IsGeneric P G) (hqG : q ∈ G) : val G S = val G μ :=
    (truth_eq hG (trans Q.B_mem hS) hμ (Q.B_names _ hS) hμn).mpr ⟨q, hqG, heq⟩
  refine ⟨S, hS, ?_, fun G hG hqG ↦ he G hG hqG ▸ (hall hG hqG).2⟩
  refine (forcesMem_iff_forall_generic M P hq (trans Q.B_mem hS) Q.Q_P_mem
    (Q.B_names _ hS) Q.Q_P_name).mpr fun G hG hqG ↦ ?_
  rw [he G hG hqG, ← Q.eval_P hG]
  exact (hall hG hqG).1

open CanjarIteration in
/-- The requirements on a condition are given by a formula. -/
theorem pure_goodF : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ GoodF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)
    (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12) (ρ 13)) := by
  unfold GoodF FullF ForceMeet
  pure_terms

variable {C Ω N q t T : ZFSet.{u}} {ℓ : Line.{u}} {w₀ : Node}

/-- Good conditions can be chosen by a single name. -/
theorem exists_good_name (Q : ForcedPosetData M P) (hN : N ∈ M.carrier)
    (hC : stepSet C Ω ∈ M.carrier) (hΩ : Ω ∈ M.carrier) (hO : lineRel C ℓ ∈ M.carrier)
    (ht : t ∈ M.carrier) (htn : IsName P.P t) (hT : T ∈ M.carrier) (hTn : IsName P.P T)
    (hq : q ∈ P.P) (h : ∀ G (hG : IsGeneric P G), q ∈ G →
      ∃ y, GoodAt (Q.eval hG) C Ω (genericSubmodel P N G) ℓ (val G t) (val G T) w₀ y) :
    ∃ S ∈ Q.B, ForcesMem P q S Q.qP ∧ ∀ G (hG : IsGeneric P G), q ∈ G →
      GoodAt (Q.eval hG) C Ω (genericSubmodel P N G) ℓ (val G t) (val G T) w₀ (val G S) := by
  let ν : ℕ → ZFSet.{u} := fun
    | 0 => Q.qP
    | 1 => Q.qLe
    | 2 => genericSubmodelName P N
    | 3 => t
    | 4 => check P.one (lineRel C ℓ)
    | 5 => check P.one longRel
    | 6 => check P.one ZFSet.omega
    | 7 => T
    | 8 => check P.one (nd w₀)
    | 9 => check P.one (stepSet C Ω)
    | 10 => check P.one oneStep
    | 11 => check P.one (ZFSet.prod Ω ZFSet.omega)
    | _ => check P.one (nd [])
  have h1 : oneStep ∈ M.carrier := by
    have hA := arithClosed_reals (V := M.carrier)
    exact nodeRel_mem (by arith hA)
  have hν (i : ℕ) : ν i ∈ M.carrier := by
    have hc {x : ZFSet.{u}} (hx : x ∈ M.carrier) := check_mem P.one_mem hx
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [Q.Q_P_mem, Q.Q_le_mem, genericSubmodelName_mem P hN, ht, hc hO, hc longRel_mem,
      hc omega_mem, hT, hc (nat_mem _), hc hC, hc h1, hc (prod_mem hΩ omega_mem), hc (nat_mem _)]
  have hνn (i : ℕ) : IsName P.P (ν i) := by
    have hc (x : ZFSet.{u}) := isName_check P.one_mem_P x
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [Q.Q_P_name, Q.Q_le_name, isName_genericSubmodelName P N, htn, hc _, hc _, hc _, hTn,
      hc _, hc _, hc _, hc _, hc _]
  have key (G) (hG : IsGeneric P G) (y : ZFSet.{u}) :
      GoodAt (Q.eval hG) C Ω (genericSubmodel P N G) ℓ (val G t) (val G T) w₀ y ↔
      GoodF (envCons y (val G ∘ ν) 0) (envCons y (val G ∘ ν) 1) (envCons y (val G ∘ ν) 2)
        (envCons y (val G ∘ ν) 3) (envCons y (val G ∘ ν) 4) (envCons y (val G ∘ ν) 5)
        (envCons y (val G ∘ ν) 6) (envCons y (val G ∘ ν) 7) (envCons y (val G ∘ ν) 8)
        (envCons y (val G ∘ ν) 9) (envCons y (val G ∘ ν) 10) (envCons y (val G ∘ ν) 11)
        (envCons y (val G ∘ ν) 12) (envCons y (val G ∘ ν) 13) := by
    change _ ↔ GoodF y (val G Q.qP) (val G Q.qLe) (genericSubmodel P N G) (val G t)
      (val G (check P.one (lineRel C ℓ))) (val G (check P.one longRel))
      (val G (check P.one ZFSet.omega)) (val G T) (val G (check P.one (nd w₀)))
      (val G (check P.one (stepSet C Ω))) (val G (check P.one oneStep))
      (val G (check P.one (ZFSet.prod Ω ZFSet.omega))) (val G (check P.one (nd [])))
    simp only [val_check hG.one_mem, GoodAt, Q.eval_P, Q.eval_le]
  obtain ⟨S, hS, hf, hg⟩ := exists_mixed_condition Q pure_goodF hν hνn hq fun G hG hqG ↦ by
    obtain ⟨y, hy⟩ := h G hG hqG
    exact ⟨y, hy.1.1, (key G hG y).mp hy⟩
  exact ⟨S, hS, hf, fun G hG hqG ↦ (key G hG _).mpr (hg G hG hqG)⟩

end TopologyByExample.Forcing.PartitionTight
