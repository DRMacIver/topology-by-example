/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Name
public import TopologyByExample.Forcing.Universe.Properties
public import TopologyByExample.Forcing.SouslinFree.Catch
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Boolean.Expressions
import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Testing a relative Fσ representation by bits

A bit assignment on an injective sequence in a `Q`-set has a relative
Fσ code. If two generics agree on a countable elementary submodel
containing the name for the code, the elementary map between the two
lifts takes each of the countably many closed sets to one with exactly
the same finite sequences. Thus a point with the same finite initial
segments in both extensions gives the same test result.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel ForcingPoset Elementary

variable {M : CTM.{u}} {B : Book M} {A K θ e : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- The initial segments in row `i` all lie in a single tree of the family. -/
@[expose] def Covered (c s i : ZFSet.{u}) :=
  ∃ T ∈ c, ∀ t ∈ rndBinSeqs, ZFSet.pair i t ∈ s → t ∈ T

private theorem Submodel.covered (k : B.Submodel A θ K) (hk : rndBinSeqs.{u} ∈ K)
    (hg : IsGeneric (B.poset B.index_top) G) (hh : IsGeneric (B.poset B.index_top) H)
    (h : ∀ p ∈ K, p ∈ G → p ∈ H) {τ : (B.poset B.index_top).Name} (ht : τ.code ∈ K)
    (hc : IsCountableIn (M.extend _ hg).carrier (τ.eval hg)) {s i : ZFSet.{u}} :
    Covered (τ.eval hg) s i → Covered (τ.eval hh) s i := by
  let P := B.poset B.index_top
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨b, hval, hfix⟩ := (k.stage _ k.last B.index_top).exists_bridge hccc hg hh h
  have hcK : τ.eval hg ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, ht, τ.isName, rfl⟩
  rintro ⟨T, hT, hs⟩
  have htk := b.source.countable_sub hcK hc hT
  refine ⟨b.map T, ?_, fun t ht' hts ↦ ?_⟩
  · rw [Name.eval, ← hval _ ht τ.isName]
    exact (b.mem htk hcK).mp hT
  · have htk' := k.countable_sub hk isCountableIn_rndBinSeqs ht'
    have hm : t ∈ genericSubmodel P K G ∩ rndBinSeqs := by
      rw [(k.stage _ k.last B.index_top).trace hccc hg rndBinSeqs_mem]
      exact ZFSet.mem_inter.mpr ⟨htk', ht'⟩
    have hs' := (b.mem (ZFSet.mem_inter.mp hm).1 htk).mp (hs _ ht' hts)
    rwa [hfix _ htk'] at hs'

/-- Agreement on the finite segments of one point and on conditions in the
submodel containing the code suffices for agreement on the test. -/
theorem Submodel.covered_iff (k : B.Submodel A θ K) (hk : rndBinSeqs.{u} ∈ K)
    (hg : IsGeneric (B.poset B.index_top) G) (hh : IsGeneric (B.poset B.index_top) H)
    (h : ∀ p ∈ K, p ∈ G ↔ p ∈ H) {τ : (B.poset B.index_top).Name} (ht : τ.code ∈ K)
    (hc : IsCountableIn (M.extend _ hg).carrier (τ.eval hg))
    (hc' : IsCountableIn (M.extend _ hh).carrier (τ.eval hh)) {s s' i : ZFSet.{u}}
    (hs : ∀ t ∈ rndBinSeqs, ZFSet.pair i t ∈ s ↔ ZFSet.pair i t ∈ s') :
    Covered (τ.eval hg) s i ↔ Covered (τ.eval hh) s' i := by
  have e : Covered (τ.eval hh) s i ↔ Covered (τ.eval hh) s' i := by
    exact exists_congr fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun t ht ↦
      imp_congr (hs t ht) Iff.rfl
  rw [← e]
  exact ⟨k.covered hk hg hh (fun p hp ↦ (h p hp).mp) ht hc,
    k.covered hk hh hg (fun p hp ↦ (h p hp).mpr) ht hc'⟩

private theorem has_code {V : Set ZFSet.{u}} [TransitiveModel V] {X x O b : ZFSet.{u}}
    (hX : X ∈ V) (hQ : IsQSetIn V X) (hx : x ∈ V) (hi : IsInjection O X x)
    (ho : O ∈ V) (he : e ∈ V) (hb : b ∈ V) :
    ∃ c ∈ V, IsCountableIn V c ∧ ∀ i ∈ O, apply e i ∈ b ↔ Covered c (segments O x) i := by
  let Y := ZFSet.sep (fun y ↦ ∃ i ∈ O, ZFSet.pair i y ∈ x ∧ apply e i ∈ b) X
  have hy : Y ∈ V := sep_mem_of_definable (by zfdef) hX
  obtain ⟨c, hc, hcc, hh⟩ := hQ.2 _ hy ZFSet.sep_subset
  refine ⟨c, hc, hcc, fun i hi' ↦ ?_⟩
  have hm := pair_apply_mem_of_isFunc hi.1 hi'
  have ha := apply_mem_codomain hi.1 hi'
  have hy' : apply e i ∈ b ↔ apply x i ∈ Y := by
    refine ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨ha, i, hi', hm, h⟩, fun h ↦ ?_⟩
    obtain ⟨-, j, hj, h', h''⟩ := ZFSet.mem_sep.mp h
    exact hi.2 _ hj _ hi' _ ha h' hm ▸ h''
  rw [hy', hh _ ha]
  refine exists_congr fun T ↦ and_congr_right fun _ ↦ ⟨fun h t ht hv ↦ ?_, fun h t ht hs ↦
    h t ht (mem_segments.mpr ⟨hi', ht, _, hm, hs⟩)⟩
  obtain ⟨-, -, y, hiy, hty⟩ := mem_segments.mp hv
  exact h _ ht (apply_eq_of_mem (isFunction_of_isFunc hi.1) hiy ▸ hty)

/-- A test set of the sequence in a `Q`-set admits a code on a cone. -/
theorem exists_forced_cover (hg : IsGeneric (B.poset B.index_top) G)
    {X x : ZFSet.{u}} (hX : X ∈ (M.extend _ hg).carrier) (hQ : IsQSetIn (M.extend _ hg).carrier X)
    (hx : x ∈ (M.extend _ hg).carrier) (hi : IsInjection (aleph1In M.carrier) X x)
    {σ : (B.poset B.index_top).Name} (heq : σ.eval hg = segments (aleph1In M.carrier) x)
    (he : e ∈ M.carrier) :
    ∃ τ : (B.poset B.index_top).Name, ∃ p ∈ G,
      ∀ L, ∀ hl : IsGeneric (B.poset B.index_top) L, p ∈ L →
        IsCountableIn (M.extend _ hl).carrier (τ.eval hl) ∧
          ∀ i ∈ aleph1In M.carrier, apply e i ∈ B.bitName.eval hl ↔
            Covered (τ.eval hl) (σ.eval hl) i := by
  let P := B.poset B.index_top
  let O := aleph1In M.carrier
  have ho : O ∈ M.carrier := aleph1In_mem
  have hd : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_ext B.index_top hg
  obtain ⟨c, hc, hcc, hcode⟩ := has_code hX hQ hx hi (hsub ho) (hsub he) (B.bitName.eval_mem hg)
  obtain ⟨τ, rfl⟩ := (Name.mem_extension_iff hg).mp hc
  refine ⟨τ, ?_⟩
  have hc := (cone% P [c := τ, d := P.checkName hd, o := P.checkName ho,
    u := P.checkName he, b := B.bitName, a := σ] in V =>
      IsCountableIn V c ∧ ∀ i ∈ o, apply u i ∈ b ↔
        ∃ T ∈ c, ∀ t ∈ d, ZFSet.pair i t ∈ a → t ∈ T) hg
  simp only [forcing_simps, heq] at hc
  exact hc ⟨hcc, hcode⟩

end TopologyByExample.Forcing.Book
