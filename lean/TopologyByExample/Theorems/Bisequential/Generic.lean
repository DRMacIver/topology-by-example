/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Proper
public import TopologyByExample.Theorems.PFAFor

/-!
# A long chain of compact sets and open covers

Apply the Proper Forcing Axiom to obtain unbounded heights and
arbitrarily large depths. Each compact set then escapes arbitrarily
long initial parts of all earlier covers with only finitely many
exceptions at each depth.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

namespace Setup

variable {X : Type u} [TopologicalSpace X] {D : Setup X}

open Code

/-- Require a support above a given height and a lower bound on depth. -/
def request (D : Setup X) (α : OmegaOne) (n : ℕ) : Set D.Chain :=
  {p | (∃ M ∈ p.val, α < M.ht) ∧ n ≤ p.depth}

theorem cofinal (D : Setup X) (α : OmegaOne) (n : ℕ) : IsCofinal (D.request α n) := by
  intro p
  let s := insert (rank α) p.atoms
  let M : D.Support :=
    { val := D.rules.hull s ∅
      count := D.rules.count (p.finite_atoms.countable.insert _) countable_empty
      closed := fun _ hs hf _ h ↦ D.rules.closed s hs hf (Or.inl h) }
  have hs : s ⊆ M.val := D.rules.seed s ∅
  obtain ⟨r, hr, hm, hn⟩ := p.top M ((subset_insert _ _).trans hs) n
  exact ⟨r, ⟨⟨M, hm, M.lt_ht (hs (mem_insert _ _))⟩, hn⟩, hr⟩

open Cardinal Ordinal

/-- The height and depth requirements. -/
def requests (D : Setup X) : Set (Set D.Chain) :=
  range fun t : OmegaOne × ℕ ↦ D.request t.1 t.2

theorem generic (hp : PFAFor.{u}) (D : Setup X) :
    ∃ G : Set D.Chain, IsGenericFilter D.requests G := by
  apply hp.cofinal _ D.isProper
  · rintro _ ⟨t, rfl⟩
    exact D.cofinal _ _
  · have h : #OmegaOne = ℵ₁ := by
      change #(ω₁ : Ordinal.{0}).ToType = _
      rw [mk_toType, card_omega]
    have he : #(OmegaOne × ℕ) = ℵ₁ := by
      rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, h, mk_nat,
        mul_aleph0_eq aleph0_lt_aleph_one.le]
    simpa [he, requests] using mk_range_le_lift
      (f := fun t : OmegaOne × ℕ ↦ D.request t.1 t.2)

variable {G : Set D.Chain}

/-- Extract a sequence of supports in strictly increasing order of height. -/
theorem increasing (hg : IsGenericFilter D.requests G) :
    ∃ f : OmegaOne → D.Support, (∀ a, ∃ p ∈ G, f a ∈ p.val) ∧
      StrictMono fun a ↦ (f a).ht := by
  have step (S : Set D.Support) (hs : S.Countable) :
      ∃ N : D.Support, (∃ p ∈ G, N ∈ p.val) ∧ ∀ M ∈ S, M.ht < N.ht := by
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hs.image Support.ht)
    obtain ⟨p, hp, ⟨N, hn, hl⟩, -⟩ := hg.2 _ (mem_range_self (α, 0))
    exact ⟨N, ⟨p, hp, hn⟩, fun M h ↦ (hα (mem_image_of_mem _ h)).trans_lt hl⟩
  let next (a : OmegaOne) (g : ∀ j < a, D.Support) : D.Support := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact (step (range fun j : Iio a ↦ g j j.property) (countable_range _)).choose
  let f : OmegaOne → D.Support := wellFounded_lt.fix next
  have aux (a : OmegaOne) : (∃ p ∈ G, f a ∈ p.val) ∧ ∀ j < a, (f j).ht < (f a).ht := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    let S := range fun j : Iio a ↦ f j
    have he : f a = (step S (countable_range _)).choose := wellFounded_lt.fix_eq next a
    obtain ⟨hm, hl⟩ := (step S (countable_range _)).choose_spec
    exact ⟨he.symm ▸ hm, fun j hj ↦ he.symm ▸ hl _ ⟨⟨j, hj⟩, rfl⟩⟩
  exact ⟨f, fun a ↦ (aux a).1, fun a b h ↦ (aux b).2 a h⟩

/-- Finite exceptions at each bound on the first covering time. -/
theorem escapes (hp : PFAFor.{u}) (D : Setup X) :
    ∃ f : OmegaOne → D.Support, ∀ δ : OmegaOne, ∀ n : ℕ,
      {α | α < δ ∧ ∃ m ≤ n, (f δ).K ⊆ (f α).U m}.Finite := by
  obtain ⟨G, hg⟩ := D.generic hp
  obtain ⟨f, hf, hmono⟩ := increasing hg
  have hi : Function.Injective f := fun _ _ h ↦ hmono.injective (congrArg Support.ht h)
  refine ⟨f, fun δ n ↦ ?_⟩
  obtain ⟨p, hp', hδ⟩ := hf δ
  obtain ⟨r, hr, -, hn⟩ := hg.2 _ (mem_range_self (δ, n + 1))
  obtain ⟨s, hs, hps, hrs⟩ := hg.1.2.1 p hp' r hr
  apply (s.finite.preimage hi.injOn).subset
  rintro α ⟨ha, m, hm, hcover⟩
  obtain ⟨t, ht, hα⟩ := hf α
  obtain ⟨u, -, hsu, htu⟩ := hg.1.2.1 s hs t ht
  by_contra h
  exact hsu.2.2 _ (htu.1 hα) h _ (hps.1 hδ) (hmono ha) m
    ((Nat.lt_succ_of_le hm).trans_le (hn.trans hrs.2.1)) hcover

end Setup

end TopologyByExample.Bisequential
