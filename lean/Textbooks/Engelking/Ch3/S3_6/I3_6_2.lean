import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_9
import Engelking.Ch3.S3_5.I3_5_5
import Engelking.Ch3.S3_6.I3_6_1

open Set Topology

namespace Engelking

universe u

/-- A closed set and a disjoint closed set in a compact Hausdorff space are separated by a continuous
`[0, 1]`-valued function (Urysohn's lemma, using normality from 3.1.9). -/
private theorem exists_unitInterval_separating {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    [CompactSpace Y] {s t : Set Y} (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
    ∃ g : Y → unitInterval, Continuous g ∧ (∀ y ∈ s, g y = 0) ∧ ∀ y ∈ t, g y = 1 := by
  have : NormalSpace Y := inferInstance
  obtain ⟨f, hs0, ht1, hf⟩ := exists_continuous_zero_one_of_isClosed hs ht hd
  refine ⟨fun y => ⟨f y, hf y⟩, f.continuous.subtype_mk _, fun y hy => Subtype.ext ?_,
    fun y hy => Subtype.ext ?_⟩
  · simpa using hs0 hy
  · simpa using ht1 hy

/-- If the closures in a compactification `K` of two sets are disjoint, the two sets are completely
separated in `X`: pull back a Urysohn function on the compact Hausdorff space `K.Y` along `K.c`. -/
private theorem completelySeparated_of_disjoint_closure {X : Type u} [TopologicalSpace X]
    (K : Compactification X) (A B : Set X)
    (h : closure (K.c '' A) ∩ closure (K.c '' B) = ∅) : CompletelySeparated A B := by
  have hd : Disjoint (closure (K.c '' A)) (closure (K.c '' B)) := Set.disjoint_iff_inter_eq_empty.2 h
  obtain ⟨g, hg, hg0, hg1⟩ := exists_unitInterval_separating isClosed_closure isClosed_closure hd
  refine ⟨fun x => g (K.c x), ⟨hg.comp K.isEmbedding.continuous, ?_, ?_⟩⟩
  · intro x hx
    exact hg0 _ (subset_closure ⟨x, hx, rfl⟩)
  · intro x hx
    exact hg1 _ (subset_closure ⟨x, hx, rfl⟩)

/-- Engelking 3.6.2. Completely separated subsets of a Tychonoff space $X$ have disjoint closures in the
Čech–Stone compactification. Here `betaCompactification X hX` is `βX`, and the closures are taken in `βX`
of the images of the two sets under the embedding `c`. -/
theorem beta_closure_disjoint_of_completelySeparated {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (A B : Set X) (hAB : CompletelySeparated A B) :
    closure ((betaCompactification X hX).c '' A) ∩
      closure ((betaCompactification X hX).c '' B) = ∅ := by
  obtain ⟨f, hfc, hf0, hf1⟩ := hAB
  -- Extend `f`, viewed as a map into the compact space `ULift I`, over `βX` (Theorem 3.6.1).
  obtain ⟨F, hF, hFc⟩ := exists_continuous_extension_betaCompactification hX
    (Z := ULift.{u} unitInterval) (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)
    (fun x => ULift.up (f x)) (Homeomorph.ulift.symm.continuous.comp hfc)
  have hG : Continuous (fun y => (F y).down) := Homeomorph.ulift.continuous.comp hF
  have hGc : ∀ x : X, (F ((betaCompactification X hX).c x)).down = f x := by
    intro x
    rw [hFc x]
  -- `F⁻¹(0)` is closed and contains the closure of the image of `A`; similarly for `B` and `1`.
  have hA : closure ((betaCompactification X hX).c '' A) ⊆ (fun y => (F y).down) ⁻¹' {0} := by
    apply closure_minimal _ (isClosed_singleton.preimage hG)
    rintro _ ⟨a, ha, rfl⟩
    show (F ((betaCompactification X hX).c a)).down = 0
    rw [hGc a]
    exact hf0 a ha
  have hB : closure ((betaCompactification X hX).c '' B) ⊆ (fun y => (F y).down) ⁻¹' {1} := by
    apply closure_minimal _ (isClosed_singleton.preimage hG)
    rintro _ ⟨b, hb, rfl⟩
    show (F ((betaCompactification X hX).c b)).down = 1
    rw [hGc b]
    exact hf1 b hb
  rw [Set.eq_empty_iff_forall_notMem]
  rintro y ⟨h1, h2⟩
  have e0 : (F y).down = 0 := hA h1
  have e1 : (F y).down = 1 := hB h2
  exact zero_ne_one (e0.symm.trans e1)

/-- Engelking 3.6.2 (second part). Let `K` be a compactification of a Tychonoff space `X` such that every
pair of completely separated subsets of `X` has disjoint closures in `K`. Then `K` is equivalent to the
Čech–Stone compactification `βX`. -/
theorem compactificationEquiv_beta_of_completelySeparated_closure_disjoint {X : Type u}
    [TopologicalSpace X] (hX : IsTychonoff X) (K : Compactification X)
    (hK : ∀ A B : Set X, CompletelySeparated A B →
      closure (K.c '' A) ∩ closure (K.c '' B) = ∅) :
    CompactificationEquiv K (betaCompactification X hX) := by
  refine (compactificationEquiv_iff_disjoint_closure_images K (betaCompactification X hX)).2 ?_
  intro A B _ _
  constructor
  · intro hKd
    exact beta_closure_disjoint_of_completelySeparated hX A B
      (completelySeparated_of_disjoint_closure K A B hKd)
  · intro hβd
    exact hK A B (completelySeparated_of_disjoint_closure (betaCompactification X hX) A B hβd)

end Engelking
