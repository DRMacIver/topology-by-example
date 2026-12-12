/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Covers
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Coloring the intersection graphs of a cofinal sequence of covers

Fix a sequence of finite open covers such that every open cover is refined by
some term. Retain only the finite intersection graph of each term and the
containments of individual members between terms.

Choose a sequence of terms, allowing repetitions. Label each member of each
chosen term. One succeeds if there is a single finite graph in the original
sequence whose vertices can be assigned containing members of the chosen terms,
subject to a rule for each edge. When the two assigned members belong to the
same row, they must have the same label.

Testing all binary labelings detects weak infinite-dimensionality. Testing the
injective labelings detects property C. Both tests use the same graph data.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X] {ι : ℕ → Type}

variable {m : ℕ → ℕ} {B : ∀ k, Fin (m k) → Set X}

/-- A sequence of open covers cofinal under refinement. -/
def Cofinal (B : ∀ k, Fin (m k) → Set X) : Prop :=
  Covers B ∧ ∀ W : Set (Set X), (∀ w ∈ W, IsOpen w) → ⋃₀ W = univ →
    ∃ k, ∀ i, ∃ w ∈ W, B k i ⊆ w

/-- A sequence of finite covers by balls of radii tending to zero suffices. -/
theorem exists_cofinal (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] : ∃ (m : ℕ → ℕ) (B : ∀ k, Fin (m k) → Set X), Cofinal B := by
  let := TopologicalSpace.metrizableSpaceMetric X
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have aux (n : ℕ) : ∃ (m : ℕ) (c : Fin m → X), ∀ x, ∃ i, x ∈ Metric.ball (c i) (r n) := by
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : X ↦ Metric.ball x (r n))
      (fun _ ↦ Metric.isOpen_ball) (fun x _ ↦ mem_iUnion.mpr
        ⟨x, Metric.mem_ball_self (by unfold r; positivity)⟩)
    refine ⟨s.card, fun i ↦ (s.equivFin.symm i).val, fun x ↦ ?_⟩
    obtain ⟨c, hc, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨s.equivFin ⟨c, hc⟩, by simpa using hx⟩
  choose m c hc using aux
  refine ⟨m, fun n i ↦ Metric.ball (c n i) (r n),
    fun n ↦ ⟨fun _ ↦ Metric.isOpen_ball, hc n⟩, ?_⟩
  intro W ho hcov
  obtain ⟨δ, hδ, hl⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun w : W ↦ ho _ w.property) (by simpa [sUnion_eq_iUnion] using hcov.ge)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n, fun i ↦ ?_⟩
  obtain ⟨w, hw⟩ := hl (c n i) (mem_univ _)
  exact ⟨w.val, w.property, (Metric.ball_subset_ball hn.le).trans hw⟩

/-- Discrete data of the cover sequence, with loops allowed. -/
structure Diagram (m : ℕ → ℕ) where
  /-- Intersection within one row. -/
  meet : ∀ k, Fin (m k) → Fin (m k) → Prop
  /-- Inclusion from one row to another. -/
  inside : ∀ k l, Fin (m k) → Fin (m l) → Prop

/-- Record the graphs and containments of a sequence of set families. -/
def diagram (B : ∀ k, Fin (m k) → Set X) : Diagram m where
  meet k i j := (B k i ∩ B k j).Nonempty
  inside k l i j := B k i ⊆ B l j

/-- Assign each vertex of one graph to a containing target.
On edges assigned to the same row the labels must agree. -/
def Diagram.Fits (D : Diagram m) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Fin (m (d n)) → L) : Prop :=
  ∃ (k : ℕ) (f : Fin (m k) → Σ n, Fin (m (d n))),
    (∀ i, D.inside k (d (f i).1) i (f i).2) ∧
    ∀ i j, D.meet k i j → (f i).1 = (f j).1 →
      label (f i).1 (f i).2 = label (f j).1 (f j).2

/-- Each chosen row is split into two groups. -/
def Diagram.Binary (D : Diagram m) : Prop :=
  ∀ (d : ℕ → ℕ) (label : ∀ n, Fin (m (d n)) → Bool), D.Fits d label

/-- Each member of each chosen row has its own label in that row. -/
def Diagram.Full (D : Diagram m) : Prop :=
  ∀ d : ℕ → ℕ, D.Fits d (fun _ i ↦ i.val)

private theorem fits_of_selects (hb : Cofinal B) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Fin (m (d n)) → L)
    (h : Selects (fun n l ↦ ⋃ i, ⋃ _ : label n i = l, B (d n) i)) :
    (diagram B).Fits d label := by
  obtain ⟨V, N, hv, hd, hc⟩ := h
  let W (p : Σ n, Fin (m (d n))) := B (d p.1) p.2 ∩ V p.1 (label p.1 p.2)
  have hopen : ∀ w ∈ range W, IsOpen w := by
    rintro _ ⟨p, rfl⟩
    exact ((hb.1 _).1 _).inter (hv _ _).1
  have hcov : ⋃₀ range W = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, _, l, hxl⟩ := hc x
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp ((hv n l).2 hxl)
    exact mem_sUnion.mpr ⟨_, mem_range_self (f := W) ⟨n, i⟩, hi, hxl⟩
  obtain ⟨k, hk⟩ := hb.2 _ hopen hcov
  have aux (i : Fin (m k)) : ∃ p, B k i ⊆ W p := by
    obtain ⟨_, ⟨p, rfl⟩, hp⟩ := hk i
    exact ⟨p, hp⟩
  choose f hf using aux
  refine ⟨k, f, fun i ↦ (hf i).trans inter_subset_left, ?_⟩
  rintro i j ⟨x, hxi, hxj⟩ hij
  have hi := (hf i hxi).2
  have hj := (hf j hxj).2
  by_contra hn
  exact Set.disjoint_left.mp (hd (f i).1 hn) hi
    (show x ∈ V (f i).1 (label (f j).1 (f j).2) by rw [hij]; exact hj)

private theorem grouped_covers (hb : Cofinal B) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Fin (m (d n)) → L) :
    Covers (fun n l ↦ ⋃ i, ⋃ _ : label n i = l, B (d n) i) := by
  refine fun n ↦ ⟨fun _ ↦ isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (hb.1 _).1 i, ?_⟩
  intro x
  obtain ⟨i, hi⟩ := (hb.1 (d n)).2 x
  exact ⟨label n i, mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩

private theorem cofinal_refines (hb : Cofinal B) {U : ∀ n, ι n → Set X} (hu : Covers U) :
    ∃ (d : ℕ → ℕ) (g : ∀ n, Fin (m (d n)) → ι n), ∀ n i, B (d n) i ⊆ U n (g n i) := by
  have aux (n : ℕ) : ∃ k, ∀ i, ∃ j, B k i ⊆ U n j := by
    obtain ⟨k, hk⟩ := hb.2 (range (U n))
      (by rintro _ ⟨j, rfl⟩; exact (hu n).1 j) (by
        refine eq_univ_of_forall fun x ↦ ?_
        obtain ⟨i, hi⟩ := (hu n).2 x
        exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩)
    refine ⟨k, fun i ↦ ?_⟩
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hk i
    exact ⟨j, hj⟩
  choose d g hg using aux
  exact ⟨d, g, hg⟩

private theorem selects_of_fits {L : Type} (hb : Cofinal B) {U : ∀ n, ι n → Set X}
    (d : ℕ → ℕ) (g : ∀ n, Fin (m (d n)) → ι n) (hg : ∀ n i, B (d n) i ⊆ U n (g n i))
    (label : ∀ n, Fin (m (d n)) → L)
    (hlabel : ∀ n i j, label n i = label n j → g n i = g n j)
    (h : (diagram B).Fits d label) : Selects U := by
  obtain ⟨k, f, hf, hadj⟩ := h
  let code (i : Fin (m k)) : Σ n, ι n := ⟨(f i).1, g (f i).1 (f i).2⟩
  let V (n : ℕ) (a : ι n) := ⋃ i, ⋃ _ : code i = ⟨n, a⟩, B k i
  have agree (i j : Fin (m k)) (hij : (B k i ∩ B k j).Nonempty)
      (he : (f i).1 = (f j).1) : code i = code j := by
    have hl := hadj i j hij he
    unfold code
    cases hi : f i with
    | mk ni ai =>
      cases hj : f j with
      | mk nj aj =>
        rw [hi, hj] at he hl
        change ni = nj at he
        subst nj
        exact congrArg (Sigma.mk ni) (hlabel ni ai aj hl)
  obtain ⟨b, hbound⟩ := (finite_range (fun i ↦ (f i).1)).bddAbove
  refine ⟨V, b + 1, fun n a ↦ ⟨isOpen_iUnion fun i ↦
    isOpen_iUnion fun _ ↦ (hb.1 k).1 i, ?_⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, he, hxi⟩ := mem_iUnion₂.mp hx
    have hci : x ∈ U (code i).1 (code i).2 := hg _ _ (hf i hxi)
    rw [he] at hci
    exact hci
  · intro n a b hab
    apply Set.disjoint_left.mpr
    intro x hxa hxb
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxa
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hxb
    have he : (code i).1 = (code j).1 := by rw [hi, hj]
    have hc := hi.symm.trans ((agree i j ⟨x, hxi, hxj⟩ he).trans hj)
    exact hab (eq_of_heq (Sigma.mk.inj hc).2)
  · intro x
    obtain ⟨i, hi⟩ := (hb.1 k).2 x
    exact ⟨(f i).1, Nat.lt_succ_of_le (hbound (mem_range_self i)), (code i).2,
      mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩

/-- Binary labeling of cofinal covers suffices to test weak infinite-dimensionality. -/
theorem weak_iff_binary [CompactSpace X] [NormalSpace X] (hb : Cofinal B) :
    IsWeaklyInfiniteDimensional X ↔ (diagram B).Binary := by
  rw [weak_iff_binaryTest]
  constructor
  · exact fun h d label ↦ fits_of_selects hb d label (h _ (grouped_covers hb d label))
  · intro h U hu
    obtain ⟨d, g, hg⟩ := cofinal_refines hb hu
    exact selects_of_fits hb d g hg g (fun _ _ _ e ↦ e) (h d g)

/-- Testing the ungrouped sequence of covers suffices for property C. -/
theorem propertyC_iff_full [CompactSpace X] (hb : Cofinal B) :
    IsCSpace X ↔ (diagram B).Full := by
  constructor
  · intro h d
    exact fits_of_selects hb d (fun _ i ↦ i.val)
      (selects_of_propertyC h (grouped_covers hb d _))
  · intro h
    apply propertyC_iff_finiteTest.mpr
    intro t U hu
    obtain ⟨d, g, hg⟩ := cofinal_refines hb hu
    exact selects_of_fits hb d g hg (fun _ i ↦ i.val)
      (fun n _ _ e ↦ congrArg (g n) (Fin.ext e)) (h d)

/-- Passing a labeling test transfers across a change of graphs if the new row
projects to an old row, preserving edges and the allowed targets. -/
theorem Diagram.Fits.transfer {D E : Diagram m} {L : Type} {d : ℕ → ℕ}
    {label : ∀ n, Fin (m (d n)) → L} (h : D.Fits d label)
    (tr : ∀ k, ∃ (l : ℕ) (p : Fin (m l) → Fin (m k)),
      (∀ i j, E.meet l i j → D.meet k (p i) (p j)) ∧
      ∀ i n j, D.inside k n (p i) j → E.inside l n i j) :
    E.Fits d label := by
  obtain ⟨k, f, hf, hadj⟩ := h
  obtain ⟨l, p, hp, hsub⟩ := tr k
  exact ⟨l, f ∘ p, fun i ↦ hsub i _ _ (hf (p i)),
    fun i j hij ↦ hadj (p i) (p j) (hp i j hij)⟩

end TopologyByExample.OpenProblems.CoverTests
