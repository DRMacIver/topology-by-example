/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Schedule
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.UniformisingRows.ProductMartin
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.Preservation.PropertyK

/-!
# Filters for orders preserving a chain condition

Transfer the order and the listed dense sets to relations on the first uncountable
ordinal. Both relations already belong to the model of some stage which considers
the order. Its admissibility passes down to that model, so the filter added by the
stage meets every listed dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {T : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- The iteration gives Martin's axiom for all small orders with ccc product with `T`. -/
theorem Schedule.hasFiltersFor (h : Schedule B T) (hG : IsGeneric (B.poset B.index_top) G)
    (Q : ForcingPoset (M.extend _ hG).carrier)
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hQT : HasCCC (M.extend _ hG).carrier (prodPoset Q (T.lift
      (subset_genericExtension _ hG.one_mem)))) :
    HasFiltersFor (M.extend _ hG).carrier Q (aleph1In (M.extend _ hG).carrier) := by
  intro 𝒟 h𝒟 h𝒟i h𝒟d
  let N := (M.extend _ hG).carrier
  have hNT : TransitiveModel N := (M.extend _ hG).model
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨π, hπ, l, hl, E, hE, hπf, hπ0, hπs, hls, hlπ, hEs, hEd, hED⟩ :=
    FilteredBook.exists_transfer (N := N) Q hQ (𝒟 := 𝒟 ∪ {Q.P})
      (union_mem h𝒟 (singleton_mem Q.P_mem)) (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr
        rfl))) (hasInjectionIn_union_aleph1 h𝒟 (singleton_mem Q.P_mem) h𝒟i
        (hasInjectionIn_trans (singleton_mem Q.P_mem) omega_mem aleph1In_mem
          (isCountableIn_singleton Q.P_mem)
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))) fun D hD ↦ by
        rcases ZFSet.mem_union.mp hD with hD | hD
        · exact h𝒟d D hD
        · rw [ZFSet.mem_singleton.mp hD]
          exact fun p hp ↦ ⟨p, hp, Q.le_refl p hp⟩
  have ha : admissible N (aleph1In N) l (ZFSet.pair T.P T.le) :=
    admissible_of_productThin hls (boundedPreorder_of_map (hasCCC_of_prod hQT)
      hπ hπf hπ0 hπs hlπ) (productThin_of_map (V := N) (fun _ h ↦ h) rfl _ Q
        hQT hπ hπf hπ0 hπs hl hls hlπ).1
  rw [h1] at hπf hls hlπ hEs hEd hED ha
  obtain ⟨α, hα, hK, -, hEK, -, hresp⟩ := h.late.exists_stage hG hl hls hE hEs
  have hKN : (M.extend _ hK).carrier ⊆ N :=
    Book.extend_mono B.index_top (B.index_lt hα) (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  exact FilteredBook.filter_of_transfer B.mem B.func hα (h.good α hα) hG
    (hresp (admissible_anti ha hKN)) hEK Q hπ hπf hπ0 hlπ hEd
    (fun D hD ↦ hED D (ZFSet.mem_union.mpr (.inl hD)))

/-- The restricted axiom for the tower argument. -/
theorem Schedule.productMartin (h : Schedule B T) (hT : HasCCC M.carrier T)
    (hG : IsGeneric (B.poset B.index_top) G) :
    ProductMartin M.carrier (M.extend _ hG).carrier T ∅ False where
  subset := subset_genericExtension _ hG.one_mem
  aleph1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  thin := lift_hasCCC_of_prod (fsIter_hasCCC M B.mem B.func _ B.index_top)
    (h.prod hT B.index_top) hG
  filter Q hQ hQT _ _ hJ hJi Δ hΔ :=
    (h.hasFiltersFor hG Q hQ hQT).exists_filter aleph1In_mem hJ hJi
      (R := fun j q ↦ ZFSet.pair j q ∈ Δ) (by zfdef)

/-- If every ccc order in the last model has ccc product with the prescribed poset,
the iteration gives the unrestricted axiom. -/
theorem Schedule.martinAxiomAleph1In (h : Schedule B T) (hG : IsGeneric (B.poset B.index_top) G)
    (hp : ∀ Q : ForcingPoset (M.extend _ hG).carrier, HasCCC (M.extend _ hG).carrier Q →
      HasCCC (M.extend _ hG).carrier
        (prodPoset Q (T.lift (subset_genericExtension _ hG.one_mem)))) :
    MartinAxiomAleph1In (M.extend _ hG).carrier :=
  fun Q hc hi ↦ h.hasFiltersFor hG Q hi (hp Q hc)

end TopologyByExample.Forcing.LabelledPairs
