/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FamilyDimension
public import TopologyByExample.Theorems.CellLike.SimpleSpan
public import TopologyByExample.Theorems.CellLike.PrimitiveBasis

/-!
# Change of basis for square-free systems

Replacing a homogeneous basis of a subspace closed under squaring
by another basis preserves the square-free basis assertion. This
continues to hold with an extra family of module factors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Family

variable {X : SSet.{0}} {I J K : Type*} {p q : ℕ}
  {U : Family X I} {V : Family X J} {W : Family X K}

theorem simple_degree_map (e : I ≃ J) (hd : ∀ i, V.deg (e i) = U.deg i)
    (s : Finset I) : V.simple.deg (e.finsetCongr s) = U.simple.deg s := by
  change ∑ j ∈ s.map e.toEmbedding, V.deg j = ∑ i ∈ s, U.deg i
  simp only [sum_map, Equiv.coe_toEmbedding, hd]

theorem basis_by_degree (hf : U.LocallyFinite) (h : U.Basis)
    (e : ∀ p, U.span p = V.span p) (f : I ≃ J) (hd : ∀ i, V.deg (f i) = U.deg i) :
    V.Basis := by
  constructor
  · intro n x hx
    exact (spans_iff.mp (h.spans n) x hx : x ∈ U.span n) |> fun h' ↦
      show x ∈ V.span n from e n ▸ h'
  · exact fun p ↦ transfer_independent hf (h.independent p) (e p) f hd

theorem squarefree_basis (hf : U.LocallyFinite) (h : U.simple.Basis) (hc : U.SquareClosed)
    (hv : ∀ n, V.Independent n) (e : ∀ n, U.span n = V.span n) : V.simple.Basis := by
  obtain ⟨f, hd⟩ := match_degrees hf (fun n ↦ U.independent_of_simple (h.independent n)) hv e
  exact basis_by_degree hf.simple h (hc.simple_eq e) f.finsetCongr (simple_degree_map f hd)

theorem times_span_mono (W : Family X K) (e : ∀ n, U.span n ≤ V.span n) (n : ℕ) :
    (W.times U).span n ≤ (W.times V).span n := by
  apply span_mono
  intro z
  rw [times_deg, times_val]
  obtain ⟨s, hs, he⟩ := e _ (U.val_mem z.2)
  rw [← he, total, mul_sum]
  apply Submodule.sum_mem
  intro j hj
  exact (W.times V).val_mem_of (i := (z.1, j)) (by rw [times_deg, hs j hj])

theorem times_span_eq (W : Family X K) (e : ∀ n, U.span n = V.span n) (n : ℕ) :
    (W.times U).span n = (W.times V).span n :=
  le_antisymm (times_span_mono W (fun p ↦ (e p).le) n)
    (times_span_mono W (fun p ↦ (e p).ge) n)

theorem times_basis_by_degree (hw : W.LocallyFinite) (hf : U.LocallyFinite)
    (h : (W.times U).Basis) (e : ∀ p, U.span p = V.span p)
    (f : I ≃ J) (hd : ∀ i, V.deg (f i) = U.deg i) : (W.times V).Basis := by
  refine basis_by_degree (hw.times hf) h (times_span_eq W e) ((Equiv.refl K).prodCongr f) ?_
  exact fun z ↦ congrArg (W.deg z.1 + ·) (hd z.2)

theorem times_squarefree (hw : W.LocallyFinite) (hf : U.LocallyFinite)
    (h : (W.times U.simple).Basis) (hc : U.SquareClosed)
    (hu : ∀ n, U.Independent n) (hv : ∀ n, V.Independent n)
    (e : ∀ n, U.span n = V.span n) : (W.times V.simple).Basis := by
  obtain ⟨f, hd⟩ := match_degrees hf hu hv e
  exact times_basis_by_degree hw hf.simple h (hc.simple_eq e)
    f.finsetCongr (simple_degree_map f hd)

end Family

end TopologyByExample.CellLike
