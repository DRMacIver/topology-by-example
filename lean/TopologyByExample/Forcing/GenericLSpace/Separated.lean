/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.CommonPoints
public import TopologyByExample.Forcing.GenericLSpace.KeepingOrder
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.RandomSouslin.Unrelated

/-!
# Preserving tightness by thinning to separated finite sets

Choose a condition witnessing failure at each countable ordinal. Suppose we can thin the sequence
to an unbounded set on which compatibility follows from separation of finitely many coordinates
which tend to infinity. A copy in a countable elementary submodel will give a compatible
approximating pair, contradicting failure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs SubOstaszewski Approximation PPointLimit TreePoset
open TopologyByExample.Forcing.CompactLSpaces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {J O C L R F K S b D : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Seqs" => finSeqs ZFSet.omega

/-- It suffices to handle one condition at each ordinal, chosen by an internal function. -/
theorem keepsSystem_of_sequences (h : IsApprox V J O C L R)
    (hs : ∀ D ∈ V, ∀ F ∈ V, ZFSet.IsFunc W Q.P F → ∃ β ∈ W, ∀ o ∈ O, ∀ t ∈ J,
      ZFSet.pair (apply F β) o ∈ D → Tr R o β t →
        ∃ p ∈ Q.P, ∃ o' ∈ O, ZFSet.pair p o' ∈ D ∧ Tr L o' β t ∧ Q.Compat (apply F β) p) :
    KeepsSystem Q J O L R := by
  intro D hD
  by_contra! hno
  have hP := Q.P_mem
  have hO := h.obj_mem
  have hJ := h.label_mem
  have hL := definable_tr h.left_mem
  have hR := definable_tr h.right_mem
  have hc : Definable2 V Q.Compat := (Q.delta0_compat 0 1).toDefinable
  obtain ⟨F, hF, hf, hbad⟩ := exists_selector_of_definable (I := W) aleph1In_mem hP
    (P := fun β p ↦ ∃ o ∈ O, ∃ t ∈ J, ZFSet.pair p o ∈ D ∧ Tr R o β t ∧
      ∀ q ∈ Q.P, ∀ o' ∈ O, ZFSet.pair q o' ∈ D → Tr L o' β t → ¬ Q.Compat p q)
    (by zfdef [hL, hR, hc]) hno
  obtain ⟨β, hβ, hb⟩ := hs D hD F hF hf
  obtain ⟨o, ho, t, ht, h1, h2, h3⟩ := hbad β hβ
  obtain ⟨p, hp, o', ho', h4, h5, h6⟩ := hb o ho t ht h1 h2
  exact h3 p hp o' ho' h4 h5 h6

/-- Pair an object with the finite set of coordinates of the corresponding condition. -/
private theorem exists_pairs (hO : O ∈ V) (hD : D ∈ V) (hK : K ∈ V) (hKW : K ⊆ W)
    (hF : F ∈ V) (hf : ZFSet.IsFunc W Q.P F) {f : ℕ → ZFSet.{u}} (hfm : ∀ i, f i ∈ V)
    (hff : ∀ i, ZFSet.IsFunc W W (f i)) (I : Finset ℕ) :
    ∃ A ∈ V, A ⊆ ZFSet.prod O (powersetIn V W) ∧
      (∀ o ρ, ZFSet.pair o ρ ∈ A → {x | x ∈ ρ}.Finite) ∧
      ∀ o ρ, ZFSet.pair o ρ ∈ A ↔ o ∈ O ∧ ρ ∈ powersetIn V W ∧
        ∃ ξ ∈ K, ZFSet.pair (apply F ξ) o ∈ D ∧ ∀ a, a ∈ ρ ↔ ∃ i ∈ I, a = apply (f i) ξ := by
  have hW := aleph1In_mem (M := V)
  have hP := Q.P_mem
  obtain ⟨G, hG, -, hg⟩ := exists_isFiniteIn_of_finite (I.finite_toSet.image f)
    (M := V) (by rintro _ ⟨i, -, rfl⟩; exact hfm i)
  let B (o ρ : ZFSet.{u}) := ∃ ξ ∈ K, (∃ p ∈ Q.P, ZFSet.pair ξ p ∈ F ∧ ZFSet.pair p o ∈ D) ∧
    ∀ a ∈ W, a ∈ ρ ↔ ∃ g ∈ G, ZFSet.pair ξ a ∈ g
  let A := ZFSet.pairSep B O (powersetIn V W)
  have hA : A ∈ V := pairSep_mem (by unfold B; zfdef) hO (powersetIn_mem hW)
  have he o ρ : ZFSet.pair o ρ ∈ A ↔ o ∈ O ∧ ρ ∈ powersetIn V W ∧
      ∃ ξ ∈ K, ZFSet.pair (apply F ξ) o ∈ D ∧ ∀ a, a ∈ ρ ↔ ∃ i ∈ I, a = apply (f i) ξ := by
    refine pair_mem_pairSep.trans (and_congr_right fun _ ↦ and_congr_right fun hρ ↦ ?_)
    refine exists_congr fun ξ ↦ and_congr_right fun hξ ↦ and_congr ⟨?_, ?_⟩ ⟨?_, ?_⟩
    · rintro ⟨p, -, hp, h⟩
      exact (pair_mem_iff_eq_apply hf (hKW hξ)).mp hp ▸ h
    · exact fun h ↦ ⟨_, apply_mem_codomain hf (hKW hξ), pair_apply_mem_of_isFunc hf (hKW hξ), h⟩
    · intro h a
      constructor
      · intro ha
        obtain ⟨g, hgm, hx⟩ := (h a (((mem_powersetIn hW).mp hρ).2 ha)).mp ha
        obtain ⟨i, hi, rfl⟩ := (hg g).mp hgm
        exact ⟨i, hi, (pair_mem_iff_eq_apply (hff i) (hKW hξ)).mp hx⟩
      · rintro ⟨i, hi, rfl⟩
        exact (h _ (apply_mem_codomain (hff i) (hKW hξ))).mpr
          ⟨_, (hg _).mpr ⟨i, hi, rfl⟩, pair_apply_mem_of_isFunc (hff i) (hKW hξ)⟩
    · intro h a _
      rw [h]
      constructor
      · rintro ⟨i, hi, rfl⟩
        exact ⟨_, (hg _).mpr ⟨i, hi, rfl⟩, pair_apply_mem_of_isFunc (hff i) (hKW hξ)⟩
      · rintro ⟨g, hgm, hx⟩
        obtain ⟨i, hi, rfl⟩ := (hg g).mp hgm
        exact ⟨i, hi, (pair_mem_iff_eq_apply (hff i) (hKW hξ)).mp hx⟩
  refine ⟨A, hA, fun z hz ↦ ?_, fun o ρ hp ↦ ?_, he⟩
  · obtain ⟨o, ho, ρ, hρ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ho, hρ⟩
  · obtain ⟨-, -, ξ, -, -, h⟩ := (he _ _).mp hp
    refine (I.finite_toSet.image fun i ↦ apply (f i) ξ).subset fun a ha ↦ ?_
    obtain ⟨i, hi, hi'⟩ := (h a).mp ha
    exact ⟨i, hi, hi'.symm⟩

/-- A thinned sequence admits a good ordinal if two of its conditions are compatible whenever
their varying coordinates are separated in height and free for the given thin relation. -/
theorem CompactLSpaces.IsCopySystem.good_of_separated (h : IsCopySystem V S W R)
    (hb : b ∈ W) {R₀ γ : ZFSet.{u}} {q : ℕ} (h₀ : IsThinRelation V W R₀)
    (hq : BoundsPredecessors W R₀ R q) (hD : D ∈ V)
    (hF : F ∈ V) (hf : ZFSet.IsFunc W Q.P F)
    (hK : K ∈ V) (hKW : K ⊆ W) (hu : IsCofinalAleph1In V K)
    {f : ℕ → ZFSet.{u}} (hfm : ∀ i, f i ∈ V) (hff : ∀ i, ZFSet.IsFunc W W (f i))
    {I : Finset ℕ} (hI : ∀ i ∈ I, ∀ δ ∈ W, ∃ α ∈ W, ∀ ξ ∈ K, α ∈ ξ → δ ∈ apply (f i) ξ)
    (hγ : γ ∈ W) (hc : ∀ ξ ∈ K, ∀ η ∈ K, (∀ j ∈ I, γ ∈ apply (f j) η) →
      (∀ i ∈ I, ∀ j ∈ I, apply (f i) ξ ∈ apply (f j) η ∧
        ZFSet.pair (apply (f i) ξ) (apply (f j) η) ∉ R₀) → Q.Compat (apply F ξ) (apply F η)) :
    ∃ β ∈ W, ∀ o ∈ objects V S b, ∀ t ∈ Seqs, ZFSet.pair (apply F β) o ∈ D →
      Tr (rights V S b) o β t → ∃ p ∈ Q.P, ∃ o' ∈ objects V S b,
        ZFSet.pair p o' ∈ D ∧ Tr (lefts V S b) o' β t ∧ Q.Compat (apply F β) p := by
  classical
  have hW := aleph1In_mem (M := V)
  have hA := h.approx hb
  obtain ⟨A, hAV, hAs, hAf, hAm⟩ := exists_pairs hA.obj_mem hD hK hKW hF hf hfm hff I
  obtain ⟨l, hl, hcop⟩ := h.exists_copies hb h₀ hq
  obtain ⟨θ, L, hL, hs⟩ := exists_model_list (V := V) (A :: γ :: l)
    (by simp only [List.mem_cons, forall_eq_or_imp]; exact ⟨hAV, trans hW hγ, hl⟩)
  simp only [List.mem_cons, forall_eq_or_imp] at hs
  obtain ⟨hAL, hγL, hlL⟩ := hs
  let δ := Model.height V L
  have hδ : δ ∈ W := hL.height_mem
  -- Pick an index so late that all varying coordinates lie above the cut.
  choose! a ha hag using fun i hi ↦ hI i hi δ hδ
  obtain ⟨z, hz, hza⟩ := exists_bound_finset I a ha
  obtain ⟨z', hz', hzz', hδz'⟩ := exists_mem_aleph1In_above hz hδ
  obtain ⟨η, hη, hz'η⟩ := hu z' hz'
  have hηW := hKW hη
  have hδf i hi : δ ∈ apply (f i) η :=
    hag i hi η hη (hza η hηW (mem_aleph1In_trans hηW hzz' hz'η) i hi)
  have hfW i {ξ} (hξ : ξ ∈ K) := apply_mem_codomain (hff i) (hKW hξ)
  refine ⟨η, hηW, fun o ho t ht hηo hoR ↦ ?_⟩
  obtain ⟨t', ht', hR, hl'⟩ := hA.restrict η hηW δ (mem_aleph1In_trans hηW hδz' hz'η) t ht
  obtain ⟨ρ, hρ, hρf, hρm⟩ := exists_isFiniteIn_of_finite
    (I.finite_toSet.image fun i ↦ apply (f i) η) (M := V)
    (by rintro _ ⟨i, _, rfl⟩; exact trans hW (hfW i hη))
  have hm x : x ∈ ρ ↔ ∃ i ∈ I, x = apply (f i) η :=
    (hρm x).trans (exists_congr fun _ ↦ and_congr_right fun _ ↦ eq_comm)
  have hρA : ZFSet.pair o ρ ∈ A := by
    refine (hAm _ _).mpr ⟨ho, (mem_powersetIn hW).mpr ⟨hρ, fun x hx ↦ ?_⟩, η, hη, hηo, hm⟩
    obtain ⟨i, -, rfl⟩ := (hm _).mp hx
    exact hfW i hη
  have hρL x (hx : x ∈ ρ) : x ∉ L := by
    obtain ⟨i, hi, rfl⟩ := (hm _).mp hx
    exact fun he ↦ ZFSet.mem_asymm (hδf i hi) (mem_height he (hfW i hη))
  -- A copy free from the outside set gives a compatible condition.
  let n := hρf.finite.toFinset.card
  obtain ⟨o', ρ', hmem, -, hfree⟩ := hcop θ L hL hlL A hAL hAs hAf o ρ hρA hρL t'
    (hR o ho hoR) (n * q + 1)
  obtain ⟨l, hl⟩ := hfree n hρf.finite.encard_eq_coe_toFinset_card.le (Nat.lt_succ_self _)
  obtain ⟨hlo, hlρ, hlL'⟩ := hmem l
  obtain ⟨ho', hρ', ξ, hξ, hξo, hx⟩ := (hAm _ _).mp hlo
  have hsub := hL.countable_subset (hL.unpair hlρ).2
    (isCountableIn_of_isFiniteIn ((mem_powersetIn hW).mp hρ').1
      (isFiniteIn_of_finite ((mem_powersetIn hW).mp hρ').1 (hAf _ _ hlo)))
  refine ⟨_, apply_mem_codomain hf (hKW hξ), _, ho', hξo, hl' _ ho' hlL',
    (hc ξ hξ η hη (fun j hj ↦ mem_aleph1In_trans (hfW j hη) (mem_height hγL hγ) (hδf j hj))
      fun i hi j hj ↦ ?_).symm⟩
  have hi' := (hx _).mpr ⟨i, hi, rfl⟩
  exact ⟨mem_aleph1In_trans (hfW j hη) (mem_height (hsub hi') (hfW i hξ)) (hδf j hj),
    (hl _ hi' _ ((hm _).mpr ⟨j, hj, rfl⟩)).1⟩

end TopologyByExample.Forcing
