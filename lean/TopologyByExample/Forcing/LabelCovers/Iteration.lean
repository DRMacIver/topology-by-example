/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Schedules
public import TopologyByExample.Forcing.LabelCovers.Filters
public import TopologyByExample.Forcing.LabelCovers.Successor
public import TopologyByExample.Forcing.MixedIteration.Reserve
import TopologyByExample.Forcing.LabelCovers.Limit
import TopologyByExample.Forcing.QSetIteration.Preserve

/-!
# The finite support iteration of the label-preserving orders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Book FSBook

variable {M : CTM.{u}} {T : Book M} {B H : ZFSet.{u}} {φ : ZFFormula}

/-- At every good stage the previous extension sees the test in the order chosen. -/
def Iterates (T : Book M) (φ : ZFFormula) (B H : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, T.Good β → ∀ K,
    ∀ hK : IsGeneric (T.poset (T.index_lt hβ)) K,
      SomeSet (Criterion φ) (M.extend _ hK).carrier
        (env (T.rel hβ K) (aleph1In M.carrier) (ZFSet.pair B H))

theorem exists_iteration (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    (φ : ZFFormula) (h : Good M.carrier B H) :
    ∃ T : Book M, Iterates T φ B H ∧
      T.SchedulesNames (SomeSet (Criterion φ)) (ZFSet.pair B H) := by
  obtain ⟨b, hb, hbf, hg, hh⟩ := exists_book_always M hpow (Φ := SomeSet (Criterion φ))
    (.ex (pure_criterion φ)) (pair_mem h.mem h.marks)
  exact ⟨⟨b, hb, hbf⟩, hg, hh⟩

theorem Iterates.keeps (ht : Iterates T φ B H) (hφ : ExpressesTest.{u} φ)
    (h : Good M.carrier B H) {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hg : T.Good β) {K : Set ZFSet.{u}} (hK : IsGeneric (T.poset (T.index_lt hβ)) K) :
    Keeps (step hβ hg hK) B H := by
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have ho : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M T.mem T.func _ (T.index_lt hβ)) hK
  have hR : T.rel hβ K ∈ (M.extend _ hK).carrier := rel_mem_ext hβ hK
  have hp := ((criterion_iff hφ (hs aleph1In_mem) hR (hs h.mem) (hs h.marks)).mp
    (ht β hβ hg K hK)).2
  exact Preserves.keeps ho.symm (by rw [ho]; exact hp)

theorem Iterates.good (ht : Iterates T φ B H) (hφ : ExpressesTest.{u} φ)
    (h : Good M.carrier B H) (α : ZFSet.{u}) :
    ∀ hα : T.Index α, ∀ G, ∀ hG : IsGeneric (T.poset hα) G, Good (M.extend _ hG).carrier B H := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  rcases T.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact h.zero hα hG
  · have hK := res_generic hα (T.index_lt hβ) (subset_insert_self β) hG
    exact Good.succ hβ hG hK (ih β (ZFSet.mem_insert _ _) _ _ hK)
      fun hg ↦ ht.keeps hφ h hβ hg hK
  · exact h.lift (h.keeps_limit hα h0 hlim ih) (fsIter_hasCCC M T.mem T.func _ hα) hG

theorem Iterates.filters (ht : Iterates T φ B H) (hφ : ExpressesTest.{u} φ)
    (h : Good M.carrier B H) (hh : T.SchedulesNames (SomeSet (Criterion φ)) (ZFSet.pair B H))
    {G : Set ZFSet.{u}} (hG : IsGeneric (T.poset T.index_top) G) :
    Filters (M.extend _ hG).carrier B H := by
  intro Q hQ hc hk Δ hΔ hd
  have ho : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M T.mem T.func _ T.index_top) hG
  rw [ho] at hQ hd ⊢
  have hO : aleph1In M.carrier ∈ (M.extend _ hG).carrier := subset_ext _ hG aleph1In_mem
  refine exists_filter_witness (M := M) T.mem T.func (pure_criterion φ) (pair_mem h.mem h.marks)
    hh (fun _ _ hs _ _ h ↦ h.down hφ hs) (fun α hα K hK ↦ ?_)
    (fun _ _ ⟨_, _, h⟩ ↦ h.1) hG Q hQ (fun π hπ l _ hπf hπ0 hπs _ hl ↦ ?_) hO
    (hasInjectionIn_of_subset hO fun _ hi ↦ hi) hΔ hd
  · have he := (ht.good hφ h α (T.index_lt hα) K hK).full
    have ha : aleph1In (M.extend (T.poset (T.index_lt hα)) hK).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ (fsIter_hasCCC M T.mem T.func _ (T.index_lt hα)) hK
    rw [ha] at he
    exact ⟨∅, empty_mem _, Criterion.mk hφ
      (boundedPreorder_prod (omega_subset_aleph1In ZFSet.omega_zero)) he _⟩
  · rw [← ho] at hπf hπs hl ⊢
    exact ⟨∅, empty_mem _, ZFSet.empty_subset _, Criterion.mk hφ
      (boundedPreorder_of_map hc hπ hπf hπ0 hπs hl) (hk.copy hπ hπf hπs hl) _⟩

end TopologyByExample.Forcing.LabelCovers
