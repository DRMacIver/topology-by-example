/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.FixedMore
import all TopologyByExample.Theorems.PathComponentTorsion

/-!
# A fixed-point H-space with infinite fundamental group

Adjoin a countable set to the circle. Nonempty open sets consist of an
arbitrary open part of the circle and a large set of extra points for
a free ultrafilter. The circle remains a path component. Extend circle
multiplication by taking the first extra point whenever one occurs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.UltrafilterCircle

private inductive Point where
  | old (z : Circle)
  | extra (n : ℕ)

open Point

private noncomputable abbrev F : Filter ℕ := hyperfilter ℕ

private noncomputable instance : TopologicalSpace Point where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (U.Nonempty → extra ⁻¹' U ∈ F)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter U V hu hv := ⟨hu.1.inter hv.1, fun h ↦ inter_mem (hu.2 h.left) (hv.2 h.right)⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs _ hU).1
    · rintro ⟨x, U, hU, hx⟩
      exact mem_of_superset ((hs _ hU).2 ⟨x, hx⟩) (preimage_mono (subset_sUnion_of_mem hU))

private def basic (U : Set Circle) (A : Set ℕ) : Set Point :=
  old '' U ∪ extra '' A

private theorem old_mem {U : Set Circle} {A : Set ℕ} {x : Circle} :
    old x ∈ basic U A ↔ x ∈ U := by simp [basic]

private theorem extra_mem {U : Set Circle} {A : Set ℕ} {n : ℕ} :
    extra n ∈ basic U A ↔ n ∈ A := by simp [basic]

private theorem basic_open {U : Set Circle} {A : Set ℕ} (hu : IsOpen U) (ha : A ∈ F) :
    IsOpen (basic U A) := by
  constructor
  · rwa [show old ⁻¹' basic U A = U from Set.ext fun _ ↦ old_mem]
  · intro _
    rwa [show extra ⁻¹' basic U A = A from Set.ext fun _ ↦ extra_mem]

private theorem embedding : IsEmbedding old := by
  refine ⟨⟨TopologicalSpace.ext ?_⟩, fun _ _ h ↦ old.inj h⟩
  funext U
  apply propext
  rw [isOpen_induced_iff]
  exact ⟨fun h ↦ ⟨_, basic_open h univ_mem, Set.ext fun _ ↦ old_mem⟩,
    fun ⟨_, ho, he⟩ ↦ he ▸ ho.1⟩

private def label : Point → CofiniteTopology ℕ
  | old _ => CofiniteTopology.of 0
  | extra n => CofiniteTopology.of (n + 1)

private theorem continuous_label : Continuous label := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨(continuous_const (y := CofiniteTopology.of 0)).isOpen_preimage _ hu, ?_⟩
  rintro ⟨x, hx⟩
  have hi : Function.Injective (label ∘ extra) :=
    fun _ _ h ↦ Nat.succ.inj (CofiniteTopology.of.injective h)
  exact hyperfilter_le_cofinite (mem_cofinite.mpr
    ((CofiniteTopology.isOpen_iff.mp hu ⟨label x, hx⟩).preimage hi.injOn))

private theorem infinitePi : ¬FiniteFundamentalGroupSpace Point := by
  intro h
  have he : pathComponent (old 1) = range old := by
    apply Subset.antisymm
    · rintro (z | n) hy
      · exact ⟨z, rfl⟩
      have hj : Joined (old 1) (extra n) := hy
      have e := TotallyPathDisconnectedSpace.eq_of_joined _ _ (hj.map continuous_label)
      exact (Nat.succ_ne_zero n (CofiniteTopology.of.injective e.symm)).elim
    · rintro _ ⟨z, rfl⟩
      exact (PathConnectedSpace.joined _ _).map embedding.continuous
  have ht : FiniteFundamentalGroupSpace (pathComponent (old 1)) :=
    ⟨fun y ↦ have := h.out (old 1); Finite.of_equiv _ (pathComponentEquiv (old 1) y).symm.toEquiv⟩
  rw [he] at ht
  exact CWManifolds.circle_not_finiteFundamentalGroup
    ((Homeomorph.finiteFundamentalGroupSpace_iff embedding.toHomeomorph).mpr ht)

private noncomputable def mul : Point × Point → Point
  | (extra n, _) => extra n
  | (old _, extra n) => extra n
  | (old x, old y) => old (x * y)

private theorem continuous_mul : Continuous mul := by
  rw [continuous_def]
  intro U hu
  rw [isOpen_prod_iff]
  intro x y h
  have ha := hu.2 ⟨_, show mul (x,y) ∈ U from h⟩
  cases x with
  | extra n =>
    refine ⟨_, univ, basic_open isOpen_empty ha, isOpen_univ, extra_mem.mpr h, trivial, ?_⟩
    rintro ⟨z | m, w⟩ ⟨hz, _⟩
    · exact (old_mem.mp hz).elim
    exact extra_mem.mp hz
  | old x =>
    cases y with
    | extra n =>
      refine ⟨_, _, basic_open isOpen_univ ha, basic_open isOpen_empty ha,
        old_mem.mpr trivial, extra_mem.mpr h, ?_⟩
      rintro ⟨z | m, w | k⟩ ⟨hz, hw⟩
      · exact (old_mem.mp hw).elim
      · exact extra_mem.mp hw
      · exact extra_mem.mp hz
      · exact extra_mem.mp hz
    | old y =>
      have ho := hu.1.preimage
        (_root_.continuous_mul : Continuous (fun z : Circle × Circle ↦ z.1 * z.2))
      obtain ⟨A, B, ha', hb', hx, hy, hs⟩ := isOpen_prod_iff.mp ho x y h
      refine ⟨_, _, basic_open ha' ha, basic_open hb' ha,
        old_mem.mpr hx, old_mem.mpr hy, ?_⟩
      rintro ⟨z | m, w | k⟩ ⟨hz, hw⟩
      · exact hs (a := (z, w)) ⟨old_mem.mp hz, old_mem.mp hw⟩
      · exact extra_mem.mp hw
      · exact extra_mem.mp hz
      · exact extra_mem.mp hz

private theorem hSpace : AdmitsHSpaceStructure Point := by
  let e := old 1
  let m : C(Point × Point, Point) := ⟨mul, continuous_mul⟩
  have hl : m.comp ((ContinuousMap.const Point e).prodMk (ContinuousMap.id Point)) =
      ContinuousMap.id Point := by
    ext1 x
    change mul (e, x) = x
    cases x <;> simp [mul, e]
  have hr : m.comp ((ContinuousMap.id Point).prodMk (ContinuousMap.const Point e)) =
      ContinuousMap.id Point := by
    ext1 x
    change mul (x, e) = x
    cases x <;> simp [mul, e]
  exact ⟨⟨{ hmul := m, e := e, hmul_e_e := by simp [m, mul, e]
            eHmul := by rw [hl]; exact .refl _ _
            hmulE := by rw [hr]; exact .refl _ _ }⟩⟩

private theorem fixed : FixedPointProperty Point := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra! h
  obtain ⟨c, hc⟩ := UltrafilterTopology.exists_coloring h
  obtain ⟨i, hi⟩ := (Ultrafilter.eventually_exists_iff (f := hyperfilter ℕ)
    (P := fun i n ↦ c (extra n) = i)).mp (Eventually.of_forall fun n ↦ ⟨c (extra n), rfl⟩)
  let A := {n | c (extra n) = i}
  have ha : A ∈ F := hi
  have large (x : Point) (U : Set Point) (ho : IsOpen U) (hx : f x ∈ U) :
      extra ⁻¹' (f ⁻¹' U) ∈ F := (ho.preimage hf).2 ⟨x, hx⟩
  have miss (x : Point) : f x ∉ basic ∅ A := by
    intro hx
    obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem ha
      (large x _ (basic_open isOpen_empty ha) hx))
    change f (extra n) ∈ basic ∅ A at hn'
    rcases hn' with ⟨_, he, _⟩ | ⟨m, hm, he⟩
    · exact he.elim
    exact hc (extra n) (by rw [← he]; exact Eq.trans hm (Eq.symm hn))
  have oldImage (x : Point) : ∃ y, f x = old y := by
    cases he : f x with
    | old y => exact ⟨y, rfl⟩
    | extra n =>
      have hl := large x _ (basic_open isOpen_empty (mem_of_superset ha (subset_insert n _)))
        (by rw [he]; exact extra_mem.mpr (mem_insert _ _))
      have hn : f (extra n) ≠ extra n := h _
      have hm : f (extra n) ∈ basic univ {n}ᶜ := by
        cases e : f (extra n) with
        | old y => exact old_mem.mpr trivial
        | extra m => exact extra_mem.mpr fun ht ↦ hn (e.trans (congrArg extra ht))
      have hl' := large (extra n) _ (basic_open isOpen_univ
        (hyperfilter_le_cofinite (finite_singleton n).compl_mem_cofinite)) hm
      obtain ⟨k, hk, hk'⟩ := Filter.nonempty_of_mem (inter_mem hl hl')
      change f (extra k) ∈ basic univ {n}ᶜ at hk'
      rcases hk with ⟨_, he', _⟩ | ⟨m, hm', he'⟩
      · exact he'.elim
      exfalso
      rcases hm' with rfl | hma
      · rw [← he'] at hk'
        exact (extra_mem.mp hk') rfl
      · exact miss (extra k) (.inr ⟨m, hma, he'⟩)
  obtain ⟨y, hy⟩ := oldImage (extra 0)
  obtain ⟨z, hz⟩ := oldImage (old y)
  have hne : y ≠ z := fun e ↦ h _ (hz.trans (congrArg old e.symm))
  obtain ⟨U, V, hu, hv, hyu, hzv, hd⟩ := t2_separation hne
  have hl := large (extra 0) _ (basic_open hu univ_mem) (hy.symm ▸ old_mem.mpr hyu)
  have hl' := large (old y) _ (basic_open hv univ_mem) (hz.symm ▸ old_mem.mpr hzv)
  obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem hl hl')
  change f (extra n) ∈ basic U univ at hn
  change f (extra n) ∈ basic V univ at hn'
  obtain ⟨w, hw⟩ := oldImage (extra n)
  rw [hw] at hn hn'
  exact disjoint_left.mp hd (old_mem.mp hn) (old_mem.mp hn')

/-- TBE-OP-11300 has an affirmative answer. -/
public theorem op11300 : FrontierMined.RankedTriple0182 :=
  ⟨Point, inferInstance, infinitePi, fixed, hSpace⟩

end TopologyByExample.OpenProblems.Resolved.UltrafilterCircle
