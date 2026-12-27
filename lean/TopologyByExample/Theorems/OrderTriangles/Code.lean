/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.NodupEquivFin
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Theorems.PresentationAsphericity.Examples
public import TopologyByExample.Theorems.OrderTriangles.Realization

/-!
# The exact edge presentation of a finite order

The list of encoded words admits a bijective indexing by exactly the
strict triangles and the non-root vertices. This gives a homotopy
equivalence with the ordinary complex of that numerical presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EdgeGraph.Realization

/-! ## The exact indexing of the edge relators

Index the concrete relation list by the distinct triangle and non-root
vertex labels that produced it. The indexing matches multiplicities,
including when evaluation could identify words.
-/

section

open Function

open FinitePoset FinitePoset.Pi1Cert FinitePoset.EdgePath GroupCert

namespace Indexing

theorem enumerate {A B C : Type*} (l : List B) (f : A → B) (g : B → C)
    (hd : l.Nodup) (hi : Injective f) (hm : ∀ b, b ∈ l ↔ b ∈ Set.range f)
    {L : List C} (he : l.map g = L) :
    ∃ e : A ≃ Fin L.length, ∀ a, L.get (e a) = g (f a) := by
  classical
  subst L
  let u : A → {b // b ∈ l} := fun a ↦ ⟨f a, (hm _).mpr ⟨a, rfl⟩⟩
  have hu : Bijective u := by
    refine ⟨fun x y h ↦ hi (congrArg Subtype.val h), ?_⟩
    rintro ⟨b, hb⟩
    obtain ⟨a, rfl⟩ := (hm b).mp hb
    exact ⟨a, rfl⟩
  let d := List.Nodup.getEquiv l hd
  let e := (Equiv.ofBijective u hu).trans d.symm
  refine ⟨e.trans (finCongr (List.length_map (f := g)).symm), ?_⟩
  intro a
  have hh : l.get (e a) = f a := congrArg Subtype.val (d.apply_symm_apply (u a))
  simpa [List.get_eq_getElem] using congrArg g hh

/-- The labels are either triples or vertices. -/
abbrev Label := ((ℕ × ℕ) × ℕ) ⊕ ℕ

variable (c : Code) (t : TreeData)

/-- Upper vertices above the second endpoint of a fixed edge. -/
def above (e : ℕ × ℕ) := ((List.range c.n).filter fun z ↦ ltb c e.2 z).map (e, ·)

/-- Distinct labels for all words, before evaluation. -/
def labels : List Label :=
  ((edgeList c).flatMap (above c)).map Sum.inl ++
    ((List.range c.n).filter fun v ↦ decide (v ≠ t.root)).map Sum.inr

/-- The concrete word attached to a label. -/
def word : Label → List ℕ :=
  Sum.elim (fun i ↦ triangleWord c i.1.1 i.1.2 i.2) (treeWord c t)

theorem words : (labels c t).map (word c t) = (edgePres c t).rels := by
  simp only [labels, edgePres, triangleWords, treeWords, List.map_append, List.map_map,
    List.map_flatMap, above, comp_def, word, Sum.elim_inl, Sum.elim_inr]

theorem nodup : (labels c t).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.map Sum.inl_injective ?_,
    (List.nodup_range.filter _).map Sum.inr_injective, ?_⟩
  · apply List.nodup_flatMap.mpr
    refine ⟨fun e _ ↦ (List.nodup_range.filter _).map (fun i j h ↦ (Prod.mk.inj h).2), ?_⟩
    refine nodup_edgeList.pairwise_of_forall_ne fun e _ e' _ hne ↦ ?_
    simp only [Function.onFun, above, List.disjoint_left, List.mem_map]
    rintro _ ⟨i, _, rfl⟩ ⟨j, _, h⟩
    exact hne (Prod.mk.inj h).1.symm
  simp only [List.mem_map]
  rintro _ ⟨_, _, rfl⟩ _ ⟨_, _, rfl⟩ h
  cases h

theorem mem_triangle (a b z : ℕ) :
    Sum.inl ((a, b), z) ∈ labels c t ↔ ltb c a b = true ∧ ltb c b z = true := by
  simp only [labels, List.mem_append, List.mem_map, List.mem_flatMap, above, List.mem_filter,
    List.mem_range, Sum.inl.injEq, Sum.inr_ne_inl]
  constructor
  · rintro (⟨_, ⟨e, he, i, hi, rfl⟩, h⟩ | ⟨_, _, h⟩)
    · obtain ⟨rfl, rfl⟩ := h
      exact ⟨mem_edgeList.mp he, hi.2⟩
    exact h.elim
  rintro ⟨ha, hb⟩
  exact .inl ⟨_, ⟨(a, b), mem_edgeList.mpr ha, z, ⟨(lt_of_ltb hb).2, hb⟩, rfl⟩, rfl⟩

theorem mem_vertex (v : ℕ) :
    Sum.inr v ∈ labels c t ↔ v < c.n ∧ v ≠ t.root := by
  simp [labels]

variable {c t} (h : t.check c = true)

/-- The source indexing of the abstract edge presentation. -/
abbrev Labels := Triangle c.Space ⊕ {v : c.Space // v ≠ TreeData.rootPoint h}

/-- Attach numerical labels to the points of an abstract index. -/
def encode : Labels h → Label
  | .inl s => .inl ((s.val.1.val, s.val.2.1.val), s.val.2.2.val)
  | .inr v => .inr v.val.val

theorem encode_injective : Injective (encode h) := by
  rintro (s | v) (s' | v') e
  · obtain ⟨ha, hb⟩ := Prod.mk.inj (Sum.inl.inj e)
    obtain ⟨ha, hc⟩ := Prod.mk.inj ha
    exact congrArg Sum.inl (Subtype.ext (Prod.ext (Code.Space.ext ha)
      (Prod.ext (Code.Space.ext hc) (Code.Space.ext hb))))
  · cases e
  · cases e
  exact congrArg Sum.inr (Subtype.ext (Code.Space.ext (Sum.inr.inj e)))

theorem mem_iff (b : Label) : b ∈ labels c t ↔ b ∈ Set.range (encode h) := by
  constructor
  · rcases b with ⟨⟨x, y⟩, z⟩ | i
    · rw [mem_triangle]
      rintro ⟨hxy, hyz⟩
      let a : c.Space := ⟨x, (lt_of_ltb hxy).1.trans (lt_of_ltb hxy).2⟩
      let b : c.Space := ⟨y, (lt_of_ltb hxy).2⟩
      let d : c.Space := ⟨z, (lt_of_ltb hyz).2⟩
      exact ⟨.inl ⟨(a, b, d), lt_iff_ltb.mpr hxy, lt_iff_ltb.mpr hyz⟩, rfl⟩
    rw [mem_vertex]
    rintro ⟨hi, hn⟩
    exact ⟨.inr ⟨⟨i, hi⟩, fun e ↦ hn (congrArg Code.Space.val e)⟩, rfl⟩
  rintro ⟨s | v, rfl⟩
  · exact (mem_triangle c t _ _ _).mpr
      ⟨lt_iff_ltb.mp s.property.1, lt_iff_ltb.mp s.property.2⟩
  exact (mem_vertex c t _).mpr ⟨v.val.lt, fun e ↦ v.property (Code.Space.ext e)⟩

theorem word_eval (i : Labels h) :
    evalWord (edgePres c t).gens (word c t (encode h i)) =
      FreeGroup.freeGroupCongr edgeEquiv ((TreeData.tree h).relator i) := by
  rcases i with ⟨⟨a, b, z⟩, hab, hbz⟩ | ⟨v, hv⟩
  · have h₁ := lt_iff_ltb.mp hab
    have h₂ := lt_iff_ltb.mp hbz
    simp only [word, encode, Sum.elim_inl, triangleWord, RootedTree.relator, triangleRelator,
      map_mul, map_inv, freeGroupCongr_of]
    exact evalWord_triple (gidx_lt h₁) (gidx_lt h₂) (gidx_lt (ltb_trans h₁ h₂))
  exact treeWord_eq t h v hv

/-- Every indexed abstract relation is decoded by exactly its
corresponding entry in the numerical presentation list. -/
theorem bijection :
    ∃ e : Labels h ≃ Fin (edgePres c t).rels.length,
      ∀ i, evalWord (edgePres c t).gens ((edgePres c t).rels.get (e i)) =
        FreeGroup.freeGroupCongr edgeEquiv ((TreeData.tree h).relator i) := by
  obtain ⟨e, he⟩ := enumerate (labels c t) (encode h) (word c t)
    (nodup c t) (encode_injective h) (mem_iff h) (words c t)
  exact ⟨e, fun i ↦ (congrArg _ (he i)).trans (word_eval h i)⟩

end Indexing

end

/-! ## The edge presentation of a coded finite space

Use the explicit bijection on generator and relation labels to identify
the order realization with the presentation complex of the numerical
edge presentation up to homotopy.
-/

section

open Function

open FinitePoset FinitePoset.Pi1Cert FinitePoset.EdgePath GroupCert
open PresentationMoves PresentationHomology
open scoped ContinuousMap

variable {c : Code} {t : TreeData} (h : t.check c = true)

/-- The ordinary complex of a numerical presentation, retaining the
given relation list. -/
abbrev complex (P : Pres) := PresentationMoves.Complex (PresentationHomology.Examples.rel P)

/-- Renumber the generators and relators without changing the
homotopy type. -/
theorem numeric :
    Nonempty (PresentationMoves.Complex (TreeData.tree h).relator ≃ₕ complex (edgePres c t)) := by
  obtain ⟨u, hu⟩ := Indexing.bijection h
  apply nielsen_conj (FreeGroup.freeGroupCongr edgeEquiv) _ _ u
  intro i
  refine ⟨1, false, ?_⟩
  simp only [Bool.false_eq_true, ↓reduceIte, inv_one, mul_one]
  exact (hu i).symm.trans (one_mul _).symm

include h in
/-- The exact geometric comparison with the presentation used for
checking the fundamental group of a finite order. -/
theorem edge_presentation (hh : HeightTwo c.Space) :
    Nonempty (McCord.Realization c.Space ≃ₕ complex (edgePres c t)) := by
  obtain ⟨g⟩ := presentation (TreeData.tree h) hh
  obtain ⟨e⟩ := numeric h
  exact ⟨g.trans e⟩

include h in
theorem edge_aspherical (hh : HeightTwo c.Space) :
    AsphericalSpace c.Space ↔ AsphericalSpace (complex (edgePres c t)) :=
  aspherical_iff (Classical.choice (edge_presentation h hh))

include h in
/-- Asphericity of the finite space can be tested on any presentation
whose complex is homotopy equivalent to that of the edge presentation. -/
theorem edge_transfer (hh : HeightTwo c.Space) (P : Pres)
    (e : Nonempty (complex (edgePres c t) ≃ₕ complex P)) :
    AsphericalSpace c.Space ↔ AsphericalSpace (complex P) :=
  (edge_aspherical h hh).trans
    (CWComplexes.asphericalSpace_iff_of_homotopyEquiv (Classical.choice e))

end

end TopologyByExample.EdgeGraph.Realization
