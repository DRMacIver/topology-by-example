/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeMainFinal
import TopologyByExample.Forcing.CaptureFinal.NoTreeEnd
import TopologyByExample.Forcing.CaptureFinal.NoTreeOrderSup
import TopologyByExample.Forcing.CaptureFinal.NoTreeReflect
import TopologyByExample.Forcing.CaptureFinal.NoTreeUniformBound
import TopologyByExample.Forcing.CaptureFinal.Pane
import TopologyByExample.Forcing.CaptureFinal.Reflect
import TopologyByExample.Forcing.CaptureHorizontal.Guided

/-!
# Reflecting stage, uniform `B₀`, and long-limit pane setup

Builds the reflecting stage `α ∈ M.carrier` for `isAtCut_uniform markAll` and
`isPackTable_uniform markAll`, the uniform cardinal bound `B₀ ∈ M.carrier`, and the
`ℵ₁`-sized `CaptureHull.Pane M.carrier θ K₀` intersecting `ω₂^M` at a long limit `a`
closed under the symmetry support-bound function `f`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- A transitive set `v ∈ V` whose `cardIn V v` injects into `B₀` belongs to `space V θ`
whenever `iterPowProd M B₀ 6 ∈ space V θ`. -/
theorem mem_space_of_transitive_card_inj {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ B₀ v : ZFSet.{u}} (hMV : M.carrier ⊆ V) (hθV : Size V θ) (hB₀M : B₀ ∈ M.carrier)
    (hvV : v ∈ V) (hvTr : ∀ y ∈ v, ∀ x ∈ y, x ∈ v)
    (hcard : HasInjectionIn V (cardIn V v) B₀)
    (hiter : iterPowProd M.carrier B₀ 6 ∈ space V θ) :
    v ∈ space V θ := by
  have htc : tc v = v :=
    ZFSet.ext fun x ↦ ⟨fun hx ↦ tc_subset_of_isTransitive subset_rfl hvTr hx,
      fun hx ↦ subset_tc v hx⟩
  have hB0_6 : HasInjectionIn V B₀ (iterPowProd M.carrier B₀ 6) :=
    HasInjectionIn.in_larger_model (iterPowProd_mono_inj hB₀M (Nat.zero_le 6)) hMV
  obtain ⟨_, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hθV.mem hθV.regular.1).mp hiter
  have hμV : μ ∈ V := TransitiveModel.trans hθV.mem hμθ
  have h6V : iterPowProd M.carrier B₀ 6 ∈ V := hMV (iterPowProd_mem hB₀M 6)
  refine (mem_heredCardLtIn hθV.mem hθV.regular.1).mpr ⟨hvV, μ, hμθ, ?_⟩
  rw [htc]
  refine hasInjectionIn_trans hvV (cardIn_mem hvV) hμV (hasInjectionIn_cardIn hvV) ?_
  refine hasInjectionIn_trans (cardIn_mem hvV) (hMV hB₀M) hμV hcard ?_
  exact hasInjectionIn_trans (hMV hB₀M) h6V hμV hB0_6
    (hasInjectionIn_trans h6V (tc_mem h6V) hμV (hasInjectionIn_of_subset h6V (subset_tc _)) hμi)

/-- Any 4-ary `ZFFormula` with two fixed parameters defines a binary predicate. -/
private theorem definable2_realize4 {V : Set ZFSet.{u}} [TransitiveModel V]
    (φ : ZFFormula) {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ V) :
    Definable2 V fun x y ↦ Realize V φ (envOfList [a, b, x, y]) := by
  let ψ := φ.reindex (fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | _ => 5)
  let params : ℕ → ZFSet.{u} := fun | 0 => a | 1 => b | _ => ∅
  refine ⟨ψ, params, fun i ↦ by rcases i with _ | _ | _; exacts [ha, hb, empty_mem V],
    fun ρ _ ↦ ?_⟩
  change Realize V φ _ ↔ Realize V (φ.reindex _) _
  rw [realize_reindex]
  have he : envOfList [a, b, ρ 0, ρ 1] =
      interleave ρ params ∘ (fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | _ => 5) := by
    funext k; rcases k with _ | _ | _ | _ | k <;> simp [envOfList, interleave, params]
  rw [he]

/-- Choose a reflecting ordinal `α ∈ M.carrier` for `φ₁ ∧ φ₂` containing `L₁.E`, `L₁.T`, `κ`,
`L₁.code κ`, and every `L₁.code i` and `L₁.previousNames i` for `i ∈ κ`. -/
theorem exists_reflect_stage_ground {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    (φ₁ φ₂ : ZFFormula) :
    let L₁ := sd.toSource.layout hg
    let N₁ := M.extend _ hg
    let κ := aleph2In M.carrier
    ∃ α ∈ M.carrier, α.IsOrdinal ∧
      L₁.E ∈ vStageIn N₁.carrier α ∧ L₁.T ∈ vStageIn N₁.carrier α ∧
      κ ∈ vStageIn N₁.carrier α ∧
      L₁.code κ ∈ vStageIn N₁.carrier α ∧
      (∀ i ∈ κ, L₁.code i ∈ vStageIn N₁.carrier α) ∧
      (∀ i ∈ κ, L₁.previousNames i ∈ vStageIn N₁.carrier α) ∧
      (∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn N₁.carrier α) →
        (Realize { z | z ∈ vStageIn N₁.carrier α } φ₁ ρ ↔ Realize N₁.carrier φ₁ ρ)) ∧
      (∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn N₁.carrier α) →
        (Realize { z | z ∈ vStageIn N₁.carrier α } φ₂ ρ ↔ Realize N₁.carrier φ₂ ρ)) := by
  let L₁ := sd.toSource.layout hg
  let N₁ := M.extend _ hg
  let κ := aleph2In M.carrier
  let : TransitiveModel N₁.carrier := N₁.model
  have hκN : κ ∈ N₁.carrier := subset_genericExtension _ hg.one_mem aleph2In_mem
  have hcode_mem : ∀ i ∈ κ, L₁.code i ∈ N₁.carrier := fun i hi ↦
    L₁.code_mem (sd.toSource.index hg hi)
  have hcode_κ : L₁.code κ ∈ N₁.carrier := L₁.code_mem (sd.toSource.last hg)
  have hprev_mem : ∀ i ∈ κ, L₁.previousNames i ∈ N₁.carrier := fun i hi ↦ by
    unfold Layout.previousNames
    exact CaptureStages.pack_mem (TransitiveModel.trans hκN hi)
      (table_mem L₁.recipe L₁.horizontal L₁.patterns (TransitiveModel.trans hκN hi))
  have hcode_def : Definable2 N₁.carrier fun i y ↦
      i ∈ κ ∧ y = L₁.code i := by
    obtain ⟨φC, hφC⟩ := isAtCut_uniform.{u} markAll
    have hE : L₁.E ∈ N₁.carrier := L₁.horizontal
    have hT : L₁.T ∈ N₁.carrier := L₁.patterns
    have hr : L₁.recipe = markAll := sd.recipe_eq hg
    have hd : Definable2 N₁.carrier fun i y ↦
        i ∈ κ ∧ Realize N₁.carrier φC (envOfList [L₁.E, L₁.T, i, y]) := by
      have hr4 := definable2_realize4 φC hE hT
      zfdef [hr4]
    refine hd.of_iff fun ρ hρ ↦ ?_
    change (ρ 0 ∈ κ ∧ Realize N₁.carrier φC (envOfList [L₁.E, L₁.T, ρ 0, ρ 1])) ↔
      ρ 0 ∈ κ ∧ ρ 1 = L₁.code (ρ 0)
    have hmem_e : ∀ k, envOfList [L₁.E, L₁.T, ρ 0, ρ 1] k ∈ N₁.carrier := fun k ↦ by
      rcases k with _ | _ | _ | _ | _; exacts [hE, hT, hρ 0, hρ 1, empty_mem _]
    refine and_congr_right fun _ ↦ ?_
    rw [hφC N₁.carrier (envOfList [L₁.E, L₁.T, ρ 0, ρ 1]) hmem_e]
    change IsAtCut markAll N₁.carrier L₁.E L₁.T (ρ 0) (ρ 1) ↔ _
    rw [← hr]
    exact isAtCut_iff L₁.recipe L₁.horizontal L₁.patterns (hρ 0)
  obtain ⟨S_code, hScodeN, hScode_iff⟩ := replacement_of_definable hcode_def hκN fun i hi ↦
    ⟨L₁.code i, ⟨hcode_mem i hi, hi, rfl⟩, fun _ h ↦ h.2.2⟩
  have hprev_def : Definable2 N₁.carrier fun i y ↦
      i ∈ κ ∧ y = L₁.previousNames i := by
    obtain ⟨φP, hφP⟩ := isPackTable_uniform.{u} markAll
    have hE : L₁.E ∈ N₁.carrier := L₁.horizontal
    have hT : L₁.T ∈ N₁.carrier := L₁.patterns
    have hr : L₁.recipe = markAll := sd.recipe_eq hg
    have hd : Definable2 N₁.carrier fun i y ↦
        i ∈ κ ∧ Realize N₁.carrier φP (envOfList [L₁.E, L₁.T, i, y]) := by
      have hr4 := definable2_realize4 φP hE hT
      zfdef [hr4]
    refine hd.of_iff fun ρ hρ ↦ ?_
    change (ρ 0 ∈ κ ∧ Realize N₁.carrier φP (envOfList [L₁.E, L₁.T, ρ 0, ρ 1])) ↔
      ρ 0 ∈ κ ∧ ρ 1 = L₁.previousNames (ρ 0)
    have hmem_e : ∀ k, envOfList [L₁.E, L₁.T, ρ 0, ρ 1] k ∈ N₁.carrier := fun k ↦ by
      rcases k with _ | _ | _ | _ | _; exacts [hE, hT, hρ 0, hρ 1, empty_mem _]
    refine and_congr_right fun _ ↦ ?_
    rw [hφP N₁.carrier (envOfList [L₁.E, L₁.T, ρ 0, ρ 1]) hmem_e]
    change IsPackTable markAll N₁.carrier L₁.E L₁.T (ρ 0) (ρ 1) ↔ _
    rw [← hr]
    exact isPackTable_iff L₁.recipe L₁.horizontal L₁.patterns (hρ 0)
  obtain ⟨S_prev, hSprevN, hSprev_iff⟩ := replacement_of_definable hprev_def hκN fun i hi ↦
    ⟨L₁.previousNames i, ⟨hprev_mem i hi, hi, rfl⟩, fun _ h ↦ h.2.2⟩
  let A := insert L₁.E (insert L₁.T (insert κ (insert (L₁.code κ) (S_code ∪ S_prev))))
  have hAN : A ∈ N₁.carrier :=
    insert_mem L₁.horizontal (insert_mem L₁.patterns (insert_mem hκN
      (insert_mem hcode_κ (union_mem hScodeN hSprevN))))
  obtain ⟨α, hαN, hαO, hAA, hrefl⟩ := exists_vStage_reflecting N₁ (φ₁.and φ₂) hAN
  have hαM : α ∈ M.carrier := ord_mem_ground M _ hg hαN hαO
  have hdown {x : ZFSet.{u}} (hx : x ∈ A) : x ∈ vStageIn N₁.carrier α :=
    (mem_vStageIn_iff hαN hαO).mpr
      ⟨TransitiveModel.trans (M := N₁.carrier)
          (TransitiveModel.trans (M := N₁.carrier) (vStageIn_mem hαN) hAA) hx,
        lt_trans (ZFSet.rank_lt_of_mem hx) ((mem_vStageIn_iff hαN hαO).mp hAA).2⟩
  refine ⟨α, hαM, hαO,
    hdown (ZFSet.mem_insert _ _),
    hdown (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)),
    hdown (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))),
    hdown (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))),
    fun i hi ↦ hdown (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_union.mpr (.inl ((hScode_iff _).mpr
          ⟨hcode_mem i hi, i, hi, hi, rfl⟩))))))),
    fun i hi ↦ hdown (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_union.mpr (.inr ((hSprev_iff _).mpr
          ⟨hprev_mem i hi, i, hi, hi, rfl⟩))))))),
    fun ρ hρ ↦ hrefl φ₁ (by simp [subformulas, self_mem_subformulas]) ρ hρ,
    fun ρ hρ ↦ hrefl φ₂ (by simp [subformulas, self_mem_subformulas]) ρ hρ⟩

/-- Bundle the ground cardinal `B₀`, reflecting stage `α`, and long-limit pane `(θ, K₀, a)`. -/
theorem exists_pane_and_bounds {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {f X₀ : ZFSet.{u}} (hfM : f ∈ M.carrier)
    (hf_func : (aleph2In M.carrier).IsFunc (aleph2In M.carrier) f)
    (hX₀M : X₀ ∈ M.carrier) (hX₀sz : HasInjectionIn M.carrier X₀ (aleph1In M.carrier))
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) (hαO : α.IsOrdinal) :
    let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
    ∃ B₀ θ K₀ a : ZFSet.{u},
      B₀ ∈ M.carrier ∧ IsCardinalIn M.carrier B₀ ∧
      Pane M.carrier θ K₀ ∧
      X₀ ⊆ K₀ ∧ f ∈ K₀ ∧ aleph2In M.carrier ∈ K₀ ∧
      HasInjectionIn M.carrier K₀ (aleph1In M.carrier) ∧
      a = K₀ ∩ aleph2In M.carrier ∧ a ∈ aleph2In M.carrier ∧
      Limit a ∧ ¬ Short M.carrier a ∧ (∀ j ∈ a, apply f j ∈ a) ∧
      iterPowProd M.carrier B₀ 6 ∈ space M.carrier θ ∧
      (Size (M.extend R hg).carrier θ →
        vStageIn (M.extend R hg).carrier α ∈ space (M.extend R hg).carrier θ) ∧
      (Fits R θ ∧
        ∀ G' (hg' : IsGeneric R G'),
          let N := M.extend R hg'
          let L := sd.toSource.layout hg'
          let hκδ := sd.toSource.last hg'
          Size N.carrier θ ∧ Fits (L.hor hκδ) θ ∧
          ∀ H (hH : IsGeneric (L.hor hκδ) H),
            let W := L.world hH
            Size W.carrier θ ∧ Fits (L.order hH) θ ∧
            ∀ J (hJ : IsGeneric (L.order hH) J),
              let U := W.extend (L.order hH) hJ
              letI : TransitiveModel U.carrier := U.model
              Size U.carrier θ ∧
              powersetIn U.carrier (binPairs U.carrier) ∈ space U.carrier θ ∧
              powersetIn U.carrier (ZFSet.prod (binPairs U.carrier) ZFSet.omega) ∈
                space U.carrier θ) := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨γ_hor, hγhM, hγhO, hγh⟩ := exists_ground_hor_tc_bound sd
  obtain ⟨γ_ord, hγoM, hγoO, hγo⟩ := exists_ground_order_tc_bound sd
  let N₁ := M.extend R hg
  let : TransitiveModel N₁.carrier := N₁.model
  have hαN₁ : α ∈ N₁.carrier := subset_genericExtension _ hg.one_mem hαM
  let β_α := cardIn N₁.carrier (vStageIn N₁.carrier α)
  have hβαN : β_α ∈ N₁.carrier := cardIn_mem (vStageIn_mem hαN₁)
  have hβαM : β_α ∈ M.carrier := ord_mem_ground M R hg hβαN (isOrdinal_cardIn (vStageIn_mem hαN₁))
  let U_base := ZFSet.omega.{u} ∪ aleph2In M.carrier ∪ tc R.P ∪ γ_hor ∪ γ_ord ∪ β_α
  have hUbM : U_base ∈ M.carrier :=
    union_mem (union_mem (union_mem (union_mem (union_mem omega_mem aleph2In_mem)
      (tc_mem R.P_mem)) hγhM) hγoM) hβαM
  let B₀ := cardIn M.carrier U_base
  have hB₀M : B₀ ∈ M.carrier := cardIn_mem hUbM
  have hB₀Card : IsCardinalIn M.carrier B₀ := isCardinalIn_cardIn hUbM
  have hinj_U {x : ZFSet.{u}} (hxM : x ∈ M.carrier) (hxU : x ⊆ U_base) :
      HasInjectionIn M.carrier x B₀ :=
    hasInjectionIn_trans hxM hUbM hB₀M (hasInjectionIn_of_subset hxM hxU)
      (hasInjectionIn_cardIn hUbM)
  have hsub_card_B0 {x : ZFSet.{u}} (hxM : x ∈ M.carrier) (hxC : IsCardinalIn M.carrier x)
      (hxU : x ⊆ U_base) : x ⊆ B₀ := by
    by_contra hns
    have hlt : B₀ ∈ x := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hB₀Card.1 hxC.1 with h | rfl | h
      · exact h
      · exact (hns subset_rfl).elim
      · exact (hns (hB₀Card.1.subset_of_mem h)).elim
    exact hxC.2 B₀ hlt (hinj_U hxM hxU)
  have hB₀2 : aleph2In M.carrier ⊆ B₀ :=
    hsub_card_B0 aleph2In_mem isCardinalIn_aleph2In fun _ h ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))))))))
  have hB₀W : ZFSet.omega.{u} ⊆ B₀ :=
    fun _ hx ↦ hB₀2 (isOrdinal_aleph2In.mem_trans (omega_subset_aleph1In hx) aleph1In_mem_aleph2In)
  have hR_B : HasInjectionIn M.carrier (tc R.P) B₀ :=
    hinj_U (tc_mem R.P_mem) fun _ h ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_union.mpr (.inr h)))))))
  have hγh_B : HasInjectionIn M.carrier γ_hor B₀ :=
    hinj_U hγhM fun _ h ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))))
  have hγo_B : HasInjectionIn M.carrier γ_ord B₀ :=
    hinj_U hγoM fun _ h ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))
  have hβα_B : HasInjectionIn M.carrier β_α B₀ :=
    hinj_U hβαM fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨θ, K₀, a, hPane, hiterM, hX₀K, hfK, hκK, hKsz, ha_eq, haκ, ha_lim, ha_ns, ha_cl⟩ :=
    exists_pane_long_limit hfM hf_func hX₀M hX₀sz (iterPowProd_mem hB₀M 6)
  have hθM : Size M.carrier θ := hPane.toSize
  have hbounds := iterPow_three_step_bounds sd hB₀M hB₀Card hB₀W hB₀2 hR_B
    hγhM hγoM hγhO hγoO hγh_B hγo_B hγh hγo hθM hiterM
  refine ⟨B₀, θ, K₀, a, hB₀M, hB₀Card, hPane, hX₀K, hfK, hκK, hKsz, ha_eq, haκ, ha_lim,
    ha_ns, ha_cl, hiterM, fun hθN₁ ↦ ?_, hbounds⟩
  have hsub_MN₁ : M.carrier ⊆ N₁.carrier := subset_genericExtension R hg.one_mem
  have hiterN₁ : iterPowProd M.carrier B₀ 6 ∈ space N₁.carrier θ := by
    obtain ⟨h6M, μ, hμθ, hμi⟩ := (mem_heredCardLtIn hθM.mem hθM.regular.1).mp hiterM
    exact (mem_heredCardLtIn hθN₁.mem hθN₁.regular.1).mpr
      ⟨hsub_MN₁ h6M, μ, hμθ, HasInjectionIn.in_larger_model hμi hsub_MN₁⟩
  refine mem_space_of_transitive_card_inj hsub_MN₁ hθN₁ hB₀M (vStageIn_mem hαN₁)
    (fun y hy x hx ↦ (mem_vStageIn_iff hαN₁ hαO).mpr
      ⟨TransitiveModel.trans (TransitiveModel.trans (vStageIn_mem hαN₁) hy) hx,
        lt_trans (ZFSet.rank_lt_of_mem hx) ((mem_vStageIn_iff hαN₁ hαO).mp hy).2⟩)
    (HasInjectionIn.in_larger_model hβα_B hsub_MN₁) hiterN₁

end TopologyByExample.Forcing.CaptureFinal
