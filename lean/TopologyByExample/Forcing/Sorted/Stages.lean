/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Descent
public import TopologyByExample.Forcing.Sorted.Orders
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Sorted steps of a finite support iteration

The property used at a successor stage is that the extension can be presented by a sorted
order. This allows an order of any size that can be coded by the iterand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel Book CccPrecaliber IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P R c : ZFSet.{u}}

/-- A countable decomposition into linked classes gives a sorting of width one. -/
theorem exists_isSorted_of_linked (hc : c ∈ N)
    (hcP : ∀ p ∈ P, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n p ∈ c)
    (hcc : ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair n p ∈ c →
      ZFSet.pair n q ∈ c → Meet P R p q) : ∃ C Cl Bd, IsSorted N P R C Cl Bd := by
  have hw := omega_mem (M := N)
  obtain ⟨hC, hCc⟩ := isClubIn_above (M := N) omega_mem_aleph1In
  refine ⟨_, fun _ p n ↦ n ∈ ZFSet.omega ∧ ZFSet.pair n p ∈ c, fun _ _ ↦ True,
    hC, hCc, by tvdef, by tvdef, fun u hu p hp ↦ ?_, fun _ _ ↦ ⟨_, zero_mem_aleph1, trivial⟩,
    fun A hA hAP hanti ↦ ?_, fun ξ _ ↦ ⟨1, fun v p u q hchain h _ hq hξ ↦ ?_⟩⟩
  · obtain ⟨n, hn, h⟩ := hcP p hp
    exact ⟨n, mem_aleph1In_trans (hCc.1 hu) hn (ZFSet.mem_sep.mp hu).2, hn, h⟩
  · refine SouslinPair.countable_of_relation hA hw isCountableIn_omega
      (R := fun p n ↦ ZFSet.pair n p ∈ c) (by tvdef) (fun p hp ↦ hcP p (hAP hp))
      fun p hp q hq n hn h₁ h₂ ↦ ?_
    exact Classical.byContradiction fun h ↦
      hanti p hp q hq h (hcc n hn p (hAP hp) q (hAP hq) h₁ h₂)
  · exact ⟨0, one_pos, hcc ξ hξ.1 _ (hchain.mem 0 one_pos) q hq (h 0 one_pos).2.1.2 hξ.2⟩

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {α β ζ A F I f : ZFSet.{u}}

/-- The successor extension admits a sorted presentation. -/
def SortedAt (hG : IsGeneric (B.poset B.index_top) G) (hβ : β ∈ aleph2In M.carrier) : Prop :=
  ∃ P R H, IsGenExt (St hG (B.index_lt hβ)) (St hG (B.index_succ hβ)) P R H ∧
    (∃ X ∈ St hG (B.index_succ hβ), ∀ p, p ∈ X ↔ p ∈ H) ∧
    ∃ C Cl Bd, IsSorted (St hG (B.index_lt hβ)) P R C Cl Bd

variable (hG : IsGeneric (B.poset B.index_top) G)

theorem sortedAt_of_centredAt [Book.Ccc B] (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    (hc : CentredAt hG hβ) : SortedAt hG hβ := by
  obtain ⟨c, hc, h₁, h₂⟩ := hc
  exact ⟨_, _, _, isGenExt_step hG hβ hg, exists_filter_step hG hβ,
    exists_isSorted_of_linked hc h₁ h₂⟩

/-- A table of membership decisions works in every quotient ending at this stage. -/
theorem exists_stage_table (hα : B.Index α) (hF : F ∈ St hG hα) (hI : I ∈ M.carrier) :
    ∃ Y ∈ M.carrier, ∀ P,
      IsTable P (U.frame.le B.f α) (B.res G α) I F Y := by
  obtain ⟨Y, hY, hmono, hmem⟩ := exists_decisions M _ (res_gen hG hα) hF hI
  exact ⟨Y, hY, fun _ ↦ ⟨fun p _ q _ i ↦ hmono p q i, hmem⟩⟩

/-- At a limit stage, witnesses to the graph and any additional downward closed requirement
can simultaneously be chosen with late supports. -/
theorem late_follows [Book.Ccc B] (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hζ : ζ ∈ α)
    (hF : F ∈ St hG (B.index_lt hα))
    (hFs : F ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hf : f ∈ St hG B.index_top) (hA : A ∈ St hG B.index_top)
    (hAs : IsStationaryIn (St hG B.index_top) A) (hFA : Follows F f A)
    {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable2 (St hG B.index_top) Φ)
    (hmono : ∀ p ∈ B.res G α, ∀ q ∈ B.res G α, ZFSet.pair q p ∈ U.frame.le B.f α →
      ∀ u, Φ p u → Φ q u) (hex : ∀ u ∈ A, ∃ p ∈ B.res G α, Φ p u) :
    ∃ ξ, ∃ hξ : ξ ∈ α, ζ ∈ ξ ∧ ∃ Y ∈ M.carrier, ∃ σ,
      let hξ' := B.index_of_mem (B.index_lt hα) hξ
      HasSupports (St hG hξ') (quot G hξ' α) (U.frame.le B.f α) σ ∧
      IsTable (quot G hξ' α) (U.frame.le B.f α) (B.res G α)
        (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) F Y ∧
      ∃ A' ∈ St hG B.index_top, A' ⊆ A ∧ IsStationaryIn (St hG B.index_top) A' ∧
        ∀ u ∈ A', ∃ p ∈ quot G hξ' α, (∀ η ∈ u, ZFSet.pair p η ∉ σ) ∧
          (∃ t ∈ aleph1In M.carrier, ZFSet.pair u t ∈ f ∧ ZFSet.pair p (ZFSet.pair u t) ∈ Y) ∧
            Φ p u := by
  have hα' := B.index_lt hα
  have hO := aleph1In_mem (M := M.carrier)
  have hOT := ground_subset hG B.index_top hO
  obtain ⟨Y, hY, hT⟩ := exists_stage_table hG hα' hF (prod_mem hO hO)
  have hYT := ground_subset hG B.index_top hY
  obtain ⟨ξ, hξ, hζξ, σ, hs, hA'⟩ := exists_late_quot hG hα hl hζ hA hAs
    (Φ := fun p u ↦ (∃ t ∈ aleph1In M.carrier, ZFSet.pair u t ∈ f ∧
      ZFSet.pair p (ZFSet.pair u t) ∈ Y) ∧ Φ p u) (by tvdef [hΦ]) fun u hu ↦ by
      obtain ⟨t, ht, htf⟩ := hFA u hu
      obtain ⟨p, hp, hpY⟩ := ((hT ∅).mem_iff _ (hFs ht)).mp ht
      obtain ⟨q, hq, hqΦ⟩ := hex u hu
      obtain ⟨r, hr, hrp, hrq⟩ := (res_gen hG hα').directed hp hq
      exact ⟨r, hr, ⟨t, (ZFSet.pair_mem_prod.mp (hFs ht)).2, htf,
        (hT _).mono p hp.2 r hr.2 _ hrp hpY⟩, hmono q hq r hr hrq u hqΦ⟩
  exact ⟨ξ, hξ, hζξ, Y, hY, σ, hs, hT _, hA'⟩

end TopologyByExample.Forcing.Sorted
