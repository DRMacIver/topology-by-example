/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Bounds
import Mathlib.Data.Fintype.Order

/-!
# Diamond guesses reflect all finite tuples

At a correctly guessed level closed under the previous bounds,
the avoidance case is incompatible with the local extension test.

The original argument for pairs was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.

Codex (OpenAI's AI model), working under the direction of David R. MacIver,
adapted that argument here to arbitrary finite tuples.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open Order

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row} {n : ℕ}

/-- The relations decoded at a stage. -/
def guesses (g : OrdinalCombinatorics.DiamondSequence) (e : (Σ n, Fin n → Node) → Ω)
    (a : Ω) (n : ℕ) : Set (Fin n → Node) :=
  {p | e ⟨n,p⟩ ∈ g.guess a}

/-- A tree satisfying the stage conditions for diamond guesses
reflects relations on tuples of every finite length. -/
theorem reflection (g : OrdinalCombinatorics.DiamondSequence)
    {e : (Σ n, Fin n → Node) → Ω} (he : Injective e)
    (hf : ∀ a, Step (guesses g e a) f a (f a)) : Reflects f := by
  intro n R a₀
  let c (p : Fin n → Node) := e ⟨n,p⟩
  have hc : Injective c := fun _ _ h ↦ eq_of_heq (Sigma.mk.inj (he h)).2
  choose φ hφ hφ' using fun t ↦ bound c R t f
  obtain ⟨a,ha,ha',hb⟩ := g.stationary (c '' R) ((closed_club φ).inter
    (by rw [RudinDowker.cof_index 0]; simp) (isClub_Ioi a₀))
  change ∀ t < a, φ t < a at ha'
  have : Nonempty (Iio a) := ⟨⟨a₀,hb⟩⟩
  have hlim : ∀ b, ¬ b ⋖ a := fun b h ↦ h.2 (hφ b) (ha' b h.lt)
  have hcode (p : Fin n → Node) (hl : ∀ i, (p i).1 < a) :
      p ∈ guesses g e a n ↔ p ∈ R := by
    change c p ∈ g.guess a ↔ _
    rw [ha]
    refine ⟨?_,fun hp ↦ ⟨mem_image_of_mem _ hp,?_⟩⟩
    · rintro ⟨⟨q,hq,h⟩,-⟩
      exact hc h ▸ hq
    obtain ⟨t,ht⟩ := Finite.exists_le fun i ↦ (⟨(p i).1,hl i⟩ : Iio a)
    exact (hφ' _ p ht).1.trans (ha' t.val t.property)
  refine ⟨a,hb,fun x π hx hw ↦ ?_⟩
  have hpre (u : Fin n → Node) (hu : Below f a (f a ∘ π) u) : Below f a x u :=
    fun i ↦ ⟨(hu i).1,((hx i).mono (hu i).1.le).trans (hu i).2⟩
  rcases (hf a).generic hlim ⟨a₀,hb⟩ n π with ⟨p,hp,hl⟩ | ⟨u,hu,hn⟩
  · exact ⟨p,(hcode p fun i ↦ (hl i).1).mp hp,hpre p hl⟩
  obtain ⟨t,ht⟩ := Finite.exists_le fun i ↦ (⟨(u i).1,(hu i).1⟩ : Iio a)
  obtain ⟨q,hq,hl,hs,p,hp,hr⟩ := (hφ' _ u ht).2 π (hw u (hpre u hu))
  have hla (i) := (hl i).trans (ha' _ t.property)
  exact (hn q hq hla hs ⟨p,(hcode p fun i ↦ (hr i).1.trans_lt (hla i)).mpr hp,hr⟩).elim

end TopologyByExample.ProjectivePowers
