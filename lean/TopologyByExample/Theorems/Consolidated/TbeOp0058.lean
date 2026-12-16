/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.WellFounded
public import Mathlib.Order.Zorn
public import Mathlib.Tactic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0058`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0058/Minimal.lean
section _Consolidated_001

/-!
# Minimal obstructions to finite graph retractions

Work on a compact vertex space with a closed edge relation. All maps are defined
on the ambient vertex space and are locally constant, but their graph conditions
are imposed only on the specified subtree. Compactness of the set of violations
allows minimization over nested closed subtrees.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {V α : Type} [TopologicalSpace V]

/-- Clopen pasting preserves local constancy. -/
theorem piecewise_locallyConstant {U : Set V} [∀ x, Decidable (x ∈ U)] (hU : IsClopen U)
    {f g : V → α} (hf : IsLocallyConstant f) (hg : IsLocallyConstant g) :
    IsLocallyConstant (U.piecewise f g) := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  by_cases hx : x ∈ U
  · filter_upwards [hU.isOpen.mem_nhds hx, hf.eventually_eq x] with y hy he
    rw [piecewise_eq_of_mem _ _ _ hy, piecewise_eq_of_mem _ _ _ hx, he]
  · filter_upwards [hU.compl.isOpen.mem_nhds hx, hg.eventually_eq x] with y hy he
    rw [piecewise_eq_of_notMem _ _ _ hy, piecewise_eq_of_notMem _ _ _ hx, he]

/-- Membership in a clopen set is a locally constant color. -/
theorem mark_locallyConstant {M : Set V} (hM : IsClopen M) :
    IsLocallyConstant fun x ↦ x ∈ M := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  by_cases hx : x ∈ M
  · filter_upwards [hM.isOpen.mem_nhds hx] with y hy
    exact propext (iff_of_true hy hx)
  · filter_upwards [hM.compl.isOpen.mem_nhds hx] with y hy
    exact propext (iff_of_false hy hx)

/-- Any two locally constant functions have a clopen equalizer. -/
theorem clopen_equalizer {f g : V → α} (hf : IsLocallyConstant f) (hg : IsLocallyConstant g) :
    IsClopen {x | f x = g x} :=
  ⟨isOpen_compl_iff.mp (hf.prodMk hg {p | p.1 = p.2}ᶜ), hf.prodMk hg {p | p.1 = p.2}⟩

/-- A locally constant map can fix any finite subset of a totally separated space. -/
theorem exists_fixing [TotallySeparatedSpace V] (o : V) {F : Set V} (hF : F.Finite) :
    ∃ f : V → V, IsLocallyConstant f ∧ EqOn f id F := by
  classical
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨_, IsLocallyConstant.const o, fun _ h ↦ h.elim⟩
  | @insert i F hi hF ih =>
    obtain ⟨f, hf, hfix⟩ := ih
    have h (x : F) := exists_isClopen_of_totally_separated
      (show i ≠ x.val from fun e ↦ hi (e.symm ▸ x.property))
    choose U hu hiu hxu using h
    let W := ⋂ x, U x
    let : Finite F := hF
    have hw : IsClopen W := ⟨isClosed_iInter (fun x ↦ (hu x).isClosed),
      isOpen_iInter_of_finite (fun x ↦ (hu x).isOpen)⟩
    refine ⟨_, piecewise_locallyConstant hw (IsLocallyConstant.const i) hf, ?_⟩
    rintro x (rfl | hx)
    · exact W.piecewise_eqOn _ _ (mem_iInter.mpr hiu)
    have hxw : x ∉ W := fun e ↦ hxu ⟨x, hx⟩ (mem_iInter.mp e ⟨x, hx⟩)
    exact (W.piecewise_eqOn_compl _ _ hxw).trans (hfix hx)

omit [TopologicalSpace V] in
/-- A positive power of a finite-image endomorphism is a retraction. -/
theorem idempotent_power {f : V → V} (hf : (range f).Finite) :
    ∃ n : ℕ, 0 < n ∧ ∀ x, f^[n] (f^[n] x) = f^[n] x := by
  let : Finite (range f) := hf
  let g : range f → range f := fun x ↦ ⟨f x, mem_range_self _⟩
  obtain ⟨a, b, hab, h⟩ := Finite.exists_ne_map_eq_of_infinite (fun n : ℕ ↦ g^[n])
  wlog hlt : a < b generalizing a b
  · exact this b a hab.symm h.symm (lt_of_le_of_ne (not_lt.mp hlt) hab.symm)
  have he (n : ℕ) (x : range f) : (g^[n] x).val = f^[n] x.val := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [iterate_succ_apply', iterate_succ_apply']
      exact congrArg f ih
  have hperiod (x : V) : f^[b - a] (f^[a + 1] x) = f^[a + 1] x := by
    rw [← iterate_add_apply, show b - a + (a + 1) = b + 1 by omega,
      iterate_succ_apply, iterate_succ_apply]
    let y : range f := ⟨f x, mem_range_self _⟩
    exact (he b y).symm.trans ((congrArg Subtype.val (congrFun h.symm y)).trans (he a y))
  let n := (b - a) * (a + 1)
  have hn : a + 1 ≤ n := Nat.le_mul_of_pos_left _ (by omega)
  refine ⟨n, by omega, fun x ↦ ?_⟩
  have hnx : f^[n] x = f^[a + 1] (f^[n - (a + 1)] x) := by
    rw [← iterate_add_apply, Nat.add_sub_of_le hn]
  rw [hnx]
  exact iterate_mul f (b - a) (a + 1) ▸ iterate_fixed (hperiod _) (a + 1)

/-- Rooted graph data. The relation `ancestor` includes equality. -/
structure RootedGraph (V : Type) [TopologicalSpace V] where
  /-- Distinguished root. -/
  root : V
  /-- Edge relation in the vertex space. -/
  adj : V → V → Prop
  /-- Adjacency is closed. -/
  closed : IsClosed {z : V × V | adj z.1 z.2}
  /-- Membership of the first vertex in the path from the root to the second. -/
  ancestor : V → V → Prop
  /-- The root has no other ancestor. -/
  minimal : ∀ x, ancestor x root → x = root

namespace RootedGraph

variable (G : RootedGraph V)

/-- A rooted subtree contains every ancestor of each of its vertices. -/
def Down (K : Set V) : Prop :=
  ∀ ⦃x y⦄, x ∈ K → G.ancestor y x → y ∈ K

/-- A finite-image map fixing `S` and preserving the coloring and edges on `K`.
Finiteness of the image follows from compactness of the vertex space. -/
structure Good (c : V → α) (S K : Set V) (f : V → V) : Prop where
  /-- Local constancy controls the topology of the vertex space. -/
  lc : IsLocallyConstant f
  /-- The subtree maps into itself. -/
  maps : MapsTo f K K
  /-- The prescribed vertices stay fixed. -/
  fixes : EqOn f id S
  /-- Colors are preserved on the subtree. -/
  color : ∀ x ∈ K, c (f x) = c x
  /-- Edges are preserved on the subtree. -/
  edge : ∀ x ∈ K, ∀ y ∈ K, G.adj x y → G.adj (f x) (f y)

/-- Closed rooted subtree failing to admit a finite-image map. -/
structure Bad (c : V → α) (S K : Set V) : Prop where
  /-- Closedness of the subtree. -/
  closed : IsClosed K
  /-- All predecessors are retained. -/
  down : G.Down K
  /-- The subtree contains the prescribed vertices. -/
  sub : S ⊆ K
  /-- There is no admissible map. -/
  fails : ∀ f, ¬ G.Good c S K f

variable {G} {c : V → α} {S K : Set V} {f : V → V}

/-- A bad subtree must be infinite. -/
theorem Bad.infinite [TotallySeparatedSpace V] (h : G.Bad c S K) : K.Infinite := by
  intro hK
  obtain ⟨g, hg, he⟩ := exists_fixing G.root hK
  have hv : ∀ x ∈ K, g x = x := fun _ hx ↦ he hx
  exact h.fails g ⟨hg, fun x hx ↦ (hv x hx).symm ▸ hx, he.mono h.sub,
    fun x hx ↦ congrArg c (hv x hx), fun x hx y hy hxy ↦ by rwa [hv x hx, hv y hy]⟩

/-- A positive iterate satisfies the same constraints. -/
theorem Good.iterate (h : G.Good c S K f) {n : ℕ} (hn : 0 < n) : G.Good c S K f^[n] := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : n = 0
    · subst n
      exact h
    have hi := ih (by omega)
    rw [iterate_succ]
    exact ⟨h.lc.comp _, fun _ hx ↦ hi.maps (h.maps hx),
      fun x hx ↦ (congrArg f^[n] (h.fixes hx)).trans (hi.fixes hx),
      fun x hx ↦ (hi.color _ (h.maps hx)).trans (h.color _ hx),
      fun x hx y hy hxy ↦ hi.edge _ (h.maps hx) _ (h.maps hy) (h.edge x hx y hy hxy)⟩

/-- A good map can be replaced by a good retraction. -/
theorem Good.retraction [CompactSpace V] (h : G.Good c S K f) :
    ∃ g, G.Good c S K g ∧ ∀ x, g (g x) = g x := by
  obtain ⟨n, hn, he⟩ := idempotent_power h.lc.range_finite
  exact ⟨_, h.iterate hn, he⟩

private theorem lift_chain [CompactSpace V] {C : Set (Set V)}
    (hne : C.Nonempty) (hch : IsChain (· ⊆ ·) C) (hcl : ∀ A ∈ C, IsClosed A)
    {U : Set (V × V)} (hU : IsOpen U) (hsub : (⋂₀ C) ×ˢ (⋂₀ C) ⊆ U) :
    ∃ A ∈ C, A ×ˢ A ⊆ U := by
  by_contra! hn
  let : Nonempty C := hne.to_subtype
  let F : C → Set (V × V) := fun A ↦ (A.val ×ˢ A.val) ∩ Uᶜ
  have hm {A B : C} (h : A.val ⊆ B.val) : F A ⊆ F B := fun _ hx ↦
    ⟨prod_mono h h hx.1, hx.2⟩
  have hd : Directed (· ⊇ ·) F := by
    intro A B
    rcases hch.total A.property B.property with h | h
    · exact ⟨A, Subset.rfl, hm h⟩
    · exact ⟨B, hm h, Subset.rfl⟩
  have hc (A : C) : IsClosed (F A) := by
    have h := hcl _ A.property
    exact (h.prod h).inter hU.isClosed_compl
  have hnon (A : C) : (F A).Nonempty := by
    obtain ⟨z, hz, hh⟩ := not_subset.mp (hn _ A.property)
    exact ⟨z, hz, hh⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hd hnon (fun A ↦ (hc A).isCompact) hc
  have h (A : C) := mem_iInter.mp hz A
  exact (h (Classical.arbitrary C)).2 (hsub ⟨mem_sInter.mpr fun A ha ↦ (h ⟨A, ha⟩).1.1,
    mem_sInter.mpr fun A ha ↦ (h ⟨A, ha⟩).1.2⟩)

private theorem bad_chain [CompactSpace V] (hc : IsLocallyConstant c)
    {C : Set (Set V)} (hC : C ⊆ {L | G.Bad c S L}) (hch : IsChain (· ⊆ ·) C)
    (hne : C.Nonempty) : G.Bad c S (⋂₀ C) := by
  have hbad (A : Set V) (ha : A ∈ C) : G.Bad c S A := hC ha
  have hcl := fun A ha ↦ (hbad A ha).closed
  refine ⟨isClosed_sInter hcl, ?_, subset_sInter (fun A ha ↦ (hbad A ha).sub), ?_⟩
  · intro x y hx hy
    exact mem_sInter.mpr fun A ha ↦ (hbad A ha).down (mem_sInter.mp hx A ha) hy
  intro f hf
  let F : V × V → V × V := fun z ↦ (f z.1, f z.2)
  have hl : IsLocallyConstant F :=
    (hf.lc.comp_continuous continuous_fst).prodMk (hf.lc.comp_continuous continuous_snd)
  let U := {x | f x ∈ ⋂₀ C} ∩ {x | c (f x) = c x}
  let W := {z : V × V | G.adj z.1 z.2}ᶜ ∪ F ⁻¹' {z | G.adj z.1 z.2}
  have hu : IsOpen U := (hf.lc _).inter (clopen_equalizer (hf.lc.comp c) hc).isOpen
  have hw : IsOpen W := G.closed.isOpen_compl.union (hl _)
  have hs : (⋂₀ C) ×ˢ (⋂₀ C) ⊆ Prod.fst ⁻¹' U ∩ W := by
    intro z hz
    refine ⟨⟨hf.maps hz.1, hf.color _ hz.1⟩, ?_⟩
    by_cases h : G.adj z.1 z.2
    · exact .inr (hf.edge _ hz.1 _ hz.2 h)
    · exact .inl h
  obtain ⟨A, ha, hh⟩ := lift_chain hne hch hcl ((hu.preimage continuous_fst).inter hw) hs
  exact (hbad A ha).fails f ⟨hf.lc,
    fun x hx ↦ sInter_subset_of_mem ha (hh (a := (x, x)) ⟨hx, hx⟩).1.1,
    hf.fixes, fun x hx ↦ (hh (a := (x, x)) ⟨hx, hx⟩).1.2,
    fun x hx y hy hxy ↦ ((hh (a := (x, y)) ⟨hx, hy⟩).2).resolve_left (fun e ↦ e hxy)⟩

/-- Each bad subtree contains an inclusion-minimal bad subtree. -/
theorem Bad.minimal [CompactSpace V] (h : G.Bad c S K) (hc : IsLocallyConstant c) :
    ∃ L ⊆ K, Minimal (G.Bad c S) L := by
  apply zorn_superset_nonempty {L | G.Bad c S L} _ K h
  intro C hC hch hne
  exact ⟨⋂₀ C, bad_chain hc hC hch hne, fun _ ha ↦ sInter_subset_of_mem ha⟩

/-- Every proper closed subtree retaining the prescribed vertices is good. -/
theorem good_of_minimal (h : Minimal (G.Bad c S) K) {L : Set V} (hL : IsClosed L)
    (hd : G.Down L) (hs : S ⊆ L) (hsub : L ⊆ K) (hn : ¬ K ⊆ L) :
    ∃ f, G.Good c S L f := by
  by_contra! hf
  exact hn (h.2 (show G.Bad c S L from ⟨hL, hd, hs, hf⟩) hsub)

end RootedGraph
end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_001

-- Source: TbeOp0058/Concentration.lean
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: TbeOp0058/Leaves.lean
section _Consolidated_003

/-!
# Clopen sets of leaves from compactness and the absence of rays

Suppose each nonempty clopen set outside a finite set contains a nonterminal
vertex. Pass to a clopen subset on which the ancestor relation is closed.
The vertices strictly above this subset include a relatively open set.
Iteration and compactness of the product of the vertex spaces then give
one infinite branch, contrary to the hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

variable {V : Type} [TopologicalSpace V] {G : RootedGraph V}

private theorem infinite_sequence [CompactSpace V]
    (P : ℕ → Set V) (R : ℕ → Set (V × V))
    (hp : ∀ n, (P n).Nonempty)
    (hr : ∀ n, IsClosed (R n))
    (hs : ∀ n, ∀ y ∈ P (n + 1), ∃ x ∈ P n, (x, y) ∈ R n) :
    ∃ a : ℕ → V, ∀ n, (a n, a (n + 1)) ∈ R n := by
  let T (n : ℕ) := {a : ℕ → V | ∀ k < n, (a k, a (k + 1)) ∈ R k}
  have ht (n : ℕ) : IsClosed (T n) := by
    have he : T n = ⋂ k < n, (fun a : ℕ → V ↦ (a k, a (k + 1))) ⁻¹' R k := by
      ext f
      rw [mem_iInter₂]
      rfl
    rw [he]
    exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
      (hr k).preimage ((continuous_apply k).prodMk (continuous_apply (k + 1)))
  have hc (n : ℕ) : ∀ y ∈ P n, ∃ a ∈ T n, a n = y := by
    induction n with
    | zero => exact fun y _ ↦ ⟨fun _ ↦ y, fun _ h ↦ (Nat.not_lt_zero _ h).elim, rfl⟩
    | succ n ih =>
      intro y hy
      obtain ⟨x, hx, he⟩ := hs n y hy
      obtain ⟨a, ha, hax⟩ := ih x hx
      refine ⟨update a (n + 1) y, ?_, update_self _ _ _⟩
      intro k hk
      rw [update_of_ne (show k ≠ n + 1 by omega)]
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hk) with rfl | h
      · rwa [update_self, hax]
      · rw [update_of_ne (show k + 1 ≠ n + 1 by omega)]
        exact ha k h
  have hne (n : ℕ) : (T n).Nonempty := by
    obtain ⟨y, hy⟩ := hp n
    obtain ⟨a, ha, _⟩ := hc n y hy
    exact ⟨a, ha⟩
  obtain ⟨a, ha⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T
    (fun n _ h k hk ↦ h k (by omega)) hne (ht 0).isCompact ht
  exact ⟨a, fun n ↦ mem_iInter.mp ha (n + 1) n (Nat.lt_succ_self _)⟩

variable [CompactSpace V] [T2Space V] [ZeroDimensionalSpace V]

/-- On a smaller nonempty clopen set, one of the closed sets in a countable
cover applies throughout the given compact subspace. -/
theorem clopen_refinement {ι : Type} [Countable ι] {K U : Set V}
    (hK : IsClosed K) (hU : IsOpen U) (hne : (K ∩ U).Nonempty)
    (C : ι → Set V) (hc : ∀ i, IsClosed (C i)) (hcov : K ∩ U ⊆ ⋃ i, C i) :
    ∃ M ⊆ U, IsClopen M ∧ (K ∩ M).Nonempty ∧ ∃ i, K ∩ M ⊆ C i := by
  obtain ⟨x, hx, hxu⟩ := hne
  obtain ⟨A, ha, hxa, hau⟩ := exists_isClopen_mem_of_isOpen hU hxu
  let L := K ∩ A
  let : CompactSpace L := isCompact_iff_compactSpace.mp (hK.inter ha.isClosed).isCompact
  let : Nonempty L := ⟨⟨x, hx, hxa⟩⟩
  have hall : ⋃ i, (Subtype.val : L → V) ⁻¹' C i = univ := by
    rw [← preimage_iUnion]
    exact eq_univ_of_forall fun y ↦ hcov ⟨y.property.1, hau y.property.2⟩
  obtain ⟨i, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (fun i ↦ (hc i).preimage continuous_subtypeVal) hall
  obtain ⟨B, hb, he⟩ := isOpen_induced_iff.mp
    (isOpen_interior (s := (Subtype.val : L → V) ⁻¹' C i))
  rw [← he] at hy
  obtain ⟨M, hm, hym, hma⟩ := exists_isClopen_mem_of_isOpen (ha.isOpen.inter hb)
    (show y.val ∈ A ∩ B from ⟨y.property.2, hy⟩)
  refine ⟨M, hma.trans (inter_subset_left.trans hau), hm, ⟨y, y.property.1, hym⟩, i, ?_⟩
  intro z hz
  let w : L := ⟨z, hz.1, (hma hz.2).1⟩
  have hw : w ∈ Subtype.val ⁻¹' B := (hma hz.2).2
  rw [he] at hw
  exact show w ∈ (Subtype.val : L → V) ⁻¹' C i from interior_subset hw

/-- Countably many closed pieces on which the full relation of ancestors to
their descendants is closed in the product. -/
def ClosedLevels (G : RootedGraph V) : Prop :=
  ∃ C : ℕ → Set V, (∀ n, IsClosed (C n)) ∧ (⋃ n, C n) = univ ∧
    (∀ n, IsClosed {p : V × V | p.2 ∈ C n ∧ G.ancestor p.1 p.2}) ∧
    ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, G.ancestor x y → x = y

/-- In the presence of lower semicontinuity of root paths, compactness and
the absence of rays imply the existence of clopen patches of leaves. -/
theorem abundant_of_no_ray
    (hrefl : ∀ x, G.ancestor x x)
    (htrans : ∀ x y z, G.ancestor x y → G.ancestor y z → G.ancestor x z)
    (hfin : ∀ x, {y | G.ancestor y x}.Finite)
    (hanti : ∀ x y, G.ancestor x y → G.ancestor y x → x = y)
    (hwf : WellFounded fun q p ↦ G.ancestor p q ∧ ¬ G.ancestor q p)
    (hlevel : G.ClosedLevels)
    (hopen : ∀ U : Set V, IsClopen U → IsOpen {x | ∃ y ∈ U, G.ancestor y x})
    {K : Set V} (hk : IsClosed K) (hd : G.Down K) (hinf : K.Infinite)
    {F : Set V} (hf : F.Finite) : ∃ M, G.Leaves K M ∧ Disjoint F M := by
  classical
  by_contra hn
  obtain ⟨C, hc, hcov, hr, hnc⟩ := hlevel
  let E := ⋃ x ∈ F, {y | G.ancestor y x}
  have he : E.Finite := hf.biUnion fun x _ ↦ hfin x
  have hfe : F ⊆ E := fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hrefl x⟩
  have hed : G.Down E := by
    intro x y hx hxy
    obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨z, hz, htrans y x z hxy hxz⟩
  let P := {M : Set V | M ⊆ Eᶜ ∧ IsClopen M ∧ (K ∩ M).Nonempty ∧ ∃ i, K ∩ M ⊆ C i}
  obtain ⟨x, hx, hxf⟩ := not_subset.mp (show ¬ K ⊆ E from fun h ↦ hinf (he.subset h))
  obtain ⟨A, ha⟩ : P.Nonempty :=
    clopen_refinement hk he.isClosed.isOpen_compl ⟨x, hx, hxf⟩ C hc
      (by rw [hcov]; exact subset_univ _)
  have step (M : P) : ∃ N : P, Disjoint M.val N.val ∧
      ∀ y ∈ K ∩ N.val, ∃ z ∈ K ∩ M.val, G.ancestor z y := by
    have hdis : Disjoint F M.val := disjoint_left.mpr fun _ h₁ h₂ ↦ M.property.1 h₂ (hfe h₁)
    have hnt : ¬ ∀ u ∈ K ∩ M.val, ∀ v ∈ K, G.ancestor u v → v = u :=
      fun h ↦ hn ⟨M.val, ⟨M.property.2.1, M.property.2.2.1, h⟩, hdis⟩
    push Not at hnt
    obtain ⟨u, hu, v, hv, huv, hne⟩ := hnt
    obtain ⟨i, hi⟩ := M.property.2.2.2
    have hmv : v ∉ M.val := fun h ↦ hne (hnc i u (hi hu) v (hi ⟨hv, h⟩) huv).symm
    have hne' : (K ∩ ({y | ∃ z ∈ M.val, G.ancestor z y} \ M.val)).Nonempty :=
      ⟨v, hv, ⟨u, hu.2, huv⟩, hmv⟩
    obtain ⟨N, hnu, hcl, hnk, hni⟩ := clopen_refinement hk
      ((hopen _ M.property.2.1).sdiff M.property.2.1.isClosed) hne' C hc
      (by rw [hcov]; exact subset_univ _)
    have hnf : N ⊆ Eᶜ := by
      intro y hy
      obtain ⟨z, hz, hzy⟩ := (hnu hy).1
      exact fun e ↦ M.property.1 hz (hed e hzy)
    refine ⟨⟨N, hnf, hcl, hnk, hni⟩,
      disjoint_right.mpr fun _ h ↦ (hnu h).2, ?_⟩
    intro y hy
    obtain ⟨z, hz, hzy⟩ := (hnu hy.2).1
    exact ⟨z, ⟨hd hy.1 hzy, hz⟩, hzy⟩
  choose next hdis hstep using step
  let M : ℕ → P := Nat.rec ⟨A, ha⟩ fun _ a ↦ next a
  let L (n : ℕ) := K ∩ (M n).val
  let R (n : ℕ) := {p : V × V | p.1 ∈ L n ∧ p.2 ∈ L (n+1) ∧ G.ancestor p.1 p.2}
  have hcl (n : ℕ) : IsClosed (L n) := hk.inter (M n).property.2.1.isClosed
  have hrn (n : ℕ) : IsClosed (R n) := by
    obtain ⟨i, hi⟩ := (M (n+1)).property.2.2.2
    have heq : R n = (L n ×ˢ L (n+1)) ∩
        {p : V × V | p.2 ∈ C i ∧ G.ancestor p.1 p.2} := by
      ext p
      exact ⟨fun h ↦ ⟨⟨h.1, h.2.1⟩, hi h.2.1, h.2.2⟩, fun h ↦ ⟨h.1.1, h.1.2, h.2.2⟩⟩
    rw [heq]
    exact ((hcl n).prod (hcl (n+1))).inter (hr i)
  obtain ⟨a, ha'⟩ := infinite_sequence L R (fun n ↦ (M n).property.2.2.1) hrn (by
    intro n y hy
    obtain ⟨z, hz, hzy⟩ := hstep (M n) y hy
    exact ⟨z, hz, hz, hy, hzy⟩)
  refine (wellFounded_iff_isEmpty_descending_chain.mp hwf).elim ?_
  refine ⟨a, fun n ↦ ⟨(ha' n).2.2, ?_⟩⟩
  intro e
  have eq := hanti _ _ (ha' n).2.2 e
  exact disjoint_left.mp (hdis (M n)) (ha' n).1.2 (eq.symm ▸ (ha' n).2.1.2)

end TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

end
end _Consolidated_003

-- Source: TbeOp0058/Retraction.lean
section _Consolidated_004

/-!
# Finite retractions of compact rooted graphs

Mark a clopen set of leaves in a minimal obstruction to a finite retraction.
Deleting another such set yields a retraction onto a larger fixed subtree.
Its image must contain the first exit toward the marked leaves. Any new
obstruction has to meet the deleted set, so its next mark can be chosen
strictly farther out. Well-foundedness rules out all obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

variable {V α : Type} [TopologicalSpace V] {G : RootedGraph V} (g : G.Geometry)
    {K S M : Set V} {c : V → α}

/-- A vertex lies on a forced branch if it is the first exit towards a marked
clopen patch in a minimal obstruction, for some coloring and fixed subtree. -/
def Forced (p : V) : Prop :=
  ∃ (β : Type) (d : V → β) (T L A : Set V) (u : V),
    IsLocallyConstant d ∧ Minimal (G.Bad d T) L ∧ T.Finite ∧ G.Down T ∧ G.root ∈ T ∧
    Patch g L T A ∧ (∀ x y, d x = d y → y ∈ A → x ∈ A) ∧ u ∈ L ∩ A ∧ p = g.first T u

variable [CompactSpace V]

/-- Refining a coloring by membership of a patch and minimizing again retains
at least one point of the patch. -/
theorem mark_patch (hc : IsLocallyConstant c) (hmin : Minimal (G.Bad c S) K)
    (hs : S.Finite) (hd : G.Down S) (ho : G.root ∈ S) (hm : Patch g K S M) :
    ∃ u ∈ K ∩ M, Forced g (g.first S u) := by
  let d : V → α × Prop := fun x ↦ (c x, x ∈ M)
  have hdl : IsLocallyConstant d := hc.prodMk (mark_locallyConstant hm.clopen)
  have hb : G.Bad d S K := by
    refine ⟨hmin.1.closed, hmin.1.down, hmin.1.sub, ?_⟩
    intro f hf
    exact hmin.1.fails f ⟨hf.lc, hf.maps, hf.fixes,
      fun _ hx ↦ congrArg Prod.fst (hf.color _ hx), hf.edge⟩
  obtain ⟨L, hlk, hl⟩ := hb.minimal hdl
  have hne : (L ∩ M).Nonempty := by
    by_contra hn
    obtain ⟨x, hx, hxm⟩ := hm.meets
    have hn' : ¬ K ⊆ L := fun e ↦ hn ⟨x, e hx, hxm⟩
    obtain ⟨f, hf⟩ := good_of_minimal hmin hl.1.closed hl.1.down hl.1.sub hlk hn'
    apply hl.1.fails f
    refine ⟨hf.lc, hf.maps, hf.fixes, ?_, hf.edge⟩
    intro x hx
    exact Prod.ext (hf.color x hx) (propext (iff_of_false
      (fun e ↦ hn ⟨f x, hf.maps hx, e⟩) (fun e ↦ hn ⟨x, hx, e⟩)))
  obtain ⟨u, hu⟩ := hne
  refine ⟨u, ⟨hlk hu.1, hu.2⟩, α × Prop, d, S, L, M, u, hdl, hl, hs, hd, ho,
    hm.restrict hlk ⟨u, hu⟩, ?_, hu, rfl⟩
  intro x y e hy
  exact Eq.mpr (congrArg Prod.snd e) hy

omit [CompactSpace V] in
private theorem choose_patch (hk : IsClosed K) (hkd : G.Down K)
    (hsk : S ⊆ K) (hs : S.Finite) (hd : G.Down S) (ho : G.root ∈ S)
    (hinf : K.Infinite) {F : Set V} (hf : F.Finite) (hsf : S ⊆ F) :
    ∃ B, Patch g K S B ∧ Disjoint F B := by
  obtain ⟨M, hm, hfm⟩ := g.abundant K hk hkd (hsk ho) hinf F hf
  have hsm := hfm.mono_left hsf
  obtain ⟨B, hbm, hb, hcont⟩ :=
    g.refine K S M hk hkd hsk hs hd ho hm hsm
  exact ⟨B, ⟨hb, hsm.mono_right hbm, hcont⟩, hfm.mono_right hbm⟩

variable [TotallySeparatedSpace V] [ZeroDimensionalSpace V]

/-- A forced branch must extend past its first exit. -/
theorem advance {p : V} (hp : Forced g p) :
    ∃ q, (G.ancestor p q ∧ ¬ G.ancestor q p) ∧ Forced g q := by
  rcases hp with ⟨β, d, T, L, A, u, hc, hl, ht, hd, ho, ha, hmark, hu, rfl⟩
  obtain ⟨B, hb, hbu⟩ := choose_patch g hl.1.closed hl.1.down hl.1.sub ht hd ho
    hl.1.infinite (ht.insert u) (subset_insert _ _)
  have hub : u ∈ L \ B := ⟨hu.1, disjoint_left.mp hbu (mem_insert _ _)⟩
  obtain ⟨f₀, hf₀⟩ := hb.toLeaves.delete hl hb.disjoint
  obtain ⟨f, hf, hff⟩ := hf₀.retraction
  let H := f '' (L \ B)
  have hfin : H.Finite := hf.lc.range_finite.subset (image_subset_range _ _)
  have hdom : T ⊆ L \ B := fun _ hx ↦ ⟨hl.1.sub hx, disjoint_left.mp hb.disjoint hx⟩
  have hth : T ⊆ H := fun x hx ↦ ⟨x, hdom hx, hf.fixes hx⟩
  have hdown : G.Down H :=
    g.image_down _ f (hb.toLeaves.down_diff hl.1.down) (hdom ho) (hf.fixes ho) hf.edge
  have hhl : H ⊆ L \ B := image_subset_iff.mpr hf.maps
  have hfixed : EqOn f id H := by
    rintro _ ⟨v, _, rfl⟩
    exact hff v
  have hfu : f u ∈ L ∩ A :=
    ⟨(hf.maps hub).1, hmark _ _ (hf.color _ hub) hu.2⟩
  have hpH : g.first T u ∈ H := by
    rw [concentration g hl ht hd ho ha ha hu hfu]
    exact hdown (show f u ∈ H from ⟨u, hub, rfl⟩)
      (g.on_path T ht hd ho _ (disjoint_right.mp ha.disjoint hfu.2))
  have hb' : G.Bad d H L := by
    refine ⟨hl.1.closed, hl.1.down, hhl.trans sdiff_subset, ?_⟩
    intro k hk
    exact hl.1.fails k ⟨hk.lc, hk.maps, hk.fixes.mono hth, hk.color, hk.edge⟩
  obtain ⟨K', hkl, hk⟩ := hb'.minimal hc
  have hmeet : (K' ∩ B).Nonempty := by
    by_contra hn
    have hsub : K' ⊆ L \ B := fun x hx ↦ ⟨hkl hx, fun h ↦ hn ⟨x, hx, h⟩⟩
    exact hk.1.fails f ⟨hf.lc, fun x hx ↦ hk.1.sub ⟨x, hsub hx, rfl⟩, hfixed,
      fun x hx ↦ hf.color x (hsub hx),
      fun x hx y hy ↦ hf.edge x (hsub hx) y (hsub hy)⟩
  have hdis : Disjoint H B := disjoint_left.mpr fun _ h ↦ (hhl h).2
  obtain ⟨N, hnb, hn, hcont⟩ := g.refine K' H B hk.1.closed hk.1.down hk.1.sub hfin hdown
    (hth ho) (hb.toLeaves.restrict hkl hmeet) hdis
  obtain ⟨v, hv, hvf⟩ := mark_patch g hc hk hfin hdown (hth ho)
    (show Patch g K' H N from ⟨hn, hdis.mono_right hnb, hcont⟩)
  have hvh : v ∉ H := disjoint_right.mp hdis (hnb hv.2)
  have hq := g.outside H hfin hdown (hth ho) v hvh
  refine ⟨g.first H v, ⟨?_, fun e ↦ hq (hdown hpH e)⟩, hvf⟩
  rw [concentration g hl ht hd ho ha hb hu ⟨hkl hv.1, hnb hv.2⟩]
  exact g.earliest T ht hd ho v (fun e ↦ hvh (hth e)) _ (fun e ↦ hq (hth e))
    (g.on_path H hfin hdown (hth ho) v hvh)

/-- The absence of infinite rays rules out every forced branch. -/
theorem not_forced (p : V) : ¬ Forced g p := by
  induction p using g.no_ray.induction with
  | h p ih =>
    intro hp
    obtain ⟨q, hq, hqf⟩ := advance g hp
    exact ih q hq hqf

include g in
/-- A compact rooted graph satisfying the geometric hypotheses has a
color-preserving finite retraction fixing any specified finite rooted subtree. -/
theorem exists_retraction (hc : IsLocallyConstant c) (hs : S.Finite) (hd : G.Down S)
    (ho : G.root ∈ S) :
    ∃ f, G.Good c S univ f ∧ ∀ x, f (f x) = f x := by
  by_contra hn
  have hb : G.Bad c S univ := by
    refine ⟨isClosed_univ, fun _ _ _ _ ↦ mem_univ _, subset_univ _, ?_⟩
    exact fun _ hf ↦ hn hf.retraction
  obtain ⟨L, _, hl⟩ := hb.minimal hc
  obtain ⟨A, ha, _⟩ := choose_patch g hl.1.closed hl.1.down hl.1.sub hs hd ho
    hl.1.infinite hs Subset.rfl
  obtain ⟨u, _, hu⟩ := mark_patch g hc hl hs hd ho ha
  exact not_forced g (g.first S u) hu

end TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

end
end _Consolidated_004

-- Source: TbeOp0058/Paths.lean
section _Consolidated_005

/-!
# Root paths and compact levels

Use an intrinsic definition of a vertex on the path from the root. Such a vertex
must occur on every walk to the endpoint. In a tree every pair of adjacent vertices
is comparable in this order. We derive the predecessor and continuity results needed
for the compact graph construction from these two facts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

variable {V : Type} [TopologicalSpace V] (G : RootedGraph V)

/-- An initial segment of a sequence which follows the adjacency relation. -/
def Walk (x : V) (n : ℕ) (p : ℕ → V) : Prop :=
  p 0 = x ∧ ∀ i < n, G.adj (p i) (p (i + 1))

/-- Intrinsic tree conditions in terms of walks. -/
structure Paths : Prop where
  /-- Every vertex is reached from the root. -/
  reach : ∀ x, ∃ (n : ℕ) (p : ℕ → V), G.Walk G.root n p ∧ p n = x
  /-- The ancestors are exactly the unavoidable vertices. -/
  unavoidable : ∀ x y, G.ancestor y x ↔
    ∀ n p, G.Walk G.root n p → p n = x → ∃ i ≤ n, p i = y
  /-- Adjacent vertices are comparable. -/
  comparable : ∀ x y, G.adj x y → G.ancestor x y ∨ G.ancestor y x

variable {G} {n : ℕ} {p : ℕ → V} {x y : V}

/-- Shortening a walk at its far end. -/
theorem Walk.trunc (h : G.Walk x n p) {m : ℕ} (hm : m ≤ n) : G.Walk x m p :=
  ⟨h.1, fun i hi ↦ h.2 i (hi.trans_le hm)⟩

/-- Append one edge to a walk. -/
theorem Walk.snoc (h : G.Walk x n p) (hy : G.adj (p n) y) :
    G.Walk x (n + 1) (Function.update p (n + 1) y) := by
  refine ⟨?_, ?_⟩
  · rw [Function.update_of_ne (by omega : 0 ≠ n + 1)]
    exact h.1
  intro i hi
  rw [Function.update_of_ne (by omega : i ≠ n+1)]
  rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | e
  · rwa [Function.update_self]
  rw [Function.update_of_ne (by omega : i+1 ≠ n+1)]
  exact h.2 _ e

namespace Paths

variable (t : G.Paths)

/-- Graph distance from the root. -/
noncomputable def height (x : V) : ℕ := by
  classical
  exact Nat.find (t.reach x)

/-- Every vertex has a shortest walk from the root. -/
theorem shortest (x : V) : ∃ p, G.Walk G.root (t.height x) p ∧ p (t.height x) = x := by
  classical
  exact Nat.find_spec (t.reach x)

/-- Any walk bounds the distance to its endpoint. -/
theorem height_le (h : G.Walk G.root n p) : t.height (p n) ≤ n := by
  classical
  exact Nat.find_min' (t.reach (p n)) ⟨p, h, rfl⟩

include t in
/-- Each vertex is its own ancestor. -/
theorem refl (x : V) : G.ancestor x x :=
  (t.unavoidable _ _).mpr fun n _ _ e ↦ ⟨n, le_rfl, e⟩

include t in
/-- An ancestor of an ancestor is an ancestor. -/
theorem trans (x y z : V) (h : G.ancestor x y) (k : G.ancestor y z) : G.ancestor x z := by
  apply (t.unavoidable _ _).mpr
  intro n p hp e
  obtain ⟨i, hi, he⟩ := (t.unavoidable _ _).mp k _ _ hp e
  obtain ⟨j, hj, hjx⟩ := (t.unavoidable _ _).mp h _ _ (hp.trunc hi) he
  exact ⟨j, hj.trans hi, hjx⟩

/-- Strict ancestors have smaller height. -/
theorem lower (h : G.ancestor x y) (hne : x ≠ y) : t.height x < t.height y := by
  obtain ⟨p, hp, he⟩ := t.shortest y
  obtain ⟨i, hi, hix⟩ := (t.unavoidable _ _).mp h _ _ hp he
  have hl := t.height_le (hp.trunc hi)
  rw [hix] at hl
  exact hl.trans_lt (lt_of_le_of_ne hi fun e ↦ hne (hix.symm.trans (e ▸ he)))

include t in
/-- Antisymmetry follows by comparing distances. -/
theorem antisymm (x y : V) (h : G.ancestor x y) (k : G.ancestor y x) : x = y := by
  by_contra hn
  exact (t.lower h hn).asymm (t.lower k (Ne.symm hn))

include t in
/-- A root path is finite. -/
theorem finite (x : V) : {y | G.ancestor y x}.Finite := by
  obtain ⟨p, hp, he⟩ := t.shortest x
  refine ((finite_Iic (t.height x)).image p).subset ?_
  intro y hy
  obtain ⟨i, hi, hiy⟩ := (t.unavoidable _ _).mp hy _ _ hp he
  exact ⟨i, hi, hiy⟩

/-- The height increases by at most one on an edge. -/
theorem height_edge (h : G.adj x y) : t.height y ≤ t.height x + 1 := by
  obtain ⟨p, hp, he⟩ := t.shortest x
  have h' := t.height_le (hp.snoc (y := y) (by rwa [he]))
  rwa [Function.update_self] at h'

/-- Every position on a shortest walk realizes its own distance. -/
theorem exact_height (hp : G.Walk G.root n p) (he : t.height (p n) = n)
    (i : ℕ) (hi : i ≤ n) : t.height (p i) = i := by
  induction hi using Nat.decreasingInduction with
  | self => exact he
  | of_succ i hi ih =>
    have h := t.height_edge (hp.2 i hi)
    have k := t.height_le (hp.trunc hi.le)
    omega

/-- All steps of a shortest walk point away from the root. -/
theorem along (hp : G.Walk G.root n p) (he : t.height (p n) = n)
    (i j : ℕ) (hij : i ≤ j) (hj : j ≤ n) : G.ancestor (p i) (p j) := by
  induction j, hij using Nat.le_induction with
  | base => exact t.refl _
  | succ j hij ih =>
    have hx := t.exact_height hp he j (by omega)
    have hy := t.exact_height hp he (j+1) hj
    apply t.trans _ (p j) _ (ih (by omega))
    rcases t.comparable _ _ (hp.2 j hj) with h | h
    · exact h
    by_cases eq : p (j+1) = p j
    · rw [eq]
      exact t.refl _
    have := t.lower h eq
    omega

include t in
/-- An edge-preserving map fixing the root takes a subtree to a subtree. -/
theorem image_down (K : Set V) (f : V → V) (hd : G.Down K) (hfix : f G.root = G.root)
    (hf : ∀ a ∈ K, ∀ b ∈ K, G.adj a b → G.adj (f a) (f b)) : G.Down (f '' K) := by
  rintro _ y ⟨x, hx, rfl⟩ hy
  obtain ⟨p, hp, he⟩ := t.shortest x
  have h (i : ℕ) (hi : i ≤ t.height x) : p i ∈ K :=
    hd (show p (t.height x) ∈ K from he.symm ▸ hx) (t.along hp (by rw [he]) i _ hi le_rfl)
  have hw : G.Walk G.root (t.height x) (f ∘ p) :=
    ⟨(congrArg f hp.1).trans hfix, fun i hi ↦ hf _ (h i hi.le) _ (h (i+1) hi) (hp.2 i hi)⟩
  obtain ⟨i, hi, hiy⟩ := (t.unavoidable _ _).mp hy _ _ hw (congrArg f he)
  exact ⟨p i, h i hi, hiy⟩

include t in
/-- The ancestors of each vertex form a chain. -/
theorem chain (x y z : V) (hy : G.ancestor y x) (hz : G.ancestor z x) :
    G.ancestor y z ∨ G.ancestor z y := by
  obtain ⟨p, hp, he⟩ := t.shortest x
  obtain ⟨i, hi, rfl⟩ := (t.unavoidable _ _).mp hy _ _ hp he
  obtain ⟨j, hj, rfl⟩ := (t.unavoidable _ _).mp hz _ _ hp he
  rcases le_total i j with h | h
  · exact .inl (t.along hp (by rw [he]) i j h hj)
  · exact .inr (t.along hp (by rw [he]) j i h hi)

/-- Least-height ancestor outside the prescribed subtree. -/
noncomputable def first (S : Set V) (x : V) : V := by
  classical
  exact if hx : x ∈ S then x else
    (Set.exists_min_image {y | G.ancestor y x ∧ y ∉ S} t.height
      ((t.finite x).subset (fun _ h ↦ h.1)) ⟨x, t.refl x, hx⟩).choose

/-- Basic properties of the first exit. -/
theorem first_spec {S : Set V} (hx : x ∉ S) :
    (G.ancestor (t.first S x) x ∧ t.first S x ∉ S) ∧
      ∀ y ∉ S, G.ancestor y x → G.ancestor (t.first S x) y := by
  classical
  have h : (G.ancestor (t.first S x) x ∧ t.first S x ∉ S) ∧
      ∀ y ∈ {z | G.ancestor z x ∧ z ∉ S}, t.height (t.first S x) ≤ t.height y := by
    rw [first, dite_eq_right hx]
    exact (Set.exists_min_image {y | G.ancestor y x ∧ y ∉ S} t.height
      ((t.finite x).subset (fun _ h ↦ h.1)) ⟨x, t.refl x, hx⟩).choose_spec
  refine ⟨h.1, ?_⟩
  intro y hy hyx
  rcases t.chain x _ _ h.1.1 hyx with e | e
  · exact e
  by_cases he : y = t.first S x
  · rw [he]
    exact t.refl _
  exact ((t.lower e he).not_ge (h.2 y ⟨hyx, hy⟩)).elim

/-- The first exit is uniquely characterized by being an outside ancestor adjacent
to the subtree. -/
theorem first_iff {S : Set V} (hd : G.Down S) (ho : G.root ∈ S) (hx : x ∉ S) (y : V) :
    t.first S x = y ↔ G.ancestor y x ∧ y ∉ S ∧ ∃ s ∈ S, G.adj s y := by
  have h := t.first_spec hx
  constructor
  · rintro rfl
    refine ⟨h.1.1, h.1.2, ?_⟩
    obtain ⟨p, hp, he⟩ := t.shortest (t.first S x)
    have hn : t.height (t.first S x) ≠ 0 := by
      intro e
      rw [e] at he
      exact h.1.2 ((he.symm.trans hp.1).symm ▸ ho)
    obtain ⟨i, hi⟩ := Nat.exists_eq_succ_of_ne_zero hn
    have hlt : i < t.height (t.first S x) := by omega
    refine ⟨p i, ?_, ?_⟩
    · by_contra hpi
      have ha := t.along hp (by rw [he]) i _ hlt.le le_rfl
      rw [he] at ha
      have e := t.antisymm _ _ ha (h.2 _ hpi (t.trans _ _ _ ha h.1.1))
      have := t.exact_height hp (by rw [he]) i hlt.le
      rw [e] at this
      omega
    · have ha := hp.2 i hlt
      rw [hi] at he
      rwa [he] at ha
  · rintro ⟨hyx, hy, s, hs, hsy⟩
    obtain ⟨p, hp, he⟩ := t.shortest s
    have hw := hp.snoc (y := y) (by rwa [he])
    obtain ⟨i, hi, heq⟩ :=
      (t.unavoidable _ _).mp (h.2 _ hy hyx) _ _ hw (Function.update_self _ _ _)
    rcases Nat.eq_or_lt_of_le hi with rfl | e
    · exact (heq.symm.trans (Function.update_self _ _ _))
    rw [Function.update_of_ne e.ne] at heq
    have ha := t.along hp (by rw [he]) i _ (Nat.le_of_lt_succ e) le_rfl
    rw [he, heq] at ha
    exact (h.1.2 (hd hs ha)).elim

/-- Along edges avoiding the fixed subtree, the first exit is constant. -/
theorem first_edge {S : Set V} (hd : G.Down S) (ho : G.root ∈ S)
    (hx : x ∉ S) (hy : y ∉ S) (hxy : G.adj x y) : t.first S x = t.first S y := by
  have aux (a b : V) (ha : a ∉ S) (hb : b ∉ S) (hab : G.ancestor a b) :
      t.first S b = t.first S a := by
    obtain ⟨h, h', k⟩ := (t.first_iff hd ho ha _).mp rfl
    exact (t.first_iff hd ho hb _).mpr ⟨t.trans _ _ _ h hab, h', k⟩
  exact (t.comparable x y hxy).elim (fun h ↦ (aux _ _ hx hy h).symm) (aux _ _ hy hx)

variable [CompactSpace V] [T2Space V]

omit [CompactSpace V] in
private theorem walks_closed (G : RootedGraph V) (n : ℕ) :
    IsClosed {p | G.Walk G.root n p} := by
  have he : {p | G.Walk G.root n p} = {p : ℕ → V | p 0 = G.root} ∩
      ⋂ i < n, {p : ℕ → V | G.adj (p i) (p (i+1))} := by
    ext p
    rw [mem_inter_iff, mem_iInter₂]
    rfl
  rw [he]
  exact (isClosed_eq (continuous_apply _) continuous_const).inter
    (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      (show IsClosed ((fun p : ℕ → V ↦ (p i, p (i+1))) ⁻¹' {z | G.adj z.1 z.2}) from
        G.closed.preimage ((continuous_apply i).prodMk (continuous_apply (i+1)))))

private theorem height_closed (n : ℕ) : IsClosed {x | t.height x ≤ n} := by
  let W (i : ℕ) := {p | G.Walk G.root i p}
  have he : {x | t.height x ≤ n} = ⋃ i ∈ Iic n, (fun p : ℕ → V ↦ p i) '' W i := by
    ext x
    constructor
    · intro hx
      obtain ⟨p, hp, e⟩ := t.shortest x
      exact mem_iUnion₂.mpr ⟨_, hx, p, hp, e⟩
    · intro hx
      obtain ⟨i, hi, p, hp, rfl⟩ := mem_iUnion₂.mp hx
      exact (t.height_le hp).trans hi
  rw [he]
  exact (finite_Iic _).isClosed_biUnion fun i _ ↦
    ((walks_closed G i).isCompact.image (continuous_apply i)).isClosed

private theorem relation_closed (n : ℕ) {C : Set V} (hc : IsClosed C)
    (h : ∀ x ∈ C, t.height x = n) :
    IsClosed {p : V × V | p.2 ∈ C ∧ G.ancestor p.1 p.2} := by
  let W := {p | G.Walk G.root n p} ∩ (fun p : ℕ → V ↦ p n) ⁻¹' C
  have hw : IsClosed W := (walks_closed G n).inter (hc.preimage (continuous_apply n))
  have he : {p : V × V | p.2 ∈ C ∧ G.ancestor p.1 p.2} =
      ⋃ i ∈ Iic n, (fun p : ℕ → V ↦ (p i, p n)) '' W := by
    ext ⟨y, x⟩
    constructor
    · rintro ⟨hx, hy⟩
      obtain ⟨p, hp, e⟩ := t.shortest x
      rw [h x hx] at hp e
      obtain ⟨i, hi, hiy⟩ := (t.unavoidable _ _).mp hy _ _ hp e
      exact mem_iUnion₂.mpr ⟨i, hi, p, ⟨hp, show p n ∈ C from e.symm ▸ hx⟩, Prod.ext hiy e⟩
    · intro hz
      obtain ⟨i, hi, p, hp, he⟩ := mem_iUnion₂.mp hz
      have e : p n = x := congrArg Prod.snd he
      have e' : p i = y := congrArg Prod.fst he
      rw [← e, ← e']
      exact ⟨hp.2, t.along hp.1 (h _ hp.2) i n hi le_rfl⟩
  rw [he]
  exact (finite_Iic _).isClosed_biUnion fun i _ ↦
    (hw.isCompact.image ((continuous_apply i).prodMk (continuous_apply n))).isClosed

variable [SecondCountableTopology V]

include t in
/-- The height levels split into countably many closed pieces with closed
ancestor relation, by compactness of the spaces of finite walks. -/
theorem levels : G.ClosedLevels := by
  have aux (n : ℕ) : IsSigmaCompact {x | t.height x = n} := by
    let U := {x | n ≤ t.height x}
    have hu : IsOpen U := by
      cases n with
      | zero =>
        rw [show U = univ from eq_univ_of_forall fun _ ↦ Nat.zero_le _]
        exact isOpen_univ
      | succ n =>
        have he : U = {x | t.height x ≤ n}ᶜ := by
          ext x
          change n+1 ≤ t.height x ↔ ¬ t.height x ≤ n
          omega
        rw [he]
        exact (t.height_closed n).isOpen_compl
    let : LocallyCompactSpace U := hu.locallyCompactSpace
    obtain ⟨A, ha, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr (inferInstance :
      SigmaCompactSpace U)
    refine ⟨fun i ↦ A i ∩ {x | t.height x ≤ n},
      fun i ↦ (ha i).inter_right (t.height_closed n), ?_⟩
    rw [← iUnion_inter, he]
    ext x
    exact ⟨fun h ↦ le_antisymm h.2 h.1, fun h ↦ ⟨le_of_eq (Eq.symm h), le_of_eq h⟩⟩
  choose A ha he using aux
  let C (k : ℕ) := A k.unpair.1 k.unpair.2
  have hc (k : ℕ) : IsClosed (C k) := (ha _ _).isClosed
  have hh (k : ℕ) (x : V) (hx : x ∈ C k) : t.height x = k.unpair.1 := by
    change x ∈ {y | t.height y = k.unpair.1}
    rw [← he]
    exact mem_iUnion.mpr ⟨_, hx⟩
  refine ⟨C, hc, ?_, fun k ↦ t.relation_closed _ (hc k) (hh k), ?_⟩
  · apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ i, A (t.height x) i := by rw [he]; exact rfl
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    refine mem_iUnion.mpr ⟨Nat.pair (t.height x) i, ?_⟩
    simpa only [C, Nat.unpair_pair] using hi
  · intro k x hx y hy hxy
    by_contra h
    have := t.lower hxy h
    rw [hh k x hx, hh k y hy] at this
    exact this.false

end Paths
end TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

end
end _Consolidated_005

-- Source: TbeOp0058/Geometry.lean
section _Consolidated_006

/-!
# Geometric hypotheses from walks and clopen cuts

A compact tree gives the required stable sets of leaves when it has no infinite
ray and finite walks inside clopen sets can be detected by clopen cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

variable {V : Type} [TopologicalSpace V] (G : RootedGraph V)

/-- Closed subsets in distinct components of an induced clopen graph
can be separated by an ambient clopen set with no edges across the cut. -/
def Cuts : Prop :=
  ∀ A B W : Set V, IsClosed A → IsClosed B → IsClopen W → Disjoint A W → Disjoint B W →
    (∀ x ∈ A, ∀ (n : ℕ) (p : ℕ → V), G.Walk x n p → p n ∈ B → ∃ i ≤ n, p i ∈ W) →
    ∃ U : Set V, IsClopen U ∧ A ⊆ U ∧ Disjoint B U ∧
      ∀ x ∉ W, ∀ y ∉ W, G.adj x y → (x ∈ U ↔ y ∈ U)

variable {G}

private theorem propagate {α : Type*} {a : V → α} {W : Set V}
    (h : ∀ x ∉ W, ∀ y ∉ W, G.adj x y → a x = a y)
    {x : V} {n : ℕ} {p : ℕ → V} (hp : G.Walk x n p) (hw : ∀ i ≤ n, p i ∉ W) :
    a x = a (p n) := by
  induction n with
  | zero => rw [hp.1]
  | succ n ih =>
    exact (ih (hp.trunc (by omega)) (fun _ hi ↦ hw _ (Nat.le_succ_of_le hi))).trans
      (h _ (hw n (by omega)) _ (hw _ le_rfl) (hp.2 n (Nat.lt_succ_self n)))

namespace Paths

variable (t : G.Paths) [T2Space V]

include t in
/-- Hitting a clopen set with the root path is an open condition. -/
theorem open_hitting (hc : G.Cuts) (W : Set V) (hw : IsClopen W) :
    IsOpen {x | ∃ y ∈ W, G.ancestor y x} := by
  rw [isOpen_iff_forall_mem_open]
  rintro x ⟨y, hy, hyx⟩
  by_cases ho : G.root ∈ W
  · exact ⟨univ, fun z _ ↦ ⟨G.root, ho, (t.unavoidable z _).mpr
      fun _ _ hp _ ↦ ⟨0, Nat.zero_le _, hp.1⟩⟩, isOpen_univ, mem_univ _⟩
  by_cases hx : x ∈ W
  · exact ⟨W, fun z hz ↦ ⟨z, hz, t.refl z⟩, hw.isOpen, hx⟩
  have h : ∀ u ∈ ({G.root} : Set V), ∀ (n : ℕ) (p : ℕ → V),
      G.Walk u n p → p n ∈ ({x} : Set V) → ∃ i ≤ n, p i ∈ W := by
    rintro u (rfl : u = G.root) n p hp he
    obtain ⟨i, hi, hiy⟩ := (t.unavoidable _ _).mp hyx n p hp he
    exact ⟨i, hi, hiy.symm ▸ hy⟩
  obtain ⟨U, hu, hou, hxu, hedge⟩ :=
    hc {G.root} {x} W isClosed_singleton isClosed_singleton hw
      (disjoint_singleton_left.mpr ho) (disjoint_singleton_left.mpr hx) h
  refine ⟨Uᶜ, ?_, hu.compl.isOpen, disjoint_singleton_left.mp hxu⟩
  intro z hz
  obtain ⟨p, hp, he⟩ := t.shortest z
  by_contra hn
  have havoid (i : ℕ) (hi : i ≤ t.height z) : p i ∉ W :=
    fun e ↦ hn ⟨p i, e, he ▸ t.along hp (by rw [he]) i _ hi le_rfl⟩
  have hmem := propagate (a := fun v ↦ v ∈ U)
    (fun v hv w hw' e ↦ propext (hedge v hv w hw' e)) hp havoid
  rw [he] at hmem
  exact hz (Eq.mp hmem (hou (mem_singleton _)))

variable [CompactSpace V] [SecondCountableTopology V] [ZeroDimensionalSpace V]

/-- On a smaller clopen patch of leaves, the first exit varies continuously. -/
theorem refine_patch {K S M : Set V} (hK : IsClosed K) (hS : S.Finite) (hd : G.Down S)
    (ho : G.root ∈ S) (hm : G.Leaves K M) (hdis : Disjoint S M) :
    ∃ N ⊆ M, G.Leaves K N ∧ ContinuousOn (t.first S) (K ∩ N) := by
  obtain ⟨C, hc, hcov, hrel, _⟩ := t.levels
  obtain ⟨A, ham, ha, hka, n, hn⟩ :=
    clopen_refinement hK hm.clopen.isOpen hm.meets C hc (by rw [hcov]; exact subset_univ _)
  let : LocallyCompactSpace ↥(Sᶜ) := hS.isClosed.isOpen_compl.locallyCompactSpace
  obtain ⟨D, hd', he⟩ :=
    isSigmaCompact_iff_sigmaCompactSpace.mpr (inferInstance : SigmaCompactSpace ↥(Sᶜ))
  let B := ⋃ s ∈ S, {y | G.adj s y}
  have hb : IsClosed B := hS.isClosed_biUnion fun s _ ↦
    (show IsClosed ((fun y ↦ (s, y)) ⁻¹' {p | G.adj p.1 p.2}) from
      G.closed.preimage (continuous_const.prodMk continuous_id))
  let R (i : ℕ) := {p : V × V | p.2 ∈ C n ∧ G.ancestor p.1 p.2} ∩
    Prod.fst ⁻¹' (D i ∩ B)
  have hr (i : ℕ) : IsCompact (R i) :=
    ((hrel n).inter (((hd' i).isClosed.inter hb).preimage continuous_fst)).isCompact
  have hcover : K ∩ A ⊆ ⋃ i, Prod.snd '' R i := by
    intro x hx
    have hx' : x ∉ S := disjoint_right.mp hdis (ham hx.2)
    obtain ⟨hu, hv, s, hs, hsx⟩ := (t.first_iff hd ho hx' _).mp rfl
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show t.first S x ∈ ⋃ i, D i by rw [he]; exact hv)
    exact mem_iUnion.mpr ⟨i, (t.first S x, x), ⟨⟨hn hx, hu⟩, hi,
      mem_iUnion₂.mpr ⟨s, hs, hsx⟩⟩, rfl⟩
  obtain ⟨N, hna, hnc, hnk, i, hi⟩ :=
    clopen_refinement hK ha.isOpen hka _ (fun j ↦ ((hr j).image continuous_snd).isClosed) hcover
  have hnm := hna.trans ham
  refine ⟨N, hnm, ⟨hnc, hnk, ?_⟩, ?_⟩
  · intro y hy
    exact hm.terminal y ⟨hy.1, hnm hy.2⟩
  have unique (p : V × V) (hp : p ∈ R i) (hx : p.2 ∈ K ∩ N) : t.first S p.2 = p.1 := by
    have hx' : p.2 ∉ S := disjoint_right.mp hdis (hnm hx.2)
    have hy : p.1 ∈ Sᶜ := he ▸ mem_iUnion.mpr ⟨i, hp.2.1⟩
    obtain ⟨s, hs, hsy⟩ := mem_iUnion₂.mp hp.2.2
    exact (t.first_iff hd ho hx' p.1).mpr ⟨hp.1.2, hy, s, hs, hsy⟩
  rw [continuousOn_iff_isClosed]
  intro T ht
  refine ⟨Prod.snd '' (R i ∩ Prod.fst ⁻¹' T),
    (((hr i).inter_right (ht.preimage continuous_fst)).image continuous_snd).isClosed, ?_⟩
  ext x
  constructor
  · rintro ⟨hxt, hx⟩
    obtain ⟨p, hp, rfl⟩ := hi hx
    have hpt : p.1 ∈ T := (unique p hp hx) ▸ (show t.first S p.2 ∈ T from hxt)
    exact ⟨⟨p, ⟨hp, hpt⟩, rfl⟩, hx⟩
  · rintro ⟨⟨p, ⟨hp, hpt⟩, rfl⟩, hx⟩
    exact ⟨show t.first S p.2 ∈ T by rw [unique p hp hx]; exact hpt, hx⟩

/-- All geometric requirements of the retraction construction follow from
the path axioms, absence of rays and detection of connectivity by cuts. -/
noncomputable def geometry (hc : G.Cuts)
    (hwf : WellFounded fun q p ↦ G.ancestor p q ∧ ¬ G.ancestor q p) : G.Geometry where
  first := t.first
  image_down := fun K f hd _ hf he ↦ t.image_down K f hd hf he
  no_ray := hwf
  outside := fun _ _ _ _ _ h ↦ (t.first_spec h).1.2
  on_path := fun _ _ _ _ _ h ↦ (t.first_spec h).1.1
  earliest := fun _ _ _ _ _ h ↦ (t.first_spec h).2
  abundant := fun _ hk hd _ hi _ hf ↦ abundant_of_no_ray t.refl t.trans t.finite
    t.antisymm hwf t.levels (t.open_hitting hc) hk hd hi hf
  refine := fun _ _ _ hk _ _ hs hd ho hm hdis ↦ t.refine_patch hk hs hd ho hm hdis
  cut := by
    intro S _ hd ho A B W ha hb hw hsw haw hbw hne
    apply hc A B W ha hb hw haw hbw
    intro x hx n p hp hpn
    by_contra! hn
    have havo : ∀ i ≤ n, p i ∉ S := fun i hi h ↦ hn i hi (hsw h)
    exact hne x hx _ hpn (propagate (a := t.first S)
      (fun _ hu _ hv ↦ t.first_edge hd ho hu hv) hp havo)

end Paths
end TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

end
end _Consolidated_006
