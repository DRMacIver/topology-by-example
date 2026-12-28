/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Guesses
public import TopologyByExample.Forcing.MarkedTree.Master
import all TopologyByExample.Forcing.LadderDiamond.Hull
import TopologyByExample.Forcing.LadderRows.HeightModel
import TopologyByExample.Forcing.Submodels.SkolemClub

/-!
# Reflection in prescribed Skolem hulls

Given the ambient structure and countably many parameters, include the table
of its hulls in a reflecting model. The hull at the height of this model is
the union of the earlier hulls. It therefore lies inside the model, has the
same height and inherits reflection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ T R S : ZFSet.{u}}

local notation "κ₁" => aleph1In V
local notation "κ₂" => aleph2In V
local notation "ℋ" => heredCardLtIn V θ

/-- Reflection in countable submodels containing arbitrarily prescribed parameters. -/
def Abundant (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : Prop :=
  ∀ xs : List ZFSet.{u}, (∀ x ∈ xs, x ∈ V) →
    ∃ θ K, Model V θ K ∧ (∀ x ∈ xs, x ∈ K) ∧ Reflecting V T K

private theorem hull_data (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (h1 : κ₁ ∈ θ)
    (hR : R ∈ V) (hw : IsStrictWellOrder ℋ R) (hS : S ∈ V) (hSH : S ⊆ ℋ)
    (hc : IsCountableIn V S) {δ : ZFSet.{u}} (hδ : δ ∈ κ₁) :
    Model V θ (skolemHull ℋ R (S ∪ δ)) ∧ S ∪ δ ⊆ skolemHull ℋ R (S ∪ δ) := by
  have ho := isOrdinal_aleph1In.isTransitive _ hδ
  have hsub : S ∪ δ ⊆ ℋ := fun _ h ↦ (ZFSet.mem_union.mp h).elim (hSH ·) fun hx ↦
    ordinal_mem_heredCardLtIn hθ hr.1 (hr.1.1.mem_trans (ho hx) h1)
  exact ⟨model_hull hθ hr h1 hR hw (union_mem hS (trans aleph1In_mem hδ)) hsub
    (isCountableIn_union hS (trans aleph1In_mem hδ) hc (isCountableIn_of_mem_aleph1In hδ)),
    skolemHull_subset_base hsub⟩

theorem Abundant.hull (h : Abundant V T) (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (h1 : κ₁ ∈ θ) (hR : R ∈ V) (hw : IsStrictWellOrder ℋ R) (hS : S ∈ V) (hSH : S ⊆ ℋ)
    (hc : IsCountableIn V S) :
    ∃ δ ∈ κ₁, Reflecting V T (skolemHull ℋ R (S ∪ δ)) := by
  have hH : ℋ ∈ V := heredCardLtIn_mem hθ
  obtain ⟨F, hF, ht⟩ := LadderDiamond.exists_trace hH hR hS hH
  obtain ⟨θ', L, hL, hp, hrel⟩ := h [ℋ, F] (by simp [hH, hF])
  simp only [List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff] at hp
  obtain ⟨hHL, hFL⟩ := hp
  let δ := Model.height V L
  have hd : δ ∈ κ₁ := hL.height_mem
  have hdH : δ ⊆ ℋ := fun _ h ↦ ordinal_mem_heredCardLtIn hθ hr.1
    (hr.1.1.mem_trans (ZFSet.mem_inter.mp h).2 h1)
  have h0 : ∅ ∈ δ := ZFSet.mem_inter.mpr
    ⟨hL.countable_subset (hL.omega_mem hHL) isCountableIn_omega ZFSet.omega_zero,
      omega_subset_aleph1In ZFSet.omega_zero⟩
  have hlim (β : ZFSet.{u}) (hβ : β ∈ δ) : ∃ γ ∈ δ, β ∈ γ := by
    obtain ⟨hβL, hβo⟩ := ZFSet.mem_inter.mp hβ
    obtain ⟨γ, hγL, hγo, h⟩ := hL.witness (hL.aleph1 hHL) (P := fun γ ↦ β ∈ γ)
      (PureDelta0.mem 1 0) [β] (by simp [hβL]) (fun _ _ ↦ Iff.rfl)
      ⟨_, succ_mem_aleph1 hβo, ZFSet.mem_insert _ _⟩
    exact ⟨γ, ZFSet.mem_inter.mpr ⟨hγL, hγo⟩, h⟩
  let A (γ : ZFSet.{u}) := skolemHull ℋ R (S ∪ γ)
  have hs : A δ ⊆ L := by
    intro x hx
    obtain ⟨γ, hγ, hxγ⟩ := (mem_skolemHull_union_iff hSH hdH (isOrdinal_aleph1In.mem hd)
      (fun he ↦ ZFSet.notMem_empty _ (he ▸ h0)) hlim).mp hx
    obtain ⟨hγL, hγo⟩ := ZFSet.mem_inter.mp hγ
    have ha : Model V θ (A γ) := (hull_data hθ hr h1 hR hw hS hSH hc hγo).1
    have hsep := hL.sep hHL (P := fun x ↦ ZFSet.pair x γ ∈ F) (PureDelta0.pair_mem 0 1 2)
      [γ, F] (by simp [hγL, hFL]) (fun _ _ ↦ Iff.rfl)
    have he : ZFSet.sep (fun x ↦ ZFSet.pair x γ ∈ F) ℋ = A γ := by
      ext y
      rw [ZFSet.mem_sep]
      exact ⟨fun h ↦ (ht _ h.1 _ hγo).mp h.2, fun h ↦
        ⟨ha.hered h, (ht _ (ha.hered h) _ hγo).mpr h⟩⟩
    exact hL.countable_subset (he ▸ hsep : A γ ∈ L) ha.elem.2.1 hxγ
  have hb := (hull_data hθ hr h1 hR hw hS hSH hc hd).2
  have he : Model.height V (A δ) = δ := ZFSet.ext fun x ↦ by
    rw [Model.height, ZFSet.mem_inter]
    exact ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨hs h.1, h.2⟩, fun h ↦
      ⟨hb (ZFSet.mem_union.mpr (.inr h)), (ZFSet.mem_inter.mp h).2⟩⟩
  refine ⟨δ, hd, ?_⟩
  change Reflects _ (Model.height V (A δ)) (ancestors T (Model.height V (A δ)))
  rw [he]
  exact fun X hX ↦ hrel X (hs hX)

/-- Choose a reflecting model for each possible index, including the index itself.
The chosen table belongs to the ground model. -/
theorem Abundant.table (h : Abundant V T) (hT : T ∈ V) (hθ : θ ∈ V)
    (hr : IsRegularCardinalIn V θ) (h1 : κ₁ ∈ θ) (h2 : κ₂ ⊆ ℋ)
    (hS : S ∈ V) (hSH : S ⊆ ℋ) (hc : IsCountableIn V S) :
    ∃ f ∈ V, IsFunction f ∧ dom f = κ₂ ∧ ∀ i ∈ κ₂, Model V θ (apply f i) ∧
      insert i S ⊆ apply f i ∧ Reflecting V T (apply f i) := by
  have hH : ℋ ∈ V := heredCardLtIn_mem hθ
  have hω : κ₁ ∈ V := aleph1In_mem
  have hk : κ₂ ∈ V := aleph2In_mem
  obtain ⟨R, hR, hw⟩ := exists_strictWellOrder_mem hH
  obtain ⟨P, hP, hp⟩ : ∃ P, Definable2 V P ∧ ∀ Y K, P Y K ↔ K = skolemHull ℋ R Y :=
    ⟨_, definable2_skolemHull hH hR, fun _ _ ↦ Iff.rfl⟩
  let C (i K : ZFSet.{u}) := (∃ δ ∈ κ₁, P (insert i S ∪ δ) K) ∧ Reflecting V T K
  have hd : Definable1 V (Reflecting V T) := by
    let X (K : ZFSet.{u}) := ∀ B ∈ K, K ∩ κ₁ ∈ B → ∃ a ∈ K ∩ κ₁,
      apply T a ⊆ apply T (K ∩ κ₁) ∧ a ∈ B
    have he : Reflecting V T = X := by
      funext K
      unfold Reflecting Reflects X
      simp only [mem_ancestors, Below, Model.height, and_assoc]
    rw [he]
    unfold X
    zfdef
  have hC : Definable2 V C := by unfold C; zfdef [hd, hP]
  have hi {i} (hi : i ∈ κ₂) : insert i S ⊆ ℋ :=
    fun _ hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun e ↦ e.symm ▸ h2 hi) (hSH ·)
  obtain ⟨f, hf, hff, hfc⟩ := exists_selector_of_definable hk (powersetIn_mem hH) hC
    fun i hii ↦ by
      have hiv := trans hk hii
      obtain ⟨δ, hδ, hrel⟩ := h.hull hθ hr h1 hR hw (insert_mem hiv hS) (hi hii)
        (isCountableIn_insert hiv hS hc)
      exact ⟨_, (mem_powersetIn hH).mpr ⟨skolemHull_mem hH hR
        (union_mem (insert_mem hiv hS) (trans hω hδ)), skolemHull_subset_ambient⟩,
        ⟨_, hδ, (hp _ _).mpr rfl⟩, hrel⟩
  refine ⟨f, hf, isFunction_of_isFunc hff, dom_eq_of_isFunc hff, fun i hii ↦ ?_⟩
  obtain ⟨⟨δ, hδ, hh⟩, hr'⟩ := hfc i hii
  have hiv := trans hk hii
  refine ⟨?_, ?_, hr'⟩ <;> rw [(hp _ _).mp hh]
  · exact (hull_data hθ hr h1 hR hw (insert_mem hiv hS) (hi hii)
      (isCountableIn_insert hiv hS hc) hδ).1
  · exact fun _ hx ↦ (hull_data hθ hr h1 hR hw (insert_mem hiv hS) (hi hii)
      (isCountableIn_insert hiv hS hc) hδ).2 (ZFSet.mem_union.mpr (.inl hx))

end TopologyByExample.Forcing.MarkedTree
