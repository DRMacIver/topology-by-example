/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BookHulls
public import TopologyByExample.OpenProblems.Resolved.TriodBooks
import TopologyByExample.OpenProblems.Resolved.LineProducts
import Mathlib.Tactic

/-!
# The pairs which contain the vertex of a fan

Let `Z` be an arcwise connected compact metrizable space. Let `core₂ Z ⊆ F₂(Z)` be the closure of
the set of centres of two-dimensional books, and let `core₃ Z ⊆ F₃(Z)` be the closure of the set of
the centres of two-dimensional books in the closure of the set of centres of three-dimensional
books. These sets contain all sets `{r, y}`, where `r` is the vertex of a simple triod
(`pair_mem_core₂`, `pair_mem_core₃`). If `Z` contains no simple closed curve and `v` is the only
vertex of a simple triod, then all elements of these sets are of the form `{v, x}`
(`core₂_subset`, `core₃_subset`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {F F' Z : Type} [TopologicalSpace F] [TopologicalSpace F'] [TopologicalSpace Z] {m n : ℕ}

/-- The set `{r, y}`. -/
@[expose] public def pair [T1Space Z] (n : ℕ) (r y : Z) : SymmetricProductSpace Z (n + 2) :=
  ofSet {r, y} (toFinite _) (insert_nonempty _ _)
    ((ncard_insert_le _ _).trans (by rw [ncard_singleton]; omega))

theorem pts_pair [T1Space Z] (r y : Z) : pts (pair n r y) = {r, y} := rfl

public theorem continuous_pair [T1Space Z] (r : Z) : Continuous (pair n r) := by
  refine continuous_of (fun U hU ↦ ?_) fun U hU ↦ ?_
  · by_cases hr : r ∈ U
    · convert hU using 1
      ext y
      simp [pts_pair, insert_subset_iff, hr]
    · convert isOpen_empty using 1
      ext y
      simp [pts_pair, insert_subset_iff, hr]
  · by_cases hr : r ∈ U
    · convert isOpen_univ using 1
      ext y
      simp only [mem_ofPred_eq, mem_univ, iff_true]
      exact ⟨r, Or.inl rfl, hr⟩
    · convert hU using 1
      ext y
      constructor
      · rintro ⟨z, rfl | hz, hzU⟩
        · exact (hr hzU).elim
        · exact (mem_singleton_iff.1 hz) ▸ hzU
      · exact fun hy ↦ ⟨y, Or.inr rfl, hy⟩

public theorem pair_injective [T1Space Z] (r : Z) : Function.Injective (pair n r) := by
  intro x y h
  have h1 : ({r, x} : Set Z) = {r, y} := congrArg pts h
  have hx : x ∈ ({r, y} : Set Z) := h1 ▸ Or.inr rfl
  have hy : y ∈ ({r, x} : Set Z) := h1 ▸ Or.inr rfl
  rcases hx with hx | hx
  · rcases hy with hy | hy
    · rw [hx, hy]
    · exact (mem_singleton_iff.1 hy).symm
  · exact hx

/-- The closure of the set of centres of two-dimensional books in the second symmetric product. -/
@[expose] public def core₂ (Z : Type) [TopologicalSpace Z] : Set (SymmetricProductSpace Z 2) :=
  closure {p | IsBookCenter 1 univ p}

/-- The closure of the set of centres of three-dimensional books in the third symmetric product. -/
@[expose] public def wall₃ (Z : Type) [TopologicalSpace Z] : Set (SymmetricProductSpace Z 3) :=
  closure {p | IsBookCenter 2 univ p}

/-- The closure of the set of centres of two-dimensional books in `wall₃ Z`. -/
@[expose] public def core₃ (Z : Type) [TopologicalSpace Z] : Set (SymmetricProductSpace Z 3) :=
  closure {p | IsBookCenter 1 (wall₃ Z) p}

/-- Homeomorphisms preserve the set of centres of books. -/
public theorem image_centers (e : F ≃ₜ F') (W : Set F) :
    e '' {p | IsBookCenter m W p} = {p | IsBookCenter m (e '' W) p} := by
  refine Subset.antisymm ?_ fun q hq ↦ ?_
  · rintro _ ⟨p, hp, rfl⟩
    exact IsBookCenter.map hp e.continuous.continuousOn e.injective.injOn
  · have hq' : IsBookCenter m (e '' W) q := hq
    have h1 : IsBookCenter m (e.symm '' (e '' W)) (e.symm q) :=
      IsBookCenter.map hq' e.symm.continuous.continuousOn e.symm.injective.injOn
    rw [← image_comp, e.symm_comp_self, image_id] at h1
    exact ⟨_, h1, e.apply_symm_apply q⟩

section Lower

variable [T2Space Z] [Nontrivial Z] [PathConnectedSpace Z]

/-- A closed set which contains the values of a continuous map at all inner points of arcs outside
a finite set contains all values. -/
theorem mem_of_inner {f : Z → F} (hf : Continuous f) {C : Set F} (hC : IsClosed C) {s : Set Z}
    (hs : s.Finite) (h : ∀ y, IsInner y → y ∉ s → f y ∈ C) (y : Z) : f y ∈ C := by
  by_contra hy
  obtain ⟨x, hx, hxi, hxs⟩ := exists_inner (hC.isOpen_compl.preimage hf) ⟨y, hy⟩ hs
  exact hx (h x hxi hxs)

public theorem pair_mem_core₂ {r : Z} (hr : IsVertex r) (y : Z) : pair 0 r y ∈ core₂ Z := by
  refine mem_of_inner (F := SymmetricProductSpace Z 2) (C := core₂ Z) (continuous_pair r)
    isClosed_closure (finite_singleton r)
    (fun y hy hyr ↦ subset_closure ?_) y
  have h1 := isBookCenter_tuple (m := 1) hr (x := fun _ ↦ y) (fun _ ↦ hy)
    (fun i j _ ↦ Subsingleton.elim i j) fun _ ↦ hyr
  have h3 : pair 0 r y = tuple (Fin.cons r fun _ ↦ y : Fin 2 → Z) :=
    pts_injective (by rw [pts_pair, pts_tuple, Fin.range_cons, range_const])
  rw [mem_ofPred_eq, h3]
  exact h1

/-- The set `{r, u, y}`. -/
theorem triple_mem_wall₃ {r : Z} (hr : IsVertex r) (u y : Z) :
    tuple (![r, u, y] : Fin 3 → Z) ∈ wall₃ Z := by
  have h1 : ∀ u, IsInner u → u ∉ ({r} : Set Z) → ∀ y, tuple (![r, u, y] : Fin 3 → Z) ∈ wall₃ Z := by
    intro u hu hur y
    refine mem_of_inner (f := fun y ↦ tuple (![r, u, y] : Fin 3 → Z))
      (continuous_tuple.comp (by fun_prop)) isClosed_closure (toFinite {r, u})
      (fun y hy hyr ↦ subset_closure ?_) y
    refine isBookCenter_tuple (m := 2) hr (x := ![u, y]) (fun j ↦ ?_) ?_ fun j ↦ ?_
    · fin_cases j
      · exact hu
      · exact hy
    · intro i j hij
      fin_cases i <;> fin_cases j
      · rfl
      · exact (hyr (Or.inr hij.symm)).elim
      · exact (hyr (Or.inr hij)).elim
      · rfl
    · fin_cases j
      · exact hur
      · exact fun h ↦ hyr (Or.inl h)
  exact mem_of_inner (f := fun u ↦ tuple (![r, u, y] : Fin 3 → Z))
    (continuous_tuple.comp (by fun_prop)) isClosed_closure (finite_singleton r)
    (fun u hu hur ↦ h1 u hu hur y) u

/-- Adding a point to a finite set. -/
def addPoint (r : Z) (B : SymmetricProductSpace Z n) : SymmetricProductSpace Z (n + 1) :=
  ofSet (insert r (pts B)) ((pts_finite B).insert r) (insert_nonempty _ _)
    ((ncard_insert_le _ _).trans (Nat.add_le_add_right (pts_ncard B) 1))

omit [Nontrivial Z] [PathConnectedSpace Z] in
theorem continuous_addPoint (r : Z) : Continuous (addPoint (n := n) r) := by
  refine continuous_of (fun U hU ↦ ?_) fun U hU ↦ ?_
  · by_cases hr : r ∈ U
    · convert isOpen_subset (n := n) hU using 1
      ext B
      change insert r (pts B) ⊆ U ↔ pts B ⊆ U
      rw [insert_subset_iff, and_iff_right hr]
    · convert isOpen_empty using 1
      ext B
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
      exact fun h ↦ hr (h (mem_insert _ _))
  · by_cases hr : r ∈ U
    · convert isOpen_univ using 1
      ext y
      simp only [mem_ofPred_eq, mem_univ, iff_true]
      exact ⟨r, Or.inl rfl, hr⟩
    · convert isOpen_meets (n := n) hU using 1
      ext B
      constructor
      · rintro ⟨z, rfl | hz, hzU⟩
        · exact (hr hzU).elim
        · exact ⟨z, hz, hzU⟩
      · exact fun ⟨z, hz, hzU⟩ ↦ ⟨z, Or.inr hz, hzU⟩

public theorem pair_mem_core₃ {r : Z} (hr : IsVertex r) (y : Z) : pair 1 r y ∈ core₃ Z := by
  refine mem_of_inner (F := SymmetricProductSpace Z 3) (C := core₃ Z) (continuous_pair r)
    isClosed_closure (finite_singleton r)
    (fun y hy hyr ↦ subset_closure ?_) y
  have hry : r ≠ y := fun h ↦ hyr h.symm
  obtain ⟨O, U, hO, hU, hrO, hyU, hOU⟩ := t2_separation hry
  let N : Set (SymmetricProductSpace Z 2) :=
    {B | pts B ⊆ O ∪ U} ∩ ({B | (pts B ∩ O).Nonempty} ∩ {B | (pts B ∩ U).Nonempty})
  have hN : IsOpen N := (isOpen_subset (hO.union hU)).inter ((isOpen_meets hO).inter
    (isOpen_meets hU))
  have hNm : ∀ B ∈ N, ∃ a ∈ O, ∃ b ∈ U, pts B = {a, b} := by
    rintro B ⟨-, ⟨a, haB, haO⟩, b, hbB, hbU⟩
    refine ⟨a, haO, b, hbU, (eq_of_subset_of_ncard_le (insert_subset haB
      (singleton_subset_iff.2 hbB)) ?_ (pts_finite B)).symm⟩
    rw [ncard_pair fun h : a = b ↦ disjoint_left.1 hOU haO (h ▸ hbU)]
    exact pts_ncard B
  have h1 := (isBookCenter_tuple (m := 1) hr (x := fun _ ↦ y) (fun _ ↦ hy)
    (fun i j _ ↦ Subsingleton.elim i j) fun _ ↦ hyr).inter_nhds (hN.mem_nhds ⟨?_, ?_, ?_⟩)
  · rw [univ_inter] at h1
    have h2 := (h1.map (continuous_addPoint r).continuousOn fun B hB B' hB' h ↦ ?_).mono
      (W' := wall₃ Z) ?_
    · have h3 : pair 1 r y = addPoint r (tuple (Fin.cons r fun _ ↦ y : Fin 2 → Z)) := by
        refine pts_injective ?_
        change ({r, y} : Set Z) = insert r (range _)
        rw [Fin.range_cons, range_const, insert_eq_of_mem (mem_insert _ _)]
      rw [mem_ofPred_eq, h3]
      exact h2
    · obtain ⟨a, ha, b, hb, hab⟩ := hNm B hB
      obtain ⟨a', ha', b', hb', hab'⟩ := hNm B' hB'
      have h3 : ({r, a, b} : Set Z) = {r, a', b'} := by
        rw [← hab, ← hab']
        exact congrArg pts h
      have hO' : ∀ {p q : Z}, p ∈ O → q ∈ U → p ≠ q := fun hp hq h ↦
        disjoint_left.1 hOU hp (h ▸ hq)
      have hb1 : b = b' := by
        have h4 : b ∈ ({r, a', b'} : Set Z) := h3 ▸ Or.inr (Or.inr rfl)
        rcases h4 with h4 | h4 | h4
        · exact (hO' hrO hb h4.symm).elim
        · exact (hO' ha' hb h4.symm).elim
        · exact h4
      subst hb1
      have h4 : a ∈ ({r, a', b} : Set Z) := h3 ▸ Or.inr (Or.inl rfl)
      have h5 : a' ∈ ({r, a, b} : Set Z) := h3 ▸ Or.inr (Or.inl rfl)
      refine pts_injective ?_
      rw [hab, hab']
      rcases h4 with h4 | h4 | h4
      · rcases h5 with h5 | h5 | h5
        · rw [h4, h5]
        · rw [h5]
        · exact (hO' ha' hb h5).elim
      · rw [h4]
      · exact (hO' ha hb h4).elim
    · rintro _ ⟨B, hB, rfl⟩
      obtain ⟨a, -, b, -, hab⟩ := hNm B hB
      convert triple_mem_wall₃ hr a b using 1
      refine pts_injective ?_
      change insert r (pts B) = range _
      rw [hab]
      simp only [Matrix.range_cons, Matrix.range_empty, union_empty, singleton_union]
  · rintro _ ⟨k, rfl⟩
    fin_cases k
    · exact Or.inl hrO
    · exact Or.inr hyU
  · exact ⟨r, ⟨0, rfl⟩, hrO⟩
  · exact ⟨y, ⟨1, rfl⟩, hyU⟩

end Lower

section Upper

variable [CompactSpace Z] [MetrizableSpace Z] [PathConnectedSpace Z]

omit [CompactSpace Z] [PathConnectedSpace Z] in
theorem isClosed_mem {r : Z} : IsClosed {B : SymmetricProductSpace Z n | r ∈ pts B} := by
  convert (isOpen_subset (n := n) (isOpen_compl_singleton (x := r))).isClosed_compl using 1
  ext B
  simp only [mem_compl_iff, mem_ofPred_eq, subset_compl_singleton_iff, not_not]

omit [PathConnectedSpace Z] in
theorem isClosed_range_pair (v : Z) : IsClosed (range (pair n v)) :=
  (isCompact_range (continuous_pair v)).isClosed

public theorem core₂_subset (hZ : NoSimpleClosedCurve Z) {v : Z}
    (hv : ∀ x : Z, IsVertex x → x = v) :
    core₂ Z ⊆ range (pair 0 v) := by
  refine closure_minimal (fun A hA ↦ ?_) (isClosed_range_pair v)
  have hvA : v ∈ pts A := by
    by_contra h
    exact not_isBookCenter_symmetricProduct lineEmbeds_one hZ
      (fun a ha hav ↦ h (hv a hav ▸ ha)) hA
  by_cases h : pts A ⊆ {v}
  · exact ⟨v, pts_injective (by
      rw [pts_pair, insert_eq_of_mem (mem_singleton v)]
      exact (h.antisymm (singleton_subset_iff.2 hvA)).symm)⟩
  · obtain ⟨x, hx, hxv⟩ := not_subset.1 h
    refine ⟨x, pts_injective (eq_of_subset_of_ncard_le (insert_subset hvA
      (singleton_subset_iff.2 hx)) ?_ (pts_finite A))⟩
    rw [pts_pair, ncard_pair fun h ↦ hxv h.symm]
    exact pts_ncard A

theorem wall₃_subset (hZ : NoSimpleClosedCurve Z) {v : Z} (hv : ∀ x : Z, IsVertex x → x = v) :
    wall₃ Z ⊆ {B | v ∈ pts B} := by
  refine closure_minimal (fun A hA ↦ ?_) isClosed_mem
  by_contra h
  exact not_isBookCenter_symmetricProduct lineEmbeds_two hZ (fun a ha hav ↦ h (hv a hav ▸ ha)) hA

public theorem core₃_subset (hZ : NoSimpleClosedCurve Z) {v : Z}
    (hv : ∀ x : Z, IsVertex x → x = v) :
    core₃ Z ⊆ range (pair 1 v) := by
  classical
  refine closure_minimal (fun A hA ↦ ?_) (isClosed_range_pair v)
  have hvA : v ∈ pts A := by
    obtain ⟨β, hβ, h1⟩ := hA
    exact wall₃_subset hZ hv (hβ.zero 0 ▸ h1 0 0)
  by_contra hcon
  -- the set consists of three points
  obtain ⟨x, hx, hxv⟩ : ∃ x ∈ pts A, x ≠ v := by
    by_contra h
    push Not at h
    exact hcon ⟨v, pts_injective (by
      rw [pts_pair, insert_eq_of_mem (mem_singleton v)]
      exact Subset.antisymm (singleton_subset_iff.2 hvA) h)⟩
  obtain ⟨y, hy, hyv⟩ : ∃ y ∈ pts A, y ∉ ({v, x} : Set Z) := by
    by_contra h
    push Not at h
    exact hcon ⟨x, pts_injective (Subset.antisymm (insert_subset hvA
      (singleton_subset_iff.2 hx)) h)⟩
  have hyv' : y ≠ v := fun h ↦ hyv (Or.inl h)
  have hyx : y ≠ x := fun h ↦ hyv (Or.inr h)
  have hAeq : pts A = {v, x, y} := (eq_of_subset_of_ncard_le (insert_subset hvA
    (insert_subset hx (singleton_subset_iff.2 hy))) (by
      rw [ncard_insert_of_notMem (by simp [hxv.symm, hyv'.symm]), ncard_pair hyx.symm]
      exact pts_ncard A) (pts_finite A)).symm
  obtain ⟨O, hO, hOd⟩ := (pts_finite A).t2_separation
  have hd : ∀ {a b p q : Z}, a ∈ pts A → b ∈ pts A → a ≠ b → p ∈ O a → q ∈ O b → p ≠ q :=
    fun ha hb hab hp hq h ↦ disjoint_left.1 (hOd ha hb hab) hp (h ▸ hq)
  let U := O x ∪ O y
  have hU : IsOpen U := (hO x).2.union (hO y).2
  have hvU : ∀ {p q}, p ∈ O v → q ∈ U → p ≠ q := fun hp hq ↦ hq.elim
    (fun hq ↦ hd hvA hx hxv.symm hp hq) fun hq ↦ hd hvA hy hyv'.symm hp hq
  let N : Set (SymmetricProductSpace Z 3) := {B | pts B ⊆ O v ∪ U} ∩
    ({B | (pts B ∩ O x).Nonempty} ∩ {B | (pts B ∩ O y).Nonempty})
  have hN : IsOpen N := (isOpen_subset ((hO v).2.union hU)).inter ((isOpen_meets (hO x).2).inter
    (isOpen_meets (hO y).2))
  have hAN : A ∈ N := ⟨by
    rw [mem_ofPred_eq, hAeq]
    rintro _ (rfl | rfl | rfl)
    exacts [Or.inl (hO _).1, Or.inr (Or.inl (hO _).1), Or.inr (Or.inr (hO _).1)],
    ⟨x, hx, (hO x).1⟩, ⟨y, hy, (hO y).1⟩⟩
  let W := wall₃ Z ∩ N
  have hWeq : ∀ B ∈ W, pts B = insert v (pts B ∩ U) := by
    rintro B ⟨hB, hBN, ⟨x', hx', hxO⟩, y', hy', hyO⟩
    have hvB : v ∈ pts B := wall₃_subset hZ hv hB
    refine Subset.antisymm (fun w hw ↦ ?_) (insert_subset hvB inter_subset_left)
    rcases hBN hw with h | h
    · by_contra hwv
      have h1 : w ≠ v := fun h ↦ hwv (Or.inl h)
      have h2 : ({w, v, x', y'} : Set Z).ncard = 4 := by
        have h3 := hvU h (Or.inl hxO)
        have h4 := hvU h (Or.inr hyO)
        have h5 := hvU (hO v).1 (Or.inl hxO)
        have h6 := hvU (hO v).1 (Or.inr hyO)
        have h7 := hd hx hy hyx.symm hxO hyO
        rw [ncard_insert_of_notMem (by simp [h1, h3, h4]),
          ncard_insert_of_notMem (by simp [h5, h6]), ncard_pair h7]
      have h3 := ncard_le_ncard (insert_subset hw (insert_subset hvB (insert_subset hx'
        (singleton_subset_iff.2 hy')))) (pts_finite B)
      have h4 := pts_ncard B
      omega
    · exact Or.inr ⟨hw, h⟩
  have hWne : ∀ B ∈ W, (pts B ∩ U).Nonempty := fun B hB ↦
    let ⟨x', hx', hxO⟩ := hB.2.2.1
    ⟨x', hx', Or.inl hxO⟩
  have hWc : ∀ B ∈ W, (pts B ∩ U).ncard ≤ 2 := fun B hB ↦ by
    have h1 := pts_ncard B
    rw [hWeq B hB, ncard_insert_of_notMem (fun h : v ∈ pts B ∩ U ↦ hvU (hO v).1 h.2 rfl)
      ((pts_finite B).inter_of_left U)] at h1
    omega
  let δ : SymmetricProductSpace Z 3 → SymmetricProductSpace Z 2 := fun B ↦
    if h : (pts B ∩ U).Nonempty ∧ (pts B ∩ U).ncard ≤ 2 then
      ofSet (pts B ∩ U) ((pts_finite B).inter_of_left U) h.1 h.2
    else tuple fun _ ↦ v
  have hδ : ∀ B ∈ W, pts (δ B) = pts B ∩ U := fun B hB ↦ by
    simp only [δ, dite_eq_left (And.intro (hWne B hB) (hWc B hB)), pts_ofSet]
  have hδc : ContinuousOn δ W := by
    rw [continuousOn_iff_continuous_domRestrict]
    refine continuous_of (fun V hV ↦ ?_) fun V hV ↦ ?_
    · convert (isOpen_subset (n := 3) ((hO v).2.union (hU.inter hV))).preimage
        (continuous_subtypeVal (p := (· ∈ W))) using 1
      ext B
      change pts (δ B.val) ⊆ V ↔ pts B.val ⊆ _
      rw [hδ _ B.property]
      constructor
      · intro h w hw
        rcases B.property.2.1 hw with h1 | h1
        · exact Or.inl h1
        · exact Or.inr ⟨h1, h ⟨hw, h1⟩⟩
      · rintro h w ⟨hw, hwU⟩
        rcases h hw with h1 | h1
        · exact (hvU h1 hwU rfl).elim
        · exact h1.2
    · convert (isOpen_meets (n := 3) (hU.inter hV)).preimage
        (continuous_subtypeVal (p := (· ∈ W))) using 1
      ext B
      change (pts (δ B.val) ∩ V).Nonempty ↔ (pts B.val ∩ _).Nonempty
      rw [hδ _ B.property, inter_assoc]
  have h1 : IsBookCenter 1 W A := IsBookCenter.inter_nhds hA (hN.mem_nhds hAN)
  have hAW : A ∈ W := by
    obtain ⟨β, hβ, h2⟩ := h1
    exact hβ.zero 0 ▸ h2 0 0
  refine not_isBookCenter_symmetricProduct lineEmbeds_one hZ (A := δ A) (fun a ha hav ↦ ?_)
    ((h1.map hδc fun B hB B' hB' h ↦ ?_).mono (subset_univ _))
  · rw [hδ A hAW] at ha
    exact hvU (hO v).1 ha.2 (hv a hav).symm
  · have h2 := congrArg pts h
    rw [hδ B hB, hδ B' hB'] at h2
    refine pts_injective ?_
    rw [hWeq B hB, hWeq B' hB', h2]

end Upper

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
