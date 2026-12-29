/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Operators.PairSelection
import TopologyByExample.Theorems.TinyBundle010

/-!
# A space with no minimal Tychonoff pseudocompact extension

Take the principal ultrafilters on the discrete space ℕ × ℕ and all ultrafilters
projecting freely on the first factor. A neighbourhood of the latter compact
set always contains a whole row. In a pseudocompact extension every row has a
cluster point outside the original space. If each chosen cluster point were
essential, we could split the discrete space into two sets both accumulating
at all those points. The two closures would have closed intersection missing
the original space, contradicting the neighbourhood property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.OpenProblems.Resolved.EssentialPoints

open PearlTopologyProceedings2

private abbrev D := ℕ × ℕ

private def rows (n : ℕ) : Set D := {z | n ≤ z.1}

private def P : Set (Ultrafilter D) := ⋂ n, {u | rows n ∈ u}

private abbrev carrier := {u : Ultrafilter D | u ∈ P ∨ u ∈ range pure}

private abbrev X := ↥carrier

private def d (z : D) : X := ⟨pure z, Or.inr ⟨z, rfl⟩⟩

private def K : Set X := Subtype.val ⁻¹' P

private theorem compact_K : IsCompact K := by
  rw [IsEmbedding.subtypeVal.isCompact_iff]
  have he : Subtype.val '' K = P := by
    ext u
    refine ⟨?_, fun hu ↦ ⟨⟨u, Or.inl hu⟩, hu, rfl⟩⟩
    rintro ⟨x, hx, rfl⟩
    exact hx
  rw [he]
  exact (isClosed_iInter fun n ↦ ultrafilter_isClosed_basic (rows n)).isCompact

private theorem whole_row {U : Set X} (hu : IsOpen U) (hsub : K ⊆ U) :
    ∃ n, ∀ k, d (n, k) ∈ U := by
  by_contra! h
  choose k hk using h
  let w (n : ℕ) := (d (n, k n)).val
  obtain ⟨p, _, hp⟩ := isCompact_univ.exists_mapClusterPt (f := atTop) (u := w) (by simp)
  have hP : p ∈ P := by
    refine mem_iInter.mpr fun n ↦ ?_
    by_contra hh
    obtain ⟨m, hm, hmn⟩ := ((hp.frequently
      ((ultrafilter_isClosed_basic (rows n)).isOpen_compl.mem_nhds hh)).and_eventually
        (eventually_ge_atTop n)).exists
    exact hm (show rows n ∈ w m from hmn)
  obtain ⟨V, hv, rfl⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp hu
  obtain ⟨n, hn⟩ := (hp.frequently (hv.mem_nhds
    (show p ∈ V from hsub (show (⟨p, Or.inl hP⟩ : X) ∈ K from hP)))).exists
  exact hk n hn

private theorem dense_subtype {α β : Type} [TopologicalSpace β] {S : Set β} {f : α → S}
    (h : DenseRange (fun a ↦ (f a).val)) : DenseRange f := by
  refine fun x ↦ mem_closure_iff.mpr ?_
  intro U hu hx
  obtain ⟨V, hv, rfl⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp hu
  obtain ⟨_, hw, y, rfl⟩ := mem_closure_iff.mp (h x.val) V hv hx
  exact ⟨_, hw, mem_range_self y⟩

variable {Y : Type} [TopologicalSpace Y] [T35Space Y] {e : X → Y}

private theorem isolated (he : IsEmbedding e) (hd : DenseRange (e ∘ d)) (z : D) :
    IsOpen {e (d z)} := by
  obtain ⟨U, hu, heq⟩ := he.isOpen_iff.mp
    ((ultrafilter_isOpen_basic {z}).preimage (continuous_subtypeVal (p := fun u ↦
      u ∈ P ∨ u ∈ range pure)))
  have hz (v : D) : e (d v) ∈ U ↔ v = z := by
    change d v ∈ e ⁻¹' U ↔ _
    rw [heq]
    exact Iff.rfl
  have : U = {e (d z)} := by
    refine Subset.antisymm (fun x hx ↦ ?_) (singleton_subset_iff.mpr ((hz _).mpr rfl))
    by_contra hn
    obtain ⟨_, ⟨hy, hy'⟩, v, rfl⟩ := mem_closure_iff.mp (hd x) _
      (hu.inter isClosed_singleton.isOpen_compl) ⟨hx, hn⟩
    exact hy' (congrArg (e ∘ d) ((hz _).mp hy))
  rwa [← this]

variable [PseudocompactSpace Y]

private theorem cluster (f : ℕ → Y) (ho : ∀ n, IsOpen {f n}) :
    ∃ x : Y, ∀ U : Set Y, IsOpen U → x ∈ U → {n | f n ∈ U}.Infinite := by
  by_contra! h
  have hl : LocallyFinite fun n ↦ {f n} := by
    intro y
    obtain ⟨U, hu, hy, hfin⟩ := h y
    refine ⟨U, hu.mem_nhds hy, hfin.subset ?_⟩
    rintro i ⟨_, rfl, hi⟩
    exact hi
  exact infinite_univ ((finite_nonempty_locallyFinite_open hl ho).subset fun _ _ ↦
    singleton_nonempty _)

private theorem row_cluster (he : IsEmbedding e) (hd : DenseRange (e ∘ d)) (n : ℕ) :
    ∃ y : Y, y ∉ range e ∧ y ∈ closure (range fun k ↦ e (d (n, k))) := by
  obtain ⟨y, hy⟩ := cluster (fun k ↦ e (d (n, k))) fun k ↦ isolated he hd _
  refine ⟨y, ?_, mem_closure_iff.mpr fun U hu h ↦ ?_⟩
  · rintro ⟨x, rfl⟩
    rcases x.property with hx | ⟨z, hz⟩
    · obtain ⟨U, hu, heq⟩ := he.isOpen_iff.mp
        ((ultrafilter_isOpen_basic (rows (n + 1))).preimage
          (continuous_subtypeVal (p := fun u ↦ u ∈ P ∨ u ∈ range pure)))
      have h : e x ∈ U := by
        change x ∈ e ⁻¹' U
        rw [heq]
        exact mem_iInter.mp hx _
      exact hy U hu h (finite_empty.subset fun k hk ↦ by
        change d (n, k) ∈ e ⁻¹' U at hk
        rw [heq] at hk
        exact (Nat.not_succ_le_self _ (show n + 1 ≤ n from hk)).elim)
    have heq : d z = x := Subtype.ext hz
    subst x
    apply hy _ (isolated he hd z) rfl
    refine (finite_singleton z.2).subset fun k hk ↦ ?_
    have hh := Ultrafilter.pure_injective (congrArg Subtype.val
      (he.injective (show e (d (n, k)) = e (d z) from hk)))
    exact congrArg Prod.snd hh
  obtain ⟨k, hk⟩ := (hy U hu h).nonempty
  exact ⟨_, hk, mem_range_self k⟩

omit [T35Space Y] [PseudocompactSpace Y] in
private theorem unbounded (h : ¬ PseudocompactSpace Y) :
    ∃ f : C(Y, ℝ), ¬ BddAbove (range f) := by
  by_contra! hb
  refine h ⟨fun f ↦ ⟨hb f, ?_⟩⟩
  obtain ⟨r, hr⟩ := hb (-f)
  refine ⟨-r, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact neg_le.mp (show -f x ≤ r from hr (mem_range_self x))

omit [T35Space Y] [PseudocompactSpace Y] in
private theorem many {u : D → Y} (hd : DenseRange u) {f : C(Y, ℝ)}
    (h : ¬ BddAbove (range f)) (k : ℕ) : {z | (k : ℝ) < f (u z)}.Infinite := by
  intro hh
  obtain ⟨M, hm⟩ := (hh.image (f ∘ u)).bddAbove
  refine h ⟨max M k, ?_⟩
  rintro _ ⟨x, rfl⟩
  by_contra! hx
  obtain ⟨_, hy, z, rfl⟩ := mem_closure_iff.mp (hd x) _
    (isOpen_lt continuous_const f.continuous) hx
  obtain ⟨hM, hk⟩ := max_lt_iff.mp (show max M (k : ℝ) < f (u z) from hy)
  exact hM.not_ge (hm (mem_image_of_mem _ hk))

private theorem forced_cluster {y : Y} (u : ℕ → ↥({y}ᶜ : Set Y)) (ho : ∀ n, IsOpen {(u n).val})
    (f : C(↥({y}ᶜ : Set Y), ℝ)) (h : ∀ n : ℕ, (n : ℝ) < f (u n)) :
    y ∈ closure (range fun n ↦ (u n).val) := by
  obtain ⟨x, hx⟩ := cluster (fun n ↦ (u n).val) ho
  by_cases he : x = y
  · subst y
    refine mem_closure_iff.mpr fun U hU hxU ↦ ?_
    obtain ⟨n, hn⟩ := (hx U hU hxU).nonempty
    exact ⟨_, hn, mem_range_self n⟩
  let z : ↥({y}ᶜ : Set Y) := ⟨x, he⟩
  obtain ⟨k, hk⟩ := exists_nat_gt (f z)
  let U := {t | f t < (k : ℝ)}
  have hu := (isClosed_singleton (x := y)).isOpen_compl.isOpenMap_subtypeVal U
    (isOpen_lt f.continuous continuous_const)
  refine False.elim <| hx _ hu ⟨z, hk, rfl⟩ ((finite_Iio k).subset fun n hn ↦ ?_)
  obtain ⟨v, hv, hve⟩ := hn
  have he' : v = u n := Subtype.ext hve
  subst v
  exact Nat.cast_lt.mp ((h n).trans hv)

private theorem split (he : IsEmbedding e) (hd : DenseRange (e ∘ d)) (y : ℕ → Y)
    (hy : ∀ n, y n ∉ range e) (hn : ∀ n, ¬PseudocompactSpace ↥({y n}ᶜ : Set Y)) :
    ∃ B : Set D, ∀ n, y n ∈ closure ((e ∘ d) '' B) ∩ closure ((e ∘ d) '' Bᶜ) := by
  let u (n : ℕ) (z : D) : ↥({y n}ᶜ : Set Y) :=
    ⟨e (d z), fun h ↦ hy n ⟨_, h⟩⟩
  have hu (n : ℕ) : DenseRange (u n) := dense_subtype hd
  choose f hf using fun n ↦ unbounded (hn n)
  obtain ⟨a, ha, hb⟩ := exists_injective_mem_of_infinite
    (fun i : ℕ × ℕ × Bool ↦ many (hu i.1) (hf i.1) i.2.1)
  have hcl (n : ℕ) (b : Bool) :
      y n ∈ closure (range fun k ↦ e (d (a (n, k, b)))) :=
    forced_cluster (fun k ↦ u n (a (n, k, b))) (fun _ ↦ isolated he hd _)
      (f n) (fun k ↦ hb (n, k, b))
  let B := range (fun p : ℕ × ℕ ↦ a (p.1, p.2, true))
  refine ⟨B, fun n ↦ ⟨closure_mono ?_ (hcl n true), closure_mono ?_ (hcl n false)⟩⟩
  · rintro _ ⟨k, rfl⟩
    exact mem_image_of_mem _ (show a (n, k, true) ∈ B from ⟨(n, k), rfl⟩)
  rintro _ ⟨k, rfl⟩
  refine ⟨a (n, k, false), ?_, rfl⟩
  rintro ⟨p, heq⟩
  exact (by decide : true ≠ false) (congrArg (fun i ↦ i.2.2) (ha heq))

omit [T35Space Y] [PseudocompactSpace Y] in
private theorem lifted {B : Set D} (he : IsEmbedding e) {x : X}
    (hx : e x ∈ closure ((e ∘ d) '' B)) : B ∈ x.val := by
  by_contra hn
  obtain ⟨U, hu, heq⟩ := he.isOpen_iff.mp
    ((ultrafilter_isClosed_basic B).isOpen_compl.preimage (continuous_subtypeVal (p := fun u ↦
      u ∈ P ∨ u ∈ range pure)))
  have h : e x ∈ U := by
    change x ∈ e ⁻¹' U
    rwa [heq]
  obtain ⟨_, hy, z, hz, rfl⟩ := mem_closure_iff.mp hx U hu h
  change d z ∈ e ⁻¹' U at hy
  rw [heq] at hy
  exact hy hz

/-- Every Tychonoff pseudocompact extension of this space admits deletion of a new point. -/
public theorem op3838 : OxfordMatveev1TychonoffWithoutMinimalPseudocompactExtension := by
  refine ⟨X, inferInstance, inferInstance, ?_⟩
  intro Y t e ht hp he hd
  have hD : DenseRange (e ∘ d) := DenseRange.comp (f := d) hd
    (dense_subtype (S := carrier) (f := d) denseRange_pure)
    he.continuous
  choose y hy hc using row_cluster he hD
  by_contra hn
  have hnp (n : ℕ) : ¬PseudocompactSpace ↥({y n}ᶜ : Set Y) := by
    intro h
    exact hn ⟨_, subset_compl_singleton_iff.mpr (hy n), compl_ne_univ.mpr
      (singleton_nonempty _), h⟩
  obtain ⟨B, hb⟩ := split he hD y hy hnp
  have hdis : Disjoint (e '' K) (closure ((e ∘ d) '' B) ∩ closure ((e ∘ d) '' Bᶜ)) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, _, rfl⟩ ⟨h1, h2⟩
    exact Ultrafilter.compl_mem_iff_notMem.mp (lifted he h2) (lifted he h1)
  obtain ⟨U, V, hu, hv, hku, hcv, hd⟩ := SeparatedNhds.of_isCompact_isClosed
    (compact_K.image he.continuous) (isClosed_closure.inter isClosed_closure) hdis
  obtain ⟨n, hn⟩ := whole_row (hu.preimage he.continuous) (image_subset_iff.mp hku)
  obtain ⟨_, hw, k, rfl⟩ := mem_closure_iff.mp (hc n) V hv (hcv (hb n))
  exact disjoint_left.mp hd (hn k) hw

end TopologyByExample.OpenProblems.Resolved.EssentialPoints
