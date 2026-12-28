/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# Shelah's extension property

Let `β ≤ α` be stages in a countable submodel. The extension property says that a generic
condition of the stage `β`, together with a name for a condition of the stage `α`, extends to a
generic condition of the stage `α` below this name. It implies that the stage `α` is proper.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ShelahPreservation

/-- `q ∈ P_β` forces the `P_β`-name `p_dot` to be a condition in `P_α` whose restriction to `β`
lies in `G_β`. -/
def CSIterForcesMemP (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ)
    (q p_dot : ZFSet.{u}) : Prop :=
  ∀ (G : Set ZFSet.{u}), IsGeneric (csIterPoset M spec hβ) G → q ∈ G →
    val G p_dot ∈ (csIterPoset M spec hα).P ∧ restrict (val G p_dot) β ∈ G

/-- Coordinatewise domination of a `P_β`-name `p_dot` by `r ∈ P_α` on `[β, α)`. -/
def CSIterCoordLe (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ)
    (r p_dot : ZFSet.{u}) : Prop :=
  ∀ γ (hγα : γ ∈ α), γ ∉ β →
    let hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
    let hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
    ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (csIterPoset M spec hγIn) K),
      restrict r γ ∈ K →
      let Kβ := { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ K }
      γ ∈ dom (val Kβ p_dot) →
        γ ∈ dom r ∧
        ((csIterStageQ M spec hγκ).eval hK).Le
          (val K (apply r γ)) (val K (apply (val Kβ p_dot) γ))

/-- Suppose that `r ∈ P_α`, that `r|_β` forces `p_dot ∈ P_α` and `p_dot|_β ∈ G_β`, and that
`CSIterCoordLe M spec hβ hα r p_dot` holds. Then `val (G_α ∩ P_β) p_dot ∈ G_α` for every
`P_α`-generic `G_α ∋ r`. -/
theorem csIter_forces_mem_G_of_coord_le {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α r p_dot : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    (hr : r ∈ (csIterPoset M spec hα).P)
    (hpM : p_dot ∈ M.carrier) (hpName : IsName (csIterPoset M spec hβ).P p_dot)
    (hFM : CSIterForcesMemP M spec hβ hα (restrict r β) p_dot)
    (hCL : CSIterCoordLe M spec hβ hα r p_dot)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M spec hα) G) (hrG : r ∈ G) :
    val { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G } p_dot ∈ G := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hβOrd := csIter_isOrdinal spec hβ
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  let Pβ := csIterPoset M spec hβ
  let Pα := csIterPoset M spec hα
  let Gβ : Set ZFSet.{u} := { p | p ∈ Pβ.P ∧ p ∈ G }
  have hGβ : IsGeneric Pβ Gβ := csIter_generic_restrict spec hβ hα hβα hG
  have hrβP : restrict r β ∈ Pβ.P := csIterP_restrict_mem spec hβOrd hβM hαM hr
  have hrβG : restrict r β ∈ Gβ :=
    ⟨hrβP, hG.upward hrG (csIterP_mono spec hβM hαM hβα hrβP)
      (csIter_le_restrict_self spec hβ hα hβα hr)⟩
  obtain ⟨hvP, hvβGβ⟩ := hFM Gβ hGβ hrβG
  set v := val Gβ p_dot
  have hvM : v ∈ M.carrier := hTrans Pα.P_mem hvP
  have hvEqCk : val Gβ p_dot = val Gβ (check ∅ v) := (val_check hGβ.one_mem v).symm
  obtain ⟨u₀, hu₀Gβ, hu₀Eq⟩ :=
    (truth_eq hGβ hpM (check_mem Pβ.one_mem hvM) hpName (isName_check Pβ.one_mem_P v)).mp hvEqCk
  obtain ⟨u₁, hu₁Gβ, hu₁0, hu₁v⟩ := hGβ.directed hu₀Gβ hvβGβ
  obtain ⟨u, huGβ, hu1, hur⟩ := hGβ.directed hu₁Gβ hrβG
  have huEq : ForcesEq Pβ u p_dot (check ∅ v) := ForcesEq.mono hu₀Eq (hu1.trans hu₁0)
  have huvβ : Pβ.Le u (restrict v β) := hu1.trans hu₁v
  obtain ⟨w, hwG, hwr, hwu⟩ := hG.directed hrG huGβ.2
  have hwP := hG.subset hwG
  -- Show `Pα.Le w v`, whence `v ∈ G` by upward closure.
  have hwv : Pα.Le w v := by
    refine (csIterPoset_le_iff spec hα).mpr ⟨hwP, hvP, fun γ hγv => ?_, fun γ hγα hγv => ?_⟩
    · by_cases hγβ : γ ∈ β
      · have hγvβ : γ ∈ dom (restrict v β) := by
          obtain ⟨valγ, hγval⟩ := mem_dom.mp hγv
          exact mem_dom.mpr ⟨valγ, mem_restrict.mpr ⟨hγval, γ, hγβ, valγ, rfl⟩⟩
        have hγu := ((csIterPoset_le_iff spec hβ).mp huvβ).2.2.1 hγvβ
        exact ((csIterPoset_le_iff spec hα).mp hwu).2.2.1 hγu
      · have hγα : γ ∈ α := ((mem_csIterP spec hα).mp hvP).2.2.1 hγv
        have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
        have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
        have hγSubα : γ ⊆ α := (csIter_isOrdinal spec hα).isTransitive γ hγα
        have hβSubγ : β ⊆ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd (spec.κ_ord.mem hγκ) with h | rfl | h
          · exact (spec.κ_ord.mem hγκ).isTransitive β h
          · exact fun _ hx => hx
          · exact (hγβ h).elim
        let Kγ : Set ZFSet.{u} := { p | p ∈ (csIterPoset M spec hγIn).P ∧ p ∈ G }
        have hKγ : IsGeneric (csIterPoset M spec hγIn) Kγ :=
          csIter_generic_restrict spec hγIn hα hγSubα hG
        have hrγP := csIterP_restrict_mem spec (spec.κ_ord.mem hγκ) (hTrans spec.κ_mem hγκ) hαM hr
        have hrγK : restrict r γ ∈ Kγ :=
          ⟨hrγP, hG.upward hrG (csIterP_mono spec (hTrans spec.κ_mem hγκ) hαM hγSubα hrγP)
            (csIter_le_restrict_self spec hγIn hα hγSubα hr)⟩
        have hKβEq : { p | p ∈ Pβ.P ∧ p ∈ Kγ } = Gβ := by
          ext p; simp only [Set.mem_ofPred_eq, Kγ, Gβ]
          exact ⟨fun ⟨hp, _, hpG⟩ => ⟨hp, hpG⟩,
            fun ⟨hp, hpG⟩ => ⟨hp, csIterP_mono spec hβM (hTrans spec.κ_mem hγκ) hβSubγ hp, hpG⟩⟩
        have hγr : γ ∈ dom r := (hCL γ hγα hγβ Kγ hKγ hrγK (hKβEq.symm ▸ hγv)).1
        exact ((csIterPoset_le_iff spec hα).mp hwr).2.2.1 hγr
    · have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
      have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
      have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
      have hγOrd := spec.κ_ord.mem hγκ
      let Pγ := csIterPoset M spec hγIn
      let Qγ := csIterStageQ M spec hγκ
      have hγw : γ ∈ dom w := by
        by_cases hγβ : γ ∈ β
        · obtain ⟨valγ, hγval⟩ := mem_dom.mp hγv
          exact ((csIterPoset_le_iff spec hα).mp hwu).2.2.1
            (((csIterPoset_le_iff spec hβ).mp huvβ).2.2.1
              (mem_dom.mpr ⟨valγ, mem_restrict.mpr ⟨hγval, γ, hγβ, valγ, rfl⟩⟩))
        · have hγSubα : γ ⊆ α := (csIter_isOrdinal spec hα).isTransitive γ hγα
          have hβSubγ : β ⊆ γ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with h | rfl | h
            · exact hγOrd.isTransitive β h
            · exact fun _ hx => hx
            · exact (hγβ h).elim
          let Kγ : Set ZFSet.{u} := { p | p ∈ Pγ.P ∧ p ∈ G }
          have hKγ := csIter_generic_restrict spec hγIn hα hγSubα hG
          have hrγP := csIterP_restrict_mem spec hγOrd hγM hαM hr
          have hrγK : restrict r γ ∈ Kγ :=
            ⟨hrγP, hG.upward hrG (csIterP_mono spec hγM hαM hγSubα hrγP)
              (csIter_le_restrict_self spec hγIn hα hγSubα hr)⟩
          have hKβEq : { p | p ∈ Pβ.P ∧ p ∈ Kγ } = Gβ := by
            ext p; simp only [Set.mem_ofPred_eq, Kγ, Gβ]
            exact ⟨fun ⟨hp, _, hpG⟩ => ⟨hp, hpG⟩,
              fun ⟨hp, hpG⟩ => ⟨hp, csIterP_mono spec hβM hγM hβSubγ hp, hpG⟩⟩
          exact ((csIterPoset_le_iff spec hα).mp hwr).2.2.1
            (hCL γ hγα hγβ Kγ hKγ hrγK (hKβEq.symm ▸ hγv)).1
      have hwγB := ((mem_csIterP spec hα).mp hwP).2.2.2.2 γ hγα hγw |>.1
      have hvγB := ((mem_csIterP spec hα).mp hvP).2.2.2.2 γ hγα hγv |>.1
      change ForcesMem Pγ (restrict w γ) (opairName Pγ.one (apply w γ) (apply v γ)) Qγ.qLe
      rw [forcesMem_iff_forall_generic M Pγ (csIterP_restrict_mem spec hγOrd hγM hαM hwP)
        (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hwγB) (hTrans Qγ.B_mem hvγB)) Qγ.Q_le_mem
        (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hwγB) (Qγ.B_names _ hvγB)) Qγ.Q_le_name]
      intro K hK hwγK
      rw [val_opairName hK.one_mem, ← Qγ.eval_le hK]
      by_cases hγβ : γ ∈ β
      · have hγvβ : γ ∈ dom (restrict v β) := by
          obtain ⟨valγ, hγval⟩ := mem_dom.mp hγv
          exact mem_dom.mpr ⟨valγ, mem_restrict.mpr ⟨hγval, γ, hγβ, valγ, rfl⟩⟩
        have hγu := ((csIterPoset_le_iff spec hβ).mp huvβ).2.2.1 hγvβ
        have hwuF := ((csIterPoset_le_iff spec hα).mp hwu).2.2.2 γ hγα hγu
        have huγB := ((mem_csIterP spec hβ).mp huGβ.1).2.2.2.2 γ hγβ hγu |>.1
        have hLe1 : (Qγ.eval hK).Le (val K (apply w γ)) (val K (apply u γ)) := by
          change ZFSet.pair _ _ ∈ (Qγ.eval hK).le; rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
          exact (truth_mem hK
            (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hwγB) (hTrans Qγ.B_mem huγB))
            Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hwγB) (Qγ.B_names _ huγB))
            Qγ.Q_le_name).mpr ⟨_, hwγK, hwuF⟩
        have huγK : restrict u γ ∈ K :=
          hK.upward hwγK (csIterP_restrict_mem spec hγOrd hγM hαM (hG.subset huGβ.2))
            (csIter_le_restrict spec hγIn hα hwu)
        have huvF := ((csIterPoset_le_iff spec hβ).mp huvβ).2.2.2 γ hγβ hγvβ
        have hvβApp : apply (restrict v β) γ = apply v γ :=
          (apply_eq_of_mem ((mem_csIterP spec hβ).mp
            (csIterP_restrict_mem spec hβOrd hβM hαM hvP)).2.1
            (mem_restrict.mpr ⟨pair_apply_mem ((mem_csIterP spec hα).mp hvP).2.1 hγv,
              γ, hγβ, apply v γ, rfl⟩)).symm.symm
        have hLe2 : (Qγ.eval hK).Le (val K (apply u γ)) (val K (apply v γ)) := by
          change ZFSet.pair _ _ ∈ (Qγ.eval hK).le; rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
          rw [hvβApp] at huvF
          exact (truth_mem hK
            (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem huγB) (hTrans Qγ.B_mem hvγB))
            Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ huγB) (Qγ.B_names _ hvγB))
            Qγ.Q_le_name).mpr ⟨_, huγK, huvF⟩
        exact hLe1.trans hLe2
      · have hβSubγ : β ⊆ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with h | rfl | h
          · exact hγOrd.isTransitive β h
          · exact fun _ hx => hx
          · exact (hγβ h).elim
        let Kβ : Set ZFSet.{u} := { p | p ∈ Pβ.P ∧ p ∈ K }
        have hKβ : IsGeneric Pβ Kβ := csIter_generic_restrict spec hβ hγIn hβSubγ hK
        have huRestrEq : restrict u γ = u := by
          have huS := (mem_csIterP spec hβ).mp huGβ.1
          ext z; rw [mem_restrict]
          exact ⟨fun h => h.1, fun hz => by
            obtain ⟨δ, valδ, rfl⟩ := huS.2.1.1 z hz
            exact ⟨hz, δ, hβSubγ (huS.2.2.1 (mem_dom.mpr ⟨valδ, hz⟩)), valδ, rfl⟩⟩
        have huKβ : u ∈ Kβ := ⟨huGβ.1, hK.upward hwγK (csIterP_mono spec hβM hγM hβSubγ huGβ.1)
          (huRestrEq ▸ csIter_le_restrict spec hγIn hα hwu)⟩
        have hvEqKβ : val Kβ p_dot = v :=
          ((truth_eq hKβ hpM (check_mem Pβ.one_mem hvM) hpName (isName_check Pβ.one_mem_P v)).mpr
            ⟨u, huKβ, huEq⟩).trans (val_check hKβ.one_mem v)
        have hrγK : restrict r γ ∈ K :=
          hK.upward hwγK (csIterP_restrict_mem spec hγOrd hγM hαM hr)
            (csIter_le_restrict spec hγIn hα hwr)
        obtain ⟨hγr, hLe2⟩ := hCL γ hγα hγβ K hK hrγK (hvEqKβ.symm ▸ hγv)
        rw [hvEqKβ] at hLe2
        have hrγB := ((mem_csIterP spec hα).mp hr).2.2.2.2 γ hγα hγr |>.1
        have hwrF := ((csIterPoset_le_iff spec hα).mp hwr).2.2.2 γ hγα hγr
        have hLe1 : (Qγ.eval hK).Le (val K (apply w γ)) (val K (apply r γ)) := by
          change ZFSet.pair _ _ ∈ (Qγ.eval hK).le; rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
          exact (truth_mem hK
            (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hwγB) (hTrans Qγ.B_mem hrγB))
            Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hwγB) (Qγ.B_names _ hrγB))
            Qγ.Q_le_name).mpr ⟨_, hwγK, hwrF⟩
        exact hLe1.trans hLe2
  exact hG.upward hwG hvP hwv

/-- If `q ∈ P` is `(N, P)`-generic, `p_dot ∈ N` is a `P`-name, `X ∈ N`, `G ∋ q` is `P`-generic,
and `val G p_dot ∈ X`, then `val G p_dot ∈ N`. -/
theorem eval_mem_submodel_of_generic (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ N q p_dot X : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowPH : TransitiveModel.powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (hXN : X ∈ N) (hpN : p_dot ∈ N)
    (hpName : IsName P.P p_dot) (hqGen : IsNGenericIn M.carrier P N q)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hqG : q ∈ G)
    (hInX : val G p_dot ∈ X) : val G p_dot ∈ N := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH := hEl.2.2.1 hPN
  have hLeH := hEl.2.2.1 hLeN
  have hXH := hEl.2.2.1 hXN
  have hpH := hEl.2.2.1 hpN
  have hXM := ((mem_heredCardLtIn hθM hθReg.1).mp hXH).1
  have hpM := ((mem_heredCardLtIn hθM hθReg.1).mp hpH).1
  -- Reflect a top element `uTop ∈ P.P ∩ N` to form check names in `H(θ)`.
  obtain ⟨uTop, huTopN, huTopP, huTopMax⟩ : ∃ u ∈ N, u ∈ P.P ∧ ∀ v ∈ P.P, P.Le v u := by
    obtain ⟨φTop, _, hφTop⟩ :=
      (PureDelta0.mem 0 1).and (PureDelta0.ball 1 (PureDelta0.pair_mem 0 1 3))
    have hExH : ∃ u ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φTop
          (envCons u (fun | 0 => P.P | _ => P.le)) := by
      have hOneH := hHTrans _ hPH P.one_mem_P
      refine ⟨P.one, hOneH, (hφTop _ (fun _ _ hu hv => hHTrans _ hu hv) _
        (fun i => by rcases i with _ | _ | _ <;> [exact hOneH; exact hPH; exact hLeH])).mpr
        ⟨P.one_mem_P, fun v hv => P.le_one v hv⟩⟩
    obtain ⟨u, huN, huR⟩ := elemSubmodel_witness hEl.2.2
      (ρ := fun | 0 => P.P | _ => P.le) (fun i => by cases i <;> [exact hPN; exact hLeN]) hExH
    have huSpec := (hφTop _ (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hEl.2.2.1 huN; exact hPH; exact hLeH])).mp huR
    exact ⟨u, huN, huSpec.1, huSpec.2⟩
  have huTopH := hEl.2.2.1 huTopN
  have huTopM := hTrans P.P_mem huTopP
  -- Dense set `E ∈ N` deciding `p_dot = check uTop s` for some `s ∈ X` (or refuting it).
  let E := ZFSet.sep (fun u =>
    (∀ w ∈ P.P, P.Le w u → ∀ s ∈ X, ¬ ForcesEq P w p_dot (check uTop s)) ∨
    ∃ s ∈ X, ForcesEq P u p_dot (check uTop s)) P.P
  have hEM : E ∈ M.carrier := by
    have hFEq := definable3_forcesEq P
    have hCk := definable2_check (M := M.carrier) huTopM
    have hFEqP : Definable2 M.carrier (fun w s => ForcesEq P w p_dot (check uTop s)) :=
      (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
        (((hFEq.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hpM).reindex
          (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF,
          fun hF => ⟨check uTop (ρ 1), check_mem huTopM (hρ 1), rfl, hF⟩⟩
    have hP1 : Definable1 M.carrier (fun u =>
        ∀ w ∈ P.P, P.Le w u → ∀ s ∈ X, ¬ ForcesEq P w p_dot (check uTop s)) :=
      (DefinablePred.ball_const hTrans P.P_mem ((P.delta0_le 0 1).toDefinable.imp
        (DefinablePred.ball_const hTrans hXM
          ((hFEqP.reindex (fun | 0 => 1 | _ => 0)).not)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP2 : Definable1 M.carrier (fun u => ∃ s ∈ X, ForcesEq P u p_dot (check uTop s)) :=
      (DefinablePred.bex_const hTrans hXM
        (hFEqP.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable ((hP1.or hP2).of_iff fun _ _ => Iff.rfl) P.P_mem
  have hEH : E ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEM hPH ZFSet.sep_subset
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M.carrier)
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  -- `0=u, 1=P, 2=le, 3=X, 4=p_dot, 5=uTop`
  -- `bex 3 (s)` (`0=s, 1=u, 2=P, 3=le, 4=X, 5=p_dot, 6=uTop`),
  -- `ex (c)` (`0=c, 1=s, 2=u, 3=P, 4=le, 5=X, 6=p_dot, 7=uTop`)
  let shCk : ℕ → ℕ := fun | 0 => 7 | 1 => 1 | _ => 0
  let shEq : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 6 | _ => 0
  have hPF_exC : PureFormula (fun T ρ =>
      ∃ c ∈ T, (∃ f ∈ T, IsCheckApprox (ρ 6) f ∧ ρ 0 ∈ dom f ∧ ZFSet.pair (ρ 0) c ∈ f) ∧
        Realize T φEq (envCons c ρ ∘ shEq)) :=
    (PureFormula.ex ((pureFormula_isCheck.reindex shCk).and (hPF_eq.reindex shEq))).of_iff
      fun _ _ _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, shCk]
  obtain ⟨φExC, hφExC⟩ := hPF_exC
  have hPF_dec : PureFormula (fun T ρ => ∃ s ∈ ρ 3, Realize T φExC (envCons s ρ)) :=
    PureFormula.bex 3 ⟨φExC, fun _ _ _ _ => Iff.rfl⟩
  let shDecW : ℕ → ℕ := fun | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6
  have hPF1 := PureFormula.ball 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.imp
    (hPF_dec.reindex shDecW).not)
  obtain ⟨ψE, hψE⟩ := hPF1.or hPF_dec
  let paramsE : ℕ → ZFSet.{u} := fun | 0 => P.P | 1 => P.le | 2 => X | 3 => p_dot | _ => uTop
  have hParamsN : ∀ i, paramsE i ∈ N := fun i => by rcases i with _ | _ | _ | _ | _ <;> assumption
  have hExCIff : ∀ {u s}, u ∈ heredCardLtIn M.carrier θ → s ∈ heredCardLtIn M.carrier θ →
      (Realize { z | z ∈ heredCardLtIn M.carrier θ } φExC (envCons s (envCons u paramsE)) ↔
        ForcesEq P u p_dot (check uTop s)) := fun {u s} huH hsH => by
    rw [hφExC { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      (fun i => by rcases i with _ | _ | i <;>
        [exact hsH; exact huH; exact hEl.2.2.1 (hParamsN i)])]
    simp only [envCons_zero, envCons_succ, paramsE]
    constructor
    · rintro ⟨c, hcH, ⟨f, _, hfA, hsd, hsc⟩, hR⟩
      have hcEq : c = check uTop s := (apply_eq_of_mem hfA.1 hsc).symm.trans (hfA.apply_eq hsd)
      rw [hcEq] at hR hcH
      exact (hφEq hθM hθReg hWθ P hPowPH hLeH huH hpH hcH _ rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact huH | exact hpH | exact hcH).mp hR
    · intro hF
      obtain ⟨f, hfH, hfA, hsd, hsc⟩ :=
        exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ huTopH hsH
      have hcH := check_mem_heredCardLtIn hθM hθReg hWθ huTopH hsH
      refine ⟨check uTop s, hcH, ⟨f, hfH, hfA, hsd, hsc⟩, ?_⟩
      exact (hφEq hθM hθReg hWθ P hPowPH hLeH huH hpH hcH _ rfl rfl rfl rfl rfl fun k => by
        rcases k with _ | _ | _ | _ | _ <;>
          first | exact hPH | exact hLeH | exact huH | exact hpH | exact hcH).mpr hF
  have hEN : E ∈ N := by
    refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := ψE) hParamsN hPN hEH ZFSet.sep_subset
      fun u huP => ?_
    have huH := hHTrans _ hPH huP
    rw [ZFSet.mem_sep, and_iff_right huP,
      hψE { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb) _
        (fun i => by cases i <;> [exact huH; exact hEl.2.2.1 (hParamsN _)])]
    simp only [envCons_zero, envCons_succ, paramsE, Function.comp_apply, shDecW]
    refine or_congr
      (forall_congr' fun w => imp_congr_right fun hwP => imp_congr_right fun _ => ?_) ?_
    · have hwH := hHTrans _ hPH hwP
      have hSame : (∀ s ∈ X, ¬ ForcesEq P w p_dot (check uTop s)) ↔
          ¬ ∃ s ∈ X, ForcesEq P w p_dot (check uTop s) := by push Not; rfl
      rw [hSame]
      refine not_congr (exists_congr fun s => and_congr_right fun hsX => ?_)
      have hEnvEq : envCons s (envCons w (envCons u paramsE) ∘ shDecW) =
          envCons s (envCons w paramsE) := by
        funext i; rcases i with _ | _ | _ | _ | _ | _ | _ <;> rfl
      rw [hEnvEq]
      exact (hExCIff hwH (hHTrans _ hXH hsX)).symm
    · exact exists_congr fun s => and_congr_right fun hsX =>
        (hExCIff huH (hHTrans _ hXH hsX)).symm
  have hEDense : P.IsDense E := fun u huP => by
    by_cases h : ∃ w ∈ P.P, P.Le w u ∧ ∃ s ∈ X, ForcesEq P w p_dot (check uTop s)
    · obtain ⟨w, hwP, hwu, s, hsX, hF⟩ := h
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inr ⟨s, hsX, hF⟩⟩, hwu⟩
    · push Not at h
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl h⟩, P.le_refl u huP⟩
  obtain ⟨u, huG, huEN⟩ := generic_meets_dense_inter_submodel P hEl.1 hEM hEN
    ZFSet.sep_subset hEDense hqGen hG hqG
  obtain ⟨huE, huN⟩ := ZFSet.mem_inter.mp huEN
  have huTopG : uTop ∈ G := hG.upward hG.one_mem huTopP (huTopMax P.one P.one_mem_P)
  rcases (ZFSet.mem_sep.mp huE).2 with huNo | ⟨s₀, hs₀X, huEq₀⟩
  · exfalso
    have hValEq : val G p_dot = val G (check uTop (val G p_dot)) :=
      (val_check huTopG (val G p_dot)).symm
    obtain ⟨w₁, hw₁G, hw₁Eq⟩ := (truth_eq hG hpM (check_mem huTopM (hTrans hXM hInX)) hpName
      (isName_check huTopP (val G p_dot))).mp hValEq
    obtain ⟨w, hwG, hwu, hww₁⟩ := hG.directed huG hw₁G
    exact huNo w (hG.subset hwG) hwu (val G p_dot) hInX (ForcesEq.mono hw₁Eq hww₁)
  · let χS := (ZFFormula.mem 0 4).and φExC
    have hExH : ∃ s ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } χS (envCons s (envCons u paramsE)) :=
      ⟨s₀, hHTrans _ hXH hs₀X, hs₀X, (hExCIff (hEl.2.2.1 huN) (hHTrans _ hXH hs₀X)).mpr huEq₀⟩
    obtain ⟨s, hsN, hsReal⟩ := elemSubmodel_witness hEl.2.2
      (fun i => by cases i <;> [exact huN; exact hParamsN _]) hExH
    have huEq : ForcesEq P u p_dot (check uTop s) :=
      (hExCIff (hEl.2.2.1 huN) (hEl.2.2.1 hsN)).mp hsReal.2
    have hVal : val G p_dot = s :=
      ((truth_eq hG hpM (check_mem huTopM (hTrans hXM hsReal.1)) hpName
        (isName_check huTopP s)).mpr ⟨u, huG, huEq⟩).trans (val_check huTopG s)
    rwa [hVal]

/-- The extension property at the stage `α`. Let `N` be a countable elementary submodel of a large
enough `H(θ)^M` which contains `P_α`, its order and `β ≤ α`, let `q` be `(N, P_β)`-generic, and let
`p_dot ∈ N` be a `P_β`-name which `q` forces to be a condition of `P_α` with restriction to `β` in
`G_β`. Then there is an `(N, P_α)`-generic condition `r` with `r|_β = q` which lies below `p_dot` on
`[β, α)`. -/
def CSIterShelahIH (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q p_dot : ZFSet.{u}},
    θ ∈ M.carrier → IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    csIterP M spec α ∈ N → csIterLe M spec α ∈ N →
    (hβ : β ∈ insert κ κ) → β ⊆ α → β ∈ N →
    q ∈ (csIterPoset M spec hβ).P → IsNGenericIn M.carrier (csIterPoset M spec hβ) N q →
    p_dot ∈ N → IsName (csIterPoset M spec hβ).P p_dot →
    CSIterForcesMemP M spec hβ hα q p_dot →
    ∃ r ∈ (csIterPoset M spec hα).P,
      restrict r β = q ∧
      IsNGenericIn M.carrier (csIterPoset M spec hα) N r ∧
      CSIterCoordLe M spec hβ hα r p_dot

/-- The extension property `CSIterShelahIH M spec hα` implies that `P_α` is proper. -/
theorem csIter_isProper_of_shelahIH {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) (hIH : CSIterShelahIH M spec hα) :
    IsProperIn M.carrier (csIterPoset M spec hα) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  intro θ hθM hθReg h1θ hPowαH N hEl hPαN hLeαN p hpP hpN
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have h0In : (∅ : ZFSet.{u}) ∈ insert κ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty spec.κ_ord with h | h | h
    · exact ZFSet.mem_insert_of_mem κ h
    · exact h ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.notMem_empty κ h).elim
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 ⟨_, hPαN⟩
  have h0P : (∅ : ZFSet.{u}) ∈ (csIterPoset M spec h0In).P :=
    empty_mem_csIterP spec (TransitiveModel.empty_mem M.carrier)
  have hP0_eq : ∀ u, u ∈ (csIterPoset M spec h0In).P → u = ∅ := fun u hu => by
    have huS := (mem_csIterP spec h0In).mp hu
    ext z; simp only [ZFSet.notMem_empty, iff_false]
    intro hz
    obtain ⟨γ, v, rfl⟩ := huS.2.1.1 z hz
    exact ZFSet.notMem_empty γ (huS.2.2.1 (mem_dom.mpr ⟨v, hz⟩))
  have h0Gen : IsNGenericIn M.carrier (csIterPoset M spec h0In) N ∅ := by
    refine ⟨h0P, fun D hDN hDSub hDDense w hwLe => ?_⟩
    obtain ⟨d, hdD, hdw⟩ := hDDense ∅ h0P
    have hd0 : d = ∅ := hP0_eq d (hDSub hdD)
    have hw0 : w = ∅ := hP0_eq w hwLe.mem_left
    exact ⟨∅, ZFSet.mem_inter.mpr ⟨hd0 ▸ hdD, h0N⟩, ∅, h0P,
      hw0.symm ▸ (csIterPoset M spec h0In).le_refl ∅ h0P,
      (csIterPoset M spec h0In).le_refl ∅ h0P⟩
  have hCkH : check (∅ : ZFSet.{u}) p ∈ heredCardLtIn M.carrier θ :=
    check_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 h0N) (hEl.2.2.1 hpN)
  have hCkN : check (∅ : ZFSet.{u}) p ∈ N := by
    obtain ⟨φCk, hφCk⟩ := pureFormula_isCheck.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φCk)
      (ρ := fun | 0 => ∅ | _ => p) (fun i => by cases i <;> [exact h0N; exact hpN]) hCkH
      fun c hcH => ?_
    rw [hφCk { z | z ∈ heredCardLtIn M.carrier θ } (fun _ _ ha hb => hHTrans _ ha hb)
      (envCons c (fun | 0 => ∅ | _ => p))
      (fun i => by rcases i with _ | _ | _ <;>
        [exact hcH; exact hEl.2.2.1 h0N; exact hEl.2.2.1 hpN])]
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨f, _, hfA, hpd, hpc⟩
      exact (apply_eq_of_mem hfA.1 hpc).symm.trans (hfA.apply_eq hpd)
    · rintro rfl
      exact exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 h0N) (hEl.2.2.1 hpN)
  have hFM0 : CSIterForcesMemP M spec h0In hα ∅ (check ∅ p) := fun G hG _ => by
    rw [val_check (show (∅ : ZFSet.{u}) ∈ G from hG.one_mem) p]
    have hRestr0 : restrict p ∅ = ∅ := by
      ext z; simp only [mem_restrict, ZFSet.notMem_empty, false_and, exists_false, and_false]
    exact ⟨hpP, by rw [hRestr0]; exact hG.one_mem⟩
  obtain ⟨r, hrP, _, hrGen, hCL⟩ := hIH hθM hθReg h1θ hPowαH hEl hPαN hLeαN h0In
    (ZFSet.empty_subset α) h0N h0P h0Gen hCkN (isName_check h0P p) hFM0
  have hrLe : (csIterPoset M spec hα).Le r p := by
    refine (csIterPoset_le_iff spec hα).mpr ⟨hrP, hpP, fun γ hγp => ?_, fun γ hγα hγp => ?_⟩
    · have hγα : γ ∈ α := ((mem_csIterP spec hα).mp hpP).2.2.1 hγp
      have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
      have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
      have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
      obtain ⟨K, hK, hrγK⟩ := exists_generic M (csIterPoset M spec hγIn)
        (csIterP_restrict_mem spec (spec.κ_ord.mem hγκ) hγM (csIter_mem_M spec hα) hrP)
      have hK0 : IsGeneric (csIterPoset M spec h0In)
          { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } :=
        csIter_generic_restrict spec h0In hγIn (ZFSet.empty_subset γ) hK
      have hValP : val { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } (check ∅ p) = p :=
        val_check (show (∅ : ZFSet.{u}) ∈ _ from hK0.one_mem) p
      exact (hCL γ hγα (ZFSet.notMem_empty γ) K hK hrγK (hValP.symm ▸ hγp)).1
    · have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
      have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
      have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
      let Pγ := csIterPoset M spec hγIn
      let Qγ := csIterStageQ M spec hγκ
      have hrγP : restrict r γ ∈ Pγ.P :=
        csIterP_restrict_mem spec (spec.κ_ord.mem hγκ) hγM (csIter_mem_M spec hα) hrP
      have hγr : γ ∈ dom r := by
        obtain ⟨K, hK, hrγK⟩ := exists_generic M Pγ hrγP
        have hK0 : IsGeneric (csIterPoset M spec h0In)
            { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } :=
          csIter_generic_restrict spec h0In hγIn (ZFSet.empty_subset γ) hK
        exact (hCL γ hγα (ZFSet.notMem_empty γ) K hK hrγK
          ((val_check (show (∅ : ZFSet.{u}) ∈ _ from hK0.one_mem) p).symm ▸ hγp)).1
      have hrγB := (((mem_csIterP spec hα).mp hrP).2.2.2.2 γ hγα hγr).1
      have hpγB := (((mem_csIterP spec hα).mp hpP).2.2.2.2 γ hγα hγp).1
      change ForcesMem Pγ (restrict r γ) (opairName Pγ.one (apply r γ) (apply p γ)) Qγ.qLe
      rw [forcesMem_iff_forall_generic M Pγ hrγP
        (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hrγB) (hTrans Qγ.B_mem hpγB)) Qγ.Q_le_mem
        (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hrγB) (Qγ.B_names _ hpγB)) Qγ.Q_le_name]
      intro K hK hrγK
      have hK0 : IsGeneric (csIterPoset M spec h0In)
          { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } :=
        csIter_generic_restrict spec h0In hγIn (ZFSet.empty_subset γ) hK
      have hValP : val { u | u ∈ (csIterPoset M spec h0In).P ∧ u ∈ K } (check ∅ p) = p :=
        val_check (show (∅ : ZFSet.{u}) ∈ _ from hK0.one_mem) p
      rw [val_opairName hK.one_mem, ← Qγ.eval_le hK]
      have hLe := (hCL γ hγα (ZFSet.notMem_empty γ) K hK hrγK (hValP.symm ▸ hγp)).2
      rwa [hValP] at hLe
  exact ⟨r, hrP, hrLe, hrGen⟩

end ShelahPreservation

end TopologyByExample.Forcing
