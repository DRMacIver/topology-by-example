/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.GoodCutModel
public import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Elementary generic extensions `N[G]` and `T₀`-generic pattern filters

Connects `GoodCutModel` (`GoodCutModel.lean`) with
`elemSubmodel_generic_extension` (`Iteration/CountableSupport.lean`) to
formalize the exact `GoodCutModel` → `N = M₀[s.G]` → `T₀`-generic pattern
filter `gm.threadsFilter` layer of
`notes/forcing/eight-models/extensions.md` lines 59–74:

1. `GoodCutModel.isNGenericIn`: `gm.q` is `(gm.M₀, prep hκ true)`-generic in
   `s.ground.carrier` (direct proof from `gm.master`).
2. `GoodCutModel.middleSubmodel`: `N := genericSubmodel (prep hκ true) gm.M₀ s.G`.
3. `GoodCutModel.middleSubmodel_elem`: `N` is a countable elementary submodel of
   `H(θ)^{s.middle}` inside `s.middle.carrier` (via
   `elemSubmodel_generic_extension`).
4. `GoodCutModel.threadsFilter`: the pattern filter
   `{ u | u ∈ (threads s.generic).P ∧ u ∈ N ∧ u ⊆ gm.t }`, proved to be a
   directed, upward-closed filter inside `(threads s.generic).P ∩ N` via
   `CapturePatterns.mem_anchors_of_coherent`.
5. `GoodCutModel.check_mem_M₀` and `GoodCutModel.M₀_subset_middleSubmodel`:
   every element of `gm.M₀` belongs to `gm.middleSubmodel` (since `check ∅ x`
   is uniquely defined inside `H(θ)`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide CaptureTheta ZFFormula

namespace GoodCutModel

variable {s : WideSource.{u}} {θ : ZFSet.{u}} (gm : GoodCutModel s θ)

/-- `gm.q` is `(gm.M₀, prep aleph2In_mem true)`-generic inside `s.ground.carrier`. -/
theorem isNGenericIn :
    IsNGenericIn s.ground.carrier (prep (aleph2In_mem (M := s.ground.carrier)) true)
      gm.M₀ gm.q := by
  let hκ := aleph2In_mem (M := s.ground.carrier)
  let P_prep := prep hκ true
  let Q_dist := distinguished hκ
  let H := heredCardLtIn s.ground.carrier θ
  have hHTrans : H.IsTransitive := heredCardLtIn_isTransitive gm.theta_mem gm.theta_reg.1
  refine ⟨gm.marked.family, fun D hDM₀ _ hDDense u huq ↦ ?_⟩
  let E' := ZFSet.sep (fun p ↦ ∃ a ∈ D, ∃ t ∈ s.ground.carrier, p = ZFSet.pair a t) Q_dist.P
  have hE'_m : E' ∈ s.ground.carrier := by
    have _ := TransitiveModel.trans (heredCardLtIn_mem gm.theta_mem) (gm.M₀_elem.2.2.1 hDM₀)
    exact sep_mem_of_definable (by zfdef) Q_dist.P_mem
  have hE'_H : E' ∈ H :=
    subset_mem_heredCardLtIn_of_mem gm.theta_mem gm.theta_reg.1 hE'_m
      (gm.M₀_elem.2.2.1 gm.dist_P_mem) ZFSet.sep_subset
  have hE'_M₀ : E' ∈ gm.M₀ := by
    let φ : ZFFormula := .ex (.and (.mem 0 2) (.ex (isPair 1 0 2)))
    have h0_M₀ : (∅ : ZFSet.{u}) ∈ gm.M₀ :=
      elemSubmodel_empty_mem gm.theta_mem gm.theta_reg gm.omega_mem_theta
        gm.M₀_elem.2.2 ⟨D, hDM₀⟩
    refine elemSubmodel_sep_mem gm.M₀_elem.2.2 hHTrans (φ := φ)
      (ρ := envCons D (fun _ ↦ ∅))
      (fun i ↦ by cases i with | zero => exact hDM₀ | succ _ => exact h0_M₀)
      gm.dist_P_mem hE'_H ZFSet.sep_subset fun r hr ↦ ?_
    have hrH : r ∈ H := hHTrans _ (gm.M₀_elem.2.2.1 gm.dist_P_mem) hr
    have hDH : D ∈ H := gm.M₀_elem.2.2.1 hDM₀
    rw [ZFSet.mem_sep]
    simp only [φ, realize_ex, realize_and, realize_mem, Set.mem_ofPred_eq,
      envCons_zero, envCons_succ]
    refine ⟨fun ⟨_, a, haD, t, _, heq⟩ ↦ ?_, fun ⟨a, haH, haD, t, htH, hp⟩ ↦ ?_⟩
    · have haH : a ∈ H := hHTrans D hDH haD
      have htH : t ∈ H :=
        hHTrans _ (hHTrans _ (heq ▸ hrH) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_pair.mpr (.inr rfl))
      exact ⟨a, haH, haD, t, htH,
        (realize_isPair (M := { z | z ∈ H }) (fun _ _ hx hy ↦ hHTrans _ hx hy)
          (x := 1) (y := 0) (p := 2)
          (ρ := envCons t (envCons a (envCons r (envCons D (fun _ ↦ ∅))))) hrH).mpr heq⟩
    · exact ⟨hr, a, haD, t, TransitiveModel.trans (heredCardLtIn_mem gm.theta_mem) htH,
        (realize_isPair (M := { z | z ∈ H }) (fun _ _ hx hy ↦ hHTrans _ hx hy)
          (x := 1) (y := 0) (p := 2)
          (ρ := envCons t (envCons a (envCons r (envCons D (fun _ ↦ ∅))))) hrH).mp hp⟩
  have hE'_dense : Q_dist.IsDense E' := by
    intro p hp
    obtain ⟨a, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (marked_sub hκ true hp)
    have hm : Marked hκ a t true := mem_marked.mp hp
    have hins_le : P_prep.Le (insert t a) a := insert_prep hm.family hm.assignment hm.coherent
    obtain ⟨b, hbD, hb_ins⟩ := hDDense (insert t a) hins_le.mem_left
    have hba : a ⊆ b := fun _ h ↦ (prep_le.mp hb_ins).2.2 (ZFSet.mem_insert_of_mem _ h)
    have htb_in : t ∈ b := (prep_le.mp hb_ins).2.2 (ZFSet.mem_insert _ _)
    obtain ⟨tb, -, htb_m⟩ := exists_marked_of_prep hκ hb_ins.mem_left
    have hcoh : Coherent t tb := (htb_m.coherent t htb_in).symm
    obtain ⟨t', ht'_a, htt', ht'_m⟩ := exists_marked_override hκ htb_m hm.assignment hcoh
    refine ⟨ZFSet.pair b t',
      ZFSet.mem_sep.mpr
        ⟨mem_marked.mpr ht'_m, b, hbD, t', ((mem_assignments hκ).mp ht'_a).1, rfl⟩,
      (marked_le ht'_m hm).mpr ⟨hba, htt'⟩⟩
  obtain ⟨r, hrE', hrM₀, hqr⟩ := gm.master E' hE'_M₀ hE'_dense
  obtain ⟨_, a, haD, t', -, rfl⟩ := ZFSet.mem_sep.mp hrE'
  have haM₀ : a ∈ gm.M₀ :=
    (elemSubmodel_pair_proj_mem gm.theta_mem gm.theta_reg gm.M₀_elem.2.2 hrM₀).1
  have hqa : P_prep.Le gm.q a :=
    prep_le.mpr ⟨gm.marked.family, (mem_marked.mp (distinguished_le.mp hqr).2.1).family,
      ((marked_le gm.marked (mem_marked.mp (distinguished_le.mp hqr).2.1)).mp hqr).1⟩
  exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haM₀⟩, u, huq.mem_left,
    P_prep.le_refl u huq.mem_left, huq.trans hqa⟩

/-- The generic extension submodel `N := M₀[s.G]` inside `s.middle`. -/
def middleSubmodel : ZFSet.{u} :=
  genericSubmodel (prep (aleph2In_mem (M := s.ground.carrier)) true) gm.M₀ s.G

/-- `gm.middleSubmodel` is a countable elementary submodel of `H(θ)^{s.middle}`
whenever `prep.P, prep.le ∈ gm.M₀` and `𝒫^{s.ground}(prep.P) ∈ H(θ)^{s.ground}`. -/
theorem middleSubmodel_elem
    (hPowH : TransitiveModel.powersetIn s.ground.carrier
      (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈
        heredCardLtIn s.ground.carrier θ)
    (hPN : (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈ gm.M₀)
    (hLeN : (prep (aleph2In_mem (M := s.ground.carrier)) true).le ∈ gm.M₀) :
    IsCountableElemSubmodel s.middle.carrier gm.middleSubmodel
      (heredCardLtIn s.middle.carrier θ) :=
  elemSubmodel_generic_extension s.ground
    (prep (aleph2In_mem (M := s.ground.carrier)) true)
    gm.theta_mem gm.theta_reg gm.omega_mem_theta hPowH gm.M₀_elem hPN hLeN
    gm.isNGenericIn s.generic gm.q_mem_G

/-- The pattern filter on `threads s.generic` induced by `gm.t` over `gm.middleSubmodel`. -/
def threadsFilter : Set ZFSet.{u} :=
  { u | u ∈ (threads s.generic).P ∧ u ∈ gm.middleSubmodel ∧ u ⊆ gm.t }

/-- Membership in `gm.threadsFilter`. -/
theorem mem_threadsFilter {u : ZFSet.{u}} :
    u ∈ gm.threadsFilter ↔ u ∈ (threads s.generic).P ∧ u ∈ gm.middleSubmodel ∧ u ⊆ gm.t :=
  Iff.rfl

/-- `∅ ∈ gm.middleSubmodel` (since `val s.G ∅ = ∅` and `∅ ∈ gm.M₀`). -/
theorem empty_mem_middleSubmodel : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel := by
  let P_prep := prep (aleph2In_mem (M := s.ground.carrier)) true
  have h0M₀ : (∅ : ZFSet.{u}) ∈ gm.M₀ :=
    elemSubmodel_empty_mem gm.theta_mem gm.theta_reg gm.omega_mem_theta
      gm.M₀_elem.2.2 ⟨gm.dist_P_mem |> fun _ ↦ (distinguished _).P, gm.dist_P_mem⟩
  exact (mem_genericSubmodel_iff P_prep s.generic.one_mem).mpr
    ⟨∅, h0M₀, isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      ZFSet.ext fun z ↦ ⟨fun h ↦ by
        obtain ⟨_, _, hmem, _, _⟩ := mem_val.mp h
        exact (ZFSet.notMem_empty _ hmem).elim,
      fun h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

/-- `gm.threadsFilter` is a downward-directed, upward-closed filter inside
`(threads s.generic).P ∩ gm.middleSubmodel` (using `mem_anchors_of_coherent`). -/
theorem threadsFilter_filter
    (hPowH : TransitiveModel.powersetIn s.ground.carrier
      (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈
        heredCardLtIn s.ground.carrier θ)
    (hPN : (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈ gm.M₀)
    (hLeN : (prep (aleph2In_mem (M := s.ground.carrier)) true).le ∈ gm.M₀)
    (hθRegM : IsRegularCardinalIn s.middle.carrier θ) :
    (∀ u ∈ gm.threadsFilter, u ∈ (threads s.generic).P ∧ u ∈ gm.middleSubmodel) ∧
    (∅ : ZFSet.{u}) ∈ gm.threadsFilter ∧
    (∀ {u v}, u ∈ gm.threadsFilter → v ∈ (threads s.generic).P → v ∈ gm.middleSubmodel →
      (threads s.generic).Le u v → v ∈ gm.threadsFilter) ∧
    (∀ {u v}, u ∈ gm.threadsFilter → v ∈ gm.threadsFilter →
      ∃ w ∈ gm.threadsFilter, (threads s.generic).Le w u ∧ (threads s.generic).Le w v) := by
  have hN := gm.middleSubmodel_elem hPowH hPN hLeN
  have hθm : θ ∈ s.middle.carrier :=
    subset_genericExtension _ s.generic.one_mem gm.theta_mem
  have h0_mem : (∅ : ZFSet.{u}) ∈ (threads s.generic).P := (threads s.generic).one_mem_P
  refine ⟨fun u hu ↦ ⟨hu.1, hu.2.1⟩,
    ⟨h0_mem, gm.empty_mem_middleSubmodel, ZFSet.empty_subset _⟩,
    fun hu hvP hvN hle ↦ ⟨hvP, hvN, (System.le_iff.mp hle).2.2.trans hu.2.2⟩,
    fun {u v} hu hv ↦ ?_⟩
  have hκ := aleph2In_mem (M := s.ground.carrier)
  have hu_a : u ∈ anchors s.generic := (threads_P s.generic) ▸ hu.1
  have hv_a : v ∈ anchors s.generic := (threads_P s.generic) ▸ hv.1
  have h_sub : u ∪ v ⊆ gm.t := fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hu.2.2 ·) (hv.2.2 ·)
  have h_t_a : gm.t ∈ anchors s.generic := gm.t_mem_anchors
  have hu_p := (mem_assignments hκ).mp (anchors_sub s.generic hu_a)
  have hv_p := (mem_assignments hκ).mp (anchors_sub s.generic hv_a)
  have ht_p := (mem_assignments hκ).mp (anchors_sub s.generic h_t_a)
  have huv_m : u ∪ v ∈ s.ground.carrier := union_mem hu_p.1 hv_p.1
  have huv_fn : IsFunction (u ∪ v) :=
    ⟨fun z hz ↦ ht_p.2.2.1.1 z (h_sub hz),
     fun k x y hx hy ↦ ht_p.2.2.1.2 k x y (h_sub hx) (h_sub hy)⟩
  have hdom_uv : dom (u ∪ v) = dom u ∪ dom v := ZFSet.ext fun k ↦ by
    simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, hy⟩ ↦ hy.elim (fun h ↦ .inl ⟨y, h⟩) (fun h ↦ .inr ⟨y, h⟩),
      fun h ↦ h.elim (fun ⟨y, hy⟩ ↦ ⟨y, .inl hy⟩) (fun ⟨y, hy⟩ ↦ ⟨y, .inr hy⟩)⟩
  have huv_ass : u ∪ v ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true :=
    (mem_assignments hκ).mpr
      ⟨huv_m, fun z hz ↦ ht_p.2.1 (h_sub hz), huv_fn,
       hdom_uv ▸ isCountableIn_union (dom_mem hu_p.1) (dom_mem hv_p.1) hu_p.2.2.2 hv_p.2.2.2⟩
  have huv_a : u ∪ v ∈ anchors s.generic :=
    mem_anchors_of_coherent huv_ass fun r hr ↦
      ((generic_system s.generic).coh gm.t h_t_a r hr).mono h_sub fun _ h ↦ h
  have huv_P : u ∪ v ∈ (threads s.generic).P := (threads_P s.generic).symm ▸ huv_a
  refine ⟨u ∪ v, ⟨huv_P,
    elemSubmodel_union_mem hθm hθRegM gm.omega_mem_theta hN.2.2 hu.2.1 hv.2.1, h_sub⟩,
    System.le_iff.mpr ⟨huv_P, hu.1, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    System.le_iff.mpr ⟨huv_P, hv.1, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

end GoodCutModel

end TopologyByExample.Forcing.CaptureWideModels
