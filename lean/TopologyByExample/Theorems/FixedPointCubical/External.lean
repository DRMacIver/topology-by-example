/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Barrier
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Removing a separate barrier from a protected wall

At each innermost seam retain the half with the protected set and
attach a clean cap. Keep all retained intersections transverse by
using a normal displacement preserving the old local wall there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {A B C D E K O Q : Set X}

theorem Trim.transverse (h : Trim S T C Q) (hp : Sheet π) (hc : Crossing π S T C)
    (hq : IsClosed Q) : Transverse π Q T := by
  intro x i hx ht
  have hh := (h x ⟨locus_subset hp hq i hx,
    locus_subset hp hc.right.compact.isClosed i ht⟩).2.2
  have he := ((hc.left.orthogonal.model x).congr (hh.mono fun _ he ↦ he.symm)).test hp
  rw [he] at hx
  exact hc.trans hx ht

theorem Trim.decrease (h : Trim S T C Q) (hp : Sheet π) (hc : Crossing π S T C)
    (hq : IsClosed Q) : (parts (Q ∩ T)).ncard < (parts (S ∩ T)).ncard := by
  have hf := (hc.left.orthogonal.inter hc.right.orthogonal hp).parts_finite hp
  have hh : Q ∩ T ⊆ S ∩ T := fun x hx ↦ ⟨(h x hx).1, hx.2⟩
  refine fewer (hq.inter hc.right.compact.isClosed) hf hc.component
    (disjoint_left.mpr fun x hx ↦ (h x hx).2.1) hh ?_
  intro x hx
  filter_upwards [(h x hx).2.2] with y hy ht
  exact ⟨hy.mpr ht.1, ht.2⟩

theorem Cut.protected (hc : Cut π S T C A B) (hp : Sheet π) (hd : Cut π T S C D E)
    (he : D ∩ S = C) (ho : IsOpen O) (ht : T ⊆ O)
    (hk : IsClosed K) (ha : K ⊆ A) (hn : Disjoint K O) :
    ∃ Q, Sphere π Q ∧ Transverse π Q T ∧ K ⊆ Q ∧ Q ⊆ S ∪ O ∧
      (parts (Q ∩ T)).ncard < (parts (S ∩ T)).ncard := by
  obtain ⟨σ, V, hv, hb⟩ := hc.positive
  obtain ⟨τ, W, hw, hb'⟩ := hd.positive
  have hs := hc.crossing.left
  have ht' := hc.crossing.right
  obtain ⟨w, hu, hz⟩ := push_exists hp hs.orthogonal ht'.orthogonal hc.crossing.trans σ
    (fun _ ↦ K) (fun _ ↦ hk)
    (fun i ↦ hn.symm.mono_left ((locus_subset hp ht'.compact.isClosed i).trans ht))
  have hm := hc.cap hd hp he hv hw hb hb'
  have h₁ := hm.sphere hp hu hs.orthogonal ht'.orthogonal hs.injective ht'.injective
  have h₂ := hu.trim hp hc hv hb hd.split.subset
  have h₃ := hu.field.within_open hp hd.split.left ho (hd.split.subset.trans ht)
  obtain ⟨t, hq, ⟨htrim, hsub, -⟩, hsmall⟩ := (h₁.and (h₂.and h₃)).exists
  refine ⟨_, hq, htrim.transverse hp hc.crossing hq.compact.isClosed, ?_,
    hsub.trans (union_subset_union_right _ hsmall),
    htrim.decrease hp hc.crossing hq.compact.isClosed⟩
  intro x hx
  obtain ⟨r, hr⟩ := hp x
  have hw' : w x = 0 := funext fun i ↦ (hz i x hx).self_of_nhds
  exact ⟨_, Or.inl (ha hx), by
    rw [move, hw', smul_zero, add_zero, hr.pick_apply (mem_ball_self hr.pos)]⟩

theorem Sphere.clear (hs : Sphere π S) (hp : Sheet π) (ht : Sphere π T)
    (he : Transverse π S T) (ho : IsOpen O) (hsub : T ⊆ O)
    (hk : IsClosed K) (hc : IsPreconnected K) (ha : K ⊆ S) (hn : Disjoint K O) :
    ∃ Q, Sphere π Q ∧ K ⊆ Q ∧ Q ⊆ S ∪ O ∧ Disjoint Q T := by
  classical
  have h : ∃ n : ℕ, ∃ Q, Sphere π Q ∧ Transverse π Q T ∧ K ⊆ Q ∧ Q ⊆ S ∪ O ∧
      (parts (Q ∩ T)).ncard = n := ⟨_, S, hs, he, ha, subset_union_left, rfl⟩
  obtain ⟨Q, hq, hu, hb, hv, hh⟩ := Nat.find_spec h
  refine ⟨Q, hq, hb, hv, ?_⟩
  by_contra hd
  obtain ⟨C, D, E, hj, hj'⟩ := innermost hp ht hq hu.symm
    (not_disjoint_iff_nonempty_inter.mp (fun h' ↦ hd h'.symm))
  obtain ⟨A, B, hf⟩ := hj.crossing.swap.cut hp
  have h₁ : Disjoint K C := hn.mono_right (hj.crossing.subset.trans hsub)
  have h₂ := hf.split.separated hc hb h₁
  obtain ⟨L, hl, hl', hi, hm, hm'⟩ :=
    h₂.elim (fun ha ↦ hf.protected hp hj hj' ho hsub hk ha hn)
      (fun hb ↦ hf.swap.protected hp hj hj' ho hsub hk hb hn)
  rw [hh] at hm'
  exact Nat.find_min h hm' ⟨L, hl, hl', hi,
    hm.trans (union_subset hv subset_union_right), rfl⟩

assert_standard_axioms Sphere.clear

end TopologyByExample.FixedPointIndex.Cubical
