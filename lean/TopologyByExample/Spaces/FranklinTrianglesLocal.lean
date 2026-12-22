/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FranklinTriangles
public import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Local paths in the triangles over Franklin's compactum

Along a radial segment to a member of the almost disjoint family, truncate
all coordinates at the coordinate of that member. On other incident triangles
this moves to the common natural-number segment. The truncation is continuous,
so the two resulting line segments stay in any prescribed convex neighbourhood
when the starting point is sufficiently close.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.FranklinTriangles

private theorem mix {a b r s : ℝ} (ha : a ≤ 1) (hb : b ≤ 1)
    (hr : 0 ≤ r) (hs : 0 ≤ s) (h : r + s = 1) : r*a + s*b ≤ 1 := by
  nlinarith

private theorem line {w : V} (hw : ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • w ∈ K)
    {a b : ℝ} (ha : 0 ≤ a) (ha' : a ≤ 1) (hb : 0 ≤ b) (hb' : b ≤ 1) :
    segment ℝ (a • w) (b • w) ⊆ K := by
  rintro _ ⟨r,s,hr,hs,h,rfl⟩
  rw [smul_smul, smul_smul, ← add_smul]
  exact hw _ (by positivity) (mix ha' hb' hr hs h)

private theorem page {n : ℕ} {A : ↥M} (hn : n ∈ A.val) {a b u t : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b ≤ 1)
    (hu : 0 ≤ u) (ht : 0 ≤ t) (hut : u + t ≤ 1) :
    segment ℝ (a • v n + b • d A) (u • v n + t • d A) ⊆ K := by
  rintro _ ⟨r,s,hr,hs,h,rfl⟩
  refine Or.inr (Or.inr (Or.inr ⟨n,A,r*a+s*u,r*b+s*t,hn,by positivity,by positivity,?_,?_⟩))
  · linarith [mix hab hut hr hs h]
  · simp only [smul_add,smul_smul,add_smul]
    abel

private theorem radial {y : V} (hy : y ∈ K) : segment ℝ 0 y ⊆ K := by
  rcases hy with rfl | ⟨A,b,hb,hb',rfl⟩ | ⟨n,a,ha,ha',rfl⟩ | ⟨n,A,a,b,hn,ha,hb,h,rfl⟩
  · simpa using (show (0 : V) ∈ K from Or.inl rfl)
  · simpa using line (w := d A) (fun t ht ht' ↦ Or.inr (Or.inl ⟨A,t,ht,ht',rfl⟩))
      (le_refl 0) zero_le_one hb hb'
  · simpa using line (w := v n) (fun t ht ht' ↦ Or.inr (Or.inr (Or.inl ⟨n,t,ht,ht',rfl⟩)))
      (le_refl 0) zero_le_one ha ha'
  · simpa using page hn (le_refl 0) (le_refl 0) (by norm_num) ha hb h

instance : PathConnectedSpace ↥K :=
  isPathConnected_iff_pathConnectedSpace.mp
    ⟨0,Or.inl rfl,fun _ hy ↦ JoinedIn.of_segment_subset (radial hy)⟩

private theorem natural {y : V} (hy : y ∈ K) {n : ℕ} (hp : 0 < y (.inl n)) :
    ∃ a : ℝ, 0 < a ∧ a ≤ 1 ∧ (y = a • v n ∨
      ∃ (A : ↥M) (b : ℝ), n ∈ A.val ∧ 0 ≤ b ∧ a + b ≤ 1 ∧ y = a • v n + b • d A) := by
  rcases hy with rfl | ⟨A,b,_,_,rfl⟩ | ⟨m,a,ha,ha',rfl⟩ | ⟨m,A,a,b,hn,ha,hb,h,rfl⟩
  · simp at hp
  · simp [d] at hp
  · by_cases e : n = m
    · subst m
      exact ⟨a,by simpa [v] using hp,ha',Or.inl rfl⟩
    · simp [v,e] at hp
  · by_cases e : n = m
    · subst m
      exact ⟨a,by simpa [v,d] using hp,by linarith,Or.inr ⟨A,b,hn,hb,h,rfl⟩⟩
    · simp [v,d,e] at hp

private theorem from_nat {n : ℕ} {a : ℝ} (ha : 0 ≤ a) (ha' : a ≤ 1)
    {y : V} (hy : y ∈ K) (hp : 0 < y (.inl n)) : segment ℝ (a • v n) y ⊆ K := by
  obtain ⟨u,hu,hu',rfl | ⟨A,t,hn,ht,hut,rfl⟩⟩ := natural hy hp
  · exact line (fun t h k ↦ Or.inr (Or.inr (Or.inl ⟨n,t,h,k,rfl⟩))) ha ha' hu.le hu'
  · simpa using page hn ha (le_refl 0) (by simpa) hu.le ht hut

private theorem from_page {n : ℕ} {A : ↥M} (hn : n ∈ A.val)
    {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a + b ≤ 1)
    {y : V} (hy : y ∈ K) (hp : 0 < y (.inl n)) (hq : y (.inl n) < y (.inr A)) :
    segment ℝ (a • v n + b • d A) y ⊆ K := by
  obtain ⟨u,hu,hu',rfl | ⟨B,t,hn',ht,hut,rfl⟩⟩ := natural hy hp
  · simp [v,hn] at hq
  · by_cases e : A = B
    · subst B
      exact page hn ha hb h hu.le ht hut
    · simp [v,d,hn,e] at hq

private def cap (A : ↥M) (y : V) : V := fun i ↦ min (y i) (y (.inr A))

private theorem cont_cap (A : ↥M) : Continuous (cap A) :=
  continuous_pi fun _ ↦ (continuous_apply _).min (continuous_apply _)

private theorem cap_fixed (A : ↥M) {a : ℝ} (ha : 0 ≤ a) :
    cap A (a • d A) = a • d A := by
  ext i
  apply min_eq_left
  cases i with
  | inl n => simpa [d] using ha
  | inr B => by_cases e : B = A <;> simp [d,e,ha]

private theorem cap_page {n : ℕ} {A B : ↥M} (hn : n ∈ A.val) (hn' : n ∈ B.val)
    (hne : A ≠ B) {u t : ℝ} (hu : 0 ≤ u) (ht : 0 ≤ t) :
    cap A (u • v n + t • d B) = u • v n := by
  ext i
  cases i with
  | inl m => by_cases e : m = n <;> simp [cap,v,d,e,hn,hne,hu]
  | inr C =>
    by_cases e : C = B
    · subst C
      simp [cap,v,d,hn,hn',hne,ht]
    · by_cases k : n ∈ C.val <;> simp [cap,v,d,e,k,hn,hne,hu]

variable {U : Set V}

private theorem join (hc : Convex ℝ U) {x y : V} (hx : x ∈ U) (hy : y ∈ U)
    (h : segment ℝ x y ⊆ K) : JoinedIn (U ∩ K) x y :=
  JoinedIn.of_segment_subset (subset_inter (hc.segment_subset hx hy) h)

private theorem from_mad (hc : Convex ℝ U) {A : ↥M} {a : ℝ} (ha : 0 ≤ a)
    (ha' : a ≤ 1) (hx : a • d A ∈ U) {y : V} (hy : y ∈ K) (hy' : y ∈ U)
    (hp : 0 < y (.inr A)) (hw : cap A y ∈ U) : JoinedIn (U ∩ K) (a • d A) y := by
  rcases hy with rfl | ⟨B,t,ht,ht',rfl⟩ | ⟨n,u,hu,hu',rfl⟩ |
      ⟨n,B,u,t,hn,hu,ht,hut,rfl⟩
  · simp at hp
  · by_cases e : A = B
    · subst B
      exact join hc hx hy' (line (fun r hr k ↦ Or.inr (Or.inl ⟨A,r,hr,k,rfl⟩)) ha ha' ht ht')
    · simp [d,e] at hp
  · by_cases k : n ∈ A.val
    · apply join hc hx hy'
      simpa using page k (le_refl 0) ha (by simpa) hu (le_refl 0) (by simpa)
    · simp [v,k] at hp
  · by_cases e : A = B
    · subst B
      apply join hc hx hy'
      simpa using page hn (le_refl 0) ha (by simpa) hu ht hut
    by_cases k : n ∈ A.val
    · rw [cap_page k hn e hu ht] at hw
      refine (join hc hx hw ?_).trans (join hc hw hy' ?_)
      · simpa using page k (le_refl 0) ha (by simpa) hu (le_refl 0) (by linarith)
      · simpa using page hn hu (le_refl 0) (by linarith) hu ht hut
    · simp [v,d,k,e] at hp

private theorem local_paths {x : V} (hx : x ∈ K) (hc : Convex ℝ U) (hu : U ∈ 𝓝 x) :
    ∀ᶠ y in 𝓝 x, y ∈ K → JoinedIn (U ∩ K) x y := by
  have hzero {W : Set V} (hw : Convex ℝ W) (ho : W ∈ 𝓝 (0 : V)) :
      ∀ᶠ y in 𝓝 (0 : V), y ∈ K → JoinedIn (W ∩ K) 0 y := by
    filter_upwards [ho] with y hy using fun h ↦ join hw (mem_of_mem_nhds ho) hy (radial h)
  have hnat (n : ℕ) (a : ℝ) (ha : 0 ≤ a) (ha' : a ≤ 1) (h : U ∈ 𝓝 (a • v n)) :
      ∀ᶠ y in 𝓝 (a • v n), y ∈ K → JoinedIn (U ∩ K) (a • v n) y := by
    rcases ha.eq_or_lt with e|pos
    · subst a
      rw [zero_smul] at h ⊢
      exact hzero hc h
    have hp : IsOpen {y : V | 0 < y (.inl n)} := isOpen_lt continuous_const (continuous_apply _)
    filter_upwards [h,hp.mem_nhds (show 0 < (a • v n) (.inl n) by simpa [v])]
      with y hy hpos using fun k ↦ join hc (mem_of_mem_nhds h) hy (from_nat ha ha' k hpos)
  have hmad (A : ↥M) (a : ℝ) (ha : 0 ≤ a) (ha' : a ≤ 1) (h : U ∈ 𝓝 (a • d A)) :
      ∀ᶠ y in 𝓝 (a • d A), y ∈ K → JoinedIn (U ∩ K) (a • d A) y := by
    rcases ha.eq_or_lt with e|pos
    · subst a
      rw [zero_smul] at h ⊢
      exact hzero hc h
    have hp : IsOpen {y : V | 0 < y (.inr A)} := isOpen_lt continuous_const (continuous_apply _)
    have hw : cap A ⁻¹' U ∈ 𝓝 (a • d A) :=
      (cont_cap A).continuousAt.preimage_mem_nhds (by rwa [cap_fixed A ha])
    filter_upwards [h,hp.mem_nhds (show 0 < (a • d A) (.inr A) by simpa [d]),hw]
      with y hy hpos hcap using fun k ↦ from_mad hc ha ha' (mem_of_mem_nhds h) k hy hpos hcap
  rcases hx with rfl | ⟨A,b,hb,hb',rfl⟩ | ⟨n,a,ha,ha',rfl⟩ | ⟨n,A,a,b,hn,ha,hb,h,rfl⟩
  · exact hzero hc hu
  · exact hmad _ _ hb hb' hu
  · exact hnat _ _ ha ha' hu
  · rcases ha.eq_or_lt with e|hpa
    · subst a
      rw [zero_smul,zero_add] at hu ⊢
      exact hmad _ _ hb (by linarith) hu
    rcases hb.eq_or_lt with e|hpb
    · subst b
      rw [zero_smul,add_zero] at hu ⊢
      exact hnat _ _ ha (by linarith) hu
    have hp : IsOpen {y : V | 0 < y (.inl n)} := isOpen_lt continuous_const (continuous_apply _)
    have hq : IsOpen {y : V | y (.inl n) < y (.inr A)} :=
      isOpen_lt (continuous_apply _) (continuous_apply _)
    let w := a • v n + b • d A
    filter_upwards [hu,hp.mem_nhds (show 0 < w (.inl n) by simpa [w,v,d]),
      hq.mem_nhds (show w (.inl n) < w (.inr A) by simpa [w,v,d,hn])] with y hy h1 h2
    exact fun k ↦ join hc (mem_of_mem_nhds hu) hy (from_page hn ha hb h k h1 h2)

instance : LocallyPathConnectedSpace ↥K := by
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro x U ho hx
  obtain ⟨W,hw,hs⟩ := (mem_nhds_subtype K x U).mp (ho.mem_nhds hx)
  obtain ⟨T,⟨ht,hc⟩,hsub⟩ := (LocallyConvexSpace.convex_basis (𝕜 := ℝ) x.val).mem_iff.mp hw
  have he : T ∩ K ⊆ Subtype.val '' U := by
    rintro z ⟨hz,hk⟩
    exact ⟨⟨z,hk⟩,hs (hsub hz),rfl⟩
  filter_upwards [continuousAt_subtypeVal.preimage_mem_nhds ht,
    (continuous_subtypeVal.tendsto x).eventually (local_paths x.property hc ht)] with y hy h
  exact (IsInducing.subtypeVal.joinedIn_image hx (show y ∈ U from hs (hsub hy))).mp
    ((h y.property).mono he)

end TopologyByExample.FranklinTriangles
