/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapPairs
public import TopologyByExample.OpenProblems.Resolved.EfdClass
import Mathlib.Tactic

/-!
# One compact metrizable example for the two interval questions

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Attach

/-- Three fixed pairs, with arbitrarily long essential extensions. -/
def Challenge (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ A : Fin 3 → Bool → Set Y, ∀ n, ∃ B : Fin n → Bool → Set Y,
    (∀ i, Good (Sum.elim A B i)) ∧ Hard (Sum.elim A B)

variable {X : ℕ → Type} [∀ n, TopologicalSpace (X n)]
  [∀ n, CompactSpace (X n)] {f : ∀ n, X n → Z} {v : ∀ n, Fin n → X n → I}

/-- The coordinate pairs lie in a single compact block. -/
theorem coord_good [T2Space (Space f)] (hf : ∀ n, Continuous (f n))
    (hv : ∀ n i, Continuous (v n i)) (n : ℕ) (i : Fin n) :
    Good (fun b ↦ cyl (Attach.block f n) '' {x : X n × I | v n i x.1 = endAt b}) := by
  have hc (b : Bool) :
      IsClosed (cyl (Attach.block f n) '' {x : X n × I | v n i x.1 = endAt b}) :=
    ((isClosed_eq ((hv n i).comp continuous_fst) continuous_const).isCompact.image
      (cc (continuous_block hf n))).isClosed
  refine ⟨hc false,hc true,disjoint_left.mpr ?_⟩
  rintro _ ⟨x,hx,rfl⟩ ⟨y,hy,e⟩
  have h : y.1 = x.1 := block_injective f n (congrArg Prod.fst e)
  change v n i y.1 = 1 at hy
  rw [h] at hy
  exact zero_ne_one ((show v n i x.1 = 0 from hx).symm.trans hy)

/-- Pull the common pairs back along the projection, and put the others on the blocks. -/
theorem challenge [T2Space (Space f)] [NormalSpace (Space f × I)]
    (hf : ∀ n, Continuous (f n)) (hv : ∀ n i, Continuous (v n i))
    (ht : ∀ n, Block (f n) (v n)) : Challenge (Space f × I) := by
  let A := fun i b ↦ cyl (proj f) ⁻¹' face i b
  refine ⟨A,fun n ↦ ?_⟩
  let B := fun (i : Fin n) b ↦
    cyl (Attach.block f n) '' {x : X n × I | v n i x.1 = endAt b}
  have ha : ∀ i, Good (Sum.elim A B i) := by
    rintro (i|i)
    · exact ⟨(face_closed i false).preimage (cc (continuous_proj f)),
        (face_closed i true).preimage (cc (continuous_proj f)),(face_disjoint i).preimage _⟩
    · exact coord_good hf hv n i
  obtain ⟨Y,t,hc,e,he,hs⟩ := ht n
  exact ⟨B,ha,hs.hard ha ((cc (continuous_block hf n)).comp he)
    (fun _ _ _ h ↦ h) (fun _ _ x h ↦ ⟨e x,h,rfl⟩)⟩

/-- The space has the two-step upper bound, but the cylinder carries three fixed pairs. -/
theorem compactum : ∃ (Y : Type) (_ : TopologicalSpace Y),
    Nonempty Y ∧ CompactSpace Y ∧ MetrizableSpace Y ∧
    Gap.Step (univ : Set Y) Gap.Limit ∧ Challenge (Y × I) := by
  choose A t g u hc he hg hu hs ht using fun n ↦ cylinders n n
  have hm : ∀ n, MetrizableSpace (A n) := fun n ↦ (he n).finite.1
  have : ∀ n, T2Space (A n) := fun n ↦ by
    let _ := metrizableSpaceMetric (A n)
    infer_instance
  have := EfdClass.metrizableSpace_onePoint (Y := A)
  have : CompactSpace (Space g) := Attach.compactSpace hg
  have hm' : MetrizableSpace (Space g) := inferInstance
  let _ := metrizableSpaceMetric (Space g)
  exact ⟨Space g,inferInstance,⟨Attach.base g (j star)⟩,this,hm',upper hg he hs,challenge hg hu ht⟩

end TopologyByExample.OpenProblems.Resolved.GapProduct
