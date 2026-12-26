/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Invariance
public import TopologyByExample.Forcing.Capture.Models.Ready
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Realised
public import TopologyByExample.Forcing.Capture.Mixed.Final.Transfer
import TopologyByExample.Forcing.Capture.Mixed.Targets.Check
import TopologyByExample.Forcing.Examples.KappaCCPreservation
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Horizontal cardinal profile and lifting the prediction iteration

Given a ground model `M` satisfying `PowerBase M` and a generic `G` for
`symPrep M.carrier κ hκ` (`κ = ω₂^M`):

1. `M_prep = M_tok[G_prep]` is obtained from `M_even = M_tok[G_even]` by forcing
   `prep(oddSet κ)`, which adds no new countable subsets of ground sets.
2. Thus `FixedCounts M_even M_prep` holds, so the `Plan.Iter` built inside `M_even`
   by `CaptureModels.idle_runs` lifts literally to `M_prep` with the exact same
   forcing poset `I.poset`.
3. By a nice-name argument using `HasCCC` of `I.poset` in `M_prep` and `NoNew` of
   `prep(oddSet κ)` over `M_even`, every countable subset of a ground set `A ∈ M_even`
   in `M_prep[H_real]` already belongs to `M_even[H_real]` (so both extensions share
   the exact same reals, Cantor reals, and countable sequences of reals).
4. Consequently the cardinal profile (`withTree true false true true false true false false`,
   `ContinuumEqAleph2In`, and `ω₃ ↪ P(ω₁)`) transfers from `M_even[H_real]` to
   `M_prep[H_real]`, and then to `M_prep[H_hor]` via `CaptureFinal.Transfer`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureMixed CaptureStages UniverseProfile

variable {M N : CTM.{u}} {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-! ### `FixedCounts` helpers and lifting `Plan.Iter` -/

/-- `NoNew` implies `FixedCounts` between ground model and generic extension. -/
theorem fixedCounts_of_noNew {P : ForcingPoset M.carrier} (hno : NoNewReals.NoNew P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    FixedCounts M.carrier (M.extend P hG).carrier :=
  ⟨subset_genericExtension P hG.one_mem, hno G hG⟩

/-- Under `FixedCounts V W`, countable subsets of ground sets are countable in `V`. -/
theorem countable_of_fixedCounts (hf : FixedCounts V W) {A X : ZFSet.{u}}
    (hA : A ∈ V) (hX : X ∈ W) (hXA : X ⊆ A) (hc : IsCountableIn W X) :
    X ∈ V ∧ IsCountableIn V X := by
  have hXV := hf.old A hA X hX hXA hc
  refine ⟨hXV, ?_⟩
  rcases ZFSet.eq_empty_or_nonempty X with rfl | ⟨x₀, hx₀⟩
  · exact isCountableIn_empty
  · obtain ⟨g, hgW, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hX omega_mem hx₀ hc
    have hg_sub : g ⊆ ZFSet.prod ZFSet.omega A := fun z hz ↦ by
      obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hgs.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hXA hx⟩
    have hg_cnt : IsCountableIn W g := by
      let f := ZFSet.pairSep (fun z n ↦ ∃ x ∈ X, z = ZFSet.pair n x) g ZFSet.omega
      have hfm : f ∈ W := pairSep_mem (by zfdef) hgW omega_mem
      refine isCountableIn_of_hasInjectionIn hgW omega_mem ⟨f, hfm, ?_⟩
        (hasInjectionIn_refl omega_mem)
      refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ n _ h₁ h₂ ↦ ?_⟩
      · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hgs.1.1 hz)
        refine ⟨n, Filling.pair_mem_pairSep.mpr ⟨hz, hn, x, hx, rfl⟩, fun m hm ↦ ?_⟩
        obtain ⟨x', -, he⟩ := (Filling.pair_mem_pairSep.mp hm).2.2
        exact (ZFSet.pair_inj.mp he).1.symm
      · obtain ⟨x₁, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
        obtain ⟨x₂, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
        have hn := (ZFSet.pair_mem_prod.mp (hgs.1.1 hz₁)).1
        have he := (hgs.1.2 n hn).choose_spec.2
        exact congrArg (ZFSet.pair n) ((he x₁ hz₁).trans (he x₂ hz₂).symm)
    have hgV := hf.old _ (prod_mem omega_mem hA) g hgW hg_sub hg_cnt
    exact hasInjectionIn_of_hasSurjectionIn hXV omega_mem ⟨g, hgV, hgs⟩

/-- Under `FixedCounts V W`, `assignments` and `patterns` are literally equal. -/
theorem patterns_eq_of_fixedCounts (hf : FixedCounts V W) {D B : ZFSet.{u}}
    (hD : D ∈ V) (_hB : B ∈ V) (hBsub : B ⊆ assignments V D false) :
    patterns W D B false = patterns V D B false := by
  have hass : assignments W D false = assignments V D false := by
    ext s
    rw [mem_assignments (hf.sub hD), mem_assignments hD]
    constructor
    · rintro ⟨hsm, hss, hsf, hsc⟩
      have hds : dom s ⊆ D := fun x hx ↦
        let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hss hy)).1
      obtain ⟨_, hscV⟩ := countable_of_fixedCounts hf hD (dom_mem hsm) hds hsc
      have hs_cnt : IsCountableIn W s := by
        let g := ZFSet.pairSep (fun z x ↦ ∃ y ∈ ZFSet.omega, z = ZFSet.pair x y) s (dom s)
        have hgm : g ∈ W := pairSep_mem (by zfdef) hsm (dom_mem hsm)
        refine isCountableIn_of_hasInjectionIn hsm (dom_mem hsm) ⟨g, hgm, ?_⟩ hsc
        refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ x _ h₁ h₂ ↦ ?_⟩
        · obtain ⟨x, y, rfl⟩ := hsf.1 z hz
          have hy := (ZFSet.pair_mem_prod.mp (hss hz)).2
          refine ⟨x, Filling.pair_mem_pairSep.mpr ⟨hz, mem_dom.mpr ⟨y, hz⟩, y, hy, rfl⟩,
            fun x' hx' ↦ ?_⟩
          obtain ⟨y', -, he⟩ := (Filling.pair_mem_pairSep.mp hx').2.2
          exact (ZFSet.pair_inj.mp he).1.symm
        · obtain ⟨y₁, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
          obtain ⟨y₂, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
          exact congrArg (ZFSet.pair x) (hsf.2 x y₁ y₂ hz₁ hz₂)
      have hsV := hf.old _ (prod_mem hD omega_mem) s hsm hss hs_cnt
      exact ⟨hsV, hss, hsf, hscV⟩
    · rintro ⟨hsm, hss, hsf, hsc⟩
      exact ⟨hf.sub hsm, hss, hsf, ⟨hsc.choose, hf.sub hsc.choose_spec.1, hsc.choose_spec.2⟩⟩
  ext t
  simp only [patterns, ZFSet.mem_sep, hass]
  refine and_congr_right fun ht ↦ forall₂_congr fun u hu ↦ ?_
  have huW : u ∈ assignments W D false := hass.symm ▸ hBsub hu
  have htW : t ∈ assignments W D false := hass.symm ▸ ht
  exact (coherentIn_iff (hf.sub hD) htW huW).trans (coherentIn_iff hD ht (hBsub hu)).symm

/-- Under `FixedCounts V W`, a coherent pattern system lifts to `W`. -/
theorem system_lift_fixedCounts (hf : FixedCounts V W) {D B : ZFSet.{u}}
    (S : System V D B false) : System W D B false where
  coords := hf.sub S.coords
  mem := hf.sub S.mem
  sub := fun _ hs ↦ by
    have h := S.sub hs
    obtain ⟨hsm, hss, hsf, hsc⟩ := (mem_assignments S.coords).mp h
    exact (mem_assignments (hf.sub S.coords)).mpr
      ⟨hf.sub hsm, hss, hsf, ⟨hsc.choose, hf.sub hsc.choose_spec.1, hsc.choose_spec.2⟩⟩
  coh := S.coh
  cover := fun X hX hXD hc ↦ by
    obtain ⟨hXV, hcV⟩ := countable_of_fixedCounts hf S.coords hX hXD hc
    exact S.cover X hXV hXD hcV

/-- Lift a `Plan` across `FixedCounts`. -/
@[nolint defsWithUnderscore]
def plan_lift_fixedCounts (hf : FixedCounts V W) (C : Plan V false) : Plan W false where
  κ := C.κ
  B := C.B
  sys := system_lift_fixedCounts hf C.sys
  ord := C.ord

/-- Under `FixedCounts V W`, `Plan.pool` is literally unchanged. -/
theorem plan_pool_eq_fixedCounts (hf : FixedCounts V W) (C : Plan V false) (i : ZFSet.{u}) :
    (plan_lift_fixedCounts hf C).pool i = C.pool i := by
  have he : entries W false = entries V false := by
    change ZFSet.prod (letters W false) (aleph1In W) = ZFSet.prod (letters V false) (aleph1In V)
    rw [hf.aleph1]
  have hp := patterns_eq_of_fixedCounts hf C.sys.coords C.sys.mem C.sys.sub
  ext p
  rw [Plan.mem_pool, Plan.mem_pool]
  constructor
  · rintro ⟨hpm, hps, hpf, hpb, hpg⟩
    have hpc : IsCountableIn W (dom p) := by
      have hgv := ((mem_assignments (hf.sub C.sys.coords)).mp
        ((system_lift_fixedCounts hf C.sys).mem_patterns.mp hpg).1).2.2.2
      have hdv : dom (guide p (letters W false)) = dom p :=
        Plan.Valid.dom_eq ⟨hpm, hps, hpf, hpb, hpg⟩
      rwa [hdv] at hgv
    change p ⊆ ZFSet.prod C.κ (entries W false) at hps
    change guide p (letters W false) ∈ patterns W C.κ C.B false at hpg
    rw [he] at hps
    rw [hp] at hpg
    have hp_cnt : IsCountableIn W p := by
      let g := ZFSet.pairSep (fun z x ↦ ∃ y ∈ entries V false, z = ZFSet.pair x y) p (dom p)
      have hgm : g ∈ W := pairSep_mem (by
        have heV := hf.sub (entries_mem (V := V) false); zfdef) hpm (dom_mem hpm)
      refine isCountableIn_of_hasInjectionIn hpm (dom_mem hpm) ⟨g, hgm, ?_⟩ hpc
      refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ x _ h₁ h₂ ↦ ?_⟩
      · obtain ⟨x, y, rfl⟩ := hpf.1 z hz
        have hy := (ZFSet.pair_mem_prod.mp (hps hz)).2
        refine ⟨x, Filling.pair_mem_pairSep.mpr ⟨hz, mem_dom.mpr ⟨y, hz⟩, y, hy, rfl⟩,
          fun x' hx' ↦ ?_⟩
        obtain ⟨y', -, he'⟩ := (Filling.pair_mem_pairSep.mp hx').2.2
        exact (ZFSet.pair_inj.mp he').1.symm
      · obtain ⟨y₁, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
        obtain ⟨y₂, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
        exact congrArg (ZFSet.pair x) (hpf.2 x y₁ y₂ hz₁ hz₂)
    have hpV := hf.old _ (prod_mem C.sys.coords (entries_mem false)) p hpm hps hp_cnt
    exact ⟨hpV, hps, hpf, hpb, hpg⟩
  · rintro ⟨hpm, hps, hpf, hpb, hpg⟩
    exact ⟨hf.sub hpm, he.symm ▸ hps, hpf, hpb, hp.symm ▸ hpg⟩

/-- Under `FixedCounts V W`, `Plan.Valid` is equivalent. -/
theorem plan_valid_iff_fixedCounts (hf : FixedCounts V W) (C : Plan V false)
    {i p : ZFSet.{u}} :
    (plan_lift_fixedCounts hf C).Valid i p ↔ C.Valid i p := by
  rw [← Plan.mem_pool, ← Plan.mem_pool, plan_pool_eq_fixedCounts hf C i]

/-- Under `FixedCounts V W`, a `Plan.Iter` lifts literally with the exact same poset. -/
theorem iter_lift_fixedCounts (hf : FixedCounts V W) {C : Plan V false} {f i : ZFSet.{u}}
    (I : C.Iter f i) : (plan_lift_fixedCounts hf C).Iter f i := by
  have he : entries W false = entries V false := by
    change ZFSet.prod (letters W false) (aleph1In W) = ZFSet.prod (letters V false) (aleph1In V)
    rw [hf.aleph1]
  have h1 : aleph1In W = aleph1In V := hf.aleph1
  refine ⟨hf.sub I.mem, I.ord, I.sub, hf.sub I.book, I.fn, I.domain, fun j hj ↦ ?_⟩
  have L := I.laws j hj
  refine ⟨fun u e hu ha ↦ L.refl ((plan_valid_iff_fixedCounts hf C).mp hu) (he ▸ ha),
    fun u e₁ e₂ e₃ hu ha hb hc h₁ h₂ ↦
      L.trans ((plan_valid_iff_fixedCounts hf C).mp hu) (he ▸ ha) (he ▸ hb) (he ▸ hc) h₁ h₂,
    fun u v e₁ e₂ hu hv huv ha hb h ↦
      L.mono ((plan_valid_iff_fixedCounts hf C).mp hu) ((plan_valid_iff_fixedCounts hf C).mp hv)
        huv (he ▸ ha) (he ▸ hb) h,
    fun n ξ η hn hξ hη ↦ ?_⟩
  obtain ⟨ζ, hζ, h⟩ := L.meet hn (h1 ▸ hξ) (h1 ▸ hη)
  refine ⟨ζ, h1.symm ▸ hζ, fun u hu ↦ h u ?_⟩
  rwa [← plan_pool_eq_fixedCounts hf C j]

/-- The poset of the lifted iteration equals the lifted poset. -/
theorem iter_poset_lift_fixedCounts (hf : FixedCounts V W) {C : Plan V false} {f i : ZFSet.{u}}
    (I : C.Iter f i) :
    (iter_lift_fixedCounts hf I).poset = I.poset.lift hf.sub := by
  have hP : (iter_lift_fixedCounts hf I).poset.P = (I.poset.lift hf.sub).P :=
    plan_pool_eq_fixedCounts hf C i
  have hL : (iter_lift_fixedCounts hf I).poset.le = (I.poset.lift hf.sub).le := by
    ext z
    change z ∈ ZFSet.pairSep (Extends f) ((plan_lift_fixedCounts hf C).pool i)
        ((plan_lift_fixedCounts hf C).pool i) ↔
      z ∈ ZFSet.pairSep (Extends f) (C.pool i) (C.pool i)
    rw [plan_pool_eq_fixedCounts hf C i]
  have h1 : (iter_lift_fixedCounts hf I).poset.one = (I.poset.lift hf.sub).one := rfl
  cases hA : (iter_lift_fixedCounts hf I).poset
  cases hB : I.poset.lift hf.sub
  simp only [hA, hB] at hP hL h1
  subst hP; subst hL; subst h1; rfl

/-! ### Nice-name preservation across `NoNew` followed by a ccc forcing -/

/-- Helper: `c = check u x` is definable when `u ∈ V`. -/
private theorem definable_check_eq {u : ZFSet.{u}} (hu : u ∈ V) :
    Definable2 V (fun c x ↦ c = check u x) := by
  obtain ⟨φ, hφ⟩ := CaptureMarks.checked_any.{u}
  refine ⟨φ.reindex (fun | 0 => 0 | 1 => 1 | _ => 2),
    fun _ ↦ u, fun _ ↦ hu, fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  let η : ℕ → ZFSet.{u} := fun | 0 => ρ 0 | 1 => u | _ => ρ 1
  have hcomp : interleave ρ (fun _ ↦ u) ∘ (fun | 0 => 0 | 1 => 1 | _ => 2) = η := by
    funext i; rcases i with _ | _ | _ | i <;> simp [interleave, η]
  rw [hcomp]
  exact (hφ V η
    (fun i ↦ by rcases i with _ | _ | i <;> [exact hρ 0; exact hu; exact hρ 1])).symm

/-- Helper: the formula asserting `σ` is a total single-valued relation from `ω` to `A`. -/
private def funcFormula : ZFFormula :=
  let sv : ZFFormula :=
    ZFFormula.not (.ex (.and (.mem 0 1) (.ex (.and (.mem 0 3) (.ex (.and (.mem 0 4)
      (.and (ZFFormula.not (.eq 1 0))
        (.ex (.and (.isPair 3 2 0) (.ex (.and (.isPair 4 2 0)
          (.and (.mem 1 7) (.mem 0 7)))))))))))))
  let tot : ZFFormula :=
    ZFFormula.not (.ex (.and (.mem 0 1) (ZFFormula.not (.ex (.and (.mem 0 3)
      (.ex (.and (.isPair 2 1 0) (.mem 0 6))))))))
  sv.and tot

/-- Semantics of `funcFormula` in any transitive model. -/
private theorem realize_funcFormula {U : Set ZFSet.{u}} [TransitiveModel U]
    {w A g : ZFSet.{u}} (hw : w ∈ U) (hA : A ∈ U) :
    Realize U funcFormula (fun | 0 => w | 1 => A | _ => g) ↔
      (∀ n ∈ w, ∀ a₁ ∈ A, ∀ a₂ ∈ A,
        ZFSet.pair n a₁ ∈ g → ZFSet.pair n a₂ ∈ g → a₁ = a₂) ∧
      (∀ n ∈ w, ∃ a ∈ A, ZFSet.pair n a ∈ g) := by
  simp only [funcFormula, realize_and, realize_not, realize_ex, realize_mem, realize_eq,
    envCons_zero, envCons_succ]
  refine and_congr ?_ ?_
  · constructor
    · intro h n hn a₁ ha₁ a₂ ha₂ h₁ h₂
      by_contra hne
      have hp1 := pair_mem (trans hw hn) (trans hA ha₁)
      have hp2 := pair_mem (trans hw hn) (trans hA ha₂)
      exact h ⟨n, trans hw hn, hn, a₁, trans hA ha₁, ha₁, a₂, trans hA ha₂, ha₂, hne,
        ZFSet.pair n a₁, hp1, (ZFFormula.realize_isPair trans hp1).mpr rfl,
        ZFSet.pair n a₂, hp2, (ZFFormula.realize_isPair trans hp2).mpr rfl, h₁, h₂⟩
    · rintro h ⟨n, -, hn, a₁, -, ha₁, a₂, -, ha₂, hne, z₁, hz1U, hz₁, z₂, hz2U, hz₂, h₁, h₂⟩
      have e₁ : z₁ = ZFSet.pair n a₁ := (ZFFormula.realize_isPair trans hz1U).mp hz₁
      have e₂ : z₂ = ZFSet.pair n a₂ := (ZFFormula.realize_isPair trans hz2U).mp hz₂
      exact hne (h n hn a₁ ha₁ a₂ ha₂ (e₁ ▸ h₁) (e₂ ▸ h₂))
  · constructor
    · intro h n hn
      by_contra hno
      refine h ⟨n, trans hw hn, hn, fun h' ↦ ?_⟩
      obtain ⟨a, -, ha, z, hzU, hz, hm⟩ := h'
      have e : z = ZFSet.pair n a := (ZFFormula.realize_isPair trans hzU).mp hz
      exact hno ⟨a, ha, e ▸ hm⟩
    · rintro h ⟨n, -, hn, hno⟩
      obtain ⟨a, ha, hm⟩ := h n hn
      have hp := pair_mem (trans hw hn) (trans hA ha)
      exact hno ⟨a, trans hA ha, ha, ZFSet.pair n a, hp,
        (ZFFormula.realize_isPair trans hp).mpr rfl, hm⟩

/-- Helper: the countable union `{(n, p) | n ∈ ω, p ∈ apply F n}` of countable antichains
is countable. -/
private theorem indexed_antichains_countable {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hcc : HasCCC N.carrier Q) {F : ZFSet.{u}} (hFN : F ∈ N.carrier)
    (hFanti : ∀ n ∈ ZFSet.omega, apply F n ∈ antichainsIn N.carrier Q) :
    let Up := ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega, ∃ p ∈ apply F n, w = ZFSet.pair n p)
      (ZFSet.prod ZFSet.omega Q.P)
    Up ∈ N.carrier ∧ IsCountableIn N.carrier Up := by
  have hwN : ZFSet.omega ∈ N.carrier := omega_mem
  have hQP := Q.P_mem
  let Up := ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega, ∃ p ∈ apply F n, w = ZFSet.pair n p)
    (ZFSet.prod ZFSet.omega Q.P)
  have hUpm : Up ∈ N.carrier := by
    have hdef : Definable1 N.carrier (fun w ↦ ∃ n ∈ ZFSet.omega, ∃ An ∈ N.carrier,
        An = apply F n ∧ ∃ p ∈ An, w = ZFSet.pair n p) := by
      zfdef [CaptureIteration.apply_def (V := N.carrier)]
    exact sep_mem_of_definable (hdef.of_iff fun _ _ ↦
      exists_congr fun n ↦ and_congr_right fun hn ↦
        ⟨fun ⟨_, _, he, p, hp, hw⟩ ↦ ⟨p, he ▸ hp, hw⟩,
          fun ⟨p, hp, hw⟩ ↦ ⟨_, apply_mem hFN (trans hwN hn), rfl, p, hp, hw⟩⟩)
      (prod_mem hwN hQP)
  have hdef : Definable2 N.carrier (fun n S ↦ S = ZFSet.prod {n} (apply F n)) := by
    have h : Definable2 N.carrier (fun n S ↦ ∃ An ∈ N.carrier, An = apply F n ∧
        ∀ w ∈ N.carrier, w ∈ S ↔ ∃ p ∈ An, w = ZFSet.pair n p) := by
      zfdef [CaptureIteration.apply_def (V := N.carrier)]
    refine h.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = ZFSet.prod {ρ 0} (apply F (ρ 0))
    constructor
    · rintro ⟨_, -, rfl, hiff⟩
      ext w; by_cases hw : w ∈ N.carrier
      · rw [hiff w hw, ZFSet.mem_prod]
        exact ⟨fun ⟨p, hp, he⟩ ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, p, hp, he⟩,
          fun ⟨_, ha, p, hp, he⟩ ↦ ⟨p, hp, ZFSet.mem_singleton.mp ha ▸ he⟩⟩
      · exact ⟨fun h' ↦ (hw (trans (hρ 1) h')).elim,
          fun h' ↦ (hw (trans (prod_mem (singleton_mem (hρ 0)) (apply_mem hFN (hρ 0))) h')).elim⟩
    · intro he; rw [he]
      exact ⟨_, apply_mem hFN (hρ 0), rfl, fun w _ ↦ by
        rw [ZFSet.mem_prod]
        exact ⟨fun ⟨_, ha, p, hp, he'⟩ ↦ ⟨p, hp, ZFSet.mem_singleton.mp ha ▸ he'⟩,
          fun ⟨p, hp, he'⟩ ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, p, hp, he'⟩⟩⟩
  obtain ⟨R, hRm, hRiff⟩ := replacement_of_definable hdef hwN fun n hn ↦
    ⟨ZFSet.prod {n} (apply F n),
      ⟨prod_mem (singleton_mem (trans hwN hn)) (apply_mem hFN (trans hwN hn)), rfl⟩,
      fun _ h ↦ h.2⟩
  let G := ZFSet.pairSep (fun n S ↦ S = ZFSet.prod {n} (apply F n)) ZFSet.omega R
  have hGm : G ∈ N.carrier := pairSep_mem hdef hwN hRm
  have hGfunc : ZFSet.omega.IsFunc R G := ⟨Filling.pairSep_subset, fun n hn ↦
    ⟨ZFSet.prod {n} (apply F n), Filling.pair_mem_pairSep.mpr
      ⟨hn, (hRiff _).mpr ⟨prod_mem (singleton_mem (trans hwN hn))
        (apply_mem hFN (trans hwN hn)), n, hn, rfl⟩, rfl⟩,
      fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hGpair {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
      ZFSet.pair n (ZFSet.prod {n} (apply F n)) ∈ G :=
    Filling.pair_mem_pairSep.mpr
      ⟨hn, (hRiff _).mpr ⟨prod_mem (singleton_mem (trans hwN hn))
        (apply_mem hFN (trans hwN hn)), n, hn, rfl⟩, rfl⟩
  have hUp_eq : Up = ZFSet.sUnion (ran G) := by
    ext w; rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨_, n, hn, p, hp, rfl⟩
      exact ⟨ZFSet.prod {n} (apply F n), mem_ran.mpr ⟨n, hGpair hn⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hp⟩⟩
    · rintro ⟨S, hS, hwS⟩
      obtain ⟨n, hn⟩ := mem_ran.mp hS
      obtain ⟨hnw, -, rfl⟩ := Filling.pair_mem_pairSep.mp hn
      obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hwS
      have han : a = n := ZFSet.mem_singleton.mp ha
      subst han
      have hpP := ((mem_antichainsIn Q).mp (hFanti a hnw)).2.1 hp
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hnw, hpP⟩, a, hnw, p, hp, rfl⟩
  refine ⟨hUpm, ?_⟩
  change IsCountableIn N.carrier Up
  rw [hUp_eq]
  have hpair_cnt : HasInjectionIn N.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega :=
    CapturePatterns.size_product 0 hwN hwN (hasInjectionIn_refl hwN) (hasInjectionIn_refl hwN)
  exact hasInjectionIn_sUnion_of_indexed_countable hwN hpair_cnt hGm
    (isFunction_of_isFunc hGfunc) (dom_eq_of_isFunc hGfunc) fun n hn ↦ by
      rw [apply_eq_of_mem (isFunction_of_isFunc hGfunc) (hGpair hn)]
      have hcnt := hcc _ ((mem_antichainsIn Q).mp (hFanti n hn)).1
        ((mem_antichainsIn Q).mp (hFanti n hn)).2
      have hAn := apply_mem hFN (trans hwN hn)
      have hpr := prod_mem (singleton_mem (trans hwN hn)) hAn
      refine isCountableIn_of_hasInjectionIn hpr hAn
        ⟨ZFSet.pairSep (fun w p ↦ w = ZFSet.pair n p) (ZFSet.prod {n} (apply F n)) (apply F n),
          pairSep_mem (by have hnN := trans hwN hn; zfdef) hpr hAn,
          ⟨Filling.pairSep_subset, fun w hw ↦ ?_⟩,
          fun _ _ _ _ p _ h₁ h₂ ↦ (Filling.pair_mem_pairSep.mp h₁).2.2.trans
            (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩ hcnt
      obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hw
      have han : a = n := ZFSet.mem_singleton.mp ha
      subst han
      exact ⟨p, Filling.pair_mem_pairSep.mpr ⟨hw, hp, rfl⟩,
        fun p' hp' ↦ (ZFSet.pair_inj.mp (Filling.pair_mem_pairSep.mp hp').2.2).2.symm⟩

/-- Helper: surject `Up` onto a nice name `τ_nice` to prove `τ_nice` is countable. -/
private theorem nice_name_countable {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    {A F σ p₀ checkA τ_nice Up : ZFSet.{u}}
    (hAN : A ∈ N.carrier) (_hFN : F ∈ N.carrier) (hσN : σ ∈ N.carrier)
    (_hcheckA_N : checkA ∈ N.carrier) (hcheckA_sub : ∀ x ∈ A, check Q.one x ∈ checkA)
    (hτ_nice_N : τ_nice ∈ N.carrier) (hUpm : Up ∈ N.carrier)
    (hUp_cnt : IsCountableIn N.carrier Up)
    (hUp_eq : Up = ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega, ∃ p ∈ apply F n, w = ZFSet.pair n p)
      (ZFSet.prod ZFSet.omega Q.P))
    (hτ_eq : τ_nice = ZFSet.pairSep (fun c p ↦
      ∃ a ∈ A, c = check Q.one a ∧
      ∃ n ∈ ZFSet.omega, p ∈ apply F n ∧ ForcesMem Q p (check Q.one (ZFSet.pair n a)) σ)
      checkA Q.P)
    (hFrel : ∀ n ∈ ZFSet.omega, ∀ p ∈ apply F n,
      p ∈ Q.P ∧ Q.Le p p₀ ∧ ∃ a ∈ A, ForcesMem Q p (check Q.one (ZFSet.pair n a)) σ)
    (h_uniq : ∀ {p : ZFSet.{u}}, p ∈ Q.P → Q.Le p p₀ →
      ∀ {n a₁ a₂ : ZFSet.{u}}, n ∈ ZFSet.omega → a₁ ∈ A → a₂ ∈ A →
        ForcesMem Q p (check Q.one (ZFSet.pair n a₁)) σ →
        ForcesMem Q p (check Q.one (ZFSet.pair n a₂)) σ → a₁ = a₂) :
    IsCountableIn N.carrier τ_nice := by
  have hwN : ZFSet.omega ∈ N.carrier := omega_mem
  have hQP := Q.P_mem
  have hQ1 := Q.one_mem
  have hfm := definable3_forcesMem Q
  have hckN := definable_check_eq (V := N.carrier) hQ1
  have hfn_def : Definable2 N.carrier (fun w z ↦
      ∃ n ∈ ZFSet.omega, ∃ p ∈ Q.P, ∃ a ∈ A,
        w = ZFSet.pair n p ∧ z = ZFSet.pair (check Q.one a) p ∧
        ForcesMem Q p (check Q.one (ZFSet.pair n a)) σ) := by
    have h : Definable2 N.carrier (fun w z ↦
        ∃ n ∈ ZFSet.omega, ∃ p ∈ Q.P, ∃ a ∈ A,
          ∃ c ∈ N.carrier, c = check Q.one a ∧
          ∃ d ∈ N.carrier, d = check Q.one (ZFSet.pair n a) ∧
          w = ZFSet.pair n p ∧ z = ZFSet.pair c p ∧ ForcesMem Q p d σ) := by
      zfdef [hfm, hckN]
    refine h.of_iff fun _ _ ↦ exists_congr fun n ↦ and_congr_right fun hn ↦
      exists_congr fun p ↦ and_congr_right fun _ ↦ exists_congr fun a ↦
      and_congr_right fun ha ↦
      ⟨fun ⟨_, _, hc, _, _, hd, hw, hz, hf⟩ ↦ ⟨hw, hc ▸ hz, hd ▸ hf⟩,
       fun ⟨hw, hz, hf⟩ ↦ ⟨_, check_mem hQ1 (trans hAN ha), rfl,
         _, check_mem hQ1 (pair_mem (trans hwN hn) (trans hAN ha)), rfl, hw, hz, hf⟩⟩
  let surj := ZFSet.pairSep (fun w z ↦
    ∃ n ∈ ZFSet.omega, ∃ p ∈ Q.P, ∃ a ∈ A,
      w = ZFSet.pair n p ∧ z = ZFSet.pair (check Q.one a) p ∧
      ForcesMem Q p (check Q.one (ZFSet.pair n a)) σ) Up τ_nice
  have hsm : surj ∈ N.carrier := pairSep_mem hfn_def hUpm hτ_nice_N
  refine isCountableIn_of_hasSurjectionIn hτ_nice_N hUpm ⟨surj, hsm, ?_, ?_⟩ hUp_cnt
  · refine ⟨Filling.pairSep_subset, fun w hw ↦ ?_⟩
    rw [hUp_eq] at hw
    obtain ⟨_, n, hn, p, hpF, rfl⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨hpP, hpp₀, a, haA, hfa⟩ := hFrel n hn p hpF
    have hz : ZFSet.pair (check Q.one a) p ∈ τ_nice := by
      rw [hτ_eq]
      exact Filling.pair_mem_pairSep.mpr
        ⟨hcheckA_sub a haA, hpP, a, haA, rfl, n, hn, hpF, hfa⟩
    refine ⟨ZFSet.pair (check Q.one a) p,
      Filling.pair_mem_pairSep.mpr ⟨hUp_eq.symm ▸ hw, hz, n, hn, p, hpP, a, haA, rfl, rfl, hfa⟩,
      fun z' hz' ↦ ?_⟩
    obtain ⟨n', hn', p', -, a', ha'A, hw', rfl, hf'⟩ := (Filling.pair_mem_pairSep.mp hz').2.2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hw'
    rw [h_uniq hpP hpp₀ hn ha'A haA hf' hfa]
  · intro z hz
    have hz' := hτ_eq ▸ hz
    obtain ⟨c, -, p, hpP, rfl, a, haA, rfl, n, hn, hpF, hfa⟩ := ZFSet.mem_pairSep.mp hz'
    have hw : ZFSet.pair n p ∈ Up := by
      rw [hUp_eq]
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hpP⟩, n, hn, p, hpF, rfl⟩
    exact ⟨ZFSet.pair n p, hw,
      Filling.pair_mem_pairSep.mpr ⟨hw, hz, n, hn, p, hpP, a, haA, rfl, rfl, hfa⟩⟩

/-- Helper: `{check P.one a | a ∈ A}` belongs to `M`. -/
private theorem check_image_mem {M : CTM.{u}} {P : ForcingPoset M.carrier} {A : ZFSet.{u}}
    (hA : A ∈ M.carrier) : ZFSet.range (fun a : A ↦ check P.one a.val) ∈ M.carrier := by
  have hckM := definable_check_eq (V := M.carrier) P.one_mem
  have hckM' : Definable2 M.carrier (fun x c ↦ c = check P.one x) :=
    (hckM.reindex (fun | 0 => 1 | 1 => 0 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨R, hRM, hRiff⟩ := replacement_of_definable hckM' hA fun a ha ↦
    ⟨check P.one a, ⟨check_mem P.one_mem (trans hA ha), rfl⟩, fun _ h ↦ h.2⟩
  have heq : ZFSet.range (fun a : A ↦ check P.one a.val) = R := by
    ext c; rw [ZFSet.mem_range, hRiff]
    exact ⟨fun ⟨⟨a, ha⟩, he⟩ ↦ ⟨he ▸ check_mem P.one_mem (trans hA ha), a, ha, he.symm⟩,
      fun ⟨_, a, ha, he⟩ ↦ ⟨⟨a, ha⟩, he.symm⟩⟩
  rwa [heq]

/-- Helper: flattening a sequence of functions `ω → ω^ω` stays inside the model. -/
private theorem flat_seq_mem {U : Set ZFSet.{u}} [TransitiveModel U]
    {X g : ZFSet.{u}} (hX : X ∈ U) (hg : g ∈ U) :
    ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega,
      w = ZFSet.pair (ZFSet.pair n k) v ∧ ∃ x ∈ X, ZFSet.pair n x ∈ g ∧ ZFSet.pair k v ∈ x)
      (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega) ∈ U := by
  have hω : ZFSet.omega ∈ U := omega_mem
  have hd : Definable1 U fun w ↦ ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega,
      ∃ q ∈ U, q = ZFSet.pair n k ∧ w = ZFSet.pair q v ∧
      ∃ x ∈ X, ZFSet.pair n x ∈ g ∧ ZFSet.pair k v ∈ x := by zfdef
  exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
    exists_congr fun n ↦ and_congr_right fun hn ↦ exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun v ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, hq, hw, hx⟩ ↦ ⟨hq ▸ hw, hx⟩,
        fun ⟨hw, hx⟩ ↦ ⟨ZFSet.pair n k, pair_mem (trans hω hn) (trans hω hk), rfl, hw, hx⟩⟩)
    (prod_mem (prod_mem hω hω) hω)

/-- Helper: pick a countable maximal antichain `apply F n` deciding some `a ∈ A` at `n`. -/
private theorem choose_deciding_antichains {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    {A σ p₀ : ZFSet.{u}} (hAN : A ∈ N.carrier) (hσN : σ ∈ N.carrier) (hp₀N : p₀ ∈ N.carrier) :
    let Dof (n : ZFSet.{u}) :=
      ZFSet.sep (fun p ↦ Q.Le p p₀ ∧ ∃ a ∈ A, ForcesMem Q p (check Q.one (ZFSet.pair n a)) σ) Q.P
    ∃ F ∈ N.carrier, ∃ B ∈ N.carrier, ZFSet.omega.IsFunc B F ∧
      ∀ n ∈ ZFSet.omega,
        apply F n ∈ antichainsIn N.carrier Q ∧ apply F n ⊆ Dof n ∧
        ∀ d ∈ Dof n, ∃ q ∈ apply F n, Q.Compat d q := by
  have hwN : ZFSet.omega ∈ N.carrier := omega_mem
  have hQP := Q.P_mem
  have hQL := Q.le_mem
  have hQ1 := Q.one_mem
  have hfm := definable3_forcesMem Q
  have hckN := definable_check_eq (V := N.carrier) hQ1
  let Dof (n : ZFSet.{u}) :=
    ZFSet.sep (fun p ↦ Q.Le p p₀ ∧ ∃ a ∈ A, ForcesMem Q p (check Q.one (ZFSet.pair n a)) σ) Q.P
  let Rant (n C : ZFSet.{u}) : Prop :=
    C ∈ antichainsIn N.carrier Q ∧ C ⊆ Dof n ∧ ∀ d ∈ Dof n, ∃ q ∈ C, Q.Compat d q
  have hDof_m {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : Dof n ∈ N.carrier := by
    have hnN : n ∈ N.carrier := trans hwN hn
    have hdef : Definable1 N.carrier (fun p ↦ ZFSet.pair p p₀ ∈ Q.le ∧
        ∃ a ∈ A, ∃ c ∈ N.carrier, c = check Q.one (ZFSet.pair n a) ∧ ForcesMem Q p c σ) := by
      zfdef [hfm, hckN]
    exact sep_mem_of_definable (hdef.of_iff fun _ _ ↦
      and_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
        ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
          fun hf ↦ ⟨_, check_mem hQ1 (pair_mem hnN (trans hAN ha)), rfl, hf⟩⟩) hQP
  have hRant_def : Definable2 N.carrier Rant := by
    have hAC := antichainsIn_mem Q
    have h : Definable2 N.carrier (fun n C ↦
        C ∈ antichainsIn N.carrier Q ∧
        (∀ p ∈ C, p ∈ Q.P ∧ ZFSet.pair p p₀ ∈ Q.le ∧
          ∃ a ∈ A, ∃ c ∈ N.carrier, c = check Q.one (ZFSet.pair n a) ∧ ForcesMem Q p c σ) ∧
        ∀ d ∈ Q.P, ZFSet.pair d p₀ ∈ Q.le →
          (∃ a ∈ A, ∃ c ∈ N.carrier, c = check Q.one (ZFSet.pair n a) ∧ ForcesMem Q d c σ) →
          ∃ q ∈ C, ∃ w ∈ Q.P, ZFSet.pair w d ∈ Q.le ∧ ZFSet.pair w q ∈ Q.le) := by
      zfdef [hfm, hckN]
    refine h.of_iff fun ρ hρ ↦ ?_
    refine and_congr_right fun _ ↦ and_congr ?_ ?_
    · exact forall₂_congr fun p _ ↦ by
        rw [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun a ↦
          and_congr_right fun ha ↦
            ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
              fun hf ↦ ⟨_, check_mem hQ1 (pair_mem (hρ 0) (trans hAN ha)), rfl, hf⟩⟩
    · refine ⟨fun hh d hd ↦ ?_, fun hh d hdP hdp₀ ⟨a, ha, _, _, he, hf⟩ ↦ ?_⟩
      · obtain ⟨hdP, hdp₀, a, ha, hf⟩ := ZFSet.mem_sep.mp hd
        exact hh d hdP hdp₀ ⟨a, ha, _, check_mem hQ1 (pair_mem (hρ 0) (trans hAN ha)), rfl, hf⟩
      · exact hh d (ZFSet.mem_sep.mpr ⟨hdP, hdp₀, a, ha, he ▸ hf⟩)
  obtain ⟨B, hBN, hBcov⟩ := collection_of_definable hRant_def hwN fun n hn ↦ by
    obtain ⟨C, hCant, hCD, hCmax⟩ := exists_max_antichain_in_subset Q (hDof_m hn) ZFSet.sep_subset
    exact ⟨C, ((mem_antichainsIn Q).mp hCant).1, hCant, hCD, hCmax⟩
  obtain ⟨F, hFN, hFfunc, hFrel⟩ := exists_selector_of_definable hwN hBN hRant_def hBcov
  exact ⟨F, hFN, B, hBN, hFfunc, hFrel⟩

/-- If `M ⊆ N` adds no new countable subsets of ground sets, `P ∈ M` is ccc in `N`,
and `H` is generic for `P.lift hMN` over `N`, then every countable subset of a set `A ∈ M`
living in `N[H]` already lives in `M[H]`. -/
theorem nice_name_noNew (hMN : FixedCounts M.carrier N.carrier) (P : ForcingPoset M.carrier)
    (hcc : HasCCC N.carrier (P.lift hMN.sub)) {H : Set ZFSet.{u}}
    (hH : IsGeneric (P.lift hMN.sub) H) :
    ∀ A ∈ M.carrier, ∀ X ∈ (N.extend (P.lift hMN.sub) hH).carrier,
      X ⊆ A → IsCountableIn (N.extend (P.lift hMN.sub) hH).carrier X →
      X ∈ (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier := by
  have hHM := CaptureMixed.generic_down hMN.sub hH
  let Q := P.lift hMN.sub
  let ME := (M.extend P hHM).carrier
  let : TransitiveModel ME := (M.extend P hHM).model
  let NE := (N.extend Q hH).carrier
  let : TransitiveModel NE := (N.extend Q hH).model
  intro A hA X hX hXA hXc
  rcases ZFSet.eq_empty_or_nonempty X with rfl | ⟨x₀, hx₀⟩
  · exact empty_mem ME
  obtain ⟨g, hgNE, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hX omega_mem hx₀ hXc
  obtain ⟨σ, hσN, hσName, rfl⟩ := hgNE
  have hckN := definable_check_eq (V := N.carrier) Q.one_mem
  have hN_NE : N.carrier ⊆ NE := subset_genericExtension Q hH.one_mem
  have hAN := hMN.sub hA
  have hwN : ZFSet.omega ∈ N.carrier := omega_mem
  have hQP := Q.P_mem
  have hQL := Q.le_mem
  have hQ1 := Q.one_mem
  -- Find `p₀ ∈ H` forcing `σ` is a total single-valued function `ω → A`.
  let ρσ : ℕ → ZFSet.{u} := fun | 0 => check Q.one ZFSet.omega | 1 => check Q.one A | _ => σ
  have hρσM : ∀ i, ρσ i ∈ N.carrier := fun i ↦ by
    rcases i with _ | _ | i <;>
      [exact check_mem hQ1 hwN; exact check_mem hQ1 hAN; exact hσN]
  have hρσN : ∀ i, IsName Q.P (ρσ i) := fun i ↦ by
    rcases i with _ | _ | i <;>
      [exact isName_check Q.one_mem_P _; exact isName_check Q.one_mem_P _; exact hσName]
  have hsv_raw : Realize NE funcFormula (val H ∘ ρσ) := by
    have hcomp : val H ∘ ρσ = fun | 0 => ZFSet.omega | 1 => A | _ => val H σ := by
      funext i
      rcases i with _ | _ | i
      · exact val_check hH.one_mem ZFSet.omega
      · exact val_check hH.one_mem A
      · rfl
    rw [hcomp]
    refine (realize_funcFormula omega_mem (hN_NE hAN)).mpr ⟨?_, ?_⟩
    · intro n hn a₁ _ a₂ _ h₁ h₂
      have he := (hgs.1.2 n hn).choose_spec.2
      exact (he a₁ h₁).trans (he a₂ h₂).symm
    · intro n hn
      obtain ⟨a, ha, -⟩ := hgs.1.2 n hn
      exact ⟨a, hXA (ZFSet.pair_mem_prod.mp (hgs.1.1 ha)).2, ha⟩
  obtain ⟨p₀, hp₀H, hp₀F⟩ := (truth_lemma hH funcFormula hρσM hρσN).mp hsv_raw
  have hp₀N : p₀ ∈ N.carrier := trans hQP (hH.subset hp₀H)
  have h_env_gen {H' : Set ZFSet.{u}} (hH' : IsGeneric Q H') (hp₀H' : p₀ ∈ H') := by
    let : TransitiveModel (N.extend Q hH').carrier := (N.extend Q hH').model
    have hsv' := (truth_lemma hH' funcFormula hρσM hρσN).mpr ⟨p₀, hp₀H', hp₀F⟩
    have hcomp : val H' ∘ ρσ = fun | 0 => ZFSet.omega | 1 => A | _ => val H' σ := by
      funext i
      rcases i with _ | _ | i
      · exact val_check hH'.one_mem ZFSet.omega
      · exact val_check hH'.one_mem A
      · rfl
    rw [hcomp] at hsv'
    exact (realize_funcFormula (U := (N.extend Q hH').carrier) omega_mem
      (subset_genericExtension Q hH'.one_mem hAN)).mp hsv'
  have h_compat_unique {p : ZFSet.{u}} (hp : p ∈ Q.P) (hpp₀ : Q.Le p p₀)
      {n a₁ a₂ : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (ha₁ : a₁ ∈ A) (ha₂ : a₂ ∈ A)
      (hf₁ : ForcesMem Q p (check Q.one (ZFSet.pair n a₁)) σ)
      (hf₂ : ForcesMem Q p (check Q.one (ZFSet.pair n a₂)) σ) : a₁ = a₂ := by
    obtain ⟨H', hH', hpH'⟩ := exists_generic N Q hp
    have hp₀H' := hH'.upward hpH' (hH.subset hp₀H) hpp₀
    have h1' : ZFSet.pair n a₁ ∈ val H' σ := by
      rw [← val_check hH'.one_mem (ZFSet.pair n a₁)]
      exact (truth_mem hH' (check_mem hQ1 (pair_mem (trans hwN hn) (trans hAN ha₁))) hσN
        (isName_check Q.one_mem_P _) hσName).mpr ⟨p, hpH', hf₁⟩
    have h2' : ZFSet.pair n a₂ ∈ val H' σ := by
      rw [← val_check hH'.one_mem (ZFSet.pair n a₂)]
      exact (truth_mem hH' (check_mem hQ1 (pair_mem (trans hwN hn) (trans hAN ha₂))) hσN
        (isName_check Q.one_mem_P _) hσName).mpr ⟨p, hpH', hf₂⟩
    exact (h_env_gen hH' hp₀H').1 n hn a₁ ha₁ a₂ ha₂ h1' h2'
  -- For each `n ∈ ω`, pick a maximal antichain `apply F n ⊆ Dof n`.
  have hfm := definable3_forcesMem Q
  let QP := Q.P
  let QL := Q.le
  let Dof (n : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun p ↦ Q.Le p p₀ ∧ ∃ a ∈ A, ForcesMem Q p (check Q.one (ZFSet.pair n a)) σ) QP
  obtain ⟨F, hFN, -, -, -, hFrel⟩ := choose_deciding_antichains (Q := Q) hAN hσN hp₀N
  -- Build `checkA ∈ M`.
  let checkA := ZFSet.range (fun a : A ↦ check Q.one a.val)
  have hcheckA_M : checkA ∈ M.carrier := check_image_mem (P := P) hA
  have hcheckA_N : checkA ∈ N.carrier := hMN.sub hcheckA_M
  let τ_nice := ZFSet.pairSep (fun c p ↦
    ∃ a ∈ A, c = check Q.one a ∧
    ∃ n ∈ ZFSet.omega, p ∈ apply F n ∧ ForcesMem Q p (check Q.one (ZFSet.pair n a)) σ)
    checkA QP
  have hτ_nice_N : τ_nice ∈ N.carrier := by
    have hdef : Definable2 N.carrier (fun c p ↦
        ∃ a ∈ A, c = check Q.one a ∧
        ∃ n ∈ ZFSet.omega, ∃ An ∈ N.carrier, An = apply F n ∧ p ∈ An ∧
        ∃ d ∈ N.carrier, d = check Q.one (ZFSet.pair n a) ∧ ForcesMem Q p d σ) := by
      zfdef [hfm, hckN, CaptureIteration.apply_def (V := N.carrier)]
    refine pairSep_mem (hdef.of_iff fun _ _ ↦ ?_) hcheckA_N hQP
    refine exists_congr fun a ↦ and_congr_right fun ha ↦ and_congr_right fun _ ↦
      exists_congr fun n ↦ and_congr_right fun hn ↦ ?_
    exact ⟨fun ⟨_, _, he, hp, _, _, hd, hf⟩ ↦ ⟨he ▸ hp, hd ▸ hf⟩,
      fun ⟨hp, hf⟩ ↦ ⟨_, apply_mem hFN (trans hwN hn), rfl, hp,
        _, check_mem hQ1 (pair_mem (trans hwN hn) (trans hAN ha)), rfl, hf⟩⟩
  -- `Up = {(n, p) | n ∈ ω, p ∈ apply F n}` is countable in `N`.
  let Up := ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega, ∃ p ∈ apply F n, w = ZFSet.pair n p)
    (ZFSet.prod ZFSet.omega QP)
  obtain ⟨hUpm, hUp_cnt⟩ := indexed_antichains_countable hcc hFN (fun n hn ↦ (hFrel n hn).1)
  have hτ_cnt : IsCountableIn N.carrier τ_nice :=
    nice_name_countable hAN hFN hσN hcheckA_N (fun a ha ↦ ZFSet.mem_range.mpr ⟨⟨a, ha⟩, rfl⟩)
      hτ_nice_N hUpm hUp_cnt rfl rfl
      (fun n hn p hp ↦ ZFSet.mem_sep.mp ((hFrel n hn).2.1 hp)) h_compat_unique
  have hτ_nice_M : τ_nice ∈ M.carrier :=
    hMN.old _ (prod_mem hcheckA_M P.P_mem) τ_nice hτ_nice_N Filling.pairSep_subset hτ_cnt
  have hτ_nice_name : IsName P.P τ_nice := isName_iff.mpr fun z hz ↦ by
    obtain ⟨c, hc, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨⟨a, _⟩, rfl⟩ := ZFSet.mem_range.mp hc
    exact ⟨check Q.one a, p, rfl, hp, isName_check Q.one_mem_P a⟩
  have hval_eq : val H τ_nice = X := by
    ext x
    rw [mem_val]
    constructor
    · rintro ⟨c, p, hcp, hpH, rfl⟩
      obtain ⟨-, -, a, ha, rfl, n, hn, -, hf⟩ := Filling.pair_mem_pairSep.mp hcp
      have hna : ZFSet.pair n a ∈ val H σ := by
        rw [← val_check hH.one_mem (ZFSet.pair n a)]
        exact (truth_mem hH (check_mem hQ1 (pair_mem (trans hwN hn) (trans hAN ha))) hσN
          (isName_check Q.one_mem_P _) hσName).mpr ⟨p, hpH, hf⟩
      rw [val_check hH.one_mem a]
      exact (ZFSet.pair_mem_prod.mp (hgs.1.1 hna)).2
    · intro hx
      obtain ⟨n, hn, hna⟩ := hgs.2 x hx
      have hxA : x ∈ A := hXA hx
      have hf_ex : ∃ q ∈ H, ForcesMem Q q (check Q.one (ZFSet.pair n x)) σ := by
        rw [← val_check hH.one_mem (ZFSet.pair n x)] at hna
        exact (truth_mem hH (check_mem hQ1 (pair_mem (trans hwN hn) (trans hAN hxA))) hσN
          (isName_check Q.one_mem_P _) hσName).mp hna
      obtain ⟨q, hqH, hfq⟩ := hf_ex
      have hmeets : ∃ p ∈ apply F n, p ∈ H := by
        let E := ZFSet.sep (fun r ↦ (∃ p ∈ apply F n, ZFSet.pair r p ∈ QL) ∨
          ¬ ∃ w ∈ QP, ZFSet.pair w r ∈ QL ∧ ZFSet.pair w p₀ ∈ QL) QP
        have hEm : E ∈ N.carrier := by
          have hAn := apply_mem hFN (trans hwN hn)
          exact sep_mem_of_definable (by zfdef) hQP
        have hEd : Q.IsDense E := fun r hr ↦ by
          by_cases hc : ∃ w ∈ QP, Q.Le w r ∧ Q.Le w p₀
          · obtain ⟨w, hwP, hwr, hwp₀⟩ := hc
            obtain ⟨H', hH', hwH'⟩ := exists_generic N Q hwP
            have hp₀H' := hH'.upward hwH' (hH.subset hp₀H) hwp₀
            obtain ⟨a, haA, hna⟩ := (h_env_gen hH' hp₀H').2 n hn
            rw [← val_check hH'.one_mem (ZFSet.pair n a)] at hna
            obtain ⟨q', hq'H', hfq'⟩ := (truth_mem hH'
              (check_mem hQ1 (pair_mem (trans hwN hn) (trans hAN haA))) hσN
              (isName_check Q.one_mem_P _) hσName).mp hna
            obtain ⟨d, hdH', hdw, hdq'⟩ := hH'.directed hwH' hq'H'
            have hdD : d ∈ Dof n := ZFSet.mem_sep.mpr
              ⟨hH'.subset hdH', hdw.trans hwp₀, a, haA, hfq'.mono hdq'⟩
            obtain ⟨p, hpA, w', hw'P, hw'd, hw'p⟩ := (hFrel n hn).2.2 d hdD
            exact ⟨w', ZFSet.mem_sep.mpr ⟨hw'P, .inl ⟨p, hpA, hw'p⟩⟩,
              hw'd.trans (hdw.trans hwr)⟩
          · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, Q.le_refl r hr⟩
        obtain ⟨r, hrH, hrE⟩ := hH.meets_dense E hEm hEd
        rcases (ZFSet.mem_sep.mp hrE).2 with ⟨p, hpA, hrp⟩ | hnc
        · exact ⟨p, hpA, hH.upward hrH (ZFSet.mem_sep.mp ((hFrel n hn).2.1 hpA)).1 hrp⟩
        · exfalso
          obtain ⟨w, hwH, hwr, hwp₀⟩ := hH.directed hrH hp₀H
          exact hnc ⟨w, hH.subset hwH, hwr, hwp₀⟩
      obtain ⟨p, hpA, hpH⟩ := hmeets
      obtain ⟨hpP, hpp₀, a, haA, hfa⟩ := ZFSet.mem_sep.mp ((hFrel n hn).2.1 hpA)
      obtain ⟨w, hwH, hwp, hwq⟩ := hH.directed hpH hqH
      have hax : a = x := h_compat_unique (hH.subset hwH) (hwp.trans hpp₀) hn haA hxA
        (hfa.mono hwp) (hfq.mono hwq)
      subst hax
      refine ⟨check Q.one a, p, Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.mem_range.mpr ⟨⟨a, haA⟩, rfl⟩, hpP, a, haA, rfl, n, hn, hpA, hfa⟩, hpH,
        val_check hH.one_mem a⟩
  rw [← hval_eq]
  exact ⟨τ_nice, hτ_nice_M, hτ_nice_name, rfl⟩

/-! ### Equality of reals and cardinal-profile transfer across `nice_name_noNew` -/

/-- Under `nice_name_noNew`, both extensions have the exact same `powersetIn _ ZFSet.omega`,
`omegaFunsIn`, `cantorRealsIn`, and countability on families of reals. -/
theorem reals_eq_of_nice_name (hMN : FixedCounts M.carrier N.carrier) (P : ForcingPoset M.carrier)
    (hcc : HasCCC N.carrier (P.lift hMN.sub)) {H : Set ZFSet.{u}}
    (hH : IsGeneric (P.lift hMN.sub) H) :
    let ME := (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier
    let NE := (N.extend (P.lift hMN.sub) hH).carrier
    powersetIn NE ZFSet.omega = powersetIn ME ZFSet.omega ∧
      omegaFunsIn NE = omegaFunsIn ME ∧
      cantorRealsIn NE = cantorRealsIn ME ∧
      ∀ X ∈ ME, X ⊆ omegaFunsIn ME → IsCountableIn NE X → IsCountableIn ME X := by
  have hHM := CaptureMixed.generic_down hMN.sub hH
  let ME := (M.extend P hHM).carrier
  let : TransitiveModel ME := (M.extend P hHM).model
  let NE := (N.extend (P.lift hMN.sub) hH).carrier
  let : TransitiveModel NE := (N.extend (P.lift hMN.sub) hH).model
  have hsub : ME ⊆ NE := fun x hx ↦ let ⟨τ, hτM, hτN, he⟩ := hx; ⟨τ, hMN.sub hτM, hτN, he⟩
  have hnn := nice_name_noNew hMN P hcc hH
  have hpow : powersetIn NE ZFSet.omega = powersetIn ME ZFSet.omega := by
    ext x
    rw [mem_powersetIn omega_mem, mem_powersetIn omega_mem]
    refine ⟨fun ⟨hxm, hxs⟩ ↦ ⟨hnn _ omega_mem x hxm hxs
      (isCountableIn_of_subset hxm omega_mem hxs (hasInjectionIn_refl omega_mem)), hxs⟩,
      fun ⟨hxm, hxs⟩ ↦ ⟨hsub hxm, hxs⟩⟩
  have hcnt_ww : IsCountableIn NE (ZFSet.prod ZFSet.omega ZFSet.omega) :=
    CapturePatterns.size_product 0 omega_mem omega_mem
      (hasInjectionIn_refl omega_mem) (hasInjectionIn_refl omega_mem)
  have hfuns : omegaFunsIn NE = omegaFunsIn ME := by
    ext f
    rw [mem_omegaFunsIn, mem_omegaFunsIn]
    refine ⟨fun ⟨hfm, hff⟩ ↦ ⟨hnn _ (prod_mem omega_mem omega_mem) f hfm hff.1
      (isCountableIn_of_subset hfm (prod_mem omega_mem omega_mem) hff.1 hcnt_ww), hff⟩,
      fun ⟨hfm, hff⟩ ↦ ⟨hsub hfm, hff⟩⟩
  have hcant : cantorRealsIn NE = cantorRealsIn ME := by
    ext f
    rw [mem_cantorRealsIn, mem_cantorRealsIn]
    have h2M : zfNat.{u} 2 ∈ M.carrier :=
      TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega 2)
    have h2NE : zfNat.{u} 2 ∈ NE :=
      TransitiveModel.trans (M := NE) omega_mem (zfNat_mem_omega 2)
    have hpr_M : ZFSet.prod ZFSet.omega (zfNat.{u} 2) ∈ M.carrier :=
      prod_mem (M := M.carrier) omega_mem h2M
    have hpr_NE : ZFSet.prod ZFSet.omega (zfNat.{u} 2) ∈ NE :=
      prod_mem (M := NE) omega_mem h2NE
    have hc2 : IsCountableIn NE (ZFSet.prod ZFSet.omega (zfNat 2)) :=
      isCountableIn_of_subset hpr_NE
        (prod_mem (M := NE) omega_mem omega_mem)
        (fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨ha, isOrdinal_omega.mem_trans hb (zfNat_mem_omega 2)⟩)
        hcnt_ww
    refine ⟨fun ⟨hfm, hff⟩ ↦ ⟨hnn _ hpr_M
      f hfm hff.1 (isCountableIn_of_subset hfm hpr_NE hff.1 hc2), hff⟩,
      fun ⟨hfm, hff⟩ ↦ ⟨hsub hfm, hff⟩⟩
  refine ⟨hpow, hfuns, hcant, fun X hXM hXsub hXcnt ↦ ?_⟩
  rcases ZFSet.eq_empty_or_nonempty X with rfl | ⟨x₀, hx₀⟩
  · exact isCountableIn_empty
  obtain ⟨g, hgNE, hgs⟩ := hasSurjectionIn_of_hasInjectionIn (hsub hXM) omega_mem hx₀ hXcnt
  let flat := ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega,
    w = ZFSet.pair (ZFSet.pair n k) v ∧ ∃ x ∈ X, ZFSet.pair n x ∈ g ∧ ZFSet.pair k v ∈ x)
    (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega)
  have hflat_NE : flat ∈ NE := flat_seq_mem (hsub hXM) hgNE
  have hflat_cnt : IsCountableIn NE flat :=
    isCountableIn_of_subset hflat_NE (prod_mem (prod_mem omega_mem omega_mem) omega_mem)
      ZFSet.sep_subset
      (CapturePatterns.size_product 0 (prod_mem (M := NE) omega_mem omega_mem) omega_mem hcnt_ww
        (hasInjectionIn_refl omega_mem))
  have hflat_ME : flat ∈ ME :=
    hnn _ (prod_mem (prod_mem omega_mem omega_mem) omega_mem) flat hflat_NE
      ZFSet.sep_subset hflat_cnt
  have hg_eq : g = ZFSet.pairSep (fun n x ↦
      ∀ k ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega,
        ZFSet.pair k v ∈ x ↔ ZFSet.pair (ZFSet.pair n k) v ∈ flat) ZFSet.omega X := by
    ext z; rw [ZFSet.mem_pairSep]
    constructor
    · intro hz
      obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hgs.1.1 hz)
      refine ⟨n, hn, x, hx, rfl, fun k hk v hv ↦ ?_⟩
      constructor
      · intro hkv
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, hv⟩, n, hn, k, hk, v, hv, rfl, x, hx, hz, hkv⟩
      · intro hfl
        obtain ⟨-, n', -, k', -, v', -, he, x', -, hx'g, hkv'⟩ := ZFSet.mem_sep.mp hfl
        obtain ⟨he1, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
        have heq := (hgs.1.2 n hn).choose_spec.2
        have hxx : x' = x := (heq x' hx'g).trans (heq x hz).symm
        exact hxx ▸ hkv'
    · rintro ⟨n, hn, x, hx, rfl, hiff⟩
      obtain ⟨y, hy, -⟩ := hgs.1.2 n hn
      have hyX := (ZFSet.pair_mem_prod.mp (hgs.1.1 hy)).2
      have hxy : x = y := by
        ext w; constructor
        · intro hw
          obtain ⟨k, hk, v, hv, rfl⟩ := ZFSet.mem_prod.mp ((mem_omegaFunsIn.mp (hXsub hx)).2.1 hw)
          have hfl := (hiff k hk v hv).mp hw
          obtain ⟨-, n', -, k', -, v', -, he, x', -, hx'g, hkv'⟩ := ZFSet.mem_sep.mp hfl
          obtain ⟨he1, rfl⟩ := ZFSet.pair_inj.mp he
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
          have hxx := ((hgs.1.2 n hn).choose_spec.2 x' hx'g).trans
            ((hgs.1.2 n hn).choose_spec.2 y hy).symm
          exact hxx ▸ hkv'
        · intro hw
          obtain ⟨k, hk, v, hv, rfl⟩ := ZFSet.mem_prod.mp ((mem_omegaFunsIn.mp (hXsub hyX)).2.1 hw)
          exact (hiff k hk v hv).mpr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, hv⟩, n, hn, k, hk, v, hv, rfl, y, hyX, hy, hw⟩)
      exact hxy ▸ hy
  have hg_ME : g ∈ ME := by
    rw [hg_eq]
    exact pairSep_mem (by zfdef) omega_mem hXM
  exact isCountableIn_of_hasSurjectionIn hXM omega_mem ⟨g, hg_ME, hgs⟩
    (hasInjectionIn_refl omega_mem)

end TopologyByExample.Forcing.CaptureSymmetry
