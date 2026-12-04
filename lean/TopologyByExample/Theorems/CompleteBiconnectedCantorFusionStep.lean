/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorFusionTools

/-!
# A complete finite stage of relative Cantor fusion

The state records finite markers, the frozen exceptional markers for old
obstacles, and an open neighborhood of the compact reserved set. Each step
adds fresh approximations, separates a finite portion of the off-diagonal
relation, localizes old obstacles, and reserves a saturation gap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Conj5Cantor

variable {X : Type*} [MetricSpace X]

/-- The finite information retained after registering the first `n` obstacles. -/
structure FusionState (D T : Set X) (B : ℕ → Set X) (n : ℕ) where
  /-- All markers chosen so far. -/
  marker : Finset X
  /-- The markers frozen when each earlier obstacle was registered. -/
  allowed : Fin n → Finset X
  /-- An open neighborhood containing the reserved set. -/
  region : Set X
  /-- The region is open. -/
  isOpen_region : IsOpen region
  /-- Every marker belongs to the prescribed dense set. -/
  marker_subset : (↑marker : Set X) ⊆ D
  /-- All reserved points belong to the current region. -/
  reserve_subset : T ∪ (↑marker : Set X) ⊆ region
  /-- Later markers avoid every earlier obstacle. -/
  avoids : ∀ i : Fin n, (T ∪ (↑marker : Set X)) ∩ B i ⊆ T ∪ (↑(allowed i) : Set X)

/-- The invariants supplied by one complete fusion extension. -/
structure FusionStep (D T : Set X) (R : ℕ → Set (X × X))
    (obstacle : ℕ → Set X) (target : ℕ → ℕ) (window : ℕ → Set X) (n : ℕ)
    (s : FusionState D T obstacle n) (t : FusionState D T obstacle (n + 1)) : Prop where
  /-- Old markers remain present. -/
  marker_mono : s.marker ⊆ t.marker
  /-- Old frozen exceptions remain unchanged. -/
  allowed_old : ∀ i : Fin n, t.allowed i.castSucc = s.allowed i
  /-- The next obstacle freezes the old marker set. -/
  allowed_new : t.allowed (Fin.last n) = s.marker
  /-- The next closed region remains inside the current open one. -/
  region_subset : closure t.region ⊆ s.region
  /-- Every old reserved point is approximated by a new marker. -/
  approximates : ∀ x ∈ T ∪ (↑s.marker : Set X),
    ∃ a ∈ t.marker, a ∉ T ∪ (↑s.marker : Set X) ∧ dist x a < 1 / (n + 1 : ℝ)
  /-- The first relations are avoided away from the diagonal. -/
  square : ∀ i ≤ n, Disjoint (closure t.region ×ˢ closure t.region)
    (R i ∩ {p | 1 / (n + 1 : ℝ) ≤ dist p.1 p.2})
  /-- Old obstacles remain near their frozen exceptions. -/
  localizes : ∀ i : Fin (n + 1), closure t.region ∩ obstacle i ⊆
    thickening (1 / (n + 1 : ℝ)) (T ∪ (↑(t.allowed i) : Set X))
  /-- The designated relation has a gap in the designated window. -/
  gap : ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ window n ∧
    Disjoint (relationImage (R (target n)) (closure W)) (closure t.region)

/-- Every finite fusion state admits the next stage, including all preservation requirements. -/
theorem exists_fusionStep [CompactSpace X] [PerfectSpace X]
    {D T : Set X} {obstacle : ℕ → Set X} {relations : ℕ → Set (X × X)}
    (hD : Dense D) (hTc : IsCompact T) (hT : T.Countable)
    (hBc : ∀ i, IsClosed (obstacle i)) (hB : ∀ i, IsNowhereDense (obstacle i))
    (hRc : ∀ i, IsClosed (relations i))
    (hRs : ∀ i x y, (x, y) ∈ relations i → (y, x) ∈ relations i)
    (hR : ∀ i x, IsNowhereDense {y | (x, y) ∈ relations i})
    (hInd : ∀ i, ∀ x ∈ D ∪ T, ∀ y ∈ D ∪ T, (x, y) ∈ relations i → x = y)
    (target : ℕ → ℕ) (window : ℕ → Set X)
    (hWo : ∀ n, IsOpen (window n)) (hWn : ∀ n, (window n).Nonempty)
    (n : ℕ) (s : FusionState D T obstacle n) :
    ∃ t : FusionState D T obstacle (n + 1),
      FusionStep D T relations obstacle target window n s t := by
  classical
  let S := T ∪ (↑s.marker : Set X)
  have hSc : IsCompact S := hTc.union s.marker.finite_toSet.isCompact
  have hS : S.Countable := hT.union s.marker.countable_toSet
  let F := ⋃ i : Fin (n + 1), obstacle i
  have hFc : IsClosed F := isClosed_iUnion_of_finite fun i ↦ hBc i
  have hF : IsNowhereDense F := IsNowhereDense.iUnion fun i ↦ hB i
  have hε : 0 < 1 / (n + 1 : ℝ) := by positivity
  obtain ⟨fresh, hfresh, happrox⟩ := exists_finite_fresh_approximation hD hSc hS
    s.isOpen_region s.reserve_subset hFc hF hε
  let A := s.marker ∪ fresh
  let allowed : Fin (n + 1) → Finset X := Fin.lastCases s.marker s.allowed
  let S' := T ∪ (↑A : Set X)
  have hAD : (↑A : Set X) ⊆ D := by
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · exact s.marker_subset hx
    · exact (hfresh hx).1.1
  have hAU : S' ⊆ s.region := by
    rintro x (hx | hx)
    · exact s.reserve_subset (Or.inl hx)
    · rcases Finset.mem_union.mp hx with hx | hx
      · exact s.reserve_subset (Or.inr hx)
      · exact (hfresh hx).1.2
  have hfreshB (i : Fin (n + 1)) {x : X} (hx : x ∈ fresh) : x ∉ obstacle i := by
    intro hxi
    exact (hfresh hx).2 (Or.inr (mem_iUnion.mpr ⟨i, hxi⟩))
  have havoids (i : Fin (n + 1)) : S' ∩ obstacle i ⊆ T ∪ (↑(allowed i) : Set X) := by
    refine Fin.lastCases ?_ (fun i ↦ ?_) i
    · rintro x ⟨hx | hx, hxB⟩
      · exact Or.inl hx
      · rcases Finset.mem_union.mp hx with hx | hx
        · simpa [allowed] using (Or.inr hx : x ∈ T ∪ (↑s.marker : Set X))
        · exact (hfreshB (Fin.last n) hx hxB).elim
    · rintro x ⟨hx | hx, hxB⟩
      · exact Or.inl hx
      · rcases Finset.mem_union.mp hx with hx | hx
        · simpa [allowed] using s.avoids i ⟨Or.inr hx, hxB⟩
        · exact (hfreshB i.castSucc hx hxB).elim
  have hSc' : IsCompact S' := hTc.union A.finite_toSet.isCompact
  have hS' : S'.Countable := hT.union A.countable_toSet
  let Q := ⋃ i : Fin (n + 1), relations i ∩ {p : X × X | 1 / (n + 1 : ℝ) ≤ dist p.1 p.2}
  have hQc : IsClosed Q := isClosed_iUnion_of_finite fun i ↦
    (hRc i).inter (isClosed_le continuous_const (continuous_fst.dist continuous_snd))
  have hSQ : Disjoint (S' ×ˢ S') Q := by
    refine disjoint_left.mpr ?_
    rintro ⟨x, y⟩ ⟨hx, hy⟩ hxy
    obtain ⟨i, hRi, hd⟩ := mem_iUnion.mp hxy
    have hx' : x ∈ D ∪ T := hx.elim Or.inr (fun h ↦ Or.inl (hAD h))
    have hy' : y ∈ D ∪ T := hy.elim Or.inr (fun h ↦ Or.inl (hAD h))
    have he := hInd i x hx' y hy' hRi
    change 1 / (n + 1 : ℝ) ≤ dist x y at hd
    rw [he, dist_self] at hd
    exact (not_le.mpr hε) hd
  obtain ⟨V, hVo, hSV, hVQ⟩ := exists_open_square_avoiding hQc hSc' hSQ
  obtain ⟨W, O, hWo', hWn', hWV, hOo, hSO, hOW⟩ := exists_relation_gap
    (hRc (target n)) (hRs (target n)) (hR (target n)) hSc' hS' (hWo n) (hWn n)
  have hloc (i : Fin (n + 1)) := exists_open_localization (hBc i) (havoids i) hε
  choose L hLo hSL hLB using hloc
  let U := s.region ∩ V ∩ O ∩ ⋂ i, L i
  have hUo : IsOpen U := ((s.isOpen_region.inter hVo).inter hOo).inter
    (isOpen_iInter_of_finite hLo)
  have hSU : S' ⊆ U := by
    intro x hx
    exact ⟨⟨⟨hAU hx, hSV hx⟩, hSO hx⟩, mem_iInter.mpr fun i ↦ hSL i hx⟩
  obtain ⟨N, hNo, hSN, hNU⟩ := hSc'.exists_isOpen_closure_subset (hUo.mem_nhdsSet.mpr hSU)
  let t : FusionState D T obstacle (n + 1) :=
    ⟨A, allowed, N, hNo, hAD, hSN, havoids⟩
  refine ⟨t, ?_⟩
  refine ⟨Finset.subset_union_left, (by simp [t, allowed]), (by simp [t, allowed]),
    fun _ hx ↦ (hNU hx).1.1.1,
    ?_, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨a, ha, hxa⟩ := happrox x hx
    exact ⟨a, Finset.mem_union_right _ ha, fun h ↦ (hfresh ha).2 (Or.inl h), hxa⟩
  · intro i hi
    refine disjoint_left.mpr ?_
    intro p hp hpR
    exact disjoint_left.mp hVQ ⟨(hNU hp.1).1.1.2, (hNU hp.2).1.1.2⟩
      (mem_iUnion.mpr ⟨⟨i, by omega⟩, hpR⟩)
  · intro i x hx
    exact hLB i ⟨mem_iInter.mp (hNU hx.1).2 i, hx.2⟩
  · exact ⟨W, hWo', hWn', hWV,
      hOW.mono_right (fun _ hx ↦ (hNU hx).1.2)⟩

end TopologyByExample.Conj5Cantor
