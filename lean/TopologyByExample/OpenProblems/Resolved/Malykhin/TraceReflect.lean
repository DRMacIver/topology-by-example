/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.TraceTests

/-!
# Reflection of an obstruction to the ideal dichotomy

At closed stages take the traces of the ideal and both witness families.
For predicates definable in the intermediate model, positivity for the trace
is equivalent to positivity for the original ideal. This allows the reflected
witnesses to be used with the trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel OCAZFC MillerReflect PartitionForcing Book IndependentSplitting
  TrivialAutomorphisms

section Ideal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {I J : ZFSet.{u}}

private theorem ideal_of_trace (hs : V ⊆ W) (hi : IdealIn W I) (hj : J ∈ V)
    (hsub : J ⊆ I) (ht : ∀ X ∈ V, X ∈ I → X ∈ J) : IdealIn V J := by
  obtain ⟨hpow, hproper, hnat, hdown, hunion⟩ := hi
  have hw := omega_mem (M := V)
  refine ⟨fun X hx ↦ ?_, fun h ↦ hproper (hsub h),
    fun k hk ↦ ht k (trans hw hk) (hnat k hk),
    fun X hx Y hy hys ↦ ht Y hy (hdown X (hsub hx) Y (hs hy) hys),
    fun X hx Y hy ↦ ht _ (union_mem (trans hj hx) (trans hj hy))
      (hunion X (hsub hx) Y (hsub hy))⟩
  exact (mem_powersetIn hw).mpr ⟨trans hj hx,
    ((mem_powersetIn (omega_mem (M := W))).mp (hpow (hsub hx))).2⟩

private theorem positive_of_trace (hs : V ⊆ W) (hi : IdealIn W I)
    (ht : ∀ X ∈ V, X ∈ I → X ∈ J) {P : ZFSet.{u} → Prop}
    (hd : Definable1 V P) (hp : Positive J P) : Positive I P := by
  rintro ⟨Y, hy, h⟩
  have hx := sep_mem_of_definable hd (omega_mem (M := V))
  have hxy : ZFSet.sep P ZFSet.omega ⊆ Y := fun k hk ↦
    h k (ZFSet.mem_sep.mp hk).1 (ZFSet.mem_sep.mp hk).2
  exact hp ⟨_, ht _ hx (hi.2.2.2.1 Y hy _ (hs hx) hxy), fun _ hk hpk ↦
    ZFSet.mem_sep.mpr ⟨hk, hpk⟩⟩

end Ideal

/-- At every countably bounded stage closed under a suitable test, the ideal has
its exact trace, and the splitting and covering families restrict to witnesses
for that trace. -/
public theorem reflect {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {I D C f : ZFSet.{u}}
    (hGCH : GCHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G)
    (hI : I ∈ St hG B.index_top) (hD : D ∈ St hG B.index_top) (hC : C ∈ St hG B.index_top)
    (hf : f ∈ St hG B.index_top) (h : ObstructionIn (St hG B.index_top) I D C f) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α →
      let V := St hG (B.index_lt hα)
      f ∈ V ∧ ∃ J ∈ V, ∃ D₀ ∈ V, ∃ C₀ ∈ V,
        (∀ X ∈ V, X ⊆ ZFSet.omega → (X ∈ I ↔ X ∈ J)) ∧ D₀ ⊆ D ∧ C₀ ⊆ C ∧
        IdealIn V J ∧ TestedIn V J ∧ SplitsIn V J D₀ ∧ CoversIn V J C₀ f := by
  obtain ⟨hi, ht, hd, hc, hfunc, hsplit, hcover, -, -⟩ := h
  have hw := omega_mem (M := M.carrier)
  have hc2 := isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  have hfm := onClosed_mem hG hGCH (prod_mem (prod_mem hw hw) hw)
    (isCountableIn_prod (prod_mem hw hw) hw hc2 isCountableIn_omega) hf hfunc.1
  have htr := (onClosed_trace hG hGCH hI hi.1).and
    ((onClosed_trace hG hGCH hD hd).and (onClosed_trace hG hGCH hC hc))
  have hwi := (onClosed_tests hG hGCH hI ht).and
    ((onClosed_splitting hG hGCH hI hD hd hsplit).and
      (onClosed_covering hG hGCH hI hC hf hc hcover))
  obtain ⟨P, hp, hr⟩ := hfm.and (htr.and hwi)
  refine ⟨P, hp, fun α hα hb hcl ↦ ?_⟩
  let V := St hG (B.index_lt hα)
  have hs : V ⊆ St hG B.index_top :=
    st_mono hG B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα))
  obtain ⟨hfV, ⟨⟨J, hj, hji, hij⟩, ⟨D₀, hd₀, hds, hdt⟩, ⟨C₀, hc₀, hcs, hct⟩⟩, htt, hss, hcc⟩ :=
    hr α hα hb hcl
  refine ⟨hfV, J, hj, D₀, hd₀, C₀, hc₀, fun X hx _ ↦ ⟨hij X hx, fun h ↦ hji h⟩,
    hds, hcs, ideal_of_trace hs hi hj hji hij, ?_, ?_, ?_⟩
  · intro X hx hnot F hF hsmall
    obtain ⟨hxV, hxs⟩ := (mem_powersetIn (omega_mem (M := V))).mp hx
    obtain ⟨E, hE, he⟩ := htt X hxV hxs (fun h ↦ hnot (hij X hxV h)) F hF
      fun i hi hpos ↦ hsmall i hi (hpos.transfer hji fun _ _ h ↦ h)
    exact ⟨E, hE, he.transfer hji (fun _ _ _ _ h ↦ h) fun _ _ _ _ ↦ Iff.rfl⟩
  · intro X hx
    obtain ⟨d, hdV, hdd, hrow⟩ := hss X hx
    refine ⟨d, hdt d hdV hdd, fun i hi' hpos ↦ ?_⟩
    have hiV := trans (omega_mem (M := V)) hi'
    have hp := positive_of_trace hs hi hij (by zfdef) hpos
    exact (hrow i hi' hp).transfer hji fun _ _ h ↦ h
  · intro R hR hlarge
    obtain ⟨c, hcV, hcc', hrow⟩ := hcc R hR hlarge
    exact ⟨c, hct c hcV hcc', fun i hi m hm ↦
      (hrow i hi m hm).transfer hji fun _ _ h ↦ h⟩

end TopologyByExample.Forcing.Malykhin
