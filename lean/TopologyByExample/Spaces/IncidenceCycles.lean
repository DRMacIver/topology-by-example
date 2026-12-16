/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianWellFiltered
public import TopologyByExample.Theorems.CountableEndomorphisms
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.FinCases

/-!
# An incidence space with countably many self-maps which fails well-filteredness

A tournament on six types specifies the directions of the edges between six
sequences of vertices. Two cycles force an infinite-image self-map to act on
the sequences by a common shift away from their first terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IncidenceCycles

/-- The six vertex types. -/
abbrev Kind := Fin 6

/-- Outgoing neighbours in the tournament of types. -/
def row (i : Kind) : Finset Kind :=
  match i with
  | 0 => {4, 5}
  | 1 => {0, 5}
  | 2 => {0, 1, 4}
  | 3 => {0, 1, 2}
  | 4 => {1, 3}
  | 5 => {2, 3, 4}

private theorem antisym : ∀ i j, j ∈ row i → i ∉ row j := by decide

private theorem antichain : ∀ i k, (∀ j, j ∈ row i → j ∈ row k) → i = k := by decide

private theorem outgoing : ∀ i, ∃ j, j ∈ row i := by decide

private theorem rigid (f : Kind → Kind) (h : ∀ i j, j ∈ row i → f j ∈ row (f i)) :
    ∀ i, f i = i := by
  have check : ∀ a b, a ∈ row b → ∀ c, a ∈ row c → b ∈ row c →
      ∀ d, a ∈ row d → b ∈ row d → c ∈ row d →
      ∀ e, e ∈ row a → e ∈ row c → b ∈ row e → d ∈ row e →
      ∀ w, w ∈ row a → w ∈ row b → c ∈ row w → d ∈ row w → e ∈ row w →
      a = 0 ∧ b = 1 ∧ c = 2 ∧ d = 3 ∧ e = 4 ∧ w = 5 := by decide
  obtain ⟨a, b, c, d, e, w⟩ := check _ _ (h 1 0 (by decide))
    _ (h 2 0 (by decide)) (h 2 1 (by decide))
    _ (h 3 0 (by decide)) (h 3 1 (by decide)) (h 3 2 (by decide))
    _ (h 0 4 (by decide)) (h 2 4 (by decide)) (h 4 1 (by decide)) (h 4 3 (by decide))
    _ (h 0 5 (by decide)) (h 1 5 (by decide)) (h 5 2 (by decide)) (h 5 3 (by decide))
    (h 5 4 (by decide))
  intro i
  fin_cases i <;> assumption

/-- A vertex records a type and an index. -/
abbrev Vertex := Kind × ℕ

/-- The edge condition between two vertices. -/
def Arrow (u v : Vertex) : Prop :=
  v.1 ∈ row u.1 ∧ u.2 + (if u.1 = 0 ∧ v.1 = 5 then 1 else 0) ≤
    v.2 + (if u.1 = 1 ∧ v.1 = 0 then 1 else 0)

/-- Each oriented edge is a single point of the incidence space. -/
abbrev Edge := {p : Vertex × Vertex // Arrow p.1 p.2}

/-- The points of the incidence space are vertices and edges. -/
inductive Space
  | vertex (u : Vertex)
  | edge (e : Edge)

open Space

instance : Countable Space :=
  Function.Surjective.countable (f := Sum.elim vertex edge) (by
    rintro (u | e)
    · exact ⟨.inl u, rfl⟩
    exact ⟨.inr e, rfl⟩)

instance : Infinite Space :=
  Infinite.of_injective (fun n : ℕ ↦ vertex (0, n)) (by simp [Function.Injective])

/-- Principal lower sets for incidence, with each vertex below its incident edges. -/
def down : Space → Set Space
  | vertex u => {vertex u}
  | edge e => {edge e, vertex e.val.1, vertex e.val.2}

private theorem self (x : Space) : x ∈ down x := by cases x <;> simp [down]

private theorem finite (x : Space) : (down x).Finite := by cases x <;> simp [down]

private theorem lower {x y : Space} (h : x ∈ down y) : down x ⊆ down y := by
  cases y with
  | vertex u =>
    rw [show x = vertex u from h]
  | edge e =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at h
    rcases h with rfl | rfl | rfl <;> simp [down]

instance : TopologicalSpace Space where
  IsOpen U := (U.Nonempty → Uᶜ.Finite) ∧ ∀ x y, x ∈ down y → x ∈ U → y ∈ U
  isOpen_univ := ⟨by simp, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter s t hs ht := by
    refine ⟨?_, fun x y h hx ↦ ⟨hs.2 x y h hx.1, ht.2 x y h hx.2⟩⟩
    rintro ⟨x, hx, hx'⟩
    rw [compl_inter]
    exact (hs.1 ⟨x, hx⟩).union (ht.1 ⟨x, hx'⟩)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      exact ((hs U hu).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hu))
    rintro x y h ⟨U, hu, hx⟩
    exact ⟨U, hu, (hs U hu).2 x y h hx⟩

private theorem op {U : Set Space} : IsOpen U ↔
    (U.Nonempty → Uᶜ.Finite) ∧ ∀ x y, x ∈ down y → x ∈ U → y ∈ U := Iff.rfl

private theorem closed (x : Space) : IsClosed (down x) := by
  refine isOpen_compl_iff.mp (op.mpr ⟨fun _ ↦ ?_, ?_⟩)
  · simpa using finite x
  exact fun y z h hy hz ↦ hy (lower hz h)

/-- The proper closed sets are finite, so all subsets are compact. -/
theorem noetherian : NoetherianSpace Space := by
  apply noetherianSpace_iff_isCompact.mpr
  intro A
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨∅, empty_subset _⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu ha)
  have hf : (A \ U i).Finite := ((op.mp (ho i)).1 ⟨a, hi⟩).subset (sdiff_subset_compl _ _)
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hu)
  classical
  refine ⟨insert i s, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (hs ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, he⟩

/-- The space is irreducible without a generic point, hence fails well-filteredness. -/
theorem not_wellFiltered : ¬ WellFilteredSpace Space := by
  intro h
  have := noetherian
  have hirr : IsIrreducible (univ : Set Space) := by
    refine ⟨univ_nonempty, fun U V hu hv hU hV ↦ ?_⟩
    rw [univ_inter] at hU hV ⊢
    have hf := ((op.mp hu).1 hU).union ((op.mp hv).1 hV)
    rw [← compl_inter] at hf
    exact hf.infinite_compl.nonempty.mono (by simp)
  obtain ⟨x, hx⟩ := (noetherian_wellFiltered_quasiSober (X := Space)).sober hirr isClosed_univ
  apply infinite_univ (α := Space)
  have hs : closure {x} ⊆ down x :=
    closure_minimal (singleton_subset_iff.mpr (self _)) (closed x)
  rw [show closure {x} = univ from hx] at hs
  exact (finite x).subset hs

/-- A vertex below an edge witnesses failure of T₁. -/
theorem not_t1 : ¬ T1Space Space := by
  intro h
  let e : Edge := ⟨((0, 0), (4, 0)), by decide, by simp⟩
  have ho := op.mp (isClosed_singleton (x := edge e)).isOpen_compl
  exact ho.2 (vertex (0, 0)) (edge e) (by simp [e, down]) (by simp) rfl

private theorem monotone (f : C(Space, Space)) {x y : Space} (h : x ∈ down y) :
    f x ∈ down (f y) := by
  by_contra hn
  have ho := op.mp ((closed (f y)).isOpen_compl.preimage f.continuous)
  exact ho.2 x y h hn (self _)

private theorem small_or_all (f : C(Space, Space)) (z : Space) :
    (f ⁻¹' down z).Finite ∨ ∀ x, f x ∈ down z := by
  by_cases h : ∀ x, f x ∈ down z
  · exact Or.inr h
  push Not at h
  obtain ⟨x, hx⟩ := h
  have ho := op.mp ((closed z).isOpen_compl.preimage f.continuous)
  simpa using Or.inl (b := ∀ x, f x ∈ down z) (ho.1 ⟨x, hx⟩)

/-- If some fibre is infinite the map is constant off a finite set. -/
theorem almost_constant (f : C(Space, Space)) (z : Space)
    (h : (f ⁻¹' {z}).Infinite) : {x | f x ≠ z}.Finite := by
  have hall := (small_or_all f z).resolve_left fun hf ↦
    h (hf.subset (preimage_mono (singleton_subset_iff.mpr (self z))))
  have hf : (f ⁻¹' (down z \ {z})).Finite := by
    apply (finite z).sdiff.preimage'
    intro y hy
    have hn : z ∉ down y := by
      have hm := hy.1
      have hd : y ≠ z := hy.2
      cases z <;> cases y <;> simp_all only [down, mem_singleton_iff, mem_insert_iff,
        reduceCtorEq, false_or, not_false_eq_true]
    rcases small_or_all f y with hh | hh
    · exact hh.subset (preimage_mono (singleton_subset_iff.mpr (self y)))
    obtain ⟨x, hx⟩ := h.nonempty
    exact (hn ((show f x = z from hx) ▸ hh x)).elim
  exact hf.subset fun x hx ↦ ⟨hall x, hx⟩

private def Small (f : C(Space, Space)) : Prop := ∀ z, (f ⁻¹' {z}).Finite

private theorem vertex_image (f : C(Space, Space)) (h : Small f) (u : Vertex) :
    ∃ v, f (vertex u) = vertex v := by
  cases e : f (vertex u) with
  | vertex v => exact ⟨_, rfl⟩
  | edge b =>
    obtain ⟨j, hj⟩ := outgoing u.1
    let E (n : ℕ) : Edge := ⟨(u, (j, n + u.2 + 1)), hj, by split_ifs <;> simp <;> omega⟩
    have hi : Function.Injective (fun n ↦ edge (E n)) := by
      intro m n he
      have := congrArg (fun e : Edge ↦ e.val.2.2) (edge.inj he)
      change m + u.2 + 1 = n + u.2 + 1 at this
      omega
    exfalso
    apply infinite_range_of_injective hi
    apply (h (edge b)).subset
    rintro _ ⟨n, rfl⟩
    have hm := monotone f (x := vertex u) (y := edge (E n)) (by simp [down, E])
    rw [e] at hm
    change f (edge (E n)) = edge b
    generalize f (edge (E n)) = y at *
    cases y <;> simp only [down, mem_insert_iff, edge.injEq, reduceCtorEq, mem_singleton_iff,
      or_self, or_false] at hm ⊢
    exact hm.symm

private theorem incidence {u v : Vertex} {y : Space}
    (hu : vertex u ∈ down y) (hv : vertex v ∈ down y) :
    u = v ∨ Arrow u v ∨ Arrow v u := by
  cases y with
  | vertex w =>
    simp [down] at hu hv
    exact Or.inl (hu.trans hv.symm)
  | edge e =>
    simp only [down, mem_insert_iff, reduceCtorEq, vertex.injEq, mem_singleton_iff,
      false_or] at hu hv
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl e.property)
    · exact Or.inr (Or.inr e.property)
    exact Or.inl rfl

private theorem vertex_arrow (f : C(Space, Space)) (g : Vertex → Vertex)
    (hg : ∀ u, f (vertex u) = vertex (g u)) {u v : Vertex} (h : Arrow u v) :
    g u = g v ∨ Arrow (g u) (g v) ∨ Arrow (g v) (g u) := by
  let e : Edge := ⟨(u, v), h⟩
  exact incidence (y := f (edge e)) (by rw [← hg]; exact monotone f (by simp [down, e]))
    (by rw [← hg]; exact monotone f (by simp [down, e]))

private theorem recurring (f : C(Space, Space)) (h : Small f) (g : Vertex → Vertex)
    (hg : ∀ u, f (vertex u) = vertex (g u)) (i : Kind) :
    ∃ j, ∀ m, ∃ n, m < n ∧ (g (i, n)).1 = j ∧ m < (g (i, n)).2 := by
  obtain ⟨j, hj⟩ := Finite.exists_infinite_fiber (fun n ↦ (g (i, n)).1)
  refine ⟨j, fun m ↦ ?_⟩
  let B := (fun k ↦ vertex (j, k)) '' Iic m
  have hf : (f ⁻¹' B).Finite := ((finite_Iic m).image _).preimage' (fun z _ ↦ h z)
  have hi : Function.Injective (fun n ↦ vertex (i, n)) := by simp [Function.Injective]
  have hn := ((finite_Iic m).union (hf.preimage hi.injOn))
  have hne : {n | (g (i, n)).1 = j}.Infinite := infinite_coe_iff.mp hj
  obtain ⟨n, he, hm⟩ := not_subset.mp (fun hs ↦ hne (hn.subset hs))
  change (g (i, n)).1 = j at he
  refine ⟨n, lt_of_not_ge (fun hl ↦ hm (.inl hl)), he, lt_of_not_ge fun hl ↦ hm (.inr ?_)⟩
  exact ⟨(g (i, n)).2, hl, by rw [hg, ← he]⟩

private theorem preserves (f : C(Space, Space)) (h : Small f) (g : Vertex → Vertex)
    (hg : ∀ u, f (vertex u) = vertex (g u)) : ∀ i n, (g (i, n)).1 = i := by
  choose r hr using recurring f h g hg
  have step (i j : Kind) (hij : j ∈ row i) (n : ℕ) :
      r j ∈ row (g (i, n)).1 := by
    obtain ⟨m, hm, he, hm'⟩ := hr j (n + (g (i, n)).2 + 1)
    have ha : Arrow (i, n) (j, m) := ⟨hij, by split_ifs <;> simp <;> omega⟩
    rcases vertex_arrow f g hg ha with eq | hv | hv
    · rw [eq] at hm'
      omega
    · exact he ▸ hv.1
    have := hv.2
    split_ifs at this <;> omega
  have fix := rigid r (by
    intro i j hij
    obtain ⟨n, _, he, _⟩ := hr i 0
    rw [← he]
    exact step i j hij n)
  intro i n
  exact (antichain _ _ fun j hj ↦ by rw [← fix j]; exact step i j hj n).symm

private theorem shifted (f : C(Space, Space)) (h : Small f) :
    ∃ G : Kind → ℕ, ∀ i n, f (vertex (i, n)) =
      vertex (i, if n = 0 then G i else G 0 + n) := by
  choose g hg using vertex_image f h
  let a (i : Kind) (n : ℕ) := (g (i, n)).2
  have eq (i : Kind) (n : ℕ) : g (i, n) = (i, a i n) :=
    Prod.ext (preserves f h g hg i n) rfl
  have step (i j : Kind) (n m : ℕ) (ha : Arrow (i, n) (j, m)) :
      Arrow (i, a i n) (j, a j m) := by
    have hh := vertex_arrow f g hg ha
    rw [eq, eq] at hh
    rcases hh with he | hy | hy
    · have hie : i = j := congrArg Prod.fst he
      subst j
      exact (antisym i i ha.1 ha.1).elim
    · exact hy
    exact (antisym i j ha.1 hy.1).elim
  have shift (i : Kind) (n : ℕ) : a i (n + 1) = a 0 n + 1 := by
    have h₀ := (step 0 5 n (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₁ := (step 5 3 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₂ := (step 3 2 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₃ := (step 2 0 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₄ := (step 0 4 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₅ := (step 4 1 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₆ := (step 1 0 (n + 1) n ⟨by simp only; decide, by simp⟩).2
    simp at h₀ h₁ h₂ h₃ h₄ h₅ h₆
    fin_cases i <;> norm_num <;> omega
  have hz (n : ℕ) : a 0 n = a 0 0 + n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [shift, ih, add_assoc]
  refine ⟨fun i ↦ a i 0, fun i n ↦ ?_⟩
  rw [hg, eq]
  cases n with
  | zero => simp
  | succ n => rw [shift, hz n, add_assoc]; simp

private theorem only_edge (u v : Vertex) (h : v.1 ∈ row u.1) (z : Space)
    (hu : vertex u ∈ down z) (hv : vertex v ∈ down z) :
    ∃ e : Edge, z = edge e ∧ e.val = (u, v) := by
  have hn : u ≠ v := by
    rintro rfl
    exact antisym _ _ h h
  cases z with
  | vertex w =>
    simp [down] at hu hv
    exact (hn (hu.trans hv.symm)).elim
  | edge e =>
    simp only [down, mem_insert_iff, reduceCtorEq, vertex.injEq, mem_singleton_iff,
      false_or] at hu hv
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact (hn rfl).elim
    · exact ⟨e, rfl, rfl⟩
    · exact (antisym _ _ h e.property.1).elim
    exact (hn rfl).elim

private def imageOf (G : Kind → ℕ) (v : Vertex) : Vertex :=
  (v.1, if v.2 = 0 then G v.1 else G 0 + v.2)

private theorem on_edge (f : C(Space, Space)) (G : Kind → ℕ)
    (h : ∀ u, f (vertex u) = vertex (imageOf G u)) (e : Edge) :
    ∃ b : Edge, f (edge e) = edge b ∧ b.val = (imageOf G e.val.1, imageOf G e.val.2) := by
  apply only_edge (imageOf G e.val.1) (imageOf G e.val.2) e.property.1
  · rw [← h]
    exact monotone _ (by simp [down])
  rw [← h]
  exact monotone _ (by simp [down])

/-- An infinite-image self-map preserves types, shifts each positive index
by the same amount, and sends edges to the corresponding edges. -/
theorem infinite_image (f : C(Space, Space)) (h : (range f).Infinite) :
    ∃ g : Vertex → Vertex, (∀ u, f (vertex u) = vertex (g u)) ∧
      (∀ i, (g (i, 0)).1 = i) ∧ (∀ i n, g (i, n + 1) = (i, (g (0, 0)).2 + (n + 1))) ∧
      ∀ e : Edge, ∃ b : Edge, f (edge e) = edge b ∧ b.val = (g e.val.1, g e.val.2) := by
  have hs : Small f := by
    intro z
    have hf := (small_or_all f z).resolve_right fun hh ↦ h ((finite z).subset
      (range_subset_iff.mpr hh))
    exact hf.subset (preimage_mono (singleton_subset_iff.mpr (self z)))
  obtain ⟨G, hG⟩ := shifted f hs
  have he : ∀ u, f (vertex u) = vertex (imageOf G u) := fun u ↦ hG u.1 u.2
  exact ⟨_, he, fun _ ↦ rfl, fun _ _ ↦ by simp [imageOf], on_edge f G he⟩

private abbrev Code := (Kind → ℕ) ⊕ (Space × Finset (Space × Space))

private def Fits (f : C(Space, Space)) : Code → Prop
  | .inl G => ∀ u, f (vertex u) = vertex (imageOf G u)
  | .inr (z, S) => ∀ x y, (x, y) ∈ S ↔ f x = y ∧ y ≠ z

private theorem unique (c : Code) (f g : C(Space, Space)) (hf : Fits f c) (hg : Fits g c) :
    f = g := by
  ext x
  rcases c with G | ⟨z, S⟩
  · cases x with
    | vertex v => exact (hf v).trans (hg v).symm
    | edge e =>
      obtain ⟨a, ha, ea⟩ := on_edge f G hf e
      obtain ⟨b, hb, eb⟩ := on_edge g G hg e
      rw [ha, hb, show a = b from Subtype.ext (ea.trans eb.symm)]
  by_cases h : f x = z
  · by_contra he
    exact he ((hf _ _).mp ((hg _ _).mpr ⟨rfl, fun e ↦ he (h.trans e.symm)⟩)).1
  exact ((hg _ _).mp ((hf _ _).mpr ⟨rfl, h⟩)).1.symm

private theorem code (f : C(Space, Space)) : ∃ c, Fits f c := by
  classical
  by_cases h : Small f
  · obtain ⟨G, hG⟩ := shifted f h
    exact ⟨.inl G, fun u ↦ hG u.1 u.2⟩
  unfold Small at h
  push Not at h
  obtain ⟨z, hz⟩ := h
  let hf := (almost_constant f z hz).image (fun x ↦ (x, f x))
  refine ⟨.inr (z, hf.toFinset), fun x y ↦ ?_⟩
  rw [Finite.mem_toFinset]
  constructor
  · rintro ⟨a, ha, e⟩
    cases e
    exact ⟨rfl, ha⟩
  rintro ⟨rfl, hn⟩
  exact ⟨x, hn, rfl⟩

/-- The exceptional finite graphs and the six initial indices each give countably many codes. -/
theorem countableMaps : CountableEndomorphisms Space := by
  choose c hc using code
  refine ⟨Function.Injective.countable (f := c) fun f g he ↦ unique _ f g (hc f) ?_⟩
  rw [he]
  exact hc g

end TopologyByExample.IncidenceCycles
