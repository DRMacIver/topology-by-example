/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeNormality.Unpredictable
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Axioms.ClubGuessingStar

/-!
# Weak diamonds on stationary sets and unpredictability

If each stationary set of countable ordinals carries a weak diamond, for predictions which are
right stationarily often, then the unpredictability principle holds. Given a relation `Q` the
prediction at `e`, for a function `r`, is whether there are infinitely many `m` for which no `a < e`
satisfies `Q e m a (r a)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoherentNormality

/-- The countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- A set of countable ordinals which has, for each function, a nonminimal member closed under this
function is stationary. -/
theorem isStationary_of_forall_closed {E : Set Ω₁}
    (hE : ∀ h : Ω₁ → Ω₁, ∃ e ∈ E, (∃ b, b < e) ∧ ∀ b < e, h b < e) : IsStationary E := by
  intro C hC
  have hnext (b : Ω₁) : ∃ c ∈ C, b < c := by
    obtain ⟨b', hb'⟩ := exists_gt b
    obtain ⟨c, hc, hbc⟩ := hC.isCofinal b'
    exact ⟨c, hc, hb'.trans_le hbc⟩
  choose g hgC hg using hnext
  obtain ⟨e, heE, ⟨b, hb⟩, he⟩ := hE g
  refine ⟨e, heE, hC.isLUB_mem (t := g '' Iio e) (image_subset_iff.mpr fun c _ ↦ hgC c)
    ⟨g b, b, hb, rfl⟩ ⟨?_, fun u hu ↦ ?_⟩⟩
  · rintro _ ⟨c, hc, rfl⟩
    exact (he c hc).le
  · by_contra! hlt
    exact (hg u).not_ge (hu ⟨u, hlt, rfl⟩)

/-- The nonminimal ordinals closed under a function on the countable ordinals form a club. -/
theorem isClub_nonminimal_closed (h : Ω₁ → Ω₁) :
    IsClub {e | (∃ b, b < e) ∧ ∀ b < e, h b < e} := by
  obtain ⟨m, -, hm⟩ := WellFounded.has_min
    (wellFounded_lt (α := Ω₁)) univ univ_nonempty
  have : {e | (∃ b, b < e) ∧ ∀ b < e, h b < e} = {e | ∀ b < e, h b < e} ∩ Ioi m := by
    ext e
    exact and_comm.trans (and_congr_right fun _ ↦
      ⟨fun ⟨b, hb⟩ ↦ (not_lt.mp (hm b (mem_univ b))).trans_lt hb, fun he ↦ ⟨m, he⟩⟩)
  rw [this]
  exact (IsClub.diag OrdinalCombinatorics.omegaOne_cof_ne_aleph0
    fun b ↦ isClub_Ioi (h b)).inter_Ioi m

/-- The weak diamond on all stationary subsets of the set of the ordinals below `o`. -/
private def WeakDiamondOn (o : Ordinal.{0}) : Prop :=
  ∀ S : Set o.ToType, IsStationary S → ∀ G : o.ToType → (o.ToType → o.ToType) → Prop,
    (∀ e r s, EqOn r s (Iio e) → (G e r ↔ G e s)) →
    ∃ A : Set o.ToType, ∀ r : o.ToType → o.ToType, IsStationary {e ∈ S | e ∈ A ↔ G e r}

/-- A weak diamond on each stationary set, with predictions right stationarily often, implies the
unpredictability principle. -/
theorem unpredictabilityPrinciple_of_weakDiamond
    (h : ∀ S : Set OmegaOne, IsStationary S → ∀ G : OmegaOne → (OmegaOne → OmegaOne) → Prop,
      (∀ e r s, EqOn r s (Iio e) → (G e r ↔ G e s)) →
      ∃ A : Set OmegaOne, ∀ r : OmegaOne → OmegaOne, IsStationary {e ∈ S | e ∈ A ↔ G e r}) :
    UnpredictabilityPrinciple := by
  -- the two well-ordered sets of the countable ordinals are given by equal ordinals
  have ho : Ordinal.omega ((0 : ℕ) + 1) = Ordinal.omega 1 := by rw [Nat.cast_zero, zero_add]
  replace h : WeakDiamondOn (Ordinal.omega ((0 : ℕ) + 1)) := by rw [ho]; exact h
  replace h : ∀ S : Set Ω₁, IsStationary S → ∀ G : Ω₁ → (Ω₁ → Ω₁) → Prop,
      (∀ e r s, EqOn r s (Iio e) → (G e r ↔ G e s)) →
      ∃ A : Set Ω₁, ∀ r : Ω₁ → Ω₁, IsStationary {e ∈ S | e ∈ A ↔ G e r} := h
  intro E Q hE
  obtain ⟨A, hA⟩ := h E (isStationary_of_forall_closed hE)
    (fun e r ↦ ∀ n : ℕ, ∃ m, n < m ∧ ¬∃ a < e, Q e m a (r a)) fun e r s hrs ↦ by
      refine forall_congr' fun n ↦ exists_congr fun m ↦ and_congr_right fun _ ↦ not_congr
        (exists_congr fun a ↦ and_congr_right fun ha ↦ ?_)
      rw [hrs ha]
  refine ⟨A, fun r g ↦ ?_⟩
  obtain ⟨e, ⟨heE, he⟩, hb, hg⟩ := hA r (isClub_nonminimal_closed g)
  refine ⟨e, heE, hb, hg, ?_⟩
  by_cases heA : e ∈ A
  · exact Or.inl ⟨heA, he.mp heA⟩
  · refine Or.inr ⟨heA, fun n ↦ ?_⟩
    have hn := mt he.mpr heA
    push Not at hn
    obtain ⟨k, hk⟩ := hn
    exact ⟨max n k + 1, by omega, hk _ (by omega)⟩

end TopologyByExample.CoherentNormality
