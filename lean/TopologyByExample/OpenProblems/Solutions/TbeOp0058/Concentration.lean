/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Minimal

/-!
# Concentration of leaf sets in minimal bad subtrees

Suppose two clopen sets of leaves depart from a fixed finite subtree along
different branches. Delete each in turn and take a map on its complement.
The maps agree near the fixed subtree. A cut without edges away from this
neighborhood lets us paste them, contradicting minimality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

variable {V α : Type} [TopologicalSpace V] (G : RootedGraph V)

/-- A nonempty clopen portion of a subtree consisting entirely of leaves. -/
structure Leaves (K M : Set V) : Prop where
  /-- The set is represented by an ambient clopen set. -/
  clopen : IsClopen M
  /-- At least one of its points is in the subtree. -/
  meets : (K ∩ M).Nonempty
  /-- No element has a strict descendant in the subtree. -/
  terminal : ∀ x ∈ K ∩ M, ∀ y ∈ K, G.ancestor x y → y = x

/-- Geometric properties used by the finite retraction construction. -/
structure Geometry where
  /-- First vertex on the root path outside the set. Used only for finite rooted subtrees
  and vertices outside them. -/
  first : Set V → V → V
  /-- In a tree a rooted graph image contains all predecessors of its vertices. -/
  image_down : ∀ (K : Set V) (f : V → V), G.Down K → G.root ∈ K → f G.root = G.root →
    (∀ x ∈ K, ∀ y ∈ K, G.adj x y → G.adj (f x) (f y)) → G.Down (f '' K)
  /-- There is no infinite strictly increasing sequence of root paths. -/
  no_ray : WellFounded fun q p ↦ G.ancestor p q ∧ ¬ G.ancestor q p
  /-- First exit lies outside the fixed subtree. -/
  outside : ∀ S : Set V, S.Finite → G.Down S → G.root ∈ S →
    ∀ x ∉ S, first S x ∉ S
  /-- First exit belongs to the path to the given vertex. -/
  on_path : ∀ S : Set V, S.Finite → G.Down S → G.root ∈ S →
    ∀ x ∉ S, G.ancestor (first S x) x
  /-- First exit precedes every vertex outside the fixed subtree on that path. -/
  earliest : ∀ S : Set V, S.Finite → G.Down S → G.root ∈ S →
    ∀ x ∉ S, ∀ y ∉ S, G.ancestor y x → G.ancestor (first S x) y
  /-- Infinite closed subtrees have clopen sets of leaves avoiding any finite set. -/
  abundant : ∀ K : Set V, IsClosed K → G.Down K → G.root ∈ K → K.Infinite →
    ∀ F : Set V, F.Finite → ∃ M, G.Leaves K M ∧ Disjoint F M
  /-- In a clopen set of leaves one can pass to a nonempty part on which first exit
  varies continuously. -/
  refine : ∀ K S M : Set V, IsClosed K → G.Down K → S ⊆ K → S.Finite → G.Down S →
    G.root ∈ S → G.Leaves K M → Disjoint S M →
    ∃ N ⊆ M, G.Leaves K N ∧ ContinuousOn (first S) (K ∩ N)
  /-- Away from a neighborhood of the fixed subtree, two compact sets in different
  branches can be separated by a clopen cut which no edge crosses. -/
  cut : ∀ S : Set V, S.Finite → G.Down S → G.root ∈ S →
    ∀ A B W : Set V, IsClosed A → IsClosed B → IsClopen W → S ⊆ W →
    Disjoint A W → Disjoint B W → (∀ x ∈ A, ∀ y ∈ B, first S x ≠ first S y) →
    ∃ U : Set V, IsClopen U ∧ A ⊆ U ∧ Disjoint B U ∧
      ∀ x ∉ W, ∀ y ∉ W, G.adj x y → (x ∈ U ↔ y ∈ U)

variable {G} {K L M S A B : Set V} {c : V → α}

/-- A clopen set of leaves on which the first exit map is continuous. -/
structure Patch (g : G.Geometry) (K S M : Set V) : Prop extends G.Leaves K M where
  /-- The fixed subtree contains no marked point. -/
  disjoint : Disjoint S M
  /-- Stability of the first exit on this patch. -/
  cont : ContinuousOn (g.first S) (K ∩ M)

/-- Leafhood is inherited by smaller subtrees. -/
theorem Leaves.restrict (h : G.Leaves K M) (hsub : L ⊆ K) (hne : (L ∩ M).Nonempty) :
    G.Leaves L M :=
  ⟨h.clopen, hne, fun x hx y hy ↦ h.terminal x ⟨hsub hx.1, hx.2⟩ y (hsub hy)⟩

/-- A patch with unchanged fixed subtree remains a patch after restriction. -/
theorem Patch.restrict {g : G.Geometry} (h : Patch g K S M) (hsub : L ⊆ K)
    (hne : (L ∩ M).Nonempty) : Patch g L S M :=
  ⟨h.toLeaves.restrict hsub hne, h.disjoint, h.cont.mono (fun _ hx ↦ ⟨hsub hx.1, hx.2⟩)⟩

/-- Deleting leaves leaves a rooted subtree. -/
theorem Leaves.down_diff (h : G.Leaves K M) (hd : G.Down K) : G.Down (K \ M) := by
  intro x y hx hxy
  have hy := hd hx.1 hxy
  exact ⟨hy, fun e ↦ hx.2 ((h.terminal y ⟨hy, e⟩ x hx.1 hxy).symm ▸ e)⟩

/-- Minimality supplies a map on the complement of any leaf patch disjoint from `S`. -/
theorem Leaves.delete (h : G.Leaves K M) (hmin : Minimal (G.Bad c S) K)
    (hd : Disjoint S M) : ∃ f, G.Good c S (K \ M) f := by
  obtain ⟨x, hx, hxm⟩ := h.meets
  exact good_of_minimal hmin (hmin.1.closed.sdiff h.clopen.isOpen)
    (h.down_diff hmin.1.down) (fun _ hs ↦ ⟨hmin.1.sub hs, disjoint_left.mp hd hs⟩)
    sdiff_subset (fun e ↦ (e hx).2 hxm)

private theorem shrink [ZeroDimensionalSpace V] {g : G.Geometry} (h : Patch g K S M)
    {x : V} (hx : x ∈ K ∩ M) {U : Set V} (hu : IsOpen U) (he : g.first S x ∈ U) :
    ∃ A ⊆ M, G.Leaves K A ∧ ∀ y ∈ K ∩ A, g.first S y ∈ U := by
  have hn : g.first S ⁻¹' U ∈ 𝓝[K ∩ M] x := h.cont x hx (hu.mem_nhds he)
  obtain ⟨W, hw, hxw, hs⟩ := mem_nhdsWithin.mp hn
  obtain ⟨A, ha, hxa, ham⟩ := exists_isClopen_mem_of_isOpen (hw.inter h.clopen.isOpen)
    ⟨hxw, hx.2⟩
  refine ⟨A, ham.trans inter_subset_right, ⟨ha, ⟨x, hx.1, hxa⟩, ?_⟩, ?_⟩
  · intro y hy
    exact h.terminal y ⟨hy.1, (ham hy.2).2⟩
  · intro y hy
    exact hs ⟨(ham hy.2).1, hy.1, (ham hy.2).2⟩

private theorem paste_maps [∀ x : V, Decidable (x ∈ A)] {W : Set V}
    {D E : Set V} {f h : V → V} (ha : IsClopen A) (hf : G.Good c S D f)
    (hh : G.Good c S E h) (hd : D ⊆ K) (he : E ⊆ K)
    (h₁ : K ∩ A ⊆ D) (h₂ : K \ A ⊆ E) (hwd : K ∩ W ⊆ D) (hwe : K ∩ W ⊆ E)
    (hw : EqOn f h W)
    (hcut : ∀ x ∉ W, ∀ y ∉ W, G.adj x y → (x ∈ A ↔ y ∈ A)) :
    G.Good c S K (A.piecewise f h) := by
  have left {x : V} (hx : x ∈ K) (hu : x ∈ A ∨ x ∈ W) :
      x ∈ D ∧ A.piecewise f h x = f x := by
    by_cases hxa : x ∈ A
    · exact ⟨h₁ ⟨hx, hxa⟩, A.piecewise_eqOn _ _ hxa⟩
    have hxw := hu.resolve_left hxa
    exact ⟨hwd ⟨hx, hxw⟩, (A.piecewise_eqOn_compl _ _ hxa).trans (hw hxw).symm⟩
  have right {x : V} (hx : x ∈ K) (hu : x ∉ A ∨ x ∈ W) :
      x ∈ E ∧ A.piecewise f h x = h x := by
    by_cases hxa : x ∈ A
    · have hxw := hu.resolve_left (not_not.mpr hxa)
      exact ⟨hwe ⟨hx, hxw⟩, (A.piecewise_eqOn _ _ hxa).trans (hw hxw)⟩
    exact ⟨h₂ ⟨hx, hxa⟩, A.piecewise_eqOn_compl _ _ hxa⟩
  refine ⟨piecewise_locallyConstant ha hf.lc hh.lc, ?_, ?_, ?_, ?_⟩
  · intro x hx
    by_cases hxa : x ∈ A
    · rw [A.piecewise_eqOn _ _ hxa]
      exact hd (hf.maps (h₁ ⟨hx, hxa⟩))
    · rw [A.piecewise_eqOn_compl _ _ hxa]
      exact he (hh.maps (h₂ ⟨hx, hxa⟩))
  · intro x hx
    by_cases hxa : x ∈ A
    · exact (A.piecewise_eqOn _ _ hxa).trans (hf.fixes hx)
    · exact (A.piecewise_eqOn_compl _ _ hxa).trans (hh.fixes hx)
  · intro x hx
    by_cases hxa : x ∈ A
    · rw [A.piecewise_eqOn _ _ hxa]
      exact hf.color _ (h₁ ⟨hx, hxa⟩)
    · rw [A.piecewise_eqOn_compl _ _ hxa]
      exact hh.color _ (h₂ ⟨hx, hxa⟩)
  · intro x hx y hy hxy
    by_cases hboth : (x ∈ A ∨ x ∈ W) ∧ (y ∈ A ∨ y ∈ W)
    · obtain ⟨hdx, hfx⟩ := left hx hboth.1
      obtain ⟨hdy, hfy⟩ := left hy hboth.2
      rw [hfx, hfy]
      exact hf.edge x hdx y hdy hxy
    have oth : (x ∉ A ∨ x ∈ W) ∧ (y ∉ A ∨ y ∈ W) := by
      by_cases hxw : x ∈ W
      · exact ⟨.inr hxw, .inl fun hya ↦ hboth ⟨.inr hxw, .inl hya⟩⟩
      by_cases hyw : y ∈ W
      · exact ⟨.inl fun hxa ↦ hboth ⟨.inl hxa, .inr hyw⟩, .inr hyw⟩
      have e := hcut x hxw y hyw hxy
      exact ⟨.inl fun hxa ↦ hboth ⟨.inl hxa, .inl (e.mp hxa)⟩,
        .inl fun hya ↦ hboth ⟨.inl (e.mpr hya), .inl hya⟩⟩
    obtain ⟨hex, hhx⟩ := right hx oth.1
    obtain ⟨hey, hhy⟩ := right hy oth.2
    rw [hhx, hhy]
    exact hh.edge x hex y hey hxy

/-- All clopen patches with continuous first exit in a minimal obstruction
depart the fixed subtree through the same vertex. -/
theorem concentration [ZeroDimensionalSpace V] [TotallySeparatedSpace V] (g : G.Geometry)
    (hmin : Minimal (G.Bad c S) K) (hs : S.Finite) (hd : G.Down S) (ho : G.root ∈ S)
    {x y : V} (ha : Patch g K S A) (hb : Patch g K S B)
    (hx : x ∈ K ∩ A) (hy : y ∈ K ∩ B) : g.first S x = g.first S y := by
  classical
  by_contra hn
  obtain ⟨U, hu, hxu, hyu⟩ := exists_isClopen_of_totally_separated hn
  obtain ⟨L, hla, hl, hlu⟩ := shrink ha hx hu.isOpen hxu
  obtain ⟨R, hrb, hr, hru⟩ := shrink hb hy hu.compl.isOpen hyu
  have hsl := ha.disjoint.mono_right hla
  have hsr := hb.disjoint.mono_right hrb
  obtain ⟨f, hf⟩ := hr.delete hmin hsr
  obtain ⟨h, hh⟩ := hl.delete hmin hsl
  let W := {v | f v = h v} \ (L ∪ R)
  have hw : IsClopen W :=
    (clopen_equalizer hf.lc hh.lc).diff (hl.clopen.union hr.clopen)
  have hsw : S ⊆ W := fun v hv ↦ ⟨(hf.fixes hv).trans (hh.fixes hv).symm,
    not_or.mpr ⟨disjoint_left.mp hsl hv, disjoint_left.mp hsr hv⟩⟩
  obtain ⟨Z, hz, hlz, hrz, hcut⟩ :=
    g.cut S hs hd ho (K ∩ L) (K ∩ R) W
      (hmin.1.closed.inter hl.clopen.isClosed) (hmin.1.closed.inter hr.clopen.isClosed) hw hsw
      (disjoint_left.mpr fun _ h₁ h₂ ↦ h₂.2 (.inl h₁.2))
      (disjoint_left.mpr fun _ h₁ h₂ ↦ h₂.2 (.inr h₁.2))
      (fun u hu v hv e ↦ hru v hv (e ▸ hlu u hu))
  apply hmin.1.fails (Z.piecewise f h)
  exact paste_maps (W := W) hz hf hh sdiff_subset sdiff_subset
    (fun _ h₁ ↦ ⟨h₁.1, fun e ↦ disjoint_left.mp hrz ⟨h₁.1, e⟩ h₁.2⟩)
    (fun _ h₁ ↦ ⟨h₁.1, fun e ↦ h₁.2 (hlz ⟨h₁.1, e⟩)⟩)
    (fun _ h₁ ↦ ⟨h₁.1, fun e ↦ h₁.2.2 (.inr e)⟩)
    (fun _ h₁ ↦ ⟨h₁.1, fun e ↦ h₁.2.2 (.inl e)⟩)
    (fun _ h₁ ↦ h₁.1) hcut

end TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph
