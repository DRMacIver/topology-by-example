/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Force
public import TopologyByExample.Forcing.FanGuides.Success
public import TopologyByExample.Forcing.Proper.GenericSubmodel
import TopologyByExample.Forcing.LadderRows.OffIteration
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PPoint.LimitMaster

/-!
# Transferring predictions to the generic extension

Suppose a master condition preserves the predicted guide. A triple of names in the
submodel cannot witness failure in every generic extension containing that condition.
The height is unchanged and the guide now handles the interpretations of all three names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise PPointLimit

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {A H R γ T K θ g D Φ r : ZFSet.{u}}

/-- A predicted guide together with a condition preserving it. -/
@[expose] def Master (P : ForcingPoset M.carrier) (A γ T K r : ZFSet.{u}) : Prop :=
  IsNGenericIn M.carrier P K r ∧
    ∃ b ∈ M.carrier, ∃ v ∈ M.carrier, apply T (Model.height M.carrier K) = ZFSet.pair b v ∧
      (∀ n ∈ ZFSet.omega, ZFSet.pair (insert (apply γ (apply b n)) (apply γ (apply b n)))
        (ZFSet.pair (apply b n) (apply v n)) ∈
          widthSet M.carrier A (finSubsetsIn M.carrier ZFSet.omega) γ (pools M.carrier A)) ∧
      ∀ G (hG : IsGeneric P G), r ∈ G →
        Guide (M.extend P hG).carrier (genericSubmodel P K G) A
          (widthSet M.carrier A (finSubsetsIn M.carrier ZFSet.omega) γ (pools M.carrier A))
          (fun n ↦ apply b (zfNat n)) (fun n ↦ apply v (zfNat n))

/-- A generic containing the master cannot interpret the names as a counterexample. -/
theorem Master.not_misses (hm : Model M.carrier θ K)
    (hP : P.P ∈ K) (hl : P.le ∈ K) (ho : P.one ∈ K) (hw : powersetIn M.carrier P.P ∈ K)
    (hγ : γ ∈ K) (hf : finSeqs (aleph1In M.carrier) ∈ K)
    (hg : Growth M.carrier (aleph1In M.carrier) (finSubsetsIn M.carrier ZFSet.omega) γ
      (pools M.carrier (aleph1In M.carrier)))
    (hmax : ∀ t ∈ finSeqs (aleph1In M.carrier), Maximal H R t (apply γ t))
    (hgn : g ∈ K) (hD : D ∈ K) (hΦ : Φ ∈ K)
    (hgn' : IsName P.P g) (hDn : IsName P.P D) (hΦn : IsName P.P Φ)
    (h : Master P (aleph1In M.carrier) γ T K r)
    (hG : IsGeneric P G) (hr : r ∈ G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    ¬ Misses (M.extend P hG).carrier (aleph1In M.carrier) H R γ T
      (val G g) (val G D) (val G Φ) := by
  rintro ⟨hgf, hd, hread, hbad⟩
  obtain ⟨hq, b, hb, v, hv, he, hs, hguide⟩ := h
  have hK := NoNewReals.model_extend hG h1 hm hP hl (hm.hered hw) hq hr
  have hδ := ProperIteration.height_genericSubmodel hm (hm.hered hw) hP hl ho hq hG hr h1
  have hval {τ} (ht : τ ∈ K) (hn : IsName P.P τ) : val G τ ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨τ, ht, hn, rfl⟩
  have hsub {x} (hx : x ∈ K) : x ∈ genericSubmodel P K G :=
    val_check hG.one_mem x ▸ hval (hm.check_mem ho hx) (isName_check P.one_mem_P _)
  rw [← hδ] at he
  exact hbad _ (h1 ▸ hK.height_mem) (success_of_guide hK (subset_genericExtension _ hG.one_mem)
    h1.symm hg (hsub hγ) (hsub hf) hmax hb hv he (hguide G hG hr) hs (hval hgn hgn') hgf
    (hval hD hDn) hd (hval hΦ hΦn) hread)

/-- If arbitrarily prescribed parameters can be included in a model with a master below
a given condition, the ground prediction table works in the extension. -/
theorem predicts_of_masters (hG : IsGeneric P G)
    (h1 : ∀ F (hF : IsGeneric P F), aleph1In (M.extend P hF).carrier = aleph1In M.carrier)
    (hH : H ∈ M.carrier) (hR : R ∈ M.carrier) (hT : T ∈ M.carrier)
    (hg : Growth M.carrier (aleph1In M.carrier) (finSubsetsIn M.carrier ZFSet.omega) γ
      (pools M.carrier (aleph1In M.carrier)))
    (hmax : ∀ t ∈ finSeqs (aleph1In M.carrier), Maximal H R t (apply γ t))
    (hm : ∀ p ∈ P.P, ∀ xs : List ZFSet.{u}, (∀ x ∈ xs, x ∈ M.carrier) →
      ∃ θ K r, Model M.carrier θ K ∧ (∀ x ∈ xs, x ∈ K) ∧ P.Le r p ∧
        Master P (aleph1In M.carrier) γ T K r) :
    Predicts (M.extend _ hG).carrier (aleph1In M.carrier) H R γ T := by
  intro g hgn hgf D hD hd Φ hΦ hr
  by_contra! hbad
  obtain ⟨g, hgn, hgn', rfl⟩ := hgn
  obtain ⟨D, hD, hDn, rfl⟩ := hD
  obtain ⟨Φ, hΦ, hΦn, rfl⟩ := hΦ
  obtain ⟨p, hp, hmiss⟩ := forces_miss hG aleph1In_mem hH hR hg.mem hT hgn hgn' hD hDn hΦ hΦn
    ⟨hgf, hd, hr, hbad⟩
  obtain ⟨θ, K, r, hK, hs, hle, hq⟩ := hm p (hG.subset hp)
    [P.P, P.le, P.one, powersetIn M.carrier P.P, γ, finSeqs (aleph1In M.carrier), g, D, Φ]
    (by simp [P.P_mem, P.le_mem, P.one_mem, powersetIn_mem P.P_mem, hg.mem,
      finSeqs_mem_of_mem hg.base, hgn, hD, hΦ])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hs
  obtain ⟨hP, hl, ho, hw, hγ, hf, hgnK, hDK, hΦK⟩ := hs
  obtain ⟨F, hF, hrF⟩ := exists_generic M P hle.mem_left
  exact hq.not_misses hK hP hl ho hw hγ hf hg hmax hgnK hDK hΦK hgn' hDn hΦn hF hrF (h1 F hF)
    (hmiss F hF (hF.upward hrF hle.mem_right hle))

end TopologyByExample.Forcing.FanIteration
