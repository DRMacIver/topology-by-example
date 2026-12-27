/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemBounds

/-!
# A criterion for disjoint ladder tails on bounded sets

Cofinal sets cut each initial part into gaps. Almost disjointness
takes care of finitely many labels for which no gap is available.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set Order

variable {Γ T : Type} [LinearOrder Γ] {S : Set Γ}

/-- Below γ every tip outside E has a final interval below it avoiding C. -/
def Gaps (S : Set Γ) (γ : Γ) (C E : Set Γ) : Prop :=
  ∀ i : S, i.val < γ → i.val ∉ E → ∃ b < i.val, ∀ c ∈ C, b < c → i.val ≤ c

/-- At each bound there are gaps except at finitely many tips. -/
def HasGaps (S : Set Γ) : Prop :=
  ∀ γ, ∃ C E : Set Γ, C ⊆ Iio γ ∧ (∀ a < γ, ∃ c ∈ C, a ≤ c) ∧ E.Finite ∧ Gaps S γ C E

namespace Ladders

variable [WellFoundedLT Γ] (L : Ladders S) (tag : ℕ → T)

theorem disjoint_in_gaps {γ : Γ} {C E : Set Γ} (hc : C ⊆ Iio γ)
    (hco : ∀ a < γ, ∃ c ∈ C, a ≤ c) (hg : Gaps S γ C E)
    (ih : ∀ b < γ, (L.system tag).Separated {i | i.val ≤ b}) :
    (L.system tag).Separated {i | i.val < γ ∧ i.val ∉ E} := by
  let B := {i : S | i.val < γ ∧ i.val ∉ E}
  have aux (i : S) : ∃ k, i ∈ B → ∀ n ≥ k, ∀ c ∈ C, (L i).rung n ≤ c → i.val ≤ c := by
    by_cases hi : i ∈ B
    · obtain ⟨b, hb, hv⟩ := hg i hi.1 hi.2
      obtain ⟨k, hk⟩ := (L i).cofinal _ hb
      refine ⟨k, fun _ n hn c h he ↦ hv _ h ?_⟩
      exact (hk.trans_le ((L i).strict.monotone hn)).trans_le he
    exact ⟨0, fun h ↦ (hi h).elim⟩
  have least (i : S) : ∃ u, i.val < γ → IsLeast (C ∩ Ici i.val) u := by
    by_cases hi : i.val < γ
    · obtain ⟨u, hu, hm⟩ := wellFounded_lt.has_min (C ∩ Ici i.val) (hco i.val hi)
      exact ⟨u, fun _ ↦ ⟨hu, fun x hx ↦ le_of_not_gt (hm x hx)⟩⟩
    exact ⟨γ, fun h ↦ (hi h).elim⟩
  have lower (b : Γ) : ∃ f, b < γ → (L.system tag).Cuts {i | i.val ≤ b} f := by
    by_cases hb : b < γ
    · exact (ih b hb).imp fun _ h _ ↦ h
    exact ⟨fun _ ↦ 0, fun h ↦ (hb h).elim⟩
  choose k hk using aux
  choose u hu using least
  choose f hf using lower
  refine ⟨fun i ↦ max (k i) (f (u i) i), ?_⟩
  intro i hi j hj n hn m hm he
  have eq : (L i).rung n = (L j).rung m := congrArg Prod.fst he
  have ha := hu i hi.1
  have hb := hu j hj.1
  have hij := hk i hi n ((le_max_left _ _).trans hn) _ hb.1.1
    (eq.trans_le ((L j).below m).le |>.trans hb.1.2)
  have hji := hk j hj m ((le_max_left _ _).trans hm) _ ha.1.1
    (eq.symm.trans_le ((L i).below n).le |>.trans ha.1.2)
  have eu : u i = u j := le_antisymm (ha.2 ⟨hb.1.1, hij⟩) (hb.2 ⟨ha.1.1, hji⟩)
  have hm' : f (u j) j ≤ m := (le_max_right _ _).trans hm
  rw [← eu] at hm'
  exact hf (u i) (hc ha.1.1) i ha.1.2 j hji n ((le_max_right _ _).trans hn) m hm' he

theorem separates_of_gaps (hs : HasGaps S) : L.SeparatesInitial tag := by
  intro γ
  induction γ using WellFoundedLT.induction with
  | _ γ ih =>
  obtain ⟨C, E, hc, hco, he, hg⟩ := hs γ
  have ht : ((Subtype.val : S → Γ) ⁻¹' insert γ E).Finite :=
    (he.insert γ).preimage Subtype.val_injective.injOn
  apply ((disjoint_in_gaps L tag hc hco hg ih).union_finite ht).mono
  intro i hi
  rcases lt_or_eq_of_le (show i.val ≤ γ from hi) with hl | h
  · by_cases h : i.val ∈ E
    · exact Or.inr (Or.inr h)
    exact Or.inl ⟨hl, h⟩
  exact Or.inr (Or.inl h)

end Ladders

end TopologyByExample.LadderSystems
