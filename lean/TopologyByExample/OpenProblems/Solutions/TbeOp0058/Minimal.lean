/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Order.Zorn
public import Mathlib.Tactic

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
