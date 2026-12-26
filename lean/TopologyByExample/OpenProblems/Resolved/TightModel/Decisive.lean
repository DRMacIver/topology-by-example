/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PatchDense

/-!
# Decisive tests in maximal families

The dichotomy is uniform in the relation, so a single table
can serve all the sections of a relation on strings of tuples.
This is the cone argument of Dow and Tall, §3.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {F H J C d e v w : ZFSet.{u}}

/-- Each successful test either certifies a closure witness and
positivity, or rules out positivity and actual success on every extension. -/
def Decides (W b H A F : ZFSet.{u}) :=
  ∀ t ∈ D.T, b ⊆ t → ∀ x ∈ D.tuples W, ZFSet.pair t x ∈ F →
    (D.Positive W H A t ∧ D.Reached W A t x) ∨
    ∀ r ∈ D.T, t ⊆ r → ¬ D.Positive W H A r ∧ ZFSet.pair r x ∉ A

/-- The specification used in the choice of a table. -/
theorem decides_def (hw : W ∈ V) (hb : b ∈ V) (hh : H ∈ V) :
    Definable2 V (D.Decides W b H) := by
  have ht := D.tree
  have hy : D.tuples W ∈ V := funsIn_mem hw D.names
  unfold Decides
  zfdef [D.positive_def hw hh, D.reached_def hw]

/-- Every increasing relation has a decisive test. -/
theorem decisive (hw : W ∈ V) (hb : b ∈ V) (hh : D.Full W b H)
    (ha : A ∈ V) (hi : D.Increasing W b A) :
    ∃ F ∈ H, D.Decides W b H A F := by
  obtain ⟨δ, hδ, f, hf, hF, h⟩ := D.classify hw hh.mem ha
  refine ⟨_, D.patch_in hw hb hh ha hi hδ hf hF, fun t ht hbt x hx htx ↦ ?_⟩
  obtain ⟨-, -, s, hs, hst, hp, hn⟩ := mem_relation.mp htx
  by_cases hy : D.Positive W H A s
  · exact .inl ⟨D.positive_up hy hst, hp hy⟩
  have hblock := (h s hs).resolve_left hy
  have hj := apply_mem_codomain hF hs
  have hsub := ((mem_finSubsetsIn_iff hh.mem).mp hj).1
  refine .inr fun r hr htr ↦ ⟨fun h' ↦ h' r hr (fun _ h ↦ h)
    (D.negative_up ⟨_, hj, hblock⟩ (fun _ h ↦ htr (hst h))), fun ha ↦ ?_⟩
  exact hblock r hr (fun _ h ↦ htr (hst h)) x hx
    (D.passes_up (fun _ h ↦ hh.sub (hsub h)) ht hbt hr htr hx (hn hy))
    (D.hull_start hx (ZFSet.mem_sep.mpr ⟨hx, ha⟩))

/-- A simultaneous choice indexed by an arbitrary ground set. -/
theorem decisive_table (hw : W ∈ V) (hb : b ∈ V) (hh : D.Full W b H)
    (hi : I ∈ V) (ha : A ∈ V) (hm : ∀ i ∈ I, D.Increasing W b (apply A i)) :
    ∃ f ∈ V, ZFSet.IsFunc I H f ∧ ∀ i ∈ I, D.Decides W b H (apply A i) (apply f i) := by
  have hd : Definable2 V (fun i F ↦ D.Decides W b H (apply A i) F) := by
    zfdef [D.decides_def hw hb hh.mem, Deck.def_apply (V := V)]
    exact fun _ ha _ hb ↦ apply_mem ha hb
  obtain ⟨f, hf, hF, he⟩ := Singular.select_rel hi hh.mem hd
    (fun i h ↦ D.decisive hw hb hh (apply_mem ha (trans hi h)) (hm i h))
  exact ⟨_, hf, hF, fun i h ↦ he i _ (CohenSymmetry.graph hF h)⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
