/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import all TopologyByExample.Spaces.SparseTwin037
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import all TopologyByExample.Theorems.IncidenceAxesRigidity
import all TopologyByExample.Theorems.IncidenceNeighbours

/-!
# `TopologyByExample.Spaces.ContactAction`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ContactGraph
section _Consolidated_001

/-!
# A graph with an action of an incidence group

Attach a private leaf to each point of a point-block incidence graph.
The optional apex, indexed by a subsingleton type, is adjacent to every vertex.
The leaves distinguish points from blocks even if the incidence graph admits dualities.

This file was written by Codex (OpenAI GPT-6.3 Astra and GPT-6) under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.Spaces.ContactGraph

open Incidence (Model)

/-- The four kinds of vertices. Use Empty or Unit for the apex index. -/
inductive V (M : Model) (A : Type) where
  | pt (x : M.G)
  | block (i : M.G)
  | leaf (x : M.G)
  | apex (a : A)

open V

variable {M : Model} {A : Type}

/-- The contact relation includes the diagonal. -/
def Touch : V M A → V M A → Prop
  | apex _, _ | _, apex _ => True
  | pt x, pt y | block x, block y | leaf x, leaf y => x = y
  | pt x, block i | block i, pt x => i⁻¹ * x ∈ M.S
  | pt x, leaf y | leaf y, pt x => x = y
  | _, _ => False

/-- Left translation acts on all three ordinary layers. -/
def shift (g : M.G) : V M A → V M A
  | pt x => pt (g * x)
  | block x => block (g * x)
  | leaf x => leaf (g * x)
  | apex a => apex a

@[simp] theorem shift_one (x : V M A) : shift 1 x = x := by cases x <;> simp [shift]

theorem shift_mul (g h : M.G) (x : V M A) : shift (g * h) x = shift g (shift h x) := by
  cases x <;> simp [shift, mul_assoc]

theorem symm {x y : V M A} (h : Touch x y) : Touch y x := by
  cases x <;> cases y <;> simp_all [Touch, eq_comm]

theorem touch_shift (g : M.G) (x y : V M A) :
    Touch (shift g x) (shift g y) ↔ Touch x y := by
  cases x <;> cases y <;> simp [Touch, shift, mul_assoc]

/-- A state is a nonempty set of colours avoiding the two opposite colours together. -/
def Legal (s : Set (Fin 4)) : Prop := s.Nonempty ∧ ¬ (0 ∈ s ∧ 2 ∈ s)

/-- The local constraints shared by both kinds of colourings. -/
structure Valid (c : V M A → Set (Fin 4)) : Prop where
  legal : ∀ x, Legal (c x)
  compatible : ∀ x y, Touch x y → 0 ∈ c x → 2 ∉ c y
  apex : ∀ a, c (.apex a) = {1}

/-- Finite shift tests will generate the topology. The leaf orbit realizes all finite
patterns, and the two separation requirements recover exactly the contact relation. -/
structure Paint (M : Model) (A : Type) where
  /-- The nonempty set of colours carried by each vertex. -/
  c : V M A → Set (Fin 4)
  valid : Valid c
  sep : ∀ x y, x ≠ y → ∃ g : M.G, Disjoint (c (shift g x)) (c (shift g y))
  apart : ∀ x y, ¬Touch x y → ∃ g : M.G, c (shift g x) = {0} ∧ c (shift g y) = {2}
  rich : ∀ (T : Set M.G), T.Finite → ∀ d : M.G → Set (Fin 4),
    (∀ t ∈ T, Legal (d t)) → ∃ b : M.G, ∀ t ∈ T, c (.leaf (t * b)) = d t

/-- The fourth colour marks just the identity among point vertices. -/
def Paint.Marked (P : Paint M A) : Prop :=
  (∀ g, 3 ∈ P.c (.pt g) ↔ g = 1) ∧ P.c (.pt 1) = {3}

/-- Two central translations reproduce every prescribed finite window but their product
changes the colour at the identity. Both translations can avoid a prescribed finite set. -/
def Paint.Recurrent (P : Paint M A) : Prop :=
  P.c (.pt 1) = {3} ∧
    ∀ T : Set (V M A), T.Finite → ∀ F : Set M.G, F.Finite →
      ∃ a b : M.G, (∀ g, a * g = g * a) ∧ (∀ g, b * g = g * b) ∧ a ∉ F ∧ b ∉ F ∧
        (∀ x ∈ T, P.c (shift a x) = P.c x ∧ P.c (shift b x) = P.c x) ∧
        P.c (shift (a * b) (.pt 1)) = {1}

end TopologyByExample.Spaces.ContactGraph

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ContactTopology
section _Consolidated_002

/-!
# A Hausdorff topology realizing the contact graph

At finitely many translates we may require that the colours of a nearby vertex
be contained in those of the given vertex. For two vertices in contact, the
union of their states at every translate is legal. Realizing finitely many of
these unions on a leaf gives a point in the closures of both neighbourhoods.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.Spaces.ContactGraph.Paint

open Incidence (Model)

variable {M : Model} {A : Type} (P : Paint M A)

/-- A basic neighbourhood compares the colours at a finite set of translates. -/
def basic (x : V M A) (T : Set M.G) : Set (V M A) :=
  {y | ∀ t ∈ T, P.c (shift t y) ⊆ P.c (shift t x)}

/-- The topology of finite shift tests. -/
@[instance_reducible] def topology : TopologicalSpace (V M A) where
  IsOpen U := ∀ x ∈ U, ∃ T : Set M.G, T.Finite ∧ P.basic x T ⊆ U
  isOpen_univ _ _ := ⟨∅, finite_empty, subset_univ _⟩
  isOpen_inter _ _ hU hW x hx := by
    obtain ⟨T, hT, h⟩ := hU x hx.1
    obtain ⟨S, hS, k⟩ := hW x hx.2
    exact ⟨T ∪ S, hT.union hS, fun _ hy ↦
      ⟨h (fun t ht ↦ hy t (Or.inl ht)), k (fun t ht ↦ hy t (Or.inr ht))⟩⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hx
    obtain ⟨T, hT, h⟩ := hs U hU x hu
    exact ⟨T, hT, h.trans (subset_sUnion_of_mem hU)⟩

/-- An open set contains a finite basic neighbourhood of each of its points. -/
theorem isOpen_iff {U : Set (V M A)} :
    @IsOpen _ P.topology U ↔ ∀ x ∈ U, ∃ T : Set M.G, T.Finite ∧ P.basic x T ⊆ U :=
  Iff.rfl

/-- Finite basic neighbourhoods are open by transitivity of inclusion of states. -/
theorem isOpen_basic (x : V M A) {T : Set M.G} (hT : T.Finite) :
    @IsOpen _ P.topology (P.basic x T) :=
  P.isOpen_iff.mpr fun _ hy ↦ ⟨T, hT, fun _ hz t ht ↦ (hz t ht).trans (hy t ht)⟩

/-- Each test on a single translate is open. -/
theorem isOpen_test (t : M.G) (s : Set (Fin 4)) :
    @IsOpen _ P.topology {x | P.c (shift t x) ⊆ s} := by
  refine P.isOpen_iff.mpr fun _ hx ↦ ⟨{t}, finite_singleton _, fun _ hy ↦ ?_⟩
  exact (hy t (mem_singleton _)).trans hx

/-- The open test for the marker colour. -/
theorem isOpen_marker : @IsOpen _ P.topology {x | P.c x ⊆ {3}} := by
  simpa only [shift_one] using P.isOpen_test 1 {3}

/-- Disjoint states at one translate separate two vertices. -/
theorem t2 : @T2Space (V M A) P.topology := by
  let := P.topology
  constructor
  intro x y hxy
  obtain ⟨t, ht⟩ := P.sep x y hxy
  refine ⟨_, _, P.isOpen_test t (P.c (shift t x)), P.isOpen_test t (P.c (shift t y)),
    Subset.rfl, Subset.rfl, Set.disjoint_left.mpr ?_⟩
  intro z hx hy
  obtain ⟨i, hi⟩ := (P.valid.legal (shift t z)).1
  exact Set.disjoint_left.mp ht (hx hi) (hy hi)

/-- Pulling back a basic neighbourhood multiplies its indices on the right. -/
theorem continuous_shift (g : M.G) :
    letI := P.topology
    Continuous (shift g : V M A → V M A) := by
  let := P.topology
  refine continuous_def.mpr fun U hU ↦ P.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨T, hT, h⟩ := P.isOpen_iff.mp hU (shift g x) hx
  refine ⟨(fun t ↦ t * g) '' T, hT.image _, fun y hy ↦ @h (shift g y) ?_⟩
  intro t ht
  rw [← shift_mul, ← shift_mul]
  exact hy (t * g) ⟨t, ht, rfl⟩

/-- Left translation is a homeomorphism. -/
def shiftHomeomorph (g : M.G) :
    @Homeomorph (V M A) (V M A) P.topology P.topology := by
  let := P.topology
  exact {
    toFun := shift g
    invFun := shift g⁻¹
    left_inv x := by rw [← shift_mul, inv_mul_cancel, shift_one]
    right_inv x := by rw [← shift_mul, mul_inv_cancel, shift_one]
    continuous_toFun := P.continuous_shift g
    continuous_invFun := P.continuous_shift g⁻¹ }

/-- Translation preserves open sets. -/
theorem isOpenMap_shift (g : M.G) :
    letI := P.topology
    IsOpenMap (shift g : V M A → V M A) :=
  by
    let := P.topology
    exact (P.shiftHomeomorph g).isOpenMap

/-- A limit of vertices passing a singleton test retains that colour. -/
private theorem mem_of_mem_closure_test (t : M.G) (i : Fin 4) {z : V M A}
    (hz : z ∈ @closure _ P.topology {w | P.c (shift t w) ⊆ {i}}) :
    i ∈ P.c (shift t z) := by
  let := P.topology
  by_contra hn
  have hz' : P.c (shift t z) ⊆ {i}ᶜ := by
    intro j hj hji
    exact hn ((mem_singleton_iff.mp hji) ▸ hj)
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz _ (P.isOpen_test t {i}ᶜ) hz'
  obtain ⟨j, hj⟩ := (P.valid.legal (shift t w)).1
  exact hw hj (hw' hj)

/-- If the states at a vertex contain the specified states of a basic neighbourhood,
then any further finite requirements at the vertex can be met inside that neighbourhood. -/
private theorem mem_closure_basic {x z : V M A} {T : Set M.G} (hT : T.Finite)
    (h : ∀ t ∈ T, P.c (shift t x) ⊆ P.c (shift t z)) :
    z ∈ @closure _ P.topology (P.basic x T) := by
  classical
  let := P.topology
  refine mem_closure_iff.mpr fun U hU hz ↦ ?_
  obtain ⟨S, hS, k⟩ := P.isOpen_iff.mp hU z hz
  let d := fun t : M.G ↦ P.c (shift t (if t ∈ T then x else z))
  obtain ⟨b, hb⟩ := P.rich (T ∪ S) (hT.union hS) d fun _ _ ↦ P.valid.legal _
  have hb' (t : M.G) (ht : t ∈ T ∪ S) : P.c (shift t (.leaf b)) = d t := hb t ht
  refine ⟨.leaf b, k ?_, ?_⟩
  · intro t ht
    rw [hb' t (Or.inr ht)]
    by_cases ht' : t ∈ T
    · simpa only [d, ht', ↓reduceIte] using h t ht'
    · simp only [ht', ↓reduceIte, Std.le_refl, d]
  · intro t ht
    rw [hb' t (Or.inl ht)]
    simp only [ht, ↓reduceIte, Std.le_refl, d]

/-- At vertices in contact even the union of the two full states is legal. -/
private theorem legal_union {x y : V M A} (h : Touch x y) : Legal (P.c x ∪ P.c y) := by
  refine ⟨(P.valid.legal x).1.mono subset_union_left, ?_⟩
  rintro ⟨hx | hy, hx' | hy'⟩
  · exact (P.valid.legal x).2 ⟨hx, hx'⟩
  · exact P.valid.compatible x y h hx hy'
  · exact P.valid.compatible y x (ContactGraph.symm h) hy hx'
  · exact (P.valid.legal y).2 ⟨hy, hy'⟩

/-- The contact relation is determined by intersections of closures of neighbourhoods. -/
theorem touch_iff (x y : V M A) :
    letI := P.topology
    Touch x y ↔ ∀ U W : Set (V M A), IsOpen U → IsOpen W → x ∈ U → y ∈ W →
      (closure U ∩ closure W).Nonempty := by
  let := P.topology
  constructor
  · intro h U W hU hW hx hy
    obtain ⟨T, hT, hu⟩ := P.isOpen_iff.mp hU x hx
    obtain ⟨S, hS, hw⟩ := P.isOpen_iff.mp hW y hy
    let d := fun t : M.G ↦ P.c (shift t x) ∪ P.c (shift t y)
    obtain ⟨b, hb⟩ := P.rich (T ∪ S) (hT.union hS) d fun t _ ↦
      P.legal_union ((touch_shift t x y).mpr h)
    have hb' (t : M.G) (ht : t ∈ T ∪ S) : P.c (shift t (.leaf b)) = d t := hb t ht
    refine ⟨.leaf b, closure_mono hu (P.mem_closure_basic hT ?_),
      closure_mono hw (P.mem_closure_basic hS ?_)⟩
    · intro t ht
      rw [hb' t (Or.inl ht)]
      exact subset_union_left
    · intro t ht
      rw [hb' t (Or.inr ht)]
      exact subset_union_right
  · intro h
    by_contra hn
    obtain ⟨t, hx, hy⟩ := P.apart x y hn
    obtain ⟨z, hz, hz'⟩ := h _ _ (P.isOpen_test t {0}) (P.isOpen_test t {2})
      (by simp [hx]) (by simp [hy])
    exact (P.valid.legal (shift t z)).2
      ⟨P.mem_of_mem_closure_test t 0 hz, P.mem_of_mem_closure_test t 2 hz'⟩

end TopologyByExample.Spaces.ContactGraph.Paint

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.ContactRigidity
section _Consolidated_003

/-!
# Automorphisms and connectedness of the contact graph

The leaves are characterized by the property that their neighbors form a clique.
Each leaf determines its corresponding point. The induced point permutation respects
the incidence blocks, so the original incidence space determines the automorphism.

Any two points can be joined through a third point sharing a block with each of them.
Thus a predicate constant across edges is constant on the whole graph.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.Spaces.ContactGraph

open V

variable {M : Incidence.Model} {A : Type}

private def CliqueAt (x : V M A) : Prop :=
  ∀ y z, Touch x y → Touch x z → Touch y z

private theorem clique_leaf (x : M.G) : CliqueAt (leaf x : V M A) := by
  intro y z hy hz
  cases y <;> cases z <;> simp_all [Touch]

private theorem leaf_of_clique {v : V M A} (hv : CliqueAt v) :
    ∃ x, v = leaf x := by
  cases v with
  | leaf x => exact ⟨x, rfl⟩
  | pt x =>
    obtain ⟨s, hs⟩ := M.labels.infinite.nonempty
    have h : Touch (pt x : V M A) (block (x * s⁻¹)) := by
      simpa only [Touch, mul_inv_rev, inv_inv, mul_assoc, inv_mul_cancel, mul_one] using hs
    exact False.elim (hv (leaf x) _ rfl h)
  | block i =>
    obtain ⟨s, hs, t, ht, hne⟩ := M.labels.infinite.nontrivial
    have h₁ : Touch (block i : V M A) (pt (i * s)) := by simpa only [Touch,
        inv_mul_cancel_left] using hs
    have h₂ : Touch (block i : V M A) (pt (i * t)) := by simpa only [Touch,
        inv_mul_cancel_left] using ht
    have he : i * s = i * t := hv _ _ h₁ h₂
    exact (hne (mul_left_cancel he)).elim
  | apex _ =>
    exact False.elim (hv (leaf 1) (block 1) trivial trivial)

private theorem inverse_touch (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (x y : V M A) :
    Touch (e.symm x) (e.symm y) ↔ Touch x y := by
  simpa only [Equiv.apply_symm_apply] using (h (e.symm x) (e.symm y)).symm

private theorem map_leaf (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (x : M.G) :
    ∃ y, e (leaf x) = leaf y := by
  apply leaf_of_clique
  intro u v
  obtain ⟨y, rfl⟩ := e.surjective u
  obtain ⟨z, rfl⟩ := e.surjective v
  exact fun hy hz ↦ (h y z).mpr (clique_leaf x y z ((h _ _).mp hy) ((h _ _).mp hz))

private theorem map_pair (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (x : M.G) :
    ∃ y, e (pt x) = pt y ∧ e (leaf x) = leaf y := by
  obtain ⟨y, hy⟩ := map_leaf e h x
  refine ⟨y, ?_, hy⟩
  have ht : Touch (e (pt x)) (leaf y) := by
    rw [← hy]
    exact (h (pt x) (leaf x)).mpr rfl
  have hn : e (pt x) ≠ leaf y :=
    fun he ↦ by cases e.injective (he.trans hy.symm)
  obtain ⟨z, hz⟩ := exists_ne x
  have hm : ¬ Touch (e (pt x)) (e (leaf z)) := fun hu ↦ hz.symm ((h _ _).mp hu)
  revert ht hn hm
  cases e (pt x) with
  | pt w => exact fun hw _ _ ↦ congrArg V.pt (show w = y from hw)
  | block _ => exact fun hw _ _ ↦ False.elim hw
  | leaf w => exact fun hw ne _ ↦ (ne (congrArg V.leaf (show w = y from hw))).elim
  | apex _ => exact fun _ _ no ↦ (no (by cases e (leaf z) <;> trivial)).elim

private theorem map_block (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (i : M.G) :
    ∃ j, e (block i) = block j := by
  have hn (x : M.G) : ¬ Touch (e (block i)) (leaf x) := by
    obtain ⟨y, hy⟩ := map_leaf e.symm (inverse_touch e h) x
    intro ht
    rw [← e.apply_symm_apply (leaf x), hy] at ht
    exact (h (block i) (leaf y)).mp ht
  revert hn
  cases e (block i) with
  | pt x => exact fun no ↦ (no x rfl).elim
  | block j => exact fun _ ↦ ⟨j, rfl⟩
  | leaf x => exact fun no ↦ (no x rfl).elim
  | apex _ => exact fun no ↦ (no 1 trivial).elim

private def vertex (x : M.X) : V M A := pt x.val

private theorem vertex_inj : Function.Injective (vertex : M.X → V M A) :=
  fun _ _ he ↦ Incidence.Point.ext (V.pt.inj he)

private theorem maps_points (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) :
    MapsTo e (range vertex) (range vertex) := by
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy, _⟩ := map_pair e h x.val
  exact ⟨⟨y⟩, hy.symm⟩

private theorem maps_blocks (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) {f : M.X ≃ M.X}
    (hf : ∀ x, e (vertex x) = vertex (f x)) (i : M.G) :
    ∃ j, MapsTo f (Incidence.block M.S i) (Incidence.block M.S j) := by
  obtain ⟨j, hj⟩ := map_block e h i
  refine ⟨j, fun x hx ↦ ?_⟩
  have ht := (h (vertex x) (block i)).mpr hx
  rw [hf, hj] at ht
  exact ht

private theorem point_shift (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) :
    ∃ g : M.G, ∀ x : M.G, e (pt x) = pt (g * x) := by
  have hi := inverse_touch e h
  obtain ⟨f, hf⟩ := Incidence.Axes.line_equiv
    (vertex_inj (M := M) (A := A)) (vertex_inj (M := M) (A := A)) e
    (maps_points e h) (maps_points e.symm hi)
  have hk (x : M.X) : e.symm (vertex x) = vertex (f.symm x) := by
    apply e.injective
    rw [e.apply_symm_apply, hf, f.apply_symm_apply]
  have hu := maps_blocks e h (f := f) hf
  have hv := maps_blocks e.symm hi (f := f.symm) hk
  let F : M.X ≃ₜ M.X :=
    ⟨f, Incidence.Axes.block_continuous f hu hv, Incidence.Axes.block_continuous f.symm hv hu⟩
  obtain ⟨g, hg⟩ := Incidence.shift_form M.sharp F
  exact ⟨g, fun x ↦ (hf ⟨x⟩).trans (congrArg V.pt (hg ⟨x⟩))⟩

private theorem apex_of_universal {x : V M A} (h : ∀ y, Touch x y) :
    ∃ a, x = apex a := by
  cases x with
  | pt x =>
    obtain ⟨y, hy⟩ := exists_ne x
    exact (hy.symm (h (pt y))).elim
  | block _ => exact False.elim (h (leaf 1))
  | leaf _ => exact False.elim (h (block 1))
  | apex a => exact ⟨a, rfl⟩

/-- Every contact-preserving permutation is a left translation. -/
theorem rigid [Subsingleton A] (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) :
    ∃ g : M.G, ∀ x, e x = shift g x := by
  obtain ⟨g, hg⟩ := point_shift e h
  refine ⟨g, ?_⟩
  intro v
  cases v with
  | pt x => exact hg x
  | leaf x =>
    obtain ⟨y, hy, hl⟩ := map_pair e h x
    exact hl.trans (congrArg V.leaf (V.pt.inj (hy.symm.trans (hg x))))
  | block i =>
    obtain ⟨j, hj⟩ := map_block e h i
    have he : Incidence.block M.S j = Incidence.block M.S (g * i) := by
      ext x
      have ht := h (pt (g⁻¹ * x.val)) (block i)
      rw [hg, mul_inv_cancel_left, hj] at ht
      change j⁻¹ * x.val ∈ M.S ↔ (g * i)⁻¹ * x.val ∈ M.S
      change j⁻¹ * x.val ∈ M.S ↔ i⁻¹ * (g⁻¹ * x.val) ∈ M.S at ht
      simpa only [mul_inv_rev, mul_assoc] using ht
    exact hj.trans (congrArg V.block (Incidence.block_injective M.labels M.fc he))
  | apex a =>
    have ha (y : V M A) : Touch (e (apex a)) y := by
      obtain ⟨z, rfl⟩ := e.surjective y
      exact (h (apex a) z).mpr (by cases z <;> trivial)
    obtain ⟨b, hb⟩ := apex_of_universal ha
    exact hb.trans (congrArg V.apex (Subsingleton.elim b a))

/-- A predicate agreeing at touching vertices is constant on the contact graph. -/
theorem constant_of_touch {P : V M A → Prop}
    (h : ∀ x y, Touch x y → (P x ↔ P y)) (x y : V M A) : P x ↔ P y := by
  have pts (u v : M.X) : P (pt u.val) ↔ P (pt v.val) := by
    let bad (p : M.X) :=
      {q : M.X | ¬ ∃ i, p ∈ Incidence.block M.S i ∧ q ∈ Incidence.block M.S i}
    have hf (p : M.X) : (bad p).Finite := M.exceptional p
    obtain ⟨w, hw⟩ := ((hf u).union (hf v)).exists_notMem
    have step (p : M.X) (hp : w ∉ bad p) : P (pt p.val) ↔ P (pt w.val) := by
      change ¬¬ ∃ i, p ∈ Incidence.block M.S i ∧ w ∈ Incidence.block M.S i at hp
      obtain ⟨i, hi, hj⟩ := not_not.mp hp
      exact (h (pt p.val) (block i) hi).trans (h (block i) (pt w.val) hj)
    exact (step u (fun hu ↦ hw (Or.inl hu))).trans (step v (fun hv ↦ hw (Or.inr hv))).symm
  have to_one (z : V M A) : P z ↔ P (pt 1) := by
    cases z with
    | pt a => exact pts ⟨a⟩ ⟨1⟩
    | block i =>
      obtain ⟨s, hs⟩ := M.labels.infinite.nonempty
      have ht : Touch (block i : V M A) (pt (i * s)) := by simpa only [Touch,
          inv_mul_cancel_left] using hs
      exact (h _ _ ht).trans (pts ⟨i * s⟩ ⟨1⟩)
    | leaf a => exact (h (leaf a) (pt a) rfl).trans (pts ⟨a⟩ ⟨1⟩)
    | apex a => exact h (apex a) (pt 1) trivial
  exact (to_one x).trans (to_one y).symm

end TopologyByExample.Spaces.ContactGraph

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.ContactAvoidance
section _Consolidated_004

/-!
# Separating finite patterns in a contact graph

For distinct multipliers `a` and `b`, only finitely many `z` can give contact for
the same ordinary vertex pair at both `a * z` and `b * z`. In one orientation
of a point-block pair this follows from finite block intersections. In the
other orientation the two labels have a fixed nonidentity right difference.

If every translation caused a contact, a free ultrafilter on the varying
factor `z` would select a pair for each multiplier. No pair can be selected
twice, contradicting finiteness of the patterns.

The subgroup and exclusion refinements are by Codex (OpenAI GPT-6).
This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.Spaces.ContactGraph

open Incidence (Model Point)

variable {M : Model} {A : Type}

private theorem point_block {a b : M.G} (hab : a ≠ b) (x i : M.G) :
    {z : M.G | i⁻¹ * (a * z * x) ∈ M.S ∧ i⁻¹ * (b * z * x) ∈ M.S}.Finite := by
  have hn : a⁻¹ * i ≠ b⁻¹ * i := fun h ↦ hab (inv_injective (mul_right_cancel h))
  let f (z : M.G) : Point M.S := ⟨z * x⟩
  have hi : Function.Injective f := fun _ _ h ↦ mul_right_cancel (congrArg Point.val h)
  refine ((Incidence.block_inter M.labels M.fc hn).preimage hi.injOn).subset ?_
  intro z hz
  change (a⁻¹ * i)⁻¹ * (z * x) ∈ M.S ∧ (b⁻¹ * i)⁻¹ * (z * x) ∈ M.S
  change i⁻¹ * (a * z * x) ∈ M.S ∧ i⁻¹ * (b * z * x) ∈ M.S at hz
  simpa only [mul_inv_rev, inv_inv, mul_assoc] using hz

private theorem block_point {a b : M.G} (hab : a ≠ b) (i x : M.G) :
    {z : M.G | (a * z * i)⁻¹ * x ∈ M.S ∧ (b * z * i)⁻¹ * x ∈ M.S}.Finite := by
  let d := x⁻¹ * a * b⁻¹ * x
  have hd : d ≠ 1 := by
    intro h
    apply hab
    have he := congrArg (fun t ↦ x * t * x⁻¹ * b) h
    simpa [d, mul_assoc] using he
  let f (z : M.G) := (a * z * i)⁻¹ * x
  have hi : Function.Injective f := by
    intro z w h
    change (a * z * i)⁻¹ * x = (a * w * i)⁻¹ * x at h
    exact mul_left_cancel (mul_right_cancel (inv_injective (mul_right_cancel h)))
  refine ((M.labels.finite d hd).preimage hi.injOn).subset ?_
  rintro z ⟨ha, hb⟩
  refine ⟨ha, ?_⟩
  simpa [f, d, mul_assoc] using hb

private theorem common_contacts {a b : M.G} (hab : a ≠ b) (x y : V M A)
    (hx : ∀ c, x ≠ V.apex c) (hy : ∀ c, y ≠ V.apex c) :
    {z : M.G | Touch (shift (a * z) x) y ∧ Touch (shift (b * z) x) y}.Finite := by
  have he (u v : M.G) : {z : M.G | a * z * u = v ∧ b * z * u = v}.Finite := by
    refine (finite_empty (α := M.G)).subset ?_
    rintro z ⟨h, k⟩
    exact False.elim (hab (mul_right_cancel (mul_right_cancel (h.trans k.symm))))
  cases x with
  | apex c => exact (hx c rfl).elim
  | pt u =>
    cases y with
    | apex c => exact (hy c rfl).elim
    | pt v | leaf v => exact he u v
    | block i => exact point_block (M := M) hab u i
  | block i =>
    cases y with
    | apex c => exact (hy c rfl).elim
    | pt v => exact block_point (M := M) hab i v
    | block j => exact he i j
    | leaf _ => simp only [Touch, shift, and_self, ofPred_false, finite_empty]
  | leaf u =>
    cases y with
    | apex c => exact (hy c rfl).elim
    | pt v => exact (he u v).subset fun _ h ↦ ⟨Eq.symm h.1, Eq.symm h.2⟩
    | block _ => simp only [Touch, shift, and_self, ofPred_false, finite_empty]
    | leaf v => exact he u v

private theorem avoid_in (H : Subgroup M.G) [Infinite H]
    (D E : Set (V M A)) (hd : D.Finite) (he : E.Finite)
    (hd' : ∀ a, V.apex a ∉ D) (he' : ∀ a, V.apex a ∉ E)
    (K : Set M.G) (hk : K.Finite) :
    ∃ g : M.G, g ∈ H ∧ g ∉ K ∧ ∀ x ∈ D, ∀ y ∈ E, ¬ Touch (shift g x) y := by
  by_contra h
  push Not at h
  let : Finite D := hd.to_subtype
  let : Finite E := he.to_subtype
  have select (a : H) : ∃ p : ↥D × ↥E,
      ∀ᶠ (z : H) in hyperfilter H, Touch (shift (a.val * z.val) p.1.val) p.2.val := by
    apply (Ultrafilter.eventually_exists_iff (f := hyperfilter H)
      (P := fun (p : ↥D × ↥E) (z : H) ↦ Touch (shift (a.val * z.val) p.1.val) p.2.val)).mp
    have hinj : Function.Injective (fun z : H ↦ a.val * z.val) :=
      fun _ _ e ↦ Subtype.ext (mul_left_cancel e)
    have hK : ∀ᶠ (z : H) in hyperfilter H, a.val * z.val ∉ K :=
      Ultrafilter.compl_mem_iff_notMem.mpr (hk.preimage hinj.injOn).notMem_hyperfilter
    filter_upwards [hK] with z hz
    obtain ⟨x, hx, y, hy, hxy⟩ := h (a.val * z.val) (H.mul_mem a.property z.property) hz
    exact ⟨(⟨x, hx⟩, ⟨y, hy⟩), hxy⟩
  choose p hp using select
  apply not_injective_infinite_finite p
  intro a b heq
  by_contra hab
  have ha := hp a
  rw [heq] at ha
  have hx (c : A) : (p b).1.val ≠ V.apex c := fun h ↦ hd' c (h ▸ (p b).1.property)
  have hy (c : A) : (p b).2.val ≠ V.apex c := fun h ↦ he' c (h ▸ (p b).2.property)
  have hf := common_contacts (a := a.val) (b := b.val) (fun e ↦ hab (Subtype.ext e)) _ _ hx hy
  exact (hf.preimage (Subtype.val_injective (p := (· ∈ H))).injOn).notMem_hyperfilter
    (ha.and (hp b))

/-- A translate of one finite pattern of ordinary vertices avoids all contacts
with another, including coincidences of vertices. -/
public theorem avoid (D E : Set (V M A)) (hd : D.Finite) (he : E.Finite)
    (hd' : ∀ a, V.apex a ∉ D) (he' : ∀ a, V.apex a ∉ E) :
    ∃ g : M.G, ∀ x ∈ D, ∀ y ∈ E, ¬ Touch (shift g x) y := by
  let : Infinite (⊤ : Subgroup M.G) := Infinite.of_injective
    (fun g : M.G ↦ (⟨g, trivial⟩ : (⊤ : Subgroup M.G))) (fun _ _ h ↦ congrArg Subtype.val h)
  obtain ⟨g, _, _, hg⟩ := avoid_in ⊤ D E hd he hd' he' ∅ finite_empty
  exact ⟨g, hg⟩

/-- An infinite centre supplies translates commuting with all neighbourhood tests. -/
public theorem avoid_center [Infinite (Subgroup.center M.G)]
    (D E : Set (V M A)) (hd : D.Finite) (he : E.Finite)
    (hd' : ∀ a, V.apex a ∉ D) (he' : ∀ a, V.apex a ∉ E)
    (K : Set M.G) (hk : K.Finite) :
    ∃ g : M.G, g ∈ Subgroup.center M.G ∧ g ∉ K ∧ ∀ x ∈ D, ∀ y ∈ E, ¬ Touch (shift g x) y :=
  avoid_in _ D E hd he hd' he' K hk

end TopologyByExample.Spaces.ContactGraph

end _Consolidated_004

-- Source: TopologyByExample.Spaces.ContactPaint
section _Consolidated_005

/-!
# Colouring the contact graph

We meet countably many requirements by extending finite colourings. Colour 1 is
neutral. Two vertices without contact can be assigned opposite colours 0 and 2.
On the leaves, we insert every finite pattern of legal colour sets.

We have two choices. In the marked version, only the group identity receives
colour 3 among the points. Alternatively, we ask that every finite window be
replicated at two central translates whose product changes the identity colour.

This file was written by Codex (OpenAI GPT-6.3 Astra and GPT-6) under the direction of
Evgenii Pavlov.
-/

open Set Order

namespace TopologyByExample.Spaces.ContactGraph

open V
open Incidence (Model)

variable {M : Model} {A : Type}

private def Ordinary (x : V M A) : Prop := ∀ a, x ≠ apex a

private theorem diag (x : V M A) : Touch x x := by cases x <;> simp [Touch]

/-- A finite partial assignment, extended by the neutral colour outside its domain. -/
private structure Stage (M : Model) (A : Type) (mark : Bool) where
  D : Set (V M A)
  fin : D.Finite
  ordinary : ∀ x ∈ D, Ordinary x
  root : pt 1 ∈ D
  c : V M A → Set (Fin 4)
  valid : Valid c
  anchor : c (pt 1) = {3}
  marker : mark = true → ∀ g, 3 ∈ c (pt g) ↔ g = 1
  off : ∀ x ∉ D, c x = {1}

variable {mark : Bool}

local instance : Preorder (Stage M A mark) where
  le p q := p.D ⊆ q.D ∧ ∀ x ∈ p.D, q.c x = p.c x
  le_refl _ := ⟨Subset.rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h k :=
    ⟨h.1.trans k.1, fun x hx ↦ (k.2 x (h.1 hx)).trans (h.2 x hx)⟩

private noncomputable def initial (M : Model) (A : Type) (mark : Bool) : Stage M A mark := by
  classical
  let c (x : V M A) : Set (Fin 4) := if x = pt 1 then {3} else {1}
  refine ⟨{pt 1}, finite_singleton _, ?_, mem_singleton _, c, ?_, ?_, ?_, ?_⟩
  · rintro _ rfl a
    simp only [ne_eq, reduceCtorEq, not_false_eq_true]
  · constructor
    · intro x
      unfold c
      split <;> simp [Legal]
    · intro x y _ h
      unfold c at h
      split at h <;> simp at h
    · simp only [Fin.isValue, reduceCtorEq, ↓reduceIte, implies_true, c]
  · simp only [Fin.isValue, ↓reduceIte, c]
  · intro _ g
    by_cases h : g = 1 <;> simp [c, h]
  · intro x h
    simp [c, show x ≠ pt 1 from h]

private theorem extend (p : Stage M A mark) (E : Set (V M A)) (he : E.Finite)
    (far : ∀ x ∈ E, ∀ y ∈ p.D, ¬ Touch x y) (d : V M A → Set (Fin 4))
    (legal : ∀ x ∈ E, Legal (d x))
    (marker : mark = true → ∀ g, pt g ∈ E → 3 ∉ d (pt g))
    (compat : ∀ x ∈ E, ∀ y ∈ E, Touch x y → 0 ∈ d x → 2 ∉ d y) :
    ∃ q : Stage M A mark, p ≤ q ∧ ∀ x ∈ E, x ∈ q.D ∧ q.c x = d x := by
  classical
  let c (x : V M A) := if x ∈ E then d x else p.c x
  have outside (x) (hx : x ∈ p.D) : x ∉ E := fun h ↦ far x h x hx (diag x)
  have ordinary (x) (hx : x ∈ E) : Ordinary x := by
    rintro a rfl
    exact far _ hx _ p.root trivial
  have hv : Valid c := by
    constructor
    · intro x
      unfold c
      split
      · exact legal _ ‹_›
      · exact p.valid.legal _
    · intro x y hxy
      unfold c
      split <;> rename_i hx <;> split <;> rename_i hy
      · exact compat x hx y hy hxy
      · rw [p.off y (fun h ↦ far x hx y h hxy)]
        simp only [Fin.isValue, mem_singleton_iff, Fin.reduceEq, not_false_eq_true, implies_true]
      · rw [p.off x (fun h ↦ far y hy x h (symm hxy))]
        simp only [Fin.isValue, mem_singleton_iff, zero_ne_one, IsEmpty.forall_iff]
      · exact p.valid.compatible x y hxy
    · intro a
      have h : apex a ∉ E := fun ha ↦ ordinary _ ha a rfl
      simp only [h, ↓reduceIte, p.valid.apex, Fin.isValue, c]
  have hm (hmark : mark = true) (g) : 3 ∈ c (pt g) ↔ g = 1 := by
    by_cases h : pt g ∈ E
    · have hn : g ≠ 1 := fun heq ↦ outside _ p.root (heq ▸ h)
      simp [c, h, hn, marker hmark g h]
    · simpa only [c, h, ↓reduceIte] using p.marker hmark g
  let q : Stage M A mark := ⟨p.D ∪ E, p.fin.union he, fun x h ↦ h.elim (p.ordinary x) (ordinary x),
    Or.inl p.root, c, hv, by simp [c, outside _ p.root, p.anchor], hm, fun x h ↦ by
      have : x ∉ p.D ∧ x ∉ E := not_or.mp h
      simp [c, this.2, p.off _ this.1]⟩
  exact ⟨q, ⟨subset_union_left, fun x h ↦ by simp [q, c, outside _ h]⟩,
    fun x h ↦ ⟨Or.inr h, by simp [q, c, h]⟩⟩

private def PairGoal (u v : V M A) (p : Stage M A mark) : Prop :=
  ∃ g : M.G, shift g u ∈ p.D ∧ shift g v ∈ p.D ∧ p.c (shift g u) = {0} ∧
    (u ≠ v → Disjoint (p.c (shift g u)) (p.c (shift g v))) ∧
    (¬ Touch u v → p.c (shift g v) = {2})

private theorem pair_extend (p : Stage M A mark) (u v : V M A) (hu : Ordinary u) (hv : Ordinary v) :
    ∃ q, PairGoal u v q ∧ p ≤ q := by
  classical
  let D : Set (V M A) := {u, v}
  have hd : D.Finite := (finite_singleton v).insert _
  have ha (a : A) : apex a ∉ D := by simp only [mem_insert_iff, Ne.symm (hu a), mem_singleton_iff,
      Ne.symm (hv a), or_self, not_false_eq_true, D]
  obtain ⟨g, hg⟩ := avoid D p.D hd p.fin ha (fun a h ↦ p.ordinary _ h a rfl)
  let x := shift g u
  let y := shift g v
  have hf : ∀ z ∈ ({x, y} : Set (V M A)), ∀ t ∈ p.D, ¬ Touch z t := by
    rintro _ (rfl | rfl)
    · exact hg u (Or.inl rfl)
    · exact hg v (Or.inr rfl)
  let d (z : V M A) : Set (Fin 4) := if z = x then {0} else if Touch u v then {1} else {2}
  have hl (z) (_ : z ∈ ({x, y} : Set (V M A))) : Legal (d z) := by
    unfold d
    split_ifs <;> simp [Legal]
  have hm (a) (_ : pt a ∈ ({x, y} : Set (V M A))) : 3 ∉ d (pt a) := by
    unfold d
    split_ifs <;> simp
  have hc : ∀ a ∈ ({x, y} : Set (V M A)), ∀ b ∈ ({x, y} : Set (V M A)),
      Touch a b → 0 ∈ d a → 2 ∉ d b := by
    rintro a ha b hb hab h0 h2
    have hx : a = x := by
      by_contra h
      by_cases ht : Touch u v <;> simp [d, h, ht] at h0
    have hy : b = y := hb.resolve_left (fun h ↦ by simp [d, h] at h2)
    rw [hx, hy] at hab
    have ht := (touch_shift g u v).mp hab
    by_cases h : b = x <;> simp [d, h, ht] at h2
  obtain ⟨q, hq, h⟩ := extend p {x, y} ((finite_singleton _).insert _) hf d hl (fun _ ↦ hm) hc
  obtain ⟨h₁, hx⟩ := h x (Or.inl rfl)
  obtain ⟨h₂, hy⟩ := h y (Or.inr rfl)
  have hs (hne : u ≠ v) : y ≠ x := by
    intro he
    have := congrArg (shift g⁻¹) he
    simp only [x, y, ← shift_mul, inv_mul_cancel, shift_one] at this
    exact hne this.symm
  refine ⟨q, ⟨g, h₁, h₂, ?_, ?_, ?_⟩, hq⟩
  · exact hx.trans (by simp [d])
  · intro hn
    change Disjoint (q.c x) (q.c y)
    by_cases ht : Touch u v <;> simp [hx, hy, d, hs hn, ht]
  · intro ht
    exact hy.trans (by simp [d, hs (fun h ↦ ht (h ▸ diag u)), ht])

private def coord : V M A → M.G
  | pt x | block x | leaf x => x
  | apex _ => 1

private abbrev Pattern (M : Model) := Σ T : Finset M.G, ↥T → {s // Legal s}

private def LeafGoal (w : Pattern M) (p : Stage M A mark) : Prop :=
  ∃ b : M.G, ∀ t : w.1, leaf (t.val * b) ∈ p.D ∧ p.c (leaf (t.val * b)) = (w.2 t).val

private theorem leaf_extend (p : Stage M A mark) (w : Pattern M) :
    ∃ q, LeafGoal w q ∧ p ≤ q := by
  classical
  let bad := ⋃ t : w.1, (fun y ↦ t.val⁻¹ * coord y) '' p.D
  have hbad : bad.Finite := finite_iUnion fun _ ↦ p.fin.image _
  obtain ⟨b, hb⟩ := hbad.exists_notMem
  let f : ↥w.1 → V M A := fun t ↦ leaf (t.val * b)
  have hi : Function.Injective f := fun _ _ h ↦ Subtype.ext (mul_right_cancel (leaf.inj h))
  have hfar : ∀ x ∈ range f, ∀ y ∈ p.D, ¬ Touch x y := by
    rintro _ ⟨t, rfl⟩ y hy ht
    have he : t.val * b = coord y := by
      cases y with
      | apex a => exact (p.ordinary _ hy a rfl).elim
      | leaf x => exact ht
      | block i => exact ht.elim
      | pt x => exact Eq.symm ht
    exact hb (mem_iUnion.mpr ⟨t, y, hy, by simp [← he]⟩)
  let d := Function.extend f (fun t ↦ (w.2 t).val) (fun _ ↦ {1})
  have hd (t) : d (f t) = (w.2 t).val := hi.extend_apply _ _ _
  have hl : ∀ x ∈ range f, Legal (d x) := by
    rintro _ ⟨t, rfl⟩
    rw [hd]
    exact (w.2 t).property
  have hm : ∀ g, pt g ∈ range f → 3 ∉ d (pt g) := by
    rintro g ⟨t, h⟩
    cases h
  have hc : ∀ x ∈ range f, ∀ y ∈ range f, Touch x y → 0 ∈ d x → 2 ∉ d y := by
    rintro _ ⟨t, rfl⟩ _ ⟨u, rfl⟩ h h0 h2
    have he : f t = f u := congrArg leaf (show t.val * b = u.val * b from h)
    exact (hl _ (mem_range_self t)).2 ⟨h0, he.symm ▸ h2⟩
  obtain ⟨q, hq, h⟩ := extend p _ (finite_range f) hfar d hl (fun _ ↦ hm) hc
  exact ⟨q, ⟨b, fun t ↦ ⟨(h _ (mem_range_self t)).1,
    (h _ (mem_range_self t)).2.trans (hd t)⟩⟩, hq⟩

/-- Copy an older colouring on the whole current domain, including the neutral
colours at vertices outside the older domain. -/
private theorem copy [Infinite (Subgroup.center M.G)] (hm : mark = false)
    (p : Stage M A mark) (F : Finset M.G) (d : V M A → Set (Fin 4)) (hd : Valid d) :
    ∃ a : M.G, (∀ g, a * g = g * a) ∧ a ∉ F ∧ shift a (pt 1) ∉ p.D ∧
      ∃ q : Stage M A mark, p ≤ q ∧ ∀ x ∈ p.D, shift a x ∈ q.D ∧ q.c (shift a x) = d x := by
  have no (u : A) : apex u ∉ p.D := fun h ↦ p.ordinary _ h u rfl
  obtain ⟨a, ha, hf, far⟩ := avoid_center p.D p.D p.fin p.fin no no F F.finite_toSet
  have inv (x : V M A) : shift a⁻¹ (shift a x) = x := by
    rw [← shift_mul, inv_mul_cancel, shift_one]
  let e (x : V M A) := d (shift a⁻¹ x)
  have he (x : V M A) : e (shift a x) = d x := by simp only [e, inv]
  have away : ∀ x ∈ shift a '' p.D, ∀ y ∈ p.D, ¬ Touch x y := by
    rintro _ ⟨x, hx, rfl⟩
    exact far x hx
  obtain ⟨q, hq, h⟩ := extend p _ (p.fin.image (shift a)) away e
    (fun x _ ↦ hd.legal _) (fun h ↦ by simp [hm] at h)
    (fun x _ y _ h ↦ hd.compatible _ _ ((touch_shift a⁻¹ x y).mpr h))
  refine ⟨a, fun g ↦ ((Subgroup.mem_center_iff.mp ha) g).symm, hf,
    fun h ↦ far _ p.root _ h (diag _), q, hq, fun x hx ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := h _ (mem_image_of_mem _ hx)
  exact ⟨h₁, h₂.trans (he x)⟩

private def CopyGoal (T : Finset (V M A)) (F : Finset M.G) (p : Stage M A mark) : Prop :=
  ∃ a b : M.G, (∀ g, a * g = g * a) ∧ (∀ g, b * g = g * b) ∧ a ∉ F ∧ b ∉ F ∧
    (∀ x ∈ T, Ordinary x →
      x ∈ p.D ∧ shift a x ∈ p.D ∧ shift b x ∈ p.D ∧
      p.c (shift a x) = p.c x ∧ p.c (shift b x) = p.c x) ∧
    shift (a * b) (pt 1) ∈ p.D ∧ p.c (shift (a * b) (pt 1)) = {1}

private theorem copy_extend [Infinite (Subgroup.center M.G)] (hm : mark = false)
    (s : Stage M A mark) (T : Finset (V M A)) (F : Finset M.G) :
    ∃ r, CopyGoal T F r ∧ s ≤ r := by
  let p : Stage M A mark := { s with
    D := s.D ∪ {x | x ∈ T ∧ Ordinary x}
    fin := s.fin.union (T.finite_toSet.subset fun _ h ↦ h.1)
    ordinary := fun x h ↦ h.elim (s.ordinary x) (fun h ↦ h.2)
    root := Or.inl s.root
    off := fun y hy ↦ s.off y (fun h ↦ hy (Or.inl h)) }
  have hsp : s ≤ p := ⟨subset_union_left, fun _ _ ↦ rfl⟩
  obtain ⟨a, ha, haf, hfar, q, hpq, hq⟩ := copy hm p F p.c p.valid
  obtain ⟨b, hb, hbf, _, r, hqr, hr⟩ := copy hm q F p.c p.valid
  have hpr := le_trans hpq hqr
  refine ⟨r, ⟨a, b, ha, hb, haf, hbf, ?_, ?_⟩, le_trans hsp hpr⟩
  · intro x hx ho
    have hx' : x ∈ p.D := Or.inr ⟨hx, ho⟩
    obtain ⟨h₁, e₁⟩ := hq x hx'
    obtain ⟨h₂, e₂⟩ := hr x (hpq.1 hx')
    exact ⟨hpr.1 hx', hqr.1 h₁, h₂, (hqr.2 _ h₁).trans (e₁.trans (hpr.2 _ hx').symm),
      e₂.trans (hpr.2 _ hx').symm⟩
  · rw [ha b, shift_mul]
    obtain ⟨h, e⟩ := hr _ (hq _ p.root).1
    exact ⟨h, e.trans (p.off _ hfar)⟩

/-- A countable group and at most one apex give a countable space. -/
public theorem vertices_countable [Subsingleton A] : Countable (V M A) := by
  let f : M.G ⊕ M.G ⊕ M.G ⊕ A → V M A :=
    Sum.elim pt (Sum.elim block (Sum.elim leaf apex))
  apply Function.Surjective.countable (f := f)
  rintro (x | x | x | a)
  · exact ⟨.inl x, rfl⟩
  · exact ⟨.inr (.inl x), rfl⟩
  · exact ⟨.inr (.inr (.inl x)), rfl⟩
  · exact ⟨.inr (.inr (.inr a)), rfl⟩

private abbrev Request (M : Model) (A : Type) :=
  V M A ⊕ ({x : V M A // Ordinary x} × {x : V M A // Ordinary x}) ⊕
    Pattern M ⊕ Finset (V M A) × Finset M.G

private def requests (hi : mark = false → Infinite (Subgroup.center M.G)) :
    Request M A → Cofinal (Stage M A mark)
  | .inl x => ⟨{p | Ordinary x → x ∈ p.D}, by
      intro p
      by_cases h : Ordinary x
      · let q : Stage M A mark := { p with
          D := insert x p.D
          fin := p.fin.insert x
          ordinary := by
            rintro y (rfl | hy)
            · exact h
            · exact p.ordinary y hy
          root := Or.inr p.root
          off := fun y hy ↦ p.off y (fun h ↦ hy (Or.inr h)) }
        exact ⟨q, fun _ ↦ Or.inl rfl, subset_insert _ _, fun _ _ ↦ rfl⟩
      · exact ⟨p, fun ho ↦ (h ho).elim, le_rfl⟩⟩
  | .inr (.inl (x, y)) => ⟨{p | PairGoal x.val y.val p},
      fun p ↦ pair_extend p _ _ x.property y.property⟩
  | .inr (.inr (.inl w)) => ⟨{p | LeafGoal w p}, fun p ↦ leaf_extend p w⟩
  | .inr (.inr (.inr (T, F))) => ⟨{p | mark = false → CopyGoal T F p}, by
      intro p
      by_cases h : mark = false
      · let := hi h
        obtain ⟨q, hq, hp⟩ := copy_extend h p T F
        exact ⟨q, fun _ ↦ hq, hp⟩
      · exact ⟨p, fun he ↦ (h he).elim, le_rfl⟩⟩

private theorem make (M : Model) (A : Type) [Subsingleton A] (mark : Bool)
    (hi : mark = false → Infinite (Subgroup.center M.G)) :
    ∃ P : Paint M A, (mark = true → P.Marked) ∧ (mark = false → P.Recurrent) := by
  classical
  have : Countable (V M A) := vertices_countable
  let : Encodable (Request M A) := Encodable.nonempty_encodable.mpr inferInstance |>.some
  let I := idealOfCofinals (initial M A mark) (requests hi)
  have meet (r : Request M A) : ∃ p : Stage M A mark, p ∈ requests hi r ∧ p ∈ I :=
    cofinal_meets_idealOfCofinals _ _ _
  choose stage goal mem using meet
  let c (x : V M A) := (stage (.inl x)).c x
  have agree (x : V M A) (p : Stage M A mark) (hp : p ∈ I) (hx : x ∈ p.D) : c x = p.c x := by
    obtain ⟨q, _, h, k⟩ := I.directed _ (mem (.inl x)) _ hp
    have hh : Ordinary x → x ∈ (stage (.inl x)).D := goal (.inl x)
    exact (h.2 x (hh (p.ordinary x hx))).symm.trans (k.2 x hx)
  have hv : Valid c := by
    constructor
    · intro x
      exact (stage (.inl x)).valid.legal x
    · intro x y hxy
      obtain ⟨q, hq, h, k⟩ := I.directed _ (mem (.inl x)) _ (mem (.inl y))
      have aux (z : V M A) (hz : stage (.inl z) ≤ q) : c z = q.c z := by
        by_cases ho : Ordinary z
        · exact agree z q hq (hz.1 ((show Ordinary z → z ∈ (stage (.inl z)).D from
            goal (.inl z)) ho))
        · unfold Ordinary at ho
          push Not at ho
          obtain ⟨a, rfl⟩ := ho
          exact ((stage (.inl (apex a))).valid.apex a).trans (q.valid.apex a).symm
      rw [aux x h, aux y k]
      exact q.valid.compatible _ _ hxy
    · intro a
      exact (stage (.inl (apex a))).valid.apex a
  have pair (x y : V M A) (hx : Ordinary x) (hy : Ordinary y) :
      ∃ g : M.G, c (shift g x) = {0} ∧
        (x ≠ y → Disjoint (c (shift g x)) (c (shift g y))) ∧
        (¬ Touch x y → c (shift g y) = {2}) := by
    let r : Request M A := .inr (.inl (⟨x, hx⟩, ⟨y, hy⟩))
    obtain ⟨g, h, k, hp⟩ := (show PairGoal x y (stage r) from goal r)
    refine ⟨g, ?_⟩
    rw [agree _ _ (mem r) h, agree _ _ (mem r) k]
    exact hp
  have sep (x y : V M A) (hne : x ≠ y) :
      ∃ g : M.G, Disjoint (c (shift g x)) (c (shift g y)) := by
    by_cases hx : Ordinary x
    · by_cases hy : Ordinary y
      · obtain ⟨g, _, h, _⟩ := pair _ _ hx hy
        exact ⟨g, h hne⟩
      · unfold Ordinary at hy
        push Not at hy
        obtain ⟨a, rfl⟩ := hy
        obtain ⟨g, h, _⟩ := pair _ _ hx hx
        exact ⟨g, by rw [h, show shift g (apex a) = (apex a : V M A) from rfl, hv.apex]; simp⟩
    · unfold Ordinary at hx
      push Not at hx
      obtain ⟨a, rfl⟩ := hx
      have hy : Ordinary y := fun b he ↦ hne (by rw [he, Subsingleton.elim a b])
      obtain ⟨g, h, _⟩ := pair _ _ hy hy
      exact ⟨g, by rw [h, show shift g (apex a) = (apex a : V M A) from rfl, hv.apex]; simp⟩
  refine ⟨⟨c, hv, sep, ?_, ?_⟩, ?_, ?_⟩
  · intro x y hn
    have hx : Ordinary x := by rintro a rfl; exact hn trivial
    have hy : Ordinary y := by rintro a rfl; exact hn (symm trivial)
    obtain ⟨g, h, _, k⟩ := pair _ _ hx hy
    exact ⟨g, h, k hn⟩
  · intro T ht d hd
    let w : Pattern M := ⟨ht.toFinset, fun t ↦ ⟨d t, hd t (ht.mem_toFinset.mp t.property)⟩⟩
    let r : Request M A := .inr (.inr (.inl w))
    obtain ⟨b, hb⟩ := (show LeafGoal w (stage r) from goal r)
    refine ⟨b, fun t h ↦ ?_⟩
    obtain ⟨hm, he⟩ := hb ⟨t, ht.mem_toFinset.mpr h⟩
    exact (agree _ _ (mem r) hm).trans he
  · intro h
    exact ⟨fun g ↦ (stage (.inl (pt g))).marker h g, (stage (.inl (pt 1))).anchor⟩
  · intro h
    refine ⟨(stage (.inl (pt 1))).anchor, ?_⟩
    intro T ht F hf
    let r : Request M A := .inr (.inr (.inr (ht.toFinset, hf.toFinset)))
    obtain ⟨a, b, ha, hb, haf, hbf, hT, hd, hc⟩ :=
      (show mark = false → CopyGoal ht.toFinset hf.toFinset (stage r) from goal r) h
    refine ⟨a, b, ha, hb, fun h ↦ haf (hf.mem_toFinset.mpr h),
      fun h ↦ hbf (hf.mem_toFinset.mpr h), ?_, (agree _ _ (mem r) hd).trans hc⟩
    intro x hx
    change c (shift a x) = c x ∧ c (shift b x) = c x
    by_cases ho : Ordinary x
    · obtain ⟨h₀, h₁, h₂, h₃⟩ := hT x (ht.mem_toFinset.mpr hx) ho
      rw [agree _ _ (mem r) h₁, agree _ _ (mem r) h₂, agree _ _ (mem r) h₀]
      exact h₃
    · unfold Ordinary at ho
      push Not at ho
      obtain ⟨u, rfl⟩ := ho
      exact ⟨rfl, rfl⟩

/-- A colouring with a unique marker among point vertices. -/
public theorem paint_exists (M : Model) (A : Type) [Subsingleton A] :
    ∃ P : Paint M A, P.Marked := by
  obtain ⟨P, h, _⟩ := make M A true (by simp)
  exact ⟨P, h rfl⟩

/-- Finite windows recur under pairs of shifts whose products change the root colour. -/
public theorem recurrent_exists (M : Model) (A : Type) [Subsingleton A]
    [Infinite (Subgroup.center M.G)] : ∃ P : Paint M A, P.Recurrent := by
  obtain ⟨P, _, h⟩ := make M A false (fun _ ↦ inferInstance)
  exact ⟨P, h rfl⟩

end TopologyByExample.Spaces.ContactGraph

end _Consolidated_005

-- Source: TopologyByExample.Spaces.ContactAction
section _Consolidated_006

/-!
# A connected Hausdorff space with a prescribed translation action

The contact relation can be read from the topology. Thus every homeomorphism
preserves the graph, hence acts by a simultaneous translation of its three layers.
The marker at the identity isolates each translation in the compact-open topology.

The action and discreteness were separated by Codex (OpenAI GPT-6).
This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.ContactGraph

open V HomeoGroups
open Incidence (Model)

variable {M : Model} {A : Type}

/-- A topology realizing the translation action on the contact graph. -/
structure Realized (M : Model) (A : Type) [TopologicalSpace (V M A)] : Prop where
  haus : T2Space (V M A)
  conn : PreconnectedSpace (V M A)
  move : ∀ g : M.G, ∃ e : V M A ≃ₜ V M A, ∀ x, e x = shift g x
  only : ∀ e : V M A ≃ₜ V M A, ∃ g : M.G, ∀ x, e x = shift g x

/-- Contact is detected by intersection of neighbourhood closures. -/
@[expose] def Detects (M : Model) (A : Type) [TopologicalSpace (V M A)] : Prop :=
  ∀ x y : V M A, Touch x y ↔ ∀ U W : Set (V M A), IsOpen U → IsOpen W → x ∈ U → y ∈ W →
    (closure U ∩ closure W).Nonempty

theorem Detects.connected [TopologicalSpace (V M A)] (h : Detects M A) :
    PreconnectedSpace (V M A) := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  have imp (x y : V M A) (hxy : Touch x y) (hx : x ∈ U) : y ∈ U := by
    by_contra hy
    have hi := (h x y).mp hxy U Uᶜ hu.isOpen hu.isClosed.isOpen_compl hx hy
    rw [hu.isClosed.closure_eq, hu.isOpen.isClosed_compl.closure_eq, inter_compl_self] at hi
    exact not_nonempty_empty hi
  rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  refine Or.inr (eq_univ_of_forall fun y ↦ ?_)
  exact (constant_of_touch (P := (· ∈ U))
    (fun a b h ↦ ⟨imp a b h, imp b a (symm h)⟩) x y).mp hx

theorem Detects.translations [TopologicalSpace (V M A)] [Subsingleton A] (hd : Detects M A) :
    ∀ e : V M A ≃ₜ V M A, ∃ g : M.G, ∀ x, e x = shift g x := by
  have fwd (e : V M A ≃ₜ V M A) (x y) (h : Touch x y) : Touch (e x) (e y) := by
    apply (hd _ _).mpr
    intro U W hu hw hx hy
    obtain ⟨z, hz, hz'⟩ := (hd _ _).mp h _ _
      (hu.preimage e.continuous) (hw.preimage e.continuous) hx hy
    rw [← e.preimage_closure] at hz hz'
    exact ⟨e z, hz, hz'⟩
  intro e
  apply rigid e.toEquiv
  intro x y
  refine ⟨fun h ↦ ?_, fwd e _ _⟩
  change Touch (e x) (e y) at h
  simpa only [Homeomorph.symm_apply_apply] using fwd e.symm _ _ h

/-- The finite tests realize the translation action. -/
theorem realize (P : Paint M A) [Subsingleton A] : @Realized M A P.topology := by
  let := P.topology
  have h : Detects M A := P.touch_iff
  exact ⟨P.t2, h.connected, fun g ↦ ⟨P.shiftHomeomorph g, fun _ ↦ rfl⟩, h.translations⟩

/-- The open marker test on a single point isolates each translation. -/
theorem Paint.discrete (P : Paint M A) [Subsingleton A] (hP : P.Marked) :
    letI := P.topology
    @DiscreteTopology (V M A ≃ₜ V M A) (compactOpenHomeoTopology (V M A)) := by
  let := P.topology
  let : TopologicalSpace (V M A ≃ₜ V M A) := compactOpenHomeoTopology (V M A)
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro f
  let U := {x | P.c x ⊆ {3}}
  let x : V M A := pt 1
  have he : {f} = {e : V M A ≃ₜ V M A | MapsTo e {x} (f.symm ⁻¹' U)} := by
    ext e
    constructor
    · rintro rfl y rfl
      change P.c (e.symm (e x)) ⊆ {3}
      rw [Homeomorph.symm_apply_apply, show P.c x = {3} from hP.2]
    intro h
    obtain ⟨g, hg⟩ := (realize P).only (e.trans f.symm)
    have hs : P.c ((e.trans f.symm) x) ⊆ {3} := h (mem_singleton x)
    rw [hg, show shift g x = pt g from congrArg pt (mul_one g)] at hs
    obtain ⟨i, hi⟩ := (P.valid.legal (pt g)).1
    obtain rfl := mem_singleton_iff.mp (hs hi)
    have hg1 := (hP.1 g).mp hi
    subst g
    apply Homeomorph.ext
    intro z
    exact f.symm_apply_eq.mp ((hg z).trans (shift_one z))
  rw [he]
  exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
    (P.isOpen_marker.preimage f.symm.continuous)).preimage continuous_induced_dom

namespace Realized

variable [TopologicalSpace (V M A)] (r : Realized M A)

omit [TopologicalSpace (V M A)] in
private theorem at_one {g h : M.G} (he : ∀ x : V M A, shift g x = shift h x) : g = h := by
  simpa only [shift, mul_one, pt.injEq] using he (pt 1)

private theorem iter (e : V M A ≃ₜ V M A) (g : M.G) (h : ∀ x, e x = shift g x)
    (n : ℕ) (x : V M A) : (e : V M A → V M A)^[n] x = shift (g ^ n) x := by
  induction n with
  | zero => simp only [Function.iterate_zero, id_eq, pow_zero, shift_one]
  | succ n ih => rw [Function.iterate_succ_apply', ih, h, pow_succ', shift_mul]

include r

theorem countable : CountableHomeomorphismGroup (V M A) := by
  choose e he using r.move
  refine ⟨Function.Surjective.countable (f := e) ?_⟩
  intro f
  obtain ⟨g, hg⟩ := r.only f
  exact ⟨g, Homeomorph.ext fun x ↦ (he g x).trans (hg x).symm⟩

theorem orbits [Subsingleton A] : FinitelyManyOrbitsSpace (V M A) := by
  let S := ({pt 1, block 1, leaf 1} : Set (V M A)) ∪ range apex
  have hf : S.Finite := (((finite_singleton _).insert _).insert _).union (finite_range _)
  have : Finite S := hf.to_subtype
  refine ⟨Finite.of_surjective (fun x : S ↦ Quotient.mk (homeoOrbitSetoid _) x.val) ?_⟩
  rintro ⟨x⟩
  suffices ∃ y ∈ S, ∃ g, shift g y = x by
    obtain ⟨y, hy, g, hg⟩ := this
    obtain ⟨e, he⟩ := r.move g
    exact ⟨⟨y, hy⟩, Quotient.sound ⟨e, (he y).trans hg⟩⟩
  cases x with
  | pt a => exact ⟨pt 1, by simp [S], a, by simp [shift]⟩
  | block a => exact ⟨block 1, by simp [S], a, by simp [shift]⟩
  | leaf a => exact ⟨leaf 1, by simp [S], a, by simp [shift]⟩
  | apex a => exact ⟨apex a, Or.inr (mem_range_self a), 1, rfl⟩

theorem not_open : ¬OpenOrbitsSpace (V M A) := by
  intro h
  have := r.conn
  have : HomogeneousSpace (V M A) := openOrbits_connected_homogeneous
  obtain ⟨e, he⟩ := HomogeneousSpace.out (pt 1 : V M A) (leaf 1)
  obtain ⟨g, hg⟩ := r.only e
  rw [hg, shift] at he
  cases he

omit r in
theorem cog (disc : @DiscreteTopology (V M A ≃ₜ V M A) (compactOpenHomeoTopology (V M A))) :
    CompactOpenHomeoGroup (V M A) := by
  let : TopologicalSpace (V M A ≃ₜ V M A) := compactOpenHomeoTopology (V M A)
  have : DiscreteTopology (V M A ≃ₜ V M A) := disc
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

theorem abelian (hc : ∀ a b : M.G, a * b = b * a) :
    AbelianHomeomorphismGroup (V M A) := by
  constructor
  intro e f
  obtain ⟨g, hg⟩ := r.only e
  obtain ⟨h, hh⟩ := r.only f
  apply Homeomorph.ext
  intro x
  change f (e x) = e (f x)
  rw [hh, hg, hg, hh, ← shift_mul, ← shift_mul, hc]

theorem nonabelian (hn : ∃ a b : M.G, a * b ≠ b * a) :
    ¬AbelianHomeomorphismGroup (V M A) := by
  intro h
  obtain ⟨g, k, hne⟩ := hn
  obtain ⟨e, he⟩ := r.move g
  obtain ⟨f, hf⟩ := r.move k
  apply hne
  apply at_one (A := A)
  intro x
  have hx : e (f x) = f (e x) := DFunLike.congr_fun (h.out f e) x
  rwa [he, hf, hf, he, ← shift_mul, ← shift_mul] at hx

theorem torsion (ht : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup (V M A) := by
  constructor
  intro e
  obtain ⟨g, hg⟩ := r.only e
  obtain ⟨n, hn, h⟩ := ht g
  exact ⟨n, hn, funext fun x ↦ by rw [iter e g hg, h, shift_one]; rfl⟩

theorem nontorsion (ht : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬TorsionHomeomorphismGroup (V M A) := by
  intro h
  obtain ⟨g, hg⟩ := ht
  obtain ⟨e, he⟩ := r.move g
  obtain ⟨n, hn, hpow⟩ := h.out e
  apply hg n hn
  apply at_one (A := A)
  intro x
  rw [← iter e g he, hpow, shift_one, id_eq]

theorem fixed [Nonempty A] : HomeomorphismFixedPointProperty (V M A) := by
  obtain ⟨a⟩ := ‹Nonempty A›
  constructor
  intro e
  obtain ⟨g, hg⟩ := r.only e
  exact ⟨apex a, hg _⟩

theorem free [IsEmpty A] : ¬HomeomorphismFixedPointProperty (V M A) := by
  intro h
  obtain ⟨g, hn⟩ := exists_ne (1 : M.G)
  obtain ⟨e, he⟩ := r.move g
  obtain ⟨x, hx⟩ := h.out e
  rw [he] at hx
  cases x with
  | apex a => exact isEmptyElim a
  | _ => simp [shift, hn] at hx

end Realized

end TopologyByExample.Spaces.ContactGraph

end
end _Consolidated_006
