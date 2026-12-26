/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Approximation
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.HechlerIteration.Cond
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.SubOstaszewski.Preserve
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.TreePoset.Promise
import all TopologyByExample.Forcing.Iteration.CountableSupport
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Limits of finite support iterations which keep approximation systems tight

An approximation system which is tight at all stages before a limit stage of a finite support
iteration is tight at this stage. Let `K` be a countable elementary submodel of height `δ`, and let
`r` be a condition which puts an object `o` through `(δ, t)` into the named set. The part of the
domain of `r` in `K` is bounded by a stage `k` in `K`. In the extension by the stage `k`, whose
generic filter contains the restriction of `r`, the set of objects which can still be put into the
named set is tight. So the submodel has a condition `s` with restriction in the filter which puts an
object approximating `(δ, t)` into the set. The domains of `r` and `s` are disjoint above `k`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PPointLimit Runs Approximation SubOstaszewski

/-- In a ccc poset each condition is generic for the countable elementary submodels. -/
theorem HasCCC.isNGenericIn {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {θ N q : ZFSet.{u}} (hccc : HasCCC V Q) (hm : Model V θ N) (hP : Q.P ∈ N) (hle : Q.le ∈ N)
    (hq : q ∈ Q.P) : IsNGenericIn V Q N q := by
  refine ⟨hq, fun D hDN hDs hD r hr ↦ ?_⟩
  obtain ⟨A, hAN, hA, hAD⟩ :=
    elemSubmodel_exists_maxAntichain_in hm.mem hm.regular hm.elem.2.2 Q hP hle hDN hDs hD
  obtain ⟨a, ha, hc⟩ := hA.2 r hr.mem_left
  exact ⟨a, ZFSet.mem_inter.mpr ⟨hAD ha,
    hm.countable_subset hAN (hccc A (hm.trans hAN) hA.1) ha⟩, hc⟩

namespace Book

variable {M : CTM.{u}} {B : Book M} {α θ N J O C L R D k t : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The part of the domain of a condition in a submodel is bounded by a stage in the submodel. -/
private theorem exists_stage_above (hα : B.Index α) (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α)
    (hm : Model M.carrier θ N) (hαN : α ∈ N) {r : ZFSet.{u}} (hr : r ∈ fsDomain M.carrier α) :
    ∃ k ∈ N, k ∈ α ∧ ∀ γ ∈ dom r, γ ∈ N → γ ∈ k := by
  have hαo := B.index_ordinal hα
  have hf : {γ | γ ∈ dom r}.Finite := by
    obtain ⟨hr, -, -, h⟩ := (mem_fsDomain (B.index_mem hα)).mp hr
    exact CohenSymmetry.finite_out h
  suffices h : ∀ s : Set ZFSet.{u}, s.Finite → (∀ γ ∈ s, γ ∈ α) →
      ∃ k ∈ N, k ∈ α ∧ ∀ γ ∈ s, γ ∈ N → γ ∈ k from
    h _ hf fun γ hγ ↦ FSCond.mem_dom_or_lt hα hr hγ
  intro s hs
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    intro _
    obtain ⟨k, hk, hkα⟩ := hm.pick hαN (by
      by_contra! hn
      exact h0 ((ZFSet.eq_empty _).mpr hn))
    exact ⟨k, hk, hkα, fun _ h ↦ h.elim⟩
  | @insert γ s _ _ ih =>
    intro hs
    obtain ⟨k, hk, hkα, h⟩ := ih fun γ h ↦ hs γ (.inr h)
    by_cases hγ : γ ∈ N
    · obtain ⟨k', hk', hkα', hγk⟩ := hm.witness hαN (PureDelta0.mem 1 0) [γ] (by simpa using hγ)
        (P := fun k ↦ γ ∈ k) (fun _ _ ↦ Iff.rfl)
        ⟨_, hlim γ (hs γ (.inl rfl)), ZFSet.mem_insert _ _⟩
      rcases (hαo.mem hkα).mem_trichotomous (hαo.mem hkα') with hlt | rfl | hlt
      · refine ⟨k', hk', hkα', fun x hx hxN ↦ hx.elim (fun hx ↦ hx ▸ hγk) fun hx ↦ ?_⟩
        exact (hαo.mem hkα').isTransitive.mem_trans (h x hx hxN) hlt
      · exact ⟨k, hk, hkα, fun x hx hxN ↦ hx.elim (fun hx ↦ hx ▸ hγk) (h x · hxN)⟩
      · refine ⟨k, hk, hkα, fun x hx hxN ↦ hx.elim (fun hx ↦ hx ▸ ?_) (h x · hxN)⟩
        exact (hαo.mem hkα).isTransitive.mem_trans hγk hlt
    · exact ⟨k, hk, hkα, fun x hx hxN ↦ hx.elim (fun hx ↦ (hγ (hx ▸ hxN)).elim) (h x · hxN)⟩

/-- The submodels contain the posets of the earlier stages. -/
private theorem stage_mem_model (hα : B.Index α) (hk : B.Index k) (hs : k ⊆ α)
    (hm : Model M.carrier θ N) (hP : (B.poset hα).P ∈ N) (hle : (B.poset hα).le ∈ N) (hkN : k ∈ N) :
    (B.poset hk).P ∈ N ∧ (B.poset hk).le ∈ N := by
  have hαM := B.index_mem hα
  have hkM := B.index_mem hk
  have hP' : (B.poset hk).P ∈ N := by
    have he : (B.poset hk).P = ZFSet.sep (fun p ↦ dom p ⊆ k) (B.poset hα).P := by
      ext p
      rw [ZFSet.mem_sep]
      exact mem_fsDomain_iff_dom_subset hkM hαM hs
    rw [he]
    exact hm.sep hP (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)) [k] (by simpa using hkN)
      fun _ _ ↦ Iff.rfl
  refine ⟨hP', ?_⟩
  have he : (B.poset hk).le = ZFSet.sep (· ∈ (B.poset hα).le)
      (ZFSet.prod (B.poset hk).P (B.poset hk).P) := by
    ext z
    rw [ZFSet.mem_sep]
    refine ⟨fun hz ↦ ?_, fun ⟨hz, hz'⟩ ↦ ?_⟩
    · have hz' := (B.poset hk).le_subset hz
      refine ⟨hz', ?_⟩
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz'
      exact (fsIter_le_iff_of_mem hα hk hs hp hq).mpr hz
    · obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
      exact (fsIter_le_iff_of_mem hα hk hs hp hq).mp hz'
  rw [he]
  exact hm.sep (TreePoset.model_prod_mem hm hP' hP') (PureDelta0.mem 0 1) [(B.poset hα).le]
    (by simpa using hle) fun _ _ ↦ Iff.rfl

/-- A condition which puts an object through `(δ, t)` into the set is compatible with one which puts
an object approximating `(δ, t)` into it. -/
private theorem exists_compat (hα : B.Index α) (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α)
    (h : IsApprox M.carrier J O C L R)
    (ih : ∀ k ∈ α, ∀ (hk : B.Index k) K (hK : IsGeneric (B.poset hk) K),
      IsTight (M.extend _ hK).carrier J O L R) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (B.poset hα).P ∈ heredCardLtIn M.carrier θ) (hαN : α ∈ N)
    (hP : (B.poset hα).P ∈ N) (hLe : (B.poset hα).le ∈ N) (hJN : J ∈ N) (hON : O ∈ N) (hCN : C ∈ N)
    (hLN : L ∈ N) (hRN : R ∈ N) (hDN : D ∈ N) {r o : ZFSet.{u}} (hr : r ∈ (B.poset hα).P)
    (ho : o ∈ O) (ht : t ∈ J) (hro : ZFSet.pair r o ∈ D)
    (hoR : Tr R o (Model.height M.carrier N) t) :
    ∃ s ∈ (B.poset hα).P, ∃ o' ∈ O, ZFSet.pair s o' ∈ D ∧ Tr L o' (Model.height M.carrier N) t ∧
      (B.poset hα).Compat r s := by
  obtain ⟨k, hkN, hkα, hkr⟩ := exists_stage_above hα h0 hlim hm hαN hr
  have hk := B.index_of_mem hα hkα
  have hs := B.subset_of_mem hα hkα
  obtain ⟨hPk, hLk⟩ := stage_mem_model hα hk hs hm hP hLe hkN
  have hsubP : (B.poset hk).P ⊆ (B.poset hα).P := domain_mono hα hk hs
  have hpowk : powersetIn M.carrier (B.poset hk).P ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 (powersetIn_mem (B.poset hk).P_mem) hpow
      fun x hx ↦ by
        obtain ⟨hx, hxs⟩ := (mem_powersetIn (B.poset hk).P_mem).mp hx
        exact (mem_powersetIn (B.poset hα).P_mem).mpr ⟨hx, hxs.trans hsubP⟩
  have hrk : restrict r k ∈ (B.poset hk).P := restrict_mem_domain hα hk hs hr
  obtain ⟨K, hK, hrK⟩ := exists_generic M (B.poset hk) hrk
  have hccc := fsIter_hasCCC M B.mem B.func _ hk
  have hone := (B.poset hk).one_mem_P
  have hoN : (B.poset hk).one ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  have hq : IsNGenericIn M.carrier (B.poset hk) N (B.poset hk).one :=
    hccc.isNGenericIn hm hPk hLk hone
  have hqK := hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have hsub {z : ZFSet.{u}} (hz : z ∈ M.carrier) : z ∈ (M.extend _ hK).carrier :=
    subset_genericExtension _ hK.one_mem hz
  have hE := NoNewReals.model_extend hK h1 hm hPk hLk hpowk hq hqK
  let E := genericSubmodel (B.poset hk) N K
  have hNE {z : ZFSet.{u}} (hz : z ∈ N) : z ∈ E :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_, hm.check_mem hoN hz,
      isName_check (B.poset hk).one_mem_P z, val_check hK.one_mem z⟩
  have hground {z A : ZFSet.{u}} (hz : z ∈ E) (hA : A ∈ N) (hzA : z ∈ A) : z ∈ N := by
    obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff _ hK.one_mem).mp hz
    exact genericSubmodel_val_mem_ground M _ hm.mem hm.regular hm.omega hpowk hm.elem hPk hLk hoN hA
      hτ hτn hq hK hqK hzA
  have hGE : genericSet (B.poset hk) K ∈ E := (mem_genericSubmodel_iff _ hK.one_mem).mpr
    ⟨_, NoNewReals.gDot_mem_model hm hoN hPk, isName_gDot (B.poset hk).one_mem_P,
      val_gDot hK.toIsFilter⟩
  -- the objects which can still be put into the set
  let F (v s : ZFSet.{u}) := ZFSet.pair s v ∈ D ∧ ∃ u ∈ genericSet (B.poset hk) K, u = restrict s k
  let W := ZFSet.sep (fun v ↦ ∃ s ∈ (B.poset hα).P, F v s) O
  have hW : W ∈ E := hE.sep (hNE hON) (.bex 1 ((PureDelta0.pair_mem 0 1 3).and
    (.bex 4 (pureDelta0_isRestrict 0 1 6)))) [(B.poset hα).P, D, genericSet (B.poset hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl)
      exacts [hNE hP, hNE hDN, hGE, hNE hkN]) fun _ _ ↦ Iff.rfl
  have hWO : W ⊆ O := ZFSet.sep_subset
  obtain ⟨γ, hγE, hγ⟩ := exists_good_mem hE (hNE hJN) (hNE hLN) (hNE hRN) hW
    (ih k hkα hk K hK W (hE.trans hW) hWO)
  obtain ⟨hγE, hγ1⟩ := ZFSet.mem_inter.mp hγE
  rw [h1] at hγ1
  have hγN : γ ∈ N := hground hγE (hm.aleph1 hP) hγ1
  have hδ := hm.height_mem
  have hγδ : γ ∈ Model.height M.carrier N := ZFSet.mem_inter.mpr ⟨hγN, hγ1⟩
  obtain ⟨t', ht', hR', hL'⟩ := h.restrict _ hδ γ hγδ t ht
  obtain ⟨o', hoW, hoL⟩ := hγ t' ht' ⟨o, ZFSet.mem_sep.mpr ⟨ho, r, hr, hro, _,
    (mem_genericSet hK.subset).mpr hrK, rfl⟩, hR' o ho hoR⟩
  obtain ⟨ho', hs'⟩ := ZFSet.mem_sep.mp hoW
  have hoN' : o' ∈ N := h.mem_model hm hON hCN ho' hγ1
    ((isOrdinal_aleph1In.mem hδ).isTransitive _ hγδ) ht' hoL
  obtain ⟨s, hsE, hsP, hso, u, hu, rfl⟩ := hE.witness (hNE hP) (P := F o')
    ((PureDelta0.pair_mem 0 1 2).and (.bex 3 (pureDelta0_isRestrict 0 1 5)))
    [o', D, genericSet (B.poset hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl)
      exacts [hNE hoN', hNE hDN, hGE, hNE hkN]) (fun _ _ ↦ Iff.rfl) hs'
  have hsN := hground hsE hP hsP
  -- the domain of `s` is a subset of the submodel
  have hsd : dom s ⊆ N := by
    obtain ⟨hsM, -, -, hsf⟩ := (mem_fsDomain (B.index_mem hα)).mp hsP
    exact hm.countable_subset (TreePoset.model_dom_mem hm hsN) (isCountableIn_of_isFiniteIn
      (dom_mem hsM) hsf)
  obtain ⟨w, hw, hw1, hw2⟩ := hK.directed hrK ((mem_genericSet hK.subset).mp hu)
  exact ⟨s, hsP, o', ho', hso, hL' o' ho' hoL, FSCond.compat_of_restrict (hb := B.mem)
    (hbf := B.func) (hα := hα) hs hk hr hsP
      (fun γ hγ ↦ hkr γ (ZFSet.mem_inter.mp hγ).1 (hsd (ZFSet.mem_inter.mp hγ).2))
        (hK.subset hw) hw1 hw2⟩

/-- **Limit stages.** A system which is tight at all stages before a limit stage of a finite support
iteration is tight at this stage. -/
theorem isTight_limit (h : IsApprox M.carrier J O C L R) (hα : B.Index α) (h0 : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α)
    (ih : ∀ k ∈ α, ∀ (hk : B.Index k) K (hK : IsGeneric (B.poset hk) K),
      IsTight (M.extend _ hK).carrier J O L R) (hG : IsGeneric (B.poset hα) G) :
    IsTight (M.extend _ hG).carrier J O L R := by
  refine isTight_extend h hG (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hG)
    fun D hD p hp ↦ ⟨p, .refl hp, ?_⟩
  have hPm := (B.poset hα).P_mem
  obtain ⟨θ, N, hm, hN⟩ := PartitionForcing.exists_model (V := M.carrier) (xs := [(B.poset hα).P,
    (B.poset hα).le, powersetIn M.carrier (B.poset hα).P, J, O, C, L, R, D, α]) (by
      simp [hPm, h.label_mem, h.obj_mem, h.list_mem, h.left_mem, h.right_mem, hD.mem,
        (B.poset hα).le_mem, powersetIn_mem hPm, B.index_mem hα])
  refine ⟨_, hm.height_mem, fun t ht r _ ↦ ?_⟩
  by_cases hr : ∃ r', (B.poset hα).Le r' r ∧ ∃ o ∈ O, Tr R o (Model.height M.carrier N) t ∧
      ZFSet.pair r' o ∈ D
  · obtain ⟨r', hr', o, ho, hoR, hro⟩ := hr
    obtain ⟨s, -, o', ho', hso, hoL, w, -, hw, hw'⟩ := exists_compat (D := D) hα h0 hlim h ih hm
      (hm.hered (hN _ (by simp))) (hN _ (by simp)) (hN _ (by simp)) (hN _ (by simp))
      (hN _ (by simp)) (hN _ (by simp)) (hN _ (by simp)) (hN _ (by simp)) (hN _ (by simp))
      (hN _ (by simp)) hr'.mem_left ho ht hro hoR
    exact ⟨w, hw.trans hr', .inl ⟨o', ho', hoL, hD.down hso hw'⟩⟩
  · exact ⟨r, .refl (ForcingPoset.Le.mem_left ‹_›), .inr fun r' hr' o ho hoR hro ↦
      hr ⟨r', hr', o, ho, hoR, hro⟩⟩

end Book

end TopologyByExample.Forcing
