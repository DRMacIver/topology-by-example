/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.CohenRows
public import TopologyByExample.Forcing.RandomAutomorphisms.EarlyCoordinates
public import TopologyByExample.Forcing.RandomAutomorphisms.ReflectOutputs
public import TopologyByExample.Forcing.RandomAutomorphisms.ReflectsMaps

/-!
# Preparing rigidity by a finite support iteration

The preparation is a finite support iteration of length `ω₂` of σ-linked iterands,
with a Cohen step at limits of uncountable cofinality. A closed stage reflects a map
on clopen names. Its successor supplies the Cohen rows, and each later proper stage
is a σ-linked extension of the successor. The conclusions apply to every ground
cardinal of coordinates larger than `ω`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.Book Forcing.MillerReflect Forcing.FilterMiller IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {κ α β ζ c : ZFSet.{u}}

/-- The iterands are σ-linked at every stage. -/
def LinkedBook (B : Book M) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier)
    (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K),
      ∃ c ∈ (M.extend _ hK).carrier, IsLinked (aleph1In M.carrier) (B.rel hβ K) c

/-- After any stage the reals of the final model appear in σ-linked extensions. -/
theorem LinkedBook.tail (h : LinkedBook B) (hG : IsGeneric (B.poset B.index_top) G)
    (hζ : ζ ∈ aleph2In M.carrier) :
    LinkedStages (St hG (B.index_lt hζ)) (St hG B.index_top) where
  subset := st_mono hG B.index_top (B.index_lt hζ) (isOrdinal_aleph2In.isTransitive _ hζ)
  reads u hu := by
    obtain ⟨β, hβ, hl⟩ := late_of_subset hG omega_mem isCountableIn_omega hu
      (st_subset {p : ℕ × ℕ | p.2 = u p.1})
    have ha := union_mem_of_isOrdinal isOrdinal_aleph2In hζ hβ
    have hs : ζ ⊆ ζ ∪ β := fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)
    exact ⟨M.extend _ (res_gen hG (B.index_lt ha)),
      hl _ ha fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx), _, _, _,
      isGenExt_quot hG (B.index_lt hζ) (B.index_lt ha) hs,
      exists_isLinked_quot h hG (B.index_lt hζ) ha hs⟩

private theorem LinkedBook.cohen_linked (h : LinkedBook B) (hG : IsGeneric (B.poset B.index_top) G)
    (hc : IsCohenCode M c) (hα : α ∈ aleph2In M.carrier) (hC : CohenAt B c hα) :
    ∃ d ∈ St hG (B.index_lt hα),
      IsLinked (cohen (St hG (B.index_lt hα))) (cohenLe (St hG (B.index_lt hα))) d := by
  let U := St hG (B.index_lt hα)
  have he : cohen U = cohen M.carrier := cohen_eq (aleph1_st hG (B.index_lt hα))
  have hs := ground_subset hG (B.index_lt hα)
  have hk := res_gen hG (B.index_lt hα)
  obtain ⟨D, hD, hL⟩ := h _ hα _ hk
  have hO := hs aleph1In_mem
  have hc' := hs hc.mem
  have hQ := cohen_mem (N := U)
  refine ⟨ZFSet.pairSep (fun n p ↦ ∃ ξ ∈ aleph1In M.carrier,
    ZFSet.pair ξ p ∈ c ∧ ZFSet.pair n ξ ∈ D) ZFSet.omega (cohen U),
    pairSep_mem (by zfdef) omega_mem hQ, fun p hp ↦ ?_, fun n hn p hp q hq h1 h2 ↦ ?_⟩
  · obtain ⟨ξ, hξ, hξp⟩ := hc.surj p (he ▸ hp)
    obtain ⟨n, hn, hD⟩ := hL.1 ξ hξ
    exact ⟨n, hn, pair_mem_pairSep.mpr ⟨hn, hp, ξ, hξ, hξp, hD⟩⟩
  · obtain ⟨-, -, ξ, hξ, hξp, hnξ⟩ := pair_mem_pairSep.mp h1
    obtain ⟨-, -, η, hη, hηq, hnη⟩ := pair_mem_pairSep.mp h2
    obtain ⟨θ, hθ, hθξ, hθη⟩ := hL.2 n hn ξ hξ η hη hnξ hnη
    obtain ⟨r, hr, hθr⟩ := hc.total θ hθ
    have hrU : r ∈ cohen U := he.symm ▸ hr
    exact ⟨r, hrU, pair_mem_cohenLe.mpr ⟨hrU, hp,
      (hC _ hk _ hθ _ hξ _ hr _ (he ▸ hp) hθr hξp).mp hθξ⟩, pair_mem_cohenLe.mpr
      ⟨hrU, hq, (hC _ hk _ hθ _ hη _ hr _ (he ▸ hq) hθr hηq).mp hθη⟩⟩

/-- A σ-linked iteration with a Cohen step at limits of uncountable cofinality. -/
structure Prepared (B : Book M) : Prop where
  linked : LinkedBook B
  cohen : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), CountablyBounded M.carrier α →
    B.Good α ∧ ∃ c, IsCohenCode M c ∧ CohenAt B c hα

theorem Prepared.liftingStage (h : Prepared B) (hG : IsGeneric (B.poset B.index_top) G)
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (hα : α ∈ aleph2In M.carrier) (hb : CountablyBounded M.carrier α) :
    LiftingStage (St hG B.index_top) (St hG (B.index_lt hα)) (St hG (B.index_succ hα)) κ := by
  obtain ⟨hg, c, hc, hC⟩ := h.cohen α hα hb
  obtain ⟨H, hX, ⟨X, hX', hH⟩, -⟩ := isGenExt_cohen hG hc hα hg hC
  exact ⟨ground_subset hG _ hκ,
    ⟨_, _, H, hX, h.linked.cohen_linked hG hc hα hC, exists_cohen_rows hX hX' hH⟩,
    h.linked.tail hG (succ_mem_aleph2In hα), fun _ ↦ cover_at_stage hG hκ hω _⟩

/-- Reflection in the prepared extension, with all required parameters. -/
theorem Prepared.reflectsMaps (h : Prepared B) (hG : IsGeneric (B.poset B.index_top) G)
    (hGCH : GCHIn M.carrier) (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) :
    ReflectsMaps (M.extend _ hG).carrier κ := by
  rw [← st_top hG]
  intro a ha hai e he hei r hr T hT F hF
  obtain ⟨hr', hrs⟩ := (mem_powersetIn omega_mem).mp hr
  obtain ⟨hT', hTs⟩ := (mem_powersetIn rndBinSeqs_mem).mp hT
  obtain ⟨β, hβ, hlate⟩ := Late.and hG (late_of_sequence hG hκ ha hai.1)
    (Late.and hG (late_of_sequence hG hκ he hei.1)
      (Late.and hG (late_of_subset hG omega_mem isCountableIn_omega hr' hrs)
        (late_of_subset hG rndBinSeqs_mem isCountableIn_rndBinSeqs hT' hTs)))
  obtain ⟨α, hα, hβα, hb, L, hL, hv⟩ := exists_restriction_stage hG hκ hGCH
    (gchIn_implies_chIn hGCH) hF hβ
  obtain ⟨haU, heU, hrU, hTU⟩ := hlate α hα ((isOrdinal_aleph2In.mem hα).isTransitive _ hβα)
  exact ⟨M.extend _ (res_gen hG (B.index_lt hα)), M.extend _ (res_gen hG (B.index_succ hα)),
    h.liftingStage hG hκ hω hα hb, haU, heU, hrU, hTU, L, hL, hv⟩

/-- After preparation, adding random reals gives rigidity over the prepared model. -/
theorem Prepared.rigid (h : Prepared B) (hG : IsGeneric (B.poset B.index_top) G)
    (hGCH : GCHIn M.carrier) (hκ : κ ∈ M.carrier) (hκc : IsCardinalIn M.carrier κ)
    (hw : ZFSet.omega ∈ κ) (hω : ZFSet.omega ⊆ κ) :
    RandomRigid (M := M.extend _ hG) (subset_genericExtension _ hG.one_mem hκ) hω :=
  (h.reflectsMaps hG hGCH hκ hω).rigid _ (ccc_preserves_cardinals M _
    (B.hasCCC B.index_top) hG hκ hκc) hw hω

end TopologyByExample.RandomAutomorphisms
