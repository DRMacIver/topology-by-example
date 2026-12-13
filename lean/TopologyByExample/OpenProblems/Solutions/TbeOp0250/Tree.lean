/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# Tree-like continua are hereditarily unicoherent

On a cover with tree nerve we can prescribe arbitrary differences of integer
labels across edges. A separation of the intersection of two subcontinua would
give a labeling constant on the links that meet one of them, and constant after
a shift on links meeting the other. The two parts of the separation demand
incompatible shifts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

namespace Nerve

variable {X : Type} {m : ℕ} {U : Fin m → Set X}

/-- Connectivity of the nerve as given by the tree-like cover condition. -/
def Paths (U : Fin m → Set X) : Prop :=
  ∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
    p 0 = a ∧ p (Fin.last l) = b ∧
    ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty

/-- Count each unordered edge once. -/
def edges (U : Fin m → Set X) :=
  {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}

theorem Paths.outside (hp : Paths U) (s : Set (Fin m))
    (hs : 0 < s.ncard) (hl : s.ncard < m) :
    ∃ a ∈ s, ∃ b ∉ s, (U a ∩ U b).Nonempty := by
  obtain ⟨i, hi⟩ := (ncard_pos (toFinite _)).mp hs
  obtain ⟨j, -, hj⟩ := exists_mem_notMem_of_ncard_lt_ncard
    (show s.ncard < (univ : Set (Fin m)).ncard by simpa using hl)
  obtain ⟨l, p, h₀, h₁, he⟩ := hp i j
  by_contra! hn
  have hall (r : Fin (l + 1)) : p r ∈ s := by
    induction r using Fin.induction with
    | zero => rwa [h₀]
    | succ r hr =>
      by_contra h
      exact (he r).ne_empty (hn _ hr _ h)
  exact hj (h₁ ▸ hall (Fin.last l))

/-- Constraints met by an edge in the growing subtree. -/
def Good (U : Fin m → Set X) (R : Fin m → Fin m → ℤ → ℤ → Prop)
    (s : Set (Fin m)) (w : Fin m → ℤ) (e : Fin m × Fin m) : Prop :=
  e ∈ edges U ∧ e.1 ∈ s ∧ e.2 ∈ s ∧ R e.1 e.2 (w e.1) (w e.2)

theorem label (R : Fin m → Fin m → ℤ → ℤ → Prop)
    (rev : ∀ i j a b, R i j a b → R j i b a)
    (step : ∀ i j, (U i ∩ U j).Nonempty → ∀ a, ∃ b, R i j a b)
    (hm : 0 < m) (hp : Paths U) (ht : (edges U).ncard = m - 1) :
    ∃ w : Fin m → ℤ, ∀ i j, i ≠ j → (U i ∩ U j).Nonempty → R i j (w i) (w j) := by
  have extend (k : ℕ) (hk : k < m) :
      ∃ (s : Set (Fin m)) (E : Set (Fin m × Fin m)) (w : Fin m → ℤ),
        s.ncard = k + 1 ∧ E.ncard = k ∧ ∀ e ∈ E, Good U R s w e := by
    induction k with
    | zero => exact ⟨{⟨0, hk⟩}, ∅, fun _ => 0, ncard_singleton _, ncard_empty _, by simp⟩
    | succ k ih =>
      obtain ⟨s, E, w, hs, hE, h⟩ := ih (by omega)
      obtain ⟨a, ha, b, hb, x, hxa, hxb⟩ := hp.outside s (by omega) (by omega)
      obtain ⟨t, hR⟩ := step a b ⟨x, hxa, hxb⟩ (w a)
      let v := update w b t
      have prev (i) (hi : i ∈ s) : v i = w i :=
        update_of_ne (show i ≠ b by rintro rfl; exact hb hi) _ _
      have hnew : v b = t := update_self _ _ _
      have good : R a b (v a) (v b) := by rwa [prev a ha, hnew]
      have add : ∃ e ∉ E, Good U R (insert b s) v e := by
        rcases lt_or_gt_of_ne (show a ≠ b by rintro rfl; exact hb ha) with hab | hab
        · exact ⟨(a,b), fun h' => hb (h _ h').2.2.1, ⟨hab, x, hxa, hxb⟩,
            mem_insert_of_mem _ ha, mem_insert _ _, good⟩
        · exact ⟨(b,a), fun h' => hb (h _ h').2.1, ⟨hab, x, hxb, hxa⟩,
            mem_insert _ _, mem_insert_of_mem _ ha, rev _ _ _ _ good⟩
      obtain ⟨e, hn, he⟩ := add
      refine ⟨insert b s, insert e E, v, ?_, ?_, ?_⟩
      · rw [ncard_insert_of_notMem hb, hs]
      · rw [ncard_insert_of_notMem hn, hE]
      · intro p h'
        rcases mem_insert_iff.mp h' with rfl | h'
        · exact he
        obtain ⟨hp', hi, hj, hap⟩ := h p h'
        refine ⟨hp', mem_insert_of_mem _ hi, mem_insert_of_mem _ hj, ?_⟩
        rwa [prev _ hi, prev _ hj]
  obtain ⟨s, E, w, -, hn, h⟩ := extend (m - 1) (by omega)
  have eq : E = edges U :=
    eq_of_subset_of_ncard_le (fun e he => (h e he).1) (ht.trans hn.symm).le
  subst E
  refine ⟨w, fun i j hij hx => ?_⟩
  rcases lt_or_gt_of_ne hij with hlt | hgt
  · exact (h (i,j) ⟨hlt, hx⟩).2.2.2
  · exact rev _ _ _ _ (h (j,i) ⟨hgt, inter_comm (U i) (U j) ▸ hx⟩).2.2.2

variable [TopologicalSpace X]

theorem constant (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    {A : Set X} (ha : IsConnected A) (w : Fin m → ℤ)
    (hw : ∀ i j, i ≠ j → (U i ∩ U j).Nonempty → (A ∩ U i).Nonempty →
      (A ∩ U j).Nonempty → w i = w j) {i j}
    (hi : (A ∩ U i).Nonempty) (hj : (A ∩ U j).Nonempty) : w i = w j := by
  by_contra h
  let V (p : Fin m → Prop) := ⋃ k, ⋃ (_ : p k), U k
  have op (p) : IsOpen (V p) := isOpen_iUnion fun k => isOpen_iUnion fun _ => ho k
  let p := fun k => w i = w k
  let q := fun k => ¬p k
  have cv : A ⊆ V p ∪ V q := by
    intro x _
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hc]; trivial)
    by_cases hk' : p k
    · exact Or.inl (mem_iUnion₂.mpr ⟨k, hk', hk⟩)
    · exact Or.inr (mem_iUnion₂.mpr ⟨k, hk', hk⟩)
  obtain ⟨x, hx, hv, hu⟩ := ha.2 _ _ (op p) (op q) cv
    (hi.mono (inter_subset_inter_right _ (subset_iUnion₂_of_subset i (show p i from rfl)
      (Subset.refl _)))) (hj.mono (inter_subset_inter_right _
        (subset_iUnion₂_of_subset j (show q j from h) (Subset.refl _))))
  obtain ⟨a, hp, hxa⟩ := mem_iUnion₂.mp hv
  obtain ⟨b, hq, hxb⟩ := mem_iUnion₂.mp hu
  exact hq (Eq.trans hp (hw a b (by rintro rfl; exact hq hp)
    ⟨x, hxa, hxb⟩ ⟨x, hx, hxa⟩ ⟨x, hx, hxb⟩))

end Nerve

theorem hereditary {X : Type} [TopologicalSpace X]
    (ht : Opit2Ch18To37.IsTreeLikeContinuum X) : IsHereditarilyUnicoherent X := by
  classical
  have : CompactSpace X := ht.1.1.2.1
  have : T2Space X := ht.1.1.2.2.2
  refine ⟨ht.1.1, fun A B hA hB => isPreconnected_closed_iff.mpr ?_⟩
  intro S T hS hT hc
  rintro ⟨x, hx, hxs⟩ ⟨y, hy, hyt⟩
  by_contra hn
  have cl : IsClosed (A ∩ B) := hA.1.isClosed.inter hB.1.isClosed
  have hd : Disjoint ((A ∩ B) ∩ S) ((A ∩ B) ∩ T) :=
    disjoint_left.mpr fun z hz hz' => hn ⟨z, hz.1, hz.2, hz'.2⟩
  obtain ⟨P, Q, hP, hQ, hp, hq, hd'⟩ := normal_separation (cl.inter hS) (cl.inter hT) hd
  let W : Fin 4 → Set X := ![Aᶜ, Bᶜ, P, Q]
  have op : ∀ i, IsOpen (W i) := by
    intro i
    fin_cases i
    · exact hA.1.isClosed.isOpen_compl
    · exact hB.1.isClosed.isOpen_compl
    · exact hP
    · exact hQ
  have cv : ⋃ i, W i = univ := by
    refine eq_univ_of_forall fun z => mem_iUnion.mpr ?_
    by_cases ha : z ∈ A
    · by_cases hb : z ∈ B
      · rcases hc ⟨ha, hb⟩ with hs | ht'
        · exact ⟨2, hp ⟨⟨ha, hb⟩, hs⟩⟩
        · exact ⟨3, hq ⟨⟨ha, hb⟩, ht'⟩⟩
      · exact ⟨1, hb⟩
    · exact ⟨0, ha⟩
  obtain ⟨m, U, hm, hr, hu, -, paths, tree⟩ := ht.2 _ W op cv
  let a := fun i => (A ∩ U i).Nonempty
  let b := fun i => (B ∩ U i).Nonempty
  have side (i) (ha : a i) (hb : b i) : U i ⊆ P ∨ U i ⊆ Q := by
    obtain ⟨j, hj⟩ := (hr i).2.2
    fin_cases j
    · obtain ⟨z, hz, hz'⟩ := ha
      exact ((show z ∈ Aᶜ from hj hz') hz).elim
    · obtain ⟨z, hz, hz'⟩ := hb
      exact ((show z ∈ Bᶜ from hj hz') hz).elim
    · exact Or.inl hj
    · exact Or.inr hj
  let c (i) : ℤ := if U i ⊆ P then 1 else 0
  have agree (i j) (h : (U i ∩ U j).Nonempty)
      (ha : a i) (ha' : a j) (hb : b i) (hb' : b j) : c i = c j := by
    obtain ⟨z, hi, hj⟩ := h
    have test (k) (hk : z ∈ U k) (ha : a k) (hb : b k) : U k ⊆ P ↔ z ∈ P := by
      refine ⟨fun he => he hk, fun hz => ?_⟩
      exact (side k ha hb).resolve_right (fun hq => disjoint_left.mp hd' hz (hq hk))
    simp only [c, test i hi ha hb, test j hj ha' hb']
  let R := fun i j (u v : ℤ) =>
    (a i → a j → u = v) ∧ (b i → b j → u + c i = v + c j)
  have step (i j) (h : (U i ∩ U j).Nonempty) (u : ℤ) : ∃ v, R i j u v := by
    by_cases h' : a i ∧ a j
    · exact ⟨u, fun _ _ => rfl, fun hi hj => congrArg (u + ·) (agree i j h h'.1 h'.2 hi hj)⟩
    exact ⟨u + c i - c j, fun hi hj => (h' ⟨hi, hj⟩).elim, fun _ _ => by omega⟩
  obtain ⟨w, hw⟩ := Nerve.label R
    (fun _ _ _ _ h => ⟨fun hi hj => (h.1 hj hi).symm, fun hi hj => (h.2 hj hi).symm⟩)
    step hm paths tree
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hu]; trivial)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (show y ∈ ⋃ i, U i by rw [hu]; trivial)
  have wa := Nerve.constant (fun i => (hr i).1) hu hA.2 w
    (fun i j ne h => (hw i j ne h).1) (i := i) (j := j) ⟨x, hx.1, hi⟩ ⟨y, hy.1, hj⟩
  have wb := Nerve.constant (fun i => (hr i).1) hu hB.2 (fun k => w k + c k)
    (fun i j ne h => (hw i j ne h).2) (i := i) (j := j) ⟨x, hx.2, hi⟩ ⟨y, hy.2, hj⟩
  have px : U i ⊆ P := (side i ⟨x, hx.1, hi⟩ ⟨x, hx.2, hi⟩).resolve_right
    (fun h => disjoint_left.mp hd' (hp ⟨hx, hxs⟩) (h hi))
  have ny : ¬ U j ⊆ P := fun h => disjoint_left.mp hd' (h hj) (hq ⟨hy, hyt⟩)
  simp [c, px, ny, wa] at wb

end TopologyByExample.OpenProblems.Solutions.TbeOp0250
