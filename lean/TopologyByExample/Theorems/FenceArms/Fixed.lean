/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FenceArms.Space
public import TopologyByExample.Theorems.FenceArms.Thin
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Compact sets and fixed points on a family of fences

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting Lean arguments supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FenceArms

noncomputable section

variable {I : Type*} {𝒰 : Ultrafilter ℕ}

local notation "A" => (I × ℕ)

local notation "X" => Space I 𝒰
local notation "pt" => @node I 𝒰
local notation "p" => @tip I 𝒰

theorem anticompact (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) : AnticompactSpace X := by
  classical
  refine ⟨fun K hK ↦ ?_⟩
  suffices (pt ⁻¹' K).Finite by
    refine ((this.image pt).insert p).subset ?_
    intro x h
    cases x with
    | none => exact Or.inl rfl
    | some a => exact Or.inr ⟨a, h, rfl⟩
  by_contra hi
  obtain ⟨B, hb, hbi, hbs⟩ := sparse h𝒰 _ hi
  obtain ⟨U, ho, hp, h⟩ := avoid hbs
  have cp : IsCompact (K \ U) := hK.diff ho
  obtain ⟨s, hs⟩ := cp.elim_finite_subcover (star (𝒰 := 𝒰)) starOpen (by
    intro x hx
    cases x with
    | none => exact (hx.2 hp).elim
    | some a => exact mem_iUnion.mpr ⟨a, own a⟩)
  have fin : (⋃ a ∈ s, star (𝒰 := 𝒰) a).Finite := s.finite_toSet.biUnion fun a _ ↦ starFin a
  have inj : Function.Injective pt := fun _ _ h ↦ Option.some.inj h
  exact hbi ((fin.preimage inj.injOn).subset fun a ha ↦ hs ⟨hb ha, h ha⟩)

/-- On the arm containing the image of the tip, the image indices cannot
cross the diagonal without touching it. -/
theorem fixed (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) : FixedPointProperty X := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  by_contra h
  have nf (a : A) : f (pt a) ≠ pt a := fun he ↦ h ⟨_, he⟩
  have preserve {a b : A} (hab : R a b) {U : Set X} (ho : IsOpen U)
      (hin : f (pt a) ∈ U) : f (pt b) ∈ U :=
    ((op _).mp (ho.preimage hf)).1 a b hin hab
  have fwd {a b c : A} (hab : R a b) (he : f (pt a) = pt c) :
      ∃ d, f (pt b) = pt d ∧ R c d := by
    obtain ⟨d, hd, hd'⟩ := preserve hab (starOpen c) (he.symm ▸ own c)
    exact ⟨d, hd'.symm, hd⟩
  have back {a b d : A} (hab : R a b) (he : f (pt b) = pt d) :
      ∃ c, f (pt a) = pt c ∧ R c d := by
    cases e : f (pt a) with
    | none =>
      obtain ⟨U, ho, hp, hd⟩ := avoid (𝒰 := 𝒰) (finiteSmall (finite_singleton d))
      have hm : f (pt a) ∈ U := e.symm ▸ hp
      exact (hd (mem_singleton d) (he ▸ preserve hab ho hm)).elim
    | some c =>
      obtain ⟨d', hd', hr⟩ := fwd hab (c := c) e
      have eq : d' = d := Option.some.inj (hd'.symm.trans he)
      subst d'
      exact ⟨c, rfl, hr⟩
  cases e : f p with
  | none => exact h ⟨p, e⟩
  | some a =>
    obtain ⟨i, m⟩ := a
    have descend (n k : ℕ) (he : f (pt (i, n)) = pt (i, k)) (hlt : k < n) : False := by
      induction n generalizing k with
      | zero => omega
      | succ n ih =>
        have ne (l : ℕ) (hl : f (pt (i, n)) = pt (i, l)) : l ≠ n :=
          fun eq ↦ nf (i, n) (eq ▸ hl)
        by_cases hn : n % 2 = 0
        · have hab : R (i, n) (i, n + 1) :=
            Or.inr ⟨hn, rfl, by dsimp; omega, by dsimp; omega⟩
          obtain ⟨⟨j, l⟩, hl, hr⟩ := back hab he
          have eq : j = i := (nearR hr).1
          subst j
          apply ih l hl
          have := ne l hl
          rcases hr with eq | ⟨hp, hr⟩
          · have h' : l = k := congrArg Prod.snd eq
            omega
          · change l % 2 = 0 at hp
            have h' : l ≤ k + 1 := hr.2.1
            omega
        · have hab : R (i, n + 1) (i, n) :=
            Or.inr ⟨by dsimp; omega, rfl, by dsimp; omega, by dsimp; omega⟩
          obtain ⟨⟨j, l⟩, hl, hr⟩ := fwd hab he
          have eq : i = j := (nearR hr).1
          subst j
          apply ih l hl
          have := ne l hl
          rcases hr with eq | ⟨hp, hr⟩
          · have h' : k = l := congrArg Prod.snd eq
            omega
          · change k % 2 = 0 at hp
            have h' : l ≤ k + 1 := hr.2.2
            omega
    have hu := ((op _).mp ((starOpen (𝒰 := 𝒰) (i, m)).preimage hf)).2
      (show f p ∈ star (i, m) from e.symm ▸ own _)
    obtain ⟨n, hn, hn'⟩ := escape h𝒰 hu i (m + 1)
    have hin : f (pt (i, n)) ∈ star (i, m) := not_not.mp hn'
    obtain ⟨⟨j, k⟩, hr, he⟩ := hin
    have eq : i = j := (nearR hr).1
    subst j
    exact descend n k he.symm (lt_of_le_of_lt (nearR hr).2.2 hn)

end

end TopologyByExample.FenceArms
