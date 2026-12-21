/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Pieces
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.Zigzag.Limits

/-!
# Stability of the circles and the poles in the suspended zigzag

Height increases strictly under a proper specialization and every
positive height has a predecessor. At each fixed height the circles and
individual poles are relatively open connected components. A homeomorphism
near the identity therefore preserves any prescribed piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.Zigzag

open TwoPoleExtension

private def layer : Fibre → ℕ
  | base (base _) => 0
  | base (pole _) => 1
  | pole _ => 2

private def depth : Space → ℕ
  | e _ x => layer x
  | v _ x => layer x + 1

private theorem layer_dyadic (x : Fibre) : layer (dyadic x) = layer x := by
  rcases x with (_ | _) | _ <;> rfl

private theorem fibre_open {U : Set Space} (j : Fibre → Space) (n : ℕ)
    (hj : ∀ x, depth (j x) = layer x + n)
    (h : ∀ x y, depth x < depth y → y ∈ U → x ∈ U)
    (hs : ∀ a b : Circle, j (base (base a)) ∈ U ↔ j (base (base b)) ∈ U) :
    IsOpen (j ⁻¹' U) := by
  refine ⟨⟨?_, fun b hb z ↦ h (j (base (base z))) (j (base (pole b))) ?_ hb⟩,
    fun b hb x ↦ h (j (base x)) (j (pole b)) ?_ hb⟩
  · let A := {z | j (base (base z)) ∈ U}
    change IsOpen A
    by_cases h₁ : j (base (base 1)) ∈ U
    · rw [eq_univ_of_forall (s := A) (fun z ↦ (hs 1 z).mp h₁)]
      exact isOpen_univ
    · rw [eq_empty_of_forall_notMem (s := A) (fun z hz ↦ h₁ ((hs z 1).mp hz))]
      exact isOpen_empty
  · simp only [hj, layer]
    omega
  · cases x <;> simp only [hj, layer] <;> omega

private theorem open_of_lower {U : Set Space}
    (h : ∀ x y, depth x < depth y → y ∈ U → x ∈ U)
    (hv : ∀ i a b, vc i a ∈ U ↔ vc i b ∈ U)
    (he : ∀ i a b, ec i a ∈ U ↔ ec i b ∈ U) : IsOpen U := by
  refine ⟨fun i ↦ fibre_open (v i) 1 (fun _ ↦ rfl) h (hv i),
    fun i ↦ fibre_open (e i) 0 (fun _ ↦ rfl) h (he i),
    fun i x ↦ h (e i x) (v i x) (Nat.lt_succ_self _),
    fun i x ↦ h (e i x) (v (i + 1) (dyadic x)) ?_⟩
  simp [depth, layer_dyadic]

variable {P : Set Space}

private theorem Piece.flat (h : Piece P) {x y : Space} (hx : x ∈ P) (hy : y ∈ P) :
    depth x = depth y := by
  cases h with
  | vc i | ec i =>
    obtain ⟨a, rfl⟩ := hx
    obtain ⟨b, rfl⟩ := hy
    rfl
  | _ =>
    rw [mem_singleton_iff] at hx hy
    rw [hx, hy]

private theorem Piece.vertex (h : Piece P) (i : ℤ) (a b : Circle) :
    Zigzag.vc i a ∈ P ↔ Zigzag.vc i b ∈ P := by
  cases h <;> simp [Zigzag.vc, Zigzag.ec]

private theorem Piece.edge (h : Piece P) (i : ℤ) (a b : Circle) :
    Zigzag.ec i a ∈ P ↔ Zigzag.ec i b ∈ P := by
  cases h <;> simp [Zigzag.vc, Zigzag.ec]

private theorem Piece.open_with_lower (h : Piece P) {x : Space} (hx : x ∈ P) :
    IsOpen {y | depth y < depth x ∨ y ∈ P} := by
  apply open_of_lower
  · rintro a b hab (hb | hb)
    · exact .inl (hab.trans hb)
    · exact .inl (hab.trans_eq (h.flat hb hx))
  · exact fun i a b ↦ or_congr Iff.rfl (h.vertex i a b)
  · exact fun i a b ↦ or_congr Iff.rfl (h.edge i a b)

private theorem Piece.open_other (h : Piece P) (x : Space) :
    IsOpen {y | depth y < depth x ∨ depth y = depth x ∧ y ∉ P} := by
  apply open_of_lower
  · rintro a b hab (hb | hb)
    · exact .inl (hab.trans hb)
    · exact .inl (hab.trans_eq hb.1)
  · exact fun i a b ↦ or_congr Iff.rfl (and_congr Iff.rfl (not_congr (h.vertex i a b)))
  · exact fun i a b ↦ or_congr Iff.rfl (and_congr Iff.rfl (not_congr (h.edge i a b)))

private theorem Piece.spec_eq (h : Piece P) {x y : Space} (hx : x ∈ P) (hy : y ∈ P)
    (hs : x ⤳ y) : x = y := by
  cases h with
  | vc i =>
    obtain ⟨a, rfl⟩ := hx
    obtain ⟨b, rfl⟩ := hy
    exact congrArg _ ((vcEmbedding i).isInducing.specializes_iff.mp hs).eq
  | ec i =>
    obtain ⟨a, rfl⟩ := hx
    obtain ⟨b, rfl⟩ := hy
    exact congrArg _ ((ecEmbedding i).isInducing.specializes_iff.mp hs).eq
  | _ => exact (mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm

private theorem has_piece (x : Space) : ∃ P, Piece P ∧ x ∈ P := by
  rcases x with ⟨i, (z | b) | b⟩ | ⟨i, (z | b) | b⟩
  · exact ⟨_, .vc i, mem_range_self z⟩
  · exact ⟨_, .vi i b, rfl⟩
  · exact ⟨_, .vo i b, rfl⟩
  · exact ⟨_, .ec i, mem_range_self z⟩
  · exact ⟨_, .ei i b, rfl⟩
  · exact ⟨_, .eo i b, rfl⟩

private theorem depth_lt {x y : Space} (hs : x ⤳ y) (hne : x ≠ y) :
    depth x < depth y := by
  obtain ⟨P, h, hy⟩ := has_piece y
  have hx := specializes_iff_forall_open.mp hs _ (h.open_with_lower hy) (Or.inr hy)
  exact hx.resolve_right fun hx ↦ hne (h.spec_eq hx hy hs)

private theorem predecessor (x : Space) (h : 0 < depth x) :
    ∃ y : Space, y ⤳ x ∧ depth y + 1 = depth x := by
  rcases x with ⟨i, z⟩ | ⟨i, (z | b) | b⟩
  · exact ⟨e i z, left dyadic i z, rfl⟩
  · exact False.elim (Nat.lt_irrefl 0 h)
  · exact ⟨e i (base (base 1)), specializes_iff_forall_open.mpr
      (fun _ hu hp ↦ (hu.2.1 i).1.2 b hp 1), rfl⟩
  · exact ⟨e i (base (pole false)), specializes_iff_forall_open.mpr
      (fun _ hu hp ↦ (hu.2.1 i).2 b hp (pole false)), rfl⟩

private theorem depth_le (g : Space ≃ₜ Space) (x : Space) : depth x ≤ depth (g x) := by
  induction h : depth x generalizing x with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    obtain ⟨y, hy, hd⟩ := predecessor x (by omega)
    have hl := ih y (show depth y = n by omega)
    have hn : y ≠ x := fun e ↦ by rw [e] at hd; omega
    exact Nat.succ_le_of_lt (hl.trans_lt (depth_lt (hy.map g.continuous) (g.injective.ne hn)))

private theorem depth_eq (g : Space ≃ₜ Space) (x : Space) : depth (g x) = depth x :=
  le_antisymm (by simpa using depth_le g.symm (g x)) (depth_le g x)

private theorem Piece.connected (h : Piece P) : IsConnected P := by
  cases h with
  | vc i => exact isConnected_range (vcEmbedding i).continuous
  | ec i => exact isConnected_range (ecEmbedding i).continuous
  | _ => exact isConnected_singleton

private theorem Piece.mapsTo (h : Piece P) (g : Space ≃ₜ Space)
    {x : Space} (hx : x ∈ P) (hg : g x ∈ P) : MapsTo g P P := by
  let U := {y | depth y < depth x ∨ y ∈ P}
  let V := {y | depth y < depth x ∨ depth y = depth x ∧ y ∉ P}
  have hs : IsPreconnected (g '' P) := h.connected.2.image g g.continuous.continuousOn
  have hf (y : Space) (hy : y ∈ g '' P) : depth y = depth x := by
    obtain ⟨z, hz, rfl⟩ := hy
    exact (depth_eq g z).trans (h.flat hz hx)
  have hc : g '' P ⊆ U ∪ V := by
    intro y hy
    by_cases hp : y ∈ P
    · exact .inl (.inr hp)
    · exact .inr (.inr ⟨hf y hy, hp⟩)
  intro z hz
  by_contra hn
  obtain ⟨y, hy, hu, hv⟩ := hs U V (h.open_with_lower hx) (h.open_other x) hc
    ⟨g x, mem_image_of_mem _ hx, .inr hg⟩
    ⟨g z, mem_image_of_mem _ hz, .inr ⟨hf _ (mem_image_of_mem _ hz), hn⟩⟩
  have hnl := (hf y hy).not_lt
  exact (hv.resolve_left hnl).2 (hu.resolve_left hnl)

/-- Each circle or singleton pole is preserved setwise near the identity. -/
theorem Piece.stable (h : Piece P) :
    let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
    ∀ᶠ (g : Space ≃ₜ Space) in 𝓝 (Homeomorph.refl Space), g '' P = P := by
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  obtain ⟨x, hx⟩ := h.connected.1
  have hc' : Continuous (fun g : Space ≃ₜ Space ↦ g.toContinuousMap) := continuous_induced_dom
  have hc : Continuous (fun g : Space ≃ₜ Space ↦ g x) :=
    (continuous_eval_const (F := C(Space, Space)) x).comp hc'
  filter_upwards [(hc.tendsto (Homeomorph.refl Space))
    ((h.open_with_lower hx).mem_nhds (Or.inr hx))] with g hg
  have hp : g x ∈ P := hg.resolve_left (depth_eq g x).not_lt
  refine Subset.antisymm (h.mapsTo g hx hp).image_subset ?_
  intro z hz
  exact ⟨g.symm z, h.mapsTo g.symm hp (by simpa) hz, g.apply_symm_apply z⟩

end TopologyByExample.Zigzag
