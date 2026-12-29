/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.CountableModel
import Mathlib.Data.Set.Finite.Range
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# A sufficient condition for adding no countable sequences

Suppose that below any condition one can arrange for the generic filter to meet
all dense sets in some countable elementary submodel containing prescribed parameters,
with a ground-model witness in the filter for each meeting. Apply this to the dense
sets deciding the entries of a name for a sequence.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Z f : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The forcing adds no countable subsets of sets of the ground model. -/
@[expose] def NoNew (P : ForcingPoset M.carrier) : Prop :=
  ∀ G (hG : IsGeneric P G), ∀ A ∈ M.carrier, ∀ x ∈ (M.extend P hG).carrier, x ⊆ A →
    IsCountableIn (M.extend P hG).carrier x → x ∈ M.carrier

/-- The poset has lower bounds of generic sequences for submodels with given parameters. -/
@[expose] def HasMasters (P : ForcingPoset M.carrier) : Prop :=
  ∀ q ∈ P.P, ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ M.carrier) → ∃ θ K, Model M.carrier θ K ∧
    (∀ x ∈ l, x ∈ K) ∧ ∃ r, P.Le r q ∧ ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ u ∈ D, P.Le r u

/-- Posets with master conditions add no sequences. -/
theorem HasMasters.sequence_mem (h : HasMasters P) (hG : IsGeneric P G) (hZ : Z ∈ M.carrier)
    (hf : f ∈ (M.extend P hG).carrier) (hfZ : ZFSet.IsFunc ZFSet.omega Z f) : f ∈ M.carrier := by
  let W := ZFSet.prod ZFSet.omega.{u} Z
  have hW : W ∈ M.carrier := prod_mem omega_mem hZ
  obtain ⟨E, hE, hmono, hfE⟩ := exists_decisions M _ hG hf hW
  let R (n t : ZFSet.{u}) := ∃ x ∈ Z, ∃ z ∈ W, z = ZFSet.pair n x ∧ ZFSet.pair t z ∈ E
  let T (n t : ZFSet.{u}) := R n t ∨ ∀ y ∈ P.P, ZFSet.pair y t ∈ P.le → ¬ R n y
  have hT : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∃ x ∈ ρ 2, ∃ z ∈ ρ 3, z = ZFSet.pair (ρ 1) x ∧ ZFSet.pair (ρ 0) z ∈ ρ 4) ∨
      ∀ y ∈ ρ 5, ZFSet.pair y (ρ 0) ∈ ρ 6 →
        ¬ ∃ x ∈ ρ 2, ∃ z ∈ ρ 3, z = ZFSet.pair (ρ 1) x ∧ ZFSet.pair y z ∈ ρ 4) :=
    (PureDelta0.bex 2 (.bex 4 ((PureDelta0.isPair 3 1 0).and (PureDelta0.pair_mem 2 0 6)))).or
      (.ball 5 ((PureDelta0.pair_mem 0 1 7).imp (PureDelta0.bex 3 (.bex 5
        ((PureDelta0.isPair 4 1 0).and (PureDelta0.pair_mem 2 0 7)))).not))
  have hTmono {n q t : ZFSet.{u}} (hqt : P.Le q t) (h : T n t) : T n q := by
    rcases h with ⟨x, hx, z, hz, he, h⟩ | h
    exacts [.inl ⟨x, hx, z, hz, he, hmono t q z hqt h⟩,
      .inr fun y hy hyq ↦ h y hy (P.le_trans hyq hqt)]
  have hQ : Definable1 M.carrier (fun t ↦ ∀ n ∈ ZFSet.omega, T n t) :=
    (DefinablePred.ball_const TransitiveModel.trans omega_mem ((hT.toDefinable2 (M := M.carrier)
      [Z, W, E, P.P, P.le] (by simp [hZ, hW, hE, P.P_mem, P.le_mem])).reindex
        (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨t, htG, ht, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ fun q hq _ ↦ by
    obtain ⟨θ, K, hK, hl, r, hrq, hr⟩ := h q hq [Z, W, E, P.P, P.le]
      (by simp [hZ, hW, hE, P.P_mem, P.le_mem])
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
    obtain ⟨hZK, hWK, hEK, hPK, hLK⟩ := hl
    refine ⟨r, hrq.mem_left, hrq, fun n hn ↦ ?_⟩
    have hnK := hK.countable_subset (hK.omega_mem hZK) isCountableIn_omega hn
    obtain ⟨u, hu, hru⟩ := hr (ZFSet.sep (T n) P.P) (hK.sep hPK hT [n, Z, W, E, P.P, P.le]
      (by simp [hnK, hZK, hWK, hEK, hPK, hLK]) fun _ _ ↦ Iff.rfl) ZFSet.sep_subset fun p hp ↦ by
        by_cases h : ∃ y ∈ P.P, ZFSet.pair y p ∈ P.le ∧ R n y
        · obtain ⟨y, hy, hyp, h⟩ := h
          exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, .inl h⟩, hyp⟩
        · push Not at h
          exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h⟩, .refl hp⟩
    exact hTmono hru (ZFSet.mem_sep.mp hu).2
  have he : f = ZFSet.sep (fun z ↦ ZFSet.pair t z ∈ E) W := by
    ext z
    rw [ZFSet.mem_sep]
    refine ⟨fun hz ↦ ⟨hfZ.1 hz, ?_⟩, fun ⟨hz, h⟩ ↦ (hfE z hz).mpr ⟨t, htG, h⟩⟩
    obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfZ.1 hz)
    obtain ⟨x', hx', _, hw, rfl, h⟩ := (ht n hn).resolve_right fun h ↦ by
      obtain ⟨p, hpG, hp⟩ := (hfE _ (hfZ.1 hz)).mp hz
      obtain ⟨r, -, hrt, hrp⟩ := hG.directed htG hpG
      exact h r hrt.mem_left hrt ⟨x, hx, _, hfZ.1 hz, rfl, hmono p r _ hrp hp⟩
    obtain rfl := (isFunction_of_isFunc hfZ).2 n x x' hz ((hfE _ hw).mpr ⟨t, htG, h⟩)
    exact h
  rw [he]
  exact sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M.carrier) [t, E]
    (by simp [hE, TransitiveModel.trans P.P_mem (hG.subset htG)])).of_iff fun _ _ ↦ Iff.rfl) hW

/-- Posets with master conditions add no countable subsets of ground-model sets. -/
theorem HasMasters.noNew (h : HasMasters P) : NoNew P := by
  intro G hG A hA x hx hxA hxc
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  rcases ZFSet.eq_empty_or_nonempty x with rfl | ⟨y, hy⟩
  · exact empty_mem _
  obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hx omega_mem hy hxc
  have hfA : ZFSet.IsFunc ZFSet.omega A f := ⟨fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfs.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hxA hb⟩, hfs.1.2⟩
  have hfM := h.sequence_mem hG hA hf hfA
  convert ran_mem hfM using 1
  ext z
  rw [mem_ran]
  constructor
  · intro hz
    obtain ⟨k, -, hk⟩ := hfs.2 z hz
    exact ⟨k, hk⟩
  · rintro ⟨k, hk⟩
    exact (ZFSet.pair_mem_prod.mp (hfs.1.1 hk)).2

end TopologyByExample.Forcing.NoNewReals
