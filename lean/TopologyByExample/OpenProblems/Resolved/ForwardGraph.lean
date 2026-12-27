/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.EmbeddedArcs

/-!
# Oriented graphs in which almost all outgoing edges are near a vertex

Consider an oriented graph with countably many vertices in which every vertex is the end of only
finitely many edges. Its points are given by barycentric coordinates. Let a set be open if its
trace on each edge is open and if for every vertex in the set almost all edges starting at this
vertex are contained in the set. This space is weakly first countable.

It is also locally arc connected. In the usual finer topology of the graph, determined by the edges,
the space is Hausdorff and locally path connected, and a compact set is contained in a finite union
of edges. So the sets that are compact in the finer topology are closed in the coarser one, and an
arc in the finer topology is an arc in the coarser one. The path components, in the finer
topology, of an open set of the coarser topology are open in the coarser topology, since each edge
is connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.ForwardGraph

/-- An oriented graph without loops and pairs of opposite edges in which every vertex is the end of
only finitely many edges. -/
structure Graph (V : Type) where
  /-- There is an edge from the first vertex to the second. -/
  adj : V → V → Prop
  /-- There are no opposite edges and no loops. -/
  asymm : ∀ u v, adj u v → ¬ adj v u
  /-- Only finitely many edges end at a vertex. -/
  isFiniteIn_of_finite : ∀ v, {u | adj u v}.Finite

variable {V : Type} (G : Graph V)

/-- The edges, as pairs of vertices. -/
def Edge : Type := {e : V × V // G.adj e.1 e.2}

variable {G}

theorem Edge.ne (e : Edge G) : e.val.1 ≠ e.val.2 := fun h ↦ by
  have := e.property
  rw [← h] at this
  exact G.asymm _ _ this this

open Classical in
/-- Barycentric coordinates of the point with parameter `t` on an edge. -/
def coord (e : Edge G) (t : I) (v : V) : ℝ :=
  (if e.val.1 = v then 1 - t.val else 0) + if e.val.2 = v then t.val else 0

theorem coord_fst (e : Edge G) (t : I) : coord e t e.val.1 = 1 - t.val := by
  simp [coord, e.ne.symm]

theorem coord_snd (e : Edge G) (t : I) : coord e t e.val.2 = t.val := by
  simp [coord, e.ne]

theorem coord_other {e : Edge G} {v : V} (h₁ : e.val.1 ≠ v) (h₂ : e.val.2 ≠ v) (t : I) :
    coord e t v = 0 := by simp [coord, h₁, h₂]

variable (G)

/-- The points of the graph, as functions on the vertices. -/
def Pt : Type := {p : V → ℝ // ∃ (e : Edge G) (t : I), coord e t = p}

variable {G}

/-- The point with parameter `t` on an edge. -/
def pt (e : Edge G) (t : I) : Pt G := ⟨coord e t, e, t, rfl⟩

theorem exists_pt (p : Pt G) : ∃ e t, pt e t = p := by
  obtain ⟨p, e, t, h⟩ := p
  exact ⟨e, t, Subtype.ext h⟩

theorem pt_zero_eq {e f : Edge G} (h : e.val.1 = f.val.1) : pt e 0 = pt f 0 :=
  Subtype.ext (funext fun v ↦ by
    simp only [pt, coord]
    rw [h]
    simp)

theorem pt_one_eq {e f : Edge G} (h : e.val.2 = f.val.2) : pt e 1 = pt f 1 :=
  Subtype.ext (funext fun v ↦ by
    simp only [pt, coord]
    rw [h]
    simp)

theorem pt_one_eq_zero {e f : Edge G} (h : e.val.2 = f.val.1) : pt e 1 = pt f 0 :=
  Subtype.ext (funext fun v ↦ by
    simp only [pt, coord]
    rw [h]
    simp)

/-- A point that is not a vertex lies on one edge only. -/
theorem eq_of_interior {e f : Edge G} {s t : I} (h : pt e s = pt f t) (h₀ : s ≠ 0) (h₁ : s ≠ 1) :
    e = f ∧ s = t := by
  have hs₀ : s.val ≠ 0 := fun h ↦ h₀ (Subtype.ext h)
  have hs₁ : 1 - s.val ≠ 0 := fun h ↦ h₁ (Subtype.ext (sub_eq_zero.mp h).symm)
  have hc (v : V) : coord e s v = coord f t v := congrFun (congrArg Subtype.val h) v
  have ha : f.val.1 = e.val.1 ∨ f.val.2 = e.val.1 := by
    by_contra! hn
    exact hs₁ ((coord_fst e s).symm.trans ((hc _).trans (coord_other hn.1 hn.2 t)))
  have hb : f.val.1 = e.val.2 ∨ f.val.2 = e.val.2 := by
    by_contra! hn
    exact hs₀ ((coord_snd e s).symm.trans ((hc _).trans (coord_other hn.1 hn.2 t)))
  have hef : e = f := by
    rcases ha with ha | ha <;> rcases hb with hb | hb
    · exact (e.ne (ha.symm.trans hb)).elim
    · exact Subtype.ext (Prod.ext ha.symm hb.symm)
    · have := f.property
      rw [ha, hb] at this
      exact (G.asymm _ _ e.property this).elim
    · exact (e.ne (ha.symm.trans hb)).elim
  subst hef
  refine ⟨rfl, Subtype.ext ?_⟩
  rw [← coord_snd e s, hc, coord_snd]

/-- The edges through the initial vertex of an edge. -/
theorem eq_of_zero {e f : Edge G} {t : I} (h : pt e 0 = pt f t) :
    (t = 0 ∧ f.val.1 = e.val.1) ∨ (t = 1 ∧ f.val.2 = e.val.1) := by
  have h₀ : t = 0 ∨ t = 1 := by
    by_contra! hn
    exact hn.1 (eq_of_interior h.symm hn.1 hn.2).2
  have hc (v : V) : coord e 0 v = coord f t v := congrFun (congrArg Subtype.val h) v
  rcases h₀ with rfl | rfl
  · refine Or.inl ⟨rfl, ?_⟩
    by_contra hn
    have := hc e.val.1
    simp [coord, hn] at this
  · refine Or.inr ⟨rfl, ?_⟩
    by_contra hn
    have := hc e.val.1
    simp [coord, hn] at this

/-- The edges through the final vertex of an edge. -/
theorem eq_of_one {e f : Edge G} {t : I} (h : pt e 1 = pt f t) :
    (t = 0 ∧ f.val.1 = e.val.2) ∨ (t = 1 ∧ f.val.2 = e.val.2) := by
  have h₀ : t = 0 ∨ t = 1 := by
    by_contra! hn
    exact hn.2 (eq_of_interior h.symm hn.1 hn.2).2
  have hc (v : V) : coord e 1 v = coord f t v := congrFun (congrArg Subtype.val h) v
  rcases h₀ with rfl | rfl
  · refine Or.inl ⟨rfl, ?_⟩
    by_contra hn
    have := hc e.val.2
    simp [coord, hn] at this
  · refine Or.inr ⟨rfl, ?_⟩
    by_contra hn
    have := hc e.val.2
    simp [coord, hn] at this

theorem pt_injective (e : Edge G) : Function.Injective (pt e) := fun s t h ↦ by
  have := congrFun (congrArg Subtype.val h) e.val.2
  change coord e s _ = coord e t _ at this
  rw [coord_snd, coord_snd] at this
  exact Subtype.ext this

/-- Only finitely many edges contain a given point as a point that is not their initial vertex. -/
theorem finite_nonzero (p : Pt G) : {e : Edge G | ∃ s, s ≠ 0 ∧ pt e s = p}.Finite := by
  by_cases h : ∃ e s, s ≠ 0 ∧ pt e s = p
  · obtain ⟨e, s, hs, rfl⟩ := h
    have hf : {f : Edge G | f.val.2 = e.val.2}.Finite := by
      refine Finite.of_finite_image (f := fun f : Edge G ↦ f.val.1)
        ((G.finite_in e.val.2).subset ?_) ?_
      · rintro _ ⟨f, hf, rfl⟩
        have := f.property
        rwa [show f.val.2 = e.val.2 from hf] at this
      · exact fun f hf g hg h ↦ Subtype.ext (Prod.ext h (hf.trans hg.symm))
    refine (hf.insert e).subset ?_
    rintro f ⟨t, ht, hft⟩
    by_cases hs₁ : s = 1
    · subst hs₁
      rcases eq_of_one hft.symm with h | h
      · exact (ht h.1).elim
      · exact Or.inr h.2
    · exact Or.inl (eq_of_interior hft.symm hs hs₁).1.symm
  · refine finite_empty.subset fun e he ↦ h ⟨e, he⟩

variable (G)

/-- The graph with the topology determined by its edges. -/
def Fine : Type := Pt G

/-- The graph with the coarser topology. -/
def Space : Type := Pt G

variable {G}

instance : TopologicalSpace (Fine G) :=
  ⨆ e : Edge G, TopologicalSpace.coinduced (fun t : I ↦ (pt e t : Fine G)) inferInstance

theorem isOpen_fine {U : Set (Fine G)} :
    IsOpen U ↔ ∀ e : Edge G, IsOpen {t : I | (pt e t : Fine G) ∈ U} := by
  simp only [isOpen_iSup_iff]
  rfl

/-- A set is open if its trace on each edge is open, and if for every vertex in the set almost all
edges starting at this vertex are contained in the set. -/
instance : TopologicalSpace (Space G) where
  IsOpen U := (∀ e : Edge G, IsOpen {t : I | (pt e t : Space G) ∈ U}) ∧
    ∀ e : Edge G, (pt e 0 : Space G) ∈ U →
      {f : Edge G | f.val.1 = e.val.1 ∧ ¬ ∀ t, (pt f t : Space G) ∈ U}.Finite
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦
    finite_empty.subset fun _ hf ↦ hf.2 fun _ ↦ trivial⟩
  isOpen_inter A B hA hB := ⟨fun e ↦ (hA.1 e).inter (hB.1 e), fun e he ↦
    ((hA.2 e he.1).union (hB.2 e he.2)).subset fun f hf ↦ by
      by_contra hn
      simp only [mem_union, mem_ofPred_eq, not_or, not_and, not_not] at hn
      exact hf.2 fun t ↦ ⟨hn.1 hf.1 t, hn.2 hf.1 t⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun e ↦ ?_, fun e he ↦ ?_⟩
    · have : {t : I | (pt e t : Space G) ∈ ⋃₀ S} =
          ⋃ U ∈ S, {t : I | (pt e t : Space G) ∈ U} := by
        ext t
        rw [mem_iUnion₂]
        exact ⟨fun ⟨U, h, h'⟩ ↦ ⟨U, h, h'⟩, fun ⟨U, h, h'⟩ ↦ ⟨U, h, h'⟩⟩
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 e
    · obtain ⟨U, hU, heU⟩ := mem_sUnion.mp he
      exact ((hS U hU).2 e heU).subset fun f hf ↦
        ⟨hf.1, fun h ↦ hf.2 fun t ↦ mem_sUnion.mpr ⟨U, hU, h t⟩⟩

theorem isOpen_space {U : Set (Space G)} : IsOpen U ↔
    (∀ e : Edge G, IsOpen {t : I | (pt e t : Space G) ∈ U}) ∧
      ∀ e : Edge G, (pt e 0 : Space G) ∈ U →
        {f : Edge G | f.val.1 = e.val.1 ∧ ¬ ∀ t, (pt f t : Space G) ∈ U}.Finite := Iff.rfl

theorem fine_of_space {U : Set (Pt G)} (h : IsOpen (X := Space G) U) : IsOpen (X := Fine G) U :=
  isOpen_fine.mpr h.1

/-- The space is weakly first countable. -/
theorem weak [Countable V] : RadialMore.Weak (Space G) := by
  classical
  have : Countable (Edge G) := inferInstanceAs (Countable (Subtype _))
  obtain ⟨ν, hν⟩ := Countable.exists_injective_nat (Edge G)
  let B (z : Space G) (k : ℕ) : Set (Space G) := {w | w = z ∨ ∃ (e : Edge G) (s t : I),
    pt e s = z ∧ pt e t = w ∧ (dist t s < 1 / ((k : ℝ) + 1) ∨ (s = 0 ∧ k ≤ ν e))}
  refine ⟨B, fun z k ↦ Or.inl rfl, fun z k l hkl w hw ↦ ?_, fun U ↦ ⟨fun hU z hz ↦ ?_,
    fun h ↦ isOpen_space.mpr ⟨fun e ↦ ?_, fun e he ↦ ?_⟩⟩⟩
  · rcases hw with hw | ⟨e, s, t, hs, ht, h⟩
    · exact Or.inl hw
    · exact Or.inr ⟨e, s, t, hs, ht, h.imp (fun h ↦ h.trans_le (Nat.one_div_le_one_div hkl))
        (fun h ↦ ⟨h.1, hkl.trans h.2⟩)⟩
  · let Bad : Set (Edge G) := {e | ∃ s, pt e s = z ∧ ¬ (s = 0 ∧ ∀ t, (pt e t : Space G) ∈ U)}
    have hBad : Bad.Finite := by
      by_cases hv : ∃ e : Edge G, pt e 0 = z
      · obtain ⟨e, rfl⟩ := hv
        refine ((finite_nonzero (pt e 0)).union (hU.2 e hz)).subset ?_
        rintro f ⟨s, hs, hn⟩
        by_cases h₀ : s = 0
        · subst h₀
          rcases eq_of_zero hs.symm with h | h
          · exact Or.inr ⟨h.2, fun h' ↦ hn ⟨rfl, h'⟩⟩
          · exact absurd h.1 (by simp)
        · exact Or.inl ⟨s, h₀, hs⟩
      · refine (finite_nonzero z).subset ?_
        rintro f ⟨s, hs, -⟩
        exact ⟨s, fun h ↦ hv ⟨f, h ▸ hs⟩, hs⟩
    have hk (e : Edge G) : ∃ k : ℕ, ν e < k ∧ ∀ s t : I, pt e s = z →
        dist t s < 1 / ((k : ℝ) + 1) → (pt e t : Space G) ∈ U := by
      by_cases hs : ∃ s, pt e s = z
      · obtain ⟨s, hs⟩ := hs
        obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp (hU.1 e) s (show pt e s ∈ U from hs ▸ hz)
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
        refine ⟨max k (ν e + 1), by omega, fun s' t hs' hd ↦ hb ?_⟩
        obtain rfl := pt_injective e (hs'.trans hs.symm)
        exact Metric.mem_ball.mpr
          ((hd.trans_le (Nat.one_div_le_one_div (le_max_left _ _))).trans hk)
      · exact ⟨ν e + 1, by omega, fun s t hs' ↦ (hs ⟨s, hs'⟩).elim⟩
    choose k hkν hkU using hk
    obtain ⟨m, hm⟩ := (hBad.image k).bddAbove
    refine ⟨m, ?_⟩
    rintro w (rfl | ⟨e, s, t, hs, rfl, h⟩)
    · exact hz
    by_cases he : e ∈ Bad
    · have hle : k e ≤ m := hm (mem_image_of_mem k he)
      rcases h with h | h
      · exact hkU e s t hs (h.trans_le (Nat.one_div_le_one_div hle))
      · exact absurd h.2 (by have := hkν e; omega)
    · by_contra hn
      exact he ⟨s, hs, fun h' ↦ hn (h'.2 t)⟩
  · refine Metric.isOpen_iff.mpr fun s hs ↦ ?_
    obtain ⟨k, hk⟩ := h _ hs
    exact ⟨1 / ((k : ℝ) + 1), Nat.one_div_pos_of_nat, fun t ht ↦
      hk (Or.inr ⟨e, s, t, rfl, rfl, Or.inl (Metric.mem_ball.mp ht)⟩)⟩
  · obtain ⟨k, hk⟩ := h _ he
    refine ((finite_Iio k).preimage (f := ν) hν.injOn).subset fun f hf ↦ ?_
    by_contra hn
    exact hf.2 fun t ↦ hk (Or.inr ⟨f, 0, t, pt_zero_eq hf.1, rfl, Or.inr ⟨rfl, not_lt.mp hn⟩⟩)

/-! ### Arcs -/

theorem continuous_edge (e : Edge G) : Continuous (Y := Fine G) (pt e) :=
  continuous_def.mpr fun _ hU ↦ isOpen_fine.mp hU e

instance : T2Space (Fine G) := by
  let val (p : Fine G) : V → ℝ := Subtype.val (p := fun p ↦ ∃ (e : Edge G) (t : I), coord e t = p) p
  have hc : Continuous val := by
    refine continuous_pi fun v ↦ continuous_def.mpr fun U hU ↦ isOpen_fine.mpr fun e ↦ ?_
    have : Continuous fun t : I ↦ coord e t v := by
      unfold coord
      split_ifs <;> fun_prop
    exact hU.preimage this
  exact T2Space.of_injective_continuous (f := val) (fun _ _ h ↦ Subtype.ext h) hc

instance : LocallyPathConnectedSpace (Fine G) := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let q : (Σ _ : Edge G, I) → Fine G := fun z ↦ pt z.1 z.2
  have hq : IsQuotientMap q := by
    refine (isQuotientMap_iff _).mpr ⟨isCoinducing_iff.mpr fun U ↦ ?_, fun p ↦ ?_⟩
    · rw [isOpen_fine, isOpen_sigma_iff]
      rfl
    · obtain ⟨e, t, h⟩ := exists_pt p
      exact ⟨⟨e, t⟩, h⟩
  exact hq.locallyPathConnectedSpace

/-- A set with finite trace on each edge is closed in the finer topology. -/
theorem closed_of_finite {S : Set (Fine G)}
    (h : ∀ e : Edge G, {t : I | (pt e t : Fine G) ∈ S}.Finite) :
    IsClosed S :=
  isOpen_compl_iff.mp (isOpen_fine.mpr fun e ↦ (h e).isClosed.isOpen_compl)

theorem finite_of_compact {K S : Set (Fine G)} (hK : IsCompact K) (hS : S ⊆ K)
    (h : ∀ e : Edge G, {t : I | (pt e t : Fine G) ∈ S}.Finite) : S.Finite := by
  refine (hK.of_isClosed_subset (closed_of_finite h) hS).finite ?_
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ⟨(S \ {x})ᶜ,
    (closed_of_finite (S := S \ {x}) fun e ↦ (h e).subset
      fun t ht ↦ ht.1).isOpen_compl, ?_⟩
  ext y
  simp only [mem_inter_iff, mem_compl_iff, mem_sdiff, mem_singleton_iff, not_and, not_not]
  exact ⟨fun h ↦ h.1 h.2, fun h ↦ ⟨fun _ ↦ h, h ▸ hx⟩⟩

/-- A compact set of the finer topology is contained in a finite union of edges. -/
theorem compact_subset {K : Set (Fine G)} (hK : IsCompact K) :
    ∃ F : Set (Edge G), F.Finite ∧ K ⊆ ⋃ e ∈ F, range (pt e) := by
  classical
  let E₁ : Set (Edge G) := {e | ∃ t, t ≠ 0 ∧ t ≠ 1 ∧ (pt e t : Fine G) ∈ K}
  have h₁ : E₁.Finite := by
    choose! t ht using fun (e : Edge G) (he : e ∈ E₁) ↦ he
    have hS := finite_of_compact (S := (fun e ↦ (pt e (t e) : Fine G)) '' E₁) hK
      (by rintro _ ⟨e, he, rfl⟩; exact (ht e he).2.2) fun e ↦ by
        refine ((finite_singleton (t e)).subset ?_)
        rintro s ⟨f, hf, hs⟩
        obtain ⟨rfl, rfl⟩ := eq_of_interior hs (ht f hf).1 (ht f hf).2.1
        rfl
    refine hS.of_finite_image fun e he f hf h ↦ ?_
    exact (eq_of_interior h (ht e he).1 (ht e he).2.1).1
  let S : Set (Fine G) := {p | p ∈ K ∧ ∃ e, p = pt e 0 ∨ p = pt e 1}
  have h₂ : S.Finite := by
    refine finite_of_compact hK (fun p hp ↦ hp.1) fun e ↦ (toFinite ({0, 1} : Set I)).subset ?_
    rintro t ⟨-, f, h | h⟩
    · exact (eq_of_zero h.symm).imp And.left And.left
    · exact (eq_of_one h.symm).imp And.left And.left
  choose g _ hg using fun p : Fine G ↦ exists_pt p
  refine ⟨E₁ ∪ g '' S, h₁.union (h₂.image g), fun p hp ↦ ?_⟩
  obtain ⟨e, t, rfl⟩ := exists_pt p
  by_cases h : t = 0 ∨ t = 1
  · have hS : (pt e t : Fine G) ∈ S :=
      ⟨hp, e, h.imp (fun h ↦ congrArg (pt e) h) (fun h ↦ congrArg (pt e) h)⟩
    exact mem_iUnion₂.mpr ⟨g (pt e t), Or.inr ⟨_, hS, rfl⟩, _, hg (pt e t)⟩
  · push Not at h
    exact mem_iUnion₂.mpr ⟨e, Or.inl ⟨t, h.1, h.2, hp⟩, t, rfl⟩

/-- A closed part of an edge is closed in the coarser topology. -/
theorem closed_edge (e : Edge G) {C : Set I} (hC : IsClosed C) :
    IsClosed (X := Space G) (pt e '' C) := by
  refine isOpen_compl_iff.mp (isOpen_space.mpr ⟨fun f ↦ ?_, fun f hf ↦ ?_⟩)
  · suffices h : IsClosed {t : I | pt f t ∈ pt e '' C} from h.isOpen_compl
    by_cases hef : f = e
    · subst hef
      convert hC using 1
      ext t
      exact (pt_injective f).mem_set_image
    · refine ((toFinite ({0, 1} : Set I)).subset ?_).isClosed
      rintro t ⟨s, -, hs⟩
      by_contra hn
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
      exact hef (eq_of_interior hs.symm hn.1 hn.2).1
  · have h₁ : {g : Edge G |
        g.val.1 = f.val.1 ∧ (g.val.2 = e.val.1 ∨ g.val.2 = e.val.2)}.Finite := by
      refine Finite.of_finite_image (f := fun g : Edge G ↦ g.val)
        ((toFinite ({(f.val.1, e.val.1), (f.val.1, e.val.2)} : Set (V × V))).subset ?_)
        (Subtype.val_injective.injOn)
      rintro _ ⟨g, ⟨h, h' | h'⟩, rfl⟩
      · exact Or.inl (Prod.ext h h')
      · exact Or.inr (Prod.ext h h')
    refine (h₁.insert e).subset ?_
    rintro g ⟨hg, hn⟩
    obtain ⟨t, ht⟩ := not_forall.mp hn
    obtain ⟨s, hs, hst⟩ : pt g t ∈ pt e '' C := not_not.mp ht
    clear ht
    by_cases ht : t = 0
    · subst ht
      exact (hf ⟨s, hs, hst.trans (pt_zero_eq hg)⟩).elim
    by_cases ht₁ : t = 1
    · subst ht₁
      exact Or.inr ⟨hg, (eq_of_one hst.symm).imp (fun h ↦ h.2.symm) (fun h ↦ h.2.symm)⟩
    · exact Or.inl (eq_of_interior hst.symm ht ht₁).1

theorem closed_of_compact {K : Set (Pt G)} (hK : IsCompact (X := Fine G) K) :
    IsClosed (X := Space G) K := by
  obtain ⟨F, hF, h⟩ := compact_subset hK
  have he : K = ⋃ e ∈ F, pt e '' (pt e ⁻¹' K) := by
    refine Subset.antisymm (fun p hp ↦ ?_) ?_
    · obtain ⟨e, he, t, rfl⟩ := mem_iUnion₂.mp (h hp)
      exact mem_iUnion₂.mpr ⟨e, he, t, hp, rfl⟩
    · exact iUnion₂_subset fun e _ ↦ image_preimage_subset _ _
  have hc : IsClosed (X := Space G) (⋃ e ∈ F, pt e '' (pt e ⁻¹' K)) :=
    hF.isClosed_biUnion fun e _ ↦ closed_edge e (hK.isClosed.preimage (continuous_edge e))
  exact he ▸ hc

/-- The space is locally arc connected. -/
theorem locallyArcConnected : LocallyArcConnectedSpace (Space G) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  have hU' : IsOpen (X := Fine G) U := fine_of_space hU
  let W : Set (Fine G) := pathComponentIn (X := Fine G) U x
  have hW : IsOpen W := hU'.pathComponentIn x
  have hsub : W ⊆ U := pathComponentIn_subset
  have hxW : x ∈ W := mem_pathComponentIn_self (X := Fine G) hx
  have hpc : IsPathConnected W := isPathConnected_pathComponentIn (X := Fine G) hx
  refine ⟨W, isOpen_space.mpr ⟨isOpen_fine.mp hW, fun e he ↦ (hU.2 e (hsub he)).subset ?_⟩, hxW,
    hsub, ⟨fun a b hab ↦ ?_⟩⟩
  · rintro f ⟨hf, hn⟩
    refine ⟨hf, fun h ↦ hn fun t ↦ ?_⟩
    have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)
    have hr : IsPathConnected (X := Fine G) (range (pt f)) :=
      isPathConnected_range (continuous_edge f)
    have hj := (hr.joinedIn _ ⟨0, rfl⟩ _ ⟨t, rfl⟩).mono (range_subset_iff.mpr h)
    rw [pt_zero_eq hf] at hj
    exact JoinedIn.trans (X := Fine G) he hj
  · have : PathConnectedSpace W := isPathConnected_iff_pathConnectedSpace.mp hpc
    have : InjectivelyPathConnectedSpace W := injectivelyPathConnectedSpace_of_t2_pathPreconnected
    obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_arc (⟨a.val, a.property⟩ : W) ⟨b.val, b.property⟩
      fun h ↦ hab (Subtype.ext (congrArg Subtype.val h))
    let f (t : I) : Pt G := (p t).val
    have hf : Continuous (Y := Fine G) f := continuous_subtypeVal.comp p.continuous
    have hf' : Continuous (Y := Space G) f :=
      continuous_def.mpr fun O hO ↦ (fine_of_space hO).preimage hf
    have hfi : Function.Injective f := Subtype.val_injective.comp hp.injective
    have he : IsClosedEmbedding (Y := Space G) f := .of_continuous_injective_isClosedMap hf' hfi
      fun C hC ↦ closed_of_compact (hC.isCompact.image hf)
    let γ : Path a b :=
      { toFun t := ⟨f t, (p t).property⟩
        continuous_toFun := hf'.subtype_mk _
        source' := Subtype.ext (congrArg Subtype.val p.source)
        target' := Subtype.ext (congrArg Subtype.val p.target) }
    exact ⟨γ, IsEmbedding.of_comp γ.continuous continuous_subtypeVal he.isEmbedding⟩

end TopologyByExample.OpenProblems.Resolved.ForwardGraph
