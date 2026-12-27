/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeBase.Nielsen
public import TopologyByExample.Theorems.Tietze.Diamond
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Homotopy equivalences of directed graphs with bouquets

Realize an arbitrary directed graph by points and closed intervals.
Use square fillings to build homotopies from tracks of vertices.
Collapse a family of tree edges to get a homotopy equivalence to the
bouquet on the other edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EdgeGraph

/-! ## Filling squares from path homotopies

A square with prescribed maps on all four sides extends continuously
whenever the two broken paths between opposite corners are homotopic
relative to their endpoints. Pass through a quotient diamond to
convert a homotopy into a square with four mobile sides.
-/

section

open Function Topology

open scoped unitInterval
open PresentationMoves Diamond

namespace Square

/-- Collapse two opposite sides of a square to points. -/
def chord : C(I × I, Diamond) :=
  ⟨fun z ↦ slide z.1 (upper z.2),
    continuous_slide.comp (continuous_fst.prodMk (upper.continuous.comp continuous_snd))⟩

@[simp] theorem chord_zero (t : I) : chord (0, t) = upper t :=
  slide_zero _

@[simp] theorem chord_one (t : I) : chord (1, t) = lower t := by
  change slide 1 _ = _
  rw [slide_one, slot_upper]

theorem slot_chord (s t : I) : slot (chord (s, t)) = t := slot_upper t

theorem chord_onto : Surjective chord := by
  intro z
  let t := slot z
  have hx : 2 * t.val - 1 = z.val.1 := by
    change 2 * ((z.val.1 + 1) / 2) - 1 = _
    ring
  have hy := abs_le.mp (show |z.val.2| ≤ 1 - |z.val.1| by linarith [z.property])
  let w := 1 - |z.val.1|
  by_cases hw : w = 0
  · refine ⟨(0, t), ?_⟩
    rw [chord_zero]
    apply Subtype.ext
    change (2 * t.val - 1, 1 - |2 * t.val - 1|) = _
    rw [hx]
    exact Prod.ext rfl (by change w = z.val.2; unfold w at *; linarith [hy.1, hy.2])
  have hp : 0 < w := lt_of_le_of_ne (by unfold w; linarith [hy.1, hy.2]) (Ne.symm hw)
  let s : I := ⟨(w - z.val.2) / (2 * w), by
    have ha : -w ≤ z.val.2 := hy.1
    have hb : z.val.2 ≤ w := hy.2
    exact ⟨div_nonneg (sub_nonneg.mpr hb) (by linarith),
      (div_le_iff₀ (by linarith : 0 < 2 * w)).mpr (by linarith)⟩⟩
  refine ⟨(s, t), Subtype.ext (Prod.ext hx ?_)⟩
  change (1 - s.val) * (1 - |2 * t.val - 1|) + s.val * (|2 * t.val - 1| - 1) = z.val.2
  rw [hx, show |z.val.1| - 1 = -w by unfold w; ring]
  change (1 - (w - z.val.2) / (2 * w)) * w + (w - z.val.2) / (2 * w) * -w = _
  field_simp
  ring

theorem chord_quotient : IsQuotientMap chord :=
  IsQuotientMap.of_surjective_continuous chord_onto chord.continuous

theorem chord_eq {s u t v : I} (h : chord (s, t) = chord (u, v)) :
    t = v ∧ (s = u ∨ t = 0 ∨ t = 1) := by
  have he : t = v := (slot_chord s t).symm.trans ((congrArg slot h).trans (slot_chord u v))
  subst v
  refine ⟨rfl, ?_⟩
  have hy := congrArg (fun d : Diamond ↦ d.val.2) h
  let w := |2 * t.val - 1|
  change (1 - s.val) * (1 - w) + s.val * (w - 1) =
    (1 - u.val) * (1 - w) + u.val * (w - 1) at hy
  have hz : (s.val - u.val) * (w - 1) = 0 := by linarith
  rcases mul_eq_zero.mp hz with hs | ht
  · exact .inl (Subtype.ext (sub_eq_zero.mp hs))
  right
  unfold w at ht
  rcases le_total (2 * t.val - 1) 0 with h | h
  · rw [abs_of_nonpos h] at ht
    exact .inl (Subtype.ext (show t.val = 0 by linarith))
  rw [abs_of_nonneg h] at ht
  exact .inr (Subtype.ext (show t.val = 1 by linarith))

/-- Rotate and scale a square to a diamond. -/
def skew : C(I × I, Diamond) where
  toFun z := ⟨(z.1.val + z.2.val - 1, z.2.val - z.1.val), by
    change |z.1.val + z.2.val - 1| + |z.2.val - z.1.val| ≤ 1
    rw [← le_sub_iff_add_le, abs_le]
    constructor
    · rw [neg_sub, sub_le_iff_le_add, abs_le]
      constructor <;> linarith [z.1.property.1, z.2.property.1]
    · rw [le_sub_comm, abs_le]
      constructor <;> linarith [z.1.property.2, z.2.property.2]⟩
  continuous_toFun := by fun_prop

theorem skew_zero (t : I) : skew (0, t) = upper (early t) := by
  apply Subtype.ext
  change (0 + t.val - 1, t.val - 0) = (2 * (t.val / 2) - 1, 1 - |2 * (t.val / 2) - 1|)
  rw [show 2 * (t.val / 2) - 1 = t.val - 1 by ring, abs_of_nonpos (sub_nonpos.mpr t.property.2)]
  exact Prod.ext (by dsimp; ring) (by dsimp; ring)

theorem skew_one (t : I) : skew (1, t) = lower (late t) := by
  apply Subtype.ext
  change (1 + t.val - 1, t.val - 1) =
    (2 * ((t.val + 1) / 2) - 1, |2 * ((t.val + 1) / 2) - 1| - 1)
  rw [show 2 * ((t.val + 1) / 2) - 1 = t.val by ring, abs_of_nonneg t.property.1]
  exact Prod.ext (by dsimp; ring) rfl

theorem skew_left (s : I) : skew (s, 0) = lower (early s) := by
  apply Subtype.ext
  change (s.val + 0 - 1, 0 - s.val) = (2 * (s.val / 2) - 1, |2 * (s.val / 2) - 1| - 1)
  rw [show 2 * (s.val / 2) - 1 = s.val - 1 by ring, abs_of_nonpos (sub_nonpos.mpr s.property.2)]
  exact Prod.ext (by dsimp; ring) (by dsimp; ring)

theorem skew_right (s : I) : skew (s, 1) = upper (late s) := by
  apply Subtype.ext
  change (s.val + 1 - 1, 1 - s.val) =
    (2 * ((s.val + 1) / 2) - 1, 1 - |2 * ((s.val + 1) / 2) - 1|)
  rw [show 2 * ((s.val + 1) / 2) - 1 = s.val by ring, abs_of_nonneg s.property.1]
  exact Prod.ext (by dsimp; ring) rfl

variable {X : Type*} [TopologicalSpace X] {a b c d : X}

/-- Fill the square by a homotopy between the two paths joining
its opposite corners. -/
theorem fill {p : Path a b} {q : Path c d} {u : Path a c} {v : Path b d}
    (h : (p.trans v).Homotopic (u.trans q)) :
    ∃ f : C(I × I, X), (∀ t, f (0, t) = p t) ∧ (∀ t, f (1, t) = q t) ∧
      (∀ s, f (s, 0) = u s) ∧ (∀ s, f (s, 1) = v s) := by
  obtain ⟨H⟩ := h
  let g : C(I × I, X) := ⟨H, H.continuous⟩
  have hg : ∀ z z', chord z = chord z' → g z = g z' := by
    rintro ⟨s, t⟩ ⟨s', t'⟩ he
    obtain ⟨rfl, rfl | rfl | rfl⟩ := chord_eq he
    · rfl
    · exact (H.source s).trans (H.source s').symm
    exact (H.target s).trans (H.target s').symm
  let k := chord_quotient.lift g hg
  have hk (s t : I) : k (chord (s, t)) = H (s, t) := by
    change (k.comp chord) (s, t) = _
    rw [show k.comp chord = g from chord_quotient.lift_comp g hg]
    rfl
  have hk₀ (t : I) : k (upper t) = p.trans v t := by
    rw [← chord_zero, hk]
    exact H.apply_zero _
  have hk₁ (t : I) : k (lower t) = u.trans q t := by
    rw [← chord_one, hk]
    exact H.apply_one _
  refine ⟨k.comp skew, ?_, ?_, ?_, ?_⟩
  · intro t
    rw [ContinuousMap.comp_apply, skew_zero, hk₀, trans_early]
  · intro t
    rw [ContinuousMap.comp_apply, skew_one, hk₁, trans_late]
  · intro s
    rw [ContinuousMap.comp_apply, skew_left, hk₁, trans_early]
  intro s
  rw [ContinuousMap.comp_apply, skew_right, hk₀, trans_late]

end Square

end

/-! ## Directed graphs as topological spaces

Attach the endpoints of an interval for every oriented edge, including
loops and parallel edges. Homotopies out of the realization can be
constructed by matching paths on the vertices.
-/

section

open Function Topology

open scoped unitInterval

/-- A directed multigraph. -/
structure Graph (V E : Type*) where
  /-- Source vertex. -/
  src : E → V
  /-- Target vertex. -/
  dst : E → V

namespace Graph

variable {V E X : Type*} [TopologicalSpace X] (G : Graph V E)

/-- Give the vertices the discrete topology before gluing. -/
abbrev Pieces (V E : Type*) := (Σ _ : V, Unit) ⊕ (Σ _ : E, I)

/-- Glue an edge to the two specified vertices. -/
inductive Glue : Pieces V E → Pieces V E → Prop
  | src (e : E) : Glue (.inr ⟨e, 0⟩) (.inl ⟨G.src e, ()⟩)
  | dst (e : E) : Glue (.inr ⟨e, 1⟩) (.inl ⟨G.dst e, ()⟩)

/-- The topological graph. -/
abbrev Space := Quot (Glue G)

/-- Include a vertex. -/
def vertex (v : V) : G.Space := Quot.mk _ (.inl ⟨v, ()⟩)

/-- Traverse the edge interval. -/
def edge (e : E) : Path (G.vertex (G.src e)) (G.vertex (G.dst e)) where
  toFun t := Quot.mk _ (.inr ⟨e, t⟩)
  continuous_toFun := continuous_quot_mk.comp (continuous_inr.comp continuous_sigmaMk)
  source' := Quot.sound (.src e)
  target' := Quot.sound (.dst e)

theorem cases {P : G.Space → Prop} (a : ∀ v, P (G.vertex v)) (b : ∀ e t, P (G.edge e t))
    (x : G.Space) : P x := by
  induction x using Quot.inductionOn with
  | h x =>
    rcases x with ⟨v, _⟩ | ⟨e, t⟩
    · exact a v
    exact b e t

theorem continuous_iff {f : G.Space → X} :
    Continuous f ↔ ∀ e, Continuous (f ∘ G.edge e) := by
  rw [isQuotientMap_quot_mk.continuous_iff, continuous_sum_dom, continuous_sigma_iff,
    continuous_sigma_iff]
  exact ⟨And.right, fun h ↦ ⟨fun _ ↦ continuous_of_discreteTopology, h⟩⟩

/-- A compact graph when both sets are finite. -/
theorem compact [Finite V] [Finite E] : CompactSpace G.Space := inferInstance

variable (a : V → X) (b : ∀ e, Path (a (G.src e)) (a (G.dst e)))

/-- Specify a map by its vertices and edges. -/
def paste : C(G.Space, X) where
  toFun := Quot.lift (Sum.elim (fun z : Σ _ : V, Unit ↦ a z.1) (fun z : Σ _ : E, I ↦
    b z.1 z.2)) (by
    intro x y h
    cases h with
    | src e => exact (b e).source
    | dst e => exact (b e).target)
  continuous_toFun := G.continuous_iff.mpr fun e ↦ (b e).continuous

@[simp] theorem paste_vertex (v : V) : G.paste a b (G.vertex v) = a v := rfl

@[simp] theorem paste_edge (e : E) (t : I) : G.paste a b (G.edge e t) = b e t := rfl

@[simp] theorem map_paste (e : E) : (G.edge e).map (G.paste a b).continuous = b e := rfl

/-- A path for each vertex and a path homotopy for each edge
give a homotopy out of the graph. -/
theorem homotopic {f g : C(G.Space, X)}
    (u : ∀ v, Path (f (G.vertex v)) (g (G.vertex v)))
    (h : ∀ e, (((G.edge e).map f.continuous).trans (u (G.dst e))).Homotopic
      ((u (G.src e)).trans ((G.edge e).map g.continuous))) :
    f.Homotopic g := by
  choose d h₀ h₁ ha hb using fun e ↦ Square.fill (h e)
  let w (e : E) : Path (u (G.src e)).toContinuousMap (u (G.dst e)).toContinuousMap :=
    { toContinuousMap := ((d e).comp ⟨Prod.swap, continuous_swap⟩).curry
      source' := ContinuousMap.ext (ha e)
      target' := ContinuousMap.ext (hb e) }
  let k := G.paste (fun v ↦ (u v).toContinuousMap) w
  refine ⟨⟨⟨fun z ↦ k z.2 z.1, k.uncurry.continuous.comp continuous_swap⟩, ?_, ?_⟩⟩
  · exact G.cases (fun v ↦ (u v).source) h₀
  exact G.cases (fun v ↦ (u v).target) h₁

end Graph

end

/-! ## Collapse of a spanning tree

Choose a family of paths along a tree from a fixed root. Collapsing
the tree and retaining the other edges as circles gives a homotopy
equivalence to a bouquet. The effect on arbitrary triangular loops
is given by deleting the tree letters.
-/

section

open Function Topology

open PresentationMoves
open scoped ContinuousMap

variable {V E : Type*} (T : E → Prop)

/-- The edges not in the spanning tree. -/
abbrev Letters := {e : E // ¬ T e}

open Classical in
/-- Erase the spanning-tree letters in the free group. -/
def projection : FreeGroup E →* FreeGroup (Letters T) :=
  FreeGroup.lift fun e ↦ if h : T e then 1 else .of ⟨e, h⟩

open Classical in
/-- The projected image of an edge is a point or a full turn. -/
def turn (e : E) : Path (Bouquet.vertex (Letters T)) (Bouquet.vertex (Letters T)) :=
  if h : T e then .refl _ else Bouquet.generator ⟨e, h⟩

theorem element_turn (e : E) :
    element (turn T e) = read Bouquet.generator (projection T (.of e)) := by
  rw [projection, FreeGroup.lift_apply_of, turn]
  split <;> simp

theorem turn_tree {e : E} (h : T e) : turn T e = .refl _ := dite_eq_left h

@[simp] theorem turn_letter (e : Letters T) : turn T e.val = Bouquet.generator e :=
  dite_eq_right e.property

namespace Graph

variable (G : Graph V E)

/-- Send every vertex and tree edge to the basepoint, and each
complementary edge to the corresponding circle. -/
abbrev collapse : C(G.Space, Bouquet (Letters T)) :=
  G.paste (fun _ ↦ Bouquet.vertex _) (turn T)

@[simp] theorem collapse_vertex (x : V) :
    G.collapse T (G.vertex x) = Bouquet.vertex (Letters T) := rfl

@[simp] theorem collapse_edge (e : E) :
    (G.edge e).map (G.collapse T).continuous = turn T e := rfl

variable {a b c : V}

/-- View any path with vertex endpoints as a loop after projection. -/
def project (p : Path (G.vertex a) (G.vertex b)) :
    Path (Bouquet.vertex (Letters T)) (Bouquet.vertex (Letters T)) :=
  p.map (G.collapse T).continuous

@[simp] theorem project_trans (p : Path (G.vertex a) (G.vertex b))
    (q : Path (G.vertex b) (G.vertex c)) :
    G.project T (p.trans q) = (G.project T p).trans (G.project T q) :=
  p.map_trans q _

@[simp] theorem project_symm (p : Path (G.vertex a) (G.vertex b)) :
    G.project T p.symm = (G.project T p).symm := rfl

@[simp] theorem project_edge (e : E) : G.project T (G.edge e) = turn T e := rfl

@[simp] theorem project_refl (x : V) : G.project T (Path.refl (G.vertex x)) = .refl _ := rfl

/-- Tree routes from a root, with cancellation of tree edges and
trivial projected loops. -/
structure Routes (o : V) where
  /-- Follow tree edges from the root. -/
  stem : ∀ v, Path (G.vertex o) (G.vertex v)
  along : ∀ e, T e → ((stem (G.src e)).trans (G.edge e)).Homotopic (stem (G.dst e))
  trivial : ∀ v, element (G.project T (stem v)) = 1

namespace Routes

variable {G T} {o : V} (u : G.Routes T o)

/-- Traverse a non-tree edge with stems at both ends. -/
def based (e : Letters T) : Path (G.vertex o) (G.vertex o) :=
  ((u.stem (G.src e)).trans (G.edge e)).trans (u.stem (G.dst e)).symm

/-- The inverse map traverses each complementary edge with the stems
at either end. -/
abbrev expand : C(Bouquet (Letters T), G.Space) := Bouquet.send u.based

theorem based_collapse (e : Letters T) :
    ((u.based e).map (G.collapse T).continuous).Homotopic (Bouquet.generator e) := by
  change (G.project T (u.based e)).Homotopic _
  rw [← element_eq]
  simp [based, u.trivial]

theorem collapse_expand :
    ((G.collapse T).comp u.expand).Homotopic (.id _) := by
  rw [expand, Bouquet.postcomp, ← Bouquet.send_id]
  exact Bouquet.homotopic u.based_collapse

theorem expand_collapse :
    (u.expand.comp (G.collapse T)).Homotopic (.id _) := by
  apply G.homotopic (u := u.stem)
  intro e
  change (((turn T e).map u.expand.continuous).trans (u.stem (G.dst e))).Homotopic
    ((u.stem (G.src e)).trans (G.edge e))
  by_cases h : T e
  · rw [turn_tree T h]
    exact (Path.Homotopic.refl_trans _).trans (u.along e h).symm
  let a : Letters T := ⟨e, h⟩
  rw [turn_letter T a]
  have he : (Bouquet.generator a).map u.expand.continuous = u.based a :=
    Bouquet.send_generator u.based a
  rw [he]
  let p := (u.stem (G.src e)).trans (G.edge e)
  let q := u.stem (G.dst e)
  exact (Path.Homotopic.trans_assoc p q.symm q).trans
    (((Path.Homotopic.refl p).hcomp (.symm_trans q)).trans (.trans_refl p))

/-- Collapse a rooted spanning tree. -/
def equivalence : G.Space ≃ₕ Bouquet (Letters T) where
  toFun := G.collapse T
  invFun := u.expand
  left_inv := u.expand_collapse
  right_inv := u.collapse_expand

include u in
/-- Attaching disks along loops in the graph gives the presentation
complex of their projected words. The loops may start at different
vertices and their indexing need not be finite. -/
theorem attach {J : Type*} (x : J → V)
    (p : ∀ j, Path (G.vertex (x j)) (G.vertex (x j))) (r : J → FreeGroup (Letters T))
    (h : ∀ j, element (G.project T (p j)) = read Bouquet.generator (r j)) :
    Nonempty (ConeFamily.Space (fun j ↦ loop (p j)) ≃ₕ Complex r) := by
  apply ConeFamily.base_equivalence _ u.equivalence
  intro j
  change ((G.collapse T).comp (loop (p j))).Homotopic (loop _)
  rw [← loop_map]
  apply loop_homotopic
  change (G.project T (p j)).Homotopic _
  rw [← element_eq, element_realize]
  exact h j

end Routes

end Graph

end

end TopologyByExample.EdgeGraph
