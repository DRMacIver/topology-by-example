/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeCutBounds
public import TopologyByExample.Forcing.CaptureFinal.NoTreeUnbounded
import TopologyByExample.Forcing.CaptureFinal.NoTreeElimFinal
import TopologyByExample.Forcing.CaptureFinal.NoTreeFinal
import TopologyByExample.Forcing.CaptureFinal.NoTreePane
import TopologyByExample.Forcing.CaptureFinal.NoTreeReflect
import TopologyByExample.Forcing.CaptureFinal.Pane
import TopologyByExample.Forcing.CaptureFinal.Reflect
import TopologyByExample.Forcing.CaptureHorizontal.Guided
import TopologyByExample.Forcing.CaptureHull.Formula
import TopologyByExample.Forcing.CaptureHull.Names
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Elimination of binary Souslin trees in the final large-power model

Assembles `no_binary_souslin_tree_final` from:
- `exists_tree_name_below_cut` and `exists_nice_hor_names`
- `exists_unbounded_tree_forcing`, `exists_hor_forcing_unbounded`, and
  `forcesInHTheta_psiHor_of_unbounded`
- `exists_reflect_stage_ground`, `exists_pane_and_bounds`, and `cut_fits_and_binPairs`
- `case_marked_destroys` (Case 1)
- `sd.symmetry_with_func`, `ground_cover_three_step`, `lift_identity_bridge`,
  `bridge_maps_code_and_prev`, `bridge_maps_atCut`, `push_pair_antichain`,
  `hasCCC_fst_of_prod`, `exists_tail_uncountable_antichain`, `prod_generic_comm`,
  `generic_of_quotient_generic`, `equiv_of_same_at_cut`, and
  `bridge_fixes_binary_souslin_tree` (Case 2).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Monotonicity of `IsName` in the poset carrier. -/
private theorem isName_mono {P Q : ZFSet.{u}} (hPQ : P ⊆ Q) {σ : ZFSet.{u}} (hN : IsName P σ) :
    IsName Q σ := by
  have haux : ∀ α : ZFSet.{u}, α.IsOrdinal → ∀ a : ZFSet.{u}, a.rank < α.rank →
      IsName P a → IsName Q a :=
    ord_ind fun α hαO ih a ha_rk haN ↦ isName_iff.mpr fun z hz ↦ by
      obtain ⟨b, q, he, hq, hb⟩ := isName_iff.mp haN z hz
      have hβ : a.rank.toZFSet ∈ α := by
        rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨a.rank, ha_rk, rfl⟩
      exact ⟨b, q, he, hPQ hq, ih a.rank.toZFSet hβ b (by
        rw [Ordinal.rank_toZFSet]; exact rank_lt_of_pair_mem_left (he ▸ hz)) hb⟩
  exact haux (insert σ.rank.toZFSet σ.rank.toZFSet)
    (ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)) σ (by
      rw [ZFSet.rank_insert, max_eq_left (Order.le_succ _), Ordinal.rank_toZFSet]
      exact Order.lt_succ σ.rank) hN

/-- Equality of `CTM`s with the same underlying carrier set. -/
private theorem ctm_ext {A B : CTM.{u}} (h : A.carrier = B.carrier) : A = B := by
  cases A; cases B; congr

/-- Restriction of a `P`-name preserves evaluation along a `Cut`-restricted generic. -/
private theorem val_cut_eq {V : Set ZFSet.{u}} [TransitiveModel V]
    {P Q : ForcingPoset V} (c : Cut P Q) {H : Set ZFSet.{u}} {σ : ZFSet.{u}}
    (hN : IsName P.P σ) : val H σ = val (part P H) σ := by
  have _ := c
  have haux : ∀ α : ZFSet.{u}, α.IsOrdinal → ∀ a : ZFSet.{u}, a.rank < α.rank →
      IsName P.P a → val H a = val (part P H) a :=
    ord_ind fun α hαO ih a ha_rk haN ↦ ZFSet.ext fun y ↦ by
      simp only [mem_val, mem_part]; constructor
      · rintro ⟨b, q, hbq, hqH, rfl⟩
        obtain ⟨_, _, he, hqP, hbN⟩ := isName_iff.mp haN _ hbq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        have hβ : a.rank.toZFSet ∈ α := by
          rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨a.rank, ha_rk, rfl⟩
        exact ⟨b, q, hbq, ⟨hqP, hqH⟩, (ih a.rank.toZFSet hβ b (by
          rw [Ordinal.rank_toZFSet]; exact rank_lt_of_pair_mem_left hbq) hbN).symm⟩
      · rintro ⟨b, q, hbq, ⟨_, hqH⟩, rfl⟩
        obtain ⟨_, _, he, _, hbN⟩ := isName_iff.mp haN _ hbq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        have hβ : a.rank.toZFSet ∈ α := by
          rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨a.rank, ha_rk, rfl⟩
        exact ⟨b, q, hbq, hqH, ih a.rank.toZFSet hβ b (by
          rw [Ordinal.rank_toZFSet]; exact rank_lt_of_pair_mem_left hbq) hbN⟩
  exact haux (insert σ.rank.toZFSet σ.rank.toZFSet)
    (ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)) σ (by
      rw [ZFSet.rank_insert, max_eq_left (Order.le_succ _), Ordinal.rank_toZFSet]
      exact Order.lt_succ σ.rank) hN

/-- Helper: `IsBinarySouslinTreeIn` descends along `V ⊆ W` when `aleph1In V = aleph1In W`. -/
private theorem binary_souslin_descend {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] {T : ZFSet.{u}}
    (hVW : V ⊆ W) (h1 : aleph1In V = aleph1In W)
    (_hTV : T ∈ V) (hTW : IsBinarySouslinTreeIn W T) :
    IsBinarySouslinTreeIn V T := by
  refine ⟨fun t ht ↦ by rw [h1]; exact hTW.1 t ht, hTW.2.1,
    fun t ht β hβ ↦ hTW.2.2.1 t ht β hβ,
    fun t ht b hb ↦ hTW.2.2.2.1 t ht b hb,
    fun t ht β hβ hsub ↦ hTW.2.2.2.2.1 t ht β (h1 ▸ hβ) hsub,
    fun A hAV hAT hanti ↦ ?_⟩
  by_contra hunc
  have h1A : HasInjectionIn V (aleph1In V) A :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hAV omega_mem hunc
  have h1AW : HasInjectionIn W (aleph1In W) A := h1 ▸ HasInjectionIn.in_larger_model h1A hVW
  have hAω : HasInjectionIn W A ZFSet.omega.{u} := hTW.2.2.2.2.2 A (hVW hAV) hAT hanti
  exact not_hasInjectionIn_cardSuccIn (M := W) omega_mem
    (hasInjectionIn_trans aleph1In_mem (hVW hAV) omega_mem h1AW hAω)

/-- Helper: a finite set of members of `M` belongs to `M` and injects into `aleph1In M`. -/
private theorem list_set_mem_small (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ X ∈ M.carrier, (∀ x ∈ l, x ∈ X) ∧ HasInjectionIn M.carrier X (aleph1In M.carrier) := by
  let : TransitiveModel M.carrier := M.model
  induction l with
  | nil => exact ⟨∅, empty_mem _, fun _ h ↦ (List.not_mem_nil h).elim,
      hasInjectionIn_trans (empty_mem _) omega_mem aleph1In_mem isCountableIn_empty
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)⟩
  | cons a t ih =>
    obtain ⟨X, hXM, hXt, hXsz⟩ := ih fun x hx ↦ hl x (List.mem_cons_of_mem a hx)
    have haM : a ∈ M.carrier := hl a (List.mem_cons_self ..)
    have h1 := hasInjectionIn_trans (singleton_mem haM) omega_mem aleph1In_mem
      (isCountableIn_singleton haM) (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    have hun := union_size_aleph1 (singleton_mem haM) hXM h1 hXsz
    have heq : ({a} : ZFSet.{u}) ∪ X = insert a X :=
      ZFSet.ext fun y ↦ by simp [ZFSet.mem_union, ZFSet.mem_singleton, ZFSet.mem_insert_iff]
    refine ⟨insert a X, insert_mem haM hXM, fun x hx ↦ ?_, heq ▸ hun⟩
    rcases List.mem_cons.mp hx with rfl | hxt
    · exact ZFSet.mem_insert _ X
    · exact ZFSet.mem_insert_of_mem _ (hXt x hxt)

/-- Helper: any `CaptureHull.Bridge` preserves `IsName`. -/
private theorem bridge_maps_isName {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] {θ K P τ : ZFSet.{u}}
    (b : Bridge V W θ K) (hPK : P ∈ K) (hτK : τ ∈ K) (hN : IsName P τ) :
    IsName (b.map P) (b.map τ) := by
  obtain ⟨φN, hφN⟩ := CaptureHull.name_test.{u}
  have h1 : Realize (space V θ) φN (fun | 0 => P | _ => τ) := by
    rw [hφN (space V θ) (fun _ _ ha hb ↦ b.source.down ha hb) _
      (fun i ↦ by cases i <;> [exact b.source.member hPK; exact b.source.member hτK])]
    exact (named_iff b.source.toSize (b.source.member hPK) (b.source.member hτK)).mpr hN
  have h2 := (b.transfer φN (fun | 0 => P | _ => τ)
    (fun i ↦ by cases i <;> [exact hPK; exact hτK])).mp h1
  have hcomp : (b.map ∘ fun | 0 => P | _ => τ) = fun | 0 => b.map P | _ => b.map τ := by
    funext i; cases i <;> rfl
  rw [hcomp, hφN (space W θ) (fun _ _ ha hb ↦ b.target.down ha hb) _
    (fun i ↦ by cases i <;> [exact b.image hPK; exact b.image hτK])] at h2
  exact (named_iff b.target (b.image hPK) (b.image hτK)).mp h2

/-- Any `CaptureHull.Bridge V V θ K` fixes `aleph2In V` when `aleph2In V ∈ K`. -/
private theorem bridge_fixes_aleph2In {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ K : ZFSet.{u}} (b : Bridge V V θ K) (hκK : aleph2In V ∈ K) :
    b.map (aleph2In V) = aleph2In V := by
  have hκH : aleph2In V ∈ space V θ := b.source.member hκK
  have h1H : aleph1In V ∈ space V θ :=
    b.source.down hκH aleph1In_mem_aleph2In
  have hinj_space {x : ZFSet.{u}} (hxH : x ∈ space V θ) :
      HasInjectionIn (space V θ) x (aleph1In V) ↔ HasInjectionIn V x (aleph1In V) := by
    constructor
    · rintro ⟨f, hfH, hff, hfinj⟩; exact ⟨f, b.source.sub hfH, hff, hfinj⟩
    · rintro ⟨f, hfV, hff, hfinj⟩
      obtain ⟨hxV, μ, hμθ, hμx⟩ := (mem_heredCardLtIn b.source.mem b.source.regular.1).mp hxH
      have hf_sub : ∀ p ∈ f, p ∈ space V θ := fun p hp ↦ by
        obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
        exact pair_mem_heredCardLtIn b.source.mem b.source.regular b.source.omega
          (b.source.down hxH ha) (b.source.down h1H hc)
      have hf_inj_x : HasInjectionIn V f x := by
        let pr := ZFSet.pairSep (fun p a ↦ ∃ c ∈ aleph1In V, p = ZFSet.pair a c) f x
        refine ⟨pr, pairSep_mem (by have _ := aleph1In_mem (M := V); zfdef) hfV hxV,
          ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩, fun p₁ hp₁ p₂ hp₂ a ha h1 h2 ↦ ?_⟩
        · obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
          refine ⟨a, Filling.pair_mem_pairSep.mpr ⟨hp, ha, c, hc, rfl⟩, fun a' ha' ↦ ?_⟩
          obtain ⟨-, -, c', _, he⟩ := Filling.pair_mem_pairSep.mp ha'
          exact (ZFSet.pair_inj.mp he).1.symm
        · obtain ⟨hp₁f, -, c₁, _, rfl⟩ := Filling.pair_mem_pairSep.mp h1
          obtain ⟨hp₂f, -, c₂, _, rfl⟩ := Filling.pair_mem_pairSep.mp h2
          have hc : c₁ = c₂ := (hff.2 a ha).unique hp₁f hp₂f
          exact congrArg (ZFSet.pair a) hc
      have hf_inj_μ : HasInjectionIn V f μ :=
        hasInjectionIn_trans hfV hxV (TransitiveModel.trans b.source.mem hμθ) hf_inj_x
          (hasInjectionIn_trans hxV (tc_mem hxV) (TransitiveModel.trans b.source.mem hμθ)
            (hasInjectionIn_of_subset hxV (subset_tc x)) hμx)
      have hfH : f ∈ space V θ :=
        mem_heredCardLtIn_of_subset b.source.mem b.source.regular b.source.omega hfV hf_sub
          ⟨μ, hμθ, hf_inj_μ⟩
      exact ⟨f, hfH, hff, hfinj⟩
  have hOrd_pf : PureFormula.{u} fun _ ρ ↦ (ρ 0).IsOrdinal :=
    ((PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))).and
      (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.ball 0
        (PureDelta0.mem 0 2))))).toPureFormula.of_iff fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ, ZFSet.isOrdinal_iff_forall_mem_isTransitive]
      exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, h2⟩ ↦ ⟨h1, h2⟩⟩
  have hpm (a c f : ℕ) :
      PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ a) (ρ c) ∈ ρ f :=
    (PureDelta0.bex f (PureDelta0.isPair (a + 1) (c + 1) 0)).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨z, hz, he⟩ ↦ he ▸ hz, fun h ↦ ⟨_, h, rfl⟩⟩
  have hInj_pf : PureFormula.{u} fun U ρ ↦ HasInjectionIn U (ρ 0) (ρ 1) := by
    have hd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) ∧
        ∀ a₁ ∈ ρ 1, ∀ a₂ ∈ ρ 1, ∀ c ∈ ρ 2,
          ZFSet.pair a₁ c ∈ ρ 0 → ZFSet.pair a₂ c ∈ ρ 0 → a₁ = a₂ :=
      (PureDelta0.isFunc 1 2 0).and
        (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4
          ((hpm 2 0 3).imp ((hpm 1 0 3).imp (PureDelta0.eq 2 1))))))
    exact hd.toPureFormula.ex.of_iff fun _ _ _ _ ↦ by
      simp only [HasInjectionIn, IsInjection, envCons_zero, envCons_succ]
  obtain ⟨φO, hφO⟩ := hOrd_pf
  obtain ⟨φI, hφI⟩ := hInj_pf
  have h1K : aleph1In V ∈ K := b.source.first
  have hmap1 : b.map (aleph1In V) = aleph1In V := b.first_fix
  have hmκH : b.map (aleph2In V) ∈ space V θ := b.image hκK
  have hmκO : (b.map (aleph2In V)).IsOrdinal := by
    have h1 := (hφO (space V θ) (fun _ _ ha hb ↦ b.source.down ha hb) _
      (fun _ ↦ hκH)).mpr isOrdinal_aleph2In
    have h2 := (b.transfer φO (fun _ ↦ aleph2In V) (fun _ ↦ hκK)).mp h1
    have hcomp : b.map ∘ (fun _ : ℕ ↦ aleph2In V) = fun _ : ℕ ↦ b.map (aleph2In V) := rfl
    rw [hcomp] at h2
    exact (hφO (space V θ) (fun _ _ ha hb ↦ b.target.down ha hb) _ (fun _ ↦ hmκH)).mp h2
  have hno_inj_κ : ¬ HasInjectionIn (space V θ) (aleph2In V) (aleph1In V) :=
    fun h ↦ not_hasInjectionIn_cardSuccIn aleph1In_mem ((hinj_space hκH).mp h)
  have hno_inj_mκ : ¬ HasInjectionIn (space V θ) (b.map (aleph2In V)) (aleph1In V) := by
    intro h
    have h1 : Realize (space V θ) φI (envOfList [b.map (aleph2In V), aleph1In V]) :=
      (hφI (space V θ) (fun _ _ ha hb ↦ b.target.down ha hb) _ (fun i ↦ by
        rcases i with _ | _ | _; exacts [hmκH, h1H,
          b.target.down h1H (isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In)])
        ).mpr h
    have he : (b.map ∘ envOfList [aleph2In V, aleph1In V]) =
        envOfList [b.map (aleph2In V), aleph1In V] := by
      funext i; rcases i with _ | _ | _
      · rfl
      · exact hmap1
      · exact b.empty
    rw [← he] at h1
    have h2 := (b.transfer φI (envOfList [aleph2In V, aleph1In V]) (fun i ↦ by
      rcases i with _ | _ | _; exacts [hκK, h1K, b.source.empty])).mpr h1
    exact hno_inj_κ ((hφI (space V θ) (fun _ _ ha hb ↦ b.source.down ha hb) _ (fun i ↦ by
      rcases i with _ | _ | _; exacts [hκH, h1H,
        b.source.down h1H (isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In)])
      ).mp h2)
  rcases ZFSet.IsOrdinal.mem_trichotomous hmκO (isOrdinal_aleph2In (M := V)) with hlt | heq | hgt
  · exact (hno_inj_mκ ((hinj_space hmκH).mpr
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hlt))).elim
  · exact heq
  · have hmem_mκ : aleph2In V ∈ b.map (aleph2In V) := hgt
    have hall_small : ∀ y ∈ b.map (aleph2In V),
        HasInjectionIn (space V θ) y (aleph1In V) := by
      have hsrc : ∀ y ∈ aleph2In V,
          HasInjectionIn (space V θ) y (aleph1In V) := fun y hy ↦
        (hinj_space (b.source.down hκH hy)).mpr (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hy)
      have hall_pf : PureFormula.{u} fun U ρ ↦
          ∀ y ∈ ρ 0, HasInjectionIn U y (ρ 1) := by
        have hd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
            ZFSet.IsFunc (ρ 1) (ρ 3) (ρ 0) ∧
            ∀ a₁ ∈ ρ 1, ∀ a₂ ∈ ρ 1, ∀ c ∈ ρ 3,
              ZFSet.pair a₁ c ∈ ρ 0 → ZFSet.pair a₂ c ∈ ρ 0 → a₁ = a₂ :=
          (PureDelta0.isFunc 1 3 0).and
            (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 5
              ((hpm 2 0 3).imp ((hpm 1 0 3).imp (PureDelta0.eq 2 1))))))
        exact (PureFormula.ball 0 (hd.toPureFormula.ex)).of_iff fun _ _ _ _ ↦ by
          simp only [HasInjectionIn, IsInjection, envCons_zero, envCons_succ]
      obtain ⟨φAll, hφAll⟩ := hall_pf
      have henv_m (i : ℕ) : envOfList [aleph2In V, aleph1In V] i ∈ space V θ := by
        rcases i with _ | _ | _; exacts [hκH, h1H,
          b.source.down h1H (isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In)]
      have henv_m' (i : ℕ) : envOfList [b.map (aleph2In V), aleph1In V] i ∈ space V θ := by
        rcases i with _ | _ | _; exacts [hmκH, h1H,
          b.target.down h1H (isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In)]
      have h1 := (hφAll (space V θ) (fun _ _ ha hb ↦ b.source.down ha hb) _ henv_m).mpr hsrc
      have h2 := (b.transfer φAll (envOfList [aleph2In V, aleph1In V]) (fun i ↦ by
        rcases i with _ | _ | _; exacts [hκK, h1K, b.source.empty])).mp h1
      have he : (b.map ∘ envOfList [aleph2In V, aleph1In V]) =
          envOfList [b.map (aleph2In V), aleph1In V] := by
        funext i; rcases i with _ | _ | _
        · rfl
        · exact hmap1
        · exact b.empty
      rw [he] at h2
      exact (hφAll (space V θ) (fun _ _ ha hb ↦ b.target.down ha hb) _ henv_m').mp h2
    exact (hno_inj_κ (hall_small (aleph2In V) hmem_mκ)).elim

/-- Case 2 helper: extract a ground set `C ∈ M` of size `≤ ℵ₁` covering the pattern supports of an
`ℵ₁`-sized sub-antichain of `A₀`. -/
private theorem cover_pair_antichain_supports {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {a : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier)
    {H_a : Set ZFSet.{u}}
    (hH_a : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.index hg ha)) H_a)
    {J_a : Set ZFSet.{u}} (hJ_a : IsGeneric ((sd.toSource.layout hg).order hH_a) J_a)
    {T A₀ F : ZFSet.{u}}
    (_hTU : T ∈ (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)
    (hA₀U : A₀ ∈ (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)
    (hFM : F ∈ (M.extend _ hg).carrier)
    (hF_sz : ∀ t ∈ ((sd.toSource.layout hg).pat (sd.toSource.index hg ha)).P,
      apply F t ⊆ aleph2In M.carrier \ a ∧
      IsCountableIn (M.extend _ hg).carrier (apply F t))
    (hA₀pair : IsPairAntichain
      (later (W := (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)
        ((sd.toSource.layout hg).patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem))
      T A₀)
    (hA₀unc : ¬ IsCountableIn (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier
      (dom A₀)) :
    let U_a := ((sd.toSource.layout hg).world hH_a).extend _ hJ_a
    let P_a := later (W := U_a.carrier) ((sd.toSource.layout hg).patternsAt hH_a)
      (subset_genericExtension _ hJ_a.one_mem)
    ∃ A₁ ∈ U_a.carrier, ∃ C ∈ M.carrier,
      IsPairAntichain P_a T A₁ ∧ ¬ IsCountableIn U_a.carrier (dom A₁) ∧
      C ⊆ aleph2In M.carrier \ a ∧ HasInjectionIn M.carrier C (aleph1In M.carrier) ∧
      (∀ x ∈ T, ∀ t ∈ P_a.P, ZFSet.pair x t ∈ A₁ → apply F t ⊆ C) := by
  let L₁ := sd.toSource.layout hg
  let : TransitiveModel (L₁.world hH_a).carrier := (L₁.world hH_a).model
  let U_a := (L₁.world hH_a).extend _ hJ_a
  let P_a := later (W := U_a.carrier) (L₁.patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)
  let : TransitiveModel U_a.carrier := U_a.model
  have hsub_NU : (M.extend _ hg).carrier ⊆ U_a.carrier := fun x hx ↦
    subset_genericExtension (L₁.order hH_a) hJ_a.one_mem
      (subset_genericExtension (L₁.hor _) hH_a.one_mem hx)
  have hFU : F ∈ U_a.carrier := hsub_NU hFM
  obtain ⟨S, hSU, hSdom, hSsz, hSunc⟩ :=
    exists_subset_aleph1_of_not_countable (dom_mem hA₀U) hA₀unc
  have hstep : ∀ x ∈ S, ∃ t ∈ P_a.P, ZFSet.pair x t ∈ A₀ := fun x hx ↦ by
    obtain ⟨t, hxt⟩ := mem_dom.mp (hSdom hx)
    obtain ⟨_, _, b, hb, he⟩ := ZFSet.mem_prod.mp (hA₀pair.1 hxt)
    exact ⟨t, (ZFSet.pair_inj.mp he).2 ▸ hb, hxt⟩
  have hR_def : Definable2 U_a.carrier fun x t ↦ ZFSet.pair x t ∈ A₀ := by
    have _ := hA₀U; zfdef
  obtain ⟨g, hgU, hgf, hgsub⟩ :=
    exists_selector_of_definable hSU P_a.P_mem hR_def hstep
  let A₁ := ZFSet.sep (fun z ↦ z ∈ A₀ ∧ z ∈ g) (ZFSet.prod S P_a.P)
  have hA₁U : A₁ ∈ U_a.carrier := sep_mem_of_definable (by zfdef) (prod_mem hSU P_a.P_mem)
  have hA₁_sub : A₁ ⊆ A₀ := fun z hz ↦ (ZFSet.mem_sep.mp hz).2.1
  have hA₁_pair : IsPairAntichain P_a T A₁ :=
    ⟨fun z hz ↦ hA₀pair.1 (hA₁_sub hz),
     fun x₁ h1 t₁ ht₁ x₂ h2 t₂ ht₂ hx1 hx2 hne hc ht ↦
       hA₀pair.2 x₁ h1 t₁ ht₁ x₂ h2 t₂ ht₂ (hA₁_sub hx1) (hA₁_sub hx2) hne hc ht⟩
  have hdom_eq : dom A₁ = S := by
    ext x; simp only [mem_dom]; constructor
    · rintro ⟨t, hxt⟩
      obtain ⟨hpr, -⟩ := ZFSet.mem_sep.mp hxt
      obtain ⟨a', ha', _, _, he⟩ := ZFSet.mem_prod.mp hpr
      exact (ZFSet.pair_inj.mp he).1 ▸ ha'
    · intro hxS
      obtain ⟨t, hxt, -⟩ := hgf.2 x hxS
      have htP : t ∈ P_a.P := by
        obtain ⟨_, _, b, hb, he⟩ := ZFSet.mem_prod.mp (hgf.1 hxt)
        exact (ZFSet.pair_inj.mp he).2 ▸ hb
      exact ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxS, htP⟩,
        apply_eq_of_mem (isFunction_of_isFunc hgf) hxt ▸ hgsub x hxS, hxt⟩⟩
  have hA₁_unc : ¬ IsCountableIn U_a.carrier (dom A₁) := by rwa [hdom_eq]
  let κ := aleph2In M.carrier
  have hκM : κ ∈ M.carrier := aleph2In_mem
  have haM : a ∈ M.carrier := TransitiveModel.trans (M := M.carrier) hκM ha
  have hdiffM : κ \ a ∈ M.carrier := sdiff_mem hκM haM
  have hSdef : Definable2 U_a.carrier fun x u ↦ u = apply F (apply g x) := by
    have _ := hgU; have _ := hFU
    have hd : Definable2 U_a.carrier fun x u ↦ ∃ t ∈ U_a.carrier,
        t = apply g x ∧ u = apply F t := by
      zfdef [CaptureIteration.apply_def (V := U_a.carrier)]
    exact hd.of_iff fun ρ hρ ↦ by
      dsimp only
      exact ⟨fun ⟨_, _, ht, hu⟩ ↦ ht ▸ hu, fun hu ↦
        ⟨apply g (ρ 0), apply_mem hgU (hρ 0), rfl, hu⟩⟩
  obtain ⟨SR, hSRU, hSRiff⟩ := replacement_of_definable hSdef hSU fun x hx ↦
    ⟨apply F (apply g x),
      ⟨apply_mem hFU (apply_mem hgU (TransitiveModel.trans hSU hx)), rfl⟩,
      fun _ h ↦ h.2⟩
  let Hfn := ZFSet.pairSep (fun x u ↦ u = apply F (apply g x)) S SR
  have hHfnU : Hfn ∈ U_a.carrier := pairSep_mem hSdef hSU hSRU
  have hHfunc : S.IsFunc SR Hfn :=
    ⟨Filling.pairSep_subset, fun x hx ↦ ⟨apply F (apply g x),
      Filling.pair_mem_pairSep.mpr ⟨hx,
        (hSRiff _).mpr ⟨apply_mem hFU (apply_mem hgU (TransitiveModel.trans hSU hx)),
          x, hx, rfl⟩, rfl⟩,
      fun _ hu ↦ (Filling.pair_mem_pairSep.mp hu).2.2⟩⟩
  let supp := ZFSet.sUnion (ran Hfn)
  have hsuppU : supp ∈ U_a.carrier := sUnion_mem (ran_mem hHfnU)
  have hsupp_sub : supp ⊆ κ \ a := fun α hα ↦ by
    obtain ⟨u, huR, hαu⟩ := ZFSet.mem_sUnion.mp hα
    obtain ⟨x, hx⟩ := mem_ran.mp huR
    obtain ⟨hxS, -, rfl⟩ := Filling.pair_mem_pairSep.mp hx
    obtain ⟨t, hxt, -⟩ := hgf.2 x hxS
    have htP : t ∈ P_a.P := by
      obtain ⟨_, _, b, hb, he⟩ := ZFSet.mem_prod.mp (hgf.1 hxt)
      exact (ZFSet.pair_inj.mp he).2 ▸ hb
    have hgt : apply g x = t := apply_eq_of_mem (isFunction_of_isFunc hgf) hxt
    exact (hF_sz t htP).1 (hgt ▸ hαu)
  have hsupp_sz : HasInjectionIn U_a.carrier supp (aleph1In U_a.carrier) :=
    hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hSU hSsz hHfnU (isFunction_of_isFunc hHfunc)
      (dom_eq_of_isFunc hHfunc) fun x hx ↦ by
        obtain ⟨t, hxt, -⟩ := hgf.2 x hx
        have htP : t ∈ P_a.P := by
          obtain ⟨_, _, b, hb, he⟩ := ZFSet.mem_prod.mp (hgf.1 hxt)
          exact (ZFSet.pair_inj.mp he).2 ▸ hb
        have hgt : apply g x = t := apply_eq_of_mem (isFunction_of_isFunc hgf) hxt
        have happ : apply Hfn x = apply F t := by
          obtain ⟨u, hu, -⟩ := hHfunc.2 x hx
          rw [apply_eq_of_mem (isFunction_of_isFunc hHfunc) hu,
            (Filling.pair_mem_pairSep.mp hu).2.2, hgt]
        rw [happ]
        obtain ⟨ι, hιN, hιf⟩ := (hF_sz t htP).2
        exact hasInjectionIn_trans (apply_mem hFU (TransitiveModel.trans P_a.P_mem htP))
          omega_mem aleph1In_mem ⟨ι, hsub_NU hιN, hιf⟩
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨C, hCM, hCsub, hsuppC, hCsz⟩ :=
    ground_cover_three_step sd hg hX₁ ha hH_a hJ_a hdiffM hsuppU hsupp_sub hsupp_sz
  refine ⟨A₁, hA₁U, C, hCM, hA₁_pair, hA₁_unc, hCsub, hCsz, fun x _ t ht hxt α hα ↦ ?_⟩
  obtain ⟨hpr, -, hxg⟩ := ZFSet.mem_sep.mp hxt
  obtain ⟨hxS, -⟩ := ZFSet.pair_mem_prod.mp hpr
  have hgt : apply g x = t := apply_eq_of_mem (isFunction_of_isFunc hgf) hxg
  have hmem : ZFSet.pair x (apply F t) ∈ Hfn :=
    Filling.pair_mem_pairSep.mpr ⟨hxS,
      (hSRiff _).mpr ⟨apply_mem hFU (TransitiveModel.trans P_a.P_mem ht), x, hxS,
        by rw [hgt]⟩, by rw [hgt]⟩
  exact hsuppC (ZFSet.mem_sUnion.mpr ⟨apply F t, mem_ran.mpr ⟨x, hmem⟩, hα⟩)

/-- Helper: cast `equiv_of_same_at_cut` across equal ground models `N₁ = N₂` without `subst` on
`let`-bound variables. -/
private theorem equiv_of_same_at_cut_pair {N₁ N₂ : CTM.{u}} (hN : N₁ = N₂)
    {L₁ : Layout N₁} {L₂ : Layout N₂}
    {X₁ θ K₁ a : ZFSet.{u}}
    (hX₁ : L₁.Guided X₁) (ha : a ∈ aleph2In N₁.carrier)
    (hδ₁ : ∀ i ∈ a, i ∈ L₁.δ) (hδ₂ : ∀ i ∈ a, i ∈ L₂.δ)
    (hrec_eq : ∀ i, i ⊆ a → ∀ hi₁ : i ∈ L₁.δ, ∀ hi₂ : i ∈ L₂.δ,
      record (L₁.hor hi₁) = record (L₂.hor hi₂) ∧
      record (L₁.pat hi₁) = record (L₂.pat hi₂))
    (hrecipe₁ : L₁.recipe = markAll) (hrecipe₂ : L₂.recipe = markAll)
    (hord_same : ∀ i, i ⊆ a → ∀ hi₁ : i ∈ L₁.δ, ∀ hi₂ : i ∈ L₂.δ,
      ∀ H (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H),
        record (L₁.order hH₁) = record (L₂.order hH₂))
    (hhor_cc₁ : ∀ {i} (hi : i ∈ L₁.δ), HasCCC N₁.carrier (L₁.hor hi))
    (hhor_cc₂ : ∀ {i} (hi : i ∈ L₂.δ), HasCCC N₂.carrier (L₂.hor hi))
    (hord_cc₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ) H (hH : IsGeneric (L₁.hor hi) H),
      HasAleph2CC (L₁.world hH).carrier (L₁.order hH))
    (hreal₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ), ∀ p ∈ (L₁.hor hi).P, Simple N₁.carrier p)
    (hpat₁ : ∀ i ∈ a, ∀ (hi : i ∈ L₁.δ), ∀ t ∈ (L₁.pat hi).P, Simple N₁.carrier t)
    (b₁ : Bridge N₁.carrier N₁.carrier θ K₁)
    (hEK : L₁.E ∈ K₁) (hTK : L₁.T ∈ K₁)
    (hmapE : b₁.map L₁.E = L₂.E) (hmapT : b₁.map L₁.T = L₂.T)
    (hcode_map : ∀ i ∈ a, i ∈ K₁ → L₁.code i ∈ K₁ ∧ b₁.map (L₁.code i) = L₂.code i)
    (hprev_map : ∀ i ∈ a, i ∈ K₁ →
      L₁.previousNames i ∈ K₁ ∧ b₁.map (L₁.previousNames i) = L₂.previousNames i)
    (hhor_fits : ∀ i ∈ a, ∀ hi : i ∈ L₁.δ, Fits (L₁.hor hi) θ)
    (hhor_fits' : ∀ i ∈ a, ∀ hi : i ∈ L₂.δ, Fits (L₂.hor hi) θ)
    (hord_fits : ∀ i ∈ a, ∀ hi : i ∈ L₁.δ,
      ∀ H (hH : IsGeneric (L₁.hor hi) H), Fits (L₁.order hH) θ)
    (hfins_ok : ∀ i ∈ a, ∀ hi : i ∈ L₁.δ,
      ∀ H (hH : IsGeneric (L₁.hor hi) H),
      ∀ J (hJ : IsGeneric (L₁.order hH) J),
        let U := (L₁.world hH).extend _ hJ
        letI : TransitiveModel U.carrier := U.model
        powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ ∧
        powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈ space U.carrier θ)
    {i : ZFSet.{u}} (hia : i ∈ a) (hiK : i ∈ K₁)
    (hi₁ : i ∈ L₁.δ) (hi₂ : i ∈ L₂.δ)
    (H : Set ZFSet.{u}) (hH₁ : IsGeneric (L₁.hor hi₁) H) (hH₂ : IsGeneric (L₂.hor hi₂) H) :
    ∃ b_i : Bridge (L₁.world hH₁).carrier (L₂.world hH₂).carrier θ
                   (hullGen (L₁.hor hi₁) K₁ H),
      (∀ τ ∈ K₁, IsName (L₁.hor hi₁).P τ → b_i.map (val H τ) = val H (b₁.map τ)) ∧
      (∀ x ∈ K₁, b_i.map x = b₁.map x) ∧
      (∀ p ∈ (L₁.order hH₁).P, p ∈ hullGen (L₁.hor hi₁) K₁ H →
        b_i.map p ∈ (L₁.order hH₁).P ∧
        ∀ J, IsGeneric (L₁.order hH₁) J → (p ∈ J ↔ b_i.map p ∈ J)) := by
  subst hN
  exact equiv_of_same_at_cut hX₁ ha hδ₁ hδ₂ hrec_eq hrecipe₁ hrecipe₂ hord_same
    hhor_cc₁ hhor_cc₂ hord_cc₁ hreal₁ hpat₁ b₁ hEK hTK hmapE hmapT hcode_map hprev_map
    hhor_fits hhor_fits' hord_fits hfins_ok i hia hiK hi₁ hi₂ H hH₁ hH₂

/-- Helper: any proper cut `i ∈ κ` yields a `Cut (L.old hH hiδ hisub) (L.order hH)` at `κ`. -/
private theorem cut_old_at_kappa {N : CTM.{u}} (L : Layout N)
    {κ i : ZFSet.{u}} (hκl : Limit κ) (hκδ : κ ∈ L.δ)
    {H : Set ZFSet.{u}} (hH : IsGeneric (L.hor hκδ) H)
    (hi : i ∈ κ) :
    Cut (L.old hH (L.ord.mem_trans hi hκδ) ((L.ord.mem hκδ).subset_of_mem hi))
      (L.order hH) := by
  let s := L.earlier hH fun _ _ ↦ L.valid _
  have heκ : L.order hH = s.result hκl.1 (L.cut_mem hH) :=
    record_inj ((L.live hH).code.symm.trans (L.at_limit hH hκl fun _ _ ↦ L.valid _).code)
  have hso : s.order hi =
      L.old hH (L.ord.mem_trans hi hκδ) ((L.ord.mem hκδ).subset_of_mem hi) :=
    record_inj (((s.code hi).symm.trans (L.previous_value (L.empty hH) hi)).trans
      (L.old_live hH _ _).code)
  rw [← hso, heκ]; exact s.toResult hκl.1 (L.cut_mem hH) hi

/-- Helper: `P`-carrier monotonicity between two proper cuts `i ⊆ j < κ`. -/
private theorem ord_P_sub_of_subset {N : CTM.{u}} (L : Layout N)
    {κ i j : ZFSet.{u}} (hκδ : κ ∈ L.δ)
    {H : Set ZFSet.{u}} (hH : IsGeneric (L.hor hκδ) H)
    (hi : i ∈ κ) (hj : j ∈ κ) (hij : i ⊆ j) :
    (L.old hH (L.ord.mem_trans hi hκδ) ((L.ord.mem hκδ).subset_of_mem hi)).P ⊆
    (L.old hH (L.ord.mem_trans hj hκδ) ((L.ord.mem hκδ).subset_of_mem hj)).P := by
  let s := L.earlier hH fun _ _ ↦ L.valid _
  have hs1 : s.order hi =
      L.old hH (L.ord.mem_trans hi hκδ) ((L.ord.mem hκδ).subset_of_mem hi) :=
    record_inj (((s.code hi).symm.trans (L.previous_value (L.empty hH) hi)).trans
      (L.old_live hH _ _).code)
  have hs2 : s.order hj =
      L.old hH (L.ord.mem_trans hj hκδ) ((L.ord.mem hκδ).subset_of_mem hj) :=
    record_inj (((s.code hj).symm.trans (L.previous_value (L.empty hH) hj)).trans
      (L.old_live hH _ _).code)
  exact (s.chain hi hj hij (L.old hH _ _) (L.old hH _ _)
    (hs1 ▸ s.code hi) (hs2 ▸ s.code hj)).sub

/-- Helper: transfer `ForcesInHTheta psiHor` along a lifted ground bridge `b₁_raw`. -/
private theorem bridge_transfer_psiHor {N₁ N₂ : CTM.{u}} {θ K₁ : ZFSet.{u}}
    (b₁_raw : Bridge N₁.carrier N₂.carrier θ K₁)
    (P₁ : ForcingPoset N₁.carrier) (P₂ : ForcingPoset N₂.carrier)
    (hP₁_fits : Fits P₁ θ) (hP₂_fits : Fits P₂ θ)
    (hP₁K : P₁.P ∈ K₁) (hL₁K : P₁.le ∈ K₁)
    (hmP : b₁_raw.map P₁.P = P₂.P) (hmL : b₁_raw.map P₁.le = P₂.le)
    {p₀ cc₀ cc₁ cc₂ code₁ code₂ ηr ηT : ZFSet.{u}}
    (hp₀K : p₀ ∈ K₁) (hmp₀ : b₁_raw.map p₀ = p₀)
    (hcc₀K : cc₀ ∈ K₁) (hmcc₀ : b₁_raw.map cc₀ = cc₀)
    (hcc₁K : cc₁ ∈ K₁) (hmcc₁ : b₁_raw.map cc₁ = cc₁)
    (hcc₂K : cc₂ ∈ K₁) (hmcc₂ : b₁_raw.map cc₂ = cc₂)
    (hcodeK : code₁ ∈ K₁) (hmcode : b₁_raw.map code₁ = code₂)
    (hηrK : ηr ∈ K₁) (hηTK : ηT ∈ K₁)
    (hF : ForcesInHTheta P₁ θ exists_psiHor.{u}.choose p₀
      (envOfList [cc₀, cc₁, cc₂, code₁, ηr, ηT])) :
    ForcesInHTheta P₂ θ exists_psiHor.{u}.choose p₀
      (envOfList [cc₀, cc₁, cc₂, code₂, b₁_raw.map ηr, b₁_raw.map ηT]) := by
  obtain ⟨χ, hχ⟩ := CaptureHull.formula exists_psiHor.{u}.choose
  have h0S : (∅ : ZFSet.{u}) ∈ space N₁.carrier θ :=
    b₁_raw.source.down (ordinal_mem_heredCardLtIn b₁_raw.source.mem b₁_raw.source.regular.1
      b₁_raw.source.omega) ZFSet.omega_zero
  have h0T : (∅ : ZFSet.{u}) ∈ space N₂.carrier θ :=
    b₁_raw.target.down (ordinal_mem_heredCardLtIn b₁_raw.target.mem b₁_raw.target.regular.1
      b₁_raw.target.omega) ZFSet.omega_zero
  have hR₁ : Realize (space N₁.carrier θ) χ
      (CaptureHull.args P₁ p₀ (envOfList [cc₀, cc₁, cc₂, code₁, ηr, ηT])) :=
    (hχ P₁ hP₁_fits (b₁_raw.source.member hp₀K) fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _
      exacts [b₁_raw.source.member hcc₀K, b₁_raw.source.member hcc₁K, b₁_raw.source.member hcc₂K,
        b₁_raw.source.member hcodeK, b₁_raw.source.member hηrK,
        b₁_raw.source.member hηTK, h0S]).mpr hF
  have hR₂ := (b₁_raw.transfer χ
    (CaptureHull.args P₁ p₀ (envOfList [cc₀, cc₁, cc₂, code₁, ηr, ηT]))
    fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
      exacts [hP₁K, hL₁K, hp₀K, hcc₀K, hcc₁K, hcc₂K, hcodeK,
        hηrK, hηTK, b₁_raw.source.empty]).mp hR₁
  have hargs : (b₁_raw.map ∘ CaptureHull.args P₁ p₀
        (envOfList [cc₀, cc₁, cc₂, code₁, ηr, ηT])) =
      CaptureHull.args P₂ p₀
        (envOfList [cc₀, cc₁, cc₂, code₂, b₁_raw.map ηr, b₁_raw.map ηT]) := by
    funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [hmP, hmL, hmp₀, hmcc₀, hmcc₁, hmcc₂, hmcode, rfl, rfl, b₁_raw.empty]
  rw [hargs] at hR₂
  exact (hχ P₂ hP₂_fits (hmp₀ ▸ b₁_raw.image hp₀K) fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _
    exacts [hmcc₀ ▸ b₁_raw.image hcc₀K, hmcc₁ ▸ b₁_raw.image hcc₁K, hmcc₂ ▸ b₁_raw.image hcc₂K,
      hmcode ▸ b₁_raw.image hcodeK, b₁_raw.image hηrK, b₁_raw.image hηTK, h0T]).mp hR₂

/-- Abstract evaluation step: given `ForcesInHTheta Q₂ θ psiHor p₀ [cc₀, cc₁, cc₂, code₂, ηr', ηT']`
with `p₀ ∈ H'`, `val H' ηr' ∈ J'`, `val J' (val H' ηT') = T`, and `T ⊆ binPairs U'` with an
uncountable antichain `B ⊆ T` in `U'`, derive `False`. -/
private theorem eval_psiHor_contra_abstract {N₂ : CTM.{u}} {Q₂ : ForcingPoset N₂.carrier}
    {θ κ₁ p₀ code₂ ηr' ηT' T B : ZFSet.{u}}
    (hθN' : Size N₂.carrier θ) (hQ₂_fits : Fits Q₂ θ) (hQ₂_top : Q₂.one = ∅)
    (h1N' : aleph1In N₂.carrier = κ₁)
    {H' : Set ZFSet.{u}} (hH' : IsGeneric Q₂ H') (hp₀H' : p₀ ∈ H')
    (hW'_ok : let W' := N₂.extend Q₂ hH'
      letI : TransitiveModel W'.carrier := W'.model
      ∃ (O' : ForcingPoset W'.carrier) (J' : Set ZFSet.{u}) (hJ' : IsGeneric O' J'),
        Size W'.carrier θ ∧ Fits O' θ ∧ O'.one = ∅ ∧ val H' code₂ = record O' ∧
        Size (W'.extend O' hJ').carrier θ ∧
        aleph1In (W'.extend O' hJ').carrier = κ₁ ∧
        powersetIn (W'.extend O' hJ').carrier (binPairs (W'.extend O' hJ').carrier) ∈
          space (W'.extend O' hJ').carrier θ ∧
        powersetIn (W'.extend O' hJ').carrier
          (ZFSet.prod (binPairs (W'.extend O' hJ').carrier) ZFSet.omega) ∈
          space (W'.extend O' hJ').carrier θ ∧
        IsName O'.P (val H' ηT') ∧
        val H' ηr' ∈ J' ∧
        val J' (val H' ηT') = T ∧
        T ⊆ binPairs (W'.extend O' hJ').carrier ∧
        B ∈ (W'.extend O' hJ').carrier ∧
        B ⊆ T ∧ (∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ s ⊆ t) ∧
        ¬ IsCountableIn (W'.extend O' hJ').carrier B)
    (hρ_H' : ∀ i : ℕ, envOfList
      [check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
       check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) κ₁),
       check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)),
       code₂, ηr', ηT'] i ∈ space N₂.carrier θ)
    (hρ_name' : ∀ i : ℕ, IsName Q₂.P (envOfList
      [check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
       check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) κ₁),
       check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)),
       code₂, ηr', ηT'] i))
    (hF_psi₂ : ForcesInHTheta Q₂ θ exists_psiHor.{u}.choose p₀ (envOfList
      [check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
       check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) κ₁),
       check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)),
       code₂, ηr', ηT'])) : False := by
  let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
  let c₁ := check (∅ : ZFSet.{u}) κ₁
  let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
  let cc₀ := check (∅ : ZFSet.{u}) c₀
  let cc₁ := check (∅ : ZFSet.{u}) c₁
  let cc₂ := check (∅ : ZFSet.{u}) c₂
  let W' := N₂.extend Q₂ hH'
  let : TransitiveModel W'.carrier := W'.model
  obtain ⟨O', J', hJ', hθW', hO'_fits, hO'1, hcode_v, hθU', h1U', hPT', hPf',
    hηT_O', hr₀'_J', hT_eq, hT_sub_bp', hBU, hBT, hBanti, hBunc⟩ := hW'_ok
  let U' := W'.extend O' hJ'
  let : TransitiveModel U'.carrier := U'.model
  have h1H' : (∅ : ZFSet.{u}) ∈ H' := hQ₂_top ▸ hH'.one_mem
  have h1J' : (∅ : ZFSet.{u}) ∈ J' := hO'1 ▸ hJ'.one_mem
  have hRW' := (truth_lemma_heredCardLtIn N₂ Q₂ hθN'.mem hθN'.regular hθN'.omega
    hQ₂_fits.power hH' exists_psiHor.{u}.choose hρ_H' hρ_name').mpr ⟨p₀, hp₀H', hF_psi₂⟩
  have hval_W' : (val H' ∘ envOfList [cc₀, cc₁, cc₂, code₂, ηr', ηT']) =
      envOfList [c₀, c₁, c₂, record O', val H' ηr', val H' ηT'] := by
    funext i; rcases i with _ | _ | _ | _ | _ | _ | _
    · exact val_check h1H' c₀
    · exact val_check h1H' c₁
    · exact val_check h1H' c₂
    · exact hcode_v
    · rfl
    · rfl
    · exact val_empty H'
  rw [hval_W'] at hRW'
  have hval_sp {τ : ZFSet.{u}} (hτH : τ ∈ space N₂.carrier θ) (hτN : IsName Q₂.P τ) :
      val H' τ ∈ space W'.carrier θ :=
    val_mem_heredCardLtIn N₂ Q₂ hθN'.mem hθN'.regular hθN'.omega hQ₂_fits.points hH' hτH hτN
  have hc_sp (k : ℕ) (hk : k = 0 ∨ k = 1 ∨ k = 2) :
      (envOfList [c₀, c₁, c₂, val H' ηT'] k) ∈ space W'.carrier θ := by
    rcases hk with rfl | rfl | rfl
    · have h := hval_sp (hρ_H' 0) (hρ_name' 0)
      change val H' cc₀ ∈ _ at h; rw [val_check h1H' c₀] at h; exact h
    · have h := hval_sp (hρ_H' 1) (hρ_name' 1)
      change val H' cc₁ ∈ _ at h; rw [val_check h1H' c₁] at h; exact h
    · have h := hval_sp (hρ_H' 2) (hρ_name' 2)
      change val H' cc₂ ∈ _ at h; rw [val_check h1H' c₂] at h; exact h
  have hFO' := (exists_psiHor.{u}.choose_spec hθW' O' (val H' ηr') c₀ c₁ c₂ (val H' ηT') hO'_fits
    (hval_sp (hρ_H' 4) (hρ_name' 4))
    (hc_sp 0 (.inl rfl)) (hc_sp 1 (.inr (.inl rfl))) (hc_sp 2 (.inr (.inr rfl)))
    (hval_sp (hρ_H' 5) (hρ_name' 5))).mp hRW'
  have hRU' := (truth_lemma_heredCardLtIn W' O' hθW'.mem hθW'.regular hθW'.omega hO'_fits.power
    hJ' phiTree.{u}
    (fun i ↦ by
      rcases i with _ | _ | _ | _ | _
      · exact hc_sp 0 (.inl rfl)
      · exact hc_sp 1 (.inr (.inl rfl))
      · exact hc_sp 2 (.inr (.inr rfl))
      · exact hval_sp (hρ_H' 5) (hρ_name' 5)
      · exact hθW'.down (ordinal_mem_heredCardLtIn hθW'.mem hθW'.regular.1 hθW'.omega)
          ZFSet.omega_zero)
    (fun i ↦ by
      have h1 : (∅ : ZFSet.{u}) ∈ O'.P := hO'1 ▸ O'.one_mem_P
      rcases i with _ | _ | _ | _ | _
      exacts [isName_check h1 _, isName_check h1 _, isName_check h1 _, hηT_O',
        isName_empty _])).mpr ⟨val H' ηr', hr₀'_J', hFO'⟩
  have hval_U' : (val J' ∘ envOfList [c₀, c₁, c₂, val H' ηT']) =
      envOfList [ZFSet.omega.{u}, aleph1In U'.carrier, zfNat.{u} 2, T] := by
    funext i; rcases i with _ | _ | _ | _ | _
    · exact val_check h1J' _
    · change val J' c₁ = aleph1In U'.carrier; rw [val_check h1J', h1U']
    · exact val_check h1J' _
    · exact hT_eq
    · exact val_empty J'
  rw [hval_U'] at hRU'
  have hT_U' : T ∈ space U'.carrier θ :=
    hT_eq ▸ val_mem_heredCardLtIn W' O' hθW'.mem hθW'.regular hθW'.omega hO'_fits.points hJ'
      (hval_sp (hρ_H' 5) (hρ_name' 5)) hηT_O'
  have hT_bst' : IsBinarySouslinTreeIn U'.carrier T :=
    (realize_phiTree_space_iff hθU' (by rw [h1U', ← h1N']; exact hθN'.large)
      hPT' hPf' hT_U' hT_sub_bp').mp hRU'
  exact hBunc (hT_bst'.2.2.2.2.2 B hBU hBT hBanti)

/-- Helper: given `b₁_raw` and `hN_eq : N₁ = N₂`, transport `L₁.E, L₁.T, κ, α, vStageIn α`
and all cut codes/previousNames below `a` along `b₁`. -/
private theorem bridge_codes_of_reflect {N₁ N₂ : CTM.{u}} (hN_eq : N₁ = N₂)
    (L₁ : Layout N₁) (L₂ : Layout N₂) (hrec_eq_L : L₁.recipe = L₂.recipe)
    {θ K₁ a α κ : ZFSet.{u}}
    (hκ_eq : aleph2In N₁.carrier = κ) (haκ : a ∈ κ)
    (hαN : α ∈ N₁.carrier) (hαO : α.IsOrdinal)
    (hαK₁ : α ∈ K₁) (hκK₁ : κ ∈ K₁)
    (b₁ : Bridge N₁.carrier N₁.carrier θ K₁)
    (hmapα : b₁.map α = α) (hmapκ : b₁.map κ = κ)
    (hVαH : vStageIn N₁.carrier α ∈ space N₁.carrier θ)
    (hEK₁ : L₁.E ∈ K₁) (hTK₁ : L₁.T ∈ K₁)
    (hmapE : b₁.map L₁.E = L₂.E) (hmapT : b₁.map L₁.T = L₂.T)
    {φ₁ φ₂ : ZFFormula}
    (hφ₁ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ N₁.carrier) →
      (Realize N₁.carrier φ₁ ρ ↔ IsAtCut L₁.recipe N₁.carrier (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hφ₂ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ N₁.carrier) →
      (Realize N₁.carrier φ₂ ρ ↔ IsPackTable L₁.recipe N₁.carrier (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hEA : L₁.E ∈ vStageIn N₁.carrier α) (hTA : L₁.T ∈ vStageIn N₁.carrier α)
    (hκA : κ ∈ vStageIn N₁.carrier α)
    (hcodeκA : L₁.code κ ∈ vStageIn N₁.carrier α)
    (hcodeA : ∀ i ∈ κ, L₁.code i ∈ vStageIn N₁.carrier α)
    (hprevA : ∀ i ∈ κ, L₁.previousNames i ∈ vStageIn N₁.carrier α)
    (hrefl₁ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn N₁.carrier α) →
      (Realize { z | z ∈ vStageIn N₁.carrier α } φ₁ ρ ↔ Realize N₁.carrier φ₁ ρ))
    (hrefl₂ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn N₁.carrier α) →
      (Realize { z | z ∈ vStageIn N₁.carrier α } φ₂ ρ ↔ Realize N₁.carrier φ₂ ρ))
    (hθN : Size N₁.carrier θ) :
    (L₁.code κ ∈ K₁ ∧ b₁.map (L₁.code κ) = L₂.code κ) ∧
    (∀ i ∈ a, i ∈ K₁ → L₁.code i ∈ K₁ ∧ b₁.map (L₁.code i) = L₂.code i) ∧
    (∀ i ∈ a, i ∈ K₁ →
      L₁.previousNames i ∈ K₁ ∧ b₁.map (L₁.previousNames i) = L₂.previousNames i) := by
  subst hN_eq
  obtain ⟨hVαK₁, hmapVα⟩ := bridge_fixes_vStageIn b₁ hαK₁ hαO hmapα hVαH
  have hκN : κ ∈ N₁.carrier := hκ_eq ▸ aleph2In_mem
  have haA : a ∈ vStageIn N₁.carrier α :=
    (mem_vStageIn_iff hαN hαO).mpr
      ⟨TransitiveModel.trans (TransitiveModel.trans (vStageIn_mem hαN) hκA) haκ,
        lt_trans (ZFSet.rank_lt_of_mem haκ) ((mem_vStageIn_iff hαN hαO).mp hκA).2⟩
  have hcode_κ_pair := bridge_mem_and_map_of_reflect b₁
    (fun ρ hρ ↦ hφ₁ ρ hρ) hαN hαO hVαK₁ hmapVα hrefl₁ hEK₁ hTK₁ hκK₁
    hmapE hmapT hmapκ hEA hTA hκA hcodeκA (hθN.down hVαH hcodeκA)
    ((isAtCut_iff L₁.recipe L₁.horizontal L₁.patterns hκN).mpr rfl)
    (fun _ _ hz ↦ (isAtCut_iff L₁.recipe L₁.horizontal L₁.patterns hκN).mp hz)
    (fun _ _ hz ↦ (isAtCut_iff L₂.recipe L₂.horizontal L₂.patterns hκN).mp (hrec_eq_L ▸ hz))
  have hprev_code := bridge_maps_code_and_prev (L₁ := L₁) (L₂ := L₂) hrec_eq_L b₁
    (fun ρ hρ ↦ hφ₁ ρ hρ) (fun ρ hρ ↦ hφ₂ ρ hρ) hαN hαO hVαK₁ hmapVα hrefl₁ hrefl₂
    hEK₁ hTK₁ hmapE hmapT hEA hTA haA
    (fun i hi ↦ hcodeA i ((hκ_eq ▸ isOrdinal_aleph2In).mem_trans hi haκ))
    (fun i hi ↦ hθN.down hVαH (hcodeA i ((hκ_eq ▸ isOrdinal_aleph2In).mem_trans hi haκ)))
    (fun i hi ↦ hprevA i ((hκ_eq ▸ isOrdinal_aleph2In).mem_trans hi haκ))
    (fun i hi ↦ hθN.down hVαH (hprevA i ((hκ_eq ▸ isOrdinal_aleph2In).mem_trans hi haκ)))
    (hκ_eq.symm ▸ haκ)
  exact ⟨hcode_κ_pair, hprev_code.1, hprev_code.2⟩

/-- Helper: lift a bridge fixing `record O₁` across an `ℵ₂`-cc forcing `O₁`, descend a binary
Souslin tree `T` from a larger model to `W₁[J₁]`, and conclude `b_j₁.map T = T`. -/
private theorem lift_bridge_fix_tree_abstract {W₁ : CTM.{u}} {O₁ : ForcingPoset W₁.carrier}
    {θ K : ZFSet.{u}} (b : Bridge W₁.carrier W₁.carrier θ K)
    (hO_fits : Fits O₁ θ) (hO_cc : HasAleph2CC W₁.carrier O₁)
    (hordK : record O₁ ∈ K) (hmord : b.map (record O₁) = record O₁)
    {J₁ : Set ZFSet.{u}} (hJ₁ : IsGeneric O₁ J₁)
    (hord_pres : ∀ r ∈ O₁.P, r ∈ K → ∀ J, IsGeneric O₁ J → (r ∈ J ↔ b.map r ∈ J))
    (h1_U₁ : aleph1In (W₁.extend O₁ hJ₁).carrier = aleph1In W₁.carrier)
    {U_big : Set ZFSet.{u}} [TransitiveModel U_big]
    (hsub : (W₁.extend O₁ hJ₁).carrier ⊆ U_big)
    (h1_eq : aleph1In (W₁.extend O₁ hJ₁).carrier = aleph1In U_big)
    {τ_T T : ZFSet.{u}} (hτK : τ_T ∈ K) (hτN : IsName O₁.P τ_T) (hτVal : val J₁ τ_T = T)
    (hT_big : IsBinarySouslinTreeIn U_big T) :
    IsBinarySouslinTreeIn (W₁.extend O₁ hJ₁).carrier T ∧
    ∃ b_j : Bridge (W₁.extend O₁ hJ₁).carrier (W₁.extend O₁ hJ₁).carrier θ (hullGen O₁ K J₁),
      (∀ τ ∈ K, IsName O₁.P τ → b_j.map (val J₁ τ) = val J₁ (b.map τ)) ∧
      b_j.map T = T := by
  obtain ⟨hOiP, hOiL, hOi1, hmOiP, hmOiL, hmOi1⟩ := bridge_fix_record_parts b hordK hmord
  obtain ⟨b_j, hb_j_val, -⟩ := lift_bridge b hO_fits hOiP hOiL hOi1 hO_cc hO_fits
    hmOiP hmOiL hmOi1 hJ₁ hJ₁ (fun r hr hrK ↦ hord_pres r hr hrK _ hJ₁) h1_U₁ h1_U₁
  have hT_i₁ : IsBinarySouslinTreeIn (W₁.extend O₁ hJ₁).carrier T :=
    binary_souslin_descend hsub h1_eq ⟨τ_T, b.source.inside hτK, hτN, hτVal⟩ hT_big
  have hT_fix : b_j.map T = T :=
    bridge_fixes_binary_souslin_tree b_j (mem_hullGen.mpr ⟨τ_T, hτK, hτN, hτVal⟩) hT_i₁
  exact ⟨hT_i₁, b_j, hb_j_val, hT_fix⟩

/-- Helper: extract `(b.map Q.P, b.map Q.le)` from `b.map (record Q) = triple p' l' o'`. -/
private theorem bridge_record_eq_parts {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}
    (b : Bridge V V θ K) {Q : ForcingPoset V} {p' l' o' : ZFSet.{u}} (hrecK : record Q ∈ K)
    (hmrec : b.map (record Q) = triple p' l' o') :
    Q.P ∈ K ∧ Q.le ∈ K ∧ b.map Q.P = p' ∧ b.map Q.le = l' := by
  obtain ⟨hP, hL⟩ := b.source.unpair hrecK
  obtain ⟨hLe, h1⟩ := b.source.unpair hL
  rw [record, triple, b.pair hP hL, b.pair hLe h1] at hmrec
  simp only [triple, ZFSet.pair_inj] at hmrec
  exact ⟨hP, hLe, hmrec.1, hmrec.2.1⟩

/-- Helper: transport `T ⊆ binPairs U'` from a smaller extension `U₁` containing `T` as a
binary Souslin tree with equal `ω₁`. -/
private theorem binPairs_of_subcut_extension {W₁ : CTM.{u}} {O₁ : ForcingPoset W₁.carrier}
    {J₁ : Set ZFSet.{u}} (hJ₁ : IsGeneric O₁ J₁)
    {W₂ : CTM.{u}} {O₂_old O₂ : ForcingPoset W₂.carrier}
    (hc : Cut O₂_old O₂) {J₂ : Set ZFSet.{u}} (hJ₂ : IsGeneric O₂ J₂)
    (hW_sub : W₁.carrier ⊆ W₂.carrier)
    (hP_eq : O₁.P = O₂_old.P) (hJ_eq : part O₂_old J₂ = J₁)
    (h1_eq : aleph1In (W₁.extend O₁ hJ₁).carrier = aleph1In (W₂.extend O₂ hJ₂).carrier)
    {T : ZFSet.{u}} (hT_mem : T ∈ (W₁.extend O₁ hJ₁).carrier)
    (hT_lev : ∀ t ∈ T, ∃ α ∈ aleph1In (W₁.extend O₁ hJ₁).carrier, ZFSet.IsFunc α (zfNat.{u} 2) t) :
    T ⊆ binPairs (W₂.extend O₂ hJ₂).carrier := fun t ht ↦ by
  let : TransitiveModel (W₁.extend O₁ hJ₁).carrier := (W₁.extend O₁ hJ₁).model
  let : TransitiveModel (W₂.extend O₂ hJ₂).carrier := (W₂.extend O₂ hJ₂).model
  obtain ⟨α, hα, hfn⟩ := hT_lev t ht
  obtain ⟨σ, hσW, hσN, hσv⟩ := TransitiveModel.trans hT_mem ht
  have ht_U' : t ∈ (W₂.extend O₂ hJ₂).carrier :=
    hc.extension J₂ ⟨σ, hW_sub hσW, hP_eq ▸ hσN, by rw [hJ_eq, hσv]⟩
  refine (mem_powersetIn (prod_mem aleph1In_mem
    (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))).mpr ⟨ht_U', fun p hp ↦ ?_⟩
  obtain ⟨x, hx, b', hb', rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.mem_trans hx (h1_eq ▸ hα), hb'⟩

/-- Helper: construct the lifted bridge `b₁` between `N₁` and `N₂`, verify it maps `L₁.E`, `L₁.T`,
all cut codes/previousNames below `a`, and `L₁.hor hκδ`, and transport `ForcesInHTheta psiHor`. -/
private theorem build_b1_psi2 {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {θ K₀ a α i₁ D p₀ η_T η_r₀ ρ_T ρ_r₀ ρ_p₀ : ZFSet.{u}}
    (hPane : Pane M.carrier θ K₀) (hθN : Size (M.extend _ hg).carrier θ)
    (hαM : α ∈ M.carrier) (hαO : α.IsOrdinal) (hαK₀ : α ∈ K₀)
    (hVαH : vStageIn (M.extend _ hg).carrier α ∈ space (M.extend _ hg).carrier θ)
    (haκ : a ∈ aleph2In M.carrier) (hi₁a : i₁ ∈ a) (hκK₀ : aleph2In M.carrier ∈ K₀)
    (hsame : sd.toSource.Same hg hg' a)
    (hbounds_R : Fits (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) θ)
    (hhor_κ_fits : Fits ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ)
    (hhor_κ'_fits : Fits ((sd.toSource.layout hg').hor (sd.toSource.last hg')) θ)
    {φ₁ φ₂ : ZFFormula}
    (hφ₁ : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      (∀ k, ρ k ∈ V) → (Realize V φ₁ ρ ↔ IsAtCut markAll V (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hφ₂ : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      (∀ k, ρ k ∈ V) → (Realize V φ₂ ρ ↔ IsPackTable markAll V (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hEA : (sd.toSource.layout hg).E ∈ vStageIn (M.extend _ hg).carrier α)
    (hTA : (sd.toSource.layout hg).T ∈ vStageIn (M.extend _ hg).carrier α)
    (hκA : aleph2In M.carrier ∈ vStageIn (M.extend _ hg).carrier α)
    (hcodeκA : (sd.toSource.layout hg).code (aleph2In M.carrier) ∈
      vStageIn (M.extend _ hg).carrier α)
    (hcodeA : ∀ i ∈ aleph2In M.carrier,
      (sd.toSource.layout hg).code i ∈ vStageIn (M.extend _ hg).carrier α)
    (hprevA : ∀ i ∈ aleph2In M.carrier,
      (sd.toSource.layout hg).previousNames i ∈ vStageIn (M.extend _ hg).carrier α)
    (hrefl₁ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn (M.extend _ hg).carrier α) →
      (Realize { z | z ∈ vStageIn (M.extend _ hg).carrier α } φ₁ ρ ↔
        Realize (M.extend _ hg).carrier φ₁ ρ))
    (hrefl₂ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn (M.extend _ hg).carrier α) →
      (Realize { z | z ∈ vStageIn (M.extend _ hg).carrier α } φ₂ ρ ↔
        Realize (M.extend _ hg).carrier φ₂ ρ))
    (hEK₀ : sd.E_name ∈ K₀) (hTK₀ : sd.T_name ∈ K₀) (hDK₀ : D ∈ K₀)
    (ha_eq : a = K₀ ∩ aleph2In M.carrier)
    (hD_sz : ∀ p ∈ (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P,
      apply D p ⊆ aleph2In M.carrier ∧
      HasInjectionIn M.carrier (apply D p) (aleph1In M.carrier))
    (hagree : ∀ p ∈ (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P,
      apply D p ⊆ a → (p ∈ G ↔ p ∈ G'))
    (hp₀_in : p₀ ∈ ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))).P)
    (hρT_K₀ : ρ_T ∈ K₀)
    (hρT_N : IsName (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P ρ_T)
    (hρT_v : val G ρ_T = η_T)
    (hρr_K₀ : ρ_r₀ ∈ K₀)
    (hρr_N : IsName (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P ρ_r₀)
    (hρr_v : val G ρ_r₀ = η_r₀)
    (hρp_K₀ : ρ_p₀ ∈ K₀)
    (hρp_N : IsName (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P ρ_p₀)
    (hρp_v : val G ρ_p₀ = p₀)
    (hc_K₀ : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}) ∈ K₀ ∧
      check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)) ∈ K₀ ∧
      check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)) ∈ K₀)
    (hR_K₀ : (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P ∈ K₀ ∧
      (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).le ∈ K₀ ∧
      (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).one ∈ K₀)
    (hF_psi : ForcesInHTheta ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ
      exists_psiHor.{u}.choose p₀
      (envOfList [check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)),
        (sd.toSource.layout hg).code (aleph2In M.carrier), η_r₀, η_T])) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    let κ := aleph2In M.carrier
    let N₁ := M.extend R hg; let N₂ := M.extend R hg'
    let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
    let hκδ := sd.toSource.last hg; let hκδ' := sd.toSource.last hg'
    let K₁ := hullGen R K₀ G
    let cc₀ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u})
    let cc₁ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier))
    let cc₂ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2))
    ∃ (b₁_raw : Bridge N₁.carrier N₂.carrier θ K₁),
      let b₁ : Bridge N₁.carrier N₁.carrier θ K₁ := bridgeCastRight hsame.world.symm b₁_raw
      L₁.E ∈ K₁ ∧ L₁.T ∈ K₁ ∧ b₁.map L₁.E = L₂.E ∧ b₁.map L₁.T = L₂.T ∧
      (L₁.code κ ∈ K₁ ∧ b₁.map (L₁.code κ) = L₂.code κ) ∧
      (∀ i ∈ a, i ∈ K₁ → L₁.code i ∈ K₁ ∧ b₁.map (L₁.code i) = L₂.code i) ∧
      (∀ i ∈ a, i ∈ K₁ →
        L₁.previousNames i ∈ K₁ ∧ b₁.map (L₁.previousNames i) = L₂.previousNames i) ∧
      η_T ∈ K₁ ∧ η_r₀ ∈ K₁ ∧
      (cc₀ ∈ K₁ ∧ b₁.map cc₀ = cc₀) ∧ (cc₁ ∈ K₁ ∧ b₁.map cc₁ = cc₁) ∧
      (cc₂ ∈ K₁ ∧ b₁.map cc₂ = cc₂) ∧
      (L₁.hor hκδ).P ∈ K₁ ∧ b₁.map (L₁.hor hκδ).P = (L₂.hor hκδ').P ∧
      ForcesInHTheta (L₂.hor hκδ') θ exists_psiHor.{u}.choose p₀
        (envOfList [cc₀, cc₁, cc₂, L₂.code κ, b₁_raw.map η_r₀, b₁_raw.map η_T]) := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  let κ := aleph2In M.carrier; let N₁ := M.extend R hg
  let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
  let hκδ := sd.toSource.last hg; let hκδ' := sd.toSource.last hg'
  let hi₁κ : i₁ ∈ κ := isOrdinal_aleph2In.mem_trans hi₁a haκ
  let hi₁δ := sd.toSource.index hg hi₁κ; let K₁ := hullGen R K₀ G
  have hN_eq : N₁ = M.extend R hg' := ctm_ext hsame.world
  obtain ⟨b₁_raw, hb₁_val, -⟩ := lift_identity_bridge sd hg hg' hPane hbounds_R
    hR_K₀.1 hR_K₀.2.1 hR_K₀.2.2 hDK₀ ha_eq hD_sz hagree
  let b₁ : Bridge N₁.carrier N₁.carrier θ K₁ := bridgeCastRight hsame.world.symm b₁_raw
  have hEK₁ : L₁.E ∈ K₁ := mem_hullGen.mpr ⟨sd.E_name, hEK₀, sd.E_isName,
    ((sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.1).symm⟩
  have hTK₁ : L₁.T ∈ K₁ := mem_hullGen.mpr ⟨sd.T_name, hTK₀, sd.T_isName,
    ((sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.2.1).symm⟩
  have hmapE : b₁.map L₁.E = L₂.E := by
    change b₁_raw.map L₁.E = L₂.E
    rw [show L₁.E = val G sd.E_name from (sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.1,
      hb₁_val _ hEK₀ sd.E_isName]
    exact ((sd.chain hg').choose_spec.2.2.2.2.2.2.2.2.2.2.1).symm
  have hmapT : b₁.map L₁.T = L₂.T := by
    change b₁_raw.map L₁.T = L₂.T
    rw [show L₁.T = val G sd.T_name from (sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.2.1,
      hb₁_val _ hTK₀ sd.T_isName]
    exact ((sd.chain hg').choose_spec.2.2.2.2.2.2.2.2.2.2.2.1).symm
  have hκK₁ : κ ∈ K₁ := mem_hullGen.mpr ⟨check R.one κ, hPane.check_mem hR_K₀.2.2 hκK₀,
    isName_check R.one_mem_P κ, val_check hg.one_mem κ⟩
  have hmapκ : b₁.map κ = κ := by
    have h2 : aleph2In N₁.carrier = κ := sd.toSource.second hg
    exact h2 ▸ bridge_fixes_aleph2In b₁ (h2.symm ▸ hκK₁)
  have hαK₁ : α ∈ K₁ := mem_hullGen.mpr ⟨check R.one α, hPane.check_mem hR_K₀.2.2 hαK₀,
    isName_check R.one_mem_P α, val_check hg.one_mem α⟩
  have hmapα : b₁.map α = α := by
    change b₁_raw.map α = α
    rw [show α = val G (check R.one α) from (val_check hg.one_mem α).symm,
      hb₁_val _ (hPane.check_mem hR_K₀.2.2 hαK₀) (isName_check R.one_mem_P α)]
    exact (val_check hg'.one_mem α).trans (val_check hg.one_mem α).symm
  obtain ⟨hcode_κ_pair, hprev_code⟩ := bridge_codes_of_reflect hN_eq L₁ L₂
    ((sd.recipe_eq hg).trans (sd.recipe_eq hg').symm) (sd.toSource.second hg) haκ
    (subset_genericExtension _ hg.one_mem hαM) hαO hαK₁ hκK₁ b₁ hmapα hmapκ hVαH
    hEK₁ hTK₁ hmapE hmapT
    (fun ρ hρ ↦ by rw [sd.recipe_eq hg]; exact hφ₁ ρ hρ)
    (fun ρ hρ ↦ by rw [sd.recipe_eq hg]; exact hφ₂ ρ hρ)
    hEA hTA hκA hcodeκA hcodeA hprevA hrefl₁ hrefl₂ hθN
  have hηT_K₁ : η_T ∈ K₁ := mem_hullGen.mpr ⟨ρ_T, hρT_K₀, hρT_N, hρT_v⟩
  have hηr_K₁ : η_r₀ ∈ K₁ := mem_hullGen.mpr ⟨ρ_r₀, hρr_K₀, hρr_N, hρr_v⟩
  have hp₀_K₁ : p₀ ∈ K₁ := mem_hullGen.mpr ⟨ρ_p₀, hρp_K₀, hρp_N, hρp_v⟩
  have hmap_p₀ : b₁.map p₀ = p₀ := b₁.simple hp₀_K₁ (sd.toSource.real hg i₁ hi₁κ hi₁δ p₀ hp₀_in)
  have hcc_K₁ (c : ZFSet.{u}) (hc : c ∈ K₀) : c ∈ K₁ ∧ b₁.map c = c :=
    ⟨mem_hullGen.mpr ⟨check R.one c, hPane.check_mem hR_K₀.2.2 hc,
        isName_check R.one_mem_P c, val_check hg.one_mem c⟩,
      by change b₁_raw.map c = c
         rw [show c = val G (check R.one c) from (val_check hg.one_mem c).symm,
           hb₁_val _ (hPane.check_mem hR_K₀.2.2 hc) (isName_check R.one_mem_P c)]
         exact (val_check hg'.one_mem c).trans (val_check hg.one_mem c).symm⟩
  obtain ⟨hcc₀K, hmcc₀⟩ := hcc_K₁ _ hc_K₀.1
  obtain ⟨hcc₁K, hmcc₁⟩ := hcc_K₁ _ hc_K₀.2.1
  obtain ⟨hcc₂K, hmcc₂⟩ := hcc_K₁ _ hc_K₀.2.2
  obtain ⟨hHκP, hHκLe, hmHκP, hmHκL⟩ := bridge_record_eq_parts b₁ (Q := L₁.hor hκδ)
    (p' := (L₂.hor hκδ').P) (l' := (L₂.hor hκδ').le) (o' := (L₂.hor hκδ').one)
    (L₁.read hκδ ▸ b₁.source.lookup hEK₁ hκK₁)
    (by rw [← L₁.read hκδ, b₁.lookup hEK₁ hκK₁, hmapE, hmapκ, L₂.read hκδ']; rfl)
  have hF_psi₂ := bridge_transfer_psiHor b₁_raw (L₁.hor hκδ) (L₂.hor hκδ')
    hhor_κ_fits hhor_κ'_fits hHκP hHκLe hmHκP hmHκL hp₀_K₁ hmap_p₀
    hcc₀K hmcc₀ hcc₁K hmcc₁ hcc₂K hmcc₂ hcode_κ_pair.1 hcode_κ_pair.2 hηr_K₁ hηT_K₁ hF_psi
  exact ⟨b₁_raw, hEK₁, hTK₁, hmapE, hmapT, hcode_κ_pair, hprev_code.1, hprev_code.2,
    hηT_K₁, hηr_K₁, ⟨hcc₀K, hmcc₀⟩, ⟨hcc₁K, hmcc₁⟩, ⟨hcc₂K, hmcc₂⟩, hHκP, hmHκP, hF_psi₂⟩

/-- Helper: evaluate a horizontal name `η` at `H_κ'` via a bridge `b_i₁` agreeing on cut `i₁`. -/
private theorem val_prime_eq_map_cut {N₁ N₂ : CTM.{u}} {θ K₁ i₁ η τ : ZFSet.{u}}
    {L₁ : Layout N₁} {L₂ : Layout N₂} {hi₁δ : i₁ ∈ L₁.δ} {hκδ' : aleph2In M.carrier ∈ L₂.δ}
    {hi₁δ' : i₁ ∈ L₂.δ} {hi₁sub : i₁ ⊆ aleph2In M.carrier}
    {H_κ H_κ' : Set ZFSet.{u}} {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
    (b₁ : Bridge N₁.carrier N₁.carrier θ K₁) (b_i₁ : Bridge W₁ W₂ θ
      (hullGen (L₁.hor hi₁δ) K₁ (part (L₁.hor hi₁δ) H_κ)))
    (hEK₁ : L₁.E ∈ K₁) (hi₁K₁ : i₁ ∈ K₁) (hhor_P_map : b₁.map (L₁.hor hi₁δ).P = (L₂.hor hi₁δ').P)
    (hH_i₁_eq : part (L₁.hor hi₁δ) H_κ = part (L₂.hor hi₁δ') H_κ')
    (hηK₁ : η ∈ K₁) (hηN : IsName (L₁.hor hi₁δ).P η)
    (hηval : val (part (L₁.hor hi₁δ) H_κ) η = τ)
    (hb_val : b_i₁.map (val (part (L₁.hor hi₁δ) H_κ) η) =
      val (part (L₁.hor hi₁δ) H_κ) (b₁.map η)) :
    val H_κ' (b₁.map η) = b_i₁.map τ := by
  rw [hηval] at hb_val
  have hη'N : IsName (L₂.hor hi₁δ').P (b₁.map η) := by
    rw [← hhor_P_map]
    exact bridge_maps_isName b₁ (b₁.source.unpair
      (L₁.read hi₁δ ▸ b₁.source.lookup hEK₁ hi₁K₁)).1 hηK₁ hηN
  have hv := val_cut_eq (L₂.cut hi₁δ' hκδ' hi₁sub) (H := H_κ') hη'N
  exact hv.trans ((congrArg (fun S ↦ val S (b₁.map η)) hH_i₁_eq.symm).trans hb_val.symm)

/-- Helper: `aleph2In M.carrier` is a `Limit` ordinal. -/
private theorem limit_aleph2In : Limit (aleph2In M.carrier) :=
  ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
      (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
   fun h ↦ ZFSet.mem_irrefl (aleph2In M.carrier).sUnion
     (ZFSet.mem_sUnion.mpr ⟨insert (aleph2In M.carrier).sUnion (aleph2In M.carrier).sUnion,
       isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩

/-- Helper: transfer `IsName`, evaluation, and `binPairs` inclusion for `T` to an extension
over `W₂` via a subcut `O_old ≤ O'` matching `O₁` and `O₂` on `J₁`. -/
private theorem subcut_eval_and_binPairs_abstract {W₁ W₂ : CTM.{u}}
    {O₁ : ForcingPoset W₁.carrier} {O_old O' : ForcingPoset W₂.carrier} {J₁ J₂ : Set ZFSet.{u}}
    {P₂ : ZFSet.{u}} (hW_ext : W₁.carrier ⊆ W₂.carrier) (hP₁₂ : O₁.P = P₂) (hP₂old : P₂ = O_old.P)
    (hJ_i₁ : IsGeneric O₁ J₁) (hc : Cut O_old O') (hJ₂ : IsGeneric O' J₂)
    (hJ_eq : part O_old J₂ = J₁)
    (h1_eq : aleph1In (W₁.extend O₁ hJ_i₁).carrier = aleph1In (W₂.extend O' hJ₂).carrier)
    {T τ_T : ZFSet.{u}} (hτN : IsName O₁.P τ_T) (hτW₁ : τ_T ∈ W₁.carrier) (hτVal : val J₁ τ_T = T)
    (hT_lev : ∀ t ∈ T, ∃ α ∈ aleph1In (W₁.extend O₁ hJ_i₁).carrier,
      ZFSet.IsFunc α (zfNat.{u} 2) t)
    {T' : ZFSet.{u}} (hτ'N : IsName P₂ T') (hT'_val : val J₁ T' = T) :
    IsName O'.P T' ∧ val J₂ T' = T ∧ T ⊆ binPairs (W₂.extend O' hJ₂).carrier := by
  have hτ'_old : IsName O_old.P T' := hP₂old ▸ hτ'N
  exact ⟨(CaptureStages.lift hc hτ'_old (G := J₂)).1,
    (val_cut_eq hc (H := J₂) hτ'_old).trans (hJ_eq.symm ▸ hT'_val),
    binPairs_of_subcut_extension hJ_i₁ hc hJ₂ hW_ext (hP₁₂.trans hP₂old) hJ_eq h1_eq
      ⟨τ_T, hτW₁, hτN, hτVal⟩ hT_lev⟩

/-- Helper: `b₁` maps `(L₁.hor hi₁δ).P` to `(L₂.hor hi₁δ').P` whenever `b₁.map L₁.E = L₂.E`. -/
private theorem hor_P_map_of_layout {N₁ N₂ : CTM.{u}} {θ K₁ i₁ κ : ZFSet.{u}}
    {L₁ : Layout N₁} {L₂ : Layout N₂} (b₁ : Bridge N₁.carrier N₁.carrier θ K₁)
    (hEK₁ : L₁.E ∈ K₁) (hmapE : b₁.map L₁.E = L₂.E) (hi₁K₁ : i₁ ∈ K₁) (hi₁κ : i₁ ∈ κ)
    (hsec : aleph2In N₁.carrier = κ) (hi₁δ : i₁ ∈ L₁.δ) (hi₁δ' : i₁ ∈ L₂.δ) :
    b₁.map (L₁.hor hi₁δ).P = (L₂.hor hi₁δ').P := by
  have hK := L₁.read hi₁δ ▸ b₁.source.lookup hEK₁ hi₁K₁
  have hm : b₁.map (record (L₁.hor hi₁δ)) = record (L₂.hor hi₁δ') := by
    rw [← L₁.read hi₁δ, ← L₂.read hi₁δ', b₁.lookup hEK₁ hi₁K₁, hmapE,
      b₁.ordinal hi₁K₁ (by rw [hsec]; exact hi₁κ)]
  obtain ⟨hP', hL'⟩ := b₁.source.unpair hK; obtain ⟨hLe', h1'⟩ := b₁.source.unpair hL'
  rw [record, triple, b₁.pair hP' hL', b₁.pair hLe' h1'] at hm
  simp only [record, triple, ZFSet.pair_inj] at hm; exact hm.1

/-- Helper: `b_i₁` fixes `record (L₁.order hH_i₁)` when `b₁` sends `L₁.code i₁` to `L₂.code i₁`. -/
private theorem bridge_fixes_order_record_cut {N₁ N₂ : CTM.{u}} {θ K₁ i₁ : ZFSet.{u}}
    {L₁ : Layout N₁} {L₂ : Layout N₂} {hi₁δ : i₁ ∈ L₁.δ} {hi₁δ' : i₁ ∈ L₂.δ}
    {H_κ H_κ' : Set ZFSet.{u}}
    {hH_i₁ : IsGeneric (L₁.hor hi₁δ) (part (L₁.hor hi₁δ) H_κ)}
    {hH_i₁' : IsGeneric (L₂.hor hi₁δ') (part (L₂.hor hi₁δ') H_κ')}
    {hH_i₁_gen₂ : IsGeneric (L₂.hor hi₁δ') (part (L₁.hor hi₁δ) H_κ)}
    (hH_i₁_eq : part (L₁.hor hi₁δ) H_κ = part (L₂.hor hi₁δ') H_κ')
    (hord_i₁_eq : record (L₁.order hH_i₁) = record (L₂.order hH_i₁_gen₂))
    (b₁ : Bridge N₁.carrier N₁.carrier θ K₁)
    (b_i₁ : Bridge (L₁.world hH_i₁).carrier (L₂.world hH_i₁_gen₂).carrier θ
      (hullGen (L₁.hor hi₁δ) K₁ (part (L₁.hor hi₁δ) H_κ)))
    (hcm : b₁.map (L₁.code i₁) = L₂.code i₁)
    (hb_val : b_i₁.map (val (part (L₁.hor hi₁δ) H_κ) (L₁.code i₁)) =
      val (part (L₁.hor hi₁δ) H_κ) (b₁.map (L₁.code i₁))) :
    b_i₁.map (record (L₁.order hH_i₁)) = record (L₁.order hH_i₁) := by
  have h1 := congrArg b_i₁.map (L₁.live hH_i₁).code.symm
  have h3 : val (part (L₁.hor hi₁δ) H_κ) (b₁.map (L₁.code i₁)) =
      val (part (L₂.hor hi₁δ') H_κ') (L₂.code i₁) := by rw [hcm, hH_i₁_eq]
  have hcast : ∀ {S₁ S₂ : Set ZFSet.{u}} (he : S₁ = S₂)
      (g₁ : IsGeneric (L₂.hor hi₁δ') S₁) (g₂ : IsGeneric (L₂.hor hi₁δ') S₂),
      record (L₂.order g₁) = record (L₂.order g₂) := by intro _ _ he _ _; subst he; rfl
  exact h1.trans (hb_val.trans (h3.trans ((L₂.live hH_i₁').code.trans
    ((hcast hH_i₁_eq.symm hH_i₁' hH_i₁_gen₂).trans hord_i₁_eq.symm))))

/-- Helper: restrict a generic filter along `P₂ = later P₁ hs`. -/
private theorem isGeneric_down_later {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁]
    [TransitiveModel W₂] {hs : W₁ ⊆ W₂} {P₁ : ForcingPoset W₁} {P₂ : ForcingPoset W₂}
    {J : Set ZFSet.{u}} (heq : P₂ = later P₁ hs) (hG : IsGeneric P₂ J) : IsGeneric P₁ J := by
  subst heq; exact CaptureMixed.generic_down _ hG

/-- Helper: `aleph1In` of the final extension of a guided layout equals `aleph1In M.carrier`. -/
private theorem aleph1_final_eq_ground {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}} (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {H : Set ZFSet.{u}} (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H)
    {J : Set ZFSet.{u}} (hJ : IsGeneric ((sd.toSource.layout hg).order hH) J) :
    aleph1In (((sd.toSource.layout hg).world hH).extend _ hJ).carrier = aleph1In M.carrier := by
  obtain ⟨X, hX⟩ := sd.guided hg
  exact ((omegaCovers_of_noNew_aleph2CC _ _
    (noNew_of_quiet ((hX.preserved (sd.toSource.last hg)).quiet hH))
    (layout_order_aleph2CC sd hg hX (sd.toSource.last hg) (by rw [sd.toSource.second hg]) hH)
    hJ).aleph1.trans (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc (sd.toSource.last hg))
      hH)).trans (sd.toSource.first hg)

/-- Helper: lift `b_i₁` across `J_{i₁}` to fix `T` and gather the `U_κ'` transfer facts
needed to evaluate `psiHor` in `W_κ'`. -/
private theorem transfer_tree_prime_data {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {θ K₀ a i₁ : ZFSet.{u}} (haκ : a ∈ aleph2In M.carrier) (hi₁a : i₁ ∈ a)
    (hsame : sd.toSource.Same hg hg' a)
    {H_κ J_κ H_κ' J_κ' : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    (hH_κ' : IsGeneric ((sd.toSource.layout hg').hor (sd.toSource.last hg')) H_κ')
    (hJ_κ' : IsGeneric ((sd.toSource.layout hg').order hH_κ') J_κ')
    (hO_fits : Fits ((sd.toSource.layout hg).order (((sd.toSource.layout hg).cut
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)) (sd.toSource.last hg)
      (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))).generic
      hH_κ)) θ)
    (hH_i₁_eq : part ((sd.toSource.layout hg).hor
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ =
      part ((sd.toSource.layout hg').hor
        (sd.toSource.index hg' (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ')
    (hJ_i₁_eq : part ((sd.toSource.layout hg).old hH_κ
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))
        (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))) J_κ =
      part ((sd.toSource.layout hg').old hH_κ'
        (sd.toSource.index hg' (isOrdinal_aleph2In.mem_trans hi₁a haκ))
        (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))) J_κ')
    (hH_i₁_gen₂ : IsGeneric ((sd.toSource.layout hg').hor
      (sd.toSource.index hg' (isOrdinal_aleph2In.mem_trans hi₁a haκ)))
      (part ((sd.toSource.layout hg).hor
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ))
    {T τ_T r₀ p₀ η_T η_r₀ : ZFSet.{u}}
    (hT : IsBinarySouslinTreeIn (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T)
    (hτN_i₁ : IsName ((sd.toSource.layout hg).order (((sd.toSource.layout hg).cut
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)) (sd.toSource.last hg)
      (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))).generic
      hH_κ)).P τ_T) (hτVal : val J_κ τ_T = T)
    (hr₀_in : r₀ ∈ ((sd.toSource.layout hg).order (((sd.toSource.layout hg).cut
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)) (sd.toSource.last hg)
      (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))).generic
      hH_κ)).P) (hr₀_Jκ : r₀ ∈ J_κ)
    (hp₀_in : p₀ ∈ ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))).P) (hp₀_Hκ : p₀ ∈ H_κ)
    (hηT_N : IsName ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))).P η_T)
    (hηT_val : val (part ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ) η_T = τ_T)
    (hηr_N : IsName ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))).P η_r₀)
    (hηr_val : val (part ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ) η_r₀ = r₀)
    (b₁ : Bridge (M.extend _ hg).carrier (M.extend _ hg).carrier θ
      (hullGen (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G))
    (hEK₁ : (sd.toSource.layout hg).E ∈
      hullGen (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hmapE : b₁.map (sd.toSource.layout hg).E = (sd.toSource.layout hg').E)
    (hi₁K₁ : i₁ ∈ hullGen (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hprev_c : ∀ i ∈ a, i ∈ hullGen (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G →
      (sd.toSource.layout hg).code i ∈
        hullGen (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G ∧
      b₁.map ((sd.toSource.layout hg).code i) = (sd.toSource.layout hg').code i)
    (hηT_K₁ : η_T ∈ hullGen (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (hηr_K₁ : η_r₀ ∈ hullGen (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
    (b_i₁ : Bridge ((sd.toSource.layout hg).world (((sd.toSource.layout hg).cut
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)) (sd.toSource.last hg)
        (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))).generic
        hH_κ)).carrier
      ((sd.toSource.layout hg').world hH_i₁_gen₂).carrier θ
      (hullGen ((sd.toSource.layout hg).hor
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)))
        (hullGen (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
        (part ((sd.toSource.layout hg).hor
          (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ)))
    (hb_i₁_val : ∀ x ∈ hullGen (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G,
      IsName ((sd.toSource.layout hg).hor
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))).P x →
      b_i₁.map (val (part ((sd.toSource.layout hg).hor
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ) x) =
      val (part ((sd.toSource.layout hg).hor
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ) (b₁.map x))
    (hb_i₁_ord : ∀ r ∈ ((sd.toSource.layout hg).order (((sd.toSource.layout hg).cut
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)) (sd.toSource.last hg)
        (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))).generic
        hH_κ)).P,
      r ∈ hullGen ((sd.toSource.layout hg).hor
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)))
        (hullGen (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) K₀ G)
        (part ((sd.toSource.layout hg).hor
          (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ) →
      b_i₁.map r ∈ ((sd.toSource.layout hg).order (((sd.toSource.layout hg).cut
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)) (sd.toSource.last hg)
        (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))).generic
        hH_κ)).P ∧ ∀ J, IsGeneric ((sd.toSource.layout hg).order (((sd.toSource.layout hg).cut
          (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)) (sd.toSource.last hg)
          (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))).generic
          hH_κ)) J → (r ∈ J ↔ b_i₁.map r ∈ J)) :
    let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
    let hi₁κ := isOrdinal_aleph2In.mem_trans hi₁a haκ
    let hi₁δ := sd.toSource.index hg hi₁κ; let hi₁δ' := sd.toSource.index hg' hi₁κ
    b₁.map (L₁.hor hi₁δ).P = (L₂.hor hi₁δ').P ∧ p₀ ∈ H_κ' ∧
    IsName (L₂.order hH_κ').P (val H_κ' (b₁.map η_T)) ∧
    val H_κ' (b₁.map η_r₀) ∈ J_κ' ∧ val J_κ' (val H_κ' (b₁.map η_T)) = T ∧
    T ⊆ binPairs (((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier) ∧
    aleph1In (((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier) =
      aleph1In M.carrier := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
  let hκδ := sd.toSource.last hg; let hκδ' := sd.toSource.last hg'
  let hi₁κ : i₁ ∈ aleph2In M.carrier := isOrdinal_aleph2In.mem_trans hi₁a haκ
  let hi₁δ := sd.toSource.index hg hi₁κ; let hi₁δ' := sd.toSource.index hg' hi₁κ
  let K₁ := hullGen R K₀ G
  let hH_i₁ := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ
  let hH_i₁' := (L₂.cut hi₁δ' hκδ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ'
  have hhor_eq_i₁ := (hsame.records i₁ ((isOrdinal_aleph2In.mem haκ).subset_of_mem hi₁a)
    hi₁δ hi₁δ').1
  have hhor_P_i₁_map := hor_P_map_of_layout b₁ hEK₁ hmapE hi₁K₁ hi₁κ (sd.toSource.second hg)
    hi₁δ hi₁δ'
  have hp₀_Hκ' : p₀ ∈ H_κ' := by
    have hp : p₀ ∈ part (L₁.hor hi₁δ) H_κ := ⟨hp₀_in, hp₀_Hκ⟩
    rw [hH_i₁_eq] at hp; exact hp.2
  have hηT_val' := val_prime_eq_map_cut b₁ b_i₁ hEK₁ hi₁K₁ hhor_P_i₁_map hH_i₁_eq hηT_K₁ hηT_N
    hηT_val (hb_i₁_val η_T hηT_K₁ hηT_N) (hκδ' := hκδ')
    (hi₁sub := isOrdinal_aleph2In.subset_of_mem hi₁κ)
  have hηr_val' := val_prime_eq_map_cut b₁ b_i₁ hEK₁ hi₁K₁ hhor_P_i₁_map hH_i₁_eq hηr_K₁ hηr_N
    hηr_val (hb_i₁_val η_r₀ hηr_K₁ hηr_N) (hκδ' := hκδ')
    (hi₁sub := isOrdinal_aleph2In.subset_of_mem hi₁κ)
  have hord_i₁_eq := order_eq_of_same sd.toSource hg hg' hsame (sd.recipe_eq hg) (sd.recipe_eq hg')
    ((isOrdinal_aleph2In.mem haκ).subset_of_mem hi₁a) hi₁δ hi₁δ' hH_i₁ hH_i₁_gen₂
  have hW_i₁_eq : (L₂.world hH_i₁_gen₂).carrier = (L₁.world hH_i₁).carrier :=
    (world_eq_of_hor_eq (ctm_ext hsame.world) hi₁δ hi₁δ' hhor_eq_i₁ hH_i₁ hH_i₁_gen₂).symm
  let b_i₁' : Bridge (L₁.world hH_i₁).carrier (L₁.world hH_i₁).carrier θ
      (hullGen (L₁.hor hi₁δ) K₁ (part (L₁.hor hi₁δ) H_κ)) := bridgeCastRight hW_i₁_eq b_i₁
  have hc_i₁ := cut_old_at_kappa L₁ limit_aleph2In hκδ hH_κ hi₁κ
  have hc_i₁' := cut_old_at_kappa L₂ limit_aleph2In hκδ' hH_κ' hi₁κ
  have hJ_i₁_gen := isGeneric_down_later (L₁.old_eq hH_κ hi₁δ _) (hc_i₁.generic hJ_κ)
  have hτ_K_i₁ := mem_hullGen.mpr ⟨η_T, hηT_K₁, hηT_N, hηT_val⟩
  have hr₀_K_i₁ := mem_hullGen.mpr ⟨η_r₀, hηr_K₁, hηr_N, hηr_val⟩
  have hT_val_i₁ : val (part (L₁.old hH_κ hi₁δ (isOrdinal_aleph2In.subset_of_mem hi₁κ)) J_κ)
      τ_T = T := (val_cut_eq hc_i₁ (by rw [L₁.old_eq hH_κ hi₁δ _]; exact hτN_i₁)).symm.trans hτVal
  have hord_i₁_K : record (L₁.order hH_i₁) ∈ hullGen (L₁.hor hi₁δ) K₁ (part (L₁.hor hi₁δ) H_κ) :=
    mem_hullGen.mpr ⟨L₁.code i₁, (hprev_c i₁ hi₁a hi₁K₁).1, (L₁.name hi₁δ).isName,
      (L₁.live hH_i₁).code⟩
  have hm_ord_i₁ : b_i₁'.map (record (L₁.order hH_i₁)) = record (L₁.order hH_i₁) :=
    bridge_fixes_order_record_cut hH_i₁_eq hord_i₁_eq b₁ b_i₁ (hprev_c i₁ hi₁a hi₁K₁).2
      (hb_i₁_val (L₁.code i₁) (hprev_c i₁ hi₁a hi₁K₁).1 (L₁.name hi₁δ).isName) (hH_i₁' := hH_i₁')
  have h1U := aleph1_final_eq_ground sd hg hH_κ hJ_κ
  have h1U' := aleph1_final_eq_ground sd hg' hH_κ' hJ_κ'
  have h1_i₁ : aleph1In ((L₁.world hH_i₁).extend _ hJ_i₁_gen).carrier = aleph1In M.carrier :=
    ((hX₁.preserved hi₁δ).quiet hH_i₁ _ hJ_i₁_gen).aleph1.trans
      ((ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hi₁δ) hH_i₁).trans (sd.toSource.first hg))
  have hsub_i₁_κ : ((L₁.world hH_i₁).extend _ hJ_i₁_gen).carrier ⊆
      (((L₁.world hH_κ).extend _ hJ_κ).carrier) := fun x ⟨σ, hσ, hσN, hσv⟩ ↦ by
    have hσN_old : IsName (L₁.old hH_κ hi₁δ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).P σ := by
      rw [L₁.old_eq hH_κ hi₁δ _]; exact hσN
    exact ⟨σ, (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).extension H_κ hσ,
      isName_mono hc_i₁.sub hσN_old, (val_cut_eq hc_i₁ hσN_old).trans hσv⟩
  obtain ⟨hT_i₁, b_j₁, hb_j₁_val, hT_fix⟩ := lift_bridge_fix_tree_abstract b_i₁' hO_fits
    (layout_order_aleph2CC sd hg hX₁ hi₁δ
      (by rw [sd.toSource.second hg]; exact isOrdinal_aleph2In.subset_of_mem hi₁κ) hH_i₁)
    hord_i₁_K hm_ord_i₁ hJ_i₁_gen (fun r hr hrK J hJ ↦ (hb_i₁_ord r hr hrK).2 J hJ)
    (((hX₁.preserved hi₁δ).quiet hH_i₁ _ hJ_i₁_gen).aleph1)
    hsub_i₁_κ (h1_i₁.trans h1U.symm) hτ_K_i₁ hτN_i₁ hT_val_i₁ hT
  have hord_i₁_P : (L₁.order hH_i₁).P = (L₂.order hH_i₁_gen₂).P := by
    have h := hord_i₁_eq; simp only [record, triple, ZFSet.pair_inj] at h; exact h.1
  have hord_old_i₁_P : (L₂.order hH_i₁_gen₂).P =
      (L₂.old hH_κ' hi₁δ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).P := by
    have hcast : ∀ {S₁ S₂ : Set ZFSet.{u}} (he : S₁ = S₂)
        (g₁ : IsGeneric (L₂.hor hi₁δ') S₁) (g₂ : IsGeneric (L₂.hor hi₁δ') S₂),
        (L₂.order g₁).P = (L₂.order g₂).P := by intro _ _ he _ _; subst he; rfl
    exact (hcast hH_i₁_eq hH_i₁_gen₂ hH_i₁').trans
      (congrArg ForcingPoset.P (L₂.old_eq hH_κ' hi₁δ' _)).symm
  have hτ'_O_i₁ : IsName (L₂.order hH_i₁_gen₂).P (b_i₁.map τ_T) := by
    rw [← hord_i₁_P, ← (bridge_fix_record_parts b_i₁' hord_i₁_K hm_ord_i₁).2.2.2.1]
    exact bridge_maps_isName b_i₁' (b_i₁'.source.unpair hord_i₁_K).1 hτ_K_i₁ hτN_i₁
  have hW_ext : ∀ σ ∈ (L₁.world hH_i₁).carrier, σ ∈ (L₂.world hH_κ').carrier := fun σ hσW ↦
    (L₂.cut hi₁δ' hκδ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).extension H_κ' (by
      have hσW' : σ ∈ (L₂.world hH_i₁_gen₂).carrier := hW_i₁_eq.symm ▸ hσW
      change σ ∈ genericExtension (M.extend R hg').carrier (L₂.hor hi₁δ').P
        (part (L₂.hor hi₁δ') H_κ')
      rw [← hH_i₁_eq]; exact hσW')
  obtain ⟨hτ'_O_κ', hT_eq_eval, hT_sub_bp'⟩ := subcut_eval_and_binPairs_abstract hW_ext hord_i₁_P
    hord_old_i₁_P hJ_i₁_gen hc_i₁' hJ_κ' hJ_i₁_eq.symm (h1_i₁.trans h1U'.symm) hτN_i₁
    (b_i₁'.source.inside hτ_K_i₁) hT_val_i₁ hT_i₁.1 (T' := b_i₁.map τ_T) hτ'_O_i₁
    ((hb_j₁_val τ_T hτ_K_i₁ hτN_i₁).symm.trans (hT_val_i₁.symm ▸ hT_fix))
  have hr₀'_J' : val H_κ' (b₁.map η_r₀) ∈ J_κ' := by
    rw [hηr_val']
    have hr_in : b_i₁.map r₀ ∈
        part (L₁.old hH_κ hi₁δ (isOrdinal_aleph2In.subset_of_mem hi₁κ)) J_κ :=
      ⟨by rw [L₁.old_eq hH_κ hi₁δ _]; exact (hb_i₁_ord r₀ hr₀_in hr₀_K_i₁).1,
        ((hb_i₁_ord r₀ hr₀_in hr₀_K_i₁).2 _ hJ_i₁_gen).mp
          ⟨by rw [L₁.old_eq hH_κ hi₁δ _]; exact hr₀_in, hr₀_Jκ⟩ |>.2⟩
    exact (hJ_i₁_eq ▸ hr_in).2
  exact ⟨hhor_P_i₁_map, hp₀_Hκ', hηT_val' ▸ hτ'_O_κ', hr₀'_J', hηT_val' ▸ hT_eq_eval,
    hT_sub_bp', h1U'⟩

/-- Helper: Case 2 final transfer — given `G', H_κ', J_κ'` extending `H_a, J_a` with an
uncountable antichain `B ⊆ T` in `U_κ'`, transport `ForcesInHTheta psiHor` along `b₁` to
prove `IsBinarySouslinTreeIn U_κ' T` and derive a contradiction. -/
private theorem unmarked_transfer_contra {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁) {θ K₀ a α i₁ : ZFSet.{u}}
    (hPane : Pane M.carrier θ K₀) (hθN : Size (M.extend _ hg).carrier θ)
    (hθN' : Size (M.extend _ hg').carrier θ) (hαM : α ∈ M.carrier) (hαO : α.IsOrdinal)
    (hαK₀ : α ∈ K₀) (hVαH : vStageIn (M.extend _ hg).carrier α ∈ space (M.extend _ hg).carrier θ)
    (haκ : a ∈ aleph2In M.carrier) (hi₁a : i₁ ∈ a) (hi₁K₀ : i₁ ∈ K₀)
    (hκK₀ : aleph2In M.carrier ∈ K₀) (hsame : sd.toSource.Same hg hg' a)
    (hbounds_R : Fits (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) θ)
    (hhor_κ_fits : Fits ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ)
    (hhor_κ'_fits : Fits ((sd.toSource.layout hg').hor (sd.toSource.last hg')) θ)
    (hWκ'_ok : ∀ H (hH : IsGeneric ((sd.toSource.layout hg').hor (sd.toSource.last hg')) H),
      let L₂ := sd.toSource.layout hg'; let W := L₂.world hH
      Size W.carrier θ ∧ Fits (L₂.order hH) θ ∧ ∀ J (hJ : IsGeneric (L₂.order hH) J),
        let U := W.extend (L₂.order hH) hJ; letI : TransitiveModel U.carrier := U.model
        Size U.carrier θ ∧ powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ ∧
        powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈ space U.carrier θ)
    (hcut_ok : ∀ i, ∀ hi : i ∈ aleph2In M.carrier,
      let L₁ := sd.toSource.layout hg; let hiδ := sd.toSource.index hg hi
      Fits (L₁.hor hiδ) θ ∧ ∀ H (hH : IsGeneric (L₁.hor hiδ) H), Fits (L₁.order hH) θ ∧
        ∀ J (hJ : IsGeneric (L₁.order hH) J),
          let U := (L₁.world hH).extend (L₁.order hH) hJ; letI := U.model
          powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ ∧
          powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈ space U.carrier θ)
    {φ₁ φ₂ : ZFFormula}
    (hφ₁ : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      (∀ k, ρ k ∈ V) → (Realize V φ₁ ρ ↔ IsAtCut markAll V (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hφ₂ : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      (∀ k, ρ k ∈ V) → (Realize V φ₂ ρ ↔ IsPackTable markAll V (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hEA : (sd.toSource.layout hg).E ∈ vStageIn (M.extend _ hg).carrier α)
    (hTA : (sd.toSource.layout hg).T ∈ vStageIn (M.extend _ hg).carrier α)
    (hκA : aleph2In M.carrier ∈ vStageIn (M.extend _ hg).carrier α)
    (hcodeκA : (sd.toSource.layout hg).code (aleph2In M.carrier) ∈
      vStageIn (M.extend _ hg).carrier α)
    (hcodeA : ∀ i ∈ aleph2In M.carrier,
      (sd.toSource.layout hg).code i ∈ vStageIn (M.extend _ hg).carrier α)
    (hprevA : ∀ i ∈ aleph2In M.carrier,
      (sd.toSource.layout hg).previousNames i ∈ vStageIn (M.extend _ hg).carrier α)
    (hrefl₁ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn (M.extend _ hg).carrier α) →
      (Realize { z | z ∈ vStageIn (M.extend _ hg).carrier α } φ₁ ρ ↔
        Realize (M.extend _ hg).carrier φ₁ ρ))
    (hrefl₂ : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn (M.extend _ hg).carrier α) →
      (Realize { z | z ∈ vStageIn (M.extend _ hg).carrier α } φ₂ ρ ↔
        Realize (M.extend _ hg).carrier φ₂ ρ))
    (hEK₀ : sd.E_name ∈ K₀) (hTK₀ : sd.T_name ∈ K₀) {D : ZFSet.{u}} (hDK₀ : D ∈ K₀)
    (ha_eq : a = K₀ ∩ aleph2In M.carrier)
    (hD_sz : ∀ p ∈ (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P,
      apply D p ⊆ aleph2In M.carrier ∧ HasInjectionIn M.carrier (apply D p) (aleph1In M.carrier))
    (hagree : ∀ p ∈ (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P,
      apply D p ⊆ a → (p ∈ G ↔ p ∈ G'))
    {H_κ : Set ZFSet.{u}} (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}} (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {H_κ' : Set ZFSet.{u}}
    (hH_κ' : IsGeneric ((sd.toSource.layout hg').hor (sd.toSource.last hg')) H_κ')
    {J_κ' : Set ZFSet.{u}} (hJ_κ' : IsGeneric ((sd.toSource.layout hg').order hH_κ') J_κ')
    (hH_i₁_eq : part ((sd.toSource.layout hg).hor
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ =
      part ((sd.toSource.layout hg').hor
        (sd.toSource.index hg' (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ')
    (hJ_i₁_eq : part ((sd.toSource.layout hg).old hH_κ
        (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))
        (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))) J_κ =
      part ((sd.toSource.layout hg').old hH_κ'
        (sd.toSource.index hg' (isOrdinal_aleph2In.mem_trans hi₁a haκ))
        (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))) J_κ')
    {T τ_T r₀ p₀ η_T η_r₀ ρ_T ρ_r₀ ρ_p₀ B : ZFSet.{u}}
    (_hTU : T ∈ (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier)
    (hT : IsBinarySouslinTreeIn (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T)
    (hτN_i₁ : IsName ((sd.toSource.layout hg).order (((sd.toSource.layout hg).cut
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)) (sd.toSource.last hg)
      (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))).generic
      hH_κ)).P τ_T) (hτVal : val J_κ τ_T = T)
    (hr₀_in : r₀ ∈ ((sd.toSource.layout hg).order (((sd.toSource.layout hg).cut
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ)) (sd.toSource.last hg)
      (isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi₁a haκ))).generic
      hH_κ)).P) (hr₀_Jκ : r₀ ∈ J_κ)
    (hp₀_in : p₀ ∈ ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))).P) (hp₀_Hκ : p₀ ∈ H_κ)
    (hηT_N : IsName ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))).P η_T)
    (hηT_val : val (part ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ) η_T = τ_T)
    (hηr_N : IsName ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))).P η_r₀)
    (hηr_val : val (part ((sd.toSource.layout hg).hor
      (sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi₁a haκ))) H_κ) η_r₀ = r₀)
    (hρT_K₀ : ρ_T ∈ K₀)
    (hρT_N : IsName (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P ρ_T)
    (hρT_v : val G ρ_T = η_T) (hρr_K₀ : ρ_r₀ ∈ K₀)
    (hρr_N : IsName (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P ρ_r₀)
    (hρr_v : val G ρ_r₀ = η_r₀) (hρp_K₀ : ρ_p₀ ∈ K₀)
    (hρp_N : IsName (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P ρ_p₀)
    (hρp_v : val G ρ_p₀ = p₀)
    (hc_K₀ : check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}) ∈ K₀ ∧
      check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)) ∈ K₀ ∧
      check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)) ∈ K₀)
    (hR_K₀ : (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P ∈ K₀ ∧
      (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).le ∈ K₀ ∧
      (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).one ∈ K₀)
    (hF_psi : ForcesInHTheta ((sd.toSource.layout hg).hor (sd.toSource.last hg)) θ
      exists_psiHor.{u}.choose p₀
      (envOfList [check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)),
        check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)),
        (sd.toSource.layout hg).code (aleph2In M.carrier), η_r₀, η_T]))
    (hBU : B ∈ (((sd.toSource.layout hg').world hH_κ').extend _ hJ_κ').carrier) (hBT : B ⊆ T)
    (hBanti : ∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ s ⊆ t)
    (hBunc : ¬ IsCountableIn (((sd.toSource.layout hg').world hH_κ').extend _ hJ_κ').carrier B) :
    False := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
  let hi₁κ : i₁ ∈ aleph2In M.carrier := isOrdinal_aleph2In.mem_trans hi₁a haκ
  let hi₁δ := sd.toSource.index hg hi₁κ; let hi₁δ' := sd.toSource.index hg' hi₁κ
  obtain ⟨b₁_raw, hEK₁, hTK₁, hmapE, hmapT, hcode_κ_pair, hprev_c, hprev_p,
      hηT_K₁, hηr_K₁, ⟨hcc₀K, hmcc₀⟩, ⟨hcc₁K, hmcc₁⟩, ⟨hcc₂K, hmcc₂⟩, hHκP, hmHκP, hF_psi₂⟩ :=
    build_b1_psi2 sd hg hg' hPane hθN hαM hαO hαK₀ hVαH haκ hi₁a hκK₀ hsame hbounds_R
      hhor_κ_fits hhor_κ'_fits hφ₁ hφ₂ hEA hTA hκA hcodeκA hcodeA hprevA hrefl₁ hrefl₂
      hEK₀ hTK₀ hDK₀ ha_eq hD_sz hagree hp₀_in hρT_K₀ hρT_N hρT_v hρr_K₀ hρr_N hρr_v
      hρp_K₀ hρp_N hρp_v hc_K₀ hR_K₀ hF_psi
  let b₁ : Bridge (M.extend R hg).carrier (M.extend R hg).carrier θ (hullGen R K₀ G) :=
    bridgeCastRight hsame.world.symm b₁_raw
  let hH_i₁ := (L₁.cut hi₁δ (sd.toSource.last hg) (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic
    hH_κ
  let hH_i₁' := (L₂.cut hi₁δ' (sd.toSource.last hg')
    (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ'
  have hi₁K₁ : i₁ ∈ hullGen R K₀ G := mem_hullGen.mpr ⟨check R.one i₁,
    hPane.check_mem hR_K₀.2.2 hi₁K₀, isName_check R.one_mem_P i₁, val_check hg.one_mem i₁⟩
  have hH_i₁_gen₂ : IsGeneric (L₂.hor hi₁δ') (part (L₁.hor hi₁δ) H_κ) := hH_i₁_eq ▸ hH_i₁'
  let cc₀ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u})
  let cc₁ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier))
  let cc₂ := check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2))
  have hL₂_hor_fits : ∀ i ∈ a, ∀ hi : i ∈ L₂.δ, Fits (L₂.hor hi) θ := fun i hi hi₂ ↦ by
    have hiκ := isOrdinal_aleph2In.mem_trans hi haκ
    have h1 := (hsame.records i ((isOrdinal_aleph2In.mem haκ).subset_of_mem hi)
      (sd.toSource.index hg hiκ) hi₂).1
    have hcast_fits : ∀ {Na Nb : CTM.{u}} (hN : Na.carrier = Nb.carrier)
        {P₁ : ForcingPoset Na.carrier} {P₂ : ForcingPoset Nb.carrier},
        record P₁ = record P₂ → Fits P₁ θ → Fits P₂ θ := by
      rintro ⟨V₁, hV₁⟩ ⟨V₂, hV₂⟩ hN P₁ P₂ hr hF
      dsimp only at hN P₁ P₂; subst hN; exact record_inj hr ▸ hF
    exact hcast_fits hsame.world h1 (hcut_ok i hiκ).1
  obtain ⟨b_i₁, hb_i₁_val, -, hb_i₁_ord⟩ := equiv_of_same_at_cut_pair (ctm_ext hsame.world) hX₁
    (by rw [sd.toSource.second hg]; exact haκ)
    (fun i hi ↦ sd.toSource.index hg (isOrdinal_aleph2In.mem_trans hi haκ))
    (fun i hi ↦ sd.toSource.index hg' (isOrdinal_aleph2In.mem_trans hi haκ))
    (fun i hi h1 h2 ↦ hsame.records i hi h1 h2) (sd.recipe_eq hg) (sd.recipe_eq hg')
    (fun i hi h1 h2 H g1 g2 ↦ order_eq_of_same sd.toSource hg hg' hsame
      (sd.recipe_eq hg) (sd.recipe_eq hg') hi h1 h2 g1 g2)
    (fun hi ↦ (sd.chainAt hg).hor_ccc hi) (fun hi ↦ (sd.chainAt hg').hor_ccc hi)
    (fun i hi hi₁ H hH ↦ layout_order_aleph2CC sd hg hX₁ hi₁
      (by rw [sd.toSource.second hg]
          exact isOrdinal_aleph2In.subset_of_mem (isOrdinal_aleph2In.mem_trans hi haκ)) hH)
    (fun i hi hi₁ p hp ↦ sd.toSource.real hg i (isOrdinal_aleph2In.mem_trans hi haκ) hi₁ p hp)
    (fun i hi hi₁ t ht ↦ sd.toSource.pattern hg i (isOrdinal_aleph2In.mem_trans hi haκ) hi₁ t ht)
    b₁ hEK₁ hTK₁ hmapE hmapT hprev_c hprev_p
    (fun i hi _ ↦ (hcut_ok i (isOrdinal_aleph2In.mem_trans hi haκ)).1) hL₂_hor_fits
    (fun i hi _ H hH ↦ ((hcut_ok i (isOrdinal_aleph2In.mem_trans hi haκ)).2 H hH).1)
    (fun i hi _ H hH J hJ ↦ ((hcut_ok i (isOrdinal_aleph2In.mem_trans hi haκ)).2 H hH).2 J hJ)
    hi₁a hi₁K₁ hi₁δ hi₁δ' (part (L₁.hor hi₁δ) H_κ) hH_i₁ hH_i₁_gen₂
  obtain ⟨-, hp₀_Hκ', hτ'_O_κ', hr₀'_J', hT_eq_eval, hT_sub_bp', h1U'⟩ :=
    transfer_tree_prime_data sd hg hg' hX₁ haκ hi₁a hsame hH_κ hJ_κ hH_κ' hJ_κ'
      ((hcut_ok i₁ hi₁κ).2 _ hH_i₁).1 hH_i₁_eq hJ_i₁_eq hH_i₁_gen₂ hT hτN_i₁ hτVal hr₀_in hr₀_Jκ
      hp₀_in hp₀_Hκ hηT_N hηT_val hηr_N hηr_val b₁ hEK₁ hmapE hi₁K₁ hprev_c hηT_K₁ hηr_K₁
      b_i₁ hb_i₁_val hb_i₁_ord
  obtain ⟨hθW', hO'_fits, hU'_ok⟩ := hWκ'_ok H_κ' hH_κ'
  obtain ⟨hθU', hPT', hPf'⟩ := hU'_ok J_κ' hJ_κ'
  have hQ'1 : (L₂.hor (sd.toSource.last hg')).one = ∅ := (sd.chainAt hg').hor_top _
  refine eval_psiHor_contra_abstract (N₂ := M.extend R hg') (Q₂ := L₂.hor (sd.toSource.last hg'))
    hθN' hhor_κ'_fits hQ'1 (sd.toSource.first hg') hH_κ' hp₀_Hκ'
    ⟨L₂.order hH_κ', J_κ', hJ_κ', hθW', hO'_fits, (L₂.live hH_κ').top, (L₂.live hH_κ').code,
      hθU', h1U', hPT', hPf', hτ'_O_κ', hr₀'_J', hT_eq_eval, hT_sub_bp', hBU, hBT, hBanti, hBunc⟩
    (fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _
      · exact Eq.ndrec (motive := (· ∈ space (M.extend R hg').carrier θ))
          (b₁_raw.image hcc₀K) hmcc₀
      · exact Eq.ndrec (motive := (· ∈ space (M.extend R hg').carrier θ))
          (b₁_raw.image hcc₁K) hmcc₁
      · exact Eq.ndrec (motive := (· ∈ space (M.extend R hg').carrier θ))
          (b₁_raw.image hcc₂K) hmcc₂
      exacts [hcode_κ_pair.2 ▸ b₁_raw.image hcode_κ_pair.1,
        b₁_raw.image hηr_K₁, b₁_raw.image hηT_K₁,
        b₁_raw.target.down (ordinal_mem_heredCardLtIn b₁_raw.target.mem b₁_raw.target.regular.1
          b₁_raw.target.omega) ZFSet.omega_zero])
    (fun i ↦ by
      have h1 : (∅ : ZFSet.{u}) ∈ (L₂.hor (sd.toSource.last hg')).P :=
        hQ'1 ▸ (L₂.hor (sd.toSource.last hg')).one_mem_P
      rcases i with _ | _ | _ | _ | _ | _ | _
      exacts [isName_check h1 _, isName_check h1 _, isName_check h1 _,
        (L₂.name (sd.toSource.last hg')).isName,
        hmHκP ▸ bridge_maps_isName b₁ hHκP hηr_K₁ (CaptureStages.lift
          (L₁.cut hi₁δ (sd.toSource.last hg) (isOrdinal_aleph2In.subset_of_mem hi₁κ))
          hηr_N (G := H_κ)).1,
        hmHκP ▸ bridge_maps_isName b₁ hHκP hηT_K₁ (CaptureStages.lift
          (L₁.cut hi₁δ (sd.toSource.last hg) (isOrdinal_aleph2In.subset_of_mem hi₁κ))
          hηT_N (G := H_κ)).1,
        isName_empty _]) hF_psi₂

/-- Helper: transport `IsGeneric` across equal CTM carriers and equal poset records. -/
private theorem cast_generic_of_record {Va Vb : Set ZFSet.{u}}
    [TransitiveModel Va] [TransitiveModel Vb] (hN : Va = Vb)
    {P₁ : ForcingPoset Va} {P₂ : ForcingPoset Vb}
    (hr : record P₁ = record P₂) {H : Set ZFSet.{u}} (hG : IsGeneric P₁ H) :
    IsGeneric P₂ H := by
  subst hN
  have hP : P₁ = P₂ := record_inj hr; subst hP; exact hG

/-- Helper: Step 1 data locating a putative final binary Souslin tree `T` at a cut `i₁ < κ`
with nice names in `M` and `N₁`. -/
private theorem locate_tree_data {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}}
    (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {T : ZFSet.{u}}
    (hTU : T ∈ (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier)
    (hT : IsBinarySouslinTreeIn
      (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    let κ := aleph2In M.carrier
    let L₁ := sd.toSource.layout hg
    let hκδ := sd.toSource.last hg
    ∃ i_star, ∃ hi_star : i_star ∈ κ, ∃ i₁, ∃ hi₁κ : i₁ ∈ κ,
      i_star ⊆ i₁ ∧
      ∃ τ_T r₀ p₀ η_T η_r₀ ρ_T ρ_r₀ ρ_p₀ : ZFSet.{u},
        let hi_s := sd.toSource.index hg hi_star
        let hi₁δ := sd.toSource.index hg hi₁κ
        let hH_s := (L₁.cut hi_s hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ
        let hH_i₁ := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ
        τ_T ∈ (L₁.world hH_s).carrier ∧
        IsName (L₁.order hH_s).P τ_T ∧
        IsName (L₁.order hH_i₁).P τ_T ∧
        val J_κ τ_T = T ∧
        r₀ ∈ (L₁.order hH_s).P ∧
        r₀ ∈ (L₁.order hH_i₁).P ∧
        r₀ ∈ J_κ ∧
        p₀ ∈ (L₁.hor hi₁δ).P ∧
        p₀ ∈ H_κ ∧
        η_T ∈ (M.extend R hg).carrier ∧
        IsName (L₁.hor hi₁δ).P η_T ∧
        val (part (L₁.hor hi₁δ) H_κ) η_T = τ_T ∧
        IsName (L₁.hor hκδ).P η_T ∧
        val H_κ η_T = τ_T ∧
        η_r₀ ∈ (M.extend R hg).carrier ∧
        IsName (L₁.hor hi₁δ).P η_r₀ ∧
        val (part (L₁.hor hi₁δ) H_κ) η_r₀ = r₀ ∧
        IsName (L₁.hor hκδ).P η_r₀ ∧
        val H_κ η_r₀ = r₀ ∧
        ρ_T ∈ M.carrier ∧ IsName R.P ρ_T ∧ val G ρ_T = η_T ∧
        ρ_r₀ ∈ M.carrier ∧ IsName R.P ρ_r₀ ∧ val G ρ_r₀ = η_r₀ ∧
        ρ_p₀ ∈ M.carrier ∧ IsName R.P ρ_p₀ ∧ val G ρ_p₀ = p₀ ∧
        Forces (L₁.hor hκδ) exists_unbounded_psiHor.{u}.choose p₀
          (envOfList [L₁.code κ, η_r₀,
            check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) ZFSet.omega.{u}),
            check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (aleph1In M.carrier)),
            check (∅ : ZFSet.{u}) (check (∅ : ZFSet.{u}) (zfNat.{u} 2)), η_T]) := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  let κ := aleph2In M.carrier
  let N₁ := M.extend R hg
  let L₁ := sd.toSource.layout hg
  let hκδ := sd.toSource.last hg
  obtain ⟨i₀, hi₀, hi₀δ, τ_T, hτ_W₀, hτ_N₀, hτ_Nκ, hτVal, -, -⟩ :=
    exists_tree_name_below_cut sd hg hX₁ hH_κ hJ_κ hTU hT (L₁.order hH_κ).one_mem_P
      (L₁.hor hκδ).one_mem_P
  obtain ⟨r₀, hr₀_Jκ, hFr₀⟩ := exists_unbounded_tree_forcing sd hg hX₁ hH_κ hJ_κ
    ((L₁.cut hi₀δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₀)).extension H_κ hτ_W₀)
    hτ_Nκ hτVal hT
  have hκl : Limit κ :=
    ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
        (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
     fun h ↦ ZFSet.mem_irrefl κ.sUnion
       (ZFSet.mem_sUnion.mpr ⟨insert κ.sUnion κ.sUnion,
         isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
  have hκδ_N : aleph2In N₁.carrier ∈ L₁.δ := by rw [sd.toSource.second hg]; exact hκδ
  have hH_κ_N : IsGeneric (L₁.hor hκδ_N) H_κ := by
    have he : L₁.hor hκδ_N = L₁.hor hκδ := by
      change (sd.chainAt hg).horPoset _ = (sd.chainAt hg).horPoset _
      congr 1; exact sd.toSource.second hg
    exact he.symm ▸ hH_κ
  have h1W_N : aleph1In (L₁.world hH_κ_N).carrier = aleph1In N₁.carrier :=
    ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ_N) hH_κ_N
  have h2W_N : aleph2In (L₁.world hH_κ_N).carrier = aleph2In N₁.carrier :=
    aleph2In_eq_of_aleph2CC _ (fun A hA ha ↦
      hasInjectionIn_trans hA omega_mem aleph1In_mem ((sd.chainAt hg).hor_ccc hκδ_N A hA ha)
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hH_κ_N h1W_N
  have hord_eq_N : (L₁.order hH_κ_N).P = (L₁.order hH_κ).P := by
    have hh : ∀ {i₁ i₂ : ZFSet.{u}} (hi : i₁ = i₂) (h₁ : i₁ ∈ L₁.δ) (h₂ : i₂ ∈ L₁.δ)
        (g₁ : IsGeneric (L₁.hor h₁) H_κ) (g₂ : IsGeneric (L₁.hor h₂) H_κ),
        (L₁.order g₁).P = (L₁.order g₂).P := by intro _ _ hi _ _ _ _; subst hi; rfl
    exact hh (sd.toSource.second hg) hκδ_N hκδ hH_κ_N hH_κ
  obtain ⟨i_r, hi_r, hr₀_ir⟩ := exists_ord_cut_below (L := L₁) hκδ_N
    (by rw [sd.toSource.second hg]; exact hκl) hH_κ_N h1W_N h2W_N
    (by rw [hord_eq_N]; exact hJ_κ.subset hr₀_Jκ)
  have hi_rκ : i_r ∈ κ := by
    have h := hi_r
    rw [show aleph2In (M.extend (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) hg).carrier
        = κ from sd.toSource.second hg] at h; exact h
  let i_star := i₀ ∪ i_r
  have hord_union_mem {x y : ZFSet.{u}} (hx : x ∈ κ) (hy : y ∈ κ) : x ∪ y ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hx)
        (isOrdinal_aleph2In.mem hy) with h | rfl | h
    · have heq : x ∪ y = y := ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.mem_union.mp hz).elim
        (fun hx' ↦ (isOrdinal_aleph2In.mem hy).mem_trans hx' h) id,
        fun hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩
      rwa [heq]
    · have heq : x ∪ x = x := ZFSet.ext fun z ↦ by simp [ZFSet.mem_union]
      rwa [heq]
    · have heq : x ∪ y = x := ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.mem_union.mp hz).elim id
        (fun hy' ↦ (isOrdinal_aleph2In.mem hx).mem_trans hy' h),
        fun hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩
      rwa [heq]
  have hsub_u_l (x y : ZFSet.{u}) : x ⊆ x ∪ y := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hsub_u_r (x y : ZFSet.{u}) : y ⊆ x ∪ y := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hi_star : i_star ∈ κ := hord_union_mem hi₀ hi_rκ
  have hi_star_δ := sd.toSource.index hg hi_star
  let hH_star := (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ
  have hpart_i₀_star : part (L₁.hor hi₀δ) (part (L₁.hor hi_star_δ) H_κ) =
      part (L₁.hor hi₀δ) H_κ := by
    ext p; simp only [mem_part]
    exact ⟨fun ⟨h1, _, h3⟩ ↦ ⟨h1, h3⟩,
      fun ⟨h1, h3⟩ ↦ ⟨h1, (L₁.cut hi₀δ hi_star_δ (hsub_u_l i₀ i_r)).sub h1, h3⟩⟩
  have hτ_Wstar : τ_T ∈ (L₁.world hH_star).carrier :=
    (L₁.cut hi₀δ hi_star_δ (hsub_u_l i₀ i_r)).extension _ (by rwa [hpart_i₀_star])
  have hr₀_star : r₀ ∈ (L₁.order hH_star).P := by
    have h := ord_P_sub_of_subset L₁ hκδ hH_κ hi_rκ hi_star (hsub_u_r i₀ i_r)
    rw [L₁.old_eq hH_κ hi_star_δ _] at h
    have hh : ∀ {a b : ZFSet.{u}} (hi : a = b) (h₁ : a ∈ L₁.δ) (h₂ : b ∈ L₁.δ)
        (g₁ : IsGeneric (L₁.hor h₁) H_κ) (g₂ : IsGeneric (L₁.hor h₂) H_κ)
        (h₁s : i_r ⊆ a) (h₂s : i_r ⊆ b),
        (L₁.old g₁ (sd.toSource.index hg hi_rκ) h₁s).P =
        (L₁.old g₂ (sd.toSource.index hg hi_rκ) h₂s).P := by
      intro _ _ hi _ _ _ _ _ _; subst hi; rfl
    exact h (hh (sd.toSource.second hg) hκδ_N hκδ hH_κ_N hH_κ _ _ ▸ hr₀_ir)
  have hτ_Nstar : IsName (L₁.order hH_star).P τ_T := by
    have h := ord_P_sub_of_subset L₁ hκδ hH_κ hi₀ hi_star (hsub_u_l i₀ i_r)
    rw [L₁.old_eq hH_κ hi₀δ _, L₁.old_eq hH_κ hi_star_δ _] at h
    exact isName_mono h hτ_N₀
  obtain ⟨η_T, hηT_N1, hηT_name_s, hηT_vs, η_r₀, hηr_N1, hηr_name_s, hηr_vs,
      ρ_T, hρT_M, hρT_N, hρT_v, ρ_r₀, hρr_M, hρr_N, hρr_v, -, -, -, -⟩ :=
    exists_nice_hor_names sd hg hi_star_δ hH_star hτ_Wstar
      (TransitiveModel.trans (L₁.order hH_star).P_mem hr₀_star) (L₁.hor hκδ).one_mem
  have hηT_name_κ : IsName (L₁.hor hκδ).P η_T :=
    (CaptureStages.lift (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star))
      hηT_name_s (G := H_κ)).1
  have hηr_name_κ : IsName (L₁.hor hκδ).P η_r₀ :=
    (CaptureStages.lift (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star))
      hηr_name_s (G := H_κ)).1
  have hηT_vκ := (val_cut_eq (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star))
    hηT_name_s).trans hηT_vs
  have hηr_vκ := (val_cut_eq (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star))
    hηr_name_s).trans hηr_vs
  obtain ⟨p₀, hp₀_Hκ, hF_unb⟩ := exists_hor_forcing_unbounded sd hg hH_κ hηr_N1 hηT_N1
    hηr_name_κ hηT_name_κ hηr_vκ hηT_vκ hτ_Nκ hFr₀
  have hp₀_chain : p₀ ∈ ((sd.chainAt hg).horPoset
      (ZFSet.mem_insert (sd.chainAt hg).κ (sd.chainAt hg).κ)).P := by
    have he : (sd.chainAt hg).horPoset (ZFSet.mem_insert (sd.chainAt hg).κ (sd.chainAt hg).κ) =
        L₁.hor hκδ := by
      change (sd.chainAt hg).horPoset _ = (sd.chainAt hg).horPoset _
      congr 1; exact (sd.chain hg).choose_spec.1
    rw [he]; exact hH_κ.subset hp₀_Hκ
  obtain ⟨i_p, hi_p, hp₀_ip⟩ := exists_hor_cut_below (sd.chainAt hg)
    ((sd.chain hg).choose_spec.1.trans (sd.toSource.second hg).symm) hp₀_chain
  have hi_pκ : i_p ∈ κ := by
    change i_p ∈ aleph2In M.carrier
    have h : i_p ∈ (sd.chain hg).choose.κ := hi_p; rwa [(sd.chain hg).choose_spec.1] at h
  let i₁ := i_star ∪ i_p
  have hi₁κ : i₁ ∈ κ := hord_union_mem hi_star hi_pκ
  have hi₁δ := sd.toSource.index hg hi₁κ
  have hP_s_1 : (L₁.order hH_star).P ⊆ (L₁.order
      ((L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ)).P := by
    have h := ord_P_sub_of_subset L₁ hκδ hH_κ hi_star hi₁κ (hsub_u_l i_star i_p)
    rw [L₁.old_eq hH_κ hi_star_δ _, L₁.old_eq hH_κ hi₁δ _] at h; exact h
  have hp₀_i₁ : p₀ ∈ (L₁.hor hi₁δ).P :=
    (L₁.cut (sd.toSource.index hg hi_pκ) hi₁δ (hsub_u_r i_star i_p)).sub hp₀_ip
  have hηT_N₁ := (CaptureStages.lift (L₁.cut hi_star_δ hi₁δ (hsub_u_l i_star i_p)) hηT_name_s
    (G := part (L₁.hor hi₁δ) H_κ)).1
  have hηr_N₁ := (CaptureStages.lift (L₁.cut hi_star_δ hi₁δ (hsub_u_l i_star i_p)) hηr_name_s
    (G := part (L₁.hor hi₁δ) H_κ)).1
  have hpart_s_1 : part (L₁.hor hi_star_δ) (part (L₁.hor hi₁δ) H_κ) =
      part (L₁.hor hi_star_δ) H_κ := by
    ext p; simp only [mem_part]
    exact ⟨fun ⟨h1, _, h3⟩ ↦ ⟨h1, h3⟩,
      fun ⟨h1, h3⟩ ↦ ⟨h1, (L₁.cut hi_star_δ hi₁δ (hsub_u_l i_star i_p)).sub h1, h3⟩⟩
  obtain ⟨ρ_p₀, hρp_M, hρp_N, hρp_v⟩ :=
    (TransitiveModel.trans (L₁.hor hi₁δ).P_mem hp₀_i₁ : p₀ ∈ N₁.carrier)
  exact ⟨i_star, hi_star, i₁, hi₁κ, hsub_u_l i_star i_p,
    τ_T, r₀, p₀, η_T, η_r₀, ρ_T, ρ_r₀, ρ_p₀,
    hτ_Wstar, hτ_Nstar, isName_mono hP_s_1 hτ_Nstar, hτVal, hr₀_star, hP_s_1 hr₀_star, hr₀_Jκ,
    hp₀_i₁, hp₀_Hκ, hηT_N1, hηT_N₁,
    (val_cut_eq (L₁.cut hi_star_δ hi₁δ (hsub_u_l i_star i_p)) hηT_name_s).trans
      ((congrArg (fun S ↦ val S η_T) hpart_s_1).trans hηT_vs),
    hηT_name_κ, hηT_vκ, hηr_N1, hηr_N₁,
    (val_cut_eq (L₁.cut hi_star_δ hi₁δ (hsub_u_l i_star i_p)) hηr_name_s).trans
      ((congrArg (fun S ↦ val S η_r₀) hpart_s_1).trans hηr_vs),
    hηr_name_κ, hηr_vκ, hρT_M, hρT_N, hρT_v, hρr_M, hρr_N, hρr_v, hρp_M, hρp_N, hρp_v, hF_unb⟩

/-- Helper: given `G'` witnessing `Same hg hg' a` and `Discrete hg hg' haκ F C` together with
a covered pair-antichain `A₁` at cut `a`, push `A₁` into the quotient tail `Q_a`, extract an
uncountable antichain `B ⊆ T` in a tail generic `H_t`, commute `H_t` past `J_a`, and extend to
`(H_t, J_κ')` over `N₂`. -/
private theorem push_commute_and_extend {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {X₁ : ZFSet.{u}} (hX₁ : (sd.toSource.layout hg).Guided X₁)
    {a F C T A₁ : ZFSet.{u}} (haκ : a ∈ aleph2In M.carrier)
    (hsame : sd.toSource.Same hg hg' a)
    (hdisc : sd.toSource.Discrete hg hg' haκ F C)
    {H_a J_a : Set ZFSet.{u}}
    (hH_a : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.index hg haκ)) H_a)
    (hJ_a : IsGeneric ((sd.toSource.layout hg).order hH_a) J_a)
    (h1_Ua : aleph1In (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier =
      aleph1In M.carrier)
    (hTUa : T ∈ (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)
    (hT_Ua : IsBinarySouslinTreeIn (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier T)
    (hA₁U : A₁ ∈ (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)
    (hA₁pair : IsPairAntichain
      (later (W := (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)
        ((sd.toSource.layout hg).patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)) T A₁)
    (hA₁unc : ¬ IsCountableIn (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier (dom A₁))
    (hA₁sub : ∀ x ∈ T, ∀ t ∈
      (later (W := (((sd.toSource.layout hg).world hH_a).extend _ hJ_a).carrier)
        ((sd.toSource.layout hg).patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)).P,
      ZFSet.pair x t ∈ A₁ → apply F t ⊆ C) :
    let L₂ := sd.toSource.layout hg'
    let hκδ' := sd.toSource.last hg'
    let haδ' := sd.toSource.index hg' haκ
    let ha_sub := isOrdinal_aleph2In.subset_of_mem haκ
    ∃ (H_κ' : Set ZFSet.{u}) (hH_κ' : IsGeneric (L₂.hor hκδ') H_κ')
      (J_κ' : Set ZFSet.{u}) (hJ_κ' : IsGeneric (L₂.order hH_κ') J_κ'),
      part (L₂.hor haδ') H_κ' = H_a ∧
      part (L₂.old hH_κ' haδ' ha_sub) J_κ' = J_a ∧
      ∃ B ∈ ((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier,
        B ⊆ T ∧ (∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ s ⊆ t) ∧
        ¬ IsCountableIn ((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier B := by
  let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
  let hκδ := sd.toSource.last hg; let hκδ' := sd.toSource.last hg'
  let haδ := sd.toSource.index hg haκ; let haδ' := sd.toSource.index hg' haκ
  let ha_sub := isOrdinal_aleph2In.subset_of_mem haκ
  let U_a := (L₁.world hH_a).extend _ hJ_a
  let P_a := later (W := U_a.carrier) (L₁.patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)
  have hκl : Limit (aleph2In M.carrier) :=
    ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
        (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
     fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr
       ⟨_, isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
  have hhor_a_rec := (hsame.records a subset_rfl haδ haδ').1
  have hH_a' : IsGeneric (L₂.hor haδ') H_a :=
    cast_generic_of_record hsame.world hhor_a_rec hH_a
  obtain ⟨gf, hgfW', hgf_mem, hgf_refl⟩ := hdisc H_a hH_a'
  let Q_a := quotient (L₂.cut haδ' hκδ' ha_sub) hH_a'
  have hW_a_eq : (L₂.world hH_a').carrier = (L₁.world hH_a).carrier :=
    (world_eq_of_hor_eq (ctm_ext hsame.world) haδ haδ' hhor_a_rec hH_a hH_a').symm
  have hsub_WU : (L₂.world hH_a').carrier ⊆ U_a.carrier := fun x hx ↦
    subset_genericExtension (L₁.order hH_a) hJ_a.one_mem (hW_a_eq ▸ hx)
  obtain ⟨A', hA'U, hA'pair, hA'unc⟩ := push_pair_antichain (U := U_a)
    (P := P_a) (Q := later (W := U_a.carrier) Q_a hsub_WU)
    hTUa hA₁U (hsub_WU hgfW') hA₁pair hA₁unc hA₁sub
    (fun t ht hs ↦ hgf_mem t ht hs) (fun t ht hs u hu hsu hc ↦ hgf_refl t ht hs u hu hsu hc)
  obtain ⟨X₂, hX₂⟩ := sd.guided hg'
  have hPa'_ccc :
      HasCCC U_a.carrier (later (W := U_a.carrier) (L₂.patternsAt hH_a') hsub_WU) := by
    have hrec : record (L₁.patternsAt hH_a) = record (L₂.patternsAt hH_a') :=
      (hsame.records a subset_rfl haδ haδ').2
    have hP := (ZFSet.pair_inj.mp hrec).1
    have hl := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hrec).2).1
    intro A hAU hA
    exact (hX₁.preserved haδ).keeps hH_a _ hJ_a A hAU
      ⟨hP.symm ▸ hA.1, fun x hx y hy hne hc ↦ hA.2 x hx y hy hne (by
        obtain ⟨w, hw, h1, h2⟩ := hc
        exact ⟨w, hP ▸ hw, show ZFSet.pair w x ∈ (L₂.patternsAt hH_a').le from hl ▸ h1,
          show ZFSet.pair w y ∈ (L₂.patternsAt hH_a').le from hl ▸ h2⟩)⟩
  have hQ_ccc : HasCCC U_a.carrier (later (W := U_a.carrier) Q_a hsub_WU) :=
    hasCCC_fst_of_prod (hX₂.controls haδ' hκδ' ha_sub hH_a' U_a.carrier hsub_WU hPa'_ccc)
  obtain ⟨H_t, hH_t, B, hBUt, hBT, hBanti, hBunc_t⟩ :=
    exists_tail_uncountable_antichain U_a (later (W := U_a.carrier) Q_a hsub_WU) hQ_ccc
      hT_Ua hTUa hA'U hA'pair hA'unc
  obtain ⟨hH_t_W, hcomm⟩ := prod_generic_comm (L₁.world hH_a) (L₁.order hH_a)
    (later (W := (L₁.world hH_a).carrier) Q_a hW_a_eq.subset) hJ_a
    (later (W := U_a.carrier) Q_a hsub_WU) rfl rfl rfl hH_t
  have hH_t_W' : IsGeneric Q_a H_t := by
    have hrec : record (later (W := (L₁.world hH_a).carrier) Q_a hW_a_eq.subset) = record Q_a :=
      rfl
    have hcast : ∀ {N₁ N₂ : CTM.{u}} (hN : N₁.carrier = N₂.carrier)
        {P₁ : ForcingPoset N₁.carrier} {P₂ : ForcingPoset N₂.carrier}
        (hr : record P₁ = record P₂) {H : Set ZFSet.{u}},
        IsGeneric P₁ H → IsGeneric P₂ H := by
      rintro ⟨V₁, _⟩ ⟨V₂, _⟩ hN P₁ P₂ hr H hG; dsimp only at hN P₁ P₂; subst hN
      have hP : P₁ = P₂ := record_inj hr; subst hP; exact hG
    exact hcast hW_a_eq.symm hrec hH_t_W
  obtain ⟨hH_κ', hH_part_eq⟩ := generic_of_quotient_generic (L₂.cut haδ' hκδ' ha_sub) hH_a' hH_t_W'
  have hW_κ'_eq : (L₂.world hH_κ').carrier =
      ((L₁.world hH_a).extend (later (W := (L₁.world hH_a).carrier) Q_a hW_a_eq.subset)
        hH_t_W).carrier := by
    have h1 := quotient_extension_eq (L₂.cut haδ' hκδ' ha_sub) hH_a' hH_t_W' hH_κ' hH_part_eq
    have hcast : ∀ {N₁ N₂ : CTM.{u}} (hN : N₁.carrier = N₂.carrier)
        {P₁ : ForcingPoset N₁.carrier} {P₂ : ForcingPoset N₂.carrier}
        (hr : record P₁ = record P₂) (H : Set ZFSet.{u}),
        genericExtension N₁.carrier P₁.P H = genericExtension N₂.carrier P₂.P H := by
      rintro ⟨V₁, _⟩ ⟨V₂, _⟩ hN P₁ P₂ hr H; dsimp only at hN P₁ P₂; subst hN
      have hP : P₁ = P₂ := record_inj hr; subst hP; rfl
    have hrec : record Q_a = record (later (W := (L₁.world hH_a).carrier) Q_a hW_a_eq.subset) :=
      rfl
    exact h1.trans (hcast hW_a_eq hrec H_t)
  have hord_a_rec := order_eq_of_same sd.toSource hg hg' hsame (sd.recipe_eq hg) (sd.recipe_eq hg')
    subset_rfl haδ haδ' hH_a hH_a'
  have hord_old_a_rec : record (L₁.order hH_a) = record (L₂.old hH_κ' haδ' ha_sub) := by
    have hcast : ∀ {S₁ S₂ : Set ZFSet.{u}} (he : S₁ = S₂)
        (g₁ : IsGeneric (L₂.hor haδ') S₁) (g₂ : IsGeneric (L₂.hor haδ') S₂),
        record (L₂.order g₁) = record (L₂.order g₂) := by intro _ _ he _ _; subst he; rfl
    exact hord_a_rec.trans ((hcast hH_part_eq.symm _ _).trans
      (congrArg record (L₂.old_eq hH_κ' haδ' ha_sub)).symm)
  let P_old : ForcingPoset ((L₁.world hH_a).extend _ hH_t_W).carrier :=
    later (W := ((L₁.world hH_a).extend _ hH_t_W).carrier) (L₁.order hH_a)
      (subset_genericExtension _ hH_t_W.one_mem)
  obtain ⟨hJ_old, hU_comm⟩ := hcomm P_old rfl rfl rfl
  have hJ_old_a : IsGeneric (L₂.old hH_κ' haδ' ha_sub) J_a := by
    have hcast : ∀ {Na Nb : CTM.{u}} (hN : Na.carrier = Nb.carrier)
        {P₁ : ForcingPoset Na.carrier} {P₂ : ForcingPoset Nb.carrier}
        (hr : record P₁ = record P₂) {H : Set ZFSet.{u}},
        IsGeneric P₁ H → IsGeneric P₂ H := by
      rintro ⟨V₁, _⟩ ⟨V₂, _⟩ hN P₁ P₂ hr H hG; dsimp only at hN P₁ P₂; subst hN
      have hP : P₁ = P₂ := record_inj hr; subst hP; exact hG
    have hr : record P_old = record (L₂.old hH_κ' haδ' ha_sub) := hord_old_a_rec
    exact hcast hW_κ'_eq.symm hr hJ_old
  have hord_cut_a' := cut_old_at_kappa L₂ hκl hκδ' hH_κ' haκ
  obtain ⟨J_κ', hJ_κ', hJ_part_eq⟩ := exists_generic_extending_cut (L₂.world hH_κ')
    hord_cut_a' hJ_old_a
  have hsub_Ut_Uκ' : (U_a.extend (later (W := U_a.carrier) Q_a hsub_WU) hH_t).carrier ⊆
      ((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier := by
    intro x hx; rw [hU_comm] at hx; obtain ⟨σ, hσ, hσN, rfl⟩ := hx
    exact hord_cut_a'.extension J_κ' ⟨σ, hW_κ'_eq.symm ▸ hσ,
      (ZFSet.pair_inj.mp hord_old_a_rec).1 ▸ hσN, by rw [hJ_part_eq]⟩
  have hBunc' : ¬ IsCountableIn ((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier B := by
    intro hcnt
    have h1_t : aleph1In (U_a.extend (later (W := U_a.carrier) Q_a hsub_WU) hH_t).carrier =
        aleph1In M.carrier := (ccc_preserves_aleph1 _ hQ_ccc hH_t).trans h1_Ua
    have h1_k' : aleph1In ((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier =
        aleph1In M.carrier :=
      ((omegaCovers_of_noNew_aleph2CC _ _ (noNew_of_quiet ((hX₂.preserved hκδ').quiet hH_κ'))
        (layout_order_aleph2CC sd hg' hX₂ hκδ' (by rw [sd.toSource.second hg']) hH_κ')
        hJ_κ').aleph1.trans (ccc_preserves_aleph1 _ ((sd.chainAt hg').hor_ccc hκδ') hH_κ')).trans
        (sd.toSource.first hg')
    have h1B := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hBUt omega_mem hBunc_t
    have h1B' : HasInjectionIn ((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier
        (aleph1In ((L₂.world hH_κ').extend (L₂.order hH_κ') hJ_κ').carrier) B := by
      rw [h1_k', ← h1_t]; exact HasInjectionIn.in_larger_model h1B hsub_Ut_Uκ'
    exact not_hasInjectionIn_cardSuccIn omega_mem
      (hasInjectionIn_trans aleph1In_mem (hsub_Ut_Uκ' hBUt) omega_mem h1B' hcnt)
  exact ⟨H_t, hH_κ', J_κ', hJ_κ', hH_part_eq, hJ_part_eq, B, hsub_Ut_Uκ' hBUt, hBT, hBanti, hBunc'⟩

/-- Helper: agreement of horizontal and vertical generic parts at cut `a` implies agreement
at every smaller cut `i₁ ∈ a`. -/
private theorem part_pair_eq_at_subcut {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {a i₁ : ZFSet.{u}} (haκ : a ∈ aleph2In M.carrier) (hi₁a : i₁ ∈ a)
    (hsame : sd.toSource.Same hg hg' a)
    {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}}
    (_hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {H_κ' : Set ZFSet.{u}}
    (hH_κ' : IsGeneric ((sd.toSource.layout hg').hor (sd.toSource.last hg')) H_κ')
    {J_κ' : Set ZFSet.{u}}
    (_hJ_κ' : IsGeneric ((sd.toSource.layout hg').order hH_κ') J_κ')
    (hH_part_eq : part ((sd.toSource.layout hg').hor (sd.toSource.index hg' haκ)) H_κ' =
      part ((sd.toSource.layout hg).hor (sd.toSource.index hg haκ)) H_κ)
    (hJ_part_eq : part ((sd.toSource.layout hg').old hH_κ' (sd.toSource.index hg' haκ)
        (isOrdinal_aleph2In.subset_of_mem haκ)) J_κ' =
      part ((sd.toSource.layout hg).old hH_κ (sd.toSource.index hg haκ)
        (isOrdinal_aleph2In.subset_of_mem haκ)) J_κ) :
    let hi₁κ := isOrdinal_aleph2In.mem_trans hi₁a haκ
    part ((sd.toSource.layout hg).hor (sd.toSource.index hg hi₁κ)) H_κ =
      part ((sd.toSource.layout hg').hor (sd.toSource.index hg' hi₁κ)) H_κ' ∧
    part ((sd.toSource.layout hg).old hH_κ (sd.toSource.index hg hi₁κ)
        (isOrdinal_aleph2In.subset_of_mem hi₁κ)) J_κ =
      part ((sd.toSource.layout hg').old hH_κ' (sd.toSource.index hg' hi₁κ)
        (isOrdinal_aleph2In.subset_of_mem hi₁κ)) J_κ' := by
  let L₁ := sd.toSource.layout hg; let L₂ := sd.toSource.layout hg'
  let hκδ := sd.toSource.last hg; let hκδ' := sd.toSource.last hg'
  let haδ := sd.toSource.index hg haκ; let haδ' := sd.toSource.index hg' haκ
  let ha_sub := isOrdinal_aleph2In.subset_of_mem haκ
  let hi₁κ := isOrdinal_aleph2In.mem_trans hi₁a haκ
  let hi₁δ := sd.toSource.index hg hi₁κ; let hi₁δ' := sd.toSource.index hg' hi₁κ
  have hsub_i₁_a : i₁ ⊆ a := (isOrdinal_aleph2In.mem haκ).subset_of_mem hi₁a
  have hH_i₁_eq : part (L₁.hor hi₁δ) H_κ = part (L₂.hor hi₁δ') H_κ' := by
    have hP1 : (L₁.hor hi₁δ).P = (L₂.hor hi₁δ').P :=
      (ZFSet.pair_inj.mp (hsame.records i₁ hsub_i₁_a hi₁δ hi₁δ').1).1
    ext p; simp only [mem_part]; constructor
    · rintro ⟨hp, hpK⟩
      have hpa : p ∈ part (L₁.hor haδ) H_κ := ⟨(L₁.cut hi₁δ haδ hsub_i₁_a).sub hp, hpK⟩
      rw [← hH_part_eq] at hpa; exact ⟨hP1 ▸ hp, hpa.2⟩
    · rintro ⟨hp, hpK'⟩
      have hpa : p ∈ part (L₂.hor haδ') H_κ' := ⟨(L₂.cut hi₁δ' haδ' hsub_i₁_a).sub hp, hpK'⟩
      rw [hH_part_eq] at hpa; exact ⟨hP1.symm ▸ hp, hpa.2⟩
  refine ⟨hH_i₁_eq, ?_⟩
  have hP_eq : (L₁.old hH_κ hi₁δ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).P =
      (L₂.old hH_κ' hi₁δ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).P := by
    rw [L₁.old_eq hH_κ hi₁δ _, L₂.old_eq hH_κ' hi₁δ' _]
    have hgen₂ : IsGeneric (L₂.hor hi₁δ') (part (L₁.hor hi₁δ) H_κ) := by
      rw [hH_i₁_eq]
      exact (L₂.cut hi₁δ' hκδ' (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ'
    have hrec := order_eq_of_same sd.toSource hg hg' hsame (sd.recipe_eq hg) (sd.recipe_eq hg')
      hsub_i₁_a hi₁δ hi₁δ'
      ((L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ) hgen₂
    have hcast : ∀ {S₁ S₂ : Set ZFSet.{u}} (he : S₁ = S₂)
        (g₁ : IsGeneric (L₂.hor hi₁δ') S₁) (g₂ : IsGeneric (L₂.hor hi₁δ') S₂),
        record (L₂.order g₁) = record (L₂.order g₂) := by intro _ _ he _ _; subst he; rfl
    exact (ZFSet.pair_inj.mp (hrec.trans (hcast hH_i₁_eq _ _))).1
  ext r; simp only [mem_part]; constructor
  · rintro ⟨hr, hrJ⟩
    have hra : r ∈ part (L₁.old hH_κ haδ ha_sub) J_κ :=
      ⟨ord_P_sub_of_subset L₁ hκδ hH_κ hi₁κ haκ hsub_i₁_a hr, hrJ⟩
    rw [← hJ_part_eq] at hra; exact ⟨hP_eq ▸ hr, hra.2⟩
  · rintro ⟨hr, hrJ'⟩
    have hra : r ∈ part (L₂.old hH_κ' haδ' ha_sub) J_κ' :=
      ⟨ord_P_sub_of_subset L₂ hκδ' hH_κ' hi₁κ haκ hsub_i₁_a hr, hrJ'⟩
    rw [hJ_part_eq] at hra; exact ⟨hP_eq.symm ▸ hr, hra.2⟩

/-- Final Souslin-tree elimination in `U_final = N₁[H_κ][J_κ]`: no binary Souslin tree exists. -/
theorem no_binary_souslin_tree_final {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    {J_κ : Set ZFSet.{u}}
    (hJ_κ : IsGeneric ((sd.toSource.layout hg).order hH_κ) J_κ)
    {T : ZFSet.{u}}
    (hTU : T ∈ (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier)
    (hT : IsBinarySouslinTreeIn
      (((sd.toSource.layout hg).world hH_κ).extend _ hJ_κ).carrier T) : False := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  let κ := aleph2In M.carrier
  let N₁ := M.extend R hg
  let L₁ := sd.toSource.layout hg
  let hκδ := sd.toSource.last hg
  obtain ⟨X₁, hX₁⟩ := sd.guided hg
  obtain ⟨f, hfM, hf_func, D, hDM, hD_sz, hmove⟩ := sd.symmetry_with_func
  -- Step 1: Descend `T` to `i₀`, get unbounded `r₀`, nice `hor` names, unbounded `p₀`, cut `i₁`.
  obtain ⟨i_star, hi_star, i₁, hi₁κ, hstar_sub_i₁, τ_T, r₀, p₀, η_T, η_r₀, ρ_T, ρ_r₀, ρ_p₀,
      hτ_Wstar, hτ_Nstar, hτ_Ni₁, hτVal, hr₀_star, hr₀_i₁, hr₀_Jκ, hp₀_i₁, hp₀_Hκ,
      hηT_N1, hηT_N₁, hηT_vi₁, hηT_name_κ, hηT_vκ, hηr_N1, hηr_N₁, hηr_vi₁, hηr_name_κ, hηr_vκ,
      hρT_M, hρT_N, hρT_v, hρr_M, hρr_N, hρr_v, hρp_M, hρp_N, hρp_v, hF_unb⟩ :=
    locate_tree_data sd hg hX₁ hH_κ hJ_κ hTU hT
  have hi_star_δ := sd.toSource.index hg hi_star
  have hi₁δ := sd.toSource.index hg hi₁κ
  let hH_i₁ := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁κ)).generic hH_κ
  have hκl : Limit κ :=
    ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
        (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
     fun h ↦ ZFSet.mem_irrefl κ.sUnion
       (ZFSet.mem_sUnion.mpr ⟨insert κ.sUnion κ.sUnion,
         isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
  have h1W := (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc hκδ) hH_κ).trans
    (sd.toSource.first hg)
  -- Step 2: Reflecting stage `α`, pane `(θ, K₀, a)`, and `ForcesInHTheta psiHor`.
  obtain ⟨φ₁, hφ₁⟩ := isAtCut_uniform.{u} markAll
  obtain ⟨φ₂, hφ₂⟩ := isPackTable_uniform.{u} markAll
  obtain ⟨α, hαM, hαO, hEA, hTA, hκA, hcodeκA, hcodeA, hprevA, hrefl₁, hrefl₂⟩ :=
    exists_reflect_stage_ground sd hg φ₁ φ₂
  let c₀ := check (∅ : ZFSet.{u}) ZFSet.omega.{u}
  let c₁ := check (∅ : ZFSet.{u}) (aleph1In M.carrier)
  let c₂ := check (∅ : ZFSet.{u}) (zfNat.{u} 2)
  let cc₀ := check (∅ : ZFSet.{u}) c₀
  let cc₁ := check (∅ : ZFSet.{u}) c₁
  let cc₂ := check (∅ : ZFSet.{u}) c₂
  have hcM : ∀ x ∈ M.carrier, check (∅ : ZFSet.{u}) x ∈ M.carrier :=
    fun x hx ↦ check_mem (empty_mem M.carrier) hx
  obtain ⟨X₀, hX₀M, hX₀_mem, hX₀sz⟩ := list_set_mem_small (M := M)
    [D, sd.E_name, sd.T_name, R.P, R.le, R.one, α, i₁, ρ_T, ρ_r₀, ρ_p₀,
      c₀, c₁, c₂, cc₀, cc₁, cc₂, ∅] (fun x hx ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
        rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [hDM, sd.E_mem, sd.T_mem, R.P_mem, R.le_mem, R.one_mem, hαM,
        TransitiveModel.trans aleph2In_mem hi₁κ, hρT_M, hρr_M, hρp_M,
        hcM _ omega_mem, hcM _ aleph1In_mem,
        hcM _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)),
        hcM _ (hcM _ omega_mem), hcM _ (hcM _ aleph1In_mem),
        hcM _ (hcM _ (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))), empty_mem M.carrier])
  obtain ⟨B₀, θ, K₀, a, -, -, hPane, hX₀K, -, hκK₀, -, ha_eq, haκ, ha_lim, ha_ns, ha_cl,
      -, hVα_sp, hbounds_R, hbounds_all⟩ :=
    exists_pane_and_bounds sd hg hfM hf_func hX₀M hX₀sz hαM hαO
  obtain ⟨hθN, hhor_κ_fits, hWκ_ok⟩ := hbounds_all G hg
  have hmem_K₀ {x : ZFSet.{u}} (hx : x ∈ ([D, sd.E_name, sd.T_name, R.P, R.le, R.one, α, i₁,
      ρ_T, ρ_r₀, ρ_p₀, c₀, c₁, c₂, cc₀, cc₁, cc₂, ∅] : List ZFSet.{u})) : x ∈ K₀ :=
    hX₀K (hX₀_mem x hx)
  have hmem_space_N {x : ZFSet.{u}} (hx : x ∈ K₀) : x ∈ space N₁.carrier θ := by
    obtain ⟨hxM, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hPane.mem hPane.regular.1).mp
      (hPane.member hx)
    exact (mem_heredCardLtIn hθN.mem hθN.regular.1).mpr
      ⟨subset_genericExtension _ hg.one_mem hxM, μ, hμθ,
        HasInjectionIn.in_larger_model hμi (subset_genericExtension _ hg.one_mem)⟩
  have hVαH : vStageIn N₁.carrier α ∈ space N₁.carrier θ := hVα_sp hθN
  have hηr_H : η_r₀ ∈ space N₁.carrier θ := by
    rw [← hρr_v]
    exact val_mem_heredCardLtIn M R hPane.mem hPane.regular hPane.omega hbounds_R.points hg
      (hPane.member (hmem_K₀ (by simp))) hρr_N
  have hηT_H : η_T ∈ space N₁.carrier θ := by
    rw [← hρT_v]
    exact val_mem_heredCardLtIn M R hPane.mem hPane.regular hPane.omega hbounds_R.points hg
      (hPane.member (hmem_K₀ (by simp))) hρT_N
  have hF_psi := forcesInHTheta_psiHor_of_unbounded sd hg hX₁ hθN hhor_κ_fits hWκ_ok
    (hH_κ.subset hp₀_Hκ) (hθN.down hVαH hcodeκA) hηr_H hηT_H hηr_name_κ hηT_name_κ
    (hmem_space_N (hX₀K (hX₀_mem c₀ (by simp))))
    (hmem_space_N (hX₀K (hX₀_mem c₁ (by simp))))
    (hmem_space_N (hX₀K (hX₀_mem c₂ (by simp))))
    (hmem_space_N (hX₀K (hX₀_mem cc₀ (by simp))))
    (hmem_space_N (hX₀K (hX₀_mem cc₁ (by simp))))
    (hmem_space_N (hX₀K (hX₀_mem cc₂ (by simp)))) hF_unb
  -- Step 3: Split on `T ∈ CaptureMarks.targets P_a`.
  have haδ := sd.toSource.index hg haκ
  have ha_sub : a ⊆ κ := isOrdinal_aleph2In.subset_of_mem haκ
  have hH_a := (L₁.cut haδ hκδ ha_sub).generic hH_κ
  have hord_cut_a : Cut (L₁.old hH_κ haδ ha_sub) (L₁.order hH_κ) :=
    cut_old_at_kappa L₁ hκl hκδ hH_κ haκ
  have hJ_a_old : IsGeneric (L₁.old hH_κ haδ ha_sub) (part (L₁.old hH_κ haδ ha_sub) J_κ) :=
    hord_cut_a.generic hJ_κ
  have hJ_a : IsGeneric (L₁.order hH_a) (part (L₁.old hH_κ haδ ha_sub) J_κ) := by
    have hdown : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
        {hs : W₁ ⊆ W₂} {P₁ : ForcingPoset W₁} {P₂ : ForcingPoset W₂} {J : Set ZFSet.{u}},
        P₂ = later P₁ hs → IsGeneric P₂ J → IsGeneric P₁ J := by
      intro _ _ _ _ _ _ _ _ heq hG; subst heq; exact CaptureMixed.generic_down _ hG
    exact hdown (L₁.old_eq hH_κ haδ ha_sub) hJ_a_old
  let U_a := (L₁.world hH_a).extend _ hJ_a
  let P_a := later (W := U_a.carrier) (L₁.patternsAt hH_a) (subset_genericExtension _ hJ_a.one_mem)
  by_cases hmark : T ∈ CaptureMarks.targets P_a
  · exact case_marked_destroys sd hg hX₁ hH_κ hJ_κ haκ hT (fun _ ↦ hmark)
  · -- Case 2: Extract `A₁`, cover supports by `C ∈ M`, apply `hmove`, lift `H_t`, finish!
    have h1_Wa := (ccc_preserves_aleph1 _ ((sd.chainAt hg).hor_ccc haδ) hH_a).trans
      (sd.toSource.first hg)
    have h1_Ua := ((hX₁.preserved haδ).quiet hH_a _ hJ_a).aleph1.trans h1_Wa
    have h1_Uk := (omegaCovers_of_noNew_aleph2CC _ _
      (noNew_of_quiet ((hX₁.preserved hκδ).quiet hH_κ))
      (layout_order_aleph2CC sd hg hX₁ hκδ (by rw [sd.toSource.second hg]) hH_κ) hJ_κ).aleph1.trans
      h1W
    have hTUa : T ∈ U_a.carrier := by
      have hi₁a : i₁ ∈ a := by
        rw [ha_eq]; exact ZFSet.mem_inter.mpr ⟨hmem_K₀ (by simp), hi₁κ⟩
      have hstar_a : i_star ⊆ a :=
        hstar_sub_i₁.trans ((isOrdinal_aleph2In.mem haκ).subset_of_mem hi₁a)
      have hτ_Wa : τ_T ∈ (L₁.world hH_a).carrier := by
        have hp : part (L₁.hor hi_star_δ) (part (L₁.hor haδ) H_κ) =
            part (L₁.hor hi_star_δ) H_κ := by
          ext q; simp only [mem_part]
          exact ⟨fun ⟨h1, _, h3⟩ ↦ ⟨h1, h3⟩,
            fun ⟨h1, h3⟩ ↦ ⟨h1, (L₁.cut hi_star_δ haδ hstar_a).sub h1, h3⟩⟩
        exact (L₁.cut hi_star_δ haδ hstar_a).extension _ (by rwa [hp])
      have hτ_Na : IsName (L₁.order hH_a).P τ_T := by
        have hP_sub : (L₁.order ((L₁.cut hi_star_δ hκδ
            (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ)).P ⊆
            (L₁.order hH_a).P := by
          have h := ord_P_sub_of_subset L₁ hκδ hH_κ hi_star haκ hstar_a
          rw [L₁.old_eq hH_κ hi_star_δ _, L₁.old_eq hH_κ haδ _] at h
          exact h
        exact isName_mono hP_sub hτ_Nstar
      refine ⟨τ_T, hτ_Wa, hτ_Na, ?_⟩
      exact (val_cut_eq hord_cut_a (by rw [L₁.old_eq hH_κ haδ ha_sub]; exact hτ_Na)).symm.trans
        hτVal
    have hT_Ua : IsBinarySouslinTreeIn U_a.carrier T :=
      binary_souslin_descend
        (fun x hx ↦ by
          obtain ⟨σ, hσ, hσN, hσv⟩ := hx
          exact hord_cut_a.extension J_κ ⟨σ, (L₁.cut haδ hκδ ha_sub).extension H_κ hσ,
            by rw [L₁.old_eq hH_κ haδ ha_sub]; exact hσN, hσv⟩)
        (h1_Ua.trans h1_Uk.symm) hTUa hT
    obtain ⟨A₀, hA₀U, hA₀pair, hA₀unc⟩ := exists_pair_antichain_of_not_target U_a P_a
      ((hX₁.preserved haδ).keeps hH_a _ hJ_a) (mem_trees.mpr ⟨hTUa, hT_Ua⟩) hmark
    obtain ⟨F, hFM, hF_sz, hF_move⟩ := hmove G hg a haκ ha_cl ha_lim ha_ns
    obtain ⟨A₁, hA₁U, C, hCM, hA₁pair, hA₁unc, hCsub, hCsz, hA₁sub⟩ :=
      cover_pair_antichain_supports sd hg hX₁ haκ hH_a hJ_a hTUa hA₀U hFM hF_sz hA₀pair hA₀unc
    obtain ⟨G', hg', hagree, hsame, hdisc⟩ := hF_move C hCM hCsub hCsz
    obtain ⟨hθN', hhor_κ'_fits, hWκ'_ok⟩ := hbounds_all G' hg'
    let L₂ := sd.toSource.layout hg'; let hκδ' := sd.toSource.last hg'
    let haδ' := sd.toSource.index hg' haκ
    obtain ⟨H_t, hH_κ', J_κ', hJ_κ', hH_part_eq, hJ_part_eq, B, hBU', hBT, hBanti, hBunc'⟩ :=
      push_commute_and_extend sd hg hg' hX₁ haκ hsame hdisc hH_a hJ_a
        h1_Ua hTUa hT_Ua hA₁U hA₁pair hA₁unc hA₁sub
    have hi₁a : i₁ ∈ a := by
      rw [ha_eq]; exact ZFSet.mem_inter.mpr ⟨hmem_K₀ (by simp), hi₁κ⟩
    obtain ⟨hH_i₁_eq, hJ_i₁_eq⟩ := part_pair_eq_at_subcut sd hg hg' haκ hi₁a hsame
      hH_κ hJ_κ hH_κ' hJ_κ' hH_part_eq hJ_part_eq
    exact unmarked_transfer_contra sd hg hg' hX₁ hPane hθN hθN' hαM hαO
      (hmem_K₀ (by simp)) hVαH haκ hi₁a (hmem_K₀ (by simp)) hκK₀ hsame hbounds_R
      hhor_κ_fits hhor_κ'_fits hWκ'_ok
      (fun i hi ↦ cut_fits_and_binPairs sd hg hPane.toSize hθN hhor_κ_fits hWκ_ok hi)
      (fun ρ hρ ↦ hφ₁ _ ρ hρ) (fun ρ hρ ↦ hφ₂ _ ρ hρ)
      hEA hTA hκA hcodeκA hcodeA hprevA hrefl₁ hrefl₂
      (hmem_K₀ (by simp)) (hmem_K₀ (by simp)) (hmem_K₀ (by simp)) ha_eq hD_sz hagree
      hH_κ hJ_κ hH_κ' hJ_κ' hH_i₁_eq hJ_i₁_eq hTU hT hτ_Ni₁ hτVal hr₀_i₁ hr₀_Jκ hp₀_i₁ hp₀_Hκ
      hηT_N₁ hηT_vi₁ hηr_N₁ hηr_vi₁
      (hmem_K₀ (by simp)) hρT_N hρT_v (hmem_K₀ (by simp)) hρr_N hρr_v
      (hmem_K₀ (by simp)) hρp_N hρp_v
      ⟨hX₀K (hX₀_mem cc₀ (by simp)), hX₀K (hX₀_mem cc₁ (by simp)), hX₀K (hX₀_mem cc₂ (by simp))⟩
      ⟨hmem_K₀ (by simp [R]), hmem_K₀ (by simp [R]), hmem_K₀ (by simp [R])⟩
      hF_psi hBU' hBT hBanti hBunc'

end TopologyByExample.Forcing.CaptureFinal
