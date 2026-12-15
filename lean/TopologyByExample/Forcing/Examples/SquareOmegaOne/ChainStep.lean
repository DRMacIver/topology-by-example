/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Chain

/-!
# The step predicate of the `ω₁`-chain builder

The `ω₁`-chain builder recurses over `ω₁` inside `M`. This file defines the step predicate
`ChainStep` of the recursion and proves that it is definable over `M`. Its clauses say that the new
condition extends the base condition and all earlier ones, has a strictly larger top than all of
them, records the set of earlier tops as its value at their supremum when the stage is a nonzero
limit, and satisfies a prescribed definable property `Good`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section ChainStep

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `T` is the set of tops of the values of the function `r` on `ξ`. -/
def TopSet (M : Set ZFSet.{u}) (ξ r T : ZFSet.{u}) : Prop :=
  ∀ x ∈ M, x ∈ T ↔ ∃ η ∈ ξ, ∃ v ∈ M, ZFSet.pair η v ∈ r ∧ TopRel M v x

/-- `S` is the union of `T`. -/
def UnionOf (M : Set ZFSet.{u}) (S T : ZFSet.{u}) : Prop :=
  ∀ z ∈ M, z ∈ S ↔ ∃ x ∈ T, z ∈ x

/-- The limit clause: the value of `y` at the supremum of the earlier tops is the set of tops. -/
def LimClause (M : Set ZFSet.{u}) (ξ r y : ZFSet.{u}) : Prop :=
  ∀ T ∈ M, TopSet M ξ r T → ∀ S ∈ M, UnionOf M S T → ZFSet.pair S T ∈ y

/-- The step predicate of the chain builder, relative to a base condition `p` and a property
`Good`. -/
def ChainStep (M : Set ZFSet.{u}) [TransitiveModel M] (p : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → Prop) (ξ r y : ZFSet.{u}) : Prop :=
  IsSqCond M y ∧ p ⊆ y ∧
  (∀ η ∈ ξ, ∀ v ∈ M, ZFSet.pair η v ∈ r → v ⊆ y ∧
    ∀ x ∈ M, TopRel M v x → ∀ z ∈ M, TopRel M y z → x ∈ z) ∧
  (IsLimitOrdinal ξ → LimClause M ξ r y) ∧ Good ξ y

theorem definablePred_topSet (i j k : ℕ) :
    DefinablePred M (fun ρ => TopSet M (ρ i) (ρ j) (ρ k)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => TopSet M (ρ 0) (ρ 1) (ρ 2)) :=
    (DefinablePred.all ((Delta0Pred.mem hNe 0 3).toDefinable.iff
      (DefinablePred.bex hT 1 (DefinablePred.ex
        ((Delta0Pred.pair_mem hT hNe 1 0 4).toDefinable.and
          (definablePred_topRel 0 2)))))).of_iff fun _ _ => by
    simp only [TopSet, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | 2 => k | n => n)).of_iff fun _ _ => Iff.rfl

theorem definablePred_unionOf (i j : ℕ) :
    DefinablePred M (fun ρ => UnionOf M (ρ i) (ρ j)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => UnionOf M (ρ 0) (ρ 1)) :=
    (DefinablePred.all ((Delta0Pred.mem hNe 0 1).toDefinable.iff
      (Delta0Pred.bex hT 2 (Delta0Pred.mem hNe 1 0)).toDefinable)).of_iff fun _ _ => by
    simp only [UnionOf, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | n => n)).of_iff fun _ _ => Iff.rfl

theorem definablePred_limClause (i j k : ℕ) :
    DefinablePred M (fun ρ => LimClause M (ρ i) (ρ j) (ρ k)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => LimClause M (ρ 0) (ρ 1) (ρ 2)) :=
    (DefinablePred.all ((definablePred_topSet 1 2 0).imp
      (DefinablePred.all ((definablePred_unionOf 0 1).imp
        (Delta0Pred.pair_mem hT hNe 0 1 4).toDefinable)))).of_iff fun _ _ => by
    simp only [LimClause, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | 2 => k | n => n)).of_iff fun _ _ => Iff.rfl

theorem definablePred_isLimitOrdinal (i : ℕ) :
    DefinablePred M (fun ρ => IsLimitOrdinal (ρ i)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => IsLimitOrdinal (ρ 0)) :=
    ((Delta0Pred.isOrdinal hT hNe 0).and ((Delta0Pred.isEmpty hT hNe 0).not.and
      (Delta0Pred.ball hT 0
        (Delta0Pred.bex hT 1 (Delta0Pred.isSucc hT hNe 1 0))))).toDefinable.of_iff
      fun _ _ => by
    simp only [IsLimitOrdinal, envCons_zero, envCons_succ]
    refine and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun β => forall_congr'
      fun _ => ⟨fun ⟨γ, hγ, e⟩ => e ▸ hγ, fun h => ⟨_, h, rfl⟩⟩
  exact (h0.reindex (fun | 0 => i | n => n)).of_iff fun _ _ => Iff.rfl

theorem definable3_chainStep {p : ZFSet.{u}} (hpM : p ∈ M)
    {Good : ZFSet.{u} → ZFSet.{u} → Prop} (hGood : Definable2 M Good) :
    Definable3 M (ChainStep M p Good) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hA : DefinablePred M (fun ρ => IsSqCond M (ρ 2)) :=
    (definable1_isSqCond (M := M)).reindex (fun | 0 => 2 | n => n)
  have hB : DefinablePred M (fun ρ => p ⊆ ρ 2) :=
    ((Delta0Pred.subset hT hNe 0 3).spec hpM).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hC : DefinablePred M (fun ρ => ∀ η ∈ ρ 0, ∀ v ∈ M, ZFSet.pair η v ∈ ρ 1 →
      v ⊆ ρ 2 ∧ ∀ x ∈ M, TopRel M v x → ∀ z ∈ M, TopRel M (ρ 2) z → x ∈ z) :=
    (DefinablePred.ball hT 0 (DefinablePred.all
      ((Delta0Pred.pair_mem hT hNe 1 0 3).toDefinable.imp
        ((Delta0Pred.subset hT hNe 0 4).toDefinable.and
          (DefinablePred.all ((definablePred_topRel 1 0).imp
            (DefinablePred.all ((definablePred_topRel 6 0).imp
              (Delta0Pred.mem hNe 1 0).toDefinable)))))))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hD : DefinablePred M (fun ρ => IsLimitOrdinal (ρ 0) → LimClause M (ρ 0) (ρ 1) (ρ 2)) :=
    (definablePred_isLimitOrdinal 0).imp (definablePred_limClause 0 1 2)
  have hE : DefinablePred M (fun ρ => Good (ρ 0) (ρ 2)) :=
    hGood.reindex (fun | 0 => 0 | 1 => 2 | n => n)
  exact (hA.and (hB.and (hC.and (hD.and hE)))).of_iff fun _ _ => Iff.rfl

section Consequences

variable {p ζ c : ZFSet.{u}} {Good : ZFSet.{u} → ZFSet.{u} → Prop}

theorem chain_cond (hc : ZFSet.IsFunc ζ (sqCondSet M) c) {η : ZFSet.{u}} (hη : η ∈ ζ) :
    apply c η ∈ M ∧ IsSqCond M (apply c η) :=
  mem_sqCondSet_iff.mp (apply_mem_codomain hc hη)

/-- Consequences of the steps of a chain `c : ζ → P` for the earlier values. -/
theorem ChainStep.earlier (hc : ZFSet.IsFunc ζ (sqCondSet M) c)
    (hsteps : ∀ η ∈ ζ, ChainStep M p Good η (restrict c η) (apply c η))
    {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ) (h : η ∈ η') :
    apply c η ⊆ apply c η' ∧ sqTop (apply c η) ∈ sqTop (apply c η') := by
  have hpair : ZFSet.pair η (apply c η) ∈ restrict c η' :=
    pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hc)
      (by rw [dom_eq_of_isFunc hc]; exact hη), h⟩
  obtain ⟨hsub, hall⟩ := (hsteps η' hη').2.2.1 η h _ (chain_cond hc hη).1 hpair
  refine ⟨hsub, ?_⟩
  have hcη := (chain_cond hc hη).2
  have hcη' := (chain_cond hc hη').2
  exact hall _ (TransitiveModel.trans aleph2In_mem hcη.top_mem) ((topRel_iff hcη).mpr rfl) _
    (TransitiveModel.trans aleph2In_mem hcη'.top_mem) ((topRel_iff hcη').mpr rfl)

/-- The chain data at a limit stage. -/
theorem exists_boundData (hζ : ζ ∈ aleph2In M) (hlim : IsLimitOrdinal ζ)
    (hζω : ζ ⊆ aleph1In M) (hcM : c ∈ M) (hc : ZFSet.IsFunc ζ (sqCondSet M) c)
    (hsteps : ∀ η ∈ ζ, ChainStep M p Good η (restrict c η) (apply c η)) :
    ∃ t, BoundData M ζ c t := by
  obtain ⟨t, htM, ht, hte⟩ := exists_top_function hζ hcM hc
  have hcF := isFunction_of_isFunc hc
  have hζM : ζ ∈ M := TransitiveModel.trans aleph2In_mem hζ
  refine ⟨t, ?_⟩
  refine ⟨hζ, hlim, hcM, htM, hc, ht, hte, ?_, ?_, ?_, ?_⟩
  · intro η hη η' hη' hsub
    rcases ZFSet.IsOrdinal.mem_trichotomous (hlim.1.mem hη) (hlim.1.mem hη') with h | rfl | h
    · exact (ChainStep.earlier hc hsteps hη hη' h).1
    · exact fun _ h => h
    · exact (ZFSet.mem_irrefl _ (hsub h)).elim
  · intro η hη
    have hs : zfSucc η ∈ ζ := hlim.2.2 η hη
    refine ⟨zfSucc η, hs, ?_⟩
    rw [hte _ hη, hte _ hs]
    exact (ChainStep.earlier hc hsteps hη hs (mem_zfSucc_self η)).2
  · intro η hη hηl
    have hηM : η ∈ M := TransitiveModel.trans hζM hη
    have hTM : tImg t η ∈ M := tImg_mem htM hηM
    have hηζ : η ⊆ ζ := hlim.1.subset_of_mem hη
    have htop : TopSet M η (restrict c η) (tImg t η) := by
      intro x _
      rw [mem_tImg]
      constructor
      · rintro ⟨η', hη', hx⟩
        have hη'ζ : η' ∈ ζ := hηζ hη'
        have hx' : x = sqTop (apply c η') := by
          rw [← hte _ hη'ζ]; exact (apply_eq_of_mem (isFunction_of_isFunc ht) hx).symm
        refine ⟨η', hη', apply c η', (chain_cond hc hη'ζ).1, ?_, ?_⟩
        · exact pair_mem_restrict.mpr ⟨pair_apply_mem hcF
            (by rw [dom_eq_of_isFunc hc]; exact hη'ζ), hη'⟩
        · exact (topRel_iff (chain_cond hc hη'ζ).2).mpr hx'
      · rintro ⟨η', hη', v, hvM, hv, hrel⟩
        obtain ⟨hv1, hv2⟩ := pair_mem_restrict.mp hv
        have hη'ζ : η' ∈ ζ := hηζ hη'
        have hveq : v = apply c η' := (apply_eq_of_mem hcF hv1).symm
        subst hveq
        refine ⟨η', hη', ?_⟩
        rw [(topRel_iff (chain_cond hc hη'ζ).2).mp hrel, ← hte _ hη'ζ]
        exact pair_apply_mem (isFunction_of_isFunc ht)
          (by rw [dom_eq_of_isFunc ht]; exact hη'ζ)
    have hS := (hsteps η hη).2.2.2.1 hηl (tImg t η) hTM htop
      (ZFSet.sUnion (tImg t η)) (TransitiveModel.sUnion_mem hTM)
      (fun z _ => ZFSet.mem_sUnion)
    exact ⟨mem_dom.mpr ⟨_, hS⟩, apply_eq_of_mem (chain_cond hc hη).2.1 hS⟩
  · intro η hη
    have hηM : η ∈ M := TransitiveModel.trans hζM hη
    exact isCountableIn_tImg htM ht aleph2In_mem hηM (hlim.1.subset_of_mem hη)
      (isCountableIn_of_mem_aleph1In (hζω hη))

end Consequences

end ChainStep

end TopologyByExample.Forcing
