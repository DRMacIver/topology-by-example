/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.TowerCore
public import TopologyByExample.Theorems.LeafBundle023

/-!
# From countable tightness on a Cauchy tower to first countability

Countable selection at H gives countable tightness everywhere in the
compact uniform space of the tower. The compact π-character inequality
therefore supplies a countable local π-base at the principal ultrafilter
of the identity.

To turn an open π-basic set B into a neighbourhood test at H, take p
in B and choose W around H so that pq lies in B whenever q contains W.
When B is contained in the D-ball around the identity, both p and pq
contain D, so q contains D⁻¹D. Compactness of the original hull then
gives a test on G at a finite tower level.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public section

open Set Filter Topology
attribute [local instance] Ultrafilter.mul Ultrafilter.semigroup

namespace TopologyByExample.OpenProblems.Resolved.TightCosets.Frame

variable {G : Type} [Group G] [TopologicalSpace G] (A : Frame G)

/-- The principal ultrafilter at the identity. -/
def origin : A.Point := ⟨pure 1, A.T.one_mem⟩

theorem origin_delta (a : A.Point) {W : Set G} : W ∈ delta A.origin a ↔ W ∈ a.p := by
  change {x : G | ∀ᶠ y in a.p, x⁻¹ * y ∈ W} ∈ (pure (1 : G) : Ultrafilter G) ↔ _
  rw [Ultrafilter.mem_pure]
  simp only [mem_ofPred_eq, inv_one, one_mul]
  exact Iff.rfl

variable [IsTopologicalGroup G]

theorem tight (h : Selection A.H) : CountablyTightSpace A.Point := by
  constructor
  intro B a ha
  let p (b : B) := delta a b.val
  have hit (W : Set G) (hw : W ∈ 𝓝ˢ (A.H : Set G)) : ∃ i, W ∈ p i := by
    have hn : {b | W ∈ delta a b} ∈ 𝓝 a := mem_nhds.mpr ⟨W, hw, fun _ hb ↦ hb⟩
    obtain ⟨b, hb, hb'⟩ := mem_closure_iff_nhds.mp ha _ hn
    exact ⟨⟨b, hb'⟩, hb⟩
  obtain ⟨t, ht⟩ := h p hit
  let f (n : ℕ) := (t n).val
  refine ⟨range f, range_subset_iff.mpr (fun n ↦ (t n).property), countable_range f,
    mem_closure_iff_nhds.mpr fun S hs ↦ ?_⟩
  obtain ⟨W, hw, hw'⟩ := mem_nhds.mp hs
  obtain ⟨n, hn⟩ := ht W hw
  exact ⟨_, hw' (f n) hn, mem_range_self n⟩

private theorem translate (B : Set A.Point) (ho : IsOpen B) (hb : B.Nonempty) :
    ∃ W ∈ 𝓝ˢ (A.H : Set G), ∃ p ∈ B, ∀ q : A.Point, W ∈ q.p →
      ∃ r ∈ B, r.p = p.p * q.p := by
  obtain ⟨p, hp⟩ := hb
  obtain ⟨V, hv, h⟩ := mem_nhds.mp (ho.mem_nhds hp)
  obtain ⟨W, hw, -, hm⟩ := shrink A.compact hv
  refine ⟨W, hw, p, hp, fun q hq ↦ ?_⟩
  let r : A.Point := ⟨p.p * q.p, A.T.mul_mem p.captured q.captured⟩
  refine ⟨r, h r ?_, rfl⟩
  change ∀ᶠ x in p.p, ∀ᶠ y in p.p, ∀ᶠ z in q.p, x⁻¹ * (y * z) ∈ V
  filter_upwards [event.mp (diagonal p hw)] with x hx
  filter_upwards [hx] with y hy
  filter_upwards [hq] with z hz
  rw [← mul_assoc]
  exact hm _ hy _ hz

/-- Countably many neighbourhood tests on the tower. -/
theorem tests (h : Selection A.H) : ∃ W : ℕ → Set G,
    (∀ n, W n ∈ 𝓝ˢ (A.H : Set G)) ∧ ∀ U ∈ 𝓝ˢ (A.H : Set G), ∃ n,
      ∀ q ∈ A.T.hull, W n ∈ q → U ∈ q := by
  have : CountablyTightSpace A.Point := A.tight h
  have : CountablePiCharacter A.Point := pi_of_compact_r1
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out A.origin
  obtain ⟨B₀, hB₀, -⟩ := hb _ isOpen_univ (mem_univ _)
  obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨B₀, hB₀⟩
  choose W hw p hp hr using fun n ↦
    A.translate (b n) (ho _ (mem_range_self n)).1 (ho _ (mem_range_self n)).2
  refine ⟨W, hw, fun U hu ↦ ?_⟩
  obtain ⟨D, hd, hi, hm⟩ := shrink A.compact hu
  have hn : {p : A.Point | D ∈ p.p} ∈ 𝓝 A.origin :=
    mem_nhds.mpr ⟨D, hd, fun a ha ↦ (A.origin_delta a).mp ha⟩
  obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hb _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hn)
  refine ⟨n, fun q hq hq' ↦ ?_⟩
  obtain ⟨r, hR, heq⟩ := hr n ⟨q, hq⟩ hq'
  have hsub : b n ⊆ {p : A.Point | D ∈ p.p} := hs.trans interior_subset
  have h₁ : ∀ᶠ x in (p n).p, x ∈ D := hsub (hp n)
  have h₂ : D ∈ r.p := hsub hR
  rw [heq] at h₂
  change ∀ᶠ x in (p n).p, ∀ᶠ y in q, x * y ∈ D at h₂
  obtain ⟨x, hx, hxy⟩ := (h₁.and h₂).exists
  change ∀ᶠ y in q, y ∈ U
  filter_upwards [hxy] with y hy
  simpa using hm _ (hi _ hx) _ hy

/-- The quotient has a countable neighbourhood base at the identity coset. -/
theorem coset_base {Q : Type} [TopologicalSpace Q] {q : G → Q}
    (hq : IsQuotientMap q) (hqH : ∀ x y : G, q x = q y ↔ x⁻¹ * y ∈ A.H)
    (h : Selection A.H) : (𝓝 (q 1)).IsCountablyGenerated := by
  obtain ⟨W, hw, ht⟩ := A.tests h
  have hb : (𝓝 (q 1)).HasBasis (fun _ : ℕ × ℕ ↦ True)
      (fun i ↦ q '' (A.T.V i.1 ∩ W i.2)) := by
    refine ⟨fun U ↦ ?_⟩
    constructor
    · intro hu
      have he : q ⁻¹' U ∈ 𝓝ˢ (A.H : Set G) := by
        apply mem_nhdsSet_iff_forall.mpr
        intro x hx
        have hx' : q x = q 1 := ((hqH 1 x).mpr (by simpa using hx)).symm
        exact hq.continuous.continuousAt.preimage_mem_nhds (by rwa [hx'])
      obtain ⟨m, hm⟩ := ht _ he
      obtain ⟨n, hn⟩ := A.T.level hm
      exact ⟨(n, m), trivial, image_subset_iff.mpr hn⟩
    rintro ⟨i, -, hi⟩
    have h₁ := mem_nhdsSet_iff_forall.mp (hw i.2) 1 A.H.one_mem
    exact mem_of_superset ((CompactCosets.isOpenMap hq hqH).image_mem_nhds
      (inter_mem (A.T.near i.1) h₁)) hi
  exact hb.isCountablyGenerated

end TopologyByExample.OpenProblems.Resolved.TightCosets.Frame
