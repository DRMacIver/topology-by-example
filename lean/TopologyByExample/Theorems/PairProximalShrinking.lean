/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProximalCovers
public import TopologyByExample.Theorems.Refinements
import all TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.LeafBundle023

/-!
# Shrinking arbitrary open covers of proximal spaces

For a single open set U, assign a closed subset of U to every finite
history. Every sequence converging into U must hit one of its assigned
sets. Otherwise an auxiliary play can alternate between a closed
neighbourhood of its limit and the complement of U.

For a cover, apply these assignments simultaneously along a locally
finite tree of small sets. At each stage take representatives missing
the assigned sets whenever possible. A point missed by all the resulting
partial shrinkings would give a convergent play missing every assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function UniformSpace

namespace TopologyByExample.ProximalSpace

universe u

variable {X : Type u}

private abbrev History (X : Type u) := Σ n : ℕ, Fin n → X

private def prev (v : History X) : History X :=
  match v with
  | ⟨0, _⟩ => ⟨0, Fin.elim0⟩
  | ⟨n + 1, t⟩ => ⟨n, t ∘ Fin.castSucc⟩

private def choices (A : Set X) (n : ℕ) : Set (History X) :=
  {v | v.1 ≤ n ∧ ∀ i, v.2 i ∈ A}

private theorem finite_choices {A : Set X} (ha : A.Finite) (n : ℕ) :
    (choices A n).Finite := by
  have := ha.fintype
  let I := Σ m : Fin (n + 1), Fin m.val → A
  let f (i : I) : History X := ⟨i.1.val, Subtype.val ∘ i.2⟩
  refine (finite_range f).subset ?_
  rintro ⟨m, v⟩ ⟨hm, hv⟩
  exact ⟨⟨⟨m, Nat.lt_succ_of_le hm⟩, fun i ↦ ⟨v i, hv i⟩⟩, rfl⟩

private def record (w : History X → X → X) : (n : ℕ) → (Fin n → X) → Set X
  | 0, _ => ∅
  | n + 1, t =>
    let A := record w n (t ∘ Fin.castSucc)
    let x := t (Fin.last n)
    insert x (A ∪ (fun v ↦ w v x) '' choices A n)

private theorem finite_record (w : History X → X → X) (n : ℕ) (t : Fin n → X) :
    (record w n t).Finite := by
  induction n with
  | zero => exact finite_empty
  | succ n ih =>
    have ha := ih (t ∘ Fin.castSucc)
    exact (ha.union ((finite_choices ha n).image _)).insert _

private theorem eventually_choices (w : History X → X → X) (s : ℕ → X) (v : History X)
    (h : ∀ i, v.2 i ∈ ⋃ n, record w n (past s n)) :
    ∀ᶠ n in atTop, v ∈ choices (record w n (past s n)) n := by
  have hm : Monotone (fun n ↦ record w n (past s n)) :=
    monotone_nat_of_le_succ fun _ _ hx ↦ Or.inr (Or.inl hx)
  have he (i) : ∀ᶠ n in atTop, v.2 i ∈ record w n (past s n) := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp (h i)
    exact (eventually_ge_atTop k).mono fun _ hn ↦ hm hn hk
  exact ((eventually_ge_atTop v.1).and (eventually_all.mpr he)).mono fun _ hn ↦ hn

variable [TopologicalSpace X]

private theorem detect [h : ProximalSpace X] (U : Set X) (ho : IsOpen U) :
    ∃ F : (n : ℕ) → (Fin n → X) → Set X,
      (∀ n t, IsClosed (F n t) ∧ F n t ⊆ U) ∧
      ∀ (s : ℕ → X) (p : X), Tendsto s atTop (𝓝 p) → p ∈ U →
        ∃ n, s n ∈ F n (past s n) := by
  classical
  obtain ⟨u, hu, D, hd, win⟩ := h.out
  subst_vars
  choose E he hsym hee using fun v : History X ↦ comp_symm_mem_uniformity_sets (hd v.1 v.2)
  choose B hb hop bs hbb using fun v ↦ comp_open_symm_mem_uniformity_sets
    (inter_mem (he v) (he (prev v)))
  let R (v : History X) := {x | ∀ y, (x, y) ∈ B v → y ∈ U}
  have hr (v : History X) : IsClosed (R v) := by
    have eq : R v = (⋃ y ∈ Uᶜ, {x | (x, y) ∈ B v})ᶜ := by
      ext x
      simp only [mem_compl_iff, compl_iUnion, mem_iInter, mem_ofPred_eq]
      exact ⟨fun h i hi hx ↦ hi (h i hx), fun h y hy ↦ by_contra fun hn ↦ h y hn hy⟩
    rw [eq]
    exact (isOpen_biUnion fun y _ ↦
      (hop v).preimage (continuous_id.prodMk continuous_const)).isClosed_compl
  have hw' (v : History X) (x : X) :
      ∃ y, x ∉ R v → (x, y) ∈ B v ∧ y ∉ U := by
    by_cases hx : x ∈ R v
    · exact ⟨x, fun hn ↦ (hn hx).elim⟩
    change ¬∀ y, (x, y) ∈ B v → y ∈ U at hx
    push Not at hx
    obtain ⟨y, hy⟩ := hx
    exact ⟨y, fun _ ↦ hy⟩
  choose w hw using hw'
  let F (n : ℕ) (t : Fin n → X) := ⋃ v ∈ choices (record w n t) n, R v
  have hf (n t) : IsClosed (F n t) ∧ F n t ⊆ U :=
    ⟨(finite_choices (finite_record w n t) n).isClosed_biUnion fun v _ ↦ hr v,
      iUnion₂_subset fun v _ x hx ↦ hx x (refl_mem_uniformity (hb v))⟩
  refine ⟨F, hf, fun s p hp hU ↦ ?_⟩
  by_contra! hn
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hU)
  let A := ⋃ n, record w n (past s n)
  let P (m : ℕ) := if m % 2 = 0 then K else Uᶜ
  let moves (m : ℕ) (t : Fin m → A) :=
    let v : History X := ⟨m, Subtype.val ∘ t⟩
    {y : A | y.val ∈ P m ∧ (p, y.val) ∈ E v ∩ E (prev v)}
  have step (m : ℕ) (t : Fin m → A) : (moves m t).Nonempty := by
    let v : History X := ⟨m, Subtype.val ∘ t⟩
    have hv := eventually_choices w s v (fun i ↦ (t i).property)
    have hnear : ∀ᶠ n in atTop, (p, s n) ∈ B v :=
      (hp.eventually (SetRel.ball_mem_nhds p (hb v))).mono fun _ h ↦ by
        have := bs v
        exact SetRel.symm _ h
    obtain ⟨n, hnv, hB, hK⟩ := (hv.and (hnear.and (hp.eventually hk))).exists
    by_cases hm : m % 2 = 0
    · have hs : s n ∈ A := mem_iUnion.mpr ⟨n + 1, Or.inl rfl⟩
      exact ⟨⟨s n, hs⟩, by simpa [P, hm] using hK,
        hbb v ⟨s n, hB, refl_mem_uniformity (hb v)⟩⟩
    have hy : w v (s n) ∈ A :=
      mem_iUnion.mpr ⟨n + 1, Or.inr (Or.inr ⟨v, hnv, rfl⟩)⟩
    obtain ⟨hyw, hyu⟩ := hw v (s n) (fun hR ↦ hn n (mem_iUnion₂.mpr ⟨v, hnv, hR⟩))
    exact ⟨⟨_, hy⟩, by simpa [P, hm] using hyu, hbb v ⟨s n, hB, hyw⟩⟩
  obtain ⟨a, ha⟩ := WSpace.play moves step
  let r := Subtype.val ∘ a
  have hl (m) : (r m, p) ∈ E ⟨m, past r m⟩ := by
    have := hsym ⟨m, past r m⟩
    exact SetRel.symm _ (ha m).2.1
  obtain ⟨q, hq⟩ := win r
    (fun m ↦ hee ⟨m, past r m⟩ ⟨p, hl m, (ha (m + 1)).2.2⟩) p
    (fun m ↦ hee ⟨m, past r m⟩ ⟨p, hl m, refl_mem_uniformity (he _)⟩)
  have hkq : q ∈ K := hkc.mem_of_tendsto
    (hq.comp (show StrictMono (fun m : ℕ ↦ 2 * m) from fun _ _ h ↦ by dsimp; omega).tendsto_atTop)
    (Eventually.of_forall fun m ↦ by simpa [P, r] using (ha (2 * m)).1)
  have hnq : q ∈ Uᶜ := ho.isClosed_compl.mem_of_tendsto
    (hq.comp (show StrictMono (fun m : ℕ ↦ 2 * m + 1) from
      fun _ _ h ↦ by dsimp; omega).tendsto_atTop)
    (Eventually.of_forall fun m ↦ by simpa [P, r] using (ha (2 * m + 1)).1)
  exact hnq (hku hkq)

private structure Level (X : Type u) [TopologicalSpace X] where
  I : Type u
  cells : I → Set X
  hist : I → ℕ → X
  closed : ∀ i, IsClosed (cells i)
  finite : LocallyFinite cells

private theorem partial_shrinkings [h : ProximalSpace X] {ι : Type u}
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (x₀ : X) :
    ∃ F : ℕ → ι → Set X, (∀ n i, IsClosed (F n i)) ∧
      (∀ n i, F n i ⊆ U i) ∧ ∀ x, ∃ n i, x ∈ F n i := by
  classical
  obtain ⟨u, hu, D, hd, win⟩ := h.out
  subst_vars
  choose R hr detect' using fun i ↦ detect (U i) (ho i)
  choose V hv hcov hf hs using fun n (t : Fin n → X) ↦ small_cover (hd n t)
  let cell (n : ℕ) (L : Level X) (p : L.I) (j : X) :=
    L.cells p ∩ closure (V n (past (L.hist p) n) j)
  let eligible (n : ℕ) (L : Level X) (p : L.I) (j : X) :=
    {x ∈ cell n L p j | ∀ i, x ∉ R i n (past (L.hist p) n)}
  have pick_exists (n : ℕ) (L : Level X) (p : L.I) (j : X) :
      ∃ x, (eligible n L p j).Nonempty → x ∈ eligible n L p j := by
    by_cases he : (eligible n L p j).Nonempty
    · exact ⟨he.some, fun _ ↦ he.some_mem⟩
    exact ⟨x₀, fun h ↦ (he h).elim⟩
  choose pick hpick using pick_exists
  let next (n : ℕ) (L : Level X) : Level X :=
    { I := Σ _ : L.I, X
      cells := fun p ↦ cell n L p.1 p.2
      hist := fun p ↦ update (L.hist p.1) n (pick n L p.1 p.2)
      closed := fun p ↦ (L.closed p.1).inter isClosed_closure
      finite := MonotoneCover.combine L.finite (fun p ↦
        (hf n (past (L.hist p) n)).closure) }
  let root : Level X :=
    ⟨PUnit, fun _ ↦ univ, fun _ _ ↦ x₀, fun _ ↦ isClosed_univ, locallyFinite_of_finite _⟩
  let L : ℕ → Level X := Nat.rec root next
  let F (n : ℕ) (i : ι) :=
    ⋃ p, (L n).cells p ∩ R i n (past ((L n).hist p) n)
  refine ⟨F, fun n i ↦ ?_, fun n i ↦ ?_, fun z ↦ ?_⟩
  · refine LocallyFinite.isClosed_iUnion ?_
      (fun p ↦ ((L n).closed p).inter (hr i n _).1)
    exact (L n).finite.subset fun _ ↦ inter_subset_left
  · exact iUnion_subset fun _ ↦ inter_subset_right.trans (hr i n _).2
  by_contra! hz
  choose j hj using fun n t ↦ iUnion_eq_univ_iff.mp (hcov n t) z
  let branch : ∀ n, (L n).I := Nat.rec (motive := fun n ↦ (L n).I)
    PUnit.unit (fun n p ↦ ⟨p, j n (past ((L n).hist p) n)⟩)
  let t (n : ℕ) := (L n).hist (branch n)
  let k (n : ℕ) := j n (past (t n) n)
  let s (n : ℕ) := pick n (L n) (branch n) (k n)
  have prefix_eq (n) : past (t n) n = past s n := by
    have aux (m) (i : ℕ) (hi : i < m) : t m i = s i := by
      induction m with
      | zero => omega
      | succ m ih =>
        change update (t m) m (s m) i = _
        by_cases he : i = m
        · rw [he, update_self]
        rw [update_of_ne he]
        exact ih (by omega)
    exact funext fun i ↦ aux n i.val i.isLt
  have hz' (n) : z ∈ (L n).cells (branch n) := by
    induction n with
    | zero => exact mem_univ _
    | succ n ih => exact ⟨ih, subset_closure (hj _ _)⟩
  have chosen (n) : s n ∈ eligible n (L n) (branch n) (k n) := by
    apply hpick
    refine ⟨z, hz' (n + 1), fun i hi ↦ hz n i ?_⟩
    exact mem_iUnion.mpr ⟨branch n, hz' n, hi⟩
  have legal (n) (y : X) (hy : y ∈ (L (n + 1)).cells (branch (n + 1))) :
      (s n, y) ∈ D n (past s n) := by
    rw [← prefix_eq n]
    exact hs n _ (k n) _ (chosen n).1.2 _ hy.2
  obtain ⟨p, hp⟩ := win s (fun n ↦ legal n _ (chosen (n + 1)).1.1) z
    (fun n ↦ legal n _ (hz' (n + 1)))
  obtain ⟨i, hi⟩ := hc p
  obtain ⟨n, hn⟩ := detect' i s p hp hi
  rw [← prefix_eq n] at hn
  exact (chosen n).2 i hn

/-- Every indexed open cover of a proximal space admits an open shrinking. -/
theorem shrink_indexed [ProximalSpace X] {ι : Type u}
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ U i) ∧
      ∀ x, ∃ i, x ∈ V i := by
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨isOpen_empty, by simp⟩, fun x ↦ isEmptyElim x⟩
  | inr he =>
    have := collectionwiseNormal (X := X)
    obtain ⟨F, hf, hs, h⟩ := partial_shrinkings U ho hc he.some
    exact MonotoneCover.shrink_countable U ho F hf hs h

/-- Proximal spaces are shrinking. -/
theorem shrinking [ProximalSpace X] : ShrinkingSpace X := by
  classical
  constructor
  intro U ho hc
  have h (x : X) : ∃ i : U, x ∈ i.val := by
    obtain ⟨i, hi, hx⟩ := Refinements.member hc x
    exact ⟨⟨i, hi⟩, hx⟩
  obtain ⟨V, hv, hV⟩ := shrink_indexed (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) h
  refine ⟨fun i ↦ if hi : i ∈ U then V ⟨i, hi⟩ else ∅, fun i hi ↦ ?_, fun x ↦ ?_⟩
  · simp only [dite_eq_left hi]
    exact hv ⟨i, hi⟩
  obtain ⟨i, hi⟩ := hV x
  exact ⟨i.val, i.property, by simp only [dite_eq_left i.property]; exact hi⟩

end TopologyByExample.ProximalSpace
