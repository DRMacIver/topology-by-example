/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDichotomy.Proper
public import TopologyByExample.Theorems.PFAFor

/-!
# An uncountable set almost covered on each countable subset

Apply the Proper Forcing Axiom to obtain supports of unbounded height.
Every countable set of their points lies below a single later support,
whose chosen set contains all but finitely many of those points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.AlphaDichotomy

open SetTheory

universe u

namespace System

variable {X : Type u} {D : System X}

open Code

/-- Conditions with a support above the specified ordinal. -/
def request (D : System X) (α : OmegaOne) : Set D.Chain :=
  {p | ∃ M ∈ p.val, α < M.ht}

theorem cofinal (D : System X) (α : OmegaOne) : IsCofinal (D.request α) := by
  intro p
  let s := insert (rank α) p.atoms
  let M : D.Support :=
    { val := D.rules.hull s ∅
      count := D.rules.count (p.finite_atoms.countable.insert _) countable_empty
      closed := fun _ hs hf _ h ↦ D.rules.closed s hs hf (Or.inl h) }
  have hs : s ⊆ M.val := D.rules.seed s ∅
  obtain ⟨r, hr, hm⟩ := p.top M ((subset_insert _ _).trans hs)
  exact ⟨r, ⟨M, hm, M.lt_ht (hs (mem_insert _ _))⟩, hr⟩

open Cardinal Ordinal in
theorem generic (hp : PFAFor.{u}) (D : System X) :
    ∃ G : Set D.Chain, IsGenericFilter (range D.request) G := by
  apply hp.cofinal _ D.isProper
  · rintro _ ⟨α, rfl⟩
    exact D.cofinal _
  · have h : #OmegaOne = ℵ₁ := by
      change #(ω₁ : Ordinal.{0}).ToType = _
      rw [mk_toType, card_omega]
    simpa [h] using mk_range_le_lift (f := D.request)

/-- The points from the generic chain. -/
def points (G : Set D.Chain) : Set X :=
  {x | ∃ p ∈ G, ∃ M ∈ p.val, M.point = x}

variable {G : Set D.Chain}

/-- Every countable part of the point set omits a still later point
and is almost contained in a corresponding set. -/
theorem bound (hg : IsGenericFilter (range D.request) G)
    (T : Set X) (ht : T ⊆ points G) (hc : T.Countable) :
    ∃ y ∈ points G, y ∉ T ∧ ∃ B, D.valid y B ∧ (T \ B).Finite := by
  have : Countable T := hc.to_subtype
  choose p hp M hm he using fun x : T ↦ ht x.property
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable
    (countable_range fun x : T ↦ (M x).ht)
  obtain ⟨r, hr, N, hn, hl⟩ := hg.2 _ (mem_range_self α)
  have hlt (x : T) : (M x).ht < N.ht := (hα (mem_range_self x)).trans_lt hl
  refine ⟨N.point, ⟨r, hr, N, hn, rfl⟩, ?_, N.side, N.valid, ?_⟩
  · intro hx
    let x : T := ⟨N.point, hx⟩
    obtain ⟨s, -, hps, hrs⟩ := hg.1.2.1 (p x) (hp x) r hr
    exact (M x).ne_point (s.nested _ (hps.1 (hm x)) _ (hrs.1 hn) (hlt x)) (he x)
  · refine (r.finite.image Support.point).subset ?_
    rintro y ⟨hy, hy'⟩
    let x : T := ⟨y, hy⟩
    obtain ⟨s, -, hps, hrs⟩ := hg.1.2.1 (p x) (hp x) r hr
    refine ⟨M x, ?_, he x⟩
    by_contra h
    have hw := hrs.2 _ (hps.1 (hm x)) h _ hn (hlt x)
    rw [he] at hw
    exact hy' hw

end System

namespace Setup

variable {X : Type u}

/-- The point set is uncountable and meets each small set finitely. -/
theorem uncountable (hp : PFAFor.{u}) (D : Setup X) :
    ∃ Y : Set X, ¬ Y.Countable ∧ ∀ K : Set X, Small D.I K → (Y ∩ K).Finite := by
  obtain ⟨G, hg⟩ := D.system.generic hp
  refine ⟨System.points G, ?_, ?_⟩
  · intro h
    obtain ⟨y, hy, hy', _⟩ := System.bound hg _ Subset.rfl h
    exact hy' hy
  intro K hk
  by_contra h
  obtain ⟨T, ht, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite h
  obtain ⟨_, _, _, B, hb, he⟩ := System.bound hg T (ht.trans inter_subset_left) hc
  apply hi
  refine (he.union (hk B hb)).subset fun x hx ↦ ?_
  by_cases h : x ∈ B
  · exact Or.inr ⟨(ht hx).2, h⟩
  exact Or.inl ⟨hx, h⟩

end Setup

end TopologyByExample.AlphaDichotomy
