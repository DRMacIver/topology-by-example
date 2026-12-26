/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeQuotient
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.PiCharts

/-!
# Charts of the cubical space of a graph

The fan of a relation `adj` on a set `T` consists of the nonnegative functions supported on
cliques of `T`. Every point of the cubical space has an open neighbourhood homeomorphic to the
fan, given by a fractional linear change of each coordinate. Subdividing an edge of the graph
does not change the fan up to homeomorphism. Therefore the cubical space, and every quotient
by a free group of sign changes, is a manifold when the fan is a Euclidean space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CubeManifold

variable {V : Type} (adj : V → V → Prop)

/-- Nonnegative functions supported on cliques of `T`. -/
def Fan (T : Set V) : Set (V → ℝ) :=
  {y | (∀ v, 0 ≤ y v) ∧ (∀ v, v ∉ T → y v = 0) ∧ ∀ u v, u ≠ v → y u ≠ 0 → y v ≠ 0 → adj u v}

variable {adj}

section Subdivide

variable [DecidableEq V] {adj' : V → V → Prop} {T : Set V} {a b c : V}

/-- The relation `adj'` on `T` with `c` added arises from `adj` on `T` by subdividing the edge
between `a` and `b`. -/
structure Subdivides (adj adj' : V → V → Prop) (T : Set V) (a b c : V) : Prop where
  /-- The first end is a vertex. -/
  ha : a ∈ T
  /-- The second end is a vertex. -/
  hb : b ∈ T
  /-- The new vertex is new. -/
  hc : c ∉ T
  /-- The ends are different. -/
  hab : a ≠ b
  /-- The ends are adjacent. -/
  edge : adj a b ∧ adj b a
  /-- The remaining edges between old vertices. -/
  old : ∀ u ∈ T, ∀ v ∈ T, u ≠ v →
    (adj' u v ↔ adj u v ∧ ¬(u = a ∧ v = b) ∧ ¬(u = b ∧ v = a))
  /-- The new vertex is adjacent to the ends and to their common neighbours. -/
  new : ∀ u ∈ T, (adj' c u ↔ adj' u c) ∧ (adj' u c ↔ u = a ∨ u = b ∨
    (adj a u ∧ adj u a ∧ adj b u ∧ adj u b))

variable (a b c) in
/-- Replace the new vertex by the midpoint of the edge. -/
def merge (y : V → ℝ) (u : V) : ℝ :=
  if u = a then y a + y c else if u = b then y b + y c else if u = c then 0 else y u

variable (a b c) in
/-- Move the common part of the two ends to the new vertex. -/
def split (y : V → ℝ) (u : V) : ℝ :=
  if u = a then y a - min (y a) (y b) else if u = b then y b - min (y a) (y b)
  else if u = c then min (y a) (y b) else y u

theorem merge_mem (h : Subdivides adj adj' T a b c) {y : V → ℝ}
    (hy : y ∈ Fan adj' (insert c T)) : merge a b c y ∈ Fan adj T := by
  have hac : a ≠ c := fun e ↦ h.hc (e ▸ h.ha)
  have hbc : b ≠ c := fun e ↦ h.hc (e ▸ h.hb)
  have hT (u : V) (h1 : u ≠ c) (hu : y u ≠ 0) : u ∈ T := by
    by_contra hc
    exact hu (hy.2.1 u (by simp [h1, hc]))
  have hfree (u : V) (hu : merge a b c y u ≠ 0) :
      u ≠ c ∧ (y u ≠ 0 ∨ (y c ≠ 0 ∧ (u = a ∨ u = b))) := by
    unfold merge at hu
    split_ifs at hu with h1 h2 h3
    · subst h1
      refine ⟨hac, ?_⟩
      by_contra! hc
      exact hu (by rw [hc.1, zero_add]; by_contra hne; exact (hc.2 hne).1 rfl)
    · subst h2
      refine ⟨hbc, ?_⟩
      by_contra! hc
      exact hu (by rw [hc.1, zero_add]; by_contra hne; exact (hc.2 hne).2 rfl)
    · exact absurd rfl hu
    · exact ⟨h3, Or.inl hu⟩
  have hold (u v : V) (huv : u ≠ v) (h1 : u ≠ c) (h2 : v ≠ c) (hu : y u ≠ 0) (hv : y v ≠ 0) :
      adj u v :=
    ((h.old u (hT u h1 hu) v (hT v h2 hv) huv).mp (hy.2.2 u v huv hu hv)).1
  have hnew (u v : V) (huv : u ≠ v) (h2 : v ≠ c) (hu : u = a ∨ u = b) (h0 : y c ≠ 0)
      (hv : y v ≠ 0) : adj u v ∧ adj v u := by
    have := (h.new v (hT v h2 hv)).2.mp (hy.2.2 v c h2 hv h0)
    rcases hu with rfl | rfl <;> rcases this with rfl | rfl | ⟨h3, h4, h5, h6⟩
    · exact absurd rfl huv
    · exact h.edge
    · exact ⟨h3, h4⟩
    · exact h.edge.symm
    · exact absurd rfl huv
    · exact ⟨h5, h6⟩
  refine ⟨fun u ↦ ?_, fun u hu ↦ ?_, fun u v huv hu hv ↦ ?_⟩
  · unfold merge
    split_ifs
    · exact add_nonneg (hy.1 _) (hy.1 _)
    · exact add_nonneg (hy.1 _) (hy.1 _)
    · exact le_rfl
    · exact hy.1 u
  · by_contra hne
    obtain ⟨h1, h2 | ⟨-, rfl | rfl⟩⟩ := hfree u hne
    · exact hu (hT u h1 h2)
    · exact hu h.ha
    · exact hu h.hb
  · obtain ⟨h1, h2⟩ := hfree u hu
    obtain ⟨h1', h2'⟩ := hfree v hv
    rcases h2 with h2 | ⟨h0, h2⟩ <;> rcases h2' with h2' | ⟨h0', h2'⟩
    · exact hold u v huv h1 h1' h2 h2'
    · exact (hnew v u huv.symm h1 h2' h0' h2).2
    · exact (hnew u v huv h1' h2 h0 h2').1
    · rcases h2 with rfl | rfl <;> rcases h2' with rfl | rfl
      · exact absurd rfl huv
      · exact h.edge.1
      · exact h.edge.2
      · exact absurd rfl huv

theorem split_mem (h : Subdivides adj adj' T a b c) {y : V → ℝ} (hy : y ∈ Fan adj T) :
    split a b c y ∈ Fan adj' (insert c T) := by
  have hac : a ≠ c := fun e ↦ h.hc (e ▸ h.ha)
  have hbc : b ≠ c := fun e ↦ h.hc (e ▸ h.hb)
  have hT (u : V) (hu : y u ≠ 0) : u ∈ T := by
    by_contra hc
    exact hu (hy.2.1 u hc)
  have ha0 := hy.1 a
  have hb0 := hy.1 b
  have hva : split a b c y a = y a - min (y a) (y b) := by simp [split]
  have hvb : split a b c y b = y b - min (y a) (y b) := by simp [split, h.hab.symm]
  have hvc : split a b c y c = min (y a) (y b) := by simp [split, hac.symm, hbc.symm]
  have hvo (u : V) (h1 : u ≠ a) (h2 : u ≠ b) (h3 : u ≠ c) : split a b c y u = y u := by
    simp [split, h1, h2, h3]
  have hfree (u : V) (h3 : u ≠ c) (hu : split a b c y u ≠ 0) : y u ≠ 0 := by
    intro h0
    apply hu
    by_cases h1 : u = a
    · subst h1; rw [hva, h0, min_eq_left hb0, sub_self]
    by_cases h2 : u = b
    · subst h2; rw [hvb, h0, min_eq_right ha0, sub_self]
    rw [hvo u h1 h2 h3, h0]
  have hc0 (hc : split a b c y c ≠ 0) : y a ≠ 0 ∧ y b ≠ 0 := by
    rw [hvc] at hc
    constructor
    · intro e; exact hc (by rw [e, min_eq_left hb0])
    · intro e; exact hc (by rw [e, min_eq_right ha0])
  have hnab (h1 : split a b c y a ≠ 0) (h2 : split a b c y b ≠ 0) : False := by
    rw [hva] at h1
    rw [hvb] at h2
    rcases min_choice (y a) (y b) with e | e <;> rw [e] at h1 h2
    · exact h1 (sub_self _)
    · exact h2 (sub_self _)
  have hnew (u : V) (h3 : u ≠ c) (hu : split a b c y u ≠ 0) (hc : split a b c y c ≠ 0) :
      adj' u c := by
    have h0 := hfree u h3 hu
    obtain ⟨h1, h2⟩ := hc0 hc
    refine (h.new u (hT u h0)).2.mpr ?_
    by_cases e1 : u = a
    · exact Or.inl e1
    by_cases e2 : u = b
    · exact Or.inr (Or.inl e2)
    exact Or.inr (Or.inr ⟨hy.2.2 a u (Ne.symm e1) h1 h0, hy.2.2 u a e1 h0 h1,
      hy.2.2 b u (Ne.symm e2) h2 h0, hy.2.2 u b e2 h0 h2⟩)
  refine ⟨fun u ↦ ?_, fun u hu ↦ ?_, fun u v huv hu hv ↦ ?_⟩
  · unfold split
    split_ifs
    · exact sub_nonneg.mpr (min_le_left _ _)
    · exact sub_nonneg.mpr (min_le_right _ _)
    · exact le_min ha0 hb0
    · exact hy.1 u
  · rw [mem_insert_iff, not_or] at hu
    by_contra hne
    exact hu.2 (hT u (hfree u hu.1 hne))
  · by_cases h1 : u = c
    · subst h1
      have := hnew v huv.symm hv hu
      exact (h.new v (hT v (hfree v huv.symm hv))).1.mpr this
    by_cases h2 : v = c
    · subst h2
      exact hnew u h1 hu hv
    have h3 := hfree u h1 hu
    have h4 := hfree v h2 hv
    refine (h.old u (hT u h3) v (hT v h4) huv).mpr ⟨hy.2.2 u v huv h3 h4, ?_, ?_⟩
    · rintro ⟨rfl, rfl⟩; exact hnab hu hv
    · rintro ⟨rfl, rfl⟩; exact hnab hv hu

/-- Subdividing an edge does not change the fan. -/
def subdivide (h : Subdivides adj adj' T a b c) : Fan adj' (insert c T) ≃ₜ Fan adj T where
  toFun y := ⟨merge a b c y.val, merge_mem h y.property⟩
  invFun y := ⟨split a b c y.val, split_mem h y.property⟩
  left_inv y := by
    have hac : a ≠ c := fun e ↦ h.hc (e ▸ h.ha)
    have hbc : b ≠ c := fun e ↦ h.hc (e ▸ h.hb)
    have hab := h.hab
    have h0 : y.val a = 0 ∨ y.val b = 0 := by
      by_contra! hne
      have := y.property.2.2 a b hab hne.1 hne.2
      exact ((h.old a h.ha b h.hb hab).mp this).2.1 ⟨rfl, rfl⟩
    have hm : min (y.val a + y.val c) (y.val b + y.val c) = y.val c := by
      rcases h0 with e | e
      · rw [e, zero_add]; exact min_eq_left (le_add_of_nonneg_left (y.property.1 b))
      · rw [e, zero_add]; exact min_eq_right (le_add_of_nonneg_left (y.property.1 a))
    apply Subtype.ext
    funext u
    have h1 : merge a b c y.val a = y.val a + y.val c := by simp [merge]
    have h2 : merge a b c y.val b = y.val b + y.val c := by simp [merge, hab.symm]
    change split a b c (merge a b c y.val) u = y.val u
    unfold split
    rw [h1, h2, hm]
    split_ifs with e1 e2 e3
    · rw [e1]; ring
    · rw [e2]; ring
    · rw [e3]
    · simp [merge, e1, e2, e3]
  right_inv y := by
    have hac : a ≠ c := fun e ↦ h.hc (e ▸ h.ha)
    have hbc : b ≠ c := fun e ↦ h.hc (e ▸ h.hb)
    have hab := h.hab
    apply Subtype.ext
    funext u
    have h1 : split a b c y.val a = y.val a - min (y.val a) (y.val b) := by simp [split]
    have h2 : split a b c y.val b = y.val b - min (y.val a) (y.val b) := by
      simp [split, hab.symm]
    have h3 : split a b c y.val c = min (y.val a) (y.val b) := by
      simp [split, hac.symm, hbc.symm]
    change merge a b c (split a b c y.val) u = y.val u
    unfold merge
    rw [h1, h2, h3]
    split_ifs with e1 e2 e3
    · rw [e1]; ring
    · rw [e2]; ring
    · rw [e3, y.property.2.1 c h.hc]
    · simp [split, e1, e2, e3]
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun u ↦ ?_) _
    have hc (u : V) : Continuous fun y : Fan adj' (insert c T) ↦ y.val u :=
      (continuous_apply u).comp continuous_subtypeVal
    unfold merge
    split_ifs
    · exact (hc a).add (hc c)
    · exact (hc b).add (hc c)
    · exact continuous_const
    · exact hc u
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun u ↦ ?_) _
    have hc (u : V) : Continuous fun y : Fan adj T ↦ y.val u :=
      (continuous_apply u).comp continuous_subtypeVal
    unfold split
    split_ifs
    · exact (hc a).sub ((hc a).min (hc b))
    · exact (hc b).sub ((hc a).min (hc b))
    · exact (hc a).min (hc b)
    · exact hc u

end Subdivide

section Charts

/-- The points with no coordinate equal to minus one. -/
def Star (adj : V → V → Prop) : Set (Full adj) := {x | ∀ v, x.val v ≠ -1}

theorem isOpen_star [Finite V] : IsOpen (Star adj) := by
  have : Star adj = ⋂ v, {x : Full adj | x.val v ≠ -1} := by ext x; simp [Star]
  rw [this]
  refine isOpen_iInter_of_finite fun v ↦ isOpen_ne_fun ?_ continuous_const
  exact (continuous_apply v).comp continuous_subtypeVal

/-- The fractional linear exchange of `(-1, 1]` and `[0, ∞)`. -/
def cay (t : ℝ) : ℝ := (1 - t) / (1 + t)

theorem cay_cay {t : ℝ} (h : 1 + t ≠ 0) : cay (cay t) = t := by
  have h2 : 1 + cay t = 2 / (1 + t) := by unfold cay; field_simp; ring
  have h3 : 1 - cay t = 2 * t / (1 + t) := by unfold cay; field_simp; ring
  rw [cay, h2, h3]
  field_simp

theorem star_pos (x : Star adj) (v : V) : 0 < 1 + x.val.val v := by
  have h1 := (abs_le.mp (x.val.property.1 v)).1
  have h2 := lt_of_le_of_ne h1 (Ne.symm (x.property v))
  linarith

/-- The open star of the vertex with all coordinates one is the fan. -/
def starHomeo : Star adj ≃ₜ Fan adj univ where
  toFun x := ⟨fun v ↦ cay (x.val.val v), by
    refine ⟨fun v ↦ ?_, fun v hv ↦ absurd (mem_univ v) hv, fun u v huv hu hv ↦ ?_⟩
    · exact div_nonneg (sub_nonneg.mpr (abs_le.mp (x.val.property.1 v)).2) (star_pos x v).le
    · have key (u : V) (hu : cay (x.val.val u) ≠ 0) : |x.val.val u| ≠ 1 := by
        intro h
        rcases (abs_eq zero_le_one).mp h with e | e
        · exact hu (by rw [e, cay, sub_self, zero_div])
        · exact x.property u e
      exact x.val.property.2.2 u v huv (key u hu) (key v hv)⟩
  invFun y := ⟨⟨fun v ↦ cay (y.val v), by
    have hp (v : V) : 0 < 1 + y.val v := by linarith [y.property.1 v]
    have hle (v : V) : |cay (y.val v)| ≤ 1 := by
      rw [cay, abs_div, abs_of_pos (hp v), div_le_one (hp v), abs_le]
      constructor <;> linarith [y.property.1 v]
    refine ⟨hle, fun v hv ↦ absurd (mem_univ v) hv, fun u v huv hu hv ↦ ?_⟩
    have key (u : V) (hu : |cay (y.val u)| ≠ 1) : y.val u ≠ 0 := by
      intro e
      exact hu (by simp [cay, e])
    exact y.property.2.2 u v huv (key u hu) (key v hv)⟩, fun v hv ↦ by
    have hp : 0 < 1 + y.val v := by linarith [y.property.1 v]
    change cay (y.val v) = -1 at hv
    rw [cay, div_eq_iff hp.ne'] at hv
    linarith⟩
  left_inv x := Subtype.ext (Subtype.ext (funext fun v ↦ cay_cay (star_pos x v).ne'))
  right_inv y := Subtype.ext (funext fun v ↦
    cay_cay (by linarith [y.property.1 v] : 0 < 1 + y.val v).ne')
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun v ↦ ?_) _
    have hc : Continuous fun x : Star adj ↦ x.val.val v :=
      (continuous_apply v).comp (continuous_subtypeVal.comp continuous_subtypeVal)
    exact (continuous_const.sub hc).div (continuous_const.add hc) fun x ↦ (star_pos x v).ne'
  continuous_invFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_pi fun v ↦ ?_) _) _
    have hc : Continuous fun y : Fan adj univ ↦ y.val v :=
      (continuous_apply v).comp continuous_subtypeVal
    exact (continuous_const.sub hc).div (continuous_const.add hc) fun y ↦
      (by linarith [y.property.1 v] : 0 < 1 + y.val v).ne'

/-- Sign changes as homeomorphisms. -/
def signHomeo (g : V → ℤˣ) : Full adj ≃ₜ Full adj := Homeomorph.smul g

theorem full_chart [Finite V] {M : Type} [TopologicalSpace M] (e : Fan adj univ ≃ₜ M)
    (x : Full adj) : LocalModels.At x M := by
  classical
  let g : V → ℤˣ := fun v ↦ if x.val v = -1 then -1 else 1
  have hx : g • x ∈ Star adj := by
    intro v
    rw [smul_val]
    by_cases h : x.val v = -1
    · norm_num [g, h]
    · simp [g, h]
  have h1 : LocalModels.At (⟨g • x, hx⟩ : Star adj) M := by
    have := (LocalModels.self ((starHomeo.trans e) ⟨g • x, hx⟩)).map (starHomeo.trans e).symm
    simpa using this
  have h2 : LocalModels.At (g • x) M := h1.push isOpen_star.isOpenEmbedding_subtypeVal
  have h3 := h2.map (signHomeo g⁻¹)
  change LocalModels.At (g⁻¹ • g • x) M at h3
  rwa [inv_smul_smul] at h3

/-- The quotient by a free group of sign changes is a manifold when the fan is Euclidean. -/
theorem base_manifold [Finite V] {G : Subgroup (V → ℤˣ)} (hf : Free adj G) {n : ℕ}
    (e : Fan adj univ ≃ₜ (Fin n → ℝ)) : LocalModels.Manifold false (Base adj G) := by
  have hc : LocalModels.Fixed false (Base adj G) := by
    refine ⟨n, fun x ↦ ?_⟩
    obtain ⟨u, rfl⟩ := (covering hf).surjective x
    obtain ⟨f, hf, hp⟩ := (covering hf).isCoveringMap.isLocalHomeomorph u
    obtain ⟨e, he⟩ := full_chart e u
    refine ⟨f.symm.trans e, ?_⟩
    rw [hp, OpenPartialHomeomorph.trans_source]
    exact ⟨f.map_source hf, by simpa [f.left_inv hf] using he⟩
  exact ⟨hc, inferInstance, hc.withBoundary.variable.second_countable⟩

end Charts

end TopologyByExample.OpenProblems.Resolved.CubeManifold
