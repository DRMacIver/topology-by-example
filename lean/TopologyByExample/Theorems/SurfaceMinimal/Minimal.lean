/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Theorems.SurfaceMinimal.AxisControl
public import TopologyByExample.Theorems.SurfaceMinimal.Visit
import Mathlib.Tactic.Linarith

/-!
# Minimality of surface homeomorphism groups

A failure of continuity would allow arbitrarily small motions to
displace a fixed open rectangle. This gives continuity of evaluation
for every coarser Hausdorff group topology, hence minimality.

For the surface minimality theorem see J. de la Nuez González,
arXiv:2210.17280v3, Theorem 0.3. The argument here uses explicit
plane homeomorphisms and straightens crossings by elementary polygon
geometry.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Simultaneous compression of disjoint bands

Compose the vertical compressions and the horizontal pushes separately.
Disjointness lets the factors commute across the other bands. The
combined compression still moves points by at most a single band width.
-/

section

variable {B : Set (Set Motion)} {V : Set Motion} {n : ℕ} {r ε : ℝ}

private theorem swap_conjugations {f g F G : Motion} {U W : Set Plane}
    (hf : Supported f U) (hg : Supported g U) (hF : Supported F W) (hG : Supported G W)
    (hd : Disjoint U W) :
    f * F * (g * G) * (f * F)⁻¹ = f * g * f⁻¹ * (F * G * F⁻¹) := by
  have h₁ := hF.commute hg hd.symm
  have h₂ := ((hF.mul hG).mul hF.inv).commute hf.inv hd.symm
  calc
    _ = f * (F * g * G * F⁻¹) * f⁻¹ := by simp [mul_assoc]
    _ = f * g * ((F * G * F⁻¹) * f⁻¹) := by rw [h₁.eq]; simp [mul_assoc]
    _ = _ := by rw [h₂.eq]; simp [mul_assoc]

private theorem bundle (h : Scale B) (k : Through B) (hV : V ∈ B)
    (hε : 0 < ε) (hr : 0 < r) (hr' : r < 1) (he : 4 * r ≤ ε)
    (y : ℕ → ℝ) (hy : ∀ i, y (i + 1) = y i + 4 * r) (hn : ∀ i < n, |y i| < 1) :
    ∃ f g : Motion, Supported f canvas ∧ Short f ε ∧ Forward g ∧
      (∀ i < n, ∀ z, |z - y i| ≤ r → Push g z) ∧ Steps V n (f * g * f⁻¹) := by
  let D := fun i ↦ canvas ∩ {p : Plane | p.2 < y i - 2*r}
  suffices ∀ m ≤ n, ∃ f g : Motion,
      Supported f (D m) ∧ Supported g (D m) ∧ Short f ε ∧ Forward g ∧
      (∀ i < m, ∀ z, |z - y i| ≤ r → Push g z) ∧ Steps V m (f * g * f⁻¹) by
    obtain ⟨f, g, hf, _, h'⟩ := this n le_rfl
    exact ⟨f, g, hf.mono inter_subset_left, h'⟩
  intro m
  induction m with
  | zero =>
    intro _
    exact ⟨1, 1, supported_one _, supported_one _, short_one hε, fun _ ↦ ⟨rfl, le_rfl⟩,
      by simp, by simpa using Steps.nil (U := V)⟩
  | succ m ih =>
    intro hm
    obtain ⟨F, G, hF, hG, hs, h'G, hp, ht⟩ := ih (Nat.le_of_succ_le hm)
    obtain ⟨f, g, hf, hv, hg, h'g, hq, hfg⟩ := h.band k hV (hn m hm) hr
    have hh := abs_lt.mp (hn m hm)
    let E := box (-2) 2 (y m - 2*r) (y m + 2*r)
    have hD : D m ⊆ D (m+1) := by
      intro p hP
      exact ⟨hP.1, lt_of_lt_of_le (show p.2 < y m - 2*r from hP.2)
        (show y m - 2*r ≤ y (m+1) - 2*r by rw [hy]; linarith)⟩
    have hE : E ⊆ D (m+1) := by
      intro p hP
      exact ⟨⟨⟨by linarith [hP.1.1], by linarith [hP.1.2]⟩,
        by linarith [hh.1, hP.2.1], by linarith [hh.2, hP.2.2]⟩,
        lt_of_lt_of_le hP.2.2 (show y m + 2*r ≤ y (m+1) - 2*r by rw [hy]; linarith)⟩
    have hd : Disjoint E (D m) := disjoint_left.mpr fun _ a b ↦ a.2.1.not_gt b.2
    refine ⟨f * F, g * G, (hf.mono hE).mul (hF.mono hD), (hg.mono hE).mul (hG.mono hD),
      (hv.short hf hε (by linarith)).mul hs hf hF hd, h'g.mul h'G, ?_, ?_⟩
    · intro i hi z hz
      rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hi'
      · exact (hq _ hz).mul_right h'G
      exact (hp _ hi' _ hz).mul_left h'g
    rw [swap_conjugations hf hg hF hG hd]
    exact .cons hfg ht

theorem Scale.color (h : Scale B) (k : Through B) (hV : V ∈ B) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ n (r : ℝ), 0 < r → r < 1 → 4 * r ≤ ε →
      ∀ y : ℕ → ℝ, (∀ i, y (i + 1) = y i + 4 * r) → (∀ i < n, |y i| < 1) →
        ∃ g ∈ V, Forward g ∧ ∀ i < n, ∀ z, |z - y i| ≤ r → Push g z := by
  obtain ⟨U, hU, hu⟩ := h.shrink hV
  obtain ⟨ε, hε, he⟩ := h.tiny hU
  refine ⟨ε, hε, ?_⟩
  intro n r hr hr' he' y hy hn
  obtain ⟨W, hW, _, hw⟩ := h.steps hU n
  obtain ⟨f, g, hf, hs, hg, hp, ht⟩ := bundle h k hW hε hr hr' he' y hy hn
  exact ⟨g, hu.undo (he _ hf hs) (hw _ ht), hg, hp⟩

end

/-!
## Displacing a fixed open rectangle

The cores of two staggered families of disjoint bands cover the
vertical interval. Their two motions therefore displace a whole
rectangle, since neither motion moves any point to the left.
-/

section

/-- Target rectangle for the displacement. -/
def target : Set Plane := box (3 / 8) (1 / 2) (-1 / 2) (1 / 2)

theorem target_subset : target ⊆ canvas :=
  prod_mono (Ioo_subset_Ioo (by norm_num) (by norm_num))
    (Ioo_subset_Ioo (by norm_num) (by norm_num))

theorem Grid.cover {a b ε : ℝ} (g : Grid a b ε) {z : ℝ} (hz : z ∈ Ioo a b) :
    ∃ i < g.n, z ∈ Icc (g.x i) (g.x (i + 1)) := by
  classical
  have e : ∃ i, z ≤ g.x i := ⟨g.n, hz.2.le.trans g.finish.ge⟩
  have hm : Nat.find e ≤ g.n := Nat.find_min' e (hz.2.le.trans g.finish.ge)
  have h : 0 < Nat.find e := Nat.pos_of_ne_zero (by
    intro he
    have h' := Nat.find_spec e
    rw [he, g.start] at h'
    exact hz.1.not_ge h')
  refine ⟨Nat.find e - 1, by omega, (lt_of_not_ge (Nat.find_min e
    (show Nat.find e - 1 < Nat.find e by omega))).le, ?_⟩
  rw [Nat.sub_add_cancel h]
  exact Nat.find_spec e

theorem Scale.displace {B : Set (Set Motion)} {V : Set Motion} (h : Scale B)
    (k : Through B) (hV : V ∈ B) :
    ∃ f ∈ V, ∀ p ∈ target, f p ∉ target := by
  obtain ⟨W, hW, hw⟩ := h.shrink hV
  obtain ⟨ε, hε, he⟩ := h.color k hW
  obtain ⟨g⟩ := Grid.exists_grid (show (-1:ℝ)/2 < 1/2 by norm_num) (lt_min hε zero_lt_one)
  let r := g.step / 4
  have hr : 0 < r := by unfold r; linarith [g.pos]
  have hs : 4*r = g.step := by unfold r; ring
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp g.small
  have H := he g.n r hr (by linarith) (by linarith)
  have hmid (i : ℕ) (hi : i < g.n) : g.x i + 4*r ≤ 1 / 2 := by
    rw [hs, ← g.next]
    exact g.right _ hi
  obtain ⟨f₁, hf₁, hf₁', h₁'⟩ := H (fun i ↦ g.x i + r)
    (fun i ↦ by rw [g.next]; linarith) (fun i hi ↦ abs_lt.mpr
      ⟨by linarith [g.left i], by linarith [hmid i hi]⟩)
  obtain ⟨f₂, hf₂, hf₂', h₂'⟩ := H (fun i ↦ g.x i + 3*r)
    (fun i ↦ by rw [g.next]; linarith) (fun i hi ↦ abs_lt.mpr
      ⟨by linarith [g.left i], by linarith [hmid i hi]⟩)
  refine ⟨_, hw.two (h.one hW) hf₂ hf₁, ?_⟩
  intro p hp hq
  obtain ⟨i, hi, hz, hz'⟩ := g.cover hp.2
  rw [g.next] at hz'
  apply hq.1.2.not_ge
  suffices Push (f₂ * f₁) p.2 from this p rfl hp.1.1.le
  rcases le_total p.2 (g.x i + 2*r) with e | e
  · exact (h₁' i hi _ (abs_le.mpr ⟨by linarith, by linarith⟩)).mul_left hf₂'
  exact (h₂' i hi _ (abs_le.mpr ⟨by linarith, by linarith⟩)).mul_right hf₁'

end

/-!
## Evaluation is continuous for every coarser Hausdorff group topology

A failure of continuity would force a fixed open rectangle to admit
arbitrarily small displacements off itself. Noncommuting motions inside
that rectangle prevent this in every Hausdorff group topology.
-/

section

variable {G X : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [TopologicalSpace X] [T2Space X] {e : G ≃* (X ≃ₜ X)}

theorem Coarser.no_crossing (h : Coarser e) (j : Chart X) : ¬Frequent e j := by
  intro k
  let V := {g | ∃ x ∈ j '' target, e g x ∈ j '' target}
  have hV : V ∈ 𝓝 (1 : G) := overlap e j (by norm_num) (by norm_num) target_subset
  obtain ⟨f, ⟨_, g, hg, he⟩, hf⟩ :=
    (h.scale j).displace (h.through k) (V := cost e j V) ⟨V, hV, rfl⟩
  obtain ⟨_, ⟨p, hp, rfl⟩, hp'⟩ := hg
  rw [he.apply] at hp'
  exact hf p hp (Chart.mem hp')

theorem Coarser.at_one (h : Coarser e) (hs : Surface X) (x : X) :
    ContinuousAt (fun p : G × X ↦ e p.1 p.2) (1, x) := by
  have he : Tendsto (fun p : G × X ↦ e p.1 p.2) (𝓝 (1, x)) (𝓝 x) := by
    intro U hU
    obtain ⟨j, hj, hsub⟩ := hs x U hU
    have h' : ∀ᶠ p : G × X in 𝓝 (1, j 0), e p.1 p.2 ∈ range j := by
      by_contra hn
      obtain ⟨i, hi⟩ := frequent_of_exit j hn
      exact h.no_crossing (j.face i) hi
    rw [hj] at h'
    exact h'.mono fun _ hp ↦ hsub hp
  simpa only [ContinuousAt, map_one, Homeomorph.one_apply] using he

theorem Coarser.evaluation (h : Coarser e) (hs : Surface X) :
    Continuous (fun p : G × X ↦ e p.1 p.2) := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨g, x⟩
  let L : G × X → G × X := fun p ↦ (g⁻¹ * p.1, p.2)
  have hl : Continuous L := by unfold L; fun_prop
  have he : ContinuousAt (fun p : G × X ↦ e p.1 p.2) (L (g, x)) := by
    simpa [L] using h.at_one hs x
  have hc := (e g).continuous.continuousAt.comp (he.comp hl.continuousAt)
  simpa only [Function.comp_def, L, map_mul, map_inv, Homeomorph.mul_apply,
    Homeomorph.inv_apply, Homeomorph.apply_symm_apply] using hc

end

/-!
## Minimality of a surface homeomorphism group

Apply continuity of evaluation to an arbitrary coarser Hausdorff group
topology. Currying the action recovers the original compact-open topology.
For compact Hausdorff spaces the homeomorphisms can equivalently be
presented as bijective continuous maps.
-/

section

open Function

variable {X G : Type*} [TopologicalSpace X] [T2Space X]
  [Group G] [t : TopologicalSpace G]

theorem Surface.minimal (h : Surface X) (m : G ≃* (X ≃ₜ X))
    (he : IsEmbedding (fun g ↦ (m g).toContinuousMap)) :
    T2Space G ∧ ∀ t' : TopologicalSpace G, t ≤ t' →
      @IsTopologicalGroup G t' _ → @T2Space G t' → t' = t := by
  refine ⟨he.t2Space, ?_⟩
  have hn' := he.isInducing.nhds_eq_comap 1
  have hi := he.isInducing.eq_induced
  intro t' hle ht' hT
  have hn : comap (fun g ↦ (m g).toContinuousMap) (𝓝 (m 1).toContinuousMap) ≤
      @nhds G t' 1 := by
    rw [← hn']
    exact nhds_mono hle
  have hc : Coarser m := by
    intro V hV
    obtain ⟨W, hW, hw⟩ := mem_comap.mp (hn hV)
    obtain ⟨S, hS, hs, h'⟩ := ContinuousMap.mem_nhds_iff.mp hW
    refine ⟨S, hS, ?_, fun g hg ↦ hw (h' hg)⟩
    intro K U hKU
    obtain ⟨h₁, h₂, h₃⟩ := hs K U hKU
    rw [map_one] at h₃
    exact ⟨h₁, h₂, h₃⟩
  have hf : Continuous fun g ↦ (m g).toContinuousMap :=
    ContinuousMap.continuous_of_continuous_uncurry _ (hc.evaluation h)
  exact le_antisymm ((continuous_iff_le_induced.mp hf).trans_eq hi.symm) hle

variable [CompactSpace X]

/-- Identify bijective continuous self-maps with homeomorphisms. -/
def realize (X : Type*) [TopologicalSpace X] [T2Space X] [CompactSpace X] :
    {f : C(X, X) // Bijective f} ≃ (X ≃ₜ X) where
  toFun f := Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f.val f.property)
    f.val.continuous
  invFun g := ⟨g.toContinuousMap, g.bijective⟩
  left_inv _ := rfl
  right_inv _ := by ext; rfl

theorem Surface.minimal_model (h : Surface X)
    (e : G ≃ₜ {f : C(X, X) // Bijective f})
    (hm : ∀ a b : G, ∀ x, (e (a*b)).val x = (e a).val ((e b).val x)) :
    T2Space G ∧ ∀ t' : TopologicalSpace G, t ≤ t' →
      @IsTopologicalGroup G t' _ → @T2Space G t' → t' = t := by
  let m : G ≃* (X ≃ₜ X) := { e.toEquiv.trans (realize X) with
    map_mul' := fun a b ↦ Homeomorph.ext (hm a b) }
  exact h.minimal m (IsEmbedding.subtypeVal.comp e.isEmbedding)

end

end
end TopologyByExample.SurfaceMinimal
