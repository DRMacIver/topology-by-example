/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.FrechetSequentialSets
public import Mathlib.Logic.Equiv.List
import Mathlib.Order.Filter.Ultrafilter.Basic
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Convergence along stars and paths

Identify each edge of the tree of finite words with its far endpoint.
At the added point, the empty word, require every outgoing star and
every chain to converge. This prescribes *all* converging sets up to
taking subsets and finite unions. An ultrafilter concentrating away
from every generator singles out a chain of cones. Diagonal selection
off this chain gives an infinite set meeting each generator only finitely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.TransversalStars

/-- The empty word and the edges, with the most recent letter first. -/
def Point := List ℕ

instance : Countable Point := inferInstanceAs (Countable (List ℕ))

/-- The point to which the stars and paths converge. -/
def root : Point := []

/-- The outgoing edges at a vertex. -/
def star (v : Point) : Set Point := range fun k : ℕ ↦ k :: v

/-- Each vertex has infinitely many distinct successors. -/
theorem infinite_star (v : Point) : (star v).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (List.cons.inj h).1

instance : Infinite Point := (infinite_star root).to_type

/-- The set lies along one path. -/
def Chain (S : Set Point) : Prop :=
  ∀ a b : Point, a ∈ S → b ∈ S → a <:+ b ∨ b <:+ a

/-- The words have a common parent, counting the root as its own parent. -/
def SameTail (S : Set Point) : Prop :=
  ∀ a b : Point, a ∈ S → b ∈ S → List.tail a = List.tail b

/-- A subset of a path or a star, allowing the root at the first level. -/
def Generator (S : Set Point) : Prop := Chain S ∨ SameTail S

/-- Containment in a finite union of members of a prescribed family. -/
def FinitelyCovered (P : Set Point → Prop) (A : Set Point) : Prop :=
  ∃ F : Set (Set Point), F.Finite ∧ (∀ G ∈ F, P G) ∧ A ⊆ ⋃₀ F

/-- The convergent sets prescribed by the construction, closed under finite unions. -/
def Covered (A : Set Point) : Prop := FinitelyCovered Generator A

/-- Stars are themselves generators. -/
theorem generator_star (v : Point) : Generator (star v) := by
  right
  rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
  rfl

/-- Only at the root is there an openness condition. -/
instance : TopologicalSpace Point where
  IsOpen U := root ∈ U → ∀ S, Generator S → (S \ U).Finite
  isOpen_univ := fun _ S _ ↦ by rw [sdiff_univ]; exact finite_empty
  isOpen_inter U V hu hv := by
    intro hr S hS
    rw [sdiff_inter]
    exact (hu hr.1 S hS).union (hv hr.2 S hS)
  isOpen_sUnion T ht := by
    rintro ⟨U, hu, hr⟩ S hS
    exact (ht U hu hr S hS).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

/-- Every edge is isolated. -/
theorem isolated (x : Point) (hx : x ≠ root) : IsOpen ({x} : Set Point) :=
  fun h ↦ (hx (Eq.symm h)).elim

instance : T2Space Point := by
  have co (x : Point) : IsOpen ({x}ᶜ : Set Point) :=
    fun _ _ _ ↦ (finite_singleton x).subset fun _ hy ↦ not_not.mp hy.2
  constructor
  intro x y h
  by_cases hx : x = root
  · exact ⟨{y}ᶜ, {y}, co y, isolated y (fun he ↦ h (hx.trans he.symm)),
      h, rfl, disjoint_compl_left⟩
  exact ⟨{x}, {x}ᶜ, isolated x hx, co x, rfl, h.symm, disjoint_compl_right⟩

/-- If a set accumulates at the root, some generator meets it infinitely. -/
instance : FrechetUrysohnSpace Point :=
  frechet_of_converging_sets root Generator fun _ ↦ Iff.rfl

variable {A B : Set Point}

/-- Each individual generator converges. -/
theorem Generator.converges (h : Generator A) : Converges root A := by
  intro U hu
  obtain ⟨V, hv, ho, hr⟩ := mem_nhds_iff.mp hu
  exact (ho hr A h).subset (sdiff_subset_sdiff_right hv)

/-- A set missing the root accumulates there precisely when it meets
some chain or some star infinitely often. -/
theorem root_mem_closure_iff (ha : root ∉ A) :
    root ∈ closure A ↔ ∃ G, Generator G ∧ (G ∩ A).Infinite := by
  constructor
  · intro hx
    by_contra! hf
    have ho : IsOpen Aᶜ := by
      intro _ G hG
      rw [sdiff_eq, compl_compl]
      exact hf G hG
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ ho ha
    exact hy hy'
  rintro ⟨G, hg, hi⟩
  by_contra hn
  exact hi ((hg.converges _ (isClosed_closure.isOpen_compl.mem_nhds hn)).subset
    fun _ hx ↦ ⟨hx.1, fun h ↦ h (subset_closure hx.2)⟩)

/-- The first level already prevents isolation of the root. -/
theorem not_isOpen_root : ¬IsOpen ({root} : Set Point) := by
  intro ho
  exact infinite_star root ((ho rfl _ (generator_star root)).of_sdiff (finite_singleton _))

instance : AlmostDiscreteSpace Point := ⟨root, not_isOpen_root, isolated⟩

/-- A finite union of generators still converges, as does any subset. -/
theorem Covered.converges (h : Covered A) : Converges root A := by
  obtain ⟨F, hf, hg, hs⟩ := h
  intro U hu
  refine (hf.biUnion (t := fun G ↦ G \ U) fun G hG ↦ (hg G hG).converges _ hu).subset ?_
  intro x hx
  obtain ⟨G, hG, hm⟩ := hs hx.1
  exact mem_iUnion₂.mpr ⟨G, hG, hm, hx.2⟩

variable {P : Set Point → Prop}

/-- The empty family covers the empty set. -/
theorem finitelyCovered_empty (P : Set Point → Prop) : FinitelyCovered P ∅ :=
  ⟨∅, finite_empty, fun _ he ↦ he.elim, empty_subset _⟩

/-- Each member of the family is its own cover. -/
theorem finitelyCovered_self (h : P A) : FinitelyCovered P A :=
  ⟨{A}, finite_singleton _, forall_mem_singleton.mpr h, subset_sUnion_of_mem rfl⟩

/-- A cover restricts to a subset. -/
theorem FinitelyCovered.mono (hb : FinitelyCovered P B) (hs : A ⊆ B) :
    FinitelyCovered P A := by
  obtain ⟨F, hf, hg, ht⟩ := hb
  exact ⟨F, hf, hg, hs.trans ht⟩

/-- Combine the two finite covers. -/
theorem FinitelyCovered.union (ha : FinitelyCovered P A) (hb : FinitelyCovered P B) :
    FinitelyCovered P (A ∪ B) := by
  obtain ⟨F, hf, hg, hs⟩ := ha
  obtain ⟨E, he, hk, ht⟩ := hb
  refine ⟨F ∪ E, hf.union he, fun G hG ↦ hG.elim (hg G) (hk G), ?_⟩
  rw [sUnion_union]
  exact union_subset_union hs ht

private theorem concentrated (h : ¬Covered A) :
    ∃ u : Ultrafilter Point, A ∈ u ∧ ∀ G, Generator G → Gᶜ ∈ u := by
  have trivialCover : Covered ∅ := finitelyCovered_empty _
  let L : Filter Point := {
    sets := {U | FinitelyCovered Generator (A \ U)}
    univ_sets := by rw [mem_ofPred_eq, sdiff_univ]; exact trivialCover
    sets_of_superset := fun hu hs ↦ FinitelyCovered.mono hu (sdiff_subset_sdiff_right hs)
    inter_sets := by
      intro U V hu hv
      rw [mem_ofPred_eq, sdiff_inter]
      exact FinitelyCovered.union hu hv }
  have : NeBot L := by
    refine ⟨fun hb ↦ h ?_⟩
    have he : ∅ ∈ L := hb.symm ▸ mem_bot
    change Covered (A \ ∅) at he
    rwa [sdiff_empty] at he
  refine ⟨Ultrafilter.of L, Ultrafilter.of_le L ?_, fun G hg ↦ Ultrafilter.of_le L ?_⟩
  · change Covered (A \ A)
    rwa [sdiff_self]
  change Covered (A \ Gᶜ)
  exact (finitelyCovered_self hg).mono fun _ hx ↦ not_not.mp hx.2

private def cone (v : Point) : Set Point := {x | v <:+ x}

private theorem finite_suffixes (v : Point) : {x : Point | x <:+ v}.Finite := by
  refine ((finite_Iic (List.length v)).image fun n ↦ List.drop n v).subset ?_
  intro x hx
  exact ⟨_, Nat.sub_le _ _, (List.suffix_iff_eq_drop.mp hx).symm⟩

/-- A set without a finite cover contains an infinite set almost disjoint
from every generator and missing the root. -/
theorem escape (h : ¬Covered A) :
    ∃ T ⊆ A, T.Infinite ∧ root ∉ T ∧ ∀ G, Generator G → (G ∩ T).Finite := by
  obtain ⟨u, hu, ha⟩ := concentrated h
  let C := {v | cone v ∈ u}
  have hc : Chain C := by
    intro v w hv hw
    obtain ⟨x, hx, hx'⟩ := Filter.nonempty_of_mem
      (inter_mem (show cone v ∈ (u : Filter Point) from hv) hw)
    exact List.suffix_or_suffix_of_suffix hx hx'
  have hr : root ∈ C :=
    mem_of_superset (univ_mem : univ ∈ (u : Filter Point)) fun _ _ ↦ List.nil_suffix
  let test (v : Point) := {x : Point | List.tail x ≠ v ∧ (v ∉ C → x ∉ cone v)}
  have test_mem (v : Point) : test v ∈ (u : Filter Point) := by
    have hf : {x : Point | List.tail x = v}ᶜ ∈ (u : Filter Point) :=
      ha _ (.inr fun _ _ hx hy ↦ Eq.trans hx (Eq.symm hy))
    by_cases hv : v ∈ C
    · exact mem_of_superset hf fun _ hx ↦ ⟨hx, fun hn ↦ (hn hv).elim⟩
    have ht : (cone v)ᶜ ∈ (u : Filter Point) := Ultrafilter.compl_mem_iff_notMem.mpr hv
    exact mem_of_superset (inter_mem hf ht) fun _ hx ↦ ⟨hx.1, fun _ ↦ hx.2⟩
  obtain ⟨e, he⟩ := Countable.exists_injective_nat Point
  have pick (n : ℕ) : ∃ x ∈ A, x ∉ C ∧ n < e (List.tail x) ∧
      ∀ v, e v ≤ n → v ∉ C → x ∉ cone v := by
    have tests := (biInter_mem ((finite_Iic n).preimage he.injOn)).mpr fun v _ ↦ test_mem v
    obtain ⟨x, hx, hC, ht⟩ := Filter.nonempty_of_mem
      (inter_mem hu (inter_mem (ha _ (.inl hc)) tests))
    exact ⟨x, hx, hC, lt_of_not_ge fun hle ↦ (mem_iInter₂.mp ht _ hle).1 rfl,
      fun v hv ↦ (mem_iInter₂.mp ht v hv).2⟩
  choose f hf ho htail hcone using pick
  refine ⟨range f, range_subset_iff.mpr hf, ?_, ?_, fun G hg ↦ ?_⟩
  · intro hfin
    obtain ⟨n, hn⟩ := (hfin.image fun x ↦ e (List.tail x)).bddAbove
    exact (htail n).not_ge (hn (mem_image_of_mem _ (mem_range_self n)))
  · rintro ⟨n, hn⟩
    exact ho n (hn.symm ▸ hr)
  rcases hg with hchain | hsame
  · by_cases hs : G ⊆ C
    · refine finite_empty.subset ?_
      rintro _ ⟨hG, n, rfl⟩
      exact (ho n (hs hG)).elim
    obtain ⟨v, hv, hn⟩ := not_subset.mp hs
    refine (((finite_Iio (e v)).image f).union (finite_suffixes v)).subset ?_
    rintro _ ⟨hG, n, rfl⟩
    rcases lt_or_ge n (e v) with hl | hl
    · exact .inl (mem_image_of_mem f hl)
    exact .inr ((hchain _ _ hG hv).resolve_right (hcone n v hl hn))
  rcases G.eq_empty_or_nonempty with rfl | ⟨v, hv⟩
  · exact finite_empty.subset inter_subset_left
  refine ((finite_Iio (e (List.tail v))).image f).subset ?_
  rintro _ ⟨hG, n, rfl⟩
  exact mem_image_of_mem f (show n < e (List.tail v) by
    rw [← hsame _ _ hG hv]
    exact htail n)

/-- The full convergence ideal consists of the subsets of finite unions of
stars and chains. -/
theorem converges_iff (A : Set Point) : Converges root A ↔ Covered A := by
  refine ⟨fun hc ↦ ?_, Covered.converges⟩
  by_contra hn
  obtain ⟨T, hs, hi, hr, ht⟩ := escape hn
  have ho : IsOpen Tᶜ := by
    intro _ G hG
    rw [sdiff_eq, compl_compl]
    exact ht G hG
  exact hi ((hc _ (ho.mem_nhds hr)).subset fun _ hx ↦ ⟨hs hx, fun h ↦ h hx⟩)

end TopologyByExample.Alpha.TransversalStars
