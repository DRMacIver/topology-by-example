/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Dense
public import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Catching new points and their images

If a set almost contains all the ideal members from two isomorphic submodels,
we can meet a dense set in the first submodel while requiring both the new
points and their images to lie in that set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel ProperIteration
open FarRelationRows (fst fst_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I a c p q D K L θ h W : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

/-- The points of a condition and their images under a submodel isomorphism. -/
@[expose] def joined (h p : ZFSet.{u}) := fst p ∪ apply h (fst p)

namespace IsPIdeal

variable (S : IsPIdeal V X I) (H : IsoPair V θ K L h)

include S H

theorem joined_mem (hi : apply h I = I) (hp : p ∈ conds V X I) (hpK : p ∈ K) :
    joined h p ∈ I := by
  obtain ⟨ha, -, hI, -⟩ := components H.model₁ hp hpK
  have hx := (mem_conds hp).1
  exact S.add hx (hi ▸ (H.mem_iff ha hI).mp hx)

theorem joined_mono (hpK : p ∈ K) (hqK : q ∈ K) (hle : S.poset.Le q p) :
    joined h p ⊆ joined h q := by
  obtain ⟨hq, hp, hh, -⟩ := S.le_iff.mp hle
  have hm {r} (hr : r ∈ conds V X I) (hk : r ∈ K) {x} :=
    H.mem_image (y := x) (components H.model₁ hr hk).1 (S.countable (mem_conds hr).1)
  intro x hx
  refine ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp (fun h ↦ hh h) fun h ↦ ?_)
  obtain ⟨y, hy, rfl⟩ := (hm hp hpK).mp h
  exact (hm hq hqK).mpr ⟨y, hh hy, rfl⟩

/-- Pulling the bound back through the isomorphism and intersecting with the
original bound still gives a bound for the first model. -/
private theorem bounds_preimage (hI : I ∈ K) (hi : apply h I = I)
    (hw : K ⊆ W) (hw' : L ⊆ W) (hc : Bounds I 𝒯 W c) :
    Bounds I 𝒯 K (ZFSet.sep (fun x ↦ apply h x ∈ c) c) := by
  intro a ha haK
  have ha' : apply h a ∈ I := hi ▸ (H.mem_iff haK hI).mp ha
  obtain ⟨f, hf, hh⟩ := hc _ ha (hw haK)
  obtain ⟨g, hg, hh'⟩ := hc _ ha' (hw' (H.image haK))
  let t := ZFSet.sep (fun x ↦ apply h x ∈ g) a
  have hs := H.model₁.countable_subset haK (S.countable ha)
  have ht : t ∈ 𝒯 := by
    refine mem_finSubsetsIn_of_finite S.space
      (Set.Finite.of_finite_image (f := apply h) ((finite_of_mem_finSubsetsIn S.space hg).subset ?_)
        (fun _ hx _ hy ↦ H.inj (hs (ZFSet.mem_sep.mp hx).1) (hs (ZFSet.mem_sep.mp hy).1)))
      (fun _ hx ↦ S.sub ha (ZFSet.mem_sep.mp hx).1)
    rintro _ ⟨x, hx, rfl⟩
    exact (ZFSet.mem_sep.mp hx).2
  refine ⟨_, union_mem_finSubsetsIn S.space hf ht, fun x hx hn ↦ ZFSet.mem_sep.mpr
    ⟨hh x hx (fun h ↦ hn (ZFSet.mem_union.mpr (.inl h))), ?_⟩⟩
  exact hh' _ ((H.mem_iff (hs hx) haK).mp hx)
    fun h ↦ hn (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hx, h⟩)))

/-- Meet a dense set while catching the new points on both sides. -/
theorem exists_joint_dense_step (hi : apply h I = I) (hl : S.poset.le ∈ K)
    (hp : p ∈ conds V X I) (hpK : p ∈ K) (hD : D ∈ K) (hd : S.poset.IsDense D)
    (hw : K ⊆ W) (hw' : L ⊆ W) (hc : Bounds I 𝒯 W c) :
    ∃ q ∈ D, q ∈ K ∧ S.poset.Le q p ∧ ∀ x ∈ joined h q, x ∉ joined h p → x ∈ c := by
  have hI := (components H.model₁ hp hpK).2.2.1
  obtain ⟨q, hqD, hqK, hqp, hh⟩ := S.exists_dense_step H.model₁ hl hp hpK hD hd
    (S.bounds_preimage H hI hi hw hw' hc)
  refine ⟨q, hqD, hqK, hqp, fun x hx hn ↦ ?_⟩
  rcases ZFSet.mem_union.mp hx with hx | hx
  · exact (ZFSet.mem_sep.mp (hh x hx fun h ↦ hn (ZFSet.mem_union.mpr (.inl h)))).1
  have hq := (S.le_iff.mp hqp).1
  obtain ⟨y, hy, rfl⟩ := (H.mem_image (components H.model₁ hq hqK).1
    (S.countable (mem_conds hq).1)).mp hx
  exact (ZFSet.mem_sep.mp (hh y hy fun h ↦ hn (ZFSet.mem_union.mpr (.inr
    ((H.mem_image (components H.model₁ hp hpK).1 (S.countable (mem_conds hp).1)).mpr
      ⟨y, h, rfl⟩))))).2

end IsPIdeal

end TopologyByExample.Forcing.ThinSets
