/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.ModelTheory.Skolem
public import TopologyByExample.Forcing.Definability.Omega
public import TopologyByExample.Forcing.Model.Mostowski

/-!
# Countable transitive models of ZFC

The Mostowski collapse of an elementary substructure of the universe is a transitive model of ZFC.
With the downward Löwenheim–Skolem theorem this gives a countable transitive model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open FirstOrder FirstOrder.Language ZFFormula
open scoped Cardinal

/-! ### Transfer of ZFC Axioms to the Mostowski Collapse of an Elementary Substructure -/

/-- An elementary substructure `S ⪯ ZFSet.{u}` is extensional. -/
theorem isExtensionalIn_elementarySubstructure
    (S : setLang.ElementarySubstructure ZFSet.{u}) :
    IsExtensionalIn (S : Set ZFSet.{u}) := by
  intro x hx y hy hxy
  let extF : ZFFormula :=
    (ZFFormula.all ((ZFFormula.mem 0 1).iff (ZFFormula.mem 0 2))).imp (.eq 0 1)
  have hρ : ∀ i, envOfList [x, y] i ∈ (S : Set ZFSet.{u}) := by
    intro i
    rcases i with _ | _ | i
    · exact hx
    · exact hy
    · have h0 : Realize Set.univ (.ex (isEmpty 0)) (fun _ => x) :=
        ⟨∅, trivial, (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
      rw [← realize_elementarySubstructure_iff S _ _ (fun _ => hx)] at h0
      obtain ⟨e, heS, he0⟩ := h0
      have he_eq : e = ∅ := by
        have h' := (realize_elementarySubstructure_iff S (isEmpty 0) (envCons e (fun _ => x))
          (fun i => by cases i <;> assumption)).mp he0
        exact (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mp h'
      change ∅ ∈ (S : Set ZFSet.{u})
      rw [← he_eq]
      exact heS
  have huniv : Realize Set.univ extF (envOfList [x, y]) := by
    simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
      envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    intro h
    exact ZFSet.ext fun z => h z trivial
  rw [← realize_elementarySubstructure_iff S extF (envOfList [x, y]) hρ] at huniv
  simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
    envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ] at huniv
  exact huniv hxy

private theorem mostowski_transfer
    (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ ρ' : ℕ → ZFSet.{u},
      (∀ i, ρ' i ∈ (S : Set ZFSet.{u})) ∧
      (∀ i, mostowskiCollapse (S : Set ZFSet.{u}) (ρ' i) = ρ i) ∧
      (Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ ρ ↔
        Realize Set.univ φ ρ') := by
  let Sc : Set ZFSet.{u} := (S : Set ZFSet.{u})
  let π := mostowskiCollapse Sc
  have hExt : IsExtensionalIn Sc := isExtensionalIn_elementarySubstructure S
  let ρ' : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
  have hρ'S : ∀ i, ρ' i ∈ Sc := fun i => (Classical.choose_spec (hρ i)).1
  have hρ'eq : ∀ i, π (ρ' i) = ρ i := fun i => (Classical.choose_spec (hρ i)).2
  have hcomp : π ∘ ρ' = ρ := funext hρ'eq
  refine ⟨ρ', hρ'S, hρ'eq, ?_⟩
  rw [← hcomp, realize_mostowskiCollapse_image hExt φ ρ' hρ'S,
    realize_elementarySubstructure_iff S φ ρ' hρ'S]

private theorem mostowski_separation (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (a : ZFSet.{u}) (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ b ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ∀ x : ZFSet.{u}, x ∈ b ↔
        x ∈ a ∧ Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
          (envCons x ρ) := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let sepF : ZFFormula :=
    .ex (.all ((ZFFormula.mem 0 1).iff
      (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | n + 1 => n + 3)))))
  have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by
    cases i with | zero => exact ha | succ i => exact hρ i
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S sepF (envCons a ρ) hρa
  have huniv : Realize Set.univ sepF ρ' := by
    refine ⟨ZFSet.sep (fun x => Realize Set.univ φ (envCons x (fun i => ρ' (i + 1))))
      (ρ' 0), trivial, ?_⟩
    rw [realize_all]
    intro x _
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    refine and_congr_right fun _ => ?_
    refine realize_congr fun i _ => ?_
    cases i <;> rfl
  obtain ⟨b, hbM, hb⟩ := hiff.mpr huniv
  rw [realize_all] at hb
  refine ⟨b, hbM, fun x => ?_⟩
  constructor
  · intro hxb
    have hxM : x ∈ M := hTrans hbM hxb
    have hx := hb x hxM
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
    have hcongr : Realize M φ (envCons x (envCons b (envCons a ρ)) ∘
        fun | 0 => 0 | n + 1 => n + 3) ↔ Realize M φ (envCons x ρ) :=
      realize_congr fun i _ => by cases i <;> rfl
    rw [hcongr] at hx
    exact hx.mp hxb
  · rintro ⟨hxa, hφx⟩
    have hxM : x ∈ M := hTrans ha hxa
    have hx := hb x hxM
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
    have hcongr : Realize M φ (envCons x (envCons b (envCons a ρ)) ∘
        fun | 0 => 0 | n + 1 => n + 3) ↔ Realize M φ (envCons x ρ) :=
      realize_congr fun i _ => by cases i <;> rfl
    rw [hcongr] at hx
    exact hx.mpr ⟨hxa, hφx⟩

private theorem mostowski_collection (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (a : ZFSet.{u}) (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (hex : ∀ x ∈ a, ∃ y ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
        (envCons x (envCons y ρ))) :
    ∃ b ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ∀ x ∈ a, ∃ y ∈ b,
        Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
          (envCons x (envCons y ρ)) := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let antF : ZFFormula :=
    ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 3)))
  let consF : ZFFormula :=
    .ex (ball 1 (bex 1 (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4))))
  have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by
    cases i with | zero => exact ha | succ i => exact hρ i
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (antF.imp consF) (envCons a ρ) hρa
  have huniv : Realize Set.univ (antF.imp consF) ρ' := by
    rw [realize_imp]
    intro hant
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial] at hant
    have hex' : ∀ x ∈ ρ' 0, ∃ y ∈ (Set.univ : Set ZFSet.{u}),
        Realize Set.univ φ (envCons x (envCons y (fun i => ρ' (i + 1)))) := by
      intro x hx
      obtain ⟨y, _, hy⟩ := hant x hx
      rw [realize_reindex] at hy
      refine ⟨y, trivial, (realize_congr fun i _ => ?_).mp hy⟩
      rcases i with _ | _ | i <;> rfl
    obtain ⟨b, _, hb⟩ := TransitiveModel.collection (M := Set.univ) φ
      (fun i => ρ' (i + 1)) (fun _ => trivial) (ρ' 0) trivial hex'
    refine ⟨b, trivial, ?_⟩
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
    intro x hx
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    obtain ⟨y, hyb, hxy⟩ := hb x hx
    refine ⟨y, hyb, ?_⟩
    rw [realize_reindex]
    exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
  have hMimp := hiff.mpr huniv
  rw [realize_imp] at hMimp
  have hMant : Realize M antF (envCons a ρ) := by
    rw [realize_ball_of_transitive hTrans ha]
    intro x hx
    obtain ⟨y, hyM, hxy⟩ := hex x hx
    refine ⟨y, hyM, ?_⟩
    rw [realize_reindex]
    exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
  obtain ⟨b, hbM, hb⟩ := hMimp hMant
  rw [realize_ball_of_transitive hTrans ha] at hb
  refine ⟨b, hbM, fun x hx => ?_⟩
  have hbx := hb x hx
  rw [realize_bex_of_transitive hTrans hbM] at hbx
  obtain ⟨y, hyb, hxy⟩ := hbx
  rw [realize_reindex] at hxy
  exact ⟨y, hyb, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hxy⟩

private theorem mostowski_choice (S : setLang.ElementarySubstructure ZFSet.{u})
    (hEmpty_M : (∅ : ZFSet.{u}) ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    {a : ZFSet.{u}} (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ α ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ZFSet.IsOrdinal α ∧
      ∃ f ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
        ZFSet.IsFunc α a f ∧ ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let choiceF : ZFFormula :=
    .ex (.and (isOrdinal 0)
      (.ex (.and (isFunc 1 2 0)
        (ball 2 (bex 2 (bex 2 (isPair 1 2 0)))))))
  let ρ : ℕ → ZFSet.{u} := envCons a (fun _ => ∅)
  have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S choiceF ρ hρ
  have huniv : Realize Set.univ choiceF ρ' := by
    obtain ⟨α, _, hord, f, _, hfunc, hsurj⟩ :=
      TransitiveModel.choice (M := Set.univ) (a := ρ' 0) trivial
    refine ⟨α, trivial, (realize_isOrdinal (fun _ _ _ _ => trivial) trivial).mpr hord,
      f, trivial, (realize_isFunc (fun _ _ _ _ => trivial) trivial trivial trivial).mpr hfunc, ?_⟩
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
    intro y hy
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    obtain ⟨ξ, hξα, hξy⟩ := hsurj y hy
    refine ⟨ξ, hξα, ?_⟩
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    exact ⟨ZFSet.pair ξ y, hξy, (realize_isPair (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
  obtain ⟨α, hαM, hord, f, hfM, hfunc, hsurj⟩ := hiff.mpr huniv
  rw [realize_isOrdinal hTrans hαM] at hord
  rw [realize_isFunc hTrans hαM ha hfM] at hfunc
  rw [realize_ball_of_transitive hTrans ha] at hsurj
  refine ⟨α, hαM, hord, f, hfM, hfunc, fun y hy => ?_⟩
  have hy' := hsurj y hy
  rw [realize_bex_of_transitive hTrans hαM] at hy'
  obtain ⟨ξ, hξα, hξ'⟩ := hy'
  rw [realize_bex_of_transitive hTrans hfM] at hξ'
  obtain ⟨p, hpf, hp⟩ := hξ'
  rw [realize_isPair hTrans (hTrans hfM hpf)] at hp
  simp only [envCons_zero, envCons_succ] at hp
  rw [hp] at hpf
  exact ⟨ξ, hξα, hpf⟩

/-- The Mostowski collapse of any elementary substructure `S ⪯ ZFSet.{u}` is a transitive
model of all of ZFC. -/
theorem transitiveModel_mostowskiCollapse_elementarySubstructure
    (S : setLang.ElementarySubstructure ZFSet.{u}) :
    TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) := by
  set Sc : Set ZFSet.{u} := (S : Set ZFSet.{u})
  set π := mostowskiCollapse Sc
  set M := π '' Sc
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image Sc
  have hS_ne : Sc.Nonempty := by
    have : Nonempty S := inferInstance
    exact ⟨(Classical.arbitrary S).val, (Classical.arbitrary S).property⟩
  have hEmpty_M : (∅ : ZFSet.{u}) ∈ M := by
    obtain ⟨c, hcS⟩ := hS_ne
    have hρ : ∀ _ : ℕ, π c ∈ M := fun _ => ⟨c, hcS, rfl⟩
    obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (.ex (isEmpty 0)) (fun _ => π c) hρ
    have huniv : Realize Set.univ (.ex (isEmpty 0)) ρ' :=
      ⟨∅, trivial, (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
    obtain ⟨e, heM, he0⟩ := hiff.mpr huniv
    rw [realize_isEmpty hTrans heM] at he0
    exact he0 ▸ heM
  refine
    { trans := hTrans
      nonempty := ⟨∅, hEmpty_M⟩
      upair_mem := fun x y hx hy => by
        let ρ : ℕ → ZFSet.{u} := envCons x (envCons y (fun _ => ∅))
        have hρ : ∀ i, ρ i ∈ M := fun i => by
          rcases i with _ | _ | i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (.ex (isUPair 1 2 0)) ρ hρ
        have huniv : Realize Set.univ (.ex (isUPair 1 2 0)) ρ' :=
          ⟨{ρ' 0, ρ' 1}, trivial, (realize_isUPair (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
        obtain ⟨u, huM, hu⟩ := hiff.mpr huniv
        rw [realize_isUPair hTrans huM] at hu
        simpa [ρ] using hu ▸ huM
      sUnion_mem := fun x hx => by
        let sUnionF : ZFFormula :=
          .ex (.and (ball 1 (ball 0 (.mem 0 2))) (ball 0 (bex 2 (.mem 1 0))))
        let ρ : ℕ → ZFSet.{u} := envCons x (fun _ => ∅)
        have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S sUnionF ρ hρ
        have huniv : Realize Set.univ sUnionF ρ' := by
          refine ⟨ZFSet.sUnion (ρ' 0), trivial, ?_⟩
          rw [realize_and,
            realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial,
            realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
          refine ⟨fun w hw => ?_, fun z hz => ?_⟩
          · rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
            intro z hz
            exact ZFSet.mem_sUnion.mpr ⟨w, hw, hz⟩
          · rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
            obtain ⟨w, hw, hzw⟩ := ZFSet.mem_sUnion.mp hz
            exact ⟨w, hw, hzw⟩
        obtain ⟨u, huM, hu⟩ := hiff.mpr huniv
        rw [realize_and, realize_ball_of_transitive hTrans hx,
          realize_ball_of_transitive hTrans huM] at hu
        have heq : u = ZFSet.sUnion x := by
          ext z
          rw [ZFSet.mem_sUnion]
          constructor
          · intro hzu
            have h2 := hu.2 z hzu
            rw [realize_bex_of_transitive hTrans hx] at h2
            exact h2
          · rintro ⟨w, hwx, hzw⟩
            have h1 := hu.1 w hwx
            rw [realize_ball_of_transitive hTrans (hTrans hx hwx)] at h1
            exact h1 z hzw
        exact heq ▸ huM
      omega_mem := by
        obtain ⟨ρ', _, _, hiff⟩ :=
          mostowski_transfer S (.ex (isOmega 0)) (fun _ => ∅) (fun _ => hEmpty_M)
        have huniv : Realize Set.univ (.ex (isOmega 0)) ρ' :=
          ⟨ZFSet.omega, trivial, (realize_isOmega_iff (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
        obtain ⟨w, hwM, hw⟩ := hiff.mpr huniv
        rw [realize_isOmega_iff hTrans hwM] at hw
        exact hw ▸ hwM
      powerset := fun x hx => by
        let powF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff (subset 0 2)))
        let ρ : ℕ → ZFSet.{u} := envCons x (fun _ => ∅)
        have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S powF ρ hρ
        have huniv : Realize Set.univ powF ρ' := by
          refine ⟨(ρ' 0).powerset, trivial, ?_⟩
          rw [realize_all]
          intro y _
          rw [realize_iff, realize_mem,
            realize_subset (fun _ _ _ _ => trivial) trivial]
          exact ZFSet.mem_powerset
        obtain ⟨p, hpM, hp⟩ := hiff.mpr huniv
        rw [realize_all] at hp
        refine ⟨p, hpM, fun y => ?_⟩
        constructor
        · intro hyp
          have hyM : y ∈ M := hTrans hpM hyp
          have hy := hp y hyM
          rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
          exact ⟨hyM, hy.mp hyp⟩
        · rintro ⟨hyM, hsub⟩
          have hy := hp y hyM
          rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
          exact hy.mpr hsub
      separation := mostowski_separation S
      collection := mostowski_collection S
      choice := fun _ ha => mostowski_choice S hEmpty_M ha }

/-! ### Existence of a Countable Transitive Model of ZFC -/

theorem natToZF_injective : Function.Injective natToZF.{u} := by
  intro m n h
  have hr : (natToZF.{u} m).rank = (natToZF.{u} n).rank := congrArg ZFSet.rank h
  have hrank : ∀ k : ℕ, (natToZF.{u} k).rank = (k : Ordinal.{u}) := by
    intro k
    induction k with
    | zero => simp [natToZF]
    | succ k ih =>
      simp only [natToZF, ZFSet.rank_insert, ih, Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
      exact max_eq_left le_self_add
  rw [hrank m, hrank n] at hr
  exact Nat.cast_injective hr

/-- There exists a countable transitive model of ZFC inside `ZFSet.{u}`. -/
theorem exists_ctm : Nonempty CTM.{u} := by
  have hinf : Infinite ZFSet.{u} := Infinite.of_injective natToZF.{u} natToZF_injective
  have h1 : Cardinal.aleph0 ≤ (Cardinal.aleph0 : Cardinal.{0}) := le_rfl
  have h2 : Cardinal.lift.{0} #(∅ : Set ZFSet.{u}) ≤
      Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) := by
    simp
  have h3 : Cardinal.lift.{0} setLang.card ≤
      Cardinal.lift.{0} (Cardinal.aleph0 : Cardinal.{0}) := by
    simpa using setLang_card_le_aleph0
  have h4 : Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) ≤
      Cardinal.lift.{0} #ZFSet.{u} := by
    simp
  obtain ⟨S, -, hcard⟩ :=
    FirstOrder.Language.exists_elementarySubstructure_card_eq
      (L := setLang) (M := ZFSet.{u}) ∅ Cardinal.aleph0 h1 h2 h3 h4
  have hS_cnt : (S : Set ZFSet.{u}).Countable := by
    rw [Set.countable_iff_exists_injective]
    have hmk : #S = Cardinal.aleph0 := by
      simpa using hcard
    exact Cardinal.le_aleph0_iff_set_countable.mp hmk.le |> fun h =>
      Set.countable_iff_exists_injective.mp (by simpa using h)
  have : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact ⟨⟨mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}), hS_cnt.image _⟩⟩

end TopologyByExample.Forcing
