/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Base
import TopologyByExample.Forcing.Boolean.Evaluation
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PPoint.LimitOrder
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Coordinatewise unions in countable support iterations

Suppose each iterand is ordered by reverse inclusion and the sets of allowed names are
closed under unions. A sequence has a lower bound if each coordinate union evaluates to
a condition whenever the preceding generic contains all the restricted conditions.
The names for the lower bound can all be chosen at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X U t ξ τ : ZFSet.{u}}

/-- A union of names evaluates to the union of the values. -/
theorem mem_val_sUnion : t ∈ val G (ZFSet.sUnion X) ↔ ∃ τ ∈ X, t ∈ val G τ := by
  constructor
  · intro h
    obtain ⟨σ, p, hp, hpG, hv⟩ := mem_val.mp h
    obtain ⟨τ, hτ, hp⟩ := ZFSet.mem_sUnion.mp hp
    exact ⟨τ, hτ, mem_val.mpr ⟨σ, p, hp, hpG, hv⟩⟩
  · rintro ⟨τ, hτ, h⟩
    obtain ⟨σ, p, hp, hpG, hv⟩ := mem_val.mp h
    exact mem_val.mpr ⟨σ, p, ZFSet.mem_sUnion.mpr ⟨τ, hτ, hp⟩, hpG, hv⟩

/-- A countable family of names with countable values has a countable union in the extension. -/
theorem isCountableIn_val_sUnion (hG : IsGeneric P G) (hX : X ∈ M.carrier)
    (hc : IsCountableIn M.carrier X) (hn : ∀ τ ∈ X, IsName P.P τ)
    (hv : ∀ τ ∈ X, IsCountableIn (M.extend P hG).carrier (val G τ)) :
    IsCountableIn (M.extend P hG).carrier (val G (ZFSet.sUnion X)) := by
  let e := (P.evaluation hX).eval hG
  have he : e ∈ (M.extend P hG).carrier := (P.evaluation hX).eval_mem hG
  have hsub := subset_genericExtension P hG.one_mem
  have hd : dom e ⊆ X := fun _ h ↦ by
    obtain ⟨_, h⟩ := mem_dom.mp h
    exact ((P.pair_mem_evaluation hX hG).mp h).1
  have hdc := isCountableIn_of_subset (dom_mem he) (hsub hX) hd
    ⟨hc.choose, hsub hc.choose_spec.1, hc.choose_spec.2⟩
  have hrc := isCountableIn_ran (dom_mem he) hdc he (P.evaluation_func hX hG).isFunc_dom_ran
  have hr {x} : x ∈ ran e ↔ ∃ τ ∈ X, val G τ = x := by
    simp only [e, mem_ran, P.pair_mem_evaluation hX hG]
    exact exists_congr fun τ ↦ and_congr_right fun h ↦ and_iff_right (hn τ h)
  have heq : val G (ZFSet.sUnion X) = ZFSet.sUnion (ran e) := by
    ext t
    rw [mem_val_sUnion, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨τ, hτ, ht⟩
      exact ⟨_, hr.mpr ⟨τ, hτ, rfl⟩, ht⟩
    · rintro ⟨x, hx, ht⟩
      obtain ⟨τ, hτ, rfl⟩ := hr.mp hx
      exact ⟨τ, hτ, ht⟩
  rw [heq]
  refine isCountableIn_sUnion_of_isCountableIn (ran_mem he) hrc fun x hx ↦ ?_
  obtain ⟨τ, hτ, rfl⟩ := hr.mp hx
  exact hv τ hτ

namespace NoNewReals

/-- The names that occur at one coordinate among the conditions in `U`. -/
def entries (U ξ : ZFSet.{u}) : ZFSet.{u} := ran (restrict (ZFSet.sUnion U) {ξ})

/-- Collecting the names at one coordinate can be done in the ground model. -/
theorem entries_mem (hU : U ∈ M.carrier) (hξ : ξ ∈ M.carrier) : entries U ξ ∈ M.carrier :=
  ran_mem (restrict_mem (sUnion_mem hU) (singleton_mem hξ))

/-- The collected names are exactly those used by some member of the family. -/
theorem mem_entries : τ ∈ entries U ξ ↔ ∃ p ∈ U, ZFSet.pair ξ τ ∈ p := by
  simp [entries, mem_ran, pair_mem_restrict, ZFSet.mem_sUnion]

variable {κ p q : ZFSet.{u}} {S : CSIterSpec M κ}

/-- The order of each iterand contains reverse inclusion on its conditions. -/
@[expose] def ExtendsByUnion (S : CSIterSpec M κ) : Prop :=
  ∀ ξ (hξ : ξ ∈ κ) G (hG : IsGeneric (before S hξ) G),
    ∀ x ∈ ((csIterStageQ M S hξ).eval hG).P, ∀ y ∈ ((csIterStageQ M S hξ).eval hG).P,
      x ⊆ y → ((csIterStageQ M S hξ).eval hG).Le y x

/-- Pointwise inclusion of names gives an extension in the iteration order. -/
theorem ExtendsByUnion.le (h : ExtendsByUnion S) (hq : q ∈ (full S).P) (hp : p ∈ (full S).P)
    (hs : dom p ⊆ dom q) (hv : ∀ ξ ∈ dom p, apply p ξ ⊆ apply q ξ) : (full S).Le q p := by
  refine le_of_entries hq hp hs fun ξ hξ hd hle ↦ ?_
  let Q := csIterStageQ M S hξ
  let R := before S hξ
  have hqB := (entry hq hξ (hs hd)).1
  have hpB := (entry hp hξ hd).1
  refine (forcesMem_iff_forall_generic M R hle.mem_left
    (opairName_mem R.one_mem (trans Q.B_mem hqB) (trans Q.B_mem hpB))
    Q.Q_le_mem (isName_opairName R.one_mem_P (Q.B_names _ hqB) (Q.B_names _ hpB))
    Q.Q_le_name).mpr fun G hG hqG ↦ ?_
  rw [val_opairName hG.one_mem, ← Q.eval_le hG]
  refine h ξ hξ G hG _ (eval_le (.refl hp) hξ hd hG
    (hG.upward hqG hle.mem_right hle)).2.mem_left _
    (eval_le (.refl hq) hξ (hs hd) hG hqG).2.mem_left fun _ ht ↦ ?_
  obtain ⟨σ, r, hr, hrG, hrt⟩ := mem_val.mp ht
  exact mem_val.mpr ⟨σ, r, hv ξ hd hr, hrG, hrt⟩

/-- A common lower bound obtained by taking unions of sets of names coordinatewise. -/
theorem ExtendsByUnion.exists_lower (h : ExtendsByUnion S)
    (hU : U ∈ M.carrier) (hs : U ⊆ (full S).P)
    (hc : IsCountableIn M.carrier (dom (ZFSet.sUnion U)))
    (hB : ∀ ξ (hξ : ξ ∈ κ), ξ ∈ dom (ZFSet.sUnion U) →
      ZFSet.sUnion (entries U ξ) ∈ (csIterStageQ M S hξ).B)
    (hcond : ∀ ξ (hξ : ξ ∈ κ), ξ ∈ dom (ZFSet.sUnion U) →
      ∀ G (hG : IsGeneric (before S hξ) G), (∀ p ∈ U, restrict p ξ ∈ G) →
        val G (ZFSet.sUnion (entries U ξ)) ∈ ((csIterStageQ M S hξ).eval hG).P) :
    ∃ q, ∀ p ∈ U, (full S).Le q p := by
  have hD := dom_mem (sUnion_mem hU)
  obtain ⟨q, hq, hf, hd, hv⟩ := mkFuncIn_mem hD (F := fun ξ ↦ ZFSet.sUnion (entries U ξ))
    (fun ξ hξ ↦ sUnion_mem (entries_mem hU (trans hD hξ))) (by unfold entries; zfdef)
  have hdom {p} (hp : p ∈ U) : dom p ⊆ dom q := fun ξ hξ ↦ by
    obtain ⟨τ, ht⟩ := mem_dom.mp hξ
    exact hd.symm ▸ mem_dom.mpr ⟨τ, ZFSet.mem_sUnion.mpr ⟨p, hp, ht⟩⟩
  have hval {p} (hp : p ∈ U) (ξ) (hξ : ξ ∈ dom p) : apply p ξ ⊆ apply q ξ := by
    rw [hv ξ (hd ▸ hdom hp hξ)]
    exact fun _ ht ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_entries.mpr ⟨p, hp,
      pair_apply_mem (spec_of (hs hp)).2.1 hξ⟩, ht⟩
  have hqP : q ∈ (full S).P := by
    refine mem_of_entries hq hf (fun ξ hξ ↦ ?_) (hd.symm ▸ hc) fun ξ hξ hξq hpre ↦ ?_
    · obtain ⟨_, ht⟩ := mem_dom.mp (hd ▸ hξ : ξ ∈ dom (ZFSet.sUnion U))
      obtain ⟨_, hp, ht⟩ := ZFSet.mem_sUnion.mp ht
      exact (spec_of (hs hp)).2.2.1 (mem_dom.mpr ⟨_, ht⟩)
    have hξD := hd ▸ hξq
    rw [hv ξ hξD]
    let Q := csIterStageQ M S hξ
    have hm := hB ξ hξ hξD
    refine ⟨hm, (forcesMem_iff_forall_generic M _ hpre (trans Q.B_mem hm) Q.Q_P_mem
      (Q.B_names _ hm) Q.Q_P_name).mpr fun G hG hqG ↦ ?_⟩
    rw [← Q.eval_P hG]
    refine hcond ξ hξ hξD G hG fun p hp ↦ ?_
    have hi := ZFSet.mem_insert_of_mem κ hξ
    have hsub : dom (restrict p ξ) ⊆ dom (restrict q ξ) := by
      rw [dom_restrict, dom_restrict]
      exact fun _ ht ↦ ZFSet.mem_inter.mpr ⟨hdom hp (ZFSet.mem_inter.mp ht).1,
        (ZFSet.mem_inter.mp ht).2⟩
    have hle := h.le ((mem_stage hi).mp hpre).1 (restrict_mem_P hi (hs hp)) hsub
      (fun γ hγ ↦ by
        rw [dom_restrict] at hγ
        obtain ⟨hγp, hγξ⟩ := ZFSet.mem_inter.mp hγ
        rw [apply_restrict (spec_of (hs hp)).2.1 hγp hγξ, apply_restrict hf (hdom hp hγp) hγξ]
        exact hval hp γ hγp)
    exact hG.upward hqG (res_mem hi (hs hp))
      ((le_stage hi dom_restrict_subset dom_restrict_subset).mpr hle)
  exact ⟨q, fun p hp ↦ h.le hqP (hs hp) (hdom hp) (hval hp)⟩

end NoNewReals

end TopologyByExample.Forcing
