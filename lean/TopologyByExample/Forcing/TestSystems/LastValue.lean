/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TestSystems.Quotient
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.LaverHitting.Successor
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PPoint.LimitOrder
import TopologyByExample.Forcing.PartitionTight.ForceMix
import TopologyByExample.Forcing.PartitionTight.Tail
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# The last value given by the one-step property

In the generic extension by an initial stage, a table of names for the successor stage becomes a
table of names for the last iterand. We apply the one-step property to this table, and obtain a
generic set for the successor stage which works for the submodel and respects the given demands.

If below a condition `e` the generic set for the initial stage always extends to a generic set for
the successor stage which meets a given set of conditions, then there is one name of a last value
which works for all generic sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

/-! ## Choosing the last value by one name -/

section Mixing

open CanjarIteration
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

end Mixing

/-! ## Applying the one-step property -/

section OneStepProperty

open LaverHitting (prescribed)
open LaverHitting.Successor (stage steps insert_le)

variable {M : CTM.{u}} {κ γ e p r x y z Y θ N R O J I C D W E Z : ZFSet.{u}} {S : CSIterSpec M κ}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {K H G : Set ZFSet.{u}} {T : TestSystem.{u}}

/-- The table for the last iterand. -/
noncomputable def quot (Q I C Λ D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ y ∈ Q, ∃ x ∈ ZFSet.prod I C, z = ZFSet.pair y x ∧
    ∃ s, ZFSet.pair y s ∈ Λ ∧ ZFSet.pair s x ∈ D) (ZFSet.prod Q (ZFSet.prod I C))

section Quot

variable (hK : IsGeneric (stage S hγ) K) (hY : IsLast S hγ hs Y)

include hY

/-- Elements of the table for the last iterand. -/
theorem mem_quot (ht : Table (P S hs) I C W D) :
    ZFSet.pair y x ∈ quot ((csIterStageQ M S hγ).eval hK).P I C (val K Y) D ↔
      ∃ s, γ ∈ dom s ∧ restrict s γ ∈ K ∧ val K (apply s γ) = y ∧ ZFSet.pair s x ∈ D := by
  constructor
  · intro h
    obtain ⟨-, y', -, x', -, he, s, h1, h2⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, h3, h4, h5⟩ := (hY.mem_iff hK).mp h1
    exact ⟨s, h3, h4, h5, h2⟩
  · rintro ⟨s, h1, h2, rfl, h3⟩
    obtain ⟨hsP, hx⟩ := ZFSet.pair_mem_prod.mp (ht.sub h3)
    have hy := (last_le hK ((P S hs).le_refl s hsP) h1 h2).2.mem_left
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hx⟩, _, hy, _, hx, rfl, s,
      (hY.mem_iff hK).mpr ⟨hsP, h1, h2, rfl⟩, h3⟩

/-- The table for the last iterand is a table. -/
theorem quot_table (ht : Table (P S hs) I C W D) (hDM : D ∈ M.carrier) (hC : C ∈ M.carrier)
    (hI : I ∈ M.carrier) : Table ((csIterStageQ M S hγ).eval hK) I C W
      (quot ((csIterStageQ M S hγ).eval hK).P I C (val K Y) D) := by
  have mq {y x : ZFSet.{u}} := mem_quot (y := y) (x := x) hK hY ht
  have hP {s x : ZFSet.{u}} (h : ZFSet.pair s x ∈ D) : s ∈ (P S hs).P :=
    (ZFSet.pair_mem_prod.mp (ht.sub h)).1
  refine ⟨ZFSet.sep_subset, fun {y y' x} hle h ↦ ?_, fun {y x a b} h h' ↦ ?_, fun h ↦ ?_,
    fun y hy x hx ↦ ?_⟩
  · obtain ⟨s, h1, h2, rfl, h3⟩ := mq.mp h
    obtain ⟨s', h4, h5, h6, -, rfl⟩ := exists_realize hs hK hK.one_mem hle.mem_left
    obtain ⟨v, h7, -, h8, h9, -, h10⟩ := exists_common hK (hP h3) h1 h2 h4 h5 h6 hK.one_mem hle
    exact mq.mpr ⟨v, h8, h9, by rw [h10], ht.down h7 h3⟩
  · obtain ⟨s, h1, h2, rfl, h3⟩ := mq.mp h
    obtain ⟨s', h4, h5, h6, h7⟩ := mq.mp h'
    have hle := (last_le hK ((P S hs).le_refl s' (hP h7)) h4 h5).2
    rw [h6] at hle
    obtain ⟨v, h8, h9, -⟩ := exists_common hK (hP h3) h1 h2 (hP h7) h4 h5 hK.one_mem
      (h6.symm ▸ hle)
    exact ht.unique (ht.down h8 h3) (ht.down h9 h7)
  · obtain ⟨s, -, -, -, h3⟩ := mq.mp h
    exact ht.small h3
  · obtain ⟨r₁, h1, hd₁, h2, -, rfl⟩ := exists_realize hs hK hK.one_mem hy
    have hi := ZFSet.mem_insert_of_mem κ hγ
    have hγM := csIter_mem_M S hi
    have hPM := (P S hs).P_mem
    have hle := definable_le (P S hs)
    have hrM := trans hPM h1
    have hxM := trans hI hx
    obtain ⟨_, hu, ⟨s, -, hr, a, ha, h3, rfl⟩, -⟩ := hK.meets_definable_denseBelow h2
      (Q := fun u ↦ ∃ s ∈ (P S hs).P, (P S hs).Le s r₁ ∧ ∃ a ∈ C,
        ZFSet.pair s (ZFSet.pair x a) ∈ D ∧ u = restrict s γ) (by zfdef [hle])
      fun c _ hc ↦ by
        obtain ⟨r₂, h3, rfl⟩ :=
          (proj_stage S hi hs fun _ h ↦ ZFSet.mem_insert_of_mem _ h).glue h1 hc
        obtain ⟨s, a, h4, h5⟩ := ht.dense r₂ h3.mem_left x hx
        have h6 := csIter_le_restrict S hi hs h4
        exact ⟨_, h6.mem_left, h6, s, h4.mem_left, h4.trans h3, a, (ht.mem h5).2.2, h5, rfl⟩
    obtain ⟨h4, h5⟩ := last_le hK hr hd₁ hu
    exact ⟨_, a, h5, mq.mpr ⟨s, h4, hu, rfl, h3⟩⟩

end Quot

/-- A table at the stage of the generic set has a value in the extension of the submodel. -/
theorem exists_eval {P : ForcingPoset M.carrier} (hm : Model M.carrier θ N) (hPN : Has N P)
    (h0 : P.one ∈ N) (hG : IsGeneric P G)
    (m₁ : Model (M.extend P hG).carrier θ (genericSubmodel P N G)) (hI : I ∈ N) (hC : C ∈ N)
    (hE : E ∈ N) (ht : Table P I C W E) : ∃ f ∈ genericSubmodel P N G, ZFSet.IsFunc I C f ∧
      ∀ x a, ZFSet.pair x a ∈ f ↔ ∃ w ∈ G, ZFSet.pair w (ZFSet.pair x a) ∈ E := by
  have up {x : ZFSet.{u}} (hx : x ∈ N) := sub_extend hm h0 hG.one_mem hG hx
  have hg := genericSet_extend hm h0 hG.one_mem hPN.carrier hG
  have hne : ∃ a, a ∈ genericSubmodel P N G := ⟨_, hg⟩
  have hI' := up hI
  have hC' := up hC
  have hE' := up hE
  have hfm {x a : ZFSet.{u}} : ZFSet.pair x a ∈ ZFSet.sep (fun z ↦ ∃ w ∈ genericSet P G,
      ZFSet.pair w z ∈ E) (ZFSet.prod I C) ↔ ∃ w ∈ G, ZFSet.pair w (ZFSet.pair x a) ∈ E := by
    constructor
    · intro h
      obtain ⟨-, w, hw, h⟩ := ZFSet.mem_sep.mp h
      exact ⟨w, (mem_genericSet hG.subset).mp hw, h⟩
    · rintro ⟨w, hw, h⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr (ht.mem h).2, w,
        (mem_genericSet hG.subset).mpr hw, h⟩
  refine ⟨_, sep_mem_model m₁ (prod_in m₁ hI' hC') (by bdef hne),
    ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩, fun x a ↦ hfm⟩
  have hle := definable_le P
  have hCM := hm.trans hC
  have hEM := hm.trans hE
  have hxM := trans (hm.trans hI) hx
  obtain ⟨w, hw, ⟨a, -, ha⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun w ↦ ∃ a ∈ C, ZFSet.pair w (ZFSet.pair x a) ∈ E) (by zfdef) fun v hv _ ↦ by
      obtain ⟨u, a, h1, h2⟩ := ht.dense v hv x hx
      exact ⟨u, h1.mem_left, h1, a, (ht.mem h2).2.2, h2⟩
  refine ⟨a, hfm.mpr ⟨w, hw, ha⟩, fun b hb ↦ ?_⟩
  obtain ⟨w', hw', hb⟩ := hfm.mp hb
  obtain ⟨v, -, h1, h2⟩ := hG.directed hw hw'
  exact ht.unique (ht.down h2 hb) (ht.down h1 ha)

/-- A sequence of conditions below `y` interpreting the first `c` rows of a table exists in the
submodel, if there is a condition for each finite part. -/
theorem exists_interprets {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {g : ZFSet.{u}} {c : ℕ} (hm : Model V θ N) (hQ : Has N Q) (hA : T.A ∈ N) (hD : D ∈ N)
    (hg : g ∈ N) (hgf : ZFSet.IsFunc grid T.A g) (hrate : ∀ e : ℕ, ∃ ρ ∈ R, ∀ m : ℕ,
      ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat e) (zfNat m))) ∈ ρ)
    (hy : y ∈ N) (hyQ : y ∈ Q.P)
    (h : ∀ i : ℕ, ∃ v, Q.Le v y ∧ ∀ e < c, ∀ m < i, ZFSet.pair v
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
        (apply g (ZFSet.pair (zfNat e) (zfNat m)))) ∈ D) :
    ∃ r ∈ N, InterpretsR T R Q D c r g ∧ apply r (zfNat 0) = y := by
  have hne : ∃ a, a ∈ N := ⟨_, hy⟩
  have hω := omega_in hm hQ
  have hc : zfNat.{u} c ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne
    (zfNat_mem_omega c)
  have hQc := hQ.carrier
  have hQo := hQ.order
  have hgr := grid_in hm hQ
  let B := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega, ∃ v ∈ Q.P, z = ZFSet.pair i v ∧
    ZFSet.pair v y ∈ Q.le ∧ ((∀ j ∈ i, j ∉ i) → v = y) ∧
      ∀ e ∈ zfNat c, ∀ m ∈ i, ∃ a ∈ T.A, ∃ x ∈ grid, x = ZFSet.pair e m ∧
        ZFSet.pair x a ∈ g ∧ ∃ w ∈ D, ∃ b ∈ g, b = ZFSet.pair x a ∧ w = ZFSet.pair v b)
          (ZFSet.prod ZFSet.omega Q.P)
  have hB : B ∈ N := sep_mem_model hm (prod_in hm hω hQc) (by bdef hne)
  have hval (e m : ℕ) : ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
      (apply g (ZFSet.pair (zfNat e) (zfNat m))) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)
  have h00 (j : ZFSet.{u}) : j ∉ zfNat.{u} 0 := ZFSet.notMem_empty j
  have hBm {i : ℕ} {v : ZFSet.{u}} (hz : ZFSet.pair (zfNat i) v ∈ B) : Q.Le v y ∧
      (i = 0 → v = y) ∧ ∀ e < c, ∀ m < i, ZFSet.pair v (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
        (apply g (ZFSet.pair (zfNat e) (zfNat m)))) ∈ D := by
    obtain ⟨-, i', -, v', -, he, h1, h2, h3⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨h1, fun hi ↦ h2 fun j hj ↦ ?_, fun e he m hm ↦ ?_⟩
    · subst hi
      exact (h00 j hj).elim
    · obtain ⟨a, -, _, -, rfl, h4, _, h5, _, -, rfl, rfl⟩ :=
        h3 _ (zfNat_mem_iff.mpr he) _ (zfNat_mem_iff.mpr hm)
      rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) h4]
  obtain ⟨f, hf, h1, h2, h3⟩ := exists_uniformization hm hω hQc hB
  have hfB {z : ZFSet.{u}} (hz : z ∈ f) : z ∈ ZFSet.prod ZFSet.omega Q.P :=
    (ZFSet.mem_sep.mp (h1 z hz)).1
  have hff : ZFSet.IsFunc ZFSet.omega Q.P f := by
    refine ⟨fun z hz ↦ hfB hz, fun i hi ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨v, hv⟩ : ∃ v, ZFSet.pair (zfNat i) v ∈ B := by
      rcases Nat.eq_zero_or_pos i with rfl | hpos
      · exact ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hyQ⟩, _, hi, y, hyQ, rfl,
          Q.le_refl y hyQ, fun _ ↦ rfl, fun e _ m hm ↦ (h00 m hm).elim⟩⟩
      · obtain ⟨v, hv, h4⟩ := h i
        refine ⟨v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hv.mem_left⟩, _, hi, v,
          hv.mem_left, rfl, hv, fun hj ↦ ?_, fun e he m hm ↦ ?_⟩⟩
        · have := zfNat_mem_iff.mpr hpos
          exact (hj _ this this).elim
        · obtain ⟨e', he', rfl⟩ := mem_zfNat.mp he
          obtain ⟨m', hm', rfl⟩ := mem_zfNat.mp hm
          obtain ⟨h5, h6⟩ := ZFSet.pair_mem_prod.mp (hgf.1 (hval e' m'))
          exact ⟨_, h6, _, h5, rfl, hval e' m', _, h4 e' he' m' hm', _, hval e' m', rfl, rfl⟩
    obtain ⟨-, hvQ⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hv).1
    obtain ⟨w, hw, hwf⟩ := h2 _ hi v hvQ hv
    exact ⟨w, hwf, fun w' hw' ↦
      h3 _ hi _ (ZFSet.pair_mem_prod.mp (hfB hw')).2 _ hw hw' hwf⟩
  have hap (i : ℕ) := hBm (h1 _ (pair_apply_mem (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega i)))
  have h0 := (hap 0).2.1 rfl
  exact ⟨f, hf, ⟨hff, fun i ↦ h0.symm ▸ (hap i).1, hgf, hrate, fun i ↦ (hap i).2.2⟩, h0⟩

/-- **The one-step property gives a generic set at the successor stage** which works for the
submodel, contains the condition `p` if possible, and respects the demands on a table. -/
theorem exists_good_join {β₀ Bd O' : ZFSet.{u}} {h₀ : β₀ ∈ insert κ κ}
    (hBd : BadName S h₀ O' Bd) (hbγ : β₀ ⊆ γ) (E' : Ctx S hs T R O J z θ N) (hI : T.IsIn M.carrier)
    (hprop : CSIterAllProper M S) (hγN : γ ∈ N) (hK : IsGeneric (stage S hγ) K)
    (he : IsNGenericIn M.carrier (stage S hγ) N e) (heK : e ∈ K)
    (hgood : Relative.GoodAt T (BadAt β₀ Bd) R (stage S hγ) N e)
    (hstep : Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K) →
      ∃ ζ ∈ genericSubmodel (stage S hγ) N K,
        OneStepR (M.extend _ hK) (systemAt T β₀ Bd K) R
          ((csIterStageQ M S hγ).eval hK) ζ)
    {c : ℕ} (hp : p ∈ (P S hs).P) (hpN : p ∈ N) (hR : Rated R W) (hW : W ∈ N)
    (hD : Table (P S hs) grid T.A W D) (hDN : D ∈ N) (hE : Table (stage S hγ) grid T.A W E)
    (hEN : E ∈ N) (hZ : Demand (zfNat c) Z)
    (hr : Reads T.A (stage S hγ) (P S hs) γ E D (restrict p γ) p) :
    ∃ H, IsGeneric ((csIterStageQ M S hγ).eval hK) H ∧
      Works (P S hs) T (BadAt β₀ Bd) R N (join S hs K H) ∧
      (restrict p γ ∈ K → p ∈ join S hs K H) ∧
      (restrict p γ ∈ K → ∀ u ∈ K, Relative.FreeOn (stage S hγ) (BadAt β₀ Bd) E Z u →
        ∀ w ∈ join S hs K H, ∀ z ∈ Z, ∀ a, ZFSet.pair w (ZFSet.pair z a) ∈ D →
          ¬ BadAt β₀ Bd w a) := by
  classical
  let Q := csIterStageQ M S hγ
  let N₁ := genericSubmodel (stage S hγ) N K
  have hm := E'.model
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have Eγ := E'.stage hi hγs hγN
  have hPγ := Eγ.has.carrier
  have hLγ := Eγ.has.order
  have h0 : (stage S hγ).one ∈ N := elemSubmodel_empty_mem hm.mem hm.regular hm.omega
    hm.elem.2.2 ⟨_, hγN⟩
  -- The submodel in the extension by the initial stage.
  have hal : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := proper_preserves_aleph1 M _
    (csIter_isProper_of_shelahIH S hi (csIter_shelah_extension S hprop hi)) hK
  have m₁ : Model (M.extend _ hK).carrier θ N₁ :=
    NoNewReals.model_extend hK hal hm hPγ hLγ Eγ.power he heK
  obtain ⟨ζ, hζ, hstep⟩ := hstep m₁
  have up {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ N₁ := sub_extend hm h0 hK.one_mem hK hx
  obtain ⟨hb, hcN, hpow⟩ := csIter_reflect_twoStep S hm.mem hm.regular hm.omega hs E'.power hm.elem
    E'.has.carrier E'.has.order (ZFSet.mem_insert γ γ) hγN
  obtain ⟨A, haM, han, hinj, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M (stage S hγ) Q hm.mem hm.regular hm.omega hm.elem hb
  obtain ⟨L, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M (stage S hγ) Q hm.mem hm.regular hm.omega hm.elem hcN h0
      (stage S hγ).one_mem_P (stage S hγ).le_one hmem hav
  have hQ : Has N₁ (Q.eval hK) :=
    ⟨(mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨A, haN, han, hav K hK⟩,
      (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨L, hl, hln, hlv K hK⟩⟩
  have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M (stage S hγ) Q hm.mem hm.regular hm.omega
    hpow haM han hinj hmem hK m₁.regular (m₁.elem.2.2.1 hQ.carrier) (hav K hK)
  have hne : ∃ a, a ∈ N₁ := ⟨_, hQ.carrier⟩
  have hQc := hQ.carrier
  have hQo := hQ.order
  obtain ⟨o, hoN, ho⟩ := m₁.pick (sep_mem_model m₁ hQ.carrier
    (R := fun o ↦ ∀ q ∈ (Q.eval hK).P, ZFSet.pair q o ∈ (Q.eval hK).le) (by bdef hne))
    ⟨(Q.eval hK).one, ZFSet.mem_sep.mpr ⟨(Q.eval hK).one_mem_P, (Q.eval hK).le_one⟩⟩
  obtain ⟨hoQ, ho⟩ := ZFSet.mem_sep.mp ho
  obtain ⟨Y, hYN, hY⟩ := exists_last (hs := hs) hm hγN hb E'.has.carrier h0
  have hΛ : val K Y ∈ N₁ := (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨Y, hYN, hY.name, rfl⟩
  have hsys : (systemAt T β₀ Bd K).Mem N₁ :=
    ⟨up E'.sys.A, up E'.sys.W, up E'.sys.B, up E'.sys.U, up E'.sys.X⟩
  -- The tables in the extension.
  have hgN := grid_in hm E'.has
  let D' := quot (Q.eval hK).P grid T.A (val K Y) D
  have hDt : Table (Q.eval hK) grid T.A W D' :=
    quot_table hK hY hD (hm.trans hDN) hI.A (hm.trans hgN)
  have hD' : D' ∈ N₁ := by
    have h1 := up hgN
    have h2 := up E'.sys.A
    have h3 := up hDN
    have h4 := prod_in m₁ h1 h2
    have h5 := prod_in m₁ hQ.carrier h4
    have h6 := up E'.has.carrier
    have heq : D' = ZFSet.sep (fun z ↦ ∃ y ∈ (Q.eval hK).P, ∃ x ∈ ZFSet.prod grid T.A,
        z = ZFSet.pair y x ∧ ∃ s ∈ (P S hs).P, ZFSet.pair y s ∈ val K Y ∧ ZFSet.pair s x ∈ D)
          (ZFSet.prod (Q.eval hK).P (ZFSet.prod grid T.A)) := by
      ext z
      unfold D' quot
      rw [ZFSet.mem_sep, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
      · rintro ⟨y, hy, x, hx, rfl, s, h7, h8⟩
        exact ⟨y, hy, x, hx, rfl, s, (ZFSet.pair_mem_prod.mp (hD.sub h8)).1, h7, h8⟩
      · rintro ⟨y, hy, x, hx, rfl, s, -, h7, h8⟩
        exact ⟨y, hy, x, hx, rfl, s, h7, h8⟩
    rw [heq]
    exact sep_mem_model m₁ h5 (by bdef hne)
  obtain ⟨g, hg, hgf, hgm⟩ := exists_eval hm Eγ.has h0 hK m₁ hgN E'.sys.A hEN hE
  have hgv (e m : ℕ) : ∃ w ∈ K, ZFSet.pair w (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
      (apply g (ZFSet.pair (zfNat e) (zfNat m)))) ∈ E :=
    (hgm _ _).mp (pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩))
  have hrate (e : ℕ) : ∃ ρ ∈ R, ∀ m : ℕ,
      ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat e) (zfNat m))) ∈ ρ := by
    obtain ⟨ρ, hρ, h⟩ := hR _ (zfNat_mem_omega e)
    refine ⟨ρ, hρ, fun m ↦ ?_⟩
    obtain ⟨w, -, hw⟩ := hgv e m
    exact h _ _ (hE.small hw)
  -- The starting point.
  obtain ⟨y₀, hy₀, hy₀Q, hyp, hyt⟩ : ∃ y₀ ∈ N₁, y₀ ∈ (Q.eval hK).P ∧
      (restrict p γ ∈ K → γ ∈ dom p → y₀ = val K (apply p γ)) ∧
      (γ ∉ dom p → ∀ q ∈ (Q.eval hK).P, (Q.eval hK).Le q y₀) := by
    by_cases hd : restrict p γ ∈ K ∧ γ ∈ dom p
    · obtain ⟨t, ht, htn, hte⟩ := prescribed S hγ hs hm hγN hpN hp
      refine ⟨val K t, (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨t, ht, htn, rfl⟩, ?_,
        fun _ h ↦ by rw [hte h], fun h ↦ (h hd.2).elim⟩
      rw [hte hd.2]
      exact (last_le hK ((P S hs).le_refl p hp) hd.2 hd.1).2.mem_left
    · exact ⟨o, hoN, hoQ, fun h1 h2 ↦ (hd ⟨h1, h2⟩).elim, fun _ ↦ ho⟩
  let F := restrict p γ ∈ K ∧ ∃ u ∈ K, Relative.FreeOn (stage S hγ) (BadAt β₀ Bd) E Z u
  let c' := if F then c else 0
  have hcF (h : F) : c' = c := ite_eq_left h
  have hlt {e : ℕ} (h : e < c') : F ∧ e < c := by
    by_cases hF : F
    · exact ⟨hF, hcF hF ▸ h⟩
    · have h1 : c' = 0 := ite_eq_right hF
      omega
  -- Conditions deciding finite parts of the table.
  have hfin (i : ℕ) : ∃ v, (Q.eval hK).Le v y₀ ∧ ∀ e < c', ∀ m < i, ZFSet.pair v
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
        (apply g (ZFSet.pair (zfNat e) (zfNat m)))) ∈ D' := by
    by_cases hF : F
    · let j := max c i
      have hγM := csIter_mem_M S hi
      have hPM := (P S hs).P_mem
      have hle := definable_le (P S hs)
      have hpM := trans hPM hp
      have hEM := hm.trans hEN
      have hDM := hm.trans hDN
      have hAM := hI.A
      have hjM : zfNat.{u} j ∈ M.carrier := trans omega_mem (zfNat_mem_omega j)
      obtain ⟨u, hu, ⟨r', -, hrp, rfl, hag⟩, -⟩ := hK.meets_definable_denseBelow hF.1
        (Q := fun u ↦ ∃ r ∈ (P S hs).P, (P S hs).Le r p ∧ u = restrict r γ ∧
          Agree T.A E D u r (zfNat j)) (by unfold Agree; zfdef [hle]) fun v hv hvp ↦ by
            obtain ⟨r', h1, h2, h3, h4⟩ := hr _ (zfNat_mem_omega j) v hv hvp
            exact ⟨_, h3.mem_left, h3, r', h1, h2, rfl, h4⟩
      -- A stronger condition with a last value.
      have hv : ∃ s, (P S hs).Le s r' ∧ γ ∈ dom s ∧ restrict s γ ∈ K ∧
          (Q.eval hK).Le (val K (apply s γ)) y₀ := by
        by_cases hd : γ ∈ dom p
        · obtain ⟨h1, h2⟩ := last_le hK hrp hd hu
          exact ⟨r', (P S hs).le_refl r' hrp.mem_left, h1, hu, by rw [hyp hF.1 hd]; exact h2⟩
        have h1 : ∃ s, (P S hs).Le s r' ∧ γ ∈ dom s ∧ restrict s γ ∈ K := by
          by_cases hd' : γ ∈ dom r'
          · exact ⟨r', (P S hs).le_refl r' hrp.mem_left, hd', hu⟩
          obtain ⟨H, hH, -⟩ := exists_generic (M.extend _ hK) (Q.eval hK) hy₀Q
          obtain ⟨s, h1, h2, h3⟩ := exists_active (r := r') hK hH
            ⟨hrp.mem_left, hu, fun h ↦ (hd' h).elim⟩
          exact ⟨s, h2, h3, h1.2.1⟩
        obtain ⟨s, h1, h2, h3⟩ := h1
        exact ⟨s, h1, h2, h3,
          hyt hd _ (last_le hK ((P S hs).le_refl s h1.mem_left) h2 h3).2.mem_left⟩
      obtain ⟨s, h1, h2, h3, h4⟩ := hv
      refine ⟨_, h4, fun e he m hmi ↦ ?_⟩
      obtain ⟨a, -, h5, h6⟩ := hag _ (zfNat_mem_iff.mpr ((hlt he).2.trans_le (le_max_left c i)))
        _ (zfNat_mem_iff.mpr (hmi.trans_le (le_max_right c i)))
      rw [apply_eq_of_mem (isFunction_of_isFunc hgf) ((hgm _ _).mpr ⟨_, hu, h5⟩)]
      exact (mem_quot hK hY hD).mpr ⟨s, h2, h3, rfl, hD.down h1 h6⟩
    · exact ⟨y₀, (Q.eval hK).le_refl _ hy₀Q, fun e he ↦ (hF (hlt he).1).elim⟩
  obtain ⟨r, hrN, hri, hr0⟩ :=
    exists_interprets (T := systemAt T β₀ Bd K) m₁ hQ hsys.A hD' hg hgf hrate hy₀ hy₀Q hfin
  have hex (e : ℕ) : ∃ k : ℕ, e < c → ∀ m : ℕ, ZFSet.pair (zfNat e) (zfNat m) ∈ Z ↔ k ≤ m := by
    by_cases h : e < c
    · obtain ⟨k, hk, h1⟩ := hZ.bound _ (zfNat_mem_iff.mpr h)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, fun _ m ↦ (h1 _ (zfNat_mem_omega m)).trans zfNat_notMem⟩
    · exact ⟨0, fun h' ↦ (h h').elim⟩
  choose n hn using hex
  have hG₁ : GoodR (systemAt T β₀ Bd K) R N₁ := Relative.goodR_of_goodAt hm Eγ.power Eγ.has
    E'.sys hI E'.rates E'.trace hBd.definable (fun _ _ _ ↦ hBd.mono) he hgood hK heK
    fun _ ↦ (mem_systemAt_bad (T := T)).mp
  obtain ⟨y, hy, hyg, hyk⟩ := hstep m₁.mem m₁.regular (hal.symm ▸ m₁.large) hpowQ m₁.elem
    hQ.carrier hQ.order hζ hsys (up E'.rates) hG₁ hD' (up hW) hDt hR hrN hg hri
    (n := n) fun e he m hm hbad ↦ by
      obtain ⟨⟨-, u, hu, hf⟩, hec⟩ := hlt he
      obtain ⟨w, hw, hwE⟩ := hgv e m
      obtain ⟨v, hv, hvu, hvw⟩ := hK.directed hu hw
      obtain ⟨t, ht, hta⟩ := mem_systemAt_bad.mp hbad
      obtain ⟨v', -, hvv, hvt⟩ := hK.directed hv ht
      exact hf v' (hvv.trans hvu) _ ((hn e hec m).mpr hm) _ (hE.down (hvv.trans hvw) hwE)
        (hBd.mono hvt hta)
  rw [hr0] at hy
  obtain ⟨H, hH, hyH⟩ := exists_generic (M.extend _ hK) (Q.eval hK) hy.mem_left
  obtain ⟨hG₂, hkeep⟩ := hyk H hH hyH
  have hal₂ : aleph1In ((M.extend _ hK).extend _ hH).carrier = aleph1In (M.extend _ hK).carrier :=
    proper_preserves_aleph1 _ _ (hprop γ hγ K hK) hH
  have m₂ := NoNewReals.model_extend hH hal₂ m₁ hQ.carrier hQ.order hpowQ hyg hyH
  have hoH := hH.upward hH.one_mem hoQ (ho _ (Q.eval hK).one_mem_P)
  refine ⟨H, hH, works_join E' hγN hK hH hYN hY he heK m₁ hQ hoN hoH m₂ hyg hyH hbγ hG₂,
    fun hpK ↦ ⟨hp, hpK, fun hd ↦ hyp hpK hd ▸ hH.upward hyH hy₀Q hy⟩,
    fun hpK u hu hf w hw z hz a ha hbad ↦ ?_⟩
  have hF : F := ⟨hpK, u, hu, hf⟩
  obtain ⟨v, hv, hvw, hd⟩ := exists_active hK hH hw
  obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hZ.sub hz)
  obtain ⟨e, hec, rfl⟩ := mem_zfNat.mp (hZ.row _ _ hz)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  exact hkeep e ((hcF hF).symm ▸ hec) m ((hn e hec m).mp hz) _ (hv.2.2 hd) a
    ((mem_quot hK hY hD).mpr ⟨v, hd, hv.2.1, rfl, hD.down hvw ha⟩)
    (mem_systemAt_bad.mpr ⟨_, hw.2.1, (badAt_restrict hbγ).mpr hbad⟩)

end OneStepProperty

end TopologyByExample.Forcing.RandomGuess
