/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Source

/-!
# Symmetry of the horizontal source and horizontal cardinal profile

Proves the two remaining ingredients supplied by `SourceData`:

1. `SourceData.symmetry`: `sd.toSource.Symmetry` via ground horizontal pools,
   `ℵ₂`-cc deciding bounds (`Bounds.exists_deciding_bound`), countable-support
   continuity at long limits, token-fixing slot involutions, and `discrete_lift`.
2. `SourceData.horProfile`: in any horizontal extension `M[G][H_hor]` at `κ = ω₂^M`,
   `HorProfile`, `ContinuumEqAleph2In`, and `ω₃ ↪ P(ω₁)` hold.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal
open CaptureStages CaptureIteration CaptureIteration.Plan CaptureMixed CaptureJoint

variable {M : CTM.{u}}

/-! ### Support-bounding function for proper horizontal cuts -/

/-- For a fixed `j ∈ κ`, extract an `R`-name `τP` for `(horPoset j).P` from `sd.E_name`. -/
private theorem exists_hor_P_name {hP : PowerBase M} (sd : SourceData hP)
    {j : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ τP ∈ M.carrier, IsName R.P τP ∧
      ∀ G (hg : IsGeneric R G),
        let hjδ : j ∈ (sd.chainAt hg).δ := by
          have hκ := (sd.chain hg).choose_spec.1
          exact (show j ∈ insert (sd.chain hg).choose.κ (sd.chain hg).choose.κ by
            rw [hκ]; exact ZFSet.mem_insert_of_mem _ hj)
        val G τP = ((sd.chainAt hg).horPoset hjδ).P := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  let R := symPrep M.carrier κ hκ
  let cj := check R.one j
  have hjm : j ∈ M.carrier := TransitiveModel.trans hκ hj
  have hcjm : cj ∈ M.carrier := check_mem R.one_mem hjm
  let ρ : ℕ → ZFSet.{u} := fun | 0 => sd.E_name | _ => cj
  have hρm : ∀ i, ρ i ∈ M.carrier := fun i ↦ by cases i <;> [exact sd.E_mem; exact hcjm]
  have hρn : ∀ i, IsName R.P (ρ i) := fun i ↦ by
    cases i <;> [exact sd.E_isName; exact isName_check R.one_mem_P j]
  have hE_lookup {G : Set ZFSet.{u}} (hg : IsGeneric R G) {r : ZFSet.{u}} :
      ZFSet.pair j r ∈ val G sd.E_name ↔
        ∃ hjδ : j ∈ (sd.chainAt hg).δ, r = record ((sd.chainAt hg).horPoset hjδ) := by
    have hEeq := (sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.1.symm
    rw [hEeq]
    change ZFSet.pair j r ∈ ZFSet.pairSep
      (fun i r' ↦ ∃ hi : i ∈ (sd.chainAt hg).δ, r' = record ((sd.chainAt hg).horPoset hi))
      (sd.chainAt hg).δ _ ↔ _
    rw [Filling.pair_mem_pairSep]
    constructor
    · exact fun h ↦ h.2.2
    · rintro ⟨hjδ, rfl⟩
      exact ⟨hjδ, ZFSet.mem_range.mpr ⟨⟨j, hjδ⟩, rfl⟩, hjδ, rfl⟩
  let dP : PureDelta0 fun η : ℕ → ZFSet.{u} ↦
      ∃ z ∈ η 2, ∃ u ∈ z, ∃ a ∈ u, ∃ v ∈ z, ∃ r ∈ v, z = ZFSet.pair a r ∧ a = η 3 ∧
        ∃ w ∈ r, ∃ P' ∈ w, ∃ w' ∈ r, ∃ q' ∈ w', r = ZFSet.pair P' q' ∧ η 0 ∈ P' :=
    (PureDelta0.bex 2 (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 2 (PureDelta0.bex 0
      ((PureDelta0.isPair 2 0 4).and ((PureDelta0.eq 2 8).and
        (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 2 (PureDelta0.bex 0
          ((PureDelta0.isPair 2 0 4).and (PureDelta0.mem 9 2))))))))))))).of_iff
      fun _ ↦ by simp only [envCons_zero, envCons_succ]
  have hdP_iff {E x : ZFSet.{u}} :
      (∃ z ∈ E, ∃ u ∈ z, ∃ a ∈ u, ∃ v ∈ z, ∃ r ∈ v, z = ZFSet.pair a r ∧ a = j ∧
        ∃ w ∈ r, ∃ P' ∈ w, ∃ w' ∈ r, ∃ q' ∈ w', r = ZFSet.pair P' q' ∧ x ∈ P') ↔
      ∃ P' q', ZFSet.pair j (ZFSet.pair P' q') ∈ E ∧ x ∈ P' := by
    constructor
    · rintro ⟨_, hz, _, -, a, -, _, -, r, -, rfl, rfl, _, -, P', -, _, -, q', -, rfl, hx⟩
      exact ⟨P', q', hz, hx⟩
    · rintro ⟨P', q', hz, hx⟩
      let r := ZFSet.pair P' q'
      exact ⟨ZFSet.pair j r, hz, {j}, ZFSet.mem_insert _ _, j, ZFSet.mem_singleton.mpr rfl,
        {j, r}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        r, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, rfl,
        {P'}, ZFSet.mem_insert _ _, P', ZFSet.mem_singleton.mpr rfl,
        {P', q'}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        q', ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, hx⟩
  obtain ⟨φP, hφP⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff dP.toPureFormula)
  obtain ⟨τP, hτPm, hτPn, hτPv⟩ := maximal_principle R φP hρm hρn fun G hg ↦ by
    let W := (M.extend R hg).carrier
    let : TransitiveModel W := (M.extend R hg).model
    have hjδ : j ∈ (sd.chainAt hg).δ := by
      have hκ' := (sd.chain hg).choose_spec.1
      change j ∈ insert (sd.chain hg).choose.κ (sd.chain hg).choose.κ
      rw [hκ']; exact ZFSet.mem_insert_of_mem _ hj
    let P := ((sd.chainAt hg).horPoset hjδ).P
    have hPM : P ∈ W := ((sd.chainAt hg).horPoset hjδ).P_mem
    refine ⟨P, hPM, ?_⟩
    have harg : ∀ i, envCons P (val G ∘ ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | i
      · exact hPM
      · exact ⟨sd.E_name, sd.E_mem, sd.E_isName, rfl⟩
      · change val G cj ∈ W; rw [val_check hg.one_mem]
        exact subset_genericExtension R hg.one_mem hjm
    rw [hφP W trans _ harg]
    intro x _
    simp only [envCons_zero, envCons_succ, Function.comp_apply]
    rw [show val G (ρ 0) = val G sd.E_name from rfl,
      show val G (ρ 1) = j from val_check hg.one_mem j, hdP_iff]
    constructor
    · intro hx; exact ⟨P, _, (hE_lookup hg).mpr ⟨hjδ, rfl⟩, hx⟩
    · rintro ⟨P', q', hz, hx⟩
      obtain ⟨_, he⟩ := (hE_lookup hg).mp hz
      have h1 : P' = P := (ZFSet.pair_inj.mp he).1
      exact h1 ▸ hx
  refine ⟨τP, hτPm, hτPn, fun G hg ↦ ?_⟩
  let hjδ : j ∈ (sd.chainAt hg).δ := by
    have hκ' := (sd.chain hg).choose_spec.1
    change j ∈ insert (sd.chain hg).choose.κ (sd.chain hg).choose.κ
    rw [hκ']; exact ZFSet.mem_insert_of_mem _ hj
  let W := (M.extend R hg).carrier
  let : TransitiveModel W := (M.extend R hg).model
  have hPv : val G τP ∈ W := ⟨τP, hτPm, hτPn, rfl⟩
  have hPM : ((sd.chainAt hg).horPoset hjδ).P ∈ W := ((sd.chainAt hg).horPoset hjδ).P_mem
  have harg : ∀ i, envCons (val G τP) (val G ∘ ρ) i ∈ W := fun i ↦ by
    rcases i with _ | _ | i
    · exact hPv
    · exact ⟨sd.E_name, sd.E_mem, sd.E_isName, rfl⟩
    · change val G cj ∈ W; rw [val_check hg.one_mem]
      exact subset_genericExtension R hg.one_mem hjm
  have hreal := (hφP W trans _ harg).mp (hτPv G hg)
  ext x; by_cases hx : x ∈ W
  · have h1 := hreal x hx
    simp only [envCons_zero, envCons_succ, Function.comp_apply] at h1
    rw [show val G (ρ 0) = val G sd.E_name from rfl,
      show val G (ρ 1) = j from val_check hg.one_mem j, hdP_iff] at h1
    rw [h1]
    constructor
    · rintro ⟨P', q', hz, hxp⟩
      obtain ⟨_, he⟩ := (hE_lookup hg).mp hz
      exact (ZFSet.pair_inj.mp he).1 ▸ hxp
    · intro hxp
      exact ⟨_, _, (hE_lookup hg).mpr ⟨hjδ, rfl⟩, hxp⟩
  · exact ⟨fun h ↦ (hx (TransitiveModel.trans hPv h)).elim,
      fun h ↦ (hx (TransitiveModel.trans hPM h)).elim⟩

/-- For a fixed `j ∈ κ`, extract an `R`-name `τL` for `(horPoset j).le` from `sd.E_name`. -/
private theorem exists_hor_L_name {hP : PowerBase M} (sd : SourceData hP)
    {j : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ τL ∈ M.carrier, IsName R.P τL ∧
      ∀ G (hg : IsGeneric R G),
        let hjδ : j ∈ (sd.chainAt hg).δ := by
          have hκ := (sd.chain hg).choose_spec.1
          exact (show j ∈ insert (sd.chain hg).choose.κ (sd.chain hg).choose.κ by
            rw [hκ]; exact ZFSet.mem_insert_of_mem _ hj)
        val G τL = ((sd.chainAt hg).horPoset hjδ).le := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  let R := symPrep M.carrier κ hκ
  let cj := check R.one j
  have hjm : j ∈ M.carrier := TransitiveModel.trans hκ hj
  have hcjm : cj ∈ M.carrier := check_mem R.one_mem hjm
  let ρ : ℕ → ZFSet.{u} := fun | 0 => sd.E_name | _ => cj
  have hρm : ∀ i, ρ i ∈ M.carrier := fun i ↦ by cases i <;> [exact sd.E_mem; exact hcjm]
  have hρn : ∀ i, IsName R.P (ρ i) := fun i ↦ by
    cases i <;> [exact sd.E_isName; exact isName_check R.one_mem_P j]
  have hE_lookup {G : Set ZFSet.{u}} (hg : IsGeneric R G) {r : ZFSet.{u}} :
      ZFSet.pair j r ∈ val G sd.E_name ↔
        ∃ hjδ : j ∈ (sd.chainAt hg).δ, r = record ((sd.chainAt hg).horPoset hjδ) := by
    have hEeq := (sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.1.symm
    rw [hEeq]
    change ZFSet.pair j r ∈ ZFSet.pairSep
      (fun i r' ↦ ∃ hi : i ∈ (sd.chainAt hg).δ, r' = record ((sd.chainAt hg).horPoset hi))
      (sd.chainAt hg).δ _ ↔ _
    rw [Filling.pair_mem_pairSep]
    constructor
    · exact fun h ↦ h.2.2
    · rintro ⟨hjδ, rfl⟩
      exact ⟨hjδ, ZFSet.mem_range.mpr ⟨⟨j, hjδ⟩, rfl⟩, hjδ, rfl⟩
  let dL : PureDelta0 fun η : ℕ → ZFSet.{u} ↦
      ∃ z ∈ η 2, ∃ u ∈ z, ∃ a ∈ u, ∃ v ∈ z, ∃ r ∈ v, z = ZFSet.pair a r ∧ a = η 3 ∧
        ∃ w ∈ r, ∃ P' ∈ w, ∃ w' ∈ r, ∃ q' ∈ w', r = ZFSet.pair P' q' ∧
        ∃ t ∈ q', ∃ L' ∈ t, ∃ t' ∈ q', ∃ e' ∈ t', q' = ZFSet.pair L' e' ∧ η 0 ∈ L' :=
    (PureDelta0.bex 2 (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 2 (PureDelta0.bex 0
      ((PureDelta0.isPair 2 0 4).and ((PureDelta0.eq 2 8).and
        (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 2 (PureDelta0.bex 0
          ((PureDelta0.isPair 2 0 4).and
            (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 2 (PureDelta0.bex 0
              ((PureDelta0.isPair 2 0 4).and (PureDelta0.mem 13 2))))))))))))))))))
      |>.of_iff fun _ ↦ by simp only [envCons_zero, envCons_succ]
  have hdL_iff {E x : ZFSet.{u}} :
      (∃ z ∈ E, ∃ u ∈ z, ∃ a ∈ u, ∃ v ∈ z, ∃ r ∈ v, z = ZFSet.pair a r ∧ a = j ∧
        ∃ w ∈ r, ∃ P' ∈ w, ∃ w' ∈ r, ∃ q' ∈ w', r = ZFSet.pair P' q' ∧
        ∃ t ∈ q', ∃ L' ∈ t, ∃ t' ∈ q', ∃ e' ∈ t', q' = ZFSet.pair L' e' ∧ x ∈ L') ↔
      ∃ P' L' e', ZFSet.pair j (ZFSet.pair P' (ZFSet.pair L' e')) ∈ E ∧ x ∈ L' := by
    constructor
    · rintro ⟨_, hz, _, -, a, -, _, -, r, -, rfl, rfl, _, -, P', -, _, -, q', -, rfl,
        _, -, L', -, _, -, e', -, rfl, hx⟩
      exact ⟨P', L', e', hz, hx⟩
    · rintro ⟨P', L', e', hz, hx⟩
      let q' := ZFSet.pair L' e'
      let r := ZFSet.pair P' q'
      exact ⟨ZFSet.pair j r, hz, {j}, ZFSet.mem_insert _ _, j, ZFSet.mem_singleton.mpr rfl,
        {j, r}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        r, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, rfl,
        {P'}, ZFSet.mem_insert _ _, P', ZFSet.mem_singleton.mpr rfl,
        {P', q'}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        q', ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl,
        {L'}, ZFSet.mem_insert _ _, L', ZFSet.mem_singleton.mpr rfl,
        {L', e'}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        e', ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, hx⟩
  obtain ⟨φL, hφL⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff dL.toPureFormula)
  obtain ⟨τL, hτLm, hτLn, hτLv⟩ := maximal_principle R φL hρm hρn fun G hg ↦ by
    let W := (M.extend R hg).carrier
    let : TransitiveModel W := (M.extend R hg).model
    have hjδ : j ∈ (sd.chainAt hg).δ := by
      have hκ' := (sd.chain hg).choose_spec.1
      change j ∈ insert (sd.chain hg).choose.κ (sd.chain hg).choose.κ
      rw [hκ']; exact ZFSet.mem_insert_of_mem _ hj
    let L := ((sd.chainAt hg).horPoset hjδ).le
    have hLM : L ∈ W := ((sd.chainAt hg).horPoset hjδ).le_mem
    refine ⟨L, hLM, ?_⟩
    have harg : ∀ i, envCons L (val G ∘ ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | i
      · exact hLM
      · exact ⟨sd.E_name, sd.E_mem, sd.E_isName, rfl⟩
      · change val G cj ∈ W; rw [val_check hg.one_mem]
        exact subset_genericExtension R hg.one_mem hjm
    rw [hφL W trans _ harg]
    intro x _
    simp only [envCons_zero, envCons_succ, Function.comp_apply]
    rw [show val G (ρ 0) = val G sd.E_name from rfl,
      show val G (ρ 1) = j from val_check hg.one_mem j, hdL_iff]
    constructor
    · intro hx
      exact ⟨((sd.chainAt hg).horPoset hjδ).P, L, _, (hE_lookup hg).mpr ⟨hjδ, rfl⟩, hx⟩
    · rintro ⟨P', L', e', hz, hx⟩
      obtain ⟨_, he⟩ := (hE_lookup hg).mp hz
      have h1 : L' = L := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).1
      exact h1 ▸ hx
  refine ⟨τL, hτLm, hτLn, fun G hg ↦ ?_⟩
  let hjδ : j ∈ (sd.chainAt hg).δ := by
    have hκ' := (sd.chain hg).choose_spec.1
    change j ∈ insert (sd.chain hg).choose.κ (sd.chain hg).choose.κ
    rw [hκ']; exact ZFSet.mem_insert_of_mem _ hj
  let W := (M.extend R hg).carrier
  let : TransitiveModel W := (M.extend R hg).model
  have hLv : val G τL ∈ W := ⟨τL, hτLm, hτLn, rfl⟩
  have hLM : ((sd.chainAt hg).horPoset hjδ).le ∈ W := ((sd.chainAt hg).horPoset hjδ).le_mem
  have harg : ∀ i, envCons (val G τL) (val G ∘ ρ) i ∈ W := fun i ↦ by
    rcases i with _ | _ | i
    · exact hLv
    · exact ⟨sd.E_name, sd.E_mem, sd.E_isName, rfl⟩
    · change val G cj ∈ W; rw [val_check hg.one_mem]
      exact subset_genericExtension R hg.one_mem hjm
  have hreal := (hφL W trans _ harg).mp (hτLv G hg)
  ext x; by_cases hx : x ∈ W
  · have h1 := hreal x hx
    simp only [envCons_zero, envCons_succ, Function.comp_apply] at h1
    rw [show val G (ρ 0) = val G sd.E_name from rfl,
      show val G (ρ 1) = j from val_check hg.one_mem j, hdL_iff] at h1
    rw [h1]
    constructor
    · rintro ⟨P', L', e', hz, hxl⟩
      obtain ⟨_, he⟩ := (hE_lookup hg).mp hz
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).1 ▸ hxl
    · intro hxl
      exact ⟨_, _, _, (hE_lookup hg).mpr ⟨hjδ, rfl⟩, hxl⟩
  · exact ⟨fun h ↦ (hx (TransitiveModel.trans hLv h)).elim,
      fun h ↦ (hx (TransitiveModel.trans hLM h)).elim⟩

/-- For a fixed `j ∈ κ`, extract `R`-names `τP` and `τL` for the domain and order of
`horPoset j` from `sd.E_name`. -/
private theorem exists_hor_entry_names {hP : PowerBase M} (sd : SourceData hP)
    {j : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ τP ∈ M.carrier, IsName R.P τP ∧
    ∃ τL ∈ M.carrier, IsName R.P τL ∧
      ∀ G (hg : IsGeneric R G),
        let hjδ : j ∈ (sd.chainAt hg).δ := by
          have hκ := (sd.chain hg).choose_spec.1
          exact (show j ∈ insert (sd.chain hg).choose.κ (sd.chain hg).choose.κ by
            rw [hκ]; exact ZFSet.mem_insert_of_mem _ hj)
        val G τP = ((sd.chainAt hg).horPoset hjδ).P ∧
        val G τL = ((sd.chainAt hg).horPoset hjδ).le := by
  obtain ⟨τP, hτPm, hτPn, hτP⟩ := exists_hor_P_name sd hj
  obtain ⟨τL, hτLm, hτLn, hτL⟩ := exists_hor_L_name sd hj
  exact ⟨τP, hτPm, hτPn, τL, hτLm, hτLn, fun G hg ↦ ⟨hτP G hg, hτL G hg⟩⟩

/-- For every `j ∈ κ`, there is `β ∈ κ` such that agreement of `symPrep`-generics on
conditions with `symSupport p ⊆ β` forces `record (horPoset j)` to be identical. -/
theorem hor_deciding_bound {hP : PowerBase M} (sd : SourceData hP)
    {j : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier) :
    ∃ β ∈ aleph2In M.carrier,
      ∀ G G' (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
        (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G'),
        (∀ p ∈ (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P,
          symSupport p ⊆ β → (p ∈ G ↔ p ∈ G')) →
        ∀ hjδ : j ∈ (sd.chainAt hg).δ, ∀ hjδ' : j ∈ (sd.chainAt hg').δ,
          record ((sd.chainAt hg).horPoset hjδ) = record ((sd.chainAt hg').horPoset hjδ') := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  obtain ⟨U, hUm, hUsz, hUpool⟩ := exists_ground_hor_pool hP.ch hκ hj
  obtain ⟨τP, hτPm, hτPn, τL, hτLm, hτLn, hτeq⟩ := exists_hor_entry_names sd hj
  obtain ⟨SP, hSPm, hSPsub, hSPsz, hSPdec⟩ :=
    exists_deciding_bound hP.ch hτPm hτPn hUm hUsz
  have hU2m : ZFSet.prod U U ∈ M.carrier := prod_mem hUm hUm
  have hU2sz : HasInjectionIn M.carrier (ZFSet.prod U U) (aleph1In M.carrier) :=
    size_product 1 hUm hUm hUsz hUsz
  obtain ⟨SL, hSLm, hSLsub, hSLsz, hSLdec⟩ :=
    exists_deciding_bound hP.ch hτLm hτLn hU2m hU2sz
  have hSm : SP ∪ SL ∈ M.carrier := union_mem hSPm hSLm
  have hSsub : SP ∪ SL ⊆ κ := fun α hα ↦
    (ZFSet.mem_union.mp hα).elim (fun h ↦ hSPsub h) (fun h ↦ hSLsub h)
  have hSsz : HasInjectionIn M.carrier (SP ∪ SL) (aleph1In M.carrier) :=
    hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      hSPm hSLm hSPsz hSLsz
  obtain ⟨β, hβ, hSβ⟩ : ∃ β ∈ κ, ∀ α ∈ SP ∪ SL, α ∈ β := by
    rcases ZFSet.eq_empty_or_nonempty (SP ∪ SL) with hempty | ⟨u, hu⟩
    · exact ⟨∅, isOrdinal_aleph2In.mem_trans ZFSet.omega_zero
          (isOrdinal_aleph2In.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In),
        fun α hα ↦ (ZFSet.notMem_empty α (hempty ▸ hα)).elim⟩
    · obtain ⟨h2reg, _⟩ := isRegularCardinalIn_cardSuccIn (M := M.carrier)
        aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      obtain ⟨f, hfm, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hSm aleph1In_mem hu hSsz
      have hfk : (aleph1In M.carrier).IsFunc κ f :=
        ⟨fun z hz ↦ by
          obtain ⟨α, hα, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfs.1.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hα, hSsub hx⟩, hfs.1.2⟩
      obtain ⟨β, hβκ, hbd⟩ := h2reg.2.2 (aleph1In M.carrier) aleph1In_mem_aleph2In f hfm hfk
      refine ⟨β, hβκ, fun x hx ↦ ?_⟩
      obtain ⟨α, hα, hαx⟩ := hfs.2 x hx
      rw [← apply_eq_of_mem (isFunction_of_isFunc hfs.1) hαx]
      exact hbd α hα
  refine ⟨β, hβ, fun G G' hg hg' hagree hjδ hjδ' ↦ ?_⟩
  have hPeq : ((sd.chainAt hg).horPoset hjδ).P = ((sd.chainAt hg').horPoset hjδ').P := by
    have ht1 : val G τP = ((sd.chainAt hg).horPoset hjδ).P := (hτeq G hg).1
    have ht2 : val G' τP = ((sd.chainAt hg').horPoset hjδ').P := (hτeq G' hg').1
    rw [← ht1, ← ht2]
    ext x
    by_cases hx : x ∈ U
    · exact hSPdec G G' hg hg' (fun p hp hs ↦
        hagree p hp (fun α hα ↦ hSβ α (ZFSet.mem_union.mpr (.inl (hs hα))))) x hx
    · refine ⟨fun h ↦ (hx ?_).elim, fun h ↦ (hx ?_).elim⟩
      · rw [ht1] at h
        exact hUpool G hg (sd.chainAt hg) hjδ h
      · rw [ht2] at h
        exact hUpool G' hg' (sd.chainAt hg') hjδ' h
  have hLeq : ((sd.chainAt hg).horPoset hjδ).le = ((sd.chainAt hg').horPoset hjδ').le := by
    have ht1 : val G τL = ((sd.chainAt hg).horPoset hjδ).le := (hτeq G hg).2
    have ht2 : val G' τL = ((sd.chainAt hg').horPoset hjδ').le := (hτeq G' hg').2
    rw [← ht1, ← ht2]
    ext z
    by_cases hz : z ∈ ZFSet.prod U U
    · exact hSLdec G G' hg hg' (fun p hp hs ↦
        hagree p hp (fun α hα ↦ hSβ α (ZFSet.mem_union.mpr (.inr (hs hα))))) z hz
    · refine ⟨fun h ↦ (hz ?_).elim, fun h ↦ (hz ?_).elim⟩
      · rw [ht1] at h
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (((sd.chainAt hg).horPoset hjδ).le_subset h)
        exact ZFSet.pair_mem_prod.mpr
          ⟨hUpool G hg (sd.chainAt hg) hjδ ha, hUpool G hg (sd.chainAt hg) hjδ hb⟩
      · rw [ht2] at h
        obtain ⟨a, ha, b, hb, rfl⟩ :=
          ZFSet.mem_prod.mp (((sd.chainAt hg').horPoset hjδ').le_subset h)
        exact ZFSet.pair_mem_prod.mpr
          ⟨hUpool G' hg' (sd.chainAt hg') hjδ' ha, hUpool G' hg' (sd.chainAt hg') hjδ' hb⟩
  change ZFSet.pair ((sd.chainAt hg).horPoset hjδ).P
      (ZFSet.pair ((sd.chainAt hg).horPoset hjδ).le ((sd.chainAt hg).horPoset hjδ).one) =
    ZFSet.pair ((sd.chainAt hg').horPoset hjδ').P
      (ZFSet.pair ((sd.chainAt hg').horPoset hjδ').le ((sd.chainAt hg').horPoset hjδ').one)
  rw [hPeq, hLeq, (sd.chainAt hg).hor_top hjδ, (sd.chainAt hg').hor_top hjδ']

/-! ### Definable bounding function `f_bd : κ → κ` -/

/-- `U_j` is the ground pool bounding `horPoset j` for `j ∈ κ`. -/
private def horPool (V : Set ZFSet.{u}) [TransitiveModel V] (j : ZFSet.{u}) : ZFSet.{u} :=
  insert ∅ (ZFSet.prod
    (TreePoset.ctbl V (ZFSet.prod j (ZFSet.prod (aleph1In V) (aleph1In V))))
    (TreePoset.ctbl V (ZFSet.prod (oddSet j) (aleph1In V))))

private theorem definable_horPool :
    Definable2 M.carrier (fun j U ↦ U = horPool M.carrier j) := by
  have ha1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have ha12 : ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∈ M.carrier :=
    prod_mem ha1 ha1
  have hodd := definable_oddSet (V := M.carrier)
  have hcnt := definable1_isCountableIn (M := M.carrier)
  have hem : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hctbl_real : Definable2 M.carrier (fun j Cr ↦
      Cr = TreePoset.ctbl M.carrier
        (ZFSet.prod j (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)))) := by
    have h : Definable2 M.carrier (fun j Cr ↦
        ∀ s ∈ M.carrier, s ∈ Cr ↔
          s ⊆ ZFSet.prod j (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) ∧
          IsCountableIn M.carrier s) := by
      have hd : Definable2 M.carrier (fun j Cr ↦
          ∃ D ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ D ↔
            ∃ α ∈ j, ∃ e ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
              z = ZFSet.pair α e) ∧
          ∀ s ∈ M.carrier, s ∈ Cr ↔ s ⊆ D ∧ IsCountableIn M.carrier s) := by zfdef [hcnt]
      refine hd.of_iff fun ρ hρ ↦ ?_
      constructor
      · rintro ⟨D, hDm, hDiff, hCr⟩
        have hDeq : D = ZFSet.prod (ρ 0) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :=
          ZFSet.ext fun z ↦ by
            by_cases hz : z ∈ M.carrier
            · rw [hDiff z hz, ZFSet.mem_prod]
            · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hDm h')).elim,
                fun h' ↦ (hz (TransitiveModel.trans (prod_mem (hρ 0) ha12) h')).elim⟩
        subst hDeq; exact hCr
      · intro hCr
        exact ⟨_, prod_mem (hρ 0) ha12, fun z _ ↦ ZFSet.mem_prod, hCr⟩
    refine h.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = TreePoset.ctbl M.carrier (ZFSet.prod (ρ 0) _)
    constructor
    · intro hiff; ext s
      by_cases hs : s ∈ M.carrier
      · rw [hiff s hs, TreePoset.mem_ctbl (prod_mem (hρ 0) ha12), and_iff_right hs]
      · exact ⟨fun h' ↦ (hs (TransitiveModel.trans (hρ 1) h')).elim,
          fun h' ↦ (hs (TransitiveModel.trans (TreePoset.ctbl_mem (prod_mem (hρ 0) ha12)) h')).elim⟩
    · intro he s hs; rw [he, TreePoset.mem_ctbl (prod_mem (hρ 0) ha12), and_iff_right hs]
  have hctbl_disc : Definable2 M.carrier (fun j Cd ↦
      Cd = TreePoset.ctbl M.carrier (ZFSet.prod (oddSet j) (aleph1In M.carrier))) := by
    have hd : Definable2 M.carrier (fun j Cd ↦
        ∃ O ∈ M.carrier, O = oddSet j ∧
        ∃ D ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ D ↔
          ∃ α ∈ O, ∃ e ∈ aleph1In M.carrier, z = ZFSet.pair α e) ∧
        ∀ s ∈ M.carrier, s ∈ Cd ↔ s ⊆ D ∧ IsCountableIn M.carrier s) := by zfdef [hodd, hcnt]
    refine hd.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = TreePoset.ctbl M.carrier (ZFSet.prod (oddSet (ρ 0)) (aleph1In M.carrier))
    constructor
    · rintro ⟨O, -, rfl, D, hDm, hDiff, hCd⟩
      have hDeq : D = ZFSet.prod (oddSet (ρ 0)) (aleph1In M.carrier) := ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ M.carrier
        · rw [hDiff z hz, ZFSet.mem_prod]
        · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hDm h')).elim,
            fun h' ↦ (hz (TransitiveModel.trans (prod_mem (oddSet_mem (hρ 0)) ha1) h')).elim⟩
      subst hDeq
      ext s; by_cases hs : s ∈ M.carrier
      · rw [hCd s hs, TreePoset.mem_ctbl (prod_mem (oddSet_mem (hρ 0)) ha1), and_iff_right hs]
      · exact ⟨fun h' ↦ (hs (TransitiveModel.trans (hρ 1) h')).elim,
          fun h' ↦ (hs (TransitiveModel.trans
            (TreePoset.ctbl_mem (prod_mem (oddSet_mem (hρ 0)) ha1)) h')).elim⟩
    · intro he; rw [he]
      exact ⟨oddSet (ρ 0), oddSet_mem (hρ 0), rfl,
        ZFSet.prod (oddSet (ρ 0)) (aleph1In M.carrier),
        prod_mem (oddSet_mem (hρ 0)) ha1, fun z _ ↦ ZFSet.mem_prod,
        fun s hs ↦ by rw [TreePoset.mem_ctbl (prod_mem (oddSet_mem (hρ 0)) ha1), and_iff_right hs]⟩
  have h : Definable2 M.carrier (fun j U ↦
      ∃ Cr ∈ M.carrier, Cr = TreePoset.ctbl M.carrier
        (ZFSet.prod j (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))) ∧
      ∃ Cd ∈ M.carrier, Cd = TreePoset.ctbl M.carrier (ZFSet.prod (oddSet j) (aleph1In M.carrier)) ∧
      ∀ z ∈ M.carrier, z ∈ U ↔ z = ∅ ∨ ∃ r ∈ Cr, ∃ q ∈ Cd, z = ZFSet.pair r q) := by
    zfdef [hctbl_real, hctbl_disc]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = horPool M.carrier (ρ 0)
  have hpm : horPool M.carrier (ρ 0) ∈ M.carrier :=
    insert_mem hem (prod_mem (TreePoset.ctbl_mem (prod_mem (hρ 0) ha12))
      (TreePoset.ctbl_mem (prod_mem (oddSet_mem (hρ 0)) ha1)))
  constructor
  · rintro ⟨Cr, -, rfl, Cd, -, rfl, hiff⟩
    ext z; by_cases hz : z ∈ M.carrier
    · rw [hiff z hz, horPool, ZFSet.mem_insert_iff, ZFSet.mem_prod]
    · exact ⟨fun h' ↦ (hz (TransitiveModel.trans (hρ 1) h')).elim,
        fun h' ↦ (hz (TransitiveModel.trans hpm h')).elim⟩
  · intro he; rw [he]
    exact ⟨_, TreePoset.ctbl_mem (prod_mem (hρ 0) ha12), rfl,
      _, TreePoset.ctbl_mem (prod_mem (oddSet_mem (hρ 0)) ha1), rfl,
      fun z _ ↦ by rw [horPool, ZFSet.mem_insert_iff, ZFSet.mem_prod]⟩

private theorem horPool_mem {j : ZFSet.{u}} (hj : j ∈ M.carrier) :
    horPool M.carrier j ∈ M.carrier :=
  insert_mem (empty_mem _)
    (prod_mem (TreePoset.ctbl_mem (prod_mem hj (prod_mem aleph1In_mem aleph1In_mem)))
      (TreePoset.ctbl_mem (prod_mem (oddSet_mem hj) aleph1In_mem)))

private theorem horPoset_subset_horPool {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {j : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier) (hjδ : j ∈ (sd.chainAt hg).δ) :
    ((sd.chainAt hg).horPoset hjδ).P ⊆ horPool M.carrier j := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hjm := TransitiveModel.trans hκ hj
  have ha1 := aleph1In_mem (M := M.carrier)
  have h_real_dom := prod_mem hjm (prod_mem ha1 ha1)
  have h_disc_dom := prod_mem (oddSet_mem hjm) ha1
  intro x hx
  let W := (M.extend _ hg).carrier
  let : TransitiveModel W := (M.extend _ hg).model
  have h1_eq : aleph1In W = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M _ (symPrep_closed hκ) hg
  let d := sd.chainAt hg
  obtain ⟨r, hr, q, hq, rfl⟩ := CaptureJoint.mem_points.mp hx
  have hrv := (d.realIter hjδ).mem_iff.mp hr
  have hqp := (System.mem_poset.mp hq).1
  have hr_sub : r ⊆ ZFSet.prod j (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :=
    fun z hz ↦ by
      obtain ⟨α, _, e, he, rfl⟩ := ZFSet.mem_prod.mp (hrv.sub hz)
      obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
      rw [h1_eq] at hξ
      exact ZFSet.pair_mem_prod.mpr ⟨hrv.bound (mem_dom.mpr ⟨ZFSet.pair n ξ, hz⟩),
        ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In hn, hξ⟩⟩
  have hr_cnt : IsCountableIn W r := by
    let g := ZFSet.pairSep (fun z α ↦ ∃ e ∈ W, z = ZFSet.pair α e) r (dom r)
    have hgm : g ∈ W := pairSep_mem (by zfdef) hrv.mem (dom_mem hrv.mem)
    refine isCountableIn_of_hasInjectionIn hrv.mem (dom_mem hrv.mem) ⟨g, hgm, ?_⟩ hrv.countable
    refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ α _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨α, e, rfl⟩ := hrv.fn.1 z hz
      exact ⟨α, Filling.pair_mem_pairSep.mpr
        ⟨hz, mem_dom.mpr ⟨e, hz⟩, e, snd_pair α e ▸ snd_mem (TransitiveModel.trans hrv.mem hz),
          rfl⟩,
        fun α' hα' ↦ by
          obtain ⟨e', -, he'⟩ := (Filling.pair_mem_pairSep.mp hα').2.2
          exact (ZFSet.pair_inj.mp he').1.symm⟩
    · obtain ⟨e₁, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨e₂, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      exact congrArg (ZFSet.pair α) (hrv.fn.2 α e₁ e₂ hz₁ hz₂)
  have hr_M : r ∈ M.carrier := symPrep_noNew hκ G hg _ h_real_dom r hrv.mem hr_sub hr_cnt
  have hq_sub : q ⊆ ZFSet.prod (oddSet j) (aleph1In M.carrier) := fun z hz ↦ by
    obtain ⟨α, _, n, hn, rfl⟩ := ZFSet.mem_prod.mp
      (((mem_assignments d.κ_mem).mp (d.S.mem_patterns.mp hqp).1).2.1 hz)
    exact ZFSet.pair_mem_prod.mpr
      ⟨(System.mem_poset.mp hq).2 (mem_dom.mpr ⟨n, hz⟩), omega_subset_aleph1In hn⟩
  have hq_cnt : IsCountableIn W q :=
    assignment_countable d.κ_mem (d.S.mem_patterns.mp hqp).1
  have hq_M : q ∈ M.carrier :=
    symPrep_noNew hκ G hg _ h_disc_dom q (d.S.internal hqp) hq_sub hq_cnt
  have hrc : IsCountableIn M.carrier r :=
    (old_countable (symPrep_closed hκ) hg h_real_dom hrv.mem hr_sub hr_cnt).2
  have hqc : IsCountableIn M.carrier q :=
    (old_countable (symPrep_closed hκ) hg h_disc_dom (d.S.internal hqp) hq_sub hq_cnt).2
  unfold CaptureJoint.pack
  split_ifs
  · exact ZFSet.mem_insert _ _
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr
      ⟨(TreePoset.mem_ctbl h_real_dom).mpr ⟨hr_M, hr_sub, hrc⟩,
       (TreePoset.mem_ctbl h_disc_dom).mpr ⟨hq_M, hq_sub, hqc⟩⟩)

/-- `symSupport p` is definable in `M.carrier`. -/
private theorem definable_symSupport_eq :
    Definable2 M.carrier (fun p s ↦ s = symSupport p) := by
  have hd : Definable2 M.carrier (fun p s ↦ ∀ α ∈ M.carrier, α ∈ s ↔
      (∃ a ∈ M.carrier, a = fst p ∧ ∃ t ∈ a, ∃ v ∈ M.carrier, ZFSet.pair α v ∈ t) ∨
      (∃ q ∈ M.carrier, q = snd p ∧ ∃ z ∈ M.carrier, ∃ v ∈ M.carrier, ZFSet.pair z v ∈ q ∧
        ∃ w ∈ M.carrier, w = fst z ∧ w = α)) := by
    zfdef [definable_fst (V := M.carrier), definable_snd (V := M.carrier)]
  refine hd.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = symSupport (ρ 0)
  have hiff_α (α : ZFSet.{u}) (hα : α ∈ M.carrier) :
      ((∃ a ∈ M.carrier, a = fst (ρ 0) ∧ ∃ t ∈ a, ∃ v ∈ M.carrier, ZFSet.pair α v ∈ t) ∨
      (∃ q ∈ M.carrier, q = snd (ρ 0) ∧ ∃ z ∈ M.carrier, ∃ v ∈ M.carrier, ZFSet.pair z v ∈ q ∧
        ∃ w ∈ M.carrier, w = fst z ∧ w = α)) ↔ α ∈ symSupport (ρ 0) := by
    rw [mem_symSupport, mem_support]
    constructor
    · rintro (⟨_, -, rfl, t, ht, v, -, hv⟩ | ⟨_, -, rfl, z, _, v, -, hv, _, -, rfl, rfl⟩)
      · exact .inl ⟨t, ht, mem_dom.mpr ⟨v, hv⟩⟩
      · exact .inr ⟨z, mem_dom.mpr ⟨v, hv⟩, rfl⟩
    · rintro (⟨t, ht, hd⟩ | ⟨z, hd, rfl⟩)
      · obtain ⟨v, hv⟩ := mem_dom.mp hd
        have htV := TransitiveModel.trans (fst_mem (hρ 0)) ht
        exact .inl ⟨fst (ρ 0), fst_mem (hρ 0), rfl, t, ht, v,
          snd_pair α v ▸ snd_mem (TransitiveModel.trans htV hv), hv⟩
      · obtain ⟨v, hv⟩ := mem_dom.mp hd
        have hzV := fst_pair z v ▸ fst_mem (TransitiveModel.trans (snd_mem (hρ 0)) hv)
        exact .inr ⟨snd (ρ 0), snd_mem (hρ 0), rfl, z, hzV, v,
          snd_pair z v ▸ snd_mem (TransitiveModel.trans (snd_mem (hρ 0)) hv),
          hv, fst z, fst_mem hzV, rfl, rfl⟩
  constructor
  · intro heq; ext α
    by_cases hα : α ∈ M.carrier
    · rw [heq α hα, hiff_α α hα]
    · exact ⟨fun h ↦ (hα (TransitiveModel.trans (hρ 1) h)).elim,
        fun h ↦ (hα (TransitiveModel.trans (symSupport_mem (hρ 0)) h)).elim⟩
  · intro heq α hα; rw [heq, hiff_α α hα]

/-- Helper: `Forces R ψ p (E, a, b)` is definable in `(p, a, b)` for fixed `E ∈ M`. -/
private theorem definable3_forces_E {R : ForcingPoset M.carrier} (ψ : ZFFormula)
    {E : ZFSet.{u}} (hE : E ∈ M.carrier) :
    Definable3 M.carrier (fun p a b ↦
      Forces R ψ p (fun | 0 => E | 1 => a | _ => b)) := by
  obtain ⟨χ, σ, hσ, hχ⟩ := definable_forces R ψ
  refine ⟨χ.reindex (fun n ↦
      if n = 0 then 0
      else if n = 2 then 1
      else if n = 4 then 2
      else if n = 6 then 4
      else if n % 2 = 0 then 4
      else 2 * (n / 2) + 3),
    fun | 0 => E | k + 1 => σ k,
    fun k ↦ by cases k <;> [exact hE; exact hσ _],
    fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  let η : ℕ → ZFSet.{u} := fun | 0 => ρ 0 | 1 => E | 2 => ρ 1 | _ => ρ 2
  have hη : ∀ i, η i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | _ | i <;> [exact hρ 0; exact hE; exact hρ 1; exact hρ 2]
  have heq_f : (fun i ↦ η (i + 1)) = (fun | 0 => E | 1 => ρ 1 | _ => ρ 2) :=
    funext fun i ↦ by rcases i with _ | _ | i <;> rfl
  have hcomp : Forces R ψ (ρ 0) (fun | 0 => E | 1 => ρ 1 | _ => ρ 2) ↔
      Realize M.carrier χ (interleave η σ) := by
    rw [← heq_f]; exact hχ η hη
  refine hcomp.trans (iff_of_eq (congrArg (Realize M.carrier χ) (funext fun n ↦ ?_)))
  dsimp only [Function.comp_apply]
  by_cases h0 : n = 0
  · subst h0; simp [interleave]; rfl
  by_cases h2 : n = 2
  · subst h2; simp [interleave]; rfl
  by_cases h4 : n = 4
  · subst h4; simp [interleave]; rfl
  by_cases h6 : n = 6
  · subst h6; simp [interleave]; rfl
  by_cases he : n % 2 = 0
  · simp only [h0, h2, h4, h6, he, ↓reduceIte, interleave]
    have hdiv : n / 2 ≠ 0 ∧ n / 2 ≠ 1 ∧ n / 2 ≠ 2 ∧ n / 2 ≠ 3 := by omega
    rcases hq : n / 2 with _ | _ | _ | _ | k <;> simp_all; rfl
  · simp only [h0, h2, h4, h6, he, ↓reduceIte, interleave]
    have hm : (2 * (n / 2) + 3) % 2 = 1 := by omega
    have hd' : (2 * (n / 2) + 3) / 2 = n / 2 + 1 := by omega
    simp [hm, hd']

/-- Helper: fix the first variable of a `Definable3` predicate. -/
private theorem definable2_fix0 {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hF : Definable3 M.carrier F) {j : ZFSet.{u}} (hj : j ∈ M.carrier) :
    Definable2 M.carrier (fun x p ↦ F j x p) := by
  obtain ⟨χ, σ, hσ, hχ⟩ := hF
  refine ⟨χ.reindex (fun n ↦
      if n = 0 then 1
      else if n = 2 then 0
      else if n % 2 = 0 then 2
      else 2 * (n / 2) + 3),
    fun | 0 => j | k + 1 => σ k,
    fun k ↦ by cases k <;> [exact hj; exact hσ _],
    fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  let η : ℕ → ZFSet.{u} := fun | 0 => j | 1 => ρ 0 | _ => ρ 1
  have hη : ∀ i, η i ∈ M.carrier := fun i ↦ by
    rcases i with _ | _ | i <;> [exact hj; exact hρ 0; exact hρ 1]
  have hχ' : F j (ρ 0) (ρ 1) ↔ Realize M.carrier χ (interleave η σ) := hχ η hη
  refine hχ'.trans (iff_of_eq (congrArg (Realize M.carrier χ) (funext fun n ↦ ?_)))
  dsimp only [Function.comp_apply]
  by_cases h0 : n = 0
  · subst h0; simp [interleave]; rfl
  by_cases h2 : n = 2
  · subst h2; simp [interleave]; rfl
  by_cases he : n % 2 = 0
  · simp only [h0, h2, he, ↓reduceIte, interleave]
    have : n / 2 ≠ 0 ∧ n / 2 ≠ 1 := by omega
    rcases hq : n / 2 with _ | _ | k <;> simp_all; rfl
  · simp only [h0, h2, he, ↓reduceIte, interleave]
    have hm : (2 * (n / 2) + 3) % 2 = 1 := by omega
    have hd' : (2 * (n / 2) + 3) / 2 = n / 2 + 1 := by omega
    simp [hm, hd']

/-- Helper: fix the first variable of a `Definable2` predicate. -/
private theorem definable1_fix0 {F : ZFSet.{u} → ZFSet.{u} → Prop}
    (hF : Definable2 M.carrier F) {x : ZFSet.{u}} (hx : x ∈ M.carrier) :
    Definable1 M.carrier (fun p ↦ F x p) := by
  obtain ⟨χ, σ, hσ, hχ⟩ := hF
  refine ⟨χ.reindex (fun n ↦
      if n = 0 then 1
      else if n % 2 = 0 then 0
      else 2 * (n / 2) + 3),
    fun | 0 => x | k + 1 => σ k,
    fun k ↦ by cases k <;> [exact hx; exact hσ _],
    fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  let η : ℕ → ZFSet.{u} := fun | 0 => x | _ => ρ 0
  have hη : ∀ i, η i ∈ M.carrier := fun i ↦ by cases i <;> [exact hx; exact hρ 0]
  have hχ' : F x (ρ 0) ↔ Realize M.carrier χ (interleave η σ) := hχ η hη
  refine hχ'.trans (iff_of_eq (congrArg (Realize M.carrier χ) (funext fun n ↦ ?_)))
  dsimp only [Function.comp_apply]
  by_cases h0 : n = 0
  · subst h0; simp [interleave]; rfl
  by_cases he : n % 2 = 0
  · simp only [h0, he, ↓reduceIte, interleave]
    have : n / 2 ≠ 0 := by omega
    rcases hq : n / 2 with _ | k <;> simp_all; rfl
  · simp only [h0, he, ↓reduceIte, interleave]
    have hm : (2 * (n / 2) + 3) % 2 = 1 := by omega
    have hd' : (2 * (n / 2) + 3) / 2 = n / 2 + 1 := by omega
    simp [hm, hd']

/-- Helper: `Forces R ψ p (E, check j, check x)` is definable in `(j, x, p)`. -/
private theorem definable3_forces_E_check {R : ForcingPoset M.carrier} (ψ : ZFFormula)
    {E : ZFSet.{u}} (hE : E ∈ M.carrier) :
    Definable3 M.carrier (fun j x p ↦
      Forces R ψ p (fun | 0 => E | 1 => check R.one j | _ => check R.one x)) := by
  have hck := definable2_check (M := M.carrier) R.one_mem
  have h1 := definable3_forces_E (R := R) ψ hE
  have h : Definable3 M.carrier (fun j x p ↦
      ∃ cj ∈ M.carrier, cj = check R.one j ∧
      ∃ cx ∈ M.carrier, cx = check R.one x ∧
      Forces R ψ p (fun | 0 => E | 1 => cj | _ => cx)) := by zfdef [hck, h1]
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, -, rfl, _, -, rfl, hf'⟩; exact hf'
  · intro hf'
    exact ⟨check R.one (ρ 0), check_mem R.one_mem (hρ 0), rfl,
      check R.one (ρ 1), check_mem R.one_mem (hρ 1), rfl, hf'⟩

/-- `horPool M.carrier j` has size at most `ℵ₁` under CH for `j ∈ κ`. -/
private theorem horPool_small {hP : PowerBase M} {j : ZFSet.{u}}
    (hj : j ∈ aleph2In M.carrier) :
    HasInjectionIn M.carrier (horPool M.carrier j) (aleph1In M.carrier) := by
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hjm := TransitiveModel.trans hκ hj
  have ha1 := aleph1In_mem (M := M.carrier)
  have hj_sz : HasInjectionIn M.carrier j (aleph1In M.carrier) :=
    hasInjectionIn_of_mem_cardSuccIn ha1 hj
  have hUr_sz : HasInjectionIn M.carrier
      (TreePoset.ctbl M.carrier (ZFSet.prod j (ZFSet.prod (aleph1In M.carrier)
        (aleph1In M.carrier)))) (aleph1In M.carrier) :=
    size_countable_subsets 0 hP.ch (prod_mem hjm (prod_mem ha1 ha1))
      (size_product 1 hjm (prod_mem ha1 ha1) hj_sz (size_product 1 ha1 ha1
        (hasInjectionIn_refl ha1) (hasInjectionIn_refl ha1)))
  have hodd_sz : HasInjectionIn M.carrier (oddSet j) (aleph1In M.carrier) := by
    have hod : Definable2 M.carrier (fun y α ↦ y = oddIdx α) :=
      (definable_oddIdx (V := M.carrier)).reindex (fun | 0 => 1 | 1 => 0 | _ => 0)
    exact hasInjectionIn_trans (oddSet_mem hjm) hjm ha1
      ⟨ZFSet.pairSep (fun y α ↦ y = oddIdx α) (oddSet j) j,
        pairSep_mem hod (oddSet_mem hjm) hjm,
        ⟨Filling.pairSep_subset, fun y hy ↦ by
          obtain ⟨α, hα, rfl⟩ := mem_oddSet.mp hy
          exact ⟨α, Filling.pair_mem_pairSep.mpr ⟨hy, hα, rfl⟩, fun β hβ ↦
            oddIdx_inj (isOrdinal_aleph2In.mem (isOrdinal_aleph2In.mem_trans
              (Filling.pair_mem_pairSep.mp hβ).2.1 hj))
              (isOrdinal_aleph2In.mem (isOrdinal_aleph2In.mem_trans hα hj))
              (Filling.pair_mem_pairSep.mp hβ).2.2.symm⟩⟩,
        fun _ _ _ _ _ _ h₁ h₂ ↦
          (Filling.pair_mem_pairSep.mp h₁).2.2.trans (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
      hj_sz
  have hUd_sz : HasInjectionIn M.carrier
      (TreePoset.ctbl M.carrier (ZFSet.prod (oddSet j) (aleph1In M.carrier)))
      (aleph1In M.carrier) :=
    size_countable_subsets 0 hP.ch (prod_mem (oddSet_mem hjm) ha1)
      (size_product 1 (oddSet_mem hjm) ha1 hodd_sz (hasInjectionIn_refl ha1))
  have hsing : horPool M.carrier j = {∅} ∪ ZFSet.prod
      (TreePoset.ctbl M.carrier (ZFSet.prod j (ZFSet.prod (aleph1In M.carrier)
        (aleph1In M.carrier))))
      (TreePoset.ctbl M.carrier (ZFSet.prod (oddSet j) (aleph1In M.carrier))) := by
    ext z; simp [horPool, ZFSet.mem_insert_iff, ZFSet.mem_union]
  rw [hsing]
  exact hasInjectionIn_union_of_card ha1 isCardinalIn_aleph1In omega_subset_aleph1In
    (singleton_mem (empty_mem _))
    (prod_mem (TreePoset.ctbl_mem (prod_mem hjm (prod_mem ha1 ha1)))
      (TreePoset.ctbl_mem (prod_mem (oddSet_mem hjm) ha1)))
    (hasInjectionIn_trans (singleton_mem (empty_mem _)) omega_mem ha1
      (isCountableIn_singleton (empty_mem _))
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
    (size_product 1 (TreePoset.ctbl_mem (prod_mem hjm (prod_mem ha1 ha1)))
      (TreePoset.ctbl_mem (prod_mem (oddSet_mem hjm) ha1)) hUr_sz hUd_sz)

/-- Any subset of `κ` of size at most `ℵ₁` is bounded strictly below `κ`. -/
private theorem bounded_below_aleph2 {S : ZFSet.{u}}
    (hSm : S ∈ M.carrier) (hSsub : S ⊆ aleph2In M.carrier)
    (hSsz : HasInjectionIn M.carrier S (aleph1In M.carrier)) :
    ∃ β ∈ aleph2In M.carrier, ∀ α ∈ S, α ∈ β := by
  let κ := aleph2In M.carrier
  rcases ZFSet.eq_empty_or_nonempty S with hempty | ⟨u, hu⟩
  · exact ⟨∅, isOrdinal_aleph2In.mem_trans ZFSet.omega_zero
        (isOrdinal_aleph2In.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In),
      fun α hα ↦ (ZFSet.notMem_empty α (hempty ▸ hα)).elim⟩
  · obtain ⟨h2reg, _⟩ := isRegularCardinalIn_cardSuccIn (M := M.carrier)
      aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
    obtain ⟨f, hfm, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hSm aleph1In_mem hu hSsz
    have hfk : (aleph1In M.carrier).IsFunc κ f :=
      ⟨fun z hz ↦ by
        obtain ⟨α, hα, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfs.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, hSsub hx⟩, hfs.1.2⟩
    obtain ⟨β, hβκ, hbd⟩ := h2reg.2.2 (aleph1In M.carrier) aleph1In_mem_aleph2In f hfm hfk
    refine ⟨β, hβκ, fun x hx ↦ ?_⟩
    obtain ⟨α, hα, hαx⟩ := hfs.2 x hx
    rw [← apply_eq_of_mem (isFunction_of_isFunc hfs.1) hαx]
    exact hbd α hα

/-- Uniform `ZFFormula`s deciding `x ∈ (horPoset j).P` and `z ∈ (horPoset j).le`. -/
private theorem exists_hor_entry_formulas {hP : PowerBase M} (sd : SourceData hP) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ ψP ψL : ZFFormula,
      (∀ {G : Set ZFSet.{u}} (hg : IsGeneric R G) {j x : ZFSet.{u}},
        j ∈ aleph2In M.carrier → x ∈ M.carrier → ∀ hjδ : j ∈ (sd.chainAt hg).δ,
          Realize (genericExtension M.carrier R.P G) ψP
            (fun | 0 => val G sd.E_name | 1 => j | _ => x) ↔
            x ∈ ((sd.chainAt hg).horPoset hjδ).P) ∧
      (∀ {G : Set ZFSet.{u}} (hg : IsGeneric R G) {j z : ZFSet.{u}},
        j ∈ aleph2In M.carrier → z ∈ M.carrier → ∀ hjδ : j ∈ (sd.chainAt hg).δ,
          Realize (genericExtension M.carrier R.P G) ψL
            (fun | 0 => val G sd.E_name | 1 => j | _ => z) ↔
            z ∈ ((sd.chainAt hg).horPoset hjδ).le) := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  let R := symPrep M.carrier κ hκ
  let dP : PureDelta0 fun η : ℕ → ZFSet.{u} ↦
      ∃ z ∈ η 0, ∃ u ∈ z, ∃ a ∈ u, ∃ v ∈ z, ∃ r ∈ v, z = ZFSet.pair a r ∧ a = η 1 ∧
        ∃ w ∈ r, ∃ P' ∈ w, ∃ w' ∈ r, ∃ q' ∈ w', r = ZFSet.pair P' q' ∧ η 2 ∈ P' :=
    (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 2 (PureDelta0.bex 0
      ((PureDelta0.isPair 2 0 4).and ((PureDelta0.eq 2 6).and
        (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 2 (PureDelta0.bex 0
          ((PureDelta0.isPair 2 0 4).and (PureDelta0.mem 11 2))))))))))))).of_iff
      fun _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨ψP, hψP⟩ := dP.toPureFormula
  let dL : PureDelta0 fun η : ℕ → ZFSet.{u} ↦
      ∃ z ∈ η 0, ∃ u ∈ z, ∃ a ∈ u, ∃ v ∈ z, ∃ r ∈ v, z = ZFSet.pair a r ∧ a = η 1 ∧
        ∃ w ∈ r, ∃ P' ∈ w, ∃ w' ∈ r, ∃ q' ∈ w', r = ZFSet.pair P' q' ∧
        ∃ t ∈ q', ∃ L' ∈ t, ∃ t' ∈ q', ∃ e' ∈ t', q' = ZFSet.pair L' e' ∧ η 2 ∈ L' :=
    (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 2 (PureDelta0.bex 0
      ((PureDelta0.isPair 2 0 4).and ((PureDelta0.eq 2 6).and
        (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 2 (PureDelta0.bex 0
          ((PureDelta0.isPair 2 0 4).and
            (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 2 (PureDelta0.bex 0
              ((PureDelta0.isPair 2 0 4).and (PureDelta0.mem 15 2))))))))))))))))))
      |>.of_iff fun _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨ψL, hψL⟩ := dL.toPureFormula
  have hE_lookup {G : Set ZFSet.{u}} (hg : IsGeneric R G) {j r : ZFSet.{u}} :
      ZFSet.pair j r ∈ val G sd.E_name ↔
        ∃ hjδ : j ∈ (sd.chainAt hg).δ, r = record ((sd.chainAt hg).horPoset hjδ) := by
    have hEeq := (sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.1.symm
    change ZFSet.pair j r ∈ val G sd.E_name ↔ _
    rw [hEeq]
    have hEt : (sd.chainAt hg).E_table = ZFSet.pairSep
        (fun i r' ↦ ∃ hi : i ∈ (sd.chainAt hg).δ, r' = record ((sd.chainAt hg).horPoset hi))
        (sd.chainAt hg).δ
        (ZFSet.range fun i : (sd.chainAt hg).δ ↦ record ((sd.chainAt hg).horPoset i.property)) :=
      rfl
    change ZFSet.pair j r ∈ (sd.chainAt hg).E_table ↔ _
    rw [hEt, Filling.pair_mem_pairSep]
    constructor
    · exact fun h ↦ h.2.2
    · rintro ⟨hjδ, hr⟩
      exact ⟨hjδ, ZFSet.mem_range.mpr ⟨⟨j, hjδ⟩, hr.symm⟩, hjδ, hr⟩
  refine ⟨ψP, ψL, fun {G} hg {j x} hj hx hjδ ↦ ?_, fun {G} hg {j z} hj hz hjδ ↦ ?_⟩
  · let W := (M.extend R hg).carrier
    let : TransitiveModel W := (M.extend R hg).model
    have hMW := subset_genericExtension R hg.one_mem
    have harg : ∀ i, (fun | 0 => val G sd.E_name | 1 => j | _ => x) i ∈ W := fun i ↦ by
      rcases i with _ | _ | i
      · exact ⟨sd.E_name, sd.E_mem, sd.E_isName, rfl⟩
      · exact hMW (TransitiveModel.trans hκ hj)
      · exact hMW hx
    change Realize W ψP (fun | 0 => val G sd.E_name | 1 => j | _ => x) ↔ _
    rw [hψP W trans _ harg]
    constructor
    · rintro ⟨_, hz, _, -, a, -, _, -, r, -, rfl, rfl, _, -, P', -, _, -, q', -, rfl, hxp⟩
      obtain ⟨_, he⟩ := (hE_lookup hg).mp hz
      exact (ZFSet.pair_inj.mp he).1 ▸ hxp
    · intro hxp
      let P' := ((sd.chainAt hg).horPoset hjδ).P
      let q' := ZFSet.pair ((sd.chainAt hg).horPoset hjδ).le ((sd.chainAt hg).horPoset hjδ).one
      let r := ZFSet.pair P' q'
      exact ⟨ZFSet.pair j r, (hE_lookup hg).mpr ⟨hjδ, rfl⟩,
        {j}, ZFSet.mem_insert _ _, j, ZFSet.mem_singleton.mpr rfl,
        {j, r}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        r, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, rfl,
        {P'}, ZFSet.mem_insert _ _, P', ZFSet.mem_singleton.mpr rfl,
        {P', q'}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        q', ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, hxp⟩
  · let W := (M.extend R hg).carrier
    let : TransitiveModel W := (M.extend R hg).model
    have hMW := subset_genericExtension R hg.one_mem
    have harg : ∀ i, (fun | 0 => val G sd.E_name | 1 => j | _ => z) i ∈ W := fun i ↦ by
      rcases i with _ | _ | i
      · exact ⟨sd.E_name, sd.E_mem, sd.E_isName, rfl⟩
      · exact hMW (TransitiveModel.trans hκ hj)
      · exact hMW hz
    change Realize W ψL (fun | 0 => val G sd.E_name | 1 => j | _ => z) ↔ _
    rw [hψL W trans _ harg]
    constructor
    · rintro ⟨_, hm, _, -, a, -, _, -, r, -, rfl, rfl, _, -, P', -, _, -, q', -, rfl,
        _, -, L', -, _, -, e', -, rfl, hzl⟩
      obtain ⟨_, he⟩ := (hE_lookup hg).mp hm
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).1 ▸ hzl
    · intro hzl
      let P' := ((sd.chainAt hg).horPoset hjδ).P
      let L' := ((sd.chainAt hg).horPoset hjδ).le
      let e' := ((sd.chainAt hg).horPoset hjδ).one
      let q' := ZFSet.pair L' e'
      let r := ZFSet.pair P' q'
      exact ⟨ZFSet.pair j r, (hE_lookup hg).mpr ⟨hjδ, rfl⟩,
        {j}, ZFSet.mem_insert _ _, j, ZFSet.mem_singleton.mpr rfl,
        {j, r}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        r, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, rfl,
        {P'}, ZFSet.mem_insert _ _, P', ZFSet.mem_singleton.mpr rfl,
        {P', q'}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        q', ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl,
        {L'}, ZFSet.mem_insert _ _, L', ZFSet.mem_singleton.mpr rfl,
        {L', e'}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        e', ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, hzl⟩

/-- Collect maximal deciding antichains over an `ℵ₁`-sized ground set into an `ℵ₁`-sized
support subset of `κ`. -/
private theorem exists_symSupport_bound_for {hP : PowerBase M}
    {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hFdef : Definable3 M.carrier F)
    {j Z : ZFSet.{u}} (hjm : j ∈ M.carrier) (hZm : Z ∈ M.carrier)
    (hZsz : HasInjectionIn M.carrier Z (aleph1In M.carrier)) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ S ∈ M.carrier, S ⊆ aleph2In M.carrier ∧
      HasInjectionIn M.carrier S (aleph1In M.carrier) ∧
      ∀ x ∈ Z, ∃ A ∈ antichainsIn M.carrier R,
        (∀ p ∈ R.P, ∃ q ∈ A, R.Compat p q) ∧
        (∀ p ∈ A, symSupport p ⊆ S ∧ (F j x p ∨ ∀ q ∈ R.P, R.Le q p → ¬ F j x q)) := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  let R := symPrep M.carrier κ hκ
  let RA (x A : ZFSet.{u}) : Prop :=
    A ∈ antichainsIn M.carrier R ∧ (∀ p ∈ R.P, ∃ q ∈ A, R.Compat p q) ∧
      ∀ p ∈ A, F j x p ∨ ∀ q ∈ R.P, R.Le q p → ¬ F j x q
  have hF2 : Definable2 M.carrier (fun x p ↦ F j x p) := definable2_fix0 hFdef hjm
  have hRA_def : Definable2 M.carrier RA := by
    have hAC := antichainsIn_mem R; have hRP := R.P_mem; have hRL := R.le_mem
    unfold RA ForcingPoset.Compat ForcingPoset.Le
    zfdef [hF2]
  obtain ⟨B, hBm, hBcov⟩ := collection_of_definable hRA_def hZm fun x hx ↦ by
    let Q := ZFSet.sep (fun p ↦ F j x p ∨ ∀ q ∈ R.P, R.Le q p → ¬ F j x q) R.P
    have hQm : Q ∈ M.carrier := by
      have hRP := R.P_mem; have hRL := R.le_mem
      have hF1 : Definable1 M.carrier (fun p ↦ F j x p) :=
        definable1_fix0 hF2 (TransitiveModel.trans hZm hx)
      exact sep_mem_of_definable (by unfold ForcingPoset.Le; zfdef [hF1]) R.P_mem
    obtain ⟨A, hAant, hAQ, hAmax⟩ := exists_max_antichain_in_subset R hQm ZFSet.sep_subset
    refine ⟨A, ((mem_antichainsIn R).mp hAant).1, hAant, fun p hp ↦ ?_,
      fun p hp ↦ (ZFSet.mem_sep.mp (hAQ hp)).2⟩
    by_cases h : ∃ q ∈ R.P, R.Le q p ∧ F j x q
    · obtain ⟨q, hqP, hqp, hfq⟩ := h
      obtain ⟨r, hrA, w, hwP, hwr, hwq⟩ := hAmax q (ZFSet.mem_sep.mpr ⟨hqP, .inl hfq⟩)
      exact ⟨r, hrA, w, hwP, hwr.trans hqp, hwq⟩
    · obtain ⟨r, hrA, w, hwP, hwr, hwp⟩ :=
        hAmax p (ZFSet.mem_sep.mpr ⟨hp, .inr fun q hq hqp hfq ↦ h ⟨q, hq, hqp, hfq⟩⟩)
      exact ⟨r, hrA, w, hwP, hwr, hwp⟩
  obtain ⟨Gfn, hGfnm, hGfunc, hGrel⟩ := exists_selector_of_definable hZm hBm hRA_def hBcov
  let UA := ZFSet.sUnion (ran Gfn)
  have hUAm := sUnion_mem (ran_mem hGfnm)
  have hUAsub : UA ⊆ R.P := fun p hp ↦ by
    obtain ⟨A, hA, hpA⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨x, hx⟩ := mem_ran.mp hA
    have hxZ := (ZFSet.pair_mem_prod.mp (hGfunc.1 hx)).1
    exact ((mem_antichainsIn R).mp (hGrel x hxZ).1).2.1
      ((apply_eq_of_mem (isFunction_of_isFunc hGfunc) hx).symm ▸ hpA)
  have hUAsz := hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In hZm hZsz hGfnm (isFunction_of_isFunc hGfunc)
    (dom_eq_of_isFunc hGfunc) fun x hx ↦ size_antichain_symPrep hP.ch hκ (hGrel x hx).1
  obtain ⟨hSm, hSsub, hSsz⟩ := symSupport_union_small hUAm hUAsub hUAsz
  refine ⟨_, hSm, hSsub, hSsz, fun x hx ↦ ⟨apply Gfn x, (hGrel x hx).1, (hGrel x hx).2.1,
    fun p hp ↦ ⟨fun α hα ↦ ZFSet.mem_sUnion.mpr ⟨symSupport p,
      ZFSet.mem_range.mpr ⟨⟨p, ZFSet.mem_sUnion.mpr ⟨apply Gfn x,
        mem_ran.mpr ⟨x, pair_apply_mem (isFunction_of_isFunc hGfunc)
          ((dom_eq_of_isFunc hGfunc).symm ▸ hx)⟩, hp⟩⟩, rfl⟩, hα⟩,
      (hGrel x hx).2.2 p hp⟩⟩⟩

/-- A generic filter meets every maximal antichain in `M`. -/
private theorem meets_max_antichain {R : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric R H) {A : ZFSet.{u}}
    (hA : A ∈ antichainsIn M.carrier R) (hmax : ∀ p ∈ R.P, ∃ q ∈ A, R.Compat p q) :
    ∃ p ∈ A, p ∈ H := by
  let D' := ZFSet.sep (fun r ↦ ∃ q ∈ A, R.Le r q) R.P
  have hD'm : D' ∈ M.carrier := by
    have hAm := ((mem_antichainsIn R).mp hA).1; have hRP := R.P_mem; have hRL := R.le_mem
    exact sep_mem_of_definable (by unfold ForcingPoset.Le; zfdef) R.P_mem
  obtain ⟨r, hrH, hrD'⟩ := hH.meets_dense D' hD'm fun r hr ↦ by
    obtain ⟨q, hq, w, hw, hwr, hwq⟩ := hmax r hr
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hq, hwq⟩, hwr⟩
  obtain ⟨-, q, hqA, hrq⟩ := ZFSet.mem_sep.mp hrD'
  exact ⟨q, hqA, hH.upward hrH (((mem_antichainsIn R).mp hA).2.1 hqA) hrq⟩

/-- Existence of a ground bounding function `f_bd : κ → κ` controlling `record (horPoset j)`
for every `j ∈ κ` simultaneously. -/
theorem exists_bound_fn {hP : PowerBase M} (sd : SourceData hP) :
    ∃ f_bd ∈ M.carrier, (aleph2In M.carrier).IsFunc (aleph2In M.carrier) f_bd ∧
      ∀ j ∈ aleph2In M.carrier,
        ∀ G G' (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
          (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G'),
          (∀ p ∈ (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem).P,
            symSupport p ⊆ apply f_bd j → (p ∈ G ↔ p ∈ G')) →
          ∀ hjδ : j ∈ (sd.chainAt hg).δ, ∀ hjδ' : j ∈ (sd.chainAt hg').δ,
            record ((sd.chainAt hg).horPoset hjδ) = record ((sd.chainAt hg').horPoset hjδ') := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  let R := symPrep M.carrier κ hκ
  obtain ⟨ψP, ψL, hψP_iff, hψL_iff⟩ := exists_hor_entry_formulas sd
  let FP (j x p : ZFSet.{u}) : Prop :=
    Forces R ψP p (fun | 0 => sd.E_name | 1 => check R.one j | _ => check R.one x)
  let FL (j z p : ZFSet.{u}) : Prop :=
    Forces R ψL p (fun | 0 => sd.E_name | 1 => check R.one j | _ => check R.one z)
  have hFP_def : Definable3 M.carrier FP := definable3_forces_E_check (R := R) ψP sd.E_mem
  have hFL_def : Definable3 M.carrier FL := definable3_forces_E_check (R := R) ψL sd.E_mem
  let Rbd (j β : ZFSet.{u}) : Prop :=
    β ∈ κ ∧
    (∀ x ∈ horPool M.carrier j, ∃ A ∈ antichainsIn M.carrier R,
      (∀ p ∈ R.P, ∃ q ∈ A, R.Compat p q) ∧
      (∀ p ∈ A, symSupport p ⊆ β ∧ (FP j x p ∨ ∀ q ∈ R.P, R.Le q p → ¬ FP j x q))) ∧
    (∀ z ∈ ZFSet.prod (horPool M.carrier j) (horPool M.carrier j),
      ∃ A ∈ antichainsIn M.carrier R,
        (∀ p ∈ R.P, ∃ q ∈ A, R.Compat p q) ∧
        (∀ p ∈ A, symSupport p ⊆ β ∧ (FL j z p ∨ ∀ q ∈ R.P, R.Le q p → ¬ FL j z q)))
  have hRbd_def : Definable2 M.carrier Rbd := by
    have hAC := antichainsIn_mem R; have hRP := R.P_mem; have hRL := R.le_mem
    have hsup := definable_symSupport_eq (M := M); have hpool := definable_horPool (M := M)
    have h : Definable2 M.carrier (fun j β ↦
        β ∈ κ ∧ ∃ U ∈ M.carrier, U = horPool M.carrier j ∧
        (∀ x ∈ U, ∃ A ∈ antichainsIn M.carrier R,
          (∀ p ∈ R.P, ∃ q ∈ A, ∃ w ∈ R.P, ZFSet.pair w p ∈ R.le ∧ ZFSet.pair w q ∈ R.le) ∧
          (∀ p ∈ A, (∃ s ∈ M.carrier, s = symSupport p ∧ s ⊆ β) ∧
            (FP j x p ∨ ∀ q ∈ R.P, ZFSet.pair q p ∈ R.le → ¬ FP j x q))) ∧
        (∀ z ∈ M.carrier, (∃ a ∈ U, ∃ b ∈ U, z = ZFSet.pair a b) →
          ∃ A ∈ antichainsIn M.carrier R,
            (∀ p ∈ R.P, ∃ q ∈ A, ∃ w ∈ R.P, ZFSet.pair w p ∈ R.le ∧ ZFSet.pair w q ∈ R.le) ∧
            (∀ p ∈ A, (∃ s ∈ M.carrier, s = symSupport p ∧ s ⊆ β) ∧
              (FL j z p ∨ ∀ q ∈ R.P, ZFSet.pair q p ∈ R.le → ¬ FL j z q)))) := by
      zfdef [hpool, hsup, hFP_def, hFL_def]
    refine h.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ ?_
    have hUm := horPool_mem (hρ 0)
    constructor
    · rintro ⟨_, -, rfl, h1, h2⟩
      refine ⟨fun x hx ↦ ?_, fun z hz ↦ ?_⟩
      · obtain ⟨A, hA, hmax, hdec⟩ := h1 x hx
        exact ⟨A, hA, hmax, fun p hp ↦
          let ⟨⟨_, _, rfl, hs⟩, hd⟩ := hdec p hp; ⟨hs, hd⟩⟩
      · obtain ⟨A, hA, hmax, hdec⟩ := h2 z (TransitiveModel.trans (prod_mem hUm hUm) hz)
          (ZFSet.mem_prod.mp hz)
        exact ⟨A, hA, hmax, fun p hp ↦
          let ⟨⟨_, _, rfl, hs⟩, hd⟩ := hdec p hp; ⟨hs, hd⟩⟩
    · rintro ⟨h1, h2⟩
      refine ⟨horPool M.carrier (ρ 0), hUm, rfl, fun x hx ↦ ?_, fun z _ hz ↦ ?_⟩
      · obtain ⟨A, hA, hmax, hdec⟩ := h1 x hx
        exact ⟨A, hA, hmax, fun p hp ↦
          let ⟨hs, hd⟩ := hdec p hp
          ⟨⟨symSupport p, symSupport_mem (TransitiveModel.trans hRP
            (((mem_antichainsIn R).mp hA).2.1 hp)), rfl, hs⟩, hd⟩⟩
      · obtain ⟨A, hA, hmax, hdec⟩ := h2 z (ZFSet.mem_prod.mpr hz)
        exact ⟨A, hA, hmax, fun p hp ↦
          let ⟨hs, hd⟩ := hdec p hp
          ⟨⟨symSupport p, symSupport_mem (TransitiveModel.trans hRP
            (((mem_antichainsIn R).mp hA).2.1 hp)), rfl, hs⟩, hd⟩⟩
  have hRbd_ex (j : ZFSet.{u}) (hj : j ∈ κ) : ∃ β ∈ M.carrier, Rbd j β := by
    have hjm := TransitiveModel.trans hκ hj
    have hUm := horPool_mem hjm
    have hUsz := horPool_small (hP := hP) hj
    obtain ⟨SP, hSPm, hSPsub, hSPsz, hSP⟩ :=
      exists_symSupport_bound_for (hP := hP) hFP_def hjm hUm hUsz
    obtain ⟨SL, hSLm, hSLsub, hSLsz, hSL⟩ :=
      exists_symSupport_bound_for (hP := hP) hFL_def hjm (prod_mem hUm hUm)
        (size_product 1 hUm hUm hUsz hUsz)
    have hSsub : SP ∪ SL ⊆ κ := fun α hα ↦
      (ZFSet.mem_union.mp hα).elim (fun h ↦ hSPsub h) (fun h ↦ hSLsub h)
    have hSsz := hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hSPm hSLm hSPsz hSLsz
    obtain ⟨β, hβ, hSβ⟩ := bounded_below_aleph2 (union_mem hSPm hSLm) hSsub hSsz
    refine ⟨β, TransitiveModel.trans hκ hβ, hβ, fun x hx ↦ ?_, fun z hz ↦ ?_⟩
    · obtain ⟨A, hA, hmax, hdec⟩ := hSP x hx
      exact ⟨A, hA, hmax, fun p hp ↦
        ⟨fun α hα ↦ hSβ α (ZFSet.mem_union.mpr (.inl ((hdec p hp).1 hα))), (hdec p hp).2⟩⟩
    · obtain ⟨A, hA, hmax, hdec⟩ := hSL z hz
      exact ⟨A, hA, hmax, fun p hp ↦
        ⟨fun α hα ↦ hSβ α (ZFSet.mem_union.mpr (.inr ((hdec p hp).1 hα))), (hdec p hp).2⟩⟩
  obtain ⟨B, hBm, hBcov⟩ := collection_of_definable hRbd_def hκ hRbd_ex
  obtain ⟨f_bd, hfm, hffunc, hfrel⟩ := exists_selector_of_definable hκ hBm hRbd_def hBcov
  have hf_k : κ.IsFunc κ f_bd := ⟨fun z hz ↦ by
    obtain ⟨j, hj, β, _, rfl⟩ := ZFSet.mem_prod.mp (hffunc.1 hz)
    have hβ := (hfrel j hj).1
    rw [apply_eq_of_mem (isFunction_of_isFunc hffunc) hz] at hβ
    exact ZFSet.pair_mem_prod.mpr ⟨hj, hβ⟩, hffunc.2⟩
  refine ⟨f_bd, hfm, hf_k, fun j hj G G' hg hg' hagree hjδ hjδ' ↦ ?_⟩
  have hdec := hfrel j hj
  have harg_m {x : ZFSet.{u}} (hx : x ∈ M.carrier) :
      ∀ i, (fun | 0 => sd.E_name | 1 => check R.one j | _ => check R.one x) i ∈ M.carrier :=
    fun i ↦ by rcases i with _ | _ | i <;>
      [exact sd.E_mem; exact check_mem R.one_mem (TransitiveModel.trans hκ hj);
       exact check_mem R.one_mem hx]
  have harg_n {x : ZFSet.{u}} :
      ∀ i, IsName R.P ((fun | 0 => sd.E_name | 1 => check R.one j | _ => check R.one x) i) :=
    fun i ↦ by rcases i with _ | _ | i <;>
      [exact sd.E_isName; exact isName_check R.one_mem_P _; exact isName_check R.one_mem_P _]
  have hPeq : ((sd.chainAt hg).horPoset hjδ).P = ((sd.chainAt hg').horPoset hjδ').P := by
    ext x
    by_cases hx : x ∈ horPool M.carrier j
    · obtain ⟨A, hA, hmax, hAdec⟩ := hdec.2.1 x hx
      obtain ⟨p, hpA, hpG⟩ := meets_max_antichain hg hA hmax
      have hpG' := (hagree p (((mem_antichainsIn R).mp hA).2.1 hpA) (hAdec p hpA).1).mp hpG
      have hxm := TransitiveModel.trans (horPool_mem (TransitiveModel.trans hκ hj)) hx
      have htr {H : Set ZFSet.{u}} (hH : IsGeneric R H) (hpH : p ∈ H)
          (hjδH : j ∈ (sd.chainAt hH).δ) :
          x ∈ ((sd.chainAt hH).horPoset hjδH).P ↔ FP j x p := by
        rw [← hψP_iff hH hj hxm hjδH]
        have hcomp : val H ∘ (fun | 0 => sd.E_name | 1 => check R.one j | _ => check R.one x) =
            (fun | 0 => val H sd.E_name | 1 => j | _ => x) := funext fun i ↦ by
          rcases i with _ | _ | i <;>
            [rfl; exact val_check hH.one_mem j; exact val_check hH.one_mem x]
        change Realize (genericExtension M.carrier R.P H) ψP
          (fun | 0 => val H sd.E_name | 1 => j | _ => x) ↔ _
        rw [← hcomp, truth_lemma hH ψP (harg_m hxm) harg_n]
        exact ⟨fun ⟨q, hqH, hfq⟩ ↦ (hAdec p hpA).2.elim id fun hnp ↦ by
          obtain ⟨w, hwH, hwp, hwq⟩ := hH.directed hpH hqH
          exact (hnp w (hH.subset hwH) hwp (hfq.mono hwq)).elim, fun hfp ↦ ⟨p, hpH, hfp⟩⟩
      exact (htr hg hpG hjδ).trans (htr hg' hpG' hjδ').symm
    · exact ⟨fun h ↦ (hx (horPoset_subset_horPool sd hg hj hjδ h)).elim,
        fun h ↦ (hx (horPoset_subset_horPool sd hg' hj hjδ' h)).elim⟩
  have hLeq : ((sd.chainAt hg).horPoset hjδ).le = ((sd.chainAt hg').horPoset hjδ').le := by
    ext z
    by_cases hz : z ∈ ZFSet.prod (horPool M.carrier j) (horPool M.carrier j)
    · obtain ⟨A, hA, hmax, hAdec⟩ := hdec.2.2 z hz
      obtain ⟨p, hpA, hpG⟩ := meets_max_antichain hg hA hmax
      have hpG' := (hagree p (((mem_antichainsIn R).mp hA).2.1 hpA) (hAdec p hpA).1).mp hpG
      have hzm := TransitiveModel.trans
        (prod_mem (horPool_mem (TransitiveModel.trans hκ hj))
          (horPool_mem (TransitiveModel.trans hκ hj))) hz
      have htr {H : Set ZFSet.{u}} (hH : IsGeneric R H) (hpH : p ∈ H)
          (hjδH : j ∈ (sd.chainAt hH).δ) :
          z ∈ ((sd.chainAt hH).horPoset hjδH).le ↔ FL j z p := by
        rw [← hψL_iff hH hj hzm hjδH]
        have hcomp : val H ∘ (fun | 0 => sd.E_name | 1 => check R.one j | _ => check R.one z) =
            (fun | 0 => val H sd.E_name | 1 => j | _ => z) := funext fun i ↦ by
          rcases i with _ | _ | i <;>
            [rfl; exact val_check hH.one_mem j; exact val_check hH.one_mem z]
        change Realize (genericExtension M.carrier R.P H) ψL
          (fun | 0 => val H sd.E_name | 1 => j | _ => z) ↔ _
        rw [← hcomp, truth_lemma hH ψL (harg_m hzm) harg_n]
        exact ⟨fun ⟨q, hqH, hfq⟩ ↦ (hAdec p hpA).2.elim id fun hnp ↦ by
          obtain ⟨w, hwH, hwp, hwq⟩ := hH.directed hpH hqH
          exact (hnp w (hH.subset hwH) hwp (hfq.mono hwq)).elim, fun hfp ↦ ⟨p, hpH, hfp⟩⟩
      exact (htr hg hpG hjδ).trans (htr hg' hpG' hjδ').symm
    · refine ⟨fun h ↦ (hz ?_).elim, fun h ↦ (hz ?_).elim⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ :=
          ZFSet.mem_prod.mp (((sd.chainAt hg).horPoset hjδ).le_subset h)
        exact ZFSet.pair_mem_prod.mpr
          ⟨horPoset_subset_horPool sd hg hj hjδ ha, horPoset_subset_horPool sd hg hj hjδ hb⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ :=
          ZFSet.mem_prod.mp (((sd.chainAt hg').horPoset hjδ').le_subset h)
        exact ZFSet.pair_mem_prod.mpr
          ⟨horPoset_subset_horPool sd hg' hj hjδ' ha,
           horPoset_subset_horPool sd hg' hj hjδ' hb⟩
  change ZFSet.pair ((sd.chainAt hg).horPoset hjδ).P
      (ZFSet.pair ((sd.chainAt hg).horPoset hjδ).le ((sd.chainAt hg).horPoset hjδ).one) =
    ZFSet.pair ((sd.chainAt hg').horPoset hjδ').P
      (ZFSet.pair ((sd.chainAt hg').horPoset hjδ').le ((sd.chainAt hg').horPoset hjδ').one)
  rw [hPeq, hLeq, (sd.chainAt hg).hor_top hjδ, (sd.chainAt hg').hor_top hjδ']

/-! ### Continuity at long limits and `SourceData.symmetry` -/

/-- Equality of horizontal records at all `j ∈ a` implies equality at a long limit `a`. -/
theorem hor_record_limit_eq {hP : PowerBase M} (sd : SourceData hP)
    {G G' : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (hg' : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G')
    {a : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier) (hl : Limit a) (hns : ¬ Short M.carrier a)
    (hprev : ∀ j, j ∈ a →
      ∀ hjδ : j ∈ (sd.chainAt hg).δ, ∀ hjδ' : j ∈ (sd.chainAt hg').δ,
        record ((sd.chainAt hg).horPoset hjδ) = record ((sd.chainAt hg').horPoset hjδ')) :
    ∀ haδ : a ∈ (sd.chainAt hg).δ, ∀ haδ' : a ∈ (sd.chainAt hg').δ,
      record ((sd.chainAt hg).horPoset haδ) = record ((sd.chainAt hg').horPoset haδ') := by
  intro haδ haδ'
  have h1 := countablyClosed_aleph1In_eq M _ (symPrep_closed aleph2In_mem) hg
  have hns' : ¬ Short (M.extend _ hg).carrier a := fun ⟨D, hDm, hDs, hDc, heq⟩ ↦ by
    have hD_M : D ∈ M.carrier := symPrep_noNew aleph2In_mem G hg a
      (TransitiveModel.trans aleph2In_mem ha) D hDm hDs hDc
    have hD_c : IsCountableIn M.carrier D :=
      (old_countable (symPrep_closed aleph2In_mem) hg
        (TransitiveModel.trans aleph2In_mem ha) hDm hDs hDc).2
    exact hns ⟨D, hD_M, hDs, hD_c, heq⟩
  have hns'' : ¬ Short (M.extend _ hg').carrier a := fun ⟨D, hDm, hDs, hDc, heq⟩ ↦ by
    have hD_M : D ∈ M.carrier := symPrep_noNew aleph2In_mem G' hg' a
      (TransitiveModel.trans aleph2In_mem ha) D hDm hDs hDc
    have hD_c : IsCountableIn M.carrier D :=
      (old_countable (symPrep_closed aleph2In_mem) hg'
        (TransitiveModel.trans aleph2In_mem ha) hDm hDs hDc).2
    exact hns ⟨D, hD_M, hDs, hD_c, heq⟩
  have hP_sub {H : Set ZFSet.{u}} (hH : IsGeneric _ H) {j : ZFSet.{u}} (hj : j ∈ a)
      (hjδ : j ∈ (sd.chainAt hH).δ) (haδH : a ∈ (sd.chainAt hH).δ) :
      ((sd.chainAt hH).horPoset hjδ).P ⊆ ((sd.chainAt hH).horPoset haδH).P :=
    ((sd.chainAt hH).hor_cut hjδ haδH ((isOrdinal_aleph2In.mem ha).isTransitive j hj)).sub
  have hle_iff {H : Set ZFSet.{u}} (hH : IsGeneric _ H) {j : ZFSet.{u}} (hj : j ∈ a)
      (hjδ : j ∈ (sd.chainAt hH).δ) (haδH : a ∈ (sd.chainAt hH).δ)
      {x y : ZFSet.{u}} (hx : x ∈ ((sd.chainAt hH).horPoset hjδ).P)
      (hy : y ∈ ((sd.chainAt hH).horPoset hjδ).P) :
      ((sd.chainAt hH).horPoset haδH).Le x y ↔ ((sd.chainAt hH).horPoset hjδ).Le x y :=
    ((sd.chainAt hH).hor_cut hjδ haδH ((isOrdinal_aleph2In.mem ha).isTransitive j hj)).le hx hy
  have hPeq : ((sd.chainAt hg).horPoset haδ).P = ((sd.chainAt hg').horPoset haδ').P := by
    ext x; constructor
    · intro hx
      obtain ⟨j, hj, hxj⟩ := (sd.chainAt hg).continuous a haδ hl hns' x hx
      have hjδ : j ∈ (sd.chainAt hg).δ := (sd.chainAt hg).δ_ord.mem_trans hj haδ
      have hjδ' : j ∈ (sd.chainAt hg').δ := (sd.chainAt hg').δ_ord.mem_trans hj haδ'
      have he := (ZFSet.pair_inj.mp (hprev j hj hjδ hjδ')).1
      exact hP_sub hg' hj hjδ' haδ' (he ▸ hxj)
    · intro hx
      obtain ⟨j, hj, hxj⟩ := (sd.chainAt hg').continuous a haδ' hl hns'' x hx
      have hjδ : j ∈ (sd.chainAt hg).δ := (sd.chainAt hg).δ_ord.mem_trans hj haδ
      have hjδ' : j ∈ (sd.chainAt hg').δ := (sd.chainAt hg').δ_ord.mem_trans hj haδ'
      have he := (ZFSet.pair_inj.mp (hprev j hj hjδ hjδ')).1
      exact hP_sub hg hj hjδ haδ (he.symm ▸ hxj)
  have hLeq : ((sd.chainAt hg).horPoset haδ).le = ((sd.chainAt hg').horPoset haδ').le := by
    ext z; constructor
    · intro hz
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (((sd.chainAt hg).horPoset haδ).le_subset hz)
      obtain ⟨j₁, hj₁, hx₁⟩ := (sd.chainAt hg).continuous a haδ hl hns' x hx
      obtain ⟨j₂, hj₂, hy₂⟩ := (sd.chainAt hg).continuous a haδ hl hns' y hy
      have ha_ord : a.IsOrdinal := isOrdinal_aleph2In.mem ha
      have hj : j₁ ∪ j₂ ∈ a := by
        rcases (ha_ord.mem hj₁).mem_trichotomous (ha_ord.mem hj₂) with h | he | h
        · have : j₁ ∪ j₂ = j₂ := ZFSet.ext fun w ↦ by
            rw [ZFSet.mem_union]
            exact ⟨fun hw ↦ hw.elim (fun h1 ↦ (ha_ord.mem hj₂).isTransitive _ h h1) id, .inr⟩
          rwa [this]
        · have : j₁ ∪ j₂ = j₁ := ZFSet.ext fun w ↦ by
            rw [ZFSet.mem_union, ← he]; exact ⟨fun hw ↦ hw.elim id id, .inl⟩
          rwa [this]
        · have : j₁ ∪ j₂ = j₁ := ZFSet.ext fun w ↦ by
            rw [ZFSet.mem_union]
            exact ⟨fun hw ↦ hw.elim id (fun h2 ↦ (ha_ord.mem hj₁).isTransitive _ h h2), .inl⟩
          rwa [this]
      have hjδ : j₁ ∪ j₂ ∈ (sd.chainAt hg).δ := (sd.chainAt hg).δ_ord.mem_trans hj haδ
      have hjδ' : j₁ ∪ j₂ ∈ (sd.chainAt hg').δ := (sd.chainAt hg').δ_ord.mem_trans hj haδ'
      have hj₁δ := (sd.chainAt hg).δ_ord.mem_trans hj₁ haδ
      have hj₂δ := (sd.chainAt hg).δ_ord.mem_trans hj₂ haδ
      have hxj' : x ∈ ((sd.chainAt hg).horPoset hjδ).P :=
        ((sd.chainAt hg).hor_cut hj₁δ hjδ (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))).sub hx₁
      have hyj' : y ∈ ((sd.chainAt hg).horPoset hjδ).P :=
        ((sd.chainAt hg).hor_cut hj₂δ hjδ (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))).sub hy₂
      have hle_j : ((sd.chainAt hg).horPoset hjδ).Le x y :=
        (hle_iff hg hj hjδ haδ hxj' hyj').mp hz
      have hrec := hprev (j₁ ∪ j₂) hj hjδ hjδ'
      have heP := (ZFSet.pair_inj.mp hrec).1
      have heL := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hrec).2).1
      have hle_j' : ((sd.chainAt hg').horPoset hjδ').Le x y := by
        change ZFSet.pair x y ∈ ((sd.chainAt hg').horPoset hjδ').le
        rwa [← heL]
      exact (hle_iff hg' hj hjδ' haδ' (heP ▸ hxj') (heP ▸ hyj')).mpr hle_j'
    · intro hz
      obtain ⟨x, hx, y, hy, rfl⟩ :=
        ZFSet.mem_prod.mp (((sd.chainAt hg').horPoset haδ').le_subset hz)
      obtain ⟨j₁, hj₁, hx₁⟩ := (sd.chainAt hg').continuous a haδ' hl hns'' x hx
      obtain ⟨j₂, hj₂, hy₂⟩ := (sd.chainAt hg').continuous a haδ' hl hns'' y hy
      have ha_ord : a.IsOrdinal := isOrdinal_aleph2In.mem ha
      have hj : j₁ ∪ j₂ ∈ a := by
        rcases (ha_ord.mem hj₁).mem_trichotomous (ha_ord.mem hj₂) with h | he | h
        · have : j₁ ∪ j₂ = j₂ := ZFSet.ext fun w ↦ by
            rw [ZFSet.mem_union]
            exact ⟨fun hw ↦ hw.elim (fun h1 ↦ (ha_ord.mem hj₂).isTransitive _ h h1) id, .inr⟩
          rwa [this]
        · have : j₁ ∪ j₂ = j₁ := ZFSet.ext fun w ↦ by
            rw [ZFSet.mem_union, ← he]; exact ⟨fun hw ↦ hw.elim id id, .inl⟩
          rwa [this]
        · have : j₁ ∪ j₂ = j₁ := ZFSet.ext fun w ↦ by
            rw [ZFSet.mem_union]
            exact ⟨fun hw ↦ hw.elim id (fun h2 ↦ (ha_ord.mem hj₁).isTransitive _ h h2), .inl⟩
          rwa [this]
      have hjδ : j₁ ∪ j₂ ∈ (sd.chainAt hg).δ := (sd.chainAt hg).δ_ord.mem_trans hj haδ
      have hjδ' : j₁ ∪ j₂ ∈ (sd.chainAt hg').δ := (sd.chainAt hg').δ_ord.mem_trans hj haδ'
      have hj₁δ' := (sd.chainAt hg').δ_ord.mem_trans hj₁ haδ'
      have hj₂δ' := (sd.chainAt hg').δ_ord.mem_trans hj₂ haδ'
      have hxj' : x ∈ ((sd.chainAt hg').horPoset hjδ').P :=
        ((sd.chainAt hg').hor_cut hj₁δ' hjδ' (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))).sub hx₁
      have hyj' : y ∈ ((sd.chainAt hg').horPoset hjδ').P :=
        ((sd.chainAt hg').hor_cut hj₂δ' hjδ' (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))).sub hy₂
      have hle_j' : ((sd.chainAt hg').horPoset hjδ').Le x y :=
        (hle_iff hg' hj hjδ' haδ' hxj' hyj').mp hz
      have hrec := hprev (j₁ ∪ j₂) hj hjδ hjδ'
      have heP := (ZFSet.pair_inj.mp hrec).1
      have heL := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hrec).2).1
      have hle_j : ((sd.chainAt hg).horPoset hjδ).Le x y := by
        change ZFSet.pair x y ∈ ((sd.chainAt hg).horPoset hjδ).le
        rwa [heL]
      exact (hle_iff hg hj hjδ haδ (heP.symm ▸ hxj') (heP.symm ▸ hyj')).mpr hle_j
  change ZFSet.pair ((sd.chainAt hg).horPoset haδ).P
      (ZFSet.pair ((sd.chainAt hg).horPoset haδ).le ((sd.chainAt hg).horPoset haδ).one) =
    ZFSet.pair ((sd.chainAt hg').horPoset haδ').P
      (ZFSet.pair ((sd.chainAt hg').horPoset haδ').le ((sd.chainAt hg').horPoset haδ').one)
  rw [hPeq, hLeq, (sd.chainAt hg).hor_top haδ, (sd.chainAt hg').hor_top haδ']

/-- Construct the support map `t ↦ Bij.img (Bij.inv d.tok) (dom t)` inside `M[G]`. -/
private theorem exists_tok_support_fn {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {a : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier) (hlim : Limit a) :
    let d := sd.chainAt hg
    let haδ : a ∈ d.δ := sd.toSource.index hg ha
    let T := d.patPoset haδ
    ∃ F ∈ (M.extend _ hg).carrier,
      (∀ {t : ZFSet.{u}}, t ∈ T.P → apply F t = Bij.img (Bij.inv d.tok) (dom t)) ∧
      ∀ t ∈ T.P, apply F t ⊆ aleph2In M.carrier \ a ∧
        IsCountableIn (M.extend _ hg).carrier (apply F t) := by
  let κ := aleph2In M.carrier
  let N := M.extend _ hg
  let : TransitiveModel N.carrier := N.model
  let d := sd.chainAt hg
  have hdκ : d.κ = κ := (sd.chain hg).choose_spec.1
  have haδ : a ∈ d.δ := sd.toSource.index hg ha
  let T := d.patPoset haδ
  have hinv_bij : Bij N.carrier d.tokSet d.κ (Bij.inv d.tok) := d.tok_bij.symm
  have hF_def : Definable2 N.carrier (fun t s ↦ s = Bij.img (Bij.inv d.tok) (dom t)) := by
    have hinv := hinv_bij.mem
    have h : Definable2 N.carrier (fun t s ↦ ∀ α ∈ N.carrier, α ∈ s ↔
        ∃ y ∈ dom t, ZFSet.pair y α ∈ Bij.inv d.tok) := by zfdef
    refine h.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = Bij.img (Bij.inv d.tok) (dom (ρ 0))
    constructor
    · intro hiff; ext α; by_cases hα : α ∈ N.carrier
      · rw [hiff α hα, hinv_bij.mem_img]
      · exact ⟨fun h' ↦ (hα (TransitiveModel.trans (hρ 1) h')).elim,
          fun h' ↦ (hα (TransitiveModel.trans
            (Bij.img_mem hinv (dom_mem (hρ 0))) h')).elim⟩
    · intro he α _; rw [he, hinv_bij.mem_img]
  obtain ⟨FR, hFRm, hFRiff⟩ := replacement_of_definable hF_def T.P_mem fun t ht ↦
    ⟨Bij.img (Bij.inv d.tok) (dom t),
      ⟨Bij.img_mem hinv_bij.mem (dom_mem (TransitiveModel.trans T.P_mem ht)), rfl⟩,
      fun _ h ↦ h.2⟩
  let F := ZFSet.pairSep (fun t s ↦ s = Bij.img (Bij.inv d.tok) (dom t)) T.P FR
  have hFm : F ∈ N.carrier := pairSep_mem hF_def T.P_mem hFRm
  have hFapp {t : ZFSet.{u}} (ht : t ∈ T.P) : apply F t = Bij.img (Bij.inv d.tok) (dom t) :=
    apply_eq_of_mem
      ⟨fun z hz ↦ by obtain ⟨a, -, b, -, he, -⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨a, b, he⟩,
       fun _ _ _ h₁ h₂ ↦ (Filling.pair_mem_pairSep.mp h₁).2.2.trans
         (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
      (Filling.pair_mem_pairSep.mpr
        ⟨ht, (hFRiff _).mpr ⟨Bij.img_mem hinv_bij.mem
          (dom_mem (TransitiveModel.trans T.P_mem ht)), t, ht, rfl⟩, rfl⟩)
  refine ⟨F, hFm, @hFapp, fun t ht ↦ ?_⟩
  rw [hFapp ht]
  have h1_dom : dom t ⊆ Bij.img d.tok (tailSet d.κ a) := (System.mem_poset.mp ht).2
  refine ⟨fun α hα ↦ ?_, ?_⟩
  · obtain ⟨y, hy, hyα⟩ := hinv_bij.mem_img.mp hα
    obtain ⟨β, hβ, hβα⟩ := d.tok_bij.mem_img.mp (h1_dom hy)
    have hβκ : β ∈ d.κ := (ZFSet.mem_sdiff.mp hβ).1
    have hακ : α ∈ d.κ :=
      (ZFSet.pair_mem_prod.mp (d.tok_bij.inj.1.1 (d.tok_bij.mem_inv.mp hyα))).1
    have hyS : y ∈ d.tokSet :=
      (ZFSet.pair_mem_prod.mp (d.tok_bij.inj.1.1 hβα)).2
    have hαβ : β = α :=
      d.tok_bij.inj.2 β hβκ α hακ y hyS hβα (d.tok_bij.mem_inv.mp hyα)
    have hβt := ZFSet.mem_sdiff.mp (hαβ ▸ hβ)
    have ha_lim : IsLimitOrdinal a :=
      ⟨isOrdinal_aleph2In.mem ha,
        fun he ↦ ZFSet.notMem_empty _ (he ▸ hlim.1),
        fun β hβ ↦ hlim.succ (isOrdinal_aleph2In.mem ha) hβ⟩
    refine ZFSet.mem_sdiff.mpr ⟨by rw [hdκ] at hβt; exact hβt.1, fun hαa ↦ hβt.2 ?_⟩
    rw [usedSet_limit ha_lim]; exact hαa
  · have htcnt : IsCountableIn N.carrier (dom t) :=
      ((mem_assignments d.tokSys.coords).mp (d.tokSys.mem_patterns.mp
        (System.mem_poset.mp ht).1).1).2.2.2
    exact SouslinPair.countable_of_relation (Bij.img_mem hinv_bij.mem
        (dom_mem (TransitiveModel.trans T.P_mem ht)))
      (dom_mem (TransitiveModel.trans T.P_mem ht)) htcnt
      (R := fun α y ↦ ZFSet.pair y α ∈ Bij.inv d.tok)
      (by have := hinv_bij.mem; zfdef)
      (fun α hα ↦ let ⟨y, hy, hyα⟩ := hinv_bij.mem_img.mp hα; ⟨y, hy, hyα⟩)
      (fun α₁ _ α₂ _ y _ h₁ h₂ ↦ (isFunction_of_isFunc hinv_bij.inj.1).2 y α₁ α₂ h₁ h₂)

/-- Strong form of `SourceData.symmetry` also exposing that the support bound `f` is a
function `ω₂^M → ω₂^M`. -/
theorem SourceData.symmetry_with_func {hP : PowerBase M} (sd : SourceData hP) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ f ∈ M.carrier, (aleph2In M.carrier).IsFunc (aleph2In M.carrier) f ∧
      ∃ D ∈ M.carrier, (∀ p ∈ R.P, apply D p ⊆ aleph2In M.carrier ∧
        HasInjectionIn M.carrier (apply D p) (aleph1In M.carrier)) ∧
      ∀ G, ∀ hg : IsGeneric R G, ∀ a, ∀ ha : a ∈ aleph2In M.carrier,
        (∀ j ∈ a, apply f j ∈ a) → Limit a → ¬Short M.carrier a →
        ∃ F ∈ (M.extend R hg).carrier,
          (∀ t ∈ ((sd.toSource.layout hg).pat (sd.toSource.index hg ha)).P,
            apply F t ⊆ aleph2In M.carrier \ a ∧
            IsCountableIn (M.extend R hg).carrier (apply F t)) ∧
          ∀ C ∈ M.carrier, C ⊆ aleph2In M.carrier \ a →
            HasInjectionIn M.carrier C (aleph1In M.carrier) →
            ∃ G', ∃ hg' : IsGeneric R G',
              (∀ p ∈ R.P, apply D p ⊆ a → (p ∈ G ↔ p ∈ G')) ∧
              sd.toSource.Same hg hg' a ∧ sd.toSource.Discrete hg hg' ha F C := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hκ_lim : IsLimitOrdinal κ := isLimitOrdinal_aleph2In
  let R := symPrep M.carrier κ hκ
  obtain ⟨f_bd, hfm, hf_func, hf_dec⟩ := exists_bound_fn sd
  have hsup_def := definable_symSupport_eq (M := M)
  obtain ⟨DR, hDRm, hDRiff⟩ := replacement_of_definable hsup_def R.P_mem fun p hp ↦
    ⟨symSupport p, ⟨symSupport_mem (TransitiveModel.trans R.P_mem hp), rfl⟩, fun _ h ↦ h.2⟩
  let D := ZFSet.pairSep (fun p s ↦ s = symSupport p) R.P DR
  have hDm : D ∈ M.carrier := pairSep_mem hsup_def R.P_mem hDRm
  have hDapp {p : ZFSet.{u}} (hp : p ∈ R.P) : apply D p = symSupport p :=
    apply_eq_of_mem
      ⟨fun z hz ↦ by obtain ⟨a, -, b, -, he, -⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨a, b, he⟩,
       fun _ _ _ h₁ h₂ ↦ (Filling.pair_mem_pairSep.mp h₁).2.2.trans
         (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
      (Filling.pair_mem_pairSep.mpr
        ⟨hp, (hDRiff _).mpr ⟨symSupport_mem (TransitiveModel.trans R.P_mem hp), p, hp, rfl⟩, rfl⟩)
  refine ⟨f_bd, hfm, hf_func, D, hDm, fun p hp ↦ ?_, fun G hg a ha hclosed hlim hns ↦ ?_⟩
  · rw [hDapp hp]
    refine ⟨(symSupport_spec hp).1, hasInjectionIn_trans
      (symSupport_mem (TransitiveModel.trans R.P_mem hp)) omega_mem aleph1In_mem
      (symSupport_spec hp).2 (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)⟩
  · let d := sd.chainAt hg
    have hd_spec := (sd.chain hg).choose_spec
    have hdκ : d.κ = κ := hd_spec.1
    have hdtok : d.tok = tokGraph M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) :=
      hd_spec.2.2.2.2.2.2.2.1
    have hdtokSet : d.tokSet = tokSetOf M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G) :=
      hd_spec.2.2.2.2.2.2.2.2.1
    have haδ : a ∈ d.δ := sd.toSource.index hg ha
    obtain ⟨F, hFm, hFapp, hFbound⟩ := exists_tok_support_fn sd hg ha hlim
    refine ⟨F, hFm, hFbound, fun C hCm hCsub hCsz ↦ ?_⟩
    obtain ⟨π, hπ, hfix, hmove⟩ := exists_perm_moving_to_odd ha hCm hCsub hCsz
    obtain ⟨hg', hworld⟩ := actSym_generic (hκ := hκ) hπ hg
    have hagree : ∀ p ∈ R.P, apply D p ⊆ a → (p ∈ G ↔ p ∈ actSym M.carrier κ π '' G) := by
      intro p hp hs
      rw [hDapp hp] at hs
      have hpf := actSym_fix hπ hfix hp hs
      constructor
      · intro hpG; exact ⟨p, hpG, hpf⟩
      · rintro ⟨q, hqG, hqp⟩
        have hqsup : symSupport q ⊆ a := by
          have hq_eq : q = actSym M.carrier κ (Bij.inv π) p := by
            rw [← hqp, actSym_inv hπ (hg.subset hqG)]
          have hinv_fix : ∀ α ∈ a, ZFSet.pair α α ∈ Bij.inv π := fun α hα ↦
            hπ.mem_inv.mpr (hfix α hα)
          rw [hq_eq, actSym_fix hπ.symm hinv_fix hp hs]
          exact hs
        exact (hqp.symm.trans (actSym_fix hπ hfix (hg.subset hqG) hqsup)) ▸ hqG
    have hhor_eq : ∀ i, i ⊆ a → ∀ hi : i ∈ (sd.toSource.layout hg).δ,
        ∀ hi' : i ∈ (sd.toSource.layout hg').δ,
        record ((sd.toSource.layout hg).hor hi) = record ((sd.toSource.layout hg').hor hi') := by
      intro i hia hi hi'
      rcases (((sd.chainAt hg).δ_ord.mem hi).subset_iff_eq_or_mem
          (isOrdinal_aleph2In.mem ha)).mp hia with h_eq | hlt
      · subst h_eq
        exact hor_record_limit_eq sd hg hg' ha hlim hns (fun j hj hjδ hjδ' ↦
          hf_dec j (isOrdinal_aleph2In.mem_trans hj ha) G (actSym M.carrier κ π '' G) hg hg'
            (fun p hp hs ↦ hagree p hp (by
              rw [hDapp hp]
              exact fun α hα ↦
                (isOrdinal_aleph2In.mem ha).isTransitive _ (hclosed j hj) (hs hα))) hjδ hjδ') hi hi'
      · have hjκ := isOrdinal_aleph2In.mem_trans hlt ha
        exact hf_dec i hjκ G (actSym M.carrier κ π '' G) hg hg'
          (fun p hp hs ↦ hagree p hp (by
            rw [hDapp hp]
            exact fun α hα ↦
              (isOrdinal_aleph2In.mem ha).isTransitive _ (hclosed i hlt) (hs hα))) hi hi'
    let d' := sd.chainAt hg'
    have hd'_spec := (sd.chain hg').choose_spec
    have hGt := (split_symPrep_generic hg).2.1
    have hGt' : IsGeneric (tokPoset M.carrier κ hκ)
        (actTok M.carrier κ π ''
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) := by
      rw [← actSym_snd_image hπ hg.subset]
      exact (split_symPrep_generic hg').2.1
    have htok'_eq : d'.tok = tokGraph M.carrier κ
        (actTok M.carrier κ π ''
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) := by
      have h1 := hd'_spec.2.2.2.2.2.2.2.1
      change d'.tok = tokGraph M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage
          (actSym M.carrier κ π '' G)) at h1
      rwa [actSym_snd_image hπ hg.subset] at h1
    have htokSet'_eq : d'.tokSet = tokSetOf M.carrier κ
        (actTok M.carrier κ π ''
          ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage G)) := by
      have h1 := hd'_spec.2.2.2.2.2.2.2.2.1
      change d'.tokSet = tokSetOf M.carrier κ
        ((prodInr (prep hκ false) (tokPoset M.carrier κ hκ)).preimage
          (actSym M.carrier κ π '' G)) at h1
      rwa [actSym_snd_image hπ hg.subset] at h1
    have hts_eq : d.tokSet = d'.tokSet := by
      rw [hdtokSet, htokSet'_eq, tokSetOf_actTok (hκ := hκ) hπ]
    have hB'_eq : d'.B = Bij.relabelSet π d.B := by
      ext t; rw [Bij.mem_relabelSet]
      have hBA (H : Set ZFSet.{u}) (hH : IsGeneric R H) (s : ZFSet.{u}) :
          s ∈ (sd.chainAt hH).B ↔ ∃ a q, ZFSet.pair a q ∈ H ∧ s ∈ a := by
        have h1 : (sd.chainAt hH).B = val H sd.B_all := (sd.chain hH).choose_spec.2.1
        rw [h1]; exact sd.B_all_iff hH s
      constructor
      · intro ht
        obtain ⟨a, q, ⟨p, hpG, hpaq⟩, ht'⟩ := (hBA _ hg' t).mp ht
        obtain ⟨a₀, _, q₀, _, rfl⟩ := ZFSet.mem_prod.mp (hg.subset hpG)
        simp only [actSym, fst_pair, snd_pair, ZFSet.pair_inj] at hpaq
        rw [← hpaq.1] at ht'
        obtain ⟨s, hs, rfl⟩ := Bij.mem_relabelSet.mp ht'
        exact ⟨s, (hBA G hg s).mpr ⟨a₀, q₀, hpG, hs⟩, rfl⟩
      · rintro ⟨s, hs, rfl⟩
        obtain ⟨a₀, q₀, hpG, hsa⟩ := (hBA G hg s).mp hs
        exact (hBA _ hg' _).mpr ⟨actPrep π a₀, actTok M.carrier κ π q₀,
          ⟨ZFSet.pair a₀ q₀, hpG, by simp [actSym, fst_pair, snd_pair]⟩,
          Bij.mem_relabelSet.mpr ⟨s, hsa, rfl⟩⟩
    have htokB_eq : Bij.relabelSet d.tok d.B = Bij.relabelSet d'.tok d'.B := by
      rw [hdtok, htok'_eq, hB'_eq]
      exact (relabelSet_tok_actTok (hκ := hκ) hπ hGt hGt' fun s hs ↦ by
        have ha' := (mem_assignments d.κ_mem).mp (d.S.sub hs)
        exact ⟨ha'.2.2.1, fun x hx ↦
          hdκ ▸ (let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (ha'.2.1 hy)).1)⟩).symm
    have hsame : sd.toSource.Same hg hg' a := by
      refine ⟨hworld.symm, fun i hia hi hi' ↦ ⟨hhor_eq i hia hi hi', ?_⟩⟩
      have himg : Bij.img d.tok (tailSet d.κ i) = Bij.img d'.tok (tailSet d'.κ i) := by
        have hd'κ : d'.κ = κ := hd'_spec.1
        have ha_lim : IsLimitOrdinal a :=
          ⟨isOrdinal_aleph2In.mem ha,
            fun he ↦ ZFSet.notMem_empty _ (he ▸ hlim.1),
            fun β hβ ↦ hlim.succ (isOrdinal_aleph2In.mem ha) hβ⟩
        rw [hdκ, hd'κ, hdtok, htok'_eq]
        exact (img_tok_tailSet_eq hκ hκ_lim ha_lim
          (isOrdinal_aleph2In.isTransitive a ha) hia hπ hfix hGt hGt').symm
      have hpat_wrap : ∀ (N₁ N₂ : CTM.{u}) (hw' : N₂.carrier = N₁.carrier)
          (d₁ : ChainData N₁) (d₂ : ChainData N₂)
          (hi₁ : i ∈ d₁.δ) (hi₂ : i ∈ d₂.δ)
          (htS' : d₁.tokSet = d₂.tokSet)
          (htB' : Bij.relabelSet d₁.tok d₁.B = Bij.relabelSet d₂.tok d₂.B)
          (himg' : Bij.img d₁.tok (tailSet d₁.κ i) = Bij.img d₂.tok (tailSet d₂.κ i)),
          record (d₁.patPoset hi₁) = record (d₂.patPoset hi₂) := by
        intro N₁ N₂ hw' d₁ d₂ hi₁ hi₂ htS' htB' himg'
        have hctm : N₂ = N₁ := by
          cases h₁ : N₂; cases h₂ : N₁
          simp only [h₁, h₂] at hw'; subst hw'; rfl
        subst hctm
        exact pat_record_eq rfl d₁ d₂ hi₁ hi₂ htS' htB' himg'
      exact hpat_wrap _ _ hworld d d' hi hi' hts_eq htokB_eq himg
    refine ⟨_, hg', hagree, hsame, fun I hI ↦ ?_⟩
    have hwrap : ∀ (H' : Set ZFSet.{u}) (hH' : IsGeneric R H')
        (hw' : (M.extend R hH').carrier = (M.extend R hg).carrier)
        (d'' : ChainData (M.extend R hH'))
        (hd''_κ : d''.κ = κ) (hd''_B : d''.B = Bij.relabelSet π d.B)
        (haδ'' : a ∈ d''.δ) (hκδ'' : κ ∈ d''.δ)
        (I : Set ZFSet.{u}) (hI : IsGeneric (d''.horPoset haδ'') I),
        let Q := quotient (d''.hor_cut haδ'' hκδ'' (hκ_lim.1.isTransitive a ha)) hI
        ∃ f ∈ ((M.extend R hH').extend _ hI).carrier,
          (∀ t ∈ (d.patPoset haδ).P, Bij.img (Bij.inv d.tok) (dom t) ⊆ C → apply f t ∈ Q.P) ∧
          ∀ t ∈ (d.patPoset haδ).P, Bij.img (Bij.inv d.tok) (dom t) ⊆ C →
            ∀ u ∈ (d.patPoset haδ).P, Bij.img (Bij.inv d.tok) (dom u) ⊆ C →
              Q.Compat (apply f t) (apply f u) → (d.patPoset haδ).Compat t u := by
      intro H' hH' hw' d'' hd''_κ hd''_B haδ'' hκδ'' I' hI'
      have hctm : M.extend R hH' = M.extend R hg := by
        cases h₁ : M.extend R hH'
        cases h₂ : M.extend R hg
        simp only [h₁, h₂] at hw'; subst hw'; rfl
      revert d'' hd''_κ hd''_B haδ'' hκδ'' I' hI'
      rw [hctm]
      intro d'' hd''_κ hd''_B haδ'' hκδ'' I' hI'
      exact discrete_lift hκ hκ_lim hg hπ ha hmove d d'' hdκ hd''_κ rfl hd''_B
        haδ haδ'' hκδ'' I' hI'
    obtain ⟨f, hfm, hf1, hf2⟩ := hwrap _ hg' hworld d' hd'_spec.1 hB'_eq
      (sd.toSource.index hg' ha)
      (by
        have hd'κ : d'.κ = κ := hd'_spec.1
        change κ ∈ insert d'.κ d'.κ
        rw [hd'κ]; exact ZFSet.mem_insert _ _)
      I hI
    refine ⟨f, hfm, fun t ht hC ↦ hf1 t ht (hFapp ht ▸ hC),
      fun t ht hCt u hu hCu hcomp ↦
        hf2 t ht (hFapp ht ▸ hCt) u hu (hFapp hu ▸ hCu) hcomp⟩

/-- `sd.toSource` satisfies `CaptureSymmetry.Source.Symmetry`. -/
theorem SourceData.symmetry {hP : PowerBase M} (sd : SourceData hP) :
    sd.toSource.Symmetry :=
  let ⟨f, hfm, _, D, hDm, hD, hm⟩ := sd.symmetry_with_func
  ⟨⟨f, hfm, D, hDm, hD, hm⟩⟩

/-- In any horizontal extension `M[G][H_hor]` at `κ = ω₂^M`, `HorProfile` holds. -/
theorem SourceData.horProfile {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {H : Set ZFSet.{u}}
    (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H) :
    HorProfile (((M.extend _ hg).extend _ hH).carrier) := by
  let N := M.extend _ hg
  let d := sd.chainAt hg
  have hκδ : d.κ ∈ d.δ := ZFSet.mem_insert d.κ d.κ
  have hκ_eq : d.κ = aleph2In M.carrier := (sd.chain hg).choose_spec.1
  have hPeq : ((sd.toSource.layout hg).hor (sd.toSource.last hg)) = d.horPoset hκδ := by
    change d.horPoset (sd.toSource.last hg) = d.horPoset hκδ
    congr 1; exact hκ_eq.symm
  have hH' : IsGeneric (d.horPoset hκδ) H := hPeq ▸ hH
  obtain ⟨I, J, hI, hJ, hprod, heq_ext, -⟩ := CaptureJoint.split_generic hH'
  have hprof_real : HorProfile (N.extend (d.realIter hκδ).poset hI).carrier :=
    (sd.chain hg).choose_spec.2.2.2.2.2.2.2.2.2.2.2.2 I hI
  -- The discrete factor is ccc and `NoNew` over `N[I]`.
  let P₁ := (d.realIter hκδ).poset
  let P₂ := d.discPoset hκδ
  have hprod_ccc : HasCCC N.carrier (prodPoset P₁ P₂) :=
    fun A hA ha ↦ by
      have hm := CaptureJoint.matching P₁ P₂
      have hr : ReflectsCompat (prodPoset P₁ P₂) (d.horPoset hκδ)
          (fun x y ↦ ∃ p ∈ P₁.P, ∃ q ∈ P₂.P, x = ZFSet.pair p q ∧ y = CaptureJoint.pack p q) := by
        have hdef : Definable2 N.carrier fun x y ↦
            ∃ p ∈ P₁.P, ∃ q ∈ P₂.P, x = ZFSet.pair p q ∧ y = CaptureJoint.pack p q := by
          have hp := P₁.P_mem; have hq := P₂.P_mem
          zfdef [CaptureJoint.pack_def (V := N.carrier),
            CaptureJoint.pack_internal (V := N.carrier)]
        refine ⟨hdef, fun x hx ↦ let ⟨y, hy, _⟩ := hm.forward x hx; ⟨y, hy.1, hy.2⟩,
          fun x₁ x₂ y₁ y₂ hx₁ hx₂ hy₁ hy₂ hc ↦ ?_⟩
        · obtain ⟨w, hw, hw₁, hw₂⟩ := hc
          obtain ⟨z, ⟨hz, hzR⟩, -⟩ := hm.backward w hw
          have hy₁P : y₁ ∈ (d.horPoset hκδ).P := by
            obtain ⟨p, hp, q, hq, -, rfl⟩ := hy₁; exact CaptureJoint.mem_product.mpr ⟨hp, hq⟩
          have hy₂P : y₂ ∈ (d.horPoset hκδ).P := by
            obtain ⟨p, hp, q, hq, -, rfl⟩ := hy₂; exact CaptureJoint.mem_product.mpr ⟨hp, hq⟩
          exact ⟨z, hz, (hm.order z hz x₁ hx₁ w hw y₁ hy₁P hzR hy₁).mpr hw₁,
            (hm.order z hz x₂ hx₂ w hw y₂ hy₂P hzR hy₂).mpr hw₂⟩
      exact hr.ccc (d.hor_ccc hκδ) A hA ha
  have hP₁_ccc : HasCCC N.carrier P₁ := (ReflectsCompat.left P₁ P₂).ccc hprod_ccc
  have hP₂_ccc : HasCCC N.carrier P₂ :=
    (ReflectsCompat.left P₂ P₁).ccc (CoherentTree.prod_hasCCC_comm hprod_ccc)
  have hP₂_noNew : NoNewReals.NoNew P₂ := System.noNew hP₂_ccc
  let P₂' := P₂.lift (N := (N.extend P₁ hI).carrier) (subset_genericExtension P₁ hI.one_mem)
  have hJ_lift : IsGeneric P₂' J := second_generic hI hJ hprod
  have hP₂'_ccc : HasCCC (N.extend P₁ hI).carrier P₂' :=
    fun A hA ha ↦ thinIn_of_prod_hasCCC hP₁_ccc (CoherentTree.prod_hasCCC_comm hprod_ccc)
      hI A hA ha.1 ha.2
  have hP₂'_noNew : NoNewReals.NoNew P₂' :=
    noNew_after_ccc hP₂_noNew hP₂_ccc (CoherentTree.prod_hasCCC_comm hprod_ccc) hI
  have hP₂'_2cc : HasAleph2CC (N.extend P₁ hI).carrier P₂' := fun A hA ha ↦ by
    let : TransitiveModel (N.extend P₁ hI).carrier := (N.extend P₁ hI).model
    exact hasInjectionIn_trans hA omega_mem aleph1In_mem (hP₂'_ccc A hA ha)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hcov : OmegaCovers (N.extend P₁ hI).carrier
      ((N.extend P₁ hI).extend P₂' hJ_lift).carrier :=
    CaptureFinal.omegaCovers_of_noNew_aleph2CC _ P₂' hP₂'_noNew hP₂'_2cc hJ_lift
  have h1_eq := hcov.aleph1
  have h3_eq := CaptureFinal.aleph3In_eq_of_aleph2CC _ P₂' hP₂'_2cc hJ_lift h1_eq
  obtain ⟨hcell, hcont⟩ := CaptureFinal.cell_withoutTree_of_omegaCovers hcov
    hprof_real.cell hprof_real.continuum hprof_real.aleph3_inj h3_eq
  have hprof_fin : HorProfile ((N.extend P₁ hI).extend P₂' hJ_lift).carrier :=
    ⟨by simpa [UniverseProfile.withoutTree, UniverseProfile.withTree] using hcell.borel,
     by simpa [UniverseProfile.withoutTree, UniverseProfile.withTree] using hcell.largeCovering,
     by simpa [UniverseProfile.withoutTree, UniverseProfile.withTree] using hcell.largeBounding,
     by simpa [UniverseProfile.withoutTree, UniverseProfile.withTree] using hcell.smallSplitting,
     hcont, by
      let : TransitiveModel (N.extend P₁ hI).carrier := (N.extend P₁ hI).model
      let : TransitiveModel ((N.extend P₁ hI).extend P₂' hJ_lift).carrier :=
        ((N.extend P₁ hI).extend P₂' hJ_lift).model
      rw [h3_eq]
      have hP1 : powersetIn (N.extend P₁ hI).carrier (aleph1In (N.extend P₁ hI).carrier) ⊆
          powersetIn ((N.extend P₁ hI).extend P₂' hJ_lift).carrier
            (aleph1In ((N.extend P₁ hI).extend P₂' hJ_lift).carrier) := fun x hx ↦ by
        rw [hcov.aleph1]
        obtain ⟨hxm, hxs⟩ := (mem_powersetIn aleph1In_mem).mp hx
        exact (mem_powersetIn (hcov.subset aleph1In_mem)).mpr ⟨hcov.subset hxm, hxs⟩
      exact hasInjectionIn_trans (hcov.subset (alephNatIn_mem 3))
        (hcov.subset (powersetIn_mem aleph1In_mem)) (powersetIn_mem aleph1In_mem)
        (hcov.hasInjectionIn_up hprof_real.aleph3_inj)
        (hasInjectionIn_of_subset (hcov.subset (powersetIn_mem aleph1In_mem)) hP1)⟩
  have heq_all : ((N.extend P₁ hI).extend P₂' hJ_lift).carrier =
      (N.extend _ hH).carrier := by
    rw [← joint_extension hI hJ_lift]
    change genericExtension N.carrier (prodPoset P₁ P₂).P (joint I J) =
      genericExtension N.carrier _ H
    rw [heq_ext]
    congr 1; exact congrArg ForcingPoset.P hPeq.symm
  have hcast : ∀ {U₁ U₂ : Set ZFSet.{u}} [h₁ : TransitiveModel U₁] [h₂ : TransitiveModel U₂],
      U₁ = U₂ → @HorProfile U₁ h₁ → @HorProfile U₂ h₂ := by
    intro U₁ U₂ h₁ h₂ h; subst h; cases Subsingleton.elim h₁ h₂; exact id
  exact hcast heq_all hprof_fin

end TopologyByExample.Forcing.CaptureSymmetry
