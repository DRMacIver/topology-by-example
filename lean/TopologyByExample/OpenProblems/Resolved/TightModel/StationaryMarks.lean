/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ClubNames

/-!
# Stationary sets of ordinals recorded by a generic filter

Master conditions recording the height on a stationary set of models
suffice. As a special case this also yields preservation of ground
stationary sets by arbitrary proper forcing.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS PartitionTight PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ K p q R i j C S δ : ZFSet.{u}}

namespace ClubNames

variable (Q : ForcingPoset V)

/-- The marking hypothesis allows an arbitrary finite list of parameters. -/
def Marks (F : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ p ∈ Q.P, ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ V) →
    ∃ θ K, Model V θ K ∧ (∀ x ∈ l, x ∈ K) ∧
      ∃ q, Q.Le q p ∧ IsNGenericIn V Q K q ∧ F (Model.height V K) q

/-- At a marked height with the dense witness property, a club is met. -/
theorem closed_hit {G : Set ZFSet.{u}} (hg : IsGeneric Q G) (hr : R ∈ V)
    (hδ : δ ∈ aleph1In V) (hq : q ∈ G) (h : Hits Q R δ q)
    (he : ∀ j, j ∈ C ↔ j ∈ aleph1In V ∧ ∃ p ∈ G, ZFSet.pair p j ∈ R) :
    ∀ i ∈ δ, ∃ j ∈ C, i ∈ j ∧ j ∈ δ := by
  intro i hi
  have hp := Q.P_mem
  have hl := Q.le_mem
  have hd := trans aleph1In_mem hδ
  have hv := trans hd hi
  let A (w : ZFSet.{u}) := ∃ j ∈ δ, i ∈ j ∧ ∃ s ∈ Q.P, Q.Le w s ∧ ZFSet.pair s j ∈ R
  have ha : Definable1 V A := by unfold A ForcingPoset.Le; zfdef
  obtain ⟨w, hw, ⟨j, hj, hij, s, hs, hws, hsj⟩, -⟩ :=
    hg.meets_definable_denseBelow hq ha (by
      intro t ht htq
      obtain ⟨w, hw, hwt, h⟩ := h _ hi t ht htq
      exact ⟨w, hw, hwt, h⟩)
  exact ⟨j, (he j).mpr ⟨isOrdinal_aleph1In.isTransitive.mem_trans hj hδ,
    s, hg.upward hw hs hws, hsj⟩, hij, hj⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- The marked ordinals meet every club in the extension. -/
theorem stationary (hg : IsGeneric P G) (hpr : IsProperIn M.carrier P)
    {F : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M.carrier F) (hm : Marks P F)
    (hs : S ⊆ aleph1In M.carrier) (hsub : ∀ δ ∈ aleph1In M.carrier, ∀ q ∈ G, F δ q → δ ∈ S) :
    IsStationaryIn (M.extend P hg).carrier S := by
  have := M.model
  have h1 := proper_preserves_aleph1 M P hpr hg
  refine ⟨h1.symm ▸ hs, fun C hC hcl ↦ ?_⟩
  unfold IsClubIn IsClubInAt at hcl
  rw [h1] at hcl
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨R, hr, he⟩ := HighDiamond.ground_relation hg ho hC hcl.1
  obtain ⟨p, hpg, hp⟩ := hits_in_filter P hg hr (by
    intro i hi
    obtain ⟨j, hj, hij⟩ := hcl.2.1 _ hi
    exact ⟨_, hcl.1 hj, hij, ((he j).mp hj).2⟩)
  let D (q : ZFSet.{u}) := ∃ δ ∈ aleph1In M.carrier, ZFSet.omega ∈ δ ∧ F δ q ∧ Hits P R δ q
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hD : Definable1 M.carrier D := by unfold D; zfdef [hd, hits_def P hr]
  obtain ⟨q, hq, ⟨δ, hδ, hwδ, hf, hhit⟩, -⟩ := hg.meets_definable_denseBelow hpg hD (by
    intro t ht htp
    obtain ⟨θ, K, H, hl, q, hqt, hgen, hf⟩ := hm t ht [P.P, P.le, R, p]
      (by simp [P.P_mem, P.le_mem, hr, trans P.P_mem (hg.subset hpg)])
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
    obtain ⟨hk, hl, hrk, hpk⟩ := hl
    exact ⟨q, hqt.mem_left, hqt, _, H.height_mem,
      ZFSet.mem_inter.mpr ⟨H.omega_mem hk, omega_mem_aleph1In⟩, hf,
      master_hits P H hk hl hrk hpk hp (hqt.trans htp) hgen⟩)
  exact ⟨_, hsub δ hδ q hq hf, hcl.2.2 _ hδ (fun h ↦ ZFSet.notMem_empty _ (h ▸ hwδ))
    (closed_hit P hg hr hδ hq hhit he)⟩

/-- Proper forcing preserves stationary subsets of ω₁. -/
theorem proper_stationary (hg : IsGeneric P G) (hpr : IsProperIn M.carrier P)
    (hS : S ∈ M.carrier) (hs : IsStationaryIn M.carrier S) :
    IsStationaryIn (M.extend P hg).carrier S := by
  have := M.model
  refine stationary hg hpr (F := fun δ _ ↦ δ ∈ S) (by zfdef) ?_ hs.1 fun _ _ _ _ h ↦ h
  intro p hp l hl
  obtain ⟨θ, K, H, hδ, h⟩ := stationary_model hs
    (powersetIn M.carrier P.P :: P.P :: P.le :: p :: l) (by
      simp only [List.mem_cons, forall_eq_or_imp]
      exact ⟨powersetIn_mem P.P_mem, P.P_mem, P.le_mem, trans P.P_mem hp, hl⟩)
  simp only [List.mem_cons, forall_eq_or_imp] at h
  obtain ⟨hpow, hk, hle, hpk, h⟩ := h
  obtain ⟨q, -, hqp, hgen⟩ := hpr _ H.mem H.regular H.large
    (H.elem.2.2.1 hpow) _ H.elem hk hle p hp hpk
  exact ⟨_, _, H, h, q, hqp, hgen, hδ⟩

end ClubNames

end TopologyByExample.Forcing.TreePromises
