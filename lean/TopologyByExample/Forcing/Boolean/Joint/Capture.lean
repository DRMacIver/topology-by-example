/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Earlier
public import TopologyByExample.Forcing.Boolean.DenseUnion

/-!
# Earlier membership covers the event of being a small subset

Apply the witness argument of Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos*,
Theorem 16.4.10, at each generic and use the stage predicates inspired by his
Definition 15.6.9. The particular join exists in the internal algebra without
assuming that it admits arbitrary external joins. Its value need not be attained
at a fixed stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Earlier

variable {V : CTM.{u}} {P : ForcingPoset V.carrier} {δ A τ : ZFSet.{u}}
  {Q : δ → ForcingPoset V.carrier} {e : ∀ α, CompleteEmbedding (Q α) P}

/-- Each generic meeting `a` sees the value in some earlier extension. Hence the
corresponding requests, restricted to `a`, have least upper bound `a`. -/
theorem cover_of_dense_union (chain : StageCapture.DenseChain e)
    (ha : A ∈ V.carrier) (hm : τ ∈ V.carrier) (hn : IsName P.P τ) (a : P.completion)
    (hs : ∀ G, ∀ hg : IsGeneric P G, hg.point a →
      val G τ ⊆ A ∧ StageCapture.BoundedMaps (V.extend P hg).carrier (val G τ) δ) :
    IsLUB (Set.range (fun α ↦ a ⊓ (request (e α) hm).value)) a := by
  simp only [request_value]
  apply cover e hm hn
  intro G hg h
  obtain ⟨hsub, hsmall⟩ := hs G hg h
  exact chain.capture hg ha ⟨τ, hm, hn, rfl⟩ hsub hsmall

end TopologyByExample.Forcing.Earlier
