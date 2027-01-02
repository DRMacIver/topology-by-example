/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Rows
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A symmetric successor from an earlier coloring

An action fixing the earlier order pointwise lifts through the product
using all countable closed promises subject to the earlier color tests.
No special choice of name pool or coding of traces enters the hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.TraceFamily

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P R : ForcingPoset M.carrier} {A : Symmetries P}
  {I : ZFSet.{u}} {i : CompleteEmbedding R P} {T : P.Name} {E H : R.Name}

theorem fixed_rows (hi : Fixes A i)
    (ht : ∀ G, ∀ hg : IsGeneric P G, Rows later (M.extend P hg).carrier (T.eval hg) I
      ((E.map i).eval hg) ((H.map i).eval hg)) (n : ℕ) (G) (hg : IsGeneric P G) :
    val G ((A.move n).autName T.code) = val G T.code := by
  let e := (A.move n).toCompleteEmbedding
  have hh := e.preimage_isGeneric hg
  have he (X : R.Name) : (X.map i).eval hh = (X.map i).eval hg := by
    change val (e.preimage G) (i.mapName X.code) = val G (i.mapName X.code)
    rw [← e.val_mapName (i.isName_mapName X.isName)]
    exact congrArg (val G) (hi.names A n _)
  have ht' := ht _ hh
  rw [he E, he H] at ht'
  have h := ht G hg
  change val G (e.mapName T.code) = _
  rw [e.val_mapName T.isName]
  refine isFunc_ext ht'.func h.func fun a ha ↦ ?_
  change apply (T.eval hh) a = apply (T.eval hg) a
  rw [ht'.2.2 a ha, h.2.2 a ha]
  let U : {V : Set ZFSet.{u} // TransitiveModel V} := ⟨_, (M.extend P hh).model⟩
  let W : {V : Set ZFSet.{u} // TransitiveModel V} := ⟨_, (M.extend P hg).model⟩
  have hw : U = W := Subtype.ext (Factor.same_extension (A.move n) hg)
  exact congrArg (fun V : {V : Set ZFSet.{u} // TransitiveModel V} ↦
    @later V.val V.property ((E.map i).eval hg) ((H.map i).eval hg) a)
    hw

/-- At all generics, the table consists of precisely the countable
closed sets with the prescribed color restrictions on earlier points. -/
def Evaluates (i : CompleteEmbedding R P) (hI : I ∈ M.carrier) (C : R.Name)
    (T : P.Name) (Q : ForcedPosetData M P) : Prop :=
  ∀ G, ∀ hg : IsGeneric P G,
    let V := (M.extend P hg).carrier
    let hr := i.preimage_isGeneric hg
    let W := (M.extend R hr).carrier
    HasCCC V (Q.eval hg) ∧
    (∃ hf : ZFSet.IsFunc I (ran (T.eval hg)) (T.eval hg),
      Q.eval hg = (Factor.inExtension hg hI T hf).product) ∧
    ∀ a ∈ I, Factor.Promises V (apply (T.eval hg) a) ∧
      apply (T.eval hg) a = family V (cantorRealsIn W) (allowed W (cantorRealsIn W) (C.eval hr) a) ∧
      ∀ K, K ∈ apply (T.eval hg) a ↔ (K ∈ V ∧ K ⊆ cantorRealsIn V) ∧
        IsCountableIn V K ∧ Closed V K ∧ Colors (cantorRealsIn W) (C.eval hr) a K

/-- A named product and a lifted sequence of automorphisms, for all
the old color data. -/
theorem successor (hi : Fixes A i) (hI : I ∈ M.carrier) (C : R.Name) :
    ∃ T : P.Name, ∃ Q : ForcedPosetData M P, ∃ D : Symmetries (twoStepPoset M P Q),
      Evaluates i hI C T Q ∧
      ∀ n, ∀ p ∈ P.P, apply (D.move n).fn (apply (twoStepFstEmbedding M P Q).fn p) =
        apply (twoStepFstEmbedding M P Q).fn (apply (A.move n).fn p) := by
  obtain ⟨E, he⟩ := cantor_name R
  obtain ⟨H, hh⟩ := allowed_name hI E C
  obtain ⟨T, ht⟩ := later_name hI (E.map i) (H.map i)
  obtain ⟨Q, hQ, hcc, hs⟩ := Factor.exists_iterand hI T fun G hg ↦ ⟨_, (ht G hg).func⟩
  have hstable (n : ℕ) : Successor.Stable Q (A.move n) := hs _ (fixed_rows hi ht n)
  have ha (G) (hg : IsGeneric P G) : Absorbs A G (Q.eval hg) := by
    rw [hQ _ hg (ht G hg).func]
    refine Factor.array_absorbs A hg hI (T.mem_extend hg) (ht G hg).func fun a h ↦ ?_
    rw [(ht G hg).2.2 a h, later, ForcingPoset.Name.eval_map, ForcingPoset.Name.eval_map]
    have hr := i.preimage_isGeneric hg
    exact closed_tails A hg hi (E.mem_extend hr) (Factor.entry_mem (H.mem_extend hr) a)
  obtain ⟨D, hd, _⟩ := Successor.exists_action A Q hstable ha
  refine ⟨T, Q, D, fun G hg ↦ ?_, hd⟩
  refine ⟨hcc G hg, ⟨(ht G hg).func, hQ G hg (ht G hg).func⟩, fun a h ↦ ?_⟩
  have hr := i.preimage_isGeneric hg
  have h' := (ht G hg).2.2 a h
  rw [later, ForcingPoset.Name.eval_map, ForcingPoset.Name.eval_map, (hh _ hr).2.2 a h,
    he _ hr] at h'
  rw [h']
  have hw : a ∈ (M.extend R hr).carrier := subset_genericExtension R hr.one_mem (trans hI h)
  exact ⟨promises (supports cantorRealsIn_mem), rfl,
    fun _ ↦ family_iff cantorRealsIn_mem (C.mem_extend hr) hw⟩

assert_standard_axioms successor

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.TraceFamily
