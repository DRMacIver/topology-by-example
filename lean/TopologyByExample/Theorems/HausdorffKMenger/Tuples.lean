/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Order
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Compact witnesses for closed tests on finite tuples

An indexed compact obstacle is chosen at every coordinate, using one discrete
label and one natural number. Whether each initial segment has a tuple passing
its test is a closed condition on the indices. Uniform bounds on the natural
numbers then allow the simultaneous witnesses to range over a compact space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff

variable {X : Type*} {I : ℕ → Type*}

/-- A pair of index sequences passes when every initial segment of its obstacles
admits a tuple in the given test. -/
def initialTests (D : (n : ℕ) → Set (Fin n → X)) (H : ℕ → Set X)
    (U : (n : ℕ) → I n → Set X) : Set (((n : ℕ) → I n) × (ℕ → ℕ)) :=
  {p | ∀ n, ∃ v ∈ D n, ∀ i : Fin n, v i ∈ H (p.2 i) \ U i (p.1 i)}

/-- Each finite test depends on just two finite tuples of discrete indices. -/
theorem isClosed_initialTests [∀ n, TopologicalSpace (I n)] [∀ n, DiscreteTopology (I n)]
    (D : (n : ℕ) → Set (Fin n → X)) (H : ℕ → Set X) (U : (n : ℕ) → I n → Set X) :
    IsClosed (initialTests D H U) := by
  rw [initialTests, ofPred_forall]
  refine isClosed_iInter fun n ↦ ?_
  let π : (((j : ℕ) → I j) × (ℕ → ℕ)) → (((i : Fin n) → I i) × (Fin n → ℕ)) :=
    fun p ↦ (fun i ↦ p.1 i, fun i ↦ p.2 i)
  have hπ : Continuous π :=
    (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_fst).prodMk
      (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_snd)
  exact (isClosed_discrete {q : ((i : Fin n) → I i) × (Fin n → ℕ) |
    ∃ v ∈ D n, ∀ i, v i ∈ H (q.2 i) \ U i (q.1 i)}).preimage hπ

variable [TopologicalSpace X] [T2Space X]

private theorem simultaneous {D : (n : ℕ) → Set (Fin n → X)}
    (hd : ∀ n, IsClosed (D n))
    (he : ∀ n m (e : Fin n → Fin m), ∀ v ∈ D m, v ∘ e ∈ D n)
    {B : ℕ → Set X} (hb : ∀ i, IsCompact (B i))
    (hv : ∀ n, ∃ v ∈ D n, ∀ i : Fin n, v i ∈ B i) :
    ∃ x : ℕ → X, (∀ i, x i ∈ B i) ∧ ∀ n, (fun i : Fin n ↦ x i) ∈ D n := by
  have hne (i : ℕ) : (B i).Nonempty := by
    obtain ⟨v, _, h⟩ := hv (i + 1)
    exact ⟨v (Fin.last i), h (Fin.last i)⟩
  choose a ha using hne
  let P := {x : ℕ → X | ∀ i, x i ∈ B i}
  have hp : IsCompact P := isCompact_pi_infinite hb
  let T (n : ℕ) := P ∩ {x | (fun i : Fin n ↦ x i) ∈ D n}
  have ht (n) : IsCompact (T n) := hp.inter_right
    ((hd n).preimage (continuous_pi fun i ↦ continuous_apply i.val))
  have htd (n) : T (n + 1) ⊆ T n := fun x hx ↦
    ⟨hx.1, he n (n + 1) Fin.castSucc _ hx.2⟩
  have htn (n) : (T n).Nonempty := by
    obtain ⟨v, hvd, hvb⟩ := hv n
    let x (i : ℕ) := if h : i < n then v ⟨i, h⟩ else a i
    refine ⟨x, fun i ↦ ?_, ?_⟩
    · unfold x
      split
      · exact hvb ⟨_, ‹_›⟩
      · exact ha i
    · simpa [x] using hvd
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    T htd htn (ht 0) (fun n ↦ (ht n).isClosed)
  exact ⟨x, (mem_iInter.mp hx 0).1, fun n ↦ (mem_iInter.mp hx n).2⟩

/-- Over a compact label set with uniformly bounded witnesses to the finite
tests, there is a compact space carrying simultaneous witnesses to every test.
Each coordinate avoids the open set specified by its label. -/
theorem compact_test_witnesses [∀ n, TopologicalSpace (I n)] [∀ n, DiscreteTopology (I n)]
    {D : (n : ℕ) → Set (Fin n → X)} (hd : ∀ n, IsClosed (D n))
    (he : ∀ n m (e : Fin n → Fin m), ∀ v ∈ D m, v ∘ e ∈ D n)
    {H : ℕ → Set X} (hc : ∀ n, IsCompact (H n)) (hm : Monotone H)
    {U : (n : ℕ) → I n → Set X} (hu : ∀ n i, IsOpen (U n i))
    {K : Set ((n : ℕ) → I n)} (hk : IsCompact K)
    {b : ℕ → ℕ} (hb : ∀ f ∈ K, ∃ m, (f, m) ∈ initialTests D H U ∧ ∀ n, m n ≤ b n) :
    ∃ P : Set (K × (ℕ → X)), IsCompact P ∧ Function.Surjective (fun p : P ↦ p.val.1) ∧
      ∀ p ∈ P, (∀ n, (fun i : Fin n ↦ p.2 i) ∈ D n) ∧ ∀ i, p.2 i ∉ U i (p.1.val i) := by
  let T := {p : K × (ℕ → X) | ∀ n, (fun i : Fin n ↦ p.2 i) ∈ D n}
  let A := {p : K × (ℕ → X) | ∀ i, p.2 i ∉ U i (p.1.val i)}
  have ht : IsClosed T := by
    unfold T
    rw [ofPred_forall]
    exact isClosed_iInter fun n ↦ (hd n).preimage
      (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_snd)
  have ha : IsClosed A := by
    unfold A
    rw [ofPred_forall]
    refine isClosed_iInter fun i ↦ ?_
    have ho : IsOpen {p : I i × X | p.2 ∈ U i p.1} := by
      refine isOpen_prod_iff.mpr fun j x hx ↦
        ⟨{j}, U i j, isOpen_discrete _, hu i j, rfl, hx, ?_⟩
      rintro ⟨k, y⟩ ⟨hk, hy⟩
      exact (show k = j from hk).symm ▸ hy
    have hcont : Continuous (fun p : K × (ℕ → X) ↦ (p.1.val i, p.2 i)) :=
      ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_fst)).prodMk
        ((continuous_apply i).comp continuous_snd)
    exact ho.isClosed_compl.preimage hcont
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hbox := (isCompact_univ (X := K)).prod (isCompact_pi_infinite fun i ↦ hc (b i))
  refine ⟨_, hbox.inter_right (ht.inter ha), ?_, fun p hp ↦ hp.2⟩
  intro f
  obtain ⟨m, htest, hbound⟩ := hb _ f.property
  let B (i) := H (b i) \ U i (f.val i)
  have hB (i) : IsCompact (B i) := (hc _).inter_right (hu _ _).isClosed_compl
  have hfin (n) : ∃ v ∈ D n, ∀ i : Fin n, v i ∈ B i := by
    obtain ⟨v, hv, hw⟩ := htest n
    exact ⟨v, hv, fun i ↦ ⟨hm (hbound i) (hw i).1, (hw i).2⟩⟩
  obtain ⟨x, hx, hxd⟩ := simultaneous hd he hB hfin
  exact ⟨⟨(f, x), ⟨trivial, fun i ↦ (hx i).1⟩, hxd, fun i ↦ (hx i).2⟩, rfl⟩

end TopologyByExample.CoverGames.Hausdorff
