/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4200.KeyLemma
public import TopologyByExample.OpenProblems.Solutions.TbeOp4200.Cardinals
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-!
# TBE-OP-4200: Iliadis's problem for Moore spaces

For every Hausdorff space `R` there is a nontrivial Moore space on which every continuous map into
`R` is constant (`exists_moore_constant`). In particular this holds for every Moore space `R`,
which answers the Moore-space case of Iliadis's Problem 183 of the Houston Problem Book
(`proved`).

## Source and provenance

The theorem is due to H. Brandenburg and A. Mysior, *For every Hausdorff space Y there exists a
non-trivial Moore space on which all continuous functions into Y are constant*, Pacific J. Math.
111 (1984) 1–8 (open access; read in full). The paper also makes the space metacompact, which is
not needed here and not proved. Its §2 (Lemma 1, the Bernstein-type partition, and Lemma 2, the
space `S` with two end points identified by every continuous map into `Y`) is followed in
`Cardinals.lean`, `Concrete.lean` and `KeyLemma.lean`, with the changes recorded there. Its §3,
which turns `S` into the final space through the iteration `M_{k+1} = S(M_k)` and a topology on
the union, is replaced by the agents' own construction on finite lists (`ListSpace.lean`): the
copy of `S` attached at a list `w` has its lower end at the empty list and its upper end at `w`,
so every list is identified with the empty list. Nothing here is claimed as new.

The question goes back to S. Iliadis and V. Tzannes, *Spaces on which every continuous map into a
given space is constant*, Canad. J. Math. 38 (1986) 1281–1298 (read), who call a space
`R`-monolithic when every continuous map from it into `R` is constant and ask, for a space `R`
with a property `P`, whether there is an `R`-monolithic space with property `P`, naming the
Moore spaces among the cases of interest. Brandenburg and Mysior state their theorem as an answer
to a question of H. Herrlich on embeddings into powers and do not mention Iliadis's question.
The text of the Houston Problem Book itself was not consulted; the statement follows the
catalogue.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal TopologyByExample.OpenProblems

namespace TopologyByExample.BrandenburgMysior

/-- The tower is nonempty. -/
instance (R : Type) : Nonempty (K R) := ⟨(⟨0, Sum.inr 0⟩ : Σ n, Tower R n)⟩

/-- Brandenburg–Mysior: for every Hausdorff space `R` there is a nontrivial Moore space on which
every continuous map into `R` is constant. -/
theorem exists_moore_constant (R : Type) [TopologicalSpace R] [T2Space R] :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nontrivial X ∧ IsMooreSpace X ∧ ∀ f : X → R, Continuous f → ∀ x y : X, f x = f y := by
  obtain ⟨Z, hZ⟩ := exists_partition (aleph0_le_mk_seq R)
    (fam R : (R → ℕ → Set (List (K R))) → Set (ℕ → K R)) (mk_index_le R)
  refine ⟨(nd Z).Sp, inferInstance, NbhdData.nontrivial, NbhdData.isMooreSpace,
    fun f hf x y => ?_⟩
  have hw : ∀ w : (nd Z).Sp, f [] = f w := fun w =>
    key (aleph0_le_mk_seq R) (mk_lt_cof R) hZ (fun s => f (s :: w)) (f []) (f w)
      (fun _ hV => NbhdData.tendsto_nil hf w hV)
      (fun s _ hV => NbhdData.tendsto_cons hf s w hV)
      (fun _ hV => NbhdData.tendsto_self hf w hV)
  rw [← hw x, ← hw y]

end TopologyByExample.BrandenburgMysior

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4200

/-- Iliadis's problem for Moore spaces has a positive answer: for every Moore space `R` there is a
nondegenerate Moore space on which every continuous map into `R` is constant. -/
theorem proved : HoustonAndNadlerContinua.IliadisMooreRMonolithicSpace := by
  intro R _ hR
  have : RegularSpace R := hR.1
  have : T1Space R := hR.2.1
  exact BrandenburgMysior.exists_moore_constant R

end TopologyByExample.OpenProblems.Solutions.TbeOp4200
