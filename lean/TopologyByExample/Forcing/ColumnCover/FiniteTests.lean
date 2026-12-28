/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnCover.Supports
public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.Model.Elements

/-!
# Catching finite sets of rows

Suppose every unbounded set of columns covers each finite test by a single column,
after throwing out the rows met by a finite supplement. This is a catching property
with spines, since the union of finitely many tests is again a test. We can therefore
preserve it through extensions which preserve catching for such families.
To allow stages adding Q-sets, we can also start with labelled columns. We then
require a common supplement for all neighbourhoods of a single chosen label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {W I r E A Z F : ZFSet.{u}}

/-- Countable directed families of tests have spines. For each finite collection of
tests we ask for one test whose occurrence in a row implies all their occurrences. -/
theorem spined_of_directed (hW : W ∈ N) (hr : r ∈ N) (hE : E ∈ N)
    (hIc : IsCountableIn N I) (hEI : ∀ e ∈ E, e ⊆ I)
    (hd : ∀ e ∈ E, ∀ S : Set ZFSet.{u}, S.Finite → (∀ i ∈ S, i ∈ e) →
      ∃ j ∈ e, ∀ i ∈ S, ∀ b ∈ W, ZFSet.pair b j ∈ r → ZFSet.pair b i ∈ r) :
    Spined N W I r E := by
  obtain ⟨f, hf, hff, hfi⟩ := hIc
  intro e he
  have heN := trans hE he
  obtain ⟨σ, hσ, hσf, hσs⟩ := exists_selector_of_definable (P := fun n j ↦
    ∀ i ∈ e, apply f i ∈ n → ∀ b ∈ W, ZFSet.pair b j ∈ r → ZFSet.pair b i ∈ r)
    omega_mem heN (by tvdef [DefTerm.apply]) fun n hn ↦ by
      have hS : {i | i ∈ e ∧ apply f i ∈ n}.Finite :=
        Set.Finite.of_injOn (f := apply f) (fun i hi ↦ hi.2) (fun i hi j hj ↦
          IsInjection.apply_inj ⟨hff, hfi⟩ (hEI e he hi.1) (hEI e he hj.1))
            (finite_of_mem_omega hn)
      obtain ⟨j, hj, h⟩ := hd e he _ hS fun _ hi ↦ hi.1
      exact ⟨j, hj, fun i hi hfi ↦ h i ⟨hi, hfi⟩⟩
  refine ⟨σ, hσ, isFunc_mono hσf (hEI e he), fun _ hn ↦ apply_mem_codomain hσf hn,
    fun i hi ↦ ?_⟩
  obtain ⟨k, hk⟩ := mem_omega_iff.mp (apply_mem_codomain hff (hEI e he hi))
  exact ⟨_, zfNat_mem_omega (k + 1), fun j hj hkj ↦ hσs j hj i hi
    (hkj (hk.symm ▸ ZFSet.mem_insert _ _))⟩

/-- Any unbounded set of columns covers each finite subset of the rows in `A` in one
column, apart from the rows hit by a finite supplement. -/
def CoversFinite (N : Set ZFSet.{u}) [TransitiveModel N] (W A : ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ aleph1In N → (∀ β ∈ aleph1In N, ∃ b ∈ Y, β ∈ b) →
    ∃ K ∈ finSubsetsIn N (aleph1In N), ∀ L ∈ finSubsetsIn N A,
      (∀ d ∈ L, ¬ MeetsColumn W d K) → ∃ b ∈ Y, ∀ d ∈ L, ZFSet.pair d b ∈ W

/-- Finite tests with a common supplement for a neighbourhood basis of a label. -/
def CoversFiniteLabelled (N : Set ZFSet.{u}) [TransitiveModel N] (W A Z F : ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ ZFSet.prod (aleph1In N) Z →
    (∀ β ∈ aleph1In N, ∃ b y, ZFSet.pair b y ∈ Y ∧ β ∈ b) →
    ∃ b y, ZFSet.pair b y ∈ Y ∧ ∃ K ∈ finSubsetsIn N (aleph1In N),
      ∀ U ∈ F, Avoids U y → ∀ L ∈ finSubsetsIn N A, (∀ d ∈ L, ¬ MeetsColumn W d K) →
        ∃ b' y', ZFSet.pair b' y' ∈ Y ∧ (∀ d ∈ L, ZFSet.pair d b' ∈ W) ∧ Avoids U y'

/-- A spined family caught with labels is still caught in the larger model.
We may forget the labels at the end. -/
def KeepsSpinedLabels (N N' : Set ZFSet.{u}) [TransitiveModel N] (I Z F : ZFSet.{u}) : Prop :=
  ∀ r ∈ N, ∀ E ∈ N, (∀ e ∈ E, e ⊆ I) → Spined N (aleph1In N) I r E →
    CatchesLabelled (aleph1In N) Z F r E N → Catches (aleph1In N) r E N'

omit [TransitiveModel N'] in
theorem KeepsSpined.labels (h : KeepsSpined N N' I) (hZ : ∅ ∈ Z) (hF : ∅ ∈ F) :
    KeepsSpinedLabels N N' I Z F :=
  fun r hr E hE hEI hs hc ↦ h r hr E hE hEI hs (hc.catches hZ hF)

/-- A labelled preservation criterion for covering finite tests. -/
theorem CoversFiniteLabelled.of_keepsSpined (h : CoversFiniteLabelled N W A Z F)
    (hW : W ∈ N) (hA : A ∈ N)
    (hAc : IsCountableIn N A) (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N)
    (hp : KeepsSpinedLabels N N' (finSubsetsIn N A) Z F) : CoversFinite N' W A := by
  let O := aleph1In N
  let I := finSubsetsIn N A
  let r := ZFSet.pairSep (fun b L ↦ ∀ d ∈ L, ZFSet.pair d b ∈ W) O I
  let E := ZFSet.sep (fun e ↦ ∃ K ∈ finSubsetsIn N O,
    ∀ L ∈ I, L ∈ e ↔ ∀ d ∈ L, ¬ MeetsColumn W d K) (powersetIn N I)
  have hO : O ∈ N := aleph1In_mem
  have hI : I ∈ N := finSubsetsIn_mem hA
  have hF := finSubsetsIn_mem hO
  have hr : r ∈ N := pairSep_mem (by tvdef) hO hI
  have hE : E ∈ N := by
    unfold E MeetsColumn
    generalize finSubsetsIn N O = F at *
    exact sep_mem_of_definable (by tvdef) (powersetIn_mem hI)
  have hEI : ∀ e ∈ E, e ⊆ I := fun _ he ↦
    ((mem_powersetIn hI).mp (ZFSet.mem_sep.mp he).1).2
  have hs : Spined N O I r E := by
    refine spined_of_directed hO hr hE (isCountableIn_finSubsetsIn hA hAc) hEI
      fun e he S hS hSe ↦ ?_
    obtain ⟨K, -, hK⟩ := (ZFSet.mem_sep.mp he).2
    have hSI (L) (hL : L ∈ S) := hEI e he (hSe L hL)
    obtain ⟨J, hJ, hm⟩ := exists_mem_finSubsetsIn hA
      (hS.biUnion fun L hL ↦ finite_of_mem_finSubsetsIn hA (hSI L hL)) fun d hd ↦ by
        obtain ⟨L, hL, hd⟩ := Set.mem_iUnion₂.mp hd
        exact subset_of_mem_finSubsetsIn hA (hSI L hL) hd
    refine ⟨J, (hK J hJ).mpr fun d hd ↦ ?_, fun L hL b hb h ↦
      pair_mem_pairSep.mpr ⟨hb, hSI L hL, fun d hd ↦ (pair_mem_pairSep.mp h).2.2 d
        ((hm d).mpr (Set.mem_biUnion hL hd))⟩⟩
    obtain ⟨L, hL, hd⟩ := Set.mem_iUnion₂.mp ((hm d).mp hd)
    exact (hK L (hSI L hL)).mp (hSe L hL) d hd
  have hc : CatchesLabelled O Z F r E N := by
    intro Y hY hYO hYu
    obtain ⟨b, y, hy, K, hK, h⟩ := h Y hY hYO hYu
    have hKN := trans hF hK
    let e := ZFSet.sep (fun L ↦ ∀ d ∈ L, ¬ MeetsColumn W d K) I
    have he : e ∈ N := sep_mem_of_definable (by unfold MeetsColumn; tvdef) hI
    refine ⟨b, y, hy, e, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hI).mpr
      ⟨he, ZFSet.sep_subset⟩, K, hK, fun L hL ↦ ZFSet.mem_sep.trans (and_iff_right hL)⟩,
        fun U hU ha L hL ↦ ?_⟩
    obtain ⟨hLI, hL⟩ := ZFSet.mem_sep.mp hL
    obtain ⟨b', y', hb, h, ha⟩ := h U hU ha L hLI hL
    exact ⟨b', y', hb, pair_mem_pairSep.mpr ⟨(ZFSet.pair_mem_prod.mp (hYO hb)).1, hLI, h⟩, ha⟩
  unfold CoversFinite
  rw [h1, finSubsetsIn_eq_of_subset hN hO, finSubsetsIn_eq_of_subset hN hA]
  intro Y hY hYO hYu
  obtain ⟨e, he, h⟩ := hp r hr E hE hEI hs hc Y hY hYO hYu
  obtain ⟨K, hK, hKe⟩ := (ZFSet.mem_sep.mp he).2
  refine ⟨K, hK, fun L hL havoid ↦ ?_⟩
  obtain ⟨b, hb, h⟩ := h L ((hKe L hL).mpr havoid)
  exact ⟨b, hb, (pair_mem_pairSep.mp h).2.2⟩

/-- A single label imposes no extra condition on the supplement. -/
theorem CoversFinite.with_empty_label (h : CoversFinite N W A) :
    CoversFiniteLabelled N W A {∅} F := by
  intro Y hY hYp hu
  have h0 := empty_mem N
  let U := ZFSet.sep (fun b ↦ ZFSet.pair b ∅ ∈ Y) (aleph1In N)
  have hU : U ∈ N := sep_mem_of_definable (by tvdef) aleph1In_mem
  have hu' (β) (hβ : β ∈ aleph1In N) : ∃ b ∈ U, β ∈ b := by
    obtain ⟨b, y, hb, hβb⟩ := hu β hβ
    obtain ⟨hbO, hy⟩ := ZFSet.pair_mem_prod.mp (hYp hb)
    exact ⟨b, ZFSet.mem_sep.mpr ⟨hbO, ZFSet.mem_singleton.mp hy ▸ hb⟩, hβb⟩
  obtain ⟨b, hb, -⟩ := hu' ∅ zero_mem_aleph1
  obtain ⟨K, hK, h⟩ := h U hU ZFSet.sep_subset hu'
  refine ⟨b, ∅, (ZFSet.mem_sep.mp hb).2, K, hK, fun _ _ ha L hL hl ↦ ?_⟩
  obtain ⟨b', hb', hhit⟩ := h L hL hl
  exact ⟨b', ∅, (ZFSet.mem_sep.mp hb').2, hhit, ha⟩

/-- A preservation criterion for covering finite tests. -/
theorem CoversFinite.of_keepsSpined (h : CoversFinite N W A) (hW : W ∈ N) (hA : A ∈ N)
    (hAc : IsCountableIn N A) (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N)
    (hp : KeepsSpined N N' (finSubsetsIn N A)) : CoversFinite N' W A :=
  h.with_empty_label.of_keepsSpined hW hA hAc hN h1
    (hp.labels (ZFSet.mem_singleton.mpr rfl) (ZFSet.mem_singleton.mpr (Eq.refl ∅)))

/-- For a matrix with bounded misses, covering finite tests below each countable cut
suffices for the full column covering property. -/
theorem BoundedMisses.columnCover (h : BoundedMisses N W)
    (hf : ∀ α ∈ aleph1In N, CoversFinite N W α) : ColumnCover N W := by
  intro S hS hs
  obtain ⟨α, hα, hm⟩ := h S hS hs
  obtain ⟨K, hK, hk⟩ := hf α hα S hS hs.1 fun β hβ ↦ by
    obtain ⟨b, hb, hb'⟩ := hs.2 _ (isClubIn_above hβ).1 (isClubIn_above hβ).2
    exact ⟨b, hb, (ZFSet.mem_sep.mp hb').2⟩
  refine ⟨K, hK, fun d hd ↦ ?_⟩
  by_contra! hmiss
  obtain ⟨b, hb, h⟩ := hk {d} (singleton_mem_finSubsetsIn (trans aleph1In_mem hα)
    (hm d hd hmiss.2)) fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hmiss.1
  exact hmiss.2 ⟨b, hb, h d (ZFSet.mem_singleton.mpr rfl)⟩

end TopologyByExample.Forcing
