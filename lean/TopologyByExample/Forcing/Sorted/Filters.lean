/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.MixedIteration.NamedBook
public import TopologyByExample.Forcing.MixedIteration.Reserve
import TopologyByExample.Forcing.Sorted.Orders

/-!
# Forcing axioms witnessed by ternary relations

A single parameter and a ternary relation on `ω₁` suffice to express the tests for
several useful classes of posets. The witness need only pass down to smaller models.
The requirement on the final poset is stated for arbitrary pullbacks of its order
to `ω₁`, independently of the choice of enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {p : ZFSet.{u}}
  {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- A filter for a poset all of whose presentations on `ω₁` admit ternary witnesses. -/
theorem SchedulesNames.hasFiltersFor (hhit : B.SchedulesNames (SomeSet Ψ) p)
    (hp : p ∈ M.carrier) (hΨ : PureFormula Ψ)
    (hpre : ∀ N R Y, Ψ N (envCons Y (FSBook.env R (aleph1In M.carrier) p)) →
      BoundedPreorder N (aleph1In M.carrier) R)
    (hdown : ∀ N N' ρ, N ⊆ N' → Ψ N' ρ → Ψ N ρ)
    (hfull : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      let N := (M.extend _ hK).carrier
      SomeSet Ψ N (FSBook.env
        (ZFSet.prod (aleph1In N) (aleph1In N)) (aleph1In N) p))
    (hG : IsGeneric (B.poset B.index_top) G)
    {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hwit : ∀ π ∈ (M.extend _ hG).carrier, ∀ l,
      ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier) Q.P π → apply π ∅ = Q.one →
      (∀ q ∈ Q.P, ∃ ξ ∈ aleph1In (M.extend _ hG).carrier, apply π ξ = q) →
      (∀ ξ ∈ aleph1In (M.extend _ hG).carrier, ∀ η ∈ aleph1In (M.extend _ hG).carrier,
        ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) →
      ∃ Y ∈ (M.extend _ hG).carrier, Y ⊆ ZFSet.prod (ZFSet.prod
        (aleph1In (M.extend _ hG).carrier) (aleph1In (M.extend _ hG).carrier))
        (aleph1In (M.extend _ hG).carrier) ∧ Ψ (M.extend _ hG).carrier
          (envCons Y (FSBook.env l (aleph1In (M.extend _ hG).carrier) p))) :
    HasFiltersFor (M.extend _ hG).carrier Q (aleph1In (M.extend _ hG).carrier) := by
  intro 𝒟 h𝒟 h𝒟i h𝒟d
  have hO := aleph1In_mem (M := M.carrier)
  have hσ : ∀ i, envCons (aleph1In M.carrier) (fun _ ↦ p) i ∈ M.carrier
    | 0 => hO
    | _ + 1 => hp
  have hY := prod_mem (prod_mem hO hO) hO
  have hYi := hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In omega_subset_aleph1In
    (prod_mem hO hO) hO Sorted.hasInjectionIn_square (hasInjectionIn_of_subset hO fun _ h ↦ h)
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  rw [h1] at hQ h𝒟i hwit
  refine FSFrame.cccPreorders_exists_filter B.mem aleph2In_mem isOrdinal_aleph2In B.func
    long_fsFrame hΨ hσ hY hYi (fun _ _ _ _ h ↦ hpre _ _ _ h)
    (fun _ _ hs _ _ _ _ ↦ hdown _ _ _ hs) ?_ hhit hG Q hQ ?_ h𝒟 h𝒟i h𝒟d
  · intro α hα K hK
    have hf := hfull α hα K hK
    dsimp only at hf
    rwa [ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK] at hf
  intro π hπ hπf hπ0 hπs
  refine hwit π hπ _ hπf hπ0 hπs fun ξ hξ η hη ↦ ?_
  rw [pair_mem_pairSep]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ, hη, h⟩⟩

end TopologyByExample.Forcing.Book
