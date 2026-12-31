/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Opposite
import TopologyByExample.Forcing.FreeHechler.NoQ
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Test sets with agreement on initial segments

After any given initial stage there is a test set on the countable ordinals. On a club
of cuts, every bit at or above the cut can be changed while preserving the earlier
answers and the traces of any prescribed finite list of functions. This works even
with an additional condition imposed on the first generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Elementary CoherentNormality ForcingPoset

variable {M : CTM.{u}} {G H : Set ZFSet.{u}} {θ K d : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- The two relations agree on the indicated initial segment, and map it into itself. -/
@[expose] def AgreeBelow (O d f g : ZFSet.{u}) : Prop :=
  ∀ a ∈ d, ∀ i ∈ O, (ZFSet.pair a i ∈ f ↔ ZFSet.pair a i ∈ g) ∧ (ZFSet.pair a i ∈ f → i ∈ d)

/-- Names for functions in a submodel agree below its height in two generic extensions
agreeing on the submodel. -/
theorem Elementary.ForcingModel.agreeBelow {P : ForcingPoset M.carrier} (k : ForcingModel P θ K)
    (hc : HasCCC M.carrier P) (hg : IsGeneric P G) (hh : IsGeneric P H)
    (hm : ∀ p ∈ K, p ∈ G → p ∈ H) (hd : d ∈ W) (hK : ∀ i ∈ W, i ∈ K ↔ i ∈ d)
    {τ : P.Name} (ht : τ.code ∈ K) (hf : IsFunction (τ.eval hg)) (hf' : IsFunction (τ.eval hh)) :
    AgreeBelow W d (τ.eval hg) (τ.eval hh) := by
  intro a ha i hi
  have ha' := isOrdinal_aleph1In.isTransitive _ hd ha
  have hak := (hK _ ha').mpr ha
  have inside {L} (hl : IsGeneric P L) (h : IsFunction (τ.eval hl))
      (hp : ZFSet.pair a i ∈ τ.eval hl) : i ∈ K := by
    have tr {x} (hx : x ∈ W) : x ∈ genericSubmodel P K L ↔ x ∈ K := by
      have he := ZFSet.ext_iff.mp (k.trace hc hl aleph1In_mem) x
      rwa [ZFSet.mem_inter, ZFSet.mem_inter, and_iff_left hx, and_iff_left hx] at he
    have hτ := (mem_genericSubmodel_iff P hl.one_mem).mpr ⟨_, ht, τ.isName, rfl⟩
    exact (tr hi).mp ((k.lift hc hl).entry hτ h ((tr ha').mpr hak) hp)
  have same (hik : i ∈ K) := k.mem_eval_iff hc hg hh hm ht (k.pair hak hik)
  exact ⟨⟨fun h ↦ (same (inside hg hf h)).mp h, fun h ↦ (same (inside hh hf' h)).mpr h⟩,
    fun h ↦ (hK _ hi).mp (inside hg hf h)⟩

namespace Book

variable {B : Book M} {A γ : ZFSet.{u}}

local notation "P" => B.poset B.index_top

/-- Test bits with arbitrary changes above club many cuts. -/
theorem HasPresentations.tests (h : B.HasPresentations A)
    (good : ∀ β ∈ aleph2In M.carrier, B.Good β) (hg : IsGeneric P G)
    (hγ : γ ∈ aleph2In M.carrier) :
    ∃ T : (P).Name, T.eval hg ⊆ W ∧ ∀ c ∈ G, ∀ l : List (P).Name,
      ∃ f ∈ (M.extend _ hg).carrier, ZFSet.IsFunc W W f ∧
      ∀ d ∈ W, ClosedUnder W f d → ∀ g ∈ W, g ∉ d → ∀ p ∈ G, (P).Le p c →
      ∃ L R, ∃ hl : IsGeneric P L, ∃ hr : IsGeneric P R,
        p ∈ L ∧ c ∈ R ∧ B.res L γ = B.res G γ ∧ B.res R γ = B.res G γ ∧
        (∀ τ ∈ l, IsFunction (τ.eval hl) → IsFunction (τ.eval hr) →
          AgreeBelow W d (τ.eval hl) (τ.eval hr)) ∧
        (∀ b ∈ d, b ∈ T.eval hl ↔ b ∈ T.eval hr) ∧ ¬ (g ∈ T.eval hl ↔ g ∈ T.eval hr) := by
  obtain ⟨e, he, hi⟩ := aleph1_into_tail hγ
  let T := B.testName he
  refine ⟨T, fun _ hx ↦ ((mem_testName he hg).mp hx).1, fun c hc l ↦ ?_⟩
  obtain ⟨f, hf, hff, hgood⟩ := h.heights hg (c :: e :: T.code :: l.map Name.code) (by
    simp only [List.forall_mem_cons]
    refine ⟨trans (P).P_mem (hg.subset hc), he, T.mem, fun x hx ↦ ?_⟩
    obtain ⟨t, -, rfl⟩ := List.mem_map.mp hx
    exact t.mem)
  refine ⟨f, hf, hff, fun d hd hcl g hg' hgd p hp hpc ↦ ?_⟩
  obtain ⟨θ, K, k, hk, hlist⟩ := hgood _ hd hcl
  simp only [List.forall_mem_cons] at hlist
  obtain ⟨hcK, heK, hTK, hlK⟩ := hlist
  obtain ⟨L, R, hl, hr, hpl, el, er, hm, hne⟩ := h.opposite k good (B.index_lt hγ) hg hp
    he hi heK hg' (fun h ↦ hgd ((hk _ hg').mp h))
  have hc' := hl.upward hpl (hg.subset hc) hpc
  have hc₀ : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  have hstage := k.stage _ k.last B.index_top
  exact ⟨L, R, hl, hr, hpl, hm c hcK hc', el, er, fun τ hτ ↦
    hstage.agreeBelow (τ := τ) hc₀ hl hr hm hd hk (hlK _ (List.mem_map_of_mem hτ)), fun b hb ↦
    hstage.mem_eval_iff (τ := T) hc₀ hl hr hm hTK
      ((hk _ (isOrdinal_aleph1In.isTransitive _ hd hb)).mpr hb), hne⟩

end Book

end TopologyByExample.Forcing
