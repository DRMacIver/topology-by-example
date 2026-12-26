/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Coordinate
import TopologyByExample.Forcing.PartitionTight.ForceMix
import TopologyByExample.Forcing.PartitionTight.Tail
import TopologyByExample.Forcing.LaverHitting.Successor
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Choosing the last value by one name

Let `e` be a condition for an initial stage. If below `e` the generic set for this stage always
extends to a generic set for the successor stage which meets a given set of conditions, then there
is one name of a last value which works for all generic sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight CanjarIteration
open LaverHitting.Successor (stage steps)

/-- The property of the generic set `G`, as a formula. -/
def WorksF (G L N X K U ω bad hit A : ZFSet.{u}) : Prop :=
  (∀ x ∈ X, ∃ p ∈ N, p ∈ G ∧ ∃ d ∈ x, ZFSet.pair p d ∈ L) ∧
  (∀ F ∈ K, ∃ k ∈ ω, ∀ m ∈ ω, m ∉ k → ∀ w ∈ G, ∀ a ∈ A,
    ZFSet.pair w a ∈ bad → ZFSet.pair w (ZFSet.pair m a) ∉ F) ∧
  ∀ F ∈ U, ∀ k ∈ ω, ∃ n ∈ ω, n ∉ k ∧ ∃ b ∈ hit, ∃ w ∈ G, ZFSet.pair w (ZFSet.pair n b) ∈ F

private theorem pure_worksF : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ WorksF (ρ 0) (ρ 1) (ρ 2)
    (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9)) := by
  unfold WorksF
  pure_terms

section Set

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {T : TestSystem.{u}} {R N : ZFSet.{u}}

/-- The conditions forcing a first-order property form a set of the model. -/
theorem exists_forced_set {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ)
    {ν : ℕ → ZFSet.{u}} (hν : ∀ i, ν i ∈ M.carrier) (hνn : ∀ i, IsName P.P (ν i)) :
    ∃ X ∈ M.carrier, (∀ s ∈ X, s ∈ P.P) ∧ (∀ s ∈ X, ∀ s', P.Le s' s → s' ∈ X) ∧
      ∀ G (hG : IsGeneric P G), Φ (M.extend P hG).carrier (val G ∘ ν) ↔ ∃ s ∈ G, s ∈ X := by
  obtain ⟨φ, hφ⟩ := hΦ
  have he : envCons (ν 0) (fun i ↦ ν (i + 1)) = ν := by
    funext i
    cases i <;> rfl
  have h1 := definable_forces_cons M P φ fun i ↦ hν (i + 1)
  have h2 := hν 0
  refine ⟨ZFSet.sep (fun s ↦ Forces P φ s (envCons (ν 0) fun i ↦ ν (i + 1))) P.P,
    sep_mem_of_definable (by zfdef [h1]) P.P_mem, fun s hs ↦ (ZFSet.mem_sep.mp hs).1,
    fun s hs s' h ↦ ZFSet.mem_sep.mpr ⟨h.mem_left, Forces.mono (ZFSet.mem_sep.mp hs).2 h⟩,
    fun G hG ↦ ?_⟩
  have h3 := hφ (genericExtension M.carrier P.P G) (M.extend P hG).model.trans
    (val G ∘ ν) fun i ↦ ⟨_, hν i, hνn i, rfl⟩
  refine h3.symm.trans ((truth_lemma hG φ hν hνn).trans ?_)
  rw [he]
  exact ⟨fun ⟨s, hs, h⟩ ↦ ⟨s, hs, ZFSet.mem_sep.mpr ⟨hG.subset hs, h⟩⟩,
    fun ⟨s, hs, h⟩ ↦ ⟨s, hs, (ZFSet.mem_sep.mp h).2⟩⟩

/-- The conditions forcing that the generic set works for `N` form a set of the model. -/
theorem exists_works_set {bad : ZFSet.{u} → ZFSet.{u} → Prop} (hN : N ∈ M.carrier)
    (hR : R ∈ M.carrier) (hT : T.IsIn M.carrier) (hb : Definable2 M.carrier bad) :
    ∃ X ∈ M.carrier, (∀ s ∈ X, s ∈ P.P) ∧ (∀ s ∈ X, ∀ s', P.Le s' s → s' ∈ X) ∧
      ∀ G, IsGeneric P G → (Works P T bad R N G ↔ ∃ s ∈ G, s ∈ X) := by
  have hhit := hT.hit
  have hA := hT.A
  have hB := hT.B
  have hU := hT.U
  have hP := P.P_mem
  have hL := P.le_mem
  have hle := definable_le P
  let D := ZFSet.sep (fun X ↦ ∀ r ∈ P.P, ∃ d ∈ X, P.Le d r) N
  let K := ZFSet.sep (fun F ↦ ∃ ρ ∈ R, TableR P.P P.le ZFSet.omega T.A ρ F) N
  let U := ZFSet.sep (fun F ↦ TableR P.P P.le ZFSet.omega T.B T.U F) N
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef [hle]) hN
  have hK : K ∈ M.carrier := sep_mem_of_definable (by unfold TableR; zfdef) hN
  have hU : U ∈ M.carrier := sep_mem_of_definable (by unfold TableR; zfdef) hN
  let C := ZFSet.sep (fun z ↦ ∃ w ∈ P.P, ∃ a ∈ T.A, z = ZFSet.pair w a ∧ bad w a)
    (ZFSet.prod P.P T.A)
  have hC : C ∈ M.carrier := sep_mem_of_definable (by zfdef [hb]) (prod_mem hP hA)
  have hCm {w a : ZFSet.{u}} (hw : w ∈ P.P) (ha : a ∈ T.A) : ZFSet.pair w a ∈ C ↔ bad w a := by
    constructor
    · intro h
      obtain ⟨-, w', -, a', -, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hw, ha⟩, w, hw, a, ha, rfl, h⟩
  let ν : ℕ → ZFSet.{u} := fun
    | 0 => gDot P.P P.one
    | 1 => check P.one P.le
    | 2 => check P.one N
    | 3 => check P.one D
    | 4 => check P.one K
    | 5 => check P.one U
    | 6 => check P.one ZFSet.omega
    | 7 => check P.one C
    | 8 => check P.one T.hit
    | _ => check P.one T.A
  have hν (i : ℕ) : ν i ∈ M.carrier := by
    have hc {x : ZFSet.{u}} (hx : x ∈ M.carrier) := check_mem P.one_mem hx
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [gDot_mem P, hc hL, hc hN, hc hD, hc hK, hc hU, hc omega_mem, hc hC, hc hhit, hc hA]
  have hνn (i : ℕ) : IsName P.P (ν i) := by
    have hc (x : ZFSet.{u}) := isName_check P.one_mem_P x
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [isName_gDot P.one_mem_P, hc _, hc _, hc _, hc _, hc _, hc _, hc _, hc _,
      hc _]
  obtain ⟨X, hX, h1, h2, h3⟩ := exists_forced_set (P := P) pure_worksF hν hνn
  refine ⟨X, hX, h1, h2, fun G hG ↦ Iff.trans ?_ (h3 G hG)⟩
  change _ ↔ WorksF (val G (gDot P.P P.one)) (val G (check P.one P.le)) (val G (check P.one N))
    (val G (check P.one D)) (val G (check P.one K)) (val G (check P.one U))
    (val G (check P.one ZFSet.omega)) (val G (check P.one C)) (val G (check P.one T.hit))
    (val G (check P.one T.A))
  simp only [val_check hG.one_mem, val_gDot hG.toIsFilter]
  have hg {w : ZFSet.{u}} : w ∈ genericSet P G ↔ w ∈ G := mem_genericSet hG.subset
  constructor
  · intro h
    refine ⟨fun x hx ↦ ?_, fun F hF ↦ ?_, fun F hF k hk ↦ ?_⟩
    · obtain ⟨hx, hd⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨p, hp, hpG, d, hd, hle⟩ := h.gen x hx hd
      exact ⟨p, hp, hg.mpr hpG, d, hd, hle⟩
    · obtain ⟨hF, ρ, hρ, ht⟩ := ZFSet.mem_sep.mp hF
      obtain ⟨k, hk⟩ := h.avoid ρ hρ F hF (tableR_iff.mp ht)
      refine ⟨_, zfNat_mem_omega k, fun m hm hmk w hw a ha hab hwa ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact hk m (zfNat_notMem.mp hmk) w (hg.mp hw) a hwa
        ((hCm (hG.subset (hg.mp hw)) ha).mp hab)
    · obtain ⟨hF, ht⟩ := ZFSet.mem_sep.mp hF
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨n, hn, b, hb, w, hw, hwb⟩ := h.catch_ F hF (tableR_iff.mp ht) k
      exact ⟨_, zfNat_mem_omega n, zfNat_notMem.mpr hn, b, hb, w, hg.mpr hw, hwb⟩
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun x hx hd ↦ ?_, fun ρ hρ F hF ht ↦ ?_, fun F hF ht k ↦ ?_⟩
    · obtain ⟨p, hp, hpG, d, hd, hle⟩ := h1 x (ZFSet.mem_sep.mpr ⟨hx, hd⟩)
      exact ⟨p, hp, hg.mp hpG, d, hd, hle⟩
    · obtain ⟨k, hk, h⟩ := h2 F (ZFSet.mem_sep.mpr ⟨hF, ρ, hρ, tableR_iff.mpr ht⟩)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, fun m hm w hw a hwa hab ↦
        h _ (zfNat_mem_omega m) (zfNat_notMem.mpr hm) w (hg.mpr hw) a (ht.mem hwa).2.2
          ((hCm (hG.subset hw) (ht.mem hwa).2.2).mpr hab) hwa⟩
    · obtain ⟨n, hn, hnk, b, hb, w, hw, hwb⟩ :=
        h3 F (ZFSet.mem_sep.mpr ⟨hF, tableR_iff.mpr ht⟩) _ (zfNat_mem_omega k)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, zfNat_notMem.mp hnk, b, hb, w, hg.mp hw, hwb⟩

end Set

variable {M : CTM.{u}} {κ γ e X : ZFSet.{u}} {S : CSIterSpec M κ}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ}

/-- **One name for the last value.** -/
theorem exists_last_name (he : e ∈ (stage S hγ).P) (hX : X ∈ M.carrier)
    (hXP : ∀ s ∈ X, s ∈ (P S hs).P) (h : ∀ K, IsGeneric (stage S hγ) K → e ∈ K →
      ∃ s ∈ X, γ ∈ dom s ∧ restrict s γ ∈ K) :
    ∃ σ, ZFSet.pair e σ ∈ (steps S hγ).P ∧ ∀ K, IsGeneric (stage S hγ) K → e ∈ K →
      ∃ s ∈ X, γ ∈ dom s ∧ restrict s γ ∈ K ∧ val K (apply s γ) = val K σ := by
  let Q := csIterStageQ M S hγ
  let Φ v σ := ∃ s ∈ X, ZFSet.pair γ σ ∈ s ∧ ∃ u ∈ (stage S hγ).P, u = restrict s γ ∧
    (stage S hγ).Le v u
  have hγM := csIter_mem_M S (ZFSet.mem_insert_of_mem κ hγ)
  have hPM := (stage S hγ).P_mem
  have hle := definable_le (stage S hγ)
  have hΦ : Definable2 M.carrier Φ := by zfdef [hle]
  have hcoord {s : ZFSet.{u}} (hs' : s ∈ X) (hd : γ ∈ dom s) :=
    (mem_twoStepP.mp (insert_restrict (hγ := hγ) (hXP s hs') hd).2)
  have hd (r) (hr : r ∈ (stage S hγ).P) (hre : (stage S hγ).Le r e) :
      ∃ v ∈ (stage S hγ).P, (stage S hγ).Le v r ∧ ∃ σ ∈ Q.B, Φ v σ := by
    obtain ⟨K, hK, hrK⟩ := exists_generic M (stage S hγ) hr
    obtain ⟨s, hsX, hd, hsK⟩ := h K hK (hK.upward hrK he hre)
    obtain ⟨v, hv, hvr, hvs⟩ := hK.directed hrK hsK
    exact ⟨v, hvr.mem_left, hvr, _, (hcoord hsX hd).2.1, s, hsX,
      pair_apply_mem ((mem_csIterP S hs).mp (hXP s hsX)).2.1 hd, _, hvs.mem_right, rfl, hvs⟩
  obtain ⟨A, μ, ha, haa, hspec, hpred, hμ, hμn⟩ :=
    mixName_exists M (stage S hγ) he Q.B_mem Q.B_names hΦ hd
  have hall {K} (hK : IsGeneric (stage S hγ) K) (heK : e ∈ K) :
      ∃ s ∈ X, γ ∈ dom s ∧ restrict s γ ∈ K ∧ val K (apply s γ) = val K μ := by
    obtain ⟨a, haK, haA⟩ := LaverHitting.generic_meets hK heK ha haa.1 hpred
    obtain ⟨-, σ, hσ, ⟨s, hsX, hp, _, -, rfl, hle⟩, heq⟩ := hspec a haA
    refine ⟨s, hsX, mem_dom.mpr ⟨σ, hp⟩, hK.upward haK hle.mem_right hle, ?_⟩
    rw [apply_eq_of_mem ((mem_csIterP S hs).mp (hXP s hsX)).2.1 hp]
    exact ((truth_eq hK hμ (trans Q.B_mem hσ) hμn (Q.B_names _ hσ)).mpr ⟨a, haK, heq⟩).symm
  have hmem : ForcesMem (stage S hγ) e μ Q.qP :=
    (forcesMem_iff_forall_generic M _ he hμ Q.Q_P_mem hμn Q.Q_P_name).mpr fun K hK heK ↦ by
      obtain ⟨s, hsX, hd, hsK, hv⟩ := hall hK heK
      obtain ⟨-, h1, h2⟩ := hcoord hsX hd
      rw [← hv]
      exact (truth_mem hK (trans Q.B_mem h1) Q.Q_P_mem (Q.B_names _ h1) Q.Q_P_name).mpr
        ⟨_, hsK, h2⟩
  obtain ⟨σ, hσ, heq⟩ := Q.B_full e he μ hμ hμn hmem
  have hv (K) (hK : IsGeneric (stage S hγ) K) (heK : e ∈ K) : val K σ = val K μ :=
    (truth_eq hK (trans Q.B_mem hσ) hμ (Q.B_names _ hσ) hμn).mpr ⟨e, heK, heq⟩
  refine ⟨σ, mem_twoStepP.mpr ⟨he, hσ, ?_⟩, fun K hK heK ↦ hv K hK heK ▸ hall hK heK⟩
  refine (forcesMem_iff_forall_generic M _ he (trans Q.B_mem hσ) Q.Q_P_mem (Q.B_names _ hσ)
    Q.Q_P_name).mpr fun K hK heK ↦ ?_
  rw [hv K hK heK]
  exact (forcesMem_iff_forall_generic M _ he hμ Q.Q_P_mem hμn Q.Q_P_name).mp hmem K hK heK

end TopologyByExample.Forcing.RandomGuess
