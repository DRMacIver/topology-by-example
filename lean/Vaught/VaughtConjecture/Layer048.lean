/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer028
public import VaughtConjecture.Layer043
public import VaughtConjecture.Layer045

/-!
# `VaughtConjecture.Layer048`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ExpansionIsomorphism
section _Consolidated_001

/-! # Reduction preserves the specified isomorphism

Between models at a fixed block, a bijection is an isomorphism iff it is an
isomorphism of their reducts to any lower block. The lift keeps that bijection
literally; reduction gives an equivalence of isomorphism types, compatible with
identity, inverse and composition. In particular the sets of automorphisms are
equal on the same carrier, not merely abstractly isomorphic.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.KnightRealization

open TypeTower

universe w w' w''
variable {M : Type w} {N : Type w'} {P : Type w''} {σ ρ : Ordinal.{0}}
  {W : KnightRealization (blockStage ρ) M}
  {V : KnightRealization (blockStage ρ) N}
  {Z : KnightRealization (blockStage ρ) P}

/-- The very bijection giving an isomorphism of lower reducts preserves the
upper models. No choice of a new permutation is involved. -/
theorem isIso_of_reduct_isIso (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel)
    {e : M ≃ N}
    (he : (W.reduct (blockStage_mono h)).IsIso (V.reduct (blockStage_mono h)) e) :
    W.IsIso V e := by
  have hWV : W.map e = V := by
    apply eq_of_reduct_eq_of_le ρ σ h _ _ (hW.map e) hV
    rw [Realization.reduct_map]
    exact he.map_eq
  rw [← hWV]
  exact fun {n} t => Realization.isIso_map e W (n := n) t

/-- Isomorphism of a specified bijection is unchanged by reduction. -/
theorem isIso_reduct_iff (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel)
    (e : M ≃ N) :
    (W.reduct (blockStage_mono h)).IsIso (V.reduct (blockStage_mono h)) e ↔
      W.IsIso V e :=
  ⟨isIso_of_reduct_isIso h hW hV, Realization.IsIso.reduct (blockStage_mono h)⟩

/-- Lift a specified reduct isomorphism, keeping its underlying bijection. -/
def liftReductIso (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel)
    (i : (W.reduct (blockStage_mono h)).Iso (V.reduct (blockStage_mono h))) :
    W.Iso V :=
  ⟨i.1, isIso_of_reduct_isIso h hW hV i.2⟩

@[simp] theorem liftReductIso_val (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel)
    (i : (W.reduct (blockStage_mono h)).Iso (V.reduct (blockStage_mono h))) :
    (liftReductIso h hW hV i).1 = i.1 := rfl

/-- Reduction is an equivalence on the actual isomorphisms, not just `Nonempty`. -/
noncomputable def reductIsoEquiv (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel) :
    W.Iso V ≃ (W.reduct (blockStage_mono h)).Iso (V.reduct (blockStage_mono h)) where
  toFun := Realization.Iso.reduct (blockStage_mono h)
  invFun := liftReductIso h hW hV
  left_inv _ := Subtype.ext rfl
  right_inv _ := Subtype.ext rfl

@[simp] theorem liftReductIso_refl (h : σ ≤ ρ) (hW : W.IsModel) :
    liftReductIso h hW hW (Realization.Iso.refl _) = Realization.Iso.refl W :=
  Subtype.ext rfl

@[simp] theorem liftReductIso_symm (h : σ ≤ ρ) (hW : W.IsModel) (hV : V.IsModel)
    (i : (W.reduct (blockStage_mono h)).Iso (V.reduct (blockStage_mono h))) :
    liftReductIso h hV hW i.symm = (liftReductIso h hW hV i).symm :=
  Subtype.ext rfl

@[simp] theorem liftReductIso_trans (h : σ ≤ ρ)
    (hW : W.IsModel) (hV : V.IsModel) (hZ : Z.IsModel)
    (i : (W.reduct (blockStage_mono h)).Iso (V.reduct (blockStage_mono h)))
    (j : (V.reduct (blockStage_mono h)).Iso (Z.reduct (blockStage_mono h))) :
    liftReductIso h hW hZ (i.trans j) =
      (liftReductIso h hW hV i).trans (liftReductIso h hV hZ j) :=
  Subtype.ext rfl

/-- Automorphisms are the same permutations before and after reduction. -/
theorem automorphisms_reduct_eq (h : σ ≤ ρ) (hW : W.IsModel) :
    {e : M ≃ M | (W.reduct (blockStage_mono h)).IsIso (W.reduct (blockStage_mono h)) e} =
      {e : M ≃ M | W.IsIso W e} :=
  Set.ext fun e => isIso_reduct_iff h hW hW e

end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.PartialExpansion
section _Consolidated_002

/-! # Expansion as a unique partial operation

The domain is the existing literal, same-carrier model-expansion predicate. On that domain,
reduct injectivity makes any chosen witness unique. Reduction gives downward domain closure
and coherent values; transport along a specified isomorphism retains its underlying bijection.
Nothing here produces a limit expansion or lifts an arbitrary embedding.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.PartialExpansion

open TypeTower KnightRealization

universe w w'
variable {M : Type w} {N : Type w'} {σ τ ρ : Ordinal.{0}}

/-- Realizations admitting an actual model expansion on the same carrier. -/
abbrev Domain (h : σ ≤ ρ) (M : Type w) :=
  {R : KnightRealization (blockStage σ) M //
    R.ProlongsToOnIn IsModelClass (blockStage_mono h)}

/-- Expansion is only defined on its existence domain. -/
noncomputable def value (h : σ ≤ ρ) (R : Domain h M) : KnightRealization (blockStage ρ) M :=
  R.2.choose

theorem isModel (h : σ ≤ ρ) (R : Domain h M) : (value h R).IsModel :=
  R.2.choose_spec.1

@[simp] theorem reduct_value (h : σ ≤ ρ) (R : Domain h M) :
    (value h R).reduct (blockStage_mono h) = R.1 :=
  R.2.choose_spec.2

/-- Independence from the particular expansion witness, not merely from its existence proof. -/
theorem value_eq (h : σ ≤ ρ) (R : Domain h M)
    {W : KnightRealization (blockStage ρ) M} (hW : W.IsModel)
    (hWR : W.reduct (blockStage_mono h) = R.1) : value h R = W :=
  eq_of_reduct_eq_of_le ρ σ h _ _ (isModel h R) hW ((reduct_value h R).trans hWR.symm)

/-- Different witnesses for membership in the same domain give exactly the same expansion. -/
theorem value_eq_of_base_eq (h : σ ≤ ρ) {R S : Domain h M} (hRS : R.1 = S.1) :
    value h R = value h S := by
  exact congrArg (value h) (Subtype.ext hRS)

/-- An expansion to a higher block supplies one at every intermediate block. -/
theorem downward (hστ : σ ≤ τ) (hτρ : τ ≤ ρ)
    {R : KnightRealization (blockStage σ) M}
    (hR : R.ProlongsToOnIn IsModelClass (blockStage_mono (hστ.trans hτρ))) :
    R.ProlongsToOnIn IsModelClass (blockStage_mono hστ) := by
  obtain ⟨W, hW, hWR⟩ := hR
  exact ⟨W.reduct (blockStage_mono hτρ), hW.reduct _, by
    rw [Realization.reduct_reduct]; exact hWR⟩

/-- Independently supplied existence proofs at two heights produce coherent values. -/
theorem coherent (hστ : σ ≤ τ) (hτρ : τ ≤ ρ)
    (R : Domain (hστ.trans hτρ) M) (S : Domain hστ M) (hRS : R.1 = S.1) :
    (value (hστ.trans hτρ) R).reduct (blockStage_mono hτρ) = value hστ S := by
  apply (value_eq hστ S ((isModel _ R).reduct _) ?_).symm
  rw [Realization.reduct_reduct, reduct_value, hRS]

/-- The higher expansion also exists over the canonical intermediate value. -/
theorem above (hστ : σ ≤ τ) (hτρ : τ ≤ ρ) (R : Domain (hστ.trans hτρ) M) :
    (value hστ ⟨R.1, downward hστ hτρ R.2⟩).ProlongsToOnIn IsModelClass
      (blockStage_mono hτρ) :=
  ⟨value _ R, isModel _ R, coherent hστ hτρ R _ rfl⟩

/-- Expanding in two steps agrees with the one-step partial operation. -/
theorem value_trans (hστ : σ ≤ τ) (hτρ : τ ≤ ρ) (R : Domain (hστ.trans hτρ) M) :
    value hτρ ⟨value hστ ⟨R.1, downward hστ hτρ R.2⟩, above hστ hτρ R⟩ =
      value (hστ.trans hτρ) R :=
  value_eq hτρ _ (isModel _ R) (coherent hστ hτρ R _ rfl)

/-- At equal stages the partial operation is the identity on models. -/
theorem value_self (R : KnightRealization (blockStage σ) M) (hR : R.IsModel) :
    value le_rfl ⟨R, ⟨R, hR, Realization.reduct_refl R⟩⟩ = R :=
  value_eq le_rfl _ hR (Realization.reduct_refl R)

/-- Domain membership transports along the given carrier bijection. -/
theorem map_domain (h : σ ≤ ρ) (R : Domain h M) (e : M ≃ N) :
    (R.1.map e).ProlongsToOnIn IsModelClass (blockStage_mono h) :=
  ⟨(value h R).map e, (isModel h R).map e, by
    rw [Realization.reduct_map, reduct_value]⟩

/-- Naturality is literal equality after push-forward, not a newly chosen isomorphism. -/
theorem value_map (h : σ ≤ ρ) (R : Domain h M) (e : M ≃ N) :
    value h ⟨R.1.map e, map_domain h R e⟩ = (value h R).map e :=
  value_eq h _ ((isModel h R).map e) (by rw [Realization.reduct_map, reduct_value])

/-- The specified isomorphism between bases is the isomorphism between their expansions. -/
theorem isIso_value (h : σ ≤ ρ) (R : Domain h M) (S : Domain h N) (e : M ≃ N)
    (he : R.1.IsIso S.1 e) : (value h R).IsIso (value h S) e := by
  apply isIso_of_reduct_isIso h (isModel h R) (isModel h S)
  rw [reduct_value, reduct_value]
  exact fun {n} t => he (n := n) t

end VaughtConjecture.Knight.PartialExpansion

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LimitExpansion
section _Consolidated_003

/-! # Countable-limit expansion existence

A model that expands, on its own carrier, to every block below a countable limit `l` expands
to block `l` (`exists_model_at_limit_of_forall_lt`): choose a cofinal `ℕ`-sequence of blocks
(countability of `l` supplies the enumeration; the carrier need not be countable), take the
unique partial expansions at those blocks — coherent by expansion uniqueness — and apply the
constructed model-limit theorem.  This is the limit branch of the canonical-stop argument with
the stop rank replaced by an arbitrary countable limit and the lower witnesses supplied as a
hypothesis; `CanonicalStop` and the expansion-domain continuity theorem are its clients.
No stopping rank, termination, or terminal classification is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.KnightRealization

open TypeTower Cardinal

universe w

variable {M : Type w}

/-- **Expansion to a countable limit block** from expansions to every lower block. -/
theorem exists_model_at_limit_of_forall_lt {l : Ordinal.{0}} (hlim : Order.IsSuccLimit l)
    (hl : l < (aleph 1).ord) {R : KnightRealization (blockStage 0) M}
    (h : ∀ ξ, ξ < l → ∃ W : KnightRealization (blockStage ξ) M,
      W.IsModel ∧ W.reduct (blockStage_zero_le ξ) = R) :
    ∃ W : KnightRealization (blockStage l) M,
      W.IsModel ∧ W.reduct (blockStage_zero_le l) = R := by
  have h0 : (0 : Ordinal.{0}) < l := hlim.pos
  obtain ⟨g, hg1, hg2⟩ := exists_nat_enum_lt hl h0
  have hcs_lt : ∀ n, cofSeq 0 g n < l := cofSeq_lt h0 hg1
  have hmono : Monotone (cofSeq 0 g) := cofSeq_monotone 0 g
  let bases (n : ℕ) : PartialExpansion.Domain
      (zero_le : (0 : Ordinal.{0}) ≤ cofSeq 0 g n) M :=
    ⟨R, h _ (hcs_lt n)⟩
  let W (n : ℕ) := PartialExpansion.value _ (bases n)
  have hWm (n : ℕ) : (W n).IsModel := PartialExpansion.isModel _ (bases n)
  have hWr (n : ℕ) : (W n).reduct (blockStage_zero_le (cofSeq 0 g n)) = R :=
    PartialExpansion.reduct_value _ (bases n)
  have hc : Monotone fun n => blockStage (cofSeq 0 g n) := fun i j h =>
    blockStage_mono (hmono h)
  have hchain : IsReductChain hc W := by
    intro i j h
    exact PartialExpansion.coherent zero_le (hmono h) (bases j) (bases i) rfl
  have hδ : ∀ i, blockStage (cofSeq 0 g i) ≤ blockStage l := fun i =>
    blockStage_mono (hcs_lt i).le
  have hcof : ∀ γ : Ordinal.{0}, γ < (blockStage l).1 →
      ∃ i, γ < (blockStage (cofSeq 0 g i)).1 := fun γ hγ =>
    exists_lt_blockStage_of_cofinal hlim (fun ξ hξ => lt_cofSeq hlim hg2 hξ) hγ
  refine ⟨limitOfChain hc W hchain (blockStage l) hδ,
    IsModel.limitOfChain hc hchain hWm (blockStage l) hδ hcof, ?_⟩
  calc (limitOfChain hc W hchain (blockStage l) hδ).reduct (blockStage_zero_le l)
      = ((limitOfChain hc W hchain (blockStage l) hδ).reduct
          (hδ 0)).reduct (blockStage_zero_le (cofSeq 0 g 0)) := by
        rw [Realization.reduct_reduct]
    _ = (W 0).reduct (blockStage_zero_le (cofSeq 0 g 0)) := by
        rw [reduct_limitOfChain]
    _ = R := hWr 0

end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_003
