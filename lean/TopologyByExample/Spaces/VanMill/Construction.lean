/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Data.ZMod.Basic
import Mathlib.MeasureTheory.Function.LpSpace.Complete
import Mathlib.MeasureTheory.Function.LpSpace.Indicator
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.SeparableMeasure
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Spaces.VanMill.Connected

/-!
# `TopologyByExample.Spaces.VanMill.Construction`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.VanMill.Extension
section _Consolidated_001

/-!
# Translations from a small set of values and displacements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- For a countable-to-one map the exceptional fibres form a small set.
The displacement is constant on the dense connected remainder. -/
theorem extend_of_small {G : Type} [AddCommGroup G] [TopologicalSpace G]
    [MetrizableSpace G] [IsTopologicalAddGroup G] (bool : ∀ x : G, x + x = 0)
    (del : ∀ {A : Set G}, #A < 𝔠 → Dense Aᶜ ∧ IsPreconnected Aᶜ)
    (A : Set G) (ha : A.Countable) (f : G → G) (hf : ContinuousOn f Aᶜ)
    (hc : ∀ y, {x | x ∈ Aᶜ ∧ f x = y}.Countable)
    (diag : ∃ S : Set G, #S < 𝔠 ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S) :
    ∃ a : G, ∀ x ∈ Aᶜ, f x = x + a := by
  obtain ⟨S, hs, h⟩ := diag
  let F := fun y : S ↦ {x | x ∈ Aᶜ ∧ f x = y.val}
  let D := A ∪ ⋃ y, F y
  have hd : #D < 𝔠 := by
    apply (mk_union_le _ _).trans_lt
    refine add_lt_of_lt aleph0_le_continuum
      ((le_aleph0_iff_set_countable.mpr ha).trans_lt aleph0_lt_continuum) ?_
    apply (mk_iUnion_le F).trans_lt
    exact mul_lt_of_lt aleph0_le_continuum hs
      ((ciSup_le' fun y : S ↦ le_aleph0_iff_set_countable.mpr (hc y.val)).trans_lt
        aleph0_lt_continuum)
  have sub : Dᶜ ⊆ Aᶜ := compl_subset_compl.mpr subset_union_left
  let g := fun x ↦ f x + x
  have hg : g '' Dᶜ ⊆ S := by
    rintro _ ⟨x, hx, rfl⟩
    exact (h x (sub hx)).resolve_left fun he ↦ hx (Or.inr
      (mem_iUnion.mpr ⟨⟨f x, he⟩, sub hx, rfl⟩))
  obtain ⟨dense, conn⟩ := del hd
  obtain ⟨p, hp⟩ := dense.nonempty
  have eq : EqOn f (fun x ↦ x + g p) Dᶜ := by
    intro x hx
    have he : g x = g p := by
      by_contra hn
      exact hs.not_ge ((large_connected (conn.image g
        ((hf.mono sub).add continuousOn_id)) (mem_image_of_mem g hx)
        (mem_image_of_mem g hp) hn).trans (mk_le_mk_of_subset hg))
    change f x = x + g p
    rw [← he, show g x = f x + x from rfl, add_comm, add_assoc, bool, add_zero]
  exact ⟨g p, fun _ hx ↦ eq.of_subset_closure hf
    (continuous_id.add continuous_const).continuousOn sub (fun x _ ↦ dense x) hx⟩

end TopologyByExample.VanMill

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.VanMill.Diagonal
section _Consolidated_002

/-!
# Diagonal construction of a Boolean subgroup

The recursion of J. van Mill, *A topological group having no homeomorphisms other than
translations* (1983), §3.2, separated from its topological applications. Each step hits
a prescribed large set and deals with a function. For each prescribed function carrying
the final subgroup into itself, a fixed small set contains its value or its displacement
at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Cardinal

namespace TopologyByExample.VanMill

variable {G I : Type} [AddCommGroup G]

private abbrev Stage (G : Type) [AddCommGroup G] := AddSubgroup G × Set G

private def Good (p : Stage G) (m : Cardinal.{0}) : Prop :=
  Disjoint (p.1 : Set G) p.2 ∧ #(p.1 : Set G) ≤ m ∧ #p.2 ≤ m

private def Settles (p : Stage G) (f : G → G) : Prop :=
  p.2.Nonempty ∧ ((∃ x ∈ p.1, f x ∈ p.2) ∨ ∃ S : Set G, #S < 𝔠 ∧ ∀ x : G,
    f x ∈ S ∨ f x + x ∈ S)

private theorem avoid (hG : ∀ x : G, x + x = 0) {p : Stage G} {m : Cardinal.{0}}
    (hm : ℵ₀ ≤ m) (hc : m < 𝔠) (hp : Good p m) (K : Set G) (hK : 𝔠 ≤ #K) :
    ∃ x ∈ K, x ∉ p.1 ∧ ∃ H : AddSubgroup G, p.1 ≤ H ∧ x ∈ H ∧ Good (H, p.2) m ∧
      ∀ y ∈ H, y ∈ p.1 ∨ y + x ∈ p.1 := by
  let bad := Set.range fun z : p.1 × p.2 ↦ z.1.val + z.2.val
  have hb : #bad ≤ m := by
    refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hp.2.1 hp.2.2).trans_eq (mul_eq_self hm)
  have hn : ¬ K ⊆ (p.1 : Set G) ∪ bad := by
    intro h
    exact hc.not_ge (hK.trans ((mk_le_mk_of_subset h).trans ((mk_union_le _ _).trans
      ((add_le_add hp.2.1 hb).trans_eq (add_eq_self hm)))))
  obtain ⟨x, hx, hxb⟩ := Set.not_subset.mp hn
  let H : AddSubgroup G :=
    { carrier := {y | y ∈ p.1 ∨ y + x ∈ p.1}
      zero_mem' := Or.inl p.1.zero_mem
      add_mem' := by
        intro a b ha hb
        rcases ha with ha | ha <;> rcases hb with hb | hb
        · exact Or.inl (p.1.add_mem ha hb)
        · exact Or.inr (by rw [add_assoc]; exact p.1.add_mem ha hb)
        · exact Or.inr (by rw [add_right_comm]; exact p.1.add_mem ha hb)
        · have h := p.1.add_mem ha hb
          rw [add_add_add_comm, hG, add_zero] at h
          exact Or.inl h
      neg_mem' := by
        intro a ha
        rwa [neg_eq_of_add_eq_zero_right (hG a)] }
  refine ⟨x, hx, fun h ↦ hxb (.inl h), H, fun _ h ↦ Or.inl h,
    Or.inr ((hG x).symm ▸ p.1.zero_mem), ⟨?_, ?_, hp.2.2⟩, fun _ h ↦ h⟩
  · refine disjoint_left.mpr ?_
    intro y hy hy'
    rcases hy with h | h
    · exact disjoint_left.mp hp.1 h hy'
    · apply hxb
      right
      refine ⟨(⟨y + x, h⟩, ⟨y, hy'⟩), ?_⟩
      change y + x + y = x
      rw [add_right_comm, hG, zero_add]
  · have hs : (H : Set G) ⊆ (p.1 : Set G) ∪ (· + x) '' (p.1 : Set G) := by
      intro y hy
      rcases hy with h | h
      · exact Or.inl h
      · exact Or.inr ⟨y + x, h, by simp only [add_assoc, hG, add_zero]⟩
    exact (mk_le_mk_of_subset hs).trans ((mk_union_le _ _).trans
      ((add_le_add hp.2.1 (mk_image_le.trans hp.2.1)).trans_eq (add_eq_self hm)))

private theorem settle (hG : ∀ x : G, x + x = 0) {p : Stage G} {m : Cardinal.{0}}
    (hm : ℵ₀ ≤ m) (hc : m < 𝔠) (hp : Good p m) (hcG : 𝔠 ≤ #G)
    (f : G → G) :
    ∃ q : Stage G, p ≤ q ∧ Good q m ∧ Settles q f := by
  let T := {x : G | f x ∉ p.1 ∧ f x + x ∉ p.1}
  rcases lt_or_ge #T 𝔠 with h | h
  · have hn : ¬ (univ : Set G) ⊆ (p.1 : Set G) := fun he ↦
      (hp.2.1.trans_lt hc).not_ge (hcG.trans (mk_univ.ge.trans (mk_le_mk_of_subset he)))
    obtain ⟨y, -, hy⟩ := Set.not_subset.mp hn
    refine ⟨(p.1, insert y p.2), ⟨le_rfl, Set.subset_insert _ _⟩, ⟨?_, hp.2.1, ?_⟩,
      ⟨y, Set.mem_insert _ _⟩, Or.inr ⟨(p.1 : Set G) ∪ f '' T, ?_, ?_⟩⟩
    · exact disjoint_left.mpr fun z hz hz' ↦ hz'.elim (fun he ↦ hy (he ▸ hz))
        (disjoint_left.mp hp.1 hz)
    · exact mk_insert_le.trans ((add_le_add hp.2.2 (one_lt_aleph0.le.trans hm)).trans_eq
        (add_eq_self hm))
    · exact (mk_union_le _ _).trans_lt (Cardinal.add_lt_of_lt aleph0_lt_continuum.le
        (hp.2.1.trans_lt hc) (mk_image_le.trans_lt h))
    · intro x
      by_cases h₁ : f x ∈ p.1
      · exact Or.inl (Or.inl h₁)
      by_cases h₂ : f x + x ∈ p.1
      · exact Or.inr (Or.inl h₂)
      exact Or.inl (Or.inr ⟨x, ⟨h₁, h₂⟩, rfl⟩)
  obtain ⟨x, hx, -, H, hH, hxH, hg, hmem⟩ := avoid hG hm hc hp T h
  refine ⟨(H, insert (f x) p.2), ⟨hH, Set.subset_insert _ _⟩, ⟨?_, hg.2.1, ?_⟩,
    ⟨f x, Set.mem_insert _ _⟩, Or.inl ⟨x, hxH, Set.mem_insert _ _⟩⟩
  · refine disjoint_left.mpr ?_
    intro y hy hy'
    rcases hy' with rfl | hy'
    · exact (hmem _ hy).elim hx.1 hx.2
    · exact disjoint_left.mp hg.1 hy hy'
  · exact mk_insert_le.trans ((add_le_add hp.2.2 (one_lt_aleph0.le.trans hm)).trans_eq
      (add_eq_self hm))

private theorem good_sup {J : Type} [LinearOrder J] {P : J → Stage G} {m : Cardinal.{0}}
    (hm : ℵ₀ ≤ m) (hJ : #J ≤ m) (hP : Monotone P) (hg : ∀ j, Good (P j) m) :
    Good (⨆ j, P j) m := by
  cases isEmpty_or_nonempty J with
  | inl h =>
    simpa [Good, AddSubgroup.coe_bot] using one_lt_aleph0.le.trans hm
  | inr h =>
    have hmono : Monotone fun j ↦ (P j).1 := fun _ _ h ↦ (hP h).1
    have bound (s : J → Set G) (hs : ∀ j, #(s j) ≤ m) : #(⋃ j, s j) ≤ m :=
      (mk_iUnion_le s).trans ((mul_le_mul' hJ (ciSup_le hs)).trans_eq (mul_eq_self hm))
    unfold Good
    rw [Prod.fst_iSup, Prod.snd_iSup, AddSubgroup.coe_iSup_of_directed hmono.directed_le,
      Set.iSup_eq_iUnion]
    refine ⟨disjoint_left.mpr ?_, bound _ fun j ↦ (hg j).2.1, bound _ fun j ↦ (hg j).2.2⟩
    intro x hx hx'
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx'
    obtain ⟨k, hik, hjk⟩ := hP.directed_le i j
    exact disjoint_left.mp (hg k).1 (hik.1 hi) (hjk.2 hj)

private theorem run {J : Type} [LinearOrder J] [WellFoundedLT J]
    (hG : ∀ x : G, x + x = 0) (hJ : ∀ i : J, #(Iio i) < 𝔠)
    (f : J → G → G) (K : J → Set G) (hK : ∀ i, #(K i) = 𝔠) :
    ∃ P : J → Stage G, Monotone P ∧ (∀ i, Good (P i) 𝔠 ∧ Settles (P i) (f i)) ∧
      ∀ i, ∃ x ∈ K i, x ∈ (P i).1 ∧ ∀ j < i, x ∉ (P j).1 := by
  classical
  let m (i : J) := max #(Iio i) ℵ₀
  have hm (i : J) : ℵ₀ ≤ m i := le_max_right _ _
  have hc (i : J) : m i < 𝔠 := max_lt (hJ i) aleph0_lt_continuum
  have step (i : J) (p : Stage G) :
      ∃ q : Stage G, Good p (m i) → p ≤ q ∧ Good q (m i) ∧ Settles q (f i) ∧
        ∃ x ∈ K i, x ∈ q.1 ∧ x ∉ p.1 := by
    by_cases hp : Good p (m i)
    · obtain ⟨x, hx, hn, H, hH, hxH, hg, -⟩ := avoid hG (hm i) (hc i) hp (K i) (hK i).ge
      obtain ⟨q, hq, hgq, hs⟩ := settle hG (hm i) (hc i) hg
        ((hK i).ge.trans (mk_set_le _)) (f i)
      exact ⟨q, fun _ ↦ ⟨le_trans (show p ≤ (H, p.2) from ⟨hH, le_rfl⟩) hq, hgq, hs,
        x, hx, hq.1 hxH, hn⟩⟩
    · exact ⟨p, fun h ↦ (hp h).elim⟩
  choose nextStage hnext using step
  let F (i : J) (prev : ∀ j, j < i → Stage G) :=
    nextStage i (⨆ j : Iio i, prev j.val j.property)
  let P : J → Stage G := wellFounded_lt.fix F
  have spec (i : J) : (∀ j < i, P j ≤ P i) ∧ Good (P i) (m i) ∧ Settles (P i) (f i) ∧
      ∃ x ∈ K i, x ∈ (P i).1 ∧ ∀ j < i, x ∉ (P j).1 := by
    induction i using (wellFounded_lt (α := J)).induction with
    | h i ih =>
      let R : Iio i → Stage G := fun j ↦ P j.val
      have hr : Monotone R := by
        intro j k hjk
        rcases hjk.eq_or_lt with rfl | h
        · exact le_rfl
        · exact (ih k.val k.property).1 j.val h
      have hg : Good (⨆ j, R j) (m i) := by
        apply good_sup (hm i) (le_max_left _ _) hr
        intro j
        obtain ⟨hd, ha, hb⟩ := (ih j.val j.property).2.1
        have hle : m j.val ≤ m i :=
          max_le_max (mk_le_mk_of_subset (Iio_subset_Iio (le_of_lt j.property))) le_rfl
        exact ⟨hd, ha.trans hle, hb.trans hle⟩
      have he : P i = nextStage i (⨆ j, R j) := wellFounded_lt.fix_eq F i
      obtain ⟨hle, hgood, hs, x, hx, hx', hn⟩ := hnext i _ hg
      rw [he]
      exact ⟨fun j hj ↦ (le_iSup R ⟨j, hj⟩).trans hle, hgood, hs, x, hx, hx',
        fun j hj h ↦ hn ((le_iSup R ⟨j, hj⟩).1 h)⟩
  refine ⟨P, fun i j hij ↦ hij.eq_or_lt.elim (fun h ↦ h ▸ le_rfl) ((spec j).1 i), fun i ↦ ?_,
    fun i ↦ (spec i).2.2.2⟩
  obtain ⟨hd, ha, hb⟩ := (spec i).2.1
  exact ⟨⟨hd, ha.trans (hc i).le, hb.trans (hc i).le⟩, (spec i).2.2.1⟩

/-- Van Mill's diagonal argument. The subgroup meets each prescribed set in continuum
many points. For each prescribed function carrying the subgroup into itself, a small set
captures the value or the displacement at every point of the ambient group. -/
public theorem diagonal (hG : ∀ x : G, x + x = 0) (hI : #I = 𝔠) (f : I → G → G)
    (K : I → Set G) (hK : ∀ i, #(K i) = 𝔠) :
    ∃ H : AddSubgroup G, H ≠ ⊤ ∧ (∀ i, #↥(K i ∩ (H : Set G)) = 𝔠) ∧
      ∀ i, (∃ x ∈ H, f i x ∉ H) ∨ ∃ S : Set G, #S < 𝔠 ∧ ∀ x : G, f i x ∈ S ∨ f i x + x ∈ S := by
  have hII : #(I × I) = 𝔠 := by
    rw [mk_prod, lift_id, hI, Cardinal.mul_eq_self aleph0_lt_continuum.le]
  obtain ⟨ord, wf, ho⟩ := Cardinal.exists_ord_eq_type_lt (I × I)
  have hJ (i : I × I) : #(Iio i) < 𝔠 := (mk_Iio_lt i ho).trans_eq hII
  obtain ⟨P, hp, hg, hx⟩ := run hG hJ (fun i ↦ f i.1) (fun i ↦ K i.1) (fun i ↦ hK i.1)
  have hd := (good_sup aleph0_lt_continuum.le hII.le hp fun i ↦ (hg i).1).1
  refine ⟨(⨆ i, P i).1, ?_, ?_, ?_⟩
  · obtain ⟨i⟩ := mk_ne_zero_iff.mp (hI.trans_ne
      ((aleph0_pos.trans aleph0_lt_continuum).ne'))
    obtain ⟨x, hx⟩ := (hg (i, i)).2.1
    intro he
    exact disjoint_left.mp hd (show x ∈ (⨆ i, P i).1 by rw [he]; exact AddSubgroup.mem_top _)
      ((le_iSup P (i, i)).2 hx)
  · intro i
    refine le_antisymm ((mk_le_mk_of_subset inter_subset_left).trans_eq (hK i)) ?_
    choose x hmem using hx
    have hinj : Function.Injective x := by
      intro a b he
      rcases lt_trichotomy a b with h | h | h
      · exact ((hmem b).2.2 a h (he ▸ (hmem a).2.1)).elim
      · exact h
      · exact ((hmem a).2.2 b h (he.symm ▸ (hmem b).2.1)).elim
    let g : I → ↥(K i ∩ ((⨆ j, P j).1 : Set G)) := fun j ↦
      ⟨x (i, j), (hmem (i, j)).1, (le_iSup P (i, j)).1 (hmem (i, j)).2.1⟩
    exact hI.ge.trans (mk_le_of_injective (f := g) fun a b h ↦
      congrArg Prod.snd (@hinj (i, a) (i, b) (congrArg Subtype.val h)))
  · intro i
    rcases (hg (i, i)).2.2 with ⟨x, hx, hy⟩ | hs
    · exact Or.inl ⟨x, (le_iSup P (i, i)).1 hx,
        fun h ↦ disjoint_left.mp hd h ((le_iSup P (i, i)).2 hy)⟩
    · exact Or.inr hs

end TopologyByExample.VanMill

end _Consolidated_002

-- Source: TopologyByExample.Spaces.VanMill.Coding
section _Consolidated_003

/-!
# Coding maps on subgroups by closed sets

To apply van Mill's diagonal argument we can avoid extending a continuous map to a larger
domain. Its graph is relatively closed in the product of its domain with the ambient group,
so an ambient closed set recovers its values at every point of the domain. We store a
countable set of omitted points separately and prescribe zero there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.VanMill

variable {G : Type} [TopologicalSpace G] [PolishSpace G] [AddCommGroup G]

omit [TopologicalSpace G] [PolishSpace G] [AddCommGroup G] in
private theorem enumerate_closed {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (hc : #G = 𝔠) :
    ∃ C : G → Set X, (∀ i, IsClosed (C i)) ∧ ∀ F : Set X, IsClosed F → ∃ i, C i = F := by
  obtain ⟨B, hB, -, hb⟩ := TopologicalSpace.exists_countable_basis X
  let : Countable B := hB.to_subtype
  let D := {F : Set X // IsClosed F}
  let code : D → Set B := fun F ↦ {U | U.val ⊆ F.valᶜ}
  have hinj : Function.Injective code := by
    have recover (F : D) : F.valᶜ = ⋃ U ∈ code F, U.val := by
      refine Subset.antisymm ?_ (iUnion₂_subset fun U hU ↦ hU)
      intro x hx
      obtain ⟨U, hU, hxU, hsub⟩ := hb.exists_subset_of_mem_open hx F.property.isOpen_compl
      exact mem_iUnion₂.mpr ⟨⟨U, hU⟩, hsub, hxU⟩
    intro F F' h
    apply Subtype.ext
    apply compl_injective
    rw [recover F, recover F', h]
  have hcard : #D ≤ #G := by
    refine (mk_le_of_injective hinj).trans ?_
    rw [mk_set, hc, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have : Nonempty D := ⟨⟨∅, isClosed_empty⟩⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard
  obtain ⟨g, hg⟩ := e.injective.hasLeftInverse
  exact ⟨fun i ↦ (g i).val, fun i ↦ (g i).property, fun F hF ↦
    ⟨e ⟨F, hF⟩, congrArg Subtype.val (hg ⟨F, hF⟩)⟩⟩

private def omitted : Option (ℕ → G) → Set G
  | none => ∅
  | some s => range s

private noncomputable def decode (F : Set (G × G)) (a : Option (ℕ → G)) (x : G) : G := by
  classical
  exact if h : x ∉ omitted a ∧ ∃ y, (x, y) ∈ F then h.2.choose else 0

private theorem code_map (H : AddSubgroup G) (A : Set H) (hA : A.Countable)
    (f : H → H) (hf : ContinuousOn f Aᶜ) :
    ∃ (F : Set (G × G)) (a : Option (ℕ → G)), IsClosed F ∧
      (∀ x : H, decode F a x ∈ H) ∧ ∀ x ∈ Aᶜ, decode F a x = (f x : G) := by
  have he : ∃ a : Option (ℕ → G), omitted a = Subtype.val '' A := by
    rcases A.eq_empty_or_nonempty with h | h
    · exact ⟨none, by rw [h, image_empty]; rfl⟩
    obtain ⟨s, hs⟩ := (hA.image Subtype.val).exists_eq_range (h.image _)
    exact ⟨some s, hs.symm⟩
  obtain ⟨a, ha⟩ := he
  let e : ↥Aᶜ → G := fun x ↦ x.val.val
  have hi : IsInducing e :=
    IsEmbedding.subtypeVal.isInducing.comp IsEmbedding.subtypeVal.isInducing
  let g : ↥Aᶜ → G := fun x ↦ f x.val
  have hg : Continuous g := continuous_subtypeVal.comp hf.domRestrict
  obtain ⟨F, hF, hgraph⟩ := (hi.prodMap (IsInducing.id (X := G))).isClosed_iff.mp
    hg.isClosed_graph
  have agrees (x : H) (hx : x ∈ Aᶜ) : decode F a x = (f x : G) := by
    have hxy (y : G) : (x.val, y) ∈ F ↔ (f x : G) = y := by
      change ((⟨x, hx⟩ : ↥Aᶜ), y) ∈ Prod.map e id ⁻¹' F ↔ _
      rw [hgraph, Function.mem_graph]
    have h : x.val ∉ omitted a ∧ ∃ y, (x.val, y) ∈ F := by
      refine ⟨?_, _, (hxy _).mpr rfl⟩
      rw [ha]
      rintro ⟨z, hz, heq⟩
      exact hx ((Subtype.ext heq : z = x) ▸ hz)
    rw [decode, dite_eq_left h]
    exact ((hxy _).mp h.2.choose_spec).symm
  refine ⟨F, a, hF, ?_, agrees⟩
  intro x
  by_cases hx : x ∈ A
  · have h : x.val ∈ omitted a := ha.symm ▸ mem_image_of_mem Subtype.val hx
    rw [decode, dite_eq_right fun hn ↦ hn.1 h]
    exact H.zero_mem
  rw [agrees x hx]
  exact (f x).property

/-- A proper subgroup meeting every uncountable closed set in continuum many points.
For a continuous map from a co-countable subspace into the subgroup, either its value
or its displacement belongs to a fixed set of size less than the continuum. -/
public theorem coded (hG : ∀ x : G, x + x = 0) (hc : #G = 𝔠) :
    ∃ H : AddSubgroup G, H ≠ ⊤ ∧
      (∀ K : Set G, IsClosed K → ¬ K.Countable → #↥(K ∩ (H : Set G)) = 𝔠) ∧
      ∀ (A : Set H), A.Countable → ∀ f : H → H, ContinuousOn f Aᶜ →
        ∃ S : Set H, #S < 𝔠 ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S := by
  classical
  obtain ⟨C, hC, hcover⟩ := enumerate_closed (X := G) hc
  obtain ⟨D, -, hgraphs⟩ := enumerate_closed (X := G × G) hc
  let I := G × Option (ℕ → G)
  have hI : #I = 𝔠 := by
    unfold I
    simp only [mk_prod, mk_option, mk_arrow, lift_id, hc, mk_nat, continuum_power_aleph0,
      Cardinal.add_one_eq aleph0_lt_continuum.le, Cardinal.mul_eq_self aleph0_lt_continuum.le]
  let K (i : I) : Set G := if (C i.1).Countable then univ else C i.1
  have hK (i : I) : #(K i) = 𝔠 := by
    unfold K
    split
    · exact mk_univ.trans hc
    next h =>
      obtain ⟨f, hf, -, hinj⟩ := (hC i.1).exists_nat_bool_injection_of_not_countable h
      refine le_antisymm ((mk_set_le _).trans_eq hc) ?_
      have he : #(ℕ → Bool) = 𝔠 := by simp [mk_pi, two_power_aleph0]
      exact he.ge.trans ((mk_range_eq f hinj).ge.trans (mk_le_mk_of_subset hf))
  obtain ⟨H, hproper, hhit, hmap⟩ := diagonal hG hI (fun i ↦ decode (D i.1) i.2) K hK
  refine ⟨H, hproper, ?_, ?_⟩
  · intro L hL hn
    obtain ⟨i, hi⟩ := hcover L hL
    simpa only [K, hi, ite_eq_right hn] using hhit (i, none)
  · intro A hA f hf
    obtain ⟨F, a, hF, hmem, hagree⟩ := code_map H A hA f hf
    obtain ⟨i, rfl⟩ := hgraphs F hF
    rcases hmap (i, a) with ⟨x, hx, hn⟩ | ⟨S, hS, hs⟩
    · exact (hn (hmem ⟨x, hx⟩)).elim
    refine ⟨Subtype.val ⁻¹' S, (mk_preimage_of_injective _ _ Subtype.val_injective).trans_lt hS,
      fun x hx ↦ ?_⟩
    have h : decode (D i) a x ∈ S ∨ decode (D i) a x + x.val ∈ S := hs x.val
    rw [hagree x hx] at h
    exact h

end TopologyByExample.VanMill

end _Consolidated_003

-- Source: TopologyByExample.Spaces.VanMill.Ambient
section _Consolidated_004

/-!
# The ambient Boolean group for van Mill's example

We realise the measure algebra of the unit interval as the additive group of integrable
functions taking values in the two-element group. Cutting off a function at a variable
endpoint gives a path from zero which stays within the original norm bound. In particular
every open ball is path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open MeasureTheory Filter Set Topology
open scoped ENNReal unitInterval

noncomputable section

namespace TopologyByExample.VanMill

private abbrev μ : Measure ℝ := volume.restrict (Ioc 0 1)

variable {E : Type} [NormedAddCommGroup E]

private def cut (f : Lp E 1 μ) (t : ℝ) : Lp E 1 μ :=
  ((Lp.memLp f).indicator (measurableSet_Iic (a := t)).nullMeasurableSet).toLp _

private theorem continuous_cut (f : Lp E 1 μ) : Continuous (cut f) := by
  let g := fun t : ℝ ↦ (Iic t).indicator (⇑f)
  have hg : ∀ t, MemLp (g t) 1 μ :=
    fun _ ↦ (Lp.memLp f).indicator measurableSet_Iic.nullMeasurableSet
  refine continuous_iff_continuousAt.mpr fun t ↦ ?_
  rw [ContinuousAt, tendsto_iff_edist_tendsto_0]
  have hm (s : ℝ) := ((hg s).sub (hg t)).aestronglyMeasurable
  have he (s : ℝ) : edist (cut f s) (cut f t) = ∫⁻ x, ‖(g s - g t) x‖ₑ ∂μ :=
    (Lp.edist_toLp_toLp _ _ (hg s) (hg t)).trans (eLpNorm_one_eq_lintegral_eNorm (hm s))
  simp_rw [he]
  have hz : (0 : ℝ≥0∞) = ∫⁻ _ : ℝ, (0 : ℝ≥0∞) ∂μ := by simp
  rw [hz]
  refine tendsto_lintegral_filter_of_dominated_convergence'
    (fun x ↦ ‖f x‖ₑ) (Eventually.of_forall fun s ↦ (hm s).eNorm) ?_ ?_ ?_
  · refine Eventually.of_forall fun s ↦ Eventually.of_forall fun x ↦ ?_
    by_cases hs : x ∈ Iic s <;> by_cases ht : x ∈ Iic t <;> simp [g, hs, ht]
  · rw [← eLpNorm_one_eq_lintegral_eNorm (Lp.memLp f).aestronglyMeasurable]
    exact (Lp.memLp f).eLpNorm_ne_top
  · have hne : ∀ᵐ x ∂μ, x ≠ t := by rw [ae_iff]; simp
    filter_upwards [hne] with x hx
    apply tendsto_const_nhds.congr'
    rcases hx.lt_or_gt with h | h
    · filter_upwards [lt_mem_nhds h] with s hs
      simp [g, h.le, hs.le]
    · filter_upwards [gt_mem_nhds h] with s hs
      simp [g, not_le.mpr h, not_le.mpr hs]

private theorem cut_zero (f : Lp E 1 μ) : cut f 0 = 0 := by
  apply Lp.ext
  refine (MemLp.coeFn_toLp _).trans (EventuallyEq.trans ?_ (Lp.coeFn_zero _ _ _).symm)
  filter_upwards [ae_restrict_mem (measurableSet_Ioc (a := (0 : ℝ)) (b := 1))] with x hx
  exact indicator_of_notMem (not_le.mpr hx.1 : x ∉ Iic (0 : ℝ)) _

private theorem cut_one (f : Lp E 1 μ) : cut f 1 = f := by
  apply Lp.ext
  refine (MemLp.coeFn_toLp _).trans ?_
  filter_upwards [ae_restrict_mem (measurableSet_Ioc (a := (0 : ℝ)) (b := 1))] with x hx
  exact indicator_of_mem (hx.2 : x ∈ Iic (1 : ℝ)) _

private def segment (x y : Lp E 1 μ) : Path x y where
  toFun t := cut (y - x) t + x
  continuous_toFun := ((continuous_cut _).comp continuous_subtypeVal).add continuous_const
  source' := by change cut (y - x) 0 + x = x; rw [cut_zero, zero_add]
  target' := by change cut (y - x) 1 + x = y; rw [cut_one, sub_add_cancel]

private theorem segment_dist_le (x y : Lp E 1 μ) (t : I) :
    dist (segment x y t) x ≤ dist y x := by
  change dist (cut (y - x) t + x) x ≤ _
  rw [dist_eq_norm, add_sub_cancel_right, dist_eq_norm, cut, Lp.norm_toLp, Lp.norm_def]
  exact ENNReal.toReal_mono (Lp.memLp _).eLpNorm_ne_top
    (eLpNorm_indicator_le _ measurableSet_Iic.nullMeasurableSet)

private def bitNorm : AddGroupNorm (ZMod 2) where
  toFun x := if x = 0 then 0 else 1
  map_zero' := by simp
  add_le' x y := by
    by_cases hx : x = 0
    · simp [hx]
    by_cases hy : y = 0
    · simp [hy]
    simp only [ite_eq_right hx, ite_eq_right hy]
    split <;> norm_num
  neg' x := by simp
  eq_zero_of_map_eq_zero' x := by simp

/-- A nontrivial Polish Boolean group with paths globally and locally. -/
public theorem exists_ambient :
    ∃ (G : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G),
      IsTopologicalAddGroup G ∧ PolishSpace G ∧ Nontrivial G ∧ PathConnectedSpace G ∧
      LocallyPathConnectedSpace G ∧ ∀ x : G, x + x = 0 := by
  let := bitNorm.toNormedAddCommGroup
  let G := Lp (ZMod 2) 1 μ
  have : Fact ((1 : ℝ≥0∞) ≠ ∞) := ⟨ENNReal.one_ne_top⟩
  refine ⟨G, inferInstance, inferInstance, inferInstance, inferInstance, ?_,
    ⟨inferInstance, fun x y ↦ ⟨segment x y⟩⟩, ?_, ?_⟩
  · refine ⟨Lp.const 1 μ (1 : ZMod 2), 0, ?_⟩
    intro h
    have hnorm := Lp.norm_const' (μ := μ) (1 : ZMod 2) (p := 1) one_ne_zero ENNReal.one_ne_top
    simp [h, μ, Measure.real] at hnorm
    exact one_ne_zero (norm_eq_zero.mp hnorm.symm)
  · refine LocallyPathConnectedSpace.of_bases (fun x ↦ Metric.nhds_basis_ball (x := x))
      fun x _ hr ↦ ⟨x, Metric.mem_ball_self hr, fun y hy ↦ ⟨segment x y, fun t ↦ ?_⟩⟩
    exact Metric.mem_ball.mpr ((segment_dist_le x y t).trans_lt (Metric.mem_ball.mp hy))
  · intro f
    apply Lp.ext
    refine (Lp.coeFn_add f f).trans (EventuallyEq.trans ?_ (Lp.coeFn_zero _ _ _).symm)
    have h : ∀ z : ZMod 2, z + z = 0 := by decide
    exact Eventually.of_forall fun x ↦ h (f x)

end TopologyByExample.VanMill

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.VanMill.Construction
section _Consolidated_005

/-!
# Van Mill's Boolean subgroup and countable deletions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- The path-connected group used in each coordinate. -/
def Factor : Type := exists_ambient.choose

instance : AddCommGroup Factor := exists_ambient.choose_spec.choose
instance : TopologicalSpace Factor := exists_ambient.choose_spec.choose_spec.choose

private theorem factor_spec :
    IsTopologicalAddGroup Factor ∧ PolishSpace Factor ∧ Nontrivial Factor ∧
      PathConnectedSpace Factor ∧ LocallyPathConnectedSpace Factor ∧ ∀ x : Factor, x + x = 0 :=
  exists_ambient.choose_spec.choose_spec.choose_spec

instance : IsTopologicalAddGroup Factor := factor_spec.1
instance : PolishSpace Factor := factor_spec.2.1
instance : Nontrivial Factor := factor_spec.2.2.1
instance : PathConnectedSpace Factor := factor_spec.2.2.2.1
instance : LocallyPathConnectedSpace Factor := factor_spec.2.2.2.2.1

/-- The square allows countable obstructions to be bypassed by coordinate lines. -/
abbrev Plane := (ℕ → Factor) × (ℕ → Factor)

/-- The ambient group is Boolean. -/
theorem twice (x : Plane) : x + x = 0 :=
  Prod.ext (funext fun i ↦ factor_spec.2.2.2.2.2 (x.1 i))
    (funext fun i ↦ factor_spec.2.2.2.2.2 (x.2 i))

/-- The ambient square has cardinality continuum. -/
theorem size_plane : #Plane = 𝔠 := by
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  simpa using large_open (isOpen_univ (X := Plane)) univ_nonempty

/-- The subgroup obtained by diagonalising against continuous maps. -/
def subgroup : AddSubgroup Plane := (coded twice size_plane).choose

/-- Van Mill's space with its subspace topology. -/
abbrev Carrier : Type := ↥subgroup

/-- Addition in the subgroup has exponent two. -/
theorem boolean (x : Carrier) : x + x = 0 := Subtype.ext (twice _)

/-- Small deletions preserve the intersection property. -/
theorem hits_compl {A : Set Carrier} (ha : #A < 𝔠) :
    Hits (Subtype.val '' Aᶜ : Set Plane) := by
  intro K hk hn
  have hc : #↥(K ∩ (subgroup : Set Plane)) = 𝔠 :=
    (coded twice size_plane).choose_spec.2.1 K hk hn
  by_contra h
  have hs : K ∩ (subgroup : Set Plane) ⊆ Subtype.val '' A := by
    intro x hx
    refine ⟨⟨x, hx.2⟩, ?_, rfl⟩
    by_contra he
    exact h ⟨x, hx.1, ⟨x, hx.2⟩, he, rfl⟩
  exact ha.not_ge (hc.ge.trans ((mk_le_mk_of_subset hs).trans mk_image_le))

/-- The subgroup meets every uncountable closed set. -/
theorem hits : Hits (subgroup : Set Plane) := by
  intro K hk hn
  obtain ⟨x, hx, y, -, rfl⟩ := hits_compl (A := ∅)
    (mk_le_aleph0.trans_lt aleph0_lt_continuum) K hk hn
  exact ⟨_, hx, y.property⟩

/-- Deleting fewer than continuum many points leaves a dense connected subspace. -/
theorem deletion {A : Set Carrier} (ha : #A < 𝔠) : Dense Aᶜ ∧ IsPreconnected Aᶜ :=
  ⟨IsInducing.subtypeVal.dense_iff.mpr fun x ↦ (hits_compl ha).dense x.val,
    IsInducing.subtypeVal.isPreconnected_image.mp (hits_compl ha).connected⟩

instance : ConnectedSpace Carrier := by
  have h := (deletion (A := ∅)
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)).2
  rw [compl_empty] at h
  exact { isPreconnected_univ := h, toNonempty := inferInstance }

instance : Nontrivial Carrier := by
  obtain ⟨x, hx⟩ := (deletion (A := {0})
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)).1.nonempty
  exact ⟨x, 0, hx⟩

instance : LocallyConnectedSpace Carrier :=
  Hits.local (by rw [Subtype.range_val]; exact hits) IsInducing.subtypeVal

instance : MetrizableSpace Carrier :=
  IsEmbedding.subtypeVal.metrizableSpace

instance : BaireSpace Carrier := baireSpace_of_meets_closed hits

/-- Van Mill §3.3. On the complement of a countable set every continuous
countable-to-one map back into the group agrees with a translation. -/
theorem extend (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) (hc : ∀ y, {x | x ∈ Aᶜ ∧ f x = y}.Countable) :
    ∃ a : Carrier, ∀ x ∈ Aᶜ, f x = x + a :=
  extend_of_small boolean deletion A ha f hf hc ((coded twice size_plane).choose_spec.2.2 A ha f hf)

end TopologyByExample.VanMill

end
end _Consolidated_005
