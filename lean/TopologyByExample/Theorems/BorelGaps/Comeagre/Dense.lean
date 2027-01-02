/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Direct.Mixed
public import TopologyByExample.Theorems.BorelGaps.Colours
import Mathlib.Topology.Separation.Regular

/-!
# A dense colour meets every countable list of dense open sets

A single parametrisation suffices. We keep finitely many labels and
codes that can cover them together with any ideal member in the current
open patch. The patches shrink around points of the given colour.
Disjointness of the colours makes diagonal unions possible there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation.Mixed

open Direct

private abbrev Cube := ℕ → Bool

variable {X : Type*} {p : X → Cube} {F : Set Cube} {f : Code → Set X}

private structure Patch (p : X → Cube) (F : Set Cube) (f : Code → Set X) where
  V : Set Cube
  op : IsOpen V
  meet : (F ∩ V).Nonempty
  W : Set Code
  L : Set X
  finite : L.Finite
  covers : Covers (range f) f (p ⁻¹' V) W L

private structure Step (n : ℕ) (G : Set Cube) (s t : Patch p F f) : Prop where
  small : closure t.V ⊆ s.V ∩ G
  fewer : t.W ⊆ s.W
  fixed : ∀ a ∈ t.W, ∀ b ∈ t.W, a n = b n
  more : s.L ⊆ t.L
  fresh : ∃ d ∈ t.L, d ∉ s.L ∧ p d ∈ s.V

/-- Choose a point of the first colour in the open set. Shrinking to
that point gives the diagonal unions used to retain cofinality. -/
private theorem advance (hi : Bipolar (range f))
    (hd : Disjoint (colour p (range f)) (colour p (orth (range f))))
    (hc : F ⊆ closure (F ∩ colour p (range f))) {G : Set Cube}
    (hg : IsOpen G) (hG : Dense (Subtype.val ⁻¹' G : Set F))
    (n : ℕ) (s : Patch p F f) : ∃ t, Step n G s t := by
  obtain ⟨w, hw, hw'⟩ := s.meet
  obtain ⟨z, hz, hz'⟩ := hG.inter_open_nonempty _
    (s.op.preimage continuous_subtypeVal) ⟨⟨w, hw⟩, hw'⟩
  obtain ⟨q, hq, hqF, hqJ⟩ :=
    mem_closure_iff.mp (hc z.property) _ (s.op.inter hg) ⟨hz, hz'⟩
  have hqC : ∀ A ∈ orth (range f), ¬ Acc p A q := fun A ha h ↦
    disjoint_left.mp hd hqJ ⟨A, ha, h⟩
  obtain ⟨_, _, ha⟩ := hqJ
  obtain ⟨d, ⟨_, hdv⟩, hdl⟩ :=
    (ha _ (s.op.mem_nhds hq.1)).exists_notMem_finite s.finite
  obtain ⟨T, ht, hT, hts⟩ := exists_mem_nhds_isClosed_subset ((s.op.inter hg).mem_nhds hq)
  obtain ⟨R, hr, hb⟩ := (nhds_basis_opens q).exists_antitone_subbasis
  let V (m : ℕ) := interior T ∩ R m
  have hv (m) : V m ⊆ T := inter_subset_left.trans interior_subset
  have hu : ∀ B : ℕ → Set X, (∀ m, B m ∈ range f) → (∀ m, B m ⊆ p ⁻¹' V m) →
      insert d (⋃ m, B m) ∈ range f := by
    intro B hB hs
    exact hi.subset (insert_union_mem hqC hb (fun m ↦ subset_bipolar _ (hB m))
      (fun m _ h ↦ (hs m h).2) d)
  obtain ⟨m, hm⟩ := s.covers.refine (d := d) hdv (D := fun m ↦ p ⁻¹' V m)
    (fun m _ h ↦ (hts (hv m h)).1) hu n
  let t : Patch p F f :=
    ⟨V m, isOpen_interior.inter (hr m).2,
      ⟨q, hqF, mem_interior_iff_mem_nhds.mpr ht, (hr m).1⟩,
      {b ∈ s.W | b n = m}, insert d s.L, s.finite.insert _, hm⟩
  exact ⟨t, (closure_minimal (hv m) hT).trans hts, fun _ h ↦ h.1,
    fun _ h _ h' ↦ h.2.trans h'.2.symm, subset_insert _ _, d, mem_insert _ _, hdl, hdv⟩

/-- A limit code covers the fresh labels. Their accumulation points
lie in all the required open sets by nesting of the patches. -/
private theorem limit (hf : ∀ x, IsClosed {a | x ∈ f a}) (hi : Bipolar (range f))
    {G : ℕ → Set Cube} (s : ℕ → Patch p F f) (h : ∀ n, Step n (G n) (s n) (s (n + 1))) :
    ∃ z ∈ colour p (range f), ∀ n, z ∈ G n := by
  have hl : Monotone fun n ↦ (s n).L := monotone_nat_of_le_succ fun n ↦ (h n).more
  have hv : Antitone fun n ↦ (s n).V :=
    antitone_nat_of_succ_le fun n _ hx ↦ ((h n).small (subset_closure hx)).1
  obtain ⟨a, ha⟩ := limit_code hf hl (fun n ↦ (s n).W)
    (antitone_nat_of_succ_le fun n ↦ (h n).fewer) (fun n ↦ (h n).fixed) (by
      intro n
      obtain ⟨b, hw, hb, _⟩ := (s n).covers ∅ (hi.finite_mem finite_empty) (empty_subset _)
      exact ⟨b, hw, hb⟩)
  choose d hd hnew hp using fun n ↦ (h n).fresh
  have hne : ∀ n m, n < m → d n ≠ d m := by
    intro n m hnm he
    exact hnew m (he ▸ hl hnm (hd n) : d m ∈ (s m).L)
  have hin : Function.Injective d := fun n m he ↦
    le_antisymm (le_of_not_gt fun h ↦ hne m n h he.symm)
      (le_of_not_gt fun h ↦ hne n m h he)
  have hs : range d ⊆ f a :=
    range_subset_iff.mpr fun n ↦ ha (mem_iUnion_of_mem (n + 1) (hd n))
  obtain ⟨z, hz⟩ := exists_acc p (infinite_range_of_injective hin)
  refine ⟨z, ⟨_, mem_range_self a, hz.mono hs⟩, fun n ↦ ((h n).small ?_).2⟩
  apply mem_closure_iff_nhds.mpr
  intro U hu
  obtain ⟨_, ⟨⟨m, rfl⟩, hm⟩, hmn⟩ :=
    (hz _ hu).exists_notMem_finite ((finite_Iic n).image d)
  exact ⟨p (d m), hm, hv (show n < m from lt_of_not_ge fun h ↦
    hmn ⟨m, h, rfl⟩) (hp m)⟩

/-- If the colour of a parametrised Fréchet ideal is dense in a nonempty
subspace, it meets every countable intersection of ambient open sets
dense on that subspace. The intersection may go beyond the subspace. -/
public theorem exists_colour_of_open {X : Type*} {p : X → ℕ → Bool}
    {F : Set (ℕ → Bool)} {f : Code → Set X} (hf : ∀ x, IsClosed {a | x ∈ f a})
    (hi : Bipolar (range f)) (hd : Disjoint (colour p (range f)) (colour p (orth (range f))))
    (hn : F.Nonempty) (hc : F ⊆ closure (F ∩ colour p (range f)))
    (G : ℕ → Set (ℕ → Bool)) (hg : ∀ n, IsOpen (G n))
    (hG : ∀ n, Dense (Subtype.val ⁻¹' G n : Set F)) :
    ∃ z ∈ colour p (range f), ∀ n, z ∈ G n := by
  have he : Covers (range f) f (p ⁻¹' univ) univ ∅ := by
    rintro _ ⟨a, rfl⟩ _
    exact ⟨a, mem_univ _, empty_subset _, Subset.rfl⟩
  let s₀ : Patch p F f :=
    ⟨univ, isOpen_univ, ⟨_, hn.choose_spec, mem_univ _⟩, univ, ∅, finite_empty, he⟩
  choose next hnext using fun n ↦ advance hi hd hc (hg n) (hG n) n
  exact limit hf hi (Nat.rec s₀ next) fun n ↦ hnext n _

end TopologyByExample.Alpha.Transversal.Separation.Mixed
