/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import all TopologyByExample.OpenProblems.Resolved.CpTagTest
import Mathlib.Data.List.Infix
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic.Choose

/-!
# A σ-compact tree with no ψ-separable dense subspace

Use all finite words over an uncountable alphabet. A node is identified
with its set of ancestors, including itself. Every neighbourhood of the
node contains all but finitely many of its immediate subtrees. This gives
compact truncations and also prevents any countable family of neighbourhoods
from isolating a node even within a dense subspace.

This file was written by Codex (OpenAI’s GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.PsiTree

/-- A node of the tree. Only the cardinality of the alphabet matters. -/
@[ext] structure X where
  /-- The finite path from the root. -/
  path : List ℝ

/-- Empty path. -/
def root : X := ⟨[]⟩

/-- Depth of a node. -/
def depth (t : X) := t.path.length

/-- The immediate successor obtained by adding one letter. -/
def child (t : X) (a : ℝ) : X := ⟨t.path ++ [a]⟩

/-- The subtree above a node, including the node itself. -/
def cone (t : X) : Set X := {x | t.path <+: x.path}

/-- Every node belongs to its own cone. -/
theorem self (t : X) : t ∈ cone t := List.prefix_refl _

/-- The root is below every node. -/
theorem above (x : X) : x ∈ cone root := List.nil_prefix

/-- A child is one level deeper. -/
theorem child_depth (t : X) (a : ℝ) : depth (child t a) = depth t + 1 := by
  simp [depth, child]

/-- Every descendant of a child is a descendant of the parent. -/
theorem below (t : X) (a : ℝ) : cone (child t a) ⊆ cone t := by
  intro x hx
  exact (List.prefix_append _ _).trans hx

/-- No parent belongs to one of its immediate subtrees. -/
theorem outside (t : X) (a : ℝ) : t ∉ cone (child t a) := by
  intro h
  have hl : depth (child t a) ≤ depth t := List.IsPrefix.length_le h
  rw [child_depth] at hl
  exact (Nat.lt_succ_self _).not_ge hl

/-- Descendants other than the node lie above a child. -/
theorem next {t x : X} (hx : x ∈ cone t) (hne : x ≠ t) :
    ∃ a, x ∈ cone (child t a) := by
  have h : t.path <+: x.path := hx
  have hl := h.length_le.lt_of_ne fun he ↦ hne (X.ext (h.eq_of_length he).symm)
  exact ⟨_, List.concat_get_prefix h hl⟩

/-- Ancestor indicators give the tree its topology. -/
def ancestors (t u : X) : Bool := by
  classical
  exact if t ∈ cone u then true else false

/-- Use the topology induced by the binary cube of ancestor indicators. -/
instance : TopologicalSpace X := TopologicalSpace.induced ancestors inferInstance

private theorem ancestor_iff (t u : X) : ancestors t u = true ↔ t ∈ cone u := by
  classical
  simp [ancestors]

private theorem embed : IsEmbedding ancestors := by
  refine ⟨⟨rfl⟩, fun s t h ↦ ?_⟩
  have hs : s.path <+: t.path :=
    (ancestor_iff t s).mp (by rw [← h]; exact (ancestor_iff _ _).mpr (self _))
  have ht : t.path <+: s.path :=
    (ancestor_iff s t).mp (by rw [h]; exact (ancestor_iff _ _).mpr (self _))
  exact X.ext (hs.eq_of_length (hs.length_le.antisymm ht.length_le))

instance : T35Space X := embed.t35Space

/-- Cones are clopen in the topology of ancestor indicators. -/
theorem clopen (t : X) : IsClopen (cone t) := by
  have h : cone t = (fun x ↦ ancestors x t) ⁻¹' {true} :=
    Set.ext fun x ↦ (ancestor_iff x t).symm
  rw [h]
  exact (show IsClopen ({true} : Set Bool) from
    ⟨isClosed_singleton, isOpen_discrete _⟩).preimage ((continuous_apply t).comp embed.continuous)

/-- Every open neighbourhood contains all but finitely many entire child cones. -/
theorem large {t : X} {U : Set X} (hu : IsOpen U) (ht : t ∈ U) :
    ∃ S : Set ℝ, S.Finite ∧ ∀ a ∉ S, cone (child t a) ⊆ U := by
  classical
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, v, hv, hw'⟩ := isOpen_pi_iff.mp hw (ancestors t) ht
  let S := ⋃ u ∈ (F : Set X), {a | a ∈ u.path}
  refine ⟨S, F.finite_toSet.biUnion fun u _ ↦ u.path.finite_toSet, ?_⟩
  intro a ha x hx
  apply hw'
  refine mem_pi.mpr fun u hu ↦ ?_
  have hxt : t.path <+: x.path := below t a hx
  have hux : x ∈ cone u ↔ t ∈ cone u := by
    refine ⟨fun h ↦ ?_, fun h ↦ List.IsPrefix.trans h hxt⟩
    by_cases hl : u.path.length ≤ t.path.length
    · exact List.prefix_of_prefix_length_le h hxt hl
    have hp : t.path ++ [a] <+: u.path :=
      List.prefix_of_prefix_length_le hx h (by simpa using lt_of_not_ge hl)
    exact (ha (mem_iUnion₂.mpr ⟨u, hu, hp.sublist.subset (by simp)⟩)).elim
  have he : ancestors x u = ancestors t u := by simp only [ancestors, hux]
  rw [he]
  exact (hv _ hu).2

/-- Truncating at a finite distance from a node gives a compact subtree. -/
theorem truncation (n : ℕ) (t : X) :
    IsCompact {x ∈ cone t | depth x ≤ depth t + n} := by
  classical
  induction n generalizing t with
  | zero =>
    have e : {x ∈ cone t | depth x ≤ depth t + 0} = {t} := by
      ext x
      refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
      · have hs : t.path <+: x.path := h.1
        exact X.ext (hs.eq_of_length (hs.length_le.antisymm h.2)).symm
      · rw [mem_singleton_iff] at h
        exact h.symm ▸ ⟨self t, le_rfl⟩
    rw [e]
    exact isCompact_singleton
  | succ n ih =>
    refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ⟨self t, Nat.le_add_right _ _⟩)
    obtain ⟨S, hs, hS⟩ := large (ho i) hi
    let B (a) := {x ∈ cone (child t a) | depth x ≤ depth (child t a) + n}
    have hb : IsCompact (⋃ a ∈ S, B a) := hs.isCompact_biUnion fun a _ ↦ ih _
    obtain ⟨F, hf⟩ := hb.elim_finite_subcover U ho (by
      refine iUnion₂_subset fun a _ x hx ↦ hc ⟨below t a hx.1, ?_⟩
      have hl := hx.2
      rw [child_depth] at hl
      omega)
    refine ⟨insert i F, fun x hx ↦ ?_⟩
    by_cases h : x ∈ U i
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
    obtain ⟨a, ha⟩ := next hx.1 (fun he ↦ h (he.symm ▸ hi))
    have hm : a ∈ S := by_contra fun hn ↦ h (hS a hn ha)
    have h' : x ∈ B a := by
      refine ⟨ha, ?_⟩
      rw [child_depth]
      have hl := hx.2
      omega
    obtain ⟨j, hj, hu⟩ := mem_iUnion₂.mp (hf (mem_iUnion₂.mpr ⟨a, hm, h'⟩))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hu⟩

instance : SigmaCompactSpace X := by
  refine ⟨⟨fun n ↦ {x ∈ cone root | depth x ≤ depth root + n},
    fun n ↦ truncation n root, iUnion_eq_univ_iff.mpr fun x ↦ ⟨depth x, above x, ?_⟩⟩⟩
  exact Nat.le_add_left _ _

/-- In every dense subspace, every countable intersection of neighbourhoods
of a point contains another point of the subspace. -/
theorem no_psi : ¬IsPsiSeparable X := by
  rintro ⟨D, hd, hp⟩
  obtain ⟨x, hx, -⟩ := hd.exists_mem_open (clopen root).isOpen ⟨root, self _⟩
  let d : D := ⟨x, hx⟩
  obtain ⟨U, ho, he⟩ := (CpTag.point hp d).eq_iInter_nat
  have aux (n) : ∃ S : Set ℝ, S.Finite ∧
      ∀ a ∉ S, ∀ y : D, y.val ∈ cone (child x a) → y ∈ U n := by
    obtain ⟨V, hv, hV⟩ := isOpen_induced_iff.mp (ho n)
    have hm : d ∈ U n := mem_iInter.mp (he ▸ mem_singleton d) n
    rw [← hV] at hm ⊢
    obtain ⟨S, hs, hS⟩ := large hv (show x ∈ V from hm)
    exact ⟨S, hs, fun a ha y hy ↦ hS a ha hy⟩
  choose S hs hS using aux
  have ht := countable_iUnion fun n ↦ (hs n).countable
  obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ n, S n := by
    by_contra! hn
    exact not_countable_univ (ht.mono fun t _ ↦ hn t)
  obtain ⟨y, hy, hy'⟩ := hd.exists_mem_open (clopen (child x a)).isOpen ⟨_, self _⟩
  have h : (⟨y, hy⟩ : D) ∈ ⋂ n, U n :=
    mem_iInter.mpr fun n ↦ hS n a (fun h ↦ ha (mem_iUnion.mpr ⟨n, h⟩)) _ hy'
  rw [← he, mem_singleton_iff] at h
  have heq : y = x := congrArg Subtype.val h
  exact outside x a (heq ▸ hy')

end TopologyByExample.OpenProblems.Resolved.PsiTree
