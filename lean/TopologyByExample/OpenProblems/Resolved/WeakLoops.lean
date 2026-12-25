/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.WeakLines
public import TopologyByExample.Spaces.Pseudocircle

/-!
# Loops in the weak topology of the rigid system of lines

Let two lines `L` and `M` meet in the different points `u` and `v`. A map from an interval to the
pseudocircle lifts to a map into `L ∪ M`: the closed points go to `u` and `v`, and the preimages
of the open points are mapped injectively to `L` and to `M`. In the other direction, a compact set
lies in the union of finitely many lines and a finite set, so it has a map to the
pseudocircle that respects `u`, `v`, `L` and `M`. The composite of the two maps lies below the
original map at each point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology unitInterval
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Resolved.RigidLines

attribute [local instance] weakTopology

open Pseudocircle

/-- A compact set lies in the union of finitely many lines and a finite set. -/
theorem exists_cover {K : Set Pt} (hK : IsCompact K) :
    ∃ 𝓛 : Set (Set Pt), 𝓛.Finite ∧ (∀ L ∈ 𝓛, IsLine L) ∧ ∃ E : Set Pt, E.Finite ∧
      K ⊆ ⋃₀ 𝓛 ∪ E := by
  classical
  let Good (A : Set Pt) : Prop := ∀ L, IsLine L → ∀ x ∈ A ∩ L, ∀ y ∈ A ∩ L, ∀ z ∈ A ∩ L,
    x = y ∨ x = z ∨ y = z
  obtain ⟨A, hA⟩ : ∃ A, Maximal (· ∈ {A : Set Pt | A ⊆ K ∧ Good A}) A := by
    refine zorn_subset _ fun c hc hchain ↦
      ⟨⋃₀ c, ⟨sUnion_subset fun s hs ↦ (hc hs).1, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    rintro L hL x ⟨⟨s, hs, hx⟩, hxL⟩ y ⟨⟨t, ht, hy⟩, hyL⟩ z ⟨⟨r, hr, hz⟩, hzL⟩
    obtain ⟨m, hm, hsm, htm⟩ := hchain.directedOn s hs t ht
    obtain ⟨m', hm', hmm, hrm⟩ := hchain.directedOn m hm r hr
    exact (hc hm').2 L hL x ⟨hmm (hsm hx), hxL⟩ y ⟨hmm (htm hy), hyL⟩ z ⟨hrm hz, hzL⟩
  obtain ⟨⟨hAK, hAg⟩, hAm⟩ := hA
  have hfin : A.Finite := by
    by_contra hinf
    obtain ⟨p, -, hp⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hinf hK hAK
    have h1 : IsClosed (A \ {p}) := by
      refine isClosed_iff.mpr fun L hL ↦ Or.inl ?_
      by_contra h
      obtain ⟨t, ht, hc⟩ := Set.Infinite.exists_subset_card_eq h 3
      obtain ⟨x, y, z, hxy, hxz, hyz, rfl⟩ := Finset.card_eq_three.mp hc
      have hx := ht (show x ∈ _ by simp)
      have hy := ht (show y ∈ _ by simp)
      have hz := ht (show z ∈ _ by simp)
      rcases hAg L hL x ⟨hx.2.1, hx.1⟩ y ⟨hy.2.1, hy.1⟩ z ⟨hz.2.1, hz.1⟩ with h | h | h
      exacts [hxy h, hxz h, hyz h]
    obtain ⟨y, ⟨hy, hyA⟩, hyp⟩ := accPt_iff_nhds.mp hp _
      (h1.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)
    exact hy ⟨hyA, hyp⟩
  refine ⟨⋃ x ∈ A, ⋃ y ∈ A, {L | x ≠ y ∧ IsLine L ∧ x ∈ L ∧ y ∈ L}, ?_, ?_, A, hfin, ?_⟩
  · refine hfin.biUnion fun x _ ↦ hfin.biUnion fun y _ ↦ ?_
    by_cases h : x = y
    · simp [h]
    · exact (finite_lines h).subset fun L hL ↦ hL.2
  · intro L hL
    simp only [mem_iUnion] at hL
    obtain ⟨x, -, y, -, hL⟩ := hL
    exact hL.2.1
  · intro w hw
    by_contra hcon
    rw [mem_union, not_or] at hcon
    obtain ⟨hcon, hwA⟩ := hcon
    have key {L : Set Pt} (hL : IsLine L) (hwL : w ∈ L) {x y : Pt} (hx : x ∈ A) (hy : y ∈ A)
        (hxL : x ∈ L) (hyL : y ∈ L) : x = y := by
      by_contra h
      exact hcon ⟨L, mem_iUnion₂.mpr ⟨x, hx, mem_iUnion₂.mpr ⟨y, hy, h, hL, hxL, hyL⟩⟩, hwL⟩
    refine hwA (hAm (y := insert w A) ⟨insert_subset hw hAK, ?_⟩ (subset_insert _ _)
      (mem_insert _ _))
    rintro L hL x ⟨rfl | hx, hxL⟩ y ⟨rfl | hy, hyL⟩ z ⟨rfl | hz, hzL⟩
    · exact Or.inl rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr (key hL hxL hy hz hyL hzL))
    · exact Or.inr (Or.inr rfl)
    · exact Or.inr (Or.inl (key hL hyL hx hz hxL hzL))
    · exact Or.inl (key hL hzL hx hy hxL hyL)
    · exact hAg L hL x ⟨hx, hxL⟩ y ⟨hy, hyL⟩ z ⟨hz, hzL⟩

private theorem isClosed_Iic (c : Pseudocircle) : IsClosed (Iic c) :=
  Topology.IsUpperSet.isClosed_iff_isLower.mpr (IsLowerSet.Iic c)

/-- Every compact set has a map to the pseudocircle that respects two lines through two points. -/
theorem exists_projection {K : Set Pt} (hK : IsCompact K) {L M : Set Pt} (hL : IsLine L)
    (hM : IsLine M) (hLM : L ≠ M) {u v : Pt} (huv : u ≠ v) :
    ∃ φ : Pt → Pseudocircle, ContinuousOn φ K ∧ φ u = a₀ ∧ φ v = a₁ ∧ (∀ x ∈ L, φ x ≤ b₀) ∧
      ∀ x ∈ M, φ x ≤ b₁ := by
  classical
  obtain ⟨𝓛, h𝓛, hline, E, hE, hcov⟩ := exists_cover hK
  let R : Set Pt := ⋃ N ∈ 𝓛 \ {L}, N
  let F : Set Pt := {u, v} ∪ E ∪ (⋃ N ∈ 𝓛 \ {L}, N ∩ L) ∪ (M ∩ L)
  have hF : F.Finite := by
    refine (((toFinite {u, v}).union hE).union ?_).union (hM.finite_inter hL hLM.symm)
    exact (h𝓛.subset sdiff_subset).biUnion fun N hN ↦ (hline N hN.1).finite_inter hL hN.2
  have huF : u ∈ F := Or.inl (Or.inl (Or.inl (Or.inl rfl)))
  have hvF : v ∈ F := Or.inl (Or.inl (Or.inl (Or.inr rfl)))
  have hRL {x : Pt} (hx : x ∈ R) (hxL : x ∈ L) : x ∈ F := by
    obtain ⟨N, hN, hxN⟩ := mem_iUnion₂.mp hx
    exact Or.inl (Or.inr (mem_iUnion₂.mpr ⟨N, hN, hxN, hxL⟩))
  have hR : IsClosed R :=
    (h𝓛.subset sdiff_subset).isClosed_biUnion fun N hN ↦ (hline N hN.1).isClosed
  let φ (x : Pt) : Pseudocircle := if x = u then a₀ else if x ∈ F then a₁ else
    if x ∈ L then b₀ else b₁
  have hu : φ u = a₀ := ite_eq_left rfl
  have hF' {x : Pt} (h : x ≠ u) (h' : x ∈ F) : φ x = a₁ := by
    dsimp only [φ]; rw [ite_eq_right h, ite_eq_left h']
  have hL' {x : Pt} (h : x ∉ F) (h' : x ∈ L) : φ x = b₀ := by
    dsimp only [φ]; rw [ite_eq_right (fun e : x = u ↦ h (e ▸ huF)), ite_eq_right h, ite_eq_left h']
  have hM' {x : Pt} (h : x ∉ F) (h' : x ∉ L) : φ x = b₁ := by
    dsimp only [φ]; rw [ite_eq_right (fun e : x = u ↦ h (e ▸ huF)), ite_eq_right h, ite_eq_right h']
  let G : Pseudocircle → Set Pt
    | a₀ => {u}
    | a₁ => F \ {u}
    | b₀ => F ∪ L
    | b₁ => F ∪ R
  have hG (c : Pseudocircle) : IsClosed (G c) := by
    cases c
    · exact isClosed_of_finite (finite_singleton u)
    · exact isClosed_of_finite (hF.subset sdiff_subset)
    · exact (isClosed_of_finite hF).union hL.isClosed
    · exact (isClosed_of_finite hF).union hR
  have hφG {x : Pt} (hx : x ∈ K) (c : Pseudocircle) : φ x ≤ c ↔ x ∈ G c := by
    by_cases h1 : x = u
    · subst h1
      rw [hu]
      cases c
      · exact iff_of_true (by decide) rfl
      · exact iff_of_false (by decide) fun h ↦ h.2 rfl
      · exact iff_of_true (by decide) (Or.inl huF)
      · exact iff_of_true (by decide) (Or.inl huF)
    by_cases h2 : x ∈ F
    · rw [hF' h1 h2]
      cases c
      · exact iff_of_false (by decide) h1
      · exact iff_of_true (by decide) ⟨h2, h1⟩
      · exact iff_of_true (by decide) (Or.inl h2)
      · exact iff_of_true (by decide) (Or.inl h2)
    by_cases h3 : x ∈ L
    · rw [hL' h2 h3]
      cases c
      · exact iff_of_false (by decide) h1
      · exact iff_of_false (by decide) fun h ↦ h2 h.1
      · exact iff_of_true (by decide) (Or.inr h3)
      · exact iff_of_false (by decide) fun h ↦ h.elim h2 fun h ↦ h2 (hRL h h3)
    · rw [hM' h2 h3]
      cases c
      · exact iff_of_false (by decide) h1
      · exact iff_of_false (by decide) fun h ↦ h2 h.1
      · exact iff_of_false (by decide) fun h ↦ h.elim h2 h3
      · refine iff_of_true (by decide) ?_
        rcases hcov hx with ⟨N, hN, hxN⟩ | hxE
        · exact Or.inr (mem_iUnion₂.mpr ⟨N, ⟨hN, fun h ↦ h3 (h.subset hxN)⟩, hxN⟩)
        · exact absurd (Or.inl (Or.inl (Or.inr hxE))) h2
  refine ⟨φ, ?_, hu, hF' huv.symm hvF, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · refine continuousOn_iff_isClosed.mpr fun C hC ↦
      ⟨⋃ c ∈ C, G c, (toFinite C).isClosed_biUnion fun c _ ↦ hG c, ?_⟩
    ext x
    refine and_congr_left fun hx ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · exact mem_iUnion₂.mpr ⟨φ x, h, (hφG hx _).mp le_rfl⟩
    · obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.mp h
      exact Topology.IsUpperSet.isClosed_iff_isLower.mp hC ((hφG hx c).mpr hxc) hc
  · by_cases h1 : x = u
    · rw [h1, hu]; decide
    by_cases h2 : x ∈ F
    · rw [hF' h1 h2]; decide
    · rw [hL' h2 hx]
  · by_cases h1 : x = u
    · rw [h1, hu]; decide
    by_cases h2 : x ∈ F
    · rw [hF' h1 h2]; decide
    · by_cases h3 : x ∈ L
      · exact absurd (Or.inr ⟨hx, h3⟩) h2
      · rw [hM' h2 h3]

/-- Maps to the pseudocircle lift to two lines through two points. -/
theorem exists_lift {K : Type*} [TopologicalSpace K] [T1Space K] {i : K → ℕ → Bool}
    (hi : Function.Injective i) {L M W : Set Pt} (hL : IsLine L) (hM : IsLine M)
    (hLW : (L \ W).Finite) (hMW : (M \ W).Finite) {u v : Pt} (huL : u ∈ L) (huM : u ∈ M)
    (huW : u ∈ W) (hvL : v ∈ L) (hvM : v ∈ M) (hvW : v ∈ W) (p : C(K, Pseudocircle)) :
    ∃ f : C(K, Pt), (∀ t, f t ∈ W) ∧ (∀ t, p t = a₀ → f t = u) ∧ (∀ t, p t = a₁ → f t = v) ∧
      (∀ t, p t ≤ b₀ → f t ∈ L) ∧ ∀ t, p t ≤ b₁ → f t ∈ M := by
  obtain ⟨g, hg, hgL⟩ := hL.exists_avoiding hLW
  obtain ⟨g', hg', hgM⟩ := hM.exists_avoiding hMW
  let r (t : K) : Pseudocircle → Pt
    | a₀ => u
    | a₁ => v
    | b₀ => g (i t)
    | b₁ => g' (i t)
  let f (t : K) : Pt := r t (p t)
  have hW (t : K) : f t ∈ W := by
    change r t (p t) ∈ W
    cases p t
    · exact huW
    · exact hvW
    · exact by_contra fun h ↦ (hgL (i t)).2 ⟨(hgL (i t)).1, h⟩
    · exact by_contra fun h ↦ (hgM (i t)).2 ⟨(hgM (i t)).1, h⟩
  have h0 (t : K) (h : p t = a₀) : f t = u := by change r t (p t) = u; rw [h]
  have h1 (t : K) (h : p t = a₁) : f t = v := by change r t (p t) = v; rw [h]
  have h2 (t : K) (h : p t = b₀) : f t = g (i t) := by change r t (p t) = _; rw [h]
  have h3 (t : K) (h : p t = b₁) : f t = g' (i t) := by change r t (p t) = _; rw [h]
  have hfL (t : K) (h : p t ≤ b₀) : f t ∈ L := by
    rcases hp : p t with _ | _ | _ | _
    · rwa [h0 t hp]
    · rwa [h1 t hp]
    · rw [h2 t hp]; exact (hgL _).1
    · rw [hp] at h; exact absurd h (by decide)
  have hfM (t : K) (h : p t ≤ b₁) : f t ∈ M := by
    rcases hp : p t with _ | _ | _ | _
    · rwa [h0 t hp]
    · rwa [h1 t hp]
    · rw [hp] at h; exact absurd h (by decide)
    · rw [h3 t hp]; exact (hgM _).1
  have hcont : Continuous f := by
    refine continuous_iff_isClosed.mpr fun F hF ↦ ?_
    have key (c : Pseudocircle) :
        ∃ Z : Set K, IsClosed Z ∧ (∀ t, p t = c → f t ∈ F → t ∈ Z) ∧ ∀ t ∈ Z, f t ∈ F := by
      have hI (c : Pseudocircle) : IsClosed {t | p t ≤ c} := (isClosed_Iic c).preimage p.continuous
      have low {a : Pseudocircle} (ha : ∀ x, x ≤ a → x = a) {w : Pt}
          (hw : ∀ t, p t = a → f t = w) :
          ∃ Z : Set K, IsClosed Z ∧ (∀ t, p t = a → f t ∈ F → t ∈ Z) ∧ ∀ t ∈ Z, f t ∈ F := by
        by_cases h : w ∈ F
        · exact ⟨_, hI a, fun t ht _ ↦ ht.le, fun t ht ↦ (hw t (ha _ ht)).symm ▸ h⟩
        · exact ⟨∅, isClosed_empty, fun t ht htF ↦ absurd (hw t ht ▸ htF) h, by simp⟩
      have high {b : Pseudocircle} {N : Set Pt} (hN : IsLine N) {q : (ℕ → Bool) → Pt}
          (hq : Function.Injective q) (hb : ∀ t, p t = b → f t = q (i t))
          (hbN : ∀ t, p t ≤ b → f t ∈ N) :
          ∃ Z : Set K, IsClosed Z ∧ (∀ t, p t = b → f t ∈ F → t ∈ Z) ∧ ∀ t ∈ Z, f t ∈ F := by
        rcases isClosed_iff.mp hF N hN with h | h
        · refine ⟨{t | p t = b ∧ f t ∈ F}, Set.Finite.isClosed ?_, fun t ht htF ↦ ⟨ht, htF⟩,
            fun t ht ↦ ht.2⟩
          refine (h.preimage (hq.comp hi).injOn).subset fun t ht ↦ ?_
          change q (i t) ∈ N ∩ F
          rw [← hb t ht.1]
          exact ⟨hbN t ht.1.le, ht.2⟩
        · exact ⟨_, hI b, fun t ht _ ↦ ht.le, fun t ht ↦ h (hbN t ht)⟩
      cases c
      · exact low (by decide) h0
      · exact low (by decide) h1
      · exact high hL hg h2 hfL
      · exact high hM hg' h3 hfM
    choose Z hZ hZ1 hZ2 using key
    have h : f ⁻¹' F = ⋃ c, Z c := by
      ext t
      refine ⟨fun ht ↦ mem_iUnion.mpr ⟨p t, hZ1 _ t rfl ht⟩, fun ht ↦ ?_⟩
      obtain ⟨c, hc⟩ := mem_iUnion.mp ht
      exact hZ2 c t hc
    rw [h]
    exact isClosed_iUnion_of_finite hZ
  exact ⟨⟨f, hcont⟩, hW, h0, h1, hfL, hfM⟩

/-- Loops in the pseudocircle lift to loops at `u` in the set `W`, and every compact set has a map
to the pseudocircle that recovers the loops up to order. -/
structure Lifting (W : Set Pt) (u : Pt) where
  /-- The lifted loop. -/
  lift : Path a₀ a₀ → Path u u
  /-- Lifted loops stay in `W`. -/
  mem : ∀ p t, lift p t ∈ W
  /-- The maps that recover the loops. -/
  exists_map : ∀ K : Set Pt, IsCompact K → ∃ φ : Pt → Pseudocircle, ContinuousOn φ K ∧ φ u = a₀ ∧
    ∀ p t, φ (lift p t) ≤ p t

/-- The points `∅` and `{i, j}` lie on two common lines. -/
theorem nonempty_lifting {W : Set Pt} (hW : IsOpen W) (h0 : zero ∈ W) :
    Nonempty (Lifting W zero) := by
  have hline (i : Vertex) : IsLine (line Sing {i}) :=
    ⟨{i}, Or.inl ⟨by rw [Finset.card_singleton]; exact odd_one, rfl⟩⟩
  have h0L (i : Vertex) : zero ∈ line Sing {i} :=
    ⟨i, by change _ = (∅ : Finset Vertex) ∆ {i}; rw [← Finset.bot_eq_empty, bot_symmDiff]⟩
  have hcof (i : Vertex) : (line Sing {i} \ W).Finite := hW _ (hline i) ⟨zero, h0L i, h0⟩
  let i : Vertex := (fun _ ↦ true, 0)
  let w (j : Vertex) : Pt :=
    ⟨{i} ∆ {j}, even_symmDiff_singleton (by rw [Finset.card_singleton]; exact odd_one) j⟩
  have hw : Function.Injective w := fun j k h ↦
    Finset.singleton_injective (symmDiff_right_injective {i} (congrArg Subtype.val h))
  have hwi (j : Vertex) : w j ∈ line Sing {i} :=
    ⟨j, by change {j} = (({i} : Finset Vertex) ∆ {j}) ∆ {i}
           rw [symmDiff_comm ({i} : Finset Vertex), symmDiff_symmDiff_cancel_right]⟩
  have hwj (j : Vertex) : w j ∈ line Sing {j} :=
    ⟨i, by change {i} = (({i} : Finset Vertex) ∆ {j}) ∆ {j}
           rw [symmDiff_symmDiff_cancel_right]⟩
  obtain ⟨j, hj⟩ := (((hcof i).preimage hw.injOn).insert i).infinite_compl.nonempty
  rw [mem_compl_iff, mem_insert_iff, not_or] at hj
  have hjW : w j ∈ W := by_contra fun h ↦ hj.2 ⟨hwi j, h⟩
  have huv : zero ≠ w j := by
    intro h
    have h1 : ({i} ∆ {j} : Finset Vertex) = ∅ := (congrArg Subtype.val h).symm
    exact hj.1 (Finset.singleton_injective (symmDiff_eq_bot.mp h1)).symm
  have hLM : line Sing {i} ≠ line Sing {j} := fun h ↦ hj.1 (Finset.singleton_injective
    (line_sing_inj (by rw [Finset.card_singleton]; exact odd_one) h)).symm
  obtain ⟨c, hc⟩ := exists_code_interval
  have h := fun p : Path a₀ a₀ ↦ exists_lift hc (hline i) (hline j) (hcof i) (hcof j) (h0L i)
    (h0L j) h0 (hwi j) (hwj j) hjW p.toContinuousMap
  choose f hf hf0 hf1 hfL hfM using h
  refine ⟨⟨fun p ↦ ⟨f p, hf0 p 0 p.source, hf0 p 1 p.target⟩, fun p t ↦ hf p t, fun K hK ↦ ?_⟩⟩
  obtain ⟨φ, hφ, hu, hv, hφL, hφM⟩ := exists_projection hK (hline i) (hline j) hLM huv
  refine ⟨φ, hφ, hu, fun p t ↦ ?_⟩
  change φ (f p t) ≤ p t
  rcases hp : p t with _ | _ | _ | _
  · rw [hf0 p t hp, hu]
  · rw [hf1 p t hp, hv]
  · exact hφL _ (hfL p t hp.le)
  · exact hφM _ (hfM p t hp.le)

end TopologyByExample.OpenProblems.Resolved.RigidLines
