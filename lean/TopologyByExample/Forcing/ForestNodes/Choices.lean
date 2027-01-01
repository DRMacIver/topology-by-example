/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Types
import TopologyByExample.Forcing.TraceForest.Special
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.Preservation.ProductCCC
import TopologyByExample.Forcing.Definability.Choice

/-!
# Choosing aligned alternatives in a generic extension

Work in a model containing the forest. Once the predecessor sets below the cut have been made
uniform, colour each block by its position numbers. These are conditions of the specialising
poset. Some generic filter contains unboundedly many of them, so nodes in the same position in
different selected blocks are incomparable. We only need a finite increasing tuple of indices.
Thus the tuple belongs to any earlier model containing the set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs CoherentTree CaptureVertices

variable {N : CTM.{u}} {T I d α : ZFSet.{u}} {m : ℕ}

local notation "W" => aleph1In N.carrier

/-- A tuple of indices in an arbitrary unbounded subset of the original set. -/
private theorem exists_row {J : ZFSet.{u}} (hs : J ⊆ W) (hu : IsCofinalAleph1In N.carrier J)
    (hα : α ∈ W) (n : ℕ) :
    ∃ t, ZFSet.IsFunc (zfNat n) J t ∧ Row J t α (zfNat n) := by
  choose! step hn hn' using hu
  let f : ℕ → ZFSet.{u} := Nat.rec (step α) fun _ x ↦ step x
  have ho := isOrdinal_aleph1In (M := N.carrier)
  have h (i : ℕ) : f i ∈ J ∧ α ∈ f i ∧ ∀ j < i, f j ∈ f i := by
    induction i with
    | zero => exact ⟨hn _ hα, hn' _ hα, fun _ hj ↦ (Nat.not_lt_zero _ hj).elim⟩
    | succ i ih =>
      have h' : f (i + 1) ∈ J := hn _ (hs ih.1)
      have hi : f i ∈ f (i + 1) := hn' _ (hs ih.1)
      have ho' := ho.mem (hs h')
      refine ⟨h', ho'.mem_trans ih.2.1 hi, fun j hj ↦ ?_⟩
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hj) with hj | rfl
      · exact ho'.mem_trans (ih.2.2 _ hj) hi
      exact hi
  let g (i : Fin n) := f i.val
  refine ⟨zfFinSeq n g, tuple_func fun i ↦ (h i.val).1, fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  rw [tuple_apply]
  refine ⟨(h i.val).1, (h i.val).2.1, fun j hj hij ↦ ?_⟩
  obtain ⟨j, rfl⟩ := index_cases hj
  rw [tuple_apply]
  exact (h j.val).2.2 _ (zfNat_mem_iff.mp hij)

private theorem IsBlocks.colour (h : IsBlocks N.carrier I d m) (hT : T ∈ N.carrier)
    (ht : IndexTree N.carrier W T) :
    ∃ L ⊆ I, IsCofinalAleph1In N.carrier L ∧ ∀ k ∈ L, ∀ l ∈ L, ∀ x y a,
      Tr d k x a → Tr d l y a → ZFSet.pair x y ∉ T := by
  let Q := colourPoset N.carrier W T aleph1In_mem hT
  have hc : HasCCC N.carrier Q := fun A hA h' ↦
    (TraceForest.thin hT ht).thinIn (fun _ h ↦ h) A hA h'.1 h'.2
  have hO := aleph1In_mem (M := N.carrier)
  have hw := omega_mem (M := N.carrier)
  have hY := prod_mem hO hw
  have hI := h.mem
  have hd := h.num_mem
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hO Q.P_mem
    (P := fun k p ↦ k ∈ I → ∀ z ∈ ZFSet.prod W ZFSet.omega, ZFSet.pair k z ∈ d → z ∈ p)
    (by zfdef) fun k hk ↦ by
      by_cases hkI : k ∈ I
      · let p := ZFSet.sep (fun z ↦ ZFSet.pair k z ∈ d) (ZFSet.prod W ZFSet.omega)
        have hkN := trans hO hk
        have hp : p ∈ N.carrier := sep_mem_of_definable (by zfdef) hY
        refine ⟨p, (mem_colourConditions hO).mpr ⟨hp, ZFSet.sep_subset, isFiniteIn_of_finite hp
          ((h.finite k hkI).subset fun _ hz ↦ (ZFSet.mem_sep.mp hz).2), ?_⟩,
          fun _ z hz hz' ↦ ZFSet.mem_sep.mpr ⟨hz, hz'⟩⟩
        intro a ha b hb hab
        obtain ⟨x, -, y, -, n, -, rfl, rfl, hxy⟩ := mem_colourOrder.mp hab
        have he := h.inj k hkI x y n (ZFSet.mem_sep.mp ha).2 (ZFSet.mem_sep.mp hb).2
        subst y
        exact ZFSet.mem_irrefl _ (TraceForest.edge_lt ht hxy)
      exact ⟨_, Q.one_mem_P, fun h ↦ (hkI h).elim⟩
  obtain ⟨G, hG, L, hL, hLI, hLu, hgL⟩ := exists_generic_uncountable N Q hc hI h.sub
    (not_isCountableIn_of_cofinal hI h.sub h.cofinal) hg hgf
  have h1 := ccc_aleph1In_eq N Q hc hG
  have hLO : L ⊆ W := fun _ hx ↦ h.sub (hLI hx)
  have hm {k x n} (hk : k ∈ L) (hx : Tr d k x n) : ZFSet.pair x n ∈ apply g k :=
    hgs _ (hLO hk) (hLI hk) _ (ZFSet.pair_mem_prod.mp (h.num_sub hx)).2 hx
  refine ⟨L, hLI, fun γ hγ ↦ isCofinal_of_uncountable hL (h1.symm ▸ hLO) hLu γ
    (h1.symm ▸ hγ), fun k hk l hl x y a hx hy hxy ↦ ?_⟩
  obtain ⟨p, hp, hk', hl'⟩ := hG.directed (hgL k hk) (hgL l hl)
  exact ((mem_colourConditions hO).mp (hG.subset hp)).2.2.2 _
    ((colourPoset_le_iff.mp hk').2.2 (hm hk hx)) _ ((colourPoset_le_iff.mp hl').2.2 (hm hl hy))
    (mem_colourOrder.mpr ⟨x, h.node hx, y, h.node hy, a,
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h.num_sub hx)).2).2, rfl, rfl, hxy⟩)

/-- Choose any finite number of alternatives above the cut with matching traces and mutually
incomparable nodes at each position. -/
theorem IsBlocks.options (h : IsBlocks N.carrier I d m) (hT : T ∈ N.carrier)
    (ht : IndexTree N.carrier W T) (he : EarlyPredecessors W T) (hα : α ∈ W) (n : ℕ) :
    ∃ t, ZFSet.IsFunc (zfNat n) I t ∧ Row I t α (zfNat n) ∧ Aligned T d t α (zfNat n) W := by
  obtain ⟨L, hLI, hL, htr⟩ := h.uniform_traces hT he hα
  obtain ⟨J, hJL, hJu, hap⟩ := hL.colour hT ht
  obtain ⟨t, htf, hrow⟩ := exists_row (N := N) (fun _ hx ↦ hL.sub (hJL hx)) hJu hα n
  have hi {i} (h : i ∈ zfNat n) := (hrow i h).1
  refine ⟨t, codomain htf fun _ hx ↦ hLI (hJL (hi hx)), fun i h ↦
    ⟨hLI (hJL (hi h)), (hrow i h).2⟩, fun i h j h' _ x _ y _ a _ hx hy ↦ ?_⟩
  exact ⟨hap _ (hi h) _ (hi h') x y a hx hy, htr _ (hJL (hi h)) _ (hJL (hi h')) x y a hx hy⟩

end TopologyByExample.Forcing.PnRows
