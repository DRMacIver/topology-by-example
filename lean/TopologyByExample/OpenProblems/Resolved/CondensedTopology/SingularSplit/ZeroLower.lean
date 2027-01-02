/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroPreserves
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroSeries
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LowerFrame
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LowerDecode
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxFlipFamily
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The sequence of singleton flips along a column

Every first-stage code has a fixed value under all sufficiently late
flips in a given column. The action on a lifted condition is the lift
of the corresponding Cohen flip. At later stages the decoder commutes
with the change from the preimage generic to the given generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero

open Forcing Forcing.TransitiveModel Atoms SplitCopy Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I L j x : ZFSet.{u}}

/-- The successive single-bit flips of one column. -/
abbrev column (hi : I ∈ V) (hl : L ∈ V) (hj : j ∈ V) (n : ℕ) :=
  Flip.motion hi hl (singleton_mem (pair_mem hj (zfNat_mem n)))

/-- The zero-stage instance of the eventual common lower bound. -/
theorem tail (hi : I ∈ V) (hl : L ∈ V) (hj : j ∈ V) (hx : x ∈ (frame hi hl).W) :
    ∃ z ∈ (frame hi hl).W, ZFSet.pair z x ∈ rel hi (frame hi hl).W ∧
      ∀ᶠ n in atTop, ZFSet.pair z ((column hi hl hj n).fn x) ∈ rel hi (frame hi hl).W := by
  refine ⟨_, hx, (mem_rel hi).2 ⟨hx, hx, fun _ h ↦ h⟩, ?_⟩
  have hp := decode_mem hi x
  have hfinite : Set.Finite {n : ℕ | ZFSet.pair j (zfNat n) ∈ dom (decode hi x)} :=
    ((mem_cohenPoset_P (prod_mem hi aleph1In_mem)).1 hp).2.2.2.finite.preimage
      (f := fun n ↦ ZFSet.pair j (zfNat n)) fun _ _ _ _ h ↦ zfNat_injective (ZFSet.pair_inj.1 h).2
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [hfinite.eventually_cofinite_notMem] with n hn
  have hw := singleton_mem (pair_mem hj (zfNat_mem n))
  refine (mem_rel hi).2 ⟨hx, (Flip.motion_mem hi hl hw x).2 hx, ?_⟩
  rw [column, flip_decode hi hl hw, push_singleton hi _ hp, Cohen.turn_fixed hp hn]

variable {M : CTM.{u}} {D : Memory M.carrier} {hi : I ∈ M.carrier} {hl : L ∈ M.carrier}
  (J : SplitCopy.System D hi hl) (hs : I ⊆ D.I) (ht : L ⊆ D.L) (hj : j ∈ M.carrier)

include hs ht in
/-- The column motions preserve every prefix. -/
theorem motions : Lower.Motions (frame hi hl) J.mem J.func (column hi hl hj) where
  acts _ := Flip.actsOn _ _ _
  coded := by
    obtain ⟨c, hc, he⟩ := Flip.singletons hi hl hj
    exact ⟨c, hc, fun n ↦ he _ (zfNat_mem_omega n)⟩
  preserves _ hα _ := Flip.preserves J hs ht _ hα

/-- The action on the Cohen embedding used by a lower-bound row. -/
theorem turn_embedding {A : Symmetries J.vertical.final} (ha : Lower.Realizes (column hi hl hj) A)
    (n : ℕ) (p) (hp : p ∈ (poset hi).P) :
    let E := J.start.embedding (ZFSet.mem_insert _ _) (omega_subset_aleph1In ZFSet.omega_zero)
    apply (A.move n).fn (apply E.fn p) =
      apply E.fn (Cohen.turn (ZFSet.prod I (aleph1In M.carrier)) (ZFSet.pair j (zfNat n)) p) := by
  intro E
  rw [ha _ _ (E.apply_mem_P hp)]
  have he (q) (hq : q ∈ (poset hi).P) : apply E.fn q = lift (aleph1In M.carrier) q :=
    J.start.apply_embedding (ZFSet.mem_insert _ _) (omega_subset_aleph1In ZFSet.omega_zero) hq
  rw [he _ hp, he _ (Cohen.turn_mem _ hp)]
  exact flip_lift hi hl (pair_mem hj (zfNat_mem n)) hp

include hs ht in
/-- A change of the generic by the inverse flip fixes the value of the moved code. -/
theorem movesValue {β : ZFSet.{u}} (hβ : β ∈ aleph1In M.carrier)
    {A : Symmetries (J.cut hβ)} (ha : Lower.Realizes (column hi hl hj) A)
    {G : Set ZFSet.{u}} (hg : IsGeneric (J.cut hβ) G) {T Y : ZFSet.{u}}
    (ht' : T ∈ (M.extend _ hg).carrier) (hf : ZFSet.IsFunc L Y T)
    (hx : x ∈ (frame hi hl).W) :
    Lower.MovesValue A G (M.extend _ hg).carrier (aleph1In M.carrier) L T x
      (fun n ↦ (column hi hl hj n).fn x) := by
  intro n p _ hv
  let H := (A.move n).toCompleteEmbedding.preimage G
  have hH : IsGeneric (J.cut hβ) H := (A.move n).toCompleteEmbedding.preimage_isGeneric hg
  have hP : (J.cut hβ).P ⊆ (frame hi hl).W :=
    (frame hi hl).conds_mono (trans aleph1In_mem hβ) aleph1In_mem
      (isOrdinal_aleph1In.isTransitive _ hβ) |>.trans (Flip.sub hi hl)
  have hm := (motions J hs ht hj).preserves _ (ZFSet.mem_insert_of_mem _ hβ) n
  have he : (column hi hl hj n).fn '' H = G := by
    ext q
    constructor
    · rintro ⟨r, hr, rfl⟩
      rw [← ha n _ (hH.subset hr)]
      exact hr.2
    intro hq
    obtain ⟨r, rfl⟩ := (column hi hl hj n).fn.surjective q
    have hr := (hm.mem r).1 (hg.subset hq)
    exact ⟨r, ⟨hr, by rw [← ha n _ hr] at hq; exact hq⟩, rfl⟩
  have he' := (Flip.moves hP hm hH.subset).fixed_value
    (N := (M.extend _ hg).carrier) (subset_genericExtension _ hg.one_mem) hx
    (subset_genericExtension _ hg.one_mem hl) ht' hf hv
  unfold column at he
  rwa [he] at he'

assert_standard_axioms movesValue

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero
